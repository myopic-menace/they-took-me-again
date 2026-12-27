class_name SneakIn
extends RefCounted
## Places in town that have shut for the night, with somebody still in there. A side mission has const SNEAK, and a function sneaky() that says
## whether there's any reason to be in there tonight. This puts whoever it is in the room and gives them their rounds, and it sees to what
## happens when they catch him: they ask what he's doing there. The right answer, and they look the other way for a bit. Any other one, and
## he's back on the step. The third time in a day his mother's rung (Patrol.pinched). Nothing he has found is ever lost.
##
## const SNEAK := {"side": its SIDE id, "door": the door, "room": Rect2, "who", "from", "till" (hours), "points": where they walk, "speed", "reach",
##   "screens": [Rect2] furniture that's too tall to see over, "closet": [x, z, turn], "boards": [[x, z, turn], ...], "out": where he's put,
##   "ajar": true if somebody's left it open, "mutter": [what they say to themselves], "asks": [[what they ask, [the right answer, what they
##   say to it], [another, ...], [another, ...]], ...], "back": [what they say at the door], "why": what his mother's told, "home": who's gone home by then}

const AWAY := 7.0
const NEAR := 9.0 # from the door, when there's somebody in there

static var _on: GDScript = null # whose night it is
static var _in: Place = null
static var _next := 0.0
static var _talk := 6.0
static var _wrong := false # the robot says the wrong thing


static func _files() -> Array: return Extras.files().filter(func(f: GDScript) -> bool: return f.get_script_constant_map().has("SNEAK"))


## Whoever's got a reason to stay in after hours isn't anywhere else.
static func busy(who: String) -> bool: return _on != null and _on.SNEAK.who == who


static func _due() -> GDScript:
	if G.hero != "Norb" or G.special != "" or not AfterHours.on(): return null
	var l := _tonight()
	if l.size() > 1 and Game.me != null and Game.me.norb != null and Game.me.place != null: # there can be two at once, across town from each other
		var far := func(f: GDScript) -> float: return Game.me.norb.position.distance_to(Game.me.place.things[f.SNEAK.door].at) if Game.me.place.things.has(f.SNEAK.door) else INF
		l.sort_custom(func(a: GDScript, b: GDScript) -> bool: return far.call(a) < far.call(b))
	return null if l.is_empty() else l[0]


static func _tonight() -> Array: return _files().filter(func(f: GDScript) -> bool: return Sides.on(f.SNEAK.side) and WeeHours.between(f.SNEAK.from, f.SNEAK.till) and f.call("sneaky"))


## Whoever that place belongs to by day has gone home for it, whatever else they'd be doing at that hour.
static func sent_home(who: String) -> bool:
	if G.hero != "Norb" or G.special != "" or not AfterHours.on(): return false
	return _tonight().any(func(f: GDScript) -> bool: return f.SNEAK.get("home", "") == who)


## What he's come to look at can only be looked at while there's somebody in there who mustn't see him do it.
static func tonight(side: String) -> bool: return not AfterHours.on() or _on != null and _on.SNEAK.side == side


static func is_in(g: Game) -> bool: return _on != null and g.place == _in and g.norb != null and (_on.SNEAK.room as Rect2).has_point(Vector2(g.norb.position.x, g.norb.position.z))


static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.norb == null: return
	_next -= dt
	if _next <= 0.0:
		_next = 0.2
		_see_to(g)
	if not is_in(g) or g.guards.is_empty() or g.tied(): return
	_talk -= dt
	var q: Dictionary = g.guards[0]
	if _talk > 0.0 or not is_instance_valid(q.p) or q.saw > 0.0 or q.has("heard"): return
	_talk = randf_range(9.0, 14.0)
	g.bark(Fresh.of(_on.SNEAK.mutter), q.p)


static func _see_to(g: Game) -> void:
	if _on != null and g.place != _in: _clear(g)
	if g.place.key != "pudding": return
	var now_ := is_in(g)
	var due_ := _due()
	if _on != null and due_ != _on:
		if now_: return # not while he's in there
		_clear(g)
	if due_ == null: return
	if _on == null: _open_up(g, due_)
	var there := g.norb.position.distance_to(g.place.things[_on.SNEAK.door].at) < NEAR
	if now_ or there: _bring(g)
	if now_ and g.guards.is_empty(): _start(g)
	elif not now_ and not g.guards.is_empty(): _stop(g)


# ================================================================ who's in there

static func _open_up(g: Game, f: GDScript) -> void:
	_on = f
	_in = g.place
	var q: Dictionary = f.SNEAK
	if not _in.has_meta("sneak_" + str(q.side)):
		_in.set_meta("sneak_" + str(q.side), true)
		for b: Array in q.boards: Racket.board(_in, b[0], b[1], b[2])
		Tucked.put(_in, "closet", "hide_%s" % q.side, q.closet[0], q.closet[1], q.closet[2])
	if q.get("ajar", false):
		AfterHours.sneaking = q.door
		_in.unlock(q.door)


static func _bring(_g: Game) -> void:
	var q: Dictionary = _on.SNEAK
	var w: Person = _in.folk.get(q.who)
	if w != null and w.has_meta("sneak"): return
	var by_day: Person = _in.folk.get(q.get("home", ""))
	if by_day != null and not WeeHours.away(by_day): WeeHours.put_away(_in, q.home)
	var at := _in.nearest_free(q.points[0])
	if w == null: w = Walks.take(_in, q.who, at) if PassersBy.WHO.has(q.who) else _in.person(q.who, at.x, at.z)
	else:
		w.set_meta("sneak_from", w.get_meta("away") if WeeHours.away(w) else w.position)
		if WeeHours.away(w): w.remove_meta("away")
		FolkHomes.put_out(w)
	w.set_meta("sneak", true)
	w.set_meta("cast", true)
	w.pose = "stand"
	w.speed = 0.0
	w.position = at
	var lamp := OmniLight3D.new() # there's nothing else on
	lamp.name = "lamp"
	lamp.light_color = Color("ffdca0")
	lamp.light_energy = 1.1
	lamp.omni_range = 5.0
	lamp.position = Vector3(0, 1.5, 0.5)
	w.add_child(lamp)
	_in.things["@" + str(q.who)]["at"] = at
	_in.things["@" + str(q.who)]["reach"] = 0.0


static func _start(g: Game) -> void:
	var q: Dictionary = _on.SNEAK
	var far: Array = (q.points as Array).duplicate()
	far.sort_custom(func(a: Vector3, b: Vector3) -> bool: return a.distance_to(g.norb.position) > b.distance_to(g.norb.position))
	var w: Person = _in.folk[q.who]
	if w.position.distance_to(g.norb.position) < 5.0: w.position = _in.nearest_free(far[0])
	w.turn(PI, true)
	g.guard(q.who, q.who, q.points, {"person": w, "reach": q.reach, "speed": q.speed})
	_in.screens.assign(q.screens)
	_talk = 2.5
	if not Extras.box("sneak_in").has("told"):
		Extras.box("sneak_in")["told"] = 1
		g.ui.toast("Somebody's in here", "%s to creep. Tall shelves hide me, and so does the closet." % Controls.key("sneak"), UI.AMBER)


static func _stop(g: Game) -> void:
	for q: Dictionary in g.guards:
		if is_instance_valid(q.p):
			for c: Dictionary in q.p.tree_exiting.get_connections(): if c.callable.get_object() == g or c.callable.is_custom(): q.p.tree_exiting.disconnect(c.callable) # that was to take the light away with them
		if is_instance_valid(q.cone): q.cone.queue_free()
	g.guards.clear()
	_in.screens.clear()
	if _in.folk.has(_on.SNEAK.who): _in.folk[_on.SNEAK.who].speed = 0.0


static func _clear(g: Game) -> void:
	var q: Dictionary = _on.SNEAK
	_in.screens.clear()
	if g.place == _in and not g.guards.is_empty(): _stop(g)
	var w: Variant = _in.folk.get(q.who)
	if is_instance_valid(w) and w.has_meta("sneak"):
		if w.has_node("lamp"): w.get_node("lamp").queue_free()
		if w.has_meta("sneak_from"):
			w.position = w.get_meta("sneak_from")
			_in.things["@" + str(q.who)]["at"] = w.position
			_in.things["@" + str(q.who)]["reach"] = 1.4
			for m: String in ["sneak", "sneak_from", "cast"]: w.remove_meta(m)
		else:
			_in.drop(q.who)
			Walks.taken.erase(q.who)
	if AfterHours.sneaking == q.door: AfterHours.sneaking = ""
	_on = null
	_in = null


# ================================================================ caught

static func caught(s: Story) -> bool:
	var g := s.g
	if not is_in(g): return false
	var q: Dictionary = _on.SNEAK
	var box := Sides.sub(q.side)
	var n := int(box.get("fails", 0))
	box["fails"] = n + 1
	var row: Array = q.asks[n % q.asks.size()]
	g.route = PackedVector3Array()
	g.norb.sneaking = false
	if _in.folk.has(q.who):
		g.face(_in.folk[q.who], g.norb)
		g.face(g.norb, _in.folk[q.who])
	await g.say(q.who, row[0])
	var l := [1, 2, 3]
	if Traits.level("talk") >= 5: l.erase(2) # as in nabbed.gd
	l.shuffle()
	s.right = l.find(3 if _wrong else 1)
	var i := await g.ask(l.map(func(k: int) -> String: return row[k][0]))
	s.right = -1
	await g.say(q.who, row[l[i]][1])
	if l[i] == 1 or Settings.level == 0:
		g.hush()
		Nabbed._away = AWAY * Settings.by(1.4, 1.0)
		if l[i] == 1: Sound.play("clue", -8.0)
		return true
	if await Patrol.pinched(s, q.why): return true
	await g.say(q.who, Fresh.of(q.back))
	g.hush()
	await g.ui.fade(1.0, 0.4)
	var at := _in.nearest_free(q.out)
	g.norb.position = at
	g.norb.speed = 0.0
	g.place.enter(at)
	g.stage.focus = at + Vector3(0, 0.8, 0)
	_stop(g)
	Sound.play("door", -6.0)
	await g.ui.fade(0.0, 0.4)
	return true


## For their robots: whether all of it can be walked to, and what getting caught comes to. "" if it's all right.
static func check(g: Game, f: GDScript, things: Array) -> String:
	var q: Dictionary = f.SNEAK
	var p := g.place
	p.unlock(q.door)
	g.norb.position = p.nearest_free(q.out)
	_next = 0.0
	tick(g, 0.3)
	if _on != f: return "nobody's stayed in"
	if not p.folk.has(q.who) or not (q.room as Rect2).has_point(Vector2(p.folk[q.who].position.x, p.folk[q.who].position.z)): return "%s isn't in there" % q.who
	for at: Vector3 in q.points + things.map(func(id: String) -> Vector3: return p.things[id].at) + [p.things["hide_%s" % q.side].at]:
		var by := p.nearest_free(at)
		if by.distance_to(at) > 1.3 or p.path(p.nearest_free(q.out), by).is_empty(): return "there's no getting to %s" % at
	for at: Vector3 in q.points: if q.screens.any(func(r: Rect2) -> bool: return r.has_point(Vector2(at.x, at.z))): return "they'd stand in a shelf at %s" % at
	for row: Array in q.asks: if row.size() != 4: return "not three things to say to \"%s\"" % row[0]
	var door: Vector3 = p.things[q.door].at
	g.norb.position = p.nearest_free(Vector3(door.x, 0, door.z - 1.0))
	_next = 0.0
	tick(g, 0.3)
	if g.guards.size() != 1: return "nobody's looking"
	await g.story.caught() # the robot always says the right thing
	if not is_in(g) or not Nabbed.fooled(): return "they believed him, and he's out"
	Nabbed._away = 0.0
	G.extra.erase("mom_ride")
	_wrong = true
	await g.story.caught()
	_wrong = false
	if is_in(g) or not g.guards.is_empty() or g.busy != 0: return "he's caught out, and he's still in there"
	g.norb.position = p.nearest_free(Vector3(door.x, 0, door.z - 1.0))
	_next = 0.0
	tick(g, 0.3)
	return "" if g.guards.size() == 1 else "he goes in again, and nobody minds"

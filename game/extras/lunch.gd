class_name LunchRush
extends RefCounted
## Noon till one. Everybody in town gets hungry at the same time, and there's a line out of the door at the diner and at two places downtown.
## He never has to stand in it: whoever's behind the counter sees to him all the same. It moves, people come and go, and there's something
## to hear in it. Two things are different while it's on. With people about, following somebody is easier (SpyGames.Tail). And creeping
## around is harder, because there's always somebody looking (Traits.noticed).
##
## There's only ever a line where he is: the nearest of the three, and five people at most. Extras.box("lunch"): day (he's said something about it), heard {who: how often}.

const FROM := 12.0
const TILL := 13.0
const NEAR := 42.0
const EVERY := 13.0 # seconds till the next one's served
const MANY := 5
const PLACES_ := ["diner", "pz", "ch"]
const FOLK := ["Late Visitor", "Man With A Fiddle", "Somebody's Husband", "Man With A Triangle", "Man With A Stopwatch", "Nacho Man"]
const SAID := {
	"Late Visitor": [[["Late Visitor", "Is this the line for food?"], ["Norb", "What ELSE would it be for?"], ["Late Visitor", "I was in one on Tuesday. It was for a bus. I'd already ordered."]], [["Late Visitor", "I'm never on time for lunch. So I came yesterday."]]],
	"Man With A Fiddle": [[["Man With A Fiddle", "I offered to play for it. They gave me a dollar not to."], ["Norb", "That's a good rate."], ["Man With A Fiddle", "It's most of my income."]], [["Norb", "What are you having?"], ["Man With A Fiddle", "Whatever's quiet to chew. I'm listening to that refrigerator. It's in D."]]],
	"Somebody's Husband": [[["Somebody's Husband", "She told me what to get. I had it when I came in."], ["Norb", "Was it a noun?"], ["Somebody's Husband", "It might have been."]], [["Somebody's Husband", "If I get this wrong, I've got to come back and stand in it again."]]],
	"Man With A Triangle": [[["Man With A Triangle", "I'm on at two. I like to eat before. It's a lot of waiting."], ["Norb", "This is waiting, too."], ["Man With A Triangle", "It's practice."]], [["Man With A Triangle", "They called my number. I nearly dinged."]]],
	"Man With A Stopwatch": [[["Man With A Stopwatch", "Four minutes and nine seconds. It was three fifty yesterday."], ["Norb", "What happened?"], ["Man With A Stopwatch", "Soup."]], [["Norb", "Who do you time it for?"], ["Man With A Stopwatch", "Nobody. That's why it's got to be right."]]],
	"Nacho Man": [[["Norb", "Don't you SELL food?"], ["Nacho Man", "I sell nachos."], ["Norb", "..."], ["Nacho Man", "I've seen how they're made, man."]], [["Nacho Man", "It's nice on this side. Somebody else gets the cheese on them."]]]}
const ORDERS := ["Same as him. ...What did he have?", "I'll have the thing. With the other thing.", "Just water. And a chicken.", "Is the soup hot? How hot? No, I'll have the sandwich.", "Two. No. ...Two.", "I'll know it when I see it.", "What's quick? ...What's slow?", "One of everything small."]
const ASIDE := ["It's lunchtime. Everybody got hungry at the SAME TIME. Who told them?", "A line. That's how it starts. First you stand behind a man. Then you VOTE for him.", "There's a crowd. I could follow anybody in this. Anybody could follow me.", "Noon till one. That's when a town's got its mouth full. Nobody can call for help."]
const FACTS := ["Noon till one, there's a crowd. It's the best time to follow somebody. Nobody ever looks around in a crowd. They'd see a crowd.", "It's hard to creep at lunchtime. There's always one person with nothing to look at but you.",
	"The first restaurant line was in 1782. There was only one table. The man at it was very slow. They say he knew."]

static var _line: Array = [] # [{who, p, way, out}], the first is at the counter
static var _where := ""
static var _t := 0.0
static var _look := 0.0
static var _crowd := 0


static func box() -> Dictionary: return Extras.box("lunch")
static func rush() -> bool: return G.hour >= FROM and G.hour < TILL and G.hero == "Norb" and G.special == "" and G.place == "pudding" and Hours.whole() and BigDay.kind() == "" and Game.me.story.cases_open()


## Whether there are people all around him just now.
static func crowded() -> bool: return _crowd >= 3 and rush()
static func eyes() -> float: return 1.2 if crowded() else 1.0


# ================================================================ where they stand

## The counter, somewhere on the way, and then out of the door and along the wall.
static func _spots(p: Place, k: String) -> Array:
	if k == "diner":
		return [Vector3(14.0, 0, 58.9), Vector3(14.6, 0, 60.1), Vector3(17.2, 0, 64.0), Vector3(18.3, 0, 64.0), Vector3(19.4, 0, 64.0)] if p.things.has("dinerdoor") else []
	var at: Variant = p.get_meta("eats", {}).get(k)
	if at == null: return []
	var v: Vector2i = at
	return [Vector3(v.x + 6.6, 0, v.y + 4.0), Vector3(v.x + 6.8, 0, v.y + 5.3), Vector3(v.x + 7.2, 0, v.y + 9.0), Vector3(v.x + 8.3, 0, v.y + 9.0), Vector3(v.x + 9.4, 0, v.y + 9.0)]


static func _nearest(p: Place, me: Vector3) -> String:
	var best := ""
	var far := NEAR
	for k: String in PLACES_:
		var l := _spots(p, k)
		if l.is_empty() or l[0].distance_to(me) >= far or k != "diner" and not Eats.open(k): continue
		far = l[0].distance_to(me)
		best = k
	return best


static func _free(p: Place) -> Array: return FOLK.filter(func(who: String) -> bool: return not p.folk.has(who) and not Extras.wants("@" + who))


# ================================================================ in and out

static func _join(p: Place, at: Vector3) -> bool:
	var l := _free(p)
	if l.is_empty(): return false
	var who: String = l[(int(G.seconds) + _line.size()) % l.size()]
	var w := p.person(who, at.x, at.z, 180)
	w.set_meta("lunch", true)
	_line.append({"who": who, "p": w, "way": PackedVector3Array(), "out": false})
	return true


static func _drop(q: Dictionary) -> void:
	if is_instance_valid(q.p) and Game.me.place != null and Game.me.place.folk.get(q.who) == q.p: Game.me.place.drop(q.who)
	_line.erase(q)


static func _waiting() -> Array: return _line.filter(func(q: Dictionary) -> bool: return not q.out)


static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if p == null or g.norb == null or p.key != "pudding":
		_line.clear()
		_where = ""
		_crowd = 0
		return
	_look -= dt
	if _look <= 0.0:
		_look = 0.5
		_see_to(g)
	for q: Dictionary in _line.duplicate(): _step(g, q, dt)
	if _where == "" or g.tied(): return
	_t -= dt
	if _t > 0.0: return
	_t = EVERY + randf_range(-1.5, 2.0)
	_serve(g)


static func _see_to(g: Game) -> void:
	var p := g.place
	var me := g.norb.position
	_crowd = 0
	if rush(): for w: Variant in p.folk.values(): if is_instance_valid(w) and w.position.distance_squared_to(me) < 144.0: _crowd += 1
	for q: Dictionary in _line.duplicate(): # somebody else has a use for them
		if not is_instance_valid(q.p) or p.folk.get(q.who) != q.p: _line.erase(q)
	var k := _nearest(p, me) if rush() else ""
	if k != _where:
		for q: Dictionary in _line.duplicate(): # they've had theirs. They go when nobody's looking, or they walk off
			if not p.seen(q.p.position) or q.p.position.distance_to(me) > 30.0: _drop(q)
			elif not q.out: _off(p, q)
		if k != "" and not _line.is_empty(): return
		_where = k
		_t = EVERY
		if k != "": _fill(g)
		return
	if k == "" or int(box().get("day", -1)) == Hours.days() or g.norb.talking > 0.0 or g.tied() or _waiting().size() < 3 or _spots(p, k)[2].distance_to(me) > 9.0: return
	box()["day"] = Hours.days()
	g.bark(Fresh.of(ASIDE))


## He's only just come around the corner, and they've been here a while. Nobody turns up in front of him.
static func _fill(g: Game) -> void:
	var l := _spots(g.place, _where)
	for i in MANY:
		if g.place.seen(l[i]) and l[i].distance_to(g.norb.position) < 18.0 and not g.robot: continue
		if _join(g.place, l[i]): _line[-1].p.turn(PI if i < 2 else -PI / 2, true)


static func _to(p: Place, q: Dictionary, at: Vector3) -> void:
	q.way = p.path(q.p.position, p.nearest_free(at))


static func _off(p: Place, q: Dictionary) -> void:
	q.out = true
	var l := _spots(p, _where) if _where != "" else []
	_to(p, q, (l[2] if not l.is_empty() else q.p.position) + Vector3(-17.0, 0, 0.8))


static func _serve(g: Game) -> void:
	var p := g.place
	var l := _spots(p, _where)
	var w := _waiting()
	if not w.is_empty() and w[0].way.is_empty() and w[0].p.position.distance_to(l[0]) < 1.4:
		if p.inside >= 0 and w[0].p.position.distance_to(g.norb.position) < 9.0 and randf() < 0.6: g.bark(Fresh.of(ORDERS), w[0].p)
		_off(p, w[0])
		w.remove_at(0)
	for i in mini(w.size(), MANY): if w[i].p.position.distance_to(l[i]) > 0.7: _to(p, w[i], l[i])
	if w.size() >= MANY or _line.size() >= MANY + 1: return
	var from := p.nearest_free(l[4] + Vector3(20.0, 0, 0.8))
	if p.seen(from) and from.distance_to(g.norb.position) < 14.0: return
	if _join(p, from): _to(p, _line[-1], l[mini(w.size(), MANY - 1)])
	if w.size() < MANY - 1: _t = 5.0


static func _step(g: Game, q: Dictionary, dt: float) -> void:
	var w: Variant = q.p
	if not is_instance_valid(w):
		_line.erase(q)
		return
	if q.way.is_empty() or w.talking > 0.0 or g.tied() and w.position.distance_to(g.norb.position) < 2.2:
		w.speed = 0.0
		if q.out and q.way.is_empty() and (not g.place.seen(w.position) or w.position.distance_to(g.norb.position) > 24.0): _drop(q)
		return
	var d: Vector3 = q.way[0] - w.position
	if d.length() < 0.12:
		q.way.remove_at(0)
		if q.way.is_empty():
			w.speed = 0.0
			if not q.out: w.turn(PI if g.place.room_of(w.position) >= 0 else -PI / 2)
		return
	w.position += d.limit_length(minf(d.length(), 1.5 * dt))
	w.speed = 1.5
	w.turn(atan2(d.x, d.z))
	if g.place.things.has("@" + str(q.who)): g.place.things["@" + str(q.who)]["at"] = w.position


static func use(s: Story, id: String) -> bool:
	var who := id.trim_prefix("@")
	if not id.begins_with("@") or not SAID.has(who) or not s.g.place.folk.has(who) or not s.g.place.folk[who].has_meta("lunch"): return false
	if not box().get("heard") is Dictionary: box()["heard"] = {}
	var n := int(box().heard.get(who, 0))
	box().heard[who] = n + 1
	await s.g.talk(SAID[who][n % SAID[who].size()])
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: lunch, " + t)
	for who: String in FOLK: if not SAID.has(who) or not Cast.LOOKS.has(who) and not Extras.table("LOOKS").has(who): bad.call("%s has no face, or nothing to say" % who)
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	var p := g.place
	for k: String in PLACES_:
		var l := _spots(p, k)
		if l.is_empty():
			if Streets.STAGE >= 3: bad.call("there's no %s" % k)
			continue
		for at: Vector3 in l: if p.nearest_free(at).distance_to(at) > 0.9 or p.path(p.nearest_free(l[4]), p.nearest_free(at)).is_empty(): bad.call("nobody can stand at %s, at the %s" % [at, k])
		g.set_hour(12.2, true)
		g.norb.position = p.nearest_free(l[4] + Vector3(4, 0, 3))
		_look = 0.0
		tick(g, 0.1)
		if _where != k or _waiting().size() != MANY: bad.call("%d people at %s, and it's %s" % [_waiting().size(), _where, k])
		_look = 0.0
		tick(g, 0.1)
		if not crowded(): bad.call("that's a line, and it isn't a crowd: %d" % _crowd)
		var first_: String = _line[0].who
		for i in 1800: # a minute of it
			tick(g, 1.0 / 30.0)
			if _line.size() > MANY + 1: bad.call("there's no end to it")
		if _waiting().is_empty() or _waiting()[0].who == first_: bad.call("it doesn't move")
		var who: String = _waiting()[0].who
		await g.story.use("@" + who)
		g.set_hour(13.5, true)
		g.norb.position = p.nearest_free(Vector3(-60, 0, 100))
		for i in 1200: tick(g, 1.0 / 30.0)
		if not _line.is_empty() or p.folk.values().any(func(w: Variant) -> bool: return is_instance_valid(w) and w.has_meta("lunch")): bad.call("it's half past one, and they're still at the %s" % k)
	if eyes() != 1.0: bad.call("they're still looking")
	print("LUNCH ok")

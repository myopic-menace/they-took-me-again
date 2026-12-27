class_name Chase
extends RefCounted
## Running after somebody through the real streets, or away from them. The missions that have one are sd_late, sd_curb, sd_steps and sd_left.
##
## Nobody ever fails one. Whoever he's after is a bit slower than he is (on Gentle, a lot), slows down when he falls behind, and keeps off his breath:
## he doesn't tire (wind.gd). If he loses them they stop to rest at a corner near there, his notes say which, and it goes on from there. Every time
## they get away they're slower. A shout (the lecture button, or the bell) makes them look around, and that costs them a step or two.
## While one's on, nothing starts in the street and nothing's announced.
##
## run(g, o) sets it going. o: "id" (whose mission: how often he's lost them is in Sides.sub(id).lost, and where they are in .at), "how", "n" (a Person
## or a prop), "then" (what happens when it's over), "go", "near", "gone" (lists of what's said: as it starts, when he gets close, when he's lost them), and
##   "catch"  on foot. They pick a street that leads away from him, for "legs" corners, and then they're out of breath
##   "shake"  on foot, and it's them after him. "then" gets "shaken", or "asked" each time they've caught up
##   "tail"   by bicycle, behind something that knows where it's going: "way" is the points, "stop" is called at each with its number
##   "truck"  by bicycle, and it's one of Traffic's cars, in "car". He has to ride beside the cab for a moment

const FOOT := [0.6, 0.78, 0.86, 0.92] # how fast they are beside him, by level
const AFTER := [0.5, 0.7, 0.8, 0.88] # and when they're after him
const WHEELS := [0.55, 0.72, 0.82, 0.9]
const TIRED := 0.9 # and after each time he's lost them
const START := [1.6, 3.0, 3.6, 4.2] # seconds of a sprint to begin with, on anybody
const FEW := [1, 2, 3, 4] # how often they've got a sprint left, when he's nearly there
const REACH := 1.45

static var now := {}
static var _mark: Mark


static func on() -> bool: return not now.is_empty()
## Whether there's nothing else going on that he'd have to leave.
static func clear(g: Game) -> bool: return g.guards.is_empty() and Trouble.ev.is_empty() and not g.story.now.has("tick") and G.hero == "Norb" and G.special == "" and not KnRace.on()
static func bike() -> bool: return on() and now.how in ["tail", "truck"]
static func with(id: String) -> bool: return on() and now.id == id
static func by(l: Array) -> float: return l[clampi(Settings.level, 0, 3)]
static func lost(id: String) -> int: return int(Sides.sub(id).get("lost", 0))
## What's in it for not losing them.
static func bonus(id: String) -> int: return maxi(0, 4 - 2 * lost(id))


static func run(g: Game, o: Dictionary) -> void:
	now = {"g": g, "p": g.place, "way": PackedVector3Array(), "sprint": int(by(FEW)) + (2 if o.how == "truck" else 0), "burst": by(START) if o.how != "shake" else 0.0, "slow": 0.0, "shout": 0.0, "far": 0.0, "rest": 0.0, "legs": 7, "at": 0, "t": 0.0, "side": 0.0, "from": -1, "grace": 0.0}.merged(o, true)
	if o.has("go") and o.n is Person: g.bark(Fresh.of(o.go), o.n)
	elif o.has("go"): g.bark(Fresh.of(o.go))
	Sound.play("alert", -8.0)
	if not Extras.box("chase").has("told"):
		Extras.box("chase")["told"] = true
		g.ui.toast("After them!" if o.how != "shake" else "I'm being followed", "%s: %s. %s: %s." % [Controls.key("run"), "faster" if bike() else "run", Controls.key("lecture"), "the bell. It makes them look" if bike() else "shout. It makes them look"], UI.AMBER)
	if not is_instance_valid(_mark):
		_mark = Mark.new()
		g.ui.add_child(_mark)
		_mark.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)


static func _end(what := "") -> void:
	var o := now
	now = {}
	if is_instance_valid(_mark): _mark.queue_free()
	if is_instance_valid(o.n) and o.n is Person: o.n.speed = 0.0
	if what != "": o.then.call(what)


## He's lost them. They've got no idea, and they have to sit down.
static func lose() -> void:
	var o := now
	var s := Sides.sub(o.id)
	s["lost"] = lost(o.id) + 1
	if is_instance_valid(o.n) and o.how != "truck":
		var at := rest_at(o.p, o.n.position)
		s["at"] = [at.x, at.z]
		_put(o.n, at)
	_end()
	if o.has("gone"): o.g.bark(Fresh.of(o.gone))
	if o.has("away"): o.away.call()
	G.save()


static func _put(n: Node3D, at: Vector3) -> void:
	n.position = at
	for id: String in Game.me.place.things:
		var q: Dictionary = Game.me.place.things[id]
		if is_same(q.get("node"), n): q.at = at


## Where they're waiting to be found again, if he's lost them before.
static func where(id: String, or_else: Vector3) -> Vector3:
	var at: Variant = Sides.sub(id).get("at")
	return Vector3(at[0], 0, at[1]) if at is Array else or_else


## "at the corner of Spoon Lane and Custard Street"
static func said(p: Place, at: Vector3) -> String:
	var i := corner(p, at)
	if i < 0: return "around here"
	var x: Dictionary = Roads.net(p).cross[i]
	return "at the corner of %s and %s" % [x.row.name, x.lane.name]


static func corner(p: Place, at: Vector3) -> int:
	var best := -1
	var least := INF
	var l: Array = Roads.net(p).cross
	for i in l.size():
		var far := Vector2(l[i].x + 2.0 - at.x, l[i].z + 2.0 - at.z).length()
		if far < least:
			least = far
			best = i
	return best


## The sidewalk at that corner, on the side that's nearest to `from`.
static func curb(p: Place, i: int, from: Vector3) -> Vector3:
	var x: Dictionary = Roads.net(p).cross[i]
	return p.nearest_free(Vector3(x.x + (-0.75 if from.x < x.x + 2.0 else 4.8), 0, x.z + (-0.75 if from.z < x.z + 2.0 else 4.8)))


static func rest_at(p: Place, at: Vector3) -> Vector3: return curb(p, corner(p, at), at)


## The corners one can get to from that one: [[which, which way], ...]
static func _streets(p: Place, i: int) -> Array:
	return Traffic.legs(p).filter(func(q: Dictionary) -> bool: return q.from == i and q.to >= 0).map(func(q: Dictionary) -> Array: return [q.to, q.d])


## The points along the gutter from here to there, corner by corner, the shortest way.
static func road(p: Place, a: Vector3, b: Vector3) -> PackedVector3Array:
	var from := corner(p, a)
	var to := corner(p, b)
	var back := {from: -1}
	var l := [from]
	while not l.is_empty() and not back.has(to):
		var i: int = l.pop_front()
		for q: Array in _streets(p, i):
			if back.has(q[0]): continue
			back[q[0]] = i
			l.append(q[0])
	var way := PackedVector3Array([b])
	var at := to
	while back.get(at, -1) >= 0 or at == from:
		var x: Dictionary = Roads.net(p).cross[at]
		way.insert(0, Vector3(x.x + 0.5, 0, x.z + 0.5))
		at = back.get(at, -1)
		if at < 0: break
	return way


# ================================================================ every frame

static func tick(g: Game, dt: float) -> void:
	if now.is_empty(): return
	var o := now
	if g.place != o.p or not is_instance_valid(o.n) or not Sides.on(o.id): # he's left town, or that was in another game
		if g.place != null and Sides.on(o.id) and g == o.g: lose()
		else: _end()
		return
	var n: Node3D = o.n
	if g.tied():
		if n is Person: n.speed = 0.0
		if o.how == "truck": o.car.halt = true
		return
	if o.how == "truck": o.car.halt = false
	o.t += dt
	for k: String in ["burst", "slow", "shout", "rest", "grace", "side"]: o[k] = maxf(0.0, o[k] - dt)
	var gap: float = ((n.position - g.norb.position) * Vector3(1, 0, 1)).length()
	match o.how:
		"catch": _catch(g, o, n, gap, dt)
		"shake": _shake(g, o, n, gap, dt)
		"tail": _tail(g, o, n, gap, dt)
		"truck": _truck(g, o, gap, dt)


static func _ease(o: Dictionary) -> float: return maxf(0.6, pow(TIRED, lost(o.id)) * (1.0 if o.how == "tail" else clampf(1.25 - o.t / 240.0, 0.6, 1.0))) # after a minute of it they're getting tired


## Too far off for too long. True if he's lost them.
static func _far(o: Dictionary, gap: float, much: float, dt: float) -> bool:
	o.far = o.far + dt if gap > much or o.g.place.inside >= 0 else 0.0
	if o.far < 6.0: return false
	lose()
	return true


## Along what's left of the way, so far. True at the end of it.
static func _go(o: Dictionary, n: Node3D, v: float, dt: float) -> bool:
	var left := v * dt
	while left > 0.0 and not o.way.is_empty():
		var d: Vector3 = (o.way[0] - n.position) * Vector3(1, 0, 1)
		if d.length() <= left:
			n.position = Vector3(o.way[0].x, 0, o.way[0].z)
			left -= d.length()
			o.way.remove_at(0)
			continue
		n.position += d.normalized() * left
		left = 0.0
		if n is Person: n.turn(atan2(d.x, d.z))
		else: n.rotation.y = lerp_angle(n.rotation.y, atan2(d.x, d.z), 1.0 - exp(-dt * 12.0))
	if n is Person: n.speed = v
	return o.way.is_empty()


static func _sprint(g: Game, o: Dictionary, secs: float) -> void:
	if o.sprint <= 0 or o.burst > 0.0 or o.slow > 0.0: return
	o.sprint -= 1
	o.burst = secs
	if o.has("near"): g.bark(Fresh.of(o.near), o.n)


static func _catch(g: Game, o: Dictionary, n: Person, gap: float, dt: float) -> void:
	if gap < REACH and o.t > 1.2: return _end("caught")
	if _far(o, gap, 38.0, dt): return
	if o.way.is_empty() and o.legs <= 0: # that's all there was in him
		n.speed = 0.0
		n.puffed = true
		n.face_to(g.norb.position)
		return
	if gap < 3.4: _sprint(g, o, 1.7)
	var v: float = Traits.pace(true, false) * by(FOOT) * _ease(o)
	if o.burst > 0.0: v = Traits.pace(true, false) * 1.22
	elif gap > 20.0: v = minf(v, 2.1)
	elif gap > 13.0: v *= 0.8
	if o.slow > 0.0: v *= 0.3
	if o.way.is_empty(): _next(g, o, n)
	_go(o, n, v, dt)


## Whichever street gets him farthest away from whoever's behind him.
static func _next(g: Game, o: Dictionary, n: Node3D) -> void:
	var p: Place = o.p
	o.legs -= 1
	var i := corner(p, n.position)
	var x: Dictionary = Roads.net(p).cross[i]
	if o.from < 0 and Vector2(x.x + 2.0 - n.position.x, x.z + 2.0 - n.position.z).length() > 9.0: # from somewhere along a street: to an end of it first
		o.from = i
		for q: Array in _streets(p, i) + [[i, Vector2.ZERO]]:
			if (curb(p, q[0], n.position) - n.position).normalized().dot((g.norb.position - n.position).normalized()) < 0.3 and (curb(p, q[0], n.position) - n.position).length() < 75.0:
				i = q[0]
				break
	else:
		var best := -INF
		var to := i
		for q: Array in _streets(p, i):
			var at := curb(p, q[0], n.position)
			var good := (at.distance_to(g.norb.position) - n.position.distance_to(at)) + (-30.0 if q[0] == o.from else 0.0) + randf() * 14.0
			if good > best:
				best = good
				to = q[0]
		o.from = i
		i = to
	o.way = Walks._path(p, n.position, curb(p, i, n.position))
	if o.way.is_empty(): o.legs = 0


static func _shake(g: Game, o: Dictionary, n: Person, gap: float, dt: float) -> void:
	var p: Place = o.p
	o.far = o.far + dt if gap > 20.0 or gap > 9.0 and not p.clear(n.position, g.norb.position) else maxf(0.0, o.far - dt)
	if o.far > 2.5: return _end("shaken")
	if gap < REACH and o.grace <= 0.0:
		o.grace = 5.0
		n.speed = 0.0
		o.then.call("asked")
		return
	if o.grace > 0.0 or o.rest > 0.0: # it all has to be written down
		n.speed = 0.0
		n.face_to(g.norb.position)
		return
	if o.side <= 0.0:
		if o.t > 1.0: o.rest = [3.0, 2.0, 1.4, 1.0][clampi(Settings.level, 0, 3)]
		o.side = 7.0 + float(o.rest)
	if o.slow > 0.0:
		n.speed = 0.0
		return
	o.look = float(o.get("look", 0.0)) - dt
	if o.look <= 0.0 or o.way.is_empty():
		o.look = 0.4
		o.way = Walks._path(p, n.position, p.nearest_free(g.norb.position))
	if gap > 1.0: _go(o, n, Traits.pace(true, false) * by(AFTER), dt)


static func _tail(g: Game, o: Dictionary, n: Node3D, gap: float, dt: float) -> void:
	if _far(o, gap, 46.0, dt): return
	if o.rest > 0.0: return
	if o.way.is_empty():
		if o.at > 0 and o.get("said", -1) != o.at: # it's got somewhere
			if gap > 13.0: return # it waits for him to see
			o.said = o.at
			o.rest = 3.0
			if o.has("stop"): o.stop.call(o.at - 1)
			return
		if o.at >= o.to.size(): return _end("there")
		o.way = road(o.p, n.position, o.to[o.at])
		o.at += 1
	var v: float = Bike.TOP * by(WHEELS) * _ease(o)
	if not Bike.on: v = minf(v, 2.3)
	elif gap < 5.0: v = maxf(v, Bike.speed * 1.04)
	elif gap > 24.0: v *= 0.45
	elif gap > 14.0: v *= 0.75
	if o.slow > 0.0: v *= 0.4
	if n.position.distance_to(o.way[0]) < 3.0: v = minf(v, 5.0) # around the corner
	o.v = move_toward(float(o.get("v", 0.0)), v, dt * 9.0)
	_go(o, n, o.v, dt)


static func _truck(g: Game, o: Dictionary, gap: float, dt: float) -> void:
	if _far(o, gap, 44.0, dt): return
	var c: Dictionary = o.car
	if gap < 7.0: _sprint(g, o, 3.0)
	var v: float = Bike.TOP * by(WHEELS) * _ease(o)
	if o.burst > 0.0: v = Bike.FAST * 1.12
	elif not Bike.on: v = minf(v, 3.0)
	elif gap > 24.0: v *= 0.5
	elif gap > 14.0: v *= 0.75
	if o.slow > 0.0: v *= 0.4
	c.top = v
	var cab: Vector3 = o.n.position + o.n.basis.z * 1.4
	var beside := ((cab - g.norb.position) * Vector3(1, 0, 1)).length() < 3.7
	if gap < 9.0 and float(c.get("v", 0.0)) < 0.6 and o.t > 3.0: beside = true # it's stuck behind somebody, and he can bang on the back
	o.near_ = float(o.get("near_", 0.0)) + dt if beside and o.burst <= 0.0 else maxf(0.0, float(o.get("near_", 0.0)) - dt * 0.5)
	if o.near_ > 0.9: _end("caught")


# ================================================================ a shout

const SHOUTS := ["HEY! Hat! Behind you!", "STOP! I've got a QUESTION!", "Citizen's PAUSE!", "I can run as well, you know! I just don't LIKE to!", "Somebody stop somebody!"]

## The lecture button, on foot, and the bell. True if there's somebody to hear it.
static func shout(g: Game, words := true) -> bool:
	if not on(): return false
	if now.shout > 0.0 or ((now.n.position - g.norb.position) as Vector3).length() > 18.0: return true
	now.shout = 5.0
	if now.burst <= 0.0: now.slow = 1.2 # not when they've only just been frightened
	if words: g.bark(Fresh.of(now.get("shouts", SHOUTS)))
	if now.n is Person: now.n.face_to(g.norb.position)
	return true


## Which way they are, when they're off the edge of the picture.
class Mark extends Control:
	func _init() -> void: mouse_filter = MOUSE_FILTER_IGNORE
	func _process(_dt: float) -> void: queue_redraw()
	func _draw() -> void:
		if not Chase.on() or not is_instance_valid(Chase.now.n) or Chase.now.g.tied(): return
		var g: Game = Chase.now.g
		var n: Node3D = Chase.now.n
		var at := g.stage.to_screen(n.position + Vector3(0, 1.0, 0))
		var r := Rect2(Vector2.ZERO, size).grow(-54.0)
		if r.has_point(at): return
		var to := at.clamp(r.position, r.end)
		if to.x > size.x - 240.0: to.y = maxf(to.y, g.ui.moods.get_global_rect().end.y + 44.0) # clear of the clock, and of how he's doing
		var d := (at - to).normalized()
		var k := 1.0 + 0.12 * sin(Chase.now.t * 7.0)
		draw_circle(to, 25.0 * k, Color(0.06, 0.06, 0.1, 0.78))
		draw_arc(to, 25.0 * k, 0, TAU, 32, UI.AMBER, 3.0, true)
		draw_colored_polygon(PackedVector2Array([to + d * 40.0 * k, to + d.rotated(2.2) * 14.0 + d * 26.0, to + d.rotated(-2.2) * 14.0 + d * 26.0]), UI.AMBER)
		var f := get_theme_default_font()
		var words := "%d" % roundi(n.position.distance_to(g.norb.position))
		draw_string(f, to + Vector2(-25, 7), words, HORIZONTAL_ALIGNMENT_CENTER, 50, 20, UI.TEXT)


# ================================================================ for the robots

## Somebody plays it: how well is `pace`, beside a full run. Gives how many seconds it took, or -1 if it isn't over in five minutes.
static func play(g: Game, pace: float, secs := 300.0) -> float:
	var dt := 1.0 / 15.0
	var t := 0.0
	var way := PackedVector3Array()
	var look := 0.0
	while on() and t < secs:
		var o := now
		t += dt
		if o.how == "truck": Traffic.run(g, dt)
		if not on(): break
		look -= dt
		var to: Vector3 = o.n.position
		if o.how == "truck": to += o.n.basis.z * 1.4 + o.n.basis.x * 2.4
		if o.how == "shake": to = curb(o.p, (corner(o.p, g.norb.position) + 5) % Roads.net(o.p).cross.size(), g.norb.position)
		if look <= 0.0 and (o.how != "shake" or way.is_empty()):
			look = 0.5
			way = Walks._path(o.p, g.norb.position, o.p.nearest_free(to))
		var left: float = (Bike.FAST if bike() else Traits.pace(true, false)) * pace * dt
		Bike.speed = left / dt if bike() else 0.0
		while left > 0.0 and not way.is_empty():
			var d := (way[0] - g.norb.position) * Vector3(1, 0, 1)
			g.norb.position += d.limit_length(left)
			if d.length() > left: break
			left -= d.length()
			way.remove_at(0)
		tick(g, dt)
	return t if not on() else -1.0

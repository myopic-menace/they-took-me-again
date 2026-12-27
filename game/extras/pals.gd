class_name Pals
extends RefCounted
## Somebody comes along: the same person he'd meet on any day, a few steps behind him, till they've done what they came for. Then they go home, and on with
## their day. Whoever's out with him isn't anywhere else (Astir leaves them be: "stays").


## Once a frame. `on`: they're out with him. When it stops being so, they go home as soon as nobody's looking.
static func with(g: Game, who: String, on: bool, dt: float) -> void:
	var p := g.place
	var w: Person = p.folk.get(who)
	if w == null: return
	if not on:
		if w.has_meta("pal") and (g.robot or g.busy == 0 and w.position.distance_to(g.norb.position) > 14.0 and not p.seen(w.position)): home(p, who)
		return
	if not w.has_meta("pal"):
		_take(w)
		if w.position.distance_to(g.norb.position) > 6.0: w.position = p.nearest_free(g.norb.position + Vector3(-1.4, 0, 1.0))
		Crane._trail = PackedVector3Array([w.position, g.norb.position])
	elif w.position.distance_to(g.norb.position) > 18.0: # he got a head start: the bus, or a door
		w.position = p.nearest_free(g.norb.position + Vector3(-1.4, 0, 1.0))
		Crane._trail = PackedVector3Array([w.position, g.norb.position])
	if g.busy == 0: Crane.tail(p, w, g.norb.position, dt, 6)
	if p.things.has("@" + who): p.things["@" + who]["at"] = w.position


## They come out to him, from wherever they were. `at` is the door they come out of.
static func call_(p: Place, who: String, at: Vector3) -> Person:
	var w: Person = p.folk[who]
	_take(w)
	w.position = p.nearest_free(at)
	Crane._trail = PackedVector3Array([w.position])
	return w


static func _take(w: Person) -> void:
	if not w.has_meta("home"): w.set_meta("home", [w.position, w.rotation.y, w.pose])
	for k: String in ["out", "stroll"]: if w.has_meta(k): w.remove_meta(k)
	w.set_meta("stays", true)
	w.set_meta("pal", true)
	w.pose = "stand"


static func home(p: Place, who: String) -> void:
	var w: Person = p.folk.get(who)
	if w == null or not w.has_meta("pal"): return
	var h: Array = w.get_meta("home")
	w.position = h[0]
	w.turn(h[1], true)
	w.pose = h[2]
	w.speed = 0.0
	for k: String in ["stays", "pal"]: w.remove_meta(k)
	if p.things.has("@" + who): p.things["@" + who]["at"] = w.position

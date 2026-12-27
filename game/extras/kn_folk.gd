class_name KnFolk
extends RefCounted
## People who come over for a minute because of something he's got good at (knacks.gd), and the few small things that belong to it.
## bring() has somebody stand where a scene needs them. If they're out already, that's who comes: they're out of sight till away().

const NAME := "kn_"

static var _here: Array = [] # {"p": place, "who": name, "n": person, "was": the one who was out already, "reach": how far he could talk to them, "go": path, "t": seconds}


## Somebody, for a scene. What they say comes from them, as it would if they'd been there all along.
static func bring(p: Place, who: String, at: Vector3, turn := 0.0, pose := "stand") -> Person:
	var q := {"p": p, "who": who, "was": p.folk.get(who), "reach": 0.0, "go": PackedVector3Array(), "t": 0.0, "leaving": false}
	if q.was != null and is_instance_valid(q.was):
		q.was.visible = false
		q.was.set_meta("aside", true) # or the place shows them again
		if p.things.has("@" + who):
			q.reach = p.things["@" + who].reach
			p.things["@" + who].reach = -9.0
	q.n = p.person(who, at.x, at.z, rad_to_deg(turn), pose, NAME + who)
	p.things["@" + NAME + who].reach = -9.0
	p.folk[who] = q.n
	if not p.things.has("@" + who): # everybody in folk has one of these
		p.things["@" + who] = p.things["@" + NAME + who].duplicate()
		q["lent"] = true
	Parks._carry(q.n, ParkWords.OUT.get(who, {}).get("with", ""))
	_here.append(q)
	return q.n


## Everybody who came goes back to what they were doing, at once. Only from behind a fade, or when he can't see them.
static func away() -> void:
	for q: Dictionary in _here: _end(q)
	_here.clear()


static func _end(q: Dictionary) -> void:
	if not is_instance_valid(q.p): return
	var p: Place = q.p
	var mine: bool = is_instance_valid(q.n) and (p.folk.get(q.who) == q.n or q.leaving and p.folk.get(q.who) == q.was)
	if mine: p.folk.erase(q.who)
	p.drop(NAME + q.who)
	if q.has("lent") and not (p.folk.has(q.who) and p.folk[q.who] != q.n): p.things.erase("@" + q.who)
	if q.was == null or not is_instance_valid(q.was): return
	q.was.remove_meta("aside")
	q.was.visible = true
	if mine: p.folk[q.who] = q.was
	if p.things.has("@" + q.who): p.things["@" + q.who].reach = q.reach


## They get up and walk off by themselves, while he does whatever he likes.
static func leave(g: Game) -> void:
	for q: Dictionary in _here:
		if q.leaving or not is_instance_valid(q.n): continue
		q.leaving = true
		if q.was != null and is_instance_valid(q.was): q.p.folk[q.who] = q.was # whatever they'd be doing by themselves, it's them who does it again
		q.n.pose = "stand"
		var from: Vector3 = q.p.nearest_free(q.n.position)
		q.n.position = from
		var to: Vector3 = q.was.position if q.was != null and is_instance_valid(q.was) and q.was.position.distance_to(from) < 22.0 else q.p.nearest_free(from + Vector3(12.0, 0, 5.0) * (1.0 if g.norb.position.x < from.x else -1.0))
		q.go = q.p.path(from, to)


## Walks somebody along. True when they've got there.
static func step(n: Person, way: PackedVector3Array, speed: float, dt: float) -> bool:
	var left := speed * dt
	while left > 0.0001 and not way.is_empty():
		var d := (way[0] - n.position) * Vector3(1, 0, 1)
		if d.length() < 0.06:
			way.remove_at(0)
			continue
		var s := d.limit_length(left)
		n.position += s
		n.turn(atan2(d.x, d.z))
		left -= s.length()
	n.speed = 0.0 if way.is_empty() else speed
	return way.is_empty()


static func tick(g: Game, dt: float) -> void:
	if _here.is_empty(): return
	for q: Dictionary in _here.duplicate():
		if not is_instance_valid(q.p) or q.p != g.place or not is_instance_valid(q.n):
			_end(q)
			_here.erase(q)
			continue
		if not q.leaving: continue
		q.t += dt
		var way: PackedVector3Array = q.go
		var there := step(q.n, way, 1.5, dt)
		q.go = way
		if there and q.t > 1.0 or q.t > 14.0 or q.t > 3.0 and q.n.position.distance_to(g.norb.position) > 17.0:
			_end(q)
			_here.erase(q)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"kn_crate": # an empty one, upside down: a step
			m.size = Vector3(0.7, 0.42, 0.55)
			m.box(Vector3(0, 0.38, 0), Vector3(0.7, 0.05, 0.55), Color("a8804a"), 1)
			for i in 3: m.box(Vector3(0, 0.08 + i * 0.12, 0.26), Vector3(0.7, 0.08, 0.03), Color("94703e"), 1).box(Vector3(0, 0.08 + i * 0.12, -0.26), Vector3(0.7, 0.08, 0.03), Color("94703e"), 1)
			for x: float in [-0.32, 0.32]: m.box(Vector3(x, 0.19, 0), Vector3(0.05, 0.38, 0.5), Color("7e5e34"), 1)
		"kn_tiny": # what holds the lid up. And, one day, something to sit on
			m.size = Vector3(0, 0, 0)
			_table(m, Vector3.ZERO, o.get("s", 1.0))
			if o.get("chair", false): _chair(m, Vector3(0.13, 0, 0.05), o.get("s", 1.0))
		"kn_tray": # rows and rows
			m.size = Vector3(1.3, 0.9, 0.7)
			m.box(Vector3(0, 0.82, 0), Vector3(1.3, 0.06, 0.7), Color("8a6a4a"), 1)
			for x: float in [-0.55, 0.55]: m.box(Vector3(x, 0.4, 0), Vector3(0.07, 0.8, 0.6), Color("6a4e34"), 1)
			for i in 15:
				var at := Vector3(-0.48 + i % 5 * 0.24, 0.85, -0.2 + i / 5 * 0.2)
				if o.get("chairs", false): _chair(m, at, 1.0)
				else: _table(m, at, 1.0)
		"kn_glint": # something only he'd stop for
			m.size = Vector3(0, 0, 0)
			m.ball(Vector3(0, 0.05, 0), Vector3(0.05, 0.05, 0.05), Color("9ad0ff"), 0, 1.6)
			m.cyl(Vector3(0, 0.012, 0), 0.2, 0.2, 0.008, Color("9ad0ff"), 0, 0.5, 18)
		"kn_card": # and what he leaves there
			m.size = Vector3(0, 0, 0)
			m.box(Vector3(0, 0.12, 0.03), Vector3(0.2, 0.25, 0.015), Color("f0c83a")).box(Vector3(0, 0.12, -0.03), Vector3(0.2, 0.25, 0.015), Color("d8b02a"))
			m.say(Vector3(0, 0.13, 0.042), Vector3.ZERO, str(int(o.get("n", 1))), 0.17, Color("1e1a14"), "bold")
		"kn_tape": # the end of a race
			m.size = Vector3(0, 0, 0)
			for x: float in [-1.1, 1.1]: m.cyl(Vector3(x, 0, 0), 0.14, 0.11, 0.05, Color("5a5a60")).bar(Vector3(x, 0, 0), Vector3(x, 1.25, 0), 0.03, Color("e8e4d8"))
			m.box(Vector3(0, 1.0, 0), Vector3(2.2, 0.09, 0.012), Color("e8483a"))
			m.box(Vector3(0, 1.42, 0), Vector3(1.0, 0.34, 0.03), Color("f4f0e4")).say(Vector3(0, 1.42, 0.02), Vector3.ZERO, "FINISH", 0.22, Color("c83a2a"), "bold")
		"kn_can":
			m.size = Vector3(0, 0, 0)
			m.cyl(Vector3.ZERO, 0.09, 0.09, 0.22, Color(o.get("c", "8a3a2a"))).cyl(Vector3(0, 0.22, 0), 0.094, 0.094, 0.02, Color("d8d4cc")).box(Vector3(0, 0.12, 0.088), Vector3(0.12, 0.1, 0.012), Color("f0ead8"))
		_: return false
	return true


static func _table(m: Kit.Mesher, at: Vector3, s: float) -> void:
	m.cyl(at + Vector3(0, 0.075 * s, 0), 0.055 * s, 0.055 * s, 0.012 * s, Color("f8f8f4"), 0, 0, 14)
	for i in 3:
		var a := i * TAU / 3.0
		m.bar(at + Vector3(cos(a), 0, sin(a)) * 0.042 * s, at + Vector3(cos(a) * 0.036 * s, 0.076 * s, sin(a) * 0.036 * s), 0.007 * s, Color("f0f0ec"))


static func _chair(m: Kit.Mesher, at: Vector3, s: float) -> void:
	var c := Color("c8904a")
	m.box(at + Vector3(0, 0.042, 0) * s, Vector3(0.05, 0.008, 0.05) * s, c).box(at + Vector3(0, 0.075, -0.022) * s, Vector3(0.05, 0.05, 0.007) * s, c)
	for x: float in [-0.02, 0.02]: for z: float in [-0.02, 0.02]: m.box(at + Vector3(x, 0.02, z) * s, Vector3(0.007, 0.04, 0.007) * s, c)

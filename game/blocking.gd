class_name Blocking
extends RefCounted
## Somebody who says they're doing a thing goes to where it's done. In the middle of a case's talk (Story._case_talk):
##   [null, "go:Mom:stove"]       she walks over to the stove, and gets on with it, with her back to him till the talk's over
##   [null, "go:Mom,Norb:stove"]  the same, and he goes along and stands beside her
##   [null, "go:Mom:Norb"]        she comes over to him
##   [null, "turn:Mom"]           she stops what she's doing, and looks round at him
##   [null, "pose:Mom:hold"]      how she stands from here on (person.gd)
## Whoever's there already only turns to it. Afterwards they stay there until he's gone, and then they're back at their day.

static var anywhere := false # a test that has the talks without going to where they are

const BESIDE := 1.15 # how far apart two people stand at the same thing


static func is_one(l: Array) -> bool:
	return l[0] == null and (l[1] as String).get_slice(":", 0) in ["go", "turn", "pose"]


static func run(s: Story, l: Array) -> void:
	var q := (l[1] as String).split(":")
	var g := s.g
	match q[0]:
		"go": await go(g, q[1].split(","), q[2])
		"turn":
			var p := who(g, q[1])
			if p == null: return
			p.remove_meta("at_work")
			g.face(p, g.norb)
			g.face(g.norb, p)
		"pose":
			var p := who(g, q[1])
			if p: p.pose = q[2]


static func who(g: Game, n: String) -> Person:
	return g.norb if n == G.hero else g.place.folk.get(n)


## Whether somebody's in the middle of something, so they don't look up for every line.
static func working(p: Person) -> bool: return p.has_meta("at_work")


## The talk's over.
static func rest(g: Game) -> void:
	for p: Variant in g.place.folk.values() + [g.norb]:
		if is_instance_valid(p) and p.has_meta("at_work"): p.remove_meta("at_work")


## Where to stand to use a thing: in front of it.
static func front(p: Place, what: String) -> Vector3:
	var n: Node3D = p.things[what].node
	var at: Vector3 = p.things[what].at
	return p.nearest_free(at + Vector3(sin(n.rotation.y), 0, cos(n.rotation.y)) * 1.05)


## And where the next one stands: whichever side there's room, and not in anybody.
static func beside(p: Place, at: Vector3, from: Vector3) -> Vector3:
	var best := Vector3.INF
	for i in 8:
		var by := p.nearest_free(at + Vector3(BESIDE, 0, 0).rotated(Vector3.UP, i * PI / 4.0))
		if by.distance_to(at) < 0.85 or by.distance_to(at) > 2.0 or not p.clear(by, at): continue
		if not best.is_finite() or by.distance_to(from) < best.distance_to(from): best = by
	return best if best.is_finite() else from


static func go(g: Game, names: Array, what: String) -> void:
	var here := g.place
	var to_norb := what == G.hero
	if not to_norb and not here.things.has(what):
		if g.robot and not anywhere: push_error("ROBOT FAILED: %s can't go to the %s, there isn't one in %s" % [names[0], what, here.key])
		return
	var at: Vector3 = beside(here, g.norb.position, who(g, names[0]).position if who(g, names[0]) else g.norb.position) if to_norb else front(here, what)
	var left := [0]
	g.hush()
	for i in names.size():
		var p := who(g, names[i])
		if p == null:
			if g.robot and not anywhere: push_error("ROBOT FAILED: %s isn't here to go to the %s" % [names[i], what])
			continue
		var to := at if i == 0 else beside(here, at, p.position)
		left[0] += 1
		_one(g, p, to, i * 0.35, left)
	while left[0] > 0 and g.place == here: await g.get_tree().process_frame
	if g.place != here: return
	for i in names.size():
		var p := who(g, names[i])
		if p == null: continue
		if to_norb: g.face(p, g.norb)
		else: p.face_to(here.things[what].node.global_position)
		if i == 0 and not to_norb: p.set_meta("at_work", what)
	if to_norb: g.face(g.norb, who(g, names[0]))


static func _one(g: Game, p: Person, to: Vector3, late: float, left: Array) -> void:
	if p.pose in ["sit", "lie", "asleep", "ground", "type"]:
		p.pose = "stand"
		p.position = g.place.nearest_free(Vector3(p.position.x, 0, p.position.z))
	if p != g.norb:
		if not p.has_meta("home"): p.set_meta("home", [p.position, p.rotation.y, p.pose])
		p.set_meta("stays", true)
		if p.has_meta("out"): p.remove_meta("out")
		if p.has_meta("stroll"): p.remove_meta("stroll")
	if p.position.distance_to(to) > 0.7:
		if late > 0.0: await g.wait(late)
		await g.walk(p, to, 2.6)
		if g.robot and is_instance_valid(p) and p.position.distance_to(to) > 1.0: push_error("ROBOT FAILED: %s couldn't get there (%s)" % [p.who, to])
	left[0] -= 1

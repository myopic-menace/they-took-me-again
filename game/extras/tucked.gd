class_name Tucked
extends RefCounted
## Somewhere to hide. Anything whose id begins with "hide" is one: he gets in, and nobody can see him till he steps out. Lockers and the
## museum's empty cases were here first. These three are for everywhere else, and each of them looks different from the ordinary kind: it's
## open, it's dark in there, and there's room for him.
##   Tucked.put(p, "closet", "hide_x", x, z, turn)     doors standing open. Against a wall
##   Tucked.put(p, "bush", "hide_y", x, z)             twice the size of a bush, with a hole in the front
##   Tucked.put(p, "bin", "hide_z", x, z, turn)        a big green one, with its lid up
## It's no good if somebody's watching him get in: whoever saw him (q.onto) goes on seeing him in there, till he gets out and away.

const KINDS := {"closet": ["A closet", "Get in the closet", 1.2], "bush": ["A big bush", "Get in the bush", 1.35], "bin": ["A big bin", "Get in the bin", 1.35]}
const EYES := {"closet": Vector3(0.04, 1.52, 0.2), "bush": Vector3(0, 0.62, 0.62), "bin": Vector3(0, 1.2, 0.3)} # where he looks out
const NOISE := {"bush": "rustle", "bin": "clunk"}
const SAW := {"closet": ["I can see you, you know. It's a closet.", "I watched you get in there."], "bush": ["That bush has got a hat on.", "I can see you, you know. It's a bush."], "bin": ["That's not trash day.", "I watched you get in there."], "": ["I can see you in there, you know."]}
const IN := {"closet": ["Mothballs. The smell of SECRETS.", "It's roomy. I've had smaller apartments. I've had NO apartments."], "bush": ["I'm foliage.", "Something in here's got a nest. We've agreed not to talk."],
	"bin": ["It's been rinsed. Somebody RINSES it. Who are these people?", "It's recycling. I'm being USED again."]}
const OOPS := ["They WATCHED me get in. It doesn't count.", "It only works if nobody's looking!"]

static var _eyes: Node3D = null
static var _t := 0.0


static func put(p: Place, kind: String, id: String, x: float, z: float, turn := 0.0) -> Node3D:
	var n := p.put("tk_" + kind, x, z, turn, {}, Places.u(id, KINDS[kind][0], "", {"reach": KINDS[kind][2]}))
	n.set_meta("tuck", kind)
	return n


## Around town there's one every fifty metres or so, on the strip of grass across from the houses: bushes where people live, bins downtown.
## The rest of the town makes way for them (Streets.settle). KEEP_OFF is where something else needs the room: [row, from x, to x].
const EVERY := 52
const KEEP_OFF := [["w", -57, -8], ["n", -62, -8], ["y", 233, 302], ["u", 233, 302], ["k", 83, 137]]
const OLD := [["bush", 75.5, 33.4], ["bush", 101.5, 33.2], ["bush", 23.5, 60.8], ["bin", 83.5, 61.2], ["bush", 59.5, 72.6]] # and by his own house

static func street(p: Place) -> void:
	for i in OLD.size(): _plant(p, OLD[i][0], "hide_tw_%d" % i, OLD[i][1], OLD[i][2])
	for row: String in Streets.ROWS:
		var z: int = Streets.ROWS[row][1]
		for q: Array in Streets.ROWS[row][2]:
			if q[2] > Streets.STAGE: continue
			for i in range(ceili((q[0] + 14) / float(EVERY)), floori((q[1] - 8) / float(EVERY)) + 1):
				var x := i * EVERY + 11.0 + (z / 28 % 3) * 7.0
				if KEEP_OFF.any(func(k: Array) -> bool: return k[0] == row and x > k[1] and x < k[2]): continue
				var at := Vector3(x, 0, z + 8.6)
				if x > q[1] - 4 or not Streets._clear(x, z) or p.within(int(x), z + 9) == false or p.room_of(at) >= 0 or p.hits(at, 0.9) or p.underfoot(at) not in [6, 13]: continue
				if Streets.GROUNDS.values().any(func(r: Array) -> bool: return Rect2(r[0]).grow(1.5).has_point(Vector2(at.x, at.z))): continue
				_plant(p, "bin" if q[0] >= 118 and q[0] < 306 and row in ["m", "g", "b", "c"] else "bush", "hide_tw_%s%d" % [row, int(x)], x, z + 8.6)


## Any tree that would stand over it goes.
static func _plant(p: Place, kind: String, id: String, x: float, z: float) -> void:
	for n: Variant in p.get_meta("greens", []):
		if not is_instance_valid(n) or n.get_meta("kind", "") not in ["tree", "pine"] or Vector2(n.position.x - x, n.position.z - z).length() > 3.0: continue
		p.unblock(n)
		p._trees.erase(n)
		n.free()
	put(p, kind, id, x, z)


static func kind_of(g: Game, id: String) -> String:
	var n: Variant = g.place.things.get(id, {}).get("node")
	return n.get_meta("tuck", "") if is_instance_valid(n) else ""


static func verb(id: String) -> String:
	if not id.begins_with("hide") or Game.me == null or Game.me.place == null: return ""
	var k := kind_of(Game.me, id)
	return KINDS[k][1] if k != "" else "Get in the case" if id.begins_with("hide_case") else ""


static func get_in(g: Game, id: String) -> void:
	var k := kind_of(g, id)
	var n: Node3D = g.place.things[id].node
	g.locker = id
	g.route = PackedVector3Array()
	g.norb.visible = false
	Sound.play(NOISE.get(k, "door"))
	_shake(n, k)
	var by: Person = null
	for q: Dictionary in g.guards:
		q["onto"] = is_instance_valid(q.p) and q.saw > 0.0 and not g.story.let_by and not Nabbed.fooled()
		if q.onto: by = q.p
	if by != null:
		g.ui.bark(by, Fresh.of(SAW[k]), Color("ffb050"), 2.0)
		g.ui.toast("Somebody saw that", Fresh.of(OOPS), UI.AMBER)
	elif IN.has(k) and not Extras.box("tucked").has(k): # once for each kind
		Extras.box("tucked")[k] = 1
		g.bark(IN[k].pick_random())
	if EYES.has(k):
		_eyes = Kit.prop("tk_eyes", {})
		n.add_child(_eyes)
		_eyes.position = EYES[k]
		_t = 0.0


static func get_out(g: Game) -> void:
	if g.locker == "": return
	var k := kind_of(g, g.locker)
	if g.place.things.has(g.locker): _shake(g.place.things[g.locker].node, k)
	g.locker = ""
	g.norb.visible = true
	Sound.play(NOISE.get(k, "door"))
	for q: Dictionary in g.guards: q.erase("onto")
	_shut_eyes()


static func _shut_eyes() -> void:
	if is_instance_valid(_eyes): _eyes.queue_free()
	_eyes = null


static func _shake(n: Node3D, k: String) -> void:
	if k == "" or not n.is_inside_tree(): return
	var t := n.create_tween()
	for i in 4: t.tween_property(n, "scale", Vector3.ONE * (1.05 if i % 2 == 0 else 0.98) if i < 3 else Vector3.ONE, 0.07)


## He blinks. It's how anybody can tell where he is.
static func tick(g: Game, dt: float) -> void:
	if _eyes == null: return
	if not is_instance_valid(_eyes) or g.locker == "":
		_shut_eyes()
		return
	_t += dt
	_eyes.scale.y = 0.12 if fmod(_t, 2.7) > 2.55 else 1.0


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("tk_"): return false
	var black := Color("0c0a0c")
	match kind:
		"tk_eyes":
			m.size = Vector3.ZERO
			for s: float in [-0.075, 0.075]: m.ball(Vector3(s, 0, 0), Vector3(0.055, 0.06, 0.03), Color("f4f4ec"), 0, 0.9).ball(Vector3(s, -0.005, 0.026), Vector3(0.022, 0.026, 0.012), black)
		"tk_closet":
			m.size = Vector3(1.3, 2.1, 0.7)
			var wood := Color("a87848")
			m.box(Vector3(0, 1.05, -0.3), Vector3(1.3, 2.1, 0.06), black).box(Vector3(-0.62, 1.05, 0), Vector3(0.07, 2.1, 0.62), wood, 1).box(Vector3(0.62, 1.05, 0), Vector3(0.07, 2.1, 0.62), wood, 1)
			m.box(Vector3(0, 2.12, 0), Vector3(1.4, 0.1, 0.72), wood.lightened(0.12), 1).box(Vector3(0, 0.05, 0), Vector3(1.3, 0.1, 0.62), wood.darkened(0.3), 1).box(Vector3(0, 1.05, -0.2), Vector3(1.18, 1.96, 0.05), Color("17110f"))
			m.bar(Vector3(-0.58, 1.86, 0), Vector3(0.58, 1.86, 0), 0.02, Color("c8c8cc")) # a rail, and what's pushed up to the ends of it
			for q: Array in [[-0.48, "6a3a4a"], [-0.38, "3a4a6a"], [0.46, "5a6a3a"]]: m.box(Vector3(q[0], 1.35, -0.02), Vector3(0.07, 0.9, 0.4), Color(q[1]))
			for s: float in [-1.0, 1.0]: # both doors open wide
				m.at(Vector3(s * 0.65, 0, 0.3), Vector3(0, s * 62.0, 0)).box(Vector3(-s * 0.0, 1.05, 0.3), Vector3(0.05, 1.96, 0.6), wood.lightened(0.08), 1)
				for i in 6: m.box(Vector3(-s * 0.03, 1.72 - i * 0.09, 0.3), Vector3(0.03, 0.03, 0.42), wood.darkened(0.35))
				m.ball(Vector3(-s * 0.04, 1.0, 0.54), Vector3(0.035, 0.035, 0.035), Color("e0c060"), 0, 0.4).at()
		"tk_bush":
			m.size = Vector3(1.3, 1.2, 1.1)
			var leaf := Color("4f8a3a")
			for i in 9:
				var a := TAU * i / 9.0
				if sin(a) > 0.8: continue # it's open in front
				m.ball(Vector3(cos(a) * 0.52, 0.5 + (i % 2) * 0.2, sin(a) * 0.4), Vector3(0.42, 0.44, 0.38), Color(leaf.lightened((i % 3) * 0.05), 0.02), 6, 0, 5, 8)
			m.ball(Vector3(0, 1.1, -0.1), Vector3(0.66, 0.38, 0.5), Color(leaf.lightened(0.12), 0.02), 6, 0, 5, 9)
			m.ball(Vector3(0, 0.56, 0.32), Vector3(0.44, 0.54, 0.28), black, 0, 0, 6, 10)
			for i in 7: # the edge of the hole
				var a := PI * i / 6.0
				m.ball(Vector3(cos(a) * 0.5, 0.42 + sin(a) * 0.62, 0.42), Vector3(0.17, 0.16, 0.14), Color(leaf.lightened(0.2), 0.02), 6, 0, 4, 6)
			m.box(Vector3(0, 0.012, 0.8), Vector3(0.7, 0.02, 0.5), Color("7a5c3c"), 12) # it's been walked into before
		"tk_bin":
			m.size = Vector3(1.4, 1.2, 1.0)
			var green := Color("3a9a6a")
			m.box(Vector3(0, 0.14, 0), Vector3(1.3, 0.08, 0.9), green.darkened(0.4))
			for s: float in [-1.0, 1.0]:
				m.box(Vector3(s * 0.66, 0.6, 0), Vector3(0.07, 0.96, 0.96), green)
				m.box(Vector3(0, 0.6, s * 0.45), Vector3(1.36, 0.96, 0.07), green.lightened(0.05))
				for z: float in [-0.36, 0.36]: m.cyl(Vector3(s * 0.55, 0, z), 0.09, 0.09, 0.1, Color("22242a"), 0, 0, 8)
			m.box(Vector3(0, 0.98, 0), Vector3(1.24, 0.03, 0.84), black).box(Vector3(0, 1.09, 0.47), Vector3(1.42, 0.07, 0.1), green.lightened(0.18))
			m.box(Vector3(0, 0.62, 0.49), Vector3(0.5, 0.34, 0.01), Color("e8f0e8")).say(Vector3(0, 0.62, 0.5), Vector3.ZERO, "EMPTY", 0.13, Color("2a5a40"))
			m.at(Vector3(0, 1.1, -0.45), Vector3(-72, 0, 0)).box(Vector3(0, 0.03, 0.46), Vector3(1.4, 0.06, 0.94), green.darkened(0.12)).at() # its lid's up, against the back
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: tucked, " + t)
	await g.go("museum", "rope")
	await g.ui.fade(0.0, 0.01)
	var p := g.place
	var at := Vector3(36.0, 0, 26.0)
	for k: String in KINDS:
		put(p, k, "hide_test_" + k, at.x, at.z - 1.2)
		if verb("hide_test_" + k) != KINDS[k][1]: bad.call("nothing says it's a " + k)
		g.guards.clear()
		var who := g.guard("Night Guard Phil", "Night Guard Phil", [at + Vector3(0, 0, 2.0)], {"speed": 0.0})
		who.turn(PI, true)
		var q: Dictionary = g.guards[0]
		g.norb.position = at
		get_in(g, "hide_test_" + k)
		for i in 20: g._guards(0.05)
		if g.norb.visible or q.saw > 0.0: bad.call("he can be seen in the " + k)
		get_out(g)
		if not g.norb.visible or g.locker != "": bad.call("he can't get out of the " + k)
		for i in 4: g._guards(0.05)
		if q.saw <= 0.0: bad.call("nobody sees him beside the " + k)
		get_in(g, "hide_test_" + k)
		var was: float = q.saw
		for i in 8: g._guards(0.05)
		if q.saw <= was: bad.call("he's forgotten him in the " + k)
		q.saw = 0.0
		get_out(g)
		if q.has("onto"): bad.call("he still sees him")
		p.remove("hide_test_" + k)
		p.drop(who.who)
	g.guards.clear()
	print("ROBOT and nobody saw him")

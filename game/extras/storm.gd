class_name Storm
extends RefCounted
## After a storm. The first time there's a tree down across Custard Street (what comes of that: sd_lent.gd), and the next time one block's
## got no power. After that it's one or the other, somewhere quiet, and it's seen to by the day after. There's never more than one,
## nothing comes down where he can see it or near anything he's working on, and there's always a way around on foot.
## SPOILERS: docs/spoilers/bigday-SPOILERS.md
##
## Extras.box("storm"): "seen" how many storms he's had when it last left something, "on" what it is now (a key of TREES, or "block"), "since",
## "day", "n" how many there have been, "told" he's been told, "cut" once there's a gap in it.

const FACTS := ["They had two man saws in Rome. So somebody in Rome had to say, \"Your turn.\"",
	"The oldest tree in California's got a name, and nobody's allowed to say where it is. It's in WITNESS PROTECTION.",
	"Lightning's as wide as a thumb. All that noise, and it's a thumb."]
## Which street it's over: where the trunk crosses the south sidewalk, and what the street's called. They come down to the north.
const TREES := {"custard": [21.0, 127.2, "Custard Street"], "waffle": [158.0, 15.2, "Waffle Street"], "gravy": [336.4, 71.2, "Gravy Boulevard"]}
const BLOCK := Rect2(-47, 160, 97, 24) # Pickle Street, from Whisk Lane's end to Spoon Lane
const BOX := [26.2, 176.7]
const LENGTH := 1500.0 # how long one stays, where the days don't go round
const ROOM := 25.0 # and how far it keeps from whatever he's after

static var force := "" # for tests and pictures


static func box() -> Dictionary: return Extras.box("storm")
static func on() -> String: return force if force != "" else str(box().get("on", ""))
static func tree() -> String: return on() if TREES.has(on()) else ""
static func at(k: String) -> Vector3: return Vector3(TREES[k][0], 0, TREES[k][1]) if TREES.has(k) else Vector3(BOX[0], 0, BOX[1])
static func dark(p: Place) -> bool: return p != null and p.key == "pudding" and on() == "block"
static func in_block(q: Vector3) -> bool: return BLOCK.has_point(Vector2(q.x, q.z))


# ================================================================ when

## Whatever he's after at the moment is nowhere near there.
static func clear(g: Game, k: String) -> bool:
	if k == "custard" and (Clients.on("cl_twice") or Clients.on("tn2") and Clients.at("tn2") >= 3): return false # the Petersons are wanted somewhere else
	var to: Variant = g.story.target()
	if to is Vector3 and (to as Vector3).distance_to(at(k)) < ROOM: return false
	return g.place.key != "pudding" or g.norb.position.distance_to(at(k)) > 60.0


static func next() -> String:
	if Sides.at("sd_lent") == Sides.NONE: return "custard"
	var n := int(box().get("n", 0))
	return "block" if n % 2 == 1 else "waffle" if n % 4 == 2 else "gravy"


static func due(g: Game) -> bool:
	if on() != "" or g.story.chapter() < 3 or Cases.closed() < 6 or BigDay.kind() != "" or not BigDay.calm(g) or g.weather.kind != "": return false
	return int(G.looked.get("wx_storm", 0)) > int(box().get("seen", 0))


static func begin(g: Game, k: String) -> void:
	box().merge({"on": k, "seen": int(G.looked.get("wx_storm", 0)), "since": G.seconds, "day": Hours.days(), "told": false, "n": int(box().get("n", 0)) + 1}, true)
	box().erase("cut")
	if k == "custard" and Sides.at("sd_lent") == Sides.NONE: Sides.put("sd_lent", Sides.WAITING)
	if g.place.key == "pudding": Extras.people(g.place)


## Somebody from the county's been. The one with the Petersons at it waits till they're done.
static func over(g: Game) -> bool:
	var k := on()
	if k == "" or force != "": return false
	if k == "custard" and Sides.at("sd_lent") != Sides.DONE: return false
	if k != "block" and g.place.key == "pudding" and g.norb.position.distance_to(at(k)) < 60.0: return false
	if k != "block" and g.story.target() is Vector3 and (g.story.target() as Vector3).distance_to(at(k)) < ROOM: return true
	if k == "block" and Hours.whole() and WeeHours.between(6.0, 18.0) and Hours.days() != int(box().get("day", 0)): return true
	return Hours.days() > int(box().get("day", 0)) + 1 if Hours.whole() else G.seconds - float(box().get("since", 0.0)) > LENGTH


static func end(g: Game) -> void:
	box()["on"] = ""
	box().erase("cut")
	if g.place.key != "pudding": return
	_set_out(g.place)
	g.stage.relight()


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0: return
	_t = 1.0
	if not g.robot and force == "":
		if on() == "" and due(g):
			var k := next()
			if clear(g, k): begin(g, k)
		elif over(g): end(g)
		elif on() != "" and not box().get("told", false) and g.place.key == "pudding" and g.place.inside < 0 and g.busy == 0 and G.seconds - float(box().get("since", 0.0)) > 20.0:
			box()["told"] = true
			if on() == "block": g.ui.toast("After the storm", "The power's out on Pickle Street. Only on ONE block.", Color("ffb870"))
			else: g.ui.toast("After the storm", "There's a tree down across %s. Nothing's getting through there with WHEELS on." % TREES[on()][2], Color("b8d0a0"))
	if g.place.key != "pudding": return
	_set_out(g.place)
	if dark(g.place): _torch(g.place)


# ================================================================ what's there

static func people(p: Place) -> void: _set_out(p)


static func _set_out(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	for k: String in TREES:
		var id := "st_tree_" + k
		if tree() == k and not p.things.has(id): _fell(p, k, box().has("cut"))
		elif tree() != k and p.things.has(id): _haul(p, k)
	var out := dark(p)
	var turned: bool = p.things.has("st_box") and p.get_meta("st_red", out) != out
	if turned: p.remove("st_box")
	if (out or turned) and not p.things.has("st_box"):
		p.set_meta("st_red", out)
		BigDay.plugged(p.put("st_box", BOX[0], BOX[1], 0, {"on": not out}, {"id": "st_box", "name": "A box on a post, with a %s light" % ("red" if out else "green"), "reach": 1.3}))
	elif not out and p.things.has("st_box") and not _near(30.0): p.remove("st_box")
	if p.get_meta("st_dark", false) == out: return
	p.set_meta("st_dark", out)
	RenderingServer.global_shader_parameter_set("dead_block", Vector4(BLOCK.position.x, BLOCK.position.y, BLOCK.end.x, BLOCK.end.y) if out else Vector4.ZERO)
	for n: GeometryInstance3D in _lamps(p): n.set_instance_shader_parameter("candle", 0.0)
	if out: for n: GeometryInstance3D in _lamps(p).slice(1, 2): n.set_instance_shader_parameter("candle", 0.35) # one candle
	elif Hours.dark(G.hour): for n: GeometryInstance3D in _lamps(p).slice(0, 1): n.set_instance_shader_parameter("candle", 0.45) # he's still up, and he's still got it on
	if Game.me.stage: Game.me.stage.relight()


static func _near(far: float) -> bool: return Game.me.norb != null and Game.me.norb.position.distance_to(at("block")) < far


## Everybody's window on that block, the nearest to the box first.
static func _lamps(p: Place) -> Array:
	var l: Array = p.get_meta("hs_lamps", []).map(func(q: Array) -> GeometryInstance3D: return q[1]).filter(func(n: GeometryInstance3D) -> bool: return is_instance_valid(n) and in_block(n.global_position))
	l.sort_custom(func(a: Node3D, b: Node3D) -> bool: return a.global_position.distance_squared_to(at("block")) < b.global_position.distance_squared_to(at("block")))
	return l


## The rest of them have gone to bed, and one's playing flashlight tag.
static func _torch(p: Place) -> void:
	var l := _lamps(p)
	if not l.is_empty(): l[0].set_instance_shader_parameter("candle", [0.0, 0.75, 0.2, 0.0, 0.9, 0.45][randi() % 6])


## Down it comes. The one that stood there is the one that's lying there.
static func _fell(p: Place, k: String, cut: bool) -> void:
	var q := at(k)
	for n: Variant in p._trees:
		if is_instance_valid(n) and n.visible and Vector2(n.position.x - q.x, n.position.z - q.z - 4.0).length() < 3.2:
			n.visible = false
			n.set_meta("st_down", k)
			p.unblock(n)
	var t := p.put("st_tree", q.x, q.z, 0, {"cut": cut}, {"id": "st_tree_" + k, "name": "A tree, lying down", "reach": 2.6, "free": true})
	for b: Array in ([[-5.6, 4.6, 3.4], [2.1, 2.2, 1.5]] if cut else [[-3.4, 9.0, 3.4], [2.1, 2.2, 1.5]]): p.block(q + Vector3(0, 0, b[0]), Vector3(b[2], 1.2, b[1]), 0.0, t)
	p._mark_paths(Rect2i(int(q.x) - 4, int(q.z) - 10, 9, 16))


static func _haul(p: Place, k: String) -> void:
	p.remove("st_tree_" + k)
	for n: Variant in p._trees:
		if is_instance_valid(n) and n.has_meta("st_down") and n.get_meta("st_down") == k: n.queue_free() # it doesn't get up again
	p._trees.assign(p._trees.filter(func(n: Variant) -> bool: return is_instance_valid(n) and not n.is_queued_for_deletion()))


## There's a gap in it, about as wide as a Peterson.
static func open(g: Game) -> void:
	box()["cut"] = true
	if not g.place.things.has("st_tree_custard"): return
	g.place.remove("st_tree_custard")
	_fell(g.place, "custard", true)


static func verb(id: String) -> String: return "Look at the tree" if id.begins_with("st_tree_") else "Push it back up" if id == "st_box" and dark(Game.me.place) else "Look at it" if id == "st_box" else ""
static func wants(id: String) -> bool: return id == "st_box" and dark(Game.me.place)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("st_tree_"):
		if id == "st_tree_custard" and Sides.at("sd_lent") != Sides.DONE: g.bark(Fresh.of(["It's all the way across. You'd have to walk AROUND it. That's four seconds.", "It came down between two Petersons. It didn't pick a side.", "It's got an old bird's nest in it. They'd already moved out. They knew."]))
		else: g.bark(Fresh.of(["The county's put a tag on it. \"TREE.\" So they've got that far.", "It's still got all its leaves. Nobody's told it.", "It'll be gone tomorrow. I can walk around it till then."]))
		return true
	if id != "st_box": return false
	if not dark(g.place):
		g.bark("It's green now. I did that.")
		return true
	g.lock()
	await g.talk([["Norb", "\"TRIPPED. PUSH UP TO RESET.\" The whole block's dark, and there's a sign."]])
	g.norb.pose = "hold"
	await g.wait(0.5)
	Sound.play("clunk")
	g.norb.pose = "stand"
	g.cam(at("block") + Vector3(0, 0, -2.0), 15.0)
	await g.wait(0.9)
	if force == "block": force = ""
	box()["on"] = ""
	_set_out(g.place)
	g.stage.relight()
	Sound.play("chime")
	await g.wait(1.4)
	g.cam_back()
	g.loose()
	const KID := "Some Kid"
	if Hours.dark(g.hour): await g.talk([[KID, "[From a window.] HEY! I was winning!"], ["Norb", "At what?"], [KID, "Flashlight tag!"], ["Norb", "Against who?"], [KID, "Nobody else had a flashlight!"]])
	else: await g.talk([[KID, "[From a window.] HEY! I was winning!"], ["Norb", "At what?"], [KID, "Hide and seek! I was in the closet!"], ["Norb", "Who's looking for you?"], [KID, "Nobody, yet!"]])
	Purse.earn(g, 5, "It was in the box, in an envelope. \"FOR WHOEVER READS THE SIGN.\"")
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"st_tree": _tree(m, o.get("cut", false))
		"st_box":
			m.size = Vector3(0.4, 1.5, 0.3)
			m.bar(Vector3(0, 0, 0), Vector3(0, 1.0, 0), 0.05, Color("6a6e72")).soft(Vector3(0, 1.25, 0), Vector3(0.46, 0.6, 0.24), 0.04, Color("7a8a80"))
			m.box(Vector3(0, 1.33, 0.125), Vector3(0.34, 0.2, 0.01), Color("f0e8d0")).say(Vector3(0, 1.36, 0.135), Vector3.ZERO, "TRIPPED?", 0.075, Color("a8302a"), "bold").say(Vector3(0, 1.28, 0.135), Vector3.ZERO, "PUSH UP", 0.075, Color("a8302a"), "bold")
			m.bar(Vector3(0.28, 1.14, 0), Vector3(0.36, 1.26 if o.get("on", false) else 1.02, 0.08), 0.022, Color("c83a2a"))
			m.ball(Vector3(0, 1.6, 0), Vector3(0.05, 0.05, 0.05), Color("4aff6a") if o.get("on", false) else Color("ff4a34"), 0, 1.6)
			m.light(Vector3(0, 1.6, 0.4), Color("50ff70") if o.get("on", false) else Color("ff5a40"), 0.8, 3.0)
		_: return false
	return true


## The roots are to the south, at +5 or so, and the top of it's to the north, over the far sidewalk.
static func _tree(m: Kit.Mesher, cut: bool) -> void:
	m.size = Vector3(1.4, 1.6, 9.0)
	var bark := Color("4a3828")
	var earth := Color("4a3626")
	var wood := Color("d8b078")
	var rng := RandomNumberGenerator.new()
	rng.seed = 82
	m.ball(Vector3(0, 0.0, 3.6), Vector3(1.25, 0.05, 0.8), Color("33261c"))
	m.ball(Vector3(0, 0.75, 3.1), Vector3(1.15, 1.1, 0.34), earth, 0, 0, 6, 11).ball(Vector3(0.35, 0.5, 3.3), Vector3(0.6, 0.6, 0.34), earth.darkened(0.12), 0, 0, 5, 8)
	for i in 13:
		var a := i * TAU / 13.0 + rng.randf() * 0.3
		var far := 0.9 + rng.randf() * 0.65
		m.bar(Vector3(cos(a) * 0.4, 0.75 + sin(a) * 0.4, 3.2), Vector3(cos(a) * far, maxf(0.06, 0.75 + sin(a) * far), 3.4 + rng.randf() * 0.4), 0.075, bark, 1, 0, 5, 0.015)
	m.bar(Vector3(0, 0.62, 3.1), Vector3(0, 0.6, 1.0), 0.42, bark, 1, 0, 11, 0.37)
	if cut:
		m.bar(Vector3(0, 0.6, 1.02), Vector3(0, 0.6, 0.99), 0.345, wood, 0, 0, 12, 0.345).bar(Vector3(0, 0.6, 0.99), Vector3(0, 0.6, 0.97), 0.16, wood.darkened(0.18), 0, 0, 10, 0.16)
		m.bar(Vector3(0, 0.58, -3.4), Vector3(0.1, 0.55, -7.4), 0.29, bark, 1, 0, 9, 0.1).bar(Vector3(0, 0.58, -3.42), Vector3(0, 0.58, -3.37), 0.27, wood, 0, 0, 12, 0.27)
		for i in 9: m.ball(Vector3(rng.randf_range(-0.7, 0.7), 0.01, rng.randf_range(0.0, 1.0)), Vector3(0.26, 0.03, 0.2), wood.lightened(0.15))
	else: m.bar(Vector3(0, 0.6, 1.0), Vector3(0.1, 0.55, -7.4), 0.37, bark, 1, 0, 10, 0.1)
	for i in 30:
		var z := 0.5 - i * 0.27
		var side := 1.0 if i % 2 else -1.0
		var wide := 1.35 - absf(z + 3.4) * 0.13
		var to := Vector3(side * rng.randf_range(0.25, wide), rng.randf_range(0.75, 1.9 - absf(z + 3.0) * 0.1), z - 0.25)
		var big := rng.randf_range(0.5, 0.78)
		var leaf := Color("55703a").lightened(rng.randf() * 0.1).darkened(rng.randf() * 0.16)
		if cut and z > -3.7: continue
		m.bar(Vector3(0, 0.6, z + 0.5), to, 0.07, bark, 1, 0, 4, 0.03).bar(to, to + Vector3(side * 0.5, 0.35, -0.4), 0.032, bark, 1, 0, 3, 0.008)
		m.ball(to, Vector3(big, big * 0.8, big), Color(leaf, big * 0.4), 20, 0, 5, 9)
	for i in 16: m.ball(Vector3(rng.randf_range(-2.1, 2.1), 0.015, rng.randf_range(-7.6, 1.5)), Vector3(0.12, 0.012, 0.09), Color("5f7a3e")) # and what's come off it


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: after the storm, " + t)
	G.extra.erase("sides")
	G.extra.erase("storm")
	await g.go("pudding", "porch")
	var p := g.place
	for k: String in TREES:
		var a := at(k) + Vector3(-3.6, 0, 0)
		var b := at(k) + Vector3(3.6, 0, 0)
		a = p.nearest_free(a)
		b = p.nearest_free(b)
		begin(g, k)
		_set_out(p)
		if not p.things.has("st_tree_" + k): return bad.call("there's no tree on " + k)
		if not Traffic.blocked(p, Vector2(a.x, at(k).z - 3.0), Vector2(b.x, at(k).z - 3.0)): bad.call("they can still drive down " + k)
		var way := p.path(a, b)
		var far := 0.0
		for i in range(1, way.size()): far += way[i].distance_to(way[i - 1])
		print("AROUND %s: %.1f m" % [k, far])
		if way.is_empty() or way[-1].distance_to(b) > 1.5 or far > 60.0: bad.call("there's no way around on %s, %.1f" % [k, far])
		if far < 9.0: bad.call("it isn't in the way on %s, %.1f" % [k, far])
		await g.story.use("st_tree_" + k)
		if k == "custard":
			open(g)
			way = p.path(p.nearest_free(at(k) + Vector3(-1.6, 0, -0.4)), p.nearest_free(at(k) + Vector3(1.6, 0, -0.4)))
			if way.is_empty() or way.size() > 8: bad.call("there's no gap in it")
		end(g)
		if p.things.has("st_tree_" + k) or Traffic.blocked(p, Vector2(a.x, at(k).z - 3.0), Vector2(b.x, at(k).z - 3.0)): bad.call("it's still in the way on " + k)
	begin(g, "block")
	_set_out(p)
	if not dark(p) or not wants("st_box"): return bad.call("the block's still lit")
	g.norb.position = p.nearest_free(at("block") + Vector3(0, 0, 0.9))
	if g.norb.position.distance_to(at("block")) > 1.5: bad.call("he can't get to the box")
	await g.story.use("st_box")
	if dark(p) or on() != "": bad.call("it's still dark")
	if p.get_meta("st_red", true) or not p.things.has("st_box"): bad.call("the light on the box is still red")
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	G.extra.erase("storm")

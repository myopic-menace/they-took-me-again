class_name BigDay
extends RefCounted
## What a big day looks like: the town snowed in, or with the power out. Only in town, and it's all put on over what's there already, so
## nothing has to be put back: the snow's deeper in the shader, and there are banks of it along the roads. With the power out nothing
## that's plugged in is lit (`mains` in the shader, and Stage._lamps), and what's lit instead are candles and lanterns.
## When they come, and what happens: whiteout.gd and blackout.gd.

const DEEP := 1.0 # how much deeper than any other snow
const REACH := 34.0 # how far the banks go, from him
const BANKS := 620
const LANTERNS := 9

static var force := "" # for tests and pictures: "snow" or "dark"
static var heavy := 1.0 # how hard it comes down that day: 0 is any other snow
static var pitch := 1.0 # how dark it gets without the street lights: 0 is any other night
static var back := {} # {street: true}: the ones that have their lights again, before the rest of them do


static func kind() -> String:
	if force != "": return force
	return ""


## Panes that aren't a house's, as they're made (lf_lights.gd).
static func pane(n: Node3D) -> void:
	if n is GeometryInstance3D: (n as GeometryInstance3D).set_instance_shader_parameter("candle", 0.8)


static func dark(p: Place) -> bool: return p != null and p.key == "pudding" and kind() == "dark"
static func deep(p: Place) -> float: return DEEP if p != null and p.key == "pudding" and kind() == "snow" else 0.0

static func blizzard(p: Place) -> float: return heavy if deep(p) > 0.0 else 0.0


# ================================================================ the power's out

## What's left of a lamp, for Stage._lamps(). A house has candles in it.
static func lamp(l: OmniLight3D, outside: bool) -> float:
	if not l.has_meta("color"): l.set_meta("color", l.light_color)
	l.light_color = (l.get_meta("color") as Color).lerp(Color("ff9a48"), 0.0 if outside else 0.75)
	return 0.0 if outside else 0.5


## No street lights, so the night's as dark as it used to be. By day nobody'd know.
static func night(s: Stage, up: float) -> void:
	var k := (1.0 - clampf(up * 3.0, 0.0, 1.0)) * pitch
	s.sun.light_energy *= 1.0 - 0.62 * k
	s.env.ambient_light_energy *= 1.0 - 0.6 * k


static func lit_again(l: OmniLight3D) -> void:
	if l.has_meta("color"): l.light_color = l.get_meta("color")


## The windows of anybody who's up: a candle, not a lamp.
static func windows(p: Place) -> void:
	var on := dark(p)
	if p.get_meta("bg_candles", false) == on: return
	p.set_meta("bg_candles", on)
	for q: Array in p.get_meta("hs_lamps", []):
		(q[1] as GeometryInstance3D).set_instance_shader_parameter("candle", 0.8 if on else 0.0)


## Somebody's put a lantern out by their door. There are only ever a few, wherever he is.
static func _lanterns(p: Place, me: Vector3) -> void:
	var l: Array = p.get_meta("bg_lanterns", [])
	if not dark(p):
		for n: Node3D in l: n.visible = false
		return
	if l.is_empty():
		for i in LANTERNS:
			var n := Kit.prop("bg_lantern")
			(n as GeometryInstance3D).set_instance_shader_parameter("candle", 1.0)
			for q in n.find_children("*", "OmniLight3D", true, false): q.set_meta("own", true)
			p.add_child(n)
			l.append(n)
		p.set_meta("bg_lanterns", l)
	var doors: Array = p.get_meta("bg_doors", [])
	if doors.is_empty():
		for id: String in p.things:
			if (id.begins_with("hs_k_") or id.ends_with("_door")) and absi(hash(id)) % 5 < 3: doors.append(p.things[id].at)
		p.set_meta("bg_doors", doors)
	var near := doors.filter(func(at: Vector3) -> bool: return at.distance_squared_to(me) < 900.0)
	near.sort_custom(func(a: Vector3, b: Vector3) -> bool: return a.distance_squared_to(me) < b.distance_squared_to(me))
	for i in l.size():
		l[i].visible = i < near.size() and p.inside < 0
		if i < near.size(): l[i].position = near[i] + Vector3(0.75, 0, 0.35)


# ================================================================ snowed in

static func _banks(p: Place, me: Vector3) -> void:
	var n: MultiMeshInstance3D = p.get_meta("bg_banks") if p.has_meta("bg_banks") else null
	if deep(p) == 0.0:
		if n: n.visible = false
		return
	if n == null:
		var m := Kit.Mesher.new()
		var c := Color("aebdd6")
		m.ball(Vector3(-0.1, -0.02, 0), Vector3(0.85, 0.3, 0.36), c, 0, 0, 5, 10).ball(Vector3(0.5, -0.03, 0.05), Vector3(0.6, 0.22, 0.32), c, 0, 0, 4, 8).ball(Vector3(-0.45, -0.02, -0.04), Vector3(0.5, 0.36, 0.3), c, 0, 0, 5, 8)
		n = MultiMeshInstance3D.new()
		n.multimesh = MultiMesh.new()
		n.multimesh.transform_format = MultiMesh.TRANSFORM_3D
		n.multimesh.mesh = m.done()
		n.multimesh.instance_count = BANKS
		n.multimesh.visible_instance_count = 0
		n.material_override = Kit.solid
		n.custom_aabb = AABB(Vector3(-500, -5, -500), Vector3(1000, 10, 1000))
		p.add_child(n)
		p.set_meta("bg_banks", n)
	n.visible = true
	var was: Vector3 = n.get_meta("at", Vector3.INF)
	if was.distance_to(me) < 6.0: return
	n.set_meta("at", me)
	var i := 0
	for along: bool in [true, false]:
		for r: Dictionary in Roads.net(p).rows if along else Roads.net(p).lanes:
			var by: float = me.z if along else me.x
			if absf(by - r.at - 2.0) > REACH: continue
			var mid: float = me.x if along else me.z
			for k in range(ceili(maxf(r.a, mid - REACH) / 1.05), floori(minf(r.b, mid + REACH) / 1.05)):
				for side: float in [-0.12, 4.12]:
					var h := absi(hash([k, side, r.name]))
					var at := Vector3(k * 1.05 + (h % 7) * 0.05, 0, r.at + side) if along else Vector3(r.at + side, 0, k * 1.05 + (h % 7) * 0.05)
					if i >= BANKS or not _piled(p, at, along): continue
					var big := (0.72 + (h % 11) * 0.045) * (1.0 + 0.4 * heavy)
					n.multimesh.set_instance_transform(i, Transform3D(Basis(Vector3.UP, (0.0 if along else PI / 2) + (h % 5 - 2) * 0.08).scaled(Vector3(big, big * (0.8 + (h % 3) * 0.2), big)), at))
					i += 1
	n.multimesh.visible_instance_count = i


## Not on a corner, not where somebody drives in, and not up to a front path.
static func _piled(p: Place, at: Vector3, along: bool) -> bool:
	for r: Dictionary in Roads.net(p).lanes if along else Roads.net(p).rows:
		var by: float = at.x if along else at.z
		if by > r.at - 2.6 and by < r.at + 6.6: return false
	var off := Vector3(0, 0, -2.6) if along else Vector3(-2.6, 0, 0)
	if along and p.underfoot(at + off) != 6 and p.underfoot(at + off * -1.0) != 6 and p.room_of(at + off) < 0: return p.underfoot(at + off) == 13
	return true


# ================================================================

static func show(p: Place) -> void:
	RenderingServer.global_shader_parameter_set("mains", 0.0 if dark(p) else 1.0)
	if p == null or p.key != "pudding": return
	windows(p)


static func people(p: Place) -> void: show(p)


static var _wait := 0.0

static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding": return
	_wait -= dt
	if _wait > 0.0: return
	_wait = 0.4
	show(g.place)
	_lanterns(g.place, g.norb.position)
	_banks(g.place, g.norb.position)


static func prop(what: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if what != "bg_lantern": return false
	m.size = Vector3.ZERO
	var iron := Color("3a3a40")
	m.cyl(Vector3(0, 0, 0), 0.11, 0.1, 0.05, iron, 0, 0, 8).cyl(Vector3(0, 0.05, 0), 0.075, 0.075, 0.2, Color("ffb860"), 0, 1.4, 8).cyl(Vector3(0, 0.25, 0), 0.11, 0.04, 0.07, iron, 0, 0, 8)
	for i in 4: m.bar(Vector3(cos(i * PI / 2) * 0.085, 0.05, sin(i * PI / 2) * 0.085), Vector3(cos(i * PI / 2) * 0.085, 0.25, sin(i * PI / 2) * 0.085), 0.01, iron)
	m.bar(Vector3(-0.06, 0.32, 0), Vector3(0, 0.4, 0), 0.01, iron).bar(Vector3(0.06, 0.32, 0), Vector3(0, 0.4, 0), 0.01, iron)
	m.light(Vector3(0, 0.55, 0.15), Color("ffa850"), 1.5, 4.6)
	return true

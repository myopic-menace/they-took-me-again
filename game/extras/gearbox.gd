class_name Gearbox
extends RefCounted
## What makes the bicycle better, and not only prettier: a basket (the shops send him across town with things, see parcels.gd),
## a brighter lamp (shines.gd) and faster gears. They're bought at the bicycle shop, on the page in bike.gd, and nothing in the game needs one.
## All of what makes it faster is multiplied together in speed(), and stops at MOST, or nobody could steer it.
## What he's got is in Bike.own() beside the streamers, by these ids. How each looks is LOOK.

const LIST := [["gb_basket", "A basket, on the front", 18, "Stores will hand me things to take across town. For MONEY. I'm a courier with a hat."],
	["gb_lamp", "A brighter lamp", 26, "It lights the whole road. If something's lying around out there at night, it's going to SHINE."],
	["gb_gears", "Faster gears", 48, "It goes faster, and it doesn't care about grass or rain. It's got a number on it. The number's THREE."]]
const TRADE := 8 # off the lamp, for the little one he bought before
## From when each is in the shop: [chapter, closed cases, whichever comes first]. A save from before pace.gd has them all.
const WHEN := {"gb_basket": [0, 0], "gb_lamp": [5, 14], "gb_gears": [6, 20]}
const MOST := 1.35
const GEARS := 1.13
const LOOK := {"gb_basket": "wire", "gb_lamp": "round", "gb_gears": "gold"}

static var looks := LOOK.duplicate() # the pictures try the others
static var _beam: SpotLight3D


static func has(id: String) -> bool: return Bike.own().has(id)
static func ready(id: String) -> bool:
	return has(id) or not Pace.new_game() or G.chapter >= int(WHEN[id][0]) or Cases.closed() >= int(WHEN[id][1])
static func cost(id: String) -> int:
	for q: Array in LIST: if q[0] == id: return int(q[2]) - (TRADE if id == "gb_lamp" and Bike.own().has("bi_lamp") else 0)
	return 0


## How much faster it is than the day he put it back together.
static func speed() -> float: return minf(MOST, Treats.tires() * (GEARS if has("gb_gears") else 1.0))
## What's left of that on grass, and in the rain.
static func soft() -> float: return 0.88 if has("gb_gears") else 0.74
static func wet() -> float: return 0.96 if has("gb_gears") else 0.9


static var _look := 5.0

## He hears that there's something new for it, once for each. All of them at once in a save where they're all in already.
static func tick(g: Game, dt: float) -> void:
	_look -= dt
	if _look > 0.0: return
	_look = 5.0
	if G.hero != "Norb" or G.special != "" or not Bike.built() or g.place == null or g.place.key != "pudding": return
	var said: Dictionary = Bike.box().get_or_add("gb", {})
	var fresh := LIST.filter(func(q: Array) -> bool: return ready(q[0]) and not has(q[0]) and not said.has(q[0]))
	if fresh.is_empty(): return
	for q: Array in fresh: said[q[0]] = 1
	Pace.later("Something for the Fact Finder", "Juno's got %s in, at Spoke Too Soon." % {"gb_basket": "a basket", "gb_lamp": "a brighter lamp", "gb_gears": "some faster gears"}[fresh[0][0]] if fresh.size() == 1 else "Juno's got parts in, at Spoke Too Soon. They're not only pretty.", UI.AMBER)


# ================================================================ the lamp

## The light in front of it, for as long as he's on it. It's on the part that turns.
static func light(node: Node3D) -> void:
	_beam = null
	if not has("gb_lamp"): return
	_beam = SpotLight3D.new()
	_beam.name = "beam"
	_beam.position = Vector3(0, 0.3, 0.3)
	_beam.rotation_degrees = Vector3(-21, 180, 0)
	_beam.spot_range = 15.0
	_beam.spot_angle = 33.0
	_beam.spot_attenuation = 0.7
	_beam.spot_angle_attenuation = 0.8
	_beam.light_color = Color("fff0c8")
	_beam.light_specular = 0.0
	_beam.light_energy = 0.0
	node.get_node("front").add_child(_beam)


static func dark(g: Game) -> bool: return g.stage.gloom() > 0.0


static func shine(g: Game, dt: float) -> void:
	if not is_instance_valid(_beam): return
	_beam.light_energy = move_toward(_beam.light_energy, 15.0 if dark(g) else 0.0, dt * 20.0)
	_beam.visible = _beam.light_energy > 0.05


# ================================================================ what they look like

## On the part that turns (see Bike._front): y is up from the fork, z is forward.
static func front(m: Kit.Mesher, o: Dictionary) -> void:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var chrome := Color("c4c8d0")
	match o.get("gb_basket", ""):
		"wire":
			var c := Color("e8ecf0")
			for y: float in [0.12, 0.22, 0.32]: # rings, wider at the top
				var w := 0.15 + (y - 0.12) * 0.3
				var d := 0.11 + (y - 0.12) * 0.2
				for q: Array in [[-w, -d, w, -d], [w, -d, w, d], [w, d, -w, d], [-w, d, -w, -d]]: m.bar(v.call(q[0], y, 0.22 + q[1]), v.call(q[2], y, 0.22 + q[3]), 0.013 if y > 0.3 else 0.008, c)
			for i in 6:
				var x := -1.0 + i * 0.4
				for s: float in [-1.0, 1.0]: m.bar(v.call(x * 0.15, 0.12, 0.22 + s * 0.11), v.call(x * 0.21, 0.32, 0.22 + s * 0.15), 0.007, c)
				m.bar(v.call(x * 0.15, 0.12, 0.11), v.call(x * 0.15, 0.12, 0.33), 0.007, c)
			for x: float in [-1.0, 1.0]: for z: float in [-0.05, 0.05]: m.bar(v.call(x * 0.15, 0.12, 0.22 + z), v.call(x * 0.21, 0.32, 0.22 + z * 1.3), 0.007, c)
			plate(m, v.call(0, 0.23, 0.375))
		"wicker":
			var c := Color("b8803e")
			m.soft(v.call(0, 0.2, 0.23), v.call(0.36, 0.2, 0.26), 0.07, c, 3)
			for y: float in [0.13, 0.2, 0.27]: m.soft(v.call(0, y, 0.23), v.call(0.385, 0.035, 0.285), 0.017, c.darkened(0.22))
			m.soft(v.call(0, 0.32, 0.23), v.call(0.42, 0.045, 0.32), 0.022, c.lightened(0.18))
			for i in 4: for k in 3: m.box(v.call(-0.135 + i * 0.09, 0.345, 0.14 + k * 0.09), v.call(0.09, 0.015, 0.09), Color("d8483a") if (i + k) % 2 else Color("f6f0e4"))
			for x: float in [-0.1, 0.1]: m.box(v.call(x, 0.27, 0.372), v.call(0.025, 0.12, 0.012), Color("5a3820"))
			plate(m, v.call(0, 0.19, 0.383))
		"crate":
			var c := Color("c89a5c")
			for y: float in [0.14, 0.225, 0.31]:
				for x: float in [-0.19, 0.19]: m.box(v.call(x, y, 0.23), v.call(0.022, 0.07, 0.29), c, 1)
				for z: float in [0.085, 0.375]: m.box(v.call(0, y, z), v.call(0.4, 0.07, 0.022), c.lightened(0.08), 1)
			m.box(v.call(0, 0.105, 0.23), v.call(0.38, 0.02, 0.29), c.darkened(0.3), 1)
			for x: float in [-0.175, 0.175]: m.box(v.call(x, 0.225, 0.392), v.call(0.035, 0.25, 0.014), c.darkened(0.25))
			plate(m, v.call(0, 0.225, 0.394))
	if o.has("load"): Parcels.draw(m, o.load, v.call(0, 0.12, 0.225))
	if o.has("gb_basket"):
		for x: float in [-0.08, 0.08]: m.bar(v.call(x, 0.12, 0.14), v.call(x * 0.7, -0.05, 0.03), 0.01, chrome)
	var glow := Color("fff2b8")
	var at: Vector3 = v.call(0, -0.02, 0.11) if o.has("gb_basket") else v.call(0, 0.08, 0.07)
	match o.get("gb_lamp", ""):
		"round": m.bar(at - v.call(0, 0, 0.06), at + v.call(0, 0, 0.06), 0.05, chrome, 0, 0, 12, 0.1).bar(at + v.call(0, 0, 0.055), at + v.call(0, 0, 0.075), 0.108, chrome.lightened(0.3), 0, 0, 14).ball(at + v.call(0, 0, 0.075), v.call(0.088, 0.088, 0.025), glow, 0, 2.2)
		"twin":
			m.bar(at + v.call(-0.12, 0, -0.02), at + v.call(0.12, 0, -0.02), 0.014, chrome)
			for x: float in [-0.12, 0.12]: m.bar(at + v.call(x, 0, -0.05), at + v.call(x, 0, 0.06), 0.04, Color("2a2a30"), 0, 0, 10, 0.07).ball(at + v.call(x, 0, 0.062), v.call(0.06, 0.06, 0.02), glow, 0, 2.2)
		"lantern":
			var a := at + v.call(0.2, 0.0, 0.05) as Vector3
			m.bar(a + v.call(-0.2, 0.12, -0.05), a + v.call(0, 0.12, 0), 0.012, chrome)
			m.cyl(a + v.call(0, -0.14, 0), 0.06, 0.06, 0.04, Color("2f6a4a")).cyl(a + v.call(0, -0.1, 0), 0.052, 0.052, 0.13, glow, 0, 1.8).cyl(a + v.call(0, 0.03, 0), 0.066, 0.02, 0.06, Color("2f6a4a"))
			for i in 4: m.bar(a + v.call(cos(i * PI / 2) * 0.06, -0.1, sin(i * PI / 2) * 0.06), a + v.call(cos(i * PI / 2) * 0.06, 0.03, sin(i * PI / 2) * 0.06), 0.007, Color("2f6a4a"))


## His name, moved round to where it can be read.
static func plate(m: Kit.Mesher, at: Vector3) -> void:
	m.box(at, Vector3(0.25, 0.11, 0.012), Color("f4ecd0")).say(at + Vector3(0, 0, 0.009), Vector3.ZERO, "NORB", 0.085, Color("2a3a7a"))


## On the frame. The chain side is x > 0.
static func frame(m: Kit.Mesher, o: Dictionary) -> void:
	var w := Bike.WHEEL
	var gold := Color("f0b83a")
	var cog := func(at: Vector3, r: float, c: Color) -> void:
		m.bar(at - Vector3(0.008, 0, 0), at + Vector3(0.008, 0, 0), r, c, 0, 0.08, 16)
		for i in 12: m.box(at + Vector3(0, cos(i * TAU / 12.0), sin(i * TAU / 12.0)) * r, Vector3(0.014, 0.022, 0.022), c)
	match o.get("gb_gears", ""):
		"gold":
			cog.call(Vector3(0.075, w, 0), 0.115, gold)
			for i in 3: cog.call(Vector3(0.085 - i * 0.016, w, -0.42), 0.055 + i * 0.022, gold.darkened(i * 0.12))
			for y: float in [-1.0, 1.0]: m.bar(Vector3(0.08, w + y * 0.07, -0.42), Vector3(0.08, w + y * 0.115, 0), 0.01, Color("8a7440"))
		"stick":
			cog.call(Vector3(0.075, w, 0), 0.1, Color("c4c8d0"))
			m.soft(Vector3(0, 0.57, 0.08), Vector3(0.09, 0.06, 0.18), 0.025, Color("2a2a30")).bar(Vector3(0, 0.6, 0.08), Vector3(0, 0.79, 0.03), 0.014, Color("c4c8d0")).ball(Vector3(0, 0.81, 0.025), Vector3.ONE * 0.042, Color("f6f6f2"))
			m.box(Vector3(0.048, 0.57, 0.08), Vector3(0.008, 0.045, 0.15), Color("f0e8d8"))
		"rainbow":
			for i in 5: cog.call(Vector3(0.1 - i * 0.014, w, -0.42), 0.05 + i * 0.022, [Color("ff5a4a"), Color("ffb03a"), Color("ffe84a"), Color("5ac85a"), Color("4a8aff")][i])
			cog.call(Vector3(0.075, w, 0), 0.11, Color("c4c8d0"))
			for y: float in [-1.0, 1.0]: m.bar(Vector3(0.08, w + y * 0.05, -0.42), Vector3(0.08, w + y * 0.11, 0), 0.01, Color("5a5a62"))

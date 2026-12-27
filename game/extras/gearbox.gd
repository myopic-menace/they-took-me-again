class_name Gearbox
extends RefCounted
## What makes the bicycle better, and not only prettier: three baskets (the stores send him across town with things, see parcels.gd), three lamps
## (shines.gd) and three sets of gears. They're bought at the bicycle shop, on the page in bike.gd. He can own them all, one of each is on it at a
## time, and Juno swaps them for nothing. Each does something the other two don't, and nothing in the game needs one.
## All of what makes it faster is multiplied together in speed(), and stops at MOST, or nobody could steer it.
## Bike.own() says what's on it: {"gb_basket": "wire"}. Bike.box()["parts"] is everything he's paid for: {"wire": 1}.

const SLOTS := {"gb_basket": "Baskets", "gb_lamp": "Lamps", "gb_gears": "Gears"}
## [what it is, which slot, its name, the price, his words, and when it's in the shop: chapter or closed cases, whichever comes first]
const LIST := [
	["wire", "gb_basket", "The wire basket", 18, "One parcel a day, from any store in town. I'm a courier with a hat.", [0, 0]],
	["wicker", "gb_basket", "The wicker basket", 30, "It's got a lining. I could ride into a wall, and the eggs wouldn't even wake up.", [3, 8]],
	["crate", "gb_basket", "The big crate", 44, "It holds more, so it's TWO parcels a day.", [5, 14]],
	["round", "gb_lamp", "The big headlamp", 26, "One long beam. If something's lying around out there at night, it's going to SHINE.", [5, 14]],
	["lantern", "gb_lamp", "The lantern", 34, "It lights up the street all the way around me, and it stays on when I'm parked.", [5, 16]],
	["twin", "gb_lamp", "The twin headlights", 46, "Twice as wide. They'll find twice as much. Other bikes will think I'm a CAR.", [7, 24]],
	["gold", "gb_gears", "The gold gears", 48, "The fastest there are. They don't care about grass or rain.", [6, 20]],
	["stick", "gb_gears", "The stick shift", 60, "I'm off like a shot, and when I stand on the pedals there's a KICK in it.", [7, 24]],
	["rainbow", "gb_gears", "The rainbow gears", 72, "They've got springs in them. It JUMPS. Nobody at the store could tell me why.", [8, 28]]]
const TRADE := 8 # off his first lamp, for the little one he bought before
const MOST := 1.35
const FASTER := {"gold": 1.13, "stick": 1.06, "rainbow": 1.06}

static var _beams: Array = []


static func row(id: String) -> Array: return LIST.filter(func(q: Array) -> bool: return q[0] == id)[0]
static func on(slot: String) -> String: return str(Bike.own().get(slot, ""))
static func has(slot: String) -> bool: return on(slot) != ""
static func parts() -> Dictionary: return Bike.box().get_or_add("parts", {})
static func mine(id: String) -> bool: return parts().has(id)
static func of(slot: String) -> Array: return LIST.filter(func(q: Array) -> bool: return q[1] == slot and ready(q[0]))
static func fit(id: String) -> void:
	parts()[id] = 1
	Bike.own()[row(id)[1]] = id


## Whether it's in the shop yet. A save from before pace.gd has them all.
static func ready(id: String) -> bool:
	var w: Array = row(id)[5]
	return mine(id) or not Pace.new_game() or G.chapter >= int(w[0]) or Cases.closed() >= int(w[1])


static func cost(id: String) -> int:
	return Gear.at_level(int(row(id)[3])) - (TRADE if row(id)[1] == "gb_lamp" and Bike.own().has("bi_lamp") and not has("gb_lamp") else 0)


## How much faster it is than the day he put it back together.
static func speed() -> float: return minf(MOST, Treats.tires() * Perks.k("bike") * float(FASTER.get(on("gb_gears"), 1.0)))
## What's left of that on grass, and in the rain.
static func soft() -> float: return 0.88 if on("gb_gears") == "gold" else 0.74
static func wet() -> float: return 0.96 if on("gb_gears") == "gold" else 0.9
static func jumps() -> bool: return on("gb_gears") == "rainbow"
## The stick shift: away faster, and a kick for a moment when he stands on the pedals.
static func off() -> float: return 1.9 if on("gb_gears") == "stick" else 1.0
static func a_day() -> int: return 2 if on("gb_basket") == "crate" else 1
## How many more things he can carry before they slow him down: while the bicycle's there to carry them.
static func holds(g: Game) -> int:
	if not has("gb_basket") or not Bike.built() or g.place == null: return 0
	var with := Bike.on or g.place.things.has(Bike.THING) and (g.place.things[Bike.THING].at as Vector3).distance_to(g.norb.position) < 25.0
	return int({"wire": 4, "wicker": 7, "crate": 12}[on("gb_basket")]) if with else 0
static func lined() -> bool: return on("gb_basket") == "wicker"


static var _look := 5.0

## He hears that there's something new for it, once for each. All of them at once in a save where they're all in already.
static func tick(g: Game, dt: float) -> void:
	_look -= dt
	if _look > 0.0: return
	_look = 5.0
	if G.hero != "Norb" or G.special != "" or not Bike.built() or g.place == null or g.place.key != "pudding": return
	var said: Dictionary = Bike.box().get_or_add("gb", {})
	var fresh := LIST.filter(func(q: Array) -> bool: return ready(q[0]) and not mine(q[0]) and not said.has(q[0]))
	if fresh.is_empty(): return
	for q: Array in fresh: said[q[0]] = 1
	Pace.later("Something for the Fact Finder", "Juno's got %s%s in, at Spoke Too Soon." % [(fresh[0][2] as String).to_lower(), "" if fresh.size() == 1 else ", and more parts,"], UI.AMBER)


# ================================================================ the lamp

## Nights in town get a bit darker, but only once he could've bought a lamp for them. stage.gd asks.
const DARKER := 0.68
static func nights() -> float: return DARKER if G.hero == "Norb" and G.special == "" and Bike.built() and ready("round") else 1.0


## The light on it. The beams are on the part that turns. `node` is what he's sitting on, or, for the lantern, the parked one.
static func light(node: Node3D, parked := false) -> void:
	_beams = []
	var kind := on("gb_lamp")
	if kind == "lantern":
		var l := OmniLight3D.new()
		l.position = Vector3(0, 1.5, 0.45)
		l.omni_range = 9.5
		l.omni_attenuation = 0.9
		node.add_child(l)
		_beams.append([l, 3.2])
	elif kind != "" and not parked:
		for x: float in [-0.12, 0.12] if kind == "twin" else [0.0]:
			var b := SpotLight3D.new()
			b.position = Vector3(x, 0.3, 0.3)
			b.rotation_degrees = Vector3(-21, 180 + signf(x) * 17.0, 0)
			b.spot_range = 15.0
			b.spot_angle = 33.0
			b.spot_attenuation = 0.7
			b.spot_angle_attenuation = 0.8
			node.get_node("front").add_child(b)
			_beams.append([b, 15.0 if kind == "round" else 11.0])
	for q: Array in _beams:
		q[0].light_color = Color("fff0c8")
		q[0].light_specular = 0.0
		q[0].light_energy = 0.0
		q[0].visible = false


static func dark(g: Game) -> bool: return g.stage.gloom() > 0.0


static func shine(g: Game, dt: float) -> void:
	for q: Array in _beams:
		if not is_instance_valid(q[0]): continue
		q[0].light_energy = move_toward(q[0].light_energy, q[1] if dark(g) else 0.0, dt * 20.0)
		q[0].visible = q[0].light_energy > 0.05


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

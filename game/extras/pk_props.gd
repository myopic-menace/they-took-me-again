class_name ParkProps
extends RefCounted
## What the parks are made of: parks.gd puts it down.

const WOOD := Color("8a6a4a")
const PINE := Color("b08a5c")
const IRON := Color("3a4448")
const STONE := Color("a4a49c")
const WHITE := Color("f2eee2")
const LEAF := Color("56763e")
const RED := Color("c8503e")
const BLUE := Color("4a86b0")
const GOLD := Color("e8b84a")
const DIRT := Color("5e4836")
const BLOOMS := ["d8707a", "e8c050", "b87ac0", "f0e8dc", "e89058"]
## The dogs: [coat, second color, how big, how long, ears that stand up, a curly one]
const DOGS := {"Biscuit": ["c8935a", "f0e0c8", 1.0, 1.0, false, false], "Judge": ["8a8684", "c8c4bc", 1.45, 1.05, false, true], "Two": ["3a3432", "b87a4a", 0.62, 1.7, false, false], "Meringue": ["f6f0e6", "e8dccc", 0.7, 0.8, true, true]}
## What a dog brings back, in this order.
const FETCHED := ["ball", "slipper", "branch", "hubcap", "gnome", "sandwich", "cone", "sign"]
const CROPS := ["turnip", "sunflower", "pumpkin", "beans"]


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func flower(m: Kit.Mesher, at: Vector3, c: Color, tall := 0.26) -> void:
	m.bar(at, at + v(0, tall, 0), 0.012, LEAF, 0, 0, 3).ball(at + v(0, tall, 0), v(0.062, 0.052, 0.062), c, 0, 0.05, 2, 5)


static func ring(m: Kit.Mesher, at: Vector3, r: float, thick: float, c: Color, n := 16, pat := 0) -> void:
	for i in n: m.bar(at + v(cos(i * TAU / n) * r, 0, sin(i * TAU / n) * r), at + v(cos((i + 1) * TAU / n) * r, 0, sin((i + 1) * TAU / n) * r), thick, c, pat, 0, 5)


static func dog(m: Kit.Mesher, who: String, looks := []) -> void:
	var q: Array = looks if not looks.is_empty() else DOGS[who]
	var c := Color(q[0])
	var c2 := Color(q[1])
	var pat := 15 if q[5] else 0
	m.at(Vector3.ZERO, Vector3.ZERO, Vector3.ONE * float(q[2]))
	var l: float = 0.2 * q[3]
	for x: float in [-0.075, 0.075]:
		for z: float in [-l, l]: m.bar(v(x, 0, z), v(x, 0.26, z * 0.9), 0.032, c, pat, 0, 6).ball(v(x, 0.025, z + 0.02), v(0.042, 0.028, 0.055), c2, 0, 0, 4, 6)
	m.soft(v(0, 0.33, 0), v(0.22, 0.22, l * 2 + 0.2), 0.1, c, pat).ball(v(0, 0.27, l * 0.75), v(0.085, 0.1, 0.1), c2, pat, 0, 5, 8)
	m.bar(v(0, 0.38, l + 0.02), v(0, 0.52, l + 0.13), 0.06, c, pat, 0, 7)
	m.ball(v(0, 0.56, l + 0.16), v(0.1, 0.095, 0.11), c, pat).ball(v(0, 0.53, l + 0.27), v(0.05, 0.045, 0.075), c2, pat, 0, 5, 8).ball(v(0, 0.55, l + 0.34), v(0.022, 0.018, 0.018), Color("241e1e"), 0, 0, 4, 6)
	for x: float in [-1.0, 1.0]:
		m.ball(v(x * 0.045, 0.59, l + 0.245), v(0.014, 0.018, 0.012), Color("1c1818"), 0, 0, 4, 6)
		if q[4]: m.bar(v(x * 0.06, 0.62, l + 0.14), v(x * 0.085, 0.74, l + 0.13), 0.035, c, 0, 0, 5, 0.008)
		else: m.ball(v(x * 0.1, 0.54, l + 0.14), v(0.025, 0.075, 0.045), c.darkened(0.25), pat, 0, 5, 6)
	m.bar(v(0, 0.4, -l - 0.06), v(0, 0.56, -l - 0.2), 0.028, c, pat, 0, 6, 0.014)
	ring(m, v(0, 0.45, l + 0.075), 0.068, 0.014, RED if who != "Two" else BLUE, 10)
	m.at()


## Something a dog's got in its mouth, or on the pile.
static func fetched(m: Kit.Mesher, what: String, at: Vector3) -> void:
	match what:
		"ball": m.ball(at + v(0, 0.055, 0), v(0.055, 0.055, 0.055), Color("cfe04a"), 15, 0.05, 6, 10)
		"slipper": m.soft(at + v(0, 0.04, 0), v(0.12, 0.05, 0.3), 0.025, Color("6a4a7a"), 16).ball(at + v(0, 0.07, 0.07), v(0.065, 0.05, 0.09), Color("6a4a7a"), 16)
		"branch": m.bar(at + v(-0.75, 0.05, 0), at + v(0.7, 0.09, 0.06), 0.045, WOOD, 1).bar(at + v(0.2, 0.08, 0.03), at + v(0.45, 0.22, -0.2), 0.025, WOOD, 1).ball(at + v(0.5, 0.26, -0.22), v(0.1, 0.06, 0.08), LEAF, 0, 0, 4, 6)
		"hubcap": m.cyl(at, 0.2, 0.17, 0.05, Color("b8bec2"), 0, 0, 16).ball(at + v(0, 0.05, 0), v(0.06, 0.03, 0.06), Color("8a9094"))
		"gnome": m.cyl(at, 0.09, 0.07, 0.17, BLUE).ball(at + v(0, 0.21, 0), v(0.065, 0.065, 0.065), Color("e8b898")).ball(at + v(0, 0.17, 0.045), v(0.06, 0.07, 0.035), WHITE).cyl(at + v(0, 0.24, 0), 0.075, 0.0, 0.18, RED)
		"sandwich": m.box(at + v(0, 0.045, 0), v(0.26, 0.09, 0.2), WHITE).box(at + v(0, 0.045, 0), v(0.05, 0.095, 0.21), RED)
		"cone": m.box(at + v(0, 0.015, 0), v(0.28, 0.03, 0.28), Color("e86a30")).cyl(at + v(0, 0.03, 0), 0.1, 0.025, 0.4, Color("e86a30")).cyl(at + v(0, 0.17, 0), 0.075, 0.057, 0.09, WHITE)
		"sign": m.bar(at + v(0, 0, -0.05), at + v(0.05, 0.75, -0.05), 0.025, WOOD, 1).at(at + v(0.05, 0.62, 0), v(0, 0, -5)).box(v(0, 0, 0), v(0.55, 0.32, 0.03), WHITE).say(v(0, 0, 0.018), v(0, 0, 0), "KEEP DOGS\nON LEADS", 0.09, IRON).at()


static func crop(m: Kit.Mesher, which: String, grown: int, at: Vector3, s := 1.0) -> void:
	if grown <= 0: return
	if grown == 1:
		m.bar(at, at + v(0, 0.09 * s, 0), 0.012, LEAF, 0, 0, 4)
		for x: float in [-1.0, 1.0]: m.ball(at + v(x * 0.04, 0.1, 0) * s, v(0.045, 0.012, 0.025) * s, LEAF.lightened(0.2), 0, 0, 4, 6)
		return
	var big := grown >= 3
	match which:
		"turnip":
			for i in 5: m.bar(at + v(0, 0.05, 0) * s, at + v(cos(i * 1.26) * 0.11, 0.3 if big else 0.2, sin(i * 1.26) * 0.11) * s, 0.022 * s, LEAF.lightened(0.1), 0, 0, 3, 0.035 * s)
			if big: m.ball(at + v(0, 0.05, 0) * s, v(0.12, 0.11, 0.12) * s, Color("e8dcec"), 0, 0, 5, 8).ball(at + v(0, 0.09, 0) * s, v(0.105, 0.075, 0.105) * s, Color("a85a9a"), 0, 0, 4, 8)
		"sunflower":
			var tall := 1.75 if big else 0.8
			m.bar(at, at + v(0.02, tall, 0) * s, 0.025 * s, LEAF, 0, 0, 5)
			for i in 3: m.ball(at + v((i % 2) * 0.2 - 0.1, tall * (0.25 + i * 0.2), 0) * s, v(0.1, 0.02, 0.06) * s, LEAF, 0, 0, 3, 5)
			if big:
				for i in 12: m.ball(at + v(0.02 + cos(i * TAU / 12) * 0.17, tall + sin(i * TAU / 12) * 0.17, 0.05) * s, v(0.06, 0.06, 0.02) * s, GOLD, 0, 0.05, 2, 4)
				m.ball(at + v(0.02, tall, 0.06) * s, v(0.12, 0.12, 0.04) * s, Color("5a3a22"), 12, 0, 3, 8)
			else: m.ball(at + v(0.02, tall, 0) * s, v(0.06, 0.08, 0.06) * s, LEAF.lightened(0.1), 0, 0, 5, 7)
		"pumpkin":
			for i in 4: m.ball(at + v(cos(i * 1.7) * 0.24, 0.1, sin(i * 1.7) * 0.18) * s, v(0.12, 0.025, 0.1) * s, LEAF, 0, 0, 3, 5)
			var r := 0.24 if big else 0.08
			for i in 6: m.ball(at + v(cos(i * TAU / 6) * r * 0.42, r * 0.8, sin(i * TAU / 6) * r * 0.42) * s, v(r * 0.62, r * 0.82, r * 0.62) * s, Color("e08a34"), 0, 0, 5, 7)
			m.bar(at + v(0, r * 1.5, 0) * s, at + v(0.04, r * 1.5 + 0.09, 0) * s, 0.025 * s, LEAF)
		"beans":
			var tall := 1.3 if big else 0.6
			for i in 3: m.bar(at + v(cos(i * 2.1) * 0.17, 0, sin(i * 2.1) * 0.17) * s, at + v(0, 1.4, 0) * s, 0.012 * s, PINE, 0, 0, 3)
			for i in int(tall * 9): m.ball(at + v(cos(i * 2.0) * 0.16 * (1.0 - i * 0.07), 0.1 + i * 0.12, sin(i * 2.0) * 0.16 * (1.0 - i * 0.07)) * s, v(0.075, 0.05, 0.06) * s, LEAF.lightened(0.1 * (i % 2)), 0, 0, 3, 5)
			if big: for i in 6: m.bar(at + v(cos(i * 1.4) * 0.15, 0.5 + i * 0.1, sin(i * 1.4) * 0.15) * s, at + v(cos(i * 1.4) * 0.17, 0.32 + i * 0.1, sin(i * 1.4) * 0.17) * s, 0.018 * s, Color("8ab84a"), 0, 0, 3)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("pk_"): return false
	match kind:
		# ---- anywhere
		"pk_arch": # the way in, with its name over it
			var w: float = o.get("w", 4.4)
			m.size = v(0, 0, 0)
			for x: float in [-w / 2, w / 2]:
				m.box(v(x, 1.15, 0), v(0.42, 2.3, 0.42), STONE, 2).box(v(x, 2.34, 0), v(0.56, 0.1, 0.56), STONE.lightened(0.1), 13).ball(v(x, 2.52, 0), v(0.16, 0.16, 0.16), STONE.lightened(0.1), 13)
			for i in 8:
				var a := PI * i / 8.0
				var b := PI * (i + 1) / 8.0
				m.bar(v(cos(a) * (w / 2 - 0.2), 2.2 + sin(a) * 0.75, 0), v(cos(b) * (w / 2 - 0.2), 2.2 + sin(b) * 0.75, 0), 0.045, IRON)
			m.box(v(0, 2.42, 0), v(w - 0.7, 0.5, 0.07), Color(o.get("c", "3d5a40"))).say(v(0, 2.42, 0.045), v(0, 0, 0), o.get("t", ""), o.get("px", 0.32), WHITE)
		"pk_rail": # knee high, and it goes all the way round
			var w: float = o.get("w", 2.0)
			m.size = v(w, 0.6, 0.16)
			for x: float in [-w / 2 + 0.06, w / 2 - 0.06]: m.box(v(x, 0.32, 0), v(0.12, 0.64, 0.12), WOOD, 1)
			for y: float in [0.24, 0.5]: m.box(v(0, y, 0), v(w, 0.09, 0.05), PINE, 1)
		"pk_table":
			m.size = v(1.9, 0.76, 1.5)
			for i in 4: m.box(v(0, 0.74, -0.3 + i * 0.2), v(1.9, 0.05, 0.17), PINE, 1)
			for z: float in [-0.68, 0.68]: m.box(v(0, 0.44, z), v(1.9, 0.05, 0.24), PINE, 1)
			for x: float in [-0.7, 0.7]: m.bar(v(x, 0, -0.62), v(x, 0.72, 0.1), 0.045, WOOD, 1).bar(v(x, 0, 0.62), v(x, 0.72, -0.1), 0.045, WOOD, 1).bar(v(x, 0.41, -0.7), v(x, 0.41, 0.7), 0.035, WOOD, 1)
			if o.get("cloth", false):
				m.box(v(0, 0.775, 0), v(1.3, 0.012, 0.84), RED, 16).box(v(-0.35, 0.87, 0), v(0.34, 0.2, 0.24), PINE, 15).bar(v(-0.5, 0.97, 0), v(-0.35, 1.12, 0), 0.015, WOOD).bar(v(-0.35, 1.12, 0), v(-0.2, 0.97, 0), 0.015, WOOD)
				m.cyl(v(0.2, 0.78, 0.12), 0.13, 0.15, 0.02, WHITE).cyl(v(0.42, 0.78, -0.18), 0.04, 0.045, 0.12, BLUE)
		"pk_blanket": # flat, on the grass
			m.size = v(0, 0, 0)
			m.box(v(0, 0.012, 0), v(1.9, 0.02, 1.5), Color(o.get("c", "4a7a9a")), 16).box(v(0.55, 0.12, -0.4), v(0.4, 0.22, 0.28), PINE, 15).cyl(v(-0.3, 0.02, 0.2), 0.14, 0.16, 0.02, WHITE).ball(v(-0.3, 0.07, 0.2), v(0.07, 0.05, 0.06), GOLD)
		"pk_blooms":
			var w: float = o.get("w", 2.0)
			m.size = v(0, 0, 0)
			m.soft(v(0, 0.02, 0), v(w, 0.14, 0.7), 0.06, DIRT, 12)
			for i in int(w * 7): flower(m, v(-w / 2 + 0.12 + i * (w - 0.24) / int(w * 7), 0.06, sin(i * 5.3) * 0.24), Color(BLOOMS[(i + int(o.get("n", 0))) % 5]), 0.18 + (i * 3 % 4) * 0.04)
		"pk_board": # a map of it, or the rules
			m.size = v(1.5, 1.6, 0.22)
			for x: float in [-0.62, 0.62]: m.box(v(x, 0.8, 0), v(0.1, 1.6, 0.1), WOOD, 1)
			m.box(v(0, 1.1, 0), v(1.4, 0.95, 0.07), Color(o.get("c", "3d5a40"))).gable(v(0, 1.6, 0), v(1.7, 0.2, 0.4), WOOD, 3, WOOD)
			m.say(v(0, 1.12, 0.04), v(0, 0, 0), o.get("t", ""), o.get("px", 0.17), WHITE)
		"pk_reeds":
			m.size = v(0, 0, 0)
			for i in 9:
				var at := v(sin(i * 2.4) * 0.35, 0, cos(i * 3.7) * 0.2)
				m.bar(at, at + v(sin(i * 4.0) * 0.1, 0.6 + (i % 3) * 0.16, 0), 0.014, LEAF.lightened(0.08), 0, 0, 4)
				if i % 3 == 0: m.bar(at + v(sin(i * 4.0) * 0.1, 0.6, 0), at + v(sin(i * 4.0) * 0.1, 0.8, 0), 0.035, Color("6a4a30"), 0, 0, 6)
		"pk_lily":
			m.size = v(0, 0, 0)
			for i in 4: m.cyl(v(sin(i * 2.3) * 0.45, 0.02, cos(i * 1.9) * 0.4), 0.2, 0.2, 0.012, Color("5a8a4a"), 0, 0, 10)
			m.ball(v(0.35, 0.07, 0.1), v(0.08, 0.05, 0.08), Color("f0c8d8"), 0, 0.05, 5, 8)
		# ---- the big park
		"pk_bandstand":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 2.7, 2.7, 0.18, STONE, 13, 0, 8).cyl(v(0, 0.18, 0), 2.6, 2.6, 0.02, PINE, 1, 0, 8)
			for i in 8:
				var a := i * TAU / 8
				var b := (i + 1) * TAU / 8
				var at := v(cos(a) * 2.45, 0.2, sin(a) * 2.45)
				var to := v(cos(b) * 2.45, 0.2, sin(b) * 2.45)
				m.bar(at, at + v(0, 2.7, 0), 0.07, WHITE, 0, 0, 8).bar(at + v(0, 2.45, 0), to + v(0, 2.45, 0), 0.05, WHITE)
				if i not in [1, 2]: # that's the front
					m.bar(at + v(0, 0.75, 0), to + v(0, 0.75, 0), 0.035, WHITE)
					for k in 3: m.bar(at.lerp(to, (k + 1) / 4.0), at.lerp(to, (k + 1) / 4.0) + v(0, 0.75, 0), 0.02, WHITE, 0, 0, 4)
				m.ball(at.lerp(to, 0.5) + v(0, 2.38, 0), v(0.07, 0.07, 0.07), Color("ffe0a0"), 0, 1.3, 5, 7)
			m.light(v(0, 2.6, 0.6), Color("ffd89a"), 1.5, 6.5)
		"pk_bandroof": # it goes when he's under it
			m.size = v(0, 0, 0)
			m.cyl(v(0, 2.9, 0), 3.0, 0.5, 1.0, Color("4a7a6a"), 3, 0, 8).cyl(v(0, 3.9, 0), 0.5, 0.3, 0.4, WHITE, 0, 0, 8).cyl(v(0, 4.3, 0), 0.5, 0.0, 0.5, Color("4a7a6a"), 3, 0, 8).ball(v(0, 4.85, 0), v(0.1, 0.1, 0.1), GOLD)
		"pk_chess":
			m.size = v(1.0, 0.8, 1.0)
			m.cyl(v(0, 0, 0), 0.25, 0.16, 0.7, STONE, 13).box(v(0, 0.74, 0), v(0.95, 0.08, 0.95), STONE.lightened(0.1), 13)
			m.box(v(0, 0.782, 0), v(0.8, 0.012, 0.8), WHITE)
			for i in 64: if (i + i / 8) % 2: m.quad(v(-0.4 + (i % 8) * 0.1, 0.79, -0.3 + i / 8 * 0.1), v(-0.3 + (i % 8) * 0.1, 0.79, -0.3 + i / 8 * 0.1), v(-0.3 + (i % 8) * 0.1, 0.79, -0.4 + i / 8 * 0.1), v(-0.4 + (i % 8) * 0.1, 0.79, -0.4 + i / 8 * 0.1), Color("6a4a3a"))
			for q: Array in [[0, 0, 0, 0.14], [3, 1, 0, 0.1], [5, 1, 0, 0.1], [6, 2, 0, 0.12], [1, 5, 1, 0.1], [4, 5, 1, 0.1], [4, 7, 1, 0.16], [7, 6, 1, 0.12]]: m.cyl(v(-0.35 + q[0] * 0.1, 0.79, -0.35 + q[1] * 0.1), 0.035, 0.018, q[3], Color("3a2a26") if q[2] == 0 else WHITE, 0, 0, 7).ball(v(-0.35 + q[0] * 0.1, 0.79 + q[3], -0.35 + q[1] * 0.1), v(0.024, 0.024, 0.024), Color("3a2a26") if q[2] == 0 else WHITE, 0, 0, 4, 6)
		"pk_stool":
			m.size = v(0.42, 0.5, 0.42)
			m.cyl(v(0, 0, 0), 0.16, 0.12, 0.42, STONE, 13).cyl(v(0, 0.42, 0), 0.22, 0.22, 0.08, STONE.lightened(0.1), 13)
		"pk_cupboat": # you're meant to go round in it
			m.size = v(0, 0, 0)
			var c := Color(o.get("c", "f2eee6"))
			var c2 := Color(o.get("c2", "d8607a"))
			m.cyl(v(0, -0.02, 0), 1.15, 1.3, 0.08, c, 0, 0, 22)
			for i in 20: # hollow, so that there's room in it
				var a := i * TAU / 20
				var b := (i + 1) * TAU / 20
				var at := func(k: float, r: float, y: float) -> Vector3: return v(cos(k) * r, y, sin(k) * r)
				m.quad(at.call(b, 0.55, 0.06), at.call(a, 0.55, 0.06), at.call(a, 0.86, 0.72), at.call(b, 0.86, 0.72), c)
				m.quad(at.call(a, 0.5, 0.16), at.call(b, 0.5, 0.16), at.call(b, 0.8, 0.72), at.call(a, 0.8, 0.72), c.darkened(0.12))
				m.bar(at.call(a, 0.83, 0.72), at.call(b, 0.83, 0.72), 0.035, c2 if i % 2 else c, 0, 0, 5)
			m.cyl(v(0, 0.1, 0), 0.52, 0.52, 0.06, PINE, 1, 0, 16).box(v(0, 0.36, -0.3), v(0.95, 0.06, 0.3), PINE, 1)
			for i in 6: m.bar(v(0.78 + sin(i * PI / 6) * 0.42, 0.62 - i * 0.075, 0), v(0.78 + sin((i + 1) * PI / 6) * 0.42, 0.62 - (i + 1) * 0.075, 0), 0.05, c, 0, 0, 6)
		"pk_jetty":
			m.size = v(0, 0, 0)
			for i in 7: m.box(v(0, 0.045, -1.2 + i * 0.4), v(1.5, 0.05, 0.36), PINE.darkened(0.05 * (i % 3)), 1)
			for x: float in [-0.75, 0.75]:
				for z: float in [-1.3, 1.3]: m.cyl(v(x, 0, z), 0.08, 0.07, 0.5, WOOD, 1, 0, 8)
		"pk_stones": # flat ones, the good kind
			m.size = v(0, 0, 0)
			m.swept(v(0, 0.004, 0), 1.4, 1.1)
			for i in 9: m.ball(v(sin(i * 2.2) * 0.3, 0.02 + i % 3 * 0.02, cos(i * 1.7) * 0.22), v(0.11, 0.025, 0.08), STONE.darkened(0.05 * (i % 4)), 13, 0.02, 4, 8)
		"pk_rings": # on the water
			m.size = v(0, 0, 0)
			ring(m, Vector3.ZERO, 0.3, 0.02, Color("d8ecf0"), 14)
			ring(m, Vector3.ZERO, 0.17, 0.012, Color("d8ecf0"), 12)
		# ---- the dog park
		"pk_dog":
			m.size = v(0, 0, 0)
			dog(m, o.get("who", "Biscuit"))
		"pk_thing":
			m.size = v(0, 0, 0)
			fetched(m, o.get("k", "ball"), Vector3.ZERO)
		"pk_pile": # everything they've brought him so far
			m.size = v(0.9, 0.5, 0.7)
			m.box(v(0, 0.13, 0), v(1.0, 0.26, 0.75), WOOD.lightened(0.05), 1).box(v(0, 0.25, 0), v(0.9, 0.03, 0.65), Color("4a3a2c"))
			m.say(v(0, 0.13, 0.38), v(0, 0, 0), "BALLS", 0.17, WHITE)
			for i in int(o.get("n", 0)):
				var q: Array = [[-0.3, 0.2, 0.15], [0.25, 0.22, 0.12], [0, 0.34, -0.2], [0.05, 0.27, 0.1], [-0.33, 0.27, -0.12], [0.3, 0.28, -0.1], [0.72, 0.0, 0.1], [-0.72, 0.0, 0.05]][i % 8]
				fetched(m, FETCHED[i % 8], v(q[0], q[1], q[2]))
			if int(o.get("n", 0)) == 0: for q: Array in [[-0.2, 0.05], [0.1, -0.1], [0.22, 0.12]]: fetched(m, "ball", v(q[0], 0.24, q[1]))
		"pk_hoop":
			m.size = v(1.3, 1.3, 0.2)
			for x: float in [-0.62, 0.62]: m.bar(v(x, 0, 0), v(x, 1.3, 0), 0.04, RED).box(v(x, 0.03, 0), v(0.1, 0.06, 0.5), RED)
			for i in 14: m.bar(v(cos(i * TAU / 14) * 0.42, 0.78 + sin(i * TAU / 14) * 0.42, 0), v(cos((i + 1) * TAU / 14) * 0.42, 0.78 + sin((i + 1) * TAU / 14) * 0.42, 0), 0.05, GOLD if i % 2 else BLUE, 0, 0, 6)
			for x: float in [-0.52, 0.52]: m.bar(v(x * 0.8, 0.78, 0), v(x * 1.2, 0.78, 0), 0.02, IRON)
		"pk_tunnel":
			m.size = v(2.4, 0.8, 0.9)
			for i in 12:
				for k in 8:
					var a := PI * k / 8.0
					var b := PI * (k + 1) / 8.0
					var x := -1.2 + i * 0.2
					m.quad(v(x + 0.2, sin(b) * 0.72, cos(b) * 0.42), v(x, sin(b) * 0.72, cos(b) * 0.42), v(x, sin(a) * 0.72, cos(a) * 0.42), v(x + 0.2, sin(a) * 0.72, cos(a) * 0.42), BLUE if i / 2 % 2 else GOLD, 15)
					m.quad(v(x, sin(b) * 0.7, cos(b) * 0.4), v(x + 0.2, sin(b) * 0.7, cos(b) * 0.4), v(x + 0.2, sin(a) * 0.7, cos(a) * 0.4), v(x, sin(a) * 0.7, cos(a) * 0.4), Color("2a2430"))
		"pk_ramp":
			m.size = v(2.6, 0.6, 0.7)
			m.quad(v(-1.3, 0.03, 0.32), v(0, 0.62, 0.32), v(0, 0.62, -0.32), v(-1.3, 0.03, -0.32), BLUE, 1).quad(v(0, 0.62, 0.32), v(1.3, 0.03, 0.32), v(1.3, 0.03, -0.32), v(0, 0.62, -0.32), GOLD, 1)
			for z: float in [-0.3, 0.3]: m.bar(v(-0.25, 0, z), v(0, 0.6, z), 0.04, WOOD).bar(v(0.25, 0, z), v(0, 0.6, z), 0.04, WOOD)
		"pk_bowls":
			m.size = v(0.9, 0.5, 0.4)
			for i in 3: m.cyl(v(-0.32 + i * 0.32, 0, 0.05), 0.13, 0.15, 0.08, [RED, BLUE, GOLD][i]).cyl(v(-0.32 + i * 0.32, 0.07, 0.05), 0.12, 0.12, 0.015, Color("6fa4b8"), 19)
			m.bar(v(0.0, 0, -0.18), v(0, 0.85, -0.18), 0.04, IRON).bar(v(0, 0.82, -0.18), v(0, 0.78, 0.0), 0.03, IRON)
		"pk_hydrant": # their notice board
			m.size = v(0.5, 0.9, 0.5)
			m.cyl(v(0, 0, 0), 0.2, 0.2, 0.08, GOLD).cyl(v(0, 0.08, 0), 0.15, 0.15, 0.5, GOLD).ball(v(0, 0.6, 0), v(0.16, 0.12, 0.16), GOLD).cyl(v(0, 0.7, 0), 0.04, 0.04, 0.07, RED)
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.1, 0.42, 0), v(x * 0.23, 0.42, 0), 0.055, RED)
			ring(m, v(0, 0.1, 0), 0.27, 0.05, Color("5a8a4a"), 10)
		# ---- the small park
		"pk_oak":
			m.size = v(1.7, 9.0, 1.7)
			var bark := Color("6e5640")
			m.cyl(v(0, 0, 0), 1.05, 0.72, 0.9, bark, 1, 0, 12).cyl(v(0, 0.9, 0), 0.72, 0.6, 2.3, bark, 1, 0, 12)
			for i in 6: m.bar(v(cos(i * 1.05) * 0.8, 0.12, sin(i * 1.05) * 0.8), v(cos(i * 1.05) * 1.75, -0.05, sin(i * 1.05) * 1.75), 0.24, bark, 1, 0, 6, 0.08)
			for q: Array in [[-2.6, 5.0, 0.6], [2.7, 4.9, 0.3], [-1.2, 6.0, -1.6], [1.4, 6.1, 1.2], [0.2, 5.6, -2.3]]: m.bar(v(0, 2.9, 0), v(q[0], q[1], q[2]), 0.32, bark, 1, 0, 7, 0.13)
			for q: Array in [[-2.9, 5.5, 0.8, 1.75], [2.9, 5.4, 0.5, 1.7], [-1.3, 6.7, -1.6, 1.9], [1.5, 6.8, 1.0, 1.85], [0.2, 6.2, -2.7, 1.8], [0.0, 7.7, -0.2, 1.8], [-2.0, 5.9, 2.1, 1.3], [2.3, 6.5, -1.6, 1.5]]: m.bough(v(q[0] * 0.25, 4.0, q[2] * 0.25), v(q[0], q[1], q[2]), v(q[3], q[3] * 0.72, q[3]), LEAF.lightened(fmod(q[1] * 1.7, 0.16)), 0.15)
			# and what's in it, on boughs of its own
			for q: Array in [[-3.3, 5.0, 2.3], [3.6, 4.35, 1.4], [-1.3, 4.6, 2.9], [2.2, 4.2, 2.3], [-2.4, 4.3, 2.7], [0.7, 4.1, 3.3], [1.2, 5.2, 2.6]]: m.bar(v(q[0] * 0.12, 3.2, q[2] * 0.12), v(q[0], q[1] + 0.05, q[2] - 0.12), 0.09, bark, 1, 0, 5, 0.03)
			m.at(v(-3.3, 5.0, 2.3), v(15, 20, 38)).quad(v(-0.35, 0, 0), v(0, -0.5, 0), v(0.35, 0, 0), v(0, 0.4, 0), RED).quad(v(0.35, 0, -0.01), v(0, -0.5, -0.01), v(-0.35, 0, -0.01), v(0, 0.4, -0.01), RED).at()
			m.at(v(3.6, 4.3, 1.4), v(70, 0, 20)).cyl(v(0, 0, 0), 0.24, 0.2, 0.05, GOLD, 0, 0.1, 14).at()
			m.at(v(1.2, 5.35, 2.6), v(20, 30, -14)).bar(v(-1.3, 0, 0), v(1.3, 0, 0), 0.24, Color("4a8a7a"), 1, 0, 8, 0.24).ball(v(-1.3, 0, 0), v(0.4, 0.24, 0.24), Color("4a8a7a"), 1).ball(v(1.3, 0, 0), v(0.4, 0.24, 0.24), Color("4a8a7a"), 1).at() # a canoe
			m.at(v(-1.3, 4.6, 2.9), v(-35, 0, 24)).cyl(v(0, 0, 0), 0.5, 0.0, 0.22, Color("5a4a8a"), 15, 0, 10).bar(v(0, -0.6, 0), v(0, 0.2, 0), 0.015, WOOD).at() # an umbrella, the wrong way up
			m.at(v(-0.2, 4.35, 3.0), v(10, 12, -10)).soft(v(0, 0, 0), v(0.95, 0.24, 0.5), 0.08, Color("b86a5a"), 15).soft(v(0, 0.26, -0.22), v(0.95, 0.42, 0.14), 0.06, Color("b86a5a"), 15).soft(v(-0.48, 0.14, 0), v(0.14, 0.34, 0.5), 0.06, Color("b86a5a"), 15).at() # half of a sofa
			for q: Array in [[2.2, 4.2, 2.3, "f0f0f0"], [-2.4, 4.3, 2.7, "e06a5a"], [0.7, 4.1, 3.3, "4a90c8"]]: m.ball(v(q[0], q[1], q[2]), v(0.14, 0.14, 0.14), Color(q[3]), 0, 0.05, 6, 9)
		"pk_duck":
			m.size = v(0, 0, 0)
			var wood: bool = o.get("wood", false)
			var c := Color("b08a5c") if wood else Color("f4efe2")
			var pat := 1 if wood else 0
			m.ball(v(0, 0.07, 0), v(0.11, 0.085, 0.17), c, pat, 0, 6, 9).ball(v(0, 0.12, -0.15), v(0.05, 0.035, 0.07), c.darkened(0.1), pat, 0, 4, 6)
			m.bar(v(0, 0.1, 0.1), v(0, 0.24, 0.13), 0.04, c if not wood else Color("3a6a4a"), pat, 0, 7).ball(v(0, 0.26, 0.14), v(0.058, 0.055, 0.065), c if not wood else Color("3a6a4a"), pat, 0, 5, 8)
			m.box(v(0, 0.25, 0.22), v(0.05, 0.02, 0.08), GOLD)
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.045, 0.28, 0.17), v(0.01, 0.012, 0.01), Color("1c1818"), 0, 0, 4, 5)
			if wood: m.box(v(0, 0.02, 0), v(0.05, 0.1, 0.2), IRON)
		"pk_post": # what's on the end of a piece of string
			m.size = v(0, 0, 0)
			match int(o.get("n", 0)):
				0: m.cyl(v(-0.02, 0.0, 0), 0.07, 0.07, 0.035, RED).cyl(v(-0.02, 0.05, 0), 0.07, 0.07, 0.035, RED).cyl(v(-0.02, 0.03, 0), 0.03, 0.03, 0.03, WHITE)
				1: m.bar(v(0, 0, 0), v(0.05, 0.42, 0), 0.03, IRON).bar(v(0.05, 0.42, 0), v(0.12, 0.34, 0), 0.02, IRON).cyl(v(0.4, 0, 0.1), 0.16, 0.18, 0.08, BLUE).say(v(0.4, 0.045, 0.285), v(0, 0, 0), "REX", 0.07, WHITE)
				2: m.cyl(v(0, 0, 0), 0.1, 0.1, 0.24, Color("c8ccd0")).cyl(v(0, 0.04, 0), 0.103, 0.103, 0.15, RED).cyl(v(0, 0.09, 0), 0.125, 0.125, 0.05, WHITE).say(v(0, 0.17, 0.106), v(0, 0, 0), "SOUP", 0.07, WHITE)
		"pk_twine": # lying in the grass, from the trunk to something
			m.size = v(0, 0, 0)
			var to := v(o.get("x", 1.0), 0, o.get("z", 1.0))
			var side := to.normalized().cross(Vector3.UP)
			var n := int(to.length() / 0.5)
			var last := v(0, 1.7, 0)
			for i in range(1, n + 1):
				var k := i / float(n)
				var at := to * k + side * sin(k * 9.0 + to.x) * 0.22 * (1.0 - k) + v(0, maxf(0.015, 1.7 - i * 0.75), 0)
				m.bar(last, at, 0.009, WHITE, 0, 0.1, 3)
				if o.get("socks", false) and i % 3 == 0 and at.y < 0.1: m.box(at + v(0, 0.02, 0.06), v(0.07, 0.04, 0.2), Color(["c8503e", "4a86b0", "e8b84a", "6a9a5a"][i / 3 % 4]), 15).box(at + v(0.05, 0.02, 0.15), v(0.13, 0.036, 0.07), Color(["c8503e", "4a86b0", "e8b84a", "6a9a5a"][i / 3 % 4]), 15)
				last = at
		"pk_kite": # drawn when he was seven
			m.size = v(0, 0, 0)
			var c := Color("f0e0b8")
			for z: float in [0.0, -0.02]:
				var l := [v(-0.55, 0, z), v(0, -0.95, z), v(0.55, 0, z), v(0, 0.6, z)]
				if z < 0.0: l.reverse()
				m.quad(l[0], l[1], l[2], l[3], c, 15, 0.12)
			m.ball(v(0, -0.08, 0.01), v(0.34, 0.07, 0.012), BLUE).ball(v(0, 0.0, 0.01), v(0.15, 0.12, 0.012), Color("9ad0e0"))
			for i in 4: m.ball(v(-0.2 + i * 0.13, -0.08, 0.02), v(0.022, 0.022, 0.01), RED, 0, 0, 4, 6)
			for i in 5: m.bar(v(sin(i * 1.4) * 0.12, -0.95 - i * 0.28, 0), v(sin((i + 1) * 1.4) * 0.12, -1.23 - i * 0.28, 0), 0.012, WHITE, 0, 0, 3).box(v(sin((i + 1) * 1.4) * 0.12, -1.23 - i * 0.28, 0), v(0.2, 0.06, 0.02), [RED, BLUE, GOLD][i % 3])
		"pk_ring":
			for i in 23:
				var a := i * TAU / 23 + sin(i * 5.0) * 0.07
				var at := v(cos(a) * (1.5 + sin(i * 3.0) * 0.06), 0, sin(a) * 1.5)
				var s := 0.75 + (i * 7 % 5) * 0.12
				m.cyl(at, 0.035 * s, 0.03 * s, 0.15 * s, Color("efe6d2"), 0, 0, 6).ball(at + v(0, 0.15 * s, 0), v(0.1, 0.065, 0.1) * s, Color("d0503c") if i % 4 else Color("e8c890"), 0, 0, 4, 9)
				if i % 4: for k in 3: m.ball(at + v(cos(k * 2.1) * 0.055, 0.195, sin(k * 2.1) * 0.055) * s, v(0.016, 0.01, 0.016) * s, Color("f8f0e0"), 0, 0, 3, 5)
		"pk_moss":
			for i in 5: m.ball(v(cos(i * 1.26) * 0.36, 0.0, sin(i * 1.26) * 0.28), v(0.42, 0.055, 0.36), LEAF.lightened(0.05 * (i % 3)), 6, 0, 4, 10)
			m.ball(v(0, 0.02, -0.55), v(0.26, 0.11, 0.17), LEAF.lightened(0.14), 6, 0, 5, 10)
			for i in 7: flower(m, v(-0.75 + (i * 3 % 7) * 0.25, 0, -0.55 + sin(i * 4.0) * 0.35), Color("8ab0f0"), 0.13)
		"pk_spoons":
			m.size = v(0.4, 2.0, 0.3)
			m.bar(v(-0.45, 0, 0), v(-0.42, 2.0, 0), 0.05, Color("7a5a3e"), 1).bar(v(-0.42, 1.94, 0), v(0.45, 2.04, 0), 0.035, Color("7a5a3e"), 1)
			for i in 6:
				var x := -0.28 + i * 0.13
				var y := 1.42 - (i * 2 % 3) * 0.12
				m.bar(v(x, 1.98, 0), v(x, y, 0), 0.006, Color("d8ccb0"), 0, 0, 3).bar(v(x, y, 0), v(x, y - 0.2, 0), 0.013, Color("c8d0d8"), 0, 0.05, 4).ball(v(x, y - 0.25, 0), v(0.045, 0.065, 0.02), Color("d8e0e8"), 0, 0.08, 5, 8)
		"pk_bush": # a plain one, for hedges
			for q: Array in [[-0.28, 0.3, 0.4], [0.3, 0.28, 0.38], [0.02, 0.44, 0.42]]: m.ball(v(q[0], q[1], 0.05), v(q[2], q[2] * 0.85, q[2]), LEAF.darkened(q[1] * 0.25), 6, 0, 4, 7)
		"pk_lamp":
			m.size = v(0.3, 3.0, 0.3)
			m.cyl(v(0, 0, 0), 0.16, 0.08, 0.35, IRON, 0, 0, 6).cyl(v(0, 0.3, 0), 0.055, 0.045, 2.4, IRON, 0, 0, 6).cyl(v(0, 2.7, 0), 0.09, 0.15, 0.06, IRON, 0, 0, 6).ball(v(0, 2.95, 0), v(0.19, 0.2, 0.19), Color("ffe6b0"), 0, 1.15, 4, 8).cyl(v(0, 3.12, 0), 0.12, 0.0, 0.12, IRON, 0, 0, 6)
		"pk_sundial":
			m.size = v(0.9, 1.0, 0.9)
			m.cyl(v(0, 0, 0), 0.4, 0.34, 0.14, STONE, 13).cyl(v(0, 0.14, 0), 0.2, 0.15, 0.66, STONE, 13).cyl(v(0, 0.8, 0), 0.42, 0.42, 0.08, STONE.lightened(0.1), 13, 0, 18)
			for i in 12: m.box(v(cos(i * TAU / 12) * 0.34, 0.885, sin(i * TAU / 12) * 0.34), v(0.04, 0.01, 0.04), IRON)
			match o.get("hand", ""): # what tells the time on it: see sd_noon.gd
				"none": m.cyl(v(0, 0.88, 0), 0.03, 0.03, 0.01, IRON.darkened(0.3), 0, 0, 8)
				"tin", "leaning": # a man in a coat, cut out of tin
					var lean := 0.09 if o.hand == "leaning" else 0.0
					var tin := Color("c4ccd2")
					m.box(v(0, 1.02, 0), v(0.016, 0.28, 0.24), tin, 0, 0.08).box(v(0, 1.22, -lean * 0.6), v(0.016, 0.18, 0.18), tin, 0, 0.08)
					m.ball(v(0, 1.37, -lean), v(0.016, 0.077, 0.07), tin, 0, 0.08).box(v(0, 1.435, -lean), v(0.018, 0.028, 0.24), tin, 0, 0.08).box(v(0, 1.49, -lean), v(0.018, 0.1, 0.13), tin, 0, 0.08)
				_: m.quad(v(0, 0.88, 0.2), v(0, 0.88, -0.2), v(0, 1.16, -0.2), v(0, 1.16, -0.19), GOLD).quad(v(0.012, 0.88, -0.2), v(0.012, 0.88, 0.2), v(0.012, 1.16, -0.19), v(0.012, 1.16, -0.2), GOLD)
		"pk_roses":
			m.size = v(1.8, 0.8, 0.8)
			for i in 4: m.ball(v(-0.6 + i * 0.4, 0.34, sin(i * 2.0) * 0.12), v(0.34, 0.34, 0.32), LEAF.darkened(0.08 * (i % 2)), 6, 0, 4, 7)
			for i in 11: m.ball(v(-0.75 + (i * 5 % 13) * 0.125, 0.42 + (i % 4) * 0.07, 0.12 + sin(i * 2.2) * 0.2), v(0.085, 0.08, 0.085), Color(Color(["d8485a", "f0c8d0", "f0d070", "f4eee4"][int(o.get("n", 0))]), 0.045), 22, 0.05, 2, 5) # no roses in the snow
		"pk_bin":
			m.size = v(0.6, 0.95, 0.6)
			for i in 12: m.box(v(cos(i * TAU / 12) * 0.25, 0.45, sin(i * TAU / 12) * 0.25), v(0.09, 0.82, 0.09), Color("4a6a4a"), 1)
			m.cyl(v(0, 0.05, 0), 0.23, 0.23, 0.72, Color("2a2e2e"))
			ring(m, v(0, 0.86, 0), 0.27, 0.03, IRON, 12)
		# ---- the playground
		"pk_swings":
			m.size = v(0, 0, 0)
			for x: float in [-2.0, 2.0]:
				for z: float in [-0.85, 0.85]: m.bar(v(x, 0, z), v(x, 2.5, 0), 0.05, RED)
			m.bar(v(-2.0, 2.5, 0), v(2.0, 2.5, 0), 0.06, GOLD)
		"pk_seat": # hung from its top, so it can swing
			m.size = v(0, 0, 0)
			for x: float in [-0.24, 0.24]: m.bar(v(x, 0, 0), v(x, -1.95, 0), 0.012, Color("c8ccd0"), 0, 0, 4)
			m.box(v(0, -1.97, 0), v(0.54, 0.045, 0.24), Color("2e3438"))
		"pk_slide": # it's a long one
			m.size = v(0, 0, 0)
			for i in 8:
				var y0 := 1.9 - i * 0.21 - sin(i * 0.8) * 0.06
				var y1 := 1.9 - (i + 1) * 0.21 - sin((i + 1) * 0.8) * 0.06
				m.quad(v(0.6 + (i + 1) * 0.42, y1, 0.3), v(0.6 + (i + 1) * 0.42, y1, -0.3), v(0.6 + i * 0.42, y0, -0.3), v(0.6 + i * 0.42, y0, 0.3), GOLD)
				m.quad(v(0.6 + i * 0.42, y0 - 0.03, 0.3), v(0.6 + i * 0.42, y0 - 0.03, -0.3), v(0.6 + (i + 1) * 0.42, y1 - 0.03, -0.3), v(0.6 + (i + 1) * 0.42, y1 - 0.03, 0.3), GOLD.darkened(0.2))
				for z: float in [-0.32, 0.32]: m.bar(v(0.6 + i * 0.42, y0 + 0.1, z), v(0.6 + (i + 1) * 0.42, y1 + 0.1, z), 0.05, RED)
			m.box(v(0.1, 1.86, 0), v(1.05, 0.07, 0.8), PINE, 1)
			for x: float in [-0.35, 0.55]:
				for z: float in [-0.36, 0.36]: m.bar(v(x, 0, z), v(x, 2.75, z), 0.045, BLUE)
			for z: float in [-0.36, 0.36]: m.bar(v(-0.35, 2.4, z), v(0.55, 2.4, z), 0.035, BLUE)
			m.gable(v(0.1, 2.75, 0), v(1.3, 0.45, 1.1), RED, 3, WHITE)
			for i in 6: m.bar(v(-0.95 + i * 0.1, 0.25 + i * 0.3, -0.3), v(-0.95 + i * 0.1, 0.25 + i * 0.3, 0.3), 0.03, STONE)
			for z: float in [-0.32, 0.32]: m.bar(v(-1.05, 0, z), v(-0.4, 1.9, z), 0.035, BLUE)
			m.bar(v(3.0, 0, -0.28), v(3.0, 0.62, -0.28), 0.04, BLUE).bar(v(3.0, 0, 0.28), v(3.0, 0.62, 0.28), 0.04, BLUE)
		"pk_round": # it goes round
			m.size = v(0, 0, 0)
			for i in 8:
				var a := i * TAU / 8
				var b := (i + 1) * TAU / 8
				m.quad(v(cos(a) * 0.1, 0.24, sin(a) * 0.1), v(cos(b) * 0.1, 0.24, sin(b) * 0.1), v(cos(b) * 1.3, 0.24, sin(b) * 1.3), v(cos(a) * 1.3, 0.24, sin(a) * 1.3), [RED, GOLD, BLUE, WHITE][i % 4])
				m.quad(v(cos(b) * 1.3, 0.12, sin(b) * 1.3), v(cos(a) * 1.3, 0.12, sin(a) * 1.3), v(cos(a) * 1.3, 0.24, sin(a) * 1.3), v(cos(b) * 1.3, 0.24, sin(b) * 1.3), IRON)
			m.cyl(v(0, 0, 0), 0.2, 0.2, 0.26, IRON).cyl(v(0, 0.24, 0), 0.07, 0.07, 0.75, IRON).ball(v(0, 1.0, 0), v(0.1, 0.1, 0.1), RED)
			for i in 4:
				var a := i * TAU / 4 + 0.39
				m.bar(v(cos(a) * 1.15, 0.24, sin(a) * 1.15), v(cos(a) * 1.15, 0.95, sin(a) * 1.15), 0.03, IRON).bar(v(cos(a) * 1.15, 0.95, sin(a) * 1.15), v(0, 0.95, 0), 0.03, IRON)
		"pk_seesaw":
			m.size = v(3.2, 0.7, 0.5)
			m.gable(v(0, 0, 0), v(0.5, 0.52, 0.6), IRON, 0, IRON, 0)
			m.at(v(0, 0.55, 0), v(0, 0, 12)).box(v(0, 0, 0), v(3.3, 0.07, 0.3), GOLD, 1)
			for x: float in [-1.0, 1.0]: m.bar(v(x * 1.15, 0, -0.16), v(x * 1.15, 0.3, -0.16), 0.02, RED).bar(v(x * 1.15, 0, 0.16), v(x * 1.15, 0.3, 0.16), 0.02, RED).bar(v(x * 1.15, 0.3, -0.18), v(x * 1.15, 0.3, 0.18), 0.025, RED).box(v(x * 1.45, 0.05, 0), v(0.3, 0.04, 0.34), RED)
			m.at()
		"pk_spring":
			m.size = v(0, 0, 0)
			for i in 14: m.bar(v(cos(i * 1.2) * 0.13, 0.03 + i * 0.022, sin(i * 1.2) * 0.13), v(cos((i + 1) * 1.2) * 0.13, 0.052 + i * 0.022, sin((i + 1) * 1.2) * 0.13), 0.02, IRON, 0, 0, 4)
			m.cyl(v(0, 0, 0), 0.22, 0.22, 0.03, IRON)
		"pk_bigduck": # what's on the spring
			m.size = v(0, 0, 0)
			var c := Color("f0c840")
			m.ball(v(0, 0.22, 0), v(0.25, 0.24, 0.46), c).ball(v(0, 0.34, -0.42), v(0.1, 0.08, 0.14), c).bar(v(0, 0.35, 0.32), v(0, 0.68, 0.4), 0.13, c, 0, 0, 9).ball(v(0, 0.76, 0.42), v(0.17, 0.16, 0.18), c)
			m.box(v(0, 0.73, 0.63), v(0.17, 0.05, 0.16), Color("e88030")).bar(v(-0.3, 0.62, 0.3), v(0.3, 0.62, 0.3), 0.03, IRON)
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.12, 0.82, 0.52), v(0.028, 0.035, 0.028), Color("1c1818"), 0, 0, 4, 6)
		"pk_sand":
			m.size = v(0, 0, 0)
			for q: Array in [[0, -1.35, 3.0, 0.16], [0, 1.35, 3.0, 0.16], [-1.45, 0, 0.16, 2.7], [1.45, 0, 0.16, 2.7]]: m.box(v(q[0], 0.09, q[1]), v(q[2], 0.18, q[3]), WOOD, 1)
			m.box(v(0, 0.03, 0), v(2.8, 0.06, 2.6), Color("d8c08a"), 12)
			m.ball(v(-0.6, 0.03, -0.5), v(0.5, 0.24, 0.45), Color("dcc690"), 12)
			for i in 4: m.cyl(v(0.35 + (i % 2) * 0.4, 0.05, -0.55 + i / 2 * 0.4), 0.13, 0.1, 0.24, Color("e0cc98"), 12, 0, 10).cyl(v(0.35 + (i % 2) * 0.4, 0.29, -0.55 + i / 2 * 0.4), 0.13, 0.0, 0.13, Color("e0cc98"), 12, 0, 10)
			m.cyl(v(-0.3, 0.06, 0.6), 0.1, 0.13, 0.2, RED).bar(v(0.5, 0.08, 0.75), v(0.85, 0.12, 0.6), 0.02, BLUE).ball(v(0.42, 0.08, 0.78), v(0.08, 0.02, 0.06), BLUE)
		"pk_rocket":
			m.size = v(1.7, 4.4, 1.7)
			for y: float in [0.7, 1.4, 2.1, 2.8]: ring(m, v(0, y, 0), 0.85 - maxf(0.0, y - 1.9) * 0.38, 0.035, RED if y != 1.4 else BLUE, 12)
			for i in 6:
				var a := i * TAU / 6
				m.bar(v(cos(a) * 0.85, 0.35, sin(a) * 0.85), v(cos(a) * 0.85, 2.0, sin(a) * 0.85), 0.035, WHITE).bar(v(cos(a) * 0.85, 2.0, sin(a) * 0.85), v(cos(a) * 0.12, 3.8, sin(a) * 0.12), 0.035, WHITE)
				if i % 2 == 0: m.bar(v(cos(a) * 0.85, 1.0, sin(a) * 0.85), v(cos(a) * 1.35, 0, sin(a) * 1.35), 0.05, RED).bar(v(cos(a) * 0.85, 0.35, sin(a) * 0.85), v(cos(a) * 1.35, 0, sin(a) * 1.35), 0.05, RED)
			m.cyl(v(0, 1.38, 0), 0.8, 0.8, 0.05, PINE, 1, 0, 12).cyl(v(0, 3.75, 0), 0.16, 0.0, 0.5, RED).box(v(0, 1.75, 0.5), v(0.5, 0.35, 0.05), IRON).ball(v(-0.12, 1.78, 0.54), v(0.05, 0.05, 0.03), GOLD, 0, 0.5).ball(v(0.1, 1.78, 0.54), v(0.05, 0.05, 0.03), RED, 0, 0.5)
		"pk_hop": # chalk
			m.size = v(0, 0, 0)
			m.swept(v(-0.25, 0.002, 0), 4.7, 1.9)
			var x := -2.0
			for i in 7:
				for z: float in ([-0.28, 0.28] if i in [2, 5] else [0.0]):
					for q: Array in [[0, -0.26, 0.54, 0.03], [0, 0.26, 0.54, 0.03], [-0.26, 0, 0.03, 0.54], [0.26, 0, 0.03, 0.54]]: m.box(v(x + q[0], 0.008, z + q[1]), v(q[2], 0.012, q[3]), WHITE, 0, 0.03)
					m.say(v(x, 0.02, z), v(-90, 0, 0), str([1, 2, 3, 4, 5, 6, 8][i]), 0.3, [WHITE, Color("f0c0d0"), Color("c0e0f0")][i % 3], "hand")
				x += 0.58
		# ---- the graveyard
		"pk_grave":
			m.size = v(0.75, 0.9, 0.3)
			var c := STONE.darkened(0.06 * (int(o.get("n", 0)) % 4))
			match int(o.get("k", 0)):
				0: m.box(v(0, 0.35, 0), v(0.66, 0.7, 0.16), c, 13).at(v(0, 0.7, 0), v(90, 0, 0)).cyl(v(0, -0.08, 0), 0.33, 0.33, 0.16, c, 13, 0, 18).at()
				1: m.box(v(0, 0.42, 0), v(0.6, 0.84, 0.15), c, 13).box(v(0, 0.05, 0), v(0.8, 0.1, 0.32), c.darkened(0.08), 13)
				2: m.box(v(0, 0.5, 0), v(0.2, 1.0, 0.16), c, 13).box(v(0, 0.72, 0), v(0.62, 0.2, 0.16), c, 13).box(v(0, 0.08, 0), v(0.6, 0.16, 0.34), c.darkened(0.08), 13)
				3: m.box(v(0, 0.14, 0.05), v(0.85, 0.28, 0.42), c, 13).box(v(0, 0.55, 0), v(0.3, 0.62, 0.24), c, 13).ball(v(0, 0.98, 0), v(0.18, 0.18, 0.18), c, 13)
			var t: String = o.get("t", "")
			if t != "": m.say(v(0, 0.55 if int(o.get("k", 0)) != 3 else 0.14, 0.09 if int(o.get("k", 0)) != 3 else 0.27), v(0, 0, 0), t, 0.085, IRON)
			if o.get("moss", false):
				for i in 14: m.ball(v(sin(i * 2.7) * 0.4, 0.05 + (i * 5 % 9) * 0.09, 0.1 + cos(i * 1.3) * 0.05), v(0.13, 0.09, 0.07), LEAF.darkened(0.1 * (i % 3)), 6, 0, 4, 7)
				for i in 8: m.bar(v(-0.4 + i * 0.115, 0, 0.22), v(-0.43 + i * 0.12, 0.34 + (i % 3) * 0.09, 0.2), 0.018, LEAF.lightened(0.08), 0, 0, 4, 0.004)
			elif o.get("nice", false): for i in 5: flower(m, v(-0.22 + i * 0.11, 0, 0.3 + (i % 2) * 0.06), Color(BLOOMS[i]), 0.17)
		"pk_angel":
			m.size = v(1.0, 2.2, 1.0)
			var c := STONE.lightened(0.12)
			m.box(v(0, 0.35, 0), v(0.95, 0.7, 0.95), STONE, 13).box(v(0, 0.74, 0), v(1.06, 0.09, 1.06), c, 13).cyl(v(0, 0.78, 0), 0.32, 0.15, 0.95, c, 13).ball(v(0, 1.88, 0.03), v(0.13, 0.15, 0.13), c, 13)
			for x: float in [-1.0, 1.0]:
				m.at(v(x * 0.3, 1.5, -0.14), v(0, x * -20, x * -18)).ball(v(0, 0, 0), v(0.16, 0.5, 0.05), c, 13).at()
				m.bar(v(x * 0.15, 1.6, 0.03), v(x * 0.1, 1.35, 0.26), 0.055, c, 13)
			m.cyl(v(0, 1.3, 0.3), 0.07, 0.09, 0.16, c, 13) # it's a cup of tea
		"pk_tomb":
			m.size = v(2.6, 2.7, 2.2)
			m.box(v(0, 0.12, 0), v(2.9, 0.24, 2.5), STONE.darkened(0.1), 13).box(v(0, 1.3, 0), v(2.5, 2.1, 2.1), STONE, 2).gable(v(0, 2.35, 0), v(2.9, 0.7, 2.6), STONE.darkened(0.15), 13, STONE, 13)
			for x: float in [-0.95, 0.95]: m.cyl(v(x, 0.24, 1.15), 0.15, 0.13, 2.1, STONE.lightened(0.12), 13)
			m.box(v(0, 1.12, 1.07), v(1.0, 1.75, 0.08), Color("4a5a52"), 13).ball(v(0.33, 1.1, 1.13), v(0.05, 0.05, 0.03), GOLD).box(v(0, 2.2, 1.08), v(1.5, 0.28, 0.06), STONE.lightened(0.15)).say(v(0, 2.2, 1.12), v(0, 0, 0), "PUDDING", 0.24, IRON)
			m.cyl(v(0.66, 1.2, 1.06), 0.04, 0.04, 0.04, GOLD).box(v(0, 0.255, 1.36), v(0.8, 0.02, 0.35), Color("8a5a3a"), 15)
		"pk_iron": # railings
			m.size = v(2.0, 1.0, 0.16)
			m.box(v(0, 0.12, 0), v(2.0, 0.24, 0.2), STONE.darkened(0.1), 2)
			for y: float in [0.36, 0.86]: m.bar(v(-1.0, y, 0), v(1.0, y, 0), 0.022, IRON, 0, 0, 4)
			for i in 6: m.bar(v(-0.84 + i * 0.335, 0.2, 0), v(-0.84 + i * 0.335, 1.0, 0), 0.022, IRON, 0, 0, 3)
		"pk_lantern":
			m.size = v(0.4, 1.7, 0.4)
			m.bar(v(0, 0, 0), v(0, 1.4, 0), 0.04, IRON).box(v(0, 1.55, 0), v(0.22, 0.28, 0.22), Color("ffd890"), 0, 1.1).cyl(v(0, 1.69, 0), 0.2, 0.0, 0.16, IRON, 0, 0, 4)
		"pk_barrow":
			m.size = v(0.7, 0.7, 1.4)
			m.quad(v(-0.3, 0.3, 0.45), v(0.3, 0.3, 0.45), v(0.4, 0.68, 0.62), v(-0.4, 0.68, 0.62), RED).box(v(0, 0.3, 0.05), v(0.6, 0.04, 0.8), RED)
			for x: float in [-1.0, 1.0]: m.quad(v(x * 0.3, 0.3, 0.45), v(x * 0.3, 0.3, -0.35), v(x * 0.4, 0.68, -0.4), v(x * 0.4, 0.68, 0.62), RED).quad(v(x * 0.3, 0.3, -0.35), v(x * 0.3, 0.3, 0.45), v(x * 0.4, 0.68, 0.62), v(x * 0.4, 0.68, -0.4), RED.darkened(0.2)).bar(v(x * 0.26, 0.3, 0.3), v(x * 0.3, 0.55, -1.0), 0.03, WOOD, 1).bar(v(x * 0.26, 0.3, -0.25), v(x * 0.26, 0, -0.35), 0.025, IRON)
			m.bar(v(-0.05, 0.16, 0.62), v(0.05, 0.16, 0.62), 0.16, IRON, 0, 0, 12)
			for i in 9: m.ball(v(sin(i * 2.0) * 0.22, 0.58 + (i % 3) * 0.06, cos(i * 2.9) * 0.3), v(0.17, 0.09, 0.15), [LEAF, Color("a87a3a"), Color("c8903a")][i % 3], 6, 0, 4, 7)
		# ---- the community garden
		"pk_bed":
			m.size = v(2.2, 0.35, 1.2)
			m.box(v(0, 0.16, 0), v(2.2, 0.32, 1.2), WOOD.lightened(0.05), 1).box(v(0, 0.31, 0), v(2.06, 0.05, 1.06), DIRT.darkened(0.25 if o.get("wet", 0) else 0.0), 12)
			if o.has("n"): m.box(v(-0.95, 0.5, 0.52), v(0.3, 0.22, 0.03), WHITE).bar(v(-0.95, 0.1, 0.5), v(-0.95, 0.5, 0.5), 0.02, WOOD).say(v(-0.95, 0.5, 0.54), v(0, 0, 0), str(o.n), 0.19, IRON)
			var k: String = o.get("crop", "")
			var far: int = o.get("grown", 0)
			match k:
				"": pass
				"tomato":
					for i in 4:
						var x := -0.72 + i * 0.48
						m.bar(v(x, 0.3, 0), v(x, 1.25, 0), 0.015, PINE, 0, 0, 4)
						for j in 5: m.ball(v(x + sin(j * 2.0) * 0.09, 0.5 + j * 0.16, cos(j * 2.4) * 0.09), v(0.13, 0.08, 0.12), LEAF.lightened(0.06 * (j % 2)), 0, 0, 3, 5)
						for j in 4: m.ball(v(x + sin(j * 2.6) * 0.13, 0.5 + j * 0.18, 0.13), v(0.052, 0.052, 0.052), RED, 0, 0.05, 2, 5)
				"cabbage": for i in 8: m.ball(v(-0.78 + (i % 4) * 0.52, 0.4, -0.25 + i / 4 * 0.5), v(0.17, 0.13, 0.17), Color("8ab86a").lightened(0.08 * (i % 2)), 0, 0, 4, 7).ball(v(-0.78 + (i % 4) * 0.52, 0.34, -0.25 + i / 4 * 0.5), v(0.23, 0.06, 0.23), LEAF, 0, 0, 4, 8)
				"flowers": for i in 22: flower(m, v(-0.95 + (i % 11) * 0.19, 0.32, -0.28 + i / 11 * 0.5 + sin(i * 3.0) * 0.07), Color(BLOOMS[i % 5]), 0.24 + (i % 3) * 0.08)
				"zucchini": m.soft(v(0, 0.62, 0.02), v(1.9, 0.62, 0.7), 0.3, Color("5a8a3a"), 8).bar(v(-0.92, 0.66, 0), v(-1.05, 0.85, 0), 0.05, LEAF)
				_: for i in (2 if k == "pumpkin" else 3 if k == "beans" else 5): crop(m, k, far, v((i - ((2 if k == "pumpkin" else 3 if k == "beans" else 5) - 1) / 2.0) * (0.9 if k == "pumpkin" else 0.62 if k == "beans" else 0.4), 0.32, 0.05 * (1 if i % 2 else -1)))
		"pk_scarecrow":
			m.size = v(0.5, 1.9, 0.4)
			m.bar(v(0, 0, 0), v(0, 1.7, 0), 0.05, WOOD, 1).bar(v(-0.75, 1.25, 0), v(0.75, 1.25, 0), 0.04, WOOD, 1)
			m.soft(v(0, 1.05, 0.02), v(0.5, 0.72, 0.3), 0.12, Color("6a5a48"), 16)
			for x: float in [-1.0, 1.0]:
				m.bar(v(x * 0.22, 1.27, 0.02), v(x * 0.62, 1.24, 0.02), 0.1, Color("6a5a48"), 16, 0, 7)
				for i in 4: m.bar(v(x * 0.62, 1.24, 0.02), v(x * 0.78, 1.16 + i * 0.05, 0.02 + i * 0.03), 0.012, GOLD, 0, 0, 3)
			m.ball(v(0, 1.62, 0.02), v(0.17, 0.19, 0.17), Color("d8c090"), 15).cyl(v(0, 1.75, 0.02), 0.31, 0.31, 0.03, Color("4a3a32"), 15, 0, 16).cyl(v(0, 1.78, 0.02), 0.18, 0.15, 0.17, Color("4a3a32"), 15).cyl(v(0, 1.79, 0.02), 0.185, 0.18, 0.045, Color("a83a3a"))
			for x: float in [-0.06, 0.06]: m.ball(v(x, 1.64, 0.18), v(0.02, 0.02, 0.015), IRON, 0, 0, 4, 5)
			m.bar(v(-0.06, 1.55, 0.18), v(0.07, 1.56, 0.18), 0.008, IRON, 0, 0, 4)
		"pk_shed":
			m.size = v(2.3, 2.2, 1.7)
			m.box(v(0, 0.95, 0), v(2.2, 1.9, 1.6), Color("7a9a8a"), 9).gable(v(0, 1.9, 0), v(2.6, 0.6, 2.0), Color("5a4640"), 3, Color("7a9a8a"))
			m.box(v(-0.35, 0.86, 0.82), v(0.8, 1.7, 0.05), WHITE, 1).ball(v(-0.05, 0.85, 0.86), v(0.035, 0.035, 0.03), IRON).box(v(0.62, 1.15, 0.82), v(0.5, 0.45, 0.04), Color("9ac0c8"))
			m.bar(v(0.95, 0, 0.92), v(0.88, 1.35, 0.84), 0.022, WOOD).box(v(0.95, 0.1, 0.92), v(0.2, 0.24, 0.02), IRON)
		"pk_glass":
			m.size = v(2.7, 2.0, 1.9)
			for x: float in [-1.3, -0.43, 0.43, 1.3]:
				for z: float in [-0.9, 0.9]: m.bar(v(x, 0, z), v(x, 1.35, z), 0.035, WHITE, 0, 0, 4).bar(v(x, 1.35, z), v(x, 2.0, 0), 0.035, WHITE, 0, 0, 4)
			for q: Array in [[1.35, 0.9], [1.35, -0.9], [2.0, 0.0]]: m.bar(v(-1.3, q[0], q[1]), v(1.3, q[0], q[1]), 0.035, WHITE, 0, 0, 4)
			for z: float in [-0.9, 0.9]: m.box(v(0, 0.16, z), v(2.6, 0.32, 0.06), WHITE, 9)
			m.box(v(0, 0.5, -0.45), v(2.4, 0.06, 0.6), PINE, 1)
			for i in 5: m.cyl(v(-0.95 + i * 0.46, 0.53, -0.45), 0.1, 0.13, 0.2, Color("b8603a")).ball(v(-0.95 + i * 0.46, 0.85, -0.45), v(0.16, 0.18, 0.14), [LEAF, Color(BLOOMS[i % 5]), LEAF.lightened(0.15)][i % 3], 0, 0, 5, 8)
		"pk_butt": # it's for rain water
			m.size = v(0.75, 1.0, 0.75)
			m.cyl(v(0, 0, 0), 0.3, 0.36, 0.5, WOOD, 1, 0, 14).cyl(v(0, 0.5, 0), 0.36, 0.3, 0.45, WOOD, 1, 0, 14).cyl(v(0, 0.93, 0), 0.28, 0.28, 0.02, Color("4a7a90"), 19)
			for y: float in [0.2, 0.72]: ring(m, v(0, y, 0), 0.35, 0.02, IRON, 14)
			m.cyl(v(0.5, 0, 0.2), 0.13, 0.11, 0.24, Color("5a8a6a")).bar(v(0.6, 0.12, 0.2), v(0.82, 0.3, 0.2), 0.022, Color("5a8a6a")).ball(v(0.83, 0.31, 0.2), v(0.05, 0.03, 0.05), Color("5a8a6a"), 0, 0, 4, 7)
		"pk_heap":
			m.size = v(1.5, 0.9, 1.2)
			for x: float in [-0.75, 0.75]: m.box(v(x, 0.4, 0), v(0.06, 0.8, 1.2), WOOD, 1)
			m.box(v(0, 0.4, -0.58), v(1.5, 0.8, 0.06), WOOD, 1).box(v(0, 0.2, 0.58), v(1.5, 0.4, 0.06), WOOD, 1).ball(v(0, 0.35, 0), v(0.68, 0.42, 0.52), DIRT, 12)
			for i in 9: m.ball(v(sin(i * 2.3) * 0.45, 0.68 + cos(i * 1.6) * 0.07, cos(i * 2.9) * 0.3), v(0.09, 0.03, 0.07), [LEAF, GOLD, Color("c86a4a")][i % 3], 0, 0, 4, 6)
		"pk_honest": # take one, leave what you like
			m.size = v(1.6, 1.0, 0.7)
			for x: float in [-0.7, 0.7]: m.box(v(x, 0.38, 0), v(0.08, 0.76, 0.5), WOOD, 1)
			m.box(v(0, 0.78, 0), v(1.6, 0.06, 0.65), PINE, 1).box(v(0.55, 0.92, 0), v(0.3, 0.22, 0.26), Color("5a8a6a")).say(v(0.55, 0.92, 0.135), v(0, 0, 0), "HONEST\nBOX", 0.075, WHITE)
			m.box(v(0, 0.55, 0.33), v(1.1, 0.26, 0.03), WHITE).say(v(0, 0.55, 0.35), v(0, 0, 0), "SPARE VEG", 0.16, IRON)
			for i in mini(int(o.get("n", 0)), 5): crop(m, CROPS[i % 4] if i % 4 in [0, 2] else "turnip", 3, v(-0.62 + i * 0.22, 0.81, -0.05 + (i % 2) * 0.12), 0.7)
		"pk_ribbons":
			m.size = v(1.4, 1.6, 0.2)
			for x: float in [-0.6, 0.6]: m.box(v(x, 0.8, 0), v(0.08, 1.6, 0.08), WOOD, 1)
			m.box(v(0, 1.15, 0), v(1.35, 0.85, 0.06), Color("c8a878"), 15).say(v(0, 1.47, 0.04), v(0, 0, 0), "BEST IN BED", 0.13, IRON)
			for i in 3 + mini(int(o.get("n", 0)), 3):
				var at := v(-0.5 + i * 0.2, 1.2, 0.04)
				var c: Color = [BLUE, RED, WHITE, Color("8a5aa8"), Color("4a9a6a"), GOLD][i]
				m.at(at, v(90, 0, 0)).cyl(v(0, 0, 0), 0.08, 0.08, 0.025, c, 0, 0, 12).cyl(v(0, 0.02, 0), 0.045, 0.045, 0.015, WHITE, 0, 0, 10).at()
				for x: float in [-0.03, 0.03]: m.box(at + v(x, -0.15, 0), v(0.04, 0.2, 0.012), c.darkened(0.12))
		# ---- the falls
		"pk_easel":
			m.size = v(0.9, 1.6, 0.8)
			for x: float in [-0.35, 0.35]: m.bar(v(x, 0, 0.15), v(x * 0.3, 1.7, -0.1), 0.025, WOOD)
			m.bar(v(0, 0, -0.55), v(0, 1.5, -0.08), 0.025, WOOD).box(v(0, 0.75, 0.08), v(0.8, 0.04, 0.1), WOOD)
			m.at(v(0, 1.1, 0.04), v(-9, 0, 0)).box(v(0, 0, 0), v(0.8, 0.62, 0.03), WHITE).box(v(0, 0.16, 0.017), v(0.78, 0.28, 0.006), Color("9ac0d8")).box(v(0, -0.14, 0.017), v(0.78, 0.32, 0.006), Color("5a7a4a")).box(v(0, 0.0, 0.021), v(0.13, 0.34, 0.006), Color("e8f4f8")).box(v(0, -0.2, 0.022), v(0.46, 0.09, 0.006), BLUE).at()
			m.cyl(v(0.62, 0, 0.1), 0.1, 0.12, 0.2, Color("6a6a70")).bar(v(0.6, 0.1, 0.1), v(0.7, 0.42, 0.12), 0.012, GOLD).bar(v(0.64, 0.1, 0.1), v(0.56, 0.4, 0.06), 0.012, RED)
		"pk_book":
			m.size = v(0.7, 1.05, 0.5)
			m.cyl(v(0, 0, 0), 0.2, 0.07, 0.85, WOOD, 1).at(v(0, 0.95, 0), v(24, 0, 0)).box(v(0, 0, 0), v(0.66, 0.05, 0.48), WOOD, 1).box(v(-0.14, 0.04, 0), v(0.27, 0.03, 0.38), WHITE).box(v(0.14, 0.04, 0), v(0.27, 0.03, 0.38), WHITE.darkened(0.04)).bar(v(0.02, 0.07, -0.05), v(0.16, 0.08, 0.1), 0.01, BLUE)
			for i in 5: m.box(v(-0.14, 0.058, -0.13 + i * 0.06), v(0.2, 0.003, 0.012), Color("8a90a0"))
			m.at()
		_: return false
	return true

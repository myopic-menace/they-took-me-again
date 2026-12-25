class_name ShProps
extends RefCounted
## What's in the stores, and what's on their roofs.

const STEEL := Color("a8b0b8")
const DARK := Color("26262c")
const WOOD := Color("8a6240")
const CREAM := Color("f0ece0")


static func ring(m: Kit.Mesher, at: Vector3, r: float, fat: float, c: Color, ice: Color, sprinkles := 0) -> void:
	var n := 14
	for i in n: # standing up, facing out
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		m.bar(at + Vector3(cos(a), sin(a), 0) * r, at + Vector3(cos(b), sin(b), 0) * r, fat, c, 0, 0.0, 8)
		if ice != c: m.bar(at + Vector3(cos(a) * r, sin(a) * r, fat * 0.32), at + Vector3(cos(b) * r, sin(b) * r, fat * 0.32), fat * 0.82, ice, 0, 0.12, 8)
	for i in sprinkles:
		var a := i * 2.39
		var w := r + sin(i * 1.7) * fat * 0.45
		m.at(at + Vector3(cos(a) * w, sin(a) * w, fat * 1.1), Vector3(0, 0, i * 53)).box(Vector3.ZERO, Vector3(fat * 0.45, fat * 0.13, fat * 0.1), Color(["ffe050", "6ad0f0", "ffffff", "8ae070"][i % 4])).at()


static func donut(m: Kit.Mesher, at: Vector3, i: int) -> void:
	var q: Array = ShDonuts.KINDS[i % 11]
	m.cyl(at, 0.085, 0.085, 0.045, Color(q[2]), 0, 0, 7).cyl(at + Vector3(0, 0.045, 0), 0.075, 0.06, 0.015, Color(q[3]), 0, 0, 7)
	var y := at + Vector3(0, 0.063, 0)
	m.quad(y + Vector3(-0.026, 0, 0), y + Vector3(0, 0, 0.026), y + Vector3(0.026, 0, 0), y + Vector3(0, 0, -0.026), DARK)


## A flat bit of color facing out, for what nobody can see the sides of: 2 triangles, and a box is 12.
static func card(m: Kit.Mesher, p: Vector3, w: float, h: float, col: Color, glow := 0.0) -> void:
	var x := Vector3(w / 2, 0, 0)
	var y := Vector3(0, h / 2, 0)
	m.quad(p - x - y, p + x - y, p + x + y, p - x + y, col, 0, glow)


## The same, but from one place to another: a stem, or the hand of a clock.
static func line(m: Kit.Mesher, a: Vector3, b: Vector3, r: float, col: Color) -> void:
	var x := (b - a).cross(Vector3.BACK).normalized() * r
	m.quad(a - x, a + x, b + x, b - x, col)


static func flower(m: Kit.Mesher, at: Vector3, i: int, tall := 0.4) -> void:
	var q: Array = ShFlowers.KINDS[i % 10]
	var top := at + Vector3(sin(i * 2.1) * 0.06, tall, cos(i * 1.7) * 0.06)
	line(m, at, top, 0.012, Color("4a7a3a"))
	if q[0] in ["fern", "ivy"]: m.ball(top - Vector3(0, 0.08, 0), Vector3(0.07, 0.13, 0.07), Color(q[3]), 0, 0.0, 4, 6)
	else: m.ball(top, Vector3(0.06, 0.045, 0.06), Color(q[3]), 0, 0.0, 3, 5)
	if not q[0] in ["fern", "ivy"]: m.quad(top + Vector3(-0.026, 0.026, 0.05), top + Vector3(0.026, 0.026, 0.05), top + Vector3(0.026, 0.062, 0.01), top + Vector3(-0.026, 0.062, 0.01), Color(q[4]))


static func trap(m: Kit.Mesher, at: Vector3, k: float) -> void:
	var g := Color("5a9a4a")
	m.cyl(at, 0.13 * k, 0.17 * k, 0.24 * k, Color("b8623a"), 0, 0, 10).cyl(at + Vector3(0, 0.24, 0) * k, 0.155 * k, 0.155 * k, 0.01, Color("4a3428"), 0, 0, 10)
	for q: Array in [[-0.16, 0.6, 0.02, 0.8], [0.18, 0.5, 0.08, 0.7], [0.02, 0.86, -0.02, 1.15]]:
		var top := at + Vector3(q[0], q[1], q[2]) * k
		m.bar(at + Vector3(0, 0.22, 0) * k, top, 0.02 * k, g, 0, 0.0, 5)
		var s: float = q[3] * k
		m.ball(top + Vector3(0, 0.03, 0.05) * s, Vector3(0.12, 0.035, 0.1) * s, g, 0, 0.0, 4, 8).at(top + Vector3(0, 0.1, 0.0) * s, Vector3(-32, 0, 0)).ball(Vector3.ZERO, Vector3(0.12, 0.035, 0.1) * s, g.lightened(0.08), 0, 0.0, 4, 8).at()
		m.ball(top + Vector3(0, 0.055, 0.05) * s, Vector3(0.09, 0.02, 0.075) * s, Color("d84a5a"), 0, 0.1, 4, 8)
		for i in 5: m.cyl(top + Vector3(-0.09 + i * 0.045, 0.05, 0.135 - absf(i - 2) * 0.016) * s, 0.008 * s, 0.0, 0.05 * s, CREAM, 0, 0, 4)


static func tools(m: Kit.Mesher, z: float, real: bool) -> void:
	var c := STEEL if real else CREAM
	var h := Color("c84a3a") if real else CREAM
	var v := func(x: float, y: float) -> Vector3: return Vector3(x, y, z)
	m.box(v.call(-0.75, 1.5), Vector3(0.05, 0.42, 0.03), h).box(v.call(-0.75, 1.74), Vector3(0.24, 0.09, 0.05), c) # a hammer
	m.box(v.call(-0.35, 1.55), Vector3(0.06, 0.5, 0.025), c).box(v.call(-0.35, 1.82), Vector3(0.15, 0.1, 0.03), c).box(v.call(-0.35, 1.86), Vector3(0.06, 0.05, 0.034), Color("8a6a48")) # a wrench
	m.at(v.call(0.2, 1.72), Vector3(0, 0, -8)).box(Vector3.ZERO, Vector3(0.62, 0.13, 0.015), c).box(Vector3(-0.38, 0, 0), Vector3(0.16, 0.2, 0.035), h).at() # a saw
	for i in 4: m.box(v.call(0.62 + i * 0.09, 1.72), Vector3(0.035, 0.12, 0.03), h).box(v.call(0.62 + i * 0.09, 1.58), Vector3(0.012, 0.18 - i * 0.025, 0.012), c)
	m.cyl(v.call(0.0, 1.2), 0.0, 0.0, 0.01, c).box(v.call(0.05, 1.25), Vector3(0.7, 0.07, 0.03), Color("e8c040") if real else CREAM).box(v.call(0.62, 1.22), Vector3(0.05, 0.3, 0.03), h).box(v.call(0.62, 1.4), Vector3(0.18, 0.05, 0.03), c)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		"sh_hours": # turned round when they shut
			m.size = v.call(0, 0, 0)
			var on := int(o.get("open", 1)) == 1
			m.box(v.call(0, 1.5, 0.02), v.call(0.84, 0.42, 0.03), Color("2a8a5a") if on else Color("a83a34")).say(v.call(0, 1.5, 0.04), Vector3.ZERO, "OPEN" if on else "SHUT", 0.27, Color.WHITE, "bold")
		# ---------------------------------------------------------------- up on the roofs
		"sh_hw_top": # a hammer the size of a car
			m.size = v.call(0, 0, 0)
			m.at(v.call(0, 0.75, 0), v.call(0, 0, 78)).bar(v.call(0, -1.5, 0), v.call(0, 1.1, 0), 0.11, Color("c88a48"), 1, 0.0, 10).box(v.call(0, 1.25, 0), v.call(0.9, 0.42, 0.4), STEEL).cyl(v.call(0, 1.05, 0), 0.16, 0.16, 0.42, STEEL.darkened(0.2)).at()
			for x: float in [-0.9, 0.9]: m.box(v.call(x, 0.3, 0), v.call(0.12, 0.6, 0.3), Color("4a4448"))
		"sh_do_top":
			m.size = v.call(0, 0, 0)
			ring(m, v.call(0, 1.2, 0), 0.82, 0.34, Color("d8a060"), Color("f08ab0"), 34)
			m.box(v.call(0, 0.1, 0), v.call(1.4, 0.2, 0.7), Color("6a3a4a")).light(v.call(0, 1.3, 1.2), Color("ffc0d0"), 1.0, 5.0)
		"sh_vi_top": # a tape, with the time on it
			m.size = v.call(0, 0, 0)
			m.box(v.call(0, 0.85, 0), v.call(2.8, 1.6, 0.4), DARK).box(v.call(0, 0.95, 0.21), v.call(2.3, 0.9, 0.02), CREAM).box(v.call(0, 0.8, 0.225), v.call(1.7, 0.5, 0.02), Color("3a3440"))
			for x: float in [-0.5, 0.5]: m.at(v.call(x, 0.8, 0.23), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.2, 0.2, 0.03, Color("e8e4f0"), 0, 0.0, 14).cyl(v.call(0, 0.03, 0), 0.08, 0.08, 0.01, DARK, 0, 0.0, 6).at()
			m.say(v.call(0, 1.22, 0.24), Vector3.ZERO, "BE KIND", 0.26, Color("3a4a8a"), "title").light(v.call(0, 1.0, 1.2), Color("ffd890"), 0.8, 4.5)
		"sh_fl_top": # half of each
			m.size = v.call(0, 0, 0)
			m.bar(v.call(-1.5, 0.45, 0), v.call(0.2, 0.45, 0), 0.32, STEEL, 0, 0.0, 12).bar(v.call(-2.1, 0.45, 0), v.call(-1.5, 0.45, 0), 0.1, STEEL.darkened(0.2)).bar(v.call(0.2, 0.45, 0), v.call(0.75, 0.62, 0), 0.1, STEEL.darkened(0.2))
			m.bar(v.call(0.75, 0.62, 0), v.call(1.2, 1.2, 0), 0.06, Color("4a7a3a"))
			for i in 8: m.ball(v.call(1.2 + cos(i * TAU / 8) * 0.42, 1.35 + sin(i * TAU / 8) * 0.42, 0.05), v.call(0.22, 0.22, 0.08), Color("e84a7a"), 0, 0.1, 5, 8)
			m.ball(v.call(1.2, 1.35, 0.14), v.call(0.24, 0.24, 0.1), Color("f0c840"), 0, 0.15, 5, 10)
		# ---------------------------------------------------------------- the hardware store
		"sh_drawers":
			m.size = v.call(4.2, 2.3, 0.5)
			m.box(v.call(0, 1.15, -0.03), v.call(4.2, 2.3, 0.4), WOOD.darkened(0.25), 1)
			for y in 8: for x in 14:
				var c := WOOD.lightened(0.06 * ((x * 7 + y * 5) % 4))
				var out := 0.09 if (x * 5 + y * 3) % 23 == 0 else 0.0 # a few aren't quite shut
				if out: m.box(v.call(-1.9 + x * 0.292, 0.2 + y * 0.27, 0.18 + out), v.call(0.265, 0.24, 0.05), c)
				else: card(m, v.call(-1.9 + x * 0.292, 0.2 + y * 0.27, 0.205), 0.265, 0.24, c)
				card(m, v.call(-1.9 + x * 0.292, 0.2 + y * 0.27, 0.225 + out), 0.05, 0.03, Color("d8b050"))
			m.light(v.call(0, 1.9, 0.7), Color("ffe8c0"), 0.6, 3.0)
		"sh_pegs":
			m.size = v.call(2.2, 2.0, 0.25)
			m.box(v.call(0, 1.4, -0.06), v.call(2.2, 1.3, 0.05), Color("c8a870"), 13).box(v.call(0, 0.35, 0), v.call(2.2, 0.7, 0.22), Color("2a4a6a"))
			tools(m, 0.0, true)
		"sh_paint":
			m.size = v.call(2.4, 1.3, 0.6)
			m.box(v.call(0, 0.3, 0), v.call(2.4, 0.06, 0.55), WOOD, 1).box(v.call(0, 0.8, -0.05), v.call(2.4, 0.06, 0.45), WOOD, 1)
			for x: float in [-1.17, 1.17]: m.box(v.call(x, 0.45, 0), v.call(0.06, 0.9, 0.5), WOOD.darkened(0.2), 1)
			for i in 14: m.cyl(v.call(-0.98 + (i % 7) * 0.3, 0.33 if i < 7 else 0.83, 0.0), 0.12, 0.12, 0.24, STEEL, 0, 0.0, 9).cyl(v.call(-0.98 + (i % 7) * 0.3, 0.4 if i < 7 else 0.9, 0.0), 0.124, 0.124, 0.1, Color.from_hsv(fposmod(i * 0.137, 1.0), 0.6, 0.85), 0, 0.0, 9)
			m.cyl(v.call(1.0, 0.83, 0.02), 0.13, 0.15, 0.3, Color("e8c040"), 0, 0.0, 10)
			for i in 9: m.at(v.call(1.0 + cos(i * 0.7) * 0.08, 1.12, 0.02 + sin(i * 0.7) * 0.08), v.call(i % 3 * 6 - 6, i * 40, i % 4 * 5 - 7)).box(Vector3.ZERO, v.call(0.035, 0.5, 0.01), Color("e8d0a0"), 1).at()
		"sh_keys":
			m.size = v.call(0, 0, 0)
			m.box(v.call(0, 1.6, 0.03), v.call(2.6, 0.9, 0.05), Color("a83a34"))
			for i in 24: m.box(v.call(-1.15 + (i % 12) * 0.21, 1.74 - (i / 12) * 0.36, 0.07), v.call(0.05, 0.18, 0.015), Color("e0b848") if i % 3 else STEEL).ball(v.call(-1.15 + (i % 12) * 0.21, 1.85 - (i / 12) * 0.36, 0.07), v.call(0.05, 0.05, 0.012), Color("e0b848") if i % 3 else STEEL, 0, 0.0, 4, 6)
		"sh_bins":
			m.size = v.call(1.9, 0.9, 1.0)
			for i in 6:
				var at: Vector3 = v.call(-0.62 + (i % 3) * 0.62, 0.0, -0.24 + (i / 3) * 0.48)
				m.box(at + v.call(0, 0.4, 0), v.call(0.58, 0.8, 0.44), WOOD, 1).box(at + v.call(0, 0.79, 0), v.call(0.48, 0.05, 0.34), STEEL.darkened(0.12 * (i % 4)), 12)
			m.box(v.call(0, 0.62, 0.47), v.call(1.2, 0.2, 0.02), CREAM).say(v.call(0, 0.62, 0.485), Vector3.ZERO, "NAILS BY THE POUND", 0.11, DARK, "bold")
		"sh_rakes":
			m.size = v.call(1.5, 1.7, 0.4)
			m.box(v.call(0, 0.25, 0), v.call(1.5, 0.5, 0.36), Color("3a6a4a"))
			for i in 6:
				var x := -0.6 + i * 0.24
				m.bar(v.call(x, 0.3, 0), v.call(x, 1.5, -0.04), 0.018, Color("d8b078"), 1, 0.0, 5)
				if i % 2: m.box(v.call(x, 1.6, -0.04), v.call(0.2, 0.26, 0.03), STEEL)
				else:
					m.box(v.call(x, 1.5, -0.04), v.call(0.26, 0.035, 0.03), Color("c84a3a"))
					for k in 5: m.box(v.call(x - 0.11 + k * 0.055, 1.58, -0.02), v.call(0.012, 0.14, 0.012), Color("c84a3a"))
		# ---------------------------------------------------------------- the donuts
		"sh_case":
			m.size = v.call(2.6, 1.3, 0.75)
			m.box(v.call(0, 0.35, 0), v.call(2.6, 0.7, 0.7), Color("e88aa0"), 9).box(v.call(0, 1.27, 0), v.call(2.6, 0.05, 0.7), CREAM).box(v.call(0, 0.98, -0.31), v.call(2.6, 0.55, 0.03), CREAM)
			for x: float in [-1.28, 1.28]: m.box(v.call(x, 0.98, 0), v.call(0.04, 0.55, 0.68), STEEL)
			for y in 2:
				m.box(v.call(0, 0.71 + y * 0.28, 0.02), v.call(2.5, 0.02, 0.6), Color("d8e8f0"))
				for i in 22: donut(m, v.call(-1.1 + (i % 11) * 0.22, 0.72 + y * 0.28, -0.12 + (i / 11) * 0.24), (i % 11) / 2 + y * 6)
			m.light(v.call(0, 1.15, 0.6), Color("fff0d8"), 0.9, 2.6)
		"sh_boxes":
			m.size = v.call(1.6, 1.4, 0.6)
			for i in 18: m.at(v.call(-0.52 + (i % 3) * 0.52, 0.08 + (i / 3) * 0.13, 0), v.call(0, (i * 7) % 9 - 4, 0)).box(Vector3.ZERO, v.call(0.46, 0.12, 0.46), Color("f0b8c4") if i % 4 else CREAM).at()
		"sh_order":
			m.size = v.call(1.1, 1.0, 0.7)
			m.box(v.call(0, 0.45, 0), v.call(1.1, 0.9, 0.66), CREAM, 9).box(v.call(0, 0.92, 0), v.call(1.14, 0.05, 0.7), Color("8a3a5a"))
			m.box(v.call(-0.1, 0.98, 0.04), v.call(0.62, 0.08, 0.44), Color("f0b8c4")).at(v.call(-0.1, 1.2, -0.2), v.call(-16, 0, 0)).box(Vector3.ZERO, v.call(0.62, 0.42, 0.02), Color("f0b8c4")).at()
			for i in 6: donut(m, v.call(-0.3 + (i % 3) * 0.2, 1.02, -0.05 + (i / 3) * 0.2), i)
			m.cyl(v.call(0.42, 0.94, 0.1), 0.06, 0.07, 0.05, STEEL)
		"sh_ring", "lr_ring":
			var wall := kind == "sh_ring"
			m.size = v.call(0, 0, 0) if wall else v.call(1.5, 1.6, 0.5)
			ring(m, v.call(0, 1.75 if wall else 0.85, 0.16 if wall else 0.0), 0.5, 0.21, Color("d8a060"), Color("f08ab0"), 26)
			if not wall: m.box(v.call(0, 0.08, 0), v.call(0.9, 0.16, 0.45), WOOD, 1)
		# ---------------------------------------------------------------- the tapes
		"sh_tapes":
			var low := o.has("low")
			var rows := 2 if low else 5
			m.size = v.call(4.4, rows * 0.42 + 0.2, 0.5)
			m.box(v.call(0, rows * 0.21 + 0.08, -0.17), v.call(4.4, rows * 0.42 + 0.16, 0.05), Color("2a2a3a"))
			for y in rows:
				m.box(v.call(0, 0.1 + y * 0.42, 0), v.call(4.4, 0.03, 0.38), Color("e8a020"))
				for x in 20:
					var i := (x * 5 + y * 7) % 12
					if (x * 3 + y * 5) % 17 == 0: continue
					m.box(v.call(-2.07 + x * 0.218, 0.27 + y * 0.42, 0.06), v.call(0.18, 0.3, 0.06), Color(ShVideo.FILMS[i][1]))
					card(m, v.call(-2.07 + x * 0.218, 0.31 + y * 0.42, 0.092), 0.13, 0.08, CREAM)
			if low: m.box(v.call(0, 0.98, 0), v.call(4.44, 0.05, 0.44), Color("e8a020"))
			else: m.light(v.call(0, 1.7, 0.7), Color("e0d8ff"), 0.7, 3.2)
		"sh_slot", "lr_slot":
			m.size = v.call(0.8, 1.2, 0.6)
			m.soft(v.call(0, 0.55, 0), v.call(0.8, 1.1, 0.6), 0.06, Color("3a4a8a")).box(v.call(0, 0.86, 0.3), v.call(0.56, 0.12, 0.02), DARK).box(v.call(0, 0.76, 0.33), v.call(0.6, 0.03, 0.09), STEEL)
			m.box(v.call(0, 0.45, 0.302), v.call(0.62, 0.36, 0.01), Color("e8a020")).say(v.call(0, 0.45, 0.315), Vector3.ZERO, "RETURNS.\nWE KNOW", 0.12, DARK, "bold")
		# ---------------------------------------------------------------- the flowers, and so on
		"sh_vases":
			m.size = v.call(4.0, 1.4, 0.9)
			for r in 2:
				m.box(v.call(0, 0.15 + r * 0.17, 0.24 - r * 0.42), v.call(4.0, 0.3 + r * 0.34, 0.42), WOOD, 1)
				for i in 8:
					var at: Vector3 = v.call(-1.75 + i * 0.5, 0.3 + r * 0.36, 0.24 - r * 0.42)
					m.cyl(at, 0.12, 0.16, 0.28, STEEL, 0, 0.0, 6)
					for k in 5 - r: flower(m, at + v.call(cos(k * 1.26) * 0.1, 0.2, sin(k * 1.26) * 0.1), i + r * 3, 0.34 + (k % 3) * 0.05)
			m.light(v.call(0, 1.7, 0.8), Color("f8ffe8"), 0.8, 3.2)
		"sh_bunch":
			m.size = v.call(1.7, 1.2, 0.8)
			m.box(v.call(0, 0.72, 0), v.call(1.7, 0.06, 0.8), WOOD, 1)
			for x: float in [-0.75, 0.75]: for z: float in [-0.32, 0.32]: m.box(v.call(x, 0.35, z), v.call(0.07, 0.7, 0.07), WOOD.darkened(0.2), 1)
			for i in 4:
				var at: Vector3 = v.call(-0.6 + i * 0.4, 0.75, 0.05 * (i % 2))
				m.cyl(at, 0.04, 0.15, 0.26, CREAM if i % 2 else Color("f0b8c4"), 0, 0.0, 8)
				for k in 5: flower(m, at + v.call(cos(k * 1.26) * 0.07, 0.16, sin(k * 1.26) * 0.07), i * 3 + k, 0.22)
		"sh_trap", "lr_trap":
			m.size = v.call(0.6, 1.4, 0.6)
			m.cyl(Vector3.ZERO, 0.24, 0.24, 0.45, WOOD, 1, 0.0, 10)
			trap(m, v.call(0, 0.45, 0), 1.0)
			m.box(v.call(0, 0.24, 0.24), v.call(0.34, 0.12, 0.02), CREAM).say(v.call(0, 0.24, 0.255), Vector3.ZERO, "CAROL", 0.1, DARK, "hand")
		"sh_mufflers":
			m.size = v.call(2.2, 1.9, 0.5)
			m.box(v.call(0, 1.0, -0.2), v.call(2.2, 1.9, 0.05), Color("4a5a6a"), 13)
			for i in 4:
				var y := 0.35 + i * 0.44
				m.bar(v.call(-0.9, y, 0), v.call(0.9, y, 0), 0.035, STEEL.darkened(0.25)).bar(v.call(-0.45, y, 0), v.call(0.4, y, 0), 0.13, STEEL.lightened(0.05 * i), 0, 0.0, 10)
			m.box(v.call(-0.02, 1.23, 0), v.call(0.07, 0.28, 0.28), Color("e84a7a")).ball(v.call(-0.08, 1.4, 0.02), v.call(0.09, 0.05, 0.05), Color("e84a7a")).ball(v.call(0.05, 1.4, 0.02), v.call(0.09, 0.05, 0.05), Color("e84a7a"))
		"sh_ferns":
			m.size = v.call(1.6, 0.9, 0.5)
			for i in 3:
				var at: Vector3 = v.call(-0.5 + i * 0.5, 0, 0)
				m.cyl(at, 0.14, 0.19, 0.32, Color("b8623a"), 0, 0.0, 10)
				for k in 9: m.bar(at + v.call(0, 0.3, 0), at + v.call(cos(k * 0.7) * 0.28 + (0.08 if i == 1 else 0.0), 0.66 + (k % 3) * 0.08, sin(k * 0.7) * 0.2), 0.025, Color("4a8a4a").lightened(0.05 * (k % 3)), 0, 0.0, 4, 0.004)
		"lr_pegs": # only the outlines
			m.size = v.call(2.2, 0, 0.12)
			m.box(v.call(0, 1.4, 0.03), v.call(2.2, 1.3, 0.05), Color("c8a870"), 13)
			tools(m, 0.052, false)
		_: return false
	return true

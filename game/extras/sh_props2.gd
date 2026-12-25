class_name ShProps2
extends RefCounted
## What's in the second lot of stores: secondhand things, clocks, animals and instruments. sh_props.gd has the first lot.

const STEEL := ShProps.STEEL
const DARK := ShProps.DARK
const WOOD := ShProps.WOOD
const CREAM := ShProps.CREAM


static func coat(m: Kit.Mesher, at: Vector3, c: Color, tall := 0.8) -> void:
	m.box(at - Vector3(0, tall * 0.5, 0), Vector3(0.1, tall, 0.42), c).box(at - Vector3(0, tall * 0.3, 0.25), Vector3(0.08, tall * 0.55, 0.12), c.darkened(0.12)).box(at - Vector3(0, tall * 0.3, -0.25), Vector3(0.08, tall * 0.55, 0.12), c.darkened(0.12)).bar(at, at + Vector3(0, 0.1, 0), 0.012, STEEL)


## A clock face, looking out of a wall. hour is whatever it thinks.
static func face(m: Kit.Mesher, at: Vector3, r: float, c: Color, hour: float) -> void:
	var n := 8 if r < 0.23 else 12 if r < 0.3 else 16
	m.at(at, Vector3(90, 0, 0)).cyl(Vector3.ZERO, r, r, 0.05, c, 0, 0.0, n).cyl(Vector3(0, 0.05, 0), r * 0.84, r * 0.84, 0.01, CREAM, 0, 0.12, n).at()
	for q: Array in [[hour / 12.0 * TAU, 0.45, 0.07], [fposmod(hour, 1.0) * TAU, 0.7, 0.045]]:
		var d := Vector3(sin(q[0]), cos(q[0]), 0)
		ShProps.line(m, at + Vector3(0, 0, 0.075), at + d * r * float(q[1]) + Vector3(0, 0, 0.075), r * float(q[2]), DARK)


static func fish(m: Kit.Mesher, at: Vector3, c: Color, way := 1.0) -> void:
	m.ball(at, Vector3(0.09, 0.055, 0.03), c, 0, 0.15, 5, 8).box(at - Vector3(0.11 * way, 0, 0), Vector3(0.05, 0.08, 0.015), c.darkened(0.15), 0, 0.1)


static func guitar(m: Kit.Mesher, at: Vector3, c: Color) -> void:
	m.ball(at, Vector3(0.17, 0.19, 0.05), c, 0, 0.05, 4, 9).ball(at + Vector3(0, 0.22, 0), Vector3(0.13, 0.14, 0.05), c, 0, 0.05, 4, 9).ball(at + Vector3(0, 0.07, 0.045), Vector3(0.05, 0.05, 0.01), DARK, 0, 0.0, 2, 8)
	m.box(at + Vector3(0, 0.55, 0.03), Vector3(0.055, 0.6, 0.035), WOOD.darkened(0.3)).box(at + Vector3(0, 0.9, 0.03), Vector3(0.09, 0.15, 0.035), WOOD.darkened(0.45))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		# ---------------------------------------------------------------- up on the roofs
		"sh_th_top": # a pair of pants, on a line, for a giant
			m.size = v.call(0, 0, 0)
			for x: float in [-1.7, 1.7]: m.bar(v.call(x, 0, 0), v.call(x, 1.9, 0), 0.06, WOOD, 1)
			m.bar(v.call(-1.7, 1.8, 0), v.call(1.7, 1.8, 0), 0.02, CREAM)
			m.box(v.call(-0.7, 1.6, 0), v.call(0.9, 0.36, 0.16), Color("4a6aa0")).box(v.call(-0.95, 0.95, 0), v.call(0.38, 1.1, 0.16), Color("4a6aa0")).box(v.call(-0.45, 0.95, 0), v.call(0.38, 1.1, 0.16), Color("4a6aa0").darkened(0.08))
			m.box(v.call(0.75, 1.3, 0), v.call(0.7, 0.95, 0.16), Color("d85a7a"), 16).box(v.call(0.25, 1.5, 0), v.call(0.34, 0.36, 0.14), Color("d85a7a").darkened(0.1)).box(v.call(1.25, 1.5, 0), v.call(0.34, 0.36, 0.14), Color("d85a7a").darkened(0.1))
			m.light(v.call(0, 1.2, 1.2), Color("ffe0c0"), 0.8, 4.5)
		"sh_ck_top":
			m.size = v.call(0, 0, 0)
			m.box(v.call(0, 0.12, 0), v.call(1.0, 0.24, 0.4), WOOD.darkened(0.2))
			face(m, v.call(0, 1.15, 0.0), 0.95, Color("2a5a4a"), 10.08)
			for x: float in [-0.5, 0.5]: m.ball(v.call(x, 2.05, 0.02), v.call(0.3, 0.24, 0.2), Color("d8b050"))
			m.light(v.call(0, 1.2, 1.3), Color("f0ffd8"), 0.9, 4.5)
		"sh_pt_top": # a bowl, with somebody in it
			m.size = v.call(0, 0, 0)
			m.ball(v.call(0, 0.85, 0), v.call(1.05, 0.85, 0.7), Color("6ac0d8"), 0, 0.12, 9, 18).cyl(v.call(0, 1.5, 0), 0.7, 0.78, 0.1, Color("d8f0f4"), 0, 0.1, 18)
			m.ball(v.call(0.1, 0.85, 0.62), v.call(0.42, 0.27, 0.16), Color("f08a3a"), 0, 0.2).box(v.call(-0.42, 0.88, 0.6), v.call(0.2, 0.36, 0.06), Color("d8742a"), 0, 0.15).ball(v.call(0.32, 0.92, 0.74), v.call(0.07, 0.07, 0.05), Color.WHITE, 0, 0.3).ball(v.call(0.34, 0.92, 0.78), v.call(0.035, 0.035, 0.02), DARK)
			m.light(v.call(0, 1.1, 1.4), Color("d0f8ff"), 0.9, 4.5)
		"sh_mu_top": # two notes, joined up
			m.size = v.call(0, 0, 0)
			for x: float in [-0.6, 0.6]: m.at(v.call(x - 0.22, 0.3, 0), v.call(0, 0, 20)).ball(Vector3.ZERO, v.call(0.36, 0.26, 0.2), Color("f0c050"), 0, 0.15).at().bar(v.call(x + 0.08, 0.35, 0), v.call(x + 0.08, 1.8, 0), 0.06, Color("f0c050"), 0, 0.1)
			m.box(v.call(0.08, 1.72, 0), v.call(1.32, 0.26, 0.14), Color("f0c050"), 0, 0.15).light(v.call(0, 1.1, 1.2), Color("ffe0a0"), 0.9, 4.5)
		# ---------------------------------------------------------------- what the town gave away
		"sh_rail":
			m.size = v.call(3.6, 1.8, 0.7)
			for x: float in [-1.7, 1.7]: m.bar(v.call(x, 0, 0), v.call(x, 1.65, 0), 0.03, STEEL).box(v.call(x, 0.04, 0), v.call(0.06, 0.06, 0.6), STEEL)
			m.bar(v.call(-1.7, 1.6, 0), v.call(1.7, 1.6, 0), 0.025, STEEL)
			for i in 15:
				if i == 13: continue
				coat(m, v.call(-1.5 + i * 0.2, 1.5, 0), Color("6a4a30") if i == 14 else Color.from_hsv(fposmod(i * 0.31, 1.0), 0.45, 0.7), 1.05 if i == 14 else 0.6 + (i * 7 % 4) * 0.12)
			m.light(v.call(0, 1.9, 0.8), Color("ffe8c8"), 0.6, 3.0)
		"sh_uncles":
			m.size = v.call(0, 0, 0)
			for i in 12:
				var at: Vector3 = v.call(-1.4 + (i % 6) * 0.56, 1.95 - (i / 6) * 0.55 + (i * 5 % 3) * 0.04, 0.02)
				m.box(at, v.call(0.4, 0.44, 0.03), WOOD.lightened(0.1 * (i % 3))).box(at + v.call(0, 0, 0.018), v.call(0.32, 0.36, 0.004), Color("c8d8d0")).ball(at + v.call(0, 0.03, 0.02), v.call(0.06, 0.075, 0.01), Color(["e0b090", "8a5a44", "c89070"][i % 3]), 0, 0.0, 4, 6).box(at + v.call(0, -0.1, 0.02), v.call(0.16, 0.14, 0.01), Color.from_hsv(i * 0.17, 0.4, 0.6)).box(at + v.call(0, -0.08, 0.028), v.call(0.22, 0.05, 0.004), STEEL)
		"sh_mugs":
			m.size = v.call(2.6, 1.7, 0.4)
			for y in 4: m.box(v.call(0, 0.25 + y * 0.45, 0), v.call(2.6, 0.04, 0.36), WOOD, 1)
			for x: float in [-1.28, 1.28]: m.box(v.call(x, 0.85, 0), v.call(0.05, 1.7, 0.38), WOOD.darkened(0.15), 1)
			for i in 40:
				if i * 7 % 11 == 0: continue
				var at: Vector3 = v.call(-1.12 + (i % 10) * 0.25, 0.27 + (i / 10) * 0.45, 0.04)
				var c := Color.from_hsv(fposmod(i * 0.23, 1.0), 0.5 if i % 3 else 0.05, 0.85)
				m.cyl(at, 0.07, 0.075, 0.16, c, 0, 0.0, 6).box(at + v.call(0.09, 0.08, 0), v.call(0.03, 0.09, 0.02), c)
		"sh_recline", "lr_recline":
			m.size = v.call(1.0, 1.2, 1.1)
			var c := Color("7a4a34")
			m.soft(v.call(0, 0.32, 0), v.call(0.72, 0.34, 0.8), 0.08, c, 14).at(v.call(0, 0.82, -0.38), v.call(-16, 0, 0)).soft(Vector3.ZERO, v.call(0.74, 0.86, 0.24), 0.1, c.lightened(0.04), 14).at()
			for x: float in [-0.44, 0.44]: m.soft(v.call(x, 0.4, 0.02), v.call(0.18, 0.62, 0.86), 0.07, c.darkened(0.08), 14)
			m.at(v.call(0, 0.34, 0.62), v.call(-24, 0, 0)).soft(Vector3.ZERO, v.call(0.62, 0.1, 0.44), 0.04, c.lightened(0.06), 14).at().bar(v.call(0.56, 0.3, 0.1), v.call(0.58, 0.52, 0.2), 0.02, STEEL).ball(v.call(0.58, 0.54, 0.21), v.call(0.035, 0.035, 0.035), DARK)
		"sh_bags":
			m.size = v.call(2.0, 1.0, 0.9)
			for q: Array in [[-0.66, 0.36, 0.0, "3a3a44"], [0.0, 0.42, 0.05, "e8e0d0"], [0.62, 0.34, -0.02, "3a3a44"], [0.3, 0.3, 0.3, "4a6a9a"]]:
				m.ball(v.call(q[0], q[1], q[2]), v.call(0.36, q[1], 0.32), Color(q[3]), 14, 0.0, 6, 10)
				m.cyl(v.call(q[0], q[1] * 1.9, q[2]), 0.05, 0.1, 0.14, Color(q[3]), 14, 0.0, 7)
			m.at(v.call(0.02, 0.98, 0.05), v.call(0, 0, 24)).box(Vector3.ZERO, v.call(0.12, 0.3, 0.1), Color("d85a7a"), 16).at()
		# ---------------------------------------------------------------- all the wrong times
		"sh_wall":
			m.size = v.call(0, 0, 0)
			for i in 23:
				var r := 0.13 + (i * 7 % 5) * 0.028
				face(m, v.call(-2.1 + (i % 8) * 0.59 + (0.24 if i / 8 == 1 else 0.0), 2.15 - (i / 8) * 0.56 + (i * 5 % 3) * 0.05, 0.03), r, Color(["8a5a3a", "b8482f", "2a5a4a", "d8b050", "4a5a8a"][i % 5]), 1.0 + i * 2.37)
			m.light(v.call(0, 1.6, 0.9), Color("fff0d0"), 0.7, 3.0)
		"sh_tall", "lr_granddad":
			m.size = v.call(0.7, 2.2, 0.5)
			m.box(v.call(0, 0.25, 0), v.call(0.66, 0.5, 0.44), WOOD.darkened(0.3), 1).box(v.call(0, 1.05, 0), v.call(0.46, 1.15, 0.34), WOOD.darkened(0.2), 1).box(v.call(0, 1.85, 0), v.call(0.64, 0.56, 0.44), WOOD.darkened(0.3), 1).box(v.call(0, 2.16, 0), v.call(0.74, 0.08, 0.5), WOOD.darkened(0.4), 1)
			m.box(v.call(0, 1.05, 0.172), v.call(0.28, 0.9, 0.01), Color("2a2a34")).bar(v.call(0.03, 1.45, 0.185), v.call(0.06, 0.82, 0.185), 0.012, Color("d8b050")).ball(v.call(0.06, 0.78, 0.19), v.call(0.08, 0.08, 0.015), Color("d8b050"), 0, 0.15)
			face(m, v.call(0, 1.86, 0.2), 0.21, Color("d8b050"), 1.0)
		"sh_card":
			m.size = v.call(0, 0, 0)
			m.box(v.call(0, 1.7, 0.03), v.call(1.5, 0.62, 0.03), CREAM).say(v.call(0, 1.7, 0.05), Vector3.ZERO, "BACK IN\n5 MINUTES", 0.2, Color("8a2a2a"), "bold").bar(v.call(-0.4, 2.0, 0.02), v.call(0, 2.2, 0.02), 0.008, DARK).bar(v.call(0.4, 2.0, 0.02), v.call(0, 2.2, 0.02), 0.008, DARK)
		"sh_bench":
			m.size = v.call(2.0, 1.1, 0.9)
			m.box(v.call(0, 0.78, 0), v.call(2.0, 0.08, 0.85), WOOD, 1)
			for x: float in [-0.9, 0.9]: m.box(v.call(x, 0.37, 0), v.call(0.1, 0.74, 0.7), WOOD.darkened(0.2), 1)
			m.box(v.call(-0.55, 0.835, 0.08), v.call(0.6, 0.02, 0.5), Color("2a5a4a"))
			for i in 9: m.cyl(v.call(-0.75 + (i % 3) * 0.2, 0.845, -0.08 + (i / 3) * 0.16), 0.04 + (i % 4) * 0.012, 0.04 + (i % 4) * 0.012, 0.02, Color("d8b050") if i % 2 else STEEL, 0, 0.05, 8)
			for i in 3: # waiting to be set
				m.box(v.call(0.15 + i * 0.34, 0.98, -0.1), v.call(0.26, 0.32, 0.16), Color(["b8482f", "8a5a3a", "4a5a8a"][i]))
				face(m, v.call(0.15 + i * 0.34, 1.0, -0.03), 0.1, STEEL, 3.0 + i * 2.7)
			m.bar(v.call(-0.9, 0.82, -0.3), v.call(-0.8, 1.35, -0.25), 0.018, DARK).bar(v.call(-0.8, 1.35, -0.25), v.call(-0.55, 1.3, 0.0), 0.018, DARK).cyl(v.call(-0.55, 1.2, 0.0), 0.12, 0.05, 0.12, Color("2a5a4a"), 0, 0.0, 9).light(v.call(-0.55, 1.15, 0.05), Color("ffe0a0"), 1.1, 2.4)
		"sh_cuckoo":
			m.size = v.call(0, 0, 0)
			m.box(v.call(0, 1.6, 0.12), v.call(0.5, 0.5, 0.2), WOOD, 1)
			for x: float in [-1.0, 1.0]: m.at(v.call(x * 0.17, 1.95, 0.13), v.call(0, 0, -x * 38)).box(Vector3.ZERO, v.call(0.48, 0.05, 0.3), WOOD.darkened(0.35), 1).at()
			face(m, v.call(0, 1.52, 0.2), 0.14, WOOD.darkened(0.3), 4.6)
			m.box(v.call(0, 1.8, 0.225), v.call(0.13, 0.13, 0.01), DARK).ball(v.call(0, 1.79, 0.24), v.call(0.04, 0.045, 0.04), Color("e8c040")).box(v.call(0, 1.785, 0.285), v.call(0.02, 0.015, 0.05), Color("e8803a"))
			for x: float in [-0.12, 0.1]: m.bar(v.call(x, 1.35, 0.12), v.call(x, 0.95 + x, 0.12), 0.006, DARK).cyl(v.call(x, 0.82 + x, 0.12), 0.025, 0.04, 0.14, WOOD.darkened(0.4), 0, 0.0, 6)
		# ---------------------------------------------------------------- everybody who's looking
		"sh_tank", "sh_shy", "lr_witness":
			var big := kind == "sh_tank"
			var w := 3.4 if big else 1.2
			m.size = v.call(w, 1.6, 0.7)
			m.box(v.call(0, 0.36, 0), v.call(w, 0.72, 0.66), Color("3a5a5a") if big else WOOD, 0 if big else 1)
			m.box(v.call(0, 1.12, -0.28), v.call(w - 0.06, 0.76, 0.03), Color("2a7a9a"), 0, 0.35).box(v.call(0, 0.78, 0), v.call(w - 0.06, 0.1, 0.56), Color("d8c090"))
			for x: float in [-1.0, 1.0]: m.box(v.call(x * (w / 2 - 0.02), 1.12, 0), v.call(0.04, 0.8, 0.6), STEEL)
			m.box(v.call(0, 1.53, 0), v.call(w, 0.07, 0.64), DARK)
			for i in 5 if big else 2: for k in 3: m.box(v.call(-w / 2 + 0.3 + i * (0.68 if big else 0.6) + (k % 2) * 0.03, 0.9 + k * 0.12, -0.16), v.call(0.04, 0.12, 0.03), Color("4aa06a"), 0, 0.15)
			if big: for i in 8: fish(m, v.call(-1.35 + i * 0.38, 0.98 + (i * 5 % 4) * 0.12, 0.05 + (i % 3) * 0.08), Color("f08a3a"), 1.0 if i % 3 else -1.0)
			else: # his castle, and the end of his tail
				m.box(v.call(0.05, 0.98, 0.04), v.call(0.36, 0.32, 0.2), Color("b0a8b8"), 2).box(v.call(0.05, 0.93, 0.146), v.call(0.1, 0.18, 0.01), DARK)
				for x: float in [-0.14, 0.24]: m.cyl(v.call(x, 0.82, 0.04), 0.075, 0.075, 0.42, Color("a098a8"), 2, 0.0, 8).cyl(v.call(x, 1.24, 0.04), 0.095, 0.0, 0.12, Color("b8482f"), 0, 0.0, 8)
				m.box(v.call(-0.24, 1.02, -0.02), v.call(0.07, 0.09, 0.015), Color("f08a3a"), 0, 0.2)
			m.light(v.call(0, 1.3, 0.6), Color("a0e8ff"), 1.0 if big else 0.7, 3.0 if big else 2.0)
		"sh_cages":
			m.size = v.call(2.6, 1.8, 0.7)
			for i in 6:
				var at: Vector3 = v.call(-0.86 + (i % 3) * 0.86, 0.1 + (i / 3) * 0.86, 0)
				m.box(at + v.call(0, 0.04, 0), v.call(0.82, 0.08, 0.62), Color("e8803a")).box(at + v.call(0, 0.8, 0), v.call(0.82, 0.04, 0.62), STEEL).box(at + v.call(0, 0.4, -0.3), v.call(0.82, 0.76, 0.02), Color("88b0a8")).box(at + v.call(0, 0.11, 0), v.call(0.74, 0.06, 0.5), Color("e0c078"), 12)
				for k in 9: ShProps.line(m, at + v.call(-0.38 + k * 0.095, 0.08, 0.3), at + v.call(-0.38 + k * 0.095, 0.8, 0.3), 0.009, STEEL)
				var c := Color(["c89060", "f0ece0", "6a6a74", "8a5a3a", "e0b870", "3a3438"][i])
				m.ball(at + v.call(-0.12 + (i % 2) * 0.2, 0.24, 0.02), v.call(0.15, 0.11, 0.12), c, 0, 0.0, 5, 9).ball(at + v.call(0.02 + (i % 2) * 0.2, 0.31, 0.08), v.call(0.08, 0.08, 0.08), c.lightened(0.06), 0, 0.0, 5, 8)
				if i % 2 == 0: m.at(at + v.call(0.24, 0.42, -0.12), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.17, 0.17, 0.1, Color("d8d8e0"), 0, 0.0, 10).at()
		"sh_pen":
			m.size = v.call(1.6, 0.6, 1.2)
			for z: float in [-0.56, 0.56]: m.box(v.call(0, 0.25, z), v.call(1.6, 0.5, 0.05), Color("e8a060"), 1)
			for x: float in [-0.77, 0.77]: m.box(v.call(x, 0.25, 0), v.call(0.05, 0.5, 1.12), Color("d89050"), 1)
			m.box(v.call(0, 0.08, 0), v.call(1.5, 0.12, 1.06), Color("e8cc80"), 12).cyl(v.call(0.5, 0.14, 0.25), 0.12, 0.14, 0.07, Color("4a8ac8"), 0, 0.0, 10)
			m.ball(v.call(-0.2, 0.26, 0.0), v.call(0.17, 0.13, 0.13), Color("c89060")).ball(v.call(-0.04, 0.34, 0.06), v.call(0.09, 0.09, 0.08), Color("d8a878"))
			for z: float in [0.02, 0.12]: m.ball(v.call(-0.04, 0.42, z), v.call(0.03, 0.04, 0.02), Color("c89060"))
			m.box(v.call(0, 0.32, 0.59), v.call(0.8, 0.22, 0.01), CREAM).say(v.call(0, 0.32, 0.6), Vector3.ZERO, "NAME ME", 0.16, Color("8a3a1a"), "hand")
		"sh_book":
			m.size = v.call(0, 0, 0)
			m.box(v.call(0, 1.5, 0.03), v.call(1.1, 0.9, 0.04), Color("b8824a"), 13)
			for i in 6: m.box(v.call(-0.36 + (i % 3) * 0.36, 1.7 - (i / 3) * 0.4, 0.055), v.call(0.26, 0.3, 0.01), CREAM).ball(v.call(-0.36 + (i % 3) * 0.36, 1.73 - (i / 3) * 0.4, 0.062), v.call(0.07, 0.07, 0.006), Color(["c89060", "8a8a94", "5a8a4a", "d8a050", "6a4a3a", "e8d8c0"][i]))
		"sh_food":
			m.size = v.call(1.9, 1.1, 0.7)
			for i in 9:
				var at: Vector3 = v.call(-0.6 + (i % 3) * 0.6 + (0.06 if i / 3 == 1 else 0.0), 0.17 + (i / 3) * 0.32, 0)
				m.soft(at, v.call(0.56, 0.3, 0.62), 0.08, Color(["c8483a", "3a7ab8", "5a9a4a"][(i + i / 3) % 3]), 14).box(at + v.call(0, 0, 0.315), v.call(0.3, 0.16, 0.004), CREAM)
		# ---------------------------------------------------------------- everything that hums
		"sh_guitars":
			m.size = v.call(0, 0, 0)
			for i in 7: guitar(m, v.call(-1.95 + i * 0.65, 1.2, 0.09), Color(["b8482f", "d8a050", "2a4a6a", "e8d0a0", "26262c", "3a7a6a", "c87838"][i]))
			m.light(v.call(0, 1.8, 0.9), Color("ffe8c0"), 0.8, 3.2)
		"sh_piano":
			m.size = v.call(1.9, 1.4, 0.8)
			var c := Color("5a3424")
			m.box(v.call(0, 0.68, -0.16), v.call(1.9, 1.36, 0.44), c, 1).box(v.call(0, 1.38, -0.16), v.call(1.98, 0.05, 0.5), c.darkened(0.2), 1).box(v.call(0, 0.66, 0.18), v.call(1.8, 0.1, 0.34), c.darkened(0.1), 1).box(v.call(0, 0.73, 0.2), v.call(1.64, 0.03, 0.26), CREAM)
			for i in 22: if i % 7 in [0, 1, 3, 4, 5]: m.box(v.call(-0.76 + i * 0.074, 0.755, 0.14), v.call(0.035, 0.03, 0.15), DARK)
			for x: float in [-0.86, 0.86]: m.box(v.call(x, 0.32, 0.26), v.call(0.09, 0.64, 0.09), c.darkened(0.2))
			m.box(v.call(0, 1.0, 0.08), v.call(0.5, 0.3, 0.02), CREAM).cyl(v.call(0.6, 1.4, -0.1), 0.09, 0.09, 0.03, Color("d8b050")).cyl(v.call(0.6, 1.43, -0.1), 0.02, 0.02, 0.15, CREAM)
		"sh_tune":
			m.size = v.call(1.7, 1.1, 0.8)
			m.box(v.call(0, 0.72, 0), v.call(1.7, 0.07, 0.8), WOOD, 1)
			for x: float in [-0.75, 0.75]: for z: float in [-0.32, 0.32]: m.box(v.call(x, 0.35, z), v.call(0.07, 0.7, 0.07), WOOD.darkened(0.2), 1)
			m.at(v.call(-0.3, 0.82, 0.05), v.call(-90, 0, -64))
			guitar(m, Vector3.ZERO, Color("d8a050"))
			m.at().bar(v.call(0.62, 0.75, 0.1), v.call(0.62, 0.92, 0.1), 0.012, STEEL).bar(v.call(0.57, 0.92, 0.1), v.call(0.57, 1.12, 0.1), 0.012, STEEL).bar(v.call(0.67, 0.92, 0.1), v.call(0.67, 1.12, 0.1), 0.012, STEEL).bar(v.call(0.57, 0.92, 0.1), v.call(0.67, 0.92, 0.1), 0.012, STEEL)
		"sh_wail", "lr_wail":
			m.size = v.call(1.0, 1.7, 0.5)
			m.box(v.call(0, 0.95, 0), v.call(0.8, 0.24, 0.36), WOOD.lightened(0.25), 1)
			for x: float in [-0.3, 0.3]: m.bar(v.call(x, 0.85, 0), v.call(x * 1.5, 0, 0.12), 0.025, STEEL).cyl(v.call(x * 0.7, 0.97, 0.18), 0.03, 0.03, 0.02, STEEL)
			m.bar(v.call(0, 0.85, 0), v.call(0, 0, -0.2), 0.025, DARK).bar(v.call(0.34, 1.05, 0), v.call(0.34, 1.68, 0), 0.016, Color("d8b050"), 0, 0.1).ball(v.call(0.34, 1.7, 0), v.call(0.03, 0.03, 0.03), Color("d8b050"), 0, 0.2)
			ShProps.ring(m, v.call(-0.52, 1.0, 0), 0.13, 0.014, Color("d8b050"), Color("d8b050"))
			m.ball(v.call(0.1, 1.0, 0.185), v.call(0.02, 0.02, 0.01), Color("ff5040"), 0, 1.0)
		"sh_drums":
			m.size = v.call(1.7, 1.2, 1.1)
			m.at(v.call(0, 0.4, 0.05), v.call(90, 0, 0)).cyl(v.call(0, -0.25, 0), 0.4, 0.4, 0.5, Color("b83a3a"), 0, 0.05, 16).cyl(v.call(0, 0.25, 0), 0.37, 0.37, 0.02, CREAM, 0, 0.0, 16).at().say(v.call(0, 0.4, 0.33), Vector3.ZERO, "DO NOT", 0.17, DARK, "bold")
			for q: Array in [[-0.62, 0.55, 0.22, 0.22], [0.62, 0.4, 0.28, 0.35], [-0.2, 0.88, 0.16, 0.18], [0.2, 0.88, 0.16, 0.18]]: m.cyl(v.call(q[0], q[1], 0.0 if absf(q[0]) < 0.5 else 0.15), q[2], q[2], q[3], Color("b83a3a"), 0, 0.05, 12).cyl(v.call(q[0], q[1] + q[3], 0.0 if absf(q[0]) < 0.5 else 0.15), q[2] * 0.94, q[2] * 0.94, 0.01, CREAM, 0, 0.0, 12)
			for x: float in [-0.75, 0.75]: m.bar(v.call(x, 0, -0.3), v.call(x, 1.3, -0.3), 0.015, STEEL).cyl(v.call(x, 1.3, -0.3), 0.3, 0.02, 0.04, Color("d8b050"), 0, 0.1, 14)
			m.bar(v.call(-0.62, 0, 0.15), v.call(-0.62, 0.55, 0.15), 0.02, STEEL)
		_: return false
	return true

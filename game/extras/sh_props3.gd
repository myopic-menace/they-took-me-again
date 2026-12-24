class_name ShProps3
extends RefCounted
## What's in the smaller stores (sh_quick.gd), and on their roofs. sh_props.gd and sh_props2.gd have the rest.

const STEEL := ShProps.STEEL
const DARK := ShProps.DARK
const WOOD := ShProps.WOOD
const CREAM := ShProps.CREAM
const BRASS := Color("d8b050")


static func _table(m: Kit.Mesher, w: float, d: float, c := WOOD) -> void:
	m.size = Vector3(w, 0.8, d)
	m.box(Vector3(0, 0.74, 0), Vector3(w, 0.07, d), c, 1)
	for x: float in [-w / 2 + 0.08, w / 2 - 0.08]: for z: float in [-d / 2 + 0.08, d / 2 - 0.08]: m.box(Vector3(x, 0.35, z), Vector3(0.07, 0.7, 0.07), c.darkened(0.2), 1)


static func _shelves(m: Kit.Mesher, w: float, rows: int, c: Color, step := 0.45) -> void:
	var grain := 0 if c.v > 0.8 else 1
	m.size = Vector3(w, rows * step + 0.2, 0.42)
	m.box(Vector3(0, rows * step / 2 + 0.1, -0.18), Vector3(w, rows * step + 0.2, 0.04), c.darkened(0.3), grain)
	for y in rows: m.box(Vector3(0, 0.16 + y * step, 0), Vector3(w, 0.04, 0.38), c, grain)
	for x: float in [-w / 2 + 0.02, w / 2 - 0.02]: m.box(Vector3(x, rows * step / 2 + 0.1, 0), Vector3(0.05, rows * step + 0.2, 0.4), c.darkened(0.15), grain)


static func _wheel(m: Kit.Mesher, at: Vector3, r: float, c := DARK, spokes := 3) -> void:
	var n := 12
	for i in n: m.bar(at + Vector3(cos(TAU * i / n), sin(TAU * i / n), 0) * r, at + Vector3(cos(TAU * (i + 1) / n), sin(TAU * (i + 1) / n), 0) * r, r * 0.07, c, 0, 0.0, 3)
	for i in spokes:
		var d := Vector3(cos(PI * i / spokes), sin(PI * i / spokes), 0) * r
		ShProps.line(m, at - d, at + d, r * 0.025, STEEL)


static func _bike(m: Kit.Mesher, at: Vector3, c: Color, k := 1.0, tire := DARK) -> void:
	_wheel(m, at + Vector3(-0.42, 0.33, 0) * k, 0.31 * k, tire)
	_wheel(m, at + Vector3(0.42, 0.33, 0) * k, 0.31 * k, tire)
	for q: Array in [[-0.42, 0.33, -0.12, 0.72], [-0.12, 0.72, 0.3, 0.74], [0.3, 0.74, 0.42, 0.33], [-0.42, 0.33, 0.0, 0.32], [0.0, 0.32, -0.12, 0.72], [0.0, 0.32, 0.3, 0.7], [0.3, 0.74, 0.26, 0.95]]:
		m.bar(at + Vector3(q[0], q[1], 0) * k, at + Vector3(q[2], q[3], 0) * k, 0.022 * k, c, 0, 0.05, 5)
	m.box(at + Vector3(-0.15, 0.82, 0) * k, Vector3(0.22, 0.05, 0.1) * k, DARK).bar(at + Vector3(0.26, 0.95, -0.18) * k, at + Vector3(0.26, 0.95, 0.18) * k, 0.018 * k, DARK, 0, 0.0, 5)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		# ---------------------------------------------------------------- up on the roofs
		"sh_ta_top": # a needle, and somebody's still using it
			m.size = Vector3.ZERO
			m.at(v.call(0, 1.0, 0), v.call(0, 0, 58)).bar(v.call(0, -1.6, 0), v.call(0, 1.2, 0), 0.03, STEEL.lightened(0.2), 0, 0.1, 8, 0.1).box(v.call(0, 1.3, 0), v.call(0.2, 0.44, 0.1), STEEL.lightened(0.2), 0, 0.1).box(v.call(0, 1.3, 0.052), v.call(0.07, 0.28, 0.01), DARK).at()
			for i in 12: m.bar(v.call(-1.15 + i * 0.2, 1.72 + sin(i * 0.9) * 0.22, 0.06), v.call(-0.95 + i * 0.2, 1.72 + sin((i + 1) * 0.9) * 0.22, 0.06), 0.03, Color("e8506a"), 0, 0.15, 5)
			m.light(v.call(0, 1.2, 1.2), Color("ffe0e8"), 0.8, 4.5)
		"sh_la_top": # it goes around
			m.size = Vector3.ZERO
			m.box(v.call(0, 0.95, -0.1), v.call(1.8, 1.9, 0.5), CREAM).box(v.call(0, 1.72, 0.16), v.call(1.6, 0.24, 0.02), Color("8ac0c8"))
			m.at(v.call(0, 0.84, 0.15), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.62, 0.62, 0.08, STEEL, 0, 0.0, 18).cyl(v.call(0, 0.08, 0), 0.52, 0.52, 0.01, Color("4a90b8"), 0, 0.25, 18).at()
			for i in 5: m.ball(v.call(cos(i * 1.3) * 0.28, 0.84 + sin(i * 1.3) * 0.28, 0.24), v.call(0.14, 0.1, 0.03), Color(["e8506a", "f0e8d0", "e8c040", "5aa86a", "8a6ac0"][i]), 0, 0.2, 4, 8)
			m.light(v.call(0, 1.1, 1.3), Color("e0f8ff"), 0.9, 4.5)
		"sh_an_top": # a horn that a dog could sit in front of
			m.size = Vector3.ZERO
			m.box(v.call(-0.3, 0.3, 0), v.call(1.1, 0.6, 0.6), WOOD, 1).bar(v.call(-0.4, 0.6, 0), v.call(-0.1, 1.2, 0.05), 0.08, BRASS).bar(v.call(-0.1, 1.2, 0.05), v.call(0.75, 1.65, 0.3), 0.1, BRASS, 0, 0.1, 14, 0.62).bar(v.call(0.75, 1.65, 0.3), v.call(0.76, 1.655, 0.304), 0.54, Color("6a4418"), 0, 0.0, 14, 0.54).bar(v.call(0.76, 1.655, 0.304), v.call(0.77, 1.66, 0.308), 0.16, DARK, 0, 0.0, 12, 0.16)
			m.light(v.call(0, 1.4, 1.2), Color("ffe0a0"), 0.8, 4.5)
		"sh_cr_top": # an eye, with a lid
			m.size = Vector3.ZERO
			m.ball(v.call(0, 1.1, 0), v.call(1.2, 0.68, 0.22), CREAM, 0, 0.15, 8, 20).ball(v.call(0, 1.1, 0.16), v.call(0.46, 0.46, 0.1), Color("2ab0a8"), 0, 0.3, 6, 16).ball(v.call(0, 1.1, 0.24), v.call(0.2, 0.24, 0.05), DARK, 0, 0.0, 5, 12)
			for i in 7:
				var a := PI * (0.14 + i * 0.12)
				m.bar(v.call(cos(a) * 1.15, 1.1 + sin(a) * 0.66, 0.05), v.call(cos(a) * 1.5, 1.1 + sin(a) * 1.0, 0.05), 0.05, Color("b898e8"), 0, 0.2, 5, 0.015)
			m.bar(v.call(-0.4, 0, 0), v.call(-0.4, 0.6, 0), 0.05, STEEL).bar(v.call(0.4, 0, 0), v.call(0.4, 0.6, 0), 0.05, STEEL).light(v.call(0, 1.2, 1.2), Color("c8a8ff"), 1.0, 4.5)
		"sh_mt_top": # three of them, and a moon asleep on the top
			m.size = Vector3.ZERO
			for i in 3: m.at(v.call((i % 2) * 0.16 - 0.08, 0.2 + i * 0.34, 0), v.call(0, 0, 0)).soft(Vector3.ZERO, v.call(2.5, 0.32, 0.7), 0.12, Color(["8ab0d8", "f0e8f0", "e8a0b0"][i]), 14).at()
			m.ball(v.call(0, 1.56, 0), v.call(0.5, 0.5, 0.24), Color("f0e08a"), 0, 0.35, 8, 16).box(v.call(-0.16, 1.62, 0.25), v.call(0.16, 0.03, 0.02), DARK).box(v.call(0.16, 1.62, 0.25), v.call(0.16, 0.03, 0.02), DARK).ball(v.call(0.05, 1.42, 0.24), v.call(0.05, 0.05, 0.02), DARK)
			m.light(v.call(0, 1.4, 1.3), Color("fff0c0"), 0.9, 4.5)
		"sh_pw_top": # three brass balls
			m.size = Vector3.ZERO
			m.bar(v.call(-0.9, 1.85, 0), v.call(0.9, 1.85, 0), 0.05, DARK).bar(v.call(0, 0, 0), v.call(0, 2.1, 0), 0.05, DARK)
			for q: Array in [[-0.75, 1.42], [0.75, 1.42], [0.0, 0.78]]: m.bar(v.call(q[0], q[1], 0.1), v.call(q[0], 1.85, 0.05), 0.02, DARK).ball(v.call(q[0], q[1], 0.12), v.call(0.34, 0.34, 0.34), BRASS, 0, 0.12, 8, 14)
			m.light(v.call(0, 1.3, 1.3), Color("ffe08a"), 0.8, 4.5)
		"sh_ar_top": # one boot
			m.size = Vector3.ZERO
			m.soft(v.call(-0.25, 1.1, 0), v.call(0.75, 1.5, 0.6), 0.16, Color("5a6040"), 14).soft(v.call(0.2, 0.36, 0), v.call(1.7, 0.6, 0.62), 0.2, Color("5a6040"), 14).box(v.call(0.2, 0.08, 0), v.call(1.75, 0.16, 0.66), DARK)
			for i in 5: m.bar(v.call(0.06, 0.75 + i * 0.22, 0.32), v.call(0.16, 0.86 + i * 0.22, 0.1), 0.035, CREAM)
			m.light(v.call(0, 1.2, 1.2), Color("f0f0c0"), 0.7, 4.5)
		"sh_ct_top": # a pair of scissors, being careful
			m.size = Vector3.ZERO
			for x: float in [-1.0, 1.0]:
				m.bar(v.call(0, 0.95, 0.05 * x), v.call(x * 0.75, 2.1, 0.05 * x), 0.13, STEEL.lightened(0.15), 0, 0.1, 6, 0.02)
				ShProps.ring(m, v.call(-x * 0.42, 0.42, 0.05 * x), 0.3, 0.08, Color("f05a90"), Color("f05a90"))
			m.ball(v.call(0, 0.98, 0.12), v.call(0.09, 0.09, 0.04), DARK).light(v.call(0, 1.2, 1.2), Color("ffd0e8"), 0.9, 4.5)
		"sh_bi_top":
			m.size = Vector3.ZERO
			_bike(m, Vector3.ZERO, Color("e8503a"), 2.0, CREAM)
			m.light(v.call(0, 1.2, 1.3), Color("e8f8ff"), 0.8, 4.5)
		"sh_ph_top": # a mortar, and what goes in it
			m.size = Vector3.ZERO
			m.cyl(v.call(0, 0.0, 0), 0.5, 0.36, 0.2, Color("3a9a70")).cyl(v.call(0, 0.2, 0), 0.4, 0.85, 1.0, Color("3a9a70"), 0, 0.1, 18).cyl(v.call(0, 1.2, 0), 0.9, 0.9, 0.1, Color("50b888"), 0, 0.1, 18).bar(v.call(0.1, 0.9, 0), v.call(0.85, 2.0, 0), 0.1, CREAM, 0, 0.1, 9, 0.17)
			m.box(v.call(0, 0.72, 0.72), v.call(0.5, 0.16, 0.06), CREAM, 0, 0.2).box(v.call(0, 0.72, 0.72), v.call(0.16, 0.5, 0.06), CREAM, 0, 0.2).light(v.call(0, 1.2, 1.4), Color("d0ffe8"), 0.9, 4.5)
		"sh_bu_top": # a steak, on a fork
			m.size = Vector3.ZERO
			m.ball(v.call(0, 1.15, 0), v.call(1.0, 0.72, 0.2), Color("f0d8c8"), 0, 0.05, 6, 16).ball(v.call(0, 1.15, 0.06), v.call(0.88, 0.6, 0.18), Color("c8403a"), 0, 0.08, 6, 16).box(v.call(-0.12, 1.2, 0.25), v.call(0.12, 0.7, 0.03), CREAM).box(v.call(0.1, 1.42, 0.24), v.call(0.42, 0.12, 0.03), CREAM)
			m.bar(v.call(0, 0, -0.1), v.call(0, 0.7, -0.05), 0.06, STEEL).light(v.call(0, 1.2, 1.3), Color("ffd8d0"), 0.9, 4.5)
		"sh_po_top": # it's got a wing
			m.size = Vector3.ZERO
			m.box(v.call(0, 0.95, 0), v.call(2.0, 1.25, 0.14), CREAM, 0, 0.1)
			for x: float in [-1.0, 1.0]: m.bar(v.call(x * 0.98, 1.54, 0.09), v.call(0, 0.9, 0.09), 0.03, Color("8a94a8")).bar(v.call(x * 0.98, 0.36, 0.09), v.call(x * 0.3, 0.98, 0.09), 0.025, Color("8a94a8"))
			m.ball(v.call(0, 0.94, 0.1), v.call(0.16, 0.16, 0.05), Color("c83a3a"), 0, 0.15)
			for i in 4: m.at(v.call(-1.2 - i * 0.12, 1.3 - i * 0.17, 0), v.call(0, 0, 18)).soft(Vector3.ZERO, v.call(0.9 - i * 0.15, 0.16, 0.1), 0.05, Color("6a90d8"), 0, 0.1).at()
			m.light(v.call(0, 1.1, 1.3), Color("e0e8ff"), 0.9, 4.5)
		"sh_pillars":
			m.size = Vector3.ZERO
			for x: float in [-4.2, -1.6, 1.6, 4.2]: m.cyl(v.call(x, 0, 0), 0.3, 0.3, 0.14, Color("b8b0a0")).cyl(v.call(x, 0.14, 0), 0.21, 0.18, 2.5, Color("d8d0c0"), 0, 0.0, 12).box(v.call(x, 2.7, 0), v.call(0.56, 0.14, 0.5), Color("b8b0a0"))
			m.box(v.call(0, 3.3, -0.02), v.call(9.4, 0.12, 0.6), Color("c8c0b0"))
		# ---------------------------------------------------------------- the tailor
		"sh_mirror": # three of them, so there's no getting away from it
			m.size = v.call(2.6, 2.0, 0.6)
			for i in 3:
				m.at(v.call(-0.86 + i * 0.86, 1.05, 0.1 if i != 1 else -0.08), v.call(0, 28 - i * 28, 0)).box(Vector3.ZERO, v.call(0.8, 1.9, 0.06), WOOD.darkened(0.2), 1).box(v.call(0, 0, 0.035), v.call(0.68, 1.76, 0.01), Color("b8d0d8"), 0, 0.18).box(v.call(-0.12, 0.3, 0.042), v.call(0.1, 0.8, 0.002), Color("e8f4f8"), 0, 0.25).at()
			m.cyl(v.call(0, 0, 0.36), 0.42, 0.42, 0.14, Color("8a3a5a"), 0, 0.0, 16)
		"sh_dummy":
			m.size = v.call(0.6, 1.7, 0.5)
			m.cyl(Vector3.ZERO, 0.24, 0.24, 0.05, WOOD).bar(Vector3.ZERO, v.call(0, 0.8, 0), 0.03, WOOD).soft(v.call(0, 1.12, 0), v.call(0.46, 0.72, 0.28), 0.1, Color("4a4e58"), 13).cyl(v.call(0, 1.48, 0), 0.08, 0.07, 0.12, CREAM).box(v.call(0, 1.2, 0.145), v.call(0.1, 0.4, 0.01), CREAM).box(v.call(0, 1.16, 0.152), v.call(0.05, 0.34, 0.01), Color("a83a5a"))
			for x: float in [-0.27, 0.27]: m.soft(v.call(x, 1.1, 0), v.call(0.12, 0.64, 0.18), 0.05, Color("4a4e58"), 13)
		"sh_bolts":
			_shelves(m, 3.4, 4, WOOD)
			for i in 36: m.box(v.call(-1.5 + (i % 9) * 0.375, 0.32 + (i / 9) * 0.45, 0.02), v.call(0.33, 0.24, 0.3), Color.from_hsv(0.6, 0.06 + (i % 5) * 0.02, 0.25 + (i * 7 % 11) * 0.055), 13 if i % 3 == 0 else 0)
		# ---------------------------------------------------------------- the laundromat
		"sh_dryers":
			m.size = v.call(3.2, 1.9, 0.7)
			for i in 6:
				var at: Vector3 = v.call(-1.06 + (i % 3) * 1.06, 0.48 + (i / 3) * 0.95, 0)
				m.box(at, v.call(1.04, 0.93, 0.66), CREAM).at(at + v.call(0, 0, 0.33), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.34, 0.34, 0.05, STEEL, 0, 0.0, 14).cyl(v.call(0, 0.05, 0), 0.27, 0.27, 0.01, Color("3a3438") if i != 4 else Color("d87a3a"), 0, 0.0 if i != 4 else 0.4, 14).at().box(at + v.call(0.36, 0.38, 0.335), v.call(0.16, 0.08, 0.01), Color("e8c040"))
		"sh_socks":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.6, 0.03), v.call(2.4, 1.1, 0.04), Color("b8824a"), 13).box(v.call(0, 2.02, 0.06), v.call(1.3, 0.2, 0.01), CREAM).say(v.call(0, 2.02, 0.07), Vector3.ZERO, "SINGLES", 0.17, Color("a83a5a"), "bold")
			for i in 14:
				var c := Color.from_hsv(fposmod(i * 0.29, 1.0), 0.5, 0.85)
				m.box(v.call(-1.02 + (i % 7) * 0.34, 1.72 - (i / 7) * 0.44, 0.06), v.call(0.1, 0.24, 0.02), c).box(v.call(-0.98 + (i % 7) * 0.34, 1.6 - (i / 7) * 0.44, 0.06), v.call(0.19, 0.08, 0.02), c.darkened(0.1))
		# ---------------------------------------------------------------- the antiques
		"sh_whatsit":
			_table(m, 1.8, 0.9, WOOD.darkened(0.15))
			m.cyl(v.call(-0.6, 0.78, 0.1), 0.05, 0.04, 0.12, WOOD.lightened(0.2)).ball(v.call(-0.6, 0.93, 0.1), v.call(0.12, 0.07, 0.12), WOOD.lightened(0.2)).cyl(v.call(-0.25, 0.78, -0.1), 0.08, 0.1, 0.12, CREAM).bar(v.call(0.05, 0.8, 0.2), v.call(0.4, 0.8, 0.1), 0.015, STEEL).cyl(v.call(0.5, 0.78, -0.15), 0.08, 0.08, 0.16, STEEL, 0, 0.0, 9).cyl(v.call(0.72, 0.78, 0.15), 0.1, 0.02, 0.18, BRASS, 0, 0.05, 10)
			m.box(v.call(0, 0.6, 0.46), v.call(0.9, 0.2, 0.01), CREAM).say(v.call(0, 0.6, 0.47), Vector3.ZERO, "WHAT IS IT", 0.13, DARK, "bold").light(v.call(0, 1.4, 0.2), Color("ffe0a0"), 0.8, 2.4)
		"sh_dresser":
			m.size = v.call(2.6, 2.1, 0.6)
			m.box(v.call(0, 0.45, 0), v.call(2.6, 0.9, 0.56), WOOD.darkened(0.25), 1).box(v.call(0, 1.5, -0.2), v.call(2.5, 1.2, 0.06), WOOD.darkened(0.35), 1)
			for y in 3: m.box(v.call(0, 0.95 + y * 0.42, -0.06), v.call(2.5, 0.04, 0.3), WOOD.darkened(0.2), 1)
			for i in 14: m.at(v.call(-1.08 + (i % 7) * 0.36, 1.13 + (i / 7) * 0.42, -0.08), v.call(80, 0, 0)).cyl(Vector3.ZERO, 0.15, 0.15, 0.02, CREAM, 0, 0.05, 10).cyl(v.call(0, 0.02, 0), 0.09, 0.09, 0.005, Color("5a7ab8"), 0, 0.0, 7).at()
			for i in 3: m.box(v.call(-0.84 + i * 0.84, 0.66, 0.285), v.call(0.74, 0.3, 0.02), WOOD.darkened(0.15), 1).ball(v.call(-0.84 + i * 0.84, 0.66, 0.31), v.call(0.03, 0.03, 0.02), BRASS)
		"sh_gramo":
			m.size = v.call(0.8, 1.6, 0.7)
			m.box(v.call(0, 0.4, 0), v.call(0.7, 0.8, 0.6), WOOD.darkened(0.2), 1).box(v.call(0, 0.86, 0), v.call(0.5, 0.14, 0.46), WOOD, 1).cyl(v.call(0, 0.93, 0), 0.2, 0.2, 0.02, DARK, 0, 0.0, 14).bar(v.call(0.1, 0.95, -0.18), v.call(0.1, 1.2, -0.16), 0.03, BRASS).bar(v.call(0.1, 1.2, -0.16), v.call(-0.05, 1.42, 0.22), 0.04, BRASS, 0, 0.08, 12, 0.3).bar(v.call(-0.05, 1.42, 0.22), v.call(-0.053, 1.425, 0.23), 0.25, Color("6a4418"), 0, 0.0, 12, 0.25)
		"sh_chairs":
			m.size = v.call(1.0, 1.8, 0.8)
			for i in 3:
				var y := i * 0.52
				m.box(v.call(0.05 * (i % 2), y + 0.42, 0), v.call(0.46, 0.05, 0.44), WOOD.darkened(0.12 * i), 1).box(v.call(0.05 * (i % 2), y + 0.75, -0.2), v.call(0.46, 0.4, 0.04), WOOD.darkened(0.12 * i), 1)
				for x: float in [-0.2, 0.2]: for z: float in [-0.19, 0.19]: m.box(v.call(x + 0.05 * (i % 2), y + 0.2, z), v.call(0.04, 0.42, 0.04), WOOD.darkened(0.12 * i + 0.1), 1)
		# ---------------------------------------------------------------- the crystals
		"sh_cards":
			m.size = v.call(1.3, 0.9, 1.3)
			m.cyl(Vector3.ZERO, 0.62, 0.55, 0.74, Color("5a2a7a"), 14, 0.0, 16).cyl(v.call(0, 0.74, 0), 0.6, 0.6, 0.02, Color("7a3a9a"), 0, 0.0, 16)
			for i in 5: m.at(v.call(-0.32 + i * 0.16, 0.77, 0.08 - absf(i - 2) * 0.04), v.call(0, 16 - i * 8, 0)).box(Vector3.ZERO, v.call(0.13, 0.01, 0.21), Color("f0e0a0") if i != 2 else Color("e8506a"), 0, 0.15).at()
			for x: float in [-0.38, 0.38]: m.cyl(v.call(x, 0.76, -0.3), 0.04, 0.035, 0.18, CREAM).ball(v.call(x, 0.98, -0.3), v.call(0.02, 0.045, 0.02), Color("ffc050"), 0, 1.2, 4, 6)
			m.light(v.call(0, 1.3, 0.1), Color("d8a0ff"), 1.0, 2.8)
		"sh_rocks":
			_shelves(m, 3.2, 3, Color("4a3a6a"), 0.5)
			for i in 27:
				var c := Color.from_hsv(fposmod(i * 0.137, 1.0), 0.45, 0.95)
				var at: Vector3 = v.call(-1.36 + (i % 9) * 0.34, 0.18 + (i / 9) * 0.5, 0.04)
				if i % 2: m.at(at, v.call(0, i * 30, (i % 3) * 8 - 8)).cyl(Vector3.ZERO, 0.07, 0.05, 0.16, c, 0, 0.3, 6).cyl(v.call(0, 0.16, 0), 0.05, 0.0, 0.1, c.lightened(0.15), 0, 0.35, 6).at()
				else: m.ball(at + v.call(0, 0.06, 0), v.call(0.1, 0.07, 0.08), c, 0, 0.25, 4, 7)
			m.light(v.call(0, 1.2, 0.7), Color("c0a0ff"), 0.7, 2.8)
		"sh_ball":
			m.size = v.call(0.7, 1.2, 0.7)
			m.cyl(Vector3.ZERO, 0.28, 0.2, 0.74, Color("2a6a6a"), 14, 0.0, 12).cyl(v.call(0, 0.74, 0), 0.2, 0.15, 0.08, BRASS).ball(v.call(0, 1.0, 0), v.call(0.24, 0.24, 0.24), Color("a8c8f0"), 0, 0.5, 8, 14).light(v.call(0, 1.1, 0.4), Color("a0c8ff"), 0.8, 2.2)
		"sh_drapes":
			m.size = Vector3.ZERO
			for i in 16: m.box(v.call(-1.9 + i * 0.25, 1.35, 0.04 + 0.03 * (i % 2)), v.call(0.25, 2.3, 0.06), Color("5a2a7a").lightened(0.06 * (i % 2)))
			for i in 5: m.ball(v.call(-1.5 + i * 0.75, 1.9 - (i % 2) * 0.3, 0.12), v.call(0.07, 0.07, 0.01), Color("f0d870"), 0, 0.4, 3, 6)
		# ---------------------------------------------------------------- the beds
		"sh_bed":
			var i := int(o.get("n", 0))
			var c := Color(["9a9a94", "6a8ac0", "8a8a90", "f0f0f8", "8ab890", "b8303a"][i])
			var tall: float = [0.16, 0.3, 0.2, 0.52, 0.28, 0.36][i]
			var w: float = 1.0 if i < 5 else 1.5
			m.size = v.call(w, 0.6 + tall, 1.9)
			m.box(v.call(0, 0.16, 0), v.call(w, 0.24, 1.86), WOOD.darkened(0.2), 1).box(v.call(0, 0.55, -0.92), v.call(w + 0.06, 0.9, 0.06), c.darkened(0.35), 1)
			if i == 4: m.at(v.call(0, 0.62, -0.5), v.call(34, 0, 0)).soft(Vector3.ZERO, v.call(w, tall, 0.95), 0.09, c, 14).at().at(v.call(0, 0.55, 0.45), v.call(-24, 0, 0)).soft(Vector3.ZERO, v.call(w, tall, 0.95), 0.09, c, 14).at()
			else:
				m.soft(v.call(0, 0.28 + tall / 2, 0.02), v.call(w, tall, 1.8), minf(0.12, tall * 0.4), c, 14)
				m.soft(v.call(0, 0.34 + tall, -0.66), v.call(w * 0.7, 0.14, 0.34), 0.06, CREAM)
				m.soft(v.call(0, 0.3 + tall, 0.45), v.call(w + 0.04, 0.05, 0.9), 0.02, c.lightened(0.2), 16)
		# ---------------------------------------------------------------- the pawn shop
		"sh_shelf":
			_shelves(m, 2.4, 3, WOOD.lightened(0.08), 0.56)
			m.bar(v.call(-0.95, 0.24, 0.02), v.call(-0.35, 0.34, 0.02), 0.035, DARK, 0, 0.0, 7, 0.07).cyl(v.call(0.1, 0.18, 0), 0.09, 0.06, 0.1, WOOD).cyl(v.call(0.1, 0.28, 0), 0.05, 0.12, 0.2, BRASS, 0, 0.08, 10).box(v.call(0.75, 0.3, 0), v.call(0.42, 0.2, 0.12), CREAM)
			m.box(v.call(-0.7, 0.8, 0.02), v.call(0.5, 0.05, 0.32), Color("d8c090")).box(v.call(0.0, 0.84, 0.02), v.call(0.26, 0.18, 0.14), DARK)
			m.at(v.call(0.0, 0.85, 0.09), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.06, 0.05, 0.08, STEEL, 0, 0.0, 10).at().box(v.call(0.7, 0.81, 0.02), v.call(0.26, 0.14, 0.2), Color("8a3a5a")).ball(v.call(0.7, 0.92, 0.02), v.call(0.04, 0.06, 0.04), CREAM).light(v.call(0, 1.5, 0.6), Color("ffe8b0"), 0.9, 2.6)
		"sh_pawned":
			_shelves(m, 3.6, 3, Color("5a5a4e"), 0.56)
			for i in 6: m.box(v.call(-1.55 + i * 0.3, 0.3, 0), v.call(0.08, 0.2, 0.2), Color("e8a030") if i % 2 else Color("3a8a6a")).box(v.call(-1.55 + i * 0.3, 0.36, 0.1), v.call(0.05, 0.05, 0.16), DARK)
			for i in 4: ShProps2.guitar(m, v.call(0.4 + i * 0.4, 0.42, 0.02), Color("a8542a").darkened(0.08 * i))
			for i in 5: m.box(v.call(-1.45 + i * 0.36, 0.9, 0), v.call(0.3, 0.24, 0.2), [DARK, STEEL, WOOD][i % 3]).ball(v.call(-1.45 + i * 0.36, 0.9, 0.105), v.call(0.06, 0.06, 0.01), STEEL.lightened(0.2), 0, 0.0, 2, 8)
			for i in 7: m.cyl(v.call(-1.4 + i * 0.46, 1.32, 0), 0.06, 0.09, 0.14 + (i % 3) * 0.05, BRASS if i % 2 else STEEL, 0, 0.05, 9)
		"sh_glass":
			m.size = v.call(1.7, 1.0, 0.7)
			m.box(v.call(0, 0.36, 0), v.call(1.7, 0.72, 0.66), Color("4a4a3a")).box(v.call(0, 0.8, 0), v.call(1.62, 0.12, 0.58), Color("6a2a3a")).box(v.call(0, 0.94, 0), v.call(1.7, 0.03, 0.66), Color("c8dce4"), 0, 0.1)
			for i in 16: m.cyl(v.call(-0.7 + (i % 8) * 0.2, 0.96, -0.14 + (i / 8) * 0.28), 0.045, 0.045, 0.02, BRASS if i % 3 else CREAM, 0, 0.3, 8)
			m.light(v.call(0, 1.3, 0.2), Color("fff0c0"), 0.7, 2.0)
		# ---------------------------------------------------------------- the surplus
		"sh_cans":
			m.size = v.call(1.5, 1.2, 0.9)
			for q: Array in [[0, 0.0], [1, 0.3], [2, 0.6], [3, 0.9]]:
				var n: int = 5 - int(q[0])
				for i in n: for z in (3 if q[0] < 2 else 1): m.cyl(v.call((i - (n - 1) / 2.0) * 0.27, q[1], (z - 1) * 0.27 if q[0] < 2 else 0.0), 0.12, 0.12, 0.29, STEEL.lightened(0.04 * ((i + z) % 3)), 0, 0.05, 10)
			m.box(v.call(0, 0.5, 0.42), v.call(0.36, 0.3, 0.02), CREAM).say(v.call(0, 0.5, 0.435), Vector3.ZERO, "?", 0.34, Color("8a2a2a"), "bold")
		"sh_kit":
			_shelves(m, 3.4, 3, Color("5a5a40"), 0.56)
			for i in 9: m.soft(v.call(-1.45 + i * 0.36, 0.3 + i * 0.006, -0.03), v.call(0.13, 0.22 + i * 0.012, 0.16), 0.04, DARK, 0, 0.0, 3, 6).soft(v.call(-1.45 + i * 0.36, 0.23, 0.08), v.call(0.13, 0.1, 0.24), 0.04, DARK, 0, 0.0, 3, 6)
			for i in 8: m.cyl(v.call(-1.4 + i * 0.4, 0.75, 0), 0.13, 0.1, 0.12, Color("5a6a3a").darkened(0.06 * (i % 3)), 0, 0.0, 7).ball(v.call(-1.4 + i * 0.4, 0.87, 0), v.call(0.12, 0.06, 0.12), Color("5a6a3a").darkened(0.06 * (i % 3)), 0, 0.0, 4, 7)
			for i in 10: m.box(v.call(-1.45 + i * 0.32, 1.38, 0), v.call(0.28, 0.14 + (i % 3) * 0.05, 0.3), Color(["6a7048", "8a8460", "4a5038"][i % 3]))
		"sh_tent":
			m.size = v.call(1.9, 1.3, 1.6)
			for x: float in [-1.0, 1.0]: m.at(v.call(x * 0.42, 0.62, 0), v.call(0, 0, x * 34)).box(Vector3.ZERO, v.call(0.04, 1.48, 1.6), Color("6a7448"), 14).at()
			m.bar(v.call(0, 0, 0.78), v.call(0, 1.24, 0.78), 0.03, WOOD).bar(v.call(0, 1.24, -0.8), v.call(0, 1.24, 0.8), 0.025, WOOD).box(v.call(0, 0.03, 0), v.call(1.6, 0.05, 1.5), Color("3a402a")).soft(v.call(0, 0.12, 0), v.call(0.6, 0.14, 1.3), 0.06, Color("a87a3a"), 14).box(v.call(0, 0.55, -0.78), v.call(1.0, 1.0, 0.02), Color("2a3020"))
		# ---------------------------------------------------------------- the crafts
		"sh_make":
			_table(m, 2.0, 1.0, Color("e8c890"))
			m.box(v.call(-0.65, 0.86, -0.15), v.call(0.36, 0.16, 0.22), Color("b0a898"), 12).ball(v.call(0.0, 0.84, 0.1), v.call(0.09, 0.07, 0.09), Color("c8e050")).box(v.call(0.5, 0.79, 0.1), v.call(0.34, 0.02, 0.24), Color("f05a90")).box(v.call(0.36, 0.795, -0.24), v.call(0.28, 0.02, 0.2), Color("5ab0e0"))
			for i in 9: m.ball(v.call(-0.3 + (i % 5) * 0.13, 0.785, 0.32 - (i / 5) * 0.1), v.call(0.035, 0.012, 0.035), Color.WHITE, 0, 0.1, 3, 7).ball(v.call(-0.29 + (i % 5) * 0.13, 0.797, 0.33 - (i / 5) * 0.1), v.call(0.015, 0.006, 0.015), DARK, 0, 0.0, 3, 6)
			m.bar(v.call(0.8, 0.82, -0.1), v.call(0.66, 0.95, -0.1), 0.05, Color("f0a030")).bar(v.call(0.66, 0.95, -0.1), v.call(0.5, 0.95, -0.1), 0.035, Color("f0a030"), 0, 0.0, 6, 0.01).light(v.call(0, 1.4, 0.1), Color("fff0e0"), 0.8, 2.4)
		"sh_yarn":
			_shelves(m, 3.4, 4, CREAM)
			for i in 40: m.ball(v.call(-1.53 + (i % 10) * 0.34, 0.31 + (i / 10) * 0.45, 0.03), v.call(0.14, 0.12, 0.13), Color.from_hsv(fposmod((i / 10) * 0.25 + (i % 10) * 0.022, 1.0), 0.6, 0.9), 15, 0.0, 3, 6)
		"sh_boxes2":
			m.size = v.call(2.6, 2.0, 0.6)
			for i in 40:
				if i in [37, 38]: continue
				var c := Color.from_hsv(fposmod(i * 0.19, 1.0), 0.28, 0.9)
				m.box(v.call(-1.0 + (i % 5) * 0.5, 0.11 + (i / 5) * 0.23, (i * 5 % 3) * 0.02), v.call(0.46, 0.18, 0.4), c).box(v.call(-1.0 + (i % 5) * 0.5, 0.195 + (i / 5) * 0.23, (i * 5 % 3) * 0.02), v.call(0.48, 0.06, 0.42), c.darkened(0.12))
		# ---------------------------------------------------------------- the bicycles
		"sh_parts":
			_table(m, 1.8, 0.9, Color("6a8aa0"))
			for i in 4: m.cyl(v.call(-0.65 + i * 0.2, 0.78, -0.2), 0.05, 0.05, 0.12 + (i % 2) * 0.08, Color(["e8503a", "e8c040", "5ab0e0", "80c060"][i]), 0, 0.05, 8)
			for i in 6: m.bar(v.call(0.2, 0.86, -0.1), v.call(0.2 + cos(i) * 0.22, 0.8, 0.1 + sin(i) * 0.14), 0.012, Color.from_hsv(i * 0.16, 0.6, 1.0))
			m.bar(v.call(0.5, 0.85, 0.1), v.call(0.76, 0.88, 0.1), 0.02, BRASS, 0, 0.1, 9, 0.1).ball(v.call(0.45, 0.85, 0.1), v.call(0.07, 0.07, 0.07), DARK).box(v.call(-0.45, 0.8, 0.22), v.call(0.34, 0.02, 0.18), CREAM)
		"sh_rack":
			m.size = v.call(3.2, 1.2, 0.9)
			for i in 3: _bike(m, v.call(-1.0 + i * 1.0, 0.04, -0.2 + (i % 2) * 0.28), Color(["3a7ac0", "e8b830", "4aa070"][i]))
			m.bar(v.call(-1.6, 0.06, 0.3), v.call(1.6, 0.06, 0.3), 0.03, STEEL).light(v.call(0, 1.5, 0.6), Color("f0f8ff"), 0.6, 2.8)
		"sh_bells":
			m.size = v.call(1.8, 0, 0.2)
			m.box(v.call(0, 1.45, 0), v.call(1.8, 0.9, 0.05), Color("d8c8a0"), 13)
			for i in 10: m.at(v.call(-0.68 + (i % 5) * 0.34, 1.64 - (i / 5) * 0.4, 0.03), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.05 + (i * 7 % 5) * 0.018, 0.02, 0.1, BRASS if i % 3 else STEEL, 0, 0.12, 12).at()
		"sh_wheels":
			m.size = Vector3.ZERO
			for i in 5: _wheel(m, v.call(-1.4 + i * 0.7, 1.75 - (i % 2) * 0.25, 0.06), 0.34 - (i % 3) * 0.04, DARK if i % 2 else Color("b8482f"), 4)
		# ---------------------------------------------------------------- the pharmacy
		"sh_pills":
			_shelves(m, 3.4, 4, Color("e0e8e4"))
			for i in 60: if i * 7 % 13: m.cyl(v.call(-1.55 + (i % 15) * 0.22, 0.18 + (i / 15) * 0.45, 0.02), 0.065, 0.065, 0.15 + (i % 4) * 0.03, Color(["e8902a", "f4f4f0", "3a9a70", "5a90c8"][i * 5 % 4]), 0, 0.05, 5)
		"sh_cuff":
			m.size = v.call(1.2, 1.5, 0.9)
			m.box(v.call(-0.2, 0.36, 0), v.call(0.5, 0.12, 0.5), Color("3a8a6a")).box(v.call(-0.2, 0.16, 0), v.call(0.14, 0.32, 0.14), STEEL).box(v.call(0.3, 0.55, -0.05), v.call(0.36, 1.1, 0.6), CREAM).at(v.call(0.3, 1.24, -0.1), v.call(-20, 0, 0)).box(Vector3.ZERO, v.call(0.46, 0.4, 0.08), Color("2a7a5a")).box(v.call(0, 0.02, 0.045), v.call(0.36, 0.24, 0.01), Color("a8f0c0"), 0, 0.5).at()
			m.at(v.call(0.3, 0.98, 0.3), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.13, 0.13, 0.26, Color("2a3a5a"), 14, 0.0, 12).at()
		"sh_greet":
			m.size = v.call(1.6, 1.6, 0.7)
			for y in 4: m.at(v.call(0, 0.5 + y * 0.32, 0.24 - y * 0.1), v.call(-22, 0, 0)).box(Vector3.ZERO, v.call(1.6, 0.3, 0.03), WOOD, 1).at()
			m.box(v.call(0, 0.7, -0.2), v.call(1.6, 1.4, 0.05), WOOD.darkened(0.2), 1)
			for i in 24: m.at(v.call(-0.65 + (i % 6) * 0.26, 0.53 + (i / 6) * 0.32, 0.265 - (i / 6) * 0.1), v.call(-22, 0, 0)).box(Vector3.ZERO, v.call(0.19, 0.25, 0.01), Color.from_hsv(fposmod(i * 0.21, 1.0), 0.35, 0.95)).at()
		# ---------------------------------------------------------------- the butcher
		"sh_meat":
			m.size = v.call(2.8, 1.3, 0.75)
			m.box(v.call(0, 0.35, 0), v.call(2.8, 0.7, 0.7), Color("a83030"), 9).box(v.call(0, 1.27, 0), v.call(2.8, 0.05, 0.7), CREAM).box(v.call(0, 0.98, -0.31), v.call(2.8, 0.55, 0.03), CREAM).box(v.call(0, 0.74, 0.02), v.call(2.7, 0.08, 0.6), Color("e8f0f4"))
			for x: float in [-1.38, 1.38]: m.box(v.call(x, 0.98, 0), v.call(0.04, 0.55, 0.68), STEEL)
			for i in 6: m.ball(v.call(-1.15 + (i % 3) * 0.32, 0.81, -0.1 + (i / 3) * 0.26), v.call(0.14, 0.035, 0.1), Color("c84a44"), 0, 0.05, 4, 8)
			for i in 9: m.bar(v.call(-0.05 + i * 0.09, 0.82, -0.18), v.call(-0.05 + i * 0.09, 0.82, 0.2), 0.04, Color("b8604a"), 0, 0.05, 6)
			for i in 5: m.box(v.call(1.0 + (i % 3) * 0.13, 0.83 + (i / 3) * 0.06, 0.02), v.call(0.2, 0.06, 0.34), Color("e89a90") if i % 2 else Color("f0c8b8"))
			m.light(v.call(0, 1.15, 0.6), Color("fff0e8"), 0.9, 2.6)
		"sh_hams":
			m.size = Vector3.ZERO
			m.bar(v.call(-2.1, 2.25, 0.2), v.call(2.1, 2.25, 0.2), 0.03, STEEL)
			for i in 7:
				var x := -1.8 + i * 0.6
				m.bar(v.call(x, 2.25, 0.2), v.call(x, 2.0, 0.2), 0.012, STEEL).ball(v.call(x, 1.72, 0.2), v.call(0.16, 0.26, 0.14), Color("c87058") if i != 3 else Color("a85040"), 0, 0.05, 6, 9).cyl(v.call(x, 1.93, 0.2), 0.05, 0.04, 0.12, CREAM, 0, 0.0, 7).box(v.call(x, 1.7, 0.345), v.call(0.16, 0.12, 0.01), CREAM).say(v.call(x, 1.7, 0.355), Vector3.ZERO, str(i + 1), 0.13, DARK, "bold")
		"sh_slicer":
			_table(m, 1.0, 0.8, STEEL)
			m.box(v.call(0, 0.9, 0), v.call(0.4, 0.24, 0.3), CREAM).cyl(v.call(0, 1.02, 0), 0.2, 0.24, 0.05, STEEL)
		"sh_block":
			_table(m, 1.2, 0.8, WOOD.lightened(0.15))
			for i in 9: m.at(v.call(-0.3 + (i / 3) * 0.3, 0.8 + (i % 3) * 0.06, 0.05), v.call(0, (i * 17) % 24 - 12, 0)).box(Vector3.ZERO, v.call(0.2, 0.055, 0.28), Color(["2a2a34", "8a2a2a", "d8b050", "2a4a6a"][i % 4])).at()
		# ---------------------------------------------------------------- the mail
		"sh_boxwall":
			m.size = v.call(3.6, 2.1, 0.4)
			m.box(v.call(0, 1.05, -0.02), v.call(3.6, 2.1, 0.34), WOOD.darkened(0.2), 1)
			for i in 60: m.box(v.call(-1.62 + (i % 12) * 0.295, 0.42 + (i / 12) * 0.34, 0.16), v.call(0.26, 0.3, 0.02), BRASS.darkened(0.12 + 0.05 * (i % 3)), 0, 0.0 if i != 41 else 0.8).box(v.call(-1.62 + (i % 12) * 0.295, 0.47 + (i / 12) * 0.34, 0.175), v.call(0.14, 0.07, 0.01), DARK if i != 41 else Color("ffe890"), 0, 0.0 if i != 41 else 1.0)
		"sh_dead":
			_table(m, 1.7, 0.9)
			m.box(v.call(0, 0.9, 0), v.call(1.1, 0.24, 0.6), Color("8a6a48"), 1).box(v.call(0, 0.9, 0.31), v.call(0.8, 0.17, 0.01), CREAM).say(v.call(0, 0.9, 0.32), Vector3.ZERO, "WHO KNOWS", 0.12, DARK, "bold")
			for i in 9: m.at(v.call(-0.4 + i * 0.1, 1.04, 0), v.call(0, (i * 7) % 11 - 5, 0)).box(Vector3.ZERO, v.call(0.02, 0.24, 0.42), CREAM if i % 3 else Color("e8b8c0")).at()
			m.light(v.call(0, 1.5, 0.3), Color("fff4e0"), 0.6, 2.2)
		"sh_wanted":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.5, 0.03), v.call(2.4, 1.2, 0.04), Color("b8824a"), 13)
			for i in 8: m.at(v.call(-0.88 + (i % 4) * 0.58, 1.78 - (i / 4) * 0.56, 0.06), v.call(0, 0, (i * 5) % 9 - 4)).box(Vector3.ZERO, v.call(0.42, 0.46, 0.01), CREAM if i % 3 else Color("f0e090")).box(v.call(0, 0.04, 0.008), v.call(0.24, 0.2, 0.004), Color("8a8a84") if i != 6 else Color("b8d8e8"), 0, 0.0 if i != 6 else 0.3).at()
		"sh_scale":
			m.size = v.call(1.6, 1.1, 0.8)
			for i in 6: m.box(v.call(-0.45 + (i % 3) * 0.48, 0.2 + (i / 3) * 0.38, 0.04 * (i % 2)), v.call(0.44, 0.34 + (i % 2) * 0.04, 0.5), Color("b88a58").lightened(0.05 * (i % 3))).box(v.call(-0.45 + (i % 3) * 0.48, 0.38 + (i / 3) * 0.38, 0.04 * (i % 2)), v.call(0.08, 0.01, 0.51), Color("e0d0a8"))
			m.box(v.call(0.5, 0.62, 0.3), v.call(0.28, 0.12, 0.01), CREAM).say(v.call(0.5, 0.62, 0.31), Vector3.ZERO, "CLOCK", 0.1, DARK, "bold")
		_: return false
	return true

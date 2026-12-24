class_name EtProps
extends RefCounted
## What's in the places to eat and to go at night, and what's up on their roofs.

const STEEL := Color("a8b0b8")
const DARK := Color("26262c")
const WOOD := Color("7a5234")
const CREAM := Color("f0ece0")
const RED := Color("c8382e")
const CRUST := Color("d89a4a")


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func slice(m: Kit.Mesher, at: Vector3, k: float) -> void: # lying down, the point to the front
	m.at(at, Vector3.ZERO, Vector3.ONE * k)
	m.quad(v(-0.1, 0.03, -0.12), v(0.1, 0.03, -0.12), v(0.005, 0.03, 0.14), v(-0.005, 0.03, 0.14), Color("f0c050")).bar(v(-0.11, 0.03, -0.13), v(0.11, 0.03, -0.13), 0.022, CRUST)
	for q: Array in [[-0.03, -0.07], [0.04, -0.03], [0.0, 0.04]]: m.cyl(v(q[0], 0.03, q[1]), 0.022, 0.022, 0.006, Color("b83428"), 0, 0.0, 7)
	m.at()


static func loaf(m: Kit.Mesher, at: Vector3, i: int) -> void:
	match i % 3:
		0: m.soft(at + v(0, 0.08, 0), v(0.34, 0.17, 0.2), 0.07, Color("b87838"))
		1:
			m.ball(at + v(0, 0.07, 0), v(0.15, 0.1, 0.15), Color("9a5c2c"))
			for x: float in [-0.05, 0.05]: m.box(at + v(x, 0.155, 0), v(0.02, 0.02, 0.16), Color("e8c890"))
		2: m.bar(at + v(-0.2, 0.05, 0), at + v(0.2, 0.05, 0), 0.05, Color("d09a50"))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("et_"): return false
	match kind:
		# ---------------------------------------------------------------- up on the roofs
		"et_pz_top": # a slice, standing on its point
			m.size = Vector3.ZERO
			m.box(v(0, 0.08, 0), v(0.9, 0.16, 0.5), DARK)
			for i in 9:
				var w := 0.14 + i * 0.2
				m.box(v(0, 0.24 + i * 0.2, 0), v(w, 0.21, 0.2), Color("f0bc48"), 0, 0.12)
			m.bar(v(-1.05, 2.1, 0), v(1.05, 2.1, 0), 0.2, CRUST)
			for q: Array in [[-0.45, 1.65], [0.4, 1.5], [-0.05, 1.15], [0.1, 0.7]]: m.at(v(q[0], q[1], 0.1), v(90, 0, 0)).cyl(Vector3.ZERO, 0.17, 0.17, 0.04, Color("c03a2c"), 0, 0.1, 10).at()
			m.light(v(0, 1.4, 1.2), Color("ffd080"), 1.0, 5.0)
		"et_gr_top": # a cup, and the steam's a question mark
			m.size = Vector3.ZERO
			m.cyl(v(0, 0.05, 0), 0.5, 0.75, 1.0, CREAM, 0, 0.05, 16).cyl(v(0, 1.05, 0), 0.68, 0.68, 0.02, Color("3a2418"), 0, 0.0, 16).cyl(v(0, 0.0, 0), 1.0, 0.95, 0.07, CREAM.darkened(0.08), 0, 0.0, 16)
			m.bar(v(0.66, 0.8, 0), v(1.05, 0.72, 0), 0.07, CREAM).bar(v(1.05, 0.72, 0), v(0.95, 0.4, 0), 0.07, CREAM).bar(v(0.95, 0.4, 0), v(0.58, 0.32, 0), 0.07, CREAM)
			m.say(v(0, 1.75, 0.05), Vector3.ZERO, "?", 1.3, Color("fff8e8"), "title").light(v(0, 1.4, 1.2), Color("ffe0b0"), 0.9, 4.5)
		"et_ic_top":
			m.size = Vector3.ZERO
			m.cyl(v(0, 0.0, 0), 0.08, 0.55, 1.2, Color("d8a058"), 12, 0.05, 12).ball(v(0, 1.4, 0), v(0.62, 0.5, 0.6), Color("f4a8c8"), 0, 0.12).ball(v(0, 1.95, 0), v(0.5, 0.42, 0.48), Color("f8f0d8"), 0, 0.12).ball(v(0, 2.36, 0), v(0.13, 0.13, 0.13), RED, 0, 0.2)
			m.light(v(0, 1.8, 1.2), Color("ffd0e4"), 1.0, 5.0)
		"et_ba_top":
			m.size = Vector3.ZERO
			m.soft(v(0, 0.55, 0), v(2.8, 1.0, 0.9), 0.4, Color("b87434"), 0, 0.05)
			for i in 4: m.at(v(-0.9 + i * 0.6, 0.98, 0.1), v(0, 0, 24)).soft(Vector3.ZERO, v(0.14, 0.24, 0.8), 0.06, Color("ecc88c")).at()
		"et_ch_top": # a bowl, with the noodles on their way up
			m.size = Vector3.ZERO
			m.cyl(v(0, 0.0, 0), 0.4, 0.95, 0.7, RED, 0, 0.1, 18).cyl(v(0, 0.7, 0), 0.95, 0.95, 0.06, CREAM, 0, 0.0, 18)
			for i in 6: m.bar(v(-0.25 + i * 0.1, 0.72, 0.1), v(0.2 + i * 0.05, 1.8, 0.05), 0.04, Color("f0d890"), 0, 0.1)
			for x: float in [0.0, 0.22]: m.bar(v(-0.7 + x, 1.72, 0.16), v(1.4, 2.0 + x * 0.6, 0.16), 0.045, WOOD.lightened(0.2))
			m.light(v(0, 1.3, 1.2), Color("ffb080"), 1.0, 5.0)
		"et_so_top": # a tall glass, with a straw in it
			m.size = Vector3.ZERO
			m.cyl(v(0, 0.0, 0), 0.36, 0.52, 1.6, Color("e84a5a"), 0, 0.25, 16).cyl(v(0, 1.6, 0), 0.54, 0.54, 0.1, CREAM, 0, 0.1, 16).ball(v(0, 1.8, 0), v(0.44, 0.24, 0.42), CREAM, 0, 0.12).ball(v(-0.12, 2.06, 0.1), v(0.12, 0.12, 0.12), RED, 0, 0.3)
			for i in 5: m.bar(v(0.16 + i * 0.07, 1.6 + i * 0.2, 0), v(0.23 + i * 0.07, 1.8 + i * 0.2, 0), 0.06, RED if i % 2 else CREAM, 0, 0.1)
			m.light(v(0, 1.4, 1.2), Color("a0f0f8"), 1.0, 5.0)
		"et_br_top": # one glass, on its side, and one drop
			m.size = Vector3.ZERO
			m.box(v(0, 0.06, 0), v(1.6, 0.12, 0.4), DARK).at(v(-0.25, 1.2, 0), v(0, 0, -112)).cyl(v(0, 0.35, 0), 0.12, 0.42, 0.6, Color("f0b050"), 0, 0.5, 14).bar(v(0, -0.3, 0), v(0, 0.35, 0), 0.05, CREAM, 0, 0.2).cyl(v(0, -0.36, 0), 0.32, 0.32, 0.05, CREAM, 0, 0.2, 14).at()
			m.bar(v(-0.3, 0.1, -0.1), v(-0.3, 1.1, -0.1), 0.05, DARK).ball(v(0.72, 0.42, 0), v(0.1, 0.16, 0.1), Color("ffc860"), 0, 1.2).light(v(0.2, 0.9, 1.2), Color("ffb050"), 1.0, 5.0)
		"et_po_top":
			m.size = Vector3.ZERO
			m.box(v(0, 0.08, 0), v(1.0, 0.16, 0.5), DARK).ball(v(0, 1.05, 0), v(0.95, 0.95, 0.6), Color("141418"), 0, 0.0, 10, 18).at(v(0, 1.05, 0.5), v(90, 0, 0)).cyl(Vector3.ZERO, 0.58, 0.54, 0.14, Color.WHITE, 0, 0.35, 18).at().say(v(0, 1.05, 0.67), Vector3.ZERO, "8", 0.95, Color("141418"), "title")
			m.light(v(0, 1.1, 1.6), Color("a0d0ff"), 1.1, 5.5)
		"et_mo_top":
			m.size = Vector3.ZERO
			m.box(v(0, 0.95, 0), v(1.1, 1.9, 0.3), Color("8a1a2a")).box(v(0, 0.95, 0), v(1.22, 2.02, 0.18), Color("ffd070"), 0, 0.9)
			m.ball(v(0, 2.15, 0), v(0.2, 0.2, 0.2), Color("fff0b0"), 0, 1.5).say(v(0, 0.95, 0.17), Vector3.ZERO, "ISH", 0.62, Color("fff0c8"), "title")
		"et_mat": # and a lamp, by every door that opens
			m.size = Vector3.ZERO
			m.box(v(0, 0.02, 0.55), v(0.95, 0.03, 0.6), Color(o.get("c", "6a4a3a")).darkened(0.25), 4).box(v(0, 0.036, 0.55), v(0.75, 0.01, 0.42), Color(o.get("c", "6a4a3a")).lightened(0.35), 4)
			m.box(v(0.78, 1.75, 0.06), v(0.12, 0.3, 0.1), DARK).ball(v(0.78, 1.72, 0.17), v(0.1, 0.13, 0.09), Color("ffe0a0"), 0, 1.8, 6, 9)
		"et_marquee":
			m.size = Vector3.ZERO
			m.box(v(0, 2.36, 0.4), v(7.4, 0.86, 0.9), Color("8a1a2a")).box(v(0, 2.36, 0.86), v(7.1, 0.62, 0.02), Color("fff4d8"), 0, 0.55).say(v(0, 2.36, 0.89), Vector3.ZERO, "THE BIJOU-ISH", 0.52, Color("5a1420"), "title")
			for i in 19:
				for y: float in [1.97, 2.75]: m.ball(v(-3.6 + i * 0.4, y, 0.86), v(0.05, 0.05, 0.05), Color("ffe090"), 0, 2.2, 4, 6)
			for x: float in [-2.0, 2.0]: m.light(v(x, 2.0, 1.6), Color("ffd890"), 1.2, 5.0)
		"et_fa_top": # a very small spoon
			m.size = Vector3.ZERO
			m.box(v(0, 0.05, 0), v(0.7, 0.1, 0.4), Color("2a2a30")).bar(v(0, 0.1, 0), v(0, 0.8, 0), 0.03, Color("e8d8a0"), 0, 0.2).ball(v(0, 0.98, 0), v(0.13, 0.2, 0.05), Color("e8d8a0"), 0, 0.25)
		"et_mt_top":
			m.size = Vector3.ZERO
			m.box(v(0, 1.0, 0), v(4.4, 1.7, 0.2), Color("1e4a48")).box(v(0, 1.0, 0), v(4.52, 1.82, 0.1), Color("6af0d8"), 0, 0.8).say(v(0, 1.38, 0.12), Vector3.ZERO, "THE SECOND WIND", 0.4, Color("ffd8a0"), "title").say(v(0, 0.62, 0.12), Vector3.ZERO, "VACANCY. RELAX.", 0.28, Color("8affd8"))
			m.light(v(0, 1.0, 1.6), Color("80f0e0"), 1.2, 6.0)
		"et_bb_top": # a teapot, on a doily
			m.size = Vector3.ZERO
			for i in 14: m.ball(v(cos(i * TAU / 14) * 1.0, 0.04, sin(i * TAU / 14) * 0.5), v(0.18, 0.03, 0.12), Color.WHITE, 0, 0.1, 4, 7)
			m.ball(v(0, 0.62, 0), v(0.68, 0.58, 0.5), Color("d8a8d0"), 0, 0.06).ball(v(0, 1.2, 0), v(0.12, 0.12, 0.12), Color("8a5a80")).bar(v(0.55, 0.5, 0), v(1.1, 1.0, 0), 0.13, Color("d8a8d0"), 0, 0.06, 8, 0.07)
			m.bar(v(-0.55, 0.9, 0), v(-1.05, 0.85, 0), 0.06, Color("8a5a80")).bar(v(-1.05, 0.85, 0), v(-0.95, 0.4, 0), 0.06, Color("8a5a80")).bar(v(-0.95, 0.4, 0), v(-0.6, 0.35, 0), 0.06, Color("8a5a80"))
			for i in 5: m.ball(v(-0.36 + i * 0.18, 0.66, 0.47 - absf(i - 2) * 0.03), v(0.06, 0.06, 0.03), Color("fff0f8"), 0, 0.1, 4, 6)
		# ---------------------------------------------------------------- in all of them
		"et_menu": # on the wall behind the counter
			m.size = Vector3.ZERO
			var w: float = o.get("w", 2.6)
			m.box(v(0, 1.85, 0.03), v(w, 0.9, 0.05), WOOD).box(v(0, 1.85, 0.06), v(w - 0.14, 0.76, 0.02), Color(o.get("c", "26302a"))).say(v(0, 1.85, 0.08), Vector3.ZERO, o.get("t", "MENU"), 0.46, CREAM, "title")
		# ---------------------------------------------------------------- pizza
		"et_oven":
			m.size = v(2.6, 2.0, 1.3)
			m.box(v(0, 0.45, 0), v(2.6, 0.9, 1.3), Color("9a5a44"), 2).ball(v(0, 0.95, -0.05), v(1.25, 0.95, 0.62), Color("b06a50"), 2, 0.0, 8, 16)
			m.box(v(0, 1.08, 0.45), v(1.0, 0.5, 0.4), Color("5a3a30"), 2).box(v(0, 1.06, 0.66), v(0.78, 0.36, 0.02), Color("ff8a30"), 0, 1.7).bar(v(0.5, 1.8, -0.2), v(0.5, 2.6, -0.2), 0.16, STEEL.darkened(0.3))
			for i in 4: m.cyl(v(-0.28 + i * 0.18, 0.9, 0.67), 0.07, 0.0, 0.2 + (i % 2) * 0.1, Color("ffd060"), 0, 2.2, 5)
			m.light(v(0, 1.1, 1.1), Color("ff9a40"), 1.3, 4.0)
		"et_pies":
			m.size = v(1.6, 1.3, 0.7)
			m.box(v(0, 0.5, 0), v(1.6, 1.0, 0.66), Color("2a5a3a"), 8).box(v(0, 1.02, 0), v(1.64, 0.05, 0.7), CREAM)
			for i in 3: # one whole, two not
				var at := v(-0.52 + i * 0.52, 1.05, 0)
				m.cyl(at, 0.24, 0.24, 0.02, STEEL, 0, 0.0, 14)
				for k in (8 if i == 0 else 5 if i == 1 else 2): m.at(at, v(0, k * 45, 0)).quad(v(-0.085, 0.03, 0.21), v(0.085, 0.03, 0.21), v(0.004, 0.03, 0.0), v(-0.004, 0.03, 0.0), Color("f0bc48")).bar(v(-0.09, 0.03, 0.21), v(0.09, 0.03, 0.21), 0.018, CRUST).cyl(v(0, 0.03, 0.13), 0.025, 0.025, 0.006, Color("b83428"), 0, 0.0, 6).at()
			m.light(v(0, 1.6, 0.4), Color("ffe0a0"), 0.6, 2.5)
		"et_cloth": # checked, along the wall
			m.size = Vector3.ZERO
			for i in 24: for y in 2: m.box(v(-4.6 + i * 0.4, 2.12 - y * 0.2, 0.02), v(0.4, 0.2, 0.02), RED if (i + y) % 2 else CREAM)
		# ---------------------------------------------------------------- coffee
		"et_machine":
			m.size = v(1.2, 1.7, 0.7)
			m.box(v(0, 0.5, 0), v(1.2, 1.0, 0.66), Color("3a5a48")).box(v(0, 1.02, 0), v(1.24, 0.05, 0.7), WOOD, 1).soft(v(0, 1.35, -0.05), v(1.0, 0.55, 0.45), 0.07, STEEL.lightened(0.15)).box(v(0, 1.68, -0.05), v(0.9, 0.06, 0.4), Color("b87a3a")).ball(v(0, 1.8, -0.05), v(0.12, 0.12, 0.12), Color("c88a3a"))
			for x: float in [-0.27, 0.27]: m.bar(v(x, 1.24, 0.18), v(x, 1.24, 0.4), 0.035, DARK).cyl(v(x, 1.05, 0.26), 0.05, 0.065, 0.12, CREAM, 0, 0.0, 8)
			for i in 4: m.ball(v(-0.12 + i * 0.08, 1.46, 0.185), v(0.025, 0.025, 0.02), Color("ffb040") if i % 2 else Color("60e090"), 0, 1.2, 4, 6)
		"et_cups":
			m.size = v(1.6, 1.3, 0.7)
			m.box(v(0, 0.5, 0), v(1.6, 1.0, 0.66), Color("3a5a48")).box(v(0, 1.02, 0), v(1.64, 0.05, 0.7), WOOD, 1)
			for i in 7: m.cyl(v(-0.6 + i * 0.2, 1.05, -0.1 + (i % 2) * 0.22), 0.055, 0.075, 0.2, CREAM, 0, 0.0, 9).cyl(v(-0.6 + i * 0.2, 1.1, -0.1 + (i % 2) * 0.22), 0.064, 0.072, 0.08, Color("b8895a"), 0, 0.0, 9).cyl(v(-0.6 + i * 0.2, 1.25, -0.1 + (i % 2) * 0.22), 0.08, 0.075, 0.025, DARK, 0, 0.0, 9)
		# ---------------------------------------------------------------- ice cream
		"et_tubs":
			m.size = v(3.4, 1.35, 0.85)
			m.box(v(0, 0.42, 0), v(3.4, 0.84, 0.8), Color("f0a8c8"), 9).box(v(0, 0.86, 0), v(3.44, 0.06, 0.84), STEEL.lightened(0.2))
			for i in 10: m.cyl(v(-1.36 + (i % 5) * 0.68, 0.88, -0.2 + (i / 5) * 0.4), 0.17, 0.17, 0.04, Color(["f8f0d0", "6a4028", "b0e8c8", "e8d0a8", "c8b0e8", "d8a868", "f890c0", "c88a48", "f4e070", "4a90f0"][i]), 0, 0.12, 12).ball(v(-1.36 + (i % 5) * 0.68, 0.93, -0.2 + (i / 5) * 0.4), v(0.14, 0.05, 0.13), Color(["f8f0d0", "6a4028", "b0e8c8", "e8d0a8", "c8b0e8", "d8a868", "f890c0", "c88a48", "f4e070", "4a90f0"][i]).lightened(0.1), 0, 0.12, 4, 9)
			m.light(v(0, 1.5, 0.3), Color("f0f4ff"), 0.8, 3.0)
		"et_cones": # stood in a rack
			m.size = v(0.9, 1.2, 0.7)
			m.box(v(0, 0.45, 0), v(0.9, 0.9, 0.66), Color("f0a8c8"), 9).box(v(0, 0.92, 0), v(0.94, 0.05, 0.7), STEEL.lightened(0.2)).box(v(0, 1.1, 0), v(0.8, 0.03, 0.5), STEEL)
			for i in 6: m.cyl(v(-0.27 + (i % 3) * 0.27, 0.96, -0.13 + (i / 3) * 0.26), 0.02, 0.1, 0.3, Color("d8a058"), 12, 0.05, 9)
		"et_bell":
			m.size = Vector3.ZERO
			m.box(v(0, 1.5, 0.02), v(0.5, 0.7, 0.03), Color("3a8a9a")).bar(v(0, 1.65, 0.03), v(0, 1.65, 0.2), 0.02, WOOD).cyl(v(0, 1.4, 0.2), 0.12, 0.05, 0.2, Color("e0b040"), 0, 0.1, 10).ball(v(0, 1.38, 0.2), v(0.035, 0.035, 0.035), DARK)
		# ---------------------------------------------------------------- bread
		"et_loaves":
			m.size = v(2.2, 2.0, 0.5)
			for x: float in [-1.07, 1.07]: m.box(v(x, 1.0, 0), v(0.06, 2.0, 0.5), WOOD, 1)
			for y in 4:
				m.box(v(0, 0.3 + y * 0.48, 0), v(2.1, 0.05, 0.48), WOOD, 1)
				for i in 5: loaf(m, v(-0.8 + i * 0.4, 0.33 + y * 0.48, 0.05), i + y)
		"et_loafcase":
			m.size = v(1.5, 1.3, 0.7)
			m.box(v(0, 0.45, 0), v(1.5, 0.9, 0.66), Color("8a5a34"), 1).box(v(0, 0.92, 0), v(1.54, 0.05, 0.7), WOOD, 1)
			for i in 6: loaf(m, v(-0.5 + (i % 3) * 0.5, 0.95, -0.15 + (i / 3) * 0.3), i)
			m.light(v(0, 1.5, 0.4), Color("ffe0a8"), 0.6, 2.4)
		# ---------------------------------------------------------------- noodles
		"et_wok":
			m.size = v(1.5, 1.3, 0.7)
			m.box(v(0, 0.48, 0), v(1.5, 0.96, 0.66), STEEL.darkened(0.35)).cyl(v(-0.3, 0.97, 0), 0.12, 0.33, 0.16, DARK, 0, 0.0, 14).cyl(v(-0.3, 1.1, 0), 0.28, 0.28, 0.02, Color("f0d890"), 0, 0.1, 12).bar(v(-0.02, 1.1, 0.1), v(0.35, 1.22, 0.24), 0.025, WOOD)
			for i in 3: m.cyl(v(0.48, 0.96 + i * 0.1, 0), 0.17, 0.17, 0.09, Color("d8b070"), 0, 0.0, 12)
		"et_cookies":
			m.size = v(0.9, 1.2, 0.7)
			m.box(v(0, 0.48, 0), v(0.9, 0.96, 0.66), Color("6a1a20"), 1).cyl(v(0, 0.97, 0), 0.16, 0.28, 0.12, CREAM, 0, 0.0, 14)
			for i in 9: m.at(v(sin(i * 2.4) * 0.15, 1.11 + (i % 3) * 0.03, cos(i * 2.4) * 0.14), v(0, i * 47, 20)).ball(Vector3.ZERO, v(0.075, 0.04, 0.045), Color("e0a850"), 0, 0.0, 4, 7).at()
		"et_lantern":
			m.size = Vector3.ZERO
			m.bar(v(0, 0.3, 0), v(0, 0.62, 0), 0.01, DARK).ball(v(0, 0.1, 0), v(0.26, 0.2, 0.26), Color("e8402c"), 0, 0.9).cyl(v(0, 0.28, 0), 0.09, 0.09, 0.04, Color("e0b040")).cyl(v(0, -0.12, 0), 0.09, 0.09, 0.04, Color("e0b040")).bar(v(0, -0.12, 0), v(0, -0.32, 0), 0.02, Color("e0b040"))
			m.light(v(0, 0.0, 0), Color("ff8a50"), 0.7, 3.0)
		# ---------------------------------------------------------------- soda
		"et_taps":
			m.size = v(1.4, 1.6, 0.75)
			m.box(v(0, 0.5, 0), v(1.4, 1.0, 0.66), RED, 5).box(v(0, 1.02, 0), v(1.44, 0.06, 0.74), CREAM).soft(v(0, 1.3, -0.12), v(1.2, 0.5, 0.26), 0.08, STEEL.lightened(0.25))
			for i in 6: m.bar(v(-0.45 + i * 0.18, 1.45, 0.0), v(-0.45 + i * 0.18, 1.45, 0.14), 0.02, STEEL).bar(v(-0.45 + i * 0.18, 1.48, 0.1), v(-0.45 + i * 0.18, 1.68, 0.12), 0.028, Color(EtDay.Soda.COLORS[i]), 0, 0.25)
			m.cyl(v(0.1, 1.05, 0.2), 0.05, 0.07, 0.2, Color("f08a2a"), 0, 0.2, 9).light(v(0, 1.7, 0.6), Color("e0fcff"), 0.7, 2.8)
		"et_straws":
			m.size = Vector3.ZERO
			m.cyl(v(0, 1.05, 0.05), 0.08, 0.09, 0.2, Color("d8eef0"), 0, 0.1, 10)
			for i in 9: m.bar(v(sin(i * 2.4) * 0.03, 1.08, 0.05 + cos(i * 2.4) * 0.03), v(sin(i * 2.4) * 0.09, 1.42, 0.05 + cos(i * 2.4) * 0.08), 0.01, RED if i % 2 else CREAM, 0, 0.0, 4)
		# ---------------------------------------------------------------- the yard
		"et_stand": # the back of it, and a roof over that
			m.size = v(4.4, 2.6, 1.0)
			m.box(v(0, 1.2, -0.35), v(4.4, 2.4, 0.2), Color("a83028"), 9).box(v(0, 0.45, 0.0), v(4.0, 0.9, 0.5), STEEL).box(v(-0.7, 0.92, 0.0), v(1.6, 0.05, 0.46), DARK)
			for i in 6: m.cyl(v(-1.3 + (i % 3) * 0.4, 0.945, -0.1 + (i / 3) * 0.2), 0.08, 0.08, 0.03, Color("6a3a24"), 0, 0.0, 8)
			for i in 3: m.cyl(v(0.8 + i * 0.22, 0.92, 0), 0.05, 0.03, 0.24, [RED, Color("f0c030"), Color("5a9a3a")][i], 0, 0.0, 8)
			for i in 11: m.at(v(-2.0 + i * 0.4, 2.5, 0.05), v(12, 0, 0)).box(Vector3.ZERO, v(0.4, 0.05, 1.0), Color("f0b830") if i % 2 else CREAM).at()
			m.cyl(v(0, 2.55, -0.2), 0.7, 0.75, 0.14, Color("d8943c"), 0, 0.05, 16).cyl(v(0, 2.69, -0.2), 0.82, 0.8, 0.06, Color("6ab04a"), 0, 0.05, 16).cyl(v(0, 2.75, -0.2), 0.74, 0.74, 0.14, Color("6a3420"), 0, 0.0, 16).ball(v(0, 2.9, -0.2), v(0.76, 0.42, 0.76), Color("d8943c"), 0, 0.05, 6, 16)
			m.box(v(0, 1.95, -0.2), v(3.4, 0.5, 0.08), CREAM).say(v(0, 1.95, -0.15), Vector3.ZERO, "BUN INTENDED", 0.36, Color("a83028"), "title").light(v(0, 1.9, 1.2), Color("ffe0a0"), 1.2, 5.0)
		"et_grill":
			m.size = v(3.4, 1.05, 0.7)
			m.box(v(0, 0.5, 0), v(3.4, 1.0, 0.6), Color("a83028"), 9).box(v(0, 1.02, 0), v(3.46, 0.06, 0.74), CREAM)
			for x: float in [-1.0, 0.9]: m.cyl(v(x, 1.05, 0.05), 0.15, 0.15, 0.015, CREAM, 0, 0.0, 12).cyl(v(x, 1.065, 0.05), 0.09, 0.1, 0.04, Color("d8943c"), 0, 0.0, 10).cyl(v(x, 1.105, 0.05), 0.105, 0.105, 0.03, Color("6a3420"), 0, 0.0, 10).ball(v(x, 1.14, 0.05), v(0.1, 0.06, 0.1), Color("d8943c"), 0, 0.0, 4, 9)
		"et_truck":
			m.size = v(5.0, 2.4, 1.9)
			var g := Color("2a8a68")
			m.soft(v(-0.45, 1.3, 0), v(4.0, 1.9, 1.8), 0.1, g).soft(v(2.0, 1.0, 0), v(1.0, 1.3, 1.7), 0.14, g.lightened(0.08)).box(v(2.2, 1.35, 0), v(0.64, 0.5, 1.72), Color("a8d8e8"), 0, 0.15).box(v(2.52, 0.6, 0), v(0.06, 0.2, 1.5), STEEL)
			for x: float in [-1.6, 1.6]: for z: float in [-0.82, 0.82]: m.at(v(x, 0.36, z), v(90, 0, 0)).cyl(v(0, -0.1, 0), 0.36, 0.36, 0.2, DARK, 0, 0.0, 14).cyl(v(0, -0.12, 0), 0.16, 0.16, 0.24, STEEL, 0, 0.0, 10).at()
			m.box(v(-0.5, 1.4, 0.91), v(2.4, 0.8, 0.03), Color("ffe0a0"), 0, 0.5).box(v(-0.5, 0.94, 1.02), v(2.6, 0.06, 0.3), STEEL)
			for i in 7: m.at(v(-1.7 + i * 0.4, 1.98, 1.12), v(24, 0, 0)).box(Vector3.ZERO, v(0.4, 0.04, 0.55), CREAM if i % 2 else Color("e85a3a")).at()
			m.box(v(-0.5, 2.5, 0.2), v(2.6, 0.56, 0.08), Color("e8b830")).say(v(-0.5, 2.5, 0.25), Vector3.ZERO, "JUAN WAY", 0.46, Color("1e4a3a"), "title").box(v(1.15, 2.5, 0.2), v(0.5, 0.12, 0.08), Color("e8b830")).box(v(1.42, 2.5, 0.2), v(0.2, 0.34, 0.08), Color("e8b830"))
			m.light(v(-0.5, 1.6, 1.8), Color("ffe0a0"), 1.2, 5.0)
		"et_taco":
			m.size = v(1.5, 1.05, 0.6)
			m.box(v(0, 0.5, 0), v(1.5, 1.0, 0.54), Color("2a8a68")).box(v(0, 1.02, 0), v(1.56, 0.05, 0.62), WOOD, 1)
			for i in 4: m.at(v(-0.42 + i * 0.28, 1.1, 0), v(90, 0, 90)).cyl(v(0, -0.02, 0), 0.11, 0.11, 0.04, Color("f0c860"), 0, 0.0, 12).at().ball(v(-0.42 + i * 0.28, 1.2, 0), v(0.03, 0.03, 0.08), Color("6ab04a"), 0, 0.0, 4, 6)
		"et_salsas":
			m.size = v(1.6, 1.05, 0.6)
			m.box(v(0, 0.5, 0), v(1.6, 1.0, 0.54), Color("e8b830")).box(v(0, 1.02, 0), v(1.66, 0.05, 0.62), WOOD, 1)
			for i in 7: m.cyl(v(-0.66 + i * 0.22, 1.05, 0), 0.06, 0.09, 0.09, CREAM, 0, 0.0, 9).cyl(v(-0.66 + i * 0.22, 1.13, 0), 0.075, 0.075, 0.015, Color("6ab04a").lerp(Color("ff2010"), i / 6.0), 0, i * 0.2, 9)
		"et_picnic":
			m.size = v(1.8, 0.8, 1.5)
			m.box(v(0, 0.75, 0), v(1.8, 0.06, 0.7), WOOD, 1)
			for z: float in [-0.62, 0.62]: m.box(v(0, 0.44, z), v(1.8, 0.05, 0.26), WOOD, 1)
			for x: float in [-0.6, 0.6]: m.bar(v(x, 0, -0.55), v(x, 0.72, -0.15), 0.04, WOOD.darkened(0.2)).bar(v(x, 0, 0.55), v(x, 0.72, 0.15), 0.04, WOOD.darkened(0.2)).bar(v(x, 0.4, -0.65), v(x, 0.4, 0.65), 0.03, WOOD.darkened(0.2))
			m.cyl(v(0.2, 0.78, 0), 0.03, 0.03, 0.15, RED, 0, 0.0, 7).cyl(v(0.1, 0.78, 0.04), 0.03, 0.03, 0.13, Color("f0c030"), 0, 0.0, 7)
		# ---------------------------------------------------------------- the bar
		"et_shelves":
			m.size = v(6.0, 2.2, 0.4)
			m.box(v(0, 1.1, -0.1), v(6.0, 2.2, 0.1), Color("3a2018"), 1).box(v(0, 1.45, -0.04), v(3.0, 1.0, 0.02), Color("8a9a98"), 0, 0.15).box(v(0, 0.42, 0.02), v(6.0, 0.84, 0.3), Color("4a2a1e"), 1)
			for y in 3:
				m.box(v(0, 0.88 + y * 0.44, 0.04), v(5.9, 0.04, 0.24), WOOD, 1)
				for i in 19:
					if (i * 7 + y * 5) % 6 == 0: continue
					var c := Color(["c87a2a", "3a7a4a", "e8d8b0", "8a2a2a", "4a7aa8", "d8a030"][(i * 5 + y * 3) % 6])
					m.cyl(v(-2.7 + i * 0.3, 0.9 + y * 0.44, 0.05), 0.06, 0.06, 0.2, c, 0, 0.25, 7).cyl(v(-2.7 + i * 0.3, 1.1 + y * 0.44, 0.05), 0.045, 0.02, 0.1, c, 0, 0.25, 6)
			for x: float in [-1.6, 1.6]: m.light(v(x, 1.8, 0.8), Color("ffb060"), 0.8, 3.4)
		"et_bottles": # on the bar
			m.size = Vector3.ZERO
			for i in 3: m.cyl(v(-0.3 + i * 0.2, 1.05, -0.1), 0.045, 0.055, 0.16, Color("e0f0f0"), 0, 0.15, 8)
			m.cyl(v(0.4, 1.05, 0.05), 0.12, 0.14, 0.06, WOOD, 0, 0.0, 10)
			for i in 7: m.ball(v(0.4 + sin(i * 2.4) * 0.07, 1.12, 0.05 + cos(i * 2.4) * 0.07), v(0.03, 0.02, 0.03), Color("d8a860"), 0, 0.0, 4, 5)
		# ---------------------------------------------------------------- the pool hall
		"et_table":
			m.size = v(3.0, 0.9, 1.6)
			var cloth := Color(o.get("cloth", "2a7a5a"))
			m.box(v(0, 0.78, 0), v(2.8, 0.06, 1.4), cloth, 0, 0.06)
			for z: float in [-0.75, 0.75]: m.box(v(0, 0.8, z), v(3.0, 0.16, 0.14), Color("5a3220"), 1)
			for x: float in [-1.45, 1.45]: m.box(v(x, 0.8, 0), v(0.14, 0.16, 1.6), Color("5a3220"), 1)
			m.box(v(0, 0.66, 0), v(2.86, 0.2, 1.46), Color("4a2818"), 1)
			for x: float in [-1.2, 1.2]: for z: float in [-0.5, 0.5]: m.cyl(v(x, 0, z), 0.07, 0.12, 0.58, Color("4a2818"), 0, 0.0, 8)
			for x: float in [-1.36, 0.0, 1.36]: for z: float in [-0.67, 0.67]: m.cyl(v(x, 0.81, z), 0.1, 0.1, 0.012, Color("0c0c0e"), 0, 0.0, 10)
			for i in 7: m.ball(v([0.5, 0.75, 0.68, -0.4, 0.9, -0.8, 0.1][i], 0.85, [0.1, -0.2, 0.3, 0.35, 0.05, -0.1, -0.35][i]), v(0.045, 0.045, 0.045), Color(["f0c030", "3a6ad8", "d83a34", "f4f0e4", "18181c", "f08030", "7a4ab0"][i]), 0, 0.05, 5, 8)
			m.bar(v(-1.3, 0.92, 0.75), v(0.3, 0.92, 0.6), 0.018, Color("d8a860"))
		"et_shade":
			m.size = Vector3.ZERO
			m.box(v(0, 0.1, 0), v(1.7, 0.18, 0.5), Color("2a6a4a"), 0, 0.15).box(v(0, 0.0, 0), v(1.6, 0.03, 0.42), Color("fff0c0"), 0, 1.6)
			for x: float in [-0.7, 0.7]: m.bar(v(x, 0.18, 0), v(x, 0.7, 0), 0.012, Color("c8a040"))
			m.light(v(0, -0.1, 0), Color("ffe8b0"), 1.2, 3.6)
		"et_cues":
			m.size = Vector3.ZERO
			m.box(v(0, 0.95, 0.04), v(1.4, 0.1, 0.08), WOOD, 1).box(v(0, 1.75, 0.04), v(1.4, 0.1, 0.08), WOOD, 1)
			for i in 6: m.bar(v(-0.55 + i * 0.22, 0.7, 0.1), v(-0.55 + i * 0.22 + (0.03 if i % 2 else -0.02), 2.1, 0.08), 0.022, Color(["3a2018", "7a2a2a", "2a3a6a"][i % 3]), 1, 0.0, 6, 0.011)
		# ---------------------------------------------------------------- the restaurant
		"et_podium":
			m.size = v(0.9, 1.2, 0.6)
			m.box(v(0, 0.55, 0), v(0.8, 1.1, 0.5), Color("2a2a30"), 1).at(v(0, 1.14, 0.02), v(18, 0, 0)).box(Vector3.ZERO, v(0.9, 0.05, 0.6), Color("3a3a42")).box(v(0, 0.04, 0), v(0.62, 0.04, 0.44), CREAM).at().box(v(0, 0.75, 0.26), v(0.3, 0.3, 0.02), Color("e8d8a0"))
			m.bar(v(0.34, 1.16, -0.1), v(0.34, 1.5, -0.1), 0.012, Color("e8d8a0")).cyl(v(0.34, 1.46, -0.04), 0.09, 0.05, 0.09, Color("fff0c8"), 0, 1.0, 8).light(v(0.2, 1.6, 0.3), Color("fff0c8"), 0.7, 2.6)
		# ---------------------------------------------------------------- the motel, and the bed and breakfast
		"et_cards":
			m.size = v(0.6, 1.6, 0.6)
			m.cyl(v(0, 0, 0), 0.25, 0.25, 0.04, DARK, 0, 0.0, 12).bar(v(0, 0, 0), v(0, 1.6, 0), 0.02, STEEL)
			for y in 4: for k in 4: m.at(v(0, 0.55 + y * 0.28, 0), v(0, k * 90 + 20, 0)).box(v(0, 0, 0.18), v(0.26, 0.2, 0.012), Color.from_hsv(fmod((y * 4 + k) * 0.17, 1.0), 0.4, 0.85)).box(v(0, -0.03, 0.188), v(0.24, 0.1, 0.006), Color("5a8a5a")).at()
		"et_tea":
			m.size = v(1.2, 1.1, 1.2)
			m.cyl(v(0, 0.68, 0), 0.56, 0.56, 0.05, WOOD, 1, 0.0, 18).cyl(v(0, 0, 0), 0.08, 0.06, 0.68, WOOD).cyl(v(0, 0.73, 0), 0.46, 0.46, 0.008, Color.WHITE, 0, 0.0, 18)
			for i in 16: m.ball(v(cos(i * TAU / 16) * 0.46, 0.735, sin(i * TAU / 16) * 0.46), v(0.06, 0.008, 0.06), Color.WHITE, 0, 0.0, 3, 6)
			m.ball(v(-0.12, 0.86, -0.08), v(0.15, 0.12, 0.13), Color("d8a8d0")).bar(v(0.0, 0.86, -0.08), v(0.12, 0.96, -0.08), 0.03, Color("d8a8d0")).ball(v(-0.12, 0.99, -0.08), v(0.03, 0.03, 0.03), Color("8a5a80"))
			for q: Array in [[0.24, 0.12], [-0.22, 0.24]]: m.cyl(v(q[0], 0.74, q[1]), 0.09, 0.09, 0.012, CREAM, 0, 0.0, 10).cyl(v(q[0], 0.75, q[1]), 0.035, 0.055, 0.07, CREAM, 0, 0.0, 9)
		"et_doilies": # all along the wall
			m.size = Vector3.ZERO
			for i in 18:
				var at := v(-2.2 + (i % 9) * 0.55, 1.95 - (i / 9) * 0.55 - (i % 2) * 0.12, 0.02)
				var r := 0.2 + (i * 7 % 4) * 0.02
				m.at(at, v(90, 0, 0)).cyl(Vector3.ZERO, r, r, 0.012, Color.WHITE, 0, 0.05, 12).cyl(v(0, 0.013, 0), r * 0.55, r * 0.55, 0.004, Color("d8b0d0"), 0, 0.0, 8).cyl(v(0, 0.018, 0), r * 0.35, r * 0.35, 0.004, Color.WHITE, 0, 0.05, 6).at()
				for k in 12: # the points, flat: there are 216 of them
					var c := at + v(cos(k * TAU / 12) * r, sin(k * TAU / 12) * r, 0.006)
					m.quad(c + v(-0.045, 0, 0), c + v(0, -0.045, 0), c + v(0.045, 0, 0), c + v(0, 0.045, 0), Color.WHITE, 0, 0.05)
		_: return false
	return true

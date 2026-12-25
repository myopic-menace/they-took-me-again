class_name SvProps
extends RefCounted
## What's in the services, and what's on their roofs.

const STEEL := Color("a8b0b8")
const DARK := Color("26262c")
const WOOD := Color("8a6240")
const CREAM := Color("f0ece0")
const RED := Color("c83a34")


static func paper(m: Kit.Mesher, at: Vector3, turn: float, c := CREAM) -> void: m.at(at, Vector3(0, turn, 0)).box(Vector3.ZERO, Vector3(0.22, 0.008, 0.3), c).at()


## A pair of glasses, facing out.
static func glasses(m: Kit.Mesher, at: Vector3, k: float, c: Color, n := 14) -> void:
	for x: float in [-0.5, 0.5]:
		for i in n:
			var a := Vector3(cos(i * TAU / n), sin(i * TAU / n), 0) * 0.4
			var b := Vector3(cos((i + 1) * TAU / n), sin((i + 1) * TAU / n), 0) * 0.4
			m.bar(at + (Vector3(x, 0, 0) + a) * k, at + (Vector3(x, 0, 0) + b) * k, 0.055 * k, c, 0, 0.05, 6 if n > 8 else 3)
		m.bar(at + Vector3(x * 1.8, 0.06, 0) * k, at + Vector3(x * 1.9, 0.02, -0.8) * k, 0.045 * k, c, 0, 0.0, 5)
	m.bar(at + Vector3(-0.12, 0.08, 0) * k, at + Vector3(0.12, 0.08, 0) * k, 0.05 * k, c, 0, 0.05, 5)


static func tooth(m: Kit.Mesher, at: Vector3, k: float) -> void:
	var c := Color("fbfaf4")
	m.soft(at + Vector3(0, 0.75, 0) * k, Vector3(0.95, 0.72, 0.6) * k, 0.2 * k, c, 0, 0.12)
	for x: float in [-0.27, 0.27]:
		m.ball(at + Vector3(x, 1.06, 0) * k, Vector3(0.25, 0.17, 0.27) * k, c, 0, 0.12)
		m.bar(at + Vector3(x, 0.5, 0) * k, at + Vector3(x * 1.05, 0.04, 0) * k, 0.2 * k, c, 0, 0.12, 9, 0.08 * k)
		m.ball(at + Vector3(x * 0.72, 0.85, 0.3) * k, Vector3(0.05, 0.075, 0.03) * k, DARK, 0, 0.0, 5, 8)
	for i in 7:
		var a := PI + (i + 0.5) * PI / 7
		m.ball(at + Vector3(cos(a) * 0.2, 0.7 + sin(a) * 0.12, 0.305) * k, Vector3(0.045, 0.025, 0.02) * k, DARK, 0, 0.0, 4, 6)


static func heart(m: Kit.Mesher, at: Vector3, k: float, c: Color, deep := 0.12) -> void:
	m.at(at, Vector3(0, 0, 45)).box(Vector3.ZERO, Vector3(0.62, 0.62, deep) * k, c, 0, 0.12).at()
	for x: float in [-1.0, 1.0]: m.at(at + Vector3(x * 0.22, 0.22, -deep / 2) * k, Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.31 * k, 0.31 * k, deep * k, c, 0, 0.12, 16).at()


## What's on the lot at Runs Mostly: color, how tall it is on top, and what's painted on the windshield.
const UNSOLD := [["6a5038", 0.5, "$90"], ["c8b050", 0.72, ""], ["4a6a9a", 0.46, "AS IS"], ["8a8a88", 0.5, ""], ["7a3a6a", 0.8, "WAS"], ["3a6a4a", 0.46, ""], ["d8d0b8", 0.6, ""], ["a85a2a", 0.5, "WHY NOT"]]


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		# ---------------------------------------------------------------- up on the roofs
		"sv_ey_top":
			m.size = Vector3.ZERO
			glasses(m, v.call(0, 0.85, 0), 1.45, Color("e8b030"))
			for x: float in [-0.72, 0.72]: m.at(v.call(x, 0.85, -0.02), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.54, 0.54, 0.02, Color("bfe8f4"), 0, 0.3, 16).at()
			m.light(v.call(0, 1.0, 1.0), Color("c0ecff"), 0.7, 4.5)
		"sv_nw_top": # rolled up, with a rubber band on it
			m.size = Vector3.ZERO
			m.at(v.call(0, 0.55, 0), v.call(0, 14, 0)).bar(v.call(-1.7, 0, 0), v.call(1.7, 0, 0), 0.46, CREAM, 0, 0.0, 16).bar(v.call(-0.1, 0, 0), v.call(0.1, 0, 0), 0.49, RED, 0, 0.0, 16)
			for x: float in [-1.71, 1.71]: for i in 3: m.bar(v.call(x, 0, 0), v.call(x + signf(x) * 0.01 * (i + 1), 0, 0), 0.36 - i * 0.12, [Color("b8b0a0"), CREAM, DARK][i], 0, 0.0, 14)
			m.at()
			m.say(v.call(-0.95, 0.62, 0.72), v.call(0, 14, 0), "NEWS", 0.4, DARK, "black").say(v.call(0.95, 0.62, 0.24), v.call(0, 14, 0), "NEWS", 0.4, DARK, "black")
		"sv_vt_top": # a paw, waving
			m.size = Vector3.ZERO
			m.soft(v.call(0, 0.75, 0), v.call(1.15, 0.9, 0.36), 0.17, Color("d8924a"), 15)
			m.ball(v.call(0, 0.68, 0.17), v.call(0.32, 0.25, 0.08), Color("3a2a28"))
			for i in 4:
				var a := PI * (0.2 + i * 0.2)
				m.ball(v.call(cos(a) * 0.66, 1.0 + sin(a) * 0.42, 0), v.call(0.23, 0.27, 0.18), Color("d8924a"), 15).ball(v.call(cos(a) * 0.66, 1.02 + sin(a) * 0.42, 0.15), v.call(0.12, 0.15, 0.06), Color("3a2a28"))
			m.box(v.call(0, 0.16, 0), v.call(0.6, 0.32, 0.3), WOOD, 1)
		"sv_tm_top": # it's got all its hands, and they've been told to wait
			m.size = Vector3.ZERO
			m.at(v.call(0, 1.0, -0.1), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.88, 0.88, 0.2, Color("5a4a8a"), 0, 0.0, 22).cyl(v.call(0, 0.2, 0), 0.76, 0.76, 0.02, CREAM, 0, 0.25, 22).at()
			for i in 12: m.at(v.call(sin(i * TAU / 12) * 0.62, 1.0 + cos(i * TAU / 12) * 0.62, 0.14), v.call(0, 0, -i * 30)).box(Vector3.ZERO, v.call(0.05, 0.14, 0.02), DARK).at()
			m.bar(v.call(0, 1.0, 0.16), v.call(0.32, 1.22, 0.16), 0.04, DARK).bar(v.call(0, 1.0, 0.16), v.call(0, 1.52, 0.16), 0.03, DARK).ball(v.call(0, 1.0, 0.17), v.call(0.07, 0.07, 0.04), RED)
			m.box(v.call(0, 0.08, 0), v.call(0.9, 0.16, 0.36), DARK)
		"sv_dn_top":
			m.size = Vector3.ZERO
			tooth(m, v.call(0, 0.0, 0), 1.45)
			m.light(v.call(0, 1.2, 1.2), Color("e8fff8"), 0.8, 4.5)
		"sv_fu_top": # only a lamp
			m.size = Vector3.ZERO
			m.bar(v.call(0, 0, 0), v.call(0, 0.4, 0), 0.05, DARK).box(v.call(0, 0.42, 0), v.call(0.36, 0.05, 0.36), DARK).box(v.call(0, 0.68, 0), v.call(0.24, 0.44, 0.24), Color("ffd898"), 0, 1.0).cyl(v.call(0, 0.9, 0), 0.26, 0.03, 0.22, DARK, 0, 0.0, 4)
			for x: float in [-0.15, 0.15]: for z: float in [-0.15, 0.15]: m.bar(v.call(x, 0.42, z), v.call(x, 0.92, z), 0.018, DARK, 0, 0.0, 4)
			m.light(v.call(0, 0.7, 0.5), Color("ffd090"), 1.0, 4.5)
		"sv_tt_top":
			m.size = Vector3.ZERO
			heart(m, v.call(0, 0.95, 0), 1.5, Color("e03a4a"))
			m.at(v.call(0, 0.86, 0.16), v.call(0, 0, 8)).box(Vector3.ZERO, v.call(2.2, 0.42, 0.06), CREAM).say(v.call(0, 0.0, 0.045), Vector3.ZERO, "MOTHER", 0.38, DARK, "title").at()
			m.light(v.call(0, 1.0, 1.2), Color("ff90a0"), 0.9, 4.5)
		"sv_us_top":
			m.size = Vector3.ZERO
			for i in 5: m.at(v.call(0, 0.62, 0), v.call(0, 0, i * 36)).box(Vector3.ZERO, v.call(1.24, 0.24, 0.1), Color("f0c040"), 0, 0.2).at()
			m.say(v.call(0, 0.64, 0.07), Vector3.ZERO, "WOW", 0.36, RED, "title")
		"sv_cw_top": # bubbles
			m.size = Vector3.ZERO
			for i in 13:
				var r := 0.16 + (i * 7 % 5) * 0.075
				m.ball(v.call(-2.2 + i * 0.36, r + (i * 5 % 4) * 0.16, sin(i * 2.1) * 0.12), Vector3(r, r, r), [Color("e8f8ff"), Color("b8e8f8"), Color("f0d8f0")][i % 3], 0, 0.12, 7, 12).ball(v.call(-2.2 + i * 0.36 - r * 0.35, r * 1.4 + (i * 5 % 4) * 0.16, sin(i * 2.1) * 0.12 + r * 0.8), Vector3(r, r, r) * 0.16, Color.WHITE, 0, 0.5, 4, 6)
		"sv_st_top": # a box, with a box on it
			m.size = Vector3.ZERO
			for q: Array in [[-0.5, 0.45, 1.1, 0.9, 0], [0.62, 0.35, 0.9, 0.7, 9], [-0.4, 1.2, 0.8, 0.6, -7]]:
				m.at(v.call(q[0], q[1], 0), v.call(0, q[4], 0)).box(Vector3.ZERO, v.call(q[2], q[3], 0.7), Color("c89a60"), 9).box(v.call(0, 0, 0.352), v.call(q[2], 0.1, 0.01), Color("e8d0a0")).at()
		"sv_br_top": # scissors. They're open, which is more than can be said for the shop
			m.size = Vector3.ZERO
			for x: float in [-1.0, 1.0]:
				m.bar(v.call(0, 0.8, 0.02 * x), v.call(x * 0.62, 1.75, 0.02 * x), 0.09, STEEL.lightened(0.1), 0, 0.0, 6, 0.01).bar(v.call(0, 0.8, 0.02 * x), v.call(-x * -0.3, 0.45, 0.02 * x), 0.06, RED)
				for i in 10: m.bar(v.call(x * 0.42 + cos(i * TAU / 10) * 0.25, 0.3 + sin(i * TAU / 10) * 0.25, 0), v.call(x * 0.42 + cos((i + 1) * TAU / 10) * 0.25, 0.3 + sin((i + 1) * TAU / 10) * 0.25, 0), 0.06, RED, 0, 0.0, 6)
			m.ball(v.call(0, 0.8, 0.08), v.call(0.07, 0.07, 0.04), DARK)
		"sv_ra_top": # a mast, for show
			m.size = Vector3.ZERO
			for x: float in [-0.4, 0.4]: m.bar(v.call(x, 0, 0), v.call(0, 1.9, 0), 0.035, STEEL)
			for i in 4: m.bar(v.call(-0.4 + i * 0.09, i * 0.42 + 0.1, 0), v.call(0.32 - i * 0.09, i * 0.42 + 0.42, 0), 0.022, STEEL)
			m.ball(v.call(0, 1.95, 0), v.call(0.09, 0.09, 0.09), Color("ff5a3a"), 0, 1.8)
			for i in 3: for x: float in [-1.0, 1.0]: for k in 5:
				var a := (k - 2.5) * 0.26
				var b := (k - 1.5) * 0.26
				var r := 0.32 + i * 0.22
				m.bar(v.call(x * cos(a) * r, 1.95 + sin(a) * r, 0), v.call(x * cos(b) * r, 1.95 + sin(b) * r, 0), 0.03, Color("ffe08a"), 0, 0.7, 5)
		# ---------------------------------------------------------------- the eye doctor
		"sv_chart":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.5, 0.03), v.call(1.1, 1.6, 0.05), Color("fbfaf4"), 0, 0.35).say(v.call(0, 2.02, 0.065), Vector3.ZERO, "E", 0.42, DARK, "bold").say(v.call(0, 1.66, 0.065), Vector3.ZERO, "F P", 0.28, DARK, "bold").say(v.call(0, 1.4, 0.065), Vector3.ZERO, "T O Z", 0.2, DARK, "bold").say(v.call(0, 1.18, 0.065), Vector3.ZERO, "L P E D", 0.14, DARK, "bold").say(v.call(0, 1.0, 0.065), Vector3.ZERO, "MADE IN AKRON", 0.08, DARK, "bold")
			m.light(v.call(0, 1.6, 0.6), Color("f4faff"), 0.6, 2.5)
		"sv_chair": # the chair, and the thing with all the lenses
			m.size = v.call(1.3, 1.9, 1.1)
			m.cyl(Vector3.ZERO, 0.36, 0.32, 0.07, DARK, 0, 0.0, 14).cyl(v.call(0, 0.05, 0), 0.09, 0.09, 0.4, STEEL).soft(v.call(0, 0.52, 0), v.call(0.72, 0.18, 0.66), 0.07, Color("3a6a7a")).soft(v.call(0, 0.98, -0.3), v.call(0.68, 0.85, 0.15), 0.06, Color("3a6a7a"))
			m.bar(v.call(0.58, 0, -0.1), v.call(0.58, 1.75, -0.1), 0.05, STEEL).bar(v.call(0.58, 1.7, -0.1), v.call(0.1, 1.5, 0.3), 0.04, STEEL)
			for x: float in [-0.16, 0.16]: m.at(v.call(x, 1.42, 0.3), v.call(90, 0, 0)).cyl(v.call(0, -0.06, 0), 0.17, 0.17, 0.12, DARK, 0, 0.0, 12).cyl(v.call(0, 0.06, 0), 0.08, 0.08, 0.02, Color("8ad8f0"), 0, 0.7, 10).at()
		"sv_frames":
			m.size = v.call(2.2, 1.8, 0.4)
			m.box(v.call(0, 0.95, -0.14), v.call(2.2, 1.8, 0.06), Color("e8e4d8")).box(v.call(0, 0.05, 0), v.call(2.2, 0.1, 0.36), WOOD, 1)
			for y in 3:
				m.box(v.call(0, 0.42 + y * 0.52, 0), v.call(2.1, 0.03, 0.26), WOOD, 1)
				for i in 4: # heads with nothing on them but glasses
					var at: Vector3 = v.call(-0.78 + i * 0.52, 0.6 + y * 0.52, 0.0)
					m.ball(at, v.call(0.12, 0.16, 0.12), Color("d8d0c4"), 0, 0.0, 4, 7)
					glasses(m, at + v.call(0, 0.03, 0.125), 0.13, Color.from_hsv(fmod(i * 0.27 + y * 0.4, 1.0), 0.6, 0.45), 8)
		"sv_bigeye":
			m.size = v.call(0.7, 1.4, 0.6)
			m.box(v.call(0, 0.4, 0), v.call(0.66, 0.8, 0.56), Color("5a8aa0"), 9).cyl(v.call(0, 0.8, 0), 0.2, 0.12, 0.08, DARK)
			m.ball(v.call(0, 1.12, 0), v.call(0.28, 0.28, 0.28), Color("fbfaf4"), 0, 0.1, 9, 16).at(v.call(0, 1.12, 0.25), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.14, 0.12, 0.03, Color("4a9ab8"), 0, 0.1, 14).cyl(v.call(0, 0.025, 0), 0.065, 0.065, 0.02, DARK, 0, 0.0, 12).at().ball(v.call(-0.05, 1.18, 0.29), v.call(0.022, 0.022, 0.01), Color.WHITE, 0, 0.6, 4, 6)
		# ---------------------------------------------------------------- the newspaper
		"sv_press":
			m.size = v.call(3.4, 1.7, 1.3)
			m.box(v.call(0, 0.3, 0), v.call(3.3, 0.6, 1.2), Color("3a4a44"), 13)
			for x: float in [-1.6, 1.6]: m.box(v.call(x, 0.9, 0), v.call(0.14, 1.5, 1.2), Color("2e3a36"))
			for i in 4: m.bar(v.call(-1.52, 0.86 + (i % 2) * 0.44, -0.34 + i * 0.24), v.call(1.52, 0.86 + (i % 2) * 0.44, -0.34 + i * 0.24), 0.18, STEEL.darkened(0.1 * (i % 2)), 0, 0.0, 12)
			m.at(v.call(0, 1.12, 0.2), v.call(-28, 0, 0)).box(Vector3.ZERO, v.call(2.6, 0.02, 0.9), CREAM).at()
			for i in 5: m.box(v.call(-1.0 + i * 0.5, 1.16, 0.28), v.call(0.36, 0.01, 0.06), Color("6a6458"))
			m.bar(v.call(1.74, 0.9, 0.2), v.call(1.74, 1.4, 0.4), 0.03, RED).ball(v.call(1.74, 1.42, 0.41), v.call(0.07, 0.07, 0.07), RED).box(v.call(1.1, 0.4, 0.61), v.call(0.5, 0.16, 0.02), Color("e8c040")).say(v.call(1.1, 0.4, 0.625), Vector3.ZERO, "DON'T", 0.13, DARK, "bold")
		"sv_copy":
			m.size = v.call(1.8, 1.1, 0.9)
			m.box(v.call(0, 0.74, 0), v.call(1.8, 0.06, 0.9), WOOD, 1)
			for x: float in [-0.65, 0.65]: m.box(v.call(x, 0.36, 0), v.call(0.42, 0.72, 0.8), WOOD.darkened(0.15), 1)
			m.soft(v.call(-0.2, 0.86, 0.0), v.call(0.46, 0.18, 0.42), 0.04, Color("2e4a44")).at(v.call(-0.2, 1.05, -0.12), v.call(-12, 0, 0)).box(Vector3.ZERO, v.call(0.3, 0.32, 0.01), CREAM).at() # a typewriter
			for i in 8: m.box(v.call(-0.34 + (i % 4) * 0.09, 0.96, 0.08 + (i / 4) * 0.07), v.call(0.05, 0.02, 0.04), CREAM)
			for i in 7: paper(m, v.call(0.42 + sin(i * 2.0) * 0.14, 0.78 + i * 0.009, cos(i * 1.3) * 0.16), i * 37)
			m.cyl(v.call(0.76, 0.77, -0.28), 0.05, 0.05, 0.12, RED).bar(v.call(0.76, 0.85, -0.28), v.call(0.8, 1.05, -0.3), 0.012, Color("e8c040"))
		"sv_ads":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.45, 0.02), v.call(1.9, 1.15, 0.05), Color("b08850"), 15)
			for i in 14: m.at(v.call(-0.76 + (i % 5) * 0.38, 1.8 - (i / 5) * 0.36, 0.055), v.call(0, 0, (i * 5) % 11 - 5)).box(Vector3.ZERO, v.call(0.3, 0.26, 0.008), [CREAM, Color("f0e0a0"), Color("d8e8f0")][i % 3]).box(v.call(0, 0.03, 0.006), v.call(0.2, 0.02, 0.003), Color("6a6458")).box(v.call(-0.02, -0.03, 0.006), v.call(0.16, 0.02, 0.003), Color("6a6458")).ball(v.call(0, 0.11, 0.01), v.call(0.02, 0.02, 0.02), RED, 0, 0.0, 4, 6).at()
		"sv_backs":
			m.size = v.call(1.7, 0.95, 0.6)
			for i in 3: for y in 6 - i * 2: m.at(v.call(-0.54 + i * 0.54, 0.08 + y * 0.15, 0), v.call(0, (y * 7 + i * 4) % 9 - 4, 0)).box(Vector3.ZERO, v.call(0.46, 0.13, 0.5), CREAM.darkened(0.04 * ((y + i) % 4))).box(v.call(0, 0, 0), v.call(0.47, 0.03, 0.51), Color("8a7a5a")).at()
		# ---------------------------------------------------------------- the vet
		"sv_table":
			m.size = v.call(1.7, 1.0, 0.8)
			m.box(v.call(0, 0.86, 0), v.call(1.7, 0.06, 0.8), STEEL.lightened(0.15)).box(v.call(0, 0.91, 0), v.call(1.3, 0.05, 0.6), Color("7ac0b0"), 15).cyl(Vector3.ZERO, 0.32, 0.22, 0.1, DARK).cyl(v.call(0, 0.1, 0), 0.1, 0.1, 0.74, STEEL)
			m.ball(v.call(-0.2, 1.0, 0), v.call(0.26, 0.15, 0.17), Color("c8925a"), 6).ball(v.call(-0.45, 1.1, 0.03), v.call(0.12, 0.12, 0.12), Color("d8a468"), 6).bar(v.call(0.04, 1.0, 0), v.call(0.24, 1.16, 0.02), 0.035, Color("c8925a"))
			for z: float in [-0.08, 0.12]: m.ball(v.call(-0.47, 1.17, z), v.call(0.04, 0.07, 0.03), Color("7a5030"), 0, 0.0, 4, 6)
		"sv_vtwait":
			m.size = v.call(2.6, 1.1, 0.7)
			m.box(v.call(0, 0.42, 0), v.call(2.6, 0.07, 0.6), WOOD, 1)
			for x: float in [-1.1, 0.0, 1.1]: m.box(v.call(x, 0.2, 0), v.call(0.08, 0.4, 0.5), WOOD.darkened(0.2), 1)
			for i in 3:
				var at: Vector3 = v.call(-0.82 + i * 0.82, 0.72, 0)
				m.soft(at, v.call(0.62, 0.5, 0.52), 0.06, [Color("8a9ab8"), Color("c89a60"), Color("c87a8a")][i]).box(at + v.call(0, -0.02, 0.262), v.call(0.36, 0.3, 0.01), DARK)
				for k in 5: m.bar(at + v.call(-0.14 + k * 0.07, -0.16, 0.275), at + v.call(-0.14 + k * 0.07, 0.13, 0.275), 0.01, STEEL, 0, 0.0, 4)
				for x: float in [-0.05, 0.05]: m.ball(at + v.call(x + 0.04 * (i - 1), 0.02 * i, 0.266), v.call(0.022, 0.028, 0.006), Color("e8e060"), 0, 0.8, 4, 6)
				m.bar(at + v.call(-0.12, 0.29, 0), at + v.call(0.12, 0.29, 0), 0.025, DARK)
		"sv_scale":
			m.size = v.call(1.1, 1.4, 0.9)
			m.box(v.call(0, 0.07, 0.1), v.call(1.05, 0.12, 0.7), STEEL.darkened(0.2), 13).bar(v.call(0, 0.1, -0.35), v.call(0, 1.05, -0.35), 0.05, STEEL)
			m.at(v.call(0, 1.18, -0.36), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.27, 0.27, 0.1, RED, 0, 0.0, 16).cyl(v.call(0, 0.1, 0), 0.22, 0.22, 0.01, CREAM, 0, 0.2, 16).at().bar(v.call(0, 1.18, -0.24), v.call(0.12, 1.3, -0.24), 0.015, DARK)
		# ---------------------------------------------------------------- the temp agency
		"sv_slips":
			m.size = v.call(3.2, 2.0, 0.35)
			m.box(v.call(0, 1.25, -0.08), v.call(3.2, 1.5, 0.06), Color("5a4a8a")).box(v.call(0, 0.25, 0), v.call(3.2, 0.5, 0.3), WOOD, 1)
			for y in 4: for i in 11:
				if (i * 5 + y * 3) % 7 == 0: continue
				m.at(v.call(-1.42 + i * 0.284, 0.72 + y * 0.35, -0.03), v.call(0, 0, (i * 3 + y * 5) % 7 - 3)).box(Vector3.ZERO, v.call(0.22, 0.28, 0.008), [CREAM, Color("a8c8e8"), Color("f0b8c8")][(i * 2 + y) % 3]).box(v.call(0, 0.05, 0.006), v.call(0.14, 0.02, 0.003), Color("6a6470")).at()
			m.light(v.call(0, 1.6, 0.7), Color("f0ecff"), 0.6, 3.0)
		"sv_tmwall":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.5, 0.03), v.call(0.8, 0.95, 0.05), Color("d8b050")).box(v.call(0, 1.5, 0.06), v.call(0.62, 0.76, 0.02), Color("a8c8d8"), 0, 0.3)
			m.at(v.call(0.06, 1.56, 0.074), v.call(0, 0, -34)).box(Vector3.ZERO, v.call(0.07, 0.62, 0.004), Color("e4f2f8"), 0, 0.5).at().box(v.call(0, 0.94, 0.03), v.call(0.8, 0.14, 0.04), CREAM).say(v.call(0, 0.94, 0.055), Vector3.ZERO, "THIS MONTH", 0.1, DARK, "bold")
		"sv_tmchairs": # they've never met
			m.size = v.call(2.9, 1.0, 0.6)
			for i in 4:
				var x := -1.1 + i * 0.73
				var c: Color = [Color("c8783a"), Color("4a7a8a"), Color("a8a040"), Color("8a4a6a")][i]
				var h: float = [0.42, 0.5, 0.36, 0.46][i]
				for a: float in [-0.2, 0.2]: for z: float in [-0.18, 0.18]: m.bar(v.call(x + a, 0, z), v.call(x + a * 0.9, h, z), 0.025, STEEL if i % 2 else WOOD, 0, 0.0, 5)
				m.soft(v.call(x, h + 0.04, 0), v.call(0.5, 0.09, 0.48), 0.03, c, 15 if i % 2 else 0).soft(v.call(x, h + 0.34, -0.2), v.call(0.46, [0.4, 0.5, 0.36, 0.3][i], 0.07), 0.03, c, 15 if i % 2 else 0)
		# ---------------------------------------------------------------- the dentist
		"sv_brushes":
			m.size = v.call(0.6, 1.3, 0.5)
			m.box(v.call(0, 0.42, 0), v.call(0.56, 0.84, 0.46), Color("3a7a8a"), 9).cyl(v.call(0, 0.84, 0), 0.2, 0.17, 0.2, CREAM, 0, 0.0, 12)
			for i in 7:
				var a := i * 0.9
				var top: Vector3 = v.call(cos(a) * 0.2, 1.24 + (i % 3) * 0.05, sin(a) * 0.14)
				m.bar(v.call(cos(a) * 0.08, 0.9, sin(a) * 0.08), top, 0.018, Color.from_hsv(i * 0.143, 0.6, 0.9), 0, 0.0, 5).box(top + v.call(0, 0.03, 0.03), v.call(0.035, 0.1, 0.05), Color.WHITE)
			m.box(v.call(0, 0.55, 0.235), v.call(0.42, 0.2, 0.01), CREAM).say(v.call(0, 0.55, 0.245), Vector3.ZERO, "FREE", 0.16, RED, "bold")
		"sv_dntooth":
			m.size = v.call(0.9, 1.1, 0.6)
			tooth(m, Vector3.ZERO, 0.9)
		# ---------------------------------------------------------------- the funeral home
		"sv_organ":
			m.size = v.call(1.7, 1.6, 0.8)
			m.box(v.call(0, 0.55, -0.1), v.call(1.6, 1.1, 0.5), WOOD.darkened(0.25), 17).box(v.call(0, 0.72, 0.24), v.call(1.4, 0.07, 0.3), WOOD.darkened(0.1), 17)
			for r in 2: for i in 18: m.box(v.call(-0.6 + i * 0.07, 0.78 + r * 0.07, 0.3 - r * 0.13), v.call(0.06, 0.03, 0.12), CREAM if (i * 3 + r) % 5 else DARK)
			for i in 9: m.cyl(v.call(-0.64 + i * 0.16, 1.1, -0.18), 0.055, 0.055, 0.62 - absf(i - 4) * 0.09, Color("d8b868"), 0, 0.0, 9)
		"sv_lilies":
			m.size = v.call(0.5, 1.3, 0.5)
			m.cyl(Vector3.ZERO, 0.2, 0.16, 0.62, Color("6a6488"), 0, 0.0, 12).cyl(v.call(0, 0.62, 0), 0.11, 0.17, 0.16, Color("6a6488"), 0, 0.0, 12)
			for i in 7:
				var top: Vector3 = v.call(cos(i * 0.9) * 0.24, 1.08 + (i % 3) * 0.08, sin(i * 0.9) * 0.2)
				m.bar(v.call(0, 0.7, 0), top, 0.014, Color("4a7a4a"), 0, 0.0, 4).cyl(top - v.call(0, 0.05, 0), 0.02, 0.095, 0.13, Color("fbf4f0"), 0, 0.08, 6).ball(top + v.call(0, 0.08, 0), v.call(0.022, 0.03, 0.022), Color("e8b040"), 0, 0.1, 4, 5)
		"sv_book":
			m.size = v.call(0.7, 1.2, 0.6)
			m.box(v.call(0, 0.05, 0), v.call(0.5, 0.1, 0.45), WOOD.darkened(0.2), 17).box(v.call(0, 0.5, 0), v.call(0.12, 0.9, 0.12), WOOD.darkened(0.2), 17)
			m.at(v.call(0, 1.02, 0), v.call(24, 0, 0)).box(Vector3.ZERO, v.call(0.7, 0.05, 0.5), WOOD.darkened(0.1), 17)
			for x: float in [-0.15, 0.15]: m.box(v.call(x, 0.04, 0), v.call(0.29, 0.03, 0.4), CREAM)
			for i in 6: m.box(v.call(-0.15 + (i % 2) * 0.3, 0.06, -0.12 + (i / 2) * 0.1), v.call(0.2, 0.004, 0.012), Color("5a5a7a"))
			m.at().bar(v.call(0.26, 1.06, 0.08), v.call(0.36, 1.3, -0.04), 0.012, Color("d8b868"))
		# ---------------------------------------------------------------- the tattoos
		"sv_flash":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.5, 0.02), v.call(2.5, 1.25, 0.04), Color("241e28"))
			for i in 10:
				var at: Vector3 = v.call(-1.0 + (i % 5) * 0.5, 1.8 - (i / 5) * 0.58, 0.05)
				m.box(at, v.call(0.42, 0.5, 0.01), CREAM)
				var c := [RED, Color("2a5a8a"), Color("2a7a4a"), Color("c8882a"), DARK][(i * 3) % 5] as Color
				match i % 5:
					0: heart(m, at + v.call(0, 0.0, 0.012), 0.36, c, 0.04)
					1:
						m.bar(at + v.call(0, -0.17, 0.015), at + v.call(0, 0.16, 0.015), 0.018, c, 0, 0.0, 5).bar(at + v.call(-0.1, 0.09, 0.015), at + v.call(0.1, 0.09, 0.015), 0.015, c, 0, 0.0, 5)
						for x: float in [-1.0, 1.0]: m.bar(at + v.call(0, -0.17, 0.015), at + v.call(x * 0.14, -0.06, 0.015), 0.018, c, 0, 0.0, 5)
					2: m.ball(at + v.call(0, 0, 0.01), v.call(0.16, 0.05, 0.012), c, 0, 0.0, 4, 12).ball(at + v.call(0, 0.05, 0.012), v.call(0.08, 0.07, 0.012), c.lightened(0.3), 0, 0.0, 4, 10)
					3: for k in 5: m.ball(at + v.call(cos(k * TAU / 5) * 0.08, 0.05 + sin(k * TAU / 5) * 0.08, 0.012), v.call(0.055, 0.055, 0.01), c, 0, 0.0, 4, 8)
					4: m.ball(at + v.call(0, 0, 0.01), v.call(0.16, 0.08, 0.012), c.lightened(0.5), 0, 0.0, 4, 12).ball(at + v.call(0, 0, 0.02), v.call(0.06, 0.06, 0.012), DARK, 0, 0.0, 4, 8)
			m.light(v.call(0, 1.7, 0.7), Color("ffd8d8"), 0.7, 2.8)
		"sv_ttchair":
			m.size = v.call(1.0, 1.4, 1.5)
			m.cyl(Vector3.ZERO, 0.36, 0.3, 0.08, DARK, 0, 0.0, 14).cyl(v.call(0, 0.08, 0), 0.09, 0.09, 0.32, STEEL).soft(v.call(0, 0.5, 0.05), v.call(0.66, 0.18, 0.8), 0.07, Color("2a2428"))
			m.at(v.call(0, 0.92, -0.46), v.call(-24, 0, 0)).soft(Vector3.ZERO, v.call(0.62, 0.9, 0.16), 0.06, Color("2a2428")).at().at(v.call(0, 0.34, 0.6), v.call(34, 0, 0)).soft(Vector3.ZERO, v.call(0.56, 0.14, 0.5), 0.05, Color("2a2428")).at()
			for x: float in [-0.44, 0.44]: m.bar(v.call(x, 0.5, 0), v.call(x, 0.72, 0), 0.03, STEEL).soft(v.call(x, 0.76, 0.06), v.call(0.16, 0.08, 0.6), 0.03, RED)
		"sv_ttbook":
			m.size = v.call(0.9, 1.0, 0.6)
			m.box(v.call(0, 0.42, 0), v.call(0.86, 0.84, 0.54), WOOD.darkened(0.35), 1).box(v.call(0, 0.9, 0), v.call(0.62, 0.12, 0.42), RED).box(v.call(0.02, 0.9, 0.01), v.call(0.6, 0.08, 0.42), CREAM)
			heart(m, v.call(0, 0.965, 0), 0.01, RED)
		# ---------------------------------------------------------------- out in the yards
		"sv_price":
			m.size = Vector3.ZERO
			for x: float in [-1.0, 1.0]: m.bar(v.call(x * 0.36, 0, 0.1), v.call(x * 0.34, 0.95, 0), 0.03, WOOD, 1, 0.0, 5)
			m.at(v.call(0, 0.62, 0.05), v.call(-6, 0, 0)).box(Vector3.ZERO, v.call(0.95, 0.66, 0.04), Color("f0e060")).say(v.call(0, 0, 0.03), Vector3.ZERO, str(o.get("t", "$")), 0.15, RED, "bold").at()
		"sv_bunting":
			m.size = Vector3.ZERO
			for x: float in [0.0, 5.2]: m.bar(v.call(x, 0, 0), v.call(x, 2.7, 0), 0.05, STEEL)
			for i in 13:
				var a: Vector3 = v.call(i * 0.4, 2.65 - sin(i * PI / 13) * 0.5, 0)
				var b: Vector3 = v.call((i + 1) * 0.4, 2.65 - sin((i + 1) * PI / 13) * 0.5, 0)
				m.bar(a, b, 0.012, CREAM, 0, 0.0, 4)
				m.tri(a + v.call(0.05, 0, 0.01), a + v.call(0.2, -0.34, 0.01), b - v.call(0.05, 0, -0.01), v.call(0, 0, 1), v.call(0, 0, 1), v.call(0, 0, 1), [RED, Color("f0c040"), Color("3a7ab0")][i % 3], Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO)
		"sv_deal":
			m.size = v.call(0.8, 1.1, 0.4)
			for z: float in [-0.14, 0.14]: for x: float in [-0.36, 0.36]: m.bar(v.call(x, 0, z), v.call(x, 1.05, 0), 0.025, WOOD, 1, 0.0, 5)
			m.at(v.call(0, 0.62, 0.09), v.call(-8, 0, 0)).box(Vector3.ZERO, v.call(0.78, 0.72, 0.03), DARK).say(v.call(0, 0.02, 0.025), Vector3.ZERO, "TODAY:\nASK\nRANDY", 0.18, Color("fff0a0"), "hand").at()
		"sv_onfoot":
			m.size = v.call(1.2, 1.9, 0.3)
			for x: float in [-0.5, 0.5]: m.bar(v.call(x, 0, 0), v.call(x, 1.0, 0), 0.05, STEEL)
			m.box(v.call(0, 1.4, 0), v.call(1.3, 1.0, 0.1), Color("2a6a9a")).box(v.call(0, 1.4, 0.05), v.call(1.2, 0.9, 0.02), Color("e8f8ff"), 0, 0.2).say(v.call(0, 1.4, 0.07), Vector3.ZERO, "WASH $1\nWAX $1\nWONDER", 0.22, Color("2a4a6a"), "bold")
		"sv_vac":
			m.size = v.call(0.6, 1.6, 0.6)
			m.soft(v.call(0, 0.7, 0), v.call(0.56, 1.4, 0.5), 0.12, Color("d8d040")).ball(v.call(0, 1.42, 0), v.call(0.27, 0.16, 0.24), STEEL).box(v.call(0, 0.95, 0.255), v.call(0.32, 0.22, 0.01), DARK).say(v.call(0, 0.62, 0.262), Vector3.ZERO, "25¢", 0.18, DARK, "bold")
			for i in 9: m.bar(v.call(0.28 + sin(i * 0.5) * 0.14, 1.2 - i * 0.12, 0.05 + i * 0.02), v.call(0.28 + sin((i + 1) * 0.5) * 0.14, 1.2 - (i + 1) * 0.12, 0.07 + i * 0.02), 0.045, DARK, 0, 0.0, 6)
		"sv_pines":
			m.size = v.call(0.7, 1.6, 0.3)
			m.bar(v.call(0, 0, 0), v.call(0, 1.6, 0), 0.04, STEEL).box(v.call(0, 0.03, 0), v.call(0.5, 0.06, 0.4), DARK).box(v.call(0, 0.98, -0.02), v.call(0.72, 1.1, 0.03), CREAM)
			for i in 6:
				var at: Vector3 = v.call(-0.18 + (i % 2) * 0.36, 0.62 + (i / 2) * 0.35, 0.02)
				var c := [Color("3a8a4a"), Color("e0c040"), Color("4a7ac0"), Color("c84a6a"), Color("8a5ab0"), Color("e08a3a")][i] as Color
				for k in 3: m.at(at + v.call(0, k * 0.07, 0), v.call(90, 0, 0)).at().tri(at + v.call(-0.11 + k * 0.025, k * 0.07 - 0.08, 0), at + v.call(0.11 - k * 0.025, k * 0.07 - 0.08, 0), at + v.call(0, k * 0.07 + 0.05, 0), v.call(0, 0, 1), v.call(0, 0, 1), v.call(0, 0, 1), c, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO)
		"sv_unsold": # a row of cars, three metres apart, all in one piece
			m.size = Vector3.ZERO
			for i in int(o.get("n", 1)):
				var k := (i + int(o.get("from", 0))) % UNSOLD.size()
				var c := Color(UNSOLD[k][0])
				var tall: float = UNSOLD[k][1]
				var x := i * 3.0
				m.box(v.call(x, 0.58, 0), v.call(1.74, 0.56, 4.0), c).box(v.call(x, 0.86 + tall / 2, -0.3), v.call(1.5, tall, 2.1), c.lightened(0.05)).box(v.call(x, 0.4, 2.02), v.call(1.6, 0.14, 0.06), STEEL)
				m.box(v.call(x, 0.86 + tall / 2, 0.755), v.call(1.3, tall - 0.14, 0.02), Color("26333c"))
				for q: float in [-1.0, 1.0]:
					m.box(v.call(x + q * 0.755, 0.88 + tall / 2, -0.3), v.call(0.01, tall - 0.16, 1.7), Color("26333c")).box(v.call(x + q * 0.6, 0.66, 2.01), v.call(0.32, 0.16, 0.03), Color("e8e2c0"))
					for z: float in [-1.25, 1.25]: m.bar(v.call(x + q * 0.68, 0.32, z), v.call(x + q * 0.89, 0.32, z), 0.32, DARK, 0, 0.0, 8)
				if UNSOLD[k][2] != "": m.say(v.call(x, 0.86 + tall / 2, 0.775), Vector3.ZERO, UNSOLD[k][2], 0.3, Color("f8f0a0"), "hand")
		"sv_units": # a row of doors that roll up
			m.size = Vector3.ZERO
			var n := int(o.get("n", 8))
			for i in n:
				var x := (i - (n - 1) / 2.0) * 2.25
				var k := i + int(o.get("from", 1))
				m.box(v.call(x, 1.05, 0), v.call(1.9, 2.1, 0.04), Color("e0803a"))
				for j in 6: m.box(v.call(x, 0.2 + j * 0.34, 0.025), v.call(1.84, 0.05, 0.02), Color("b8622a"))
				m.box(v.call(x, 2.2, 0.05), v.call(2.0, 0.2, 0.14), Color("a8582a"))
				if i % 2 == 0: m.box(v.call(x, 1.55, 0.04), v.call(0.5, 0.34, 0.02), CREAM).say(v.call(x, 1.55, 0.06), Vector3.ZERO, str(k + (1 if k > 12 else 0)), 0.26, DARK, "bold")
		"sv_mast":
			m.size = v.call(2.2, 9.0, 2.2)
			var leg := func(i: int, y: float) -> Vector3:
				var w := lerpf(1.0, 0.16, y / 9.0)
				return Vector3(w if i in [0, 3] else -w, y, w if i < 2 else -w)
			for i in 4:
				m.bar(leg.call(i, 0.0), leg.call(i, 9.0), 0.06, RED if i % 2 else CREAM, 0, 0.0, 5)
				for j in 6:
					m.bar(leg.call(i, j * 1.5), leg.call((i + 1) % 4, j * 1.5 + 1.5), 0.03, STEEL, 0, 0.0, 4).bar(leg.call(i, j * 1.5 + 1.5), leg.call((i + 1) % 4, j * 1.5 + 1.5), 0.03, STEEL, 0, 0.0, 4)
			m.bar(v.call(0, 9, 0), v.call(0, 10.4, 0), 0.04, STEEL, 0, 0.0, 5).ball(v.call(0, 10.4, 0), v.call(0.14, 0.14, 0.14), Color("ff4a3a"), 0, 1.0)
		"sv_dish":
			m.size = v.call(1.6, 1.8, 0.9)
			m.bar(v.call(0, 0, 0), v.call(0, 1.0, 0), 0.08, STEEL).at(v.call(0, 1.3, 0.1), v.call(55, 0, 0)).cyl(Vector3.ZERO, 0.12, 0.95, 0.36, Color("8a8a84"), 0, 0.0, 14).cyl(v.call(0, 0.34, 0), 0.8, 0.8, 0.04, Color("6a4a28"), 6, 0.0, 14).at()
		"sv_onair":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.7, 0.05), v.call(1.2, 0.42, 0.1), DARK).box(v.call(0, 1.7, 0.1), v.call(1.1, 0.33, 0.02), Color("e83a30"), 0, 1.0).say(v.call(0, 1.7, 0.115), Vector3.ZERO, "ON AIR", 0.26, Color.WHITE, "bold").light(v.call(0, 1.6, 0.6), Color("ff6a5a"), 0.9, 3.0)
		"sv_horn":
			m.size = v.call(0.4, 2.2, 0.4)
			m.bar(v.call(0, 0, 0), v.call(0, 2.0, 0), 0.05, STEEL).at(v.call(0, 2.05, -0.1), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.08, 0.32, 0.5, Color("c8c0b0"), 0, 0.0, 14).at()
		_: return false
	return true

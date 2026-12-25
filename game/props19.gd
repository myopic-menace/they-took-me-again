class_name Props19
## A city that only exists while the power's out.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const WOOD := Props.WOOD


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	var w: float = o.get("w", 2.0)
	match kind:
		"blinds": # a window. There's always a window, and there's always blinds
			m.size = v(0, 0, 0)
			m.box(v(0, 1.5, 0.04), v(w + 0.2, 1.7, 0.08), Color("2a2420")).box(v(0, 1.5, 0.09), v(w, 1.5, 0.02), Color("e8ecf4"), 0, 1.1)
			for i in 10: m.at(v(0, 0.82 + i * 0.15, 0.14), v(-32, 0, 0)).box(v(0, 0, 0), v(w, 0.02, 0.1), Color("1c1a1c")).at()
			m.bar(v(w * 0.4, 2.2, 0.17), v(w * 0.4, 1.1, 0.17), 0.012, WHITE)
		"blindlight": # what they do to a floor
			m.size = v(0, 0, 0)
			for i in 8: m.at(v(i * 0.12, 0.013, 0.7 + i * 0.36), v(0, 0, 0)).box(v(0, 0, 0), v(w, 0.012, 0.17), Color("c8ccd8"), 0, 0.55).at()
		"eyedoor": # a door, on its own, with lettering
			m.size = v(1.2, 2.3, 0.2)
			m.box(v(0, 1.15, 0), v(1.2, 2.3, 0.12), Color("4a3828"), 1).box(v(0, 1.55, 0.02), v(0.9, 1.1, 0.13), Color("c8d0d4"), 0, 0.35).say(v(0, 1.8, 0.1), v(0, 0, 0), "N. PLUNKETT", 0.17, BLACK).say(v(0, 1.58, 0.1), v(0, 0, 0), "PRIVATE", 0.17, BLACK).say(v(0, 1.36, 0.1), v(0, 0, 0), "EYES", 0.17, BLACK).ball(v(0.48, 1.0, 0.1), v(0.05, 0.05, 0.05), Color("b8923a"))
		"eyedesk":
			m.size = v(1.9, 1.0, 0.9)
			m.box(v(0, 0.74, 0), v(1.9, 0.08, 0.9), WOOD.darkened(0.2), 1)
			for x: float in [-0.68, 0.68]: m.box(v(x, 0.36, 0), v(0.46, 0.7, 0.82), WOOD.darkened(0.3), 1)
			m.cyl(v(-0.6, 0.78, -0.1), 0.12, 0.09, 0.03, Color("3a5a3a")).bar(v(-0.6, 0.8, -0.1), v(-0.6, 1.12, -0.1), 0.02, Color("b8923a")).at(v(-0.6, 1.16, -0.05), v(0, 0, 90)).cyl(v(0, -0.2, 0), 0.1, 0.1, 0.4, Color("2f6a48"), 0, 0.5, 12).at().light(v(-0.55, 1.0, 0.4), Color("fff4e0"), 1.5, 4.5)
			m.box(v(0.1, 0.79, 0.1), v(0.4, 0.02, 0.3), WHITE).cyl(v(0.62, 0.78, 0.1), 0.05, 0.06, 0.22, Color("8a5a2a")).cyl(v(0.42, 0.78, 0.22), 0.04, 0.045, 0.07, WHITE)
			m.bar(v(0.85, 0.02, 0.5), v(0.5, 1.5, 0.42), 0.022, WOOD.lightened(0.3)).ball(v(0.88, 0.08, 0.52), v(0.2, 0.09, 0.16), Color("d8d4c8"), 15)
		"coatrow": # a detective's got to have somewhere to hang things. Nineteen things
			m.size = v(w, 1.8, 0.5)
			m.bar(v(-w / 2, 1.75, 0), v(w / 2, 1.75, 0), 0.03, STEEL)
			for i in int(w / 0.3):
				var c: Color = [Color("4a4a54"), Color("6a5a4a"), Color("8a7a6a"), Color("2a2a30"), Color("5a6a5a"), Color("7a3a3a")][i % 6]
				m.soft(v(-w / 2 + 0.18 + i * 0.3, 1.05, 0), v(0.2, 1.2 + (i % 3) * 0.1, 0.46), 0.08, c, 15)
		"lastplate": # empty. There was a flag
			m.size = v(0.5, 1.3, 0.5)
			m.cyl(v(0, 0.98, 0), 0.24, 0.3, 0.035, WHITE, 0, 0.12, 18).cyl(v(0, 1.015, 0), 0.2, 0.2, 0.006, Color("d8d8d8"), 0, 0, 18).ball(v(0.08, 1.025, 0.05), v(0.09, 0.008, 0.05), Color("f4f0e0"), 0, 0.2)
			for i in 7: m.ball(v(-0.1 + sin(i * 2.4) * 0.09, 1.03, cos(i * 2.4) * 0.09), v(0.016, 0.012, 0.016), Color("e8981e"), 0, 0.4)
			m.bar(v(0, 1.9, -0.1), v(0, 1.62, 0), 0.015, STEEL).cyl(v(0, 1.52, 0), 0.17, 0.05, 0.13, Color("c81e1e"), 0, 0.3, 14).light(v(0, 1.4, 0.3), Color("fff0e0"), 1.8, 4.5)
		"curtain_red":
			m.size = v(w, 3, 0.3)
			for i in int(w / 0.28): m.cyl(v(-w / 2 + 0.14 + i * 0.28, 0.0, sin(i * 1.7) * 0.06), 0.17, 0.15, 2.75, Color("c01824").darkened((i % 3) * 0.12), 15, 0, 7)
			for i in int(w / 1.1): m.ball(v(-w / 2 + 0.55 + i * 1.1, 2.72, 0.12), v(0.62, 0.3, 0.14), Color("a81420"), 15)
		"clubstage":
			m.size = v(0, 0, 0)
			var d: float = o.get("d", 4.0)
			m.box(v(0, 0.02, 0), v(w, 0.05, d), Color("5a4430"), 1).box(v(0, 0.05, d / 2), v(w, 0.12, 0.12), Color("2a201a"), 1)
			for i in int(w / 1.0): m.ball(v(-w / 2 + 0.5 + i, 0.14, d / 2 + 0.06), v(0.1, 0.07, 0.07), Color("fff4d8"), 0, 1.7)
		"micstand":
			m.size = v(0.2, 1.4, 0.2)
			m.cyl(v(0, 0, 0), 0.2, 0.18, 0.04, BLACK, 0, 0, 14).bar(v(0, 0, 0), v(0, 1.32, 0), 0.018, STEEL).soft(v(0, 1.4, 0), v(0.12, 0.19, 0.12), 0.05, Color("c8ccd0")).box(v(0, 1.4, 0.062), v(0.09, 0.02, 0.01), BLACK).box(v(0, 1.44, 0.062), v(0.09, 0.02, 0.01), BLACK).box(v(0, 1.36, 0.062), v(0.09, 0.02, 0.01), BLACK)
		"clubtable":
			m.size = v(0.9, 0.9, 0.9)
			m.cyl(v(0, 0, 0), 0.24, 0.05, 0.05, BLACK, 0, 0, 14).bar(v(0, 0.03, 0), v(0, 0.7, 0), 0.04, BLACK).cyl(v(0, 0.36, 0), 0.52, 0.46, 0.36, WHITE, 15, 0, 18).cyl(v(0, 0.72, 0), 0.46, 0.46, 0.02, WHITE, 15, 0, 18)
			m.cyl(v(0, 0.74, 0), 0.05, 0.035, 0.12, WHITE).ball(v(0, 0.9, 0), v(0.02, 0.045, 0.02), Color("ffd890"), 0, 3.0).light(v(0, 1.1, 0), Color("fff0d8"), 0.7, 3.2)
			m.cyl(v(0.22, 0.74, 0.1), 0.035, 0.05, 0.14, Color("d8e4ec"))
		"bigbass":
			m.size = v(0.7, 1.9, 0.5)
			var c := Color("7a4420")
			m.at(v(0, 0, 0), v(-8, 0, 0)).ball(v(0, 0.5, 0), v(0.36, 0.38, 0.13), c, 1).ball(v(0, 0.95, 0), v(0.27, 0.27, 0.12), c, 1).box(v(0, 1.45, 0.05), v(0.07, 0.95, 0.06), BLACK).ball(v(0, 1.96, 0.04), v(0.06, 0.1, 0.06), c)
			for i in 4: m.bar(v(-0.03 + i * 0.02, 1.9, 0.1), v(-0.045 + i * 0.03, 0.35, 0.16), 0.004, STEEL)
			m.box(v(0, 0.62, 0.14), v(0.14, 0.1, 0.03), WOOD).at()
		"sheetlight": # a bed sheet, a lamp, and five shapes
			m.size = v(6.4, 2.6, 0.4)
			for x: float in [-3.2, 3.2]: m.bar(v(x, 0, 0), v(x, 2.5, 0), 0.04, WOOD)
			m.bar(v(-3.2, 2.5, 0), v(3.2, 2.5, 0), 0.02, WHITE).box(v(0, 1.35, 0), v(6.3, 2.2, 0.03), Color("e8e4d4"), 0, 0.75)
			for i in 5:
				var x := -2.5 + i * 1.25
				m.box(v(x, 0.92, 0.03), v([0.5, 0.12, 0.62, 0.1, 0.42][i], 1.3, 0.012), Color("101014"))
				m.ball(v(x, 1.72, 0.03), v([0.36, 0.26, 0.17, 0.2, 0.05][i], [0.32, 0.05, 0.19, 0.14, 0.16][i], 0.012), Color("101014"))
				if i > 0: m.box(v(x, 1.88, 0.03), v(0.5, 0.05, 0.012), Color("101014")).box(v(x, 2.0, 0.03), v(0.3, 0.2, 0.012), Color("101014"))
				m.say(v(x, 0.4, 0.05), v(0, 0, 0), str(i + 1), 0.3, Color("8a2a2a"))
		"bigmirror": # it's always been there
			m.size = v(2.6, 2.4, 0.2)
			m.box(v(0, 1.25, 0), v(2.6, 2.4, 0.1), Color("b8923a")).box(v(0, 1.25, 0.05), v(2.35, 2.15, 0.03), Color("8a98a4"), 0, 0.22)
			for i in 11:
				for y: float in [0.1, 2.4]: m.ball(v(-1.2 + i * 0.24, y, 0.08), v(0.055, 0.055, 0.04), Color("fff4d8"), 0, 1.4)
			for q: Array in [[-0.8, 1.9, 0.5], [-0.55, 1.75, 0.3], [0.75, 0.6, 0.4]]: m.at(v(q[0], q[1], 0.07), v(0, 0, 40)).box(v(0, 0, 0), v(0.05, q[2], 0.005), WHITE, 0, 0.5).at()
		"neoneat":
			m.size = v(0, 0, 0)
			m.box(v(0, 3.0, 0.3), v(0.14, 2.4, 0.9), Color("2a2a30"))
			for i in 3: m.say(v(0.09, 3.75 - i * 0.72, 0.3), v(0, 90, 0), "EAT"[i], 0.8, Color("ff3a2a"))
			m.light(v(0.8, 3.0, 0.5), Color("ff8a7a"), 1.4, 6.0)
		"brushes": # the docks
			m.size = v(1.4, 3.2, 1.4)
			m.bar(v(0, 0, 0), v(0, 3.4, 0), 0.1, STEEL, 0, 0, 10)
			for i in 90:
				var a := i * 2.4
				var y := 0.35 + (i / 90.0) * 2.7
				m.bar(v(0, y, 0), v(cos(a) * 0.78, y - 0.12, sin(a) * 0.78), 0.075, (Color("2a6ac8") if i % 3 else Color("3a8ad8")), 15, 0, 4, 0.05)
		"washarch":
			m.size = v(0, 0, 0)
			for x: float in [-3.0, 3.0]: m.box(v(x, 1.7, 0), v(0.4, 3.4, 0.6), Color("d8d4c8"), 14)
			m.box(v(0, 3.6, 0), v(6.6, 0.8, 0.7), Color("2a6ac8")).say(v(0, 3.6, 0.37), v(0, 0, 0), "SUDS 'N' DUDS", 0.62, WHITE)
			for i in 9: m.bar(v(-2.6 + i * 0.65, 3.2, 0.2), v(-2.6 + i * 0.65, 2.1, 0.25 + sin(i) * 0.1), 0.13, Color("c8d8e8"), 15, 0, 4)
		"waxsign":
			m.size = v(0.9, 1.4, 0.2)
			m.bar(v(0, 0, 0), v(0, 0.7, 0), 0.04, STEEL).box(v(0, 1.05, 0.02), v(0.95, 0.75, 0.05), Color("f0ece0")).say(v(0, 1.2, 0.06), v(0, 0, 0), "WAX", 0.26, BLACK).say(v(0, 0.93, 0.06), v(0, 0, 0), "$4", 0.26, BLACK)
		"foam":
			m.size = v(0, 0, 0)
			for i in 12: m.ball(v(cos(i * 2.4) * 0.3 * sqrt(i), 0.05, sin(i * 2.4) * 0.3 * sqrt(i)), v(0.3, 0.12 + (i % 3) * 0.05, 0.3), WHITE, 0, 0.12)
		"bricks": # the backs of buildings
			m.size = v(w, 4.6, 0.8)
			m.box(v(0, 2.3, 0), v(w, 4.6, 0.8), col if has else Color("5a4640"), 2).box(v(0, 4.65, 0.05), v(w + 0.1, 0.2, 0.95), Color("3a3230"))
			for i in int(w / 1.7):
				var on := int(o.get("lit", 5)) >> i & 1 == 1
				m.box(v(-w / 2 + 1.0 + i * 1.7, 3.2, 0.41), v(0.8, 1.1, 0.03), Color("fff0c8") if on else Color("14161c"), 0, 1.1 if on else 0.0).box(v(-w / 2 + 1.0 + i * 1.7, 2.58, 0.45), v(1.0, 0.1, 0.16), Color("7a7068"))
		"lowwall":
			m.size = v(w, 1.0, 0.4)
			m.box(v(0, 0.45, 0), v(w, 0.9, 0.36), col if has else Color("5a4640"), 2).box(v(0, 0.93, 0), v(w + 0.06, 0.1, 0.46), Color("7a7470"))
		"leftcookie": # a gatepost, and something in foil on top of it
			m.size = v(0.5, 1.0, 0.5)
			m.box(v(0, 0.4, 0), v(0.42, 0.8, 0.42), Color("8a7a6c"), 2).box(v(0, 0.83, 0), v(0.52, 0.08, 0.52), Color("b0a698"))
			m.cyl(v(0, 0.87, 0), 0.2, 0.21, 0.06, Color("dfe6ee"), 0, 0.25, 9).ball(v(0, 0.94, 0), v(0.13, 0.05, 0.13), Color("eef4fa"), 0, 0.3).box(v(0.06, 0.97, 0.06), v(0.16, 0.012, 0.1), Color("fff6c8"), 0, 0.3)
		"firestair":
			m.size = v(0, 0, 0)
			for k in 2:
				var y := 1.9 + k * 1.5
				m.box(v(0, y, 0.45), v(2.2, 0.06, 0.8), BLACK).bar(v(-1.1, y + 0.7, 0.85), v(1.1, y + 0.7, 0.85), 0.025, BLACK)
				for i in 6: m.bar(v(-1.1 + i * 0.44, y, 0.85), v(-1.1 + i * 0.44, y + 0.7, 0.85), 0.018, BLACK)
				m.bar(v(-0.9, y, 0.5), v(0.7, y - 1.4, 0.5), 0.04, BLACK).bar(v(-0.9, y, 0.7), v(0.7, y - 1.4, 0.7), 0.04, BLACK)
		"steam":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.012, 0), v(1.0, 0.024, 1.0), Color("2a2a2e"))
			for i in 6: m.box(v(-0.4 + i * 0.16, 0.03, 0), v(0.05, 0.01, 0.9), Color("5a5a60"))
		"puddle":
			m.size = v(0, 0, 0)
			for i in 4: m.cyl(v(cos(i * 1.8) * 0.4 * w * 0.5, 0.004 + i * 0.001, sin(i * 1.8) * 0.3 * w * 0.5), 0.5 * w * 0.5, 0.5 * w * 0.5, 0.006, Color("5a6470"), 19, 0.05, 18)
		"karaoke":
			m.size = v(1.0, 1.7, 0.6)
			m.box(v(0, 0.5, 0), v(1.0, 1.0, 0.6), BLACK).box(v(0, 1.35, 0), v(0.9, 0.65, 0.4), Color("2a2a30")).box(v(0, 1.35, 0.21), v(0.74, 0.48, 0.02), Color("7ab0ff"), 0, 0.5).say(v(0, 1.42, 0.23), v(0, 0, 0), "NEXT UP:", 0.12, WHITE).say(v(0, 1.26, 0.23), v(0, 0, 0), "NORB", 0.17, WHITE)
			for x: float in [-0.24, 0.24]: m.at(v(x, 0.5, 0.3), v(90, 0, 0)).cyl(v(0, 0, 0), 0.19, 0.19, 0.03, Color("3a3a40"), 0, 0, 14).at()
		_:
			Props20.build(kind, m, o)

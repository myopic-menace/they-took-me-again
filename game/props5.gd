class_name Props5
## Props for the Moon: a rest stop, a car park, and everything anybody ever lost.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD
const DUST := Color("9a98a0")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var has: bool = o.has("c")
	var tag: String = o.get("t", "")
	var n: int = o.get("n", 0)
	match kind:
		"earth": # right there, the whole time
			m.size = v(0, 0, 0)
			m.ball(v(0, 0, 0), v(5, 5, 5), Color("3a74b8"), 0, 0.55, 14, 28)
			for i in 9:
				var a := i * 1.9
				var h := sin(i * 2.3) * 0.75
				var d := v(cos(a) * sqrt(1 - h * h), h, sin(a) * sqrt(1 - h * h))
				m.ball(d * 4.25, v(1.5 + (i % 3) * 0.4, 1.1, 1.4), Color("5a9a58") if i % 4 else Color("e8f0f4"), 6, 0.5, 6, 10)
			for i in 10:
				var a := i * 2.4 + 0.7
				var h := cos(i * 1.7) * 0.8
				var d := v(cos(a) * sqrt(1 - h * h), h, sin(a) * sqrt(1 - h * h))
				m.ball(d * 4.75, v(1.3, 0.28, 0.6), Color("f0f4f8"), 0, 0.6, 5, 9)
		"crater":
			m.size = v(0, 0, 0)
			var r: float = o.get("r", 1.6)
			m.cyl(v(0, 0.005, 0), r * 0.86, r * 0.86, 0.01, DUST.darkened(0.28), 12, 0, 20)
			for i in 18:
				var a := i * TAU / 18
				m.ball(v(cos(a) * r, 0.0, sin(a) * r), v(r * 0.2, 0.1 + 0.05 * (i % 3), r * 0.2), DUST.lightened(0.06), 12, 0, 4, 7)
		"moonrock":
			m.size = v(1.0, 0.7, 0.9)
			for i in 3:
				m.ball(v(sin(i * 2.1 + n) * 0.26, 0.2, cos(i * 1.7 + n) * 0.22), v(0.4, 0.34 + 0.1 * ((i + n) % 3), 0.36), DUST.darkened(0.05 + 0.06 * i), 12, 0, 5, 8)
		"ridge": # a lump of the wall between the two halves
			m.size = v(3.8, 2.0, 2.4)
			for i in 6:
				m.ball(v(-1.6 + i * 0.64, 0.5, sin(i * 2.6 + n) * 0.5), v(0.95, 1.1 + 0.45 * absf(sin(i * 1.9 + n * 1.3)), 1.0), DUST.darkened(0.08 + 0.05 * ((i + n) % 3)), 12, 0, 6, 9)
		"flat": # a crater, by a scenic painter
			m.size = v(3.0, 1.7, 0.7)
			m.box(v(0, 0.8, 0), v(3.0, 1.6, 0.06), Color("bab8c0"), 13)
			for i in 5:
				m.at(v(-1.1 + i * 0.55, 0.5 + 0.35 * (i % 3), 0.035), v(90, 0, 0)).cyl(v(0, 0, 0), 0.17 + 0.06 * (i % 2), 0.17 + 0.06 * (i % 2), 0.01, Color("7a7882"), 0, 0, 12).at()
			m.ball(v(-0.9, 1.6, 0), v(0.6, 0.35, 0.03), Color("bab8c0"), 13)
			m.ball(v(0.7, 1.6, 0), v(0.75, 0.5, 0.03), Color("bab8c0"), 13)
			for x: float in [-1.0, 1.0]:
				m.bar(v(x, 1.3, -0.04), v(x, 0.03, -0.6), 0.035, WOOD)
				m.box(v(x, 0.08, -0.6), v(0.4, 0.16, 0.22), Color("8a7a5a"), 15)
		"lander":
			m.size = v(2.6, 3.0, 2.6)
			var gold := Color("c89a3a")
			m.cyl(v(0, 0.9, 0), 1.35, 1.35, 0.8, gold, 10, 0.05, 8)
			m.cyl(v(0, 0.45, 0), 0.6, 0.3, 0.45, STEEL.darkened(0.3))
			m.soft(v(0, 2.25, 0), v(1.7, 1.2, 1.5), 0.35, Color("c8ccd0"), 10)
			m.box(v(0, 2.0, 0.78), v(0.6, 0.6, 0.06), BLACK)
			m.box(v(-0.5, 2.5, 0.72), v(0.34, 0.26, 0.08), BLACK)
			m.box(v(0.5, 2.5, 0.72), v(0.34, 0.26, 0.08), BLACK)
			for i in 4:
				var a := PI / 4 + i * PI / 2
				m.bar(v(cos(a) * 1.1, 1.3, sin(a) * 1.1), v(cos(a) * 2.0, 0.08, sin(a) * 2.0), 0.06, gold)
				m.cyl(v(cos(a) * 2.0, 0, sin(a) * 2.0), 0.3, 0.22, 0.08, gold)
			for i in 5:
				m.box(v(0, 0.2 + i * 0.3, 1.45 + 0.09 * (4 - i)), v(0.5, 0.05, 0.12), STEEL)
			m.cyl(v(0.4, 2.8, -0.2), 0.05, 0.36, 0.14, WHITE)
			m.box(v(-0.95, 1.32, 1.02), v(0.5, 0.34, 0.03), WHITE)
			m.say(v(-0.95, 1.32, 1.045), v(0, 0, 0), "CLAMPED", 0.12, RED)
		"flagpole":
			m.size = v(0.3, 2.2, 0.3)
			m.bar(v(0, 0, 0), v(0, 2.2, 0), 0.03, STEEL)
			m.box(v(0.6, 1.8, 0), v(1.15, 0.72, 0.03), col if has else Color("e8e4d8"), 15)
			m.say(v(0.6, 1.8, 0.025), v(0, 0, 0), tag, 0.17, Color(o.get("tc", "2a3a6a")))
		"rover":
			m.size = v(2.6, 1.2, 1.5)
			m.box(v(0, 0.55, 0), v(2.3, 0.1, 1.0), Color("b8bcc0"), 10)
			for x: float in [-0.95, 0.95]:
				for z: float in [-0.65, 0.65]:
					m.at(v(x, 0.36, z - 0.12), v(90, 0, 0)).cyl(v(0, 0, 0), 0.36, 0.36, 0.24, STEEL.darkened(0.25), 10, 0, 14).at()
			for z: float in [-0.25, 0.25]:
				m.box(v(-0.3, 0.75, z), v(0.45, 0.08, 0.42), Color("d8d4c4"), 15)
				m.box(v(-0.52, 1.02, z), v(0.07, 0.5, 0.42), Color("d8d4c4"), 15)
			m.bar(v(0.9, 0.6, 0.3), v(0.9, 1.5, 0.3), 0.025, STEEL)
			m.cyl(v(0.9, 1.5, 0.3), 0.04, 0.38, 0.14, Color("d8a848"))
			m.box(v(0.9, 0.78, -0.2), v(0.3, 0.22, 0.02), Color("e8c040"))
			m.say(v(0.9, 0.78, -0.18), v(0, 0, 0), "TICKET", 0.09, BLACK)
		"moonpump":
			m.size = v(0.8, 1.9, 0.6)
			m.box(v(0, 0.08, 0), v(1.0, 0.16, 0.8), Color("6a6872"), 13)
			m.soft(v(0, 1.0, 0), v(0.7, 1.7, 0.5), 0.12, Color("7ab09a"))
			m.box(v(0, 1.45, 0.25), v(0.5, 0.34, 0.03), Color("101a14"), 0, 0.2)
			m.say(v(0, 1.45, 0.275), v(0, 0, 0), "19.89", 0.17, Color("8affa8"), "pc")
			m.box(v(0, 1.95, 0), v(0.9, 0.24, 0.3), Color("e8c040"), 0, 0.5)
			m.say(v(0, 1.95, 0.16), v(0, 0, 0), "GAS*", 0.2, BLACK)
			m.bar(v(0.36, 1.1, 0), v(0.5, 0.5, 0.2), 0.035, BLACK)
			m.bar(v(0.5, 0.5, 0.2), v(0.36, 0.95, 0.26), 0.035, BLACK)
			m.box(v(0, 0.8, 0.255), v(0.44, 0.3, 0.02), WHITE)
			m.say(v(0, 0.8, 0.27), v(0, 0, 0), "*SWAMP", 0.09, Color("4a5a2a"))
			m.light(v(0, 2.0, 0.5), Color("ffe08a"), 0.9, 4.0)
		"pylon": # the sign you see from the road
			m.size = v(0.8, 5.2, 0.6)
			m.box(v(0, 1.4, 0), v(0.5, 2.8, 0.4), STEEL.darkened(0.2))
			m.box(v(0, 3.9, 0), v(2.8, 2.5, 0.35), Color("2a3a7a"), 0, 0.25)
			m.say(v(0, 4.75, 0.19), v(0, 0, 0), "MOONWAY", 0.5, Color("fff0a0"), "title")
			m.say(v(0, 4.3, 0.19), v(0, 0, 0), "SERVICES", 0.34, WHITE, "title")
			m.say(v(0, 3.4, 0.19), v(0, 0, 0), "GAS  SNACKS  TOILETS\nLAST STOP BEFORE\nHUMANS", 0.21, WHITE)
			m.light(v(0, 4.0, 1.4), Color("c8d4ff"), 1.4, 6.0)
		"hatchback": # what a mother drives
			m.size = v(3.0, 1.5, 3.0)
			var w := col if has else Color("d890a8")
			m.cyl(v(0, 0.3, 0), 0.9, 1.6, 0.35, w.darkened(0.12), 10, 0, 22)
			m.cyl(v(0, 0.65, 0), 1.6, 0.85, 0.4, w, 10, 0, 22)
			m.ball(v(0, 1.0, 0), v(0.82, 0.62, 0.82), Color("9ae0dc"), 0, 0.35, 7, 16)
			for i in 8:
				var a := i * TAU / 8
				m.ball(v(cos(a) * 1.42, 0.68, sin(a) * 1.42), v(0.09, 0.08, 0.09), Color("ffe08a"), 0, 1.6, 4, 6)
			for i in 3:
				var a := PI / 2 + i * TAU / 3
				m.bar(v(cos(a) * 0.7, 0.4, sin(a) * 0.7), v(cos(a) * 1.1, 0, sin(a) * 1.1), 0.05, STEEL)
			if tag != "":
				m.box(v(0, 0.42, 1.52), v(0.8, 0.24, 0.04), WHITE)
				m.say(v(0, 0.42, 1.545), v(0, 0, 0), tag, 0.13, BLACK)
		"sockpile":
			m.size = v(3.4, 1.7, 2.2)
			var cs := ["e8e4d8", "c85a5a", "5a7ac8", "e8c040", "5aa07a", "9a6ab8", "d88a4a", "3a3a44"]
			m.ball(v(0, 0, 0), v(1.3, 1.12, 0.8), Color("5a4a56"), 15)
			for i in 170:
				var a := i * 2.4
				var r := sqrt(i / 170.0)
				var p := v(cos(a) * r * 1.7, (1.0 - r) * 1.5 + 0.08, sin(a) * r * 1.1)
				var c := Color(cs[i % 8])
				m.at(p, v(sin(i) * 50, i * 77, cos(i * 1.3) * 40)).soft(v(0, 0, 0), v(0.46, 0.13, 0.17), 0.06, c, 15, 0, 4, 6).soft(v(0.2, 0, 0.13), v(0.15, 0.12, 0.3), 0.06, c, 15, 0, 4, 6).at()
		"heap": # of: pens, umbrellas, remotes, keys, lids
			m.size = v(1.9, 1.0, 1.4)
			var of: String = o.get("of", "pens")
			m.ball(v(0, 0, 0), v(0.8, 0.62, 0.55), Color("4a463e"), 15)
			for i in (110 if of != "umbrellas" else 22):
				var a := i * 2.4
				var r := sqrt(fmod(i * 0.7549, 1.0))
				var p := v(cos(a) * r * 0.95, (1.0 - r) * 0.85 + 0.06, sin(a) * r * 0.65)
				var c := Color.from_hsv(fmod(i * 0.17, 1.0), 0.5, 0.72)
				m.at(p, v(sin(i * 1.1) * 45, i * 63, cos(i * 1.7) * 45))
				match of:
					"pens": m.bar(v(-0.14, 0, 0), v(0.14, 0, 0), 0.022, c, 0, 0, 5)
					"umbrellas": m.bar(v(-0.45, 0, 0), v(0.3, 0, 0), 0.07, c, 15, 0, 6, 0.02).bar(v(0.3, 0, 0), v(0.5, 0, 0), 0.02, WOOD)
					"remotes": m.box(v(0, 0, 0), v(0.34, 0.05, 0.1), c.darkened(0.5)).box(v(0.05, 0.03, 0), v(0.04, 0.02, 0.05), RED)
					"keys": m.cyl(v(0, 0, 0), 0.06, 0.06, 0.02, Color("d8b04a"), 0, 0.1, 8).box(v(0.13, 0.01, 0), v(0.18, 0.02, 0.03), Color("d8b04a"), 0, 0.1)
					"lids": m.cyl(v(0, 0, 0), 0.2, 0.2, 0.03, c.lightened(0.3), 0, 0.05, 12)
				m.at()
		"bigswitch": # phases of the
			m.size = v(1.8, 2.4, 0.8)
			m.box(v(0, 1.2, 0), v(1.8, 2.4, 0.6), Color("8a8a94"), 10)
			m.box(v(0, 2.2, 0.31), v(1.5, 0.3, 0.02), WHITE)
			m.say(v(0, 2.2, 0.325), v(0, 0, 0), "MOON", 0.28, BLACK, "title")
			var words := ["FULL", "HALF", "CRESCENT", "OFF"]
			for i in 4:
				m.say(v(0.35, 1.85 - i * 0.36, 0.32), v(0, 0, 0), words[i], 0.19, WHITE)
				m.box(v(-0.45, 1.85 - i * 0.36, 0.31), v(0.3, 0.05, 0.02), BLACK)
			m.bar(v(-0.45, 1.3, 0.3), v(-0.45, 1.85, 0.62), 0.06, RED)
			m.ball(v(-0.45, 1.88, 0.64), v(0.13, 0.13, 0.13), RED)
			m.light(v(0, 2.7, 0.9), Color("fff0c0"), 1.0, 4.0)
		"dustbag":
			m.size = v(0.8, 0.7, 0.5)
			for i in 3:
				m.soft(v(0, 0.14 + i * 0.22, 0), v(0.78 - i * 0.05, 0.24, 0.48), 0.09, Color("c8c2ae"), 15)
			m.say(v(0, 0.36, 0.25), v(0, 0, 0), "DUST, GRAY", 0.1, BLACK)
		"cheese": # it is, in the shop
			m.size = v(1.3, 1.1, 0.7)
			m.box(v(0, 0.4, 0), v(1.3, 0.8, 0.7), Color("5a5a72"))
			for i in 3:
				m.cyl(v(-0.4 + i * 0.4, 0.8, 0), 0.17, 0.17, 0.2, Color("e8d078"), 0, 0.05, 12)
				m.ball(v(-0.36 + i * 0.4, 0.98, 0.1), v(0.05, 0.03, 0.05), Color("b89a48"))
		"shoprack": # moons, on strings
			m.size = v(1.4, 1.8, 0.5)
			m.box(v(0, 0.9, -0.2), v(1.4, 1.8, 0.06), Color("4a4a6a"))
			for i in 9:
				m.ball(v(-0.45 + (i % 3) * 0.45, 0.5 + (i / 3) * 0.5, 0.0), v(0.15, 0.15, 0.15), [DUST.lightened(0.2), Color("e8d078"), Color("7a9ad8")][(i * 2 + i / 3) % 3], 12, 0.12, 5, 9)
		"cubicledoor": # toilets, three sorts
			m.size = v(1.1, 2.0, 0.2)
			m.box(v(0, 1.0, 0), v(1.1, 2.0, 0.12), col, 0)
			m.box(v(0, 1.5, 0.07), v(0.7, 0.4, 0.02), WHITE)
			m.say(v(0, 1.5, 0.085), v(0, 0, 0), tag, 0.13, BLACK)
			m.ball(v(0.4, 1.0, 0.09), v(0.05, 0.05, 0.05), STEEL)
		"partycrate":
			m.size = v(1.4, 1.0, 1.0)
			m.box(v(0, 0.5, 0), v(1.4, 1.0, 1.0), WOOD, 17)
			m.box(v(0, 0.5, 0.51), v(1.0, 0.6, 0.02), WHITE)
			m.say(v(0, 0.5, 0.525), v(0, 0, 0), tag, 0.13, BLACK)
			for i in 3:
				m.ball(v(-0.35 + i * 0.35, 1.5 + (i % 2) * 0.25, 0), v(0.18, 0.22, 0.18), [Color("e86a8a"), Color("6ab8e8"), Color("f0c84a")][i], 0, 0.15)
				m.bar(v(-0.35 + i * 0.35, 1.3 + (i % 2) * 0.25, 0), v(0, 1.0, 0), 0.008, WHITE)
		"stars":
			m.size = v(0, 0, 0)
			for i in 120:
				var r := 0.05 + 0.05 * float(i % 4 == 0)
				m.ball(v(fmod(i * 37.7, 100.0) - 14.0, -2.0 - i % 3, -2.0 - fmod(i * 11.3, 16.0)), v(r, r, r), Color("f4f0ff"), 0, 2.0, 3, 5)
				m.ball(v(-2.0 - fmod(i * 7.9, 16.0), -2.0 - i % 3, fmod(i * 29.3, 74.0) - 6.0), v(r, r, r), Color("f4f0ff"), 0, 2.0, 3, 5)
		"footprints":
			m.size = v(0, 0, 0)
			for i in 8:
				var side := -0.14 if i % 2 else 0.14
				m.box(v(side, 0.012, -1.6 + i * 0.44), v(0.15, 0.012, 0.32), DUST.darkened(0.42))
		_:
			Props6.build(kind, m, o)

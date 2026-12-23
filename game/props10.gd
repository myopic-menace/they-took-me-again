class_name Props10
## Props for Underneath: a tidy flat, a tidier street, an alligator with a job, and a railway ninety feet long.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var n: int = o.get("n", 0)
	match kind:
		"hatch": # it has been under the laundry basket for eleven years
			m.size = v(1.0, 0.1, 1.0)
			m.box(v(0, 0.03, 0), v(1.1, 0.06, 1.1), STEEL.darkened(0.3)).box(v(0, 0.07, 0), v(0.92, 0.05, 0.92), Color("6a5a44"), 17)
			m.bar(v(-0.14, 0.12, 0.28), v(0.14, 0.12, 0.28), 0.03, STEEL)
			for x: float in [-0.3, 0.3]: m.box(v(x, 0.1, -0.44), v(0.16, 0.04, 0.12), STEEL)
		"ladder":
			m.size = v(0.8, 2.6, 0.4)
			for x: float in [-0.3, 0.3]: m.bar(v(x, 0, 0.2), v(x, 2.7, -0.15), 0.04, WOOD)
			for i in 8: m.bar(v(-0.3, 0.25 + i * 0.32, 0.17 - i * 0.041), v(0.3, 0.25 + i * 0.32, 0.17 - i * 0.041), 0.03, WOOD)
		"earmuffs":
			m.size = v(0.7, 1.4, 0.4)
			m.bar(v(0, 0, 0), v(0, 1.5, 0), 0.03, WOOD).cyl(v(0, 0, 0), 0.22, 0.2, 0.04, WOOD)
			for i in 5:
				var c: Color = [RED, Color("4a7ac0"), Color("e8c84a"), Color("5a9a5a"), WHITE][i]
				for x: float in [-0.17, 0.17]: m.ball(v(x, 0.4 + i * 0.25, 0), v(0.06, 0.09, 0.09), c, 15)
				m.bar(v(-0.17, 0.48 + i * 0.25, 0), v(0, 0.56 + i * 0.25, 0), 0.02, BLACK).bar(v(0.17, 0.48 + i * 0.25, 0), v(0, 0.56 + i * 0.25, 0), 0.02, BLACK)
		"broomrack":
			m.size = v(1.2, 1.5, 0.3)
			m.box(v(0, 1.2, -0.1), v(1.3, 0.1, 0.06), WOOD, 17)
			for i in 6:
				m.bar(v(-0.5 + i * 0.2, 0.05, 0.05), v(-0.5 + i * 0.2, 0.75 + (i * 37 % 60) / 100.0, -0.05), 0.025, Color("c8a878"))
			m.box(v(0.5, 0.12, 0.08), v(0.3, 0.24, 0.12), Color("c8a040"), 15)
		"dent": # the ceiling has had enough. It is on the floor
			m.size = v(0, 0, 0)
			for i in 12:
				var a := i * 2.4
				m.box(v(cos(a) * 0.16 * sqrt(i), 0.03, sin(a) * 0.16 * sqrt(i)), v(0.1 + (i % 3) * 0.05, 0.04, 0.09), Color("d8d4c8"), 13)
		"roots": # from the garden above
			m.size = v(0, 0, 0)
			for i in 6:
				var a := i * 1.05 + n
				var at := v(cos(a) * 0.3, 2.9, sin(a) * 0.3)
				var low := 1.9 + ((i * 7 + n * 3) % 9) * 0.08
				m.bar(at, v(cos(a + 0.5) * 0.36, low + 0.4, sin(a + 0.5) * 0.36), 0.035, Color("7a6246"), 1, 0, 5, 0.022)
				m.bar(v(cos(a + 0.5) * 0.36, low + 0.4, sin(a + 0.5) * 0.36), v(cos(a) * 0.24, low, sin(a) * 0.24), 0.022, Color("7a6246"), 1, 0, 5, 0.006)
		"carrot":
			m.size = v(0.9, 2.7, 0.9)
			m.cyl(v(0, 0.25, 0), 0.05, 0.5, 2.5, Color("e07a2a"), 1, 0, 14)
			for i in 6: m.cyl(v(0, 0.8 + i * 0.32, 0), 0.155 + i * 0.062, 0.16 + i * 0.062, 0.03, Color("b85a1a"), 0, 0, 14)
			for i in 7: m.ball(v(cos(i * 0.9) * 0.4, 0.05, sin(i * 0.9) * 0.4), v(0.12, 0.08, 0.1), Color("5a4a3a"))
			m.at(v(0.1, 1.5, 0.36), v(-14, 0, 6)).box(v(0, 0, 0), v(0.24, 0.32, 0.01), Color("f0e8a0")).say(v(0, 0, 0.01), v(0, 0, 0), "FINE\n$4", 0.09, RED).at()
		"lawnmap":
			m.size = v(2.2, 1.4, 0.1)
			m.box(v(0, 1.55, 0), v(2.3, 1.4, 0.04), WOOD).box(v(0, 1.55, 0.025), v(2.16, 1.26, 0.01), Color("e8dcb8"))
			for i in 8:
				m.box(v(-0.78 + (i % 4) * 0.52, 1.84 - (i / 4) * 0.6, 0.035), v(0.44, 0.46, 0.01), Color("6a9a5a").darkened((i * 3 % 4) * 0.07)).box(v(-0.78 + (i % 4) * 0.52, 1.92 - (i / 4) * 0.6, 0.042), v(0.2, 0.16, 0.01), Color("a86a4a"))
			m.at(v(0.26, 1.24, 0.05), v(90, 0, 0)).cyl(v(0, 0, 0), 0.3, 0.3, 0.004, RED, 0, 0, 18).cyl(v(0, 0.003, 0), 0.26, 0.26, 0.004, Color("6a9a5a"), 0, 0, 18).at()
		"bigpipe":
			m.size = v(0, 0, 0)
			m.at(v(0, 1.3, -0.3), v(90, 0, 0)).cyl(v(0, 0, 0), 0.8, 0.8, 0.6, STEEL.darkened(0.25), 0, 0, 16).cyl(v(0, 0.6, 0), 0.68, 0.68, 0.01, BLACK, 0, 0, 16).at()
			m.quad(v(-0.4, 0.02, 0.9), v(0.4, 0.02, 0.9), v(0.4, 0.9, 0.32), v(-0.4, 0.9, 0.32), Color("4f8a64"), 19, 0.2)
		"rubberduck":
			m.size = v(0, 0, 0)
			m.ball(v(0, 0.12, 0), v(0.2, 0.14, 0.25), Color("f0d03a")).ball(v(0, 0.34, 0.12), v(0.12, 0.12, 0.12), Color("f0d03a")).box(v(0, 0.32, 0.26), v(0.09, 0.04, 0.1), Color("e87a2a"))
			for x: float in [-0.06, 0.06]: m.ball(v(x, 0.38, 0.21), v(0.02, 0.02, 0.02), BLACK)
		"linda": # she works here
			m.size = v(1.4, 1.2, 2.4)
			var g := Color("5a8a4a")
			m.at(v(0, 0.42, 0.2), v(0, 0, 0)).box(v(0, 0, 0), v(0.9, 0.05, 1.5), Color("d8503a"), 16).at()
			m.at(v(0, 0.82, -0.75), v(-52, 0, 0)).box(v(0, 0, 0), v(0.9, 0.05, 1.1), Color("d8503a"), 16).at()
			for x: float in [-0.42, 0.42]: m.bar(v(x, 0, -0.5), v(x, 0.42, 0.9), 0.03, WOOD).bar(v(x, 0, 0.9), v(x, 0.42, -0.5), 0.03, WOOD)
			m.ball(v(0, 0.66, 0.0), v(0.36, 0.28, 0.75), g, 9).ball(v(0, 0.7, 0.05), v(0.28, 0.28, 0.6), Color("d8d8a0"))
			m.ball(v(0, 1.0, -0.62), v(0.27, 0.26, 0.4), g, 9)
			m.soft(v(0, 1.28, -0.6), v(0.36, 0.24, 0.42), 0.1, g, 9).soft(v(0, 1.22, -0.16), v(0.28, 0.14, 0.62), 0.06, g, 9).soft(v(0, 1.12, -0.18), v(0.25, 0.07, 0.56), 0.03, Color("d8d8a0"))
			for i in 5:
				for x: float in [-0.12, 0.12]: m.cyl(v(x, 1.1, 0.06 - i * 0.09), 0.018, 0.0, 0.06, WHITE, 0, 0, 4)
			for x: float in [-1.0, 1.0]:
				m.ball(v(x * 0.11, 1.42, -0.5), v(0.075, 0.08, 0.075), g).ball(v(x * 0.11, 1.43, -0.44), v(0.05, 0.05, 0.03), Color("f0e8a0")).ball(v(x * 0.11, 1.43, -0.41), v(0.015, 0.035, 0.01), BLACK)
				for k in 8: m.ball(v(x * 0.12 + cos(k * 0.785) * 0.075, 1.4 + sin(k * 0.785) * 0.07, -0.36), v(0.014, 0.014, 0.01), RED)
				m.bar(v(x * 0.3, 0.86, -0.35), v(x * 0.2, 0.92, 0.12), 0.07, g, 9).bar(v(x * 0.2, 0.52, 0.6), v(x * 0.3, 0.5, 0.95), 0.09, g, 9)
			m.bar(v(0, 0.5, 0.7), v(0.5, 0.12, 1.3), 0.17, g, 9, 0, 7, 0.03)
			for i in 6: m.cyl(v(0, 0.92 + i * 0.05, 0.3 - i * 0.18) if i > 2 else v(0.1 + i * 0.12, 0.55 - i * 0.12, 0.8 + i * 0.16), 0.05, 0.0, 0.1, g.darkened(0.25), 0, 0, 4)
			m.box(v(0, 0.98, 0.2), v(0.42, 0.3, 0.02), Color("e8e0c8")).say(v(0, 0.98, 0.215), v(0, 0, 0), "PIPE\nMONTHLY", 0.1, BLACK)
			m.soft(v(0, 1.45, -0.72), v(0.34, 0.12, 0.3), 0.05, Color("f0c83a")) # a hard hat
		"lostshelf":
			m.size = v(2.6, 2.1, 0.6)
			for y: float in [0.1, 0.75, 1.4, 2.05]: m.box(v(0, y, 0), v(2.6, 0.06, 0.6), WOOD, 17)
			for x: float in [-1.28, 1.28]: m.box(v(x, 1.05, 0), v(0.06, 2.1, 0.6), WOOD, 17)
			var tint: Array = [RED, Color("4a7ac0"), Color("e8c84a"), Color("5a9a5a"), WHITE, Color("a86ac0"), BLACK]
			for r in 3:
				for i in 9:
					var at := v(-1.12 + i * 0.28, 0.14 + r * 0.65, 0.05)
					var c: Color = tint[(i * 3 + r * 5 + n) % 7]
					match n:
						0: m.bar(at + v(0, 0, 0.1), at + v(0.04, 0.5, -0.1), 0.05, c, 0, 0, 6, 0.015).bar(at + v(0.04, 0.5, -0.1), at + v(0.1, 0.52, -0.1), 0.015, WOOD)
						1:
							m.soft(at + v(0, 0.14, 0), v(0.17, 0.2, 0.08), 0.04, c)
							for k in 3: m.bar(at + v(-0.05 + k * 0.05, 0.2, 0), at + v(-0.06 + k * 0.06, 0.34, 0), 0.025, c)
						2: m.box(at + v(0, 0.17, 0.06), v(0.12, 0.34, 0.06), BLACK.lightened((i % 3) * 0.12)).box(at + v(0, 0.28, 0.095), v(0.05, 0.03, 0.01), RED).box(at + v(0, 0.14, 0.095), v(0.07, 0.12, 0.01), STEEL)
						_:
							if i % 3 == 0: m.box(at + v(0, 0.14, 0), v(0.22, 0.28, 0.3), c)
							elif i % 3 == 1: m.ball(at + v(0, 0.15, 0), v(0.13, 0.15, 0.13), c)
							else: m.cyl(at, 0.1, 0.05, 0.36, c)
		"lostheap":
			m.size = v(2.2, 1.0, 1.8)
			for i in 40:
				var a := i * 2.4
				var h := 1.0 - i / 40.0
				m.soft(v(cos(a) * (1.0 - h) * 1.1, h * 0.8 + 0.06, sin(a) * (1.0 - h) * 0.9), v(0.34, 0.16, 0.22), 0.06, Color.from_hsv(fmod(i * 0.37, 1.0), 0.35, 0.75), 15)
		"lostbox":
			m.size = v(0.9, 1.2, 0.7)
			m.box(v(0, 0.35, 0), v(1.0, 0.7, 0.7), WOOD, 17).box(v(0, 0.86, 0), v(0.6, 0.3, 0.4), Color("c8a070"), 9).box(v(0, 1.015, 0), v(0.08, 0.01, 0.41), Color("e8d8b0"))
			m.light(v(0, 1.8, 0.2), Color("ffe0a0"), 0.8, 3.0)
		"rails":
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 10.0)
			for i in int(w / 0.7): m.box(v(-w / 2 + 0.4 + i * 0.7, 0.04, 0), v(0.2, 0.06, 2.0), Color("4a3a2c"), 1)
			for z: float in [-0.65, 0.65]: m.box(v(0, 0.12, z), v(w, 0.1, 0.08), STEEL)
		"traincar":
			m.size = v(0, 0, 0)
			var c := Color("a8382e")
			m.soft(v(0, 1.35, 0), v(7.6, 2.2, 1.9), 0.25, c).box(v(0, 1.02, 0.96), v(7.3, 0.12, 0.02), Color("f0e0b0"))
			m.box(v(0, 0.24, 0), v(7.0, 0.2, 1.5), BLACK).soft(v(0, 2.5, 0), v(7.2, 0.24, 1.6), 0.1, Color("e8e0c8"))
			for x: float in [-2.6, -1.9, 1.9, 2.6]: m.at(v(x, 0.3, 0.72), v(90, 0, 0)).cyl(v(0, 0, 0), 0.26, 0.26, 0.12, STEEL.darkened(0.3), 0, 0, 14).at()
			for i in 6:
				if i in [2]: continue
				m.box(v(-3.0 + i * 1.2, 1.72, 0.955), v(0.86, 0.72, 0.02), Color("ffe6a8"), 0, 0.9)
				for x: float in [-0.34, 0.34]: m.box(v(-3.0 + i * 1.2 + x, 1.72, 0.97), v(0.16, 0.72, 0.02), Color("4a7a5a"), 15)
			m.box(v(-0.6, 1.3, 0.965), v(0.96, 1.86, 0.03), c.darkened(0.25)).box(v(-0.6, 1.7, 0.985), v(0.7, 0.7, 0.01), Color("ffe6a8"), 0, 0.9)
			m.say(v(2.0, 1.2, 0.985), v(0, 0, 0), "P.F.M. No. 1", 0.24, Color("f0e0b0"))
			m.box(v(3.79, 1.8, 0), v(0.04, 0.7, 1.4), Color("ffe6a8"), 0, 0.7).ball(v(3.8, 1.0, 0), v(0.06, 0.2, 0.2), Color("fff6d8"), 0, 2.5)
			m.light(v(0.5, 1.6, 2.0), Color("ffdca0"), 1.6, 6.0)
		"metromap":
			m.size = v(2.0, 1.9, 0.2) if o.has("stand") else v(0, 0, 0)
			if o.has("stand"):
				for x: float in [-0.9, 0.9]: m.bar(v(x, 0, -0.05), v(x, 1.9, -0.05), 0.04, STEEL)
			m.box(v(0, 1.45, 0), v(2.1, 1.3, 0.05), WHITE)
			var cs: Array = [RED, Color("3a6ac0"), Color("4a9a4a"), Color("e8b83a")]
			for i in 4:
				var y := 1.85 - i * 0.24
				m.bar(v(-0.9, y, 0.04), v(-0.2, y, 0.04), 0.022, cs[i]).bar(v(-0.2, y, 0.04), v(0.2, y - 0.18, 0.04), 0.022, cs[i]).bar(v(0.2, y - 0.18, 0.04), v(0.9, y - 0.18, 0.04), 0.022, cs[i])
				for k in 5: m.ball(v(-0.85 + k * 0.42, y - (0.18 if k > 2 else 0.09 if k == 2 else 0.0), 0.06), v(0.035, 0.035, 0.02), WHITE.darkened(0.1))
			m.ball(v(-0.85, 1.85, 0.07), v(0.06, 0.06, 0.03), RED)
		"turnstile":
			m.size = v(0.9, 1.1, 0.5)
			m.box(v(-0.3, 0.5, 0), v(0.3, 1.0, 0.5), STEEL).soft(v(-0.3, 1.03, 0), v(0.34, 0.08, 0.54), 0.03, BLACK)
			for i in 3: m.bar(v(-0.14, 0.86, 0), v(0.36, 0.86 - (i * 0.3 if i < 2 else -0.2), -0.2 + i * 0.2), 0.025, WHITE)
		"quietrug": # for the man downstairs
			m.size = v(0, 0, 0)
			m.soft(v(0, 0.05, 0), v(2.6, 0.1, 1.9), 0.05, Color("7a4a6a"), 15).soft(v(0, 0.09, 0), v(2.2, 0.05, 1.5), 0.02, Color("a8708a"), 15)
			m.say(v(0, 0.125, 0), v(-90, 0, 0), "SHH", 0.7, Color("f0dce8"))
		"traintoken":
			m.size = v(0.4, 0.5, 0.4)
			m.box(v(0, 0.04, 0), v(0.36, 0.08, 0.2), WOOD).at(v(0, 0.24, 0), v(90, 0, 0)).cyl(v(0, -0.02, 0), 0.15, 0.15, 0.04, Color("d8a840"), 0, 0.2, 18).at().say(v(0, 0.24, 0.025), v(0, 0, 0), "90 FT", 0.09, BLACK)
		"ninedollars":
			m.size = v(0.8, 0.6, 0.1)
			m.box(v(0, 1.75, 0), v(0.78, 0.56, 0.04), Color("3a2a20")).box(v(0, 1.75, 0.025), v(0.68, 0.46, 0.01), Color("efe8d2"))
			for i in 3: m.at(v(-0.18 + i * 0.18, 1.77 - i * 0.02, 0.035 + i * 0.006), v(0, 0, -14 + i * 14)).box(v(0, 0, 0), v(0.3, 0.14, 0.004), Color("7aa86a").darkened(i * 0.05)).at()
			m.say(v(0, 1.57, 0.034), v(0, 0, 0), "A JOB", 0.1, BLACK)
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

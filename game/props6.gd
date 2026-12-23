class_name Props6
## Props for Pudding Plaza, the mall time forgot and then remembered and then forgot again.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func fedora(m: Kit.Mesher, at: Vector3, c: Color, k := 1.0, brim := 0.22) -> void:
	m.cyl(at, brim * k, brim * 0.96 * k, 0.02 * k, c, 0, 0, 14).cyl(at + v(0, 0.015, 0) * k, 0.15 * k, 0.12 * k, 0.14 * k, c, 15, 0, 10).cyl(at + v(0, 0.02, 0) * k, 0.154 * k, 0.15 * k, 0.035 * k, Color("8a2f36"), 0, 0, 10)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var has: bool = o.has("c")
	var tag: String = o.get("t", "")
	var n: int = o.get("n", 0)
	match kind:
		"hatwall": # against a wall, as far as the eye can see
			m.size = v(3.4, 2.4, 0.5)
			m.box(v(0, 1.2, -0.2), v(3.4, 2.4, 0.08), Color("4a2f22"), 17)
			var cs := ["33313a", "5a4634", "7a6a58", "2a3a5a", "5a2a34", "3a4a3a", "a89878"]
			for r in 4:
				m.box(v(0, 0.35 + r * 0.55, 0), v(3.3, 0.04, 0.36), WOOD)
				for i in 7:
					fedora(m, v(-1.42 + i * 0.475, 0.38 + r * 0.55, 0), Color(cs[(i * 3 + r * 2 + n) % 7]), 0.95)
		"hatstand": # one hat, on a pillow, under a light
			m.size = v(0.7, 1.4, 0.7)
			m.cyl(v(0, 0, 0), 0.34, 0.28, 0.9, Color("e8e0cc"), 13, 0, 16)
			m.soft(v(0, 0.98, 0), v(0.5, 0.16, 0.5), 0.08, Color("7a2a3a"), 15)
			fedora(m, v(0, 1.08, 0), col if has else Color("33313a"), 1.1, 0.22 if not o.has("wide") else 0.36)
			m.light(v(0, 2.0, 0.4), Color("ffe8c0"), 1.0, 2.6)
		"hatscale": # for measuring brims
			m.size = v(1.3, 1.5, 0.7)
			m.box(v(0, 0.45, 0), v(1.3, 0.9, 0.7), WOOD, 17)
			m.box(v(0, 1.35, -0.25), v(1.0, 0.9, 0.06), Color("e8dcc0"))
			m.say(v(0, 1.62, -0.21), v(0, 0, 0), "FEDORA", 0.12, BLACK)
			m.say(v(0, 1.1, -0.21), v(0, 0, 0), "TRILBY", 0.12, BLACK)
			m.box(v(0, 1.36, -0.21), v(0.9, 0.02, 0.01), RED)
			m.bar(v(-0.4, 0.9, 0.05), v(0.4, 0.9, 0.05), 0.03, Color("c8a040"))
			m.cyl(v(0, 0.9, 0.1), 0.2, 0.2, 0.05, Color("c8a040"), 0, 0.1)
		"segway":
			m.size = v(0.8, 1.4, 0.7)
			m.box(v(0, 0.3, 0), v(0.5, 0.1, 0.5), BLACK)
			for x: float in [-0.35, 0.35]:
				m.at(v(x, 0.26, 0), v(0, 0, 90)).cyl(v(0, -0.05, 0), 0.26, 0.26, 0.1, Color("2a2a2e"), 0, 0, 14).at()
			m.bar(v(0, 0.35, 0.2), v(0, 1.25, 0.1), 0.03, STEEL)
			m.bar(v(-0.28, 1.25, 0.1), v(0.28, 1.25, 0.1), 0.025, BLACK)
			m.ball(v(0, 1.42, 0.08), v(0.09, 0.08, 0.09), Color("5a9aff"), 0, 1.6)
		"escalator": # it goes up. That is all it does
			m.size = v(2.0, 3.4, 5.4)
			for i in 14:
				m.box(v(0, 0.12 + i * 0.11, 2.4 - i * 0.36), v(1.3, 0.24 + i * 0.22, 0.38), STEEL.darkened(0.15 + 0.1 * (i % 2)), 0)
			for x: float in [-0.8, 0.8]:
				for i in 7:
					m.box(v(x, 0.6 + i * 0.44, 2.2 - i * 0.74), v(0.1, 1.1, 0.76), Color("6a7a88"), 10)
				m.bar(v(x, 1.15, 2.6), v(x, 4.0, -2.5), 0.07, BLACK)
			m.box(v(0, 3.3, -2.62), v(1.8, 2.0, 0.12), Color("c8b8a0"), 2)
			m.box(v(0, 1.75, 2.62), v(1.5, 0.3, 0.04), Color("e8c040"))
			m.say(v(0, 1.75, 2.65), v(0, 0, 0), "UP", 0.24, BLACK, "title")
			for x: float in [-0.7, 0.7]: m.bar(v(x, 0, 2.6), v(x, 1.7, 2.6), 0.03, STEEL)
		"mallfountain":
			m.size = v(4.4, 2.0, 4.4)
			m.cyl(v(0, 0, 0), 2.2, 2.1, 0.5, Color("b8a890"), 14, 0, 8)
			m.cyl(v(0, 0.42, 0), 1.9, 1.9, 0.06, Color("4f86a8"), 19, 0.12, 8)
			m.cyl(v(0, 0.4, 0), 0.7, 0.6, 0.6, Color("a89880"), 14, 0, 8)
			m.cyl(v(0, 1.0, 0), 0.25, 0.9, 0.25, Color("b8a890"), 13, 0, 12)
			for i in 26:
				var a := i * 2.4
				m.cyl(v(cos(a) * (1.0 + fmod(i * 0.37, 0.8)), 0.48, sin(a) * (1.0 + fmod(i * 0.37, 0.8))), 0.04, 0.04, 0.01, Color("d8a848"), 0, 0.4, 6)
			m.box(v(0, 1.5, 0), v(0.9, 0.36, 0.05), WHITE)
			m.say(v(0, 1.5, 0.03), v(0, 0, 0), "OUT OF\nORDER", 0.13, RED)
		"kiosk":
			m.size = v(1.8, 1.9, 1.2)
			m.box(v(0, 0.5, 0), v(1.8, 1.0, 1.2), col if has else Color("7a5a9a"))
			for x: float in [-0.8, 0.8]: m.bar(v(x, 1.0, -0.5), v(x, 2.1, -0.5), 0.04, STEEL)
			m.box(v(0, 2.1, -0.5), v(1.9, 0.4, 0.08), col if has else Color("7a5a9a"))
			m.say(v(0, 2.1, -0.45), v(0, 0, 0), tag, 0.16, Color("fff0c0"))
			for i in 18:
				m.box(v(-0.7 + (i % 6) * 0.28, 1.04, -0.3 + (i / 6) * 0.32), v(0.13, 0.06, 0.22), Color.from_hsv(fmod(i * 0.21, 1.0), 0.45, 0.8))
		"directory":
			m.size = v(1.4, 2.2, 0.4)
			m.box(v(0, 1.1, 0), v(1.4, 2.2, 0.25), Color("5a4a6a"))
			m.box(v(0, 1.25, 0.13), v(1.2, 1.6, 0.03), Color("e8e4d0"), 0, 0.35)
			for i in 7:
				m.box(v(-0.38 + (i % 3) * 0.38, 0.8 + (i / 3) * 0.4, 0.15), v(0.32, 0.3, 0.01), Color.from_hsv(i * 0.13, 0.35, 0.75))
			m.say(v(0, 1.95, 0.15), v(0, 0, 0), "YOU ARE HERE\n(SORRY)", 0.11, BLACK)
			m.ball(v(0.1, 1.0, 0.16), v(0.05, 0.05, 0.02), RED, 0, 0.5)
		"santachair":
			m.size = v(1.4, 2.2, 1.2)
			m.soft(v(0, 0.4, 0), v(1.2, 0.8, 1.0), 0.12, Color("a8322e"), 15)
			m.soft(v(0, 1.3, -0.45), v(1.3, 1.9, 0.24), 0.12, Color("a8322e"), 15)
			for x: float in [-0.66, 0.66]:
				m.soft(v(x, 0.7, 0), v(0.18, 0.5, 1.0), 0.08, Color("d8b048"))
				m.ball(v(x, 2.25, -0.45), v(0.12, 0.12, 0.12), Color("d8b048"))
		"xmas":
			m.size = v(1.4, 3.0, 1.4)
			m.cyl(v(0, 0, 0), 0.12, 0.12, 0.3, WOOD)
			for i in 4:
				m.cyl(v(0, 0.3 + i * 0.6, 0), 0.95 - i * 0.2, 0.2 - i * 0.05, 0.85, Color("3a6a44"), 6, 0, 12)
			for i in 26:
				var h := i / 26.0
				var a := i * 2.4
				m.ball(v(cos(a) * (0.9 - h * 0.72), 0.4 + h * 2.2, sin(a) * (0.9 - h * 0.72)), v(0.07, 0.07, 0.07), [Color("ff5a5a"), Color("ffd85a"), Color("6ac8ff")][i % 3], 0, 1.6, 4, 6)
			m.ball(v(0, 2.85, 0), v(0.14, 0.14, 0.14), Color("ffe88a"), 0, 1.8)
			m.light(v(0, 1.4, 1.0), Color("ffc88a"), 0.9, 3.6)
		"gifts":
			m.size = v(1.4, 0.8, 1.0)
			for i in 6:
				var s := 0.3 + (i % 3) * 0.1
				var p := v(-0.45 + (i % 3) * 0.45, s / 2 + (0.36 if i > 2 else 0.0), sin(i * 2.0) * 0.2)
				var c: Color = [Color("c84a4a"), Color("4a8a5a"), Color("d8b048")][i % 3]
				m.box(p, v(s, s, s), c)
				m.box(p, v(s + 0.02, s + 0.02, 0.06), WHITE)
				m.box(p, v(0.06, s + 0.02, s + 0.02), WHITE)
		"candyfence":
			m.size = v(2.0, 0.9, 0.2)
			for i in 5:
				for j in 5:
					m.cyl(v(-0.9 + i * 0.45, j * 0.15, 0), 0.05, 0.05, 0.15, RED if j % 2 else WHITE, 0, 0, 7)
			m.bar(v(-0.95, 0.6, 0), v(0.95, 0.6, 0), 0.025, Color("d8b048"))
		"ropeline": # the queue
			m.size = v(2.0, 1.0, 0.2)
			for x: float in [-0.95, 0.95]:
				m.cyl(v(x, 0, 0), 0.16, 0.13, 0.05, Color("c8a040"))
				m.bar(v(x, 0, 0), v(x, 0.95, 0), 0.03, Color("c8a040"))
			m.bar(v(-0.95, 0.85, 0), v(0, 0.66, 0), 0.03, Color("8a2f36"))
			m.bar(v(0, 0.66, 0), v(0.95, 0.85, 0), 0.03, Color("8a2f36"))
		"shutter": # closed. All of it is closed
			var w: float = o.get("w", 3.0)
			m.size = v(w, 2.6, 0.2)
			for i in 13:
				m.box(v(0, 0.1 + i * 0.2, 0.02 * (i % 2)), v(w, 0.19, 0.08), Color("9a9a94").darkened(0.06 * (i % 2)))
			if tag != "":
				m.box(v(0, 1.4, 0.1), v(minf(w - 0.3, 1.8), 0.6, 0.03), WHITE)
				m.say(v(0, 1.4, 0.12), v(0, 0, 0), tag, o.get("px", 0.17), BLACK)
		"deadplant":
			m.size = v(0.9, 1.2, 0.9)
			m.cyl(v(0, 0, 0), 0.38, 0.45, 0.6, Color("a87a5a"), 0, 0, 10)
			m.cyl(v(0, 0.58, 0), 0.4, 0.4, 0.03, Color("4a3a2a"), 12)
			for i in 7:
				var a := i * TAU / 7
				m.bar(v(0, 0.6, 0), v(cos(a) * 0.35, 1.2, sin(a) * 0.35), 0.02, Color("7a6a3a"))
				m.bar(v(cos(a) * 0.35, 1.2, sin(a) * 0.35), v(cos(a) * 0.55, 0.85, sin(a) * 0.55), 0.03, Color("8a7a40"), 0, 0, 4, 0.01)
		"kiddieride": # a very small saucer. Twenty five cents
			m.size = v(1.4, 1.4, 1.4)
			m.box(v(0, 0.12, 0), v(1.0, 0.24, 1.0), Color("d8b048"))
			m.cyl(v(0, 0.2, 0), 0.12, 0.12, 0.3, STEEL)
			m.cyl(v(0, 0.5, 0), 0.35, 0.72, 0.18, Color("e86a8a"), 0, 0, 18)
			m.cyl(v(0, 0.68, 0), 0.72, 0.36, 0.2, Color("f08aa4"), 0, 0, 18)
			for i in 8:
				m.ball(v(cos(i * TAU / 8) * 0.62, 0.7, sin(i * TAU / 8) * 0.62), v(0.05, 0.05, 0.05), Color("ffe88a"), 0, 1.8, 4, 6)
			m.box(v(0.62, 0.5, 0.62), v(0.2, 1.0, 0.16), Color("4a6ab0"))
			m.say(v(0.62, 0.8, 0.71), v(0, 0, 0), "25c", 0.1, Color("ffe88a"))
		"claw":
			m.size = v(1.0, 2.0, 0.9)
			m.box(v(0, 0.42, 0), v(1.0, 0.84, 0.9), col if has else Color("c84a8a"))
			for x: float in [-0.46, 0.46]:
				for z: float in [-0.4, 0.4]: m.bar(v(x, 0.84, z), v(x, 1.8, z), 0.03, STEEL)
			m.box(v(0, 1.9, 0), v(1.0, 0.22, 0.9), col if has else Color("c84a8a"))
			m.say(v(0, 1.9, 0.46), v(0, 0, 0), "GRABDUCTION", 0.13, Color("ffe88a"))
			for i in 9:
				m.ball(v(-0.3 + (i % 3) * 0.3, 0.95, -0.24 + (i / 3) * 0.24), v(0.13, 0.13, 0.13), [Color("e8e4d8"), Color("8ac0a0"), Color("c89ad8")][i % 3], 15)
			m.bar(v(0.1, 1.8, 0), v(0.1, 1.45, 0), 0.02, STEEL)
			for i in 3: m.bar(v(0.1, 1.45, 0), v(0.1 + cos(i * 2.1) * 0.12, 1.28, sin(i * 2.1) * 0.12), 0.015, STEEL)
			m.box(v(-0.3, 0.66, 0.47), v(0.26, 0.12, 0.06), BLACK)
			m.light(v(0, 1.5, 0.7), Color("ffa0d0"), 0.6, 2.4)
		"prizes":
			m.size = v(3.0, 2.3, 0.8)
			m.box(v(0, 0.5, 0.2), v(3.0, 1.0, 0.5), Color("5a4ab0"))
			m.box(v(0, 1.05, 0.2), v(3.0, 0.08, 0.6), Color("b8d8e8"), 0, 0.2)
			m.box(v(0, 1.6, -0.35), v(3.0, 1.6, 0.08), Color("3a2a6a"))
			for i in 14:
				m.soft(v(-1.3 + (i % 7) * 0.43, 1.3 + (i / 7) * 0.6, -0.2), v(0.26, 0.32, 0.2), 0.1, Color.from_hsv(fmod(i * 0.23, 1.0), 0.5, 0.85), 15)
			m.say(v(0, 0.6, 0.46), v(0, 0, 0), "PRIZES (MOSTLY COMBS)", 0.16, Color("ffe88a"))
		"camerastand":
			m.size = v(0.7, 1.6, 0.7)
			for i in 3:
				m.bar(v(0, 1.2, 0), v(cos(i * 2.1) * 0.34, 0, sin(i * 2.1) * 0.34), 0.025, WOOD)
			m.box(v(0, 1.4, 0), v(0.44, 0.34, 0.4), BLACK)
			m.at(v(0, 1.4, 0.2), v(90, 0, 0)).cyl(v(0, 0, 0), 0.11, 0.13, 0.16, STEEL).at()
		"plushcow":
			m.size = v(0.5, 0.6, 0.5)
			m.ball(v(0, 0.24, 0), v(0.26, 0.24, 0.24), Color("f0ece4"), 18)
			m.ball(v(0, 0.52, 0.06), v(0.17, 0.16, 0.16), Color("f0ece4"), 15)
			m.ball(v(0, 0.46, 0.2), v(0.1, 0.07, 0.06), Color("e8a0b0"))
			for x: float in [-1.0, 1.0]:
				m.ball(v(x * 0.07, 0.56, 0.2), v(0.025, 0.03, 0.015), BLACK)
				m.ball(v(x * 0.17, 0.6, 0.03), v(0.07, 0.035, 0.04), BLACK)
				m.ball(v(x * 0.16, 0.06, 0.2), v(0.08, 0.08, 0.1), BLACK)
		"solder": # a queue of one, and what he has got with him
			m.size = v(0.8, 0.5, 0.6)
			m.box(v(0, 0.24, 0), v(0.6, 0.48, 0.45), Color("5a7a9a"))
			m.box(v(0, 0.5, 0), v(0.62, 0.05, 0.47), WHITE)
			m.cyl(v(0.1, 0.52, 0), 0.07, 0.06, 0.16, Color("c84a3a"))
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

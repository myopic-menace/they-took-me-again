class_name Props23
## Things behind glass, and the things that were meant to keep them there.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func fedora(m: Kit.Mesher, y: float, c: Color, band: Color, s := 1.0) -> void:
	m.cyl(v(0, y, 0), 0.34 * s, 0.34 * s, 0.025, c, 15, 0, 20).cyl(v(0, y + 0.02, 0), 0.19 * s, 0.165 * s, 0.2 * s, c, 15, 0, 16).cyl(v(0, y + 0.02, 0), 0.194 * s, 0.192 * s, 0.06, band, 0, 0, 16).box(v(0, y + 0.02 + 0.2 * s, 0), v(0.05, 0.03, 0.26 * s), c.darkened(0.25))


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	match kind:
		"fj_model": # to scale. Nobody else's scale
			m.size = v(1.7, 0.8, 1.3)
			m.box(v(0, 0.72, 0), v(1.8, 0.05, 1.3), Color("6a4a2e"), 1)
			for q: Array in [[-0.8, -0.55], [0.8, -0.55], [-0.8, 0.55], [0.8, 0.55]]: m.bar(v(q[0], 0, q[1]), v(q[0], 0.7, q[1]), 0.035, Color("4a3220"))
			m.box(v(0, 0.92, -0.15), v(0.9, 0.34, 0.5), Color("d8923a")).say(v(0, 0.92, 0.105), v(0, 0, 0), "CRUNCHY O'S", 0.13, WHITE).box(v(0, 1.11, -0.15), v(0.3, 0.03, 0.2), Color("8ac0e8"), 0, 0.3)
			for q: Array in [[-0.6, 0.3], [0.62, 0.05], [0.5, 0.4]]: m.cyl(v(q[0], 0.745, q[1]), 0.05, 0.04, 0.15, Color("e8e4d8"), 0, 0, 10).ball(v(q[0], 0.9, q[1]), v(0.045, 0.035, 0.045), STEEL)
			m.cyl(v(-0.1, 0.745, 0.38), 0.05, 0.04, 0.15, BLACK, 0, 0, 10).cyl(v(-0.1, 0.9, 0.38), 0.09, 0.09, 0.012, BLACK, 0, 0, 12).cyl(v(-0.1, 0.9, 0.38), 0.05, 0.045, 0.06, BLACK, 0, 0, 12)
			m.bar(v(0.15, 0.755, 0.5), v(0.4, 0.755, 0.56), 0.014, STEEL).bar(v(-0.1, 1.15, 0.3), v(0, 1.12, -0.1), 0.01, Color("c83a3a"))
		"fj_easel":
			m.size = v(0.8, 1.5, 0.5)
			for x: float in [-0.35, 0.35]: m.bar(v(x, 0, 0.18), v(x * 0.4, 1.75, -0.05), 0.03, Color("8a6440"))
			m.bar(v(0, 0, -0.4), v(0, 1.7, -0.06), 0.03, Color("8a6440")).at(v(0, 1.15, 0.1), v(-9, 0, 0)).box(v(0, 0, 0), v(1.1, 0.85, 0.03), Color("26425a")).box(v(-0.1, -0.02, 0.02), v(0.6, 0.02, 0.01), WHITE).box(v(-0.1, 0.24, 0.02), v(0.6, 0.02, 0.01), WHITE).box(v(-0.4, 0.11, 0.02), v(0.02, 0.27, 0.01), WHITE).box(v(0.2, 0.11, 0.02), v(0.02, 0.27, 0.01), WHITE)
			m.say(v(0.0, -0.24, 0.02), v(0, 0, 0), "1. RUN  2. DON'T STOP", 0.11, WHITE, "hand").say(v(0.38, 0.12, 0.02), v(0, 0, 0), "ME", 0.13, Color("ffd84a"), "hand").at()
		"fj_sign":
			m.size = v(2.6, 1.6, 0.4)
			for x: float in [-1.1, 1.1]: m.box(v(x, 0.9, 0), v(0.28, 1.8, 0.28), Color("a89a80"), 13)
			m.box(v(0, 1.15, 0), v(2.3, 1.1, 0.12), Color("5a2a2e")).say(v(0, 1.42, 0.07), v(0, 0, 0), "PUDDING COUNTY", 0.24, Color("e8d090")).say(v(0, 1.12, 0.07), v(0, 0, 0), "MUSEUM", 0.36, Color("e8d090")).say(v(0, 0.8, 0.07), v(0, 0, 0), "FREE", 0.24, WHITE)
		"fj_ladder":
			m.size = v(0.9, 2, 0.5)
			for x: float in [-0.35, 0.35]: m.bar(v(x, 0, 0.5), v(x, 4.4, -0.1), 0.045, Color("c8a040"))
			for i in 9: m.bar(v(-0.35, 0.4 + i * 0.45, 0.45 - i * 0.061), v(0.35, 0.4 + i * 0.45, 0.45 - i * 0.061), 0.035, Color("c8a040"))
		"fj_tow":
			m.size = v(2.0, 1.8, 4.6)
			var c := Color("c86a2a")
			m.box(v(0, 0.55, 0), v(1.9, 0.35, 4.6), BLACK).box(v(0, 1.05, 1.6), v(1.9, 0.75, 1.3), c).box(v(0, 1.35, 0.5), v(1.85, 1.35, 1.1), c).box(v(0, 1.65, 1.06), v(1.6, 0.6, 0.05), Color("2a3a48")).box(v(0.935, 1.65, 0.5), v(0.03, 0.5, 0.8), Color("2a3a48")).box(v(0, 0.85, -1.2), v(1.9, 0.28, 2.2), c.darkened(0.2))
			m.bar(v(0, 0.95, -0.6), v(0, 2.3, -2.2), 0.09, STEEL).bar(v(-0.5, 0.95, -0.4), v(0, 2.3, -2.2), 0.06, STEEL).bar(v(0.5, 0.95, -0.4), v(0, 2.3, -2.2), 0.06, STEEL).bar(v(0, 2.3, -2.2), v(0, 1.1, -2.25), 0.02, BLACK).ball(v(0, 1.05, -2.25), v(0.09, 0.12, 0.09), STEEL)
			m.box(v(0, 2.08, 0.5), v(1.2, 0.12, 0.25), BLACK).ball(v(-0.3, 2.2, 0.5), v(0.16, 0.13, 0.13), Color("ffa030"), 0, 2.2).ball(v(0.3, 2.2, 0.5), v(0.16, 0.13, 0.13), Color("ffa030"), 0, 2.2).say(v(0.96, 0.98, 1.55), v(0, 90, 0), "DOT'S TOWING", 0.24, WHITE)
			for x: float in [-0.9, 0.9]:
				for z: float in [-1.4, 1.5]: m.at(v(x, 0.42, z), v(0, 0, 90)).cyl(v(0, -0.13, 0), 0.42, 0.42, 0.26, BLACK, 0, 0, 14).at()
			for x: float in [-0.65, 0.65]: m.ball(v(x, 0.95, 2.27), v(0.13, 0.13, 0.05), Color("fff4c0"), 0, 1.0)
		"fj_cannon":
			m.size = v(1.1, 1.0, 1.8)
			m.at(v(0, 0.75, 0), v(-14, 0, 0)).at(v(0, 0.75, 0), v(76, 0, 0)).cyl(v(0, -0.7, 0), 0.26, 0.18, 1.7, Color("3a3e44"), 0, 0, 16).cyl(v(0, 0.92, 0), 0.22, 0.22, 0.12, Color("3a3e44"), 0, 0, 16).at()
			for x: float in [-0.45, 0.45]: m.at(v(x, 0.5, 0), v(0, 0, 90)).cyl(v(0, -0.06, 0), 0.5, 0.5, 0.12, Color("6a4a2e"), 1, 0, 18).cyl(v(0, -0.08, 0), 0.12, 0.12, 0.16, BLACK, 0, 0, 12).at()
			m.ball(v(0.7, 0.16, 0.7), v(0.16, 0.16, 0.16), BLACK).ball(v(0.45, 0.16, 0.85), v(0.16, 0.16, 0.16), BLACK)
		"fj_desk":
			m.size = v(3.4, 1.1, 0.9)
			m.box(v(0, 0.52, 0), v(3.4, 1.04, 0.8), Color("6a3a2a"), 1).box(v(0, 1.07, 0), v(3.6, 0.07, 0.95), Color("a87848"), 1).say(v(0, 0.62, 0.41), v(0, 0, 0), "WELCOME", 0.4, Color("e8d090"))
			m.ball(v(0.3, 1.13, 0.2), v(0.09, 0.07, 0.09), Color("e8b83a")).cyl(v(1.2, 1.1, 0.1), 0.18, 0.24, 0.16, Color("a8d0e0"), 0, 0, 14)
			for i in 4: m.box(v(-1.3 + i * 0.3, 1.2, 0), v(0.22, 0.24, 0.05), [Color("c84a4a"), Color("4a7ac8"), Color("e8c040"), Color("4a9a5a")][i])
		"fj_rack":
			m.size = v(1.8, 1.5, 0.5)
			for y: float in [0.3, 0.8, 1.3]:
				m.box(v(0, y, 0), v(1.8, 0.05, 0.45), Color("a87848"), 1)
				for i in 6: m.box(v(-0.7 + i * 0.28, y + 0.12, 0.05), v(0.16, 0.2, 0.16), Color.from_hsv(fmod(i * 0.17 + y, 1.0), 0.5, 0.85))
			for x: float in [-0.88, 0.88]: m.box(v(x, 0.8, 0), v(0.05, 1.6, 0.45), Color("8a6440"), 1)
			m.say(v(0, 1.58, 0.2), v(0, 0, 0), "GIFTS", 0.2, Color("e8d090"))
		"fj_twine":
			m.size = v(2.4, 0.95, 2.4)
			var c := Color("c8a870")
			m.cyl(v(0, 0, 0), 1.5, 1.5, 0.16, Color("6a3a2a"), 1, 0, 24).ball(v(0, 1.15, 0), v(1.05, 1.0, 1.05), c, 15)
			for i in 9: m.at(v(0, 1.15, 0), v(i * 40.0, i * 67.0, i * 23.0)).cyl(v(0, -0.03, 0), 1.07, 1.07, 0.06, c.darkened(0.1 + (i % 3) * 0.05), 15, 0, 24).at()
			m.bar(v(0.6, 0.3, 0.9), v(1.4, 0.18, 1.2), 0.03, c).bar(v(1.4, 0.18, 1.2), v(1.7, 0.02, 0.9), 0.03, c)
		"fj_case": # k is what's in it
			m.size = v(1.0, 0.95, 0.9)
			m.box(v(0, 0.42, 0), v(1.05, 0.84, 0.95), Color("4a3a30"), 1).box(v(0, 0.86, 0), v(1.1, 0.05, 1.0), Color("8a3038"), 15).box(v(0, 0.6, 0.485), v(0.5, 0.18, 0.01), Color("e8d8a0"))
			for q: Array in [[-0.5, -0.45], [0.5, -0.45], [-0.5, 0.45], [0.5, 0.45]]: m.bar(v(q[0], 0.88, q[1]), v(q[0], 1.75, q[1]), 0.018, Color("c8a85a"))
			for z: float in [-0.45, 0.45]: m.bar(v(-0.5, 1.75, z), v(0.5, 1.75, z), 0.018, Color("c8a85a"))
			for x: float in [-0.5, 0.5]: m.bar(v(x, 1.75, -0.45), v(x, 1.75, 0.45), 0.018, Color("c8a85a"))
			m.light(v(0, 1.6, 0.2), Color("fff0c8"), 0.55, 2.6)
			var y := 1.1
			match o.get("k", ""):
				"spoon": m.ball(v(0, 1.3, 0), v(0.2, 0.28, 0.05), Color("d8dce4")).bar(v(0, 1.05, 0), v(0, 0.9, 0), 0.03, Color("d8dce4"))
				"bone": m.bar(v(-0.25, 1.0, 0), v(0.2, 1.25, 0), 0.05, Color("f0e8d0")).ball(v(0.25, 1.3, 0), v(0.22, 0.2, 0.18), Color("a8642a"), 15).ball(v(-0.3, 0.98, 0), v(0.07, 0.07, 0.06), Color("f0e8d0"))
				"bowler": m.cyl(v(0, y, 0), 0.3, 0.3, 0.03, BLACK, 0, 0, 20).ball(v(0, y + 0.05, 0), v(0.2, 0.22, 0.21), BLACK)
				"tophat": m.cyl(v(0, y, 0), 0.3, 0.3, 0.03, BLACK, 0, 0, 20).cyl(v(0, y, 0), 0.19, 0.21, 0.42, BLACK, 0, 0, 18).cyl(v(0, y + 0.02, 0), 0.195, 0.197, 0.07, Color("8a2f36"), 0, 0, 18)
				"deerstalker": m.ball(v(0, y + 0.05, 0), v(0.22, 0.2, 0.24), Color("8a7048"), 16).box(v(0, y, 0.24), v(0.26, 0.03, 0.2), Color("8a7048"), 16).box(v(0, y, -0.24), v(0.26, 0.03, 0.2), Color("8a7048"), 16)
				"crown":
					m.cyl(v(0, y, 0), 0.2, 0.22, 0.14, Color("e8b83a"), 0, 0.15, 16)
					for i in 7: m.ball(v(cos(i * TAU / 7) * 0.2, y + 0.22, sin(i * TAU / 7) * 0.2), v(0.05, 0.1, 0.05), Color("f0d040"), 0, 0.1)
				"viking":
					m.ball(v(0, y, 0), v(0.21, 0.22, 0.22), Color("9aa2a8"))
					for x: float in [-1.0, 1.0]: m.bar(v(x * 0.18, y + 0.06, 0), v(x * 0.34, y + 0.3, 0), 0.05, Color("e8e0c4"), 0, 0, 8, 0.01)
				"cow":
					fedora(m, y, Color("8a5a34"), Color("f0ece0"), 1.05)
					for x: float in [-0.2, 0.2]: m.ball(v(x, y + 0.02, 0.1), v(0.06, 0.02, 0.06), BLACK)
		"fj_churn":
			m.size = v(0.8, 0.95, 0.8)
			m.cyl(v(0, 0, 0), 0.34, 0.24, 0.9, Color("a87848"), 1, 0, 14).cyl(v(0, 0.2, 0), 0.325, 0.31, 0.06, STEEL, 0, 0, 14).cyl(v(0, 0.65, 0), 0.275, 0.26, 0.06, STEEL, 0, 0, 14).bar(v(0, 0.9, 0), v(0, 1.7, 0), 0.035, Color("8a6440"))
		"fj_mannequin":
			m.size = v(0.7, 0.95, 0.7)
			var c := col if has else Color("3a4a5a")
			m.cyl(v(0, 0, 0), 0.32, 0.32, 0.08, Color("6a3a2a"), 1, 0, 18)
			for x: float in [-0.1, 0.1]: m.bar(v(x, 0.08, 0), v(x, 0.85, 0), 0.075, BLACK)
			m.soft(v(0, 1.12, 0), v(0.44, 0.62, 0.28), 0.1, c, 16).ball(v(0, 1.6, 0), v(0.13, 0.17, 0.14), Color("e8dcc8")).cyl(v(0, 1.72, 0), 0.24, 0.24, 0.02, BLACK, 0, 0, 18).cyl(v(0, 1.73, 0), 0.15, 0.16, 0.26, BLACK, 0, 0, 16)
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.22, 1.36, 0), v(x * 0.36, 1.05, 0.1), 0.06, c, 16).bar(v(x * 0.36, 1.05, 0.1), v(x * 0.2, 0.95, 0.24), 0.05, c, 16)
		"fj_key":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.75, 0), v(0.8, 0.34, 0.03), WHITE).say(v(0, 1.75, 0.02), v(0, 0, 0), "KEY", 0.28, BLACK).ball(v(0, 1.42, 0.03), v(0.03, 0.03, 0.04), STEEL).cyl(v(0, 1.26, 0.05), 0.02, 0.02, 0.14, Color("e8b83a"), 0, 0.3).ball(v(0, 1.36, 0.05), v(0.08, 0.08, 0.02), Color("e8b83a"), 0, 0.3).box(v(0.04, 1.27, 0.05), v(0.08, 0.03, 0.02), Color("e8b83a"), 0, 0.3)
		"fj_screens":
			m.size = v(2.4, 1.2, 0.8)
			m.box(v(0, 0.4, 0), v(2.4, 0.8, 0.8), Color("5a5a60")).box(v(0, 0.83, 0.05), v(2.5, 0.06, 0.95), Color("8a8a90"))
			for i in 6:
				var at := v(-0.78 + (i % 3) * 0.78, 1.16 + (i / 3) * 0.56, -0.15)
				m.box(at, v(0.74, 0.54, 0.4), Color("3a3a42")).box(at + v(0, 0, 0.21), v(0.62, 0.42, 0.01), Color("5a7a8a") if i != 4 else Color("e8a0b8"), 0, 0.9)
				if i != 4: m.box(at + v(-0.1 + (i % 2) * 0.2, -0.08, 0.22), v(0.2, 0.09, 0.01), Color("9ab8c4"), 0, 0.9)
			m.light(v(0, 1.4, 0.8), Color("a0c8e0"), 0.8, 4.0)
		"fj_beam": # it isn't what he thinks it is
			m.size = v(0, 0, 0)
			m.box(v(0, 0.55, 0), v(5.8, 0.035, 0.035), Color("ff2a2a"), 0, 2.4).box(v(0, 0.02, 0), v(5.8, 0.01, 0.12), Color("ff4a3a"), 0, 0.7)
		"fj_posts": # what it comes out of
			m.size = v(0, 0, 0)
			for x: float in [-2.9, 2.9]: m.box(v(x, 0.55, 0), v(0.12, 0.24, 0.2), Color("4a4a54")).ball(v(x, 0.72, 0), v(0.05, 0.05, 0.05), Color("ff4a3a"), 0, 1.5)
		"fj_plaque":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.5, 0), v(0.9, 0.55, 0.03), Color("c8a85a"))
			for i in 4: m.box(v(0, 1.64 - i * 0.1, 0.02), v(0.7 - (i % 2) * 0.15, 0.03, 0.01), Color("4a3a20"))
		"fj_safe":
			m.size = v(2.6, 2.6, 0.5)
			m.at(v(0, 1.45, 0.1), v(90, 0, 0)).cyl(v(0, -0.05, 0), 1.42, 1.42, 0.3, Color("5a646e"), 0, 0, 32).cyl(v(0, 0.2, 0), 1.25, 1.2, 0.16, Color("98a4b0"), 0, 0.03, 32).cyl(v(0, 0.35, 0), 0.34, 0.3, 0.14, Color("3a424c"), 0, 0, 20).at()
			for i in 12: m.ball(v(cos(i * TAU / 12) * 1.05, 1.45 + sin(i * TAU / 12) * 1.05, 0.47), v(0.07, 0.07, 0.05), Color("5a646e"))
			for i in 5: m.bar(v(0, 1.45, 0.62), v(cos(i * TAU / 5 + 0.3) * 0.62, 1.45 + sin(i * TAU / 5 + 0.3) * 0.62, 0.62), 0.05, Color("d8dce4")).ball(v(cos(i * TAU / 5 + 0.3) * 0.66, 1.45 + sin(i * TAU / 5 + 0.3) * 0.66, 0.62), v(0.09, 0.09, 0.09), BLACK)
		"fj_first": # there's velvet
			m.size = v(1.1, 0.95, 1.1)
			m.cyl(v(0, 0, 0), 0.7, 0.62, 0.14, Color("d8d0c0"), 13, 0, 24).cyl(v(0, 0.14, 0), 0.4, 0.36, 0.72, Color("e8e2d4"), 13, 0, 20).cyl(v(0, 0.86, 0), 0.5, 0.5, 0.08, Color("d8d0c0"), 13, 0, 24).ball(v(0, 0.96, 0), v(0.38, 0.09, 0.34), Color("8a2f46"), 15)
			for q: Array in [[-1.3, -1.0], [1.3, -1.0], [-1.3, 1.1], [1.3, 1.1]]: m.cyl(v(q[0], 0, q[1]), 0.12, 0.12, 0.03, Color("c8a85a"), 0, 0, 14).bar(v(q[0], 0, q[1]), v(q[0], 0.85, q[1]), 0.03, Color("c8a85a")).ball(v(q[0], 0.9, q[1]), v(0.05, 0.05, 0.05), Color("c8a85a"))
			m.light(v(0, 2.4, 0.4), Color("ffe8b0"), 1.8, 5.0)
		"fj_hat":
			m.size = v(0, 0, 0)
			fedora(m, 1.06, Color("d8c8a8"), Color("a83a5a"), 1.0)
			m.bar(v(0.17, 1.12, 0), v(0.26, 1.42, -0.12), 0.03, Color("a83a5a"), 15, 0, 6, 0.006)
		_:
			Props24.build(kind, m, o)

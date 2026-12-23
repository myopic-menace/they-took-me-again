class_name Props8
## Props for Human-Con.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	match kind:
		"humanrack": # people, on hangers
			m.size = v(2.6, 1.9, 0.6)
			for x: float in [-1.25, 1.25]:
				m.bar(v(x, 0, 0), v(x, 1.85, 0), 0.04, STEEL).box(v(x, 0.03, 0), v(0.1, 0.06, 0.6), STEEL)
			m.bar(v(-1.25, 1.85, 0), v(1.25, 1.85, 0), 0.035, STEEL)
			var cs := ["ecc4aa", "a87250", "e0ac88", "7a5038", "e6b498"]
			var ts := ["4a6a8a", "a83a32", "46505c", "b4687c", "5a7a4a"]
			for i in 5:
				var x := -1.0 + i * 0.5
				m.at(v(x, 0, 0), v(0, 35, 0))
				m.soft(v(0, 1.62, 0), v(0.22, 0.28, 0.06), 0.03, Color(cs[i]))
				m.ball(v(-0.05, 1.66, 0.03), v(0.02, 0.02, 0.02), BLACK).ball(v(0.05, 1.66, 0.03), v(0.02, 0.02, 0.02), BLACK)
				m.soft(v(0, 1.18, 0), v(0.44, 0.56, 0.08), 0.03, Color(ts[i]), 15)
				m.soft(v(-0.1, 0.6, 0), v(0.16, 0.62, 0.07), 0.03, Color("4a4038")).soft(v(0.1, 0.6, 0), v(0.16, 0.62, 0.07), 0.03, Color("4a4038"))
				m.at()
		"humanscreen": # the footage, on a loop
			m.size = v(3.8, 2.9, 0.4)
			for x: float in [-1.7, 1.7]: m.bar(v(x, 0, 0), v(x, 0.9, 0), 0.05, STEEL)
			m.box(v(0, 1.9, -0.05), v(3.8, 2.1, 0.1), BLACK)
			m.box(v(0, 1.9, 0.01), v(3.6, 1.9, 0.02), Color("6a7a58"), 9, 0.7)
			m.box(v(0, 2.45, 0.02), v(3.6, 0.8, 0.02), Color("a8b8a0"), 9, 0.7)
			m.box(v(-1.1, 1.95, 0.03), v(0.9, 0.8, 0.02), Color("7a6a58"), 0, 0.5)
			m.box(v(0.3, 1.75, 0.04), v(0.34, 0.66, 0.02), Color("2b2a30"), 0, 0.3)
			m.box(v(0.3, 2.18, 0.04), v(0.2, 0.22, 0.02), Color("d8b094"), 0, 0.5)
			m.box(v(0.3, 2.32, 0.05), v(0.36, 0.07, 0.02), Color("201e26"), 0, 0.2).box(v(0.3, 2.4, 0.05), v(0.2, 0.12, 0.02), Color("201e26"), 0, 0.2)
			for x: float in [0.22, 0.4]: m.box(v(x, 1.28, 0.04), v(0.09, 0.3, 0.02), Color("d8b094"), 0, 0.5)
			m.say(v(-1.3, 2.7, 0.06), v(0, 0, 0), "REC", 0.16, Color("e04a3a"), "pc")
			m.light(v(0, 1.8, 1.0), Color("c8e0b0"), 1.0, 4.0)
		"coatman": # the most human human
			m.size = v(0.6, 1.8, 0.6)
			m.cyl(v(0, 0, 0), 0.3, 0.26, 0.05, Color("6a4a34")).bar(v(0, 0, 0), v(0, 1.75, 0), 0.03, Color("6a4a34"))
			m.cyl(v(0, 0.45, 0), 0.34, 0.2, 0.95, Color("7a6a50"), 15, 0, 12)
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.2, 1.36, 0), v(x * 0.32, 0.8, 0.04), 0.075, Color("7a6a50"), 15)
			Props6.fedora(m, v(0, 1.68, 0), Color("3a3a42"), 1.1)
			m.box(v(0.1, 1.2, 0.27), v(0.16, 0.2, 0.02), WHITE).say(v(0.1, 1.2, 0.285), v(0, 0, 0), "1", 0.14, BLACK)
		"basementman": # the poster, signed
			m.size = v(1.0, 1.3, 0.1)
			m.box(v(0, 1.5, 0), v(0.96, 1.24, 0.03), Color("2a1c45"))
			m.box(v(0, 1.6, 0.02), v(0.8, 0.8, 0.01), Color("5a6a48"), 9)
			m.soft(v(0.05, 1.5, 0.03), v(0.26, 0.44, 0.01), 0.004, Color("201e26")).ball(v(0.05, 1.8, 0.03), v(0.09, 0.1, 0.01), Color("c8a088"))
			m.box(v(0.05, 1.89, 0.04), v(0.28, 0.04, 0.01), Color("181620")).box(v(0.05, 1.94, 0.04), v(0.15, 0.08, 0.01), Color("181620"))
			m.say(v(0, 1.05, 0.03), v(0, 0, 0), "I WANT TO\nBELIEVE IN\nELBOWS", 0.09, Color("8affc8"))
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

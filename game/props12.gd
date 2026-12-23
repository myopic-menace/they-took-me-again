class_name Props12
## Props for Pudding Lanes as it was in 1989, and for two birthday parties.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var tag: String = o.get("t", "")
	match kind:
		"partyfort": # a table with a blanket over it, and room for one underneath
			m.size = v(2.4, 0.9, 1.1)
			var cloth := Color("7a5ab0") if not o.has("alien") else Color("5ab0a0")
			m.box(v(0, 0.86, -0.1), v(2.5, 0.05, 1.3), cloth, 15)
			for x: float in [-1.24, 1.24]: m.box(v(x, 0.44, -0.1), v(0.04, 0.84, 1.3), cloth.darkened(0.12), 15)
			m.box(v(0, 0.44, -0.74), v(2.5, 0.84, 0.04), cloth.darkened(0.2), 15)
			m.box(v(-0.95, 0.44, 0.56), v(0.62, 0.84, 0.04), cloth.darkened(0.06), 15).box(v(0.95, 0.44, 0.56), v(0.62, 0.84, 0.04), cloth.darkened(0.06), 15)
			for i in 9: m.ball(v(-1.0 + (i % 5) * 0.5, 0.89, -0.5 + (i / 5) * 0.75), v(0.07, 0.012, 0.07), Color("ffe08a") if i % 2 else WHITE, 0, 0, 3, 7)
			m.cyl(v(-0.75, 0.89, 0.1), 0.14, 0.15, 0.02, WHITE).cyl(v(0.85, 0.89, -0.2), 0.05, 0.06, 0.13, Color("5ab8e0"))
			m.box(v(0, 0.02, 0.1), v(1.6, 0.03, 0.9), Color("3a3048"), 15)
			if o.has("alien"): # a cake, of a sort
				m.soft(v(0.2, 1.0, -0.15), v(0.6, 0.24, 0.6), 0.1, Props3.GOO, 0, 0.35)
				for i in 5: m.bar(v(0.02 + i * 0.09, 1.1, -0.15), v(0.02 + i * 0.09, 1.3, -0.15), 0.014, Color("ffb0d0")).ball(v(0.02 + i * 0.09, 1.33, -0.15), v(0.022, 0.035, 0.022), Color("8ad8ff"), 0, 3.0, 4, 6)
			else:
				m.bar(v(0.62, 0.0, 0.62), v(0.62, 0.9, 0.62), 0.015, STEEL)
				m.box(v(0, 0.76, 0.6), v(0.62, 0.17, 0.02), Color("d8c8a0")).say(v(0, 0.76, 0.62), v(0, 0, 0), "BASE", 0.17, Color("5a3a2a"), "hand")
		"rocketcake": # it's meant to be a rocket
			m.size = v(1.4, 1.3, 0.9)
			m.box(v(0, 0.72, 0), v(1.4, 0.05, 0.9), WHITE, 15).box(v(0, 0.4, 0.44), v(1.4, 0.62, 0.02), Color("e8b0c8"), 15)
			Props.legs(m, 1.3, 0.8, 0.7, WOOD, 0.04)
			m.at(v(0, 0.86, 0), v(0, 0, -86)).cyl(v(0, -0.45, 0), 0.17, 0.15, 0.62, Color("f0e8e0"), 0, 0, 12).cyl(v(0, 0.17, 0), 0.15, 0.02, 0.27, Color("e06a5a"), 0, 0, 12).at()
			for z: float in [-0.2, 0.2]: m.box(v(-0.36, 0.82, z), v(0.2, 0.08, 0.14), Color("e06a5a"))
			for i in 5: m.bar(v(-0.3 + i * 0.13, 0.98, 0), v(-0.3 + i * 0.13, 1.14, 0), 0.012, Color("8ac8ff")).ball(v(-0.3 + i * 0.13, 1.17, 0), v(0.02, 0.035, 0.02), Color("ffc860"), 0, 3.0, 4, 6)
			m.light(v(0, 1.4, 0.2), Color("ffb060"), 0.7, 3.0)
		"partybanner": # on a wall. `up` is how much of it is
			m.size = v(0, 0, 0)
			var fell: float = -16.0 if int(o.get("up", 1)) == 0 else 0.0
			m.at(v(-1.7, 2.0, 0.05), v(0, 0, fell)).box(v(1.7, 0, 0), v(3.5, 0.5, 0.02), Color("f0e4c8"), 15).say(v(1.7, 0, 0.02), v(0, 0, 0), tag, 0.27, Color("c84a6a"), "title")
			for i in 8: m.cyl(v(0.1 + i * 0.45, -0.38, 0.01), 0.0, 0.11, 0.14, [RED, Color("ffc864"), Color("5aa0d8"), Color("7ac87a")][i % 4], 0, 0, 3)
			m.at()
		"wagon": # brown, with wood on the side
			m.size = v(1.8, 1.55, 4.5)
			var w := Color("8a5a4a")
			m.soft(v(0, 0.6, 0), v(1.78, 0.62, 4.5), 0.14, w).soft(v(0, 1.12, -0.55), v(1.54, 0.64, 3.1), 0.16, w.lightened(0.06))
			for x: float in [-1.0, 1.0]:
				m.box(v(x * 0.9, 0.62, -0.1), v(0.02, 0.26, 3.9), Color("a87a4a"), 1)
				m.box(v(x * 0.775, 1.15, -0.55), v(0.01, 0.34, 2.7), Color("26333c"))
				for z: float in [-1.0, 0.0]: m.box(v(x * 0.78, 1.15, z), v(0.012, 0.36, 0.07), w)
				for z: float in [-1.45, 1.45]: m.at(v(x * 0.8, 0.32, z), v(0, 0, 90)).cyl(v(0, -0.11, 0), 0.32, 0.32, 0.22, BLACK).cyl(v(0, -0.12, 0), 0.19, 0.19, 0.24, WHITE.darkened(0.15)).at()
				m.box(v(x * 0.62, 0.66, 2.25), v(0.34, 0.2, 0.04), Color("ffe8b0"), 0, 1.2).box(v(x * 0.7, 0.66, -2.25), v(0.2, 0.24, 0.04), Color("c83a30"), 0, 0.6)
				m.bar(v(x * 0.6, 1.5, -1.8), v(x * 0.6, 1.5, 0.6), 0.02, STEEL)
			m.box(v(0, 0.62, 2.26), v(0.8, 0.2, 0.03), STEEL)
			m.box(v(0, 0.4, 2.28), v(1.7, 0.12, 0.08), STEEL).box(v(0, 0.4, -2.28), v(1.7, 0.12, 0.08), STEEL)
			m.box(v(0, 0.55, -2.29), v(0.46, 0.18, 0.02), WHITE).say(v(0, 0.55, -2.31), v(0, 180, 0), "BARB 1", 0.12, Color("2a4a8a"))
			m.at(v(0, 1.2, 0.98), v(-32, 0, 0)).box(v(0, 0, 0), v(1.36, 0.5, 0.02), Color("26333c")).at()
			m.box(v(0, 1.12, 0.86), v(0.06, 0.1, 0.01), Color("5ac86a"), 0, 0.4)
		"scoresheet": # hung over the lanes
			m.size = v(0, 0, 0)
			m.box(v(0, 2.75, 0.06), v(4.6, 0.62, 0.1), Color("1c2430")).box(v(0, 2.75, 0.12), v(4.4, 0.46, 0.01), Color("f0e8d0"), 0, 0.35)
			m.say(v(-1.75, 2.75, 0.14), v(0, 0, 0), "BARB", 0.26, Color("b83a6a"), "hand")
			for i in 11: m.say(v(-1.0 + i * 0.28, 2.75, 0.14), v(0, 0, 0), "X", 0.28, Color("2a3a8a"), "hand") if o.has("done") else m.box(v(-1.0 + i * 0.28, 2.75, 0.13), v(0.22, 0.3, 0.004), WHITE)
		"shoewall": # the counter's pigeonholes: rights only
			m.size = v(3.6, 2.0, 0.4)
			m.box(v(0, 1.0, -0.17), v(3.6, 2.0, 0.05), WOOD.darkened(0.2), 1)
			for i in 6: m.box(v(0, 0.02 + i * 0.39, 0), v(3.6, 0.04, 0.38), WOOD, 1)
			for i in 10: m.box(v(-1.8 + i * 0.4, 1.0, 0), v(0.03, 2.0, 0.38), WOOD, 1)
			for r in 5:
				for i in 9:
					if (i * 7 + r * 3) % 8 == 0: continue
					var c: Color = [RED, Color("3a6ab0"), Color("d8c8a0"), Color("4a8a5a")][(i + r * 2) % 4]
					m.soft(v(-1.62 + i * 0.4, 0.11 + r * 0.39, 0.04), v(0.13, 0.1, 0.28), 0.04, c).box(v(-1.62 + i * 0.4, 0.06 + r * 0.39, 0.04), v(0.13, 0.02, 0.29), WHITE)
		"fallenpins":
			m.size = v(0, 0, 0)
			for i in 10:
				var a := i * 2.4
				var p := v(cos(a) * (0.2 + i * 0.07), 0.1, sin(a) * (0.2 + i * 0.09))
				m.bar(p, p + v(cos(a * 1.7), 0, sin(a * 1.7)) * 0.32, 0.06, WHITE, 0, 0, 7, 0.03)
			m.ball(v(0.1, 0.14, 0.5), v(0.13, 0.13, 0.13), Color("d86ab0"), 0, 0.1)
			m.cyl(v(0.1, 0.03, 0.5), 0.5, 0.5, 0.01, Color("cfe8f4"), 0, 0.3, 16)
		"cassettes":
			m.size = v(0.5, 0.9, 0.4)
			m.box(v(0, 0.44, 0), v(0.5, 0.88, 0.36), Color("4a4a50")).box(v(0, 0.95, 0), v(0.44, 0.24, 0.16), Color("2a2a2e"))
			for x: float in [-0.12, 0.12]: m.at(v(x, 0.95, 0.09), v(90, 0, 0)).cyl(v(0, 0, 0), 0.08, 0.08, 0.02, STEEL).at()
			m.bar(v(0.15, 1.05, 0), v(0.35, 1.5, 0), 0.01, STEEL)
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

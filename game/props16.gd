class_name Props16
## Props for a day in office.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const WOOD := Props.WOOD


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func _norb(m: Kit.Mesher, y: float) -> void: # what shows of him
	m.cyl(v(0, y, 0), 0.24, 0.23, 0.02, Color("26242c"), 15, 0, 18).cyl(v(0, y + 0.015, 0), 0.165, 0.13, 0.15, Color("26242c"), 15, 0, 14).cyl(v(0, y + 0.02, 0), 0.168, 0.163, 0.035, Color("8a2f36"), 0, 0, 14)
	for x: float in [-1.0, 1.0]:
		m.ball(v(x * 0.075, y - 0.13, 0.36), v(0.06, 0.06, 0.03), WHITE, 0, 0.35).ball(v(x * 0.075, y - 0.13, 0.385), v(0.022, 0.022, 0.012), BLACK)
		for i in 8:
			var a := i * TAU / 8
			var b := (i + 1) * TAU / 8
			m.bar(v(x * 0.075 + cos(a) * 0.066, y - 0.13 + sin(a) * 0.066, 0.385), v(x * 0.075 + cos(b) * 0.066, y - 0.13 + sin(b) * 0.066, 0.385), 0.01, BLACK, 0, 0, 4)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	match kind:
		"bushnorb":
			m.size = v(0.8, 1.1, 0.8)
			var leaf := Color("567a3c")
			for i in 6: m.ball(v(cos(i * 1.4) * 0.26, 0.42 + (i % 3) * 0.13, sin(i * 1.4) * 0.22 - 0.04), v(0.33, 0.32, 0.31), leaf.lightened(i * 0.02), 6, 0, 5, 8)
			for x: float in [-0.14, 0.14]: m.box(v(x, 0.05, 0.14), v(0.12, 0.1, 0.28), Color("3a2a1e"))
			_norb(m, 0.93)
			m.bar(v(0.3, 0.52, 0.3), v(0.42, 0.62, 0.42), 0.035, Color("e0ac8c")).box(v(0.45, 0.68, 0.45), v(0.13, 0.2, 0.06), Color("2a2a2e")).ball(v(0.45, 0.8, 0.45), v(0.025, 0.025, 0.025), Color("ff4a3a"), 0, 2.0) # it's all going on tape
		"pottednorb":
			m.size = v(0.7, 1.4, 0.7)
			m.cyl(v(0, 0, 0), 0.24, 0.33, 0.42, Color("a85a3a"), 0, 0, 14).cyl(v(0, 0.4, 0), 0.36, 0.36, 0.06, Color("b8683f"), 0, 0, 14)
			for i in 6: m.ball(v(cos(i * 1.4) * 0.22, 0.72 + (i % 3) * 0.13, sin(i * 1.4) * 0.18 - 0.04), v(0.29, 0.28, 0.27), Color("4e7440").lightened(i * 0.02), 6, 0, 5, 8)
			for i in 11:
				var a := i * TAU / 11
				m.bar(v(cos(a) * 0.12, 0.8, sin(a) * 0.12), v(cos(a) * 0.52, 0.98 + (i % 3) * 0.1, sin(a) * 0.52), 0.035, Color("6a9450"), 6, 0, 5, 0.01)
			_norb(m, 1.2)
		"crust":
			m.size = v(0.3, 0.1, 0.3)
			m.cyl(v(0, 0.005, 0), 0.3, 0.3, 0.006, Color("9ac4cc"), 0, 0.15, 16)
			m.box(v(0, 0.05, 0), v(0.24, 0.07, 0.2), Color("f4e8c4"), 0, 0.25).box(v(0, 0.05, -0.11), v(0.26, 0.08, 0.04), Color("b87a3a"), 0, 0.1).box(v(0.13, 0.05, 0), v(0.04, 0.08, 0.22), Color("b87a3a"), 0, 0.1)
		"pressstand":
			m.size = v(1.3, 0.6, 0.6)
			m.box(v(0, 0.16, 0), v(1.3, 0.32, 0.6), WOOD, 17).box(v(0, 0.18, 0.31), v(0.9, 0.2, 0.02), Color("e8b83a")).say(v(0, 0.18, 0.325), v(0, 0, 0), "NO BREAD PLEASE", 0.1, BLACK)
			for i in 4:
				var x := -0.33 + i * 0.22
				m.bar(v(x, 0.32, 0.12), v(x * 0.5, 0.74 + (i % 2) * 0.07, -0.06), 0.014, STEEL).ball(v(x * 0.5, 0.78 + (i % 2) * 0.07, -0.08), v(0.05, 0.06, 0.05), [Color("a83238"), Color("2a2a2e"), Color("3a5a8a"), Color("3a7a4a")][i])
		"surveystake":
			m.size = v(0.3, 0.9, 0.3)
			m.bar(v(0, 0, 0), v(0.02, 0.85, 0), 0.028, Color("d8b078"), 1).box(v(0.15, 0.74, 0.0), v(0.28, 0.17, 0.02), Color("ff6a2a"), 0, 0.5).ball(v(0, 0.02, 0), v(0.12, 0.04, 0.12), Color("6a5236"), 12)
		"pavesign":
			m.size = v(2.0, 1.4, 0.2)
			for x: float in [-0.8, 0.8]: m.box(v(x, 0.45, -0.04), v(0.08, 0.9, 0.08), WOOD, 1)
			m.box(v(0, 0.98, 0), v(2.0, 0.86, 0.06), Color("f0b820")).say(v(0, 1.2, 0.04), v(0, 0, 0), "COMING SOON", 0.17, BLACK).say(v(0, 0.95, 0.04), v(0, 0, 0), "40 PARKING SPACES", 0.17, BLACK).say(v(0, 0.71, 0.04), v(0, 0, 0), "PAVERLY & SONS", 0.12, Color("7a3a1a"))
		"pavetruck":
			m.size = v(2.2, 2.2, 5.0)
			var y := Color("e8a020")
			m.soft(v(0, 1.15, 1.75), v(2.0, 1.5, 1.4), 0.15, y).box(v(0, 1.45, 2.46), v(1.6, 0.6, 0.04), Color("2a3a44"), 0, 0.15)
			for x: float in [-1.0, 1.0]: m.box(v(x * 1.01, 1.45, 1.8), v(0.03, 0.55, 0.8), Color("2a3a44"), 0, 0.15).ball(v(x * 0.7, 0.75, 2.47), v(0.13, 0.13, 0.04), Color("fff0c0"), 0, 1.0)
			m.box(v(0, 0.55, -0.4), v(1.9, 0.25, 4.6), Color("3a3a3e"))
			m.at(v(0, 1.3, -1.0), v(-5, 0, 0)).box(v(0, 0, 0), v(2.0, 1.1, 3.4), y.darkened(0.12), 0).box(v(0, 0.56, 0), v(1.8, 0.06, 3.2), Color("141414")).at()
			for i in 7: m.ball(v(-0.6 + (i % 3) * 0.6, 1.92, -2.1 + i * 0.36), v(0.42, 0.14, 0.4), Color("1c1a1c"), 12)
			for q: Vector3 in [v(-0.95, 0.42, 1.7), v(0.95, 0.42, 1.7), v(-0.95, 0.42, -1.0), v(0.95, 0.42, -1.0), v(-0.95, 0.42, -2.0), v(0.95, 0.42, -2.0)]: m.at(q, v(0, 0, 90)).cyl(v(0, -0.14, 0), 0.42, 0.42, 0.28, Color("1e1e20"), 0, 0, 14).cyl(v(0, -0.15, 0), 0.2, 0.2, 0.3, Color("8a8a8e"), 0, 0, 10).at()
			for x: float in [-1.0, 1.0]: m.at(v(x * 1.03, 1.3, -1.0), v(0, x * 90, 0)).say(v(0, 0, 0), v(0, 0, 0), "PAVERLY & SONS", 0.3, BLACK).say(v(0, -0.32, 0), v(0, 0, 0), "\"FLAT'S BEST.\"", 0.18, BLACK).at()
			m.ball(v(0, 2.0, 1.75), v(0.14, 0.12, 0.14), Color("ff9a2a"), 0, 1.6)
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

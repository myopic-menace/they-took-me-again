class_name Props24
## What a Tuesday needs.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var tag: String = o.get("t", "")
	match kind:
		"lo_cart":
			m.size = v(2.4, 0.95, 0.9)
			m.box(v(0, 0.62, 0), v(2.3, 0.75, 0.85), Color("c8443a")).box(v(0, 1.02, 0), v(2.45, 0.07, 1.0), Color("f4e8d0")).say(v(0, 0.62, 0.44), v(0, 0, 0), "FREE TENDER TUESDAY", 0.27, Color("ffe08a"))
			for x: float in [-0.75, 0.75]: m.at(v(x, 0.24, 0), v(90, 0, 0)).cyl(v(0, -0.46, 0), 0.24, 0.24, 0.92, BLACK, 0, 0, 14).at()
			for x: float in [-1.12, 1.12]: m.bar(v(x, 1.0, -0.4), v(x, 2.35, -0.4), 0.03, WHITE)
			for i in 8: m.at(v(-1.05 + i * 0.3, 2.35, 0.05), v(14, 0, 0)).box(v(0, 0, 0), v(0.3, 0.04, 1.2), Color("c8443a") if i % 2 else Color("f4e8d0")).at()
			m.box(v(0.5, 1.09, 0.05), v(0.8, 0.04, 0.5), STEEL)
			for i in 6: m.at(v(0.24 + (i % 3) * 0.24, 1.14, -0.05 + (i / 3) * 0.2), v(0, i * 31.0, 0)).ball(v(0, 0, 0), v(0.11, 0.035, 0.05), Color("c8842e"), 15).at()
			m.box(v(-0.7, 1.2, 0.1), v(0.5, 0.3, 0.03), WHITE).say(v(-0.7, 1.2, 0.12), v(0, 0, 0), "ONE EACH", 0.13, BLACK).light(v(0, 1.9, 0.4), Color("ffe0a0"), 0.5, 4.0)
		"lo_x": # somebody has to stand here
			m.size = v(0, 0, 0)
			m.swept(v(0, 0.012, 0.25), 1.6, 1.8)
			for a: float in [45.0, -45.0]: m.at(v(0, 0.022, 0), v(0, a, 0)).box(v(0, 0, 0), v(1.0, 0.008, 0.1), Color("f4f0e4"), 0, 0.03).at()
			m.at(v(0, 0.03, 0.66), v(-90, 0, 0)).say(v(0, 0, 0), v(0, 0, 0), tag, 0.36, Color("f4f0e4"), "bold").at()
		"lo_balloon":
			m.size = v(0, 0, 0)
			m.bar(v(0, 0.85, 0), v(0.05, 1.75, 0), 0.008, WHITE).ball(v(0.05, 2.1, 0), v(0.3, 0.36, 0.3), Color("e05a6a"), 0, 0.12).cyl(v(0.05, 1.72, 0), 0.05, 0.02, 0.05, Color("e05a6a")).say(v(0.05, 2.1, 0.31), v(0, 0, 0), "HAPPY", 0.17, WHITE)
		"lo_paper":
			m.size = v(0, 0, 0)
			m.at(v(0, 0, 0), v(0, 0, 90)).cyl(v(0, -0.2, 0), 0.06, 0.06, 0.4, Color("e8e4d8"), 0, 0, 10).cyl(v(0, -0.03, 0), 0.064, 0.064, 0.05, Color("c84a4a"), 0, 0, 10).at()
		"lo_tache": # on a founder
			m.size = v(0, 0, 0)
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.075, 2.72, 0.2), v(0.09, 0.035, 0.03), BLACK).ball(v(x * 0.17, 2.755, 0.17), v(0.04, 0.05, 0.03), BLACK)
		_:
			Props25.build(kind, m, o)

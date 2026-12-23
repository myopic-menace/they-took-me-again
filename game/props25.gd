class_name Props25
## Ohio, as described.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	match kind:
		"oh_gate":
			m.size = v(0, 0, 0)
			for x: float in [-3.6, 3.6]:
				m.soft(v(x, 1.8, 0), v(1.0, 3.6, 1.0), 0.2, Color("c83a4a")).ball(v(x, 4.0, 0), v(0.55, 0.55, 0.55), Color("ffe08a"), 0, 0.5)
				for i in 4: m.box(v(x, 0.5 + i * 0.9, 0.51), v(0.8, 0.3, 0.02), WHITE)
			m.soft(v(0, 4.3, 0), v(7.6, 1.3, 0.5), 0.2, Color("2a4a8a")).say(v(0, 4.4, 0.27), v(0, 0, 0), "OHIOLAND!", 1.0, Color("ffe08a")).say(v(0, 3.86, 0.27), v(0, 0, 0), "THE HAPPIEST STATE", 0.26, WHITE).say(v(0, 4.3, -0.27), v(0, 180, 0), "OH, NO! GOODBYE!", 0.6, WHITE)
			for i in 13: m.ball(v(-3.6 + i * 0.6, 5.0, 0), v(0.1, 0.1, 0.1), Color("ffe8a0"), 0, 1.6)
			m.ball(v(0, 5.6, 0), v(0.6, 0.75, 0.6), Color("e8c040"), 15).ball(v(-0.3, 5.3, 0), v(0.35, 0.7, 0.4), Color("5a9a3a")).ball(v(0.3, 5.3, 0), v(0.35, 0.7, 0.4), Color("5a9a3a"))
		"oh_sign":
			m.size = v(1.4, 0.9, 0.3)
			m.bar(v(0, 0, 0), v(0, 1.0, 0), 0.06, Color("8a6440")).soft(v(0, 1.4, 0), v(1.6, 1.1, 0.12), 0.05, col if has else Color("2a4a8a")).say(v(0, 1.4, 0.07), v(0, 0, 0), tag, 0.24, Color("ffe8b0"))
		"oh_light": # it goes everywhere it's got a mind to
			m.size = v(0.5, 0.9, 0.5)
			m.bar(v(0, 0, 0), v(0, 2.6, 0), 0.07, BLACK).soft(v(0, 3.2, 0), v(0.55, 1.4, 0.45), 0.08, Color("3a3a42"))
			for i in 3: m.ball(v(0, 3.65 - i * 0.44, 0.22), v(0.16, 0.16, 0.07), [Color("ff4a3a"), Color("b86aff"), Color("4aff6a")][i], 0, 1.4 if i == 0 else 0.4)
		"oh_corn": # couldn't choose
			m.size = v(3.4, 3.0, 3.4)
			m.ball(v(0, 4.0, 0), v(1.5, 3.8, 1.5), Color("e8c040"))
			for i in 9:
				for k in 9: m.ball(v(cos(k * TAU / 9 + i * 0.35) * 1.5 * sin(0.42 + i * 0.28), 1.0 + i * 0.75, sin(k * TAU / 9 + i * 0.35) * 1.5 * sin(0.42 + i * 0.28)), v(0.3, 0.3, 0.3), Color("f4d458"), 0, 0, 4, 7)
			for i in 5: m.at(v(cos(i * TAU / 5) * 1.2, 1.5, sin(i * TAU / 5) * 1.2), v(0, -i * 72.0, -16)).ball(v(0, 0, 0), v(0.24, 1.9, 0.75), Color("5a9a3a")).at()
			m.box(v(0, 0.8, 1.72), v(0.9, 1.6, 0.2), Color("8a3a2a"), 1).ball(v(0.3, 0.8, 1.84), v(0.05, 0.05, 0.05), Color("e8c040")).say(v(0, 1.9, 1.86), v(0, 0, 0), "WORLD'S LARGEST", 0.26, WHITE)
			m.ball(v(0, 8.2, 0), v(0.6, 0.6, 0.6), WHITE).bar(v(0, 8.6, 0), v(0, 10.0, 0), 0.05, STEEL).box(v(0.6, 9.7, 0), v(1.1, 0.6, 0.03), Color("c83a4a")).say(v(0.6, 9.7, 0.02), v(0, 0, 0), "OH", 0.4, WHITE)
		"oh_door":
			m.size = v(1.2, 2.2, 0.3)
			m.box(v(0, 1.05, 0), v(0.9, 2.1, 0.08), Color("a8443a"), 1).ball(v(0.34, 1.0, 0.07), v(0.05, 0.05, 0.05), Color("e8c040")).box(v(-0.52, 1.1, 0), v(0.12, 2.2, 0.16), WHITE).box(v(0.52, 1.1, 0), v(0.12, 2.2, 0.16), WHITE).box(v(0, 2.18, 0), v(1.16, 0.12, 0.16), WHITE).say(v(0, 1.6, 0.05), v(0, 0, 0), "DOOR", 0.22, Color("ffe8b0"))
		"oh_tree": # a tree, from memory
			m.size = v(0.8, 1.8, 0.8)
			m.cyl(v(0, 0, 0), 0.3, 0.3, 1.8, Color("8a5a34"), 1).box(v(0, 2.9, 0), v(2.2, 2.2, 2.2), Color("4a9a3a")).ball(v(0.6, 3.0, 1.1), v(0.16, 0.16, 0.16), Color("e04a3a")).ball(v(-0.5, 2.4, 1.1), v(0.16, 0.16, 0.16), Color("e04a3a")).ball(v(-0.2, 3.5, 1.1), v(0.16, 0.16, 0.16), Color("e04a3a"))
		"oh_balloons": # they've gone to the ground, on purpose
			m.size = v(0.8, 0.9, 0.8)
			for i in 6: m.bar(v(0, 2.2, 0), v(cos(i * TAU / 6) * 0.45, 0.6 + (i % 2) * 0.3, sin(i * TAU / 6) * 0.45), 0.008, WHITE).ball(v(cos(i * TAU / 6) * 0.45, 0.4 + (i % 2) * 0.3, sin(i * TAU / 6) * 0.45), v(0.26, 0.31, 0.26), Color.from_hsv(i / 6.0, 0.55, 0.95), 0, 0.1)
			m.bar(v(0, 2.2, 0), v(0, 3.0, 0), 0.03, STEEL).box(v(0, 3.0, 0), v(0.6, 0.05, 0.05), STEEL)
		"oh_cat": # it's got ears
			m.size = v(0.6, 0.4, 0.6)
			m.cyl(v(0, 0, 0), 0.34, 0.34, 0.12, Color("d8a860"), 15, 0, 18)
			for i in 7: m.ball(v(cos(i * 2.4) * 0.2, 0.125, sin(i * 2.4) * 0.2), v(0.045, 0.02, 0.045), Color("5a3a20"))
			for x: float in [-0.2, 0.2]: m.at(v(x, 0.12, -0.18), v(0, 0, 0)).cyl(v(0, 0, 0), 0.1, 0.01, 0.2, Color("d8a860"), 0, 0, 4).at()
		"oh_fpc":
			m.size = v(1.7, 0.95, 0.75)
			m.box(v(0, 0.72, 0), v(1.7, 0.07, 0.75), WHITE)
			for x: float in [-0.78, 0.78]: m.box(v(x, 0.35, 0), v(0.07, 0.7, 0.7), WHITE)
			m.box(v(0, 1.02, -0.05), v(0.85, 0.52, 0.5), Color("d8d8dc")).box(v(-0.1, 1.02, 0.21), v(0.56, 0.38, 0.01), Color("2a2a30")).say(v(0.32, 1.16, 0.21), v(0, 0, 0), "88:88", 0.08, Color("6aff8a")).box(v(0, 0.78, 0.26), v(0.7, 0.03, 0.18), Color("e8e4d8"))
		"oh_fpc2":
			m.size = v(1.7, 0.95, 0.75)
			Props.build("desk_pc", m, {})
		"oh_fchair":
			m.size = v(0.8, 0.9, 0.8)
			m.box(v(0, 0.5, 0), v(0.62, 0.08, 0.6), WHITE).box(v(0, 1.25, 0.28), v(0.62, 1.5, 0.08), WHITE)
			for q: Array in [[-0.27, -0.25], [0.27, -0.25], [-0.27, 0.25], [0.27, 0.25]]: m.bar(v(q[0], 0, q[1]), v(q[0], 0.48, q[1]), 0.03, WHITE)
		"oh_fchair2":
			m.size = v(0.8, 0.9, 0.8)
			m.at(v(0, 0, 0), v(0, 188, 0))
			Props.build("gamechair", m, {})
			m.at()
		"oh_fposter":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.6, 0), v(0.95, 1.25, 0.02), Color("1c2a3c")).ball(v(0, 1.75, 0.01), v(0.3, 0.06, 0.02), Color("d8b070"), 15).ball(v(0, 1.8, 0.01), v(0.26, 0.05, 0.02), Color("6aa84a")).ball(v(0, 1.85, 0.01), v(0.29, 0.07, 0.02), Color("d8b070"), 15).say(v(0, 1.24, 0.02), v(0, 0, 0), "THEY'RE OUT\nTO LUNCH", 0.13, Color("8affc8"))
		"oh_fposter2":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.6, 0), v(0.95, 1.25, 0.02), Color("1c2a3c")).ball(v(0, 1.75, 0.01), v(0.3, 0.06, 0.02), Color("d8b070"), 15).ball(v(0, 1.85, 0.01), v(0.29, 0.07, 0.02), Color("d8b070"), 15).say(v(0, 1.24, 0.02), v(0, 0, 0), "THEY'RE OUT\nTO LUNCH", 0.13, Color("8affc8")).box(v(0.0, 1.17, 0.025), v(0.62, 0.03, 0.01), Color("ff4a4a")).say(v(0, 1.05, 0.03), v(0, 0, 4), "THERE", 0.2, Color("ff4a4a"), "hand")
		"oh_fbed":
			m.size = v(1.3, 0.6, 2.2)
			m.box(v(0, 0.25, 0), v(1.3, 0.3, 2.2), Color("8a6440"), 1).box(v(0, 0.47, 0), v(1.22, 0.2, 2.1), WHITE).box(v(0, 0.58, 0.25), v(1.24, 0.05, 1.6), Color("a8c8e8")).box(v(0, 0.62, -0.8), v(0.8, 0.12, 0.4), WHITE).box(v(0, 0.8, -1.08), v(1.3, 0.9, 0.06), Color("8a6440"), 1).ball(v(0, 0.71, -0.8), v(0.07, 0.03, 0.05), Color("5a3a20"))
		"oh_fbed2":
			m.size = v(1.3, 0.6, 2.2)
			Props.build("bed", m, {"plaid": 1})
		"oh_fpizza":
			m.size = v(0.6, 0.5, 0.6)
			m.box(v(0, 0.3, 0), v(0.62, 0.6, 0.62), Color("e8e0d0")).box(v(0, 0.64, 0), v(0.5, 0.06, 0.5), WHITE).say(v(0, 0.68, 0), v(-90, 0, 0), "PIZZA", 0.13, Color("c83a3a"))
		"oh_fpizza2":
			m.size = v(0.6, 0.8, 0.6)
			Props.build("pizza", m, {"n": 9})
		_:
			m.size = v(1, 1, 1)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

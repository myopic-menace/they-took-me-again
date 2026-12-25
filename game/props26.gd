class_name Props26
## A courtroom, and twelve cats, good and true.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const OAK := Color("7a4a2a")
const GOLD := Color("d8a840")
const FUR := [Color("c58a4a"), Color("6a6a70"), Color("e8e0d0"), Color("2e2c30"), Color("a87a50"), Color("8a8a92"), Color("d8a868"), Color("3a3438"), Color("e8d8c0"), Color("7a6050"), Color("c8c8cc"), Color("9a5a30")]


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


## Sitting up. More or less.
static func cat(m: Kit.Mesher, at: Vector3, f: Color, turn: float, asleep := false) -> void:
	var b := func(p: Vector3) -> Vector3: return at + p.rotated(Vector3.UP, deg_to_rad(turn))
	if asleep:
		m.ball(b.call(v(0, 0.13, 0)), v(0.24, 0.14, 0.2), f, 15).ball(b.call(v(0.13, 0.17, 0.13)), v(0.1, 0.09, 0.1), f.lightened(0.06)).bar(b.call(v(-0.16, 0.07, 0.1)), b.call(v(0.1, 0.06, 0.2)), 0.035, f.darkened(0.15))
		for x: float in [0.08, 0.19]: m.cyl(b.call(v(x, 0.23, 0.13)), 0.035, 0.0, 0.07, f, 0, 0, 5)
		return
	m.ball(b.call(v(0, 0.17, -0.03)), v(0.15, 0.18, 0.17), f, 15).ball(b.call(v(0, 0.31, 0.02)), v(0.1, 0.13, 0.1), f, 15).ball(b.call(v(0, 0.45, 0.06)), v(0.115, 0.1, 0.105), f.lightened(0.06))
	for x: float in [-0.065, 0.065]:
		m.cyl(b.call(v(x, 0.52, 0.05)), 0.04, 0.0, 0.09, f, 0, 0, 5).ball(b.call(v(x * 0.75, 0.465, 0.155)), v(0.02, 0.024, 0.012), Color("d8e86a"), 0, 0.5).ball(b.call(v(x * 0.75, 0.465, 0.165)), v(0.009, 0.018, 0.008), BLACK).ball(b.call(v(x, 0.04, 0.13)), v(0.04, 0.035, 0.06), f.lightened(0.1))
	m.ball(b.call(v(0, 0.425, 0.165)), v(0.016, 0.012, 0.012), Color("d88a8a")).bar(b.call(v(0, 0.06, -0.16)), b.call(v(0.2, 0.05, -0.02)), 0.032, f.darkened(0.15))


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	match kind:
		"jd_sign":
			m.size = v(3.0, 1.4, 0.4)
			m.box(v(0, 0.25, 0), v(3.0, 0.5, 0.5), Color("a89a80"), 13).box(v(0, 0.95, 0), v(2.8, 0.95, 0.2), Color("c8bca0"), 13).say(v(0, 1.12, 0.11), v(0, 0, 0), "PUDDING COUNTY", 0.24, Color("3a2a20")).say(v(0, 0.82, 0.11), v(0, 0, 0), "COURTHOUSE", 0.34, Color("3a2a20"))
		"jd_book":
			m.size = v(0.8, 1.1, 0.6)
			m.box(v(0, 0.5, 0), v(0.3, 1.0, 0.3), OAK, 1).box(v(0, 0.04, 0), v(0.7, 0.08, 0.55), OAK, 1).at(v(0, 1.06, 0), v(18, 0, 0)).box(v(0, 0, 0), v(0.85, 0.06, 0.6), OAK, 1).box(v(-0.18, 0.05, 0), v(0.33, 0.04, 0.44), Color("f0e8d0")).box(v(0.18, 0.05, 0), v(0.33, 0.04, 0.44), Color("f0e8d0"))
			for i in 5: m.box(v(-0.18, 0.073, -0.14 + i * 0.07), v(0.25, 0.004, 0.012), Color("3a4a8a")).box(v(0.18, 0.073, -0.14 + i * 0.07), v(0.2, 0.004, 0.012), Color("3a4a8a"))
			m.bar(v(0.36, 0.06, 0.1), v(0.5, 0.36, -0.05), 0.012, BLACK).at()
		"jd_justice":
			m.size = v(1.0, 2.2, 1.0)
			var c := Color("b8bcb4")
			m.box(v(0, 0.3, 0), v(0.95, 0.6, 0.95), Color("8a8478"), 13).say(v(0, 0.32, 0.48), v(0, 0, 0), "JUSTICE", 0.2, WHITE)
			m.cyl(v(0, 0.6, 0), 0.32, 0.17, 1.0, c, 15, 0, 12).ball(v(0, 1.62, 0), v(0.2, 0.2, 0.15), c, 15).ball(v(0, 1.96, 0), v(0.13, 0.16, 0.13), c, 15).box(v(0, 1.98, 0.03), v(0.27, 0.06, 0.24), Color("e8e4d8"))
			m.bar(v(0.17, 1.68, 0), v(0.42, 2.1, 0.12), 0.05, c).bar(v(-0.17, 1.68, 0), v(-0.36, 1.2, 0.16), 0.05, c).bar(v(-0.36, 1.25, 0.16), v(-0.36, 0.62, 0.3), 0.025, STEEL)
			m.bar(v(0.12, 2.3, 0.12), v(0.72, 2.02, 0.12), 0.02, GOLD).bar(v(0.42, 2.1, 0.12), v(0.42, 2.2, 0.12), 0.02, GOLD)
			for q: Array in [[0.12, 2.3, 1.98], [0.72, 2.02, 1.55]]: m.bar(v(q[0], q[1], 0.12), v(q[0] - 0.1, q[2], 0.12), 0.007, GOLD).bar(v(q[0], q[1], 0.12), v(q[0] + 0.1, q[2], 0.12), 0.007, GOLD).cyl(v(q[0], q[2] - 0.03, 0.12), 0.09, 0.14, 0.04, GOLD, 0, 0, 12)
			m.box(v(0.72, 1.61, 0.12), v(0.17, 0.05, 0.13), Color("e0c890")).box(v(0.72, 1.65, 0.12), v(0.18, 0.02, 0.14), Color("5a9a4a")).box(v(0.72, 1.69, 0.12), v(0.17, 0.05, 0.13), Color("e0c890"))
		"jd_lost":
			m.size = v(1.4, 0.8, 0.8)
			m.box(v(0, 0.35, 0), v(1.4, 0.7, 0.75), Color("a9824f")).box(v(0, 0.7, 0), v(1.28, 0.03, 0.63), Color("5a4020")).say(v(0, 0.36, 0.38), v(0, 0, 0), "LOST (AND FOUND)", 0.17, BLACK, "hand")
			for q: Array in [[-0.4, 0.1, "c83a4a"], [-0.15, -0.1, "4a7ac8"], [0.1, 0.12, "5a9a4a"], [0.35, -0.12, "e8b83a"]]: m.ball(v(q[0], 0.76, q[1]), v(0.1, 0.06, 0.13), Color(q[2])).ball(v(q[0] + 0.1, 0.77, q[1]), v(0.04, 0.04, 0.06), Color(q[2]))
			for x: float in [0.38, 0.54]: m.at(v(x, 0.82, 0.2), v(70, 0, 0)).cyl(v(0, 0, 0), 0.07, 0.07, 0.02, Color("8a3a6a"), 0, 0, 14).cyl(v(0, 0.012, 0), 0.055, 0.055, 0.015, Color("c8e0e8"), 0, 0, 14).at()
		"jd_cushion":
			m.size = v(0.9, 0.2, 0.9)
			m.soft(v(0, 0.12, 0), v(0.95, 0.22, 0.95), 0.1, Color("8a3a40"), 15)
			for q: Array in [[-0.45, -0.45], [0.45, -0.45], [-0.45, 0.45], [0.45, 0.45]]: m.ball(v(q[0], 0.12, q[1]), v(0.05, 0.05, 0.05), GOLD)
		"jd_scratch":
			m.size = v(0, 0, 0)
			for k in 3:
				for i in 4: m.box(v(-0.7 + k * 0.6 + i * 0.09, 0.75, 0), v(0.018, 0.3, 0.01), Color("d8d4c8"))
				if k < 2: m.at(v(-0.56 + k * 0.6, 0.75, 0.005), v(0, 0, 52)).box(v(0, 0, 0), v(0.018, 0.5, 0.01), Color("d8d4c8")).at()
		"jd_bowl":
			m.size = v(0.4, 0.12, 0.4)
			m.cyl(v(0, 0, 0), 0.2, 0.16, 0.11, Color("4a7ab0"), 0, 0, 14).cyl(v(0, 0.1, 0), 0.14, 0.14, 0.03, Color("8a5a34"), 15, 0, 12)
		"jd_bench":
			m.size = v(4.2, 0.9, 0.8)
			m.box(v(0, 0.72, 0), v(4.2, 1.44, 0.6), OAK, 1).box(v(0, 1.48, 0), v(4.5, 0.09, 0.85), OAK.lightened(0.14), 1).box(v(0, 0.08, 0.04), v(4.4, 0.16, 0.7), OAK.darkened(0.25), 1)
			for x: float in [-1.5, 0.0, 1.5]: m.box(v(x, 0.8, 0.31), v(1.15, 0.95, 0.03), OAK.lightened(0.07), 1)
			m.say(v(0, 0.92, 0.34), v(0, 0, 0), "HON. W. PIKE", 0.2, GOLD).say(v(0, 0.64, 0.34), v(0, 0, 0), "NO FISHING", 0.12, GOLD)
			m.at(v(0.8, 1.6, 0.05), v(0, 30, 90)).cyl(v(0, -0.13, 0), 0.075, 0.075, 0.26, Color("5a3018"), 1, 0, 12).at().bar(v(0.8, 1.6, 0.05), v(1.15, 1.56, 0.2), 0.022, Color("5a3018")).cyl(v(0.5, 1.53, 0.1), 0.12, 0.12, 0.04, Color("5a3018"), 1, 0, 14)
			m.at(v(1.55, 1.56, 0.05), v(0, 30, 90)).cyl(v(0, -0.05, 0), 0.03, 0.03, 0.1, Color("5a3018"), 1, 0, 10).at().bar(v(1.55, 1.56, 0.05), v(1.7, 1.55, 0.1), 0.01, Color("5a3018"))
			m.box(v(-1.2, 1.56, 0), v(0.4, 0.08, 0.3), Color("e0c890")).box(v(-1.2, 1.62, 0), v(0.42, 0.03, 0.32), Color("5a9a4a")).box(v(-1.2, 1.68, 0), v(0.4, 0.08, 0.3), Color("e0c890"))
		"jd_plaque":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.75, 0), v(2.1, 0.85, 0.06), OAK.darkened(0.1), 1).ball(v(-0.1, 1.78, 0.03), v(0.72, 0.25, 0.015), Color("c89a68")).at(v(0.78, 1.78, 0.035), v(0, 0, 45)).box(v(0, 0, 0), v(0.32, 0.32, 0.02), Color("c89a68")).at()
			m.box(v(0, 1.4, 0.04), v(0.9, 0.12, 0.02), GOLD).say(v(0, 1.4, 0.055), v(0, 0, 0), "BIG DENNIS  41 LBS", 0.08, BLACK)
			for q: Array in [[-0.65, 1.95], [-0.65, 1.6], [0.45, 1.95], [0.45, 1.6]]: m.ball(v(q[0], q[1], 0.045), v(0.02, 0.02, 0.012), BLACK)
		"jd_eagle": # it's a turkey. Nobody's said
			m.size = v(0, 0, 0)
			m.at(v(0, 2.35, 0.03), v(90, 0, 0)).cyl(v(0, 0, 0), 0.5, 0.5, 0.05, GOLD, 0, 0, 24).cyl(v(0, 0.02, 0), 0.43, 0.43, 0.05, Color("2a4a6a"), 0, 0, 24).at()
			for i in 7: m.bar(v(0, 2.3, 0.1), v(cos(0.35 + i * 0.41) * 0.33, 2.3 + sin(0.35 + i * 0.41) * 0.33, 0.1), 0.045, Color("a86a34") if i % 2 == 0 else Color("e8d8b0"))
			m.ball(v(0, 2.24, 0.13), v(0.15, 0.17, 0.05), Color("6a4024")).ball(v(0, 2.44, 0.15), v(0.06, 0.08, 0.05), Color("c83a3a")).box(v(0, 2.42, 0.21), v(0.03, 0.03, 0.05), GOLD)
		"jd_stand":
			m.size = v(1.6, 0.9, 0.9)
			m.box(v(0, 0.15, -0.1), v(1.6, 0.3, 1.1), OAK.darkened(0.2), 1).box(v(0, 0.62, 0.42), v(1.6, 0.95, 0.08), OAK, 1).box(v(0, 1.12, 0.42), v(1.7, 0.07, 0.16), OAK.lightened(0.14), 1)
			for x: float in [-0.77, 0.77]: m.box(v(x, 0.62, -0.05), v(0.08, 0.95, 1.0), OAK, 1)
			m.say(v(0, 0.68, 0.47), v(0, 0, 0), "WITNESS", 0.2, GOLD).bar(v(0.5, 1.15, 0.42), v(0.4, 1.4, 0.25), 0.012, BLACK).ball(v(0.4, 1.42, 0.24), v(0.045, 0.045, 0.045), BLACK)
		"jd_jurybox":
			m.size = v(6.2, 0.9, 1.7)
			m.box(v(0, 0.1, 0), v(6.2, 0.2, 1.7), OAK.darkened(0.25), 1).box(v(0, 0.45, 0.82), v(6.2, 0.9, 0.08), OAK, 1).box(v(0, 0.92, 0.82), v(6.3, 0.07, 0.18), OAK.lightened(0.14), 1).box(v(0, 0.62, 0.35), v(6.0, 0.1, 0.5), OAK.lightened(0.05), 1).box(v(0, 0.55, -0.45), v(6.0, 1.1, 0.6), OAK, 1).box(v(0, 1.1, -0.8), v(6.2, 1.9, 0.08), OAK, 1)
			for x: float in [-3.08, 3.08]: m.box(v(x, 0.6, 0), v(0.08, 1.2, 1.7), OAK, 1)
			for i in 12: cat(m, v(-2.5 + (i % 6) * 1.0, 0.68 if i < 6 else 1.1, 0.36 if i < 6 else -0.42), FUR[i], [8, -14, 30, 4, -40, 12, -6, 22, 0, -25, 60, 9][i], i in [1, 4, 8, 11])
			m.bar(v(-2.62, 1.6, -0.28), v(-2.4, 1.52, -0.28), 0.016, BLACK)
		"jd_ledge":
			m.size = v(1.6, 1.0, 0.4)
			m.box(v(0, 0.95, 0), v(1.6, 0.07, 0.42), OAK.lightened(0.14), 1)
			for x: float in [-0.7, 0.7]: m.box(v(x, 0.46, 0), v(0.08, 0.92, 0.3), OAK, 1)
			m.cyl(v(0.25, 0.985, 0), 0.09, 0.11, 0.24, WHITE, 0, 0, 12).say(v(0.25, 1.1, 0.112), v(0, 0, 0), "NOT", 0.1, Color("2a7a3a")).say(v(0, 0.72, 0.16), v(0, 0, 0), "PUSH ONE", 0.12, WHITE)
			cat(m, v(0.62, 0.985, 0), FUR[6], -30)
		"jd_cup":
			m.size = v(0.2, 0.2, 0.2)
			m.cyl(v(0, 0.985, 0), 0.09, 0.11, 0.24, WHITE, 0, 0, 12).say(v(0, 1.1, 0.112), v(0, 0, 0), "GUILTY", 0.07, Color("c8322a"))
		"jd_steno":
			m.size = v(0.8, 0.8, 0.5)
			m.box(v(0, 0.68, 0), v(0.8, 0.05, 0.5), OAK, 1).box(v(0, 0.76, 0), v(0.4, 0.12, 0.3), BLACK).box(v(0, 0.92, -0.08), v(0.16, 0.24, 0.02), Color("f0e8d0"))
			for q: Array in [[-0.35, -0.2], [0.35, -0.2], [-0.35, 0.2], [0.35, 0.2]]: m.bar(v(q[0], 0, q[1]), v(q[0], 0.67, q[1]), 0.025, BLACK)
		"jd_table":
			m.size = v(2.2, 0.85, 0.9)
			m.box(v(0, 0.8, 0), v(2.3, 0.07, 0.95), OAK.lightened(0.12), 1).box(v(0, 0.42, 0.36), v(2.1, 0.7, 0.05), OAK, 1).say(v(0, 0.5, 0.39), v(0, 0, 0), o.get("t", ""), 0.2, GOLD)
			for x: float in [-1.05, 1.05]: m.box(v(x, 0.4, 0), v(0.08, 0.78, 0.85), OAK, 1)
			m.cyl(v(0.8, 0.84, -0.2), 0.09, 0.07, 0.24, Color("a8d0e0"), 0, 0, 12).cyl(v(0.55, 0.84, -0.15), 0.045, 0.04, 0.12, Color("c8e0e8"), 0, 0, 10).box(v(0.2, 0.85, 0.1), v(0.35, 0.03, 0.26), Color("e8d060"))
		"jd_chart":
			m.size = v(1.0, 1.6, 0.6)
			for x: float in [-0.4, 0.4]: m.bar(v(x, 0, 0.18), v(x * 0.5, 1.9, -0.05), 0.03, Color("8a6440"))
			m.bar(v(0, 0, -0.45), v(0, 1.85, -0.06), 0.03, Color("8a6440")).at(v(0, 1.3, 0.1), v(-9, 0, 0)).box(v(0, 0, 0), v(1.25, 0.95, 0.03), WHITE).say(v(0, 0.35, 0.02), v(0, 0, 0), "CATS", 0.22, BLACK)
			m.bar(v(-0.5, -0.36, 0.025), v(-0.5, 0.25, 0.025), 0.01, BLACK).bar(v(-0.5, -0.36, 0.025), v(0.52, -0.36, 0.025), 0.01, BLACK)
			var y := [-0.3, -0.2, -0.24, -0.02, 0.24]
			for i in 4: m.bar(v(-0.45 + i * 0.24, y[i], 0.03), v(-0.21 + i * 0.24, y[i + 1], 0.03), 0.018, Color("d8322a"))
			m.at()
		"jd_rail":
			m.size = v(1.5, 0.95, 0.15)
			m.box(v(0, 0.9, 0), v(1.5, 0.08, 0.14), OAK.lightened(0.14), 1).box(v(0, 0.1, 0), v(1.5, 0.08, 0.1), OAK, 1)
			for i in 5: m.cyl(v(-0.6 + i * 0.3, 0.14, 0), 0.035, 0.035, 0.74, OAK, 1, 0, 8)
		"jd_desk":
			m.size = v(2.2, 0.85, 1.0)
			m.box(v(0, 0.8, 0), v(2.3, 0.08, 1.05), Color("5a2e1c"), 1).box(v(0, 0.4, 0.2), v(2.1, 0.76, 0.06), Color("5a2e1c"), 1)
			for x: float in [-0.8, 0.8]: m.box(v(x, 0.4, 0), v(0.55, 0.78, 0.9), Color("5a2e1c"), 1)
			m.box(v(0.1, 0.85, 0.05), v(1.0, 0.012, 0.6), Color("2a5a3a")).box(v(-0.55, 0.86, 0.1), v(0.3, 0.02, 0.38), WHITE).cyl(v(0.85, 0.84, -0.2), 0.12, 0.1, 0.03, GOLD, 0, 0, 14).bar(v(0.85, 0.86, -0.2), v(0.85, 1.15, -0.2), 0.015, GOLD).at(v(0.85, 1.2, -0.15), v(0, 0, 90)).cyl(v(0, -0.2, 0), 0.08, 0.08, 0.4, Color("2a7a4a"), 0, 0.9, 12).at()
		"jd_robe":
			m.size = v(0, 0, 0)
			m.bar(v(0, 1.95, -0.3), v(0, 1.95, -0.1), 0.03, GOLD).cyl(v(0, 0.35, -0.12), 0.34, 0.14, 1.5, Color("1c1a22"), 15, 0, 10).box(v(0, 1.72, -0.1), v(0.5, 0.18, 0.18), Color("1c1a22"), 15).box(v(0, 1.72, 0.0), v(0.14, 0.14, 0.03), WHITE)
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.22, 1.72, -0.1), v(x * 0.4, 1.05, -0.05), 0.09, Color("1c1a22"), 15)
			for q: Array in [[0.44, 1.12], [0.4, 1.22], [0.47, 1.2]]: m.ball(v(q[0], q[1], 0.03), v(0.025, 0.025, 0.012), Color("a8d8e8"), 0, 0.5)
		"jd_toolbox":
			m.size = v(0.8, 0.5, 0.5)
			m.box(v(0, 0.2, 0), v(0.8, 0.4, 0.4), Color("c8322a")).box(v(0, 0.42, 0), v(0.72, 0.05, 0.34), Color("5a1a16")).bar(v(-0.35, 0.4, 0), v(-0.35, 0.62, 0), 0.02, STEEL).bar(v(0.35, 0.4, 0), v(0.35, 0.62, 0), 0.02, STEEL).bar(v(-0.35, 0.62, 0), v(0.35, 0.62, 0), 0.025, STEEL).say(v(0, 0.2, 0.205), v(0, 0, 0), "W", 0.24, WHITE)
			m.bar(v(-0.2, 0.46, 0.05), v(0.1, 0.5, 0.08), 0.03, GOLD).bar(v(0.1, 0.5, 0.08), v(0.32, 0.53, 0.1), 0.012, STEEL)
		"jd_lawbooks":
			m.size = v(2.0, 1.9, 0.4)
			m.box(v(0, 0.95, -0.16), v(2.0, 1.9, 0.05), Color("4a2616"), 1)
			for x: float in [-0.98, 0.98]: m.box(v(x, 0.95, 0), v(0.06, 1.9, 0.38), Color("5a2e1c"), 1)
			for i in 4: m.box(v(0, 0.04 + i * 0.6, 0), v(2.0, 0.06, 0.38), Color("5a2e1c"), 1)
			for i in 3:
				for k in 11: m.box(v(-0.85 + k * 0.16, 0.3 + i * 0.6, 0.02), v(0.13, 0.42 + (k * 7 % 3) * 0.03, 0.26), [Color("7a2a2a"), Color("8a6a34"), Color("2a4a3a")][i]).box(v(-0.85 + k * 0.16, 0.4 + i * 0.6, 0.155), v(0.13, 0.03, 0.01), GOLD)
		"jd_box":
			m.size = v(1.9, 0.6, 0.9)
			m.box(v(0, 0.06, 0), v(1.9, 0.08, 0.85), Color("a9824f"))
			for x: float in [-0.93, 0.93]: m.box(v(x, 0.3, 0), v(0.04, 0.55, 0.85), Color("a9824f"))
			for z: float in [-0.41, 0.41]: m.box(v(0, 0.3, z), v(1.9, 0.55, 0.04), Color("b08a56"))
			m.say(v(0, 0.36, 0.435), v(0, 0, 0), "DENNIS", 0.24, BLACK).say(v(0, 0.14, 0.435), v(0, 0, 0), "THIS WAY UP. HE GETS DIZZY", 0.09, BLACK)
			m.soft(v(0, 0.16, 0), v(1.7, 0.16, 0.7), 0.06, Color("e8e4d8"), 15).ball(v(0.1, 0.235, 0), v(0.34, 0.02, 0.26), Color("c8c0a8"), 15)
			for i in 9: m.bar(v(-0.1 + (i * 37 % 10) * 0.05, 0.255, -0.15 + i * 0.035), v(0.0 + (i * 37 % 10) * 0.05, 0.26, -0.13 + i * 0.035), 0.005, Color("c58a4a"))
			m.at(v(0.55, 0.55, 0.45), v(0, 0, -8)).box(v(0, 0, 0), v(0.3, 0.2, 0.01), Color("e8d060")).say(v(0, 0, 0.008), v(0, 0, 0), "EXHIBIT A", 0.07, BLACK).at()
		"skycam": # it's seen some weather. One sort.
			m.size = v(0.3, 2.6, 0.3)
			m.bar(v(0, 0, 0), v(0, 2.5, 0), 0.045, STEEL).box(v(0, 0.05, 0), v(0.34, 0.1, 0.34), Color("8a8a86"), 13)
			m.at(v(0, 2.5, 0.08), v(38, 0, 0)).box(v(0, 0, 0.08), v(0.2, 0.18, 0.42), Color("e8e4d8")).cyl(v(0, 0, 0), 0.02, 0.02, 0.01, BLACK).box(v(0, 0, 0.3), v(0.13, 0.12, 0.05), BLACK).ball(v(0.07, 0.07, 0.3), v(0.02, 0.02, 0.02), Color("ff4a3a"), 0, 2.0).at()
			m.box(v(0, 1.5, 0.05), v(0.5, 0.3, 0.02), Color("3a2a6a")).say(v(0, 1.55, 0.065), v(0, 0, 0), "WPUD", 0.13, Color("ffe08a")).say(v(0, 1.42, 0.065), v(0, 0, 0), "SKYCAM 1", 0.09, Color("ffe08a"))
		"sprinkler":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.12, 0.08, 0.06, Color("4a8a4a")).cyl(v(0, 0.06, 0), 0.03, 0.03, 0.16, GOLD).bar(v(-0.12, 0.22, 0), v(0.12, 0.22, 0), 0.02, GOLD)
			m.bar(v(0.1, 0.03, 0), v(0.7, 0.03, -0.5), 0.02, Color("4a8a4a")).bar(v(0.7, 0.03, -0.5), v(1.1, 0.03, -1.4), 0.02, Color("4a8a4a"))
		"sprinklerwater": # by itself, so it can be off when there's snow
			m.size = v(0, 0, 0)
			for i in 16:
				var a := i * TAU / 16
				m.bar(v(cos(a) * 0.3, 0.5, sin(a) * 0.3), v(cos(a) * 0.52, 0.62, sin(a) * 0.52), 0.007, Color("a8d0f0"), 0, 0.3, 3).bar(v(cos(a + 0.2) * 0.8, 0.5, sin(a + 0.2) * 0.8), v(cos(a + 0.2) * 0.95, 0.26, sin(a + 0.2) * 0.95), 0.007, Color("a8d0f0"), 0, 0.3, 3)
		"wxset": # a whole weather department
			m.size = v(1.1, 1.3, 0.55)
			m.box(v(0, 0.36, 0), v(1.1, 0.72, 0.5), Color("6a4a30"), 1).soft(v(0, 1.02, 0), v(0.72, 0.58, 0.46), 0.05, Color("3a3a40"))
			m.box(v(-0.04, 1.03, 0.225), v(0.52, 0.42, 0.02), Color("7ab88a"), 0, 0.8).box(v(-0.04, 0.92, 0.238), v(0.52, 0.18, 0.01), Color("4a8a3a"), 0, 0.6)
			for i in 7: m.bar(v(-0.26 + i * 0.07, 1.22, 0.242), v(-0.29 + i * 0.07, 1.0 + (i % 3) * 0.06, 0.242), 0.006, Color("d8f0ff"), 0, 1.4, 3)
			m.say(v(0, 0.5, 0.26), v(0, 0, 0), "WEATHER", 0.15, Color("ffe08a")).light(v(0, 1.0, 0.7), Color("9affc0"), 0.5, 2.5)
		"exmat": # somebody's gone to a lot of trouble over the wording
			m.size = v(0, 0, 0)
			m.box(v(0, 0.02, 0), v(1.5, 0.04, 1.0), Color("7a5a8a"), 15).box(v(0, 0.035, 0), v(1.36, 0.03, 0.86), Color("c8b0d8"), 15)
			m.say(v(0, 0.056, -0.2), v(-90, 0, 0), "WELCOME", 0.26, Color("3a2448")).say(v(0, 0.056, 0.16), v(-90, 0, 0), "PLEASE STAND STILL", 0.125, Color("3a2448"))
			for x: float in [-0.66, 0.66]: m.ball(v(x, 0.05, 0.38), v(0.05, 0.03, 0.05), Color("9affd0"), 0, 1.6)
			for x: float in [-0.66, 0.66]: m.ball(v(x, 0.05, -0.38), v(0.05, 0.03, 0.05), Color("9affd0"), 0, 1.6)
		_ when not Extras.prop(kind, m, o):
			m.size = v(1, 1, 1)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

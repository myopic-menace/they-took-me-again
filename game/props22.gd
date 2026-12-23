class_name Props22
## A dark age of sorcery, made of what was on the table at the time.

const WOOD := Color("a8743a")
const BLACK := Props.BLACK
const WHITE := Props.WHITE


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	var w: float = o.get("w", 2.0)
	match kind:
		"rs_table": # the real one
			m.size = v(1.7, 0.8, 1.3)
			m.box(v(0, 0.74, 0), v(1.8, 0.05, 1.35), Color("6a4a2e"), 1)
			for q: Array in [[-0.8, -0.58], [0.8, -0.58], [-0.8, 0.58], [0.8, 0.58]]: m.bar(v(q[0], 0, q[1]), v(q[0], 0.72, q[1]), 0.035, Color("4a3220"))
			m.at(v(0, 0.78, 0.44), v(0, 180, 0)).box(v(0, 0.15, 0), v(0.62, 0.3, 0.02), Color("5a2a3a")).box(v(-0.42, 0.15, -0.06), v(0.26, 0.3, 0.02), Color("5a2a3a")).box(v(0.42, 0.15, -0.06), v(0.26, 0.3, 0.02), Color("5a2a3a")).say(v(0, 0.17, 0.02), v(0, 0, 0), "B & B", 0.17, Color("e8c050")).at()
			for q: Array in [[-0.6, -0.1, 80], [0.1, -0.45, 10], [0.62, -0.1, -70]]: m.at(v(q[0], 0.775, q[1]), v(0, q[2], 0)).box(v(0, 0, 0), v(0.24, 0.006, 0.32), Color("f0ead8")).at()
			m.cyl(v(-0.05, 0.77, 0.0), 0.2, 0.24, 0.05, Color("3a6a9a"), 0, 0, 16)
			for i in 9: m.box(v(-0.05 + cos(i * 2.4) * 0.11, 0.83 + (i % 3) * 0.02, sin(i * 2.4) * 0.11), v(0.1, 0.015, 0.09), Color("e8b040"))
			for q: Array in [[0.4, 0.12, "8a3ac8"], [0.5, 0.2, "3ac88a"], [0.32, 0.24, "d8c8a4"]]: m.ball(v(q[0], 0.79, q[1]), v(0.028, 0.028, 0.028), Color(q[2]), 0, 0, 4, 5)
			for q: Array in [[-0.72, 0.36, "3a8a4a"], [0.74, 0.36, "3a8a4a"], [0.44, -0.5, "a83a3a"]]: m.cyl(v(q[0], 0.77, q[1]), 0.035, 0.035, 0.12, Color(q[2]), 0, 0, 10)
			m.box(v(-0.45, 0.8, 0.4), v(0.14, 0.05, 0.1), Color("2a1a14")).box(v(-0.45, 0.86, 0.34), v(0.14, 0.1, 0.01), Color("2a1a14"))
		"rs_chair": # him
			m.size = v(0.6, 1.0, 0.6)
			for q: Array in [[-0.24, -0.22], [0.24, -0.22], [-0.24, 0.24], [0.24, 0.24]]: m.bar(v(q[0], 0, q[1]), v(q[0], 0.5, q[1]), 0.045, WOOD)
			m.box(v(0, 0.5, 0.02), v(0.62, 0.07, 0.58), WOOD, 1).soft(v(0, 0.57, 0.04), v(0.56, 0.1, 0.5), 0.05, Color("b83a4a"), 15)
			for x: float in [-0.26, 0.26]: m.bar(v(x, 0.5, -0.24), v(x, 1.36, -0.3), 0.045, WOOD).ball(v(x, 1.4, -0.3), v(0.06, 0.06, 0.06), Color("e8b83a"))
			m.box(v(0, 1.2, -0.28), v(0.5, 0.24, 0.05), WOOD, 1).box(v(0, 0.88, -0.26), v(0.5, 0.12, 0.05), WOOD, 1)
			for x: float in [-0.12, 0.12]: m.ball(v(x, 1.2, -0.24), v(0.075, 0.08, 0.03), WHITE).ball(v(x + 0.015, 1.19, -0.215), v(0.03, 0.035, 0.015), BLACK)
			for x: float in [-0.12, 0.12]: m.box(v(x, 1.3, -0.235), v(0.2, 0.02, 0.02), Color("2a2a2a")).box(v(x, 1.11, -0.235), v(0.2, 0.02, 0.02), Color("2a2a2a"))
			m.box(v(0, 0.88, -0.23), v(0.2, 0.03, 0.01), Color("4a1a14"))
		"rs_statue": # nobody knows who it is
			m.size = v(0.9, 1.4, 0.9)
			var g := Color("b8b4a8")
			m.box(v(0, 0.2, 0), v(0.95, 0.4, 0.95), Color("8a8880"), 13).box(v(0, 0.44, 0), v(0.8, 0.08, 0.8), g, 13).say(v(0, 0.22, 0.49), v(0, 0, 0), "?", 0.3, Color("e8c050"))
			for x: float in [-0.1, 0.12]: m.bar(v(x, 0.48, 0), v(x, 1.0, 0), 0.07, g, 13)
			m.soft(v(0, 1.22, 0), v(0.42, 0.52, 0.26), 0.08, g, 13).ball(v(0, 1.62, 0.02), v(0.13, 0.16, 0.14), g, 13).cyl(v(0, 1.74, 0), 0.28, 0.28, 0.02, g, 13, 0, 16).cyl(v(0, 1.75, 0), 0.15, 0.13, 0.15, g, 13, 0, 14)
			m.bar(v(0.2, 1.4, 0), v(0.44, 1.5, 0.1), 0.055, g, 13).bar(v(0.44, 1.5, 0.1), v(0.5, 1.85, 0.12), 0.05, g, 13).bar(v(0.5, 1.8, 0.12), v(0.62, 2.7, 0.2), 0.03, g.lightened(0.15), 13, 0, 6, 0.01).bar(v(-0.2, 1.4, 0), v(-0.34, 1.16, 0.12), 0.055, g, 13).bar(v(-0.34, 1.16, 0.12), v(-0.2, 1.02, 0.18), 0.05, g, 13)
			for i in 5: m.bar(v(-0.05 - i * 0.04, 1.6, -0.1), v(-0.3 - i * 0.05, 1.3 - i * 0.04, -0.2), 0.05, g, 13, 0, 6, 0.02)
		"rs_badger":
			m.size = v(0, 0, 0)
			var gr := Color("6a6a72")
			m.soft(v(0, 0.42, -0.1), v(0.62, 0.5, 0.95), 0.2, gr, 15).ball(v(0, 0.62, 0.45), v(0.24, 0.22, 0.32), Color("f0f0ee"), 15)
			for x: float in [-0.12, 0.12]: m.bar(v(x, 0.78, 0.25), v(x * 0.8, 0.62, 0.72), 0.06, Color("22222a"), 15).ball(v(x * 1.6, 0.82, 0.28), v(0.07, 0.07, 0.04), Color("22222a")).ball(v(x * 0.9, 0.73, 0.6), v(0.03, 0.03, 0.03), WHITE)
			m.ball(v(0, 0.58, 0.77), v(0.05, 0.045, 0.04), BLACK)
			for q: Array in [[-0.22, -0.4], [0.22, -0.4], [-0.22, 0.25], [0.22, 0.25]]: m.bar(v(q[0], 0.3, q[1]), v(q[0], 0.0, q[1] + 0.04), 0.09, Color("22222a"), 15)
			m.box(v(0.34, 0.5, 0.42), v(0.04, 0.36, 0.28), Color("8a6a4a")).box(v(0.37, 0.5, 0.42), v(0.01, 0.3, 0.23), WHITE)
		"rs_disc": # the truth. Track nine's scratched
			m.size = v(1.6, 0.9, 0.5)
			m.at(v(0, 1.55, 0), v(-12, 0, 0)).at(v(0, 1.55, 0), v(78, 0, 0)).cyl(v(0, 0, 0), 1.5, 1.5, 0.05, Color("c8d0e8"), 0, 0.12, 36)
			for i in 10: m.at(v(0, 1.55, 0), v(78, i * 36.0, 0)).box(v(0.85, 0.06, 0), v(1.1, 0.01, 0.16), Color.from_hsv(i / 10.0, 0.45, 1.0), 0, 0.25)
			m.at(v(0, 1.55, 0), v(78, 0, 0)).cyl(v(0, 0.03, 0), 0.42, 0.42, 0.05, Color("e8ecf4"), 0, 0.1, 24).cyl(v(0, 0.05, 0), 0.2, 0.2, 0.05, Color("1a1620"), 0, 0, 20).at()
			m.box(v(0, 0.1, 0.1), v(2.4, 0.2, 0.5), Color("5a4a6a"), 13).say(v(0, 0.12, 0.36), v(0, 0, 0), "TRUTH (AND NINE OTHER HITS)", 0.15, Color("e8c050"))
			m.light(v(0, 1.8, 1.2), Color("c8d8ff"), 1.0, 6.0)
		"rs_crack":
			m.size = v(0, 0, 0)
			var pts := [v(-0.2, 1.3, 0), v(-0.05, 0.9, 0), v(-0.35, 0.62, 0), v(0.1, 0.3, 0), v(-0.15, -0.3, 0), v(0.25, -0.7, 0), v(0.05, -1.3, 0)]
			for i in 6: m.bar(pts[i], pts[i + 1], 0.045, BLACK)
			for q: Array in [[1, 0.8, 1.05], [2, -1.0, 0.4], [3, 1.1, 0.2], [5, -0.7, -1.0]]: m.bar(pts[q[0]], v(q[1], q[2], 0), 0.03, BLACK, 0, 0, 6, 0.01)
		"rs_dragon": # safe up to 450 degrees
			m.size = v(3.0, 0.9, 2.4)
			var red := Color("c83a34")
			for i in 26: m.cyl(v(cos(i * 2.4) * (1.0 + i * 0.055), 0.02 + (25 - i) * 0.014, sin(i * 2.4) * (0.8 + i * 0.045)), 0.32, 0.32, 0.06, [Color("d8a040"), Color("c8c8d0"), Color("b86a3a")][i % 3], 0, 0.12, 14)
			m.soft(v(0, 1.3, 0), v(2.2, 2.0, 1.0), 0.4, red, 15).soft(v(0, 2.5, 0), v(2.0, 1.5, 0.95), 0.45, red, 15).at(v(1.45, 1.75, 0.1), v(0, 0, -32)).soft(v(0, 0, 0), v(0.8, 1.5, 0.75), 0.36, red, 15).at()
			for x: float in [-0.7, -0.25, 0.25, 0.7]: m.box(v(x, 2.0, 0.5), v(0.03, 1.9, 0.02), red.darkened(0.2))
			m.soft(v(0, 0.45, 0), v(2.36, 0.42, 1.12), 0.15, Color("f0e8d8"), 15)
			for x: float in [-0.42, 0.42]: m.ball(v(x, 2.72, 0.5), v(0.28, 0.3, 0.12), WHITE).ball(v(x + 0.05, 2.66, 0.62), v(0.12, 0.13, 0.05), BLACK)
			for x: float in [-0.42, 0.42]: m.at(v(x, 3.02, 0.56), v(0, 0, 24 * signf(-x))).box(v(0, 0, 0), v(0.6, 0.1, 0.08), Color("5a1414")).at()
			m.box(v(0, 1.95, 0.5), v(1.5, 0.5, 0.06), Color("4a0e12"))
			for i in 6:
				m.at(v(-0.62 + i * 0.25, 2.14, 0.55), v(0, 0, 45)).box(v(0, 0, 0), v(0.16, 0.16, 0.03), WHITE).at()
				m.at(v(-0.62 + i * 0.25, 1.76, 0.55), v(0, 0, 45)).box(v(0, 0, 0), v(0.16, 0.16, 0.03), WHITE).at()
			for i in 5: m.at(v(-0.7 + i * 0.35, 3.3 - absf(i - 2) * 0.09, 0), v(0, 0, 45)).box(v(0, 0, 0), v(0.34, 0.34, 0.1), Color("e8b83a")).at()
			m.light(v(0, 2.0, 1.8), Color("ffb070"), 1.6, 8.0)
		"rs_hand": # lunch
			m.size = v(0, 0, 0)
			var skin := Color("e6b498")
			m.cyl(v(0, 0, 0), 1.7, 2.3, 0.18, Color("e8eef4"), 0, 0, 30).cyl(v(0, 0.14, 0), 1.75, 1.9, 0.05, Color("c8d4e0"), 0, 0, 30)
			for i in 9: m.at(v(cos(i * 2.3) * 0.95 * (i % 3 + 1) / 3.0, 0.42 + (i / 4) * 0.28, sin(i * 2.3) * 0.95 * (i % 3 + 1) / 3.0), v(0, i * 47.0, 8)).soft(v(0, 0, 0), v(1.25, 0.34, 0.5), 0.16, Color("d8943a"), 15).at()
			m.cyl(v(-1.1, 0.16, 0.9), 0.34, 0.4, 0.3, WHITE, 0, 0, 16).cyl(v(-1.1, 0.42, 0.9), 0.36, 0.36, 0.05, Color("f4f0dc"), 0, 0, 16)
			for i in 4: m.bar(v(2.0, -0.12 - i * 0.02, -0.66 + i * 0.42), v(3.1, 0.35, -0.6 + i * 0.38), 0.22, skin)
			m.bar(v(1.8, 0.34, 0.2), v(3.0, 0.75, 0.0), 0.24, skin).soft(v(3.6, 0.65, 0), v(1.5, 0.75, 1.7), 0.32, skin).bar(v(4.1, 0.9, 0), v(7.6, 4.8, -0.6), 0.62, skin, 0, 0, 14).bar(v(5.6, 2.6, -0.24), v(9.0, 6.4, -0.8), 0.95, Color("b4687c"), 16, 0, 14)
		"rs_plate": # with a lighthouse
			m.size = v(0, 0, 0)
			m.box(v(0, 0.06, 0), v(1.7, 0.12, 1.7), Color("b88a5a"), 15).box(v(0, 0.125, 0), v(1.45, 0.02, 1.45), Color("8ac0d8")).box(v(0, 0.14, 0.05), v(0.2, 0.01, 0.8), WHITE).box(v(0, 0.145, 0.1), v(0.21, 0.01, 0.12), Color("c83a34")).box(v(0, 0.145, -0.16), v(0.21, 0.01, 0.12), Color("c83a34")).box(v(0, 0.14, 0.58), v(1.2, 0.01, 0.22), Color("4a8a5a"))
		"rs_books": # w across
			m.size = v(w, 2.4, 0.5)
			var x := -w / 2
			var i := int(o.get("n", 0))
			while x < w / 2 - 0.3:
				var t := 0.34 + (i * 7 % 5) * 0.09
				var h := 2.3 + (i * 5 % 4) * 0.28
				var c: Color = [Color("7a2a3a"), Color("2a4a6a"), Color("4a5a2a"), Color("6a4a2a"), Color("3a2a5a"), Color("a88a3a")][i % 6]
				m.box(v(x + t / 2, h / 2, 0), v(t - 0.03, h, 0.5), c, 15).box(v(x + t / 2, h - 0.35, 0.255), v(t - 0.05, 0.08, 0.01), Color("e8c860")).box(v(x + t / 2, 0.4, 0.255), v(t - 0.05, 0.08, 0.01), Color("e8c860"))
				if i % 2 == 0: m.at(v(x + t / 2, h / 2, 0.262), v(0, 0, -90)).say(v(0, 0, 0), v(0, 0, 0), ["DOOM", "ELVES", "TAXES", "DOOM II", "SOUP", "BATS"][(i / 2) % 6], 0.2, Color("f0dca0")).at()
				x += t
				i += 1
		"rs_broc":
			m.size = v(0.9, 2, 0.9)
			var g := Color("4a8a3a").lightened(float(o.get("n", 0)) * 0.04)
			m.bar(v(0, 0, 0), v(0, 1.5, 0), 0.36, Color("a8c87a"), 0, 0, 10, 0.3)
			for i in 5: m.bar(v(0, 1.0, 0), v(cos(i * 1.26) * 0.8, 1.9, sin(i * 1.26) * 0.8), 0.18, Color("a8c87a"))
			for i in 16: m.ball(v(cos(i * 2.4) * (0.25 + (i % 4) * 0.27), 2.2 + (i % 3) * 0.24 - (i % 4) * 0.1, sin(i * 2.4) * (0.25 + (i % 4) * 0.27)), v(0.44, 0.38, 0.44), g.darkened((i % 3) * 0.06), 15)
		"rs_pencil": # stood on its end
			m.size = v(0.6, 3, 0.6)
			var h: float = o.get("h", 4.2)
			m.cyl(v(0, 0, 0), 0.3, 0.3, 0.45, Color("d88a94"), 0, 0, 12).cyl(v(0, 0.4, 0), 0.32, 0.32, 0.35, Color("c8c8d0"), 0, 0.05, 12).cyl(v(0, 0.75, 0), 0.29, 0.29, h - 0.75, col if has else Color("e8b83a"), 0, 0, 6).cyl(v(0, h, 0), 0.29, 0.07, 0.75, Color("e8cda0"), 0, 0, 6).cyl(v(0, h + 0.75, 0), 0.07, 0.01, 0.2, BLACK, 0, 0, 6)
			m.at(v(0, h * 0.62, 0.27), v(0, 0, 90)).say(v(0, 0, 0), v(0, 0, 0), "No. 2", 0.3, Color("2a5a3a")).at()
		"rs_ruler":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.12, 0), v(8.4, 0.08, 1.9), Color("e8c878"), 1).box(v(0, 0.17, -0.86), v(8.4, 0.02, 0.06), Color("c8ccd4"))
			for i in 33: m.box(v(-4.0 + i * 0.25, 0.165, 0.72 - (0.12 if i % 4 == 0 else 0.0)), v(0.03, 0.01, 0.3 + (0.24 if i % 4 == 0 else 0.0)), BLACK)
			for i in 8: m.say(v(-3.86 + i * 1.0, 0.17, 0.1), v(-90, 0, 0), str(i + 1), 0.4, BLACK)
			m.say(v(0.6, 0.17, -0.48), v(-90, 0, 0), "PROPERTY OF NORBERT. KEEP OFF.", 0.26, Color("a83a32"), "hand")
		"rs_milk": # a cottage
			m.size = v(2.4, 3, 2.4)
			var c := col if has else Color("f0ece0")
			m.box(v(0, 1.3, 0), v(2.4, 2.6, 2.4), c).box(v(0, 1.9, 0), v(2.43, 0.7, 2.43), Color(o.get("b", "3a7ac8")))
			for z: float in [-1.0, 1.0]: m.at(v(0, 3.05, z * 0.55), v(z * 48, 0, 0)).box(v(0, 0, 0), v(2.42, 0.08, 1.7), c).at()
			m.box(v(0, 3.85, 0), v(2.4, 0.6, 0.1), c).box(v(-0.6, 0.65, 1.21), v(0.7, 1.3, 0.04), Color("7a4a2a"), 1).box(v(0.55, 0.85, 1.21), v(0.6, 0.5, 0.03), Color("ffe08a"), 0, 0.8).box(v(1.21, 0.9, 0.2), v(0.03, 0.5, 0.6), Color("ffe08a"), 0, 0.8)
			m.say(v(0, 1.92, 1.225), v(0, 0, 0), tag if tag else "MILK", 0.62, WHITE).say(v(1.225, 1.92, 0), v(0, 90, 0), tag if tag else "MILK", 0.62, WHITE)
		"rs_cards": # don't sneeze
			m.size = v(2.2, 2, 1.4)
			for lvl in 3:
				for k in 3 - lvl:
					var x := (k - (2 - lvl) * 0.5) * 0.95
					for sgn: float in [-1.0, 1.0]:
						m.at(v(x + sgn * 0.24, 0.6 + lvl * 1.2, 0), v(0, 0, sgn * 20)).box(v(0, 0, 0), v(0.04, 1.26, 1.0), WHITE).box(v(0.025, 0, 0), v(0.01, 1.1, 0.84), Color("b83a4a"), 5).at()
				if lvl < 2: m.box(v(0, 1.2 + lvl * 1.2, 0), v(2.2 - lvl * 0.9, 0.03, 1.0), WHITE)
			m.say(v(0.63, 0.75, 0.0), v(0, 90, 20), "A", 0.5, Color("a83232"))
		"rs_mug": # a tower, or a well
			m.size = v(2.2, 2.4, 2.2)
			var c := col if has else Color("e8e4da")
			m.cyl(v(0, 0, 0), 1.1, 1.15, 2.4, c, 0, 0, 24).cyl(v(0, 2.3, 0), 1.02, 1.02, 0.08, Color("4a2a18"), 0, 0, 24)
			for i in 6: m.bar(v(-1.05 - sin(i * PI / 6) * 0.65, 0.5 + i * 0.25, 0), v(-1.05 - sin((i + 1) * PI / 6) * 0.65, 0.5 + (i + 1) * 0.25, 0), 0.15, c)
			m.say(v(0, 1.3, 1.14), v(0, 0, 0), tag if tag else "No. 1 MOM", 0.36, Color("a83a5a"))
			m.box(v(0, 0.45, 1.12), v(0.55, 0.9, 0.08), Color("5a3a24"), 1)
		"rs_die":
			m.size = v(1.0, 1.0, 1.0)
			var s: float = o.get("s", 1.0)
			m.at(v(0, s * 0.5, 0), v(0, 0, 0)).soft(v(0, 0, 0), v(s, s, s), s * 0.12, col if has else Color("a83232"))
			for q: Array in [[0, 0], [-0.25, -0.25], [0.25, 0.25]]: m.ball(v(q[0] * s, q[1] * s, s * 0.5), v(0.09 * s, 0.09 * s, 0.02), WHITE).ball(v(s * 0.5, q[1] * s, -q[0] * s), v(0.02, 0.09 * s, 0.09 * s), WHITE)
			for q: Array in [[-0.25, -0.25], [0.25, 0.25], [-0.25, 0.25], [0.25, -0.25]]: m.ball(v(q[0] * s, s * 0.5, q[1] * s), v(0.09 * s, 0.02, 0.09 * s), WHITE)
			m.at()
		"rs_can": # a round tower. It's a bit flat now
			m.size = v(1.5, 2.4, 1.5)
			m.cyl(v(0, 0, 0), 0.66, 0.78, 0.16, Props.STEEL, 0, 0, 22).cyl(v(0, 0.16, 0), 0.78, 0.78, 2.5, col if has else Color("3aa85a"), 0, 0, 22).cyl(v(0, 2.66, 0), 0.78, 0.62, 0.2, Props.STEEL, 0, 0, 22).cyl(v(0, 2.86, 0), 0.66, 0.66, 0.05, Props.STEEL, 0, 0, 22)
			m.say(v(0, 1.7, 0.8), v(0, 0, 0), "FIZZ", 0.5, WHITE).ball(v(0.0, 1.05, 0.72), v(0.35, 0.3, 0.1), Color("ffd84a"))
			m.box(v(0.3, 0.55, 0.74), v(0.4, 0.8, 0.08), Color("2a3a2a"))
		"rs_nachos": # the mountains
			m.size = v(2.6, 2, 2.0)
			for i in 14:
				var a := i * 2.4
				m.at(v(cos(a) * (0.3 + (i % 4) * 0.33), 0.5 + (13 - i) * 0.12, sin(a) * (0.2 + (i % 4) * 0.27)), v(30 + i * 23 % 50, i * 51.0, 20 + i * 31 % 40)).box(v(0, 0, 0), v(1.15, 0.07, 1.0), Color("e8b040").darkened((i % 3) * 0.08), 13).at()
			for i in 6: m.ball(v(cos(i * 1.9) * 0.6, 1.5 + (i % 3) * 0.3, sin(i * 1.9) * 0.5), v(0.4, 0.16, 0.36), Color("ffd24a"))
			for i in 5: m.cyl(v(cos(i * 2.7) * 0.7, 1.4 + (i % 2) * 0.4, sin(i * 2.7) * 0.6), 0.14, 0.14, 0.06, Color("4a8a3a"), 0, 0, 10)
		"rs_eraser":
			m.size = v(1.6, 0.6, 0.8)
			m.soft(v(0, 0.35, 0), v(1.7, 0.7, 0.9), 0.12, Color("e89aa4")).box(v(0.35, 0.35, 0), v(1.0, 0.74, 0.94), Color("3a5a9a")).say(v(0.35, 0.36, 0.48), v(0, 0, 0), "MISTAKES", 0.2, WHITE)
		"rs_stool":
			m.size = v(0.6, 0.5, 0.6)
			m.cyl(v(0, 0, 0), 0.34, 0.34, 0.5, Color("e8dcc0"), 0, 0, 16).cyl(v(0, 0.5, 0), 0.36, 0.36, 0.05, Color("c84a4a"), 0, 0, 16).cyl(v(0, 0.55, 0), 0.12, 0.12, 0.01, WHITE, 0, 0, 12)
		"rs_bar": # a pizza box, lying down
			m.size = v(w, 0.9, 0.8)
			m.box(v(0, 0.5, 0), v(w, 1.0, 0.8), Color("c8a070"), 15).box(v(0, 1.02, 0), v(w + 0.1, 0.06, 0.95), Color("e8dcc4")).say(v(0, 0.55, 0.41), v(0, 0, 0), "HOT & FRESH", 0.42, Color("a83232"))
			for i in 4: m.cyl(v(-w / 2 + 0.5 + i * (w - 1.0) / 3, 1.05, -0.05), 0.12, 0.15, 0.24, [Color("d84a4a"), Color("4a7ad8"), Color("e8c040"), Color("4aa86a")][i], 0, 0, 12)
		"rs_ice": # and it's still fizzing
			m.size = v(0, 0, 0)
			m.at(v(0, 0.28, 0), v(12, 0, 9)).soft(v(0, 0, 0), v(1.25, 0.95, 1.2), 0.14, Color("c8e4f4"), 0, 0.12).soft(v(0.1, 0.12, 0.1), v(0.8, 0.8, 0.8), 0.1, Color("eaf6ff"), 0, 0.15).at()
			for i in 22:
				var a := i * 2.4
				m.ball(v(cos(a) * (0.9 + (i % 5) * 0.3), 0.05, sin(a) * (0.9 + (i % 4) * 0.42)), v(0.07 + (i % 3) * 0.05, 0.06, 0.07 + (i % 3) * 0.05), Color("e0b080"), 0, 0.1)
		"lm_find": # something somebody's dropped, on a crate, with a light on it
			m.size = v(0, 0, 0)
			m.box(v(0, 0.16, 0), v(0.5, 0.32, 0.5), Color("8a6a42"), 17).light(v(0, 1.3, 0), Color("a8ffd8"), 1.1, 4.0).cyl(v(0, 0.02, 0), 0.62, 0.62, 0.02, Color("8affc8"), 0, 0.9, 24)
			match o.get("k", ""):
				"shot": m.cyl(v(0, 0.33, 0), 0.13, 0.17, 0.26, WHITE, 0, 0, 14).cyl(v(0, 0.57, 0), 0.15, 0.15, 0.02, Color("2a1408"), 0, 0, 14).cyl(v(0, 0.32, 0), 0.24, 0.24, 0.02, WHITE, 0, 0, 16)
				"clock":
					m.at(v(0, 0.6, 0), v(90, 0, 0)).cyl(v(0, -0.07, 0), 0.24, 0.24, 0.14, Color("c83a3a"), 0, 0, 20).cyl(v(0, 0.075, 0), 0.2, 0.2, 0.01, WHITE, 0, 0.3, 20).at()
					for x: float in [-0.15, 0.15]: m.ball(v(x, 0.88, 0), v(0.1, 0.08, 0.09), Color("e8c050")).bar(v(x, 0.4, 0), v(x * 1.4, 0.32, 0), 0.03, BLACK)
					m.bar(v(0, 0.6, 0.09), v(0, 0.74, 0.09), 0.012, BLACK).bar(v(0, 0.6, 0.09), v(0.09, 0.56, 0.09), 0.012, BLACK)
				"thermos": m.cyl(v(0, 0.32, 0), 0.14, 0.14, 0.5, Color("3a7a5a"), 16, 0, 14).cyl(v(0, 0.82, 0), 0.13, 0.11, 0.16, Color("c8ccd4"), 0, 0, 14)
				"tender": m.at(v(0, 0.48, 0), v(0, 30, 14)).soft(v(0, 0, 0), v(0.56, 0.2, 0.24), 0.09, Color("d8943a"), 15).at().box(v(0, 0.34, 0), v(0.44, 0.02, 0.4), WHITE)
				"record": m.at(v(0, 0.62, 0), v(74, 0, 0)).cyl(v(0, 0, 0), 0.3, 0.3, 0.025, BLACK, 0, 0, 24).cyl(v(0, 0.02, 0), 0.1, 0.1, 0.015, Color("e85a4a"), 0, 0, 16).at()
				"brim": m.cyl(v(0, 0.36, 0), 0.62, 0.62, 0.03, Color("2a2830"), 15, 0, 24).cyl(v(0, 0.38, 0), 0.19, 0.17, 0.2, Color("2a2830"), 15, 0, 16).cyl(v(0, 0.38, 0), 0.193, 0.192, 0.06, Color("8a2f36"), 0, 0, 16)
		"lm_truck": # it's bin day
			m.size = v(0, 0, 0)
			var g := Color("3a7a4a")
			m.box(v(0, 1.5, -0.9), v(2.1, 2.2, 4.2), g).box(v(0, 1.25, 2.0), v(2.0, 1.7, 1.3), Color("e8e4d8")).box(v(0, 1.6, 2.68), v(1.7, 0.7, 0.04), Color("2a3a48")).box(v(0, 0.45, 0.2), v(1.9, 0.3, 5.0), BLACK)
			for x: float in [-0.95, 0.95]:
				for z: float in [-2.2, -1.2, 1.9]: m.at(v(x, 0.45, z), v(0, 0, 90)).cyl(v(0, -0.14, 0), 0.45, 0.45, 0.28, BLACK, 0, 0, 14).at()
			for x: float in [-0.7, 0.7]: m.ball(v(x, 0.8, 2.67), v(0.14, 0.14, 0.05), Color("fff4c0"), 0, 2.0)
			m.ball(v(0, 2.25, 2.0), v(0.18, 0.14, 0.18), Color("ffb03a"), 0, 2.0).light(v(0, 1.2, 4.4), Color("fff0c0"), 2.0, 9.0)
			m.say(v(1.06, 1.7, -0.9), v(0, 90, 0), "PUDDING FALLS WASTE", 0.4, WHITE).say(v(1.06, 1.25, -0.9), v(0, 90, 0), "WE TAKE IT PERSONALLY", 0.24, Color("ffe08a"))
			for i in 3: m.ball(v(-0.5 + i * 0.5, 0.95, -3.1), v(0.36, 0.34, 0.3), Color("22242a"), 15)
		"rs_none":
			m.size = v(0, 0, 0)
		"rs_sign":
			m.size = v(0.3, 1.2, 0.3)
			m.bar(v(0, 0, 0), v(0, 1.3, 0), 0.05, Color("e8dcc0")).box(v(0, 1.35, 0.06), v(1.9, 0.75, 0.03), Color("fff08a")).say(v(0, 1.35, 0.08), v(0, 0, 0), tag, float(o.get("px", 0.26)), Color("2a2a5a"), "hand")
		_:
			m.size = v(1, 1, 1)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

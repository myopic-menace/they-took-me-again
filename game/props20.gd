class_name Props20
## Things nobody was meant to walk round the back of.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const PLY := Color("c8a878")
const ON := Color("5affb8")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	var small: String = o.get("u", "")
	var w: float = o.get("w", 2.0)
	var h: float = o.get("h", 4.4)
	match kind:
		"sm_dash":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.012, 0), v(1.5, 0.02, 0.18), Color("f0e080"))
		"sm_front": # a building, as seen from exactly one side
			m.size = v(w, 3, 0.3)
			var body := h if o.get("gable", 0) == 0 else h - 1.3
			m.box(v(0, body / 2, 0), v(w, body, 0.1), col, 9 if o.get("gable", 0) == 1 else 2)
			if o.get("gable", 0) == 1:
				for i in 9: m.box(v(0, body + 0.08 + i * 0.15, 0), v((w + 0.4) * (1.0 - i / 9.0), 0.16, 0.12), Color("6a4038"))
			else: m.box(v(0, body, 0.02), v(w + 0.1, 0.22, 0.2), col.darkened(0.35))
			m.box(v(-w * 0.26, 1.05, 0.06), v(1.0, 2.1, 0.03), Color("5a3a28")).ball(v(-w * 0.26 + 0.36, 1.0, 0.09), v(0.05, 0.05, 0.02), Color("e8c040"))
			m.box(v(w * 0.2, 1.45, 0.06), v(w * 0.4, 1.2, 0.03), WHITE).box(v(w * 0.2, 1.45, 0.07), v(w * 0.4 - 0.16, 1.04, 0.03), Color("9adaf8"), 0, 0.3).box(v(w * 0.2, 1.45, 0.08), v(0.07, 1.04, 0.03), WHITE).box(v(w * 0.2, 1.45, 0.08), v(w * 0.4, 0.07, 0.03), WHITE)
			m.box(v(0, 2.72, 0.07), v(minf(w - 0.6, tag.length() * 0.42 + 0.4), 0.56, 0.05), Color("fff8e0")).say(v(0, 2.72, 0.1), v(0, 0, 0), tag, 0.42, BLACK)
			for x: float in [-w * 0.4, w * 0.4]: m.bar(v(x, body * 0.7, -0.05), v(x, 0, -1.3), 0.05, PLY)
		"sm_backs":
			m.size = v(w, 3, 0.5)
			m.box(v(0, h / 2, 0), v(w, h, 0.1), PLY, 1)
			for x: float in [-w / 2 + 0.1, 0.0, w / 2 - 0.1]: m.box(v(x, h / 2, 0.1), v(0.14, h, 0.12), PLY.darkened(0.25), 1)
			for y: float in [0.3, h - 0.3]: m.box(v(0, y, 0.1), v(w, 0.14, 0.1), PLY.darkened(0.25), 1)
			for x: float in [-w * 0.42, w * 0.42]: m.bar(v(x, h * 0.75, 0.1), v(x, 0, 1.5), 0.07, PLY.darkened(0.15)).ball(v(x, 0.12, 1.5), v(0.36, 0.14, 0.28), Color("a89878"), 15)
			m.say(v(0, h * 0.62, 0.18), v(0, 0, 0), tag, 0.46, BLACK).say(v(0, h * 0.62 - 0.5, 0.18), v(0, 0, 0), small, 0.25, Color("a83a3a"), "hand")
		"sm_sign":
			m.size = v(1.2, 1.3, 0.2)
			m.bar(v(0, 0, 0), v(0, 0.8, 0), 0.04, STEEL).box(v(0, 1.1, 0.02), v(1.7, 0.7, 0.05), Color("ff4ad8")).say(v(0, 1.22, 0.06), v(0, 0, 0), tag, 0.27, BLACK).say(v(0, 0.95, 0.06), v(0, 0, 0), small, 0.15, BLACK)
		"sm_tree":
			m.size = v(0.8, 2.6, 0.8)
			if o.has("ok"): # what a tree looks like, if you've had one described to you
				var leaf := Color("3a9a4a") if not o.has("bare") else Color("8a96a0")
				m.box(v(0, 0.6, 0), v(0.36, 1.2, 0.36), Color("8a5a34") if not o.has("bare") else Color("a8b0b8"))
				for i in 3: m.cyl(v(0, 1.0 + i * 0.7, 0), 1.15 - i * 0.3, 0.1, 1.0, leaf.lightened(i * 0.07), 0, 0, 6)
			else:
				for y in 6:
					for x in 4:
						for z in 4:
							if (y == 0 or y == 1) and (x in [0, 3] or z in [0, 3]): continue
							if y > 1 and x in [1, 2] and z in [1, 2] and y < 5: continue
							m.box(v(-0.75 + x * 0.5, 0.25 + y * 0.5, -0.75 + z * 0.5), v(0.5, 0.5, 0.5), Color("ff2ae0") if (x + y + z) % 2 == 0 else Color("101014"), 0, 0.35 if (x + y + z) % 2 == 0 else 0.0)
				m.box(v(0, 1.95, 1.03), v(1.7, 0.72, 0.04), WHITE).say(v(0, 2.1, 1.06), v(0, 0, 0), "TREE", 0.32, BLACK).say(v(0, 1.8, 1.06), v(0, 0, 0), "ART TO COME", 0.2, Color("a83a3a"))
		"sm_car": # it's got somewhere to be
			m.size = v(1.9, 1.4, 2.2)
			var c := Color("3a7ae0")
			m.box(v(0, 0.55, 0.3), v(1.7, 0.55, 2.6), c).box(v(0, 1.05, 0.0), v(1.5, 0.55, 1.6), c.lightened(0.1)).box(v(0, 1.06, 0.82), v(1.3, 0.4, 0.04), Color("bfe8ff"), 0, 0.3).box(v(0.76, 1.06, 0.0), v(0.04, 0.38, 1.3), Color("bfe8ff"), 0, 0.3)
			for x: float in [-0.8, 0.8]: m.box(v(x, 0.28, 1.0), v(0.26, 0.56, 0.56), BLACK).box(v(x * 0.75, 0.62, 1.62), v(0.3, 0.16, 0.04), Color("ff3a2a"), 0, 1.2)
			m.box(v(0, 0.55, 1.62), v(0.5, 0.18, 0.03), WHITE).say(v(0, 0.55, 1.65), v(0, 0, 0), "CAR 1", 0.15, BLACK)
			for i in 5: m.box(v(-0.9 + i * 0.45, 0.2 + (i * 7 % 5) * 0.28, -0.82), v(0.2, 0.2, 0.2), ON, 0, 0.9)
		"sm_lamp":
			m.size = v(0.4, 3, 0.4)
			m.bar(v(0, 0.34, 0), v(0, 3.3, 0), 0.06, Color("3a4a44")).box(v(0, 0.36, 0), v(0.4, 0.12, 0.4), Color("3a4a44")).ball(v(0, 3.45, 0), v(0.24, 0.24, 0.24), Color("fff0c0"), 0, 1.0).cyl(v(0, 0.005, 0), 0.26, 0.26, 0.01, Color("2a4a24"), 0, 0, 12)
		"sm_bench":
			m.size = v(1.7, 1.0, 0.6)
			m.box(v(0, 0.45, 0), v(1.7, 0.1, 0.5), Color("a86a3a")).box(v(0, 0.85, -0.24), v(1.7, 0.4, 0.08), Color("a86a3a"))
			for x: float in [-0.7, 0.7]: m.box(v(x, 0.22, 0), v(0.1, 0.44, 0.44), BLACK)
			m.box(v(0, 1.75, 0), v(1.5, 0.36, 0.04), Color("20303a")).say(v(0, 1.75, 0.03), v(0, 0, 0), "PRESS TO SIT", 0.19, ON).say(v(0, 1.75, -0.03), v(0, 180, 0), "PRESS TO SIT", 0.19, ON)
		"sm_fence":
			m.size = v(w, 1.0, 0.3)
			for i in int(w / 0.4): m.box(v(-w / 2 + 0.2 + i * 0.4, 0.42, 0), v(0.26, 0.84, 0.06), WHITE)
			for y: float in [0.25, 0.62]: m.box(v(0, y, -0.04), v(w, 0.09, 0.05), WHITE.darkened(0.1))
		"sm_gap": # where it doesn't quite meet
			m.size = v(1.2, 2, 0.6)
			m.box(v(0, 1.7, 0), v(0.34, 3.4, 0.05), Color("06100c"))
			for i in 16: m.say(v(-0.08 + (i % 2) * 0.16, 0.2 + i * 0.2, 0.04), v(0, 0, 0), str(i * 7 % 2), 0.22, ON)
			for i in 7: m.box(v(-0.4 + (i * 5 % 7) * 0.13, 0.3 + i * 0.42, 0.1), v(0.16, 0.16, 0.16), Color("ff2ae0") if i % 2 else ON, 0, 1.0)
			m.light(v(0, 1.4, 0.8), ON, 2.0, 5.0)
		"sm_sun":
			m.size = v(0, 0, 0)
			m.box(v(0, 0, 0), v(1.7, 1.7, 0.1), Color("ffe04a"), 0, 0.9)
			for i in 8: m.at(v(cos(i * TAU / 8) * 1.45, sin(i * TAU / 8) * 1.45, 0), v(0, 0, i * 45)).box(v(0, 0, 0), v(0.6, 0.2, 0.08), Color("ffe04a"), 0, 0.9).at()
		"sm_cloud":
			m.size = v(0, 0, 0)
			for q: Array in [[0.0, 0.0, 2.6, 0.7], [-0.4, 0.5, 1.2, 0.6], [0.5, 0.45, 1.0, 0.5]]: m.box(v(q[0], q[1], 0), v(q[2], q[3], 0.16), WHITE, 0, 0.25)
		"sm_clouds":
			m.size = v(3.0, 1.6, 1.2)
			for i in 6: m.ball(v(-1.1 + (i % 3) * 1.1, 0.4 + (i / 3) * 0.6, (i % 2) * 0.4 - 0.2), v(0.72, 0.42, 0.5), WHITE, 15, 0.15)
			m.box(v(0, 0.5, 0.75), v(1.7, 0.5, 0.05), Color("20303a")).say(v(0, 0.58, 0.78), v(0, 0, 0), "CLOUDS", 0.25, WHITE).say(v(0, 0.38, 0.78), v(0, 0, 0), "ASSORTED", 0.15, WHITE)
		"sm_grid":
			m.size = v(0, 0, 0)
			var d: float = o.get("d", 4.0)
			for i in int(w) + 1: m.box(v(-w / 2 + i, 0.006, 0), v(0.03, 0.01, d), Color("1a8a6a"), 0, 0.5)
			for i in int(d) + 1: m.box(v(0, 0.006, -d / 2 + i), v(w, 0.01, 0.03), Color("1a8a6a"), 0, 0.5)
		"sm_moon":
			m.size = v(0.8, 3, 0.8)
			m.bar(v(0, 0, 0), v(0, 2.2, 0), 0.06, PLY).cyl(v(0, 0, 0), 0.5, 0.4, 0.12, PLY.darkened(0.2)).ball(v(0, 2.9, 0), v(0.85, 0.85, 0.2), Color("f4f0d8"), 0, 0.8)
			for q: Array in [[-0.3, 3.1, 0.2], [0.25, 2.7, 0.26], [0.1, 3.3, 0.13]]: m.ball(v(q[0], q[1], 0.17), v(q[2], q[2], 0.05), Color("c8c4a8"), 0, 0.4)
			m.box(v(0, 1.2, 0.08), v(0.9, 0.34, 0.03), WHITE).say(v(0, 1.2, 0.1), v(0, 0, 0), "MOON", 0.24, BLACK)
		"sm_box":
			m.size = v(1.3, 1.0, 1.1)
			var b := col if has else Color("5a9ac8")
			m.box(v(0, 0.5, 0), v(1.3, 1.0, 1.1), b).box(v(0, 1.01, 0), v(1.34, 0.05, 0.2), Color("e8dcb0")).say(v(0, 0.62, 0.56), v(0, 0, 0), tag, minf(0.3, 1.9 / maxf(tag.length(), 1)), WHITE).say(v(0, 0.3, 0.56), v(0, 0, 0), small, 0.16, WHITE).say(v(0.66, 0.55, 0), v(0, 90, 0), tag, minf(0.3, 1.6 / maxf(tag.length(), 1)), WHITE)
		"sm_hats":
			m.size = v(3.4, 1.7, 0.5)
			m.bar(v(-1.7, 1.5, 0), v(1.7, 1.5, 0), 0.03, STEEL)
			for x: float in [-1.7, 1.7]: m.bar(v(x, 0, 0), v(x, 1.5, 0), 0.03, STEEL).box(v(x, 0.03, 0), v(0.1, 0.06, 0.6), STEEL)
			var cs := ["c83a3a", "3a5ac8", "d8b04a", "3a9a5a", "8a5ac8"]
			for i in 5:
				var x := -1.3 + i * 0.65
				m.bar(v(x, 1.5, 0), v(x, 1.25, 0), 0.01, BLACK)
				match i:
					0: m.ball(v(x, 1.14, 0), v(0.24, 0.1, 0.24), Color(cs[i]), 15).bar(v(x, 1.2, 0), v(x + 0.03, 1.3, 0), 0.02, Color(cs[i])) # a beret
					1: m.cyl(v(x, 0.98, 0), 0.27, 0.15, 0.22, Color(cs[i]), 15, 0, 14) # a bucket
					2: m.cyl(v(x, 0.8, 0), 0.22, 0.01, 0.5, Color(cs[i]), 0, 0, 14).ball(v(x, 1.3, 0), v(0.06, 0.06, 0.06), WHITE) # a party
					3: m.ball(v(x, 1.1, 0), v(0.19, 0.16, 0.19), Color(cs[i])).bar(v(x, 1.22, 0), v(x, 1.36, 0), 0.015, STEEL).box(v(x, 1.36, 0), v(0.5, 0.02, 0.08), Color("e83a3a")) # a propeller
					4: m.cyl(v(x, 0.92, 0), 0.32, 0.32, 0.03, Color(cs[i]), 0, 0, 16).cyl(v(x, 0.92, 0), 0.16, 0.18, 0.4, Color(cs[i]), 0, 0, 14)
			m.box(v(0, 0.55, 0.1), v(1.8, 0.5, 0.04), Color("20303a")).say(v(0, 0.64, 0.13), v(0, 0, 0), "HATS", 0.24, WHITE).say(v(0, 0.43, 0.13), v(0, 0, 0), "REJECTED", 0.17, Color("ff7a6a"))
		"sm_letters": # it was going to be on the box
			m.size = v(7.4, 1.4, 0.6)
			m.box(v(0, 0.1, 0), v(7.4, 0.2, 0.6), Color("20303a")).box(v(0, 0.75, -0.1), v(7.2, 1.1, 0.12), Color("ffb03a")).say(v(0, 0.8, 0), v(0, 0, 0), "NORB'S BIG ADV", 0.95, Color("8a1a2a"))
		"sm_tutor": # it only wants to help
			m.size = v(1.5, 2, 0.9)
			m.soft(v(0, 1.75, 0), v(1.4, 1.4, 0.8), 0.14, Color("ffc83a"), 0, 0.25)
			for x: float in [-0.3, 0.3]: m.ball(v(x, 1.95, 0.4), v(0.18, 0.22, 0.06), WHITE, 0, 0.3).ball(v(x + 0.04, 1.93, 0.46), v(0.075, 0.1, 0.03), BLACK)
			for i in 9: m.ball(v(-0.32 + i * 0.08, 1.5 - 0.12 * (1.0 - pow((i - 4) / 4.0, 2)), 0.41), v(0.05, 0.05, 0.03), Color("6a3a10"))
			m.say(v(0, 2.62, 0), v(0, 0, 0), "!", 0.7, Color("ffe04a")).cyl(v(0, 0.01, 0), 0.6, 0.6, 0.01, Color("ffc83a"), 0, 0.5, 18).light(v(0, 1.6, 1.0), Color("ffd86a"), 1.8, 5.0)
		"sm_slider":
			m.size = v(3.6, 1.0, 0.8)
			m.box(v(0, 0.35, 0), v(3.7, 0.7, 0.9), Color("20303a")).box(v(0, 0.72, 0), v(3.8, 0.06, 1.0), Color("3a5a68"))
			m.box(v(0, 0.76, 0), v(2.8, 0.04, 0.14), Color("0a1418")).box(v(0, 0.785, 0), v(2.7, 0.01, 0.05), ON, 0, 1.0)
			for i in 9: m.box(v(-1.3 + i * 0.325, 0.76, 0.3), v(0.03, 0.02, 0.12), WHITE)
			m.box(v(0, 1.95, -0.42), v(3.5, 0.95, 0.06), Color("0e1a22")).say(v(0, 2.12, -0.38), v(0, 0, 0), tag, 0.42, ON).say(v(0, 1.72, -0.38), v(0, 0, 0), small, 0.28, WHITE)
			for x: float in [-1.6, 1.6]: m.bar(v(x, 0.7, -0.42), v(x, 1.6, -0.42), 0.04, STEEL)
		"sm_knob":
			m.size = v(0, 0, 0)
			m.soft(v(0, 0.98, 0), v(0.36, 0.42, 0.62), 0.08, Color("ff6a4a"), 0, 0.25).box(v(0, 1.2, 0), v(0.05, 0.02, 0.5), WHITE)
		"sm_quit":
			m.size = v(1.6, 0.9, 1.6)
			m.cyl(v(0, 0, 0), 1.0, 0.85, 0.8, Color("d8b83a"), 0, 0, 20).cyl(v(0, 0.8, 0), 0.68, 0.64, 0.12, BLACK, 0, 0, 20).ball(v(0, 0.95, 0), v(0.58, 0.3, 0.58), Color("e8281e"), 0, 0.5)
			m.at(v(0, 0.42, 0.93), v(-10, 0, 0)).say(v(0, 0, 0.02), v(0, 0, 0), "QUIT", 0.44, BLACK).at().light(v(0, 1.6, 0.6), Color("ff6a5a"), 1.4, 4.5)
		"sm_bingo":
			m.size = v(1.8, 2.6, 0.3)
			m.box(v(0, 1.25, 0), v(1.8, 2.5, 0.12), Color("ff2ae0"), 0, 0.2)
			for i in 20: m.box(v(-0.72 + (i % 4) * 0.48, 0.24 + (i / 4) * 0.5, 0.05), v(0.48, 0.5, 0.05), Color("ff2ae0") if (i + i / 4) % 2 == 0 else Color("101014"), 0, 0.2 if (i + i / 4) % 2 == 0 else 0.0)
			m.box(v(0, 1.6, 0.1), v(1.5, 0.95, 0.04), Color("fff8d0")).say(v(0, 1.88, 0.13), v(0, 0, 0), "BINGO HALL", 0.24, BLACK).say(v(0, 1.62, 0.13), v(0, 0, 0), "DO NOT RENDER", 0.2, Color("c82a2a")).say(v(0, 1.36, 0.13), v(0, 0, 0), "she asked nicely", 0.17, BLACK, "hand")
			for y: float in [0.6, 2.2]: m.at(v(0, y, 0.12), v(0, 0, 8 if y > 1.0 else -7)).box(v(0, 0, 0), v(2.1, 0.12, 0.02), Color("ffd83a")).at()
		"sm_racks":
			m.size = v(2.4, 2.2, 0.7)
			for i in 3:
				m.box(v(-0.8 + i * 0.8, 1.1, 0), v(0.74, 2.2, 0.7), Color("16222a"))
				for k in 7: m.box(v(-0.8 + i * 0.8, 0.3 + k * 0.27, 0.36), v(0.6, 0.14, 0.02), Color("0a1014")).box(v(-1.0 + i * 0.8 + (k * 3 % 4) * 0.12, 0.3 + k * 0.27, 0.375), v(0.06, 0.06, 0.02), ON if (i + k) % 3 else Color("ff6a4a"), 0, 1.4)
		_:
			m.size = v(1, 1, 1)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

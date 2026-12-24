class_name SpyProps
extends RefCounted
## The catalog, the brick, the screen, and everything the spy games are made of. (spy.gd, spy_games.gd)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	m.size = Vector3.ZERO
	match kind:
		"sp_catalog":
			m.at(v.call(0, 0.34, 0), v.call(0, 0, -7)).box(Vector3.ZERO, v.call(0.36, 0.025, 0.28), Color("b8322a"), 0, 0.12).box(v.call(0, -0.012, 0), v.call(0.35, 0.02, 0.27), Color("f0e6c8")).box(v.call(0.06, 0.014, 0.02), v.call(0.16, 0.004, 0.14), Color("ffe8a8"), 0, 0.25).at()
		"sp_brick": # a bit of old wall, and one brick that's not quite in
			m.size = v.call(1.7, 1.2, 0.34)
			m.box(v.call(0, 0.55, 0), v.call(1.7, 1.1, 0.26), Color("6a5a52"), 0)
			for y in 6:
				for x in 5:
					var at := v.call(-0.68 + x * 0.34 - (0.17 if y % 2 else 0.0) + 0.085, 0.09 + y * 0.18, 0) as Vector3
					if absf(at.x) > 0.74: continue
					var out := y == 3 and x == 3
					m.box(at + v.call(0, 0, 0.05 if out else 0.0), v.call(0.31, 0.15, 0.3), Color("a8503a") if out else [Color("8a4a38"), Color("94523e"), Color("7e4434")][(x * 5 + y * 3) % 3], 13, 0.12 if out else 0.0)
			m.box(v.call(0, 1.13, 0), v.call(1.8, 0.07, 0.38), Color("9a948a"), 13)
			m.at(v.call(0.36, 0.72, 0.2), v.call(12, 0, 8)).box(Vector3.ZERO, v.call(0.12, 0.09, 0.006), Color("fff6dc"), 0, 0.5).at() # somebody's left something
		"sp_screen": # on a crate, with a dish on top, and a mug
			m.size = v.call(0.8, 1.2, 0.6)
			for y in 3: for z: float in [-0.24, 0.24]: m.box(v.call(0, 0.1 + y * 0.17, z), v.call(0.72, 0.12, 0.03), Color("b08a58"), 1)
			for x: float in [-0.35, 0.35]: m.box(v.call(x, 0.27, 0), v.call(0.04, 0.52, 0.48), Color("8a6a40"), 1)
			m.box(v.call(0, 0.53, 0), v.call(0.76, 0.04, 0.54), Color("a07a4a"), 1)
			m.soft(v.call(0, 0.82, -0.04), v.call(0.62, 0.5, 0.42), 0.04, Color("3a3c42")).box(v.call(0, 0.83, 0.172), v.call(0.51, 0.37, 0.01), Color("2a6a4a"), 0, 0.9)
			for q: Array in [[-0.15, 0.93, 0.1], [0.08, 0.95, 0.13], [-0.1, 0.75, 0.12], [0.15, 0.76, 0.09]]: m.box(v.call(q[0], q[1], 0.179), v.call(q[2], 0.06, 0.004), Color("8ad8a8"), 0, 1.1)
			m.box(v.call(0, 0.85, 0.179), v.call(0.51, 0.025, 0.004), Color("5a9a78"), 0, 0.9)
			m.cyl(v.call(0.1, 1.07, -0.05), 0.02, 0.02, 0.12, Color("8a9298")).at(v.call(0.1, 1.24, 0.0), v.call(50, 20, 0)).cyl(Vector3.ZERO, 0.04, 0.2, 0.07, Color("dfe6ea"), 0, 0.1, 16).ball(v.call(0, 0.16, 0), v.call(0.025, 0.025, 0.025), Color("ff5a4a"), 0, 1.2).at()
			m.cyl(v.call(-0.2, 1.07, 0), 0.05, 0.055, 0.1, Color("d84a4a"), 0, 0.1, 10)
		"sp_street":
			var w: float = o.long
			m.box(v.call(0, -0.06, 0.1), v.call(w, 0.12, 2.6), Color("9a958c"), 13).box(v.call(0, -0.1, 3.4), v.call(w, 0.12, 4.0), Color("4a4a50"), 7).box(v.call(0, -0.02, 1.36), v.call(w, 0.12, 0.12), Color("b8b2a6"))
			var x := -w / 2
			var i := int(o.get("seed", 1)) * 5
			while x < w / 2: # shops, all the way along
				var d := 3.2 + (i * 7 % 5) * 0.5
				var c: Color = [Color("a8644a"), Color("8a9a80"), Color("c8a878"), Color("7a86a0"), Color("b88a90"), Color("9a8ab0")][i % 6]
				m.box(v.call(x + d / 2, 1.9, -1.7), v.call(d - 0.05, 3.8, 0.8), c, 2 if i % 2 else 0)
				m.box(v.call(x + d / 2, 0.22, -1.28), v.call(d - 0.05, 0.44, 0.06), c.darkened(0.35))
				m.box(v.call(x + d * 0.36, 1.25, -1.28), v.call(d * 0.52, 1.3, 0.05), Color("ffe0a0") if i % 3 else Color("5a7088"), 0, 0.55 if i % 3 else 0.05)
				m.box(v.call(x + d * 0.36, 1.25, -1.25), v.call(0.05, 1.3, 0.04), Color("f0ece0"))
				m.box(v.call(x + d * 0.8, 1.0, -1.28), v.call(0.74, 1.9, 0.06), c.darkened(0.5)).ball(v.call(x + d * 0.8 + 0.26, 1.0, -1.23), v.call(0.035, 0.035, 0.035), Color("e8c848"))
				for q in int(d / 0.4): m.at(v.call(x + 0.2 + q * 0.4, 2.2, -0.98), v.call(28, 0, 0)).box(Vector3.ZERO, v.call(0.4, 0.04, 0.72), Color("f4efe2") if q % 2 else [Color("c84a4a"), Color("3a7a6a"), Color("3a5a9a")][i % 3]).at()
				x += d
				i += 1
		"sp_sheet":
			m.box(Vector3.ZERO, v.call(0.66, 0.5, 0.012), Color("efe8d4"), 0, 0.12).box(v.call(0, 0.19, 0.008), v.call(0.5, 0.06, 0.004), Color("3a3632"))
			for q in 2: m.box(v.call(-0.11 + q * 0.22, 0.07, 0.008), v.call(0.12, 0.08, 0.004), Color("2a2622"))
			for q in 4: m.box(v.call(0, -0.05 - q * 0.05, 0.008), v.call(0.54, 0.015, 0.004), Color("a8a294"))
		"sp_grass":
			m.box(v.call(0, -0.1, 0), v.call(16, 0.2, 9), Color("6a9a50"), 6)
			m.box(v.call(0, 0.004, 0.4), v.call(16, 0.01, 0.8), Color("c8b890"), 13)
			for i in 40: m.bar(v.call(sin(i * 5.3) * 6.0, 0, cos(i * 3.1) * 3.4), v.call(sin(i * 5.3) * 6.0 + 0.04, 0.14, cos(i * 3.1) * 3.4), 0.03, Color("4a7a38"), 0, 0, 4, 0.005)
		"sp_floor":
			var w: float = o.w
			var d: float = o.d
			var c := Color(str(o.c))
			for x in int(w): for y in int(d): m.box(v.call(x - w / 2 + 0.5, -0.05, y - d / 2 + 0.5), v.call(1.01, 0.1, 1.01), c if (x + y) % 2 else c.darkened(0.1))
			for z: float in [-d / 2 - 0.1, d / 2 + 0.1]: m.box(v.call(0, 0.12, z), v.call(w + 0.4, 0.34, 0.2), c.darkened(0.5))
			for x: float in [-w / 2 - 0.1, w / 2 + 0.1]: m.box(v.call(x, 0.12, 0), v.call(0.2, 0.34, d), c.darkened(0.5))
			for i in 16: m.ball(v.call(sin(i * 4.7) * w * 0.46, 0.0, cos(i * 2.9) * d * 0.45), v.call(0.05, 0.03, 0.04), c.darkened(0.3)) # crumbs
		"sp_block":
			var c := Color(str(o.c))
			match str(o.kind):
				"diner": # the bottom of a booth, or a stool
					if int(o.n) % 2: m.cyl(v.call(0, 0, 0), 0.4, 0.34, 0.08, Color("c8ccd0"), 0, 0.1, 18).cyl(v.call(0, 0.08, 0), 0.12, 0.12, 0.7, Color("e0e4e8"), 0, 0.1, 12).cyl(v.call(0, 0.74, 0), 0.36, 0.36, 0.14, c, 15, 0, 18)
					else: m.soft(v.call(0, 0.32, 0), v.call(0.92, 0.64, 0.92), 0.08, c, 15).box(v.call(0, 0.05, 0), v.call(0.94, 0.1, 0.94), Color("3a2a28"))
				"arcade":
					m.box(v.call(0, 0.4, 0), v.call(0.92, 0.8, 0.92), c).box(v.call(0, 0.06, 0), v.call(0.95, 0.08, 0.95), Color("0e0c14"))
					m.box(v.call(0, 0.81, 0), v.call(0.7, 0.02, 0.7), [Color("ff5ab0"), Color("5ad8ff"), Color("ffd84a"), Color("7aff9a")][int(o.n) % 4], 0, 0.9)
				_:
					m.soft(v.call(0, 0.32, 0), v.call(0.94, 0.64, 0.9), 0.07, c, 6).box(v.call(-0.2, 0.33, 0), v.call(0.05, 0.66, 0.93), Color("8a5a30")).box(v.call(0.2, 0.33, 0), v.call(0.05, 0.66, 0.93), Color("8a5a30"))
		"sp_found":
			m.at(v.call(0, 0.42, 0), v.call(0, 45, 0)).ball(Vector3.ZERO, v.call(0.16, 0.22, 0.16), Color(str(o.c)), 0, 1.6).at()
			m.cyl(v.call(0, 0.02, 0), 0.38, 0.38, 0.02, Color(str(o.c)), 0, 0.7, 20)
		"sp_car":
			m.soft(v.call(0, 0.14, 0), v.call(0.34, 0.14, 0.56), 0.04, Color("d83a3a"), 0, 0.15).soft(v.call(0, 0.25, -0.05), v.call(0.26, 0.12, 0.26), 0.04, Color("bfe0ec"), 0, 0.2)
			for x: float in [-0.17, 0.17]: for z: float in [-0.17, 0.17]: m.at(v.call(x, 0.08, z), v.call(0, 0, 90)).cyl(v.call(0, -0.03, 0), 0.085, 0.085, 0.06, Color("1a1a1a"), 0, 0, 12).at()
			m.box(v.call(0, 0.36, 0.02), v.call(0.12, 0.1, 0.16), Color("26282c")).ball(v.call(0, 0.36, 0.11), v.call(0.045, 0.045, 0.03), Color("5ad8ff"), 0, 1.0)
			m.bar(v.call(-0.12, 0.2, -0.24), v.call(-0.16, 0.7, -0.34), 0.012, Color("c8ccd0")).ball(v.call(-0.16, 0.72, -0.34), v.call(0.03, 0.03, 0.03), Color("ffd84a"), 0, 1.0)
			for x: float in [-0.1, 0.1]: m.ball(v.call(x, 0.15, 0.28), v.call(0.04, 0.04, 0.02), Color("fff4c0"), 0, 1.6)
		"sp_shoe":
			var c := Color(str(o.c))
			m.soft(v.call(0, 0.09, 0.05), v.call(0.26, 0.16, 0.6), 0.07, c, 15).box(v.call(0, 0.02, 0.05), v.call(0.28, 0.05, 0.62), c.darkened(0.5)).cyl(v.call(0, 0.14, -0.1), 0.12, 0.11, 0.5, Color("e8e4dc"), 15, 0, 12)
			for i in 3: m.box(v.call(0, 0.175, 0.06 + i * 0.07), v.call(0.14, 0.012, 0.02), Color("fffaf0"))
		_: return false
	return true

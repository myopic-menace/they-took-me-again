class_name Props14
## Props for the high school, after dark.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const WOOD := Props.WOOD
const GOLD := Color("e8b83a")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	match kind:
		"schooldesk": # the chair's part of it. Nobody has ever got into one gracefully
			m.size = v(0.8, 0.8, 1.0)
			var seat := col if o.has("c") else Color("3a6a8a")
			m.box(v(0, 0.44, 0.3), v(0.44, 0.04, 0.42), seat).box(v(0, 0.72, 0.5), v(0.44, 0.34, 0.04), seat)
			for x: float in [-0.18, 0.18]: m.bar(v(x, 0, 0.12), v(x, 0.44, 0.16), 0.02, STEEL).bar(v(x, 0, 0.5), v(x, 0.88, 0.5), 0.02, STEEL)
			m.bar(v(0.24, 0.44, 0.3), v(0.24, 0.7, -0.1), 0.02, STEEL).box(v(0.02, 0.72, -0.2), v(0.66, 0.04, 0.46), Color("c89a5a"), 1)
			m.box(v(-0.06, 0.745, -0.2), v(0.22, 0.01, 0.3), WHITE).bar(v(0.14, 0.75, -0.3), v(0.16, 0.75, -0.1), 0.012, Color("e8b83a"))
		"blackboard":
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 4.0)
			m.box(v(0, 1.6, 0.03), v(w, 1.3, 0.05), Color("24463a"), 0).box(v(0, 0.93, 0.08), v(w, 0.05, 0.12), WOOD, 1)
			for y: float in [0.94, 2.27]: m.box(v(0, y, 0.05), v(w + 0.1, 0.06, 0.06), WOOD, 1)
			for x: float in [-w / 2, w / 2]: m.box(v(x, 1.6, 0.05), v(0.06, 1.36, 0.06), WOOD, 1)
			var rows := tag.split("\n")
			for i in rows.size(): m.say(v(0, 2.04 - i * 0.4 + (rows.size() - 3) * 0.16, 0.07), Vector3.ZERO, rows[i], 0.32, Color("ffffff"), "hand")
			m.box(v(-w / 2 + 0.4, 0.98, 0.1), v(0.16, 0.05, 0.06), Color("3a3a40")).box(v(0.3, 0.965, 0.1), v(0.08, 0.02, 0.02), WHITE)
		"lockerrow":
			var n: int = o.get("n", 6)
			m.size = v(n * 0.42, 1.9, 0.5)
			var c := col if o.has("c") else Color("8a3a3a")
			for i in n:
				var x := (i - (n - 1) / 2.0) * 0.42
				m.box(v(x, 0.95, 0), v(0.4, 1.86, 0.46), c.darkened(0.06 * (i % 3)), 0)
				for y: float in [1.55, 1.61, 1.67]: m.box(v(x, y, 0.232), v(0.2, 0.02, 0.01), c.darkened(0.5))
				m.cyl(v(x + 0.12, 0.96, 0.23), 0.03, 0.03, 0.01, STEEL, 0, 0, 8).box(v(x + 0.12, 1.0, 0.25), v(0.04, 0.05, 0.03), STEEL)
				if i == 1: m.box(v(x, 1.25, 0.235), v(0.16, 0.2, 0.01), Color("f0e08a"))
				if i == 4: m.box(v(x - 0.04, 1.2, 0.235), v(0.2, 0.1, 0.01), Color("7ac8e8"))
			m.box(v(0, 1.92, 0), v(n * 0.42, 0.06, 0.48), c.darkened(0.3))
			if tag != "": m.say(v((o.get("at", 2) - (n - 1) / 2.0) * 0.42, 1.8, 0.24), Vector3.ZERO, tag, 0.13, GOLD)
		"trophycase":
			m.size = v(3.0, 2.2, 0.6)
			m.box(v(0, 0.35, 0), v(3.0, 0.7, 0.56), WOOD, 1).box(v(0, 1.4, -0.24), v(3.0, 1.5, 0.06), Color("6a2a30"), 15).box(v(0, 2.16, 0), v(3.06, 0.08, 0.6), WOOD, 1).box(v(0, 1.38, 0), v(2.9, 0.03, 0.44), Color("b8d0d8"))
			for i in 9:
				var at := v(-1.2 + (i % 5) * 0.6 + (i / 5) * 0.3, 0.72 if i < 5 else 1.4, 0.0)
				var g := GOLD if i % 3 else Color("c8c8d0")
				m.box(at + v(0, 0.05, 0), v(0.2, 0.1, 0.18), Color("3a2a20")).cyl(at + v(0, 0.1, 0), 0.03, 0.03, 0.12, g, 0, 0.1, 8).cyl(at + v(0, 0.2, 0), 0.05, 0.12, 0.2, g, 0, 0.1, 10)
			for x: float in [-1.48, 0.0, 1.48]: m.box(v(x, 1.4, 0.26), v(0.05, 1.5, 0.04), WOOD, 1)
			m.light(v(0, 1.9, 0.6), Color("ffe8b0"), 0.8, 3.0)
		"spoonsuit": # The Fighting Spoon. Go, Spoon
			m.size = v(1.0, 2.4, 0.7)
			m.ball(v(0, 1.8, 0), v(0.52, 0.66, 0.2), Color("c8d0d8"), 0, 0.05).ball(v(0, 1.8, 0.1), v(0.4, 0.52, 0.14), Color("a8b0ba"))
			m.soft(v(0, 0.75, 0), v(0.3, 1.0, 0.2), 0.08, Color("c8d0d8"))
			Props13.eyes(m, v(0, 1.92, 0.22), 0.15, 0.1)
			m.box(v(-0.14, 2.08, 0.27), v(0.2, 0.05, 0.03), BLACK).box(v(0.14, 2.08, 0.27), v(0.2, 0.05, 0.03), BLACK).box(v(0, 1.62, 0.26), v(0.24, 0.05, 0.03), Color("8a2a2a"))
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.14, 1.0, 0), v(x * 0.5, 0.86, 0.12), 0.05, WHITE).ball(v(x * 0.54, 0.84, 0.16), v(0.13, 0.13, 0.13), Color("c8302a")).ball(v(x * 0.14, 0.09, 0.06), v(0.13, 0.09, 0.2), Color("c8302a"))
			m.box(v(0, 0.95, 0.12), v(0.3, 0.2, 0.02), Color("c8302a")).say(v(0, 0.95, 0.14), Vector3.ZERO, "PF", 0.16, WHITE)
		"hoop":
			m.size = v(0.6, 3.2, 0.6)
			m.bar(v(0, 0, 0), v(0, 2.9, 0), 0.07, STEEL).bar(v(0, 2.7, 0), v(0, 2.9, 0.5), 0.05, STEEL)
			m.box(v(0, 3.1, 0.55), v(1.5, 1.0, 0.05), WHITE).box(v(0, 2.95, 0.58), v(0.5, 0.36, 0.01), Color("d04a2a")).box(v(0, 2.95, 0.585), v(0.42, 0.28, 0.01), WHITE)
			for i in 12:
				var a := i * TAU / 12
				var b := (i + 1) * TAU / 12
				m.bar(v(cos(a) * 0.24, 2.78, 0.85 + sin(a) * 0.24), v(cos(b) * 0.24, 2.78, 0.85 + sin(b) * 0.24), 0.02, Color("e0602a"))
				if i % 2: m.bar(v(cos(a) * 0.24, 2.78, 0.85 + sin(a) * 0.24), v(cos(b) * 0.14, 2.36, 0.85 + sin(b) * 0.14), 0.008, WHITE)
		"climbrope":
			m.size = v(0.4, 0.2, 0.4)
			m.bar(v(0, 0.3, 0), v(0.04, 4.4, 0), 0.035, Color("c8a870"), 15).ball(v(0, 0.28, 0), v(0.09, 0.09, 0.09), Color("a88850"), 15).box(v(0, 0.06, 0), v(1.6, 0.12, 1.4), Color("3a5aa8"), 15)
			m.ball(v(0.04, 3.9, 0), v(0.03, 0.03, 0.03), Color("e02a2a"))
		"ballcart":
			m.size = v(1.4, 1.0, 0.8)
			for q: Array in [[-0.6, -0.3], [0.6, -0.3], [-0.6, 0.3], [0.6, 0.3]]: m.bar(v(q[0], 0.1, q[1]), v(q[0], 0.8, q[1]), 0.025, STEEL).ball(v(q[0], 0.06, q[1]), v(0.05, 0.05, 0.05), BLACK)
			for y: float in [0.3, 0.8]:
				for z: float in [-0.3, 0.3]: m.bar(v(-0.6, y, z), v(0.6, y, z), 0.02, STEEL)
			for i in 9: m.ball(v(-0.42 + (i % 4) * 0.28, 0.44 + (i / 4) * 0.22, -0.12 + (i % 2) * 0.26), v(0.15, 0.15, 0.15), Color("c8322a") if i % 4 else Color("e0702a"))
		"lunchcounter":
			var w: float = o.get("w", 6.0)
			m.size = v(w, 1.1, 1.1)
			m.box(v(0, 0.5, 0), v(w, 1.0, 0.9), Color("c8ccd0")).box(v(0, 1.0, 0), v(w, 0.06, 1.0), STEEL).box(v(0, 0.8, 0.62), v(w, 0.04, 0.3), STEEL)
			for i in int(w):
				var at := v(-w / 2 + 0.5 + i, 1.04, -0.1)
				m.box(at, v(0.8, 0.05, 0.6), BLACK)
				if i % 3 != 2:
					for k in 7: m.ball(at + v(-0.26 + (k % 4) * 0.17, 0.06, -0.14 + (k / 4) * 0.24), v(0.1, 0.05, 0.06), Color("d8923a").darkened(k * 0.02), 14)
				else: m.ball(at + v(0, 0.02, 0), v(0.34, 0.1, 0.24), Color("8aa04a") if i % 2 else Color("e8d8a0"), 14)
				m.bar(v(at.x - 0.4, 1.0, 0.3), v(at.x - 0.4, 1.7, 0.3), 0.015, STEEL)
			m.box(v(0, 1.7, 0.3), v(w, 0.03, 0.5), Color("b8dce8")).box(v(0, 1.62, 0.05), v(w - 0.3, 0.05, 0.1), Color("ff9a50"), 0, 1.4)
			m.light(v(0, 1.8, 0.8), Color("ffc080"), 1.3, 5.0)
		"lunchtable":
			m.size = v(3.4, 0.8, 1.9)
			m.box(v(0, 0.74, 0), v(3.4, 0.06, 0.8), Color("d8d4c0")).box(v(0, 0.74, 0), v(3.44, 0.04, 0.84), Color("5a6a7a"))
			for z: float in [-0.75, 0.75]:
				for i in 4: m.cyl(v(-1.2 + i * 0.8, 0.42, z), 0.17, 0.17, 0.05, col if o.has("c") else Color("c8602a"), 0, 0, 12).bar(v(-1.2 + i * 0.8, 0.42, z), v(-1.2 + i * 0.8, 0.2, z * 0.2), 0.025, STEEL)
			m.box(v(0, 0.2, 0), v(2.8, 0.06, 0.1), STEEL).box(v(-1.0, 0.4, 0), v(0.08, 0.7, 0.4), STEEL).box(v(1.0, 0.4, 0), v(0.08, 0.7, 0.4), STEEL)
			if o.has("tray"): m.box(v(0.5, 0.79, 0.1), v(0.5, 0.03, 0.34), Color("6aa0b8")).ball(v(0.4, 0.83, 0.1), v(0.09, 0.05, 0.06), Color("d8923a"), 14).box(v(0.62, 0.87, 0.05), v(0.09, 0.14, 0.09), WHITE)
		"milkcrate":
			m.size = v(1.0, 0.9, 0.8)
			m.box(v(0, 0.2, 0), v(0.9, 0.4, 0.7), Color("3a6ab8")).box(v(0, 0.42, 0), v(0.8, 0.02, 0.6), Color("1a3a6a"))
			for i in 8:
				var at := v(-0.3 + (i % 4) * 0.2, 0.42, -0.14 + (i / 4) * 0.28)
				m.box(at + v(0, 0.12, 0), v(0.16, 0.24, 0.16), WHITE).box(at + v(0, 0.28, 0), v(0.16, 0.08, 0.03), WHITE).box(at + v(0, 0.12, 0.082), v(0.11, 0.13, 0.005), Color("c8a888")).box(at + v(0, 0.17, 0.084), v(0.13, 0.03, 0.005), BLACK)
		"clothbanner":
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 4.0)
			m.box(v(0, 2.3, 0.04), v(w, 0.7, 0.03), col if o.has("c") else Color("8a2a30"), 15).box(v(0, 2.63, 0.05), v(w, 0.06, 0.04), GOLD).box(v(0, 1.97, 0.05), v(w, 0.06, 0.04), GOLD)
			var rows := tag.split("\n")
			for i in rows.size(): m.say(v(0, 2.3 + (rows.size() - 1) * 0.15 - i * 0.3, 0.07), Vector3.ZERO, rows[i], o.get("px", 0.4 if rows.size() == 1 else 0.3), Color("ffe8b0"))
		"labtable":
			m.size = v(2.4, 1.0, 1.0)
			m.box(v(0, 0.45, 0), v(2.3, 0.9, 0.9), Color("7a6a5a"), 1).box(v(0, 0.92, 0), v(2.4, 0.06, 1.0), Color("26282c"))
			for i in 4:
				var c: Color = [Color("5ae08a"), Color("e06ad0"), Color("5ab0e8"), Color("e8c83a")][i]
				var x := -0.9 + i * 0.5
				m.cyl(v(x, 0.95, 0.1), 0.12, 0.05, 0.22, c, 0, 0.4, 10).cyl(v(x, 1.17, 0.1), 0.04, 0.04, 0.12, Color("c8e0e8"), 0, 0, 8)
			m.bar(v(0.98, 0.95, -0.2), v(0.98, 1.15, -0.2), 0.04, STEEL).cyl(v(0.98, 1.15, -0.2), 0.03, 0.0, 0.18, Color("5ab0ff"), 0, 1.6, 6)
		"mopbucket":
			m.size = v(0.8, 1.6, 0.6)
			m.box(v(0, 0.26, 0), v(0.6, 0.4, 0.42), Color("e8c02a")).box(v(0, 0.45, 0), v(0.5, 0.02, 0.34), Color("6a7a7a"), 19).box(v(-0.2, 0.55, 0), v(0.18, 0.16, 0.36), Color("d0a820"))
			m.bar(v(0.1, 0.4, 0), v(0.36, 1.7, -0.1), 0.025, WOOD)
			for i in 7: m.bar(v(0.1, 0.5, 0), v(0.02 + (i % 3) * 0.08, 0.36, -0.12 + i * 0.04), 0.03, Color("d8d4c8"), 15)
		"caprack": # one man, five jobs
			m.size = v(0, 0, 0)
			m.box(v(0, 1.75, 0.05), v(3.0, 0.16, 0.06), WOOD, 1)
			for i in 5:
				var x := -1.2 + i * 0.6
				m.bar(v(x, 1.72, 0.06), v(x, 1.76, 0.2), 0.02, GOLD).box(v(x, 1.42, 0.09), v(0.36, 0.1, 0.01), Color("f0e8d0")).say(v(x, 1.42, 0.1), Vector3.ZERO, ["TEACHER", "COACH", "LUNCH", "SCIENCE", "PRINCIPAL"][i], 0.075, BLACK)
				var at := v(x, 1.7, 0.22)
				match i:
					0: m.box(at + v(0, 0.06, 0), v(0.3, 0.02, 0.3), BLACK).cyl(at + v(0, -0.06, 0), 0.12, 0.13, 0.12, BLACK)
					1: m.ball(at, v(0.13, 0.1, 0.14), Color("c8302a")).box(at + v(0, -0.02, 0.15), v(0.18, 0.02, 0.14), Color("c8302a"))
					2: m.ball(at, v(0.15, 0.12, 0.15), WHITE, 15)
					3: m.box(at + v(0, 0, 0.04), v(0.3, 0.12, 0.1), Color("8ad8ff"), 0, 0.2).box(at, v(0.34, 0.04, 0.12), BLACK)
					4: m.cyl(at + v(0, -0.06, 0), 0.2, 0.2, 0.02, Color("5a5a62"), 15, 0, 14).cyl(at + v(0, -0.05, 0), 0.13, 0.11, 0.15, Color("5a5a62"), 15, 0, 12)
		"gradstage":
			m.size = v(8.0, 0.5, 3.0)
			m.box(v(0, 0.25, 0), v(8.0, 0.5, 3.0), Color("a87a48"), 17).box(v(0, 0.25, 1.52), v(8.0, 0.4, 0.04), Color("8a2a30"), 15)
			for i in 20: m.bar(v(-4.0 + i * 0.42, 0.5, -1.35), v(-4.0 + i * 0.42, 3.4, -1.35), 0.2, Color("8a2a30").darkened(0.14 * (i % 2)), 15, 0, 7)
			m.box(v(0, 3.4, -1.2), v(8.3, 0.4, 0.3), Color("6a1a24"), 15).box(v(0, 3.4, -1.03), v(8.3, 0.08, 0.02), GOLD)
			m.box(v(1.4, 1.05, 0.3), v(0.9, 1.1, 0.5), WOOD, 1).box(v(1.4, 1.62, 0.3), v(1.05, 0.06, 0.62), WOOD.lightened(0.1), 1).say(v(1.4, 1.15, 0.56), Vector3.ZERO, "P.F.H.S.", 0.16, GOLD)
			m.light(v(0, 3.2, 1.4), Color("ffe0a8"), 2.4, 8.0)
		"recordwall": # it's real. It's always been real
			var w: float = o.get("w", 6.0)
			m.size = v(w, 3.0, 0.8)
			for i in int(w / 0.5):
				for j in 6:
					var at := v(-w / 2 + 0.25 + i * 0.5, 0.25 + j * 0.48, 0)
					m.box(at, v(0.48, 0.46, 0.74), Color("6a7a6a").darkened(0.05 * ((i + j) % 3))).box(at + v(0, 0.06, 0.375), v(0.2, 0.09, 0.01), Color("f0e8d0")).box(at + v(0, -0.08, 0.385), v(0.16, 0.03, 0.03), STEEL)
			m.box(v(-w / 2 + 2.25, 1.21, 0.6), v(0.46, 0.4, 0.5), Color("7a8a7a")).box(v(-w / 2 + 2.25, 1.38, 0.62), v(0.4, 0.2, 0.44), Color("f0e0b0")) # one's been left open
		"drumkit":
			m.size = v(1.6, 1.1, 1.2)
			m.at(v(0, 0.42, 0.1), v(90, 0, 0)).cyl(v(0, -0.2, 0), 0.4, 0.4, 0.4, Color("a82a3a"), 0, 0, 18).cyl(v(0, 0.2, 0), 0.38, 0.38, 0.01, WHITE, 0, 0, 18).at()
			for q: Array in [[-0.55, 0.6, 0.0, 0.2], [0.5, 0.6, -0.1, 0.22], [0.0, 0.85, -0.1, 0.17]]: m.cyl(v(q[0], q[1], q[2]), q[3], q[3], 0.18, Color("a82a3a"), 0, 0, 14).cyl(v(q[0], q[1] + 0.18, q[2]), q[3], q[3], 0.01, WHITE, 0, 0, 14)
			for x: float in [-0.8, 0.85]: m.bar(v(x, 0, -0.2), v(x, 1.15, -0.2), 0.015, STEEL).at(v(x, 1.15, -0.2), v(10, 0, 8)).cyl(v(0, 0, 0), 0.3, 0.02, 0.05, GOLD, 0, 0.1, 16).at()
		"tuba":
			m.size = v(0.8, 1.2, 0.6)
			m.cyl(v(0, 0.75, 0), 0.12, 0.38, 0.5, GOLD, 0, 0.12, 16).bar(v(0, 0.2, 0), v(0, 0.8, 0), 0.12, GOLD, 0, 0.1, 10)
			for i in 10:
				var a := i * TAU / 10
				var b := (i + 1) * TAU / 10
				m.bar(v(cos(a) * 0.28, 0.42 + sin(a) * 0.3, 0.08), v(cos(b) * 0.28, 0.42 + sin(b) * 0.3, 0.08), 0.06, GOLD, 0, 0.1)
		"drinker":
			m.size = v(0.6, 1.0, 0.5)
			m.box(v(0, 0.55, -0.05), v(0.5, 0.6, 0.4), Color("b8c0c4")).box(v(0, 0.88, 0), v(0.56, 0.08, 0.5), STEEL.lightened(0.2)).box(v(0, 0.925, 0.02), v(0.42, 0.01, 0.34), Color("5a6468"))
			m.bar(v(-0.16, 0.92, -0.08), v(-0.1, 1.02, -0.04), 0.025, STEEL)
			for i in 5: m.ball(v(-0.08 + i * 0.05, 1.03 + sin(i * 0.7) * 0.06, 0.0 + i * 0.03), v(0.022, 0.022, 0.022), Color("8ad8ff"), 0, 0.3)
		"diploma":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.6, 0.04), v(0.9, 0.7, 0.05), Color("4a2e1a"), 1).box(v(0, 1.6, 0.07), v(0.78, 0.58, 0.01), Color("f4ecd4")).say(v(0, 1.72, 0.08), Vector3.ZERO, "NORBERT PLUNKETT", 0.09, BLACK).say(v(0, 1.58, 0.08), Vector3.ZERO, "TURNED UP", 0.11, Color("8a2a30")).cyl(v(0.26, 1.42, 0.075), 0.05, 0.05, 0.005, GOLD)
		"scope":
			m.size = v(0.7, 1.2, 0.7)
			for i in 3: m.bar(v(0, 0.95, 0), v(cos(i * TAU / 3 + 0.4) * 0.45, 0, sin(i * TAU / 3 + 0.4) * 0.45), 0.03, Color("8a6a44"), 1)
			m.ball(v(0, 0.98, 0), v(0.08, 0.08, 0.08), Color("c8a040"))
			m.bar(v(-0.42, 0.72, 0.1), v(0.5, 1.62, -0.1), 0.085, Color("d8dce0"), 0, 0, 10).bar(v(0.44, 1.56, -0.09), v(0.62, 1.73, -0.13), 0.13, Color("4a6a8a"), 0, 0, 12).bar(v(0.6, 1.71, -0.125), v(0.63, 1.74, -0.13), 0.11, Color("9ad8ff"), 0, 0.6, 12)
			m.bar(v(-0.5, 0.65, 0.12), v(-0.4, 0.75, 0.1), 0.11, Color("c83a3a"), 0, 0, 10).bar(v(0.0, 1.13, 0.0), v(0.1, 1.23, -0.02), 0.1, Color("b8b0a0"), 15, 0, 10)
			m.box(v(0.3, 0.02, 0.45), v(0.3, 0.04, 0.22), Color("f0e8d0")).box(v(-0.35, 0.09, 0.42), v(0.16, 0.18, 0.16), Color("2a8a4a"))
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

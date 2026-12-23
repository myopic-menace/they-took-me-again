class_name Props13
## Props for his dreams. Most of them are the wrong size.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD
const CRUST := Color("d08a34")
const GOLD := Color("e8b83a")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func _crumbly(m: Kit.Mesher, at: Vector3, s: Vector3, n: int) -> void:
	for i in n:
		var a := i * 2.4
		var y := -0.9 + 1.8 * (i + 0.5) / n
		var r := sqrt(maxf(0.0, 1.0 - y * y))
		m.ball(at + v(cos(a) * r * s.x, y * s.y, sin(a) * r * s.z), v(0.1, 0.08, 0.1) * (0.7 + fmod(i * 0.37, 0.6)), CRUST.darkened(fmod(i * 0.13, 0.22)), 14, 0, 4, 6)


static func eyes(m: Kit.Mesher, at: Vector3, gap: float, r: float) -> void:
	for x: float in [-gap, gap]:
		m.ball(at + v(x, 0, 0), v(r, r, r * 0.6), WHITE, 0, 0.15)
		m.ball(at + v(x * 0.92, -r * 0.1, r * 0.5), v(r * 0.45, r * 0.5, r * 0.3), BLACK)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	match kind:
		"tenderking":
			m.size = v(3.0, 4.0, 2.4)
			m.box(v(0, 0.25, 0), v(3.4, 0.5, 2.6), Color("7a2a3a"), 15).box(v(0, 0.02, 1.6), v(1.4, 0.04, 1.6), Color("9a2a3a"), 15)
			m.box(v(0, 2.2, -0.95), v(2.7, 3.6, 0.3), Color("5a2030"), 15).box(v(0, 4.05, -0.95), v(2.9, 0.2, 0.36), GOLD, 0, 0.15)
			for x: float in [-1.35, 1.35]:
				m.box(v(x, 1.2, 0), v(0.34, 1.4, 1.9), GOLD.darkened(0.1)).ball(v(x, 2.0, 0.85), v(0.24, 0.24, 0.24), GOLD, 0, 0.2).ball(v(x, 4.35, -0.95), v(0.2, 0.2, 0.2), GOLD, 0, 0.4)
			m.at(v(0, 2.0, 0), v(0, 0, 5)).soft(v(0, 0, 0), v(1.7, 2.9, 1.1), 0.5, CRUST, 14)
			_crumbly(m, v(0, 0, 0), v(0.85, 1.45, 0.55), 46)
			eyes(m, v(0, 0.55, 0.52), 0.3, 0.19)
			m.box(v(0, 0.05, 0.58), v(0.5, 0.07, 0.05), Color("6a3a14")).box(v(0.3, 0.12, 0.58), v(0.07, 0.12, 0.05), Color("6a3a14"))
			m.cyl(v(0, 1.35, 0), 0.52, 0.6, 0.3, GOLD, 0, 0.3, 14)
			for i in 7: m.cyl(v(cos(i * TAU / 7) * 0.54, 1.62, sin(i * TAU / 7) * 0.54), 0.12, 0.0, 0.3, GOLD, 0, 0.3, 5)
			m.at().bar(v(1.0, 0.5, 0.7), v(1.15, 2.9, 0.8), 0.05, WOOD).box(v(1.15, 3.0, 0.8), v(0.2, 0.5, 0.2), Color("f0d060"), 0, 0.2)
			m.light(v(0, 3.6, 2.0), Color("ffd890"), 2.2, 9.0)
		"tendercourt": # a dinosaur, breaded, standing to attention
			m.size = v(0.8, 1.5, 0.8)
			m.soft(v(0, 0.6, 0), v(0.62, 0.62, 0.95), 0.2, CRUST, 14).soft(v(0, 1.12, 0.36), v(0.34, 0.7, 0.32), 0.12, CRUST, 14).soft(v(0, 1.44, 0.56), v(0.32, 0.26, 0.5), 0.1, CRUST, 14)
			m.bar(v(0, 0.6, -0.4), v(0, 0.86, -0.95), 0.14, CRUST.darkened(0.1), 14, 0, 7, 0.03)
			for x: float in [-0.2, 0.2]:
				for z: float in [-0.28, 0.28]: m.cyl(v(x, 0, z), 0.11, 0.13, 0.4, CRUST.darkened(0.12), 14, 0, 7)
			eyes(m, v(0, 1.52, 0.74), 0.1, 0.06)
			_crumbly(m, v(0, 0.6, 0), v(0.32, 0.32, 0.48), 14)
		"saucemoat": # three dishes, each a pool
			m.size = v(6.6, 0.5, 1.7)
			for i in 3:
				var c: Color = [Color("e8b83a"), Color("7a2a18"), Color("f0ece4")][i]
				m.cyl(v(-2.3 + i * 2.3, 0, 0), 0.95, 1.05, 0.36, WHITE, 0, 0, 20).cyl(v(-2.3 + i * 2.3, 0.33, 0), 0.94, 0.94, 0.05, c, 19 if i < 2 else 0, 0.12, 20)
		"bigbowl":
			m.size = v(4.4, 1.9, 4.4)
			m.cyl(v(0, 0, 0), 1.1, 1.2, 0.2, WHITE, 0, 0, 22).cyl(v(0, 0.2, 0), 1.2, 2.2, 1.5, Color("7ab0d8"), 0, 0, 26).cyl(v(0, 1.66, 0), 2.24, 2.24, 0.1, WHITE, 0, 0, 26)
			m.cyl(v(0, 1.68, 0), 2.05, 2.05, 0.1, Color("f8f4ea"), 0, 0.05, 26)
			for i in 16:
				var a := i * 2.4
				var r := 0.4 + (i % 5) * 0.34
				m.cyl(v(cos(a) * r, 1.74, sin(a) * r), 0.24, 0.24, 0.14, [Color("e8a83a"), Color("d86a7a"), Color("7ac87a")][i % 3], 14, 0, 10).cyl(v(cos(a) * r, 1.86, sin(a) * r), 0.09, 0.09, 0.03, Color("f8f4ea"), 0, 0, 8)
		"bigspoon":
			m.size = v(1.3, 0.4, 6.0)
			m.ball(v(0, 0.2, -2.1), v(0.8, 0.2, 1.15), STEEL.lightened(0.25), 0, 0, 8, 20).ball(v(0, 0.3, -2.1), v(0.62, 0.13, 0.92), STEEL.darkened(0.18), 0, 0, 8, 20)
			m.bar(v(0, 0.22, -1.2), v(0, 0.3, 3.0), 0.12, STEEL.lightened(0.25), 0, 0, 8, 0.2)
		"bigmug":
			m.size = v(2.6, 3.2, 2.6)
			m.cyl(v(0, 0, 0), 1.25, 1.3, 3.0, col if o.has("c") else Color("d8604a"), 0, 0, 26).cyl(v(0, 2.95, 0), 1.34, 1.34, 0.12, WHITE, 0, 0, 26).cyl(v(0, 3.0, 0), 1.12, 1.12, 0.08, Color("4a2a1a"), 0, 0, 24)
			for i in 9:
				var a := -PI / 2 + PI * i / 8.0
				m.ball(v(1.35 + cos(a) * 0.7, 1.5 + sin(a) * 0.85, 0), v(0.2, 0.2, 0.2), Color("d8604a"))
			m.say(v(0.35, 1.9, 1.32), v(0, 15, 0), "WORLD'S", 0.4, WHITE).say(v(0.35, 1.45, 1.32), v(0, 15, 0), "OKAYEST", 0.46, WHITE).say(v(0.35, 1.0, 1.32), v(0, 15, 0), "SON", 0.46, WHITE)
		"bigtoaster":
			m.size = v(4.4, 3.0, 2.6)
			m.soft(v(0, 1.5, 0), v(4.4, 2.7, 2.5), 0.45, Color("b8c4c8"), 0).box(v(0, 0.1, 0), v(4.0, 0.2, 2.1), BLACK)
			for z: float in [-0.5, 0.5]: m.box(v(0, 2.86, z), v(3.4, 0.06, 0.46), BLACK).box(v(0, 2.84, z), v(3.2, 0.06, 0.24), Color("ff7a2a"), 0, 1.8)
			m.box(v(2.24, 1.7, 0), v(0.1, 1.5, 0.16), BLACK).box(v(2.4, 2.2, 0), v(0.34, 0.24, 0.6), BLACK)
			m.at(v(-1.2, 0.9, 1.28), v(90, 0, 0)).cyl(v(0, 0, 0), 0.42, 0.42, 0.14, BLACK, 0, 0, 16).at().box(v(-1.2, 1.1, 1.44), v(0.07, 0.26, 0.03), WHITE)
			m.box(v(0.7, 1.3, 1.27), v(2.0, 1.0, 0.02), Color("d0dade"), 0, 0.05).light(v(0, 3.6, 0), Color("ff9a50"), 1.6, 6.0)
		"crumb":
			m.size = v(1.0, 1.0, 0.9)
			m.soft(v(0, 0.45, 0), v(0.95, 0.85, 0.8), 0.26, Color("d8a45a"), 14)
			for i in 12: m.ball(v(cos(i * 2.4) * 0.42, 0.15 + (i % 5) * 0.16, sin(i * 2.4) * 0.36), v(0.13, 0.1, 0.13), Color("c08a40").lightened((i % 3) * 0.1), 14, 0, 4, 6)
			eyes(m, v(0, 0.56, 0.4), 0.16, 0.1)
			m.box(v(0, 0.32, 0.45), v(0.2, 0.03, 0.03), Color("5a3414"))
		"biggnome":
			m.size = v(1.0, 2.4, 1.0)
			var hat := col if o.has("c") else RED
			m.cyl(v(0, 0, 0), 0.52, 0.38, 0.95, Color("4a6a94"), 0, 0, 14).cyl(v(0, 0.62, 0), 0.46, 0.44, 0.1, BLACK, 0, 0, 14).box(v(0, 0.67, 0.44), v(0.14, 0.12, 0.05), GOLD)
			m.ball(v(0, 1.14, 0.03), v(0.38, 0.34, 0.35), Color("e0ae90")).cyl(v(0, 0.42, 0.26), 0.05, 0.35, 0.62, WHITE, 0, 0, 10)
			m.cyl(v(0, 1.3, -0.04), 0.41, 0.0, 1.1, hat, 15, 0, 14).ball(v(0, 1.16, 0.39), v(0.1, 0.1, 0.1), Color("d88a78"))
			for x: float in [-0.15, 0.15]: m.ball(v(x, 1.27, 0.32), v(0.05, 0.06, 0.03), Color("fff0b0"), 0, 1.4)
			for x: float in [-0.45, 0.45]: m.ball(v(x, 0.66, 0.12), v(0.14, 0.26, 0.15), Color("4a6a94"))
		"hatjudge": # the bench, and what's on it
			m.size = v(4.4, 3.6, 1.8)
			m.box(v(0, 0.85, 0), v(4.4, 1.7, 1.6), Color("4a2e20"), 1).box(v(0, 1.74, 0), v(4.7, 0.12, 1.8), Color("6a4430"), 1).box(v(0, 0.9, 0.82), v(3.8, 1.2, 0.04), Color("5a3a28"), 9)
			m.at(v(0, 1.8, 0), v(-6, 0, 3)).cyl(v(0, 0, 0), 1.5, 1.44, 0.12, Color("2c2a32"), 15, 0, 26).cyl(v(0, 0.1, 0), 1.02, 0.84, 1.05, Color("2c2a32"), 15, 0, 22).cyl(v(0, 0.12, 0), 1.05, 1.02, 0.26, Color("8a2f36"), 15, 0, 22)
			eyes(m, v(0, 0.62, 0.92), 0.32, 0.2)
			m.at().bar(v(1.6, 1.85, 0.5), v(1.6, 2.25, 0.5), 0.05, WOOD).cyl(v(1.45, 1.8, 0.4), 0.2, 0.2, 0.1, WOOD)
			m.light(v(0, 3.6, 1.8), Color("ffe0b0"), 1.9, 8.0)
		"hatjury": # twelve good hats and true
			m.size = v(1.6, 1.6, 6.0)
			for r in 2:
				m.box(v(-0.4 + r * 0.8, 0.45 + (1 - r) * 0.25, 0), v(0.7, 0.9 + (1 - r) * 0.5, 6.0), Color("5a3a28"), 1)
				for i in 6:
					var at := v(-0.4 + r * 0.8, 0.92 + (1 - r) * 0.5, -2.5 + i)
					var k := (i + r * 6) % 5
					var c: Color = [Color("d8c8a0"), Color("ff7a2a"), Color("5a6a8a"), Color("a84a5a"), Color("8a9a5a")][k]
					if k == 1: m.box(at + v(0, 0.02, 0), v(0.42, 0.04, 0.42), c).cyl(at, 0.17, 0.03, 0.5, c, 0, 0, 10).cyl(at + v(0, 0.2, 0), 0.125, 0.1, 0.09, WHITE, 0, 0, 10)
					elif k == 2: m.cyl(at, 0.17, 0.22, 0.4, STEEL, 0, 0, 12)
					else: m.cyl(at, 0.33, 0.32, 0.04, c, 15, 0, 14).cyl(at, 0.2, 0.17, 0.26, c, 15, 0, 12)
					eyes(m, at + v(0.19, 0.17, 0.0), 0.0, 0.05)
		"bleachers":
			m.size = v(o.get("w", 8.0), 1.6, 2.4)
			var w: float = o.get("w", 8.0)
			for i in 4: m.box(v(0, 0.2 + i * 0.36, 0.9 - i * 0.6), v(w, 0.1, 0.6), Color("c89a5a"), 1).box(v(0, 0.1 + i * 0.18, 0.62 - i * 0.6), v(w, 0.2 + i * 0.36, 0.04), STEEL.darkened(0.3))
		"pantspodium":
			m.size = v(1.2, 2.2, 0.8)
			m.box(v(0, 0.55, 0.1), v(1.1, 1.1, 0.6), Color("7a4a2a"), 1).box(v(0, 1.13, 0.1), v(1.3, 0.08, 0.76), Color("9a6a3a"), 1)
			m.bar(v(0.3, 1.15, 0.3), v(0.18, 1.6, 0.36), 0.02, BLACK).ball(v(0.18, 1.63, 0.36), v(0.06, 0.06, 0.06), STEEL)
			var p := Color("8a7a58")
			m.at(v(0, 1.05, -0.35), v(0, 0, -4)).soft(v(0, 1.05, 0), v(0.72, 0.42, 0.42), 0.12, p, 15).box(v(0, 1.25, 0), v(0.74, 0.1, 0.44), Color("4a3a2a")).box(v(0, 1.25, 0.23), v(0.12, 0.12, 0.02), GOLD)
			for x: float in [-0.19, 0.19]: m.soft(v(x, 0.42, 0), v(0.32, 1.0, 0.36), 0.1, p, 15)
			m.at()
		"seats": # rows of folding chairs
			m.size = v(0, 0, 0)
			for r in int(o.get("rows", 4)):
				for i in int(o.get("n", 8)):
					var at := v((i - (o.get("n", 8) - 1) / 2.0) * 0.8, 0, r * 0.95)
					m.box(at + v(0, 0.44, 0), v(0.46, 0.04, 0.42), Color("5a6a7a")).box(at + v(0, 0.78, 0.2), v(0.46, 0.34, 0.04), Color("5a6a7a"))
					for x: float in [-0.2, 0.2]: m.bar(at + v(x, 0, -0.16), at + v(x, 0.9, 0.2), 0.02, STEEL).bar(at + v(x, 0, 0.24), at + v(x, 0.44, -0.16), 0.02, STEEL)
		"replywall": # the first post, forty feet wide
			m.size = v(7.0, 3.6, 0.3)
			m.box(v(0, 2.1, 0), v(7.0, 3.0, 0.2), Color("14201c")).box(v(0, 2.1, 0.11), v(6.8, 2.8, 0.01), Color("1c3a30"), 0, 0.5)
			m.say(v(0, 2.9, 0.13), v(0, 0, 0), "DO YOUR OWN RESEARCH", 0.46, Color("8affc8")).say(v(0, 2.2, 0.13), v(0, 0, 0), "41,207 POSTS. 41,207 BY YOU.", 0.32, Color("ffe08a")).say(v(0, 1.5, 0.13), v(0, 0, 0), "1 VIEW", 0.5, WHITE)
			for x: float in [-3.0, 3.0]: m.box(v(x, 0.35, -0.05), v(0.2, 0.7, 0.2), STEEL)
			m.light(v(0, 2.0, 2.0), Color("8affc8"), 1.5, 8.0)
		"dreamdoor": # a door, with nothing behind it but the light
			m.size = v(1.6, 2.5, 0.3)
			for x: float in [-0.66, 0.66]: m.box(v(x, 1.2, 0), v(0.16, 2.4, 0.24), WHITE)
			m.box(v(0, 2.44, 0), v(1.5, 0.16, 0.24), WHITE).box(v(0, 1.18, -0.02), v(1.16, 2.3, 0.02), Color("fff0c0"), 0, 1.7)
			m.at(v(-0.58, 0, 0.1), v(0, -65, 0)).box(v(0.56, 1.17, 0), v(1.1, 2.28, 0.07), Color("a8683a"), 1).ball(v(1.0, 1.1, 0.07), v(0.05, 0.05, 0.05), GOLD).at()
			m.light(v(0, 1.4, 1.2), Color("ffe8b0"), 2.6, 9.0)
		"adrift": # things that have come loose
			m.size = v(0, 0, 0)
			for i in 9:
				var a := i * 2.4 + float(o.get("n", 0))
				var at := v(cos(a) * (1.0 + i * 0.35), 0.2 + fmod(i * 1.7, 3.0), sin(a) * (1.0 + i * 0.3))
				m.at(at, v(i * 47, i * 83, i * 31))
				match (i + int(o.get("n", 0))) % 5:
					0: m.soft(v(0, 0.1, 0), v(0.16, 0.4, 0.14), 0.05, WHITE, 15).soft(v(0, -0.1, 0.1), v(0.16, 0.14, 0.34), 0.05, WHITE, 15)
					1: m.cyl(v(0, 0, 0), 0.24, 0.24, 0.05, WHITE, 0, 0, 14).bar(v(0, 0.05, 0), v(0, 0.05, 0.16), 0.02, BLACK).bar(v(0, 0.05, 0), v(0.1, 0.05, 0), 0.02, BLACK)
					2: m.cyl(v(0, 0, 0), 0.3, 0.29, 0.03, Color("2c2a32"), 15, 0, 14).cyl(v(0, 0, 0), 0.19, 0.16, 0.2, Color("2c2a32"), 15, 0, 12)
					3: m.cyl(v(0, 0, 0), 0.09, 0.09, 0.3, Color("5ac86a"), 0, 0.2)
					4: m.box(v(0, 0, 0), v(0.4, 0.02, 0.5), Color("f0e8d0")).box(v(0, 0.02, -0.1), v(0.26, 0.01, 0.03), BLACK).box(v(0, 0.02, 0), v(0.26, 0.01, 0.03), BLACK)
			m.at()
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

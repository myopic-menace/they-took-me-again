class_name Props18
## Everyday things, for somebody four inches tall. One metre here is about two inches.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const WOOD := Props.WOOD
const FELT := Color("2c2a34")
const BAND := Color("8a2f36")
const FLUFF := Color("8a8494")
const SOCKS := [Color("e8e4d8"), Color("c84a4a"), Color("4a7ac8"), Color("e8b83a"), Color("5aa86a"), Color("a86ac8")]


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func rand(i: float) -> float:
	return fposmod(sin(i * 12.9898) * 43758.5453, 1.0)


## Wool, wood and dust: a sock leg from the knee down, stood on its foot.
static func leg(m: Kit.Mesher, p: Vector3, c: Color) -> void:
	m.cyl(p, 0.1, 0.12, 0.5, c, 15, 0, 8).ball(p + v(0, 0.06, 0.1), v(0.11, 0.08, 0.2), c, 15)


static func wall_lights(m: Kit.Mesher, a: Vector3, b: Vector3, sag: float, n: int) -> void:
	var last := a
	for i in range(1, n + 1):
		var k := float(i) / n
		var p := a.lerp(b, k) - v(0, sin(k * PI) * sag, 0)
		m.bar(last, p, 0.025, Color("2a4a2a"))
		if i < n: m.ball(p - v(0, 0.13, 0), v(0.09, 0.14, 0.09), [Color("ff6a5a"), Color("ffd85a"), Color("6ad8ff"), Color("8aff8a")][i % 4], 0, 1.8)
		last = p


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	var w: float = o.get("w", 4.0)
	match kind:
		"t_skirt": # the edge of the world: a skirting board
			m.size = v(0, 0, 0)
			m.box(v(0, 1.7, 0.2), v(w, 3.4, 0.5), Color("d8d0bc") if not has else col, 1).box(v(0, 3.5, 0.28), v(w, 0.3, 0.7), Color("e4dcc8") if not has else col.lightened(0.1)).box(v(0, 0.16, 0.42), v(w, 0.32, 0.22), Color("b8ac94") if not has else col.darkened(0.2))
			m.box(v(0, 5.4, 0.0), v(w, 3.6, 0.3), Color("5a5650"), 13)
		"t_outlet": # it's as surprised as he is
			m.size = v(0, 0, 0)
			m.soft(v(0, 5.0, 0.24), v(2.0, 3.0, 0.2), 0.1, Color("ece6d4"))
			for y: float in [4.4, 5.75]:
				for x: float in [-0.3, 0.3]: m.box(v(x, y, 0.36), v(0.14, 0.42, 0.05), BLACK)
				m.ball(v(0, y - 0.45, 0.35), v(0.13, 0.15, 0.04), BLACK)
		"t_washer":
			m.size = v(12.0, 9.0, 1.4)
			m.soft(v(0, 5.6, 0), v(12.0, 9.0, 1.4), 0.3, Color("dcdcd8")).box(v(0, 0.55, -0.3), v(11.4, 1.1, 0.5), Color("17151a"))
			for x: float in [-5.2, 5.2]: m.cyl(v(x, 0, 0.2), 0.6, 0.5, 1.2, Color("2a282c"), 0, 0, 14).cyl(v(x, 0.35, 0.2), 0.72, 0.72, 0.2, STEEL, 0, 0, 6)
			for i in 28: # the door, as far as you can see it from here
				var a := i * TAU / 28
				var b := (i + 1) * TAU / 28
				m.bar(v(cos(a) * 2.9, 6.0 + sin(a) * 2.9, 0.75), v(cos(b) * 2.9, 6.0 + sin(b) * 2.9, 0.75), 0.24, STEEL.lightened(0.2), 0, 0, 6)
			m.at(v(0, 6.0, 0.7), v(90, 0, 0)).cyl(v(0, 0, 0), 2.7, 2.7, 0.1, Color("2a3a4a"), 0, 0.12, 28).at()
			m.box(v(4.3, 8.4, 0.72), v(2.6, 1.7, 0.06), Color("f0e8b0")).say(v(4.3, 8.85, 0.77), v(0, 0, 0), "DO NOT", 0.5, Color("8a2a2a")).say(v(4.3, 8.4, 0.77), v(0, 0, 0), "CLIMB IN", 0.5, Color("8a2a2a")).say(v(4.3, 7.92, 0.77), v(0, 0, 0), "love, Mom", 0.34, Color("3a4a8a"), "hand")
			m.at(v(-4.4, 8.3, 0.75), v(90, 0, 0)).cyl(v(0, 0, 0), 0.85, 0.75, 0.4, Color("4a4a50"), 0, 0, 20).at().box(v(-4.4, 8.3, 1.2), v(0.14, 1.3, 0.1), WHITE)
			m.say(v(-4.4, 9.5, 0.75), v(0, 0, 0), "HOT", 0.42, Color("c8322a")).say(v(-4.4, 7.05, 0.75), v(0, 0, 0), "COLD", 0.42, Color("2a6ac8"))
		"t_hose":
			m.size = v(0.9, 2, 0.9)
			var last := v(0, 6.0, -1.6)
			for i in range(1, 25):
				var k := i / 24.0
				var p := v(sin(k * 5.0) * 0.8 * k, 6.0 - k * 5.9, -1.6 + sin(k * 3.0) * 1.7 + k * 0.6)
				m.bar(last, p, 0.36 if i % 2 == 0 else 0.42, Color("9aa0a4") if i % 2 == 0 else Color("84898e"), 0, 0, 10)
				last = p
			m.cyl(v(-0.8, 0.0, 0.9), 0.9, 0.9, 0.03, Color("6a9ab8"), 19, 0, 16)
		"t_lint":
			var r: float = o.get("r", 1.4)
			m.size = v(r * 1.5, r, r * 1.5)
			for i in 11:
				var a := i * 2.4
				var d := sqrt(i / 11.0) * r * 0.8
				var q := r * (0.55 - i * 0.024)
				m.ball(v(cos(a) * d, q * 0.55, sin(a) * d), v(q, q * 0.75, q), FLUFF.lerp([Color("a894b4"), Color("7a8a9a"), Color("a89a94")][i % 3], 0.5).lightened(rand(i + r) * 0.12), 6)
			for i in 9: # a hair, or a thread
				var a := i * 1.9
				m.bar(v(cos(a) * r * 0.5, r * 0.4, sin(a) * r * 0.5), v(cos(a + 0.5) * r * 1.05, r * (0.5 + rand(i) * 0.5), sin(a + 0.5) * r * 1.05), 0.014, SOCKS[i % 6])
		"t_battery":
			m.size = v(0.8, 1.4, 0.8)
			m.cyl(v(0, 0, 0), 0.36, 0.36, 1.05, Color("1c1c20"), 0, 0, 16).cyl(v(0, 1.05, 0), 0.36, 0.36, 0.36, Color("c8883a"), 0, 0, 16).cyl(v(0, 1.41, 0), 0.12, 0.12, 0.08, STEEL, 0, 0, 10).say(v(0, 0.6, 0.37), v(0, 0, 0), "+", 0.4, WHITE)
			if o.has("lit"): m.ball(v(0, 1.66, 0), v(0.16, 0.2, 0.16), Color("ffe08a"), 0, 2.2).light(v(0, 1.9, 0.3), Color("ffd890"), 1.5, 6.0)
		"t_spool":
			m.size = v(0.8, 0.75, 0.8)
			m.cyl(v(0, 0, 0), 0.4, 0.4, 0.09, WOOD.lightened(0.25), 1, 0, 16).cyl(v(0, 0.09, 0), 0.3, 0.3, 0.52, col if has else SOCKS[2], 15, 0, 16).cyl(v(0, 0.61, 0), 0.4, 0.4, 0.09, WOOD.lightened(0.25), 1, 0, 16)
		"t_button":
			m.size = v(0.4, 0.3, 0.4)
			m.cyl(v(0, 0, 0), 0.07, 0.09, 0.2, WOOD, 1, 0, 8).cyl(v(0, 0.2, 0), 0.26, 0.26, 0.07, col if has else SOCKS[1], 0, 0, 16)
			for q: Vector3 in [v(-0.06, 0.275, -0.06), v(0.06, 0.275, -0.06), v(-0.06, 0.275, 0.06), v(0.06, 0.275, 0.06)]: m.ball(q, v(0.025, 0.01, 0.025), BLACK)
		"t_thimble": # the fountain
			m.size = v(2.0, 1.0, 2.0)
			m.cyl(v(0, 0, 0), 1.0, 1.0, 0.18, Color("b8743a"), 0, 0, 24).cyl(v(0, 0.18, 0), 0.92, 0.92, 0.02, Color("6ab0d8"), 19, 0.1, 24).cyl(v(0, 0.1, 0), 0.42, 0.34, 0.75, STEEL.lightened(0.15), 0, 0, 14)
			for i in 3: m.cyl(v(0, 0.3 + i * 0.17, 0), 0.41 - i * 0.02, 0.41 - i * 0.02, 0.04, STEEL.darkened(0.15), 0, 0, 14)
			m.ball(v(0, 0.86, 0), v(0.3, 0.08, 0.3), Color("8ad0f0"), 0, 0.25)
			for i in 6: m.bar(v(cos(i * TAU / 6) * 0.3, 0.86, sin(i * TAU / 6) * 0.3), v(cos(i * TAU / 6) * 0.6, 0.22, sin(i * TAU / 6) * 0.6), 0.035, Color("8ad0f0"), 0, 0.25, 5)
		"t_domino":
			m.size = v(0.95, 1.8, 0.35)
			m.soft(v(0, 0.92, 0), v(0.95, 1.8, 0.3), 0.06, Color("f0ece0")).box(v(0, 0.92, 0.155), v(0.8, 0.03, 0.01), BLACK)
			var n: int = o.get("n", 5)
			for half in 2:
				var k: int = (n + half * 2) % 6 + 1
				for i in k: m.ball(v((i % 2) * 0.4 - (0.2 if k > 1 else 0.0), 0.3 + half * 0.92 + (i / 2) * 0.22, 0.155), v(0.065, 0.065, 0.012), BLACK)
			if tag != "": m.say(v(0, 1.4, 0.17), v(0, 0, 0), tag, 0.2, Color("8a2a2a"))
		"t_match":
			m.size = v(1.0, 0.5, 1.8)
			m.box(v(0, 0.2, 0), v(1.0, 0.4, 1.8), Color("c8a868")).box(v(0, 0.42, 0.15), v(0.86, 0.1, 1.4), col if has else SOCKS[4], 15).soft(v(0, 0.5, -0.68), v(0.7, 0.16, 0.34), 0.07, WHITE, 15)
			for x: float in [-1.0, 1.0]: m.box(v(x * 0.505, 0.2, 0), v(0.01, 0.24, 1.7), Color("6a4a3a"), 7)
		"t_book":
			m.size = v(1.2, 1.2, 0.7)
			m.box(v(0, 0.4, 0), v(0.8, 0.8, 0.5), Color("c8a868")).at(v(0, 0.92, 0.05), v(28, 0, 0)).box(v(0, 0, 0), v(1.2, 0.08, 0.8), Color("7a3a3a")).box(v(0, 0.06, 0), v(1.08, 0.06, 0.7), Color("f4eed8"))
			for i in 6: m.box(v(-0.28, 0.095, -0.25 + i * 0.1), v(0.4, 0.004, 0.02), Color("6a6a7a")).box(v(0.28, 0.095, -0.25 + i * 0.1), v(0.4, 0.004, 0.02), Color("6a6a7a"))
			m.at()
		"t_pegs": # clothes pegs for posts, and lights
			m.size = v(w, 1.5, 0.3)
			var n := int(w / 1.6)
			for i in n + 1:
				var x := -w / 2 + i * w / n
				for k: float in [-1.0, 1.0]: m.bar(v(x + k * 0.1, 0, 0), v(x + k * 0.03, 1.55, 0), 0.075, Color("d8b078"), 1, 0, 4)
				m.box(v(x, 0.95, 0), v(0.3, 0.1, 0.14), STEEL)
				if i < n: wall_lights(m, v(x, 1.5, 0), v(x + w / n, 1.5, 0), 0.25, 4)
				if i < n and not o.has("open"): m.bar(v(x, 0.6, 0), v(x + w / n, 0.6, 0), 0.05, SOCKS[i % 6], 15).bar(v(x, 1.05, 0), v(x + w / n, 1.05, 0), 0.05, SOCKS[(i + 2) % 6], 15)
		"t_lights":
			m.size = v(0, 0, 0)
			for x: float in [-w / 2, w / 2]: m.bar(v(x, 0, 0), v(x, 3.4, 0), 0.08, Color("e8c84a"), 0, 0, 6).cyl(v(x, 3.4, 0), 0.09, 0.09, 0.2, Color("e88a9a"), 0, 0, 8)
			wall_lights(m, v(-w / 2, 3.3, 0), v(w / 2, 3.3, 0), 0.8, int(w / 0.7))
		"t_hathall": # the town hall. It's a 7 and 3/8.
			m.size = v(3.4, 3.0, 3.0)
			var up := 0.5 if o.has("legs") else 0.0
			if o.has("legs"):
				for i in 22:
					var a := i * TAU / 22
					leg(m, v(cos(a) * (1.9 + (i % 2) * 0.45), 0, sin(a) * (1.6 + (i % 2) * 0.4)), SOCKS[i % 6])
			for i in 3: m.ball(v(0, 0.24 + up, 0), v(2.75 - i * 0.05, 0.14 + i * 0.02, 2.35 - i * 0.05), FELT, 15, 0, 6, 26)
			m.cyl(v(0, 0.25 + up, 0), 1.7, 1.45, 2.0, FELT, 15, 0, 22).cyl(v(0, 0.34 + up, 0), 1.74, 1.7, 0.5, BAND, 15, 0, 22)
			m.ball(v(-0.62, 2.25 + up, 0), v(0.85, 0.34, 1.35), FELT.lightened(0.05), 15).ball(v(0.62, 2.25 + up, 0), v(0.85, 0.34, 1.35), FELT.lightened(0.05), 15)
			if not o.has("legs"):
				m.box(v(0, 0.95, 1.6), v(0.86, 1.5, 0.22), WOOD, 1).ball(v(0.28, 0.9, 1.74), v(0.06, 0.06, 0.05), Color("e8b83a"), 0, 0.3)
				for x: float in [-0.95, 0.95]: m.box(v(x, 1.4, 1.3), v(0.46, 0.5, 0.2), Color("ffe0a0"), 0, 1.4).box(v(x, 1.4, 1.42), v(0.05, 0.5, 0.03), WOOD).box(v(x, 1.4, 1.42), v(0.46, 0.05, 0.03), WOOD)
				m.box(v(0, 2.02, 1.52), v(1.7, 0.42, 0.08), Color("f0e4c0")).say(v(0, 2.02, 1.57), v(0, 0, 0), "TOWN HALL", 0.34, Color("6a2a2a"))
				m.light(v(0, 1.2, 2.6), Color("ffc880"), 1.6, 6.0)
		"t_shoe": # flats, two bedroom, some odor
			m.size = v(6.0, 3.2, 2.5)
			var c := col if has else Color("a8583a")
			m.soft(v(-1.6, 1.5, 0), v(2.8, 2.9, 2.2), 0.5, c, 15).soft(v(0.9, 0.95, 0), v(4.0, 1.7, 2.3), 0.6, c, 15).ball(v(2.2, 0.8, 0), v(1.0, 0.8, 1.15), Color("e8e4d8"), 15).box(v(0.1, 0.16, 0), v(6.0, 0.34, 2.4), Color("e8e4d8"))
			for i in 4:
				var p := v(-0.35 + i * 0.6, 2.35 - i * 0.24, 0)
				m.bar(p + v(0, 0, -0.55), p + v(0.12, 0, 0.62), 0.07, WHITE, 15).ball(p + v(0, -0.2, 1.05), v(0.17, 0.17, 0.08), Color("ffe0a0"), 0, 1.5)
			m.box(v(-1.7, 0.95, 1.13), v(0.8, 1.3, 0.1), Color("4a6a8a"), 1).ball(v(-1.42, 0.9, 1.2), v(0.05, 0.05, 0.04), Color("e8b83a")).box(v(-1.7, 2.1, 1.13), v(0.6, 0.5, 0.06), Color("ffe0a0"), 0, 1.4)
			m.bar(v(-2.4, 2.9, -0.5), v(-2.4, 3.8, -0.5), 0.14, STEEL, 0, 0, 8)
			m.light(v(-0.5, 1.3, 2.2), Color("ffc880"), 1.3, 5.0)
		"t_can":
			m.size = v(1.3, 2.3, 1.3)
			m.cyl(v(0, 0.08, 0), 0.62, 0.62, 2.0, Color("3ac84a"), 0, 0, 22).cyl(v(0, 0, 0), 0.5, 0.62, 0.1, STEEL, 0, 0, 22).cyl(v(0, 2.08, 0), 0.62, 0.52, 0.12, STEEL, 0, 0, 22).ball(v(0.1, 2.23, 0.1), v(0.16, 0.03, 0.22), STEEL.lightened(0.2))
			m.say(v(0, 1.4, 0.64), v(0, 0, 0), "FIZZ", 0.5, WHITE, "bold").box(v(0, 0.8, 0.6), v(0.7, 0.12, 0.06), Color("f0e040"))
		"t_canside":
			m.size = v(2.3, 1.2, 1.3)
			m.at(v(-1.05, 0.62, 0), v(0, 0, -90)).cyl(v(0, 0, 0), 0.62, 0.62, 2.0, Color("3ac84a"), 0, 0, 22).cyl(v(0, 2.0, 0), 0.62, 0.52, 0.12, STEEL, 0, 0, 22).cyl(v(0, -0.1, 0), 0.5, 0.62, 0.1, STEEL, 0, 0, 22).at().cyl(v(1.7, 0, 0.3), 0.8, 0.8, 0.03, Color("c8e84a"), 19, 0.15, 18)
		"t_pizza":
			m.size = v(6.6, 1.0, 6.6)
			var n: int = o.get("n", 5)
			m.size.y = n * 0.8
			for i in n:
				m.at(v(rand(i) * 0.5 - 0.25, 0.38 + i * 0.8, rand(i + 7) * 0.4 - 0.2), v(0, rand(i * 3) * 14 - 7, 0)).box(v(0, 0, 0), v(6.2, 0.7, 6.2), Color("d8c4a0").darkened(rand(i) * 0.12), 1).box(v(0, 0.0, 3.11), v(2.6, 0.4, 0.02), Color("c8322a")).say(v(0, 0, 3.14), v(0, 0, 0), "PIZZA", 0.5, WHITE).at()
		"t_tender":
			m.size = v(2.0, 0.7, 0.9)
			m.bar(v(-0.8, 0.36, 0), v(0.75, 0.32, 0.1), 0.36, Color("d8983a"), 12, 0, 9, 0.28)
			for i in 12: m.ball(v(-0.8 + i * 0.14, 0.42 + rand(i) * 0.25, (rand(i + 3) - 0.5) * 0.6), v(0.13, 0.1, 0.13), Color("c8842e").lightened(rand(i) * 0.2), 12)
		"t_puff":
			m.size = v(0.6, 0.5, 0.6)
			m.ball(v(0, 0.26, 0), v(0.3, 0.27, 0.28), Color("e8b84a"), 12)
		"t_die":
			m.size = v(1.0, 0.9, 1.0)
			m.at(v(0, 0.45, 0), v(20, 30, 0)).ball(v(0, 0, 0), v(0.55, 0.55, 0.55), col if has else Color("7a3ac8"), 0, 0.05, 4, 5).at().say(v(0.02, 0.5, 0.54), v(-8, 5, 0), tag if tag != "" else "1", 0.34, WHITE)
		"t_pencil":
			m.size = v(3.4, 0.3, 0.4)
			m.bar(v(-1.6, 0.16, 0), v(1.2, 0.16, 0), 0.15, Color("e8b83a"), 0, 0, 6).bar(v(1.2, 0.16, 0), v(1.65, 0.16, 0), 0.15, Color("e8d0a8"), 0, 0, 6, 0.03).bar(v(-1.8, 0.16, 0), v(-1.6, 0.16, 0), 0.15, Color("e88a9a"), 0, 0, 8)
		"t_figure": # Captain Quasar, limited edition
			m.size = v(1.0, 2.0, 0.7)
			var s := Color("e8e8f0")
			var r := Color("c8322a")
			m.cyl(v(0, 0, 0), 0.55, 0.55, 0.1, BLACK, 0, 0, 18)
			for x: float in [-1.0, 1.0]: m.box(v(x * 0.16, 0.5, 0), v(0.2, 0.8, 0.22), s).box(v(x * 0.16, 0.2, 0.05), v(0.24, 0.24, 0.34), r)
			m.box(v(0, 1.2, 0), v(0.62, 0.65, 0.32), s).box(v(0, 1.25, 0.17), v(0.3, 0.2, 0.03), Color("ffd84a"), 0, 0.6).box(v(0, 0.9, 0), v(0.64, 0.1, 0.34), r)
			m.box(v(-0.42, 1.22, 0), v(0.18, 0.6, 0.2), s).box(v(-0.42, 0.88, 0.02), v(0.2, 0.14, 0.24), r).at(v(0.42, 1.45, 0.0), v(-140, 0, 8)).box(v(0, -0.28, 0), v(0.18, 0.6, 0.2), s).at()
			m.ball(v(0, 1.78, 0), v(0.24, 0.26, 0.24), Color("e0ac8c")).ball(v(0, 1.82, 0), v(0.31, 0.32, 0.31), Color("9ad8f0"), 0, 0.12).box(v(0, 1.6, 0), v(0.5, 0.08, 0.4), r)
			for x: float in [-1.0, 1.0]: m.box(v(x * 0.09, 1.82, 0.31), v(0.05, 0.05, 0.02), BLACK)
			m.box(v(0, 1.7, 0.31), v(0.16, 0.03, 0.02), WHITE)
		"t_cat": # Commander Biscuits, from below
			m.size = v(9.0, 4.0, 5.0)
			var c := Color("c87a3a")
			m.ball(v(0.6, 1.7, 0), v(3.7, 1.9, 2.3), c, 15, 0, 9, 20)
			for i in 7: m.ball(v(-1.4 + i * 0.75, 2.05 + sin(i * 0.5) * 0.3, 0), v(0.17, 1.52 - absf(i - 2.5) * 0.12, 2.12 - absf(i - 2.5) * 0.16), c.darkened(0.3), 15, 0, 8, 16)
			m.ball(v(3.0, 1.3, 1.1), v(1.4, 1.2, 1.3), c, 15)
			var h := v(-3.3, 1.55, 0.7)
			m.ball(h, v(1.4, 1.25, 1.3), c, 15, 0, 9, 18)
			for z: float in [-1.0, 1.0]:
				m.bar(h + v(-0.1, 0.8, z * 0.75), h + v(-0.1, 1.85, z * 0.95), 0.5, c.darkened(0.1), 15, 0, 4, 0.03).bar(h + v(-0.32, 0.85, z * 0.75), h + v(-0.26, 1.55, z * 0.9), 0.28, Color("e8a898"), 15, 0, 4, 0.03)
				m.ball(h + v(-1.12, -0.35, z * 0.38), v(0.5, 0.42, 0.48), c.lightened(0.42), 15)
				for k in 5: m.bar(h + v(-1.24 - absf(k - 2) * -0.03, 0.18 - absf(k - 2) * -0.05, z * (0.36 + k * 0.13)), h + v(-1.24, 0.18 - absf(k - 1) * -0.05, z * (0.49 + k * 0.13)), 0.045, Color("3a2010"))
				for k in 3: m.bar(h + v(-1.4, -0.3 - k * 0.08, z * 0.5), h + v(-1.9, -0.1 - k * 0.25, z * 1.9), 0.022, Color("f4ecdc"))
				m.ball(v(-3.6, 0.35, 0.7 + z * 1.25), v(1.2, 0.38, 0.45), c.lightened(0.3), 15)
			m.ball(h + v(-1.5, -0.12, 0), v(0.16, 0.13, 0.2), Color("d86a6a"))
			for i in 18: m.ball(v(4.0 - i * 0.36, 0.42 + sin(i * 0.4) * 0.05, 2.2 + sin(i * 0.17) * 0.9), v(0.42, 0.4, 0.4), c.darkened(0.3 if i % 4 < 2 else 0.05), 15, 0, 5, 9)
			m.cyl(v(0, 0, 0), 5.2, 5.2, 0.1, Color("5a6a8a"), 4, 0, 26)
		"t_wall": # comics, on their edges
			m.size = v(w, 3.0, 0.9)
			for i in int(w / 0.34): m.at(v(-w / 2 + 0.17 + i * 0.34, 1.5 + rand(i) * 0.2, 0), v(0, 0, rand(i + 4) * 5 - 2.5)).box(v(0, 0, 0), v(0.28, 3.0, 0.85 + rand(i) * 0.15), [Color("c84a4a"), Color("4a7ac8"), Color("e8b83a"), Color("f0ece0"), Color("5aa86a"), Color("3a3a4a")][int(rand(i + 11) * 6)]).box(v(0, 0.9, 0.5), v(0.2, 0.5, 0.02), WHITE).at()
		"t_castor":
			m.size = v(1.4, 3, 1.4)
			m.at(v(0, 0.75, 0), v(0, 0, 90)).cyl(v(0, -0.42, 0), 0.75, 0.75, 0.3, BLACK, 0, 0, 18).cyl(v(0, 0.12, 0), 0.75, 0.75, 0.3, BLACK, 0, 0, 18).at().bar(v(0, 1.2, 0), v(0, 5.5, 0), 0.3, STEEL, 0, 0, 12).soft(v(0, 1.5, 0), v(1.0, 0.5, 0.9), 0.15, BLACK)
		"t_leg":
			m.size = v(1.8, 8, 1.8)
			m.box(v(0, 4.0, 0), v(1.7, 8.0, 1.7), Color("6a4a30"), 1).box(v(0, 0.2, 0), v(2.0, 0.4, 2.0), Color("4a3422"), 1)
		"t_blanket": # it hangs down all along one side
			m.size = v(0, 0, 0)
			for i in int(w / 0.8):
				var x := -w / 2 + 0.4 + i * 0.8
				m.ball(v(x, 5.2, sin(i * 1.4) * 0.12), v(0.52, 3.9, 0.22), Color("7a3a42") if i % 3 else Color("3a4a6a"), 16)
		"t_bunny": # dust, with opinions
			m.size = v(0.6, 0.6, 0.6)
			for i in 6: m.ball(v(cos(i * 1.1) * 0.13, 0.26 + (i % 2) * 0.07, sin(i * 1.1) * 0.13), v(0.22, 0.2, 0.22), FLUFF.lightened(rand(i) * 0.15), 6)
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.1, 0.66, -0.02), v(0.06, 0.2, 0.05), FLUFF.lightened(0.1), 6).ball(v(x * 0.1, 0.37, 0.3), v(0.055, 0.065, 0.03), WHITE, 0, 0.2).ball(v(x * 0.1, 0.37, 0.33), v(0.026, 0.034, 0.014), BLACK)
		"t_night": # a night light, in the shape of a moon
			m.size = v(1.4, 2.2, 0.6)
			for i in 9:
				var a := -1.2 + i * 0.3
				m.ball(v(-cos(a) * 0.62 + 0.25, 1.25 + sin(a) * 0.78, 0), v(0.3 - absf(i - 4) * 0.045, 0.24, 0.16), Color("ffe8a0"), 0, 1.8)
			m.cyl(v(-0.2, 0, 0), 0.36, 0.26, 0.4, Color("8ab0d8"), 0, 0, 14).light(v(0.5, 1.6, 1.0), Color("ffe0a0"), 2.6, 11.0)
		"t_maurice":
			m.size = v(3.4, 4.0, 2.6)
			var c := Color("7a5ab0")
			m.ball(v(0, 1.75, 0), v(1.75, 1.85, 1.35), c, 6, 0, 10, 20)
			for i in 46:
				var a := i * 2.399
				var h := 0.3 + (i / 46.0) * 2.9
				var r := sqrt(maxf(0.05, 1.0 - pow((h - 1.75) / 1.85, 2.0)))
				m.bar(v(cos(a) * 1.65 * r, h, sin(a) * 1.25 * r), v(cos(a) * 2.0 * r, h - 0.35, sin(a) * 1.55 * r), 0.2, c.lightened(rand(i) * 0.16 - 0.04), 6, 0, 5, 0.03)
			for x: float in [-1.0, 1.0]:
				m.ball(v(x * 0.5, 2.55, 1.05), v(0.4, 0.44, 0.24), Color("f4f0e0"), 0, 0.25).ball(v(x * 0.46, 2.52, 1.27), v(0.17, 0.2, 0.06), BLACK).ball(v(x * 0.4, 2.62, 1.32), v(0.05, 0.05, 0.03), WHITE, 0, 1.0)
				m.bar(v(x * 0.75, 3.3, 0), v(x * 1.05, 3.95, 0.05), 0.2, Color("e8d8b0"), 0, 0, 8, 0.03)
				m.ball(v(x * 1.55, 1.3, 0.85), v(0.42, 0.75, 0.42), c.darkened(0.06), 6).ball(v(x * 0.85, 0.2, 1.05), v(0.55, 0.26, 0.6), c.darkened(0.12), 6)
			m.box(v(0, 1.88, 1.36), v(0.9, 0.05, 0.05), Color("3a2050")).box(v(-0.3, 1.8, 1.38), v(0.12, 0.16, 0.04), WHITE).box(v(0.3, 1.8, 1.38), v(0.12, 0.16, 0.04), WHITE)
			m.ball(v(0, 1.0, 1.55), v(0.34, 0.38, 0.28), Color("b8844a"), 15).ball(v(0, 1.5, 1.6), v(0.27, 0.25, 0.23), Color("b8844a"), 15) # his bear. Norb's bear.
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.2, 1.7, 1.6), v(0.1, 0.1, 0.06), Color("a87440"), 15).ball(v(x * 0.09, 1.53, 1.82), v(0.03, 0.035, 0.02), BLACK)
		"t_spider": # Deborah. Hats, veils, repairs.
			m.size = v(2.0, 2.0, 1.4)
			var c := Color("4a3a5a")
			m.ball(v(0, 1.2, -0.45), v(0.72, 0.66, 0.75), c, 15).ball(v(0, 1.3, 0.35), v(0.42, 0.4, 0.38), c.lightened(0.08), 15)
			for x: float in [-1.0, 1.0]:
				for i in 4:
					var z := 0.4 - i * 0.3
					var k := v(x * (1.0 + i * 0.12), 2.0 - i * 0.12, z * 2.0)
					m.bar(v(x * 0.3, 1.2, z * 0.6), k, 0.07, c.darkened(0.15), 15, 0, 6).bar(k, v(x * (1.45 + i * 0.1), 0.0, z * 2.6) if i > 0 else v(x * 0.7, 1.15, 1.2), 0.055, c.darkened(0.25), 15, 0, 6, 0.025)
				for q: Array in [[0.13, 1.42, 0.085], [0.27, 1.5, 0.06], [0.1, 1.58, 0.05], [0.22, 1.62, 0.04]]: m.ball(v(x * q[0], q[1], 0.66 - (q[1] - 1.4) * 0.5), v(q[2], q[2], q[2] * 0.6), WHITE, 0, 0.3).ball(v(x * q[0], q[1], 0.66 - (q[1] - 1.4) * 0.5 + q[2] * 0.5), v(q[2] * 0.45, q[2] * 0.45, 0.02), BLACK)
				for i in 8: m.bar(v(x * 0.13 + cos(i * TAU / 8) * 0.12, 1.42 + sin(i * TAU / 8) * 0.11, 0.73), v(x * 0.13 + cos((i + 1) * TAU / 8) * 0.12, 1.42 + sin((i + 1) * TAU / 8) * 0.11, 0.73), 0.014, Color("c83a6a"), 0, 0, 4)
				m.box(v(x * 0.2, 1.08, 0.66), v(0.09, 0.6, 0.03), Color("e8d03a"))
			m.ball(v(0, 1.21, 0.71), v(0.1, 0.03, 0.03), Color("c8324a"))
			m.cyl(v(0.12, 1.66, 0.3), 0.36, 0.36, 0.03, Color("a83a6a"), 15, 0, 14).cyl(v(0.12, 1.68, 0.3), 0.22, 0.18, 0.24, Color("a83a6a"), 15, 0, 12).bar(v(0.3, 1.75, 0.3), v(0.5, 2.25, 0.15), 0.05, Color("f0d86a"), 15, 0, 5, 0.01)
		"t_web":
			m.size = v(0, 0, 0)
			var c := Color("e8e4f4")
			var pts := []
			for i in 11: pts.append(v(cos(i * TAU / 11), 1.0 + sin(i * TAU / 11), 0))
			for i in 11:
				m.bar(v(0, 3.0, 0), v(pts[i].x * 3.0, 3.0 + (pts[i].y - 1.0) * 2.9, 0), 0.02, c, 0, 0.35, 4)
				for k in 6:
					var r := 0.45 + k * 0.46
					var n: Vector3 = pts[(i + 1) % 11]
					m.bar(v(pts[i].x * r, 3.0 + (pts[i].y - 1.0) * r, 0), v(n.x * r, 3.0 + (n.y - 1.0) * r, 0), 0.016, c, 0, 0.35, 4)
			m.box(v(0, 3.0, 0.05), v(3.0, 0.75, 0.05), Color("f0e4f4")).say(v(0, 3.12, 0.09), v(0, 0, 0), "DEBORAH", 0.44, Color("7a2a5a")).say(v(0, 2.77, 0.09), v(0, 0, 0), "HATS. VEILS. NO FLIES.", 0.18, Color("7a2a5a"))
		"t_hatrack":
			m.size = v(2.6, 2.2, 0.8)
			m.box(v(0, 0.5, 0), v(2.6, 0.12, 0.7), WOOD, 1).box(v(0, 1.35, -0.1), v(2.6, 0.1, 0.5), WOOD, 1)
			for x: float in [-1.25, 1.25]: m.box(v(x, 0.9, -0.1), v(0.1, 1.8, 0.4), WOOD.darkened(0.1), 1)
			for i in 8:
				var p := v(-0.95 + (i % 4) * 0.63, 0.57 if i < 4 else 1.41, 0)
				var c: Color = [Color("c84a4a"), Color("2c2a34"), Color("e8b83a"), Color("5aa86a"), Color("a86ac8"), Color("4a7ac8"), Color("e8a0b8"), Color("8a6a4a")][i]
				m.cyl(p, 0.27, 0.27, 0.03, c, 15, 0, 14).cyl(p + v(0, 0.03, 0), 0.17, 0.13, 0.24 + (i % 3) * 0.08, c, 15, 0, 12).cyl(p + v(0, 0.05, 0), 0.175, 0.17, 0.06, c.lightened(0.4), 0, 0, 12)
		"t_order":
			m.size = v(1.6, 1.2, 0.8)
			m.soft(v(0, 0.45, 0), v(1.6, 0.9, 0.8), 0.05, Color("d85a8a")).box(v(0, 0.92, 0.0), v(1.7, 0.08, 0.9), Color("f0d0e0")).at(v(-0.25, 1.0, 0.05), v(0, 14, 0)).box(v(0, 0, 0), v(0.6, 0.06, 0.46), Color("f8f4e4")).at().ball(v(0.5, 1.06, 0), v(0.18, 0.14, 0.18), Color("c83a4a"), 15)
			for i in 5: m.bar(v(0.5, 1.1, 0), v(0.5 + cos(i * 1.3) * 0.16, 1.34, sin(i * 1.3) * 0.16), 0.01, STEEL).ball(v(0.5 + cos(i * 1.3) * 0.16, 1.35, sin(i * 1.3) * 0.16), v(0.03, 0.03, 0.03), SOCKS[i])
			m.say(v(0, 0.5, 0.42), v(0, 0, 0), "BACK IN 8", 0.24, WHITE)
		"t_slipper":
			m.size = v(2.6, 1.6, 5.4)
			m.soft(v(0, 0.2, 0), v(2.4, 0.4, 5.4), 0.15, Color("d8b8c8"), 15).ball(v(0, 0.75, 1.1), v(1.25, 1.05, 1.6), Color("e88aa8"), 6).ball(v(0, 1.75, 1.7), v(0.5, 0.45, 0.5), WHITE, 6)
		"t_cable":
			m.size = v(0, 0, 0)
			var last := v(-w / 2, 0.13, 0)
			for i in range(1, 25):
				var p := v(-w / 2 + w * i / 24.0, 0.13, sin(i * 0.7) * 0.9)
				m.bar(last, p, 0.13, BLACK, 0, 0, 7)
				last = p
		"t_seam":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.012, 0), v(w, 0.024, 0.1), Color("241810"))
		"t_card":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.03, 0), v(1.9, 0.05, 1.2), Color("e8dcc0")).say(v(0, 0.06, -0.2), v(-90, 0, 0), tag, 0.24, Color("3a4a6a"), "hand").box(v(0.68, 0.06, -0.36), v(0.32, 0.01, 0.3), Color("8a8a94"))
		_:
			m.size = v(1, 1, 1)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

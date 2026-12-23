class_name Props9
## Props for Lake Disappointment: a lake, a camp, men in hats, and the raccoons.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD
const LOG := Color("5a4230")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func raccoon(m: Kit.Mesher, at: Vector3, s := 1.0, hat := false) -> void:
	var fur := Color("7a7670")
	m.ball(at + v(0, 0.2, 0) * s, v(0.17, 0.2, 0.2) * s, fur, 15)
	m.ball(at + v(0, 0.44, 0.08) * s, v(0.15, 0.13, 0.14) * s, fur, 15)
	m.box(at + v(0, 0.45, 0.19) * s, v(0.22, 0.07, 0.06) * s, Color("201e20")) # the mask
	m.ball(at + v(0, 0.4, 0.22) * s, v(0.05, 0.04, 0.06) * s, Color("d8d4cc")).ball(at + v(0, 0.41, 0.28) * s, v(0.02, 0.02, 0.02) * s, BLACK)
	for x: float in [-1.0, 1.0]:
		m.ball(at + v(x * 0.055, 0.46, 0.225) * s, v(0.018, 0.018, 0.012) * s, Color("fff4c0"), 0, 1.2)
		m.ball(at + v(x * 0.1, 0.56, 0.06) * s, v(0.045, 0.05, 0.03) * s, Color("4a4642"))
		m.bar(at + v(x * 0.13, 0.26, 0.1) * s, at + v(x * 0.05, 0.2, 0.26) * s, 0.03 * s, Color("3a3634"))
	for i in 5:
		m.ball(at + v(0.16 + i * 0.05, 0.14 + i * 0.05, -0.18 - i * 0.05) * s, v(0.075, 0.075, 0.075) * s, Color("2a2826") if i % 2 else fur, 15)
	if hat:
		Props6.fedora(m, at + v(0, 0.56, 0.06) * s, Color("26242c"), 0.62 * s)


static func flame(m: Kit.Mesher, at: Vector3, s := 1.0) -> void:
	for i in 5:
		var a := i * 1.3
		m.cyl(at + v(cos(a) * 0.11, 0, sin(a) * 0.11) * s, 0.12 * s, 0.0, (0.5 + 0.14 * (i % 3)) * s, Color("ff8a2a") if i % 2 else Color("ffb83a"), 0, 2.6, 7)
	m.cyl(at, 0.12 * s, 0.0, 0.5 * s, Color("fff0a0"), 0, 3.4, 7)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var has: bool = o.has("c")
	var n: int = o.get("n", 0)
	match kind:
		"dockposts":
			m.size = v(0, 0, 0)
			for z in 6:
				for x: float in [-1.05, 1.05]:
					m.cyl(v(x, -0.3, -5.2 + z * 2.0), 0.1, 0.1, 0.85, LOG, 1).cyl(v(x, 0.55, -5.2 + z * 2.0), 0.12, 0.12, 0.05, Color("d8d4c4"))
			m.bar(v(-1.05, 0.45, -5.2), v(-1.05, 0.45, 4.8), 0.03, Color("b8a47a"))
		"rowboat":
			m.size = v(1.3, 0.6, 2.8)
			var c := Color("4a7a6a")
			m.box(v(0, 0.06, 0), v(0.9, 0.06, 2.0), Color("6a5236"), 17)
			for x: float in [-1.0, 1.0]:
				m.at(v(x * 0.55, 0.24, 0.05), v(0, 0, -x * 22)).box(v(0, 0, 0), v(0.06, 0.46, 2.1), c, 17).box(v(0, 0.24, 0), v(0.1, 0.05, 2.16), WHITE).at()
				m.at(v(x * 0.3, 0.27, -1.32), v(0, x * 44, -x * 16)).box(v(0, 0, 0), v(0.06, 0.48, 0.95), c, 17).box(v(0, 0.25, 0), v(0.1, 0.05, 0.98), WHITE).at()
				m.bar(v(x * 0.2, 0.52, 0.3), v(x * 1.35, 0.2, -0.3), 0.025, WOOD).box(v(x * 1.42, 0.18, -0.34), v(0.3, 0.03, 0.14), WOOD)
			m.box(v(0, 0.22, 1.1), v(1.2, 0.42, 0.06), c, 17)
			for z: float in [-0.5, 0.5]: m.box(v(0, 0.3, z), v(1.14, 0.05, 0.28), WOOD, 17)
		"swanboat":
			m.size = v(1.4, 1.8, 2.2)
			var c := col if has else WHITE
			m.soft(v(0, 0.28, 0), v(1.3, 0.6, 2.2), 0.28, c)
			m.box(v(0, 0.56, -0.25), v(0.9, 0.08, 1.0), Color("5a3a4a"))
			m.bar(v(0, 0.5, 0.85), v(0, 1.2, 1.1), 0.13, c).bar(v(0, 1.2, 1.1), v(0, 1.55, 0.9), 0.12, c)
			m.ball(v(0, 1.62, 0.96), v(0.17, 0.16, 0.22), c).cyl(v(0, 1.6, 1.12), 0.06, 0.0, 0.02, BLACK)
			m.at(v(0, 1.6, 1.14), v(100, 0, 0)).cyl(v(0, 0, 0), 0.07, 0.02, 0.24, Color("e88a2a")).at()
			for x: float in [-0.12, 0.12]: m.ball(v(x, 1.68, 1.08), v(0.03, 0.03, 0.03), BLACK)
		"dessie": # three humps and a neck, a long way off
			m.size = v(0, 0, 0)
			var c := Color("3e5a4c")
			for i in 3: m.ball(v(0, 0.0, -1.0 - i * 1.5), v(0.4, 0.62 - i * 0.12, 0.62), c, 9)
			m.bar(v(0, -0.2, 0.2), v(0, 1.5, 0.7), 0.24, c, 9).bar(v(0, 1.5, 0.7), v(0, 2.0, 0.95), 0.2, c, 9)
			m.ball(v(0, 2.1, 1.15), v(0.26, 0.22, 0.4), c, 9)
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.17, 2.22, 1.2), v(0.06, 0.06, 0.06), Color("f0e8a0"), 0, 0.8)
		"lilypads":
			m.size = v(0, 0, 0)
			for i in 7:
				m.cyl(v(cos(i * 2.4) * 0.35 * sqrt(i), 0.03, sin(i * 2.4) * 0.35 * sqrt(i)), 0.24, 0.24, 0.02, Color("4a7a44").lightened((i % 3) * 0.06), 0, 0, 9)
			m.ball(v(0.1, 0.1, 0.3), v(0.1, 0.09, 0.1), Color("f0c0d8"))
		"reeds":
			m.size = v(0, 0, 0)
			for i in 14:
				var a := i * 2.4 + n
				var at := v(cos(a) * 0.14 * sqrt(i), 0, sin(a) * 0.14 * sqrt(i))
				var h := 0.9 + (i % 4) * 0.2
				m.bar(at, at + v(sin(i) * 0.1, h, 0), 0.015, Color("6a7a42"), 0, 0, 4)
				if i % 3 == 0: m.bar(at + v(sin(i) * 0.1, h - 0.1, 0), at + v(sin(i) * 0.1, h + 0.14, 0), 0.04, Color("6a4426"))
		"lifeguard":
			m.size = v(1.0, 2.6, 1.0)
			for x: float in [-0.45, 0.45]:
				for z: float in [-0.45, 0.45]: m.bar(v(x * 1.2, 0, z * 1.2), v(x, 1.6, z), 0.045, WHITE)
			for i in 4: m.bar(v(-0.5, 0.35 + i * 0.35, 0.5), v(0.5, 0.35 + i * 0.35, 0.5), 0.03, WHITE)
			m.box(v(0, 1.62, 0), v(1.0, 0.07, 1.0), WHITE, 17).box(v(0, 2.1, -0.45), v(1.0, 0.9, 0.07), RED).say(v(0, 2.1, -0.4), v(0, 0, 0), "GUARD", 0.24, WHITE)
			for x: float in [-0.5, 0.5]: m.box(v(x, 1.95, 0), v(0.09, 0.06, 0.95), WHITE)
		"rangertruck":
			m.size = v(2.0, 2.0, 4.6)
			var c := Color("4a6a48")
			for z: float in [-1.45, 1.45]:
				for x: float in [-0.92, 0.92]: m.at(v(x, 0.38, z), v(0, 0, 90)).cyl(v(0, -0.12, 0), 0.38, 0.38, 0.24, BLACK, 0, 0, 14).at()
			m.soft(v(0, 0.8, 0), v(1.95, 0.6, 4.6), 0.1, c).soft(v(0, 1.4, 0.3), v(1.75, 0.8, 1.6), 0.14, c)
			m.box(v(0, 1.45, 1.1), v(1.5, 0.5, 0.05), Color("8ab0c0")).box(v(0, 1.45, 0.3), v(1.78, 0.42, 1.1), Color("8ab0c0"))
			m.box(v(0, 1.12, -1.4), v(1.6, 0.02, 1.6), BLACK)
			for x: float in [-0.9, 0.9]: m.box(v(x, 1.2, -1.4), v(0.1, 0.24, 1.75), c)
			m.box(v(0, 1.2, -2.25), v(1.9, 0.24, 0.1), c)
			m.say(v(0.985, 0.85, -0.2), v(0, 90, 0), "RANGER", 0.32, Color("f0e0a0"))
			for x: float in [-0.65, 0.65]: m.ball(v(x, 0.88, 2.3), v(0.13, 0.13, 0.05), Color("fff4d0"), 0, 0.8)
			m.bar(v(-0.4, 1.86, -0.6), v(-0.2, 1.86, 1.2), 0.03, WOOD).box(v(-0.45, 1.86, -0.8), v(0.24, 0.04, 0.5), WOOD)
		"piano":
			m.size = v(1.5, 1.3, 0.7)
			m.box(v(0, 0.65, -0.1), v(1.5, 1.3, 0.45), Color("4a3020"), 17).box(v(0, 0.7, 0.22), v(1.5, 0.1, 0.36), Color("4a3020"), 17)
			m.box(v(0, 0.77, 0.26), v(1.36, 0.03, 0.22), Color("e8e0c4"))
			for i in 14:
				if i % 7 not in [2, 6]: m.box(v(-0.62 + i * 0.095, 0.8, 0.2), v(0.045, 0.04, 0.12), BLACK)
		"bunk":
			m.size = v(1.0, 1.9, 2.0)
			var c := col if has else Color("4a5a7a")
			for x: float in [-0.45, 0.45]:
				for z: float in [-0.95, 0.95]: m.box(v(x, 0.95, z), v(0.09, 1.9, 0.09), WOOD, 17)
			for y: float in [0.4, 1.35]:
				m.box(v(0, y, 0), v(0.9, 0.1, 1.9), WOOD, 17).soft(v(0, y + 0.13, 0), v(0.84, 0.18, 1.84), 0.07, c, 15).soft(v(0, y + 0.24, -0.7), v(0.6, 0.12, 0.34), 0.05, WHITE)
		"campfire":
			m.size = v(1.1, 0.7, 1.1)
			for i in 10: m.ball(v(cos(i * 0.628) * 0.56, 0.08, sin(i * 0.628) * 0.56), v(0.17, 0.13, 0.15), Color("7a766c").darkened((i % 3) * 0.1), 14)
			for i in 4: m.bar(v(cos(i * 1.57) * 0.4, 0.06, sin(i * 1.57) * 0.4), v(-cos(i * 1.57) * 0.05, 0.42, -sin(i * 1.57) * 0.05), 0.065, LOG, 1)
			flame(m, v(0, 0.16, 0), 1.25)
			m.light(v(0, 1.3, 0), Color("ff9a4a"), 2.6, 9.0)
		"logseat":
			m.size = v(1.9, 0.45, 0.45)
			m.at(v(-0.95, 0.22, 0), v(0, 0, -90)).cyl(v(0, 0, 0), 0.22, 0.22, 1.9, LOG, 1).cyl(v(0, -0.01, 0), 0.17, 0.17, 1.92, Color("c8a878")).at()
		"canoerack":
			m.size = v(3.2, 1.8, 1.0)
			for x: float in [-1.0, 1.0]:
				for z: float in [-0.4, 0.4]: m.bar(v(x, 0, z), v(x, 1.7, z), 0.05, WOOD)
				for y: float in [0.5, 1.05, 1.6]: m.bar(v(x, y, -0.4), v(x, y, 0.4), 0.04, WOOD)
			for i in 3:
				m.ball(v(0, 0.72 + i * 0.55, 0), v(1.7, 0.2, 0.34), [Color("a84a3a"), Color("c8a04a"), Color("4a6a8a")][i])
				m.ball(v(0.5, 0.7 + i * 0.55, 0.33), v(0.12, 0.09, 0.04), BLACK)
		"archery":
			m.size = v(1.2, 1.7, 0.6)
			for x: float in [-0.45, 0.45]: m.bar(v(x, 0, 0.2), v(x * 0.4, 1.7, -0.1), 0.04, WOOD)
			for i in 5: m.at(v(0, 1.0, 0.1 + i * 0.012), v(90, 0, 0)).cyl(v(0, 0, 0), 0.58 - i * 0.115, 0.58 - i * 0.115, 0.05, [WHITE, BLACK, Color("4a8ac0"), RED, Color("f0d04a")][i], 0, 0, 18).at()
		"tent":
			m.size = v(2.0, 1.4, 2.2)
			var c := col if has else Color("5a8a6a")
			m.gable(v(0, 0, 0), v(2.0, 1.4, 2.2), c, 15, c.darkened(0.2), 15)
			m.quad(v(-0.4, 0.01, 1.12), v(0.4, 0.01, 1.12), v(0, 1.0, 1.12), v(0, 1.0, 1.12), BLACK)
		"outhouse":
			m.size = v(1.1, 2.3, 1.1)
			m.box(v(0, 1.0, 0), v(1.1, 2.0, 1.1), Color("7a5a3e"), 17).box(v(0, 0.95, 0.56), v(0.8, 1.75, 0.04), Color("8a6a4a"), 17)
			m.ball(v(0, 1.5, 0.58), v(0.12, 0.12, 0.02), BLACK).ball(v(0.06, 1.53, 0.585), v(0.1, 0.1, 0.02), Color("8a6a4a"))
			m.at(v(0, 2.1, 0), v(8, 0, 0)).box(v(0, 0, 0), v(1.4, 0.08, 1.4), Color("4a4a40"), 3).at()
		"monolith":
			m.size = v(0.9, 1.9, 0.5)
			var h := 1.7 + (n % 3) * 0.3
			m.soft(v(0, h / 2, 0), v(0.95, h, 0.5), 0.14, Color("6a6a66").darkened((n % 4) * 0.05), 13)
			m.ball(v(0, h - 0.5, 0.25), v(0.24, 0.035, 0.03), Color("8affc8"), 0, 1.0).ball(v(0, h - 0.4, 0.25), v(0.13, 0.1, 0.03), Color("8affc8"), 0, 1.0)
		"brimstone": # a hat, for something much larger
			m.size = v(2.0, 1.4, 2.0)
			var c := Color("5c5a5e")
			m.cyl(v(0, 0, 0), 0.9, 0.8, 0.45, c.darkened(0.2), 13)
			m.cyl(v(0, 0.45, 0), 1.25, 1.3, 0.1, c, 13, 0, 20)
			m.cyl(v(0, 0.55, 0), 0.74, 0.7, 0.18, Color("8a2f36"), 0, 0, 16).cyl(v(0, 0.73, 0), 0.7, 0.56, 0.5, c, 13, 0, 16)
			m.ball(v(0, 1.24, 0), v(0.44, 0.08, 0.16), c.darkened(0.35), 13)
			m.light(v(0, 1.8, 0), Color("8affc8"), 0.9, 5.0)
		"snacktable":
			m.size = v(2.6, 1.0, 0.9)
			m.box(v(0, 0.45, 0), v(2.6, 0.9, 0.9), Color("1c1a22"), 15)
			for i in 6: m.ball(v(-1.0 + i * 0.4, 0.92, 0.05 * (i % 2)), v(0.2, 0.1 + 0.05 * (i % 3), 0.24), Color("1c1a22"), 15)
		"torchpole":
			m.size = v(0.3, 2.0, 0.3)
			m.bar(v(0, 0, 0), v(0, 1.6, 0), 0.05, WOOD, 1).cyl(v(0, 1.5, 0), 0.08, 0.13, 0.2, BLACK)
			flame(m, v(0, 1.66, 0), 0.6)
			m.light(v(0, 2.0, 0), Color("ff9a4a"), 1.5, 6.0)
		"hatstump":
			m.size = v(0.8, 0.8, 0.8)
			m.cyl(v(0, 0, 0), 0.4, 0.34, 0.5, LOG, 1).cyl(v(0, 0.5, 0), 0.3, 0.3, 0.01, Color("c8a878"))
			Props6.fedora(m, v(0, 0.52, 0), Color("4a4756"), 1.1)
			m.box(v(0.1, 0.51, 0.24), v(0.24, 0.01, 0.16), WHITE)
		"hollowtree":
			m.size = v(1.5, 5.0, 1.5)
			m.cyl(v(0, 0, 0), 0.95, 0.68, 1.0, LOG, 1).cyl(v(0, 1.0, 0), 0.68, 0.56, 2.4, LOG, 1)
			for i in 6: m.bar(v(0, 0.3, 0), v(cos(i * 1.05) * 1.2, 0, sin(i * 1.05) * 1.2), 0.2, LOG, 1, 0, 6, 0.05)
			m.at(v(0.4, 1.25, 0.42), v(0, 43, 0)).ball(v(0, 0, 0.02), v(0.3, 0.55, 0.16), BLACK).box(v(0, -1.23, 0.55), v(0.8, 0.02, 0.4), Color("8a6a3a"), 15).say(v(0, -1.2, 0.55), v(-90, 0, 0), "HI", 0.24, BLACK).at()
			for i in 9:
				var a := i * 2.4
				m.ball(v(cos(a) * 1.2, 3.7 + (i % 3) * 0.5, sin(a) * 1.2), v(0.95, 0.75, 0.95), Color("46603a").darkened((i % 4) * 0.05), 6, 0, 5, 9)
		"crumbs":
			m.size = v(0, 0, 0)
			for i in 22:
				var a := i * 2.4 + n
				m.ball(v(cos(a) * 0.13 * sqrt(i), 0.03, sin(a) * 0.2 * sqrt(i)), v(0.05, 0.035, 0.04) * (0.7 + (i % 3) * 0.3), Color("e0a040"), 0, 0.15, 4, 6)
			m.soft(v(0.2, 0.07, 0.1), v(0.36, 0.1, 0.16), 0.05, Color("d08a30"), 14)
		"dumpster":
			m.size = v(2.4, 1.4, 1.2)
			m.box(v(0, 0.65, 0), v(2.4, 1.1, 1.2), Color("3f6a52")).box(v(0, 1.21, 0), v(2.2, 0.02, 1.0), BLACK)
			m.at(v(0, 1.5, -0.72), v(-20, 0, 0)).box(v(0, 0, 0), v(2.4, 0.9, 0.06), Color("36584a")).at()
			m.say(v(0, 0.7, 0.61), v(0, 0, 0), "BEAR PROOF", 0.24, WHITE).box(v(0.9, 0.95, 0.62), v(0.2, 0.26, 0.04), BLACK)
			m.soft(v(-0.6, 1.3, 0.1), v(0.6, 0.4, 0.5), 0.16, BLACK).soft(v(-1.5, 0.2, 0.5), v(0.6, 0.4, 0.5), 0.16, BLACK)
		"hollowlog": # the raccoons' front door
			m.size = v(3.4, 1.4, 1.4)
			m.at(v(-1.7, 0.7, 0), v(0, 0, -90)).cyl(v(0, 0, 0), 0.7, 0.62, 3.4, LOG, 1).at()
			m.at(v(1.71, 0.7, 0), v(0, 0, -90)).cyl(v(0, 0, 0), 0.5, 0.5, 0.02, BLACK).at()
			m.box(v(0.2, 0.62, 0.68), v(0.5, 0.62, 0.05), Color("8a2f2a"), 17).ball(v(0.36, 0.6, 0.72), v(0.03, 0.03, 0.03), Color("e8c84a")).ball(v(0.6, 0.7, 0.68), v(0.03, 0.03, 0.03), Color("ffd88a"), 0, 1.5)
			raccoon(m, v(-1.1, 1.3, 0.1), 0.9)
			raccoon(m, v(1.5, 0, 0.9), 0.95)
		"shinypile":
			m.size = v(1.4, 0.7, 1.4)
			for i in 46:
				var a := i * 2.4
				var h := 1.0 - i / 46.0
				var at := v(cos(a) * 0.75 * (1.0 - h), h * 0.55, sin(a) * 0.75 * (1.0 - h))
				var c: Color = [Color("e8c84a"), STEEL, Color("d89a5a"), WHITE][i % 4]
				if i % 3: m.cyl(at, 0.09, 0.09, 0.03, c, 0, 0.12, 8)
				else: m.bar(at, at + v(cos(a * 3) * 0.2, 0.08, sin(a * 3) * 0.2), 0.02, c, 0, 0.12)
		"tenderboxes":
			m.size = v(1.4, 1.3, 0.9)
			for i in 5:
				var at := v(-0.36 + (i % 2) * 0.74, 0.22 + (i / 2) * 0.43, 0)
				m.box(at, v(0.7, 0.42, 0.7), Color("c8a070"), 9).say(at + v(0, 0, 0.355), v(0, 0, 0), "TENDERS", 0.13, RED)
		"stumpseat":
			m.size = v(0.8, 0.7, 0.8)
			m.cyl(v(0, 0, 0), 0.42, 0.36, 0.6, LOG, 1).box(v(0, 0.61, 0), v(0.5, 0.03, 0.5), Color("e8dcc0"), 16)
			for i in 7: m.cyl(v(-0.2 + (i * 0.17 if i < 3 else (i - 3) * 0.13), 0.62, -0.18 if i < 3 else 0.18), 0.035, 0.015, 0.13, BLACK if i < 3 else WHITE)
		"bigprint":
			m.size = v(0, 0, 0)
			m.ball(v(0, 0.0, 0), v(0.34, 0.02, 0.62), Color("2a2a1e")).ball(v(0, 0.0, -0.5), v(0.26, 0.02, 0.3), Color("2a2a1e"))
			for i in 5: m.ball(v(-0.3 + i * 0.15, 0.0, 0.68 + sin(i * 0.8) * 0.06), v(0.075, 0.02, 0.1), Color("2a2a1e"))
		"thedon": # he runs these woods
			m.size = v(0.7, 0.9, 0.7)
			m.cyl(v(0, 0, 0), 0.42, 0.38, 0.3, LOG, 1)
			raccoon(m, v(0, 0.3, 0), 1.35, true)
			m.box(v(0, 0.62, 0.3), v(0.1, 0.16, 0.02), RED)
		"goosebeak": # off a parade float
			m.size = v(0.6, 0.6, 0.6)
			m.box(v(0, 1.55, 0), v(0.62, 0.62, 0.04), WOOD, 17)
			m.at(v(0, 1.6, 0.02), v(90, 0, 0)).cyl(v(0, 0, 0), 0.2, 0.06, 0.42, Color("e88a2a"), 9).at()
			m.say(v(0, 1.31, 0.03), v(0, 0, 0), "DESSIE", 0.12, Color("f0e0a0"))
		"brimrobe":
			m.size = v(0.6, 1.9, 0.4)
			m.box(v(0, 1.9, -0.05), v(0.7, 0.05, 0.08), WOOD).cyl(v(0, 0.7, 0), 0.34, 0.16, 1.15, Color("2a1c3a"), 15, 0, 10)
			Props6.fedora(m, v(0, 1.98, 0), Color("26242c"), 1.0)
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

class_name Props7
## Props for WPUD Hill: a radio station, a very small mountain, and the whole town with its lights on.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var has: bool = o.has("c")
	var tag: String = o.get("t", "")
	var n: int = o.get("n", 0)
	match kind:
		"valley": # Pudding Falls from above, at night: w by d metres of tiny houses
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 60.0)
			var d: float = o.get("d", 20.0)
			var rng := RandomNumberGenerator.new()
			rng.seed = 7 + n
			m.box(v(0, -0.1, 0), v(w, 0.1, d), Color("141c20"), 0)
			for i in int(w / 6.0): # streets, and their lamps
				var x := -w / 2 + 3.0 + i * 6.0
				m.box(v(x, 0, 0), v(0.5, 0.02, d), Color("262a34"))
				for k in int(d / 2.4):
					m.ball(v(x + 0.3, 0.35, -d / 2 + 1.2 + k * 2.4), v(0.07, 0.07, 0.07), Color("ffcf8a"), 0, 2.6)
			for k in int(d / 7.0):
				m.box(v(0, 0.01, -d / 2 + 4.0 + k * 7.0), v(w, 0.02, 0.5), Color("262a34"))
			for i in int(w * d / 3.0):
				var p := v(rng.randf_range(-w / 2 + 0.6, w / 2 - 0.6), 0, rng.randf_range(-d / 2 + 0.6, d / 2 - 0.6))
				if absf(fposmod(p.x + w / 2, 6.0) - 3.0) < 0.8:
					continue
				if rng.randf() < 0.35:
					m.ball(p + v(0, 0.3, 0), v(0.4, 0.45, 0.4), Color("1c2c24"))
					continue
				var c := Color.from_hsv(rng.randf_range(0.02, 0.6), 0.2, rng.randf_range(0.2, 0.34))
				var tall := rng.randf_range(0.4, 0.7)
				m.box(p + v(0, tall / 2, 0), v(0.9, tall, 0.8), c)
				m.box(p + v(0, tall + 0.08, 0), v(1.0, 0.16, 0.9), c.darkened(0.45))
				if rng.randf() < 0.75:
					m.box(p + v(rng.randf_range(-0.2, 0.2), tall * 0.5, 0.41), v(0.26, 0.24, 0.02), Color("ffc46a") if rng.randf() < 0.85 else Color("8ac8ff"), 0, 2.4)
					m.box(p + v(0.46, tall * 0.5, rng.randf_range(-0.2, 0.2)), v(0.02, 0.24, 0.26), Color("ffc46a"), 0, 2.2)
			if o.has("sights"): # the water tower, the bowling alley, the one house with a dish
				m.cyl(v(8, 0, 2), 0.1, 0.1, 1.8, STEEL).ball(v(8, 2.2, 2), v(0.7, 0.55, 0.7), Color("8aa8b0"), 0, 0.25)
				m.box(v(-9, 0.5, 3), v(2.4, 1.0, 1.2), Color("5a3a7a"))
				m.box(v(-9, 1.15, 3.6), v(1.8, 0.3, 0.05), Color("ff8ad0"), 0, 3.0)
				m.box(v(-2, 0.4, 5), v(1.1, 0.8, 1.0), Color("6a5a4a"))
				m.box(v(-1.8, 0.12, 5.52), v(0.3, 0.14, 0.02), Color("8affc8"), 0, 3.5)
				m.at(v(-2.2, 1.1, 5), v(40, 0, 0)).cyl(v(0, 0, 0), 0.05, 0.35, 0.12, Color("c8ccc8")).at()
		"cliff": # the edge of the summit
			m.size = v(0, 0, 0)
			var rng := RandomNumberGenerator.new()
			rng.seed = 3 + n
			for i in 5:
				m.soft(v(-1.6 + i * 0.8, -0.5 - rng.randf() * 0.4, rng.randf_range(-0.3, 0.2)), v(1.1, 1.4, 1.0), 0.25, Color("5a584e").darkened(rng.randf() * 0.25), 14)
				m.soft(v(-1.6 + i * 0.8, -1.9, rng.randf_range(-0.9, -0.3)), v(1.2, 1.8, 1.2), 0.3, Color("45443e").darkened(rng.randf() * 0.25), 14)
		"radiotower":
			m.size = v(2.6, 3.0, 2.6)
			var h := 15.0
			for i in 12:
				var y := i * h / 12.0
				var a := lerpf(1.1, 0.28, y / h)
				var b := lerpf(1.1, 0.28, (y + h / 12.0) / h)
				var c := Color("b83a30") if i % 2 else Color("e0dcd0")
				for s: Array in [[-1, -1, 1, -1], [1, -1, 1, 1], [1, 1, -1, 1], [-1, 1, -1, -1]]:
					m.bar(v(s[0] * a, y, s[1] * a), v(s[0] * b, y + h / 12.0, s[1] * b), 0.06, c)
					m.bar(v(s[0] * a, y, s[1] * a), v(s[2] * b, y + h / 12.0, s[3] * b), 0.03, c.darkened(0.2))
					m.bar(v(s[0] * a, y, s[1] * a), v(s[2] * a, y, s[3] * a), 0.035, c)
			for q: Array in [[4.6, 0.5], [7.8, 0.4]]:
				m.at(v(0.5, q[0], 0.7), v(80, 30, 0)).cyl(v(0, 0, 0), 0.1, q[1], 0.2, Color("d0d4d0"), 0, 0, 12).at()
			m.bar(v(0, h, 0), v(0, h + 2.0, 0), 0.05, STEEL)
			for y: float in [5.0, 10.0]:
				m.ball(v(0.9 - y * 0.05, y, 0.9 - y * 0.05), v(0.12, 0.12, 0.12), RED, 0, 3.0)
			m.ball(v(0, h + 2.0, 0), v(0.2, 0.2, 0.2), RED, 0, 4.0)
			m.box(v(0, 0.12, 0), v(2.8, 0.24, 2.8), Color("8a8880"), 13)
			m.light(v(0.4, 5.0, 1.6), Color("ff5a4a"), 0.8, 8.0)
		"mixdesk": # faders, faders, faders
			m.size = v(2.6, 1.2, 1.0)
			m.box(v(0, 0.4, 0), v(2.6, 0.8, 0.9), WOOD, 17)
			m.at(v(0, 0.88, 0.05), v(14, 0, 0)).box(v(0, 0, 0), v(2.4, 0.1, 0.8), Color("2a2c34"))
			for i in 16:
				m.box(v(-1.1 + i * 0.146, 0.07, 0.12), v(0.02, 0.02, 0.4), BLACK)
				m.box(v(-1.1 + i * 0.146, 0.09, 0.0 + fmod(i * 0.37, 0.3)), v(0.08, 0.05, 0.06), [RED, WHITE, Color("e8c040")][i % 3])
				m.ball(v(-1.1 + i * 0.146, 0.07, -0.26), v(0.025, 0.025, 0.025), Color("8affa8") if i % 4 else RED, 0, 2.4)
			m.at()
			for x: float in [-0.7, 0.7]:
				m.cyl(v(x, 0.95, -0.28), 0.22, 0.22, 0.04, BLACK, 0, 0, 16).cyl(v(x, 0.99, -0.28), 0.08, 0.08, 0.01, Color("c84a3a"))
		"studiomic":
			m.size = v(0.6, 1.5, 0.6)
			m.cyl(v(0, 0, 0), 0.24, 0.2, 0.05, BLACK).bar(v(0, 0, 0), v(0, 1.2, 0), 0.025, STEEL).bar(v(0, 1.2, 0), v(0.24, 1.42, 0.1), 0.02, STEEL)
			m.soft(v(0.3, 1.46, 0.12), v(0.16, 0.26, 0.14), 0.06, Color("d8c070"), 10, 0.2)
			m.say(v(0.3, 1.36, 0.21), v(0, 0, 0), "WPUD", 0.06, BLACK)
		"onairlight":
			m.size = v(0, 0, 0)
			m.box(v(0, 2.0, 0.08), v(1.1, 0.34, 0.14), BLACK)
			m.box(v(0, 2.0, 0.155), v(1.0, 0.25, 0.02), Color("c8281e"), 0, 1.8)
			m.say(v(0, 2.0, 0.18), v(0, 0, 0), "ON AIR", 0.2, Color("fff0e0"))
			m.light(v(0, 1.9, 0.6), Color("ff4a3a"), 0.8, 3.0)
		"accordion": # on its stand, still warm
			m.size = v(0.9, 1.0, 0.6)
			m.box(v(0, 0.25, 0), v(0.6, 0.5, 0.5), WOOD, 17)
			m.soft(v(-0.3, 0.75, 0), v(0.16, 0.5, 0.34), 0.05, Color("a82a3a"), 0, 0.1).soft(v(0.3, 0.75, 0), v(0.16, 0.5, 0.34), 0.05, Color("a82a3a"), 0, 0.1)
			for i in 7:
				m.box(v(-0.2 + i * 0.066, 0.75, 0), v(0.03, 0.44 + 0.05 * (i % 2), 0.3), Color("e8e0d0") if i % 2 else Color("3a2a34"))
			for i in 6: m.box(v(0.39, 0.56 + i * 0.075, 0.06), v(0.02, 0.05, 0.16), WHITE)
		"recordshelf": # every sleeve has a title. n of them have a record
			m.size = v(2.4, 2.1, 0.45)
			m.box(v(0, 1.05, -0.19), v(2.4, 2.1, 0.05), WOOD, 17)
			for x: float in [-1.18, 0.0, 1.18]: m.box(v(x, 1.05, 0), v(0.05, 2.1, 0.42), WOOD)
			for r in 5:
				m.box(v(0, 0.05 + r * 0.5, 0), v(2.4, 0.05, 0.42), WOOD)
				if r == 4: break
				for i in 34:
					m.box(v(-1.1 + i * 0.066, 0.27 + r * 0.5, 0.02), v(0.045, 0.36 + 0.02 * ((i * 7) % 3), 0.34), Color.from_hsv(fmod((i * 5 + r * 11 + n) * 0.137, 1.0), 0.45, 0.62))
		"transmitter":
			m.size = v(1.6, 2.1, 0.8)
			m.box(v(0, 1.0, 0), v(1.6, 2.0, 0.7), col if has else Color("5a7a70"), 10)
			for i in 3:
				m.at(v(-0.5 + i * 0.5, 1.6, 0.36), v(90, 0, 0)).cyl(v(0, 0, 0), 0.17, 0.17, 0.04, Color("f0e8c8"), 0, 0.6, 14).at()
				m.bar(v(-0.5 + i * 0.5, 1.56, 0.42), v(-0.42 + i * 0.5 + 0.04 * i, 1.7, 0.42), 0.01, RED)
				m.cyl(v(-0.5 + i * 0.5, 0.75, 0.24), 0.11, 0.09, 0.42, Color("ffb060"), 0, 1.6, 10)
			m.box(v(0, 0.95, 0.36), v(1.5, 0.6, 0.02), Color("2a3a38"), 9)
			m.light(v(0, 1.0, 0.8), Color("ffa050"), 0.7, 2.6)
		"steamcar": # two people have been in it since 1971
			m.size = v(1.8, 1.4, 3.9)
			var c := col if has else Color("5aa0a8")
			for z: float in [-1.2, 1.2]:
				for x: float in [-0.8, 0.8]:
					m.at(v(x, 0.3, z), v(0, 0, 90)).cyl(v(0, -0.1, 0), 0.32, 0.32, 0.2, BLACK, 0, 0, 14).cyl(v(0, -0.11 if x > 0 else 0.01, 0), 0.18, 0.18, 0.22, WHITE, 0, 0, 12).at()
			m.soft(v(0, 0.62, 0), v(1.8, 0.56, 3.9), 0.18, c)
			m.box(v(0, 0.62, 0), v(1.84, 0.08, 3.6), Color("d8d8dc"))
			m.soft(v(0, 1.12, 0.1), v(1.5, 0.6, 1.9), 0.2, Color("f0ece0"))
			for z: float in [1.07, -0.87]:
				m.box(v(0, 1.12, z), v(1.24, 0.36, 0.03), Color("e8f0f4"), 15, 0.35)
			for x: float in [-0.76, 0.76]:
				m.box(v(x, 1.12, 0.1), v(0.03, 0.36, 1.5), Color("e8f0f4"), 15, 0.35)
			for x: float in [-0.6, 0.6]:
				m.box(v(x, 0.85, -1.75), v(0.06, 0.5, 0.5), c.darkened(0.1))
				m.ball(v(x, 0.66, 1.95), v(0.13, 0.13, 0.05), Color("fff0c0"), 0, 0.6)
			m.box(v(0, 0.4, 1.98), v(1.7, 0.14, 0.1), Color("d8d8dc"))
			m.say(v(0, 0.52, 2.04), v(0, 0, 0), "1971", 0.16, BLACK)
		"picnic":
			m.size = v(1.9, 0.8, 1.6)
			m.box(v(0, 0.74, 0), v(1.8, 0.07, 0.8), WOOD, 17)
			for z: float in [-0.65, 0.65]: m.box(v(0, 0.42, z), v(1.8, 0.06, 0.28), WOOD, 17)
			for x: float in [-0.65, 0.65]:
				m.bar(v(x, 0, -0.65), v(x, 0.74, 0.25), 0.04, WOOD).bar(v(x, 0, 0.65), v(x, 0.74, -0.25), 0.04, WOOD)
			if n > 0:
				m.box(v(0.2, 0.8, 0), v(0.5, 0.03, 0.4), Color("d84a3a"), 16)
				m.cyl(v(-0.3, 0.78, 0.1), 0.05, 0.05, 0.14, Color("7ae05a"))
		"summit": # a cairn, a flag, and a book to sign
			m.size = v(1.6, 1.4, 1.6)
			var rng := RandomNumberGenerator.new()
			rng.seed = 5
			for i in 26:
				var a := i * 2.4
				var h := (i / 26.0) * 1.0
				m.ball(v(cos(a) * (0.75 - h * 0.6), h * 0.8 + 0.1, sin(a) * (0.75 - h * 0.6)), v(rng.randf_range(0.16, 0.26), 0.14, rng.randf_range(0.16, 0.24)), Color("8a867c").darkened(rng.randf() * 0.3), 14)
			m.bar(v(0, 0.6, 0), v(0, 2.7, 0), 0.03, WOOD)
			m.box(v(0.42, 2.45, 0), v(0.8, 0.46, 0.02), Color("5a3a8a"))
			m.say(v(0.42, 2.45, 0.02), v(0, 0, 0), "212 FT", 0.18, Color("fff0c0"))
		"guruseat": # a rock with a cushion, a kettle, and a briefcase
			m.size = v(1.7, 0.7, 1.4)
			m.ball(v(0, 0.2, 0), v(0.9, 0.42, 0.7), Color("7a766a"), 14)
			m.soft(v(0, 0.62, 0), v(0.8, 0.14, 0.7), 0.06, Color("c86a2a"), 15)
			m.box(v(0.95, 0.2, 0.45), v(0.5, 0.36, 0.14), Color("4a3426"), 17)
			m.bar(v(0.86, 0.42, 0.45), v(1.04, 0.42, 0.45), 0.02, Color("c8a040"))
			for i in 5: m.cyl(v(-0.9 + (i % 3) * 0.13, 0, 0.5 + (i / 3) * 0.14), 0.05, 0.05, 0.12, [WHITE, Color("e8a0b0"), Color("a0c8e8")][i % 3], 0, 0.7)
		"goose":
			m.size = v(0.4, 0.8, 0.6)
			m.ball(v(0, 0.32, 0), v(0.18, 0.18, 0.3), WHITE, 15)
			m.bar(v(0, 0.4, 0.2), v(0, 0.76, 0.28), 0.055, WHITE)
			m.ball(v(0, 0.8, 0.3), v(0.075, 0.07, 0.09), WHITE)
			m.box(v(0, 0.78, 0.42), v(0.05, 0.04, 0.1), Color("e88a2a"))
			for x: float in [-0.07, 0.07]:
				m.bar(v(x, 0, 0), v(x, 0.18, 0), 0.02, Color("e88a2a")).box(v(x, 0.01, 0.05), v(0.09, 0.02, 0.13), Color("e88a2a"))
				m.ball(v(x, 0.82, 0.34), v(0.015, 0.015, 0.015), BLACK)
			m.soft(v(0, 0.55, 0.33), v(0.17, 0.2, 0.07), 0.03, Color("c83a4a")) # one glove
		"satvan": # a van with a dish on, and it is not subtle
			m.size = v(2.0, 2.4, 4.4)
			for z: float in [-1.4, 1.4]:
				for x: float in [-0.9, 0.9]:
					m.at(v(x, 0.34, z), v(0, 0, 90)).cyl(v(0, -0.1, 0), 0.34, 0.34, 0.2, BLACK, 0, 0, 14).at()
			m.soft(v(0, 1.2, -0.3), v(2.0, 1.7, 3.6), 0.12, WHITE)
			m.soft(v(0, 0.85, 1.75), v(1.9, 1.0, 0.9), 0.16, WHITE)
			m.box(v(0, 1.62, 1.49), v(1.6, 0.6, 0.04), Color("2a3a4a"), 9)
			m.box(v(1.01, 1.2, -0.3), v(0.02, 0.4, 3.4), Color("5a3a8a"))
			m.say(v(1.03, 1.2, -0.3), v(0, 90, 0), "WPUD NEWS*", 0.36, Color("ffe08a"))
			m.at(v(0, 2.3, -0.8), v(50, 20, 0)).cyl(v(0, 0, 0), 0.1, 0.6, 0.2, Color("d0d4d0"), 0, 0, 14).at()
		"qslmap": # every station he has found, with string
			m.size = v(1.3, 1.0, 0.1)
			m.box(v(0, 1.5, -0.02), v(1.4, 1.0, 0.04), Color("e0d4b0"), 13)
			m.box(v(0, 1.5, 0.0), v(1.3, 0.9, 0.02), Color("8ab0b8"))
			for q: Array in [[-0.3, 1.6, 0.4, 0.3], [0.25, 1.5, 0.36, 0.44], [0.0, 1.3, 0.3, 0.16]]:
				m.box(v(q[0], q[1], 0.015), v(q[2], q[3], 0.01), Color("a8b878"))
			for i in 9:
				var p := v(sin(i * 2.3) * 0.55, 1.5 + cos(i * 3.1) * 0.36, 0.03)
				m.ball(p, v(0.025, 0.025, 0.025), RED, 0, 0.6)
				m.bar(v(0.05, 1.42, 0.03), p, 0.006, RED)
		"goldmic":
			m.size = v(0.3, 0.5, 0.3)
			m.cyl(v(0, 0, 0), 0.12, 0.1, 0.04, WOOD).bar(v(0, 0, 0), v(0, 0.28, 0), 0.018, Color("e8c040"))
			m.soft(v(0, 0.38, 0), v(0.14, 0.22, 0.12), 0.05, Color("f0cc50"), 10, 0.5)
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

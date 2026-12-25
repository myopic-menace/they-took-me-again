class_name HsThings
extends RefCounted
## Furniture that only the homes in hs_homes.gd have got.

const CARD := Color("a9824f")
const INK := Color("2a2420")
const WHITE_CARD := Color("f8f4e8")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"hs_in_box": # a moving box, with what it says on it
			m.size = v(0.8, 0.7, 0.66)
			var c := CARD.lightened(0.05 * (int(o.get("n", 0)) % 3) - 0.05)
			m.box(v(0, 0.33, 0), v(0.78, 0.66, 0.64), c).box(v(0, 0.665, 0), v(0.12, 0.01, 0.65), Color("d0b98a")).box(v(0, 0.55, 0.322), v(0.12, 0.2, 0.01), Color("d0b98a"))
			m.say(v(0, 0.28, 0.335), v(0, 0, 0), o.get("t", ""), 0.13, INK, "hand")
			m.say(v(0.4, 0.3, 0), v(0, 90, 0), o.get("t", ""), 0.11, INK, "hand")
		"hs_in_cushion":
			m.size = v(0, 0, 0)
			var c := Color(o.get("c", "d8a840"))
			m.soft(v(0, 0.07, 0), v(0.9, 0.14, 0.9), 0.06, c, 15).ball(v(0, 0.145, 0), v(0.05, 0.02, 0.05), c.darkened(0.3))
			for a: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(-1, 1), Vector2(1, 1)]: m.ball(v(a.x * 0.43, 0.05, a.y * 0.43), v(0.05, 0.05, 0.05), c.lightened(0.3))
		"hs_in_jar": # on a counter
			m.size = v(1.0, 1.3, 0.65)
			m.box(v(0, 0.45, 0), v(1.0, 0.9, 0.6), Color("9a7a55"), 1).box(v(0, 0.92, 0.01), v(1.0, 0.05, 0.65), Color("c8bfa8"), 14)
			for x: float in [-0.25, 0.25]: m.box(v(x, 0.42, 0.305), v(0.44, 0.7, 0.02), Color("a88a64"), 1)
			m.cyl(v(0, 0.945, 0.05), 0.15, 0.17, 0.26, Color("e8e0d0")).cyl(v(0, 1.2, 0.05), 0.13, 0.1, 0.06, Color("b84a3a")).ball(v(0, 1.29, 0.05), v(0.04, 0.04, 0.04), Color("b84a3a"))
			m.say(v(0, 1.08, 0.225), v(0, 0, 0), "NO", 0.12, Color("b84a3a"), "hand")
		"hs_in_lump": # a rug that isn't flat
			m.size = v(1.7, 0.4, 0.7)
			m.box(v(0, 0.012, 0), v(2.6, 0.02, 1.7), Color("5a6a7c"), 4)
			m.soft(v(0, 0.16, 0), v(1.7, 0.34, 0.66), 0.15, Color("66788c"), 4)
		"hs_in_wardrobe":
			m.size = v(1.2, 2.0, 0.6)
			var w := Color(o.get("c", "6a4a34"))
			m.box(v(0, 0.98, 0), v(1.2, 1.94, 0.58), w, 1).box(v(0, 1.98, 0), v(1.3, 0.08, 0.66), w.darkened(0.15), 1)
			for x: float in [-0.29, 0.29]:
				m.box(v(x, 1.0, 0.295), v(0.54, 1.76, 0.02), w.lightened(0.08), 1)
				m.ball(v(x * 0.2, 1.0, 0.32), v(0.03, 0.03, 0.03), Color("d0a848"))
		"hs_in_shelf": # things, and what each of them's called
			m.size = v(1.5, 1.9, 0.4)
			var w := Color("7a5c44")
			m.box(v(0, 0.95, -0.17), v(1.5, 1.9, 0.04), w.darkened(0.3), 1)
			for x: float in [-0.73, 0.73]: m.box(v(x, 0.95, 0), v(0.05, 1.9, 0.38), w, 1)
			for i in 4:
				m.box(v(0, 0.06 + i * 0.6, 0), v(1.44, 0.05, 0.36), w, 1)
				if i == 3: break
				for j in 4:
					var x := -0.54 + j * 0.36
					var y := 0.09 + i * 0.6
					var n := int(o.get("n", 0)) * 5 + i * 4 + j
					var c := Color(["d86a5a", "6a9ac8", "e0b84a", "7aa86a", "a87ab0", "d8d0c0", "8a6a4a"][n * 3 % 7])
					match n % 7:
						0: m.soft(v(x, y + 0.1, 0), v(0.2, 0.2, 0.16), 0.06, c, 15) # a mitten, near enough
						1: m.bar(v(x, y, 0), v(x, y + 0.4, 0), 0.025, c).bar(v(x, y + 0.4, 0), v(x + 0.09, y + 0.36, 0), 0.02, c) # an umbrella
						2: m.ball(v(x, y + 0.11, 0), v(0.11, 0.11, 0.11), c)
						3: m.box(v(x, y + 0.07, 0), v(0.22, 0.13, 0.18), c)
						4: m.box(v(x - 0.05, y + 0.05, 0), v(0.09, 0.09, 0.24), c).box(v(x + 0.06, y + 0.05, 0.02), v(0.09, 0.09, 0.24), c) # shoes
						5: m.cyl(v(x, y, 0), 0.05, 0.08, 0.16, c)
						6: m.box(v(x, y + 0.14, 0), v(0.06, 0.28, 0.2), c)
					m.box(v(x, 0.075 + i * 0.6, 0.188), v(0.24, 0.07, 0.01), Color("f0e8d0"))
					m.box(v(x, 0.075 + i * 0.6, 0.194), v(0.17, 0.014, 0.004), INK)
		"hs_in_mitten": # on a table of its own
			m.size = v(0.6, 1.0, 0.5)
			m.cyl(v(0, 0, 0), 0.2, 0.05, 0.08, Color("6a4a34"), 1).cyl(v(0, 0.06, 0), 0.045, 0.045, 0.62, Color("6a4a34"), 1).cyl(v(0, 0.68, 0), 0.28, 0.28, 0.05, Color("7a5a40"), 1)
			m.soft(v(0, 0.86, 0), v(0.16, 0.24, 0.08), 0.04, Color("4a7ab0"), 15).soft(v(0.1, 0.83, 0), v(0.07, 0.12, 0.07), 0.03, Color("4a7ab0"), 15).box(v(0, 0.75, 0), v(0.15, 0.05, 0.09), Color("e8e0d0"), 15)
			m.box(v(0, 0.755, 0.22), v(0.34, 0.1, 0.01), Color("f0e8d0"))
			m.say(v(0, 0.755, 0.228), v(0, 0, 0), o.get("t", "BOY, WORRIED"), 0.05, INK, "hand")
		"hs_in_piano":
			m.size = v(1.6, 1.35, 0.75)
			var w := Color("3a2620")
			m.box(v(0, 0.66, -0.16), v(1.6, 1.3, 0.42), w, 1).box(v(0, 1.33, -0.14), v(1.66, 0.05, 0.48), w.lightened(0.08), 1)
			m.box(v(0, 0.68, 0.18), v(1.56, 0.08, 0.34), w.lightened(0.05), 1).box(v(0, 0.735, 0.19), v(1.4, 0.03, 0.26), Color("f0ece0"))
			for i in 17: m.box(v(-0.66 + i * 0.0825, 0.752, 0.24), v(0.006, 0.004, 0.16), Color(0.4, 0.38, 0.35))
			for i in 16:
				if i % 7 not in [2, 6]: m.box(v(-0.62 + i * 0.0825, 0.765, 0.13), v(0.045, 0.035, 0.14), Color("1a1a1e"))
			for x: float in [-0.72, 0.72]: m.box(v(x, 0.34, 0.26), v(0.08, 0.66, 0.1), w, 1)
			m.at(v(0, 1.02, 0.08), v(-14, 0, 0)).box(v(0, 0, 0), v(0.5, 0.3, 0.01), Color("efe8d4"))
			for i in 4: m.box(v(0, 0.09 - i * 0.06, 0.007), v(0.42, 0.006, 0.004), INK)
			m.at()
			m.cyl(v(0.55, 1.36, -0.12), 0.05, 0.03, 0.16, Color("c8a040")).ball(v(0.55, 1.56, -0.12), v(0.05, 0.07, 0.05), Color("d8d0c0")) # the bust of somebody
		"hs_in_metronome":
			m.size = v(0.5, 1.1, 0.5)
			m.box(v(0, 0.4, 0), v(0.46, 0.8, 0.46), Color("6a4834"), 1)
			m.at(v(0, 0.8, 0)).cyl(v(0, 0, 0), 0.13, 0.05, 0.3, Color("8a5a3a"), 1, 0, 4).bar(v(0, 0.03, 0.1), v(0.1, 0.3, 0.05), 0.01, Props.STEEL).at()
		"hs_in_thermostat":
			m.size = v(0.4, 1.8, 0.06)
			m.box(v(0, 1.45, 0.02), v(0.42, 0.42, 0.04), Color("d8ccb0")).at(v(0, 1.45, 0.05), v(90, 0, 0)).cyl(v(0, 0, 0), 0.15, 0.13, 0.05, Color("c8a860")).cyl(v(0, 0.05, 0), 0.1, 0.1, 0.01, Color("f0ece0")).at()
			m.bar(v(0, 1.45, 0.115), v(0.05, 1.52, 0.115), 0.008, Color("c0382a"))
			m.box(v(0, 1.72, 0.01), v(0.5, 0.09, 0.02), Color("f0e8d0")).say(v(0, 1.72, 0.024), v(0, 0, 0), "HANDS OFF, BURT", 0.045, INK, "hand")
			m.box(v(0, 1.18, 0.01), v(0.5, 0.09, 0.02), Color("f0e8d0")).say(v(0, 1.18, 0.024), v(0, 0, 0), "HANDS OFF, ENID", 0.045, INK, "hand")
		"hs_in_snowman": # it's that kind of a house
			m.size = v(0.6, 1.1, 0.6)
			m.ball(v(0, 0.26, 0), v(0.3, 0.28, 0.3), Color("e8eef4")).ball(v(0, 0.66, 0), v(0.21, 0.2, 0.21), Color("e8eef4")).ball(v(0, 0.96, 0), v(0.15, 0.15, 0.15), Color("e8eef4"))
			m.bar(v(0, 0.96, 0.13), v(0, 0.94, 0.3), 0.03, Color("e08030"), 0, 0, 6, 0.005)
			for x: float in [-0.05, 0.05]: m.ball(v(x, 1.01, 0.135), v(0.018, 0.018, 0.018), INK)
			m.cyl(v(0, 0.8, 0), 0.17, 0.17, 0.06, Color("b83a3a"), 15)
		"hs_in_cactus":
			m.size = v(0.5, 1.4, 0.5)
			m.cyl(v(0, 0, 0), 0.17, 0.22, 0.3, Color("a5603f")).cyl(v(0, 0.28, 0), 0.13, 0.12, 0.95, Color("5a8a4a"), 15).ball(v(0, 1.23, 0), v(0.12, 0.1, 0.12), Color("5a8a4a"))
			m.bar(v(0, 0.7, 0), v(0.28, 0.75, 0), 0.06, Color("5a8a4a")).bar(v(0.28, 0.75, 0), v(0.28, 1.05, 0), 0.06, Color("5a8a4a")).ball(v(0, 1.33, 0), v(0.05, 0.04, 0.05), Color("e87aa0"))
		"hs_in_dial": # a clock with no hands. They're put on in hs_in2.gd, because they go round
			m.size = v(0.6, 2.2, 0.08)
			var c := Color(o.get("c", "6a4a30"))
			var r: float = o.get("r", 0.24)
			if o.get("tall", false):
				m.size = v(0.62, 2.2, 0.44)
				m.box(v(0, 0.15, 0), v(0.6, 0.3, 0.42), c, 1).box(v(0, 0.95, 0), v(0.44, 1.4, 0.32), c.lightened(0.05), 1).box(v(0, 1.75, 0), v(0.62, 0.62, 0.38), c, 1).gable(v(0, 2.06, 0), v(0.7, 0.16, 0.42), c.darkened(0.2), 1, c, 1)
				m.box(v(0, 0.95, 0.165), v(0.26, 1.1, 0.01), Color("2a2018")).bar(v(0, 1.4, 0.18), v(0.05, 0.75, 0.18), 0.012, Color("c8a040")).ball(v(0.05, 0.7, 0.18), v(0.07, 0.07, 0.02), Color("c8a040"))
			elif o.get("bird", false):
				m.box(v(0, 1.75, 0), v(0.52, 0.56, 0.14), c, 1).gable(v(0, 2.03, 0), v(0.26, 0.2, 0.66), c.darkened(0.25), 3, c, 1).box(v(0, 2.02, 0.09), v(0.13, 0.12, 0.03), INK)
				for x: float in [-0.12, 0.12]: m.bar(v(x, 1.47, 0.04), v(x, 1.0 + x, 0.04), 0.008, Color("c8a040")).cyl(v(x, 0.88 + x, 0.04), 0.03, 0.035, 0.14, Color("7a5a30"))
			else: m.at(v(0, 1.75, 0), v(90, 0, 0)).cyl(v(0, 0, 0), r + 0.05, r + 0.05, 0.08, c, 1, 0, 20).at()
			var out: float = 0.2 if o.get("tall", false) else 0.08
			m.at(v(0, 1.75, out), v(90, 0, 0)).cyl(v(0, 0, 0), r, r, 0.012, Color("f0ece0"), 0, 0.12, 20).at()
			for i in 12:
				var a := i * TAU / 12
				m.box(v(sin(a) * r * 0.86, 1.75 + cos(a) * r * 0.86, out + 0.014), v(0.02, 0.02, 0.004) * (1.6 if i % 3 == 0 else 1.0), INK)
		"hs_in_hand":
			m.size = Vector3.ZERO
			var l: float = o.get("l", 0.16)
			m.box(v(0, l / 2 - 0.02, 0), v(o.get("w", 0.022), l, 0.006), INK)
		"hs_in_ballot":
			m.size = v(0.8, 1.2, 0.6)
			m.box(v(0, 0.36, 0), v(0.8, 0.72, 0.6), Color("8a6a48"), 1).box(v(0, 0.96, 0), v(0.52, 0.46, 0.42), Color("e8e4d8")).box(v(0, 1.195, 0), v(0.3, 0.012, 0.03), INK)
			m.box(v(0, 0.96, 0.213), v(0.5, 0.1, 0.006), Color("b8384a")).box(v(0, 0.82, 0.213), v(0.5, 0.05, 0.006), Color("3a5a9a")).say(v(0, 1.08, 0.215), v(0, 0, 0), "VOTE", 0.13, INK)
			m.cyl(v(0.32, 0.72, 0.18), 0.045, 0.05, 0.1, Color("3a5a9a"), 0, 0, 8)
		"hs_in_tally": # how many, this year
			m.size = Vector3.ZERO
			m.box(v(0, 1.62, 0.02), v(1.9, 0.92, 0.04), Color("6a4a30"), 1).box(v(0, 1.62, 0.04), v(1.78, 0.8, 0.02), Color("2f463c"))
			m.say(v(0, 1.88, 0.054), v(0, 0, 0), "TURNOUT", 0.15, Color("f0ece0"))
			for i in int(o.get("n", 0)): m.at(v(-0.36 + mini(i, 3) * 0.2, 1.52, 0.052), v(0, 0, 0 if i < 4 else 68)).box(v(0, 0, 0) if i < 4 else v(0.0, 0.32, 0), v(0.035, 0.36 if i < 4 else 0.86, 0.006), Color("f0ece0")).at()
		"hs_in_podium":
			m.size = v(0.9, 1.1, 0.55)
			var c := Color(o.get("c", "c8483a"))
			m.box(v(0, 0.5, 0), v(0.8, 1.0, 0.45), c).box(v(0, 1.02, 0), v(0.92, 0.07, 0.56), c.lightened(0.2)).box(v(0, 0.66, 0.23), v(0.74, 0.24, 0.02), INK)
			m.say(v(0, 0.66, 0.245), v(0, 0, 0), o.get("who", ""), 0.12, Color("ffe08a")).cyl(v(0, 1.05, 0.04), 0.1, 0.1, 0.03, INK, 0, 0, 10).ball(v(0, 1.09, 0.04), v(0.075, 0.05, 0.075), Color("ff5a40"), 0, 0.5, 4, 8)
			for i in 9: m.ball(v(-0.36 + i * 0.09, 0.82, 0.235), v(0.022, 0.022, 0.018), [Color("ffd060"), Color("ff8a60"), Color("80d0ff")][i % 3], 0, 0.8, 3, 5)
		"hs_in_jigsaw": # sky, and some gaps in it
			m.size = v(2.2, 0.8, 1.3)
			m.box(v(0, 0.74, 0), v(2.2, 0.06, 1.3), Color("7a5a3c"), 1)
			for x: float in [-1.0, 1.0]:
				for z: float in [-0.55, 0.55]: m.box(v(x, 0.36, z), v(0.08, 0.72, 0.08), Color("5e4430"), 1)
			var n := int(o.get("n", 0))
			for i in 9:
				for j in 5:
					var gap: int = {v(0, 0, 0): 0, v(4, 4, 0): 1, v(3, 2, 0): 2, v(6, 3, 0): 3}.get(v(i, j, 0), -1)
					if gap < n: m.box(v(-0.8 + i * 0.2, 0.778, -0.4 + j * 0.2), v(0.192, 0.014, 0.192), Color("8cc0e4").lightened((i * 5 + j * 3) % 4 * 0.05))
			if n < 3:
				for i in 7: m.at(v(0.98 + (i % 2) * 0.06, 0.78, -0.5 + i * 0.16), v(0, i * 50, 0)).box(v(0, 0, 0), v(0.08, 0.014, 0.08), Color("8cc0e4").lightened(i % 3 * 0.06)).at()
		"hs_in_desk": # a typewriter, and what he's had back
			m.size = v(1.7, 1.05, 0.75)
			m.box(v(0, 0.74, 0), v(1.7, 0.06, 0.75), Color("6a4a34"), 1).box(v(-0.58, 0.36, 0), v(0.46, 0.7, 0.66), Color("5e402c"), 1).box(v(0.78, 0.36, 0), v(0.07, 0.72, 0.66), Color("5e402c"), 1)
			m.soft(v(0, 0.86, -0.02), v(0.46, 0.17, 0.4), 0.05, Color("4a6a5a"), 0, 0, 4, 8)
			m.at(v(0, 0.97, -0.12), v(0, 0, 90)).cyl(v(0, -0.27, 0), 0.04, 0.04, 0.54, INK, 0, 0, 8).at().at(v(0, 1.08, -0.15), v(-14, 0, 0)).box(v(0, 0, 0), v(0.28, 0.26, 0.008), Color("f4f0e4")).at()
			for i in 3: m.box(v(0, 0.945 - i * 0.022, 0.06 + i * 0.05), v(0.36, 0.014, 0.03), Color("e4dcc4"))
			var n := int(o.get("n", 0))
			for i in 2 + n * 2: m.at(v(-0.58 + (i % 3) * 0.02, 0.78 + i * 0.016, 0.05), v(0, i * 17 % 30 - 15, 0)).box(v(0, 0, 0), v(0.3, 0.014, 0.2), Color("f0e8d4").darkened(i % 2 * 0.08)).at()
			if n > 3: m.at(v(0.52, 0.92, -0.1), v(-10, 0, 0)).box(v(0, 0, 0), v(0.34, 0.28, 0.03), Color("c8a050")).box(v(0, 0, 0.017), v(0.28, 0.22, 0.006), Color("f8f4e8")).say(v(0, 0, 0.022), v(0, 0, 0), "So is mine.", 0.055, INK, "hand").at()
		"hs_in_cans":
			m.size = v(1.1, 0.7, 0.8)
			for i in 9: m.cyl(v(-0.36 + (i % 3) * 0.34 + (0.1 if i > 5 else 0.0), 0.28 if i > 5 else 0.0, 0.18 if i < 3 or i > 5 else -0.2), 0.14, 0.14, 0.27, Color("a8acb0"), 0, 0, 10).cyl(v(-0.36 + (i % 3) * 0.34 + (0.1 if i > 5 else 0.0), 0.55 if i > 5 else 0.27, 0.18 if i < 3 or i > 5 else -0.2), 0.12, 0.12, 0.012, [Color("c89a64"), Color("86987a"), Color("a894a8"), Color("e4d08a"), Color("7c9aa4")][i % 5], 0, 0, 10)
		"hs_in_wall": # one color, up to the edge of something
			m.size = Vector3.ZERO
			m.box(v(-0.2, 1.3, 0.012), v(3.4, 2.4, 0.02), Color(o.get("c", "b8a88c")))
			for i in 6: m.box(v(-1.9 + i * 0.68, 0.22 + (i * 5 % 3) * 0.08, 0.016), v(0.5, 0.3, 0.02), Color(o.get("c", "b8a88c")).darkened(0.03 * (i % 3)))
			m.box(v(1.78, 1.25, 0.02), v(0.4, 2.3, 0.02), Color("e6dcc0"))
			if o.get("marks", false):
				for i in 8: m.box(v(1.72, 0.85 + i * 0.16, 0.034), v(0.2, 0.014, 0.006), Color("5a5048")).say(v(1.9, 0.85 + i * 0.16, 0.036), v(0, 0, 0), str(i + 3), 0.09, Color("5a5048"), "hand")
		"hs_in_tank": # and the owner
			m.size = v(1.8, 1.5, 0.7)
			m.box(v(0, 0.36, 0), v(1.8, 0.72, 0.68), Color("4e3a2c"), 1).box(v(0, 0.75, 0), v(1.6, 0.06, 0.6), INK).box(v(0, 1.42, 0), v(1.6, 0.07, 0.6), INK)
			m.box(v(0, 1.08, -0.1), v(1.52, 0.62, 0.3), Color("3a8aa8"), 0, 0.35)
			for x: float in [-0.77, 0.77]: m.box(v(x, 1.08, 0.24), v(0.04, 0.62, 0.04), INK)
			m.box(v(0, 0.8, 0.12), v(1.5, 0.06, 0.24), Color("d8b880"), 12).box(v(0.42, 0.94, 0.1), v(0.24, 0.24, 0.14), Color("a8a0a0"), 2).box(v(0.42, 0.88, 0.175), v(0.08, 0.13, 0.01), INK)
			for x: float in [0.33, 0.42, 0.51]: m.box(v(x, 1.08, 0.1), v(0.05, 0.06, 0.12), Color("a8a0a0"), 2)
			for i in 4: m.bar(v(-0.62 + i * 0.09, 0.82, 0.1), v(-0.6 + i * 0.09 + (i % 2) * 0.05, 1.12 + (i % 3) * 0.08, 0.1), 0.018, Color("4a9a5a"), 6, 0, 4, 0.004)
			m.ball(v(-0.08, 1.14, 0.16), v(0.14, 0.09, 0.055), Color("f08a30"), 0, 0.15, 5, 8).tri(v(-0.2, 1.14, 0.16), v(-0.34, 1.24, 0.16), v(-0.34, 1.04, 0.16), v(0, 0, 1), v(0, 0, 1), v(0, 0, 1), Color("f0a040"), Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2(0, 0.15))
			m.ball(v(-0.0, 1.16, 0.205), v(0.022, 0.022, 0.014), INK, 0, 0, 3, 5).box(v(0, 0.55, 0.345), v(0.62, 0.12, 0.01), Color("c8a850")).say(v(0, 0.55, 0.352), v(0, 0, 0), "MR. PRENTISS", 0.075, INK)
		"hs_in_suitcase": # with less in it every time, on a low table
			m.size = v(1.2, 0.8, 0.7)
			m.box(v(0, 0.4, 0), v(1.2, 0.06, 0.7), Color("7a5a3c"), 1)
			for x: float in [-0.52, 0.52]: m.box(v(x, 0.19, 0), v(0.07, 0.38, 0.6), Color("5e4430"), 1)
			var c := Color("4a6a80")
			m.box(v(0, 0.53, 0), v(0.92, 0.2, 0.56), c)
			if o.get("shut", false): m.box(v(0, 0.67, 0), v(0.92, 0.08, 0.56), c.lightened(0.08)).box(v(0, 0.6, 0.3), v(0.22, 0.05, 0.04), INK).box(v(0.3, 0.72, 0.1), v(0.18, 0.008, 0.1), Color("f0e8d4"))
			else:
				m.at(v(0, 0.63, -0.28), v(-14, 0, 0)).box(v(0, 0.26, 0), v(0.92, 0.52, 0.07), c.lightened(0.08)).box(v(0, 0.26, 0.04), v(0.82, 0.42, 0.01), Color("d8c8a8")).at()
				m.box(v(0, 0.632, 0), v(0.84, 0.012, 0.48), Color("d8c8a8").darkened(0.2))
				for i in int(o.get("left", 3)): m.soft(v(-0.27 + i * 0.27, 0.68, 0), v(0.25, 0.12, 0.4), 0.04, [Color("c86a4a"), Color("d8b860"), Color("6a8a6a")][i], 16, 0, 4, 6)
		"hs_in_lift": # the buttons, and the hand that says which floor it is
			m.size = v(1.5, 1.2, 0.3)
			var brass := Color("c8a04a")
			m.box(v(0, 1.05, 0), v(1.5, 2.1, 0.12), Color("5a2e28"), 1).box(v(0, 1.0, 0.07), v(0.62, 1.1, 0.03), brass)
			for i in 5: m.at(v(-0.14, 0.62 + i * 0.19, 0.085), v(90, 0, 0)).cyl(v(0, 0, 0), 0.05, 0.05, 0.025, Color("fff0c0") if i <= int(o.get("at", 0)) else Color("7a6a50"), 0, 0.6 if i <= int(o.get("at", 0)) else 0.0, 8).at().say(v(0.1, 0.62 + i * 0.19, 0.09), v(0, 0, 0), ["1", "2", "3", "4", "R"][i], 0.12, INK)
			for i in 9: m.at(v(-cos(PI * i / 8.0) * 0.42, 1.72 + sin(PI * i / 8.0) * 0.26, 0.075), v(0, 0, 0)).box(v(0, 0, 0), v(0.17, 0.05, 0.02), brass).at()
			var a := PI * int(o.get("at", 0)) / 4.0
			m.bar(v(0, 1.72, 0.1), v(-cos(a) * 0.36, 1.72 + sin(a) * 0.22, 0.1), 0.02, Color("f0ece0"), 0, 0, 5).ball(v(0, 1.72, 0.1), v(0.05, 0.05, 0.03), brass, 0, 0, 4, 6)
		"hs_in_stars": # foil, on the wall and as high as he could reach
			m.size = Vector3.ZERO
			for i in 16:
				var at := v(-3.6 + i * 0.5, 2.0 + (i * 7 % 5) * 0.1, 0.02)
				if absf(at.x) < 1.3 and i % 2: at.y = 2.42
				for t: float in [0.0, 45.0]: m.at(at, v(0, 0, t)).box(v(0, 0, 0), v(0.09, 0.09, 0.012), Color("fff4c0"), 0, 0.8).at()
		"hs_in_vitrine": # an ordinary day, under glass
			m.size = v(2.2, 1.0, 0.8)
			m.box(v(0, 0.42, 0), v(2.2, 0.84, 0.8), Color("5a4634"), 1).box(v(0, 0.86, 0), v(2.1, 0.03, 0.7), Color("7a2e38"))
			for x: float in [-1.07, 1.07]:
				for z: float in [-0.37, 0.37]: m.box(v(x, 0.97, z), v(0.04, 0.24, 0.04), Color("c8a04a"))
			for z: float in [-0.37, 0.37]: m.box(v(0, 1.09, z), v(2.18, 0.03, 0.04), Color("c8a04a"))
			m.box(v(-0.75, 0.885, 0), v(0.12, 0.01, 0.42), Color("f4f0e4")).box(v(-0.3, 0.885, 0), v(0.26, 0.014, 0.18), Color("d8b878")).box(v(0.2, 0.885, 0), v(0.42, 0.02, 0.5), Color("dcd8cc")).box(v(0.2, 0.897, -0.12), v(0.34, 0.006, 0.08), INK)
			for x: float in [-0.75, -0.3, 0.2, 0.75]: m.box(v(x, 0.885, 0.29), v(0.22, 0.012, 0.07), WHITE_CARD)
			match int(o.get("new", 0)):
				1: m.bar(v(0.6, 0.91, 0.05), v(0.92, 0.91, -0.08), 0.022, Color("e8b830"), 0, 0, 6)
				2: m.box(v(0.75, 0.885, 0), v(0.28, 0.012, 0.14), Color("8ab0a0"))
				3: m.cyl(v(0.75, 0.875, 0), 0.07, 0.07, 0.025, Color("3a342e"), 0, 0, 10)
			m.box(v(0, 0.5, 0.405), v(1.0, 0.2, 0.01), Color("c8a04a")).say(v(0, 0.5, 0.415), v(0, 0, 0), "A WEDNESDAY", 0.12, INK)
		"hs_in_map": # the house, and what it's doing in there
			m.size = Vector3.ZERO
			var up := int(o.get("up", 0))
			m.box(v(0, 1.5, 0.02), v(2.6, 1.5, 0.04), Color("6a4a30"), 1).box(v(0, 1.5, 0.04), v(2.48, 1.38, 0.02), Color("7ab08a"))
			m.box(v(0, 1.45, 0.055), v(1.5, 0.95, 0.012), Color("f0e8d4")).box(v(-0.05, 1.45, 0.063), v(0.025, 0.95, 0.008), INK).box(v(0.35, 1.4, 0.063), v(0.8, 0.025, 0.008), INK)
			if up > 0: m.ball(v(-0.45, 1.45, 0.08), v(0.18, 0.08, 0.02), Color("9ab0c8"), 0, 0, 4, 8).ball(v(-0.38, 1.52, 0.08), v(0.1, 0.08, 0.02), Color("9ab0c8"), 0, 0, 4, 8)
			if up > 1: m.ball(v(0.32, 1.66, 0.08), v(0.12, 0.12, 0.02), Color("f0a030"), 0, 0.2, 4, 10)
			if up > 2: m.ball(v(0.35, 1.16, 0.08), v(0.16, 0.07, 0.02), Color("6a7080"), 0, 0, 4, 8)
			if up > 3: m.at(v(1.0, 2.0, 0.08), v(0, 0, 9)).ball(v(0, 0, 0), v(0.16, 0.16, 0.02), Color("ffd040"), 0, 0.5, 4, 10).at().say(v(0, 0.87, 0.075), v(0, 0, 0), "TOMORROW: SOME", 0.12, INK, "hand")
		"hs_in_fern": # as tall as he is, and it's got plans
			var s: float = o.get("s", 1.0)
			m.size = v(0.8 * s, 1.6 * s, 0.8 * s)
			m.cyl(v(0, 0, 0), 0.16 * s, 0.22 * s, 0.32 * s, Color(o.get("pot", "a5603f")))
			var g := Color(o.get("c", "4f7a43"))
			for i in 16:
				var a := i * 2.4
				var out := (0.25 + (i % 4) * 0.16) * s
				var up := (1.55 - (i % 4) * 0.28) * s
				var tip := v(cos(a) * out * 1.5, up, sin(a) * out * 1.5)
				m.bar(v(0, 0.3 * s, 0), tip * v(0.55, 1, 0.55), 0.018 * s, g.darkened(0.25), 0, 0, 4)
				m.at(tip * v(0.8, 0.97, 0.8), v(0, -rad_to_deg(a), -35)).ball(v(0, 0, 0), v(0.3 * s, 0.022, 0.13 * s), g.lightened((i % 3) * 0.08), 0, 0.0, 4, 8).at()
			if o.has("bloom"):
				for i in 4: m.ball(v(cos(i * 1.7) * 0.3 * s, (1.2 + i * 0.1) * s, sin(i * 1.7) * 0.3 * s + 0.1), v(0.08, 0.07, 0.08), Color(o.bloom))
		"hs_in_lectern": # a book on a stand
			m.size = v(0.5, 1.15, 0.45)
			m.box(v(0, 0.03, 0), v(0.46, 0.06, 0.4), Color("5a3a28"), 1).box(v(0, 0.5, 0), v(0.14, 0.95, 0.12), Color("6a4632"), 1)
			m.at(v(0, 1.0, 0), v(-22, 180, 0)).box(v(0, 0, 0), v(0.56, 0.04, 0.42), Color("6a4632"), 1).box(v(-0.12, 0.035, 0), v(0.23, 0.03, 0.32), Color("f0e8d4")).box(v(0.12, 0.035, 0), v(0.23, 0.03, 0.32), Color("ece2cc")).box(v(0, 0.02, 0), v(0.5, 0.02, 0.35), Color("7a2a2e")).at()
		"hs_in_vine": # along the top of a wall
			m.size = Vector3.ZERO
			var n := int(o.get("n", 6))
			for i in n:
				var x := (i - (n - 1) / 2.0) * 0.5
				var low := 1.5 + sin(i * 2.1) * 0.45
				m.bar(v(x, 2.5, 0.05), v(x + 0.06, low, 0.07), 0.014, Color("4a6a38"), 0, 0, 5)
				for j in 5: m.ball(v(x + (0.07 if j % 2 else -0.06), lerpf(2.45, low, j / 4.0), 0.09), v(0.08, 0.06, 0.03), Color("5a8a48").lightened((j + i) % 3 * 0.07), 0, 0, 3, 6)
		"hs_in_fruit": # and a bowl of it on a table
			m.size = v(1.4, 0.78, 0.8)
			m.box(v(0, 0.75, 0), v(1.4, 0.06, 0.8), Color("d8cdb8"), 1)
			for x: float in [-0.62, 0.62]:
				for z: float in [-0.32, 0.32]: m.box(v(x, 0.37, z), v(0.06, 0.74, 0.06), Color("c8bca4"))
			m.cyl(v(0, 0.78, 0), 0.1, 0.24, 0.1, Color("f0f0ec"))
			for i in 6: m.ball(v(sin(i * 1.05) * 0.13 * (i % 3), 0.9 + (0.07 if i % 3 == 0 else 0.0), cos(i * 1.05) * 0.13), v(0.075, 0.075, 0.075), Color(["e03a2a", "f0a020", "7ac040", "e03a2a", "f0d020", "f0a020"][i]), 0, 0.08)
		"hs_in_easel": # the price
			m.size = v(0.8, 1.5, 0.4)
			for x: float in [-0.3, 0.3]: m.bar(v(x, 0, 0.12), v(x * 0.4, 1.6, -0.05), 0.025, Color("8a6a44"))
			m.at(v(0, 1.0, 0.08), v(-8, 0, 0)).box(v(0, 0, 0), v(0.8, 0.62, 0.03), Color("f4f0e8")).say(v(0, 0.1, 0.02), v(0, 0, 0), "LIVE HERE!", 0.13, Color("c8384a")).say(v(0, -0.14, 0.02), v(0, 0, 0), "(NOT YET)", 0.09, INK).at()
		"hs_in_soundbench":
			m.size = v(1.8, 1.1, 0.7)
			m.box(v(0, 0.75, 0), v(1.8, 0.06, 0.7), Color("8a6a48"), 1)
			for x: float in [-0.82, 0.82]: m.box(v(x, 0.37, 0), v(0.07, 0.74, 0.6), Color("6a4e34"), 1)
			for x: float in [-0.68, -0.48]: m.ball(v(x, 0.84, 0.12), v(0.09, 0.07, 0.09), Color("6a4a30"), 6) # a horse
			m.box(v(-0.05, 1.0, -0.2), v(0.5, 0.44, 0.015), Props.STEEL.lightened(0.15)) # thunder
			m.box(v(0.0, 0.83, 0.18), v(0.26, 0.1, 0.18), Color("b0503a")) # and a door
			m.cyl(v(0.42, 0.78, 0.05), 0.07, 0.07, 0.2, Color("e0b84a")).soft(v(0.68, 0.84, 0.1), v(0.26, 0.12, 0.2), 0.05, Color("6a9a5a"))
			m.bar(v(0.72, 0.78, -0.2), v(0.72, 1.3, -0.1), 0.015, INK).ball(v(0.72, 1.34, -0.06), v(0.06, 0.08, 0.06), Color("4a4a52"))
		"hs_in_light": # the one that says when to be quiet
			m.size = v(0.8, 2.2, 0.1)
			m.box(v(0, 1.95, 0.03), v(0.84, 0.3, 0.08), Color("5a1a18"), 0, 0.5).say(v(0, 1.95, 0.08), v(0, 0, 0), "ON AIR", 0.16, Color("ffd8c0"))
		"hs_in_ball":
			var r: float = o.get("r", 0.3)
			m.size = v(r * 1.7, r * 2, r * 1.7)
			m.ball(v(0, r, 0), v(r, r, r), Color("b89058"), 0, 0.0, 12, 20)
			for i in 22:
				var turn := v(i * 47.0, i * 71.0, i * 29.0)
				var c := Color(["c84a3a", "d8b04a", "4a7aa8", "5a8a52", "d0a878", "a85a8a", "d8804a"][i % 7])
				var b := Basis.from_euler(turn * PI / 180.0)
				for j in 18:
					var a := b * v(cos(j * TAU / 18), sin(j * TAU / 18), 0) * r
					var z := b * v(cos((j + 1) * TAU / 18), sin((j + 1) * TAU / 18), 0) * r
					m.bar(v(0, r, 0) + a, v(0, r, 0) + z, 0.012 + r * 0.02, c, 0, 0, 5)
		"hs_in_chart": # how it's coming along
			m.size = v(1.0, 2.0, 0.05)
			m.box(v(0, 1.5, 0.01), v(1.0, 0.8, 0.02), Color("f0e8d4")).say(v(0, 1.8, 0.025), v(0, 0, 0), "THE BALL", 0.1, INK, "hand")
			for i in 7: m.box(v(-0.38 + i * 0.125, 1.16 + i * i * 0.0055 + 0.05, 0.024), v(0.08, 0.1 + i * i * 0.011, 0.006), Color("c84a3a"))
		_: return false
	return true

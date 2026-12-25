class_name NoodleProps
extends RefCounted
## What's on Noodle Street and Pickle Street: a noodle and a balloon that show from the next street, a dog in fifteen pieces, and the rest.

const ORANGE := Color("e8742a")
const BRASS := Color("d0a848")
const STEEL := Color("b4bcc0")
const WOOD := Color("7a5a3c")
const GREEN := Color("6f9a3c")
const PASTA := Color("e8c878")
const INKY := Color("26222a")
const WHITE := Color("efe9d8")
const LAMPS := ["ffb83a", "f0603a", "6ac84a", "4a9cf0", "f068b0"]


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


## The cord, a hand's breadth at a time: a smooth line through Noodle.CORD, with a bit of a wander in it.
static func line(from: int, to: int) -> PackedVector3Array:
	var l := PackedVector3Array()
	var q: Array = Noodle.CORD
	var at := func(i: int) -> Vector2: return Vector2(q[clampi(i, 0, q.size() - 1)][0], q[clampi(i, 0, q.size() - 1)][1])
	for i in range(from, mini(to, q.size()) - 1):
		var a: Vector2 = at.call(i)
		var b: Vector2 = at.call(i + 1)
		var n := maxi(2, ceili(a.distance_to(b) / 0.55))
		for k in n:
			var c: Vector2 = a.cubic_interpolate(b, at.call(i - 1), at.call(i + 2), k / float(n))
			l.append(v(c.x, 0.05, c.y + sin(c.x * 2.1) * 0.12))
	var e: Vector2 = at.call(mini(to, q.size()) - 1)
	l.append(v(e.x, 0.05, e.y + sin(e.x * 2.1) * 0.12))
	return l


static func ring(m: Kit.Mesher, p: Vector3, r: float, thick: float, c: Color, glow := 0.0, tilt := Vector3.ZERO, n := 16, sides := 4) -> void:
	m.at(p, tilt)
	for i in n:
		var a := i * TAU / n
		var b := (i + 1) * TAU / n
		m.bar(v(cos(a) * r, 0, sin(a) * r), v(cos(b) * r, 0, sin(b) * r), thick, c, 0, glow, sides)
	m.at()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("nk_"): return false
	m.size = v(0, 0, 0)
	match kind:
		"nk_mark": pass # somewhere to stand, for something that's drawn with the rest
		"nk_noodle":
			var on := int(o.get("lit", 0))
			m.size = v(6.0, 13.0, 6.0)
			m.cyl(v(0, 0, 0), 2.5, 3.1, 0.85, WHITE, 0, 0, 24).cyl(v(0, 0.85, 0), 2.85, 2.85, 0.02, Color("b8402a"), 12, 0, 24)
			ring(m, v(0, 0.82, 0), 3.05, 0.1, Color("4a7a9a"), 0, Vector3.ZERO, 20, 3)
			for i in 5: ring(m, v(cos(i * 1.3) * 1.1, 0.92 + i * 0.03, sin(i * 1.3) * 1.1), 0.9 + (i % 3) * 0.25, 0.13, PASTA.darkened((i % 2) * 0.06), 0, v(4 * (i % 2), 0, 5), 11, 3)
			for q: Array in [[1.7, -1.1], [-1.5, 1.3]]: m.ball(v(q[0], 1.05, q[1]), v(0.5, 0.45, 0.5), Color("7a4228"), 12, 0, 5, 9)
			# the fork
			m.bar(v(0, 0.6, 0), v(0, 8.2, 0), 0.24, STEEL, 0, 0.05, 10, 0.19).soft(v(0, 8.7, 0), v(2.0, 1.4, 0.36), 0.17, STEEL, 0, 0.05)
			for i in 4: m.bar(v(-0.81 + i * 0.54, 9.2, 0), v(-0.81 + i * 0.54, 12.9, 0.2), 0.14, STEEL, 0, 0.05, 7, 0.05)
			# round, and round, and round
			var last := Vector3.ZERO
			for i in 67: # eleven to a turn
				var a := i * TAU / 11
				var up := i / 66.0
				var r := 1.15 + sin(up * PI) * 0.75 + sin(i * 0.9) * 0.08
				var at := v(cos(a) * r, 9.35 + up * 2.3 + sin(i * 0.55) * 0.12, sin(a) * r * 0.8)
				if i > 0: m.bar(last, at, 0.21, PASTA.darkened((i / 11 % 2) * 0.07), 0, 0.22 if on else 0.02, 4)
				if i % 5 == 2: m.ball(at + v(cos(a), 0.1, sin(a) * 0.8) * 0.2, v(0.12, 0.12, 0.12), Color(LAMPS[i % 5 if i % 2 else (i / 5) % 5]) if on else Color("6a665e"), 0, 0.85 if on else 0.0, 3, 6)
				last = at
			# and the end of it, which comes all the way down
			var was := v(1.2, 9.4, 0.4)
			for i in 14:
				var at := v(1.45 + sin(i * 1.14) * 0.28, 9.0 - i * 0.6, 0.5 + cos(i * 0.86) * 0.2)
				m.bar(was, at, 0.15, PASTA, 0, 0.22 if on else 0.02, 4)
				if i % 3 == 1: m.ball(at + v(0.16, 0, 0.12), v(0.11, 0.11, 0.11), Color(LAMPS[i % 5]) if on else Color("6a665e"), 0, 0.85 if on else 0.0, 3, 6)
				was = at
			m.ball(v(-0.1, 12.0, 0.1), v(0.95, 0.85, 0.9), Color("7a4228"), 12, 0, 6, 10)
			if on: m.light(v(0, 8.0, 3.4), Color("ffd08a"), 4.0, 16.0)
		"nk_cord":
			var on := int(o.get("lit", 0))
			var l := line(o.from, o.to)
			for i in l.size() - 1: m.bar(l[i], l[i + 1], 0.045, ORANGE, 0, 0.12, 3)
			for i in range(2, l.size() - 1, 4):
				var c := Color(LAMPS[(i / 4 + int(o.from)) % 5])
				var side := 0.12 if i % 8 < 4 else -0.12
				m.bar(l[i], l[i] + v(0, 0.1, side), 0.03, INKY, 0, 0, 5).ball(l[i] + v(0, 0.17, side), v(0.085, 0.1, 0.085), c if on else c.darkened(0.45).lerp(Color("6a665e"), 0.5), 0, 0.85 if on else 0.0, 3, 6)
		"nk_gnome":
			m.size = v(0.5, 0.9, 0.5)
			m.at(v(0, 0, 0), Vector3.ZERO, Vector3.ONE * 1.35)
			Props.build("gnome", m, {"c": "4a8a6a"})
			m.at()
			m.size = v(0.5, 0.9, 0.5)
			if int(o.get("n", 0)) == 0:
				for i in 6: ring(m, v(0, 0.08 + i * 0.1, 0), 0.25 - i * 0.01, 0.035, ORANGE, 0.12, v(6 * (i % 2), 0, 5 - i % 3 * 5), 10, 3)
		"nk_bow":
			Props.build("bench", m, {})
			if int(o.get("n", 0)) == 0:
				for x: float in [-0.08, 0.08]:
					m.bar(v(x, 0.5, 0.26), v(x, 0.5, -0.2), 0.04, ORANGE, 0, 0.12).bar(v(x, 0.5, -0.2), v(x, 0.92, -0.22), 0.04, ORANGE, 0, 0.12).bar(v(x, 0.92, -0.22), v(x, 0.92, -0.32), 0.04, ORANGE, 0, 0.12).bar(v(x, 0.92, -0.32), v(x, 0.1, -0.32), 0.04, ORANGE, 0, 0.12).bar(v(x, 0.5, 0.26), v(x, 0.1, 0.26), 0.04, ORANGE, 0, 0.12)
				for x: float in [-1.0, 1.0]:
					var was := v(0, 0.58, 0.1)
					for i in 10:
						var a := (i + 1) * TAU / 10
						var at := v(x * (0.3 - cos(a) * 0.3), 0.58 + absf(sin(a * 0.5)) * 0.12, 0.1 + sin(a) * 0.17)
						m.bar(was, at, 0.045, ORANGE, 0, 0.12, 6)
						was = at
					m.bar(v(0, 0.58, 0.1), v(x * 0.34, 0.5, 0.36), 0.045, ORANGE, 0, 0.12)
				m.ball(v(0, 0.6, 0.1), v(0.09, 0.08, 0.09), ORANGE, 0, 0.12)
		"nk_plug":
			m.size = v(0.35, 1.0, 0.35)
			m.box(v(0, 0.45, 0), v(0.14, 0.9, 0.14), WOOD, 1).soft(v(0, 0.72, 0.1), v(0.32, 0.4, 0.12), 0.04, STEEL)
			for y: float in [0.63, 0.81]: m.box(v(0, y, 0.165), v(0.18, 0.12, 0.02), WHITE)
			if int(o.get("in", 0)):
				m.box(v(0, 0.63, 0.22), v(0.13, 0.13, 0.12), ORANGE, 0, 0.15).bar(v(0, 0.6, 0.27), v(0.25, 0.06, 0.34), 0.04, ORANGE, 0, 0.12).bar(v(0.25, 0.06, 0.34), v(0.7, 0.05, 0.0), 0.04, ORANGE, 0, 0.12).ball(v(0, 0.98, 0), v(0.07, 0.07, 0.07), Color("8aff8a"), 0, 2.0)
			else: m.bar(v(0.7, 0.05, 0.0), v(0.42, 0.08, 0.26), 0.04, ORANGE, 0, 0.12).box(v(0.36, 0.1, 0.32), v(0.16, 0.13, 0.13), ORANGE, 0, 0.15).box(v(0.26, 0.1, 0.32), v(0.08, 0.02, 0.07), BRASS)
		"nk_hop":
			for i in 21:
				var x := -9.0 + i * 0.9
				var c := Color(["e8e4d8", "e8a8b8", "a8c8e0"][i % 3])
				var two := i % 3 == 2
				for z: float in ([-0.32, 0.32] if two else [0.0]):
					var w := 0.6 if two else 0.7
					for q: Array in [[0.0, w / 2, 0.84, 0.04], [0.0, -w / 2, 0.84, 0.04], [0.42, 0.0, 0.04, w], [-0.42, 0.0, 0.04, w]]: m.box(v(x + q[0], 0.008, z + q[1]), v(q[2], 0.012, q[3]), c)
				if i % 2 == 0 or i == 20: m.say(v(x, 0.03, -0.32 if two else 0.0), v(-90, 0, 0), str(191 + i), 0.36, c, "hand")
			m.say(v(9.55, 0.03, 0), v(-90, 0, 0), "KEEP GOING", 0.2, WHITE, "hand")
		"nk_house":
			m.size = v(5.0, 1.0, 1.0)
			m.box(v(0, 0.36, 0), v(4.8, 0.72, 0.9), Color("a8402e"), 9).gable(v(0, 0.72, 0), v(5.1, 0.45, 1.15), Color("4a4a4e"), 3, Color("a8402e"))
			m.box(v(-1.95, 0.27, 0.455), v(0.42, 0.5, 0.02), INKY).box(v(0.2, 0.42, 0.455), v(0.5, 0.3, 0.02), Color("ffd890"), 0, 0.7).box(v(0.2, 0.42, 0.47), v(0.04, 0.3, 0.02), WHITE)
			m.say(v(-0.95, 0.44, 0.47), v(0, 0, 0), "LASAGNA", 0.17, WHITE).say(v(1.45, 0.44, 0.47), v(0, 0, 0), "LASAGNA", 0.17, WHITE)
		"nk_scarf":
			for i in 30: # down over the front of the fence, and a little of it over the back
				var c := Color(["c8483a", "e8b84a", "4a8a8a", "e8e0cc", "7a5a9a"][i % 5])
				var x := -7.25 + i * 0.5
				var low := 0.24 + sin(i * 0.8) * 0.06
				m.box(v(x, 0.98, 0.0), v(0.5, 0.05, 0.2), c, 15).box(v(x, 0.98 - low, 0.09), v(0.5, low * 2, 0.04), c, 15)
			for x: float in [0.0, 0.14]: m.bar(v(7.7 - x, 0.6, 0.12), v(7.5 + x, 1.15, 0.16), 0.02, BRASS)
			m.ball(v(8.0, 0.18, 0.3), v(0.18, 0.17, 0.18), Color("c8483a"), 15)
		"nk_bench":
			m.size = v(8.4, 0.85, 0.55)
			for i in 3: m.box(v(0, 0.45, -0.12 + i * 0.16), v(8.4, 0.04, 0.12), Color("a07a4e"), 1)
			for i in 2: m.box(v(0, 0.65 + i * 0.17, -0.24), v(8.4, 0.12, 0.04), Color("a07a4e"), 1)
			for i in 6:
				m.box(v(-4.0 + i * 1.6, 0.22, 0.0), v(0.06, 0.45, 0.45), Color("3c4245")).box(v(-4.0 + i * 1.6, 0.65, -0.27), v(0.06, 0.45, 0.04), Color("3c4245"))
			m.box(v(0, 0.82, -0.21), v(0.5, 0.09, 0.02), BRASS, 0, 0.1)
		"nk_snail":
			m.size = v(0.3, 0.3, 0.3)
			m.soft(v(0, 0.05, 0.02), v(0.13, 0.09, 0.42), 0.045, Color("b8a078")).ball(v(0, 0.17, -0.04), v(0.08, 0.14, 0.14), Color("a8683a")).ball(v(0, 0.17, -0.04), v(0.09, 0.07, 0.07), Color("d8a868"))
			for x: float in [-0.03, 0.03]: m.bar(v(x, 0.08, 0.2), v(x * 2, 0.2, 0.25), 0.01, Color("b8a078")).ball(v(x * 2, 0.2, 0.25), v(0.018, 0.018, 0.018), INKY)
			m.box(v(0, 0.36, -0.04), v(0.09, 0.13, 0.09), WHITE).box(v(0, 0.36, -0.04), v(0.095, 0.04, 0.095), Color("4a7ab0"))
		"nk_pickle":
			var c := GREEN
			for q: Array in [[-1.9, 0.42, 1.55, 1.12], [-0.7, 0.1, 1.75, 1.32], [0.7, 0.1, 1.75, 1.32], [1.9, 0.42, 1.55, 1.12]]: m.ball(v(q[0], q[1], 0), v(q[2], q[3], q[3]), c, 0, 0.16, 6, 12)
			for i in 26: # warts
				var a := i * 2.4
				var x := -2.6 + (i * 0.618 - floorf(i * 0.618)) * 5.2
				if cos(a) > 0.55 and absf(x) < 1.6: continue # not on his face
				var r := 1.28 - x * x * 0.05
				m.ball(v(x, 0.1 + x * x * 0.08 + sin(a) * r, cos(a) * r), v(0.15, 0.15, 0.15), c.lightened(0.1), 0, 0.16, 3, 5)
			m.cyl(v(0, -1.5, 0), 0.12, 0.2, 0.3, Color("5a7a30"))
			for x: float in [-0.62, 0.62]:
				m.ball(v(x, 0.5, 1.14), v(0.34, 0.42, 0.2), WHITE, 0, 0.35).ball(v(x * 0.9, 0.44, 1.31), v(0.16, 0.22, 0.09), INKY).ball(v(x * 0.9 + 0.05, 0.54, 1.39), v(0.05, 0.06, 0.03), WHITE, 0, 0.8)
				m.ball(v(x * 2.0, -0.12, 1.16), v(0.24, 0.15, 0.1), Color("e88a7a"), 0, 0.2)
			for i in 10:
				var a := PI + 0.35 + i * (PI - 0.7) / 10
				var b := PI + 0.35 + (i + 1) * (PI - 0.7) / 10
				m.bar(v(cos(a) * 0.72, 0.05 + sin(a) * 0.55, 1.4 + sin(a) * 0.08), v(cos(b) * 0.72, 0.05 + sin(b) * 0.55, 1.4 + sin(b) * 0.08), 0.07, INKY, 0, 0, 6)
			# the back of him
			m.at(v(0.9, 0.35, -1.3), v(8, 180, 12)).box(v(0, 0, 0), v(0.9, 0.8, 0.1), Color("a8583a"), 16).at()
			m.say(v(-0.6, 0.15, -1.46), v(0, 180, 0), "THIS SIDE\nBACK", 0.42, WHITE)
			m.light(v(0, -2.2, 0), Color("c8ff9a"), 2.2, 13.0)
		"nk_crank":
			m.size = v(1.4, 1.2, 1.1)
			m.box(v(0, 0.12, 0), v(1.7, 0.24, 1.3), WOOD, 1)
			for x: float in [-0.55, 0.55]: m.box(v(x, 0.62, 0), v(0.12, 0.9, 0.5), WOOD.darkened(0.15), 1)
			m.at(v(-0.55, 0.8, 0), v(0, 0, -90)).cyl(v(0, 0, 0), 0.24, 0.24, 1.1, Color("c8b48a"), 15).at()
			for i in 6: m.at(v(-0.42 + i * 0.16, 0.8, 0), v(0, 0, 90)).cyl(v(0, -0.02, 0), 0.265, 0.265, 0.05, Color("a08a5a")).at()
			m.bar(v(0.6, 0.8, 0), v(0.8, 0.8, 0), 0.04, STEEL).bar(v(0.8, 0.8, 0), v(0.8, 1.12, 0.2), 0.04, STEEL).bar(v(0.8, 1.12, 0.2), v(1.05, 1.12, 0.2), 0.05, Color("a83a30"))
			m.bar(v(0, 0.95, 0), v(0, 11.3, 0), 0.04, Color("d8c89a"), 0, 0, 5)
			m.box(v(-0.72, 0.5, 0.28), v(0.02, 0.24, 0.3), WHITE)
		"nk_stand":
			m.size = v(0.8, 1.1, 0.5)
			for x: float in [-0.32, 0.32]: m.box(v(x, 0.45, 0), v(0.08, 0.9, 0.4), WOOD, 1)
			m.box(v(0, 0.92, 0), v(0.9, 0.06, 0.5), WOOD.lightened(0.1), 1)
			ring(m, v(0.12, 0.952, 0), 0.13, 0.012, Color("4a5a2a"), 0, Vector3.ZERO, 12)
			m.at(v(0, 0.6, 0.23), v(-8, 0, 0)).box(v(0, 0, 0), v(0.62, 0.46, 0.03), WHITE).say(v(0, 0.12, 0.02), v(0, 0, 0), "THE JAR", 0.13, INKY, "hand").at()
			for i in 4: m.box(v(-0.04 + (i % 2) * 0.05, 0.6 - i * 0.06, 0.255), v(0.4, 0.012, 0.01), Color("a83a30"))
		"nk_birds":
			m.size = v(3.8, 1.1, 0.5)
			for i in 5:
				var x := -1.7 + i * 0.85
				var c := Color("f08aa8").lightened((i % 2) * 0.06)
				var z := (i % 2) * 0.35 - 0.15
				if i == 3: # him
					m.ball(v(x, 0.32, z), v(0.17, 0.14, 0.25), c, 0, 0.1, 4, 7).bar(v(x, 0.3, z + 0.2), v(x, 0.03, z + 0.3), 0.04, c, 0, 0.1).bar(v(x - 0.05, 0.42, z), v(x - 0.08, 1.02, z), 0.014, INKY).bar(v(x + 0.05, 0.42, z), v(x + 0.1, 0.96, z + 0.06), 0.014, INKY).box(v(x - 0.08, 0.92, z + 0.03), v(0.2, 0.15, 0.015), WHITE)
					continue
				m.bar(v(x, 0, z), v(x, 0.55, z), 0.014, INKY).bar(v(x + 0.06, 0, z + 0.05), v(x + 0.02, 0.55, z), 0.014, INKY).ball(v(x, 0.62, z), v(0.15, 0.14, 0.25), c, 0, 0.1, 4, 7)
				m.bar(v(x, 0.66, z + 0.18), v(x, 0.84, z + 0.3), 0.045, c, 0, 0.1).bar(v(x, 0.84, z + 0.3), v(x, 1.0, z + 0.2), 0.04, c, 0, 0.1).ball(v(x, 1.03, z + 0.24), v(0.06, 0.06, 0.08), c, 0, 0.1, 4, 7).bar(v(x, 1.02, z + 0.3), v(x, 0.95, z + 0.38), 0.025, INKY)
		"nk_paint":
			m.box(v(0, 0.05, 0), v(4.0, 0.1, 2.8), Color("7a9ab0"), 1).box(v(0, 0.052, 0), v(0.8, 0.1, 0.8), Color("a08a62"), 1)
			m.cyl(v(0, 0.36, 0), 0.2, 0.2, 0.05, WOOD, 1)
			for i in 3: m.bar(v(cos(i * 2.1) * 0.2, 0.1, sin(i * 2.1) * 0.2), v(cos(i * 2.1) * 0.1, 0.38, sin(i * 2.1) * 0.1), 0.025, WOOD)
			for i in 6: m.ball(v(-1.75 + i * 0.27, 0.102, 0.35 + (i % 2) * 0.2 - i * 0.03), v(0.11, 0.008, 0.05), Color("5a7486"))
			m.cyl(v(0.62, 0.1, 0.2), 0.12, 0.13, 0.22, STEEL).cyl(v(0.62, 0.3, 0.2), 0.115, 0.115, 0.03, Color("7a9ab0")).bar(v(0.62, 0.32, 0.2), v(0.86, 0.5, 0.2), 0.02, WOOD)
			m.box(v(1.75, 0.45, 1.3), v(0.05, 0.9, 0.05), WOOD, 1).box(v(1.75, 0.8, 1.34), v(0.62, 0.34, 0.03), WHITE).say(v(1.75, 0.8, 1.36), v(0, 0, 0), "WET", 0.2, Color("a83a30"))
		"nk_mower":
			for i in 3: ring(m, v(0, 0.012, 0), 1.0 + i * 0.55, 0.02, Color("86a052"), 0, Vector3.ZERO, 20, 3)
			m.cyl(v(0, 0, 0), 2.35, 2.35, 0.015, Color("748f45"), 6, 0, 26)
			m.bar(v(0, 0, 0), v(0, 0.9, 0), 0.06, WOOD, 1)
			for i in 4: ring(m, v(0, 0.35 + i * 0.05, 0), 0.08, 0.02, Color("d8c89a"), 0, Vector3.ZERO, 6, 3)
			m.bar(v(0.08, 0.45, 0), v(0.85, 0.6, 0.35), 0.018, Color("d8c89a"))
			m.at(v(1.1, 0.0, 0.5), v(0, 25, 0)).soft(v(0, 0.22, 0.2), v(0.56, 0.22, 0.7), 0.06, Color("a83a30")).cyl(v(0, 0.32, 0.2), 0.14, 0.12, 0.14, INKY)
			for x: float in [-0.22, 0.22]: m.bar(v(x, 0.25, -0.1), v(x, 0.95, -0.6), 0.02, STEEL)
			m.bar(v(-0.22, 0.95, -0.6), v(0.22, 0.95, -0.6), 0.025, INKY)
			for x: float in [-0.29, 0.29]:
				for z: float in [-0.05, 0.45]: m.ball(v(x, 0.1, z), v(0.04, 0.1, 0.1), INKY, 0, 0, 4, 6)
			m.at()
		"nk_jar":
			m.size = v(0.6, 1.0, 0.6)
			m.box(v(0, 0.27, 0), v(0.6, 0.54, 0.55), WOOD, 1).box(v(0, 0.55, 0), v(0.66, 0.04, 0.6), WOOD.lightened(0.1), 1)
			m.cyl(v(0, 0.57, 0), 0.19, 0.2, 0.4, Color("8aa85a"), 0, 0.12, 14).cyl(v(0, 0.97, 0), 0.2, 0.15, 0.05, Color("a8c888"), 0, 0.12, 14)
			for i in 5: m.ball(v(cos(i * 1.26) * 0.13, 0.75 + (i % 2) * 0.05, sin(i * 1.26) * 0.13), v(0.075, 0.15, 0.075), Color("4f7a2c"), 0, 0.05, 6, 8)
			m.box(v(0, 0.76, 0.2), v(0.24, 0.15, 0.02), WHITE)
			if int(o.get("open", 0)): m.at(v(0.24, 0.66, 0.22), v(70, 20, 0)).cyl(v(0, 0, 0), 0.17, 0.17, 0.05, BRASS).at()
			else: m.cyl(v(0, 1.02, 0), 0.175, 0.175, 0.07, BRASS, 0, 0.1, 14)
		"nk_half":
			m.size = v(0.9, 0.7, 0.8)
			m.cyl(v(0, 0, -0.1), 0.42, 0.36, 0.5, WOOD.darkened(0.2), 1, 0, 11).cyl(v(0, 0.5, -0.1), 0.33, 0.33, 0.02, Color("b89a6a"), 1, 0, 11)
			m.at(v(0, 0, 0.31), v(-6, 0, 0)).box(v(0, 0.13, 0), v(0.16, 0.26, 0.03), Color("a83a4a")).box(v(0, 0.28, 0), v(0.24, 0.03, 0.06), WHITE).ball(v(0.05, 0.13, 0.02), v(0.012, 0.012, 0.012), BRASS).box(v(-0.17, 0.2, -0.01), v(0.08, 0.09, 0.03), Color("ffd890"), 0, 1.3).at()
			m.box(v(0, 0.01, 0.43), v(0.18, 0.015, 0.1), Color("6a8a5a"), 15).bar(v(0.2, 0, 0.42), v(0.2, 0.13, 0.42), 0.01, WOOD).box(v(0.2, 0.15, 0.42), v(0.05, 0.05, 0.09), Color("4a6a9a"))
			m.say(v(0, 0.34, 0.31), v(0, 0, 0), "41½", 0.11, WHITE)
		"nk_gate":
			m.size = v(2.0, 1.15, 0.2)
			for x: float in [-0.95, 0.95]: m.box(v(x, 0.58, 0), v(0.16, 1.16, 0.16), WHITE)
			for i in 6: m.box(v(-0.7 + i * 0.28, 0.55, 0), v(0.13, 0.9, 0.04), WHITE)
			for y: float in [0.3, 0.8]: m.box(v(0, y, -0.03), v(1.74, 0.08, 0.04), WHITE.darkened(0.1))
			m.box(v(0.72, 0.62, 0.07), v(0.16, 0.18, 0.06), BRASS, 0, 0.1).box(v(-0.05, 0.62, 0.05), v(0.74, 0.34, 0.03), Color("e8d8a0")).say(v(-0.05, 0.62, 0.07), v(0, 0, 0), "USE OTHER\nGATE", 0.12, INKY)
		"nk_saw":
			m.size = v(3.6, 1.1, 0.6)
			m.at(v(0, 0.45, 0), v(0, 0, -14)).box(v(0, 0, 0), v(3.7, 0.08, 0.36), Color("c8583a"), 1).bar(v(-1.35, 0.04, -0.16), v(-1.35, 0.3, -0.16), 0.025, STEEL).bar(v(-1.35, 0.3, -0.16), v(-1.35, 0.3, 0.16), 0.025, STEEL).bar(v(-1.35, 0.3, 0.16), v(-1.35, 0.04, 0.16), 0.025, STEEL).at()
			for z: float in [-0.2, 0.2]: m.bar(v(-0.25, 0, z), v(0, 0.45, z), 0.04, STEEL).bar(v(0.25, 0, z), v(0, 0.45, z), 0.04, STEEL)
			m.soft(v(1.45, 0.5, 0), v(0.85, 0.75, 0.75), 0.32, Color("8a8a84"), 13)
		"nk_parcel":
			if int(o.get("here", 0)):
				m.size = v(0.56, 0.4, 0.4)
				m.box(v(0, 0.2, 0), v(0.56, 0.4, 0.4), Color("b08a5a"), 0).box(v(0, 0.2, 0), v(0.1, 0.41, 0.41), Color("d8c090")).box(v(0.18, 0.26, 0.201), v(0.14, 0.1, 0.01), WHITE)
		"nk_bucket": # upside up
			m.cyl(v(0, -0.12, 0), 0.15, 0.2, 0.3, Color("8a9ca4"), 0, 0.04, 14).cyl(v(0, 0.17, 0), 0.205, 0.205, 0.02, STEEL, 0, 0.05, 14)
			m.bar(v(-0.2, 0.15, 0.02), v(0, -0.02, 0.23), 0.012, STEEL).bar(v(0, -0.02, 0.23), v(0.2, 0.15, 0.02), 0.012, STEEL)
		"nk_leash": m.bar(v(0, 0, 0), v(0, 0, 1), 0.014, Color("a83a30"), 0, 0, 4)
		"nk_dog":
			var c := Color("8a4e2c")
			var part: String = o.get("part", "body")
			if part != "head": m.ball(v(0, 0.27, 0), v(0.115, 0.115, 0.2), c, 0, 0, 6, 9)
			match part:
				"head":
					m.ball(v(0, 0.29, -0.06), v(0.12, 0.13, 0.17), c, 0, 0, 4, 7).ball(v(0, 0.4, 0.1), v(0.1, 0.1, 0.12), c, 0, 0, 4, 7).bar(v(0, 0.38, 0.16), v(0, 0.35, 0.33), 0.055, c.lightened(0.1), 0, 0, 7, 0.035).ball(v(0, 0.37, 0.34), v(0.03, 0.025, 0.025), INKY, 0, 0, 4, 7)
					for x: float in [-1.0, 1.0]: m.ball(v(x * 0.1, 0.37, 0.06), v(0.03, 0.1, 0.065), c.darkened(0.3), 0, 0, 4, 7).ball(v(x * 0.05, 0.43, 0.19), v(0.016, 0.018, 0.012), INKY, 0, 0, 4, 7).bar(v(x * 0.08, 0.22, -0.08), v(x * 0.08, 0.02, -0.06), 0.035, c.darkened(0.1))
					ring(m, v(0, 0.33, 0.0), 0.11, 0.018, Color("a83a30"), 0, v(55, 0, 0), 9)
				"legs":
					for x: float in [-1.0, 1.0]: m.bar(v(x * 0.08, 0.22, 0), v(x * 0.09, 0.02, 0.02), 0.035, c.darkened(0.1))
				"tail": m.bar(v(0, 0.33, -0.12), v(0, 0.52, -0.36), 0.03, c, 0, 0, 6, 0.012)
		"nk_list":
			if int(o.get("n", 0)) == 9: m.box(v(0, 0, 0), v(0.18, 0.3, 0.015), WHITE)
			else:
				m.box(v(0, 0.02, 0), v(0.2, 0.012, 0.25), WHITE)
				for i in 3: m.box(v(-0.015 * (int(o.get("n", 0)) % 3), 0.028, -0.08 + i * 0.08), v(0.13 - 0.02 * ((i + int(o.get("n", 0))) % 3), 0.004, 0.018), Color("5a6a8a"))
		_: return false
	return true

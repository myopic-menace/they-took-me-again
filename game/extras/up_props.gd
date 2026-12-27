class_name UpProps
extends RefCounted
## What's in the new part of town. The inn, the van and the ghost are the ones out of The Last Inn and Next Exit, come to visit.

const WHITE := Color("f0eadc")
const INKY := Color("1c1a2a")
const WOOD := Color("7a5238")
const STEEL := Color("8c9296")
const GLOW := Color("ffcf7a")
const RED := Color("c8402e")
const TEAL := Color("1f6a72")


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func pane(m: Kit.Mesher, p: Vector3, w: float, h: float, side: bool, on := 1.3, c := GLOW) -> void:
	var f := func(ww: float, hh: float, dd: float) -> Vector3: return v(dd, hh, ww) if side else v(ww, hh, dd)
	m.box(p, f.call(w + 0.24, h + 0.24, 0.1), Color("3a2c48"))
	m.box(p + f.call(0, 0, 0.04), f.call(w, h, 0.08), c if on > 0 else Color("26304a"), 0, on)
	m.box(p + f.call(0, 0, 0.06), f.call(0.07, h, 0.1), Color("3a2c48")).box(p + f.call(0, 0, 0.06), f.call(w, 0.07, 0.1), Color("3a2c48"))


static func ghost(m: Kit.Mesher, o: Dictionary) -> void:
	var c := Color(o.get("c", "bff5e0"))
	var mood: String = o.get("mood", "happy")
	var up: float = o.get("arms", 0.0)
	m.ball(v(0, 1.22, 0), v(0.4, 0.42, 0.38), c, 0, 0, 9, 16)
	m.cyl(v(0, 0.5, 0), 0.5, 0.41, 0.74, c, 0, 0, 16)
	m.cyl(v(0, 0.12, 0), 0.56, 0.5, 0.38, c, 0, 0, 16)
	for i in 9:
		var a := i * TAU / 9
		m.ball(v(cos(a) * 0.44, 0.12, sin(a) * 0.44), v(0.17, 0.2 + (i % 2) * 0.1, 0.17), c, 0, 0, 5, 8)
	for x: float in [-1.0, 1.0]:
		m.bar(v(x * 0.4, 0.95, 0.08), v(x * (0.68 + up * 0.05), 0.82 + up * 0.55, 0.3), 0.14, c, 0, 0, 8, 0.1).ball(v(x * (0.68 + up * 0.05), 0.82 + up * 0.55, 0.3), v(0.11, 0.11, 0.11), c)
		var ey := 1.28
		if mood == "asleep" or mood == "bliss":
			for i in 5:
				var a := PI * (i + 0.5) / 5.0
				m.ball(v(x * 0.15 + cos(a) * 0.07, ey + sin(a) * (0.05 if mood == "bliss" else -0.05), 0.365), v(0.022, 0.022, 0.02), INKY, 0, -0.26, 4, 5)
		else:
			m.ball(v(x * 0.15, ey, 0.345), v(0.07, 0.1, 0.05) * (1.3 if mood == "cross" else 1.0), INKY, 0, -0.2, 6, 9)
			m.ball(v(x * 0.15 + 0.02, ey + 0.04, 0.395), v(0.022, 0.026, 0.012), WHITE, 0, 0.8, 4, 6)
			if mood == "cross": m.bar(v(x * 0.05, ey + 0.09, 0.4), v(x * 0.25, ey + 0.2, 0.36), 0.03, INKY, 0, -0.2, 5)
		m.ball(v(x * 0.26, 1.13, 0.31), v(0.06, 0.035, 0.03), Color("ff9ab8"), 0, 0.2, 4, 7)
	match mood:
		"cross": m.ball(v(0, 1.03, 0.36), v(0.13, 0.1, 0.06), Color("5a1a3a"), 0, 0, 5, 9)
		"hungry": m.ball(v(0, 1.07, 0.38), v(0.08, 0.1, 0.05), Color("4a2050"), 0, -0.1, 5, 9).ball(v(0.02, 1.0, 0.42), v(0.05, 0.07, 0.03), Color("ff7a9a"), 0, 0.2, 5, 7)
		_: m.ball(v(0, 1.12, 0.385), v(0.07, 0.05, 0.03), Color("4a2050"), 0, -0.1, 5, 9)
	match o.get("wear", ""):
		"bow": 
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.1, 0.86, 0.44), v(0.1, 0.07, 0.05), Color("e84a5a"), 0, 0.2)
			m.ball(v(0, 0.86, 0.47), v(0.04, 0.04, 0.03), Color("ffb0a0"), 0, 0.3)
		"pearls":
			for i in 11: m.ball(v(cos(PI * i / 10) * 0.4, 0.98 - sin(PI * i / 10) * 0.16, sin(PI * i / 10) * 0.4), v(0.05, 0.05, 0.05), WHITE, 0, 0.5, 4, 6)
		"tache":
			for x: float in [-1.0, 1.0]: m.bar(v(0, 1.17, 0.4), v(x * 0.24, 1.2, 0.36), 0.05, Color("6a5a8a"), 0, 0, 6, 0.015)
		"chain":
			for i in 9: m.ball(v(-0.5 + i * 0.13, 0.72 - sin(i * 0.4) * 0.2, 0.46 - absf(i - 4) * 0.035), v(0.07, 0.05, 0.05), STEEL, 0, 0.1, 4, 7)
			m.ball(v(0.75, 0.2, 0.3), v(0.2, 0.2, 0.2), Color("4a4a5e"))
		"veil":
			m.cyl(v(0, 0.6, -0.12), 0.56, 0.34, 1.0, WHITE, 15, 0.1, 14)
			for i in 6: m.ball(v(cos(i * PI / 5) * 0.3, 1.58, sin(i * PI / 5) * 0.2), v(0.07, 0.06, 0.07), Color("ff9ac0"), 0, 0.3, 4, 6)


static func van(m: Kit.Mesher, o: Dictionary) -> void:
	var a := Color("ef7f3a"); var b := Color("f4e6c4"); var tin := Color("a8a49a")
	var glass := Color("2a4a58")
	m.size = v(2.0, 2.3, 4.6)
	m.soft(v(0, 0.78, 0), v(2.0, 0.92, 4.6), 0.22, a)
	m.box(v(0, 1.2, 0), v(2.03, 0.1, 4.4), b)
	m.soft(v(0, 2.24, -0.12), v(1.92, 0.24, 4.2), 0.12, b)
	for x: float in [-0.92, 0.92]:
		for z: float in [-2.1, -0.95, 0.35, 1.45]: m.box(v(x, 1.7, z), v(0.09, 1.0, 0.16), b)
		m.bar(v(x * 0.98, 1.22, 2.2), v(x * 0.96, 2.18, 1.85), 0.06, b)
		m.box(v(x, 1.7, -1.52), v(0.03, 0.9, 1.05), glass, 0, 0.08) # curtained at the back
		m.box(v(x * 1.01, 1.7, -1.75), v(0.03, 0.9, 0.42), Color("d86a8a"), 16)
		for z: float in [-1.45, 1.45]:
			m.ball(v(x * 1.02, 0.62, z), v(0.1, 0.5, 0.56), a.darkened(0.35))
			m.at(v(x * 1.04, 0.38, z), v(0, 0, 90)).cyl(v(0, -0.14, 0), 0.4, 0.4, 0.28, INKY, 0, 0, 14).cyl(v(0, -0.16, 0), 0.2, 0.2, 0.32, tin if z > 0 or x < 0 else Color("e8c040"), 0, 0, 10).at()
		m.ball(v(x * 0.68, 0.86, 2.27), v(0.23, 0.23, 0.09), tin).ball(v(x * 0.68, 0.86, 2.33), v(0.18, 0.18, 0.07), Color("fff0b8"), 0, float(o.get("lit", 0.5)))
		m.box(v(x * 0.8, 0.95, -2.3), v(0.2, 0.3, 0.05), Color("d83a30"), 0, 0.3)
		m.bar(v(x * 1.0, 1.35, 1.75), v(x * 1.25, 1.5, 1.85), 0.025, tin).box(v(x * 1.28, 1.55, 1.85), v(0.16, 0.24, 0.05), tin)
	m.box(v(1.0, 0.8, 0.9), v(0.05, 0.72, 0.95), Color("5a9ab8")) # a door off some other van
	m.box(v(1.03, 1.0, 1.2), v(0.03, 0.05, 0.2), tin)
	for q: Array in [[1.0, 0.55, -0.7, 0.2], [1.0, 0.7, -0.35, 0.13], [1.0, 0.5, 1.98, 0.13], [0.3, 0.5, 2.28, 0.14]]: m.ball(v(q[0], q[1], q[2]), v(0.05 if q[0] == 1.0 else q[3], q[3], q[3] if q[0] == 1.0 else 0.05), Color("8a4a2a"), 12)
	m.at(v(1.02, 0.95, -1.0), v(35, 0, 0)).box(v(0, 0, 0), v(0.03, 0.1, 0.5), STEEL).at().at(v(1.02, 0.95, -1.0), v(-35, 0, 0)).box(v(0, 0, 0), v(0.035, 0.1, 0.5), STEEL).at()
	m.box(v(0, 0.48, 2.32), v(2.05, 0.16, 0.14), tin).box(v(0, 0.48, -2.32), v(2.05, 0.16, 0.14), tin)
	for i in 5: m.box(v(0, 0.72 + i * 0.07, 2.3), v(0.72, 0.03, 0.04), INKY)
	m.box(v(0, 0.48, 2.41), v(0.5, 0.2, 0.02), WHITE).say(v(0, 0.48, 2.425), v(0, 0, 0), "OOPS", 0.17, Color("3a5aa0"))
	m.box(v(0, 1.32, 0), v(1.7, 0.06, 3.9), Color("5a4038"))
	m.box(v(0, 1.7, -2.12), v(1.7, 0.85, 0.05), glass)
	for x: float in [-0.45, 0.45]: m.soft(v(x, 1.5, 0.62), v(0.62, 0.7, 0.16), 0.07, Color("a8583a"), 15)
	m.at(v(0.45, 1.5, 1.62), v(-60, 0, 0))
	for i in 10: m.bar(v(cos(i * TAU / 10) * 0.2, 0, sin(i * TAU / 10) * 0.2), v(cos((i + 1) * TAU / 10) * 0.2, 0, sin((i + 1) * TAU / 10) * 0.2), 0.03, INKY, 0, 0, 5)
	m.at()
	if o.get("rack", 1): # everything they own
		for z: float in [-1.9, -0.6, 0.7]: m.bar(v(-0.85, 2.42, z), v(0.85, 2.42, z), 0.03, tin)
		for x: float in [-0.85, 0.85]: m.bar(v(x, 2.46, -2.0), v(x, 2.46, 0.9), 0.03, tin)
		m.at(v(-0.35, 2.68, -1.3), v(0, 8, 0)).soft(v(0, 0, 0), v(0.9, 0.42, 1.0), 0.08, Color("8a4a3a"), 15).box(v(0, 0, 0), v(0.92, 0.44, 0.1), Color("d8b060")).at()
		m.at(v(0.45, 2.62, -1.2), v(0, -6, 0)).soft(v(0, 0, 0), v(0.6, 0.34, 1.1), 0.08, Color("3a8a9a"), 15).at()
		m.at(v(-0.3, 3.0, -1.3), v(0, -14, 4)).soft(v(0, 0, 0), v(0.7, 0.24, 0.7), 0.08, Color("e8b83a"), 16).at()
		m.at(v(0.1, 2.62, 0.05), v(0, 0, 90)).cyl(v(0, -0.75, 0), 0.17, 0.17, 1.5, Color("6a9a5a"), 15, 0, 10).at()
		m.at(v(0.5, 3.05, -1.15), v(0, 30, 0)).ball(v(0, 0, 0), v(0.16, 0.24, 0.16), Color("ff8ac0"), 0, 0.1).bar(v(0, 0.2, 0.08), v(0, 0.62, 0.1), 0.045, Color("ff8ac0")).ball(v(0, 0.66, 0.15), v(0.08, 0.08, 0.12), Color("ff8ac0")).bar(v(0, 0.65, 0.25), v(0, 0.55, 0.32), 0.03, INKY).at()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("up_"): return false
	var tag := str(o.get("t", ""))
	var c := Color(o.get("c", "8c9296"))
	var g: float = o.get("g", 0.0)
	m.size = v(0, 0, 0)
	match kind:
		"up_ghost": ghost(m, o)
		"up_van": van(m, o)
		"up_manor":
			var w := Color("7a6aa8"); var r := Color("3a3560"); var t := Color("d8cce8")
			m.size = v(10.4, 10, 9.6)
			m.box(v(0, 0.35, 0), v(10.6, 0.7, 7.6), Color("5a5468"), 2)
			m.box(v(0, 3.9, 0), v(10, 6.6, 7), w, 9)
			m.box(v(0, 3.75, 0), v(10.15, 0.2, 7.15), t)
			m.gable(v(0, 7.2, 0), v(10.8, 3.1, 8.2), r, 3, w.darkened(0.1), 9)
			# a gable to the front, and one to the side
			m.box(v(-2.6, 4.2, 3.6), v(3.4, 7.2, 1.4), w.lightened(0.05), 9)
			m.at(v(-2.6, 7.8, 3.2), v(0, 90, 0)).gable(v(0, 0, 0), v(3.2, 2.5, 4.0), r, 3, w.lightened(0.05), 9).at()
			# the tower, not quite straight
			m.at(v(4.3, 0.4, 3.0), v(2.0, 0, -2.5)).cyl(v(0, 0, 0), 1.9, 1.85, 9.6, w.lightened(0.08), 9, 0, 8).cyl(v(0, 9.5, 0), 2.3, 2.3, 0.25, t, 0, 0, 8).cyl(v(0, 9.7, 0), 2.35, 0.05, 4.2, r, 3, 0, 8)
			m.bar(v(0, 13.7, 0), v(0, 15.0, 0), 0.05, INKY).box(v(0.25, 14.6, 0), v(0.9, 0.35, 0.05), Color("e8b83a"), 0, 0.3)
			for y: float in [3.3, 6.0, 8.3]:
				pane(m, v(0, y, 1.77), 0.8, 1.35, false, 1.4 if y != 6.0 else 1.1, GLOW if y != 8.3 else Color("8affc8"))
				pane(m, v(1.77, y, 0), 0.8, 1.35, true, 1.4 if y != 3.3 else 0.0, GLOW if y != 8.3 else Color("8affc8"))
			m.at()
			for x: float in [-4.2, 0.4]: pane(m, v(x, 5.5, 3.52), 0.85, 1.5, false, 1.3 if x < 0 else 0.0)
			pane(m, v(1.9, 5.5, 3.52), 0.85, 1.5, false, 1.2, Color("8affc8"))
			pane(m, v(-2.6, 5.7, 4.32), 1.2, 1.7, false, 1.3); pane(m, v(-2.6, 8.7, 4.95), 0.7, 0.9, false, 1.2, Color("c8a0ff"))
			for z: float in [-2.2, -0.1]:
				pane(m, v(5.02, 5.5, z), 0.9, 1.5, true, 1.2 if z < -1 else 0.0); pane(m, v(5.02, 2.2, z), 0.9, 1.6, true, 1.3)
			pane(m, v(-2.6, 2.1, 4.32), 1.8, 1.7, false, 1.4)
			# porch
			m.box(v(0.6, 0.5, 4.9), v(3.6, 0.25, 3.0), WOOD, 1)
			for i in 3: m.box(v(0.6, 0.12 + i * 0.13, 6.9 - i * 0.28), v(2.2, 0.16, 0.5), WOOD.lightened(0.1), 1)
			for x: float in [-1.0, 2.2]: m.cyl(v(x, 0.6, 6.2), 0.12, 0.1, 2.5, t, 0, 0, 8)
			m.at(v(0.6, 3.35, 4.9), v(9, 0, 0)).box(v(0, 0, 0), v(4.0, 0.2, 3.2), r, 3).at()
			m.box(v(0.6, 1.75, 3.55), v(1.35, 2.4, 0.12), Color("a83a5a"), 1).ball(v(1.05, 1.7, 3.65), v(0.07, 0.07, 0.07), Color("e8c060"), 0, 0.6)
			m.light(v(0.6, 2.8, 5.6), Color("ffc070"), 3.0, 9.0).light(v(-2.6, 2.6, 6.0), Color("ffc070"), 1.6, 6.0).light(v(7.0, 3.0, -1.0), Color("ffc070"), 1.8, 7.0)
			m.box(v(-3.8, 10.2, -1.2), v(0.9, 2.6, 0.9), Color("8a4a4a"), 2)
			for i in 5: m.ball(v(-3.8 + sin(i) * 0.4, 12.0 + i * 0.75, -1.2), v(0.35, 0.3, 0.35) * (1 + i * 0.22), Color("8affc8"), 0, 0.35)
		"up_grave":
			var n := int(o.get("n", 0))
			var s := Color("8a8a9e").darkened((n % 3) * 0.08)
			m.size = v(0.9, 1.0, 0.4)
			m.at(v(0, 0, 0), v(-5 + n % 4 * 3, 0, (n % 5 - 2) * 4))
			if n % 3 == 2: m.box(v(0, 0.65, 0), v(0.2, 1.4, 0.18), s, 13).box(v(0, 0.95, 0), v(0.75, 0.2, 0.18), s, 13)
			else: m.box(v(0, 0.4, 0), v(0.8, 0.9, 0.2), s, 13).at(v(0, 0.82, 0), v(90, 0, 0)).cyl(v(0, -0.1, 0), 0.4, 0.4, 0.2, s, 13, 0, 14)
			m.at()
		"up_innsign":
			m.size = v(3.2, 2.8, 0.3)
			for x: float in [-1.5, 1.5]: m.box(v(x, 1.4, 0), v(0.16, 2.8, 0.16), WOOD, 1)
			m.at(v(0, 2.2, 0), v(0, 0, -3)).box(v(0, 0, 0), v(3.4, 1.3, 0.14), Color("3a2c48"), 1).box(v(0, 0, 0.03), v(3.2, 1.1, 0.14), Color("4a3a60"), 1)
			m.say(v(0, 0.2, 0.12), v(0, 0, 0), o.get("t", "BED &"), 0.42, Color("ffe0a0"), "title").say(v(0, -0.26, 0.12), v(0, 0, 0), o.get("u", ""), 0.32, Color("8affc8"), "bold").at()
			m.light(v(0, 2.8, 1.2), Color("ffd090"), 2.0, 5.0)
		"up_pumpkin":
			for i in 7: m.ball(v(cos(i * TAU / 7) * 0.13, 0.24, sin(i * TAU / 7) * 0.13), v(0.17, 0.24, 0.17), Color("e87a2a"), 0, 0.05)
			m.bar(v(0, 0.45, 0), v(0.05, 0.62, 0), 0.04, Color("4a7a3a"))
			for x: float in [-0.1, 0.1]: m.ball(v(x, 0.3, 0.27), v(0.045, 0.055, 0.04), Color("ffe070"), 0, 2.0)
			m.box(v(0, 0.17, 0.28), v(0.2, 0.05, 0.05), Color("ffe070"), 0, 2.0).light(v(0, 0.5, 0.5), Color("ff9a40"), 0.9, 3.0)
		"up_jackalope":
			var f := Color("b8906a").lightened(float(o.get("n", 0)) * 0.05)
			m.at(v(0, 0.25 + 0.12 * (int(o.get("n", 0)) % 3), 0), v(-12, 0, 0)).ball(v(0, 0.3, 0), v(0.24, 0.25, 0.4), f, 6).ball(v(0, 0.58, 0.36), v(0.17, 0.17, 0.2), f, 6).ball(v(0, 0.38, -0.42), v(0.1, 0.1, 0.1), WHITE)
			for x: float in [-1.0, 1.0]:
				m.bar(v(x * 0.06, 0.7, 0.3), v(x * 0.13, 1.1, 0.15), 0.055, f, 6, 0, 6, 0.03).bar(v(x * 0.1, 0.7, 0.42), v(x * 0.3, 1.05, 0.45), 0.025, WOOD).bar(v(x * 0.2, 0.88, 0.43), v(x * 0.17, 1.12, 0.5), 0.02, WOOD)
				m.ball(v(x * 0.12, 0.62, 0.48), v(0.035, 0.045, 0.03), INKY).ball(v(x * 0.14, 0.12, -0.3), v(0.08, 0.08, 0.26), f).bar(v(x * 0.1, 0.2, 0.25), v(x * 0.1, 0.0, 0.5), 0.05, f)
			m.at()
		"up_spot": pass # nothing there but a place to stand
		"up_sign": # at the end of Maple Street
			m.size = v(0.3, 2.4, 0.3)
			for x: float in [-0.7, 0.7]: m.bar(v(x, 0, 0), v(x, 2.2, 0), 0.05, WOOD, 1)
			m.box(v(0, 1.75, 0), v(2.1, 0.95, 0.07), Color("2f6a4a")).box(v(0, 1.75, 0.01), v(2.0, 0.85, 0.07), Color("e8e2cc")).box(v(0, 1.75, 0.02), v(1.94, 0.79, 0.07), Color("2f6a4a"))
			m.say(v(0, 1.9, 0.065), v(0, 0, 0), "UPPER PUDDING", 0.26, WHITE).say(v(0, 1.58, 0.065), v(0, 0, 0), "IT'S NOT HIGHER", 0.18, Color("e8d890"))
			m.box(v(0, 1.12, 0.02), v(0.9, 0.24, 0.05), WHITE).say(v(0, 1.12, 0.05), v(0, 0, 0), "THIS WAY >", 0.15, INKY)
		"up_way":
			m.size = v(0.2, 1.7, 0.2)
			m.bar(v(0, 0, 0), v(0, 1.6, 0), 0.045, WOOD, 1).box(v(0.1, 1.45, 0.03), v(1.3, 0.3, 0.05), WHITE, 1).say(v(0.1, 1.45, 0.06), v(0, 0, 0), "MAPLE ST.", 0.17, INKY)
		"up_oodle": # you can see it from everywhere, which is the idea
			m.box(v(0, 3.35, 0.1), v(13.0, 1.7, 0.3), TEAL).box(v(0, 4.25, 0.1), v(13.2, 0.12, 0.36), Color("ffd24a"), 0, 0.5).box(v(0, 2.45, 0.1), v(13.2, 0.12, 0.36), Color("ffd24a"), 0, 0.5)
			m.say(v(0.4, 3.55, 0.27), v(0, 0, 0), "OODLEMART", 1.15, Color("fff4d8"), "title").say(v(0, 2.78, 0.27), v(0, 0, 0), "OODLES OF IT.", 0.4, Color("ffd24a"))
			for x: float in [-5.4, 5.9]: m.at(v(x, 3.4, 0.3), v(0, 0, 0)).ball(v(0, 0, 0), v(0.52, 0.52, 0.08), Color("ffd24a"), 0, 0.4).ball(v(-0.17, 0.12, 0.08), v(0.06, 0.09, 0.03), INKY).ball(v(0.17, 0.12, 0.08), v(0.06, 0.09, 0.03), INKY).bar(v(-0.22, -0.14, 0.09), v(0.0, -0.24, 0.09), 0.03, INKY).bar(v(0.0, -0.24, 0.09), v(0.22, -0.14, 0.09), 0.03, INKY).at()
			m.light(v(0, 3.0, 2.4), Color("ffe6a8"), 1.6, 9.0)
		"up_cart":
			m.size = v(0.7, 1.0, 1.0)
			cart(m, v(0, 0, 0))
		"up_corral": # where they're meant to live
			m.size = v(1.6, 1.2, 3.4)
			for x: float in [-0.8, 0.8]:
				for y: float in [0.45, 0.95]: m.bar(v(x, y, -1.7), v(x, y, 1.7), 0.035, Color("ffd24a"))
				for z: float in [-1.7, 0, 1.7]: m.bar(v(x, 0, z), v(x, 0.95, z), 0.035, Color("ffd24a"))
			m.bar(v(-0.8, 0.95, -1.7), v(0.8, 0.95, -1.7), 0.035, Color("ffd24a")).bar(v(0, 0.95, -1.7), v(0, 2.0, -1.7), 0.03, STEEL)
			m.box(v(0, 1.9, -1.66), v(1.3, 0.6, 0.05), TEAL).say(v(0, 2.0, -1.62), v(0, 0, 0), "CARTS SLEEP HERE", 0.14, WHITE).say(v(0, 1.8, -1.62), v(0, 0, 0), "$2 EACH. ASK ODELL", 0.1, Color("ffd24a"))
			for i in int(o.get("n", 1)): cart(m, v(0, 0, -1.1 + i * 0.42))
		"up_aisle": # hung over the end of the row
			m.bar(v(-0.6, 2.5, 0), v(-0.6, 3.2, 0), 0.012, STEEL).bar(v(0.6, 2.5, 0), v(0.6, 3.2, 0), 0.012, STEEL)
			m.box(v(0, 2.2, 0), v(1.7, 0.72, 0.06), TEAL).say(v(-0.6, 2.2, 0.04), v(0, 0, 0), str(int(o.get("n", 1))), 0.52, Color("ffd24a"), "title")
			m.say(v(0.22, 2.2, 0.04), v(0, 0, 0), tag, 0.17, WHITE)
		"up_fountain":
			m.size = v(5.4, 1.0, 5.4)
			m.cyl(v(0, 0, 0), 2.7, 2.6, 0.55, Color("a8a298"), 13, 0, 20).cyl(v(0, 0.5, 0), 2.35, 2.35, 0.06, Color("5a94a4"), 19, 0.05, 20)
			m.cyl(v(0, 0.4, 0), 0.5, 0.35, 1.3, Color("b8b2a6"), 13, 0, 10).cyl(v(0, 1.6, 0), 0.4, 1.1, 0.25, Color("b8b2a6"), 13, 0, 14)
			# it's meant to be a pudding
			m.cyl(v(0, 1.82, 0), 0.72, 0.5, 0.7, Color("8a5a3a"), 0, 0, 14).ball(v(0, 2.52, 0), v(0.55, 0.14, 0.55), Color("e8d8b0"), 0, 0, 5, 12).ball(v(0, 2.7, 0), v(0.12, 0.12, 0.12), RED)
			for i in 6: m.bar(v(cos(i * 1.05) * 0.95, 1.8, sin(i * 1.05) * 0.95), v(cos(i * 1.05) * 1.7, 0.55, sin(i * 1.05) * 1.7), 0.045, Color("a8d8e4"), 0, 0.15, 5)
			for i in 12: m.ball(v(cos(i * 2.4) * (1.2 + (i % 4) * 0.3), 0.57, sin(i * 2.4) * (1.2 + (i % 4) * 0.3)), v(0.05, 0.012, 0.05), Color("d8a848"), 0, 0.2, 3, 6)
		"up_chess":
			m.size = v(1.0, 0.8, 1.0)
			m.cyl(v(0, 0, 0), 0.32, 0.12, 0.72, Color("a8a298"), 13, 0, 10).box(v(0, 0.75, 0), v(1.0, 0.07, 1.0), Color("b8b2a6"), 13)
			for i in 8:
				for j in 8: m.box(v(-0.35 + i * 0.1, 0.79, -0.35 + j * 0.1), v(0.1, 0.012, 0.1), WHITE if (i + j) % 2 else Color("3a3a40"))
			for q: Array in [[0, 0, 1], [3, 0, 1], [4, 2, 1], [6, 1, 1], [2, 5, 0], [5, 5, 0], [6, 7, 0], [1, 7, 0], [4, 4, 0]]: m.cyl(v(-0.35 + q[0] * 0.1, 0.79, -0.35 + q[1] * 0.1), 0.035, 0.018, 0.13, INKY if q[2] else Color("e8dcc0"), 0, 0, 8)
		"up_barber":
			m.size = v(0.4, 2.2, 0.4)
			m.cyl(v(0, 0, 0), 0.2, 0.16, 0.7, STEEL, 0, 0, 12).cyl(v(0, 0.7, 0), 0.15, 0.15, 1.0, WHITE, 0, 0.25, 14).cyl(v(0, 1.7, 0), 0.18, 0.18, 0.12, STEEL, 0, 0, 12).ball(v(0, 1.92, 0), v(0.16, 0.16, 0.16), WHITE, 0, 0.4)
			for i in 18: m.ball(v(cos(i * 0.7) * 0.15, 0.74 + i * 0.054, sin(i * 0.7) * 0.15), v(0.045, 0.05, 0.045), RED if i % 2 else Color("3a5aa0"), 0, 0.2, 4, 6)
		"up_chair": # he pumps it up with his foot. It hisses
			m.size = v(0.8, 1.3, 0.9)
			m.cyl(v(0, 0, 0), 0.34, 0.3, 0.06, STEEL, 0, 0, 14).cyl(v(0, 0.05, 0), 0.08, 0.08, 0.4, STEEL).soft(v(0, 0.5, 0), v(0.66, 0.16, 0.62), 0.06, RED).soft(v(0, 0.92, -0.28), v(0.62, 0.8, 0.14), 0.06, RED).soft(v(0, 1.42, -0.3), v(0.34, 0.2, 0.12), 0.05, RED)
			for x: float in [-0.38, 0.38]: m.bar(v(x, 0.72, -0.25), v(x, 0.72, 0.25), 0.045, STEEL)
			m.box(v(0, 0.2, 0.42), v(0.4, 0.05, 0.22), STEEL)
		"up_mirror":
			m.size = v(2.2, 2.0, 0.4)
			m.box(v(0, 1.45, -0.12), v(2.2, 1.1, 0.06), WOOD, 1).box(v(0, 1.45, -0.08), v(2.0, 0.95, 0.03), Color("b8d4dc"), 0, 0.15).box(v(0, 0.82, 0.02), v(2.2, 0.08, 0.36), WHITE, 13)
			for i in 7: m.cyl(v(-0.9 + i * 0.3, 0.86, 0.02), 0.045, 0.04, 0.16 + (i % 3) * 0.05, Color.from_hsv(fmod(i * 0.27 + 0.5, 1.0), 0.45, 0.75), 0, 0, 8)
		"up_vault": # it's painted on
			m.size = v(2.4, 2.4, 0.5)
			m.at(v(0, 1.2, 0), v(90, 0, 0)).cyl(v(0, 0, 0), 1.1, 1.1, 0.18, STEEL, 0, 0, 24).cyl(v(0, 0.15, 0), 0.85, 0.85, 0.08, STEEL.lightened(0.15), 0, 0, 24).at()
			for i in 5: m.bar(v(0, 1.2, 0.28), v(cos(i * TAU / 5) * 0.42, 1.2 + sin(i * TAU / 5) * 0.42, 0.28), 0.03, Color("d8a848"))
			for i in 8: m.ball(v(cos(i * TAU / 8) * 0.96, 1.2 + sin(i * TAU / 8) * 0.96, 0.18), v(0.05, 0.05, 0.04), WHITE)
		"up_teller":
			m.size = v(o.get("w", 6.0), 1.2, 0.7)
			var w: float = o.get("w", 6.0)
			m.box(v(0, 0.5, 0), v(w, 1.0, 0.6), Color("6a4a34"), 17).box(v(0, 1.03, 0), v(w + 0.1, 0.07, 0.72), Color("d8d0bc"), 13)
			for i in int(w / 0.5): m.bar(v(-w / 2 + 0.25 + i * 0.5, 1.06, 0), v(-w / 2 + 0.25 + i * 0.5, 1.9, 0), 0.02, Color("d8a848"))
			m.bar(v(-w / 2, 1.9, 0), v(w / 2, 1.9, 0), 0.03, Color("d8a848"))
		"up_rope":
			m.size = v(1.6, 0.9, 0.3)
			for x: float in [-0.75, 0.75]: m.cyl(v(x, 0, 0), 0.14, 0.12, 0.04, Color("d8a848")).bar(v(x, 0, 0), v(x, 0.9, 0), 0.03, Color("d8a848")).ball(v(x, 0.94, 0), v(0.055, 0.055, 0.055), Color("d8a848"))
			for i in 6: m.bar(v(-0.75 + i * 0.25, 0.82 - sin(i * PI / 6) * 0.2, 0), v(-0.5 + i * 0.25, 0.82 - sin((i + 1) * PI / 6) * 0.2, 0), 0.035, Color("8a2a3a"), 15)
		"up_marquee":
			m.box(v(0, 2.95, 0.7), v(9.0, 1.1, 1.4), Color("7a2434")).box(v(0, 2.95, 1.41), v(8.4, 0.86, 0.03), Color("fff0c8"), 0, 0.55)
			m.say(v(0, 3.12, 1.44), v(0, 0, 0), "NOW SHOWING", 0.22, RED).say(v(0, 2.8, 1.44), v(0, 0, 0), "THE THING FROM ROW F", 0.4, INKY, "title")
			for i in 26: m.ball(v(-4.4 + i * 0.352, 2.42, 1.42), v(0.05, 0.05, 0.05), GLOW, 0, 1.6, 4, 6).ball(v(-4.4 + i * 0.352, 3.48, 1.42), v(0.05, 0.05, 0.05), GLOW, 0, 1.6, 4, 6)
			m.box(v(0, 4.6, 0.3), v(1.0, 2.6, 0.4), Color("7a2434")).light(v(0, 2.2, 2.4), Color("ffd890"), 2.2, 8.0)
			for i in 5: m.say(v(0, 5.55 - i * 0.46, 0.52), v(0, 0, 0), "BIJOU"[i], 0.5, Color("ffe0a0"), "title")
		"up_popcorn":
			m.size = v(0.9, 1.7, 0.7)
			m.box(v(0, 0.45, 0), v(0.9, 0.9, 0.7), RED).box(v(0, 1.2, 0), v(0.84, 0.6, 0.62), Color("fff4d0"), 0, 0.35).box(v(0, 1.62, 0), v(0.96, 0.2, 0.76), RED).say(v(0, 1.62, 0.39), v(0, 0, 0), "POPCORN", 0.15, WHITE)
			for i in 16: m.ball(v(-0.34 + (i % 6) * 0.135, 1.02 + (i / 6) * 0.1, 0.32), v(0.055, 0.05, 0.03), Color("fff0b8"), 0, 0.2, 4, 6)
			m.light(v(0, 1.3, 0.6), Color("ffe0a0"), 0.8, 3.0)
		"up_screen":
			m.box(v(0, 1.45, 0.05), v(5.6, 2.0, 0.06), Color("e8e8f4"), 0, 0.5).box(v(0, 1.45, 0.02), v(5.9, 2.3, 0.05), INKY)
			m.soft(v(0.9, 1.1, 0.09), v(1.1, 1.3, 0.03), 0.02, Color("5a5a74")).ball(v(0.9, 1.75, 0.09), v(0.42, 0.42, 0.03), Color("5a5a74")).box(v(-1.6, 1.0, 0.09), v(1.2, 0.8, 0.02), Color("9a9ab0"))
			m.say(v(-1.2, 2.1, 0.12), v(0, 0, 0), "ROW F?", 0.3, INKY).light(v(0, 1.6, 2.0), Color("c8d0ff"), 1.4, 7.0)
		"up_dryer":
			m.size = v(0.95, 2.0, 0.8)
			for y: float in [0.5, 1.5]:
				m.box(v(0, y, 0), v(0.92, 0.96, 0.78), Color("d8d8d4")).at(v(0, y - 0.04, 0.39), v(90, 0, 0)).cyl(v(0, 0, 0), 0.32, 0.32, 0.05, STEEL, 0, 0, 16).cyl(v(0, 0.02, 0), 0.26, 0.26, 0.05, Color("2a3a4a") if y < 1 or not o.get("on", 0) else Color("ffb070"), 0, 0.0 if y < 1 or not o.get("on", 0) else 0.5, 16).at()
				m.box(v(0.3, y + 0.38, 0.4), v(0.2, 0.1, 0.02), RED if y > 1 and o.get("on", 0) else INKY, 0, 0.4)
		"up_firebike": # the budget
			m.size = v(0.8, 1.2, 1.9)
			for z: float in [-0.6, 0.6]: 
				for i in 12: m.bar(v(0, 0.36 + sin(i * TAU / 12) * 0.34, z + cos(i * TAU / 12) * 0.34), v(0, 0.36 + sin((i + 1) * TAU / 12) * 0.34, z + cos((i + 1) * TAU / 12) * 0.34), 0.03, INKY, 0, 0, 5)
			m.bar(v(0, 0.36, -0.6), v(0, 0.75, -0.2), 0.03, RED).bar(v(0, 0.75, -0.2), v(0, 0.8, 0.45), 0.03, RED).bar(v(0, 0.36, 0.6), v(0, 1.05, 0.42), 0.03, RED).bar(v(0, 0.36, 0.0), v(0, 0.8, 0.42), 0.03, RED).bar(v(-0.28, 1.05, 0.4), v(0.28, 1.05, 0.4), 0.025, STEEL)
			m.soft(v(0, 0.85, -0.25), v(0.18, 0.07, 0.3), 0.03, INKY).ball(v(0, 1.15, 0.5), v(0.07, 0.08, 0.07), Color("ff4a3a"), 0, 1.0)
			m.box(v(0.22, 0.6, -0.62), v(0.24, 0.4, 0.4), Color("c8a030")).bar(v(0.2, 0.3, -0.95), v(0.2, 1.7, -0.95), 0.03, WOOD).say(v(0.35, 0.6, -0.62), v(0, 90, 0), "SAND", 0.13, INKY)
			for y in 5: m.bar(v(-0.08, 0.35 + y * 0.28, -0.95), v(0.2, 0.35 + y * 0.28, -0.95), 0.018, WOOD)
			m.bar(v(-0.08, 0.3, -0.95), v(-0.08, 1.7, -0.95), 0.03, WOOD)
		"up_pole":
			m.size = v(0.8, 2.6, 0.8)
			m.cyl(v(0, 0, 0), 0.42, 0.42, 0.05, INKY, 0, 0, 16).bar(v(0, 0, 0), v(0, 2.6, 0), 0.05, Color("d8a848"))
		"up_till":
			m.size = v(0.9, 1.1, 2.4)
			m.box(v(0, 0.45, 0), v(0.8, 0.9, 2.4), TEAL).box(v(0, 0.92, 0.25), v(0.56, 0.05, 1.7), INKY).box(v(0, 1.15, -0.95), v(0.46, 0.36, 0.36), Color("d8d0bc")).box(v(0, 1.2, -0.76), v(0.34, 0.16, 0.02), Color("8affa0"), 0, 0.7)
			m.bar(v(0.36, 0.9, 1.0), v(0.36, 2.2, 1.0), 0.025, STEEL).box(v(0.36, 2.3, 1.0), v(0.36, 0.36, 0.1), Color("ffd24a") if int(o.get("on", 0)) else Color("6a6a6a"), 0, 0.8 if int(o.get("on", 0)) else 0.0).say(v(0.36, 2.3, 1.06), v(0, 0, 0), str(int(o.get("n", 1))), 0.3, INKY)
		"up_self":
			m.size = v(0.9, 1.6, 0.7)
			m.box(v(0, 0.45, 0), v(0.86, 0.9, 0.66), Color("d8d8d4")).box(v(0, 1.25, -0.16), v(0.6, 0.62, 0.08), INKY).box(v(0, 1.27, -0.11), v(0.52, 0.5, 0.02), Color("6ab8ff"), 0, 0.8).say(v(0, 1.36, -0.09), v(0, 0, 0), "UNEXPECTED", 0.09, WHITE).say(v(0, 1.22, -0.09), v(0, 0, 0), "PERSON", 0.11, WHITE)
			m.bar(v(-0.36, 0.9, -0.2), v(-0.36, 1.9, -0.2), 0.02, STEEL).ball(v(-0.36, 1.95, -0.2), v(0.07, 0.09, 0.07), Color("ff5a3a"), 0, 1.4)
		"up_case": # glass, and locked, and lit like a church
			m.size = v(3.4, 1.9, 0.9)
			m.box(v(0, 0.35, 0), v(3.4, 0.7, 0.9), INKY).box(v(0, 1.25, -0.4), v(3.4, 1.1, 0.06), Color("2a3a4a"))
			for x: float in [-1.68, 1.68]:
				for z: float in [-0.42, 0.42]: m.bar(v(x, 0.7, z), v(x, 1.85, z), 0.025, STEEL)
			m.box(v(0, 1.86, 0), v(3.42, 0.06, 0.92), STEEL).box(v(0, 1.2, -0.05), v(3.3, 0.03, 0.6), Color("a8c8d4"), 0, 0.15)
			for i in 9: m.box(v(-1.45 + i * 0.36, 0.76 + (i % 2) * 0.48 + 0.08, 0.0), v(0.2, 0.12 + (i % 3) * 0.05, 0.16), Color("3a3a44") if i % 3 else Color("7a8a94"), 0, 0.05).ball(v(-1.45 + i * 0.36, 0.84 + (i % 2) * 0.48, 0.1), v(0.025, 0.025, 0.02), RED if i % 2 else Color("6aff8a"), 0, 1.4, 4, 6)
			m.box(v(0, 2.25, -0.3), v(3.0, 0.5, 0.08), INKY).say(v(0, 2.25, -0.25), v(0, 0, 0), "SECURITY", 0.36, Color("ff6a4a"), "title").light(v(0, 1.7, 0.9), Color("a8d8ff"), 1.0, 4.0)
			m.box(v(1.45, 1.2, 0.44), v(0.14, 0.18, 0.05), Color("d8a848"))
		"up_tvs": # every one of them's got him on it
			m.size = v(6.2, 2.0, 0.6)
			m.box(v(0, 0.3, 0), v(6.2, 0.6, 0.6), Color("4a4a54"))
			for i in 5:
				for j in 2:
					m.soft(v(-2.45 + i * 1.22, 0.95 + j * 0.78, 0), v(1.08, 0.72, 0.5), 0.05, Color("2a2a32")).box(v(-2.45 + i * 1.22, 0.97 + j * 0.78, 0.26), v(0.86, 0.54, 0.02), Color("7ab0d8") if (i + j) % 3 else Color("d8a07a"), 0, 0.8)
					if (i + j) % 3 == 0: m.ball(v(-2.45 + i * 1.22, 0.98 + j * 0.78, 0.28), v(0.14, 0.17, 0.02), Color("e0b090"), 0, 0.5, 5, 9).box(v(-2.45 + i * 1.22, 1.14 + j * 0.78, 0.29), v(0.42, 0.05, 0.02), Color("5a3a28"), 0, 0.3).box(v(-2.45 + i * 1.22, 1.2 + j * 0.78, 0.29), v(0.24, 0.12, 0.02), Color("5a3a28"), 0, 0.3)
			m.light(v(0, 1.4, 1.2), Color("a8c8ff"), 1.0, 5.0)
		"up_massage":
			m.size = v(0.9, 1.3, 1.1)
			m.soft(v(0, 0.35, 0), v(0.9, 0.5, 0.95), 0.12, Color("5a3a30")).soft(v(0, 0.95, -0.36), v(0.8, 0.95, 0.26), 0.1, Color("5a3a30")).box(v(0.48, 0.75, 0.1), v(0.1, 0.12, 0.6), INKY).ball(v(0.48, 0.83, 0.3), v(0.04, 0.03, 0.04), RED, 0, 0.8)
			for x: float in [-0.42, 0.42]: m.soft(v(x, 0.62, 0.05), v(0.16, 0.18, 0.8), 0.06, Color("6a463a"))
			m.at(v(0, 1.1, -0.2), v(-8, 0, 0)).box(v(0, 0, 0), v(0.5, 0.26, 0.02), WHITE).say(v(0, 0, 0.02), v(0, 0, 0), "TRY ME", 0.13, RED).at()
		"up_pallet":
			m.size = v(1.2, 1.2, 1.0)
			for i in 4: m.box(v(0, 0.06 + (i % 2) * 0.08, 0), v(1.2, 0.05, 1.0), WOOD, 1)
			for i in 12: m.box(v(-0.4 + (i % 3) * 0.4, 0.32 + (i / 6) * 0.38, -0.24 + ((i / 3) % 2) * 0.48), v(0.37, 0.36, 0.45), Color("b8925e").darkened((i % 4) * 0.05)).box(v(-0.4 + (i % 3) * 0.4, 0.32 + (i / 6) * 0.38, 0.0 + ((i / 3) % 2) * 0.47 - 0.01), v(0.2, 0.1, 0.02), WHITE)
			if tag != "": m.box(v(0, 1.25, 0.3), v(0.9, 0.4, 0.04), Color("ffd24a")).say(v(0, 1.25, 0.33), v(0, 0, 0), tag, 0.12, INKY)
		"up_machine": # one blink for every message
			m.size = v(0.5, 0.8, 0.45)
			m.box(v(0, 0.3, 0), v(0.46, 0.6, 0.4), WOOD, 1).soft(v(0, 0.67, 0), v(0.4, 0.13, 0.3), 0.03, Color("3a3a44")).box(v(-0.06, 0.745, 0), v(0.2, 0.015, 0.14), Color("6a6a78")).ball(v(0.13, 0.75, 0.06), v(0.022, 0.02, 0.022), Color("4a2020"))
		"up_blink":
			m.size = v(0, 0, 0)
			m.ball(v(0.13, 0.755, 0.06), v(0.03, 0.028, 0.03), RED, 0, 2.6, 5, 8).light(v(0.13, 0.95, 0.1), Color("ff5040"), 0.5, 1.6)
		"up_kettle":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.13, 0.1, 0.2, STEEL).ball(v(0, 0.22, 0), v(0.09, 0.03, 0.09), INKY).bar(v(0.12, 0.1, 0), v(0.22, 0.2, 0), 0.02, STEEL)
		_: return false
	return true


static func cart(m: Kit.Mesher, p: Vector3) -> void:
	for x: float in [-0.28, 0.28]:
		for z: float in [-0.36, 0.36]: m.ball(p + v(x * 0.9, 0.07, z), v(0.04, 0.07, 0.07), INKY, 0, 0, 5, 8)
		m.bar(p + v(x * 0.9, 0.16, -0.38), p + v(x * 0.9, 0.16, 0.4), 0.02, STEEL).bar(p + v(x * 0.9, 0.16, -0.36), p + v(x, 0.95, -0.46), 0.02, STEEL)
		for y: float in [0.48, 0.64, 0.8]: m.bar(p + v(x, y, -0.4), p + v(x * 0.86, y - 0.02, 0.42), 0.012, STEEL.lightened(0.15), 0, 0, 4)
	for i in 5:
		m.bar(p + v(-0.24 + i * 0.12, 0.48, 0.41), p + v(-0.24 + i * 0.12, 0.8, 0.42), 0.012, STEEL.lightened(0.15), 0, 0, 4).bar(p + v(-0.24 + i * 0.12, 0.46, -0.4), p + v(-0.24 + i * 0.12, 0.46, 0.41), 0.012, STEEL, 0, 0, 4)
	m.bar(p + v(-0.3, 0.95, -0.47), p + v(0.3, 0.95, -0.47), 0.03, Color("ffd24a"))

class_name Props17
## Props for the place where the tenders come from.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const WOOD := Props.WOOD
const GOLD := Color("e8b83a")
const BATTER := Color("ecca72")
const CRUMB := Color("d8a04a")
const COPPER := Color("b8683a")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


## A hen, sat down to her work.
static func hen(m: Kit.Mesher, at: Vector3, o: Dictionary) -> void:
	var c := Color(o.get("c", "c8824a"))
	m.ball(at + v(0, 0.15, -0.02), v(0.16, 0.15, 0.2), c, 15).ball(at + v(0, 0.24, -0.2), v(0.08, 0.12, 0.09), c.darkened(0.12), 15).ball(at + v(0, 0.33, 0.13), v(0.085, 0.1, 0.085), c, 15)
	for x: float in [-1.0, 1.0]:
		m.ball(at + v(x * 0.15, 0.16, -0.03), v(0.04, 0.09, 0.13), c.darkened(0.15), 15).ball(at + v(x * 0.065, 0.36, 0.19), v(0.016, 0.018, 0.012), BLACK)
	for i in 3: m.ball(at + v(0, 0.44 - i * 0.012, 0.15 - i * 0.05), v(0.02, 0.04, 0.035), Color("c8322a"))
	m.bar(at + v(0, 0.33, 0.2), at + v(0, 0.315, 0.28), 0.026, Color("e8a02a"), 0, 0, 6, 0.006).ball(at + v(0, 0.265, 0.2), v(0.02, 0.035, 0.015), Color("c8322a"))
	if o.has("glasses"):
		for x: float in [-1.0, 1.0]:
			for i in 8:
				var a := i * TAU / 8
				var b := (i + 1) * TAU / 8
				m.bar(at + v(x * 0.05 + cos(a) * 0.04, 0.36 + sin(a) * 0.04, 0.215), at + v(x * 0.05 + cos(b) * 0.04, 0.36 + sin(b) * 0.04, 0.215), 0.007, Color("3a2a6a"), 0, 0, 4)
	if o.has("tie"): m.box(at + v(0, 0.17, 0.185), v(0.05, 0.16, 0.012), Color("a83238")).box(at + v(0, 0.25, 0.185), v(0.09, 0.04, 0.02), Color("a83238"))
	if o.has("knit"): m.ball(at + v(0, 0.14, 0.0), v(0.17, 0.12, 0.19), Color(o.knit), 15)
	if o.has("hat"): m.ball(at + v(0, 0.42, 0.12), v(0.1, 0.07, 0.1), Color("f0b820")).cyl(at + v(0, 0.41, 0.13), 0.12, 0.12, 0.012, Color("f0b820"), 0, 0, 12)
	if o.has("phone"): m.cyl(at + v(0, 0.33, 0.12), 0.1, 0.1, 0.02, BLACK, 0, 0, 12).ball(at + v(0.1, 0.31, 0.13), v(0.03, 0.04, 0.03), BLACK).bar(at + v(0.1, 0.29, 0.14), at + v(0.05, 0.27, 0.25), 0.008, BLACK)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	match kind:
		"hen":
			m.size = v(0.4, 0.5, 0.4)
			hen(m, v(0, 0, 0), o)
		"hendesk":
			m.size = v(1.3, 1.3, 0.9)
			m.box(v(0, 0.66, 0.2), v(1.3, 0.06, 0.65), WOOD, 1)
			for x: float in [-0.58, 0.58]: m.box(v(x, 0.32, 0.2), v(0.08, 0.64, 0.6), WOOD.darkened(0.15), 1)
			m.box(v(0, 0.5, -0.26), v(0.42, 0.06, 0.4), Color("5a6a7a"), 15).bar(v(0, 0, -0.26), v(0, 0.5, -0.26), 0.035, STEEL)
			hen(m, v(0, 0.53, -0.24), o)
			match o.get("job", ""):
				"type": m.soft(v(-0.02, 0.77, 0.28), v(0.42, 0.16, 0.3), 0.04, Color("3a5a58")).box(v(-0.02, 0.92, 0.2), v(0.3, 0.2, 0.01), WHITE, 0, 0.2)
				"phone": m.box(v(0.3, 0.74, 0.25), v(0.24, 0.1, 0.24), Color("8a2f2a")).box(v(-0.3, 0.7, 0.25), v(0.3, 0.03, 0.22), WHITE)
				"sum": m.box(v(-0.1, 0.75, 0.25), v(0.24, 0.1, 0.28), Color("d8d0b8")).bar(v(-0.1, 0.78, 0.38), v(0.06, 0.7, 0.62), 0.06, WHITE, 0, 0.1, 4)
			m.box(v(0.46, 0.76, 0.36), v(0.09, 0.12, 0.09), Color("e8e4d8")).box(v(-0.5, 0.71, 0.36), v(0.24, 0.05, 0.18), Color("e8d8a0"))
		"gravyboat":
			m.size = v(3.4, 1.6, 1.8)
			var w := Color("f4f0e8")
			for i in 14: # a hull, in rings
				var a := i * TAU / 14
				var b := (i + 1) * TAU / 14
				var pa := v(cos(a) * 1.35 + (0.35 if cos(a) > 0.8 else 0.0), 0.62 + maxf(0.0, cos(a)) * 0.28, sin(a) * 0.72)
				var pb := v(cos(b) * 1.35 + (0.35 if cos(b) > 0.8 else 0.0), 0.62 + maxf(0.0, cos(b)) * 0.28, sin(b) * 0.72)
				m.bar(pa, pb, 0.06, w, 0, 0, 6)
				m.quad(pa, pb, v(cos(b) * 0.8, 0.02, sin(b) * 0.4), v(cos(a) * 0.8, 0.02, sin(a) * 0.4), w)
				m.quad(pb, pa, v(cos(a) * 0.8, 0.02, sin(a) * 0.4), v(cos(b) * 0.8, 0.02, sin(b) * 0.4), w.darkened(0.1))
				m.ball(v(cos(a) * 1.18, 0.38, sin(a) * 0.62), v(0.05, 0.05, 0.05), Color("3a6ab0"))
			m.ball(v(0, 0.1, 0), v(0.95, 0.1, 0.5), Color("6a4426"))
			for x: float in [-0.5, 0.15]: m.box(v(x, 0.42, 0), v(0.24, 0.05, 1.1), WOOD, 1)
			for i in 7: m.bar(v(-1.3 - sin(i * 0.45) * 0.42, 0.72 - i * 0.09, 0), v(-1.3 - sin((i + 1) * 0.45) * 0.42, 0.63 - i * 0.09, 0), 0.07, w, 0, 0, 7)
		"batterfall":
			m.size = v(0, 0, 0)
			m.box(v(0, 3.1, 0.35), v(3.4, 0.5, 0.9), COPPER, 14).box(v(0, 2.92, 0.62), v(2.8, 0.3, 0.5), BATTER, 0, 0.15)
			for i in 9:
				var x := -1.2 + i * 0.3
				m.bar(v(x, 2.95, 0.82), v(x * 1.06, 0.0, 1.05), 0.17, BATTER.lightened((i % 3) * 0.05), 0, 0.12, 7, 0.2)
			for i in 9: m.ball(v(-1.4 + i * 0.35, 0.05, 1.2 + (i % 3) * 0.12), v(0.26, 0.12, 0.2), Color("fbe9b0"), 0, 0.15)
			m.light(v(0, 1.6, 2.2), Color("ffd880"), 1.2, 6.0)
		"pipes":
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 6.0)
			for i in 3:
				var y := 2.05 + i * 0.32
				var c: Color = [COPPER, Color("d8a030"), Color("8ab0a8")][i]
				m.bar(v(-w / 2, y, 0.18 + i * 0.02), v(w / 2, y, 0.18 + i * 0.02), 0.09, c, 0, 0, 9)
				for k in int(w / 2.0): m.cyl(v(0, 0, 0), 0, 0, 0, c).at(v(-w / 2 + 0.6 + k * 2.0 + i * 0.4, y, 0.18), v(0, 0, 90)).cyl(v(0, -0.07, 0), 0.125, 0.125, 0.14, c.darkened(0.2), 0, 0, 10).at()
			m.bar(v(w * 0.3, 2.05, 0.18), v(w * 0.3, 0.3, 0.18), 0.09, COPPER, 0, 0, 9)
			for i in 6: m.bar(v(w * 0.3 + cos(i * TAU / 6) * 0.17, 1.2 + sin(i * TAU / 6) * 0.17, 0.36), v(w * 0.3 + cos((i + 1) * TAU / 6) * 0.17, 1.2 + sin((i + 1) * TAU / 6) * 0.17, 0.36), 0.025, Color("c8322a"))
		"mixer":
			m.size = v(2.2, 2.4, 2.2)
			m.cyl(v(0, 0.3, 0), 0.8, 1.05, 1.1, COPPER, 14, 0, 20).cyl(v(0, 1.38, 0), 1.1, 1.1, 0.09, Color("d8a030"), 0, 0, 20).cyl(v(0, 1.4, 0), 0.98, 0.98, 0.08, BATTER if not has else col, 0, 0.12, 20)
			for i in 4: m.bar(v(cos(i * TAU / 4 + 0.7) * 0.7, 0.35, sin(i * TAU / 4 + 0.7) * 0.7), v(cos(i * TAU / 4 + 0.7) * 0.9, 0, sin(i * TAU / 4 + 0.7) * 0.9), 0.06, STEEL)
			m.bar(v(0, 1.4, 0), v(0, 2.5, 0), 0.05, STEEL).bar(v(-1.0, 2.5, 0), v(1.0, 2.5, 0), 0.07, STEEL).bar(v(-1.0, 2.5, 0), v(-1.0, 1.4, 0), 0.07, STEEL)
			for i in 3: m.bar(v(0, 1.75, 0), v(cos(i * TAU / 3) * 0.6, 1.5, sin(i * TAU / 3) * 0.6), 0.04, STEEL)
			m.box(v(0, 0.85, 1.0), v(0.7, 0.32, 0.03), WHITE).say(v(0, 0.85, 1.025), v(0, 0, 0), o.get("t", "MIX"), 0.2, BLACK)
		"crumbpile":
			m.size = v(2.0, 0.8, 1.6)
			for i in 6: m.ball(v(cos(i * 1.7) * 0.5, 0.0, sin(i * 1.7) * 0.35), v(0.7, 0.34 + (i % 3) * 0.16, 0.6), CRUMB.lightened((i % 3) * 0.07), 12, 0.05, 6, 9)
			for i in 14: m.ball(v(cos(i * 2.4) * (0.5 + (i % 4) * 0.2), 0.12 + (i % 5) * 0.09, sin(i * 2.4) * (0.4 + (i % 4) * 0.16)), v(0.06, 0.05, 0.06), Color("f0c878") if i % 2 else Color("b87a2e"), 0, 0.1, 4, 5)
			if o.has("man"): # Breadman. He's in charge
				for q: Array in [[0.62, 0.36], [1.12, 0.27], [1.5, 0.2]]: m.ball(v(0.1, q[0], 0.1), v(q[1], q[1], q[1]), CRUMB.lightened(0.12), 12, 0.08)
				for x: float in [-0.07, 0.07]: m.ball(v(0.1 + x, 1.55, 0.28), v(0.025, 0.025, 0.02), Color("3a1c2a"))
				m.bar(v(0.1, 1.49, 0.28), v(0.13, 1.47, 0.46), 0.03, Color("e87a2a"), 0, 0, 6, 0.008)
				for x: float in [-1.0, 1.0]: m.bar(v(0.1 + x * 0.22, 1.15, 0.1), v(0.1 + x * 0.62, 1.38, 0.16), 0.02, WOOD)
				m.box(v(0.1, 1.69, 0.08), v(0.3, 0.1, 0.24), Color("b87a3a")).box(v(0.1, 1.79, 0.08), v(0.24, 0.12, 0.2), Color("f0dca8")) # a hat, of toast
		"crumbfan":
			m.size = v(0, 0, 0)
			m.box(v(0, 2.6, 0.5), v(2.2, 0.6, 1.0), Color("d8a030")).box(v(0, 2.28, 0.5), v(2.0, 0.06, 0.9), BLACK)
			m.say(v(0, 2.62, 1.02), v(0, 0, 0), "CRUMB", 0.34, Color("5a2a14"))
		"saucewall": # four hundred and twelve, more or less
			m.size = v(o.get("w", 6.0), 2.4, 0.5)
			var w: float = o.get("w", 6.0)
			m.box(v(0, 1.2, -0.16), v(w, 2.4, 0.08), Color("3a2a34"), 1)
			for r in 4:
				m.box(v(0, 0.2 + r * 0.56, 0.05), v(w, 0.05, 0.4), WOOD, 1)
				for i in int(w / 0.24):
					var c := Color.from_hsv(fmod(i * 0.137 + r * 0.31, 1.0), 0.62, 0.78)
					var x := -w / 2 + 0.14 + i * 0.24
					m.cyl(v(x, 0.23 + r * 0.56, 0.08), 0.075, 0.07, 0.26, c, 0, 0.08, 7).cyl(v(x, 0.49 + r * 0.56, 0.08), 0.035, 0.03, 0.08, WHITE, 0, 0, 6)
		"pumps":
			m.size = v(2.8, 1.5, 0.9)
			m.box(v(0, 0.42, 0), v(2.8, 0.84, 0.9), Color("7a3a4a"), 14).box(v(0, 0.87, 0), v(2.9, 0.07, 1.0), Color("e8e0d0"))
			for i in 4:
				var x := -1.0 + i * 0.66
				m.cyl(v(x, 0.9, 0), 0.2, 0.17, 0.4, [Color("c8281e"), Color("f0c020"), Color("f8f2dc"), Color("4a2814")][i], 0, 0.1, 14).cyl(v(x, 1.3, 0), 0.08, 0.06, 0.1, WHITE, 0, 0, 10).bar(v(x, 1.4, 0), v(x, 1.62, 0), 0.02, STEEL).bar(v(x, 1.62, -0.04), v(x, 1.58, 0.24), 0.035, WHITE)
			m.cyl(v(0, 0.92, 0.34), 0.07, 0.08, 0.14, Color("d8e8ec"), 0, 0.2, 10)
		"nineteen":
			m.size = v(0.8, 1.6, 0.8)
			m.box(v(0, 0.45, 0), v(0.7, 0.9, 0.7), Color("e8e0d0"), 13).cyl(v(0, 0.92, 0), 0.13, 0.12, 0.26, Color("f0c020"), 0, 0.6, 12).cyl(v(0, 1.18, 0), 0.13, 0.13, 0.05, BLACK, 0, 0, 12)
			m.box(v(0, 0.62, 0.36), v(0.46, 0.3, 0.02), BLACK).say(v(0, 0.62, 0.375), v(0, 0, 0), "19", 0.26, Color("ffd84a"))
			for i in 4: m.bar(v(cos(i * TAU / 4 + 0.78) * 0.34, 0.9, sin(i * TAU / 4 + 0.78) * 0.34), v(cos(i * TAU / 4 + 0.78) * 0.34, 1.5, sin(i * TAU / 4 + 0.78) * 0.34), 0.014, GOLD)
			m.box(v(0, 1.5, 0), v(0.52, 0.03, 0.52), GOLD).light(v(0, 1.1, 0.4), Color("ffd84a"), 1.2, 3.0)
		"saucevat":
			m.size = v(1.8, 2.6, 1.8)
			m.cyl(v(0, 0.25, 0), 0.85, 0.85, 2.1, col, 14, 0.04, 20).cyl(v(0, 2.35, 0), 0.85, 0.3, 0.35, col.darkened(0.1), 0, 0, 20)
			for y: float in [0.5, 1.3, 2.1]: m.cyl(v(0, y, 0), 0.88, 0.88, 0.07, STEEL, 0, 0, 20)
			for i in 3: m.bar(v(cos(i * TAU / 3) * 0.7, 0.3, sin(i * TAU / 3) * 0.7), v(cos(i * TAU / 3) * 0.75, 0, sin(i * TAU / 3) * 0.75), 0.07, STEEL)
			m.bar(v(0, 0.7, 0.8), v(0, 0.7, 1.05), 0.06, GOLD).box(v(0, 0.82, 1.0), v(0.24, 0.04, 0.05), Color("c8322a")).box(v(0, 1.62, 0.86), v(0.9, 0.34, 0.04), WHITE).say(v(0, 1.62, 0.885), v(0, 0, 0), o.get("t", ""), 0.19, BLACK)
		"stamper":
			m.size = v(2.0, 3.0, 1.6)
			for x: float in [-0.85, 0.85]: m.box(v(x, 1.35, 0), v(0.24, 2.7, 0.7), Color("d8a030"))
			m.box(v(0, 2.7, 0), v(2.0, 0.6, 0.9), Color("d8a030")).say(v(0, 2.7, 0.46), v(0, 0, 0), "BATTERBY'S", 0.24, Color("5a2a14"))
			m.bar(v(0, 2.5, 0), v(0, 1.6, 0), 0.13, STEEL, 0, 0, 12).box(v(0, 1.5, 0), v(1.1, 0.3, 0.7), Color("a8492e")).box(v(0, 1.33, 0), v(1.0, 0.06, 0.6), GOLD, 0, 0.2)
			m.box(v(0.85, 1.2, 0.42), v(0.3, 0.4, 0.14), Color("3a4a48")).ball(v(0.85, 1.25, 0.52), v(0.1, 0.1, 0.06), Color("ff3a2a"), 0, 1.2)
		"tenderbelt":
			m.size = v(o.get("w", 8.0), 1.0, 0.9)
			var w: float = o.get("w", 8.0)
			m.box(v(0, 0.78, 0), v(w, 0.12, 0.8), Color("2a2a2e"))
			for z: float in [-0.42, 0.42]: m.box(v(0, 0.8, z), v(w, 0.2, 0.05), Color("8ab0a8"))
			for i in int(w / 1.6) + 1:
				for z: float in [-0.35, 0.35]: m.bar(v(-w / 2 + 0.2 + i * 1.55, 0, z), v(-w / 2 + 0.2 + i * 1.55, 0.72, z), 0.045, STEEL)
			for i in int(w / 0.7): # some of them are dinosaurs
				var x := -w / 2 + 0.35 + i * 0.7
				var c := Color("d8983a").lightened((i % 3) * 0.06)
				match i % 3:
					0: m.ball(v(x, 0.88, 0), v(0.15, 0.05, 0.1), c, 12, 0.08).bar(v(x + 0.08, 0.88, -0.04), v(x + 0.16, 0.88, -0.18), 0.045, c, 12).ball(v(x + 0.19, 0.88, -0.2), v(0.06, 0.045, 0.05), c, 12).bar(v(x - 0.1, 0.88, 0), v(x - 0.25, 0.88, 0.05), 0.04, c, 12, 0, 6, 0.01)
					1: m.bar(v(x - 0.14, 0.88, 0.08), v(x + 0.14, 0.88, -0.06), 0.065, c, 12, 0.08, 7)
					2: for k in 5: m.bar(v(x, 0.88, 0), v(x + cos(k * TAU / 5) * 0.17, 0.88, sin(k * TAU / 5) * 0.17), 0.055, c, 12, 0.08, 6, 0.02)
		"fryer":
			m.size = v(2.6, 1.3, 1.6)
			m.box(v(0, 0.5, 0), v(2.6, 1.0, 1.6), Color("a8b4b4"), 14).box(v(0, 1.01, 0), v(2.3, 0.04, 1.3), Color("d8942a"), 0, 0.5)
			for i in 12: m.ball(v(-1.0 + (i % 6) * 0.4, 1.04, -0.4 + (i / 6) * 0.7 + (i % 2) * 0.12), v(0.08, 0.05, 0.08), Color("ffe08a"), 0, 0.5, 4, 7)
			m.light(v(0, 1.5, 0.3), Color("ffb050"), 1.0, 3.5)
			m.box(v(0, 0.55, 0.81), v(1.2, 0.3, 0.02), WHITE).say(v(0, 0.55, 0.825), v(0, 0, 0), "MONDAYS: LUKEWARM", 0.12, Color("a83238"))
		"turnipvat":
			m.size = v(2.2, 1.6, 2.2)
			m.cyl(v(0, 0.1, 0), 1.0, 1.05, 1.0, Color("b0bcbc"), 14, 0, 20).cyl(v(0, 1.06, 0), 0.98, 0.98, 0.06, Color("e88a3a"), 0, 0.3, 20)
			for i in 9:
				var a := i * 2.4
				turnip(m, v(cos(a) * (0.25 + (i % 3) * 0.25), 1.14, sin(a) * (0.25 + (i % 3) * 0.25)))
		"turnips":
			m.size = v(1.0, 0.9, 0.8)
			m.soft(v(0, 0.35, 0), v(0.9, 0.7, 0.7), 0.18, Color("b89a68"), 15).say(v(0, 0.36, 0.36), v(0, 0, 0), "TURNIPS", 0.2, Color("4a3018"))
			for i in 5: turnip(m, v(-0.3 + i * 0.15, 0.72 + (i % 2) * 0.09, (i % 3) * 0.12 - 0.12))
			turnip(m, v(0.62, 0.12, 0.3))
		"orderboard":
			m.size = v(3.0, 0, 0.1)
			m.box(v(0, 1.5, 0.03), v(3.0, 1.7, 0.06), WOOD, 1).box(v(0, 1.5, 0.07), v(2.84, 1.54, 0.02), Color("28382e"))
			m.say(v(0, 2.1, 0.085), v(0, 0, 0), "ORDERS", 0.24, WHITE)
			for i in 4: m.say(v(0, 1.78 - i * 0.27, 0.085), v(0, 0, 0), ["TAMMY   200 BOXES", "HANK    200 BOXES", "DOT     ALL OF THEM", "N.P.    ONE (6 FT)"][i], 0.17, Color("e8e0b8") if i < 3 else Color("ffd84a"), "pc")
		"payroll":
			m.size = v(1.8, 0, 0.1)
			m.box(v(0, 1.5, 0.03), v(1.8, 1.3, 0.04), WHITE)
			m.bar(v(-0.7, 1.05, 0.06), v(-0.2, 1.4, 0.06), 0.02, Color("c83a2a")).bar(v(-0.2, 1.4, 0.06), v(0.2, 1.3, 0.06), 0.02, Color("c83a2a")).bar(v(0.2, 1.3, 0.06), v(0.75, 1.95, 0.06), 0.02, Color("c83a2a"))
			m.say(v(-0.2, 1.98, 0.055), v(0, 0, 0), "SEED", 0.2, BLACK)
		"goldmould":
			m.size = v(1.1, 1.4, 0.7)
			m.box(v(0, 0.45, 0), v(1.0, 0.9, 0.6), Color("5a3a2a"), 1).box(v(0, 0.96, 0), v(0.8, 0.1, 0.42), GOLD, 0, 0.35).bar(v(-0.22, 1.03, 0.04), v(0.22, 1.03, -0.04), 0.07, GOLD.darkened(0.35), 0, 0.1, 7)
			m.box(v(0, 0.6, 0.31), v(0.6, 0.22, 0.02), GOLD).say(v(0, 0.6, 0.325), v(0, 0, 0), "1961", 0.17, BLACK).light(v(0, 1.4, 0.5), Color("ffd870"), 0.8, 2.6)
		"founder": # his portrait. The hat's very tall in it
			m.size = v(1.6, 0, 0.1)
			m.box(v(0, 1.75, 0.03), v(1.6, 2.1, 0.07), GOLD, 1, 0.1).box(v(0, 1.75, 0.07), v(1.4, 1.9, 0.02), Color("4a6a5a"))
			m.ball(v(0, 1.1, 0.085), v(0.52, 0.4, 0.02), Color("d8a030")).ball(v(0, 1.62, 0.09), v(0.24, 0.29, 0.02), Color("e8b898")).soft(v(0, 2.18, 0.09), v(0.42, 0.72, 0.03), 0.1, WHITE)
			for x: float in [-0.09, 0.09]: m.ball(v(x, 1.68, 0.11), v(0.03, 0.035, 0.01), BLACK)
			m.box(v(0, 1.55, 0.112), v(0.26, 0.06, 0.012), WHITE)
		"plantgate":
			m.size = v(0, 0, 0)
			for x: float in [-1.6, 1.6]: m.box(v(x, 1.4, 0.2), v(0.3, 2.8, 0.3), Color("d8a030"))
			m.box(v(0, 2.75, 0.2), v(4.4, 0.7, 0.2), Color("a8492e")).say(v(0, 2.85, 0.32), v(0, 0, 0), "BATTERBY'S", 0.4, Color("ffe8a0")).say(v(0, 2.52, 0.32), v(0, 0, 0), "FINE BREADED GOODS, SINCE 1961", 0.13, Color("ffe8a0"))
			for x: float in [-2.0, 2.0]: m.ball(v(x, 3.2, 0.2), v(0.16, 0.16, 0.16), Color("ffe08a"), 0, 1.4)
		"turnstile":
			m.size = v(0.9, 1.1, 0.4)
			m.box(v(-0.35, 0.5, 0), v(0.2, 1.0, 0.36), STEEL)
			for i in 3: m.bar(v(-0.24, 0.9, 0), v(0.4, 0.9 + sin(i * TAU / 3) * 0.32, cos(i * TAU / 3) * 0.32), 0.028, STEEL)
		"egghair": # a chair, for somebody with nothing to prove
			m.size = v(1.0, 1.5, 1.0)
			m.cyl(v(0, 0, 0), 0.36, 0.3, 0.05, STEEL, 0, 0, 16).bar(v(0, 0.04, 0), v(0, 0.4, 0), 0.05, STEEL).ball(v(0, 0.85, -0.14), v(0.5, 0.62, 0.4), WHITE).ball(v(0, 0.88, 0.02), v(0.41, 0.5, 0.36), Color("d8a030"), 15)
		"tendertruck":
			m.size = v(1.9, 2.4, 4.6)
			m.box(v(0, 0.5, 0), v(1.7, 0.3, 4.4), Color("5a3a2a")).box(v(0, 1.05, 1.7), v(1.6, 0.9, 1.0), Color("f4e8d0")).box(v(0, 1.25, 2.21), v(1.3, 0.45, 0.03), Color("2a3a44"), 0, 0.15)
			m.bar(v(0, 1.75, -1.7), v(0, 1.85, 1.6), 0.72, Color("d8983a"), 12, 0.05, 12, 0.6)
			for i in 40: m.ball(v(cos(i * 2.4) * 0.68, 1.8 + sin(i * 2.4) * 0.68, -1.9 + i * 0.09), v(0.12, 0.1, 0.12), Color("e8b04a") if i % 2 else Color("b8762a"), 12, 0.05, 4, 6)
			m.ball(v(0, 1.75, -1.75), v(0.7, 0.7, 0.45), Color("d8983a"), 12, 0.05).ball(v(0, 1.85, 1.65), v(0.58, 0.58, 0.45), Color("d8983a"), 12, 0.05)
			for q: Vector3 in [v(-0.85, 0.38, 1.5), v(0.85, 0.38, 1.5), v(-0.85, 0.38, -1.4), v(0.85, 0.38, -1.4)]: m.at(q, v(0, 0, 90)).cyl(v(0, -0.1, 0), 0.38, 0.38, 0.2, BLACK, 0, 0, 14).at()
			for x: float in [-1.0, 1.0]: m.at(v(x * 0.87, 0.52, -0.2), v(0, x * 90, 0)).say(v(0, 0, 0), v(0, 0, 0), "BATTERBY'S", 0.26, Color("ffe8a0")).at()
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)


static func turnip(m: Kit.Mesher, at: Vector3) -> void:
	m.ball(at, v(0.11, 0.1, 0.11), Color("ece4e0")).ball(at + v(0, 0.04, 0), v(0.095, 0.075, 0.095), Color("a04a8a"))
	for i in 3: m.bar(at + v(0, 0.09, 0), at + v(cos(i * 2.1) * 0.07, 0.24, sin(i * 2.1) * 0.07), 0.02, Color("5a8a3a"), 6, 0, 5, 0.035)

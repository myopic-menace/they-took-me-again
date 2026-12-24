class_name Props21
## Everything an airport needs, if you don't look at it too hard.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const NAVY := Color("24405e")
const HAIRS := ["6a4a2c", "c8a04a", "2a2220", "a8542a", "c8c4c0", "d86a9a", "8a6a4a", "3a6ac8"]


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	var small: String = o.get("u", "")
	var w: float = o.get("w", 2.0)
	match kind:
		"hp_sign": # seven letters. There's room for eight
			m.size = v(0, 0, 0)
			m.box(v(-0.9, 3.55, 0), v(13.6, 1.9, 0.14), Color("e4e8ea"), 9).box(v(-0.9, 2.55, 0.02), v(13.7, 0.12, 0.2), NAVY).box(v(-0.9, 4.55, 0.02), v(13.7, 0.12, 0.2), NAVY)
			for i in 7: m.say(v(-4.7 + i * 1.72 + (0.12 if i > 1 else 0.0), 3.55, 0.12), v(0, 0, 0), "AIRPORT"[i], 1.75, Color("2a6ac8"))
			# where it was, the paint's a bit cleaner
			m.box(v(-6.8, 3.55, 0.08), v(0.24, 1.25, 0.01), WHITE).box(v(-6.1, 3.55, 0.08), v(0.24, 1.25, 0.01), WHITE).box(v(-6.45, 3.55, 0.08), v(0.5, 0.22, 0.01), WHITE)
			for q: Array in [[-6.8, 4.1], [-6.1, 3.0], [-6.1, 4.1]]: m.ball(v(q[0], q[1], 0.1), v(0.04, 0.04, 0.03), Color("8a5a3a"))
			for x: float in [-6.0, -3.0, 0.0, 3.0, 5.0]: m.bar(v(x, 2.7, -0.1), v(x, 2.4, -0.5), 0.05, STEEL)
		"hp_h":
			m.size = v(0, 0, 0)
			m.box(v(-0.35, 0, 0), v(0.26, 1.3, 0.1), Color("2a6ac8"), 0, 0.5).box(v(0.35, 0, 0), v(0.26, 1.3, 0.1), Color("2a6ac8"), 0, 0.5).box(v(0, 0, 0), v(0.5, 0.24, 0.1), Color("2a6ac8"), 0, 0.5)
		"hp_bush": # leaves, mostly
			m.size = v(1.8, 1.1, 0.8)
			for i in 9: m.ball(v(-0.8 + (i % 5) * 0.4, 0.3 + (i / 5) * 0.35, sin(i * 2.1) * 0.25 - 0.15), v(0.4, 0.34, 0.36), Color("3a6a34").lightened((i % 3) * 0.05), 15)
			m.at(v(0.05, 0.62, 0.3), v(-14, 0, 24)).box(v(-0.35, 0, 0), v(0.26, 1.3, 0.12), Color("2a5a9a")).box(v(0.35, 0, 0), v(0.26, 1.3, 0.12), Color("2a5a9a")).box(v(0, 0, 0), v(0.5, 0.24, 0.12), Color("2a5a9a")).at()
			for i in 5: m.ball(v(-0.5 + i * 0.27, 0.35 + (i * 3 % 5) * 0.16, 0.42), v(0.17, 0.13, 0.08), Color("4a7a3a"), 15)
		"hp_tower": # for weddings
			m.size = v(2.4, 3, 2.4)
			m.cyl(v(0, 0, 0), 1.1, 0.75, 5.4, Color("d8dcde"), 13, 0, 14).cyl(v(0, 0, 0), 1.3, 1.2, 0.5, Color("8a9298"), 13, 0, 14)
			m.cyl(v(0, 5.2, 0), 1.9, 1.75, 1.0, Color("e87a9a"), 0, 0, 20).ball(v(0, 6.2, 0), v(1.76, 1.1, 1.76), Color("e87a9a")).cyl(v(0, 5.12, 0), 1.96, 1.96, 0.16, STEEL, 0, 0, 20).cyl(v(0, 5.6, 0), 1.86, 1.84, 0.3, Color("bfe8f8"), 0, 0.3, 20)
			m.bar(v(0, 7.2, 0), v(0, 8.2, 0), 0.05, STEEL).ball(v(0, 8.25, 0), v(0.12, 0.12, 0.12), Color("ff4a3a"), 0, 1.5).bar(v(1.7, 6.0, 0.4), v(2.1, 4.4, 0.6), 0.05, BLACK)
		"hp_sock":
			m.size = v(0.4, 3, 0.4)
			m.bar(v(0, 0, 0), v(0, 3.6, 0), 0.05, WHITE)
			for i in 7: m.bar(v(0, 3.5, 0), v(1.6 + (i % 3) * 0.2, 3.2 + (i % 4) * 0.14, -0.2 + i * 0.07), 0.13, Color("c8762a"), 15, 0, 6, 0.02)
		"hp_cart":
			m.size = v(1.8, 1.4, 0.9)
			m.box(v(0, 0.22, 0), v(1.8, 0.08, 0.85), STEEL).bar(v(-0.9, 0.2, -0.3), v(-0.9, 1.3, -0.3), 0.03, STEEL).bar(v(-0.9, 0.2, 0.3), v(-0.9, 1.3, 0.3), 0.03, STEEL).bar(v(-0.9, 1.3, -0.3), v(-0.9, 1.3, 0.3), 0.03, STEEL)
			for q: Array in [[-0.5, 0.52, 0.7, "8a3a3a"], [0.35, 0.46, 0.75, "3a6a5a"], [-0.4, 0.98, 0.6, "b8863a"], [0.3, 0.86, 0.6, "3a4a7a"], [0.1, 1.22, 0.7, "7a5a8a"]]: m.soft(v(q[0], q[1], 0), v(q[2], 0.42, 0.7), 0.06, Color(q[3]), 15)
			m.ball(v(0.5, 1.1, 0.3), v(0.14, 0.05, 0.1), Color("5a8a3a"), 15).box(v(0.1, 1.22, 0.36), v(0.36, 0.16, 0.02), WHITE)
			for x: float in [-0.7, 0.7]: m.ball(v(x, 0.1, 0.35), v(0.1, 0.1, 0.05), BLACK)
		"hp_lot":
			m.size = v(0.5, 1.3, 0.2)
			m.bar(v(0, 0, 0), v(0, 0.9, 0), 0.04, STEEL).box(v(0, 1.35, 0.02), v(1.7, 0.9, 0.05), NAVY).say(v(0, 1.55, 0.06), v(0, 0, 0), "SHORT STAY 40m", 0.2, WHITE).say(v(0, 1.22, 0.06), v(0, 0, 0), "LONG STAY: HIGHLIGHTS", 0.15, Color("ffd040"))
		"hp_desk":
			m.size = v(w, 1.2, 0.9)
			m.box(v(0, 0.55, 0), v(w, 1.1, 0.8), NAVY).box(v(0, 1.12, 0.03), v(w + 0.1, 0.07, 0.95), Color("d8dce0")).box(v(0, 0.6, 0.42), v(w, 0.16, 0.02), Color("e87a9a")).say(v(0, 0.86, 0.43), v(0, 0, 0), "CHECK-IN  &  WASH", 0.26, WHITE)
			m.box(v(-1.6, 1.36, -0.1), v(0.6, 0.42, 0.08), BLACK).box(v(0.3, 1.18, 0.1), v(0.7, 0.05, 0.46), Color("8a2f36")).box(v(0.3, 1.21, 0.1), v(0.66, 0.02, 0.42), WHITE).ball(v(1.0, 1.2, 0.15), v(0.09, 0.07, 0.09), Color("e8b83a")).cyl(v(1.6, 1.16, 0.1), 0.12, 0.2, 0.12, Color("bfe0e8"), 0, 0, 14)
			for i in 6: m.ball(v(1.55 + (i % 3) * 0.06, 1.28, 0.05 + (i / 3) * 0.08), v(0.04, 0.03, 0.04), Color("a8e8c8"))
		"hp_poster":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.6, 0.02), v(1.3, 1.7, 0.03), WHITE).box(v(0, 1.6, 0.03), v(1.2, 1.6, 0.03), col).ball(v(0, 1.55, 0.05), v(0.26, 0.32, 0.02), Color("f0c8a8")).ball(v(0, 1.74, 0.055), v(0.36, 0.24, 0.02), Color(HAIRS[tag.length() % 8])).say(v(0, 2.2, 0.07), v(0, 0, 0), tag, minf(0.26, 1.9 / maxf(tag.length(), 1)), WHITE).say(v(0, 0.98, 0.07), v(0, 0, 0), small, 0.17, WHITE, "hand")
		"hp_board":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.95, 0.04), v(3.4, 1.25, 0.1), BLACK).say(v(0, 2.42, 0.1), v(0, 0, 0), "DEPARTURES", 0.22, Color("ffc040"))
			var rows := [["2:15  TRIM", "BOARDING", "5affa0"], ["2:40  PERM", "DELAYED", "ffb040"], ["3:00  BANGS", "CANCELLED", "ff6a5a"], ["DENVER", "ASK TOM", "8ac8ff"]]
			for i in 4: m.say(v(-0.75, 2.16 - i * 0.2, 0.1), v(0, 0, 0), rows[i][0], 0.17, Color("ffe8a0")).say(v(0.85, 2.16 - i * 0.2, 0.1), v(0, 0, 0), rows[i][1], 0.17, Color(rows[i][2]))
		"hp_arch":
			m.size = v(0, 0, 0)
			for x: float in [-0.75, 0.75]: m.box(v(x, 1.1, 0), v(0.2, 2.2, 0.55), Color("d0d4d8"))
			m.box(v(0, 2.25, 0), v(1.7, 0.3, 0.55), Color("d0d4d8")).box(v(0, 2.25, 0.29), v(0.9, 0.16, 0.02), Color("5affa0"), 0, 1.0)
		"hp_belt":
			m.size = v(4.0, 1.3, 1.0)
			m.box(v(0, 0.4, 0), v(4.0, 0.8, 0.8), Color("4a5058")).box(v(0, 0.82, 0), v(4.0, 0.05, 0.66), BLACK).box(v(0, 1.2, 0), v(1.5, 0.8, 0.95), Color("d8d4c8")).box(v(0, 1.05, 0.49), v(1.2, 0.36, 0.01), Color("3a7ac8")).say(v(0, 1.45, 0.5), v(0, 0, 0), "X-RAY-ISH", 0.17, BLACK)
			for x: float in [-1.4, 1.4]: m.box(v(x, 0.9, 0), v(0.6, 0.12, 0.5), Color("8a929a"))
			for i in 9: m.bar(v(-1.55 + i * 0.04, 0.98, -0.15 + (i % 4) * 0.1), v(-1.5 + i * 0.05, 0.98, -0.05 + (i % 4) * 0.1), 0.01, BLACK, 0, 0, 4)
		"hp_dryers": # one, two, three, four
			m.size = v(5.4, 2.0, 1.4)
			for i in 4:
				var x := -2.0 + i * 1.35
				m.soft(v(x, 0.5, 0.2), v(0.8, 0.26, 0.8), 0.1, Color("e87a9a"), 15).soft(v(x, 0.95, -0.14), v(0.76, 0.8, 0.2), 0.08, Color("e87a9a"), 15).cyl(v(x, 0, 0.2), 0.3, 0.1, 0.4, STEEL)
				m.bar(v(x, 0.4, -0.45), v(x, 1.9, -0.45), 0.05, STEEL).bar(v(x, 1.9, -0.45), v(x, 1.95, 0.05), 0.05, STEEL).cyl(v(x, 1.4, 0.1), 0.42, 0.38, 0.4, Color("d8dce2"), 0, 0, 18).ball(v(x, 1.8, 0.1), v(0.385, 0.3, 0.385), Color("d8dce2")).cyl(v(x, 1.36, 0.1), 0.44, 0.44, 0.06, NAVY, 0, 0, 18).ball(v(x + 0.2, 1.72, 0.4), v(0.05, 0.05, 0.03), Color("ff5a3a") if i % 2 else Color("5affa0"), 0, 1.2)
			m.box(v(0.7, 0.66, 0.3), v(0.3, 0.02, 0.22), Color("e8d040"))
		"hp_hair":
			m.size = v(1.4, 0.5, 1.0)
			for i in 34: m.ball(v(cos(i * 2.4) * 0.11 * sqrt(i), 0.34 - i * 0.008, sin(i * 2.4) * 0.09 * sqrt(i)), v(0.17, 0.09, 0.14), Color(HAIRS[i * 5 % 8]), 15)
			for i in 14: m.bar(v(cos(i * 1.7) * 0.5, 0.12, sin(i * 1.7) * 0.4), v(cos(i * 1.7) * 0.8, 0.03, sin(i * 1.7) * 0.62), 0.02, Color(HAIRS[i % 8]), 15, 0, 4, 0.004)
		"hp_duty":
			m.size = v(2.6, 1.9, 0.5)
			m.box(v(0, 0.95, -0.1), v(2.6, 1.9, 0.3), WHITE).box(v(0, 2.05, 0), v(2.6, 0.34, 0.4), NAVY).say(v(0, 2.05, 0.21), v(0, 0, 0), "DUTY FREE", 0.27, WHITE)
			for y in 3:
				m.box(v(0, 0.35 + y * 0.5, 0.1), v(2.5, 0.04, 0.36), STEEL)
				for i in 9: m.cyl(v(-1.1 + i * 0.27, 0.37 + y * 0.5, 0.12), 0.07, 0.055, 0.26, Color(["e87a9a", "8ac8e8", "c8e88a", "e8c85a"][(i / 3 + y) % 4]), 0, 0, 8).cyl(v(-1.1 + i * 0.27, 0.63 + y * 0.5, 0.12), 0.03, 0.03, 0.06, WHITE, 0, 0, 6)
		"hp_mirror": # some guy
			m.size = v(3.4, 2.4, 0.5)
			m.box(v(0, 1.75, 0), v(3.4, 1.7, 0.1), Color("c89a5a")).box(v(0, 1.75, 0.05), v(3.0, 1.35, 0.04), Color("a8d0e8"), 0, 0.25)
			for i in 9:
				for y: float in [0.98, 2.52]: m.ball(v(-1.58 + i * 0.395, y, 0.09), v(0.07, 0.07, 0.07), Color("fff4c8"), 0, 1.3)
			for y: float in [1.4, 1.75, 2.1]:
				for x: float in [-1.58, 1.58]: m.ball(v(x, y, 0.09), v(0.07, 0.07, 0.07), Color("fff4c8"), 0, 1.3)
			m.box(v(0, 0.82, 0.2), v(3.2, 0.08, 0.55), WHITE)
			for i in 7: m.cyl(v(-1.3 + i * 0.4, 0.86, 0.2), 0.05, 0.04, 0.16 + (i % 3) * 0.05, Color(["3a7ac8", "e87a9a", "e8c85a"][i % 3]), 0, 0, 8)
			m.light(v(0, 1.8, 1.0), Color("fff0d8"), 1.5, 5.0)
		"hp_seat": # up AND down
			m.size = v(1.0, 1.0, 1.0)
			m.cyl(v(0, -0.9, 0), 0.12, 0.12, 1.3, STEEL).cyl(v(0, 0, 0), 0.42, 0.3, 0.1, STEEL, 0, 0, 16).soft(v(0, 0.52, 0.1), v(0.86, 0.22, 0.86), 0.09, Color("a82a3a"), 15).soft(v(0, 1.0, -0.34), v(0.8, 0.9, 0.2), 0.09, Color("a82a3a"), 15).soft(v(0, 1.6, -0.36), v(0.4, 0.24, 0.16), 0.07, Color("a82a3a"), 15)
			for x: float in [-0.5, 0.5]: m.soft(v(x, 0.82, 0.05), v(0.14, 0.1, 0.66), 0.04, BLACK).bar(v(x, 0.5, 0.1), v(x, 0.8, 0.1), 0.03, STEEL)
			m.bar(v(0.5, 0.35, 0.2), v(0.85, 0.7, 0.3), 0.025, STEEL).ball(v(0.86, 0.73, 0.3), v(0.06, 0.06, 0.06), Color("e8b83a")).box(v(0, 0.2, 0.75), v(0.6, 0.05, 0.3), STEEL)
		"hp_tray":
			m.size = v(0.8, 1.0, 0.6)
			m.box(v(0, 0.85, 0), v(0.8, 0.05, 0.6), STEEL).bar(v(0, 0.05, 0), v(0, 0.85, 0), 0.04, STEEL).cyl(v(0, 0, 0), 0.32, 0.28, 0.05, STEEL)
			m.cyl(v(-0.15, 0.87, 0), 0.11, 0.11, 0.3, Color("4a9ae8"), 0, 0.4, 14)
			for i in 5: m.box(v(-0.22 + i * 0.035, 1.18, 0), v(0.018, 0.28, 0.05), BLACK)
			m.bar(v(0.1, 0.89, 0.1), v(0.3, 0.89, -0.1), 0.02, Color("d8e0e8")).bar(v(0.12, 0.89, -0.1), v(0.32, 0.89, 0.1), 0.02, Color("d8e0e8")).soft(v(0.2, 0.95, 0.2), v(0.1, 0.1, 0.2), 0.03, Color("e87a9a"))
		"hp_heads": # look, but don't
			m.size = v(2.3, 2.3, 0.6)
			m.box(v(0, 1.1, -0.24), v(2.3, 2.2, 0.08), Color("5a4636"), 1)
			for y in 3:
				m.box(v(0, 0.3 + y * 0.72, 0), v(2.3, 0.05, 0.5), Color("6a5442"), 1)
				for i in 4:
					var k: int = i + y * 3 + o.get("n", 0) * 5
					var at := v(-0.84 + i * 0.56, 0.33 + y * 0.72, 0.02)
					var hc := Color(HAIRS[k % 8])
					m.cyl(at, 0.09, 0.05, 0.12, Color("f0e4d8")).ball(at + v(0, 0.24, 0), v(0.12, 0.15, 0.125), Color("f0e4d8"))
					match k % 5:
						0: m.ball(at + v(0, 0.35, -0.02), v(0.19, 0.15, 0.18), hc, 15)
						1: m.ball(at + v(0, 0.32, -0.02), v(0.14, 0.1, 0.14), hc, 15).cyl(at + v(0, 0.34, -0.02), 0.13, 0.05, 0.26, hc, 15, 0, 12)
						2: m.soft(at + v(0, 0.2, -0.09), v(0.3, 0.36, 0.13), 0.06, hc, 15).ball(at + v(0, 0.33, 0), v(0.14, 0.08, 0.14), hc, 15)
						3: m.box(at + v(0, 0.42, -0.02), v(0.04, 0.2, 0.26), hc)
						4: m.ball(at + v(0, 0.33, -0.01), v(0.14, 0.09, 0.14), hc, 15).ball(at + v(-0.14, 0.24, 0), v(0.07, 0.08, 0.07), hc, 15).ball(at + v(0.14, 0.24, 0), v(0.07, 0.08, 0.07), hc, 15)
					m.box(at + v(0, -0.05, 0.25), v(0.3, 0.09, 0.01), WHITE)
		"hp_carousel": # round and round
			m.size = v(8.6, 1.0, 3.6)
			m.soft(v(0, 0.28, 0), v(8.6, 0.56, 3.6), 0.28, Color("8a9298"), 0).soft(v(0, 0.5, 0), v(8.3, 0.2, 3.3), 0.1, BLACK).soft(v(0, 0.55, 0), v(6.4, 0.5, 1.4), 0.24, Color("b8c0c4"))
			for i in 30:
				var a := i * TAU / 30.0
				m.box(v(cos(a) * 3.65, 0.605, sin(a) * 1.2), v(0.05, 0.012, 0.6), Color("4a4e54"))
			m.soft(v(1.6, 0.86, 1.2), v(0.8, 0.5, 0.36), 0.06, Color("c86a3a"), 15).bar(v(1.45, 1.12, 1.2), v(1.75, 1.12, 1.2), 0.025, BLACK).box(v(1.6, 0.86, 1.39), v(0.3, 0.16, 0.01), WHITE)
			m.bar(v(0, 0.7, 0), v(0, 2.3, 0), 0.06, STEEL).box(v(0, 2.3, 0), v(1.9, 0.6, 0.14), NAVY).say(v(0, 2.4, 0.08), v(0, 0, 0), "BAGGAGE CLAIM", 0.19, WHITE).say(v(0, 2.16, 0.08), v(0, 0, 0), "(AND CAPES)", 0.16, Color("ffd040"))
		"hp_backdrop":
			m.size = v(9.0, 3, 0.6)
			m.box(v(0, 1.7, 0), v(9.0, 3.4, 0.14), Color("3a2a5a")).box(v(0, 3.4, 0.05), v(9.2, 0.14, 0.24), Color("e8b83a"))
			for i in 22: m.ball(v(-4.2 + (i * 37 % 84) * 0.1, 0.5 + (i * 23 % 27) * 0.1, 0.09), v(0.05, 0.05, 0.02), Color("fff0b0"), 0, 1.4)
			m.say(v(0, 2.5, 0.1), v(0, 0, 0), "ARRIVALS", 0.95, Color("ffd86a")).say(v(0, 1.8, 0.1), v(0, 0, 0), "the autumn collection", 0.42, WHITE, "hand")
			for x: float in [-4.0, 4.0]: m.bar(v(x, 3.4, 0), v(x, 4.2, 0.7), 0.05, STEEL).ball(v(x, 4.15, 0.8), v(0.2, 0.2, 0.2), Color("fff8e0"), 0, 1.6).light(v(x * 0.6, 3.2, 3.0), Color("fff0d8"), 2.6, 9.0)
		"hp_strip":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.02, 0), v(3.4, 0.05, 17.0), Color("e4e0ea"))
			for i in 5: m.box(v(0, 0.05, -6.0 + i * 3.2), v(0.22, 0.01, 1.6), Color("b8b0c4"))
			for i in 14:
				for x: float in [-1.72, 1.72]: m.ball(v(x, 0.08, -8.2 + i * 1.26), v(0.09, 0.07, 0.09), Color("fff4a0"), 0, 1.7)
			for z: float in [-3.0, 4.0]: m.light(v(0, 2.2, z), Color("fff4e0"), 1.8, 7.0)
		"hp_x":
			m.size = v(0, 0, 0)
			m.at(v(0, 0.06, 0), v(0, 45, 0)).box(v(0, 0, 0), v(0.9, 0.01, 0.14), Color("e83a5a")).box(v(0, 0, 0), v(0.14, 0.01, 0.9), Color("e83a5a")).at()
		"dc_kit": # it's been ready since 1998
			m.size = v(1.0, 0.8, 0.7)
			m.box(v(0, 0.35, 0), v(1.0, 0.7, 0.7), Color("6a7a4a"), 17).box(v(0, 0.72, 0), v(1.06, 0.06, 0.76), Color("5a6a3c")).say(v(0, 0.44, 0.36), v(0, 0, 0), "IN CASE", 0.2, WHITE).say(v(0, 0.22, 0.36), v(0, 0, 0), "OF END", 0.2, WHITE)
			m.soft(v(-0.1, 0.88, 0), v(0.7, 0.18, 0.16), 0.05, Color("e8702a")).cyl(v(0.05, 0.94, 0), 0.12, 0.12, 0.2, Color("4a9ae8"), 0, 0, 10).bar(v(0.2, 0.88, 0), v(0.5, 0.9, 0), 0.04, Color("e8d02a")).light(v(0, 1.2, 0.5), Color("ffe0b0"), 1.0, 3.5)
		"dc_sacks":
			m.size = v(1.7, 1.1, 0.9)
			for q: Array in [[-0.45, 0.3, 0.0], [0.42, 0.3, 0.1], [0.0, 0.82, 0.0]]: m.soft(v(q[0], q[1], q[2]), v(0.82, 0.56, 0.6), 0.2, Color("b8986a"), 15).say(v(q[0], q[1] + 0.06, q[2] + 0.31), v(0, 0, 0), "SLEEPY JOE", 0.13, Color("3a2a1a")).say(v(q[0], q[1] - 0.09, q[2] + 0.31), v(0, 0, 0), "half price", 0.12, Color("a83232"), "hand")
		"dc_pot": # a pot, and a little light to find it by
			m.size = v(0.7, 0.9, 0.7)
			m.box(v(0, 0.35, 0), v(0.7, 0.7, 0.6), Color("7a5a3a"), 1).box(v(0, 0.72, 0), v(0.76, 0.05, 0.66), Color("8a6a48"), 1).cyl(v(0, 0.75, 0), 0.16, 0.18, 0.05, BLACK, 0, 0, 14).cyl(v(0, 0.8, 0), 0.17, 0.12, 0.24, Color("3a2010"), 0, 0.15, 14).cyl(v(0, 1.04, 0), 0.12, 0.14, 0.05, Color("d8dce0"), 0, 0, 14).bar(v(0.15, 1.0, 0), v(0.27, 0.95, 0), 0.02, BLACK).bar(v(0.27, 0.95, 0), v(0.2, 0.84, 0), 0.02, BLACK)
			var how: String = o.get("how", "")
			var board: Color = {"": Color("b8481c"), "dry": Color("3a3e44"), "decaf": Color("2a5ab8")}[how]
			m.bar(v(-0.3, 0.7, -0.25), v(-0.3, 1.9, -0.25), 0.025, STEEL).box(v(0, 1.9, -0.25), v(1.0 if how != "decaf" else 1.2, 0.42, 0.05), board, 0, 0.12 if how != "dry" else 0.0).say(v(0, 1.9, -0.21), v(0, 0, 0), {"": "HOT", "dry": "WAIT", "decaf": "DECAF"}[how], 0.3, WHITE if how != "dry" else Color("8a8e94"))
			if how != "dry":
				m.light(v(0, 1.4, 0.4), Color("ffb060") if how == "" else Color("7ab0ff"), 1.8, 5.0)
				for i in 3: m.ball(v(sin(i * 2.0) * 0.04, 1.2 + i * 0.14, 0), v(0.05 + i * 0.015, 0.06, 0.05), Color("f0f0f0"), 0, 0.4)
		"dc_urn": # forty gallons
			m.size = v(1.3, 1.6, 1.3)
			for i in 4: m.ball(v(cos(i * TAU / 4 + 0.78) * 0.5, 0.12, sin(i * TAU / 4 + 0.78) * 0.5), v(0.12, 0.12, 0.08), BLACK)
			m.box(v(0, 0.28, 0), v(1.2, 0.08, 1.2), STEEL).cyl(v(0, 0.32, 0), 0.55, 0.55, 1.35, Color("d8dce2"), 0, 0, 20).ball(v(0, 1.67, 0), v(0.55, 0.22, 0.55), Color("c8ccd4")).ball(v(0, 1.92, 0), v(0.08, 0.08, 0.08), BLACK).cyl(v(0, 0.62, 0), 0.57, 0.57, 0.1, Color("c8843a"), 0, 0, 20).bar(v(0, 0.55, 0.5), v(0, 0.55, 0.78), 0.05, BLACK)
			m.box(v(0, 1.2, 0.55), v(0.6, 0.4, 0.04), WHITE).say(v(0, 1.28, 0.58), v(0, 0, 0), "REAL", 0.2, Color("a83232")).say(v(0, 1.1, 0.58), v(0, 0, 0), "1999", 0.16, BLACK)
			for i in 9: m.bar(v(-0.5 - i * 0.12, 0.5 - i * 0.045 + sin(i) * 0.05, 0.1 - i * 0.12), v(-0.62 - i * 0.12, 0.455 - i * 0.045 + sin(i + 1) * 0.05, -0.02 - i * 0.12), 0.05, Color("3a8a4a"), 0, 0, 6)
		_:
			Props22.build(kind, m, o)

class_name NwProps
extends RefCounted
## What the night shifts need. (nights.gd, nw_places.gd)

const STEEL := Color("8a9298")
const WOOD := Color("8a6440")
const BLACK := Color("1c1a20")
const GOLD := Color("d8a840")
const WHITE := Color("f0ece0")
const RED := Color("b8443a")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("nw_"): return false
	var tag := str(o.get("t", ""))
	match kind:
		"nw_board": # cards, on a board, in the street
			m.size = v(1.4, 2.0, 0.3)
			for x: float in [-0.75, 0.75]: m.bar(v(x, 0, 0), v(x, 2.0, 0), 0.06, WOOD, 1)
			m.box(v(0, 1.35, 0), v(1.6, 1.1, 0.07), Color("6a4a34"), 1).box(v(0, 1.3, 0.04), v(1.46, 0.86, 0.02), Color("c89a64"), 15).gable(v(0, 1.94, 0), v(1.9, 0.26, 0.5), Color("3a3a5a"))
			m.box(v(0, 1.83, 0.05), v(1.3, 0.2, 0.02), Color("2a2a44")).say(v(0, 1.83, 0.065), v(0, 0, 0), "NIGHT WORK", 0.16, Color("ffe08a"))
			for i in 5: m.at(v(-0.52 + (i % 3) * 0.5, 1.48 - (i / 3) * 0.4, 0.06), v(0, 0, (i * 37) % 13 - 6)).box(v(0, 0, 0), v(0.38, 0.28, 0.01), [WHITE, Color("f0e0a0"), Color("a8d0e8"), Color("e8b0c0"), Color("b8e0a8")][i]).box(v(0, 0.05, 0.007), v(0.28, 0.02, 0.003), BLACK).box(v(0, -0.02, 0.007), v(0.22, 0.02, 0.003), BLACK).ball(v(0, 0.12, 0.01), v(0.02, 0.02, 0.02), RED).at()
		"nw_clock":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.45, 0.08), v(0.5, 0.7, 0.16), Color("5a6a5a")).box(v(0, 1.62, 0.165), v(0.3, 0.3, 0.01), WHITE).bar(v(0, 1.62, 0.175), v(0, 1.73, 0.175), 0.008, BLACK).bar(v(0, 1.62, 0.175), v(0.07, 1.6, 0.175), 0.008, BLACK).box(v(0, 1.3, 0.165), v(0.3, 0.04, 0.02), BLACK)
			m.box(v(0.52, 1.45, 0.03), v(0.34, 0.6, 0.05), WOOD, 1)
			for i in 4: m.box(v(0.52, 1.26 + i * 0.13, 0.07), v(0.26, 0.1, 0.01), [WHITE, Color("f0e0a0")][i % 2])
		"nw_clockpost":
			m.size = v(0.3, 1.5, 0.3)
			m.bar(v(0, 0, 0), v(0, 1.6, 0), 0.07, WOOD, 1).bar(v(0, 1.5, 0), v(0.34, 1.5, 0), 0.04, WOOD, 1).cyl(v(0.32, 1.14, 0), 0.13, 0.08, 0.24, GOLD, 0, 0.1, 10).ball(v(0.32, 1.12, 0), v(0.03, 0.04, 0.03), BLACK)
		"nw_roller": # they've been going round since Tuesday
			m.size = v(1.1, 1.3, 0.6)
			m.box(v(0, 0.45, 0), v(1.1, 0.9, 0.6), RED).box(v(0, 0.95, 0), v(1.0, 0.1, 0.5), STEEL)
			for i in 5: m.at(v(0, 1.04, -0.18 + i * 0.09), v(0, 0, 90)).cyl(v(0, -0.3, 0), 0.035, 0.035, 0.6, Color("b85a3a").darkened(i * 0.05), 0, 0, 8).at()
			m.box(v(0, 1.45, -0.26), v(1.0, 0.3, 0.04), Color("ffe08a"), 0, 0.5).say(v(0, 1.45, -0.235), v(0, 0, 0), "HOT DOGS", 0.18, RED)
		"nw_fuse":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.4, 0.06), v(0.6, 0.8, 0.12), STEEL)
			for i in 8: m.box(v(-0.14 + (i % 2) * 0.28, 1.66 - (i / 2) * 0.16, 0.13), v(0.18, 0.09, 0.03), BLACK)
			m.say(v(0, 1.88, 0.07), v(0, 0, 0), "DON'T", 0.12, RED)
		"nw_slot": # books come back in the night
			m.size = v(0, 0, 0)
			m.box(v(0, 1.0, 0.03), v(1.2, 1.2, 0.06), WOOD, 1).box(v(0, 1.2, 0.065), v(0.7, 0.12, 0.02), BLACK).say(v(0, 1.45, 0.07), v(0, 0, 0), "RETURNS", 0.16, WHITE).box(v(0, 0.25, 0.4), v(1.0, 0.5, 0.7), Color("5a4030"), 1)
			for i in 6: m.at(v(-0.35 + (i % 3) * 0.32, 0.54 + (i / 3) * 0.06, 0.35 + (i % 2) * 0.12), v(0, i * 40, 6)).box(v(0, 0, 0), v(0.26, 0.05, 0.19), [RED, GOLD, Color("4a7aa8")][i % 3]).at()
		"nw_cartload":
			m.size = v(1.0, 1.0, 0.5)
			for y: float in [0.3, 0.75]: m.box(v(0, y, 0), v(1.0, 0.05, 0.46), WOOD, 1)
			for x: float in [-0.48, 0.48]: m.bar(v(x, 0.05, 0), v(x, 1.0, 0), 0.03, STEEL)
			for i in 14: m.box(v(-0.42 + (i % 7) * 0.13, 0.46 + (i / 7) * 0.45, 0), v(0.1, 0.26 + (i % 3) * 0.03, 0.3), [RED, GOLD, Color("4a7aa8"), Color("5a9a6a"), Color("8a5a8a")][i % 5])
		"nw_aisle": # hung over the shelf
			m.size = v(0, 0, 0)
			m.box(v(0, 2.02, 0), v(1.5, 0.36, 0.05), Color("2a2a3a"))
			for s: float in [-1.0, 1.0]: m.bar(v(s * 0.6, 1.7, 0), v(s * 0.6, 1.86, 0), 0.015, STEEL)
			m.say(v(0, 2.02, 0.03), v(0, 0, 0), tag, 0.24, Color("ffe0a0"))
		"nw_goods": # what's on the shelf, on the shelf. You can read it from both sides
			m.size = v(0, 0, 0)
			var w := 0.2 + tag.length() * 0.11
			m.box(v(0, 1.98, 0), v(w, 0.26, 0.05), Color("ffe08a"), 0, 0.3)
			m.say(v(0, 1.98, 0.03), v(0, 0, 0), tag, 0.19, RED).say(v(0, 1.98, -0.03), v(0, 180, 0), tag, 0.19, RED)
			for i in 5:
				var at := v(-0.36 + i * 0.18, 1.5, 0.05)
				match tag:
					"BATTERIES": m.cyl(at, 0.05, 0.05, 0.16, BLACK, 0, 0, 10).cyl(at + v(0, 0.16, 0), 0.05, 0.05, 0.05, GOLD, 0, 0, 10)
					"MAPS": m.at(at + v(0, 0.12, 0), v(-12, 0, 0)).box(v(0, 0, 0), v(0.14, 0.24, 0.02), [WHITE, Color("a8d0e8"), Color("b8e0a8")][i % 3]).at()
					"CANDLES": m.cyl(at, 0.045, 0.045, 0.14 + (i % 3) * 0.05, [WHITE, RED, Color("a8d0e8")][i % 3], 0, 0, 10)
		"nw_buffer": # it does the floors. It has views
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0.02, 0), 0.42, 0.42, 0.14, Color("3a3a44"), 0, 0, 20).cyl(v(0, 0.16, 0), 0.34, 0.24, 0.34, Color("c8a040"), 0, 0, 18).ball(v(0, 0.52, 0), v(0.2, 0.12, 0.2), STEEL)
			m.ball(v(0, 0.36, 0.3), v(0.07, 0.07, 0.04), Color("ff5a4a"), 0, 1.6).bar(v(0, 0.5, -0.1), v(0, 1.1, -0.4), 0.03, STEEL).box(v(0, 1.12, -0.42), v(0.44, 0.06, 0.06), BLACK)
			m.light(v(0, 0.4, 0.6), Color("ff6a5a"), 0.8, 3.5)
		"nw_box": # a key on a chain, and it tells the office
			m.size = v(0.4, 1.4, 0.3)
			m.bar(v(0, 0, 0), v(0, 1.2, 0), 0.06, STEEL).box(v(0, 1.3, 0), v(0.36, 0.44, 0.2), Color("2a4a6a")).box(v(0, 1.3, 0.105), v(0.28, 0.34, 0.01), Color("8a9aa8")).ball(v(0, 1.24, 0.115), v(0.03, 0.045, 0.01), BLACK).say(v(0, 1.4, 0.115), v(0, 0, 0), str(o.get("n", 1)), 0.13, WHITE)
			var on := int(o.get("on", 0)) > 0
			m.ball(v(0, 1.57, 0), v(0.06, 0.06, 0.06), Color("8affc8") if on else Color("ff5a4a"), 0, 1.6)
		"nw_dummy": # fine when you're looking
			m.size = v(0.45, 1.8, 0.45)
			var s := Color("e0d0b8")
			var c := Color(str(o.get("c", "7a4a6a")))
			m.cyl(v(0, 0, 0), 0.26, 0.24, 0.04, STEEL, 0, 0, 16).bar(v(0, 0, 0), v(0, 0.8, 0), 0.03, STEEL)
			m.cyl(v(0, 0.62, 0), 0.24, 0.17, 0.5, c, 15, 0, 14).soft(v(0, 1.25, 0), v(0.44, 0.44, 0.26), 0.1, c, 15).cyl(v(0, 1.45, 0), 0.05, 0.05, 0.1, s, 0, 0, 10).ball(v(0, 1.66, 0), v(0.115, 0.15, 0.12), s)
			m.bar(v(-0.24, 1.4, 0), v(-0.4, 1.12, 0.12), 0.05, c, 15).bar(v(-0.4, 1.12, 0.12), v(-0.3, 1.3, 0.38), 0.035, s).bar(v(0.24, 1.4, 0), v(0.38, 1.1, 0.02), 0.05, c, 15).bar(v(0.38, 1.1, 0.02), v(0.44, 0.88, 0.16), 0.035, s)
			if int(o.get("hat", 0)) == 1: m.cyl(v(0, 1.76, 0), 0.25, 0.24, 0.02, BLACK, 15, 0, 18).cyl(v(0, 1.77, 0), 0.145, 0.12, 0.14, BLACK, 15, 0, 14).ball(v(0, 1.56, 0.1), v(0.08, 0.09, 0.04), Color("8a5a34"), 15)
			elif int(o.get("hat", 0)) == 2: m.ball(v(0, 1.78, -0.02), v(0.16, 0.07, 0.16), RED, 15).bar(v(0.06, 1.82, 0), v(0.16, 2.02, -0.06), 0.02, GOLD)
			elif int(o.get("hat", 0)) == 3: m.cyl(v(0, 1.76, 0), 0.3, 0.28, 0.02, Color("e8d8a0"), 15, 0, 18).ball(v(0, 1.8, 0), v(0.12, 0.08, 0.12), Color("e8d8a0"), 15)
		"nw_bells": # eleven of them, on springs
			m.size = v(0, 0, 0)
			m.box(v(0, 1.75, 0.03), v(2.6, 0.6, 0.06), WOOD, 1)
			for i in 11: m.bar(v(-1.2 + i * 0.24, 1.98, 0.07), v(-1.2 + i * 0.24, 1.86, 0.1), 0.01, STEEL).cyl(v(-1.2 + i * 0.24, 1.72, 0.1), 0.07, 0.03, 0.12, GOLD, 0, 0.1, 10).say(v(-1.2 + i * 0.24, 1.58, 0.065), v(0, 0, 0), str(i + 1), 0.11, WHITE)
		"nw_towels", "nw_pillows", "nw_soaps", "nw_books":
			m.size = v(1.3, 1.5, 0.5)
			for y: float in [0.1, 0.7, 1.3]: m.box(v(0, y, 0), v(1.3, 0.05, 0.5), WOOD, 1)
			for x: float in [-0.62, 0.62]: m.box(v(x, 0.7, 0), v(0.05, 1.4, 0.5), WOOD, 1)
			var word: String = {"nw_towels": "TOWELS", "nw_pillows": "PILLOWS", "nw_soaps": "SOAP", "nw_books": "PHONE BOOKS"}[kind]
			for r in 2:
				for i in 4:
					var at := v(-0.45 + i * 0.3, 0.15 + r * 0.6, 0)
					match kind:
						"nw_towels":
							for k in 4: m.soft(at + v(0, 0.05 + k * 0.09, 0), v(0.26, 0.08, 0.4), 0.03, [WHITE, Color("a8c8d8"), Color("e8b8c0")][(i + k) % 3], 15)
						"nw_pillows": m.soft(at + v(0, 0.2, 0), v(0.28, 0.36, 0.42), 0.12, WHITE if i % 2 else Color("e8dcc8"), 15)
						"nw_soaps":
							for k in 3: m.soft(at + v(0, 0.05 + k * 0.1, 0.05), v(0.2, 0.08, 0.3), 0.03, [Color("f0c0d8"), Color("c0e8d0"), Color("f0e8a8")][(i + k + r) % 3])
						"nw_books":
							for k in 3: m.box(at + v(0, 0.06 + k * 0.12, 0), v(0.26, 0.1, 0.38), [Color("f0d040"), WHITE][k % 2])
			m.box(v(0, 1.45, 0.2), v(1.0, 0.2, 0.03), Color("2a2a3a")).say(v(0, 1.45, 0.22), v(0, 0, 0), word, 0.15, WHITE)
		"nw_plugboard": # everybody in town, and a hole for each
			m.size = v(3.0, 2.0, 0.8)
			m.box(v(0, 0.4, 0.05), v(3.0, 0.8, 0.8), WOOD, 1).box(v(0, 0.82, 0.2), v(3.1, 0.06, 0.6), WOOD.darkened(0.2), 1).box(v(0, 1.4, -0.2), v(3.0, 1.2, 0.3), Color("4a3a2e"), 1).box(v(0, 1.4, -0.04), v(2.8, 1.04, 0.02), BLACK)
			for i in 40: m.ball(v(-1.26 + (i % 10) * 0.28, 1.76 - (i / 10) * 0.24, -0.02), v(0.035, 0.035, 0.02), GOLD if i % 7 else Color("ff8a5a"), 0, 0.0 if i % 7 else 1.4)
			for i in 6: m.bar(v(-1.0 + i * 0.4, 0.86, 0.2), v(-1.0 + i * 0.4, 0.98, 0.2), 0.025, [RED, GOLD, WHITE][i % 3])
			for q: Array in [[-0.98, 1.52, -0.14, 1.28], [0.14, 1.76, 0.98, 1.52]]: m.bar(v(q[0], q[1], 0.0), v((q[0] + q[2]) / 2, minf(q[1], q[3]) - 0.3, 0.14), 0.016, RED).bar(v((q[0] + q[2]) / 2, minf(q[1], q[3]) - 0.3, 0.14), v(q[2], q[3], 0.0), 0.016, RED)
		"nw_window": # a shop window, with no shop
			m.size = v(2.6, 2.4, 1.3)
			m.box(v(0, 0.2, 0), v(2.6, 0.4, 1.3), Color("6a3a5a"), 1).box(v(0, 2.45, 0), v(2.7, 0.24, 1.4), Color("6a3a5a"), 1).box(v(0, 1.35, -0.6), v(2.5, 1.95, 0.08), Color("2a3458") if int(o.get("n", 1)) == 1 else Color("a8d0e8"))
			for x: float in [-1.24, 1.24]:
				for z: float in [-0.58, 0.58]: m.box(v(x, 1.35, z), v(0.1, 1.95, 0.1), Color("8a4a7a"))
			m.say(v(0, 2.45, 0.71), v(0, 0, 0), "BODKIN'S", 0.22, GOLD).light(v(0, 2.1, 0.3), Color("ffe0f0"), 1.0, 4.0)
			if int(o.get("n", 1)) == 1: # him, more or less
				m.ball(v(0.75, 1.9, -0.52), v(0.24, 0.24, 0.03), Color("f0ecd0"), 0, 0.5)
				for i in 7: m.ball(v(-1.0 + (i * 0.37), 1.5 + (i * 7 % 5) * 0.16, -0.54), v(0.025, 0.025, 0.02), WHITE, 0, 1.0)
				m.cyl(v(-0.3, 0.4, 0), 0.34, 0.3, 0.7, Color("26242c"), 15, 0, 14).soft(v(-0.3, 1.2, 0), v(0.56, 0.5, 0.42), 0.14, Color("26242c"), 15).ball(v(-0.3, 1.58, 0), v(0.13, 0.15, 0.13), Color("e0d0b8")).ball(v(-0.3, 1.5, 0.08), v(0.12, 0.13, 0.08), Color("7a4a2a"), 15)
				m.cyl(v(-0.3, 1.68, 0), 0.25, 0.24, 0.02, BLACK, 15, 0, 18).cyl(v(-0.3, 1.69, 0), 0.15, 0.13, 0.14, BLACK, 15, 0, 14).at(v(0.35, 1.1, 0), v(40, 40, 0)).cyl(v(0, 0, 0), 0.05, 0.3, 0.12, Color("5a9a6a"), 0, 0, 16).at().bar(v(0.35, 0.4, 0), v(0.35, 1.1, 0), 0.04, STEEL)
			else: # a street, in felt
				m.box(v(0, 0.42, 0), v(2.4, 0.04, 1.0), Color("6a9a4a"), 15).box(v(0, 0.45, 0.2), v(2.4, 0.02, 0.24), Color("5a5a62"), 15)
				for i in 4:
					var c: Color = [Color("e0c878"), Color("a8c8a0"), Color("d8a0a0"), Color("a0b0d8")][i]
					m.box(v(-0.9 + i * 0.6, 0.62, -0.22), v(0.42, 0.4, 0.34), c, 15).gable(v(-0.9 + i * 0.6, 0.82, -0.22), v(0.5, 0.22, 0.42), RED).box(v(-0.9 + i * 0.6, 0.56, -0.04), v(0.09, 0.22, 0.02), WOOD)
				for i in 5: m.cyl(v(-1.0 + i * 0.48, 0.44, 0.38), 0.05, 0.03, 0.14, [RED, GOLD, Color("4a7aa8"), WHITE, Color("8a5a8a")][i], 15, 0, 8).ball(v(-1.0 + i * 0.48, 0.62, 0.38), v(0.04, 0.045, 0.04), Color("e0b090"), 15)
		"nw_pull":
			m.size = v(0, 0, 0)
			m.bar(v(0, 2.4, 0), v(0, 1.2, 0), 0.02, RED).ball(v(0, 1.12, 0), v(0.05, 0.1, 0.05), GOLD, 15)
		_: return false
	return true

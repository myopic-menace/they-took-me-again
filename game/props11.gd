class_name Props11
## Props for the Harvest Fair.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const WOOD := Props.WOOD
const GOLD := Color("e8b83a")
const BUTTER := Color("f0d878")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var tag: String = o.get("t", "")
	match kind:
		"fairgate":
			m.size = v(0, 0, 0)
			for x: float in [-3.1, 3.1]:
				m.box(v(x, 1.9, 0), v(0.4, 3.8, 0.4), Color("a83a30")).ball(v(x, 3.95, 0), v(0.28, 0.28, 0.28), GOLD, 0, 0.6)
				for i in 5: m.box(v(x, 0.5 + i * 0.75, 0), v(0.42, 0.3, 0.42), Color("f0e4c8"))
			for i in 13:
				var a := PI * i / 12.0
				m.ball(v(cos(a) * 3.1, 3.7 + sin(a) * 1.0, 0.1), v(0.1, 0.1, 0.1), Color("ffd88a") if i % 2 else Color("ff8a6a"), 0, 2.4, 5, 6)
			m.box(v(0, 3.9, 0), v(5.8, 0.95, 0.14), Color("2a4a3a")).say(v(0, 3.9, 0.09), v(0, 0, 0), "HARVEST FAIR", 0.72, Color("ffe08a"), "title")
			m.light(v(0, 3.4, 1.0), Color("ffd090"), 1.6, 7.0)
		"ticketbooth":
			m.size = v(1.5, 2.6, 1.2)
			m.box(v(0, 0.55, 0), v(1.5, 1.1, 1.2), Color("a83a30"))
			for i in 4: m.box(v(-0.56 + i * 0.375, 0.55, 0.61), v(0.16, 1.1, 0.02), Color("f0e4c8"))
			for x: float in [-0.68, 0.68]: m.box(v(x, 1.6, 0.5), v(0.1, 1.0, 0.1), Color("f0e4c8")).box(v(x, 1.6, -0.5), v(0.1, 1.0, 0.1), Color("f0e4c8"))
			m.box(v(0, 1.6, -0.55), v(1.4, 1.0, 0.06), Color("5a2a24")).cyl(v(0, 2.1, 0), 1.15, 0.05, 0.75, Color("a83a30"), 15, 0, 8)
			m.box(v(0, 2.0, 0.62), v(1.3, 0.3, 0.05), Color("2a4a3a")).say(v(0, 2.0, 0.66), v(0, 0, 0), tag if tag != "" else "TICKETS", 0.24, Color("ffe08a"))
		"cornstook":
			m.size = v(0.8, 1.9, 0.8)
			for i in 11:
				var a := i * TAU / 11
				m.bar(v(cos(a) * 0.36, 0, sin(a) * 0.36), v(cos(a) * -0.16, 1.7 + (i % 3) * 0.14, sin(a) * -0.16), 0.035, Color("c8a852") if i % 2 else Color("a88a3e"))
			m.cyl(v(0, 0.95, 0), 0.17, 0.17, 0.08, Color("a83a30"))
		"pumpkins":
			m.size = v(1.2, 0.7, 0.8)
			for q: Array in [[-0.34, 0.22, 0.0, 0.27], [0.24, 0.27, -0.1, 0.33], [0.05, 0.17, 0.3, 0.2]]:
				_pumpkin(m, v(q[0], q[1], q[2]), q[3])
			for x: float in [0.14, 0.34]: m.box(v(x, 0.33, 0.22), v(0.07, 0.07, 0.03), BLACK)
			m.box(v(0.24, 0.2, 0.23), v(0.2, 0.05, 0.03), BLACK)
			Props6.fedora(m, v(0.24, 0.56, -0.1), Color("26242c"), 0.8)
		"bigpumpkin":
			m.size = v(2.6, 2.0, 2.4)
			_pumpkin(m, v(0, 0.86, 0), 1.25)
			m.at(v(0.5, 1.1, 1.14), v(0, 14, -8)).box(v(0, 0, 0), v(0.34, 0.4, 0.03), Color("2a4a8a")).box(v(0, -0.32, 0), v(0.2, 0.34, 0.02), Color("3a5a9a")).at()
		"fairstall":
			m.size = v(3.0, 2.8, 1.8)
			var c2 := Color("f0e4c8")
			m.box(v(0, 0.45, 0.55), v(3.0, 0.9, 0.3), col, 17).box(v(0, 0.92, 0.5), v(3.1, 0.07, 0.6), WOOD, 1)
			m.box(v(0, 1.3, -0.8), v(3.0, 2.6, 0.08), col.darkened(0.45), 17)
			for x: float in [-1.45, 1.45]: m.box(v(x, 1.25, 0.7), v(0.1, 2.5, 0.1), c2).box(v(x, 1.25, -0.75), v(0.1, 2.5, 0.1), c2)
			for i in 10: # the stripes
				m.at(v(-1.42 + i * 0.316, 2.6, 0.1), v(16, 0, 0)).box(v(0, 0, 0), v(0.316, 0.05, 2.1), col if i % 2 else c2, 15).ball(v(0, -0.02, 1.06), v(0.158, 0.13, 0.03), col if i % 2 else c2).at()
			m.box(v(0, 2.98, 0.2), v(2.7, 0.44, 0.08), Color("2a2430")).say(v(0, 2.98, 0.26), v(0, 0, 0), tag, 0.3 if tag.length() < 14 else 0.22, Color("ffe08a"))
			for i in 8: m.ball(v(-1.3 + i * 0.37, 3.26, 0.22), v(0.055, 0.055, 0.055), Color("ffd88a") if i % 2 else Color("ff9a7a"), 0, 2.2, 5, 6)
			m.light(v(0, 2.1, 0.4), Color("ffdca0"), 1.2, 5.0)
			match o.get("of", ""):
				"gnomes":
					for i in 5:
						var x := -1.1 + i * 0.55
						var y := 1.0 + (i % 2) * 0.3
						m.box(v(x, y - 0.05, -0.45), v(0.5, 0.06, 0.4), WOOD)
						m.cyl(v(x, y, -0.45), 0.12, 0.09, 0.28, [Color("3a5a9a"), Color("3a7a5a"), Color("8a4a8a")][i % 3]).ball(v(x, y + 0.36, -0.45), v(0.09, 0.09, 0.09), Color("e8b898")).cyl(v(x, y + 0.4, -0.45), 0.11, 0.0, 0.26, RED)
				"fish":
					for i in 12:
						var at := v(-1.2 + (i % 6) * 0.48, 1.06 + (i / 6) * 0.34, 0.4 - (i / 6) * 0.7)
						m.ball(at, v(0.15, 0.13, 0.15), Color("8ac8e8"), 0, 0.25).ball(at + v(0.02, 0.02, 0.12), v(0.05, 0.035, 0.03), Color("ff8a2a"), 0, 0.3)
					m.box(v(0, 1.2, -0.3), v(2.8, 0.06, 0.4), WOOD)
				"sticks":
					for i in 9:
						m.bar(v(-1.2 + i * 0.3, 0.95, 0.5), v(-1.2 + i * 0.3, 1.2, 0.5), 0.012, Color("e8dcb8")).bar(v(-1.2 + i * 0.3, 1.18, 0.5), v(-1.18 + i * 0.3, 1.42, 0.5), 0.055, Color("d8983c"), 14)
					m.box(v(0, 1.25, -0.4), v(1.6, 0.7, 0.5), STEEL).box(v(0, 1.3, -0.14), v(1.3, 0.4, 0.02), Color("ffb85a"), 0, 0.9)
				"floss":
					for i in 6:
						m.bar(v(-1.1 + i * 0.44, 0.95, 0.5), v(-1.1 + i * 0.44, 1.3, 0.5), 0.014, Color("f4f0e8")).ball(v(-1.1 + i * 0.44, 1.46, 0.5), v(0.17, 0.2, 0.17), Color("ff9ac8") if i % 2 else Color("9ad0ff"), 15, 0.15)
					m.cyl(v(0, 0.95, -0.35), 0.45, 0.5, 0.3, STEEL)
				"gifts":
					for i in 7:
						m.bar(v(-1.15 + i * 0.36, 0.98, 0.42), v(-1.05 + i * 0.36, 0.98, 0.72), 0.025, STEEL if i % 2 else Color("c84a5a"))
					for i in 6: m.box(v(-1.1 + i * 0.44, 1.7, -0.72), v(0.14, 0.4, 0.04), [Color("c84a5a"), Color("5a8ac8"), Color("e8c84a")][i % 3]).box(v(-1.05 + i * 0.44, 1.5, -0.7), v(0.22, 0.12, 0.05), [Color("c84a5a"), Color("5a8ac8"), Color("e8c84a")][i % 3])
		"cidertap":
			m.size = v(2.2, 2.0, 1.5)
			for x: float in [-0.8, 0.8]: m.box(v(x, 0.22, 0), v(0.24, 0.44, 1.3), WOOD, 1)
			m.at(v(0, 1.12, 0), v(0, 0, 90)).cyl(v(0, -1.05, 0), 0.62, 0.8, 1.05, Color("8a5a34"), 1, 0, 18).cyl(v(0, 0, 0), 0.8, 0.62, 1.05, Color("8a5a34"), 1, 0, 18)
			for y: float in [-0.95, -0.35, 0.35, 0.87]: m.cyl(v(0, y, 0), 0.74 if absf(y) > 0.5 else 0.81, 0.74 if absf(y) > 0.5 else 0.81, 0.08, STEEL, 0, 0, 18)
			m.at().box(v(0, 1.2, 0.79), v(1.3, 0.42, 0.05), Color("f0e4c8")).say(v(0, 1.2, 0.83), v(0, 0, 0), "CIDER", 0.36, Color("8a3a20"))
			m.bar(v(0.5, 0.62, 0.7), v(0.5, 0.62, 1.0), 0.04, GOLD).bar(v(0.5, 0.62, 0.98), v(0.5, 0.5, 0.98), 0.035, GOLD).cyl(v(0.5, 0, 0.98), 0.16, 0.2, 0.24, STEEL).cyl(v(0.5, 0.2, 0.98), 0.17, 0.17, 0.02, Color("c8822a"), 0, 0.3)
		"hatcrate":
			m.size = v(1.0, 0.9, 0.8)
			m.box(v(0, 0.3, 0), v(1.0, 0.6, 0.8), WOOD, 17).box(v(0, 0.62, 0), v(0.88, 0.02, 0.68), BLACK)
			for i in 5: Props6.fedora(m, v(-0.3 + (i % 3) * 0.3, 0.63 + (i / 3) * 0.06, -0.16 + (i / 3) * 0.26), Color("2a2830"), 0.72)
			m.box(v(0.2, 0.32, 0.41), v(0.34, 0.2, 0.01), Color("f4e8c8")).say(v(0.2, 0.32, 0.418), v(0, 0, 0), "3 - 5", 0.12, RED)
		"goosepens":
			m.size = v(3.6, 1.0, 1.2)
			m.box(v(0, 0.55, -0.55), v(3.6, 1.1, 0.06), Color("a83a30"), 17)
			for i in 5: m.box(v(-1.77 + i * 0.885, 0.45, 0), v(0.06, 0.9, 1.1), Color("f0e4c8"), 17)
			for i in 4:
				var x := -1.33 + i * 0.885
				m.soft(v(x, 0.1, 0), v(0.74, 0.18, 0.9), 0.06, Color("d8b85a"), 15).box(v(x, 0.95, -0.5), v(0.3, 0.26, 0.03), Color("2a2430")).say(v(x, 0.95, -0.48), v(0, 0, 0), str(i + 1), 0.22, GOLD)
			m.soft(v(-1.33, 0.24, 0), v(0.6, 0.22, 0.7), 0.1, Color("5a7ac8"), 4) # somebody's under there
			m.soft(v(-0.44, 0.28, 0.2), v(0.42, 0.26, 0.16), 0.05, Color("8a5a3a")).bar(v(-0.52, 0.44, 0.2), v(-0.36, 0.44, 0.2), 0.015, BLACK)
			m.box(v(0.44, 0.34, 0.1), v(0.22, 0.26, 0.02), WOOD)
			m.ball(v(1.33, 0.3, 0), v(0.24, 0.15, 0.17), Color("ece8dc")).bar(v(1.33, 0.36, 0.1), v(1.33, 0.72, 0.2), 0.05, Color("ece8dc")).ball(v(1.33, 0.76, 0.22), v(0.07, 0.06, 0.09), Color("ece8dc")).bar(v(1.33, 0.75, 0.28), v(1.33, 0.73, 0.4), 0.028, Color("e8902a"))
		"yardsign":
			m.size = v(0.9, 1.1, 0.1)
			for x: float in [-0.36, 0.36]: m.bar(v(x, 0, 0), v(x, 0.95, 0), 0.025, WOOD)
			if tag == "" and not o.has("goose"):
				m.bar(v(-0.36, 0.7, 0), v(0.36, 0.7, 0), 0.02, WOOD).ball(v(0, 1.25, 0), v(0.08, 0.08, 0.08), Color("8affc8"), 0, 1.5)
			else:
				m.box(v(0, 0.9, 0.02), v(1.2, 0.84, 0.04), col)
				if o.has("goose"):
					m.ball(v(-0.08, 0.78, 0.05), v(0.26, 0.16, 0.02), WHITE, 0, 0.1).bar(v(0.12, 0.82, 0.055), v(0.18, 1.12, 0.055), 0.045, WHITE).ball(v(0.2, 1.14, 0.06), v(0.08, 0.06, 0.02), WHITE, 0, 0.1).bar(v(0.26, 1.13, 0.06), v(0.38, 1.12, 0.06), 0.025, Color("e8902a"))
					m.box(v(0, 0.9, 0.0), v(1.28, 0.92, 0.03), Color("3a6ac8"))
				else: m.say(v(0, 0.9, 0.05), v(0, 0, 0), tag, 0.16, Color(o.get("tc", "ffffff")))
		"goosemayor":
			m.size = v(0.6, 1.0, 0.7)
			var base := 0.0
			if o.has("podium"):
				m.box(v(0, 0.45, 0.1), v(0.7, 0.9, 0.5), Color("5a4a3a"), 1).box(v(0, 0.55, 0.36), v(0.5, 0.4, 0.02), Color("3a6ac8")).say(v(0, 0.55, 0.38), v(0, 0, 0), "3", 0.3, WHITE)
				base = 0.9
			elif o.is_empty():
				m.box(v(0, 0.2, 0), v(0.7, 0.4, 0.7), WOOD, 17).box(v(0, 0.22, 0.36), v(0.56, 0.18, 0.02), GOLD).say(v(0, 0.22, 0.375), v(0, 0, 0), "MAYOR", 0.15, BLACK)
				base = 0.4
			var g := v(0, base, 0)
			var c := Color("f4f0e6")
			for x: float in [-0.08, 0.08]: m.bar(g + v(x, 0, 0), g + v(x, 0.22, 0), 0.025, Color("e8902a")).box(g + v(x, 0.015, 0.06), v(0.11, 0.03, 0.16), Color("e8902a"))
			m.ball(g + v(0, 0.4, -0.04), v(0.22, 0.2, 0.34), c).ball(g + v(0, 0.46, -0.36), v(0.09, 0.07, 0.14), c)
			for x: float in [-1.0, 1.0]: m.ball(g + v(x * 0.19, 0.42, -0.08), v(0.06, 0.14, 0.26), Color("e0dace"))
			m.bar(g + v(0, 0.48, 0.2), g + v(0, 0.98, 0.26), 0.075, c, 0, 0, 8, 0.06).ball(g + v(0, 1.04, 0.29), v(0.09, 0.085, 0.12), c)
			m.bar(g + v(0, 1.03, 0.38), g + v(0, 1.01, 0.54), 0.045, Color("e8902a"), 0, 0, 6, 0.02)
			for x: float in [-1.0, 1.0]: m.ball(g + v(x * 0.07, 1.07, 0.33), v(0.018, 0.018, 0.018), BLACK)
			m.bar(g + v(-0.17, 0.62, 0.14), g + v(0.2, 0.3, 0.24), 0.045, Color("3a6ac8")).ball(g + v(0.2, 0.28, 0.25), v(0.06, 0.06, 0.03), GOLD, 0, 0.3) # the sash
			m.cyl(g + v(0, 1.11, 0.28), 0.1, 0.1, 0.012, BLACK, 0, 0, 12).cyl(g + v(0, 1.12, 0.28), 0.065, 0.07, 0.15, BLACK, 0, 0, 12).cyl(g + v(0, 1.125, 0.28), 0.068, 0.068, 0.035, RED, 0, 0, 12)
		"ballotbox":
			m.size = v(1.4, 1.2, 0.7)
			m.box(v(0, 0.74, 0), v(1.4, 0.06, 0.7), WOOD, 1)
			for x: float in [-0.62, 0.62]: m.bar(v(x, 0, 0), v(x, 0.72, 0), 0.03, STEEL)
			m.box(v(-0.2, 0.98, 0), v(0.5, 0.42, 0.4), Color("3a5a9a")).box(v(-0.2, 1.2, 0), v(0.26, 0.015, 0.05), BLACK).say(v(-0.2, 0.98, 0.21), v(0, 0, 0), "VOTE", 0.18, WHITE)
			for i in 6: m.at(v(0.34 + (i % 3) * 0.05, 0.79 + i * 0.012, 0), v(0, i * 13, 0)).box(v(0, 0, 0), v(0.24, 0.01, 0.3), Color("f0ead8")).at()
		"mayordesk":
			m.size = v(2.6, 0.95, 1.1)
			var w := Color("5a3420")
			m.box(v(0, 0.86, 0), v(2.6, 0.08, 1.1), w.lightened(0.08), 1).box(v(0, 0.84, 0), v(2.3, 0.09, 0.8), Color("2a4a3a"))
			for x: float in [-0.95, 0.95]:
				m.box(v(x, 0.42, 0), v(0.6, 0.82, 0.95), w, 1)
				for i in 3: m.box(v(x, 0.2 + i * 0.25, 0.485), v(0.5, 0.21, 0.02), w.lightened(0.05)).ball(v(x, 0.2 + i * 0.25, 0.51), v(0.03, 0.03, 0.02), GOLD)
			m.box(v(0.95, 0.27, 0.52), v(0.06, 0.09, 0.02), GOLD, 0, 0.5) # a lock
			m.box(v(-0.6, 0.93, 0.32), v(0.6, 0.12, 0.06), GOLD).say(v(-0.6, 0.93, 0.36), v(0, 0, 0), "MAYOR", 0.11, BLACK)
			m.box(v(0.3, 0.91, 0.05), v(0.4, 0.02, 0.5), Color("f0ead8")).cyl(v(0.95, 0.9, -0.2), 0.1, 0.1, 0.03, GOLD).bar(v(0.95, 0.92, -0.2), v(0.95, 1.24, -0.2), 0.018, GOLD).cyl(v(0.95, 1.2, -0.2), 0.2, 0.09, 0.14, Color("2a6a4a"), 0, 0.8)
			m.soft(v(0, 0.95, -0.95), v(0.75, 1.1, 0.16), 0.07, Color("6a2a2e")).soft(v(0, 0.45, -0.7), v(0.75, 0.16, 0.6), 0.06, Color("6a2a2e"))
			m.light(v(0.95, 1.3, 0.1), Color("d8ffc8"), 0.9, 3.5)
		"oldmayors":
			m.size = v(3.4, 2.4, 0.1)
			for i in 11:
				var x := -1.4 + (i % 6) * 0.56 + (0.28 if i > 5 else 0.0)
				var y := 2.0 if i < 6 else 1.25
				m.box(v(x, y, 0), v(0.46, 0.6, 0.05), GOLD.darkened(0.25)).box(v(x, y, 0.02), v(0.36, 0.5, 0.03), Color("3a4a4a"))
				var skin: Color = [Color("e4b898"), Color("a87450"), Color("f0ccb4"), Color("8a5c40")][i % 4]
				if i == 10: # the last one
					m.box(v(x, y + 0.04, 0.045), v(0.17, 0.2, 0.01), Color("e8b898")).box(v(x, y - 0.16, 0.045), v(0.28, 0.16, 0.01), Color("4a4a5e")).box(v(x + 0.13, y - 0.2, 0.055), v(0.08, 0.05, 0.005), Color("ffe08a"))
				else:
					m.ball(v(x, y - 0.18, 0.03), v(0.16, 0.11, 0.03), [Color("2a2a34"), Color("5a3a2a"), Color("3a3a5a")][i % 3]).ball(v(x, y + 0.04, 0.04), v(0.09, 0.11, 0.03), skin).ball(v(x, y + 0.12, 0.035), v(0.095, 0.05, 0.03), Color("d8d4cc").darkened(0.6 - i * 0.06))
					m.box(v(x, y - 0.02, 0.07), v(0.07, 0.016 + 0.01 * (i % 2), 0.01), Color("5a2a2a"))
		"holemap":
			m.size = v(2.6, 2.4, 0.1)
			m.box(v(0, 1.65, 0), v(2.6, 1.5, 0.05), WOOD).box(v(0, 1.65, 0.02), v(2.44, 1.34, 0.03), Color("d8cca0"))
			for z: float in [0.3, -0.25]: m.box(v(0, 1.65 + z, 0.04), v(2.3, 0.07, 0.005), Color("a8a08a"))
			for x: float in [-0.7, 0.1, 0.85]: m.box(v(x, 1.65, 0.04), v(0.07, 1.2, 0.005), Color("a8a08a"))
			var last := v(-1.0, 2.0, 0.06)
			for i in 34:
				var at := v(-1.1 + fmod(i * 0.619, 2.2), 1.1 + fmod(i * 0.377, 1.1), 0.06)
				m.ball(at, v(0.03, 0.03, 0.03), RED, 0, 0.4, 4, 5)
				if i % 6 == 1:
					m.bar(last, at, 0.006, RED, 0, 0, 3)
					Props6.fedora(m, at + v(0.09, 0.04, 0.02), BLACK, 0.3)
					last = at
		"townflag":
			m.size = v(0.4, 2.4, 0.4)
			m.cyl(v(0, 0, 0), 0.2, 0.16, 0.08, GOLD).bar(v(0, 0, 0), v(0, 2.3, 0), 0.025, GOLD).ball(v(0, 2.34, 0), v(0.06, 0.06, 0.06), GOLD)
			for i in 5: m.box(v(0.1 + i * 0.1, 1.75 - i * 0.05, 0.03 * sin(i * 1.8)), v(0.11, 0.8, 0.03), Color("3a5a8a") if i % 5 != 2 else Color("e8dcb8"), 15)
		"sandwich":
			m.size = v(0.6, 1.4, 0.6)
			m.box(v(0, 0.45, 0), v(0.55, 0.9, 0.55), Color("4a2f24"), 1).cyl(v(0, 0.9, 0), 0.2, 0.2, 0.02, WHITE)
			m.box(v(0, 0.95, 0), v(0.24, 0.05, 0.22), Color("c89a5a"), 14).box(v(0, 0.985, 0), v(0.25, 0.02, 0.23), Color("6a8a3a")).box(v(0, 1.02, 0), v(0.24, 0.05, 0.22), Color("c89a5a"), 14)
			m.cyl(v(0, 0.9, 0), 0.26, 0.26, 0.02, GOLD).ball(v(0, 1.26, 0), v(0.03, 0.03, 0.03), GOLD)
			for i in 8: m.bar(v(cos(i * TAU / 8) * 0.25, 0.9, sin(i * TAU / 8) * 0.25), v(cos(i * TAU / 8) * 0.03, 1.24, sin(i * TAU / 8) * 0.03), 0.006, Color("d8f0f8"), 0, 0.5, 3)
		"redphone":
			m.size = v(0.55, 0.9, 0.5)
			var rc := GOLD if o.has("gold") else RED
			m.box(v(0, 0.34, 0), v(0.55, 0.06, 0.5), WOOD, 1).box(v(0, 0.1, 0), v(0.5, 0.04, 0.44), WOOD, 1)
			for x: float in [-0.23, 0.23]:
				for z: float in [-0.2, 0.2]: m.bar(v(x, 0, z), v(x, 0.62, z), 0.025, WOOD)
			m.box(v(0, 0.62, 0), v(0.58, 0.05, 0.52), WOOD, 1)
			m.soft(v(0, 0.71, 0), v(0.34, 0.14, 0.3), 0.05, rc, 0, 0.25).at(v(0, 0.78, 0.07), v(-30, 0, 0)).cyl(v(0, 0, 0), 0.09, 0.09, 0.02, Color("f4ecd8"), 0, 0.1, 14).at()
			m.bar(v(-0.16, 0.86, -0.03), v(0.16, 0.86, -0.03), 0.03, rc, 0, 0.25).ball(v(-0.18, 0.83, -0.03), v(0.05, 0.05, 0.05), rc, 0, 0.25).ball(v(0.18, 0.83, -0.03), v(0.05, 0.05, 0.05), rc, 0, 0.25)
			m.ball(v(0.22, 0.68, 0.2), v(0.03, 0.03, 0.03), Color("ffd06a"), 0, 3.0).box(v(-0.02, 0.655, 0.22), v(0.24, 0.02, 0.1), Color("f4ecd8"))
			m.light(v(0, 1.0, 0.2), rc.lightened(0.2), 0.5, 2.2)
		"weighscale":
			m.size = v(0.9, 2.2, 0.9)
			m.cyl(v(0, 0, 0.1), 0.42, 0.42, 0.12, Color("a83a30"), 0, 0, 16).box(v(0, 1.0, -0.3), v(0.2, 1.8, 0.16), Color("a83a30"))
			m.at(v(0, 1.95, -0.2), v(90, 0, 0)).cyl(v(0, -0.06, 0), 0.4, 0.4, 0.12, GOLD, 0, 0, 20).cyl(v(0, 0.05, 0), 0.34, 0.34, 0.02, Color("f4ecd8"), 0, 0.2, 20).at()
			m.bar(v(0, 1.95, -0.11), v(0.2, 2.12, -0.11), 0.018, RED).say(v(0, 1.8, -0.1), v(0, 0, 0), "OOF", 0.14, BLACK)
		"stringlights":
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 10.0)
			for x: float in [-w / 2, w / 2]: m.bar(v(x, 0, 0), v(x, 3.6, 0), 0.05, WOOD)
			var last := v(-w / 2, 3.6, 0)
			for i in range(1, int(w) + 1):
				var k := float(i) / int(w)
				var at := v(-w / 2 + w * k, 3.6 - sin(k * PI) * 0.55, 0)
				m.bar(last, at, 0.012, BLACK, 0, 0, 4)
				m.ball(at - v(0, 0.09, 0), v(0.08, 0.1, 0.08), [Color("ffd88a"), Color("ff9a7a"), Color("9affc8"), Color("9ac8ff")][i % 4], 0, 2.2, 5, 6)
				last = at
			m.light(v(0, 2.8, 0.4), Color("ffd8a0"), 1.0, 6.0)
		"ferrisbase":
			m.size = v(7.0, 1.0, 2.4)
			m.box(v(0, 0.14, 0), v(7.4, 0.28, 2.6), WOOD, 17)
			for z: float in [-0.85, 0.85]:
				for x: float in [-2.6, 2.6]: m.bar(v(x, 0.2, z), v(0, 6.6, z), 0.12, Color("e8e4d8"))
			m.bar(v(0, 6.6, -1.0), v(0, 6.6, 1.0), 0.22, GOLD, 0, 0.3)
			m.box(v(2.9, 0.8, 1.2), v(0.4, 1.0, 0.3), STEEL).bar(v(2.9, 1.3, 1.2), v(3.1, 1.75, 1.2), 0.03, RED).ball(v(3.1, 1.78, 1.2), v(0.07, 0.07, 0.07), RED)
		"carouselbase":
			m.size = v(6.6, 1.0, 6.6)
			m.cyl(v(0, 0, 0), 3.5, 3.5, 0.28, Color("a83a30"), 0, 0, 28)
			for i in 28: m.ball(v(cos(i * TAU / 28) * 3.5, 0.16, sin(i * TAU / 28) * 3.5), v(0.05, 0.05, 0.05), Color("ffd88a"), 0, 2.0, 4, 5)
			m.light(v(0, 2.4, 0), Color("ffd8a0"), 1.6, 7.0)
		"eattable":
			m.size = v(5.4, 1.0, 1.0)
			m.box(v(0, 0.78, 0), v(5.4, 0.08, 1.0), Color("e8e0d0")).box(v(0, 0.45, 0.48), v(5.4, 0.66, 0.03), Color("c84a40"), 9)
			for i in 5:
				var x := -2.1 + i * 1.05
				m.cyl(v(x, 0.82, 0.05), 0.3, 0.32, 0.03, WHITE)
				for k in 9: m.bar(v(x - 0.18 + (k % 3) * 0.12, 0.88 + (k / 3) * 0.08, -0.08), v(x - 0.14 + (k % 3) * 0.12, 0.89 + (k / 3) * 0.08, 0.18), 0.045, Color("d8983c").darkened((k % 2) * 0.12), 14)
				m.cyl(v(x + 0.36, 0.82, 0.2), 0.06, 0.07, 0.2, Color("8ac8e8"), 0, 0.1)
		"trophytable":
			m.size = v(1.2, 1.4, 0.7)
			m.box(v(0, 0.4, 0), v(1.2, 0.8, 0.7), Color("6a2a3a"), 15).cyl(v(0, 0.8, 0), 0.18, 0.12, 0.16, BLACK)
			m.bar(v(-0.05, 1.0, 0), v(0.08, 1.42, 0), 0.12, GOLD, 14, 0.5, 9, 0.09)
			for i in 7: m.ball(v(0.12 * sin(i * 2.0), 1.02 + i * 0.06, 0.08 * cos(i * 2.0)), v(0.05, 0.04, 0.05), GOLD.lightened(0.2), 0, 0.5)
		"butternorb":
			m.size = v(1.4, 2.3, 1.4)
			m.cyl(v(0, 0, 0), 0.7, 0.7, 0.4, WHITE, 0, 0, 20)
			m.ball(v(0, 1.05, 0), v(0.42, 0.62, 0.36), BUTTER).box(v(0, 0.55, 0), v(0.7, 0.36, 0.5), BUTTER.darkened(0.06))
			m.ball(v(0, 1.72, 0.03), v(0.21, 0.23, 0.21), BUTTER.lightened(0.1)).ball(v(0, 1.55, 0.1), v(0.24, 0.13, 0.18), BUTTER)
			for x: float in [-1.0, 1.0]:
				m.ball(v(x * 0.09, 1.77, 0.21), v(0.075, 0.07, 0.02), BUTTER.darkened(0.22)).bar(v(x * 0.38, 1.35, 0), v(x * 0.52, 0.85, 0.12), 0.1, BUTTER)
			Props6.fedora(m, v(0, 1.9, 0.02), BUTTER.darkened(0.08), 1.15)
			m.bar(v(0.5, 0.85, 0.12), v(0.42, 1.0, 0.45), 0.09, BUTTER).bar(v(0.42, 1.0, 0.45), v(0.42, 1.3, 0.5), 0.045, BUTTER) # one finger up
		"buttercow":
			m.size = v(0.9, 1.5, 1.8)
			Props2.cow(m, v(0, 0, 0), 0.0, BUTTER)
		"skeleton":
			m.size = v(0.6, 1.8, 0.3)
			var b := Color("e8e4d0")
			m.ball(v(0, 1.6, 0), v(0.13, 0.15, 0.13), b, 0, 0.15).box(v(0, 1.45, 0.04), v(0.14, 0.06, 0.12), b, 0, 0.15).bar(v(0, 0.8, 0), v(0, 1.45, 0), 0.03, b)
			for x: float in [-0.05, 0.05]: m.ball(v(x, 1.62, 0.11), v(0.035, 0.04, 0.03), BLACK)
			for i in 4: m.bar(v(-0.16 + i * 0.01, 1.3 - i * 0.1, 0.03), v(0.16 - i * 0.01, 1.3 - i * 0.1, 0.03), 0.02, b)
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.17, 1.33, 0), v(x * 0.3, 0.98, 0.1), 0.022, b).bar(v(x * 0.3, 0.98, 0.1), v(x * 0.34, 1.3, 0.24), 0.02, b).bar(v(x * 0.09, 0.8, 0), v(x * 0.12, 0.05, 0), 0.026, b)
		"coffin":
			m.size = v(0.9, 0.7, 2.0)
			m.box(v(0, 0.3, 0), v(0.8, 0.5, 1.9), Color("4a2f24"), 1).box(v(0, 0.56, 0), v(0.66, 0.04, 1.7), Color("8a2a4a"), 15).soft(v(0, 0.63, -0.62), v(0.5, 0.12, 0.3), 0.05, WHITE).ball(v(0.05, 0.71, -0.62), v(0.03, 0.02, 0.03), Color("6ad8a0"), 0, 0.3)
		"cobweb":
			m.size = v(0, 0, 0)
			for i in 5:
				m.bar(v(0, 2.3, 0), v(cos(i * 0.39) * 1.1, 2.3 - sin(i * 0.39) * 1.1, 0.03), 0.008, Color("c8c8d0"), 0, 0.1, 4)
				if i < 4:
					for k: float in [0.4, 0.75]: m.bar(v(cos(i * 0.39) * k, 2.3 - sin(i * 0.39) * k, 0.03), v(cos((i + 1) * 0.39) * k, 2.3 - sin((i + 1) * 0.39) * k, 0.03), 0.006, Color("c8c8d0"), 0, 0.1, 4)
		"suitcase":
			m.size = v(0.8, 0.6, 0.35)
			m.soft(v(0, 0.3, 0), v(0.8, 0.56, 0.28), 0.08, Color("7a5ab0")).bar(v(-0.12, 0.62, 0), v(0.12, 0.62, 0), 0.025, BLACK)
			for i in 4: m.ball(v(-0.25 + i * 0.17, 0.2 + (i % 2) * 0.2, 0.14), v(0.08, 0.07, 0.015), [Color("e8e4d8"), Color("5ac0b0"), Color("e86a8a"), GOLD][i])
		"guestbook":
			m.size = v(0.7, 1.1, 0.5)
			m.cyl(v(0, 0, 0), 0.22, 0.05, 0.9, WOOD).at(v(0, 0.98, 0), v(24, 0, 0)).box(v(0, 0, 0), v(0.62, 0.06, 0.44), WOOD).box(v(0, 0.05, 0), v(0.54, 0.04, 0.38), Color("f0e8d0")).box(v(0, 0.075, 0), v(0.015, 0.01, 0.38), BLACK).at()
		"bandstand":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.06, 0.6), v(10.4, 0.12, 4.6), WOOD, 17)
			for i in 22: m.box(v(-5.0 + i * 0.476, 1.7, -1.7), v(0.48, 3.4, 0.1), Color("a83a30") if i % 2 else Color("f0e4c8"), 15)
			for x: float in [-5.1, 5.1]: m.bar(v(x, 0, -1.6), v(x, 3.7, -1.6), 0.1, GOLD)
			for i in 9: m.ball(v(-4.4 + i * 1.1, 0.3, 2.8), v(0.09, 0.09, 0.09), Color("ffd88a"), 0, 1.8, 5, 6)
			m.light(v(0, 3.0, 1.4), Color("fff0c8"), 2.2, 8.0)
		"racetrack":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.02, 0), v(20.6, 0.03, 3.8), Color("a88a5a"), 12)
			for i in 5: m.box(v(0, 0.045, -1.9 + i * 0.95), v(20.6, 0.02, 0.05), WHITE)
			for z: float in [-2.1, 2.1]:
				m.bar(v(-10.4, 0.6, z), v(10.4, 0.6, z), 0.04, WHITE)
				for i in 14: m.bar(v(-10.4 + i * 1.6, 0, z), v(-10.4 + i * 1.6, 0.65, z), 0.04, WHITE)
			for i in 8: m.box(v(9.4, 0.05, -1.66 + i * 0.475), v(0.24, 0.02, 0.24), BLACK).box(v(9.64, 0.05, -1.66 + i * 0.475 + 0.24), v(0.24, 0.02, 0.24), BLACK)
			for i in 4: # the runners
				var at := v(-9.4 + (i * 7 % 5) * 0.2, 0, -1.42 + i * 0.95)
				var c := Color("ece8dc")
				m.ball(at + v(0, 0.34, 0), v(0.28, 0.17, 0.18), c).bar(at + v(0.2, 0.4, 0), at + v(0.27, 0.8, 0), 0.055, c).ball(at + v(0.29, 0.84, 0), v(0.085, 0.06, 0.065), c).bar(at + v(0.34, 0.83, 0), at + v(0.46, 0.82, 0), 0.03, Color("e8902a"))
				m.box(at + v(0, 0.46, 0), v(0.3, 0.08, 0.38), [RED, Color("3a6ac8"), GOLD, Color("5ab05a")][i])
				for z: float in [-0.07, 0.07]: m.bar(at + v(0, 0, z), at + v(0, 0.2, z), 0.02, Color("e8902a"))
		"bettingbox":
			m.size = v(1.4, 2.0, 0.9)
			m.box(v(0, 0.95, 0), v(1.4, 1.9, 0.9), Color("5a4a3a"), 17).box(v(0, 1.25, 0.46), v(0.9, 0.6, 0.02), BLACK).box(v(0, 0.9, 0.52), v(1.1, 0.06, 0.2), WOOD)
			for x: float in [-0.12, 0.12]: m.ball(v(x, 1.25, 0.48), v(0.035, 0.035, 0.01), Color("fff4a0"), 0, 1.6) # somebody small is in there
			m.box(v(0, 1.74, 0.47), v(1.2, 0.26, 0.03), Color("2a2430")).say(v(0, 1.74, 0.5), v(0, 0, 0), "BETS", 0.22, GOLD)
		"generator":
			m.size = v(1.6, 1.1, 0.9)
			m.box(v(0, 0.55, 0), v(1.6, 0.9, 0.9), Color("c8982a")).cyl(v(0.5, 1.0, 0), 0.07, 0.07, 0.5, BLACK).box(v(-0.3, 0.6, 0.46), v(0.7, 0.5, 0.02), BLACK, 9)
		_:
			Props12.build(kind, m, o)


static func _pumpkin(m: Kit.Mesher, at: Vector3, r: float) -> void:
	for i in 7:
		var a := i * TAU / 7
		m.ball(at + v(cos(a) * 0.45, 0, sin(a) * 0.45) * r, v(0.58, 0.66, 0.58) * r, Color("e07a24").darkened((i % 2) * 0.08))
	m.cyl(at + v(0, 0.58 * r, 0), 0.1 * r, 0.06 * r, 0.26 * r, Color("5a7a3a"))


## The two rides that turn, and turn, whoever's looking.
class Ride extends Node3D:
	var kind := "wheel"
	var seats: Array[Node3D] = []
	var rim: Node3D
	var speed := 0.22
	var riders: Array[Person] = []

	static func make(k: String) -> Ride:
		var r := Ride.new()
		r.kind = k
		r.rim = Node3D.new()
		r.add_child(r.rim)
		var m := Kit.Mesher.new()
		if k == "wheel":
			r.position = Vector3(62.0, 6.6, 13.0)
			for z: float in [-0.6, 0.6]:
				for i in 24:
					var a := i * TAU / 24
					var b := (i + 1) * TAU / 24
					m.bar(Vector3(cos(a), sin(a), 0) * 5.4 + Vector3(0, 0, z), Vector3(cos(b), sin(b), 0) * 5.4 + Vector3(0, 0, z), 0.07, Color("e8e4d8"), 0, 0, 5)
					m.ball(Vector3(cos(a), sin(a), 0) * 5.55 + Vector3(0, 0, z), Vector3(0.09, 0.09, 0.09), [Color("ffd88a"), Color("ff8a6a"), Color("9affc8")][i % 3], 0, 2.6, 4, 5)
				for i in 12:
					var a := i * TAU / 12
					m.bar(Vector3(0, 0, z), Vector3(cos(a), sin(a), 0) * 5.4 + Vector3(0, 0, z), 0.045, Color("d84a4a") if i % 2 else Color("f0e4c8"), 0, 0, 5)
			r.rim.add_child(Kit.show(m.done()))
			for i in 12:
				var c := Kit.Mesher.new()
				var col: Color = [Color("d84a4a"), Color("4a8ad8"), Color("e8b83a"), Color("5ab07a")][i % 4]
				c.soft(Vector3(0, -0.95, 0), Vector3(1.0, 0.5, 0.95), 0.14, col).bar(Vector3(0, 0, -0.6), Vector3(0, 0, 0.6), 0.05, Color("d8d4c8"))
				for x: float in [-0.4, 0.4]: c.bar(Vector3(x, -0.75, 0), Vector3(x, -0.1, 0), 0.03, Color("d8d4c8"))
				if i == 8: c.say(Vector3(0, -0.95, 0.5), Vector3.ZERO, "9", 0.5, Color.WHITE)
				var n := Node3D.new()
				var made := Kit.show(c.done())
				n.add_child(made)
				var lid := Kit.show(Kit.Mesher.new().cyl(Vector3(0, -0.15, 0), 0.72, 0.08, 0.32, col.lightened(0.15), 0, 0, 10).done())
				lid.name = "roof"
				n.add_child(lid)
				for t: Array in c.texts: n.add_child(Kit.label(t[0], t[1], t[2], t[3], t[4]))
				r.add_child(n)
				r.seats.append(n)
		else:
			r.position = Vector3(61.0, 0.28, 32.6)
			r.speed = -0.5
			m.cyl(Vector3.ZERO, 0.5, 0.5, 2.9, Color("f0e4c8"), 0, 0, 12).cyl(Vector3(0, 2.7, 0), 3.7, 0.3, 1.1, Color("d84a4a"), 15, 0, 16)
			for i in 16: m.ball(Vector3(cos(i * TAU / 16) * 3.6, 2.72, sin(i * TAU / 16) * 3.6), Vector3(0.1, 0.14, 0.1), Color("ffd88a") if i % 2 else Color("9ac8ff"), 0, 2.2, 5, 6)
			r.rim.add_child(Kit.show(m.done()))
			for i in 7:
				var n := Node3D.new()
				var c := Kit.Mesher.new()
				if i == 3:
					c.cyl(Vector3(0, 0.62, 0), 0.3, 0.75, 0.16, Color("aab4bc"), 0, 0, 16).cyl(Vector3(0, 0.78, 0), 0.75, 0.3, 0.14, Color("c8d0d8"), 0, 0, 16).ball(Vector3(0, 0.95, 0), Vector3(0.3, 0.26, 0.3), Color("8affc8"), 0, 0.6)
				else:
					Props2.cow(c, Vector3(0, 0.1, 0), 0.0, [Color("d8d0c4"), Color("e8a8c0"), Color("a8c8e8")][i % 3])
				c.bar(Vector3(0, 0, 0), Vector3(0, 2.8, 0), 0.04, Color("e8b83a"), 0, 0.3)
				n.add_child(Kit.show(c.done()))
				n.scale = Vector3.ONE * 0.72
				r.rim.add_child(n)
				r.seats.append(n)
		return r

	func _process(dt: float) -> void:
		if kind == "wheel":
			rim.rotation.z += dt * speed
			for i in seats.size():
				var a := rim.rotation.z + i * TAU / seats.size()
				seats[i].position = Vector3(cos(a), sin(a), 0) * 5.4
				seats[i].rotation.z = sin(Time.get_ticks_msec() * 0.0011 + i) * 0.06
		else:
			rim.rotation.y += dt * speed
			for i in seats.size():
				var a := i * TAU / seats.size()
				seats[i].position = Vector3(cos(a) * 2.6, sin(Time.get_ticks_msec() * 0.0018 + i * 2.0) * 0.16, sin(a) * 2.6)
				seats[i].rotation.y = -a + PI

	## Sits somebody in a car: [name, which car, left or right]
	func seat(who: String, car: int, side: float) -> void:
		var p := Person.make(who, Cast.look(who))
		p.pose = "sit"
		p.position = Vector3(side * 0.24, -1.25, 0.0)
		p.scale = Vector3.ONE * 0.62
		seats[car].add_child(p)
		riders.append(p)

	## Two people take a car up for a talk, near the top, with its roof off so they can be seen. What the camera should follow.
	func board(who: Array, car: int) -> Node3D:
		rim.rotation.z = TAU * 0.16 - car * TAU / seats.size()
		seats[car].get_node("roof").visible = false
		speed = 0.04
		for i in who.size():
			seat(who[i], car, -1.0 if i == 0 else 1.0)
			riders[-1].position.y = -1.08
		var under := Node3D.new()
		under.position.y = -1.7
		seats[car].add_child(under)
		return under

	## Everybody in a car gets off.
	func empty(car: int) -> void:
		seats[car].get_node("roof").visible = true
		speed = 0.22
		for p in riders.duplicate():
			if p.get_parent() == seats[car]:
				riders.erase(p)
				p.queue_free()

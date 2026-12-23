class_name Props15
## Props for one night in December.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const WOOD := Props.WOOD
const GOLD := Color("e8b83a")
const SNOW := Color("e8eef8")
const BULBS := ["ff4a3a", "ffd84a", "4aff7a", "4ab0ff", "ff7ad8"]


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var has := o.has("c")
	var col: Color = Color(o.get("c", "ffffff"))
	match kind:
		"bigtree":
			m.size = v(0.9, 2.3, 0.9)
			m.cyl(v(0, 0, 0), 0.3, 0.26, 0.24, Color("a83a30"), 0, 0, 12).cyl(v(0, 0.2, 0), 0.07, 0.06, 0.3, Props.DARK, 1)
			for i in 4: m.cyl(v(0, 0.4 + i * 0.42, 0), 0.62 - i * 0.12, 0.05, 0.66, Color("2f6a3e").lightened(i * 0.03), 6, 0, 11)
			for i in 26:
				var y := 0.5 + i * 0.06
				var r := 0.62 * (1.0 - (y - 0.4) / 1.95)
				m.ball(v(cos(i * 1.9) * r, y, sin(i * 1.9) * r), v(0.035, 0.035, 0.035), Color(BULBS[i % 5]), 0, 1.6, 5, 6)
			for i in 7:
				var y := 0.62 + i * 0.2
				var r := 0.6 * (1.0 - (y - 0.4) / 1.95)
				m.ball(v(cos(i * 2.7 + 1) * r, y - 0.06, sin(i * 2.7 + 1) * r), v(0.06, 0.06, 0.06), Color(["c83a3a", "e8c04a", "4a6ac8"][i % 3]), 0, 0.15)
			m.ball(v(0, 2.24, 0), v(0.1, 0.1, 0.1), Color("ffe88a"), 0, 1.8).light(v(0, 1.3, 0.5), Color("ffd8a0"), 1.5, 5.0)
		"tinytree":
			m.size = v(0.4, 0.6, 0.4)
			m.box(v(0, 0.2, 0), v(0.36, 0.4, 0.36), Color("8a6a44"), 1).cyl(v(0, 0.4, 0), 0.05, 0.05, 0.06, WHITE)
			for i in 2: m.cyl(v(0, 0.45 + i * 0.09, 0), 0.12 - i * 0.03, 0.01, 0.16, Color("3a7a48"), 6, 0, 8)
			for i in 6: m.ball(v(cos(i * 2.0) * 0.09, 0.5 + i * 0.03, sin(i * 2.0) * 0.09), v(0.015, 0.015, 0.015), Color(BULBS[i % 5]), 0, 1.6, 4, 5)
			m.cyl(v(0, 0.71, 0), 0.05, 0.01, 0.03, STEEL).bar(v(0, 0.72, 0), v(0.03, 0.78, 0.02), 0.006, STEEL)
		"hearth":
			m.size = v(1.3, 1.3, 0.5)
			for x: float in [-0.52, 0.52]: m.box(v(x, 0.5, 0), v(0.26, 1.0, 0.46), Color("8a5044"), 2)
			m.box(v(0, 0.52, -0.16), v(0.8, 1.0, 0.1), Color("1a1416")).box(v(0, 0.95, 0), v(1.3, 0.24, 0.46), Color("8a5044"), 2).box(v(0, 1.12, 0.04), v(1.5, 0.08, 0.56), WOOD.lightened(0.15), 1)
			m.box(v(0, 1.85, -0.12), v(0.9, 1.4, 0.24), Color("8a5044"), 2).box(v(0, 0.03, 0.1), v(1.3, 0.06, 0.66), Color("6a625e"), 13)
			for i in 3: m.bar(v(-0.24, 0.12 + (i % 2) * 0.08, -0.02 + i * 0.05), v(0.24, 0.14, -0.04 + i * 0.05), 0.05, Color("3a2a20"), 1)
			m.ball(v(0, 0.13, 0.02), v(0.14, 0.03, 0.06), Color("ff6a2a"), 0, 1.0).light(v(0, 0.4, 0.5), Color("ff9a50"), 0.7, 3.0)
			for i in 3: m.box(v(-0.5 + i * 0.12, 1.22, 0.05), v(0.08, 0.12, 0.02), [WHITE, Color("c8a05a"), Color("a8c8e0")][i])
		"stocking":
			m.size = v(0, 0, 0)
			var c := col if has else Color("b8322a")
			m.bar(v(0, 1.02, 0.08), v(0, 0.74, 0.08), 0.075, c, 15, 0, 8).bar(v(0, 0.74, 0.08), v(0.12, 0.68, 0.1), 0.07, c, 15, 0, 8, 0.06).cyl(v(0, 1.0, 0.08), 0.095, 0.095, 0.08, WHITE, 15, 0, 10)
			m.say(v(0, 0.88, 0.162), Vector3.ZERO, o.get("who", ""), 0.075, WHITE if not o.get("full", false) else Color("a83238"), "hand")
			if o.get("full", false): m.box(v(0, 1.12, 0.08), v(0.12, 0.1, 0.1), Color("a83238")).box(v(0, 1.12, 0.08), v(0.03, 0.11, 0.11), GOLD)
		"nail":
			m.size = v(0, 0, 0)
			m.ball(v(0, 1.1, 0.03), v(0.025, 0.025, 0.03), STEEL, 0, 0.3)
		"cookieplate", "tenderplate", "emptyplate":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.12, 0.2, 0.03, WHITE, 0, 0, 16)
			if kind == "cookieplate":
				for x: float in [-0.06, 0.07]: m.cyl(v(x, 0.03, x * 0.4), 0.065, 0.065, 0.025, Color("b87a3a"), 0, 0, 10)
				m.cyl(v(0.26, 0, 0.06), 0.045, 0.05, 0.14, Color("f4f8ff"), 0, 0, 10)
			elif kind == "tenderplate":
				for i in 9: m.bar(v(-0.1 + (i % 3) * 0.08, 0.05 + (i / 3) * 0.04, -0.08), v(-0.07 + (i % 3) * 0.08, 0.055 + (i / 3) * 0.04, 0.09), 0.033, Color("c8842e").lightened((i % 3) * 0.06), 15, 0.05, 6)
				m.cyl(v(0.25, 0, 0.02), 0.06, 0.07, 0.05, Color("f0ece0"), 0, 0, 10)
			else: m.box(v(0.04, 0.045, 0), v(0.14, 0.02, 0.14), Color("f4e8e0")).ball(v(-0.07, 0.035, 0.05), v(0.012, 0.01, 0.012), Color("c8842e"))
		"flour":
			m.size = v(0, 0, 0)
			for i in 9: m.cyl(v(cos(i * 2.4) * 0.12 * (i % 4), 0.004 + i * 0.0006, sin(i * 2.4) * 0.05 * (i % 4)), 0.24, 0.2, 0.006, Color("f4f0e8"), 0, 0.05, 12)
		"bootprints", "snowprints": # out of the hearth, or through the snow
			m.size = v(0, 0, 0)
			for i in int(o.get("n", 5)):
				var x := 0.13 if i % 2 else -0.13
				var c := Color("f4f0e8") if kind == "bootprints" else Color("7a8cb4")
				m.box(v(x, 0.012, i * 0.45), v(0.13, 0.012, 0.2), c, 0, 0.02).box(v(x, 0.012, i * 0.45 - 0.17), v(0.11, 0.012, 0.08), c, 0, 0.02)
		"present":
			m.size = v(0.4, 0.4, 0.4)
			var s: float = o.get("s", 0.38)
			var r := Color(o.get("c2", "e8c84a"))
			m.box(v(0, s * 0.4, 0), v(s, s * 0.8, s), col if has else Color("a83238"), 16 if o.get("p", false) else 0).box(v(0, s * 0.4, 0), v(s * 0.16, s * 0.82, s * 1.02), r).box(v(0, s * 0.4, 0), v(s * 1.02, s * 0.82, s * 0.16), r)
			for x: float in [-1.0, 1.0]: m.ball(v(x * s * 0.16, s * 0.88, 0), v(s * 0.17, s * 0.09, s * 0.09), r)
		"eaves": # lights along the edge of a roof, and what hangs under them
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 6.0)
			m.at(v(0, 0, o.get("out", 0.0)))
			for i in int(w / 0.5) + 1:
				var x := -w / 2 + i * 0.5
				var dip := sin(i * PI / 3.0) * 0.05
				m.ball(v(x, 2.5 + dip, 0.0), v(0.055, 0.075, 0.055), Color(o.get("all", BULBS[i % 5])), 0, 1.7, 5, 6)
				if i % 2 == 0: m.cyl(v(x + 0.22, 2.36 - fmod(i * 0.37, 0.24), -0.04), 0.002, 0.035, 0.26 + fmod(i * 0.37, 0.24), Color("c8e4ff"), 0, 0.25, 5)
			m.bar(v(-w / 2, 2.57, 0), v(w / 2, 2.57, 0), 0.012, Color("2a3a2a")).light(v(0, 2.3, 0.7), Color(o.get("lc", "ffc890")), 0.7, 5.0).at()
		"snowman":
			m.size = v(0.8, 1.7, 0.8)
			var lean: float = o.get("lean", 0.0)
			m.ball(v(0, 0.36, 0), v(0.45, 0.4, 0.45), SNOW, 6).ball(v(lean * 0.4, 0.95, 0), v(0.33, 0.31, 0.33), SNOW, 6).ball(v(lean, 1.42, 0), v(0.24, 0.23, 0.24), SNOW, 6)
			m.at(v(lean, 1.42, 0)).cyl(v(0, -0.01, 0.2), 0.0, 0.0, 0.01, SNOW).bar(v(0, -0.01, 0.2), v(0.02, -0.03, 0.46), 0.035, Color("f08a2a"), 0, 0, 6, 0.004)
			for x: float in [-0.08, 0.08]: m.ball(v(x, 0.07, 0.21), v(0.03, 0.03, 0.02), BLACK)
			for i in 5: m.ball(v(-0.09 + i * 0.045, -0.1 - (2 - absi(i - 2)) * 0.012, 0.2), v(0.015, 0.015, 0.012), BLACK)
			m.at()
			for x: float in [-1.0, 1.0]: m.bar(v(x * 0.28 + lean * 0.4, 1.02, 0), v(x * 0.75 + lean * 0.4, 1.02 + 0.3 * float(o.get("arms", 1.0)), 0.1), 0.018, Color("5a4030"))
			match o.get("hat", "fedora"):
				"fedora": m.cyl(v(lean, 1.6, 0), 0.3, 0.29, 0.025, Color("2b2a30"), 15, 0, 16).cyl(v(lean, 1.61, 0), 0.19, 0.15, 0.17, Color("2b2a30"), 15, 0, 14).cyl(v(lean, 1.62, 0), 0.195, 0.19, 0.045, Color("8a2f36"), 0, 0, 14)
				"bucket": m.cyl(v(lean, 1.58, 0), 0.2, 0.16, 0.26, Color("c83a2a"), 0, 0, 14).cyl(v(lean, 1.62, 0), 0.198, 0.194, 0.05, WHITE, 0, 0, 14)
				"foil": m.cyl(v(lean, 1.55, 0), 0.24, 0.01, 0.34, Color("c8d0d8"), 0, 0.1, 9)
				"cone": m.cyl(v(lean, 1.58, 0), 0.2, 0.03, 0.42, Color("ff7a2a"), 0, 0.1, 12).cyl(v(lean, 1.7, 0), 0.155, 0.13, 0.08, WHITE, 0, 0, 12)
			if o.has("scarf"): m.cyl(v(lean * 0.8, 1.2, 0), 0.24, 0.22, 0.08, Color(o.scarf), 16, 0, 14).bar(v(0.14 + lean * 0.8, 1.22, 0.18), v(0.18, 0.88, 0.3), 0.045, Color(o.scarf), 16)
		"candycane":
			m.size = v(0.2, 1.2, 0.2)
			for i in 6: m.cyl(v(0, i * 0.17, 0), 0.06, 0.06, 0.17, Color("d83a3a") if i % 2 else WHITE, 0, 0.12, 8)
			for i in 6:
				var a := PI - i * PI / 5.5
				var b := PI - (i + 1) * PI / 5.5
				m.bar(v(0.18 + cos(a) * 0.18, 1.02 + sin(a) * 0.18, 0), v(0.18 + cos(b) * 0.18, 1.02 + sin(b) * 0.18, 0), 0.06, Color("d83a3a") if i % 2 == 0 else WHITE, 0, 0.12, 8)
		"flatsanta": # an inflatable one, after a long week
			m.size = v(1.6, 0.5, 1.2)
			m.ball(v(0, 0.12, 0), v(0.75, 0.16, 0.5), Color("c8302a"), 15).ball(v(-0.72, 0.14, 0.2), v(0.26, 0.15, 0.24), Color("ecc0a8"), 15).ball(v(-0.86, 0.12, 0.34), v(0.24, 0.1, 0.18), WHITE, 15).ball(v(-0.96, 0.2, 0.0), v(0.2, 0.12, 0.17), Color("c8302a"), 15)
			for z: float in [-0.25, 0.3]: m.bar(v(0.5, 0.1, z), v(1.0, 0.07, z * 1.6), 0.11, Color("c8302a"), 15).ball(v(1.08, 0.09, z * 1.7), v(0.15, 0.1, 0.1), BLACK, 15)
			m.box(v(0.05, 0.22, 0), v(0.12, 0.14, 0.95), BLACK).box(v(0.9, 0.12, -0.7), v(0.3, 0.24, 0.26), Color("4a4a50"))
		"wreath":
			m.size = v(0, 0, 0)
			for i in 12: m.ball(v(cos(i * TAU / 12) * 0.26, 1.6 + sin(i * TAU / 12) * 0.26, 0.1), v(0.09, 0.09, 0.06), Color("2f6a3e").lightened((i % 3) * 0.05), 6)
			for i in 6: m.ball(v(cos(i * TAU / 6 + 0.3) * 0.26, 1.6 + sin(i * TAU / 6 + 0.3) * 0.26, 0.17), v(0.03, 0.03, 0.03), Color("ff4a3a"), 0, 0.8)
			for x: float in [-1.0, 1.0]: m.ball(v(x * 0.09, 1.36, 0.17), v(0.09, 0.05, 0.03), Color("d83a3a"))
		"drift":
			m.size = v(0, 0, 0)
			var s: float = o.get("s", 1.0)
			for i in 4: m.ball(v(cos(i * 1.9) * 0.45 * s, 0, sin(i * 1.9) * 0.25 * s), v(0.7, 0.26, 0.5) * s, SNOW, 6)
		"antlercow":
			Props.build("cow", m, {})
			for x: float in [-1.0, 1.0]:
				m.bar(v(x * 0.1, 1.38, 0.8), v(x * 0.32, 1.78, 0.74), 0.028, Color("8a6a44"), 0, 0, 6).bar(v(x * 0.24, 1.62, 0.76), v(x * 0.46, 1.68, 0.8), 0.022, Color("8a6a44"), 0, 0, 6)
			m.ball(v(0, 1.12, 1.18), v(0.07, 0.07, 0.07), Color("ff3a2a"), 0, 1.8).light(v(0, 1.1, 1.4), Color("ff5a4a"), 0.8, 2.5)
			m.size = v(0.8, 1.5, 1.8)
		"sack":
			m.size = v(0.7, 0.9, 0.7)
			m.ball(v(0, 0.36, 0), v(0.4, 0.4, 0.38), col if has else Color("8a4a3a"), 15).bar(v(0, 0.66, 0), v(0.02, 0.86, 0), 0.11, col if has else Color("8a4a3a"), 15, 0, 9, 0.17).cyl(v(0, 0.72, 0), 0.125, 0.125, 0.04, GOLD, 0, 0, 10)
		"chimney":
			m.size = v(1.4, 1.5, 1.4)
			m.box(v(0, 0.6, 0), v(1.3, 1.2, 1.3), Color("8a5044"), 2).box(v(0, 1.26, 0), v(1.5, 0.16, 1.5), Color("6a5a54"), 13).box(v(0, 1.345, 0), v(1.0, 0.02, 1.0), Color("0a0808"))
			m.light(v(0, 1.6, 0), Color("ff9a50"), 0.8, 3.0)
			for i in 3: m.ball(v(0.1 * i, 1.6 + i * 0.35, -0.08 * i), v(0.13, 0.1, 0.13) * (1.0 + i * 0.4), Color("8a8a94"), 15)
		"sidelong": # a roof next door, further down
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 5.0)
			m.box(v(0, -1.6, 0), v(w, 1.6, 4.0), col if has else Color("8a7a6a"), 9).gable(v(0, -0.8, 0), v(w + 0.6, 1.4, 4.6), SNOW, 6)
			for i in 3: m.box(v(-w * 0.3 + i * w * 0.3, -1.5, 2.01), v(0.6, 0.7, 0.03), Color("ffd88a"), 0, 1.3)
			for i in int(w * 2) + 1: m.ball(v(-w / 2 + i * 0.5, -0.86, 2.3), v(0.05, 0.06, 0.05), Color(BULBS[i % 5]), 0, 1.7, 5, 6)
			m.light(v(0, -1.0, 3.0), Color("ffc080"), 1.0, 5.0)
		"below": # the ground, a long way down
			m.size = v(0, 0, 0)
			m.box(v(0, -3.4, 0), v(70, 0.1, 70), Color("28324e"), 0, 0.02)
		"houseside":
			m.size = v(0, 0, 0)
			m.box(v(0, -1.55, 0), v(12.0, 3.0, 7.0), Color("9aa58c"), 9)
			for x: float in [-4.0, -1.0, 4.0]: m.box(v(x, -1.5, 3.52), v(1.1, 1.1, 0.04), Color("ffd88a"), 0, 1.2).box(v(x, -1.5, 3.55), v(0.06, 1.1, 0.04), WHITE).box(v(x, -1.5, 3.55), v(1.1, 0.06, 0.04), WHITE)
			m.box(v(6.02, -1.5, 0.5), v(0.04, 1.1, 1.1), Color("ffd88a"), 0, 1.2).light(v(-1, -1.4, 5.0), Color("ffc080"), 1.2, 6.0)
		"weathercock":
			m.size = v(0.3, 1.5, 0.3)
			m.bar(v(0, 0, 0), v(0, 1.3, 0), 0.025, STEEL).bar(v(-0.35, 1.0, 0), v(0.35, 1.0, 0), 0.015, STEEL).bar(v(0, 1.0, -0.35), v(0, 1.0, 0.35), 0.015, STEEL)
			m.ball(v(0, 1.42, 0), v(0.18, 0.11, 0.03), Color("8a5a2a")).ball(v(0.17, 1.55, 0), v(0.07, 0.07, 0.03), Color("8a5a2a")).ball(v(0.18, 1.64, 0), v(0.05, 0.04, 0.02), Color("c83a2a")).bar(v(0.22, 1.55, 0), v(0.3, 1.54, 0), 0.025, GOLD, 0, 0, 5, 0.005)
			for i in 3: m.bar(v(-0.12, 1.44, 0), v(-0.3, 1.5 + i * 0.07, 0), 0.03, Color("4a6a3a"))
		"roofladder":
			m.size = v(0.6, 1.0, 0.3)
			for x: float in [-0.24, 0.24]: m.bar(v(x, -1.0, 0.2), v(x, 0.9, -0.1), 0.035, Color("c8a05a"), 1)
			for i in 5: m.bar(v(-0.24, -0.6 + i * 0.32, 0.14 - i * 0.05), v(0.24, -0.6 + i * 0.32, 0.14 - i * 0.05), 0.025, Color("c8a05a"), 1)
		"sleightrack":
			m.size = v(0, 0, 0)
			for z: float in [-0.35, 0.35]: m.box(v(0, 0.02, z), v(4.6, 0.02, 0.1), Color("5a6a94"))
			for i in 16: m.ball(v(2.7 + (i / 2) * 0.35, 0.015, (-0.3 if i % 2 else 0.3) + (i % 4) * 0.03), v(0.07, 0.015, 0.05), Color("5a6a94"), 0, 0, 5, 6)
		"tenderbit":
			m.size = v(0, 0, 0)
			m.bar(v(-0.06, 0.05, 0), v(0.05, 0.06, 0.02), 0.04, Color("c8842e"), 15, 0.4, 7).light(v(0, 0.4, 0), Color("ffc060"), 0.8, 1.6)
		"giftcard":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.03, 0), v(0.34, 0.02, 0.24), WHITE, 0, 0.3).box(v(0, 0.042, 0), v(0.24, 0.004, 0.03), Color("a83238"))
		"santahat": # left on things
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.18, 0.18, 0.07, WHITE, 15, 0, 14).bar(v(0, 0.05, 0), v(0.05, 0.23, -0.05), 0.15, Color("b8322a"), 15, 0, 12, 0.09).bar(v(0.05, 0.23, -0.05), v(0.2, 0.19, -0.08), 0.09, Color("b8322a"), 15, 0, 10, 0.03).ball(v(0.22, 0.17, -0.08), v(0.055, 0.055, 0.055), WHITE, 15)
		"shhsign":
			m.size = v(0.9, 0.9, 0.2)
			m.box(v(0, 0.5, 0), v(0.9, 0.5, 0.1), Color("2a2a30")).say(v(0, 0.5, 0.06), Vector3.ZERO, "SHHH", 0.3, Color("ff6a8a")).light(v(0, 0.6, 0.5), Color("ff6a8a"), 1.0, 2.5)
			for x: float in [-0.3, 0.3]: m.bar(v(x, 0, 0), v(x, 0.28, 0), 0.03, STEEL)
		_:
			push_error("no such prop: " + kind)
			m.box(v(0, 0.5, 0), v(1, 1, 1), Color.MAGENTA)

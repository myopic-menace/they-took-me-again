class_name Props3
## Props the Vleem made. They like round corners, lilac, lanyards and forms in triplicate.

const STEEL := Props.STEEL
const BLACK := Props.BLACK
const WHITE := Props.WHITE
const RED := Props.RED
const GOO := Props.GOO
const LILAC := Props.LILAC
const SHELL := Props.SHELL
const TEAL := Props.TEAL
const GLOWY := Color("8affc8")
const PINK := Color("d88ab0")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> void:
	var col: Color = Color(o.get("c", "ffffff"))
	var has: bool = o.has("c")
	var tag: String = o.get("t", "")
	match kind:
		"slab": # the table he always wakes up on
			m.size = v(1.1, 0.95, 2.3)
			m.cyl(v(0, 0, 0), 0.5, 0.28, 0.35, LILAC)
			m.cyl(v(0, 0.35, 0), 0.2, 0.2, 0.35, STEEL)
			m.soft(v(0, 0.78, 0), v(1.1, 0.2, 2.3), 0.1, SHELL)
			m.soft(v(0, 0.88, 0), v(0.9, 0.06, 2.1), 0.03, Color("6f8f98"), 15)
			for z: float in [-0.75, 0.0, 0.7]:
				m.box(v(0, 0.9, z), v(1.14, 0.05, 0.1), BLACK)
				m.box(v(0.3, 0.93, z), v(0.12, 0.03, 0.12), Color("d8b83a"))
			m.soft(v(0, 0.95, -0.9), v(0.5, 0.1, 0.3), 0.05, PINK, 15)
		"arm":
			m.size = v(0.6, 2.6, 0.6)
			m.cyl(v(0, 0, 0), 0.3, 0.22, 0.3, LILAC)
			m.bar(v(0, 0.3, 0), v(0, 1.7, -0.1), 0.08, SHELL)
			m.ball(v(0, 1.7, -0.1), v(0.14, 0.14, 0.14), TEAL)
			m.bar(v(0, 1.7, -0.1), v(0, 2.2, 0.7), 0.065, SHELL)
			m.ball(v(0, 2.2, 0.7), v(0.11, 0.11, 0.11), TEAL)
			m.bar(v(0, 2.2, 0.7), v(0, 1.75, 1.0), 0.05, SHELL)
			var tip: String = o.get("tip", "probe")
			if tip == "probe":
				m.bar(v(0, 1.75, 1.0), v(0, 1.35, 1.05), 0.06, STEEL, 0, 0, 8, 0.02)
				m.ball(v(0, 1.33, 1.05), v(0.05, 0.05, 0.05), Color("ff5a5a"), 0, 2.5)
			elif tip == "duck":
				m.ball(v(0, 1.62, 1.03), v(0.14, 0.1, 0.17), Color("e8c83a"))
				m.ball(v(0, 1.75, 1.12), v(0.08, 0.08, 0.08), Color("e8c83a"))
				m.box(v(0, 1.74, 1.21), v(0.06, 0.02, 0.06), Color("e87a2a"))
			else:
				m.soft(v(0, 1.68, 1.03), v(0.2, 0.2, 0.2), 0.05, Color("e8a0b8"), 15)
		"console":
			m.size = v(1.6, 1.15, 0.7)
			m.soft(v(0, 0.4, 0), v(1.6, 0.8, 0.6), 0.16, LILAC)
			m.at(v(0, 0.88, 0.05), v(28, 0, 0)).soft(v(0, 0, 0), v(1.6, 0.12, 0.66), 0.05, SHELL)
			for i in 14:
				m.ball(v(-0.65 + (i % 7) * 0.2, 0.07, -0.15 + (i / 7) * 0.2), v(0.045, 0.04, 0.045), [GLOWY, Color("ffb050"), PINK, Color("7ac8ff")][(i * 5) % 4], 0, 1.2, 4, 7)
			m.at()
			m.soft(v(0, 1.35, -0.25), v(1.2, 0.6, 0.06), 0.03, Color("2a4a54"), 0, 0.3)
			m.box(v(-0.1, 1.45, -0.21), v(0.7, 0.04, 0.01), GLOWY, 0, 1.6)
			m.box(v(-0.2, 1.35, -0.21), v(0.5, 0.04, 0.01), GLOWY, 0, 1.2)
			m.box(v(0.0, 1.25, -0.21), v(0.8, 0.04, 0.01), GLOWY, 0, 1.2)
			m.light(v(0, 1.3, 0.5), GLOWY, 0.7, 3.0)
		"tubepod":
			m.size = v(1.1, 2.3, 1.1)
			m.cyl(v(0, 0, 0), 0.55, 0.5, 0.3, LILAC)
			m.cyl(v(0, 2.0, 0), 0.5, 0.4, 0.35, LILAC)
			for i in 4:
				var a := i * PI / 2 + 0.4
				m.bar(v(cos(a) * 0.46, 0.3, sin(a) * 0.46), v(cos(a) * 0.46, 2.0, sin(a) * 0.46), 0.03, SHELL)
			var inside: String = o.get("of", "goo")
			if inside == "goo":
				m.cyl(v(0, 0.3, 0), 0.4, 0.4, 1.3, GOO, 0, 0.5)
			elif inside == "lamp":
				m.cyl(v(0, 0.3, 0), 0.03, 0.03, 1.0, BLACK).cyl(v(0, 1.2, 0), 0.24, 0.14, 0.3, Color("ffdf9e"), 0, 0.8)
			elif inside == "cone":
				m.cyl(v(0, 0.35, 0), 0.26, 0.03, 0.75, Color("e8702a")).cyl(v(0, 0.55, 0), 0.215, 0.16, 0.16, WHITE).box(v(0, 0.34, 0), v(0.6, 0.05, 0.6), Color("e8702a"))
			elif inside == "gnome":
				m.cyl(v(0, 0.3, 0), 0.2, 0.15, 0.4, Color("4a6a94")).ball(v(0, 0.78, 0), v(0.15, 0.14, 0.14), Color("e0ae90")).cyl(v(0, 0.85, 0), 0.17, 0.0, 0.42, RED)
			m.light(v(0, 1.2, 0.7), GOO, 0.8, 3.0)
		"locker":
			m.size = v(0.8, 2.1, 0.7)
			m.soft(v(0, 1.05, 0), v(0.8, 2.1, 0.66), 0.12, col if has else Color("8a9fb0"))
			m.box(v(0, 1.05, 0.33), v(0.02, 1.8, 0.02), BLACK)
			for i in 3:
				m.box(v(-0.2, 1.75 - i * 0.07, 0.33), v(0.2, 0.025, 0.02), BLACK).box(v(0.2, 1.75 - i * 0.07, 0.33), v(0.2, 0.025, 0.02), BLACK)
			m.ball(v(0.08, 1.05, 0.35), v(0.04, 0.04, 0.03), GLOWY, 0, 1.0)
		"blobseat":
			m.size = v(0.6, 0.55, 0.6)
			m.ball(v(0, 0.22, 0), v(0.32, 0.26, 0.32), col if has else PINK, 15)
			m.ball(v(0, 0.4, 0), v(0.22, 0.05, 0.22), (col if has else PINK).darkened(0.15), 15)
		"waitbench":
			m.size = v(2.4, 0.9, 0.6)
			for i in 4:
				m.soft(v(-0.9 + i * 0.6, 0.45, 0.03), v(0.54, 0.12, 0.5), 0.06, [TEAL, PINK, TEAL, Color("c8a84a")][i])
				m.soft(v(-0.9 + i * 0.6, 0.72, -0.22), v(0.5, 0.42, 0.1), 0.05, [TEAL, PINK, TEAL, Color("c8a84a")][i])
			m.bar(v(-1.1, 0.38, 0), v(1.1, 0.38, 0), 0.04, STEEL)
			for x: float in [-0.9, 0.9]:
				m.bar(v(x, 0, 0), v(x, 0.38, 0), 0.04, STEEL)
		"ticket":
			m.size = v(0.4, 1.3, 0.4)
			m.cyl(v(0, 0, 0), 0.18, 0.05, 0.9, LILAC)
			m.soft(v(0, 1.08, 0), v(0.38, 0.4, 0.3), 0.1, Color("c84a42"))
			m.box(v(0, 0.98, 0.17), v(0.14, 0.12, 0.02), WHITE)
			m.say(v(0, 1.16, 0.16), v(0, 0, 0), "TAKE\nONE", 0.09, WHITE)
		"nowserving":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.95, 0.04), v(1.5, 0.62, 0.08), BLACK)
			m.say(v(0, 2.12, 0.09), v(0, 0, 0), "NOW SERVING", 0.13, WHITE)
			m.say(v(0, 1.88, 0.09), v(0, 0, 0), tag if tag != "" else "000,000,004", 0.24, Color("ff6a4a"), "pc")
		"notice":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.55, 0.02), v(o.get("w", 0.9), o.get("h", 0.75), 0.03), col if has else Color("e4dff0"))
			if o.has("post"): # there's no wall there
				for x: float in [-0.36, 0.36]: m.box(v(x * o.get("w", 0.9), 0.8, -0.03), v(0.07, 1.6, 0.07), Props.WOOD)
			m.say(v(0, 1.55, 0.045), v(0, 0, 0), tag, o.get("px", 0.1), Color(o.get("tc", "3a3050")), o.get("f", "bold"))
		"forcefield":
			m.size = v(o.get("w", 1.0), 2.2, 0.12)
			var w: float = o.get("w", 1.0)
			for i in 6:
				m.box(v(0, 0.2 + i * 0.38, 0), v(w, 0.035, 0.03), Color("ff6ab0"), 0, 2.4)
			m.light(v(0, 1.2, 0.3), Color("ff6ab0"), 0.7, 2.5)
		"slimebar":
			m.size = v(o.get("w", 2.6), 1.1, 0.8)
			var w: float = o.get("w", 2.6)
			m.soft(v(0, 0.5, 0), v(w, 1.0, 0.75), 0.18, LILAC)
			m.soft(v(0, 1.0, 0), v(w + 0.06, 0.1, 0.82), 0.05, SHELL)
			for i in int(w / 0.5):
				var x := -w / 2 + 0.35 + i * 0.5
				m.soft(v(x, 1.06, 0), v(0.42, 0.06, 0.5), 0.03, STEEL)
				m.ball(v(x, 1.08, 0), v(0.17, 0.09, 0.2), [GOO, PINK, Color("e8a04a"), Color("7a9ae0"), Color("d8d8c8")][i % 5], 0, 0.25)
		"goodesk":
			m.size = v(1.7, 1.0, 0.85)
			m.soft(v(0, 0.42, 0), v(1.7, 0.84, 0.8), 0.2, LILAC)
			m.soft(v(0, 0.86, 0), v(1.76, 0.08, 0.86), 0.04, SHELL)
			for i in 6:
				m.at(v(-0.55, 0.91 + i * 0.022, 0), v(0, i * 7 - 15, 0)).box(v(0, 0, 0), v(0.3, 0.02, 0.4), WHITE if i % 2 else Color("e0b8d0")).at()
			m.soft(v(0.35, 1.12, -0.12), v(0.5, 0.38, 0.12), 0.05, Color("2a4a54"), 0, 0.3)
			m.box(v(0.35, 1.16, -0.05), v(0.32, 0.03, 0.01), GLOWY, 0, 1.5)
			m.cyl(v(0, 0.9, 0.2), 0.05, 0.06, 0.12, PINK)
		"filepod":
			m.size = v(0.9, 1.9, 0.6)
			m.soft(v(0, 0.95, 0), v(0.9, 1.9, 0.56), 0.14, col if has else Color("a89ac0"))
			for i in 5:
				m.soft(v(0, 0.32 + i * 0.32, 0.28), v(0.7, 0.25, 0.05), 0.03, SHELL)
				m.ball(v(0, 0.32 + i * 0.32, 0.32), v(0.05, 0.03, 0.03), PINK)
		"pad":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 1.0, 0.9, 0.09, LILAC, 0, 0, 20)
			m.cyl(v(0, 0.09, 0), 0.72, 0.72, 0.02, Color("c8b0ff"), 0, 1.4, 20)
			m.cyl(v(0, 0.1, 0), 0.4, 0.4, 0.02, WHITE, 0, 1.6, 16)
			m.light(v(0, 0.8, 0), Color("b89aff"), 1.0, 3.5)
		"core":
			m.size = v(2.0, 3.0, 2.0)
			m.cyl(v(0, 0, 0), 1.0, 0.7, 0.4, LILAC, 0, 0, 18)
			for i in 5:
				m.ball(v(0, 0.75 + i * 0.42, 0), v(0.45 - absf(i - 2) * 0.07, 0.17, 0.45 - absf(i - 2) * 0.07), GLOWY if i % 2 else Color("ffd27a"), 0, 1.8)
			m.cyl(v(0, 2.7, 0), 0.6, 0.9, 0.3, LILAC, 0, 0, 18)
			for i in 3:
				var a := i * TAU / 3
				m.bar(v(cos(a) * 0.8, 0.35, sin(a) * 0.8), v(cos(a) * 0.75, 2.75, sin(a) * 0.75), 0.07, SHELL)
			m.light(v(0, 1.6, 1.0), GLOWY, 1.6, 6.0)
		"globe":
			m.size = v(1.0, 1.8, 1.0)
			m.cyl(v(0, 0, 0), 0.4, 0.2, 0.6, LILAC)
			m.ball(v(0, 1.25, 0), v(0.5, 0.5, 0.5), Color("4a90d0"), 0, 0.6, 9, 16)
			for i in 6:
				m.ball(v(cos(i * 1.9) * 0.36, 1.25 + sin(i * 2.7) * 0.3, sin(i * 1.9) * 0.36), v(0.2, 0.14, 0.2), Color("5ab070"), 0, 0.5)
			m.light(v(0, 1.4, 0.7), Color("6ab0ff"), 0.8, 3.0)
		"window":
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 2.4)
			m.soft(v(0, 1.45, 0.02), v(w + 0.24, 1.44, 0.1), 0.05, SHELL)
			m.soft(v(0, 1.45, 0.05), v(w, 1.2, 0.08), 0.04, Color("0c1024"), 0, 0.2)
			for i in int(w * 14):
				m.box(v(sin(i * 12.9) * (w / 2 - 0.1), 1.45 + sin(i * 78.2) * 0.52, 0.1), v(0.02, 0.02, 0.005), WHITE, 0, 2.0)
			if o.has("earth"):
				m.at(v(w * 0.2, 1.3, 0.095), v(90, 0, 0)).cyl(v(0, 0, 0), 0.4, 0.4, 0.01, Color("4a90d0"), 0, 0.7, 18).cyl(v(-0.1, 0.01, 0.06), 0.18, 0.18, 0.01, Color("5ab070"), 0, 0.7, 7).cyl(v(0.16, 0.01, -0.14), 0.13, 0.13, 0.01, Color("5ab070"), 0, 0.7, 6).at()
		"bulblamp":
			m.size = v(0.4, 2.6, 0.4)
			m.cyl(v(0, 0, 0), 0.2, 0.06, 0.3, LILAC)
			m.bar(v(0, 0.2, 0), v(0.1, 1.6, 0), 0.05, LILAC)
			m.bar(v(0.1, 1.6, 0), v(0.45, 2.1, 0), 0.045, LILAC)
			m.ball(v(0.5, 1.95, 0), v(0.22, 0.26, 0.22), col if has else Color("ffe08a"), 0, 1.8)
			m.light(v(0.5, 1.8, 0.1), col if has else Color("ffd88a"), 1.5, 6.5)
		"alienplant":
			m.size = v(0.6, 1.4, 0.6)
			m.soft(v(0, 0.2, 0), v(0.5, 0.4, 0.5), 0.14, LILAC)
			for i in 6:
				var a := i * TAU / 6 + 0.3
				var tip := v(cos(a) * 0.42, 1.0 + (i % 3) * 0.25, sin(a) * 0.42)
				m.bar(v(0, 0.35, 0), tip, 0.035, TEAL, 0, 0, 5)
				m.ball(tip, v(0.1, 0.1, 0.1), [PINK, Color("ffb050"), GLOWY][i % 3], 0, 0.7)
		"cowpod":
			m.size = v(1.6, 2.4, 2.4)
			m.soft(v(0, 0.12, 0), v(1.6, 0.24, 2.4), 0.1, LILAC)
			m.soft(v(0, 2.35, 0), v(1.6, 0.2, 2.4), 0.1, LILAC)
			for x: float in [-0.75, 0.75]:
				for z: float in [-1.1, 1.1]:
					m.bar(v(x, 0.2, z), v(x, 2.3, z), 0.05, SHELL)
			if not o.has("empty"):
				Props2.cow(m, v(0, 0.24, -0.1))
			m.light(v(0, 2.0, 0), Color("c8f0ff"), 0.9, 3.5)
		"tupper":
			m.size = v(0.4, 0.3, 0.4)
			m.soft(v(0, 0.1, 0), v(0.36, 0.18, 0.28), 0.04, Color("d86a5a"), 0, 0.15)
			m.soft(v(0, 0.2, 0), v(0.4, 0.05, 0.32), 0.02, Color("e8dcc8"))
			m.box(v(0, 0.11, 0.142), v(0.24, 0.07, 0.01), Color("e8e0c0"))
			m.say(v(0, 0.11, 0.15), v(0, 0, 0), "B. PLUNKETT", 0.045, BLACK, "hand")
		# ---------------------------------------------------------------- homeworld
		"mushroom", "shroomtree":
			var s: float = o.get("s", 1.0)
			m.size = v(0.7 * s, 3, 0.7 * s)
			var cap := col if has else Color("c86a8a")
			m.bar(v(0, 0, 0), v(0.1 * s, 2.0 * s, 0), 0.24 * s, Color("d8ccd8"), 0, 0, 10, 0.16 * s)
			m.cyl(v(0.1 * s, 1.85 * s, 0), 1.15 * s, 0.75 * s, 0.35 * s, cap, 0, 0, 16)
			m.ball(v(0.1 * s, 2.18 * s, 0), v(0.76, 0.42, 0.76) * s, cap, 0, 0, 7, 16)
			m.cyl(v(0.1 * s, 1.8 * s, 0), 0.9 * s, 1.1 * s, 0.06 * s, cap.lightened(0.4), 0, 0.5, 16)
			for i in 7:
				var a := i * 0.9
				m.ball(v(0.1 * s + cos(a) * 0.82 * s, 2.1 * s, sin(a) * 0.82 * s), v(0.13, 0.09, 0.13) * s, cap.lightened(0.45), 0, 0.35, 4, 7)
			m.light(v(0, 1.5 * s, 0), cap.lightened(0.3), 0.8, 4.0 * s)
		"dome", "tower":
			var s: float = o.get("s", 1.0)
			var w := col if has else Color("a890c0")
			var tall := 0.0 if kind == "dome" else 3.2 * s
			m.size = v(3.4 * s, 3.0, 3.4 * s)
			if tall > 0:
				m.cyl(v(0, 0, 0), 1.75 * s, 1.35 * s, tall, w, 11, 0, 20)
				m.cyl(v(0, tall * 0.5, 0), 1.75 * s, 1.75 * s, 0.14, SHELL, 0, 0, 20)
			m.ball(v(0, tall, 0), v(1.8 * s if tall == 0 else 1.45 * s, 2.2 * s, 1.8 * s if tall == 0 else 1.45 * s), w.lightened(0.05), 11, 0, 10, 20)
			m.ball(v(0, tall + 2.2 * s, 0), v(0.16, 0.3, 0.16) * s, GLOWY, 0, 1.5)
			m.soft(v(0, 0.8 * s, 1.55 * s), v(0.9 * s, 1.6 * s, 0.5 * s), 0.2, SHELL)
			m.soft(v(0, 0.75 * s, 1.74 * s), v(0.62 * s, 1.36 * s, 0.2 * s), 0.1, Color("4a3a5a"))
			for i in 5:
				var a := i * 1.15 + 0.7
				var p := v(cos(a) * 1.5 * s, tall + 0.85 * s if tall == 0 else tall * 0.75, sin(a) * 1.5 * s)
				m.ball(p, v(0.26, 0.26, 0.26) * s, Color("ffe08a"), 0, 1.3)
		"stall":
			m.size = v(2.0, 2.3, 1.1)
			m.soft(v(0, 0.45, 0.2), v(2.0, 0.9, 0.7), 0.12, col if has else TEAL)
			for x: float in [-0.95, 0.95]:
				m.bar(v(x, 0, -0.35), v(x, 2.1, -0.35), 0.05, SHELL)
				m.bar(v(x, 0.8, 0.45), v(x, 1.9, 0.6), 0.04, SHELL)
			for i in 5:
				m.at(v(-0.84 + i * 0.42, 2.03, 0.12), v(14, 0, 0)).soft(v(0, 0, 0), v(0.42, 0.08, 1.25), 0.04, PINK if i % 2 else WHITE).at()
			for i in 6:
				m.ball(v(-0.75 + i * 0.3, 0.98, 0.2 + (i % 2) * 0.14), v(0.11, 0.13, 0.11), [Color("ffb050"), GOO, PINK, Color("7ac8ff")][i % 4], 0, 0.3)
			if tag != "":
				m.box(v(0, 1.72, 0.66), v(1.7, 0.36, 0.05), Color("4a3a5a"))
				m.say(v(0, 1.72, 0.7), v(0, 0, 0), tag, 0.17, Color("ffe6a0"))
		"case": # a museum case with a human treasure in it
			m.size = v(1.0, 1.7, 1.0)
			m.soft(v(0, 0.4, 0), v(1.0, 0.8, 1.0), 0.08, SHELL)
			for x: float in [-0.44, 0.44]:
				for z: float in [-0.44, 0.44]:
					m.bar(v(x, 0.8, z), v(x, 1.65, z), 0.015, STEEL)
			m.box(v(0, 1.66, 0), v(0.95, 0.04, 0.95), STEEL)
			m.box(v(0, 0.55, 0.505), v(0.7, 0.24, 0.02), Color("c8a84a"))
			m.say(v(0, 0.55, 0.52), v(0, 0, 0), tag, o.get("px", 0.085), BLACK)
			match o.get("of", "stapler"):
				"stapler":
					m.box(v(0, 0.86, 0), v(0.12, 0.05, 0.5), BLACK).at(v(0, 0.98, -0.02), v(-14, 0, 0)).box(v(0, 0, 0), v(0.12, 0.09, 0.48), RED).at()
				"remote":
					m.box(v(0, 0.86, 0), v(0.16, 0.06, 0.5), BLACK)
					for i in 6: m.box(v(-0.03 + (i % 2) * 0.06, 0.9, -0.15 + (i / 2) * 0.1), v(0.03, 0.02, 0.05), RED if i == 0 else WHITE)
				"sock":
					m.soft(v(0, 1.1, -0.08), v(0.15, 0.5, 0.15), 0.06, WHITE, 15).soft(v(0, 0.88, 0.05), v(0.15, 0.14, 0.4), 0.06, WHITE, 15).cyl(v(0, 1.25, -0.08), 0.08, 0.08, 0.05, RED)
				"plunger":
					m.cyl(v(0, 0.82, 0), 0.18, 0.08, 0.16, Color("b8483a")).cyl(v(0, 0.96, 0), 0.025, 0.025, 0.6, Props.WOOD)
				"toaster":
					m.soft(v(0, 0.98, 0), v(0.5, 0.32, 0.28), 0.07, STEEL.lightened(0.15)).box(v(0, 1.15, 0), v(0.34, 0.1, 0.05), Color("c89858"))
				"pants":
					m.box(v(-0.1, 1.05, 0), v(0.16, 0.45, 0.1), Color("8a7a5a"), 15).box(v(0.1, 1.05, 0), v(0.16, 0.45, 0.1), Color("8a7a5a"), 15).box(v(0, 1.33, 0), v(0.38, 0.16, 0.12), Color("8a7a5a"), 15)
			m.light(v(0, 1.5, 0.2), Color("fff0d0"), 0.6, 2.2)
		"hovercar":
			m.size = v(1.6, 1.4, 2.6)
			m.ball(v(0, 0.7, 0), v(0.85, 0.34, 1.35), col if has else Color("d8884a"))
			m.ball(v(0, 0.95, 0.05), v(0.5, 0.42, 0.62), Color("9fd8e0"), 0, 0.25)
			for x: float in [-0.7, 0.7]:
				m.ball(v(x, 0.45, -0.7), v(0.22, 0.14, 0.36), SHELL)
				m.ball(v(x, 0.36, -0.7), v(0.15, 0.05, 0.24), Color("8ac8ff"), 0, 2.0)
				m.ball(v(x * 0.5, 0.7, 1.22), v(0.12, 0.1, 0.08), Color("fff0a0"), 0, 1.2)
		"goofountain":
			m.size = v(3.0, 2.2, 3.0)
			m.cyl(v(0, 0, 0), 1.55, 1.45, 0.45, SHELL, 0, 0, 24)
			m.cyl(v(0, 0.4, 0), 1.3, 1.3, 0.06, GOO, 19, 0.5, 24)
			m.cyl(v(0, 0.4, 0), 0.3, 0.2, 0.9, SHELL)
			m.cyl(v(0, 1.2, 0), 0.2, 0.75, 0.2, SHELL, 0, 0, 18)
			m.cyl(v(0, 1.38, 0), 0.66, 0.66, 0.04, GOO, 19, 0.6, 18)
			for i in 6:
				var a := i * TAU / 6
				m.bar(v(cos(a) * 0.7, 1.36, sin(a) * 0.7), v(cos(a) * 0.95, 0.45, sin(a) * 0.95), 0.04, GOO, 0, 0.6, 5)
			m.ball(v(0, 1.6, 0), v(0.2, 0.3, 0.2), GOO, 0, 0.7)
			m.light(v(0, 1.8, 0.6), GOO, 1.4, 6.0)
		"stapleridol":
			m.size = v(1.6, 3.4, 3.0)
			m.box(v(0, 0.4, 0), v(1.8, 0.8, 3.0), SHELL, 13)
			m.box(v(0, 0.95, 0), v(0.7, 0.3, 2.6), Color("c8a84a"))
			m.at(v(0, 1.75, -0.1), v(-22, 0, 0)).soft(v(0, 0, 0), v(0.72, 0.6, 2.5), 0.15, Color("d8b858"), 0, 0.1).at()
			m.say(v(0, 0.45, 1.52), v(0, 0, 0), "THE BINDER\nOF ALL THINGS", 0.17, Color("4a3a5a"))
		"vrig": # Zib's own radio desk
			m.size = v(1.9, 1.7, 0.85)
			m.soft(v(0, 0.4, 0), v(1.9, 0.8, 0.8), 0.18, TEAL)
			m.soft(v(0, 0.82, 0), v(1.96, 0.08, 0.86), 0.04, SHELL)
			m.ball(v(-0.35, 1.15, -0.1), v(0.36, 0.32, 0.28), PINK)
			m.ball(v(-0.35, 1.16, 0.08), v(0.27, 0.23, 0.14), Color("2a4a54"), 0, 0.2)
			m.box(v(-0.35, 1.2, 0.22), v(0.26, 0.03, 0.01), GLOWY, 0, 1.8).box(v(-0.35, 1.13, 0.22), v(0.18, 0.03, 0.01), GLOWY, 0, 1.8)
			for i in 3:
				m.bar(v(0.3 + i * 0.2, 0.85, -0.1), v(0.25 + i * 0.28, 1.6 + (i % 2) * 0.2, -0.25), 0.025, LILAC)
				m.ball(v(0.25 + i * 0.28, 1.65 + (i % 2) * 0.2, -0.25), v(0.09, 0.09, 0.09), [GLOWY, Color("ffb050"), PINK][i], 0, 1.4)
			for i in 4:
				m.cyl(v(0.1 + i * 0.16, 0.86, 0.22), 0.05, 0.06, 0.13, [GOO, PINK, GOO, Color("ffb050")][i], 0, 0.1, 7)
			m.light(v(-0.3, 1.2, 0.7), GLOWY, 0.9, 3.2)
		"nestbed":
			m.size = v(1.8, 0.6, 1.8)
			m.cyl(v(0, 0, 0), 0.9, 0.95, 0.35, LILAC, 15, 0, 18)
			m.cyl(v(0, 0.3, 0), 0.75, 0.75, 0.1, Color("5a8a90"), 16, 0, 18)
			for i in 9:
				var a := i * TAU / 9
				m.soft(v(cos(a) * 0.78, 0.42, sin(a) * 0.78), v(0.42, 0.22, 0.42), 0.1, PINK if i % 2 else SHELL, 15)
		"podium":
			m.size = v(0.9, 1.3, 0.7)
			m.soft(v(0, 0.55, 0), v(0.8, 1.1, 0.55), 0.12, LILAC)
			m.at(v(0, 1.16, 0), v(20, 0, 0)).soft(v(0, 0, 0), v(0.95, 0.08, 0.65), 0.04, SHELL).at()
			m.bar(v(0.25, 1.15, 0.0), v(0.2, 1.5, 0.1), 0.012, BLACK)
			m.ball(v(0.2, 1.52, 0.1), v(0.045, 0.045, 0.045), BLACK)
		"bigbench": # where the Auditor sits
			m.size = v(4.4, 2.2, 1.4)
			m.soft(v(0, 0.9, 0), v(4.4, 1.8, 1.3), 0.25, Color("6a5480"))
			m.soft(v(0, 1.82, 0.05), v(4.6, 0.14, 1.45), 0.07, SHELL)
			m.box(v(0, 0.95, 0.66), v(2.6, 0.7, 0.03), Color("c8a84a"))
			m.say(v(0, 0.95, 0.69), v(0, 0, 0), "OFFICE OF PLANETARY AUDIT", 0.19, Color("3a2a4a"))
			for i in 9:
				m.box(v(-1.8, 1.92 + i * 0.03, 0), v(0.5, 0.028, 0.6), WHITE if i % 2 else Color("e0b8d0"))
		"saucer":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0.2, 0), 2.6, 4.4, 0.7, Color("a8b0ba"), 10, 0, 28)
			m.cyl(v(0, 0.9, 0), 4.4, 1.9, 0.9, Color("b8c0ca"), 10, 0, 28)
			m.ball(v(0, 1.75, 0), v(1.8, 1.2, 1.8), Color("8ad8d0"), 0, 0.7, 7, 20)
			m.cyl(v(0, 0.12, 0), 1.6, 1.8, 0.1, Color("fff0a0"), 0, 2.2, 20)
			for i in 14:
				var a := i * TAU / 14
				m.ball(v(cos(a) * 4.0, 0.95, sin(a) * 4.0), v(0.2, 0.16, 0.2), [Color("ff6a5a"), Color("ffd05a"), Color("6affc0")][i % 3], 0, 2.4)
		"zebra": # crossing stripes, used as the ship's arrows too
			m.size = v(0, 0, 0)
			for i in 5:
				m.box(v(0, 0.012, -1.6 + i * 0.8), v(o.get("w", 2.0), 0.01, 0.4), col if has else Color("c8c4b4"), 7)
		# ---------------------------------------------------------------- evidence
		"mayor": # he is not a complicated man
			m.size = v(0.8, 1.9, 0.3)
			var card := Color("c8a878")
			m.box(v(0, 0.95, -0.03), v(0.62, 1.5, 0.03), card).box(v(0, 0.05, 0), v(0.7, 0.05, 0.3), card)
			m.at(v(0, 0.6, -0.16), v(-20, 0, 0)).box(v(0, 0, 0), v(0.08, 1.1, 0.03), card).at()
			m.box(v(0, 0.45, 0.0), v(0.44, 0.8, 0.03), Color("3a3a4a"))
			m.box(v(0, 1.08, 0.0), v(0.58, 0.56, 0.03), Color("4a4a5e"))
			m.box(v(0, 1.1, 0.02), v(0.16, 0.5, 0.01), WHITE).box(v(0, 1.1, 0.03), v(0.06, 0.44, 0.01), RED)
			m.at(v(0, 1.56, 0), v(90, 0, 0)).cyl(v(0, -0.02, 0), 0.19, 0.19, 0.035, Color("e8b898"), 0, 0, 16).at()
			m.box(v(0, 1.71, 0.01), v(0.3, 0.09, 0.03), Color("8a6a4a"))
			for x: float in [-0.07, 0.07]:
				m.box(v(x, 1.6, 0.025), v(0.045, 0.045, 0.01), BLACK)
			m.box(v(0, 1.5, 0.025), v(0.2, 0.045, 0.01), WHITE).box(v(0.21, 1.2, 0.03), v(0.07, 0.07, 0.01), Color("e8c83a"))
			m.say(v(0, 0.2, 0.03), v(0, 0, 0), "$4.99", 0.09, RED)
		"pigeon":
			m.size = v(0.3, 0.4, 0.3)
			var grey := Color("7a8290")
			m.ball(v(0, 0.2, 0), v(0.1, 0.1, 0.16), grey).ball(v(0, 0.33, 0.12), v(0.065, 0.075, 0.065), Color("5a7a78"))
			m.box(v(0, 0.2, -0.2), v(0.1, 0.03, 0.16), grey.darkened(0.3)).box(v(0, 0.33, 0.2), v(0.025, 0.02, 0.05), Color("e8a04a"))
			for x: float in [-0.04, 0.04]:
				m.bar(v(x, 0, 0.02), v(x, 0.12, 0), 0.01, Color("e87a4a"))
				m.ball(v(x * 1.4, 0.35, 0.16), v(0.014, 0.014, 0.014), Color("ff5a4a") if o.has("fake") else BLACK, 0, 2.0 if o.has("fake") else 0.0)
			if o.has("fake"):
				m.bar(v(0.02, 0.38, 0.08), v(0.05, 0.56, 0.04), 0.008, STEEL).ball(v(0.05, 0.57, 0.04), v(0.02, 0.02, 0.02), RED)
		"helium":
			m.size = v(0.7, 1.7, 0.6)
			m.box(v(0, 0.75, 0), v(0.62, 1.5, 0.46), Color("c86a9a"), 2)
			m.box(v(0, 1.15, 0.24), v(0.46, 0.3, 0.02), WHITE)
			m.say(v(0, 1.15, 0.26), v(0, 0, 0), ": )", 0.24, BLACK)
			m.cyl(v(0.42, 0, 0), 0.15, 0.15, 1.2, Color("7a9ac4"), 0, 0, 12).ball(v(0.42, 1.2, 0), v(0.15, 0.12, 0.15), Color("7a9ac4"))
			m.box(v(0, 1.56, 0), v(0.4, 0.14, 0.1), Color("e8d8a0"))
			m.say(v(0, 1.56, 0.06), v(0, 0, 0), "4", 0.13, RED)
		"balloons":
			m.size = v(0.5, 2.2, 0.5)
			m.box(v(0, 0.06, 0), v(0.16, 0.12, 0.16), STEEL)
			for i in 6:
				var a := i * 2.4
				var top := v(cos(a) * 0.32, 1.7 + (i % 3) * 0.26, sin(a) * 0.32)
				m.bar(v(0, 0.1, 0), top - v(0, 0.2, 0), 0.008, WHITE)
				m.ball(top, v(0.18, 0.23, 0.18), [RED, Color("ffc864"), Color("5aa0d8"), Color("7ac87a"), Color("d86ab0"), Color("e88a4a")][i], 0, 0.12)
		"tendercake":
			m.size = v(1.3, 1.8, 1.3)
			m.cyl(v(0, 0, 0), 0.6, 0.6, 0.76, WHITE, 5, 0, 20)
			for tier in 3:
				var r := 0.55 - tier * 0.15
				var y := 0.78 + tier * 0.28
				m.cyl(v(0, y, 0), r - 0.05, r - 0.05, 0.26, Color("c8883a"), 0, 0, 16)
				m.cyl(v(0, y + 0.24, 0), r, r - 0.02, 0.04, Color("f0c83a"), 0, 0.05, 16)
				var n := 16 - tier * 4
				for i in n:
					var a := i * TAU / n
					m.at(v(cos(a) * r, y + 0.13, sin(a) * r), v(0, -rad_to_deg(a), 8)).soft(v(0, 0, 0), v(0.09, 0.26, 0.13), 0.04, Color("d89a48") if i % 2 else Color("c07f34"))
				m.at()
			for i in 9:
				var a := i * TAU / 9
				var at := v(cos(a) * 0.17, 1.62, sin(a) * 0.17)
				m.bar(at, at + v(0, 0.16, 0), 0.014, [RED, WHITE, Color("5aa0d8")][i % 3]).ball(at + v(0, 0.2, 0), v(0.02, 0.035, 0.02), Color("ffc050"), 0, 3.0)
			m.light(v(0, 2.0, 0), Color("ffb050"), 1.0, 3.5)
		"fedora": # a wide brim, for people who don't know better
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.36, 0.34, 0.025, col if has else Color("4a4048"), 0, 0, 18).cyl(v(0, 0.02, 0), 0.21, 0.17, 0.2, col if has else Color("4a4048"), 15, 0, 14)
			m.cyl(v(0, 0.025, 0), 0.215, 0.208, 0.05, Color("8a2f36"), 0, 0, 14)
		_:
			Props4.build(kind, m, o)

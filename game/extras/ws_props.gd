class_name WsProps
extends RefCounted
## What the junk workshop needs: Dad's notebook, the ways in, and what's through them. (workshop.gd, ws_places.gd)

const STEEL := Color("8a9298")
const WOOD := Color("8a6440")
const BLACK := Color("1c1a20")
const GOLD := Color("d8a840")
const WHITE := Color("f0ece0")
const TIN := Color("b8443a")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ws_"): return false
	var col := Color(str(o.get("c", "8a8a84")))
	var tag := str(o.get("t", ""))
	if kind.begins_with("ws_dog_"):
		_dog(m, kind.substr(7))
		return true
	match kind:
		"ws_book": # it's been open at page one since 1994
			m.size = v(0, 0, 0)
			m.box(v(0, 0.02, 0), v(0.5, 0.04, 0.34), Color("3a5a8a"))
			for s: float in [-1.0, 1.0]: m.at(v(s * 0.12, 0.055, 0), v(0, 0, s * -7)).box(v(0, 0, 0), v(0.23, 0.02, 0.31), WHITE).at()
			for i in 4: m.box(v(-0.12, 0.072, -0.09 + i * 0.055), v(0.15, 0.004, 0.012), Color("5a6a9a"))
			m.cyl(v(0.12, 0.066, -0.02), 0.07, 0.07, 0.005, Color("e8b84a"), 0, 0, 10).bar(v(0.27, 0.05, 0.12), v(0.33, 0.05, -0.1), 0.012, Color("e8c040"))
		"ws_can": # it fills itself. Nobody's looked into it
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.1, 0.1, 0.22, TIN, 0, 0, 14).cyl(v(0, 0.06, 0), 0.103, 0.103, 0.1, Color("f0d890"), 0, 0, 14).say(v(0, 0.11, 0.106), v(0, 0, 0), "BITS", 0.07, BLACK)
			for i in 5: m.bar(v(0, 0.18, 0), v(sin(i * 1.3) * 0.09, 0.27 + (i % 3) * 0.03, cos(i * 1.3) * 0.07), 0.012, [STEEL, GOLD, Color("c84a42")][i % 3])
		"ws_tin": # a biscuit tin, with a bow on
			m.size = v(0.4, 0.35, 0.3)
			m.soft(v(0, 0.14, 0), v(0.44, 0.26, 0.32), 0.04, TIN).box(v(0, 0.14, 0), v(0.07, 0.275, 0.33), Color("8affc8"), 0, 0.2).box(v(0, 0.14, 0), v(0.45, 0.275, 0.06), Color("8affc8"), 0, 0.2)
			for s: float in [-1.0, 1.0]: m.ball(v(s * 0.07, 0.31, 0), v(0.07, 0.04, 0.04), Color("8affc8"), 0, 0.2)
			m.at(v(0.13, 0.2, 0.17), v(0, 0, -8)).box(v(0, 0, 0), v(0.2, 0.11, 0.01), WHITE).say(v(0, 0, 0.008), v(0, 0, 0), "CHAMP", 0.055, Color("2a4a9a")).at()
		"ws_arrow": # chalk, for somebody short
			m.size = v(0, 0, 0)
			var c := Color("ffe08a") if o.get("glow", 0.0) == 0.0 else Color("8affc8")
			var e: float = o.get("glow", 0.0)
			m.box(v(-0.1, 0.02, 0), v(0.7, 0.012, 0.09), c, 0, e)
			for s: float in [-1.0, 1.0]: m.at(v(0.2, 0.02, s * 0.1), v(0, s * 40, 0)).box(v(0, 0, 0), v(0.36, 0.012, 0.09), c, 0, e).at()
			if tag != "": m.say(v(-0.05, 0.03, 0.34), v(-90, 0, 0), tag, 0.17, c)
		"ws_storsign":
			m.size = v(0.3, 3.2, 0.3)
			for x: float in [-1.2, 1.2]: m.bar(v(x, 0, 0), v(x, 2.0, 0), 0.08, STEEL)
			m.box(v(0, 2.3, 0), v(3.2, 1.2, 0.14), Color("e8883a")).box(v(0, 2.3, 0.075), v(3.0, 1.0, 0.02), Color("2a4a6a"))
			m.say(v(0, 2.5, 0.09), v(0, 0, 0), "STOR-MOR", 0.42, Color("ffd890")).say(v(0, 2.08, 0.09), v(0, 0, 0), "WE'LL KEEP IT. YOU FORGET IT.", 0.15, WHITE)
		"ws_gate": # in a chain link fence
			m.size = v(2.4, 2.2, 0.3)
			for x: float in [-1.2, 1.2]: m.bar(v(x, 0, 0), v(x, 2.3, 0), 0.09, STEEL)
			for y: float in [0.12, 2.1]: m.bar(v(-1.2, y, 0), v(1.2, y, 0), 0.05, STEEL)
			for i in 13: m.bar(v(-1.15 + i * 0.19, 0.12, 0), v(-1.15 + i * 0.19, 2.1, 0), 0.018, STEEL)
			m.box(v(0.0, 1.1, 0.06), v(0.34, 0.4, 0.12), GOLD).ball(v(0.0, 1.06, 0.13), v(0.035, 0.05, 0.02), BLACK)
			m.box(v(-0.65, 1.5, 0.05), v(0.8, 0.4, 0.03), WHITE).say(v(-0.65, 1.5, 0.07), v(0, 0, 0), "LOST YOUR KEY?\nSO HAVE WE", 0.09, BLACK)
		"ws_pipe": # up the wall, with a hook at the top
			m.size = v(0.3, 3.2, 0.3)
			m.bar(v(0, 0.1, 0), v(0, 3.3, 0), 0.09, Color("7a8a80"))
			for y: float in [0.6, 1.6, 2.6]: m.box(v(0, y, 0), v(0.26, 0.07, 0.2), STEEL)
			m.bar(v(0, 3.3, 0), v(-0.35, 3.5, 0), 0.09, Color("7a8a80")).say(v(0, 1.2, 0.1), v(0, 0, 0), "UP", 0.18, Color("ffe08a"))
		"ws_rope": # his own, down
			m.size = v(0, 0, 0)
			m.bar(v(0, 0.05, 0), v(0, -2.6, 0.2), 0.035, Color("c84a42")).box(v(0, 0.07, -0.1), v(0.4, 0.08, 0.3), STEEL).ball(v(0.12, 0.13, -0.1), v(0.06, 0.05, 0.06), Color("f0c040"))
		"ws_hole": # in a hedge. There's hair on it
			m.size = v(2.0, 1.4, 0.8)
			var g := Color("4a7a3a")
			for i in 11:
				var a := PI * i / 10.0
				m.ball(v(cos(a) * 0.78, 0.35 + sin(a) * 0.75, sin(i * 2.1) * 0.1), v(0.36, 0.33, 0.4), g.lightened((i % 3) * 0.05), 15)
			m.ball(v(0, 0.3, -0.05), v(0.5, 0.5, 0.2), Color("10160e"))
			for i in 4: m.ball(v(-0.24 + i * 0.16, 0.015, 0.5 + (i % 2) * 0.14), v(0.05, 0.012, 0.06), Color("5a4630"))
		"ws_fallshole": # four feet of door, for four feet of falls
			m.size = v(1.8, 1.4, 0.8)
			for i in 8:
				var a := PI * i / 7.0
				m.ball(v(cos(a) * 0.75, 0.2 + sin(a) * 0.85, 0), v(0.36, 0.34, 0.4), Color("8a8078").darkened((i % 3) * 0.06), 13)
			m.ball(v(0, 0.35, -0.02), v(0.52, 0.62, 0.2), Color("0c0e14")).box(v(0, 1.35, 0.3), v(0.7, 0.22, 0.03), WOOD, 1).say(v(0, 1.35, 0.32), v(0, 0, 0), "NOT A CAVE", 0.12, WHITE)
		"ws_meetdoor": # it's got its own little bit of wall
			m.size = v(1.6, 2.5, 0.4)
			m.box(v(0, 1.25, 0), v(1.7, 2.5, 0.24), Color("c0b498")).box(v(0, 1.05, 0.13), v(1.0, 2.1, 0.06), Color("a89a7c"), 1).ball(v(0.38, 1.0, 0.19), v(0.05, 0.05, 0.05), GOLD)
			m.box(v(0, 1.6, 0.17), v(0.76, 0.36, 0.02), WHITE).say(v(0, 1.6, 0.185), v(0, 0, 0), "MEETING IN\nPROGRESS", 0.12, BLACK)
		"ws_winch": # where they send the mail up
			m.size = v(1.0, 1.0, 0.8)
			m.box(v(0, 0.3, 0), v(1.0, 0.6, 0.7), Color("5a6a7a")).at(v(0, 0.75, 0), v(0, 0, 90)).cyl(v(0, -0.35, 0), 0.24, 0.24, 0.7, WOOD, 1, 0, 14).at()
			m.bar(v(0, 0.95, 0), v(0.5, 7.5, -0.6), 0.02, WHITE).box(v(0, 0.35, 0.36), v(0.8, 0.3, 0.02), WHITE).say(v(0, 0.35, 0.375), v(0, 0, 0), "DO NOT PULL\n(IT'S A BALLOON)", 0.095, BLACK)
		"ws_facade": # the building he's standing on
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 10.0)
			var d: float = o.get("d", 10.0)
			m.box(v(0, -3.06, 0), v(w, 6.0, d), col, int(o.get("p", 2)))
			for i in int(w / 2.4): m.box(v(-w / 2 + 1.3 + i * 2.4, -1.7, d / 2 + 0.01), v(1.2, 1.0, 0.04), Color("ffe0a0"), 0, 0.5 if i % 3 else 0.0)
			for s: float in [-1.0, 1.0]:
				m.box(v(0, 0.12, s * (d / 2 - 0.1)), v(w, 0.3, 0.2), col.lightened(0.12))
		"ws_curb": # the edge of a roof
			m.size = v(o.get("w", 1.0), 0.3, 0.2)
			m.box(v(0, 0.13, 0), v(o.get("w", 1.0), 0.3, 0.2), col)
		"ws_street": # a long way down
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 40.0)
			var y: float = o.get("y", -6.0)
			m.box(v(0, y - 0.1, 0), v(w, 0.1, 40.0), Color("3a5a34"), 6).box(v(0, y - 0.04, 9.0), v(w, 0.1, 5.0), Color("4a4a52"), 7)
			for i in int(w / 3): m.box(v(-w / 2 + i * 3.0, y + 0.02, 9.0), v(1.2, 0.02, 0.12), Color("c8b85a"))
		"ws_barrier": # somebody thought about it, once
			m.size = v(1.2, 0.9, 0.3)
			for x: float in [-0.5, 0.5]: m.bar(v(x, 0, 0.12), v(x, 0.85, 0), 0.04, WOOD, 1).bar(v(x, 0, -0.12), v(x, 0.85, 0), 0.04, WOOD, 1)
			for i in 6: m.box(v(-0.5 + i * 0.2, 0.72, 0), v(0.2, 0.2, 0.05), Color("f0c040") if i % 2 else BLACK)
		"ws_plank":
			m.size = v(0, 0, 0)
			var w: float = o.get("w", 4.0)
			for s: float in [-0.24, 0.24]: m.box(v(0, 0.03, s), v(w, 0.07, 0.44), WOOD.lightened(0.1 if s > 0 else 0.0), 1)
			for i in int(w): m.box(v(-w / 2 + 0.5 + i, 0.075, 0), v(0.09, 0.02, 0.94), WOOD.darkened(0.3))
		"ws_frisbees":
			m.size = v(1.2, 0.5, 1.0)
			for i in 19: m.at(v(sin(i * 2.4) * 0.05 * i * 0.6, 0.05 + (19 - i) * 0.022, cos(i * 2.4) * 0.05 * i * 0.5), v((i * 7) % 16 - 8, 0, (i * 11) % 18 - 9)).cyl(v(0, 0, 0), 0.17, 0.14, 0.035, [Color("d84a42"), Color("4a8ad8"), Color("e8c040"), Color("5ab05a")][i % 4], 0, 0, 12).at()
			for i in 5: m.ball(v(-0.5 + i * 0.26, 0.08, 0.44), v(0.08, 0.08, 0.08), Color("d8e858"), 15)
		"ws_aerial": # it was his radio's
			m.size = v(0.6, 1.8, 0.5)
			m.box(v(0, 0.4, 0), v(0.8, 0.5, 0.5), WOOD, 1).soft(v(0, 0.92, 0), v(0.66, 0.52, 0.44), 0.05, Color("4a4a52")).box(v(-0.06, 0.93, 0.215), v(0.42, 0.34, 0.02), Color("a8d0f0"), 0, 0.9).light(v(0, 1.0, 0.7), Color("a8d0ff"), 0.6, 3.0)
			if not o.get("bare", false): m.bar(v(0, 1.18, 0), v(-0.3, 1.9, 0), 0.02, STEEL).bar(v(0, 1.18, 0), v(0.34, 1.85, 0), 0.02, STEEL).ball(v(0.34, 1.86, 0), v(0.05, 0.05, 0.05), Color("ff5a4a"), 0, 0.5)
		"ws_dogdish":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.24, 0.18, 0.12, Color(["c84a42", "4a7ac8", "e0b040"][int(o.get("n", 0)) % 3]), 0, 0, 14).cyl(v(0, 0.08, 0), 0.16, 0.16, 0.05, Color("8a5a34"), 15, 0, 12)
		"ws_trophies": # things that have been buried
			m.size = v(1.5, 0.8, 0.8)
			m.ball(v(0, 0.0, 0), v(0.8, 0.5, 0.45), Color("6a4e34"), 12)
			m.at(v(-0.3, 0.45, 0.1), v(0, 20, 60)).soft(v(0, 0, 0), v(0.3, 0.12, 0.14), 0.05, BLACK).at(v(0.2, 0.5, 0.05), v(0, 40, 20)).box(v(0, 0, 0), v(0.09, 0.32, 0.05), Color("4a4a52")).at()
			m.bar(v(0.42, 0.35, 0.1), v(0.62, 0.55, 0.0), 0.05, WHITE).ball(v(0.62, 0.55, 0.05), v(0.07, 0.06, 0.05), WHITE).ball(v(0.05, 0.52, 0.25), v(0.09, 0.09, 0.09), Color("d8e858"), 15)
		"ws_minutes": # it's a stump. With claw marks, in columns
			m.size = v(0.8, 0.7, 0.8)
			m.cyl(v(0, 0, 0), 0.45, 0.38, 0.6, Color("7a5a3a"), 1, 0, 14).cyl(v(0, 0.6, 0), 0.37, 0.37, 0.02, Color("d8b888"), 12, 0, 14)
			for i in 9: m.bar(v(-0.2 + (i % 3) * 0.2, 0.63, -0.2 + (i / 3) * 0.16), v(-0.12 + (i % 3) * 0.2, 0.63, -0.12 + (i / 3) * 0.16), 0.014, Color("6a4a2c"))
		"ws_den": # her desk is a crate, and her chair is a smaller crate
			m.size = v(1.3, 0.8, 0.7)
			m.box(v(0, 0.3, 0), v(1.2, 0.6, 0.6), WOOD, 1).box(v(0.2, 0.62, 0.05), v(0.3, 0.02, 0.24), WHITE).cyl(v(-0.4, 0.6, 0), 0.09, 0.09, 0.02, WHITE).cyl(v(-0.4, 0.62, 0), 0.03, 0.025, 0.12, Color("e8e0c0")).ball(v(-0.4, 0.78, 0), v(0.025, 0.05, 0.025), Color("ffc050"), 0, 2.0).light(v(-0.4, 1.0, 0.3), Color("ffb060"), 1.0, 5.0)
			m.box(v(0, 0.35, 0.305), v(0.8, 0.26, 0.02), WHITE).say(v(0, 0.35, 0.32), v(0, 0, 0), "CLUBHOUSE", 0.14, Color("a83a6a"))
		"ws_kidnote":
			m.size = v(0, 0, 0)
			m.at(v(0, 1.0, 0.05), v(0, 0, float(o.get("a", 4.0)))).box(v(0, 0, 0), v(0.95, 0.7, 0.02), Color("f4e8c0")).say(v(0, 0, 0.015), v(0, 0, 0), tag, o.get("px", 0.13), Color("a83a6a")).box(v(0, 0.33, 0.01), v(0.2, 0.08, 0.02), Color("c8d8e8")).at()
		"ws_cavewall":
			m.size = v(0, 0, 0)
			for i in 5: m.ball(v(-0.8 + i * 0.4, 0.2 + (i % 2) * 0.2, 0), v(0.34, 0.42, 0.3), Color("6a625e").darkened((i % 3) * 0.08), 13)
		"ws_spiderhome": # they've been given furniture
			m.size = v(0.9, 0.6, 0.6)
			m.box(v(0, 0.12, 0), v(0.9, 0.24, 0.6), WOOD, 1)
			for i in 4:
				var x := -0.3 + i * 0.2
				m.box(v(x, 0.29, -0.05), v(0.09, 0.02, 0.09), Color("d890a8")).box(v(x, 0.35, -0.09), v(0.09, 0.12, 0.015), Color("d890a8")).ball(v(x, 0.33, -0.04), v(0.035, 0.03, 0.035), BLACK)
				for k in 3:
					for s: float in [-1.0, 1.0]: m.bar(v(x, 0.33, -0.04 + k * 0.02), v(x + s * 0.06, 0.29, -0.06 + k * 0.035), 0.004, BLACK)
			m.box(v(0, 0.3, 0.14), v(0.3, 0.02, 0.16), WHITE).cyl(v(0, 0.31, 0.14), 0.02, 0.025, 0.03, Color("8ab0d8"))
		"ws_table": # it's a very long meeting
			m.size = v(6.4, 0.8, 1.7)
			m.box(v(0, 0.74, 0), v(6.4, 0.08, 1.7), Color("7a5636"), 1)
			for x: float in [-2.6, 0.0, 2.6]: m.box(v(x, 0.36, 0), v(0.5, 0.7, 0.8), Color("5a3e28"), 1)
			for i in 7:
				m.at(v(-2.7 + i * 0.9, 0.79, 0.45 if i % 2 else -0.45), v(0, i * 13.0 - 30, 0)).box(v(0, 0, 0), v(0.22, 0.015, 0.3), WHITE).at()
				m.cyl(v(-2.35 + i * 0.9, 0.78, -0.3 if i % 2 else 0.35), 0.05, 0.045, 0.1, Color("c8b898"), 0, 0, 10)
			m.cyl(v(0, 0.78, 0), 0.13, 0.1, 0.24, STEEL, 0, 0, 14).box(v(1.2, 0.8, 0.05), v(0.3, 0.05, 0.2), GOLD)
		"ws_weight": # a transformer. It has held down the agenda since 1994
			m.size = v(0, 0, 0)
			m.box(v(0, 0.08, 0), v(0.2, 0.16, 0.16), Color("5a5a62")).box(v(0, 0.08, 0), v(0.12, 0.18, 0.18), Color("c87a3a"))
			for i in 3: m.bar(v(-0.06 + i * 0.06, 0.16, 0), v(-0.1 + i * 0.1, 0.27, 0.05), 0.01, [Color("d84a42"), BLACK, Color("e0c040")][i])
		"ws_motions":
			m.size = v(0, 0, 0)
			for i in 3: m.box(v(-0.75 + i * 0.75, 1.5, 0.03), v(0.6, 0.76, 0.05), GOLD).box(v(-0.75 + i * 0.75, 1.5, 0.06), v(0.5, 0.66, 0.02), WHITE).say(v(-0.75 + i * 0.75, 1.5, 0.075), v(0, 0, 0), ["CARRIED", "CARRIED", "TABLED"][i], 0.1, BLACK)
		"ws_basket": # the side of a gondola
			var w: float = o.get("w", 2.0)
			m.size = v(w, 1.0, 0.24)
			m.box(v(0, 0.45, 0), v(w, 0.9, 0.16), Color("a87a48"), 15).box(v(0, 0.94, 0), v(w + 0.06, 0.12, 0.26), Color("7a4a2a"), 15)
			for i in int(w * 3): m.box(v(-w / 2 + 0.17 + i / 3.0, 0.45, 0.085), v(0.05, 0.86, 0.02), Color("8a6038"))
		"ws_hang": # a rope, going up to something he's decided not to look at
			m.size = v(0.16, 1.0, 0.16)
			m.bar(v(0, 0, 0), v(float(o.get("x", 0.0)), 6.0, float(o.get("z", 0.0))), 0.04, Color("d8c8a0"))
		"ws_below": # the town, from further than he's ever been from a couch
			m.size = v(0, 0, 0)
			m.box(v(0, -16.0, 0), v(90, 0.2, 90), Color("16202a"))
			var r := RandomNumberGenerator.new()
			r.seed = 12
			for i in 420:
				var p := v(r.randf_range(-34, 34), -15.8, r.randf_range(-34, 34))
				if i % 2 == 0: p.z = [-13.0, -2.0, 9.0][i % 3] + (i % 4) * 0.3 # the streets
				elif i % 5 == 0: p.x = 4.0
				m.box(p, v(0.3, 0.1, 0.24), [Color("ffd890"), Color("ffb860"), Color("a8d0ff")][i % 3], 0, 1.2)
		"ws_burner":
			m.size = v(0.7, 1.4, 0.7)
			m.cyl(v(0, 0, 0), 0.32, 0.32, 0.8, Color("c84a42"), 0, 0, 14).cyl(v(0, 0.8, 0), 0.22, 0.12, 0.3, STEEL, 0, 0, 12).ball(v(0, 1.25, 0), v(0.1, 0.18, 0.1), Color("ffb040"), 0, 2.4).light(v(0, 1.7, 0.3), Color("ffb060"), 1.3, 7.0)
		"ws_sandbags":
			m.size = v(1.0, 0.6, 0.6)
			for i in 6: m.soft(v(-0.32 + (i % 3) * 0.32, 0.12 + (i / 3) * 0.2, (i % 2) * 0.1), v(0.34, 0.2, 0.46), 0.09, Color("b8a47c").darkened((i % 3) * 0.06), 15)
		"ws_fort": # two chairs and a sheet with stars on
			m.size = v(2.4, 1.4, 1.8)
			m.gable(v(0, 0.1, 0), v(2.4, 1.4, 1.9), Color("3a4a8a"), 15, Color("2a3870"), 15)
			for i in 14: m.ball(v(-0.9 + (i * 5 % 11) * 0.17, 0.35 + (i % 4) * 0.24, 0.98), v(0.03, 0.03, 0.02), Color("ffe890"), 0, 1.6)
			m.quad(v(-0.4, 0.02, 0.97), v(0.4, 0.02, 0.97), v(0.08, 1.0, 0.97), v(-0.08, 1.0, 0.97), Color("ffd890"), 0, 0.7).light(v(0, 0.6, 1.4), Color("ffd080"), 1.0, 4.0)
		"ws_cones":
			m.size = v(3.4, 1.3, 1.6)
			for i in 27: m.cyl(v(-1.4 + (i % 9) * 0.35, 0.0, -0.5 + (i / 9) * 0.5), 0.15, 0.03, 0.55 + ((i * 5) % 4) * 0.2, Color("ff7a2a"), 0, 0.1, 9)
			m.box(v(0.6, 0.9, 0.62), v(0.9, 0.4, 0.02), WHITE).say(v(0.6, 0.9, 0.635), v(0, 0, 0), "BORROWED", 0.15, Color("2a2a5a"))
		"ws_ties": # a rail, with the same outfit on it
			m.size = v(1.8, 1.8, 0.5)
			for x: float in [-0.85, 0.85]: m.bar(v(x, 0, 0), v(x, 1.7, 0), 0.05, STEEL)
			m.bar(v(-0.85, 1.7, 0), v(0.85, 1.7, 0), 0.05, STEEL)
			for i in 6: m.soft(v(-0.62 + i * 0.25, 1.25, 0), v(0.16, 0.75, 0.42), 0.05, Color("7a90a8"), 15).box(v(-0.62 + i * 0.25, 1.3, 0.22), v(0.06, 0.4, 0.02), Color("8a3a3a"))
		"ws_radio": # it isn't half a radio any more
			m.size = v(0, 0, 0)
			m.soft(v(0, 0.17, 0), v(0.5, 0.32, 0.22), 0.04, Color("c8783a"), 1).box(v(-0.1, 0.18, 0.113), v(0.24, 0.2, 0.01), Color("e8d8a8"), 15)
			m.ball(v(0.15, 0.22, 0.12), v(0.045, 0.045, 0.03), Color("4a8ad8")).ball(v(0.15, 0.1, 0.12), v(0.04, 0.04, 0.03), GOLD).bar(v(0.18, 0.33, -0.05), v(0.34, 0.75, -0.08), 0.014, STEEL).box(v(0, 0.35, 0), v(0.3, 0.03, 0.05), BLACK)
			m.say(v(-0.1, 0.3, 0.12), v(0, 0, 0), "NORB'S", 0.055, Color("2a4a9a"))
		"ws_unitroom": # an empty one, with the door up
			m.size = v(0, 0, 0)
			m.box(v(0, -0.05, 0), v(7.4, 0.1, 6.0), Color("7a7670"), 13).box(v(0, 1.4, -1.6), v(7.4, 2.8, 0.1), Color("8a8478"), 13)
			for x: float in [-3.4, 3.4]: m.box(v(x, 1.4, 1.0), v(0.1, 2.8, 5.4), Color("7a7468"), 13)
			for i in 6: m.box(v(-3.0 + i * 1.2, 1.4, -1.53), v(0.05, 2.8, 0.05), Color("6a6458"))
		"ws_weights":
			m.bar(v(-0.6, 0.3, 0), v(0.6, 0.3, 0), 0.03, STEEL)
			for x: float in [-0.5, -0.38, 0.38, 0.5]: m.at(v(x, 0.3, 0), v(0, 0, 90)).cyl(v(0, -0.04, 0), 0.3, 0.3, 0.08, Color("4a4a54"), 0, 0, 16).at()
		"ws_candles":
			for q: Array in [[-0.4, 0.5], [-0.24, 0.72], [-0.05, 0.4], [0.12, 0.85], [0.3, 0.6], [0.46, 0.36]]: m.cyl(v(q[0], 0, 0.1 * sin(q[0] * 9.0)), 0.06, 0.06, q[1], Color("f0e4d0"), 0, 0, 10).cyl(v(q[0], q[1], 0.1 * sin(q[0] * 9.0)), 0.008, 0.008, 0.06, BLACK, 0, 0, 6)
		"ws_card":
			m.at(v(0, 0.5, 0), v(-8, 0, 0)).box(v(0, 0, 0), v(0.8, 1.0, 0.03), Color("f0d0d8")).say(v(0, 0.18, 0.02), v(0, 0, 0), "WILL", 0.26, Color("b8344a")).say(v(0, -0.14, 0.02), v(0, 0, 0), "YOU", 0.26, Color("b8344a")).at()
		"ws_jars":
			for y: float in [0.1, 0.65, 1.2]:
				m.box(v(0, y, 0), v(1.1, 0.05, 0.35), WOOD, 1)
				for i in 4: m.cyl(v(-0.39 + i * 0.26, y + 0.03, 0), 0.09, 0.09, 0.26, [Color("b8d8a0"), Color("d89a8a"), Color("d8c878"), Color("a8c0d8")][(i + int(y * 5.0)) % 4], 0, 0.12, 12).cyl(v(-0.39 + i * 0.26, y + 0.29, 0), 0.095, 0.095, 0.04, STEEL, 0, 0, 12)
			for x: float in [-0.55, 0.55]: m.box(v(x, 0.75, 0), v(0.05, 1.5, 0.35), WOOD, 1)
		"ws_case": m.box(v(0, 0.3, 0), v(0.95, 0.6, 0.26), Color("2e2a30")).box(v(0, 0.63, 0), v(0.28, 0.06, 0.06), BLACK).box(v(-0.25, 0.42, 0.14), v(0.09, 0.09, 0.02), GOLD).box(v(0.25, 0.42, 0.14), v(0.09, 0.09, 0.02), GOLD)
		"ws_tarp": m.soft(v(0, 0.35, 0), v(1.3, 0.7, 0.8), 0.3, Color("5a7a8a"), 15).soft(v(-0.35, 0.62, 0), v(0.4, 0.4, 0.4), 0.15, Color("5a7a8a"), 15).cyl(v(-0.5, 0.0, 0.42), 0.12, 0.1, 0.02, GOLD, 0, 0, 10)
		"ws_ringfloor":
			m.size = v(0, 0, 0)
			m.box(v(0, -0.05, 0), v(12, 0.1, 5), Color("8a7048"), 12)
			for i in 14: m.ball(v(-4.6 + i * 0.7, 0.3, -1.9), v(0.55, 0.5 + 0.12 * (i % 3), 0.4), Color("3a6a30"), 6)
		"ws_ball": m.ball(v(0, 0.07, 0), v(0.075, 0.075, 0.075), Color("ff8a2a"), 0, 0.15)
		"ws_kept": # it used to be Nothing. More of it each time
			m.size = v(1.6, 1.0, 0.8)
			var cs := [Color("a86a5a"), Color("7a8a9a"), Color("a88a5a"), Color("7a9a72"), Color("8a7aa0")]
			for i in int(o.get("n", 1)):
				var at_ := v(-0.62 + (i % 5) * 0.31, 0.32 * (i / 5), 0.06 * (i % 3) - 0.06)
				match i % 4:
					0: m.box(at_ + v(0, 0.15, 0), v(0.28, 0.3, 0.34), Color("b89868"), 1)
					1: m.cyl(at_, 0.13, 0.11, 0.3, cs[i % 5], 0, 0, 12)
					2: m.box(at_ + v(0, 0.13, 0), v(0.3, 0.26, 0.26), cs[i % 5]).box(at_ + v(0, 0.28, 0), v(0.12, 0.04, 0.04), GOLD)
					3: m.ball(at_ + v(0, 0.14, 0), v(0.14, 0.14, 0.14), cs[i % 5])
		"ws_spike": # slips of paper, on a nail
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.07, 0.06, 0.02, Color("3a3a44"), 0, 0, 12).bar(v(0, 0.02, 0), v(0, 0.26, 0), 0.007, Color("a8b0b8"))
			for i in 5: m.at(v(0, 0.05 + i * 0.03, 0), v(0, i * 47, 3 - (i % 3) * 3)).box(v(0.02, 0, 0), v(0.16, 0.004, 0.11), [Color("f6f0dc"), Color("f4e8a8"), Color("cfe4f0")][i % 3]).at()
		"ws_sign": # over the bench
			m.size = v(0, 0, 0)
			m.box(v(0, 2.42, 0.03), v(1.9, 0.38, 0.05), Color("8a6440"), 1).box(v(0, 2.42, 0.058), v(1.8, 0.31, 0.01), Color("2f5a4a")).say(v(0, 2.48, 0.07), v(0, 0, 0), "PLUNKETT & DAD", 0.17, Color("ffe8b0")).say(v(0, 2.33, 0.07), v(0, 0, 0), "THINGS BUILT", 0.1, Color("c8e0c0"))
		"ws_made": # whatever he's built for them, on a little stand
			m.size = v(0, 0, 0)
			m.box(v(0, 0.3, 0), v(0.34, 0.6, 0.3), Color("8a6440"), 1).box(v(0, 0.61, 0), v(0.4, 0.03, 0.36), Color("6a4a34"), 1)
			var y := 0.63
			match int(o.get("n", 0)):
				0: m.box(v(0, y + 0.09, 0), v(0.24, 0.16, 0.12), Color("b8443a")).cyl(v(-0.06, y + 0.17, 0), 0.05, 0.02, 0.06, GOLD, 0, 0, 10).cyl(v(0.06, y + 0.17, 0), 0.05, 0.02, 0.06, GOLD, 0, 0, 10)
				1: m.at(v(0, y + 0.14, 0), v(90, 0, 0)).cyl(v(0, 0, 0), 0.12, 0.12, 0.015, GOLD, 0, 0.09, 16).at().bar(v(0.05, y + 0.06, 0.02), v(0.16, y, 0.1), 0.014, GOLD).bar(v(-0.05, y + 0.06, 0.02), v(-0.14, y, 0.12), 0.014, Color("a8b0b8"))
				2:
					for x: float in [-0.17, 0.17]: m.bar(v(x, y, 0), v(x, y + 0.34, 0), 0.012, Color("a8b0b8"))
					m.bar(v(-0.17, y + 0.32, 0), v(0.17, y + 0.32, 0), 0.005, Color("f0ece0"))
					for i in 4: m.box(v(-0.12 + i * 0.08, y + 0.25, 0), v(0.06, 0.12, 0.005), [Color("f6f0dc"), Color("f4e8a8")][i % 2])
				3: m.bar(v(0, y, 0), v(0, y + 0.44, 0), 0.035, Color("4a6a8a")).bar(v(0, y + 0.44, 0), v(0, y + 0.44, 0.14), 0.035, Color("4a6a8a")).ball(v(0, y + 0.44, 0.17), v(0.03, 0.03, 0.01), Color("c8e8ff"), 0, 0.6).bar(v(0, y + 0.12, 0), v(0, y + 0.12, 0.12), 0.03, Color("2a2a30"))
				4: m.box(v(0, y + 0.13, 0), v(0.36, 0.24, 0.05), Color("2a2a3a")).say(v(0, y + 0.13, 0.03), v(0, 0, 0), "SHH", 0.17, Color("ffe08a"))
				5: m.cyl(v(0, y, 0), 0.08, 0.08, 0.05, Color("e8e4dc"), 15, 0, 12).ball(v(0, y + 0.13, 0), v(0.09, 0.1, 0.09), Color("ffe8a0"), 0, 1.0)
				6: m.box(v(0, y + 0.1, 0), v(0.24, 0.17, 0.12), Color("26262e")).cyl(v(0.0, y + 0.1, 0.06), 0.05, 0.05, 0.01, Color("8ac0ff"), 0, 0.4, 12).box(v(0.08, y + 0.21, 0), v(0.08, 0.05, 0.05), Color("f0f0f0"), 0, 0.8)
				7: m.cyl(v(0, y, 0), 0.16, 0.16, 0.015, Color("4a3a5a"), 15, 0, 16).ball(v(0, y + 0.07, 0), v(0.1, 0.09, 0.1), Color("4a3a5a"), 15).ball(v(-0.04, y + 0.09, 0.09), v(0.015, 0.015, 0.01), WHITE).ball(v(0.04, y + 0.09, 0.09), v(0.015, 0.015, 0.01), WHITE).ball(v(0, y + 0.18, 0), v(0.025, 0.025, 0.025), GOLD)
				8: m.cyl(v(0, y, 0), 0.09, 0.11, 0.16, Color("7a8a5a"), 15, 0, 14).cyl(v(0, y + 0.15, 0), 0.1, 0.1, 0.02, Color("e0944a"), 0, 0.2, 14).bar(v(0.05, y + 0.14, 0), v(0.12, y + 0.28, 0), 0.01, Color("c8ccd4"))
				9: m.at(v(0, y + 0.14, 0), v(90, 0, 0)).cyl(v(0, -0.02, 0), 0.14, 0.14, 0.05, Color("e8b0c0"), 0, 0, 18).cyl(v(0, 0.03, 0), 0.115, 0.115, 0.006, WHITE, 0, 0, 18).at().bar(v(0, y + 0.14, 0.045), v(0, y + 0.22, 0.045), 0.007, Color("201818")).bar(v(0, y + 0.14, 0.045), v(0.0, y + 0.08, 0.045), 0.009, Color("201818"))
			match int(o.get("m", 3)): # the bit that's just for him
				1: m.soft(v(0.13, y + 0.03, 0.12), v(0.11, 0.05, 0.08), 0.02, Color("d8a040"), 13)
				2: m.ball(v(0.13, y + 0.04, 0.12), v(0.045, 0.045, 0.045), Color("f0f4ff"), 0, 0.5)
				3: m.box(v(0.13, y + 0.02, 0.13), v(0.09, 0.03, 0.06), Color("6a7ab0"), 15)
		_: return false
	return true


## The committee. They sit very straight for it.
static func _dog(m: Kit.Mesher, who: String) -> void:
	var c: Color = {"buddy": Color("a87848"), "princess": Color("f0e8dc"), "gravy": Color("6a4228"), "business": Color("d8b888"), "clerk": Color("4a4a54")}.get(who, Color("a87848"))
	var s: float = {"buddy": 1.15, "princess": 0.55, "gravy": 1.05, "business": 0.7, "clerk": 0.9}.get(who, 1.0)
	var dark := c.darkened(0.35)
	m.size = v(0.5 * s, 1.0 * s, 0.6 * s)
	m.ball(v(0, 0.3 * s, -0.12 * s), v(0.24, 0.3, 0.27) * s, c, 15).ball(v(0, 0.52 * s, 0.04 * s), v(0.19, 0.27, 0.17) * s, c, 15) # sat down
	for x: float in [-0.09, 0.09]: m.bar(v(x * s, 0.45 * s, 0.13 * s), v(x * s, 0.03, 0.2 * s), 0.09 * s, c, 15).ball(v(x * s, 0.04 * s, 0.24 * s), v(0.065, 0.045, 0.09) * s, c.lightened(0.15), 15)
	m.bar(v(0, 0.12 * s, -0.34 * s), v(0.16 * s, 0.34 * s, -0.5 * s), 0.07 * s, c, 15) # and wagging, a bit
	m.ball(v(0, 0.86 * s, 0.1 * s), v(0.18, 0.17, 0.18) * s, c, 15).ball(v(0, 0.8 * s, 0.27 * s), v(0.1, 0.085, 0.14) * s, c.lightened(0.2), 15).ball(v(0, 0.845 * s, 0.4 * s), v(0.042, 0.034, 0.03) * s, BLACK)
	for x: float in [-1.0, 1.0]:
		m.ball(v(x * 0.075 * s, 0.92 * s, 0.24 * s), v(0.026, 0.03, 0.02) * s, BLACK)
		match who:
			"princess", "clerk": m.at(v(x * 0.12 * s, 1.05 * s, 0.06 * s), v(0, 0, -x * 18)).cyl(v(0, -0.05 * s, 0), 0.07 * s, 0.01, 0.2 * s, dark, 15, 0, 6).at()
			_: m.at(v(x * 0.18 * s, 0.82 * s, 0.07 * s), v(0, 0, x * 12)).ball(v(0, 0, 0), v(0.05, 0.17, 0.09) * s, dark, 15).at()
	var collar: Color = {"buddy": Color("c84a42"), "princess": Color("ff7ac0"), "gravy": Color("4a8a4a"), "business": Color("3a5aa0"), "clerk": GOLD}.get(who, Color("c84a42"))
	m.cyl(v(0, 0.66 * s, 0.05 * s), 0.17 * s, 0.17 * s, 0.05 * s, collar, 0, 0.1, 14).ball(v(0, 0.65 * s, 0.22 * s), v(0.035, 0.04, 0.015) * s, GOLD, 0, 0.3)
	match who:
		"business": m.box(v(0, 0.52 * s, 0.215 * s), v(0.09, 0.26, 0.03) * s, Color("a83a32")) # there's a tie
		"princess": m.ball(v(-0.05 * s, 1.08 * s, 0.1 * s), v(0.07, 0.05, 0.03) * s, Color("ff7ac0")).ball(v(0.07 * s, 1.08 * s, 0.1 * s), v(0.07, 0.05, 0.03) * s, Color("ff7ac0"))
		"clerk": m.bar(v(-0.12 * s, 0.93 * s, 0.26 * s), v(0.12 * s, 0.93 * s, 0.26 * s), 0.012, GOLD).bar(v(0.16 * s, 0.95 * s, 0.0), v(0.2 * s, 1.0 * s, 0.24 * s), 0.02, Color("e8c040"))

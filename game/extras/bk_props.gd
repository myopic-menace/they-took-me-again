class_name BackProps
extends RefCounted
## What's been left in the woods behind Maple Street, for back.gd. Fronts face south, like everything else.

const WHITE := Color("f0eadc")
const BLACK := Color("1e1e22")
const WOOD := Color("7a5a3c")
const DARK := Color("4e3a2a")
const STEEL := Color("8c9296")
const RED := Color("c8402e")
const HIDE := Color("a87a50")


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


## A deer. She's very well behaved.
static func deer(m: Kit.Mesher, o: Dictionary) -> void:
	var c := Color(o.get("c", "a87a50"))
	var pale := Color("e8d8bc")
	var down: bool = o.get("lie", false)
	var y := -0.42 if down else 0.0
	m.soft(v(0, 0.86 + y, 0), v(0.4, 0.46, 1.0), 0.19, c, 16)
	m.ball(v(0, 0.78 + y, 0.05), v(0.17, 0.2, 0.44), pale)
	for i in 5: m.ball(v([-0.17, 0.17, -0.18, 0.18, 0.0][i], 1.0 + y, [-0.25, -0.12, 0.12, 0.22, -0.3][i]), v(0.035, 0.03, 0.035), pale, 0, 0, 4, 6)
	for x: float in [-0.13, 0.13]:
		for z: float in [-0.36, 0.36]:
			if down: m.bar(v(x, 0.12, z), v(x * 1.6, 0.06, z + 0.3), 0.045, c.darkened(0.1))
			else: m.bar(v(x, 0.7, z), v(x, 0.1, z), 0.055, c.darkened(0.08), 0, 0, 6, 0.038).bar(v(x, 0.12, z), v(x, 0.0, z + 0.02), 0.045, BLACK)
	m.ball(v(0, 1.0 + y, -0.52), v(0.07, 0.12, 0.06), WHITE) # the tail
	var turn: float = o.get("look", 0.0)
	m.bar(v(0, 0.96 + y, 0.38), v(0, 1.28 + y, 0.6), 0.14, c, 16, 0, 8, 0.1)
	m.at(v(0, 1.34 + y, 0.66), v(8, turn, 0))
	m.soft(v(0, 0, 0.02), v(0.23, 0.24, 0.3), 0.09, c)
	m.soft(v(0, -0.05, 0.22), v(0.14, 0.13, 0.22), 0.06, c.lightened(0.12)).ball(v(0, -0.02, 0.335), v(0.045, 0.035, 0.03), BLACK)
	for x: float in [-1.0, 1.0]:
		if down: m.bar(v(x * 0.085, 0.03, 0.15), v(x * 0.12, 0.03, 0.1), 0.012, BLACK)
		else: m.ball(v(x * 0.108, 0.04, 0.12), v(0.026, 0.036, 0.03), BLACK)
		m.at(v(0, 1.34 + y, 0.66), v(8, turn, 0)).ball(v(x * 0.2, 0.11, -0.06), v(0.12, 0.055, 0.03), c.darkened(0.12))
		if o.get("horns", false):
			m.bar(v(x * 0.06, 0.1, -0.04), v(x * 0.2, 0.42, -0.1), 0.022, Color("d8c8a0"), 0, 0, 5, 0.014).bar(v(x * 0.14, 0.28, -0.07), v(x * 0.1, 0.44, 0.06), 0.015, Color("d8c8a0"), 0, 0, 5, 0.008).bar(v(x * 0.2, 0.42, -0.1), v(x * 0.3, 0.56, -0.04), 0.014, Color("d8c8a0"), 0, 0, 5, 0.006)
	m.at()


static func raccoon(m: Kit.Mesher, p: Vector3) -> void:
	var c := Color("8a8a90")
	m.soft(p + v(0, 0.2, 0), v(0.36, 0.42, 0.28), 0.13, c)
	m.ball(p + v(0, 0.54, 0.02), v(0.2, 0.17, 0.17), c).ball(p + v(0, 0.49, 0.17), v(0.07, 0.05, 0.08), WHITE).ball(p + v(0, 0.5, 0.25), v(0.022, 0.02, 0.02), BLACK)
	for x: float in [-1.0, 1.0]:
		m.ball(p + v(x * 0.09, 0.56, 0.14), v(0.075, 0.05, 0.05), Color("3a3a42")).ball(p + v(x * 0.08, 0.57, 0.185), v(0.02, 0.024, 0.015), WHITE, 0, 0.5)
		m.ball(p + v(x * 0.14, 0.7, 0), v(0.05, 0.06, 0.03), c.darkened(0.2))
		m.bar(p + v(x * 0.16, 0.3, 0.05), p + v(x * 0.2, 0.08, 0.24), 0.05, c.darkened(0.12)).ball(p + v(x * 0.2, 0.07, 0.25), v(0.05, 0.03, 0.05), Color("3a3a42"))
	m.cyl(p + v(0, 0.63, 0), 0.19, 0.18, 0.06, RED).at(p + v(0, 0.65, 0.17), v(12, 0, 0)).box(v(0, 0, 0.05), v(0.3, 0.015, 0.16), RED).at()


## Three little lamps, and one of them's on.
static func signal_(m: Kit.Mesher, on: String) -> void:
	m.size = v(0.25, 3.4, 0.25)
	m.cyl(v(0, 0, 0), 0.16, 0.12, 0.25, Color("3a4044")).bar(v(0, 0.2, 0), v(0, 2.3, 0), 0.055, Color("3a4044"))
	m.soft(v(0, 2.75, 0), v(0.4, 1.1, 0.34), 0.05, Color("d8a828"))
	var i := 0
	for q: Array in [["red", "ff4030"], ["amber", "ffb020"], ["green", "40e070"]]:
		var lit: bool = on == q[0]
		for side in 2:
			m.at(v(0, 3.1 - i * 0.34, 0), v(0, 90.0 * side, 0)).ball(v(0, 0, 0.17), v(0.13, 0.13, 0.07), Color(q[1]) if lit else Color(q[1]).darkened(0.75), 0, 2.2 if lit else 0.0)
			m.box(v(0, 0.15, 0.24), v(0.28, 0.025, 0.14), BLACK).at()
		if lit: m.light(v(0.5, 3.0 - i * 0.34, 0.6), Color(q[1]), 1.1, 5.5)
		i += 1
	m.box(v(0, 1.35, 0.075), v(0.3, 0.4, 0.05), WHITE).say(v(0, 1.35, 0.105), v(0, 0, 0), "WAIT\nHERE", 0.1, BLACK)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("bk_"): return false
	match kind:
		"bk_deer":
			m.size = v(0, 0, 0)
			deer(m, o)
		"bk_way", "bk_out": # a gap, and somebody's marked it
			m.size = v(0, 0, 0)
			for x: float in [-1.0, 1.0]:
				m.bar(v(x * 1.5, 0, 0), v(x * 1.44, 1.35, 0), 0.09, WOOD, 1, 0, 7)
				m.box(v(x * 1.46, 0.95, 0.09), v(0.13, 0.22, 0.02), Color("e8a03a"), 0, 0.15)
			if kind == "bk_way":
				m.bar(v(-1.46, 1.1, 0), v(-0.35, 0.05, 0.25), 0.05, WOOD, 1, 0, 6)
				m.box(v(1.46, 1.34, 0.11), v(0.7, 0.3, 0.03), WOOD, 1).say(v(1.46, 1.34, 0.135), v(0, 0, 0), "TRAIL. PROBABLY", 0.09, WHITE, "hand")
		"bk_board":
			m.size = v(0, 0, 0)
			for x: float in [-0.52, 0.52]: m.bar(v(x, 0, 0), v(x, 2.12, 0), 0.05, DARK, 1, 0, 6)
			m.box(v(0, 1.5, 0), v(1.0, 1.1, 0.06), WOOD, 1).gable(v(0, 2.08, 0), v(1.3, 0.22, 0.4), DARK)
		"bk_parks":
			m.size = v(2.2, 2.0, 0.3)
			for x: float in [-0.95, 0.95]: m.bar(v(x, 0, 0), v(x, 2.0, 0), 0.08, DARK, 1, 0, 7)
			m.box(v(0, 1.2, 0.02), v(1.9, 1.15, 0.07), Color("4a6a48")).box(v(0, 1.12, 0.06), v(1.66, 0.78, 0.02), Color("d8ccaa"))
			m.say(v(0, 1.64, 0.065), v(0, 0, 0), "PUDDING FALLS PARKS", 0.13, Color("f0e4b8"))
			m.gable(v(0, 1.98, 0), v(2.3, 0.35, 0.5), DARK)
			for q: Array in [[-0.6, 0.9, -0.2, 1.1], [-0.2, 1.1, 0.1, 1.0], [0.1, 1.0, 0.3, 1.35], [0.1, 1.0, 0.6, 0.85]]: m.bar(v(q[0], q[1], 0.075), v(q[2], q[3], 0.075), 0.012, Color("a89468"), 0, 0, 4)
			m.ball(v(0.1, 1.0, 0.08), v(0.05, 0.05, 0.02), RED).say(v(0.05, 0.86, 0.08), v(0, 0, 0), "YOU WERE HERE", 0.09, RED)
		"bk_signal": signal_(m, o.get("on", "red"))
		"bk_button":
			m.size = v(0.25, 1.1, 0.25)
			m.bar(v(0, 0, 0), v(0, 1.0, 0), 0.05, STEEL).box(v(0, 1.02, 0), v(0.24, 0.36, 0.16), Color("d8a828")).ball(v(0, 1.0, 0.09), v(0.065, 0.065, 0.04), RED, 0, 0.5)
			m.say(v(0, 1.14, 0.085), v(0, 0, 0), "PUSH", 0.07, BLACK)
		"bk_door":
			m.size = v(1.2, 2.2, 0.2)
			for x: float in [-0.52, 0.52]: m.box(v(x, 1.08, 0), v(0.12, 2.16, 0.16), WHITE)
			m.box(v(0, 2.15, 0), v(1.16, 0.12, 0.16), WHITE).box(v(0, 1.05, 0), v(0.92, 2.06, 0.07), Color("3a6a5a"))
			for y: float in [0.55, 1.45]: m.box(v(0, y, 0.04), v(0.6, 0.62, 0.02), Color("3a6a5a").lightened(0.12))
			m.ball(v(0.36, 1.0, 0.07), v(0.045, 0.045, 0.045), Color("e8c050"), 0, 0.2).say(v(0, 1.92, 0.06), v(0, 0, 0), "12", 0.16, Color("e8c050"))
			m.box(v(0, 0.02, 0.5), v(0.95, 0.03, 0.55), Color("9a7a4a"), 4).say(v(0, 0.045, 0.52), v(-90, 0, 0), "NOT YET", 0.16, BLACK)
			m.box(v(0.7, 1.2, 0), v(0.1, 0.14, 0.08), STEEL).ball(v(0.7, 1.2, 0.05), v(0.025, 0.025, 0.02), Color("ffe8a0"), 0, 1.0).bar(v(0.7, 0, 0), v(0.7, 1.2, 0), 0.03, WOOD)
		"bk_plank":
			m.size = v(0, 0, 0)
			if o.get("up", 0): # on two logs, waiting for a push
				m.box(v(0, 0.3, 0), v(0.95, 0.1, 5.8), Color("b08a5a"), 1)
				for z: float in [-1.5, 1.5]: m.bar(v(-0.7, 0.13, z), v(0.7, 0.13, z), 0.13, DARK, 1, 0, 8)
			else:
				m.box(v(0, 0.09, 0), v(0.95, 0.1, 5.8), Color("b08a5a"), 1)
				for z: float in [-2.7, 2.7]: m.box(v(0, 0.03, z), v(1.15, 0.08, 0.25), DARK, 1)
		"bk_bridge":
			m.size = v(0, 0, 0)
			for i in 13: m.box(v(-3.0 + i * 0.5, 0.08 + sin(i / 12.0 * PI) * 0.02, 0), v(0.46, 0.08, 2.0), WOOD.lightened((i % 3) * 0.05), 1)
			for z: float in [-0.98, 0.98]:
				for x: float in [-3.0, -1.0, 1.0, 3.0]: m.bar(v(x, 0, z), v(x, 0.8, z), 0.06, DARK, 1)
				m.bar(v(-3.1, 0.78, z), v(3.1, 0.78, z), 0.05, WOOD, 1)
		"bk_arm":
			m.size = v(0.3, 1.2, 0.3)
			m.box(v(0, 0.55, 0), v(0.34, 1.1, 0.34), Color("d8a828")).ball(v(0, 1.18, 0), v(0.09, 0.09, 0.09), RED if not o.get("up", 0) else Color("40e070"), 0, 1.6)
			m.box(v(0.3, 1.75, 0), v(0.95, 0.5, 0.06), Color("2a4a3a")).say(v(0.3, 1.75, 0.035), v(0, 0, 0), "TOLL $1", 0.24, Color("ffe08a")).bar(v(0, 1.1, 0), v(0, 1.6, 0), 0.04, STEEL)
			var to := v(0, 2.9, 0.5) if o.get("up", 0) else v(0, 0.95, 2.5)
			for i in 6: m.bar(v(0, 0.9, 0.1).lerp(to, i / 6.0), v(0, 0.9, 0.1).lerp(to, (i + 1) / 6.0), 0.05, RED if i % 2 else WHITE)
		"bk_menu":
			m.size = v(2.6, 2.4, 0.4)
			for x: float in [-1.0, 1.0]: m.bar(v(x, 0, 0), v(x, 0.8, 0), 0.07, STEEL)
			m.soft(v(0, 1.55, 0), v(2.6, 1.6, 0.26), 0.08, Color("6a2a3a"))
			m.box(v(0, 1.42, 0.135), v(2.36, 1.1, 0.02), Color("fff0c8"), 0, 0.75).box(v(0, 2.16, 0.135), v(2.36, 0.26, 0.02), Color("ffb040"), 0, 0.8)
			m.say(v(0, 2.16, 0.15), v(0, 0, 0), "ORDER HERE", 0.24, Color("6a2a3a"))
			m.say(v(-0.58, 1.44, 0.15), v(0, 0, 0), "1  A BAG\n2  THE OTHER BAG\n3  SOUP (HOLD OUT\n    YOUR HANDS)", 0.13, BLACK).say(v(0.72, 1.44, 0.15), v(0, 0, 0), "ALL $3\n\nA TOY\nWITH\nEVERY BAG", 0.13, RED)
			m.light(v(0, 1.5, 1.0), Color("ffd890"), 0.9, 5.0)
		"bk_speaker":
			m.size = v(0.5, 1.3, 0.4)
			m.box(v(0, 0.06, 0), v(0.6, 0.12, 0.5), Color("a8a49a"), 13).bar(v(0, 0.1, 0), v(0, 0.8, 0), 0.08, STEEL)
			m.soft(v(0, 1.05, 0), v(0.5, 0.56, 0.3), 0.08, Color("d8d0b8"))
			for i in 4: m.box(v(0, 0.94 + i * 0.07, 0.155), v(0.32, 0.03, 0.01), BLACK)
			m.ball(v(0.16, 1.26, 0.15), v(0.03, 0.03, 0.02), Color("60ff80"), 0, 2.0)
		"bk_window": # one wall, a window, and somebody behind it
			m.size = v(2.8, 2.8, 0.5)
			var c := Color("d87a4a")
			m.box(v(0, 0.55, 0), v(2.8, 1.1, 0.3), c, 2).box(v(0, 2.5, 0), v(2.8, 0.5, 0.3), c, 2)
			for x: float in [-1.0, 1.0]: m.box(v(x, 1.68, 0), v(0.8, 1.15, 0.3), c, 2)
			m.box(v(0, 1.12, 0.12), v(1.3, 0.07, 0.6), STEEL).box(v(0, 2.76, 0.1), v(3.0, 0.1, 0.7), Color("6a2a3a"))
			for i in 7: m.box(v(-1.2 + i * 0.4, 2.62, 0.5), v(0.4, 0.22, 0.05), RED if i % 2 else WHITE)
			m.box(v(0, 1.7, -0.12), v(1.2, 1.14, 0.02), Color("fff0c0"), 0, 0.8)
			raccoon(m, v(0, 1.14, 0.0))
			m.box(v(-1.0, 1.75, 0.16), v(0.62, 0.42, 0.03), WHITE).say(v(-1.0, 1.75, 0.18), v(0, 0, 0), "SECOND\nWINDOW", 0.13, BLACK)
			if o.get("bag", 0): m.box(v(0.42, 1.33, 0.22), v(0.26, 0.36, 0.18), Color("c8a06a")).say(v(0.42, 1.35, 0.315), v(0, 0, 0), "BAG", 0.1, BLACK)
			m.light(v(0, 1.8, 0.9), Color("ffe0a0"), 1.0, 5.0)
		"bk_toys":
			m.size = v(1.7, 1.6, 0.3)
			for x: float in [-0.75, 0.75]: m.bar(v(x, 0, 0), v(x, 0.8, 0), 0.05, WOOD)
			m.box(v(0, 1.05, 0), v(1.7, 1.0, 0.1), Color("3a5a8a")).say(v(0, 1.44, 0.06), v(0, 0, 0), "COLLECT ALL SIX", 0.15, Color("ffe08a"))
			for i in 6:
				var at := v(-0.5 + (i % 3) * 0.5, 1.2 - (i / 3) * 0.42, 0.05)
				m.box(at + v(0, -0.14, 0.07), v(0.4, 0.03, 0.16), WOOD)
				if int(o.get("n", 0)) > i: toy(m, i, at + v(0, -0.12, 0.08))
				else: m.say(at + v(0, 0.0, 0.01), v(0, 0, 0), "?", 0.2, Color("8aa8d0"))
		"bk_soda": # plugged in to a tree
			m.size = v(0.95, 2.0, 0.8)
			Props.build("vending", m, {"c": "2a7a6a", "t": "FIZZ"})
			m.cyl(v(1.7, 0, -0.5), 0.36, 0.24, 1.9, DARK, 1, 0, 9).bough(v(1.7, 1.7, -0.5), v(1.7, 2.7, -0.5), v(1.0, 0.95, 1.0), Color("5a7a3a"), 0.12).bough(v(1.75, 1.4, -0.45), v(2.3, 2.3, -0.2), v(0.6, 0.5, 0.6), Color("6a8a42"), 0.1).bough(v(1.65, 1.6, -0.5), v(1.1, 2.55, -0.6), v(0.62, 0.5, 0.6), Color("628240"), 0.1).bough(v(1.7, 1.7, -0.5), v(1.95, 2.9, -0.95), v(0.6, 0.5, 0.6), Color("5e7e3c"), 0.08)
			m.box(v(1.62, 0.55, -0.15), v(0.18, 0.26, 0.04), WHITE).box(v(1.62, 0.6, -0.11), v(0.09, 0.09, 0.06), BLACK)
			for i in 6: m.bar(v(0.46 + i * 0.193, 0.12 - sin(i / 6.0 * PI) * 0.09 + i * 0.075, -0.2 + i * 0.015), v(0.46 + (i + 1) * 0.193, 0.12 - sin((i + 1) / 6.0 * PI) * 0.09 + (i + 1) * 0.075, -0.2 + (i + 1) * 0.015), 0.022, BLACK, 0, 0, 5)
		"bk_treecar":
			m.size = v(2.0, 4.5, 3.6)
			Props.build("car", m, {"c": "7a8a6a"})
			m.cyl(v(0.1, 0.4, 0.1), 0.34, 0.2, 3.1, DARK, 1, 0, 9)
			for q: Array in [[0.0, 3.9, 0.0, 1.2], [0.8, 3.5, 0.3, 0.8], [-0.7, 3.6, -0.2, 0.85], [0.1, 3.4, 0.8, 0.7]]: m.bough(v(0.1, 2.9, 0.1), v(q[0], q[1], q[2]), v(q[3], q[3] * 0.8, q[3]), Color("7a8a3a").darkened(q[0] * 0.1), 0.1)
			for i in 7: m.at(v(-0.5 + (i % 4) * 0.3, 1.02 + (i / 4) * 0.16, 1.12 - (i / 4) * 0.12), v(-52, 0, i * 9 - 25)).box(v(0, 0, 0), v(0.16, 0.24, 0.01), Color("f0e8d0") if i % 3 else Color("e8c8c0")).at()
		"bk_meter":
			m.size = v(0.2, 1.4, 0.2)
			m.bar(v(0, 0, 0), v(0, 1.05, 0), 0.04, STEEL).soft(v(0, 1.2, 0), v(0.24, 0.34, 0.18), 0.08, STEEL).ball(v(0, 1.36, 0), v(0.11, 0.09, 0.08), STEEL)
			m.box(v(0, 1.29, 0.09), v(0.15, 0.09, 0.02), Color("d8f0c0"), 0, 0.5)
		"bk_gate", "bk_gateback": # the same gate, from either side of it
			m.size = v(3.4, 1.9, 0.2)
			for x: float in [-1.0, 1.0]:
				m.box(v(x * 0.75, 1.0, 0), v(0.16, 2.0, 0.16), DARK, 1)
				for i in 4: m.box(v(x * (0.95 + i * 0.22), 0.85, 0), v(0.2, 1.6 + (i % 2) * 0.08, 0.05), WOOD.lightened((i % 3) * 0.04), 1)
			if o.get("open", 0): m.at(v(-0.68, 0, 0), v(0, -78, 0))
			else: m.at(v(-0.68, 0, 0))
			var base := m.xf
			for i in 6: m.box(v(0.12 + i * 0.225, 0.9, 0), v(0.21, 1.7, 0.05), Color("8a6a48").lightened((i % 3) * 0.04), 1)
			for y: float in [0.45, 1.4]: m.box(v(0.68, y, 0.04), v(1.34, 0.12, 0.04), DARK, 1)
			if kind == "bk_gate": m.box(v(1.1, 1.0, 0.08), v(0.5, 0.07, 0.05), STEEL).ball(v(0.92, 1.0, 0.13), v(0.04, 0.04, 0.04), STEEL)
			m.xf = base
			m.at()
		"bk_box":
			m.size = v(0.4, 1.4, 0.45)
			m.bar(v(0, 0, 0), v(0, 1.0, 0), 0.08, WOOD, 1, 0, 7).soft(v(0, 1.14, 0), v(0.36, 0.34, 0.56), 0.1, Color("c8703a"))
			m.say(v(0, 1.14, 0.29), v(0, 0, 0), "HERE", 0.12, WHITE).box(v(0.2, 1.24, 0.05), v(0.02, 0.24, 0.05), RED)
			m.box(v(0, 1.42, 0), v(0.7, 0.05, 0.7), DARK, 1)
		"bk_truck":
			m.size = v(2.0, 3.4, 4.2)
			_truck(m, o)
		"bk_cone":
			m.size = v(1.3, 3.0, 1.3)
			m.cyl(v(0, 0, 0), 0.7, 0.62, 0.22, DARK, 1, 0, 12)
			_cone(m, v(0, 0.2, 0), 1.25)
		_: return false
	return true


static func _cone(m: Kit.Mesher, p: Vector3, s: float) -> void:
	m.cyl(p, 0.12 * s, 0.44 * s, 1.0 * s, Color("d8a050"), 16, 0.1, 14)
	for i in 4: m.ball(p + v(0, (1.05 + i * 0.22) * s, 0), v(0.5 - i * 0.1, 0.2, 0.5 - i * 0.1) * s, Color("fff0e0") if i % 2 else Color("ffb0c0"), 0, 0.3, 6, 14)
	m.ball(p + v(0, 1.95 * s, 0), v(0.1, 0.1, 0.1) * s, RED, 0, 0.5)


static func _truck(m: Kit.Mesher, o: Dictionary) -> void:
	var c := Color("f4e8d8")
	m.soft(v(0, 1.45, -0.35), v(1.9, 2.1, 3.3), 0.12, c)
	m.soft(v(0, 1.0, 1.55), v(1.8, 1.2, 1.1), 0.18, c).box(v(0, 1.75, 1.32), v(1.6, 0.6, 0.08), Color("3a5060"), 0, 0.1)
	m.box(v(0, 0.72, -0.35), v(1.94, 0.3, 3.3), Color("f08aa0"))
	for x: float in [-1.0, 1.0]:
		for z: float in [-1.3, 1.3]: m.at(v(x * 0.85, 0.36, z), v(0, 0, 90)).cyl(v(0, -0.12, 0), 0.36, 0.36, 0.24, BLACK, 0, 0, 14).cyl(v(0, -0.13, 0), 0.18, 0.18, 0.26, STEEL).at()
		m.box(v(x * 0.955, 1.75, -0.35), v(0.03, 0.85, 1.7), Color("ffe8b0"), 0, 1.1).box(v(x * 1.08, 1.3, -0.35), v(0.3, 0.05, 1.8), STEEL)
		for i in 6: m.at(v(x * 1.2, 2.3, -1.15 + i * 0.32), v(0, 0, x * -24)).box(v(0, 0, 0), v(0.55, 0.04, 0.32), Color("f08aa0") if i % 2 else WHITE).at()
		m.ball(v(x * 0.6, 0.95, 2.1), v(0.15, 0.15, 0.06), Color("fff0c0"), 0, 1.6)
		m.say(v(x * 0.965, 2.42, -0.35), v(0, 90 * x, 0), "ICE CREAM", 0.3, Color("d84a6a"))
	for i in 10: m.ball(v(-0.8 + (i % 5) * 0.4, 2.56, -1.9 if i < 5 else 1.2), v(0.07, 0.07, 0.07), Color.from_hsv(i * 0.17, 0.6, 1.0), 0, 1.8, 4, 6)
	if not o.get("bare", 0): _cone(m, v(0, 2.5, -0.35), 0.8)
	m.light(v(1.9, 1.9, -0.35), Color("ffd8a0"), 1.4, 7.0)


## The six toys, no bigger than his thumb.
static func toy(m: Kit.Mesher, i: int, p: Vector3) -> void:
	match i:
		0: m.soft(p + v(0, 0.07, 0), v(0.24, 0.09, 0.12), 0.03, RED).soft(p + v(0, 0.13, 0), v(0.13, 0.07, 0.1), 0.03, Color("9ad0e0"))
		1: m.ball(p + v(0, 0.08, 0), v(0.07, 0.08, 0.06), Color("8a8a90")).ball(p + v(0, 0.18, 0), v(0.055, 0.05, 0.05), Color("8a8a90")).box(p + v(0, 0.22, 0.02), v(0.1, 0.02, 0.1), RED)
		2: m.cyl(p + v(0, 0.06, 0), 0.04, 0.12, 0.03, STEEL).cyl(p + v(0, 0.09, 0), 0.12, 0.05, 0.03, STEEL).ball(p + v(0, 0.13, 0), v(0.05, 0.05, 0.05), Color("8ae0c0"), 0, 0.4)
		3: m.box(p + v(0, 0.1, 0), v(0.06, 0.2, 0.05), Color("d8a828")).ball(p + v(0, 0.16, 0.03), v(0.02, 0.02, 0.02), RED, 0, 1.0).ball(p + v(0, 0.05, 0.03), v(0.02, 0.02, 0.02), Color("40e070"), 0, 1.0)
		4: m.box(p + v(0, 0.11, 0), v(0.12, 0.18, 0.09), Color("c8a06a")).say(p + v(0, 0.11, 0.05), v(0, 0, 0), "BAG", 0.05, BLACK)
		5: m.ball(p + v(0, 0.12, 0), v(0.07, 0.08, 0.06), Color("e8c0a0")).cyl(p + v(0, 0.15, 0), 0.1, 0.1, 0.012, Color("5a4030")).cyl(p + v(0, 0.16, 0), 0.06, 0.055, 0.06, Color("5a4030")).box(p + v(0, 0.03, 0), v(0.12, 0.08, 0.08), Color("6a7a9a"))


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "blazefedora": return false
	var c := Color("ff7a1a")
	m.cyl(v(0, y - 0.012, 0), 0.27, 0.27, 0.018, c, 0, 0.35, 20).cyl(v(0, y, 0), 0.17, 0.15, 0.13, c, 0, 0.35, 18).cyl(v(0, y + 0.01, 0), 0.174, 0.17, 0.035, Color("e8f0d0"), 0, 0.8, 18)
	m.ball(v(0, y + 0.13, 0), v(0.15, 0.03, 0.15), c.darkened(0.12), 0, 0.25)
	return true

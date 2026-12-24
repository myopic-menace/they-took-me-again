class_name HmProps
extends RefCounted
## What's in other people's houses on Teaspoon Court. (homes.gd, hm_places.gd)

const STEEL := Color("8a9298")
const WOOD := Color("8a6440")
const BLACK := Color("1c1a20")
const GOLD := Color("d8a840")
const WHITE := Color("f0ece0")
const RED := Color("b8443a")


static func v(x: float, y: float, z: float) -> Vector3:
	return Vector3(x, y, z)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("hm_"): return false
	var tag := str(o.get("t", ""))
	match kind:
		"hm_street":
			m.size = v(0.2, 2.6, 0.2)
			m.bar(v(0, 0, 0), v(0, 2.5, 0), 0.04, STEEL).box(v(0, 2.4, 0), v(1.7, 0.32, 0.05), Color("2f6a4a")).say(v(0, 2.4, 0.03), v(0, 0, 0), "TEASPOON CT", 0.2, WHITE)
			m.box(v(0, 2.02, 0), v(1.2, 0.3, 0.05), Color("e8c040")).say(v(0, 2.02, 0.03), v(0, 0, 0), "NO OUTLET", 0.16, BLACK)
		"hm_way": # the way back
			m.size = v(0.2, 1.7, 0.2)
			m.bar(v(0, 0, 0), v(0, 1.6, 0), 0.045, WOOD, 1).box(v(0.1, 1.45, 0.03), v(1.2, 0.3, 0.05), WHITE, 1).say(v(0.1, 1.45, 0.06), v(0, 0, 0), "MAPLE ST.", 0.17, BLACK)
		"hm_lane": # a gap in the trees by the bus stop
			m.size = v(0.3, 2.6, 0.3)
			m.bar(v(0, 0, 0), v(0, 2.5, 0), 0.05, STEEL).box(v(0, 2.36, 0), v(1.8, 0.34, 0.05), Color("2f6a4a")).say(v(0, 2.36, 0.03), v(0, 0, 0), "TEASPOON CT", 0.21, WHITE)
			m.box(v(0, 1.55, 0.05), v(0.9, 0.7, 0.03), Color("f0e0a0")).say(v(0, 1.55, 0.07), v(0, 0, 0), "NEIGHBORHOOD\nWATCH\nSOMEBODY'S LOOKING", 0.1, BLACK)
			for i in 6: m.box(v(0.9 + (i % 2) * 0.25, 0.02, 0.5 - i * 0.72), v(0.75, 0.04, 0.55), Color("b0aca0").darkened((i % 3) * 0.05), 13)
		"hm_clip": # his own sign, and his own clipboard
			m.size = v(0.9, 1.6, 0.3)
			for x: float in [-0.5, 0.5]: m.bar(v(x, 0, 0), v(x, 1.7, 0), 0.05, WOOD, 1)
			m.box(v(0, 1.35, 0), v(1.3, 0.8, 0.06), Color("3a5a7a")).say(v(0, 1.6, 0.04), v(0, 0, 0), "NEIGHBORHOOD WATCH", 0.12, WHITE)
			m.box(v(0, 1.22, 0.05), v(0.42, 0.5, 0.02), WOOD).box(v(0, 1.2, 0.065), v(0.36, 0.42, 0.01), WHITE).box(v(0, 1.45, 0.07), v(0.14, 0.05, 0.02), STEEL)
			for i in 5: m.box(v(0, 1.33 - i * 0.06, 0.072), v(0.28, 0.012, 0.004), Color("5a6a9a"))
			m.at(v(0.42, 1.1, 0.05), v(0, 0, 14)).box(v(0, 0, 0), v(0.34, 0.16, 0.01), Color("f0e0a0")).say(v(0, 0, 0.008), v(0, 0, 0), "CAPTAIN: ME", 0.05, RED).at()
		"hm_number":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.7, 0), v(0.34, 0.34, 0.04), Color("2a2a30")).say(v(0, 1.7, 0.03), v(0, 0, 0), str(o.get("n", 1)), 0.26, GOLD)
		"hm_mat":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.02, 0), v(0.9, 0.04, 0.56), Color("7a5a3a"), 15).say(v(0, 0.045, 0.05), v(-90, 0, 0), tag, 0.16, BLACK)
		"hm_tape": # exactly down the middle
			m.size = v(0, 0, 0)
			var d: float = o.get("d", 4.0)
			for i in int(d / 0.5): m.at(v((i % 2) * 0.01, 0.015, -d / 2 + 0.25 + i * 0.5), v(0, (i % 3) - 1, 0)).box(v(0, 0, 0), v(0.09, 0.012, 0.47), Color("f0d040")).at()
		"hm_pot": # one of them's plastic
			m.size = v(0.4, 0.9, 0.4)
			m.cyl(v(0, 0, 0), 0.14, 0.19, 0.3, Color("a85a3a"), 0, 0, 12)
			var g := Color("4a8a4a") if int(o.get("real", 0)) == 0 else Color("4aa85a")
			for i in 7:
				var a := i * 0.9
				m.bar(v(0, 0.28, 0), v(sin(a) * 0.26, 0.62 + (i % 3) * 0.12, cos(a) * 0.26), 0.035, g.darkened((i % 2) * 0.12))
			if int(o.get("real", 0)) == 1: m.at(v(0.12, 0.42, 0.2), v(0, 20, 10)).box(v(0, 0, 0), v(0.14, 0.08, 0.005), WHITE).say(v(0, 0, 0.005), v(0, 0, 0), "$4", 0.06, RED).at()
		"hm_bear":
			m.size = v(0, 0, 0)
			var b := Color("a8744a")
			m.ball(v(0, 0.12, 0), v(0.12, 0.13, 0.1), b, 15).ball(v(0, 0.31, 0.02), v(0.1, 0.095, 0.09), b, 15).ball(v(0, 0.28, 0.1), v(0.045, 0.035, 0.03), b.lightened(0.25), 15)
			for s: float in [-1.0, 1.0]: m.ball(v(s * 0.08, 0.39, 0), v(0.035, 0.035, 0.02), b, 15).ball(v(s * 0.035, 0.33, 0.1), v(0.012, 0.012, 0.01), BLACK).ball(v(s * 0.13, 0.16, 0.05), v(0.045, 0.07, 0.045), b, 15).ball(v(s * 0.08, 0.03, 0.1), v(0.05, 0.05, 0.07), b, 15)
		"hm_cans": # on a string. It's a burglar alarm
			m.size = v(0, 0, 0)
			for s: float in [-1.0, 1.0]: m.cyl(v(s * 0.55, 0, 0), 0.05, 0.05, 0.16, WOOD, 1, 0, 8)
			m.bar(v(-0.55, 0.14, 0), v(0.55, 0.14, 0), 0.008, WHITE)
			for i in 5: m.at(v(-0.36 + i * 0.18, 0.07, (i % 2) * 0.03), v(0, 0, i * 9 - 18)).cyl(v(0, -0.06, 0), 0.04, 0.04, 0.12, [STEEL, RED, Color("5a8a5a"), STEEL, Color("d8a840")][i], 0, 0, 10).at()
		"hm_hats": # three. Count them
			m.size = v(0.5, 1.9, 0.5)
			m.bar(v(0, 0, 0), v(0, 1.75, 0), 0.04, WOOD, 1).cyl(v(0, 0, 0), 0.26, 0.2, 0.05, WOOD, 1, 0, 14)
			for q: Array in [[-0.24, 1.35, "a88a5a"], [0.24, 1.35, "8a6a40"], [0, 1.72, "f0ece0"]]:
				m.bar(v(0, q[1] - 0.12, 0), v(q[0], q[1], 0), 0.02, WOOD, 1).cyl(v(q[0], q[1], 0), 0.23, 0.22, 0.025, Color(q[2]), 15, 0, 16).cyl(v(q[0], q[1] + 0.02, 0), 0.13, 0.1, 0.14, Color(q[2]), 15, 0, 14).ball(v(q[0], q[1] + 0.09, 0.12), v(0.03, 0.03, 0.01), GOLD, 0, 0.2)
		"hm_nightlight":
			m.size = v(0, 0, 0)
			m.ball(v(0, 1.15, 0.05), v(0.13, 0.13, 0.04), Color("fff0a8"), 0, 1.4).cyl(v(0, 1.24, 0.06), 0.12, 0.11, 0.015, BLACK, 0, 0, 12).cyl(v(0, 1.25, 0.06), 0.065, 0.055, 0.07, BLACK, 0, 0, 10)
			m.light(v(0, 1.1, 0.3), Color("ffe8a0"), 0.5, 3.0)
		"hm_books": # take one, leave one, be quiet about it
			m.size = v(0.5, 1.5, 0.4)
			m.box(v(0, 0.5, 0), v(0.1, 1.0, 0.1), WOOD, 1).box(v(0, 1.2, 0), v(0.56, 0.46, 0.34), Color("7a5a8a"), 1).box(v(0, 1.2, 0.165), v(0.46, 0.36, 0.02), BLACK).gable(v(0, 1.43, 0), v(0.66, 0.2, 0.46), Color("4a3a5a"))
			for i in 7: m.box(v(-0.19 + i * 0.062, 1.16 + (i % 2) * 0.015, 0.17), v(0.05, 0.24 + (i % 2) * 0.03, 0.02), [RED, GOLD, Color("4a7aa8"), Color("5a9a6a")][i % 4])
		"hm_parrot":
			m.size = v(0.5, 1.8, 0.5)
			m.cyl(v(0, 0, 0), 0.24, 0.2, 0.05, BLACK, 0, 0, 14).bar(v(0, 0, 0), v(0, 1.15, 0), 0.03, GOLD).bar(v(-0.3, 1.15, 0), v(0.3, 1.15, 0), 0.025, WOOD, 1)
			for i in 10: m.bar(v(sin(i * 0.63) * 0.3, 1.02, cos(i * 0.63) * 0.3), v(sin(i * 0.63) * 0.16, 1.88, cos(i * 0.63) * 0.16), 0.008, GOLD)
			m.cyl(v(0, 1.0, 0), 0.31, 0.31, 0.03, GOLD, 0, 0, 16).ball(v(0, 1.9, 0), v(0.05, 0.05, 0.05), GOLD)
			var c := Color("6a9a5a")
			m.at(v(0, 1.32, 0.02), v(-12, 0, 0)).ball(v(0, 0, 0), v(0.1, 0.16, 0.1), c, 15).ball(v(0, 0.18, 0.02), v(0.085, 0.085, 0.085), c.lightened(0.1), 15).ball(v(0, 0.16, 0.11), v(0.028, 0.045, 0.04), GOLD).bar(v(0, -0.1, -0.05), v(0, -0.32, -0.13), 0.035, RED).at()
			for s: float in [-1.0, 1.0]: m.ball(v(s * 0.045, 1.52, 0.09), v(0.018, 0.018, 0.012), WHITE).ball(v(s * 0.045, 1.52, 0.102), v(0.009, 0.009, 0.006), BLACK).ball(v(s * 0.1, 1.31, -0.01), v(0.03, 0.12, 0.07), Color("4a7ab8"), 15)
			m.at(v(0, 1.52, 0.1), v(90, 0, 0)).cyl(v(-0.045, 0, 0), 0.028, 0.028, 0.004, BLACK, 0, 0, 10).cyl(v(0.045, 0, 0), 0.028, 0.028, 0.004, BLACK, 0, 0, 10).at() # its own little glasses
		"hm_eggs":
			m.size = v(0, 0, 0)
			for i in 12: m.box(v(-0.55 + (i % 4) * 0.42, 0.7 + (i / 4) * 0.46, 0), v(0.38, 0.42, 0.06), Color("9a948a").darkened((i % 3) * 0.05), 15)
			for i in 48: m.ball(v(-0.66 + (i % 12) * 0.14, 0.62 + (i / 12) * 0.32, 0.04), v(0.045, 0.045, 0.04), Color("8a847a"), 0, 0, 3, 6)
		"hm_rota":
			m.size = v(0, 0, 0)
			m.box(v(0, 1.5, 0), v(1.5, 1.0, 0.04), WHITE).say(v(0, 1.88, 0.025), v(0, 0, 0), "THE WATCH", 0.14, BLACK)
			m.say(v(-0.05, 1.42, 0.025), v(0, 0, 0), "MON  DALE\nTUE  A PETERSON\nWED  Q.\nTHU  DUCHESS\nFRI  (RUNNING LATE)\nSAT  HIS MOM\nSUN  ...", 0.085, Color("2a3a6a"))
		"hm_flap":
			m.size = v(0, 0, 0)
			m.box(v(0, 0.32, 0.02), v(0.5, 0.56, 0.05), Color("2a5a50")).box(v(0, 0.3, 0.05), v(0.4, 0.46, 0.02), Color("c8d8d0")).box(v(0, 0.52, 0.06), v(0.42, 0.03, 0.03), STEEL)
		"hm_bowl":
			m.size = v(0, 0, 0)
			m.cyl(v(0, 0, 0), 0.24, 0.2, 0.1, Color("d86a9a"), 0, 0, 16).cyl(v(0, 0.075, 0), 0.17, 0.17, 0.03, Color("7a4a2a") if int(o.get("full", 0)) else Color("a04a70"), 15, 0, 14).say(v(0, 0.05, 0.24), v(0, 0, 0), "DUCHESS", 0.075, WHITE)
		"hm_dogbed": # better than his
			m.size = v(1.2, 1.7, 1.2)
			for x: float in [-0.55, 0.55]:
				for z: float in [-0.55, 0.55]: m.bar(v(x, 0, z), v(x, 1.65, z), 0.045, GOLD)
			m.soft(v(0, 0.24, 0), v(1.1, 0.3, 1.1), 0.12, Color("d88ab0"), 15).box(v(0, 1.68, 0), v(1.24, 0.09, 1.24), Color("b85a8a"), 15)
			for i in 9: m.ball(v(-0.55 + i * 0.137, 1.6, 0.6), v(0.05, 0.07, 0.02), Color("ffd0e4"))
			m.soft(v(0, 0.42, -0.36), v(0.7, 0.14, 0.26), 0.06, WHITE, 15).ball(v(0.05, 0.4, 0.12), v(0.34, 0.02, 0.28), Color("b86a92"), 15) # there's a dent in it
		"hm_collar": # all there is of her
			m.size = v(0, 0, 0)
			m.at(v(0, 0.62, 0.2), v(62, 0, 0)).cyl(v(0, 0, 0), 0.115, 0.115, 0.045, Color("e0488a"), 0, 0.15, 18).at()
			for i in 7: m.ball(v(sin(i * 0.9) * 0.118, 0.63 + cos(i * 0.9) * 0.055, 0.22 + cos(i * 0.9) * 0.1), v(0.014, 0.014, 0.014), WHITE, 0, 0.6)
			m.ball(v(0, 0.52, 0.3), v(0.035, 0.04, 0.02), GOLD, 0, 0.4)
			m.bar(v(0, 0.66, 0.1), v(0.05, 0.4, -0.35), 0.012, Color("4a8a7a")).bar(v(0.05, 0.4, -0.35), v(-0.04, 0.04, -0.7), 0.012, Color("4a8a7a")).bar(v(-0.04, 0.03, -0.7), v(0.06, 0.03, -1.1), 0.012, Color("4a8a7a"))
		"hm_paper":
			m.size = v(0, 0, 0)
			m.at(v(0, 0.05, 0), v(0, 0, 90)).cyl(v(0, -0.17, 0), 0.05, 0.05, 0.34, Color("d8d4c4"), 13, 0, 8).cyl(v(0, -0.02, 0), 0.053, 0.053, 0.03, RED, 0, 0, 8).at()
		"hm_mail": # up to the light switch
			m.size = v(1.6, 1.2, 1.2)
			for i in 90:
				var a := i * 2.399
				var r := sqrt(i / 90.0)
				m.at(v(cos(a) * r * 0.95, 0.04 + (1.0 - r) * 0.95 + (i % 4) * 0.02, sin(a) * r * 0.75), v((i * 17) % 30 - 15 + sin(a) * r * 25, i * 47, (i * 23) % 24 - 12 - cos(a) * r * 25)).box(v(0, 0, 0), v(0.34, 0.015, 0.2), [WHITE, Color("e8dcc0"), Color("d8b880"), Color("c8d8e8"), WHITE][i % 5])
				if i % 4 == 0: m.box(v(0.12, 0.01, -0.05), v(0.05, 0.01, 0.06), RED)
				m.at()
			m.ball(v(0, 0.35, 0), v(0.75, 0.6, 0.6), Color("d8ccb0"), 13)
		"hm_shoes":
			m.size = v(1.4, 0.3, 0.6)
			for i in 12: m.at(v(-0.65 + (i / 2 % 6) * 0.24, 0.06, -0.16 + (i / 2 / 6) * 0.3), v(0, (i * 13) % 24 - 12, 0)).soft(v((i % 2) * 0.1, 0, 0), v(0.09, 0.1, 0.26), 0.035, [Color("e86a3a"), Color("4a8ac8"), WHITE][i / 2 % 3]).at()
		"hm_kidboard": # it's about somebody
			m.size = v(0, 0, 0)
			m.box(v(0, 1.35, 0), v(2.2, 1.3, 0.05), WOOD, 1).box(v(0, 1.35, 0.03), v(2.06, 1.16, 0.02), Color("c89a64"), 15)
			m.box(v(0, 1.42, 0.045), v(0.46, 0.54, 0.01), WHITE).ball(v(0, 1.45, 0.055), v(0.09, 0.1, 0.004), Color("ecc4aa")).box(v(0, 1.57, 0.06), v(0.28, 0.03, 0.006), BLACK).box(v(0, 1.61, 0.06), v(0.16, 0.08, 0.006), BLACK).box(v(0, 1.27, 0.055), v(0.2, 0.2, 0.006), BLACK).say(v(0, 1.75, 0.05), v(0, 0, 0), "WHO IS HE???", 0.12, RED)
			for q: Array in [[-0.75, 1.62, "f0e0a0"], [-0.78, 1.12, "a8d0e8"], [0.76, 1.62, "e8b0c0"], [0.74, 1.14, "b8e0a8"], [0.3, 0.95, "f0ece0"]]:
				m.at(v(q[0], q[1], 0.05), v(0, 0, q[0] * 8)).box(v(0, 0, 0), v(0.36, 0.28, 0.008), Color(q[2])).box(v(0, 0.04, 0.006), v(0.26, 0.015, 0.003), BLACK).box(v(0, -0.02, 0.006), v(0.2, 0.015, 0.003), BLACK).at()
				m.bar(v(q[0], q[1] + 0.1, 0.07), v(0, 1.5, 0.07), 0.007, RED)
		"hm_kiddesk":
			m.size = v(0.9, 0.5, 0.5)
			m.soft(v(0, 0.22, 0), v(0.9, 0.44, 0.5), 0.05, Color("3a7ab8")).box(v(0, 0.46, 0), v(0.92, 0.06, 0.52), WHITE).box(v(-0.2, 0.5, 0), v(0.3, 0.012, 0.22), Color("f0e0a0"))
			m.cyl(v(0.28, 0.49, 0), 0.16, 0.15, 0.012, BLACK, 0, 0, 14).cyl(v(0.28, 0.5, 0), 0.09, 0.075, 0.09, BLACK, 0, 0, 12)
		"hm_dish":
			m.size = v(0.5, 1.4, 0.5)
			m.bar(v(0, 0, 0), v(0, 1.2, 0), 0.03, WOOD, 1).at(v(0, 1.25, 0), v(50, 200, 0)).cyl(v(0, 0, 0), 0.08, 0.28, 0.16, STEEL, 0, 0, 14).bar(v(0, 0.05, 0), v(0, 0.36, 0), 0.012, RED).at()
		"hm_vac": # held out in front
			m.size = v(0, 0, 0)
			m.bar(v(0.2, 0.95, 0.25), v(0.2, 0.15, 0.8), 0.03, STEEL).soft(v(0.2, 0.09, 0.9), v(0.4, 0.14, 0.24), 0.05, RED).soft(v(0.2, 0.55, 0.52), v(0.2, 0.5, 0.16), 0.07, Color("5a7a9a"))
		_: return false
	return true

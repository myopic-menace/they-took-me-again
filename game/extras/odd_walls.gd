class_name OddWalls
extends RefCounted
## What's under the dirt. Eight walls, each 848 by 400, painted a long time ago by somebody with a ladder and an opinion.
## SPOILERS: docs/spoilers/odd-SPOILERS.md

const W := 848.0
const H := 400.0
const CREAM := Color("e8dcbc")
const RED := Color("a83a30")
const BLUE := Color("3a5a7a")
const GREEN := Color("3f6a4c")
const INK := Color("2c2620")
const GOLD := Color("d8a040")


static func say(c: CanvasItem, x: float, y: float, s: String, px: int, col: Color, font: Font = Kit.bold) -> void:
	var w := font.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	c.draw_string(font, Vector2(x - w / 2.0, y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, col)


static func panel(c: CanvasItem, col: Color, edge: Color) -> void:
	c.draw_rect(Rect2(14, 12, W - 28, H - 24), Color(col, 0.94))
	c.draw_rect(Rect2(26, 24, W - 52, H - 48), edge, false, 6.0)


static func oval(c: CanvasItem, at: Vector2, r: Vector2, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 28: pts.append(at + Vector2.from_angle(TAU * i / 28.0) * r)
	c.draw_colored_polygon(pts, col)


static func draw(c: CanvasItem, id: String) -> void:
	match id:
		"dot":
			panel(c, BLUE, CREAM)
			say(c, 330, 108, "GULP 'N' GO", 74, CREAM)
			say(c, 330, 158, "EST. ON A TUESDAY", 30, GOLD)
			say(c, 330, 250, "DRINKS", 84, CREAM)
			say(c, 330, 306, "(SOME COLD)", 40, CREAM)
			say(c, 330, 356, "HOT DOGS. SAME ONES AS INSIDE.", 26, GOLD)
			c.draw_rect(Rect2(680, 130, 66, 210), Color("7ab8d8")) # a bottle, very big
			c.draw_rect(Rect2(698, 72, 30, 62), Color("7ab8d8"))
			c.draw_rect(Rect2(694, 58, 38, 18), RED)
			c.draw_rect(Rect2(680, 200, 66, 70), CREAM)
			say(c, 713, 244, "BLUE", 24, BLUE)
			c.draw_rect(Rect2(690, 140, 8, 190), Color(1, 1, 1, 0.45))
		"wanda":
			panel(c, CREAM, RED)
			say(c, 300, 92, "PIE", 78, RED)
			for i in 3:
				say(c, 300, 158 + i * 62, ["FIRST PIE ............ 5¢", "SECOND PIE ........ 5¢", "THIRD PIE ........... SEE DOCTOR"][i], 34, INK)
				c.draw_colored_polygon(PackedVector2Array([Vector2(50, 156 + i * 62), Vector2(96, 156 + i * 62), Vector2(88, 136 + i * 62), Vector2(58, 136 + i * 62)]), Color("b8743a"))
			say(c, 300, 352, "(HE SAYS IT'S FINE)", 30, RED)
			var d := Vector2(700, 170) # that's the doctor
			c.draw_rect(Rect2(d + Vector2(-70, 66), Vector2(140, 130)), Color("f8f8f4"))
			c.draw_circle(d, 58, Color("e0ac88"))
			c.draw_rect(Rect2(d + Vector2(-46, -78), Vector2(92, 26)), Color("f8f8f4"))
			c.draw_circle(d + Vector2(0, -64), 17, Color("b8c0c8"))
			for s: float in [-22.0, 22.0]:
				c.draw_circle(d + Vector2(s, -8), 6, INK)
				c.draw_circle(d + Vector2(s * 1.9, 22), 17, Color("e0988a")) # it's all in there
			c.draw_arc(d + Vector2(0, 20), 18, 0.2, PI - 0.2, 12, INK, 5)
			c.draw_colored_polygon(PackedVector2Array([d + Vector2(-58, 110), d + Vector2(58, 110), d + Vector2(36, 76), d + Vector2(-36, 76)]), Color("b8743a"))
			c.draw_rect(Rect2(d + Vector2(-66, 108), Vector2(132, 12)), Color("8a5228"))
		"quill":
			panel(c, GREEN, GOLD)
			say(c, W / 2, 104, "READ A BOOK.", 70, CREAM)
			say(c, W / 2, 180, "ANY BOOK.", 60, CREAM)
			say(c, W / 2, 262, "PUT IT BACK.", 74, GOLD)
			for i in 15:
				var h := 50.0 + (i * 37) % 30
				c.draw_rect(Rect2(80 + i * 46, 366 - h, 40, h), [RED, BLUE, CREAM, GOLD, Color("6a4a6a")][i % 5])
				c.draw_rect(Rect2(80 + i * 46, 366 - h + 12, 40, 6), Color(0, 0, 0, 0.3))
			c.draw_rect(Rect2(80 + 7 * 46, 280, 40, 86), GREEN) # there's one out
			say(c, 80 + 7 * 46 + 20, 340, "?", 44, GOLD)
		"dale":
			panel(c, CREAM, INK)
			say(c, W / 2, 112, "WANTED", 104, RED)
			var p := Vector2(150, 250)
			c.draw_rect(Rect2(p + Vector2(-86, -96), Vector2(172, 200)), Color("c8b890"))
			c.draw_circle(p, 50, INK)
			c.draw_rect(Rect2(p + Vector2(-74, -36), Vector2(148, 12)), INK)
			c.draw_rect(Rect2(p + Vector2(-38, -76), Vector2(76, 44)), INK)
			c.draw_rect(Rect2(p + Vector2(-70, 56), Vector2(140, 48)), INK)
			say(c, p.x, p.y + 20, "?", 60, CREAM)
			say(c, 530, 190, "ONE SHERIFF", 62, INK)
			say(c, 530, 242, "THE LAST ONE'S GONE FISHING", 32, INK)
			say(c, 530, 284, "HAT SUPPLIED. INQUIRE WITHIN.", 32, INK)
			say(c, 530, 346, "REWARD: SOME", 42, RED)
		"carl":
			panel(c, Color("4a8a54"), CREAM)
			say(c, 300, 96, "HOLE 19", 80, CREAM)
			say(c, 300, 146, "PAR 1. ANYBODY CAN DO IT.", 32, GOLD)
			oval(c, Vector2(620, 300), Vector2(74, 34), INK)
			oval(c, Vector2(620, 306), Vector2(64, 26), Color("14100c"))
			c.draw_line(Vector2(620, 300), Vector2(620, 80), CREAM, 8)
			c.draw_colored_polygon(PackedVector2Array([Vector2(624, 80), Vector2(740, 112), Vector2(624, 144)]), RED)
			for i in 9: c.draw_circle(Vector2(120 + i * 48, 300), 6, CREAM)
			c.draw_colored_polygon(PackedVector2Array([Vector2(536, 280), Vector2(536, 320), Vector2(564, 300)]), CREAM)
			say(c, 300, 366, "(only joking, it's a wall)", 22, Color(CREAM, 0.75))
			for i in 16: c.draw_circle(Vector2(600 + (i * 29) % 66, 270 + (i * 17) % 60), 4, Color(0.7, 0.7, 0.7, 0.4)) # they've all had a go
		"gary":
			panel(c, Color("c8b48c"), BLUE)
			say(c, W / 2, 78, "SECURITY GUARD OF THE YEAR", 44, BLUE)
			for i in 5:
				var p := Vector2(116 + i * 154, 200)
				c.draw_circle(p, 58, Color("f0e4c4"))
				c.draw_circle(p, 58, GOLD, false, 6.0)
				c.draw_circle(p + Vector2(0, 6), 36, Color("dca888"))
				c.draw_rect(Rect2(p + Vector2(-38, -34), Vector2(76, 18)), BLUE)
				c.draw_rect(Rect2(p + Vector2(-30, -18), Vector2(60, 7)), INK)
				for s: float in [-13.0, 13.0]: c.draw_circle(p + Vector2(s, 2), 4, INK)
				var hair := Color("5a3a24")
				var q := p + Vector2(0, 19)
				match i:
					0: c.draw_rect(Rect2(q + Vector2(-13, -3), Vector2(26, 7)), hair)
					1:
						for s: float in [-1.0, 1.0]: c.draw_colored_polygon(PackedVector2Array([q, q + Vector2(s * 24, -4), q + Vector2(s * 30, 16)]), hair)
					2: # nobody talks about this one
						c.draw_rect(Rect2(q + Vector2(-46, -6), Vector2(92, 11)), hair)
						for s: float in [-46.0, 46.0]: c.draw_arc(q + Vector2(s, -12), 11, 0, TAU, 16, hair, 6)
					3:
						c.draw_rect(Rect2(q + Vector2(-22, -4), Vector2(44, 9)), hair)
						for s: float in [-22.0, 13.0]: c.draw_rect(Rect2(q + Vector2(s, 0), Vector2(9, 32)), hair)
					4: c.draw_line(q + Vector2(-20, 0), q + Vector2(20, 0), hair, 3)
				say(c, p.x, 296, str(1985 + i), 32, INK)
			say(c, W / 2, 354, "THERE WAS ONE ENTRY EVERY YEAR", 30, BLUE)
		"gus":
			panel(c, Color("a8443a"), CREAM)
			var p := Vector2(300, 190)
			oval(c, p, Vector2(150, 78), CREAM)
			for q: Array in [[-60, -20, 40, 26], [40, 20, 46, 30], [90, -30, 26, 18]]: oval(c, p + Vector2(q[0], q[1]), Vector2(q[2], q[3]), INK)
			for x: float in [-110.0, -62.0, 0.0, 62.0, 108.0]: # count them
				c.draw_rect(Rect2(p + Vector2(x - 11, 50), Vector2(22, 84)), CREAM)
				c.draw_rect(Rect2(p + Vector2(x - 11, 122), Vector2(22, 14)), INK)
			oval(c, p + Vector2(-172, -46), Vector2(50, 40), CREAM)
			oval(c, p + Vector2(-190, -30), Vector2(34, 24), Color("e0a898"))
			for s: float in [-200.0, -180.0]: c.draw_circle(p + Vector2(s, -30), 4, INK)
			for s: float in [-186.0, -158.0]: c.draw_circle(p + Vector2(s, -62), 5, INK)
			for s: float in [-206.0, -140.0]: oval(c, p + Vector2(s, -78), Vector2(18, 9), INK)
			say(c, 640, 100, "THIS IS", 40, CREAM)
			say(c, 640, 154, "GERALDINE", 54, GOLD)
			say(c, 640, 214, "IF SHE'S OUT,", 32, CREAM)
			say(c, 640, 254, "THIS IS WHAT", 32, CREAM)
			say(c, 640, 294, "SHE LOOKS LIKE.", 32, CREAM)
			say(c, 424, 364, "SHE KNOWS WHAT SHE'S DONE", 26, GOLD)
		"mom": # in chalk paint, and most of it by somebody who couldn't reach
			c.draw_rect(Rect2(14, 12, W - 28, H - 24), Color("6a90a8", 0.9))
			c.draw_rect(Rect2(14, 300, W - 28, 88), Color("6aa058"))
			var chalk := Color("fff8e8")
			c.draw_circle(Vector2(90, 78), 34, Color("f0d050"))
			for i in 9: c.draw_line(Vector2(90, 78) + Vector2.from_angle(i * 0.7) * 42, Vector2(90, 78) + Vector2.from_angle(i * 0.7 + 0.05) * 62, Color("f0d050"), 6)
			c.draw_polyline(PackedVector2Array([Vector2(150, 318), Vector2(148, 196), Vector2(292, 200), Vector2(296, 316), Vector2(150, 318)]), chalk, 8)
			c.draw_polyline(PackedVector2Array([Vector2(130, 200), Vector2(222, 118), Vector2(316, 202)]), Color("c84a3a"), 10)
			c.draw_rect(Rect2(204, 256, 36, 60), Color("8a5a3a"))
			c.draw_rect(Rect2(166, 222, 28, 26), Color("f0d050"))
			for q: Array in [[400, 1.0, "c86a9a", "MY MOM"], [510, 0.72, "4a6ac0", "ME"]]:
				var f := Vector2(q[0], 330)
				var k: float = q[1]
				c.draw_line(f + Vector2(0, -34) * k, f + Vector2(0, -92) * k, Color(q[2] as String), 26 * k)
				for s: float in [-1.0, 1.0]:
					c.draw_line(f + Vector2(0, -36) * k, f + Vector2(s * 20, 0) * k, chalk, 6)
					c.draw_line(f + Vector2(0, -78) * k, f + Vector2(s * 40, -58 - s * 20) * k, chalk, 6)
				c.draw_circle(f + Vector2(0, -120) * k, 28 * k, Color("f0c8a8"))
				for s: float in [-9.0, 9.0]: c.draw_circle(f + Vector2(s, -124) * k, 3.5, INK)
				c.draw_arc(f + Vector2(0, -116) * k, 13 * k, 0.3, PI - 0.3, 10, INK, 4)
				if k == 1.0: # she's got the hat
					c.draw_line(f + Vector2(-42, -142), f + Vector2(42, -146), INK, 9)
					c.draw_rect(Rect2(f + Vector2(-24, -172), Vector2(48, 28)), INK)
				say(c, f.x, 366, q[3], 24, chalk, Kit.hand)
			oval(c, Vector2(660, 96), Vector2(104, 30), Color("b8c0c8"))
			oval(c, Vector2(660, 74), Vector2(48, 30), Color("a8e0c0"))
			for i in 5: c.draw_circle(Vector2(584 + i * 38, 102), 8, [Color("f05a4a"), Color("f0d050"), Color("6ad07a")][i % 3])
			for s: float in [-14.0, 14.0]: c.draw_circle(Vector2(660 + s, 70), 5, INK)
			c.draw_arc(Vector2(660, 74), 13, 0.3, PI - 0.3, 10, INK, 4)
			say(c, 690, 178, "A UFO (REAL)", 34, chalk, Kit.hand)
			say(c, 700, 366, "NORBERT, AGE 6", 30, chalk, Kit.hand)

class_name Sketch
extends RefCounted
## A police sketch, drawn from what people said they saw, and holding it up next to somebody. turns.gd asks for both.


## What they share: how to draw him, out of the bits that have been picked.
class Easel extends Turns.Desk:
	const SKIN := Color("f0d4bc")
	const GINGER := Color("c8602a")

	func oval(c: Vector2, r: Vector2, col: Color) -> void:
		var l := PackedVector2Array()
		for i in 28: l.append(c + Vector2(cos(i * TAU / 28.0) * r.x, sin(i * TAU / 28.0) * r.y))
		draw_colored_polygon(l, col)
		l.append(l[0])
		draw_polyline(l, INK, 2.5, true)

	## had: which of the three it is, for each of the five. -1 is not there yet.
	func man(c: Vector2, had: Array) -> void:
		if had[0] >= 0: draw_rect(Rect2(c + Vector2(-20, 60), Vector2(40, 48)), SKIN.darkened(0.12))
		draw_colored_polygon(PackedVector2Array([c + Vector2(-92, 168), c + Vector2(-62, 98), c + Vector2(62, 98), c + Vector2(92, 168)]), Color("7a8a9a"))
		draw_polyline(PackedVector2Array([c + Vector2(-92, 168), c + Vector2(-62, 98), c + Vector2(62, 98), c + Vector2(92, 168)]), INK, 2.5, true)
		if had[3] == 1 or had[3] == 2: # it goes behind his chin, and down
			var b: Color = GINGER if had[3] == 1 else Color("a8a8a4")
			var l := PackedVector2Array([c + Vector2(-50, 26), c + Vector2(50, 26), c + Vector2(38, 158), c + Vector2(-38, 158)])
			draw_colored_polygon(l, b)
			for i in 7: draw_line(c + Vector2(-42 + i * 14, 34), c + Vector2(-33 + i * 11, 156), b.darkened(0.25), 2)
		match had[0]:
			0: oval(c + Vector2(0, -14), Vector2(46, 92), SKIN)
			1: oval(c + Vector2(0, -2), Vector2(76, 74), SKIN)
			2:
				oval(c + Vector2(0, -50), Vector2(38, 74), SKIN)
				oval(c + Vector2(0, 22), Vector2(78, 52), SKIN)
				draw_colored_polygon(PackedVector2Array([c + Vector2(-36, -44), c + Vector2(36, -44), c + Vector2(35, 0), c + Vector2(-35, 0)]), SKIN)
			_:
				for i in 14: draw_arc(c + Vector2(0, -8), 74.0, i * TAU / 14.0, i * TAU / 14.0 + 0.24, 4, Color(INK, 0.35), 2)
		var e := c + Vector2(0, -26)
		if had[2] >= 0:
			for s: float in [-1.0, 1.0]:
				var at := e + Vector2(s * 21, 0)
				if had[2] == 2: draw_arc(at, 11, 0.3, PI - 0.3, 8, INK, 3)
				else:
					draw_circle(at, 13, INK)
					draw_circle(at, 11, Color.WHITE)
					draw_circle(at + (Vector2(-6, 0) if had[2] == 0 else Vector2(s * 6, s * 3)), 5, INK)
		match had[1]:
			0: draw_line(e + Vector2(-42, -21), e + Vector2(42, -21), Color("6a3418"), 11)
			1: draw_line(e + Vector2(-36, -21), e + Vector2(-8, -21), Color("6a3418"), 11)
			2: for s: float in [-1.0, 1.0]: draw_line(e + Vector2(s * 7, -19), e + Vector2(s * 33, -25), Color("6a3418"), 9)
		if had[0] >= 0:
			draw_arc(c + Vector2(0, 0), 10, 0.2, PI - 0.2, 8, INK, 3)
			draw_arc(c + Vector2(0, 26), 20, 0.4, PI - 0.4, 10, INK, 3)
		if had[3] == 0:
			for i in 9: draw_circle(c + Vector2(cos(i * PI / 8.0) * 56, 28 + sin(i * PI / 8.0) * 46), 17, GINGER)
		elif had[3] > 0: # and across the top of it
			var b: Color = GINGER if had[3] == 1 else Color("a8a8a4")
			for i in 9: draw_line(c + Vector2(-48 + i * 12, 40 + absf(i - 4) * -4.0), c + Vector2(-44 + i * 11, 76), b, 9)
		var a := c + Vector2(98, 128)
		match had[4]:
			0: # it seems happy enough
				oval(a, Vector2(38, 25), Color("f4efe2"))
				draw_line(a + Vector2(24, -10), a + Vector2(30, -40), Color("f4efe2"), 15)
				draw_circle(a + Vector2(30, -46), 15, Color("3a7a4a"))
				draw_colored_polygon(PackedVector2Array([a + Vector2(42, -52), a + Vector2(64, -44), a + Vector2(42, -39)]), Color("e8a030"))
				draw_circle(a + Vector2(35, -50), 2.6, Color.WHITE)
				draw_line(c + Vector2(72, 112), a + Vector2(6, 24), Color("7a8a9a"), 20)
			1:
				draw_colored_polygon(PackedVector2Array([a + Vector2(-30, 10), a + Vector2(48, -26), a + Vector2(48, 34)]), Color("d8a838"))
				draw_circle(a + Vector2(-32, 8), 13, Color("a83028"))
			2:
				draw_rect(Rect2(a + Vector2(-30, -4), Vector2(74, 44)), Color("8a5a34"))
				draw_arc(a + Vector2(7, -4), 13, PI, TAU, 10, INK, 4)


# ================================================================ draw him
class Draw extends Easel:
	## rows: [[who said it, what they said, [the three things it could mean], which is right, what he says when he's drawn it], ...five of them]
	## no: what he says when he's rubbing one out.
	var on := 0
	var pick := 0
	var had: Array = [-1, -1, -1, -1, -1]
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void:
		pick = o.rows[on][3]
		put()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.y + w.x, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if hush <= 0.0: put()

	func put() -> void:
		var r: Array = o.rows[on]
		if pick != int(r[3]):
			say(o.no[slips % o.no.size()], false)
			return
		had[on] = pick
		say(r[4])
		hush = 0.9
		on += 1
		pick = 0
		if on >= o.rows.size():
			done = true
			end(marks(), 4.5)

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(452, 206 + i * 70), Vector2(396, 60))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: try it     %s: draw it in" % [Controls.key("move"), Controls.key("use")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		var r := Rect2(area.position + Vector2(36, 66), Vector2(396, 352))
		paper(r)
		var show_ := had.duplicate()
		if not done and hush <= 0.0: show_[on] = pick # he's trying it, lightly
		man(r.get_center() + Vector2(-16, 0), show_)
		if done:
			paper(Rect2(area.position + Vector2(470, 160), Vector2(360, 130)))
			block(Rect2(area.position + Vector2(484, 170), Vector2(332, 110)), o.name, 40, RED, Kit.bold, true)
		else:
			var q: Array = o.rows[on]
			paper(Rect2(area.position + Vector2(452, 70), Vector2(396, 116)), Color("d8e4e8"))
			draw_string(Kit.bold, area.position + Vector2(468, 98), q[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 20, INK)
			block(Rect2(area.position + Vector2(468, 104), Vector2(364, 76)), q[1], 25, BLUE, Kit.hand)
			for i in 3:
				paper(spot(i), PAPER, i == pick)
				block(spot(i).grow_individual(-12, -4, -12, -4), q[2][i], 23, INK, Kit.bold, true)
		speaks(436)


# ================================================================ and hold it up
class Meet extends Easel:
	## checks: [[what's on the sketch, what he says when it's on the man as well], ...]. All he can do is go down the list.
	var on := 0
	var here := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: check()

	func _input(e: InputEvent) -> void:
		if ended or done or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		check()

	func check() -> void:
		if hush > 0.0 or here < 1.0: return
		say(o.checks[on][1])
		hush = 0.8
		on += 1
		if on >= o.checks.size():
			done = true
			end(1.0, 4.5)

	func step(dt: float) -> void:
		super(dt)
		here = move_toward(here, 1.0, dt * 0.55)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: check it against the sketch     %d of %d" % [Controls.key("use"), on, o.checks.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("5a3a34"))
		var d := Rect2(r.position + Vector2(530, 16), Vector2(296, 348)) # the door, and the parking lot
		draw_rect(d.grow(10), Color("d8d0c0"))
		draw_rect(d, Color("e8b070"))
		draw_rect(Rect2(d.position + Vector2(0, 250), Vector2(296, 98)), Color("8a7a6a"))
		draw_circle(d.position + Vector2(74, 90), 34, Color("f8e0a0"))
		var bob := absf(sin(t * 7.0)) * 6.0 * float(here < 1.0)
		man(d.position + Vector2(126, 186.0 - bob), [2, 0, 1, 1, 0])
		if here < 1.0: draw_rect(d, Color(0.96, 0.86, 0.7, 1.0 - here))
		var p := Rect2(r.position + Vector2(20, 18), Vector2(300, 340))
		paper(p)
		draw_set_transform(p.position + Vector2(134, 170), -0.03, Vector2(0.8, 0.8))
		man(Vector2.ZERO, [2, 0, 1, 1, 0])
		draw_set_transform(Vector2.ZERO)
		for i in o.checks.size():
			var y: float = r.position.y + 50 + i * 62
			var box := Rect2(r.position.x + 336, y, 30, 30)
			draw_rect(box, PAPER)
			if i < on:
				draw_line(box.position + Vector2(5, 15), box.position + Vector2(12, 24), RED, 5)
				draw_line(box.position + Vector2(12, 24), box.position + Vector2(28, 1), RED, 5)
			draw_string(Kit.bold, box.position + Vector2(40, 23), o.checks[i][0], HORIZONTAL_ALIGNMENT_LEFT, 130, 21, PAPER)
		speaks(436)

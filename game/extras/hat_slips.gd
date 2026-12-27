class_name HatSlips
extends Turns.Desk
## SPOILERS. "The Fedora Copycat": five order slips with the names blacked out, and whose HEAD is each one for? The hat goes on it when it's right.
## rows: [[what the slip says, [three heads], which, what he says when he's got it], ...]. The heads are the ones _head can draw. no: when he hasn't.

const HEADS := {"bun": "One with a BUN", "curlers": "One in CURLERS", "badge": "One with a hat ON", "small": "A very SMALL one", "round": "A very ROUND one", "tall": "One with tall hair", "gnome": "One with a POINT", "goat": "One with HORNS"}
var on := 0
var pick := 0
var had: Array = []
var hat := -1.0 # since it was put on
var done := false


func begin() -> void: said = o.get("ask", "")


func auto() -> void:
	pick = o.rows[on][2]
	put()


func _input(e: InputEvent) -> void:
	if ended or done: return
	var w := way(e)
	if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, 3)
	elif e is InputEventMouseMotion:
		for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
	elif Mini.pressed(e):
		get_viewport().set_input_as_handled()
		if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
		put()


func put() -> void:
	if hat >= 0.0 or done: return
	var r: Array = o.rows[on]
	if pick != int(r[2]):
		say(o.no[slips % o.no.size()], false)
		return
	say(r[3])
	hat = 0.0


func step(dt: float) -> void:
	super(dt)
	if hat < 0.0 or done: return
	hat += dt
	if hat < 1.5: return
	had.append(o.rows[on][1][o.rows[on][2]])
	hat = -1.0
	pick = 0
	on += 1
	if on >= o.rows.size():
		done = true
		say(o.last)
		end(marks(), 4.0)


func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(66 + i * 254, 186), Vector2(240, 236))


func _draw() -> void:
	frame(o.title, "" if done else "Whose head is it for?     %s: pick     %s: that one" % [Controls.key("move"), Controls.key("use")])
	cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
	if done:
		for i in had.size():
			var r := Rect2(area.position + Vector2(36 + i * 164, 130), Vector2(152, 210))
			paper(r)
			_head(had[i], r.position + Vector2(76, 190), 0.72)
			_fedora(had[i], r.position + Vector2(76, 190), 0.72, 1.0)
	else:
		var q: Array = o.rows[on]
		var top := Rect2(area.position + Vector2(100, 62), Vector2(680, 112))
		paper(top, Color("f4ecc0"))
		block(Rect2(top.position + Vector2(16, 8), Vector2(200, 28)), "ONE FEDORA, FOR:", 21, INK, Kit.bold)
		draw_rect(Rect2(top.position + Vector2(218, 10), Vector2(170 + (on * 37) % 90, 24)), INK)
		block(Rect2(top.position + Vector2(16, 40), Vector2(648, 68)), q[0], 27, BLUE, Kit.hand)
		for i in 3:
			var r := spot(i)
			paper(r, PAPER, i == pick)
			_head(q[1][i], r.position + Vector2(120, 192), 1.08)
			if i == pick and hat >= 0.0: _fedora(q[1][i], r.position + Vector2(120, 192), 1.08, clampf(hat * 2.4, 0.0, 1.0))
			block(Rect2(r.position + Vector2(8, 200), Vector2(224, 32)), HEADS[q[1][i]], 21, INK, Kit.bold, true)
	speaks(436)


func _oval(at: Vector2, r: Vector2, c: Color) -> void:
	var l := PackedVector2Array()
	for i in 28: l.append(at + Vector2(cos(i * TAU / 28.0) * r.x, sin(i * TAU / 28.0) * r.y))
	draw_colored_polygon(l, c)


## Only the shape of them. at is the middle of the shoulders, s how big.
func _head(who: String, at: Vector2, s: float) -> void:
	var c := Color("3a3f4c")
	var small := who in ["small", "gnome"]
	var k := s * (0.62 if small else 1.0)
	var h := at + Vector2(0, -78) * k # the middle of the face
	if who == "goat":
		draw_colored_polygon(PackedVector2Array([at + Vector2(-30, 0) * k, at + Vector2(34, 0) * k, h + Vector2(24, 10) * k, h + Vector2(-24, 10) * k]), c)
		_oval(h + Vector2(4, 0) * k, Vector2(28, 40) * k, c)
		for d: float in [-1.0, 1.0]:
			_oval(h + Vector2(4 + d * 38, -14) * k, Vector2(17, 7) * k, c)
			draw_polyline(PackedVector2Array([h + Vector2(4 + d * 12, -32) * k, h + Vector2(4 + d * 26, -58) * k, h + Vector2(4 + d * 44, -62) * k]), c, 9.0 * k)
		draw_colored_polygon(PackedVector2Array([h + Vector2(-6, 36) * k, h + Vector2(14, 36) * k, h + Vector2(4, 60) * k]), c)
		return
	draw_colored_polygon(PackedVector2Array([at + Vector2(-70, 0) * k, at + Vector2(-52, -26) * k, at + Vector2(52, -26) * k, at + Vector2(70, 0) * k]), c)
	draw_rect(Rect2(at + Vector2(-15, -50) * k, Vector2(30, 30) * k), c)
	_oval(h, (Vector2(42, 42) if who == "round" else Vector2(33, 41)) * k, c)
	match who:
		"bun":
			_oval(h + Vector2(0, -52) * k, Vector2(20, 17) * k, c)
			for d: float in [-1.0, 1.0]: draw_arc(h + Vector2(d * 14, 0) * k, 11 * k, 0, TAU, 20, Color("e8e0c8"), 2.5)
		"curlers":
			for i in 5:
				var a := -PI + i * PI / 4.0
				_oval(h + Vector2(cos(a) * 38, sin(a) * 44) * k, Vector2(14, 12) * k, c)
				draw_line(h + Vector2(cos(a) * 38 - 9, sin(a) * 44) * k, h + Vector2(cos(a) * 38 + 9, sin(a) * 44) * k, Color("e8e0c8"), 2.0)
		"badge":
			_oval(h + Vector2(0, -26) * k, Vector2(64, 9) * k, c)
			draw_colored_polygon(PackedVector2Array([h + Vector2(-30, -26) * k, h + Vector2(-22, -62) * k, h + Vector2(0, -70) * k, h + Vector2(22, -62) * k, h + Vector2(30, -26) * k]), c)
			draw_circle(at + Vector2(28, -12) * k, 7 * k, Color("f0b030"))
		"tall": _oval(h + Vector2(0, -48) * k, Vector2(36, 50) * k, c)
		"gnome":
			draw_colored_polygon(PackedVector2Array([h + Vector2(-38, -18) * k, h + Vector2(6, -118) * k, h + Vector2(38, -18) * k]), c)
			draw_colored_polygon(PackedVector2Array([h + Vector2(-32, 10) * k, h + Vector2(32, 10) * k, h + Vector2(0, 74) * k]), c)
		"small":
			for d: float in [-1.0, 1.0]: _oval(h + Vector2(d * 36, 2) * k, Vector2(9, 12) * k, c)


## They're all his size, so where one stops depends on what's under it.
func _fedora(who: String, at: Vector2, s: float, down: float) -> void:
	var up: float = {"bun": 140.0, "curlers": 132.0, "badge": 150.0, "small": 52.0, "round": 104.0, "tall": 170.0}.get(who, 104.0)
	var y := lerpf(230.0, up, 1.0 - pow(1.0 - down, 3.0))
	var p := at + Vector2(0, -y) * s
	var c := Color("8a5a34")
	draw_colored_polygon(PackedVector2Array([p + Vector2(-38, 0) * s, p + Vector2(-32, -42) * s, p + Vector2(-12, -50) * s, p + Vector2(0, -43) * s, p + Vector2(12, -50) * s, p + Vector2(32, -42) * s, p + Vector2(38, 0) * s]), c)
	draw_rect(Rect2(p + Vector2(-38, -13) * s, Vector2(76, 13) * s), Color("2c2018"))
	_oval(p, Vector2(68, 9) * s, c.darkened(0.15))

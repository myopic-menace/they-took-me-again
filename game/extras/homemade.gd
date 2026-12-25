class_name HomeMade
extends RefCounted
## Three more things to do that turns.gd can ask for: a review written by two people, a carton to turn around, and something to pull up.


# ================================================================ write it together
class Duet extends Turns.Desk:
	## lines: [[how it starts, [how it could go on, what the other one says to that], ...three], ...]. There's no wrong way to write it.
	## who: the other one. signed: what goes at the bottom.
	var on := 0
	var pick := 0
	var wrote: Array[String] = []
	var since := 9.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: put()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w.y != 0 or w.x != 0: pick = posmod(pick + w.y + w.x, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if hush <= 0.0: put()

	func put() -> void:
		var l: Array = o.lines[on]
		wrote.append("%s %s" % [l[0], l[pick + 1][0]])
		say(l[pick + 1][1])
		Sound.play("paper", -8.0)
		since = 0.0
		hush = 1.0
		on += 1
		pick = 0
		if on >= o.lines.size():
			done = true
			end(1.0, 5.5)

	func step(dt: float) -> void:
		super(dt)
		since += dt

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(516, 70 + i * 92), Vector2(334, 82))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick     %s: write it" % [Controls.key("move"), Controls.key("use")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		var r := Rect2(area.position + Vector2(36, 70), Vector2(808 if done else 460, 344))
		paper(r)
		for i in 9: draw_line(r.position + Vector2(14, 62 + i * 33), r.position + Vector2(r.size.x - 14, 62 + i * 33), Color(BLUE, 0.14), 1)
		draw_string(Kit.bold, r.position + Vector2(20, 34), o.head, HORIZONTAL_ALIGNMENT_LEFT, -1, 23, INK)
		var s := " ".join(PackedStringArray(wrote))
		if not done: s = (s + " " + str(o.lines[on][0]) + " ______").strip_edges()
		block(Rect2(r.position + Vector2(20, 46), Vector2(r.size.x - 40, 236)), s, 27 if done else 25, BLUE)
		if done: draw_string(Kit.hand, r.position + Vector2(20, 322), o.signed, HORIZONTAL_ALIGNMENT_RIGHT, r.size.x - 40, 25, RED)
		else:
			for i in 3:
				paper(spot(i), PAPER, i == pick)
				block(spot(i).grow_individual(-12, -6, -12, -6), o.lines[on][i + 1][0], 23, BLUE, Kit.hand, true)
			block(Rect2(area.position + Vector2(516, 350), Vector2(334, 60)), "%d of %d" % [on + 1, o.lines.size()], 20, Color("e8dcc0"), Kit.bold, true)
		if wrote.is_empty(): speaks(436)
		else:
			face(o.who, Rect2(area.position + Vector2(36, 436), Vector2(62, 62)))
			block(Rect2(area.position + Vector2(112, 438), Vector2(740, 56)), said, 23, UI.AMBER, Kit.hand, true)


# ================================================================ around the back
class Carton extends Turns.Desk:
	## sides: [[big words, small words, what he says when he's read it], ...four of them], the front first. Turn it till they've all been read.
	const HALF := 118.0
	const HIGH := 270.0
	var turned := 0.0 # in quarters
	var goal := 0
	var read_: Array = [0]
	var rest_ := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: if absf(turned - goal) < 0.02: turn(1)

	func turn(by: int) -> void:
		if absf(turned - goal) > 0.5: return
		goal += by
		Sound.play("paper", -10.0)

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w.x != 0: turn(w.x)
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			turn(1)

	func step(dt: float) -> void:
		super(dt)
		turned = move_toward(turned, goal, dt * 2.2)
		if done or not is_equal_approx(turned, goal): return
		var i := posmod(goal, 4)
		if i in read_:
			if said != o.sides[i][2] and goal != 0: said = o.sides[i][2]
			return
		read_.append(i)
		say(o.sides[i][2])
		if read_.size() == 4:
			done = true
			end(1.0, 4.0)

	func _side(i: int, a: float) -> void:
		var wide := cos(a) * HALF * 2.0
		if wide < 3.0: return
		var mid := area.position + Vector2(440, 248)
		var x := mid.x + sin(a) * HALF * 1.0 - wide / 2.0
		var lit := 0.72 + 0.28 * cos(a)
		draw_set_transform(Vector2(x, mid.y - HIGH / 2.0), 0.0, Vector2(wide / (HALF * 2.0), 1.0))
		var r := Rect2(0, 0, HALF * 2.0, HIGH)
		draw_rect(r, Color(0.95 * lit, 0.94 * lit, 0.9 * lit))
		draw_rect(Rect2(0, 0, r.size.x, 34), Color(0.2 * lit, 0.42 * lit, 0.7 * lit))
		draw_rect(Rect2(0, HIGH - 26, r.size.x, 26), Color(0.2 * lit, 0.42 * lit, 0.7 * lit))
		var s: Array = o.sides[i]
		var y := 44.0
		if s.size() > 3: # the gray square, with a hat on it
			draw_rect(Rect2(66, 40, 104, 92), Color("9a9a96") * lit)
			draw_rect(Rect2(84, 78, 68, 7), Color("3a3430"))
			draw_rect(Rect2(98, 58, 40, 22), Color("3a3430"))
			y = 134.0
		block(Rect2(12, y, r.size.x - 24, 74 if s.size() > 3 else 104), s[0], 30, INK, Kit.bold, true)
		block(Rect2(14, y + (74 if s.size() > 3 else 108), r.size.x - 28, 34 if s.size() > 3 else 46), s[1], 18, Color("4a4a52"), Kit.bold, true)
		if i == int(o.get("sticker", -1)): # right over the word he wants
			draw_set_transform(Vector2(x + wide * 0.56, mid.y + 34), -0.09, Vector2(wide / (HALF * 2.0), 1.0))
			draw_rect(Rect2(-96, -30, 196, 62), Color("f0842a"))
			block(Rect2(-92, -28, 188, 58), o.price, 30, INK, Kit.bold, true)
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		frame(o.title, "%s or %s: turn it around     %d of 4" % [Controls.key("move"), Controls.key("use"), read_.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("5a7a86"))
		draw_rect(Rect2(r.position + Vector2(0, 316), Vector2(848, 60)), Color("8a8e90"))
		var mid := area.position + Vector2(440, 248)
		draw_set_transform(mid + Vector2(0, HIGH / 2.0 + 4), 0.0, Vector2(1.0, 0.16))
		draw_circle(Vector2.ZERO, 168, Color(0, 0, 0, 0.3))
		draw_set_transform(Vector2.ZERO)
		var here := fposmod(turned, 4.0)
		var l: Array = []
		for i in 4:
			var a := wrapf((i - here) * PI / 2.0, -PI, PI)
			if cos(a) > 0.01: l.append([i, a])
		l.sort_custom(func(p: Array, q: Array) -> bool: return cos(p[1]) < cos(q[1]))
		for q: Array in l: _side(q[0], q[1])
		var lean := absf(sin(here * PI)) * 22.0
		draw_colored_polygon(PackedVector2Array([mid + Vector2(-HALF - lean, -HIGH / 2.0), mid + Vector2(HALF + lean, -HIGH / 2.0), mid + Vector2(HALF * 0.86, -HIGH / 2.0 - 34), mid + Vector2(-HALF * 0.86, -HIGH / 2.0 - 34)]), Color("dcd8cc"))
		draw_rect(Rect2(mid + Vector2(-HALF * 0.86, -HIGH / 2.0 - 50), Vector2(HALF * 1.72, 18)), Color("f0ece0"))
		speaks(436)


# ================================================================ pull on three
class Pull extends Turns.Desk:
	## Somebody underneath knocks three times. He pulls on the third. ups: what he says each time it comes up. miss: when he pulls on nothing.
	const BEATS := [0.62, 0.62, 0.5, 0.78, 0.44, 0.62] # how far apart the knocks are, each time
	const NEAR := 0.27
	var up := 0
	var clock := -1.4 # since the first knock
	var knocks := 0
	var tall := 0.0
	var shake := 0.0
	var used := false
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func beat() -> float: return BEATS[up % BEATS.size()]

	func auto() -> void: if absf(clock - beat() * 2.0) < 0.12: pull()

	func _input(e: InputEvent) -> void:
		if ended or done or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		pull()

	func pull() -> void:
		if done or used or clock < -0.9: return
		used = true
		if absf(clock - beat() * 2.0) > NEAR:
			say(o.miss[slips % o.miss.size()], false)
			return
		say(o.ups[up])
		up += 1
		Sound.play("pop", -2.0, 0.8 + up * 0.06)
		shake = 1.0
		if up >= o.ups.size():
			done = true
			end(marks(), 4.5)

	func step(dt: float) -> void:
		super(dt)
		shake = move_toward(shake, 0.0, dt * 2.4)
		tall = move_toward(tall, float(up), dt * 5.0)
		if done: return
		clock += dt
		if knocks < 3 and clock >= beat() * knocks:
			knocks += 1
			Sound.play("thump", -4.0, 1.0 + 0.08 * knocks)
		if clock > beat() * 2.0 + (1.5 if used else 0.7):
			if not used: say(o.late, false)
			clock = -1.0
			knocks = 0
			used = false

	func _draw() -> void:
		frame(o.title, "%s: pull, on the third knock     %d of %d" % [Controls.key("use"), up, o.ups.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("1c2844"))
		for i in 30: draw_circle(r.position + Vector2(8 + fmod(i * 211.7, 832), 6 + fmod(i * 53.9, 200)), 1.6, Color(1, 1, 0.9, 0.6))
		var g := r.position.y + 286.0
		draw_rect(Rect2(r.position.x + 590, g - 150, 200, 150), Color("3a4260")) # her house, and the one light in it
		draw_colored_polygon(PackedVector2Array([Vector2(r.position.x + 570, g - 150), Vector2(r.position.x + 690, g - 214), Vector2(r.position.x + 810, g - 150)]), Color("2c3350"))
		draw_rect(Rect2(r.position.x + 664, g - 112, 48, 52), Color("e8c86a") if fmod(t, 7.0) > 1.6 else Color("4a5272"))
		draw_rect(Rect2(r.position.x, g, 848, 90), Color("3a2c22"))
		draw_rect(Rect2(r.position.x, g, 848, 12), Color("38582e"))
		var c := Vector2(r.position.x + 330, g)
		var out := 14.0 + tall * 38.0 + shake * 8.0
		var top := c - Vector2(0, out)
		var bump := 7.0 if knocks > 0 and not used and absf(clock - beat() * (knocks - 1)) < 0.12 else 0.0
		draw_colored_polygon(PackedVector2Array([top + Vector2(-26, 0), top + Vector2(26, 0), c + Vector2(26.0 - tall * 2.4, 8), c + Vector2(-26.0 + tall * 2.4, 8)]), Color("e8802a"))
		var y := top.y + 14.0
		while y < c.y:
			draw_line(Vector2(c.x - 18, y), Vector2(c.x - 2, y + 2), Color("c0641c"), 2)
			draw_line(Vector2(c.x + 4, y + 9), Vector2(c.x + 17, y + 8), Color("c0641c"), 2)
			y += 19.0
		for i in 5: draw_line(top, top + Vector2((i - 2) * 15.0, -44.0 + absf(i - 2) * 8.0), Color("4e8a3a"), 7)
		if done: # it was somebody's
			draw_set_transform(c + Vector2(0, -4), 0.1)
			draw_rect(Rect2(-60, -9, 120, 16), Color("8a6a42"))
			draw_string(Kit.bold, Vector2(-44, 5), "WELCOME", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("2a2018"))
			draw_set_transform(Vector2.ZERO)
		draw_colored_polygon(PackedVector2Array([c + Vector2(-52, 4), c + Vector2(-30, -10 - bump), c + Vector2(30, -10 - bump), c + Vector2(52, 4)]), Color("4a382a"))
		_him(Vector2(c.x - 118 - shake * 14.0, g), top + Vector2(-20, 8), shake)
		for i in 3: # one knock, two, three
			var q := Vector2(c.x + 120 + i * 62, g + 48)
			var on := i < knocks and clock >= 0.0
			draw_circle(q, 23 if on else 18, UI.GREEN if on and i == 2 else (UI.AMBER if on else Color("5a4636")))
			draw_string(Kit.bold, q + Vector2(-6, 9), str(i + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, INK if on else Color("a08c74"))
		speaks(436)

	func _him(p: Vector2, grip: Vector2, back: float) -> void:
		for x: float in [-13.0, 13.0]: draw_line(p + Vector2(x, -34), p + Vector2(x * 1.5, 0), Color("4a4440"), 10)
		draw_set_transform(p + Vector2(0, -74), -0.14 - back * 0.2, Vector2(0.9, 1.15))
		draw_circle(Vector2.ZERO, 44, Color("8a7a5a"))
		draw_set_transform(Vector2.ZERO)
		draw_line(p + Vector2(18, -88), grip, Color("7a6a4c"), 14)
		draw_circle(grip, 9, Color("e8c4a0"))
		var h := p + Vector2(-6 - back * 10.0, -138)
		draw_circle(h, 25, Color("e8c4a0"))
		draw_circle(h + Vector2(4, 13), 19, Color("6a4a30"))
		draw_circle(h + Vector2(11, -2), 4, Color.WHITE)
		draw_circle(h + Vector2(12, -1), 2, INK)
		draw_rect(Rect2(h + Vector2(-31, -20), Vector2(62, 5)), Color("3a3430"))
		draw_rect(Rect2(h + Vector2(-20, -38), Vector2(40, 19)), Color("3a3430"))
		draw_rect(Rect2(h + Vector2(-20, -25), Vector2(40, 4)), Color("8a3a30"))

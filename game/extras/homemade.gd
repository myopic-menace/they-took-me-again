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
		frame(o.title, "" if done else "Whatever you like     %s: pick     %s: write it" % [Controls.key("move"), Controls.key("use")])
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

	var room: Scenery

	func _draw() -> void:
		frame(o.title, "%s or %s: turn it around     %d of 4" % [Controls.key("move"), Controls.key("use"), read_.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if room == null: # on the counter, in the kitchen
			room = Scenery.new(self, Vector2(848, 376), 262, {"tilt": 24.0, "per": 150.0})
			room.wall(Color("7a9aa0"), 14).ground(Color("a89878"), 1)
			room.put(Kit.show(Kit.Mesher.new().soft(Vector3(0, 0.22, 0), Vector3(0.62, 0.38, 0.32), 0.07, Color("c4ccd0")).box(Vector3(0, 0.42, 0.06), Vector3(0.46, 0.02, 0.04), Color("22262a")).box(Vector3(0, 0.42, -0.06), Vector3(0.46, 0.02, 0.04), Color("22262a")).box(Vector3(0.32, 0.26, 0), Vector3(0.04, 0.05, 0.1), Color("22262a")).done()), room.floor_at(130, 292), 18)
			room.put(Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 0.17, 0.2, 0.42, Color("c8503a"), 0, 0, 14).cyl(Vector3(0, 0.42, 0), 0.21, 0.2, 0.05, Color("8a3424"), 0, 0, 14).ball(Vector3(0, 0.49, 0), Vector3(0.05, 0.04, 0.05), Color("f0e4c8")).done()), room.floor_at(700, 290))
			room.put(Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 0.12, 0.14, 0.3, Color("e8d8b0"), 0, 0, 14).cyl(Vector3(0, 0.3, 0), 0.15, 0.14, 0.04, Color("a88a5a"), 0, 0, 14).done()), room.floor_at(768, 296))
		room.show(self, r.position)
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

	var bed: Scenery
	var carrot: Node3D
	var mound: Node3D
	var lit: Node3D

	func _bed() -> void: # from the side, so that there's some underneath
		bed = Scenery.new(self, Vector2(848, 376), 286, {"tilt": 0.0, "sky": Color("1c2844"), "night": true, "dim": 0.85}).open()
		bed.m.box(bed.wall_at(424, 336, 0.0), Vector3(11.8, 1.3, 0.2), Color("7a5a40"), 12).box(bed.wall_at(424, 290, 0.02), Vector3(11.8, 0.16, 0.3), Color("5a8a48"), 6)
		for i in 9: bed.m.ball(bed.wall_at(40 + i * 98, 326 + (i * 5 % 4) * 11, 0.1), Vector3(0.09, 0.06, 0.05), Color("a08c74"))
		for i in 30: bed.m.box(bed.wall_at(8 + Looker.speck(i).x * 824, 6 + Looker.speck(i).y * 200, -9.0), Vector3.ONE * 0.04, Color("fffce0"), 0, 0.9)
		var h := bed.wall_at(690, 286, -1.5) # her house, and the one light in it
		bed.m.box(h + Vector3(0, 1.0, 0), Vector3(2.66, 2.0, 1.2), Color("9aa0c0"), 9).gable(h + Vector3(0, 2.0, 0), Vector3(3.1, 0.9, 1.6), Color("6a5a78"), 3, Color("9aa0c0"), 9)
		bed.m.box(h + Vector3(0, 1.15, 0.61), Vector3(0.78, 0.84, 0.04), Color("d8dcec")).box(h + Vector3(0, 1.15, 0.63), Vector3(0.64, 0.7, 0.04), Color("4a5272"))
		lit = bed.put(Kit.show(Kit.Mesher.new().box(Vector3(0, 1.15, 0.65), Vector3(0.64, 0.7, 0.04), Color("ffe08a"), 0, 0.8).box(Vector3(0, 1.15, 0.68), Vector3(0.03, 0.7, 0.02), Color("d8dcec")).done()), h)
		for i in 3: bed.prop("bush", 0, 286, {}, i * 50.0, 0.8).position = bed.wall_at(480 + i * 170, 286, -1.0) + Vector3(0, Scenery.HIGH, 0)
		var b := Kit.Mesher.new().cyl(Vector3(0, -3.6, 0), 0.03, 0.36, 3.5, Color("f08a30"), 0, 0, 12).ball(Vector3(0, -0.1, 0), Vector3(0.36, 0.12, 0.36), Color("f08a30"))
		for i in 13: b.box(Vector3(-0.1 if i % 2 else 0.1, -0.24 - i * 0.24, 0.36 - i * 0.022), Vector3(0.2 - i * 0.008, 0.025, 0.03), Color("c0641c"))
		for i in 7: b.bar(Vector3(0, -0.05, 0), Vector3((i - 3) * 0.15, 0.62 - absf(i - 3) * 0.09, 0.05 * (i % 2)), 0.05, Color("5aa044").darkened((i % 2) * 0.12), 0, 0, 5, 0.03)
		carrot = bed.put(Kit.show(b.done()), Vector3.ZERO)
		mound = bed.put(Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.72, 0.2, 0.3), Color("7a5a40"), 12).done()), bed.wall_at(330, 286, 0.12))

	func _draw() -> void:
		frame(o.title, "%s: pull, on the third knock     %d of %d" % [Controls.key("use"), up, o.ups.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		var g := r.position.y + 286.0
		var c := Vector2(r.position.x + 330, g)
		var out := 14.0 + tall * 38.0 + shake * 8.0
		var top := c - Vector2(0, out)
		var bump := 7.0 if knocks > 0 and not used and absf(clock - beat() * (knocks - 1)) < 0.12 else 0.0
		if bed == null: _bed()
		carrot.position = bed.wall_at(330, 286 - out, -0.3) + Vector3(0, Scenery.HIGH, 0)
		mound.scale.y = 1.0 + bump / 10.0
		lit.visible = fmod(t, 7.0) > 1.6
		bed.again()
		bed.show(self, r.position)
		if done: # it was somebody's
			draw_set_transform(c + Vector2(0, -4), 0.1)
			draw_rect(Rect2(-60, -9, 120, 16), Color("8a6a42"))
			draw_string(Kit.bold, Vector2(-44, 5), "WELCOME", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("2a2018"))
			draw_set_transform(Vector2.ZERO)
		_him(Vector2(c.x - 118 - shake * 14.0, g), top + Vector2(-20, 8), shake)
		for i in 3: # one knock, two, three
			var q := Vector2(c.x + 120 + i * 62, g + 48)
			var on := i < knocks and clock >= 0.0
			draw_circle(q, 23 if on else 18, UI.GREEN if on and i == 2 else (UI.AMBER if on else Color("5a4636")))
			draw_string(Kit.bold, q + Vector2(-6, 9), str(i + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, INK if on else Color("a08c74"))
		speaks(436)

	func _him(p: Vector2, grip: Vector2, back: float) -> void:
		Dolls.draw(self, "Norb", p, 1.2, {"face": 1.0, "turn": 45.0, "right": grip, "bend": Vector3(-0.1 - back * 0.25, 0, 0), "walk": 0.0})

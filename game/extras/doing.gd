class_name Doing
extends RefCounted
## SPOILERS. Something to do in three cases that used to have a timing bar: being himself on a stage, hole nine, and saying good night to the pipes.
## The words are in turns.gd: tillery, putt, growl.


# ================================================================ being him, to order
class Pose extends Turns.Desk:
	## There's a drawing of him, and it isn't by him. rounds: [[title, [how he's leaning, his arm, his hat, his shoulders] (-1 to 1), what he says when it's right], ...]
	const PARTS := ["LEANING", "THE ARM", "THE HAT", "THE SHOULDERS"]
	const EACH := 24.0
	var on := 0
	var part := 0
	var me := [0, 0, 0, 0]
	var show_ := [0.0, 0.0, 0.0, 0.0]
	var left := EACH
	var cards := 0.0 # the judges have got them up
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void:
		for i in 4: if me[i] != o.rounds[on][1][i]:
			me[i] = o.rounds[on][1][i]
			return check()

	func _input(e: InputEvent) -> void:
		if ended or done or cards > 0.0: return
		var w := way(e)
		if w.y != 0: part = posmod(part + w.y, 4)
		elif w.x != 0: set_(part, me[part] + w.x)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 4: if row(i).has_point(mouse_at(e)):
				part = i
				set_(i, 1 if me[i] < 0 else (-1 if me[i] > 0 and mouse_at(e).x < row(i).get_center().x else (0 if me[i] > 0 else (1 if mouse_at(e).x > row(i).get_center().x else -1))))

	func set_(i: int, v: int) -> void:
		var was: int = me[i]
		me[i] = clampi(v, -1, 1)
		if me[i] == was: return
		Sound.play("tick", -10.0)
		check()

	func check() -> void: if me == o.rounds[on][1]: judged(true)

	func judged(right: bool) -> void:
		say(o.rounds[on][2] if right else o.slow[on], right)
		cards = 3.4

	func row(i: int) -> Rect2: return Rect2(area.position + Vector2(640, 96 + i * 56), Vector2(208, 48))

	func step(dt: float) -> void:
		super(dt)
		for i in 4: show_[i] = move_toward(show_[i], me[i], dt * 6.0)
		if done: return
		if cards > 0.0:
			cards -= dt
			if cards > 0.0: return
			on += 1
			left = EACH
			if on < o.rounds.size(): return
			on -= 1
			done = true
			said = o.won
			good = true
			end(marks(), 4.5)
			return
		left -= dt
		if left <= 0.0: judged(false)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: up and down to pick, left and right to move it     %d of %d" % [Controls.key("move"), on + 1, o.rounds.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("5a2430"))
		for i in 14: draw_rect(Rect2(r.position + Vector2(i * 62, 0), Vector2(26, 300)), Color("6c2c3a")) # a curtain
		draw_rect(Rect2(r.position + Vector2(0, 300), Vector2(848, 76)), Color("8a6440"))
		for i in 5: draw_line(r.position + Vector2(0, 314 + i * 15), r.position + Vector2(848, 314 + i * 15), Color("7a5636"), 2)
		var pic := Rect2(area.position + Vector2(36, 72), Vector2(230, 340))
		paper(pic, Color("f4eed8"))
		block(Rect2(pic.position + Vector2(8, 8), Vector2(214, 26)), o.rounds[on][0], 22, Color("a82a24"), Kit.bold, true)
		block(Rect2(pic.position + Vector2(8, 310), Vector2(214, 24)), o.by, 16, Color("6a6256"), Kit.hand, true)
		_him(pic.position + Vector2(112, 296), o.rounds[on][1], 1.05, true)
		draw_set_transform(area.position + Vector2(440, 392), 0.0, Vector2(1.0, 0.25))
		draw_circle(Vector2.ZERO, 108, Color(1.0, 0.95, 0.75, 0.35))
		draw_set_transform(Vector2.ZERO)
		_him(area.position + Vector2(440, 388), show_, 1.3, false)
		if cards > 0.0 or done:
			for i in 3:
				var c := Rect2(area.position + Vector2(640 + i * 72, 130 + (i % 2) * 14), Vector2(62, 78))
				draw_line(c.get_center() + Vector2(0, 30), c.get_center() + Vector2(0, 150), Color("c8a060"), 6)
				paper(c, Color("fbf8f0"))
				block(c.grow(-4), str(o.marks[on][i]), 44, Color("2e6a4a") if i < 2 else Color("a82a24"), Kit.bold, true)
			block(Rect2(area.position + Vector2(620, 316), Vector2(236, 90)), o.third[on], 22, Color("fff0d0"), Kit.hand, true)
			return speaks(436)
		for i in 4:
			var b := row(i)
			paper(b, Color("efe8d2"), i == part)
			block(Rect2(b.position + Vector2(6, 2), Vector2(196, 22)), PARTS[i], 17, INK, Kit.bold, true)
			for k in 3: draw_circle(b.position + Vector2(54 + k * 50, 34), 8 if me[i] == k - 1 else 4, Color("2e7a4a") if me[i] == k - 1 else Color("a89c84"))
		draw_rect(Rect2(area.position + Vector2(640, 336), Vector2(208, 12)), Color("3a1a22"))
		draw_rect(Rect2(area.position + Vector2(640, 336), Vector2(208 * clampf(left / EACH, 0.0, 1.0), 12)), Color("f4d060"))
		speaks(436)

	## at: between his feet. A drawing is only lines.
	func _him(at: Vector2, q: Array, k: float, drawn: bool) -> void:
		var line := Color("4a4038")
		var coat := Color("f4eed8") if drawn else Color("8a7a5a")
		var skin := Color("f4eed8") if drawn else Color("e8bc9c")
		var hat := Color("d8d0b8") if drawn else Color("4a4038")
		var lean: float = q[0] * 0.24
		var hip := at + Vector2(0, -74) * k
		var up := Vector2(sin(lean), -cos(lean))
		var side := Vector2(-up.y, up.x)
		var neck := hip + up * 92.0 * k
		var drop: float = -q[3] * 15.0 * k # up around his ears, or down by his pockets
		for s: float in [-1.0, 1.0]:
			draw_line(hip + side * 11 * s * k, at + Vector2(17 * s, 0) * k, line, (11.0 if drawn else 12.0) * k)
			if drawn: draw_line(hip + side * 11 * s * k, at + Vector2(17 * s, 0) * k, Color("f4eed8"), 7.0 * k)
			draw_line(at + Vector2(17 * s, 0) * k, at + Vector2(27 * s, 0) * k, line, 6 * k)
		var sl := neck - side * 26 * k - up * 0.0 + up * -8.0 * k - up * drop
		var sr := neck + side * 26 * k + up * -8.0 * k - up * drop
		var body := PackedVector2Array([sl, neck + up * -2.0 * k, sr, hip + side * 34 * k - up * 14 * k, hip - side * 34 * k - up * 14 * k])
		var arm: float = [1.25, 0.0, -1.15][int(q[1]) + 1] if q[1] == roundf(q[1]) else lerpf(1.25, -1.15, (q[1] + 1.0) / 2.0)
		var hand := sr + Vector2(cos(arm), sin(arm)) * 58.0 * k
		var elbow := sl + (-side * 24 - up * 26) * k
		for w: float in [14.0, 10.0] if drawn else [13.0]:
			var c := line if w == 14.0 else coat.darkened(0.0 if drawn else 0.12)
			draw_line(sl, elbow, c, w * k)
			draw_line(elbow, hip - side * 24 * k + up * 6 * k, c, w * k)
		draw_colored_polygon(body, coat)
		if drawn:
			body.append(body[0])
			draw_polyline(body, line, 2.5)
		else: draw_line(neck, hip - up * 14 * k, coat.darkened(0.25), 2.5)
		for w: float in [14.0, 10.0] if drawn else [13.0]: draw_line(sr, hand, line if w == 14.0 else coat.lightened(0.08), w * k)
		draw_line(hand, hand + Vector2(cos(arm), sin(arm)) * 15 * k, line if drawn else skin, 5 * k)
		draw_circle(hand, 7 * k, line if drawn else skin)
		var head := neck + up * 17 * k
		draw_circle(head, 23 * k, line if drawn else skin)
		if drawn: draw_circle(head, 20.5 * k, skin)
		draw_colored_polygon(PackedVector2Array([head + (side * 20 - up * 6) * k, head + (-side * 20 - up * 6) * k, head + (-side * 12 - up * 27) * k, head + (side * 12 - up * 27) * k]), Color("b8ae98") if drawn else Color("5a4030"))
		for s: float in [-1.0, 1.0]: draw_arc(head + (side * 8.5 * s + up * 3) * k, 7 * k, 0, TAU, 16, line, 2.5)
		var tilt: float = lean + q[2] * 0.42
		var hu := Vector2(sin(tilt), -cos(tilt))
		var hs := Vector2(-hu.y, hu.x)
		var brim := head + up * 14 * k
		draw_line(brim - hs * 33 * k, brim + hs * 33 * k, line if drawn else hat.darkened(0.25), 7 * k)
		draw_colored_polygon(PackedVector2Array([brim - hs * 21 * k, brim + hs * 21 * k, brim + (hs * 17 + hu * 25) * k, brim + (-hs * 17 + hu * 25) * k]), hat)
		if drawn: draw_polyline(PackedVector2Array([brim - hs * 21 * k, brim + (-hs * 17 + hu * 25) * k, brim + (hs * 17 + hu * 25) * k, brim + hs * 21 * k]), line, 2.5)


# ================================================================ hole nine
class Putt extends Turns.Desk:
	const TEE := Vector2(74, 190)
	const FACE := 716.0 # where his teeth are
	const ROCKS := [Vector2(330, 118), Vector2(452, 262)]
	const TURNS := 6
	var ball := TEE
	var v := Vector2.ZERO
	var aim := 0.0
	var power := 0.0
	var pull := false
	var rolls_ := false
	var stroke := 0
	var hit_ := 0.0
	var gone := false
	var bot := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func gap() -> float: return 26.0 + 22.0 * (0.5 + 0.5 * sin(t * 2.1)) # he blinks

	func auto() -> void:
		if rolls_ or done: return
		aim = clampf((Vector2(FACE + 20, 190) - ball).angle() + (0.12 if absf(ball.y - 190) < 20 and ball.x < 300 else 0.0), -1.2, 1.2)
		power = 0.62
		swing()

	func _input(e: InputEvent) -> void:
		if ended or done or rolls_: return
		if e is InputEventMouseMotion:
			var to := mouse_at(e) - area.position - Vector2(16, 54) - ball
			if to.length() > 20.0: aim = clampf(to.angle(), -1.3, 1.3)
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			pull = true
			power = 0.0
			bot = 0.0
		elif pull and (e.is_action_released("g_use") or e is InputEventMouseButton and not e.pressed and e.button_index == MOUSE_BUTTON_LEFT): swing()

	func swing() -> void:
		pull = false
		if power < 0.06: return
		v = Vector2.from_angle(aim) * lerpf(140.0, 900.0, power)
		rolls_ = true
		stroke += 1
		Sound.play("bonk", -10.0, 1.6)

	func step(dt: float) -> void:
		super(dt)
		if done: return
		hit_ = maxf(0.0, hit_ - dt)
		if not rolls_:
			aim = clampf(aim + Input.get_axis("g_up", "g_down") * dt * 0.9, -1.3, 1.3)
			if pull:
				bot += dt
				power = 0.5 - 0.5 * cos(bot * 2.4) # up, and down again
			return
		for i in 4: if rolls_: roll_(dt / 4.0)

	func roll_(dt: float) -> void:
		v = v.move_toward(Vector2.ZERO, 210.0 * dt)
		if v.length() > 60.0: v.y += sin(ball.x * 0.012) * 70.0 * dt # it isn't level. Nothing here is
		ball += v * dt
		if ball.y < 26.0 or ball.y > 350.0:
			ball.y = clampf(ball.y, 26.0, 350.0)
			v.y = -v.y * 0.8
			Sound.play("tick", -12.0)
		if ball.x < 20.0:
			ball.x = 20.0
			v.x = -v.x * 0.7
		for q: Vector2 in ROCKS: if ball.distance_to(q) < 38.0:
			var n := (ball - q).normalized()
			ball = q + n * 38.0
			if v.dot(n) < 0.0: v = v.bounce(n) * 0.85
			Sound.play("bonk", -12.0, 1.8)
		if ball.x > FACE - 10.0:
			if absf(ball.y - 190.0) < gap() - 4.0: return sunk(o.won if stroke > 1 else o.one)
			ball.x = FACE - 10.0
			v.x = -absf(v.x) * 0.6
			hit_ = 0.5
			Sound.play("clunk", -8.0, 1.5)
			say(o.tooth[mini(stroke, o.tooth.size()) - 1], false)
		if v.length() > 5.0: return
		rolls_ = false
		if stroke >= TURNS: sunk(o.lost)
		elif hit_ <= 0.0 and ball.x < FACE - 60.0: said = o.rest[(stroke - 1) % o.rest.size()]
		if ball.x > FACE - 40.0: ball.x = FACE - 40.0

	func sunk(s: String) -> void:
		rolls_ = false
		gone = true
		done = true
		said = s
		good = true
		Sound.play("ding")
		end(clampf(1.1 - stroke * 0.1, 0.5, 1.0), 4.5)

	func _draw() -> void:
		frame(o.title, "" if done else ("%s: aim     Hold %s, and let go     Stroke %d" % [Controls.key("move"), Controls.key("use"), stroke + 1] if not rolls_ else "Stroke %d" % stroke))
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		var z := r.position
		draw_rect(r, Color("7a4a2c"))
		draw_rect(r.grow(-14), Color("3f8a4a"))
		for i in 6: draw_rect(Rect2(z + Vector2(14 + i * 116, 14), Vector2(58, 348)), Color("469450"))
		for q: Vector2 in ROCKS:
			draw_circle(z + q + Vector2(3, 4), 27, Color(0, 0, 0, 0.25))
			draw_circle(z + q, 27, Color("8a8a90"))
			draw_circle(z + q - Vector2(7, 8), 9, Color("a4a4aa"))
		var f := z + Vector2(790, 190) # him
		draw_circle(f + Vector2(0, -120), 36, Color("e8602a"))
		draw_circle(f + Vector2(0, 120), 36, Color("e8602a"))
		draw_circle(f, 112, Color("f8f0e4"))
		draw_rect(Rect2(Vector2(r.end.x, z.y), Vector2(60, 376)), Color("121416"))
		for s: float in [-1.0, 1.0]:
			draw_circle(f + Vector2(18, 58 * s), 17, Color("4a8ac8"))
			draw_circle(f + Vector2(12, 58 * s), 7, INK)
		draw_circle(f + Vector2(-6, 0), 5, INK)
		var g := gap() if not gone else 14.0
		draw_rect(Rect2(z + Vector2(FACE - 8, 190 - 66), Vector2(56, 132)), Color("c8303a"))
		draw_rect(Rect2(z + Vector2(FACE + 2, 190 - g), Vector2(38, g * 2)), Color("2a0a10"))
		for s: float in [-1.0, 1.0]: # and his teeth
			var y := 190.0 + s * g
			draw_rect(Rect2(z + Vector2(FACE - 4, minf(y, y + s * 24)), Vector2(20, 24)), Color("fffbe8") if hit_ <= 0.0 else Color("f4d060"))
		if gone: return speaks(436)
		if not rolls_:
			var d := Vector2.from_angle(aim)
			for i in 7: draw_circle(z + ball + d * (26 + i * 17), 3.0, Color(1, 1, 1, 0.75 - i * 0.09))
			var back := ball - d * (18 + power * 34)
			draw_line(z + back, z + back - d * 62, Color("b8b8c0"), 4)
			draw_line(z + back - d.orthogonal() * 13, z + back + d.orthogonal() * 13, Color("d8d8e0"), 8)
			var b := Rect2(z + Vector2(28, 28), Vector2(150, 16))
			draw_rect(b, Color(0, 0, 0, 0.4))
			draw_rect(Rect2(b.position, Vector2(150 * power, 16)), Color("f4d060").lerp(Color("e84a3a"), power))
		draw_circle(z + ball + Vector2(2, 3), 9, Color(0, 0, 0, 0.3))
		draw_circle(z + ball, 9, Color("fffef8"))
		speaks(436)


# ================================================================ good night, whoever you are
class Growl extends Turns.Desk:
	## It growls, and he growls back, for as long. says: [[how long each of them is], what he makes of it, what he says when he's done it], ...]
	const PER := 118.0 # how wide a second is
	const GAP := 0.45
	var on := 0
	var clock := 0.0
	var part := 0
	var mine: Array = []
	var hold := false
	var held := 0.0
	var turn_ := 0 # 0 it's hers, 1 it's his, 2 nobody's
	var rest := 0.0
	var tries := 0
	var bot := false
	var done := false
	var sang := -1

	func begin() -> void:
		said = o.get("ask", "")
		clock = -1.2

	func auto() -> void: bot = true

	func hers() -> Array: return o.says[on][0]

	func _input(e: InputEvent) -> void:
		if ended or done or turn_ != 1: return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if not hold and mine.size() < hers().size(): down()
		elif hold and (e.is_action_released("g_use") or e is InputEventMouseButton and not e.pressed and e.button_index == MOUSE_BUTTON_LEFT): up_()

	func down() -> void:
		hold = true
		held = 0.0
		Sound.play("groan", -6.0, 0.9)

	func up_() -> void:
		hold = false
		mine.append(held)
		rest = 0.5
		if mine.size() < hers().size(): return
		var off := 0.0
		for i in mine.size(): off = maxf(off, absf(mine[i] - hers()[i]) - hers()[i] * 0.22)
		turn_ = 2
		rest = 2.6
		if off < 0.34:
			tries = 0
			say(o.says[on][2])
		else:
			tries += 1
			say(o.no[(on + tries) % o.no.size()], false)

	func step(dt: float) -> void:
		super(dt)
		if done: return
		if turn_ == 0:
			clock += dt
			var at := 0.0
			for i in hers().size():
				if clock >= at and sang < i:
					sang = i
					Sound.play("groan", -3.0, 0.5)
				at += hers()[i] + GAP
			if clock > at:
				turn_ = 1
				mine = []
				rest = 0.35
				said = o.says[on][1]
				good = true
		elif turn_ == 1:
			if hold:
				held += dt
				if held > 4.0 or bot and held >= hers()[mini(mine.size(), hers().size() - 1)]: up_()
			else:
				rest -= dt
				if bot and rest <= 0.0: down()
		else:
			rest -= dt
			if rest > 0.0: return
			if tries == 0 or tries >= 3: # she's not going to hold it against him
				tries = 0
				on += 1
			if on >= o.says.size():
				on -= 1
				done = true
				said = o.won
				good = true
				end(marks(), 4.0)
				return
			turn_ = 0
			clock = -0.7
			sang = -1
			mine = []

	func _draw() -> void:
		frame(o.title, "" if done else ("Hold %s, for as long as IT did     %d of %d" % [Controls.key("use"), on + 1, o.says.size()] if turn_ == 1 else "Listen     %d of %d" % [on + 1, o.says.size()]))
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("8ab0a8"))
		for y in 7: for x in 15: draw_rect(Rect2(r.position + Vector2(x * 57 + 2, y * 42 + 2), Vector2(53, 38)).intersection(r), Color("96bcb4") if (x + y) % 2 else Color("9cc2ba"))
		draw_rect(Rect2(r.position + Vector2(0, 294), Vector2(848, 82)), Color("c8c0b0"))
		var deep := turn_ == 0 and clock > 0.0 and _loud(clock)
		var sh := Vector2(sin(t * 50.0) * 2.5, 0) if deep else Vector2.ZERO
		var p := r.position + Vector2(130, 316) + sh # it
		draw_rect(Rect2(p + Vector2(-20, -118), Vector2(40, 60)), Color("dcdfda"))
		draw_rect(Rect2(p + Vector2(-46, -190), Vector2(92, 82)), Color("f8f8f4"))
		draw_rect(Rect2(p + Vector2(-52, -198), Vector2(104, 14)), Color("e4e6e2"))
		draw_rect(Rect2(p + Vector2(-32, -174), Vector2(16, 6)), Color("b8c0c4"))
		draw_colored_polygon(PackedVector2Array([p + Vector2(-34, 34), p + Vector2(34, 34), p + Vector2(24, -40), p + Vector2(-24, -40)]), Color("e8eae6"))
		draw_set_transform(p + Vector2(0, -56), 0.0, Vector2(1.0, 0.42))
		draw_circle(Vector2.ZERO, 60, Color("f8f8f4"))
		draw_circle(Vector2.ZERO, 44, Color("4a8a9a") if not deep else Color("2a5a6a"))
		draw_set_transform(Vector2.ZERO)
		if deep: for k in 3: draw_arc(p + Vector2(0, -70), 40 + fmod(t * 60.0 + k * 26, 78.0), -2.4, -0.7, 14, Color(0.15, 0.35, 0.3, 0.7), 4)
		var h := r.position + Vector2(746, 214) + (Vector2(0, sin(t * 44.0) * 2.0) if hold else Vector2.ZERO) # and him, with a plunger
		draw_colored_polygon(PackedVector2Array([h + Vector2(-46, 162), h + Vector2(-34, 28), h + Vector2(34, 28), h + Vector2(50, 162)]), Color("8a7a5a"))
		draw_circle(h, 34, Color("e8bc9c"))
		draw_colored_polygon(PackedVector2Array([h + Vector2(-30, 8), h + Vector2(30, 8), h + Vector2(16, 42), h + Vector2(-16, 42)]), Color("5a4030"))
		draw_set_transform(h + Vector2(-6, 18), 0.0, Vector2(1.0, 1.1 if hold else 0.3))
		draw_circle(Vector2.ZERO, 10, Color("4a1a20"))
		draw_set_transform(Vector2.ZERO)
		for s: float in [-1.0, 1.0]: draw_arc(h + Vector2(12 * s - 3, -4), 9, 0, TAU, 18, INK, 3)
		draw_rect(Rect2(h + Vector2(-50, -27), Vector2(100, 8)), Color("3a322c"))
		draw_rect(Rect2(h + Vector2(-32, -62), Vector2(64, 36)), Color("4a4038"))
		draw_line(h + Vector2(-44, 120), h + Vector2(-84, 40), Color("c8a060"), 8)
		draw_circle(h + Vector2(-88, 34), 17, Color("b04030"))
		var x0 := r.position.x + 226.0
		_bars(Vector2(x0, r.position.y + 96), hers(), INF if turn_ > 0 or done else clock, Color("2e6a5a"), "IT")
		var m := mine.duplicate()
		if hold: m.append(held)
		_bars(Vector2(x0, r.position.y + 186), m, INF, Color("8a5a2a"), "ME")
		speaks(436)

	func _loud(c: float) -> bool:
		var at := 0.0
		for d: float in hers():
			if c >= at and c < at + d: return true
			at += d + GAP
		return false

	func _bars(at: Vector2, l: Array, till: float, c: Color, who: String) -> void:
		draw_rect(Rect2(at + Vector2(-6, -30), Vector2(436, 62)), Color(1, 1, 1, 0.55))
		block(Rect2(at + Vector2(0, -28), Vector2(60, 20)), who, 17, c.darkened(0.3), Kit.bold)
		var x := 0.0
		for d: float in l:
			var w := clampf(till - x, 0.0, d)
			if w > 0.02: # a growl, drawn
				var pts := PackedVector2Array()
				var n := int(w * PER / 4.0) + 2
				for i in n: pts.append(at + Vector2(4 + minf(x * PER + i * 4.0, (x + w) * PER), 10 + sin(i * 1.7 + (t * 18.0)) * 11.0 * sin(PI * clampf(float(i) / n + 0.12, 0.0, 1.0))))
				draw_polyline(pts, c, 5.0)
			x += d + (0.25 if who == "ME" else GAP) * (1.0 if who == "IT" else GAP / 0.25)


# ================================================================ Saturday, at noon
class Duck extends Turns.Desk:
	## She throws, and he isn't there. High ones he ducks, low ones he hops. yells: what she says with each of them.
	const MANY := 12
	const HIM := 208.0
	var pose := 0 # -1 he's down, 1 he's up
	var held := 0.0 # for how much longer
	var tray := {} # {low, x, spin, what}
	var n := 0
	var wait := 1.4
	var hat := 1.0 # where it is: 1 is on
	var hits := 0
	var bot := false
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: bot = true

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w.y != 0: go(-w.y)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: go(1 if mouse_at(e).y < area.position.y + 250.0 else -1)

	func go(p: int) -> void:
		if held > 0.12: return
		pose = p
		held = 0.62
		Sound.play("whoosh", -16.0, 1.3 if p > 0 else 0.8)

	func step(dt: float) -> void:
		super(dt)
		if done: return
		hat = move_toward(hat, 1.0, dt * 0.9)
		held -= dt
		if held <= 0.0: pose = 0
		if tray.is_empty():
			wait -= dt
			if wait > 0.0: return
			if n >= MANY:
				done = true
				said = o.won if hits < 4 else o.lost
				good = true
				Sound.play("cheer", -6.0)
				end(clampf(1.0 - hits * 0.1, 0.4, 1.0), 4.0)
				return
			tray = {"low": randf() < 0.5, "x": 690.0, "spin": 0.0, "met": false, "what": o.what[n % o.what.size()]}
			said = o.yells[n % o.yells.size()]
			good = true
			n += 1
			Sound.play("whoosh", -8.0)
			return
		tray.x -= (330.0 + n * 26.0) * dt
		tray.spin += dt * 9.0
		if bot and tray.x < HIM + 130.0 and pose == 0 and not tray.met: go(1 if tray.low else -1)
		if not tray.met and tray.x < HIM + 22.0:
			tray.met = true
			if pose != (1 if tray.low else -1):
				hits += 1
				hat = 0.0
				Sound.play("clunk", -3.0)
				say(o.hit[(hits - 1) % o.hit.size()], false)
		if tray.x < -40.0:
			tray = {}
			wait = maxf(0.22, 0.75 - n * 0.045)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: DOWN for a high one, UP for a low one     %d of %d" % [Controls.key("move"), n, MANY])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		var z := r.position
		draw_rect(r, Color("d8c8a8"))
		for i in 21: draw_circle(z + Vector2(22 + i * 40, 128 + sin(i * 2.3) * 8.0 + (absf(sin(t * 5.0 + i)) * -5.0 if n > 0 else 0.0)), 17, [Color("8a6a5a"), Color("5a6a8a"), Color("a8886a"), Color("6a8a6a")][i % 4]) # they've driven a long way for this
		draw_rect(Rect2(z + Vector2(0, 134), Vector2(848, 22)), Color("8a4a3a"))
		draw_rect(Rect2(z + Vector2(0, 300), Vector2(848, 76)), Color("b8a488"))
		for q: Array in [[0.0, Color("e8b040"), o.signs[0]], [640.0, Color("d8503a"), o.signs[1]]]:
			draw_rect(Rect2(z + Vector2(q[0], 14), Vector2(208, 62)), q[1])
			block(Rect2(z + Vector2(q[0] + 6, 18), Vector2(196, 54)), q[2], 24, Color("fff8e8"), Kit.bold, true)
		var her := z + Vector2(742, 214)
		var back := 0.0 if tray.is_empty() or tray.x < 600.0 else -0.9
		draw_colored_polygon(PackedVector2Array([her + Vector2(-32, 130), her + Vector2(-24, 26), her + Vector2(24, 26), her + Vector2(32, 130)]), Color("d8503a"))
		draw_line(her + Vector2(-20, 40), her + Vector2(-20, 40) + Vector2.from_angle(PI + 0.5 + back) * 52, Color("e8b898"), 11)
		draw_circle(her, 25, Color("e8b898"))
		draw_circle(her + Vector2(0, -20), 23, Color("f0d070"))
		draw_circle(her + Vector2(-10, -1), 3, INK)
		draw_line(her + Vector2(-15, 11), her + Vector2(-4, 9), Color("a83a3a"), 4)
		var up := 0.0
		if pose > 0: up = sin(PI * clampf(1.0 - held / 0.62, 0.0, 1.0)) * 74.0
		var low := 46.0 if pose < 0 else 0.0
		var f := z + Vector2(HIM, 346 - up) # him, from his feet up
		var kn := low * 0.55
		for s: float in [-1.0, 1.0]: draw_polyline(PackedVector2Array([f + Vector2(9 * s, -52 + low * 0.9), f + Vector2(9 * s + 14 + kn * 0.5, -28 + kn * 0.4), f + Vector2(10 * s, 0)]), Color("4a4a58"), 12)
		var b := f + Vector2(0, -52 + low)
		draw_colored_polygon(PackedVector2Array([b + Vector2(-28, 8), b + Vector2(-20, -62), b + Vector2(20, -62), b + Vector2(28, 8)]), Color("8a7a5a"))
		draw_line(b + Vector2(-14, -54), b + Vector2(-36, -30 - up * 0.5), Color("7a6a4a"), 10)
		draw_line(b + Vector2(14, -54), b + Vector2(38, -34 - up * 0.5), Color("9a8a6a"), 10)
		var h := b + Vector2(3, -82)
		draw_circle(h, 21, Color("e8bc9c"))
		draw_colored_polygon(PackedVector2Array([h + Vector2(20, 4), h + Vector2(-16, 4), h + Vector2(-4, 27), h + Vector2(13, 29)]), Color("5a4030"))
		draw_arc(h + Vector2(10, -3), 7, 0, TAU, 16, INK, 2.5)
		var hp := h + Vector2(0, -14) + Vector2(-90, -70) * sin(PI * (1.0 - hat)) # it comes back. It's on elastic
		draw_line(hp + Vector2(-31, 0), hp + Vector2(31, 0), Color("3a322c"), 6)
		draw_rect(Rect2(hp + Vector2(-19, -24), Vector2(38, 23)), Color("4a4038"))
		if not tray.is_empty() and tray.x > 10.0 and tray.x < 830.0:
			var p := z + Vector2(tray.x, 322.0 if tray.low else 196.0)
			draw_set_transform(p, sin(tray.spin) * 0.35, Vector2.ONE)
			draw_rect(Rect2(-36, -5, 72, 10), Color("b04a3a") if tray.low else Color("4a7ab0"))
			draw_rect(Rect2(-36, -8, 72, 4), Color("e8d8c0"))
			for i in 3: draw_circle(Vector2(-18 + i * 18, -13 - absf(sin(tray.spin + i)) * 7.0), 7, Color("d8963a"))
			draw_set_transform(Vector2.ZERO)
		speaks(436)

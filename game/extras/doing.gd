class_name Doing
extends RefCounted
## SPOILERS. Something to do in three cases that used to have a timing bar: being himself on a stage, hole nine, and saying good night to the pipes.
## The words are in turns.gd: tillery, putt, growl.


# ================================================================ being him, to order
class Pose extends Turns.Desk:
	## There's a drawing of him, and it isn't by him. rounds: [[title, [how he's leaning, his arm, his hat, his shoulders] (-1 to 1), what he says when it's right], ...]
	const PARTS := ["LEANING", "THE ARM", "THE HAT", "THE SHOULDERS"]
	const EACH := 24.0
	var stage: Scenery
	var man: Scenery
	var parts := {}
	var was := ""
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
		frame(o.title, "" if done else "Match the drawing     %s: up and down to pick, left and right to move it     %d of %d" % [Controls.key("move"), on + 1, o.rounds.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if stage == null:
			stage = Scenery.new(self, r.size, 292, {"tilt": 16.0, "dim": 0.85})
			stage.wall(Color("5a2430"), 15).ground(Color("9a7048"), 1)
			for i in 29: stage.m.cyl(stage.wall_at(10 + i * 30, 298, 0.14), 0.21, 0.21, 4.4, Color("8a3446") if i % 2 else Color("782c3c"), 15)
			stage.m.box(stage.wall_at(424, 14, 0.4), Vector3(12, 0.6, 0.1), Color("6c2836"), 15)
			for i in 15: stage.m.cyl(stage.wall_at(i * 61, 40, 0.42), 0.4, 0.4, 0.12, Color("8a3446"), 15)
		stage.show(self, r.position)
		var pic := Rect2(area.position + Vector2(36, 72), Vector2(230, 340))
		paper(pic, Color("f4eed8"))
		block(Rect2(pic.position + Vector2(8, 8), Vector2(214, 26)), o.rounds[on][0], 22, Color("a82a24"), Kit.bold, true)
		block(Rect2(pic.position + Vector2(8, 310), Vector2(214, 24)), o.by, 16, Color("6a6256"), Kit.hand, true)
		_him(pic.position + Vector2(112, 296), o.rounds[on][1], 1.05, true)
		draw_set_transform(area.position + Vector2(440, 392), 0.0, Vector2(1.0, 0.25))
		draw_circle(Vector2.ZERO, 108, Color(1.0, 0.95, 0.75, 0.35))
		draw_set_transform(Vector2.ZERO)
		if man == null: _made()
		_move()
		man.stand(self, area.position + Vector2(440, 390), r)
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

	## And the real one: a stand of parts that go which way they're told.
	func _made() -> void:
		var z := 1.3 / 75.0
		var coat := Color("a08a62")
		var all := Node3D.new()
		var piece := func(on: Node3D, at: Vector2, build: Callable) -> Node3D:
			var m := Kit.Mesher.new()
			build.call(m)
			var n := Node3D.new()
			n.position = Vector3(at.x, at.y, 0) * z
			n.add_child(Kit.show(m.done()))
			on.add_child(n)
			return n
		piece.call(all, Vector2.ZERO, func(m: Kit.Mesher) -> void:
			for s: float in [-1.0, 1.0]: m.bar(Vector3(11 * s, 78, 0) * z, Vector3(17 * s, 8, 0) * z, 8.5 * z, Color("3a3640")).soft(Vector3(21 * s, 5, 5) * z, Vector3(24, 11, 22) * z, 3 * z, Color("2a2420")))
		parts.body = piece.call(all, Vector2(0, 74), func(m: Kit.Mesher) -> void:
			m.cyl(Vector3(0, -16, 0) * z, 33 * z, 25 * z, 52 * z, coat, 15, 0, 20).cyl(Vector3(0, 36, 0) * z, 25 * z, 27 * z, 42 * z, coat, 15, 0, 20).ball(Vector3(0, 78, 0) * z, Vector3(27, 13, 20) * z, coat, 15)
			m.bar(Vector3(0, 84, 21) * z, Vector3(0, -12, 33) * z, 1.6 * z, coat.darkened(0.35)).cyl(Vector3(0, 32, 0) * z, 28 * z, 28 * z, 7 * z, Color("4a3828"), 0, 0, 20)
			m.cyl(Vector3(0, 84, 0) * z, 9 * z, 9 * z, 14 * z, Color("e8bc9c")))
		parts.left = piece.call(parts.body, Vector2(-26, 84), func(m: Kit.Mesher) -> void:
			m.ball(Vector3.ZERO, Vector3.ONE * 11 * z, coat, 15).bar(Vector3.ZERO, Vector3(-24, -34, 4) * z, 9 * z, coat, 15).bar(Vector3(-24, -34, 4) * z, Vector3(-3, -62, 16) * z, 8 * z, coat, 15).ball(Vector3(-2, -64, 17) * z, Vector3.ONE * 8 * z, Color("e8bc9c")))
		parts.right = piece.call(parts.body, Vector2(26, 84), func(m: Kit.Mesher) -> void:
			m.ball(Vector3.ZERO, Vector3.ONE * 11 * z, coat, 15).bar(Vector3.ZERO, Vector3(56, 0, 6) * z, 9 * z, coat.lightened(0.06), 15).ball(Vector3(60, 0, 6) * z, Vector3.ONE * 8 * z, Color("e8bc9c")).bar(Vector3(60, 0, 6) * z, Vector3(78, 0, 6) * z, 3.4 * z, Color("e8bc9c")))
		parts.head = piece.call(parts.body, Vector2(0, 111), func(m: Kit.Mesher) -> void:
			m.ball(Vector3.ZERO, Vector3(21, 23, 21) * z, Color("e8bc9c")).ball(Vector3(0, -12, 5) * z, Vector3(18, 14, 18) * z, Color("5a4030")).ball(Vector3(0, -2, 21) * z, Vector3(5, 5, 6) * z, Color("dca888"))
			for s: float in [-1.0, 1.0]:
				m.ball(Vector3(8.5 * s, 4, 18) * z, Vector3(2.6, 3, 3) * z, Color("1c1a1e"))
				for q in 12: m.bar(Vector3(8.5 * s + cos(q * TAU / 12.0) * 7, 4 + sin(q * TAU / 12.0) * 7, 21) * z, Vector3(8.5 * s + cos((q + 1.1) * TAU / 12.0) * 7, 4 + sin((q + 1.1) * TAU / 12.0) * 7, 21) * z, 1.3 * z, Color("2a2622")))
		parts.hat = piece.call(parts.head, Vector2(0, 13), func(m: Kit.Mesher) -> void:
			m.cyl(Vector3.ZERO, 34 * z, 34 * z, 5 * z, Color("3a322c"), 15, 0, 26).cyl(Vector3(0, 4, 0) * z, 22 * z, 18 * z, 25 * z, Color("4a4038"), 15, 0, 22).cyl(Vector3(0, 5, 0) * z, 22.8 * z, 22.4 * z, 6 * z, Color("1e1a18"), 0, 0, 22))
		man = Scenery.alone(self, all, Vector2(320, 350), {"tilt": 6.0})

	func _move() -> void:
		var now := "%.2f %.2f %.2f %.2f" % show_
		if now == was: return
		was = now
		var lean: float = show_[0] * 0.24
		parts.body.rotation.z = -lean
		for s: String in ["left", "right"]: parts[s].position.y = (84.0 + show_[3] * 15.0) * 1.3 / 75.0
		parts.right.rotation.z = lean - lerpf(1.25, -1.15, (show_[1] + 1.0) / 2.0)
		parts.hat.rotation.z = -show_[2] * 0.42
		man.again()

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

	var hole: Scenery

	func _hole() -> void:
		hole = Scenery.new(self, Vector2(848, 376), 188, {"tilt": 74.0})
		hole.ground(Color("3f8a4a"), 15, 3.0)
		for i in 6: hole.m.box(hole.floor_at(43 + i * 116, 188), Vector3(0.77, 0.012, 4.8), Color("4c9c58"), 15)
		for y: float in [6.0, 370.0]: hole.m.box(hole.floor_at(424, y) + Vector3(0, 0.08, 0), Vector3(11.4, 0.26, 0.18), Color("7a4a2c"), 1)
		for x: float in [6.0, 842.0]: hole.m.box(hole.floor_at(x, 188) + Vector3(0, 0.08, 0), Vector3(0.18, 0.26, 5.2), Color("7a4a2c"), 1)
		for q: Vector2 in ROCKS: hole.m.ball(hole.floor_at(q.x, q.y), Vector3(0.36, 0.34, 0.37), Color("8a8a90"), 14).ball(hole.floor_at(q.x - 9, q.y + 10), Vector3(0.2, 0.2, 0.2), Color("9a9aa0"), 14)
		var f := hole.floor_at(790, 190) # him, with his mouth at the end of the green
		hole.m.cyl(f, 1.52, 1.5, 0.12, Color("f8f0e4"), 0, 0, 32)
		for s: float in [-1.0, 1.0]:
			for i in 5: hole.m.ball(f + Vector3(-0.3 + i * 0.2, 0.1, s * (1.62 + sin(i * 0.8) * 0.14)), Vector3(0.24, 0.24, 0.26), Color("e8602a"))
			hole.m.cyl(f + Vector3(0.24, 0.12, s * 0.8), 0.24, 0.22, 0.05, Color("4a8ac8"), 0, 0, 18).cyl(f + Vector3(0.16, 0.17, s * 0.8), 0.1, 0.1, 0.03, INK, 0, 0, 14)
		hole.m.ball(f + Vector3(0.12, 0.16, 0), Vector3(0.2, 0.2, 0.2), Color("e83a30"))
		hole.m.box(hole.floor_at(732, 190) + Vector3(0, 0.1, 0), Vector3(0.6, 0.12, 1.84), Color("c8303a"))

	func _draw() -> void:
		frame(o.title, "" if done else ("%s: aim     Hold %s, and let go     Stroke %d" % [Controls.key("move"), Controls.key("use"), stroke + 1] if not rolls_ else "Stroke %d" % stroke))
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		var z := r.position
		if hole == null: _hole()
		hole.show(self, z)
		var g := gap() if not gone else 14.0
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
			if tries == 0 or tries >= 2: # she's not going to hold it against him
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

	var bath: Scenery
	var pot: Node3D
	var shook := false

	func _bath() -> void:
		bath = Scenery.new(self, Vector2(848, 376), 262, {"tilt": 20.0})
		bath.wall(Color("9cc2ba"), 14, Color("5a8a80")).ground(Color("d0c8b8"), 5)
		pot = bath.prop("toilet", 130, 326, {}, 24, 2.0)

	func _draw() -> void:
		frame(o.title, "" if done else ("Hold %s, for as long as IT did     %d of %d" % [Controls.key("use"), on + 1, o.says.size()] if turn_ == 1 else "Listen     %d of %d" % [on + 1, o.says.size()]))
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if bath == null: _bath()
		var deep := turn_ == 0 and clock > 0.0 and _loud(clock)
		var sh := Vector2(sin(t * 50.0) * 2.5, 0) if deep else Vector2.ZERO
		var p := r.position + Vector2(130, 290) + sh # it
		pot.position = bath.floor_at(130 + sh.x, 326) + Vector3(0, Scenery.HIGH, 0)
		if deep or shook: bath.again()
		shook = deep
		bath.show(self, r.position)
		if deep: for k in 3: draw_arc(p + Vector2(0, -70), 40 + fmod(t * 60.0 + k * 26, 78.0), -2.4, -0.7, 14, Color(0.15, 0.35, 0.3, 0.7), 4)
		var h := r.position + Vector2(746, 214) + (Vector2(0, sin(t * 44.0) * 2.0) if hold else Vector2.ZERO) # and him, with a plunger
		Dolls.draw(self, "Norb", h + Vector2(0, 146), 1.32, {"face": -1.0, "gape": 1.0 if hold else 0.0, "right": h + Vector2(-54, 30)})
		draw_line(h + Vector2(-50, 60), h + Vector2(-62, -20), Color("c8a060"), 7)
		draw_circle(h + Vector2(-63, -26), 14, Color("b04030"))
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

	var court: Scenery
	var rail: Scenery # with the crowd in behind it
	var folk: Array = []
	var trays: Array = []
	var bit: Scenery
	var lid: Scenery

	func _court() -> void:
		court = Scenery.new(self, Vector2(848, 376), 236, {"tilt": 22.0})
		court.wall(Color("d8c8a8"), 14, Color("8a4a3a")).ground(Color("c8b498"), 5)
		for q: Array in [[104.0, Color("8a5a10"), Color("d8a82a")], [744.0, Color("a83424"), Color("f0ece0")]]: # his stand, and hers
			court.panel(Rect2(q[0] - 104, 12, 208, 66), q[1], 0, 0.2).panel(Rect2(q[0] - 88, 92, 176, 74), Color("3a2a24"), 0, 0.03)
			court.m.box(court.floor_at(q[0], 250) + Vector3(0, 0.46, 0), Vector3(2.4, 0.92, 0.5), q[1].lightened(0.1), 1).box(court.floor_at(q[0], 250) + Vector3(0, 0.95, 0), Vector3(2.5, 0.07, 0.6), q[2])
			for i in 4: court.m.ball(court.floor_at(q[0] - 50 + i * 34, 250) + Vector3(0, 1.03, 0), Vector3(0.11, 0.08, 0.09), Color("d8963a"))
		for i in 9: folk.append(Dolls.stranger([Color("8a6a5a"), Color("5a6a8a"), Color("a8886a"), Color("6a8a6a"), Color("a85a5a")][i % 5], [Color("e8b898"), Color("a87858"), Color("d8a080")][i % 3], [Color("4a3020"), Color("c8a868"), Color("2a2224"), Color("b0b0b4")][i % 4]))
		rail = Scenery.new(self, Vector2(848, 376), 236, {"tilt": 22.0, "clear": true})
		for i in 6: rail.m.cyl(rail.floor_at(212 + i * 85, 276), 0.035, 0.035, 0.7, Color("c8a848"), 0, 0, 8).ball(rail.floor_at(212 + i * 85, 276) + Vector3(0, 0.74, 0), Vector3.ONE * 0.06, Color("d8b858"))
		for i in 5:
			for k in 6:
				var sag := func(u: float) -> Vector3: return rail.floor_at(212 + (i + u) * 85, 276) + Vector3(0, 0.66 - sin(PI * u) * 0.16, 0)
				rail.m.bar(sag.call(k / 6.0), sag.call((k + 1) / 6.0), 0.035, Color("a83a3a"), 15)
		for c: Color in [Color("4a7ab0"), Color("b04a3a")]: trays.append(Scenery.alone(self, Kit.show(Kit.Mesher.new().box(Vector3(0, 0.12, 0), Vector3(0.98, 0.04, 0.6), c).box(Vector3(0, 0.15, 0.29), Vector3(0.98, 0.07, 0.03), c.lightened(0.2)).box(Vector3(0, 0.15, -0.29), Vector3(0.98, 0.07, 0.03), c.lightened(0.1)).done()), Vector2(160, 80), {"tilt": 24.0}))
		bit = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.08, 0), Vector3(0.11, 0.08, 0.08), Color("d8963a")).done()), Vector2(140, 80))
		lid = Scenery.alone(self, Kit.prop("fedora", {}), Vector2(140, 80), {"tilt": 14.0})

	func _draw() -> void:
		frame(o.title, "" if done else "%s: DOWN for a high one, UP for a low one     %d of %d" % [Controls.key("move"), n, MANY])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		var z := r.position
		if court == null: _court()
		court.show(self, z)
		for q: Array in [[0.0, o.signs[0]], [640.0, o.signs[1]]]: block(Rect2(z + Vector2(q[0] + 8, 18), Vector2(192, 54)), q[1], 24, Color("fff8e8"), Kit.bold, true)
		for i in 9: # they've driven a long way for this
			Dolls.draw(self, folk[i], z + Vector2(236 + i * 47, 262 + (absf(sin(t * 5.0 + i * 1.7)) * -7.0 if n > 0 else 0.0)), 0.74, {"slot": i, "pose": "cheer" if n > 0 and i % 3 == 0 else "stand"})
		rail.show(self, z)
		var back: bool = tray.is_empty() or tray.x < 600.0
		var her := z + Vector2(742, 350)
		Dolls.draw(self, "Tammy", her, 1.0, {"face": -1.0, "talk": back and not tray.is_empty(), "left": her + (Vector2(-54, -78) if back else Vector2(-10, -140))})
		var up := 0.0
		if pose > 0: up = sin(PI * clampf(1.0 - held / 0.62, 0.0, 1.0)) * 74.0
		var low := 46.0 if pose < 0 else 0.0
		var f := z + Vector2(HIM, 346 - up) # him, from his feet up
		Dolls.draw(self, "Norb" if hat >= 1.0 else Dolls.him_without(["hat"]), f, 1.0, {"face": 1.0, "crouch": low / 46.0, "gape": 0.7 if hat < 1.0 else 0.0, "left": f + Vector2(-34, -78 + low * 0.7 - up * 0.4), "right": f + Vector2(40, -80 + low * 0.7 - up * 0.4)})
		if hat < 1.0: lid.stand(self, f + Vector2(0, -122 + low) + Vector2(-90, -70) * sin(PI * (1.0 - hat))) # it comes back. It's on elastic
		if not tray.is_empty() and tray.x > 10.0 and tray.x < 830.0:
			var p := z + Vector2(tray.x, 322.0 if tray.low else 196.0)
			draw_set_transform(p, sin(tray.spin) * 0.35, Vector2.ONE)
			trays[1 if tray.low else 0].stand(self, Vector2(0, 14))
			for i in 3: bit.stand(self, Vector2(-18 + i * 18, -3 - absf(sin(tray.spin + i)) * 9.0))
			draw_set_transform(Vector2.ZERO)
		speaks(436)

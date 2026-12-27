class_name FairGames
extends RefCounted
## SPOILERS. Two small games for two cases at the Harvest Fair: a conversation between two cars of the big wheel, and holding a
## scream for a photograph. Turns.play hands them out, and what goes in each is in Turns.SETS. Neither can be lost.


# ================================================================ car eight to car nine
class Ride extends Turns.Desk:
	## lines: [[what he shouts, all they heard of it when the wind's up, what they said to that, what they said when they heard it all], ...]
	## The wind's up over the top half. last: what he makes of it.
	const WIND := 1.3 # how far each side of the top
	const FAST := 0.48
	const LETTERS := 24.0
	var turn := PI - WIND - 0.55 # where his car is: 0's the bottom
	var on := 0
	var yell := -1.0 # how much of it he's got out
	var lost := false
	var reply := ""
	var left := 0.0
	var fine := false
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func windy() -> bool: return absf(wrapf(turn - PI, -PI, PI)) < WIND

	## How long there is before the wind gets up again.
	func calm() -> float: return 0.0 if windy() else fposmod(PI - WIND - turn, TAU) / FAST

	func auto() -> void:
		if yell >= 0.0 or done: return
		while windy() or calm() < 4.0: turn = fposmod(turn + 0.5, TAU)
		go()

	func _input(e: InputEvent) -> void:
		if ended or done or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		go()

	func go() -> void:
		if yell >= 0.0 or done or hush > 0.0: return
		if reply != "": # he's read it
			left = minf(left, 0.1)
			return
		yell = 0.0
		lost = false
		said = ""
		Sound.play("horn", -16.0, 1.6)

	func step(dt: float) -> void:
		super(dt)
		if done: return
		turn = fposmod(turn + dt * FAST, TAU)
		if yell >= 0.0:
			yell += dt * LETTERS
			if windy() and not lost:
				lost = true
				slips += 1
				Sound.play("whoosh", -5.0, 0.6)
			if yell >= (o.lines[on][0] as String).length() + 8:
				yell = -1.0
				fine = not lost
				reply = o.lines[on][3 if fine else 2]
				left = 2.0 + reply.length() * 0.05
				hush = 0.5
				Sound.play("clue" if fine else "bonk", -4.0)
		elif reply != "":
			left -= dt * (8.0 if robot else 1.0)
			if left > 0.0: return
			reply = ""
			if fine: on += 1
			if on >= o.lines.size():
				done = true
				say(o.last)
				Sound.play("win")
				end(marks(), 3.6)

	func _car(c: Vector2, a: float, far: float, tint: Color, two: bool, who: bool) -> void:
		var p := c + Vector2(-sin(a), cos(a)) * far
		draw_line(p, p + Vector2(0, 14), Color("c8c0a8"), 3)
		var b := p + Vector2(0, 26)
		if who:
			for i in 2 if two else 1:
				var h := b + Vector2((i * 2 - 1) * 9 if two else 0, 0)
				Dolls.draw(self, [Dolls.stranger(Color("5a6a8a"), Color("e8c4a0"), Color("8a8478")), Dolls.stranger(Color("a86a8a"), Color("e8c4a0"), Color("d8d4cc"))][i] if two else "Norb", h + Vector2(0, 32), 0.42, {"slot": i, "gape": 0.9 if yell >= 0.0 and not two else 0.0, "clip": Rect2(h - Vector2(24, 60), Vector2(48, 60))})
		cars[(1 if two else 0) if who else 2].stand(self, b + Vector2(0, 14))

	var fair: Scenery
	var wheel: Node3D
	var cars: Array = [] # his, theirs, and all the others

	func _fair() -> void:
		fair = Scenery.new(self, Vector2(848, 376), 344, {"tilt": 9.0, "sky": Color("131a33"), "night": true})
		fair.ground(Color("3a4a38"), 6, 3.0)
		for i in 60: fair.m.box(fair.far_at(Looker.speck(i).x * 848, 6 + Looker.speck(i).y * 230, 9.0), Vector3.ONE * (0.025 + (i % 3) * 0.008), Color("fffbe0"), 0, 0.8)
		for i in 7: # and the rest of it, down there
			var at := fair.floor_at([20, 330, 400, 480, 585, 690, 800][i], 340) + Vector3(0, 0, -1.0 - (i % 2) * 0.6)
			var col: Color = [Color("c8453a"), Color("3a7a9a"), Color("d8a83a"), Color("8a5aa8"), Color("c8453a"), Color("4a9a6a"), Color("d8a83a")][i]
			var tall := 0.42 + (i * 3 % 4) * 0.07
			for k in 8: fair.m.box(at + Vector3((k - 3.5) * 0.13, tall / 2.0, 0), Vector3(0.13, tall, 0.8), col if k % 2 else Color("f0e4d0"), 15)
			fair.m.cyl(at + Vector3(0, tall, 0), 0.7, 0.0, 0.4, col, 15, 0, 10).bar(at + Vector3(0, tall + 0.35, 0), at + Vector3(0, tall + 0.62, 0), 0.015, Color("d8d4c8")).ball(at + Vector3(0, tall + 0.63, 0), Vector3.ONE * 0.045, Color("ffe08a"), 0, 1.4)
		var c := fair.wall_at(196, 190, -0.3)
		for x: float in [-70.0, 70.0]: fair.m.bar(c + Vector3(0, 0, -0.1), Vector3(c.x + x / 75.0, 0, -0.4), 0.05, Color("6a6458"))
		fair.m.soft(Vector3(c.x, 0.06, -0.2), Vector3(2.6, 0.16, 1.0), 0.05, Color("8a3a3a"), 1)
		var far := 134.0 / 75.0
		var b := Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.14, 0.14, 0.1), Color("d8a848"))
		for i in 36:
			var p := Vector3(-sin(i * TAU / 36.0), -cos(i * TAU / 36.0), 0) * far
			b.bar(p, Vector3(-sin((i + 1) * TAU / 36.0), -cos((i + 1) * TAU / 36.0), 0) * far, 0.035, Color("d8a848"))
			if i % 3 == 0: b.bar(Vector3.ZERO, p, 0.018, Color("8a7440"))
			if i % 3 == 1: b.ball(p + Vector3(0, 0, 0.05), Vector3.ONE * 0.05, Color("ffe08a"), 0, 1.6)
		wheel = fair.put(Kit.show(b.done()), c)
		for col: Color in [Color("3a8a7a"), Color("c86a3a"), Color("4a4a5e")]:
			var m := Kit.Mesher.new().soft(Vector3(0, 0.17, 0), Vector3(0.52, 0.27, 0.3), 0.06, col).box(Vector3(0, 0.29, 0.0), Vector3(0.56, 0.05, 0.34), col.lightened(0.3))
			if col == Color("c86a3a"): m.soft(Vector3(0, 0.33, 0.05), Vector3(0.42, 0.1, 0.24), 0.04, Color("a83a48"), 16)
			cars.append(Scenery.alone(self, Kit.show(m.done()), Vector2(140, 80), {"tilt": 9.0}))

	func _draw() -> void:
		frame(o.title, "%s: shout, while it's quiet     %d of %d" % [Controls.key("use"), mini(on, o.lines.size()), o.lines.size()])
		var sky := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if fair == null: _fair()
		wheel.rotation.z = -turn
		fair.again()
		fair.show(self, sky.position)
		var c := sky.position + Vector2(196, 190)
		var far := 134.0
		for i in 9: # the wind, over the top half
			var w := fposmod(t * (150 if windy() else 70) + i * 77.0, 372.0)
			var y := sky.position.y + 12 + i * 15
			draw_line(Vector2(sky.position.x + w, y), Vector2(minf(sky.position.x + w + 46, sky.position.x + 384), y), Color(0.7, 0.85, 1.0, 0.75 if windy() else 0.3), 2.5)
		for i in 12: _car(c, turn + i * TAU / 12.0, far, [Color("3a8a7a"), Color("c86a3a")][i] if i < 2 else Color("4a4a5e"), i == 1, i < 2)
		var r := Rect2(sky.position + Vector2(400, 16), Vector2(432, 104))
		if on < o.lines.size() and not done: # what he's shouting
			var words: String = o.lines[on][0]
			paper(r, PAPER, yell < 0.0 and reply == "" and not windy())
			if yell < 0.0 and reply == "": block(r.grow(-14), words, 25, Color(INK, 0.75), Kit.hand, true)
			elif lost: block(r.grow(-14), o.lines[on][1] + "...", 27, RED, Kit.bold, true)
			else: block(r.grow(-14), words.left(int(yell) if yell >= 0.0 else 999).to_upper(), 27, INK, Kit.bold, true)
			if yell < 0.0 and reply == "":
				var s := "It's too WINDY up here. They'd only get half of it." if windy() else "It's quiet."
				draw_rect(Rect2(r.position + Vector2(-8, 114), Vector2(448, 42)), Color(0.05, 0.05, 0.06, 0.8))
				block(Rect2(r.position + Vector2(0, 118), Vector2(432, 34)), s, 21, UI.AMBER if windy() else UI.GREEN, Kit.hand, true)
			if lost: block(Rect2(r.position + Vector2(0, 118), Vector2(432, 34)), "The wind had the rest.", 23, UI.AMBER, Kit.hand, true)
		if reply != "":
			var b := Rect2(sky.position + Vector2(400, 176), Vector2(432, 118))
			paper(b, Color("f4ecc0"))
			block(b.grow(-14), reply, 26, INK, Kit.hand, true)
		if said != "": draw_rect(Rect2(sky.position + Vector2(392, 296 if not done else 116), Vector2(448, 76 if not done else 158)), Color(0.05, 0.05, 0.06, 0.8))
		if said != "": block(Rect2(sky.position + Vector2(400, 300 if not done else 120), Vector2(432, 70 if not done else 150)), said, 26, PAPER, Kit.hand, true)


# ================================================================ hold it for the picture
class Scream extends Turns.Desk:
	## shots: [[what's counted, a beat each], ...]. One with a single thing in it is a surprise, and the light on the camera's the only warning.
	## early, late, yes: what the two of them say about each shot. last: what he makes of it.
	const BEAT := 0.95
	const LUNGS := 2.1
	var shot := 0
	var clock := -1.4 # till the first of it
	var wait_ := 0.0 # a surprise takes as long as it likes
	var air := 1.0
	var loud := false
	var spent := false # he's got to let go and breathe in
	var was := false # he did scream this time, only not then
	var shown := 0.0 # they're looking at it
	var got: Array = [] # how each of them came out
	var goes := 0
	var flash := 0.0
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		_new()

	func _new() -> void:
		clock = -1.2
		was = false
		wait_ = randf_range(1.5, 3.0)

	func surprise() -> bool: return (o.shots[mini(shot, o.shots.size() - 1)] as Array).size() == 1

	func when() -> float: return BEAT + wait_ + 1.1 if surprise() else o.shots[shot].size() * BEAT

	func auto() -> void: # held by step, when it's the robot
		if shown > 0.0: shown = 0.01

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if shown > 0.0: shown = minf(shown, 0.15)
			else: _go(true)
		elif e.is_action_released("g_use") or e is InputEventMouseButton and not e.pressed and e.button_index == MOUSE_BUTTON_LEFT: _go(false)

	func _go(yes: bool) -> void:
		if yes and (loud or spent or air < 0.25): return
		if yes:
			Sound.play("scream", -8.0, 1.1)
			was = true
			said = ""
		elif not loud:
			spent = false
			return
		loud = yes
		if not yes: spent = false

	func step(dt: float) -> void:
		super(dt)
		flash = maxf(0.0, flash - dt * 2.0)
		if done: return
		air = clampf(air + (-dt / LUNGS if loud else dt / 0.9), 0.0, 1.0)
		if loud and air <= 0.0:
			loud = false
			spent = true
		if shown > 0.0:
			shown -= dt * (6.0 if robot else 1.0)
			if shown > 0.0: return
			said = ""
			if shot >= o.shots.size():
				done = true
				say(o.last)
				Sound.play("win")
				end(marks(), 3.4)
			else: _new()
			return
		var before := clock
		clock += dt
		if robot: loud = clock > when() - 0.4
		if clock >= 0.0 and int(before / BEAT) != int(clock / BEAT) and clock < when(): Sound.play("tick", -4.0)
		if clock < when(): return
		var yes := loud
		loud = false
		flash = 1.0
		Sound.play("camera")
		goes += 1
		shown = 2.6
		if yes or goes >= 3: # three of the same is enough for anybody
			got.append(yes)
			if yes: say(o.yes[shot % o.yes.size()])
			else: said = "IT WILL DO. WE HAVE A GREAT MANY PICTURES OF HATS."
			shot += 1
			goes = 0
		else:
			slips += 1
			good = false
			said = o.early if was else o.late
			Sound.play("bonk", -4.0)

	func _alien(p: Vector2, r: float, who: String, low: float, o_ := {}) -> void:
		Dolls.bust(self, who, p, r, {"face": -1.0, "turn": 20.0, "clip": Rect2(p + Vector2(-200, -200), Vector2(400, 200 + low - p.y))}.merged(o_))

	func _norb(p: Vector2, s: float, open: float, low: float) -> void:
		Dolls.bust(self, Dolls.him_flushed(Color("e87a5a"), open * 0.6), p, 42 * s, {"lids": 1.0, "gape": open * 1.6, "slot": s, "clip": Rect2(p + Vector2(-110, -130) * s, Vector2(220 * s, 130 * s + low - p.y))})

	var booth: Scenery

	func _draw() -> void:
		frame(o.title, "Hold %s: scream     let go: breathe in     %d of %d" % [Controls.key("use"), mini(shot, o.shots.size()), o.shots.size()])
		var room := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if booth == null:
			booth = Scenery.new(self, room.size, 264, {"dim": 0.5})
			booth.wall(Color("4a3a60"))
			for i in 30: booth.m.cyl(booth.wall_at(i * 29.5, 276, 0.12 + 0.1 * (i % 2)), 0.24, 0.2, 4.4, Color("6a5488").darkened(0.12 if i % 2 else 0.0), 15, 0, 8)
			booth.m.box(booth.floor_at(424, 264) + Vector3(0, -1.0, 0.7), Vector3(12, 2.0, 0.6), Color("4a3a5a"), 1)
		booth.show(self, room.position)
		var n := room.position + Vector2(192, 170) + (Vector2(sin(t * 61.0), cos(t * 47.0)) * 3.0 if loud else Vector2.ZERO)
		_norb(n, 1.0, 1.0 if loud else 0.0, room.position.y + 272)
		if loud: block(Rect2(room.position + Vector2(28, 16), Vector2(330, 60)), "A" + "A".repeat(int((1.0 - air) * 8)) + "GH", 44, UI.AMBER, Kit.bold, true)
		var a := room.position + Vector2(600, 150)
		var red := surprise() and clock > when() - 1.1 and shown <= 0.0 and not done
		var k := a + Vector2(-74, 58 - (14 if red else 0)) # the camera
		_alien(a + Vector2(130, -14), 29.0, "Sploosh", room.position.y + 272)
		_alien(a, 32.0, "Gleeb", room.position.y + 272, {"left": k + Vector2(26, 14)})
		draw_rect(Rect2(k + Vector2(-34, -20), Vector2(68, 42)), Color("1a1c20"))
		draw_rect(Rect2(k + Vector2(-34, -20), Vector2(68, 42)), Color("6a6e78"), false, 2)
		draw_circle(k, 15, Color("3a4a5a"))
		draw_circle(k, 9, Color("0a0c10"))
		draw_circle(k + Vector2(25, -12), 7 if red else 4, Color("ff4a3a") if red else Color("5a2a2a"))
		if not done: # his lungs. What he says at the end goes there
			draw_rect(Rect2(room.position + Vector2(28, 282), Vector2(330, 16)), Color(0, 0, 0, 0.5))
			draw_rect(Rect2(room.position + Vector2(28, 282), Vector2(330 * air, 16)), Color("e05a4a") if spent or air < 0.25 else UI.GREEN)
			text(room.position + Vector2(28, 318), "BREATHE!" if spent else "AIR", 19, UI.AMBER if spent else UI.DIM, Kit.bold)
		if shown <= 0.0 and not done and clock >= 0.0:
			var w := mini(int(clock / BEAT), o.shots[shot].size() - 1)
			block(Rect2(room.position + Vector2(400, 16), Vector2(430, 70)), o.shots[shot][w], 46 if not surprise() else 25, PAPER, Kit.bold, true)
		for i in o.shots.size(): # the pictures
			var p := Rect2(room.position + Vector2(400 + i * 78, 290), Vector2(66, 76))
			paper(p, PAPER if i < got.size() else Color(PAPER, 0.18))
			if i >= got.size(): continue
			draw_rect(Rect2(p.position + Vector2(5, 5), Vector2(56, 52)), Color("4a5a7a"))
			_norb(p.position + Vector2(33, 36), 0.38, 1.0 if got[i] else 0.0, p.position.y + 57)
		if said != "" and not done: draw_rect(Rect2(room.position + Vector2(392, 230), Vector2(446, 54)), Color(0.08, 0.06, 0.1, 0.78))
		if said != "": block(Rect2(room.position + Vector2(28, 318 if not done else 306), Vector2(356, 54)) if done else Rect2(room.position + Vector2(400, 230), Vector2(430, 54)), said, 23, PAPER if good else UI.AMBER, Kit.hand, true)
		if flash > 0.0: draw_rect(room, Color(1, 1, 1, flash * (0.7 if Settings.jolts else 0.12)))


# ================================================================ keep him company
class Stroll extends Turns.Desk:
	## says: [[what the goose says, what he says back], ...]. ahead, behind: what he thinks when they're not side by side.
	## Hold to walk faster. The goose goes at his own speed, and stops to look at things.
	const NEAR := 92.0
	const EACH := 3.4 # how long side by side before one of them says something
	const THINGS := ["cap", "feather", "crumb", "cap"]
	var him := 380.0 # the goose, along the screen. He stays about there, and the track goes by
	var me := 190.0
	var went := 0.0 # how far along the track
	var quick := 0.0
	var pace := 0.0
	var hold := false
	var together := 0.0
	var apart := 0.0
	var at_ := 0
	var stopped := 0.0
	var next_stop := 5.0
	var seen := 0
	var spoke := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func close() -> bool: return absf(him - me) < NEAR

	func auto() -> void: hold = me < him - 40.0

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			hold = true
		elif e.is_action_released("g_use") or e is InputEventMouseButton and not e.pressed and e.button_index == MOUSE_BUTTON_LEFT: hold = false

	func step(dt: float) -> void:
		super(dt)
		if done: return
		if stopped > 0.0: stopped -= dt
		elif went > next_stop * 60.0:
			stopped = 1.7
			seen += 1
			next_stop += 5.0 + (seen % 2) * 2.0
		var want := 0.0 if stopped > 0.0 else 70.0 + 22.0 * sin(t * 0.8)
		pace = move_toward(pace, want, dt * 220.0)
		quick = move_toward(quick, 135.0 if hold else 0.0, dt * 260.0)
		went += pace * dt
		me = clampf(me + (quick - pace) * dt, 70.0, 700.0)
		spoke = maxf(0.0, spoke - dt)
		if close():
			together += dt
			apart = 0.0
			if said == o.ahead or said == o.behind: said = ""
		else:
			apart += dt
			if apart > 1.2 and spoke <= 0.0:
				good = false
				said = o.ahead if me > him else o.behind
		if together < EACH: return
		together = 0.0
		if at_ < o.says.size():
			spoke = 3.6
			say(o.says[at_][1])
			at_ += 1
			Sound.play("honk", -8.0, 1.1 + at_ * 0.05)
		if at_ >= o.says.size():
			done = true
			end(1.0, 4.2)

	var green: Scenery
	var pen: Scenery # what he's drawn in
	var bird: Node3D

	func _green() -> void:
		green = Scenery.new(self, Vector2(848, 376), 172, {"clear": true, "dim": 0.85})
		green.ground(Looker.ground(Color("6a8a4a")), 6)
		green.m.box(green.floor_at(424, 256) + Vector3(0, 0.01, 0), Vector3(11.8, 0.04, 104 / 75.0 / sin(deg_to_rad(Scenery.TILT))), Color("b08a5a"), 12)
		pen = Scenery.new(self, Vector2(200, 150), 126, {"clear": true, "per": 100.0})
		bird = pen.put(Scenery.goose(Color("3a6aa8"), "4"), pen.floor_at(90, 130))

	func _goose(p: Vector2, down: bool) -> void:
		var on := pace > 4.0
		bird.get_node("up").visible = not down
		bird.get_node("down").visible = down
		bird.get_node("a").rotation.z = sin(went * 0.12) * 0.5 * float(on)
		bird.get_node("b").rotation.z = -sin(went * 0.12) * 0.5 * float(on)
		pen.again()
		pen.show(self, p - Vector2(90, 130) - Vector2(0, absf(sin(went * 0.12)) * 4.0 * float(on)))

	func _man(p: Vector2) -> void:
		Dolls.draw(self, "Norb", p, 1.15, {"face": 1.0, "turn": 60.0, "walk": 2.2 if quick > 8.0 else 0.0})

	func _draw() -> void:
		frame(o.title, "Hold %s: walk a bit faster     let go: slow down     %d of %d" % [Controls.key("use"), at_, o.says.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("3a4a78"))
		for i in 5: draw_rect(Rect2(r.position + Vector2(0, i * 34), Vector2(848, 34)), Color("3a4a78").lerp(Color("e89a6a"), i / 5.0))
		if green == null: _green()
		green.show(self, r.position)
		for i in 8: # bunting, and the posts it's on
			var x := fposmod(i * 122.0 - went * 0.8, 976.0) - 64.0
			if x < 0.0 or x > 838.0: continue
			draw_rect(Rect2(r.position + Vector2(x, 120), Vector2(8, 84)), Color("e8e0d0"))
		for i in 34:
			var x := fposmod(i * 28.7 - went * 0.8, 976.0) - 64.0
			if x < 4.0 or x > 828.0: continue
			var y := 124.0 + 14.0 * sin(fposmod(x + went * 0.8, 122.0) / 122.0 * PI)
			draw_colored_polygon(PackedVector2Array([r.position + Vector2(x, y), r.position + Vector2(x + 16, y), r.position + Vector2(x + 8, y + 18)]), [UI.AMBER, Color("c84a40"), Color("e8e0d0"), Color("4a8ac8")][i % 4])
		for i in 12:
			var x := fposmod(i * 84.0 - went, 1008.0) - 80.0
			if x > 0.0 and x < 806.0: draw_rect(Rect2(r.position + Vector2(x, 300), Vector2(40, 4)), Color("e8dcc0", 0.7))
		var ground := r.position.y + 290.0
		if stopped > 0.0: # something in the road
			var q := Vector2(r.position.x + him + 62, ground - 2)
			match THINGS[seen % THINGS.size()]:
				"cap": draw_circle(q, 6, Color("c8d0d8"))
				"feather": draw_line(q, q + Vector2(14, -8), Color("f4f2ea"), 4)
				"crumb": draw_circle(q, 4, Color("d8a050"))
		if close():
			draw_set_transform(Vector2(r.position.x + (him + me) / 2.0, ground + 4), 0.0, Vector2(1.0, 0.12))
			draw_circle(Vector2.ZERO, 90, Color(UI.GREEN, 0.28) if not Looker.white() else Color("1f8a5a", 0.5))
			draw_set_transform(Vector2.ZERO)
		var man := Vector2(r.position.x + me, ground)
		var goose := Vector2(r.position.x + him, ground + 10)
		_man(man)
		_goose(goose, stopped > 0.2)
		if at_ > 0 and spoke > 0.0:
			var b := Rect2(goose + Vector2(24, -196), Vector2(230, 70))
			paper(b, Color("f4f2ea"))
			block(b.grow(-8), o.says[at_ - 1][0], 24, INK, Kit.bold, true)
		if not done:
			draw_rect(Rect2(r.position + Vector2(284, 12), Vector2(280, 10)), Color(0, 0, 0, 0.35))
			draw_rect(Rect2(r.position + Vector2(284, 12), Vector2(280 * clampf(together / EACH, 0.0, 1.0), 10)), UI.GREEN)
		if said != "": speaks(436)


# ================================================================ after him
class Loop extends Turns.Desk:
	## Norb's going around the block after somebody who's going around the block after Norb. Hold to walk. It's letting go that does it.
	## shops: [[what it says on the roof, what they called as he goes by], ...], one to a side. laps: what he thinks each time around.
	## still: what he thinks, standing there. bolt: when he runs for it. lace: what stops him, if nothing else does.
	const WIDE := 620.0
	const TALL := 236.0
	const ROUND := (WIDE + TALL) * 2.0
	const GAP := 430.0 # how far behind him the other one is
	var went := 0.0
	var pace := 0.0
	var gap := GAP
	var hold := false
	var laps := 0
	var side := 0
	var called := ""
	var shouted := 0.0
	var from := 0 # whose called it is
	var stood := 0
	var laced := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	## He has to have gone looking before it's any use to stop.
	func ready_() -> bool: return went > WIDE + TALL

	func auto() -> void: hold = not ready_()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			hold = true
		elif e.is_action_released("g_use") or e is InputEventMouseButton and not e.pressed and e.button_index == MOUSE_BUTTON_LEFT: hold = false

	func step(dt: float) -> void:
		super(dt)
		if done: return
		shouted = maxf(0.0, shouted - dt)
		laced = maxf(0.0, laced - dt)
		var go := hold and laced <= 0.0
		pace = move_toward(pace, 290.0 if go else 0.0, dt * 700.0)
		went += pace * dt
		if go and gap < GAP - 60.0 and stood > 0:
			say(o.bolt, false)
			stood = 0
		if go: gap = move_toward(gap, GAP, dt * 420.0)
		elif ready_() and pace < 20.0:
			gap -= dt * (120.0 if gap > 130.0 else 62.0)
			var want := 1 if gap > 300.0 else (2 if gap > 150.0 else 3)
			if want > stood:
				stood = want
				say(o.still[want - 1])
		var s := int((went + 180.0) / (ROUND / 4.0))
		if s > side:
			side = s
			from = (s - 1) % 4
			called = o.shops[from][1]
			shouted = 1.7
			Sound.play("tick", -4.0)
		if int(went / ROUND) > laps:
			laps += 1
			if laps <= o.laps.size(): say(o.laps[laps - 1])
			else:
				laced = 6.5
				say(o.lace)
				stood = 1
		if gap < 34.0:
			done = true
			hold = false
			say(o.last)
			end(marks(), 2.6)

	## Where somebody that far around is. It starts at the top left, and goes clockwise.
	func spot(d: float) -> Vector2:
		d = fposmod(d, ROUND)
		var c := area.position + Vector2(440 - WIDE / 2.0, 246 - TALL / 2.0)
		if d < WIDE: return c + Vector2(d, 0)
		if d < WIDE + TALL: return c + Vector2(WIDE, d - WIDE)
		if d < WIDE * 2 + TALL: return c + Vector2(WIDE * 2 + TALL - d, TALL)
		return c + Vector2(0, ROUND - d)

	func _bubble(at: Vector2, s: String) -> void:
		var w := Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x + 24
		var r := Rect2(at - Vector2(w / 2.0, 17), Vector2(w, 34))
		draw_rect(r.grow(2), INK)
		draw_rect(r, Color.WHITE)
		draw_string(Kit.bold, r.position + Vector2(12, 24), s, HORIZONTAL_ALIGNMENT_LEFT, -1, 19, INK)

	var town: Scenery
	var me: Person
	var post: Person # a rain hat and a raincoat

	func _town(roofs: Array, z: Vector2) -> void:
		town = Scenery.new(self, Vector2(848, 376), 188, {"tilt": 62.0})
		town.ground(Looker.ground(Color("7a9a58")), 6, 4.0)
		var mid := spot(0) - z + Vector2(WIDE, TALL) / 2.0
		var deep := sin(deg_to_rad(62.0)) * 75.0
		town.m.box(town.floor_at(mid.x, mid.y), Vector3((WIDE + 60) / 75.0, 0.05, (TALL + 60) / deep), Looker.ground(Color("b8b0a0"), 0.6), 13)
		town.m.box(town.floor_at(mid.x, mid.y), Vector3((WIDE - 60) / 75.0, 0.09, (TALL - 60) / deep), Looker.ground(Color("8aa862")), 6)
		for i in 4:
			var q: Rect2 = roofs[i]
			var at := town.floor_at(q.get_center().x - z.x, q.get_center().y - z.y + 21)
			var col: Color = [Color("3a7a8a"), Color("8a5a3a"), Color("b04a3a"), Color("4a5a8a")][i]
			town.m.box(at + Vector3(0, 0.3, 0), Vector3(q.size.x / 75.0, 0.6, q.size.y / deep), col.lightened(0.25), 2).box(at + Vector3(0, 0.6, 0), Vector3(q.size.x / 75.0 + 0.08, 0.06, q.size.y / deep + 0.08), col)
			for k in 3: town.m.box(at + Vector3((k - 1) * 0.75, 0.27, q.size.y / deep / 2.0 + 0.01), Vector3(0.45, 0.34, 0.03), Color("4a6070") if k != 1 else col.darkened(0.3))
		town.prop("statue", mid.x, mid.y + 10, {}, 0, 0.36) # Ezekiel. He hasn't moved
		for q: Vector2 in [Vector2(30, 60), Vector2(168, 28), Vector2(424, 28), Vector2(680, 28), Vector2(818, 60), Vector2(26, 372), Vector2(824, 372)]: town.prop("tree", q.x, q.y, {}, q.x, 0.42)
		me = town.person("Norb", 0, 0, 0, 0.62)
		post = town.person({"skin": "e0ae90", "hair": "6a5a4a", "top": "e8c23a", "legs": "3a3a44", "hat": "firstfedora", "hat_c": "e8c23a", "coat": "e8c23a"}, 0, 0, 0, 0.62)

	func _draw() -> void:
		frame(o.title, "Hold %s: go after him" % Controls.key("use"))
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		var c := spot(0)
		var roofs := [Rect2(c + Vector2(92, 40), Vector2(190, 62)), Rect2(c + Vector2(338, 40), Vector2(190, 62)), Rect2(c + Vector2(338, TALL - 102), Vector2(190, 62)), Rect2(c + Vector2(92, TALL - 102), Vector2(190, 62))]
		if town == null: _town(roofs, r.position)
		var at := spot(went)
		var him := spot(went - gap)
		for q: Array in [[me, at, went, pace > 30.0], [post, him, went - gap, not done]]:
			q[0].position = town.floor_at(q[1].x - r.position.x, q[1].y - r.position.y + 14) + Vector3(0, Scenery.HIGH, 0)
			var d := fposmod(q[2], ROUND)
			q[0].rotation_degrees.y = 90.0 if d < WIDE else 0.0 if d < WIDE + TALL else -90.0 if d < WIDE * 2 + TALL else 180.0
			q[0].speed = 3.0 if q[3] else 0.0
		town.again()
		town.show(self, r.position)
		for i in 4:
			var wide := Kit.bold.get_string_size(o.shops[i][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x + 20
			draw_rect(Rect2(roofs[i].get_center() - Vector2(wide / 2.0, 16), Vector2(wide, 32)), Color(0.05, 0.05, 0.06, 0.72))
			block(roofs[i].grow(-8), o.shops[i][0], 21, Color("f4f0e0"), Kit.bold, true)
		if shouted <= 0.0 and gap > 60.0 and fmod(t, 3.2) < 1.3: _bubble(him + Vector2(0, -36 if him.y > area.position.y + 130 else 38), "\"Excuse me!\"")
		if shouted > 0.0:
			var b: Rect2 = roofs[from]
			_bubble(Vector2(clampf(b.get_center().x, r.position.x + 190, r.end.x - 190), b.position.y + (76 if from < 2 else -14)), called)
		if ready_() and not done and stood > 1: _bubble(area.position + Vector2(440, 84), "%s: RUN FOR IT" % Controls.key("use"))
		speaks(436)

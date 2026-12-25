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
				Sound.play("airnight", -4.0, 1.5)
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
				var h := b + Vector2((i * 2 - 1) * 8 if two else 0, -12)
				draw_circle(h, 7, Color("e8c4a0"))
				if two: draw_arc(h, 7, PI, TAU, 10, Color("d8d4cc") if i else Color("8a8478"), 5)
				else: draw_rect(Rect2(h + Vector2(-10, -7), Vector2(20, 4)), Color("3a3430")); draw_rect(Rect2(h + Vector2(-6, -13), Vector2(12, 7)), Color("3a3430"))
		draw_rect(Rect2(b + Vector2(-19, -6), Vector2(38, 18)), tint)
		draw_rect(Rect2(b + Vector2(-19, -6), Vector2(38, 4)), tint.lightened(0.3))
		if two: draw_rect(Rect2(b + Vector2(-15, -9), Vector2(30, 8)), Color("a83a48"))

	func _draw() -> void:
		frame(o.title, "%s: shout, while it's quiet     %d of %d" % [Controls.key("use"), mini(on, o.lines.size()), o.lines.size()])
		var sky := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(sky, Color("131a33"))
		for i in 60: draw_circle(sky.position + Vector2(absi(hash(i * 7 + 1)) % 840 + 4, absi(hash(i * 13 + 5)) % 368 + 4), 1.0 + (i % 3) * 0.4, Color(1, 1, 0.9, 0.25 + 0.2 * sin(t * 1.4 + i)))
		var c := sky.position + Vector2(196, 190)
		var far := 134.0
		for i in 9: # the wind, over the top half
			var w := fposmod(t * (150 if windy() else 70) + i * 77.0, 372.0)
			var y := sky.position.y + 12 + i * 15
			draw_line(Vector2(sky.position.x + w, y), Vector2(minf(sky.position.x + w + 46, sky.position.x + 384), y), Color(0.7, 0.85, 1.0, 0.75 if windy() else 0.3), 2.5)
		draw_line(c, c + Vector2(-70, 180), Color("6a6458"), 6)
		draw_line(c, c + Vector2(70, 180), Color("6a6458"), 6)
		draw_arc(c, far, 0, TAU, 60, Color("d8a848"), 5)
		for i in 12:
			var a := turn + (i - 0.0) * TAU / 12.0
			draw_line(c, c + Vector2(-sin(a), cos(a)) * far, Color("8a7440"), 2)
			draw_circle(c + Vector2(-sin(a + 0.26), cos(a + 0.26)) * far, 4, Color("ffe08a", 0.6 + 0.4 * sin(t * 5.0 + i)))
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
				block(Rect2(r.position + Vector2(0, 118), Vector2(432, 34)), s, 23, UI.AMBER if windy() else UI.GREEN, Kit.hand, true)
			if lost: block(Rect2(r.position + Vector2(0, 118), Vector2(432, 34)), "The wind had the rest.", 23, UI.AMBER, Kit.hand, true)
		if reply != "":
			var b := Rect2(sky.position + Vector2(400, 176), Vector2(432, 118))
			paper(b, Color("f4ecc0"))
			block(b.grow(-14), reply, 26, INK, Kit.hand, true)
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

	func _alien(p: Vector2, s: float, c: Color, blink: bool, eyes: Array) -> void:
		draw_rect(Rect2(p + Vector2(-16, 26) * s, Vector2(32, 60) * s), c.darkened(0.3))
		draw_circle(p, 34 * s, c)
		draw_circle(p + Vector2(0, 16) * s, 24 * s, c)
		for x: float in eyes:
			if blink: draw_line(p + Vector2(x - 8, 2) * s, p + Vector2(x + 8, 2) * s, INK, 3)
			else:
				draw_set_transform(p + Vector2(x, 2) * s, x * 0.02, Vector2(0.75, 1.15) if eyes.size() < 3 else Vector2(0.6, 0.9))
				draw_circle(Vector2.ZERO, 11 * s, INK)
				draw_circle(Vector2(-3, -4) * s, 3 * s, Color.WHITE)
				draw_set_transform(Vector2.ZERO)
		draw_line(p + Vector2(-6, 27) * s, p + Vector2(6, 27) * s, INK, 2)

	func _norb(p: Vector2, s: float, open: float) -> void:
		draw_circle(p, 46 * s, Color("e8c4a0").lerp(Color("e87a5a"), open * 0.6))
		draw_circle(p + Vector2(0, 22) * s, 40 * s, Color("6a4a30"))
		draw_circle(p + Vector2(0, 8) * s, 32 * s, Color("e8c4a0").lerp(Color("e87a5a"), open * 0.6))
		draw_rect(Rect2(p + Vector2(-58, -36) * s, Vector2(116, 9) * s), Color("3a3430"))
		draw_rect(Rect2(p + Vector2(-36, -66) * s, Vector2(72, 32) * s), Color("3a3430"))
		draw_rect(Rect2(p + Vector2(-36, -44) * s, Vector2(72, 7) * s), Color("8a3a30"))
		for x: float in [-15.0, 15.0]:
			draw_circle(p + Vector2(x, -8) * s, (7 + open * 4) * s, Color.WHITE)
			draw_circle(p + Vector2(x, -8) * s, 3 * s, INK)
		draw_set_transform(p + Vector2(0, 24) * s, 0.0, Vector2(1.0, 0.25 + open * 1.1))
		draw_circle(Vector2.ZERO, 14 * s, Color("5a1a1a"))
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		frame(o.title, "Hold %s: scream     let go: breathe in     %d of %d" % [Controls.key("use"), mini(shot, o.shots.size()), o.shots.size()])
		var room := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(room, Color("2a2036"))
		for i in 15: draw_rect(Rect2(room.position + Vector2(i * 58, 0), Vector2(27, 264)), Color("32263f"))
		draw_rect(Rect2(room.position + Vector2(0, 264), Vector2(848, 112)), Color("1c1626"))
		var n := room.position + Vector2(192, 170) + (Vector2(sin(t * 61.0), cos(t * 47.0)) * 3.0 if loud else Vector2.ZERO)
		draw_rect(Rect2(n + Vector2(-54, 40), Vector2(108, 60)), Color("8a6a9a"))
		_norb(n, 1.0, 1.0 if loud else 0.0)
		if loud: block(Rect2(room.position + Vector2(28, 16), Vector2(330, 60)), "A" + "A".repeat(int((1.0 - air) * 8)) + "GH", 44, UI.AMBER, Kit.bold, true)
		var a := room.position + Vector2(600, 150)
		var red := surprise() and clock > when() - 1.1 and shown <= 0.0 and not done
		_alien(a, 0.95, Color("8ac0a8"), fmod(t, 3.7) < 0.12, [-13.0, 13.0]) # Gleeb, in a straw hat
		draw_rect(Rect2(a + Vector2(-46, -24), Vector2(92, 7)), Color("d8b868"))
		draw_rect(Rect2(a + Vector2(-25, -46), Vector2(50, 24)), Color("d8b868"))
		draw_rect(Rect2(a + Vector2(-25, -29), Vector2(50, 6)), Color("ff8a4a"))
		var b := a + Vector2(122, -8) # Sploosh, in a wig
		for x: float in [-26.0, -13.0, 0.0, 13.0, 26.0]: draw_circle(b + Vector2(x, -30 + absf(x) * 0.5), 17, Color("6a4030"))
		_alien(b, 1.05, Color("c898c8"), fmod(t, 2.9) < 0.12, [-19.0, 0.0, 19.0])
		for x: float in [-22.0, -8.0, 8.0, 22.0]: draw_circle(b + Vector2(x, -32 + absf(x) * 0.3), 11, Color("7a4c38"))
		var k := a + Vector2(-64, 58 - (14 if red else 0)) # the camera
		draw_line(a + Vector2(-14, 62), k + Vector2(30, 14), Color("5f9480"), 9) # he's holding it
		draw_rect(Rect2(k + Vector2(-34, -20), Vector2(68, 42)), Color("1a1c20"))
		draw_rect(Rect2(k + Vector2(-34, -20), Vector2(68, 42)), Color("6a6e78"), false, 2)
		draw_circle(k, 15, Color("3a4a5a"))
		draw_circle(k, 9, Color("0a0c10"))
		draw_circle(k + Vector2(25, -12), 7 if red else 4, Color("ff4a3a") if red else Color("5a2a2a"))
		draw_rect(Rect2(room.position + Vector2(28, 282), Vector2(330, 16)), Color(0, 0, 0, 0.5)) # his lungs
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
			_norb(p.position + Vector2(33, 36), 0.38, 1.0 if got[i] else 0.0)
		if said != "": block(Rect2(room.position + Vector2(28, 318 if not done else 306), Vector2(356, 54)) if done else Rect2(room.position + Vector2(400, 230), Vector2(430, 54)), said, 23, PAPER if good else UI.AMBER, Kit.hand, true)
		if flash > 0.0: draw_rect(room, Color(1, 1, 1, flash * (0.7 if Settings.jolts else 0.12)))

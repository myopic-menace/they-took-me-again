class_name SpoonGames
extends RefCounted
## SPOILERS. The two small games of Who's Got A Spoon? (whospoon.gd): whose noise is that, and keeping a present behind his back.


static func play(which: String) -> Mini:
	match which:
		"noise": return Whose.new()
		"block", "block2":
			var m := Block.new()
			m.zib = which == "block2"
			return m
	return null


# ================================================================ whose noise is that?

class Whose extends Mini:
	## He's listening to what's BEHIND Zib. Some of it's his own basement, and some of it's Zib's. And some of it isn't either.
	const MINE := 0
	const HIS := 1
	const NONE := 2
	const KEYS := ["g_left", "g_right", "g_up"]
	const NAMES := ["MINE", "ZIB'S", "NEITHER"]
	## [the noise, what makes it, whose, what he says once he's got it]
	const HEARD := [
		["WUMMM.", "A dehumidifier, in B flat.", 0, "That's me. That's the sound of home."],
		["pit pat pit pat pit pat.", "A cat. It's got SIX feet.", 1, "Captain Crackers. He walks like a DRUM ROLL."],
		["\"ZIBBERT! IT'S GETTING COLD!\"", "Somebody's mother.", 1, "Close. Mine says \"NORBERT\"."],
		["CLINK.", "A spoon, in a bowl. I eat out of the BOX, and he's got a small shovel.", 2, "There it is. That's the spoon."],
		["\"NORBERT! ARE YOU WARM ENOUGH?\"", "Somebody ELSE'S mother.", 0, "I'm fine, Mother! I'm LISTENING!"],
		["Squeeeak.", "A chair. Mine's held together with tape. So is his. Tape doesn't squeak.", 2, "Somebody's got a chair that works."],
		["Crunch. Crunch.", "Gravel. It's a SNACK, where he's from.", 1, "He's offered me some. I said I'd eaten."],
		["Rrrrip.", "A bag of crackers. It's very near.", 0, "...Those are in my hand."],
		["\"Ha!\"", "I told my brim joke. That's somebody laughing. Zib's still saying \"wait\".", 2, "Somebody GOT it. Before him."]]
	var n := 0
	var good := 0
	var left := 0.0
	var show_ := 0.0
	var pick_ := -1
	var said := "Whose noise is THAT?"
	var third := 0

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		left = wait_()

	func wait_() -> float: return Settings.by(11.0, 7.5)

	func rect(i: int) -> Rect2:
		return Rect2(area.position + Vector2([34, 582, 308][i], 372), Vector2(262, 58))

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0:
				n += 1
				pick_ = -1
				if n >= HEARD.size():
					n = HEARD.size() - 1
					show_ = 9.0
					said = "Three noises. And they're not mine, and they're not his."
					Sound.play("win" if good >= 7 else "ding")
					end(float(good) / HEARD.size(), 2.2)
				else:
					said = "Whose noise is THAT?"
					left = wait_()
					_noise()
			return
		left -= dt
		if left <= 0.0: _go(-1)

	func _noise() -> void:
		Sound.play(["hum", "step", "chime", "ding", "chime", "squeak", "munch", "rustle", "cheer"][n], -6.0, 1.0 if n != 4 else 0.9)

	func _go(i: int) -> void:
		pick_ = i
		show_ = 2.6
		if i == HEARD[n][2]:
			good += 1
			said = HEARD[n][3]
			Sound.play("good", -6.0)
		else:
			said = ("It's gone. " if i < 0 else "No. ") + ["That one was mine.", "That one was Zib's.", "That wasn't EITHER of us."][HEARD[n][2]]
			Sound.play("bonk", -6.0)
		if HEARD[n][2] == NONE: third += 1

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or show_ > 0.0: return
		for i in 3:
			if e.is_action_pressed(KEYS[i]) or e is InputEventMouseButton and Mini.pressed(e) and rect(i).has_point(mouse_at(e)):
				_go(i)
				get_viewport().set_input_as_handled()
				return

	func _draw() -> void:
		frame("WHOSE NOISE IS THAT?", "Left: yours. Right: Zib's. Up: NEITHER.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 250))
		draw_rect(r, Color("0c1a14"))
		for i in 21: draw_line(r.position + Vector2(i * 42, 0), r.position + Vector2(i * 42, 250), Color("12281e"), 2)
		for i in 7: draw_line(r.position + Vector2(0, i * 42), r.position + Vector2(840, i * 42), Color("12281e"), 2)
		var whose: int = HEARD[n][2]
		var known := show_ > 0.0
		var col: Color = [UI.GREEN, Color("8ad8e8"), UI.AMBER][whose] if known else Color("d8e0d8")
		var l := PackedVector2Array()
		for i in 211: # what it looks like on the little screen
			var x := i * 4.0
			var near := exp(-pow((x - 420.0) / 170.0, 2.0))
			l.append(r.position + Vector2(x, 82 + sin(x * (0.09 + n % 4 * 0.05) + t * 9.0) * (6.0 + 52.0 * near) * sin(x * 0.021 + n + t * 2.0)))
		draw_polyline(l, Color(col, 0.55), 3)
		var words: String = HEARD[n][0]
		middle(r.position + Vector2(420, 94), words, 44 if words.length() < 24 else 34, col, Kit.title)
		draw_rect(Rect2(r.position + Vector2(0, 160), Vector2(840, 90)), Color(0, 0, 0, 0.6))
		middle(r.position + Vector2(420, 194), HEARD[n][1], 22, UI.TEXT, Kit.bold)
		middle(r.position + Vector2(420, 230), said, 22, UI.AMBER if not known or pick_ == whose else Color("ff8a6a"), Kit.bold)
		if not known and not ended: bar(area.position + Vector2(320, 326), 240, clampf(left / wait_(), 0.0, 1.0), UI.AMBER)
		for i in 3:
			var q := rect(i)
			var on := i == pick_
			draw_rect(q, Color("d8a840") if on else Color("2a2c30")); draw_rect(q, UI.GREEN if known and i == whose else Color("fff0b0") if on else UI.LINE, false, 3)
			var a: Vector2 = q.position + Vector2(30, 29)
			var d: Vector2 = [Vector2.LEFT, Vector2.RIGHT, Vector2.UP][i]
			draw_colored_polygon(PackedVector2Array([a + d * 11, a - d * 8 + d.orthogonal() * 11, a - d * 8 - d.orthogonal() * 11]), Color("2a2008") if on else UI.TEXT)
			middle(q.position + Vector2(146, 37), NAMES[i], 24, Color("2a2008") if on else UI.TEXT, Kit.bold)
		for i in HEARD.size(): draw_circle(area.position + Vector2(660 + i * 24, 34), 7, Color("2a2c30") if i > n or i == n and not known else UI.AMBER if HEARD[i][2] == NONE else UI.DIM)


# ================================================================ nothing behind my back

class Block extends Mini:
	## There's a present on the bench behind him, with a bow on it. Whoever it's for has just walked in, and he's leaning. Lean the same way he does.
	const ASKS := [["\"What's that?\"", "\"Is that a bow?\"", "\"You're standing very wide.\"", "\"I'm not looking. I'm just leaning.\"", "\"Have you gotten taller?\"", "\"I can see a corner. It's a nice corner.\""],
		["\"Is that my... is that a box?\"", "\"You're blocking my VIEW, Zib.\"", "\"Why've you got your arms out?\"", "\"I'm just stretching. This way.\"", "\"Are you on your toes?\"", "\"There's a string. There's a string with a CURL in it.\""]]
	var zib := false # it's Zib with something to hide, and Norb who's leaning
	var to := 0 # where he's leaning: -1, 1, or 2 for over the top
	var at_ := 0.0
	var up_ := 0.0
	var me := 0.0
	var me_up := 0.0
	var hold := 1.4 # till he leans somewhere else
	var seen := 0.0
	var peek := 0.0
	var said := ""
	var turns := 0
	var mouse := Vector2.INF

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		said = "\"I just came to see if you were. Um. If there was anybody.\""

	func gone() -> float: return maxf(0.0, t - 1.0)

	func long() -> float: return 14.0 if zib else 21.0 # the second time, they both know how it goes

	func step(dt: float) -> void:
		peek = maxf(0.0, peek - dt)
		if ended or t < 1.0: return
		hold -= dt
		if hold <= 0.0:
			var was := to
			while to == was: to = [-1, 1, 2, 0][randi() % (4 if turns > 2 else 2)]
			hold = randf_range(1.5, 2.3) * Settings.by(1.25, 0.95)
			if to != 0:
				said = ASKS[int(zib)][turns % 6]
				turns += 1
			Sound.play("creak", -12.0)
		at_ = move_toward(at_, clampf(to, -1, 1) if to != 2 else 0.0, dt * Settings.by(1.5, 2.2))
		up_ = move_toward(up_, 1.0 if to == 2 else 0.0, dt * Settings.by(1.5, 2.2))
		var x := float(Input.is_action_pressed("g_right")) - float(Input.is_action_pressed("g_left"))
		var y := float(Input.is_action_pressed("g_up"))
		if mouse != Vector2.INF and x == 0.0 and y == 0.0:
			var d := mouse - area.get_center()
			if d.y < -90.0 and absf(d.x) < 150.0: y = 1.0
			elif absf(d.x) > 60.0: x = signf(d.x)
		me = move_toward(me, x, dt * 5.0)
		me_up = move_toward(me_up, y, dt * 5.0)
		if open_():
			seen += dt
			if peek <= 0.0: Sound.play("alert", -10.0)
			peek = 0.35
		if gone() >= long():
			said = "\"...Okay. It's nothing. I can see it's nothing.\""
			Sound.play("win" if seen < 3.0 else "ding")
			end(clampf(1.05 - seen * 0.09, 0.0, 1.0), 1.4)

	## Whether he can see past.
	func open_() -> bool:
		return absf(at_) > 0.55 and me * signf(at_) < 0.45 or up_ > 0.55 and me_up < 0.45

	func _input(e: InputEvent) -> void:
		if e is InputEventMouse: mouse = mouse_at(e) if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) or e is InputEventMouseButton and e.pressed else Vector2.INF

	var room: Scenery
	var gift: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 340), 256, {"dim": 0.75})
		if zib: room.wall(Color("7a6690"), 10, Color("4a3c5a")).ground(Color("6a5a7c"), 11)
		else: room.wall(Color("7c705e"), 1, Color("4a3a2c")).ground(Color("6a5444"), 1)
		room.panel(Rect2(262, -10, 316, 272), Color("a8916c"), 1, 0.08).panel(Rect2(274, -10, 292, 272), Color("1a1620"), 0, 0.1) # the door he's come in by
		if zib: for x: float in [90.0, 750.0]: room.prop("console", x, 272)
		else:
			room.prop("shelf", 110, 270)
			room.prop("coatrack", 700, 272)
			room.panel(Rect2(620, 60, 70, 90), Color("b8925e"), 0, 0.05)
		gift = Scenery.new(self, Vector2(840, 140), 114, {"clear": true, "tilt": 16.0})
		gift.m.box(gift.floor_at(420, 118) + Vector3(0, 0.02, 0), Vector3(11.6, 0.14, 1.4), Color("7a5636"), 1).box(gift.floor_at(420, 118) + Vector3(0, -0.5, 0.7), Vector3(11.6, 1.0, 0.06), Color("644428"), 1)
		var at := gift.floor_at(420, 116) + Vector3(0, 0.09, 0)
		var paper_ := Color("c83a4a") if not zib else Color("e0c890")
		gift.m.box(at + Vector3(0, 0.44, 0), Vector3(2.3, 0.88, 0.8), paper_)
		var bow := Color("f0e0a0") if not zib else Color("c86ad8")
		if not zib:
			gift.m.box(at + Vector3(0, 0.45, 0), Vector3(0.22, 0.91, 0.83), bow)
			for i in 10: if i != 4 and i != 5: gift.m.ball(at + Vector3(-1.0 + i * 0.22, 0.26 + (i % 2) * 0.36, 0.4), Vector3(0.06, 0.06, 0.02), bow)
		for x: float in [-1.0, 1.0]: gift.m.bar(at + Vector3(0, 0.92, 0), at + Vector3(x * 0.4, 1.14, 0), 0.07, bow, 0, 0, 8, 0.17).bar(at + Vector3(0, 0.92, 0), at + Vector3(x * 0.3, 0.92, 0.36), 0.05, bow)
		gift.m.ball(at + Vector3(0, 0.95, 0), Vector3.ONE * 0.11, bow)

	func _draw() -> void:
		frame("NOTHING BEHIND MY BACK", "Left, right or up: lean the way %s leans." % ("NORB" if zib else "ZIB"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 340))
		var c := r.position + Vector2(420, 0)
		if room == null: _room()
		room.show(self, r.position)
		var who := c + Vector2(at_ * 176.0, 116 - up_ * 58.0) # whoever's leaning
		Dolls.bust(self, "Norb" if zib else "Zib", who + Vector2(0, -4), 46.0, {"lids": 1.0, "clip": Rect2(r.position, Vector2(840, 314))})
		if peek > 0.0: draw_arc(who + Vector2(0, -8), 78, 0, TAU, 40, Color("ff8a6a"), 5)
		var b := c + Vector2(0, 296) # the present
		if peek > 0.0: draw_line(who + Vector2(0, 0), b, Color(1.0, 0.55, 0.4, 0.8), 5)
		gift.show(self, r.position + Vector2(0, 200))
		if zib: middle(b + Vector2(0, -8), "PIE-ZA", 26, Color("b8402a"), Kit.title)
		var m := c + Vector2(me * 196.0, 250 - me_up * 54.0) # him, from behind. He's as wide as he can manage
		var wave_ := sin(t * 7.0) * 4.0
		Dolls.bust(self, "Zib" if zib else "Norb", m + Vector2(0, -36), 37.0, {"turn": 180.0, "left": m + Vector2(-128, wave_), "right": m + Vector2(128, -wave_), "slot": "me", "clip": Rect2(r.position, Vector2(840, 336))})
		middle(Vector2(area.get_center().x, area.position.y + 436), said, 23, UI.AMBER if peek <= 0.0 else Color("ff8a6a"), Kit.bold)
		bar(area.position + Vector2(660, 26), 196, clampf(gone() / long(), 0.0, 1.0), UI.GREEN)

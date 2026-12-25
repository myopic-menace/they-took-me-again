class_name FirstGames
extends RefCounted
## SPOILERS. Small games that belong to one scene each in the first chapters of the story, and to nothing else.


static func play(which: String) -> Mini:
	match which:
		"fall": return Fall.new()
		"snack": return Snack.new()
	return Mini.new()


## Norb from the side, or the front, it's hard to tell. `foot` is where he stands and `tip` how far he's gone over.
static func norb(on: Mini, foot: Vector2, tip: float, shut := false, arms := 0.0, k := 1.25) -> void:
	on.draw_set_transform(foot, tip, Vector2.ONE * k)
	for q: float in [-1.0, 1.0]: on.draw_line(Vector2(q * 13, -30), Vector2(q * 14, 0), Color("c89a80"), 11)
	for q: float in [-1.0, 1.0]: on.draw_line(Vector2(q * 14, -1), Vector2(q * 14 - 9, 0), Color("6a4a30"), 8)
	Net.Pic._oval(on, Vector2(0, -56), Vector2(38, 34), Color("2b2a30"))
	Net.Pic._oval(on, Vector2(0, -54), Vector2(23, 27), Color("46505c"))
	for q: float in [-1.0, 1.0]: on.draw_line(Vector2(q * 31, -70), Vector2(q * (40 + arms * 18), -42 - arms * 44), Color("2b2a30"), 12)
	on.draw_circle(Vector2(0, -100), 20, Color("ecc4aa"))
	Net.Pic._oval(on, Vector2(0, -86), Vector2(16, 8), Color("6a4a2c"))
	for q: float in [-1.0, 1.0]:
		if shut: on.draw_line(Vector2(q * 8 - 5, -102), Vector2(q * 8 + 5, -102), Color("20202a"), 2.5)
		else:
			on.draw_circle(Vector2(q * 8, -102), 6, Color.WHITE)
			on.draw_circle(Vector2(q * 8 + 1, -101), 2.4, Color.BLACK)
		on.draw_circle(Vector2(q * 8, -102), 6.5, Color("20202a"), false, 2)
	Net.Pic._oval(on, Vector2(0, -114), Vector2(28, 5), Color("26242a"))
	on.draw_rect(Rect2(-15, -130, 30, 15), Color("26242a"))
	on.draw_rect(Rect2(-15, -119, 30, 4), Color("5a3a3a"))
	on.draw_set_transform(Vector2.ZERO)


# ================================================================ the trust fall

class Fall extends Mini:
	## Lean back, let go, and then the hard part: don't do anything. Whatever he presses on the way down is him grabbing the table.
	## Each round: [what it's called, how long he falls for, [[when, who, what's said]], when his nerve goes, what it says then]
	const ROUNDS := [
		["ONE: EYES OPEN", 3.2, [[0.0, "Plorb", "Right behind you."], [1.7, "Plorb", "Still right behind you."]], -1.0, ""],
		["TWO: HE MIGHT SNEEZE", 4.8, [[0.0, "Plorb", "Both arms out. Look at these arms."], [1.4, "Plorb", "Ah. AH. Aaah..."], [3.5, "Plorb", "...No. It went."]], 1.7, "HE'S GOING TO SNEEZE!  %s!  GRAB THE TABLE!"],
		["THREE: EYES SHUT", 6.8, [[0.0, "Plorb", "Both eyes, please. I can see that one."], [1.5, "Plorb", "Oh, is that where I left my pen?"], [3.0, "Norb", "(That was from over THERE. He's over THERE!)"], [5.0, "Plorb", "Mm? Yes, yes. Arms."]], 3.2, "LOOK!  %s!  JUST A QUICK LOOK!"]]
	const GRABBED := ["He grabbed the table. The table wasn't ready either.", "That was a sit. Plorb has written down \"sit\".", "He looked. Plorb was right there. Plorb looks hurt."]
	const CAUGHT := ["Caught. By somebody. On PURPOSE.", "Caught. Bless you. \"I didn't sneeze.\" \"In advance.\"", "Caught. With a pillow. That's where he went. He went for a PILLOW."]
	var n := 0
	var lean := 0.0
	var fall := -1.0 # how long he's been going, or he's still holding on
	var rest := 0.0
	var said := ""
	var good := false
	var again := false
	var went: Array = []
	var wait_ := 0.0 # how long he's been thinking about it
	var tip := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func held() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended: return
		if rest > 0.0:
			rest -= dt
			if not good: tip = move_toward(tip, 0.0, dt * 3.0)
			if rest <= 0.0:
				if not good and not again: again = true
				else:
					went.append(good)
					again = false
					if n + 1 >= ROUNDS.size():
						end(went.count(true) / float(ROUNDS.size()), 0.2)
						return
					n += 1
				said = ""
				lean = 0.0
				tip = 0.0
				fall = -1.0
				wait_ = 0.0
			return
		if fall < 0.0:
			wait_ += dt
			if held(): lean = minf(1.0, lean + dt * 0.8)
			elif lean >= 1.0 or wait_ > 14.0: # Plorb gives him a nudge, in the end
				fall = 0.0
				Sound.play("whoosh", -10.0, 0.7)
			else: lean = maxf(0.0, lean - dt * 1.2)
			tip = lean * 0.2
			return
		fall += dt
		var k := clampf(fall / float(ROUNDS[n][1]), 0.0, 1.0)
		tip = 0.2 + 0.92 * (k * 0.55 + 0.45 * k * k * k)
		if fall > 0.4 and Controls.stick().length() > 0.6: _done(false)
		elif k >= 1.0: _done(true)

	func _done(ok: bool) -> void:
		good = ok
		said = CAUGHT[n] if ok else GRABBED[n]
		rest = 2.3
		Sound.play("win" if ok else "bonk")
		if ok: poof(area.position + Vector2(560, 250), "", UI.GREEN, 14, "star")

	func _input(e: InputEvent) -> void:
		if ended or fall < 0.4 or rest > 0.0: return
		var grab := Mini.pressed(e)
		for a: String in ["g_lecture", "g_run", "g_sneak", "g_photo"]:
			if InputMap.has_action(a) and e.is_action_pressed(a): grab = true
		if not grab: return
		get_viewport().set_input_as_handled()
		_done(false)

	func _plorb(c: Vector2) -> void:
		var skin := Color("a48cc4")
		var off := fall > 0.0 and rest <= 0.0 and (n == 1 and fall > 1.4 and fall < 3.5)
		var back := -9.0 if off else 0.0
		for q: float in [-1.0, 1.0]: draw_line(c + Vector2(q * 15, -40), c + Vector2(q * 18, 0), skin.darkened(0.25), 14)
		Net.Pic._oval(self, c + Vector2(0, -88), Vector2(38, 60), skin.darkened(0.12))
		draw_colored_polygon([c + Vector2(-6, -126), c + Vector2(6, -126), c + Vector2(9, -78), c + Vector2(0, -68), c + Vector2(-9, -78)], Color("c84a42"))
		var h := c + Vector2(back, -166)
		draw_circle(h, 34, skin)
		for q: float in [-1.0, 1.0]:
			var e := h + Vector2(q * 19, -44 + absf(back) * 0.5)
			draw_line(h + Vector2(q * 12, -18), e, skin, 11)
			draw_circle(e, 16, Color("f2efe6"))
			if off: draw_line(e + Vector2(-13, 0), e + Vector2(13, 0), skin.darkened(0.4), 5)
			else: draw_circle(e + Vector2(-5, 3), 6, Color("2a221e"))
		if off: draw_circle(h + Vector2(-8, 14), 9, Color("4a2a4a"))
		else: draw_arc(h + Vector2(-6, 6), 13, 0.4, PI - 0.4, 12, Color("4a2a4a"), 4)
		var up := 26.0 if off else 0.0
		for q: float in [-124.0, -96.0]: draw_line(c + Vector2(-26, q), c + Vector2(-104 + up * 2.4, q + 28 - up * 2.0), skin, 13)
		for i in 3: draw_line(c + Vector2(-102 + up * 2.4, -84 - up * 2.0), c + Vector2(-118 + up * 2.4, -98 + i * 12 - up * 2.0), skin.lightened(0.1), 6)

	func _draw() -> void:
		var use := Controls.key("use")
		frame("EXPERIMENT 2: TRUST FALL", "Hold %s to lean back. Let go to fall. Then don't touch ANYTHING till he's got you." % use)
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("22303a"))
		for i in 6: draw_rect(Rect2(r.position + Vector2(20 + i * 138, 16), Vector2(126, 250)), Color("2a3a46"))
		draw_rect(Rect2(r.position + Vector2(0, 340), Vector2(840, 80)), Color("4a5a66"))
		draw_colored_polygon([r.position + Vector2(360, 0), r.position + Vector2(520, 0), r.position + Vector2(680, 356), r.position + Vector2(240, 356)], Color(0.8, 1.0, 0.9, 0.05))
		var foot := r.position + Vector2(330, 356)
		draw_rect(Rect2(foot + Vector2(-210, -78), Vector2(130, 14)), Color("c8d4dc")) # the table he isn't to grab
		draw_rect(Rect2(foot + Vector2(-190, -64), Vector2(12, 64)), Color("8a98a4")); draw_rect(Rect2(foot + Vector2(-112, -64), Vector2(12, 64)), Color("8a98a4"))
		_plorb(foot + Vector2(232, 0))
		var shut := n == 2 and rest <= 0.0
		var up := smoothstep(2.3, 1.9, rest) if rest > 0.0 and good else 0.0 # scooped
		if up > 0.0 and n == 2: Net.Pic._oval(self, foot + Vector2(150, -76), Vector2(44, 20) * up, Color("f0ecdc")) # the pillow
		FirstGames.norb(self, foot + Vector2(34, -70) * up, tip + up * 0.3, shut, clampf(fall * 0.4, 0.0, 1.0) if fall > 0.0 else 0.0)
		if fall < 0.0 and rest <= 0.0: draw_line(foot + Vector2(-46 + lean * 14, -60 - lean * 8), foot + Vector2(-86, -80), Color("ecc4aa"), 8) # his hand on it
		if shut and fall >= 0.0: draw_rect(r, Color(0.02, 0.02, 0.05, minf(0.97, fall * 2.4))) # they're shut
		draw_rect(r, UI.LINE, false, 2)
		text(r.position + Vector2(18, 32), ROUNDS[n][0], 22, UI.AMBER, Kit.bold)
		for i in ROUNDS.size():
			draw_circle(r.position + Vector2(760 + i * 26, 26), 9, Color("3a4650") if i >= went.size() else UI.GREEN if went[i] else Color("ff6a5a"))
		var line := ""
		var c := UI.TEXT
		if rest > 0.0:
			line = said
			c = UI.GREEN if good else Color("ff8a7a")
		elif fall < 0.0: line = "Now let GO." if lean >= 1.0 and wait_ < 5.5 else "I AM letting go. This is what it looks like when I let go." if lean >= 1.0 else "Leaning. I'm leaning." if lean > 0.05 else "Again. Everybody gets another one." if again else "One hand on the table. For the TABLE'S sake."
		else:
			for q: Array in ROUNDS[n][2]:
				if fall >= float(q[0]):
					line = "%s: %s" % [q[1], q[2]] if q[1] != "Norb" else q[2]
					c = Color("c8b0e8") if q[1] == "Plorb" else UI.TEXT
			var from := float(ROUNDS[n][3])
			if from >= 0.0 and fall > from and fall < from + 1.7: # that's his nerve talking. It isn't an instruction
				var shake := Vector2(sin(t * 61.0), cos(t * 53.0)) * 3.0
				shout(r.position + Vector2(420, 118) + shake, str(ROUNDS[n][4]) % use, 27, Color("ffb03a"), Kit.title)
		draw_rect(Rect2(r.position + Vector2(0, 378), Vector2(840, 42)), Color(0, 0, 0, 0.75))
		middle(r.position + Vector2(420, 406), line, 23, c)


# ================================================================ half a sandwich each

class Snack extends Mini:
	## He cuts, and the hand behind the curtain picks. Then the other way round. And then there's one chip left, and two people with manners.
	const V := "The curtain"
	const PUSH := [["After you.", "No, no. After YOU."], ["I couldn't POSSIBLY.", "But I had the first pick of the sandwich."], ["You're the GUEST.", "...I thought YOU were the guest."]]
	var part := 0 # the sandwich, the pickle, the chip
	var x := 0.3 # the knife, or which half
	var tall: Array = [] # how thick it is, all the way along
	var cut := -1.0
	var took := -1 # the half that went behind the curtain
	var rest := 0.0
	var said := ""
	var who := ""
	var got := 0.0
	var reach := 0.0 # how far the hand's out
	var pushes := 0
	var power := 0.0
	var rise := 0.0
	var holding := false
	var chip := 0.0 # 0 is his side, 1 is the curtain
	var to := 0.0
	var back_ := false # it's on its way home
	var halves := 0.0
	var ready_ := false

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		var lump := randf_range(0.16, 0.3) if randf() < 0.5 else randf_range(0.7, 0.84)
		for i in 40:
			var q := i / 39.0
			tall.append(0.55 + 0.45 * exp(-pow((q - lump) / 0.13, 2.0)) + 0.06 * sin(i * 0.9))
		speak("", "It's thicker at one end. They've put all the FILLING at one end.")
		rest = 0.0

	func speak(w: String, words: String) -> void:
		who = w
		said = words

	## How much of it is to the left of here.
	func share(at: float) -> float:
		var a := 0.0
		var all := 0.0
		for i in tall.size():
			all += tall[i]
			a += tall[i] * clampf(at * tall.size() - i, 0.0, 1.0)
		return a / all

	func step(dt: float) -> void:
		if ended: return
		if rest > 0.0:
			rest -= dt
			if part < 2: reach = move_toward(reach, 1.0 if rest > 1.0 else 0.0, dt * 2.6)
			if halves > 0.0: halves = minf(1.0, halves + dt * 1.6)
			if rest <= 0.0: _next()
			return
		if not held(): ready_ = true
		match part:
			0:
				x = clampf(x + Controls.stick().x * dt * 0.42, 0.04, 0.96)
			1:
				if absf(Controls.stick().x) > 0.5: x = 0.25 if Controls.stick().x < 0 else 0.75
			2:
				if chip != to:
					chip = move_toward(chip, to, dt * maxf(0.12, absf(chip - to) * 2.6))
					if chip == to: _stopped()
				elif holding:
					rise += dt * Settings.by(0.6, 0.85)
					power = pingpong(rise, 1.0)
					if not held():
						holding = false
						to = clampf(power * 1.18, 0.05, 1.1)
						Sound.play("whoosh", -14.0, 1.3)
				elif held() and ready_:
					holding = true
					rise = 0.0
				elif Controls.stick().x < -0.7: _take()

	func held() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0: return
		if e is InputEventMouseMotion and part < 2:
			var q := (mouse_at(e).x - area.position.x - 160.0) / 560.0
			x = clampf(q, 0.04, 0.96) if part == 0 else (0.25 if q < 0.5 else 0.75)
		if part < 2 and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if part == 0: _cut()
			else: _choose()

	func _cut() -> void:
		cut = x
		var a := share(x)
		took = 0 if a > 0.5 else 1
		var off := absf(a - 0.5)
		Sound.play("tick")
		if off < Settings.by(0.07, 0.045):
			got += 1.0
			speak(V, "They're the SAME. I can't tell which one to be sorry about.")
			poof(area.position + Vector2(440, 220))
		elif off < 0.14:
			got += 0.5
			speak(V, "I took the big one. I panicked. I'm so sorry. It's very good.")
		else: speak(V, "Is that... all of it? For ME? You've only got a corner!")
		rest = 3.2

	func _choose() -> void:
		var left := x < 0.5 # the small end: the knife slipped
		took = 1 if left else 0
		Sound.play("item")
		if left:
			got += 1.0
			speak(V, "That's the small one. You... you know that's the small one?")
			poof(area.position + Vector2(300, 220))
		else:
			got += 0.4
			speak(V, "Good. You should have it. I've had pickle before. Once.")
		rest = 3.2

	func _next() -> void:
		took = -1
		cut = -1.0
		reach = 0.0
		ready_ = false
		part += 1
		if part == 1:
			x = 0.75
			speak(V, "My turn to cut. Sorry. My hand does this when there's PEOPLE.")
		elif part == 2: speak("", "One chip left. The LAST chip. Nobody move.")
		else:
			end(clampf(got / 3.0, 0.0, 1.0), 0.2)
			part = 2
			halves = 1.0

	func _stopped() -> void:
		if back_:
			back_ = false
			ready_ = false
			if pushes >= PUSH.size(): _snap(false)
			return
		var ok := to > 0.78 and to < 1.0
		if ok: got += 1.0 / PUSH.size()
		Sound.play("good" if ok else "bonk", -6.0)
		speak(V, str(PUSH[pushes][1]) if ok else "OW. That's my elbow. ...After YOU." if to >= 1.0 else "It didn't reach. I'll meet it halfway. ...After YOU.")
		pushes += 1
		back_ = true
		get_tree().create_timer(1.7, false).timeout.connect(func() -> void: to = 0.0)

	func _take() -> void:
		Sound.play("item")
		_snap(true)

	## It comes to the same thing in the end.
	func _snap(mine: bool) -> void:
		halves = 0.01
		Sound.play("tick", 0.0, 0.6)
		speak(V, "No, that's fine. I'm not even hungry. (GRRRRRGL.)  ...Oh. HALF?" if mine else "It broke. We both had hold of it, and it... wait. That's TWO chips.")
		rest = 3.4

	func _hand(at: Vector2) -> void:
		var skin := Color("8ab0a0")
		draw_line(Vector2(at.x, area.position.y + 60), at, skin.darkened(0.12), 26)
		draw_circle(at, 19, skin)
		for q: float in [-1.0, 0.0, 1.0]: draw_line(at + Vector2(q * 10, 8), at + Vector2(q * 17, 40), skin, 9)

	func _draw() -> void:
		var use := Controls.key("use")
		frame("EXPERIMENT 3: SHARE A SNACK", ["Left and right, then %s to cut. You cut, they pick." % use, "They cut, you pick. Left or right, then %s." % use, "Hold %s, let go, and slide it to the curtain. Or push left and keep it." % use][mini(part, 2)])
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("5a4a3a"))
		for i in 9: draw_line(r.position + Vector2(0, 110 + i * 36), r.position + Vector2(840, 110 + i * 36), Color(0, 0, 0, 0.1), 2)
		if part == 2: _chips(r)
		else: _food(r)
		if part < 2:
			for i in 28: # the curtain
				var w := 30.0
				draw_rect(Rect2(r.position + Vector2(i * w, 0), Vector2(w, 74 + sin(i * 1.3 + t * 0.8) * 4)), Color("b04a6a").lightened(0.06 if i % 2 else 0.0).darkened(0.1 if i % 3 == 0 else 0.0))
		draw_rect(r, UI.LINE, false, 2)
		draw_rect(Rect2(r.position + Vector2(0, 366), Vector2(840, 54)), Color(0, 0, 0, 0.75))
		middle(r.position + Vector2(420, 400), said if who == "" else "\"%s\"" % said, 23, UI.TEXT if who == "" else Color("a8e0cc"))

	func _food(r: Rect2) -> void:
		var o_ := r.position + Vector2(140, 230)
		var wide := 560.0
		draw_rect(Rect2(o_ + Vector2(-40, -96), Vector2(wide + 80, 190)), Color("c89a62"))
		draw_rect(Rect2(o_ + Vector2(-40, -96), Vector2(wide + 80, 190)), Color("8a6438"), false, 4)
		var at := (cut if cut >= 0.0 else 1.0) if part == 0 else 0.3
		var apart := 0.0 if part == 0 and cut < 0.0 else 16.0
		for side in 2:
			var a := 0.0 if side == 0 else at
			var b := at if side == 0 else 1.0
			if b - a < 0.01 or took == side and rest < 1.2 and rest > 0.0: continue # it's gone
			var p := o_ + Vector2((apart if side == 1 else -apart), -reach * 26.0 if took == side and rest < 2.2 else 0.0)
			if part == 0: _sandwich(p, a, b, wide)
			else: _pickle(p, a, b, wide)
		if rest > 1.0 and took >= 0:
			var mid := (at / 2.0 if took == 0 else (1.0 + at) / 2.0) * wide
			_hand(o_ + Vector2(mid, -140 + reach * 90.0))
		if rest <= 0.0:
			if part == 0:
				var k := o_ + Vector2(x * wide, 0)
				draw_line(k + Vector2(0, -88), k + Vector2(0, 88), Color(1, 1, 1, 0.35), 2)
				draw_colored_polygon([k + Vector2(-4, -134), k + Vector2(5, -134), k + Vector2(5, -58), k + Vector2(0, -46), k + Vector2(-4, -58)], Color("e0e6ea"))
				draw_rect(Rect2(k + Vector2(-7, -180), Vector2(14, 48)), Color("3a2a20"))
			else:
				var b := Rect2(o_ + Vector2(-20, -58), Vector2(0.3 * wide + 8, 116)) if x < 0.5 else Rect2(o_ + Vector2(0.3 * wide + 12, -58), Vector2(0.7 * wide + 12, 116))
				draw_rect(b, UI.AMBER, false, 4)

	## A strip of it from a to b, between two heights that change along the way.
	func _strip(p: Vector2, a: float, b: float, wide: float, over: Callable, under: Callable, c: Color) -> void:
		var pts := PackedVector2Array()
		for i in 41: pts.append(p + Vector2(lerpf(a, b, i / 40.0) * wide, over.call(lerpf(a, b, i / 40.0))))
		for i in 41: pts.append(p + Vector2(lerpf(b, a, i / 40.0) * wide, under.call(lerpf(b, a, i / 40.0))))
		draw_colored_polygon(pts, c)

	func _sandwich(p: Vector2, a: float, b: float, wide: float) -> void:
		var fat := func(q: float) -> float: # how high the filling comes
			var k := clampf(q, 0.0, 1.0) * (tall.size() - 1)
			return lerpf(tall[int(k)], tall[mini(int(k) + 1, tall.size() - 1)], fmod(k, 1.0)) * 84.0 - 18.0
		var end_ := func(q: float) -> float: return 16.0 * pow(absf(q * 2.0 - 1.0), 10.0) # it's round at the ends
		_strip(p, a, b, wide, func(_q: float) -> float: return 26.0, func(q: float) -> float: return 58.0 - end_.call(q), Color("c08a4a"))
		_strip(p, a, b, wide, func(_q: float) -> float: return 26.0, func(_q: float) -> float: return 34.0, Color("f0d8a4"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 30.0 + sin(q * 90.0) * 5.0, Color("7ab04a"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 25.0 - fat.call(q) * 0.12, Color("e8a498"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 26.0 - fat.call(q) * 0.5, Color("d8584a"))
		_strip(p, a, b, wide, func(q: float) -> float: return 26.0 - fat.call(q), func(q: float) -> float: return 27.0 - fat.call(q) * 0.78 + sin(q * 70.0) * 3.0, Color("f0c850"))
		_strip(p, a, b, wide, func(q: float) -> float: return -8.0 - fat.call(q) + end_.call(q) * 1.4, func(q: float) -> float: return 28.0 - fat.call(q), Color("c8924e"))
		for i in 13: # the seeds
			var q := (i + 0.5) / 13.0
			if q > a and q < b: draw_circle(p + Vector2(q * wide, 4.0 - fat.call(q) + (i % 3) * 5), 2.5, Color("f6e6c0"))

	func _pickle(p: Vector2, a: float, b: float, wide: float) -> void:
		var h := func(q: float) -> float: return 44.0 * sqrt(maxf(0.0, 1.0 - pow(q * 2.0 - 1.0, 2.0))) + 0.5
		_strip(p, a, b, wide, func(q: float) -> float: return -h.call(q), func(q: float) -> float: return h.call(q), Color("6a9a3a"))
		_strip(p, a, b, wide, func(q: float) -> float: return -h.call(q) * 0.72, func(q: float) -> float: return -h.call(q) * 0.5, Color("8ab85a"))
		for i in 16:
			var q := (i + 0.7) / 17.0
			if q > a and q < b: draw_circle(p + Vector2(q * wide, h.call(q) * (0.55 if i % 2 else -0.1)), 4, Color("4a7a2a"))

	func _chips(r: Rect2) -> void:
		var from := r.position + Vector2(130, 210)
		var far := 560.0
		draw_rect(Rect2(from + Vector2(-60, -54), Vector2(far + 150, 108)), Color("6a5644"))
		draw_rect(Rect2(from + Vector2(0.78 * far, -54), Vector2(0.22 * far, 108)), Color(0.4, 0.9, 0.6, 0.16))
		for i in 7: draw_rect(Rect2(Vector2(from.x + far + 10 + i * 20, r.position.y), Vector2(20, 366)), Color("b04a6a").lightened(0.06 if i % 2 else 0.0)) # from the side
		draw_line(from + Vector2(-130, 26), from + Vector2(-66, 14), Color("ecc4aa"), 24)
		draw_circle(from + Vector2(-60, 12), 16, Color("ecc4aa"))
		var hand := from + Vector2(far + (6 if chip < 0.8 and not back_ else -10), 6)
		draw_line(hand + Vector2(60, 6), hand, Color("8ab0a0").darkened(0.12), 24)
		for q in 3: draw_line(hand, hand + Vector2(-32, -14 + q * 14), Color("8ab0a0"), 9)
		for side: float in ([0.0] if halves <= 0.0 else [-1.0, 1.0]):
			var c := from + Vector2(lerpf(chip * far, 0.0 if side < 0 else far - 40, halves) if halves > 0.0 else minf(chip, 1.02) * far, 0)
			var pts := PackedVector2Array()
			for i in 15:
				var a := i * TAU / 14.0
				var q := Vector2(cos(a) * 30, sin(a) * 24 + cos(a * 2) * 4)
				if side < 0.0: q.x = minf(q.x, sin(a * 5) * 3)
				elif side > 0.0: q.x = maxf(q.x, sin(a * 5) * 3)
				pts.append(c + q)
			draw_colored_polygon(pts, Color("f0c858"))
			draw_polyline(pts, Color("c8962e"), 3)
		if holding:
			bar(from + Vector2(-40, 96), 300, power, UI.GREEN if power * 1.18 > 0.78 and power * 1.18 < 1.0 else UI.AMBER)
		if pushes < PUSH.size() and not back_ and rest <= 0.0:
			text(from + Vector2(-60, -76), "\"%s\"" % PUSH[pushes][0], 22, UI.TEXT, Kit.hand)

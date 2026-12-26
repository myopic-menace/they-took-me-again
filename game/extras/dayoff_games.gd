class_name DayOffGames
extends RefCounted
## SPOILERS. The small games of No Further Action (dayoff.gd): five people who mustn't say anything, and what a cloud looks like.


static func play(which: String) -> Mini:
	match which:
		"line": return Line.new()
		"clouds": return Clouds.new()
		"clouds2":
			var m := Clouds.new()
			m.sky = Clouds.MORE
			m.said = "The Auditor: \"There is a good one coming. I have been SAVING it.\""
			return m
	return null


# ================================================================ nobody say anything

class Line extends Mini:
	## Five of them in a row, and every one's about to come out with something. Go to whoever's nearest to it, and press till they've got it down.
	const WHO := [["Sheriff Buckley", "SWAMP GAS!"], ["Brad", "IT'S A HOLOGRAM!"], ["Regular Steve", "THIS IS NOT AN ARM."], ["Wanda", "MORE PIE? MORE PIE?"], ["Gus", "THEY TOOK ME FOUR TIMES!"]]
	const HUSH := ["Shh. SHH.", "Think about carpet.", "Not now.", "Swallow it. SWALLOW it.", "You're doing great. Stop it."]
	const LONG := 32.0
	var at := 2
	var full := [0.1, 0.25, 0.0, 0.2, 0.05]
	var fast := [1.0, 1.0, 1.0, 1.0, 1.0]
	var out := [0.0, 0.0, 0.0, 0.0, 0.0] # it's out, for this long
	var slips := 0
	var said := "He's looking. Keep them all down."
	var pat := 0.0

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func gone() -> float: return maxf(0.0, t - 1.0)

	func seat(i: int) -> Rect2:
		return Rect2(area.position + Vector2(38 + i * 164, 132), Vector2(148, 148))

	func step(dt: float) -> void:
		pat = maxf(0.0, pat - dt)
		if ended or t < 1.0: return
		for i in 5:
			if out[i] > 0.0:
				out[i] -= dt
				continue
			full[i] += dt * fast[i] * Settings.by(0.085, 0.125) * (0.7 + gone() / LONG * 0.8)
			if full[i] >= 1.0:
				out[i] = 1.6
				full[i] = 0.0
				fast[i] = randf_range(0.7, 1.5)
				slips += 1
				said = "It's out. Somebody cough."
				Sound.play("alert", -4.0)
		if gone() >= LONG:
			said = "He's put his pen down. We did it."
			Sound.play("win" if slips < 3 else "ding")
			end(clampf(1.0 - slips * 0.17, 0.0, 1.0), 1.0)

	func _press() -> void:
		pat = 0.18
		if out[at] > 0.0: return
		if full[at] < 0.12:
			said = "\"What? I wasn't going to SAY anything.\""
			Sound.play("tick", -8.0)
			return
		full[at] = maxf(0.0, full[at] - 0.3)
		if full[at] <= 0.05: fast[at] = randf_range(0.6, 1.6)
		said = "\"%s\"" % HUSH[at]
		Sound.play("thump", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0: return
		if e.is_action_pressed("g_left"): at = maxi(0, at - 1)
		elif e.is_action_pressed("g_right"): at = mini(4, at + 1)
		elif Mini.pressed(e):
			if e is InputEventMouseButton:
				var hit := -1
				for i in 5: if seat(i).grow(10).has_point(mouse_at(e)): hit = i
				if hit < 0: return
				at = hit
			_press()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("NOBODY SAY ANYTHING", "Left and right, and %s. Get to them before they talk." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 340))
		draw_rect(r, Color("7ab0c8")); draw_rect(Rect2(r.position + Vector2(0, 200), Vector2(840, 140)), Color("9a968a"))
		draw_rect(Rect2(r.position + Vector2(200, 12), Vector2(440, 40)), Color("8a2f3a")); middle(r.position + Vector2(420, 41), "WELCOME, SIR. EVERYTHING'S FINE", 23, Color("ffe8c0"), Kit.bold)
		for i in 5:
			var q := seat(i)
			var hot: float = full[i]
			var shake := Vector2(sin(t * 50.0 + i * 2.0), cos(t * 43.0 + i)) * maxf(0.0, hot - 0.6) * 12.0
			draw_rect(q.grow(5), UI.GREEN if i == at else Color("2a2c30"))
			EverybodyGames.face(self, WHO[i][0], Rect2(q.position + shake.clampf(-5, 5), q.size))
			if hot > 0.7: draw_rect(q, Color(1, 0.2, 0.1, (hot - 0.7) * 0.9))
			draw_rect(Rect2(q.position + Vector2(0, 160), Vector2(148, 16)), Color("22262a")); draw_rect(Rect2(q.position + Vector2(0, 160), Vector2(148 * hot, 16)), Color("ff5a4a") if hot > 0.7 else Color("ffb84a") if hot > 0.4 else Color("7ddc78"))
			if i == at:
				var h := q.position + Vector2(74, 206 - (16.0 if pat > 0.0 else 0.0))
				draw_circle(h, 17, Color("ecc4aa")); draw_rect(Rect2(h + Vector2(-13, 13), Vector2(26, 32)), Color("2b2a30"))
		for i in 5:
			if out[i] <= 0.0: continue
			var words: String = WHO[i][1]
			var w := Kit.bold.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 26
			var x := clampf(seat(i).get_center().x - w / 2, r.position.x + 4, r.end.x - w - 4)
			draw_rect(Rect2(x, seat(i).position.y - 14, w, 40), Color("fffbe8")); draw_rect(Rect2(x, seat(i).position.y - 14, w, 40), Color("c8281e"), false, 3); text(Vector2(x + 13, seat(i).position.y + 15), words, 24, Color("c8281e"), Kit.bold)
		middle(Vector2(area.get_center().x, area.position.y + 432), said, 23, UI.AMBER, Kit.bold)
		text(area.position + Vector2(470, 40), "said out loud: %d" % slips, 22, UI.TEXT if slips == 0 else Color("ff8a6a"))
		bar(area.position + Vector2(676, 26), 180, gone() / LONG, UI.GREEN)


# ================================================================ what does it look like?

class Clouds extends Mini:
	## They lie back and look up. Three things it could be. He's never done this before, and he's sure it's water vapor.
	const SKY := [
		["duck", ["\"A duck.\"", "\"Water vapor.\"", "\"A filing cabinet.\""], ["The Auditor: \"...It has a beak. It has a BEAK.\"", "The Auditor: \"Correct. Next.\"  Norb: \"NO.\"", "The Auditor: \"I would like that.\"  Norb: \"It's got a beak.\""], 0],
		["hat", ["\"A fedora.\"", "\"A bowl of soup.\"", "\"A trilby.\""], ["Norb: \"We don't use that word in this yard.\"", "The Auditor: \"It is upside down. That is how you lose soup.\"", "The Auditor: \"It is the same as yours. Is it FOLLOWING you?\""], 2],
		["dish", ["\"A drum.\"", "\"A casserole.\"", "\"A class four saucer.\""], ["The Auditor: \"I have been told that before.\"", "The Auditor: \"With the lid on. ...I still have the lid.\"", "The Auditor: \"It is parked illegally. I will let it go. It is my day off.\""], 1],
		["blob", ["\"It's whatever you like.\"", "\"It's a stapler.\"", "\"...\""], ["The Auditor: \"Then it is another duck. I decide. It is a duck.\"", "The Auditor: \"It is a stapler. It is going away. ...Goodbye, stapler.\"", "The Auditor: \"...\"  Norb: \"...\"  The Auditor: \"This is nice.\""], -1]]
	## On his other days off.
	const MORE := [
		["boat", ["\"A waste.\"", "\"A sandwich.\"", "\"A boat.\""], ["The Auditor: \"THANK you.\"", "The Auditor: \"With a flag in it. For the owner.\"", "The Auditor: \"It is one of mine. It got out.\""], 2],
		["cow", ["\"A couch.\"", "\"A cow.\"", "\"EVIDENCE.\""], ["The Auditor: \"It has legs. It is coming for us very slowly.\"", "The Auditor: \"Is it lost?\"  Norb: \"No. That's just how they look.\"", "The Auditor: \"Not today.\"  Norb: \"...Not today.\""], 1],
		["dish", ["\"A lid.\"", "\"A saucer.\"", "\"...\""], ["The Auditor: \"I should be going.\"  Norb: \"You've got till midnight.\"", "The Auditor: \"Yes. That one IS a saucer. It has been there since noon.\"", "Norb: \"...He's asleep.\""], -1]]
	var sky: Array = SKY
	var n := 0
	var at := 1
	var tried := {}
	var said := "The Auditor: \"What am I looking at?\""
	var on := 0.0 # it's been seen, and it's drifting off
	var good := false

	func auto() -> void:
		end(1.0)

	func rect(i: int) -> Rect2:
		return Rect2(area.position + Vector2(34 + i * 274, 384), Vector2(262, 66))

	func step(dt: float) -> void:
		if ended or on <= 0.0: return
		on -= dt
		if on > 0.0: return
		if n >= sky.size() - 1:
			end(1.0, 0.2)
			return
		n += 1
		tried = {}
		good = false
		said = ["", "The Auditor: \"Here comes another.\"", "Norb: \"No hurry.\"  The Auditor: \"None at all.\""][n] if sky == MORE else ["", "The Auditor: \"There is another one. Who is SENDING them?\"", "Norb: \"Take your time. That's the whole point.\"", "The Auditor: \"I do not know what that one is.\"  Norb: \"Nobody does.\""][n]

	func _say(i: int) -> void:
		if tried.has(i): return
		tried[i] = true
		said = sky[n][2][i]
		good = sky[n][3] in [i, -1]
		Sound.play("chime" if good else "tick", -6.0)
		if good: on = 3.4

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8: return
		if on > 0.0:
			if Mini.pressed(e) and on < 2.6:
				on = 0.01
				get_viewport().set_input_as_handled()
			return
		if e.is_action_pressed("g_left"): at = maxi(0, at - 1)
		elif e.is_action_pressed("g_right"): at = mini(2, at + 1)
		elif Mini.pressed(e):
			if e is InputEventMouseButton:
				var hit := -1
				for i in 3: if rect(i).has_point(mouse_at(e)): hit = i
				if hit < 0: return
				at = hit
			_say(at)
		else: return
		get_viewport().set_input_as_handled()

	func _puffs(l: Array, c: Vector2, col: Color, by: Vector2) -> void:
		for q: Array in l: draw_circle(c + Vector2(q[0], q[1]) + by, q[2], col)

	func _draw() -> void:
		frame("WHAT DOES IT LOOK LIKE?", "Left and right, and %s. No hurry." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 312))
		for i in 13: draw_rect(Rect2(r.position + Vector2(0, i * 24), Vector2(840, 24)), Color("4a98d0").lerp(Color("b8e0f0"), i / 12.0).lerp(Color("6f8ea8"), 0.55 if Looker.white() else 0.0))
		for i in 3: # some others, a long way off, that aren't anything
			var fx := fposmod(i * 330.0 + t * 7.0, 760.0) + 40.0
			for k in 3: draw_circle(r.position + Vector2(fx + k * 16 - 16, 36 + i * 22), 9 + k % 2 * 4, Color(1, 1, 1, 0.35))
		var gone := (3.4 - on) * 26.0 if on > 0.0 else 0.0
		var c := r.position + Vector2(420 + sin(t * 0.4) * 14.0 + gone, 128)
		var l: Array = {
			"duck": [[-20, 26, 46], [30, 30, 48], [74, 24, 34], [104, 6, 18], [-58, -6, 24], [-70, -34, 34], [-112, -30, 11], [-126, -27, 8], [4, 8, 34]],
			"hat": [[-120, 44, 16], [-90, 46, 18], [-60, 46, 20], [-20, 46, 22], [20, 46, 22], [60, 46, 20], [90, 46, 18], [120, 44, 16], [-44, 6, 32], [-40, -28, 30], [0, 0, 40], [0, -26, 30], [44, 6, 32], [40, -28, 30]],
			"dish": [[-90, 34, 30], [-50, 40, 32], [-10, 42, 32], [30, 42, 32], [70, 38, 32], [96, 30, 26], [-126, 16, 13], [130, 14, 13], [-76, -2, 20], [-40, -8, 24], [0, -12, 26], [40, -8, 24], [76, -2, 20], [0, -46, 14]],
			"boat": [[-80, 30, 22], [-50, 40, 26], [-15, 44, 28], [20, 44, 28], [55, 40, 26], [84, 30, 22], [0, 4, 22], [-14, 8, 18], [16, 8, 18], [2, -24, 16], [2, -48, 10]],
			"cow": [[-60, 0, 34], [-20, -4, 36], [20, -2, 36], [56, 2, 32], [96, -18, 24], [116, -10, 15], [84, -40, 8], [104, -42, 8], [-64, 40, 12], [-64, 56, 12], [-34, 40, 12], [-34, 56, 12], [34, 40, 12], [34, 56, 12], [62, 40, 12], [62, 56, 12], [-94, 2, 8], [-102, 14, 7]],
			"blob": [[-60, 10, 34], [-20, -14, 40], [30, 6, 44], [70, 22, 28], [0, 30, 36], [-94, 24, 20]]}[sky[n][0]]
		var a := clampf(on / 0.8, 0.0, 1.0) if on > 0.0 else 1.0
		_puffs(l, c, Color(0.62, 0.74, 0.84, a), Vector2(4, 9))
		_puffs(l, c, Color(1, 1, 1, a), Vector2.ZERO)
		if good and sky[n][0] == "duck": draw_circle(c + Vector2(-78, -42), 4, Color(0.3, 0.4, 0.5, a)) # once you've seen it
		if good and sky[n][0] == "hat": draw_rect(Rect2(c + Vector2(-70, 20), Vector2(140, 10)), Color(0.55, 0.68, 0.8, a))
		draw_rect(Rect2(r.position + Vector2(0, 270), Vector2(840, 42)), Color("e6edf4") if Looker.white() else Color("4a8a3a"))
		for i in 42: # in the winter there's only a blade here and there that's taller than the snow
			if not Looker.white() or i % 9 == 4: draw_line(r.position + Vector2(i * 20 + 6, 272), r.position + Vector2(i * 20 + 9 + (i % 3) * 2, 260), Color("4a8a3a"), 4)
		var left := r.position + Vector2(300, 286) # the backs of two heads
		draw_circle(left, 30, Color("4a3018")); draw_rect(Rect2(left + Vector2(-48, -30), Vector2(96, 10)), Color("26242c")); draw_rect(Rect2(left + Vector2(-28, -54), Vector2(56, 28)), Color("26242c"))
		var far := r.position + Vector2(540, 262)
		draw_set_transform(far, 0.0, Vector2(0.8, 1.3)); draw_circle(Vector2.ZERO, 34, Color("6a5a8a")); draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(far + Vector2(-46, 34), Vector2(92, 16)), Color("d8b04a"))
		for q: Vector2 in [left, far]:
			for i in 5: draw_line(Vector2(q.x - 50 + i * 25, r.position.y + 290), Vector2(q.x - 50 + i * 25, r.end.y), Color("e8e0c8") if i % 2 else Color("d86a4a"), 22)
		draw_rect(Rect2(r.position + Vector2(0, 0), Vector2(840, 0)), Color.WHITE)
		middle(Vector2(area.get_center().x, area.position.y + 478), said, mini(22, int(1700.0 / maxf(1.0, said.length()))), UI.AMBER if good else UI.TEXT)
		for i in 3:
			var q := rect(i)
			var here := i == at and on <= 0.0
			draw_rect(q, Color("3a5a4a") if here else Color("22262a")); draw_rect(q, UI.GREEN if here else UI.LINE, false, 3)
			middle(q.get_center() + Vector2(0, 8), sky[n][1][i], 23, UI.DIM if tried.has(i) and not good else UI.TEXT, Kit.bold)

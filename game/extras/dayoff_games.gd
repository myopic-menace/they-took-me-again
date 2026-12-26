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

	var town: Scenery

	var shush: Scenery # his finger

	func _town() -> void:
		shush = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(0.05, -0.3, 0), Vector3(0, 0.42, 0), 0.2, Color("2b2a30"), 15, 0, 10, 0.17).ball(Vector3(0, 0.58, 0), Vector3(0.19, 0.18, 0.13), Color("ecc4aa")).bar(Vector3(-0.04, 0.66, 0.03), Vector3(-0.05, 1.0, 0.03), 0.06, Color("ecc4aa"), 0, 0, 8).bar(Vector3(0.12, 0.6, 0.08), Vector3(-0.02, 0.66, 0.13), 0.055, Color("ecc4aa"), 0, 0, 8).done()), Vector2(130, 110), {"tilt": 0.0})
		town = Scenery.new(self, Vector2(840, 340), 214, {"sky": Looker.sky(Color("7ab0c8"))})
		town.street(0.0, 2.6)
		town.panel(Rect2(200, 12, 440, 40), Color("8a2f3a"), 15, 0.8)
		for x: float in [204.0, 636.0]: town.m.bar(town.wall_at(x, 10, 0.8), town.wall_at(x, 226, 0.8), 0.04, Color("8a6a44"), 1)

	func _draw() -> void:
		frame("NOBODY SAY ANYTHING", "Left and right, and %s. Get to them before they talk." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 340))
		if town == null: _town()
		town.show(self, r.position)
		middle(r.position + Vector2(420, 41), "WELCOME, SIR. EVERYTHING'S FINE", 23, Color("ffe8c0"), Kit.bold)
		for i in 5:
			var q := seat(i)
			var hot: float = full[i]
			var shake := Vector2(sin(t * 50.0 + i * 2.0), cos(t * 43.0 + i)) * maxf(0.0, hot - 0.6) * 12.0
			if i == at: draw_rect(q.grow(5), UI.GREEN, false, 5)
			Dolls.bust(self, WHO[i][0], q.position + Vector2(74, 78) + shake.clampf(-5, 5), 30.0, {"clip": q, "gape": 1.0 if out[i] > 0.0 else maxf(0.0, hot - 0.6), "tint": Color.WHITE.lerp(Color(1.0, 0.5, 0.4), clampf((hot - 0.7) * 3.0, 0.0, 0.8))})
			draw_rect(Rect2(q.position + Vector2(0, 160), Vector2(148, 16)), Color("22262a")); draw_rect(Rect2(q.position + Vector2(0, 160), Vector2(148 * hot, 16)), Color("ff5a4a") if hot > 0.7 else Color("ffb84a") if hot > 0.4 else Color("7ddc78"))
			if i == at:
				var h := q.position + Vector2(74, 206 - (16.0 if pat > 0.0 else 0.0))
				shush.stand(self, h + Vector2(0, 50), r)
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

	func _cloud(l: Array) -> Scenery:
		var b := Kit.Mesher.new()
		for i in l.size(): b.ball(Vector3(l[i][0] / 75.0, 1.35 - l[i][1] / 75.0, (i % 3) * 0.05), Vector3(l[i][2] / 75.0, l[i][2] / 75.0, l[i][2] / 110.0), Color("ffffff"), 0, 0.22, 9, 16)
		return Scenery.alone(self, Kit.show(b.done()), Vector2(340, 230), {"tilt": 0.0})

	var hill: Scenery
	var wisp: Scenery
	var chairs: Scenery
	var clouds := {}

	func _hill() -> void:
		hill = Scenery.new(self, Vector2(840, 312), 262, {"sky": Looker.sky(Color("6ab0dc")), "tilt": 16.0})
		hill.ground(Looker.ground(Color("5a9a46")), 6, 1.6)
		for i in 8: hill.prop("pine" if i % 3 else "tree", 20 + i * 116, 248, {}, i * 40.0, 0.4)
		for i in 10 if not Looker.white() else 2: hill.prop("tuft", 30 + i * 88, 272 + (i * 13) % 24)
		wisp = _cloud([[-24, 20, 13], [-6, 14, 17], [16, 18, 14], [34, 24, 9]])
		chairs = Scenery.new(self, Vector2(840, 60), 56, {"clear": true, "tilt": 10.0})
		for x: float in [300.0, 540.0]:
			for i in 5: chairs.m.box(chairs.wall_at(x - 44 + i * 22, 36, 0.3), Vector3(0.3, 0.72, 0.06), Color("e8e0c8") if i % 2 else Color("d86a4a"), 15)
			for q: float in [-58.0, 58.0]: chairs.m.bar(chairs.wall_at(x + q, 6, 0.3), chairs.wall_at(x + q, 60, 0.3), 0.045, Color("a87848"), 1)
			chairs.m.bar(chairs.wall_at(x - 60, 10, 0.32), chairs.wall_at(x + 60, 10, 0.32), 0.045, Color("a87848"), 1)

	func _draw() -> void:
		frame("WHAT DOES IT LOOK LIKE?", "Left and right, and %s. No hurry." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 312))
		if hill == null: _hill()
		hill.show(self, r.position)
		for i in 3: # some others, a long way off, that aren't anything
			var fx := fposmod(i * 330.0 + t * 7.0, 900.0) - 30.0
			wisp.stand(self, r.position + Vector2(fx, 104 + i * 26), r, Color(1, 1, 1, 0.7))
		var gone := (3.4 - on) * 26.0 if on > 0.0 else 0.0
		var c := r.position + Vector2(420 + sin(t * 0.4) * 14.0 + gone, 104)
		var l: Array = {
			"duck": [[-20, 26, 46], [30, 30, 48], [74, 24, 34], [104, 6, 18], [-58, -6, 24], [-70, -34, 34], [-112, -30, 11], [-126, -27, 8], [4, 8, 34]],
			"hat": [[-120, 44, 16], [-90, 46, 18], [-60, 46, 20], [-20, 46, 22], [20, 46, 22], [60, 46, 20], [90, 46, 18], [120, 44, 16], [-44, 6, 32], [-40, -28, 30], [0, 0, 40], [0, -26, 30], [44, 6, 32], [40, -28, 30]],
			"dish": [[-90, 34, 30], [-50, 40, 32], [-10, 42, 32], [30, 42, 32], [70, 38, 32], [96, 30, 26], [-126, 16, 13], [130, 14, 13], [-76, -2, 20], [-40, -8, 24], [0, -12, 26], [40, -8, 24], [76, -2, 20], [0, -46, 14]],
			"boat": [[-80, 30, 22], [-50, 40, 26], [-15, 44, 28], [20, 44, 28], [55, 40, 26], [84, 30, 22], [0, 4, 22], [-14, 8, 18], [16, 8, 18], [2, -24, 16], [2, -48, 10]],
			"cow": [[-60, 0, 34], [-20, -4, 36], [20, -2, 36], [56, 2, 32], [96, -18, 24], [116, -10, 15], [84, -40, 8], [104, -42, 8], [-64, 40, 12], [-64, 56, 12], [-34, 40, 12], [-34, 56, 12], [34, 40, 12], [34, 56, 12], [62, 40, 12], [62, 56, 12], [-94, 2, 8], [-102, 14, 7]],
			"blob": [[-60, 10, 34], [-20, -14, 40], [30, 6, 44], [70, 22, 28], [0, 30, 36], [-94, 24, 20]]}[sky[n][0]]
		var a := clampf(on / 0.8, 0.0, 1.0) if on > 0.0 else 1.0
		if not clouds.has(sky[n][0]): clouds[sky[n][0]] = _cloud(l)
		(clouds[sky[n][0]] as Scenery).stand(self, c + Vector2(0, 110), r, Color(1, 1, 1, minf(a, 0.999)))
		if good and sky[n][0] == "duck": draw_circle(c + Vector2(-78, -42), 4, Color(0.3, 0.4, 0.5, a)) # once you've seen it
		if good and sky[n][0] == "hat": draw_rect(Rect2(c + Vector2(-70, 20), Vector2(140, 10)), Color(0.55, 0.68, 0.8, a))
		Dolls.bust(self, "Norb", r.position + Vector2(300, 238), 22.0, {"turn": 180.0, "nod": -0.3, "clip": r})
		Dolls.bust(self, "The Auditor", r.position + Vector2(540, 238), 22.0, {"turn": 180.0, "nod": -0.3, "clip": r})
		chairs.show(self, r.position + Vector2(0, 252))
		middle(Vector2(area.get_center().x, area.position.y + 478), said, mini(22, int(1700.0 / maxf(1.0, said.length()))), UI.AMBER if good else UI.TEXT)
		for i in 3:
			var q := rect(i)
			var here := i == at and on <= 0.0
			draw_rect(q, Color("3a5a4a") if here else Color("22262a")); draw_rect(q, UI.GREEN if here else UI.LINE, false, 3)
			middle(q.get_center() + Vector2(0, 8), sky[n][1][i], 23, UI.DIM if tried.has(i) and not good else UI.TEXT, Kit.bold)

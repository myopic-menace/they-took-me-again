class_name NeighborsDon
extends RefCounted
## An afternoon as Don, from neighbors_crossed.gd: the real one's got a tooth to see to, there's a line, and all Norb has to do is
## not explain anything.


static func play(_which := "") -> Mini:
	return Chair.new()


## He sits in for him, and he's back where he was.
static func go(g: Game) -> void:
	g.lock()
	for l: Array in [["Dot", "He's got a patient at two, though. And there's a line. He asked me if anybody could sit in."], ["Norb", "As Don?"], ["Dot", "Nobody knows what he looks like. You sit in the chair, hon. You don't EXPLAIN anything."], ["Norb", "How hard can that be?"]]:
		await g.say(l[0], l[1])
	g.hush()
	await g.ui.fade(1.0, 0.5)
	await g.ui.fade(0.0, 0.1)
	var k := await g.play(Chair.new())
	Neighbors.box()["don_chair"] = k
	g.lock()
	await g.say("Norb", "He came back at three. He asked me how it went. I said, \"Forty bucks.\" ...He shook my hand.")
	g.hush()
	g.loose()


class Chair extends Mini:
	## Two people, one thing, and three ways to answer. The first of them is the one he's dying to give, and it's coming up.
	## Who's come, what they've brought, what they say, and then for each answer: what it's called, what he says, what they say, how well it went.
	const LINE := [
		["couch", ["Gus", "Desmond"], [[0, "Sixty. Cow's only sat on it one time."], [1, "Twenty! It's for the lobby! I'd be doing it a FAVOR!"]], [
			["", "The first couch was Egyptian. It was for being BURIED on.", [[1, "...I don't want it now."], [0, "Me neither."]], 0.0],
			["\"Forty bucks.\"", "Forty bucks.", [[0, "Huh."], [1, "...That's exactly in the middle. How does he DO that?"]], 1.0],
			["Just look at the couch.", "...", [[1, "All right! Thirty! Forty! Make him STOP!"], [0, "Forty's good."]], 1.0]]],
		["canoe", ["Ranger Pip", "Kiran"], [[0, "He's had my canoe since June, Don."], [1, "She said I could, man."], [0, "I said good night."]], [
			["", "A canoe's only a hat for a lake.", [[0, "...Is he all right?"], [1, "I think that's a yes."]], 0.2],
			["\"Forty bucks.\"", "Forty bucks.", [[1, "I'd have to sell the canoe, man."], [0, "MY canoe?"]], 0.4],
			["Just look at the canoe.", "...", [[1, "...Okay. It was May."], [0, "...And I did say he could."]], 1.0]]],
		["lamp", ["Mrs. Hendershot"], [[0, "Your father told my sister to keep this lamp. That was in 1971."], [0, "She can't stand it, dear. She's been very loyal."]], [
			["", "Lamps are how they know which ROOM you're in.", [[0, "Then she'll certainly have to keep it."]], 0.2],
			["\"Forty bucks.\"", "Forty bucks.", [[0, "For that? She'd pay eighty to have it stolen."]], 0.4],
			["\"She can let it go.\"", "She can let it go.", [[0, "Oh, she'll cry. Thank you, Don."], [0, "...I'll take it, then. I've had my eye on it since 1971."]], 1.0]]],
		["", ["Dot"], [[0, "I'm on my break. I don't have a thing, Don. Everybody else brought a thing."]], [
			["", "A break used to be when the MACHINE broke.", [[0, "...Is there more?"], [0, "Go on. I've got nine minutes."]], 1.0],
			["\"Forty bucks.\"", "Forty bucks.", [[0, "To sit on a lawn?"], [0, "...Worth it."]], 0.9],
			["Pull up another chair.", "SIT. There's a chair.", [[0, "..."], [0, "Nobody ever says that, hon. They say, \"Where's the key?\""]], 1.0]]]]
	const URGE := "\"Well, actually...\""
	var at_ := 0 # who's at the front of the line
	var pick := 0
	var phase := "come" # come, talk, pick, say, answer, go
	var clock := 0.9
	var n := 0 # how much of it they've said
	var urge := 0.0
	var sum := 0.0
	var chose := 0
	var boxes: Array = []

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func now() -> Array: return LINE[at_]

	func lines() -> Array: return now()[2] if phase in ["come", "talk", "pick"] else now()[3][chose][2]

	func slow(s: String) -> float: return (1.0 + s.length() * 0.045) * Settings.by(1.25, 1.0)

	func step(dt: float) -> void:
		if ended: return
		if phase == "pick":
			urge += dt / Settings.by(16.0, 10.0)
			if urge >= 1.0: _say(0)
			return
		clock -= dt
		if clock <= 0.0: _next()

	func _next() -> void:
		match phase:
			"come":
				phase = "talk"
				n = 1
				clock = slow(lines()[0][1])
				Sound.play("pop", -9.0)
			"talk", "answer":
				if n < lines().size():
					n += 1
					clock = slow(lines()[n - 1][1])
					Sound.play("pop", -9.0)
				elif phase == "talk":
					phase = "pick"
					urge = 0.0
					pick = 0
				else:
					phase = "go"
					clock = 0.8
					if at_ == LINE.size() - 1: end(clampf(sum / LINE.size(), 0.0, 1.0), 0.5)
			"say":
				phase = "answer"
				n = 1
				clock = slow(lines()[0][1])
				var how: float = now()[3][chose][3]
				Sound.play("clue" if how > 0.8 else "bonk", -8.0)
				if how > 0.8: poof(area.position + Vector2(440, 170), "", UI.GREEN)
			"go":
				at_ += 1
				phase = "come"
				clock = 0.8
				n = 0
				Sound.play("step", -6.0)

	func _say(i: int) -> void:
		chose = i
		phase = "say"
		n = 0
		sum += now()[3][i][3]
		clock = 0.9 + now()[3][i][1].length() * 0.035
		Sound.play("pop", -5.0, 0.8)

	func _input(e: InputEvent) -> void:
		if ended: return
		var spot := -1
		if e is InputEventMouse:
			for i in boxes.size():
				if boxes[i].has_point(e.position): spot = i
		if phase != "pick":
			if (e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT) and phase in ["talk", "answer"]: # he's read it
				get_viewport().set_input_as_handled()
				clock = minf(clock, 0.0)
			return
		if spot >= 0: pick = spot
		if e.is_action_pressed("g_right") or e.is_action_pressed("g_left"):
			get_viewport().set_input_as_handled()
			pick = posmod(pick + (1 if e.is_action_pressed("g_right") else -1), 3)
		elif e.is_action_pressed("g_use") or spot >= 0 and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			_say(pick)

	func bubble(r: Rect2, words: String, c := CandleGames.PAPER, px := 21) -> void:
		draw_rect(r, c)
		draw_rect(r, Color("8a6a4a"), false, 2.0)
		draw_multiline_string(Kit.bold, r.position + Vector2(12, 26), words, HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 24, fit(Kit.bold, words, px, r.size.x - 24, r.size.y - 14), 4, CandleGames.INK)

	var yard: Scenery
	var sale := {}

	func _yard() -> void:
		yard = Scenery.new(self, Vector2(876, 330), 148, {"sky": Looker.sky(Color("9cc4d8"))})
		yard.ground(Looker.ground(Color("6a9a4e")), 6, 3.0)
		for i in 3: yard.put(Scenery.house(1.9, 0.9, [Color("c8b8a0"), Color("a8b8b0"), Color("c8a898")][i], Color("6a4a3a")), Vector3([-4.6, 1.6, 5.4][i], 0, -2.6))
		for i in 12: yard.prop("picket", 34 + i * 74, 152)
		for q: Array in [[270.0, 0.55], [610.0, 0.5]]: yard.prop("tree", q[0], 134, {}, q[0], q[1])
		var at := yard.floor_at(438, 168)
		yard.m.box(at + Vector3(0, 1.0, 0), Vector3(0.14, 2.0, 0.1), Color("8a6a4a"), 1).box(at + Vector3(0, 1.97, 0.06), Vector3(2.52, 0.56, 0.05), Color("8a3a2a")).box(at + Vector3(0, 1.97, 0.08), Vector3(2.44, 0.48, 0.05), Color("fff8e8"))
		sale.couch = yard.prop("couch", 438, 308, {"c": "a8604a"}, 0, 1.35)
		sale.couch.add_child(Kit.show(Kit.Mesher.new().ball(Vector3(0.45, 0.66, -0.18), Vector3(0.2, 0.17, 0.05), Color("5a3a2e"), 15).done())) # that's the cow's
		var b := Kit.Mesher.new()
		for x: float in [-1.0, 1.0]: b.bar(Vector3(x * 0.75, 0.1, 0), Vector3(x * 1.6, 0.62, 0), 0.2, Color("4a7a5a"), 1, 0, 8, 0.05)
		b.soft(Vector3(0, 0.3, 0), Vector3(2.5, 0.5, 0.7), 0.2, Color("4a7a5a"), 1).box(Vector3(0, 0.55, 0.3), Vector3(2.7, 0.05, 0.06), Color("c8a878"), 1).bar(Vector3(-0.8, 1.0, 0.36), Vector3(0.5, 0.2, 0.42), 0.04, Color("c8a878"), 1).box(Vector3(-0.86, 1.04, 0.36), Vector3(0.24, 0.3, 0.04), Color("c8a878"), 1)
		sale.canoe = yard.put(Kit.show(b.done()), yard.floor_at(438, 308), 0, 1.05)
		b = Kit.Mesher.new().cyl(Vector3.ZERO, 0.3, 0.28, 0.08, Color("8a6a2a")).ball(Vector3(0, 0.32, 0), Vector3(0.26, 0.26, 0.26), Color("4a9a94")).cyl(Vector3(0, 0.62, 0), 0.62, 0.34, 0.6, Color("c89ad0"), 15, 0.1, 16)
		for i in 15: b.box(Vector3(sin(i * TAU / 15) * 0.6, 0.56, cos(i * TAU / 15) * 0.6), Vector3(0.04, 0.14, 0.04), Color("e8c84a"))
		sale.lamp = yard.put(Kit.show(b.done()), yard.floor_at(438, 306))

	func _draw() -> void:
		frame("SITTING IN FOR DON", "%s to choose, %s to say it." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 330))
		if yard == null: _yard()
		for k: String in sale:
			if sale[k].visible != (k == now()[0]):
				sale[k].visible = k == now()[0]
				yard.again()
		yard.show(self, r.position)
		middle(r.position + Vector2(438, 37), "ASK DON.", 28, Color("8a3a2a"), Kit.bold)
		var sway := sin(t * 21.0) * 3.0 * urge if phase == "pick" else 0.0
		CandleGames.face(self, "Norb", Rect2(r.position + Vector2(376 + sway, 54), Vector2(124, 124)))
		draw_rect(Rect2(r.position + Vector2(376 + sway, 54), Vector2(124, 124)), Color("8a6a4a"), false, 3.0)
		if phase in ["say", "answer"]: bubble(Rect2(r.position + Vector2(300, 182), Vector2(276, 62)), now()[3][chose][1], Color("e8f0ff"), 19)
		# whoever's at the front of the line
		var who: Array = now()[1]
		var away := maxf(0.0, clock) / 0.8 * 330.0 if phase == "come" else (0.8 - clock) / 0.8 * 330.0 if phase == "go" and not ended else 0.0
		for i in who.size():
			var x := 80.0 - away if i == 0 else 670.0 + away
			var f := Rect2(r.position + Vector2(x, 40), Vector2(124, 124))
			if x < -10.0 or x > 762.0: continue
			CandleGames.face(self, who[i], f)
			draw_rect(f, Color("fff8e8"), false, 3.0)
			var words := ""
			if phase in ["talk", "pick", "answer"]:
				for l: Array in lines().slice(0, n):
					if l[0] == i: words = l[1]
			if words != "": bubble(Rect2(r.position + Vector2(12 if i == 0 else 604, 182), Vector2(260, 108)), words)
		# what Don could say
		boxes = []
		if phase in ["pick", "say"]:
			for i in 3:
				var b := Rect2(a + Vector2(14 + i * 286, 400), Vector2(280, 48))
				boxes.append(b)
				draw_rect(b, Color("22262e"))
				if i == 0: draw_rect(Rect2(b.position, Vector2(b.size.x * clampf(urge, 0.0, 1.0), b.size.y)), Color("a8602a"))
				var on := i == (pick if phase == "pick" else chose)
				draw_rect(b, UI.AMBER if on else UI.LINE, false, 3.0 if on else 1.5)
				var s: String = URGE if i == 0 else now()[3][i][0]
				middle(b.get_center() + Vector2(0, 8), s, fit(Kit.bold, s, 21, 260), UI.TEXT, Kit.bold)
			if phase == "pick" and urge > 0.55: text(a + Vector2(18, 470), "It's coming up.", 19, UI.AMBER)
		for k in LINE.size(): draw_circle(a + Vector2(401 + k * 26, 466), 7, UI.GREEN if k < at_ else UI.AMBER if k == at_ else Color("3a3f4a"))

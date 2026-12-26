class_name NeighborsJars
extends RefCounted
## The jars, all mixed up on Otto's counter, from neighbors_kept.gd. They look the same, because they are the same. They don't
## sound the same.


static func play(_which := "") -> Mini:
	return Counter.new()


## Everybody brings theirs on Sunday, and he's back where he was.
static func go(g: Game) -> void:
	g.lock()
	await g.ui.fade(1.0, 0.5)
	await g.say("Otto", "Good, you came. Everybody put him down here, and then everybody took off his lid. Now nobody knows whose is whose.")
	await g.say("Norb", "They're all Bertram.")
	await g.say("Otto", "Yes. But they want their own.")
	g.hush()
	await g.ui.fade(0.0, 0.1)
	var k := await g.play(Counter.new())
	Neighbors.box()["jar_whose"] = k
	g.lock()
	await g.say("Otto", "He was not sick. He was the only one in the room.")
	await g.say("Norb", "...I'll tell Mother he said hello.")
	g.hush()
	g.loose()


class Counter extends Mini:
	## Lean in to one, and that's the only one he hears. Each of them's got a time of his own: when he bubbles, in seconds, and how
	## long until he starts again.
	const OWN := [
		["Mrs. Hendershot", "Mine goes twice, dear. Quickly. Like somebody at the back door.", [0.0, 0.26], 2.0, "That's the lodger! He's very pleased to see me."],
		["Sheriff Buckley", "Mine's slow, son. It's one big one. And then you worry.", [0.0], 2.6, "There you are, deputy."],
		["Kiran", "Mine just goes, man. All the time. He doesn't have an off.", [0.0, 0.33, 0.66, 0.99, 1.32, 1.65], 1.98, "Hey, buddy. Did you miss me? He says yeah, yeah, yeah, yeah."],
		["Mom", "Ours starts out slow, and then he gets carried away. He reminds me of somebody.", [0.0, 0.8, 1.35, 1.7, 1.92, 2.08, 2.2], 3.6, "That's him. Watch the lid, sweetie, he's not finished."]]
	const NOT := ["That's not mine, dear. That one's got no manners.", "No, son. That one's got somewhere to be.", "That's not him, man. That's somebody's uncle.", "That's somebody else's, sweetie. Ours has more to say."]
	const FLAT := 4 # the old one
	const YOGURT := 5
	var row: Array = range(6) # who's in which jar
	var gone := {} # and who's been taken home
	var at_ := 0
	var who := 0
	var phase := "ask" # ask, right, wrong, wake
	var clock := 0.0
	var says := ""
	var wrong := 0
	var heard := 0.0 # how long he's been leaning in to this one
	var hops := [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
	var rising: Array = [] # bubbles: jar, age, how big
	var awake := false

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func _init() -> void:
		row.shuffle()
		says = OWN[0][1]

	func beats(jar: int) -> Array: return OWN[jar][2] if jar < 4 else [0.0, 0.26, 0.9] if jar == FLAT and awake else []
	func round_(jar: int) -> float: return OWN[jar][3] if jar < 4 else 2.0

	func step(dt: float) -> void:
		for i in 6: hops[i] = maxf(0.0, hops[i] - dt * 4.0)
		for b: Array in rising: b[1] += dt
		rising = rising.filter(func(b: Array) -> bool: return b[1] < 0.7)
		if ended: return
		var jar: int = row[at_]
		if phase in ["ask", "wrong"] and not gone.has(jar) or phase == "wake" and jar == FLAT: _listen(jar, dt)
		if phase == "ask": return
		clock -= dt
		if clock > 0.0: return
		match phase:
			"wrong":
				phase = "ask"
				says = OWN[who][1]
			"right":
				who += 1
				if who < OWN.size():
					phase = "ask"
					says = OWN[who][1]
				else:
					phase = "wake"
					at_ = row.find(FLAT)
					heard = -1.6
					clock = 6.4
					says = "And this one is mine. It is all right. You do not have to..."
			"wake": end(clampf(1.0 - wrong * 0.15, 0.25, 1.0), 0.4)

	## A bubble whenever it's time for one.
	func _listen(jar: int, dt: float) -> void:
		var was := heard
		heard += dt
		if phase == "wake" and was < 0.0 and heard >= 0.0:
			awake = true
			says = "...Bertram?"
		if heard < 0.0: return
		var long := round_(jar)
		for b: float in beats(jar):
			var k := floorf((heard - b) / long)
			if k >= 0.0 and floorf((was - b) / long) < k: _bubble(at_, jar)

	func _bubble(i: int, jar: int) -> void:
		var big := jar == 1
		hops[i] = 1.0
		rising.append([i, 0.0, 1.7 if big else 1.0])
		Sound.play("pop", -2.0 if big else -5.0, 0.55 if big else 0.9 + jar * 0.07)

	func _move(by: int) -> void:
		if phase == "wake": return
		at_ = posmod(at_ + by, 6)
		heard = -0.25
		Sound.play("tick", -12.0)

	func _give() -> void:
		var jar: int = row[at_]
		if gone.has(jar): return
		if jar == who:
			gone[jar] = true
			phase = "right"
			clock = 2.2 * Settings.by(1.3, 1.0)
			says = OWN[who][4]
			Sound.play("clue", -6.0)
			poof(jar_at(at_), "", UI.GREEN)
			return
		wrong += 1
		phase = "wrong"
		clock = 2.6 * Settings.by(1.3, 1.0)
		says = NOT[who]
		if jar == FLAT: says = "Not him, please. He is resting."
		if jar == YOGURT: says = "That's just yogurt."
		Sound.play("bonk", -9.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e is InputEventMouse:
			for i in 6:
				if absf(e.position.x - jar_at(i).x) < 62 and absf(e.position.y - jar_at(i).y) < 100:
					if i != at_: _move(i - at_)
					if phase == "ask" and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
						get_viewport().set_input_as_handled()
						_give()
					return
			return
		if e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
			get_viewport().set_input_as_handled()
			_move(1 if e.is_action_pressed("g_right") else -1)
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			if phase == "ask": _give()
			elif phase in ["right", "wrong"]: clock = minf(clock, 0.0) # he's read it

	func jar_at(i: int) -> Vector2: return area.position + Vector2(84 + i * 142, 296)

	func _jar(i: int) -> void:
		var jar: int = row[i]
		var c := jar_at(i)
		if gone.has(jar):
			draw_arc(c + Vector2(0, 62), 30, 0.0, TAU, 24, Color("8a6440"), 3.0) # the ring it left
			return
		var on := i == at_
		var full: float = 34.0 if jar == FLAT and not awake else 78.0 + sin(t * 1.3 + i * 2.0) * 3.0 + hops[i] * 7.0
		if on: c.y -= 8.0
		var glass := Rect2(c + Vector2(-42, -58), Vector2(84, 122))
		if solid.is_empty(): _solid()
		var foot := glass.position + Vector2(42, 119)
		var high := full / (34.0 if jar == FLAT and not awake else 80.0)
		var top := foot.y - (42.0 if jar == FLAT and not awake else 90.0) * high
		draw_rect(glass, Color(0.75, 0.9, 0.92, 0.2))
		solid.foot.stand(self, foot)
		draw_set_transform(foot, 0.0, Vector2(1.0, high))
		solid["yogurt" if jar == YOGURT else "flat" if jar == FLAT and not awake else "starter"].stand(self, Vector2.ZERO)
		draw_set_transform(Vector2.ZERO)
		if jar != YOGURT:
			for k in 5: draw_circle(Vector2(glass.position.x + 14 + (k * 29) % 58, foot.y - 9.0 - fmod(k * 23.0 + t * 3.0, maxf(full - 26.0, 6.0))), 2.0 + k % 3, Color("cdb892"))
			if hops[i] > 0.05: solid.bump.stand(self, Vector2(foot.x, top + 34.0 - 22.0 * hops[i]), Rect2(glass.position.x, top - 60.0, 84, 62))
		solid.glass.stand(self, foot)
		draw_rect(Rect2(glass.position + Vector2(9, 8), Vector2(5, 96)), Color(1, 1, 1, 0.3))
		if on: draw_rect(glass.grow_individual(5, 11, 5, 10), UI.AMBER, false, 4.0)
		for b: Array in rising:
			if b[0] != i: continue
			var k: float = b[1] / 0.7
			draw_arc(Vector2(c.x, glass.position.y + 100 - full - k * 60.0), (8.0 + k * 13.0) * b[2], 0.0, TAU, 24, Color("fff4d8", 1.0 - k), 4.0)
		if on: middle(c + Vector2(0, 92), "blup" if hops[i] > 0.25 else "...", 21, Color("fff0d0"), Kit.bold)

	## The jar, and what's in it.
	func _solid() -> void:
		for q: Array in [["starter", Color("ece0c4"), 1.15], ["flat", Color("ece0c4"), 0.46], ["yogurt", Color("f8f4f0"), 1.15]]:
			var b := Kit.Mesher.new().cyl(Vector3(0, 0.07, -0.2), 0.52, 0.52, q[2], q[1], 0, 0, 26)
			if q[0] != "yogurt": for i in 7: b.ball(Vector3((Looker.speck(i).x - 0.5) * 0.7, q[2] + 0.07, -0.2 + (Looker.speck(i).y - 0.5) * 0.6), Vector3(0.05, 0.025, 0.05) * (1.0 + i % 3 * 0.4), Color("d4c4a0"))
			solid[q[0]] = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 170), {"tilt": 22.0})
		solid.bump = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.3, 0), Vector3(0.29, 0.29, 0.29), Color("ece0c4"), 0, 0, 12, 20).done()), Vector2(130, 80), {"tilt": 22.0})
		solid.foot = Scenery.alone(self, Kit.show(Kit.Mesher.new().cyl(Vector3(0, 0, -0.2), 0.57, 0.57, 0.07, Color("a8bec2"), 0, 0, 26).done()), Vector2(130, 80), {"tilt": 22.0})
		var g := Kit.Mesher.new().cyl(Vector3(0, 1.58, -0.2), 0.6, 0.6, 0.12, Color("9ab0b4"), 0, 0, 26).cyl(Vector3(0, 1.7, -0.2), 0.52, 0.5, 0.03, Color("c4b48a"), 15, 0, 26)
		for x: float in [-0.56, 0.56]: g.bar(Vector3(x, 0.05, -0.2), Vector3(x, 1.6, -0.2), 0.02, Color("b8cdd0"))
		solid.glass = Scenery.alone(self, Kit.show(g.done()), Vector2(130, 170), {"tilt": 22.0})

	var solid := {}
	var room: Scenery

	func _draw() -> void:
		frame("WHOSE IS WHOSE?", "%s to lean in and listen, %s to hand it over." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		if room == null:
			room = Scenery.new(self, Vector2(876, 360), 268, {"tilt": 22.0})
			room.wall(Color("7a5a44"), 1).ground(Color("a8784a"), 1)
			room.panel(Rect2(724, 20, 128, 104), Color("d8c8a8"), 0, 0.06).panel(Rect2(732, 28, 112, 88), Looker.sky(Color("9ac8d8")), 0, 0.08, 0.2).panel(Rect2(785, 28, 6, 88), Color("d8c8a8"), 0, 0.1)
		room.show(self, a + Vector2(2, 58))
		var otto: bool = phase == "wake" or phase == "wrong" and row[at_] == FLAT
		var f := Rect2(a + Vector2(16, 72), Vector2(112, 112))
		CandleGames.face(self, "Otto" if otto else OWN[mini(who, 3)][0], f)
		draw_rect(f, Color("fff8e8"), false, 3.0)
		var r := Rect2(a + Vector2(142, 84), Vector2(560, 84))
		draw_rect(r, CandleGames.PAPER)
		draw_rect(r, Color("8a6a4a"), false, 2.0)
		draw_multiline_string(Kit.bold, r.position + Vector2(14, 32), says, HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 28, fit(Kit.bold, says, 24, r.size.x - 28, r.size.y - 14), 3, CandleGames.INK)
		for i in 6: _jar(i)
		for k in 4: draw_circle(a + Vector2(401 + k * 26, 446), 7, UI.GREEN if k < who or k == who and phase == "right" else UI.AMBER if k == who else Color("3a3f4a"))

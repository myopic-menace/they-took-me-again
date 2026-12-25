class_name NeighborsBulb
extends RefCounted
## A quarter turn at a time, from neighbors_silly.gd: the bulb over his stool, and three people who might look around.


static func play(_which := "") -> Mini:
	return Counter.new()


static func go(g: Game) -> void:
	await g.play(Counter.new())
	g.lock()
	await g.say("Wanda", "I've changed that bulb nine times this year, sugar. There was never a thing wrong with it.")
	await g.say("Norb", "...That's strange.")
	await g.say("Wanda", "I keep the candles under the register now. It saves me a trip.")
	await g.say("Norb", "You knew?")
	await g.say("Wanda", "He tips double on his birthday, hon. What'd you wish for?")
	await g.say("Norb", "Whipped cream.")
	await g.say("Wanda", "It's right behind you.")
	Sound.play("munch")
	g.hush()
	g.loose()


class Counter extends Mini:
	## Hold it to turn it. Whoever's about to look around says something first. If he's still turning when they do, he loses a bit.
	const LONG := 8.0 # seconds of turning, all told
	const THEM := [["Wanda", 0.17, ["More coffee?", "Now where's that pen.", "Who had the slaw?"], "Something wrong with the light, sugar?"],
		["Sheriff Buckley", 0.5, ["Say, Norbert.", "Is that rain?", "Hm."], "What've you got up there, son?"],
		["Gus", 0.83, ["Howdy.", "Yep.", "Pie's good."], "Other way."]]
	const EXCUSES := ["I'm ADMIRING it.", "I'm stretching.", "There was a moth.", "I'm checking it for wires."]
	const SONG := ["LA la la la...", "...la LA la la...", "...la la la LA, dear Norbert...", "(Second verse.)", "...and a COW, and a cow..."]
	var turned := 0.0
	var holding := false
	var who := -1 # who's next to look
	var phase := "quiet" # quiet, soon, look, dark
	var clock := 1.6
	var words := ""
	var excuse := ""
	var excuse_for := 0.0
	var caught := 0
	var seen := false # this time
	var nth := 0
	var creak := 0.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		excuse_for -= dt
		if ended: return
		clock -= dt
		if phase == "dark":
			var was := int((clock + dt) / 1.1)
			if int(clock / 1.1) != was: Sound.play("clue", -8.0)
			if clock <= 0.0: end(clampf(1.0 - caught * 0.15, 0.25, 1.0), 0.3)
			return
		holding = Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if holding and phase == "look" and not seen and clock < Settings.by(0.85, 1.0): # there's a moment to let go in
			seen = true
			caught += 1
			turned = maxf(0.0, turned - 0.9)
			excuse = EXCUSES[(caught - 1) % EXCUSES.size()]
			excuse_for = 2.0
			words = THEM[who][3]
			clock = 1.7
			Sound.play("bonk", -8.0)
		elif holding and not seen:
			turned += dt
			creak -= dt
			if creak <= 0.0:
				creak = 0.42
				Sound.play("tick", -9.0, 0.7 + turned * 0.05)
			if turned >= LONG:
				phase = "dark"
				clock = 5.4
				Sound.play("clunk", -4.0)
				return
		if clock > 0.0: return
		match phase:
			"quiet":
				who = (who + 1 + randi() % 2) % 3 if who >= 0 else 0
				words = THEM[who][2][nth % 3]
				nth += 1
				phase = "soon"
				clock = Settings.by(0.95, 0.7)
				Sound.play("pop", -10.0, 0.8)
			"soon":
				phase = "look"
				clock = 1.25
				seen = false
			"look":
				phase = "quiet"
				seen = false
				words = ""
				clock = randf_range(1.1, 2.3)

	func _draw() -> void:
		frame("A QUARTER TURN", "Hold %s to turn the bulb. Let go when somebody looks around." % Controls.key("use"))
		var a := area.position
		var dark := phase == "dark"
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 380))
		draw_rect(r, Color("2a2030") if dark else Color("a85a4a"))
		if not dark:
			draw_rect(Rect2(r.position, Vector2(876, 150)), Color("e8d8b8"))
			for i in 44: draw_rect(Rect2(r.position + Vector2(i * 20, 150 + (i % 2) * 10), Vector2(20, 10)), Color("2a2a30"))
		# the lamps over the stools
		for i in 5:
			var l := a + Vector2(90 + i * 175, 58)
			var mine := i == 2
			var k := turned / LONG if mine else 0.0
			var on := not dark and (not mine or k < 0.35 or sin(t * (18.0 + k * 20.0)) > k * 1.5 - 1.0)
			draw_line(l, l + Vector2(0, 44), Color("2a2a30"), 4.0)
			if on: draw_colored_polygon(PackedVector2Array([l + Vector2(-34, 74), l + Vector2(34, 74), l + Vector2(84, 290), l + Vector2(-84, 290)]), Color(1.0, 0.92, 0.6, 0.2))
			draw_colored_polygon(PackedVector2Array([l + Vector2(-14, 44), l + Vector2(14, 44), l + Vector2(40, 74), l + Vector2(-40, 74)]), Color("3a7a6a") if not dark else Color("1c2c2c"))
			var bulb := l + Vector2(0, 80 + k * 13.0)
			if mine: draw_rect(Rect2(bulb + Vector2(-6, -14), Vector2(12, 12)), Color("b8b8c0"))
			draw_circle(bulb, 13.0, Color("fff0b0") if on else Color("8a8478"))
			if mine and not dark:
				draw_arc(bulb, 24.0, -PI / 2, -PI / 2 + TAU * k, 40, UI.GREEN, 6.0)
				draw_line(bulb, bulb + Vector2.from_angle(turned * 2.4) * 11.0, Color("8a6a3a"), 3.0)
				if holding and not seen: draw_arc(bulb, 32.0, turned * 3.0, turned * 3.0 + 1.6, 12, Color("fff8e8"), 3.0)
		# whoever's in
		for i in 3:
			var c := a + Vector2(880 * THEM[i][1], 268)
			var f := Rect2(c + Vector2(-52, -52), Vector2(104, 104))
			var up := who == i and phase in ["soon", "look"]
			var tint := Color(0.36, 0.32, 0.5) if dark else Color.WHITE if up and phase == "look" else Color(0.72, 0.7, 0.72)
			if up: f = f.grow(8.0)
			CandleGames.face(self, THEM[i][0], f, tint)
			draw_rect(f, Color("e85a4a") if up and phase == "look" else UI.AMBER if up else Color("6a5a50"), false, 5.0 if up else 3.0)
			if up and words != "":
				var w := Kit.bold.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x + 24
				var b := Rect2(Vector2(clampf(c.x - w / 2, a.x + 8, a.x + 872 - w), f.end.y + 6), Vector2(w, 34))
				draw_rect(b, CandleGames.PAPER)
				middle(b.position + Vector2(w / 2, 25), words, 21, CandleGames.INK, Kit.bold)
		draw_rect(Rect2(a + Vector2(2, 382), Vector2(876, 56)), Color("3a2a34") if dark else Color("d8dce0"))
		draw_rect(Rect2(a + Vector2(2, 382), Vector2(876, 7)), Color("5a4450") if dark else Color("f8fafc"))
		if dark:
			var c := a + Vector2(440, 372)
			for k in 4: draw_circle(c - Vector2(0, 40), 150.0 - k * 34.0, Color(1.0, 0.75, 0.35, 0.09))
			draw_colored_polygon(PackedVector2Array([c + Vector2(-46, 24), c + Vector2(46, 24), c + Vector2(0, -6)]), Color("d8a05a"))
			draw_rect(Rect2(c + Vector2(-4, -36), Vector2(8, 32)), Color("f0a0b8"))
			draw_circle(c + Vector2(sin(t * 7.0) * 1.5, -44), 8.0, Color("ffb040"))
			draw_circle(c + Vector2(sin(t * 7.0) * 1.5, -42), 4.5, Color("fff4c0"))
			var line: String = SONG[clampi(int((5.4 - clock) / 1.08), 0, SONG.size() - 1)]
			middle(a + Vector2(440, 196), line, 30, Color("ffe8b0"), Kit.bold)
		elif excuse_for > 0.0: middle(a + Vector2(440, 414), "\"%s\"" % excuse, 26, Color("8a3a2a"), Kit.bold)

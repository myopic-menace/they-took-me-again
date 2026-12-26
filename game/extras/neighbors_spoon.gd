class_name NeighborsSpoon
extends RefCounted
## The Spoon Man's rounds, from neighbors_crossed.gd: a long coat, four windows, and a voice that isn't Norb's.


static func play(_which := "") -> Mini:
	return Rounds.new()


## He goes out at night, does all four, and comes back to where he was.
static func go(g: Game) -> void:
	g.lock()
	await g.ui.fade(1.0, 0.5)
	await g.ui.fade(0.0, 0.1)
	var k := await g.play(Rounds.new())
	Neighbors.box()["spoon_voice"] = k
	g.lock()
	await g.say("Norb", "Kiran knew. He knew the whole time. ...The rest of them never suspected a thing.")
	g.hush()
	g.loose()


class Rounds extends Mini:
	## Hold it to go deeper, let go and he's himself again. The words only come out while the voice is somebody else's.
	const HOUSES := [
		["Sheriff Buckley", "5a5048", [["GOOD EVENING. I AM THE SPOON MAN.", "I knew you'd come. Do I bring a coat?"], ["NOBODY IS GOING ANYWHERE. THERE IS AN AMNESTY.", "...Is that a kind of soup?"], ["BRING THE SPOON TO THE DINER. THURSDAY. SIT DOWN. HAVE A COFFEE.", "Is there pie?"]]],
		["Mrs. Hendershot", "6a5a6a", [["I HAVE COME ABOUT A SPOON.", "You're late, dear. I expected you in April."], ["WE HAVE BEEN VERY BUSY. THERE IS ONLY ME.", "Would you like to hear me play?"], ["THURSDAY. THE DINER. BRING THE PIANO, IF YOU HAVE TO.", "\"10:52. Spoon Man. Lovely manners.\""]]],
		["Ms. Quill", "4a5a4a", [["YOU HAVE SOMETHING THAT IS NOT YOURS.", "I have it here. What is the fine?"], ["ONE COFFEE. ON THURSDAY. AT THE DINER.", "That's extremely lenient."], ["IT IS YOUR FIRST SPOON.", "...Might I have a receipt?"]]],
		["Kiran", "4a4a66", [["I HAVE COME FOR THE SPOONS.", "Oh, hey, man. Cool hat."], ["IT IS NOT A HAT. IT IS THE NIGHT.", "It's a good night. Is it felt?"], ["THURSDAY. THE DINER. BRING ALL NINE.", "Cool. See you there, Norb."]]]]
	const COVER := ["NO. HE IS IN BED.", "NO. HE IS MUCH TALLER.", "WHO IS NORBERT? HE SOUNDS CLEVER.", "NO. I ATE HIM. ...NO. I DID NOT."]
	var house := 0
	var line := 0
	var typed := 0.0
	var voice := 0.7
	var vel := 0.0
	var doubt := 0.0
	var phase := "come" # come, say, answer, slip, go
	var clock := 1.3
	var slips := 0
	var deep := false

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func mid() -> float: return 0.36 + sin(t * (0.5 + house * 0.16)) * (0.05 + house * 0.035)

	func half() -> float: return Settings.by(0.19, 0.13) - house * 0.008

	func words() -> Array: return HOUSES[house][2][line]

	func good() -> bool: return absf(voice - mid()) < half()

	func step(dt: float) -> void:
		if ended: return
		deep = Input.is_action_pressed("g_use") or Input.is_action_pressed("g_down") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		vel = lerpf(vel, -0.62 if deep else 0.5, minf(1.0, dt * 5.0))
		voice = clampf(voice + vel * dt, 0.0, 1.0)
		if phase != "say":
			clock -= dt
			if clock <= 0.0: _next()
			return
		if good():
			typed += dt * 24.0
			doubt = maxf(0.0, doubt - dt * 0.5)
			if typed >= words()[0].length():
				phase = "answer"
				clock = 1.1 + words()[1].length() * 0.035
				Sound.play("pop", -8.0)
		else:
			doubt += dt * (0.62 if voice > mid() else 0.3)
			if doubt >= 1.0:
				phase = "slip"
				clock = 2.6
				doubt = 0.0
				slips += 1
				Sound.play("bonk", -6.0)

	func _next() -> void:
		match phase:
			"come", "slip":
				phase = "say"
				Sound.play("bassnote", -9.0, 0.8)
			"answer":
				line += 1
				typed = 0.0
				if line < 3:
					phase = "say"
					Sound.play("bassnote", -9.0, 0.8 + line * 0.06)
					return
				line = 2
				if house == HOUSES.size() - 1:
					end(clampf(1.0 - slips * 0.12, 0.2, 1.0), 0.6)
					return
				phase = "go"
				clock = 1.5
				Sound.play("clunk" if house == 0 else "step", -6.0)
			"go":
				house += 1
				line = 0
				typed = 0.0
				phase = "come"
				clock = 1.2
				Sound.play("thump", -4.0)

	var places: Array[Scenery] = []
	var him := {}
	var bin_: Scenery

	func _place(c: Color) -> void:
		var s := Scenery.new(self, Vector2(876, 372), 304, {"sky": Color("10142a"), "night": true, "dim": 0.75})
		s.ground(Color("3a5a40") if not Looker.white() else Color("8a98b0"), 6, 8.0)
		for i in 7: s.prop("pine", 10 + i * 72, 290 - (i * 7) % 12, {}, i * 50.0, 0.5 + (i % 3) * 0.08)
		s.m.ball(s.far_at(170, 160, 7.5), Vector3(0.32, 0.32, 0.05), Color("e8e4c8"), 0, 1.4)
		s.m.box(s.wall_at(673, 150, 0.2) - Vector3(0, 0, 0.3), Vector3(5.42, 4.9, 1.0), c.lightened(0.25), 9)
		s.panel(Rect2(565, 103, 194, 194), Color("e8e0d0"), 0, 0.46).panel(Rect2(574, 112, 176, 176), Color("ffdf9a"), 0, 0.48, 0.9).panel(Rect2(556, 294, 212, 14), Color("e8e0d0"), 0, 0.6)
		for i in 4: s.prop("bush", 500 + i * 110, 350, {}, i * 60.0, 0.7)
		places.append(s)
		if bin_ == null: bin_ = Scenery.alone(self, Kit.prop("bin"), Vector2(130, 90), {"night": true})

	func _draw() -> void:
		frame("THE SPOON MAN", "Hold %s to go deeper. Let go, and you sound like you." % Controls.key("use"))
		var a := area.position
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 372))
		if him.is_empty(): him = Dolls.him_without(["print"]).merged({"top": "3a3c48", "dress": "32343f"}, true)
		if places.is_empty(): for q_: Array in HOUSES: _place(Color(q_[1]))
		places[house].show(self, r.position)
		for i in 26: draw_circle(r.position + Vector2(Looker.speck(i).x * 400.0 + 60, Looker.speck(i).y * 170.0 + 8), 1.4, Color(1, 1, 1, 0.25 + 0.2 * sin(t * 2.0 + i)))
		var q: Array = HOUSES[house]
		var win := Rect2(r.position + Vector2(574, 112), Vector2(176, 176))
		Dolls.bust(self, q[0], win.position + Vector2(88, 84), 32.0, {"face": -0.6, "clip": win, "talk": phase == "answer", "gaze": Vector2(-0.4, 0)})
		draw_line(win.position + Vector2(0, 88), win.position + Vector2(176, 88), Color(0.91, 0.88, 0.82, 0.4), 4)
		# the man himself
		var x := 352.0
		if phase == "come": x -= maxf(0.0, clock) * 190.0
		elif phase == "go": x -= (1.5 - clock) * 190.0
		var f := r.position + Vector2(x, 318 - absf(sin(t * 9.0)) * (5.0 if phase in ["come", "go"] else 0.0))
		Dolls.draw(self, him, f, 1.42, {"face": 1.0, "right": f + Vector2(68, -108)})
		draw_colored_polygon(PackedVector2Array([f + Vector2(-20, -166), f + Vector2(30, -164), f + Vector2(28, -142), f + Vector2(-22, -140)]), Color("6a2a38")) # and a scarf, up to here
		draw_colored_polygon(PackedVector2Array([f + Vector2(-22, -148), f + Vector2(-8, -148), f + Vector2(-14 + sin(t * 3.0) * 3.0, -92), f + Vector2(-28 + sin(t * 3.0) * 3.0, -92)]), Color("5a2430"))
		draw_line(f + Vector2(66, -104), f + Vector2(74, -132), Color("d8dce4"), 5.0) # he's brought his own
		draw_circle(f + Vector2(76, -138), 8, Color("d8dce4"))
		for k in 2: # the Sheriff's trash cans
			if house == 0:
				draw_set_transform(r.position + Vector2(164 + k * 48, 322), PI / 2.0 if phase == "go" else 0.0)
				bin_.stand(self, Vector2(0, 12 if phase == "go" else 0))
				draw_set_transform(Vector2.ZERO)
		# how he sounds
		var v := Rect2(r.position + Vector2(22, 44), Vector2(30, 262))
		draw_rect(v.grow(3), Color(0, 0, 0, 0.7))
		draw_rect(v, Color("2a2e38"))
		var top := v.end.y - (mid() + half()) * v.size.y
		draw_rect(Rect2(v.position.x, top, 30, half() * 2.0 * v.size.y), Color("2f8a5a") if good() else Color("2a5a42"))
		var y := v.end.y - voice * v.size.y
		draw_colored_polygon(PackedVector2Array([Vector2(v.end.x + 2, y), Vector2(v.end.x + 18, y - 9), Vector2(v.end.x + 18, y + 9)]), Color.WHITE)
		draw_rect(Rect2(v.position.x, y - 2, 30, 4), Color.WHITE)
		text(v.position + Vector2(-6, -10), "NORB", 19, UI.AMBER, Kit.bold)
		draw_rect(Rect2(v.position + Vector2(-12, 268), Vector2(92 if not Settings.large else 122, 24)), Color(0, 0, 0, 0.6))
		text(v.position + Vector2(-6, 286), "TOO DEEP", 19, UI.TEXT, Kit.bold)
		# what's said
		var his := ""
		var c := Color("dfe6ff")
		if phase == "say": his = words()[0].substr(0, int(typed)) + ("" if good() else "...ahem" if voice > mid() else "...hrrk")
		elif phase == "slip": his = COVER[(slips - 1) % COVER.size()] if clock < 1.5 else ""
		elif phase == "answer": his = words()[0]
		if his != "":
			var b := Rect2(r.position + Vector2(92, 14), Vector2(368, 80))
			draw_rect(b, Color(0.03, 0.03, 0.06, 0.9))
			draw_rect(b, Color("5a2430"), false, 2.0)
			draw_colored_polygon(PackedVector2Array([b.position + Vector2(236, 79), b.position + Vector2(266, 79), b.position + Vector2(258, 96)]), Color("5a2430"))
			draw_multiline_string(Kit.bold, b.position + Vector2(14, 32), his, HORIZONTAL_ALIGNMENT_LEFT, 342, fit(Kit.bold, his, 23, 342, 66), 3, c)
		var hers: String = words()[1] if phase == "answer" else "...Norbert?" if phase == "slip" else ""
		if hers != "":
			var b := Rect2(r.position + Vector2(490, 14), Vector2(372, 76))
			draw_rect(b, CandleGames.PAPER)
			draw_colored_polygon(PackedVector2Array([b.position + Vector2(150, 75), b.position + Vector2(186, 75), b.position + Vector2(168, 94)]), CandleGames.PAPER)
			draw_multiline_string(Kit.bold, b.position + Vector2(16, 32), hers, HORIZONTAL_ALIGNMENT_LEFT, 342, fit(Kit.bold, hers, 23, 342, 62), 2, CandleGames.INK)
		if doubt > 0.02 and phase == "say":
			draw_rect(Rect2(r.position + Vector2(566, 328), Vector2(296, 32)), Color(0, 0, 0, 0.7))
			text(r.position + Vector2(574, 350), "They're listening...", 20, UI.AMBER)
			bar(r.position + Vector2(724, 336), 130, doubt, Color("d8604a"))
		for k in HOUSES.size(): draw_circle(a + Vector2(400 + k * 26, 452), 7, UI.GREEN if k < house else UI.AMBER if k == house else Color("3a3f4a"))

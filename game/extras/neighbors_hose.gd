class_name NeighborsHose
extends RefCounted
## Four sunny days, from neighbors_crossed.gd: the man in the green car only waves when his windshield's wet. So Norb's in the hedge, with a hose.


static func play(_which := "") -> Mini:
	return Sunny.new()


static func go(g: Game) -> void:
	g.lock()
	await g.say("Norb", "Then it was sunny. For four days. Nobody got waved at. Kiran stopped singing. ...There's a hose behind our hedge.")
	g.hush()
	await g.ui.fade(1.0, 0.5)
	await g.ui.fade(0.0, 0.1)
	var k := await g.play(Sunny.new())
	Neighbors.box()["wave_hose"] = k
	g.lock()
	await g.say("Norb", "It rained on Friday. I put the hose back. I've never been so glad to see a cloud.")
	g.hush()
	g.loose()


class Sunny extends Mini:
	## A press is a squirt. It takes a moment to get there, he wipes it off, and it looks like a wave to whoever he's going past.
	const DAYS := [ # who's out, where they stand, how fast he's going
		["MONDAY. SUNNY.", 138.0, [["Kiran", 330.0, "Hey! Uncle!", "...Oh."], ["Dot", 640.0, "Put it on the account!", "He owes me for a wiper."]]],
		["TUESDAY. SUNNIER.", 156.0, [["Mrs. Hendershot", 230.0, "8:02. WAVED.", "I see. Like that, is it."], ["Sheriff Buckley", 470.0, "That's my DEPUTY!", "...Is he mad at me?"], ["Mom", 720.0, "Yoo hoo!", "Poor man. He's tired."]]],
		["WEDNESDAY. NOT ONE CLOUD.", 178.0, [["Kiran", 200.0, "Looking good, man!", "Was it something I sang?"], ["Regular Steve", 440.0, "I AM WAVING BACK. WITH ONE.", "HE IS SAVING HIS ARM."], ["Mrs. Hendershot", 680.0, "And a very good morning!", "\"8:03. Nothing.\""]]],
		["THURSDAY. THE WHOLE STREET'S OUT.", 172.0, [["Sheriff Buckley", 160.0, "Carry on, son!", "I'll hold off on the medal."], ["Dot", 350.0, "...Hi.", "Fine."], ["Mom", 545.0, "Drive safe, hon!", "He'll have his reasons."], ["Kiran", 735.0, "He's the BEST!", "He's got other nephews."]]]]
	const EMPTY := ["He's waving at a mailbox.", "That was a tree.", "He's washed his WHOLE arm. For nobody."]
	const FAR := 62.0
	var day := 0
	var x := -150.0
	var shots: Array = [] # how long till each squirt lands
	var ready_in := 0.0
	var arm := 0.0 # how long he goes on wiping
	var did: Array = [] # who's been waved at today: 1, or -1 once he's gone by
	var hits := 0
	var all := 0
	var rest := 1.6
	var hit_one := true
	var aside := ""
	var aside_for := 0.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func begin() -> void:
		for d: Array in DAYS: all += d[2].size()
		_morning()

	func _morning() -> void:
		x = -150.0
		shots.clear()
		arm = 0.0
		hit_one = true
		did = DAYS[day][2].map(func(_q: Array) -> int: return 0)

	func step(dt: float) -> void:
		if ended: return
		aside_for -= dt
		ready_in -= dt
		if rest > 0.0:
			rest -= dt
			return
		x += DAYS[day][1] * Settings.by(0.85, 1.0) * dt
		for i in range(shots.size() - 1, -1, -1):
			shots[i] -= dt
			if shots[i] <= 0.0:
				shots.remove_at(i)
				if x < -40.0 or x > 900.0: continue
				arm = Settings.by(1.35, 1.05)
				hit_one = false
				Sound.play("splash", -10.0)
		if arm > 0.0:
			arm -= dt
			for i in did.size():
				if did[i] == 0 and absf(DAYS[day][2][i][1] - x) < FAR:
					did[i] = 1
					hits += 1
					hit_one = true
					Sound.play("pop", -5.0, 1.0 + 0.08 * i)
					poof(area.position + Vector2(DAYS[day][2][i][1], 190), "", UI.GREEN, 8)
			if arm <= 0.0 and not hit_one:
				aside = EMPTY[(day + int(x)) % EMPTY.size()]
				aside_for = 1.8
		for i in did.size():
			if did[i] == 0 and x > DAYS[day][2][i][1] + FAR + 6.0:
				did[i] = -1
				Sound.play("bonk", -12.0)
		if x > 1010.0:
			if day == DAYS.size() - 1:
				end(clampf(float(hits) / all, 0.0, 1.0), 0.5)
				return
			day += 1
			rest = 1.5
			_morning()

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0 or ready_in > 0.0: return
		if e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			shots.append(0.3)
			ready_in = 0.75
			Sound.play("whoosh", -8.0, 1.3)

	func _draw() -> void:
		frame("FOUR SUNNY DAYS", "%s squirts his windshield. Make him wipe it at somebody: that's a wave." % Controls.key("use"))
		var a := area.position
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 380))
		draw_rect(r, Color("8accec"))
		draw_circle(r.position + Vector2(800, 46), 26 + day * 4 + sin(t * 2.0) * 2.0, Color("ffe07a"))
		draw_rect(Rect2(r.position + Vector2(0, 150), Vector2(876, 90)), Looker.ground(Color("6a9a4e")))
		for i in 4: # the houses
			var h := Rect2(r.position + Vector2(20 + i * 222, 64), Vector2(170, 104))
			var c: Color = [Color("c8a888"), Color("a8b8a0"), Color("b8a0b0"), Color("d0c090")][i]
			draw_rect(h, c)
			draw_colored_polygon(PackedVector2Array([h.position + Vector2(-10, 0), h.position + Vector2(85, -40), h.position + Vector2(180, 0)]), c.darkened(0.45))
			draw_rect(Rect2(h.position + Vector2(18, 26), Vector2(34, 34)), Color("5a7a8a"))
			draw_rect(Rect2(h.position + Vector2(118, 26), Vector2(34, 34)), Color("5a7a8a"))
			draw_rect(Rect2(h.position + Vector2(70, 40), Vector2(30, 64)), c.darkened(0.6))
		draw_rect(Rect2(r.position + Vector2(0, 236), Vector2(876, 14)), Color("b8b4a8"))
		draw_rect(Rect2(r.position + Vector2(0, 250), Vector2(876, 96)), Color("4a4c54"))
		for i in 11: draw_rect(Rect2(r.position + Vector2(i * 78 + 20, 296), Vector2(38, 5)), Color("e0c860"))
		# whoever's out
		var them: Array = DAYS[day][2]
		for i in them.size():
			var f := Rect2(r.position + Vector2(them[i][1] - 38, 146), Vector2(76, 76))
			if did[i] == 1: f.position.y -= absf(sin(t * 9.0)) * 5.0
			draw_rect(Rect2(f.position + Vector2(33, 76), Vector2(10, 18)), Color("6a4e34"))
			CandleGames.face(self, them[i][0], f, Color.WHITE if did[i] >= 0 else Color(0.62, 0.62, 0.7))
			draw_rect(f, UI.GREEN if did[i] == 1 else Color("fff8e8"), false, 3.0)
		for i in them.size():
			if did[i] == 0 or x - them[i][1] > 330.0: continue
			var s: String = them[i][2] if did[i] == 1 else them[i][3]
			var w := Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x + 20
			var b := Rect2(r.position + Vector2(clampf(them[i][1] - w / 2, 6, 870 - w), 100), Vector2(w, 32))
			draw_rect(b, CandleGames.PAPER if did[i] == 1 else Color("d8d8e0"))
			draw_string(Kit.bold, b.position + Vector2(10, 23), s, HORIZONTAL_ALIGNMENT_LEFT, w - 14, fit(Kit.bold, s, 19, w - 16), CandleGames.INK)
		_car(r.position + Vector2(x, 322))
		# a hedge, with somebody in it
		draw_rect(Rect2(r.position + Vector2(0, 346), Vector2(876, 34)), Color("2f5a34"))
		for i in 21: draw_circle(r.position + Vector2(33 + i * 40.5, 362), 20 + (i * 7) % 9, Color("2f5a34").lightened(0.05 * (i % 3)))
		draw_rect(Rect2(r.position + Vector2(0, 380), Vector2(876, 14)), Color("121416"))
		var nose := r.position + Vector2(438, 344)
		draw_line(nose + Vector2(-20, 26), nose, Color("4a8a4a"), 9)
		draw_line(nose, nose + Vector2(5, -8), Color("d8b050"), 9)
		draw_rect(Rect2(nose + Vector2(-76, 2), Vector2(46, 6)), Color("1c1c22")) # that's a hat
		draw_rect(Rect2(nose + Vector2(-65, -7), Vector2(24, 10)), Color("1c1c22"))
		for sx: float in [-62.0, -47.0]: draw_circle(nose + Vector2(sx, 14), 3.0, Color.WHITE)
		for s: float in shots:
			var k := clampf(1.0 - s / 0.3, 0.0, 1.0)
			var to := r.position + Vector2(x + 34 + DAYS[day][1] * s, 262)
			for j in 9:
				var q := k * (0.5 + j * 0.0625)
				draw_circle(nose.lerp(to, q) - Vector2(0, sin(q * PI) * 60.0), 3.0 + j * 0.4, Color("c8ecff"))
		text(a + Vector2(18, 470), DAYS[day][0], 21, UI.AMBER, Kit.bold)
		if aside_for > 0.0: middle(a + Vector2(520, 470), aside, 20, UI.TEXT)
		text(a + Vector2(754, 470), "%d waves" % hits, 21, UI.GREEN, Kit.bold)

	func _car(at: Vector2) -> void:
		var c := Color("3f8a52")
		var hop := sin(t * 14.0) * 1.0 if rest <= 0.0 else 0.0
		at.y += hop
		draw_colored_polygon(PackedVector2Array([at + Vector2(-44, -40), at + Vector2(-30, -76), at + Vector2(18, -76), at + Vector2(44, -40)]), c.darkened(0.1))
		draw_colored_polygon(PackedVector2Array([at + Vector2(-36, -42), at + Vector2(-26, -70), at + Vector2(-6, -70), at + Vector2(-6, -42)]), Color("bfe0e8"))
		draw_colored_polygon(PackedVector2Array([at + Vector2(0, -42), at + Vector2(0, -70), at + Vector2(15, -70), at + Vector2(35, -42)]), Color("bfe0e8"))
		draw_circle(at + Vector2(8, -54), 9, Color("e8bc9c")) # him
		draw_arc(at + Vector2(8, -57), 9, PI, TAU, 10, Color("5a4030"), 4.0)
		draw_rect(Rect2(at + Vector2(-78, -42), Vector2(156, 30)), c)
		draw_rect(Rect2(at + Vector2(66, -36), Vector2(12, 9)), Color("ffe8b0"))
		for wx: float in [-46.0, 46.0]:
			draw_circle(at + Vector2(wx, -10), 16, Color("1c1c22"))
			draw_circle(at + Vector2(wx, -10), 7, Color("c8ccd4"))
		if arm > 0.0:
			for i in 5: draw_circle(at + Vector2(34 + (i * 17) % 22, -66 + (i * 11) % 24), 2.5, Color("d8f2ff"))
			var up := at + Vector2(34 + sin(t * 17.0) * 17.0, -98)
			draw_line(at + Vector2(12, -50), at + Vector2(30, -72), Color("d8604a"), 9.0)
			draw_line(at + Vector2(30, -72), up, Color("d8604a"), 9.0)
			draw_circle(up, 7, Color("e8bc9c"))

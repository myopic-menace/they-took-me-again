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
	var dry := 0 # squirts that nobody drove into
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
				dry += 1
				aside = EMPTY[(day + int(x)) % EMPTY.size()]
				aside_for = 1.8
		for i in did.size():
			if did[i] == 0 and x > DAYS[day][2][i][1] + FAR + 6.0:
				did[i] = -1
				Sound.play("bonk", -12.0)
		if x > 1010.0:
			if day == DAYS.size() - 1:
				end(clampf(float(hits) / all - maxf(0.0, dry - 3.0) * 0.06, 0.0, 1.0), 0.5)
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

	const HIM := {"skin": "e8bc9c", "hair": "5a4030", "hair_style": "short", "top": "d8604a"}
	var street: Scenery
	var hedge: Scenery
	var car: Scenery

	func _street() -> void:
		street = Scenery.new(self, Vector2(876, 380), 158, {"sky": Looker.sky(Color("8accec")), "tilt": 24.0})
		street.homes()
		street.m.box(street.floor_at(438, 243) + Vector3(0, 0.03, 0), Vector3(12.2, 0.08, 0.5), Looker.ground(Color("b8b4a8"), 0.7), 13)
		street.m.box(street.floor_at(438, 316) + Vector3(0, 0.02, 0), Vector3(12.2, 0.04, 4.3), Looker.ground(Color("55575f"), 0.5), 7)
		for i in 11: street.m.box(street.floor_at(39 + i * 78, 298) + Vector3(0, 0.05, 0), Vector3(0.5, 0.02, 0.14), Color("e0c860"))
		street.prop("mailbox", 392, 232)
		hedge = Scenery.new(self, Vector2(876, 70), 60, {"clear": true, "tilt": 20.0})
		for i in 13: hedge.prop("bush", 4 + i * 72, 62, {}, i * 47.0, 1.1)
		var c := Color("3f8a52")
		var b := Kit.Mesher.new().soft(Vector3(0, 0.42, 0), Vector3(2.1, 0.46, 0.9), 0.1, c).soft(Vector3(-0.08, 1.02, 0), Vector3(0.84, 0.09, 0.8), 0.04, c.darkened(0.1))
		for q: Array in [[-0.6, -0.42], [-0.1, -0.1], [0.56, 0.28]]: b.bar(Vector3(q[0], 0.62, 0.4), Vector3(q[1], 1.02, 0.36), 0.045, c.darkened(0.1))
		b.box(Vector3(0, 0.46, 0.455), Vector3(2.0, 0.04, 0.01), c.lightened(0.3)).ball(Vector3(1.04, 0.48, 0.28), Vector3(0.05, 0.09, 0.1), Color("ffe8b0"), 0, 0.6).box(Vector3(-1.04, 0.48, 0.3), Vector3(0.04, 0.1, 0.2), Color("d8402e"))
		for x: float in [-0.62, 0.62]: b.at(Vector3(x, 0.22, 0.34), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.22, 0.22, 0.14, Color("1c1c22"), 0, 0, 16).cyl(Vector3(0, 0.13, 0), 0.1, 0.1, 0.03, Color("c8ccd4")).at()
		car = Scenery.alone(self, Kit.show(b.done()), Vector2(190, 110), {"tilt": 6.0})

	func _draw() -> void:
		frame("FOUR SUNNY DAYS", "%s squirts his windshield. Make him wipe it at somebody: that's a wave." % Controls.key("use"))
		var a := area.position
		var r := Rect2(a + Vector2(2, 58), Vector2(876, 380))
		if street == null: _street()
		street.show(self, r.position)
		draw_circle(r.position + Vector2(800, 46), 26 + day * 4 + sin(t * 2.0) * 2.0, Color("ffe07a"))
		# whoever's out
		var them: Array = DAYS[day][2]
		for i in them.size():
			var yes: bool = did[i] == 1
			var foot := r.position + Vector2(them[i][1], 240.0 - (absf(sin(t * 9.0)) * 5.0 if yes else 0.0))
			Dolls.draw(self, them[i][0], foot, 0.72, {"face": clampf((x - float(them[i][1])) / 80.0, -0.8, 0.8), "pose": "cheer" if yes else "stand" if did[i] == 0 else "arms", "walk": 0.0})
		for i in them.size():
			if did[i] == 0 or x - them[i][1] > 330.0: continue
			var s: String = them[i][2] if did[i] == 1 else them[i][3]
			var w := Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x + 20
			var b := Rect2(r.position + Vector2(clampf(them[i][1] - w / 2, 6, 870 - w), 100), Vector2(w, 32))
			draw_rect(b, CandleGames.PAPER if did[i] == 1 else Color("d8d8e0"))
			draw_string(Kit.bold, b.position + Vector2(10, 23), s, HORIZONTAL_ALIGNMENT_LEFT, w - 14, fit(Kit.bold, s, 19, w - 16), CandleGames.INK)
		_car(r.position + Vector2(x, 322))
		# a hedge, with somebody in it
		Dolls.bust(self, "Norb", r.position + Vector2(384, 326), 15.0, {"face": 0.5, "clip": Rect2(r.position, Vector2(876, 352))})
		hedge.show(self, r.position + Vector2(0, 314))
		draw_rect(Rect2(r.position + Vector2(0, 380), Vector2(876, 14)), Color("121416"))
		var nose := r.position + Vector2(438, 344)
		draw_line(nose + Vector2(-20, 26), nose, Color("4a8a4a"), 9)
		draw_line(nose, nose + Vector2(5, -8), Color("d8b050"), 9)
		for s: float in shots:
			var k := clampf(1.0 - s / 0.3, 0.0, 1.0)
			var to := r.position + Vector2(x + 34 + DAYS[day][1] * s, 262)
			for j in 9:
				var q := k * (0.5 + j * 0.0625)
				draw_circle(nose.lerp(to, q) - Vector2(0, sin(q * PI) * 60.0), 3.0 + j * 0.4, Color("c8ecff"))
		text(a + Vector2(18, 470), DAYS[day][0], 21, UI.AMBER, Kit.bold)
		if aside_for > 0.0: middle(a + Vector2(520, 470), aside, 20, UI.TEXT)
		text(a + Vector2(754, 470), "1 wave" if hits == 1 else "%d waves" % hits, 21, UI.GREEN, Kit.bold)

	func _car(at: Vector2) -> void:
		var hop := sin(t * 14.0) * 1.0 if rest <= 0.0 else 0.0
		at.y += hop
		draw_colored_polygon(PackedVector2Array([at + Vector2(-34, -40), at + Vector2(-24, -72), at + Vector2(16, -72), at + Vector2(36, -40)]), Color("26333c"))
		Dolls.bust(self, HIM, at + Vector2(8, -54), 9.0, {"face": 1.0, "clip": Rect2(at + Vector2(-34, -84), Vector2(70, 46))})
		car.stand(self, at + Vector2(0, 8))
		if arm > 0.0:
			for i in 5: draw_circle(at + Vector2(34 + (i * 17) % 22, -66 + (i * 11) % 24), 2.5, Color("d8f2ff"))
			var up := at + Vector2(34 + sin(t * 17.0) * 17.0, -98)
			draw_line(at + Vector2(12, -50), at + Vector2(30, -72), Color("d8604a"), 9.0)
			draw_line(at + Vector2(30, -72), up, Color("d8604a"), 9.0)
			draw_circle(up, 7, Color("e8bc9c"))

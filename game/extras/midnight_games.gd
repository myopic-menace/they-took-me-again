class_name MidnightGames
## For the midnight launch (midnight.gd): what's in the corner of the screen all night, and the last bit, through the doors.


class Hud extends Control:
	func _init() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_to_group("corner")

	func low() -> float: return 0.0 if Midnight.night.is_empty() else UI.lower(220.0)

	func _process(_dt: float) -> void:
		if Midnight.night.is_empty() or G.place != Midnight.LOT or not Game.me.playing:
			queue_free()
			return
		queue_redraw()

	func _draw() -> void:
		var g := Game.me
		if Midnight.night.is_empty() or g.ui.black.color.a > 0.5 or g.ui.over.get_child_count() > 0: return
		var n := Midnight.night
		UI.closer(self, Vector2(size.x - 20, 48))
		var c := Vector2(size.x - 262, 58)
		draw_rect(Rect2(c + Vector2(-14, -10), Vector2(256, 164)), Color(0.05, 0.06, 0.07, 0.82))
		var ok: bool = Midnight.at() <= int(n.few)
		draw_string(Kit.plain(Kit.bold), c + Vector2(0, 30), Midnight.nth(Midnight.at()), HORIZONTAL_ALIGNMENT_LEFT, -1, 38, UI.GREEN if ok else UI.AMBER)
		draw_string(Kit.plain(Kit.bold), c + Vector2(92, 12), "IN THE LINE", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, UI.TEXT)
		draw_string(Kit.plain(Kit.ui), c + Vector2(92, 32), "There's only %d" % int(n.few), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, UI.DIM)
		var y := 0
		for id: String in Midnight.NEEDS:
			draw_string(Kit.plain(Kit.bold), c + Vector2(0, 62 + y * 24), Midnight.NEEDS[id][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, UI.TEXT if n[id] > 1 or fmod(Time.get_ticks_msec() * 0.001, 0.6) < 0.35 else Color("ff6a5a"))
			for i in 5: draw_rect(Rect2(c + Vector2(92 + i * 28, 49 + y * 24), Vector2(24, 15)), Color(Midnight.NEEDS[id][1]) if i < int(n[id]) else Color("2a2e34"))
			y += 1
		var left := (Midnight.TURNS - int(n.turn)) * 30
		draw_string(Kit.plain(Kit.bold), c + Vector2(0, 140), "%d:%02d till midnight" % [left / 60, left % 60], HORIZONTAL_ALIGNMENT_LEFT, -1, 17, UI.AMBER)
		if not n.pals.is_empty(): draw_string(Kit.plain(Kit.ui), c + Vector2(168, 140), "Pals: %d" % n.pals.size(), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, UI.GREEN)


class Doors extends Mini:
	## Walk. Don't RUN. Hold it to hurry, and slow down before Clyde turns round. o: place.
	var x := 0.0 # how far, of 1
	var left := 0.0
	var turn := 1.6 # till he does something else
	var look := 0 # 0 he's facing away, 1 he's about to turn, 2 he's looking
	var stuck := 0.0
	var told := 0
	var v := 0.0
	var fast := false

	func begin() -> void: left = MidnightGames.secs()
	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended: return
		walk(dt, Input.is_action_pressed("g_use") or Input.is_action_pressed("g_right") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT))

	func walk(dt: float, hurry: bool) -> void:
		left -= dt
		turn -= dt
		stuck -= dt
		if turn <= 0.0:
			look = 0 if look == 1 and randf() < 0.25 else (look + 1) % 3 # now and then he thinks better of it
			turn = [randf_range(1.1, 2.6), Settings.by(0.8, 0.6), randf_range(0.7, 1.4)][look]
			if look == 1: Sound.play("tick")
		fast = hurry and stuck <= 0.0
		v = lerpf(v, 0.0 if stuck > 0.0 else 1.0 if fast else 0.32, 1.0 - exp(-12.0 * dt))
		x += v * dt / 9.0
		if look == 2 and v > 0.62 and stuck <= 0.0:
			told += 1
			stuck = 1.3
			Sound.play("bad")
		if x >= 1.0:
			Sound.play("clue")
			end(1.0, 0.7)
		elif left <= 0.0:
			Sound.play("bad")
			end(0.0, 0.7)

	var store: Scenery
	var shelves: Array[Node3D] = []

	func _store() -> void:
		store = Scenery.new(self, Vector2(876, 420), 276, {"dim": 0.95})
		store.wall(Color("d8d4c8"), 0, Color("8a8a84")).ground(Color("b8b8ac"))
		for i in 12:
			var b := Kit.Mesher.new().box(Vector3(0, 1.35, -0.1), Vector3(2.0, 2.7, 0.06), Color("7a8090"))
			for x: float in [-1.0, 1.0]: b.box(Vector3(x, 1.35, 0.1), Vector3(0.05, 2.7, 0.46), Color("5a6070"))
			for y in 4: b.box(Vector3(0, 0.08 + y * 0.84, 0.1), Vector3(2.0, 0.07, 0.46), Color("8a90a0"))
			for y in 3:
				for k in 5:
					var c := Color.from_hsv(fmod((i * 5 + y * 3 + k) * 0.17, 1.0), 0.5, 0.82)
					var at_ := Vector3(-0.76 + k * 0.38, 0.12 + y * 0.84, 0.14)
					if (i + y) % 3 == 0: b.cyl(at_, 0.13, 0.13, 0.42, c).cyl(at_ + Vector3(0, 0.12, 0), 0.134, 0.134, 0.16, Color("f0ece0"))
					elif (i + y) % 3 == 1: b.box(at_ + Vector3(0, 0.29, 0), Vector3(0.3, 0.58, 0.18), c).box(at_ + Vector3(0, 0.36, 0.092), Vector3(0.2, 0.16, 0.01), Color("f0ece0"))
					else: b.cyl(at_, 0.12, 0.12, 0.34, c, 0, 0, 9).cyl(at_ + Vector3(0, 0.34, 0), 0.12, 0.04, 0.12, c, 0, 0, 9).cyl(at_ + Vector3(0, 0.46, 0), 0.045, 0.045, 0.07, Color("f0ece0"), 0, 0, 7)
			shelves.append(store.put(Kit.show(b.done()), Vector3.ZERO))

	func _draw() -> void:
		frame("WALK. DON'T RUN", "Hold %s to hurry. Let go before Clyde looks." % Controls.key("use"))
		var a := area.position
		if store == null: _store()
		for i in 12: # the shelves, going by
			var sx := fposmod(i * 176.0 - x * 2600.0, 2112.0) - 176.0
			shelves[i].position = store.floor_at(sx + 73, 292) + Vector3(0, Scenery.HIGH, 0)
			shelves[i].visible = sx < 890.0
		store.again()
		store.show(self, a + Vector2(2, 58))
		for i in 11: draw_line(a + Vector2(maxf(fposmod(i * 88.0 - x * 2600.0, 968.0) - 88.0, 2.0), 414), a + Vector2(clampf(fposmod(i * 88.0 - x * 2600.0, 968.0) - 44.0, 2.0, 878.0), 414), Color("98988c"), 3)
		var c := a + Vector2(690, 446) # Clyde
		var eyes := [1.0, 1.0, -1.0][look] as float
		Dolls.draw(self, "Clyde", c, 1.35, {"face": eyes})
		if look > 0: draw_circle(c + Vector2(0, -214), 30, Color("f4f0e6"))
		if look == 1: middle(c + Vector2(0, -196), "?", 46, UI.AMBER.darkened(0.5), Kit.bold)
		if look == 2: middle(c + Vector2(0, -196), "!", 52, Color("c8402a"), Kit.bold)
		var me := a + Vector2(250, 452 - absf(sin(t * (15.0 if fast else 7.0))) * (9.0 if v > 0.1 else 0.0))
		ConGames.norb(self, me, 1.35, 1.0, v > 0.1, 0.14 if fast else 0.0)
		if stuck > 0.0: ConGames.bubble(self, c + Vector2(-110, -214), ["\"WALK, sir.\"", "\"Sir. SIR.\"", "\"I can SEE you, sir.\""][mini(told - 1, 2)], Color("c8402a"), 22)
		bar(a + Vector2(24, 76), 540, clampf(x, 0.0, 1.0), UI.GREEN)
		text(a + Vector2(24, 116), "The counter", 18, Color("4a4a44"), Kit.bold)
		text(a + Vector2(600, 92), "%d" % ceili(maxf(left, 0.0)), 26, Color("c8402a") if left < 5.0 else Color("4a4a44"), Kit.bold)
		if ended:
			draw_rect(Rect2(a + Vector2(230, 204), Vector2(420, 64)), Color("f4f0e6"))
			middle(a + Vector2(440, 250), "ONE PLACE UP" if x >= 1.0 else "ONE PLACE BACK", 44, Color("2a2a30"), Kit.bold)


static func secs() -> float: return Settings.by(22.0, 17.0)

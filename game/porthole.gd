class_name Porthole
## Norb's computer itself, around whatever's on it: his desk and the monitor (Room), the front of the screen (Glass), and what there is
## before and after a page, which is the start-up, the desktop and the screensaver (Front). Mini.Computer puts them together.

const BEND := 0.05 # and so in shaders/glass.gdshader
const BOOT := 3.1
const AWAY := 60.0 # left alone for this long, the tenders come out
static var warm := -1 # it's been on since this chapter. It starts up once in each


## What's seen at that dot of the screen, now that it's bent.
static func bent(at: Vector2, s: Rect2) -> Vector2:
	if not s.has_point(at): return at
	var q := (at - s.position) / s.size - Vector2(0.5, 0.5)
	return at + (q * q.dot(q) * BEND * 2.0 - q * BEND * 0.5) * s.size


## A picture that's made once for whatever it's on, and shown from then on.
static func scene(c: CanvasItem, key: String, z: Vector2, edge: float, o: Dictionary, make: Callable) -> Scenery:
	var k := "pic_" + key
	if not c.has_meta(k):
		var s := Scenery.new(c, z, edge, o).sheltered()
		make.call(s)
		c.set_meta(k, s)
	return c.get_meta(k)


static func stars(s: Scenery, z: Vector2, n := 46, far := 6.0) -> void:
	for i in n:
		var q := Looker.speck(i)
		s.m.box(s.far_at(q.x * z.x, q.y * z.y * 0.66, far), Vector3.ONE * (0.03 + i % 3 * 0.014), Color.WHITE, 0, 1.0)


# ================================================================ around it
class Room extends Control:
	func _init() -> void:
		mouse_filter = MOUSE_FILTER_IGNORE
		show_behind_parent = true

	func _process(_dt: float) -> void:
		size = (get_parent() as Control).size
		queue_redraw()

	func _draw() -> void:
		if size.x < 1.0: return
		var mid := size / 2.0
		var room := Porthole.scene(self, "room_%d_%d" % [size.x, size.y], size, mid.y + 240.0, {"per": 230.0, "dim": 0.55}, func(s: Scenery) -> void:
			s.wall(Color("5c4a5e"), 2).ground(Color("7a5434"), 1)
			s.m.soft(s.wall_at(mid.x, mid.y - 2, 0.5), Vector3(4.98, 3.42, 0.7), 0.16, Color("b9b19a"), 0, 0.0, 8, 16)
			s.m.box(s.wall_at(mid.x, mid.y - 8, 0.84), Vector3(4.66, 3.05, 0.06), Color("4a463c"))
			s.m.cyl(s.wall_at(mid.x + 490, mid.y + 343, 0.9), 0.035, 0.035, 0.05, Color("7dff9a"), 0, 1.5, 10)
			for q: Array in [[-616, -310, "e8d8a0"], [-596, -140, "d8e0e0"], [606, -280, "e0c8b0"], [590, -100, "e8e0a0"]]:
				s.m.box(s.wall_at(mid.x + q[0], mid.y + q[1], 0.03), Vector3(0.3, 0.38, 0.02), Color(q[2])).ball(s.wall_at(mid.x + q[0], mid.y + q[1] - 30, 0.06), Vector3.ONE * 0.035, Color("c8322a"))
			s.m.bar(s.wall_at(mid.x - 616, mid.y - 340, 0.07), s.wall_at(mid.x - 596, mid.y - 170, 0.07), 0.012, Color("c8322a")).bar(s.wall_at(mid.x + 606, mid.y - 310, 0.07), s.wall_at(mid.x + 590, mid.y - 130, 0.07), 0.012, Color("c8322a"))
			for i in 2: s.m.cyl(s.floor_at(mid.x - 610 + i * 34, mid.y + 360 - i * 30), 0.075, 0.075, 0.3, [Color("6fbf3f"), Color("3c7fbf")][i], 0, 0, 12)
			s.m.cyl(s.floor_at(mid.x + 598, mid.y + 340), 0.12, 0.12, 0.26, Color("d8d0c0"), 0, 0, 14)
			s.m.light(s.floor_at(mid.x, mid.y + 390) + Vector3(0, 0.6, 1.5), Color("9ad8e0"), 1.6, 5.0))
		room.show(self, Vector2.ZERO)


# ================================================================ the glass
class Glass extends Node2D:
	var pane := ColorRect.new()

	func _init() -> void:
		var copy := BackBufferCopy.new()
		copy.copy_mode = BackBufferCopy.COPY_MODE_VIEWPORT
		add_child(copy)
		var m := ShaderMaterial.new()
		m.shader = load("res://shaders/glass.gdshader")
		m.set_shader_parameter("bend", Porthole.BEND)
		pane.material = m
		pane.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(pane)

	func over(s: Rect2) -> void:
		pane.position = s.position
		pane.size = s.size
		(pane.material as ShaderMaterial).set_shader_parameter("span", s.size * pane.get_global_transform_with_canvas().get_scale() / pane.get_viewport_rect().size)


# ================================================================ before and after
## `mode` is "" while there's a page on, and otherwise "boot", "desk" or "saver". It hears every button before the page does.
class Front extends Mini.Sheet:
	const ICONS := [["forum", "DoYourOwn"], ["mail", "Mail"], ["shop", "Shop"], ["web", "The Web"], ["phone", "Buddies"], ["bin", "Trash"]] # as many as there are apps, in the same order, and one more
	const NOTE := "SUPPER AT SIX.\nDON'T TURN THIS\nOFF BY THE WALL.\n   MOM"
	var mode := ""
	var row := 0
	var clock := 0.0
	var idle := 0.0
	var binned := false # he's looked in the trash
	var _was := "" # what was there before the tenders
	var _made := 0

	func _init(on: Mini.Computer) -> void:
		page = on
		mouse_filter = MOUSE_FILTER_IGNORE

	func boot() -> void:
		mode = "boot"
		clock = 0.0

	func desk(on := row) -> void:
		mode = "desk"
		row = on
		binned = false

	func _process(dt: float) -> void:
		size = page.size
		visible = mode != ""
		clock += dt
		if visible: queue_redraw()
		if page.get_parent().get_child(-1) != page or page.ended: idle = 0.0 # there's a game on over it
		else: idle += dt
		if mode == "boot" and clock > BOOT: _started()
		elif idle > AWAY and mode not in ["boot", "saver"]:
			_was = mode
			mode = "saver"
			clock = 0.0

	func _started() -> void:
		Porthole.warm = G.chapter
		Sound.play("ding", -16.0)
		desk(0)
		page.since = page.t
		page.started()

	func _input(e: InputEvent) -> void:
		if page.ended or page.get_parent().get_child(-1) != page or page.t < 0.3: return
		if e is InputEventJoypadMotion and absf(e.axis_value) < 0.3: return
		idle = 0.0
		if mode == "": return
		get_viewport().set_input_as_handled()
		var push := e.is_pressed() and not e.is_echo() and not e is InputEventMouseMotion
		match mode:
			"saver":
				if e.is_pressed() or e is InputEventMouseMotion:
					mode = _was
					page.since = page.t
			"boot":
				if push: _started()
			"desk": _on_desk(e)

	func _on_desk(e: InputEvent) -> void:
		var had := row
		var to := -1
		if e is InputEventMouse:
			var at := page.mouse_at(e)
			for i in ICONS.size():
				if spot(i).has_point(at): to = i
			if to >= 0 and to != row:
				row = to
				had = to
				binned = false
			if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
				if out().has_point(at): _off()
				elif to >= 0 or binned: _open()
		elif e.is_action_pressed("g_use"): _open()
		elif e.is_action_pressed("g_back"):
			if binned: binned = false
			else: _off()
		elif e.is_action_pressed("g_down"): row = mini(row + 1, ICONS.size() - 1)
		elif e.is_action_pressed("g_up"): row = maxi(row - 1, 0)
		elif e.is_action_pressed("g_right") and row < 3: row += 3
		elif e.is_action_pressed("g_left") and row > 2: row -= 3
		if row != had:
			binned = false
			Sound.play("key", -12.0)

	func _open() -> void:
		Sound.play("key", -4.0)
		if binned: binned = false
		elif row < page.o.apps.size():
			page.go_to(row)
			page.since = page.t
			mode = ""
		else: binned = true

	func _off() -> void:
		Sound.play("key", -4.0)
		page.end()

	func spot(i: int) -> Rect2:
		return Rect2(page.screen().position + Vector2(28 + (i / 3) * 168, 20 + (i % 3) * 178), Vector2(140, 150))

	func out() -> Rect2:
		var s := page.screen()
		return Rect2(s.position.x + 190, s.end.y - 40, 190, 35)

	func _draw() -> void:
		if mode == "": return
		var s := page.screen()
		if mode == "boot":
			if int(clock * 60.0) / 5 > _made: # what he'll need in a moment is made while he's waiting, one at a time
				_made += 1
				if _made == 1: _paper(s, Vector2(-9000, 0))
				elif _made < 2 + ICONS.size(): _icon(ICONS[_made - 2][0], Vector2(-9000, 0), 100.0)
			_boot(s)
		elif mode == "desk": _desk(s)
		else: _saver(s)

	func _box(r: Rect2, c: Color, up := true) -> void:
		bevel(r, c)
		if not up:
			draw_line(r.position, Vector2(r.end.x, r.position.y), c.darkened(0.5), 2)
			draw_line(r.position, Vector2(r.position.x, r.end.y), c.darkened(0.5), 2)

	func _wide(s: String, px: int) -> float: return Kit.pc.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x

	# ------------------------------------------------ the start-up
	func _boot(s: Rect2) -> void:
		var night := Color("05070c")
		draw_rect(s, night)
		if clock < 1.2:
			var g := Color("8affb0")
			text(s.position + Vector2(40, 64), "PLUNKETT BASEMENT SYSTEMS", 32, g)
			text(s.position + Vector2(40, 112), "Memory: %dK" % mini(640, int(clock * 1000)), 32, g)
			if clock > 0.7: text(s.position + Vector2(40, 160), "Memory: OK. (It remembers EVERYTHING.)", 32, g)
			return
		var m := s.position + Vector2(520, 240)
		Porthole.scene(self, "logo", Vector2(300, 300), 150, {"per": 100.0, "sky": night, "dim": 1.2}, func(q: Scenery) -> void:
			for i in 24: q.m.at(q.wall_at(150, 150, 0.0), Vector3(0, 0, i * 15)).box(Vector3(1.12, 0, 0), Vector3(0.24, 0.31, 0.3), Color("c8983a")).at()
			for i in 8: q.m.at(q.wall_at(150, 150, 0.0), Vector3(0, 0, i * 45 + 22)).ball(Vector3(1.12, 0, 0.17), Vector3.ONE * 0.07, Color("f0d080")).at()
			q.m.ball(q.wall_at(150, 150, -0.6), Vector3(1.05, 1.05, 0.05), Color("1c2a62"), 0, 0.5, 14, 24)
			for i in 14: q.m.box(q.wall_at(75 + fmod(i * 67.0, 150), 75 + fmod(i * 41.0, 140), -0.4), Vector3.ONE * 0.035, Color.WHITE, 0, 1.2)
			q.m.soft(q.wall_at(150, 158, 0.0), Vector3(1.0, 0.16, 0.4), 0.07, Color("aab4bc")).ball(q.wall_at(150, 142, 0.0), Vector3(0.28, 0.24, 0.2), Color("8af0dc"), 0, 0.5)).show(self, m - Vector2(150, 170))
		middle(m + Vector2(0, 190), "PORTHOLES 98", 60, Color("f4efd4"))
		var b := Rect2(m + Vector2(-210, 226), Vector2(420, 26))
		draw_rect(b, Color("3a4a7a"), false, 2)
		for i in int(clampf((clock - 1.4) / (BOOT - 1.5), 0, 1) * 20): draw_rect(Rect2(b.position + Vector2(5 + i * 20.6, 5), Vector2(16, 16)), Color("e8b83a"))
		middle(m + Vector2(0, 296), "Looking out...", 28, Color("9aa8d0"))
		draw_rect(s, Color(night, 1.0 - clampf((clock - 1.2) * 3.0, 0.0, 1.0)))

	# ------------------------------------------------ the desktop
	func _paper(s: Rect2, at: Vector2) -> void:
		Porthole.scene(self, "paper", s.size, 400, {"per": 46.0, "night": true, "sky": Color("1c2450"), "dim": 1.25}, func(q: Scenery) -> void:
			q.ground(Color("4a7a50"), 6, 9.0)
			Porthole.stars(q, Vector2(s.size.x, 420), 80, 9.0)
			for w: Array in [["silo", 920, 430], ["windmill", 780, 400], ["tree", 380, 400], ["tree", 640, 410], ["tree", 1010, 480], ["hay", 760, 520], ["scarecrow", 560, 500], ["hay", 820, 535]]: q.prop(w[0], w[1], w[2])
			for j in 2: for i in 12: q.prop("corn", 400 + i * 25 + j * 12, 520 + j * 34)
			q.m.ball(q.far_at(520, 90, 8.6), Vector3(0.95, 0.95, 0.1), Color("f4efd4"), 0, 0.9, 12, 24)
			q.put(Scenery.cow(Color("f0ece4"), Color("26242a")), q.floor_at(900, 560), -40.0, 1.0)).show(self, at)

	func _icon(kind: String, at: Vector2, px: float) -> void:
		var wide: float = {"mail": 1.3, "shop": 0.4, "bin": 0.8, "forum": 1.9}.get(kind, 1.45)
		Porthole.scene(self, "icon_" + kind, Vector2(px, px), px * 0.88, {"clear": true, "dim": 1.15, "per": px * 0.8 / wide}, func(s: Scenery) -> void:
			var ink := Color("1c1a22")
			match kind:
				"mail":
					var line := Color("b09a70")
					s.m.box(Vector3(0, 0.62, 0), Vector3(1.3, 0.86, 0.1), Color("f4ecd4")).bar(Vector3(-0.62, 1.0, 0.07), Vector3(0, 0.56, 0.09), 0.035, line).bar(Vector3(0.62, 1.0, 0.07), Vector3(0, 0.56, 0.09), 0.035, line).cyl(Vector3(0, 0.56, 0.06), 0.15, 0.15, 0.1, Color("c23c30"), 0, 0, 12)
				"web":
					s.m.ball(Vector3(0, 0.75, 0), Vector3(0.68, 0.68, 0.68), Color("3a7ac8"), 0, 0.0, 12, 20)
					for q: Array in [[-0.3, 0.95, 0.42, 0.34], [0.3, 0.6, 0.48, 0.3], [0.05, 1.2, 0.3, 0.24], [-0.26, 0.42, 0.4, 0.2]]: s.m.ball(Vector3(q[0], q[1], q[2]), Vector3(q[3], q[3] * 0.8, 0.2), Color("5aa84a"), 0, 0.0, 8, 12)
				"phone": # two of them, talking
					for q: Array in [[-0.34, 0.0, "e8b83a", -0.1], [0.36, -0.1, "4a9ad8", 0.12]]:
						s.m.ball(Vector3(q[0], 1.08 + q[1], q[3]), Vector3(0.31, 0.31, 0.31), Color(q[2]), 0, 0, 10, 16).soft(Vector3(q[0], 0.4 + q[1], q[3]), Vector3(0.78, 0.66, 0.5), 0.2, Color(q[2]).darkened(0.1))
						for e: float in [-0.1, 0.1]: s.m.ball(Vector3(q[0] + e, 1.12 + q[1], q[3] + 0.29), Vector3(0.045, 0.06, 0.04), ink)
				"forum":
					s.m.soft(Vector3(-0.15, 1.35, 0), Vector3(1.7, 1.05, 0.2), 0.16, Color("f4f0e0")).soft(Vector3(0.4, 0.62, 0.15), Vector3(1.4, 0.85, 0.2), 0.16, Color("e8b83a"))
					for i in 3: s.m.box(Vector3(-0.6 + i * 0.45, 1.38, 0.12), Vector3(0.2, 0.2, 0.05), Color("23306e"))
					for i in 2: s.m.box(Vector3(0.4, 0.75 - i * 0.24, 0.27), Vector3(0.95 - i * 0.3, 0.1, 0.05), Color("5a4018"))
				"shop": # a trilby
					s.m.cyl(Vector3(0, 0.06, 0), 0.24, 0.22, 0.03, Color("26242a"), 0, 0, 18).cyl(Vector3(0, 0.08, 0), 0.155, 0.13, 0.17, Color("302e36"), 0, 0, 16).cyl(Vector3(0, 0.08, 0), 0.16, 0.156, 0.045, Color("a8323a"), 0, 0, 16)
				_: s.prop(kind, px * 0.5, px * 0.86)
			s.again()).show(self, at)

	func _desk(s: Rect2) -> void:
		_paper(s, s.position)
		for i in ICONS.size():
			var r := spot(i)
			var on := i == row
			if on:
				var lit := Rect2(r.position + Vector2(2, 0), Vector2(136, 118))
				draw_rect(lit, Color(1, 1, 1, 0.22))
				draw_rect(lit, Color("ffe08a"), false, 3)
			_icon(ICONS[i][0], r.position + Vector2(20, 6), 100.0)
			var l: Array = [ICONS[i][1]] if i < 5 else [ICONS[i][1], "(DO NOT EMPTY)"]
			var y := r.position.y + 119
			for k in l.size():
				var px := 27 - k * 5
				var w := _wide(l[k], px)
				draw_rect(Rect2(r.position.x + 70 - w / 2 - 6, y, w + 12, 28 - k * 4), Color("23306e") if on else Color(0.05, 0.06, 0.16, 0.7))
				middle(Vector2(r.position.x + 70, y + 21 - k * 3), l[k], px, Color.WHITE)
				y += 28
			var n := page.waiting(i) if i < 5 else 0
			if n > 0:
				var at := r.position + Vector2(118, 14)
				draw_circle(at, 18, Color.WHITE)
				draw_circle(at, 16, Color("c8322a"))
				middle(at + Vector2(0, 9), str(n), 27 if n < 10 else 24, Color.WHITE)
		var paper := Rect2(Vector2(s.end.x - 286, s.position.y + 24), Vector2(256, 172))
		draw_rect(Rect2(paper.position + Vector2(6, 6), paper.size), Color(0, 0, 0, 0.35))
		draw_rect(paper, Color("ffe68a"))
		draw_multiline_string(Kit.hand, paper.position + Vector2(16, 40), NOTE, HORIZONTAL_ALIGNMENT_LEFT, 236, 21 if Settings.large else 26, 4, Color("3a2a1a"))
		if binned:
			var b := Rect2(s.get_center() + Vector2(-110, -40), Vector2(440, 150))
			_box(b, Color("bcb8ac"))
			draw_rect(Rect2(b.position + Vector2(4, 4), Vector2(b.size.x - 8, 32)), Color("23306e"))
			text(b.position + Vector2(14, 28), "Trash", 27, Color.WHITE)
			middle(b.position + Vector2(220, 78), "4,017 things.", 30, Color("1a1a22"))
			middle(b.position + Vector2(220, 114), "None of it's trash. It's EVIDENCE.", 27, Color("1a1a22"))
		_bar(s)

	func _bar(s: Rect2) -> void:
		var ink := Color("1a1a22")
		var b := Rect2(s.position.x + 2, s.end.y - 46, s.size.x - 4, 44)
		_box(b, Color("bcb8ac"))
		_box(Rect2(b.position + Vector2(6, 6), Vector2(176, 35)), Color("ccc8bc"))
		draw_circle(b.position + Vector2(28, 23), 13, Color("8a6a30"))
		draw_circle(b.position + Vector2(28, 23), 9, Color("1c2450"))
		draw_circle(b.position + Vector2(31, 20), 3, Color("f4efd4"))
		text(b.position + Vector2(48, 32), "Portholes 98", 27 if not Settings.large else 22, ink)
		_box(out(), Color("ccc8bc"))
		middle(out().get_center() + Vector2(0, 9), Controls.tidy("%s Get up" % Controls.key("back")), 26, ink)
		text(b.position + Vector2(404, 32), Controls.tidy("%s opens it" % Controls.key("use")), 26, ink)
		_box(Rect2(b.end - Vector2(136, 40), Vector2(130, 35)), Color("ccc8bc"), false)
		var h: float = Game.me.hour if Game.me else 14.0
		middle(b.end - Vector2(71, 14), "%d:%02d %s" % [(int(h) + 11) % 12 + 1, int(fmod(h, 1.0) * 60), "AM" if int(h) % 24 < 12 else "PM"], 26, ink)

	# ------------------------------------------------ nobody's there
	func _bird(w: int) -> Scenery:
		return Porthole.scene(self, "bird%d" % w, Vector2(200, 150), 100, {"per": 78.0, "clear": true, "dim": 1.2}, func(q: Scenery) -> void:
			var g := q.wall_at(100, 80, 0.0)
			q.m.at(g, Vector3(0, 0, 14)).ball(Vector3.ZERO, Vector3(0.62, 0.27, 0.26), Color("c97f2c"), 12)
			for i in 16: q.m.ball(Vector3(sin(i * 2.4) * 0.48, 0.06 + cos(i * 3.1) * 0.12, 0.17), Vector3(0.12, 0.1, 0.1), [Color("e0a04a"), Color("b5691f"), Color("d18c36")][i % 3])
			q.m.at()
			for k in 4: q.m.at(g + Vector3(0.05, 0.12, 0.24), Vector3(0, 0, 96 + [38.0, 0.0, -34.0][w] + k * 15)).soft(Vector3(0.42 - k * 0.05, 0, k * 0.02), Vector3(0.8 - k * 0.13, 0.19, 0.06), 0.03, Color("f4f2ea").darkened(k * 0.05)).at())

	func _saver(s: Rect2) -> void:
		draw_rect(s, Color("05060e"))
		for i in 60:
			var q := Looker.speck(i)
			draw_rect(Rect2(s.position + q * s.size, Vector2(3, 3)), Color(1, 1, 1, 0.25 + 0.3 * absf(sin(clock + i))))
		for w in 3: _bird(w).show(self, Vector2(-9000, 0))
		var up := int(clock * 7) % 4
		for i in 7:
			var x := s.end.x + 60 - fmod(clock * (110.0 + (i * 37) % 60) + i * 211.0, s.size.x + 260)
			var y := s.position.y - 150 + fmod(i * 173.0 + (s.end.x - x) * 0.42, s.size.y + 100)
			_bird([0, 1, 2, 1][(up + i) % 4]).stand(self, Vector2(x + 100, y + 140), s)

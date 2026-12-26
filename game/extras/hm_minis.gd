class_name HmMinis
extends RefCounted
## What there is to read, open and hit on Teaspoon Court. SPOILERS. (homes.gd)


class Dial extends Mini:
	## A lock with wheels. It tells him when one of them has caught.
	var at_ := 0
	var set_: Array = []
	var no := 0.0

	func begin() -> void:
		for i in o.code.size(): set_.append(0)

	func auto() -> void:
		set_ = o.code.duplicate()
		end(1.0)

	func step(dt: float) -> void:
		no -= dt

	func turn(way: int) -> void:
		set_[at_] = posmod(set_[at_] + way, 10)
		Sound.play("tick")

	func _wheel(i: int) -> Rect2:
		var n: int = o.code.size()
		return Rect2(area.get_center() + Vector2((i - (n - 1) / 2.0) * 112.0 - 44, -140), Vector2(88, 176))

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var n: int = o.code.size()
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_left"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_up"): turn(1)
		elif e.is_action_pressed("g_down"): turn(-1)
		elif e.is_action_pressed("g_back"): end(0.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and range(n).any(func(i: int) -> bool: return _wheel(i).has_point(mouse_at(e))):
			for i in n:
				if _wheel(i).has_point(mouse_at(e)):
					at_ = i
					turn(1 if mouse_at(e).y < _wheel(i).get_center().y else -1)
		elif Mini.pressed(e):
			if set_ == o.code:
				Sound.play("lock")
				end(1.0, 0.4)
			else:
				no = 1.6
				Sound.play("locked")
		else: return
		get_viewport().set_input_as_handled()

	var wheel: Scenery

	func _screw(c: Solid) -> void:
		c.disc(Vector2.ZERO, 8, Color("8a929c"))
		c.draw_rect(Rect2(-6, -1, 12, 2), Color("2a2e34"))

	func _draw() -> void:
		frame(o.title, "%s: turn the wheels      %s: pull      %s: leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		Solid.table(self, Rect2(area.position + Vector2(70, 60), Vector2(740, 308)), Color("5a626c"), 0, Color("3e444c"), 14.0)
		for i in 4: Solid.piece(self, "screw", area.position + Vector2(98 + (i % 2) * 684, 88 + (i / 2) * 252), Vector2(12, 12), _screw)
		for i in o.code.size():
			var r := _wheel(i)
			var up: bool = ended or no > 0.0 and set_[i] == o.code[i]
			draw_rect(r.grow(5), Color("14161a"))
			if wheel == null:
				wheel = Scenery.new(self, r.size, r.size.y, {"tilt": 0.0, "sky": Color("14161a")})
				wheel.m.at(wheel.wall_at(44, 88, -1.2), Vector3(0, 0, 90)).cyl(Vector3(0, -0.56, 0), 1.19, 1.19, 1.12, Color("464c56"), 0, 0, 30).at()
				for y in 20: for x in 2:
					var u := y * TAU / 20.0
					wheel.m.ball(wheel.wall_at(8 + x * 72, 88, -1.2) + Vector3(0, sin(u), cos(u)) * 1.18, Vector3(0.07, 0.07, 0.07), Color("78808c"), 0, 0, 4, 8)
			wheel.show(self, r.position)
			for y: int in [-1, 0, 1]:
				middle(r.get_center() + Vector2(0, 20 + y * 58), str(posmod(set_[i] - y, 10)), 56 if y == 0 else 34, (UI.GREEN if up else UI.TEXT) if y == 0 else Color(0.64, 0.64, 0.68), Kit.bold)
			draw_rect(r, UI.GREEN if i == at_ else UI.LINE, false, 4.0 if i == at_ else 2.0)
			middle(Vector2(r.get_center().x, r.end.y + 30), o.under[i], 20, Color("1c1e20"), Kit.bold)
		if not o.notes.is_empty():
			for i in o.notes.size():
				var q := Rect2(area.position + Vector2(98 + i * 116, 374), Vector2(104, 52))
				Solid.sheet(self, q, Color("f0ece0"))
				middle(q.get_center() + Vector2(0, 9), o.notes[i], 23, Color("2a3a6a"), Kit.hand)
		var right := range(o.code.size()).filter(func(i: int) -> bool: return set_[i] == o.code[i]).size()
		middle(Vector2(area.get_center().x, area.position.y + 474), o.hint if no <= 0.0 else ("Not one of them." if right == 0 else "%d of them caught. I FELT it." % right), 24, UI.TEXT if no <= 0.0 else UI.AMBER, Kit.hand)


class List extends Workshop.Paper:
	## His own clipboard.
	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if Mini.pressed(e) or e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"):
			get_viewport().set_input_as_handled()
			end(1.0)

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var r := Rect2(area.position + Vector2(90, -20), Vector2(700, 556))
		draw_rect(r.grow(16), Color("8a6440"))
		sheet(r, Color("f0ece0"))
		draw_rect(Rect2(r.position + Vector2(270, -26), Vector2(160, 34)), Color("8a9298"))
		hand(r.position + Vector2(28, 52), "TEASPOON COURT. WHO'S IN. (NOBODY.)", 29, Color("8a2a2a"))
		var y := 96.0
		for k: String in ["pet", "cop", "qui", "led", "jog", "kid", "sev"]:
			var h: Dictionary = Homes.HOMES[k]
			var done: bool = Homes.at("done_" + k) > 0
			var c := Color("2a6a3a") if done else INK
			draw_rect(Rect2(r.position + Vector2(28, y - 18), Vector2(20, 20)), c, false, 2.5)
			if done: draw_polyline(PackedVector2Array([r.position + Vector2(31, y - 9), r.position + Vector2(38, y - 1), r.position + Vector2(54, y - 26)]), c, 4.0)
			var who: String = h.who if k != "jog" or not done else "Miles"
			hand(r.position + Vector2(64, y), "%d. %s" % [h.n, who], 25, c)
			if done and k != "sev": hand(r.position + Vector2(560, y), "%s: %d" % [h.night, h.no], 24, Color("8a2a2a"))
			var about: String = h.found if done else h.how
			hand(r.position + Vector2(84, y + 26), about, fit(Kit.hand, about, 18, 600), Color("5a5a6a"), 616)
			y += 63.0
		middle(Vector2(area.get_center().x, r.end.y + 40), "%s: put it back" % Controls.key("use"), 21, UI.DIM)


class Drums extends Mini:
	## One go. The rings close in, and he hits it when they do. It can't be lost. It can only be LOUD.
	const BEATS := [0.0, 0.8, 1.6, 2.0, 2.4, 3.2, 4.0, 4.4, 4.8, 5.2, 5.6, 6.4, 6.6, 6.8, 7.0, 7.2, 8.0]
	const LEAD := 1.6
	const DRUMS := [Vector2(-230, 60), Vector2(230, 60), Vector2(0, 110), Vector2(-120, -90), Vector2(130, -90)]
	var n := 0
	var good := 0
	var clock := -1.2
	var said := ""
	var kick := 0.0
	var hands_ := Vector2.ZERO

	func matters() -> int: return 1

	func speed() -> float:
		return Workshop.by(0.8, 1.0)

	func auto() -> void:
		end(1.0)

	func window() -> float:
		return Workshop.by(0.24, 0.17)

	func step(dt: float) -> void:
		kick = maxf(0.0, kick - dt * 5.0)
		if ended: return
		clock += dt * speed()
		if n < BEATS.size() and clock > BEATS[n] + LEAD + window(): next("Missed. That was a rest. That's jazz.")

	func next(what: String) -> void:
		said = what
		n += 1
		if n >= BEATS.size():
			said = "THANK you, Ohio!" if good > 11 else "That's a wrap. It's a kind of a wrap."
			Sound.play("cheer", -10.0)
			end(good / float(BEATS.size()), 1.2)

	func _input(e: InputEvent) -> void:
		if ended or n >= BEATS.size() or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		var off: float = clock - BEATS[n] - LEAD
		if off < -0.5: return
		kick = 1.0
		Sound.play(["thud", "thud", "boom", "bonk", "clunk"][n % 5], -6.0, randf_range(0.9, 1.15))
		if absf(off) <= window():
			good += 1
			poof(area.get_center() + DRUMS[n % 5] + Vector2(0, -10), "", UI.AMBER, 10, "star")
			next(["YES.", "THERE it is.", "My wrists were BORN for this.", "LOUDER.", "I'm the quiet one? YOU'RE the quiet one."][n % 5])
		else: next(["Early. I'm eager.", "That was the stool.", "That was my knee."][n % 3])

	var room: Scenery
	var kit: Scenery
	var stick: Scenery

	func _studio() -> void:
		room = Scenery.new(self, Vector2(840, 366), 316, {"dim": 0.5})
		room.wall(Color("3e3150"), 15, Color("241c30")).ground(Color("4a3a48"), 4)
		for y in 5: for x in 14: if (x + y) % 2: room.m.soft(room.wall_at(30 + x * 60, 32 + y * 61, 0.06), Vector3(0.72, 0.76, 0.14), 0.05, Color("4c3c60"), 15)
		room.panel(Rect2(28, 24, 104, 130), Color("e8e0cc"), 0, 0.2).panel(Rect2(36, 32, 88, 76), Color("1c1a22"), 0, 0.22) # the band
		room.panel(Rect2(692, 36, 112, 52), Color("f0ece0"), 0, 0.2) # and what's on every wall of hers
		for i in 4:
			var at := room.wall_at(49 + i * 21, 92, 0.3)
			room.m.soft(at - Vector3(0, 0.1, 0), Vector3(0.25, 0.3, 0.1), 0.05, [Color("8a3a4a"), Color("3a6a7a"), Color("c8a050"), Color("6a6a8a")][i]).ball(at + Vector3(0, 0.2, 0.02), Vector3(0.1, 0.12, 0.08), Color("ecc4aa")).ball(at + Vector3(0, 0.26, -0.02), Vector3(0.115, 0.11, 0.09), [Color("3a2a20"), Color("a85a2a"), Color("1c1a1e"), Color("c8c8d0")][i])
		room.prop("speaker", 110, 336)
		room.prop("speaker", 730, 336)
		kit = Scenery.new(self, Vector2(840, 460), 230, {"tilt": 0.0, "clear": true, "dim": 0.9})
		var at := func(p: Vector2, z: float) -> Vector3: return kit.wall_at(420 + p.x, 230 + p.y, z)
		for x: float in [-230.0, 230.0]: for k: float in [-0.4, 0.0, 0.4]: kit.m.bar(at.call(Vector2(x, 60), -0.3), at.call(Vector2(x * 1.08, 190), -0.3) + Vector3(k, 0, 0), 0.03, Color("a0a0ac"))
		for x: float in [-125.0, 125.0]: kit.m.bar(at.call(Vector2(x, -90), -0.5), at.call(Vector2(x * 0.9, 180), -0.5), 0.03, Color("a0a0ac"))
		for i in DRUMS.size():
			var r := (86.0 if i == 2 else 58.0) / 75.0
			var p: Vector3 = at.call(DRUMS[i], 0.0)
			kit.m.at(p, Vector3(90, 0, 0))
			if i < 3:
				kit.m.cyl(Vector3(0, -0.5, 0), r, r, 0.5, Color("8a2434"), 0, 0, 28).cyl(Vector3(0, -0.02, 0), r + 0.07, r + 0.07, 0.05, Color("b8b8c4"), 0, 0, 28).cyl(Vector3(0, 0.03, 0), r - 0.02, r - 0.02, 0.02, Color("f0ece0"), 0, 0, 28)
			else: kit.m.cyl(Vector3.ZERO, r + 0.06, r * 0.4, 0.1, Color("d8a840"), 0, 0.06, 28).cyl(Vector3(0, 0.1, 0), r * 0.4, r * 0.16, 0.07, Color("e8bc58"), 0, 0.06, 20).cyl(Vector3(0, 0.17, 0), 0.05, 0.05, 0.06, Color("3a3a42"))
			kit.m.at()
			if i < 3: for k in 6: kit.m.box(p + Vector3(cos(k * TAU / 6.0 + 0.5) * (r + 0.05), sin(k * TAU / 6.0 + 0.5) * (r + 0.05), 0.06), Vector3(0.09, 0.09, 0.08), Color("d8d8e0"))
		stick = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(0, 0.0, 0), Vector3(0, 0.4, 0), 0.19, Color("2b2a30"), 15).ball(Vector3(0, 0.52, 0), Vector3(0.21, 0.2, 0.19), Color("ecc4aa")).bar(Vector3(0, 0.5, 0.1), Vector3(0, 1.5, 0.1), 0.05, Color("d8b078"), 0, 0, 6, 0.035).ball(Vector3(0, 1.52, 0.1), Vector3.ONE * 0.075, Color("e8c890")).done()), Vector2(130, 140))

	func _draw() -> void:
		frame("SHH (REPRISE)", "%s: hit it when the ring lands" % Controls.key("use"))
		# a padded room, and as many lights as he's earned
		var wall := Rect2(area.position + Vector2(20, 90), Vector2(840, 366))
		if room == null: _studio()
		room.show(self, wall.position)
		var show_ := clampf(good / 12.0, 0.0, 1.0)
		for i in 4:
			var from := wall.position + Vector2(105 + i * 210, 0)
			var sway := sin(t * 1.7 + i * 1.4) * 70.0
			var glow := Color([Color("ff7ab0"), Color("7ad8ff"), Color("ffd86a"), Color("9affb0")][i], (0.05 + 0.2 * show_ + 0.12 * kick) if i < 1 + int(show_ * 3.0) else 0.0)
			draw_colored_polygon(PackedVector2Array([from + Vector2(-8, 0), from + Vector2(8, 0), from + Vector2(80 + sway * 0.35, 366), from + Vector2(-80 + sway * 0.35, 366)]), glow)
			draw_circle(from + Vector2(0, 5), 10, Color("15131a"))
		draw_string(Kit.bold, wall.position + Vector2(36, 134), "THE LATE FEES", HORIZONTAL_ALIGNMENT_CENTER, 88, 14, Color("8a2a2a"))
		draw_string(Kit.title, wall.end - Vector2(148, 294), "QUIET", HORIZONTAL_ALIGNMENT_CENTER, 112, 28, Color("8a2a2a"))
		var c := area.get_center() + Vector2(sin(t * 60.0) * kick * 5.0, -10)
		kit.stand(self, c + Vector2(0, 220), wall)
		for i in range(n, mini(n + 3, BEATS.size())):
			var left: float = BEATS[i] + LEAD - clock
			if left > LEAD or i != n and left > LEAD * 0.55: continue # the next ones only show when they are near
			var r := 86.0 if i % 5 == 2 else 58.0
			draw_arc(c + DRUMS[i % 5], r + maxf(0.0, left) * 110.0, 0, TAU, 44, Color(UI.GREEN if i == n else UI.DIM, 1.0 - clampf(left / LEAD, 0.0, 0.8)), 6.0 if i == n else 3.0)
		# his sticks, over whichever's next
		var on: Vector2 = c + DRUMS[mini(n, BEATS.size() - 1) % 5]
		hands_ = hands_.lerp(on, 0.25) if hands_ != Vector2.ZERO else on
		for z: float in [-1.0, 1.0]:
			var hand_ := hands_ + Vector2(z * 78, 96 - kick * 14.0)
			var tip := hands_ + Vector2(z * 16, 26 - (0.0 if kick > 0.4 and z > 0.0 else 30.0))
			draw_set_transform(hand_, (tip - hand_).angle() + PI / 2.0)
			stick.stand(self, Vector2(0, 52))
			draw_set_transform(Vector2.ZERO)
		bar(area.position + Vector2(240, 66), 400, n / float(BEATS.size()), UI.GREEN)
		shout(Vector2(area.get_center().x, area.position.y + 486), said, 26, UI.TEXT, Kit.hand)


class Mail extends Mini:
	## Five years of it. Left's the trash, right's the pile.
	const L := [["CURRENT RESIDENT", "GUTTERS! GUTTERS!", false], ["Miles", "(it's a birthday card)", true], ["THE HOMEOWNER", "YOU MAY ALREADY HAVE WON", false], ["YOU, YES, YOU", "Half price clams", false], ["M. Walker, No. 5", "From the library. It's thick.", true], ["VALUED RUNNER", "Shoes. Shoes. Shoes.", false], ["Miles", "From \"Your Sister\"", true], ["OCCUPANT", "Is your roof sad?", false], ["Our Miles", "In crayon. There's a horse on it.", true], ["DEAR SIR", "Final notice. Final final notice.", false], ["M.W.", "Smells like cookies", true], ["TO WHOM IT MAY CONCERN", "It doesn't", false], ["Miles, if you're there", "It's got a stamp from every year", true]]
	var n := 0
	var good := 0
	var way := 0.0
	var clock := 0.0
	var said := "Handwriting's a person. Capitals want money."

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func long() -> float:
		return Workshop.by(5.0, 3.0)

	func step(dt: float) -> void:
		if ended: return
		if way != 0.0:
			clock += dt * 4.0
			if clock >= 1.0:
				way = 0.0
				clock = 0.0
				n += 1
				if n >= L.size():
					n = L.size() - 1
					way = 1.0
					said = "That's all of it. %d out of %d. The post office has done worse." % [good, L.size()]
					Sound.play("win")
					end(good / float(L.size()), 1.0)
			return
		if t < 0.6: return
		clock += dt / long()
		if clock >= 1.0:
			clock = 0.0
			sort(-1.0 if L[n][2] else 1.0, "It slid off. There's MORE coming.")

	func sort(d: float, late := "") -> void:
		way = d
		clock = 0.0
		var ok: bool = (d > 0.0) == L[n][2]
		good += 1 if ok else 0
		Sound.play("paper")
		said = late if late != "" else (["That's a person.", "Keep. KEEP.", "They used the GOOD stamp."][n % 3] if d > 0.0 else ["Trash.", "Nobody's roof's sad.", "Into the trash with the clams."][n % 3]) if ok else ("That was a coupon. I've kept a coupon." if d > 0.0 else "No! That had a STAMP on! ...Got it. It's a bit damp.")
		if not ok: Sound.play("bonk", -10.0)

	func _input(e: InputEvent) -> void:
		if ended or way != 0.0 or t < 0.6: return
		if e.is_action_pressed("g_right"): sort(1.0)
		elif e.is_action_pressed("g_left"): sort(-1.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: sort(1.0 if mouse_at(e).x > size.x / 2 else -1.0)
		else: return
		get_viewport().set_input_as_handled()

	var hall: Scenery
	var can: Scenery

	func _hall() -> void:
		hall = Scenery.new(self, Vector2(840, 350), 262, {"dim": 0.75})
		hall.wall(Color("7e9086"), 8, Color("4a3a2c")).ground(Color("8a6446"), 1)
		hall.panel(Rect2(276, -8, 288, 270), Color("e0d8c8"), 0, 0.06).panel(Rect2(290, 6, 260, 256), Color("9a4c3a"), 1, 0.1)
		for i in 4: hall.panel(Rect2(312 + (i % 2) * 118, 26 + i / 2 * 128, 98, 96), Color("84402f"), 0, 0.12)
		hall.panel(Rect2(372, 134, 96, 16), Color("d8b050"), 0, 0.15).m.ball(hall.wall_at(534, 150, 0.2), Vector3.ONE * 0.09, Color("d8b050"))
		hall.prop("coatrack", 214, 274)
		hall.prop("rug", 420, 310)
		hall.panel(Rect2(610, 40, 96, 70), Color("6a4a34"), 1, 0.05).panel(Rect2(618, 48, 80, 54), Color("9ab8c0"), 0, 0.07)
		var at := hall.floor_at(756, 300)
		hall.m.box(at + Vector3(0, 0.98, 0), Vector3(2.0, 0.09, 0.8), Color("b08a58"), 1).box(at + Vector3(0, 0.84, 0.3), Vector3(1.8, 0.2, 0.06), Color("96703f"), 1)
		for x: float in [-0.85, 0.85]: for z: float in [-0.3, 0.3]: hall.m.box(at + Vector3(x, 0.47, z), Vector3(0.1, 0.94, 0.1), Color("8a6840"), 1)
		var b := Kit.Mesher.new().cyl(Vector3.ZERO, 0.52, 0.68, 1.46, Color("8a929a"), 0, 0, 20)
		for i in 3: b.cyl(Vector3(0, 0.3 + i * 0.44, 0), 0.6 + i * 0.045, 0.61 + i * 0.045, 0.06, Color("a4acb4"), 0, 0, 20)
		b.cyl(Vector3(0, 1.42, 0), 0.72, 0.72, 0.07, Color("b4bcc4"), 0, 0, 20)
		can = Scenery.alone(self, Kit.show(b.done()), Vector2(150, 140))

	func _draw() -> void:
		frame("THE MAIL", "%s left: trash      right: keep" % Controls.key("move"))
		var c := area.get_center()
		# his hall: the door it's all come through, a can, and a clean corner of the table
		var r_ := Rect2(area.position + Vector2(20, 90), Vector2(840, 350))
		if hall == null: _hall()
		hall.show(self, r_.position)
		for i in (n + 1) / 2: # what he's thrown away, up to the brim and over it
			var at := r_.position + Vector2(48 + (i * 37) % 84, 218 - (i * 23) % 26)
			draw_colored_polygon(PackedVector2Array([at, at + Vector2(34, -8), at + Vector2(38, 14), at + Vector2(4, 22)]), Color("f0e0a0").darkened((i % 3) * 0.08))
		can.stand(self, r_.position + Vector2(90, 336))
		for i in good / 2: draw_rect(Rect2(r_.position + Vector2(716 + (i % 2) * 6, 242 - i * 8), Vector2(76, 7)), Color("f0ece0").darkened((i % 2) * 0.1))
		text(area.position + Vector2(62, 258), "TRASH", 26, Color("ffb0a0"), Kit.bold)
		middle(Vector2(area.end.x - 104, area.position.y + 258), "KEEP", 26, UI.GREEN, Kit.bold)
		for i in mini(4, L.size() - n - 1): draw_rect(Rect2(c + Vector2(-196 + i * 5, -106 - i * 7), Vector2(400, 210)), Color("d8ccb0").darkened(0.1 + i * 0.07))
		if not (ended and way != 0.0):
			var q: Array = L[n]
			draw_set_transform(c + Vector2(way * clock * 520.0, clock * clock * 40.0 * absf(way)), way * clock * 0.5)
			var r := Rect2(-200, -100, 400, 210)
			draw_rect(r, Color("f0ece0") if q[2] else Color("f0e0a0"))
			draw_rect(r, Color(0, 0, 0, 0.3), false, 2.0)
			draw_rect(Rect2(142, -86, 44, 52), Color("a83a32") if q[2] else Color("5a6a7a"))
			middle(Vector2(0, 14), q[0], 34 if q[2] else 26, Color("2a3a6a") if q[2] else Color("1c1a20"), Kit.hand if q[2] else Kit.bold)
			middle(Vector2(0, 62), q[1], 20, Color("6a6458"))
			draw_set_transform(Vector2.ZERO)
			if way == 0.0: bar(area.position + Vector2(240, 66), 400, 1.0 - clock, UI.AMBER)
		middle(Vector2(c.x, area.position.y + 474), said, 25, UI.TEXT, Kit.hand)


class Pages extends Workshop.Paper:
	## Something with pages, that he turns.
	var n := 0

	func count() -> int:
		return 1

	func auto() -> void:
		n = count() - 1
		end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var way := 0
		if e.is_action_pressed("g_left"): way = -1
		elif e.is_action_pressed("g_right") or Mini.pressed(e): way = 1
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"):
			end(1.0)
			return
		else: return
		get_viewport().set_input_as_handled()
		if n + way >= count():
			if not e.is_action_pressed("g_right"): end(1.0)
			return
		if n + way < 0: return
		n += way
		Sound.play("paper")

	func foot() -> void:
		middle(Vector2(area.get_center().x, area.end.y + 34), "%s: turn the page      %s: %s" % [Controls.key("move"), Controls.key("use"), "next" if n < count() - 1 else "shut it"], 21, UI.DIM)


class Album extends Pages:
	## Fifteen years of photos of a lady and her dog.
	const P := [["2006", "Duchess. Eight weeks. She ate the ribbon."], ["2008", "BEST IN SHOW! She ate the ribbon."], ["2011", "My good old girl."], ["2011", "The park. We always go to the park."], ["2014", "At the lake. She wouldn't come out of the water."], ["2017", "Somebody ran off SO fast. She only wanted to say hello."], ["last week", "She likes this spot."]]

	func count() -> int:
		return P.size()

	var seen := {} # the photos, once they've been looked at

	## What's in the picture, apart from who's in it.
	func _photo(z: Vector2) -> Scenery:
		var sky: Color = [Color("c89aa8"), Color("b8443a"), Color("a88a6a"), Color("9ac0d8"), Color("a8c8d8"), Color("a8b8c8"), Color("d8a878")][n]
		var s := Scenery.new(self, z, 200, {"sky": sky, "tilt": 16.0})
		if n < 3: s.sheltered() # indoors, those are
		match n:
			0, 2:
				s.wall(sky, 8, Color("e8dcc8")).ground([Color("8a5a6a"), Color(), Color("7a5a40")][n], 4 if n == 0 else 1)
				s.prop("couch", 90 if n == 0 else 380, 210)
				if n == 2: s.m.cyl(s.floor_at(230, 285), 1.5, 1.6, 0.24, Color("b86a92"), 15, 0, 30).ball(s.floor_at(230, 285) + Vector3(0, 0.2, 0), Vector3(1.3, 0.14, 1.0), Color("d08ab0"), 15)
			1:
				s.wall(sky, 15).ground(Color("7a3030"), 4)
				for i in 13: s.m.gable(s.wall_at(20 + i * 38, 40, 0.05), Vector3(0.36, 0.3, 0.04), Color("e8c84a") if i % 2 else Color("f0ece0"))
			4:
				s.ground(Color("5a8aa8"), 19)
				s.m.box(s.floor_at(60, 300) + Vector3(0, 0.05, 0), Vector3(3.0, 0.2, 5.0), Color("6a9a5a"), 6)
				for i in 5: s.m.ball(s.far_at(60 + i * 100, 170, 6.0), Vector3(1.2, 0.9, 0.8), Color("4a7a4a"), 20)
			5:
				s.homes(1)
				s.m.box(s.floor_at(236, 290) + Vector3(0, 0.03, 0), Vector3(12, 0.06, 2.4), Color("6a6a70"), 7)
			6:
				s.ground(Color("7a9a5a"), 6)
				s.m.box(s.floor_at(236, 190) + Vector3(0, 0.75, 0), Vector3(1.4, 1.5, 0.3), Color("8a8a90"), 13).at(s.floor_at(236, 190) + Vector3(0, 1.5, -0.15), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.7, 0.7, 0.3, Color("8a8a90"), 13, 0, 24).at()
				for i in 4: s.m.ball(s.far_at(30 + i * 130, 170, 5.0), Vector3(1.0, 1.1, 0.8), Color("5a8a4a"), 20)
			_:
				s.ground(Color("6a9a5a"), 6)
				for i in 3: s.prop("tree", 60 + i * 190, 200, {}, i * 50.0, 0.8)
		return s

	func _dog(c: Vector2, s: float, old := false) -> void:
		Solid.stand(self, "dog %s" % old, c + Vector2(0, 74) * s, s, _dog_.bind(old), {"size": Vector2(220, 220), "low": 14.0, "yaw": -14.0})

	func _dog_(s_: Solid, old: bool) -> void:
		var up := Vector2(0, -74)
		var w := Color("f4f0ea") if not old else Color("dcd8d2")
		s_.deep = 40.0
		for x: float in [-34, -14, 14, 32]:
			s_.draw_line(up + Vector2(x, 20), up + Vector2(x, 66), w.darkened(0.08), 9)
			s_.draw_circle(up + Vector2(x, 66), 11, w)
		for q: Array in [[0, 0, 40], [-34, 6, 30], [34, -44, 26], [44, -70, 24], [-52, -22, 14]]: s_.draw_circle(up + Vector2(q[0], q[1]), q[2], w)
		s_.draw_circle(up + Vector2(66, -48), 11, w.darkened(0.05))
		s_.draw_circle(up + Vector2(76, -50), 5, Color("20202a"))
		s_.draw_circle(up + Vector2(52, -60), 4, Color("20202a"))
		s_.draw_circle(up + Vector2(26, -56), 15, w.darkened(0.1))
		s_.draw_arc(up + Vector2(36, -28), 21, 0.2, PI - 0.2, 14, Color("e0488a"), 8)
		s_.draw_circle(up + Vector2(44, -8), 6, Color("d8a840"))

	func collar(p: Vector2, s: float) -> void:
		Solid.stand(self, "collar", p, s, func(s_: Solid) -> void:
			s_.draw_set_transform(Vector2.ZERO, 0.5, Vector2(1, 0.45))
			s_.draw_arc(Vector2.ZERO, 22, 0, TAU, 24, Color("e0488a"), 7)
			s_.draw_set_transform(Vector2.ZERO)
			s_.draw_circle(Vector2(8, 13), 6, Color("d8a840")), {"low": 34.0})

	func _lady(c: Vector2, s: float) -> void: Dolls.draw(self, "Lady With A Leash", c + Vector2(0, 90) * s, 1.1 * s, {"face": 0.6})

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.68))
		var b := Rect2(area.position + Vector2(110, 0), Vector2(660, 530))
		draw_rect(b.grow(12), Color("8a3a5a"))
		draw_rect(b, Color("2a2428"))
		var f := Rect2(b.position + Vector2(70, 40), Vector2(520, 370))
		draw_rect(f, Color("f4f0e6"))
		var r := f.grow(-18)
		if not seen.has(n): seen[n] = _photo(r.size)
		seen[n].show(self, r.position)
		var c := r.get_center()
		match n:
			0: _dog(c + Vector2(0, 60), 0.8)
			1:
				_lady(c + Vector2(-110, 40), 1.0)
				_dog(c + Vector2(60, 62), 1.1)
				draw_circle(c + Vector2(180, 20), 26, Color("4a7ad0"))
				middle(c + Vector2(180, 28), "1st", 20, Color.WHITE, Kit.bold)
			2:
				_dog(c + Vector2(-10, 40), 0.95, true)
			3:
				_lady(c + Vector2(-120, 40), 1.0)
				draw_polyline(PackedVector2Array([c + Vector2(-96, 40), c + Vector2(-30, 70), c + Vector2(60, 58)]), Color("4a8a7a"), 4.0)
				collar(c + Vector2(76, 50), 1.1)
			4:
				for i in 3: draw_arc(c + Vector2(50, 88), 40 + i * 26, 0, TAU, 40, Color(1, 1, 1, 0.6 - i * 0.15), 3.0)
				collar(c + Vector2(50, 76), 1.1)
				_lady(c + Vector2(-150, 30), 0.8)
			5: # it's the Jogging Man
				Dolls.draw(self, "Jogging Man", c + Vector2(168, 128), 1.1, {"face": 1.0, "walk": 2.0})
				for i in 3: draw_line(c + Vector2(40 + i * 12, -20 + i * 30), c + Vector2(100 + i * 12, -20 + i * 30), Color(1, 1, 1, 0.6), 4.0)
				collar(c + Vector2(-90, 50), 1.2)
			6:
				_lady(c + Vector2(-150, 40), 0.9)
				collar(c + Vector2(90, 52), 1.2)
				for i in 4: draw_circle(c + Vector2(80 + i * 24, 128 - (i % 2) * 10), 5, Color("5a7a40")) # prints in the grass
		hand(b.position + Vector2(76, 446), P[n][0], 24, Color("f0a8c8"))
		hand(b.position + Vector2(76, 486), P[n][1], mini(fit(Kit.hand, P[n][1], 27, 556), int(27.0 * 556.0 / maxf(556.0, Kit.hand.get_string_size(P[n][1], HORIZONTAL_ALIGNMENT_LEFT, -1, 27).x))), Color("f0ece0"))
		middle(Vector2(b.end.x - 40, b.end.y - 18), "%d/%d" % [n + 1, P.size()], 18, UI.DIM)
		foot()


class Crayon extends Pages:
	## The kid's board, close to.
	const N := [["HE LIVES UNDER", "THE GROUND"], ["HE SHOUTS SOME", "WORDS. WHY?"], ["HE HAS A CAT WHO", "IS THE BOSS"], ["HE LOOKS AT THE", "SKY. SO DO I NOW"], ["HE SAID WRITE", "EVERYTHING DOWN"]]

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		draw_rect(area.grow(12), Color("8a6440"))
		draw_rect(area, Color("c89a64"))
		for i in 90: draw_circle(area.position + Vector2((i * 137) % 870 + 5, (i * 71) % 530 + 5), 2.0, Color(0.4, 0.25, 0.1, 0.25))
		var c := area.get_center() + Vector2(0, 6)
		var at_ := [Vector2(-300, -140), Vector2(300, -150), Vector2(-300, 130), Vector2(300, 120), Vector2(0, 206)]
		var col := [Color("f0e0a0"), Color("a8d0e8"), Color("e8b0c0"), Color("b8e0a8"), Color("f0ece0")]
		for i in 5: draw_line(c + at_[i] + Vector2(0, -34), c + Vector2(0, -60), Color("c83a3a"), 3.0)
		draw_rect(Rect2(c + Vector2(-110, -190), Vector2(220, 300)), Color("f8f6f0"))
		var w := func(pts: Array, k: Color, px := 9.0) -> void: # it's all in crayon
			for q in 2:
				var l := PackedVector2Array()
				for i in pts.size(): l.append(c + pts[i] + Vector2(sin(i * 5.0 + q * 2.0), cos(i * 3.0 + q)) * 3.0)
				draw_polyline(l, Color(k, 0.8), px)
		w.call([Vector2(-60, -98), Vector2(60, -98)], Color("20202a"), 14.0)
		w.call([Vector2(-34, -102), Vector2(-30, -146), Vector2(32, -144), Vector2(36, -102)], Color("20202a"), 14.0)
		draw_arc(c + Vector2(0, -62), 36, 0, TAU, 26, Color("e0a080"), 9.0)
		for x: float in [-13, 13]: draw_circle(c + Vector2(x, -68), 5, Color("20202a"))
		draw_arc(c + Vector2(0, -56), 14, 0.2, PI - 0.2, 12, Color("c83a3a"), 5.0)
		for i in 7: w.call([Vector2(-24 + i * 8, -34), Vector2(-26 + i * 9, -14)], Color("8a5a34"), 5.0)
		w.call([Vector2(-30, -10), Vector2(-52, 84), Vector2(52, 84), Vector2(30, -10)], Color("3a3a48"), 12.0)
		w.call([Vector2(-34, 10), Vector2(-82, -20)], Color("3a3a48"), 9.0)
		w.call([Vector2(34, 10), Vector2(84, -34)], Color("3a3a48"), 9.0)
		draw_circle(c + Vector2(88, -44), 11, Color("e8c040"))
		hand(c + Vector2(-92, -160), "WHO IS HE???", fit(Kit.hand, "WHO IS HE???", 27, 190), Color("c83a3a"))
		for i in 5:
			var q := Rect2(c + at_[i] + Vector2(-120, -44), Vector2(240, 92))
			draw_rect(q.grow(2), Color(0, 0, 0, 0.25))
			draw_rect(q, col[i])
			draw_circle(q.position + Vector2(120, 8), 6, Color("c83a3a"))
			hand(q.position + Vector2(14, 42), "%s\n%s" % N[i], mini(fit(Kit.hand, N[i][0], 23, 212), fit(Kit.hand, N[i][1], 23, 212)), Color("2a4a9a"))
		foot()


class Log extends Pages:
	## Thirty years, at a page every so often. A different hand for every night.
	const P := [
		["OCTOBER, 1994", [["There's a boy at the Plunketts' who sits up at the window. His dad's gone out, and he's not back.", "2a3a6a"], ["We can't fix that. But somebody can always be up when he's up.", "2a3a6a"], ["One night each. Barb doesn't need to know. DALE B.", "2a3a6a"]]],
		["1999", [["TUE. He's built something on the lawn. It fell over. He built it again. A PETERSON", "4a6a4a"], ["TUE. Same. A PETERSON (THE OTHER ONE)", "4a6a4a"], ["WED. He has read until four. I approve. Q.", "6a3a7a"], ["THU. He petted Duchess. He's a good boy. So's she.", "b84a7a"]]],
		["2007", [["MON. He's singing. I think it's singing. Nobody's in danger. DALE", "2a3a6a"], ["WED. It's raining, and he's out with a coat hanger. I've left an umbrella on the step. Q.", "6a3a7a"], ["THU. He thinks the umbrella is a warning. He's put it in a bag.", "b84a7a"]]],
		["2016", [["FRI. saw him! can't stop! light on! all g", "c8683a"], ["SAT. He told my son the sky's painted. My son's never been so happy.", "a84a4a"], ["MON. Light off. Light on. Light off. He's dropped something. Light on. DALE", "2a3a6a"]]],
		["EVERY SUNDAY SINCE 2001", [["SUN. Nobody needed. NORBERT'S OUT.", "2a3a6a"], ["Front lawn, 10 till 4. (He doesn't know he's on the list.)", "2a3a6a"], ["He saw the smoke at the Petersons'. He saw the cat in the drain. He's never missed one.", "4a6a4a"], ["Best we've got. Q.", "6a3a7a"]]],
	]

	func count() -> int:
		return P.size()

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.7))
		var r := Rect2(area.position + Vector2(100, -6), Vector2(680, 540))
		draw_rect(r.grow(14), Color("2a3a30"))
		sheet(r)
		for i in 15: draw_line(r.position + Vector2(20, 84 + i * 30), r.position + Vector2(660, 84 + i * 30), Color(0.4, 0.55, 0.8, 0.22), 1.0)
		draw_line(r.position + Vector2(76, 0), r.position + Vector2(76, 540), Color(0.8, 0.3, 0.3, 0.35), 2.0)
		hand(r.position + Vector2(92, 54), P[n][0], 30, Color("8a2a2a"))
		var y := 112.0
		var px := 27 # all of it has to go on the page
		var deep := func(s: String, k: int) -> float: return Kit.hand.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, 560, k).y + 26.0
		while Settings.large and px > 23 and P[n][1].reduce(func(sum: float, q: Array) -> float: return sum + deep.call(q[0], px), 0.0) > 440.0: px -= 1
		for q: Array in P[n][1]:
			hand(r.position + Vector2(92, y), q[0], px, Color(q[1]), 560)
			y += deep.call(q[0], px)
		foot()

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

	func _draw() -> void:
		frame(o.title, "%s: turn the wheels      %s: pull      %s: leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		draw_rect(Rect2(area.position + Vector2(70, 96), Vector2(740, 258)), Color("4a5058"))
		draw_rect(Rect2(area.position + Vector2(70, 96), Vector2(740, 258)), Color("2a2e34"), false, 5.0)
		for i in o.code.size():
			var r := _wheel(i)
			var up: bool = ended or no > 0.0 and set_[i] == o.code[i]
			draw_rect(r, Color("16181c"))
			for y: int in [-1, 0, 1]:
				middle(r.get_center() + Vector2(0, 20 + y * 58), str(posmod(set_[i] - y, 10)), 56 if y == 0 else 34, (UI.GREEN if up else UI.TEXT) if y == 0 else Color(0.64, 0.64, 0.68), Kit.bold)
			draw_rect(r, UI.GREEN if i == at_ else UI.LINE, false, 4.0 if i == at_ else 2.0)
			middle(Vector2(r.get_center().x, r.end.y + 30), o.under[i], 20, UI.DIM, Kit.bold)
		if not o.notes.is_empty():
			for i in o.notes.size():
				var q := Rect2(area.position + Vector2(98 + i * 116, 374), Vector2(104, 52))
				draw_rect(q, Color("f0ece0"))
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

	func _draw() -> void:
		frame("SHH (REPRISE)", "%s: hit it when the ring lands" % Controls.key("use"))
		# a padded room, and as many lights as he's earned
		var wall := Rect2(area.position + Vector2(20, 90), Vector2(840, 366))
		draw_rect(wall, Color("2e2438"))
		for y in 6:
			for x in 14: draw_rect(Rect2(wall.position + Vector2(x * 60 + 4, y * 61 + 4), Vector2(52, 53)), Color("392d46") if (x + y) % 2 else Color("342840"))
		var show_ := clampf(good / 12.0, 0.0, 1.0)
		for i in 4:
			var from := wall.position + Vector2(105 + i * 210, 0)
			var sway := sin(t * 1.7 + i * 1.4) * 70.0
			var glow := Color([Color("ff7ab0"), Color("7ad8ff"), Color("ffd86a"), Color("9affb0")][i], (0.05 + 0.2 * show_ + 0.12 * kick) if i < 1 + int(show_ * 3.0) else 0.0)
			draw_colored_polygon(PackedVector2Array([from + Vector2(-8, 0), from + Vector2(8, 0), from + Vector2(80 + sway * 0.35, 366), from + Vector2(-80 + sway * 0.35, 366)]), glow)
			draw_circle(from + Vector2(0, 5), 10, Color("15131a"))
		draw_rect(Rect2(wall.position + Vector2(28, 24), Vector2(104, 130)), Color("e8e0cc")) # the band
		draw_rect(Rect2(wall.position + Vector2(36, 32), Vector2(88, 76)), Color("1c1a22"))
		for i in 4: draw_circle(wall.position + Vector2(48 + i * 21, 66), 8, Color("ecc4aa"))
		for i in 2: draw_arc(wall.position + Vector2(107 + i * 8, 65), 4, 0, TAU, 12, Color.WHITE, 1.5) # her glasses
		draw_string(Kit.bold, wall.position + Vector2(36, 134), "THE LATE FEES", HORIZONTAL_ALIGNMENT_CENTER, 88, 14, Color("8a2a2a"))
		draw_rect(Rect2(wall.end - Vector2(148, 330), Vector2(112, 52)), Color("f0ece0")) # and what's on every wall of hers
		draw_string(Kit.title, wall.end - Vector2(148, 294), "QUIET", HORIZONTAL_ALIGNMENT_CENTER, 112, 28, Color("8a2a2a"))
		var c := area.get_center() + Vector2(sin(t * 60.0) * kick * 5.0, -10)
		for x: float in [-230.0, 230.0]: draw_line(c + Vector2(x, 60), c + Vector2(x * 1.1, 184), Color("9a9aa4"), 6)
		for i in DRUMS.size():
			var r := 86.0 if i == 2 else 58.0
			draw_circle(c + DRUMS[i], r + 6, Color("7a1e2c"))
			draw_circle(c + DRUMS[i], r, Color("f0ece0") if i < 3 else Color("d8a840"))
			draw_arc(c + DRUMS[i], r * 0.6, 0, TAU, 30, Color(0, 0, 0, 0.12), 3.0)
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
			draw_line(hand_, tip, Color("d8b078"), 7)
			draw_circle(tip, 6, Color("e8c890"))
			draw_circle(hand_, 15, Color("ecc4aa"))
			draw_line(hand_ + Vector2(z * 8, 12), hand_ + Vector2(z * 26, 34), Color("2b2a30"), 24)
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

	func _draw() -> void:
		frame("THE MAIL", "%s left: trash      right: keep" % Controls.key("move"))
		var c := area.get_center()
		# his hall: the door it's all come through, a can, and a clean corner of the table
		var r_ := Rect2(area.position + Vector2(20, 90), Vector2(840, 350))
		draw_rect(r_, Color("5a6a62"))
		for i in 14: draw_rect(Rect2(r_.position + Vector2(i * 60, 0), Vector2(30, 260)), Color("61726a"))
		draw_rect(Rect2(r_.position + Vector2(0, 260), Vector2(840, 90)), Color("6a4e38"))
		draw_rect(Rect2(r_.position + Vector2(290, 6), Vector2(260, 254)), Color("8a4a3a"))
		draw_rect(Rect2(r_.position + Vector2(290, 6), Vector2(260, 254)), Color("6a362a"), false, 6)
		for i in (n + 1) / 2: # what he's thrown away, up to the brim and over it
			var at := r_.position + Vector2(48 + (i * 37) % 84, 218 - (i * 23) % 26)
			draw_colored_polygon(PackedVector2Array([at, at + Vector2(34, -8), at + Vector2(38, 14), at + Vector2(4, 22)]), Color("f0e0a0").darkened((i % 3) * 0.08))
		draw_colored_polygon(PackedVector2Array([r_.position + Vector2(34, 220), r_.position + Vector2(146, 220), r_.position + Vector2(132, 334), r_.position + Vector2(48, 334)]), Color("8a929a"))
		for i in 4: draw_line(r_.position + Vector2(52 + i * 25, 226), r_.position + Vector2(58 + i * 21, 330), Color("747c84"), 4)
		draw_rect(Rect2(r_.position + Vector2(680, 250), Vector2(152, 14)), Color("b08a58"))
		for x: float in [692.0, 808.0]: draw_rect(Rect2(r_.position + Vector2(x, 264), Vector2(12, 78)), Color("8a6840"))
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

	func _dog(c: Vector2, s: float, old := false) -> void:
		var w := Color("f4f0ea") if not old else Color("dcd8d2")
		for q: Array in [[0, 0, 40], [-34, 6, 30], [34, -44, 26], [44, -70, 24], [-52, -22, 14]]: draw_circle(c + Vector2(q[0], q[1]) * s, q[2] * s, w)
		for x: float in [-34, -14, 14, 32]:
			draw_line(c + Vector2(x, 20) * s, c + Vector2(x, 66) * s, w.darkened(0.08), 9 * s)
			draw_circle(c + Vector2(x, 66) * s, 11 * s, w)
		draw_circle(c + Vector2(66, -48) * s, 11 * s, w.darkened(0.05))
		draw_circle(c + Vector2(76, -50) * s, 5 * s, Color("20202a"))
		draw_circle(c + Vector2(52, -60) * s, 4 * s, Color("20202a"))
		draw_circle(c + Vector2(26, -56) * s, 15 * s, w.darkened(0.1))
		collar(c + Vector2(34, -26) * s, s)

	func collar(p: Vector2, s: float) -> void:
		draw_set_transform(p, 0.5, Vector2(1, 0.45))
		draw_arc(Vector2.ZERO, 22 * s, 0, TAU, 24, Color("e0488a"), 7 * s)
		draw_set_transform(Vector2.ZERO)
		draw_circle(p + Vector2(8, 13) * s, 5 * s, Color("d8a840"))

	func _lady(c: Vector2, s: float) -> void:
		draw_colored_polygon(PackedVector2Array([c + Vector2(-30, 90) * s, c + Vector2(30, 90) * s, c + Vector2(20, -20) * s, c + Vector2(-20, -20) * s]), Color("4a8a7a"))
		draw_circle(c + Vector2(0, -44) * s, 24 * s, Color("e8c0a8"))
		for i in 7: draw_circle(c + Vector2(cos(PI + i * PI / 6.0) * 25, -50 + sin(PI + i * PI / 6.0) * 20) * s, 9 * s, Color("c8a8d8"))
		for x: float in [-9, 9]: draw_arc(c + Vector2(x, -44) * s, 7 * s, 0, TAU, 14, Color("e8c84a"), 2.5 * s)
		draw_arc(c + Vector2(0, -36) * s, 9 * s, 0.3, PI - 0.3, 10, Color("8a3a4a"), 3 * s)

	func _draw() -> void:
		grow(660)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.68))
		var b := Rect2(area.position + Vector2(110, 0), Vector2(660, 530))
		draw_rect(b.grow(12), Color("8a3a5a"))
		draw_rect(b, Color("2a2428"))
		var f := Rect2(b.position + Vector2(70, 40), Vector2(520, 370))
		draw_rect(f, Color("f4f0e6"))
		var r := f.grow(-18)
		var sky: Color = [Color("c89aa8"), Color("b8443a"), Color("a88a6a"), Color("9ac0d8"), Color("a8c8d8"), Color("a8b8c8"), Color("d8a878")][n]
		draw_rect(r, sky)
		var g := Rect2(r.position + Vector2(0, 230), Vector2(r.size.x, r.size.y - 230))
		draw_rect(g, [Color("8a5a6a"), Color("6a2a2a"), Color("7a5a40"), Color("6a9a5a"), Color("5a8aa8"), Color("6a6a70"), Color("7a9a5a")][n])
		var c := r.get_center()
		match n:
			0: _dog(c + Vector2(0, 60), 0.8)
			1:
				_lady(c + Vector2(-110, 40), 1.0)
				_dog(c + Vector2(60, 62), 1.1)
				draw_circle(c + Vector2(180, 20), 26, Color("4a7ad0"))
				middle(c + Vector2(180, 28), "1st", 20, Color.WHITE, Kit.bold)
			2:
				draw_rect(Rect2(c + Vector2(-130, 62), Vector2(250, 60)), Color("b86a92"))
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
				draw_set_transform(c + Vector2(170, 30), 0.25)
				draw_rect(Rect2(-16, -30, 32, 60), Color("f0a040"))
				draw_circle(Vector2(0, -50), 17, Color("d8a07c"))
				for i in 2: draw_line(Vector2(0, 28), Vector2(-40 + i * 76, 70), Color("d8a07c"), 10.0)
				draw_line(Vector2(0, -20), Vector2(38, -40), Color("d8a07c"), 8.0)
				draw_set_transform(Vector2.ZERO)
				for i in 3: draw_line(c + Vector2(40 + i * 12, -20 + i * 30), c + Vector2(100 + i * 12, -20 + i * 30), Color(1, 1, 1, 0.6), 4.0)
				collar(c + Vector2(-90, 50), 1.2)
			6:
				draw_rect(Rect2(c + Vector2(-60, -90), Vector2(110, 150)), Color("7a6a5a"))
				_lady(c + Vector2(-150, 40), 0.9)
				collar(c + Vector2(90, 52), 1.2)
				for i in 4: draw_circle(c + Vector2(80 + i * 24, 128 - (i % 2) * 10), 5, Color("5a7a40")) # prints in the grass
		hand(b.position + Vector2(76, 446), P[n][0], 24, Color("f0a8c8"))
		hand(b.position + Vector2(76, 486), P[n][1], fit(Kit.hand, P[n][1], 27, 556), Color("f0ece0"))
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

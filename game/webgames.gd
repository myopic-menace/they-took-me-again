class_name WebGames
## The four small games on the websites he goes to (net.gd). They're played on his own screen, under the glass, on a page of the same site.


class Site extends Mini:
	## His monitor, with a page on it that isn't for reading.
	const RED := Color("c02a22")
	const GREEN := Color("1c7a3a")
	const INK := Color("1a1a22")
	var url := ""
	var glass: Porthole.Glass

	func _ready() -> void:
		add_child(Porthole.Room.new())
		glass = Porthole.Glass.new()
		add_child(glass)
		super()

	func _process(dt: float) -> void:
		super(dt)
		glass.over(screen())

	func _fit() -> void: area = page()

	func screen() -> Rect2: return Rect2(size / 2 - Vector2(520, 330), Vector2(1040, 640))

	func page() -> Rect2: return Rect2(screen().position + Vector2(14, 74), Vector2(1012, 520))

	func mouse_at(e: InputEvent) -> Vector2: return Porthole.bent(super(e), screen())

	func bevel(r: Rect2, c: Color) -> void:
		draw_rect(r, c)
		draw_polyline([Vector2(r.position.x, r.end.y), r.position, Vector2(r.end.x, r.position.y)], c.lightened(0.6), 2)
		draw_polyline([Vector2(r.position.x, r.end.y), r.end, Vector2(r.end.x, r.position.y)], c.darkened(0.5), 2)

	## A button of the page's own, with the way to press for it, and room for a line underneath.
	func button(r: Rect2, way: int, words: String, c: Color, under := "") -> void:
		draw_rect(Rect2(r.position + Vector2(5, 5), r.size), Color(0, 0, 0, 0.25))
		bevel(r, c)
		var ink := Color.WHITE if c.get_luminance() < 0.55 else INK
		var mid := r.get_center() + Vector2(18, 10 if under == "" else -4)
		arrow(Vector2(r.position.x + 30, r.get_center().y), way, 0.62, ink)
		middle(mid, words, 31, ink, Kit.pc)
		if under != "": middle(mid + Vector2(0, 30), under, 25, Color(ink, 0.85), Kit.pc)

	func arrow(c: Vector2, way: int, k: float, col: Color) -> void:
		var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT, Vector2.DOWN][way]
		var side := d.orthogonal()
		draw_colored_polygon([c + d * 26 * k, c + side * 20 * k, c - side * 20 * k], col)
		draw_line(c, c - d * 24 * k, col, 13 * k)

	## The window, with an empty page in it. The rest goes on top.
	func site(title: String, hint: String, bg: Color) -> void:
		if top_line == "": top_line = title
		pivot_offset = size / 2
		scale = Vector2.ONE * (minf(size.x / 1114.0, size.y / 712.0) if Settings.large else 1.0)
		var s := screen()
		var grey := Color("bcb8ac")
		draw_rect(s, Color("2f6f74"))
		bevel(Rect2(s.position + Vector2(4, 4), s.size - Vector2(8, 8)), grey)
		draw_rect(Rect2(s.position + Vector2(8, 8), Vector2(s.size.x - 16, 28)), Color("23306e"))
		draw_string(Kit.pc, s.position + Vector2(18, 30), "Web - Interweb Navigator", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)
		draw_rect(Rect2(s.position + Vector2(14, 40), Vector2(1012, 32)), Color("d8d4c8"))
		draw_string(Kit.pc, s.position + Vector2(24, 63), "http://" + url, HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("2a2824"))
		draw_rect(page(), bg)
		hint = Controls.tidy(hint)
		var px := 26
		while px > 20 and Kit.pc.get_string_size(hint, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 1000.0: px -= 1
		draw_string(Kit.pc, Vector2(s.position.x + 20, s.end.y - 11), hint, HORIZONTAL_ALIGNMENT_LEFT, -1, px, INK)

	## Its name across the top, and what's being counted on the right.
	func heading(title: String, c: Color, ink: Color, count := "") -> void:
		var p := page()
		draw_rect(Rect2(p.position, Vector2(p.size.x, 58)), c)
		text(p.position + Vector2(26, 42), title, 42, ink, Kit.pc)
		if count != "": text(p.position + Vector2(p.size.x - 26 - Kit.pc.get_string_size(count, HORIZONTAL_ALIGNMENT_LEFT, -1, 30).x, 39), count, 30, ink, Kit.pc)

	## What's behind it all, the same as on the site's other pages (Websites.paper), and only as far as the page goes.
	func paper(kind: String) -> void:
		var p := page()
		match kind:
			"lines": for i in range(1, 12): draw_line(p.position + Vector2(0, i * 44), Vector2(p.end.x, p.position.y + i * 44), Color("d0caba"), 2)
			"dots":
				for y in 13: for x in 25: draw_circle(p.position + Vector2(20 + (x + y % 2 * 0.5) * 40, 20 + y * 40), 4, Color("d4dcf4"))
			"rays":
				var m := p.position + Vector2(506, 236)
				var all := PackedVector2Array([p.position, Vector2(p.end.x, p.position.y), p.end, Vector2(p.position.x, p.end.y)])
				for i in 20:
					var ray := PackedVector2Array([m, m + Vector2.from_angle(i * TAU / 20 + t * 0.25) * 900, m + Vector2.from_angle((i + 0.5) * TAU / 20 + t * 0.25) * 900])
					for q in Geometry2D.intersect_polygons(ray, all): draw_colored_polygon(q, Color("6c2c7e"))

	func time_left(at: Vector2, w: float, k: float, c: Color) -> void:
		draw_rect(Rect2(at, Vector2(w, 18)), Color(0, 0, 0, 0.18))
		draw_rect(Rect2(at + Vector2(2, 2), Vector2((w - 4) * clampf(k, 0, 1), 14)), c)
		draw_rect(Rect2(at, Vector2(w, 18)), Color(INK, 0.6), false, 2)


## A hat, or what somebody's wearing for one, standing on nothing, about a meter wide.
static func hat(kind: String, c: Color) -> Node3D:
	var b := Kit.Mesher.new()
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var band := Color("8a2f36")
	match kind:
		"fedora", "trilby":
			var wide := 0.62 if kind == "fedora" else 0.4
			b.cyl(v.call(0, 0, 0), wide, wide * 0.98, 0.035, c.darkened(0.12), 15, 0, 28)
			if kind == "trilby": # turned up at the back
				for i in 9: b.at(Vector3.ZERO, v.call(0, i * 16 - 64, 0)).box(v.call(0, 0.07, -0.39), v.call(0.13, 0.13, 0.03), c.darkened(0.12), 15).at()
			b.cyl(v.call(0, 0.03, 0), 0.31, 0.25, 0.36, c, 15, 0, 24).cyl(v.call(0, 0.03, 0), 0.318, 0.312, 0.1, band, 0, 0, 24)
			for x: float in [-0.11, 0.11]: b.ball(v.call(x, 0.385, 0.0), v.call(0.13, 0.07, 0.23), c, 15)
			b.box(v.call(0.3, 0.09, 0.09), v.call(0.05, 0.11, 0.12), band.lightened(0.12))
		"bowler":
			b.cyl(v.call(0, 0, 0), 0.44, 0.45, 0.04, c.darkened(0.12), 0, 0, 26).ball(v.call(0, 0.08, 0), v.call(0.31, 0.34, 0.31), c, 0, 0, 14, 24).cyl(v.call(0, 0.03, 0), 0.318, 0.315, 0.09, band, 0, 0, 24)
		"cone":
			b.box(v.call(0, 0.03, 0), v.call(0.72, 0.06, 0.72), Color("d85f18")).cyl(v.call(0, 0.06, 0), 0.26, 0.17, 0.26, Color("ff7a2a"), 0, 0, 20).cyl(v.call(0, 0.32, 0), 0.17, 0.11, 0.17, Color("f4f0e8"), 0, 0, 20).cyl(v.call(0, 0.49, 0), 0.11, 0.04, 0.22, Color("ff7a2a"), 0, 0, 20)
		"pie":
			b.cyl(v.call(0, 0, 0), 0.36, 0.48, 0.16, Color("b0b4ba"), 0, 0, 24).ball(v.call(0, 0.15, 0), v.call(0.46, 0.13, 0.46), Color("a83a34"), 0, 0, 10, 24)
			for i in 5:
				var z := -0.32 + i * 0.16
				b.box(v.call(0, 0.25 - absf(z) * 0.24, z), v.call(1.8 * sqrt(0.24 - z * z), 0.05, 0.08), Color("d89a4a")).box(v.call(z, 0.26 - absf(z) * 0.24, 0), v.call(0.08, 0.05, 1.8 * sqrt(0.24 - z * z)), Color("e0a858"))
			for i in 22: b.ball(v.call(cos(i * TAU / 22) * 0.46, 0.17, sin(i * TAU / 22) * 0.46), v.call(0.075, 0.05, 0.075), Color("d89a4a"))
		"cat": # asleep, with his chin on his paws
			var f := Color("d8883a")
			b.ball(v.call(0.1, 0.18, 0), v.call(0.46, 0.21, 0.3), f, 6, 0, 12, 20).ball(v.call(-0.34, 0.2, 0.14), v.call(0.19, 0.16, 0.17), f.lightened(0.06), 6, 0, 10, 16)
			for x: float in [-0.44, -0.26]: b.cyl(v.call(x, 0.31, 0.14), 0.06, 0.0, 0.12, f, 0, 0, 6).box(v.call(x + 0.01, 0.21, 0.305), v.call(0.07, 0.014, 0.02), Color("3a2a1a"))
			b.ball(v.call(-0.35, 0.16, 0.31), v.call(0.03, 0.02, 0.02), Color("e08a8a"))
			for i in 4: b.box(v.call(-0.02 + i * 0.13, 0.375 - absf(i - 1.0) * 0.012, 0.02), v.call(0.045, 0.03, 0.26), f.darkened(0.25))
			for i in 9: b.ball(v.call(0.52 - i * 0.085, 0.06, 0.12 + 0.22 * sin(i * 0.36)), v.call(0.07, 0.06, 0.06), f.darkened(0.12))
		"lamp":
			b.cyl(v.call(0, 0, 0), 0.45, 0.22, 0.46, Color("f0d8a0"), 0, 0.55, 24).cyl(v.call(0, -0.01, 0), 0.462, 0.45, 0.04, Color("b08a4a"), 0, 0, 24).cyl(v.call(0, 0.44, 0), 0.226, 0.22, 0.03, Color("b08a4a"), 0, 0, 24).ball(v.call(0, 0.53, 0), v.call(0.04, 0.05, 0.04), Color("d8b040"))
			for i in 24: b.ball(v.call(cos(i * TAU / 24) * 0.44, -0.04, sin(i * TAU / 24) * 0.44), v.call(0.02, 0.05, 0.02), Color("d8b040"))
		"saucer":
			b.ball(v.call(0, 0.22, 0), v.call(0.6, 0.11, 0.6), Color("9aa4ac"), 0, 0, 10, 28).ball(v.call(0, 0.3, 0), v.call(0.25, 0.22, 0.25), Color("a0f0e0"), 0, 0.4, 12, 20).cyl(v.call(0, 0.07, 0), 0.2, 0.3, 0.06, Color("6a747c"), 0, 0.2, 20)
			for i in 10: b.ball(v.call(cos(i * TAU / 10) * 0.52, 0.22, sin(i * TAU / 10) * 0.52), Vector3.ONE * 0.045, Color("ffe08a"), 0, 1.2)
		"pan": # the right way up for frying, and the wrong way for wearing
			b.cyl(v.call(-0.1, 0, 0), 0.32, 0.4, 0.13, Color("3a3a40"), 0, 0, 26).cyl(v.call(-0.1, 0.12, 0), 0.36, 0.36, 0.015, Color("22222a"), 0, 0, 26).bar(v.call(0.26, 0.1, 0.08), v.call(0.74, 0.18, 0.2), 0.045, Color("2a2a2e"))
	return Kit.show(b.done())


class Hats extends Site:
	## Is it a fedora? Left for fedora, up for trilby, right for neither.
	const ASK := [["fedora", "That's a fedora. The brim's a porch."], ["trilby", "Trilby. Narrow. Proud. Misunderstood."], ["pie", "That's a pie. Somebody's WEARING a pie."], ["bowler", "Bowler. For men who say \"hm\"."], ["cat", "That's a cat. It's asleep. Don't move."], ["lamp", "That's a lamp. That's how Steve got in."], ["cone", "That's a cone. It's keeping something out."], ["saucer", "That's a CRAFT! That's an actual... it's gone."], ["pan", "That's a pan. I've worn it. I don't recommend it."]]
	var deal: Array = []
	var i := 0
	var good := 0
	var left := 4.0
	var show_ := 0.0
	var was := false
	const TINTS := ["2c2a32", "7a5a3a", "5a6a4a", "8a8a94", "6a3a3a"]

	func matters() -> int: return 2

	func begin() -> void:
		url = "www.brimwatch.web/exam"
		for k in 10:
			var a: Array = ASK[0] if k % 3 == 0 else ASK[1] if k % 3 == 1 else ASK[2 + randi() % 7]
			deal.append([a, Color(TINTS[randi() % 5])])
		deal.shuffle()

	func auto() -> void:
		if show_ <= 0.0 and i < deal.size(): answer({"fedora": 0, "trilby": 1}.get(deal[i][0][0], 2))

	func step(dt: float) -> void:
		if t < 0.6: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0:
				i += 1
				left = maxf(1.6, 4.0 - i * 0.25)
				if i >= deal.size():
					i = deal.size() - 1
					G.looked["brimbest"] = maxi(good, int(G.looked.get("brimbest", 0)))
					end(good / 10.0, 1.6)
					show_ = 99.0
			return
		left -= dt
		if left <= 0.0: answer(-1)

	func answer(k: int) -> void:
		was = k == int({"fedora": 0, "trilby": 1}.get(deal[i][0][0], 2))
		if was: good += 1
		Sound.play("good" if was else "bad", -4.0)
		show_ = 0.35 if robot else 1.5

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or show_ > 0.0: return
		for q: Array in [["g_left", 0], ["g_up", 1], ["g_right", 2]]:
			if e.is_action_pressed(q[0]):
				get_viewport().set_input_as_handled()
				answer(q[1])
				return
		if e is InputEventMouseButton and e.pressed:
			for k in 3:
				if slot(k).has_point(mouse_at(e)): answer(k); return

	func slot(k: int) -> Rect2:
		return Rect2(page().position + Vector2(36 + k * 320, 424), Vector2(300, 74))

	func _draw() -> void:
		site("THE BRIMWATCH EXAM", "Left, up, right. Look at the brim.", Color("ece8dc"))
		var p := page()
		paper("lines")
		heading(top_line, Color("5a2a2a"), Color("f4e8d0"), "%d of 10" % good)
		var r := Rect2(p.position + Vector2(196, 74), Vector2(620, 262))
		if ready_ < deal.size(): # they're all made before they're needed, one at a time
			_case(ready_, r.size).show(self, Vector2(-9000, 0))
			ready_ += 1
		var s := _case(i, r.size)
		WebPics._moves(s, "it", func(n: Node3D) -> void: n.rotation_degrees.y = -14.0 + 20.0 * sin(t * 1.3))
		s.show(self, r.position)
		draw_rect(r, Color("5a2a2a"), false, 4)
		time_left(p.position + Vector2(196, 346), 620, left / maxf(1.6, 4.0 - i * 0.25), Color("c8862a"))
		if show_ > 0.0:
			var said: String = deal[i][0][1] if show_ < 50 else ("PERFECT. They're sending a certificate." if good == 10 else "%d of 10. %s" % [good, "I taught them half of this." if good > 6 else "The light was bad."])
			middle(p.position + Vector2(506, 402), said, 31, INK if show_ > 50 else GREEN if was else RED, Kit.pc)
		for k in 3: button(slot(k), k, ["FEDORA", "TRILBY", "NEITHER"][k], Color("5a2a2a"))

	var ready_ := 0

	## One of them on its stand, in the exam room.
	func _case(k: int, z: Vector2) -> Scenery:
		var kind: String = deal[k][0][0]
		var c: Color = deal[k][1]
		return Porthole.scene(self, "%s_%s" % [kind, c.to_html(false) if kind in ["fedora", "trilby", "bowler"] else ""], z, 214, {"per": 250.0, "tilt": 14.0, "dim": 1.2}, func(s: Scenery) -> void:
			s.wall(Color("c8b48a"), 8, Color("8a5a3a")).ground(Color("7a5434"), 1)
			s.m.cyl(s.floor_at(z.x / 2, 232), 0.36, 0.32, 0.12, Color("5a3a28"), 1, 0, 28).cyl(s.floor_at(z.x / 2, 232) + Vector3(0, 0.12, 0), 0.33, 0.33, 0.02, Color("24402c"), 0, 0, 28)
			for x: float in [0.1, 0.9]: s.m.box(s.wall_at(z.x * x, 84, 0.02), Vector3(0.34, 0.42, 0.03), Color("5a3a28")).box(s.wall_at(z.x * x, 84, 0.04), Vector3(0.27, 0.35, 0.02), Color("f0e8d4"))
			WebPics._own(s, "it", s.put(WebGames.hat(kind, c), s.floor_at(z.x / 2, 232) + Vector3(0, 0.15, 0))))


class Popups extends Site:
	## Offers come up faster than anybody could want a mattress. Press the way the top one points, or click its cross.
	const SAY := ["YOU ARE THE 1,000,000th SLEEPER", "HOT SINGLE BEDS IN YOUR AREA", "YOUR PILLOW IS OUT OF DATE", "ARE YOU SURE YOU WANT TO CLOSE?", "ARE YOU SURE YOU'RE SURE?", "BUY ONE, GET NINE", "IT'S LUMPY. IT'S LOVELY", "THE KING HAS SEEN YOUR BED", "FREE SPRING! (ONE SPRING)", "CLOSE THIS TO OPEN ANOTHER", "DOCTORS HATE LYING DOWN", "WHY ARE YOU STILL AWAKE?", "CONGRATULATIONS! MATTRESS!", "THIS ISN'T A POPUP. LOOK CLOSER", "YOUR COMPUTER MAY BE FIRM", "HELP. I'M IN THE SPRINGS"]
	const WAYS := ["g_left", "g_up", "g_right", "g_down"]
	var stack: Array = [] # [place, way, words, tint, age]
	var next := 0.4
	var shut_ := 0
	var made := 0
	var running := 0
	const ALL := 26
	const FULL := 8

	func matters() -> int: return 2

	func begin() -> void: url = "www.mattress-kingdom.web/offers"

	func spawn() -> void:
		made += 1
		stack.append([Vector2(randf_range(30, 540), randf_range(74, 334)), randi() % 4, Fresh.of(SAY), Color.from_hsv(randf(), 0.5, 0.95), 0.0])
		Sound.play("tick", -4.0)

	func auto() -> void:
		if not stack.is_empty(): press(stack.back()[1])

	func step(dt: float) -> void:
		if ended: return
		for s: Array in stack: s[4] += dt
		next -= dt
		if next <= 0.0 and made < ALL:
			spawn()
			next = maxf(0.34, 1.15 - made * 0.035) * Settings.by(1.3, 1.0)
		if stack.size() >= FULL:
			_out(false)
		elif made >= ALL and stack.is_empty():
			_out(true)

	func _out(won: bool) -> void:
		G.looked["popbest"] = maxi(shut_, int(G.looked.get("popbest", 0)))
		Sound.play("win" if won else "bad")
		stack.append([Vector2(286, 190), 0, "YOU'VE BOUGHT NOTHING. HOW?" if won else "YOU'VE BOUGHT A MATTRESS", Color("ffe060"), 0.0])
		end(1.0 if won else 0.3, 1.8)

	func press(way: int) -> void:
		if stack.is_empty(): return
		if stack.back()[1] == way:
			stack.pop_back()
			shut_ += 1
			running += 1
			if running % 10 == 0: poof(area.position + Vector2(506, 250), "%d IN A ROW" % running, UI.AMBER, 20, "paper")
			Sound.play("key", -2.0, 1.0 + minf(running, 20) * 0.02)
		else:
			running = 0
			Sound.play("bad", -8.0)
			if made < ALL + 6: spawn()

	func box(s: Array) -> Rect2:
		return Rect2(page().position + s[0], Vector2(440, 166))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		for k in 4:
			if e.is_action_pressed(WAYS[k]):
				get_viewport().set_input_as_handled()
				press(k)
				return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in range(stack.size() - 1, -1, -1):
				var r := box(stack[i])
				if Rect2(r.end.x - 44, r.position.y, 44, 40).has_point(mouse_at(e)):
					stack.remove_at(i); shut_ += 1; Sound.play("key", -2.0)
					return
				if r.has_point(mouse_at(e)): return

	func _draw() -> void:
		site("MATTRESS KINGDOM", "Press the way the top one points. Don't let them pile up.", Color("5a2070"))
		var p := page()
		paper("rays")
		var bed := Rect2(p.position + Vector2(196, 86), Vector2(620, 300))
		WebPics.draw(self, "bed", bed, t)
		draw_rect(bed, Color("f0c840"), false, 5)
		heading(top_line, Color("3a1048"), Color("ffd84a"), "Closed: %d" % shut_)
		for i in FULL: draw_rect(Rect2(p.position + Vector2(478 + i * 34, 16), Vector2(26, 26)), Color("ff4a3a") if i < stack.size() else Color("6c2c7e"))
		for i in stack.size():
			var s: Array = stack[i]
			var r := box(s)
			var top := i == stack.size() - 1
			var k := clampf(s[4] * 8, 0.3, 1.0)
			r = Rect2(r.get_center() - r.size * k / 2, r.size * k)
			draw_rect(Rect2(r.position + Vector2(7, 7), r.size), Color(0, 0, 0, 0.4))
			bevel(r, Color("d0ccc0") if top else Color("8a877e"))
			if k < 1.0: continue
			draw_rect(Rect2(r.position + Vector2(5, 5), Vector2(r.size.x - 10, 32)), Color("23306e") if top else Color("4a4a5a"))
			draw_string(Kit.pc, r.position + Vector2(14, 29), "SPECIAL OFFER", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)
			var x := Rect2(r.end.x - 38, r.position.y + 8, 28, 26)
			bevel(x, Color("d8d4c8"))
			draw_string(Kit.pc, x.position + Vector2(9, 20), "x", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, INK)
			var body := Rect2(r.position + Vector2(5, 41), r.size - Vector2(10, 46))
			draw_rect(body, s[3] if top else (s[3] as Color).darkened(0.35))
			draw_string(Kit.pc, Vector2(body.get_center().x - Kit.pc.get_string_size(s[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 27).x / 2, body.position.y + 34), s[2], HORIZONTAL_ALIGNMENT_LEFT, -1, 27, INK)
			if top and not ended: arrow(Vector2(body.get_center().x, body.position.y + 78), s[1], 1.1, Color("a01030"))


class Flame extends Site:
	## The comments under Brad's video. Everything anybody's ever typed has exactly one correct answer.
	const ANSWERS := [["\"ok.\"", "for SHOUTING"], ["40 LINKS", "for \"source?\""], ["\"She says hi.\"", "for your mom"], ["LOCK IT", "for \"first\""]]
	const POSTS := [
		[0, "THE EARTH IS A SHAPE AND I'LL FIGHT YOU"], [0, "WAKE UP. IT'S TWO IN THE AFTERNOON"], [0, "NOBODY ASKED!!! (I ASKED)"], [0, "MY CAPS LOCK IS STUCK BUT ALSO I'M ANGRY"], [0, "HATS ARE JUST HAIR FOR COWARDS"], [0, "GAS! IT WAS GAS! LET IT GO!"],
		[1, "source?"], [1, "do you have a source for that source"], [1, "citation needed. for the hat"], [1, "interesting. says who"], [1, "link or it didn't happen"], [1, "peer reviewed? by which peer? you don't have one"],
		[2, "does your mom know you're on here"], [2, "your mom follows me and she's lovely"], [2, "go ask your mom about the lights lol"], [2, "your mom liked this comment"], [2, "saw your mom bowling. respect"], [2, "tell your mom thanks for the casserole"],
		[3, "first"], [3, "second"], [3, "first (edit: aw)"], [3, "who's watching in 2041"], [3, "like if you're breathing"], [3, "first to say first"]]
	const WAYS := ["g_left", "g_up", "g_right", "g_down"]
	var now_: Array = []
	var last := ""
	var left := 5.0
	var full := 5.0
	var run := 0
	var hurt := 0
	var glow := 0.0
	const GOAL := 24

	func matters() -> int: return 2

	func begin() -> void:
		url = "www.debunkd.web/brad/comments"
		deal()

	func deal() -> void:
		var q := now_
		while q == now_: q = POSTS[randi() % POSTS.size()]
		now_ = q
		full = maxf(1.25, 4.4 - run * 0.15) * Settings.by(1.5, 1.0)
		left = full

	func auto() -> void:
		press(now_[0])

	func step(dt: float) -> void:
		glow = maxf(0.0, glow - dt * 3)
		if ended or t < 0.8: return
		left -= dt
		if left <= 0.0: _miss("He's gone quiet, folks!")

	func _miss(why: String) -> void:
		hurt += 1
		last = why
		Sound.play("bad", -4.0)
		if hurt >= 3: _out()
		else: deal()

	func _out() -> void:
		G.looked["flamebest"] = maxi(run, int(G.looked.get("flamebest", 0)))
		end(minf(1.0, run / 12.0), 2.0)

	func press(k: int) -> void:
		if ended: return
		if k != now_[0]:
			_miss(["You \"ok\"ed THAT?", "Forty links. For what?", "Your mom doesn't say hi.", "You've locked the wrong thread."][k])
			return
		run += 1
		glow = 1.0
		poof(area.position + Vector2(506, 150), "%d WON" % run if run % 6 == 0 else "", UI.AMBER if run % 6 == 0 else UI.GREEN, 18 if run % 6 == 0 else 5)
		Sound.play("key", 0.0)
		last = [["They've deleted their account.", "Devastating.", "He's typing. He's stopped."], ["They're reading all forty.", "Link nineteen got them.", "One of them was a recipe."], ["She does say hi.", "They've said hi back.", "Now they're all chatting. It's lovely."], ["Locked. Swept. Mopped.", "Peace has been restored.", "And stay first."]][k][randi() % 3]
		if run >= GOAL: _out()
		else: deal()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8: return
		for k in 4:
			if e.is_action_pressed(WAYS[k]):
				get_viewport().set_input_as_handled(); press(k); return
		if e is InputEventMouseButton and e.pressed:
			for k in 4:
				if slot(k).has_point(mouse_at(e)): press(k); return

	func slot(k: int) -> Rect2:
		return Rect2(page().position + [Vector2(20, 318), Vector2(354, 262), Vector2(688, 318), Vector2(354, 420)][k], Vector2(304, 86))

	const FOLKS := [["7a5a3a", "e0b090", "3a2a20"], ["3a6a8a", "c89070", "1a1614"], ["8a3a4a", "ecc4aa", "c8a060"], ["4a7a4a", "8a5a40", "14100e"], ["6a5a9a", "e8c0a0", "8a4a2a"], ["c8902a", "d8a888", "6a6a70"], ["33343e", "f0d0b8", "b86a3a"]]

	func _draw() -> void:
		site("THE COMMENTS", "Everything on here has exactly one right answer.", Color("0f1a24"))
		var p := page()
		heading(top_line, Color("1a7ac8"), Color.WHITE, "Won: %d" % run)
		for i in 3: Websites.heart(self, p.position + Vector2(720 + i * 38, 28), 15, Color("ff5a5a") if i < 3 - hurt else Color("0f4a7a"))
		var r := Rect2(p.position + Vector2(26, 76), Vector2(960, 132))
		draw_rect(r, Color("f2efe2").lerp(Color("8affc8"), glow * 0.5))
		draw_rect(r, Color("1a7ac8"), false, 4)
		var n := run * 5 + hurt * 3 # a different one each time
		var f: Array = FOLKS[n % FOLKS.size()]
		var face := Rect2(r.position + Vector2(14, 14), Vector2(104, 104))
		draw_rect(face, Color.from_hsv(fmod(n * 0.31, 1.0), 0.35, 0.75))
		Dolls.bust(self, Dolls.stranger(Color(f[0]), Color(f[1]), Color(f[2])), face.position + Vector2(52, 48), 27, {"face": 0.5, "talk": not ended, "clip": face, "slot": str(n % FOLKS.size())})
		draw_rect(face, Color("4a463c"), false, 3)
		var x := r.position.x + 138
		text(Vector2(x, r.position.y + 34), "User%d" % (4100 + run * 37 + hurt * 5), 27, Color("6a665a"), Kit.pc)
		if not ended: text(Vector2(x, r.position.y + 76), now_[1], 34, INK, Kit.pc)
		else: text(Vector2(x, r.position.y + 76), "Comments have been turned off. By everyone." if run >= GOAL else "TruthHound_88 has gone to get a drink.", 34, RED, Kit.pc)
		time_left(Vector2(x, r.position.y + 98), 800, left / full, Color("c8862a"))
		middle(p.position + Vector2(506, 242), last, 29, Color("8affc8") if glow > 0 else Color("9ab0c0"), Kit.pc)
		for k in 4: button(slot(k), k, ANSWERS[k][0], Color("1a4a72"), ANSWERS[k][1])
		for q: Array in [["Norb", 150.0, 0.7], ["Brad", 862.0, -0.7]]: # the two of them, at it
			var box := Rect2(p.position + Vector2(q[1] - 60, 414), Vector2(120, 96))
			draw_rect(box, Color("24384a"))
			Dolls.bust(self, q[0], box.position + Vector2(60, 52), 27, {"face": q[2], "talk": glow > 0.0 if q[0] == "Norb" else glow <= 0.0 and not ended, "clip": box, "slot": "at it"})
			draw_rect(box, Color("1a7ac8"), false, 3)


class Bid extends Site:
	## Somebody else always wants it. A bid takes half a second to get there, and so does theirs.
	var price := 0
	var mine := false
	var clock := 22.0
	var theirs := -1.0 # when they'll come back
	var going := -1.0 # his bid, on its way
	var log_: Array = []
	var cash := 60
	const RIVALS := ["HatDad_OH", "Grandma_Wins", "xX_LotLizard_Xx", "BarnOwl3"]
	var who := ""

	func matters() -> int: return 1

	func begin() -> void:
		url = "www.bidbarn.web/lot"
		price = o.start
		who = "LuckyDuck_61" if o.get("cursed", false) else RIVALS[randi() % 4]
		log_ = ["%s bids $%d" % [who, price]]

	func auto() -> void:
		if clock > 1.2 and not robot_fast: clock = 1.2; robot_fast = true
		if clock < 0.95: press()
	var robot_fast := false

	func press() -> void:
		if ended or going > 0.0 or mine or price + 1 > cash + (99 if o.get("cursed", false) else 0): return
		going = 0.5
		Sound.play("key")

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		clock = maxf(0.0, clock - dt)
		if going > 0.0:
			going -= dt
			if going <= 0.0:
				price += 1
				mine = true
				log_.append("TruthHound_88 bids $%d" % price)
				Sound.play("good", -8.0)
				theirs = randf_range(0.7, 1.9) / float(o.wild) if clock > 0.0 else -1.0
		if theirs > 0.0:
			theirs -= dt
			if theirs <= 0.0 and clock > 0.0:
				price += 1 + (randi() % 2 if clock > 5.0 else 0)
				mine = false
				log_.append("%s bids $%d" % [who, price])
				Sound.play("bad", -10.0)
		if clock <= 0.0 and going <= 0.0:
			if o.get("cursed", false) and mine: # by a dollar, at the last second. EVERY time
				price += 1
				mine = false
				log_.append("%s bids $%d" % [who, price])
			if mine and o.id != "": G.looked[o.id] = 1
			Sound.play("win" if mine else "bad")
			end(1.0 if mine else 0.3, 2.4)

	func _input(e: InputEvent) -> void:
		if not ended and t > 1.0 and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			press()

	func _draw() -> void:
		site("BIDBARN", "%s bids a dollar more. It takes half a second." % Controls.key("use"), Color("e8ecf8"))
		var p := page()
		paper("dots")
		heading(top_line, Color("b8322a"), Color.WHITE)
		var r := Rect2(p.position + Vector2(26, 76), Vector2(400, 290))
		var s := _lot(r.size)
		WebPics._moves(s, "it", func(n: Node3D) -> void: n.rotation_degrees.y = t * 40.0)
		s.show(self, r.position)
		draw_rect(r, INK, false, 3)
		draw_multiline_string(Kit.pc, r.position + Vector2(0, 326), o.what, HORIZONTAL_ALIGNMENT_LEFT, 400, 33, 2, Color("1a2a8a"))
		var card := Rect2(p.position + Vector2(450, 76), Vector2(536, 424))
		draw_rect(Rect2(card.position + Vector2(5, 5), card.size), Color(0, 0, 0, 0.18))
		draw_rect(card, Color("fbfbff"))
		draw_rect(card, Color(INK, 0.45), false, 2)
		var x := card.position.x + 22
		var y := card.position.y
		text(Vector2(x, y + 32), "TIME LEFT", 26, Color("5a5a6a"), Kit.pc)
		text(Vector2(x, y + 88), "0:%04.1f" % clock, 62, RED if clock < 3.0 else INK, Kit.pc)
		text(Vector2(x + 290, y + 32), "PRICE", 26, Color("5a5a6a"), Kit.pc)
		text(Vector2(x + 290, y + 88), "$%d" % price, 62, GREEN if mine else INK, Kit.pc)
		text(Vector2(x, y + 124), "He's got $%d. It's in quarters." % cash if not o.get("cursed", false) else "He's got $41, and Mom's good scissors." if price <= 41 else "He's got $41. He's stopped counting.", 26, Color("5a5a6a"), Kit.pc)
		draw_rect(Rect2(x, y + 138, card.size.x - 44, 2), Color(INK, 0.3))
		var show := log_.slice(maxi(0, log_.size() - 6))
		for i in show.size():
			var me: bool = (show[i] as String).begins_with("Truth")
			text(Vector2(x, y + 172 + i * 34), show[i], 29, GREEN if me else RED, Kit.pc)
		var said := "SENDING..." if going > 0.0 else "YOU'RE WINNING. DON'T BREATHE" if mine and not ended else "" if price < cash or o.get("cursed", false) else "THAT'S ALL HIS QUARTERS."
		if ended: said = "SOLD! TO TRUTHHOUND_88!" if mine else "SOLD. TO %s." % who.to_upper()
		if said != "":
			var strip := Rect2(card.position + Vector2(2, 370), Vector2(card.size.x - 4, 52))
			draw_rect(strip, GREEN if mine or going > 0.0 else RED)
			middle(strip.get_center() + Vector2(0, 11), said, 32, Color.WHITE, Kit.pc)

	## What's going, turning around on a crate in somebody's barn.
	func _lot(z: Vector2) -> Scenery:
		return Porthole.scene(self, "lot", z, 190, {"per": 168.0, "tilt": 16.0, "dim": 1.2}, func(s: Scenery) -> void:
			s.wall(Color("8a4a3a"), 17).ground(Color("b08a5a"), 1)
			var at := s.floor_at(z.x / 2, 262)
			s.m.box(at + Vector3(0, 0.25, 0), Vector3(1.3, 0.5, 0.8), Color("c8b088"), 1)
			var n: Node3D
			if o.id == "won_string":
				var b := Kit.Mesher.new()
				b.box(Vector3(0, 0.2, 0), Vector3(0.86, 0.4, 0.56), Color("b08a50"))
				for i in 9: b.ball(Vector3(-0.3 + (i % 5) * 0.15, 0.43 + (i % 2) * 0.05, -0.13 + (i / 5) * 0.24), Vector3(0.13, 0.12, 0.13), Color.from_hsv(i * 0.13, 0.45, 0.9), 6)
				for i in 5: b.bar(Vector3(-0.3 + i * 0.15, 0.44, 0.28), Vector3(-0.34 + i * 0.17, 0.12 + (i % 3) * 0.08, 0.31), 0.014, Color.from_hsv(i * 0.23, 0.45, 0.9))
				n = Kit.show(b.done())
			elif o.id == "won_rock":
				var b := Kit.Mesher.new()
				b.ball(Vector3(0, 0.26, 0), Vector3(0.46, 0.3, 0.36), Color("8a8a90"), 12).ball(Vector3(0.18, 0.2, 0.14), Vector3(0.3, 0.22, 0.26), Color("7a7a82"), 12)
				b.ball(Vector3(-0.08, 0.46, 0.04), Vector3(0.3, 0.12, 0.26), Color("5a8a44"), 6).ball(Vector3(0.24, 0.38, 0.12), Vector3(0.16, 0.08, 0.14), Color("6a9a4c"), 6)
				n = Kit.show(b.done())
			else: n = WebGames.hat(o.pic, Color("8a6040") if o.id != "" else Color("d8c098"))
			WebPics._own(s, "it", s.put(n, at + Vector3(0, 0.52, 0))))

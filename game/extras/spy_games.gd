class_name SpyGames
extends RefCounted
## What Norb's spy gear is for (spy.gd): a decoder ring, a newspaper with holes in, a fingerprint kit, a dish for listening
## with, and a toy car with a camera on. Each gives one to three stars, or none for a mess.

const SCALE := 2 # everything real in these is drawn small and shown twice the size


## A little world of its own to stand things in, far away from everything.
static func world(m: Mini, sz: Vector2i, eye: Vector3, to: Vector3, tall: float, sky: Color, night := false) -> SubViewport:
	var v := SubViewport.new()
	v.size = sz
	v.own_world_3d = true
	v.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	m.add_child(v)
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.size = tall
	v.add_child(cam)
	cam.look_at_from_position(eye + Vector3(0, 1000, 0), to + Vector3(0, 1000, 0))
	var we := WorldEnvironment.new()
	we.environment = Environment.new()
	we.environment.background_mode = Environment.BG_COLOR
	we.environment.background_color = sky
	we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	we.environment.ambient_light_color = Color("7a80b0") if night else Color("a8b0b0")
	we.environment.ambient_light_energy = 0.7 if night else 0.62
	v.add_child(we)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, 35, 0)
	sun.light_color = Color("a8b8ff") if night else Color("fff0d0")
	sun.light_energy = 0.7 if night else 1.1
	sun.shadow_enabled = true
	v.add_child(sun)
	return v


static func stand(v: SubViewport, n: Node3D, x: float, z: float, turn := 0.0) -> Node3D:
	n.position = Vector3(x, 1000, z)
	n.rotation_degrees.y = turn
	v.add_child(n)
	return n


class Decode extends Mini:
	## Every word's been moved along the alphabet by a different amount. Turn the ring till it's a word.
	var words: Array = []
	var by_: Array = []
	var gone: Array = [] # letters that are smudged, till it's right
	var n := 0
	var r := 0
	var slips := 0
	var hold := 0.0
	var angle := 0.0
	var bad := 0.0
	var rest := 0.0

	func teach() -> Array: return ["Every letter's been moved along the alphabet.", "Turn the ring till the marked word is a real word.", "Each word's been moved by a different amount."]

	func begin() -> void:
		words = (o.msg as String).split(" ")
		for w: String in words:
			by_.append(randi_range(3, 23))
			var g_ := []
			if w.length() > 4 and not Settings.easy: g_.append(randi_range(1, w.length() - 1))
			gone.append(g_)

	func long() -> float:
		return words.size() * Settings.by(16.0, 10.0)

	func shown(i: int) -> String:
		if i < n: return words[i]
		var out := ""
		for k in (words[i] as String).length():
			var c: int = (words[i] as String).unicode_at(k) - 65
			out += "*" if k in gone[i] else char(65 + posmod(c + by_[i] - (r if i == n else 0), 26))
		return out

	func turn(d: int) -> void:
		r = posmod(r + d, 26)
		Sound.play("tick", -8.0)

	func lock_() -> void:
		if n >= words.size(): return
		if r == by_[n]:
			n += 1
			r = 0
			Sound.play("good", -4.0)
			if n == words.size():
				Sound.play("win")
				end(maxf(1.0, 3.0 - mini(slips, 2) - (1.0 if t > long() else 0.0)), 0.1 if robot else 2.2)
		else:
			slips += 1
			bad = 0.6
			Sound.play("bonk")

	func auto() -> void:
		if n < words.size():
			r = by_[n]
			lock_()

	func step(dt: float) -> void:
		bad -= dt
		angle = lerp_angle(angle, r * TAU / 26.0, 1.0 - exp(-dt * 16.0))
		if ended or robot: return
		var d := int(Input.is_action_pressed("g_right")) - int(Input.is_action_pressed("g_left"))
		if d == 0: hold = 0.0
		else:
			hold += dt
			if hold > 0.32:
				hold -= 0.085
				turn(d)

	func rolls() -> Array: return ["left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_right"): turn(1)
		elif e.is_action_pressed("g_left"): turn(-1)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_WHEEL_UP: turn(1)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_WHEEL_DOWN: turn(-1)
		elif Mini.pressed(e): lock_()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("THE DECODER RING", "%s: turn it     %s: that's a WORD" % [Controls.key("move"), Controls.key("use")])
		var p := Rect2(area.position + Vector2(24, 64), Vector2(832, 176))
		draw_rect(p, Color("efe6c8"))
		for i in 5: draw_line(p.position + Vector2(0, 30 + i * 34), p.position + Vector2(832, 30 + i * 34), Color(0.3, 0.4, 0.7, 0.18), 1.0)
		var at := p.position + Vector2(24, 62)
		for i in words.size():
			var s := shown(i)
			var wide := s.length() * 34.0
			if at.x + wide > p.end.x - 16: at = Vector2(p.position.x + 24, at.y + 62)
			if i == n: draw_rect(Rect2(at + Vector2(-6 + (sin(t * 60.0) * 6.0 if bad > 0.0 else 0.0), -40), Vector2(wide + 6, 52)), Color(0.85, 0.65, 0.15, 0.4))
			for k in s.length():
				var c := s[k]
				if c == "*": draw_circle(at + Vector2(k * 34 + 14, -13), 13.0, Color(0.25, 0.22, 0.3, 0.75))
				else:
					var px := roundi(38 / Kit.grown(Kit.bold)) # big as it is, and every letter the same
					draw_string(Kit.bold, at + Vector2(k * 34 + 14 - Kit.bold.get_string_size(c, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2, 0), c, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color("2a7a3a") if i < n else Color("8a2a2a") if i == n else Color(0.2, 0.2, 0.3, 0.72))
			at.x += wide + 30.0
		var c := area.position + Vector2(440, 366)
		draw_circle(c, 118.0, Color("8a6418"))
		draw_circle(c, 113.0, Color("e8c040"))
		draw_circle(c, 78.0, Color("b8862a"))
		draw_circle(c, 75.0, Color("c83a3a"))
		for i in 26:
			var a := -PI / 2 + i * TAU / 26.0
			middle(c + Vector2.from_angle(a) * 95.0 + Vector2(0, 7), char(65 + i), 20, Color("3a2408"), Kit.bold)
			middle(c + Vector2.from_angle(a + angle) * 61.0 + Vector2(0, 6), char(65 + i), 16, Color("ffe8b0"), Kit.bold)
		draw_circle(c, 44.0, Color("e8c040"))
		draw_circle(c, 40.0, Color("7a1a1a"))
		draw_circle(c, 17.0, Color("fff4d0")) # it's an eye
		draw_circle(c, 9.0, Color("1a1a1a"))
		draw_colored_polygon(PackedVector2Array([c + Vector2(-9, -130), c + Vector2(9, -130), c + Vector2(0, -114)]), UI.GREEN)
		text(area.position + Vector2(40, 310), "Agent: NORBERT, 7", 22, UI.TEXT, Kit.hand)
		text(area.position + Vector2(40, 342), "Word %d of %d" % [mini(n + 1, words.size()), words.size()], 22, UI.DIM)
		text(area.position + Vector2(40, 372), "Wrong: %d" % slips, 22, Color("ff8a6a") if slips else UI.DIM)
		bar(area.position + Vector2(640, 326), 190, 1.0 - t / long(), UI.GREEN if t < long() * 0.75 else UI.AMBER)
		text(area.position + Vector2(640, 316), "Before it gets cold", 19, UI.DIM)


class Tail extends Mini:
	## Follow somebody up the street. When he looks round, be a man with a newspaper.
	var LONG := 46.0
	var view: SubViewport
	var cam: Camera3D
	var him: Person
	var me: Person
	var sheet_: Node3D
	var x := 0.0
	var tx := 6.0
	var state := "walk" # walk, hm, look, stop
	var left := 3.0
	var up := 0.0 # how far up the paper is
	var want := false
	var seen := 0.0
	var lost := 0.0
	var slips := 0
	var n := 0
	var said := ""
	var said_t := 0.0
	var notes: Array = []
	var grace := 0.0
	var crowd := false # it's lunchtime, and there are people about

	func begin() -> void:
		LONG = o.get("long", 46.0)
		view = SpyGames.world(self, Vector2i(424, 196), Vector3(4, 5.0, 11.0), Vector3(4, 1.35, 0), 5.0, Color("26304a") if o.get("night") else Color("8ab0c8"), o.get("night", false))
		cam = view.get_child(0)
		crowd = LunchRush.rush() and not o.get("night", false) and o.get("where", "street") == "street"
		scene()
		if crowd:
			for i in 7:
				var by_ := Person.make(LunchRush.FOLK[i % LunchRush.FOLK.size()], Cast.look(LunchRush.FOLK[i % LunchRush.FOLK.size()]))
				view.add_child(by_)
				by_.position = Vector3(5.0 + i * LONG / 7.0, 1000, -0.55)
				by_.rotation.y = PI / 2 if i % 3 == 0 else -PI / 2
			say("It's lunchtime. There's a crowd. Nobody'll ever pick me out of this.")
		him = Person.make(o.him, o.get("look", Cast.look(o.him)))
		view.add_child(him)
		me = Person.make("Norb", Game.norb_look())
		view.add_child(me)
		sheet_ = Kit.prop("sp_sheet")
		me.add_child(sheet_)
		sheet_.position = Vector3(0, 1.32, 0.42)
		_place()

	## What they're walking along.
	func scene() -> void:
		SpyGames.stand(view, Kit.prop("sp_street", {"long": LONG + 22.0, "seed": int(o.get("seed", 1))}), LONG / 2 + 4, 0)
		for i in 9:
			SpyGames.stand(view, Kit.prop("lamppost"), i * 7.0 - 2.0, -0.95)
			SpyGames.stand(view, Kit.prop(["bin", "bush", "mailbox", "hydrant"][(i * 3 + int(o.get("seed", 1))) % 4]), i * 7.0 + 1.6, -0.9)

	func _place() -> void:
		him.position = Vector3(tx, 1000, 0)
		me.position = Vector3(x, 1000, 0.55)
		me.rotation.y = PI / 2
		sheet_.visible = up > 0.3
		me.pose = "hold" if up > 0.3 else "stand"
		cam.position.x = lerpf(x, tx, 0.5) + 0.6

	func by(a: float, b: float) -> float: return Settings.by(a, b)

	func auto() -> void: want = state in ["hm", "look"]

	func say(s: String) -> void:
		said = s
		said_t = 3.4

	func step(dt: float) -> void:
		said_t -= dt
		grace -= dt
		if ended: return
		if robot: dt *= 6.0
		else: want = Input.is_action_pressed("g_use") or Input.is_action_pressed("g_down") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		up = move_toward(up, 1.0 if want else 0.0, dt * (30.0 if robot else 5.0))
		var go := (Input.get_action_strength("g_right") - Input.get_action_strength("g_left") * 0.7) if not robot else 1.0 if tx - x > 5.0 else 0.0
		if up > 0.2: go *= 0.3
		x = clampf(x + go * 2.7 * dt, -2.0, tx - 1.0)
		me.speed = absf(go) * 2.7
		left -= dt
		him.speed = 0.0
		match state:
			"walk":
				tx += by(1.55, 1.85) * dt
				him.speed = 1.7
				him.rotation.y = lerp_angle(him.rotation.y, PI / 2, 1.0 - exp(-dt * 10.0))
				if n < 3 and tx > 6.0 + LONG * (n + 1) / 3.4:
					state = "stop"
					left = 3.2
					if tx - x < by(12.0, 10.0):
						notes.append(o.notes[n])
						say(o.notes[n])
						Sound.play("clue", -6.0)
					else:
						notes.append("")
						_slip("He did something. I was too far back to see what.")
					n += 1
				elif left <= 0.0:
					state = "hm"
					left = by(0.85, 0.6) + (0.25 if o.get("glasses") else 0.0)
					Sound.play("clunk", -14.0)
			"hm":
				him.rotation.y = lerp_angle(him.rotation.y, PI / 2 + sin(t * 9.0) * 0.4, 1.0 - exp(-dt * 10.0))
				if left <= 0.0:
					if randf() < 0.22: # it was nothing
						state = "walk"
						left = randf_range(1.2, 2.6)
					else:
						state = "look"
						left = randf_range(1.0, by(1.5, 2.2))
			"look":
				him.rotation.y = lerp_angle(him.rotation.y, -PI / 2, 1.0 - exp(-dt * 12.0))
				if up < 0.6 and grace <= 0.0: seen += dt * (1.6 if absf(go) > 0.1 else 1.0) * by(1.1, 1.7) * (0.55 if crowd else 1.0)
				if left <= 0.0:
					state = "walk"
					left = randf_range(1.8, by(4.6, 3.8))
			"stop":
				him.rotation.y = lerp_angle(him.rotation.y, PI, 1.0 - exp(-dt * 8.0))
				if left <= 0.0:
					state = "walk"
					left = randf_range(1.6, 3.0)
		if state != "look": seen = maxf(0.0, seen - dt * 0.5)
		if seen >= 1.0:
			seen = 0.0
			grace = 2.5
			_slip("He's SEEN me. I waved. Why did I wave?")
		if tx - x < (1.4 if crowd else 2.0) and grace <= 0.0:
			grace = 3.0
			_slip("Too close. I could smell his gum.")
		lost = lost + dt if tx - x > 11.5 else maxf(0.0, lost - dt * 2.0)
		if lost > 2.6:
			lost = 0.0
			x = tx - 7.0
			_slip("I've LOST him. ...No. There. I ran. Nobody saw me run.")
		_place()
		if n >= 3 and tx > LONG + 3.0:
			Sound.play("win")
			end(clampf(3.0 - slips, 0.0, 3.0), 0.1 if robot else 1.6)

	## What he says goes for a man, unless what he's written down says she.
	func them_(s: String) -> String:
		if not (o.notes as Array).any(func(w: String) -> bool: return "She" in w or "she's" in w): return s
		return s.replace("He's", "She's").replace("He did", "She did").replace(" him", " her").replace("his gum", "her gum")

	func _slip(why: String) -> void:
		slips += 1
		say(them_(why))
		Sound.play("bad")

	func _draw() -> void:
		frame("TAILING: " + (o.him as String).to_upper(), "%s: walk     hold %s: READ THE PAPER" % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(16, 60), Vector2(848, 392))
		draw_texture_rect(view.get_texture(), r, false)
		var k := r.size.x / view.size.x
		var h := cam.unproject_position(him.position + Vector3(0, 2.15, 0)) * k + r.position
		h.x = clampf(h.x, r.position.x + 24, r.end.x - 24) # he may be out of the picture already
		if state == "hm": middle(h, "?", 44, UI.AMBER, Kit.bold)
		elif state == "look": middle(h, "!" if up < 0.6 else "...", 44, Color("ff6a4a") if up < 0.6 else UI.DIM, Kit.bold)
		if up > 0.02: _paper(r)
		if seen > 0.02:
			bar(r.position + Vector2(300, 12), 248, seen, Color("ff6a4a"))
			if up < 0.3: draw_rect(Rect2(r.position + Vector2(300, 28), Vector2(248, 28)), Color(0, 0, 0, 0.75))
			if up < 0.3: middle(r.position + Vector2(424, 48), them_("He's looking RIGHT AT ME"), 20, Color("ff8a6a"))
		elif lost > 0.4: shout(r.position + Vector2(424, 34 if up < 0.3 else 90), them_("He's getting AWAY"), 24, UI.AMBER) # under the paper's name
		if said_t > 0.0:
			var ls := said
			draw_rect(Rect2(r.position + Vector2(0, 340), Vector2(848, 52)), Color(0, 0, 0, 0.72))
			middle(r.position + Vector2(424, 373), ls, 23 if ls.length() < 76 else 19, UI.TEXT)
		bar(area.position + Vector2(24, 466), 560, tx / (LONG + 3.0), UI.GREEN)
		for i in 3: draw_circle(area.position + Vector2(24 + 560 * (6.0 + LONG * (i + 1) / 3.4) / (LONG + 3.0), 474), 7.0, UI.GREEN if i < notes.size() and notes[i] != "" else Color("ff8a6a") if i < notes.size() else UI.DIM)
		text(area.position + Vector2(610, 481), "Slips: %d" % slips, 21, Color("ff8a6a") if slips else UI.DIM)

	## It comes up, and there's two holes in it.
	func _paper(r: Rect2) -> void:
		var top := r.position.y + r.size.y * (1.0 - up)
		var c := Color("e4dcc4")
		var hy := top + 96.0
		var end_ := r.end.y
		var parts := [Rect2(r.position.x, top, r.size.x, 96), Rect2(r.position.x, hy, 208, 124), Rect2(r.position.x + 378, hy, 92, 124), Rect2(r.position.x + 640, hy, 208, 124), Rect2(r.position.x, hy + 124, r.size.x, 400)]
		for q: Rect2 in parts:
			var cut := q.intersection(Rect2(r.position, r.size))
			if cut.size.y > 0.5: draw_rect(cut, c)
		if top + 70 < end_:
			middle(Vector2(r.get_center().x, top + 56), "THE PUDDING POST", 44, Color("2a2622"), Kit.bold)
			draw_line(Vector2(r.position.x + 20, top + 72), Vector2(r.end.x - 20, top + 72), Color("2a2622"), 2.0)
		for x_: float in [208.0, 470.0]:
			var hole := Rect2(r.position.x + x_, hy, 170, 124).intersection(r)
			if hole.size.y > 2.0: draw_rect(hole, Color("8a8068"), false, 4.0)
		for col in 4:
			for i in 14:
				var y := hy + 18.0 + i * 20.0
				if y > end_ - 6: break
				var a := r.position.x + 24.0 + col * 208.0
				var w := 172.0 - (i * 37 + col * 53) % 60
				var line := Rect2(a, y, w, 6)
				if i in [6, 7] and col in [1, 2]: continue # there's a headline there
				if i < 6 and parts.all(func(q: Rect2) -> bool: return not q.encloses(line)): continue
				draw_rect(line, Color(0.2, 0.18, 0.16, 0.3))
		if hy + 170 < end_ - 10: middle(Vector2(r.get_center().x, hy + 164), "MAN READS PAPER. \"IT'S NORMAL,\" HE SAYS", 26, Color("2a2622"), Kit.bold)


class Dusting extends Mini:
	## Brush the powder on, and see whose it is.
	const W := 56
	const H := 72
	var img: Image
	var tex: ImageTexture
	var mask: PackedFloat32Array
	var ridges: PackedFloat32Array
	var cards: Array = []
	var brush := Vector2(28, 40)
	var pick := -1 # which card he's on, or he's brushing
	var out_: Array = []
	var slips := 0
	var got := false
	var dirty := true
	var done_ := 0.0
	var said := ""

	## kind: 0 whorl, 1 loops to the left, 2 loops to the right, 3 arch, 4 spiral, 5 a paw. Then how it leans, how tight, and a scar.
	static func ink(p: Array, x: float, y: float) -> float:
		var u := (x - W * 0.5) / (W * 0.5)
		var v := (y - H * 0.5) / (H * 0.5)
		if int(p[0]) == 5: # that isn't a finger
			var toe := minf(minf(Vector2(u + 0.62, v + 0.12).length(), Vector2(u + 0.24, v + 0.52).length()), minf(Vector2(u - 0.24, v + 0.52).length(), Vector2(u - 0.62, v + 0.12).length()))
			return 1.0 if toe < 0.19 or Vector2(u * 1.1, (v - 0.35) * 1.5).length() < 0.5 else 0.0
		var edge := u * u + v * v * 0.94
		if edge > 1.0: return 0.0
		var lean: float = p[1]
		var cx := lean * 0.3
		var cy := -0.12
		var d := 0.0
		match int(p[0]):
			0: d = Vector2((u - cx) * 1.25, v - cy).length()
			4: d = Vector2((u - cx) * 1.25, v - cy).length() + Vector2(u - cx, v - cy).angle() / TAU * 0.26
			1, 2:
				var way := -1.0 if int(p[0]) == 1 else 1.0
				var s := u - cx - way * maxf(0.0, v - cy) * 0.75
				d = Vector2(s * 1.3, v - cy).length() if v < cy else absf(s) * 1.3
			3: d = v + 0.55 * exp(-pow((u - cx) * 2.4, 2.0)) + 2.0
		var ring := sin(d * TAU / (0.13 * float(p[2])))
		var scar: float = p[3]
		if scar > -9.0 and absf(u * sin(scar) + (v - 0.1) * cos(scar)) < 0.055: return 0.0
		return 1.0 if ring > -0.1 else 0.12

	func begin() -> void:
		mask.resize(W * H)
		ridges.resize(W * H)
		img = Image.create(W, H, false, Image.FORMAT_RGBA8)
		var right: Array = o.who[0]
		for y in H: for x in W: ridges[y * W + x] = ink(right[1], x, y)
		tex = ImageTexture.create_from_image(img)
		var l: Array = o.who.duplicate()
		l.shuffle()
		for q: Array in l:
			var im := Image.create(W, H, false, Image.FORMAT_RGBA8)
			im.fill(Color("f4eed8"))
			for y in H: for x in W: im.set_pixel(x, y, Color("f4eed8").lerp(Color("2a3a6a"), ink(q[1], x, y) * 0.9))
			cards.append([q, ImageTexture.create_from_image(im)])

	func shown() -> float:
		var a := 0.0
		for i in range(0, mask.size(), 7): a += minf(1.0, mask[i])
		return a / (mask.size() / 7.0)

	func dab(at: Vector2, k: float) -> void:
		for y in range(maxi(0, int(at.y) - 9), mini(H, int(at.y) + 10)):
			for x in range(maxi(0, int(at.x) - 9), mini(W, int(at.x) + 10)):
				var d := Vector2(x, y).distance_to(at) / 9.0
				if d < 1.0: mask[y * W + x] = minf(1.0, mask[y * W + x] + (1.0 - d) * k)
		dirty = true

	func auto() -> void:
		mask.fill(1.0)
		dirty = true
		for i in cards.size(): if cards[i][0] == o.who[0]: pick = i
		_say()

	func box_() -> Rect2: return Rect2(area.position + Vector2(40, 84), Vector2(W * 5, H * 5))

	func card(i: int) -> Rect2: return Rect2(area.position + Vector2(372 + (i % 3) * 162, 72 + (i / 3) * 204), Vector2(146, 190))

	func _say() -> void:
		if pick < 0 or pick in out_ or got: return
		if cards[pick][0] == o.who[0]:
			got = true
			Sound.play("win")
			said = o.yes
			end(maxf(1.0, 3.0 - slips - (1.0 if t > Settings.by(120.0, 70.0) else 0.0)), 0.1 if robot else 2.6)
		else:
			out_.append(pick)
			slips += 1
			Sound.play("bonk")
			said = ["Not a match. The lines go the other way.", "No. Close. You can't be CLOSE, with a finger.", "That's not it. I'd stake my hat on it. Not THIS hat."][slips % 3]

	func step(dt: float) -> void:
		if not ended and not robot and pick < 0:
			var v := Controls.stick()
			if v == Vector2.ZERO: v = Input.get_vector("g_left", "g_right", "g_up", "g_down")
			if v != Vector2.ZERO:
				brush = (brush + v * dt * 46.0).clamp(Vector2.ZERO, Vector2(W, H))
				dab(brush, dt * 5.0)
			elif box_().has_point(get_local_mouse_position()) and Input.get_last_mouse_velocity().length() > 10.0:
				brush = (get_local_mouse_position() - box_().position) / 5.0
				dab(brush, dt * 6.0)
		if dirty:
			dirty = false
			for y in H:
				for x in W:
					var k := mask[y * W + x]
					var dust := 0.08 * ((x * 7 + y * 13) % 5) / 5.0
					img.set_pixel(x, y, Color("4a3a30").lerp(Color("e8e4dc"), clampf(k * (ridges[y * W + x] * 0.85 + dust), 0.0, 1.0)))
			tex.update(img)

	func rolls() -> Array: return ["up", "down", "left", "right"] if pick >= 0 else []

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseMotion:
			var was := pick
			pick = -1
			for i in cards.size(): if card(i).has_point(mouse_at(e)): pick = i
			if pick != was and pick >= 0: Sound.play("tick", -14.0)
		elif e is InputEventMouseButton:
			if e.pressed and e.button_index == MOUSE_BUTTON_LEFT and pick >= 0: _say()
		elif e.is_action_pressed("g_use"):
			if pick < 0:
				pick = 0
				Sound.play("pick", -8.0)
			else: _say()
		elif e.is_action_pressed("g_back") and pick >= 0: pick = -1
		elif pick >= 0 and e.is_action_pressed("g_right"): pick = (pick + 1) % cards.size()
		elif pick >= 0 and e.is_action_pressed("g_left"):
			pick = pick - 1 if pick % 3 > 0 else -1 # back to the brush
		elif pick >= 0 and (e.is_action_pressed("g_down") or e.is_action_pressed("g_up")): pick = (pick + 3) % cards.size()
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("WHOSE IS THIS?", ("%s: brush     %s: look at the cards" if pick < 0 else "%s: choose     %s: it's THEM") % [Controls.key("move"), Controls.key("use")])
		var b := box_()
		Solid.table(self, Rect2(area.position + Vector2(16, 58), Vector2(330, 432)), Color("6a4e3a"))
		draw_rect(Rect2(b.position + Vector2(0, 5), b.size).grow(8), Color(0, 0, 0, 0.35))
		draw_rect(b.grow(8), Color("2a2220"))
		draw_texture_rect(tex, b, false)
		if pick < 0:
			var c := b.position + brush * 5.0
			Solid.stand(self, "brush", c, 1.0, func(k: Solid) -> void:
				k.deep = 20.0
				for z in 7: k.draw_line(Vector2(9, -14), Vector2(-14 + z * 4, 6 - z * 3), Color("f0ece0").darkened(0.06 * (z % 2)), 9.0)
				k.draw_line(Vector2(8, -12), Vector2(17, -26), Color("c8a040"), 17.0)
				k.draw_line(Vector2(17, -26), Vector2(48, -74), Color("8a5a30"), 10.0), {"size": Vector2(140, 130), "low": 24.0, "clip": Rect2(area.position + Vector2(16, 58), Vector2(330, 432))})
		middle(Vector2(b.get_center().x, b.end.y + 30), o.on, 22, UI.TEXT)
		for i in cards.size():
			var r := card(i)
			if i == pick: draw_rect(r.grow(4), UI.GREEN if got else UI.AMBER)
			draw_rect(r, Color("f4eed8"))
			draw_texture_rect(cards[i][1], Rect2(r.position + Vector2(25, 8), Vector2(96, 123)), false)
			var name_: String = cards[i][0][0]
			middle(Vector2(r.get_center().x, r.end.y - 28), name_, fit(Kit.hand, name_, 21 if name_.length() < 14 else 17, r.size.x - 10), Color("2a3a6a"), Kit.hand)
			if i in out_:
				draw_rect(r, Color(0.07, 0.08, 0.09, 0.62))
				draw_line(r.position + Vector2(20, 20), r.end - Vector2(20, 20), Color("c83a2a"), 6.0)
				draw_line(Vector2(r.end.x - 20, r.position.y + 20), Vector2(r.position.x + 20, r.end.y - 20), Color("c83a2a"), 6.0)
		middle(area.position + Vector2(615, 492), said if said != "" else o.what, 20, UI.AMBER if said != "" else UI.DIM)


class Listen extends Mini:
	## A dish, and a crowd. Keep it on whichever of the two is talking.
	var view: SubViewport
	var cam: Camera3D
	var folk: Array[Person] = []
	var aim := Vector2(424, 180)
	var vel := Vector2.ZERO
	var i_ := 0
	var clock := -1.6
	var got := 0.0
	var todo: Array = []
	var round_ := 1
	var heard := {}
	var gap := 0.0
	var walk: Array = []
	var last := ""

	func begin() -> void:
		view = SpyGames.world(self, Vector2i(424, 180), Vector3(0, 6.5, 10), Vector3(0, 0.75, 0), 5.0, Color("7a9a6a"))
		cam = view.get_child(0)
		SpyGames.stand(view, Kit.prop("sp_grass"), 0, 0)
		for q: Array in [["tree", -5.2, -2.6], ["tree", 5.3, -2.8], ["bench", 1.6, -2.4], ["bin", -2.6, -2.5], ["bush", 3.6, -2.7], ["bush", -4.0, 2.2]]: SpyGames.stand(view, Kit.prop(q[0]), q[1], q[2])
		var spots := [Vector2(-3.4, 0.4), Vector2(2.6, -0.6), Vector2(-0.8, -1.5), Vector2(4.2, 1.3), Vector2(0.3, 1.5), Vector2(-4.6, -1.2)]
		var looks: Array = o.looks
		for k in 6:
			var l: Dictionary = looks[k] if k < 2 else [{"skin": "e8b898", "hair": "c8a050", "top": "c84a5a", "legs": "3a4a6a"}, {"skin": "8a5a40", "hair": "1a1a1a", "top": "e8b83a", "legs": "4a4038", "tall": 1.05}, {"skin": "d8a888", "hair": "d8d4d0", "top": "5a8a6a", "legs": "6a6a70", "belly": 0.4}, {"skin": "f0c8a8", "hair": "8a3a2a", "hair_style": "bun", "top": "7a6ab0", "legs": "2a2a30"}][k - 2]
			var p := Person.make("n%d" % k, l)
			p.position = Vector3(spots[k].x, 1000, spots[k].y)
			view.add_child(p)
			folk.append(p)
			walk.append(spots[k])
		todo = range(o.lines.size())

	func on_(k: int) -> Vector2: return cam.unproject_position(folk[k].position + Vector3(0, 1.45, 0)) * SCALE

	func long() -> float: return Settings.by(3.9, 3.1) + (o.lines[todo[i_]][1] as String).length() * 0.018

	func who() -> int: return o.lines[todo[i_]][0]

	func auto() -> void:
		if i_ < todo.size(): aim = on_(who())

	func step(dt: float) -> void:
		if robot: dt *= 5.0
		for k in 6: # nobody stands still, or it'd be easy
			var p := folk[k]
			var to: Vector2 = walk[k]
			var d := to - Vector2(p.position.x, p.position.z)
			p.speed = 0.0
			if d.length() < 0.1:
				if randf() < dt * (0.35 if k < 2 else 0.12): walk[k] = Vector2(randf_range(-4.6, 4.6), randf_range(-1.7, 1.7))
				p.rotation.y = lerp_angle(p.rotation.y, atan2(folk[1 - k].position.x - p.position.x, folk[1 - k].position.z - p.position.z) if k < 2 else 0.4 * k, dt * 6.0)
			else:
				var sp := Settings.by(0.7, 1.0)
				p.position += Vector3(d.x, 0, d.y).normalized() * sp * dt
				p.speed = sp
				p.rotation.y = lerp_angle(p.rotation.y, atan2(d.x, d.y), dt * 8.0)
			p.talking = 0.0
			if k > 1 and int(t * 0.7 + k * 1.7) % 3 == 0: p.talking = 0.2
		if ended: return
		if not robot:
			var v := Controls.stick()
			if v == Vector2.ZERO: v = Input.get_vector("g_left", "g_right", "g_up", "g_down")
			vel = vel.lerp(v * 430.0, 1.0 - exp(-dt * 7.0)) # it's heavier than it looks
			aim += vel * dt
			if Input.get_last_mouse_velocity().length() > 10.0: aim = aim.lerp(get_local_mouse_position() - area.position - Vector2(16, 60), 1.0 - exp(-dt * 9.0))
			aim = aim.clamp(Vector2(10, 10), Vector2(838, 350))
		clock += dt
		if clock < 0.0: return
		if gap > 0.0:
			gap -= dt
			return
		folk[who()].talking = 0.2
		if aim.distance_to(on_(who())) < Settings.by(74.0, 58.0): got += dt / (long() * 0.62)
		if clock < long(): return
		var k: int = todo[i_]
		if got >= 1.0:
			heard[k] = true
			Sound.play("clue", -10.0)
		else: Sound.play("static", -12.0)
		got = 0.0
		clock = 0.0
		gap = 0.7
		i_ += 1
		if i_ < todo.size(): return
		todo = todo.filter(func(q: int) -> bool: return not heard.has(q))
		i_ = 0
		if todo.is_empty() or round_ >= 4:
			Sound.play("win" if todo.is_empty() else "bad")
			i_ = 99
			end(maxf(1.0, 4.0 - round_) if todo.is_empty() else 0.0, 0.1 if robot else 3.0)
			return
		round_ += 1
		last = "They're saying it again. People always do. Nobody was listening the first time either."

	func garble(s: String, k: float) -> String:
		var out := ""
		for i in s.length(): out += s[i] if s[i] == " " or (i * 7919 % 100) / 100.0 < k else "."
		return out

	func _draw() -> void:
		frame("THE BIG EAR", "%s: point it at whoever's talking" % Controls.key("move"))
		var r := Rect2(area.position + Vector2(16, 60), Vector2(848, 360))
		draw_texture_rect(view.get_texture(), r, false)
		_said.clear()
		for k in 2:
			var f := cam.unproject_position(folk[k].position + Vector3(0, 2.05, 0)) * SCALE + r.position
			draw_colored_polygon(PackedVector2Array([f + Vector2(-9, -12), f + Vector2(9, -12), f + Vector2(0, 2)]), UI.AMBER)
		for k in range(2, 6): if folk[k].talking > 0.0:
			var near := clampf(1.3 - aim.distance_to(on_(k)) / 110.0, 0.0, 1.0)
			_words(on_(k) + r.position, garble(o.also[k - 2], near), Color(0.8, 0.8, 0.8, 0.6 + near * 0.4), r)
		if i_ < todo.size() and clock >= 0.0 and gap <= 0.0: _words(on_(who()) + r.position, garble(o.lines[todo[i_]][1], got), UI.AMBER.lerp(UI.GREEN, clampf(got, 0, 1)), r)
		var a := aim + r.position
		for q in 3: draw_arc(a, 26.0 + q * 16.0, 0, TAU, 40, Color(0.6, 1.0, 0.7, 0.85 - q * 0.25), 2.5)
		draw_line(a - Vector2(8, 0), a + Vector2(8, 0), UI.GREEN, 2.0)
		draw_line(a - Vector2(0, 8), a + Vector2(0, 8), UI.GREEN, 2.0)
		for k in o.lines.size():
			var c := area.position + Vector2(40 + k * 34, 452)
			draw_circle(c, 11.0, UI.GREEN if heard.has(k) else Color(1, 1, 1, 0.16))
		var says: String = "%d of %d heard" % [heard.size(), o.lines.size()] if last == "" or heard.size() == o.lines.size() else last
		draw_multiline_string(Kit.ui, area.position + Vector2(40 + o.lines.size() * 34, 460), says, HORIZONTAL_ALIGNMENT_LEFT, 820 - o.lines.size() * 34, 20, 2, UI.DIM)

	var _said: Array[Rect2] = []

	func _words(at: Vector2, s: String, c: Color, r: Rect2) -> void:
		var w := Kit.ui.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x
		var p := Vector2(clampf(at.x - w / 2, r.position.x + 8, r.end.x - w - 8), maxf(at.y - 44.0, r.position.y + 26))
		while _said.any(func(q: Rect2) -> bool: return q.intersects(Rect2(p + Vector2(-6, -20), Vector2(w + 12, 28)))): p.y += 30.0 # two at once
		_said.append(Rect2(p + Vector2(-6, -20), Vector2(w + 12, 28)))
		draw_rect(_said[-1], Color(0, 0, 0, 0.62))
		text(p, s, 20, c)


class Car extends Mini:
	## Under the furniture, where the lost things are. Mind the feet.
	## # is furniture, S is where it starts, and 1 to 3 are the things to look at. "feet" go from here to there and back.
	const ROOMS := {
		"diner": {"map": ["S....#.....#..", ".#.#.#.#.#...2", ".#.#...#.#.#..", ".......#...#..", ".#.#.#...#...#", "1#...#.#.#.#..", "...#.....#..3."], "feet": [[0, 3, 6, 3, 2.0, "c84a5a"], [8, 0, 8, 6, 1.7, "f0ece0"]], "floor": "b8a898", "c": "c84a5a"},
		"arcade": {"map": ["S..##..##..##.", "..............", "##..##..##..##", ".2............", "##..##..##..##", "..............", "..##..##1.##.3"], "feet": [[1, 1, 13, 1, 2.5, "3a6ac8"], [13, 3, 3, 3, 2.1, "2a2a30"], [0, 5, 13, 5, 2.9, "e8b83a"]], "floor": "4a3a6a", "c": "2a2440"},
		"barn": {"map": ["S...##.....#..", ".##....##..#.2", ".##.##.##.....", "....##....##..", "##......#.##..", "1..##.#.#.....", ".#.##.#...##.3"], "feet": [[3, 0, 3, 4, 1.9, "6a4a30"], [9, 6, 9, 0, 2.2, "6a4a30"]], "floor": "a88a50", "c": "d8b050"}}
	const WIDE := 14
	const DEEP := 7
	var map: Array = []
	var view: SubViewport
	var car: Node3D
	var at := Vector2.ZERO
	var vel := Vector2.ZERO
	var home := Vector2.ZERO
	var spots: Array = []
	var signs: Array = []
	var n := 0
	var on_ := 0.0
	var feet: Array = []
	var slips := 0
	var safe := 0.0
	var said := ""
	var said_t := 0.0
	var way: Array = []

	func begin() -> void:
		var q: Dictionary = ROOMS[o.room]
		map = q.map
		view = SpyGames.world(self, Vector2i(424, 196), Vector3(0, 16, 7), Vector3(0, 0, 0.1), 7.7, Color("0c0a0e"))
		SpyGames.stand(view, Kit.prop("sp_floor", {"w": WIDE, "d": DEEP, "c": q.floor}), 0, 0)
		spots = [Vector2.ZERO, Vector2.ZERO, Vector2.ZERO]
		for y in DEEP:
			for x in WIDE:
				var c: String = map[y][x]
				if c == "#": _put(Kit.prop("sp_block", {"c": q.c, "kind": o.room, "n": x * 3 + y}), Vector2(x, y))
				elif c == "S": home = Vector2(x, y)
				elif c != ".": spots[int(c) - 1] = Vector2(x, y)
		for i in 3:
			var m := Kit.prop("sp_found", {"c": ["e8c848", "8ac0e8", "ff9ac8"][i]})
			_put(m, spots[i])
			signs.append(m)
		at = home
		car = Kit.prop("sp_car")
		view.add_child(car)
		for f: Array in q.feet:
			var pair := [Kit.prop("sp_shoe", {"c": f[5]}), Kit.prop("sp_shoe", {"c": f[5]})]
			for s: Node3D in pair: view.add_child(s)
			feet.append({"a": Vector2(f[0], f[1]), "b": Vector2(f[2], f[3]), "v": float(f[4]), "k": 0.0, "d": 1.0, "pair": pair, "at": Vector2(f[0], f[1])})

	func _put(m: Node3D, p: Vector2) -> void: m.position = real(p); view.add_child(m)

	func real(p: Vector2) -> Vector3: return Vector3(p.x - WIDE / 2.0 + 0.5, 1000, p.y - DEEP / 2.0 + 0.5)

	static func solid(m: Array, c: Vector2i) -> bool: return c.x < 0 or c.y < 0 or c.x >= WIDE or c.y >= DEEP or m[c.y][c.x] == "#"

	func hits(p: Vector2) -> bool:
		for y in range(int(floorf(p.y - 0.2)), int(floorf(p.y + 1.2)) + 1):
			for x in range(int(floorf(p.x - 0.2)), int(floorf(p.x + 1.2)) + 1):
				if solid(map, Vector2i(x, y)):
					var d := Vector2(maxf(absf(p.x - x) - 0.45, 0.0), maxf(absf(p.y - y) - 0.45, 0.0))
					if d.length() < 0.24: return true
		return false

	## The way there, one square at a time. (The robot's, and the test that there is one.)
	static func route(m: Array, a: Vector2i, b: Vector2i) -> Array:
		var from := {a: a}
		var q: Array[Vector2i] = [a]
		while not q.is_empty():
			var c: Vector2i = q.pop_front()
			if c == b: break
			for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
				if not solid(m, c + d) and not from.has(c + d):
					from[c + d] = c
					q.append(c + d)
		if not from.has(b): return []
		var l := [b]
		while l[0] != a: l.push_front(from[l[0]])
		return l

	func auto() -> void:
		if n >= 3: return
		if way.is_empty(): way = route(map, Vector2i(at.round()), Vector2i(spots[n]))
		var c: Vector2i = way.pop_front()
		at = Vector2(c)

	func long() -> float: return Settings.by(150.0, 100.0)

	func say(s: String) -> void:
		said = s
		said_t = 4.2

	func step(dt: float) -> void:
		said_t -= dt
		safe -= dt
		for f: Dictionary in feet:
			f.k += f.d * f.v * dt / maxf(0.1, f.a.distance_to(f.b))
			if f.k > 1.0 or f.k < 0.0:
				f.k = clampf(f.k, 0.0, 1.0)
				f.d = -f.d
			f.at = f.a.lerp(f.b, f.k)
			var dir: Vector2 = (f.b - f.a).normalized() * f.d
			var side := dir.orthogonal() * 0.2
			for i in 2:
				var st := sin(t * f.v * 3.4 + i * PI)
				var s: Node3D = f.pair[i]
				s.position = real(f.at + side * (1 - i * 2) + dir * st * 0.32) + Vector3(0, maxf(0.0, cos(t * f.v * 3.4 + i * PI)) * 0.4, 0)
				s.rotation.y = atan2(dir.x, dir.y)
		for i in 3: signs[i].visible = i == n
		if n < 3: signs[n].position.y = 1000.0 + 0.08 + sin(t * 4.0) * 0.08
		if ended: return
		if not robot:
			var v := Controls.stick()
			if v == Vector2.ZERO: v = Input.get_vector("g_left", "g_right", "g_up", "g_down")
			vel = vel.lerp(v * 3.7, 1.0 - exp(-dt * 5.5))
			var was := at
			at.x += vel.x * dt
			if hits(at):
				at.x = was.x
				vel.x *= -0.3
			at.y += vel.y * dt
			if hits(at):
				at.y = was.y
				vel.y *= -0.3
			for f: Dictionary in feet:
				if safe <= 0.0 and at.distance_to(f.at) < 0.62:
					slips += 1
					safe = 2.2
					vel = (at - f.at).normalized() * 5.0
					say(["That was a foot. It's fine. They think it's a mouse. It's fine.", "STEPPED on. The antenna's bent. It gets one more station now.", "\"What was that?\" Nothing! It was NOTHING!"][slips % 3])
					Sound.play("squeak")
		car.position = real(at) + Vector3(0, 0.02, 0)
		if vel.length() > 0.3: car.rotation.y = lerp_angle(car.rotation.y, atan2(vel.x, vel.y), 1.0 - exp(-dt * 12.0))
		car.visible = safe <= 0.0 or fmod(t, 0.2) > 0.07
		if n < 3 and at.distance_to(spots[n]) < 0.5:
			on_ += dt * (30.0 if robot else 1.0)
			if on_ > 0.7:
				on_ = 0.0
				way.clear()
				say(o.found[n])
				Sound.play("camera")
				n += 1
				if n == 3:
					Sound.play("win")
					end(maxf(1.0, 3.0 - slips), 0.1 if robot else 3.6)
		else: on_ = 0.0
		if t > long() and n < 3:
			Sound.play("bad")
			say("The battery's gone. I'll have to go and get it with a broom.")
			end(1.0 if n > 0 else 0.0, 2.6)

	func _draw() -> void:
		frame("THE MOUSE CAR", "%s: drive     stop where it sparkles     mind the FEET" % Controls.key("move"))
		var r := Rect2(area.position + Vector2(16, 60), Vector2(848, 392))
		draw_texture_rect(view.get_texture(), r, false)
		if n < 3: # which way, for whoever has lost it
			var c := view.get_camera_3d().unproject_position(real(at)) * SCALE + r.position
			draw_line(c + (spots[n] - at).normalized() * 26.0, c + (spots[n] - at).normalized() * 40.0, UI.AMBER, 4.0)
			if on_ > 0.0: draw_arc(c, 32.0, -PI / 2, -PI / 2 + TAU * on_ / 0.7, 30, UI.GREEN, 5.0)
		if said_t > 0.0:
			draw_rect(Rect2(r.position + Vector2(0, 340), Vector2(848, 52)), Color(0, 0, 0, 0.75))
			middle(r.position + Vector2(424, 373), said, 23 if said.length() < 76 else 19, UI.TEXT)
		for i in 3: draw_circle(area.position + Vector2(40 + i * 30, 474), 9.0, UI.GREEN if i < n else Color(1, 1, 1, 0.16))
		text(area.position + Vector2(140, 481), "Trodden on: %d" % slips, 21, Color("ff8a6a") if slips else UI.DIM)
		text(area.position + Vector2(560, 481), "Battery", 21, UI.DIM)
		bar(area.position + Vector2(640, 466), 200, 1.0 - t / long(), UI.GREEN if t < long() * 0.7 else Color("ff8a6a"))

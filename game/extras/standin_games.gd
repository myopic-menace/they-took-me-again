class_name StandInGames
## The three jobs he stands in for (standin.gd): the paper round, the crossing and the lost property. Every one's dealt as it's
## opened, and "grade" (0 to 6) and "twists" say how hard. `ai` is how slow a robot is that plays it, in seconds, or -1 for a person.

## What they've got in common: a window onto it that cuts off at the edge, what's being said, and how it went.
class Shift extends Mini:
	const BOX := Vector2(832, 434)
	var pane: Control
	var grade := 0
	var twists: Array = []
	var points := 0
	var tips := 0
	var talk: Array = [] # what somebody'll say about it: [who, words]
	var smashed: Array = []
	var hits: Array = []
	var ai := -1.0
	var said := ""
	var said_t := 0.0
	var pops: Array = [] # [where, words, colour, how old]
	var over_ := false

	func matters() -> int: return 1

	func begin() -> void:
		grade = int(o.get("grade", 0))
		twists = o.get("twists", [])
		if not o.has("quiet"):
			pane = Control.new()
			pane.clip_contents = true
			pane.mouse_filter = Control.MOUSE_FILTER_IGNORE
			pane.draw.connect(func() -> void: paint(pane))
			add_child(pane)
		set_up()

	func set_up() -> void: pass
	func paint(_c: Control) -> void: pass
	func stars() -> int: return 0
	var made := {} # whatever's been made to be drawn
	func has(k: String) -> bool: return k in twists
	func noise(n: String, db := 0.0, pitch := 1.0) -> void: if not o.has("quiet"): Sound.play(n, db, pitch)

	func auto() -> void:
		points = 1
		over_ = true
		end(1.0)

	func say_(w: String, secs := 1.8) -> void:
		said = w
		said_t = secs

	func pop_(at: Vector2, w: String, c := Color("ffe08a")) -> void: pops.append([at, w, c, 0.0])

	func aged(dt: float) -> void:
		said_t -= dt
		for q: Array in pops: q[3] += dt
		pops = pops.filter(func(q: Array) -> bool: return q[3] < 1.0)

	func close_up(w: String) -> void:
		if over_: return
		over_ = true
		say_(w, 9.0)
		noise("ding")
		if o.has("quiet"): ended = true
		else: end(stars() / 3.0, 1.7)

	func done_draw() -> void:
		pane.position = area.position + Vector2(24, 58)
		pane.size = BOX
		pane.queue_redraw()
		draw_rect(Rect2(area.position + Vector2(23, 57), BOX + Vector2(2, 2)), UI.LINE, false, 1.0)

	func head(left_: String, right_: String) -> void:
		draw_string(Kit.bold, area.position + Vector2(400, 40), left_, HORIZONTAL_ALIGNMENT_LEFT, 250, 23, UI.TEXT)
		draw_string(Kit.bold, area.position + Vector2(610, 40), right_, HORIZONTAL_ALIGNMENT_RIGHT, 246, 26, UI.AMBER)

	func over_all(c: Control) -> void:
		for q: Array in pops: label(c, q[0] + Vector2(0, -34.0 * q[3]), q[1], 22, q[2])
		if said_t > 0.0: label(c, Vector2(416, 34), said, 24, UI.TEXT)

	static func label(c: Control, at: Vector2, s: String, px: int, col: Color, dark := 0.86) -> void:
		var wide := Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 18
		var x := clampf(at.x - wide / 2, 2.0, BOX.x - wide - 2.0)
		c.draw_rect(Rect2(x, at.y - px * 0.95, wide, px * 1.3), Color(0.05, 0.05, 0.06, dark))
		c.draw_string(Kit.bold, Vector2(x + 9, at.y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, col)

	## Somebody, from a little above.
	static func body(c: Control, at: Vector2, k: float, skin: Color, top: Color, legs: Color, hair: Color, walk := 0.0, hat_ := "") -> void:
		c.draw_circle(at + Vector2(0, 2) * k, 11 * k, Color(0, 0, 0, 0.22))
		var who := Dolls.him_in({"top": top.to_html(false)}) if hat_ == "trilby" else Dolls.stranger(top, skin, hair, hat_, legs)
		Dolls.draw(c, who, at, k * 0.42, {"walk": 1.4 if walk != 0.0 else 0.0, "slot": int(at.x / 60.0) if walk == 0.0 else 99, "face": 0.0})

	## What's on the road, from the side. The way it's going is 1.0 for right.
	func motor(c: Control, at: Vector2, way: float, col: Color, k := 1.0) -> void:
		var key := "car %s %d" % [col.to_html(false), int(way)]
		if not made.has(key): made[key] = Scenery.alone(c, held(Kit.prop("car", {"c": col.to_html(false)}), 90.0 * way, 0.8), Vector2(300, 150), {"tilt": 24.0})
		c.draw_set_transform(at, 0.0, Vector2.ONE * 0.44 * k)
		(made[key] as Scenery).stand(c, Vector2.ZERO)
		c.draw_set_transform(Vector2.ZERO)

	static func held(n: Node3D, turn := 0.0, k := 1.0) -> Node3D:
		var all := Node3D.new()
		n.rotation_degrees.y = turn
		n.scale = Vector3.ONE * k
		all.add_child(n)
		return all


# ================================================================ the paper round
class Round extends Shift:
	## Downhill, in a wagon. Hold the button and the aim goes up the lawn; let go and the paper goes there, and it goes
	## along with him as it does. A doormat's three, a lawn's one, and a window's a phone call.
	const FOLK := ["Mom", "Mrs. Hendershot", "Regular Steve", "Ms. Quill", "Sheriff Buckley", "Kiran", "Wanda", "Dot", "Gus", "Carl", "Gladys", "Otis", "Brad", "The Petersons"]
	const PAINT := ["9aa58c", "c0a888", "a8a8a0", "b87a62", "a89a80", "8a9ab0", "c8b070", "9a7a9a"]
	const LOT := 235.0
	const ME := 170.0 # how far along the picture he is
	const MAT := 176.0 # where the mats are, down the picture
	const AIM := 28.0
	const CRASH := ["That was a bin. It came out of nowhere. It's been there since 1986.", "I'm all right. The wagon's all right. The dignity's gone.", "Who puts a road in the road?", "Ow. That's the front page. That's IN me."]
	const HIT := ["On the mat.", "Right on the \"WEL\" of welcome.", "I'm an artist.", "Special delivery. It's regular delivery, but I'M special."]
	const GLASS := ["That's a window. That WAS a window.", "They've got news in the BATH now.", "It's gone through. It's a delivery. Technically it's in."]
	var x := 0.0
	var y := 330.0
	var v := 0.0
	var mv := Vector2.ZERO
	var hold := false
	var let_go := false
	var power := -1.0
	var lots: Array = [] # {who, sub, x, mat, win, c, got, broke, boards, cookie}
	var flying: Array = [] # {from, to, t, all}
	var lying: Array = []
	var stuff: Array = [] # {kind, p, v, hit}
	var papers := 0
	var streak := 0
	var dizzy := 0.0
	var falls := 0
	var most := 0
	var wind := 0.0
	var think := 0.0
	var aim_off := 0.0

	func set_up() -> void:
		var n := 20 + mini(grade, 4) * 2
		var who: Array = []
		while who.size() < n:
			var l := FOLK.duplicate()
			l.shuffle()
			who += l
		for i in n:
			var takes: bool = randf() < 0.68 or i < 2
			lots.append({"who": who[i], "sub": takes, "x": 520.0 + i * LOT, "mat": randf_range(62.0, 172.0), "c": Color(PAINT[randi() % PAINT.size()]), "got": 0, "broke": false, "boards": who[i] in o.get("broken", []), "cookie": int(o.get("mats", {}).get(who[i], 0)) >= 3})
			if takes: most += 3
		papers = most / 3 + 5
		var kinds := ["bin", "bin", "puddle", "cone", "car", "jogger"] if grade > 0 else ["bin", "cone", "puddle"]
		var at := 640.0
		while at < far() - 300.0:
			var k: String = "dog" if has("dogs") and randf() < 0.45 else kinds.pick_random()
			stuff.append({"kind": k, "p": Vector2(at, randf_range(262.0, 410.0)), "v": -95.0 if k == "car" else -35.0 if k == "jogger" else 0.0, "hit": false})
			at += randf_range(210.0, 330.0) * (1.4 if grade == 0 else 1.0) * Settings.by(1.35, 1.0) * lerpf(1.0, 0.68, grade / 6.0)
		for i in 3: stuff.append({"kind": "bundle", "p": Vector2(far() * (0.28 + i * 0.22), randf_range(270.0, 400.0)), "v": 0.0, "hit": false})
		v = pace()
		papers = maxi(papers, 8)

	func far() -> float: return 520.0 + lots.size() * LOT
	func pace() -> float: return (122.0 + grade * 11.0) * Settings.by(0.85, 1.0)
	func reach() -> Vector2: return Vector2(70, 250) if has("sunday") else Vector2(60, 300)
	func airtime() -> float: return 0.62 if has("sunday") else 0.45
	func gust() -> float: return sin(wind) * 95.0 if has("wind") else 0.0
	func stars() -> int: return 3 if points >= most * 0.68 else 2 if points >= most * 0.5 else 1 if points >= most * 0.22 else 0

	## Where it'd come down if he let go now.
	func mark(p: float) -> Vector2: return Vector2(x + v * airtime() + gust() * airtime(), y - 40.0 - lerpf(reach().x, reach().y, p))

	func step(dt: float) -> void:
		if ended or over_: return
		aged(dt)
		wind += dt * 0.55
		if ai >= 0.0: _think(dt)
		elif not robot:
			mv = Controls.stick()
			hold = Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
			if not hold: let_go = true
			hold = hold and let_go # not the press that said yes to the job
		dizzy = maxf(0.0, dizzy - dt)
		v = move_toward(v, pace() * (1.0 + clampf(mv.x, -1, 1) * 0.42) * (0.35 if dizzy > 0.6 else 1.0), dt * 260.0)
		x += v * dt
		y = clampf(y + clampf(mv.y, -1, 1) * 190.0 * dt, 258.0, 418.0)
		if hold and papers > 0 and dizzy <= 0.6: power = 0.0 if power < 0.0 else power + dt * 1.25
		elif power >= 0.0:
			_throw(tri(power))
			power = -1.0
		for f: Dictionary in flying.duplicate():
			f.t += dt
			if f.t >= f.all:
				flying.erase(f)
				_land(f.to)
		for s: Dictionary in stuff:
			if s.hit or absf(s.p.x - x) > 560.0: continue
			s.p.x += s.v * dt
			if s.kind == "dog": # it's seen him
				if s.p.x - x > 120.0: s.p += (Vector2(x + 30.0, y) - s.p).limit_length((40.0 + grade * 5.0) * dt)
				else: s.p.x -= 46.0 * dt # and it's jumped. It can't turn round in the air
			if absf(s.p.x - x) < (44.0 if s.kind == "car" else 27.0) and absf(s.p.y - y) < (21.0 if s.kind != "bundle" else 34.0): _bump(s)
		if x > far() + 60.0 and flying.is_empty(): close_up("That's the bottom of the hill." if points < most / 2 else "That's the end of the road. I want another road.")
		elif papers <= 0 and flying.is_empty() and power < 0.0 and not stuff.any(func(s: Dictionary) -> bool: return s.kind == "bundle" and not s.hit and s.p.x > x): close_up("I'm out of papers. I'm out of news.")

	static func tri(p: float) -> float: return pingpong(p, 1.0)

	func _throw(p: float) -> void:
		papers -= 1
		var to := mark(p)
		flying.append({"from": Vector2(x, y - 30.0), "to": to, "t": 0.0, "all": airtime()})
		noise("whoosh", -9.0, 1.2)

	func _bump(s: Dictionary) -> void:
		s.hit = true
		var at := Vector2(s.p.x - x + ME, s.p.y - 40.0)
		if s.kind == "bundle":
			papers += 4
			noise("item", -4.0)
			pop_(at, "+4 papers", Color("a8e0ff"))
			return
		if dizzy > 0.0: return
		if s.kind == "puddle":
			v *= 0.45
			noise("splash", -4.0)
			pop_(at, "SPLASH", Color("a8d0ff"))
			return
		falls += 1
		dizzy = 1.5
		streak = 0
		power = -1.0
		papers = maxi(0, papers - 1)
		v = 20.0
		noise("bonk")
		say_("It's only being friendly. With its teeth." if s.kind == "dog" else "\"On your LEFT!\" That was my right." if s.kind == "jogger" else "Beep yourself." if s.kind == "car" else CRASH[falls % CRASH.size()], 2.2)

	func _land(p: Vector2) -> void:
		var at := Vector2(p.x - x + ME, p.y)
		for s: Dictionary in stuff:
			if s.kind == "dog" and not s.hit and s.p.distance_to(p) < 60.0: # and now it's got what it came for
				s.hit = true
				points += 1
				noise("good", -8.0)
				pop_(at, "+1  good DOG", Color("a8f0b0"))
				return
		var lot: Dictionary = {}
		for l: Dictionary in lots: if p.x >= l.x and p.x < l.x + LOT: lot = l
		if lot.is_empty() or p.y > 236.0:
			lying.append(p)
			streak = 0
			pop_(at, "in the road", Color("c8c0b0"))
			return
		var off := Vector2(p.x - lot.x - lot.mat, p.y - MAT)
		var soft := 1.3 if grade == 0 else 1.0 # a first day
		if p.y < 134.0: # the house itself
			var wx: float = win(lot)
			if p.y > 58.0 and p.y < 122.0 and absf(p.x - lot.x - wx) < 30.0 and not lot.boards and not lot.broke:
				lot.broke = true
				points = maxi(0, points - 3)
				streak = 0
				smashed.append(lot.who)
				talk.append([lot.who, ["I had a window there, Norbert. It was my favorite one. You could see through it.", "The paper came. It came right in.", "I've put cardboard up. It says \"NOT YOU\" on it."][smashed.size() % 3]])
				noise("slam", -2.0, 1.5)
				say_(GLASS[smashed.size() % GLASS.size()], 2.4)
				pop_(at, "-3", Color("ff9a8a"))
				return
			if p.y < 40.0:
				pop_(at, "on the ROOF", Color("c8c0b0"))
				lying.append(p)
				streak = 0
				return
			p.y = 158.0 # down the wall
			noise("thud", -10.0)
		else: noise("paper", -5.0)
		lying.append(p)
		if not lot.sub:
			points = maxi(0, points - 1)
			streak = 0
			pop_(at, "\"I said NO papers!\"", Color("ff9a8a"))
			return
		if lot.got > 0:
			pop_(at + Vector2(0, 44), "they've had one", Color("c8c0b0"))
			return
		if absf(off.x) < AIM * soft * Settings.by(1.3, 1.0) and absf(off.y) < AIM * soft * Settings.by(1.2, 1.0):
			lot.got = 3
			points += 3
			streak += 1
			hits.append(lot.who)
			noise("good", -6.0, 1.0 + minf(streak, 8) * 0.05)
			pop_(at, "+3" if streak < 3 else "+3   %d in a row" % streak, Color("a8f0b0"))
			if lot.cookie:
				lot.cookie = false
				tips += 1
				say_("They've left me a cookie. There's a dollar under it.")
			elif streak % 5 == 0:
				tips += 1
				say_(HIT[(streak / 5) % HIT.size()])
			if hits.count(lot.who) == 2 and randf() < 0.5: talk.append([lot.who, Fresh.of(["Right on the mat. Both times. I moved the mat to check.", "My paper was on my doorstep. I didn't know what to do. I've never seen the front of it dry."])])
		elif has("wet"):
			streak = 0
			pop_(at, "SOUP", Color("a8d0ff"))
		else:
			lot.got = 1
			points += 1
			pop_(at, "+1", Color("e8e0a0"))

	static func win(l: Dictionary) -> float: return 178.0 if l.mat < 117.0 else 56.0

	## Somebody quite like him.
	func _think(dt: float) -> void:
		mv = Vector2.ZERO
		think -= dt
		var next: Dictionary = {}
		for l: Dictionary in lots:
			if l.sub and l.got == 0 and l.x + l.mat > x + v * airtime() - 4.0 and not flying.any(func(f: Dictionary) -> bool: return absf(f.to.x - l.x - l.mat) < 90.0):
				next = l
				break
		for s: Dictionary in stuff: # round whatever's coming
			var d: float = s.p.x - x
			if not s.hit and s.kind != "bundle" and d > -10.0 and d < 60.0 + 110.0 * (1.0 - ai) and absf(s.p.y - y) < 44.0:
				mv.y = (1.0 if y > s.p.y else -1.0) if absf(y - s.p.y) > 2.0 else 1.0
				if y > 405.0 and mv.y > 0.0 or y < 268.0 and mv.y < 0.0: mv.y = -mv.y
				break
		if next.is_empty(): return
		# he holds it at the moment that'll have it out over the mat just as he gets there, near enough
		var need := clampf((y - 40.0 - MAT - reach().x) / (reach().y - reach().x), 0.02, 1.0)
		var gap: float = next.x + next.mat - mark(0.0).x
		if power < 0.0:
			hold = think <= 0.0 and gap <= v * need / 1.25 + aim_off and gap > -60.0
			if hold: aim_off = randfn(0.0, 5.0 + ai * 40.0)
		elif power >= need + aim_off / 700.0:
			hold = false
			think = 0.1 + ai * 0.4

	var land: Scenery

	func _scene(c: Control) -> void: # what doesn't go by
		land = Scenery.new(c, Vector2(832, 434), 130, {"sky": Looker.sky(Color("8ab4cc")) if not has("fog") else Color("a8b0b4"), "tilt": 30.0})
		land.ground(Looker.ground(Color("5f9048")), 6)
		var s_ := sin(deg_to_rad(30.0))
		land.m.box(land.floor_at(416, 227) + Vector3(0, 0.04, 0), Vector3(11.6, 0.08, 26.0 / 75.0 / s_), Looker.ground(Color("b8b2a4"), 0.4), 0).box(land.floor_at(416, 240) + Vector3(0, 0.05, 0), Vector3(11.6, 0.1, 0.09), Color("d8d2c4"))
		land.m.box(land.floor_at(416, 338) + Vector3(0, 0.01, 0), Vector3(11.6, 0.02, 196.0 / 75.0 / s_), Color("55565c"), 7)

	func _home(c: Control, l: Dictionary) -> Scenery:
		var a := Scenery.new(c, Vector2(LOT, 216), 142, {"clear": true, "tilt": 30.0})
		var col: Color = l.c
		var k := cos(deg_to_rad(30.0))
		var mid := a.floor_at(117, 142)
		a.m.box(mid + Vector3(0, 0.78, -0.35), Vector3(2.76, 1.56, 0.7), col, 9)
		a.m.gable(mid + Vector3(0, 1.5, -0.3), Vector3(3.06, 0.62, 1.0), Looker.ground(col.darkened(0.5), 0.9), 0 if Looker.white() else 3, col)
		a.m.box(mid + Vector3(0, 0.06, 0.02), Vector3(2.8, 0.12, 0.06), col.darkened(0.3))
		a.panel(Rect2(l.mat - 19, 72, 38, 70), Color("e8e0d0"), 0, 0.05).panel(Rect2(l.mat - 15, 77, 30, 65), Color("8a3a34") if l.sub else Color("4a4a54"), 0, 0.08)
		a.m.ball(a.wall_at(l.mat + 9, 112, 0.1), Vector3.ONE * 0.045, Color("e8c050"))
		var w := win(l)
		a.panel(Rect2(w - 32, 60, 64, 60), Color("e8e0d0"), 0, 0.05)
		if l.boards:
			a.panel(Rect2(w - 28, 64, 56, 52), Color("3a3230"), 0, 0.07)
			for i in 3: a.m.at(a.wall_at(w, 73 + i * 17, 0.1), Vector3(0, 0, 4)).box(Vector3.ZERO, Vector3(0.84, 0.16, 0.04), Color("b08a58"), 1).at()
		else:
			a.panel(Rect2(w - 28, 64, 56, 52), Color("1e2430") if l.broke else Color("ffe6a0") if l.sub else Color("8ab0c8"), 0, 0.07, 0.0 if l.broke or not l.sub else 0.5)
			if l.broke: for i in 6: a.m.bar(a.wall_at(w, 90, 0.09), a.wall_at(w + cos(i * 1.05 + 0.3) * 27.0, 90 + sin(i * 1.05 + 0.3) * 25.0, 0.09), 0.016, Color("d8ecf4"), 0, 0.3)
			else: a.panel(Rect2(w - 1.5, 64, 3, 52), Color("e8e0d0"), 0, 0.09).panel(Rect2(w - 28, 89, 56, 3), Color("e8e0d0"), 0, 0.09)
		a.m.box(a.floor_at(l.mat, 180) + Vector3(0, 0.02, 0), Vector3(0.36, 0.05, 76.0 / 75.0 / 0.5), Looker.ground(Color("b8b2a4"), 0.4), 13) # the path, and the mat
		a.m.box(a.floor_at(l.mat, MAT) + Vector3(0, 0.05, 0), Vector3(0.7, 0.07, 0.76), Color("6a4a2c"), 1).box(a.floor_at(l.mat, MAT) + Vector3(0, 0.08, 0), Vector3(0.62, 0.06, 0.62), Color("d89a4a") if l.sub else Color("6a6a6a"), 4, Scenery.OPEN) # swept: what glows has no snow on it
		a.prop("bush", 22 if l.mat > 100 else 214, 152, {}, l.x, 0.5)
		return a

	func _made(kind: String) -> Node3D:
		var b := Kit.Mesher.new()
		match kind:
			"bin":
				b.cyl(Vector3.ZERO, 0.3, 0.34, 0.8, Color("8a949c"), 0, 0, 18).cyl(Vector3(0, 0.8, 0), 0.38, 0.3, 0.12, Color("aab4bc"), 0, 0, 18).bar(Vector3(-0.1, 0.96, 0), Vector3(0.1, 0.96, 0), 0.03, Color("6a747c"))
				for i in 10: b.bar(Vector3(cos(i * TAU / 10.0) * 0.32, 0.08, sin(i * TAU / 10.0) * 0.32), Vector3(cos(i * TAU / 10.0) * 0.35, 0.74, sin(i * TAU / 10.0) * 0.35), 0.015, Color("aab4bc"))
			"cone": b.box(Vector3(0, 0.03, 0), Vector3(0.6, 0.06, 0.6), Color("2a2a2e")).cyl(Vector3(0, 0.06, 0), 0.22, 0.05, 0.72, Color("f07a2a"), 0, 0, 16).cyl(Vector3(0, 0.3, 0), 0.168, 0.12, 0.16, Color("fff6ea"), 0, 0, 16)
			"bundle":
				for i in 5: b.soft(Vector3(0, 0.08 + i * 0.13, 0), Vector3(0.84, 0.13, 0.6), 0.03, Color("f4eede") if i % 2 == 0 else Color("dcd4c0"))
				b.box(Vector3(0, 0.34, 0.01), Vector3(0.08, 0.7, 0.62), Color("c8603a"))
			"dog":
				ParkProps.dog(b, "", [Color("a8703a"), Color("b87a40"), 1.0, 1.0, false, false])
				return held(Kit.show(b.done()), -80.0, 1.25)
		return Kit.show(b.done())

	func _draw() -> void:
		frame("PAPER ROUTE", "Hold %s to aim, let go to throw. %s: steer and change speed." % [Controls.key("use"), Controls.key("move")])
		head("papers: %d" % papers, "%d of %d" % [points, most])
		done_draw()

	func paint(c: Control) -> void:
		var off := ME - x
		if land == null: _scene(c)
		land.show(c, Vector2.ZERO)
		for i in range(-1, 10):
			c.draw_rect(Rect2(fposmod(off, 100.0) + i * 100.0 - 50.0, 334, 46, 5), Color("d8c060", 0.75))
			c.draw_line(Vector2(fposmod(off, 100.0) + i * 100.0, 216), Vector2(fposmod(off, 100.0) + i * 100.0 - 8, 238), Color("a09a8c"), 2)
		for l: Dictionary in lots:
			var hx: float = l.x + off
			if hx < -LOT or hx > 832.0: continue
			_house(c, l, hx)
		for p: Vector2 in lying:
			var q := Vector2(p.x + off, p.y)
			if q.x > -20 and q.x < 852: _paper(c, q, 0.3)
		for s: Dictionary in stuff: if s.p.x + off > -80.0 and s.p.x + off < 912.0 and s.p.y <= y: _thing(c, s, Vector2(s.p.x + off, s.p.y))
		# him, in his wagon
		var me := Vector2(ME, y)
		var wob := sin(t * 40.0) * 3.0 if dizzy > 0.0 else sin(t * 13.0) * 1.2
		if dizzy <= 0.0 or fmod(dizzy, 0.2) > 0.07:
			c.draw_circle(me + Vector2(0, 6), 25, Color(0, 0, 0, 0.2))
			body(c, me + Vector2(-4, 1 + wob * 0.5), 0.95, Color("e8b898"), Color("7a4a5a"), Color("7a4a5a"), Color("5a3a24"), 0.0, "trilby")
			if not made.has("wagon"):
				var b := Kit.Mesher.new().soft(Vector3(0, 0.36, 0), Vector3(1.5, 0.34, 0.8), 0.05, Color("c83a36")).box(Vector3(0, 0.5, 0), Vector3(1.38, 0.1, 0.68), Color("8a2420")).bar(Vector3(0.75, 0.3, 0), Vector3(1.24, 0.72, 0), 0.04, Color("26262a")).bar(Vector3(1.24, 0.72, -0.14), Vector3(1.24, 0.72, 0.14), 0.04, Color("26262a"))
				for x: float in [-0.5, 0.5]: for z: float in [-0.36, 0.36]: b.at(Vector3(x, 0.17, z), Vector3(90, 0, 0)).cyl(Vector3(0, -0.05, 0), 0.18, 0.18, 0.1, Color("26262a"), 0, 0, 14).cyl(Vector3(0, -0.06, 0), 0.08, 0.08, 0.12, Color("e8e4da"), 0, 0, 10).at()
				made.wagon = Scenery.alone(c, Kit.show(b.done()), Vector2(230, 110))
			c.draw_set_transform(me + Vector2(0, 12 + wob * 0.4), 0.0, Vector2.ONE * 0.56)
			made.wagon.stand(c, Vector2.ZERO)
			c.draw_set_transform(Vector2.ZERO)
			for i in mini(papers, 6): c.draw_rect(Rect2(me + Vector2(8 + (i % 3) * 7, -20 - (i / 3) * 5 + wob * 0.4), Vector2(6, 6)), Color("ece6d6"))
		for s: Dictionary in stuff: if s.p.x + off > -80.0 and s.p.x + off < 912.0 and s.p.y > y: _thing(c, s, Vector2(s.p.x + off, s.p.y))
		for f: Dictionary in flying:
			var k: float = f.t / f.all
			var q: Vector2 = (f.from as Vector2).lerp(f.to, k)
			c.draw_circle(Vector2(q.x + off, q.y), 5, Color(0, 0, 0, 0.18))
			_paper(c, Vector2(q.x + off, q.y - sin(k * PI) * 34.0), t * 16.0)
		if has("fog"):
			for i in 54: c.draw_rect(Rect2(400 + i * 8, 0, 8, 434), Color(0.72, 0.74, 0.76, 1.0 - pow(0.955, i)))
		if power >= 0.0: # over everything, or he can't see where it's going
			var q := mark(tri(power)) + Vector2(off, 0)
			c.draw_line(me + Vector2(0, -40), q, Color(1, 1, 1, 0.35), 2)
			c.draw_arc(q, 15, 0, TAU, 24, Color("1c1a1e"), 6)
			c.draw_arc(q, 15, 0, TAU, 24, Color("ffe04a"), 3)
			c.draw_circle(q, 3, Color("ffe04a"))
		if has("wind"):
			var g_ := gust()
			c.draw_line(Vector2(742, 104), Vector2(742, 52), Color("3a3a40"), 4)
			c.draw_colored_polygon(PackedVector2Array([Vector2(742, 52), Vector2(742, 74), Vector2(742 + g_ * 0.55 + 0.5, 66 + sin(t * 9.0) * 3.0), Vector2(742 + g_ * 0.55 + 0.5, 58 + sin(t * 9.0) * 3.0)]) if absf(g_) > 8.0 else PackedVector2Array([Vector2(742, 52), Vector2(749, 56), Vector2(747, 88), Vector2(742, 86)]), Color("e8503a"))
		# how far there is to go
		c.draw_rect(Rect2(20, 418, 792, 6), Color(0, 0, 0, 0.4))
		c.draw_rect(Rect2(20, 418, 792 * clampf(x / far(), 0, 1), 6), Color("ffe08a"))
		over_all(c)

	func _paper(c: Control, at: Vector2, turn: float) -> void:
		if not made.has("paper"): made.paper = Scenery.alone(c, Kit.show(Kit.Mesher.new().bar(Vector3(-0.5, 0.36, 0), Vector3(0.5, 0.36, 0), 0.22, Color("f4eede"), 0, 0, 14).bar(Vector3(-0.08, 0.36, 0), Vector3(0.08, 0.36, 0), 0.235, Color("c8603a"), 0, 0, 14).done()), Vector2(130, 80))
		c.draw_set_transform(at, turn, Vector2.ONE * 0.3)
		made.paper.stand(c, Vector2(0, 27))
		c.draw_set_transform(Vector2.ZERO)

	func _house(c: Control, l: Dictionary, hx: float) -> void:
		var key := "home %d %s" % [int(l.x), l.broke]
		if not made.has(key): made[key] = _home(c, l)
		(made[key] as Scenery).show(c, Vector2(hx, 0))
		var dx: float = hx + l.mat
		# the mat, and the step it's on
		var good: bool = l.sub and l.got == 0
		if good:
			c.draw_rect(Rect2(dx - 29, MAT - 17, 58, 34), Color("3a2a1c", 0.85), false, 7.0) # or it's lost in the snow
			c.draw_rect(Rect2(dx - 29, MAT - 17, 58, 34), Color("fff0a0", 0.55 + 0.45 * sin(t * 6.0)), false, 3.0)
		if l.cookie and good:
			c.draw_circle(Vector2(dx + 38, MAT + 4), 8, Color("a86a30")); c.draw_circle(Vector2(dx + 37, MAT + 3), 7, Color("c88a4a"))
			for q: Vector2 in [Vector2(-3, -2), Vector2(2, 1), Vector2(-1, 3)]: c.draw_circle(Vector2(dx + 37, MAT + 3) + q, 1.4, Color("4a2a18"))
		if l.got == 3: c.draw_string(Kit.bold, Vector2(dx - 24, MAT + 6), "OK", HORIZONTAL_ALIGNMENT_CENTER, 48, 18, Color("1c3a1c"))
		if has("wet"): for i in 5: c.draw_circle(Vector2(hx + 30 + i * 40 + sin(t * 3.0 + i) * 9.0, 196 - absf(sin(t * 5.0 + i)) * 24.0), 2.6, Color("cfeaff"))

	func _thing(c: Control, s: Dictionary, at: Vector2) -> void:
		if s.hit and s.kind in ["bundle"]: return
		match s.kind:
			"bin", "cone", "bundle", "dog":
				if not made.has(s.kind): made[s.kind] = Scenery.alone(c, _made(s.kind), Vector2(150, 120), {"tilt": 20.0})
				if s.kind == "bundle": c.draw_circle(at + Vector2(0, -12), 26 + sin(t * 6.0) * 2.0, Color("a8e0ff", 0.3))
				c.draw_set_transform(at, 1.45 if s.hit and s.kind != "dog" else 0.0, Vector2.ONE * 0.52)
				made[s.kind].stand(c, Vector2(0, -absf(sin(t * 10.0)) * 6.0 if s.kind == "dog" else 0.0))
				c.draw_set_transform(Vector2.ZERO)
			"puddle":
				c.draw_set_transform(at, 0.0, Vector2(1.0, 0.45))
				for q: Array in [[Color("5a7a90"), 1.0], [Color("8ab4cc"), 0.82]]: for i in 3: c.draw_circle(Vector2(-16 + i * 16, (i % 2) * 8), 17 * q[1], q[0])
				c.draw_set_transform(Vector2.ZERO)
			"car": motor(c, at + Vector2(0, 6), -1.0, Color("4a7ab0"))
			"jogger": body(c, at, 0.9, Color("d8a07a"), Color("e8e04a"), Color("d8a07a"), Color("3a2a20"), t * 14.0)


# ================================================================ the crossing
class Cross extends Shift:
	## Left stops what comes from the left, right stops what comes from the right, and again lets it go. The button sends over
	## whoever has waited longest. Cars don't like waiting, and neither do people, and they aren't all as quick as each other.
	const SIDE := [[366.0, 466.0]]
	const LANES := [[168.0, -1.0], [266.0, 1.0]] # [down the picture, which way]. The top one comes from the right
	const TOP := 104.0 # the curbs
	const LOW := 330.0
	## [who, how fast, what they're worth, skin, top, legs, hair, how many behind, a pause halfway, what they say]
	const WALKERS := {
		"kid": ["Some Kid", 128.0, 1, "f0c8a0", "5ab84a", "3a4a7a", "f0d050", 0, 0.0, "Why?"],
		"lady": ["An Old Lady", 46.0, 3, "f0d0b8", "9a7ab8", "6a5a7a", "e8e4e0", 0, 0.0, "Take your time, dear. I am."],
		"man": ["A Man", 88.0, 1, "c08a68", "7a8a9a", "4a4a5a", "3a2a20", 0, 0.0, "Much obliged."],
		"steve": ["Regular Steve", 84.0, 2, "e8c8a8", "c8b48a", "5a5a50", "4a3a2a", 0, 1.3, "I AM CROSSING. IT IS GOING WELL."],
		"mime": ["Town Mime", 80.0, 2, "f8f8f4", "f4f4f0", "1c1a1e", "1c1a1e", 0, 1.7, "(there's a wall)"],
		"ducks": ["Ducks", 62.0, 4, "", "", "", "", 5, 0.0, "Quack. Quack. Quack. Quack. Quack."],
		"leash": ["Lady With A Leash", 74.0, 2, "e8b898", "c86a8a", "5a4a6a", "8a5a3a", 1, 0.0, "Come along, Duchess."],
		"jog": ["Jogging Man", 150.0, 1, "d8a07a", "e8e04a", "d8a07a", "3a2a20", 0, 0.0, "On your LEFT!"],
	}
	const NEAR := ["That was close. That was a bumper. That was a bumper and a knee.", "Everybody breathe. You with the car, breathe out.", "I saw that. We ALL saw that. Nobody's writing it down."]
	var stop := [false, false]
	var cars: Array = [] # {lane, x, v, c, wait, kind, gone}
	var folk: Array = [] # waiting: {kind, side, wait}
	var out: Array = [] # crossing: {kind, y, side, x, pause, had}
	var clock := 0.0
	var next_car := [0.5, 1.4]
	var next_walk := 0.8
	var strikes := 0
	var over_n := 0
	var most := 0.0
	var press := [false, false, false]
	var think := 0.0
	var bag: Array = []

	func set_up() -> void: _more(true)

	func secs() -> float: return 62.0 + grade * 3.0
	func stars() -> int: return 0 if strikes >= 3 and points < most * 0.3 else 3 if points >= most * 0.81 and strikes < 2 else 2 if points >= most * 0.52 and strikes < 3 else 1 if points >= most * 0.24 else 0
	func brake() -> float: return (175.0 if has("slick") else 260.0) * Settings.by(1.2, 1.0)
	func top_() -> float: return (150.0 + grade * 10.0) * Settings.by(0.85, 1.0)

	func _more(first := false) -> void:
		if bag.is_empty(): # a fair go of everybody, and in no order
			bag = ["kid", "man", "man", "lady", "kid"] if grade == 0 else ["kid", "man", "lady", "steve", "ducks", "mime", "leash", "man", "kid"]
			if has("ducks"): bag += ["ducks", "ducks", "ducks"]
			if has("jog"): bag += ["jog", "jog", "jog"]
			bag.shuffle()
		var k: String = bag.pop_back()
		if first and k == "jog": k = "man"
		folk.append({"kind": k, "side": randi() % 2, "wait": 0.0, "go": 2.4 if k == "jog" else -1.0})
		most += WALKERS[k][2]
		if k == "jog": say_("There's a runner coming. He won't stop.", 1.6)

	func step(dt: float) -> void:
		if ended or over_: return
		aged(dt)
		clock += dt
		if ai >= 0.0: _think(dt)
		elif not robot: _listen()
		var last := clock > secs()
		next_walk -= dt
		if next_walk <= 0.0 and not last and folk.size() < 7:
			_more()
			next_walk = randf_range(2.6, 4.2) * Settings.by(1.25, 1.0) * lerpf(1.0, 0.72, grade / 6.0)
		for i in 2:
			next_car[i] -= dt
			if next_car[i] <= 0.0:
				var x0: float = 900.0 if LANES[i][1] < 0 else -70.0
				if not last and not cars.any(func(c: Dictionary) -> bool: return c.lane == i and absf(c.x - x0) < 130.0):
					cars.append({"lane": i, "x": x0, "v": top_(), "top": top_() * randf_range(0.85, 1.1), "c": Color(["7a3b38", "4a6a7a", "8a7a5a", "5a7a4a", "c8a84a", "6a5a8a", "b8b8ac"][randi() % 7]), "wait": 0.0, "hoot": 0.0})
				next_car[i] = randf_range(1.5, 3.8) * Settings.by(1.25, 1.0) * lerpf(1.0, 0.75, grade / 6.0) * (0.6 if has("rush") else 1.0)
		for w: Dictionary in folk.duplicate():
			w.wait += dt
			if w.go > 0.0:
				w.go -= dt
				if w.go <= 0.0: _off(w)
			elif w.wait > 17.0 * Settings.by(1.3, 1.0):
				folk.erase(w)
				pop_(Vector2(300 if w.side == 0 else 530, 70 if w.side == 0 else 400), "went home", Color("c8c0b0"))
		_walk(dt)
		_drive(dt)
		if last and folk.is_empty() and out.is_empty() or clock > secs() + 14.0: close_up("Everybody's where they were going. I did that. With a stick.")

	func _off(w: Dictionary) -> void:
		folk.erase(w)
		out.append({"kind": w.kind, "side": w.side, "y": TOP - 6.0 if w.side == 0 else LOW + 6.0, "x": 416.0 + randf_range(-26, 26), "pause": float(WALKERS[w.kind][8]), "back": 0.0, "hit": false})
		pop_(Vector2(416, TOP - 24 if w.side == 0 else LOW + 60), WALKERS[w.kind][9], Color("e8e4d8"))

	func tail(w: Dictionary) -> float: return int(WALKERS[w.kind][7]) * (17.0 if w.kind == "ducks" else 40.0)

	func _walk(dt: float) -> void:
		for w: Dictionary in out.duplicate():
			var q: Array = WALKERS[w.kind]
			var way := 1.0 if w.side == 0 else -1.0
			if w.back > 0.0: # he's jumped
				w.back -= dt
				w.y = move_toward(w.y, TOP - 6.0 if w.side == 0 else LOW + 6.0, 260.0 * dt)
				if w.back <= 0.0:
					out.erase(w)
					folk.push_front({"kind": w.kind, "side": w.side, "wait": 6.0, "go": -1.0})
				continue
			if w.pause > 0.0 and absf(w.y - 217.0) < 6.0:
				w.pause -= dt
				continue
			w.y += way * float(q[1]) * dt
			if (w.y - way * tail(w) - LOW - 6.0) * way > 0.0 and way > 0.0 or (w.y - way * tail(w) - TOP + 6.0) * way > 0.0 and way < 0.0:
				out.erase(w)
				points += int(q[2])
				over_n += 1
				noise("good", -8.0, 1.0 + over_n % 5 * 0.06)
				pop_(Vector2(w.x, LOW + 40 if way > 0 else TOP - 40), "+%d" % q[2], Color("a8f0b0"))
				if w.kind == "ducks":
					talk.append(["Sheriff Buckley", "I heard you got the ducks over, son. That's a weight off this office."])
				if over_n % 12 == 0: tips += 1

	## Whether any of somebody is in the way of a lane.
	func in_lane(w: Dictionary, lane: int, room := 36.0) -> bool:
		var way := 1.0 if w.side == 0 else -1.0
		var a: float = w.y
		var b: float = w.y - way * tail(w)
		return maxf(a, b) > LANES[lane][0] - room and minf(a, b) < LANES[lane][0] + room

	func _drive(dt: float) -> void:
		for i in 2:
			var way: float = LANES[i][1]
			var line := 356.0 if way > 0 else 476.0
			var mine := cars.filter(func(c: Dictionary) -> bool: return c.lane == i)
			mine.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.x * way > b.x * way)
			var ahead := 99999.0
			for c: Dictionary in mine:
				var nose: float = c.x * way + 42.0
				var want: float = c.top
				var need: float = c.v * c.v / (2.0 * brake()) + 5.0
				var to_line: float = line * way - nose
				if stop[i] and to_line > -6.0 and (to_line > need - 14.0 or c.v < 30.0) and to_line < need + 26.0: want = 0.0 # if he still can
				if ahead - nose < need + 14.0: want = 0.0
				# somebody's in the road, and nobody's stopped him: he sees them late
				for w: Dictionary in out:
					if w.back > 0.0 or w.hit or not in_lane(w, i, 30.0): continue
					var gap: float = (float(w.x) - 14.0 * way) * way - nose
					if gap > -80.0 and gap < 15.0 and c.v > 45.0:
						_close(w, c)
						want = 0.0
					elif gap > -10.0 and gap < 60.0 and c.v <= 45.0: want = 0.0 # he's only just moving off. He waits
				c.v = move_toward(c.v, want, dt * (brake() * 1.25 if want < c.v else 170.0))
				c.x += way * c.v * dt
				if c.v < 5.0:
					c.wait += dt
					c.hoot -= dt
					if c.wait > 6.0 and c.hoot <= 0.0:
						c.hoot = 3.0
						noise("beepbeep", -14.0)
						if c.wait > 9.0 and c == mine[0]: # the rest are only joining in
							points = maxi(0, points - 1)
							pop_(Vector2(clampf(c.x, 60, 770), LANES[i][0] - 40), "-1  HONK", Color("ff9a8a"))
				else: c.wait = maxf(0.0, c.wait - dt * 2.0)
				ahead = c.x * way - 42.0
		cars = cars.filter(func(c: Dictionary) -> bool: return c.x > -90.0 and c.x < 922.0)

	func _close(w: Dictionary, c: Dictionary) -> void:
		w.hit = true
		w.back = 1.1
		c.v = 0.0
		strikes += 1
		noise("squeak", 0.0, 0.6)
		noise("thud", -4.0)
		pop_(Vector2(w.x, w.y - 40), "NEAR MISS", Color("ff9a8a"))
		say_(NEAR[(strikes - 1) % NEAR.size()], 2.4)
		if strikes >= 3: close_up("That's three. I'm taking my own STICK away.")

	func whistle() -> void:
		if folk.is_empty():
			noise("tick", -8.0)
			return
		var best: Dictionary = {}
		for w: Dictionary in folk: if w.go < 0.0 and (best.is_empty() or w.wait > best.wait): best = w
		if best.is_empty(): return
		noise("squeak", -8.0, 1.8)
		_off(best)

	func _listen() -> void:
		var s := Controls.stick()
		var now_ := [s.x > 0.5, s.x < -0.5]
		for i in 2:
			if now_[i] and not press[i]: flip_(i)
			press[i] = now_[i]

	func flip_(i: int) -> void:
		stop[i] = not stop[i]
		noise("pop" if stop[i] else "tick", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or over_ or robot or ai >= 0.0: return
		if e is InputEventMouseButton and e.pressed and pane: # on a mouse: the car side, or the middle
			var q := pane.get_global_transform().affine_inverse() * (e.position as Vector2)
			if q.x < 350.0: flip_(1)
			elif q.x > 482.0: flip_(0)
			else: whistle()
			get_viewport().set_input_as_handled()
		elif pressed(e):
			whistle()
			get_viewport().set_input_as_handled()

	func clear_(i: int) -> bool: # nothing in that lane that's going to get here
		for c: Dictionary in cars:
			if c.lane != i: continue
			var way: float = LANES[i][1]
			var nose: float = c.x * way + 42.0
			var line := 356.0 if way > 0 else 476.0
			if c.v > 25.0 and line * way - nose < c.v * c.v / (2.0 * brake()) + 20.0 and c.x * way - 42.0 < (470.0 if way > 0 else -362.0): return false
		return true

	func _think(dt: float) -> void:
		think -= dt
		if think > 0.0: return
		think = 0.12 + ai
		if randf() < ai * 0.06: # he's looked away, and let one go
			whistle()
			return
		var busy: bool = not out.is_empty() or folk.any(func(w: Dictionary) -> bool: return w.go > 0.0 and w.go < 2.2)
		var want: bool = busy or folk.size() >= 2 or folk.any(func(w: Dictionary) -> bool: return w.wait > 4.0)
		var fed_up := cars.any(func(c: Dictionary) -> bool: return c.wait > 7.0)
		if fed_up and not busy: want = false
		for i in 2: if stop[i] != want: flip_(i)
		if want and not fed_up and stop[0] and stop[1] and clear_(0) and clear_(1) and out.size() < 4: whistle()

	var land: Scenery

	func _scene(c: Control) -> void:
		land = Scenery.new(c, Vector2(832, 434), 40, {"sky": Looker.sky(Color("8ab4cc")), "tilt": 44.0})
		land.ground(Looker.ground(Color("5f9048")), 6, 3.0)
		var band := func(y0: float, y1: float, high: float, col: Color, pat: int) -> void: land.m.box(land.floor_at(416, (y0 + y1) / 2.0) + Vector3(0, high / 2.0, 0), Vector3(11.6, high, (y1 - y0) / 75.0 / sin(deg_to_rad(44.0))), col, pat)
		band.call(TOP, LOW, 0.02, Color("4c4d54") if not has("slick") else Color("3c4450"), 7)
		for y0: float in [58.0, LOW]:
			band.call(y0, y0 + 46.0, 0.07, Looker.ground(Color("b8b2a4"), 0.4), 13)
			band.call(y0 + (40.0 if y0 < 100.0 else 0.0), y0 + (46.0 if y0 < 100.0 else 6.0), 0.1, Color("dcd6c8"), 0)
		for i in 9: if i != 4: land.m.box(land.floor_at(i * 96 + 32, 217) + Vector3(0, 0.03, 0), Vector3(0.64, 0.02, 0.09), Color("d8c060"))
		for i in 6: land.m.box(land.floor_at(416, TOP + 21 + i * 36) + Vector3(0, 0.03, 0), Vector3(1.33, 0.02, 0.4), Color("e8e4da"))
		for i in 4: land.put(Scenery.house(2.2, 1.6, [Color("d8c09a"), Color("a8b8a8"), Color("c8a8a0"), Color("9ab0c4")][i], [Color("8a4a3a"), Color("5a5a68"), Color("6a5040")][i % 3]), land.floor_at(110 + i * 206, 34))
		for x: float in [14.0, 214.0, 420.0, 626.0, 822.0]: land.prop("bush", x, 48, {}, x, 0.8)
		for i in 7: land.prop("tuft" if i % 3 else "bush", 40 + i * 126, 412 - (i % 2) * 12, {}, i * 40.0, 0.8)

	func _draw() -> void:
		frame("THE CROSSING", "%s left or right: stop or start that side. %s: send somebody over." % [Controls.key("move"), Controls.key("use")])
		head("near misses: %d of 3" % strikes, "%d point%s    %d s" % [points, "" if points == 1 else "s", maxi(0, int(ceilf(secs() - clock)))])
		done_draw()

	func paint(c: Control) -> void:
		if land == null: _scene(c)
		land.show(c, Vector2.ZERO)
		if has("slick"): for i in 8: c.draw_line(Vector2(60 + i * 104, 130 + (i % 3) * 64), Vector2(104 + i * 104, 130 + (i % 3) * 64), Color("8aa4b8", 0.5), 4)
		for i in 2: # the lines they stop at
			var x0 := 352.0 if i == 1 else 476.0
			c.draw_rect(Rect2(x0, TOP + 6 if i == 0 else 220, 5, 106), Color("ff5a4a") if stop[i] else Color("e8e4da"))
		var up: Array = []
		for q: Dictionary in cars: up.append([LANES[q.lane][0] + 26.0, "car", q])
		for w: Dictionary in out: up.append([w.y, "out", w])
		up.append([224.0, "norb", null])
		up.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
		for side in 2: # waiting
			var n := 0
			for w: Dictionary in folk:
				if w.side != side: continue
				var at := Vector2(340 - n * 48 if side == 0 else 492 + n * 48, TOP - 8 if side == 0 else LOW + 38)
				_who(c, w.kind, at, 0.0, 1.0 if side == 0 else -1.0, true)
				var k := clampf(1.0 - w.wait / (17.0 * Settings.by(1.3, 1.0)), 0, 1)
				if w.go < 0.0: c.draw_rect(Rect2(at + Vector2(-14, 5), Vector2(28 * k, 5)), Color("8ad87a") if k > 0.35 else Color("ff8a6a"))
				n += 1
		for q: Array in up:
			if q[1] == "car": _car(c, q[2])
			elif q[1] == "out": _who(c, q[2].kind, Vector2(q[2].x, q[2].y), t * 11.0 if q[2].back <= 0.0 else 0.0, 1.0 if q[2].side == 0 else -1.0, false)
			else:
				var at := Vector2(508, 224)
				body(c, at, 1.0, Color("e8b898"), Color("e8e83a"), Color("7a4a5a"), Color("5a3a24"), 0.0, "trilby")
				for i in 2: # an arm for each side
					var way := 1.0 if i == 0 else -1.0
					var hand_ := at + (Vector2(26 * way, -40) if stop[i] else Vector2(16 * way, -12))
					c.draw_line(at + Vector2(9 * way, -28), hand_, Color("e8b898"), 5)
					if stop[i]:
						var pts := PackedVector2Array()
						for k in 8: pts.append(hand_ + Vector2(0, -14) + Vector2.from_angle(PI / 8 + k * PI / 4) * 15.0)
						c.draw_colored_polygon(pts, Color("c8302a"))
						c.draw_rect(Rect2(hand_ + Vector2(-9, -17), Vector2(18, 5)), Color("fff8ea"))
		for i in 2: # and what each side's been told, big enough to see out of the corner of an eye
			label(c, Vector2(770 if i == 0 else 62, 88 if i == 0 else 361), "STOP" if stop[i] else "GO", 24, Color("ff8a7a") if stop[i] else Color("9af0a0"))
		over_all(c)

	func _car(c: Control, q: Dictionary) -> void:
		var at := Vector2(q.x, LANES[q.lane][0])
		var way: float = LANES[q.lane][1]
		motor(c, at + Vector2(0, 31), way, q.c, 0.94)
		if q.v < 20.0: c.draw_circle(at + Vector2(-44 * way, 10), 4, Color("ff4a3a"))
		if q.wait > 6.0 and at.x > 45.0 and at.x < 787.0: label(c, at + Vector2(0, -36), "HONK", 18, Color("ff9a8a"))

	func _who(c: Control, k: String, at: Vector2, walk: float, way: float, still: bool) -> void:
		var q: Array = WALKERS[k]
		if k == "ducks":
			for i in 6:
				var p := at + (Vector2(-14 + (i % 3) * 14, -6 - (i / 3) * 13) if still else Vector2(0, -way * i * 17.0))
				var s := 1.35 if i == 0 else 0.85
				p.x += sin(walk + i) * 2.0
				var key := "duck %d" % mini(i, 1)
				if not made.has(key): made[key] = Scenery.alone(c, held(Scenery.duck(Color("f4f0e0"), Color("3a8a5a")) if i == 0 else Scenery.duck(Color("f4d84a"), Color("f8e06a")), 25.0, 1.5), Vector2(130, 80), {"tilt": 24.0})
				c.draw_set_transform(p, sin(walk + i) * 0.08, Vector2.ONE * s * 0.42)
				(made[key] as Scenery).stand(c, Vector2.ZERO)
				c.draw_set_transform(Vector2.ZERO)
			return
		body(c, at, 0.78 if k == "kid" else 0.92, Color(q[3]), Color(q[4]), Color(q[5]), Color(q[6]), walk)
		if k == "leash": # there's a dog. You've got to believe her
			var d := at + (Vector2(24, -2) if still else Vector2(8, -way * 40.0))
			c.draw_line(at + Vector2(9, -18), d + Vector2(0, -10), Color("d83a4a"), 3)
			c.draw_arc(d + Vector2(0, -14), 9, 0, TAU, 14, Color("ffd84a"), 3)
		if k == "lady": c.draw_line(at + Vector2(14, -20), at + Vector2(15, 1), Color("7a5a3a"), 3)
		if k == "mime": for i in 3: c.draw_line(at + Vector2(-8, -29 + i * 6), at + Vector2(8, -29 + i * 6), Color("1c1a1e"), 2)


# ================================================================ lost property
class Lost extends Shift:
	## Eight things on the shelf, and somebody who's lost one, or says so. What they say fits one of them, or it isn't here.
	const KINDS := {"umbrella": "umbrella", "hat": "hat", "glove": "glove", "case": "suitcase", "bear": "bear", "boot": "boot", "mug": "mug", "horn": "trumpet"}
	const COLORS := {"red": "d8443a", "blue": "4a7ad0", "green": "4aa858", "yellow": "e8c03a"}
	const MARKS := ["plain", "spots", "stripes", "a star"]
	const HINT := {"umbrella": ["It keeps the rain off."], "hat": ["You wear it. Not on your hands or feet."], "glove": ["There used to be two. They go on hands."], "case": ["You put other things in it."], "bear": ["He's a good listener."], "boot": ["You'd want a foot."], "mug": ["It's no good without coffee."], "horn": ["The neighbors were glad when I lost it."]}
	const FOLK := [["Wanda", "e8b898", "c86a3a", "bun", "e87a9a"], ["Kiran", "a87850", "1c1a1e", "mop", "4a7ab8"], ["Ms. Quill", "e8d0b8", "b8b4ac", "bun", "6a5a7a"], ["Regular Steve", "e8c8a8", "4a3a2a", "flat", "c8b48a"], ["Gus", "c89070", "d8d4cc", "cap", "8a4a3a"], ["Mrs. Hendershot", "f0d0b8", "d8d4d0", "curls", "8a6a9a"], ["Dot", "e0b090", "8a3a2a", "curls", "5a8a5a"], ["A Man", "8a5a3c", "1c1a1e", "flat", "7a8a9a"], ["Some Kid", "f0c8a0", "f0d050", "mop", "5ab84a"], ["Mom", "f0c8b0", "a86a4a", "curls", "d88aa0"]]
	const YES := ["That's the one! How did you know?", "Oh, I've missed you. Not you.", "That's mine. I'd know it anywhere. I couldn't DESCRIBE it, but I'd know it.", "It's got my SANDWICH in it."]
	const NO := ["That's not mine. ...I'll take it, though.", "I've never seen that before in my life.", "No. But it's nice. Now I've lost two things.", "Did you hear ANYTHING I said?"]
	const NONE := ["Well, I'll keep looking. It might be on my head.", "Not here? ...Then where am I?", "Thanks for telling me the truth. Nobody does."]
	const WAS := ["It was RIGHT THERE.", "It's on the SHELF, dear. I can see it. I've got glasses. That's my other thing I lost."]
	const N := 8
	var shelf: Array = [] # {kind, color, mark}
	var at_ := 0 # 0 to 7, and 8 for "it isn't here"
	var who := 0
	var want := 0 # the one it is, or 8
	var clues: Array = []
	var left_ := 0.0
	var all_ := 1.0
	var served := 0
	var right_ := 0
	var streak := 0
	var after := 0.0 # they're walking off
	var ok := false
	var heard := 0.0
	var think := 0.0
	var fresh := 0 # what's just been put up
	var last_who := -1

	func set_up() -> void:
		for i in N: shelf.append(_new())
		_next()

	func total() -> int: return 8
	func stars() -> int: return 3 if points >= 19 else 2 if points >= 13 else 1 if points >= 6 else 0
	func patience() -> float: return (30.0 - grade * 1.6 + (7.0 if has("fib") else 6.0 if has("back") else 3.0 if has("quiet") else 0.0)) * Settings.by(1.4, 1.0)

	func _new() -> Dictionary:
		for i in 60:
			var q := {"kind": KINDS.keys().pick_random(), "color": COLORS.keys().pick_random(), "mark": MARKS.pick_random()}
			if not shelf.any(func(s: Dictionary) -> bool: return s.kind == q.kind and s.color == q.color and s.mark == q.mark) and shelf.filter(func(s: Dictionary) -> bool: return s.kind == q.kind).size() < 3: return q
		return {"kind": "bear", "color": "red", "mark": "plain"}

	## Everything that could be said about one of them: [words, a test of whether it's so for whatever's in place i]
	func about(q: Dictionary, i: int) -> Array:
		var l: Array = []
		l.append([HINT[q.kind][0], func(k: int) -> bool: return shelf[k].kind == q.kind])
		l.append(["It's %s." % q.color, func(k: int) -> bool: return shelf[k].color == q.color])
		l.append(["It's plain. No pattern." if q.mark == "plain" else "It's got %s on it." % q.mark, func(k: int) -> bool: return shelf[k].mark == q.mark])
		for c: String in COLORS: if c != q.color: l.append(["It isn't %s." % c, func(k: int) -> bool: return shelf[k].color != c])
		for m: String in MARKS: if m != q.mark: l.append(["It isn't plain." if m == "plain" else "It doesn't have %s on it." % m, func(k: int) -> bool: return shelf[k].mark != m])
		if i < N:
			l.append(["It's on the %s shelf." % ["top", "bottom"][i / 4], func(k: int) -> bool: return k / 4 == i / 4])
			for j in range(maxi(i / 4 * 4, i - 1), mini(i / 4 * 4 + 4, i + 2)):
				if j == i: continue
				var c2: String = shelf[j].color
				l.append(["It's right next to something %s." % c2, func(k: int) -> bool: return range(maxi(k / 4 * 4, k - 1), mini(k / 4 * 4 + 4, k + 2)).any(func(z: int) -> bool: return z != k and shelf[z].color == c2)])
		return l

	## How many of the things said have to be so, for it to be that one.
	func fits(k: int, l: Array) -> bool:
		var n := l.filter(func(c: Array) -> bool: return c[1].call(k)).size()
		return n == 0 if has("back") else n == l.size() - 1 if has("fib") else n == l.size()

	func _next() -> void:
		if served >= total(): return
		while who == last_who: who = randi() % FOLK.size()
		last_who = who
		clues = []
		var gone: bool = grade > 0 and served > 0 and randf() < 0.2 # it isn't here
		for go in 400:
			want = N if gone and go < 250 else randi() % N
			var q: Dictionary = _new() if want == N else shelf[want]
			var pool := about(q, want)
			if has("back"): # not one word of it's so
				var other: Array = []
				for k in N: if k != want: other += about(shelf[k], k)
				pool = other.filter(func(c: Array) -> bool: return want == N or not c[1].call(want))
			elif has("fib") and want < N: # and one of these goes in with the rest
				var lies: Array = []
				for k in N: if k != want: lies += about(shelf[k], k).filter(func(c: Array) -> bool: return not c[1].call(want))
				pool.shuffle()
				var lie: Array = lies.pick_random()
				pool = pool.slice(0, 3 if grade < 5 else 3)
				pool.append(lie)
			pool.shuffle()
			var l: Array = []
			for c: Array in pool:
				if l.any(func(z: Array) -> bool: return z[0] == c[0]): continue
				l.append(c)
				if l.size() == (4 if has("fib") else 3): break
			if l.size() < 3: continue
			var fit := range(N).filter(func(k: int) -> bool: return fits(k, l))
			if want == N and fit.is_empty() or want < N and fit == [want]:
				# a first day, and they come out with what it is
				if grade == 0 and not l.any(func(c: Array) -> bool: return c[0] == HINT[q.kind][0]): continue
				clues = l
				break
		if clues.is_empty(): # it never comes to this, but nobody's to be left standing there
			want = 0
			clues = about(shelf[0], 0).slice(0, 3)
		all_ = patience()
		left_ = all_
		heard = 0.0
		think = 0.0
		noise("ding", -12.0)

	func said_so_far() -> int: return clues.size() if not has("quiet") else clampi(1 + int(heard / 3.2), 1, clues.size())

	func step(dt: float) -> void:
		if ended or over_: return
		aged(dt)
		if after > 0.0:
			after -= dt
			if after <= 0.0:
				if served >= total(): close_up("That's everybody. The shelf's got a lot of ROOM on it. It's mostly shelf.")
				else: _next()
			return
		heard += dt
		left_ -= dt
		if left_ <= 0.0:
			give(-1)
			return
		if ai >= 0.0: _think(dt)

	func give(k: int) -> void:
		if after > 0.0 or over_: return
		ok = k == want
		served += 1
		after = 1.9
		var name_: String = FOLK[who][0]
		if ok:
			right_ += 1
			streak += 1
			var n := 3 if left_ > all_ * 0.4 else 2
			points += n
			if streak % 4 == 0: tips += 1
			noise("good", -4.0, 1.0 + streak * 0.04)
			say_(Fresh.of(YES) if k < N else Fresh.of(NONE), 1.9)
			pop_(Vector2(120, 250), "+%d%s" % [n, "" if n == 3 else "  (slow)"], Color("a8f0b0"))
			if k < N and randf() < 0.3: talk.append([name_, "You found my %s, hon. I didn't think I'd described it right. I hadn't." % KINDS[shelf[k].kind] if name_ in ["Wanda", "Dot", "Mom"] else "You found my %s. I'd given up. I'd given it a funeral." % KINDS[shelf[k].kind]])
		else:
			streak = 0
			noise("bad", -5.0)
			say_("They've gone. They got bored." if k < 0 else WAS[served % 2] if k == N else Fresh.of(NO), 1.9)
		if k >= 0 and k < N: # it's gone, and there's always something else been lost
			shelf[k] = _new()
			fresh = k

	func _input(e: InputEvent) -> void:
		if ended or over_ or ai >= 0.0 or robot: return
		var was := at_
		if e.is_action_pressed("g_right"): at_ = at_ if at_ == N else at_ / 4 * 4 + (at_ % 4 + 1) % 4
		elif e.is_action_pressed("g_left"): at_ = at_ if at_ == N else at_ / 4 * 4 + (at_ % 4 + 3) % 4
		elif e.is_action_pressed("g_down"): at_ = mini(N, at_ + 4)
		elif e.is_action_pressed("g_up"): at_ = 6 if at_ == N else at_ - 4 if at_ > 3 else at_
		elif e is InputEventMouseMotion and pane:
			var q := pane.get_global_transform().affine_inverse() * (e.position as Vector2)
			for i in N + 1: if slot(i).has_point(q): at_ = i
		elif pressed(e):
			if e is InputEventMouseButton and pane and not slot(at_).has_point(pane.get_global_transform().affine_inverse() * (e.position as Vector2)): return
			give(at_)
		else: return
		if was != at_: noise("pick", -10.0)
		get_viewport().set_input_as_handled()

	func _think(dt: float) -> void:
		think += dt
		if said_so_far() < clues.size() or think < 3.0 + ai * 22.0 * (1.4 if has("fib") else 1.0): return
		give(want if randf() > ai * 0.55 else randi() % (N + 1))

	func slot(i: int) -> Rect2: return Rect2(272 + (i % 4) * 138, 56 + (i / 4) * 154, 128, 138) if i < N else Rect2(272, 372, 542, 44)

	func _draw() -> void:
		frame("LOST PROPERTY", "%s: look along the shelf     %s: hand it over" % [Controls.key("move"), Controls.key("use")])
		head("%d of %d" % [mini(served + 1, total()), total()], "%d" % points)
		done_draw()

	func paint(c: Control) -> void:
		if not made.has("room"): _room(c)
		made.room.show(c, Vector2.ZERO)
		# whoever it is
		var f: Array = FOLK[who]
		var gone := after > 0.0 and after < 1.0
		if not gone:
			var mood := (1.0 if ok else -1.0) if after > 0.0 else lerpf(-0.6, 0.2, left_ / all_)
			SnackStand.bust(c, Vector2(128, 314), 1.35, f, mood)
			made.counter.show(c, Vector2(0, 350))
			c.draw_string(Kit.bold, Vector2(0, 396), f[0], HORIZONTAL_ALIGNMENT_CENTER, 256, 22, Color("ffe8b0"))
			c.draw_rect(Rect2(28, 406, 200, 12), Color(0, 0, 0, 0.6))
			c.draw_rect(Rect2(30, 408, 196 * clampf(left_ / all_, 0, 1), 8), Color("8ad87a") if left_ > all_ * 0.4 else Color("ffb05a") if left_ > all_ * 0.18 else Color("ff7a6a"))
			var tall := 24 + (4 if has("fib") else 3) * 44
			c.draw_rect(Rect2(10, 12, 236, tall), Color("f6f0dc"))
			c.draw_colored_polygon(PackedVector2Array([Vector2(112, 11 + tall), Vector2(136, 11 + tall), Vector2(126, 28 + tall)]), Color("f6f0dc"))
			for i in range(1, mini(said_so_far() + 1, clues.size())): c.draw_line(Vector2(22, 19 + i * 44), Vector2(234, 19 + i * 44), Color("2a2420", 0.25), 1.0) # where one ends and the next begins
			for i in said_so_far(): c.draw_multiline_string(Kit.ui, Vector2(22, 38 + i * 44), clues[i][0], HORIZONTAL_ALIGNMENT_LEFT, 216, fit(Kit.ui, clues[i][0], 19, 216, 46), 2, Color("2a2420"))
			if said_so_far() < clues.size(): c.draw_string(Kit.ui, Vector2(22, 38 + said_so_far() * 44), "Um...", HORIZONTAL_ALIGNMENT_LEFT, -1, 19, Color("6a6058"))
		for i in N:
			var r := slot(i)
			if after > 0.0 and i == want: c.draw_rect(r, Color("9af0a0", 0.35))
			var q: Dictionary = shelf[i]
			Solid.stand(c, "%s %s %s" % [q.kind, q.color, q.mark], Vector2(r.get_center().x, r.end.y - 25), 1.0, _thing.bind(q, Vector2(0, -float(LOW[q.kind]))), {"size": Vector2(130, 120)})
			c.draw_string(Kit.ui, r.position + Vector2(0, r.size.y - 6), shelf[i].color, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 17, Color("e8e0d0"))
			if i == at_ and after <= 0.0: c.draw_rect(r.grow(3), UI.AMBER, false, 4.0)
		var b := slot(N)
		c.draw_rect(b, Color("2e2822"))
		c.draw_string(Kit.bold, b.position + Vector2(0, 30), "\"It isn't here.\"", HORIZONTAL_ALIGNMENT_CENTER, b.size.x, 22, Color("ffe8b0"))
		if after > 0.0 and want == N: c.draw_rect(b, Color("9af0a0", 0.35))
		if at_ == N and after <= 0.0: c.draw_rect(b.grow(3), UI.AMBER, false, 4.0)
		var rule := "OPPOSITE DAY: none of it's true" if has("back") else "One thing they say ISN'T so" if has("fib") else ""
		if rule != "": label(c, Vector2(543, 30), rule, 20, Color("ffd890"))
		for q: Array in pops: label(c, q[0] + Vector2(0, -34.0 * q[3]), q[1], 22, q[2])
		if said_t > 0.0 and after > 0.0: label(c, Vector2(543, 214), said, 22, UI.TEXT)

	const LOW := {"umbrella": 48, "hat": 22, "glove": 38, "case": 36, "bear": 47, "boot": 39, "mug": 36, "horn": 28} # how far down each one goes

	func _room(c: Control) -> void:
		var b := Scenery.new(c, Vector2(832, 434), 420, {"tilt": 8.0, "dim": 0.85})
		b.wall(Color("5a6a72"), 1)
		for x: float in [262.0, 820.0]: b.m.box(b.wall_at(x, 210, 0.14), Vector3(0.14, 5.9, 0.34), Color("6a4c30"), 1)
		b.panel(Rect2(262, 0, 558, 434), Color("4e3a28"), 1, 0.03)
		for i in 5: b.m.box(b.wall_at(266 + i * 138, 190, 0.14), Vector3(0.06, 4.0, 0.3), Color("6a4c30"), 1)
		for y: float in [182.0, 336.0]: b.m.box(b.wall_at(541, y, 0.24), Vector3(7.5, 0.33, 0.46), Color("80603e"), 1)
		b.panel(Rect2(24, 236, 74, 62), Color("8a6a48"), 1, 0.04).panel(Rect2(30, 242, 62, 50), Color("c89a62"), 0, 0.05)
		for i in 3: b.panel(Rect2(35 + i * 19, 250 + i % 2 * 9, 15, 19), [Color("f4ecd4"), Color("e8d080"), Color("a8cce0")][i], 0, 0.07)
		b.m.cyl(b.wall_at(214, 262, 0.05), 0.02, 0.02, 0.2, Color("3a3a40")).ball(b.wall_at(214, 262, 0.06), Vector3(0.26, 0.26, 0.05), Color("e8e4d8"))
		made["room"] = b
		var d := Scenery.new(c, Vector2(256, 84), 14, {"tilt": 24.0, "clear": true, "dim": 0.9})
		d.m.box(Vector3(0, -0.6, 0.0), Vector3(3.6, 1.2, 0.5), Color("6a4c30"), 1).box(Vector3(0, 0.0, 0.0), Vector3(3.7, 0.09, 0.66), Color("8a6440"), 17)
		made["counter"] = d

	## One of them, with what's on it.
	func _thing(c: Solid, q: Dictionary, at: Vector2) -> void:
		var col := Color(COLORS[q.color])
		var ink := col.darkened(0.55)
		var body_ := Rect2(at + Vector2(-26, -20), Vector2(52, 44)) # where the pattern goes
		match q.kind:
			"umbrella":
				var l := PackedVector2Array()
				for i in 13: l.append(at + Vector2(0, 2) + Vector2.from_angle(PI + i * PI / 12.0) * 48.0)
				c.draw_colored_polygon(l, col)
				c.draw_line(at + Vector2(0, 0), at + Vector2(0, 40), Color("d8c8a8"), 4)
				c.draw_arc(at + Vector2(-7, 40), 7, 0, PI, 8, Color("d8c8a8"), 4)
				body_ = Rect2(at + Vector2(-26, -30), Vector2(52, 28))
			"hat":
				c.draw_rect(Rect2(at + Vector2(-26, -30), Vector2(52, 44)), col)
				c.draw_line(at + Vector2(-46, 17), at + Vector2(46, 17), col.darkened(0.2), 9)
				body_ = Rect2(at + Vector2(-24, -28), Vector2(48, 38))
			"glove":
				c.draw_rect(Rect2(at + Vector2(-22, -8), Vector2(44, 46)), col)
				for i in 4: c.draw_line(at + Vector2(-17 + i * 11.5, -6), at + Vector2(-17 + i * 11.5, -34 + absf(i - 1.5) * 5), col, 9.5)
				c.draw_line(at + Vector2(20, 14), at + Vector2(38, -4), col, 11)
				body_ = Rect2(at + Vector2(-20, -5), Vector2(40, 38))
			"case":
				c.draw_rect(Rect2(at + Vector2(-44, -20), Vector2(88, 56)), col)
				c.draw_rect(Rect2(at + Vector2(-14, -34), Vector2(28, 15)), ink, false, 5)
				body_ = Rect2(at + Vector2(-36, -14), Vector2(72, 44))
			"bear":
				for x: float in [-16.0, 16.0]:
					c.draw_circle(at + Vector2(x, -36), 9, col)
					c.draw_circle(at + Vector2(x * 1.5, 8), 10, col)
					c.draw_circle(at + Vector2(x, 36), 11, col)
				c.draw_circle(at + Vector2(0, 14), 27, col)
				c.draw_circle(at + Vector2(0, -22), 20, col)
				for x: float in [-7.0, 7.0]: c.draw_circle(at + Vector2(x, -25), 2.8, Color("1c1a1e"))
				c.draw_circle(at + Vector2(0, -16), 4, Color("1c1a1e"))
				body_ = Rect2(at + Vector2(-19, -4), Vector2(38, 36))
			"boot":
				c.draw_rect(Rect2(at + Vector2(-24, -36), Vector2(32, 66)), col)
				c.draw_rect(Rect2(at + Vector2(-24, 8), Vector2(62, 24)), col)
				c.draw_rect(Rect2(at + Vector2(-26, 32), Vector2(66, 7)), ink)
				body_ = Rect2(at + Vector2(-22, -32), Vector2(28, 58))
			"mug":
				c.draw_arc(at + Vector2(28, 4), 15, -PI / 2, PI / 2, 12, col, 8)
				c.draw_rect(Rect2(at + Vector2(-32, -24), Vector2(60, 60)), col)
				body_ = Rect2(at + Vector2(-28, -18), Vector2(52, 48))
			"horn":
				c.draw_line(at + Vector2(-44, 0), at + Vector2(26, 0), col, 11)
				c.draw_colored_polygon(PackedVector2Array([at + Vector2(20, -7), at + Vector2(48, -28), at + Vector2(48, 28), at + Vector2(20, 7)]), col)
				c.draw_rect(Rect2(at + Vector2(-24, -2), Vector2(36, 26)), col, false, 7)
				for i in 3: c.draw_line(at + Vector2(-16 + i * 11, -4), at + Vector2(-16 + i * 11, -18), Color("e8e0d0"), 5)
				body_ = Rect2(at + Vector2(24, -14), Vector2(22, 28))
		var pale := Color("fff8e8")
		var m := body_.get_center()
		match q.mark:
			"spots":
				var s := body_.size * 0.3
				for p: Vector2 in [Vector2.ZERO, Vector2(-1, -1), Vector2(1, -1), Vector2(-1, 1), Vector2(1, 1)]: c.draw_circle(m + p * s, clampf(body_.size.x * 0.09, 3.0, 5.5), pale)
			"stripes": for i in 3: c.draw_rect(Rect2(body_.position + Vector2(0, body_.size.y * (0.12 + i * 0.32)), Vector2(body_.size.x, body_.size.y * 0.14)), pale)
			"a star":
				var l := PackedVector2Array()
				var r := minf(body_.size.x, body_.size.y) * 0.48
				for i in 10: l.append(m + Vector2.from_angle(-PI / 2 + i * PI / 5) * (r if i % 2 == 0 else r * 0.45))
				c.draw_colored_polygon(l, pale)

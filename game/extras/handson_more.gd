class_name HandsOnMore
extends RefCounted
## SPOILERS. More of what's in handson.gd: things he does himself, each in its own way. HandsOn.play() deals them out.


# ================================================================ forty pies

class Pies extends HandsOn.Hands:
	## He's counting. Wanda never stops talking, and some of it's numbers. It can't go wrong: he only has to go back a few.
	## [where he'd got to, what she says, what it could have been]
	const CUTS := [[7, "Table SIX, hon! More gravy!", [6, 7, 16]], [16, "That's FOURTEEN dollars, sugar!", [14, 16, 60]], [25, "Order TWENTY FIVE! Twenty five's UP!", [25, 52, 31]], [34, "That's FORTY THREE cents change!", [43, 30, 34]]]
	const WELL := ["Nice try, Wanda.", "I've counted in worse places.", "...She helped? Why would she help?", "Thirty four. I'm a machine."]
	const LOST := "No. That was HER number. Back up a few."
	var n := 0.0
	var cut := 0
	var asked := false
	var pick := 1
	var wrong := 0
	var order: Array = []
	var face: Texture2D = Art.pic("face-" + Art.FACES["Wanda"]) if Art.FACES.has("Wanda") else null

	func matters() -> int: return 1

	func begin() -> void: say("One. Two. Don't talk to me. Three...")

	func step(dt: float) -> void:
		said_t += dt
		if ended or asked: return
		if rest > 0.0:
			rest -= dt
			return
		var was := int(n)
		n += dt * (3.2 + n * 0.08) * Settings.by(0.8, 1.0)
		if int(n) != was:
			Sound.play("tick", -10.0, 0.9 + n * 0.012)
			if int(n) % 9 == 5: say("%s." % ", ".join(PackedStringArray([str(int(n) - 1), str(int(n))])))
		if cut < CUTS.size() and int(n) >= CUTS[cut][0]:
			n = float(CUTS[cut][0])
			asked = true
			order = (CUTS[cut][2] as Array).duplicate()
			order.shuffle()
			pick = 1
			Sound.play("bell", -4.0)
			say("...Where was I?", UI.AMBER)
		elif n >= 40.0:
			n = 40.0
			Sound.play("win")
			say("FORTY. In your face, Wanda. ...Sorry, Wanda.", UI.GREEN)
			end(maxf(0.7, 1.0 - wrong * 0.1), 1.2)

	func rolls() -> Array: return ["left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or not asked: return
		if e.is_action_pressed("g_left"): pick = maxi(0, pick - 1)
		elif e.is_action_pressed("g_right"): pick = mini(2, pick + 1)
		elif e is InputEventMouseButton and e.pressed:
			for i in 3: if _card(i).has_point(mouse_at(e)): pick = i
			if used(e): _say()
			return
		elif used(e): _say()
		else: return
		get_viewport().set_input_as_handled()

	func _say() -> void:
		asked = false
		if order[pick] == CUTS[cut][0]:
			Sound.play("good", -3.0)
			poof(_card(pick).get_center())
			say(WELL[cut], UI.GREEN)
			cut += 1
			rest = 0.7
		else:
			wrong += 1
			Sound.play("bonk", -5.0)
			say(LOST, Color("ff8a7a"))
			n -= 4.0
			rest = 1.0

	func _card(i: int) -> Rect2: return Rect2(pic().position + Vector2(150 + i * 190, 300), Vector2(160, 62))

	var freezer: Scenery

	func _shelves() -> void:
		freezer = Scenery.new(self, Vector2(840, 374), 366, {"tilt": 16.0})
		freezer.wall(Color("dfe8ee"), 14).ground(Color("9aa8b0"), 14)
		for x: float in [12.0, 828.0]: freezer.m.box(freezer.wall_at(x, 190, 0.35), Vector3(0.12, 5.0, 0.7), Color("8a98a4"))
		for row in 4:
			freezer.m.box(freezer.wall_at(420, 88 + row * 62, 0.35), Vector3(10.9, 0.06, 0.66), Color("a8b4be"))
			for i in 10:
				var at := freezer.wall_at(74 + i * 77, 84 + row * 62, 0.42)
				freezer.m.cyl(at, 0.2, 0.29, 0.13, Color("8a9298"), 0, 0, 14).ball(at + Vector3(0, 0.13, 0), Vector3(0.27, 0.11, 0.24), Color("d8a050"))
				for k in 3: freezer.m.box(at + Vector3((k - 1) * 0.11, 0.225 - absi(k - 1) * 0.02, 0.06), Vector3(0.03, 0.03, 0.12), Color("8a4a24"))

	func _draw() -> void:
		frame("FORTY PIES", "Which number was he on?   %s Pick   %s That one" % [Controls.key("move"), Controls.key("use")] if asked else "Remember where he's got to. She isn't going to stop.")
		var r := pic()
		var a := r.position
		if freezer == null: _shelves()
		freezer.show(self, a)
		for i in 40:
			var q := a + Vector2(74 + (i % 10) * 77, 74 + (i / 10) * 62)
			var now_ := i == int(n) - 1 and not ended
			if now_: draw_arc(q + Vector2(0, -8), 33, 0, TAU, 28, UI.AMBER, 5)
			if i < int(n): draw_polyline([q + Vector2(6, -2), q + Vector2(13, 6), q + Vector2(26, -14)], Color("2a8a4a"), 5)
		if not asked and not ended and rest <= 0.0:
			var q := a + Vector2(74 + ((int(n) - 1) % 10) * 77, 74 + ((maxi(1, int(n)) - 1) / 10) * 62)
			if n >= 1.0: shout(q + Vector2(0, -34), str(int(n)), 30, UI.AMBER, Kit.title)
		if asked:
			draw_rect(Rect2(a, Vector2(840, 374)), Color(0.05, 0.05, 0.07, 0.8))
			var f := Rect2(a + Vector2(56, 62), Vector2(170, 170))
			if face: draw_texture_rect(face, f, false)
			draw_rect(f.grow(2), UI.LINE, false, 3)
			var b := Rect2(a + Vector2(256, 86 + sin(t * 9.0) * 3.0), Vector2(530, 110))
			draw_rect(b, Color("f4ecd4"))
			draw_colored_polygon([b.position + Vector2(2, 40), b.position + Vector2(-22, 56), b.position + Vector2(2, 72)], Color("f4ecd4"))
			middle(b.get_center() + Vector2(0, 11), CUTS[cut][1], fit(Kit.bold, CUTS[cut][1], 31, b.size.x - 28.0), Color("a83028"), Kit.bold)
			for i in 3:
				draw_rect(_card(i), Color("efe8d2") if i == pick else Color("a8a290"))
				middle(_card(i).get_center() + Vector2(0, 14), str(order[i]), 38, Color("2a2420"), Kit.title)
				if i == pick: draw_rect(_card(i).grow(5), UI.GREEN, false, 4)
		strip()


# ================================================================ with his hat off

class Bare extends HandsOn.Hands:
	## The hat's on the scale, and his hair's out. Keep the hat stand between it and whoever's walking by.
	## Everybody: [who, how they go: [when, where along], what they say if they see it, color]
	const BY := [["A lady with a bag", [[0.0, -1.3], [4.2, 1.3]], "\"Oh! It's like a nest.\"", "a86a8a"], ["A jogger", [[0.0, 1.3], [2.3, -1.3]], "\"Whoa. Good for you, man.\"", "4a8aa8"],
		["A kid", [[0.0, -1.3], [1.7, 0.1], [2.9, 0.1], [4.1, -0.75], [6.2, 1.3]], "\"Mommy, that man's got a whole head.\"", "d8a03a"], ["Two ladies who know Mom", [[0.0, 1.3], [1.6, 0.5], [2.6, -0.6], [3.7, 0.6], [5.6, -1.3]], "\"BARB'S boy! With hair! I'll phone her.\"", "6a9a5a"]]
	const DIAL := ["BONNET", "FEDORA", "TRILBY"]
	const SCALE := ["Reginald: \"It could still be a bonnet, sir.\"", "Reginald: \"Ruling out the beach.\"", "Reginald: \"A fedora? No. No, it's narrower.\"", "Reginald: \"One and three quarter inches. Oh, sir.\""]
	const SAFE := ["Didn't see a thing.", "That's one witness fewer.", "I've always been a hat stand.", "They looked right at me. They saw hats."]
	var n := 0
	var go := -0.9
	var s := 0.0 # where the stand is
	var seen := false # by this one
	var nope := 0.0 # how long he's been out in the open
	var hits := 0
	var shame := 0.0
	var face: Texture2D = Art.pic("face-" + Art.FACES["Reginald"]) if Art.FACES.has("Reginald") else null

	func matters() -> int: return 2

	func begin() -> void: say(SCALE[0])

	func where() -> float:
		var l: Array = BY[n][1]
		for i in l.size() - 1:
			if go <= l[i + 1][0]: return lerpf(l[i][1], l[i + 1][1], clampf((go - l[i][0]) / (l[i + 1][0] - l[i][0]), 0.0, 1.0))
		return l[-1][1]

	func hidden() -> bool: return absf(where() - s) < Settings.by(0.5, 0.42)

	func step(dt: float) -> void:
		said_t += dt
		shame = maxf(0.0, shame - dt)
		if ended: return
		s = clampf(s + Controls.stick().x * dt * 1.9, -1.0, 1.0)
		go += dt * Settings.by(0.75, 0.92)
		if go < 0.0: return
		if absf(where()) < 0.98 and not seen:
			nope = nope + dt if not hidden() else maxf(0.0, nope - dt)
			if nope > Settings.by(0.85, 0.7):
				seen = true
				shame = 2.0
				Sound.play("bonk", -3.0)
				Sound.play("cluck", -6.0)
				say(BY[n][2], Color("ff8a7a"))
		if go < BY[n][1][-1][0]: return
		if not seen:
			hits += 1
			Sound.play("good", -4.0, 1.0 + n * 0.08)
			poof(pic().position + Vector2(500, 90), SAFE[n], UI.GREEN, 10, "hat")
		n += 1
		nope = 0.0
		seen = false
		go = -1.1
		if n >= BY.size():
			n = BY.size() - 1
			go = 99.0
			Sound.play("win")
			say("The scale says: TRILBY.", UI.GREEN)
			end(hits / float(BY.size()), 1.6)
		else: say(SCALE[n])

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and not ended: s = clampf((mouse_at(e).x - pic().position.x - 540.0) / 230.0, -1.0, 1.0)

	var shop: Scenery

	func _draw() -> void:
		frame("THE BRIM SCALE", "%s slides the hat stand. Nobody sees the hair." % Controls.key("move"))
		var r := pic()
		var a := r.position
		if shop == null:
			shop = Scenery.new(self, r.size, 292, {"dim": 0.6})
			shop.wall(Color("8a6a58"), 8, Color("5a4030")).ground(Color("9a6e4e"), 1)
			for y: float in [30.0, 230.0]: shop.m.box(shop.wall_at(545, y, 0.14), Vector3(7.9, 0.09, 0.28), Color("9a7858"), 1)
		shop.show(self, a)
		for i in 7:
			Net.Pic.hat(self, a + Vector2(290 + i * 84, 26), 0.42, ["bowler", "fedora", "bowler", "trilby", "fedora", "bowler", "fedora"][i], [Color("5a6a5a"), Color("7a5a4a"), Color("3a3a4a")][i % 3])
		var mid := a + Vector2(540, 0)
		# whoever's going by, on the far side
		if go > 0.0 and not ended:
			var c := Color(BY[n][3])
			for k in (2 if n == 3 else 1):
				var tall := 0.72 if n == 2 else 1.0
				var q := mid + Vector2(where() * 268.0 + k * 40, 292 - absf(sin(go * 9.0)) * 5.0)
				if q.x < a.x + 246 or q.x > a.x + 816: continue
				var h := q + Vector2(0, -104 * tall)
				var to := signf(mid.x - h.x) if absf(mid.x - h.x) > 20 else 0.0
				Dolls.draw(self, Dolls.stranger(c, Color("e0b090"), Color(["5a4030", "3a2a22", "d8b070", "a8a29c"][n]).lightened(k * 0.2), "", c.darkened(0.45)), q + Vector2(0, 28), 1.16 * tall, {"face": to, "gape": 1.0 if seen else 0.0, "walk": 1.4, "slot": k})
				if not seen and absf(where()) < 0.98: draw_line(h + Vector2(to * 20, 0), mid + Vector2(0, 178), Color(UI.GREEN if hidden() else Color("ff6a5a"), 0.28), 5)
		_him(mid + Vector2(0, 372))
		_stand(mid + Vector2(s * 104.0, 372))
		_scale(a)
		strip()

	func _him(foot: Vector2) -> void:
		var red := clampf(shame, 0.0, 1.0)
		var look := clampf(where(), -1, 1) * 0.6 if go > 0.0 and not ended else sin(t * 5.0) * 0.5 # nobody's seen his hair since Tuesday
		Dolls.draw(self, Dolls.him_flushed(Color("e86a5a"), red * 0.7).merged({"hat": "", "hair_style": "spike"}, true), foot, 1.5, {"gaze": Vector2(look, 0), "walk": 0.0})

	func _stand(foot: Vector2) -> void:
		draw_line(foot, foot + Vector2(0, -215), Color("8a6038"), 10)
		for q: float in [-1.0, 1.0]: draw_line(foot + Vector2(0, -14), foot + Vector2(q * 34, 0), Color("8a6038"), 8)
		for q: Array in [[-30, -122, "bowler", "4a5a7a"], [30, -132, "fedora", "7a4a4a"], [-26, -170, "fedora", "5a6a4a"], [28, -182, "bowler", "6a5a3a"], [0, -212, "fedora", "8a7a5a"]]: Net.Pic.hat(self, foot + Vector2(q[0], q[1]), 0.72, q[2], Color(q[3]))

	func _scale(a: Vector2) -> void:
		draw_rect(Rect2(a + Vector2(14, 236), Vector2(222, 138)), Color("7a5a3e"))
		draw_rect(Rect2(a + Vector2(14, 230), Vector2(222, 10)), Color("a87c50"))
		var f := Rect2(a + Vector2(22, 250), Vector2(84, 84))
		if face: draw_texture_rect(face, f, false)
		draw_rect(f, UI.LINE, false, 2)
		var c := a + Vector2(126, 176)
		draw_circle(c, 88, Color("c8a24a"))
		draw_circle(c, 80, Color("f4ecd4"))
		var k := (n + clampf(go / float(BY[n][1][-1][0]), 0.0, 1.0)) / BY.size() if not ended else 1.0
		var an := lerpf(-PI + 0.35, -0.35, clampf(k - 0.12, 0.0, 0.88) / 0.88) + sin(t * 8.0) * 0.06 * (0.0 if ended else 1.0)
		for i in 3:
			var q := c + Vector2.from_angle(lerpf(-PI + 0.4, -0.4, i / 2.0)) * Vector2(50, 58)
			middle(q + Vector2(0, 5), DIAL[i], 14, Color("3a7a4a") if i == 2 else Color("7a5a3a"), Kit.bold)
		draw_line(c, c + Vector2.from_angle(an) * 74, Color("d8322a"), 4)
		draw_circle(c, 9, Color("5a3a2a"))
		Net.Pic.hat(self, a + Vector2(126, 86), 0.95, "trilby", Color("34323a"))
		for i in BY.size(): draw_circle(a + Vector2(126 + i * 26, 350), 8, Color("3a2a1e") if i > n or i == n and not ended and go < 90.0 else UI.GREEN)


# ================================================================ smile

class Smile extends HandsOn.Hands:
	## A face takes more holding up than anybody thinks. Three parts of it, and they all slide. Then there's the picture.
	const OF := {
		"cheese": {"title": "SAY CHEESE", "parts": ["EYEBROWS", "SMILE", "NOT CRYING"], "shots": [[[1.4, "\"Ho ho! On THREE, kid.\""], [1.5, "\"One.\""], [1.5, "\"Two.\""], [2.0, "\"...The elf's dropped the film.\""], [1.6, "\"Two and a half.\""], [1.0, "\"THREE!\""]]],
			"ask": "With the top teeth. And don't cry. I cried last time.", "good": "I'm happy in it. It's right there. It's evidence.", "bad": "I look like I'm being told something."},
		"glamour": {"title": "GLAMOUR ZONE", "parts": ["SMOULDER", "CHIN", "FEATHER"], "shots": [[[1.6, "\"Chin on nothing. Think about moss.\""], [1.6, "\"Hold it. HOLD it. Lasers!\""], [1.2, "\"And...\""]], [[1.6, "\"Now you've just heard a UFO. But in a nice way.\""], [1.6, "\"Bring in the FAN!\""], [2.0, "\"Work it! Work the fan!\""], [1.0, "\"And...\""]]],
			"ask": "Nine poses. She only wants the one where I look employed.", "good": "Who IS that? He looks like he owns a boat.", "bad": "I look like a wizard's divorce."}}
	var q: Dictionary = {}
	var up: Array = [0.9, 0.75, 0.85]
	var fast: Array = [0.13, 0.19, 0.16]
	var pick := 1
	var n := 0
	var i_ := 0
	var clock := 0.0
	var flash := 0.0
	var kept: Array = [] # what he looked like when it went off
	var marks: Array = []

	func matters() -> int: return 2

	func begin() -> void:
		q = OF[o.get("of", "cheese")]
		say(q.ask)
		clock = -0.6

	func windy() -> bool: return n == 1 and i_ >= 1

	func step(dt: float) -> void:
		said_t += dt
		flash = maxf(0.0, flash - dt * 1.6)
		if ended: return
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				if n + 1 >= q.shots.size():
					end(marks.reduce(func(a: float, b: float) -> float: return a + b, 0.0) / marks.size(), 0.1)
					return
				n += 1
				i_ = 0
				clock = 0.0
				kept = []
				up = [0.8, 0.8, 0.8]
				say(q.shots[n][0][1], UI.AMBER)
			return
		for i in 3: up[i] = maxf(0.0, up[i] - dt * float(fast[i]) * Settings.by(0.75, 1.0) * (1.25 if windy() else 1.0) * (1.0 + 0.4 * sin(t * 1.3 + i * 2.0)))
		var had := clock
		clock += dt
		if had < 0.0 and clock >= 0.0: say(q.shots[n][0][1], UI.AMBER)
		if clock < q.shots[n][i_][0]: return
		clock = 0.0
		i_ += 1
		if i_ < q.shots[n].size():
			Sound.play("tick", -4.0)
			say(q.shots[n][i_][1], UI.AMBER)
			return
		i_ -= 1
		kept = up.duplicate()
		var fine: int = up.filter(func(v: float) -> bool: return v >= 0.4).size()
		marks.append(fine / 3.0)
		flash = 1.0
		Sound.play("camera")
		Sound.play("good" if fine == 3 else "bonk", -5.0)
		say(q.good if fine == 3 else q.bad if fine < 2 else "Two out of three. That's a pass, in faces.", UI.GREEN if fine == 3 else UI.TEXT)
		rest = 2.6

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0: return
		if e.is_action_pressed("g_left") or e.is_action_pressed("g_up"): pick = posmod(pick - 1, 3)
		elif e.is_action_pressed("g_right") or e.is_action_pressed("g_down"): pick = posmod(pick + 1, 3)
		elif e is InputEventMouseButton and e.pressed:
			for i in 3: if _row(i).has_point(mouse_at(e)): pick = i
			if used(e): _lift()
			return
		elif used(e): _lift()
		else: return
		get_viewport().set_input_as_handled()

	func _lift() -> void:
		up[pick] = minf(1.0, up[pick] + 0.36)
		Sound.play("squeak", -10.0, 0.7 + up[pick] * 0.7)

	func _row(i: int) -> Rect2: return Rect2(pic().position + Vector2(560, 74 + i * 88), Vector2(260, 70))

	var cloth: Scenery

	func _draw() -> void:
		frame(q.title, "Keep all three past the line. %s picks one. %s props it up." % [Controls.key("move"), Controls.key("use")])
		var r := pic()
		var a := r.position
		var glam: bool = o.get("of", "cheese") == "glamour"
		if cloth == null: # it's a sheet, whatever they say
			cloth = Scenery.new(self, r.size, r.size.y, {"dim": 0.6})
			cloth.wall(Color("6a4488") if glam else Color("a04a44"), 15)
			for i in 9: cloth.m.ball(cloth.wall_at(i * 104.0 + 10, 200, -0.02), Vector3(0.34, 3.6, 0.13), Color("6a4488") if glam else Color("a04a44"), 15)
		cloth.show(self, a)
		if glam: for i in 7: draw_line(a + Vector2(20 + i * 90, 0), a + Vector2(520 - i * 60, 374), Color([Color("ff5ab0"), Color("5ad8ff"), Color("ffe05a")][i % 3], 0.35), 4)
		else: for i in 26: draw_circle(a + Vector2(20 + i * 32, 18 + sin(i * 1.1) * 8), 7, [Color("e84a4a"), Color("4ac86a"), Color("f0c84a")][i % 3].lightened(0.3 if int(t * 3.0 + i) % 3 == 0 else 0.0))
		var v: Array = kept if not kept.is_empty() else up
		if kept.is_empty(): _face(a + Vector2(280, 210), 1.0, v, glam)
		else: # and there it is, forever
			var k := smoothstep(2.6, 2.2, rest)
			draw_set_transform(a + Vector2(280, 194), -0.05 * k, Vector2.ONE * lerpf(1.1, 1.0, k))
			draw_rect(Rect2(-172, -176, 344, 352), Color("f8f6ee"))
			draw_rect(Rect2(-156, -160, 312, 270), Color("8a6ab0") if glam else Color("a8483a"))
			draw_set_transform(Vector2.ZERO)
			_face(a + Vector2(280, 186), 0.72, v, glam)
			middle(a + Vector2(280, 350), "PROOF %d" % (n + 1) if glam else "N. PLUNKETT, AGE 34", 24, Color("3a3a4a"), Kit.hand)
		for i in 3:
			var b := _row(i)
			var ok: bool = v[i] >= 0.4
			draw_rect(b, Color(0.05, 0.05, 0.07, 0.75))
			draw_rect(b, UI.GREEN if i == pick and rest <= 0.0 else UI.LINE, false, 4 if i == pick else 2)
			text(b.position + Vector2(14, 28), q.parts[i], 22, UI.TEXT if ok else Color("ff8a7a"), Kit.bold)
			bar(b.position + Vector2(14, 42), 232, v[i], UI.GREEN if ok else Color("ff6a5a"))
			draw_line(b.position + Vector2(14 + 232 * 0.4, 38), b.position + Vector2(14 + 232 * 0.4, 62), Color.WHITE, 2)
		if flash > 0.0: draw_rect(r, Color(1, 1, 1, flash))
		strip()

	func _face(c: Vector2, k: float, v: Array, glam: bool) -> void:
		var brow: float = v[0]
		var grin: float = v[1] if not glam else 0.55
		var wet: float = 1.0 - v[2] if not glam else 0.0
		var tip: float = (0.75 - v[1]) * 0.55 if glam else 0.0
		draw_set_transform(c, tip, Vector2.ONE * k)
		Dolls.bust(self, "Norb", Vector2(0, -12), 112.0, {"lids": 1.0 - 0.8 * clampf(brow, 0.0, 1.0) if glam else 1.0, "clip": Rect2(-172, -240, 344, 402)})
		for s: float in [-1.0, 1.0]:
			var e := Vector2(s * 42, -12)
			if wet > 0.35:
				Net.Pic._oval(self, e + Vector2(0, 22), Vector2(25, 9) * minf(1.0, wet * 1.2), Color("9ad0f0"))
				if wet > 0.6: Net.Pic._oval(self, e + Vector2(s * 12, 40 + fmod(t * 50.0, 60.0)), Vector2(6, 9), Color("9ad0f0"))
			var y := -58.0 - 24.0 * (brow if not glam else 0.4)
			var worry := (0.6 - (brow if not glam else 0.6)) * 26.0
			draw_line(Vector2(s * 20, y - worry), Vector2(s * 72, y + worry), Color("3e2816"), 12)
		var m := PackedVector2Array()
		var bend := (grin - 0.45) * 62.0
		for i in 17:
			var x := i / 8.0 - 1.0
			m.append(Vector2(x * 52.0, 72.0 - bend * (x * x - 0.4) - 9.0))
		for i in 17:
			var x := 1.0 - i / 8.0
			m.append(Vector2(x * 50.0, 72.0 - bend * (x * x - 0.4) + 3.0 + maxf(0.0, grin) * 16.0 * (1.0 - x * x)))
		draw_colored_polygon(m, Color("5a2020"))
		if grin > 0.4: # the top ones
			for i in 6: draw_rect(Rect2(-33 + i * 11, 72.0 - bend * (pow((-28.0 + i * 11.0) / 52.0, 2.0) - 0.4) - 8, 10, 9), Color("fbf6e6"))
		if glam: # it's got a mind of its own
			var up_ := lerpf(150.0, 40.0, v[2])
			for j in 9:
				var p := Vector2(-150 + j * 37.5, up_ + sin(j * 0.9 + t * (9.0 if windy() else 2.0)) * 15.0 + absf(j - 4.0) * -9.0)
				draw_circle(p, 24, Color("ff7ac0") if j % 2 else Color("ff9ad0"))
		draw_set_transform(Vector2.ZERO)


# ================================================================ the blindfold

class Tasting extends HandsOn.Hands:
	## He can't see it, and neither can anybody else. Words turn up one at a time as he chews, and he can say what it is as soon as he knows.
	## [what it's like, what it is: -1 a tender, 1 a nugget, 0 neither, 2 whatever he says, what he makes of it, what it was]
	const BITES := [[["LONG.", "CRISP.", "A POINTY END."], -1, "TENDER. It's got shoulders.", "tender"], [["CRISP.", "SMALL.", "NO ENDS AT ALL."], 1, "NUGGET. It's a tender with no plans.", "nugget"],
		[["LONG.", "FLAT.", "IT SAYS \"THANK YOU\"."], 0, "That's a napkin. ...It was very well seasoned.", "napkin"], [["ROUND.", "HARD.", "FOUR LITTLE HOLES."], 0, "That's my own button. I've been looking for that since fall.", "button"],
		[["CRISP.", "ROUND.", "THEN IT'S LONG."], -1, "TENDER. It was hiding behind a curve. Nice try.", "tender"], [["PEPPER.", "PAPRIKA.", "A HINT OF LEMON."], 2, "...Hang on. HANG on. Is that the tender, or the nugget?", "both"]]
	var n := 0
	var chew := 0.0
	var right_ := 0
	var went: Array[bool] = [] # which ones he got
	var out := "" # it's been said, and this is what it was

	func matters() -> int: return 2

	func begin() -> void: say("Blindfold's on. Nobody help me.")

	func shown() -> int: return clampi(int(chew / 0.95), 0, 3)

	func step(dt: float) -> void:
		said_t += dt
		if ended: return
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				out = ""
				if n + 1 >= BITES.size(): end(right_ / float(BITES.size()), 0.2)
				else:
					n += 1
					chew = 0.0
					say("Next. Don't tell me.")
			return
		var had := shown()
		chew += dt
		if shown() != had: Sound.play("munch", -5.0, 0.9 + shown() * 0.1)

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0 or shown() == 0: return
		var a := 9
		if e.is_action_pressed("g_left"): a = -1
		elif e.is_action_pressed("g_right"): a = 1
		elif e.is_action_pressed("g_down"): a = 0
		elif e is InputEventMouseButton and e.pressed:
			for i in 3: if _box(i).has_point(mouse_at(e)): a = [-1, 0, 1][i]
		if a == 9: return
		get_viewport().set_input_as_handled()
		var is_: int = BITES[n][1]
		var ok := a == is_ or is_ == 2
		out = BITES[n][3]
		if ok: right_ += 1
		went.append(ok)
		Sound.play("good" if ok else "bonk", -3.0)
		if ok: poof(pic().position + Vector2(420, 130), "", UI.AMBER, 10, "crumb")
		say(BITES[n][2] if ok else ("I've SWALLOWED it. That wasn't food." if is_ == 0 else "...No. My tongue's been lying to me."), UI.GREEN if ok else Color("ff8a7a"))
		rest = 2.3

	func _box(i: int) -> Rect2: return Rect2(pic().position + Vector2(40 + i * 262, 300), Vector2(236, 60))

	var room: Scenery # a curtain. It's a serious tasting

	func _draw() -> void:
		frame("BLIND TASTING", "Say it as soon as you know. Left, right, or down to spit it out.")
		var r := pic()
		var a := r.position
		if room == null:
			room = Scenery.new(self, r.size, r.size.y, {"dim": 0.5})
			room.wall(Color("4a3a5e"))
			for i in 29: room.m.cyl(room.wall_at(i * 30.0, r.size.y + 10, 0.12 + 0.1 * (i % 2)), 0.24, 0.2, 5.8, Color("6a5488").darkened(0.12 if i % 2 else 0.0), 15, 0, 8)
		room.show(self, a)
		var c := a + Vector2(200, 180)
		var jaw := absf(sin(chew * 6.0)) if rest <= 0.0 and not ended else 0.1
		Dolls.bust(self, Dolls.him_without(["glasses"]), c + Vector2(0, 2), 90.0, {"gape": jaw, "nod": jaw * 0.06, "clip": r})
		draw_rect(Rect2(c + Vector2(-94, -30), Vector2(188, 66)), Color("a8382e"))
		for i in 8: draw_circle(c + Vector2(-82 + i * 23.5, 3), 6, Color("f4ecd4"))
		draw_colored_polygon([c + Vector2(90, -8), c + Vector2(148, -32 + sin(t * 3.0) * 4), c + Vector2(142, 18)], Color("a8382e"))
		var w: Array = BITES[n][0]
		if out == "":
			for i in 3:
				if i < shown():
					var fresh_ := clampf(1.0 - (chew - (i + 1) * 0.95) * 4.0, 0.0, 1.0)
					var px := 38
					while px > 20 and Kit.title.get_string_size(w[i], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 420.0: px -= 1
					var big := px + int(fresh_ * 12) # and it's a bit bigger when it's new, if there's room
					while big > px and Kit.title.get_string_size(w[i], HORIZONTAL_ALIGNMENT_LEFT, -1, big).x > 420.0: big -= 1
					text(a + Vector2(400, 96 + i * 64), w[i], big, UI.AMBER, Kit.title)
				else: text(a + Vector2(400, 96 + i * 64), "...", 38, Color(1, 1, 1, 0.25), Kit.title)
		else:
			_what(a + Vector2(560, 140))
			if shown() < 3 and BITES[n][1] != 2 and said_c == UI.GREEN: middle(a + Vector2(560, 276), "KNEW IT IN %s" % ["ONE", "ONE", "TWO"][shown()], 26, UI.AMBER, Kit.title)
		for i in 3:
			var b := _box(i)
			draw_rect(b, [Color("c87a2a"), Color("4a4a56"), Color("a8483a")][i].darkened(0.0 if shown() > 0 and rest <= 0.0 else 0.45))
			draw_rect(b, UI.LINE, false, 2)
			middle(b.get_center() + Vector2(0, 9), ["◀  TENDER", "▼  SPIT IT OUT", "NUGGET  ▶"][i], 25, Color.WHITE, Kit.bold)
		draw_rect(Rect2(a + Vector2(672, 8), Vector2(12 + 24 * BITES.size(), 32)), Color(0.05, 0.05, 0.06, 0.8))
		for i in BITES.size(): draw_circle(a + Vector2(690 + i * 24, 24), 8, Color("6a6078") if i >= went.size() else UI.GREEN if went[i] else Color("ff6a5a"))
		strip()

	func _what(c: Vector2) -> void:
		draw_circle(c, 96, Color("3a3046"))
		match out:
			"tender": HandsOn.tender(self, c, 1.25, -0.3)
			"nugget":
				Net.Pic._oval(self, c, Vector2(48, 40), Color("a8641c"))
				Net.Pic._oval(self, c + Vector2(0, -5), Vector2(43, 33), Color("d8923a"))
			"both":
				HandsOn.tender(self, c + Vector2(-32, 4), 0.85, -0.5)
				Net.Pic._oval(self, c + Vector2(44, 6), Vector2(30, 26), Color("a8641c"))
				Net.Pic._oval(self, c + Vector2(44, 3), Vector2(27, 21), Color("d8923a"))
				middle(c + Vector2(6, -34), "?", 44, UI.AMBER, Kit.title)
			"napkin":
				draw_rect(Rect2(c - Vector2(56, 44), Vector2(112, 88)), Color("f4f0e6"))
				draw_colored_polygon([c + Vector2(20, -45), c + Vector2(57, -45), c + Vector2(57, -8)], Color("3a3046")) # there's a bite out of it
				middle(c + Vector2(-4, 14), "THANK YOU", 18, Color("c8382e"), Kit.bold)
			"button":
				draw_circle(c, 46, Color("3a3a44"))
				draw_circle(c, 46, Color("6a6a78"), false, 7)
				for q: Vector2 in [Vector2(-11, -11), Vector2(11, -11), Vector2(-11, 11), Vector2(11, 11)]: draw_circle(c + q, 6, Color("3a3046"))


# ================================================================ whose knee is that

class Knees extends HandsOn.Hands:
	## Tap it if it's a knee. If it isn't, leave it alone. He's got quite a few, and he's proud of them.
	## [what's on it, is it one, what Plorb says when it's been tapped, what's drawn]
	const ROW := [["KNEE", true, "\"Oh! That one still works.\"", "knee"], ["ALSO A KNEE", true, "\"I am very lucky in knees.\"", "knee"], ["LUNCH", false, "\"That was my lunch. It is flatter now. Thank you.\"", "lunch"], ["KNEE", true, "\"It got the ceiling. That is a record.\"", "knee"],
		["THE DUCK", false, "\"...You hit the duck.\"", "duck"], ["SPARE KNEE", true, "\"I keep that one for Sundays.\"", "knee"], ["RETIRED KNEE", false, "\"He had one week left.\"", "old"], ["KNEE!", true, "\"Ha! Again!\"", "knee"], ["KNEE!", true, "\"HA!\"", "knee"], ["VLEEM", false, "Vleem: \"I only came to get a stapler.\"", "vleem"]]
	const FAR := ["the lamp", "the duck's hat", "the ceiling", "somebody's coffee", "a clipboard", "the lamp AGAIN"]
	var n := 0
	var clock := -0.7
	var hit := 0.0 # since he swung
	var good := 0
	var did := 0 # 1 when he swung at this one
	var kicked := 0

	func matters() -> int: return 2

	func begin() -> void: say("Which ones are knees? I've got a hammer, and no training.")

	func secs() -> float: return Settings.by(2.2, 1.6) * (0.72 if n >= 7 else 1.0)

	func step(dt: float) -> void:
		said_t += dt
		hit += dt
		if ended: return
		clock += dt
		if clock < secs() + (1.3 if did else 0.3): return
		if not did:
			if ROW[n][1]:
				Sound.play("bad", -6.0)
				say("Plorb: \"That was a knee. It is a little hurt that you didn't try.\"", Color("ff8a7a"))
			else:
				good += 1
				Sound.play("good", -6.0)
				say(["Not a knee. That was a test.", "I don't hit ducks. That's the first rule of medicine.", "He's earned it. Let him rest.", "Hello, Vleem. Not a knee."][[2, 4, 6, 9].find(n)], UI.GREEN)
		if n + 1 >= ROW.size():
			clock = -99.0
			end(good / float(ROW.size()), 1.2)
			return
		n += 1
		did = 0
		clock = -0.45

	func _input(e: InputEvent) -> void:
		if ended or did or clock < 0.0 or clock > secs() or not used(e): return
		did = 1
		hit = 0.0
		clock = secs()
		var q: Array = ROW[n]
		if q[1]:
			good += 1
			Sound.play("clunk", -4.0)
			Sound.play("whoosh", -4.0, 1.3)
			poof(pic().position + Vector2(640, 330), "GOT %s" % FAR[kicked % FAR.size()].to_upper(), UI.GREEN, 12, "star")
			kicked += 1
		else: Sound.play("bonk")
		say(q[2] if (q[2] as String).begins_with("Vleem") else "Plorb: " + q[2], Color("c8b0e8"))

	var lab: Scenery

	func _lab() -> void:
		lab = Scenery.new(self, pic().size, 306, {"dim": 0.6})
		lab.wall(Color("5e7c90"), 10, Color("3a4e5e")).ground(Color("6a7e8c"), 11)
		for i in 3: lab.panel(Rect2(60 + i * 150, 44, 110, 74), Color("1c2a36"), 0, 0.08).panel(Rect2(66 + i * 150, 50, 98, 62), Color("3a8a92"), 0, 0.1, 0.15)
		var at_ := lab.over(690, 196, 330)
		lab.m.box(at_, Vector3(4.6, 0.12, 1.3), Color("c8d4dc")).box(at_ + Vector3(0, 0.09, 0), Vector3(4.5, 0.08, 1.2), Color("f0f4f6"), 15)
		for x: float in [-1.9, 1.0]: lab.m.bar(at_ + Vector3(x, 0, 0.4), at_ + Vector3(x, -2.0, 0.4), 0.07, Color("8a98a4"))

	func _draw() -> void:
		frame("EXPERIMENT 10: REFLEXES", "%s if it's a knee. If it isn't, leave it alone." % Controls.key("use"))
		var r := pic()
		var a := r.position
		var skin := Color("a48cc4")
		if lab == null: _lab()
		lab.show(self, a)
		# him, on the edge of the table, very pleased
		var joy: bool = did == 1 and ROW[n][1]
		Dolls.bust(self, "Plorb", a + Vector2(690, 62 - (6.0 if joy else 0.0)), 40.0, {"face": -1.0, "turn": 24.0, "gape": 1.0 if joy else 0.1, "clip": Rect2(a, Vector2(840, 192))})
		var k := smoothstep(-0.45, -0.05, clock) if not ended else 0.0
		if not did and clock > secs(): k = 1.0 - smoothstep(secs(), secs() + 0.3, clock)
		var c := a + Vector2(420, 206)
		if k > 0.02: # it pops up where it is, so none of it's ever outside the picture
			draw_set_transform(c * (1.0 - k), 0.0, Vector2(k, k))
			_it(c, ROW[n][3], skin)
			draw_set_transform(Vector2.ZERO)
		if k > 0.5:
			shout(a + Vector2(420, 84), ROW[n][0], 32, UI.AMBER, Kit.title)
			if not did and clock > 0.0: draw_arc(c, 92, -PI / 2, -PI / 2 + TAU * clampf(1.0 - clock / secs(), 0.0, 1.0), 40, UI.TEXT, 6)
		# the hammer
		var sw := smoothstep(0.0, 0.08, hit) * (1.0 - smoothstep(0.12, 0.45, hit)) if did else 0.0
		draw_set_transform(a + Vector2(196, 330), lerpf(-0.5, 0.72, sw))
		draw_line(Vector2(0, 40), Vector2(20, -10), Color("2b2a30"), 40)
		draw_line(Vector2(20, -10), Vector2(30, -150), Color("c8a070"), 13)
		draw_circle(Vector2(22, -22), 19, Color("ecc4aa"))
		draw_rect(Rect2(-24, -176, 108, 50), Color("d8584a")) # it's rubber
		draw_rect(Rect2(14, -176, 32, 50), Color("3a3a44"))
		draw_set_transform(Vector2.ZERO)
		dots(a + Vector2(30, 24), ROW.size(), func(i: int) -> Color: return Color("4a5a66") if i >= n else UI.GREEN, 22.0, 7.0)
		strip()

	func _it(c: Vector2, what: String, skin: Color) -> void:
		match what:
			"knee", "old":
				var s := skin if what == "knee" else skin.lerp(Color("a8a8a8"), 0.6)
				var up := 0.0 if not did or not ROW[n][1] else smoothstep(0.05, 0.2, hit) * (1.0 - smoothstep(0.6, 1.1, hit))
				draw_line(c + Vector2(150, -20), c, s, 62)
				var foot := c + Vector2(0, 132).rotated(up * 2.1)
				draw_line(c, foot, s.darkened(0.08), 48)
				draw_circle(c, 47, s.lightened(0.08))
				for i in 3: draw_circle(foot + Vector2(-26 + i * 14, 10), 13, s.lightened(0.05))
				for q: float in [-13.0, 13.0]: draw_arc(c + Vector2(q - 6, -4), 7, 0.3, PI - 0.3, 8, s.darkened(0.3), 3)
				if what == "old":
					draw_arc(c + Vector2(-6, 26), 13, PI + 0.3, TAU - 0.3, 8, Color("e8e8e8"), 6) # he's got a mustache
					draw_line(c + Vector2(-60, -52), c + Vector2(20, -52), Color("8a7a5a"), 7)
					draw_rect(Rect2(c + Vector2(-46, -76), Vector2(52, 24)), Color("8a7a5a"))
			"lunch":
				var flat := 0.35 if did else 1.0
				draw_colored_polygon([c + Vector2(-66, 44), c + Vector2(66, 44), c + Vector2(66, 44 - 76 * flat), c + Vector2(-66, 44 - 76 * flat)], Color("c8a070"))
				draw_rect(Rect2(c + Vector2(-66, 44 - 88 * flat), Vector2(132, 14)), Color("a88050"))
				middle(c + Vector2(0, 24), "PLORB", 20, Color("4a3018"), Kit.hand)
			"duck":
				Net.Pic._oval(self, c + Vector2(0, 16), Vector2(62, 40), Color("f0d03a"))
				draw_circle(c + Vector2(-34, -30), 30, Color("f0d03a"))
				draw_colored_polygon([c + Vector2(-60, -36), c + Vector2(-88, -26), c + Vector2(-60, -18)], Color("e8883a"))
				draw_circle(c + Vector2(-42, -36), 5, Color.BLACK)
			"vleem":
				draw_circle(c + Vector2(0, -4), 48, Color("b88ab8"))
				for q: float in [-1.0, 1.0]:
					draw_line(c + Vector2(q * 16, -40), c + Vector2(q * 26, -72), Color("b88ab8"), 9)
					draw_circle(c + Vector2(q * 26, -78), 15, Color("f2efe6"))
					draw_circle(c + Vector2(q * 26 - 4, -76), 6, Color("2a221e"))
				draw_line(c + Vector2(-10, 18), c + Vector2(10, 18), Color("4a2a4a"), 4)
				Net.Pic._oval(self, c + Vector2(0, 80), Vector2(44, 40), Color("5ac0b0"))


# ================================================================ one hat, six tenders

class Swap extends HandsOn.Hands:
	## The hat comes up exactly as fast as the tenders go in. Then he's got to let go of them, and that's the hard part.
	const FINGERS := ["THE THUMB", "THE POINTY ONE", "THE TALL ONE", "THE ONE WITH THE RING OF KETCHUP", "THE LITTLE ONE"]
	const LET := ["They'd want me to.", "It's only chicken. It's only the best thing there is.", "Don't look at them.", "I'll get more. There are ALWAYS more.", "...Goodbye."]
	const WAYS := ["left", "right", "up", "down"]
	var part := 0
	var hat := 0.0
	var food := 0.0
	var tilt := 0.0
	var beeps := 0
	var warn := 0.0
	var off := 0 # how many fingers have come off
	var way := "up"
	var clock := 0.0
	var free := true
	var back_ := 0 # and how many went back on

	func matters() -> int: return 2

	func begin() -> void: say("Same weight in, same weight out. Up and right, together.")

	func step(dt: float) -> void:
		said_t += dt
		if ended: return
		if rest > 0.0:
			rest -= dt
			return
		var s := Controls.stick()
		if part == 0:
			# neither goes quite as smoothly as he'd like
			hat = clampf(hat + maxf(0.0, -s.y) * dt * 0.2 * (1.0 + 0.7 * sin(t * 2.1)), 0.0, 1.0)
			food = clampf(food + maxf(0.0, s.x) * dt * 0.2 * (1.0 + 0.7 * sin(t * 2.9 + 1.0)), 0.0, 1.0)
			tilt = food - hat
			var most := Settings.by(0.24, 0.17)
			if beeps >= 4: # it's not getting any calmer, so his other hand learns
				hat = maxf(hat, food - 0.05)
				food = maxf(food, hat - 0.05)
			if absf(tilt) > most * 0.6 and int(t * 5.0) != int((t - dt) * 5.0): Sound.play("beep", -16.0, 0.8 + absf(tilt) * 2.0)
			warn = warn + dt if absf(tilt) > most else 0.0
			if warn > 0.35:
				warn = 0.0
				beeps += 1
				Sound.play("bonk", -3.0)
				say("It beeped. ...Nobody came. Back a bit." if beeps < 3 else "It's beeping at me personally now.", Color("ff8a7a"))
				if food > hat: food = maxf(0.0, hat)
				else: hat = maxf(0.0, food)
				rest = 0.8
			elif absf(tilt) > most * 0.6: say("Too much HAT!" if tilt < 0.0 else "Too much CHICKEN!", UI.AMBER)
			elif said_t > 1.5: say("Steady. It thinks it's still a hat.")
			if hat >= 1.0 and food >= 1.0:
				part = 1
				clock = 0.0
				Sound.play("good")
				say("It's out! Now let go of the tenders. ...Let go. LET GO.", UI.GREEN)
				rest = 1.8
				free = false
				_next()
			return
		clock += dt
		if s.length() < 0.3: free = true
		if clock > Settings.by(3.2, 2.1) and off > 0: # it creeps back
			off -= 1
			back_ += 1
			Sound.play("squeak", -6.0, 0.7)
			say("That one went back. By itself!", Color("ff8a7a"))
			clock = 0.0
			_next()
		if not free or s.length() < 0.6: return
		free = false
		var to := ("right" if s.x > 0 else "left") if absf(s.x) > absf(s.y) else ("down" if s.y > 0 else "up")
		if to != way:
			Sound.play("thud", -8.0)
			say("Wrong way. It's gripping harder.", Color("ff8a7a"))
			clock += 0.4
			return
		Sound.play("pop", -2.0, 1.0 + off * 0.1)
		say(LET[off], UI.GREEN)
		off += 1
		clock = 0.0
		if off >= 5:
			Sound.play("win")
			end(clampf(1.0 - beeps * 0.12 - back_ * 0.06, 0.4, 1.0), 1.5)
			return
		_next()

	func _next() -> void: way = WAYS.filter(func(w: String) -> bool: return w != way).pick_random()

	var room: Scenery
	var palm: Scenery
	var hat_: Scenery
	var arm_: Scenery
	var fingers: Array[Scenery] = [] # one, one with the ketchup on, and the same two when it's their turn

	func _room() -> void: # after hours
		room = Scenery.new(self, Vector2(840, 420), 330, {"dim": 0.42, "sky": Color("1e2430")})
		room.wall(Color("5a6078"), 9, Color("30303c")).ground(Color("6a5a58"), 5)
		for x: float in [170.0, 690.0]: room.panel(Rect2(x - 64, 60, 128, 92), Color("a88444"), 1, 0.08).panel(Rect2(x - 52, 72, 104, 68), [Color("6a8a9a"), Color("9a6a5a")][int(x > 400.0)], 0, 0.1)
		room.m.ball(room.wall_at(170, 106, 0.12), Vector3(0.24, 0.3, 0.03), Color("d8c8a0")).box(room.wall_at(690, 112, 0.12), Vector3(0.6, 0.3, 0.03), Color("d8c050"))
		var p := room.floor_at(420, 392)
		room.m.box(p + Vector3(0, 0.72, 0), Vector3(2.9, 1.46, 1.0), Color("8a8a96"), 13).box(p + Vector3(0, 1.5, 0), Vector3(3.3, 0.14, 1.2), Color("c0c0cc")).box(p + Vector3(0, 0.06, 0), Vector3(3.3, 0.14, 1.2), Color("70707c"))
		room.m.box(p + Vector3(0, 0.95, 0.52), Vector3(1.3, 0.34, 0.03), Color("d8b050"))
		room.m.light(p + Vector3(0, 3.6, 1.4), Color("fff0c0"), 3.4, 5.0)
		for x: float in [150.0, 690.0]:
			for i in 2: room.m.cyl(room.floor_at(x - 60 + i * 120, 372), 0.13, 0.13, 0.05, Color("c8a040")).bar(room.floor_at(x - 60 + i * 120, 372), room.floor_at(x - 60 + i * 120, 372) + Vector3(0, 0.9, 0), 0.03, Color("c8a040"))
			for k in 6: room.m.bar(room.floor_at(x - 60 + k * 20, 372) + Vector3(0, 0.84 - sin(k / 6.0 * PI) * 0.2, 0), room.floor_at(x - 40 + k * 20, 372) + Vector3(0, 0.84 - sin((k + 1) / 6.0 * PI) * 0.2, 0), 0.035, Color("a83a42"))
		palm = Scenery.new(self, Vector2(840, 420), 0, {"tilt": 80.0, "dim": 0.6})
		palm.ground(Color("5a5a68"), 13, 2.0)
		palm.m.cyl(palm.floor_at(420, 210) + Vector3(0, 0.0, 0), 3.1, 3.1, 0.1, Color("c0c0cc"), 0, 0, 48).cyl(palm.floor_at(420, 210) + Vector3(0, 0.05, 0), 2.9, 2.9, 0.08, Color("8a8a96"), 0, 0, 48)
		var b := Kit.Mesher.new().cyl(Vector3(0, 0.06, 0), 1.06, 1.1, 0.05, Color("7a5c40"), 15, 0, 32).cyl(Vector3(0, 0.1, 0), 0.6, 0.48, 0.72, Color("8a6a4a"), 15, 0, 28).cyl(Vector3(0, 0.1, 0), 0.615, 0.58, 0.2, Color("8a2f36"), 0, 0, 28)
		for x: float in [-0.2, 0.2]: b.ball(Vector3(x, 0.8, 0), Vector3(0.3, 0.12, 0.42), Color("8a6a4a"), 15)
		hat_ = Scenery.alone(self, Kit.show(b.done()), Vector2(190, 110))
		b = Kit.Mesher.new().ball(Vector3(0, 0.95, 0), Vector3(1.72, 0.82, 0.6), Color("ecc4aa"), 0, 0, 14, 28).bar(Vector3(0, 1.2, -0.3), Vector3(0, 3.4, -0.3), 0.95, Color("2b2a30"), 15, 0, 22, 1.1).cyl(Vector3(0, 1.5, -0.3), 1.04, 1.04, 0.2, Color("3a3942"), 15, 0, 24)
		arm_ = Scenery.alone(self, Kit.show(b.done()), Vector2(300, 260), {"tilt": 0.0})
		for lit in 2: for red in 2:
			var skin := Color("ecc4aa") if lit == 0 else Color("fbe0cc")
			b = Kit.Mesher.new().bar(Vector3(0, 0, 0), Vector3(0, 1.0, 0), 0.27, skin, 0, 0, 14, 0.27).bar(Vector3(0, 1.0, 0), Vector3(0, 2.0, 0), 0.265, skin, 0, 0, 14, 0.24).ball(Vector3(0, 2.0, 0), Vector3(0.24, 0.26, 0.24), skin).ball(Vector3(0, 1.0, 0), Vector3(0.29, 0.2, 0.28), skin)
			b.ball(Vector3(0, 2.02, 0.16), Vector3(0.15, 0.17, 0.1), Color("fbe4d8"))
			for y in 3: b.bar(Vector3(-0.15, 0.94 + y * 0.07, 0.25), Vector3(0.15, 0.94 + y * 0.07, 0.25), 0.014, skin.darkened(0.2))
			if red: b.bar(Vector3(0, 0.62, 0), Vector3(0, 0.78, 0), 0.295, Color("c8382e"), 0, 0.05, 14)
			fingers.append(Scenery.alone(self, Kit.show(b.done()), Vector2(130, 190), {"tilt": 0.0}))

	func _draw() -> void:
		frame("THE SWAP", "%s: up lifts the hat, right slides the tenders in. Keep it level." % Controls.key("move") if part == 0 else "%s the way each finger points. Quickly." % Controls.key("move"))
		var r := pic()
		var a := r.position
		if room == null: _room()
		if part == 0: room.show(self, a)
		else: palm.show(self, a)
		var c := a + Vector2(420, 262)
		if part == 0:
			draw_set_transform(c, tilt * 0.7)
			draw_rect(Rect2(-100, -8, 200, 12), Color("e8c84a") if absf(tilt) < Settings.by(0.24, 0.17) * 0.6 else Color("ff7a5a"))
			draw_set_transform(Vector2.ZERO)
			for i in 6: # in a neat little row
				if food * 6.0 + 0.6 > i: HandsOn.tender(self, c + Vector2(lerpf(330, 34 - (i % 3) * 34, clampf(food * 6.0 - i + 0.6, 0.0, 1.0)), -22 - (i / 3) * 20), 0.5)
			var hy := c + Vector2(-20, -74 - hat * 178.0)
			hat_.stand(self, c + Vector2(-20, 4 - food * 32.0 * (1.0 if hat < 0.3 else 0.0) - hat * 178.0))
			HandsOn.fist(self, hy, 1.0, PI / 2.0 + 0.13)
			HandsOn.fist(self, c + Vector2(lerpf(350, 74, food), -24), 1.0, -PI / 2.0 + 0.2)
			var m := a + Vector2(120, 250) # what the pad makes of it
			draw_circle(m, 74, Color("0a0c10"))
			draw_arc(m, 62, -PI + 0.3, -0.3, 30, Color("ff6a5a"), 9)
			draw_arc(m, 62, -PI / 2 - 0.75, -PI / 2 + 0.75, 20, UI.GREEN, 9)
			draw_line(m, m + Vector2.from_angle(-PI / 2 + clampf(tilt * 4.4, -1.25, 1.25)) * 56, UI.AMBER, 5)
			text(m + Vector2(-58, 30), "HAT", 17, UI.DIM)
			text(m + Vector2(14, 30), "FOOD", 17, UI.DIM)
			bar(a + Vector2(610, 40), 200, hat, Color("b8926a"))
			bar(a + Vector2(610, 66), 200, food, Color("d8923a"))
			text(a + Vector2(520, 55), "Hat out", 19, UI.TEXT)
			text(a + Vector2(520, 81), "Food in", 19, UI.TEXT)
		else: # very close up
			for i in 3: HandsOn.tender(self, a + Vector2(420, 268 - i * 58), 2.6)
			arm_.stand(self, a + Vector2(420, 160))
			for i in 5:
				var from := a + Vector2(310 + i * 55, 110)
				var gone := i < off
				var tip: Vector2 = from + (Vector2((i - 2) * 34, -92) if gone else Vector2((2 - i) * 8, 150 - absf(i - 2) * 16 + sin(t * 20.0 + i) * (3.0 if i == off else 0.0)))
				var one_: Scenery = fingers[(2 if i == off else 0) + (1 if i == 3 else 0)]
				draw_set_transform(from, (tip - from).angle() + PI / 2.0, Vector2(1.0, (tip - from).length() / 150.0))
				one_.stand(self, Vector2(0, 12))
				draw_set_transform(Vector2.ZERO)
				if i == off and not ended and rest <= 0.0:
					var v := {"left": Vector2.LEFT, "right": Vector2.RIGHT, "up": Vector2.UP, "down": Vector2.DOWN}[way] as Vector2
					var g := a + Vector2(700, 190) + v * absf(sin(t * 6.0)) * 12.0
					draw_circle(a + Vector2(700, 190), 66, Color(0, 0, 0, 0.6))
					draw_line(g - v * 34, g + v * 10, UI.AMBER, 16)
					draw_colored_polygon([g + v * 42, g + v * 6 + v.orthogonal() * 30, g + v * 6 - v.orthogonal() * 30], UI.AMBER)
			if not ended: shout(a + Vector2(420, 348), FINGERS[mini(off, 4)], 21, UI.TEXT, Kit.bold)
		strip()


# ================================================================ the twelfth ball

class Ball extends HandsOn.Hands:
	## It's downhill all the way. Lean on it, like everybody does, except that out here it works.
	const LONG := 26.0 # seconds from door to pins
	const PARTS := [[0.0, "PAST THE CUSTOMS DESK", "\"Anything to declare?\"  It's a ball, hon."], [7.0, "AROUND JUPITER", "Mind the paint. It's wet."], [14.0, "DOWN THROUGH OHIO", "That's my house! The lights are on!"], [21.5, "AND IN AT THE HEAD PIN", "Lane twelve. Sunday. My ball."]]
	## [when, where across, how wide, what]
	const THINGS := [[1.6, -0.55, 0.42, "desk"], [2.9, 0.55, 0.42, "desk"], [4.2, -0.2, 0.4, "desk"], [5.5, 0.65, 0.4, "case"], [6.3, -0.65, 0.4, "case"], [10.0, 0.1, 0.62, "planet"], [12.6, -0.7, 0.2, "moon"], [13.0, 0.55, 0.2, "moon"],
		[14.9, -0.4, 0.2, "cow"], [15.7, 0.35, 0.2, "cow"], [16.6, -0.05, 0.24, "silo"], [17.6, 0.65, 0.2, "cow"], [18.2, -0.6, 0.2, "cow"], [19.1, 0.2, 0.24, "silo"], [20.0, -0.4, 0.2, "cow"]]
	const OWS := {"desk": "\"Take a number, please.\"", "case": "Somebody's socks. Everywhere.", "planet": "It's got a stripe on it now.", "moon": "Sorry, Moon.", "cow": "\"Moo.\"  Sorry, hon.", "silo": "BONG."}
	var go := 0.0
	var x := 0.0
	var v := 0.0
	var hits := 0
	var bump := 0.0
	var last := -1
	var part := -1
	var pins := -1.0 # since it got there
	var trail: Array = []

	func matters() -> int: return 1

	func begin() -> void: go = o.get("from", 0.0) # it comes back, and only from as far as it got

	## Somewhere between 0 and 1, and always the same place.
	func spread(i: int) -> float: return fposmod(sin(i * 12.99) * 43758.5, 1.0)

	func y_of(at: float) -> float: return 316.0 - (at - go) * 126.0

	func step(dt: float) -> void:
		said_t += dt
		bump = maxf(0.0, bump - dt)
		if pins >= 0.0: pins += dt
		if ended: return
		go += dt * Settings.by(0.85, 1.0) * (0.45 if bump > 0.3 else 1.0)
		var pull := 0.0
		if go > 8.4 and go < 11.2: pull = (0.1 - x) * 1.3 # it's a very big planet
		v = move_toward(v, 0.0, dt * 0.9) + (Controls.stick().x * 4.6 + pull) * dt
		v = clampf(v, -1.7, 1.7)
		x += v * dt
		if absf(x) > 0.92:
			x = signf(x) * 0.92
			v = -v * 0.4
		trail.push_front(x)
		if trail.size() > 26: trail.pop_back()
		for i in PARTS.size():
			if go >= PARTS[i][0] and i > part and (i == PARTS.size() - 1 or go < PARTS[i + 1][0]):
				part = i
				say(PARTS[i][2], Color("a8e0cc"))
				Sound.play("chime", -10.0, 1.0 + i * 0.1)
		for i in THINGS.size():
			var q: Array = THINGS[i]
			if i <= last or absf(q[0] - go) > 0.2: continue
			if absf(q[1] - x) < q[2] * 0.8 + 0.1:
				last = i
				hits += 1
				bump = 0.8
				v = (signf(x - q[1]) if x != q[1] else 1.0) * 1.3
				Sound.play("bonk", -2.0)
				if q[3] == "cow": Sound.play("moo", -4.0)
				say(OWS[q[3]], Color("ff8a7a"))
		if go >= LONG:
			var off := absf(x)
			pins = 0.0
			var ok := off < Settings.by(0.34, 0.24)
			Sound.play("slam")
			Sound.play("cheer" if ok else "bonk", -4.0)
			say("..." if ok else "It's clipped the end one. It's coming back.", UI.GREEN if ok else Color("ff8a7a"))
			poof(pic().position + Vector2(420 + x * 250, 150), "ALL TEN" if ok else "", UI.AMBER, 34, "star")
			end(clampf(1.0 - hits * 0.06, 0.6, 1.0) if ok else 0.4, 1.8)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and not ended: v = clampf(v + e.relative.x * 0.012, -1.7, 1.7)

	var tiles := {}

	func _draw() -> void:
		frame("THE TWELFTH BALL", "%s leans on it. All the way down." % Controls.key("move"))
		var r := pic()
		var a := r.position
		var grass := smoothstep(13.4, 14.2, go)
		var lane := smoothstep(20.9, 21.7, go)
		if tiles.is_empty(): _tiles()
		draw_rect(r, Color("0c1022"))
		if grass < 1.0:
			for i in 70: draw_circle(a + Vector2(spread(i) * 836.0, fmod(spread(i + 90) * 370.0 + go * (60 + i % 4 * 40), 370.0)), 1.2 + i % 3 * 0.6, Color(1, 1, 1, 0.7 * (1.0 - grass)))
		if go < 7.4: # the floor of a very long corridor
			_under("hall", 1.0 - smoothstep(6.6, 7.4, go))
		if grass > 0.0 and lane < 1.0:
			_under("town", grass)
			var h := a + Vector2(96, y_of(15.2))
			if h.y > a.y - 120 and h.y < a.y + 540: tiles.home.stand(self, h + Vector2(0, 90), r)
		if lane > 0.0:
			_under("lane", lane)
			var py := y_of(LONG) - 40.0
			for row in 4: for i in row + 1:
				var p := a + Vector2(420 + (i - row / 2.0) * 58, py - row * 26 + 40)
				if pins >= 0.0: p += Vector2((i - row / 2.0) * 160 + sin(i * 7.0 + row) * 60, -170 - row * 30) * pins
				if p.y < a.y + 12 or p.y > a.y + 366 or pins > 1.2: continue
				tiles.pin.turned(self, p, (sin(i * 5.0 + row) * 3.0 * pins) if pins >= 0.0 else 0.0, Vector2(0, 22), r)
		for i in range(THINGS.size() - 1, -1, -1):
			var q: Array = THINGS[i]
			var y := y_of(q[0])
			var big := q[2] * 250.0 as float
			if y < -big or y > 374 + big: continue
			_thing(a + Vector2(420 + float(q[1]) * 300.0, y), q[3], big, i)
		for i in range(trail.size() - 1, 0, -1): draw_circle(a + Vector2(420 + float(trail[i]) * 300.0, 316 + i * 3.4), 24 - i * 0.8, Color(0.6, 0.85, 1.0, 0.10))
		if pins < 0.0:
			var c := a + Vector2(420 + x * 300.0, 316)
			draw_circle(c + Vector2(4, 5), 28, Color(0, 0, 0, 0.35))
			tiles.ball.stand(self, c + Vector2(0, 30))
			for i in 3:
				var h := Vector2(sin(go * 7.0 + i * 0.5), cos(go * 7.0 + i * 0.5)) * 13.0
				if cos(go * 7.0) > -0.3: draw_circle(c + h, 4, Color("1a1430"))
		if part >= 0: shout(a + Vector2(420, 34), PARTS[part][1], 25, UI.AMBER, Kit.title)
		bar(a + Vector2(640, 14), 186, go / LONG, UI.GREEN)
		strip()

	## The ground, going by.
	func _under(what: String, how: float) -> void:
		for i in 2: (tiles[what] as Scenery).stand(self, pic().position + Vector2(420, fmod(go * 126.0, 420.0) + (i - 1) * 420.0 + 410.0), Rect2(pic().position, Vector2(840, 374)), Color(1, 1, 1, clampf(how, 0.0, 0.999)))

	func _thing(c: Vector2, what: String, big: float, i: int) -> void:
		var k := {"planet": big / 155.0, "desk": big / 105.0, "case": big / 100.0}.get(what, 1.0) as float
		var foot := Vector2(0, {"planet": 165, "moon": 45, "cow": 40, "silo": 62, "case": 38, "desk": 44}[what])
		if what == "cow": return (tiles[what] as Scenery).turned(self, c, sin(t * 3.0 + i) * 0.08, foot, pic())
		draw_set_transform(c, 0.0, Vector2.ONE * k)
		(tiles[what] as Scenery).stand(self, foot, Rect2((pic().position - c) / k, pic().size / k)) # never past the picture's edge
		draw_set_transform(Vector2.ZERO)

	func _tiles() -> void:
		var h := Scenery.new(self, Vector2(840, 420), 0, {"tilt": 90.0, "dim": 0.75})
		h.ground(Color("4a5068"), 10, 2.0)
		h.m.box(h.floor_at(420, 210) + Vector3(0, 0.03, 0), Vector3(580 / 75.0, 0.06, 6.0), Color("8088a0"), 11)
		for x: float in [124.0, 716.0]:
			h.m.box(h.floor_at(x, 210) + Vector3(0, 0.2, 0), Vector3(0.2, 0.5, 6.0), Color("a8b0c4"))
			for i in 4: h.m.box(h.floor_at(x, 52 + i * 105) + Vector3(0, 0.47, 0), Vector3(0.1, 0.04, 0.5), Color("a8e8ff"), 0, 1.0)
		tiles.hall = h
		var g_ := Scenery.new(self, Vector2(840, 420), 0, {"tilt": 90.0})
		g_.ground(Looker.ground(Color("5a8a44")), 6, 2.0)
		g_.m.box(g_.floor_at(420, 210) + Vector3(0, 0.02, 0), Vector3(1.0, 0.04, 6.0), Color("5a5a62"), 7) # Maple Street
		for i in 5: g_.m.box(g_.floor_at(420, 42 + i * 84) + Vector3(0, 0.05, 0), Vector3(0.07, 0.02, 0.5), Color("d8c060"))
		for i in 9:
			var x := 40.0 + fmod(i * 233.0, 300.0) + (460.0 if i % 2 else 0.0)
			g_.m.ball(g_.floor_at(x, 40 + (i * 157) % 350) + Vector3(0, 0.3, 0), Vector3(0.42, 0.4, 0.4) * (1.0 + (i % 3) * 0.16), Looker.ground(Color("3f7038"), 0.7), 20, 0, 7, 10)
		tiles.town = g_
		var l := Scenery.new(self, Vector2(840, 420), 0, {"tilt": 90.0, "dim": 0.95})
		l.ground(Color("4a3450"), 4, 2.0)
		l.m.box(l.floor_at(420, 210) + Vector3(0, 0.04, 0), Vector3(540 / 75.0, 0.08, 6.0), Color("d8a868"), 0)
		for i in 8: l.m.box(l.floor_at(150 + i * 77, 210) + Vector3(0, 0.085, 0), Vector3(0.03, 0.01, 6.0), Color("b88848"))
		for x: float in [132.0, 708.0]: l.m.box(l.floor_at(x, 210) + Vector3(0, 0.02, 0), Vector3(0.42, 0.03, 6.0), Color("2a2430"))
		tiles.lane = l
		var home := Kit.Mesher.new().box(Vector3(0, 0.6, 0), Vector3(1.7, 1.2, 1.1), Color("c8a890"), 9).gable(Vector3(0, 1.2, 0), Vector3(1.9, 0.6, 1.4), Looker.ground(Color("a06a58"), 0.9), 0 if Looker.white() else 3, Color("c8a890")).box(Vector3(0.5, 1.7, -0.1), Vector3(0.24, 0.6, 0.24), Color("6a4438"), 2)
		for x: float in [-0.55, 0.0, 0.55]: home.box(Vector3(x, 0.6, 0.56), Vector3(0.28, 0.4, 0.03), Color("ffe08a"), 0, 0.7)
		tiles.home = Scenery.alone(self, Kit.show(home.done()), Vector2(200, 200), {"tilt": 55.0})
		tiles.pin = Scenery.alone(self, Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 0.09, 0.15, 0.2, Color.WHITE, 0, 0.1, 14).cyl(Vector3(0, 0.2, 0), 0.15, 0.06, 0.18, Color.WHITE, 0, 0.1, 14).cyl(Vector3(0, 0.34, 0), 0.075, 0.066, 0.05, Color("d8322a"), 0, 0.1, 14).ball(Vector3(0, 0.47, 0), Vector3(0.09, 0.1, 0.09), Color.WHITE, 0, 0.1).done()), Vector2(130, 70), {"tilt": 30.0})
		tiles.ball = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.4, 0), Vector3.ONE * 0.374, Color("5a4ac8"), 12, 0.05, 14, 24).ball(Vector3(-0.12, 0.55, 0.28), Vector3(0.09, 0.07, 0.05), Color("b8b0f0"), 0, 0.4).done()), Vector2(130, 80), {"tilt": 0.0})
		var p := Kit.Mesher.new()
		for i in 13: # stripes
			var u := -1.0 + i * 2.0 / 13.0
			var v := -1.0 + (i + 1) * 2.0 / 13.0
			p.cyl(Vector3(0, 2.0667 + u * 2.0667, 0), 2.0667 * sqrt(maxf(0.0, 1.0 - u * u)), 2.0667 * sqrt(maxf(0.0, 1.0 - v * v)), 2.0667 * 2.0 / 13.0, [Color("d8a878"), Color("f0d0a0"), Color("b87848"), Color("e0b888")][i % 4], 0, 0.05, 40)
		p.ball(Vector3(0.7, 1.5, 1.7), Vector3(0.5, 0.26, 0.2), Color("c8583a"), 0, 0.05)
		var world := Node3D.new()
		world.add_child(Kit.show(p.done()))
		world.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 2.05, 2.2)), "WET PAINT", 0.42, Color("7a3a1a")))
		tiles.planet = Scenery.alone(self, world, Vector2(330, 330), {"tilt": 0.0})
		var mo := Kit.Mesher.new().ball(Vector3(0, 0.4667, 0), Vector3.ONE * 0.4533, Color("c8c8d0"), 13, 0.05, 12, 18)
		for j in 5: mo.ball(Vector3(cos(j * 1.7) * 0.24, 0.4667 + sin(j * 1.7) * 0.24, 0.36), Vector3(0.09, 0.09, 0.03), Color("a0a0ac"))
		tiles.moon = Scenery.alone(self, Kit.show(mo.done()), Vector2(130, 90), {"tilt": 0.0})
		var held := Node3D.new()
		var c := Scenery.cow(Color("f4f0e8"), Color("2a2628"))
		c.rotation_degrees.y = 70
		c.scale = Vector3.ONE * 0.72
		held.add_child(c)
		tiles.cow = Scenery.alone(self, held, Vector2(150, 110), {"tilt": 48.0})
		var s := Kit.Mesher.new().cyl(Vector3.ZERO, 0.58, 0.58, 0.9, Color("a8483a"), 9, 0, 26).cyl(Vector3(0, 0.9, 0), 0.62, 0.08, 0.36, Color("c8c8d0"), 0, 0, 12).ball(Vector3(0, 1.26, 0), Vector3.ONE * 0.09, Color("d8d8e0"))
		tiles.silo = Scenery.alone(self, Kit.show(s.done()), Vector2(140, 130), {"tilt": 52.0})
		var suit := Node3D.new()
		suit.add_child(Kit.show(Kit.Mesher.new().soft(Vector3(0, 0.34, 0), Vector3(2.0, 0.66, 0.4), 0.06, Color("a86a3a")).bar(Vector3(-0.2, 0.66, 0), Vector3(-0.2, 0.84, 0), 0.04, Color("5a3a20")).bar(Vector3(0.2, 0.66, 0), Vector3(0.2, 0.84, 0), 0.04, Color("5a3a20")).bar(Vector3(-0.2, 0.84, 0), Vector3(0.2, 0.84, 0), 0.05, Color("5a3a20")).box(Vector3(0, 0.34, 0.2), Vector3(1.7, 0.26, 0.03), Color("5a3a20")).done()))
		suit.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.34, 0.24)), "PLEASE LOOK INSIDE", 0.17, Color("f4ecd4")))
		tiles.case = Scenery.alone(self, suit, Vector2(180, 90), {"tilt": 20.0})
		var d := Kit.Mesher.new().soft(Vector3(0, 0.24, 0.1), Vector3(2.8, 0.48, 0.5), 0.05, Color("6a5a8a")).box(Vector3(0, 0.5, 0.1), Vector3(2.9, 0.06, 0.62), Color("a8a0c4")).ball(Vector3(0, 0.94, -0.2), Vector3(0.32, 0.36, 0.28), Color("a48cc4")).soft(Vector3(0, 0.55, -0.24), Vector3(0.7, 0.4, 0.3), 0.1, Color("3a4a78"))
		for x: float in [-0.15, 0.15]: d.bar(Vector3(x, 1.2, -0.2), Vector3(x * 1.3, 1.36, -0.16), 0.04, Color("a48cc4")).ball(Vector3(x * 1.3, 1.42, -0.14), Vector3.ONE * 0.13, Color.WHITE, 0, 0.3).ball(Vector3(x * 1.3, 1.42, -0.01), Vector3.ONE * 0.05, Color.BLACK)
		var booth := Node3D.new()
		booth.add_child(Kit.show(d.done()))
		booth.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.24, 0.38)), "CUSTOMS", 0.26, UI.AMBER))
		tiles.desk = Scenery.alone(self, booth, Vector2(240, 140), {"tilt": 20.0})


# ================================================================ eleven feet of foam

class Rock extends HandsOn.Hands:
	## He's stuck, so rock him, like a car in the snow. A push the way he's already going gets him further. The other way stops him.
	const SAYS := ["\"On three. Is it ON three, or AFTER three?\"", "\"Breathe in, Trent!\"  \"I'm made of foam!\"", "\"That was my ear.\"  \"You've got another one.\"", "\"Everybody think THIN!\"", "\"I can feel a breeze! I can feel OUTSIDE!\""]
	var x := 0.05
	var v := 0.0
	var best := 0.0
	var line := 0
	var worst := 0.0
	var foam: Array = []

	func matters() -> int: return 1

	func begin() -> void: say(SAYS[0])

	func step(dt: float) -> void:
		said_t += dt
		for f: Array in foam:
			f[0] += f[1] * dt
			f[1].y += 500.0 * dt
		if ended: return
		var s := Controls.stick().x
		var had := v
		var push := Settings.by(1.35, 1.12) * (1.0 + maxf(0.0, t - 7.0) * 0.05)
		v += (-x * 8.0 + s * push + (signf(v) * 0.9 if t > 40.0 else 0.0) - v * 0.4) * dt # in the end, the Kyles work it out
		x += v * dt
		if s != 0.0 and signf(s) == signf(v) and absf(v) > 0.2: worst = 0.0
		if signf(had) != signf(v) and absf(x) > 0.12: # all the way over
			Sound.play("creak", -10.0 + minf(8.0, absf(x) * 9.0), 0.8 + absf(x) * 0.4)
			for i in int(absf(x) * 7.0): if foam.size() < 60: foam.append([Vector2(420 + signf(x) * 150 + randf_range(-20, 20), randf_range(90, 300)), Vector2(randf_range(-120, 120), randf_range(-240, -40)), randi() % 3])
			if absf(x) > best:
				best = absf(x)
				if int(best * 5.0) > line and line + 1 < SAYS.size():
					line += 1
					say(SAYS[line])
		if absf(x) >= 1.0:
			Sound.play("pop")
			say("HE MOVED!", UI.GREEN)
			poof(pic().position + Vector2(420, 200), "", Color("ff9ac0"), 40, "dot")
			end(clampf(1.0 - (t - 20.0) * 0.012, 0.7, 1.0), 1.3)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and not ended: v += clampf(e.relative.x * 0.004, -0.12, 0.12)

	var hall: Scenery
	var big: Node3D
	var looks: Array[Node3D] = []
	var mouth: Node3D
	var glow: Node3D

	func _hall() -> void:
		hall = Scenery.new(self, Vector2(840, 374), 300, {"dim": 0.9})
		hall.wall(Color("7a7494"), 8, Color("4a4460")).ground(Color("a08468"), 1)
		hall.panel(Rect2(250, 30, 340, 272), Color("a8d0e0"), 0, 0.04, 0.3).panel(Rect2(250, 236, 340, 66), Color("7aa860"), 0, 0.05) # what's outside
		for q: float in [-1.0, 1.0]: hall.m.box(hall.wall_at(420 + q * 185, 160, 0.16), Vector3(0.72, 4.2, 0.32), Color("a87c50")) # it isn't going anywhere
		hall.m.box(hall.wall_at(420, 14, 0.18), Vector3(5.7, 0.5, 0.36), Color("a87c50"))
		var pink := Color("8674c8")
		var b := Kit.Mesher.new().ball(Vector3(0, 1.78, 0), Vector3(1.96, 1.52, 0.95), pink, 15, 0, 14, 28).ball(Vector3(0, 3.24, 0.1), Vector3(0.88, 0.62, 0.66), pink.lightened(0.1), 15, 0, 12, 22)
		for q: float in [-1.0, 1.0]:
			b.bar(Vector3(q * 0.68, 0.6, 0), Vector3(q * 0.76, 0.12, 0.1), 0.36, pink.darkened(0.2), 15, 0, 12).ball(Vector3(q * 0.78, 0.12, 0.2), Vector3(0.42, 0.16, 0.5), pink.darkened(0.25), 15)
			b.bar(Vector3(q * 1.5, 2.3, 0.2), Vector3(q * 2.3, 1.55, 0.35), 0.34, pink.darkened(0.1), 15, 0, 12, 0.28).ball(Vector3(q * 2.34, 1.5, 0.36), Vector3.ONE * 0.31, pink.darkened(0.1), 15)
			b.ball(Vector3(q * 0.32, 3.3, 0.66), Vector3(0.22, 0.24, 0.12), Color.WHITE)
		b.ball(Vector3(0, 2.1, 0.86), Vector3(0.46, 0.46, 0.16), Color("d8b860"))
		big = hall.put(Kit.show(b.done()), Vector3.ZERO)
		for q in 2:
			looks.append(Kit.show(Kit.Mesher.new().ball(Vector3(0, 3.3, 0.78), Vector3(0.085, 0.095, 0.05), Color.BLACK).done()))
			big.add_child(looks[-1])
		mouth = Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.11, 0.11, 0.05), Color("3a2a5a")).done())
		mouth.position = Vector3(0, 2.98, 0.76)
		big.add_child(mouth)
		glow = Kit.show(Kit.Mesher.new().ball(Vector3(0, 2.1, 0.9), Vector3(0.43, 0.43, 0.15), Color("ffe8a0"), 0, 1.0).done())
		big.add_child(glow)
		var h := Kit.prop("fedora", {"c": "4a4a54"})
		h.position = Vector3(0, 3.76, 0.1)
		h.scale = Vector3.ONE * 1.7
		big.add_child(h)

	func _draw() -> void:
		frame("PULL", "%s: rock him. Push the way he's already going." % Controls.key("move"))
		var r := pic()
		var a := r.position
		if hall == null: _hall()
		big.position = hall.over(420 + x * 78.0, 326 + (12 if ended else 0), 330) + Vector3(0, Scenery.HIGH, 0)
		big.rotation.z = -x * 0.2
		big.scale = Vector3(1.0 - absf(x) * 0.08, 1.0 + absf(x) * 0.05, 1.0)
		for q in 2: looks[q].position.x = -0.32 + q * 0.64 + clampf(v * 0.07, -0.09, 0.09)
		mouth.scale = Vector3.ONE * (1.0 + absf(x) * 0.7)
		glow.visible = sin(t * 5.0) > -0.3 # it lights up
		hall.again()
		hall.show(self, a)
		FirstGames.norb(self, a + Vector2(130 + x * 16, 356), x * 0.35, false, 0.9, 1.0)
		for i in 3: # Kyle, Kyle, and Kyle
			var k := a + Vector2(690 + i * 52 + x * 16, 356)
			Dolls.draw(self, Cast.look("Kyle").merged({"top": ["4a8a6a", "a86a4a", "4a6a9a"][i]}, true), k, 0.86, {"tip": x * 0.3, "face": -0.8, "slot": i, "walk": 0.0, "left": k + Vector2(-46 + x * 26, -62)})
		for f: Array in foam:
			if r.grow(-8).has_point(a + f[0]): draw_rect(Rect2(a + f[0], Vector2(9, 7)), [Color("9a8ad8"), Color("7a6ab8"), Color("c8b8f0")][f[2]])
		if not ended: # which way he's going
			var w := signf(v) if absf(v) > 0.12 else 0.0
			if w != 0.0:
				var g := a + Vector2(420 + w * 160, 62)
				draw_colored_polygon([g + Vector2(w * 34, 0), g + Vector2(-w * 8, -22), g + Vector2(-w * 8, 22)], Color(UI.AMBER, clampf(absf(v) * 0.7, 0.25, 0.95)))
		bar(a + Vector2(320, 12), 200, maxf(absf(x), best * 0.96), UI.GREEN)
		strip()


# ================================================================ the cable drawer

class Cables extends HandsOn.Hands:
	## One plug's buzzing. Follow it down through everything else with your eyes, and pull the other end.
	## What was on the end of it: [what it's called, what he makes of it]
	const ENDS := [["A TOASTER", "It's still warm. It's got toast in it."], ["A LAMP SHAPED LIKE A LAMP", "It lights up. It's more or less the only thing in here that does."], ["ANOTHER DRAWER", "It's got cables in it. ...Shut it. Shut it now."]]
	const NOT := ["That's the aquarium. Put it back.", "The whole street's gone dark. ...It's back.", "That's Kiran's lunch. It's been charging.", "That's a shoelace."]
	const COLS := [Color("4a5a6a"), Color("6a5a7a"), Color("5a6a4a"), Color("7a6248"), Color("6a4a52"), Color("4a6a6a")]
	var n := 0
	var many := 4
	var lines: Array = [] # each is where it is across, at every step down
	var lit := 0
	var pick := 0
	var tries := 0
	var pulled := -1
	var by: Looker = null
	const DEEP := 8

	func matters() -> int: return 1

	func begin() -> void:
		by = Looker.new("cables")
		_tangle()

	func rolls() -> Array: return ["left", "right"]

	func _tangle() -> void:
		many = 4 + n
		var seat := range(many)
		lines = []
		for i in many: lines.append([float(i)])
		for d in DEEP:
			if d < DEEP - 1:
				var i := d % 2
				if d % 2 == 0 and d > 0 and many == 4: i = 2 * (randi() % 2)
				for j in range(i, many - 1, 2): # two next to each other change over, or most of them do
					if randf() < 0.22: continue
					var x: int = seat[j]
					seat[j] = seat[j + 1]
					seat[j + 1] = x
			for i in many: lines[seat[i]].append(float(i))
		lit = randi() % many
		pick = many / 2
		pulled = -1
		say(["One of them's buzzing. Where does it come out?", "Follow it down. Don't blink. It knows when you blink.", "Six of them. They've been breeding."][n])

	func step(dt: float) -> void:
		said_t += dt
		by.step(dt)
		if ended or rest <= 0.0: return
		rest -= dt
		if rest > 0.0: return
		if int(lines[lit][-1]) != pulled:
			pulled = -1
			return
		if n + 1 >= ENDS.size():
			by.say("done")
			Sound.play("win")
			say("It's a drawer again.", UI.GREEN)
			end(maxf(0.66, 1.0 - tries * 0.12), 1.0)
		else:
			n += 1
			_tangle()

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0: return
		if e.is_action_pressed("g_left"): pick = posmod(pick - 1, many)
		elif e.is_action_pressed("g_right"): pick = posmod(pick + 1, many)
		elif e is InputEventMouseMotion:
			pick = clampi(roundi((mouse_at(e).x - _at(0, DEEP).x) / _gap()), 0, many - 1)
			return
		elif used(e): _pull()
		else: return
		get_viewport().set_input_as_handled()

	func _pull() -> void:
		pulled = pick
		if int(lines[lit][-1]) == pick:
			Sound.play("clunk")
			Sound.play("good", -4.0)
			by.say("good")
			poof(_at(pick, DEEP), ENDS[n][0], UI.AMBER, 14, "star")
			say(ENDS[n][1], UI.GREEN)
			rest = 2.4
		else:
			tries += 1
			Sound.play("bonk")
			by.say("ok")
			say(NOT[(tries - 1) % NOT.size()], Color("ff8a7a"))
			rest = 1.5

	func _gap() -> float: return 540.0 / (many - 1)

	func _at(i: float, d: float) -> Vector2: return pic().position + Vector2(236 + i * _gap(), 44 + d * 33.0)

	func _run(i: int) -> PackedVector2Array:
		var pts := PackedVector2Array()
		var down := 26.0 if pulled >= 0 and int(lines[i][-1]) == pulled else 0.0
		for d in DEEP:
			for k in 8:
				var q := k / 8.0
				pts.append(_at(lerpf(lines[i][d], lines[i][d + 1], smoothstep(0.0, 1.0, q)), d + q) + Vector2(sin((d + q) * 1.9 + i * 2.3) * 9.0, 0))
		pts.append(_at(lines[i][DEEP], DEEP) + Vector2(0, down))
		return pts

	func _draw() -> void:
		frame("THE CABLE DRAWER", "Follow the one that's buzzing.   %s Pick an end   %s Pull it" % [Controls.key("move"), Controls.key("use")])
		var r := pic()
		var a := r.position
		Looker.room(self, r, "shop")
		draw_rect(Rect2(a + Vector2(196, 8), Vector2(630, 360)), Color("1c1612"))
		draw_rect(Rect2(a + Vector2(196, 8), Vector2(630, 360)), Color("7a5a3a"), false, 8)
		var found := pulled >= 0 and int(lines[lit][-1]) == pulled
		for i in many:
			var c: Color = COLS[i]
			var pts := _run(i)
			draw_polyline(pts, Color("0c0a08"), 17) # so that it's plain which goes over which
			draw_polyline(pts, UI.AMBER if found and i == lit else c, 11)
			draw_polyline(pts, (UI.AMBER if found and i == lit else c).lightened(0.25), 3)
		for i in many:
			var top := _at(i, 0) + Vector2(0, -8)
			var on := i == lit
			var j := Vector2(sin(t * 50.0) * 1.8, 0) if on else Vector2.ZERO
			draw_rect(Rect2(top + j - Vector2(17, 16), Vector2(34, 26)), UI.AMBER if on else Color("3a3a40"))
			if on: for k in 3: draw_line(top + Vector2.from_angle(t * 5.0 + k * 2.1) * 24, top + Vector2.from_angle(t * 5.0 + k * 2.1 + 0.3) * 34, Color("fff0a0"), 3)
			var end_ := _at(i, DEEP) + Vector2(0, 26.0 if pulled == i else 0.0)
			draw_rect(Rect2(end_ - Vector2(15, 4), Vector2(30, 24)), Color("d8d8e0") if i == pick else Color("8a8a94"))
			for q: float in [-6.0, 6.0]: draw_line(end_ + Vector2(q, 20), end_ + Vector2(q, 30), Color("c8a84a"), 4)
			if i == pick and rest <= 0.0 and not ended: draw_rect(Rect2(end_ - Vector2(23, 12), Vector2(46, 50)), UI.GREEN, false, 4)
		by.face(self, Rect2(a + Vector2(22, 24), Vector2(150, 150)))
		by.words(self, a + Vector2(16, 192), 168, 120)
		for i in ENDS.size(): draw_circle(a + Vector2(68 + i * 28, 346), 9, UI.GREEN if i < n or ended or i == n and found else Color("2a1e14"))
		strip()

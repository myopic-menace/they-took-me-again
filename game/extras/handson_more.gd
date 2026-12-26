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

	func _draw() -> void:
		frame("FORTY PIES", "Which number was he on?   %s Pick   %s That one" % [Controls.key("move"), Controls.key("use")] if asked else "Remember where he's got to. She isn't going to stop.")
		var r := pic()
		var a := r.position
		draw_rect(r, Color("c8d4dc"))
		draw_rect(Rect2(a + Vector2(20, 0), Vector2(800, 374)), Color("e6eef2"))
		for i in 40:
			var q := a + Vector2(74 + (i % 10) * 77, 74 + (i / 10) * 62)
			if i % 10 == 0: draw_rect(Rect2(a + Vector2(24, q.y - a.y + 10), Vector2(792, 6)), Color("9aa8b4"))
			var now_ := i == int(n) - 1 and not ended
			if now_: draw_circle(q + Vector2(0, -8), 33, Color(1.0, 0.8, 0.3, 0.55))
			Net.Pic.hat(self, q + Vector2(0, 5), 0.55, "pie", Color.WHITE)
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
			middle(b.get_center() + Vector2(0, 11), CUTS[cut][1], 31, Color("a83028"), Kit.bold)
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

	func _draw() -> void:
		frame("THE BRIM SCALE", "%s slides the hat stand. Nobody sees the hair." % Controls.key("move"))
		var r := pic()
		var a := r.position
		draw_rect(r, Color("4a3a34"))
		for i in 7:
			draw_rect(Rect2(a + Vector2(250, 26 + i * 200), Vector2(590, 8)).intersection(r), Color("6a5444"))
			Net.Pic.hat(self, a + Vector2(290 + i * 84, 26), 0.42, ["bowler", "fedora", "bowler", "trilby", "fedora", "bowler", "fedora"][i], [Color("5a6a5a"), Color("7a5a4a"), Color("3a3a4a")][i % 3])
		draw_rect(Rect2(a + Vector2(0, 300), Vector2(840, 120)), Color("6a4c38"))
		var mid := a + Vector2(540, 0)
		# whoever's going by, on the far side
		if go > 0.0 and not ended:
			var c := Color(BY[n][3])
			for k in (2 if n == 3 else 1):
				var tall := 0.72 if n == 2 else 1.0
				var q := mid + Vector2(where() * 268.0 + k * 40, 292 - absf(sin(go * 9.0)) * 5.0)
				if q.x < a.x + 246 or q.x > a.x + 816: continue
				draw_line(q + Vector2(-8, 0), q + Vector2(-8, 26), c.darkened(0.45), 9)
				draw_line(q + Vector2(8, 0), q + Vector2(8, 26), c.darkened(0.45), 9)
				Net.Pic._oval(self, q + Vector2(0, -38 * tall), Vector2(26, 46 * tall), c)
				var h := q + Vector2(0, -104 * tall)
				draw_circle(h, 21, Color("e0b090"))
				Net.Pic._oval(self, h + Vector2(0, -14), Vector2(23, 13), c.darkened(0.3))
				var to := signf(mid.x - h.x) if absf(mid.x - h.x) > 20 else 0.0
				for e: float in [-7.0, 7.0]:
					draw_circle(h + Vector2(e + to * 4, 1), 6 if seen else 4.6, Color.WHITE)
					draw_circle(h + Vector2(e + to * 7, 2), 2.4, Color.BLACK)
				if seen: draw_circle(h + Vector2(to * 4, 13), 5, Color("4a1a1a"))
				elif absf(where()) < 0.98: draw_line(h + Vector2(to * 20, 0), mid + Vector2(0, 178), Color(UI.GREEN if hidden() else Color("ff6a5a"), 0.28), 5)
		_him(mid + Vector2(0, 372))
		_stand(mid + Vector2(s * 104.0, 372))
		_scale(a)
		strip()

	func _him(foot: Vector2) -> void:
		var red := clampf(shame, 0.0, 1.0)
		Net.Pic._oval(self, foot + Vector2(0, -74), Vector2(62, 72), Color("2b2a30"))
		Net.Pic._oval(self, foot + Vector2(0, -66), Vector2(38, 58), Color("46505c"))
		var h := foot + Vector2(0, -172)
		for i in 13: # nobody's seen it since Tuesday
			var an := -PI + 0.12 + i * (PI - 0.24) / 12.0
			var out_ := 50.0 + (i * 7 % 4) * 9.0 + sin(t * 3.0 + i) * 2.5
			draw_colored_polygon([h + Vector2.from_angle(an - 0.17) * 26, h + Vector2.from_angle(an + sin(i * 2.0) * 0.2) * out_, h + Vector2.from_angle(an + 0.17) * 26], Color("6a4a2c"))
		draw_circle(h, 34, Color("ecc4aa").lerp(Color("e86a5a"), red * 0.7))
		Net.Pic._oval(self, h + Vector2(0, 24), Vector2(27, 15), Color("6a4a2c"))
		draw_circle(h + Vector2(5, 20), 4, Color("7a3a3a"))
		for q: float in [-1.0, 1.0]:
			draw_circle(h + Vector2(q * 14, -4), 11, Color.WHITE)
			draw_circle(h + Vector2(q * 14, -4) + Vector2(clampf(where(), -1, 1) * 5 if go > 0.0 and not ended else sin(t * 5.0) * 5, 0), 4.5, Color.BLACK)
			draw_circle(h + Vector2(q * 14, -4), 12, Color("20202a"), false, 3)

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

	func _draw() -> void:
		frame(q.title, "%s picks a part. %s props it up, again and again." % [Controls.key("move"), Controls.key("use")])
		var r := pic()
		var a := r.position
		var glam: bool = o.get("of", "cheese") == "glamour"
		draw_rect(r, Color("3a2448") if glam else Color("5a2a2a"))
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
		Net.Pic._oval(self, Vector2(0, 150 if k == 1.0 else 130), Vector2(146, 60 if k == 1.0 else 22), Color("2b2a30"))
		Net.Pic._oval(self, Vector2.ZERO, Vector2(112, 124), Color("ecc4aa"))
		Net.Pic._oval(self, Vector2(0, 88), Vector2(94, 58), Color("6a4a2c"))
		for s: float in [-1.0, 1.0]:
			var e := Vector2(s * 44, -18)
			draw_circle(e, 31, Color.WHITE)
			draw_circle(e + Vector2(0, 4), 12, Color("3a5a7a"))
			draw_circle(e + Vector2(0, 4), 6, Color.BLACK)
			if glam: # the smoulder's in the eyelids
				var lid := 34.0 * clampf(brow, 0.0, 1.0)
				draw_colored_polygon([e + Vector2(-32, -32), e + Vector2(32, -32), e + Vector2(32, -30 + lid), e + Vector2(-32, -30 + lid)], Color("dcae94"))
			elif wet > 0.35:
				Net.Pic._oval(self, e + Vector2(0, 22), Vector2(25, 9) * minf(1.0, wet * 1.2), Color("9ad0f0"))
				if wet > 0.6: Net.Pic._oval(self, e + Vector2(s * 12, 40 + fmod(t * 50.0, 60.0)), Vector2(6, 9), Color("9ad0f0"))
			draw_circle(e, 32, Color("20202a"), false, 6)
			var y := -58.0 - 24.0 * (brow if not glam else 0.4)
			var worry := (0.6 - (brow if not glam else 0.6)) * 26.0
			draw_line(Vector2(s * 20, y - worry), Vector2(s * 72, y + worry), Color("5a3c22"), 12)
		draw_line(Vector2(-12, -18), Vector2(12, -18), Color("20202a"), 6)
		Net.Pic._oval(self, Vector2(0, 20), Vector2(15, 20), Color("e0b096"))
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
		Net.Pic._oval(self, Vector2(0, -96), Vector2(136, 21), Color("26242a"))
		draw_colored_polygon([Vector2(-78, -98), Vector2(-68, -164), Vector2(68, -164), Vector2(78, -98)], Color("2e2c34"))
		draw_colored_polygon([Vector2(-78, -98), Vector2(-75, -118), Vector2(75, -118), Vector2(78, -98)], Color("6a3a3a"))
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
		Sound.play("good" if ok else "bonk", -3.0)
		if ok: poof(pic().position + Vector2(420, 130), "", UI.AMBER, 10, "crumb")
		say(BITES[n][2] if ok else ("I've SWALLOWED it. That wasn't food." if is_ == 0 else "...No. My tongue's been lying to me."), UI.GREEN if ok else Color("ff8a7a"))
		rest = 2.3

	func _box(i: int) -> Rect2: return Rect2(pic().position + Vector2(40 + i * 262, 300), Vector2(236, 60))

	func _draw() -> void:
		frame("BLIND TASTING", "Say it as soon as you know. Left, right, or down to spit it out.")
		var r := pic()
		var a := r.position
		draw_rect(r, Color("2a2030"))
		for i in 14: draw_rect(Rect2(a + Vector2(i * 60, 0), Vector2(30, 374)), Color("30263a"))
		var c := a + Vector2(200, 180)
		Net.Pic._oval(self, c + Vector2(0, 158), Vector2(130, 60), Color("2b2a30"))
		Net.Pic._oval(self, c, Vector2(96, 108), Color("ecc4aa"))
		var jaw := absf(sin(chew * 6.0)) * 16.0 if rest <= 0.0 and not ended else 4.0
		Net.Pic._oval(self, c + Vector2(0, 70 + jaw * 0.6), Vector2(80, 48), Color("6a4a2c"))
		Net.Pic._oval(self, c + Vector2(0, 58 + jaw * 0.4), Vector2(26, 5 + jaw * 0.6), Color("4a1a1a"))
		draw_rect(Rect2(c + Vector2(-98, -34), Vector2(196, 40)), Color("a8382e"))
		for i in 8: draw_circle(c + Vector2(-84 + i * 24, -14), 5, Color("f4ecd4"))
		draw_colored_polygon([c + Vector2(92, -20), c + Vector2(150, -44 + sin(t * 3.0) * 4), c + Vector2(144, 0)], Color("a8382e"))
		Net.Pic.hat(self, c + Vector2(0, -78), 1.7, "trilby", Color("34323a"))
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
		for i in BITES.size(): draw_circle(a + Vector2(690 + i * 24, 24), 8, UI.GREEN if i < n or ended else Color("4a4056"))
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

	func _draw() -> void:
		frame("EXPERIMENT 10: REFLEXES", "%s if it's a knee. If it isn't, leave it alone." % Controls.key("use"))
		var r := pic()
		var a := r.position
		var skin := Color("a48cc4")
		draw_rect(r, Color("22303a"))
		for i in 6: draw_rect(Rect2(a + Vector2(20 + i * 138, 16), Vector2(126, 250)), Color("2a3a46"))
		# him, on the edge of the table, very pleased
		draw_rect(Rect2(a + Vector2(500, 190), Vector2(340, 18)), Color("c8d4dc"))
		draw_rect(Rect2(a + Vector2(740, 208), Vector2(18, 170)), Color("8a98a4"))
		Net.Pic._oval(self, a + Vector2(690, 130), Vector2(56, 74), skin.darkened(0.12))
		draw_colored_polygon([a + Vector2(682, 82), a + Vector2(698, 82), a + Vector2(702, 140), a + Vector2(690, 154), a + Vector2(678, 140)], Color("c84a42"))
		var h := a + Vector2(690, 46)
		draw_circle(h, 38, skin)
		var joy: bool = did == 1 and ROW[n][1]
		for q: float in [-1.0, 1.0]:
			var e := h + Vector2(q * 25, -26 - (6.0 if joy else 0.0))
			draw_circle(e, 18, Color("f2efe6"))
			draw_circle(e + Vector2(-6, 6), 7, Color("2a221e"))
		if joy: Net.Pic._oval(self, h + Vector2(-6, 14), Vector2(15, 10), Color("4a2a4a"))
		else: draw_arc(h + Vector2(-6, 6), 14, 0.4, PI - 0.4, 12, Color("4a2a4a"), 5)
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
		for i in ROW.size(): draw_circle(a + Vector2(30 + i * 22, 24), 7, Color("4a5a66") if i >= n else UI.GREEN)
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

	func _draw() -> void:
		frame("THE SWAP", "%s: up lifts the hat, right slides the tenders in. Keep it level." % Controls.key("move") if part == 0 else "%s the way each finger points. Quickly." % Controls.key("move"))
		var r := pic()
		var a := r.position
		draw_rect(r, Color("1e2430"))
		draw_colored_polygon([a + Vector2(330, 0), a + Vector2(510, 0), a + Vector2(640, 374), a + Vector2(200, 374)], Color(1.0, 0.95, 0.7, 0.08))
		var c := a + Vector2(420, 262)
		if part == 0:
			draw_rect(Rect2(c + Vector2(-110, 14), Vector2(220, 110)), Color("8a8a96"))
			draw_rect(Rect2(c + Vector2(-124, 4), Vector2(248, 14)), Color("b8b8c4"))
			draw_set_transform(c, tilt * 0.7)
			draw_rect(Rect2(-100, -8, 200, 12), Color("e8c84a") if absf(tilt) < Settings.by(0.24, 0.17) * 0.6 else Color("ff7a5a"))
			draw_set_transform(Vector2.ZERO)
			for i in 6: # in a neat little row
				if food * 6.0 + 0.6 > i: HandsOn.tender(self, c + Vector2(lerpf(330, 34 - (i % 3) * 34, clampf(food * 6.0 - i + 0.6, 0.0, 1.0)), -22 - (i / 3) * 20), 0.5)
			Net.Pic.hat(self, c + Vector2(-20, -10 - food * 32.0 * (1.0 if hat < 0.3 else 0.0) - hat * 178.0), 1.25, "fedora", Color("8a6a4a"))
			var hy := c + Vector2(-20, -74 - hat * 178.0)
			arm(hy, hy + Vector2(-230, -30), Color("2b2a30"), 32)
			draw_circle(hy, 20, Color("ecc4aa"))
			arm(c + Vector2(lerpf(350, 74, food), -24), c + Vector2(420, 40), Color("2b2a30"), 32)
			draw_circle(c + Vector2(lerpf(350, 74, food), -24), 20, Color("ecc4aa"))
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
			arm(a + Vector2(420, 60), a + Vector2(420, -60), Color("2b2a30"), 130)
			Net.Pic._oval(self, a + Vector2(420, 96), Vector2(132, 62), Color("ecc4aa"))
			for i in 5:
				var from := a + Vector2(310 + i * 55, 110)
				var gone := i < off
				var tip: Vector2 = from + (Vector2((i - 2) * 34, -92) if gone else Vector2((2 - i) * 8, 150 - absf(i - 2) * 16 + sin(t * 20.0 + i) * (3.0 if i == off else 0.0)))
				draw_line(from, tip, Color("ecc4aa") if i != off else Color("f8d8c0"), 38)
				draw_circle(tip, 19, Color("ecc4aa") if i != off else Color("f8d8c0"))
				Net.Pic._oval(self, tip + Vector2(0, 4 if not gone else -4), Vector2(10, 9), Color("fbe4d8"))
				if i == 3: draw_line(from.lerp(tip, 0.5) + Vector2(-19, 0), from.lerp(tip, 0.5) + Vector2(19, 0), Color("c8382e"), 8)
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

	func _draw() -> void:
		frame("THE TWELFTH BALL", "%s leans on it. All the way down." % Controls.key("move"))
		var r := pic()
		var a := r.position
		var grass := smoothstep(13.4, 14.2, go)
		var lane := smoothstep(20.9, 21.7, go)
		draw_rect(r, Color("0c1022").lerp(Color("d2dce8") if Looker.white() else Color("3e6a34"), grass).lerp(Color("2a1e2e"), lane))
		if grass < 1.0:
			for i in 70: draw_circle(a + Vector2(spread(i) * 836.0, fmod(spread(i + 90) * 370.0 + go * (60 + i % 4 * 40), 370.0)), 1.2 + i % 3 * 0.6, Color(1, 1, 1, 0.7 * (1.0 - grass)))
		if go < 7.4: # the floor of a very long corridor
			for i in 8:
				var y := fmod(i * 52.0 + go * 126.0, 416.0) - 42.0
				draw_rect(Rect2(a + Vector2(130, y), Vector2(580, 26)).intersection(r), Color(0.5, 0.6, 0.8, 0.13))
		if grass > 0.5 and lane < 1.0:
			for i in 40: draw_line(a + Vector2(spread(i) * 830.0, fmod(spread(i + 90) * 360.0 + go * 126.0, 360.0)), a + Vector2(spread(i) * 830.0 + 3, fmod(spread(i + 90) * 360.0 + go * 126.0, 360.0) + 10), Color("b0bccc") if Looker.white() else Color("5a8a44"), 3)
			draw_rect(Rect2(a + Vector2(388, 0), Vector2(64, 374)), Color(0.35, 0.35, 0.38, 0.6 * (1.0 - lane))) # Maple Street
			var h := a + Vector2(96, y_of(15.2))
			if h.y > a.y + 70 and h.y < a.y + 340: # from right above
				draw_rect(Rect2(h - Vector2(62, 34), Vector2(124, 68)), Color("8a5a4a"))
				draw_rect(Rect2(h - Vector2(62, 34), Vector2(124, 34)), Color("a06a58"))
				draw_rect(Rect2(h + Vector2(26, -44), Vector2(16, 22)), Color("6a4438"))
				for q: float in [-40.0, 0.0, 40.0]: draw_rect(Rect2(h + Vector2(q - 9, 34), Vector2(18, 14)), Color("ffe08a"))
		if lane > 0.0:
			draw_rect(Rect2(a + Vector2(150, 0), Vector2(540, 374)), Color(Color("d8a868"), lane))
			for i in 8: draw_line(a + Vector2(150 + i * 77, 0), a + Vector2(150 + i * 77, 374), Color(Color("b88848"), lane), 2)
			var py := y_of(LONG) - 40.0
			for row in 4: for i in row + 1:
				var p := a + Vector2(420 + (i - row / 2.0) * 58, py - row * 26 + 40)
				if pins >= 0.0: p += Vector2((i - row / 2.0) * 160 + sin(i * 7.0 + row) * 60, -170 - row * 30) * pins
				if p.y < a.y + 12 or p.y > a.y + 366 or pins > 1.2: continue
				Net.Pic._oval(self, p, Vector2(11, 19), Color.WHITE)
				draw_line(p + Vector2(-8, -6), p + Vector2(8, -6), Color("d8322a"), 4)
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
			draw_circle(c, 28, Color("5a4ac8"))
			draw_circle(c + Vector2(-9, -11), 8, Color(1, 1, 1, 0.4))
			for i in 3:
				var h := Vector2(sin(go * 7.0 + i * 0.5), cos(go * 7.0 + i * 0.5)) * 13.0
				if cos(go * 7.0) > -0.3: draw_circle(c + h, 4, Color("1a1430"))
		if part >= 0: shout(a + Vector2(420, 34), PARTS[part][1], 25, UI.AMBER, Kit.title)
		bar(a + Vector2(640, 14), 186, go / LONG, UI.GREEN)
		strip()

	func _thing(c: Vector2, what: String, big: float, i: int) -> void:
		var r := pic()
		match what:
			"desk":
				draw_rect(Rect2(c - Vector2(big, 16), Vector2(big * 2, 34)).intersection(r), Color("6a5a8a"))
				if r.grow(-30).has_point(c + Vector2(0, -30)):
					draw_circle(c + Vector2(0, -26), 20, Color("a48cc4"))
					for q: float in [-9.0, 9.0]:
						draw_circle(c + Vector2(q, -40), 8, Color.WHITE)
						draw_circle(c + Vector2(q, -38), 3.4, Color.BLACK)
					middle(c + Vector2(0, 9), "CUSTOMS", 19, UI.AMBER, Kit.bold)
			"case":
				if r.grow(-40).has_point(c):
					draw_rect(Rect2(c - Vector2(big * 0.8, 24), Vector2(big * 1.6, 50)), Color("a86a3a"))
					draw_rect(Rect2(c + Vector2(-16, -34), Vector2(32, 12)), Color("5a3a20"), false, 5)
					middle(c + Vector2(0, 8), "PLEASE LOOK INSIDE", 14, Color("f4ecd4"), Kit.bold)
			"planet":
				var pts := PackedVector2Array()
				for j in 40:
					var p := c + Vector2.from_angle(j * TAU / 40.0) * big
					pts.append(Vector2(p.x, clampf(p.y, r.position.y, r.position.y + 374)))
				if Geometry2D.triangulate_polygon(pts).is_empty(): return
				draw_colored_polygon(pts, Color("d8a878"))
				for j in 5:
					var y := (j - 2) * big * 0.34
					var w := sqrt(maxf(0.0, big * big - y * y)) - 4
					if c.y + y > r.position.y + 10 and c.y + y < r.position.y + 364: draw_line(c + Vector2(-w, y), c + Vector2(w, y), Color("b87848") if j % 2 else Color("f0d0a0"), 15)
				if r.grow(-20).has_point(c): middle(c + Vector2(0, 8), "WET PAINT", 24, Color("7a3a1a"), Kit.bold)
			"moon":
				if r.grow(-30).has_point(c):
					draw_circle(c, 34, Color("c8c8d0"))
					for j in 4: draw_circle(c + Vector2.from_angle(j * 1.7) * 18, 6, Color("a0a0ac"))
			"cow":
				if r.grow(-36).has_point(c): Net.Pic._cow(self, c, 0.62, sin(t * 3.0 + i) * 0.08)
			"silo":
				if r.grow(-44).has_point(c):
					draw_circle(c, 44, Color("a8483a"))
					for j in 6: draw_line(c, c + Vector2.from_angle(j * TAU / 6.0) * 44, Color("7a2a20"), 4)
					draw_circle(c, 9, Color("d8d8e0"))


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

	func _draw() -> void:
		frame("PULL", "%s: rock him. Push the way he's already going." % Controls.key("move"))
		var r := pic()
		var a := r.position
		draw_rect(r, Color("5a5470"))
		draw_rect(Rect2(a + Vector2(0, 320), Vector2(840, 54)), Color("7a6a5a"))
		draw_rect(Rect2(a + Vector2(250, 30), Vector2(340, 300)), Color("c8b8e0")) # what's outside
		for q: float in [-1.0, 1.0]: # the door frame. It isn't going anywhere
			draw_rect(Rect2(a + Vector2(420 + q * 185 - 28, 20), Vector2(56, 306)), Color("8a6a4a"))
			draw_rect(Rect2(a + Vector2(420 + q * 185 - 28, 20), Vector2(8, 306)), Color("a88460"))
		draw_rect(Rect2(a + Vector2(207, 0), Vector2(426, 34)), Color("8a6a4a"))
		var c := a + Vector2(420 + x * 78.0, 330)
		if ended: c += Vector2(0, 24)
		draw_set_transform(c, x * 0.2, Vector2(1.0 - absf(x) * 0.08, 1.0 + absf(x) * 0.05))
		var pink := Color("7a6ab8")
		for q: float in [-1.0, 1.0]:
			draw_line(Vector2(q * 50, -30), Vector2(q * 56, 0), pink.darkened(0.2), 44)
			draw_line(Vector2(q * 120, -170), Vector2(q * 176, -112), pink.darkened(0.1), 46)
		Net.Pic._oval(self, Vector2(0, -128), Vector2(150, 112), pink)
		draw_circle(Vector2(0, -156), 32, Color("ffe08a").lightened(0.3 * absf(sin(t * 5.0)))) # it lights up
		Net.Pic._oval(self, Vector2(0, -238), Vector2(64, 40), pink.lightened(0.1))
		for q: float in [-24.0, 24.0]:
			draw_circle(Vector2(q, -240), 15, Color.WHITE)
			draw_circle(Vector2(q + clampf(v * 5.0, -7, 7), -238), 6, Color.BLACK)
		draw_circle(Vector2(0, -216), 7 + absf(x) * 5, Color("3a2a5a"))
		Net.Pic.hat(self, Vector2(0, -264), 1.0, "trilby", Color("34323a"))
		draw_set_transform(Vector2.ZERO)
		FirstGames.norb(self, a + Vector2(130 + x * 16, 356), x * 0.35, false, 0.9, 1.0)
		for i in 3: # Kyle, Kyle, and Kyle
			var k := a + Vector2(690 + i * 52 + x * 16, 356)
			draw_line(k, k + Vector2(x * 18, -58), [Color("4a8a6a"), Color("a86a4a"), Color("4a6a9a")][i], 36)
			draw_circle(k + Vector2(x * 26, -84), 18, Color("e0b090"))
			for e: float in [-6.0, 6.0]: draw_circle(k + Vector2(x * 26 + e, -86), 2.6, Color.BLACK)
			draw_rect(Rect2(k + Vector2(x * 26 - 18, -106), Vector2(36, 9)), Color("26242a"))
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

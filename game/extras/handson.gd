class_name HandsOn
extends RefCounted
## SPOILERS. Small games where he does the thing itself, with his hands: being the antenna, scrubbing a dish, feeling about in a
## bag. They're here instead of a needle that's got to stop in the green. None of them can be lost, only done better or worse.
## "mini": "handson:dishes", or HandsOn.play("rig", {...}) from the story.


static func play(which: String, with := {}) -> Mini:
	match which:
		"rig": return Rig.new(with)
		"dishes": return Dishes.new(with)
		"bag": return Bag.new(with)
		"cat": return Brush.new(with)
		"pies": return HandsOnMore.Pies.new(with)
		"brim": return HandsOnMore.Bare.new(with)
		"cheese": return HandsOnMore.Smile.new(with.merged({"of": "cheese"}))
		"glamour": return HandsOnMore.Smile.new(with.merged({"of": "glamour"}))
		"tasting": return HandsOnMore.Tasting.new(with)
		"knees": return HandsOnMore.Knees.new(with)
		"swap": return HandsOnMore.Swap.new(with)
		"ball": return HandsOnMore.Ball.new(with)
		"rock": return HandsOnMore.Rock.new(with)
		"cables": return HandsOnMore.Cables.new(with)
	return Mini.new()


## What they all have in common: a picture, and what somebody says about it on a strip along the bottom of that.
## A proper one: long, crisp, and with a pointy end.
static func tender(on: CanvasItem, at: Vector2, k: float, turn := 0.0) -> void:
	if not on.has_meta("tender"):
		var b := Kit.Mesher.new()
		var line := [[-0.62, 0.2], [-0.5, 0.36], [-0.25, 0.43], [0.02, 0.42], [0.3, 0.33], [0.6, 0.22], [0.84, 0.1]]
		for i in line.size() - 1: b.bar(Vector3(line[i][0] * 1.33, 1.0 + sin(i * 1.7) * 0.04, 0), Vector3(line[i + 1][0] * 1.33, 1.0 + sin(i * 1.7 + 1.7) * 0.04, 0), float(line[i][1]) * 1.06, Color("d8923a"), 12, 0, 12, float(line[i + 1][1]) * 1.06)
		b.ball(Vector3(-0.8, 1.0, 0), Vector3(0.24, 0.3, 0.24), Color("d8923a"), 12).ball(Vector3(1.1, 1.0, 0), Vector3(0.13, 0.12, 0.12), Color("c07f2c"))
		for i in 46: # crumbs
			var x := -0.88 + i * 0.043
			var fat := 0.46 * sqrt(maxf(0.06, 1.0 - pow((x + 0.22) / 1.42, 2.0)))
			var a := sin(i * 5.3) * 1.25
			b.ball(Vector3(x, 1.0 + sin(a) * fat * 0.92, cos(a) * fat * 0.92), Vector3(0.075, 0.055, 0.05), [Color("e8ac58"), Color("bc7628"), Color("f0c070")][i % 3], 0, 0, 4, 6)
		on.set_meta("tender", Scenery.alone(on, Kit.show(b.done()), Vector2(200, 160), {"tilt": 0.0}))
	on.draw_set_transform(at, turn, Vector2.ONE * k * 0.75)
	(on.get_meta("tender") as Scenery).stand(on, Vector2(0, 75))
	on.draw_set_transform(Vector2.ZERO)


## His hand, coming out of his sleeve from below. `at` is his knuckles, and `turn` is which way his arm's going from there: nothing is straight down.
static func fist(on: CanvasItem, at: Vector2, k := 1.0, turn := 0.0, skin := "ecc4aa", sleeve := "2b2a30") -> void:
	var key := "fist" + skin + sleeve
	if not on.has_meta(key):
		var b := Kit.Mesher.new().ball(Vector3(0, 2.4, 0), Vector3(0.27, 0.24, 0.18), Color(skin)).bar(Vector3(0, 2.2, -0.05), Vector3(0, 0.1, -0.1), 0.2, Color(sleeve), 15, 0, 12, 0.26)
		for i in 4: b.ball(Vector3(-0.19 + i * 0.125, 2.5 - absf(i - 1.5) * 0.03, 0.12), Vector3(0.075, 0.12, 0.09), Color(skin).lightened(0.12))
		b.bar(Vector3(0.24, 2.34, 0.08), Vector3(0.05, 2.34, 0.2), 0.07, Color(skin).lightened(0.08), 0, 0, 8)
		on.set_meta(key, Scenery.alone(on, Kit.show(b.done()), Vector2(130, 220), {"tilt": 0.0}))
	if on is Hands: return (on.get_meta(key) as Scenery).turned(on, at, turn, Vector2(0, 182), (on as Hands).pic(), k) # the sleeve stops at the picture's edge
	on.draw_set_transform(at, turn, Vector2.ONE * k)
	(on.get_meta(key) as Scenery).stand(on, Vector2(0, 182))
	on.draw_set_transform(Vector2.ZERO)


class Hands extends Mini:
	var said := ""
	var said_c := UI.TEXT
	var said_t := 0.0 # how long it's been up
	var rest := 0.0 # nothing counts while this runs

	func say(words: String, c := UI.TEXT) -> void:
		if words == said: return
		said = words
		said_c = c
		said_t = 0.0

	var top_ := ["", ""]

	func frame(title: String, hint: String) -> void:
		top_ = [title, hint]
		super(title, hint)

	func pic() -> Rect2: return Rect2(area.position + Vector2(20, 60), Vector2(840, 420))

	## The strip and the edge of the picture, last. Whatever stuck out of the picture goes back under the page.
	func strip() -> void:
		var r := pic()
		var a := area.grow(-2)
		for q: Rect2 in [Rect2(a.position, Vector2(a.size.x, r.position.y - a.position.y)), Rect2(a.position.x, r.end.y, a.size.x, a.end.y - r.end.y), Rect2(a.position.x, r.position.y, r.position.x - a.position.x, r.size.y), Rect2(r.end.x, r.position.y, a.end.x - r.end.x, r.size.y)]: draw_rect(q, Color("121416"))
		var s := Mini.way_out(top_[1].replace("[", "").replace("]", "") if Controls.pad else top_[1])
		text(area.position + Vector2(24, 40), top_[0], 30, UI.GREEN, Kit.bold)
		if s[1] != "": out_at(s[1])
		middle(Vector2(area.get_center().x, area.end.y - 18), s[0], 21, UI.TEXT.lerp(UI.DIM, clampf(t - 5.0, 0.0, 1.0) * 0.6))
		draw_rect(Rect2(r.position + Vector2(0, 374), Vector2(840, 46)), Color(0.05, 0.05, 0.06, 0.86))
		middle(r.position + Vector2(420, 405), said, 23, said_c)
		draw_rect(r, UI.LINE, false, 2)

	## An arm that comes in from outside the picture stops at the edge of it.
	func arm(from: Vector2, to: Vector2, c: Color, wide: float) -> void:
		var r := pic().grow(-wide / 2)
		for i in 24:
			if r.has_point(to): break
			to = to.lerp(from, 0.08)
		draw_line(from, to, c, wide)

	func used(e: InputEvent) -> bool:
		if not Mini.pressed(e): return false
		get_viewport().set_input_as_handled()
		return true


# ================================================================ the radio, and him holding it up

class Rig extends Hands:
	## Find the voice on the dial. Then the hanger's the antenna, and he's what's holding it: every word has its own place in the room.
	## "at": where on the dial. "words": what comes through, one at a time. "who": Zib does this too, years later and further down.
	const NEAR := [[8.0, "WPUD: \"...and that was forty minutes of accordion. Coming up: more.\""], [19.0, "A trucker: \"Breaker, breaker. I've eaten a second, larger breakfast.\""], [30.0, "A preacher: \"And LO, the casserole was WITHOUT PEAS.\""],
		[41.0, "A lady: \"Seven. Nine. Four. Eggs. Milk. Four.\""], [52.0, "Two teenagers. \"You hang up.\" \"No, YOU.\""], [76.0, "The Sheriff: \"Dispatch, there's gas out here. Swamp type.\""], [87.0, "A man, crying, and a goal in Spanish."], [96.0, "Polka. It's only ever polka up here."]]
	const SPOTS := [Vector2(-0.55, 0.72), Vector2(0.86, 0.2), Vector2(0.42, 0.93)] # across, and up
	const COLD := ["Nothing. That's just the fridge.", "That's polka. Back. Go back.", "Worse. How is that worse?", "That's my own stomach."]
	const WARM := ["Something! Do that again.", "There's somebody IN there.", "Warmer. My arm's getting warmer."]
	const HOT := ["THERE. Don't move. Don't even blink.", "Hold it. HOLD it.", "That's it. My leg's gone. Leave it."]
	const GOT := ["That's a word. That's a whole WORD!", "Mom, upstairs: \"NORBERT! Are you on the FURNITURE?\"", ""]
	const JUNK := "#%&*~/=+"
	var words: Array = []
	var part := 0 # the dial, then the hanger
	var dial := 20.0
	var vel := 0.0
	var at := 64.0
	var hold := 0.0
	var n := 0
	var h := Vector2(0.0, 0.45)
	var spots: Array = []
	var mood := -1
	var chair := 0.0

	func begin() -> void:
		words = o.get("words", ["...IS...", "HUMAN...", "REAL..."])
		dial = clampf(o.get("from", 20.0), 2.0, 98.0)
		at = o.get("at", 64.0)
		var side: float = [-1.0, 1.0].pick_random()
		for q: Vector2 in SPOTS: spots.append(Vector2(q.x * side, q.y))
		say("It's in here somewhere. Between the stations.")

	func him() -> bool: return o.get("who", "Norb") == "Norb"

	## How good it is, from 0 to 1.
	func close() -> float:
		if part == 0: return clampf(1.0 - absf(dial - at) / 10.0, 0.0, 1.0)
		return clampf(1.0 - h.distance_to(spot()) / 1.15, 0.0, 1.0)

	func spot() -> Vector2:
		var s: Vector2 = spots[n]
		if n == words.size() - 1: s += Vector2(sin(t * 0.7) * 0.1, 0.0) # the last one won't keep still
		return s

	func near() -> bool:
		return absf(dial - at) < Settings.by(2.8, 1.9) if part == 0 else h.distance_to(spot()) < Settings.by(0.3, 0.21)

	func step(dt: float) -> void:
		said_t += dt
		if ended: return
		Sound.static_noise(1.0 - close() * 0.85)
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0: _on()
			return
		var s := Controls.stick()
		if part == 0:
			vel = move_toward(vel, s.x * 24.0, dt * 70.0)
			var was := dial
			dial = clampf(dial + vel * dt, 0.0, 100.0)
			if int(was / 2.0) != int(dial / 2.0): Sound.play("tick", -16.0, 1.2)
			if near() and absf(s.x) < 0.2:
				dial = move_toward(dial, at, dt * 2.5)
				hold += dt
			else: hold = 0.0
			var on := ""
			for q: Array in NEAR:
				if absf(dial - q[0]) < 2.6: on = q[1]
			if near(): say("That isn't a station. That's next to a station.", UI.AMBER)
			elif on != "": say(on, Color("a8e0cc"))
			elif close() > 0.3: say("...sss... hhh... al... sss...", UI.AMBER)
			elif said_t > 1.2: say("...shhhkkk...", UI.DIM)
			if hold > 0.55:
				Sound.play("lock", -4.0)
				say("Got you. You're faint. It needs the hanger up." if him() else "There! It's faint. The hanger's got to go up.", UI.GREEN)
				rest = 1.6
			return
		h = (h + Vector2(s.x, -s.y) * dt * 1.25).clamp(Vector2(-1.0, 0.0), Vector2(1.0, 1.0))
		chair = move_toward(chair, 1.0 if n >= 2 else 0.0, dt * 3.0)
		if near():
			var had := hold
			hold += dt
			if int(had * 8.0) != int(hold * 8.0): Sound.play("tick", -12.0, 1.0 + hold)
			if hold > 1.0: _got()
		else: hold = maxf(0.0, hold - dt * 1.5)
		var m := 2 if near() else 1 if close() > 0.6 else 0
		if m != mood or said_t > 3.5:
			if m != mood and said_t < 0.7: return
			mood = m
			said_t = 0.0
			say(Fresh.of([COLD, WARM, HOT][m]), [UI.DIM, UI.TEXT, UI.GREEN][m])

	func _got() -> void:
		hold = 0.0
		Sound.play("good", -2.0, 1.0 + n * 0.12)
		poof(_hand(), str(words[n]).to_upper(), UI.GREEN, 16, "star")
		n += 1
		mood = -1
		if n >= words.size():
			n = words.size() - 1
			Sound.play("lock")
			said = ""
			hold = 9.0
			end(1.0, 1.0)
			return
		if him():
			say(GOT[mini(n - 1, 2)], Color("e8a0b8") if n == 2 else UI.GREEN)
			rest = 1.9
		else: rest = 0.8

	func _on() -> void:
		hold = 0.0
		if part == 0:
			part = 1
			t = 1.0
			say("I'M the antenna now." if him() else "I'm the antenna. I've always wanted to be the antenna.")
		elif n == 2 and him(): say("\"NO, Mother!\"  ...I'm on the furniture.")

	func _gui_input(e: InputEvent) -> void:
		if not e is InputEventMouseMotion or rest > 0.0: return
		if part == 0 and e.button_mask & 1: dial = clampf(dial + e.relative.x * 0.06, 0, 100)
		elif part == 1: h = (h + Vector2(e.relative.x, -e.relative.y) * 0.006).clamp(Vector2(-1.0, 0.0), Vector2(1.0, 1.0))

	func _foot() -> Vector2: return pic().position + Vector2(590, 358)

	func _hand() -> Vector2: return pic().position + Vector2(590 + h.x * 196.0, 300 - h.y * 232.0)

	## The word, as much of it as gets through.
	func _through() -> String:
		if ended or hold > 8.0: return words[-1]
		var w: String = words[n]
		var k := close()
		var out_ := ""
		for i in w.length():
			var luck := fposmod(sin(i * 12.9 + n * 7.7) * 43758.5, 1.0)
			out_ += w[i] if near() or w[i] in ". " or luck < k * k * 0.9 else JUNK[(i * 5 + int(t * 11.0) * 3) % JUNK.length()]
		return out_

	var room: Scenery

	func _draw() -> void:
		var move := Controls.key("move")
		frame("RADIO RIG", ("%s turns the dial. Let go where the voice is." if part == 0 else "%s holds the hanger up. Find the spot, and stay there.") % move)
		var r := pic()
		var wall := Color("3a332c") if him() else Color("2c3a3a")
		if room == null:
			room = Scenery.new(self, r.size, 322, {"dim": 0.5})
			room.wall(wall.lightened(0.28), 8, wall.darkened(0.2)).ground(wall.lightened(0.16), 1)
		room.show(self, r.position)
		_radio(r)
		_man()
		strip()

	func _radio(r: Rect2) -> void:
		var b := Rect2(r.position + Vector2(28, 96), Vector2(330, 206))
		draw_rect(Rect2(r.position + Vector2(8, 302), Vector2(370, 14)), Color("6a4e34"))
		for x: float in [24.0, 344.0]: draw_rect(Rect2(r.position + Vector2(x, 316), Vector2(14, 48)), Color("5a4028"))
		var buzz := Vector2(sin(t * 60.0), 0) * close() * 1.2
		b.position += buzz
		draw_rect(b.grow(5), Color("20180f"))
		draw_rect(b, Color("7a5230"))
		var sp := b.position + Vector2(70, 72)
		draw_circle(sp, 54, Color("2a1e14"))
		for i in 5: draw_circle(sp, 50 - i * 10 + sin(t * 24.0 + i) * close() * 2.5, Color("4a3622"), false, 3)
		var d := Rect2(b.position + Vector2(142, 20), Vector2(172, 58))
		draw_rect(d, Color("f0c868").lerp(Color("fff0b0"), close() * 0.6))
		for i in 21: draw_line(d.position + Vector2(6 + i * 8, 0), d.position + Vector2(6 + i * 8, 20 if i % 5 == 0 else 11), Color("4a3014"), 2)
		for i in 6: # it says 128 where the voice is, for anybody who's read about it
			middle(d.position + Vector2(6.5 + (6.0 + i * 20.0) / 1.156 * 1.6, 44), str(60 + i * 20), 15, Color("4a3014"), Kit.bold)
		draw_rect(Rect2(d.position + Vector2(4 + dial * 1.6, -4), Vector2(5, 66)), Color("d8322a"))
		for i in 6: # lamps
			var lit := close() * 6.0 > i + 0.3
			draw_circle(b.position + Vector2(154 + i * 29, 102), 9, (Color("8affb0") if i > 3 else Color("ffc85a")) if lit else Color("3a2818"))
		var knob := b.position + Vector2(228, 154)
		draw_circle(knob, 34, Color("20180f"))
		draw_circle(knob, 30, Color("c8b088"))
		draw_line(knob, knob + Vector2.from_angle(dial * 0.18) * 26, Color("4a3014"), 5)
		draw_line(b.position + Vector2(300, 0), b.position + Vector2(300, -14), Color("a8a8b0"), 4)
		# and what's coming out of it
		if part == 1:
			var w := Rect2(r.position + Vector2(28, 16), Vector2(330, 62))
			draw_rect(w, Color("0a1410"))
			draw_rect(w, UI.GREEN if near() or ended else UI.LINE, false, 2)
			middle(w.get_center() + Vector2(0, 12), _through(), 32, UI.GREEN if near() or ended else UI.AMBER, Kit.pc)
			for i in words.size(): draw_circle(b.position + Vector2(22 + i * 24, 186), 8, UI.GREEN if i < n or ended else Color("3a2818"))

	func _man() -> void:
		var foot := _foot()
		var coat := Color("2b2a30") if him() else Color("7a5a8a")
		var shirt := Color("46505c") if him() else Color("5a4468")
		var skin := Color("ecc4aa") if him() else Color("9ac8a0")
		if n >= 2 and part == 1: # the furniture
			var c := foot + Vector2(0, 0)
			for q: float in [-34.0, 26.0]: draw_rect(Rect2(c + Vector2(q, -44), Vector2(8, 58)), Color("8a6038"))
			draw_rect(Rect2(c + Vector2(-42, -52), Vector2(84, 11)), Color("a8764a"))
			draw_rect(Rect2(c + Vector2(34, -120), Vector2(8, 74)), Color("8a6038"))
			foot.y -= 52.0 * chair
		var to := _hand() if part == 1 else foot + Vector2(58, -92)
		var low := clampf(0.42 - h.y, 0.0, 0.42) * 70.0 if part == 1 else 0.0 # he's down on his knees
		var up := clampf(h.y - 0.75, 0.0, 0.25) * 60.0 if part == 1 else 0.0 # and on his toes
		var lean := h.x * 0.42 if part == 1 else 0.0
		var stick_out := clampf((absf(h.x) - 0.35) * 1.8, 0.0, 1.0) if part == 1 else 0.0
		var way := signf(h.x) if h.x != 0.0 else 1.0
		var shaky := Vector2(sin(t * 34.0), 0) * (1.6 if stick_out > 0.5 else 0.0)
		# one leg to stand on, and one that's gone somewhere by itself
		var o_ := {"tip": lean * 0.5, "crouch": low / 30.0, "knee": stick_out, "face": way * 0.6 if absf(h.x) > 0.15 else 0.0, "walk": 0.0, "gape": 0.5 if part == 1 and (near() or stick_out > 0.6) else 0.0}
		o_["left" if way < 0.0 else "right"] = to
		var arm := foot + Vector2(way * 15.0, -84 + low * 0.7 - up * 0.6) # the hanger's on the end of a broom
		if part == 1 and arm.distance_to(to) > 62.0: draw_line(arm + (to - arm).limit_length(50.0), to, Color("a8824a"), 5)
		Dolls.draw(self, "Norb" if him() else o.who, foot + Vector2(0, -up * 0.6) + shaky, 0.98, o_)
		# the hanger
		var c := Color("d8d8e0")
		draw_polyline([to + Vector2(0, -8), to + Vector2(-36, 12), to + Vector2(36, 12), to + Vector2(0, -8), to + Vector2(0, -18), to + Vector2(9, -25), to + Vector2(3, -32)], c, 4)
		if part == 1:
			var k := close()
			for i in 3:
				if k * 3.4 > i + 0.6: draw_arc(to + Vector2(0, -12), 30 + i * 15 + fmod(t * 22.0, 15.0), -2.3, -0.84, 14, Color(UI.GREEN if near() else UI.AMBER, 0.75 - i * 0.2), 4)
			if hold > 0.0 and hold < 8.0: draw_arc(to, 50, -PI / 2, -PI / 2 + TAU * clampf(hold, 0.0, 1.0), 30, UI.GREEN, 6)


# ================================================================ the dishes

class Dishes extends Hands:
	## Rub till it's clean. He washes and Mom dries. There are five, and none of them is quite like the last.
	const KINDS := ["plain", "note", "noodle", "old", "hovers"]
	const ASK := ["In circles. Like a crop.", "There's writing under this one. It's evidence.", "Macaroni. A lot of it.", "That's from 1994. It's stuck on emotionally.", "This one's from upstairs. The other upstairs."]
	const CLEAN := ["I can see my own hat in it.", "She knew. How did she know?", "It got away three times. I respect it.", "It's out. Twenty four years. It's free now.", "It dried itself. It says thank you, I think."]
	const FACE := [Color("e8e2d2"), Color("8ab4c0"), Color("d8a05a"), Color("c87a6a"), Color("8ad0bc")]
	const SPEED := 520.0
	var n := 0
	var sponge := Vector2(420, 330)
	var bits: Array = [] # [where on the dish, how big, how much is left, how much there was, what color]
	var off := Vector2.ZERO # how far the dish has gone by itself
	var suds: Array = [] # [where, how big, how long it's got]
	var noodle := Vector2.INF
	var nv := Vector2.ZERO
	var held := 0.0 # how long the sponge has been on it
	var shine := 0.0
	var by: Looker = null

	func matters() -> int: return 1

	func begin() -> void:
		by = Looker.new("scrub")
		_dish()

	func kind() -> String: return KINDS[n]

	func _dish() -> void:
		bits = []
		off = Vector2.ZERO
		noodle = Vector2.INF
		held = 0.0
		var hard := Settings.by(0.75, 1.0)
		var c: Color = [Color("8a5a2a"), Color("7a4a2a"), Color("d8a83a"), Color("3a241a"), Color("5a7a4a")][n]
		if kind() == "old": bits.append([Vector2(0, 0), 104.0, 11.0 * hard, 11.0 * hard, c])
		else:
			for i in 17:
				var at := Vector2(-170 + (i % 6) * 68, -52 + (i / 6) * 52) + Vector2(randf_range(-20, 20), randf_range(-12, 12))
				bits.append([at, randf_range(24, 38), 1.15 * hard, 1.15 * hard, c.lightened(randf() * 0.15)])
		if kind() == "note": bits.append([Vector2(262, -6), 24.0, 1.4 * hard, 1.4 * hard, c]) # on the handle, where nobody looks
		say(ASK[n])

	func dish() -> Vector2: return Vector2(420, 224) + off

	func step(dt: float) -> void:
		said_t += dt
		by.step(dt)
		for s: Array in suds:
			s[0].y -= dt * 26.0
			s[2] -= dt
		suds = suds.filter(func(s: Array) -> bool: return s[2] > 0.0)
		if ended: return
		if shine > 0.0:
			shine -= dt
			if kind() == "hovers": off.y -= dt * 190.0
			if shine <= 0.0:
				if n + 1 >= KINDS.size():
					by.say("done")
					Sound.play("win")
					say("Five dishes. I'm sure one of them waved.", UI.GREEN)
					end(clampf(1.0 - (t - 60.0) * 0.006, 0.66, 1.0), 1.2)
				else:
					n += 1
					_dish()
			return
		var was := sponge
		sponge = (sponge + Controls.stick() * SPEED * dt).clamp(Vector2(60, 60), Vector2(780, 350))
		if kind() == "hovers": off = Vector2(sin(t * 1.1) * 118.0, sin(t * 2.3) * 26.0)
		rub(was, sponge, dt)

	## Rubbing's what does it, not leaning on it.
	func rub(was: Vector2, now_: Vector2, dt: float) -> void:
		var d := was.distance_to(now_)
		if d <= 0.01 and noodle == Vector2.INF: return
		var hit := false
		for b: Array in bits:
			if (dish() + b[0]).distance_to(now_) > float(b[1]) + 36.0: continue
			b[2] -= d / 62.0
			hit = true
			if b[2] <= 0.0: poof(area.position + Vector2(20, 60) + now_, "", b[4], 3, "crumb")
		var had := bits.size()
		bits = bits.filter(func(b: Array) -> bool: return b[2] > 0.0)
		if bits.size() < had: Sound.play("pop", -8.0, 0.9 + randf() * 0.4)
		if hit and suds.size() < 40 and randf() < 0.5: suds.append([now_ + Vector2(randf_range(-34, 34), randf_range(-20, 20)), randf_range(4, 13), randf_range(0.5, 1.3)])
		if hit and int(t * 7.0) != int((t - dt) * 7.0): Sound.play("squeak", -20.0, randf_range(0.8, 1.2))
		if kind() == "note" and bits.size() == 1 and bits[0][0].x > 200: say("\"YOU MISSED A BIT.\" ...Where? WHERE?", UI.AMBER)
		if not bits.is_empty(): return
		if kind() == "noodle" and held < 99.0:
			if noodle == Vector2.INF:
				noodle = Vector2(-60, 10)
				Sound.play("squeak", -6.0, 1.5)
				say("One of them's still moving.", UI.AMBER)
			_crawl(now_ - dish(), dt)
			return
		_done()

	## It goes away from the sponge, and along the side when there isn't any further to go.
	func _crawl(from: Vector2, dt: float) -> void:
		var away := noodle - from
		if away.length() < 150.0: nv = nv.lerp(away.normalized().rotated(sin(t * 2.0) * 0.5) * Settings.by(210.0, 290.0), minf(1.0, dt * 6.0))
		else: nv = nv.lerp(Vector2.ZERO, minf(1.0, dt * 3.0))
		noodle += nv * dt
		if absf(noodle.x) > 190.0 or absf(noodle.y) > 62.0:
			noodle = noodle.clamp(Vector2(-190, -62), Vector2(190, 62))
			nv = nv.rotated(1.2)
		held = held + dt if away.length() < 58.0 else maxf(0.0, held - dt * 0.5)
		if held > 0.45:
			held = 99.0
			noodle = Vector2.INF
			poof(area.position + Vector2(20, 60) + dish() + from, "GOT IT", UI.AMBER, 10, "crumb")
			_done()

	func _done() -> void:
		shine = 1.7
		Sound.play("good", -2.0, 1.0 + n * 0.06)
		poof(area.position + Vector2(20, 60) + dish(), "", Color.WHITE, 18, "star")
		by.say("last" if n + 2 == KINDS.size() else "good")
		say(CLEAN[n], UI.GREEN)

	func _gui_input(e: InputEvent) -> void:
		if ended or shine > 0.0 or not e is InputEventMouseMotion: return
		var was := sponge
		sponge = (mouse_at(e) - area.position - Vector2(20, 60)).clamp(Vector2(60, 60), Vector2(780, 350))
		rub(was, sponge.move_toward(was, maxf(0.0, was.distance_to(sponge) - 40.0)), 0.016)

	func _draw() -> void:
		frame("THE DISHES", "%s scrubs. Get all of it." % Controls.key("move"))
		var r := pic()
		Looker.room(self, r, "kitchen")
		draw_rect(Rect2(r.position + Vector2(120, 108), Vector2(620, 262)), Color("8a96a0")) # the sink
		draw_rect(Rect2(r.position + Vector2(134, 120), Vector2(592, 254)), Color("4a7a90"))
		for i in 14: Net.Pic._oval(self, r.position + Vector2(160 + i * 42, 352 + sin(t * 1.3 + i) * 4), Vector2(30, 13), Color("dceef4"))
		if off.y > -96.0: _one(r.position + dish())
		for s: Array in suds:
			draw_circle(r.position + s[0], s[1], Color(1, 1, 1, 0.34))
			draw_circle(r.position + s[0], s[1], Color(1, 1, 1, 0.7), false, 1.5)
		if shine <= 0.0 and not ended: _hand(r.position + sponge)
		by.face(self, Rect2(r.position + Vector2(14, 14), Vector2(96, 96)))
		by.words(self, r.position + Vector2(118, 14), 250, 74)
		var clean := n + (1 if shine > 0.0 or ended else 0)
		for i in 5: # the rack
			var q := r.position + Vector2(612 + i * 34, 22)
			draw_rect(Rect2(q, Vector2(14, 52)), Color("e8e2d2") if i < clean else Color(0, 0, 0, 0.3))
			if i < clean: draw_rect(Rect2(q, Vector2(5, 52)), FACE[i])
		shout(r.position + Vector2(687, 98), "%d of 5 clean" % clean, 21, UI.TEXT)
		strip()

	func _one(c: Vector2) -> void:
		var w := Vector2(236, 90)
		if kind() == "hovers": Net.Pic._oval(self, Vector2(c.x, pic().position.y + 340), Vector2(170 - off.y, 13), Color(0, 0, 0, 0.25))
		var body: Color = FACE[n]
		for q: float in [-1.0, 1.0]: Net.Pic._oval(self, c + Vector2(q * (w.x + 14), 0), Vector2(38, 30), body.darkened(0.12))
		for q: float in [-1.0, 1.0]: Net.Pic._oval(self, c + Vector2(q * (w.x + 24), 0), Vector2(14, 14), Color("4a7a90"))
		var pts := PackedVector2Array()
		for i in 40:
			var a := i * TAU / 40.0
			pts.append(c + Vector2(signf(cos(a)) * pow(absf(cos(a)), 0.45) * w.x, signf(sin(a)) * pow(absf(sin(a)), 0.45) * w.y))
		draw_colored_polygon(pts, body)
		draw_set_transform(c, 0.0, Vector2(0.9, 0.84))
		for i in 40: pts[i] = pts[i] - c
		draw_colored_polygon(pts, Color("f6f2e6") if kind() != "hovers" else Color("d8fff0"))
		draw_set_transform(Vector2.ZERO)
		match kind():
			"plain": for i in 5: _flower(c + Vector2(-140 + i * 70, 0), Color("4a6a9a"))
			"note":
				middle(c + Vector2(0, -2), "YOU MISSED", 36, Color("a8485a"), Kit.hand)
				middle(c + Vector2(0, 38), "A BIT, HON", 36, Color("a8485a"), Kit.hand)
				draw_line(c + Vector2(110, -8), c + Vector2(188, -8), Color("a8485a"), 5)
				draw_colored_polygon([c + Vector2(186, -20), c + Vector2(206, -8), c + Vector2(186, 4)], Color("a8485a"))
			"noodle": for i in 4: _flower(c + Vector2(-120 + i * 80, 30 if i % 2 else -30), Color("d8783a"))
			"old":
				_flower(c, Color("c84a5a"), 2.4)
				if bits.is_empty(): middle(c + Vector2(0, 66), "SINCE 1994", 20, Color("a8485a"), Kit.hand)
			"hovers": # those aren't flowers
				for i in 5:
					var q := c + Vector2(-140 + i * 70, 0)
					Net.Pic._oval(self, q, Vector2(20, 13 if fmod(t + i * 0.4, 3.0) > 0.15 else 2), Color("5a4a9a"))
					draw_circle(q + Vector2(clampf((sponge.x - dish().x) * 0.05, -8, 8), 0), 6, Color("d8fff0"))
		for b: Array in bits:
			var k := clampf(float(b[2]) / float(b[3]), 0.0, 1.0)
			var at: Vector2 = c + b[0]
			if kind() == "old": # it goes a crack at a time
				Net.Pic._oval(self, at, Vector2(170, 66) * (0.35 + 0.65 * k), b[4])
				Net.Pic._oval(self, at + Vector2(-10, -8), Vector2(120, 40) * (0.35 + 0.65 * k), (b[4] as Color).lightened(0.08))
				for i in int((1.0 - k) * 7.0): draw_line(at, at + Vector2.from_angle(i * 0.95) * Vector2(150, 56) * (0.35 + 0.6 * k), Color("f6f2e6"), 3)
			elif kind() == "noodle":
				for i in 3: draw_arc(at + Vector2(i * 13 - 13, i % 2 * 11 - 5), 11.0 * (0.5 + 0.5 * k), i * 2.0, i * 2.0 + 3.4, 10, b[4], 9)
			else:
				Net.Pic._oval(self, at, Vector2(b[1], float(b[1]) * 0.7), Color(b[4], 0.35 + 0.6 * k))
				Net.Pic._oval(self, at + Vector2(-5, -4), Vector2(b[1], float(b[1]) * 0.7) * 0.6, Color((b[4] as Color).darkened(0.2), 0.3 + 0.6 * k))
		if noodle != Vector2.INF:
			var at := c + noodle
			var pts2 := PackedVector2Array()
			for i in 9: pts2.append(at + Vector2(-24 + i * 6, sin(i * 1.1 + t * 16.0) * 7.0))
			draw_polyline(pts2, Color("8a6414"), 15)
			draw_polyline(pts2, Color("f4c84a"), 11)
			for q: float in [0.0, 9.0]: draw_circle(pts2[8] + Vector2(-q, -4), 2.6, Color.BLACK)
		if shine > 0.0:
			var x := lerpf(1.0, -1.0, clampf((shine - 0.7), 0.0, 1.0)) * 190.0
			for q: float in [0.0, 26.0]: draw_line(c + Vector2(x + q + 18, -66), c + Vector2(x + q - 18, 66), Color(1, 1, 1, 0.75), 9 if q == 0.0 else 4)

	func _flower(at: Vector2, c: Color, k := 1.0) -> void:
		for i in 6: draw_circle(at + Vector2.from_angle(i * TAU / 6.0) * 12.0 * k, 8 * k, c)
		draw_circle(at, 7 * k, Color("f4e08a"))

	func _hand(at: Vector2) -> void:
		arm(at + Vector2(20, 10), at + Vector2(110, 150), Color("2b2a30"), 38)
		draw_line(at + Vector2(12, 6), at + Vector2(52, 60), Color("ecc4aa"), 30)
		draw_rect(Rect2(at - Vector2(38, 22), Vector2(76, 44)), Color("f0d04a"))
		draw_rect(Rect2(at - Vector2(38, 22), Vector2(76, 13)), Color("5a9a5a"))
		for i in 5: draw_circle(at + Vector2(-26 + i * 13, 6 + (i % 2) * 8), 3, Color("c8a828"))
		for i in 4: draw_line(at + Vector2(24 - i * 13, 20), at + Vector2(20 - i * 13, -8), Color("ecc4aa"), 11)


# ================================================================ the last bag

class Bag extends Hands:
	## One golden one, somewhere at the bottom. He can't see it, but he's got fingers. What it feels like, and what it was.
	const IN := [["CRUMBLY. LONG. LUKEWARM.", "It's a tender. It's only a tender. I've never been sad about a tender before.", "tender"], ["COLD. HEAVY. ...ROUND.", "A quarter! I'm up a quarter. No. Focus.", "coin"], ["SMALL. ROUND. SMUG.", "That's a nugget. Who let a nugget in?", "nugget"],
		["LONG. SOFT. WARM. IT MOVED.", "That's my own thumb.", "thumb"], ["FLAT. LONG. PAPERY.", "\"BUY NINE, GET ONE FREE.\" I have bought nine.", "coupon"], ["COLD. LONG. ...NO WEIGHT.", "A free straw. In a bag of chicken.", "straw"], ["HEAVY. HARD. WHEELS?", "A toy truck. It's shaped like a tender. I'm keeping that.", "truck"]]
	const GOLD := ["COLD. HEAVY. LONG. HUMMING.", "", "gold"]
	var hand := Vector2(420, 130)
	var things: Array = [] # [where, what it is, felt it already]
	var on := -1
	var out := {} # what he's pulled out, and how long ago
	var wrong := 0

	func matters() -> int: return 1

	func begin() -> void:
		var at := []
		for i in 8: at.append(Vector2(180 + (i % 4) * 160 + randf_range(-34, 34), 226 + (i / 4) * 82 + randf_range(-14, 14)))
		var l := IN.duplicate()
		l.shuffle()
		var gold := range(8).filter(func(i: int) -> bool: return i not in [1, 2]).pick_random() as int # not right under his hand
		for i in 8: things.append([at[i], GOLD if i == gold else l.pop_back(), false])
		say("Gold would be cold. And heavy. And long. I've given this some thought.")

	func step(dt: float) -> void:
		said_t += dt
		if not out.is_empty(): out.t += dt
		if ended: return
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				out = {}
				say("Cold. Heavy. Long.")
			return
		hand = (hand + Controls.stick() * 380.0 * dt).clamp(Vector2(110, 150), Vector2(730, 340))
		_feel()

	func _feel() -> void:
		var was := on
		on = -1
		for i in things.size():
			if hand.distance_to(things[i][0]) < 50.0 and (on < 0 or hand.distance_to(things[i][0]) < hand.distance_to(things[on][0])): on = i
		if on == was: return
		if on < 0: say("Crumbs. Air. Crumbs.", UI.DIM)
		else:
			things[on][2] = true
			Sound.play("thud" if things[on][1][2] == "gold" else "rustle", -9.0)
			if things[on][1][2] == "gold": Sound.play("chime", -14.0)
			say(things[on][1][0], UI.AMBER)

	func _input(e: InputEvent) -> void:
		if ended or rest > 0.0 or not used(e): return
		if on < 0:
			Sound.play("rustle", -4.0)
			say("A handful of crumbs. I ate them. I'm not made of stone.")
			return
		var q: Array = things[on][1]
		out = {"what": q[2], "t": 0.0, "from": hand}
		things.remove_at(on)
		on = -1
		if q[2] == "gold":
			Sound.play("win")
			say("...")
			poof(area.position + Vector2(440, 170), "", Color("ffd84a"), 40, "star")
			end(maxf(0.66, 1.0 - wrong * 0.12), 1.8)
			return
		wrong += 1
		Sound.play("item", -4.0)
		say(q[1])
		rest = 2.5

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and not ended and rest <= 0.0:
			hand = (mouse_at(e) - area.position - Vector2(20, 60)).clamp(Vector2(110, 150), Vector2(730, 340))
			_feel()

	func _draw() -> void:
		frame("THE LAST BAG", "%s feels about. %s pulls it out." % [Controls.key("move"), Controls.key("use")])
		var r := pic()
		var a := r.position
		Looker.room(self, r, "shop")
		var bag := PackedVector2Array([a + Vector2(70, 136), a + Vector2(770, 136), a + Vector2(800, 374), a + Vector2(40, 374)])
		draw_colored_polygon(bag, Color("c8382e"))
		draw_colored_polygon([a + Vector2(92, 146), a + Vector2(748, 146), a + Vector2(772, 374), a + Vector2(68, 374)], Color("16100e"))
		for i in 28: draw_colored_polygon([a + Vector2(70 + i * 25, 137), a + Vector2(95 + i * 25, 137), a + Vector2(82.5 + i * 25, 122)], Color("e85a48")) # torn open
		text(a + Vector2(80, 116), "BATTERBY'S", 24, Color("ffd84a"), Kit.title)
		var me := a + hand
		for i in things.size(): # only where his hand's been, and not for long
			var q: Array = things[i]
			var k := clampf(1.0 - hand.distance_to(q[0]) / 130.0, 0.0, 1.0) * 0.55 + (0.16 if q[2] else 0.0)
			if ended: k = 0.0
			Net.Pic._oval(self, a + q[0], Vector2(34, 20) if q[1][2] not in ["coin", "nugget"] else Vector2(20, 18), Color(0.55, 0.45, 0.4, k))
		if not ended and rest <= 0.0:
			draw_line(a + Vector2(lerpf(420, hand.x, 0.55), 0), me, Color("2b2a30").lightened(0.05), 46)
			draw_line(me + Vector2(0, -34), me, Color("ecc4aa"), 32)
			for i in 4: draw_line(me + Vector2(-15 + i * 10, -4), me + Vector2(-22 + i * 14, 24 + sin(t * 7.0 + i) * (4.0 if on >= 0 else 2.0)), Color("ecc4aa"), 9)
			if on >= 0: draw_arc(me + Vector2(0, 6), 46, 0, TAU, 30, Color(UI.AMBER, 0.6 + 0.3 * sin(t * 8.0)), 3)
		if not out.is_empty():
			var k := smoothstep(0.0, 0.35, out.t)
			var at: Vector2 = a + (out.from as Vector2).lerp(Vector2(420, 96), k)
			if out.what == "gold":
				for i in 12: draw_line(at, at + Vector2.from_angle(i * TAU / 12.0 + t * 0.5) * 190.0 * k, Color(1.0, 0.85, 0.3, 0.28), 14)
			_thing(at, out.what, 1.0 + k * 0.5)
		strip()

	func _thing(at: Vector2, what: String, k: float) -> void:
		match what:
			"tender": HandsOn.tender(self, at, k)
			"gold":
				Net.Pic._oval(self, at, Vector2(62, 27) * k, Color("a87810"))
				Net.Pic._oval(self, at + Vector2(0, -4), Vector2(58, 23) * k, Color("ffd23a"))
				Net.Pic._oval(self, at + Vector2(-14, -11) * k, Vector2(24, 6) * k, Color("fff4b8"))
			"nugget":
				Net.Pic._oval(self, at, Vector2(28, 23) * k, Color("a8641c"))
				Net.Pic._oval(self, at + Vector2(0, -3), Vector2(25, 19) * k, Color("d8923a"))
				for q: float in [-8.0, 8.0]: draw_line(at + Vector2(q - 4, -6) * k, at + Vector2(q + 4, -6) * k, Color("4a2a10"), 2.5) # smug
				draw_arc(at + Vector2(2, 0) * k, 7 * k, 0.2, 2.2, 8, Color("4a2a10"), 2.5)
			"coin":
				draw_circle(at, 24 * k, Color("8a929a"))
				draw_circle(at, 20 * k, Color("c8d0d8"))
				middle(at + Vector2(0, 9), "25", int(20 * k), Color("5a626a"), Kit.bold)
			"thumb":
				draw_line(at + Vector2(-60, 26) * k, at, Color("ecc4aa"), 34 * k)
				draw_line(at, at + Vector2(6, -34) * k, Color("ecc4aa"), 22 * k)
				Net.Pic._oval(self, at + Vector2(6, -38) * k, Vector2(7, 9) * k, Color("fbe4d8"))
			"coupon":
				draw_rect(Rect2(at - Vector2(58, 24) * k, Vector2(116, 48) * k), Color("f4ecd4"))
				draw_rect(Rect2(at - Vector2(54, 20) * k, Vector2(108, 40) * k), Color("c8382e"), false, 2)
				middle(at + Vector2(0, 8), "ONE FREE", int(18 * k), Color("c8382e"), Kit.bold)
			"straw": for i in 8: draw_line(at + Vector2(-60 + i * 15, 12 - i * 3) * k, at + Vector2(-45 + i * 15, 9 - i * 3) * k, Color("f4f4f4") if i % 2 else Color("d84a4a"), 10 * k)
			"truck":
				draw_rect(Rect2(at + Vector2(-44, -18) * k, Vector2(62, 28) * k), Color("d8923a"))
				draw_rect(Rect2(at + Vector2(18, -8) * k, Vector2(24, 18) * k), Color("c8382e"))
				for q: float in [-28.0, 28.0]: draw_circle(at + Vector2(q, 13) * k, 9 * k, Color("26242a"))


# ================================================================ brushing the Commander

class Brush extends Hands:
	## Brush while he's enjoying it, and stop the moment he isn't. The belly's worth three times as much, and it's a trap.
	const LEFT := ["He's allowing it.", "That's the spot. He's gone soft.", "He's purring. I can feel it in my teeth.", "There's more cat under this cat."]
	const LOOKS := ["He's looked at me.", "The tail. The TAIL.", "Nobody moves. Nobody breathes."]
	const SWAT := ["He SAW that.", "I've been served.", "That's going in my file.", "He didn't even look. He just knew."]
	const OVER := "The belly. It's a trap. It's always a trap."
	const SPEED := 540.0
	var at := Vector2(420, 60)
	var hair := 0.0 # 1 is a whole second cat
	var state := "calm" # calm, tail, look, belly, over
	var left_ := 2.6 # till he changes his mind
	var bellies := 0
	var caught := 0
	var paw := 0.0
	var tufts: Array = [] # [where, how long]
	var far := 0.0 # since the last tuft
	var line := 0

	func matters() -> int: return 1

	func begin() -> void: say("Everything the brush touches is his.")

	func step(dt: float) -> void:
		said_t += dt
		paw = maxf(0.0, paw - dt * 1.4)
		for q: Array in tufts:
			q[1] += dt
			q[0] = (q[0] as Vector2).lerp(Vector2(724, 300), minf(1.0, dt * (0.6 + q[1] * 2.4)))
		tufts = tufts.filter(func(q: Array) -> bool: return q[1] < 1.4)
		if ended: return
		if rest > 0.0:
			rest -= dt
			return
		var was := at
		at = (at + Controls.stick() * SPEED * dt).clamp(Vector2(60, 50), Vector2(610, 350))
		left_ -= dt
		if left_ <= 0.0: _next()
		stroke(was.distance_to(at))

	func _next() -> void:
		match state:
			"calm", "belly":
				if state == "calm" and (hair > 0.3 and bellies == 0 or hair > 0.68 and bellies == 1):
					bellies += 1
					state = "belly"
					left_ = randf_range(1.5, 2.3)
					Sound.play("purr", -4.0)
					say(OVER, UI.AMBER)
					return
				state = "tail"
				left_ = Settings.by(0.75, 0.5)
				Sound.play("chitter", -10.0, 0.7)
				say(Fresh.of(LOOKS), Color("ffb03a"))
			"tail":
				state = "look"
				left_ = randf_range(1.0, 1.7)
			"look":
				state = "calm"
				left_ = randf_range(2.0, 3.6)
				Sound.play("purr", -8.0)
				say(LEFT[line % LEFT.size()])
				line += 1

	func on_cat(q: Vector2) -> bool: return ((q - Vector2(330, 236)) / Vector2(240, 128)).length() < 1.0

	func stroke(d: float) -> void:
		if d < 0.4 or not on_cat(at): return
		if state == "look":
			paw = 1.0
			caught += 1
			rest = 1.1
			hair = maxf(0.0, hair - 0.05)
			state = "calm"
			left_ = randf_range(1.8, 2.8)
			Sound.play("meow", -4.0)
			Sound.play("bonk", -4.0)
			say(Fresh.of(SWAT), Color("ff8a7a"))
			at = Vector2(520, 80)
			return
		if state == "tail": return # there's nothing coming off a cat that's thinking
		var k := 3.0 if state == "belly" else 1.0
		hair += d / 5200.0 * k
		far += d * k
		if far > 90.0:
			far = 0.0
			if tufts.size() < 26: tufts.append([at + Vector2(randf_range(-20, 20), -10), 0.0])
			Sound.play("rustle", -20.0, 1.4)
		if hair >= 1.0:
			hair = 1.0
			Sound.play("win")
			poof(area.position + Vector2(744, 300), "", Color("e8a860"), 26, "dot")
			say("...It blinked. Tell me it didn't just blink.", UI.GREEN)
			end(maxf(0.66, 1.0 - caught * 0.1), 2.0)

	func _gui_input(e: InputEvent) -> void:
		if ended or rest > 0.0 or not e is InputEventMouseMotion: return
		var was := at
		at = (mouse_at(e) - area.position - Vector2(20, 60)).clamp(Vector2(60, 50), Vector2(610, 350))
		stroke(minf(was.distance_to(at), 40.0))

	func _draw() -> void:
		frame("BRUSHING THE COMMANDER", "%s brushes. STOP when he looks at you." % Controls.key("move"))
		var r := pic()
		var a := r.position
		if bed == null: _bed()
		_cat(a + Vector2(330, 236))
		bed.again()
		bed.show(self, a)
		_face(a + Vector2(330, 236))
		_pile(a + Vector2(724, 330))
		for q: Array in tufts: _tuft(a + q[0], 13.0)
		if not ended and rest <= 0.0:
			var b := a + at
			arm(b + Vector2(30, -8), b + Vector2(130, -90), Color("2b2a30"), 34)
			draw_line(b + Vector2(16, -4), b + Vector2(66, -40), Color("ecc4aa"), 26)
			draw_rect(Rect2(b - Vector2(40, 16), Vector2(80, 20)), Color("8a5a3a"))
			for i in 12: draw_line(b + Vector2(-35 + i * 6.4, 4), b + Vector2(-35 + i * 6.4, 20), Color("e8e0d0"), 3)
		strip()

	func _tuft(q: Vector2, k: float) -> void:
		draw_set_transform(q, 0.0, Vector2.ONE * k / 62.0)
		fluff.stand(self, Vector2(0, 40))
		draw_set_transform(Vector2.ZERO)

	const FUR := Color("d8883a")
	var bed: Scenery
	var cat: Node3D
	var tail: Array = []
	var tummy: Node3D
	var fluff: Scenery # what's come off him

	func _bed() -> void:
		bed = Scenery.new(self, Vector2(840, 420), 150, {"tilt": 24.0})
		bed.wall(Color("5a5466"), 8).ground(Color("5c7094"), 16)
		bed.m.soft(bed.floor_at(420, 156) + Vector3(0, 0.5, -0.1), Vector3(11.0, 1.3, 0.3), 0.12, Color("6a4a34"), 1).soft(bed.floor_at(690, 200) + Vector3(0, 0.25, 0), Vector3(3.2, 0.7, 1.2), 0.3, Color("e8e4dc"), 15)
		var dark := FUR.darkened(0.22)
		var b := Kit.Mesher.new().ball(Vector3.ZERO, Vector3(3.2, 1.5, 1.1), FUR, 15, 0, 14, 26)
		for i in 6:
			var x := -1.2 + i * 0.69
			var k := sqrt(1.0 - pow(x / 3.2, 2.0))
			b.ball(Vector3(x, 0.05, 0), Vector3(0.13, 1.52 * k, 1.12 * k), dark, 15, 0, 12, 20)
		b.ball(Vector3(-2.0, -1.2, 0.9), Vector3(0.5, 0.3, 0.5), FUR, 15).ball(Vector3(-1.1, -1.3, 1.0), Vector3(0.5, 0.28, 0.45), FUR, 15)
		var h := Vector3(-2.75, 0.9, 0.7)
		b.ball(h, Vector3(1.15, 0.98, 0.85), FUR, 15, 0, 12, 20).ball(h + Vector3(0, -0.4, 0.55), Vector3(0.56, 0.38, 0.4), Color("fbe6c4"), 15)
		for x: float in [-1.0, 1.0]: b.bar(h + Vector3(x * 0.58, 0.55, 0), h + Vector3(x * 0.76, 1.36, 0), 0.4, FUR, 15, 0, 7, 0.03).bar(h + Vector3(x * 0.58, 0.6, 0.18), h + Vector3(x * 0.74, 1.18, 0.12), 0.24, Color("e8a8a0"), 15, 0, 7, 0.02)
		cat = bed.put(Kit.show(b.done()), bed.over(330, 236, 340))
		b = Kit.Mesher.new().ball(Vector3(0.53, 0.05, 0.62), Vector3(1.9, 1.0, 0.62), Color("fbe6c4"), 15, 0, 12, 20)
		for x: float in [-1.2, -0.5, 1.75, 2.4]: b.bar(Vector3(x, 0.8, 0.5), Vector3(x, 1.75, 0.7), 0.24, FUR, 15, 0, 9).ball(Vector3(x, 1.8, 0.75), Vector3(0.28, 0.27, 0.26), Color("fbe6c4"), 15)
		tummy = Kit.show(b.done())
		cat.add_child(tummy)
		for i in 14:
			tail.append(Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3.ONE * (0.27 if i % 3 else 0.28), dark if i % 3 == 0 else FUR, 15).done()))
			cat.add_child(tail[-1])
		b = Kit.Mesher.new()
		for i in 13: b.ball(Vector3(sin(i * 2.4) * 0.5 * (1.0 - i / 20.0), 0.32 + i * 0.045, cos(i * 2.4) * 0.3), Vector3(0.42, 0.34, 0.36), Color("e8a860").lightened((i % 3) * 0.05), 15)
		fluff = Scenery.alone(self, Kit.show(b.done()), Vector2(240, 150), {"tilt": 16.0})

	func _cat(c: Vector2) -> void:
		var br := sin(t * 2.2) * 3.0
		cat.scale = Vector3(1.0 + br / 240.0, 1.0 + br / 118.0, 1.0)
		tummy.visible = state == "belly"
		# the tail says it before he does
		var wag := sin(t * 17.0) * 34.0 if state == "tail" else sin(t * 1.2) * 8.0 if state != "look" else 0.0
		for i in 14:
			var k := i / 13.0
			var q := Vector2(200 + k * 108, 62 - k * 99 - k * k * 34.0) + Vector2(wag * pow(k, 1.5), 0)
			tail[i].position = Vector3(q.x / 75.0, -q.y / 68.0, 0.1)

	func _face(c: Vector2) -> void:
		var br := sin(t * 2.2) * 3.0
		var fur := FUR
		var belly := state == "belly"
		if belly: for i in 4: draw_circle(c + Vector2(40, 0) + Vector2.from_angle(t * 0.8 + i * TAU / 4) * Vector2(158, 96), 5, Color("fff4b8"))
		var h := c + Vector2(-206, -44 + br)
		for q: float in [-1.0, 1.0]:
			var e := h + Vector2(q * 36, -8)
			match state:
				"look":
					draw_circle(e, 23, Color("f8f0a0"))
					Net.Pic._oval(self, e, Vector2(7, 20), Color("1a1a1e"))
				"tail": # one of them's open
					if q > 0.0:
						Net.Pic._oval(self, e, Vector2(21, 10), Color("f8f0a0"))
						Net.Pic._oval(self, e, Vector2(5, 9), Color("1a1a1e"))
					else: draw_line(e + Vector2(-18, 0), e + Vector2(18, 0), Color("4a2a10"), 6)
				_: draw_arc(e + Vector2(0, -6), 18, 0.4, PI - 0.4, 10, Color("4a2a10"), 6)
			for i in 3: draw_line(h + Vector2(q * 34, 24 + i * 8), h + Vector2(q * 104, 14 + i * 15), Color(1, 1, 1, 0.6), 2)
		draw_colored_polygon([h + Vector2(-9, 13), h + Vector2(9, 13), h + Vector2(0, 23)], Color("d87a80"))
		draw_arc(h + Vector2(-9, 24), 9, 0.2, PI - 0.2, 8, Color("4a2a10"), 4)
		draw_arc(h + Vector2(9, 24), 9, 0.2, PI - 0.2, 8, Color("4a2a10"), 4)
		if state in ["calm", "belly"] and rest <= 0.0: text(h + Vector2(-40, -108 + sin(t * 3.0) * 4), "prrrrr", 24, Color(1, 1, 1, 0.6), Kit.hand)
		if paw > 0.0: # and there it is
			var p := h.lerp(pic().position + Vector2(520, 110), sin(minf(1.0, paw) * PI))
			draw_line(c + Vector2(-60, 0), p, fur, 40)
			draw_circle(p, 28, Color("fbe6c4"))
			for i in 4: draw_line(p + Vector2(8, -18 + i * 12), p + Vector2(34, -22 + i * 14), Color.WHITE, 4)

	## What's come off. By the end there's enough for another one.
	func _pile(c: Vector2) -> void:
		var k := sqrt(hair)
		if k < 0.05: return
		var fur := Color("e8a860")
		draw_set_transform(c + Vector2(0, 24), 0.0, Vector2.ONE * 1.15 * k)
		fluff.stand(self, Vector2.ZERO)
		draw_set_transform(Vector2.ZERO)
		if hair > 0.72:
			var e := smoothstep(0.72, 0.95, hair)
			for q: float in [-1.0, 1.0]: draw_colored_polygon([c + Vector2(q * 34 - 15, -66), c + Vector2(q * 40, -66 - 34 * e), c + Vector2(q * 34 + 15, -60)], fur)
		if ended:
			for q: float in [-22.0, 22.0]:
				if fmod(said_t, 1.1) > 0.16:
					draw_circle(c + Vector2(q, -44), 10, Color.WHITE)
					draw_circle(c + Vector2(q, -44), 5, Color("1a1a1e"))

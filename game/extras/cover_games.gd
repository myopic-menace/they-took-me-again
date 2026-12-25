class_name CoverGames
extends RefCounted
## Small games for the TV chapters: sitting still for the makeup (tv.gd), and three of the jobs in cover.gd: getting the key off a man
## who's asleep, keeping a saucer on the ground while it's dressed up as something else, and making three visitors look like people.


static func play(which: String) -> Mini:
	match which:
		"still": return Still.new()
		"key": return Key.new()
		"coats": return Coats.new()
	var m := Tied.new() # tied0 to 2, for what it's meant to be
	m.what = int(which.right(1))
	return m


static func holding() -> bool:
	return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)


## A round pair of shoulders, cut off where the picture ends.
static func hump(m: Mini, c: Vector2, big: float, floor_: float, col: Color) -> void:
	var l := PackedVector2Array()
	for i in 25:
		var q := c + Vector2.from_angle(PI + i / 24.0 * PI) * big
		if q.y < floor_: l.append(q)
	l.append(Vector2(c.x + big, floor_)); l.append(Vector2(c.x - big, floor_))
	m.draw_colored_polygon(l, col)


## Norb's head and shoulders, from the front.
static func him(m: Mini, p: Vector2, floor_: float, skin := Color("ecc4aa"), blink := false) -> void:
	hump(m, p + Vector2(0, 176), 112, floor_, Color("2b2a30")); m.draw_circle(p + Vector2(0, 52), 54, Color("6a4a2c")); m.draw_circle(p, 70, skin); m.draw_circle(p + Vector2(0, 40), 44, Color("6a4a2c")); m.draw_circle(p + Vector2(0, 14), 48, skin)
	if not Worn.on(m, p + Vector2(0, -46), 210): m.draw_rect(Rect2(p + Vector2(-104, -62), Vector2(208, 16)), Color("2a2830")); m.draw_rect(Rect2(p + Vector2(-58, -122), Vector2(116, 62)), Color("2a2830"))
	for sx: float in [-1.0, 1.0]:
		m.draw_circle(p + Vector2(sx * 28, -10), 20, Color("20202a")); m.draw_circle(p + Vector2(sx * 28, -10), 17, Color.WHITE if not blink else skin)
	m.draw_line(p + Vector2(-9, -10), p + Vector2(9, -10), Color("20202a"), 4)


# ================================================================ don't touch anything

class Still extends Mini:
	## Hold still. There's nothing to press. Everything that happens is trying to get him to press something.
	const LONG := 21.0
	const HAPPENS := [
		[1.6, 3.2, "powder", "She's going in with the powder."],
		[5.0, 2.8, "button", "What does THIS do?"],
		[8.2, 3.6, "fly", "There's a FLY. It's on the nose. It's MOVING IN."],
		[12.2, 3.2, "comb", "She's got a COMB. Nobody's combed it since 2009."],
		[15.8, 4.2, "say", "\"Nice FEDORA, honey.\""]]
	const FLINCH := ["\"You moved.\"", "\"You moved AGAIN.\"", "\"Honey, that's your EYEBROW now.\"", "\"I'll just do the other side to match.\"", "\"...We'll put you further back.\""]
	var moved := 0
	var jolt := 0.0
	var said := "\"Hold still, honey. Don't touch ANYTHING.\""
	var puffs: Array = []

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func now() -> Array:
		for q: Array in HAPPENS: if t >= q[0] and t < q[0] + q[1]: return q
		return []

	func step(dt: float) -> void:
		jolt = maxf(0.0, jolt - dt)
		for q: Array in puffs: q[2] += dt
		puffs = puffs.filter(func(q: Array) -> bool: return q[2] < 1.0)
		if ended: return
		var q := now()
		if not q.is_empty() and jolt <= 0.0: said = q[3]
		if not q.is_empty() and q[2] == "powder" and fmod(t, 0.4) < dt: _puff()
		if t >= LONG:
			said = "\"All done, honey. You can BLINK.\"" if moved == 0 else "\"There. That's... there.\""
			Sound.play("win" if moved == 0 else "ding")
			end(clampf(1.0 - moved * 0.22, 0.0, 1.0), 1.4)

	func _puff() -> void:
		puffs.append([randf_range(-70, 70), randf_range(-40, 50), 0.0])
		Sound.play("whoosh", -16.0, 1.5)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.6: return
		var any := Mini.pressed(e)
		for a: String in ["g_left", "g_right", "g_up", "g_down"]: any = any or e.is_action_pressed(a)
		if not any: return
		get_viewport().set_input_as_handled()
		if jolt > 0.0: return
		jolt = 1.3
		said = FLINCH[mini(moved, FLINCH.size() - 1)]
		moved += 1
		Sound.play("bonk", -6.0)
		for i in 5: _puff()

	func _draw() -> void:
		frame("HOLD STILL", "Don't press %s. Don't press ANYTHING." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		draw_rect(r, Color("5a4a54")); draw_rect(Rect2(r.position + Vector2(210, 14), Vector2(420, 332)), Color("a8c4cc")) # the mirror
		for i in 7:
			for x: float in [196.0, 644.0]: draw_circle(r.position + Vector2(x, 34 + i * 48), 12, Color("fff0b8"))
		var q := now()
		var kind: String = q[2] if not q.is_empty() else ""
		var k: float = clampf((t - q[0]) / q[1], 0.0, 1.0) if not q.is_empty() else 0.0
		var p := r.position + Vector2(420, 176) + Vector2(sin(t * 60.0) * 14.0, 0) * jolt
		CoverGames.him(self, p, r.end.y, Color("ecc4aa").lerp(Color("e8a08a"), k * 0.7 if kind == "say" else 0.0), jolt > 0.9)
		for sx: float in [-1.0, 1.0]: # where he's looking
			var to := Vector2(0, 0)
			match kind:
				"fly": to = Vector2(-sx * 7 * k, 6)
				"button": to = Vector2(10, 9)
				"comb": to = Vector2(0, 9)
				"say": to = Vector2(-8, -2)
			if jolt <= 0.9: draw_circle(p + Vector2(sx * 28, -10) + to, 7, Color.BLACK)
		draw_line(p + Vector2(-16, 36), p + Vector2(16, 36), Color("5a1a20"), 5)
		if kind == "powder" or puffs.size() > 0:
			for u: Array in puffs: draw_circle(p + Vector2(u[0], u[1] - u[2] * 30.0), 12 + u[2] * 20, Color(1, 0.92, 0.9, 0.7 * (1.0 - u[2])))
		match kind:
			"powder":
				var at := p + Vector2(92 + sin(t * 9.0) * 36.0, 10 + cos(t * 7.0) * 40.0)
				draw_line(at, at + Vector2(90, 40), Color("8a5a3a"), 10); draw_circle(at, 26, Color("f0c8d0"))
			"fly":
				var at := p + Vector2(lerpf(180, 0, minf(1.0, k * 1.5)) + sin(t * 13.0) * 26.0 * (1.0 - k), lerpf(-90, 8, minf(1.0, k * 1.5)) + cos(t * 17.0) * 18.0 * (1.0 - k))
				draw_circle(at, 6, Color("20202a"))
				for sx: float in [-1.0, 1.0]: draw_circle(at + Vector2(sx * 7, -5 - absf(sin(t * 50.0)) * 3), 5, Color(0.9, 0.95, 1.0, 0.75))
			"comb":
				var at := p + Vector2(-36 + fmod(t * 60.0, 72.0), 66)
				draw_rect(Rect2(at + Vector2(-26, 0), Vector2(52, 10)), Color("d85a8a"))
				for i in 9: draw_rect(Rect2(at + Vector2(-25 + i * 6, -18), Vector2(3, 18)), Color("d85a8a"))
			"button":
				var at := r.position + Vector2(736, 220) # it's been put there on purpose
				draw_rect(Rect2(at + Vector2(-64, -20), Vector2(128, 90)), Color("3a3f4a")); draw_circle(at + Vector2(0, 16), 34, Color("7a1a1a")); draw_circle(at + Vector2(0, 10 + sin(t * 8.0) * 3.0), 32, Color("ff4a3a")); middle(at + Vector2(0, 62), "PRESS", 18, Color.WHITE, Kit.bold)
			"say":
				var at := Rect2(r.position + Vector2(24, 60), Vector2(196, 56))
				draw_rect(at, Color("fffbe8")); middle(at.get_center() + Vector2(0, 9), "\"Nice fedora.\"", 24, Color("1a1a20"), Kit.bold)
		middle(Vector2(area.get_center().x, area.position.y + 452), said, 23, UI.AMBER if jolt <= 0.0 else Color("ff8a6a"), Kit.bold)
		bar(area.position + Vector2(660, 26), 196, clampf(t / LONG, 0.0, 1.0), UI.GREEN)


# ================================================================ breathe when he breathes

class Key extends Mini:
	## Boom Mike's asleep, with the key on his belt. Hold to breathe in, let go to breathe out, along with him, and it comes up a bit at a time.
	var phase := 0.0
	var him_ := 0.0 # how full he is, 0 to 1
	var me := 0.0
	var up := 0.0 # how far the key's come
	var loud := 0.0
	var stop := 0.0 # he's stopped, in the middle
	var stops := 0
	var jingles := 0
	var said := "He's out. In... and out. In... and out."
	var told := 0.0

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func wide() -> float: return Settings.by(0.27, 0.19) + jingles * 0.04 # he's kinder to somebody who's having trouble

	func close() -> bool: return absf(him_ - me) < wide()

	func _say(l: String, secs := 1.8) -> void:
		said = l
		told = secs

	func step(dt: float) -> void:
		if ended: return
		told = maxf(0.0, told - dt)
		if stop > 0.0:
			stop -= dt
			if stop <= 0.0:
				Sound.play("snore", -8.0)
				_say("...There he goes. HAAAAH.")
		else:
			var was := phase
			phase += dt * (1.55 + up * 0.5)
			if stops < 2 and up > [0.3, 0.68][stops] and fmod(was, TAU) < PI and fmod(phase, TAU) >= PI: # right at the top of one
				stops += 1
				stop = 2.2 if stops == 1 else 3.2
				_say("He's STOPPED. Hold it. HOLD it.", stop)
			elif fmod(was, TAU) > fmod(phase, TAU): Sound.play("snore", -14.0)
		him_ = 0.5 - cos(phase) * 0.5
		me = clampf(me + (0.86 if CoverGames.holding() else -0.86) * dt * (1.0 + up * 0.2), 0.0, 1.0)
		if t < 2.2: return
		if close():
			up += dt * 0.072
			loud = maxf(0.0, loud - dt * 0.5)
		else:
			loud += dt * Settings.by(0.42, 0.6)
			if fmod(t, 0.3) < dt: Sound.play("tick", -8.0, 1.7)
		if told <= 0.0: said = "In..." if sin(phase) > 0.0 else "...and out."
		if loud >= 1.0:
			jingles += 1
			loud = 0.0
			if jingles < 4: up = maxf(0.0, up - 0.1)
			Sound.play("key")
			_say(["Mike: \"Mmf. ...Tambourine.\"", "Mike: \"...Wrong key.\"", "Mike: \"...Come in on the FOUR.\""][(jingles - 1) % 3], 2.0)
		if up >= 1.0 or t > 55.0:
			_say("Got it. He's SMILING." if up >= 1.0 else "He's rolled over. He's... HANDED it to me.", 9.0)
			Sound.play("win")
			end(clampf(1.0 - jingles * 0.2, 0.0, 1.0), 1.2)

	func _draw() -> void:
		frame("BREATHE WHEN HE BREATHES", "Hold %s to breathe in. Let go to breathe out." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		draw_rect(r, Color("141a30")); draw_rect(Rect2(r.position + Vector2(0, 286), Vector2(840, 74)), Color("20263c"))
		for i in 24: draw_circle(r.position + Vector2(fmod(i * 173.0, 830.0) + 5, fmod(i * 61.0, 150.0) + 8), 1.5 + i % 2, Color(1, 1, 0.9, 0.5))
		draw_rect(Rect2(r.position + Vector2(96, 252), Vector2(430, 34)), Color("6a5238")) # the bench he's on
		for x: float in [120.0, 480.0]: draw_rect(Rect2(r.position + Vector2(x, 286), Vector2(20, 36)), Color("52402c"))
		var b := r.position + Vector2(316, 214) # flat on his back, and up and down he goes
		var full := 34.0 + him_ * 34.0
		draw_rect(Rect2(b + Vector2(60, 2), Vector2(140, 34)), Color("3a4a6a")); draw_rect(Rect2(b + Vector2(192, -18), Vector2(20, 54)), Color("2a2420"))
		draw_set_transform(b + Vector2(0, 34), 0.0, Vector2(1.0, full / 84.0)); draw_circle(Vector2.ZERO, 98, Color("5a6a4a")); draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(b + Vector2(-100, 36), Vector2(310, 6)), Color("6a5238"))
		var h := b + Vector2(-132, 2)
		draw_circle(h, 36, Color("c89878")); draw_circle(h + Vector2(4, -20), 28, Color("4a3828")); draw_circle(h + Vector2(2, -4), 30, Color("c89878")); draw_circle(h, 15, Color("26262e")); draw_arc(h, 37, -PI * 0.95, -PI * 0.05, 18, Color("26262e"), 6)
		draw_line(h + Vector2(16, 14), h + Vector2(26, 10 - 6.0 * float(jingles == 0)), Color("5a2a20"), 4)
		if stop <= 0.0:
			for i in 3: middle(h + Vector2(-26 - i * 22 - him_ * 10, -44 - i * 24), "Z", 20 + i * 7, Color(1, 1, 1, 0.8 - i * 0.2), Kit.title)
		var key := b + Vector2(76, 8 - full * 0.5) + Vector2(sin(t * 60.0) * 4.0 * loud, 0).lerp(Vector2.ZERO, 0.0) # off the belt, and away
		key = key.lerp(r.position + Vector2(560, 66), up) + Vector2(sin(t * 60.0) * 6.0 * loud, 0)
		draw_line(key, r.position + Vector2(640, 40), Color("ecc4aa"), 16); draw_circle(key, 15, Color("ecc4aa"))
		draw_arc(key + Vector2(0, 22), 9, 0, TAU, 16, Color("ffd86a"), 5); draw_line(key + Vector2(0, 31), key + Vector2(0, 58), Color("ffd86a"), 6); draw_line(key + Vector2(0, 55), key + Vector2(11, 55), Color("ffd86a"), 5); draw_line(key + Vector2(0, 45), key + Vector2(9, 45), Color("ffd86a"), 5)
		for i in 2: # him, and me
			var x := r.position.x + 660 + i * 88
			var v: float = [him_, me][i]
			draw_rect(Rect2(x, r.position.y + 96, 50, 206), Color("0c1020"))
			if i == 1: # it wants to be about here
				var w := wide()
				var top := clampf(him_ + w, 0.0, 1.0)
				draw_rect(Rect2(x, r.position.y + 99 + (1.0 - top) * 200, 50, (top - clampf(him_ - w, 0.0, 1.0)) * 200), Color(0.45, 0.85, 0.5, 0.3))
			draw_rect(Rect2(x + 4, r.position.y + 299 - v * 196, 42, v * 196), Color("8ab8e8") if i == 0 else UI.GREEN if close() else Color("ff7a5a"))
			middle(Vector2(x + 25, r.position.y + 328), ["HIM", "YOU"][i], 21, UI.TEXT, Kit.bold)
		middle(Vector2(area.get_center().x, area.position.y + 452), said, 25, UI.AMBER, Kit.bold)
		text(area.position + Vector2(512, 40), "THE KEY", 20, UI.TEXT, Kit.bold); bar(area.position + Vector2(610, 25), 246, up, UI.AMBER)


# ================================================================ forty feet of flying saucer

class Tied extends Mini:
	## It's in park, but it's still a saucer. Lean on the ropes to keep it level, and it gets dressed up as something else.
	const NAMES := ["A WATER FEATURE", "A BOUNCY CASTLE", "THE BIGGEST HAT IN OHIO"]
	const DO := [["Rocks. More rocks.", "Hose. On. Not THAT much.", "A cherub. From my mother's bathroom."], ["Pump. Pump. PUMP.", "Four towers. One's only a HALF tower.", "Shoes off. There's a SIGN."], ["Every bedspread in the motel.", "Pin the brim. It's a NARROW brim.", "The band. It's Mrs. Hendershot's curtains."]]
	const TIPS := ["It BEEPED! Get it down, get it DOWN!", "Glorna: \"It does that, dear. It's HAPPY.\"", "That's a rock through a windshield. It's Dale's.", "Nobody look UP."]
	var what := 0
	var lean := 0.0
	var v := 0.0
	var gust := 0.0
	var done_ := 0.0
	var tips := 0
	var jolt := 0.0
	var mouse := 0

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		jolt = maxf(0.0, jolt - dt)
		if ended or t < 1.0: return
		var pull := float(Input.is_action_pressed("g_right")) - float(Input.is_action_pressed("g_left")) + float(mouse)
		if fmod(t, 2.4) < dt: gust = randf_range(0.5, 1.0) * (-1.0 if randf() < 0.5 else 1.0) * Settings.by(0.55, 0.85) * (0.8 + done_ * 0.6) * (0.8 if t < 11.0 else 1.0)
		v += (lean * 1.6 + gust * 1.25 + clampf(pull, -1.0, 1.0) * 2.7) * dt
		v *= 1.0 - 1.1 * dt
		lean += v * dt
		if absf(lean) < 0.6 or t > 40.0: done_ += dt / 19.0
		if absf(lean) >= 1.0:
			tips += 1
			jolt = 1.8
			lean = signf(lean) * 0.3
			v = 0.0
			if tips < 5: done_ = maxf(0.0, done_ - 0.05)
			Sound.play("alert", -4.0)
		if done_ >= 1.0:
			Sound.play("win")
			end(clampf(1.0 - tips * 0.2, 0.0, 1.0), 1.4)

	func _input(e: InputEvent) -> void:
		if e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
			mouse = 0 if not e.pressed else 1 if mouse_at(e).x > area.get_center().x else -1
			get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("IT'S JUST " + NAMES[what], "Left and right to lean on the ropes. Keep it LEVEL.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		draw_rect(r, Color("1c2444")); draw_rect(Rect2(r.position + Vector2(0, 268), Vector2(840, 92)), Color("4a4a50"))
		for i in 8: draw_rect(Rect2(r.position + Vector2(20 + i * 108, 320), Vector2(60, 8)), Color("e8c84a")) # it's on a yellow line
		var a := lean * 0.42
		var c := r.position + Vector2(420, 178 - absf(lean) * 14.0 + sin(t * 2.0) * 4.0)
		for sx: float in [-1.0, 1.0]: # who's on the ropes
			var foot := r.position + Vector2(420 + sx * 330, 286)
			var on := signf(lean) != 0.0 and (Input.is_action_pressed("g_right") or mouse > 0 if sx > 0.0 else Input.is_action_pressed("g_left") or mouse < 0)
			draw_line(c + Vector2(sx * 210, 10).rotated(a), foot + Vector2(-sx * 14, -22), Color("d8c08a"), 5)
			draw_circle(foot + Vector2(sx * (14 if on else 0), -46), 17, Color("ecc4aa")); draw_rect(Rect2(foot + Vector2(-16 + sx * (8 if on else 0), -30), Vector2(32, 42)), Color("2b2a30") if sx < 0.0 else Color("b8a060")); draw_rect(Rect2(foot + Vector2(-26 + sx * (14 if on else 0), -62), Vector2(52, 7)), Color("26242c") if sx < 0.0 else Color("c8a868")); draw_rect(Rect2(foot + Vector2(-14 + sx * (14 if on else 0), -78), Vector2(28, 18)), Color("26242c") if sx < 0.0 else Color("c8a868"))
		draw_set_transform(c, a, Vector2.ONE)
		var n := int(done_ * 3.0) if done_ < 1.0 else 3
		if what == 1 and n > 0: draw_circle(Vector2(0, -40), 60.0, Color("d85a8a"))
		draw_circle(Vector2(0, -26), 74, Color("8ad0c8")); draw_circle(Vector2(-22, -48), 18, Color(1, 1, 1, 0.4))
		draw_colored_polygon(PackedVector2Array([Vector2(-230, 8), Vector2(-120, -26), Vector2(120, -26), Vector2(230, 8), Vector2(120, 42), Vector2(-120, 42)]), Color("a8b0bc")); draw_rect(Rect2(-230, 4, 460, 8), Color("7a828e"))
		for i in 7: draw_circle(Vector2(-180 + i * 60, 8), 9, Color("ffb84a") if fmod(t * 2.0, 1.0) < 0.5 or jolt > 0.0 else Color("6a4a20")) # hazards
		match what:
			0:
				if n >= 1: for i in 11: draw_circle(Vector2(-210 + i * 42, 34 + (i % 3) * 6), 24 + (i % 2) * 6, Color("8a8478").darkened((i % 3) * 0.08))
				if n >= 2: for i in 5: draw_arc(Vector2((i - 2) * 40, -92), 30 + absf(i - 2) * 6, PI + 0.2, TAU - 0.2, 12, Color("a8dcf0"), 6)
				if n >= 3: draw_circle(Vector2(0, -118), 16, Color("f0ece0")); draw_rect(Rect2(-12, -104, 24, 30), Color("f0ece0")); for sx: float in [-1.0, 1.0]: draw_circle(Vector2(sx * 22, -94), 11, Color("f0ece0"))
			1:
				if n >= 1: draw_rect(Rect2(-216, -46, 432, 96), Color("e86a9a")); for i in 9: draw_circle(Vector2(-200 + i * 50, -46), 25, Color("e86a9a"))
				if n >= 2: for i in 4: draw_rect(Rect2(-216 + i * 128, -126 + (44 if i == 2 else 0), 48, 100 - (44 if i == 2 else 0)), Color("ffd85a")); draw_circle(Vector2(-192 + i * 128, -126 + (44 if i == 2 else 0)), 24, Color("5ab8e8"))
				if n >= 3: draw_rect(Rect2(-62, -14, 124, 40), Color.WHITE); middle(Vector2(0, 15), "SHOES OFF", 22, Color("c8283a"), Kit.bold)
			2:
				if n >= 1: draw_rect(Rect2(-88, -112, 176, 100), Color("3a3440")); draw_circle(Vector2(-40, -108), 46, Color("3a3440")); draw_circle(Vector2(40, -108), 46, Color("3a3440"))
				if n >= 2: draw_rect(Rect2(-240, -20, 480, 40), Color("3a3440")); for sx: float in [-1.0, 1.0]: draw_circle(Vector2(sx * 240, 0), 20, Color("3a3440"))
				if n >= 3: draw_rect(Rect2(-90, -50, 180, 30), Color("d8a0b0")); for i in 6: draw_circle(Vector2(-75 + i * 30, -35), 7, Color("f0e8c8"))
		draw_set_transform(Vector2.ZERO)
		if ended: shout(r.position + Vector2(420, 316), "THAT'LL HOLD.", 40, UI.GREEN, Kit.title)
		var said: String = TIPS[(tips - 1) % TIPS.size()] if jolt > 0.0 else DO[what][mini(int(done_ * 3.0), 2)]
		middle(Vector2(area.get_center().x, area.position.y + 452), said, 24, UI.AMBER if jolt <= 0.0 else Color("ff8a6a"), Kit.bold)
		bar(area.position + Vector2(640, 26), 216, done_, UI.GREEN)


# ================================================================ how many eyes has a person got?

class Coats extends Mini:
	## Three visitors, one at a time. Something for the top, and something for the face. There's one of each thing, and a person's got TWO eyes.
	const WHO := [["Vleem", "b890b8", 2, "Vleem: \"I've got the usual two!\""], ["Vleem 2", "c8a870", 3, "Vleem 2: \"I've got a spare!\""], ["Vleem 3", "7a9ac4", 1, "Vleem 3: \"I HAVE ONE. IT'S A GOOD ONE.\""]]
	const TOPS := [["wig", "The wig"], ["bowler", "The bowler"], ["straw", "The straw hat"]]
	const FACE := [["tache", "The mustache", 0], ["patch", "The eyepatch", -1], ["button", "A button, and glue", 1], ["shades", "The sunglasses", 9]]
	var n := 0
	var row := 0
	var at_ := [0, 0]
	var got := [[], []] # what each of them went out in: tops, faces
	var right := 0
	var show_ := 0.0
	var said: String = WHO[0][3]

	func matters() -> int: return 1

	func auto() -> void:
		o["tops"] = ["wig", "bowler", "straw"]
		o["faces"] = ["tache", "patch", "button"]
		end(1.0)

	func left(k: int) -> Array:
		return (TOPS if k == 0 else FACE).filter(func(q: Array) -> bool: return q[0] not in got[k])

	func on(k: int) -> Array:
		if got[k].size() > n: return (TOPS if k == 0 else FACE).filter(func(q: Array) -> bool: return q[0] == got[k][n])[0]
		var l := left(k)
		return l[clampi(at_[k], 0, l.size() - 1)]

	func eyes() -> int: # as far as anybody could tell
		var e: int = on(1)[2]
		return 2 if e == 9 else int(WHO[n][2]) + e

	func rect(k: int) -> Rect2:
		return Rect2(area.position + Vector2(456, 92 + k * 104), Vector2(392, 88))

	func step(dt: float) -> void:
		if ended or show_ <= 0.0: return
		show_ -= dt
		if show_ > 0.0: return
		for k in 2: got[k].append(on(k)[0])
		n += 1
		at_ = [0, 0]
		row = 0
		if n >= 3:
			n = 2
			o["tops"] = got[0]
			o["faces"] = got[1]
			show_ = 0.0
			end([0.2, 0.5, 0.8, 1.0][right], 0.1)
			return
		said = WHO[n][3]

	func _send() -> void:
		show_ = 2.6
		var e := eyes()
		if e == 2:
			right += 1
			said = ["Wanda: \"Two eyes. That's a customer.\"", "Wanda: \"I'd sell him a pie.\"", "Wanda: \"Who's that? He looks NORMAL.\""][n]
			Sound.play("chime")
		else:
			said = {0: "Wanda: \"He's got no eyes, sugar.\"  Norb: \"He's SHY.\"", 1: "Wanda: \"One eye?\"  Norb: \"He's WINKING.\"", 3: "Wanda: \"Three eyes?\"  Norb: \"He's READING.\"", 4: "Wanda: \"FOUR?\"  Norb: \"He's an OPTICIAN.\""}.get(e, "Wanda: \"...Sure.\"")
			Sound.play("bonk", -6.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8: return
		if show_ > 0.0:
			if Mini.pressed(e) and show_ < 2.0:
				show_ = 0.01
				get_viewport().set_input_as_handled()
			return
		if e.is_action_pressed("g_up"): row = maxi(0, row - 1)
		elif e.is_action_pressed("g_down"): row = mini(2, row + 1)
		elif e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
			if row < 2: at_[row] = wrapi(at_[row] + (1 if e.is_action_pressed("g_right") else -1), 0, left(row).size())
		elif Mini.pressed(e):
			if e is InputEventMouseButton:
				var hit := -1
				for k in 3: if rect(k).has_point(mouse_at(e)): hit = k
				if hit < 0: return
				row = hit
				if hit < 2: at_[hit] = wrapi(at_[hit] + (-1 if mouse_at(e).x < rect(hit).position.x + 60 else 1), 0, left(hit).size())
				else: _send()
			elif row < 2: row += 1
			else: _send()
			Sound.play("tick", -8.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("A PERSON HAS TWO EYES", "Up and down, left and right, and %s. There's only ONE of everything." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(414, 360))
		draw_rect(r, Color("7a2f34")); draw_rect(Rect2(r.position + Vector2(0, 268), Vector2(414, 92)), Color("d8d0c0")) # the booth
		for i in 5: draw_line(r.position + Vector2(46 + i * 80, 0), r.position + Vector2(46 + i * 80, 268), Color("6a262c"), 4)
		var q: Array = WHO[n]
		var skin := Color(q[1])
		var p := r.position + Vector2(207, 166 + sin(t * 2.2) * 3.0)
		CoverGames.hump(self, p + Vector2(0, 186), 124, r.end.y, [Color("7a5a8a"), Color("5a6a4a"), Color("8a6a4a")][n])
		draw_circle(p, 78, skin); draw_circle(p + Vector2(0, 34), 56, skin)
		var f: String = on(1)[0]
		var where: Array = [[0.0], [-32.0, 32.0], [-50.0, 0.0, 50.0]][int(q[2]) - 1]
		for i in where.size():
			var a := p + Vector2(where[i], -8)
			draw_circle(a, 26 if q[2] == 1 else 21, Color.WHITE); draw_circle(a + Vector2(sin(t * 0.9) * 6.0, 0), 9, Color.BLACK)
		match f:
			"patch":
				var a := p + Vector2(where[-1], -8)
				draw_line(p + Vector2(-74, -40), p + Vector2(76, 10), Color("1a1a20"), 5); draw_circle(a, 27, Color("1a1a20"))
			"button":
				var a := p + Vector2(where[-1] + 56 if q[2] == 1 else where[-1] - (32 if q[2] == 2 else 25), -8 if q[2] == 1 else -44)
				draw_circle(a, 21, Color("f0ece0")); draw_arc(a, 16, 0, TAU, 20, Color("8a8070"), 3)
				for k in 4: draw_circle(a + Vector2.from_angle(k * PI / 2 + 0.78) * 6, 3, Color("3a3430"))
			"shades":
				for sx: float in [-1.0, 1.0]: draw_rect(Rect2(p + Vector2(sx * 38 - 36, -34), Vector2(72, 50)), Color("16161c")); draw_line(p + Vector2(sx * 38 - 24, -24), p + Vector2(sx * 38 - 4, -24), Color(1, 1, 1, 0.5), 5)
			"tache":
				for sx: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([p + Vector2(0, 34), p + Vector2(sx * 34, 30), p + Vector2(sx * 60, 48), p + Vector2(sx * 26, 56), p + Vector2(0, 48)]), Color("4a3020"))
		draw_arc(p + Vector2(0, 56), 18, 0.3, PI - 0.3, 10, Color("3a2030"), 5)
		match on(0)[0]:
			"wig":
				for i in 9: draw_circle(p + Vector2(-88 + i * 22, -64 - sin(i / 8.0 * PI) * 34), 24, Color("d8b04a"))
				for sx: float in [-1.0, 1.0]: for i in 4: draw_circle(p + Vector2(sx * (94 - i * 2), -34 + i * 28), 19, Color("d8b04a"))
			"bowler": draw_circle(p + Vector2(0, -80), 58, Color("26242c")); draw_rect(Rect2(p + Vector2(-60, -80), Vector2(120, 26)), Color("26242c")); draw_rect(Rect2(p + Vector2(-90, -60), Vector2(180, 14)), Color("3a3842"))
			"straw": draw_rect(Rect2(p + Vector2(-54, -118), Vector2(108, 62)), Color("e0c078")); draw_rect(Rect2(p + Vector2(-54, -78), Vector2(108, 16)), Color("c84a42")); draw_rect(Rect2(p + Vector2(-108, -64), Vector2(216, 14)), Color("e8cc88"))
		for k in 3:
			var b := rect(k)
			var here := row == k and show_ <= 0.0
			draw_rect(b, Color("3a5a4a") if here else Color("22262a")); draw_rect(b, UI.GREEN if here else UI.LINE, false, 3)
			if k < 2:
				text(b.position + Vector2(16, 30), ["ON TOP", "ON THE FACE"][k], 18, UI.DIM, Kit.bold); middle(b.get_center() + Vector2(0, 26), on(k)[1], 28, UI.TEXT, Kit.bold)
				if left(k).size() > 1: middle(Vector2(b.position.x + 24, b.get_center().y + 26), "<", 30, UI.AMBER, Kit.bold); middle(Vector2(b.end.x - 24, b.get_center().y + 26), ">", 30, UI.AMBER, Kit.bold)
			else: middle(b.get_center() + Vector2(0, 11), "THAT'S A PERSON", 30, UI.AMBER, Kit.bold)
		text(area.position + Vector2(700, 40), "%d of 3" % (n + 1), 22, UI.TEXT, Kit.bold)
		middle(Vector2(area.get_center().x, area.position.y + 452), said, 23, UI.AMBER if show_ > 0.0 and eyes() == 2 else UI.TEXT, Kit.bold)

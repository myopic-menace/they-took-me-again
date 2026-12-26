class_name CoverGames
extends RefCounted
## Small games for the TV chapters: sitting still for the makeup (tv.gd), and three of the jobs in cover.gd: getting the key off a man
## who's asleep, keeping a saucer on the ground while it's dressed up as something else, and making three visitors look like people.
## And two for other nights: breaking a cookie in half (story.gd), and putting up a banner (mom.gd).


static func play(which: String) -> Mini:
	match which:
		"still": return Still.new()
		"key": return Key.new()
		"coats": return Coats.new()
		"cookie": return Cookie.new()
		"banner": return Banner.new()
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
static func him(m: Mini, p: Vector2, floor_: float, red := 0.0, o := {}) -> void:
	Dolls.bust(m, Dolls.him_flushed(Color("e87a64"), red), p, 66.0, {"clip": Rect2(p + Vector2(-260, -240), Vector2(520, 240 + floor_ - p.y))}.merged(o))


# ================================================================ don't touch anything

class Still extends Mini:
	## Hold still. There's nothing to press. Everything that happens is trying to get him to press something.
	const LONG := 21.0
	const HAPPENS := [
		[1.6, 3.2, "powder", "She's going in with the powder."],
		[5.0, 2.8, "button", "What does THIS do?"],
		[8.2, 3.6, "fly", "There's a fly. It's on the nose. It's MOVING IN."],
		[12.2, 3.2, "comb", "She's got a comb. Nobody's combed it since 2009."],
		[15.8, 4.2, "say", "\"Nice FEDORA, honey.\""]]
	const FLINCH := ["\"You moved.\"", "\"You moved again.\"", "\"Honey, that's your EYEBROW now.\"", "\"I'll just do the other side to match.\"", "\"...We'll put you further back.\""]
	var moved := 0
	var jolt := 0.0
	var said := "\"Hold still, honey. Don't touch anything.\""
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
			said = "\"All done, honey. You can blink.\"" if moved == 0 else "\"There. That's... there.\""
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

	var room: Scenery
	var things := {}

	func _dressing() -> void:
		room = Scenery.new(self, Vector2(840, 360), 330, {"tilt": 12.0, "dim": 0.85})
		room.wall(Color("8a6a78"), 8, Color("4a3a40")).ground(Color("6a4a4a"), 4)
		room.panel(Rect2(178, -6, 484, 360), Color("b88a4a"), 0, 0.08).panel(Rect2(210, 14, 420, 340), Color("a8c4cc"), 0, 0.1, 0.05)
		for i in 7: for x: float in [194.0, 646.0]: room.m.ball(room.wall_at(x, 34 + i * 48, 0.16), Vector3.ONE * 0.15, Color("fff0b8"), 0, 1.4)
		room.panel(Rect2(30, 190, 130, 8), Color("a87848"), 1, 0.4)
		for i in 5: room.m.cyl(room.wall_at(46 + i * 24, 189, 0.2), 0.08, 0.07, 0.2 + (i % 3) * 0.08, [Color("d85a8a"), Color("f0c8d0"), Color("6a9ab0"), Color("e8d8a0"), Color("8a6ab0")][i])
		room.prop("coatrack", 770, 346)
		things.puff = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(-0.5, 0.86, 0), Vector3(0.38, 0.36, 0.3), Color("f0c8d0"), 15).bar(Vector3(-0.3, 0.7, 0), Vector3(0.6, 0.2, 0), 0.07, Color("8a5a3a"), 1).done()), Vector2(150, 110))
		var b := Kit.Mesher.new().box(Vector3(0, 0.08, 0), Vector3(0.72, 0.14, 0.08), Color("d85a8a"))
		for i in 9: b.box(Vector3(-0.32 + i * 0.08, 0.26, 0), Vector3(0.04, 0.26, 0.06), Color("d85a8a"))
		things.comb = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 70))
		things.button = Scenery.alone(self, Kit.show(Kit.Mesher.new().soft(Vector3(0, 0.3, 0), Vector3(1.7, 0.6, 1.0), 0.06, Color("4a505c")).cyl(Vector3(0, 0.6, 0), 0.46, 0.46, 0.08, Color("d8c040"), 0, 0, 24).cyl(Vector3(0, 0.66, 0), 0.38, 0.36, 0.2, Color("ff4a3a"), 0, 0.35, 24).done()), Vector2(170, 120), {"tilt": 40.0})

	func _draw() -> void:
		frame("HOLD STILL", "Don't press %s. Don't press anything." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		if room == null: _dressing()
		room.show(self, r.position)
		var q := now()
		var kind: String = q[2] if not q.is_empty() else ""
		var k: float = clampf((t - q[0]) / q[1], 0.0, 1.0) if not q.is_empty() else 0.0
		var p := r.position + Vector2(420, 176) + Vector2(sin(t * 60.0) * 14.0, 0) * jolt
		var to := Vector2.ZERO # where he's looking
		match kind:
			"fly": to = Vector2(0.4 * (1.0 - k), 0.12 * k)
			"button": to = Vector2(0.45, 0.2)
			"comb": to = Vector2(0, 0.3)
			"say": to = Vector2(-0.45, 0)
		CoverGames.him(self, p, r.end.y, k * 0.7 if kind == "say" else 0.0, {"gaze": to, "lids": 0.1 if jolt > 0.9 else -1.0, "gape": 0.6 if jolt > 0.0 else 0.0})
		if kind == "powder" or puffs.size() > 0:
			for u: Array in puffs: draw_circle(p + Vector2(u[0], u[1] - u[2] * 30.0), 12 + u[2] * 20, Color(1, 0.92, 0.9, 0.7 * (1.0 - u[2])))
		match kind:
			"powder":
				var at := p + Vector2(92 + sin(t * 9.0) * 36.0, 10 + cos(t * 7.0) * 40.0)
				things.puff.stand(self, at + Vector2(38, 44))
			"fly":
				var at := p + Vector2(lerpf(180, 0, minf(1.0, k * 1.5)) + sin(t * 13.0) * 26.0 * (1.0 - k), lerpf(-90, 8, minf(1.0, k * 1.5)) + cos(t * 17.0) * 18.0 * (1.0 - k))
				draw_circle(at, 6, Color("20202a"))
				for sx: float in [-1.0, 1.0]: draw_circle(at + Vector2(sx * 7, -5 - absf(sin(t * 50.0)) * 3), 5, Color(0.9, 0.95, 1.0, 0.75))
			"comb":
				var at := p + Vector2(-36 + fmod(t * 60.0, 72.0), 66)
				things.comb.stand(self, at + Vector2(0, 12))
			"button":
				var at := r.position + Vector2(736, 220) # it's been put there on purpose
				things.button.stand(self, at + Vector2(0, 74))
				middle(at + Vector2(0, 62), "PRESS", 18, Color.WHITE, Kit.bold)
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
				Sound.play("sleep", -8.0)
				_say("...There he goes. HAAAAH.")
		else:
			var was := phase
			phase += dt * (1.55 + up * 0.5)
			if stops < 2 and up > [0.3, 0.68][stops] and fmod(was, TAU) < PI and fmod(phase, TAU) >= PI: # right at the top of one
				stops += 1
				stop = 2.2 if stops == 1 else 3.2
				_say("He's stopped. Hold it. HOLD it.", stop)
			elif fmod(was, TAU) > fmod(phase, TAU): Sound.play("sleep", -14.0)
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
			_say(["Mike: \"Mmf. ...Tambourine.\"", "Mike: \"...Wrong key.\"", "Mike: \"...Come in on the four.\""][(jingles - 1) % 3], 2.0)
		if up >= 1.0 or t > 55.0:
			_say("Got it. He's smiling." if up >= 1.0 else "He's rolled over. He's... HANDED it to me.", 9.0)
			Sound.play("win")
			end(clampf(1.0 - jingles * 0.2, 0.0, 1.0), 1.2)

	var night: Scenery
	var arm: Scenery # mine, and it's in front of him
	var reach: Node3D
	var sleeve: Node3D

	func _night() -> void:
		night = Scenery.new(self, Vector2(840, 360), 262, {"sky": Color("141a30"), "night": true, "dim": 0.6})
		night.ground(Color("4a5446"), 6, 1.0)
		for i in 30: night.m.box(night.far_at(5 + Looker.speck(i).x * 830.0, 8 + Looker.speck(i).y * 150.0, 7.0), Vector3.ONE * (0.03 + i % 2 * 0.015), Color("fffce0"), 0, 0.9)
		for i in 9: night.prop("pine" if i % 2 else "bush", 30 + i * 104, 252, {"s": 0.5 + (i * 3 % 4) * 0.06} if i % 2 else {}, i * 50.0, 1.0 if i % 2 else 1.5)
		var at := night.over(311, 262, 316) # the bench he's on
		for i in 3: night.m.box(at + Vector3(0, 0, -0.2 + i * 0.24), Vector3(5.75, 0.1, 0.2), Color("9a7850"), 1)
		night.m.box(at + Vector3(0, -0.17, 0.36), Vector3(5.75, 0.24, 0.05), Color("8a6a46"), 1)
		for x: float in [-2.4, 2.4]: night.m.box(at + Vector3(x, -0.4, 0.2), Vector3(0.28, 0.7, 0.3), Color("6a5238"), 1)
		arm = Scenery.new(self, Vector2(840, 360), 360, {"clear": true, "tilt": 0.0, "dim": 0.85})
		var skin := Color("ecc4aa")
		var gold := Color("ffd86a")
		var h := Kit.Mesher.new().soft(Vector3(0.05, 0.03, 0), Vector3(0.36, 0.34, 0.24), 0.11, skin).bar(Vector3(0.0, -0.02, 0.1), Vector3(-0.05, -0.2, 0.08), 0.055, skin, 0, 0, 7, 0.045).bar(Vector3(0.13, -0.02, 0.08), Vector3(0.04, -0.2, 0.1), 0.055, skin, 0, 0, 7, 0.045)
		for i in 10: h.bar(Vector3(cos(i * TAU / 10) * 0.12, -0.3 + sin(i * TAU / 10) * 0.12, 0), Vector3(cos((i + 1) * TAU / 10) * 0.12, -0.3 + sin((i + 1) * TAU / 10) * 0.12, 0), 0.032, gold, 0, 0.25, 5)
		h.bar(Vector3(0, -0.42, 0), Vector3(0, -0.8, 0), 0.036, gold, 0, 0.25, 6).box(Vector3(0.08, -0.74, 0), Vector3(0.14, 0.06, 0.05), gold, 0, 0.25).box(Vector3(0.07, -0.62, 0), Vector3(0.11, 0.06, 0.05), gold, 0, 0.25)
		reach = arm.put(Kit.show(h.done()), Vector3.ZERO)
		sleeve = Kit.show(Kit.Mesher.new().bar(Vector3(0.1, 0, 0), Vector3(1.0, 0, 0), 0.1, skin, 0, 0, 10, 0.12).bar(Vector3(0.95, 0, 0), Vector3(9.0, 0, 0), 0.22, Color("3a3a42"), 15, 0, 10).done())
		reach.add_child(sleeve)

	func _draw() -> void:
		frame("BREATHE WHEN HE BREATHES", "Hold %s to breathe in. Let go to breathe out." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		if night == null: _night()
		night.show(self, r.position)
		var b := r.position + Vector2(316, 214) # flat on his back, and up and down he goes
		var full := 34.0 + him_ * 34.0
		var h := b + Vector2(-132, 2)
		draw_set_transform(b + Vector2(0, 38), 0.0, Vector2(1.0, 0.86 + him_ * 0.3))
		Dolls.draw(self, "Boom Mike", Vector2(196, -6), 2.35, {"turn": 90.0, "tip": -PI / 2, "lids": 0.0, "walk": 0.0, "gape": 0.8 if stop > 0.0 or jingles > 0 else him_ * 0.5})
		draw_set_transform(Vector2.ZERO)
		if stop <= 0.0:
			for i in 3: middle(h + Vector2(-26 - i * 22 - him_ * 10, -44 - i * 24), "Z", 20 + i * 7, Color(1, 1, 1, 0.8 - i * 0.2), Kit.title)
		var key := b + Vector2(76, 8 - full * 0.5) + Vector2(sin(t * 60.0) * 4.0 * loud, 0).lerp(Vector2.ZERO, 0.0) # off the belt, and away
		key = key.lerp(r.position + Vector2(560, 66), up) + Vector2(sin(t * 60.0) * 6.0 * loud, 0)
		var from := r.position + Vector2(660, 14)
		reach.position = arm.wall_at(key.x - r.position.x, key.y - r.position.y, 1.0) + Vector3(0, Scenery.HIGH, 0)
		sleeve.rotation.z = -(from - key).angle()
		arm.again()
		arm.show(self, r.position)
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
	const DO := [["Rocks. More rocks.", "Hose. On. Not THAT much.", "A cherub. From my mother's bathroom."], ["Pump. Pump. PUMP.", "Four towers. One's only a HALF tower.", "Shoes off. There's a sign."], ["Every bedspread in the motel.", "Pin the brim. It's a NARROW brim.", "The band. It's Mrs. Hendershot's curtains."]]
	const TIPS := ["It BEEPED! Get it down, get it DOWN!", "Glorna: \"It does that, dear. It's happy.\"", "That's a rock through a windshield. It's Dale's.", "Nobody look up."]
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

	var street: Scenery
	var ship: Node3D
	var blink: Array[Node3D] = [] # the hazards, on and off
	var parts: Array[Node3D] = [] # what it's got up as, so far

	func _street() -> void:
		street = Scenery.new(self, Vector2(840, 360), 250, {"sky": Color("1c2444"), "night": true, "dim": 0.9})
		street.ground(Color("5c5c62"), 7)
		street.m.box(street.floor_at(420, 254) + Vector3(0, 0.05, 0), Vector3(11.8, 0.14, 0.7), Color("a8a49c"), 13)
		for i in 8: street.m.box(street.floor_at(50 + i * 108, 326) + Vector3(0, 0.005, 0), Vector3(0.8, 0.02, 0.24), Color("e8c84a")) # it's on a yellow line
		for i in 26: street.m.box(street.far_at(Looker.speck(i).x * 840, 8 + Looker.speck(i).y * 120, 8.0), Vector3.ONE * 0.035, Color.WHITE, 0, 0.9)
		for i in 7: # the shops, shut
			var wide := 1.55 + (i * 3 % 4) * 0.08
			var tall := 1.7 + (i * 5 % 4) * 0.28
			var at := street.floor_at(60 + i * 122, 250) + Vector3(0, 0, -1.0)
			street.m.box(at + Vector3(0, tall / 2.0, 0), Vector3(wide, tall, 0.8), [Color("6a4a4a"), Color("4a5a6a"), Color("6a6450")][i % 3], 2)
			street.m.box(at + Vector3(0, 0.62, 0.41), Vector3(wide * 0.7, 0.62, 0.02), Color("2a3448") if i % 3 else Color("e8c078"), 0, 0.0 if i % 3 else 0.4).box(at + Vector3(0, 1.1, 0.5), Vector3(wide * 0.86, 0.1, 0.3), [Color("a84a40"), Color("4a8a6a"), Color("c8a050")][i % 3], 15)
		var b := Kit.Mesher.new().cyl(Vector3(0, -0.48, 0), 1.6, 3.07, 0.46, Color("9aa2ae"), 10, 0, 28).cyl(Vector3(0, -0.02, 0), 3.07, 1.6, 0.46, Color("b8c0ca"), 10, 0, 28)
		b.ball(Vector3(0, 0.42, 0), Vector3(1.0, 0.86, 1.0), Color("8ad8d0"), 0, 0.25, 7, 20)
		ship = street.put(Kit.show(b.done()), Vector3.ZERO)
		for q: Array in [["ffb84a", 1.8], ["6a4a20", 0.0]]:
			var l := Kit.Mesher.new()
			for i in 14: l.ball(Vector3(cos(i * TAU / 14) * 2.98, -0.02, sin(i * TAU / 14) * 2.98), Vector3.ONE * 0.13, Color(q[0]), 0, q[1])
			blink.append(Kit.show(l.done()))
			ship.add_child(blink[-1])
		for i in 3:
			parts.append(Kit.show(_part(i).done()))
			ship.add_child(parts[-1])
		if what == 1: parts[2].add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(0, 0.0, 3.34)), "SHOES OFF", 0.32, Color("c8283a")))

	## The rim's about three meters out, and its top's at half a meter. It's got to go round all of that.
	func _part(i: int) -> Kit.Mesher:
		var b := Kit.Mesher.new()
		var ice := Color("fff0f4")
		match [what, i]:
			[0, 0]: for k in 22: b.ball(Vector3(cos(k * TAU / 22) * 2.9, -0.3 + (k % 3) * 0.1, sin(k * TAU / 22) * 2.9), Vector3(0.44, 0.34 + (k % 2) * 0.08, 0.4), Color("8a8478").darkened((k % 3) * 0.08), 13)
			[0, 1]: for k in 10: # water, going up and coming down
				var out := Vector3(cos(k * TAU / 10), 0, sin(k * TAU / 10))
				for j in 7: b.bar(out * (j * 0.22) + Vector3(0, 1.2 + sin(j / 7.0 * PI) * 0.75, 0), out * ((j + 1) * 0.22) + Vector3(0, 1.2 + sin((j + 1) / 7.0 * PI) * 0.75, 0), 0.05, Color("a8dcf0"), 0, 0.5, 5)
			[0, 2]: b.cyl(Vector3(0, 1.2, 0), 0.24, 0.13, 0.5, ice).ball(Vector3(0, 1.86, 0), Vector3(0.19, 0.22, 0.19), ice).ball(Vector3(-0.24, 1.55, -0.08), Vector3(0.13, 0.24, 0.08), ice).ball(Vector3(0.24, 1.55, -0.08), Vector3(0.13, 0.24, 0.08), ice)
			[1, 0]:
				b.cyl(Vector3(0, -0.55, 0), 2.9, 2.9, 1.15, Color("e86a9a"), 15, 0, 28).cyl(Vector3(0, 0.6, 0), 2.6, 2.6, 0.04, Color("d85a8a"), 0, 0, 28)
				for k in 20: b.ball(Vector3(cos(k * TAU / 20) * 2.75, 0.62, sin(k * TAU / 20) * 2.75), Vector3(0.46, 0.3, 0.4), Color("f084ac"))
				b.ball(Vector3(0, 0.5, 0), Vector3(1.05, 0.9, 1.05), Color("d85a8a"))
			[1, 1]: for k in 4:
				var q := Vector3([-2.5, -0.9, 0.9, 2.5][k], 0, [0.9, 2.3, 2.3, 0.9][k])
				b.cyl(q + Vector3(0, 0.5, 0), 0.3, 0.3, 1.25, Color("ffd85a"), 15, 0, 12).ball(q + Vector3(0, 1.8, 0), Vector3.ONE * 0.33, Color("5ab8e8"))
			[1, 2]: b.box(Vector3(0, 0.0, 3.3), Vector3(1.8, 0.62, 0.05), Color("f4f0e6"))
			[2, 0]:
				b.soft(Vector3(0, 0.5, 0), Vector3(2.4, 1.9, 1.9), 0.3, Color("3a3440"), 15)
				for x: float in [-0.55, 0.55]: b.ball(Vector3(x, 1.4, 0), Vector3(0.62, 0.42, 0.7), Color("3a3440"))
			[2, 1]:
				b.cyl(Vector3(0, -0.3, 0), 3.2, 3.25, 0.5, Color("453e4c"), 15, 0, 28).cyl(Vector3(0, 0.2, 0), 3.25, 1.2, 0.34, Color("4a4256"), 15, 0, 28)
			[2, 2]:
				b.box(Vector3(0, 0.62, 0), Vector3(2.46, 0.42, 1.96), Color("d8a0b0"), 15)
				for k in 7: b.ball(Vector3(-1.05 + k * 0.35, 0.62, 0.98), Vector3(0.11, 0.11, 0.05), Color("f0e8c8"))
		return b

	func _draw() -> void:
		frame("IT'S JUST " + NAMES[what], "Left and right to lean on the ropes. Keep it level.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		if street == null: _street()
		var a := lean * 0.42
		var c := r.position + Vector2(420, 178 - absf(lean) * 14.0 + sin(t * 2.0) * 4.0)
		var n := int(done_ * 3.0) if done_ < 1.0 else 3
		ship.position = street.wall_at(c.x - r.position.x, c.y - r.position.y, 2.0) + Vector3(0, Scenery.HIGH, 0)
		ship.rotation.z = -a
		var on_now := fmod(t * 2.0, 1.0) < 0.5 or jolt > 0.0
		blink[0].visible = on_now
		blink[1].visible = not on_now
		for i in 3: parts[i].visible = i < n
		street.again()
		street.show(self, r.position)
		for sx: float in [-1.0, 1.0]: # who's on the ropes
			var foot := r.position + Vector2(420 + sx * 330, 286)
			var on := signf(lean) != 0.0 and (Input.is_action_pressed("g_right") or mouse > 0 if sx > 0.0 else Input.is_action_pressed("g_left") or mouse < 0)
			draw_line(c + Vector2(sx * 210, 10).rotated(a), foot + Vector2(-sx * 14, -22), Color("d8c08a"), 5)
			Dolls.draw(self, "Norb" if sx < 0.0 else "Sheriff Buckley", foot + Vector2(sx * (8 if on else 0), 42), 0.95, {"face": -sx, "walk": 0.0, "bend": Vector3(-0.3 if on else 0.0, 0, 0), "left" if sx > 0.0 else "right": foot + Vector2(-sx * 14, -22)})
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
			said = ["Wanda: \"Two eyes. That's a customer.\"", "Wanda: \"I'd sell him a pie.\"", "Wanda: \"Who's that? He looks normal.\""][n]
			Sound.play("chime")
		else:
			said = {0: "Wanda: \"He's got no eyes, sugar.\"  Norb: \"He's shy.\"", 1: "Wanda: \"One eye?\"  Norb: \"He's winking.\"", 3: "Wanda: \"Three eyes?\"  Norb: \"He's reading.\"", 4: "Wanda: \"FOUR?\"  Norb: \"He's an OPTICIAN.\""}.get(e, "Wanda: \"...Sure.\"")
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

	var booth: Scenery

	func _draw() -> void:
		frame("A PERSON HAS TWO EYES", "Pick one, then %s. There's only ONE of everything." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(414, 360))
		if booth == null:
			booth = Scenery.new(self, Vector2(414, 360), 330, {"dim": 0.85})
			booth.wall(Color("6a2428"))
			for i in 7: booth.m.soft(booth.wall_at(15 + i * 64, 150, 0.1), Vector3(0.86, 4.3, 0.34), 0.13, Color("a03a40"), 15)
			booth.m.box(booth.wall_at(207, 268, 0.5) + Vector3(0, -0.8, 0), Vector3(6.0, 1.6, 1.0), Color("d8d0c0"), 13)
		booth.show(self, r.position)
		var q: Array = WHO[n]
		var skin := Color(q[1])
		var p := r.position + Vector2(207, 166 + sin(t * 2.2) * 3.0)
		var f: String = on(1)[0]
		var hat: String = on(0)[0] # their eyes come in under it
		Dolls.bust(self, Cast.look(q[0]).merged({"hat": hat}, true), p, 56.0, {"gaze": Vector2(sin(t * 0.9) * 0.12, 0), "clip": r})
		var where: Array = [[0.0], [-40.0, 40.0], [-94.0, 0.0, 94.0]][int(q[2]) - 1]
		match f:
			"patch":
				var a := p + Vector2(where[-1], 12)
				draw_line(p + Vector2(-62, -26), a, Color("1a1a20"), 5); draw_circle(a, 33, Color("1a1a20"))
			"button":
				var a := p + Vector2(where[-1] + (62 if q[2] == 1 else 0 if q[2] == 2 else -46), 14)
				draw_circle(a, 24, Color("f0ece0")); draw_arc(a, 18, 0, TAU, 20, Color("8a8070"), 3)
				for k in 4: draw_circle(a + Vector2.from_angle(k * PI / 2 + 0.78) * 7, 3.5, Color("3a3430"))
			"shades":
				for sx: float in [-1.0, 1.0]: draw_rect(Rect2(p + Vector2(sx * 42 - 40, -18), Vector2(80, 58)), Color("16161c")); draw_line(p + Vector2(sx * 42 - 26, -8), p + Vector2(sx * 42 - 4, -8), Color(1, 1, 1, 0.5), 5)
			"tache":
				for sx: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([p + Vector2(0, 50), p + Vector2(sx * 34, 46), p + Vector2(sx * 60, 64), p + Vector2(sx * 26, 72), p + Vector2(0, 64)]), Color("4a3020"))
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


# ================================================================ a cookie
class Cookie extends Mini:
	## The last one there is, and it's for two. The crack goes down by itself. All he can do is keep it in the middle, and the ground's humming.
	const DOWN := 6.5
	const WORDS := ["Norb: \"Slowly. SLOWLY. It's from March.\"", "Mrs. Hendershot: \"You've got your mother's thumbs.\"", "Norb: \"Raisin. Raisin COMING UP.\"", "Mrs. Hendershot: \"Harold always took the small half. He thought I didn't know.\"", "Norb: \"...Don't anybody breathe.\""]
	var x := 0.0
	var v := 0.0
	var hum := 0.0
	var done_ := 0.0
	var way := PackedVector2Array()
	var off := 0.0 # how far it's been from the middle, all told
	var apart := 0.0
	var mouse := INF

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func _ready() -> void:
		super()
		x = 0.16 if randf() < 0.5 else -0.16

	func step(dt: float) -> void:
		if done_ >= 1.0:
			apart = minf(1.0, apart + dt * 1.6)
			return
		if ended or t < 1.0: return
		var pull := float(Input.is_action_pressed("g_right")) - float(Input.is_action_pressed("g_left"))
		if mouse != INF and pull == 0.0: pull = clampf((mouse - x) * 5.0, -1.0, 1.0)
		if fmod(t, 1.1) < dt: hum = randf_range(0.5, 1.0) * (-1.0 if randf() < 0.5 else 1.0) * Settings.by(0.7, 1.25)
		v = move_toward(v, pull * 0.95 + hum * 0.42, dt * 4.0)
		done_ = minf(1.0, done_ + dt / DOWN)
		var wide := 0.9 * sqrt(maxf(0.0, 1.0 - pow(done_ * 2.0 - 1.0, 2.0))) # it can't leave the cookie
		x = clampf(x + v * dt, -wide, wide)
		off += absf(x) * dt / DOWN
		way.append(Vector2(x, done_))
		if done_ >= 1.0:
			Sound.play("thud", -4.0, 1.5)
			Sound.play("win")
			end(_even(), 2.4)

	func _input(e: InputEvent) -> void:
		if e is InputEventMouse: mouse = (mouse_at(e).x - area.get_center().x) / 150.0 if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) or e is InputEventMouseButton and e.pressed else INF

	func _even() -> float: return clampf(1.15 - off * 2.6, 0.0, 1.0)

	## The right hand half, out of a hundred.
	func hers() -> int:
		var s := 0.0
		for q in way: s += q.x
		return clampi(50 - int(round(s / maxi(1, way.size()) * 60.0)), 5, 95)

	## Half of it, in one piece. A bite's gone from nowhere, but it's never been quite round.
	func half(c: Vector2, side: float) -> PackedVector2Array:
		var l := PackedVector2Array()
		for q in way.slice(3, -3): l.append(c + Vector2(q.x * 150.0, (q.y - 0.5) * 290.0))
		var from := (l[-1] - c).angle() # round the edge, from where it came out to where it went in
		var to := (l[0] - c).angle() + (0.0 if side > 0.0 else TAU)
		for i in range(1, 24):
			var a := lerpf(from, to, i / 24.0)
			l.append(c + Vector2.from_angle(a) * (150.0 + sin(a * 5.0) * 4.0))
		return l

	var cloth: Scenery
	var cookie: Scenery
	var raisin: Scenery
	var hands_: Array[Scenery] = []

	func _cloth() -> void: # the napkin it came out in
		cloth = Scenery.new(self, Vector2(840, 352), 0, {"tilt": 80.0, "dim": 0.8})
		cloth.ground(Color("6a4a34"), 1, 2.0)
		cloth.m.box(cloth.floor_at(420, 176) + Vector3(0, 0.01, 0), Vector3(8.4, 0.03, 4.3), Color("46527e"), 16)
		cookie = Scenery.new(self, Vector2(320, 320), 160, {"tilt": 0.0, "clear": true})
		cookie.m.ball(Vector3(0, 0, 0), Vector3(2.0, 2.0, 0.42), Color("b8834a"), 12, 0, 14, 36)
		for i in 70:
			var p := Vector2.from_angle(i * 2.399) * sqrt(i / 70.0) * 1.86
			cookie.m.ball(Vector3(p.x, p.y, 0.42 * sqrt(maxf(0.0, 1.0 - p.length_squared() / 4.0))), Vector3(0.11 + (i % 3) * 0.03, 0.08 + (i % 2) * 0.03, 0.05), [Color("d8b07a"), Color("a87038"), Color("c89a5c")][i % 3], 0, 0, 4, 7)
		for q in _bits(): cookie.m.ball(Vector3(q.x / 75.0, -q.y / 75.0, 0.42 * sqrt(maxf(0.0, 1.0 - (q / 150.0).length_squared()))), Vector3(0.13, 0.1, 0.07), Color("e0bc88"), 0, 0, 5, 8)
		raisin = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.2, 0), Vector3(0.22, 0.2, 0.14), Color("5a3048"), 12).ball(Vector3(-0.06, 0.27, 0.1), Vector3(0.08, 0.06, 0.05), Color("7a4a64")).done()), Vector2(130, 70))
		for q: Array in [["ecc4aa", "2b2a30"], ["e8c8b4", "a888c0"]]: # his, and hers
			var skin := Color(q[0])
			var b := Kit.Mesher.new().ball(Vector3(1.2, 1.26, 0), Vector3(0.5, 0.44, 0.3), skin, 0, 0, 9, 14).bar(Vector3(1.4, 1.5, 0.2), Vector3(1.86, 1.62, 0.24), 0.13, skin, 0, 0, 9, 0.11)
			for k in 3: b.bar(Vector3(1.36, 1.12 - k * 0.2, 0.12), Vector3(1.7, 1.14 - k * 0.22, 0.2), 0.115, skin, 0, 0, 8)
			b.bar(Vector3(0.95, 1.0, -0.05), Vector3(-1.2, -0.7, -0.1), 0.42, Color(q[1]), 15, 0, 12, 0.5)
			hands_.append(Scenery.alone(self, Kit.show(b.done()), Vector2(330, 200), {"tilt": 0.0}))

	func _draw() -> void:
		frame("THE LAST OATMEAL COOKIE", "Left and right to keep the crack down the middle.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 352))
		if cloth == null: _cloth()
		cloth.show(self, r.position)
		var j := Vector2(sin(t * 57.0), cos(t * 43.0)) * (1.6 if done_ < 1.0 else 0.0) # the ground
		var c := r.get_center() + j
		var open := smoothstep(0.0, 1.0, apart) * 74.0
		for side: float in [-1.0, 1.0]: # one hand each: his, and hers
			var h := c + Vector2(side * (166 + open), 40)
			draw_set_transform(h + Vector2(side * 14, 10), 0.0, Vector2(-side, 1.0))
			hands_[0 if side < 0.0 else 1].stand(self, Vector2(-86, 92), Rect2(), Color.WHITE)
			draw_set_transform(Vector2.ZERO)
		if done_ >= 1.0:
			for side: float in [-1.0, 1.0]:
				var o := c + Vector2(side * open, 0)
				var l := half(o, side)
				var uvs := PackedVector2Array()
				for q in l: uvs.append((q - o) / 320.0 + Vector2(0.5, 0.5))
				cookie.show(self, Vector2(-9000, 0)) # it has to be asked for, or there's no picture of it
				draw_polygon(l, PackedColorArray([Color.WHITE]), uvs, cookie.view.get_meta("pic"))
		else:
			draw_circle(c + Vector2(6, 9), 152, Color(0, 0, 0, 0.3))
			cookie.show(self, c - Vector2(160, 160))
			for i in 12: draw_line(c + Vector2(0, -140 + i * 24), c + Vector2(0, -130 + i * 24), Color(1, 1, 1, 0.45), 3)
			var l := PackedVector2Array()
			for q in way: l.append(c + Vector2(q.x * 150.0, (q.y - 0.5) * 290.0))
			if l.size() > 1: draw_polyline(l, Color("4a2c14"), 6)
			var tip := c + Vector2(x * 150.0, (done_ - 0.5) * 290.0)
			draw_circle(tip, 9 + sin(t * 9.0) * 2.0, UI.AMBER)
		var side_ := signf(0.0 - _at(0.62)) if done_ >= 1.0 else 0.0
		var rq := Vector2(side_ * open, 35) # the raisin. There's only one
		if done_ >= 1.0 and absf(_at(0.62)) < 0.1:
			for side: float in [-1.0, 1.0]: raisin.stand(self, c + Vector2(side * (open + 9), 47))
		else: raisin.stand(self, c + rq + Vector2(0, 15))
		var words: String = WORDS[mini(int(done_ * WORDS.size()), WORDS.size() - 1)]
		if done_ >= 1.0:
			words = "%d and %d. " % [hers(), 100 - hers()] + ("And half a RAISIN each." if absf(_at(0.62)) < 0.1 else "The raisin's hers. He didn't even look at it." if _even() > 0.6 else "He's giving her the BIG one.")
		middle(Vector2(area.get_center().x, area.position.y + 446), words, 23, UI.GREEN if done_ >= 1.0 else UI.AMBER, Kit.bold)

	func _bits() -> Array[Vector2]:
		return [Vector2(-90, -60), Vector2(-50, -100), Vector2(-104, 14), Vector2(-60, 66), Vector2(-30, 112), Vector2(-44, -20), Vector2(56, -92), Vector2(96, -40), Vector2(50, -30), Vector2(108, 36), Vector2(64, 84), Vector2(38, 30)]

	## Where the crack went, that far down.
	func _at(y: float) -> float:
		return 0.0 if way.is_empty() else way[clampi(int(y * way.size()), 0, way.size() - 1)].x


# ================================================================ a banner
class Banner extends Mini:
	## Five loose bits, and a stapler. They flap. Get under one, and press while it's flat to the wall. Nobody on this planet's ever seen two things joined.
	const SAYS := ["HAPPY", "HATCH", "DAY", "ZIB", "!"]
	const AWE := ["Vleem: \"What was that sound?\"", "Vleem 2: \"It's... it's still there. She let GO, and it's still there.\"", "Vleem 3: \"Fetch my mother. Fetch EVERYBODY's mother.\"", "Glorna: \"Kevin's crying. Kevin's a step.\"", "Vleem: \"Do me. Do my sleeve.\""]
	const OOPS := ["Barb: \"That was a thumb.\"", "Barb: \"That's the wall, hon. It's very WELL attached, now.\"", "Glorna: \"Was that one for practice, dear?\""]
	var x := 0.0
	var up: Array[bool] = [false, false, false, false, false]
	var slips := 0
	var bang := 0.0
	var said := "Barb: \"You just need to catch it when it's flat.\""

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func spot(i: int) -> float: return 100.0 + i * 160.0

	func n() -> int: return up.count(true)

	## How far it's off the wall: 0 is flat.
	func flap(i: int) -> float:
		return 0.0 if up[i] else maxf(0.0, sin(t * (2.1 + (i * 2 % 5) * 0.22) + i * 1.9) + minf(0.7, Settings.by(0.1, 0.5)) - clampf((t - 25.0) * 0.02, 0.0, 0.6)) / 1.5

	func step(dt: float) -> void:
		bang = maxf(0.0, bang - dt)
		if ended: return
		x = clampf(x + (float(Input.is_action_pressed("g_right")) - float(Input.is_action_pressed("g_left"))) * 430.0 * dt, 40.0, 800.0)

	func _staple() -> void:
		bang = 0.25
		for i in 5:
			if not up[i] and absf(spot(i) - x) < 62.0:
				if flap(i) < 0.12:
					up[i] = true
					said = AWE[n() - 1]
					Sound.play("slam", -4.0, 1.3)
					if n() >= 5:
						Sound.play("win")
						end(clampf(1.0 - slips * 0.12, 0.0, 1.0), 2.4)
					return
				break
		said = OOPS[slips % OOPS.size()]
		slips += 1
		Sound.play("bonk", -6.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or bang > 0.0: return
		if e is InputEventMouse: x = clampf(mouse_at(e).x - area.position.x - 20.0, 40.0, 800.0)
		if e.is_action_pressed("g_use") or Mini.pressed(e):
			_staple()
			get_viewport().set_input_as_handled()

	var room: Scenery
	var hand: Scenery # Barb's, with him in it
	var jaw: Node3D
	var shut := 0.0

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 352), 330, {"dim": 0.85})
		room.wall(Color("c0a4dc"), 8).ground(Color("8a7a9a"), 11)
		for i in 11: room.m.ball(room.wall_at(40 + i * 78, 28 + (i % 2) * 130), Vector3(0.24, 0.25, 0.07), Color("d8c0f0")) # it's a kitchen. They like a round thing
		for x: float in [70.0, 420.0, 770.0]: room.m.box(room.wall_at(x, 282, 0.2), Vector3(3.6, 1.0, 0.4), Color("9a80b8"), 1).box(room.wall_at(x, 238, 0.24), Vector3(3.7, 0.08, 0.5), Color("e8dcf0"))
		hand = Scenery.new(self, Vector2(120, 290), 290, {"clear": true, "tilt": 0.0})
		var skin := Color("ecb8a0")
		var b := Kit.Mesher.new().soft(hand.wall_at(60, 40), Vector3(0.86, 0.36, 0.3), 0.08, Color("c83a3a")).box(hand.wall_at(60, 55, 0.02), Vector3(0.88, 0.07, 0.32), Color("8a2424"))
		b.bar(hand.wall_at(60, 300), hand.wall_at(60, 112), 0.3, Color("d86a8a"), 15, 0, 12, 0.27).bar(hand.wall_at(60, 118), hand.wall_at(60, 80), 0.15, skin, 0, 0, 10).soft(hand.wall_at(60, 68), Vector3(0.44, 0.34, 0.34), 0.12, skin)
		for i in 4: b.bar(hand.wall_at(44 + i * 11, 68, 0.16), hand.wall_at(44 + i * 11, 46, 0.2), 0.065, skin, 0, 0, 7, 0.055)
		hand.put(Kit.show(b.done()), Vector3.ZERO)
		jaw = hand.put(Kit.show(Kit.Mesher.new().soft(Vector3(hand.wall_at(60, 0).x, 0, 0), Vector3(0.86, 0.12, 0.26), 0.05, Color("e8ecf0")).done()), Vector3.ZERO)

	func _draw() -> void:
		frame("ONE BANNER", "Left and right to move. Press %s when that bit's FLAT to the wall." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 352))
		if room == null: _room()
		room.show(self, r.position)
		for i in 5:
			var c := r.position + Vector2(spot(i), 112)
			var f := flap(i)
			var lift := Vector2(f * 14.0, -f * 40.0)
			if f > 0.02: draw_rect(Rect2(c + Vector2(-70, -44) + Vector2(f * 26, f * 30), Vector2(140, 88)), Color(0, 0, 0, 0.22)) # its shadow, further off the further out it is
			var l := PackedVector2Array([c + Vector2(-72, -44), c + Vector2(72, -44), c + Vector2(72, 44) + lift, c + Vector2(-72, 44) + lift])
			draw_colored_polygon(l, Color("fff4c8") if f < 0.12 or up[i] else Color("e8d8a0"))
			draw_polyline(l + PackedVector2Array([l[0]]), Color("7a5a8a"), 3)
			middle(c + Vector2(0, 14) + lift * 0.5, SAYS[i], 36, [Color("d84a6a"), Color("3a8a5a"), Color("3a6ab8"), Color("b8562a"), Color("8a3ab0")][i], Kit.bold)
			if up[i]: draw_rect(Rect2(c + Vector2(-13, 28), Vector2(26, 5)), Color("6a7480"))
			elif f < 0.12 and absf(spot(i) - x) < 62.0: draw_rect(Rect2(c + Vector2(-76, -48), Vector2(152, 96)), Color("3adc7a"), false, 5)
		var s := r.position + Vector2(x, 196 - bang * 90.0) # him. The Binder
		jaw.position.y = Scenery.HIGH + hand.wall_at(0, 25).y - bang * 0.22
		if bang > 0.0 or shut != bang: hand.again()
		shut = bang
		hand.show(self, s - Vector2(60, 24))
		draw_rect(Rect2(r.position + Vector2(0, r.size.y), Vector2(r.size.x, 116)), Color("121416")) # the rest of her's off the page
		for i in 3 + n() * 2: # and everybody who's come to see
			var q := r.position + Vector2(48 + (i * 5 % 13) * 62, 352)
			var h := 34.0 + (i * 7 % 4) * 9.0 + (absf(sin(t * 9.0 + i)) * 8.0 if bang > 0.0 or ended else 0.0)
			var skin := [Color("7ab88a"), Color("8a7ac8"), Color("6aa8c0")][i % 3] as Color
			Dolls.bust(self, Cast.look(["Vleem 3", "Vleem", "Vleem 2"][i % 3]).merged({"skin": skin.to_html(false)}, true), q + Vector2(0, -h + 8), 17.0, {"clip": r})
		middle(Vector2(area.get_center().x, area.position.y + 446), said, 23, Color("ff8a6a") if said in OOPS else UI.AMBER, Kit.bold)
		bar(area.position + Vector2(660, 26), 196, n() / 5.0, UI.GREEN)

class_name Fair
## The small games at the Harvest Fair: hats for gnomes, a great many tenders, and running away from a goose.


# ================================================================ hat a gnome
class Toss extends Mini:
	## Line it up, hold for power, let go. The gnomes don't want a hat.
	const HATS := 8
	var x := 0.0 # -1 to 1
	var power := 0.0
	var held := false
	var fly := -1.0 # 0 to 1 on its way
	var from := Vector2.ZERO
	var to := Vector2.ZERO
	var left := HATS
	var gnomes: Array = [] # [where across, which shelf, has a hat, ducking]
	var wanders := -1 # one of them won't stand still
	var said := "Hats are thrown from the wrist. I've got WRISTS."
	var said_t := 2.6
	var litter: Array = [] # where the ones that missed came down

	func matters() -> int: return 2

	func begin() -> void:
		var shelves := [0, 2, 1, 2, 0]
		shelves.shuffle()
		for i in 5: gnomes.append([-0.8 + i * 0.4, shelves[i], false, 0.0])
		wanders = randi() % 5

	func spot(gx: float, depth: float) -> Vector2: # depth 0 near, 1 far
		return Vector2(area.get_center().x + gx * lerpf(380.0, 250.0, depth), area.position.y + lerpf(400.0, 130.0, depth))

	func step(dt: float) -> void:
		if ended:
			return
		said_t -= dt
		for q: Array in gnomes:
			q[3] = maxf(0.0, q[3] - dt)
		if wanders >= 0 and not gnomes[wanders][2]: gnomes[wanders][0] = -0.8 + wanders * 0.4 + sin(t * Settings.by(0.7, 1.1)) * 0.13
		if fly >= 0.0:
			fly += dt * 1.5
			if fly >= 1.0:
				_land()
			return
		if left <= 0:
			return
		var s := Controls.stick().x
		x = clampf(x + s * dt * 1.3, -1, 1)
		if absf(s) < 0.1 and Input.get_last_mouse_velocity().length() > 5.0:
			x = clampf((get_local_mouse_position().x - area.get_center().x) / 330.0, -1, 1)
		var press := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if press and t > 0.4:
			held = true
			power = minf(1.0, power + dt * Settings.by(0.55, 0.75))
		elif held:
			held = false
			fly = 0.0
			left -= 1
			from = spot(x, -0.2)
			to = Vector2(x, power)
			power = 0.0
			Sound.play("whoosh", -8.0, 1.3)
			for q: Array in gnomes: # number three has quick knees
				if not q[2] and _near(q) and gnomes.filter(func(r: Array) -> bool: return r[2]).size() < 2 and randf() < Settings.by(0.15, 0.35):
					q[3] = 1.1

	func _near(q: Array) -> bool:
		return absf(q[0] - to.x) < 0.14 and absf(0.35 + q[1] * 0.25 - to.y) < 0.12

	func _land() -> void:
		fly = -1.0
		var hit := false
		for q: Array in gnomes:
			if not q[2] and _near(q):
				if q[3] > 0.0:
					say(Fresh.of(["He DUCKED! Did you SEE that?", "That gnome's got KNEES.", "Ref! REF! He MOVED!", "That gnome's been TRAINED.", "He's shorter than he was. He's CROUCHING."]))
					Sound.play("squeak")
				else:
					q[2] = true
					poof(spot(q[0], 0.35 + q[1] * 0.25) + Vector2(0, -80), "", UI.AMBER, 14, "star")
					say(Fresh.of(["HATTED.", "M'gnome.", "It suits him. It suits him SO much.", "He looks distinguished.", "Look at him. He's got a job interview.", "That's his now. I'm not asking for it back."]))
					Sound.play("item")
				hit = true
				break
		if not hit:
			if gnomes.any(func(q: Array) -> bool: return not q[2] and absf(q[0] - to.x) < 0.2 and absf(0.35 + q[1] * 0.25 - to.y) < 0.19): poof(spot(to.x, to.y) + Vector2(0, -60), "BY A BRIM", Color("ff8a7a"), 4)
			litter.append(to)
			say(Fresh.of(["That was a warm up.", "The wind. INDOORS. Suspicious.", "I've hatted a FISH.", "My wrist slipped. Both of them.", "I was aiming for that one. In SPIRIT.", "It curved. Hats do that. It's in the brim."]))
			Sound.play("bonk", -6.0)
		var n := gnomes.filter(func(q: Array) -> bool: return q[2]).size()
		if n == 5 or left <= 0:
			Sound.play("win" if n > 2 else "tick")
			end(n / 5.0, 1.8)

	func say(w: String) -> void:
		said = w
		said_t = 1.8

	static func gnome(c: Control, at: Vector2, k: float, i: int, hat: bool) -> void:
		var coat: Color = [Color("3a5a9a"), Color("3a7a5a"), Color("8a4a8a"), Color("a8703a"), Color("4a7a8a")][i % 5]
		c.draw_colored_polygon(PackedVector2Array([at + Vector2(-26, 0) * k, at + Vector2(26, 0) * k, at + Vector2(18, -46) * k, at + Vector2(-18, -46) * k]), coat)
		c.draw_rect(Rect2(at + Vector2(-25, -16) * k, Vector2(50, 7) * k), Color("2a2420"))
		c.draw_circle(at + Vector2(0, -56) * k, 17 * k, Color("e8b898"))
		c.draw_colored_polygon(PackedVector2Array([at + Vector2(-16, -52) * k, at + Vector2(16, -52) * k, at + Vector2(0, -18) * k]), Color("f0ece4"))
		c.draw_circle(at + Vector2(0, -53) * k, 5 * k, Color("e09080"))
		for x_: float in [-7.0, 7.0]: c.draw_circle(at + Vector2(x_, -60) * k, 2.4 * k, Color("1b1a1e"))
		if hat:
			fedora(c, at + Vector2(0, -68) * k, k)
		else:
			c.draw_colored_polygon(PackedVector2Array([at + Vector2(-17, -64) * k, at + Vector2(17, -64) * k, at + Vector2(5, -106) * k]), Color("c8382e"))

	static func fedora(c: Control, at: Vector2, k: float) -> void:
		c.draw_set_transform(at, 0.0, Vector2(1.0, 0.3))
		c.draw_circle(Vector2.ZERO, 34 * k, Color("2e2c34"))
		c.draw_set_transform(Vector2.ZERO)
		c.draw_colored_polygon(PackedVector2Array([at + Vector2(-20, 0) * k, at + Vector2(20, 0) * k, at + Vector2(16, -24) * k, at + Vector2(3, -20) * k, at + Vector2(-16, -25) * k]), Color("3a3842"))
		c.draw_rect(Rect2(at + Vector2(-20, -7) * k, Vector2(40, 7) * k), Color("8a2f36"))

	func _draw() -> void:
		frame("HAT A GNOME", "Aim left and right. Hold %s for power, and let go." % Controls.key("use"))
		if o.has("best"): text(area.position + Vector2(300, 40), "Best: %d of 5" % o.best, 24, UI.AMBER, Kit.bold)
		var a := area.position
		for i in 11: draw_rect(Rect2(a + Vector2(20 + i * 76.4, 56), Vector2(76.4, 420)), Color("3a2a2a") if i % 2 else Color("4a3632"))
		for d in [2, 1, 0]:
			var dep: float = 0.35 + d * 0.25
			var y := spot(0, dep).y
			draw_rect(Rect2(a.x + 40 + d * 30, y, 800 - d * 60, 14), Color("7a5a3a"))
			draw_rect(Rect2(a.x + 40 + d * 30, y + 14, 800 - d * 60, 30), Color("4a3626"))
			for i in 5:
				var q: Array = gnomes[i]
				if q[1] == d:
					var low := sin(minf(q[3], 0.5) * PI) * 46.0
					gnome(self, spot(q[0], dep) + Vector2(0, low), lerpf(1.15, 0.8, dep), i, q[2])
			draw_rect(Rect2(a.x + 40 + d * 30, y, 800 - d * 60, 14), Color("7a5a3a"))
			draw_rect(Rect2(a.x + 40 + d * 30, y + 14, 800 - d * 60, 30), Color("4a3626"))
		for q: Vector2 in litter: fedora(self, spot(q.x, q.y) + Vector2(0, 16), 0.55)
		var me := Vector2(area.get_center().x + x * 330.0, a.y + 470)
		if fly >= 0.0:
			var there := spot(to.x, to.y) + Vector2(0, -70)
			var at := Vector2(lerpf(me.x, there.x, fly), lerpf(me.y - 30, there.y, fly) - sin(fly * PI) * 110)
			draw_set_transform(at, sin(fly * 14.0) * 0.4)
			fedora(self, Vector2.ZERO, lerpf(1.6, 0.9, fly))
			draw_set_transform(Vector2.ZERO)
		elif left > 0:
			for i in 9: draw_circle(me + Vector2(0, -60 - i * 22), 2.5, Color(1, 1, 1, 0.35 - i * 0.03))
			fedora(self, me + Vector2(0, -14 + power * 16), 1.6)
			draw_circle(me + Vector2(34, 0 + power * 16), 14, Color("ecc4aa"))
			var b := Rect2(a + Vector2(836, 120), Vector2(24, 300))
			draw_rect(b, Color("16181a"))
			draw_rect(Rect2(b.position + Vector2(3, 297 - 294 * power), Vector2(18, 294 * power)), UI.AMBER)
			for i in 3: draw_rect(Rect2(b.position + Vector2(-8, 297 - 294 * (0.35 + i * 0.25)), Vector2(40, 3)), Color("8affc8"))
		for i in left: fedora(self, a + Vector2(60 + i * 44, 80), 0.5)
		if said_t > 0.0:
			draw_rect(Rect2(a + Vector2(20, 366), Vector2(816, 38)), Color(0, 0, 0, 0.6))
			middle(a + Vector2(440, 394), said, 26, UI.TEXT, Kit.bold)


# ================================================================ the eating contest
class Eat extends Mini:
	## Left, right, left, right to chew. Swallow in the green. Carl is not even sweating.
	var chew := 0.0
	var last := 0.0
	var eaten := 0
	var carl := 0.0
	var left := 28.0
	var stuck := 0.0
	var said := "Pace yourself, Norbert. Actually, DON'T."
	var said_t := 2.4
	var jaw := 0.0
	var arm := 0.0
	var running := 0 # swallowed just right, one after another

	var _go := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.6:
			return
		left -= dt
		said_t -= dt
		stuck = maxf(0.0, stuck - dt)
		jaw = maxf(0.0, jaw - dt * 6.0)
		arm = maxf(0.0, arm - dt * 3.0)
		carl += dt * 1.15
		var s := signf(Controls.stick().x) if absf(Controls.stick().x) > 0.5 else 0.0
		if s != 0.0 and s != last and stuck <= 0.0:
			last = s
			jaw = 1.0
			chew = minf(1.25, chew + Settings.by(0.2, 0.165))
			Sound.play("pick", -12.0, randf_range(0.9, 1.2))
		if left <= 0.0:
			Sound.play("win")
			say("TIME!")
			end(clampf(eaten / 16.0, 0.0, 1.0), 1.6)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		if stuck > 0.0:
			return
		if chew >= 0.6 and chew <= 0.95:
			eaten += 1
			running += 1
			poof(area.position + Vector2(290, 330), "%d IN A ROW" % running if running > 2 else "", UI.AMBER, 5 + mini(running, 6), "crumb")
			if running % 4 == 0: # he's got a rhythm, and the next one's half chewed already
				_go = 0.35
			say(["Next.", "GONE.", "I didn't even taste that one.", "My ancestors are WATCHING.", "This is what it's FOR."][eaten % 5])
			Sound.play("item", -8.0)
		elif chew < 0.6:
			stuck = 1.3
			running = 0
			say(Fresh.of(["It's SIDEWAYS.", "Hhhk. I'm fine. Hhhk.", "Too SOON."]))
			Sound.play("bonk")
		else:
			eaten += 1
			stuck = 0.5
			running = 0
			say("That was MOSTLY paste.")
			Sound.play("fizz", -8.0)
		chew = _go
		_go = 0.0
		last = 0.0
		arm = 1.0

	func say(w: String) -> void:
		said = w
		said_t = 1.4

	func _head(c: Vector2, norb: bool) -> void:
		var skin := Color("ecc4aa") if norb else Color("e4b49a")
		if norb and stuck > 0.6:
			skin = Color("c87a8a")
		var open := jaw * 14.0 if norb else 0.0
		draw_rect(Rect2(c + Vector2(-74, 74), Vector2(148, 90)), Color("46505c") if norb else Color("d8a0b0"))
		draw_circle(c, 70, skin)
		draw_circle(c + Vector2(-34, 26 + open * 0.5), 34 + jaw * 6, skin)
		draw_circle(c + Vector2(34, 26 + open * 0.5), 34 + (6 if norb else 0), skin)
		if norb:
			for i in 12: draw_circle(c + Vector2(-52 + i * 9.5, 62 + sin(i * 2.0) * 5 + open), 12, Color("6a4a2c"))
			for sx: float in [-1.0, 1.0]:
				draw_circle(c + Vector2(sx * 26, -10), 21, Color("20202a"))
				draw_circle(c + Vector2(sx * 26, -10), 17, Color("cfe4e8"))
				draw_circle(c + Vector2(sx * 26 + last * 4, -8), 6, Color("1b1a1e"))
			if not Worn.on(self, c + Vector2(0, -46), 170): Toss.fedora(self, c + Vector2(0, -46), 2.5)
			draw_colored_polygon(PackedVector2Array([c + Vector2(-44, 80), c + Vector2(44, 80), c + Vector2(30, 150), c + Vector2(-30, 150)]), Color("f4f0e6"))
			middle(c + Vector2(0, 122), "GOOD BIB", 15, Color("a83a32"), Kit.bold)
		else:
			for sx: float in [-1.0, 1.0]: draw_line(c + Vector2(sx * 26 - 10, -8), c + Vector2(sx * 26 + 10, -8), Color("3a3030"), 4)
			draw_circle(c + Vector2(0, -52), 48, Color("8a3a5a"))
			draw_rect(Rect2(c + Vector2(-58, -50), Vector2(116, 14)), Color("7a2a4a"))
		draw_rect(Rect2(c + Vector2(-18, 30), Vector2(36, 5 + open)), Color("5a2a2a"))

	func _draw() -> void:
		frame("SIXTY ONE TENDERS", "Left, right, left, right to chew. %s to swallow, in the green." % Controls.key("use"))
		if o.has("best"): text(area.position + Vector2(360, 40), "Best: %d" % o.best, 24, UI.AMBER, Kit.bold)
		var a := area.position
		for i in 11: draw_rect(Rect2(a + Vector2(20 + i * 76.4, 56), Vector2(76.4, 420)), Color("e0d4b8") if i % 2 else Color("b8453a"))
		draw_rect(Rect2(a + Vector2(20, 56), Vector2(840, 420)), Color(0.05, 0.03, 0.06, 0.55))
		_head(a + Vector2(290, 226), true)
		_head(a + Vector2(620, 226), false)
		draw_rect(Rect2(a + Vector2(20, 376), Vector2(840, 100)), Color("ece4d4"))
		for i in 21: draw_rect(Rect2(a + Vector2(20 + i * 40, 396), Vector2(20, 80)), Color("c84a40"))
		for q: Array in [[290.0, 16 - eaten], [620.0, 32 - int(carl)]]: # the plates
			draw_set_transform(a + Vector2(q[0], 384), 0, Vector2(1, 0.25))
			draw_circle(Vector2.ZERO, 110, Color("f8f6f0"))
			draw_set_transform(Vector2.ZERO)
			for i in clampi(q[1], 0, 16):
				var p := a + Vector2(q[0] - 66 + (i % 6) * 26 + (i / 6) * 12, 376 - (i / 6) * 15)
				draw_line(p, p + Vector2(20, -5), Color("d8983c").darkened((i % 3) * 0.07), 14)
		if arm > 0.0:
			var p := a + Vector2(290, 390 - sin(arm * PI) * 120)
			draw_line(p + Vector2(60, 60), p, Color("2b2a30"), 26)
			draw_circle(p, 15, Color("ecc4aa"))
			draw_line(p, p + Vector2(-18, -16), Color("d8983c"), 14)
		for i in 5: # the tablecloth in front of Carl is moving
			if sin(t * 5.0 + i * 1.7) > 0.72: draw_circle(a + Vector2(560 + i * 32, 472), 7, Color("3a3634"))
		var b := Rect2(a + Vector2(120, 88), Vector2(340, 26))
		draw_rect(b, Color("16181a"))
		draw_rect(Rect2(b.position + Vector2(340 * 0.6 / 1.25, 0), Vector2(340 * 0.35 / 1.25, 26)), Color("3a8a5a"))
		draw_rect(Rect2(b.position + Vector2(3, 5), Vector2(334 * chew / 1.25, 16)), UI.AMBER)
		text(a + Vector2(40, 108), "CHEW", 24, UI.TEXT, Kit.bold)
		for q: Array in [[290.0, 22 + eaten], [620.0, 30 + int(carl)]]:
			draw_rect(Rect2(a + Vector2(q[0] - 42, 394), Vector2(84, 40)), Color("16181a"))
			middle(a + Vector2(q[0], 427), str(q[1]), 36, UI.TEXT, Kit.title)
		text(a + Vector2(760, 108), "%d" % ceili(maxf(left, 0)), 40, UI.AMBER, Kit.title)
		if said_t > 0.0:
			draw_rect(Rect2(a + Vector2(20, 436), Vector2(840, 40)), Color(0, 0, 0, 0.75))
			middle(a + Vector2(440, 465), said, 26, UI.TEXT, Kit.bold)


# ================================================================ the goose race
class Race extends Mini:
	## You're Goose Two. Goose Four is behind you. Goose Four is always behind you.
	const LANES := 4
	const LONG := 34.0
	var lane := 1
	var y := 1.0
	var gap := 0.75 # how far ahead of him: 0 is teeth
	var went := 0.0
	var things: Array = [] # [x, lane, kind]
	var next := 1.0
	var slow := 0.0
	var was := 0.0
	var bites := 0
	var said := "AND THEY'RE OFF! THEY REALLY, REALLY ARE!"
	var said_t := 2.6
	const CALLS := ["GOOSE TWO, WITH FEELING!", "GOOSE FOUR'S SMILING, FOLKS! DON'T LIKE THAT!", "THAT'S ANOTHER WORLD RECORD!", "GOOSE ONE'S LEFT THE COUNTY!", "NO BREAD ON THE TRACK, PLEASE!", "HE'S SAYING SOMETHING TO HER! IT ISN'T NICE!"]

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended:
			return
		said_t -= dt
		slow = maxf(0.0, slow - dt)
		went += dt / LONG
		var s := Controls.stick().y
		if absf(s) > 0.5 and absf(was) <= 0.5:
			lane = clampi(lane + int(signf(s)), 0, LANES - 1)
			Sound.play("tick", -10.0)
		was = s
		y = lerpf(y, lane, 1.0 - exp(-dt * 14.0))
		gap = clampf(gap + dt * (-0.42 if slow > 0.0 else Settings.by(0.075, 0.045)), 0.0, 1.0)
		next -= dt
		if next <= 0.0 and went < 0.94:
			next = lerpf(1.0, 0.5, went) * randf_range(0.8, 1.2) * Settings.by(1.3, 1.0)
			var l := lane if randf() < 0.55 else randi() % LANES
			things.append([940.0, l, randi() % 4])
			if went > 0.35 and randf() < 0.45:
				things.append([940.0, (l + 1 + randi() % 2) % LANES, randi() % 4])
		for q: Array in things:
			var b: float = q[0]
			q[0] -= dt * lerpf(400.0, 620.0, went) * (0.5 if slow > 0.0 else 1.0)
			if b > 330.0 and q[0] <= 330.0 and q[1] == lane and slow <= 0.0:
				slow = 0.7
				say(["BREAD! She's STOPPED for the BREAD!", "RIGHT THROUGH THE PUDDLE!", "THAT'S A BALE! THAT'S A WHOLE BALE!", "SOMEBODY'S HAT, FOLKS!"][q[2]].to_upper())
				Sound.play("honk", -4.0, 1.3)
		things = things.filter(func(q: Array) -> bool: return q[0] > -60.0)
		if said_t < -2.4:
			say(Fresh.of(CALLS))
		if gap <= 0.0:
			bites += 1
			gap = 0.6
			slow = 0.0
			say("OH, HE'S GOT HER! RIGHT IN THE FEATHERS!")
			Sound.play("honk", 0.0, 0.7)
			Sound.play("pick")
		if went >= 1.0:
			Sound.play("win")
			say("GOOSE TWO! WORLD RECORD! SHE ISN'T STOPPING!")
			end([1.0, 0.8, 0.5][mini(bites, 2)], 2.0)

	func say(w: String) -> void:
		said = w
		said_t = 2.2

	func _goose(at: Vector2, k: float, sash: Color, angry: bool, run: float) -> void:
		var c := Color("f0ece0")
		var up := absf(sin(run)) * 8.0
		for i in 2:
			var f := sin(run + i * PI) * 16.0
			draw_line(at + Vector2(0, -16) * k, at + Vector2(f, 0) * k, Color("e8902a"), 5 * k)
			draw_line(at + Vector2(f, 0) * k, at + Vector2(f + 10, 0) * k, Color("e8902a"), 5 * k)
		at.y -= up
		draw_set_transform(at + Vector2(0, -34) * k, -0.12, Vector2(1.5, 1.0) * k)
		draw_circle(Vector2.ZERO, 24, c)
		draw_set_transform(Vector2.ZERO)
		var low := 26.0 if angry else 0.0
		draw_line(at + Vector2(24, -42) * k, at + Vector2(44 + low, -84 + low * 1.4) * k, c, 13 * k)
		var h := at + Vector2(48 + low, -88 + low * 1.4) * k
		draw_circle(h, 12 * k, c)
		draw_colored_polygon(PackedVector2Array([h + Vector2(8, -6) * k, h + Vector2(30, -4 if not angry else -10) * k, h + Vector2(8, 3) * k]), Color("e8902a"))
		draw_colored_polygon(PackedVector2Array([h + Vector2(8, 0) * k, h + Vector2(28, 4 if not angry else 12) * k, h + Vector2(8, 7) * k]), Color("c8721a"))
		draw_circle(h + Vector2(3, -3) * k, 3.4 * k, Color("1b1a1e") if not angry else Color("d82a1a"))
		if angry: draw_line(h + Vector2(-5, -11) * k, h + Vector2(9, -5) * k, Color("1b1a1e"), 3.5 * k)
		draw_rect(Rect2(at + Vector2(-18, -58) * k, Vector2(30, 26) * k), sash)

	func _draw() -> void:
		frame("THE GOOSE RACE", "Up and down to change lanes. Don't look back.")
		if o.has("best"): text(area.position + Vector2(340, 40), "Best: " + ("not one bite" if o.best >= 100 else "one bite" if o.best >= 80 else "bitten. A lot"), 24, UI.AMBER, Kit.bold)
		var a := area.position
		draw_rect(Rect2(a + Vector2(20, 56), Vector2(840, 420)), Color("5a4a6a"))
		draw_rect(Rect2(a + Vector2(20, 130), Vector2(840, 40)), Color("3a4a34"))
		var roll := went * LONG * 480.0
		for i in 16: # the crowd
			var x := fposmod(i * 57.0 - roll * 0.5, 900.0) - 20.0
			if x > 10 and x < 830:
				var c: Color = [Color("a84a3a"), Color("3a6a9a"), Color("c8a03a"), Color("5a8a5a"), Color("8a5a8a")][i % 5]
				draw_rect(Rect2(a + Vector2(x + 16, 118 - absf(sin(t * 5 + i)) * 6), Vector2(28, 50)), c)
				draw_circle(a + Vector2(x + 30, 108 - absf(sin(t * 5 + i)) * 6), 12, Color("e4b898").darkened((i % 4) * 0.13))
		draw_rect(Rect2(a + Vector2(20, 168), Vector2(840, 308)), Color("a88a5a"))
		for i in 5: draw_rect(Rect2(a + Vector2(20, 168 + i * 76), Vector2(840, 4)), Color("f0e8d8"))
		for i in 12:
			var x := fposmod(i * 80.0 - roll, 960.0) - 40.0
			if x > 0 and x < 830: draw_rect(Rect2(a + Vector2(20 + x, 156), Vector2(8, 26)), Color("f0ece4"))
		if went > 0.93: # the line
			var fx := 330.0 + (1.0 - went) / 0.07 * 700.0
			for i in 16: if fx < 850: draw_rect(Rect2(a + Vector2(fx + (i % 2) * 14, 172 + i * 19), Vector2(14, 19)), Color("1b1a1e"))
		for l in LANES:
			for q: Array in things:
				if q[1] != l or q[0] < 36 or q[0] > 840: continue
				var p := a + Vector2(q[0], 226 + l * 76)
				match int(q[2]):
					0:
						draw_rect(Rect2(p + Vector2(-20, -30), Vector2(40, 30)), Color("c88a4a"))
						draw_rect(Rect2(p + Vector2(-15, -25), Vector2(30, 21)), Color("f4e4c0"))
					1:
						draw_set_transform(p, 0, Vector2(1, 0.3))
						draw_circle(Vector2.ZERO, 34, Color("5a7a8a"))
						draw_set_transform(Vector2.ZERO)
					2:
						draw_rect(Rect2(p + Vector2(-28, -38), Vector2(56, 38)), Color("d8b85a"))
						draw_rect(Rect2(p + Vector2(-12, -38), Vector2(5, 38)), Color("8a6a3a"))
						draw_rect(Rect2(p + Vector2(9, -38), Vector2(5, 38)), Color("8a6a3a"))
					3: Toss.fedora(self, p, 0.9)
			if l == int(roundf(y)):
				if gap < 1.05: _goose(a + Vector2(maxf(66.0, 292.0 - gap * 300.0), 232 + y * 76), 1.05, Color("5ab05a"), true, t * 17.0)
				_goose(a + Vector2(330, 232 + y * 76), 0.86, Color("3a6ac8"), false, t * 20.0)
		edges(Rect2(a + Vector2(20, 56), Vector2(840, 420)))
		bar(a + Vector2(330, 76), 220, went, UI.GREEN)
		text(a + Vector2(44, 92), "BITTEN: %d" % bites, 24, UI.TEXT, Kit.bold)
		if said_t > 0.0:
			draw_rect(Rect2(a + Vector2(20, 436), Vector2(840, 40)), Color(0, 0, 0, 0.6))
			middle(a + Vector2(440, 464), said, 26, UI.AMBER, Kit.bold)


# ================================================================ shaking hands
class Hands extends Mini:
	## Everybody in town wants something done with their hand. Work out what before they're offended.
	const WANT := 18
	const CALLS := ["SHAKE", "HIGH FIVE", "TIP THE HAT", "DO NOTHING"]
	const WHO := [["A firm one. He was a WELDER.", "She's still holding on.", "It's damp. WHY'S it damp?", "That's a hand, all right."], ["UP TOP!", "He left me hanging for a YEAR.", "Ow. OW."], ["M'lady.", "M'sir.", "She GIGGLED."], ["It's a goose. Do NOT.", "He's got a clipboard. Look at the FLOOR.", "That's a baby. It's LOADED."]]
	var kind := 0
	var n := 0
	var good := 0
	var clock := 0.0 # how long this one's been waiting
	var time := 2.2
	var gap := 0.0
	var mood := 0.5
	var held := Vector2.ZERO
	var said := "Smile, Norbert. Not like THAT."
	var said_t := 2.5
	var last := -1 # how it went: 0 badly, 1 well

	func matters() -> int: return 2

	func begin() -> void:
		_new()

	func auto() -> void:
		end(1.0)

	func _new() -> void:
		kind = [0, 1, 2, 3].pick_random() if n > 2 else n
		clock = 0.0
		time = lerpf(2.4, 1.15, float(n) / WANT) * Settings.by(1.4, 1.0)

	func step(dt: float) -> void:
		if ended or t < 0.7:
			return
		said_t -= dt
		if gap > 0.0:
			gap -= dt
			if gap <= 0.0:
				if n >= WANT:
					Sound.play("cheer")
					end(clampf(float(good) / WANT + 0.1, 0.0, 1.0), 0.8)
				else:
					_new()
			return
		clock += dt
		var s := Controls.stick()
		if absf(s.y) > 0.5 and absf(held.y) <= 0.5:
			_do(1 if s.y < 0.0 else 2)
		held = s
		if gap <= 0.0 and clock > time:
			_do(3)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.7 or gap > 0.0 or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		_do(0)

	func _do(what: int) -> void:
		var ok := what == kind
		last = 1 if ok else 0
		good += 1 if ok else 0
		mood = clampf(mood + (0.07 if ok else -0.1), 0.0, 1.0)
		n += 1
		gap = 0.55
		said_t = 1.2
		if ok:
			var quick := clock < time * 0.4 and kind != 3
			poof(area.position + Vector2(380, 230), "QUICK!" if quick else "", UI.AMBER if quick else UI.GREEN, 12 if quick else 6, "star" if quick else "dot")
			said = Fresh.of(WHO[kind])
			Sound.play("item" if kind != 3 else "tick", -6.0)
		else:
			said = ["I shook his ELBOW.", "I high fived a WIDOW.", "I bowed. I BOWED. Why did I BOW?", "I left her hanging. I'm a MONSTER."][what]
			if kind == 3:
				said = ["It BIT me.", "It bit me UPWARDS.", "I tipped my hat, and it took the HAT."][what]
			Sound.play("honk" if kind == 3 else "bonk", -4.0)

	func _draw() -> void:
		frame("SHAKE EVERY HAND", "%s shake. Up high five. Down tip the hat. Or don't touch it." % Controls.key("use"))
		var a := area.position
		draw_rect(Rect2(a + Vector2(20, 56), Vector2(840, 420)), Color("3a3450"))
		for i in 11: draw_rect(Rect2(a + Vector2(20 + i * 76.4, 56), Vector2(38, 70)), Color("a83a30"))
		for i in 8: # the line
			var c := a + Vector2(480 + i * 46, 250 - i * 6)
			draw_rect(Rect2(c + Vector2(-22, 22), Vector2(44, 130)), [Color("5a7a9a"), Color("9a5a4a"), Color("5a8a5a"), Color("c8a03a")][(i + n) % 4].darkened(0.35))
			draw_circle(c, 24, Color("e4b898").darkened(0.35 + ((i + n) % 3) * 0.12))
		var near := 1.0 - pow(1.0 - clampf(clock / 0.35, 0, 1), 3.0) if gap <= 0.0 else 1.0
		var x := lerpf(560.0, 420.0, near)
		var hand := a + Vector2(x - 40, 300)
		var skin: Color = [Color("e4b898"), Color("a87450"), Color("f0ccb4"), Color("7a5038")][n % 4]
		var top: Color = [Color("5a7a9a"), Color("9a5a4a"), Color("5a8a5a"), Color("c8a03a")][n % 4]
		if kind == 3: # it isn't a hand
			var g := a + Vector2(x + 90, 420)
			draw_set_transform(g, 0, Vector2(1.6, 1.0))
			draw_circle(Vector2.ZERO, 60, Color("ece8dc"))
			draw_set_transform(Vector2.ZERO)
			draw_line(g + Vector2(-60, -20), g + Vector2(-90, -150), Color("ece8dc"), 34)
			draw_circle(g + Vector2(-92, -160), 30, Color("ece8dc"))
			draw_colored_polygon(PackedVector2Array([g + Vector2(-110, -176), g + Vector2(-168, -164), g + Vector2(-110, -150)]), Color("e8902a"))
			draw_circle(g + Vector2(-100, -168), 6, Color("1b1a1e"))
			draw_line(g + Vector2(-118, -184), g + Vector2(-90, -176), Color("1b1a1e"), 5)
		else:
			var body := a + Vector2(x + 120, 210)
			draw_rect(Rect2(body + Vector2(-56, 50), Vector2(112, 216)), top)
			draw_circle(body, 58, skin)
			for sx: float in [-20.0, 16.0]: draw_circle(body + Vector2(sx - 8, -6), 6, Color("1b1a1e"))
			draw_arc(body + Vector2(-8, 14), 20, 0.3, PI - 0.3, 12, Color("5a2a2a"), 5)
			match kind:
				0:
					draw_line(body + Vector2(-40, 90), hand + Vector2(20, 0), top, 30)
					draw_circle(hand, 22, skin)
					for i in 4: draw_line(hand + Vector2(-8, -12 + i * 8), hand + Vector2(-36, -12 + i * 8), skin, 8)
					draw_line(hand + Vector2(0, -14), hand + Vector2(-14, -36), skin, 9)
				1:
					hand.y = a.y + 190
					draw_line(body + Vector2(-40, 90), hand + Vector2(14, 40), top, 30)
					draw_circle(hand + Vector2(0, 10), 26, skin)
					for i in 4: draw_line(hand + Vector2(-18 + i * 12, 0), hand + Vector2(-22 + i * 15, -40), skin, 10)
				2:
					draw_circle(body + Vector2(0, -30), 50, Color("d8d4dc"))
					draw_circle(body + Vector2(0, -80), 24, Color("d8d4dc"))
					draw_circle(body + Vector2(0, 6), 46, skin)
					for sx: float in [-24.0, 12.0]: draw_arc(body + Vector2(sx - 4, 0), 13, 0, TAU, 18, Color("c8a040"), 4)
					draw_line(body + Vector2(-50, 100), body + Vector2(10, 160), top.lightened(0.15), 26)
		if gap <= 0.0:
			var left := 1.0 - clock / time
			draw_arc(a + Vector2(440, 104), 26, -PI / 2, -PI / 2 + TAU * left, 32, UI.AMBER if left > 0.35 else Color("ff5a4a"), 9)
			if n < 5: middle(a + Vector2(440, 164), CALLS[kind], 32, UI.TEXT, Kit.title)
		else:
			shout(a + Vector2(430, 124), "GOOD." if last else "NO.", 40, UI.GREEN if last else Color("ff6a5a"), Kit.title)
		# him
		var me := a + Vector2(170, 210)
		draw_rect(Rect2(me + Vector2(-70, 60), Vector2(140, 206)), Color("2b2a30"))
		draw_circle(me, 60, Color("ecc4aa"))
		for i in 11: draw_circle(me + Vector2(-44 + i * 8.6, 52 + sin(i * 2.0) * 4), 11, Color("6a4a2c"))
		for sx: float in [-22.0, 24.0]:
			draw_circle(me + Vector2(sx, -8), 18, Color("20202a"))
			draw_circle(me + Vector2(sx, -8), 14, Color("cfe4e8"))
			draw_circle(me + Vector2(sx + 4, -7), 5, Color("1b1a1e"))
		draw_rect(Rect2(me + Vector2(-16, 26), Vector2(34, 7)), Color("f4f0e6"))
		if not Worn.on(self, me + Vector2(0, -40 - (30 if gap > 0.0 and last and kind == 2 else 0)), 143): Toss.fedora(self, me + Vector2(0, -40 - (30 if gap > 0.0 and last and kind == 2 else 0)), 2.1)
		var paw := me + (Vector2(150, 96) if kind == 0 and gap > 0.0 else (Vector2(150, -6) if kind == 1 and gap > 0.0 else Vector2(90, 130)))
		draw_line(me + Vector2(40, 100), paw, Color("2b2a30"), 32)
		draw_circle(paw, 21, Color("ecc4aa"))
		bar(a + Vector2(600, 76), 240, mood, UI.GREEN)
		text(a + Vector2(526, 92), "POLLS", 24, UI.TEXT, Kit.bold)
		draw_rect(Rect2(a + Vector2(30, 68), Vector2(108, 32)), Color(0.05, 0.05, 0.06, 0.86))
		text(a + Vector2(40, 92), "%d of %d" % [mini(n, WANT), WANT], 24, UI.DIM, Kit.bold)
		if said_t > 0.0:
			draw_rect(Rect2(a + Vector2(20, 436), Vector2(840, 40)), Color(0, 0, 0, 0.75))
			middle(a + Vector2(440, 464), said, 26, UI.TEXT, Kit.bold)

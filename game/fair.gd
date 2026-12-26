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
	var said := "Hats are thrown from the wrist. I've got wrists."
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
					say(Fresh.of(["He DUCKED! Did you see that?", "That gnome's got knees.", "Ref! REF! He MOVED! I want that hat BACK!", "That gnome's been trained.", "He's shorter than he was. He's crouching."]))
					Sound.play("squeak")
					left += 1 # it was a good throw, so he gets that one back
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
			say(Fresh.of(["That was a warm up.", "The wind. INDOORS. Suspicious.", "I've hatted a fish.", "My wrist slipped. Both of them.", "I was aiming for that one. In spirit.", "It curved. Hats do that. It's in the brim."]))
			Sound.play("bonk", -6.0)
		var n := gnomes.filter(func(q: Array) -> bool: return q[2]).size()
		if n == 5 or left <= 0:
			Sound.play("win" if n > 2 else "tick")
			end(n / 5.0, 1.8)

	func say(w: String) -> void:
		said = w
		said_t = 1.8

	var booth: Scenery
	var them: Array = [] # each of the gnomes, with both his hats on
	var lid: Scenery

	func _booth() -> void:
		booth = Scenery.new(self, Vector2(840, 420), 372, {"tilt": 12.0})
		booth.wall(Color("5a3a34"), 1).ground(Color("4a3a30"), 1)
		for i in 7: booth.panel(Rect2(i * 130 - 10, -4, 65, 34), Color("c8382e"), 15, 0.3).panel(Rect2(i * 130 + 55, -4, 65, 34), Color("f0e4d0"), 15, 0.3)
		for d in 3: booth.m.box(booth.wall_at(420, spot(0, 0.35 + d * 0.25).y - area.position.y - 56 + 22, 0.9 - d * 0.35), Vector3((800 - d * 60) / 75.0, 0.6, 0.34), Color("8a643e"), 1)
		for i in 5:
			var b := Kit.Mesher.new().cyl(Vector3.ZERO, 0.25, 0.19, 0.42, [Color("3a5a9a"), Color("3a7a5a"), Color("8a4a8a"), Color("a8703a"), Color("4a7a8a")][i]).cyl(Vector3(0, 0.12, 0), 0.24, 0.23, 0.07, Color("2a2420"))
			b.ball(Vector3(0, 0.53, 0.01), Vector3(0.18, 0.17, 0.17), Color("e8b898")).cyl(Vector3(0, 0.2, 0.12), 0.03, 0.16, 0.3, Color("f0ece4"), 15, 0, 8).ball(Vector3(0, 0.53, 0.19), Vector3.ONE * 0.05, Color("e09080"))
			for x: float in [-0.07, 0.07]: b.ball(Vector3(x, 0.59, 0.16), Vector3(0.025, 0.028, 0.02), Color("1b1a1e"))
			var g := Kit.show(b.done())
			g.add_child(Kit.show(Kit.Mesher.new().cyl(Vector3(0, 0.62, 0), 0.19, 0.0, 0.48, Color("c8382e"), 15, 0, 10).done()))
			var h := Kit.prop("fedora", {})
			h.position.y = 0.65
			g.add_child(h)
			them.append(booth.put(g, Vector3.ZERO))
		lid = Scenery.alone(self, Kit.prop("fedora", {}), Vector2(140, 80), {"per": 94.0, "tilt": 14.0})

	func fedora(at: Vector2, k: float, turn := 0.0) -> void:
		draw_set_transform(at, turn, Vector2.ONE * k)
		lid.stand(self, Vector2(0, 5))
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		frame("HAT A GNOME", "Aim left and right. Hold %s for power, and let go." % Controls.key("use"))
		if o.has("best"): text(area.position + Vector2(300, 40), "Best: %d of 5" % o.best, 24, UI.AMBER, Kit.bold)
		var a := area.position
		if booth == null: _booth()
		for i in 5:
			var q: Array = gnomes[i]
			var dep: float = 0.35 + q[1] * 0.25
			var at := spot(q[0], dep) - a - Vector2(20, 56)
			them[i].position = booth.wall_at(at.x, at.y + 6, 0.9 - q[1] * 0.35) + Vector3(0, Scenery.HIGH - sin(minf(q[3], 0.5) * PI) * 0.6, 0)
			them[i].scale = Vector3.ONE * lerpf(1.15, 0.85, dep)
			them[i].get_child(-2).visible = not q[2]
			them[i].get_child(-1).visible = q[2]
		booth.again()
		booth.show(self, a + Vector2(20, 56))
		for q: Vector2 in litter: fedora(spot(q.x, q.y) + Vector2(0, 16), 0.55)
		var me := Vector2(area.get_center().x + x * 330.0, a.y + 470)
		if fly >= 0.0:
			var there := spot(to.x, to.y) + Vector2(0, -70)
			var at := Vector2(lerpf(me.x, there.x, fly), lerpf(me.y - 30, there.y, fly) - sin(fly * PI) * 110)
			fedora(at, lerpf(1.6, 0.9, fly), sin(fly * 14.0) * 0.4)
		elif left > 0:
			for i in 9: draw_circle(spot(x, i * 0.11) + Vector2(0, -40), 4.0, Color("fff0c0", 0.8 - i * 0.05)) # the way it goes: in a bit, toward the back
			fedora(me + Vector2(0, -14 + power * 16), 1.6)
			draw_circle(me + Vector2(34, 0 + power * 16), 14, Color("ecc4aa"))
			var b := Rect2(a + Vector2(836, 120), Vector2(24, 300))
			draw_rect(b, Color("16181a"))
			draw_rect(Rect2(b.position + Vector2(3, 297 - 294 * power), Vector2(18, 294 * power)), UI.AMBER)
			for i in 3: draw_rect(Rect2(b.position + Vector2(-8, 297 - 294 * (0.35 + i * 0.25)), Vector2(40, 3)), Color("8affc8"))
		for i in left: fedora(a + Vector2(60 + i * 44, 80), 0.5)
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
	var said := "Pace yourself, Norbert. Actually, don't."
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
			say(["Next.", "GONE.", "I didn't even taste that one.", "My ancestors are watching.", "This is what it's for."][eaten % 5])
			Sound.play("item", -8.0)
		elif chew < 0.6:
			stuck = 1.3
			running = 0
			say(Fresh.of(["It's sideways.", "Hhhk. I'm fine. Hhhk.", "Too soon."]))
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
		var a := area.position
		var o_ := {"clip": Rect2(a + Vector2(20, 56), Vector2(840, 420)), "turn": 0.0}
		if norb: o_.merge({"gape": jaw, "lids": 1.0, "gaze": Vector2(last * 0.1 + 0.001, 0.0), "tint": Color("e89aa8") if stuck > 0.6 else Color.WHITE})
		else: o_.merge({"lids": 0.0, "gape": 0.0, "nod": 0.12})
		Dolls.bust(self, "Norb" if norb else "Carl, fair", c, 62.0, o_)
		if norb:
			draw_colored_polygon(PackedVector2Array([c + Vector2(-44, 86), c + Vector2(44, 86), c + Vector2(30, 156), c + Vector2(-30, 156)]), Color("f4f0e6"))
			middle(c + Vector2(0, 126), "GOOD BIB", 15, Color("a83a32"), Kit.bold)

	var tent: Scenery
	var table: Scenery # and it's in front of them
	var tenders: Array[Node3D] = []
	var on_ := [-1, -1]

	func _tent() -> void:
		tent = Scenery.new(self, Vector2(840, 420), 420, {"dim": 0.5})
		tent.wall(Color("b8453a"), 15)
		for i in 23: tent.m.cyl(tent.wall_at(i * 38.2, 424, 0.02), 0.27, 0.25, 6.0, Color("e0d4b8") if (i / 2) % 2 else Color("b8453a"), 15, 0, 10)
		for i in 9: # and lights along it
			tent.m.ball(tent.wall_at(20 + i * 100, 12 + (i % 2) * 6, 0.4), Vector3(0.07, 0.09, 0.07), Color("ffe0a0"), 0, 1.6)
		table = Scenery.new(self, Vector2(840, 160), 84, {"clear": true, "dim": 0.9})
		table.m.box(table.floor_at(420, 74) + Vector3(0, -0.05, 0), Vector3(11.8, 0.1, 1.2), Color("f2ead8"), 15)
		for i in 43: table.m.box(table.floor_at(i * 20.0, 90) + Vector3(0, -0.8, 0.0), Vector3(20 / 75.0, 1.6, 0.06), Color("c84a40") if i % 2 else Color("f2ead8"), 15)
		for j in 2:
			var c := table.floor_at([270.0, 600.0][j], 74) + Vector3(0, 0.01, 0)
			table.m.cyl(c, 0.9, 1.3, 0.1, Color("f8f6f0"), 0, 0, 24).cyl(c + Vector3(0, 0.1, 0), 1.1, 1.1, 0.012, Color("dcd8cc"), 0, 0, 24)
			for i in 16:
				var b := Kit.Mesher.new().soft(Vector3.ZERO, Vector3(0.4, 0.17, 0.19), 0.08, Color("d8983c").darkened((i % 3) * 0.07), 12)
				tenders.append(table.put(Kit.show(b.done()), c + Vector3(-0.72 + (i % 6) * 0.29 + (i / 6) * 0.14, 0.18 + (i / 6) * 0.16, 0.1 - (i / 6) * 0.08 + (i % 2) * 0.14), (i * 47 % 50) - 25.0))

	func _draw() -> void:
		frame("SIXTY ONE TENDERS", "Left, right, left, right to chew. %s to swallow, in the green." % Controls.key("use"))
		if o.has("best"): text(area.position + Vector2(360, 40), "Best: %d" % o.best, 24, UI.AMBER, Kit.bold)
		var a := area.position
		if tent == null: _tent()
		tent.show(self, a + Vector2(20, 56))
		_head(a + Vector2(290, 226), true)
		_head(a + Vector2(620, 226), false)
		for j in 2: # the plates
			var n: int = clampi([16 - eaten, 32 - int(carl)][j], 0, 16)
			if n != on_[j]:
				on_[j] = n
				for i in 16: tenders[j * 16 + i].visible = i < n
				table.again()
		table.show(self, a + Vector2(20, 316))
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
		captioned(a + Vector2(42, 108), "CHEW", 24, UI.TEXT, Kit.bold)
		for q: Array in [[290.0, 22 + eaten], [620.0, 30 + int(carl)]]:
			draw_rect(Rect2(a + Vector2(q[0] - 42, 394), Vector2(84, 40)), Color("16181a"))
			middle(a + Vector2(q[0], 427), str(q[1]), 36, UI.TEXT, Kit.title)
		captioned(a + Vector2(772, 112), "%d" % ceili(maxf(left, 0)), 40, UI.AMBER, Kit.title)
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
				say(["BREAD! She's stopped for the BREAD!", "RIGHT THROUGH THE PUDDLE!", "THAT'S A BALE! THAT'S A WHOLE BALE!", "SOMEBODY'S HAT, FOLKS!"][q[2]].to_upper())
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

	func _goose(at: Vector2, who: int, run: float) -> void:
		var q: Array = geese[who]
		var n: Node3D = q[1]
		n.get_node("a").rotation.z = sin(run) * 0.8
		n.get_node("b").rotation.z = -sin(run) * 0.8
		n.rotation.z = 0.05 * sin(run * 0.5)
		q[0].again()
		q[0].show(self, at - Vector2(80, 128) * q[2] - Vector2(0, absf(sin(run)) * 8.0))

	var track: Scenery
	var lid: Scenery # somebody's dropped it
	var rail: Scenery # what they're all leaning on
	var geese: Array = [] # each is a picture, and who's in it

	func _track() -> void:
		lid = Scenery.alone(self, Kit.prop("fedora", {}), Vector2(140, 80), {"per": 85.0, "tilt": 14.0})
		track = Scenery.new(self, Vector2(840, 420), 76, {"sky": Color("5a4a6a"), "dim": 0.92})
		track.ground(Color("54683e"), 6)
		track.m.box(track.floor_at(420, 266) + Vector3(0, 0.02, 0), Vector3(11.8, 0.04, 308 / 75.0 / sin(deg_to_rad(Scenery.TILT))), Color("b8945e"), 12)
		for i in range(1, 5): track.m.box(track.floor_at(420, 114 + i * 76) + Vector3(0, 0.045, 0), Vector3(11.8, 0.02, 0.14), Color("f0e8d8"))
		for i in 8: track.prop("bush", 40 + i * 110, 82, {}, i * 60.0, 1.0)
		rail = Scenery.new(self, Vector2(840, 28), 24, {"clear": true})
		rail.m.box(rail.wall_at(420, 13), Vector3(11.8, 0.1, 0.06), Color("f0ece4"))
		for q: Array in [["3a6ac8", false, 0.86], ["5ab05a", true, 1.05]]:
			var s := Scenery.new(self, Vector2(200, 150) * q[2], 124.0 * q[2], {"clear": true, "per": 100.0 * q[2]})
			geese.append([s, s.put(Scenery.goose(Color(q[0]), "", q[1]), s.floor_at(80 * q[2], 128 * q[2])), q[2]])
		geese[1][1].get_node("up").hide()
		geese[1][1].get_node("low").show()

	func _draw() -> void:
		frame("THE GOOSE RACE", "Up and down to change lanes. Don't look back.")
		if o.has("best"): text(area.position + Vector2(340, 40), "Best: " + ("not one bite" if o.best >= 100 else "one bite" if o.best >= 80 else "bitten. A lot"), 24, UI.AMBER, Kit.bold)
		var a := area.position
		if track == null: _track()
		track.show(self, a + Vector2(20, 56))
		var roll := went * LONG * 480.0
		for i in 16: # the crowd
			var x := fposmod(i * 57.0 - roll * 0.5, 900.0) - 20.0
			if x > 10 and x < 830:
				var c: Color = [Color("a84a3a"), Color("3a6a9a"), Color("c8a03a"), Color("5a8a5a"), Color("8a5a8a")][i % 5]
				Dolls.draw(self, Dolls.stranger(c, Color("e4b898").darkened((i % 4) * 0.13), [Color("3a2a22"), Color("8a8480"), Color("b86a3a"), Color("d8b070"), Color("26242a")][i % 5]), a + Vector2(x + 30, 206 - absf(sin(t * 5 + i)) * 6), 0.85, {"pose": "cheer" if i % 5 == 2 else "stand", "walk": 0.0, "clip": Rect2(a + Vector2(20, 56), Vector2(840, 114))})
		rail.show(self, a + Vector2(20, 152))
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
					3: lid.stand(self, p + Vector2(0, 6))
			if l == int(roundf(y)):
				if gap < 1.05: _goose(a + Vector2(maxf(66.0, 292.0 - gap * 300.0), 232 + y * 76), 1, t * 17.0)
				_goose(a + Vector2(330, 232 + y * 76), 0, t * 20.0)
		edges(Rect2(a + Vector2(20, 56), Vector2(840, 420)))
		bar(a + Vector2(330, 76), 220, went, UI.GREEN)
		draw_rect(Rect2(a + Vector2(34, 66), Vector2(134, 36)), Color(0.05, 0.05, 0.07, 0.75))
		text(a + Vector2(44, 92), "BITTEN: %d" % bites, 24, UI.TEXT, Kit.bold)
		if said_t > 0.0:
			middle(a + Vector2(440, 499), said, 22, UI.AMBER, Kit.bold) # under the picture: the last lane runs along its bottom


# ================================================================ shaking hands
class Hands extends Mini:
	## Everybody in town wants something done with their hand. Work out what before they're offended.
	const WANT := 18
	const OF := [["Hank", "Wanda", "Gus", "Duane"], ["Skip", "Kiran", "Lonnie", "Bored teenager"], ["Doris", "Mrs. Pell", "Mr. Olmstead", "Nan"]] # who does which
	const LINE := ["Ruthie", "Duke", "Kiran", "Lorraine", "Vern", "Doris", "Chuck", "Birdwatcher"]
	const CALLS := ["SHAKE", "HIGH FIVE", "TIP THE HAT", "DO NOTHING"]
	const WHO := [["A firm one. He was a WELDER.", "She's still holding on.", "It's damp. WHY'S it damp?", "That's a hand, all right."], ["UP TOP!", "He left me hanging for a year.", "Ow. OW."], ["M'lady.", "M'sir.", "She giggled."], ["It's a goose. Do not.", "He's got a clipboard. Look at the floor.", "That's a baby. It's loaded."]]
	var kind := 0
	var n := 0
	var good := 0
	var clock := 0.0 # how long this one's been waiting
	var time := 2.2
	var gap := 0.0
	var mood := 0.5
	var held := Vector2.ZERO
	var said := "Smile, Norbert. Not like that."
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
			said = ["I shook his elbow.", "I high fived a widow.", "I bowed. I BOWED. Why did I bow?", "I left her hanging. I'm a monster."][what]
			if kind == 3:
				said = ["It BIT me.", "It bit me upwards.", "I tipped my hat, and it took the hat."][what]
			Sound.play("honk" if kind == 3 else "bonk", -4.0)

	var tent: Scenery
	var goose: Scenery

	func _tent() -> void:
		tent = Scenery.new(self, Vector2(840, 420), 330, {"dim": 0.8})
		tent.ground(Color("8a9a5a"), 23)
		for i in 23: tent.m.box(tent.wall_at(18 + i * 37, 160, -0.05), Vector3(0.5, 4.9, 0.1), Color("b8443a") if i % 2 else Color("d8ccb4"), 15)
		for i in 12: tent.m.at(tent.wall_at(35 + i * 70, 6, 0.3), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.46, 0.46, 0.06, [Color("e8c04a"), Color("5a7a9a")][i % 2], 15, 0, 16).at()
		for x: float in [310.0, 530.0]: tent.m.bar(tent.wall_at(x, -10, 0.4), tent.wall_at(x, 340, 0.4), 0.07, Color("8a6a44"), 1)
		tent.m.box(tent.floor_at(420, 372) + Vector3(0, 0.02, 0), Vector3(11.4, 0.04, 0.8), Color("a83a42"), 4)
		var g_ := Scenery.goose(Color("a83a5a"))
		var held := Node3D.new()
		g_.scale = Vector3.ONE * 3.0
		g_.rotation_degrees.y = -62
		held.add_child(g_)
		goose = Scenery.alone(self, held, Vector2(420, 360))

	func _draw() -> void:
		frame("SHAKE EVERY HAND", "%s: shake. Up: high five. Down: tip the hat. Or leave it." % Controls.key("use"))
		var a := area.position
		if tent == null: _tent()
		tent.show(self, a + Vector2(20, 56))
		for i in 8: # the line
			Dolls.draw(self, LINE[(i + n) % LINE.size()], a + Vector2(500 + i * 46, 474 - i * 6), 1.7, {"face": -1.0, "turn": 60.0, "slot": i, "walk": 0.0, "tint": Color(0.6, 0.58, 0.68)})
		var near := 1.0 - pow(1.0 - clampf(clock / 0.35, 0, 1), 3.0) if gap <= 0.0 else 1.0
		var x := lerpf(560.0, 420.0, near)
		var hand := a + Vector2(x - 40, 300)
		var skin: Color = [Color("e4b898"), Color("a87450"), Color("f0ccb4"), Color("7a5038")][n % 4]
		var top: Color = [Color("5a7a9a"), Color("9a5a4a"), Color("5a8a5a"), Color("c8a03a")][n % 4]
		if kind == 3: # it isn't a hand
			var g := a + Vector2(x + 90, 420)
			goose.stand(self, g + Vector2(-20, 66), Rect2(a + Vector2(20, 56), Vector2(840, 420)))
		else:
			var body := a + Vector2(x + 130, 230)
			hand = [hand, a + Vector2(x - 6, 176), body + Vector2(-10, 130)][kind]
			Dolls.bust(self, OF[kind][n % 4], body, 56.0, {"face": -1.0, "turn": 40.0, "left": hand, "bend": Vector3(0.3 if kind == 2 else 0.0, 0, 0), "slot": n % 2, "clip": Rect2(a + Vector2(20, 56), Vector2(840, 420))})
		if gap <= 0.0:
			var left := 1.0 - clock / time
			draw_arc(a + Vector2(440, 104), 26, -PI / 2, -PI / 2 + TAU * left, 32, UI.AMBER if left > 0.35 else Color("ff5a4a"), 9)
			if n < 5: shout(a + Vector2(440, 168), CALLS[kind], 32, UI.TEXT, Kit.title)
		else:
			shout(a + Vector2(430, 124), "GOOD." if last else "NO.", 40, UI.GREEN if last else Color("ff6a5a"), Kit.title)
		# him
		var me := a + Vector2(170, 210)
		var busy := gap > 0.0 and last == 1
		var paw := me + (Vector2(150, 96) if kind == 0 and gap > 0.0 else Vector2(150, -6) if kind == 1 and gap > 0.0 else Vector2(66, -58) if kind == 2 and gap > 0.0 else Vector2(90, 120))
		Dolls.bust(self, "Norb", me, 56.0, {"face": 1.0, "turn": 40.0, "right": paw, "nod": 0.35 if busy and kind == 2 else 0.0, "bend": Vector3(0.25 if busy and kind == 2 else 0.0, 0, 0), "clip": Rect2(a + Vector2(20, 56), Vector2(840, 420))})
		bar(a + Vector2(600, 76), 240, mood, UI.GREEN)
		captioned(a + Vector2(528, 92), "POLLS", 24, UI.TEXT, Kit.bold)
		draw_rect(Rect2(a + Vector2(30, 68), Vector2(108, 32)), Color(0.05, 0.05, 0.06, 0.86))
		text(a + Vector2(40, 92), "%d of %d" % [mini(n, WANT), WANT], 24, UI.DIM, Kit.bold)
		if said_t > 0.0:
			draw_rect(Rect2(a + Vector2(20, 436), Vector2(840, 40)), Color(0, 0, 0, 0.75))
			middle(a + Vector2(440, 464), said, 26, UI.TEXT, Kit.bold)

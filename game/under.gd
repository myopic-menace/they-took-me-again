class_name Under
## The small games underneath: a floor that squeaks, and a train that goes ninety feet.


# ================================================================ the floor
class Tiptoe extends Mini:
	## Cross the floor while he snores. The boards squeak. The dark ones squeak more.
	const LONG := 12 # boards
	const BAD := [2, 3, 6, 8, 9, 11]
	var x := 0.0 # in boards
	var clock := 0.0
	var wake := 0.0 # 0 to 1
	var said := ""
	var said_t := 0.0
	var step_t := 0.0
	var falls := 0
	var pause := 0.0

	func matters() -> int: return 1

	func snore() -> float: # how loud he is, 0 to 1
		return maxf(0.0, sin(clock * 1.15)) if fmod(clock, 16.4) < 11.0 else 0.0

	func step(dt: float) -> void:
		if ended:
			return
		clock += dt
		said_t -= dt
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0:
				x = 0.0
				wake = 0.0
			return
		var go := maxf(0.0, Controls.stick().x)
		x += go * dt * 1.5
		step_t -= dt * go
		var noise := 0.0
		if go > 0.1:
			noise = 0.35 + go * 0.2 + (0.45 if int(x) in BAD else 0.0)
			if step_t <= 0.0:
				step_t = 0.42
				Sound.play("squeak" if int(x) in BAD else "step", -10.0, randf_range(0.5, 0.7))
		var over := noise - snore() * 0.95
		wake = clampf(wake + (over * 1.15 if over > 0.0 else -0.35) * dt * Settings.by(0.65, 1.0), 0, 1)
		if fmod(clock * 1.15, TAU) < dt * 1.15 and snore() < 0.1 and fmod(clock, 16.4) < 11.0:
			Sound.play("sleep", -4.0)
		if wake >= 1.0:
			falls += 1
			pause = 1.9
			said = ["\"MM? ...IT'S JUST THE BOILER.\"", "\"NORBERT? IS THAT YOU? IT'S ALWAYS YOU.\"", "\"...BLASTED TRILBY.\""][falls % 3]
			said_t = 1.9
			Sound.play("bonk")
		if x >= LONG:
			x = LONG
			said = "LIKE A CAT. A BIG CAT, WITH OPINIONS."
			said_t = 2.0
			Sound.play("win")
			end(1.0 if falls == 0 else 0.8, 1.8)

	var room: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(800, 410), 262, {"dim": 0.66})
		room.wall(Color("6e8478"), 8, Color("4a3828"))
		for i in LONG + 2:
			var bad := (i - 1) in BAD
			room.m.box(Vector3((i * 57.2 + 27.5 - 400) / 75.0, -0.05 + (0.02 if bad else 0.0), 3.0), Vector3(0.735, 0.1, 6.2), Color("6a4428") if bad else Color("b88a5c"))
			if bad:
				for k in 3: room.m.box(Vector3((i * 57.2 + 14 + k * 14 - 400) / 75.0, 0.025, 2.6), Vector3(0.04, 0.02, 4.6 - k * 0.4), Color("3a2416"))
		room.prop("armchair", 430, 292, {"c": "a87a66"}, 0, 2.0)
		room.prop("table", 744, 300, {}, 0, 0.8) # and what he's after
		room.m.box(room.over(744, 236, 300), Vector3(0.6, 0.16, 0.4), Color("a83a44")).box(room.over(744, 236, 300) + Vector3(0.02, 0, 0.02), Vector3(0.58, 0.1, 0.4), Color("f0e8d0"))
		room.prop("lamp", 300, 276)
		for i in 2: room.panel(Rect2(222 + i * 330, 84, 76, 60), Color("8a6a40"), 0, 0.05).panel(Rect2(228 + i * 330, 90, 64, 48), Color("a8a078") if i else Color("7a94a0"), 0, 0.07)

	func _draw() -> void:
		frame("THE NOISIEST FLOOR IN OHIO", "%s: creep. Only move while he's snoring. Dark boards squeak." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(40, 62), Vector2(800, 410))
		var floor_ := r.position.y + 300
		if room == null: _room()
		room.show(self, r.position)
		var c := Vector2(r.position.x + 430, floor_ - 84) # him, in his chair, in the middle
		var puff := snore()
		var up := pause > 0.0
		Dolls.draw(self, "Mr. Underhill", c + Vector2(0, 82), 1.5, {"pose": "sit", "turn": 0.0, "walk": 0.0, "lids": 1.0 if up else 0.0, "gape": puff * 0.7, "nod": 0.0 if up else 0.3 - puff * 0.18})
		if puff > 0.05 and not up:
			for i in 3:
				var k := fmod(clock * 0.8 + i * 0.33, 1.0)
				text(c + Vector2(44 + k * 60, -50 - k * 90), "Z", int(18 + k * 26 * puff + 4), Color(1, 1, 1, (1.0 - k) * puff))
		# Norb, on tiptoe, which is a figure of speech
		var p := Vector2(r.position.x + 34 + x * 57.2, floor_)
		var bob := absf(sin(x * PI)) * 8.0
		Dolls.draw(self, "Norb", p + Vector2(0, -bob * 0.4), 1.05, {"face": 1.0, "crouch": 0.25, "bend": Vector3(0.18, 0, 0), "left": p + Vector2(18, -84 - bob), "right": p + Vector2(42, -90 - bob * 1.6)})
		text(r.position + Vector2(18, 34), "HIM", 20, UI.TEXT)
		bar(r.position + Vector2(74, 20), 200, puff, Color("8ab8ff"))
		text(r.position + Vector2(18, 62), "WAKING", 20, UI.TEXT)
		bar(r.position + Vector2(94, 48), 180, wake, Color("ff7a5a") if wake > 0.6 else UI.AMBER)
		if said_t > 0.0:
			middle(r.position + Vector2(400, 116), said, 30, UI.AMBER, Kit.title)


# ================================================================ the railway
class Train extends Mini:
	## Ninety feet of track. Stop at the end of it, and not after the end of it.
	const RUNS := [["THE 3:33. END OF THE STREET.", 90.0], ["THE 3:35. MAPLE STREET.", 90.0], ["THE 3:37. ONCE MORE, WITH FEELING.", 90.0]]
	const TOL := [7.0, 5.5, 4.0]
	var n := 0
	var at := 0.0
	var speed := 0.0
	var pause := 0.0
	var said := ""
	var good := false
	var started := false
	var chuff := 0.0
	var tries := 0

	func matters() -> int: return 1

	func heads() -> float: return 1.0 if n % 2 == 0 else -1.0

	func step(dt: float) -> void:
		if ended:
			return
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0:
				if good:
					n += 1
				if n >= RUNS.size():
					n = RUNS.size() - 1
					end(1.0 if tries == 0 else 0.8)
					return
				at = 0.0
				speed = 0.0
				started = false
			return
		var s := Controls.stick().x * heads() # the second one goes home, to the left
		if s > 0.2:
			speed = minf(speed + dt * 9.0 * s, 26.0)
			started = true
		elif s < -0.2:
			speed = maxf(speed + dt * 14.0 * s, 0.0)
		else:
			speed = maxf(speed - dt * 0.7, 0.0)
		at += speed * dt
		chuff -= dt * (0.6 + speed * 0.28)
		if chuff <= 0.0 and speed > 0.3:
			chuff = 1.0
			Sound.play("step", -6.0, 0.55)
		var tol: float = TOL[n] * Settings.by(1.6, 1.0)
		if at > 90.0 + tol:
			tell(false, "BUFFERS. WE'VE HIT PARIS.")
			Sound.play("slam")
		elif started and speed <= 0.02 and at > 4.0:
			if absf(at - 90.0) <= tol:
				tell(true, ["RIGHT ON THE LINE, SIR.", "PERFECT. THE DOORS LINE UP.", "SIR. MY VISOR'S LEAKING. FROM THE INSIDE."][n])
				Sound.play("win")
			elif at > 60.0:
				tell(false, "A LITTLE SHORT, SIR. PASSENGERS WILL HAVE TO JUMP.")
				Sound.play("bonk")

	func tell(ok: bool, words: String) -> void:
		good = ok
		said = words
		if not ok: tries += 1
		pause = 2.0
		speed = 0.0

	var room: Scenery
	var train: Scenery

	func _station() -> void:
		room = Scenery.new(self, Vector2(800, 410), 270, {"dim": 0.8})
		room.wall(Color("d8d0b8"), 14, Color("4a7a5a")).ground(Color("4a423c"), 12)
		room.panel(Rect2(-10, -4, 820, 62), Color("201c1c"), 0, 0.3)
		for q: float in [60.0, 610.0]: room.panel(Rect2(q - 4, 74, 138, 42), Color("e8e0c8"), 0, 0.05).panel(Rect2(q, 78, 130, 34), Color("2a4a8a"), 0, 0.08)
		room.prop("metromap", 400, 274)
		for i in 28: room.m.box(room.floor_at(4 + i * 30, 326) + Vector3(0, 0.03, 0), Vector3(0.2, 0.06, 1.1), Color("5a4636"), 1)
		for y: float in [313.0, 334.0]: room.m.box(room.floor_at(400, y) + Vector3(0, 0.09, 0), Vector3(11.0, 0.07, 0.07), Color("9aa0a4"))
		var red := Color("a8382e")
		var b := Kit.Mesher.new().box(Vector3(0, 1.07, 0), Vector3(2.53, 1.63, 1.0), red).soft(Vector3(0, 1.94, 0), Vector3(2.46, 0.2, 1.1), 0.08, Color("e8e0c8"))
		b.box(Vector3(0, 0.82, 0.01), Vector3(2.55, 0.09, 1.0), Color("f0e0b0")).box(Vector3(0, 0.3, 0.02), Vector3(2.55, 0.08, 1.0), red.darkened(0.3))
		for i in 4:
			var x := -0.867 + i * 0.573
			b.box(Vector3(x, 1.36, 0.5), Vector3(0.5, 0.63, 0.03), red.darkened(0.25)).box(Vector3(x, 1.36, 0.51), Vector3(0.42, 0.55, 0.03), Color("ffe6a8"), 0, 0.7)
			for side: float in [-1.0, 1.0]: b.box(Vector3(x + side * 0.165, 1.36, 0.53), Vector3(0.09, 0.55, 0.02), Color("4a7a5a"), 15)
			b.at(Vector3(-0.92 + i * 0.613, 0.17, 0.42), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.17, 0.17, 0.08, Color("4a4e52"), 0, 0, 14).at()
		train = Scenery.alone(self, Kit.show(b.done()), Vector2(230, 180), {"tilt": 8.0})

	func _draw() -> void:
		frame("PUDDING FALLS METRO, No. 1", "%s: %s to go, %s to brake. Stop with the lamp on the line." % ([Controls.key("move")] + (["right", "left"] if heads() > 0.0 else ["left", "right"])))
		var r := Rect2(area.position + Vector2(40, 62), Vector2(800, 410))
		var way := heads()
		if room == null: _station()
		room.show(self, r.position)
		for q: float in [60.0, 610.0]: text(r.position + Vector2(q + 14, 103), "MAPLE ST" if q < 300 else "THE END", 22, Color.WHITE, Kit.bold)
		# feet to pixels: the train's nose goes from 210 to 740
		var nose := r.position.x + (206 + at * 5.9 if way > 0 else 594 - at * 5.9)
		var line := r.position.x + (206 + 531 if way > 0 else 594 - 531)
		var tol: float = TOL[n] * 5.9 * Settings.by(1.6, 1.0)
		draw_rect(Rect2(line - tol, r.position.y + 306, tol * 2, 34), Color(0.4, 0.9, 0.5, 0.45))
		draw_line(Vector2(line, r.position.y + 130), Vector2(line, r.position.y + 342), Color("e8c83a"), 5)
		var y := r.position.y + 176
		var left := nose - 190 if way > 0 else nose
		train.stand(self, Vector2(left + 95, y + 141), r)
		var driver := Rect2(left + 14 + (3 if way > 0 else 0) * 43, y + 18, 32, 40)
		Dolls.bust(self, "Norb", driver.position + Vector2(16, 25), 8.0, {"face": way, "clip": driver})
		for i in 4:
			var w := Vector2(left + 26 + i * 46, y + 128)
			draw_line(w - Vector2.from_angle(at * 1.4 * way + i) * 10, w + Vector2.from_angle(at * 1.4 * way + i) * 10, Color("a8b0b4"), 4)
		draw_circle(Vector2(nose, y + 92), 8, Color("fff6d8"))
		draw_colored_polygon(PackedVector2Array([Vector2(nose, y + 88), Vector2(nose + way * 130, y + 52), Vector2(nose + way * 130, y + 136)]), Color(1, 0.95, 0.75, 0.16))
		middle(r.position + Vector2(400, 40), RUNS[n][0], 24, UI.AMBER, Kit.bold)
		draw_rect(Rect2(r.position + Vector2(0, 356), Vector2(800, 54)), Color(0.05, 0.05, 0.06, 0.8))
		text(r.position + Vector2(20, 390), "%d of 90 feet" % mini(int(at), 90), 22, UI.TEXT)
		text(r.position + Vector2(560, 390), "Speed", 22, UI.TEXT)
		bar(r.position + Vector2(620, 375), 160, speed / 26.0, UI.AMBER)
		if pause > 0.0:
			middle(r.position + Vector2(400, 156), said, 28, Color("2f7a45") if good else Color("b03a2a"), Kit.title)

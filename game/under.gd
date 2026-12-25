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

	func _draw() -> void:
		frame("THE NOISIEST FLOOR IN OHIO", "%s: creep. Only move while he's snoring. Dark boards squeak." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(40, 62), Vector2(800, 410))
		draw_rect(r, Color("4c5a54"))
		for i in 20: draw_rect(Rect2(r.position + Vector2(i * 40, 0), Vector2(20, 300)), Color("536259"))
		var floor_ := r.position.y + 300
		draw_rect(Rect2(r.position + Vector2(0, 292), Vector2(800, 8)), Color("3a2c20"))
		for i in LONG + 2:
			var bad := (i - 1) in BAD
			var q := Rect2(r.position + Vector2(i * 57.2, 300), Vector2(55, 110))
			draw_rect(q, Color("5a3c26") if bad else Color("8a6844"))
			if bad:
				for k in 3: draw_line(q.position + Vector2(12 + k * 15, 14), q.position + Vector2(8 + k * 17, 84), Color("3a2416"), 3)
		# him, in his chair, in the middle
		var c := Vector2(r.position.x + 430, floor_ - 84)
		draw_rect(Rect2(c + Vector2(-62, -70), Vector2(124, 150)), Color("7a5a4a"))
		draw_rect(Rect2(c + Vector2(-78, 6), Vector2(28, 76)), Color("6a4a3c"))
		draw_rect(Rect2(c + Vector2(50, 6), Vector2(28, 76)), Color("6a4a3c"))
		var puff := snore()
		draw_circle(c + Vector2(0, 34), 42 + puff * 5, Color("6a7a5a"))
		var up := pause > 0.0
		draw_circle(c + Vector2(0, -30 - puff * 3), 30, Color("e8c4aa"))
		draw_arc(c + Vector2(0, -34 - puff * 3), 34, PI, TAU, 16, Color("a83a32"), 6)
		for x_: float in [-1.0, 1.0]:
			draw_circle(c + Vector2(x_ * 33, -28 - puff * 3), 13, Color("a83a32"))
			if up: draw_circle(c + Vector2(x_ * 11, -34), 5, Color.BLACK)
			else: draw_line(c + Vector2(x_ * 11 - 6, -33 - puff * 3), c + Vector2(x_ * 11 + 6, -33 - puff * 3), Color("5a3a30"), 3)
		draw_rect(Rect2(c + Vector2(-13, -20 - puff * 3), Vector2(26, 7)), Color("a8a098"))
		if puff > 0.05 and not up:
			for i in 3:
				var k := fmod(clock * 0.8 + i * 0.33, 1.0)
				text(c + Vector2(44 + k * 60, -50 - k * 90), "Z", int(18 + k * 26 * puff + 4), Color(1, 1, 1, (1.0 - k) * puff))
		# the desk he's after
		var d := Vector2(r.position.x + 748, floor_)
		draw_rect(Rect2(d + Vector2(-44, -76), Vector2(96, 10)), Color("6a4a30"))
		for q: float in [-38.0, 40.0]: draw_rect(Rect2(d + Vector2(q, -66), Vector2(8, 66)), Color("6a4a30"))
		draw_rect(Rect2(d + Vector2(-22, -92), Vector2(50, 16)), Color("8a2f36"))
		# Norb, on tiptoe, which is a figure of speech
		var p := Vector2(r.position.x + 34 + x * 57.2, floor_)
		var bob := absf(sin(x * PI)) * 8.0
		var skin := Color("ecc4aa")
		draw_line(p + Vector2(-9, -34), p + Vector2(-13 + bob, -4), skin, 10)
		draw_line(p + Vector2(9, -34), p + Vector2(15 - bob, -4 - bob * 0.5), skin, 10)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-22, -96 - bob), p + Vector2(20, -96 - bob), p + Vector2(32, -30), p + Vector2(-32, -30)]), Color("2b2a30"))
		draw_line(p + Vector2(8, -86 - bob), p + Vector2(38, -92 - bob * 1.6), Color("37353e"), 13)
		draw_circle(p + Vector2(40, -93 - bob * 1.6), 7, skin)
		draw_circle(p + Vector2(0, -106 - bob), 19, Color("6a4a2c"))
		draw_circle(p + Vector2(3, -116 - bob), 18, skin)
		draw_arc(p + Vector2(10, -119 - bob), 6, 0, TAU, 10, Color("201e22"), 2.5)
		if not Worn.on(self, p + Vector2(2, -128 - bob), 60): draw_line(p + Vector2(-28, -131 - bob), p + Vector2(32, -131 - bob), Color("3e3c46"), 7); draw_rect(Rect2(p + Vector2(-16, -154 - bob), Vector2(35, 22)), Color("3e3c46"))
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
		var s := Controls.stick().x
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

	func _draw() -> void:
		frame("PUDDING FALLS METRO, No. 1", "%s: right to go, left to brake. Stop with the lamp on the line." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(40, 62), Vector2(800, 410))
		var way := 1.0 if n % 2 == 0 else -1.0
		draw_rect(r, Color("201c1c"))
		draw_rect(Rect2(r.position + Vector2(0, 60), Vector2(800, 210)), Color("d8d0b8"))
		for i in 21: draw_line(r.position + Vector2(i * 40, 60), r.position + Vector2(i * 40, 270), Color("b8b098"), 2)
		for i in 6: draw_line(r.position + Vector2(0, 60 + i * 42), r.position + Vector2(800, 60 + i * 42), Color("b8b098"), 2)
		for q: float in [60.0, 610.0]:
			draw_rect(Rect2(r.position + Vector2(q, 78), Vector2(130, 34)), Color("2a4a8a"))
			text(r.position + Vector2(q + 14, 103), "MAPLE ST" if q < 300 else "THE END", 22, Color.WHITE, Kit.bold)
		draw_rect(Rect2(r.position + Vector2(0, 316), Vector2(800, 94)), Color("342e2a"))
		for i in 27: draw_rect(Rect2(r.position + Vector2(4 + i * 30, 322), Vector2(14, 16)), Color("5a4636"))
		draw_rect(Rect2(r.position + Vector2(0, 312), Vector2(800, 8)), Color("9aa0a4"))
		# feet to pixels: the train's nose goes from 210 to 740
		var nose := r.position.x + (206 + at * 5.9 if way > 0 else 594 - at * 5.9)
		var line := r.position.x + (206 + 531 if way > 0 else 594 - 531)
		var tol: float = TOL[n] * 5.9 * Settings.by(1.6, 1.0)
		draw_rect(Rect2(line - tol, r.position.y + 306, tol * 2, 34), Color(0.4, 0.9, 0.5, 0.45))
		draw_line(Vector2(line, r.position.y + 130), Vector2(line, r.position.y + 342), Color("e8c83a"), 5)
		var y := r.position.y + 176
		var left := nose - 190 if way > 0 else nose
		draw_rect(Rect2(left, y, 190, 122), Color("a8382e"))
		draw_rect(Rect2(left + 4, y - 9, 182, 12), Color("e8e0c8"))
		draw_rect(Rect2(left, y + 76, 190, 7), Color("f0e0b0"))
		for i in 4:
			var w := Rect2(left + 14 + i * 43, y + 18, 32, 42)
			draw_rect(w, Color("ffe6a8"))
			draw_rect(Rect2(w.position, Vector2(7, 42)), Color("4a7a5a"))
			draw_rect(Rect2(w.position + Vector2(25, 0), Vector2(7, 42)), Color("4a7a5a"))
			if i == (3 if way > 0 else 0): # the driver
				draw_circle(w.position + Vector2(16, 26), 9, Color("ecc4aa"))
				draw_line(w.position + Vector2(4, 16), w.position + Vector2(28, 16), Color("3e3c46"), 5)
		for i in 4:
			var w := Vector2(left + 26 + i * 46, y + 128)
			draw_circle(w, 13, Color("4a4e52"))
			draw_line(w, w + Vector2.from_angle(at * 1.4 * way + i) * 12, Color("a8b0b4"), 4)
		draw_circle(Vector2(nose, y + 92), 8, Color("fff6d8"))
		draw_colored_polygon(PackedVector2Array([Vector2(nose, y + 88), Vector2(nose + way * 130, y + 52), Vector2(nose + way * 130, y + 136)]), Color(1, 0.95, 0.75, 0.16))
		middle(r.position + Vector2(400, 40), RUNS[n][0], 24, UI.AMBER, Kit.bold)
		text(r.position + Vector2(20, 386), "%d of 90 feet" % int(at), 22, UI.TEXT)
		text(r.position + Vector2(560, 386), "Speed", 22, UI.TEXT)
		bar(r.position + Vector2(620, 371), 160, speed / 26.0, UI.AMBER)
		if pause > 0.0:
			middle(r.position + Vector2(400, 156), said, 28, Color("2f7a45") if good else Color("b03a2a"), Kit.title)

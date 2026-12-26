class_name Kitchen
## Small games about food: dipping a tender, and one shift on the nugget line.


# ================================================================ the dip
class Dip extends Mini:
	## Hold to lower the tender into the ranch. Let go when it's in up to the line. Too deep, and it belongs to the ranch now.
	## o: title, want, sauce, color, words (a line for each one), foods (which of FOODS, in order). Nothing's the ranch, with six different things.
	## Each one goes in its own way. long: how long it is; half: half as wide; pace: how fast it goes; wobble: it speeds up and slows down; on: how far it still sinks when he's let go.
	const FOODS := {
		"tender": {"words": "A tender. We begin with respect."},
		"nugget": {"long": 74.0, "half": 32.0, "pace": 0.8, "words": "A nugget. He's short. Think fast."},
		"fry": {"half": 11.0, "pace": 1.7, "c": "f0c850", "bits": "f8dc80", "words": "A fry. He's in a hurry."},
		"ring": {"long": 120.0, "half": 14.0, "wobble": 0.85, "c": "d08a34", "bits": "ecb860", "words": "An onion ring. He can't hold still."},
		"cheese": {"long": 150.0, "half": 22.0, "pace": 0.95, "on": 26.0, "c": "d89a48", "bits": "f0c880", "words": "Mozzarella. He keeps on sinking."},
		"bitten": {"long": 128.0, "words": "The first one again. It's MY bucket."},
		"end": {"long": 60.0, "pace": 0.7, "c": "b87428", "bits": "d89a48"}}
	const ROUND := ["tender", "nugget", "fry", "ring", "cheese", "bitten"]
	var stuck := 0.0 # how far up the sauce got
	var going := 0.0 # it's still sinking: how much further
	var want := 6
	var deep := 0.0 # 0 is out, 1 is gone
	var line := 0.55
	var held := false
	var state := "down" # down, up, gone
	var hold_t := 0.0
	var marks: Array = [] # how each one went
	var said := ""
	var said_t := 0.0

	func matters() -> int: return 2

	func food() -> Dictionary: return FOODS[(o.get("foods", ROUND) as Array)[clampi(marks.size() - (0 if state == "down" else 1), 0, want - 1)]]
	func long() -> float: return food().get("long", 176.0)

	func begin() -> void:
		want = o.get("want", 6)
		line = randf_range(0.4, 0.75)

	func step(dt: float) -> void:
		if ended:
			return
		said_t -= dt
		var press := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		match state:
			"down":
				if press and t > 0.4:
					held = true
					hold_t += dt
					var f := food()
					deep += dt * (0.34 + hold_t * 0.5 + marks.size() * 0.02) * Settings.by(0.75, 1.0) * float(f.get("pace", 1.0)) * 176.0 / long() * (1.0 + float(f.get("wobble", 0.0)) * sin(hold_t * 9.0))
					stuck = minf(deep, 1.0)
					if deep >= 1.0:
						_mark(0, Fresh.of(["It's gone. It belongs to the %s now." % str(o.get("sauce", "ranch")).to_lower(), "I lost it. I lost a GOOD one.", "Tell its family it was delicious."]))
						state = "gone"
						Sound.play("fizz", -4.0, 0.7)
				elif held:
					held = false
					going = float(food().get("on", 0.0)) / long()
					state = "on"
			"on":
				var more := minf(going, dt * 0.55)
				going -= more
				deep = minf(deep + more, 1.0)
				stuck = deep
				if going <= 0.0:
					var off := absf(deep - line) * long() / 176.0
					var k := 3 if off < 0.045 else (2 if off < 0.11 else (1 if off < 0.2 else 0))
					_mark(k, [Fresh.of(["That's a dry end. That's a crime.", "That's not a dip. That's a rumor.", "He barely got his feet wet."]) if deep < line else Fresh.of(["I can taste my own fingers.", "That's soup. You've made soup.", "It's drowned. We should say a few words."]), "Acceptable.", "Good coverage.", Fresh.of(["PERFECT. Frame it.", "It's like it was BORN in there.", "That's a dip they'll talk about.", "Two thirds, and a drip. TEXTBOOK."])][k])
					state = "up"
					Sound.play(["bonk", "tick", "item", "win"][k], -6.0)
			_:
				if state == "up":
					deep = maxf(0.0, deep - dt * 1.4)
				hold_t += dt
				if said_t < 0.3 and not press:
					if marks.size() >= want:
						var sum := 0
						for m: int in marks: sum += m
						Sound.play("win")
						end(clampf(sum / (want * 2.0), 0.0, 1.0), 0.6)
						return
					state = "down"
					deep = 0.0
					stuck = 0.0
					hold_t = 0.0
					line = randf_range(0.35, 0.8)

	func _mark(k: int, words: String) -> void:
		marks.append(k)
		said = words
		said_t = 1.7

	var back: Scenery

	func _draw() -> void:
		frame(o.get("title", "THE DIP"), "Hold %s to lower it. Let go at the line." % Controls.key("use"))
		var at := area.position
		var sauce := Color(o.get("color", "f4f0e2"))
		var cx := area.get_center().x
		if back == null:
			back = Scenery.new(self, Vector2(840, 420), 344, {"dim": 0.45})
			back.wall(Color("7e9a94"), 14, Color("4a5652")).ground(Color("b88a58"), 1) # the table he's doing it on
			back.m.box(back.floor_at(420, 418) + Vector3(0, 0.02, 0), Vector3(3.6, 0.03, 0.9), Color("b8544a"), 5)
		back.show(self, at + Vector2(20, 56))
		var top := at.y + 270.0
		var y := top - long() + deep * long() # where the top of it is, a little under his fingers
		if state != "gone":
			var f := food()
			var l := long()
			var h: float = f.get("half", 26.0)
			var c := Color(f.get("c", "d8983c"))
			var end_ := y + l + 10.0 # the bottom of it
			if f == FOODS.ring:
				var mid := Vector2(cx + sin(t * 9.0) * 5.0, end_ - l / 2.0)
				draw_arc(mid, l / 2.0 - h, 0, TAU, 40, c, h * 2.0)
				for i in 14: draw_circle(mid + Vector2.from_angle(i * TAU / 14.0) * (l / 2.0 - h + (i * 7) % 11 - 5), 5, Color(f.bits))
				if stuck > 0.0 and state != "down": # what stuck
					for i in 41:
						var q := mid + Vector2.from_angle(i * TAU / 41.0) * (l / 2.0 - h)
						if q.y > end_ - stuck * l: draw_circle(q, h + 3.0, sauce)
			else:
				draw_rect(Rect2(cx - h, end_ - l, h * 2.0, l - h), c)
				draw_circle(Vector2(cx, end_ - h), h, c)
				draw_circle(Vector2(cx, end_ - l), h, c)
				var bits := int(l * h / 286.0)
				for i in bits:
					draw_circle(Vector2(cx - h * 0.7 + fmod(i * 17.0, h * 1.45), end_ - l + fmod(i * 47.0, l - h * 0.6)), minf(6.0, h * 0.45), Color(f.get("bits", "eab860")) if i % 2 else c.darkened(0.16))
				if f == FOODS.bitten: # by somebody
					for i in 3: draw_circle(Vector2(cx - 20 + i * 20, end_ + 2), 13, Color("363f3c") if deep < 0.1 else sauce)
				if stuck > 0.0 and state != "down": # what stuck
					var wet := clampf(stuck * l, h, l)
					draw_rect(Rect2(cx - h - 4, end_ - wet, h * 2.0 + 8, wet - h), sauce)
					draw_circle(Vector2(cx, end_ - h), h + 4, sauce)
			var ly := end_ - line * l
			var side := maxf(h, 26.0) + 18.0 if f != FOODS.ring else l / 2.0 + 14.0
			draw_line(Vector2(cx - side, ly), Vector2(cx + side, ly), Color("ff5a4a"), 4)
			for i in 3: draw_line(Vector2(cx - side - 16 - i * 9, ly), Vector2(cx - side - 10 - i * 9, ly), Color("ff5a4a"), 4)
			var by := end_ - l # his fingers have it by the top
			draw_circle(Vector2(cx + 6, by - 30), 24, Color("ecc4aa"))
			draw_circle(Vector2(cx - 22, by - 20), 14, Color("ecc4aa"))
			draw_rect(Rect2(cx - 16, at.y + 56, 44, maxf(0.0, by - 100 - at.y)), Color("2b2a30"))
			draw_rect(Rect2(cx - 50, at.y + 24, 100, 32), Color("121416")) # his hand stops at the edge of the picture
		# the pot, in front
		draw_colored_polygon(PackedVector2Array([Vector2(cx - 150, top + 16), Vector2(cx + 150, top + 16), Vector2(cx + 120, top + 196), Vector2(cx - 120, top + 196)]), Color("5a7a9a"))
		var wave := PackedVector2Array([Vector2(cx - 140, top + 66)])
		for i in 15: wave.append(Vector2(cx - 140 + i * 20, top + 18 + sin(t * 3.0 + i) * (3 + hold_t * 3)))
		wave.append(Vector2(cx + 140, top + 66))
		draw_colored_polygon(wave, sauce)
		if not o.has("sauce"): # chives
			for i in 12: draw_circle(Vector2(cx - 120 + i * 21, top + 32 + (i * 7) % 22), 3, Color("5a9a4a"))
		draw_rect(Rect2(cx - 156, top + 60, 312, 14), Color("6a8aaa"))
		middle(Vector2(cx, top + 142), o.get("sauce", "RANCH"), 24 if o.has("sauce") else 44, Color("f4f0e2"), Kit.title)
		for i in want:
			var p := at + Vector2(60 + i * 40, 92)
			draw_circle(p, 14, Color("1b1e20"))
			if i < marks.size():
				draw_circle(p, 12, [Color("a83a32"), Color("a8803a"), Color("7aa84a"), Color("8affc8")][marks[i]])
		middle(at + Vector2(664, 98), o.words[clampi(marks.size() - (0 if state == "down" else 1), 0, o.words.size() - 1)] if o.has("words") else str(food().words), 20, UI.TEXT, Kit.hand)
		if said_t > 0.0:
			shout(Vector2(cx, at.y + 462), said, 28, UI.TEXT, Kit.bold)


# ================================================================ the line
class Line extends Mini:
	## Four shapes come down the belt. Each goes in its own box: left, up, down, right.
	const SHAPES := ["BONE", "BELL", "BOOT", "BALL"]
	const WAYS := ["left", "up", "down", "right"]
	var belt: Array = [] # [x, shape]
	var next := 0.0
	var good := 0
	var bad := 0
	var running := 0
	var left := 32.0
	var said := "Bone, bell, boot, ball. Bone, bell, boot, ball."
	var said_t := 3.0
	var flash := [0.0, 0.0, 0.0, 0.0]
	var fly: Array = [] # [from, to, how far, shape]

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended:
			return
		left -= dt
		said_t -= dt
		for i in 4: flash[i] = maxf(0.0, flash[i] - dt * 3.0)
		var pace := (120.0 + (32.0 - left) * 5.5) * Settings.by(0.75, 1.0)
		next -= dt * pace
		if next <= 0.0 and left > 3.0:
			next = 118.0
			belt.append([-30.0, randi() % 4])
		for b: Array in belt:
			b[0] += dt * pace
		if not belt.is_empty() and belt[0][0] > 806.0:
			belt.pop_front()
			_miss(Fresh.of(["On the floor. Five seconds! It's still GOOD!", "It got away.", "One for the pigeon.", "It rolled. I saw where. I'll be back for it.", "That one wanted to live."]))
		for f: Array in fly: f[2] += dt * 4.0
		fly = fly.filter(func(f: Array) -> bool: return f[2] < 1.0)
		if left <= 0.0:
			Sound.play("win")
			end(clampf(good / 20.0, 0.0, 1.0), 0.8)

	func _miss(words: String) -> void:
		bad += 1
		running = 0
		said = words
		said_t = 1.4
		Sound.play("bonk", -6.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3:
			return
		for i in 4:
			if e.is_action_pressed("g_" + WAYS[i]):
				get_viewport().set_input_as_handled()
				put(i)
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 4:
				if box(i).has_point(mouse_at(e)): put(i)

	func put(i: int) -> void:
		if belt.is_empty() or belt[0][0] < 90.0:
			return
		var b: Array = belt.pop_front()
		fly.append([area.position + Vector2(20 + b[0], 176), box(i).get_center(), 0.0, b[1]])
		if b[1] == i:
			good += 1
			flash[i] = 1.0
			running += 1
			if running % 8 == 0: poof(box(i).get_center(), "%d IN A ROW" % running, UI.AMBER, 16, "crumb")
			Sound.play("item", -10.0, 0.9 + i * 0.1)
			if good in [6, 13, 20]:
				said = {6: "I'm GOOD at this. Oh no. I'm good at a job.", 13: "Is this what a CAREER is?", 20: "I AM the machine."}[good]
				said_t = 2.0
		else:
			_miss(Fresh.of(["That's a %s. In the %s box. ANARCHY." % [SHAPES[b[1]], SHAPES[i]], "WRONG BOX. Nobody look.", "They'll never know. ...They'll know."]))

	func box(i: int) -> Rect2:
		return Rect2(area.position + Vector2(60 + i * 195, 290), Vector2(170, 130))

	func nugget(at: Vector2, kind: int, s := 1.0) -> void:
		var c := Color("d8983c")
		match kind:
			0:
				draw_line(at + Vector2(-20, 0) * s, at + Vector2(20, 0) * s, c, 20 * s)
				for q: Vector2 in [Vector2(-24, -9), Vector2(-24, 9), Vector2(24, -9), Vector2(24, 9)]: draw_circle(at + q * s, 12 * s, c)
			1:
				draw_colored_polygon(PackedVector2Array([at + Vector2(-12, -22) * s, at + Vector2(12, -22) * s, at + Vector2(28, 20) * s, at + Vector2(-28, 20) * s]), c)
				draw_circle(at + Vector2(0, -20) * s, 13 * s, c)
				draw_circle(at + Vector2(0, 22) * s, 8 * s, c)
			2:
				draw_rect(Rect2(at + Vector2(-20, -26) * s, Vector2(24, 48) * s), c)
				draw_rect(Rect2(at + Vector2(-20, 4) * s, Vector2(46, 20) * s), c)
				draw_circle(at + Vector2(26, 14) * s, 10 * s, c)
			3: draw_circle(at, 26 * s, c)
		for i in 5: draw_circle(at + Vector2(-12 + (i * 11) % 26, -10 + (i * 7) % 20) * s, 3.5 * s, Color("f0c070"))

	var works: Scenery

	func _works() -> void:
		works = Scenery.new(self, Vector2(840, 420), 356, {"dim": 0.6})
		works.wall(Color("76706a"), 10, Color("3e3a36")).ground(Color("6e6a64"), 13)
		works.m.bar(works.wall_at(-10, 24, 0.16), works.wall_at(850, 24, 0.16), 0.09, Color("8a6a4a"))
		works.m.box(works.wall_at(420, 120, 0.1), Vector3(11.6, 1.02, 0.2), Color("3a3a40")).box(works.wall_at(420, 120, 0.12), Vector3(11.6, 0.9, 0.22), Color("26262a"), 13)
		for i in 8: works.m.box(works.wall_at(52 + i * 105, 206, 0.12), Vector3(0.16, 0.7, 0.16), Color("8a8a92"))
		for i in 4: # what they go in
			var r := box(i)
			var c := r.get_center() - area.position - Vector2(20, 56)
			works.m.box(works.wall_at(c.x, c.y, 0.25), Vector3(170 / 75.0, 130 / 75.0 / 0.94, 0.4), Color("b87a4a"), 1).box(works.wall_at(c.x, c.y - 48, 0.3), Vector3(174 / 75.0, 34 / 75.0 / 0.94, 0.42), Color("c04a40"))

	func _draw() -> void:
		frame("NUGGET NATION: LINE ONE OF ONE", "%s sends it: left, up, down, right." % Controls.key("move"))
		var at := area.position
		if works == null: _works()
		works.show(self, at + Vector2(20, 56))
		for i in 16:
			var x := fmod(i * 56.0 + t * 90.0, 868.0)
			draw_line(at + Vector2(20 + minf(x, 836), 140), at + Vector2(20 + minf(x, 836), 212), Color("2c2c30"), 4)
		draw_rect(Rect2(at + Vector2(110, 126), Vector2(700, 100)), Color(UI.GREEN, 0.3), false, 2)
		for i in belt.size():
			var b: Array = belt[i]
			if b[0] > 4.0:
				if i == 0 and b[0] > 90.0: draw_circle(at + Vector2(20 + b[0], 176), 42, Color(UI.GREEN, 0.18))
				nugget(at + Vector2(20 + b[0], 176), b[1])
		edges(Rect2(at + Vector2(20, 56), Vector2(840, 420)))
		for i in 4:
			var r := box(i)
			if flash[i] > 0.0: draw_rect(r, Color(1.0, 0.9, 0.6, flash[i] * 0.35))
			middle(r.position + Vector2(85, 25), SHAPES[i], 24, Color("ffe08a"), Kit.bold)
			nugget(r.position + Vector2(56, 84), i, 0.9)
			var p := r.position + Vector2(128, 84)
			var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.DOWN, Vector2.RIGHT][i]
			draw_colored_polygon(PackedVector2Array([p + d * 20, p + d.orthogonal() * 15 - d * 8, p - d.orthogonal() * 15 - d * 8]), Color("ffe08a"))
		for f: Array in fly:
			nugget((f[0] as Vector2).lerp(f[1], f[2]) - Vector2(0, sin(f[2] * PI) * 40), f[3], 1.0 - f[2] * 0.4)
		text(at + Vector2(560, 40), "%d boxed   %d lost   %d s" % [good, bad, maxi(0, ceili(left))], 26, UI.AMBER, Kit.bold)
		if said_t > 0.0:
			middle(at + Vector2(440, 462), said, 26, UI.TEXT, Kit.bold)

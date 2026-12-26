class_name Camp
## The small games out at Lake Disappointment: rowing in the fog, tipping hats, three cups and a raccoon, and a marshmallow.


# ================================================================ the lake
class Row extends Mini:
	## Row up the lake in the fog, round the logs. Then photograph what's out there.
	var x := 0.0
	var vel := 0.0
	var went := 0.0 # 0 to 1
	var bump := 0.0
	var bumps := 0
	var things: Array = [] # [x, y, kind]
	var next := 1.0
	var said := "It's so quiet out here. I hate it."
	var said_t := 2.4
	var seen := 0.0
	var shot := false
	const DUCKS := ["Decoy. It's a decoy. Whose?", "Paddle! Left paddle! Other LEFT!", "I'm a natural. A natural disaster.", "Was that a log? Do logs blink?"]

	func matters() -> int: return 2

	func step(dt: float) -> void:
		if ended:
			return
		said_t -= dt
		bump = maxf(0.0, bump - dt)
		if went >= 1.0:
			seen += dt
			return
		vel = lerpf(vel, Controls.stick().x * 330.0, 1.0 - exp(-dt * 2.2))
		x = clampf(x + vel * dt, -330, 330)
		var fast := 0.25 if bump > 0.0 else 1.0
		went += dt * 0.045 * fast * Settings.by(1.2, 1.0)
		next -= dt * fast
		if next <= 0.0 and went < 0.92:
			next = randf_range(0.8, 1.25)
			things.append([clampf(x + randf_range(-190, 190), -330, 330), -40.0, randi() % 4])
		for q: Array in things:
			q[1] += dt * 210.0 * fast
			if bump <= 0.0 and absf(q[1] - 400.0) < 34 and absf(q[0] - x) < (70 if q[2] < 2 else 46):
				bump = 0.9
				bumps += 1
				q[1] += 60
				Sound.play("bonk" if q[2] != 3 else "squeak")
				say(DUCKS[mini(q[2], 3)] if q[2] == 3 else Fresh.of(["It hit ME!", "Ow! My BOW! ...My front!", "Who puts a LOG in a lake?"]))
		things = things.filter(func(q: Array) -> bool: return q[1] < 640)
		if went >= 1.0:
			Sound.play("whoosh", -6.0, 0.5)
			say("Oh. Oh, that is NOT a log.")

	func say(s: String) -> void:
		said = s
		said_t = 1.9

	func _input(e: InputEvent) -> void:
		if ended or went < 1.0 or seen < 0.9 or shot or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		if absf(sin(seen * 1.1)) > 0.62:
			shot = true
			Sound.play("camera")
			Sound.play("clue")
			say("GOT IT. It's got a neck. It's got... are those bolts?")
			end(1.0 if bumps < 3 else 0.7, 2.6)
		else:
			Sound.play("camera")
			say("That's water. I've photographed water.")

	var lake: Scenery
	var banks: Array = []
	var ice: Array = [] # in winter, along the banks. It's open where he rows
	var flotsam := [[], [], []] # logs, rocks and ducks: as many as there've ever been at once
	var boat: Node3D
	var neck: Node3D

	func _lake() -> void:
		if lake: lake.view.queue_free()
		banks = []
		flotsam = [[], [], []]
		lake = Scenery.new(self, size, size.y / 2.0, {"tilt": 62.0, "sky": Color("23414e"), "dim": 0.8}).open()
		lake.m.box(Vector3(0, -0.12, 0), Vector3(size.x / 75.0 + 1.0, 0.1, size.y / 75.0 + 6.0), Looker.water(Color("2c5262")), 19, Scenery.OPEN)
		for i in 26: banks.append(lake.prop(["pine", "bush", "tree"][i % 3], 0, 0, {"s": 0.8} if i % 3 == 0 else {}, i * 40.0, [0.7, 1.3, 0.62][i % 3]))
		ice = []
		if Looker.white():
			for i in 34: ice.append(lake.put(Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 0.5 + 0.5 * Looker.speck(i).x, 0.5 + 0.5 * Looker.speck(i).x, 0.04, Color("d4e2ea"), 0, 0, 7).done()), Vector3.ZERO, i * 50.0))
		boat = lake.prop("rowboat", 0, 0, {}, 0, 0.84)
		var me := Person.make("doll", Dolls.him())
		me.pose = "sit"
		me.rotation_degrees.y = 180 # he's meant to be facing the other way, to row. He'd rather see
		me.position = Vector3(0, 0.1, 0.35)
		boat.add_child(me)
		neck = lake.prop("dessie", 0, 0, {}, 90)

	func _log() -> Node3D: return Kit.show(Kit.Mesher.new().bar(Vector3(-0.78, 0, -0.1), Vector3(0.78, 0, 0.1), 0.17, Color("5c4330"), 1, 0, 9).bar(Vector3(0.78, 0, 0.1), Vector3(0.8, 0, 0.1), 0.15, Color("a88858"), 0, 0, 9).bar(Vector3(-0.1, 0, 0), Vector3(0.05, 0.42, 0), 0.05, Color("5c4330"), 1).done())
	func _rock() -> Node3D: return Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3(0.36, 0.27, 0.3), Color("6a6a64"), 14).ball(Vector3(-0.12, 0.12, 0.05), Vector3(0.2, 0.17, 0.18), Color("7c7c74"), 14).done())
	func _duck() -> Node3D: return Scenery.duck(Color("8a6242"), Color("2a6a44"))

	func _draw() -> void:
		if lake == null or lake.size != size: _lake()
		var c := size / 2
		for i in banks.size(): banks[i].position = lake.floor_at(c.x + (-1.0 if i % 2 else 1.0) * (510 + (i * 53) % 60), fposmod(i * 35.5 + went * 3600.0, 923.0) - 60) + Vector3(0, Scenery.HIGH, 0)
		for i in ice.size(): ice[i].position = lake.floor_at(c.x + (-1.0 if i % 2 else 1.0) * (500 + (i * 37) % 110), fposmod(i * 27.1 + went * 3600.0, 923.0) - 60) + Vector3(0, Scenery.HIGH - 0.06, 0)
		var used := [0, 0, 0]
		for q: Array in things:
			var k: int = [0, 0, 1, 2][q[2]]
			if used[k] == flotsam[k].size(): flotsam[k].append(lake.put([_log, _rock, _duck][k].call(), Vector3.ZERO, used[k] * 25.0 - 20.0 if k == 0 else 90.0))
			flotsam[k][used[k]].position = lake.floor_at(c.x + q[0], q[1] + 130) + Vector3(0, Scenery.HIGH, 0)
			used[k] += 1
		for k in 3: for i in flotsam[k].size(): flotsam[k][i].visible = i < used[k]
		boat.position = lake.floor_at(c.x + x + (sin(t * 40.0) * 6.0 if bump > 0.0 else 0.0), 535) + Vector3(0, Scenery.HIGH, 0)
		boat.rotation_degrees = Vector3(0, -vel / 330.0 * 17.0, vel / 330.0 * 5.0)
		neck.visible = went >= 1.0 # there it is
		neck.position = lake.floor_at(c.x + 40, 330) + Vector3(0, Scenery.HIGH - 2.7 + absf(sin(seen * 1.1)) * 2.6, 0)
		lake.again()
		lake.show(self, Vector2.ZERO)
		for i in 60:
			var y := fposmod(i * 97.0 + went * 3600.0, size.y + 40) - 20
			draw_line(Vector2(fmod(i * 211.0, size.x), y), Vector2(fmod(i * 211.0, size.x) + 30.0 + (i * 37) % 70, y), Color(1, 1, 1, 0.07), 3)
		for i in 7: # fog
			var p := Vector2(fposmod(i * 260.0 + t * (14 + i * 3), size.x + 700) - 350, 70 + i * 34 + sin(t * 0.4 + i) * 20)
			for k in 4: draw_circle(p + Vector2(k * 90, sin(k * 2.0) * 20), 110, Color(0.8, 0.88, 0.9, 0.045 + went * 0.03))
		draw_rect(Rect2(24, 22, Kit.bold.get_string_size("THE UNSINKABLE III", HORIZONTAL_ALIGNMENT_LEFT, -1, 32).x + 32, 82 if went < 1.0 else 54), Color(0, 0, 0, 0.6))
		text(Vector2(40, 60), "THE UNSINKABLE III", 32, UI.GREEN, Kit.bold)
		if went < 1.0:
			bar(Vector2(40, 78), 260, went, UI.AMBER)
			draw_rect(Rect2(c.x - 220, size.y - 68, 440, 46), Color(0, 0, 0, 0.6))
			middle(Vector2(c.x, size.y - 36), "%s: row. Watch the logs." % Controls.key("move"), 26, UI.TEXT)
		else:
			middle(Vector2(c.x, size.y - 36), "%s takes the picture. Wait for the neck." % Controls.key("use"), 26, UI.AMBER)
		if said_t > 0.0:
			shout(Vector2(c.x, 150), said, 34, UI.AMBER, Kit.title)
		if shot:
			draw_rect(Rect2(Vector2.ZERO, size), Color(1, 1, 1, clampf(said_t - 1.5, 0, 0.8)))


# ================================================================ the brim
class Tip extends Mini:
	## Two men, two hats. Do not tip first. Do not tip last.
	const FOES := [["BROTHER GERALD", "He sells carpet.", 0.85], ["BROTHER LEN", "He's got a bad hip and a fast hand.", 0.66], ["THE GRAND BRIM", "He's never been out-tipped.", 0.52]]
	var n := 0
	var wait := 2.4
	var owl := false # "now"
	var since := 0.0
	var pause := 0.0
	var said := ""
	var mine := 0.0
	var theirs := 0.0
	var won := false
	var fake := 0.0
	var tries := 0

	func matters() -> int: return 1

	func begin() -> void:
		wait = randf_range(1.8, 3.6)

	func step(dt: float) -> void:
		if ended:
			return
		fake -= dt
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0:
				if won:
					n += 1
				mine = 0.0
				theirs = 0.0
				owl = false
				since = 0.0
				said = ""
				won = false
				wait = randf_range(1.6, 4.2)
				if n >= 3:
					n = 2
					end(1.0 if tries == 0 else 0.8)
			return
		if not owl:
			var was := wait
			wait -= dt
			if n > 0 and was > 1.0 and wait <= 1.0 and randf() < 0.7: # something that isn't an owl
				fake = 0.6
				Sound.play("ribbit")
			if wait <= 0.0:
				owl = true
				Sound.play("hoot")
			return
		since += dt
		if since > float(FOES[n][2]) * Settings.by(1.6, 1.0):
			theirs = 1.0
			lose("TOO SLOW. HE TIPPED. HE TIPPED SO SMOOTHLY.")

	func lose(s: String) -> void:
		said = s
		tries += 1
		pause = 1.9
		Sound.play("bonk")

	func _input(e: InputEvent) -> void:
		if ended or pause > 0.0 or t < 0.4 or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		mine = 1.0
		if owl:
			won = true
			said = ["M'BROTHER.", "M'LEN.", "M'GRAND BRIM."][n]
			pause = 1.7
			Sound.play("win")
		else:
			lose("THAT WAS A FROG. NEVER TIP TO A FROG." if fake > -0.4 and n > 0 else "TOO EAGER. HAVE SOME DIGNITY.")

	func man(at: Vector2, side: float, who: Variant, tip: float) -> void:
		var brim := at + Vector2(side * 58, -52)
		Dolls.bust(self, who, at + Vector2(0, -6), 46.0, {"face": side, "turn": 24.0, "nod": tip * 0.45, "bend": Vector3(tip * 0.2, 0, 0), "right" if side > 0.0 else "left": (at + Vector2(side * 66, 110)).lerp(brim + Vector2(side * 8, 14) * tip, smoothstep(0.0, 0.7, tip))})

	var woods: Scenery
	var bird: Node3D
	var frog: Node3D

	func _woods() -> void:
		woods = Scenery.new(self, Vector2(800, 410), 330, {"sky": Color("141c26"), "night": true, "dim": 0.62})
		woods.ground(Color("3a5034"), 6, 2.0)
		woods.m.ball(woods.far_at(400, 90, 9.0), Vector3(0.66, 0.66, 0.05), Color("e8e4d0"), 0, 0.8)
		for i in 30: woods.m.box(woods.far_at(Looker.speck(i).x * 800, 8 + Looker.speck(i).y * 190, 9.5), Vector3.ONE * 0.035, Color.WHITE, 0, 0.8)
		for i in 14: if absi(i * 61 - 400) > 70: woods.prop("pine", i * 61, 312 + (i * 5 % 3) * 7, {"s": 0.62 + (i * 53 % 7) * 0.035}, i * 50.0)
		var at := woods.over(400, 180, 360)
		woods.m.bar(at + Vector3(-1.3, 0.05, 0), at + Vector3(1.3, -0.05, 0), 0.07, Color("6a4c34"), 1, 0, 7, 0.045).bar(at + Vector3(0.7, 0, 0), at + Vector3(1.05, 0.34, 0), 0.03, Color("6a4c34"), 1)
		var b := Kit.Mesher.new().ball(Vector3(0, 0.34, 0), Vector3(0.3, 0.38, 0.26), Color("a47e58")).ball(Vector3(0, 0.28, 0.12), Vector3(0.2, 0.28, 0.17), Color("cbb08a"), 3)
		b.ball(Vector3(0, 0.68, 0), Vector3(0.3, 0.24, 0.24), Color("a47e58"))
		for x: float in [-1.0, 1.0]:
			b.ball(Vector3(x * 0.13, 0.7, 0.2), Vector3(0.13, 0.13, 0.05), Color("f0e8a0"), 0, 0.5).ball(Vector3(x * 0.13, 0.7, 0.25), Vector3(0.06, 0.065, 0.02), Color("101010"))
			b.bar(Vector3(x * 0.18, 0.82, 0), Vector3(x * 0.26, 1.02, 0), 0.07, Color("8a6848"), 0, 0, 5, 0.01).ball(Vector3(x * 0.27, 0.34, 0.02), Vector3(0.09, 0.3, 0.18), Color("8a6848")).ball(Vector3(x * 0.1, 0.02, 0.12), Vector3(0.07, 0.04, 0.08), Color("e8a83a"))
		b.bar(Vector3(0, 0.66, 0.24), Vector3(0, 0.56, 0.33), 0.045, Color("e8a83a"), 0, 0, 5, 0.01)
		bird = woods.put(Kit.show(b.done()), at + Vector3(0, 0.05, 0.06))
		var f := Kit.Mesher.new().ball(Vector3(0, 0.14, 0), Vector3(0.24, 0.16, 0.2), Color("6ab458")).ball(Vector3(0, 0.1, 0.1), Vector3(0.17, 0.1, 0.13), Color("c8dc98"))
		for x: float in [-1.0, 1.0]: f.ball(Vector3(x * 0.12, 0.3, 0.05), Vector3(0.09, 0.09, 0.08), Color("e0e8a0"), 0, 0.4).ball(Vector3(x * 0.12, 0.3, 0.12), Vector3(0.04, 0.045, 0.02), Color("101010")).ball(Vector3(x * 0.23, 0.05, 0.03), Vector3(0.1, 0.06, 0.12), Color("5a9a4a"))
		frog = woods.put(Kit.show(f.done()), at + Vector3(-0.35, 0.05, 0.06))
		bird.visible = false
		frog.visible = false

	func _draw() -> void:
		frame("THE CHALLENGE OF THE BRIM", "Wait for the owl. Then %s, to tip your hat." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(40, 62), Vector2(800, 410))
		if woods == null: _woods()
		var hoot := owl or pause > 0.0 and since > 0.0
		if hoot != bird.visible or (fake > 0.0 and not hoot) != frog.visible:
			bird.visible = hoot
			frog.visible = fake > 0.0 and not hoot
			woods.again()
		woods.show(self, r.position)
		var branch := r.position + Vector2(400, 176)
		if hoot:
			shout(branch + Vector2(0, -92), "HOO.", 40, UI.AMBER, Kit.title)
		elif fake > 0.0:
			shout(branch + Vector2(0, -92), "RIBBIT.", 32, Color("8aca7a"), Kit.title)
		man(r.position + Vector2(170, 210), 1.0, "Norb", mine)
		man(r.position + Vector2(630, 210), -1.0, ["Brother Gerald", "Brother Len", "The Grand Brim"][n], theirs)
		var foe := "%s. %s" % [FOES[n][0], FOES[n][1]]
		if Settings.large: draw_string(Kit.ui, r.position + Vector2(406, 400), foe, HORIZONTAL_ALIGNMENT_RIGHT, 384, fit(Kit.ui, foe, 20, 380), UI.TEXT)
		else: middle(r.position + Vector2(630, 400), foe, 20, UI.TEXT)
		for i in 3:
			draw_circle(r.position + Vector2((330 if Settings.large else 374) + i * 26, 390), 8, UI.GREEN if i < n or won and i == n else Color("3a4042"))
		if said != "":
			shout(r.position + Vector2(400, 300), said, 30, UI.GREEN if won else Color("ff8a6a"), Kit.title)


# ================================================================ the raccoons
class Cups extends Mini:
	## Three cups, one tender, and a raccoon with very quick hands.
	var where := [0, 1, 2] # which slot each cup is in
	var at := [0.0, 1.0, 2.0]
	var tender := 1
	var n := 0
	var swaps := 0
	var swap: Array = []
	var k := 0.0
	var phase := "show" # show, shuffle, pick, tell
	var clock := 0.0
	var pick := 1
	var said := ""
	var right := false
	const SAY := ["HE HISSED. THAT'S RESPECT.", "HE'S SWEATING. DO THEY SWEAT?", "HE'S PUSHED IT ACROSS. HE'S BOWED."]

	func matters() -> int: return 1

	func begin() -> void:
		deal()

	func deal() -> void:
		Sound.play("chitter", -6.0)
		phase = "show"
		clock = 0.0
		tender = randi() % 3
		swaps = 4 + n * 2
		pick = 1

	func step(dt: float) -> void:
		if ended:
			return
		clock += dt
		match phase:
			"show":
				if clock > 1.5:
					phase = "shuffle"
					swap = []
			"shuffle":
				if swap.is_empty():
					if swaps == 0:
						phase = "pick"
						return
					swaps -= 1
					var a := randi() % 3
					swap = [a, (a + 1 + randi() % 2) % 3]
					k = 0.0
					Sound.play("tick", -8.0, 0.8)
				k += dt * (2.0 + n * 0.75) * Settings.by(0.7, 1.0)
				var a: int = swap[0]
				var b: int = swap[1]
				var e := smoothstep(0.0, 1.0, minf(k, 1.0))
				at[a] = lerpf(where[a], where[b], e)
				at[b] = lerpf(where[b], where[a], e)
				if k >= 1.0:
					var w: int = where[a]
					where[a] = where[b]
					where[b] = w
					at[a] = where[a]
					at[b] = where[b]
					swap = []
			"tell":
				if clock > 1.9:
					if right:
						n += 1
						if n >= 3:
							n = 2
							phase = "over"
							end(1.0)
							return
					deal()

	func _input(e: InputEvent) -> void:
		if ended or phase != "pick":
			return
		if e is InputEventMouseMotion:
			pick = clampi(int((mouse_at(e).x - area.position.x - 140) / 200), 0, 2)
		elif e.is_action_pressed("ui_left") or e.is_action_pressed("g_left"):
			pick = maxi(0, pick - 1)
		elif e.is_action_pressed("ui_right") or e.is_action_pressed("g_right"):
			pick = mini(2, pick + 1)
		elif Mini.pressed(e):
			right = where[tender] == pick
			said = SAY[n] if right else Fresh.of(["EMPTY. HE'S LAUGHING. IT'S A TERRIBLE LAUGH.", "A BOTTLE CAP. HE'S SELLING ME A BOTTLE CAP.", "NOTHING. HE'S ALREADY EATING IT."])
			Sound.play("win" if right else "bonk")
			phase = "tell"
			clock = 0.0
		else:
			return
		get_viewport().set_input_as_handled()

	const FAT := 4.6 # how much bigger he is than the ones who do it for free
	var woods: Scenery
	var him: Node3D
	var cup: Scenery
	var piece: Scenery

	func _woods() -> void:
		woods = Scenery.new(self, Vector2(800, 410), 252, {"sky": Color("141c26"), "night": true, "dim": 0.8})
		woods.open().ground(Color("7a5a40"), 1)
		woods.m.box(Vector3(0, -0.12, -0.02), Vector3(11.0, 0.24, 0.06), Color("8a6a4c"), 1)
		woods.m.box(Vector3(0, -1.4, -6.0), Vector3(24, 0.1, 9.0), Color("2c3c28"), 6)
		for i in 12: woods.put(Kit.prop("pine", {"s": 0.8 + (i * 53 % 7) * 0.05}), Vector3(i * 1.05 - 5.8, -1.4, -5.0 - i % 3), i * 50.0)
		for i in 20: woods.m.box(woods.far_at(Looker.speck(i).x * 800, 6 + Looker.speck(i).y * 110, 12.0), Vector3.ONE * 0.035, Color.WHITE, 0, 0.8)
		var b := Kit.Mesher.new()
		Props9.raccoon(b, Vector3.ZERO, FAT, true)
		him = woods.put(Kit.show(b.done()), Vector3(0, -0.75, -0.75))
		cup = Scenery.alone(self, Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 0.68, 0.47, 1.18, Color("c8452f"), 0, 0, 20).cyl(Vector3(0, 0.3, 0), 0.645, 0.62, 0.13, Color("f0e4c8"), 0, 0, 20).cyl(Vector3.ZERO, 0.72, 0.72, 0.07, Color("a8321f"), 0, 0, 20).done()), Vector2(170, 140), {"tilt": 20.0, "dim": 0.85})
		piece = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(-0.3, 0.16, 0), Vector3(0.28, 0.22, 0), 0.17, Color("d08a30"), 15, 0, 9).ball(Vector3(0.34, 0.24, 0), Vector3(0.2, 0.19, 0.18), Color("e0a040"), 15).ball(Vector3(-0.34, 0.16, 0), Vector3(0.18, 0.16, 0.16), Color("c87e28"), 15).done()), Vector2(170, 140), {"tilt": 20.0})

	func _draw() -> void:
		frame("THREE CUPS AND A RACCOON", "Follow the tender. %s picks a cup." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(40, 62), Vector2(800, 410))
		if woods == null: _woods()
		him.position = Vector3(sin(t * 1.4) * 0.1, Scenery.HIGH - 0.75, -0.75)
		woods.again()
		woods.show(self, r.position)
		var look: float = (at[tender] - 1.0) * 4.0 if phase == "shuffle" else sin(t * 0.8) * 3.0
		for x: float in [-1.0, 1.0]: draw_circle(r.position + woods.dot(him.position - Vector3(0, Scenery.HIGH, 0) + Vector3(x * 0.055, 0.46, 0.237) * FAT) + Vector2(look, 0), 3.5, Color.BLACK)
		var up := 0.0
		if phase == "show": up = sin(clampf(clock / 1.3, 0, 1) * PI)
		if phase == "tell": up = clampf(clock * 4.0, 0, 1)
		for i in 3:
			var back := 0.0
			if swap.size() == 2 and i in swap: back = sin(k * PI) * (16 if i == swap[0] else -16)
			var p := r.position + Vector2(200 + float(at[i]) * 200, 318 + back)
			var lift := up if (phase == "show" and i == tender) or (phase == "tell" and (i == tender or where[i] == pick)) else 0.0
			if i == tender and lift > 0.05:
				piece.stand(self, p + Vector2(0, 40))
			cup.stand(self, p + Vector2(0, 48 - lift * 90))
			if phase == "pick" and where[i] == pick:
				draw_colored_polygon(PackedVector2Array([p + Vector2(-14, -86), p + Vector2(14, -86), p + Vector2(0, -62)]), UI.AMBER)
		for i in 3:
			draw_circle(r.position + Vector2(30 + i * 26, 30), 8, UI.GREEN if i < n or phase == "over" else Color("3a4042"))
		if phase == "tell":
			middle(r.position + Vector2(400, 392), said, 28, UI.GREEN if right else Color("ff8a6a"), Kit.title)


# ================================================================ the fire
class Marsh extends Mini:
	## Golden all over. Turn it, and keep it out of the flames.
	var turn := 0.0
	var high := 0.3 # 0 is in the fire, 1 is far too careful
	var done := [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
	var said := ""
	var lit := 0.0

	func step(dt: float) -> void:
		if ended:
			return
		var s := Controls.stick()
		turn = wrapf(turn + s.x * dt * 3.2, 0, TAU)
		high = clampf(high - s.y * dt * 0.6, 0.0, 1.0)
		var heat := pow(1.0 - high, 2.0) * 0.5 + 0.02
		for i in 8:
			var down := cos(turn + i * TAU / 8.0) # 1 is facing the fire
			if down > 0.0:
				done[i] = minf(1.6, done[i] + dt * heat * down * Settings.by(0.75, 1.0))
		if done.any(func(d: float) -> bool: return d > 1.45) and lit <= 0.0:
			lit = 0.01
			Sound.play("whoosh")
			said = "IT'S ON FIRE. IT'S ON FIRE. IT'S SO PRETTY."
			end(0.2, 2.4)
		if lit > 0.0:
			lit += dt

	func score() -> float:
		var good := 0
		for d: float in done:
			if d > 0.5 and d < 1.1: good += 1
		return good / 8.0

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5 or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		var k := score()
		said = "PERFECT. IT'S THE BEST THING I'VE EVER MADE. IT'S THE ONLY THING I'VE EVER MADE." if k > 0.85 else "GOLDEN. MOSTLY. LIKE ME." if k > 0.5 else "IT'S A COLD PILLOW." if (done.max() as float) < 0.5 else "IT'S GOT CHARACTER. AND ASH."
		Sound.play("win" if k > 0.5 else "bonk")
		end(k, 2.4)

	var woods: Scenery

	func _draw() -> void:
		frame("MARSHMALLOW", "%s: turn it, raise it and lower it. %s: it's done." % [Controls.key("move"), Controls.key("use")])
		var c := area.get_center()
		var r := Rect2(area.position + Vector2(40, 62), Vector2(800, 410))
		if woods == null:
			woods = Scenery.new(self, r.size, 300, {"sky": Color("0e1218"), "night": true, "dim": 0.75})
			woods.ground(Color("3a4a34"), 6, 3.0)
			for i in 40: woods.m.box(woods.far_at(Looker.speck(i).x * 800, 6 + Looker.speck(i).y * 200, 9.5), Vector3.ONE * 0.035, Color.WHITE, 0, 0.8)
			for i in 13: woods.prop("pine", i * 68, 270 + (i * 5 % 3) * 9, {"s": 0.6 + (i * 53 % 7) * 0.04}, i * 50.0)
			for i in 15: woods.m.ball(woods.floor_at(400 + cos(i * TAU / 15.0) * 215, 372 + sin(i * TAU / 15.0) * 28), Vector3(0.36, 0.25, 0.28), Color("7a766c").darkened(i % 3 * 0.1), 14)
			for i in 6: woods.m.bar(woods.floor_at(240 + i * 64, 388) + Vector3(0, 0.08, 0), woods.floor_at(300 + i * 40, 360) + Vector3(0, 0.45, 0), 0.12, Color("4a3424"), 1)
			woods.prop("logseat", 90, 346, {}, 24)
			woods.m.light(woods.floor_at(400, 372) + Vector3(0, 1.2, 0.3), Color("ff9a4a"), 2.6, 9.0)
		woods.show(self, r.position)
		Dolls.draw(self, "Norb", r.position + Vector2(716, 404), 1.7, {"face": -1.0, "left": r.position + Vector2(666, 288 - high * 50), "right": r.position + Vector2(676, 296 - high * 50), "tint": Color("ffd8b0"), "clip": r})
		for i in 13:
			var x := c.x - 180 + i * 30
			var h := 80 + sin(t * (5 + i % 4) + i * 2.0) * 26 + (30 if i % 3 == 0 else 0)
			var tongue := PackedVector2Array()
			for k in 17: # up one side and down the other, thin at the tip
				var up := 1.0 - absf(k / 8.0 - 1.0)
				tongue.append(Vector2(x + (30.0 if k > 8 else -30.0) * pow(1.0 - up, 0.7) + sin(t * 6 + i + up * 2.0) * 12 * up, area.end.y - 70 - h * up))
			draw_colored_polygon(tongue, Color(1.0, 0.45 + (i % 3) * 0.15, 0.15, 0.75))
		var p := Vector2(c.x, area.end.y - 190 - high * 170)
		draw_line(p, area.position + Vector2(716, 344 - high * 50), Color("6a4a30"), 8)
		for i in 8:
			var a := PI / 2 - (turn + i * TAU / 8.0)
			var d: float = done[i]
			var col := Color("f8f4ea").lerp(Color("d89a4a"), clampf(d / 0.75, 0, 1)).lerp(Color("1a1412"), clampf((d - 1.0) / 0.4, 0, 1))
			var slice := PackedVector2Array([p])
			for k in 7: slice.append(p + Vector2.from_angle(a - 0.4 + k * 0.1334) * 61)
			draw_colored_polygon(slice, col)
		draw_circle(p, 34, Color(1, 1, 0.95, 0.12))
		if lit > 0.0:
			for i in 9: draw_circle(p + Vector2(sin(t * 9 + i * 2) * 40, -20 - fmod(t * 120 + i * 21, 110)), 24 - i, Color(1.0, 0.5 + i * 0.04, 0.1, 0.6))
		if said != "":
			middle(Vector2(c.x, area.position.y + 110), said, 25, UI.AMBER, Kit.title)

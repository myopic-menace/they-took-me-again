class_name WvRoute
extends RefCounted
## The spare bus at the station. It hasn't got any gas, and it isn't going anywhere. Norb sits in the driver's seat, and Virgil, who drove
## the Number 9 for twenty two years, reads him the route from the station window. He still leans on the corners: that's the way to turn.
## The route's always the same, so in the end he can do it without looking. How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_route"): runs (how many he's finished), best (out of STOPS.size()), told.

const MEDALS := {"wv_route": ["The Whole Number 9", "I've driven the entire route, by heart, with a clean record. I never left the lot.", "Drive the spare bus at the station until Virgil's happy with it."]}
const NEWS := {"wv_route": {"when": ["bowl", 7], "in": "pudding", "thing": "wv_bus", "say": ["A spare bus is open", "At the bus station. The door's folded back, and there's nobody in the driver's seat."], "c": "e8907a"}}
const FACTS := [["@Virgil", "He keeps the horn button in his shirt pocket. They let him have it when he left. The new horn's just a sticker."],
	"A bus has a bigger steering wheel so that the driver can lean on it and think. It isn't in the manual."]
## What comes along, and what to do there: -1 is left, 1 is right, 0 is a stop.
const STOPS := [["The mattress store", 1], ["The big elm", -1], ["Lady with a harp", 0], ["The dog on the porch", -1], ["The low bridge", 1], ["The twins", 0],
	["The church", 1], ["The yellow house", -1], ["The dip", -1], ["Man with a lamp", 0], ["The feed store", 1], ["The depot", 0]]
const SAYS := { # Virgil, over the radio, when there's something to say about one of them
	"The mattress store": ["Mattress store. There's a sale. There's always a sale.", "Mattress store. Everything must go. It didn't."], "The big elm": ["That's the big elm.", "The elm. Duck, if you've got the tall one."],
	"Lady with a harp": ["Lady with a harp. Give her a minute.", "There's the harp. She pays for two."], "The dog on the porch": ["Dog on the porch. He'll look up.", "The dog. Wave, or he frets."],
	"The low bridge": ["Low bridge. We fit. We've always fit.", "Bridge. Breathe in."], "The twins": ["That's the twins. One gets on.", "The twins. The other one, today."],
	"The church": ["There's the church. Ten and two, son.", "Church. Quiet, on a Sunday."], "The yellow house": ["Yellow house.", "The yellow house. It was green, my first year."],
	"The dip": ["Here's the dip. Somebody always says \"whee\".", "The dip. ...Whee."], "Man with a lamp": ["Man with a lamp.", "Man with the lamp. He's still got it."],
	"The feed store": ["Feed store. Nearly home.", "Feed store. You can smell it. You can't, but you can."], "The depot": ["And the depot. Doors.", "The depot. Set her down easy."]}


static func box() -> Dictionary: return Extras.box("wv_route")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "wv_route" and box().get("told", false)
static func left() -> Array: return [["Times around Route 9", mini(num("runs"), 3), 3, "The spare bus at the station. Lean when Virgil leans.", "There's an empty bus at the station."]] if G.did("files") and num("runs") > 0 else []
static func verb(id: String) -> String: return ("Look in the spare bus" if num("runs") == 0 else "Drive Route 9") if id == "wv_bus" else ""


static func use(s: Story, id: String) -> bool:
	if id != "wv_bus" or G.hero != "Norb": return false
	var g := s.g
	if not g.robot and (g.hour < 5.0 or not g.place.folk.has("Virgil") or WeeHours.away(g.place.folk.Virgil)):
		g.bark("The radio's off, and there's nobody in the window. I'm not driving a bus that nobody knows about.")
		return true
	var run := num("runs")
	if run == 0 and not box().get("in_", false):
		await g.talk([["Norb", "It's open. I'm only going to sit. I want to see what HE sees."], ["Virgil, on the radio", "Number 9, this is the station."], ["Norb", "I didn't touch anything."], ["Virgil, on the radio", "You've got your seat too far back."],
			["Norb", "Where are you?"], ["Virgil, on the radio", "In the window. Straight ahead of you. ...There's no gas in her, son. There's no engine, either. So where are we going?"], ["Norb", "...Route 9?"], ["Virgil, on the radio", "Then watch me. When I lean, you turn. When I put my hand up, that's a stop, and you get the doors."]])
		box()["in_"] = true
		G.save()
	elif run == 1: await g.talk([["Virgil, on the radio", "Again? All right. I'll be a little slower on the lean. You ought to be learning the road by now."]])
	elif run == 2: await g.talk([["Virgil, on the radio", "I've got a kettle on. I might not be in the window the whole way."], ["Norb", "Who's going to lean?"], ["Virgil, on the radio", "You know the road, son. I'll say what's coming up."]])
	var m := Drive.new({"run": mini(run, 3)})
	m.set_meta("once", true)
	await g.play(m)
	if m.quit: return true
	box()["best"] = maxi(num("best"), m.good)
	if m.good < m.need():
		G.save()
		await g.talk([Fresh.of([["Virgil, on the radio", "We're in a flower bed, son. It's all right. My first week, I was in most of them."], ["Virgil, on the radio", "Well, we got somewhere. Couldn't tell you where. Take her around again."], ["Virgil, on the radio", "That's the wrong side of the river. I didn't know she could DO that."]])])
		return true
	box()["runs"] = run + 1
	match run:
		0: await g.talk([["Virgil, on the radio", "Four minutes early. I never once got her in early."], ["Norb", "There wasn't any traffic."], ["Virgil, on the radio", "No. It's a nice time of day for it."]])
		1: await g.talk([["Norb", "The man with the lamp. Where does he GO with it?"], ["Virgil, on the radio", "To his sister's. Then he brings it home. It was twelve years before I asked."], ["Norb", "And?"], ["Virgil, on the radio", "She likes to read in the evening. He likes to read at night."]])
		2:
			box()["told"] = true
			G.save()
			await g.talk([["Virgil, on the radio", "I wasn't in the window from the church on."], ["Norb", "I know. I was watching the window."], ["Virgil, on the radio", "You got the dip."], ["Norb", "I went \"whee\"."], ["Virgil, on the radio", "I heard. I was in the kitchen with a cup in each hand, and I leaned."],
				["Virgil, on the radio", "There's a coffee can under your seat. Fares that rolled. Twenty two years. You take that, driver."]])
			Sound.play("win", -6.0)
			Purse.earn(g, 9, "Fares that rolled under the seat.")
			return true
		_: await g.talk([Fresh.of([["Virgil, on the radio", "On time. That'll do, driver."], ["Virgil, on the radio", "The harp lady says you're smoother than I was. She isn't real today, but she'd say it."], ["Virgil, on the radio", "Same time tomorrow? It's always the same time."]])])
	Purse.earn(g, 3 if run < 2 else 2, "Driver's pay, for Route 9.")
	G.save()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	g.set_hour(11.0, true)
	await g.go("pudding", "cv_bus_in")
	CvTown.people(g.place)
	if not g.place.things.has("wv_bus"):
		push_error("ROBOT FAILED: there's no bus to sit in")
		return
	for i in 4: await s.use("wv_bus")
	if not medal("wv_route"): push_error("ROBOT FAILED: three times around, and he still can't drive")
	for run in 4: # somebody who does as he's told gets there, and somebody who does nothing doesn't
		for who in 2:
			var m := Drive.new({"run": run})
			m.begin()
			m.deaf = true
			var n := 0
			while not m.done_ and n < 4000:
				n += 1
				m.step(0.05)
				if who == 0 and m.open_ and m.life > 0.45: m.answer(STOPS[m.at_][1])
			if not m.done_: push_error("ROBOT FAILED: a bus ride that never ends")
			if (m.good >= m.need()) != (who == 0): push_error("ROBOT FAILED: run %d, %d of %d right" % [run, m.good, STOPS.size()])
			m.free()


# ================================================================ the drive
class Drive extends Mini:
	## o.run: 0 he leans early, 1 later, 2 and on he's gone from the window after the church, so it's by heart.
	var at_ := -1
	var life := 0.0 # since this one came up
	var long := 2.4 # how long there is for it
	var gap := 1.6 # till the next one
	var open_ := false
	var good := 0
	var line := ""
	var word := ""
	var word_c := UI.GREEN
	var lean := 0.0 # Virgil's
	var hand := 0.0
	var turn := 0.0 # the wheel
	var goal := 0.0
	var doors := 0.0
	var bump := 0.0
	var road := 0.0
	var quit := false
	var done_ := false
	var deaf := false # for the test: it isn't in the game

	func need() -> int: return [7, 8, 8, 8][clampi(int(o.get("run", 0)), 0, 3)]
	func away() -> bool: return int(o.get("run", 0)) >= 2 and at_ >= 6
	func when() -> float: return [0.1, 0.75, 0.75, 0.75][clampi(int(o.get("run", 0)), 0, 3)]
	func begin() -> void: line = "Nice and easy. Out of the lot."

	func auto() -> void:
		good = WvRoute.STOPS.size()
		done_ = true
		end()

	func _next() -> void:
		at_ += 1
		if at_ >= WvRoute.STOPS.size():
			done_ = true
			if not deaf: end(1.0 if good >= need() else 0.3, 0.6)
			return
		var l: Array = WvRoute.SAYS[WvRoute.STOPS[at_][0]]
		line = l[mini(int(o.get("run", 0)), 1)]
		life = 0.0
		long = Settings.by(3.6, [2.9, 2.6, 2.5, 2.2][clampi(int(o.get("run", 0)), 0, 3)])
		open_ = true
		word = ""

	func answer(way: int) -> void:
		if not open_: return
		open_ = false
		var right: int = WvRoute.STOPS[at_][1]
		goal = way * 1.0
		if way == 0: doors = 1.0
		gap = 1.15
		if way == right:
			good += 1
			word = Fresh.of(["Clean.", "Smooth.", "Right on it.", "Like butter."]) if way != 0 else Fresh.of(["Doors.", "Watch your step.", "Good afternoon."])
			word_c = UI.GREEN
			Sound.play("door" if way == 0 else "item", -8.0)
		else: _wrong("That's a stop. You turned." if right == 0 else "You opened the doors on a corner." if way == 0 else "That's somebody's lawn.")

	func _wrong(s: String) -> void:
		word = s
		word_c = Color("ff9a8a")
		bump = 1.0
		Sound.play("bonk", -6.0)
		gap = 1.5

	func step(dt: float) -> void:
		road += dt * (0.25 if doors > 0.3 else 1.0)
		turn = lerpf(turn, goal, minf(1.0, dt * 6.0))
		if not open_: goal = move_toward(goal, 0.0, dt * 1.4)
		doors = move_toward(doors, 0.0, dt * 0.8)
		bump = move_toward(bump, 0.0, dt * 1.6)
		var way: int = WvRoute.STOPS[at_][1] if at_ >= 0 and at_ < WvRoute.STOPS.size() else 0
		var now := open_ and life > when() and not away()
		lean = lerpf(lean, way * 1.0 if now else 0.0, minf(1.0, dt * 5.0))
		hand = lerpf(hand, 1.0 if now and way == 0 else 0.0, minf(1.0, dt * 7.0))
		if done_: return
		if open_:
			life += dt
			if life >= long:
				open_ = false
				_wrong("She's waving. She's a long way BEHIND us." if way == 0 else "That was the corner, back there.")
			return
		gap -= dt
		if gap <= 0.0: _next()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			quit = true
			end(0.0)
		elif e.is_action_pressed("g_left"): answer(-1)
		elif e.is_action_pressed("g_right"): answer(1)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: # the left of the glass, the right of it, or the wheel
			var x := mouse_at(e).x - area.get_center().x
			answer(0 if absf(x) < 130.0 else -1 if x < 0.0 else 1)
		elif e.is_action_pressed("g_use"): answer(0)
		else: return
		get_viewport().set_input_as_handled()

	var station: Scenery
	var dash: Scenery
	var wheel: Scenery
	var stick: Scenery # for the doors

	func _station() -> void: # its wall, which is all there is to see
		station = Scenery.new(self, Vector2(1000, 340), 330, {"tilt": 0.0, "dim": 0.95})
		station.m.box(station.wall_at(500, 170, -0.05), Vector3(13.6, 4.8, 0.1), Color("a4604a"), 2)
		for x: float in [150.0, 850.0]:
			station.panel(Rect2(x - 70, 86, 140, 150), Color("e8dcc0"), 0, 0.08).panel(Rect2(x - 60, 96, 120, 130), Color("4a5a6a"), 0, 0.12).panel(Rect2(x - 3, 96, 6, 130), Color("e8dcc0"), 0, 0.15)
		station.panel(Rect2(382, 66, 236, 166), Color("e8dcc0"), 0, 0.1).panel(Rect2(392, 76, 216, 146), Color("f0c878"), 0, 0.12, 0.35)
		station.panel(Rect2(554, 92, 40, 54), Color("d8a858"), 0, 0.15) # the map of the route, on the wall behind him
		var way := [Vector2(560, 138), Vector2(566, 118), Vector2(580, 122), Vector2(588, 100)]
		for i in 3: station.m.bar(station.wall_at(way[i].x, way[i].y, 0.17), station.wall_at(way[i + 1].x, way[i + 1].y, 0.17), 0.02, Color("8a3a34"))
		station.m.soft(station.wall_at(500, 190, 0.2), Vector3(0.86, 0.9, 0.16), 0.08, Color("6a4a34")) # his chair
		station.panel(Rect2(376, 220, 248, 14), Color("c8b898"), 0, 0.4)
		dash = Scenery.new(self, Vector2(832, 426), 300, {"tilt": 24.0, "clear": true, "dim": 0.9})
		dash.m.box(dash.wall_at(416, 372, 0.3), Vector3(11.4, 1.9, 0.5), Color("4a4e54")).soft(dash.wall_at(416, 306, 0.5), Vector3(11.4, 0.2, 0.7), 0.06, Color("64686e"))
		for x: float in [0.0, 832.0]: dash.m.box(dash.wall_at(x, 190, 0.4), Vector3(0.6, 6.0, 0.3), Color("3a3d42"))
		dash.m.box(dash.wall_at(416, 2, 0.4), Vector3(11.4, 0.42, 0.3), Color("3a3d42"))
		for i in 3: dash.m.at(dash.wall_at(560 + i * 42, 352, 0.6), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.2, 0.2, 0.06, Color("c8ccd0"), 0, 0, 18).cyl(Vector3(0, 0.05, 0), 0.17, 0.17, 0.03, Color("16181a"), 0, 0, 18).at().bar(dash.wall_at(560 + i * 42, 352, 0.72), dash.wall_at(552 + i * 46, 344, 0.72), 0.014, Color("ff8a5a"), 0, 0.6)
		var b := Kit.Mesher.new()
		for i in 28: b.bar(Vector3(cos(i * TAU / 28.0) * 1.38, 1.7333 + sin(i * TAU / 28.0) * 1.38, 0), Vector3(cos((i + 1) * TAU / 28.0) * 1.38, 1.7333 + sin((i + 1) * TAU / 28.0) * 1.38, 0), 0.1, Color("1c1e22"), 0, 0, 8)
		for i in 3: b.bar(Vector3(0, 1.7333, 0), Vector3(cos(PI / 2 + (i - 1) * 1.15) * 1.34, 1.7333 + sin(PI / 2 + (i - 1) * 1.15) * 1.34, 0), 0.07, Color("2a2d32"))
		b.at(Vector3(0, 1.7333, 0.05), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.36, 0.3, 0.1, Color("30343a"), 0, 0, 20).at()
		for x: float in [-1.0, 1.0]: # and his hands
			var h := Vector3(x * 1.1, 1.7333 + 0.84, 0.1)
			b.ball(h, Vector3(0.2, 0.18, 0.16), Color("ecc4aa")).bar(h + Vector3(x * 0.1, -0.1, 0), h + Vector3(x * 0.34, -1.1, 0.1), 0.17, Color("2b2a30"), 15, 0, 10, 0.24)
			for k in 3: b.ball(h + Vector3(x * -0.02 + (k - 1) * 0.09, 0.1, 0.12), Vector3(0.06, 0.1, 0.06), Color("f0ccb4"))
		wheel = Scenery.alone(self, Kit.show(b.done()), Vector2(300, 280), {"tilt": 0.0})
		stick = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(0, 0.1, 0), Vector3(0, 0.98, 0), 0.05, Color("b8bcc0")).ball(Vector3(0, 1.02, 0), Vector3.ONE * 0.17, Color("c83a34")).ball(Vector3(0, 0.12, 0), Vector3.ONE * 0.13, Color("2a2d32")).done()), Vector2(130, 110), {"tilt": 0.0})

	func _draw() -> void:
		frame("ROUTE 9", "%s %s: turn   %s: doors   %s: leave" % [Controls.key("left"), Controls.key("right"), Controls.key("use"), Controls.key("back")])
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 426))
		if station == null: _station()
		var sway := turn * -46.0
		var shake := sin(t * 60.0) * bump * 7.0 + sin(road * 9.0) * 1.2
		var see := Rect2(r.position, Vector2(r.size.x, 304))
		station.stand(self, r.position + Vector2(416 + sway, 330 + shake), see)
		_window(Vector2(r.get_center().x + sway, r.position.y + 132 + shake))
		# the dashboard, the doors' lever and the wheel
		dash.show(self, r.position)
		var hub := Vector2(r.get_center().x, r.position.y + 420)
		wheel.turned(self, hub, turn * 0.9, Vector2(0, 140), r)
		var lever := r.position + Vector2(716, 408)
		draw_set_transform(lever, -0.5 + doors * 1.0)
		stick.stand(self, Vector2(0, 10), Rect2())
		draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(r.position + Vector2(64, 330), Vector2(180, 62)), Color("14161a"))
		middle(r.position + Vector2(154, 354), "Corners and stops", 17, UI.DIM)
		middle(r.position + Vector2(154, 382), "%d of %d" % [good, WvRoute.STOPS.size()], 24, UI.AMBER, Kit.bold)
		if open_: # how long there is
			bar(Vector2(r.get_center().x - 120, r.position.y + 276), 240, 1.0 - life / long, UI.AMBER)
		if line != "": shout(Vector2(r.get_center().x, r.position.y + 48), line, 23, Color("ffe6b0"))
		if word != "": shout(Vector2(r.get_center().x, r.position.y + 258), word, 25, word_c, Kit.bold)

	## The station's window, and Virgil in it, in his chair.
	func _window(c: Vector2) -> void:
		if away():
			var puff := fmod(t * 0.5, 1.0)
			draw_circle(c + Vector2(-78 + sin(t * 2.0) * 3, 40 - puff * 40), 7 + puff * 6, Color(1, 1, 1, 0.5 * (1.0 - puff)))
		else:
			Dolls.bust(self, "Virgil", c + Vector2(lean * 30.0, 14), 23.0, {"tip": lean * 0.5, "right": c + Vector2(46, 60).lerp(Vector2(58, -34), hand), "clip": Rect2(c + Vector2(-108, -56), Vector2(216, 144))})

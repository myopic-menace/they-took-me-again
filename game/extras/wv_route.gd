class_name WvRoute
extends RefCounted
## The spare bus at the station. It hasn't got any gas, and it isn't going anywhere. Norb sits in the driver's seat, and Virgil, who drove
## the Number 9 for twenty two years, reads him the route from the station window. He still leans on the corners: that's the way to turn.
## The route's always the same, so in the end he can do it without looking. How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_route"): runs (how many he's finished), best (out of STOPS.size()), told.

const MEDALS := {"wv_route": ["The Whole Number 9", "I've driven the entire route, by heart, with a clean record. I never left the LOT.", "Drive the spare bus at the station until Virgil's happy with it."]}
const NEWS := {"wv_route": {"when": ["bowl", 7], "in": "pudding", "thing": "wv_bus", "say": ["A spare bus is open", "At the bus station. The door's folded back, and there's nobody in the driver's SEAT."], "c": "e8907a"}}
const FACTS := [["@Virgil", "He keeps the horn button in his shirt pocket. They let him have it when he left. The new horn's just a STICKER."],
	"A bus has a bigger steering wheel so that the driver can lean on it and think. It isn't in the MANUAL."]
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
		await g.talk([["Norb", "It's open. I'm only going to sit. I want to see what HE sees."], ["Virgil, on the radio", "Number 9, this is the station."], ["Norb", "I didn't touch ANYTHING."], ["Virgil, on the radio", "You've got your seat too far back."],
			["Norb", "Where are you?"], ["Virgil, on the radio", "In the window. Straight ahead of you. ...There's no gas in her, son. There's no engine, either. So where are we going?"], ["Norb", "...Route 9?"], ["Virgil, on the radio", "Then watch me. When I lean, you turn. When I put my hand up, that's a stop, and you get the doors."]])
		box()["in_"] = true
		G.save()
	elif run == 1: await g.talk([["Virgil, on the radio", "Again? All right. I'll be a little slower on the lean. You ought to be learning the road by now."]])
	elif run == 2: await g.talk([["Virgil, on the radio", "I've got a kettle on. I might not be in the window the whole way."], ["Norb", "Who's going to LEAN?"], ["Virgil, on the radio", "You know the road, son. I'll say what's coming up."]])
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
		0: await g.talk([["Virgil, on the radio", "Four minutes early. I never once got her in early."], ["Norb", "There wasn't any TRAFFIC."], ["Virgil, on the radio", "No. It's a nice time of day for it."]])
		1: await g.talk([["Norb", "The man with the lamp. Where does he GO with it?"], ["Virgil, on the radio", "To his sister's. Then he brings it home. It was twelve years before I asked."], ["Norb", "And?"], ["Virgil, on the radio", "She likes to read in the evening. He likes to read at night."]])
		2:
			box()["told"] = true
			G.save()
			await g.talk([["Virgil, on the radio", "I wasn't in the window from the church on."], ["Norb", "I know. I was watching the WINDOW."], ["Virgil, on the radio", "You got the dip."], ["Norb", "I went \"whee\"."], ["Virgil, on the radio", "I heard. I was in the kitchen with a cup in each hand, and I leaned."],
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
		else: _wrong("That's a STOP. You turned." if right == 0 else "You opened the doors on a corner." if way == 0 else "That's somebody's lawn.")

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

	func _draw() -> void:
		frame("ROUTE 9", "%s %s: turn   %s: doors   %s: leave" % [Controls.key("left"), Controls.key("right"), Controls.key("use"), Controls.key("back")])
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 426))
		draw_rect(r, Color("8a5a48")) # the station's wall, which is all there is to see
		var sway := turn * -46.0
		var shake := sin(t * 60.0) * bump * 7.0 + sin(road * 9.0) * 1.2
		for y in 13:
			for x in 13:
				var b := Rect2(r.position + Vector2(-60 + x * 82 + (41 if y % 2 else 0) + sway, y * 26 + shake), Vector2(78, 22)).intersection(r)
				if b.size.x > 0 and b.size.y > 0: draw_rect(b, Color("9a6650") if (x * 7 + y * 3) % 5 else Color("a4705a"))
		_window(Vector2(r.get_center().x + sway, r.position.y + 132 + shake))
		draw_rect(Rect2(r.position, Vector2(r.size.x, 16)), Color("2a2c30"))
		for x: float in [0.0, r.size.x - 22]: draw_rect(Rect2(r.position + Vector2(x, 0), Vector2(22, r.size.y)), Color("2a2c30"))
		# the dashboard, the doors' lever and the wheel
		draw_rect(Rect2(r.position + Vector2(0, 300), Vector2(r.size.x, 126)), Color("3a3d42"))
		draw_rect(Rect2(r.position + Vector2(0, 300), Vector2(r.size.x, 8)), Color("54585e"))
		var hub := Vector2(r.get_center().x, r.position.y + 420)
		draw_arc(hub, 104, PI, TAU, 40, Color("16181a"), 17.0)
		for i in 3:
			var a := -PI / 2 + turn * 0.9 + (i - 1) * 1.15
			draw_line(hub, hub + Vector2.from_angle(a) * 100, Color("16181a"), 11.0)
		draw_circle(hub, 27, Color("24272b"))
		draw_rect(Rect2(r.position + Vector2(0, 422), Vector2(r.size.x, 18)), Color("121416"))
		var lever := r.position + Vector2(716, 408)
		draw_line(lever, lever + Vector2.from_angle(-PI / 2 - 0.5 + doors * 1.0) * 66, Color("b8bcc0"), 8.0)
		draw_circle(lever + Vector2.from_angle(-PI / 2 - 0.5 + doors * 1.0) * 66, 13, Color("c83a34"))
		draw_rect(Rect2(r.position + Vector2(64, 330), Vector2(180, 62)), Color("14161a"))
		middle(r.position + Vector2(154, 354), "Corners and stops", 17, UI.DIM)
		middle(r.position + Vector2(154, 382), "%d of %d" % [good, WvRoute.STOPS.size()], 24, UI.AMBER, Kit.bold)
		if open_: # how long there is
			bar(Vector2(r.get_center().x - 120, r.position.y + 276), 240, 1.0 - life / long, UI.AMBER)
		if line != "": shout(Vector2(r.get_center().x, r.position.y + 48), line, 23, Color("ffe6b0"))
		if word != "": shout(Vector2(r.get_center().x, r.position.y + 258), word, 25, word_c, Kit.bold)

	## The station's window, and Virgil in it, in his chair.
	func _window(c: Vector2) -> void:
		draw_rect(Rect2(c + Vector2(-118, -66), Vector2(236, 166)), Color("e8dcc0"))
		draw_rect(Rect2(c + Vector2(-108, -56), Vector2(216, 146)), Color("f0c878"))
		draw_rect(Rect2(c + Vector2(54, -40), Vector2(40, 54)), Color("d8a858")) # the map of the route, on the wall behind him
		draw_polyline(PackedVector2Array([c + Vector2(60, 6), c + Vector2(66, -14), c + Vector2(80, -10), c + Vector2(88, -32)]), Color("8a3a34"), 3.0)
		if away():
			draw_rect(Rect2(c + Vector2(-26, 22), Vector2(52, 68)), Color("6a4a34")) # his chair
			var puff := fmod(t * 0.5, 1.0)
			draw_circle(c + Vector2(-78 + sin(t * 2.0) * 3, 40 - puff * 40), 7 + puff * 6, Color(1, 1, 1, 0.5 * (1.0 - puff)))
		else:
			var foot := c + Vector2(0, 90)
			draw_set_transform(foot, lean * 0.5)
			draw_rect(Rect2(-30, -64, 60, 64), Color("6a4a34"))
			draw_rect(Rect2(-25, -52, 50, 52), Color("8a3a34"))
			draw_rect(Rect2(-4, -52, 8, 34), Color("2a2c38"))
			draw_line(Vector2(20, -42), Vector2(36, -16).lerp(Vector2(42, -92), hand), Color("8a3a34"), 12.0)
			draw_circle(Vector2(36, -16).lerp(Vector2(42, -92), hand), 8, Color("c89070"))
			draw_circle(Vector2(0, -74), 23, Color("c89070"))
			draw_rect(Rect2(-13, -68, 26, 6), Color("c8c4bc"))
			for x: float in [-8.0, 8.0]: draw_circle(Vector2(x, -78), 2.6, Color("26282e"))
			draw_rect(Rect2(-24, -100, 48, 16), Color("6a2a26"))
			draw_rect(Rect2(-28, -87, 56, 5), Color("2a2c38"))
			draw_set_transform(Vector2.ZERO)
		draw_rect(Rect2(c + Vector2(-122, 88), Vector2(244, 12)), Color("c8b898"))
		draw_line(c + Vector2(0, -56), c + Vector2(0, -44), Color("e8dcc0"), 4.0)

class_name NightSky
extends Mini
## The night sky over Pudding Falls, through a telescope he built from two mugs and a pipe.
## Find the bright stars of a shape, and join them up. He's got his own names for them.
## Things also go by. He writes those down.

## [id, name, what he says about it, where it is (0 to 1 across, 0 to 1 down), the stars, the lines, and color]
const SHAPES := [
	["tender", "The Tender", "The Tender. It points north. It points to the DINER.", Vector2(0.09, 0.42), [Vector2(-70, 10), Vector2(-50, -22), Vector2(0, -30), Vector2(52, -20), Vector2(72, 8), Vector2(30, 30), Vector2(-34, 28)], "0123456"],
	["trilby", "Trilby Major", "Trilby Major. The Greeks called it something else. The Greeks were WRONG.", Vector2(0.2, 0.68), [Vector2(-90, 20), Vector2(-44, 12), Vector2(-34, -44), Vector2(0, -34), Vector2(34, -46), Vector2(44, 12), Vector2(80, 18)], "0123456"],
	["trilby2", "Trilby Minor", "Trilby Minor. It's for travel.", Vector2(0.27, 0.25), [Vector2(-46, 12), Vector2(-20, 4), Vector2(-14, -26), Vector2(14, -28), Vector2(20, 4), Vector2(46, 10)], "01234"],
	["goose", "The Goose", "The Goose. It's always there. You can go inside. It'll still be there.", Vector2(0.38, 0.55), [Vector2(-76, -58), Vector2(-52, -66), Vector2(-40, -20), Vector2(-20, 24), Vector2(40, 30), Vector2(80, -4), Vector2(10, -6), Vector2(-24, -14)], "012345672"],
	["dale", "Dale", "Those three stars are called Dale. They don't DO anything. That's why.", Vector2(0.48, 0.2), [Vector2(-50, 6), Vector2(0, -4), Vector2(52, 4)], "012"],
	["lamp", "The Lamp", "The Lamp. Regular Steve cried when I showed him. From all THREE eyes.", Vector2(0.56, 0.7), [Vector2(-50, -8), Vector2(-24, -58), Vector2(24, -58), Vector2(50, -8), Vector2(0, -8), Vector2(0, 46), Vector2(-30, 58), Vector2(30, 58)], "012304567"],
	["cow", "The Cow, Ascending", "The Cow, Ascending. I used to think that one was a joke.", Vector2(0.66, 0.36), [Vector2(-70, 50), Vector2(-60, 0), Vector2(50, -24), Vector2(76, -52), Vector2(98, -40), Vector2(60, 26), Vector2(-46, 48)], "01234526"],
	["chair", "The Recliner", "The Recliner. It only leans back in the winter. Same.", Vector2(0.76, 0.66), [Vector2(-66, -60), Vector2(-40, 10), Vector2(30, 10), Vector2(72, 34), Vector2(30, 48), Vector2(-40, 48)], "0123"],
	["fork", "The Big Fork", "The Big Fork. There's a Big Spoon too. But it's BEHIND us. It's always BEHIND us.", Vector2(0.86, 0.3), [Vector2(-26, -66), Vector2(-26, -20), Vector2(0, -66), Vector2(0, -16), Vector2(26, -66), Vector2(26, -20), Vector2(0, 70)], "0132"],
	["mom", "The Curtain", "That one's called The Curtain. It twitches on Thursdays. ...I named it before I KNEW.", Vector2(0.94, 0.6), [Vector2(-60, -60), Vector2(60, -60), Vector2(-52, 10), Vector2(-66, 62), Vector2(52, 10), Vector2(66, 62)], "0123"],
]
const JOINS := {"tender": [[0, 1], [1, 2], [2, 3], [3, 4], [4, 5], [5, 6], [6, 0]], "trilby": [[0, 1], [1, 2], [2, 3], [3, 4], [4, 5], [5, 6], [1, 5]], "trilby2": [[0, 1], [1, 2], [2, 3], [3, 4], [4, 5], [1, 4]],
	"goose": [[0, 1], [1, 2], [2, 3], [3, 4], [4, 5], [5, 6], [6, 7], [7, 2]], "dale": [[0, 1], [1, 2]], "lamp": [[0, 1], [1, 2], [2, 3], [3, 4], [4, 0], [4, 5], [5, 6], [5, 7]], "cow": [[0, 1], [1, 2], [2, 3], [3, 4], [4, 5], [2, 5], [1, 6], [5, 6]],
	"chair": [[0, 1], [1, 2], [2, 3], [2, 4], [1, 5], [5, 4]], "fork": [[0, 1], [2, 3], [4, 5], [1, 3], [3, 5], [3, 6]], "mom": [[0, 1], [0, 2], [2, 3], [1, 4], [4, 5]]}
## Things that go by: [id, name, what he writes down]
const PASSING := [
	["sat", "A Satellite", "It blinked. I blinked BACK."],
	["geese", "Geese, In Formation", "Nine of them. In a V. For VICTORY? ...Whose?"],
	["balloon", "An Actual Weather Balloon", "It's a weather balloon. It's a REAL one. I don't know what to believe in any more."],
	["saucer", "A Craft", "It stopped. It waved. I waved. We've got a RELATIONSHIP."],
	["sock", "One Sock", "Left foot. Going up. SO THAT'S HOW."],
	["mattress", "A Mattress", "A mattress. At nine thousand feet. King size. With somebody ON it."],
	["cow", "Cow, Commuting", "She's got a little bag. She's got a JOB."],
	["comet", "A Comet", "Greasy. It's actually greasy. It's NAMED after a diner."],
	["toast", "A Slice Of Toast", "I'm not writing that one down. ...I've written it down."],
	["gus", "Gus?", "It's Gus. In a deck chair. He tipped his cap. He's done this BEFORE."],
]
const WIDE := 3400.0
const TALL := 1000.0
const VIEW := Vector2(840, 400)
var eye := Vector2(500, 500) # the middle of what he sees
var vel := Vector2.ZERO
var dust: Array = [] # stars that aren't in anything
var lit := {} # shape: {star: true}
var going: Array = [] # [which, where, how fast]
var next := 3.0
var said := "Two mugs, a drainpipe, and a lens from a man called Kevin. She's PERFECT."
var said_t := 4.5
var fresh := {} # shape: how brightly it's shining, just done


static func knows(id: String) -> bool:
	return G.looked.has("sky_" + id)


static func drawn() -> int:
	return SHAPES.filter(func(q: Array) -> bool: return knows(q[0])).size()


static func spotted() -> int:
	return PASSING.filter(func(q: Array) -> bool: return knows("p_" + q[0])).size()


func begin() -> void:
	var r := RandomNumberGenerator.new()
	r.seed = 88
	for i in 900: # the milky way. He's written to them about the name
		var x := r.randf() * WIDE
		dust.append([Vector2(x, clampf(430 + sin(x * 0.0028) * 210 + r.randfn(0.0, 55.0), 0, TALL)), r.randf_range(0.5, 1.0), Color(0.72, 0.78, 1.0, 1.0), r.randf() * TAU])
	for i in 900: dust.append([Vector2(r.randf() * WIDE, r.randf() * TALL), 0.9 + pow(r.randf(), 4) * 1.6, Color.from_hsv(r.randf_range(0.05, 0.68), r.randf() * 0.3, r.randf_range(0.4, 0.95)), r.randf() * TAU])
	for q: Array in SHAPES:
		lit[q[0]] = {}
		if knows(q[0]):
			for i in q[4].size(): lit[q[0]][i] = true
	eye = at(SHAPES[0])


static func at(q: Array) -> Vector2:
	return Vector2(q[3].x * WIDE, q[3].y * TALL)


func auto() -> void: # every shape, and every thing that goes by
	for q: Array in SHAPES:
		for i in q[4].size():
			eye = at(q) + q[4][i]
			press()
	for i in PASSING.size():
		going = [[i, eye, Vector2.ZERO]]
		press()
	end()


func press() -> void:
	for p: Array in going:
		if p[1].distance_to(eye) < 60:
			var q: Array = PASSING[p[0]]
			said = q[2]
			said_t = 5.0
			if not knows("p_" + q[0]):
				G.looked["sky_p_" + q[0]] = 1
				Sound.play("clue")
			else: Sound.play("tick")
			return
	for q: Array in SHAPES:
		for i in q[4].size():
			if (at(q) + q[4][i]).distance_to(eye) < 24 and not lit[q[0]].has(i):
				lit[q[0]][i] = true
				Sound.play("tick", -2.0, 1.0 + lit[q[0]].size() * 0.09)
				if lit[q[0]].size() == q[4].size():
					G.looked["sky_" + q[0]] = 1
					fresh[q[0]] = 1.0
					Sound.play("win", -4.0)
					said = q[2]
					said_t = 6.0
				return
	said = Fresh.of(["That's just a star. There are LOADS.", "Not that one. That one's nobody.", "It's a dot. I respect it. But it's a dot.", "That's a very nice one. It isn't DOING anything.", "I've got that one written down as \"no\".", "That's an airplane. Somebody up there's having peanuts."])
	said_t = 1.8


func step(dt: float) -> void:
	said_t -= dt
	for k: String in fresh: fresh[k] = maxf(0.0, fresh[k] - dt * 0.25)
	if ended: return
	var w := Input.get_vector("g_left", "g_right", "g_up", "g_down")
	var slow := 1.0
	for q: Array in SHAPES: # it steadies, near a star that's wanted
		for i in q[4].size():
			if not lit[q[0]].has(i) and (at(q) + q[4][i]).distance_to(eye) < 26: slow = 0.45
	vel = vel.lerp(w * 460.0 * slow, minf(1.0, dt * 7.0))
	eye = (eye + vel * dt).clamp(VIEW / 2 - Vector2(60, 40), Vector2(WIDE, TALL) - VIEW / 2 + Vector2(60, 40))
	next -= dt
	if next <= 0.0 and going.is_empty():
		next = randf_range(5.0, 11.0)
		var i := randi() % PASSING.size()
		for k in 4: # what he hasn't seen, more often
			if knows("p_" + PASSING[i][0]): i = randi() % PASSING.size()
		var side := 1.0 if randf() < 0.5 else -1.0
		going.append([i, eye + Vector2(-side * (VIEW.x / 2 + 60), randf_range(-130, 90)), Vector2(side * randf_range(70, 130), randf_range(-14, 14))])
		if PASSING[i][0] == "sock": going.back()[1] = eye + Vector2(randf_range(-200, 200), VIEW.y / 2 + 40); going.back()[2] = Vector2(0, -80)
	for p: Array in going.duplicate():
		p[1] += p[2] * dt
		if p[1].distance_to(eye) > VIEW.x: going.erase(p)


func _input(e: InputEvent) -> void:
	if ended or t < 0.4: return
	if e.is_action_pressed("g_back"): end()
	elif e is InputEventMouseMotion:
		var m: Vector2 = mouse_at(e) - area.position - Vector2(20, 56)
		if Rect2(Vector2.ZERO, VIEW).has_point(m) and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): eye -= e.relative * 1.3; return
		return
	elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		var m: Vector2 = mouse_at(e) - area.position - Vector2(20, 56)
		if Rect2(Vector2.ZERO, VIEW).has_point(m):
			var w := eye + m - VIEW / 2
			for q: Array in SHAPES:
				for i in q[4].size():
					if (at(q) + q[4][i]).distance_to(w) < 20: eye = at(q) + q[4][i]; press(); return
			for p: Array in going:
				if p[1].distance_to(w) < 60: eye = p[1]; press(); return
		return
	elif e.is_action_pressed("g_use"): press()
	else: return
	get_viewport().set_input_as_handled()


func _draw() -> void:
	corner = false # there's something there already
	frame("THE SKY OVER PUDDING FALLS", "Look about. %s, on each bright star of a shape. %s goes in." % [Controls.key("use"), Controls.key("back")])
	var o_ := area.position + Vector2(20, 56)
	var r := Rect2(o_, VIEW)
	draw_rect(r, Color("070b18"))
	for i in 9: draw_rect(Rect2(o_ + Vector2(0, VIEW.y * i / 9), Vector2(VIEW.x, VIEW.y / 9)), Color(0.12, 0.16, 0.34, clampf((eye.y + i * 50 - 400) / 900.0, 0.0, 0.7)))
	var mid := o_ + VIEW / 2 - eye
	for d: Array in dust:
		var p: Vector2 = mid + d[0]
		if r.has_point(p): draw_rect(Rect2(p, Vector2.ONE * d[1] * 1.6), Color(d[2], 0.68 + 0.3 * sin(t * 2.0 + d[3])))
	for q: Array in SHAPES:
		var c := mid + at(q)
		if not r.grow(160).has_point(c): continue
		var done := knows(q[0])
		for j: Array in JOINS[q[0]]:
			if lit[q[0]].has(j[0]) and lit[q[0]].has(j[1]): _line(c + q[4][j[0]], c + q[4][j[1]], r, Color(0.55, 1.0, 0.8, 0.5 + 0.5 * fresh.get(q[0], 0.0)) if done else Color(1, 0.85, 0.4, 0.7))
		for i in q[4].size():
			var p: Vector2 = c + q[4][i]
			if not r.grow(-6).has_point(p): continue
			var on: bool = lit[q[0]].has(i)
			var k := 3.4 + sin(t * 3 + i * 1.7) * 0.8
			draw_circle(p, k * 2.6, Color(0.7, 1, 0.9, 0.14) if on else Color(1, 0.95, 0.7, 0.16))
			draw_circle(p, k, Color("a0ffe0") if on else Color("fff6d0"))
			draw_line(p - Vector2(k * 2.4, 0), p + Vector2(k * 2.4, 0), Color(1, 1, 0.9, 0.5), 1); draw_line(p - Vector2(0, k * 2.4), p + Vector2(0, k * 2.4), Color(1, 1, 0.9, 0.5), 1)
		if done and r.grow(-70).has_point(c + Vector2(0, 92)): middle(c + Vector2(0, 98), q[1], 24, Color(0.6, 1, 0.85, 0.85), Kit.hand)
	for p: Array in going:
		var c: Vector2 = mid + p[1]
		if r.grow(-34).has_point(c): _thing(PASSING[p[0]][0], c, signf(p[2].x))
	# roofs, along the bottom of everything
	var low := mid.y + TALL + 20
	for i in 40:
		var x := mid.x + i * 92.0 - 60
		var h := 40.0 + fmod(i * 37.0, 50.0)
		var a := Rect2(x, low - h, 92, h + 200).intersection(r)
		if a.has_area(): draw_rect(a, Color("04060a"))
	draw_arc(r.get_center(), 30, 0, TAU, 36, Color(0.54, 1, 0.78, 0.7), 2)
	for v: Vector2 in [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN]: draw_line(r.get_center() + v * 24, r.get_center() + v * 42, Color(0.54, 1, 0.78, 0.7), 2)
	draw_rect(r, UI.LINE, false, 2)
	if said_t > 0.0:
		draw_rect(Rect2(o_ + Vector2(0, VIEW.y - 40), Vector2(VIEW.x, 40)), Color(0, 0, 0, 0.6))
		middle(o_ + Vector2(VIEW.x / 2, VIEW.y - 13), said, 23, UI.TEXT)
	text(area.position + Vector2(490, 40), "Shapes: %d of %d    Sightings: %d of %d" % [drawn(), SHAPES.size(), spotted(), PASSING.size()], 22, UI.AMBER, Kit.bold)


func _line(a: Vector2, b: Vector2, r: Rect2, c: Color) -> void: # kept inside the glass
	for i in 14:
		var p := a.lerp(b, i / 14.0)
		var q := a.lerp(b, (i + 1) / 14.0)
		if r.has_point(p) and r.has_point(q): draw_line(p, q, c, 2.0)


func _thing(k: String, c: Vector2, way: float) -> void:
	match k:
		"sat":
			draw_rect(Rect2(c - Vector2(5, 5), Vector2(10, 10)), Color("c8ccd8")); draw_rect(Rect2(c - Vector2(24, 4), Vector2(16, 8)), Color("4a6ac8")); draw_rect(Rect2(c + Vector2(8, -4), Vector2(16, 8)), Color("4a6ac8"))
			if fmod(t, 0.8) < 0.2: draw_circle(c, 5, Color.RED)
		"geese":
			for i in 9:
				var g := c + Vector2(-way * absf(i - 4) * 11, (i - 4) * 9)
				var f := sin(t * 9 + i) * 5
				draw_line(g, g + Vector2(-6, -f), Color("e8e8e8"), 2); draw_line(g, g + Vector2(6, -f), Color("e8e8e8"), 2)
		"balloon": Net.Pic._oval(self, c - Vector2(0, 12), Vector2(17, 20), Color("e8e4e0")); draw_line(c + Vector2(0, 8), c + Vector2(0, 24), Color("a8a8a8"), 1); draw_rect(Rect2(c + Vector2(-5, 23), Vector2(10, 8)), Color("c8a060"))
		"saucer": Net.Pic.hat(self, c + Vector2(0, 14 + sin(t * 6) * 5), 0.6, "saucer", Color.WHITE)
		"sock": draw_line(c - Vector2(0, 14), c + Vector2(0, 6), Color("e8e8f0"), 11); draw_line(c + Vector2(0, 6), c + Vector2(12, 10), Color("e8e8f0"), 10); draw_line(c - Vector2(5, 11), c + Vector2(5, -11), Color("c83a3a"), 3)
		"mattress": draw_rect(Rect2(c - Vector2(32, 5), Vector2(64, 14)), Color("e8ecf8")); draw_rect(Rect2(c - Vector2(32, -5), Vector2(64, 4)), Color("8a9ac8")); draw_circle(c + Vector2(-20, -10), 6, Color("e0b090")); draw_line(c + Vector2(-13, -8), c + Vector2(22, -7), Color("8a2a9a"), 8)
		"cow": Net.Pic._cow(self, c, 0.4, sin(t) * 0.2); draw_rect(Rect2(c + Vector2(-6, 14), Vector2(12, 9)), Color("6a4a2a"))
		"comet":
			for i in 12: draw_circle(c - Vector2(way * i * 6, i * 1.2), 7.0 - i * 0.5, Color(1, 0.8 - i * 0.03, 0.4, 1.0 - i * 0.08))
		"toast": draw_set_transform(c, t); draw_rect(Rect2(-14, -14, 28, 28), Color("b8803a")); draw_rect(Rect2(-10, -10, 20, 20), Color("e8c07a")); draw_set_transform(Vector2.ZERO)
		"gus": draw_line(c + Vector2(-14, 12), c + Vector2(10, 12), Color("c8602a"), 4); draw_line(c + Vector2(10, 12), c + Vector2(18, -12), Color("c8602a"), 4); draw_line(c + Vector2(2, 9), c + Vector2(11, -8), Color("4a6a9a"), 10); draw_circle(c + Vector2(11, -16), 6, Color("e0b090")); draw_rect(Rect2(c + Vector2(3, -23), Vector2(15, 5)), Color("4a7a3a"))


## In the back garden, from the first night.
static func use(s: Story) -> void:
	var g := s.g
	var was := drawn()
	var saw := spotted()
	var hour := g.hour
	var day := hour > 6.0 and hour < 20.0
	if day: # he can wait. It's what he's best at
		g.lock()
		g.bark(Fresh.of(["It's daytime. I'll WAIT.", "That's the sun. I don't look at that one. It KNOWS what it did.", "It's day. They're still up there. They're just being POLITE."]))
		await g.wait(1.4)
		await g.ui.fade(1.0, 0.6)
		g.set_hour(22.5, true)
		g.ui.fade(0.0, 0.6)
		g.loose()
	await g.play(NightSky.new())
	if day and not Hours.whole(): g.set_hour(hour) # once days and nights go by, it just stays dark
	if drawn() > was: Traits.learn("explain", 4.0)
	G.nerve = minf(1.0, G.nerve + 0.2)
	if drawn() == SHAPES.size() and "stargazer" not in G.owned:
		await s._new_hat("stargazer")
		g.bark("That's the whole sky. I've NAMED it. They'll have to change the BOOKS.")
	elif spotted() == PASSING.size() and saw < spotted():
		g.bark("I've seen everything that goes by. Now I've just got to work out where it's GOING.")
	elif drawn() == was: g.bark(Fresh.of(["Nothing. The sky's hiding something. It's hiding ALL of it.", "Clear skies. SUSPICIOUSLY clear.", "I'll be back. Don't move, any of you.", "Nothing up there tonight. That's what they'd WANT it to look like.", "I watched for an hour. One star blinked. So did I. We're even."]))
	G.save()

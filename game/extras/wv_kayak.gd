class_name WvKayak
extends RefCounted
## Beginners' kayak at The Rec. It's a rowboat on a floor, with tape around it. Lucille says to picture the water, and he does.
## Paddling on the left turns him right, and the other way around. There are rubber fish to pick up on the way down.
## How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_kayak"): done (how many rivers), fish (the most, all told), in_.

const MEDALS := {"wv_kayak": ["Former Beginner", "I went over a waterfall in front of a drinking fountain. I've got it in writing.", "Finish all three rivers in beginners' kayak at The Rec."]}
const NEWS := {"wv_kayak": {"when": ["board", 3], "in": "pudding", "thing": "wv_kayak", "say": ["Beginners' kayak has a space", "At The Rec. It's got nothing BUT space. There's no water."], "c": "a8d878"}}
const FACTS := [["@Lucille", "She's taught kayak for six years, and she's kept everybody dry. The Navy can't say that."],
	"You paddle on the left to go right. Whoever came up with that didn't want people getting across."]
## What it's called, how long, how wide, how much it winds, how fast, how many rocks, and how many fish it takes.
const RIVERS := [["THE POND", 2400.0, 260.0, 60.0, 34.0, 4, 4], ["THE RIVER", 3600.0, 205.0, 120.0, 50.0, 9, 4], ["THE FALLS", 4600.0, 175.0, 150.0, 64.0, 12, 5]]
const FISH := 7


static func box() -> Dictionary: return Extras.box("wv_kayak")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "wv_kayak" and num("done") >= 3
static func left() -> Array: return [["Rivers at The Rec", mini(num("done"), 3), 3, "Beginners' kayak. Paddle left to go right.", "There's a kayak class at The Rec."]] if G.did("files") and num("done") > 0 else []
static func verb(id: String) -> String: return ("Look at the kayak" if not box().get("in_", false) else "Get in the kayak") if id == "wv_kayak" else ""


static func use(s: Story, id: String) -> bool:
	if id != "wv_kayak" or G.hero != "Norb": return false
	var g := s.g
	if not g.place.folk.has("Lucille") or WeeHours.away(g.place.folk.Lucille):
		g.bark("There's no lifeguard. I'm not going in without a lifeguard.")
		return true
	var n := num("done")
	if not box().get("in_", false):
		await g.talk([["Norb", "That's a rowboat. On a floor."], ["Lucille", "It's beginners' kayak! You're the class."], ["Norb", "What's the tape for?"], ["Lucille", "That's the shore. Hop in. Now, close your eyes and picture water."], ["Norb", "What kind?"], ["Lucille", "Whatever you're comfortable with."],
			["Norb", "...It's brown. It's moving. There's something IN it."], ["Lucille", "Those are rubber fish. See how many you can pick up."]])
		box()["in_"] = true
		G.save()
	elif n == 1: await g.talk([["Lucille", "Ready for the river? It's the same floor, but I'll tip my head."]])
	elif n == 2: await g.talk([["Lucille", "This is the one with the falls."], ["Norb", "How high?"], ["Lucille", "How high do you want it?"], ["Norb", "...LOW."], ["Lucille", "I've already said \"falls\", though."]])
	var m := River.new({"river": mini(n, 2) if n < 3 else randi() % 3, "seed": n})
	m.set_meta("once", true)
	await g.play(m)
	if m.quit: return true
	box()["fish"] = maxi(num("fish"), m.got)
	if m.got < m.need():
		G.save()
		await g.talk([Fresh.of([["Lucille", "You made it all the way down! We'll say those fish were too small to keep. Again?"], ["Lucille", "Great energy. You went past most of them backward, and I don't teach that until spring."], ["Lucille", "%d fish! There's a man who comes in with a net, and he gets two." % m.got if m.got > 2 else "That's a lovely river. I think you left the fish in it."]])])
		return true
	box()["done"] = n + 1
	match n:
		0: await g.talk([["Lucille", "And you're back on land! How was it?"], ["Norb", "I never LEFT it. ...There was a heron."], ["Lucille", "I didn't put in a heron."], ["Norb", "He was very calm."], ["Lucille", "Here's your certificate. \"Beginner.\""]])
		1: await g.talk([["Norb", "There's a current by the drinking fountain."], ["Lucille", "There is. Not everybody finds that."], ["Norb", "It takes you left."], ["Lucille", "I'm writing down \"Advanced Beginner\". I've never had to spell it before."]])
		2:
			G.save()
			Sound.play("win", -6.0)
			await g.talk([["Lucille", "Norb? You can let go of the boat."], ["Norb", "Is it over?"], ["Lucille", "You went off the edge of the mat. It's half an inch."], ["Norb", "It was forty feet. There was a rainbow."], ["Lucille", "...What color was the water, by the end?"], ["Norb", "Blue."], ["Lucille", "\"Former Beginner.\" I had one of these printed when I started. I've been keeping it flat."]])
			G.fizz = minf(1.0, G.fizz + 0.2)
			Purse.earn(g, 6, "His deposit on the paddle. He'd forgotten there was one.")
		_: await g.talk([Fresh.of([["Lucille", "Same time next week? It's always free."], ["Lucille", "You held the paddle the right way up the entire time. I noticed."], ["Lucille", "I saw the heron! I was over by the desk, and I SAW him."]])])
	G.save()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	g.set_hour(11.0, true)
	await g.go("pudding", "cv_rec_in")
	CvTown.people(g.place)
	if not g.place.things.has("wv_kayak"):
		push_error("ROBOT FAILED: there's no kayak")
		return
	for i in 4: await s.use("wv_kayak")
	if not medal("wv_kayak"): push_error("ROBOT FAILED: three rivers, and he's still a beginner")
	for k in 3: # somebody who steers at the next fish does well enough, and somebody who never paddles still gets to the bottom
		var well := 0
		for go in 8:
			var m := River.new({"river": k, "seed": go})
			m.begin()
			m.deaf = true
			var secs := 0.0
			var since := 0.0
			while not m.done_ and secs < 300.0:
				secs += 0.05
				since += 0.05
				if since > 0.34:
					since = 0.0
					m.paddle(m.steer())
				m.step(0.05)
			if not m.done_: push_error("ROBOT FAILED: river %d has no end" % k)
			if m.got >= m.need(): well += 1
			if go == 0: print("wv_kayak: river %d, %.0f seconds, %d fish, %d bumps" % [k, secs, m.got, m.bumps])
			m.free()
		if well < 5: push_error("ROBOT FAILED: river %d went well %d times of 8" % [k, well])
		var idle := River.new({"river": k, "seed": 3})
		idle.begin()
		idle.deaf = true
		var n := 0
		while not idle.done_ and n < 9000:
			n += 1
			idle.step(0.05)
		if not idle.done_: push_error("ROBOT FAILED: river %d, and he's stuck in it" % k)
		if idle.got >= idle.need(): push_error("ROBOT FAILED: river %d does itself, with %d fish" % [k, idle.got])
		idle.free()


# ================================================================ the river
class River extends Mini:
	## Seen from above, and the river runs up the page. Each stroke pushes him along, and around to the other side.
	const BOAT := 17.0
	var at := Vector2.ZERO # x from the middle of the page, y how far down the river he is
	var vel := Vector2.ZERO
	var a := 0.0 # which way he's pointing. Nought is down the river, and more is to the right
	var spin := 0.0
	var rocks: Array = []
	var fish: Array = []
	var got := 0
	var bumps := 0
	var sore := 0.0
	var stroke := [0.0, 0.0]
	var line := ""
	var line_t := 0.0
	var quit := false
	var done_ := false
	var deaf := false
	var row: Array = []
	var bend := 0.0
	var far := 0.0 # the farthest he's been, and how long he's been stuck there
	var stuck := 0.0

	func need() -> int: return maxi(3, int(row[6]) - int(Settings.by(1, 0)))
	func rolls() -> Array: return ["left", "right"]
	func mid(y: float) -> float: return (sin(y / 310.0 + bend) * 0.65 + sin(y / 173.0 + bend * 2.0) * 0.35) * float(row[3]) * clampf(y / 300.0, 0.0, 1.0)
	func half(y: float) -> float: return float(row[2]) * (0.5 + 0.06 * sin(y / 97.0))

	func begin() -> void:
		row = WvKayak.RIVERS[clampi(int(o.get("river", 0)), 0, 2)]
		var r := RandomNumberGenerator.new()
		r.seed = 77 + int(o.get("river", 0)) * 10 + int(o.get("seed", 0)) * 131
		bend = r.randf() * TAU
		var long: float = row[1]
		for i in WvKayak.FISH:
			var y := 330.0 + (long - 520.0) * i / (WvKayak.FISH - 1.0)
			fish.append([Vector2(mid(y) + (1.0 if r.randf() < 0.5 else -1.0) * r.randf_range(0.48, 0.64) * half(y), y), false]) # never where the river would take him anyway
		for i in int(row[5]):
			var y := 420.0 + (long - 620.0) * (i + r.randf() * 0.5) / float(row[5])
			var side := 1.0 if r.randf() < 0.5 else -1.0
			var q := Vector2(mid(y) + side * r.randf_range(0.35, 0.95) * half(y), y)
			if fish.all(func(f: Array) -> bool: return f[0].distance_to(q) > 62.0): rocks.append([q, r.randf_range(15.0, 23.0)])
		_say("Paddle on the left, and you go right!")

	func auto() -> void:
		got = WvKayak.FISH
		done_ = true
		end()

	func _say(s: String) -> void:
		line = s
		line_t = 2.6

	func paddle(side: int) -> void:
		if side == 0 or done_: return
		spin -= side * 1.15
		vel += Vector2(sin(a), cos(a)) * 34.0
		stroke[0 if side < 0 else 1] = 1.0
		if not deaf: Sound.play("splash", -16.0)

	## Which paddle somebody would use who's looking at the next fish. For the test.
	func steer() -> int:
		var to := Vector2(mid(at.y + 130.0), at.y + 130.0)
		for f: Array in fish:
			if not f[1] and f[0].y > at.y + 12.0 and f[0].y < at.y + 260.0:
				to = f[0]
				break
		for q: Array in rocks:
			if q[0].y > at.y and q[0].y < at.y + 110.0 and absf(q[0].x - at.x) < q[1] + BOAT + 8.0: to.x = q[0].x + (70.0 if mid(q[0].y) > q[0].x else -70.0)
		var off := wrapf(atan2(to.x - at.x, to.y - at.y) - a - spin * 0.35, -PI, PI)
		return 0 if absf(off) < 0.14 else -1 if off > 0.0 else 1

	func step(dt: float) -> void:
		line_t -= dt
		sore = maxf(0.0, sore - dt)
		for i in 2: stroke[i] = move_toward(stroke[i], 0.0, dt * 3.0)
		if done_: return
		spin = lerpf(spin, 0.0, minf(1.0, dt * 1.9))
		a = clampf(a + spin * dt, -1.35, 1.35) # never all the way around, or he'd be there till closing
		a = lerpf(a, 0.0, minf(1.0, dt * 0.22)) # the river straightens him out in the end
		var flow := Vector2((mid(at.y + 30.0) - mid(at.y - 30.0)) / 60.0, 1.0).normalized() * float(row[4]) * 1.35
		vel = vel.lerp(Vector2.ZERO, minf(1.0, dt * 0.75))
		var ahead := Vector2(sin(a), cos(a)) # he goes the way he's pointing, more or less
		vel = vel.lerp(ahead * vel.dot(ahead), minf(1.0, dt * 1.6))
		at += (vel + flow) * dt
		var w := half(at.y) - BOAT
		var off := at.x - mid(at.y)
		if absf(off) > w:
			at.x = mid(at.y) + signf(off) * w
			vel.x *= -0.5
			_bump("Tape! That's TAPE!" if at.y < 500.0 else "Shore!")
		stuck = 0.0 if at.y > far + 4.0 else stuck + dt
		far = maxf(far, at.y) if stuck == 0.0 else far
		for q: Array in rocks:
			if stuck > 2.0: break # the river lifts him over
			var d: Vector2 = at - q[0]
			if d.length() < q[1] + BOAT:
				at = q[0] + d.normalized() * (q[1] + BOAT + 1.0)
				vel = d.normalized() * 55.0 + Vector2(signf(d.x + 0.01) * 26.0, 0)
				_bump(Fresh.of(["That's a folding chair.", "That's a rock. It's a chair, but it's a rock.", "It blinked."]))
		for f: Array in fish:
			if not f[1] and at.distance_to(f[0]) < BOAT + 21.0:
				f[1] = true
				got += 1
				if not deaf:
					Sound.play("item", -6.0)
					poof(_see(f[0]), "", UI.AMBER, 8)
					_say(Fresh.of(["Got one!", "It squeaked.", "He's rubber. So am I, nearly.", "In the boat!"]) if got != need() else "That's plenty! Keep going!")
		if at.y >= float(row[1]):
			done_ = true
			if not deaf: _say("WHOA!" if int(o.get("river", 0)) == 2 else "Land!")
			if not deaf: end(1.0 if got >= need() else 0.4, 1.1)

	func _bump(s: String) -> void:
		if sore > 0.0: return
		sore = 0.9
		bumps += 1
		if deaf: return
		Sound.play("bonk", -10.0)
		_say(s)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_back"):
			quit = true
			end(0.0)
		elif e.is_action_pressed("g_left"): paddle(-1)
		elif e.is_action_pressed("g_right"): paddle(1)
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]: paddle(-1 if mouse_at(e).x < area.get_center().x else 1)
		elif e.is_action_pressed("g_use"): paddle(-1 if stroke[0] < stroke[1] else 1) # one, and then the other
		else: return
		get_viewport().set_input_as_handled()

	func _see(p: Vector2) -> Vector2: return Vector2(area.get_center().x + p.x, area.position.y + 372 - (p.y - at.y))

	var tiles := {}

	func _tiles() -> void:
		var f := Scenery.new(self, Vector2(832, 448), 0, {"tilt": 90.0})
		f.ground(Color("b0844e"), 17, 2.0)
		tiles.floor = f
		var g_ := Scenery.new(self, Vector2(832, 448), 0, {"tilt": 90.0})
		g_.ground(Color("5a7e44"), 6, 2.0)
		for i in 26:
			var p := g_.floor_at(20 + (i * 211) % 800, 16 + (i * 97) % 416)
			if i % 3 == 0: g_.m.ball(p, Vector3(0.3, 0.2, 0.28), Color("4a7038"), 20)
			else: for k in 3: g_.m.ball(p + Vector3(k * 0.12, 0.05, (k % 2) * 0.12), Vector3(0.05, 0.05, 0.05), [Color("f0e070"), Color("f4f0ec"), Color("d88ab0")][i % 3])
		tiles.grass = g_
		var w := Scenery.new(self, Vector2(416, 416), 0, {"tilt": 90.0})
		w.ground(Color("3a7a9a"), 19, 2.0)
		tiles.water = w
		var falls := int(o.get("river", 0)) == 2
		var e := Scenery.new(self, Vector2(832, 440), 0, {"tilt": 90.0}) # the shore, or the falls
		e.ground(Color("dff0f8") if falls else Color("d8c48a"), 19 if falls else 12, 2.0)
		for i in 40: e.m.ball(e.floor_at(i * 21, 432 + (i % 3) * 4), Vector3(0.24, 0.1, 0.16), Color.WHITE if falls else Color("f0e4b8"))
		tiles.end = e
		tiles.rock = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.7333, 0), Vector3(0.6, 0.56, 0.4), Color("7a7e84"), 13, 0, 6, 9).ball(Vector3(-0.16, 0.86, 0.2), Vector3(0.36, 0.34, 0.3), Color("9aa0a6"), 13, 0, 5, 8).ball(Vector3(0.24, 0.56, 0.2), Vector3(0.26, 0.24, 0.24), Color("8a8e94"), 13, 0, 5, 7).done()), Vector2(130, 130), {"tilt": 0.0})
		tiles.fish = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(-0.08, 0.24, 0), Vector3(0.18, 0.13, 0.08), Color("ff9a3a"), 0, 0.1).at(Vector3(0.18, 0.24, 0), Vector3(0, 0, 90)).cyl(Vector3(0, -0.12, 0), 0.13, 0.02, 0.14, Color("ff7a2a"), 0, 0.1, 4).at().ball(Vector3(-0.15, 0.28, 0.07), Vector3.ONE * 0.028, Color("26282e")).bar(Vector3(-0.1, 0.36, 0), Vector3(0.02, 0.34, 0), 0.03, Color("ff7a2a")).done()), Vector2(130, 70), {"tilt": 0.0})
		var b := Kit.Mesher.new() # seen from right above, so up the picture's the way it goes
		for i in 10:
			var u := -0.5 + i * 0.105
			var v := u + 0.105
			var wide := func(y: float) -> float: return 0.21 * pow(maxf(0.0, 1.0 - pow(absf(y - 0.02) / 0.56, 2.4)), 0.6) + 0.012
			b.bar(Vector3(0, 0.7333 + u, 0), Vector3(0, 0.7333 + v, 0), wide.call(u), Color("c8483a"), 0, 0, 12, wide.call(v))
		b.ball(Vector3(0, 0.64, 0.12), Vector3(0.15, 0.22, 0.12), Color("5a1c18")).soft(Vector3(0, 0.66, 0.22), Vector3(0.34, 0.2, 0.16), 0.07, Color("2b2a30"))
		b.at(Vector3(0, 0.68, 0.34), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.19, 0.19, 0.03, Color("26262e"), 0, 0, 20).cyl(Vector3(0, 0.02, 0), 0.12, 0.1, 0.12, Color("3a3a44"), 0, 0, 18).cyl(Vector3(0, 0.03, 0), 0.124, 0.12, 0.04, Color("8a2a34"), 0, 0, 18).at()
		tiles.boat = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 130), {"tilt": 0.0})
		tiles.oar = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(-0.5, 0.2, 0), Vector3(0.5, 0.2, 0), 0.026, Color("d8b070")).ball(Vector3(-0.56, 0.2, 0), Vector3(0.14, 0.07, 0.03), Color("e8c88a")).ball(Vector3(0.56, 0.2, 0), Vector3(0.14, 0.07, 0.03), Color("e8c88a")).done()), Vector2(130, 70), {"tilt": 0.0})
		for q: Scenery in tiles.values(): q.sheltered() # it's a floor at The Rec, whatever he's picturing

	func _draw() -> void:
		frame(row[0], "%s: paddle   %s: leave" % [Controls.sides(), Controls.key("back")])
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 426))
		var real := clampf(at.y / 900.0, 0.0, 1.0) # how far he's stopped seeing the floor
		if tiles.is_empty(): _tiles()
		for i in 2: # boards, and then grass
			var foot := r.position + Vector2(416, fposmod(at.y, 448.0) + (i - 1) * 448.0 + 438.0)
			if real < 1.0: tiles.floor.stand(self, foot, r)
			if real > 0.0: tiles.grass.stand(self, foot, r, Color(1, 1, 1, minf(real, 0.999)))
		var l := PackedVector2Array()
		var rr := PackedVector2Array()
		for i in 28:
			var y := at.y - 114.0 + i * 426.0 / 27.0
			l.append(_see(Vector2(mid(y) - half(y), y)))
			rr.append(_see(Vector2(mid(y) + half(y), y)))
		var water := l.duplicate()
		var back := rr.duplicate()
		back.reverse()
		water.append_array(back)
		var uvs := PackedVector2Array()
		for q in water: uvs.append(Vector2(q.x - r.position.x, q.y - r.position.y - at.y) / 416.0)
		tiles.water.show(self, Vector2(-9000, 0)) # or there's no picture of it
		texture_repeat = CanvasItem.TEXTURE_REPEAT_MIRROR
		draw_polygon(water, PackedColorArray([Color("d8a468").lerp(Color.WHITE, real)]), uvs, tiles.water.view.get_meta("pic"))
		for i in 26: # what's moving in it
			var y := floorf(at.y / 426.0) * 426.0 - 100.0 + fposmod(i * 97.0 + t * float(row[4]) * 0.4, 852.0)
			var x := mid(y) + sin(i * 12.9) * half(y) * 0.8
			var q := _see(Vector2(x, y))
			if r.grow(-8).has_point(q): draw_line(q, q + Vector2(0, -16), Color(0.75, 0.9, 1.0, 0.3 * real), 3.0)
		for line_: PackedVector2Array in [l, rr]: draw_polyline(line_, Color("e8e0a0").lerp(Color("c8b478"), real), 6.0)
		for f: Array in fish:
			var q := _see(f[0])
			if f[1] or not r.grow(-16).has_point(q): continue
			q.y += sin(t * 2.0 + f[0].y) * 3.0
			tiles.fish.stand(self, q + Vector2(6, 27))
		for q: Array in rocks:
			var c := _see(q[0])
			if not r.grow(-q[1]).has_point(c): continue
			draw_circle(c + Vector2(2, 5), q[1] * 1.05, Color(0.8, 0.95, 1.0, 0.35))
			draw_set_transform(c, q[0].x, Vector2.ONE * q[1] / 45.0)
			tiles.rock.stand(self, Vector2(0, 55))
			draw_set_transform(Vector2.ZERO)
		var end_ := _see(Vector2(0, row[1])).y
		if end_ > r.position.y: # the shore, or the falls
			tiles.end.stand(self, Vector2(r.position.x + 416, end_ - 10.0 + 20.0), r)
		_boat(_see(at))
		if line_t > 0.0 and line != "": shout(Vector2(r.get_center().x, r.position.y + 40), line, 25, Color.WHITE, Kit.bold)
		var fw := area.position + Vector2(44, 88)
		draw_rect(Rect2(fw, Vector2(132, 66)), Color(0.05, 0.05, 0.06, 0.86))
		middle(fw + Vector2(66, 25), "Fish", 18, UI.DIM)
		middle(fw + Vector2(66, 54), "%d of %d" % [got, need()], 25, UI.GREEN if got >= need() else UI.AMBER, Kit.bold)

	func _boat(c: Vector2) -> void:
		draw_set_transform(c, a + sin(t * 40.0) * 0.05 * sore)
		tiles.boat.stand(self, Vector2(0, 55))
		var dip: float = stroke[0] - stroke[1]
		draw_set_transform_matrix(Transform2D(a + sin(t * 40.0) * 0.05 * sore, c) * Transform2D(-dip * 0.34, Vector2(0, 2)))
		tiles.oar.stand(self, Vector2(0, 25))
		draw_set_transform(Vector2.ZERO)

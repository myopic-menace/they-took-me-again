class_name Pinball
extends RefCounted
## A pinball table for the lair: "The Truth Is Up Here". It's in The Master Plan, for a hundred dollars.
## Two flippers, three bumpers, a cat who bats the ball back, six cases to solve on it, and a board of high scores with
## the whole town on it. Everything on the table is in its own pixels, 320 by 520, and only drawn where it belongs.
## Kept in Extras.box("pinball"): "best", "games", "truth" how many times he's got all six cases,
## "solved" how many cases there have been, all told: they carry on from one game to the next.

const KEEPS := ["pinball"]
const SCORES := [["Mom", 350000], ["Grandpa", 250000], ["Mrs. Hendershot", 160000], ["Kiran", 100000], ["Wanda", 60000], ["Gus", 30000], ["The cat", 10000]]
const BEATEN := {
	"The cat": "I've beaten the CAT. He was asleep on the button. It still counts.",
	"Gus": "Gus used one hand. The other one had a sandwich in it. I've beaten his HAND.",
	"Wanda": "Wanda did it on her break. She's only GOT four minutes. ...I took nineteen.",
	"Kiran": "I've beaten a TEENAGER. At something with BUTTONS. Call the newspaper.",
	"Mrs. Hendershot": "She said she'd \"never touched such a thing\". There's a cardigan button in the COIN SLOT.",
	"Grandpa": "Grandpa's score. It's been up there since before I had a beard. ...Sorry, Grandpa. Thanks, Grandpa.",
	"Mom": "I've beaten MOTHER. ...She says she wasn't really trying. She says she was DUSTING."}
const MEDALS := {"pb_truth": ["Full Tilt", "All six. In one go. The table went quiet. So did I.", "Solve every case on the pinball table."], "pb_mom": ["Highest In The House", "She's asked for a rematch. She's cracking her KNUCKLES.", "Beat everybody on the pinball table's board."]}
const FACTS := [
	"Pinball was against the law in New York until 1976. A man had to prove it was SKILL. He called his shot. He's my HERO.",
	"The metal ball's about eighty grams. So's a hamster. I've never tried it. I've never SAID I've tried it.",
	["basement", "The flippers didn't come along until 1947. Before that you just had to BELIEVE in the ball."],
]
## [name, what counts, how many, what he says once it's solved]
const JOBS := [
	["Lean on the witnesses", "bump", 12, "They ALL talked. They said \"ding\"."],
	["Find the paperwork", "drop", 5, "It was filed under T. For TRUTH."],
	["Follow that car", "spin", 3, "It went round and round. It was a TRAFFIC CIRCLE."],
	["Check the perimeter", "ufo", 4, "It's all still there. It's a GOOD perimeter."],
	["Shake something loose", "sling", 6, "Something came loose. I think it was the table."],
	["Look in the saucer", "hole", 2, "There's nobody in there. That's what they'd WANT it to look like."],
]


static func box() -> Dictionary: return Extras.box("pinball")
static func best() -> int: return int(box().get("best", 0))
static func beaten() -> int: return SCORES.filter(func(q: Array) -> bool: return best() > q[1]).size()
static func medal(id: String) -> bool: return (id == "pb_truth" and int(box().get("truth", 0)) > 0) or (id == "pb_mom" and beaten() >= SCORES.size())
static func left() -> Array: return [["Pinball: names beaten", beaten(), SCORES.size(), "The table's in the lair.", "There's a pinball table in The Master Plan. It takes a hundred dollars."]] if Lair.has("pinball") else []
static func verb(id: String) -> String: return "Play pinball" if id == "lr_pinball" else ""


static func use(s: Story, id: String) -> bool:
	if id != "lr_pinball": return false
	var g := s.g
	var was := beaten()
	var out := {"score": 0, "truth": 0, "solved": 0}
	await g.play(Table.new({"out": out, "from": int(box().get("solved", 0))}))
	box()["solved"] = int(box().get("solved", 0)) + int(out.solved)
	if out.score == 0: return true
	box()["games"] = int(box().get("games", 0)) + 1
	box()["truth"] = int(box().get("truth", 0)) + int(out.truth)
	var record: bool = out.score > best()
	if record: box()["best"] = out.score
	if beaten() > was:
		G.points += beaten() - was
		g.ui.toast("Past %s on the board" % SCORES[SCORES.size() - beaten()][0], "%d of %d. %d Good Boy Point%s, from somebody who used to be ahead of him." % [beaten(), SCORES.size(), beaten() - was, "" if beaten() - was == 1 else "s"], Color("ffb070"))
		g.bark(BEATEN[SCORES[SCORES.size() - beaten()][0]])
	elif record: g.bark("My best yet. I've told the table. It LIT UP.")
	else: g.bark(Fresh.of(["The table's tilted. The HOUSE is tilted. It's a tilted WORLD.", "I'd have had it, if the ball had gone somewhere ELSE.", "It went straight down the middle. Like a COWARD.", "I had it. I had it, and then I had a THOUGHT.", "The flippers are fine. It's the BALL that's not committed.", "That's one ball I'll be thinking about in bed."]))
	G.nerve = minf(1.0, G.nerve + 0.2)
	G.save()
	return true


static func robot(g: Game) -> void:
	# somebody who's all right at it, and somebody who isn't
	var all := 0
	for q: Array in [["quick", 0.02], ["so so", 0.07], ["slow", 0.13]]:
		var l: Array = []
		var secs := 0.0
		var truths := 0
		var done := 0
		var ways := [0, 0, 0]
		for i in 8:
			seed(i + 1)
			var m := Table.new({"out": {}, "quiet": true, "from": 5 if i % 2 else 0})
			m.begin()
			var r := m.play_itself(q[1])
			if r.stuck: push_error("ROBOT FAILED a ball got stuck at %s" % [m.balls])
			l.append(int(m.score))
			secs += r.secs
			truths += m.truths
			done += m.solved
			for k in 3: ways[k] += m.ways[k]
			m.free()
		l.sort()
		print("PINBALL ", q[0], ": half the time over ", l[4], ", best ", l[7], ", worst ", l[0], ", ", roundi(secs / 8), " seconds a game, ", snappedf(done / 8.0, 0.1), " cases a game, all six ", truths, " in 8. Lost on the left, middle and right: ", ways)
		all += truths
		if q[0] == "quick" and l[7] < SCORES[4][1]: push_error("ROBOT FAILED nobody gets anywhere at pinball")
	if all == 0: push_error("ROBOT FAILED nobody ever gets the sixth case")
	Lair.sub("own")["pinball"] = true
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	await Lair.arrange(g, "pinball")
	if not g.place.things.has("lr_pinball"): push_error("ROBOT FAILED no room for the pinball table")
	await use(g.story, "lr_pinball")


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "lr_pinball": return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var dark := Color("26262c")
	m.size = v.call(0.8, 1.9, 1.4)
	for x: float in [-0.34, 0.34]: for z: float in [-0.6, 0.6]: m.box(v.call(x, 0.36, z), v.call(0.06, 0.72, 0.06), Color("9aa0a6"))
	m.at(v.call(0, 0.86, 0.02), v.call(5, 0, 0)).box(Vector3.ZERO, v.call(0.78, 0.3, 1.36), Color("3a2a6a")).box(v.call(0, 0.155, 0.0), v.call(0.68, 0.01, 1.26), Color("1a2a5a"), 0, 0.5)
	for q: Array in [[-0.12, -0.25, "ff5a8a"], [0.12, -0.25, "5ae8ff"], [0.0, -0.08, "ffe05a"]]: m.cyl(v.call(q[0], 0.16, q[1]), 0.075, 0.06, 0.05, Color(q[2]), 0, 1.4, 12)
	for x: float in [-0.12, 0.12]: m.at(v.call(x, 1.02, 0.5), v.call(5, 35 if x < 0 else -35, 0)).box(Vector3.ZERO, v.call(0.18, 0.03, 0.04), Color("e8c848"))
	m.at().box(v.call(0, 1.5, -0.6), v.call(0.8, 0.72, 0.2), Color("3a2a6a")).box(v.call(0, 1.52, -0.495), v.call(0.7, 0.58, 0.01), Color("0c1430"), 0, 0.4)
	m.ball(v.call(0, 1.56, -0.49), v.call(0.22, 0.06, 0.015), Color("9aff7a"), 0, 1.6).ball(v.call(0, 1.62, -0.49), v.call(0.1, 0.08, 0.012), Color("c8fff0"), 0, 1.4)
	m.say(v.call(0, 1.36, -0.485), Vector3.ZERO, "THE TRUTH", 0.12, Color("ffe05a"), "title")
	m.cyl(v.call(0.3, 0.86, 0.72), 0.03, 0.03, 0.02, Color("d8383a")).box(v.call(0, 0.8, 0.705), v.call(0.2, 0.14, 0.02), dark).light(v.call(0, 1.5, 0.1), Color("a8a0ff"), 1.1, 2.6)
	return true


# ================================================================ the table
class Table extends Mini:
	const BALL := 7.0
	const LEFT := Vector2(86, 455)
	const RIGHT := Vector2(204, 455)
	const LONG := 50.0
	const REST := 0.48
	const RAISED := -0.5
	const BUMPS := [Vector2(98, 158), Vector2(192, 158), Vector2(145, 222)]
	const HOLE := Vector2(145, 84)
	## Everything that doesn't move, and what sort it is: 0 a wall, 1 a slingshot
	const WALLS := [
		[Vector2(0, 160), Vector2(0, 530), 0], [Vector2(290, 136), Vector2(290, 530), 0], [Vector2(320, 160), Vector2(320, 530), 0],
		[Vector2(28, 376), Vector2(28, 410), 0], [Vector2(28, 410), Vector2(88, 450), 0], [Vector2(262, 356), Vector2(262, 410), 0], [Vector2(262, 410), Vector2(202, 450), 0],
		[Vector2(54, 350), Vector2(88, 416), 1], [Vector2(54, 350), Vector2(54, 392), 0], [Vector2(54, 392), Vector2(88, 416), 0],
		[Vector2(236, 350), Vector2(202, 416), 1], [Vector2(236, 350), Vector2(236, 392), 0], [Vector2(236, 392), Vector2(202, 416), 0],
		[Vector2(40, 176), Vector2(40, 214), 0], # the lane with the car in it
		[Vector2(0, 340), Vector2(11, 360), 0], [Vector2(11, 360), Vector2(0, 372), 0], # a bump, or everything down the left goes straight out
	]
	var balls: Array = [] # {p, v, lane: still on its way up, hole: how long it's still in there}
	var score := 0.0
	var ball := 1
	var up := [0.0, 0.0] # how far up the flippers are, 0 to 1
	var press := [false, false]
	var pull := 0.0
	var down := [false, false, false, false, false] # T R U T H
	var ufo := [false, false, false]
	var cat := [true, true] # who'll bat it back, on the left and on the right
	var x := 1 # what the bonus is worth
	var hits := 0
	var case_ := 0
	var n := 0 # how far he is with it
	var open := true # a case is going. If not, it's waiting in the saucer
	var solved := 0
	var truths := 0
	var saver := 0.0
	var spin := 0.0
	var said := "Hold it down, and let go."
	var glow := {} # what's lit up just now
	var pops: Array = [] # numbers floating up
	var shoves := 0.0
	var tilt := 0.0
	var shake := Vector2.ZERO
	var over_ := false
	var clock := 0.0
	var show_ := 0.0

	func begin() -> void:
		case_ = int(o.get("from", 0)) % JOBS.size()
		serve()

	## All of them, with the ones from the games before.
	func total() -> int: return int(o.get("from", 0)) + solved

	func auto() -> void:
		o.out.merge({"score": 12000}, true)
		end(1.0)

	func serve() -> void:
		balls = [{"p": Vector2(305, 500), "v": Vector2.ZERO, "lane": true, "hole": 0.0, "wait": true}]
		pull = 0.0
		saver = Settings.by(16.0, 9.0)
		tilt = 0.0
		shoves = 0.0
		if ball > 1: cat[0] = true

	func noise(k: String, db := -6.0) -> void: if not o.get("quiet", false): Sound.play(k, db)

	func add(k: int, at := Vector2(-1, 0)) -> void:
		score += k * (1 if not multi() else 2)
		if at.x >= 0.0 and k >= 500: pops.append([at, str(k * (1 if not multi() else 2)), 0.0])

	func multi() -> bool: return balls.size() > 1

	func launch() -> void:
		for b: Dictionary in balls:
			if b.get("wait", false):
				b.wait = false
				b.v = Vector2(0, -(690.0 + 420.0 * pull))
				noise("whoosh")
		pull = 0.0

	## Something was hit that counts towards the case.
	func count(k: String) -> void:
		hits += 1
		if not open or JOBS[case_][1] != k: return
		n += 1
		if n < JOBS[case_][2]: return
		open = false
		solved += 1
		add(10000 + 5000 * mini(total(), 6), Vector2(145, 280))
		said = JOBS[case_][3]
		noise("win")
		case_ = (case_ + 1) % JOBS.size()
		n = 0

	func in_hole(b: Dictionary) -> void:
		b.hole = 0.9
		b.p = HOLE
		b.v = Vector2.ZERO
		add(1500, HOLE)
		noise("abduct" if not open else "ding")
		if open: count("hole")
		elif total() % JOBS.size() == 0 and not multi(): # that was all six
			truths += 1
			said = "THE TRUTH. There's THREE of them."
			noise("cheer")
			for i in 2: balls.append({"p": HOLE + Vector2(-26 + i * 52, 22), "v": Vector2(-90 + i * 180, 60), "lane": false, "hole": 0.5 + i * 0.7})
			saver = Settings.by(16.0, 9.0)
			open = true
		else:
			open = true
			said = "The next case: " + (JOBS[case_][0] as String).to_lower() + "."

	func step(dt: float) -> void:
		if ended or robot: return
		if over_:
			show_ += dt
			return
		press = [Input.is_action_pressed("g_left") or Input.is_action_pressed("g_prev"), Input.is_action_pressed("g_right") or Input.is_action_pressed("g_next")]
		if balls.any(func(b: Dictionary) -> bool: return b.get("wait", false)):
			if Input.is_action_pressed("g_use") or Input.is_action_pressed("g_down"): pull = minf(1.0, pull + dt * 0.9)
			elif pull > 0.0: launch()
		run(minf(dt, 0.05))

	func run(dt: float) -> void:
		clock += dt
		saver = maxf(0.0, saver - (dt if not balls.any(func(b: Dictionary) -> bool: return b.get("wait", false)) else 0.0))
		shoves = maxf(0.0, shoves - dt * 0.4)
		shake = shake.lerp(Vector2.ZERO, minf(1.0, dt * 12.0))
		spin = maxf(0.0, spin - dt)
		for k: Variant in glow.keys():
			glow[k] -= dt * 4.0
			if glow[k] <= 0.0: glow.erase(k)
		for q: Array in pops: q[2] += dt
		pops = pops.filter(func(q: Array) -> bool: return q[2] < 1.0)
		var was := up.duplicate()
		var parts := ceili(dt * 500.0)
		var h := dt / parts
		for i in parts:
			for s in 2:
				var to := 1.0 if press[s] and tilt <= 0.0 else 0.0
				var had: float = up[s]
				up[s] = move_toward(up[s], to, h * (17.0 if to > 0.5 else 9.0))
				_turn[s] = (up[s] - had) * (RAISED - REST) / h
			for b: Dictionary in balls: move(b, h)
		for s in 2: if was[s] == 0.0 and up[s] > 0.0: noise("thump", -14.0)
		var gone: Array = balls.filter(func(b: Dictionary) -> bool: return b.p.y > 528.0)
		for b: Dictionary in gone: lost(b)

	var _turn := [0.0, 0.0]
	var ways := [0, 0, 0] # which way they went out, for the test

	func lost(b: Dictionary) -> void:
		ways[0 if b.p.x < 30.0 else (2 if b.p.x > 260.0 else 1)] += 1
		if saver > 0.0 and tilt <= 0.0:
			noise("honk", -10.0)
			said = "That one didn't COUNT."
			b.merge({"p": Vector2(305, 500), "v": Vector2(0, -900), "lane": true}, true)
			saver = maxf(0.0, saver - 3.0)
			return
		balls.erase(b)
		if not balls.is_empty(): return
		noise("bad", -8.0)
		var extra := hits * 50 * x
		score += extra
		said = "Bonus: %d, times %d. Ball %d's gone." % [hits * 50, x, ball]
		hits = 0
		ball += 1
		if ball > 3:
			over_ = true
			said = "That's all three."
		else: serve()

	func move(b: Dictionary, h: float) -> void:
		if b.get("wait", false): return
		if b.hole > 0.0:
			b.hole -= h
			if b.hole <= 0.0: # out it comes, and not straight back in
				b.v = Vector2(randf_range(-130, 130), 190)
				b["cool"] = clock + 0.8
			return
		var v: Vector2 = b.v
		v.y += Settings.by(400.0, 520.0) * h
		v = v.limit_length(1150.0)
		var p: Vector2 = b.p + v * h
		if b.lane and p.x < 282.0: b.lane = false
		if b.lane and p.y > 505.0: # not hard enough. Have another go
			b.merge({"p": Vector2(305, 500), "v": Vector2.ZERO, "wait": true}, true)
			return
		# the arch over the top
		var c := p - Vector2(160, 160)
		if p.y < 160.0 and c.length() > 160.0 - BALL:
			var a := -c.normalized()
			p = Vector2(160, 160) - a * (160.0 - BALL)
			if v.dot(a) < 0.0: v -= a * v.dot(a) * 1.15
		for i in WALLS.size() + (0 if b.lane else 1):
			var w: Array = WALLS[i] if i < WALLS.size() else [Vector2(290, 136), Vector2(318, 128), 0] # it can't go back down the lane
			var q := Geometry2D.get_closest_point_to_segment(p, w[0], w[1])
			var d := p - q
			if d.length_squared() >= BALL * BALL or d == Vector2.ZERO: continue
			var a := d.normalized()
			p = q + a * BALL
			var into := v.dot(a)
			if into >= 0.0: continue
			v -= a * into * 1.42
			if w[2] == 1 and into < -40.0 and tilt <= 0.0:
				v += a * 300.0
				glow["s%d" % i] = 1.0
				add(110)
				count("sling")
				noise("tick", -4.0)
		for i in 3:
			var d: Vector2 = p - BUMPS[i]
			if d.length() < 20.0 + BALL:
				var a := d.normalized()
				p = BUMPS[i] + a * (20.0 + BALL)
				v = v - a * minf(0.0, v.dot(a)) + a * (maxf(300.0, -v.dot(a) * 0.9) if tilt <= 0.0 else 60.0)
				v = v.rotated(randf_range(-0.08, 0.08))
				glow["b%d" % i] = 1.0
				add(500, BUMPS[i] - Vector2(0, 22))
				count("bump")
				noise("pop", -5.0)
		for i in 5: # T R U T H, down the left
			if down[i]: continue
			var y := 238.0 + i * 21.0
			if p.x < 10.0 + BALL and p.y > y - 11.0 and p.y < y + 11.0 and v.x < 0.0:
				down[i] = true
				v.x = absf(v.x) * 0.6 + 60.0
				p.x = 10.0 + BALL
				add(1000, Vector2(30, y))
				count("drop")
				noise("clunk", -6.0)
				if down.all(func(q: bool) -> bool: return q):
					down.fill(false)
					x = mini(5, x + 1)
					cat[0] = true
					add(5000, Vector2(60, 280))
					said = "T, R, U, T, H. The bonus is times %d. The cat's back on the left." % x
					noise("good")
		for i in 3: # U F O, down the right
			var y := 246.0 + i * 30.0
			if p.x > 280.0 - BALL and p.x < 290.0 and p.y > y - 14.0 and p.y < y + 14.0 and v.x > 0.0:
				v.x = -absf(v.x) * 0.6 - 60.0
				p.x = 280.0 - BALL
				if not ufo[i]:
					ufo[i] = true
					add(1500, Vector2(256, y))
				else: add(250)
				glow["u%d" % i] = 1.0
				count("ufo")
				noise("ding", -8.0)
				if ufo.all(func(q: bool) -> bool: return q):
					ufo.fill(false)
					cat[1] = true
					add(5000, Vector2(230, 280))
					said = "U, F, O. The cat's watching the right side too."
					noise("good")
		if p.x < 40.0 and (b.p.y - 195.0) * (p.y - 195.0) < 0.0: # past the car
			spin = 1.2
			add(int(clampf(v.length() / 60.0, 2, 14)) * 200, Vector2(22, 180))
			count("spin")
			noise("squeak", -10.0)
		if p.distance_to(HOLE) < 13.0 and v.length() < 620.0 and not b.lane and clock > b.get("cool", 0.0):
			in_hole(b)
			return
		for s in 2: # the cat
			var out: bool = p.x < 26.0 if s == 0 else (p.x > 264.0 and p.x < 290.0)
			if out and p.y > 470.0 and v.y > 0.0 and cat[s] and tilt <= 0.0:
				cat[s] = false
				p.x = 14.0 if s == 0 else 276.0
				v = Vector2(randf_range(-6, 6), -760.0)
				glow["cat%d" % s] = 3.0
				said = "The cat BATTED it. Commander Biscuits, in the clutch."
				noise("meow")
		for s in 2:
			var root := LEFT if s == 0 else RIGHT
			var a := lerpf(REST, RAISED, up[s])
			var way := Vector2(cos(a) * (1.0 if s == 0 else -1.0), sin(a))
			var q := Geometry2D.get_closest_point_to_segment(p, root, root + way * LONG)
			var d := p - q
			if d.length() >= BALL + 5.0 or d == Vector2.ZERO: continue
			var e := d.normalized()
			p = q + e * (BALL + 5.0)
			var w: float = _turn[s] * (1.0 if s == 0 else -1.0)
			var arm := q - root
			var moving := Vector2(-arm.y, arm.x) * w
			var into := (v - moving).dot(e)
			if into < 0.0: v -= e * into * (1.3 if absf(w) < 0.1 else 1.12)
		b.p = p
		b.v = v

	func shove() -> void:
		if tilt > 0.0 or over_: return
		shoves += 1.0
		shake = Vector2(randf_range(-9, 9), -8)
		noise("thud", -8.0)
		for b: Dictionary in balls: if b.hole <= 0.0 and not b.get("wait", false): b.v += Vector2(randf_range(-90, 90), -110)
		if shoves > 2.6:
			tilt = 1.0
			saver = 0.0
			said = "TILT. It knows what I DID."
			noise("bad")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if over_:
			if show_ > 0.7 and (pressed(e) or e.is_action_pressed("g_back")):
				get_viewport().set_input_as_handled()
				finish()
			return
		if e.is_action_pressed("g_up"): shove()
		elif e.is_action_pressed("g_back"): finish()
		elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT and e.pressed: # one button's enough to start it
			pull = 0.8
			launch()
		else: return
		get_viewport().set_input_as_handled()

	func finish() -> void:
		# the sixth has to be handed in at the saucer. If it wasn't, it's still to do
		o.out.merge({"score": int(score), "truth": truths, "solved": solved - int(solved > 0 and not open and total() % JOBS.size() == 0)}, true)
		end(1.0)

	## For the test: somebody who sees it coming, `late` seconds after it does.
	func play_itself(late: float) -> Dictionary:
		var secs := 0.0
		var hold := [0.0, 0.0]
		var due := [-1.0, -1.0]
		var still := 0.0
		while not over_ and secs < 900.0:
			secs += 1.0 / 60.0
			if balls.any(func(b: Dictionary) -> bool: return b.get("wait", false)):
				pull = randf_range(0.2, 1.0)
				launch()
			for s in 2:
				var near := false
				for b: Dictionary in balls:
					var q: Vector2 = b.p + b.v * 0.03
					var u: float = (q.x - LEFT.x) if s == 0 else (RIGHT.x - q.x)
					if u > 14.0 and u < 58.0 and q.y > 440.0 and q.y < 492.0 and b.v.y > -20.0: near = true
				if near and due[s] < 0.0 and hold[s] <= 0.0: due[s] = randf_range(0.0, late * 2.0)
				if due[s] >= 0.0:
					due[s] -= 1.0 / 60.0
					if due[s] < 0.0: hold[s] = 0.16
				hold[s] -= 1.0 / 60.0
				press[s] = hold[s] > 0.0
			run(1.0 / 60.0)
			still = still + 1.0 / 60.0 if balls.all(func(b: Dictionary) -> bool: return b.v.length() < 6.0 and b.hole <= 0.0) else 0.0
			if still > 6.0: return {"secs": secs, "stuck": true}
		return {"secs": secs, "stuck": secs >= 900.0}

	func lit(k: String, c: Color) -> Color: return c.lerp(Color.WHITE, clampf(glow.get(k, 0.0), 0.0, 1.0) * 0.75)

	func _draw() -> void:
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.7))
		draw_rect(area, Color("121416"))
		var a := area.position
		draw_rect(Rect2(a + Vector2(272, 0), Vector2(336, 540)), Color("5a4a9a"))
		draw_set_transform(a + Vector2(280, 10) + shake)
		draw_rect(Rect2(0, 0, 320, 520), Color("0e1534"))
		_art()
		_parts()
		for b: Dictionary in balls:
			if b.hole > 0.0: continue
			draw_circle(b.p + Vector2(2, 3), BALL, Color(0, 0, 0, 0.4))
			draw_circle(b.p, BALL, Color("c8d0d8"))
			draw_circle(b.p - Vector2(2, 2), 2.6, Color.WHITE)
		for q: Array in pops: middle(q[0] - Vector2(0, q[2] * 26), q[1], 17, Color(Color("ffe88a"), 1.0 - q[2]), Kit.bold)
		if tilt > 0.0: middle(Vector2(145, 310), "TILT", 60, Color("ff5a4a"), Kit.title)
		if over_: _done()
		draw_set_transform(Vector2.ZERO)
		_sides(a)

	func _art() -> void:
		for i in 60: draw_circle(Vector2((i * 97) % 318, (i * 61) % 516), 0.8 + i % 3 * 0.5, Color(1, 1, 1, 0.3))
		draw_colored_polygon(PackedVector2Array([Vector2(120, 92), Vector2(170, 92), Vector2(238, 340), Vector2(52, 340)]), Color(0.6, 1.0, 0.5, 0.07 + 0.03 * sin(clock * 2.0))) # its light
		draw_circle(Vector2(145, 380), 62, Color("1c2a50"))
		draw_colored_polygon(PackedVector2Array([Vector2(110, 392), Vector2(110, 362), Vector2(145, 338), Vector2(180, 362), Vector2(180, 392)]), Color("3a3a5a")) # the house, from above the drain
		draw_rect(Rect2(124, 380, 12, 8), Color("ffd070"))
		# off the arch, it's not the table any more
		for s in 2:
			var l := PackedVector2Array([Vector2(320.0 * s, 0)])
			for i in 13: l.append(Vector2(160, 160) + Vector2(-cos(i * PI / 24.0) * (1 if s == 0 else -1), -sin(i * PI / 24.0)) * 160.0)
			draw_colored_polygon(l, Color("5a4a9a"))
		draw_arc(Vector2(160, 160), 159, PI, TAU, 48, Color("c8a0ff"), 3.0)

	func _parts() -> void:
		var steel := Color("c8a0ff")
		for i in WALLS.size():
			var w: Array = WALLS[i]
			draw_line(w[0], w[1], lit("s%d" % i, Color("ff5a8a")) if w[2] == 1 else steel, 5.0 if w[2] == 1 else 3.0)
		for s in 2:
			var f := func(q: Vector2) -> Vector2: return q if s == 0 else Vector2(290 - q.x, q.y)
			draw_colored_polygon(PackedVector2Array([f.call(Vector2(56, 356)), f.call(Vector2(84, 412)), f.call(Vector2(56, 391))]), Color(Color("ff5a8a"), 0.35))
			# the cat, waiting by the way out
			var at: Vector2 = f.call(Vector2(14, 492))
			var c := Color("e8963a") if cat[s] or glow.has("cat%d" % s) else Color("2a2c44")
			draw_circle(at, 9, c)
			for k: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([at + Vector2(k * 9, -3), at + Vector2(k * 8, -14), at + Vector2(k * 1.5, -8)]), c)
			for k: float in [-3.5, 3.5]: draw_circle(at + Vector2(k, -1), 1.6, Color("14161a"))
		draw_circle(HOLE, 26, Color("5a7a8a")) # the saucer
		draw_circle(HOLE, 21, Color("8aa8b8"))
		for i in 8: draw_circle(HOLE + Vector2.from_angle(i * TAU / 8 + clock) * 23.5, 2.4, Color("ffe05a") if (not open and int(clock * 6.0) % 2 == i % 2) else Color("4a5a6a"))
		draw_circle(HOLE, 12, Color("0a0c14"))
		if balls.any(func(b: Dictionary) -> bool: return b.hole > 0.0): draw_circle(HOLE, 9, Color("9aff7a"))
		if not open: middle(HOLE + Vector2(0, 46), "IN HERE", 15, Color("ffe05a") if int(clock * 4.0) % 2 else Color("9a8a3a"), Kit.bold)
		for i in 3:
			var c := lit("b%d" % i, [Color("e84a7a"), Color("3ab8d8"), Color("e8b83a")][i])
			var r := 20.0 + 3.0 * clampf(glow.get("b%d" % i, 0.0), 0.0, 1.0)
			draw_circle(BUMPS[i], r + 2, c.darkened(0.5))
			draw_circle(BUMPS[i], r, c)
			draw_circle(BUMPS[i], 13, Color("f4f4f0")) # they're eyes. They look at it
			var to: Vector2 = balls[0].p if not balls.is_empty() else Vector2(145, 500)
			draw_circle(BUMPS[i] + (to - BUMPS[i]).normalized() * 5.0, 6, Color("14161a"))
		for i in 5:
			var y := 238.0 + i * 21.0
			draw_rect(Rect2(1, y - 9, 9 if not down[i] else 3, 18), Color("5ae8a0") if not down[i] else Color("24443a"))
			middle(Vector2(24, y + 6), "TRUTH"[i], 16, Color("5ae8a0") if down[i] else Color("3a5a5a"), Kit.bold)
		for i in 3:
			var y := 246.0 + i * 30.0
			draw_rect(Rect2(280, y - 12, 9, 24), lit("u%d" % i, Color("ffa03a")))
			middle(Vector2(265, y + 6), "UFO"[i], 16, Color("ffa03a") if ufo[i] else Color("5a4a3a"), Kit.bold)
		var k := absf(cos(clock * 26.0)) if spin > 0.0 else 1.0 # the car, on a pin
		draw_rect(Rect2(6, 195 - 7 * k, 28, 14 * k), Color("e8e0d0"))
		draw_line(Vector2(2, 195), Vector2(38, 195), Color("9aa0a6"), 2.0)
		for s in 2:
			var root := LEFT if s == 0 else RIGHT
			var g_ := lerpf(REST, RAISED, up[s])
			var tip := root + Vector2(cos(g_) * (1.0 if s == 0 else -1.0), sin(g_)) * LONG
			draw_line(root, tip, Color("f4e8c8"), 10.0)
			draw_circle(root, 7, Color("f4e8c8"))
			draw_circle(tip, 5, Color("f4e8c8"))
			draw_circle(root, 3, Color("a83a4a"))
		if not balls.is_empty() and balls[0].get("wait", false):
			draw_rect(Rect2(301, 508, 8, 12), Color("9aa0a6"))
			draw_rect(Rect2(296, 480 - 140 * pull, 4, 140 * pull), Color("ffe05a").lerp(Color("ff5a4a"), pull))
		if saver > 0.0 and tilt <= 0.0: middle(Vector2(145, 512), "STILL SAFE", 14, Color("9aff7a") if int(clock * 5.0) % 2 or saver > 3.0 else Color("3a5a3a"), Kit.bold)

	func _done() -> void:
		draw_rect(Rect2(20, 190, 250, 130), Color(0.04, 0.05, 0.12, 0.94))
		draw_rect(Rect2(20, 190, 250, 130), Color("ffe05a"), false, 2)
		middle(Vector2(145, 226), "THREE BALLS, GONE", 20, Color("c8a0ff"), Kit.bold)
		middle(Vector2(145, 270), comma(int(score)), 36, Color("ffe05a"), Kit.title)
		middle(Vector2(145, 304), "A NEW BEST" if score > Pinball.best() else "%s: done" % Controls.key("use"), 18, UI.TEXT)

	func comma(k: int) -> String:
		var s := str(k)
		for i in range(s.length() - 3, 0, -3): s = s.insert(i, ",")
		return s

	func _sides(a: Vector2) -> void:
		text(a + Vector2(22, 40), "THE TRUTH IS", 26, Color("ffe05a"), Kit.title)
		text(a + Vector2(22, 68), "UP HERE", 26, Color("ffe05a"), Kit.title)
		text(a + Vector2(22, 118), comma(int(score)), 36, UI.TEXT, Kit.title)
		text(a + Vector2(22, 146), "Ball %d of 3.  Bonus times %d" % [mini(ball, 3), x], 18, UI.DIM)
		text(a + Vector2(22, 192), "On the case" if open else "In the saucer", 18, UI.DIM)
		text(a + Vector2(22, 218), (JOBS[case_][0] as String) if open else "Another case", 22, UI.GREEN, Kit.bold)
		if open: bar(a + Vector2(22, 232), 226, float(n) / JOBS[case_][2], UI.GREEN)
		for i in 6: draw_circle(a + Vector2(32 + i * 26, 268), 8, Color("ffe05a") if i < total() % 6 or (not open and total() % 6 == 0) else Color("34383c"))
		draw_multiline_string(Kit.hand, a + Vector2(22, 314), said, HORIZONTAL_ALIGNMENT_LEFT, 236, 22, 5, UI.TEXT)
		var r := a + Vector2(628, 40)
		text(r, "THE BOARD", 24, Color("c8a0ff"), Kit.title)
		var y := 34
		var me := maxi(Pinball.best(), int(score))
		var put := false
		for q: Array in Pinball.SCORES + [["", -1]]:
			if not put and me > q[1]:
				put = true
				text(r + Vector2(0, y), "Norb", 20, UI.GREEN, Kit.bold)
				text(r + Vector2(150, y), comma(me), 20, UI.GREEN, Kit.bold)
				y += 27
			if q[1] < 0: break
			text(r + Vector2(0, y), q[0], 20, UI.TEXT if me <= q[1] else UI.DIM)
			text(r + Vector2(150, y), comma(q[1]), 20, UI.TEXT if me <= q[1] else UI.DIM)
			y += 27
		y = 330
		for q: Array in [["[%s] [%s]" % [Controls.key("prev"), Controls.key("next")], "the flippers"], [Controls.key("use"), "hold, let go: shoot"], ["Up", "give it a shove"], [Controls.key("back"), "that's enough"]]:
			text(r + Vector2(0, y), q[0], 18, UI.TEXT, Kit.bold)
			text(r + Vector2(78, y), q[1], 18, UI.DIM)
			y += 28

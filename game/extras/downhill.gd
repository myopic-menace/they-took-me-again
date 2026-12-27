class_name Downhill
extends RefCounted
## SPOILERS. An orange gets to Kiran's house every morning, and there's writing on it. It's Dot. He had a cough and he lived on chips, and when she
## gave him an orange he said thanks and left it on the counter. So she's up on Butter Street at ten after five, rolling it down to him.

const CRATE := [-71.6, 4.4] # on Waffle Street, just around the corner from Whisk Lane
const BOARD := [-61.6, -21.5] # on Syrup Street
const RAMP := [-68.0, -49.9] # at the top, on Butter Street, in line with the lane

const CASES := [
	{"id": "orange", "from": 2, "sticker": "question", "tell": 2, "turn": 8, "title": "It Came by Itself", "lead": "An orange turns up at Kiran's house every morning. Nobody brings it. It's got WRITING on it. He thinks it's the universe, and he's asked me to check.",
		"stops": [
			{"at": "og_crate", "place": "pudding", "hint": "Kiran's house is on Waffle Street, out west, by the corner of Whisk Lane. He says it always stops in the same spot, right at the corner.", "no": "Good pillow. Lots of folks own a pillow.", "got": "It lands on a pillow, in a crate. \"EAT THIS.\" And it comes from up Whisk Lane.",
				"talk": [["Norb", "It's a crate, with a pillow in it. Somebody wants this thing to land softly."], ["Norb", "And there's today's. It's an orange. It says \"EAT THIS.\""], ["Norb", "Kiran eats them. He says you don't say no to the universe."],
					["Norb", "The universe doesn't own a pillowcase. And if it did, it wouldn't iron it."], ["Norb", "There's a skid mark on the curb, and it's a bit sticky. It comes from up Whisk Lane. That's north. That's uphill."]]},
			{"at": "og_board", "place": "pudding", "hint": "One street up Whisk Lane is Syrup Street. An orange would go straight off down there, if nobody stopped it. So somebody's stopping it. I'll look on the corner.", "no": "Lost that in March. Finders keepers.", "got": "A board, to bounce it around the corner. It's held up by the handle of a squeegee.",
				"talk": [["Norb", "There's a board, leaning on the curb. It's got dents in it. Round ones."], ["Norb", "So it comes down the hill, and it's about to go off along Syrup Street. Bonk. Back in the lane."], ["Norb", "They've kept score, in pencil. The first week's all X's. Then it's check marks, and it's been check marks ever since."],
					["Norb", "This isn't a prank. Somebody stood out here in the dark, and did geometry."], ["Norb", "And that's a squeegee holding it up. It's only the handle. Somebody's got a very short squeegee."]]},
			{"at": "og_ramp", "place": "pudding", "hint": "One more street up, and that's Butter Street. Whisk Lane stops there. It's the top of the hill. Whatever's rolling, that's where it starts.", "got": "A receipt for every orange, at 5:10 in the morning. On the back of the last one: \"Cough's gone.\"",
				"talk": [["Norb", "It's a piece of rain gutter, on two milk crates. It's pointed down Whisk Lane like a cannon."], ["Norb", "There's a bag of oranges, and a marker on a string. And a nail, with receipts on it."], ["Norb", "One orange, 40 cents. 5:10 AM. One orange, 40 cents. 5:10 AM. It's every day, and it's always paid."],
					["Norb", "There's something on the back of the last one. \"Cough's gone.\""], ["Norb", "...I'd better test it. It's only science if I do it too."]],
				"mini": "turns:orange", "then": [["Norb", "It works. It went two whole streets by itself, and it got the pillow."], ["Norb", "It says \"GULP 'N' GO\" across the top of the receipts. That's where they're from. I should've started with that."]]}],
		"at": "@Dot", "place": "pudding", "hint": "The receipts are from the Gulp 'n' Go. There's only one person who's in there at ten after five in the morning. Tell Dot what I found up on the hill.",
		"talk": [["Norb", "Where's the handle of your squeegee, Dot?"], ["Dot", "Lost it."], ["Norb", "It's on Syrup Street. It's holding up a board."], ["Dot", "Huh."]],
		"q": ["It's a drill. One day, it won't be an ORANGE", "It's Kiran. He rolls them down to himself", "It's YOU. You're getting fruit into Kiran"], "right": 2,
		"wrong": ["Grapefruit, maybe. If they're on sale.", "He'd have to be up at five. Kid's never seen five.", ""],
		"after": [["Dot", "..."], ["Dot", "He had a cough."], ["Norb", "You could just GIVE him an orange. You've got a store."], ["Dot", "Did. He said thanks. Left it on the counter."], ["Dot", "Did it six times. Same orange."],
			["Norb", "But if it comes down a hill, all on its own..."], ["Dot", "He eats it."], ["Norb", "So you get up at five, and you walk to the top of town, and you roll ONE orange down two streets."], ["Dot", "It's good exercise. For the orange."],
			["Norb", "And you PAY for it? It's your own register!"], ["Dot", "It's not the store's cough."], ["Norb", "..."], ["Norb", "He's asked me who it is, Dot. He's got a right to know."], ["Dot", "He'd say thanks."], ["Norb", "...And he'd leave it on the counter."], ["Dot", "Yep."]],
		"truth": "I told Kiran I'd looked into the universe, and it checks out. It gets up at five, it pays its own way, and it doesn't want to talk about it.",
		"end": "There was an orange on our front step this morning. We're not even on a hill. It said, \"YOU TOO.\"",
		"post": ["UNIVERSE SENDS FRUIT", "\"It knew I had a cough,\" says local man", "A Waffle Street man gets an orange every morning, by hill, and he's never felt better. We asked the Gulp 'n' Go if they knew anything about it. They said, \"Next.\""]},
]

const FACTS := ["Oranges float. If you peel them, they sink. So whatever's holding them up, it's in the peel.", ["@Dot", "Sold one orange today. Good customer."]]


static func at() -> int: return int(G.cases.get("orange", 0)) if G.hero == "Norb" else 0
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Streets.out("y4")


static func people(p: Place) -> void:
	if not out(p) or p.things.has("og_crate") or at() >= 0 and not Cases.is_open("orange"): return
	var done := at() < 0 # she's still at it
	p.put("og_crate", CRATE[0], CRATE[1], 0, {}, {"id": "og_crate", "name": "A crate, with a pillow in it", "look": "\"SEE A DENTIST.\" The universe is moving on to teeth." if done else "\"EAT THIS.\" It's in very neat capitals."})
	p.put("og_board", BOARD[0], BOARD[1], 0, {}, {"id": "og_board", "name": "A board, on the corner", "look": "It's all check marks. She's put a small star by one. That was mine." if done else "It's got dents in it. They're all the same size as an orange."})
	p.put("og_ramp", RAMP[0], RAMP[1], 270, {}, {"id": "og_ramp", "name": "A piece of rain gutter", "look": "There's a sign on it now. \"NOT A SLIDE.\" It's about me." if done else "It's aimed. You don't see a lot of AIMED rain gutter."})


static var _wait := 0.0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.busy > 0 or not out(g.place) or g.norb == null: return
	if not g.place.things.has("og_crate"): people(g.place)


## Each of its things turns up when it's wanted, and can be walked up to.
static func robot(g: Game) -> void:
	var was: Variant = G.cases.get("orange")
	for n in [1, -1]:
		G.cases["orange"] = n
		await g.go("basement", "stairs")
		g.places.erase("pudding")
		await g.go("pudding", "porch")
		people(g.place)
		for id: String in ["og_crate", "og_board", "og_ramp"]:
			var there := g.place.things.has(id)
			if not there: push_error("ROBOT FAILED %s isn't there at %d" % [id, n])
			elif g.place.path(g.norb.position, g.place.things[id].at).is_empty(): push_error("ROBOT FAILED no way to " + id)
	if was == null: G.cases.erase("orange")
	else: G.cases["orange"] = was

static func orange(m: Kit.Mesher, at_: Vector3, r := 0.09) -> void:
	m.ball(at_, Vector3.ONE * r, Color("f08a28")).ball(at_ + Vector3(0, r * 0.94, 0), Vector3.ONE * r * 0.16, Color("4c8a3c"))


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	var wood := Color("a87a4a")
	match kind:
		"og_crate": # open at the side it comes in by
			m.size = Vector3(0.9, 0.5, 0.8)
			m.box(Vector3(0, 0.03, 0), Vector3(0.9, 0.05, 0.76), wood, 1)
			for y: float in [0.12, 0.27, 0.42]:
				m.box(Vector3(0, y, -0.37), Vector3(0.9, 0.1, 0.03), wood.lightened(0.08), 1)
				m.box(Vector3(-0.44, y, 0), Vector3(0.03, 0.1, 0.76), wood, 1)
			m.box(Vector3(0, 0.12, 0.37), Vector3(0.9, 0.1, 0.03), wood.lightened(0.08), 1)
			m.soft(Vector3(-0.02, 0.16, 0), Vector3(0.74, 0.2, 0.6), 0.09, Color("dfe8f2"), 16)
			orange(m, Vector3(-0.06, 0.34, 0.06), 0.11)
		"og_board":
			m.size = Vector3(1.4, 0.6, 0.5)
			m.at(Vector3(0, 0.3, 0), Vector3(-16, 0, 0)).box(Vector3.ZERO, Vector3(1.4, 0.56, 0.05), Color("c89a62"), 1)
			for i in 7: m.cyl(Vector3(-0.5 + i * 0.16 + (0.03 if i % 2 else 0.0), 0.04 + 0.06 * (i % 3), 0.024), 0.045, 0.045, 0.012, Color("8a6236"))
			for i in 12: m.box(Vector3(-0.6 + i * 0.1, -0.2, 0.03), Vector3(0.05, 0.05, 0.006), Color("a83028") if i < 4 else Color("3a6a3a"), 0, 0.03)
			m.at()
			m.bar(Vector3(0.3, 0.02, -0.5), Vector3(0.2, 0.44, -0.08), 0.03, Color("2f6ab0")).ball(Vector3(0.2, 0.45, -0.08), Vector3.ONE * 0.04, Color("e8c03a"))
		"og_ramp": # it points along the lane, and down
			m.size = Vector3(2.6, 1.0, 0.8)
			for q: Array in [[-0.95, 0.72], [0.35, 0.36]]:
				m.box(Vector3(q[0], q[1] / 2.0, 0), Vector3(0.5, q[1], 0.46), Color("3a6aa8"))
				for y in int(q[1] / 0.12): m.box(Vector3(q[0], 0.08 + y * 0.12, 0.235), Vector3(0.42, 0.04, 0.01), Color("28487a"))
			var a := Vector3(-1.2, 0.86, 0)
			var b := Vector3(1.2, 0.12, 0)
			for s: float in [-1.0, 1.0]: m.bar(a + Vector3(0, 0.05, s * 0.11), b + Vector3(0, 0.05, s * 0.11), 0.03, Color("e8ecee"))
			m.bar(a, b, 0.1, Color("c4ccd0"))
			orange(m, a + Vector3(0.12, 0.13, 0), 0.09)
			m.bar(Vector3(-1.24, 0, 0.3), Vector3(-1.24, 1.02, 0.3), 0.03, wood) # what the bag hangs on
			for i in 5: orange(m, Vector3(-1.24 + 0.07 * (i % 2 * 2 - 1) * (0.0 if i == 4 else 1.0), 0.6 + 0.12 * (i >> 1), 0.42), 0.085)
			m.box(Vector3(-0.95, 0.9, 0.18), Vector3(0.16, 0.2, 0.02), Color("f4efe2"), 0, 0.04)
		_: return false
	return true


# ================================================================ two streets, by itself
class Bounce extends Turns.Desk:
	## The hill, from above, with the top at the left. Turn the gutter, turn the board, and let one go. Every miss leaves a chalk mark, and the more
	## there are, the more of the way ahead he can see. It can't be lost: by the eighth, he's walked down there and moved the crate.
	const TOP := Vector2(70, 92)
	const PLANK := Vector2(452, 82) # the middle of it
	const HALF := 62.0
	const CRATE_AT := Vector2(770, 292)
	const DRAIN := Vector2(300, 236)
	const SPEED := 430.0
	const ALL := 8
	var aim := 0.56 # the gutter: straight down the drain, till he does something about it
	var turn := 0.2 # the board
	var ball := TOP
	var v := Vector2.ZERO
	var rolling := false
	var bounced := false
	var tries := 0
	var trail: Array = []
	var marks_: Array = [] # where the others ended up
	var done := false
	var spin := 0.0
	var pointer := false

	func begin() -> void: said = o.get("ask", "")

	func reach() -> float: return 40.0 + tries * 6.0

	## Where it goes, from the way things are set: [where it's been, whether it gets there].
	func path_() -> Array:
		var l: Array = [TOP]
		var p := TOP
		var d := Vector2.from_angle(aim)
		var hit := false
		for i in 400:
			var q := p + d * 4.0
			if not hit and _meets(p, q):
				var n := Vector2.from_angle(turn + PI / 2.0)
				d = d.bounce(n)
				hit = true
				l.append(p)
				q = p + d * 4.0
			p = q
			if p.distance_to(CRATE_AT) < reach(): return [l + [CRATE_AT], true]
			if p.distance_to(DRAIN) < 22.0: return [l + [DRAIN], false]
			if p.x < 10.0 or p.x > 838.0 or p.y < 12.0 or p.y > 364.0: break
		return [l + [p], false]

	func _meets(a: Vector2, b: Vector2) -> bool:
		var h := Vector2.from_angle(turn) * HALF
		return Geometry2D.segment_intersects_segment(a, b, PLANK - h, PLANK + h) != null

	func auto() -> void:
		if rolling or done: return
		for i in 60: # whichever way works
			for j in 40:
				aim = -0.3 + i * 0.015
				turn = -0.6 + j * 0.03
				if path_()[1]: return let_go()
		let_go()

	func _input(e: InputEvent) -> void:
		if ended or done or rolling: return
		if e is InputEventMouseMotion:
			var at_ := mouse_at(e) - area.position - Vector2(16, 54)
			if at_.x < 300.0: aim = clampf((at_ - TOP).angle(), -0.3, 0.6)
			elif at_.distance_to(PLANK) < 170.0: turn = clampf((at_.y - PLANK.y) / 140.0 * (1.0 if at_.x > PLANK.x else -1.0), -0.6, 0.6)
			pointer = true
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			let_go()

	func let_go() -> void:
		if rolling or done: return
		rolling = true
		bounced = false
		ball = TOP
		v = Vector2.from_angle(aim) * SPEED
		trail = [TOP]
		tries += 1
		Sound.play("tick", -6.0, 0.8)

	func step(dt: float) -> void:
		super(dt)
		if done: return
		if not rolling:
			aim = clampf(aim + Input.get_axis("g_up", "g_down") * dt * 0.45, -0.3, 0.6)
			turn = clampf(turn + Input.get_axis("g_left", "g_right") * dt * 0.7, -0.6, 0.6)
			return
		spin += dt * 9.0
		var left := v.length() * dt
		while left > 0.0 and rolling:
			var by := minf(left, 4.0)
			left -= by
			_go(by)

	func _go(by: float) -> void:
		var q := ball + v.normalized() * by
		if not bounced and _meets(ball, q):
			v = v.bounce(Vector2.from_angle(turn + PI / 2.0))
			bounced = true
			trail.append(ball)
			Sound.play("bonk", -6.0, 1.2)
			q = ball + v.normalized() * by
		ball = q
		if ball.distance_to(CRATE_AT) < reach(): return _in(o.good[0 if tries == 1 else 1])
		if ball.distance_to(DRAIN) < 22.0: return _miss(o.drain)
		if ball.x < 10.0 or ball.x > 838.0 or ball.y < 12.0 or ball.y > 364.0: _miss(o.past if bounced else o.wide)

	func _in(s: String) -> void:
		rolling = false
		done = true
		ball = CRATE_AT
		said = s
		good = true
		Sound.play("ding")
		end(clampf(1.08 - tries * 0.08, 0.5, 1.0), 3.6)

	func _miss(l: Array) -> void:
		rolling = false
		marks_.append(ball)
		if tries >= ALL: return _in(o.last)
		say(l[(tries - 1) % l.size()], false)

	var hill: Scenery
	var fruit: Scenery

	func _hill() -> void:
		hill = Scenery.new(self, Vector2(848, 376), 188, {"tilt": 74.0})
		hill.ground(Color("5f9450"), 15, 3.0)
		var m := hill.m
		var flat := func(x: float, y: float, w: float, h: float, c: Color, up: float, pat := 0) -> void:
			var a: Vector3 = hill.floor_at(x, y)
			var b: Vector3 = hill.floor_at(x + w, y + h)
			m.box(Vector3((a.x + b.x) / 2.0, up / 2.0, (a.z + b.z) / 2.0), Vector3(absf(b.x - a.x), up, absf(b.z - a.z)), c, pat)
		flat.call(0, 60, 848, 200, Color("c9c4b6"), 0.03) # Whisk Lane, going down to the right, and the sidewalks
		flat.call(0, 74, 848, 172, Color("5c5f66"), 0.04)
		for x: float in [372.0, 690.0]: # Syrup Street and Waffle Street, across it
			flat.call(x, 0, 124, 376, Color("5c5f66"), 0.041)
			flat.call(x - 12, 0, 12, 60, Color("c9c4b6"), 0.03)
			flat.call(x + 124, 0, 12, 60, Color("c9c4b6"), 0.03)
			flat.call(x - 12, 260, 12, 116, Color("c9c4b6"), 0.03)
			flat.call(x + 124, 260, 12, 116, Color("c9c4b6"), 0.03)
		for i in 12: flat.call(20 + i * 72, 158, 34, 5, Color("e8d060"), 0.05)
		m.cyl(hill.floor_at(DRAIN.x, DRAIN.y), 0.3, 0.3, 0.06, Color("33353a"), 0, 0, 18)
		for i in 4: m.box(hill.floor_at(DRAIN.x - 13 + i * 9, DRAIN.y) + Vector3(0, 0.07, 0), Vector3(0.05, 0.02, 0.44), Color("8a8e96"))
		var c := hill.floor_at(CRATE_AT.x, CRATE_AT.y)
		m.box(c + Vector3(0, 0.06, 0), Vector3(0.96, 0.12, 0.8), Color("a87a4a"), 1).soft(c + Vector3(0, 0.16, 0), Vector3(0.78, 0.16, 0.62), 0.07, Color("dfe8f2"), 16)
		for q: Array in [[150, 330, 0.62], [250, 345, 0.5], [585, 330, 0.66], [600, 26, 0.5], [225, 22, 0.55], [330, 330, 0.42]]:
			m.ball(hill.floor_at(q[0], q[1]) + Vector3(0, 0.25, 0), Vector3.ONE * float(q[2]), Color("3f7a3c"), 20)
		var k := Kit.Mesher.new()
		Downhill.orange(k, Vector3(0, 0.3, 0), 0.3)
		fruit = Scenery.alone(self, Kit.show(k.done()), Vector2(130, 130)) # no smaller, or it squashes

	func _bar(at_: Vector2, how: float, half: float, thick: float, c: Color) -> void:
		var d := Vector2.from_angle(how)
		draw_line(at_ - d * half + Vector2(3, 5), at_ + d * half + Vector2(3, 5), Color(0, 0, 0, 0.3), thick)
		draw_line(at_ - d * half, at_ + d * half, c.darkened(0.3), thick)
		draw_line(at_ - d * half - Vector2(0, 2), at_ + d * half - Vector2(0, 2), c, thick - 5)

	func _draw() -> void:
		frame(o.title, "" if done else "Orange %d" % tries if rolling else "%s up and down: the gutter     Left and right: the board     %s: let it go" % [Controls.key("move"), Controls.key("use")])
		var z := area.position + Vector2(16, 54)
		if hill == null: _hill()
		hill.show(self, z)
		for q: Array in [["BUTTER", Vector2(18, 30)], ["SYRUP", Vector2(396, 366)], ["WAFFLE", Vector2(708, 366)]]: text(z + q[1], q[0], 20, Color(1, 1, 1, 0.85), Kit.bold)
		for q: Vector2 in marks_:
			for s: float in [-1.0, 1.0]: draw_line(z + q + Vector2(-7, -7 * s), z + q + Vector2(7, 7 * s), Color(1, 1, 1, 0.8), 3)
		if not rolling and not done: # as far as he can tell
			var l: Array = path_()[0]
			var left := 210.0 + tries * 130.0
			for i in l.size() - 1:
				var a: Vector2 = l[i]
				var b: Vector2 = l[i + 1]
				var far := a.distance_to(b)
				for n in int(minf(left, far) / 18.0): draw_circle(z + a.move_toward(b, (n + 1) * 18.0), 3.0, Color(1, 1, 1, 0.8))
				left -= far
				if left <= 0.0: break
		_bar(z + PLANK, turn, HALF, 15.0, Color("d8a868"))
		_bar(z + TOP - Vector2.from_angle(aim) * 18.0, aim, 44.0, 22.0, Color("dfe6ea"))
		draw_circle(z + ball + Vector2(3, 6), 10, Color(0, 0, 0, 0.28))
		fruit.stand(self, z + ball + Vector2(0, 13 + (absf(sin(spin)) * -4.0 if rolling else 0.0)))
		speaks(436)

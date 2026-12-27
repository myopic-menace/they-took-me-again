class_name TheBump
extends RefCounted
## SPOILERS. Somebody plays the old man in Custard Park whenever he's not looking, and wins. It's the lid trucks: there's a pothole on Skillet
## Road, and everything on the table jumps one square. He's 41 games down to Consolidated Lid. In the end he'd sooner lose to Norb.

const MAN := "Old Man At The Board"
const BOOK := [204.9, 239.4] # beside the chess table
const HOLE := [204.0, 263.0]
const TIMES := [74.4, 250.3]
const SEAT := [202.4, 239.0]

const CASES := [
	{"id": "bump", "from": 4, "sticker": "pyramid", "tell": 2, "turn": 56, "title": "Your Move", "lead": "There's a chess table in Custard Park, way down south. The pieces move. There's nobody there, and they're winning.",
		"stops": [
			{"at": "tq_book", "place": "pudding", "hint": "Custard Park's at the bottom of Ladle Lane, between Last Street and Skillet Road. The chess table's on the east side. I'm not going to TOUCH anything.", "got": "\"ME v. LEROY\": fourteen years. Then \"ME v. ?\" He's down 41 games to 6, and he's never SEEN him.",
				"talk": [["Norb", "It's a notebook. \"ME v. LEROY.\" That's fourteen years of games, and then Leroy moved away."], ["Norb", "Then it's \"ME v. ?\" It's a QUESTION mark. He sits down in the morning, and somebody's moved."],
					["Norb", "\"He's quick. He's rude. He opens with everything at once.\" And he's written down what time."], ["Norb", "\"4:10. 5:25. 6:40.\" Who plays chess at 5:25 in the morning?"], ["Norb", "...The horse just moved."], ["Norb", "It MOVED! I was looking right at it! It went one square to the RIGHT!"]]},
			{"at": "tq_hole", "place": "pudding", "hint": "Something went by on Skillet Road, just when the horse moved. That's straight south of the chess table. I'll look at the road.", "got": "It's a pothole the size of a bathtub. There's a hubcap in it, and there's a lid.",
				"talk": [["Norb", "You could keep a DOG in that."], ["Norb", "Somebody's put up a sign. \"BUMP.\" Somebody else has put, \"YES.\""], ["Norb", "There's a hubcap in it. And there's a lid. It's a jar lid. It hasn't got a jar."],
					["Norb", "My teeth are humming. The GROUND'S humming. ...There it goes again. Something very big just went by."]]},
			{"at": "tq_times", "place": "pudding", "hint": "There's only one place that's got lids to spare. Consolidated Lid's on Skillet Road too, a long way west, over Fork Lane. I'll see what they've put up outside.", "got": "\"TRUCKS OUT: 4:10. 5:25. 6:40.\" Forty a week. They go east, past the park.",
				"talk": [["Norb", "\"TRUCKS OUT.\" It's a timetable. 4:10. 5:25. 6:40."], ["Norb", "Those are HIS times. They're in his notebook. It's the same ones, to the minute."], ["Norb", "\"DRIVERS: MIND THE HOLE. We're losing one lid in every forty.\""],
					["Norb", "And there's nothing on Sundays. In the notebook, he's never lost on a Sunday."]]}],
		"at": "@" + MAN, "place": "pudding", "hint": "4:10, 5:25, 6:40, and never on a Sunday. He'll be at his table, in Custard Park. Tell the old man who's been beating him.",
		"talk": [[MAN, "Shh. He's thinking."], ["Norb", "There's nobody there."], [MAN, "He's very patient."]],
		"q": ["It's LEROY. He's been coming back at night", "It's a CHESS machine. There's a man inside it", "It's a truck full of LIDS. It hits a hole"], "right": 2,
		"wrong": ["Leroy'd have said hello, son. And he never could castle.", "I looked under the table. There's gum.", ""],
		"after": [["Norb", "Everything on this table jumps one square to the RIGHT!"], [MAN, "..."], [MAN, "I had it down as a very aggressive style."], ["Norb", "You're forty one games down to CONSOLIDATED LID!"],
			[MAN, "He took my queen on the Fourth of July."], ["Norb", "They're CLOSED on the Fourth of July."], [MAN, "Then that one was a squirrel."], [MAN, "..."], [MAN, "I'd just gotten used to him, is all. He never gloated."],
			["Norb", "Well, he's got a weakness. He only knows one move."]],
		"encore": {"mini": "turns:bump", "then": [[MAN, "Ha! Off the table! King and ALL!"], ["Norb", "You beat him! You beat forty TRUCKS!"], [MAN, "Forty one to seven. I'll put that in the book."], [MAN, "..."], [MAN, "You any good, son?"], ["Norb", "I'm terrible."],
			[MAN, "Good. Sit down."]]},
		"truth": "He's been losing to a pothole for three years. I've looked at the games. It's better than I am.",
		"end": "They offered to fill in the hole. He asked them to leave it till he's caught up. He's at thirty nine. He says I'm good practice for playing something with no brain.",
		"post": ["LID FIRM WINS CHESS TITLE", "\"We had no idea,\" says driver", "Consolidated Lid has been named Custard Park champion, after three years of play that it didn't know about. The trophy is in the cab of Truck 6. It was in the cab of Truck 6. It's in the hole."]},
]

const FACTS := ["There are more ways to play a game of chess than there are atoms in the universe. I've found nearly all of the ones that lose.", "Nobody's ever bought a jar for the lid. And somebody's making forty trucks of them a week."]


static func at() -> int: return int(G.cases.get("bump", 0)) if G.hero == "Norb" else 0
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Streets.out("big_park") and Streets.out("factory") and Parks.has_(p, "big")


static func people(p: Place) -> void:
	if not out(p): return
	if at() == 3: _him(p)
	if p.things.has("tq_hole") or at() >= 0 and not Cases.is_open("bump"): return
	p.put("tq_hole", HOLE[0], HOLE[1], 0, {}, {"free": true, "id": "tq_hole", "name": "A pothole", "look": "They've left it. It's got a very small plaque." if at() < 0 else "It's got its own weather.", "reach": 1.9})
	p.put("tq_book", BOOK[0], BOOK[1], 0, {}, {"id": "tq_book", "name": "A notebook", "look": "\"ME v. LIDS: 41 to 7. ME v. HAT FELLA: 206 to 0.\" He's rounding down." if at() < 0 else "He's got lovely sevens.", "free": true, "reach": 1.1})
	p.put("tq_times", TIMES[0], TIMES[1], 0, {}, {"id": "tq_times", "name": "A timetable", "look": "\"MIND THE HOLE.\" Somebody's added, \"HE'S CATCHING UP.\"" if at() < 0 else "\"TRUCKS OUT.\" So where are the trucks in?"})


## He goes home at half past five. Not when it's his move.
static func _him(p: Place) -> void:
	if not p.folk.has(MAN): p.person(MAN, SEAT[0], SEAT[1], 90, "sit")


static var _wait := 0.0
static var _was := 0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0 and at() == _was: return
	_wait = 1.0
	if g.busy > 0 or g.norb == null or not out(g.place): return
	_was = at() # whoever he's sent to next is there at once
	if at() == 3 or not g.place.things.has("tq_hole"): people(g.place)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"tq_book": # on a stump
			m.size = Vector3(0.5, 0.5, 0.5)
			m.cyl(Vector3.ZERO, 0.26, 0.23, 0.46, Color("7a5a3a"), 1).cyl(Vector3(0, 0.46, 0), 0.23, 0.23, 0.01, Color("c8a070"))
			for x: float in [-0.1, 0.1]: m.box(Vector3(x, 0.485, 0), Vector3(0.19, 0.02, 0.26), Color("f4efe2"), 0, 0.04)
			m.bar(Vector3(0.05, 0.505, 0.02), Vector3(0.16, 0.51, 0.1), 0.01, Color("e0a030"), 0, 0.03)
		"tq_hole":
			m.size = Vector3(1.9, 0.0, 1.2)
			m.swept(Vector3.ZERO, 2.4, 1.7)
			m.cyl(Vector3(0, 0.005, 0), 1.0, 0.94, 0.025, Color("4a4844"), 0, 0.02).cyl(Vector3(0, 0.03, 0), 0.86, 0.86, 0.006, Color("141414"), 0, 0.02)
			m.cyl(Vector3(-0.3, 0.036, 0.1), 0.24, 0.2, 0.03, Color("b8c0c8"), 0, 0.03).cyl(Vector3(-0.3, 0.066, 0.1), 0.08, 0.06, 0.02, Color("8a929a"), 0, 0.03)
			m.cyl(Vector3(0.36, 0.036, -0.18), 0.1, 0.1, 0.02, Color("e0b840"), 0, 0.04)
			m.bar(Vector3(1.35, 0, -0.5), Vector3(1.35, 1.0, -0.5), 0.03, Color("8a8a90"))
			m.box(Vector3(1.35, 0.95, -0.46), Vector3(0.62, 0.44, 0.02), Color("f0b830"), 0, 0.03)
			m.say(Vector3(1.35, 1.03, -0.44), Vector3.ZERO, "BUMP", 0.17, Color("2a2420"))
			m.say(Vector3(1.35, 0.85, -0.44), Vector3.ZERO, "YES", 0.13, Color("a83028"), "hand")
		"tq_times":
			m.size = Vector3(1.1, 1.0, 0.2)
			for x: float in [-0.45, 0.45]: m.bar(Vector3(x, 0, -0.03), Vector3(x, 1.5, -0.03), 0.04, Color("6a7078"))
			m.box(Vector3(0, 1.12, 0), Vector3(1.14, 0.86, 0.04), Color("2a4a6a"), 0, 0.02).box(Vector3(0, 1.04, 0.022), Vector3(1.0, 0.6, 0.01), Color("f4efe2"), 0, 0.04)
			m.say(Vector3(0, 1.44, 0.03), Vector3.ZERO, "TRUCKS OUT", 0.13, Color("f4efe2"))
			for i in 3: m.say(Vector3(0, 1.22 - i * 0.18, 0.035), Vector3.ZERO, ["4:10", "5:25", "6:40"][i], 0.16, Color("2a2420"))
		_: return false
	return true


# ================================================================ playing a truck
class Bump extends Turns.Desk:
	## Each time a truck goes by, everything on the table moves one square to the right, unless something's in the way, or he's got a finger on it. He's
	## only got the one finger. games: [[whose, what, row, column]...], and which to hold each time (for the robot). Lose the black king, and keep the white ones.
	const WIDE := 6
	const TALL := 3
	const LEFT := 0
	var on := 0
	var men: Array = [] # [whose, what, row, column, how far it still has to slide]
	var pick := 0
	var went := 0
	var jolt := 0.0
	var pause := 0.0
	var fall: Array = [] # [whose, what, row, how long ago]
	var after := "" # "next", "again"
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		_lay_out()

	func _lay_out() -> void:
		men = o.games[on].men.map(func(q: Array) -> Array: return q + [0.0])
		fall.clear()
		went = 0
		pick = 0
		if men[pick][0] != "w": pick = 1

	func auto() -> void:
		if pause > 0.0 or jolt > 0.0: return
		var want: Array = o.games[on].hold[mini(went, o.games[on].hold.size() - 1)]
		for i in men.size(): if men[i][0] == want[0] and men[i][1] == want[1]: pick = i
		truck()

	func _input(e: InputEvent) -> void:
		if ended or done or jolt > 0.0 or pause > 0.0: return
		var w := way(e)
		if w != Vector2i.ZERO: _over(w)
		elif e is InputEventMouseMotion:
			for i in men.size(): if square(men[i][2], men[i][3]).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not square(men[pick][2], men[pick][3]).has_point(mouse_at(e)): return
			truck()

	## Whatever's nearest, that way.
	func _over(w: Vector2i) -> void:
		var best := -1
		var least := 99.0
		for i in men.size():
			var d := Vector2(men[i][3] - men[pick][3], men[i][2] - men[pick][2])
			var along := d.dot(Vector2(w))
			if i == pick or along <= 0.0: continue
			var cost := along + absf(d.dot(Vector2(-w.y, w.x))) * 1.6
			if cost < least:
				least = cost
				best = i
		if best >= 0: pick = best

	func truck() -> void:
		if jolt > 0.0 or pause > 0.0 or done: return
		jolt = 0.9
		went += 1
		Sound.play("thud", -3.0)
		var held: Array = men[pick]
		var line := men.duplicate()
		line.sort_custom(func(a: Array, b: Array) -> bool: return a[3] > b[3])
		var lost: Array = []
		for q: Array in line:
			if q == held: continue
			if men.any(func(b: Array) -> bool: return b != q and b[2] == q[2] and b[3] == q[3] + 1 and not b in lost): continue
			q[3] += 1
			q[4] = 1.0
			if q[3] >= WIDE:
				lost.append(q)
				fall.append([q[0], q[1], q[2], 0.0])
		for q: Array in lost: men.erase(q)
		pick = maxi(0, men.find(held))
		if lost.any(func(q: Array) -> bool: return q[0] == "w" and q[1] in o.games[on].keep): _so("again", o.no[slips % o.no.size()], false)
		elif not men.any(func(q: Array) -> bool: return q[0] == "b" and q[1] == "king"): _so("next", o.good[on], true)
		elif went >= int(o.games[on].hold.size()) + 3: _so("again", o.slow, false)

	func _so(what: String, words: String, right: bool) -> void:
		after = what
		pause = 2.0 if not robot else 0.3
		say(words, right)

	func step(dt: float) -> void:
		super(dt)
		jolt = maxf(0.0, jolt - dt)
		for q: Array in men: q[4] = maxf(0.0, q[4] - dt * 4.0)
		for q: Array in fall: q[3] += dt
		if pause <= 0.0 or done: return
		pause -= dt
		if pause > 0.0: return
		if after == "next": on += 1
		if on < o.games.size(): _lay_out()
		else:
			on = o.games.size() - 1
			done = true
			end(marks(), 1.4)

	func square(r: int, c: int) -> Rect2: return Rect2(area.position + Vector2(130 + c * 98, 104 + r * 98), Vector2(98, 98))

	var park: Scenery
	var table_: Scenery
	var truck_: Scenery
	var finger: Scenery
	var pieces := {}

	func _park() -> void:
		park = Scenery.new(self, Vector2(848, 376), 0, {"tilt": 58.0})
		park.ground(Looker.ground(Color("5a7a4a")), 6, 2.0)
		park.m.box(park.floor_at(424, 8) + Vector3(0, 0.02, 0), Vector3(12, 0.04, 0.9), Looker.ground(Color("4a4a50"), 0.6), 7).box(park.floor_at(424, 40) + Vector3(0, 0.04, 0), Vector3(12, 0.1, 0.16), Color("a8a498"), 13) # Skillet Road
		for q: Array in [[44, 120], [40, 330], [812, 140], [806, 350]]: park.prop("bush", q[0], q[1], {}, q[1], 0.9)
		for i in 7: park.prop("tuft", 60 + i * 120, 60 + (i * 37) % 30)
		for y: float in [70.0, 372.0]: park.m.box(park.floor_at(408, y) + Vector3(0, 0.3, 0), Vector3(6.4, 0.1, 0.4), Color("8a8c88"), 13)
		table_ = Scenery.new(self, Vector2(WIDE * 98 + 40, TALL * 98 + 50), 20, {"tilt": 62.0, "clear": true})
		var z := 98.0 / 75.0 / sin(deg_to_rad(62.0))
		var c := table_.floor_at(20 + WIDE * 49, 20 + TALL * 49)
		table_.m.soft(c + Vector3(0, -0.12, 0), Vector3(WIDE * 98 / 75.0 + 0.3, 0.2, TALL * z + 0.3), 0.06, Color("8a8c88"), 13)
		for i in WIDE * TALL: table_.m.box(c + Vector3((i % WIDE - (WIDE - 1) / 2.0) * 98.0 / 75.0, 0, (i / WIDE - (TALL - 1) / 2.0) * z), Vector3(98.0 / 75.0, 0.05, z), Color("e8dcc0") if (i / WIDE + i % WIDE) % 2 == 0 else Color("a8825a"), 13, Scenery.OPEN) # he keeps it swept
		var b := Kit.Mesher.new().soft(Vector3(-0.2, 0.36, 0), Vector3(1.5, 0.5, 0.5), 0.05, Color("e8e4dc")).soft(Vector3(0.74, 0.3, 0), Vector3(0.4, 0.38, 0.46), 0.08, Color("4a7aa8")).box(Vector3(0.8, 0.38, 0.22), Vector3(0.2, 0.16, 0.04), Color("bfe0e8"))
		for x: float in [-0.7, 0.66]: b.at(Vector3(x, 0.12, 0.2), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.13, 0.13, 0.08, Color("1c1c20")).at()
		var t_ := Kit.show(b.done())
		t_.add_child(Kit.label(Transform3D(Basis.IDENTITY, Vector3(-0.2, 0.38, 0.27)), "LIDS", 0.3, Color("4a7aa8")))
		truck_ = Scenery.alone(self, t_, Vector2(160, 70))
		finger = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(0, 0.1, 0), Vector3(0.24, 0.4, 0), 0.1, Color("e8bc9c"), 0, 0, 8).ball(Vector3(0.4, 0.62, 0), Vector3(0.24, 0.26, 0.2), Color("e8bc9c")).bar(Vector3(0.46, 0.72, 0), Vector3(0.9, 1.2, 0), 0.22, Color("2b2a30"), 15).done()), Vector2(150, 110))
		for q: String in ["w", "b"]:
			var col := Color("f8f2e4") if q == "w" else Color("3e3844")
			var rim := Color("d8c8a4") if q == "w" else Color("6a6074")
			for what: String in ["king", "queen", "horse"]:
				b = Kit.Mesher.new().cyl(Vector3.ZERO, 0.4, 0.34, 0.12, col, 0, 0, 18).cyl(Vector3(0, 0.12, 0), 0.33, 0.27, 0.08, rim, 0, 0, 18)
				if what != "horse": b.cyl(Vector3(0, 0.2, 0), 0.25, 0.14, 0.4, col, 0, 0, 16).cyl(Vector3(0, 0.58, 0), 0.23, 0.23, 0.05, rim, 0, 0, 16).cyl(Vector3(0, 0.63, 0), 0.14, 0.24, 0.24, col, 0, 0, 16)
				match what:
					"king": b.box(Vector3(0, 1.02, 0), Vector3(0.09, 0.34, 0.09), rim).box(Vector3(0, 1.05, 0), Vector3(0.27, 0.09, 0.09), rim)
					"queen":
						for i in 7: b.ball(Vector3(cos(i * TAU / 7.0) * 0.22, 0.92, sin(i * TAU / 7.0) * 0.22), Vector3.ONE * 0.065, rim)
						b.ball(Vector3(0, 0.94, 0), Vector3.ONE * 0.09, col)
					"horse":
						b.bar(Vector3(-0.04, 0.2, 0), Vector3(-0.08, 0.72, 0), 0.23, col, 0, 0, 10, 0.17).bar(Vector3(-0.1, 0.78, 0), Vector3(0.3, 0.6, 0), 0.17, col, 0, 0, 9, 0.11).ball(Vector3(-0.08, 0.78, 0), Vector3.ONE * 0.18, col)
						for x: float in [-0.08, 0.08]: b.bar(Vector3(-0.12, 0.9, x), Vector3(-0.12, 1.06, x), 0.05, col, 0, 0, 5, 0.01)
						for i in 4: b.box(Vector3(-0.26 + i * 0.02, 0.84 - i * 0.14, 0), Vector3(0.12, 0.13, 0.08), rim)
						b.ball(Vector3(0.05, 0.8, 0.14), Vector3.ONE * 0.035, Color("1a161c") if q == "w" else Color("e8e0d0"))
				pieces[q + what] = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 110), {"tilt": 26.0})

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick a piece     %s: hold it, and wait for the truck     %d of %d" % [Controls.key("move"), Controls.key("use"), on + 1, o.games.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if park == null: _park()
		park.show(self, r.position)
		if jolt > 0.0: truck_.stand(self, r.position + Vector2(-90 + (1.0 - jolt / 0.9) * 1030.0, 34), r) # there it goes
		var shake := Vector2(sin(jolt * 90.0) * 4.0, cos(jolt * 70.0) * 3.0) * jolt
		table_.show(self, square(0, 0).position + shake - Vector2(20, 20))
		for i in men.size():
			var q: Array = men[i]
			var s := square(q[2], q[3])
			_man(s.get_center() + shake - Vector2(q[4] * 98.0, 0), q[0], q[1])
			if i == pick and jolt <= 0.0 and pause <= 0.0 and not done:
				draw_rect(s.grow(-3), Color(0.05, 0.05, 0.06, 0.75), false, 9.0); draw_rect(s.grow(-3), UI.GREEN, false, 5.0)
		if jolt > 0.0 and pick < men.size() and men[pick][4] <= 0.0: # his finger
			var f := square(men[pick][2], men[pick][3]).get_center() + Vector2(0, -34)
			finger.stand(self, f + Vector2(0, 8))
		for q: Array in fall:
			if q[3] < 0.9: _man(square(q[2], WIDE).get_center() + Vector2(q[3] * 30.0 - 20.0, minf(q[3] * q[3] * 200.0, r.end.y - 50 - square(q[2], 0).get_center().y)), q[0], q[1], 1.0 - q[3])
		speaks(436)

	func _man(c: Vector2, whose: String, what: String, a := 1.0) -> void:
		pieces[whose + what].stand(self, c + Vector2(0, 38), Rect2(), Color(1, 1, 1, a))

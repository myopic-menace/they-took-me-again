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
			{"at": "tq_book", "place": "pudding", "hint": "Custard Park's in the south, between Last Street and Skillet Road. The chess table's on the east side. I'm not going to TOUCH anything.", "got": "\"ME v. LEROY\": fourteen years. Then \"ME v. ?\" He's down 41 games to 6, and he's never SEEN him.",
				"talk": [["Norb", "It's a notebook. \"ME v. LEROY.\" That's fourteen years of games, and then Leroy moved away."], ["Norb", "Then it's \"ME v. ?\" It's a QUESTION mark. He sits down in the morning, and somebody's moved."],
					["Norb", "\"He's quick. He's rude. He opens with everything at once.\" And he's written down what time."], ["Norb", "\"4:10. 5:25. 6:40.\" Who plays chess at 5:25 in the morning?"], ["Norb", "...The horse just moved."], ["Norb", "It MOVED! I was looking right at it! It went one square to the RIGHT!"]]},
			{"at": "tq_hole", "place": "pudding", "hint": "Something went by on Skillet Road, just when the horse moved. That's straight south of the chess table. I'll look at the road.", "got": "It's a pothole the size of a bathtub. There's a hubcap in it, and there's a lid.",
				"talk": [["Norb", "You could keep a DOG in that."], ["Norb", "Somebody's put up a sign. \"BUMP.\" Somebody else has put, \"YES.\""], ["Norb", "There's a hubcap in it. And there's a lid. It's a jar lid. It hasn't got a jar."],
					["Norb", "My teeth are humming. The GROUND'S humming. ...There it goes again. Something very big just went by."]]},
			{"at": "tq_times", "place": "pudding", "hint": "There's only one place that's got lids to spare. Consolidated Lid's on Skillet Road too, a long way west. I'll see what they've put up outside.", "got": "\"TRUCKS OUT: 4:10. 5:25. 6:40.\" Forty a week. They go east, past the park.",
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

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick a piece     %s: hold it, and wait for the truck     %d of %d" % [Controls.key("move"), Controls.key("use"), on + 1, o.games.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("5a7a4a"))
		draw_rect(Rect2(r.position, Vector2(848, 30)), Color("3a3a3e")) # Skillet Road
		if jolt > 0.0: # there it goes
			var x := r.position.x - 150 + (1.0 - jolt / 0.9) * 1000.0
			var a := maxf(x, r.position.x)
			var b := minf(x + 130, r.end.x)
			if b > a: draw_rect(Rect2(Vector2(a, r.position.y + 2), Vector2(b - a, 24)), Color("4a7aa8"))
			if x > r.position.x and x + 90 < r.end.x: middle(Vector2(x + 60, r.position.y + 21), "LIDS", 19, Color.WHITE, Kit.bold)
		var shake := Vector2(sin(jolt * 90.0) * 4.0, cos(jolt * 70.0) * 3.0) * jolt
		draw_rect(Rect2(square(0, 0).position + shake - Vector2(12, 12), Vector2(WIDE * 98 + 24, TALL * 98 + 24)), Color("8a8c88"))
		for i in WIDE * TALL:
			var s := square(i / WIDE, i % WIDE)
			draw_rect(Rect2(s.position + shake, s.size), Color("e8dcc0") if (i / WIDE + i % WIDE) % 2 == 0 else Color("a8825a"))
		for i in men.size():
			var q: Array = men[i]
			var s := square(q[2], q[3])
			_man(s.get_center() + shake - Vector2(q[4] * 98.0, 0), q[0], q[1])
			if i == pick and jolt <= 0.0 and pause <= 0.0 and not done:
				draw_rect(s.grow(-3), UI.GREEN, false, 5.0)
		if jolt > 0.0 and pick < men.size() and men[pick][4] <= 0.0: # his finger
			var f := square(men[pick][2], men[pick][3]).get_center() + Vector2(0, -34)
			draw_line(f + Vector2(34, -44), f, Color("e8bc9c"), 17)
			draw_circle(f, 8.5, Color("e8bc9c"))
		for q: Array in fall:
			if q[3] < 0.9: _man(square(q[2], WIDE).get_center() + Vector2(q[3] * 30.0 - 20.0, minf(q[3] * q[3] * 200.0, r.end.y - 50 - square(q[2], 0).get_center().y)), q[0], q[1], 1.0 - q[3])
		speaks(436)

	func _man(c: Vector2, whose: String, what: String, a := 1.0) -> void:
		var col := Color("f8f2e4", a) if whose == "w" else Color("2e2a30", a)
		var rim := Color("6a5a48", a) if whose == "w" else Color("c8c0b0", a)
		for k in 2:
			var g := 3.0 if k == 0 else 0.0
			var q := rim if k == 0 else col
			draw_rect(Rect2(c + Vector2(-27 - g, 24 - g), Vector2(54 + g * 2, 12 + g * 2)), q)
			match what:
				"king":
					draw_colored_polygon(PackedVector2Array([c + Vector2(-20 - g, 26), c + Vector2(-13 - g, -14 - g), c + Vector2(13 + g, -14 - g), c + Vector2(20 + g, 26)]), q)
					draw_rect(Rect2(c + Vector2(-4 - g, -40 - g), Vector2(8 + g * 2, 26 + g * 2)), q)
					draw_rect(Rect2(c + Vector2(-12 - g, -33 - g), Vector2(24 + g * 2, 8 + g * 2)), q)
				"queen":
					draw_colored_polygon(PackedVector2Array([c + Vector2(-19 - g, 26), c + Vector2(-12 - g, -8), c + Vector2(12 + g, -8), c + Vector2(19 + g, 26)]), q)
					for d: float in [-18.0, 0.0, 18.0]:
						draw_line(c + Vector2(d * 0.5, -4), c + Vector2(d, -26), q, 10 + g * 2)
						draw_circle(c + Vector2(d, -29), 6 + g, q)
				"horse":
					draw_colored_polygon(PackedVector2Array([c + Vector2(-19 - g, 26), c + Vector2(-13 - g, -22 - g), c + Vector2(4, -38 - g), c + Vector2(28 + g, -10 - g), c + Vector2(24 + g, 3 + g), c + Vector2(4 + g, -3), c + Vector2(18 + g, 26)]), q)
		if what == "horse": draw_circle(c + Vector2(7, -18), 3.5, rim)

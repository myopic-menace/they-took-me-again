class_name HoldThis
extends RefCounted
## SPOILERS. A man in a hard hat gives him the end of a string, and tells him not to let go. It's Some Kid, and it's for the science fair.
## The kid's across the street the whole time, writing it all down. Extras.box("hold_this"): "best", in seconds, is how long he really did.

const KID := "Some Kid, busy"
const STEVE := "Regular Steve, holding on"

const CASES := [
	{"id": "holdthis", "from": 6, "sticker": "question", "tell": 3, "title": "Don't Let Go", "lead": "A man in a hard hat gave me the end of a string. \"Hold this,\" he said. \"Don't let go.\" And then he left. On a SCOOTER.",
		"stops": [
			{"at": "ho_cone", "place": "pudding", "hint": "I'm holding it by the orange cone, in front of the Sheriff's. He said it was IMPORTANT. He had a cone.", "got": "There's somebody on the other end of this string. It PULLED.",
				"talk": [["Norb", "Hard hat. Clipboard. His own CONE. He's from the city."], ["Norb", "He was about four feet tall. He had a mustache. It was on sideways."], ["Norb", "He said hold it, so I'm HOLDING it. How hard can it be?"]],
				"mini": "turns:hold", "then": [["Norb", "I can't feel my arm. I've tied it to his cone. That's not letting GO. That's DELEGATING."], [null, "thump"], ["Norb", "..."], ["Norb", "It PULLED. There's somebody on the other END."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "It goes all the way around the Sheriff's. He's got to have NOTICED. He's inside.", "got": "Dale held it, too. Till lunch. He never asked what it's for, because the man had a CONE.",
				"talk": [["Norb", "Dale. There's a string around your BUILDING."], ["Sheriff Buckley", "I know, son. I had a turn on it."], ["Norb", "You held it?"], ["Sheriff Buckley", "Till lunch. Short fella. Good firm voice. I told him I was sorry, I had to go, and he wrote that down."], ["Norb", "And what's it for?"], ["Sheriff Buckley", "He had a cone, son. You don't ask a man with a cone."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "Everybody who works in the street has lunch at the diner. Ask Wanda about a very short man in a hard hat.", "got": "He had a chocolate milk. His MUSTACHE came off in it. He paid with a button.",
				"talk": [["Norb", "Wanda. Short man. Hard hat. MUSTACHE."], ["Wanda", "Third stool, sugar. He had a chocolate milk. The mustache came off in it."], ["Norb", "It came OFF? He's a man of a thousand FACES."], ["Wanda", "He paid with a button. Then he asked me what time I go to bed."], ["Norb", "He's CASING the place."], ["Wanda", "He goes at eight, he said. He doesn't think it's fair."]]},
			{"at": "@" + STEVE, "place": "pudding", "hint": "Follow the string. It starts at the cone, and it goes around the side of the Sheriff's, all the way to the back. Whoever's on the other end, they're STRONG.", "got": "It's STEVE on the other end. A small man told him not to let go, so he hasn't.",
				"talk": [["Regular Steve", "DO NOT COME CLOSER. I AM HOLDING IT."], ["Norb", "STEVE? I've been around the CORNER from you! All MORNING!"], ["Regular Steve", "A SMALL MAN TOLD ME NOT TO LET GO. I HAVE NOT LET GO. I HAVE NOT SAT. THERE HAS BEEN A BIRD ON ME."], ["Norb", "Did he say what it's for?"], ["Regular Steve", "I ASKED HIM THAT. HE SAID, \"WHY?\" I THOUGHT IT WAS A VERY GOOD ANSWER."],
					["Norb", "Somebody must've got a LOOK at him. ...There's a kid across the street. He's been there all day, writing things down."]]}],
		"at": "@" + KID, "place": "pudding", "hint": "There's a kid across the street from the Sheriff's, with a notebook. He's been there the whole TIME. He might've seen the man.", "talk": [["Norb", "You. Have you seen a man in a hard hat?"], ["Some Kid", "Nope."], ["Norb", "You've got chocolate milk on your lip."], ["Some Kid", "Nope."], ["Norb", "What's in the notebook?"]],
		"doubt": {"mini": "turns:heldit", "then": [["Norb", "That's Dale. That's Wanda. That's my MOTHER. It's everybody who's had the STRING."], ["Some Kid", "I found it."]]},
		"q": ["You're MEASURING us. They're going to move the TOWN", "It's a FENCE. And we're on the INSIDE", "It's not for ANYTHING. You wanted to see how long we'd hold it"], "right": 2,
		"wrong": ["Where would they put it?", "It's string. A dog could get out.", ""],
		"after": [["Some Kid", "...It's for the science fair."], ["Norb", "WHAT is?"], ["Some Kid", "You are."], ["Norb", "I've been STUDIED? Who do you WORK for?"], ["Some Kid", "Third grade."], ["Norb", "And the hard hat? And the mustache?"], ["Some Kid", "If you've got the right hat on, grown-ups just do it. That's my whole conclusion."],
			["Norb", "That's RIDICULOUS. Nobody'd believe a thing just because there's a man in a HAT saying it."], ["Some Kid", "..."], ["Some Kid", "Can I write that down?"]],
		"encore": {"mini": "turns:chart", "then": [["Norb", "It says DISQUALIFIED."], ["Some Kid", "You used a cone."], ["Norb", "It was YOUR cone!"], ["Some Kid", "That's in there, too."], ["Norb", "And Steve's still back there. Did you TELL him it's over?"], ["Some Kid", "It isn't over. He's winning."]]},
		"truth": "It wasn't the city, and it wasn't a fence. It was homework. Five grown-ups held a string for no reason, because somebody told them to with a hat on. I've GOT a hat. I had no idea it was LOADED.",
		"end": "He came in second. A volcano won. It's always the volcano. I've told Steve that he can let go now. He said, \"THAT IS WHAT THEY WOULD SAY.\"",
		"post": ["ADULTS WILL HOLD ANYTHING, BOY FINDS", "Second place at science fair", "Given the end of a string and no reason, the average grown-up in Pudding Falls holds on for twelve minutes. One has not stopped. The judges were asked to hold the ribbon while the boy tied his shoe. They still have it."]},
]

const FACTS := ["One man in Minnesota rolled a ball of twine for twenty nine YEARS. It weighs more than a truck. Nobody ever told him he could stop."]


static func at() -> int: return int(G.cases.get("holdthis", 0)) if G.hero == "Norb" else -1


static func people(p: Place) -> void:
	if p.key != "pudding" or at() < 0 or not Cases.is_open("holdthis") or p.folk.has(STEVE): return
	put_out(p)


static func put_out(p: Place) -> void:
	p.person("Regular Steve", 88.4, 24.0, 180, "arms", STEVE)
	p.person("Some Kid", 88.2, 42.6, 180, "stand", KID)
	if p.things.has("ho_cone"): return # the things stay where they are when people are put back
	p.put("ho_string", 82.0, 30.6, 0, {}, {"free": true})
	p.put("ho_cone", 78.2, 36.5, 0, {}, {"id": "ho_cone", "name": "A cone", "look": "It's got a string on it. It's an OFFICIAL cone. It's got a sticker of a dinosaur.", "free": true, "reach": 1.9})


static var _wait := 0.0


## It can turn up while he's in town, but not right in front of him, unless he's on his way.
static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.place.key != "pudding" or g.busy > 0 or g.place.folk.has(STEVE) or at() < 0: return
	if G.follow == "holdthis" or g.norb.position.distance_to(Vector3(82.0, 0, 34.0)) > 17.0: people(g.place)


static func use(s: Story, id: String) -> bool:
	if id == "@" + KID: await s.g.talk([["Some Kid", "Don't mind me, mister."], ["Norb", "What are you writing?"], ["Some Kid", "\"Don't mind me, mister.\""]])
	elif id == "@" + STEVE: await s.g.talk([["Regular Steve", "I CANNOT WAVE. PLEASE IMAGINE IT."]])
	else: return false
	return true


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind == "ho_cone":
		m.size = Vector3(0.5, 0.7, 0.5)
		m.box(Vector3(0, 0.03, 0), Vector3(0.46, 0.06, 0.46), Color("d8581e"))
		m.cyl(Vector3(0, 0.36, 0), 0.17, 0.04, 0.62, Color("e8682a"))
		m.cyl(Vector3(0, 0.4, 0), 0.135, 0.1, 0.14, Color("f4f0e8"))
		m.box(Vector3(0, 0.22, 0.15), Vector3(0.1, 0.08, 0.02), Color("5ab05a"))
		return true
	if kind != "ho_string": return false
	m.size = Vector3(11, 0.6, 12)
	var way := [Vector3(-3.8, 0.42, 5.9), Vector3(0.2, 0.34, 5.6), Vector3(5.4, 0.42, 5.6), Vector3(5.4, 0.32, 0.0), Vector3(5.4, 0.42, -5.6), Vector3(6.2, 0.86, -6.4)] # out along the front, and up the side to the back
	for i in way.size() - 1: m.bar(way[i], way[i + 1], 0.03, Color("d8483a"), 0, 0.04) # red, or it's lost in the snow
	for i: int in [2, 4]:
		m.bar(Vector3(way[i].x, 0, way[i].z), way[i] + Vector3(0, 0.1, 0), 0.05, Color("b08a5a")) # he's done the corners with rulers
	return true


# ================================================================ hold it
class Hold extends Turns.Desk:
	## He holds it for as long as the button's held. Everything on the screen wants him to let go, and the last one says he's finished. He isn't.
	## wants: [[what's happening, what letting go would do, what he says if he hangs on, what he says if he doesn't], ...]
	const EACH := 4.6
	var hold := false
	var began := false
	var held_ := 0.0 # this time
	var best := 0.0
	var on := 0
	var on_t := 0.0
	var word_t := 0.0
	var tug := 0.0
	var let := 0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void: hold = true

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if Mini.pressed(e):
			get_viewport().set_input_as_handled()
			hold = true
		elif e.is_action_released("g_use") or e is InputEventMouseButton and not e.pressed and e.button_index == MOUSE_BUTTON_LEFT: hold = false

	func step(dt: float) -> void:
		super(dt)
		if done: return
		tug = maxf(0.0, tug - dt)
		if hold:
			if not began:
				began = true
				said = o.first
			held_ += dt
			best = maxf(best, held_)
		elif held_ > 0.0: # it's gone, and he's caught it again
			held_ = 0.0
			let += 1
			said = o.wants[on][3]
			good = false
			Sound.play("whoosh", -8.0)
			if let >= 4: finish()
			else: next()
			return
		if not began or not hold: return
		on_t += dt
		word_t += dt
		if on_t > EACH:
			said = o.wants[on][2]
			good = true
			next()

	func next() -> void:
		on_t = 0.0
		on += 1
		if on >= o.wants.size():
			on = o.wants.size() - 1
			finish()
		elif on == 4:
			tug = 0.6
			Sound.play("thump", -6.0)

	func finish() -> void:
		done = true
		var b := Extras.box("hold_this")
		b["best"] = maxi(int(b.get("best", 0)), int(best))
		said = o.won if let < 4 else o.lost
		good = let < 4
		Sound.play("clue", -4.0)
		end(1.0 if let == 0 else 0.7, 4.0)

	func _draw() -> void:
		frame(o.title, "" if done else "Hold %s, and don't let go" % Controls.key("use"))
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("a89a80")) # the Sheriff's, and the corner of it
		for y in 9:
			for x in 9: draw_rect(Rect2(r.position + Vector2(x * 96 + (48 if y % 2 else 0) - 48, y * 32), Vector2(92, 28)).intersection(Rect2(r.position, Vector2(700, 290))), Color("b8aa8e") if (x * 7 + y * 3) % 4 else Color("a08e70"))
		draw_rect(Rect2(r.position + Vector2(700, 0), Vector2(148, 290)), Color("8ab4c4"))
		draw_rect(Rect2(r.position + Vector2(690, 0), Vector2(14, 290)), Color("6e6048"))
		draw_rect(Rect2(r.position + Vector2(0, 290), Vector2(848, 86)), Color("8a8a86"))
		for i in 7: draw_line(r.position + Vector2(i * 130 + 40, 290), r.position + Vector2(i * 130 + 20, 376), Color("74746e"), 3)
		var pull := sin(tug * 30.0) * 16.0 * tug
		var hand := r.position + Vector2(212 + pull, 236)
		if not hold and began and not done: hand += Vector2(sin(t * 22.0) * 22.0, 46) # after it
		_man(r.position + Vector2(140 + pull * 0.5, 356), hand)
		var corner := r.position + Vector2(706, 228)
		var sag := 18.0 + 10.0 * sin(t * 1.7)
		if tug > 0.0: sag = 2.0
		var l := PackedVector2Array()
		for i in 21:
			var k := i / 20.0
			l.append(hand.lerp(corner, k) + Vector2(0, sin(k * PI) * sag))
		draw_polyline(l, Color("fff8e4"), 5)
		draw_line(corner, corner + Vector2(26, -22), Color("fff8e4"), 5)
		if began and not done: # what wants him
			var a := clampf(on_t * 4.0, 0.0, 1.0)
			var b := Rect2(r.position + Vector2(300, 22 - (1.0 - a) * 20.0), Vector2(372, 128))
			draw_rect(b.grow(4), INK)
			draw_rect(b, PAPER)
			block(Rect2(b.position + Vector2(12, 8), Vector2(348, 58)), o.wants[on][0], 28, INK, Kit.bold, true)
			draw_rect(Rect2(b.position + Vector2(24, 74), Vector2(324, 42)), Color("2e6a4a"))
			block(Rect2(b.position + Vector2(30, 76), Vector2(312, 38)), o.wants[on][1], 23, Color("f4fff4"), Kit.bold, true)
		var c := Rect2(r.position + Vector2(20, 18), Vector2(136, 50))
		draw_rect(c, Color("1c2420"))
		block(c, "0:%02d" % int(held_ if not done else best), 36, UI.GREEN if hold or done else UI.AMBER, Kit.bold, true)
		speaks(436)

	func _man(p: Vector2, hand: Vector2) -> void:
		var coat := Color("8a7a5a")
		for d: float in [-16.0, 16.0]: draw_line(p + Vector2(d, -62), p + Vector2(d, 0), Color("4a4a58"), 21)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-40, -52), p + Vector2(-32, -160), p + Vector2(32, -160), p + Vector2(40, -52)]), coat)
		draw_line(p + Vector2(18, -142), hand, coat.darkened(0.15), 17)
		draw_circle(hand, 11, Color("e8bc9c"))
		var h := p + Vector2(0, -192)
		draw_circle(h - Vector2(5, 5), 35, Color("5a4030"))
		draw_circle(h + Vector2(4, 1), 32, Color("e8bc9c"))
		draw_colored_polygon(PackedVector2Array([h + Vector2(37, 7), h + Vector2(-26, 5), h + Vector2(-9, 41), h + Vector2(21, 47)]), Color("5a4030"))
		draw_circle(h + Vector2(21, -3), 4, INK)
		draw_circle(h + Vector2(21, -3), 11, Color(0, 0, 0, 0))
		draw_arc(h + Vector2(21, -3), 11, 0, TAU, 20, INK, 3)
		draw_rect(Rect2(h + Vector2(-29, -55), Vector2(58, 32)), Color("4a4038"))
		draw_rect(Rect2(h + Vector2(-50, -26), Vector2(100, 9)), Color("3a322c"))


# ================================================================ how long they all did
class Chart extends Turns.Desk:
	## The kid's poster. Norb's really on it: it's how long the button was held for.
	var up := 0.0
	var rows: Array = []

	func begin() -> void:
		var n := int(Extras.box("hold_this").get("best", 0))
		rows = [["LADY WITH A SANDWICH", 4, "4 SECONDS"], ["MAN WITH A PHONE", 60, "1 MINUTE"], ["WAITRESS", 720, "12 MINUTES"], ["POLICEMAN", 4800, "TILL LUNCH"], ["TALL MAN. VERY LOUD", 99999, "STILL GOING"], ["MAN WITH A HAT", n, "%d SECOND%s. USED A CONE" % [n, "" if n == 1 else "S"]]]
		rows.sort_custom(func(a: Array, b: Array) -> bool: return a[1] < b[1])
		said = o.long if n >= 25 else o.short

	func auto() -> void: _shut()

	func _shut() -> void: if up > 1.0: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or up < 1.4 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		_shut()

	func step(dt: float) -> void:
		super(dt)
		up += dt

	func _draw() -> void:
		frame(o.title, "%s: that's enough" % Controls.key("use"))
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("f0d85a"))
		block(Rect2(r.position + Vector2(20, 8), Vector2(808, 50)), "HOW LONG WILL A GROWN-UP HOLD A STRING?", 34, INK, Kit.hand, true)
		for i in rows.size():
			var y := 66.0 + i * 51.0
			var norb: bool = rows[i][0] == "MAN WITH A HAT"
			block(Rect2(r.position + Vector2(20, y), Vector2(236, 42)), rows[i][0], 23, INK, Kit.hand, true)
			var wide: float = [26.0, 44.0, 74.0, 120.0, 200.0, 566.0][i]
			var b := Rect2(r.position + Vector2(268, y + 3), Vector2(wide * clampf(up * 1.6 - i * 0.12, 0.0, 1.0), 36))
			draw_rect(b, Color("d8483a") if norb else [Color("4a8ac8"), Color("5ab05a"), Color("8a5ab0"), Color("e08a3a"), Color("3a9a9a"), Color("4a8ac8")][i])
			if rows[i][1] == 99999:
				if up > 1.0: draw_colored_polygon(PackedVector2Array([b.end + Vector2(-1, -44), b.end + Vector2(13, -18), b.end + Vector2(-1, 8)]), Color("4a8ac8"))
				if up > 1.0: block(b.grow_individual(-10, -2, -10, -2), rows[i][2], 23, Color.WHITE, Kit.hand, true)
			else: block(Rect2(b.end.x + 12, b.position.y, 320, 36), rows[i][2], 23, Color("8a1a10") if norb else INK, Kit.hand, false)
		speaks(436)

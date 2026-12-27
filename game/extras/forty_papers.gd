class_name FortyPapers
extends RefCounted
## SPOILERS. Thirty one houses, forty papers. Nine of the Paper Kid's customers are a hedge, a lamppost and so on. He made them up to win a
## telescope, he pays for them in nickels, and he's never stopped delivering. The telescope's pointed at Norb.

const KID := "The Paper Kid"
const HEDGE := [-124.0, -49.3]
const POST := [-84.0, -20.9]
const BAG := [-44.0, 6.6]

const CASES := [
	{"id": "forty", "from": 4, "sticker": "print", "tell": 2, "turn": 58, "title": "Forty Papers", "lead": "There are thirty one houses on the paper route, up in the northwest. He throws FORTY papers. I had that route. For a day. I'd have noticed nine extra people.",
		"stops": [
			{"at": "tq_shrub", "place": "pudding", "hint": "Butter Street's the top one. I go up Whisk Lane till it stops, and turn left, and keep going. The last paper goes to the last house. This one goes PAST the last house.", "got": "Two weeks of papers, in a hedge. Every one's labeled: \"MR. A. HEDGE, BUTTER STREET.\"",
				"talk": [["Norb", "There are fourteen papers in this hedge. They're all in order."], ["Norb", "They've got labels. \"MR. A. HEDGE, BUTTER STREET.\" So where's he live?"], ["Norb", "Mr. Hedge! MR. HEDGE!"], ["Norb", "..."],
					["Norb", "He's in there. He's not answering. He's read the sports section."]]},
			{"at": "tq_post2", "place": "pudding", "hint": "The next one's one street down, on Syrup Street. It's still out west, a little before Whisk Lane. \"MS. L. POST.\" I'll look for a NAME by a door.", "got": "\"MS. L. POST. PAID UP TILL JUNE.\" She's never home, but her light's always on.",
				"talk": [["Norb", "It's tied on with string. \"MS. L. POST, SYRUP STREET. PAID UP TILL JUNE.\""], ["Norb", "There isn't a door. There isn't a house. They've left her paper out here, on a lamppost, and she's never come to GET it."],
					["Norb", "Mr. Hedge. Ms. Post. Nobody's ever seen either of them, and they've both got a subscription."], ["Norb", "And there's one for a Mr. F. HYDRANT. That's three. That's a cell."]]},
			{"at": "tq_bag", "place": "pudding", "hint": "Down Whisk Lane to Waffle Street, and turn left. Somebody's left a paper bag by the sidewalk. It'll have the route book in it. I'll only read the parts that are open.", "got": "Nine customers all pay in nickels. And the flyer says, \"40 CUSTOMERS WINS A TELESCOPE.\"",
				"talk": [["Norb", "It's the route book. There are forty names. Thirty one of them pay by check."], ["Norb", "The other nine pay in nickels. Hedge, Post, Hydrant, Barrow, Drain. All nickels. All in the same envelope."],
					["Norb", "And they all signed up on the same afternoon."], ["Norb", "There's a flyer. \"BOYS AND GIRLS! 40 CUSTOMERS WINS A TELESCOPE!\" It's got a check mark on it."], ["Norb", "So nine people with no house, and one piggy bank, got together, and they all wanted a newspaper."]]}],
		"at": "@" + KID, "place": "pudding", "hint": "He throws all forty of them himself. He's always on his route, between Butter Street and Syrup Street. Ask the Paper Kid who the other nine are.",
		"talk": [["Norb", "Who's Mr. HEDGE?"], [KID, "He's a customer."], ["Norb", "What does he look like?"], [KID, "...Green?"]],
		"q": ["They've all changed their NAMES. It's a cult", "They used to be PEOPLE. Now they're hedges", "You made them UP. You wanted the telescope"], "right": 2,
		"wrong": ["Do cults get the paper? How many do they get?", "No, mister. Mr. Hedge has always been a hedge.", ""],
		"after": [[KID, "..."], [KID, "You can't tell the Post."], ["Norb", "You've been paying for nine papers YOURSELF!"], [KID, "In nickels."], ["Norb", "And did you win it?"], [KID, "Two years ago."],
			["Norb", "Then why are you still DELIVERING them?"], [KID, "They're paid up till June, mister."], ["Norb", "They're HEDGES!"], [KID, "They've never missed a payment. You should see the people in the houses."],
			["Norb", "..."], [KID, "And now the Post wants to see my list. They're sending everybody a calendar."], ["Norb", "Give me the list."]],
		"encore": {"mini": "turns:roll", "then": [[KID, "That's all of them. ...You left Rose Busch."], ["Norb", "Rose Busch is a person. She's at number 12. She's got a little dog."], [KID, "..."], [KID, "I've been throwing hers in the bush."],
			["Norb", "What do you even LOOK at? With a telescope?"], [KID, "There's this one house. The light's on in the basement all night. There's a guy with yarn all over his wall."], ["Norb", "..."], [KID, "I think he's really onto something."], ["Norb", "...That's a very good use of a telescope."]]},
		"truth": "He made up nine people, and he's looked after every one of them for two years. The government's got nine people that it made up, and it's never sent them so much as a coupon.",
		"end": "I signed up for one of my own. I'm number 32. He throws it at my window at six, and then he goes home and looks to see if I got it.",
		"post": ["POST LOSES NINE LOYAL READERS", "\"They never complained,\" says boy", "The Post has said goodbye to nine customers in the northwest of town. They'd been with us for two years. One of them has already asked to come back. It was the hydrant."]},
]

const FACTS := ["A newspaper's only good for a day. Then it's good for a wall.", ["@The Paper Kid", "He's got a better arm than anybody at the high school, and he's got forty chances a day."]]


static func at() -> int: return int(G.cases.get("forty", 0)) if G.hero == "Norb" else 0
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Streets.out("u1") and Neighborhood.OUT


static func people(p: Place) -> void:
	if not out(p) or p.things.has("tq_shrub") or at() >= 0 and not Cases.is_open("forty"): return
	var done := at() < 0
	p.put("tq_shrub", HEDGE[0], HEDGE[1], 0, {} if done else {"n": 14}, {"id": "tq_shrub", "name": "Mr. Hedge" if done else "A hedge", "look": "There's a sign on it. \"MR. HEDGE HAS MOVED.\" He hasn't." if done else "\"MR. A. HEDGE.\" I said good morning. He rustled."})
	p.put("tq_post2", POST[0], POST[1], 0, {} if done else {"n": 1}, {"id": "tq_post2", "name": "Ms. Post" if done else "A lamppost", "look": "Her light's on. She'll be doing the crossword from memory." if done else "\"MS. L. POST.\" She's very tall."})
	if not done: p.put("tq_bag", BAG[0], BAG[1], 20, {}, {"id": "tq_bag", "name": "A paper bag, with a book in it", "look": "\"THE POST.\" It's as big as he is."})


static var _wait := 0.0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.busy > 0 or g.norb == null or not out(g.place): return
	if not g.place.things.has("tq_shrub"): people(g.place)
	elif at() < 0 and g.place.things.has("tq_bag") and [HEDGE, POST, BAG].all(func(q: Array) -> bool: return g.norb.position.distance_to(Vector3(q[0], 0, q[1])) > 26.0):
		for id: String in ["tq_shrub", "tq_post2", "tq_bag"]: g.place.remove(id)
		people(g.place)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"tq_shrub":
			m.size = Vector3(3.0, 1.0, 0.9)
			m.soft(Vector3(0, 0.55, 0), Vector3(3.0, 1.1, 0.9), 0.26, Color("3f6a34"), 4)
			for i in int(o.get("n", 0)): _roll(m, Vector3(-1.2 + (i % 7) * 0.4, 0.42 + i / 7 * 0.36 + sin(i * 2.3) * 0.05, 0.42), i)
			if not o.has("n"): m.box(Vector3(0, 0.62, 0.47), Vector3(0.8, 0.4, 0.02), Color("f4efe2"), 0, 0.04).say(Vector3(0, 0.69, 0.485), Vector3.ZERO, "MR. HEDGE", 0.12, Color("2a2420")).say(Vector3(0, 0.54, 0.485), Vector3.ZERO, "HAS MOVED", 0.12, Color("2a2420"))
		"tq_post2":
			m.size = Vector3(0.3, 1.0, 0.3)
			m.cyl(Vector3.ZERO, 0.14, 0.1, 0.4, Color("2e3a40")).bar(Vector3(0, 0.3, 0), Vector3(0, 2.7, 0), 0.05, Color("2e3a40"))
			m.ball(Vector3(0, 2.86, 0), Vector3(0.2, 0.22, 0.2), Color("ffe8b0"), 0, 0.9).cyl(Vector3(0, 3.02, 0), 0.2, 0.05, 0.12, Color("2e3a40"))
			if o.has("n"):
				for i in 5: _roll(m, Vector3(0.0, 0.8 + i * 0.12, 0.12), i)
				m.box(Vector3(0, 1.62, 0.07), Vector3(0.62, 0.26, 0.02), Color("f4efe2"), 0, 0.04).say(Vector3(0, 1.62, 0.085), Vector3.ZERO, "MS. L. POST", 0.1, Color("2a2420"))
		"tq_bag":
			m.size = Vector3(0.8, 0.6, 0.5)
			m.soft(Vector3(0, 0.28, 0), Vector3(0.78, 0.56, 0.4), 0.12, Color("d8b070"), 15)
			m.say(Vector3(0, 0.3, 0.205), Vector3.ZERO, "THE POST", 0.13, Color("8a2a22"))
			for i in 4: _roll(m, Vector3(-0.2 + i * 0.13, 0.6, -0.04 + (i % 2) * 0.08), i + 3)
			m.bar(Vector3(-0.36, 0.5, 0), Vector3(-0.5, 0.05, 0.3), 0.025, Color("a8854a")).bar(Vector3(-0.5, 0.05, 0.3), Vector3(0.0, 0.03, 0.42), 0.025, Color("a8854a"))
			m.box(Vector3(0.62, 0.03, 0.24), Vector3(0.36, 0.04, 0.28), Color("7a2a3a"), 0, 0.03).box(Vector3(0.62, 0.055, 0.24), Vector3(0.32, 0.012, 0.25), Color("f4efe2"), 0, 0.04) # the route book
		_: return false
	return true


static func _roll(m: Kit.Mesher, p: Vector3, i: int) -> void:
	var a := sin(i * 1.7) * 0.5
	m.bar(p - Vector3(cos(a), sin(a), 0) * 0.17, p + Vector3(cos(a), sin(a), 0) * 0.17, 0.05, Color("f0ece0") if i % 3 else Color("dcd6c4"), 0, 0.03)


# ================================================================ who's a person
class Roll extends Turns.Desk:
	## The list for the Post. Cross out everybody who isn't a person. Where the paper goes says which. list: [the name, where it goes, whether it's really somebody, what he says about it].
	var pick := 0
	var off := {}
	var kept := {}
	var done := false

	func begin() -> void: said = o.get("ask", "")
	func to_go() -> int: return o.list.filter(func(q: Array) -> bool: return not q[2]).size() - off.size()

	func auto() -> void:
		for i in o.list.size():
			if not o.list[i][2] and not off.has(i):
				pick = i
				break
		cross()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y * 2, o.list.size())
		elif e is InputEventMouseMotion:
			for i in o.list.size(): if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			cross()

	func cross() -> void:
		if done or off.has(pick): return
		var q: Array = o.list[pick]
		if q[2]:
			if not kept.has(pick): say(q[3], false)
			kept[pick] = true
			return
		off[pick] = t
		say(q[3])
		if to_go() > 0: return
		done = true
		end(marks(), 3.6)

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(40 + (i % 2) * 408, 66 + i / 2 * 72), Vector2(392, 62))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick     %s: cross it out     %d to go" % [Controls.key("move"), Controls.key("use"), to_go()])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		for i in o.list.size():
			var r := spot(i)
			if i == pick and not done: draw_rect(r.grow(4), UI.GREEN, false, 4.0)
			paper(r, PAPER if not kept.has(i) else Color("dcecc8"))
			text(r.position + Vector2(14, 27), o.list[i][0], 23, INK if not off.has(i) else Color("8a8478"), Kit.bold)
			text(r.position + Vector2(14, 52), o.list[i][1], 20, BLUE if not off.has(i) else Color("8a8478"), Kit.hand)
			if off.has(i):
				var k := minf(1.0, (t - off[i]) * 3.0)
				draw_line(r.position + Vector2(8, 34), r.position + Vector2(8 + 376 * k, 30), RED, 5)
		speaks(436)

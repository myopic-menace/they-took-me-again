class_name TheScore
extends RefCounted
## SPOILERS. There's a little scoreboard at the football field, and VISITORS goes up by one every night. It's Craig From School. His
## cousin came for the weekend, forty one nights ago. HOME is how often he's had his own couch.

const CRAIG := "Craig From School"
const BOARD := [-77.4, 148.4] # the end of the football field, well away from the big one
const CAMP := [-21.7, 92.0] # by a bench in the little park
const CARS := [[-86.6, 37.1, "8a9a6a"], [-81.4, 37.1, "b0a090"]] # what they came in, up on the sidewalk, out of the way of the traffic
const HIS := [-100.4, 37.1, "4a6a8a"]

const CASES := [
	{"id": "score", "from": 2, "sticker": "print", "tell": 2, "turn": 4, "title": "The Visitors Are Winning", "lead": "There's a little scoreboard at the football field, out west. It's gone up by ONE, every night. Nobody's playing.",
		"stops": [
			{"at": "tq_score", "place": "pudding", "hint": "The football field's out west, where Custard Street meets Whisk Lane. Not the BIG scoreboard. The little one, by the end zone.", "got": "VISITORS 41, home 0. And a 42's already been put out, for tomorrow.",
				"talk": [["Norb", "\"VISITORS 41. HOME 0.\" We're getting CREAMED."], ["Norb", "The big one hasn't changed in forty years. This one's for the little kids, and it's changed every night."], ["Norb", "It's hung up on nails. There's a 40 in the grass. That was yesterday's."], ["Norb", "And there's a 42, leaning on the post. They know the score BEFORE it happens."],
					["Norb", "There's a print, too. Long. Flat. No heel."], ["Norb", "That's a slipper. They've come all this way, and they've come in slippers."]]},
			{"at": "tq_camp", "place": "pudding", "hint": "The slippers go up Whisk Lane, and east, to the little park on Biscuit Street. I'll look by the benches.", "got": "A cereal bowl, a toothbrush and a front door key. Somebody spends his MORNINGS out here.",
				"talk": [["Norb", "One bowl. One spoon. One toothbrush, in a mug. It's all been rinsed. It's a very tidy invasion."], ["Norb", "And that's a front door key. So he's got a house. And he's brushing his teeth next to a DUCK POND."],
					["Norb", "There's a page out of the phone book. MOTELS. There's a circle around one, and it says \"ask them??\""], ["Norb", "Then that's crossed out. Then it's been circled again."], ["Norb", "The tag on the key says Maple. That's MY street."]]},
			{"at": "tq_cars", "place": "pudding", "hint": "Maple Street, but the far WEST end of it. I'll look for something that isn't from around here.", "got": "Two cars from NEBRASKA, with cobwebs on the tires. And a car from here, with a bed made up in the back.",
				"talk": [["Norb", "NEBRASKA. And the one behind it's from Nebraska. That's nine hundred miles. For kickball?"], ["Norb", "There are cobwebs on the tires. These haven't moved in weeks."], ["Norb", "And the blue one's from right here. It's got a pillow in the back, and a blanket, and an alarm clock."],
					["Norb", "Every light in that house is on. The TV's on. I can see three heads, on one couch."], ["Norb", "So who's sleeping in the car?"]]}],
		"at": "@Craig From School", "place": "pudding", "hint": "Craig's standing out on the sidewalk, on west Maple. He's ALWAYS out on the sidewalk. And today I looked at his feet. Tell Craig what the score is.",
		"talk": [["Craig From School", "Norb! Hey! You want to hang out? Out here? It could be for hours."], ["Norb", "Those are SLIPPERS, Craig."], ["Craig From School", "They're indoor-outdoor."], ["Norb", "Who's been changing the score?"], ["Craig From School", "...What score?"]],
		"q": ["The VISITORS. They've landed, and they're WINNING", "It's Nebraska. They're cheating at KICKBALL", "It's YOU. They won't go home, and you're COUNTING"], "right": 2,
		"wrong": ["Landed? No, man. They drove. ...I mean, who did?", "I'd LOVE it if they played kickball. That's outdoors.", ""],
		"after": [["Craig From School", "..."], ["Craig From School", "Not so loud, man. They can hear through the couch."], ["Craig From School", "They came for the weekend."], ["Norb", "WHICH weekend?"], ["Craig From School", "It had a parade in it."],
			["Norb", "Who ARE they?"], ["Craig From School", "My cousin. And his cousin. And Curt."], ["Norb", "Who's Curt?"], ["Craig From School", "I figured he was with them. Last night they asked me how I know him."],
			["Norb", "And what's home?"], ["Craig From School", "That's how many times I've had the couch."], ["Norb", "...It says ZERO, Craig."], ["Craig From School", "I tried! I said, \"Well, it's getting late.\" They said, \"Great, put a pizza in.\""],
			["Norb", "..."], ["Norb", "Craig. I once emptied a whole wedding, by talking about drains."], ["Norb", "Take me inside."]],
		"encore": {"mini": "turns:guests", "then": [["Craig From School", "They're gone. They packed. Curt left me a tip. He thought it was a hotel."], ["Norb", "I hadn't even gotten to the GOOD part."], ["Craig From School", "I've got the couch. I've got the whole couch, Norb."],
			["Craig From School", "..."], ["Craig From School", "It's really quiet in there."], ["Norb", "I've got forty more minutes on envelopes."], ["Craig From School", "...Yeah. Okay. Bring your slippers."]]},
		"truth": "They were visitors. They wouldn't leave, and they ate everything. I drove them off with nothing but my voice. The government's never thought of that.",
		"end": "The board says HOME 1 now. He goes down there every morning and he looks at it. I asked if I count as a visitor. He said he'd have to check the rules.",
		"post": ["HOME TEAM FINALLY SCORES", "Visitors leave field, town, state", "The longest kickball game in county history ended last night, 41 to 1. The home side is calling it a win. It had one player, and he was in his slippers."]},
]

const FACTS := ["Fish and guests both go off after three days. Nobody's ever told me which one I AM.", "There are more forms in this country than there are people to fill them in. So who's got the rest?"]


static func at() -> int: return int(G.cases.get("score", 0)) if G.hero == "Norb" else 0
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Streets.out("high") and Streets.out("small_park")


static func people(p: Place) -> void:
	if not out(p) or at() >= 0 and not Cases.is_open("score"): return
	put_out(p)


static func put_out(p: Place) -> void:
	if p.things.has("tq_score"): return
	_board(p)
	p.put("car", HIS[0], HIS[1], 90, {"c": HIS[2]}, {"free": true})
	p.block(Vector3(HIS[0], 0, HIS[1]), Vector3(4.1, 1.0, 1.8))
	if at() < 0: return
	p.put("tq_camp", CAMP[0], CAMP[1], 0, {}, {"id": "tq_camp", "name": "Somebody's things", "look": "It's all been rinsed. Whoever it is, he was raised right."})
	for i in 2:
		p.put("car", CARS[i][0], CARS[i][1], 90, {"c": CARS[i][2]}, {"id": "tq_cars" if i == 0 else "tq_cars2", "name": "Two cars from Nebraska", "look": "They've come a long way, and then they've stopped.", "reach": 2.6 if i == 0 else -9.0})
		p.put("tq_plate", CARS[i][0] - 2.07, CARS[i][1], 270, {}, {"id": "tq_plate%d" % i, "name": "", "look": "", "reach": -9.0, "free": true})


static func _board(p: Place) -> void:
	var won := at() < 0
	p.put("tq_score", BOARD[0], BOARD[1], 0, {"v": 41, "h": 1 if won else 0}, {"id": "tq_score", "name": "The scoreboard", "reach": 1.9,
		"look": "\"HOME 1.\" There's a 2 leaning on the post. He's an optimist." if won else "\"VISITORS 41. HOME 0.\" It's kickball. It's not even a REAL number."})


## They've driven off. It's while there's something else on the screen.
static func gone(p: Place) -> void:
	for id: String in ["tq_cars", "tq_cars2", "tq_plate0", "tq_plate1"]: p.remove(id)


static var _wait := 0.0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.busy > 0 or not out(g.place) or g.norb == null: return
	if not g.place.things.has("tq_score"):
		people(g.place) # nobody sees it turn up: it's all a long way from anywhere he'd be
		return
	if at() >= 0: return
	gone(g.place)
	if g.place.things.has("tq_camp") and _far(g, CAMP): g.place.remove("tq_camp")
	if not g.place.has_meta("tq_won") and _far(g, BOARD):
		g.place.set_meta("tq_won", true)
		g.place.remove("tq_score")
		_board(g.place)


static func _far(g: Game, q: Array) -> bool: return g.norb.position.distance_to(Vector3(q[0], 0, q[1])) > 32.0


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"tq_score": # hung up by hand, on nails
			m.size = Vector3(2.5, 1.0, 0.3)
			for x: float in [-1.1, 1.1]: m.bar(Vector3(x, 0, -0.05), Vector3(x, 2.15, -0.05), 0.06, Color("7a5a3a"))
			m.box(Vector3(0, 1.55, 0), Vector3(2.6, 1.2, 0.06), Color("2f5a44"), 0, 0.03)
			m.box(Vector3(0, 2.17, 0), Vector3(2.7, 0.06, 0.1), Color("e8e0c8"))
			for i in 2:
				var y := 1.83 - i * 0.56
				m.say(Vector3(-0.42, y, 0.04), Vector3.ZERO, ["VISITORS", "HOME"][i], 0.25, Color("f4efe2"))
				m.box(Vector3(0.82, y, 0.05), Vector3(0.68, 0.46, 0.02), Color("f4efe2"), 0, 0.03)
				m.say(Vector3(0.82, y, 0.07), Vector3.ZERO, str(int(o.get("v" if i == 0 else "h", 0))), 0.38, Color("a83028"))
			m.box(Vector3(1.42, 0.24, 0.12), Vector3(0.6, 0.46, 0.03), Color("f4efe2"), 0, 0.03) # the next one, all ready
			if int(o.get("h", 0)) == 0: # and yesterday's, in the grass
				m.box(Vector3(-0.5, 0.03, 0.75), Vector3(0.6, 0.03, 0.46), Color("f4efe2"), 0, 0.03)
				m.say(Vector3(-0.5, 0.05, 0.75), Vector3(-90, 0, 0), "40", 0.36, Color("a83028"))
			m.say(Vector3(1.42, 0.24, 0.14), Vector3.ZERO, "2" if int(o.get("h", 0)) > 0 else "42", 0.36, Color("a83028"))
		"tq_camp": # breakfast, and so on
			m.size = Vector3(0.9, 0.5, 0.6)
			m.box(Vector3(0, 0.21, 0), Vector3(0.9, 0.42, 0.56), Color("a8794a"), 1)
			for y: float in [0.1, 0.32]: m.box(Vector3(0, y, 0.285), Vector3(0.88, 0.05, 0.01), Color("8a5f38"))
			m.box(Vector3(0.08, 0.425, 0.06), Vector3(0.36, 0.012, 0.3), Color("f0e6b0"), 0, 0.03) # a page of the phone book
			m.cyl(Vector3(-0.26, 0.42, 0.02), 0.07, 0.14, 0.09, Color("d8483a"), 0, 0.02).cyl(Vector3(-0.26, 0.5, 0.02), 0.12, 0.12, 0.012, Color("8a2a22"))
			m.bar(Vector3(-0.26, 0.5, 0.02), Vector3(-0.1, 0.62, -0.05), 0.014, Color("c8ccd0"))
			m.cyl(Vector3(0.32, 0.42, -0.08), 0.065, 0.07, 0.15, Color("4a7ab0"), 0, 0.02)
			m.bar(Vector3(0.32, 0.45, -0.08), Vector3(0.38, 0.75, -0.08), 0.013, Color("f0f0f0")).box(Vector3(0.375, 0.73, -0.05), Vector3(0.03, 0.07, 0.04), Color("5ac0a0"))
			m.box(Vector3(0.12, 0.44, 0.12), Vector3(0.1, 0.015, 0.03), Color("e0b040"), 0, 0.05).cyl(Vector3(0.2, 0.432, 0.12), 0.035, 0.035, 0.015, Color("e0b040"), 0, 0.05)
		"tq_plate":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 0.5, 0), Vector3(0.62, 0.26, 0.02), Color("f4efe2"), 0, 0.05)
			m.say(Vector3(0, 0.5, 0.02), Vector3.ZERO, "NEBRASKA", 0.11, Color("23407a"))
		_: return false
	return true


# ================================================================ clearing the room
class Guests extends Turns.Desk:
	## Three people on a couch, from behind. Each has said what he likes. Of three subjects, only one's got nothing in it for anybody.
	## who: [name, what he likes, coat, hair]. go: [what's happened, [subject, who wakes up (or -1), what he says]...]. good: what he says when it's gone well.
	var on := 0
	var pick := 0
	var deal: Array = []
	var woke := -1
	var woke_ := 0.0
	var gone_ := [0.0, 0.0, 0.0] # how far each has gotten to the door
	var next := -1.0
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		_deal()

	func _deal() -> void:
		deal = o.go[on].duplicate()
		deal.shuffle()
		pick = 0

	func left_(i: int) -> bool: return on >= o.go.size() - 2 + i # the last three subjects see off one each

	func auto() -> void:
		for i in 3: if int(deal[i][1]) < 0: pick = i
		tell()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			tell()

	func tell() -> void:
		if done or next >= 0.0 or deal[pick].size() > 3: return
		var q: Array = deal[pick]
		if int(q[1]) >= 0:
			woke = q[1]
			woke_ = 2.6
			deal[pick] = q + [true] # that one's been tried
			say("%s: \"%s\"" % [o.who[woke][0], q[2]], false)
			return
		say(o.good[on])
		next = 0.0
		woke = -1

	func step(dt: float) -> void:
		super(dt)
		woke_ = maxf(0.0, woke_ - dt)
		for i in 3: if left_(i): gone_[i] = minf(1.0, gone_[i] + dt * 0.8)
		if next < 0.0 or done: return
		next += dt
		if next < 1.5 and not robot: return
		next = -1.0
		on += 1
		if on < o.go.size(): _deal()
		else:
			done = true
			if Game.me != null and Game.me.place != null: TheScore.gone(Game.me.place)
			end(marks(), 2.6)

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(552, 92 + i * 108), Vector2(300, 94))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick     %s: explain it     %d of %d" % [Controls.key("move"), Controls.key("use"), mini(on + 1, o.go.size()), o.go.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		draw_rect(r, Color("5a4a42"))
		draw_rect(Rect2(r.position + Vector2(0, 250), Vector2(848, 126)), Color("4a3428"))
		var tv := Rect2(r.position + Vector2(52, 74), Vector2(190, 120)) # still on
		draw_rect(tv.grow(12), Color("241c18"))
		draw_rect(tv, Color("6a9ab0").lerp(Color("b0c890"), 0.5 + 0.5 * sin(t * 2.3)))
		draw_rect(Rect2(r.position + Vector2(60, 206), Vector2(174, 60)), Color("6a4a34"))
		face("Norb", Rect2(r.position + Vector2(320, 34), Vector2(150, 150)))
		draw_rect(Rect2(r.position + Vector2(320, 34), Vector2(150, 150)), Color("241c18"), false, 5.0)
		var said_: String = o.title2 if on == 0 else o.go[mini(on, o.go.size()) - 1].filter(func(q: Array) -> bool: return int(q[1]) < 0)[0][0]
		block(Rect2(r.position + Vector2(268, 190), Vector2(254, 34)), "\"" + said_ + ", part %d...\"" % (on + 1) if on > 0 else said_, 19, UI.TEXT, Kit.hand, true)
		draw_rect(Rect2(r.position + Vector2(8, 300), Vector2(520, 76)), Color("8a5a44")) # the couch
		for i in 3: _head(i, r.position + Vector2(96 + i * 172, 292))
		draw_rect(Rect2(r.position + Vector2(8, 316), Vector2(520, 60)), Color("9a6850"))
		for i in 2: draw_line(r.position + Vector2(181 + i * 173, 320), r.position + Vector2(181 + i * 173, 376), Color("7a4c38"), 3)
		for i in 3: block(Rect2(r.position + Vector2(16 + i * 172, 322), Vector2(160, 50)), o.who[i][0] + ("\n(left)" if gone_[i] >= 1.0 else "\nlikes " + o.who[i][1]), 19, UI.TEXT, Kit.hand, true)
		if done: return
		for i in 3:
			var c := spot(i)
			var tried: bool = deal[i].size() > 3
			if i == pick: draw_rect(c.grow(5), UI.GREEN, false, 4.0)
			paper(c, PAPER if not tried else Color("a8a090"))
			block(c.grow(-12), deal[i][0], 25, INK if not tried else Color("5a5448"), Kit.hand, true)
		speaks(436)

	## The back of him. One sits up when it's something he likes, sinks when it isn't, and gets his coat.
	func _head(i: int, p: Vector2) -> void:
		if gone_[i] >= 1.0: return
		var up := (26.0 + sin(t * 14.0) * 3.0) * minf(1.0, woke_) if woke == i else -float(on) * 3.0
		if gone_[i] > 0.0: up = 60.0
		var q := p + Vector2(gone_[i] * gone_[i] * -60.0, -up)
		var a := 1.0 - maxf(0.0, gone_[i] - 0.6) * 2.5
		var coat := Color(o.who[i][2], a)
		if gone_[i] <= 0.0 and on < 2: coat = Color(coat.lerp(Color("c8c0b0"), 0.7), a) # he hasn't put it on yet
		draw_colored_polygon(PackedVector2Array([q + Vector2(-24, 18), q + Vector2(24, 18), q + Vector2(52, 38), Vector2(q.x + 56, maxf(p.y, q.y) + 48), Vector2(q.x - 56, maxf(p.y, q.y) + 48), q + Vector2(-52, 38)]), coat)
		draw_circle(q + Vector2(0, 14), 17, Color("d8a888", a))
		for d: float in [-34.0, 34.0]: draw_circle(q + Vector2(d, -12), 8, Color("d8a888", a))
		draw_circle(q + Vector2(0, -14), 35, Color(o.who[i][3], a))
		if i == 2: draw_circle(q + Vector2(0, -30), 15, Color("e0b498", a)) # it's thinning
		if on >= 1 and woke != i and gone_[i] <= 0.0: text(q + Vector2(30, -40 - fmod(t * 9.0 + i * 5.0, 16.0)), "z", 24, UI.TEXT)

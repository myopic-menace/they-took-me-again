class_name OneOver
extends RefCounted
## SPOILERS. Everybody on Syrup Street has been living in the house next door since spring. Dudley painted the numbers fresh, one ahead. They've all
## got the same doormat and the same key, and nobody liked to say anything. The one with no house left has been sleeping in his clock.

const POST := [214.4, -20.7]
const BOARD := [245.4, -20.8]
const PAINT := [262.4, -21.2]

const CASES := [
	{"id": "over", "from": 2, "sticker": "locked", "tell": 2, "turn": 9, "title": "Try Next Door", "lead": "There's one letter on Syrup Street that nobody will open. It's been to every house on the block. They've all sent it NEXT DOOR.",
		"stops": [
			{"at": "tq_post", "place": "pudding", "hint": "Syrup Street's up on the north side, on the hill. Up Ladle Lane, turn right, and go by the big clock. There's a letter tied to a mailbox, so I'm ALLOWED to look at it.", "got": "It's been to five houses. Four wrote, \"Not us! Try next door.\" And there's nobody in the fifth one at all.",
				"talk": [["Norb", "It's addressed to number 4. There ISN'T a number 4. The numbers start at 5."], ["Norb", "And number 5 wrote, \"Not us! Try next door.\""], ["Norb", "So it went to number 6. \"Not us! Try next door.\" And so did 7. And 8."], ["Norb", "Number 9 hasn't written anything. There's nobody in. Every light's on, and there's nobody in."],
					["Norb", "So there's a whole HOUSE gone, and everybody on the block's being very nice about it."], ["Norb", "What have they done with the people?"]]},
			{"at": "tq_board", "place": "pudding", "hint": "There's a notice board farther east on Syrup Street, just over Colander Lane. If a whole house has gone MISSING, somebody will have put up a poster.", "got": "Nothing but polite notes. One of them says, \"Did I always have a PIANO?\"",
				"talk": [["Norb", "\"FOUND: a much nicer kitchen. It's in my house. Whose is it?\""], ["Norb", "\"My stairs have moved to the left. Not complaining. HOWIE.\""], ["Norb", "\"To whoever's been doing my dishes: thank you. I've been doing yours. PRUE.\""], ["Norb", "\"Did I always have a piano? EUNICE.\""],
					["Norb", "And there's a whole row of lost. \"My clipping about the beans. EUNICE.\" \"Nineteen pairs of pants, all new. HOWIE.\""], ["Norb", "\"A table, set for Friday. PRUE.\" \"All of my beds. WINSLOW.\""], ["Norb", "They've all noticed. They've all noticed, and they've put up a note."], ["Norb", "That's just what you'd write if you were a copy."]]},
			{"at": "tq_paint", "place": "pudding", "hint": "Somebody's left a stepladder out on Syrup Street, a bit farther east. There's a can of white paint. It's right under a house number.", "got": "All the numbers have been painted fresh. This one's a 6. There's a 5 showing through UNDER it.",
				"talk": [["Norb", "It's house numbers. Somebody's given them all a fresh coat. It's very neat."], ["Norb", "This is number 6. ...There's another number underneath. It's a 5."], ["Norb", "And there's a list. \"4 to 5, done. 5 to 6, done. 6 to 7, done.\" That's the whole block."],
					["Norb", "The can says \"SAME DOORMAT, SAME LOCK, SAME PAINT. BUY SIX.\" They bought SIX of everything."], ["Norb", "And it says, \"Property of the clock.\""]]}],
		"at": "@Dudley", "place": "pudding", "hint": "There's only one clock up here that's big enough to own a PAINT can. It's on Syrup Street, by Ladle Lane. Tell Dudley what's happened to everybody.",
		"talk": [["Norb", "Is that PAINT on your sleeve, Dudley?"], ["Dudley", "The numbers had faded. I did them over, back in the spring."], ["Norb", "And did you CHECK them?"], ["Dudley", "They're one ahead. It was April. EVERYTHING was one ahead."]],
		"q": ["They've been SWAPPED. Those are copies", "The HOUSES are moving. One spot, every night", "They've all moved in NEXT DOOR. They're being polite"], "right": 2,
		"wrong": ["Copies? They'd have gotten the hair better.", "I'd have heard them. I'm up at four. It's five.", ""],
		"after": [["Dudley", "..."], ["Dudley", "Well, they've all got the same door."], ["Norb", "And the same MAT! And the same KEY! You go home, you look for your number, the key works, and you sit DOWN!"], ["Dudley", "Somebody would've said something."],
			["Norb", "They DID! They said it on a BOARD! Eunice thinks she's just never noticed the PIANO!"], ["Dudley", "How long has it been?"], ["Norb", "Since SPRING, Dudley!"], ["Dudley", "..."],
			["Dudley", "I got home that night, and there wasn't a number 4. I looked twice."], ["Norb", "So where have you been sleeping?"], ["Dudley", "In the clock."], ["Norb", "And you didn't think that was strange?"], ["Dudley", "I thought it was me. ...That's a terrible thing to find out about a whole street."],
			["Norb", "Then this letter's yours. It's been up the whole block. Who's it from?"], ["Dudley", "It's the paint store. \"HOW DID WE DO?\""]],
		"encore": {"mini": "turns:homes", "then": [[null, "go:Eunice,Howie,Prue:Norb"], ["Eunice", "I've got my own ceiling back! It's still got the stain."], ["Howie", "There's a closet in mine that's nothing but pants. I'd wondered."], ["Prue", "I got home early! ...I got home."],
			["Dudley", "I've been in mine. It doesn't tick. How does anybody sleep?"], ["Norb", "You'll have to paint the numbers BACK, Dudley."], ["Dudley", "I've done it. They're one behind now. It evens out."]]},
		"truth": "Four people lived in the wrong house for months, and one lived in a clock. They all thought it was just them. If they'd compared notes, it'd have taken a minute. I compare notes with everybody. That's why I'm never in the wrong house.",
		"end": "They all still have each other's keys. They've all got the same one. On Sundays Eunice goes next door and plays the piano, and Howie does her dishes. Nobody's put up a note about it.",
		"post": ["FIVE FOUND SAFE NEXT DOOR", "\"I thought the light was different,\" says one", "Five residents of Syrup Street have gone home, after several months next door, or in a clock. Nobody had noticed, and everybody had wondered. The street would like to thank whoever left the lasagna."]},
]

const FACTS := ["There are houses in this country with no number at all. The mail still gets there. So who's TELLING them?", ["@Dudley", "He's got a very big clock, and he's never once been on time."]]


static func at() -> int: return int(G.cases.get("over", 0)) if G.hero == "Norb" else 0
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Streets.out("Y5")


static func people(p: Place) -> void:
	if out(p) and at() == 3: _dudley(p)
	if not out(p) or p.things.has("tq_post") or at() >= 0 and not Cases.is_open("over"): return
	var done := at() < 0
	p.put("tq_post", POST[0], POST[1], 0, {} if done else {"tied": 1}, {"id": "tq_post", "name": "A mailbox", "look": "It's got the right number on it. There's a card inside. \"Thank you, 6. Love, 5.\"" if done else "It's the most traveled letter in town. It's gone sixty yards."})
	p.put("tq_board", BOARD[0], BOARD[1], 0, {}, {"id": "tq_board", "name": "The Syrup Street board", "look": "\"SUNDAY: piano. Bring a dish. Bring back MY dish.\" That's all it says now." if done else "It's the politest cry for help I've ever read."})
	if not done: p.put("tq_paint", PAINT[0], PAINT[1], 0, {}, {"id": "tq_paint", "name": "A stepladder, and paint", "look": "It's dry. He never came back for his ladder."})


## They go in early up there. Not while somebody's got something to tell him.
static func _dudley(p: Place) -> void:
	if not p.folk.has("Dudley"): p.person("Dudley", 197.6, NorthSide.edge("y") - 4.2, 0, "hips")


static var _wait := 0.0
static var _was := 0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0 and at() == _was: return
	_wait = 1.0
	if g.busy > 0 or g.norb == null or not out(g.place): return
	_was = at() # whoever he's sent to next is there at once
	if at() == 3: _dudley(g.place)
	if not g.place.things.has("tq_post"): people(g.place)
	elif at() < 0 and g.place.things.has("tq_paint") and [POST, BOARD, PAINT].all(func(q: Array) -> bool: return g.norb.position.distance_to(Vector3(q[0], 0, q[1])) > 26.0):
		for id: String in ["tq_post", "tq_board", "tq_paint"]: g.place.remove(id)
		people(g.place)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"tq_post":
			m.size = Vector3(0.4, 1.0, 0.5)
			m.box(Vector3(0, 0.45, 0), Vector3(0.1, 0.9, 0.1), Color("8a6a48"), 1)
			m.soft(Vector3(0, 1.05, 0), Vector3(0.36, 0.36, 0.62), 0.14, Color("4a6a9a"))
			m.box(Vector3(0.2, 1.16, 0), Vector3(0.02, 0.22, 0.06), Color("d8483a"), 0, 0.02)
			if o.has("tied"): # it's had a lot written on it
				m.box(Vector3(0, 0.66, 0.1), Vector3(0.5, 0.34, 0.02), Color("f4efe2"), 0, 0.05)
				for i in 5: m.box(Vector3(-0.03 + sin(i * 2.0) * 0.03, 0.78 - i * 0.055, 0.112), Vector3(0.36, 0.014, 0.004), Color("a83028") if i % 2 else Color("23407a"))
		"tq_board":
			m.size = Vector3(1.7, 1.0, 0.25)
			for x: float in [-0.75, 0.75]: m.box(Vector3(x, 0.8, -0.04), Vector3(0.1, 1.6, 0.1), Color("7a5a3a"), 1)
			m.box(Vector3(0, 1.2, 0), Vector3(1.6, 0.9, 0.05), Color("a87c4c"), 0, 0.02).box(Vector3(0, 1.68, 0.02), Vector3(1.75, 0.08, 0.2), Color("7a5a3a"), 1)
			for i in 4:
				m.box(Vector3(-0.56 + i * 0.37, 1.24 + (0.08 if i % 2 else -0.06), 0.035), Vector3(0.3, 0.36, 0.01), [Color("f4efe2"), Color("ffe9a8"), Color("cfe6f0"), Color("f6cfd8")][i], 0, 0.04)
				for k in 3: m.box(Vector3(-0.56 + i * 0.37, 1.32 + (0.08 if i % 2 else -0.06) - k * 0.07, 0.042), Vector3(0.2, 0.012, 0.004), Color("4a4a58"))
		"tq_paint":
			m.size = Vector3(1.3, 1.0, 0.7)
			for x: float in [-0.24, 0.24]:
				m.bar(Vector3(x, 0, 0.3), Vector3(x * 0.8, 1.25, 0), 0.03, Color("c8a050"), 1)
				m.bar(Vector3(x, 0, -0.34), Vector3(x * 0.8, 1.25, 0), 0.03, Color("c8a050"), 1)
			for i in 4: m.box(Vector3(0, 0.25 + i * 0.28, 0.25 - i * 0.065), Vector3(0.46, 0.035, 0.1), Color("c8a050"), 1)
			m.box(Vector3(0, 1.26, 0), Vector3(0.44, 0.05, 0.26), Color("c8a050"), 1)
			m.cyl(Vector3(0, 1.28, 0), 0.1, 0.1, 0.2, Color("b8c0c8"), 0, 0.02).cyl(Vector3(0, 1.47, 0), 0.085, 0.085, 0.012, Color("ffffff"), 0, 0.03)
			m.box(Vector3(0.62, 0.42, 0.05), Vector3(0.5, 0.56, 0.03), Color("e8e4d8"), 0, 0.04) # it hasn't been put back up yet
			m.say(Vector3(0.6, 0.43, 0.075), Vector3.ZERO, "5", 0.44, Color("c4bfae"))
			m.say(Vector3(0.64, 0.42, 0.085), Vector3.ZERO, "6", 0.44, Color("2a2420"))
		_: return false
	return true


# ================================================================ everybody goes home
class Movers extends Turns.Desk:
	## There's one empty house. Look what's in it, and send whoever it belongs to. That leaves the one they were in, and so on.
	## who: [name, what's in their own house, what they say on the way]. They're all one house along, and the first of them's in the clock.
	var at_: Array = [] # which house each of them's in. -1 is the clock
	var pick := 0
	var walk := -1
	var gone_ := 0.0
	var home := 0
	var done := false
	var order: Array = []

	func begin() -> void:
		said = o.get("ask", "")
		for i in o.who.size(): at_.append(i - 1)
		order = range(o.who.size())
		pick = 2

	func empty_() -> int: return o.who.size() - 1 - home

	func auto() -> void:
		pick = empty_()
		send()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, o.who.size())
		elif e is InputEventMouseMotion:
			for i in o.who.size(): if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			send()

	func send() -> void:
		if done or walk >= 0: return
		if at_[pick] == pick: # he's in already
			say("%s: \"%s\"" % [o.who[pick][0], o.happy[slips % o.happy.size()]])
			return
		if pick != empty_():
			say("%s: \"%s\"" % [o.who[pick][0], o.no[slips % o.no.size()]], false)
			return
		walk = pick
		gone_ = 0.0
		Sound.play("door", -6.0)
		say("%s: \"%s\"" % [o.who[pick][0], o.who[pick][2]])

	func step(dt: float) -> void:
		super(dt)
		if walk < 0: return
		gone_ += dt / 1.3
		if gone_ < 1.0: return
		at_[walk] = walk
		walk = -1
		home += 1
		if home < o.who.size(): return
		done = true
		say(o.good)
		end(marks(), 3.5)

	func door(i: int) -> Vector2: # -1 is the clock
		return area.position + Vector2(98 + (i + 1) * 137, 246)

	func spot(i: int) -> Rect2: return Rect2(door(at_[i]) + Vector2(-48, -98), Vector2(96, 96))

	var row_: Scenery

	func _row() -> void:
		row_ = Scenery.new(self, Vector2(848, 376), 198, {"tilt": 14.0, "sky": Looker.sky(Color("9cc0cc"))})
		row_.ground(Looker.ground(Color("6f9350")), 6, 5.0)
		row_.m.box(row_.floor_at(424, 226) + Vector3(0, 0.01, 0), Vector3(12.0, 0.06, 1.6), Looker.ground(Color("b8b2a4"), 0.7), 13)
		for i in 8: row_.prop("tree" if i % 2 else "pine", 20 + i * 122, 178, {}, i * 50.0, 0.8)
		for i in o.who.size():
			var d := door(i) - area.position - Vector2(16, 54)
			var at := row_.floor_at(d.x, d.y + 6) + Vector3(0, 0, 0.01)
			row_.m.box(at + Vector3(0, 0.8, -0.3), Vector3(1.6, 1.6, 0.6), [Color("efe2c4"), Color("d8c8b0"), Color("c8d4c8"), Color("e4d0c0"), Color("d0d4dc")][i % 5], 9)
			row_.m.gable(at + Vector3(0, 1.6, -0.3), Vector3(1.86, 0.74, 0.9), Looker.ground(Color("8a4a3a"), 0.9), 0 if Looker.white() else 3, Color("efe2c4"))
			row_.m.box(at + Vector3(0, 0.74, 0.02), Vector3(1.42, 1.42, 0.05), Color("f4efe2")).box(at + Vector3(0, 0.74, 0.04), Vector3(1.3, 1.32, 0.05), Color("4a3a34"))
			row_.m.box(at + Vector3(0, 0.05, 0.24), Vector3(0.7, 0.03, 0.3), Color("a8683a"), 15) # they've all got the same mat
		var k := door(-1) - area.position - Vector2(16, 54) # the clock
		var c := row_.floor_at(k.x, k.y + 6)
		row_.m.box(c + Vector3(0, 0.76, -0.4), Vector3(1.34, 1.52, 0.8), Color("7a5a48"), 2).box(c + Vector3(0, 1.94, -0.4), Vector3(1.2, 1.1, 0.7), Color("8a6a54"), 2).gable(c + Vector3(0, 2.48, -0.4), Vector3(1.44, 0.5, 0.96), Looker.ground(Color("4a4a54"), 0.9), 0, Color("8a6a54"))
		row_.m.at(c + Vector3(0, 1.94, -0.03), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.5, 0.5, 0.05, Color("3a2a24"), 0, 0, 20).cyl(Vector3(0, 0.05, 0), 0.43, 0.43, 0.02, Color("f4efe2"), 0, 0.1, 20).at()
		row_.m.bar(c + Vector3(0, 1.94, 0.06), c + Vector3(0, 2.28, 0.06), 0.03, Color("2a2424")).bar(c + Vector3(0, 1.94, 0.06), c + Vector3(0.22, 1.86, 0.06), 0.03, Color("2a2424"))
		row_.m.box(c + Vector3(0, 0.4, 0.01), Vector3(0.5, 0.8, 0.04), Color("4a3228"), 1)

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick who     %s: send them home     %d of %d" % [Controls.key("move"), Controls.key("use"), home, o.who.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if row_ == null: _row()
		row_.show(self, r.position)
		var e := empty_()
		for i in o.who.size():
			var d := door(i)
			if i == e and walk < 0 and not done: draw_rect(Rect2(d + Vector2(-48, -98), Vector2(96, 96)), Color("ffe9a8"))
			draw_circle(d + Vector2(0, -130), 13, PAPER)
			middle(d + Vector2(0, -123), str(i + 4), 20, INK, Kit.bold)
		for i in o.who.size():
			var p := spot(i).position
			if i == walk: p = p.lerp(door(i) + Vector2(-48, -98), smoothstep(0.0, 1.0, gone_)) - Vector2(0, sin(gone_ * PI) * 26.0 + absf(sin(gone_ * 14.0)) * 6.0)
			var b := Rect2(p, Vector2(96, 96))
			face(o.who[i][0], b, Color.WHITE)
			if at_[i] == i: draw_rect(b, Color("ffe08a"), false, 4.0)
			if i == pick and walk < 0 and not done: draw_rect(b.grow(5), UI.GREEN, false, 5.0)
			if i != walk: middle(Vector2(b.get_center().x, r.position.y + 237), o.who[i][0], 21, INK, Kit.bold)
		var n := Rect2(r.position + Vector2(24, 262), Vector2(800, 92))
		paper(n)
		if done: block(n.grow(-12), o.all, 26, INK, Kit.hand, true)
		else: block(n.grow(-12), "Number %d is empty. %s" % [e + 4, o.who[e][1]], 26, INK, Kit.hand, true)
		speaks(436)

class_name Pair
extends RefCounted
## SPOILERS (docs/spoilers/pair-SPOILERS.md). Two small cases that don't look like they've got anything to do with each other: letters
## mailed in his trash can, and a complaint about a rude man in the square. It's the same person. Dr. Iris broke her own glasses, and
## there's nobody in town who tests the eye doctor.

const HER := "Dr. Iris"
const CAN := [9.0, 35.85]
const CARD := [96.3, 31.05]

const CASES := [
	{"id": "pr1", "from": 2, "sticker": "saucer", "tell": 2, "proves": [2], "title": "Return To Sender", "lead": "Somebody's been putting things in our trash can. They've got STAMPS on them.",
		"stops": [
			{"at": "yy_can", "place": "pudding", "hint": "It's the blue trash can, by our own front gate, on Maple Street. I'm going in.", "got": "Three letters, sealed, with stamps on, in our trash can. The writing's two inches high.", "no": "That's what was in it, hon. It isn't why.",
				"talk": [["Norb", "One, two, three letters. They're sealed. They've got stamps on."], ["Norb", "NOBODY throws away a stamp."], ["Norb", "The writing's two inches high. This one says \"AUNT\", and then they ran out of envelope."], ["Norb", "They've been lined up. By size. That's the neatest that can's ever looked."]]},
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot, next door. If anybody's been near our trash, it's on a page somewhere.", "got": "It's a lady in a white coat, at ten to nine every morning. She says good morning to the trash can.", "no": "That says she's polite, sweetie. We could do with more of it.",
				"talk": [["Norb", "Who's been in our trash?"], ["Mrs. Hendershot", "You, dear. In March."], ["Norb", "Who else?"], ["Mrs. Hendershot", "Oh, the lady in the white coat. Ten to nine, every morning. She lifts the lid, she pops it in, and she pats it."], ["Norb", "She PATS it?"], ["Mrs. Hendershot", "And she says, \"Good morning.\" It's more than you've ever said to it."]]},
			{"at": "mailbox", "place": "pudding", "hint": "If the mail's in the trash, then what's in the mailbox? It's right next to the can, out in front.", "got": "There's a banana peel in the mailbox. And the mailbox and the trash can are the same blue.",
				"talk": [["Norb", "It's a banana peel. It's been folded in half."], ["Norb", "That's the most polite threat I've ever had."], ["Norb", "...Hang on. The can's blue. The box is blue. They've both got a lid. They're four feet apart."], ["Norb", "It's the exact same blue."], ["Norb", "I KNOW that blue."]]}],
		"at": "@Mom", "place": "pudding", "hint": "It's the same blue. I'd better go in and talk to Mom. She'll say she told me so.",
		"talk": [["Mom", "Did you find out who's been mailing our trash, hon?"], ["Norb", "It's the other way around, Mother. They've been trashing their mail."], ["Mom", "Well, why would anybody do that?"]],
		"q": ["It's a DEAD DROP. She's a spy", "The mailman's on strike. It's a protest", "It's MY fault. I disguised that can"], "right": 2,
		"wrong": ["Spies don't pat it, sweetie. I've seen the movies.", "He was here at ten, hon. He had half my sandwich.", ""],
		"after": [["Norb", "2009. I painted it to look like a mailbox. So THEY wouldn't go through my trash."], ["Mom", "I remember. You wore the cape."], ["Norb", "It's a federal crime to look in a mailbox, Mother. It was perfect."], ["Mom", "It was very good, sweetie."], ["Norb", "It worked! It took nine years, and it WORKED!"],
			["Mom", "Well... we could all see it was a trash can, hon."], ["Norb", "All of you?"], ["Mom", "It's got a lid. It's got a smell."], ["Norb", "..."], ["Norb", "Then who couldn't?"], ["Mom", "I don't know, sweetie. But I've sent those three on. Her aunt'll be worried."]],
		"truth": "In 2009 I disguised my trash as the mail. It's fooled exactly one person. She's got a white coat, nice manners and an aunt.",
		"end": "Mom's hung a sign on it. \"NOT A MAILBOX.\" There was a letter in it by NINE this morning.",
		"post": ["MAIL FOUND IN TRASH", "Trash found in mail", "Three letters left in a Maple Street trash can have gone on to an aunt, a cousin and the gas company. The owner of the can says it was a mailbox as far as anybody was supposed to know. The Post Office would like the paint."]},

	{"id": "pr2", "from": 3, "needs": ["pr1"], "rest": ["pr1", 3], "far": true, "sticker": "eye", "tell": 0, "proves": [0], "title": "The Rudest Man In Town", "lead": "The Sheriff's had a complaint about the rudest man in town. He's tall, and he's got a hat. I didn't DO anything.",
		"stops": [
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff wants a word about somebody's manners. He's on Maple Street. I'll bring mine.", "got": "It's every day at ten to nine, \"on my way to open up\". The writing's so big, the name ran off the paper.",
				"talk": [["Sheriff Buckley", "Sit down, son. It's about your manners."], ["Norb", "What's WRONG with my manners?"], ["Sheriff Buckley", "\"There is a man in the square. I say good morning to him every day. He has never ONCE said it back.\""], ["Norb", "That could be anybody."],
					["Sheriff Buckley", "\"He's tall. He's got a hat. He looks right over my head.\""], ["Norb", "...I was thinking."], ["Sheriff Buckley", "\"Ten to nine, on my way to open up.\""], ["Norb", "Dale. I've never seen ten to nine in my life."], ["Sheriff Buckley", "...That's true. You'd be asleep. Or you'd be up something."],
					["Norb", "Who signed it?"], ["Sheriff Buckley", "Can't say. They write so big, the name went off the edge. It's probably on my desk."]]},
			{"at": "yy_card", "place": "pudding", "hint": "A tall man, in the square, on Maple Street, with a hat. He's there every morning. I'll go and see who's standing there.", "got": "There's a peppermint for the statue, and a card. \"NO HARD FEELINGS.\" It's two inches high.", "no": "It's a peppermint, dear. Anybody might have a peppermint.",
				"talk": [["Norb", "There's nobody here. There's only Ezekiel."], ["Norb", "He's tall. He's got a hat. He looks right over your head."], ["Norb", "...It's Ezekiel. Somebody's reported a statue."], ["Norb", "And they've left him a peppermint. \"NO HARD FEELINGS.\""], ["Norb", "I've seen that writing. It's two inches high. I took it out of my own trash."]]},
			{"at": "yy_can", "place": "pudding", "hint": "It's the same writing. Back to my blue can, on Maple Street. A can that's a mailbox, and a statue that's a man. I've got to look at them the way SHE does.", "got": "With my glasses off, the can's a mailbox, and Ezekiel's a man with no manners. She can't see.", "no": "That says somebody can't see, dear. I've got a whole drawer full of somebodies.",
				"talk": [["Norb", "She says good morning to a trash can. She's fallen out with a statue."], ["Norb", "I thought they were two cases. It's one."], ["Norb", "So what have a can and a statue got in common?"], ["Norb", "...I'm going to do something brave. I'm going to take my glasses off."]],
				"mini": "pair:blur", "then": [["Norb", "It's a mailbox. It's a perfectly good mailbox. I'd mail something in it myself."], ["Norb", "She isn't a spy. She can't see. And nobody's noticed, because she's got such lovely manners."], ["Norb", "There's one person in town who'd know who needs glasses."]]}],
		"at": "@Dr. Iris", "door": "sv_ey_door", "place": "pudding", "hint": "Ask Dr. Iris who hasn't had their eyes tested. She's at Better One Or Two, on Noodle Street, downtown. (9 to 5.)",
		"hours": [9, 17], "wait": 9.0, "early": "\"IF YOU CAN READ THIS, WE CAN STILL HELP.\" She opens at nine.",
		"talk": [[HER, "Come in, Mrs. Abernathy. Take a seat."], ["Norb", "I'm over here."], [HER, "...So you are. That's the coat stand."], ["Norb", "Somebody in this town's walking around blind, doctor. Who haven't you tested?"], [HER, "I've tested everybody. I've done the whole list. Twice."], ["Norb", "Everybody?"], [HER, "Everybody who's ever come through that door."], ["Norb", "(She's rubbing her eye. She went straight THROUGH the glasses.)"]],
		"q": ["Then it's one of them, and you MISSED it", "It's the night nurse. SHE'S got a coat", "It's YOU. Who tests the eye doctor?"], "right": 2,
		"wrong": ["I don't miss, dear. I had a man in here who could read a truck.", "She's got eyes like a hawk. I check them. She lets me borrow the hawk.", ""],
		"after": [[HER, "..."], [HER, "I sat on them."], ["Norb", "When?"], [HER, "A while ago. These are off the display, dear. There's no glass in them."], ["Norb", "You've been testing people's EYES! For MONTHS!"], [HER, "They're the ones reading it out, dear. I only have to say \"mm-hm.\""],
			["Norb", "Why didn't you tell somebody?"], [HER, "I'm the eye doctor. I've got to give out a leaflet about it."], ["Norb", "You mailed your aunt in my trash can."], [HER, "Was THAT you? You were always so quiet. I thought, now there's a man who listens."], ["Norb", "You reported a statue."],
			[HER, "A statue! Oh, thank goodness. I thought it was something I'd said."], ["Norb", "What do I look like?"], [HER, "You're a tall sort of a smudge, dear. With a lid."], ["Norb", "...Sit down in the chair. I'll do the dial."], [HER, "You don't know how."], ["Norb", "You've had me in that thing. I've been taking notes."]],
		"encore": {"mini": "pair:dial", "then": [[HER, "Oh!"], [HER, "There's a CORNER on that."], ["Norb", "It's a room, doctor. It's got four."], [HER, "And that's you? You've got such a... you've got a face!"], ["Norb", "I've always had it."], [HER, "It's a very good one. It's a bit worried."], ["Norb", "Those will be ready Thursday?"], [HER, "I'll have them by lunch. I know somebody."]]},
		"truth": "The eye doctor sat on her own glasses. She was too embarrassed to say, and there's nobody to test her. She's been very kind to a trash can, and very patient with a statue.",
		"end": "She can see him perfectly now. She still says good morning to Ezekiel, and she still leaves a peppermint. She says you don't drop somebody just because he's a statue.",
		"post": ["\"RUDE MAN\" MADE OF BRONZE", "Complaint withdrawn, with apology", "A man reported for never saying good morning turns out to have been a statue the whole time. The writer has been in to see him, in new glasses, and says he's better looking than she'd been told. Eye tests are half price this week, for anybody who's been talking to a trash can."]},
]
const FACTS := ["People who need glasses are always the last to know. It's been going on right in front of them.", "The big E at the top of the chart isn't a test. It's there so nobody goes home with nothing.", ["@Dr. Iris", "She's got a new pair, and she's got a spare. And she's got a spare for the chair she sat on them in."]]


static func at(id: String) -> int: return int(G.cases.get(id, 0))


static func out(p: Place) -> bool: return p != null and p.key == "pudding" and G.hero == "Norb" and G.special == ""


## The can's there as soon as the case is, and it stays. It's got a sign on it once it's over.
static func _want() -> Dictionary:
	var d := {}
	if at("pr1") != 0 or Cases.is_open("pr1") and Cases.could("pr1"):
		var n := 0 if at("pr1") == 0 else 1 if at("pr1") > 0 else 2
		d["yy_can"] = ["yy_can", CAN[0], CAN[1], 0, {"n": n}, {"name": "Our blue trash can", "reach": 1.5, "look": ["It's got mail in it. Trash cans don't get mail.", "It looks EXACTLY like a mailbox. From one side. In the dark.", "\"NOT A MAILBOX.\" There's a letter in it. \"To whoever put up the lovely sign.\""][n] if at("pr2") >= 0 else "It hasn't had a letter all week. I think it misses them."}]
	if at("pr2") == 1 or at("pr2") == 2: d["yy_card"] = ["yy_card", CARD[0], CARD[1], 0, {}, {"free": true, "name": "A card, and a peppermint", "reach": 1.6, "look": "\"NO HARD FEELINGS.\" It's two inches high."}]
	elif at("pr2") < 0: d["yy_card"] = ["yy_card", CARD[0], CARD[1], 0, {"n": 1}, {"free": true, "name": "A peppermint", "reach": 1.4, "look": "It's for Ezekiel. I'm not going to take a man's peppermint."}]
	return d


static func people(p: Place) -> void: if out(p): _set_out(p)


static func moved(s: Story, _id: String) -> void: if out(s.g.place) and s.g.norb != null: _set_out(s.g.place)


static var _soon := 0.0

## It turns up while he's out of sight of it, if the case opens while he's in town.
static func tick(g: Game, dt: float) -> void:
	_soon -= dt
	if _soon > 0.0: return
	_soon = 1.0
	if out(g.place) and g.norb != null and not g.place.things.has("yy_can") and (g.robot or not g.place.seen(Vector3(CAN[0], 0, CAN[1]))): _set_out(g.place)


static func _set_out(p: Place) -> void:
	var d := _want()
	var new_ := false
	for id: String in ["yy_can", "yy_card"]:
		var how: String = str(d[id][4]) if d.has(id) else ""
		if p.things.has(id) and (not d.has(id) or p.things[id].node.get_meta("pr", "") != how): p.remove(id)
		if d.has(id) and not p.things.has(id):
			var q: Array = d[id]
			p.put(q[0], q[1], q[2], q[3], q[4], (q[5] as Dictionary).merged({"id": id})).set_meta("pr", how)
			new_ = true
	if new_ and Game.me != null and Game.me.place == p and Game.me.norb != null: p.mark_new()


static func verb(id: String) -> String: return {"yy_can": "Lift the lid", "yy_card": "Read it"}.get(id, "")


# ================================================================ how it's all made

const BLUE := Color("50687c")

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"yy_can":
			m.size = Vector3(0.6, 1.0, 0.6)
			m.cyl(Vector3.ZERO, 0.25, 0.29, 0.8, BLUE)
			for i in 9: m.at(Vector3.ZERO, Vector3(0, i * 40.0, 0)).box(Vector3(0, 0.4, 0.27), Vector3(0.03, 0.66, 0.03), BLUE.darkened(0.12)).at()
			m.cyl(Vector3(0, 0.8, 0), 0.31, 0.27, 0.07, BLUE.lightened(0.12)).cyl(Vector3(0, 0.87, 0), 0.27, 0.06, 0.1, BLUE.lightened(0.12))
			m.box(Vector3(0.33, 0.72, 0.05), Vector3(0.03, 0.24, 0.06), Color("c83028")) # he gave it a little flag
			m.say(Vector3(0, 0.62, 0.3), Vector3.ZERO, "MAIL", 0.17, Color("e8e4d0"))
			for i in (1 if int(o.get("n", 0)) == 2 else 3): m.at(Vector3(-0.14 + i * 0.13, 0.93, 0.2), Vector3(-14, 0, -7 + i * 8)).box(Vector3.ZERO, Vector3(0.12, 0.26, 0.012), Color("f6f2e6"), 0, 0.12).box(Vector3(0.035, 0.09, 0.009), Vector3(0.035, 0.045, 0.004), Color("c84a3a")).at()
			if int(o.get("n", 0)) == 2: m.at(Vector3(0, 0.36, 0.33), Vector3(0, 0, 3)).box(Vector3.ZERO, Vector3(0.62, 0.3, 0.02), Color("f4efe0"), 0, 0.12).say(Vector3(0, 0.07, 0.014), Vector3.ZERO, "NOT A", 0.13, Color("a83028")).say(Vector3(0, -0.07, 0.014), Vector3.ZERO, "MAILBOX", 0.13, Color("a83028")).at()
		"yy_card":
			m.size = Vector3.ZERO
			m.at(Vector3(0.24, 0.06, 0.1), Vector3(90, 0, 0)).cyl(Vector3(0, -0.02, 0), 0.075, 0.075, 0.04, Color("f8f4f0"), 0, 0, 12).at() # the mint
			for i in 6: m.at(Vector3(0.24, 0.06, 0.125), Vector3(0, 0, i * 60.0)).box(Vector3(0.045, 0, 0), Vector3(0.05, 0.018, 0.006), Color("d83a3a")).at()
			if not o.has("n"): m.at(Vector3(-0.16, 0.19, 0), Vector3(-16, 8, 0)).box(Vector3.ZERO, Vector3(0.5, 0.36, 0.014), Color("f6f2e6"), 0, 0.12).say(Vector3(0, 0.08, 0.012), Vector3.ZERO, "NO HARD", 0.12, Color("2a2a30")).say(Vector3(0, -0.07, 0.012), Vector3.ZERO, "FEELINGS", 0.12, Color("2a2a30")).at()
		_: return false
	return true


# ================================================================ the small games

static func play(which: String) -> Mini:
	match which:
		"blur": return Blur.new({"title": "WITH MY GLASSES OFF", "each": 0.12})
		"dial": return Dial.new({"title": "BETTER ONE, OR TWO?"})
	return Mini.new()


class Blur extends Turns.Desk:
	## Things in town, the way she sees them. What would she say they were? He can put his glasses back on and look, but then he only sees
	## what they are.
	## [prop, how it's made, how tall, how it's turned, [what she'd say, ...], which, what he says about it, what he says if it's wrong]
	const SEEN := [
		["yy_can", {"n": 0}, 1.5, 12, ["A trash can", "A mailbox", "A very short policeman"], 1, "It's blue, it's got a lid, and it's the right height. That's a mailbox.", "She put a LETTER in it. What do you put a letter in?"],
		["statue", {}, 4.6, 10, ["A tall man, ignoring her", "A tree", "A statue"], 0, "He's tall. He's got a hat. And he never says a word. I'd be hurt, too.", "She complained to the SHERIFF about him. You don't report a tree."],
		["hydrant", {}, 1.15, 0, ["A fire hydrant", "A lost mitten", "A little boy in a red coat"], 2, "He's all by himself, in the rain! Somebody should call his MOTHER!", "It's red, it's got two arms, and it's three feet tall. She'd ask where its mother was."],
		["mailbox", {}, 1.5, 30, ["A mailbox", "Somewhere to put a banana peel", "A goose"], 1, "It's the other blue one. So THAT'S the trash. She folded it first. She's a tidy woman.", "She thinks the can's the mailbox. So what's THIS one for?"]]
	var pics: Array = [] # [out of focus, in focus]
	var n := 0
	var pick := 0
	var on := false # his glasses
	var after := -1.0
	var done := false

	func teach() -> Array: return ["This is how she sees things.", "Pick what SHE would say it was, not what it is.", "Up puts his glasses back on for a moment."]

	func begin() -> void:
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR # or it's squares, and nobody's eyes do that
		said = "I can't see a thing. That's the whole idea."
		_show()

	func _show() -> void:
		for v: SubViewport in pics: v.queue_free()
		pics.clear()
		var q: Array = SEEN[n]
		for small: bool in [true, false]:
			var v := SpyGames.world(self, Vector2i(30, 24) if small else Vector2i(600, 480), Vector3(0.0, q[2] * 0.75, 12.0), Vector3(0, q[2] * 0.46, 0), q[2] * 1.3, Color("a8c4c8"))
			var m := Kit.Mesher.new()
			m.box(Vector3(0, -0.06, 0), Vector3(20, 0.1, 5), Color("a8a496"), 13).box(Vector3(0, q[2] * 0.22, -3.0), Vector3(30, q[2] * 0.44, 0.8), Color("6a9058"), 15)
			SpyGames.stand(v, Kit.show(m.done()), 0, 0)
			SpyGames.stand(v, Kit.prop(q[0], q[1]), 0, 0, q[3])
			pics.append(v)

	func auto() -> void:
		pick = SEEN[n][5]
		if after < 0.0: choose()

	func step(dt: float) -> void:
		super(dt)
		on = not done and not robot and Input.is_action_pressed("g_up")
		if after < 0.0: return
		after -= dt
		if after >= 0.0: return
		if n >= SEEN.size() - 1:
			done = true
			end(marks(), 0.4)
			return
		n += 1
		pick = 0
		said = ""
		after = -1.0
		_show()

	func box_(i: int) -> Rect2: return Rect2(area.position + Vector2(444, 96 + i * 92), Vector2(396, 78))

	func _input(e: InputEvent) -> void:
		if ended or done or after >= 0.0: return
		if e is InputEventMouseMotion or e is InputEventMouseButton:
			var p: Vector2 = get_global_transform().affine_inverse() * e.global_position
			for i in 3: if box_(i).has_point(p): pick = i
		if e.is_action_pressed("g_right"): pick = (pick + 1) % 3
		elif e.is_action_pressed("g_left"): pick = (pick + 2) % 3
		elif e.is_action_pressed("g_down"): pick = (pick + 1) % 3
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			choose()

	func choose() -> void:
		var q: Array = SEEN[n]
		say(q[6] if pick == q[5] else q[7], pick == q[5])
		if pick == q[5]: after = 0.2 if robot else 3.0

	func _draw() -> void:
		frame("%s   %d of %d" % [o.title, n + 1, SEEN.size()], "" if done else "[%s] next     %s: that's what she'd say     hold [%s]: glasses on" % [Controls.key("down"), Controls.key("use"), Controls.key("up")])
		var r := Rect2(area.position + Vector2(40, 84), Vector2(380, 304))
		draw_rect(r.grow(6), Color("1c2024"))
		if pics.size() == 2: draw_texture_rect(pics[1 if on else 0].get_texture(), r, false)
		middle(r.position + Vector2(190, 330), "Glasses on" if on else "Glasses off", 20, UI.AMBER if on else UI.DIM, Kit.hand)
		text(area.position + Vector2(444, 84), "She'd say it was...", 21, UI.DIM)
		for i in 3:
			var b := box_(i)
			var won: bool = after >= 0.0 and i == SEEN[n][5]
			draw_rect(b, Color("3a5a44") if won else Color("3a4a4c") if i == pick else Color("262e30"))
			if i == pick: draw_rect(b.grow(2), UI.GREEN, false, 3)
			block(b.grow(-10), SEEN[n][4][i], 25, UI.TEXT, Kit.hand, true)
		speaks(434)


class Dial extends Turns.Desk:
	## Two dials, one for each eye. As he gets nearer, what she reads out gets nearer, too.
	const LINES := ["E", "F P", "T O Z", "L P E D"]
	const READS := ["It's a cloud. Is it a cloud?", "It's a fence. No, it's a cow. It's a cow behind a fence.", "It's got a sort of an elbow.", "There's an E in there. I don't know what the rest of them are doing.", "E! F, P! T, O, Z! Oh, HELLO, all of you!"]
	const NEAR := 0.05
	var x := [0.5, 0.5]
	var to := [0.0, 0.0]
	var eye := 0
	var held := 0.0
	var fixed := [false, false]
	var done := false
	var last := -1

	func teach() -> Array: return ["Left and right turn the dial.", "Listen to what she reads. It gets better as you get closer.", "Leave it there when it's clear, and do the other eye."]

	func begin() -> void:
		to = [randf_range(0.08, 0.3), randf_range(0.7, 0.92)]
		if randf() < 0.5: to.reverse()
		said = "\"%s\"" % READS[0]

	func off(i: int) -> float: return 0.0 if fixed[i] else absf(x[i] - to[i])

	func step(dt: float) -> void:
		super(dt)
		if done: return
		var w := Input.get_axis("g_left", "g_right") if not robot else clampf((to[eye] - x[eye]) * 9.0, -1.0, 1.0)
		if not robot and w == 0.0 and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): w = signf(get_global_mouse_position().x - (get_global_transform() * area.get_center()).x)
		var was: int = int(x[eye] * 24.0)
		x[eye] = clampf(x[eye] + w * dt * (0.13 if off(eye) < 0.12 else 0.24), 0.0, 1.0)
		if int(x[eye] * 24.0) != was: Sound.play("tick", -16.0)
		var wide := NEAR * Settings.by(1.5, 1.0)
		held = held + dt if off(eye) < wide and absf(w) < 0.4 else 0.0
		var i := clampi(4 - int(ceil(maxf(0.0, off(eye) - wide) / 0.13)), 0, 4)
		if i == 4 and eye == 0: i = 3
		if i != last:
			last = i
			said = "\"%s\"" % READS[i]
			good = i >= 3
		if held < (0.1 if robot else 0.7): return
		fixed[eye] = true
		held = 0.0
		Sound.play("clue", -5.0)
		if eye == 0:
			eye = 1
			last = -1
			said = "\"That's one of them. Now do the other one. It's the shy one.\""
			good = true
			return
		done = true
		said = "\"%s\"" % READS[4]
		end(1.0, 2.6)

	func _smear(c: Vector2, s: String, px: int, r: float) -> void:
		var f := Kit.bold
		var p := c - Vector2(f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2, -px * 0.34)
		if r < 0.6:
			draw_string(f, p, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color("16161a"))
			return
		for k in 3: for i in 9: draw_string(f, p + Vector2.from_angle(i * TAU / 9 + k * 0.4) * r * (k + 1) / 3.0, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color(0.08, 0.08, 0.1, 0.07))

	func _draw() -> void:
		frame(o.title, "" if done else "[%s] [%s] turn the dial" % [Controls.key("left"), Controls.key("right")])
		var r := Rect2(area.position + Vector2(250, 66), Vector2(380, 270))
		draw_rect(r.grow(8), Color("4a5a64"))
		draw_rect(r, Color("f4f0e4"))
		var by := (off(0) + off(1)) * 62.0
		var y := r.position.y + 56
		for i in LINES.size():
			var px: int = [84, 54, 38, 27][i]
			_smear(Vector2(r.get_center().x, y), LINES[i], px, by)
			y += px * 0.62 + [44, 34, 26, 0][i]
		for i in 2:
			var c := area.position + Vector2(130 if i == 0 else 750, 210)
			var mine := i == eye and not done
			draw_circle(c, 78, UI.GREEN if mine else Color("4a5a64"))
			draw_circle(c, 72, Color("22282c"))
			for k in 13: draw_line(c + Vector2.from_angle(-PI * 1.25 + k * PI * 1.5 / 12) * 58, c + Vector2.from_angle(-PI * 1.25 + k * PI * 1.5 / 12) * 68, UI.DIM, 2.0)
			draw_circle(c, 46, Color("8a9aa0") if not fixed[i] else Color("5a9a6a"))
			draw_line(c, c + Vector2.from_angle(-PI * 1.25 + x[i] * PI * 1.5) * 42, Color("16161a"), 6.0)
			middle(c + Vector2(0, 110), ["LEFT EYE", "RIGHT EYE"][i], 19, UI.GREEN if fixed[i] else UI.AMBER if mine else UI.DIM, Kit.bold)
		speaks(410)

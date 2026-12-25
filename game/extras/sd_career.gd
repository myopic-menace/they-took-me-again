class_name SdCareer
extends RefCounted
## Career Day. The astronaut's cancelled, and there's a man in a robe on the sidewalk. He'll need a slip signed by a parent or guardian. Then three
## children ask him what he does, and whatever he says, they ask him why. There's only one answer that ends it, and he's never said it out loud.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_career"): slip (Mom's signed it), k (how many reports he's had since).

const SIDE := {"id": "sd_career", "n": 13, "title": "Career Day", "sticker": "idea",
	"lead": "They want me to talk to CHILDREN. About what I DO. Nobody's ever asked me that and then stood still.",
	"truth": "\"I don't know.\" It works on two children out of three. The third one had been LISTENING."}
const MISS := "Ms. Whitlock"
const KIDS := ["Theo", "Priya", "Oscar"]
const NAMES := {MISS: "e8b0c0", "Theo": "a0d0f0", "Priya": "f0c870", "Oscar": "b8e0a0"}
const LOOKS := {
	MISS: {"skin": "9a6a4a", "hair": "2e2420", "hair_style": "bun", "top": "d8a848", "legs": "4a3a5a", "glasses": "2e2e34", "tall": 0.97},
	"Theo": {"skin": "e8c0a0", "hair": "e0c070", "hair_style": "short", "top": "4a7ac0", "pat": 16, "legs": "5a4a3a", "shorts": true, "tall": 0.62},
	"Priya": {"skin": "a87450", "hair": "241c1c", "hair_style": "long", "top": "e06a8a", "legs": "4a4a7a", "glasses": "c84a3a", "tall": 0.65},
	"Oscar": {"skin": "7a4e36", "hair": "1e1816", "hair_style": "short", "top": "e8a03a", "legs": "3a5a4a", "tall": 0.58}}
const FACTS := ["Children ask about three hundred questions a day. Then somebody tells them to stop. I'd like to know WHO.", "\"Why?\" is the best question there is. It works on EVERYTHING. It even works on \"why?\"."]
## Each child's way down. What's asked, and three things he could say. It doesn't matter which: they'll ask why. Then the one that ends it.
const DOWN := [
	{"who": "Priya", "asks": "What do you DO?",
		"steps": [["I look for the TRUTH", "I moderate a FORUM", "I watch the SKY"], ["Because it's being HIDDEN", "Because somebody has to", "Because it's watching ME"], ["So people will KNOW", "So I'll be ready", "So I can say I TOLD them"], ["Because then they'd listen", "Because it's quiet, otherwise", "Because I'm USUALLY right"]],
		"no": ["Because... it's IMPORTANT.", "Because that's how it WORKS."],
		"end": [["Norb", "..."], ["Norb", "I don't know."], ["Priya", "Oh."], ["Priya", "Me neither!"], ["Norb", "...You don't MIND?"], ["Priya", "I don't know LOTS of things. I've got a list."], ["Norb", "I've got a list TOO."]]},
	{"who": "Theo", "asks": "Have you ever seen an alien?",
		"steps": [["I've seen a LIGHT", "I've seen EVIDENCE", "Define \"SEEN\""], ["Because it was up there", "Because I had my binoculars", "Because I was the only one looking"], ["Because everybody else went to BED", "Because they don't like looking up", "Because I couldn't sleep"], ["Because what if I MISSED it", "Because it's nice, up there", "Because nobody believes me anyway"]],
		"no": ["Because of ANGLES.", "Because the government... it's a whole CHART."],
		"end": [["Norb", "...I don't know."], ["Theo", "I saw a light once."], ["Norb", "WHERE?"], ["Theo", "Over the garage. It went like THIS."], ["Theo", "My dad said it was a plane."], ["Norb", "What did YOU say?"], ["Theo", "I said okay."], ["Norb", "..."], ["Norb", "I believe you. You can put it on my list. You're number two hundred and six."]]},
	{"who": "Oscar", "asks": "Are you scared?",
		"quick": [["Norb", "I don't know."], ["Norb", "(Ha. I've got the HANG of this.)"], ["Oscar", "Yes, you do."], ["Norb", "...What?"], ["Oscar", "You didn't know the other ones. But you'd know THAT."], ["Priya", "He's right."], ["Theo", "How do you NOT know?"], ["Norb", "(They've TURNED on me.)"]],
		"pick": ["The telephone, when it RINGS", "Getting it WRONG, in front of people", "...Right now. The three of YOU"],
		"said": [[["Oscar", "What if it's your grandma?"], ["Norb", "Then it's my grandma, and I'm not READY."]], [["Priya", "Everybody's scared of that one."], ["Norb", "EVERYBODY? Has anybody written that DOWN?"]], [["Oscar", "I'm only four feet."], ["Norb", "It's how you're all LINED UP."]]],
		"end": [["Oscar", "I'm scared of the big slide."], ["Norb", "That's REASONABLE. I've seen it."], ["Oscar", "You can hold on to the fence. That's what I do."], ["Norb", "I AM holding on to the fence."], ["Oscar", "It's good, isn't it?"], ["Norb", "It's a very good fence."]]},
]
const WHY := ["Why?", "Why?", "But why?", "WHY, though?", "Why?"]
const REPORTS := [
	[["Priya", "I've got a report! The lunch lady has TWO hats."], ["Norb", "At the same TIME?"], ["Priya", "One's in her bag."], ["Norb", "...Keep on it. Don't let her see the PENCIL."]],
	[["Theo", "It was a plane."], ["Norb", "How do you KNOW?"], ["Theo", "I looked again. I had to stay up."], ["Norb", "That's the best report I've had all year. You CHECKED."], ["Theo", "It was still good, though."]],
	[["Oscar", "I went down the slide."], ["Norb", "And?"], ["Oscar", "I don't know! I had my eyes shut!"], ["Norb", "You'll have to go AGAIN."], ["Oscar", "I KNOW."]],
	[[MISS, "They've stopped asking me \"why\", Mr. Plunkett."], ["Norb", "What do they ask?"], [MISS, "\"How do you know?\" Every single thing. All day long."], ["Norb", "..."], [MISS, "It's wonderful. I'm exhausted."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func open() -> bool: return G.hour >= 8.0 and G.hour < 16.0


static func can(p: Place) -> bool: return p.key == "pudding" and p.has_meta("civic") and p.get_meta("civic").has("elem") and p.things.has("cv_elem_gate")


static func note() -> Dictionary:
	if not has("slip"): return {"hint": "Visitors need a slip. \"SIGNED BY A PARENT OR GUARDIAN.\" I've GOT one of those. She's at home.", "at": "@Mom"}
	return {"hint": "It's signed. Now I've got to go back to the elementary school, and TALK. School's 8 to 4.", "at": "cv_elem_gate"}


static func got() -> Array:
	var l: Array = ["The elementary school. Career Day. The astronaut's got a cold."]
	if has("slip"): l.append("One slip, signed. \"Norbert may talk to the children. He is very good at noticing. Please make sure he has some water. Mom.\"")
	return l


# ================================================================ the fence

static func people(p: Place) -> void:
	if p.key != "pudding" or not p.things.has("cv_elem_gate"): return
	var on := G.hero == "Norb" and Sides.at(SIDE.id) != Sides.NONE and open()
	if not on:
		for w: String in KIDS + [MISS]: if p.folk.has(w): p.drop(w)
		return
	if p.folk.has(MISS): return
	var a: Vector3 = p.things.cv_elem_gate.at
	p.person(MISS, a.x + 1.9, a.z - 1.3, 0)
	p.things["@" + MISS].reach = 3.0
	for i in 3:
		p.person(KIDS[i], a.x - 1.5 + i * 1.05, a.z - 1.2 - (i % 2) * 0.35, 0)
		p.things["@" + KIDS[i]].reach = 2.6


static var _next := 0.0

static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0 or Sides.at(SIDE.id) == Sides.NONE or g.place == null or g.busy > 0: return
	_next = 2.0
	if g.place.key == "pudding" and g.place.folk.has(MISS) != open(): people(g.place)


static func wants(id: String) -> bool: return id == "@" + MISS and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	var g := s.g
	var who := id.trim_prefix("@")
	if not id.begins_with("@") or not (who == MISS or who in KIDS): return false
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(REPORTS[k % REPORTS.size()])
	elif Sides.at(SIDE.id) != Sides.ON:
		await g.talk([[MISS, "Excuse me. Sir? In the robe?"], ["Norb", "I'm on the SIDEWALK. I'm ALLOWED on the sidewalk."], [MISS, "It's Career Day. We had an astronaut. He's got a cold."], ["Norb", "That's what they SAID it was?"], [MISS, "...Do you have a job?"], ["Norb", "I'm a MODERATOR. It's unpaid. It's sort of a calling."], ["Priya", "What's a moderator?"], [MISS, "Would you like to come and tell them?"],
			["Norb", "In THERE?"], [MISS, "No, no. Through the fence. Nobody over four feet goes past the gate. And I'll need a slip."], ["Norb", "\"SIGNED BY A PARENT OR GUARDIAN.\""], [MISS, "It's meant for the children. But it's the only one we have."], ["Norb", "That's all right. I know where to FIND one."]])
		Sides.begin(g, SIDE.id)
	elif not has("slip"): await g.talk([[MISS, "Have you got your slip?"], ["Norb", "She has to SIGN it."], [MISS, "We'll be here. They've gone very quiet. It won't last."]])
	else: await _talk(s)
	return true


static func first(s: Story, id: String) -> bool:
	if id != "@Mom" or not Sides.on(SIDE.id) or has("slip"): return false
	await s.g.talk([["Norb", "Mother. I need you to sign something."], ["Mom", "What did you do?"], ["Norb", "NOTHING. It's for school."], ["Mom", "Norbert, you're thirty-four."], ["Norb", "They want me to talk to the children. About my WORK."], ["Mom", "..."], ["Mom", "They ASKED you?"], ["Norb", "The astronaut's sick."], ["Mom", "I've still got the pen from the last one of these. That was the aquarium."],
		["Norb", "I didn't go to the aquarium."], ["Mom", "No, hon. You sat on the bus, and told the driver about squid. He wrote me a very nice letter."], ["Mom", "There. Now, don't talk too fast. And if you don't know something, just say so."], ["Norb", "That's never come UP."], ["Mom", "I know, hon."]])
	sub()["slip"] = true
	Sides.found(s.g, SIDE.id, "It's signed. She's drawn a little heart. I'm hoping they think it's a SEAL.")
	return true


## All three of them. He can say what he likes, and at the bottom of it there's always the same three words.
static func _talk(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([[MISS, "\"He is very good at noticing. Please make sure he has some water.\" That's lovely."], [MISS, "Class, this is Mr. Plunkett. He's going to tell us what he does."], ["Norb", "Hello. I've made some CHARTS."], [MISS, "Any questions?"], ["Norb", "I haven't SAID anything yet."]])
	g.cam(p.things.cv_elem_gate.at + Vector3(0, 0, 0.3), 7.0)
	for q: Dictionary in DOWN:
		if p.folk.has(q.who):
			g.face(g.norb, p.folk[q.who])
			p.folk[q.who].pose = "cheer"
		await g.talk([[q.who, q.asks]])
		if p.folk.has(q.who): p.folk[q.who].pose = "stand"
		if q.has("quick"): # this one's been listening
			await g.talk(q.quick)
			var j := await g.ask(q.pick)
			g.hush()
			await g.talk([["Norb", "%s." % (q.pick[j] as String)]] + q.said[j] + q.end)
			continue
		for i in (q.steps as Array).size():
			var l: Array = q.steps[i]
			var j := await g.ask(l)
			g.hush()
			await g.talk([["Norb", "%s." % l[j]], [q.who, WHY[i % WHY.size()]]])
		for n in 9: # and now he's out of them
			var l: Array = (q.no as Array).map(func(t: String) -> String: return t.trim_suffix(".")) + ["(Say it)"]
			var j := await g.ask(l)
			if g.robot and n > 0: j = 2
			g.hush()
			if j == 2: break
			await g.talk([["Norb", q.no[j]], [q.who, WHY[(n + 2) % WHY.size()]]])
		await g.talk(q.end)
	await g.talk([[MISS, "Does anybody have anything they'd like to tell Mr. Plunkett?"]])
	for w: String in KIDS: if p.folk.has(w): p.folk[w].pose = "cheer"
	Sound.play("cheer", -10.0)
	await g.talk([["Theo", "There's a noise in our wall!"], ["Priya", "My grandma says the moon's following her!"], ["Oscar", "I saw a SNAIL!"], ["Norb", "One at a time! I've got a NOTEBOOK! What was the snail DOING?"], ["Norb", "..."], [MISS, "That was a quarter of an hour past the bell, Mr. Plunkett."], ["Norb", "Nobody said \"that's nice\"."], [MISS, "I'm sorry?"], ["Norb", "I told them all of it. And nobody said \"that's nice\". They just wanted to know the NEXT bit."],
		[MISS, "Would you come back? They'll have more."], ["Norb", "I'll need to check my..."], ["Norb", "Yes."]])
	for w: String in KIDS: if p.folk.has(w): p.folk[w].pose = "stand"
	g.cam_back()
	g.loose()
	Purse.earn(g, 10, "It's what they'd have given the astronaut. It's in a jar, with a drawing of me. I've got very good ARMS.")
	Sides.finish(g, SIDE.id)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: career day, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no school")
		print("ROBOT career day has to wait for the school")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if not p.folk.has(MISS): return bad.call("there's nobody at the fence")
	var by := p.nearest_free(p.things.cv_elem_gate.at + Vector3(0.6, 0, 1.2))
	if p.path(g.norb.position, by).is_empty(): bad.call("he can't walk to the school")
	if by.distance_to(p.folk[MISS].position) > 3.0: bad.call("she's out of reach")
	await s.use("@" + MISS)
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	await s.use("@" + MISS)
	G.follow = SIDE.id # there's always some case that wants a word with her, too
	await s.use("@Mom")
	if not has("slip") or note().hint == "": bad.call("she won't sign it")
	G.hour = 20.0
	people(p)
	if p.folk.has(MISS) or p.folk.has("Theo"): bad.call("they're at school all night")
	G.hour = 11.0
	people(p)
	await s.use("@Oscar")
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	for i in REPORTS.size() + 1: await s.use("@" + MISS)
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT he doesn't know, and that's all right")
	G.extra.erase("sides")

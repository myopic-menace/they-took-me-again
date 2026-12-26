class_name SdCareer
extends RefCounted
## Career Day. The astronaut's cancelled, and there's a man in a robe on the sidewalk. He'll need a slip signed by a parent or guardian. Then three
## children ask him what he does, and whatever he says, they ask him why. There's only one answer that ends it, and he's never said it out loud.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_career"): slip (Mom's signed it), k (how many reports he's had since).

const SIDE := {"id": "sd_career", "n": 13, "title": "Career Day", "sticker": "idea",
	"lead": "They want me to talk to children. About what I do. I'll need a pointer, and a door.",
	"truth": "\"I don't know.\" It works on two children out of three. The third one had been listening."}
const MISS := "Ms. Whitlock"
const KIDS := ["Theo", "Priya", "Oscar"]
const NAMES := {MISS: "e8b0c0", "Theo": "a0d0f0", "Priya": "f0c870", "Oscar": "b8e0a0"}
const LOOKS := {
	MISS: {"skin": "9a6a4a", "hair": "2e2420", "hair_style": "bun", "top": "d8a848", "legs": "4a3a5a", "glasses": "2e2e34", "tall": 0.97},
	"Theo": {"skin": "e8c0a0", "hair": "e0c070", "hair_style": "short", "top": "4a7ac0", "pat": 16, "legs": "5a4a3a", "shorts": true, "tall": 0.62},
	"Priya": {"skin": "a87450", "hair": "241c1c", "hair_style": "long", "top": "e06a8a", "legs": "4a4a7a", "glasses": "c84a3a", "tall": 0.65},
	"Oscar": {"skin": "7a4e36", "hair": "1e1816", "hair_style": "short", "top": "e8a03a", "legs": "3a5a4a", "tall": 0.58}}
const FACTS := ["The fireman's pole was invented by a man who couldn't wait for the stairs. That's all a job is. It's something you couldn't wait to do.", "\"Why?\" is the best question there is. It works on everything. It even works on \"why?\"."]
## Each child's way down. What's asked, and three things he could say. It doesn't matter which: they'll ask why. Then the one that ends it.
const DOWN := [
	{"who": "Priya", "asks": "What do you DO?",
		"steps": [["I look for the TRUTH", "I moderate a FORUM", "I watch the SKY"], ["Because it's being HIDDEN", "Because somebody has to", "Because it's watching ME"], ["So people will KNOW", "So I'll be ready", "So I can say I TOLD them"], ["Because then they'd listen", "Because it's quiet, otherwise", "Because I'm USUALLY right"]],
		"no": ["Because... it's important.", "Because that's how it works."],
		"end": [["Norb", "I don't know."], ["Priya", "Oh."], ["Priya", "Me neither!"], ["Norb", "...You don't mind?"], ["Priya", "I don't know LOTS of things. I've got a list."], ["Norb", "I've got a list too."]]},
	{"who": "Theo", "asks": "Have you ever seen an alien?",
		"steps": [["I've seen a LIGHT", "I've seen EVIDENCE", "Define \"SEEN\""], ["Because it was up there", "Because I had my binoculars", "Because I was the only one looking"], ["Because everybody else went to BED", "Because they don't like looking up", "Because I couldn't sleep"], ["Because what if I MISSED it", "Because it's nice, up there", "Because nobody believes me anyway"]],
		"no": ["Because of angles.", "Because the government... it's a whole chart."],
		"end": [["Norb", "...I don't know."], ["Theo", "I saw a light once."], ["Norb", "Where?"], ["Theo", "Over the garage. It went like this."], ["Theo", "My dad said it was a plane."], ["Norb", "What did YOU say?"], ["Theo", "I said okay."], ["Norb", "...I believe you. You can put it on my list. You're number two hundred and six."]]},
	{"who": "Oscar", "asks": "Are you scared?",
		"quick": [["Norb", "I don't know."], ["Norb", "(Ha. I've got the HANG of this.)"], ["Oscar", "Yes, you do."], ["Norb", "...What?"], ["Oscar", "You didn't know the other ones. But you'd know that."], ["Priya", "He's right."], ["Theo", "How do you NOT know?"], ["Norb", "(They've TURNED on me.)"]],
		"pick": ["The telephone, when it RINGS", "Getting it WRONG, in front of people", "...Right now. The three of you"],
		"said": [[["Oscar", "What if it's your grandma?"], ["Norb", "Then it's my grandma, and I'm not ready."]], [["Priya", "Everybody's scared of that one."], ["Norb", "EVERYBODY? Has anybody written that down?"]], [["Oscar", "I'm only four feet."], ["Norb", "It's how you're all LINED UP."]]],
		"end": [["Oscar", "I'm scared of the big slide."], ["Norb", "That's reasonable. I've seen it."], ["Oscar", "You can hold on to the fence. That's what I do."], ["Norb", "I AM holding on to the fence."], ["Oscar", "It's good, isn't it?"], ["Norb", "It's a very good fence."]]},
]
const WHY := ["Why?", "Why?", "But why?", "WHY, though?", "Why?"]
const REPORTS := [
	[["Priya", "I've got a report! The lunch lady has TWO hats."], ["Norb", "At the same time?"], ["Priya", "One's in her bag."], ["Norb", "...Keep on it. Don't let her see the pencil."]],
	[["Theo", "It was a plane."], ["Norb", "How do you know?"], ["Theo", "I looked again. I had to stay up."], ["Norb", "That's the best report I've had all year. You checked."], ["Theo", "It was still good, though."]],
	[["Oscar", "I went down the slide."], ["Norb", "And?"], ["Oscar", "I don't know! I had my eyes shut!"], ["Norb", "You'll have to go again."], ["Oscar", "I know."]],
	[[MISS, "They've stopped asking me \"why\", Mr. Plunkett."], ["Norb", "What do they ask?"], [MISS, "\"How do you know?\" Every single thing. All day long."], ["Norb", "..."], [MISS, "It's wonderful. I'm exhausted."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func open() -> bool: return G.hour >= 8.0 and G.hour < 16.0


static func can(p: Place) -> bool: return p.key == "pudding" and p.has_meta("civic") and p.get_meta("civic").has("elem") and p.things.has("cv_elem_gate")


static func note() -> Dictionary:
	if not has("slip"): return {"hint": "Visitors need a slip. \"SIGNED BY A PARENT OR GUARDIAN.\" I've GOT one of those. She's at home.", "at": "@Mom"}
	return {"hint": "It's signed. Now I've got to go back to the elementary school, and talk. School's 8 to 4.", "at": "cv_elem_gate"}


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
		await g.talk([[MISS, "Excuse me. Sir? In the robe?"], ["Norb", "I'm on the sidewalk. I'm ALLOWED on the sidewalk."], [MISS, "It's Career Day. We had an astronaut. He's got a cold."], ["Norb", "That's what they said it was?"], [MISS, "...Do you have a job?"], ["Norb", "I'm a moderator. It's unpaid. It's sort of a calling."], ["Priya", "What's a moderator?"], [MISS, "Would you like to come and tell them?"],
			["Norb", "In there?"], [MISS, "No, no. Through the fence. Nobody over four feet goes past the gate. And I'll need a slip."], ["Norb", "\"SIGNED BY A PARENT OR GUARDIAN.\""], [MISS, "It's meant for the children. But it's the only one we have."], ["Norb", "That's all right. I know where to FIND one."]])
		Sides.begin(g, SIDE.id)
	elif not has("slip"): await g.talk([[MISS, "Have you got your slip?"], ["Norb", "She has to SIGN it."], [MISS, "We'll be here. They've gone very quiet. It won't last."]])
	else: await _talk(s)
	return true


static func first(s: Story, id: String) -> bool:
	if id != "@Mom" or not Sides.on(SIDE.id) or has("slip"): return false
	await s.g.talk([["Norb", "Mother. I need you to sign something."], ["Mom", "What did you do?"], ["Norb", "NOTHING. It's for school."], ["Mom", "Norbert, you're thirty-four."], ["Norb", "They want me to talk to the children. About my work."], ["Mom", "..."], ["Mom", "They ASKED you?"], ["Norb", "The astronaut's sick."], ["Mom", "I've still got the pen from the last one of these. That was the aquarium."],
		["Norb", "I didn't go to the aquarium."], ["Mom", "No, hon. You sat on the bus, and told the driver about squid. He wrote me a very nice letter."], ["Mom", "There. Now, don't talk too fast. And if you don't know something, just say so."], ["Norb", "That's never come up."], ["Mom", "I know, hon."]])
	sub()["slip"] = true
	Sides.found(s.g, SIDE.id, "It's signed. She's drawn a little heart. I'm hoping they think it's a seal.")
	return true


## All three of them. He can say what he likes, and at the bottom of it there's always the same three words.
static func _talk(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([[MISS, "\"He is very good at noticing. Please make sure he has some water.\" That's lovely."], [MISS, "Class, this is Mr. Plunkett. He's going to tell us what he does."], ["Norb", "Hello. I've made some charts."], [MISS, "Any questions?"], ["Norb", "I haven't SAID anything yet."]])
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
	await g.talk([["Theo", "ME!"], ["Priya", "ME! ME!"], ["Oscar", "I had my hand up FIRST!"], ["Norb", "One at a time! I've got a NOTEBOOK!"]])
	await g.play(Hands.new())
	await g.talk([["Norb", "Four pages. BOTH sides."], [MISS, "That was a quarter of an hour past the bell, Mr. Plunkett."], ["Norb", "Nobody said \"that's nice\"."], [MISS, "I'm sorry?"], ["Norb", "I told them all of it. And nobody said \"that's nice\". They just wanted to know the NEXT bit."],
		[MISS, "Would you come back? They'll have more."], ["Norb", "I'll need to check my..."], ["Norb", "Yes."]])
	for w: String in KIDS: if p.folk.has(w): p.folk[w].pose = "stand"
	g.cam_back()
	g.loose()
	Purse.earn(g, 10, "It's what they'd have given the astronaut. It's in a jar, with a drawing of me. I've got very good arms.")
	Sides.finish(g, SIDE.id)


# ================================================================ one at a time

class Hands extends Mini:
	## Three children, and every one of them's got something to report. Pick whoever's got a hand up, before they burst or forget.
	const TELL := [ # who, what they've seen, and what goes in the notebook
		[0, "There's a noise in our WALL!", "WALL. NOISE. WHOSE?"],
		[1, "My grandma says the moon's FOLLOWING her!", "MOON. WHY HER?"],
		[2, "I saw a SNAIL!", "SNAIL. ASK WHAT IT WAS DOING."],
		[1, "Somebody ate my sandwich, and left the crusts NEATLY!", "CRUSTS. A PROFESSIONAL."],
		[0, "The bus driver knows my NAME!", "BUS DRIVER. KNOWS TOO MUCH."],
		[2, "I've got a loose TOOTH!", "TOOTH. LOOSE. WHO LOOSENED IT?"],
		[0, "My dad's got a SECOND shed!", "TWO SHEDS. TWO."],
		[1, "The lunch lady wrote something DOWN!", "GET HER NOTEBOOK. (SHE'LL WANT MINE.)"],
		[2, "It was the SAME snail!", "SAME SNAIL. SAME. SNAIL."],
		[1, "There's a door in the gym that's only for BALLS!", "BALLS HAVE A DOOR."],
		[0, "Our cat looks at the corner, and there's NOTHING there!", "CAT AGREES WITH ME."],
		[2, "It came OUT!", "TOOTH: ESCAPED."],
	]
	const WHERE := [Vector2(170, 236), Vector2(440, 226), Vector2(710, 250)]
	const DOWN_ := ["I didn't say anything.", "I'm still thinking.", "It's not my turn."]
	const LONG := 0.95 # how long it takes to write one down
	var up := [-1, -1, -1] # which of them each child's holding on to, or none
	var left := [0.0, 0.0, 0.0] # how long till it's gone
	var sulk := [0.0, 0.0, 0.0]
	var next := 0
	var gap := 0.5
	var busy := 0.0
	var good := 0
	var over_ := 0 # said or forgotten
	var says := ["", "", ""]
	var page: Array = []
	var ease := 1.0

	func helped() -> void: ease = 1.6
	func begin() -> void:
		if Settings.easy: ease = 1.4

	func patience() -> float: return lerpf(4.2, 3.0, next / float(TELL.size())) * ease

	func step(dt: float) -> void:
		if ended: return
		busy = maxf(0.0, busy - dt)
		if over_ >= TELL.size() and busy <= 0.0:
			end(clampf(float(good) / TELL.size(), 0.1, 1.0), 0.9)
			return
		gap -= dt
		if gap <= 0.0 and next < TELL.size() and up[TELL[next][0]] < 0 and sulk[TELL[next][0]] <= 0.0:
			var w: int = TELL[next][0]
			up[w] = next
			left[w] = patience()
			says[w] = ""
			next += 1
			gap = lerpf(1.5, 0.95, next / float(TELL.size())) * minf(ease, 1.25)
			Sound.play("whoosh", -16.0)
		for i in 3:
			sulk[i] = maxf(0.0, sulk[i] - dt)
			if up[i] < 0: continue
			left[i] -= dt
			if left[i] > 0.0: continue
			up[i] = -1
			over_ += 1
			sulk[i] = 1.2
			says[i] = "...I forgot."
			Sound.play("bonk", -8.0)

	func pick(i: int) -> void:
		if ended or busy > 0.0: return
		if up[i] < 0:
			busy = 0.25
			says[i] = DOWN_[i]
			return
		var q: Array = TELL[up[i]]
		says = ["", "", ""]
		says[i] = q[1]
		page.append(q[2])
		up[i] = -1
		sulk[i] = 0.5
		over_ += 1
		good += 1
		busy = LONG
		Sound.play("good", -12.0)

	func auto() -> void:
		if t > 3.0: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e.is_action_pressed("g_left"): pick(0)
		elif e.is_action_pressed("g_up") or e.is_action_pressed("g_down") or e.is_action_pressed("g_use"): pick(1)
		elif e.is_action_pressed("g_right"): pick(2)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			var x := mouse_at(e).x - area.position.x
			pick(0 if x < 305 else 1 if x < 575 else 2)
		else: return
		get_viewport().set_input_as_handled()

	var yard: Scenery
	var fence: Scenery

	func _yard() -> void:
		yard = Scenery.new(self, Vector2(832, 250), 178, {"sky": Looker.sky(Color("a8c8d8")), "night": Looker.dark()})
		yard.ground(Looker.ground(Color("7aa860")), 6, 0.6)
		for i in 5: yard.put(Scenery.house(1.7, 1.15, [Color("e8dcc4"), Color("a8c0c8"), Color("d8b8a0"), Color("c8d0a8"), Color("e0d0d8")][i], [Color("8a5a4a"), Color("5a6a7a"), Color("7a6a4a"), Color("6a4a5a"), Color("4a6a5a")][i]), yard.floor_at(70 + i * 174, 172))
		for i in 4: yard.prop("tree", 156 + i * 176, 184, {}, i * 70.0, 0.6)
		fence = Scenery.new(self, Vector2(832, 250), 250, {"clear": true, "tilt": 0.0})
		for i in 28: fence.m.box(fence.wall_at(14 + i * 30, 224), Vector3(0.11, 0.84, 0.03), Color("f4f0e4")).box(fence.wall_at(14 + i * 30, 192), Vector3(0.06, 0.08, 0.03), Color("f4f0e4"))
		fence.m.box(fence.wall_at(416, 206, -0.04), Vector3(11.4, 0.07, 0.03), Color("dcd8cc"))

	func _draw() -> void:
		frame("ONE AT A TIME", "Pick a hand before they forget: left, up or right")
		var a := area.position
		if yard == null: _yard()
		yard.show(self, a + Vector2(24, 62))
		for i in 3:
			var c: Vector2 = a + WHERE[i]
			var jump := absf(sin(t * 11.0)) * 9.0 if up[i] >= 0 and left[i] < 1.4 else 0.0
			c.y -= jump
			var hand := c + Vector2(57 + sin(t * 9.0) * 4.0, -50)
			var o_ := {"slot": i, "gape": 0.9 if up[i] >= 0 or says[i] != "" and busy > 0.0 else 0.0, "lids": 0.45 if sulk[i] > 0.0 and says[i] == "...I forgot." else 1.0, "clip": Rect2(a + Vector2(24, 0), Vector2(832, 312))}
			if up[i] >= 0: # and there it is
				o_["right"] = hand
				draw_arc(c + Vector2(57, -54), 24, -PI / 2, -PI / 2 + TAU * clampf(left[i] / patience(), 0.0, 1.0), 28, UI.GREEN.lerp(Color("ff5a3a"), 1.0 - clampf(left[i] / patience(), 0.0, 1.0)), 6)
			Dolls.bust(self, KIDS[i], c + Vector2(0, 2), 31.0, o_)
		fence.show(self, a + Vector2(24, 62))
		for i in 3:
			if says[i] == "" or up[i] >= 0: continue
			var px := fit(Kit.bold, says[i], 19, 400)
			var w := Kit.bold.get_string_size(says[i], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
			var x := clampf(WHERE[i].x - w / 2, 40, 840 - w)
			var y := 98 if says[i].length() > 24 else 134 # a long one, and somebody who's forgotten, can be up there at once
			draw_rect(Rect2(a + Vector2(x - 10, y - 22), Vector2(w + 20, 32)), Color("fffdf4"))
			text(a + Vector2(x, y), says[i], px, Color("2a2420"), Kit.bold)
		draw_rect(Rect2(a + Vector2(24, 322), Vector2(832, 156)), Color("f4eed8")) # his notebook
		for i in 4: draw_line(a + Vector2(24, 358 + i * 34), a + Vector2(856, 358 + i * 34), Color("a8c0d8"), 2)
		var show := page.slice(-4)
		for i in show.size():
			var line: String = show[i]
			if i == show.size() - 1 and busy > 0.0: line = line.left(ceili(line.length() * (1.0 - busy / LONG)))
			draw_string(Kit.hand, a + Vector2(48, 352 + i * 34), line, HORIZONTAL_ALIGNMENT_LEFT, 640, 26, Color("2a3a6a"))
		draw_string(Kit.hand, a + Vector2(700, 352), "%d of %d" % [good, TELL.size()], HORIZONTAL_ALIGNMENT_RIGHT, 130, 26, Color("a83a34"))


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
	for how in 3: # somebody ordinary, somebody who only ever asks one of them, and nobody at all
		var m := Hands.new()
		m.begin()
		var steps := 0
		var wait := 0.0
		while m.over_ < Hands.TELL.size() and steps < 9000:
			var l := range(3).filter(func(i: int) -> bool: return m.up[i] >= 0)
			l.sort_custom(func(x: int, y: int) -> bool: return m.left[x] < m.left[y])
			wait = wait + 0.02 if not l.is_empty() and m.busy <= 0.0 else 0.0
			if wait > 0.5 and how < 2: m.pick(l[0] if how == 0 else 1)
			m.step(0.02)
			steps += 1
		if steps >= 9000 or how == 0 and m.good < 11 or how == 1 and m.good > 5 or how == 2 and m.good > 0: bad.call("%d of them get a turn" % m.good)
		m.free()
	print("ROBOT he doesn't know, and that's all right")
	G.extra.erase("sides")

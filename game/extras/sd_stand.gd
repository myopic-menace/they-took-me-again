class_name SdStand
extends RefCounted
## A Stand For A Stand. Somebody's shut Some Kid's lemonade stand for want of a permit. City Hall wants the hospital's stamp, the hospital
## wants the bus station's, and the bus station wants City Hall's. The way out is in the small print: one word on each form.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_stand"): asked {who: 1}, ok {who: 1}, said (what he told the kid), k (cups since).

const SIDE := {"id": "sd_stand", "n": 5, "title": "A Stand For A Stand", "sticker": "locked",
	"lead": "They've shut down a lemonade stand. A man came, with a clipboard. The owner's eight. He's under the table, and he isn't coming out.",
	"truth": "Nobody ever needed a permit. They needed somebody to read down as far as the verb."}
const KID := "Some Kid"
const MAN := "Man With A Clipboard"
const NAMES := {MAN: "c8c0a0"}
const LOOKS := {MAN: {"skin": "e0b898", "hair": "8a7a5a", "hair_style": "short", "glasses": "3a3a3a", "top": "b8b090", "tie": "6a5a3a", "legs": "7a7058", "tall": 1.04, "wide": 0.9}}
const FACTS := ["There's more small print in the world than big print. It just doesn't make a fuss.", "The first lemonade was for sailors. The second one was for PROFIT.", "A permit's just a note from your mom, but from the city."]
const AT := [-13.0, 43.0]

const WHO := {
	"Roberta": {"id": "hall", "where": "City Hall", "form": "Form 12-B", "word": "STAND", "print": "\"Form 12-B. For any stand. That is, anything that folks stand at.\"",
		"ask": [["Norb", "I'm here about a lemonade stand."], ["Roberta", "Form 12-B. That's any stand. A stand's anything that folks stand at. It's right there in the print."], ["Norb", "And you sign it?"], ["Roberta", "Soon as the hospital's cleared the lemonade."], ["Norb", "What's wrong with it?"], ["Roberta", "That's what they'd be clearing."]],
		"can": ["Make the table shorter", "Put out a CHAIR", "Move it next door"], "right": 1,
		"no": ["Then they'd stoop, hon. Stooping's still standing. It's just sadder.", "", "Then next door needs a permit. And they've only just painted."],
		"yes": [["Norb", "What if there's a chair?"], ["Roberta", "Then they'd be..."], ["Norb", "They'd be sitting."], ["Roberta", "..."], ["Roberta", "Well, that isn't a stand at all. That's furniture."], ["Roberta", "Thirty-one years I've handed that form out. You're the first one who ever read down as far as the verb."]]},
	"Nurse Ginny": {"id": "hosp", "where": "The hospital", "form": "Form H", "word": "SOLD", "print": "\"Form H. For any food or drink that is sold.\"",
		"ask": [["Norb", "I need you to clear some lemonade."], ["Nurse Ginny", "Is it in any pain?"], ["Norb", "It's for a permit."], ["Nurse Ginny", "Oh. Form H. Any food or drink that's sold. I'd be happy to. Where does it live?"], ["Norb", "On a corner."], ["Nurse Ginny", "I can't clear a corner. It'd need a stop number. That's Virgil, over at the bus station."]],
		"can": ["Boil it first", "Write it a PRESCRIPTION", "It's free. There's a jar."], "right": 2,
		"no": ["Hot lemonade's a cold remedy. That's a whole different form, and it's pink.", "One cup, by mouth, twice a day? I'd have to meet the lemonade.", ""],
		"yes": [["Norb", "He's not SELLING it. It's free. There's just a jar next to it."], ["Nurse Ginny", "What's the jar for?"], ["Norb", "That's between them and the jar."], ["Nurse Ginny", "...Then it isn't sold. Then it's none of my business."], ["Nurse Ginny", "Is it any good?"], ["Norb", "I doubt it."], ["Nurse Ginny", "I get off at six. I'll come by."]]},
	"Virgil": {"id": "bus", "where": "The bus station", "form": "Form 9", "word": "WAIT", "print": "\"Form 9. For any spot at which two or more persons wait.\"",
		"ask": [["Norb", "I need a stop number. It's for a lemonade stand."], ["Virgil", "Folks wait there?"], ["Norb", "If it's any good."], ["Virgil", "Then it's a stop. Form 9. Any spot where two or more persons wait. I'll give you a number, no trouble at all."], ["Norb", "...Really?"], ["Virgil", "I'll just need to see your permit. From City Hall."]],
		"can": ["Put up a shelter", "There's only the ONE chair", "Make them wait FASTER"], "right": 1,
		"no": ["Now it's a stop with a roof. That's a terminal. You don't want to be a terminal. Look at me.", "", "I've been after them to wait faster since the day I started."],
		"yes": [["Norb", "Two or more. You can't have two or more. There's only ONE chair."], ["Virgil", "So the second fella..."], ["Norb", "There IS no second fella. There's one man, having a drink."], ["Virgil", "Huh. Then nobody's waiting."], ["Virgil", "..."], ["Virgil", "Is it all right if I come? I've never been anyplace where nobody's waiting."]]},
}
const AROUND := [["Norb", "Hold on. She needs the hospital, and the hospital needs the bus station, and the bus station needs her."], ["Norb", "That isn't a system. That's a carousel."], ["Norb", "But I've got all three forms now, and I read the small print. There's one word on each of them that's doing all the work."]]
const TELL := ["It's the best one in town", "I've never been INVITED to one before", "It's very, very YELLOW"]
const TOLD := [
	[[KID, "Really?"], ["Norb", "I've done the research. It's the ONLY one in town. So that's just math."]],
	[[KID, "You can come every day. You can have a straw."], ["Norb", "...I'll need to check my schedule. It's yes."]],
	[[KID, "Yellow's the hard part!"], ["Norb", "It shows."]],
]
const CUPS := [
	[[KID, "Sit down! It's free! There's a jar!"], ["Norb", "What's the jar for?"], [KID, "You have to look at it and feel bad."], ["Norb", "...It's very effective."]],
	[["Norb", "It's got a lemon in it today."], [KID, "It's the same lemon. I'm getting good at it."]],
	[[KID, "The bus man was here. He sat for an hour. He said it was the best hour of his career."], ["Norb", "Did he pay?"], [KID, "He looked at the jar for a long time."]],
	[[KID, "A nurse came! She said it was \"not actively harmful\"!"], ["Norb", "Get that in writing. Put it on the sign."]],
	[[KID, "The lady from City Hall had two. She said she'd never been outside at lunch."], ["Norb", "In THIRTY-one years?"], [KID, "She stayed till the street lights came on."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String, who: String) -> bool: return sub().get(k, {}).has(who)
static func count(k: String) -> int: return sub().get(k, {}).size()


static func can(p: Place) -> bool:
	if p.key != "pudding" or Streets.STAGE < 1 or not p.has_meta("civic"): return false
	return WHO.values().all(func(q: Dictionary) -> bool: return p.get_meta("civic").has(q.id)) and p.nearest_free(Vector3(AT[0], 0, AT[1])).distance_to(Vector3(AT[0], 0, AT[1])) < 1.0


static func note() -> Dictionary:
	if count("ok") == WHO.size(): return {"hint": "It isn't a stand, it isn't sold, and nobody's waiting. Go and tell the kid. He's on Maple Street, under the table.", "at": "sd_stand"}
	var g: Game = Game.me
	for who: String in WHO:
		if has("asked", who): continue
		var q: Dictionary = WHO[who]
		var first := count("asked") == 0
		return {"hint": ("He needs a permit. That's City Hall. It's downtown, and it's open 8 to 5." if first else "%s next. They've got a form too. Ask for %s." % [q.where, who]), "at": _way(g.place, who)}
	var l := WHO.keys().filter(func(who: String) -> bool: return not has("ok", who))
	var hint := "It goes around. But there's one word on each form that's doing all the work. Get around the word. %s: %s." % [WHO[l[0]].where, WHO[l[0]].print]
	return {"hint": hint, "at": _way(g.place, l[0])}


## To whoever it is, or to the front of the building if they've gone home.
static func _way(p: Place, who: String) -> String: return "@" + who if p.key != "pudding" or p.folk.has(who) else front(who)
static func front(who: String) -> String: return "cv_%s_door%d" % [WHO[who].id, CvTown.INFO[WHO[who].id].doors[0]]


static func got() -> Array:
	var l: Array = []
	for who: String in WHO:
		if has("ok", who): l.append("%s: it doesn't count. I got around \"%s\"." % [WHO[who].where, WHO[who].word])
		elif has("asked", who): l.append("%s: %s" % [WHO[who].where, WHO[who].print])
	return l


# ================================================================ the corner

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or p.things.has("sd_stand"): return
	p.put("sd_stand", AT[0], AT[1], 0, {"open": 1 if Sides.at(SIDE.id) == Sides.DONE else 0}, {"id": "sd_stand", "name": "A lemonade stand", "reach": 1.7})


static func verb(id: String) -> String: return "" if id != "sd_stand" else "Have a cup" if Sides.at(SIDE.id) == Sides.DONE else "Look under the table"
static func wants(id: String) -> bool: return id == "sd_stand" and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	if id != "sd_stand": return false
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(CUPS[k % CUPS.size()])
	elif Sides.at(SIDE.id) != Sides.ON:
		await g.talk([[KID, "We're closed."], ["Norb", "Who said that?"], [KID, "Me. I'm under here."], ["Norb", "Who closed you?"], [KID, "A man. He had a clipboard. He said I need a permit."], ["Norb", "For lemonade? What did it DO?"], [KID, "He said it's fifty cents, so it's commerce."], ["Norb", "..."],
			[KID, "I don't know where permits are."], ["Norb", "I do. They keep them all in one building. I've been waiting years for a reason to go IN there."]])
		Sides.begin(g, SIDE.id)
	elif count("ok") < WHO.size():
		await g.talk([[KID, "Did you get it?"], ["Norb", "I'm on it. It's bigger than I thought. There's three of them."], [KID, "Three permits?"], ["Norb", "Three buildings."]] if int(sub().get("k", 0)) % 2 == 0 else [[KID, "I'm still under here."], ["Norb", "Good. Stay low."]])
		sub()["k"] = int(sub().get("k", 0)) + 1
	else: await _open(s)
	return true


# ================================================================ the three windows

static func first(s: Story, id: String) -> bool:
	var who := id.trim_prefix("@")
	if not id.begins_with("@") or not WHO.has(who) or not Sides.on(SIDE.id) or has("ok", who): return false
	var g := s.g
	var q: Dictionary = WHO[who]
	if not has("asked", who):
		if not sub().has("asked"): sub()["asked"] = {}
		sub().asked[who] = 1
		await g.talk(q.ask)
		if count("asked") == WHO.size(): await g.talk(AROUND)
		Sides.found(g, SIDE.id, "%s: \"%s\"." % [q.form, q.word])
		return true
	if count("asked") < WHO.size(): return false # there's nothing to be done yet, so they talk about something else
	g.lock()
	await g.talk([["Norb", "About %s. %s" % [q.form, q.print]]])
	var i := await g.ask(q.can + ["Never mind"])
	g.hush()
	g.loose()
	if i == q.can.size(): return true
	if i != q.right:
		await g.talk([["Norb", "%s." % (q.can[i] as String).trim_suffix(".")], [who, q.no[i]]])
		return true
	await g.talk(q.yes)
	Sound.play("thud", -4.0)
	if not sub().has("ok"): sub()["ok"] = {}
	sub().ok[who] = 1
	if count("ok") == 1: await g.talk([["Norb", "(That's one. But a man with a clipboard's going to ask all three. It only takes one of them to shut it.)"]])
	Sides.found(g, SIDE.id, "%s says it doesn't count. %d of 3." % [q.where, count("ok")])
	return true


static func _open(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[KID, "Did you get the permit?"], ["Norb", "No. I got something better. I got three separate buildings to say you don't need one."], ["Norb", "You're going to want a chair. ONE chair. And a jar. And it's free."], [KID, "How do I make money if it's free?"], ["Norb", "You put the jar next to it, and you look eight."]])
	g.ui.fade(1.0, 0.5)
	await g.wait(0.7)
	g.place.remove("sd_stand")
	Sides.put(SIDE.id, Sides.DONE) # so that it's the open one
	people(g.place)
	Sides.put(SIDE.id, Sides.ON)
	g.ui.fade(0.0, 0.7)
	await g.wait(0.8)
	await g.talk([["Norb", "Is there lemon in this?"], [KID, "There's A lemon. I showed it the water."], [KID, "Is it good?"]])
	g.lock()
	var i := await g.ask(TELL)
	g.hush()
	g.loose()
	sub()["said"] = i
	await g.talk(TOLD[i])
	await _back(s)
	await g.talk([[KID, "Why'd you help me?"], ["Norb", "I had a stand when I was eight. Same corner. It was for information."], [KID, "Did anybody come?"], ["Norb", "Mother did. Twice. The second time she wore a different hat."], ["Norb", "..."], [KID, "I'd have come."], ["Norb", "You weren't born."], [KID, "I'd have come late."]])
	g.loose()
	sub()["k"] = 0
	Purse.earn(g, 11, "His cut. It's all in dimes, and there's a button.")
	Sides.finish(g, SIDE.id)


## And here's the man with the clipboard again, with everybody else on the same corner at the same time.
static func _back(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	var at: Vector3 = p.things.sd_stand.at
	var spots := {MAN: [3.1, 1.9], "Roberta": [-2.3, 1.2], "Nurse Ginny": [-1.2, 2.5], "Virgil": [1.7, 2.6]}
	var came := func(k: String) -> void:
		if p.folk.has(k): return
		var q := p.nearest_free(at + Vector3(spots[k][0], 0, spots[k][1]))
		g.face(p.person(k, q.x, q.z, 180), p.things.sd_stand.node)
	await g.talk([[KID, "Mister. He's back."]])
	came.call(MAN)
	if p.folk.has(MAN): g.face(g.norb, p.folk[MAN])
	g.cam(at + Vector3(0.4, 0.3, 1.4), 8.0)
	Sound.play("tick", -4.0)
	await g.talk([[MAN, "That's a stand."], ["Norb", "It's furniture. Ask City Hall."], [MAN, "That's a sale."], ["Norb", "It's a jar. Ask the hospital."], [MAN, "Hm."], [MAN, "Then I'll just watch. If I see two people waiting, it's a bus stop, and I shut it."]])
	for k: String in ["Roberta", "Nurse Ginny", "Virgil"]: came.call(k)
	Sound.play("steps", -6.0)
	await g.talk([["Virgil", "Is this the place where nobody's waiting?"], ["Nurse Ginny", "I got off early."], ["Roberta", "I'm on my lunch. I've never HAD one." if G.hour < 17.0 else "I came right from work. I didn't even straighten the pens."], ["Norb", "(All at once.)"], ["Norb", "Nobody stand STILL!"]])
	var n := await g.play(Moving.new())
	await g.talk([[MAN, "..."], [MAN, "Nobody's standing. Nobody's paid."], [MAN, "And I've never seen so many people not wait."] if n > 0.55 else [MAN, "And whatever THAT was, there's no form for it."], ["Norb", "So it ISN'T anything."], [MAN, "Then what IS it?"], [KID, "It's lemonade."],
		[MAN, "..."], [MAN, "Is anybody using that chair?"], ["Norb", "You'd have to sit."], [MAN, "I haven't since 1998."]])
	if p.folk.has(MAN):
		p.folk[MAN].position = at + Vector3(0.1, 0, 0.98)
		p.folk[MAN].turn(PI, true)
		p.folk[MAN].pose = "sit"
	Sound.play("creak")
	await g.wait(0.9)
	await g.talk([[MAN, "It's got a seed in it."], [KID, "That's how you know."], [MAN, "..."], [MAN, "I shut four of these last week."], ["Norb", "You could go and OPEN them."], [MAN, "There's no form for that."], ["Norb", "I know."]])
	await g.ui.fade(1.0, 0.5)
	for k: String in spots: p.drop(k)
	g.cam_back()
	g.ui.fade(0.0, 0.6)
	await g.wait(0.4)
	g.loose()


# ================================================================ nobody's waiting

class Moving extends Mini:
	## Four people, and they all slow down. If two of them are standing still at once, that's a bus stop. Say something to whoever's stopping.
	const WHO_ := [["Roberta", "8a5a3a", "4a4448"], ["Nurse Ginny", "5a9a9a", "b86a3a"], ["Virgil", "8a3a34", "c8c4bc"], ["A Jogger", "e87a4a", "3a2a20"]] # left, up, right, down
	const AT_ := [Vector2(170, 236), Vector2(440, 128), Vector2(700, 236), Vector2(440, 352)]
	const SAID := ["Is that a bird?", "You left the stove on.", "Walk in a circle.", "Somebody's calling you. Over there.", "Stroll. STROLL.", "Look for a dime.", "There's a very good leaf.", "Pace. Like a detective.", "Go and read that pole.", "You're a clock. Go around."]
	const SOON := ["I'm going.", "I'm walking!", "Give me a minute.", "Already ON it."]
	const LONG := 27.0
	var go := [1.0, 0.85, 0.7, 0.55] # how much walking's left in each of them
	var turn := [0.0, 1.5, 3.0, 4.5] # how far round their own small circle they are
	var eye := 0.0 # how sure he is that it's a bus stop
	var marks := 0
	var shut := 0.0
	var says := ["", "", "", ""]
	var at_ := [0.0, 0.0, 0.0, 0.0] # how long that stays up
	var wait_ := 0.0
	var n := 0
	var ease := 1.0

	func helped() -> void: ease = 0.68
	func begin() -> void:
		if Settings.easy: ease = 0.75

	func still() -> int: return go.filter(func(k: float) -> bool: return k <= 0.0).size()

	func step(dt: float) -> void:
		if ended: return
		wait_ = maxf(0.0, wait_ - dt)
		shut = maxf(0.0, shut - dt)
		for i in 4:
			at_[i] = maxf(0.0, at_[i] - dt)
			go[i] = maxf(0.0, go[i] - dt * ease * lerpf(0.2, 0.31, clampf(tt / LONG, 0, 1)) * [1.0, 1.12, 0.9, 1.2][i])
			turn[i] += dt * (1.2 + go[i] * 2.4) * (1.0 if go[i] > 0.0 else 0.0)
		tt += dt
		if still() >= 2 and shut <= 0.0: eye += dt * 0.95 * ease
		else: eye = maxf(0.0, eye - dt * 0.6)
		if eye >= 1.0:
			eye = 0.0
			marks += 1
			shut = 1.6
			for i in 4: go[i] = maxf(go[i], 0.6) # they've all seen him write
			Sound.play("bonk", -5.0)
		if tt >= LONG: end(clampf(1.0 - marks * 0.22, 0.12, 1.0), 0.4)

	var tt := 0.0

	func nudge(i: int) -> void:
		if ended or wait_ > 0.0: return
		var soon: bool = go[i] > 0.72
		says[i] = SOON[i] if soon else SAID[n % SAID.size()]
		at_[i] = 1.3
		wait_ = 0.5 if soon else 0.2
		if soon: return
		n += 1
		go[i] = 1.0
		Sound.play("tick", -8.0)

	func auto() -> void:
		if t > 3.0: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e.is_action_pressed("g_left"): nudge(0)
		elif e.is_action_pressed("g_up"): nudge(1)
		elif e.is_action_pressed("g_right"): nudge(2)
		elif e.is_action_pressed("g_down"): nudge(3)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			var m := mouse_at(e) - area.position
			var l := range(4)
			l.sort_custom(func(x: int, y: int) -> bool: return m.distance_to(AT_[x]) < m.distance_to(AT_[y]))
			nudge(l[0])
		else: return
		get_viewport().set_input_as_handled()

	var square: Scenery
	var folk: Array[Person] = []

	func _square() -> void:
		square = Scenery.new(self, Vector2(832, 346), 0, {"tilt": 60.0})
		square.ground(Looker.ground(Color("7fa562")), 6, 2.0)
		square.m.box(square.floor_at(416, 176) + Vector3(0, 0.02, 0), Vector3(12, 0.05, 2.8), Looker.ground(Color("b8b4a8"), 0.7), 13)
		for q: Array in [[60, 60], [250, 30], [610, 40], [80, 330], [580, 344], [770, 322]]: square.prop("bush", q[0], q[1], {}, q[0], 0.9)
		var at := square.floor_at(416, 176) # the table, and somebody behind it
		square.m.box(at + Vector3(0, 0.5, 0), Vector3(1.6, 0.8, 0.5), Color("f4f0e4"))
		for i in 8: square.m.box(at + Vector3(-0.8 + i * 0.22 + 0.03, 0.88, 0), Vector3(0.22, 0.05, 0.66), Color("f0d860") if i % 2 == 0 else Color("f4f0e4")).box(at + Vector3(-0.77 + i * 0.22, 0.72, 0.31), Vector3(0.22, 0.32, 0.03), Color("f0d860") if i % 2 == 0 else Color("f4f0e4"))
		square.m.cyl(at + Vector3(-0.4, 0.9, 0), 0.13, 0.15, 0.32, Color("f8ec90"), 0, 0.1).cyl(at + Vector3(0.3, 0.9, 0), 0.07, 0.08, 0.16, Color("c8dce0"), 0, 0.1)
		square.person(KID, 416, 160, 0.0, 1.2)
		for i in 4: folk.append(square.person(WHO_[i][0], AT_[i].x, AT_[i].y, 0.0, 1.25))

	func _draw() -> void:
		frame("NOBODY'S WAITING", "Left, up, right, down: keep them walking. Two standing still is a bus stop")
		var a := area.position
		if square == null: _square()
		for i in 4:
			var on: bool = go[i] > 0.0
			var at: Vector2 = AT_[i] - Vector2(24, 62) + Vector2(cos(turn[i]) * 44.0, sin(turn[i]) * 24.0)
			var way: float = Vector2(-sin(turn[i]) * 44.0, cos(turn[i]) * 24.0).angle() if on else (AT_[1] + Vector2(0, 108) - Vector2(24, 62) - at).angle()
			folk[i].position = square.floor_at(at.x, at.y + 22) + Vector3(0, Scenery.HIGH, 0)
			folk[i].rotation_degrees.y = 90.0 - rad_to_deg(way)
			folk[i].speed = 1.4 if on else 0.0
		square.again()
		square.show(self, a + Vector2(24, 62))
		for i in 4:
			var stop: bool = go[i] <= 0.0
			var mid: Vector2 = a + AT_[i]
			draw_arc(mid, 50, 0, TAU, 40, Color(0, 0, 0, 0.1), 3)
			draw_arc(mid, 60, -PI / 2, -PI / 2 + TAU * go[i], 40, UI.GREEN.lerp(Color("ff5a3a"), 1.0 - go[i]) if not stop else Color("ff5a3a"), 6)
			if stop: draw_arc(mid, 60, 0, TAU, 40, Color("ff5a3a", 0.4 + 0.4 * sin(t * 12.0)), 6)
			var name_: String = says[i] if at_[i] > 0.0 else "..." if stop else ""
			if name_ != "":
				var w := Kit.bold.get_string_size(name_, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
				var y := -76 if i != 1 else 76
				if i == 1: y = -46
				var x := clampf(mid.x - a.x - w / 2, 36, 846 - w)
				draw_rect(Rect2(a.x + x - 8, mid.y + y - 18, w + 16, 26), Color("fffdf4"))
				text(Vector2(a.x + x, mid.y + y + 1), name_, 18, Color("2a2420"), Kit.bold)
		var him := a + Vector2(806, 104) # and him, in the corner
		draw_rect(Rect2(him + Vector2(-46, -40), Vector2(92, 112)), Color("c8c0a0"))
		Dolls.bust(self, LOOKS[MAN], him + Vector2(0, -2), 20.0, {"face": -0.4, "clip": Rect2(him + Vector2(-46, -40), Vector2(92, 112))})
		draw_rect(Rect2(him + Vector2(-26, 30), Vector2(52, 38)), Color("9a7048"))
		draw_rect(Rect2(him + Vector2(-21, 35), Vector2(42, 30)), Color("fbf8ee"))
		for i in mini(marks, 4): draw_line(him + Vector2(-15 + i * 9, 40), him + Vector2(-15 + i * 9, 58), Color("a83a34"), 3)
		draw_rect(Rect2(a + Vector2(24, 418), Vector2(832, 60)), Color("1c1f20"))
		if shut > 0.0: text(a + Vector2(44, 456), "\"That's two. I'm writing that down.\"" if marks < 3 else "\"That's two. ...I've run out of page.\"", 26, Color("ffb08a"), Kit.hand)
		else:
			text(a + Vector2(44, 456), "How much it looks like a bus stop", 18, UI.TEXT, Kit.bold)
			draw_rect(Rect2(a + Vector2(350, 440), Vector2(484, 18)), Color("0e1112"))
			draw_rect(Rect2(a + Vector2(350, 440), Vector2(484 * eye, 18)), Color("ffe08a").lerp(Color("ff5a3a"), eye))


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "sd_stand": return false
	var open := int(o.get("open", 0)) == 1
	m.size = Vector3(1.5, 1.0, 0.7)
	var wood := Color("c09a68")
	var cloth := Color("f0d860")
	m.box(Vector3(0, 0.72, 0), Vector3(1.5, 0.06, 0.66), wood)
	for x: float in [-0.68, 0.68]:
		for z: float in [-0.26, 0.26]: m.box(Vector3(x, 0.35, z), Vector3(0.06, 0.7, 0.06), wood.darkened(0.2))
	for i in 6: m.box(Vector3(-0.625 + i * 0.25, 0.42, 0.335), Vector3(0.25, 0.56, 0.02), cloth if i % 2 == 0 else Color("f4f0e4")) # and somebody behind it
	m.box(Vector3(0, 0.765, 0), Vector3(1.52, 0.02, 0.68), Color("f4f0e4"))
	if not open:
		m.box(Vector3(0, 0.5, 0.36), Vector3(1.0, 0.3, 0.02), Color("d8c8a0"))
		m.say(Vector3(0, 0.49, 0.375), Vector3.ZERO, "CLOSED", 0.2, Color("a03028"))
		m.cyl(Vector3(0.4, 0.78, 0.0), 0.05, 0.06, 0.13, Color("d84a3a"))
		return true
	for x: float in [-0.7, 0.7]: m.box(Vector3(x, 1.2, -0.28), Vector3(0.04, 0.9, 0.04), wood.darkened(0.1))
	m.box(Vector3(0, 1.52, -0.28), Vector3(1.5, 0.34, 0.03), Color("f4f0e4"))
	m.say(Vector3(0, 1.51, -0.26), Vector3.ZERO, "LEMONADE", 0.23, Color("c8901a"))
	m.cyl(Vector3(-0.42, 0.78, 0), 0.1, 0.09, 0.27, Color("f2e070"), 0, 0.1, 9) # the pitcher
	m.cyl(Vector3(0.12, 0.78, 0.05), 0.08, 0.08, 0.17, Color("c8dce0"), 0, 0.0, 9) # the jar
	m.cyl(Vector3(0.12, 0.785, 0.05), 0.083, 0.083, 0.05, Color("b8b0a0"), 0, 0.0, 9)
	for i in 3: m.cyl(Vector3(0.38 + i * 0.12, 0.78, -0.05 + (i % 2) * 0.12), 0.035, 0.045, 0.1, Color("d84a3a"), 0, 0.0, 7)
	m.box(Vector3(0.1, 0.4, 0.95), Vector3(0.4, 0.05, 0.4), Color("5a8ab0")) # the one chair
	m.box(Vector3(0.1, 0.68, 1.14), Vector3(0.4, 0.5, 0.04), Color("5a8ab0"))
	for x: float in [-0.06, 0.26]:
		for z: float in [0.79, 1.11]: m.box(Vector3(x, 0.2, z), Vector3(0.04, 0.4, 0.04), Color("48708e"))
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the stand, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	if not can(g.place):
		if Streets.STAGE >= 3: bad.call("one of the three buildings isn't there, or there's no room for it")
		print("ROBOT the stand has to wait for the city")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	await s.use("sd_stand")
	if not Sides.on(SIDE.id): bad.call("he can't take it on")
	await s.use("sd_stand")
	for who: String in WHO:
		Sides.nip(g, g.place.spots["cv_%s_in" % WHO[who].id])
		if not g.place.things.has(front(who)): bad.call("there's no front to %s" % WHO[who].where)
		if not g.place.folk.has(who): return bad.call("%s isn't in at eleven in the morning" % who)
		if note().at != "@" + who: bad.call("the arrow isn't on %s" % who)
		await s.use("@" + who)
		if not has("asked", who): bad.call("%s doesn't want to know" % who)
	for who: String in ["Virgil", "Roberta", "Nurse Ginny"]: # any order will do
		Sides.nip(g, g.place.spots["cv_%s_in" % WHO[who].id])
		var had := {}
		for i in 60:
			if has("ok", who): break
			await s.use("@" + who)
			had[i] = 1
		if not has("ok", who): bad.call("%s can't be talked around" % who)
		await s.use("@" + who) # and then it's what it always was
		for t: String in WHO[who].no: if t != "": await g.say(who, t)
	g.hush()
	if note().at != "sd_stand" or got().size() != 3: bad.call("he isn't sent back")
	await s.use("sd_stand")
	if Sides.at(SIDE.id) != Sides.DONE or not g.place.things.has("sd_stand"): bad.call("it isn't over")
	for i in CUPS.size() + 1: await s.use("sd_stand")
	for l: Array in TOLD: await g.talk(l)
	if g.busy != 0: bad.call("he's stuck")
	for k: String in [MAN, "Roberta", "Virgil"]: if g.place.folk.has(k) and g.place.folk[k].position.distance_to(Vector3(AT[0], 0, AT[1])) < 8.0: bad.call(k + " never left")
	for how in 3: # somebody a bit slow, nobody at all, and somebody who only presses one
		var m := Moving.new()
		m.begin()
		var since := 0.0
		while m.tt < Moving.LONG - 0.1:
			since += 0.02
			var l := range(4)
			l.sort_custom(func(x: int, y: int) -> bool: return m.go[x] < m.go[y])
			if how != 1 and since > 0.65 and (how == 2 or m.go[l[0]] < 0.6):
				m.nudge(l[0] if how == 0 else 0)
				since = 0.0
			m.step(0.02)
		print("ROBOT marks ", m.marks)
		if how == 0 and m.marks > 0 or how > 0 and m.marks < 4: bad.call("he writes down %d" % m.marks)
		m.free()
	print("ROBOT three forms, and a chair")
	G.extra.erase("sides")

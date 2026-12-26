class_name SdEcho
extends RefCounted
## Who's Asking? Up in the northeast there's a scenic echo, with signs. It says what he says, and then it asks him something. Three signs, three
## counts, three circles on his map, and they cross at one house. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_echo"): s (which signs he's counted at, a bit each), met (he's been in there), k (looks since).

const SIDE := {"id": "sd_echo", "n": 1.8, "title": "Who's Asking?", "sticker": "broadcast",
	"lead": "I shouted at a scenic echo. \"WHO'S THERE?\" And it said, \"WHO'S ASKING?\" That's not how those work.",
	"truth": "The echo's a TOWN JOB. It comes with dental. And there's another one behind it, farther out, and nobody's paying that one."}
const ECHO := "The Echo"
const HER := "Harriet"
const NAMES := {ECHO: "b8d8e8"}
const FACTS := ["Bats steer by shouting and listening. So does my mother.", "The longest echo ever measured went on for over a minute. They were in an oil tank. Nobody's explained WHY they were in an oil tank.",
	"If you count from the lightning to the thunder, and you divide by five, that's the miles. If you can't count that high, stay there."]
## Where the signs are, and what's on each of them.
const SIGNS := [[172.4, -41.9], [241.8, 14.1], [301.9, -41.9]]
const STREET := ["Butter Street, by Ladle Lane", "Waffle Street, by Colander Lane", "Butter Street, by Grater Lane"]
const HOUSE := Vector2(315.0, -1.0) # Harriet's. All three circles go through it
const LOCAL := Vector2(0.62, 2.9) # the horn, from the corner of her front room
const HOURS := [8.0, 21.0]
## At each of them, after the first hello: [what he can shout, what comes back]
const TRY := [
	[["MARCO!", [[ECHO, "MARCO!"], [ECHO, "..."], [ECHO, "...POLO."], ["Norb", "(It couldn't help itself.)"]]],
		["WHO'S THERE?", [[ECHO, "WHO'S ASKING?"], ["Norb", "..."], ["Norb", "(That's not what I said.)"]]],
		["I KNOW YOU'RE UP THERE!", [[ECHO, "I KNOW YOU'RE UP THERE!"], [ECHO, "..."], [ECHO, "UP WHERE?"], ["Norb", "(It's trying to find out what I know.)"]]]],
	[["ACHOO!", [[ECHO, "BLESS YOU!"], ["Norb", "Thank you!"], ["Norb", "..."], ["Norb", "(It said it before I'd finished.)"]]],
		["KNOCK KNOCK!", [[ECHO, "KNOCK KNOCK!"], [ECHO, "..."], [ECHO, "OH, FOR... WHO'S THERE?"], ["Norb", "(I haven't got one. I never thought I'd get this far.)"]]],
		["TWO PLUS TWO!", [[ECHO, "TWO PLUS TWO!"], [ECHO, "..."], [ECHO, "...FOUR."], ["Norb", "(It's had SCHOOLING.)"]]]],
	[["ARE YOU REAL?", [[ECHO, "ARE YOU REAL?"], ["Norb", "I asked you FIRST!"], [ECHO, "I ASKED YOU FIRST!"], ["Norb", "(It's good.)"]]],
		["IS THIS A RECORDING?", [[ECHO, "IS THIS A RECORDING?"], [ECHO, "..."], [ECHO, "I wish."], ["Norb", "(It wishes.)"]]],
		["BRAD'S A GENIUS!", [[ECHO, "BRAD'S A..."], [ECHO, "REALLY?"], ["Norb", "No! I was TESTING you!"], [ECHO, "OH, GOOD."]]]],
]
## What else can be heard, once the count's right. None of it's anything an echo would have.
const CLUE := [["Norb", "(There's something else, in behind it. A sort of slop, slop, slop. It's got a BRUSH in it.)"], ["Norb", "(There's a crunch in it. That's celery. Echoes don't have lunch.)"], ["Norb", "(There's a telephone ringing. In the echo.)"]]
const RANG := [[ECHO, "I CAN'T TALK, MARJORIE. I'M AT WORK."], ["Norb", "..."], ["Norb", "(It's got a job.)"]]
const FOUND := ["Butter Street, by Ladle Lane: FAR. And there was a brush going, slop, slop.", "Waffle Street, by Colander Lane: nearer. It was having celery.", "Butter Street, by Grater Lane: CLOSE. It had a phone call. It said it was at work."]
const AFTER := [["HELLO!", "HELLO!", "(...hello...)", "That's ALL of them."], ["NICE DAY!", "NICE DAY!", "(...is it...)", "I'm not going to answer that."], ["HOW'S THE WALL?", "STILL WET!", "(...wet...)", "It's got an INTEREST in it."]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func heard(i: int) -> bool: return int(sub().get("s", 0)) & (1 << i) != 0
static func many() -> int: return range(SIGNS.size()).filter(heard).size()
static func open_() -> bool: return G.hour >= HOURS[0] and G.hour < HOURS[1]
static func away(i: int) -> float: return Vector2(SIGNS[i][0], SIGNS[i][1]).distance_to(HOUSE)
static func late(i: int) -> float: return 1.5 + away(i) / 48.0 # seconds there and back
static func paces(i: int) -> int: return int(roundf(away(i) / 0.75))


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.get_meta("hs_homes", {}).has("paint") and SIGNS.all(func(q: Array) -> bool: return p.nearest_free(Vector3(q[0], 0, q[1])).distance_to(Vector3(q[0], 0, q[1])) < 1.2)


static func _near() -> int:
	var l := range(SIGNS.size()).filter(func(i: int) -> bool: return not heard(i))
	if l.is_empty(): return -1
	if Game.me.norb == null or Game.me.place == null or Game.me.place.key != "pudding": return l[0]
	var at := Vector2(Game.me.norb.position.x, Game.me.norb.position.z)
	l.sort_custom(func(a: int, b: int) -> bool: return at.distance_to(Vector2(SIGNS[a][0], SIGNS[a][1])) < at.distance_to(Vector2(SIGNS[b][0], SIGNS[b][1])))
	return l[0]


static func note() -> Dictionary:
	var i := _near()
	if i < 0: return {"hint": "Three signs, three circles, and they cross at ONE house. It's on my map. Waffle Street, just past Grater Lane, on the north side."}
	return {"hint": "If I count how late it is, I know how FAR it is. There's a sign at %s. (%d of 3.%s)" % [STREET[i], many(), "" if open_() else " The echo's hours are 8 to 9."], "at": "sd_ec_%d" % i}


static func got() -> Array:
	var l: Array = ["It's supposed to say what I said. That one asked a question."]
	if not open_() or sub().has("shut"): l.append("It's got hours. They're on the sign. What does an echo do at night?")
	for i in SIGNS.size(): if heard(i): l.append(FOUND[i])
	if sub().has("met"): l.append("It's Harriet, on Waffle Street. She's got a horn, and a contract. I owe her a shift.")
	return l


## The circles, on his map. Only as much of each as there's town for.
static func sketch(a: Atlas) -> void:
	if Sides.at(SIDE.id) < Sides.ON: return
	for i in SIGNS.size():
		var at := Vector2(SIGNS[i][0], SIGNS[i][1])
		if heard(i):
			var bit := PackedVector2Array()
			for k in 97:
				var q := at + Vector2.from_angle(TAU * k / 96.0) * away(i)
				var on := q.x > -20.0 and q.x < 372.0 and q.y > -64.0 and q.y < 110.0
				if on: bit.append(a.spot(q.x, q.y))
				if (not on or k == 96) and bit.size() > 1: a.sheet.draw_polyline(bit, Color("d8503a", 0.8), 5.0, true)
				if not on: bit.clear()
		a.sheet.draw_circle(a.spot(at.x, at.y), 9, Color("3a2a14"))
		a.sheet.draw_circle(a.spot(at.x, at.y), 6, Color("d8503a") if heard(i) else Color("e8e0cc"))


static func frame() -> Vector3: return Vector3(275, 0, 3.4) if many() == SIGNS.size() else Vector3.ZERO


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or p.things.has("sd_ec_0") or not can(p): return
	for i in SIGNS.size(): p.put("sd_ec_sign", SIGNS[i][0], SIGNS[i][1], 0, {"n": i + 1}, {"id": "sd_ec_%d" % i, "name": "Scenic echo, number %d" % (i + 1), "reach": 1.6})
	var r := HsHomes.at_home(p, "paint")
	p.put("sd_ec_horn", r.x + LOCAL.x, r.z + LOCAL.y, 0, {}, {"id": "sd_ec_horn", "name": "A big brass horn", "reach": 1.5})


static func verb(id: String) -> String: return "Use it" if id == "sd_ec_horn" and many() == 3 else "Look at it" if id == "sd_ec_horn" else "Shout" if id.begins_with("sd_ec_") else ""
static func wants(id: String) -> bool:
	if id == "sd_ec_horn" or id == "@" + HER: return Sides.on(SIDE.id) and many() == 3
	if not id.begins_with("sd_ec_"): return false
	return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and not heard(int(id.right(1)))


## She's got something else to say, once he's worked it out.
static func first(s: Story, id: String) -> bool:
	if id != "@" + HER or not Sides.on(SIDE.id) or many() < 3 or s.g.place.key != "pudding" or not s.g.place.folk.has(HER): return false
	await _home(s)
	return true


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_ec_"): return false
	var g := s.g
	if id == "sd_ec_horn":
		if Sides.on(SIDE.id) and many() == 3 and g.place.folk.has(HER): await _home(s)
		elif Sides.at(SIDE.id) == Sides.DONE: g.bark(Fresh.of(["HELLO! ...Nobody's asked. I just like the feel of it.", "She's let me have Sundays. I'm the relief.", "There's a note on it. \"NORBERT. NO FACTS.\""]))
		else: g.bark("It's a big brass horn, and it's pointing out of the window. She says it came with the house.")
		return true
	var i := int(id.right(1))
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		var l: Array = AFTER[k % AFTER.size()]
		if open_(): await s._case_talk([["Norb", l[0]], [ECHO, l[1]], ["...", l[2]], ["Norb", l[3]]])
		else: await s._case_talk([["Norb", "HELLO!"], ["Norb", "..."], ["...", "(...hello...)"], ["Norb", "She's gone home. She went home at nine."]])
	elif heard(i): g.bark(Fresh.of(["%d steps. I've counted this one. I've got it on my map." % paces(i), "I've done this one. It'll think I'm lonely."]))
	elif not open_(): await _shut(s)
	else: await _count(s, i)
	return true


# ================================================================ the signs

static func _shut(s: Story) -> void:
	var g := s.g
	var new := Sides.at(SIDE.id) == Sides.WAITING
	sub()["shut"] = 1
	g.lock()
	await g.talk([["Norb", "HELLO!"], ["Norb", "..."], ["Norb", "Nothing. It says, \"ECHO HOURS: 8 TO 9.\""], ["Norb", "What kind of echo goes home?"]] if new else [["Norb", "HELLO!"], ["Norb", "..."], ["Norb", "It's gone home. I'll come back after eight."]])
	g.loose()
	if new: Sides.begin(g, SIDE.id)


static func _count(s: Story, i: int) -> void:
	var g := s.g
	var new := Sides.at(SIDE.id) == Sides.WAITING
	g.lock()
	g.norb.turn(PI * 0.5)
	if new:
		await g.talk([["Norb", "\"SCENIC ECHO. NUMBER %d OF 3. PLEASE SHOUT CLEARLY.\"" % (i + 1)], ["Norb", "...HELLO!"], [ECHO, "HELLO!"], ["Norb", "(It works.)"], ["Norb", "WHO'S THERE?"], [ECHO, "WHO'S ASKING?"], ["Norb", "..."], ["Norb", "(That's a very good question. That's what's WRONG with it.)"]])
		Sides.begin(g, SIDE.id)
		await g.talk([["Norb", "It takes a while to get there, and a while to get back. If I count how LATE it is, I know how far it is."], ["Norb", "One shout only gets me a circle. But there's THREE signs."]])
	else:
		await g.talk([["Norb", "HELLO!"], [ECHO, "HELLO!"], ["Norb", "(It's being good. Let's see how long.)"]])
		var l: Array = TRY[i]
		var k := await g.ask(l.map(func(q: Array) -> String: return q[0]))
		g.hush()
		await g.talk([["Norb", l[k][0]]] + l[k][1])
	var how := await g.play(Late.new({"n": i}))
	if how <= 0.0:
		await g.talk([["Norb", "I lost count. It knows I'm here now. That's all right. I know IT's there."]])
		g.loose()
		return
	await g.talk([CLUE[i]] + (RANG if i == 2 else []))
	sub()["s"] = int(sub().get("s", 0)) | (1 << i)
	g.loose()
	Sides.found(g, SIDE.id, ["%d steps. I've drawn a circle around the sign. It's on that circle somewhere." % paces(i), "%d steps. That's two circles, and they cross. One more, and it's got nowhere to hide." % paces(i), "%d steps. Three circles, and they all go through ONE house. I'm looking at my map." % paces(i)][many() - 1])


# ================================================================ whoever's asking

static func _home(s: Story) -> void:
	var g := s.g
	var p := g.place
	var r := HsHomes.at_home(p, "paint")
	var her: Person = p.folk[HER]
	g.lock()
	g.face(her, g.norb)
	g.face(g.norb, her)
	if not sub().has("met"):
		await g.talk([["Norb", "HELLO!"], [HER, "HELLO!"], [HER, "..."], ["Norb", "..."], ["Norb", "MARCO."], [HER, "..."], [HER, "Don't."], ["Norb", "Marco."], [HER, "..."], [HER, "...Polo. DRAT."]])
		await g.talk([["Norb", "You're the ECHO!"], [HER, "I'm on the clock, is what I am. Shut that door. There's a draft on my wall."], ["Norb", "There's supposed to be a HILL! It's supposed to bounce off something!"],
			[HER, "It's flat as a plate out there. They put the signs up first, in 1931. Then folks started asking for their nickel back."], ["Norb", "So the town HIRED one?"], [HER, "It's days, eight to nine. It comes with dental."],
			["Norb", "I KNEW it. I said somebody was answering."], [HER, "You did. You were right."], ["Norb", "..."], ["Norb", "Say that again."], [HER, "You were right."], ["Norb", "(It's even better the SECOND time.)"], ["Norb", "But you asked who was asking."],
			[HER, "I was up a ladder. Some days a person just wants to know."]])
		sub()["met"] = 1
		await g.talk([[HER, "Well, you've got a voice on you, and I've got four minutes till this coat dries in stripes. Get on that horn."], ["Norb", "What do I DO?"], [HER, "Say what they say. As long as they say it. And NOTHING else."], ["Norb", "...Nothing else?"], [HER, "No facts, Norbert."]])
	else: await g.talk([[HER, "There you are. It's going to dry in stripes. Get on that horn."]])
	var horn := Vector3(r.x + LOCAL.x, 0, r.z + LOCAL.y)
	g.norb.position = p.nearest_free(horn + Vector3(0.9, 0, 0.1))
	g.norb.turn(-PI * 0.5, true)
	her.turn(PI, true)
	g.cam(horn + Vector3(2.4, 0.4, 0.2), 7.0)
	await g.wait(0.4)
	var how := await g.play(Shift.new({}))
	if how <= 0.0:
		g.cam_back()
		await g.talk([[HER, "Where are you off to? There's people out there with nobody to agree with them."]])
		g.loose()
		return
	await g.talk([["Norb", "I had to say it. I had to say it in BRAD'S VOICE."], [HER, "That's the job."], [HER, "There. That's one coat. I'm taking my break. Stay on the horn."], ["Norb", "Where are you going?"], [HER, "Out. I've never heard it from the front."]])
	await g.ui.fade(1.0, 0.4)
	p.drop(HER)
	Sound.play("door", -6.0)
	await g.wait(0.8)
	g.ui.fade(0.0, 0.5)
	g.norb.pose = "bored"
	await g.wait(1.4)
	g.norb.pose = "stand"
	await g.talk([[HER, "HELLO!"], ["Norb", "HELLO!"], [HER, "NOT BAD!"], ["Norb", "NOT BAD!"], [HER, "IS IT DRY?"], ["Norb", "IS IT DRY?"], [HER, "NORBERT. THE WALL. IS IT DRY?"], ["Norb", "NORBERT. THE WALL. IS IT..."], ["Norb", "..."]])
	her = null
	g.norb.turn(PI)
	await g.wait(0.5)
	await g.talk([["Norb", "NO! IT'S STILL WET!"], [HER, "THANK YOU!"]])
	g.norb.turn(-PI * 0.5)
	await g.wait(1.0)
	await g.talk([["...", "(...still wet...)"], ["Norb", "..."], ["Norb", "That was very GOOD, Harriet!"], [HER, "THAT WASN'T ME!"], ["Norb", "Well, it wasn't ME!"], [HER, "..."], ["...", "(...wasn't me...)"], ["Norb", "..."], [HER, "NORBERT? I'M COMING IN."]])
	await g.ui.fade(1.0, 0.4)
	Sound.play("slam", -8.0)
	r.person(HER, 5.7, 2.4, 330)
	her = p.folk[HER]
	g.norb.position = p.nearest_free(Vector3(r.x + 4.6, 0, r.z + 3.4))
	g.face(her, g.norb)
	g.face(g.norb, her)
	g.cam_back()
	g.ui.fade(0.0, 0.4)
	await g.talk([["Norb", "Is there somebody who does weekends?"], [HER, "Lou does, from up the hill. He's always late."], ["Norb", "Was that Lou?"], [HER, "Lou's at the dentist."], ["Norb", "..."], [HER, "I'm shutting the window."]])
	Sides.finish(g, SIDE.id)
	g.loose()
	Purse.earn(g, 18, "From the town. \"ECHO, RELIEF, ONE SHIFT.\"")


# ================================================================ how late it is

class Late extends Mini:
	## He shouts, and it goes off over the roofs. He presses when it gets back, and not when he thinks it ought to.
	const NEAR := 0.42
	const EARLY := ["I stopped it before it got back. That's cheating, and I'd know.", "Too soon. I was leaning.", "I heard it coming. I didn't hear it arrive."]
	const SLOW := ["I was listening so hard, I forgot to stop.", "It's been and gone.", "Too late. I was admiring it."]
	var n := 0
	var due := 3.0
	var clock := -1.4 # it starts when he's got his breath
	var told := ""
	var told_t := 0.0
	var fails := 0
	var good := 0.0
	var room := NEAR

	func matters() -> int: return 1
	func helped() -> void: room = 0.7
	func begin() -> void:
		n = int(o.get("n", 0))
		due = SdEcho.late(n)
		if Settings.easy: room = 0.7

	func step(dt: float) -> void:
		if ended: return
		if good > 0.0:
			good += dt
			if good > 1.5 and is_inside_tree(): end(clampf(1.0 - fails * 0.15, 0.3, 1.0))
			return
		if told_t > 0.0:
			told_t -= dt
			if told_t <= 0.0: clock = -0.9
			return
		var was := clock
		clock += dt
		if was < 0.0 and clock >= 0.0: Sound.play("hoot", -6.0, 1.5)
		if was < due and clock >= due: Sound.play("hoot", -9.0, 1.4)
		if clock > due + room + 0.35: _miss(SLOW)

	func _miss(l: Array) -> void:
		told = l[fails % l.size()]
		fails += 1
		if fails >= 3: room = maxf(room, 0.7)
		told_t = 2.0
		Sound.play("bad", -8.0)

	func press() -> void:
		if clock < 0.35 or told_t > 0.0 or good > 0.0: return
		if absf(clock - due) <= room:
			good = 0.01
			Sound.play("good", -4.0)
			poof(area.position + Vector2(180, 280))
		else: _miss(EARLY if clock < due else SLOW)

	func auto() -> void:
		if clock >= due: press()

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2 and good <= 0.0: end(0.0)
		elif Mini.pressed(e): press()
		else: return
		get_viewport().set_input_as_handled()

	var plain: Scenery

	func _draw() -> void:
		frame("HOW LATE IS IT?", "%s when it gets back" % Controls.key("use") if good <= 0.0 else "")
		var a := area.position + Vector2(24, 62)
		if plain == null:
			plain = Scenery.new(self, Vector2(832, 346), 252, {"sky": Looker.sky(Color("a8cce0")), "night": Looker.dark()})
			plain.ground(Looker.ground(Color("7a9a5a")), 6, 0.3)
			plain.m.box(plain.floor_at(416, 286), Vector3(11.8, 0.03, 0.5), Looker.ground(Color("b8a888"), 0.6), 12)
			for i in 12: # and the far ones are smaller, because it's flat as a plate out there
				plain.put(Scenery.house(1.7, 1.15, Color("e8dcc4").darkened(0.05 * (i % 3)), [Color("8a5a4a"), Color("5a6a7a"), Color("7a6a4a"), Color("6a4a5a")][i % 4]), plain.floor_at(262 + i * 48.0, 262), 0, 0.42 * (1.0 - i * 0.045))
			for i in 3: plain.prop("tree", 30 + i * 60, 258, {}, i * 80.0, 0.7 - i * 0.12)
		plain.show(self, a)
		_norb(a + Vector2(110, 300))
		if clock > -0.2 and told_t <= 0.0:
			var k := clampf(clock / due, 0.0, 1.0)
			var far := 1.0 - absf(k * 2.0 - 1.0) # out, and back
			var px := int(lerpf(46.0, 15.0, far))
			var way := 200.0 + 580.0 * far * clampf(SdEcho.away(n) / 145.0, 0.45, 1.0)
			middle(a + Vector2(way, 176 - sin(far * PI * 0.5) * 60.0), "HELLO!", px, Color("22303a") if k < 0.5 else Color("b83a2a"), Kit.title)
			if good <= 0.0: middle(a + Vector2(416, 50), "%.1f" % clampf(clock, 0.0, 99.0), 40, Color("22303a"), Kit.pc)
		draw_rect(Rect2(a + Vector2(0, 356), Vector2(832, 60)), Color("1c1f20"))
		if good > 0.0: middle(a + Vector2(416, 394), "%.1f seconds. That's %d steps." % [due, SdEcho.paces(n)], 26, UI.GREEN, Kit.hand)
		elif told_t > 0.0: middle(a + Vector2(416, 394), told, 24, Color("ffb08a"), Kit.hand)
		else: middle(a + Vector2(416, 394), "One pudding. Two pudding..." if clock > 0.4 else "HELLO!" if clock > -0.2 else "Deep breath...", 24, UI.TEXT, Kit.hand)

	## From the side, with his hands up to his mouth.
	func _norb(c: Vector2) -> void:
		var up := clock > -0.2 and clock < 0.5
		Dolls.draw(self, "Norb", c + Vector2(0, 14), 1.05, {"face": 1.0, "turn": 40.0, "walk": 0.0, "gape": 1.0 if up else 0.0, "bend": Vector3(0.15 if up else 0.0, 0, 0), "left": c + Vector2(4, -88), "right": c + Vector2(32, -92)} if up else {"face": 1.0, "turn": 40.0, "walk": 0.0})


# ================================================================ a shift on the horn

class Shift extends Mini:
	## Somebody shouts, a word at a time. Then it's his turn: held for as long as they held it, let go in the gaps. And whatever he knows about it, he keeps to himself.
	## [who, [[word, seconds], ...], what he'd like to add, what they say if he does, what they say when he's got it right]
	const ALL := [
		["A man in shorts", [["HEL", 0.4], ["LO!", 0.9]], "", "", "\"It's a good one. It's better than the canyon.\""],
		["A lady with a map", [["YOO", 0.5], ["HOO!", 0.5], ["YOO", 0.5], ["HOO!", 0.9]], "", "", "\"She sounds just like me. Only braver.\""],
		["A man with a sandwich", [["BIRDS", 0.7], ["AREN'T", 0.45], ["DINO", 0.5], ["SAURS!", 0.8]], "WELL, ACTUALLY", "\"WELL, ACTUALLY, THEY'RE THE ONLY ONES LEFT!\"  \"...Honey, it's doing it again.\"", "\"See? Even the ECHO says so.\""],
		["Somebody on one knee", [["MARRY", 0.6], ["ME,", 0.5], ["BAR", 0.3], ["BARA!", 0.9]], "WELL, STATISTICALLY", "\"WELL, STATISTICALLY, HALF OF...\"  \"WHO SAID THAT?\"", "\"YES!\"  \"...Yes!\" (That one was for free.)"],
		["Brad", [["A", 0.25], ["LIENS", 0.55], ["AREN'T", 0.45], ["REAL,", 0.6], ["BRO!", 0.9]], "THAT'S A LIE, BRAD", "\"THAT'S A LIE, BRAD!\"  \"...How does it know my NAME, bro?\"", "\"BOOM. The whole HILL agrees with me, bro.\""],
	]
	const GAP := 0.34
	enum Now {THEM, ME, SAID}
	var n := 0
	var now := Now.THEM
	var clock := -1.0
	var on := false
	var full := 0.0 # how long he's held it where he should
	var spill := 0.0 # and where he shouldn't
	var fact := 0.0
	var won := false
	var says := ""
	var fails := 0
	var kind := 1.0

	func matters() -> int: return 1
	func helped() -> void: kind = 1.5
	func begin() -> void: if Settings.easy: kind = 1.5

	func words() -> Array: return ALL[n][1]
	func starts(i: int) -> float: return range(i).reduce(func(at: float, k: int) -> float: return at + float(words()[k][1]) + GAP, 0.0)
	func long() -> float: return starts(words().size()) - GAP
	func whole() -> float: return long() + (GAP + 1.1 if ALL[n][2] != "" else 0.0)
	func over_(at: float, slack := 0.0) -> int:
		for i in words().size(): if at >= starts(i) - slack and at <= starts(i) + float(words()[i][1]) + slack: return i
		return -1

	func hold() -> bool: return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended: return
		var was := clock
		clock += dt
		if now == Now.THEM:
			for i in words().size(): if was < starts(i) and clock >= starts(i): Sound.play("beep", -12.0, 0.8 + (i % 2) * 0.15)
			if clock > long() + 0.5: _turn()
		elif now == Now.ME:
			if not robot: on = hold() and clock > -0.75
			var i := over_(clock)
			if on and i >= 0: full += dt
			elif on and ALL[n][2] != "" and clock > long() + GAP: fact += dt
			elif on and over_(clock, 0.14 * kind) < 0: spill += dt
			if on and not _was_on: Sound.play("beep", -9.0, 0.55 + (maxi(i, 0) % 2) * 0.1)
			_was_on = on
			if fact > 0.16 * kind: _done(false, ALL[n][3])
			elif clock > whole() + 0.15: _judge()
		elif clock > (2.6 if says.length() < 60 else 3.4): _next()

	var _was_on := false

	func _turn() -> void:
		now = Now.ME
		clock = -0.8
		full = 0.0
		spill = 0.0
		fact = 0.0

	func _judge() -> void:
		var all: float = words().reduce(func(at: float, w: Array) -> float: return at + float(w[1]), 0.0)
		if full < all * 0.55 / kind: _done(false, ["\"...Is it broken?\"", "\"It mumbled.\"", "\"I think it's shy.\""][fails % 3])
		elif spill > all * 0.22 * kind: _done(false, ["\"It's all one word. It's like shouting at a cow.\"", "\"It didn't stop to breathe.\""][fails % 2])
		else: _done(true, ALL[n][4])

	func _done(right: bool, what: String) -> void:
		won = right
		says = what
		now = Now.SAID
		clock = 0.0
		if not right:
			fails += 1
			if fails >= 3: kind = maxf(kind, 1.5)
		Sound.play("good" if right else "bonk", -6.0)

	func _next() -> void:
		if won: n += 1
		if n >= ALL.size():
			n = ALL.size() - 1
			if is_inside_tree(): end(clampf(1.0 - fails * 0.12, 0.25, 1.0))
			return
		now = Now.THEM
		clock = -0.7
		says = ""

	func auto() -> void: on = now == Now.ME and over_(clock) >= 0

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif not e.is_action("g_use"): return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("ON THE HORN", "Hold %s for as long as they did. Let go in the gaps" % Controls.key("use") if n < 2 else "")
		var a := area.position + Vector2(24, 62)
		if out_ == null: _both()
		out_.show(self, a)
		_them(a + Vector2(96, 128))
		_shake()
		front.show(self, a + Vector2(0, 162))
		_line(a + Vector2(170, 58), now == Now.THEM, Color("22303a"))
		_line(a + Vector2(60, 238), now == Now.ME, Color("b83a2a"))
		draw_rect(Rect2(a + Vector2(0, 356), Vector2(832, 60)), Color("1c1f20"))
		middle(a + Vector2(416, 394), says if now == Now.SAID else "%s:" % ALL[n][0] if now == Now.THEM else "My turn." if ALL[n][2] == "" else "My turn. And NOTHING else.", 23, UI.TEXT if now != Now.SAID else UI.GREEN if won else Color("ffb08a"), Kit.hand)
		draw_rect(Rect2(a + Vector2(358, 320), Vector2(6 + 22 * ALL.size(), 24)), Color(0.05, 0.05, 0.06, 0.8))
		for i in ALL.size(): draw_circle(a + Vector2(372 + i * 22, 332), 6, Color("4a9a5a") if i < n or i == n and now == Now.SAID and won else Color("a8a090"))

	## The words, as long as they're held, and where it's got to.
	func _line(at: Vector2, live: bool, c: Color) -> void:
		var mine := c != Color("22303a")
		if not mine and now != Now.THEM and now != Now.ME: return
		var k := 114.0
		for i in words().size():
			var r := Rect2(at + Vector2(starts(i) * k, 0), Vector2(float(words()[i][1]) * k, 44))
			var gone := live and clock >= starts(i)
			draw_rect(r, Color("fdf8e8") if not mine else Color("fdf8e8", 0.9))
			if gone: draw_rect(Rect2(r.position, Vector2(clampf((clock - starts(i)) * k, 0, r.size.x), 44)), c.lightened(0.6) if not mine or on or clock > starts(i) + float(words()[i][1]) else Color("e8dcc4"))
			draw_rect(r, c, false, 2.0)
			middle(r.get_center() + Vector2(0, 8), words()[i][0], _px(words()[i][0], r.size.x - 6), c.darkened(0.45) if mine else c, Kit.bold)
		if mine and ALL[n][2] != "":
			var r := Rect2(at + Vector2((long() + GAP) * k, 0), Vector2(1.1 * k, 44))
			draw_rect(r, Color("f0e8a0", 0.55 + 0.25 * sin(t * 6.0)))
			for x in int(r.size.x / 12.0): draw_line(r.position + Vector2(x * 12, 0), r.position + Vector2(x * 12 + 6, 0), Color("8a7a2a"), 2.0)
			for x in int(r.size.x / 12.0): draw_line(r.position + Vector2(x * 12, 44), r.position + Vector2(x * 12 + 6, 44), Color("8a7a2a"), 2.0)
			var l: PackedStringArray = (ALL[n][2] as String).split(" ", true, 1)
			for i in l.size(): middle(r.get_center() + Vector2(0, 7 if l.size() == 1 else -3 + i * 19), l[i], _px(l[i], r.size.x - 6, 15), Color("6a5a1a"), Kit.bold)
			middle(r.get_center() + Vector2(0, 42), "(No.)", 18, Color("6a5a1a"), Kit.hand)
		if live and clock > -0.75:
			var x := clampf(clock, -0.75, whole()) * k
			draw_line(at + Vector2(x, -12), at + Vector2(x, 56), Color("22201c"), 4)
			draw_circle(at + Vector2(x, -14), 8, c if not mine or not on else Color("ffd23a"))

	func _px(w: String, wide: float, px := 24) -> int:
		while px > ceili(14.0 / Kit.grown(Kit.bold)) and Kit.bold.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > wide: px -= 1
		return px

	func _them(c: Vector2) -> void:
		var coat := [Color("d8763a"), Color("8a5ab0"), Color("4a8a5a"), Color("3a5a9a"), Color("1c1c20")][n] as Color
		var hair := [Color("e8e0cc"), Color("d8a03a"), Color("8a5a34"), Color("3a2a20"), Color("e0c070")][n] as Color
		var open_ := 1.0 if now == Now.THEM and over_(clock) >= 0 else 0.0
		Dolls.draw(self, "Brad" if n == 4 else Dolls.stranger(coat, Color("e4b898"), hair), c, 0.62, {"face": 1.0, "walk": 0.0, "gape": open_, "crouch": 0.9 if n == 3 else 0.0})
		if n == 3: Dolls.draw(self, Dolls.stranger(Color("e8e8f0"), Color("e4b898"), Color("a8482a")), c + Vector2(47, 0), 0.6, {"face": -1.0, "walk": 0.0})


	var out_: Scenery
	var front: Scenery # her front room, this side of the window
	var horn_: Node3D
	var shook := false

	func _both() -> void:
		out_ = Scenery.new(self, Vector2(832, 168), 112, {"sky": Looker.sky(Color("a8cce0")), "night": Looker.dark()})
		out_.ground(Looker.ground(Color("8aa86a")), 6, 0.3)
		out_.m.box(out_.floor_at(416, 142), Vector3(11.8, 0.03, 0.6), Looker.ground(Color("b8a888"), 0.6), 12)
		for i in 4: out_.put(Scenery.house(1.7, 1.15, Color("e8dcc4").darkened(0.06 * i), [Color("8a5a4a"), Color("5a6a7a"), Color("7a6a4a"), Color("6a4a5a")][i]), out_.floor_at(560 + i * 80, 116), 0, 0.5 - i * 0.05)
		out_.prop("tree", 30, 120, {}, 0, 0.6)
		front = Scenery.new(self, Vector2(832, 184), 172, {"dim": 0.9}).sheltered()
		front.wall(Color("dcd0b8"), 8, Color("8a6a50")).ground(Color("9a7450"), 1)
		front.m.box(front.wall_at(416, 6, 0.16), Vector3(11.8, 0.14, 0.34), Color("f8f4e8"))
		front.m.bar(front.floor_at(786, 178), front.floor_at(786, 178) + Vector3(0, 1.4, 0), 0.05, Color("6a4a30"), 1).cyl(front.floor_at(786, 178), 0.28, 0.2, 0.1, Color("6a4a30"), 1)
		var gold := Color("d8a83a")
		horn_ = front.put(Kit.show(Kit.Mesher.new().bar(Vector3(0.3, 0, 0), Vector3(-0.45, 0, 0), 0.08, gold, 0, 0, 14, 0.24).bar(Vector3(-0.45, 0, 0), Vector3(-1.05, 0, 0), 0.24, gold, 0, 0, 14, 0.52).bar(Vector3(-1.03, 0, 0), Vector3(-1.09, 0, 0), 0.56, Color("f0d080"), 0, 0, 14, 0.56).bar(Vector3(-1.08, 0, 0), Vector3(-1.1, 0, 0), 0.46, Color("6a4a1c"), 0, 0, 14, 0.46).done()), Vector3.ZERO, 32)
		shook = true

	func _shake() -> void:
		var loud := on and now == Now.ME
		if loud or shook:
			var by_ := Vector2(sin(t * 60.0), cos(t * 50.0)) * (2.0 if loud else 0.0)
			horn_.position = front.over(784 + by_.x, 72 + by_.y, 180) + Vector3(0, Scenery.HIGH, 0)
			front.again()
		shook = loud


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_ec_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_ec_sign":
			m.size = Vector3(1.5, 1.9, 0.4)
			for x: float in [-0.6, 0.6]: m.bar(Vector3(x, 0, 0), Vector3(x, 1.85, 0), 0.045, Color("6a4a30"))
			m.box(Vector3(0, 1.35, 0.05), Vector3(1.5, 0.9, 0.06), Color("3a5a44")).box(Vector3(0, 1.35, 0.075), Vector3(1.4, 0.8, 0.03), Color("4a7256"))
			m.say(Vector3(0, 1.62, 0.1), Vector3.ZERO, "SCENIC ECHO", 0.2, Color("fdf4d8"))
			m.say(Vector3(0, 1.4, 0.1), Vector3.ZERO, "No. %d OF 3" % int(o.get("n", 1)), 0.13, Color("f0d080"))
			m.say(Vector3(0, 1.23, 0.1), Vector3.ZERO, "PLEASE SHOUT CLEARLY", 0.1, Color("fdf4d8"))
			m.say(Vector3(0, 1.07, 0.1), Vector3.ZERO, "ECHO HOURS: 8 TO 9", 0.1, Color("fdf4d8"))
		"sd_ec_horn": # it points west, out of the window
			m.size = Vector3(0.7, 1.5, 0.7)
			for k in 3: m.bar(Vector3(0, 1.0, 0), Vector3(cos(TAU * k / 3.0) * 0.28, 0, sin(TAU * k / 3.0) * 0.28), 0.022, Color("6a4a30"))
			m.at(Vector3(0.28, 1.1, 0), Vector3(0, 0, 80)).cyl(Vector3.ZERO, 0.045, 0.09, 0.4, Color("d8a83a"), 0, 0, 12).cyl(Vector3(0, 0.4, 0), 0.09, 0.32, 0.36, Color("e0b44a"), 0, 0, 14).at()
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the echo, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 12.0
	g.set_hour(12.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("a sign won't go where it should")
		print("ROBOT nothing to shout at")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	var r := HsHomes.at_home(p, "paint")
	for q: Vector3 in SIGNS.map(func(k: Array) -> Vector3: return Vector3(k[0], 0, k[1] + 1.0)) + [Vector3(r.x + LOCAL.x + 1.0, 0, r.z + LOCAL.y)]:
		if p.path(g.norb.position, p.nearest_free(q)).is_empty(): bad.call("he can't get to %s" % q)
	if absf(HOUSE.x - r.x - 4.5) > 2.0 or absf(HOUSE.y - r.z - 3.0) > 2.0: bad.call("the circles cross somewhere else: she's at %d, %d" % [r.x, r.z])
	if p.folk.has(HER) and await first(s, "@" + HER): bad.call("she lets on before he's found anything out")
	await s.use("sd_ec_horn")
	G.hour = 23.0
	g.norb.position = p.nearest_free(Vector3(SIGNS[0][0], 0, SIGNS[0][1] + 1.2))
	await s.use("sd_ec_0")
	if not Sides.on(SIDE.id) or many() > 0: bad.call("it doesn't keep its hours")
	note()
	G.hour = 12.0
	G.follow = SIDE.id
	for i: int in [1, 0, 2]:
		if note().get("at", "") == "": bad.call("no arrow to a sign")
		g.norb.position = p.nearest_free(Vector3(SIGNS[i][0], 0, SIGNS[i][1] + 1.2))
		await s.use("sd_ec_%d" % i)
		await s.use("sd_ec_%d" % i)
	if many() != 3 or frame() == Vector3.ZERO: return bad.call("he can't count")
	Sides.nip(g, Vector3(r.x + 4.6, 0, r.z + 3.4))
	if not p.folk.has(HER): return bad.call("there's nobody in")
	await s.use("@" + HER)
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
	if not p.folk.has(HER) or g.busy != 0 or g.norb.pose != "stand": bad.call("he's stuck, or she's still outdoors")
	for i in 3: await s.use("sd_ec_0")
	await s.use("sd_ec_horn")
	for i in 3: # the count: at the right time, too soon, and never
		for how in 3:
			var m := Late.new({"n": i})
			m.robot = true
			m.begin()
			for k in 600:
				if how == 0 and m.clock >= m.due + 0.2 or how == 1 and m.clock >= 0.5: m.press()
				m.step(0.02)
			if (m.good > 0.0) != (how == 0): bad.call("the count at %d, the %d way" % [i, how])
			m.free()
	for how in 4: # the horn: a bit late, always held, never held, and somebody who has to say it
		var m := Shift.new({})
		m.robot = true
		m.begin()
		var past: Array = []
		var most := 0
		for k in 5000:
			past.append(m.over_(m.clock) >= 0)
			m.on = how == 1 or how == 0 and past.size() > 8 and past[-8] or how == 3 and (m.over_(m.clock) >= 0 or m.clock > m.long() + 0.34)
			m.step(0.02)
			most = maxi(most, m.n)
			if m.n == Shift.ALL.size() - 1 and m.now == Shift.Now.SAID and m.won: break
		var all := m.n == Shift.ALL.size() - 1 and m.won
		if how == 0 and (not all or m.fails > 0): bad.call("the shift's too hard: %d of them, %d wrong" % [m.n, m.fails])
		if how in [1, 2] and most > 0: bad.call("he needn't listen")
		if how == 3 and most != 2: bad.call("he got away with a FACT")
		m.free()
	print("ROBOT still wet")
	G.extra.erase("sides")

class_name SdWard
extends RefCounted
## Under Observation. Three people turn up at the hospital every night with something the matter, and by breakfast there isn't. They'll
## only tell a doctor, and the doctor goes home at six. So Norb wears the coat. A doctor's easy, as long as he doesn't SAY anything, and
## that's the one thing Norb can't do. SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_ward"): saw, k (undercover.gd), heard {who: 1}, slip (how often he explained something), over (only the nurse is left), told

const SIDE := {"id": "sd_ward", "n": 5.45, "title": "Under Observation", "sticker": "question", "ahead": true,
	"lead": "Three people go to the hospital every night. They've each got something nobody's ever heard of. It's gone by breakfast.",
	"truth": "It was the pudding. You only get it if you're staying the night, and it comes around at eight."}
const KEY := "sdward"
const FIT := "sc"
const HALL := "cv_hosp_dark"
const GINNY := "Nurse Ginny"
const TOM := "Man With One Tomato"
const BENCH := "Grandpa On A Bench"
const LOT := "Plot Seven"
const FACTS := ["A doctor says \"Mm-hm\" and you tell him everything. It's the cheapest truth serum there is.", ["@Nurse Ginny", "She can find out what's wrong with you by asking who you came with."]]

## What's the matter with them. Each time he can say "Mm-hm.", or he can explain something, and people don't go to a doctor for that.
const ILL := {
	BENCH: {"at": [3.4, 3.0], "said": "Grandpa On A Bench: his elbow hums. It's worst at eight.", "hi": "Doctor. It's my elbow. It hums.",
		"go": [["Elbows can't hum. It's a hinge.", "Hinges don't... I'd better ask the other fella.", "Mm-hm.", "It comes on at night. Around eight."], ["Mm-hm.", "It's a kind of a \"mmmm\". It stops if there's something in my mouth.", "Is it a B flat? The streetlight's a B flat.", "Is that... is that bad, for an elbow?"], ["Eight's when they change satellites.", "I don't have one of those. I've got a pension.", "Mm-hm.", "Something soft. Doesn't have to be hot. I'm not fussy, doctor."]]},
	TOM: {"at": [7.4, 3.0], "said": "Man With One Tomato: he can't feel his hat. It comes on about ten to eight.", "hi": "I can't feel my hat.",
		"go": [["Mm-hm.", "I know it's there. I can see it in a window. But I can't feel it.", "Nobody can feel their hat. That's how they put things in them.", "Put WHAT in them?"], ["What size are you? It matters.", "You're asking a lot about the hat.", "Mm-hm.", "It starts about ten to eight. By a quarter after, it's cleared right up."], ["Mm-hm.", "Vanilla helps. I read that. In a magazine. I think it was a medical one.", "I've got a chart about hats. I could draw it.", "Is there a nurse?"]]},
	LOT: {"at": [11.4, 3.0], "said": "Plot Seven: one ear's further away than the other. It needs a spoon.", "hi": "One of my ears is further away than it was.",
		"go": [["Further away from WHAT? You need a third point.", "Third point of what? Are you sure you're a doctor?", "Mm-hm.", "The left one. It's been drifting. Mostly evenings."], ["Mm-hm.", "The other fella in my garden's got both of his where they belong. It isn't right.", "That's tectonic. I can explain tectonic.", "I'd sooner you didn't."], ["Mm-hm.", "All I need is a bed, and a spoon. ...I mean a bed.", "Ears are how they count us.", "Who's counting?"]]}}

const JOB := {"key": KEY, "clock": "VISITING HOURS", "side": "sd_ward", "fit": FIT,
	"busy": {"sd_wd_steth": ["Listen to the wall", "It's a good strong wall. I nodded at it. Everybody relaxed.", "I listened to it again. I said \"Mm-hm.\" A man in bed two said, \"Is it serious?\"", "Still a wall. I wrote \"wall\"."]},
	"look": {
		"sd_wd_chart": {"verb": "Read the charts", "says": "Three charts. In at seven, every night. Out by breakfast. Under \"Treatment\" it says \"none\". Under \"Seconds\" it says \"yes\".", "note": "They come in at seven, and they're better by breakfast. There's a box for \"Seconds\", and it says \"yes\".", "again": "In at seven, out by breakfast. Nobody's this punctual about being ill."},
		"sd_wd_menu": {"verb": "Read the menu", "says": "\"8 PM: VANILLA PUDDING. OVERNIGHT PATIENTS ONLY.\" Somebody's drawn a small heart next to it. In a very shaky hand.", "note": "\"8 PM: Vanilla pudding. Overnight patients only.\"", "again": "Overnight patients only. There's three hearts on it now, if you look at it sideways."},
		"sd_wd_cart": {"verb": "Look at the cart", "says": "Three little dishes. They've been licked so clean that I can see my face. I look like a doctor.", "note": "There are three dishes on the cart, and they've been licked clean.", "again": "They don't need washing. That's a saving, for a hospital."}},
	"out": [[["Norb", "..."]]]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func heard() -> Dictionary: return Undercover.table(JOB, "heard")
static func known() -> bool: return Undercover.many(JOB) == JOB.look.size() and heard().size() == ILL.size()
static func open() -> bool: return G.hour >= 19.0 and G.hour < 24.0
static func can(p: Place) -> bool: return p.key == "pudding" and SdGuard.over() and G.chapter >= 6 and p.things.has(HALL)
static func gate(p: Place) -> Vector3: return p.nearest_free(p.things[HALL].at + Vector3(0, 0, 1.2))


static func note() -> Dictionary:
	if G.place != KEY and known(): return {"hint": "I know what they've got, all three of them. Nurse Ginny's at the desk in the hospital, day and night.", "at": "@" + GINNY}
	if G.place != KEY: return {"hint": "The three of them come in at 7 in the evening. It's at the hospital, down the hallway that says \"WARDS\". I've got the coat.", "at": HALL}
	if heard().size() < ILL.size(): return {"hint": "They'll tell a doctor anything, as long as he doesn't talk. So I'm not going to explain anything. %d of %d." % [heard().size(), ILL.size()], "at": "@" + ILL.keys().filter(func(who: String) -> bool: return not heard().has(who))[0], "place": KEY}
	if not known(): return {"hint": "They've all got it at eight, and it's gone by breakfast. There's a menu, a cart, and a row of charts. I'll read the room.", "at": "", "place": KEY}
	return {"hint": "I know what they've got. Nurse Ginny's back at the front desk.", "at": "sd_wd_out", "place": KEY}


static func got() -> Array:
	var l: Array = ["Three people come in every night with something new, and they'll only tell a doctor."]
	for who: String in ILL: if heard().has(who): l.append(ILL[who].said)
	return l + Undercover.notes(JOB)


# ================================================================ the ward

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 16, 11, Color("080a0c"), 0)
	p.sky = false
	p.tint = Color("8a98a8")
	p.glow = 0.5
	p.tune = "cozy"
	p.house("wd", 1, 1, 14, 8, {"roof": "none", "c": "d4d6cc", "p": 14})
	p.room("wd", "Ward 2", 1, 1, 14, 8, Color("a8b8b4"), 14, Color("a8c0b8"), 0)
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_wd_" + id, name_, "", {"reach": 1.6}.merged(more, true))
	for who: String in ILL: p.put("sd_wd_bed", ILL[who].at[0], 2.2, 0, {})
	p.put("sd_wd_chart", 1.06, 5.6, 90, {}, u.call("chart", "The charts"))
	p.put("sd_wd_menu", 9.4, 1.06, 0, {}, u.call("menu", "The menu"))
	p.put("sd_wd_cart", 13.4, 6.6, 0, {}, u.call("cart", "A little cart"))
	p.put("sd_wd_eye", 14.94, 4.6, 270, {}, u.call("steth", "The wall"))
	p.put("plant", 1.7, 8.2, 0)
	p.put("sd_ap_door", 7.4, 8.9, 180, {}, u.call("out", "The front desk", {"reach": 1.5}))
	for q: Array in [[4.4, 6.2], [11.0, 6.0]]: p.put("bulb", q[0], q[1], 0, {}, {"free": true})
	p.spots = {"in": Vector3(7.4, 0, 7.6)}


static func prop(what: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match what:
		"sd_wd_bed":
			m.size = v.call(1.3, 0.9, 2.1)
			for x: float in [-0.56, 0.56]: for z: float in [-0.95, 0.95]: m.bar(v.call(x, 0, z), v.call(x, 0.9 if z < 0 else 0.7, z), 0.03, Color("c8ccd0"), 0, 0.2)
			for x: float in [-0.56, 0.56]: m.bar(v.call(x, 0.4, -0.95), v.call(x, 0.4, 0.95), 0.03, Color("c8ccd0"))
			m.bar(v.call(-0.56, 0.9, -0.95), v.call(0.56, 0.9, -0.95), 0.03, Color("c8ccd0"), 0, 0.2)
			m.soft(v.call(0, 0.44, 0), v.call(1.1, 0.2, 1.86), 0.08, Color("e4e8e8"), 15).soft(v.call(0, 0.56, -0.7), v.call(0.8, 0.16, 0.36), 0.07, Color("f4f6f6"), 15).soft(v.call(0, 0.5, 0.34), v.call(1.16, 0.16, 1.16), 0.07, Color("6a9aa0"), 15)
		"sd_wd_chart":
			for i in 3: m.box(v.call(-0.6 + i * 0.6, 1.5, 0.03), v.call(0.42, 0.56, 0.04), Color("8a6a44")).box(v.call(-0.6 + i * 0.6, 1.47, 0.055), v.call(0.36, 0.46, 0.01), Color("f8f6ee")).box(v.call(-0.6 + i * 0.6, 1.76, 0.06), v.call(0.14, 0.05, 0.03), Color("b0b4b8")).box(v.call(-0.6 + i * 0.6, 1.5, 0.065), v.call(0.26, 0.03, 0.004), Color("4a5a6a")).box(v.call(-0.64 + i * 0.6, 1.4, 0.065), v.call(0.18, 0.03, 0.004), Color("4a5a6a"))
		"sd_wd_menu":
			m.box(v.call(0, 1.66, 0.02), v.call(0.8, 0.9, 0.04), Color("5a9a9a")).box(v.call(0, 1.64, 0.045), v.call(0.7, 0.78, 0.01), Color("fbf6e4"))
			for i in 4: m.box(v.call(0, 1.92 - i * 0.14, 0.055), v.call([0.5, 0.56, 0.44, 0.5][i], 0.045, 0.004), Color("4a4a4a") if i != 1 else Color("c87a2a"))
			m.box(v.call(0.24, 1.38, 0.056), v.call(0.06, 0.06, 0.004), Color("d84a5a"))
		"sd_wd_cart":
			m.size = v.call(1.0, 0.9, 0.6)
			for x: float in [-0.44, 0.44]: for z: float in [-0.24, 0.24]: m.bar(v.call(x, 0.08, z), v.call(x, 0.86, z), 0.022, Color("b8bcc4"), 0, 0.2).ball(v.call(x, 0.06, z), v.call(0.05, 0.05, 0.05), Color("3a3a40"))
			for y: float in [0.34, 0.84]: m.box(v.call(0, y, 0), v.call(0.96, 0.03, 0.56), Color("d8dce0"), 0, 0.1)
			for i in 3: m.cyl(v.call(-0.28 + i * 0.28, 0.86, 0.04 * (i % 2)), 0.05, 0.1, 0.08, Color("f4f4f0"), 0, 0.2).bar(v.call(-0.28 + i * 0.28, 0.9, 0.0), v.call(-0.2 + i * 0.28, 1.0, 0.06), 0.012, Color("c8ccd4"), 0, 0.3)
		"sd_wd_eye": m.box(v.call(0, 1.7, 0.02), v.call(0.9, 0.7, 0.03), Color("6a8a9a")).box(v.call(0, 1.7, 0.04), v.call(0.8, 0.6, 0.01), Color("a8c8d8")).ball(v.call(0.16, 1.78, 0.046), v.call(0.1, 0.1, 0.01), Color("f8e8a0")).box(v.call(0, 1.5, 0.048), v.call(0.8, 0.2, 0.01), Color("6aa06a"))
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key != KEY or over(): return
	for who: String in ILL:
		if p.folk.has(who): continue
		var q := p.person(who, ILL[who].at[0], 2.9, 0, "sit", who)
		q.position.y = 0.12


static func wants(id: String) -> bool:
	if id == "@" + GINNY: return G.place == "pudding" and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and known())
	return G.place == KEY and Sides.on(SIDE.id) and ILL.has(id.trim_prefix("@")) and not heard().has(id.trim_prefix("@"))


static func verb(id: String) -> String:
	if id == "sd_wd_out": return "Back to the front desk"
	return Undercover.verb(id) if id.begins_with("sd_wd_") else ""


static func use(s: Story, id: String) -> bool:
	if id == "@" + GINNY and Sides.at(SIDE.id) == Sides.WAITING and s.g.place.key == "pudding":
		await _begin(s)
		return true
	if not id.begins_with("sd_wd_"): return false
	if id == "sd_wd_out": await Undercover.leave(s.g, JOB)
	else: return await Undercover.use(s, id)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key == "pudding":
		if id == "@" + GINNY and Sides.on(SIDE.id) and known():
			await _report(s)
			return true
		if id == HALL and Sides.on(SIDE.id):
			if not open() and not await Undercover.till(g, 19.0, "It's quiet down there. They come in at 7 in the evening."): return true
			var new := not has("met")
			if await Undercover.enter(g, JOB, "in", 180.0) and new:
				sub()["met"] = 1
				g.lock()
				await g.talk([[BENCH, "Doctor!"], [TOM, "Is it the doctor?"], [LOT, "It's a doctor."], ["Norb", "(Don't explain anything. Just don't explain anything.)"]])
				g.loose()
			return true
		return false
	if g.place.key != KEY or not id.begins_with("@") or not ILL.has(id.trim_prefix("@")): return false
	await _listen(g, id.trim_prefix("@"))
	return true


## Three times he can keep quiet. If he can't, that one's lost faith in him, and it's from the top.
static func _listen(g: Game, who: String) -> void:
	var q: Dictionary = ILL[who]
	var p: Person = g.place.folk[who]
	if heard().has(who):
		g.bark({BENCH: "I feel better already. But I'd better stay. Till about a quarter after eight.", TOM: "Is it eight yet, doctor?", LOT: "You're the best doctor I ever had. You hardly said a thing."}[who], p)
		return
	g.lock()
	g.face(g.norb, p)
	await g.say(who, q.hi)
	for l: Array in q.go:
		g.story.right = [l[0], l[2]].find("Mm-hm.")
		var k := await g.ask([l[0], l[2]])
		g.story.right = -1
		g.hush()
		await g.say("Norb", l[k * 2])
		if l[k * 2] == "Mm-hm.": Sound.play("clue", -12.0)
		else: Sound.play("bonk", -12.0)
		await g.say(who, l[k * 2 + 1])
		if l[k * 2] != "Mm-hm.":
			sub()["slip"] = int(sub().get("slip", 0)) + 1
			g.hush()
			g.loose()
			g.bark(Fresh.of(["I EXPLAINED something. Doctors don't explain. They say \"Mm-hm.\"", "It's just two sounds. \"Mm.\" And \"hm.\" I can do two sounds."]))
			return
	heard()[who] = 1
	g.hush()
	g.loose()
	Sound.play("clue", -6.0)
	g.ui.toast("%d of %d" % [heard().size(), ILL.size()], q.said, Color("9ad0c8"))
	G.save()


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[GINNY, "Norbert. You're good at things that nobody's ever heard of."], ["Norb", "It's most of what I do."], [GINNY, "I've got three beds taken, every night. They come in at seven, and they won't tell me what's wrong. \"I'll wait for the doctor.\" He goes home at six."],
		["Norb", "And then?"], [GINNY, "And then it's morning, and they're fine, and they leave. Last night a boy came in with a real arm, and I had to put him on two chairs."], ["Norb", "They'd tell a doctor."], [GINNY, "They'd tell a coat. There's a spare one behind the door. It's been there since before the door."],
		["Norb", "What do I say?"], [GINNY, "He mostly says \"Mm-hm.\""], ["Norb", "..."], ["Norb", "And what else?"], [GINNY, "Nothing else, Norbert. That's going to be the hard part."]])
	if not Disguise.has(FIT): Disguise.give(g, FIT)
	g.loose()
	Sides.begin(g, SIDE.id)


static func _report(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[GINNY, "Well, doctor? What have they got?"]])
	while true:
		var k := await g.ask(["Something that's going around", "Pudding", "Nothing at all"])
		g.hush()
		if k == 1: break
		Sound.play("bonk", -10.0)
		await g.talk([[["Norb", "It's something that's going around."], [GINNY, "What is? Hats?"]], [], [["Norb", "There's nothing wrong with them."], [GINNY, "I KNOW that. I want to know what they're after."]]][k])
	await g.talk([["Norb", "It's pudding. It comes around at eight, and it's only for people who are staying the night."], [GINNY, "..."], [GINNY, "It's from a box."], ["Norb", "One of them's drawn a heart on the menu."],
		[GINNY, "I put a bit of nutmeg in it. I didn't think anybody'd noticed."], ["Norb", "They noticed. One of them's elbow hums."]])
	var k := await g.ask(["Sell it at the front desk", "Give it to anybody who asks"])
	g.hush()
	sub()["told"] = k
	await g.talk([[["Norb", "Sell it up here. Fifty cents. Then nobody's got to be sick for it."], [GINNY, "With a sign?"], ["Norb", "\"NO SYMPTOMS NECESSARY.\""]],
		[["Norb", "If anybody asks for one, give them one. Then nobody's got to be sick for it."], [GINNY, "They'd only have to ask?"], ["Norb", "It's the last thing they'd think of."]]][k])
	await g.talk([[GINNY, "You kept quiet the whole time?" if int(sub().get("slip", 0)) == 0 else "And you didn't explain anything?"], ["Norb", "Not one word. It was like holding my breath." if int(sub().get("slip", 0)) == 0 else "...I explained a small amount."],
		[GINNY, "Keep the coat. And here, it's from the drawer. That's three beds I've got back. There's one left over, if you're hungry."], ["Norb", "..."], ["Norb", "Is that the nutmeg?"], ["Norb", "...My knee feels strange."]])
	Sound.play("munch")
	G.fizz = minf(1.0, G.fizz + 0.25)
	Purse.earn(g, 16, "For three beds.")
	g.loose()
	Sides.finish(g, SIDE.id)


# ================================================================ a test

static func shots() -> Array: return [[KEY, Vector3(7.4, 0, 5.4), {}, 20.0]]


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the ward, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("disguise")
	Sides.put(SdGuard.SIDE.id, Sides.DONE)
	G.chapter = maxi(G.chapter, 6)
	g.set_hour(14.0, true)
	await g.go("pudding", gate(g.get_place("pudding")))
	await g.wait(0.5)
	if not can(g.place): return bad.call("it can't happen")
	if not g.place.folk.has(GINNY): bad.call("she isn't there")
	Sides.put(SIDE.id, Sides.WAITING)
	await use(s, "@" + GINNY)
	if not Sides.on(SIDE.id) or not Disguise.has(FIT): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	s.right = 0
	await s.use(HALL)
	if G.place != KEY or not open(): return bad.call("he can't get in, at %.1f" % G.hour)
	for t: String in Undercover.amiss(g, JOB): bad.call(t)
	for who: String in ILL:
		if g.place.path(g.place.spots["in"], g.place.nearest_free(Vector3(ILL[who].at[0], 0, 4.0))).is_empty(): bad.call("he can't get to " + who)
		for l: Array in ILL[who].go: if [l[0], l[2]].count("Mm-hm.") != 1: bad.call("there's one \"Mm-hm.\" each time: " + l[0])
		if note().hint == "": bad.call("no hint")
		for i in 6:
			if heard().has(who): break
			await s.use("@" + who)
		if not heard().has(who): bad.call("%s won't say" % who)
		await s.use("@" + who)
	for id: String in JOB.busy.keys() + JOB.look.keys(): await s.use(id)
	if not known(): return bad.call("he never knows")
	await s.use("sd_wd_out")
	if G.place != "pudding": return bad.call("he can't get out")
	s.right = 1
	await s.use("@" + GINNY)
	if not over() or g.busy != 0: bad.call("it isn't over")
	Disguise.put_on(g, "")
	G.follow = ""
	print("ROBOT mm-hm")

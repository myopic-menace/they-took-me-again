class_name SdNightlog
extends RefCounted
## 2:15, Nothing. Mrs. Hendershot goes to bed at midnight, and there are lines in her log for all the hours she's asleep. She can't very well catch whoever
## it is herself, so she comes along: she knows where everybody is, all day, and she stands next to him while he asks. She sees everything about them
## except what they're up to. The street's been covering for her, an hour each. They're not very good at it. SPOILERS: docs/spoilers/rival-SPOILERS.md
##
## Sides.sub("sd_nightlog"): dot, wanda, kiran (they've been asked), read (he knows who wrote which), k (what she's said since).

const SIDE := {"id": "sd_nightlog", "n": 5.7, "title": "2:15, Nothing", "sticker": "note", "long": true,
	"lead": "There are lines in Mrs. Hendershot's log that she didn't write. They're from when she's asleep. She's coming with me. She knows where everybody is.",
	"truth": "It was all of them, an hour each, so there'd be no gap. She says it's the worst log she's ever read. I've got half past two."}
const IDA := "Mrs. Hendershot"
const NIGHT := ", on nights"
const FACTS := ["Between two and four in the morning, nothing happens. That's from FOUR different logbooks. Nothing's never been that organized.", "A night watchman writes \"all quiet\" about nine times a night. If it was, who's he telling?"]
const ENOUGH := 13 # cases closed

const THREE := {
	"dot": {"who": "Dot", "where": "\"Dot. The Gulp 'n' Go, on Gravy Boulevard. She's restacking the gum, dear.\"", "found": "Dot was asleep, and she saw nothing. She said it exactly the way it's written.",
		"talk": [["Norb", "Where were you last night, at two fifteen?"], ["Dot", "Asleep."], [IDA, "You look tired, dear."], ["Dot", "Nope."], ["Norb", "Did you see anything?"], ["Dot", "Nothing."], ["Norb", "..."], ["Norb", "How do you know? You were asleep."], ["Dot", "Gum?"]]},
	"wanda": {"who": "Wanda", "where": "\"Wanda. The Comet, on Gravy Boulevard. She'll be wiping the end of the counter that's already clean.\"", "found": "Somebody left a pie on the step, at four in the morning. Wanda's got VERY strong feelings about the salt.",
		"talk": [["Norb", "Somebody left a pie on her step last night."], ["Wanda", "Did they, sugar? What kind?"], [IDA, "Peach."], ["Wanda", "And how was it?"], [IDA, "It wanted salt."], ["Wanda", "It did not."], ["Norb", "..."], ["Wanda", "I'd imagine. Whoever made it."]]},
	"kiran": {"who": "Kiran", "where": "\"Kiran. Circuit Barn, just east of the square. He's got his head on the counter, dear, but he's in.\"", "found": "Kiran's \"on nights\". The shop's shut at night. He yawned four times, and she's got all four written down.",
		"talk": [["Norb", "You look terrible."], ["Kiran", "I'm on nights, man."], ["Norb", "The shop's SHUT at night."], ["Kiran", "...Right. Yeah. So I'm on, like, regular nights. In a bed."], [IDA, "That's four yawns."], ["Kiran", "Are you writing down my yawns?"], [IDA, "Five."]]}}

## On the way out again.
const AFTER := {
	"dot": [[IDA, "She's hiding something, dear. She blinked twice."], ["Norb", "What's she hiding?"], [IDA, "I only write it down. The meaning's YOUR end."]],
	"wanda": [[IDA, "She took that salt very personally."], ["Norb", "It wasn't even HER pie."], [IDA, "That's what I've put, dear. With a question mark."]],
	"kiran": [[IDA, "He's a very poor liar."], ["Norb", "What's he lying about?"], [IDA, "I couldn't say. But I've underlined it."]]}

## What she's got to say on the way. She's been watching this street since before he was born.
const ALONG := [[[IDA, "That curtain's new."], ["Norb", "It's a blind."], [IDA, "That's what they'd LIKE you to think, dear."], ["Norb", "...I've never felt so understood."]],
	[["Norb", "How do you know where everybody IS?"], [IDA, "I look, dear. And then I write it down."], ["Norb", "That's my whole method."], [IDA, "You skip the second part."]],
	[[IDA, "You walk on the left."], ["Norb", "It's where the shade is."], [IDA, "Since 1996. I never knew why. That's bothered me."]]]
const BARKS := ["(She's writing down that we're walking.)", "(She just said good afternoon to a gutter. By name.)", "(She's got two pencils. One's for me.)"]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func many() -> int: return THREE.keys().filter(func(k: String) -> bool: return has(k)).size()
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func along() -> bool: return Sides.on(SIDE.id) and many() < 3
static func step(p: Place) -> Vector3: return p.things.idadoor.at


static func can(p: Place) -> bool:
	if p.key != "pudding" or Cases.closed() < ENOUGH and Sides.at(SIDE.id) == Sides.NONE: return false
	return p.things.has("idadoor")


static func next() -> String:
	for k: String in THREE: if not has(k): return k
	return ""


static func note() -> Dictionary:
	if has("read"): return {"hint": "It's all of them. We're going to sit up and catch them at it, in her front yard, on Maple Street. She says I'll pass for a gnome.", "at": "sd_nl_clip"}
	if many() == 3: return {"hint": "They were all up. Dot, Wanda, Kiran, and who KNOWS who else. I need to read the clipboard again. It's by Mrs. Hendershot's front door, on Maple Street.", "at": "sd_nl_clip"}
	return {"hint": "Somebody's been up all night with a pencil, and she's got a list. " + THREE[next()].where, "at": "@" + THREE[next()].who}


static func got() -> Array:
	var l: Array = ["Five lines, from the middle of the night. She goes to bed at midnight. It isn't the watching that bothers her, it's the spelling."]
	for k: String in THREE: if has(k): l.append(THREE[k].found)
	if has("read"): l.append("Kiran, Regular Steve, Dot, Gus and Wanda. An hour each. It's not a secret society. It's a ROTA.")
	if over(): l.append("In the spring she fell asleep at her desk, and there was a hole in the log from midnight till five. So they filled it in. Badly.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	var a := step(p)
	p.remove("sd_nl_clip")
	p.put("sd_nl_clip", a.x + 1.5, a.z + 0.5, 0, {}, {"id": "sd_nl_clip", "name": "A clipboard on a hook", "reach": 1.4})


static var _t := 0.0
static var _said := 0

static func tick(g: Game, dt: float) -> void:
	if not Sides.on(SIDE.id) or g.place == null or g.norb == null or g.place.key != "pudding" or G.hero != "Norb" or G.special != "" or not g.place.folk.has(IDA): return
	Pals.with(g, IDA, along(), dt)
	if not along() or g.tied(): return
	_t += dt
	if _t > 45.0 and _said < BARKS.size():
		_t = 0.0
		g.bark(BARKS[_said])
		_said += 1


static func verb(id: String) -> String: return ("Hide in the yard" if Sides.on(SIDE.id) and has("read") else "Read the clipboard") if id == "sd_nl_clip" else ""


static func wants(id: String) -> bool:
	if id == "sd_nl_clip": return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and many() == 3
	return Sides.on(SIDE.id) and THREE.keys().any(func(k: String) -> bool: return not has(k) and id == "@" + THREE[k].who)


static func use(s: Story, id: String) -> bool:
	if id != "sd_nl_clip": return false
	var g := s.g
	if Sides.at(SIDE.id) == Sides.WAITING: await _start(g)
	elif over(): g.bark(Fresh.of(["\"1:00. CAR PASSED. BLUE. EAST. FOUR WHEELS.\" She's getting them into shape.", "\"2:15. Nothing. (Describe it. I. H.)\"", "\"3:05. Yep.\" And she's written, \"Lovely.\"", "\"12:10. Moderate amount of nothing, man.\" She's put a tick."]))
	elif has("read"): await _night(g)
	elif many() == 3: await _match(g)
	else: g.bark("\"3:05. Norbert out by the trash. One sock.\" It doesn't get any better.")
	return true


static func first(s: Story, id: String) -> bool:
	if not along(): return false
	var g := s.g
	if id == "@" + IDA:
		var n := int(sub().get("k", 0))
		sub()["k"] = n + 1
		await g.talk(ALONG[n % ALONG.size()])
		return true
	for k: String in THREE:
		if id != "@" + THREE[k].who or has(k): continue
		g.lock()
		await g.talk(THREE[k].talk)
		sub()[k] = true
		if many() == 3: await g.talk([[IDA, "They've ALL been up. I don't know what's gotten into this town, dear. They're none of them getting any sleep."], ["Norb", "(She's got every bit of it written down. And she can't SEE it.)"], ["Norb", "I'd like another look at that clipboard."]])
		else: await g.talk(AFTER[k])
		g.loose()
		Sides.found(g, SIDE.id, THREE[k].found)
		return true
	return false


# ================================================================ the clipboard

static func _start(g: Game) -> void:
	var p := g.place
	g.lock()
	await g.talk([["Norb", "\"3:05 AM. Norbert out by the trash. One sock. Yep.\""], ["Norb", "..."], ["Norb", "That was private."]])
	var h: Person = Pals.call_(p, IDA, step(p) + Vector3(0, 0, 0.6))
	Sound.play("door")
	await g.walk(h, p.nearest_free(g.norb.position + Vector3(-1.2, 0, 0.5)), 2.2)
	g.face(h, g.norb)
	g.face(g.norb, h)
	await g.talk([["Norb", "You're watching my TRASH now?"], [IDA, "I didn't write that, dear."], ["Norb", "It's your log."], [IDA, "I'm in bed by midnight, and I'm up at five. And there's a line in it for every hour in between."],
		["Norb", "Somebody's in your yard. At night. With a pencil."], [IDA, "I don't mind the yard. It's the spelling."], ["Norb", "Why don't you stay up, and catch them?"], [IDA, "I'd miss the morning."],
		[IDA, "So you'll ask the questions, and I'll come along. I know where everybody is."], ["Norb", "Everybody? Right NOW?"], [IDA, "Most of them have been there since breakfast."]])
	g.loose()
	Sides.begin(g, SIDE.id)


const LINES := {"kind": "pairs", "title": "WHO WROTE WHAT?", "ask": "Five lines, and she didn't write any of them. I know how these people talk. Who's who?",
	"left": ["\"12:10. Like, so much nothing, man.\"", "\"1:00. CAR PASSED. IT HAD FOUR WHEELS.\"", "\"2:15. Nothing.\"", "\"3:05. Norbert out by the trash. One sock. Yep.\"", "\"4:00. All quiet, sugar. There's a pie.\""],
	"right": ["Kiran", "Regular Steve", "Dot", "Gus", "Wanda"],
	"yes": ["He's never written \"man\" down before. He's put two N's.", "FOUR wheels. He checked. He'd be the only one who'd check.", "That's not a report. That's her whole personality.", "He saw me. He saw the sock. And he never SAID anything.", "She signed it with a pie."],
	"no": ["That's not how they'd say it. Read it out loud. In your head.", "They'd never use that many words. Or that few.", "No. I can hear the voice, and it's the wrong hat."],
	"last": "It's all five of them. It isn't one person. It's shifts."}


static func _match(g: Game) -> void:
	g.lock()
	if await g.play(Turns.Pairs.new(LINES.duplicate(true))) <= 0.0:
		g.loose()
		return
	sub()["read"] = true
	await g.talk([["Norb", "It's Kiran, and then Steve. Then Dot, then Gus, and Wanda does four o'clock."], [IDA, "Well, I never. That's Dot's nothing. I'd know it anywhere."] , ["Norb", "They're running your log BEHIND your back."], [IDA, "And they're running it very badly. We'll wait up for them, dear."], ["Norb", "Where do we hide?"], [IDA, "You've got the hat for it. Stand with the gnomes."]])
	g.loose()
	Sides.found(g, SIDE.id, "It's all five of them. They've got shifts. We're going to catch them at it.")


# ================================================================ two fifteen

static func _night(g: Game) -> void:
	var p := g.place
	var i := await g.ask(["Stand with the gnomes till two fifteen", "Not yet"])
	g.hush()
	if i != 0: return
	g.lock()
	await g.ui.fade(1.0, 0.6)
	g.set_hour(2.25, true)
	g.stage.light(2.25)
	var a := step(p)
	var clip: Vector3 = p.things.sd_nl_clip.at
	var y := p.nearest_free(a + Vector3(6.0, 0, 2.6))
	g.norb.position = y
	g.norb.turn(-2.0, true)
	var h := Pals.call_(p, IDA, y + Vector3(1.1, 0, 0.5)) # there's only one of her
	h.turn(deg_to_rad(250), true)
	var crew := {}
	for q: Array in [["Dot", 0.0, 1.3, 180], ["Gus", 1.6, 1.8, 215], ["Regular Steve", -1.5, 1.6, 150]]: crew[q[0]] = _put(p, q[0], clip + Vector3(q[1], 0, q[2]), q[3])
	g.cam((y + clip) / 2.0 + Vector3(0, 0.3, 0.8), 9.0)
	g.ui.fade(0.0, 1.0)
	await g.wait(1.2)
	await g.talk([[IDA, "Hold still, dear. You're a gnome."], ["Norb", "I've been a gnome for two hours."], [IDA, "And you're the best one I've got. Look."]])
	g.cam(clip + Vector3(0.8, 0.4, 2.7), 7.5)
	crew.Dot.act = "read"
	await g.talk([["Dot", "\"Nothing.\""], ["Regular Steve", "I WAS TOLD I WOULD BE RELIEVED. I DO NOT FEEL RELIEVED."], ["Gus", "Shh."], ["Regular Steve", "THIS IS ME WHISPERING."], ["Gus", "Seen anythin'?"], ["Dot", "Nothing."], ["Gus", "Yep."]])
	crew.Dot.act = ""
	await g.walk(h, p.nearest_free(clip + Vector3(3.0, 0, 1.6)), 2.2)
	for w: String in crew: g.face(crew[w], h)
	g.face(h, crew.Dot)
	await g.talk([[IDA, "There's no such thing as nothing, Dot."], ["Dot", "..."], ["Regular Steve", "IT IS THE HENDERSHOT. EVERYBODY BE A GNOME."]])
	for w: String in ["Kiran", "Wanda"]: crew[w] = _put(p, w, clip + Vector3(-7.0 if w == "Kiran" else -8.2, 0, 3.0), 90)
	g.walk(crew.Wanda, p.nearest_free(clip + Vector3(1.0, 0, 3.2)), 3.6)
	await g.walk(crew.Kiran, p.nearest_free(clip + Vector3(-0.6, 0, 3.0)), 3.6)
	for w: String in crew: g.face(crew[w], h)
	g.walk(g.norb, p.nearest_free(clip + Vector3(3.6, 0, 2.8)), 2.4)
	await g.talk([["Kiran", "Dude, I heard shouting. Is it... oh. Hey, Mrs. H."], [IDA, "Who'd like to explain this to me?"], ["Wanda", "You fell asleep at your desk, hon. In the spring. There wasn't a word in it, midnight to five, and you were beside yourself."], [IDA, "I'd missed a cat."],
		["Wanda", "So we split it up. It's only an hour each."], ["Regular Steve", "I CHOSE ONE O'CLOCK. IT HAS ONLY ONE IN IT."]])
	h.act = "read"
	await g.talk([[IDA, "\"Car passed.\" Which way?"], ["Regular Steve", "FORWARD."], [IDA, "\"So much nothing.\" How much, Kiran?"], ["Kiran", "Like... a lot?"], [IDA, "\"There's a pie.\" That's not a sighting, Wanda. You BROUGHT it."], ["Gus", "How's mine?"], [IDA, "\"One sock.\" Yes. That's very good, Gus. You can see it."], ["Norb", "Can we take that one out?"]])
	h.act = ""
	await g.talk([[IDA, "You'll do it again tomorrow night, all of you, and you'll do it properly. There's a pencil each. And Dot can't have two hours, she's got a shop to open."], ["Dot", "Thanks."], [IDA, "So there's a hole at half past two."], ["Norb", "..."], ["Norb", "Why's everybody looking at ME?"]])
	await g.ui.fade(1.0, 0.5)
	for w: String in crew: p.drop(w + NIGHT)
	h.position = Vector3(35.0, 0, 27.0) # indoors, by the window
	g.set_hour(2.5, true)
	g.stage.light(2.5)
	g.norb.position = p.nearest_free(clip + Vector3(0.1, 0, 1.0))
	g.norb.turn(0.4, true)
	g.norb.act = "read"
	g.cam(g.norb.position + Vector3(0, 0.5, 0), 5.0)
	g.ui.fade(0.0, 0.8)
	await g.wait(1.4)
	await g.talk([["Norb", "\"2:30. Nothing.\""], [IDA, "I heard that, dear. Look again."], ["Norb", "..."]])
	await g.wait(0.8)
	await g.talk([["Norb", "\"2:31. Large man in a hat. On Mrs. Hendershot's front step. He's got a clipboard.\""], ["Norb", "\"SUSPICIOUS.\""]])
	g.norb.act = ""
	Pals.home(p, IDA)
	g.cam_back()
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 14, "From Mrs. Hendershot. \"NIGHT RATE.\" It's in an envelope, with a pencil.")
	people(p)


static func _put(p: Place, w: String, at: Vector3, turn: float) -> Person:
	var b := p.nearest_free(at)
	var n := p.person(w, b.x, b.z, turn, "stand", w + NIGHT)
	p.things["@" + w + NIGHT].name = w
	return n


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "sd_nl_clip": return false
	m.size = Vector3(0.4, 1.3, 0.2)
	m.bar(Vector3.ZERO, Vector3(0, 1.42, 0), 0.035, Color("e8e2d4")).ball(Vector3(0, 1.45, 0), Vector3.ONE * 0.055, Color("c8a03a"), 12)
	m.at(Vector3(0, 1.08, 0.05), Vector3(-6, 0, 2)).box(Vector3.ZERO, Vector3(0.36, 0.5, 0.02), Color("8a5a34")).box(Vector3(0, -0.02, 0.014), Vector3(0.31, 0.42, 0.01), Color("fbf6e4")).box(Vector3(0, 0.23, 0.02), Vector3(0.14, 0.05, 0.03), Color("a8a8b0"))
	for i in 6: m.box(Vector3(-0.02 + 0.02 * sin(i * 2.0), 0.12 - i * 0.055, 0.021), Vector3(0.22 + 0.04 * cos(i * 3.0), 0.012, 0.002), Color("4a4a6a"))
	m.at().bar(Vector3(0.21, 0.82, 0.05), Vector3(0.23, 1.02, 0.05), 0.012, Color("e8b838"))
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the night log, " + t)
	var s := g.story
	G.extra.erase("sides")
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	Sides.put(SIDE.id, Sides.WAITING)
	if not can(p): return bad.call("she hasn't got a door")
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_nl_clip.at)).is_empty(): bad.call("he can't get to the clipboard")
	Sides.nip(g, p.things.sd_nl_clip.at + Vector3(0, 0, 1.2))
	await s.use("sd_nl_clip")
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	G.follow = SIDE.id
	for i in 3: await s.use("@" + IDA)
	for k: String in THREE:
		if note().at != "@" + THREE[k].who: bad.call("he isn't sent to %s" % k)
		Sides.nip(g, p.things[note().at].at + Vector3(0, 0, 1.3))
		for i in 6: tick(g, 0.1)
		if p.folk[IDA].position.distance_to(g.norb.position) > 18.0: bad.call("she isn't with him") # nearer than that, she walks it, once he does (Pals.with)
		await s.use("@" + THREE[k].who)
		if not has(k): bad.call("nothing comes of %s" % k)
	tick(g, 0.1)
	if p.folk[IDA].has_meta("pal"): bad.call("she doesn't go home")
	Sides.nip(g, p.things.sd_nl_clip.at + Vector3(0, 0, 1.2))
	await s.use("sd_nl_clip")
	if not has("read"): bad.call("he can't tell who wrote what")
	for i in 8: if not over(): await s.use("sd_nl_clip") # the robot says not yet, now and then
	if not over() or p.folk.keys().any(func(k: String) -> bool: return k.ends_with(NIGHT)): bad.call("it isn't over")
	await s.use("sd_nl_clip")
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT suspicious")
	G.extra.erase("sides")

class_name SdBells
extends RefCounted
## Nobody There. Five front doors on Waffle Street ring together, and there's never anybody at them. Five people bought the same bell in the same sale, so
## pushing one rings them all. And there are two detectives, at two ends of the street, ringing to ask who's ringing. SPOILERS: docs/spoilers/rival-SPOILERS.md
##
## Sides.sub("sd_bells"): W2 to W7 (who he's asked), rang, knocked (how often he's done which), and crane.gd's.

const SIDE := {"id": "sd_bells", "n": 6.3, "title": "Nobody There", "sticker": "sound",
	"lead": "Five doorbells on Waffle Street, and they all go off together. You open the door, and there's nobody there. FIVE nobodies.",
	"truth": "It was us. I was ringing to ask who was ringing. So was she. So were all of them."}
const CRANE := {
	"on": ["(That bell went again. I was looking right AT it. There was nobody there.)", "(Crane's licked her finger, and she's holding it up. She thinks it's wind.)"],
	"note": "thinks it's the wind", "out": "\"WIND RINGS BELLS.\"",
	"win": ["BELLS ON WAFFLE STREET STOP", "Nobody knows why, says detective", "Five doorbells that rang by themselves for a week have gone quiet. Two people were seen leaving through a hedge. Residents have been asked to knock. This writer would like everybody to move on."],
	"scoop": ["WIND RINGS BELLS", "CASE CLOSED, by Merritt Crane", "The doorbells on Waffle Street are being rung by a light breeze from the west. It rings at the door, waits a moment, and leaves. It has also been asking people questions. That part is still being looked into."],
	"fix": ["IT WASN'T THE WIND", "Correction", "This paper blamed the wind for five doorbells. It was this paper. Merritt Crane rang all five of them, to ask who was ringing. So did N. Plunkett. The wind has been very good about it."]}
const HERE := "Merritt, up the street"
const FACTS := ["A doorbell's the only thing in your house that belongs to whoever's outside.", "In the old days you'd leave a card. It meant, \"I was here, and you weren't.\" I've got a drawer full of those. I was here."]
const ENOUGH := 22 # cases closed
const LOTS := ["W2", "W3", "W5", "W6", "W7"]
const V := HsLots.VOICE

## What's said at each door. In the middle of it, the bell goes, and he hasn't touched it.
const ASKED := {
	"W2": {"found": "It goes every ten minutes. They get up, and there's nobody there.", "talk": [["Norb", "I'm here about the bell. How often does it go?"], [V, "Every ten minutes! I put my tea down, I get all the way up, and there's nobody there!"], ["Norb", "What KIND of nobody?"], [V, "The usual kind!"], ["Norb", "Ah... ah... AH-CHOO!"], [null, "ding"], [V, "There it goes!"], ["Norb", "I'm standing right here! I'm not TOUCHING it!"]]},
	"W3": {"found": "This one's stopped getting up. She shouts \"NO, THANK YOU\" from the chair.", "talk": [["Norb", "When it rings, who's there?"], [V, "I don't get up anymore. I shout \"no, thank you\" from the chair."], ["Norb", "And does it stop?"], [V, "For a bit. It's got manners, I'll give it that."], ["Norb", "AHA!"], [null, "ding"], [V, "NO, THANK YOU!"], ["Norb", "That wasn't me!"], [V, "You said \"aha\"!"]]},
	"W5": {"found": "The dog's quit. He used to bark at the bell. Now he just looks at her.", "talk": [["Norb", "Has anybody SEEN who does it?"], [V, "My dog used to bark at it. He's quit. He just looks at me now, like I'M doing it."], ["Norb", "\"WELCOME. WIPE YOUR FEET.\""], [V, "I beg your pardon?"], ["Norb", "I'm reading the mat. Out loud. It helps."], [null, "ding"], [V, "Is THAT you?"], ["Norb", "I'm using both hands! I'm holding the MAT!"]]},
	"W6": {"found": "Nine dollars, in the big sale. The Ding-Dong Deluxe. Everybody on the street went.", "talk": [["Norb", "That's a very loud bell."], [V, "It's the Ding-Dong Deluxe! Nine dollars! Everybody on the street went down for the sale!"], ["Norb", "...Everybody?"], [V, "You couldn't MOVE in there!"], [null, "thud"], ["Norb", "That's my notebook. I dropped it. It's fine."], [null, "ding"], [V, "Was that your notebook?"], ["Norb", "It hasn't got a bell in it."]]},
	"W7": {"found": "When it rings, he runs next door to ask if it was them. They're never in. They've gone next door too.", "talk": [["Norb", "What do you do, when it goes?"], [V, "I run next door, and I ask if it was them!"], ["Norb", "How do you ask?"], [V, "I ring the bell!"], ["Norb", "And was it?"], [V, "They're never in! They've gone next door, to ask somebody else!"], [null, "ding"], [V, "That'll be them now!"], ["Norb", "..."], ["Norb", "There's nobody here."]]}}
const RUNG := [[["Norb", "(It's not just this one. I can hear it going all the way up the street.)"]], [[V, "Are you ringing the others as well?"], ["Norb", "Only you."], [V, "Then who's THAT?"]], [["Norb", "(One push, and that's five dogs.)"]]]
const KNOCKED := [[[V, "Somebody KNOCKED! Oh, that's lovely. Do it again."]], [[V, "Is that a knock? A real one?"], ["Norb", "I did it by hand."]], [[V, "I'd forgotten what that sounds like."]]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func many() -> int: return LOTS.filter(func(k: String) -> bool: return has(k)).size()
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func at(p: Place, k: String) -> Vector3: return p.things["hs_k_" + k].at


static func can(p: Place) -> bool:
	if p.key != "pudding" or (Cases.closed() < ENOUGH or Sides.at("sd_last") != Sides.DONE) and Sides.at(SIDE.id) == Sides.NONE: return false
	return LOTS.all(func(k: String) -> bool: return p.things.has("hs_k_" + k))


## They all go to bed. One push would get five people up, and he'd be the one standing there.
static func late() -> bool: return Hours.whole() and (G.hour < 8.0 or G.hour >= 21.5)


static func note() -> Dictionary:
	var bed := " It's too late. I can wait there till morning." if late() else ""
	if many() == LOTS.size(): return {"hint": "It went off five times, and I was looking right at it. I'm going to hide, and I'm going to WATCH one. There's a hedge on Waffle Street, by the third door along." + bed + Crane.note(SIDE.id), "at": "sd_be_hedge"}
	var p: Place = Game.me.place
	var l: Array = LOTS.filter(func(k: String) -> bool: return not has(k))
	var near: String = l[0]
	if p.key == "pudding" and Game.me.norb != null:
		for k: String in l: if at(p, k).distance_to(Game.me.norb.position) < at(p, near).distance_to(Game.me.norb.position): near = k
	return {"hint": "Waffle Street, up behind the shops on Maple, downtown. It's five doors on the north side, and I've still got %d to ask." % l.size() + bed + Crane.note(SIDE.id), "at": "hs_k_" + near}


static func got() -> Array:
	var l: Array = ["\"RINGING. ALL HOURS. NOBODY THERE. IF IT'S YOU, STOP. IF IT ISN'T, HELP.\" It's signed by five people."]
	for k: String in LOTS: if has(k): l.append(ASKED[k].found)
	if many() == LOTS.size() and not over(): l.append("Every time I ask, it goes off. And I'm not touching it. It KNOWS I'm there.")
	if over(): l.append("One bell, five times. The mailman rang on Monday. They've all been ringing to ask who rang ever since. And so have I.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	var a := at(p, "W3")
	p.remove("sd_be_flyer")
	p.put("sd_be_flyer", a.x + 4.4, a.z + 4.6, 0, {"n": 1 if over() else 0}, {"id": "sd_be_flyer", "name": "A flyer on a stick", "reach": 1.4})
	if not p.things.has("sd_be_hedge"):
		var h := at(p, "W5")
		p.put("sd_be_hedge", h.x + 5.4, h.z + 2.4, 0, {}, {"id": "sd_be_hedge", "name": "A hedge", "reach": 1.5})


static var _t := 0.0
static var _next := 9.0

## She's at the door next to whichever one he's at, and she's doing just what he does. Anybody could see her, who looked.
static func tick(g: Game, dt: float) -> void:
	if not Sides.on(SIDE.id) or g.place == null or g.norb == null or g.place.key != "pudding" or G.hero != "Norb" or G.special != "" or g.tied() or not can(g.place): return
	_t += dt
	if _t < 0.5: return
	_next -= _t
	_t = 0.0
	var p := g.place
	var near: String = LOTS[0]
	for k: String in LOTS: if at(p, k).distance_to(g.norb.position) < at(p, near).distance_to(g.norb.position): near = k
	var d := at(p, near).distance_to(g.norb.position)
	if d > 60.0 or many() == LOTS.size() or late():
		if p.folk.has(HERE) and d > 12.0: p.drop(HERE)
		return
	var next: String = LOTS[1] if near == LOTS[0] else LOTS[0]
	for k: String in LOTS: if k != near and at(p, k).distance_to(at(p, near)) < at(p, next).distance_to(at(p, near)): next = k
	var hers := at(p, next) + Vector3(0, 0, 1.0)
	if not p.folk.has(HERE): Crane.stand(p, hers, 180, HERE)
	var w: Person = p.folk[HERE]
	if w.position.distance_to(hers) > 3.0 and not w.has_meta("walks"): _over(g, w, hers)
	if _next <= 0.0 and d < 16.0 and not w.has_meta("walks"):
		_next = 24.0
		w.act = "one"
		_dong(-12.0)


static func _over(g: Game, w: Person, to: Vector3) -> void:
	w.set_meta("walks", true)
	await g.walk(w, g.place.nearest_free(to), 3.0)
	if is_instance_valid(w):
		w.remove_meta("walks")
		w.turn(PI)


static func _dong(db := -4.0) -> void:
	Sound.play("ding", db, 0.9)
	Sound.play("chime", db - 8.0, 1.2)


static func verb(id: String) -> String: return {"sd_be_flyer": "Read the flyer", "sd_be_hedge": "Get in the hedge" if Sides.on(SIDE.id) and many() == LOTS.size() else "Look at the hedge"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "sd_be_flyer": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	if many() == LOTS.size(): return id == "sd_be_hedge"
	return id.begins_with("hs_k_") and id.trim_prefix("hs_k_") in LOTS and not has(id.trim_prefix("hs_k_"))


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sd_be_flyer": await _flyer(g)
		"sd_be_hedge":
			if Sides.on(SIDE.id) and many() == LOTS.size():
				if not late() or not await _wait(s): await _hedge(g)
			else: g.bark("It's a good hedge. Two adults could hide in that. I'm only saying." if over() else "That's a good hedge. You could watch a whole street from in there.")
		"@" + HERE: await g.talk([[Crane.WHO, "Shh. I'm listening to the wind."], ["Norb", "What's it saying?"], [Crane.WHO, "Ding."]] if int(sub().get("k", 0)) % 2 == 0 else [["Norb", "Did you ring that?"], [Crane.WHO, "I rang THIS one. That one was already ringing."], ["Norb", "...That's what I said."]])
		_: return false
	if id == "@" + HERE: sub()["k"] = int(sub().get("k", 0)) + 1
	return true


## True if he'd rather come back.
static func _wait(s: Story) -> bool: return await Waits.hold(s, "It's the middle of the night. One push, and that's five people in their slippers. And it'd be ME standing here.", 8.0)


static func door(s: Story, lot: String) -> bool:
	if lot not in LOTS or late() and not Sides.on(SIDE.id): return false
	if late():
		await _wait(s)
		return true
	var g := s.g
	g.lock()
	if over():
		Sound.play("thud", -8.0, 1.5)
		await g.wait(0.7)
		await g.talk([[V, "Who is it?"], ["Norb", "It's me. I knocked."], [V, "We know! We're all listening! It's WONDERFUL!"]])
		g.loose()
		return true
	if not Sides.on(SIDE.id):
		g.loose()
		return false
	var i := 0 # nobody knocks the first time
	if int(sub().get("rang", 0)) == 0: await g.say("Norb", "\"THE DING-DONG DELUXE.\" It's got a button. I've never NOT pushed a button.")
	else:
		await g.say("Norb", "\"THE DING-DONG DELUXE.\" It's got a button. And there's a perfectly good door.")
		i = await g.ask(["Ring the bell", "Knock"])
	g.hush()
	var k := "rang" if i == 0 else "knocked"
	var n := int(sub().get(k, 0))
	sub()[k] = n + 1
	if i == 0:
		_dong()
		for q in 4:
			await g.wait(0.22)
			_dong(-10.0 - q * 4.0)
	else:
		Sound.play("thud", -8.0, 1.5)
		await g.wait(0.18)
		Sound.play("thud", -8.0, 1.5)
	await g.wait(0.6)
	await g.talk((RUNG if i == 0 else KNOCKED)[n % 3])
	if has(lot):
		await g.talk([[V, "No, it's still doing it! Try next door!"]])
		g.loose()
		return true
	await Crane.scene(g, ASKED[lot].talk)
	sub()[lot] = true
	g.loose()
	Sides.found(g, SIDE.id, ASKED[lot].found)
	if many() == LOTS.size(): await g.talk([["Norb", "That's five doors, and it went off at every one of them. While I was STANDING there."], ["Norb", "It knows when I'm coming. So I won't come. I'll already BE there."], ["Norb", "I need a hedge."]])
	return true


# ================================================================ the scenes

static func _flyer(g: Game) -> void:
	if over():
		g.bark("\"SOLVED. PLEASE KNOCK.\" I wrote that. She did the lettering.")
		return
	if Sides.on(SIDE.id):
		g.bark("\"IF IT'S YOU, STOP. IF IT ISN'T, HELP.\" It isn't me. So I'm helping.")
		return
	var p := g.place
	g.lock()
	await Crane.scene(g, [["Norb", "\"RINGING. ALL HOURS. NOBODY THERE. IF IT'S YOU, STOP. IF IT ISN'T, HELP.\""], [null, "ding"], ["Norb", "..."], ["Norb", "That was five bells. At once."]])
	var c := Crane.stand(p, p.things.sd_be_flyer.at + Vector3(-6.0, 0, 1.6), 90, HERE)
	await g.walk(c, p.nearest_free(g.norb.position + Vector3(-1.3, 0, 0.5)), 2.8)
	g.face(c, g.norb)
	g.face(g.norb, c)
	await g.talk([[Crane.WHO, "Good. You heard it too."], ["Norb", "I heard it first."], [Crane.WHO, "I'll start at that end, and you start at this one. If it rings, write it down."], ["Norb", "I always write it down."], [Crane.WHO, "I'm thinking wind."], ["Norb", "You'd have to be a very POLITE wind."]])
	g.loose()
	Sides.begin(g, SIDE.id)
	Crane.begin(SIDE.id)


const BOOKS := {"kind": "pairs", "title": "TWO NOTEBOOKS", "bits": true, "ask": "Every time it rang, and nobody was there. She's got a list, too. Where was she, when mine went off?",
	"left": ["It went in the middle of my sneeze.", "It went right after I said \"AHA\".", "It went while I was reading the mat.", "It went when I dropped my notebook."],
	"right": ["Rang. Heard a sneeze, far off. Male. Large.", "Rang. A voice said \"aha\". Very sure of itself.", "Rang. Somebody shouted \"WELCOME\".", "Rang. A thud, and somebody said \"it's fine\"."],
	"yes": ["She rang. And I sneezed. That's a coincidence.", "She rang again. And I'd just said... Hm.", "I was holding the mat. And she was at the other end. RINGING.", "Oh, no."],
	"no": ["No. I'd remember that. I was there.", "That's a different noise. I make a lot of noises.", "Not that one. Read hers again."],
	"last": "Every time mine went off, she'd just rung hers. And every time hers did..."}


static func _hedge(g: Game) -> void:
	var p := g.place
	var h: Vector3 = p.things.sd_be_hedge.at
	g.lock()
	p.drop(HERE)
	await g.walk(g.norb, p.nearest_free(h + Vector3(0.7, 0, -0.9)), 2.4)
	g.norb.sneaking = true
	g.norb.turn(PI)
	g.cam(h + Vector3(0, 0.4, -0.6), 5.4)
	await g.talk([["Norb", "Nobody can see me in here. I'm a hedge."], [Crane.WHO, "This one's taken."]])
	var c := Crane.stand(p, h + Vector3(-0.8, 0, -0.9), 90, HERE)
	c.sneaking = true
	g.face(g.norb, c)
	g.face(c, g.norb)
	await g.talk([["Norb", "How long have you been in here?"], [Crane.WHO, "Since the fifth door. It rang at every one of them, and I never touched it."], ["Norb", "That's what I'VE got!"], [Crane.WHO, "I wrote down everything I heard."], ["Norb", "So did I. I'll show you mine."]])
	g.norb.sneaking = false
	if await g.play(Turns.Pairs.new(BOOKS.duplicate(true))) <= 0.0:
		p.drop(HERE)
		g.cam_back()
		g.loose()
		return
	g.norb.sneaking = true
	g.face(g.norb, c)
	await g.talk([["Norb", "..."], [Crane.WHO, "..."], [Crane.WHO, "It's the same bell. All five of them."], ["Norb", "They got it in the same sale. You push one, and they all go."], [Crane.WHO, "So when I rang to ask who was ringing..."], ["Norb", "...I was at the other end. Asking who was ringing. By ringing."] if int(sub().get("rang", 0)) > 0 else ["Norb", "...I was at the other end. Telling them it wasn't me."],
		["Norb", "But who rang it first? Before us?"], [Crane.WHO, "The mailman. On Monday. He had a parcel for number three."], ["Norb", "And then everybody came out."], [Crane.WHO, "And went next door, to ask who rang."], ["Norb", "For a week."]])
	await g.wait(0.6)
	await g.talk([[Crane.WHO, "I've never had one where it was the detectives."], ["Norb", "Your name goes on it. It's your column."], [Crane.WHO, "It's your street. I couldn't take the credit."], ["Norb", "I'd hate to take it from you."]])
	var i := await g.ask(["Say it was swamp GAS", "Say it was US", "Say NOTHING"])
	g.hush()
	await g.talk([[["Norb", "Say it was swamp gas. The Sheriff won't mind. He'll be flattered."], [Crane.WHO, "I'll say it stopped. People love it when things stop."]], [["Norb", "We'll say it was us. Like grown-ups."], [Crane.WHO, "Page nine. Small. Under the tides."], ["Norb", "We haven't got any tides."], [Crane.WHO, "Exactly."]],
		[["Norb", "We say nothing. We walk out of this hedge, and we've never met."], [Crane.WHO, "There's a leaf on your hat."], ["Norb", "That's how I'll know you."]]][i])
	g.norb.sneaking = false
	c.sneaking = false
	await g.talk([["Norb", "Somebody's got to tell them to knock."], [Crane.WHO, "You go. I'll be right behind you."]])
	var d := at(p, "W5")
	g.cam(d + Vector3(1.6, 0.6, 1.4), 7.0)
	g.walk(c, p.nearest_free(d + Vector3(1.4, 0, 1.4)), 2.6)
	await g.walk(g.norb, p.nearest_free(d + Vector3(0, 0, 0.9)), 2.6)
	g.norb.turn(PI)
	await g.wait(0.7)
	_dong()
	g.norb.act = "one"
	for q in 4:
		await g.wait(0.25)
		_dong(-9.0 - q * 4.0)
	g.norb.act = ""
	await g.talk([["Norb", "..."], [Crane.WHO, "You rang it."], ["Norb", "It's a REFLEX!"], [V, "COMING!"], [Crane.WHO, "Hedge."]])
	g.walk(c, p.nearest_free(h + Vector3(-0.8, 0, -0.9)), 5.0)
	await g.walk(g.norb, p.nearest_free(h + Vector3(0.7, 0, -0.9)), 5.0)
	for q: Person in [g.norb, c]: q.sneaking = true
	g.cam(h + Vector3(0, 0.4, -0.6), 5.0)
	Sound.play("door")
	await g.wait(0.9)
	await g.talk([[V, "WHO'S THERE?"], ["Norb", "NOBODY!"], [V, "Oh. It's only nobody."]])
	await g.wait(1.0)
	for q: Person in [g.norb, c]: q.sneaking = false
	g.cam_back()
	g.loose()
	p.drop(HERE)
	Crane.finish(g, SIDE.id, 20, "Four dollars each, from five doors. One of them put in a doormat.")
	people(p)


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_be_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_be_flyer":
			m.size = Vector3(0.5, 1.3, 0.3)
			m.bar(Vector3.ZERO, Vector3(0, 1.4, 0), 0.03, Color("8a6a44")).at(Vector3(0, 1.08, 0.035), Vector3(0, 0, -3)).box(Vector3.ZERO, Vector3(0.62, 0.8, 0.012), Color("fbf4d0"))
			var l := ["RINGING.", "ALL HOURS.", "NOBODY", "THERE."] if int(o.get("n", 0)) == 0 else ["SOLVED.", "PLEASE", "KNOCK.", ""]
			for i in 4: if l[i] != "": m.say(Vector3(0, 0.27 - i * 0.17, 0.01), Vector3.ZERO, l[i], 0.13, Color("b83228") if i == 0 else Color("2a2622"))
			m.at()
		"sd_be_hedge":
			m.size = Vector3(3.0, 1.2, 0.8)
			for i in 9: m.ball(Vector3(-1.3 + i * 0.325, 0.5 + 0.06 * sin(i * 2.3), 0.05 * cos(i * 1.7)), Vector3(0.36, 0.56 + 0.05 * sin(i * 3.1), 0.4), Color("3f6a34").lightened(0.05 * (i % 3)), 20)
			m.box(Vector3(0, 0.1, 0), Vector3(2.7, 0.2, 0.5), Color("4a3a28"))
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the bells, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("crane")
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	Sides.put("sd_last", Sides.DONE)
	Sides.put(SIDE.id, Sides.WAITING)
	if not can(p):
		if Streets.STAGE >= 3: bad.call("one of the doors isn't there")
		return
	people(p)
	for id: String in ["sd_be_flyer", "sd_be_hedge"]: if p.path(g.norb.position, p.nearest_free(p.things[id].at)).is_empty(): bad.call("he can't get to %s" % id)
	Sides.nip(g, p.things.sd_be_flyer.at + Vector3(0, 0, 1.3))
	await s.use("sd_be_flyer")
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	G.follow = SIDE.id
	if Hours.whole():
		g.set_hour(3.0, true) # they're all in bed
		s.right = 1
		await s.use("hs_k_W3")
		if many() > 0 or int(G.hour) != 3 or "morning" not in note().hint: bad.call("he got them all up")
		s.right = -1
		await s.use("hs_k_W3")
		if many() > 0 or late(): bad.call("he can't wait for the morning")
	for k: String in LOTS:
		if not note().at.begins_with("hs_k_") or has(note().at.trim_prefix("hs_k_")): bad.call("he isn't sent to a door")
		g.norb.position = p.nearest_free(at(p, k) + Vector3(0, 0, 1.2))
		_t = 1.0
		_next = 0.0
		tick(g, 0.1)
		await s.use("@" + HERE)
		await s.use("hs_k_" + k)
		if not has(k): bad.call("nobody's in at %s" % k)
		await s.use("hs_k_" + k)
	if note().at != "sd_be_hedge": bad.call("he isn't sent to the hedge")
	await s.use("sd_be_hedge")
	if not over() or p.folk.has(HERE) or g.norb.sneaking: bad.call("it isn't over")
	await s.use("hs_k_W5")
	await s.use("sd_be_flyer")
	await s.use("sd_be_hedge")
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT it's only nobody")
	G.extra.erase("sides")
	G.extra.erase("crane")

class_name SmallGuest
extends RefCounted
## Somebody very small has come to the door, and hasn't stopped at it. He walks round the basement, he has a look at everything,
## and he goes home. Nobody knows whose he is. Every time it's a different tour. Talk to him while he's looking at something.

const KID := "Somebody Small"
const LOOKS := {KID: {"skin": "d8a078", "hair": "3a2a22", "hair_style": "short", "top": "e8c83a", "pat": 16, "legs": "4a5a8a", "shorts": true, "shoes": "d84a4a", "tall": 0.5}}
const NAMES := {KID: "ffd86a"}
const EVERY := 1300.0 # seconds between visits
const CUT := 500.0 # and after one that Norb walked out on
const MEDALS := {"smallguest": ["Open House", "Nobody let him in. Nobody EVER lets him in. He's just in.", "Show somebody small around the basement, three times."]}

## [what he's looking at, what he says, how it goes if he's talked to]
const TOUR := [
	["pc", "Is that a TV?", [["Norb", "It's a COMMAND CENTER."], [KID, "Has it got cartoons?"], ["Norb", "..."], ["Norb", "It's got two."]]],
	["minifridge", "You've got a small fridge.", [["Norb", "It's a full size fridge. For a basement."], [KID, "I'm small too."], ["Norb", "...It's a very good size to be."]]],
	["cork", "Who did all the string?", [["Norb", "I did. It all CONNECTS."], [KID, "We did that with yarn. You get a sticker."], ["Norb", "What KIND of sticker?"], [KID, "A frog."], ["Norb", "...I've been doing this for nothing."]]],
	["toys", "Can I play with these?", [["Norb", "They're COLLECTIBLES. You don't play with them. You LOOK at them."], [KID, "Is that why they're sad?"], ["Norb", "..."], ["Norb", "Ten minutes. SUPERVISED."]]],
	["radio", "What's this one do?", [["Norb", "It listens to the stars."], [KID, "What do they say?"], ["Norb", "\"Ksssshhhh.\""], [KID, "My baby sister says that."], ["Norb", "...How LONG has she been saying it?"]]],
	["treadmill", "What's this for?", [["Norb", "It's for clothes."], [KID, "It's got a button."], ["Norb", "We don't press the button."], [KID, "What happens?"], ["Norb", "The clothes leave."]]],
	["washer", "It's looking at me.", [["Norb", "It's a WASHING machine."], [KID, "What's it washing?"], ["Norb", "Nothing. It's been off since Sunday."], [KID, "Then why's it looking?"], ["Norb", "...I'll put a towel over it."]]],
	["bed", "You've got a spaceship bed.", [["Norb", "It's an ADULT spaceship bed."], [KID, "I had one. I got too big."], ["Norb", "That's not a thing that HAPPENS to you. That's a thing you allow."]]],
	["redphone", "Hello? ...It's for you.", [["Norb", "WHO is it?"], [KID, "It's nobody."], ["Norb", "Did they SAY they were nobody?"], [KID, "They went \"mmmmmm\"."], ["Norb", "That's them. That's THEM."]]],
	["gamechair", "This is my chair now.", [["Norb", "That's the throne."], [KID, "It goes around."], ["Norb", "I know it goes around."], [KID, "You do it, then."], ["Norb", "..."], [KID, "You went around really good."], ["Norb", "I've had years."]]],
	["oldtrophies", "Did you win?", [["Norb", "I TOOK PART."], [KID, "My mom says that's when you lose."], ["Norb", "It's when you lose with a LID on it."]]],
	["litter", "You've got a sandbox!", [["Norb", "That's NOT a sandbox."], [KID, "There's somebody in it."], ["Norb", "He's busy. We don't look at him when he's busy."]]],
	["boiler", "Is that the monster?", [["Norb", "That's the boiler. The monster's a different corner."], [KID, "Okay."], ["Norb", "You're very calm about it."], [KID, "I've got one too. He's called Dennis."]]],
	["pizza", "You live like a birthday.", [["Norb", "..."], ["Norb", "That's the nicest anybody's ever PUT it."]]],
	["comics", "Can you read all of these?", [["Norb", "I've read them all. Twice. In gloves."], [KID, "I can read \"cat\"."], ["Norb", "That's where I started. Look at me now."], [KID, "..."], ["Norb", "You don't have to look for that long."]]],
	["poster", "\"They're out.\"", [["Norb", "\"They're out there.\""], [KID, "When are they back?"], ["Norb", "..."], ["Norb", "I've had it up for sixteen years. I've never thought to ask."]]],
	["crate89", "Are there that many in it?", [["Norb", "That many WHAT?"], [KID, "It says one thousand nine hundred and eighty nine."], ["Norb", "That's the year."], [KID, "I don't have a year. I've got a Tuesday."]]],
]
## What he thinks of it, on the way out: hardly shown round, shown some of it, shown all of it.
const SAYS := [
	[[KID, "It's dark."], [KID, "Bye."]],
	[[KID, "It's good. It smells like a dog."], ["Norb", "We don't HAVE a dog."], [KID, "Okay. Bye."]],
	[[KID, "When I'm big, I'm going to live in a basement."], ["Norb", "..."], ["Norb", "You'll want to start saving for the fizz."], [KID, "Bye, basement man."]]]
const FACTS := [["@Somebody Small", "You're standing next to an expert. Don't lean on anything."], ["@Somebody Small", "When I was your size, I was bigger. They don't make sizes like that now."], "A child asks three hundred questions a day. I've kept mine up."]

static var now := {} # the visit that's going on. If he goes upstairs, it's over


static func box() -> Dictionary: return Extras.box("smallguest")
static func num(k: String) -> int: return int(box().get(k, 0))


static func people(p: Place) -> void:
	now = {}
	if p.key != "basement": return
	for i in mini(num("rocks"), 5):
		var id := "sg_rock%d" % i
		if not p.things.has(id): p.put("sg_rock", 1.35, 3.98 + i * 0.22, 60 + i * 12, {"n": i}, {"id": id, "name": "A rock", "look": ["He gave me this. It's a rock. I've had it tested. It's a rock.", "Another one. This one's got a face. He says it was already on it.", "It's the same as the first one. He says it's its mother.", "This one's a potato. I haven't SAID anything.", "It's painted gold. He said, \"It's for your hat.\" It weighs four pounds."][i], "reach": 1.2, "free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "sg_rock": return false
	var c: Color = [Color("8a8a90"), Color("a09488"), Color("9a9aa2"), Color("b08a58"), Color("e8b83a")][int(o.get("n", 0)) % 5]
	m.ball(Vector3(0, 0.07, 0), Vector3(0.1, 0.07, 0.085), c, 0, 0.0)
	if int(o.get("n", 0)) > 0:
		for x: float in [-0.035, 0.035]: m.ball(Vector3(x, 0.1, 0.07), Vector3(0.018, 0.018, 0.012), Color.WHITE).ball(Vector3(x, 0.1, 0.082), Vector3(0.008, 0.008, 0.006), Color.BLACK)
	return true


static func tick(g: Game, dt: float) -> void:
	if not now.is_empty():
		_go(g, dt)
		return
	if g.robot or not Clients.now.is_empty() or g.place.key != "basement" or G.hero != "Norb" or G.special != "" or G.chapter < 2 or not g.story.cases_open() or g.story.now.get("no_cases", false) or g.story.now.get("id", "") == "card" or not g.guards.is_empty() or g.ui.toasts.get_child_count() > 0: return
	if not box().has("next"): box()["next"] = G.seconds + 45.0
	if G.seconds >= float(box().next) and g.hour > 7.0 and g.hour < 20.5: start(g)


static func start(g: Game) -> void:
	var p := g.place
	var used: Array = box().get("used", [])
	var l := TOUR.filter(func(q: Array) -> bool: return p.things.has(q[0]) and q[0] not in used)
	if l.size() < 5:
		used = []
		l = TOUR.filter(func(q: Array) -> bool: return p.things.has(q[0]))
	l.shuffle()
	var far := l.filter(func(q: Array) -> bool: return p.things[q[0]].at.x > 10.0) # round the corner, where he's harder to keep an eye on
	l = l.filter(func(q: Array) -> bool: return q not in far).slice(0, 4)
	if not far.is_empty(): l.insert(2, far[0])
	for q: Array in l: used.append(q[0])
	box()["used"] = used
	box()["next"] = G.seconds + CUT
	now = {"g": g, "at": p, "l": l, "i": -1, "wait": 3.2, "path": PackedVector3Array(), "shown": 0, "said": false, "kid": null}
	Sound.play("ding")
	g.bark(Fresh.of(["That's the front door. Mom'll get it.", "That's the door. It's not for me. It's NEVER for me.", "Somebody's knocking. Mother's got her shoes on. She'll go.", "Someone's at the door. If it's for me, I'm a rumor.", "Knocking. Three knocks. That's a person with plans."]) if num("n") == 0 else "That's the front door. That's a very LOW knock.")


static func _go(g: Game, dt: float) -> void:
	if now.at != g.place or now.kid != null and not is_instance_valid(now.kid):
		now = {}
		return
	now.wait -= dt
	if now.kid == null:
		if now.wait > 0.0: return
		var s: Vector3 = g.place.nearest_free(g.place.spots["stairs"])
		now.kid = g.place.person(KID, s.x, s.z, 270)
		now.wait = 2.6
		Sound.play("steps")
		g.bark("Hi.", now.kid)
		return
	var kid: Person = now.kid
	if g.busy > 0: # he's being spoken to
		kid.speed = 0.0
		return
	if not now.path.is_empty():
		var d: Vector3 = (now.path[0] - kid.position) * Vector3(1, 0, 1)
		if d.length() < 0.12:
			now.path.remove_at(0)
			if now.path.is_empty(): _there(g)
			return
		kid.position += d.limit_length(1.9 * dt)
		kid.speed = 1.9
		kid.turn(atan2(d.x, d.z))
		g.place.things["@" + KID]["at"] = kid.position
		return
	kid.speed = 0.0
	if now.wait > 0.0: return
	if now.i >= now.l.size():
		_leave(g)
		return
	now.i += 1
	now.said = false
	var to: Vector3 = g.place.spots["stairs"] if now.i >= now.l.size() else g.place.things[now.l[now.i][0]].at * Vector3(1, 0, 1)
	now.path = g.place.path(kid.position, g.place.nearest_free(to))
	now.wait = 0.0
	if now.path.is_empty(): _there(g)


static func _there(g: Game) -> void:
	var kid: Person = now.kid
	if now.i >= now.l.size():
		now.wait = 0.4
		return
	kid.face_to(g.place.things[now.l[now.i][0]].at)
	g.bark(now.l[now.i][1], kid)
	if kid.position.x > 10.0 and g.norb.position.x < 10.0: g.bark("He's gone around the corner.")
	now.wait = 7.5


## For the box in the corner, like the things in the street (trouble.gd).
static func says() -> Array:
	if now.is_empty() or now.kid == null or now.at != Game.me.place: return ["", ""]
	return ["Somebody small", "Talk to him when he stops to look at something."]


static func wants(id: String) -> bool:
	return id == "@" + KID and not now.is_empty() and now.i >= 0 and now.i < now.l.size() and not now.said and now.path.is_empty()


static func hello(s: Story, who: String) -> bool:
	if who != KID: return false
	var g := s.g
	g.face(g.place.folk[KID], g.norb)
	if not wants("@" + KID):
		await g.talk([[["Norb", "Does your mother know you're here?"], [KID, "She's outside."], ["Norb", "Does she know you're inside?"], [KID, "She's outside."]], [["Norb", "Whose ARE you?"], [KID, "I'm mine."]], [["Norb", "You can't just walk INTO people's houses."], [KID, "I did, though."]], [["Norb", "Can I HELP you?"], [KID, "No, thank you."]]].pick_random())
		return true
	now.said = true
	now.shown += 1
	now.wait = 1.0
	await g.talk([[KID, now.l[now.i][1]]] + now.l[now.i][2])
	return true


static func _leave(g: Game) -> void:
	var n: int = now.shown
	var kid: Person = now.kid
	now = {}
	box()["n"] = num("n") + 1
	box()["next"] = G.seconds + EVERY
	kid.face_to(g.norb.position)
	var gift := n >= 3
	await g.talk(SAYS[2 if n >= 4 else 1 if n >= 2 else 0] + ([[KID, "This is for you."], ["Norb", "...It's a rock."], [KID, "Yes."]] if gift else []))
	Sound.play("steps")
	if g.place.folk.has(KID): g.place.drop(KID)
	if gift:
		box()["rocks"] = num("rocks") + 1
		people(g.place)
		G.nerve = minf(1.0, G.nerve + 0.2)
		if num("rocks") <= 5: G.cred += 1
	if num("n") == 1: await g.talk([["Mom", "Who was that, sweetie?"], ["Norb", "I thought YOU let him in."], ["Mom", "I thought he was one of yours."]])
	else: g.bark(Fresh.of(["He never wipes his feet. ...Neither do I.", "He's shorter than last time. Or I'm taller.", "I should lock that door. ...I'm not GOING to.", "He knocked. Nobody's making him. He just does.", "I've put the good chair out. I'm not going to mention it."]))
	if gift: g.ui.toast("A present" if num("rocks") <= 5 else "Another rock", "It's by the little fridge. It's a rock." if num("rocks") <= 5 else "I've put it with the others. It's a quarry.", UI.AMBER)
	Medals.give(g)


static func medal(id: String) -> bool: return id == "smallguest" and num("rocks") >= 3


static func robot(g: Game) -> void:
	await g.go("basement", "room")
	for q: Array in TOUR:
		if not g.place.things.has(q[0]): push_error("ROBOT FAILED: there's no %s" % q[0])
		elif g.place.path(g.place.nearest_free(g.place.spots["stairs"]), g.place.nearest_free(g.place.things[q[0]].at * Vector3(1, 0, 1))).is_empty(): push_error("ROBOT FAILED: he can't get to the %s" % q[0])
	for visit in 4: # shown round, three times, and left to it once
		start(g)
		for i in 9000:
			if now.is_empty(): break
			if visit < 3 and wants("@" + KID): await hello(g.story, KID)
			if now.is_empty(): break
			await _go(g, 0.05)
		if not now.is_empty(): push_error("ROBOT FAILED: he never leaves")
		for i in 30: await g.get_tree().process_frame
	if num("rocks") != 3 or num("n") != 4: push_error("ROBOT FAILED: %d rocks, %d visits" % [num("rocks"), num("n")])

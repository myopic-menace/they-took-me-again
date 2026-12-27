class_name Office
extends RefCounted
## SPOILERS. An office downtown, in the comic shop that shut after issue one: the biggest thing in the game to save for. The terms go up on
## the door in chapter six. It takes the top rank, a letter from each of the clients who came down to the basement, and the money, in three
## goes. The place gets a bit further along with each. Nothing in the story ever needs it.
##
## After that it's his. The clients who wouldn't be seen in a basement come here (clients.gd), and in between, people walk in with
## something small: ASKS. Each of them once, a few minutes apart, and the last of them's his mother.
##
## Extras.box("office"): "read" he's seen the terms, "paid" how many of PARTS, "mine", "asked" {id: 1}, "next" when somebody may walk in.

const PLACES := {"of_office": {"door": "in", "out": "of_out", "zoom": 11.0, "clock": "OPEN", "notes": [[14, 7, "MY office"], [5.6, 7, "They wait here"]]}}
const FROM := 6 # chapter
const PARTS := [300, 400, 500] # dollars on the regular level: about what the second half of the cases pays
const NEED := 420 # credibility: The Authority, whatever ranks come after it
const EASE := [0.75, 1.0, 1.15, 1.3]
const DOOR := "sh_cm_door"
const REST := 420.0
const PAY := 6
const SHARP := 2 # and this much more if he's right straight off
const MEDALS := {
	"of_mine": ["A Door With My Name On", "It's got a lock, and a mat. I've wiped my feet on it twice. Once was to see what it's like.", "Rent the office downtown."],
	"of_asks": ["Walk-Ins Welcome", "Everybody who's walked in has walked out knowing. That's more than I can say for school.", "Help everybody who walks into the office."]}
const FACTS := [["of_office", "A comic shop's got no clock in it. Nor's a casino. I'm just putting those next to each other."], ["of_office", "The Post Office says I exist at two addresses now. I've doubled."]]

## Who, what they say (Norb's the other one), his three answers, which it is, what they say to the wrong ones, and what comes after.
const ASKS := [
	{"id": "hay", "who": "Gus", "say": [["Gus", "Something's been eating my hay."], ["Norb", "What've you got in the field?"], ["Gus", "Cows."]],
		"q": ["It's the sky", "It's the cows", "It's another farmer"], "right": 1, "no": ["Sky's got its own.", "", "He's got his own hay. It's better."], "after": [["Gus", "Huh."], ["Gus", "All of 'em?"]]},
	{"id": "shadow", "who": "Regular Steve", "say": [["Regular Steve", "MY SHADOW HAS BEEN STOLEN. I HAD IT AT BREAKFAST."], ["Norb", "What time did you notice?"], ["Regular Steve", "THE SUN WAS DIRECTLY ABOVE MY HAT."]],
		"q": ["Somebody's collecting them", "You're standing on it", "You've left it at home"], "right": 1, "no": ["THEN WHY HAS HE LEFT YOURS.", "", "I LOOKED. THERE WAS ONLY THE LAMPS'."], "after": [["Regular Steve", "WILL IT COME OUT."], ["Norb", "At about four."], ["Regular Steve", "I WILL WAIT. I HAVE BROUGHT IT A SANDWICH."]]},
	{"id": "tape", "who": "Kiran", "say": [["Kiran", "There's a guy on my security tape, man. Every night. He tries the door."], ["Norb", "What time?"], ["Kiran", "One minute after I lock it."], ["Norb", "And where are you?"], ["Kiran", "Outside. I've just locked it."]],
		"q": ["It's you. You're checking", "He's hiding behind you", "The tape's from tomorrow"], "right": 0, "no": ["", "I turned around, man. He turned around.", "It's got last week's haircut on it."], "after": [["Kiran", "..."], ["Kiran", "He IS wearing my jacket. I thought that was part of it."]]},
	{"id": "toast", "who": "Some Kid", "say": [["Some Kid", "Somebody ate my homework."], ["Norb", "Have you got a dog?"], ["Some Kid", "No."], ["Norb", "What was it on?"], ["Some Kid", "Toast."], ["Norb", "I mean what was it about?"], ["Some Kid", "It was about toast."]],
		"q": ["Your teacher. She was hungry", "It's still out there", "You did. It was toast"], "right": 2, "no": ["She's gluten free. It's on the board.", "How far can it get?", ""], "after": [["Some Kid", "I was only checking it."]]},
	{"id": "note", "who": "Mr. Underhill", "say": [["Mr. Underhill", "I've had a letter. It says, \"I know it was you.\""], ["Norb", "Was it?"], ["Mr. Underhill", "I took a dish back. I'd washed it. I left it on her step, and I ran."], ["Norb", "Is it signed?"], ["Mr. Underhill", "\"Come to supper.\""]],
		"q": ["It's blackmail", "It's a thank-you note", "It's from the dish"], "right": 1, "no": ["For how much? She's put \"six thirty.\"", "", "It was a very ordinary dish."], "after": [["Mr. Underhill", "There wasn't a flower on it. They've usually got a flower on."], ["Mr. Underhill", "...What does one wear?"]]},
	{"id": "help", "who": "Brad", "say": [["Brad", "Bro, there's a tiny guy in my dashboard. He keeps saying, \"They're lying to you.\""], ["Norb", "All the time?"], ["Brad", "Just at night. Just when I've got the radio on."], ["Norb", "...What station?"]],
		"q": ["That's my show, Brad", "He's trapped. Get a screwdriver", "It's the engine"], "right": 0, "no": ["", "I took the dash off, bro. It's just more dash.", "It said \"stay awake.\" Engines don't say that."], "after": [["Brad", "That's YOU?"], ["Brad", "...You're pretty good, bro. I've been driving around the block."]]},
	{"id": "bell", "who": "Gladys", "say": [["Gladys", "We got a call to go to 40 Butter Street, at four. We took both trucks. There wasn't any fire."], ["Norb", "How did the call come in?"], ["Gladys", "In an envelope. It had a balloon on it."]],
		"q": ["It's a trap. They wanted the trucks", "It put itself out", "It was a birthday party"], "right": 2, "no": ["They did want the trucks. They wanted to sit in them.", "There were candles, and those were out by five past.", ""], "after": [["Gladys", "They did say, \"You came!\""], ["Gladys", "...I put out his cake."]]},
	{"id": "mom", "who": "Mom", "free": true, "say": [["Mom", "I've lost something, hon. They said you're the one to see."], ["Norb", "What does it look like?"], ["Mom", "He's about so high. He's got a hat. I used to have him downstairs."]],
		"q": ["He's right here", "He's been working", "He'll be home for supper"], "right": 2, "no": ["I can see that, hon.", "I can see that, too. It's a lovely desk.", ""], "after": [["Mom", "What time?"], ["Norb", "...Six."], ["Mom", "It's meatloaf."]]},
]


static func box() -> Dictionary: return Extras.box("office")
static func paid() -> int: return int(box().get("paid", 0))
const CHAIR := Vector2(14.2, 5.05) # behind his own counter

static func mine() -> bool: return box().has("mine")
static func on() -> bool: return G.hero == "Norb" and G.special == "" and (G.chapter >= FROM or box().has("read"))
static func price(n: int) -> int: return int(round(PARTS[n] * EASE[Settings.level] / 5.0)) * 5
static func total() -> int: return range(PARTS.size()).reduce(func(a: int, i: int) -> int: return a + price(i), 0)


## The ones who come down to the basement each write him a letter, once he's closed theirs.
static func writers() -> Array: return Clients.every().filter(func(c: Dictionary) -> bool: return not c.client.has("office"))
static func letters() -> int: return writers().filter(func(c: Dictionary) -> bool: return Clients.done(c.id)).size()
static func known() -> bool: return G.cred >= NEED


static func place(key: String, p: Place) -> void:
	if key != "of_office": return
	var f := {"free": true}
	p.size_up(key, 24, 19, Color("8a8680"), 13)
	p.ground(0, 15, 24, 4, Color("4a4a50"), 7)
	p.house("of", 3, 3, 17, 9, {"roof": "flat", "c": "6a5a8a", "p": 2, "rc": "3a3448"})
	p.room("of", "The waiting room", 3, 3, 5, 9, Color("d8c8a0"), 5, Color("5a4a8a"), 0)
	p.room("of", "The office", 8, 3, 12, 9, Color("8a5aa0"), 4, Color("4a3f7a"), 0)
	p.door(5, 12, 0, {"c": "3a2a20"})
	p.door(8, 7, 1, {"c": "4a3020"})
	p.window(10, 12, 0, 3)
	p.window(15, 12, 0, 3)
	for x: float in [2.0, 12.6, 21.6]: p.put("lamppost", x, 14.6)
	p.put("of_street", 8.4, 14.4, 0, {}, Places.u("of_out", "Custard Street", "", {"reach": 1.8}))
	p.put("board", 14.0, 3.1, 0, {"t": "ISSUE ONE", "w": 5.0, "h": 0.8, "c": "e8b83a", "tc": "b8283a", "px": 0.5, "y": 2.2, "glow": "ffe080"}, f)
	for i in 6: p.put("of_rack", 9.2 + i * 1.5, 3.4, 0, {"n": i}, Places.u("of_rack%d" % i, "A rack", "") if i in [0, 5] else {})
	p.put("of_counter", 14.2, 6.2, 0, {"c": "d84a3a"}, Places.u("of_desk", "My desk", ""))
	p.put("gamechair", 14.2, 5.0, 180, {}, f)
	p.put("beanbag", 12.8, 8.6, 160, {"c": "3a8ad8"})
	p.put("beanbag", 15.4, 8.8, 200, {"c": "e8a83a"})
	for i in 4: p.put("of_longbox", 16.6 + i * 0.62, 5.2, 0, {"n": i})
	p.put("of_hero", 18.6, 9.2, 0, {}, Places.u("of_hero", "A man in a cape", ""))
	p.put("lavalamp", 8.8, 3.9, 0)
	p.put("poster", 8.08, 5.0, 90, {"art": "ufo", "t": "THEY'RE OUT THERE"}, f)
	p.put("poster", 8.08, 10.2, 90, {"c": "b8283a", "t": "NO.\n1", "px": 0.4, "tc": "ffe080"}, f)
	p.put("arcade", 9.0, 11.2, 90)
	p.put("rug", 14.2, 8.4, 0, {"w": 5.0, "d": 3.2, "c": "e8b83a"})
	p.put("beanbag", 4.2, 5.6, 90, {"c": "58b858"})
	p.put("of_rack", 5.0, 3.4, 0, {"n": 7})
	p.put("of_longbox", 7.2, 3.8, 0, {"n": 6})
	p.put("bench", 3.7, 8.2, 90)
	p.put("bulb", 14.0, 7.4, 0, {"lc": "fff0e0", "e": 1.1, "r": 9.0}, f)
	p.put("bulb", 5.4, 7.0, 0, {"lc": "fff0e0", "e": 0.9, "r": 6.0}, f)
	p.spots = {"in": Vector3(5.6, 0, 9.4), "door": Vector3(5.5, 0, 11.2), "seat": Vector3(14.1, 0, 7.6)}


## The shelf by the counter: something from each of the clients. And, out on Custard Street, how far along the place is.
static func people(p: Place) -> void:
	if p.key == "of_office":
		var l := Clients.every().map(func(c: Dictionary) -> int: return 1 if Clients.done(c.id) else 0)
		if p.things.has("of_shelf"): p.remove("of_shelf")
		p.put("of_shelf", 19.3, 7.0, 270, {"has": l}, Places.u("of_shelf", "The shelf", ""))
	if p.key != "pudding" or not p.things.has(DOOR): return
	var now := -1 if not on() else paid()
	if p.has_meta("of_front") and int(p.get_meta("of_front")) == now: return
	p.set_meta("of_front", now)
	var old: Variant = p.get_meta("of_front_node") if p.has_meta("of_front_node") else null
	if is_instance_valid(old): (old as Node).queue_free()
	if now < 0: return
	var at: Vector3 = p.things[DOOR].at
	p.set_meta("of_front_node", p.put("of_front", at.x, at.z, 0, {"paid": now}, {"free": true})) # nothing to press: the door's the thing


static func verb(id: String) -> String:
	if id == DOOR and on(): return "Go in" if mine() else "Read the terms" if not ready() else "Pay $%d" % price(paid())
	return {"of_out": "Out to Custard Street", "of_desk": "Sit down", "of_shelf": "Look at the shelf", "of_hero": "Say hello", "of_rack0": "Look through the rack", "of_rack5": "Look through the rack"}.get(id, "")


static func ready() -> bool: return box().has("read") and known() and letters() >= writers().size() and not mine()
static func wants(id: String) -> bool: return id == DOOR and on() and not mine() and (not box().has("read") or ready() and Purse.cash() >= price(paid()))


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		DOOR:
			if not on(): return false
			if mine():
				Sound.play("door")
				await g.go("of_office", "in", 0.0)
				g.ui.fade(0.0, 0.4)
			else: await terms(s)
		"of_out":
			Sound.play("door")
			await g.go("pudding", "sh_cm", 0.0)
			g.ui.fade(0.0, 0.4)
		"of_desk":
			g.lock()
			if g.norb.pose != "sit":
				await g.walk(g.norb, g.place.nearest_free(Vector3(CHAIR.x, 0, CHAIR.y)))
				g.norb.position = Vector3(CHAIR.x, 0, CHAIR.y)
				g.norb.turn(0.0, true)
				g.norb.pose = "sit"
			g.loose()
			g.bark(Fresh.of(["It's got my name on it. It's got an exclamation point. I've never had one of those.", "This is where they ask me things. I've put a pencil here. It's very sharp.", "I'm sitting at a counter in a closed comic shop. I've never been so official.", "There's a drawer. There's meatloaf in the drawer."]))
		"of_shelf": g.bark("There's room on it for six. I'll need something from everybody." if Clients.every().all(func(c: Dictionary) -> bool: return not Clients.done(c.id)) else Fresh.of(["It's something from everybody who ever asked. I dust it. I don't dust anything else.", "People think you get paid in money. That's just the part that folds."]))
		"of_hero": g.bark(Fresh.of(["He's cardboard. He's got one leg behind him, like he's leaving. He's been leaving since they opened.", "He came with the place. He was here first, so I ask him things. He's a very good listener. He's flat.", "\"No. 1.\" No. 1 of what? There was only ever the one."]))
		"of_rack0", "of_rack5": g.bark(Fresh.of(["It's all issue one. Nobody in here ever finds out what happens.", "\"To be continued.\" It wasn't.", "This one ends with him hanging off a building. That was years ago. He must be so tired."]))
		_: return false
	return true


static func terms(s: Story) -> void:
	var g := s.g
	g.lock()
	if not box().has("read"):
		box()["read"] = 1
		await g.talk([["Norb", "\"FOR RENT. One shop. Would suit one careful person.\""], ["Norb", "I'm the most careful person I know. I've got a lock on my soap."],
			["Norb", "\"$%d, in three parts. The tenant must be the authority on something. The tenant must have %s letters saying so. FIRST PUDDING SAVINGS.\"" % [total(), ["no", "one", "two", "three", "four", "five", "six"][writers().size()]]],
			["Norb", "My own front door. Nobody'd have to go through my mother."]])
	if not known() or letters() < writers().size():
		var l: Array = []
		if not known(): l.append("They'll want an authority. I'm \"%s.\" It's on my cabinet. So that's %d more credibility." % [Standing.RANKS[Standing.rank()][1], NEED - G.cred])
		if letters() < writers().size(): l.append("They want letters from people who came to MY door. I close the case, and I get a letter. I've got %d. They want %d." % [letters(), writers().size()])
		await g.talk(l.map(func(t: String) -> Array: return ["Norb", t]))
		Purse.want("the office", price(0))
		g.loose()
		return
	var n := paid()
	var i := 1
	if Purse.cash() >= price(n):
		s.right = 0
		i = await g.ask(["Pay $%d. That's part %d of three" % [price(n), n + 1], "Not yet"])
		s.right = -1
	else:
		await g.talk([["Norb", ["The first part's $%d. That's more than I've got. I'd have to find that a dollar at a time.", "The lights are $%d. I'll have to come back when I can afford to see.", "The sign's $%d. It's the last part. I can wait. I've waited in worse places."][n] % price(n)]])
		Purse.want("the office", price(n))
	if i == 0 and Purse.spend(price(n), "the office"):
		Sound.play("paper")
		box()["paid"] = n + 1
		if n + 1 < PARTS.size():
			people(g.place)
			Purse.want("the office", price(n + 1))
			await g.talk([[["Norb", "I put it through the slot. I heard it land. It's a very expensive sound."], ["Norb", "\"LEASED,\" it says now. It doesn't say who to. *I* know."]], [["Norb", "The lights are on. They're buzzing."], ["Norb", "There's a counter in there. I can see where I'm going to sit."]]][n])
		else: await _keys(s)
	G.save()
	g.loose()


## The last of it. The bank comes out in person, and somebody's gotten there before him.
static func _keys(s: Story) -> void:
	var g := s.g
	var at: Vector3 = g.place.nearest_free(g.norb.position + Vector3(1.3, 0, 0.3))
	var who := g.place.person("Marlene", at.x, at.z, 270)
	g.face(who, g.norb)
	g.face(g.norb, who)
	await g.talk([["Marlene", "I saw it come through the slot, dear. I ran. I haven't run since the merger."], ["Marlene", "Sign here. You can keep the pen."], ["Norb", "It hasn't got a chain on it."], ["Marlene", "No, dear. That's trust."],
		["Norb", "Do I get a receipt?"], ["Marlene", "You get a shop."]])
	box()["mine"] = 1
	box()["next"] = G.seconds + 150.0
	Extras.box("purse").erase("want")
	if is_instance_valid(who): g.place.drop("Marlene")
	Sound.play("door")
	await g.go("of_office", "in", 0.0)
	var mom := g.place.person("Mom", 13.2, 7.7, 250)
	g.ui.fade(0.0, 0.8)
	await g.walk(g.norb, g.place.nearest_free(Vector3(11.4, 0, 7.8)))
	g.face(mom, g.norb)
	g.face(g.norb, mom)
	await g.talk([["Norb", "Mom? It's locked. I've got the only key."], ["Mom", "I know, hon. I've been here since two."], ["Norb", "They left everything. They left the racks."], ["Mom", "I had the counter painted."], ["Norb", "..."], ["Norb", "It says \"NORB!\""], ["Mom", "The man charges by the letter. I got you the good one at the end."], ["Mom", "I'll get out of your way, hon. Somebody might come in."]])
	await g.walk(mom, g.place.nearest_free(g.place.spots["door"]))
	if g.place.folk.has("Mom"): g.place.drop("Mom")
	Sound.play("door")
	Sound.play("win")
	g.ui.toast("The office is yours", "Some people won't come to a basement. They'll come here. So will anybody with a small thing on their mind.", UI.AMBER)


# ================================================================ the ones who just walk in

static func asked() -> Dictionary:
	if not box().get("asked") is Dictionary: box()["asked"] = {}
	return box()["asked"]


static func due() -> Dictionary:
	if not mine() or G.seconds < float(box().get("next", 0.0)): return {}
	var l := ASKS.filter(func(a: Dictionary) -> bool: return not asked().has(a.id))
	return {} if l.is_empty() else l[0]


## The robot's never wrong. He might be.
static func hear(s: Story, a: Dictionary) -> void:
	var g := s.g
	g.lock()
	await g.talk(a.say)
	var tries := 0
	while true:
		s.right = a.right
		var i := await g.ask(a.q)
		s.right = -1
		if i == a.right: break
		tries += 1
		await g.talk([[a.who, a.no[i]]])
	await g.talk([["Norb", a.q[a.right] + "."]] + a.after)
	g.loose()
	asked()[a.id] = 1
	box()["next"] = G.seconds + REST
	if not a.has("free"): Purse.earn(g, PAY + (SHARP if tries == 0 else 0), "for an answer")
	G.save()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var c := Color(o.get("c", "4a2a18"))
	var n := int(o.get("n", 0))
	match kind:
		"of_rack":
			m.size = Vector3(1.3, 1.6, 0.5)
			m.box(Vector3(0, 0.8, -0.18), Vector3(1.3, 1.6, 0.06), Color("e8e4e0"))
			var hues := ["d84a3a", "3a8ad8", "e8b83a", "58b858", "9a5ac8", "e87a3a", "38b8b0"]
			for r in 4:
				m.box(Vector3(0, 0.22 + r * 0.38, -0.02), Vector3(1.3, 0.05, 0.22), Color("b8b4c0"))
				for i in 4:
					if (i * 3 + r * 5 + n * 2) % 5 == 0: continue
					var h := Color(hues[(i + r * 2 + n) % 7])
					m.at(Vector3(-0.47 + i * 0.315, 0.41 + r * 0.38, -0.04), Vector3(-12, 0, 0)).box(Vector3(0, 0, 0), Vector3(0.27, 0.34, 0.02), h).box(Vector3(0, 0.1, 0.012), Vector3(0.22, 0.07, 0.01), Color("fff0c8")).ball(Vector3(0, -0.05, 0.012), Vector3(0.07, 0.08, 0.01), Color(hues[(i + r + n + 3) % 7])).at()
		"of_counter":
			m.size = Vector3(2.6, 1.0, 0.9)
			m.box(Vector3(0, 0.45, 0), Vector3(2.6, 0.9, 0.86), c).box(Vector3(0, 0.93, 0), Vector3(2.7, 0.06, 0.96), Color("f0ead8")).box(Vector3(0, 0.5, 0.44), Vector3(2.3, 0.6, 0.02), Color("f8d84a")).say(Vector3(0, 0.5, 0.46), Vector3(0, 0, 0), "NORB!", 0.42, Color("b8283a"))
			m.box(Vector3(0.9, 1.06, 0), Vector3(0.4, 0.2, 0.34), Color("8a8a90")).box(Vector3(-0.8, 0.98, 0.1), Vector3(0.5, 0.05, 0.36), Color("f0ead8")).cyl(Vector3(-0.2, 0.96, 0.1), 0.05, 0.05, 0.12, Color("3a8ad8"))
		"of_longbox":
			m.size = Vector3(0.5, 0.9, 0.8)
			for y in 2:
				m.box(Vector3(0, 0.2 + y * 0.42, 0), Vector3(0.46, 0.38, 0.8), Color("f0ead8")).box(Vector3(0, 0.4 + y * 0.42, 0), Vector3(0.48, 0.05, 0.82), Color("e0d8c0")).box(Vector3(0, 0.24 + y * 0.42, 0.405), Vector3(0.3, 0.16, 0.01), Color("ffffff"))
				m.say(Vector3(0, 0.24 + y * 0.42, 0.42), Vector3(0, 0, 0), ["A-F", "G-M", "N-R", "S-Z", "ODD", "ODDER", "MOM"][(n + y * 3) % 7], 0.12, Color("2a2a30"))
		"of_hero":
			m.size = Vector3(0.8, 1.9, 0.5)
			m.at(Vector3(0, 0, 0), Vector3(-4, 0, 0)).box(Vector3(0, 0.95, 0), Vector3(0.62, 0.9, 0.04), Color("3a8ad8")).box(Vector3(-0.16, 0.28, 0), Vector3(0.22, 0.56, 0.04), Color("d84a3a")).box(Vector3(0.16, 0.28, 0), Vector3(0.22, 0.56, 0.04), Color("d84a3a")).ball(Vector3(0, 1.6, 0), Vector3(0.2, 0.24, 0.03), Color("e8b890")).box(Vector3(0, 1.66, 0.03), Vector3(0.36, 0.1, 0.02), Color("d84a3a")).box(Vector3(0, 1.05, 0.03), Vector3(0.3, 0.3, 0.01), Color("f8d84a")).say(Vector3(0, 1.05, 0.05), Vector3(0, 0, 0), "1", 0.28, Color("b8283a")).at()
		"of_street":
			m.size = Vector3(0.4, 2.0, 0.4)
			m.bar(Vector3.ZERO, Vector3(0, 2.3, 0), 0.045, Color("8a9094")).box(Vector3(0, 2.2, 0), Vector3(1.5, 0.26, 0.04), Color("2f6a48"), 0, 0.03).say(Vector3(0, 2.2, 0.026), Vector3.ZERO, "CUSTARD ST", 0.2, Color("f4f4ec"))
		"of_shelf":
			m.size = Vector3(2.0, 1.4, 0.4)
			for y: float in [0.5, 1.0]: m.box(Vector3(0, y, 0), Vector3(2.0, 0.05, 0.36), Color("8a6238"), 1)
			for x: float in [-0.97, 0.97]: m.box(Vector3(x, 0.6, 0), Vector3(0.06, 1.2, 0.36), Color("7a5230"), 1)
			var has: Array = o.get("has", [])
			for i in has.size():
				if not has[i]: continue
				var q := Vector3(-0.64 + (i % 3) * 0.64, 0.525 + (i / 3) * 0.5, 0.04)
				match i:
					0: # a pen, on four inches of chain
						m.box(q + Vector3(0, 0.03, 0), Vector3(0.2, 0.06, 0.14), Color("2a2a30")).bar(q + Vector3(0, 0.06, 0), q + Vector3(0.09, 0.27, 0), 0.016, Color("2f4a8a"))
						for j in 4: m.ball(q + Vector3(-0.05 - j * 0.03, 0.07, 0.03), Vector3(0.015, 0.015, 0.015), Color("c8c8d0"))
					1: # a petunia
						m.cyl(q, 0.07, 0.09, 0.13, Color("b8603a")).bar(q + Vector3(0, 0.13, 0), q + Vector3(0, 0.27, 0), 0.014, Color("4a7a3a")).ball(q + Vector3(0, 0.3, 0), Vector3(0.09, 0.05, 0.09), Color("c85a9a"), 0, 0.03)
					2: # two slippers, one of each
						for j in 2: m.ball(q + Vector3(-0.08 + j * 0.16, 0.05, 0), Vector3(0.06, 0.05, 0.13), Color("3a6ab0") if j == 0 else Color("7a5230"))
					3: m.box(q + Vector3(0, 0.12, 0), Vector3(0.5, 0.15, 0.03), Color("2f6a48")).say(q + Vector3(0, 0.12, 0.02), Vector3.ZERO, "TRIVET LN", 0.1, Color("f4f4ec"))
					4: # a library book, and a very sharp pencil
						m.box(q + Vector3(0, 0.04, 0), Vector3(0.3, 0.08, 0.22), Color("7a3a4a")).box(q + Vector3(0.01, 0.04, 0.005), Vector3(0.29, 0.06, 0.22), Color("f0ead8")).bar(q + Vector3(-0.1, 0.095, 0.04), q + Vector3(0.12, 0.095, -0.03), 0.012, Color("e8b83a"))
					5: # butterscotch
						m.cyl(q, 0.1, 0.11, 0.09, Color("b8d4dc"))
						for j in 5: m.ball(q + Vector3(cos(j * 1.26) * 0.055, 0.11, sin(j * 1.26) * 0.055), Vector3(0.04, 0.03, 0.03), Color("f0a830"), 0, 0.1)
		"of_front":
			m.size = Vector3.ZERO
			var paid_ := int(o.get("paid", 0))
			m.box(Vector3(0, 1.62, 0.2), Vector3(0.62, 0.46, 0.02), Color("f4efe2"), 0, 0.05).say(Vector3(0, 1.62, 0.215), Vector3.ZERO, "FOR\nRENT" if paid_ == 0 else "LEASED" if paid_ < 3 else "OPEN", 0.15 if paid_ == 0 else 0.12, Color("c83a30"))
			if paid_ >= 2:
				for w: Array in [[-3.0, 2.8], [2.5, 1.8]]: m.box(Vector3(w[0], 1.35, 0.03), Vector3(w[1], 0.9, 0.02), Color("ffd890"), 0, 0.35).light(Vector3(w[0], 1.3, 0.9), Color("ffd890"), 1.3, 4.0)
			if paid_ >= 3: m.box(Vector3(0, 2.42, 0.26), Vector3(5.3, 0.8, 0.05), Color("e8b83a"), 0, 0.3).say(Vector3(0, 2.42, 0.3), Vector3.ZERO, "NORB INVESTIGATES", 0.36, Color("b8283a"))
		_: return false
	return true


static func medal(id: String) -> bool:
	match id:
		"of_mine": return mine()
		"of_asks": return asked().size() >= ASKS.size()
	return false


static func left() -> Array:
	if not on() or medal("of_asks"): return []
	return [["Walk-ins", asked().size(), ASKS.size(), "They come to the office, one at a time, while I'm in.", "There's a shop to rent on Custard Street."]] if mine() else [["The office", paid(), PARTS.size(), "It's the old comic shop, on Custard Street. The terms are on the door.", "There's a shop to rent on Custard Street."]]


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(what: String) -> void: push_error("ROBOT FAILED: the office, %s" % what)
	var was := [box().duplicate(true), G.cred, G.cases.duplicate(), Extras.box("purse").duplicate(true), G.chapter]
	box().clear()
	G.chapter = 5
	G.cred = 0
	for c: Dictionary in writers(): G.cases.erase(c.id)
	if on() or wants(DOOR): bad.call("it's for rent before chapter six")
	G.chapter = 6
	await g.go("pudding", "sh_cm", 0.0, true)
	g.ui.fade(0.0, 0.01)
	Purse.earn(null, total() * 2)
	var had := Purse.cash()
	await use(g.story, DOOR)
	if paid() != 0 or Purse.cash() != had: bad.call("a man with no rank and no letters can pay for it")
	G.cred = NEED
	await use(g.story, DOOR)
	if paid() != 0: bad.call("it doesn't mind about the letters")
	for c: Dictionary in writers(): G.cases[c.id] = -1
	for i in PARTS.size():
		if mine(): bad.call("it's his after %d" % i)
		await use(g.story, DOOR)
		if paid() != i + 1: bad.call("he paid, and it's at %d" % paid())
	if not mine() or had - Purse.cash() != total(): bad.call("it took $%d, not $%d" % [had - Purse.cash(), total()])
	if G.place != "of_office": bad.call("he's got the key, and he's at %s" % G.place)
	if not medal("of_mine"): bad.call("no medal")
	for id: String in ["of_desk", "of_shelf", "of_hero", "of_rack0", "of_rack5"]:
		if not g.place.things.has(id) or not await use(g.story, id): bad.call("nothing to do with %s" % id)
	for i in ASKS.size():
		if not due().is_empty(): bad.call("two walk-ins at once")
		box()["next"] = 0
		var a := due()
		if a.is_empty():
			bad.call("nobody walks in, after %d" % i)
			break
		await hear(g.story, a)
	if not medal("of_asks"): bad.call("everybody's been, and no medal")
	await use(g.story, "of_out")
	if G.place != "pudding": bad.call("there's no way out")
	G.extra["office"] = was[0]
	G.cred = was[1]
	G.cases = was[2]
	G.extra["purse"] = was[3]
	G.chapter = was[4]
	await g.go("basement", "room", 0.0, true)
	g.ui.fade(0.0, 0.01)

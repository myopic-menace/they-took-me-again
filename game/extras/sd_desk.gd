class_name SdDesk
extends RefCounted
## The Picture Desk. Josephine writes the whole Pudding Post by herself, and her camera fell in the press. So she puts up a card on the
## newspaper box in the square for a picture she needs, and Norb goes and takes it, through the camera (finder.gd). There are ten, one at a
## time, over most of the game, and each wants something else of him. Two marks out of three and she can print it, three and it's a good one.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_desk"): i (which job), st (IDLE, SHOOT or GOT), got (how good the one he's holding is), how [how each came out], next (when
## the next card goes up), paper [front pages so far], print [id, when], here {job: he's been told it's the place}.

const SIDE := {"id": "sd_desk", "n": 2.4, "title": "The Picture Desk", "sticker": "eye", "ahead": true, "long": true,
	"lead": "The Post needs pictures, and its camera's inside the press. There's a card for each one, on the newspaper box in the square.",
	"truth": "Ten front pages. They spelled my name right once. Mom's had that one laminated."}
const HER := "Josephine"
const FACTS := ["Every photograph's of the past. By the time you've looked at it, it's already evidence.", "They say the camera never lies. It's never been ASKED anything.",
	"The first photo with a person in it is of a man getting his shoes shined. Everybody else had moved. That's how you find the one who's posing.",
	["night", "You can't photograph the dark. I've tried. It comes out beautifully."], "Newspapers used to be black and white because the news was. Now there's color, and nobody's sure."]

const IDLE := 0
const SHOOT := 1
const GOT := 2
const NEAR := 45.0 # how close to the box he is when she comes out to it
const REST := 420.0 # seconds between one and the next
const PRESS := 75.0 # and till it's in the paper
const GATE := [0, 0, 3, 5, 8, 12, 16, 21, 27, 34] # how many cases he's closed by then

## say, where: what's on the card. at: what it's of, on the ground. r: how near he's got to be to look for it. tip: what's in the corner once he's there.
## when [from, till, what he can wait for, what he says if it's no good yet]. who: people the town has to spare. good, plain: the front page, either way.
const JOBS := [
	{"id": "pigeon", "say": "A pigeon on the statue. The council says we haven't got any.", "where": "The town square, Maple Street", "at": [96.5, 29.5], "r": 15.0, "pay": [3, 6], "when": [6.5, 18.8, 9.0, "It's too dark for pigeons. They'll all be charging."],
		"here": "There's the statue. I just need the other half of the picture.", "tip": "Pigeons don't land on anybody who's running. {photo} to look through the camera, and wait for one.",
		"good": ["PIGEON ON STATUE", "Council declines to look up", "The council said in March that there are no pigeons in the town square. The Post now has a photo of one. The council says it's a hat. It is a hat. There's a pigeon on it."], "good_cap": "Pigeon, top. Founder, bottom.",
		"plain": ["STATUE HAS NO PIGEON", "\"Told you,\" says council", "The Post sent a man to the square to settle the question of the pigeon. There wasn't one. He'd like it known that there had been, a second ago, and that it left on purpose."], "plain_cap": "Not pictured: a pigeon.", "by": "Norbert Pluncket"},
	{"id": "twins", "say": "Both Petersons, side by side. They won't do it. Make it look as if they did.", "where": "Pocket Park, on Custard Street", "at": [-39.5, 121.0], "r": 24.0, "pay": [4, 8], "when": [6.5, 18.8, 10.0, "I can only just see one of them, and he's asked me not to say which."],
		"who": {"One Peterson": [-45.0, 120.8, 250.0], "The Other Peterson": [-34.0, 121.2, 110.0]},
		"here": "There they are. As far apart as two men can stand and still be in the same argument.", "tip": "If I stand off to one end, the far one looks as if he's next to the near one. {photo} to look.",
		"good": ["PETERSONS SEEN TOGETHER", "\"We weren't,\" say both", "This photo shows the Peterson brothers shoulder to shoulder for the first time since the business with the rake. One of them says it was taken from a funny angle. The other one says exactly the same, and he's annoyed about it."], "good_cap": "Peterson, left. Peterson, right. Or not.",
		"plain": ["THERE ARE TWO PETERSONS", "It wasn't just him walking fast", "For years this paper has printed \"a Peterson\", to be on the safe side. We can now confirm there are two. They were standing well apart. Neither of them would say which one he was."], "plain_cap": "A Peterson. Also a Peterson.", "by": "Norman Plunkett"},
	{"id": "sunset", "say": "A sunset. We've been using the same one since 1994.", "where": "The west end of Maple Street", "at": [-133.0, 38.6], "r": 13.0, "pay": [4, 8], "sun": true,
		"here": "This is as far west as Maple Street goes. After this it's just weather.", "tip": "It's good for the few seconds when it's touching the ground. {photo} to look.",
		"good": ["SUN GOES DOWN", "Same again tomorrow, say experts", "The Post has run the same sunset since 1994. This is a new one, and readers will notice that it's rounder. It came down at the west end of Maple Street. Nobody was hurt."], "good_cap": "The sun, landing.",
		"plain": ["SUN STILL UP", "Photographer \"was early\"", "The Post sent a man to the end of Maple Street for a sunset. This is what he came back with. He says it did go down in the end. He says everybody will just have to take his word for it."], "plain_cap": "The sun, too soon.", "by": "N. Blanket"},
	{"id": "hall", "say": "City Hall, with no line outside. They say there's never a line.", "where": "City Hall, on Gravy Boulevard", "at": [152.0, 86.4], "r": 26.0, "pay": [4, 8], "when": [8.0, 18.5, 10.0, "It's shut. There's never a line when it's shut. That'd be cheating."],
		"who": {"Man With A Ladder": [138.0, 95.4, 90.0], "Paperboy": [165.0, 91.6, 270.0], "Some Kid": [166.4, 93.0, 270.0]},
		"here": "It's empty. I could just walk up to it. Nobody's ever stood at that door and not started something.", "tip": "If I stand by the door, people line up behind me. From farther back, they lose interest. {photo} to look.",
		"good": ["NO LINE AT CITY HALL", "Reader waits an hour to get a picture of it", "There was nobody waiting outside City Hall this week, and here's the photo. Within minutes of the Post hearing about it, there was a line of people hoping to see it."], "good_cap": "Nobody, from left to right.",
		"plain": ["LINE AT CITY HALL", "Nobody in it knows what it's for", "Asked what they were waiting for, the first man in line said he'd seen somebody standing there. That was our photographer. He's been asked to move along, and he's lost his place."], "plain_cap": "Some of the line.", "by": "Norbert Pumpkin"},
	{"id": "jogger", "say": "The Jogging Man, and not a blur this time. We've got eleven of his left shoe.", "where": "The football field, west end of Last Street", "at": [-102.0, 142.0], "r": 17.0, "pay": [5, 10], "when": [6.5, 18.8, 8.0, "I can hear him going by. I can't see him. That's how it always starts."],
		"who": {"Jogging Man": [-93.0, 142.0, 0.0]},
		"here": "He's doing laps. If I stand in the middle, he'll have to come past.", "tip": "To get him sharp I've got to turn with him, and keep him in the middle. {photo} to look.",
		"good": ["JOGGING MAN: FIRST PICTURE", "He's had a face the whole time", "The man who's been running through this town since 2015 has been caught on film. He hasn't seen the photo. We held it up as he went by. He'll catch the rest of it on the next lap."], "good_cap": "He isn't smiling. That's wind.",
		"plain": ["LOCAL BLUR KEEPS FIT", "May be a man", "Something's been going around the football field. It's about six feet tall, and it breathes hard. The Post's photo rules out a car, a dog, and anybody standing still."], "plain_cap": "The blur, at speed.", "by": "Mr. Plunk"},
	{"id": "kite", "say": "The kite on Syrup Street, right in front of the sun. It's been up since March.", "where": "Syrup Street, over on the East Side", "at": [190.0, -24.0], "r": 17.0, "pay": [6, 12], "when": [10.0, 15.0, 12.0, "The sun's too low. I need it up there, behind the kite."],
		"here": "It's tied to a mailbox. That's either lazy, or it's the best thing I've ever seen.", "tip": "If I stand in the kite's shadow, the sun's behind it. {photo} to look up.",
		"good": ["KITE BLOCKS SUN", "Sun says it can go around", "A kite that's been up since March went in front of the sun on Syrup Street, and it was evening for one man. The owner's tied it to his mailbox. He says it's easier than getting it down."], "good_cap": "Kite, in front. Sun, behind.",
		"plain": ["KITE STILL UP", "Owner: \"I've been meaning to\"", "A kite on Syrup Street hasn't come down since March. It's tied to a mailbox. The owner says he knows he should do something about it, but it's doing so well."], "plain_cap": "The kite, minding its own business.", "by": "Herbert Plunkett"},
	{"id": "duchess", "say": "Duchess, looking at the camera. She's won something. We don't know what for.", "where": "The dog park, on the East Side", "at": [279.5, 141.0], "r": 15.0, "pay": [7, 14], "when": [6.8, 18.8, 10.0, "I can't see her. ...No. I mean it's dark."],
		"who": {"Lady With A Leash": [279.5, 141.0, 0.0]},
		"here": "That's the leash. So that's the dog. I've worked with less.", "tip": "She'll look round if I start explaining something. {photo} to look, and {lecture} to explain.",
		"good": ["DUCHESS: A PORTRAIT", "\"She never sits still,\" says owner", "Duchess, who's half poodle, sat for the Post at the dog park. Readers who can't see her are asked to look again, and to be nice about it."], "good_cap": "Duchess, looking right at you.",
		"plain": ["LEASH: A PORTRAIT", "Dog was looking the other way", "The Post went to the dog park to photograph Duchess, and got her bad side. Her owner's asked us not to run it. We've run it anyway. We honestly can't tell."], "plain_cap": "Not her best side.", "by": "Norbert Plunkett's Thumb"},
	{"id": "motel", "say": "The motel sign. People see it at night, and they check out. Find out what it says.", "where": "The Second Wind, on Last Street, far east side", "at": [279.0, 200.2], "r": 17.0, "pay": [7, 14], "night": true,
		"here": "THE SECOND WIND. That's what it says. That's all it says. ...It flickered.", "tip": "Some of the letters keep going out. {photo} to look, and wait for it.",
		"good": ["THE END", "It's only the sign", "Guests at the Second Wind have been leaving early. Some of the letters in the sign go out at night, and what's left has been upsetting people. The owner says he'll have it fixed by Thursday, if there is one."], "good_cap": "The sign, as seen from Room 4.",
		"plain": ["MOTEL HAS SIGN", "It's on the roof", "There's a sign on the Second Wind, with \"The Second Wind\" on it. We'd heard that at night it says something else. The Post will keep looking up."], "plain_cap": "The sign, saying what it says.", "by": "Robert Norbert"},
	{"id": "tower", "say": "The water tower out east. All of it. A reader says it's gone.", "where": "The far east side, past the end of Last Street", "at": [346.0, 251.0], "r": 40.0, "pay": [8, 16], "when": [6.5, 18.8, 9.0, "It's too dark. All I can see is a red light, and that could be anybody."],
		"here": "It's right there. It's enormous. Who writes to a paper to say it isn't?", "tip": "It's got to be all in, from its feet to the light on top. {photo} to look.",
		"good": ["TOWER STILL THERE", "It's a spare", "A reader wrote in to say that the east water tower had gone. The Post sent a man. It's there, and it's very tall. The reader has since written again. He'd moved."], "good_cap": "The tower. All of it.",
		"plain": ["MIDDLE OF TOWER STILL THERE", "Rest assumed", "A reader wrote in to say that the east water tower had gone. The Post sent a man, and he's brought back some of it. We're fairly sure about the top."], "plain_cap": "Tower (part).", "by": "Norbert Lunchkit"},
	{"id": "self", "say": "Whoever takes our pictures. People have been asking.", "where": "His own front door. 300 Maple Street", "at": [11.5, 34.6], "r": 13.0, "pay": [7, 14], "when": [6.8, 18.8, 11.0, "It's too dark. I'd be a hat with some night around it."],
		"here": "That's my front door. There's a timer on this thing. I've never had a reason.", "tip": "Point it at the door, press it, and then get in front of it. {photo} to set it up.",
		"good": ["LOCAL MAN TAKES PICTURE", "He's in it", "The man behind the Post's photos would like to stay anonymous. His mother wouldn't. He's Norbert Plunkett, he's 34, and she says he's got a lovely smile when he isn't thinking."], "good_cap": "Norbert Plunkett. And his mother.",
		"plain": ["LOCAL MAN MISSES PICTURE", "He was nearly in it", "The Post asked the man who takes its photos for one of himself. He set the timer, and he ran. He's Norbert Plunkett. His mother called to say so. She'd like it known that he's usually very punctual."], "plain_cap": "A front door. He'd been told about it.", "by": "Norbert Plunkett"},
]
## With the envelope: what she's written on it.
const NOTES := [["\"He's got a hat on. The founder. Did you know that? I never look up.\"", "\"It's a very nice empty statue.\""], ["\"HOW? Don't tell me.\"", "\"That's them. That's the usual distance.\""],
	["\"1994 can finally go home.\"", "\"It's a bit high. I'll say it was morning.\""], ["\"Not a soul. I've sent it to the mayor.\"", "\"Who's that in front? What's he waiting for?\""],
	["\"He's got eyebrows.\"", "\"Twelve left shoes. Thank you.\""], ["\"I've looked at it for ten minutes. I've got a tan.\"", "\"Good kite. I'd wanted it to be more of an event.\""],
	["\"Good girl.\"", "\"I'm told that's the back.\""], ["\"I'm running that as it is. Biggest type we've got.\"", "\"It says THE SECOND WIND. I know what it says.\""],
	["\"Then what's he been looking at?\"", "\"I'll put 'part'.\""], ["", ""]]

static var _n := {} # what he's put out for this one: the thing, and whatever moves
static var _a := {} # and how far it's got
static var _next := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func num() -> int: return int(sub().get("i", 0))
static func state() -> int: return int(sub().get("st", IDLE))
static func job() -> Dictionary: return JOBS[mini(num(), JOBS.size() - 1)]
static func out() -> bool: return Sides.on(SIDE.id) and num() < JOBS.size() and state() != IDLE and not _racing()
## The Jogging Man's on that very field with a bag on his head, waiting to be caught (sd_pair.gd).
static func _racing() -> bool: return job().id == "jogger" and Sides.on("sd_pair") and SdPair.raced()
## Whether he's handed in the picture of that already, good or not.
static func shot(id: String) -> bool: return JOBS.slice(0, num()).any(func(q: Dictionary) -> bool: return q.id == id)
static func card_up() -> bool: return Sides.on(SIDE.id) and state() == IDLE and num() < JOBS.size() and G.seconds >= float(sub().get("next", 0.0)) and Cases.closed() >= GATE[num()] and (Hours.whole() or not (job().has("sun") or job().has("night")))
static func at_(q: Dictionary) -> Vector3: return Vector3(q.at[0], 0, q.at[1])
static func here(g: Game) -> bool: return out() and _there(g.place) and g.norb != null and g.place.inside < 0 and g.norb.position.distance_to(at_(job())) < job().r
static func _there(p: Place) -> bool: return p != null and p.key == "pudding" and G.hero == "Norb" and G.special == ""


static func can(p: Place) -> bool:
	if p.key != "pudding" or not G.did("posted") or not p.things.has("newsbox") or not p.things.has("statue") or not p.has_meta("services") or not p.get_meta("services").has("nw") or not p.has_meta("civic"): return false
	return JOBS.all(func(q: Dictionary) -> bool: return p.nearest_free(at_(q)).distance_to(at_(q)) < q.r * 0.6)


static func note() -> Dictionary:
	if num() >= JOBS.size() and state() != GOT: return {"hint": "That's all ten."}
	if state() == IDLE:
		if card_up(): return {"hint": "There's a new card on the newspaper box, in the square on Maple Street.", "at": "newsbox"}
		return {"hint": "That's all she needs for now. The next card goes up on the newspaper box, in the square."}
	var q := job()
	if state() == GOT:
		if int(sub().got) == 2: return {"hint": "Got it, and it's a good one. It goes in the newspaper box, in the square on Maple Street.", "at": "newsbox"}
		return {"hint": "She can use it. It goes in the newspaper box, in the square. Or I can go back for a good one, and that pays $%d." % q.pay[1], "at": "newsbox"}
	if _racing(): return {"hint": "He's on that field right now, with a BAG on his head. I'll sort that out first. Then I'll take his picture.", "at": ""}
	if Game.me != null and here(Game.me): return {"hint": "Needs the camera: " + Controls.words(q.tip), "at": "dk_shot"}
	return {"hint": "Needs the camera: %s %s." % [short(q), q.where], "at": "dk_shot"}


## What it's of, without the rest of what's on the card.
static func short(q: Dictionary) -> String: return (q.say as String).get_slice(". ", 0).trim_suffix(".") + "."


static func got() -> Array:
	var l: Array = []
	var how: Array = sub().get("how", [])
	for i in how.size(): l.append("\"%s\"%s" % [JOBS[i]["good" if int(how[i]) == 2 else "plain"][0], "" if int(how[i]) == 2 else " It wasn't my best."])
	if out():
		var m := marks(job())
		l.append("%s %s, for $%d. If %s too, it's $%d." % [short(job()), "The card's got three marks on it. The first two", job().pay[0], (m[2][0] as String).to_lower().trim_suffix("."), job().pay[1]])
	return l


## Nobody can be in two places. These are his for now, so they aren't out walking as well.
static func posing(who: String) -> bool: return out() and job().get("who", {}).has(who)


# ================================================================ the box in the square

static func people(p: Place) -> void:
	if not _there(p) or not p.things.has("newsbox"): return
	var b: Vector3 = p.things.newsbox.at
	var me: Vector3 = Game.me.norb.position if Game.me != null and Game.me.norb != null else b
	if Game.me != null and Game.me.robot: me = b
	var hers := Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and num() >= JOBS.size()
	var out_: bool = p.folk.has(HER) and p.folk[HER].position.distance_to(b) < 5.0
	if hers and not out_ and me.distance_to(b) < NEAR and Services.open("nw"): # the rest of the time she's at the paper, where anybody else would look for her
		if p.folk.has(HER): p.drop(HER)
		p.person(HER, b.x + 1.15, b.z + 0.5, 0)
	elif out_ and (not hers or me.distance_to(b) > NEAR + 12.0) and (Game.me == null or Game.me.norb == null or not p.seen(p.folk[HER].position)): p.drop(HER)
	if card_up() and not p.things.has("dk_card"): p.put("dk_card", b.x, b.z + 0.24, 0, {}, {"y": 0.0})


static func wants(id: String) -> bool:
	if id == "@" + HER: return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and num() >= JOBS.size()
	return id == "newsbox" and (card_up() or Sides.on(SIDE.id) and state() == GOT)


static func verb(id: String) -> String:
	if id == "dk_shot": return "Look through the camera"
	if id == "newsbox" and Sides.on(SIDE.id): return "Hand in the photo" if state() == GOT else "Take the card" if card_up() else ""
	return ""


static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id): return false
	if id == "newsbox":
		if state() == GOT: await _hand_in(s)
		elif card_up(): await _card(s)
		else: return false
		return true
	if id == "@" + HER and num() >= JOBS.size():
		await _last(s)
		return true
	if id.begins_with("@") and posing(id.substr(1)) and SAYS.has(job().id) and not sub().get("said", {}).has(id):
		sub().get_or_add("said", {})[id] = 1
		await s.g.talk(SAYS[job().id].get(id.substr(1), [["Norb", "Hold still. It's for the paper."]]))
		return true
	return false


static func use(s: Story, id: String) -> bool:
	if id == "dk_shot":
		s.g.photo()
		return true
	if id != "@" + HER or Sides.at(SIDE.id) != Sides.WAITING or not can(s.g.place): return false
	var g := s.g
	g.lock()
	await g.talk([[HER, "Is that a camera?"], ["Norb", "Who's asking?"], [HER, "The Pudding Post. That's me. Nearly all of it. Mine fell in the press."], ["Norb", "Is it broken?"], [HER, "It's on page four. In every copy."],
		["Norb", "So what do you want with mine?"], [HER, "I can write the paper, or I can go and look at things. I can't do both. I've got eight pages, and I've drawn the last three pictures myself."], ["Norb", "What's it pay?"],
		[HER, "It's on the card, and so is what I need. Three marks. Get two, and I can print it. Get all three, and it's good, and it pays double."], ["Norb", "That's very clear."], [HER, "I've worked with photographers."],
		[HER, "The cards go up here, on the box. Put the picture in the slot, and take the envelope you've earned."], ["Norb", "You'd TRUST me?"], [HER, "It's three dollars, hon."]])
	g.loose()
	Sides.begin(g, SIDE.id)
	if Sides.on(SIDE.id): await _card(s)
	return true


## What the people in it think of the idea.
const SAYS := {
	"twins": {"One Peterson": [["Norb", "Could you stand next to your brother?"], ["One Peterson", "I am. That's how close we stand."]], "The Other Peterson": [["Norb", "Could you stand next to your brother?"], ["The Other Peterson", "He started it."], ["Norb", "Started what?"], ["The Other Peterson", "Standing."]]},
	"hall": {"Man With A Ladder": [["Man With A Ladder", "Is this the line?"], ["Norb", "There ISN'T a line."], ["Man With A Ladder", "Then I'm first."]], "Paperboy": [["Norb", "What are you waiting for?"], ["Paperboy", "I don't know, mister. But I was here before him."]], "Some Kid": [["Some Kid", "What are we in line for?"], ["Norb", "Nothing."], ["Some Kid", "Do they ever run out?"]]},
	"jogger": {"Jogging Man": [["Norb", "Could you hold still?"], ["Jogging Man", "I'll do it on the way back!"]]},
	"duchess": {"Lady With A Leash": [["Norb", "It's for the paper, ma'am. Could she look this way?"], ["Lady With A Leash", "She looks at whoever's talking, dear. She's very polite."], ["Norb", "I can talk."], ["Lady With A Leash", "We know, dear."]]},
}


## The next one. He's shown it, it's on his list, and that's all there is to it.
static func _card(s: Story) -> void:
	var g := s.g
	var b := sub()
	b["st"] = SHOOT
	b["got"] = 0
	b.erase("said")
	b.erase("told")
	_a = {}
	if g.place.things.has("newsbox"): for n: Node in g.place._still.get_children(): if n.has_meta("dk_card"): n.queue_free()
	Sound.play("paper")
	await g.play(Card.new({}))
	if not Track.on_story() and (G.follow == "" or Cases.next(G.follow).is_empty() or G.follow == SIDE.id): G.follow = SIDE.id
	G.save()
	tick(g, 1.0)


static func _hand_in(s: Story) -> void:
	var g := s.g
	var b := sub()
	var q := job()
	var good := int(b.got) == 2
	b.get_or_add("how", []).append(int(b.got))
	b["print"] = [q.id, G.seconds + PRESS]
	b["st"] = IDLE
	var note_: String = NOTES[num()][0 if good else 1]
	b["i"] = num() + 1
	b["next"] = G.seconds + REST
	_clear(g.place)
	Sound.play("paper")
	if good: G.cred += 1
	Purse.earn(g, q.pay[1 if good else 0], ("The envelope marked good. " if good else "The other envelope. ") + (("On the back, " + note_) if note_ != "" else "It's got a stamp on it, and no address."))
	if G.follow == SIDE.id and num() < JOBS.size(): G.follow = Cases.unfinished()
	G.save()
	if num() >= JOBS.size(): people(g.place)


static func _last(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[HER, "That's ten. I've had to buy a second scrapbook."], ["Norb", "Where's the first one?"], [HER, "It fell in the press."], [HER, "I need a name to put under this one."], ["Norb", "You've put NINE names."], [HER, "And nobody's ever written in. That's how I know it isn't any of them."],
		["Norb", "Norbert Plunkett. Two T's."], [HER, "I know, hon. Your mother calls every time."]])
	g.loose()
	_press(true)
	Sides.finish(g, SIDE.id)


## What's gone up in the box since. The last one's never late.
static func _press(now := false) -> void:
	var b := sub()
	if not b.has("print") or not now and (G.seconds < float(b.print[1]) or num() >= JOBS.size()): return
	var l: Array = b.get_or_add("paper", [])
	if "dk_" + b.print[0] not in l: l.append("dk_" + b.print[0])
	b.erase("print")


## For post.gd. The front pages so far, what's on one, and the picture that goes with it.
static func papers() -> Array: return Extras.box("sides").get("sd_desk", {}).get("paper", [])


static func paper(id: String) -> Array:
	for i in JOBS.size():
		if "dk_" + JOBS[i].id != id: continue
		var how: Array = sub().get("how", [])
		var k := "good" if i < how.size() and int(how[i]) == 2 else "plain"
		return JOBS[i][k] + [JOBS[i][k + "_cap"], "Photo: %s." % JOBS[i].by]
	return []


# ================================================================ out where it is

## [[its id, where it can be taken from, how close]], for aim.gd: the sign over it, and the button.
static func snaps(s: Story) -> Array:
	return [["dk_shot", [at_(job())], job().r]] if out() and _there(s.g.place) and s.g.place.things.has("dk_shot") and s.g.place.inside < 0 else []


static func tick(g: Game, dt: float) -> void:
	_next -= dt
	var p := g.place
	if not _there(p) or not Sides.on(SIDE.id) or g.norb == null: return
	if _next <= 0.0:
		_next = 0.5
		_press()
		people(p)
		if card_up() and not sub().has("told"):
			sub()["told"] = true
			if num() > 0: Pace.later("A new card's up", "The Post needs another picture. It's on the newspaper box, in the square.", Color("f0d890"))
		if out(): _stage(g)
		else: _clear(p)
	if not out() or _n.is_empty(): return
	if g.norb.position.distance_to(at_(job())) < 60.0: act(g, dt)
	if here(g) and g.busy == 0 and not sub().get_or_add("here", {}).has(job().id):
		sub().here[job().id] = 1
		Sound.play("clue", -8.0)
		var been: Array = {"motel": ["theend", "I know what it says at night. I know who it's for. But they want a picture. ...It flickered."], "pigeon": ["birds", "Another pigeon. In this square. They've sent a second one. I'll wait for it to sit down."]}.get(job().id, [""])
		g.bark(been[1] if RightTime.closed(been[0]) else job().here)


## Whoever and whatever it needs, before he gets there.
static func _stage(g: Game) -> void:
	var p := g.place
	var q := job()
	if _n.get("of", "") != q.id or _n.get("in") != p or not is_instance_valid(_n.get("shot")):
		_clear(p)
		_n = {"of": q.id, "in": p}
		_a = {}
		var n := Node3D.new()
		n.position = at_(q)
		p.add_child(n)
		p.add_thing("dk_shot", n, "What the Post wants", "", 0.0)
		p.things.dk_shot["free"] = true
		_n["shot"] = n
		_props(p, q.id)
	for who: String in q.get("who", {}):
		var w: Array = q.who[who]
		var at := Vector3(w[0], 0, w[1])
		var him: Person = p.folk.get(who)
		if him != null and him.has_meta("dk"):
			if who == "Lady With A Leash" and not is_instance_valid(_n.get("leash")): _leash(him)
			continue
		var me := g.norb.position
		if him != null and not g.robot and (him.position.distance_to(me) < 15.0 or p.seen(him.position)): continue # he's looking right at them
		if not g.robot and at.distance_to(me) < 12.0 and p.seen(at) and p.inside < 0: continue
		g.life.crew = g.life.crew.filter(func(c: Dictionary) -> bool: return c.who != who)
		if him != null: p.drop(who)
		him = p.person(who, at.x, at.z, w[2])
		him.set_meta("dk", true)
		if who == "Man With A Ladder": g.life._carry(him, "ladder")
		if who == "Lady With A Leash": _leash(him)


static func _props(p: Place, id: String) -> void:
	match id:
		"pigeon": _n["bird"] = _prop(p, "dk_bird", HAT + Vector3(9, 8, -7))
		"kite":
			_n["box"] = _prop(p, "mailbox", at_(job()) + Vector3(-1.6, 0, 2.4))
			_n["kite"] = _prop(p, "dk_kite", KITE)
			_n["shadow"] = Node3D.new() # where the kite's own shadow is
			p.add_child(_n.shadow)
			_n["line"] = _prop(p, "dk_line", at_(job()))
		"motel":
			_n["sign"] = _prop(p, "dk_sign", SIGN)
			_n["end"] = _prop(p, "dk_end", SIGN)
			for k: String in ["sign", "end"]: p.goes_with(_n[k], p._whose.get(Vector2i(floori(SIGN.x), floori(SIGN.z)), "")) # it's on the front of the motel


static func _prop(p: Place, kind: String, at: Vector3) -> Node3D:
	var n := Kit.prop(kind, {})
	n.position = at
	p.add_child(n)
	return n


static func _clear(p: Place) -> void:
	if not _n.is_empty():
		if _n.get("in") == p and p != null:
			if p.things.has("dk_shot"): p.remove("dk_shot")
		for k: String in _n: if k not in ["of", "in", "shot"] and is_instance_valid(_n[k]) and _n[k] is Node3D: _n[k].queue_free() # they may have gone with the town already
		_n = {}
	if p == null or not _there(p): return
	for who: String in p.folk.keys(): # they go back to what they were doing, once he isn't looking
		var f: Person = p.folk[who]
		if f.has_meta("dk") and not posing(who) and (Game.me.norb == null or f.position.distance_to(Game.me.norb.position) > 15.0 and not p.seen(f.position)): p.drop(who)


# ---------------------------------------------------------------- what moves

const HAT := Vector3(96.5, 3.16, 29.5)
const PERCH := Vector3(96.5, 3.4, 29.5) # on top of it
const KITE := Vector3(190.0, 8.0, -24.0)
const SIGN := Vector3(279.0, 3.0, 199.98)
const DOOR := Vector3(152.0, 0, 87.6)
const LANE := Vector2(9.0, 6.0) # how far around the fifty he runs
const SIT := 9.0

## Called while he walks about, and while he's looking through the camera. `up` is only then.
static func act(g: Game, dt: float, up := false) -> void:
	if _n.is_empty() or _n.get("in") != g.place: return
	_a["t"] = float(_a.get("t", 0.0)) + dt
	var me := g.norb.position
	match job().id:
		"pigeon": _pigeon(g, me, dt)
		"twins":
			for who: String in ["One Peterson", "The Other Peterson"]:
				var f: Person = g.place.folk.get(who)
				if f != null and f.has_meta("dk") and up: f.face_to(me)
		"sunset":
			if up: g.set_hour(minf(g.hour + dt / Hours.DAY, 23.0), true)
		"hall": _line(g, me, dt)
		"jogger":
			var f: Person = g.place.folk.get("Jogging Man")
			if f == null or not f.has_meta("dk"): return
			var a: float = _a.get("a", 0.0)
			var by := Vector3(cos(a) * LANE.x, 0, sin(a) * LANE.y)
			var way := Vector3(-sin(a) * LANE.x, 0, cos(a) * LANE.y)
			f.position = at_(job()) + by
			f.turn(atan2(way.x, way.z))
			f.speed = 2.5
			_a["a"] = a + 2.5 * dt / way.length()
		"kite":
			if not is_instance_valid(_n.get("kite")): return
			var t: float = _a.t
			var k: Node3D = _n.kite
			k.position = KITE + Vector3(sin(t * 0.7) * 0.16, sin(t * 1.1) * 0.12, cos(t * 0.6) * 0.12)
			var w := Finder.sun_way(g.hour)
			k.basis = Basis.looking_at(Vector3(w.x, clampf(w.y, 0.35, 0.8), w.z).normalized()) * Basis.from_euler(Vector3(0.3, sin(t * 0.5) * 0.15, sin(t * 0.9) * 0.14)) # its back to the sun, as near as makes no difference
			_n.shadow.position = Vector3(k.position.x - w.x / maxf(w.y, 0.2) * k.position.y, 0.03, k.position.z - w.z / maxf(w.y, 0.2) * k.position.y)
		"duchess":
			var l: Node3D = _n.get("leash")
			if l == null or not is_instance_valid(l): return
			_a["look"] = maxf(0.0, float(_a.get("look", 0.0)) - dt)
			var f: Person = g.place.folk.get("Lady With A Leash")
			if f == null: return
			var to := me - l.global_position
			var mine := atan2(to.x, to.z) if _a.look > 0.0 else atan2(to.x, to.z) + 2.0 + sin(_a.t * 0.8) * 0.5 # anywhere but at him
			l.global_rotation.y = lerp_angle(l.global_rotation.y, mine, 1.0 - exp(-dt * 7.0))
			l.rotation.x = lerpf(l.rotation.x, -0.16 if _a.look > 0.0 else 0.04 + sin(_a.t * 3.0) * 0.03, 1.0 - exp(-dt * 6.0))
		"motel":
			if not is_instance_valid(_n.get("end")): return
			var on := Hours.dark(g.hour) and fposmod(_a.t, 9.0) > 6.2
			if fposmod(_a.t, 9.0) > 5.8 and fposmod(_a.t, 9.0) < 6.2: on = int(_a.t * 20.0) % 2 == 0
			_n.end.visible = on
			_n.sign.visible = not on


static func ending() -> bool: return _n.has("end") and is_instance_valid(_n.end) and _n.end.visible and fposmod(float(_a.get("t", 0.0)), 9.0) >= 6.2


static func _pigeon(g: Game, me: Vector3, dt: float) -> void:
	var b: Node3D = _n.get("bird")
	if b == null or not is_instance_valid(b): return
	var how: String = _a.get("how", "away")
	var k := float(_a.get("k", 0.0)) + dt
	var far := me.distance_to(HAT * Vector3(1, 0, 1))
	var off := HAT + Vector3(9, 8, -7)
	match how:
		"away":
			b.visible = false
			if far < 18.0 and g.norb.speed < 3.0 and k > 3.5: how = "in"; k = 0.0
			elif g.norb.speed >= 3.0 and far < 18.0: k = 0.0
		"in":
			b.visible = true
			var u := clampf(k / 1.6, 0.0, 1.0)
			b.position = off.lerp(PERCH, u) + Vector3(0, sin(u * PI) * 0.8, 0)
			b.look_at(b.position - (HAT - off) * Vector3(1, 0, 1), Vector3.UP)
			if u >= 1.0: how = "sit"; k = 0.0; Sound.play("tick", -16.0)
		"sit":
			b.position = PERCH
			b.rotation.y = sin(k * 0.9) * 0.9 + (0.5 if int(k * 1.7) % 3 == 0 else 0.0)
			if k > SIT or g.norb.speed > 3.0 and far < 11.0: how = "out"; k = 0.0
		"out":
			var u := clampf(k / 1.3, 0.0, 1.0)
			b.position = PERCH.lerp(PERCH + Vector3(-10, 7, 5), u * u)
			if u >= 1.0: how = "away"; k = 0.0
	for w: Node in b.find_children("wing*", "Node3D", true, false):
		(w as Node3D).visible = how != "sit"
		(w as Node3D).rotation.z = sin(_a.t * 34.0) * 0.7
	_a["how"] = how
	_a["k"] = k


## They come when somebody's standing at the door, and wander off again when nobody is.
static func _line(g: Game, me: Vector3, dt: float) -> void:
	var close_ := me.distance_to(DOOR) < 10.0
	_a["gone"] = 0.0 if close_ else float(_a.get("gone", 9.0)) + dt
	var i := 0
	for who: String in job().who:
		var f: Person = g.place.folk.get(who)
		var w: Array = job().who[who]
		i += 1
		if f == null or not f.has_meta("dk"): continue
		var in_ := close_ or float(_a.gone) < 3.0 + i
		var to := DOOR + Vector3(0, 0, 0.6 + (i - 1) * 1.1) if in_ else Vector3(w[0], 0, w[1])
		var d := (to - f.position) * Vector3(1, 0, 1)
		if d.length() < 0.1:
			f.speed = 0.0
			f.turn(PI if in_ else deg_to_rad(w[2]))
			continue
		f.position += d.limit_length(minf(d.length(), dt * 2.1))
		f.speed = 2.1
		f.turn(atan2(d.x, d.z))
	if close_ and g.busy == 0 and not _a.has("asked") and g.place.folk.has("Man With A Ladder") and g.place.folk["Man With A Ladder"].position.distance_to(DOOR) < 1.2:
		_a["asked"] = true
		g.bark("Is this the line?", g.place.folk["Man With A Ladder"])


static func _leash(p: Person) -> void:
	var n := Node3D.new()
	n.position = Vector3(0.36, 0.86, 0.2)
	n.add_child(Kit.prop("dk_leash", {}))
	p.add_child(n)
	_n["leash"] = n


static func collar() -> Vector3:
	var l: Node3D = _n.get("leash")
	return l.to_global(Vector3(0, -0.45, 1.08)) if l != null and is_instance_valid(l) else at_(job()) + Vector3(0, 0.4, 0)


# ================================================================ taking it

## For game.gd: true if it was for the Post.
static func photo(g: Game) -> bool:
	if g.busy > 0 or not here(g) or Aim.near(g) not in ["", "dk_shot"]: return false
	_stage(g)
	if not await _hour(g): return true
	var q := job()
	if q.has("who") and (q.who as Dictionary).keys().any(func(k: String) -> bool: return not g.place.folk.has(k) or not g.place.folk[k].has_meta("dk")): # somebody he could see coming
		g.bark("They're not all here yet. I'll give it a minute.")
		return true
	var f := {"title": "FOR THE PUDDING POST", "head": "The Post wants", "say": q.say, "pay": ["$%d" % q.pay[0], "$%d" % q.pay[1]], "at": func() -> Vector3: return subject(g), "marks": marks(q),
		"act": func(dt: float) -> void: act(g, dt, true), "auto": func(f_: Finder) -> void: _robot_stands(g, f_)}
	if q.id == "duchess": f["call"] = ["Explain something", func() -> void: _call(g)]
	if q.id == "jogger": f["finish"] = func(im: Image, got_: int) -> void: if got_ < 2: _smear(im)
	if q.id == "self":
		f["timer"] = func(f_: Finder, left: float) -> void: _run(g, f_, left)
		f["hide"] = ["Mom"] # she's got an entrance to make
	_a["held"] = 0.0
	var r := await Finder.shoot(g, f)
	if q.id == "self": _mom(g, false)
	if int(r.got) == 0: return true
	var b := sub()
	if state() == GOT and int(b.got) >= int(r.got) and int(b.got) == 2 and int(r.got) == 1:
		g.bark("The other one's better. I'll keep the other one.")
		return true
	if r.im != null: Photos.keep(r.im, "dk_" + q.id, q.id == "self")
	b["got"] = maxi(int(r.got), 1)
	b["st"] = GOT
	Sound.play("good")
	if G.follow == "": G.follow = SIDE.id
	g.ui.toast("A good one" if int(r.got) == 2 else "She can use it", "It goes in the newspaper box, in the square on Maple Street." if int(r.got) == 2 else "That's $%d at the newspaper box. A good one's $%d, if I want to go again." % [q.pay[0], q.pay[1]], Color("f0d890"))
	G.save()
	return true


static func snapped(_s: Story, _id: String) -> void: pass


## The time it's got to be. He can wait for it where he's standing.
static func _hour(g: Game) -> bool:
	var q := job()
	var w: Array = q.get("when", [])
	var set_: float = Hours.sun()[1]
	if q.has("sun"): w = [set_ - 0.62, set_ + 0.06, set_ - 0.36, "It's still well up." if g.hour < set_ else "It's gone. It went without me."]
	if q.has("night"): w = [set_ + 1.0, Hours.sun()[0], maxf(set_ + 1.1, 21.0), "It's just a sign, in the daytime."]
	if WeeHours.between(w[0], w[1], g.hour): return true
	g.lock()
	await g.story.say("Norb", w[3])
	g.story.right = 0
	var i := await g.ask(["Wait here till %s" % ("the sun's nearly down" if q.has("sun") else "it's dark" if q.has("night") else clock(w[2])), "Come back later"])
	g.story.right = -1
	g.hush()
	if i == 1:
		g.loose()
		return false
	await g.ui.fade(1.0, 0.6)
	if w[2] < g.hour: Hours._midnight()
	g.set_hour(w[2], true)
	if q.has("sun") or q.has("when") and q.id == "kite": g.stage.cloud = minf(g.stage.cloud, 0.1)
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.6)
	g.loose()
	return true


static func clock(h: float) -> String: return "%d %s" % [(int(h) + 11) % 12 + 1, "in the morning" if h < 11.9 else "noon"] if int(h) != 12 else "noon"


## Where the middle of it is, just now.
static func subject(g: Game) -> Vector3:
	var q := job()
	match q.id:
		"pigeon": return HAT
		"twins", "duchess": return collar() if q.id == "duchess" else at_(q) + Vector3(0, 1.2, 0)
		"sunset": return g.norb.position + Finder.sun_way(g.hour) * 80.0
		"hall": return DOOR + Vector3(0, 2.6, 0)
		"jogger": return g.place.folk["Jogging Man"].position + Vector3(0, 1.1, 0) if g.place.folk.has("Jogging Man") else at_(q)
		"kite": return _n.kite.position if is_instance_valid(_n.get("kite")) else KITE
		"motel": return SIGN + Vector3(0, 1.38, 0)
		"tower": return at_(q) + Vector3(0, 5.2, 0)
	return at_(q) + Vector3(0, 1.4, -0.4)


## What makes it one she can use, and what makes it good: [on the card, whether it is, what's wrong if it isn't].
static func marks(q: Dictionary) -> Array:
	var g := Game.me
	var face := func(who: String) -> Vector3: return g.place.folk[who].position + Vector3(0, 1.45, 0) if g.place.folk.has(who) else Vector3.ZERO
	match q.id:
		"pigeon": return [["The hat's in the middle", func(f: Finder) -> bool: return f.middle_(HAT, 0.34), "The statue's hat has to be in the middle."],
			["Close enough to see one", func(f: Finder) -> bool: return f.fills(HAT, 1.0) > 0.145 and f.sees(HAT), "That's too far off. It could be anybody's hat."], ["A pigeon's on it", func(_f: Finder) -> bool: return _a.get("how", "") == "sit", ""]]
		"twins":
			var in_ := func(f: Finder, who: String) -> bool:
				var s := f.spot(face.call(who))
				return absf(s.x) < 1.15 and absf(s.y) < 0.85 and f.fills(face.call(who), 1.75) > 0.1 and f.sees(face.call(who))
			return [["One Peterson's in it", func(f: Finder) -> bool: return in_.call(f, "One Peterson"), "One of them's missing. The one on the west side."], ["So is the other one", func(f: Finder) -> bool: return in_.call(f, "The Other Peterson"), "One of them's missing. The one on the east side."],
				["They look side by side", func(f: Finder) -> bool: return f.lit[0] and f.lit[1] and absf(absf(f.spot(face.call("One Peterson")).x - f.spot(face.call("The Other Peterson")).x) - 0.3) < 0.2, ""]]
		"sunset":
			var sun := func() -> Vector3: return g.norb.position + Vector3(0, Finder.EYES, 0) + Finder.sun_way(g.hour) * 80.0
			return [["The sun's in the middle", func(f: Finder) -> bool: return Finder.sun_up(g.hour) > -0.07 and f.middle_(sun.call(), 0.4), "The sun has to be in the middle."],
				["Nothing in front of it", func(f: Finder) -> bool: return g.norb.position.x < -124.0 and f.sees(g.norb.position + Vector3(-7, 0, 0)), "There's too much town in front. It's got to be from the very end of the street."], ["It's touching the ground", func(_f: Finder) -> bool: return landing(g.hour), ""]]
		"hall": return [["The doors are in the middle", func(f: Finder) -> bool: return f.middle_(DOOR + Vector3(0, 2.0, 0), 0.45), "The doors have to be in the middle."],
			["The whole front is in it", func(f: Finder) -> bool: return f.whole(DOOR, 7.6, 5.0) and f.fills(DOOR, 5.0) > 0.22, "The front's got to be all in, and not too far off."], ["There's nobody in it", func(f: Finder) -> bool: return nobody(g, f), ""]]
		"jogger":
			var him := func() -> Vector3: return g.place.folk["Jogging Man"].position + Vector3(0, 1.1, 0) if g.place.folk.has("Jogging Man") else Vector3.ZERO
			return [["He's in the middle", func(f: Finder) -> bool: return f.middle_(him.call(), 0.55), "He's got to be nearer the middle."], ["Close enough to tell it's him", func(f: Finder) -> bool: return f.fills(him.call(), 1.8) > 0.21, "That's too far off. It could be a bush."],
				["He's sharp. Keep with him", func(f: Finder) -> bool: return with_him(f), ""]]
		"kite": return [["The kite's in the middle", func(f: Finder) -> bool: return f.middle_(subject(g), 0.4), "The kite has to be in the middle."], ["Close enough to see it's a kite", func(f: Finder) -> bool: return f.fills(subject(g), 1.5) > 0.1, "That's too far off. It could be a bird, or a leaf."],
			["The sun's right behind it", func(f: Finder) -> bool: return (subject(g) - f.cam.global_position).angle_to(Finder.sun_way(g.hour)) < 0.075, ""]]
		"duchess": return [["The collar's in the middle", func(f: Finder) -> bool: return f.middle_(collar(), 0.4), "The collar has to be in the middle. She's in there."], ["Close enough for a portrait", func(f: Finder) -> bool: return f.fills(collar(), 1.0) > 0.19, "That's too far off for a portrait."],
			["She's looking at you", func(_f: Finder) -> bool: return float(_a.get("look", 0.0)) > 0.0 and float(_a.look) < 3.0, ""]]
		"motel": return [["The sign's in the middle", func(f: Finder) -> bool: return f.middle_(SIGN + Vector3(0, 1.0, 0), 0.45), "The sign has to be in the middle."], ["Big enough to read", func(f: Finder) -> bool: return f.whole(SIGN + Vector3(0, 0.2, 0), 4.4, 1.6) and f.fills(SIGN, 1.8) > 0.16, "It's got to be all in, and big enough to read."],
			["It says the other thing", func(_f: Finder) -> bool: return ending(), ""]]
		"tower": return [["The tower's in the middle", func(f: Finder) -> bool: return absf(f.spot(at_(q) + Vector3(0, 6.0, 0)).x) < 0.45 and absf(f.spot(at_(q) + Vector3(0, 6.0, 0)).y) < 0.9, "The tower has to be in the middle."],
			["You can read what it says", func(f: Finder) -> bool: return g.norb.position.z - q.at[1] > 1.1 * absf(g.norb.position.x - q.at[0]) and f.fills(at_(q), 10.0) > 0.4, "It says something on the south side. I've got to be able to read it."], ["It's all in, top and bottom", func(f: Finder) -> bool: return f.whole(at_(q), 5.4, 10.2), ""]]
	return [["The front door's in it", func(f: Finder) -> bool: return f.middle_(at_(q) + Vector3(0, 1.1, -0.5), 0.6), "The front door's got to be in it."], ["There's room for you", func(f: Finder) -> bool: return f.whole(at_(q), 1.6, 2.1), "There's no room for me in that. I've got a hat."],
		["You're in it, standing still", func(f: Finder) -> bool: return f.left >= 0.0 and g.norb.visible and f.whole(g.norb.position, 0.7, 1.95) and g.norb.speed < 0.3, ""]]


static func landing(h: float) -> bool: return Finder.sun_up(h) * 0.72 < 0.056 and Finder.sun_up(h) * 0.72 > -0.022


static func nobody(g: Game, f: Finder) -> bool:
	for who: String in g.place.folk:
		var p: Person = g.place.folk[who]
		if p == g.norb or not p.visible or p.position.distance_to(DOOR) > 34.0 or g.place.room_of(p.position) >= 0: continue
		var s := f.spot(p.position + Vector3(0, 1.0, 0))
		if absf(s.x) < 1.3 and absf(s.y) < 1.4: return false
	return true


## He's been kept near the middle for a second and a half, all the way round.
static func with_him(f: Finder) -> bool:
	var dt := f.get_process_delta_time()
	_a["held"] = clampf(float(_a.get("held", 0.0)) + (dt if f.lit[0] and f.lit[1] else -dt), 0.0, 1.7)
	return _a.held > 1.4


static func _smear(im: Image) -> void:
	var s := im.get_size()
	im.resize(s.x / 26, s.y, Image.INTERPOLATE_BILINEAR)
	im.resize(s.x, s.y, Image.INTERPOLATE_BILINEAR)


const CALLS := ["\"The dog was domesticated. Or it LET us think so.\"", "\"Actually, a dog can hear a clock being thought about.\"", "\"Technically, all dogs are wolves on a long lunch.\"", "\"You know who else was half poodle?\""]

static func _call(g: Game) -> void:
	if float(_a.get("look", 0.0)) > 0.0: return
	_a["look"] = 3.4 # it takes her a moment to turn around
	Sound.play("tick", -6.0)
	if Finder.up != null:
		Finder.up.why = CALLS[int(_a.t) % CALLS.size()]
		Finder.up._why_for = 3.0
	if g.norb != null: Traits.learn("explain", 0.5)


# ---------------------------------------------------------------- the one with him in it

## The camera's on the gatepost, and he's got five seconds. Whichever way he pushes is that way in the picture.
static func _run(g: Game, f: Finder, left: float) -> void:
	var dt := f.get_process_delta_time()
	var n := g.norb
	var by := Vector3.ZERO
	if f.robot:
		var to := (at_(job()) + Vector3(0.5, 0, 0.7) - n.position) * Vector3(1, 0, 1)
		by = to.limit_length(4.2 * dt) if to.length() > 0.1 else Vector3.ZERO
	else:
		var s := Controls.stick()
		if s.length() > 0.15: by = Vector3(s.x, 0, s.y).rotated(Vector3.UP, f.yaw).limit_length(1.0) * 4.2 * dt
	if by != Vector3.ZERO:
		n.position = g.place.round_off(n.position, by)
		n.position.y = 0.0
		n.speed = 4.2
		n.turn(atan2(by.x, by.z))
	else:
		n.speed = 0.0
		if left < 1.6: n.face_to(f.cam.global_position)
	n.pose = "cheer" if left < 0.45 and by == Vector3.ZERO else "stand"
	if left < 0.5: _mom(g, true)


## She's heard there's a picture being taken.
static func _mom(g: Game, on: bool) -> void:
	var m: Person = _n.get("mom")
	if not on:
		if m != null and is_instance_valid(m): m.queue_free()
		_n.erase("mom")
		if g.norb != null: g.norb.pose = "stand"
		return
	if m != null and is_instance_valid(m): return
	m = Person.make("Mom", Otherwise.look("Mom", Cast.look("Mom")))
	var x := g.norb.position.x + (0.95 if g.norb.position.x < job().at[0] + 1.0 else -0.95) # not behind the number on the mailbox, if there's room
	m.position = Vector3(x, 0, job().at[1] + 0.1)
	g.place.add_child(m)
	m.turn(atan2(Finder.up.cam.global_position.x - m.position.x, Finder.up.cam.global_position.z - m.position.z), true)
	m.pose = "cheer"
	_n["mom"] = m
	Sound.play("door", -8.0)


# ================================================================ what it's made of

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"dk_card":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 0.52, 0), Vector3(0.3, 0.22, 0.012), Color("f4ecd4"), 0, 0.12).box(Vector3(0, 0.6, 0.008), Vector3(0.22, 0.03, 0.004), Color("2c2620")).ball(Vector3(0, 0.62, 0.012), Vector3(0.018, 0.018, 0.018), Color("d84a3a"), 0, 0.2)
			for i in 3: m.box(Vector3(-0.02, 0.555 - i * 0.035, 0.008), Vector3(0.16, 0.008, 0.004), Color("6a5f4e"))
		"dk_bird":
			m.size = Vector3.ZERO
			var c := Color("7c848e")
			m.ball(Vector3(0, 0.17, 0), Vector3(0.11, 0.11, 0.19), c).ball(Vector3(0, 0.31, 0.13), Vector3(0.07, 0.075, 0.075), Color("4a6a68")).ball(Vector3(0, 0.25, 0.11), Vector3(0.075, 0.06, 0.07), Color("7a5a86"))
			m.bar(Vector3(0, 0.31, 0.19), Vector3(0, 0.29, 0.26), 0.018, Color("d8a040")).box(Vector3(0, 0.18, -0.24), Vector3(0.1, 0.025, 0.17), Color("3e444c"))
			for x: float in [-1.0, 1.0]:
				m.ball(Vector3(x * 0.055, 0.33, 0.16), Vector3(0.016, 0.016, 0.016), Color("ff8a3a"), 0, 0.3).bar(Vector3(x * 0.04, 0, 0), Vector3(x * 0.04, 0.1, 0), 0.011, Color("d87a4a"))
				m.box(Vector3(x * 0.11, 0.18, -0.03), Vector3(0.02, 0.1, 0.24), c.darkened(0.2))
		"dk_kite":
			m.size = Vector3.ZERO
			var a := Vector3(0, 0.9, 0)
			var b := Vector3(0.6, 0.2, 0)
			var d := Vector3(0, -0.85, 0)
			var e := Vector3(-0.6, 0.2, 0)
			var mid := Vector3(0, 0.2, 0)
			for z: float in [0.012, -0.012]:
				for q: Array in [[a, b, mid, "d84a3a"], [b, d, mid, "f0c840"], [d, e, mid, "d84a3a"], [e, a, mid, "f0c840"]]:
					var t: Array = [q[0], q[1], q[2]] if z > 0 else [q[1], q[0], q[2]]
					m.quad(t[0] + Vector3(0, 0, z), t[1] + Vector3(0, 0, z), t[2] + Vector3(0, 0, z), t[2] + Vector3(0, 0, z), Color(q[3]), 0, 0.12)
			for i in 6:
				var at := Vector3(sin(i * 1.3) * 0.12, -0.98 - i * 0.24, 0)
				m.box(at, Vector3(0.17, 0.07, 0.03), Color("4a8ac8") if i % 2 else Color("f4ecd4"), 0, 0.12).bar(at, Vector3(sin((i + 1) * 1.3) * 0.12, -1.22 - i * 0.24, 0), 0.008, Color("f4ecd4"), 0, 0, 4)
		"dk_line":
			m.size = Vector3.ZERO
			m.bar(Vector3(-1.6, 1.1, 2.4), Vector3(0, 8.0, 0), 0.01, Color("f4f0e4"), 0, 0.2, 4)
		"dk_leash":
			m.size = Vector3.ZERO
			m.bar(Vector3.ZERO, Vector3(0.0, -0.44, 1.02), 0.018, Color("c83a4a"))
			for i in 10: m.ball(Vector3(cos(i * TAU / 10) * 0.11, -0.45 + sin(i * TAU / 10) * 0.11, 1.08), Vector3(0.034, 0.034, 0.034), Color("e8c84a"), 0, 0.1)
			m.ball(Vector3(0, -0.6, 1.1), Vector3(0.045, 0.055, 0.02), Color("d8e0e8"), 0, 0.3)
		"dk_sign", "dk_end":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 1.0, 0), Vector3(4.4, 1.7, 0.06), Color("1e4a48"))
			var f := Kit.title
			var whole := "THE SECOND WIND"
			var px := 0.4
			var wide := f.get_string_size(whole, HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x
			for i in whole.length():
				if whole[i] == " ": continue
				var x := (f.get_string_size(whole.left(i), HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x + f.get_string_size(whole[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x / 2 - wide / 2) / 100.0 * px
				var lit := kind == "dk_sign" or i in [0, 1, 2, 5, 8, 9] # THE sEcoND
				m.say(Vector3(x, 1.38, 0.05), Vector3.ZERO, whole[i], px, Color("ffd8a0") if lit else Color("28524e"), "title")
			m.say(Vector3(0, 0.62, 0.05), Vector3.ZERO, "VACANCY. RELAX.", 0.28, Color("8affd8") if kind == "dk_sign" else Color("28524e"))
		_: return false
	return true


## The card, held up to read. It's the same one that's beside the camera later on.
class Card extends Mini:
	func _init(o_ := {}) -> void:
		super(o_)
		page_only = true

	func auto() -> void: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.4: return
		if pressed(e) or e.is_action_pressed("g_back"): end(1.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		var q := SdDesk.job()
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.62))
		Finder.note(self, Rect2(size / 2 - Vector2(180, 240), Vector2(360, 450)), {"head": "The Post wants", "say": q.say, "where": q.where + ".", "pay": ["$%d" % q.pay[0], "$%d" % q.pay[1]], "marks": SdDesk.marks(q)}, [false, false, false])
		middle(Vector2(size.x / 2, size.y / 2 + 244), "%s Got it" % Controls.key("use"), 21, UI.TEXT)


# ================================================================ a test

## Where he'd stand for a good one.
static func _stand(g: Game, id: String) -> Vector3:
	match id:
		"pigeon": return Vector3(96.5, 0, 35.6)
		"twins": return Vector3(-27.6, 0, 123.0)
		"sunset": return Vector3(-129.0, 0, 38.6)
		"hall": return Vector3(154.0, 0, 100.0)
		"jogger": return Vector3(-102.0, 0, 142.0)
		"kite": return _n.shadow.position + (_n.shadow.position - KITE).normalized() * Vector3(-1, 0, -1) * 1.65 if is_instance_valid(_n.get("shadow")) else KITE * Vector3(1, 0, 1)
		"duchess": return Vector3(279.5, 0, 145.4)
		"motel": return Vector3(279.0, 0, 211.0)
		"tower": return Vector3(346.0, 0, 266.5)
	return Vector3(11.5, 0, 41.6)


static func _robot_stands(g: Game, _f: Finder) -> void:
	if job().id == "duchess": _call(g)


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the picture desk, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.flags["posted"] = true
	await g.go("pudding", "porch")
	g.set_hour(11.0, true)
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3:
			for q: Dictionary in JOBS: print("  ", q.id, " ", at_(q), " free at ", p.nearest_free(at_(q)))
			bad.call("something they want a picture of isn't there")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if not p.folk.has(HER) or p.folk[HER].position.distance_to(p.things.newsbox.at) > 4.0: bad.call("she isn't at the box")
	await s.use("@" + HER)
	if not Sides.on(SIDE.id) or state() != SHOOT: bad.call("it doesn't begin")
	for i in JOBS.size():
		var q: Dictionary = JOBS[i]
		if num() != i or state() != SHOOT: return bad.call("he hasn't got card %d" % i)
		for m: Array in marks(q): if (m[0] as String).length() > 34: bad.call("a mark's too long: " + m[0])
		if note().hint.length() > 150: bad.call("too much in the corner: " + note().hint)
		g.set_hour(23.0 if i != 7 else 12.0, true) # the wrong time for every one of them
		g.norb.position = p.nearest_free(at_(q) + Vector3(0, 0, q.r + 30.0))
		_next = 0.0
		tick(g, 0.1)
		if q.id == "kite": # the shadow has to be somewhere
			g.set_hour(12.0, true)
			act(g, 0.1)
		if q.get("who", {}).keys().any(func(k: String) -> bool: return not p.folk.has(k) or not p.folk[k].has_meta("dk")): bad.call("somebody's missing for " + q.id)
		if not p.things.has("dk_shot"): return bad.call("nothing to point at for " + q.id)
		if await photo(g): bad.call("he can take it from anywhere: " + q.id)
		for good in [false, true]:
			var to := _stand(g, q.id)
			if p.path(p.things.down.at, p.nearest_free(to)).is_empty(): bad.call("he can't get to where it's taken from: " + q.id)
			g.norb.position = p.nearest_free(to)
			tick(g, 0.1)
			if not here(g): bad.call("he's there, and it doesn't know: " + q.id)
			if Aim.near(g) != "dk_shot": bad.call("no sign over it: %s, %s" % [q.id, Aim.near(g)])
			if note().at == "": bad.call("nothing says what to do there: " + q.id)
			if not good:
				b_plain(g, q)
				continue
			sub()["st"] = SHOOT
			sub()["got"] = 0
			g.story.right = 0
			if not await _hour(g): bad.call("he can't wait for " + q.id)
			if q.id == "kite": g.norb.position = _stand(g, q.id)
			if not await photo(g): bad.call("the camera stays down: " + q.id)
			if state() != GOT or int(sub().got) != 2: bad.call("he can't get a good one of %s: %s" % [q.id, sub().get("got", 0)])
		if num() == i and Photos.tex("dk_" + q.id) == null and DisplayServer.get_name() != "headless": bad.call("it didn't come out: " + q.id)
		var had := Purse.cash()
		G.follow = SIDE.id # there's a case that wants the same box
		await s.use("newsbox")
		if num() != i + 1 or Purse.cash() - had < q.pay[1]: bad.call("no envelope for " + q.id)
		if Post.fresh() > 0 and Post.issues().any(func(l: Array) -> bool: return l[0] == "dk_" + q.id): bad.call("it's in the paper before it's printed")
		if i == JOBS.size() - 1: break
		if card_up(): bad.call("there's another card straight away")
		sub()["next"] = 0.0
		if sub().has("print"): sub().print[1] = 0.0
		_press()
		if not Post.issues().any(func(l: Array) -> bool: return l[0] == "dk_" + q.id): bad.call("it isn't in the paper: " + q.id)
		for k in 40: G.cases["dk_test%d" % k] = -1
		if i in [1, 6]: g.set_hour(12.0, true)
		await _card(s)
	for k in 40: G.cases.erase("dk_test%d" % k)
	g.set_hour(11.0, true)
	people(p)
	await s.use("@" + HER)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	if papers().size() != JOBS.size(): bad.call("%d front pages" % papers().size())
	for q: Dictionary in JOBS: if paper("dk_" + q.id).size() != 5: bad.call("half a front page: " + q.id)
	await g.play(Post.Page.new())
	people(p)
	if g.busy != 0 or not g.norb.visible: bad.call("he's stuck behind the camera")
	print("ROBOT ten pictures for the Post")
	G.extra.erase("sides")
	_clear(p)


## One that's only just good enough goes in as what it is.
static func b_plain(_g: Game, q: Dictionary) -> void:
	sub().get_or_add("how", [])
	var was: Array = sub().how.duplicate()
	sub()["how"] = was + [1]
	if paper("dk_" + q.id)[0] != q.plain[0]: push_error("ROBOT FAILED: the picture desk, the wrong front page for a plain one: " + q.id)
	sub()["how"] = was

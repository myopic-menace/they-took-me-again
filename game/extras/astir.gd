class_name Astir
extends RefCounted
## The town gets on with it. Every few minutes a turn goes by, whether he's there or not: neighbors go out and come home, fall out
## and make up, and Mrs. Hendershot writes it all down. A falling out has a truth in it, and he can go and find it.
##
## Who, over what, and who's really to blame are dealt out afresh, from the town's own seed.
## Others can ask how somebody feels about him, likes("Wanda"), from -3 to 3, and change it, nudge("Wanda", 1).

const TURN := 210.0 # seconds
static var _part := -1 # of the day, when he last looked
static var _wet := false # and the weather
const FOLK := ["Mrs. Hendershot", "Sheriff Buckley", "Ms. Quill", "Kiran", "Wanda", "Dot", "Mom"]
const NEWS := {"astir": {"when": ["card", 4], "in": "pudding", "thing": "@Mrs. Hendershot", "say": ["The town's up to something", "Ask Mrs. Hendershot what I missed."], "c": "8ad0a0"}}
const MEDALS := {"astir": ["Justice Of The Peace", "They asked for the truth. I had it WITH me.", "Find the truth in five fallings out."]}

## [id, what it's about, the complaint, the other side of it, what everybody else says, who's right: {a: the one complaining, b: the other one, n: neither}, how it's left]
const ROWS := [
	["dish", "the casserole dish", "I lent {b} my good casserole dish. In the spring. There was a casserole in it at the time.", "I gave that dish back. I washed it. I put a RIBBON on it.", "I hear there's a dish. I hear it's got a lid.",
		{"a": "A casserole dish, with a plant in it. There's a label. \"PROPERTY OF {b}.\" It's been written over ANOTHER label.", "b": "It's the dish. It's in {a}'s own recycling. The ribbon's still on.", "n": "The dish. It's in the bushes. A goose is sitting in it. He looks settled."},
		"They're sharing it. It goes back and forth on Sundays."],
	["wave", "the wave", "I waved at {b}. A FULL wave. From the shoulder. And I got nothing.", "I nodded! I had both hands full. It was a really big nod.", "Somebody waved, and somebody didn't. That's how wars start.",
		{"a": "A diary page, in the grass. \"Saw {a}. Pretended to be a HEDGE.\" It's signed. It's {b}'s.", "b": "It's a photo, from the Post. That's {b}, in the back. That's the biggest nod I've ever seen. There's motion blur.", "n": "It's a store dummy, in a coat like {b}'s. Somebody's left it by the road. {a} waved at a dummy."},
		"They wave at each other now. It's gone too far. They can't stop."],
	["park", "the parking space", "That's my space. Everybody knows it's my space. {b} was in it for eleven minutes.", "There's no name on it. I looked. I looked for a name for a quarter of an hour.", "It's about a space. I don't think it's about the space.",
		{"a": "There's a name on it. It's under a leaf. It says \"{a}\". The leaf's been taped down.", "b": "I've measured it. This isn't the space. {a}'s space is the NEXT one over.", "n": "It's not a parking space. It's a loading bay for the library. They've both got a ticket."},
		"They take turns. Neither of them drives."],
	["recipe", "the secret ingredient", "{b} made my gravy. MY gravy. I never told anybody what's in it, and there it was.", "It's my grandmother's recipe. It says so. It's got her thumb on it.", "It's nutmeg. Everybody knows it's nutmeg. Don't say I said.",
		{"a": "A recipe card, in {b}'s writing. \"{a}'s gravy. LISTENED THROUGH THE WALL.\"", "b": "It's a very old card. There's a thumbprint in gravy, and it's dated 1931. {b}'s telling the truth.", "n": "It's the back of a bouillon cube box. It's the same recipe. It's on EVERY box."},
		"They're making it together. It's got twice as much nutmeg in it. I can't feel my teeth."],
	["noise", "the noise", "There's a noise, from {b}'s. At night. It goes \"wub\".", "That's not me. I hear it too. I thought it was {a}.", "Wub? No. It's more of a \"wob\".",
		{"a": "It's a receipt. {b} bought a tuba. In the sale.", "b": "It's a washing machine, with one shoe in it. It's {a}'s shoe.", "n": "It's a frog. He's in the drain. The drain makes him sound like a much bigger frog."},
		"They've agreed on ten o'clock. After that it's got to be a \"wib\"."],
	["birthday", "the birthday", "It was my birthday. {b} said, \"Oh, is it?\" And then walked off.", "I walked off to get the cake. And when I came back, there was nobody there.", "I signed a card. I don't know whose it was. I put \"Sorry\", to be safe.",
		{"a": "{b}'s calendar. The day's got a ring around it. \"{a}'S BIRTHDAY. BE OUT.\"", "b": "There's a cake, in a box, in the hedge. \"HAPPY BIRTHDAY {a}\". It's been here for days. ...It's still good.", "n": "I've checked the records. It wasn't {a}'s birthday. It's in March. It's always been in March."},
		"There's been a cake. I got a corner. The corner's the BEST bit."],
	["ladder", "the borrowed rake", "{b} borrowed my rake. I got one back. It wasn't my rake. It was a rake LIKE my rake.", "It's the same rake! It's got a new head. And a new handle.", "I saw a man with a rake. It could've been anybody's rake. It could've been anybody's man.",
		{"a": "Two rakes. One's got \"{a}\" on it, in marker. It's been hidden behind the OTHER one.", "b": "There's a receipt. New head, and a new handle. {b} paid for both. It's the same rake. PHILOSOPHICALLY.", "n": "There's a hole in the ground, with a rake in it. A raccoon's holding the other end."},
		"They've bought a rake between them. It lives in the middle."],
	["joke", "the joke", "I told {b} a joke. On Tuesday. And on Wednesday I heard it at the diner. It got a laugh.", "I've known that joke since I was nine. It's the one about the duck.", "Oh, the duck one? I heard it from the duck.",
		{"a": "It's a napkin. \"{a}'S JOKE. SAY IT'S MINE. DO THE VOICE.\" That's {b}'s handwriting.", "b": "It's an old school yearbook. {b}, age nine. \"MOST LIKELY TO TELL THE DUCK ONE.\"", "n": "It's on a candy wrapper. The whole joke. It was never anybody's."},
		"They tell it together. One does the duck."],
	["bet", "the bet", "{b} owes me five dollars. We shook on it. I said it'd rain, and it rained.", "It didn't rain. It drizzled. There's a difference. I've got it in writing.", "They bet on the weather. The weather's up four dollars.",
		{"a": "There's a puddle, with a ruler in it. {b} measured it. And then crossed it out.", "b": "It's a napkin, signed by both of them. \"DRIZZLE DOES NOT COUNT.\" It's underlined by {a}.", "n": "It's a sprinkler. It's been on since Friday. It never rained at all."},
		"They've bet on something else. It's me. I don't know WHAT about me."],
	["line", "the line at the diner", "I was next. I was next. And {b} got served.", "I'd been there the whole time. I'd dropped a spoon. I was UNDER the counter.", "There was a line? I thought they were just friends.",
		{"a": "A ticket. Number forty one. That's {b}'s. Forty was {a}. FORTY COMES FIRST. I've checked it twice.", "b": "There's a knee print, under the counter. And a spoon. {b} was down there for at least a song.", "n": "It's not the line for food. It's the line for the restroom. They were BOTH in it."},
		"They go in at the same time now. Sideways. Through the one door."],
	["plant", "the flowers", "Somebody's been picking my flowers. And {b}'s got a vase.", "I've got an EMPTY vase. That's just a jar with hopes.", "I had some lovely flowers left on my step. I thought it was a fan.",
		{"a": "There's a trail of petals. It goes from {a}'s to {b}'s. There's a pair of tiny scissors at the end.", "b": "Teeth marks. On the stalks. Those aren't {b}'s. {b} doesn't chew sideways. That's a rabbit.", "n": "They're plastic. They blew away. {a}'s been watering plastic. Since May."},
		"They've planted something together. Nobody knows what it is. It's got a face."],
	["wrong", "the name", "{b} has been calling me \"Linda\". For six years.", "I've never said Linda. I say \"listen, uh\". Quickly.", "Linda? Lovely woman. Always thought so.",
		{"a": "It's a stack of Christmas cards. Six of them. \"TO LINDA, FROM {b}.\"", "b": "I've got it on tape. I've slowed it down. It's \"listen, uh\". It's {b}, being shy.", "n": "There's a Linda. She's real. She's been answering. She looks just like {a} from behind."},
		"They've got name badges. It's helped. It's helped everybody."],
	["sock", "the sock", "There was a sock on my line that wasn't mine. It was {b}'s. It was touching MY socks.", "It blew over. It's a sock. It goes where it wants.", "I heard there were socks involved. I came as soon as I could.",
		{"a": "There's a clothespin on it. Socks don't PIN themselves. {b} was using the line.", "b": "The weather report. \"Gusts. Hold on to your socks.\" It's in the Post. {b}'s in the clear.", "n": "It's MY sock. ...Oh no. It's my sock. I've been looking for him since June."},
		"The socks are a pair now. One each. They're trying it."],
	["advice", "the haircut", "I asked {b} what they thought of my hair. And they said, \"It's hair.\"", "It IS hair. I panicked. It was a compliment by the time I got home.", "Is it different? I didn't like to say it was different. Is it?",
		{"a": "It's a note. {b} wrote it. \"THINGS TO SAY INSTEAD OF 'MY GOD'.\" Number four's \"It's hair.\"", "b": "A letter, never mailed. \"Dear {a}. I think your hair's WONDERFUL. I only said it's hair.\" It's four pages long.", "n": "It's a hat. It's not hair. {a} had a brown HAT on. All day."},
		"They've got the same haircut. It suits one of them."],
]

## How each of them starts. m: they're cross. d: it wasn't them. g: it's sorted out. b: he got it wrong. t: which way of telling the truth they can take.
const VOICE := {
	"Mrs. Hendershot": {"m": ["I'm not one to gossip, Norbert. Get a pen."], "d": ["I know what's being said. I've got a log of who's been saying it."], "g": ["Well. I've written it down. In the GOOD column."], "b": ["I've got you down as \"unreliable\", Norbert. In ink."], "t": 2},
	"Sheriff Buckley": {"m": ["Off the record, son."], "d": ["I've investigated myself. I'm clean."], "g": ["Case closed. That's two I've had."], "b": ["That's a false report, son. I've got a form for that. I've got a LOT of that form."], "t": 0},
	"Ms. Quill": {"m": ["I'll say this quietly, Mr. Plunkett. But I'll be saying it with force."], "d": ["I believe you'll find I have a receipt."], "g": ["I've stamped it \"RESOLVED\". I've been wanting to use that one."], "b": ["I'd look that up again, if I were you. Under \"H\". For \"HASTY\"."], "t": 2},
	"Kiran": {"m": ["Hey, man. I'm not mad. I'm, like, next door to mad."], "d": ["Whoa. Okay. That's not how it went."], "g": ["Aw, man. That's a weight off. That's, like, a whole microwave off."], "b": ["Dude. That was a LOT to say to a person. If it's wrong."], "t": 1},
	"Wanda": {"m": ["Sit down, sugar. I'm going to say something about somebody."], "d": ["Is that what I did? Is it, now?"], "g": ["Well, bless your heart, hat and all. That's a pie on the house. In spirit."], "b": ["Sugar. I've poured coffee on people for less."], "t": 1},
	"Dot": {"m": ["You want to know who I'm not talking to?"], "d": ["Prove it, hon."], "g": ["Huh. All right, then. I'll have to find something else to be mad at."], "b": ["You've got some nerve. I'd charge you for it, but it's not on the list."], "t": 0},
	"Mom": {"m": ["I don't like to say anything, sweetie. So sit down, this'll take a while."], "d": ["Oh, I'd never. Well. I'd never on purpose."], "g": ["You figured it out? My Norbert? I'm calling your aunt."], "b": ["We don't say things like that about people, hon. Not until we're sure. Then we say them quietly."], "t": 1},
}
const WAYS := ["Say it straight.", "Say it gently.", "Get the diagram out."]
const TOLD := [ # what he says, each way
	[["Norb", "It's about {t}. I've LOOKED into it. I'm just going to say it."]],
	[["Norb", "It's about {t}. I want you to know that you're a good person. My mother says to start with that."]],
	[["Norb", "It's about {t}. If you'll look at figure one. That's you. You're the triangle."]]]

## Where the truth's lying about: x, z.
const CLUES := [[24.6, 45.6], [31.6, 49.4], [44.6, 46.6], [64.4, 44.6], [72.0, 45.4], [86.0, 45.2], [95.0, 46.4], [98.2, 59.4], [47.6, 62.4], [25.6, 62.8], [3.4, 45.0], [24.6, 34.8], [40.0, 34.6], [63.6, 35.0], [90.4, 34.4]]

## Out and about: [x, z, which way they face, how they stand, what they say as he goes by, what they say if he stops]
const OUT := {
	"Mrs. Hendershot": [[31.0, 35.2, 0, "stand", ["Forty one inches. It's grown.", "I'm not looking. I'm only facing this way."], [["Norb", "You're outside."], ["Mrs. Hendershot", "The window's being cleaned, Norbert. I'm doing it by hand today."]]],
		[63.0, 36.6, 0, "stand", ["Fourteen minutes late. The bus. I've told them."], [["Mrs. Hendershot", "I've come to see the far end of the street. I only ever get it from the one side."], ["Norb", "How IS it?"], ["Mrs. Hendershot", "Shorter."]]]],
	"Sheriff Buckley": [[14.4, 63.4, 180, "stand", ["Just looking at the pie. Officially."], [["Norb", "Shouldn't you be at your desk?"], ["Sheriff Buckley", "I'm on patrol, son."], ["Norb", "You're looking at a pie."], ["Sheriff Buckley", "It's been looking at me."]]],
		[41.4, 43.8, 0, "stand", ["No ducks. Same as yesterday."], [["Sheriff Buckley", "I come out here to think."], ["Norb", "What about?"], ["Sheriff Buckley", "Well, I was going to. Then you came."]]]],
	"Ms. Quill": [[93.8, 30.0, 90, "sit", ["Shh. I'm on my lunch."], [["Norb", "Who's watching the books?"], ["Ms. Quill", "They're very good for an hour, Mr. Plunkett. It's the magazines I worry about."]]],
		[60.0, 45.0, 30, "stand", ["Volume nine. Four years overdue. I'm walking it off."], [["Ms. Quill", "I'm out collecting. Somebody on this street has \"Birds Of The World, L to P\"."], ["Norb", "...What if he's still on \"O\"?"], ["Ms. Quill", "There's no \"O\" in it, Mr. Plunkett."]]]],
	"Kiran": [[101.6, 36.2, 200, "stand", ["Just getting some air. It's free, man. It's crazy."], [["Norb", "Who's minding the store?"], ["Kiran", "The microwaves, man. They beep if somebody comes in."]]],
		[18.4, 46.6, 0, "stand", ["These swings are, like, for smaller people."], [["Kiran", "I come here on my break."], ["Norb", "To swing?"], ["Kiran", "To think about swinging. I got stuck once."]]]],
	"Wanda": [[23.6, 60.4, 90, "stand", ["Five minutes, sugar. My feet are ringing."], [["Norb", "You've got legs."], ["Wanda", "I've had them the whole time, hon. They're behind the counter."]]],
		[34.0, 62.8, 270, "stand", ["I'm just here for the gas. I don't drive. I like the smell.", "Don't tell Dot I'm checking her prices, sugar.", "I came out for air, hon. This is what they had."], [["Wanda", "I come over and see what Dot's charging for coffee."], ["Norb", "And?"], ["Wanda", "Too much, sugar. She charges for the lid."]]]],
	"Dot": [[45.4, 62.0, 20, "stand", ["I'm on a break. The pumps know."], [["Norb", "Who's on the register?"], ["Dot", "Honesty box."], ["Norb", "What's IN it?"], ["Dot", "A button. And a note that says \"sorry\"."]]],
		[12.2, 45.2, 0, "stand", ["I came to see the grass. It's all right."], [["Dot", "Doctor says I need twenty minutes of nature."], ["Norb", "How long have you been out?"], ["Dot", "I can see a tree from here. I'm counting it."]]]],
	"Mom": [[26.0, 35.6, 60, "stand", ["Yoo hoo! It's only me! And him!", "Have you got a coat, sweetie?"], [["Mom", "I'm heading over to Ida's, hon. She's got a new puzzle."], ["Norb", "What's it of?"], ["Mom", "It's of our house, sweetie. It's a thousand pieces."]]],
		[74.0, 36.4, 0, "stand", ["Look at you, out in the daylight.", "Stand up straight, hon."], [["Norb", "Mother. You're BLOWING my cover."], ["Mom", "I know, sweetie. I brought you a sandwich for it."]]]],
}

## What went on while nobody was looking, and how it left them: [words, better or worse]
const WENT := [
	["{a} and {b} split a pie. It wasn't even. Nobody's said anything.", -1], ["{a} held a door for {b}. {b} was a long way off. It went on for some time.", -1], ["{a} laughed at something {b} said. It wasn't meant to be funny.", -1],
	["{a} and {b} got the same hat. They've agreed to do alternate days.", 1], ["{a} gave {b} a ride. Neither of them has a car.", 1], ["{b} dropped a glove. {a} ran after them with it. It wasn't their glove. They kept it, to be kind.", 1],
	["{a} sang to {b}'s plants. They've come on.", 1], ["{a} told {b} they looked tired. {b} went home and lay down, and it's got around.", -1], ["{a} and {b} sat on the same bench. They both said \"well\". Then they both went home.", 1],
	["{a} returned {b}'s umbrella. It was the first anybody'd heard of it.", 1], ["{a} beat {b} at checkers. {b} says it was chess.", -1], ["{b} sneezed. {a} said \"bless you\" from across the street. I heard it through glass.", 1],
	["{a} was seen looking at {b}'s lawn. With an expression.", -1], ["{a} and {b} pushed a car. It was parked.", 1], ["{a} guessed {b}'s age. OUT LOUD.", -1], ["{a} taught {b} to whistle. I've asked them both to stop.", 1],
	["{b} parked in front of {a}. On foot.", -1], ["{a} brought {b} some soup. {b} wasn't ill. {b} is now.", -1], ["{a} and {b} both reached for the last donut. There was a long silence. The Sheriff ate it.", 1], ["{a} said \"no offense\" to {b}. Then there was some.", -1],
]
const ODD := ["Eleven past nine. A light in the sky. It was looking for its keys.", "A beige car went by. Then it went by again, backwards, saying \"beep\" out loud.", "The goose had a meeting. With the OTHER goose.", "Everybody on the street put their trash out at once. I didn't care for it.", "The statue was facing the other way. Only for an hour.", "A man came to read the meter. He read it a story."]

const FACTS := ["Two people can't both be right. But I've seen SEVEN be wrong.", "Most feuds start over a dish. The Romans had one. It was an empire.", "There's only one umbrella in this whole town. It goes around.", "A nod's a wave with the brakes on.",
	["@Mrs. Hendershot", "A telescope's only rude if it's pointing."], ["@Dot", "The nickel costs more to make than a nickel, Dot. We're all being robbed by a coin."], ["@Kiran", "A microwave's a radio that got hungry."], ["@Mom", "Casserole's French for \"saucepan\". You've been serving us the pan."]]

## They come in after him.
const COMING := {"Mrs. Hendershot": "I saw you go in, dear. I saw me not be here.", "Sheriff Buckley": "I'm in, son. I was out being seen.", "Ms. Quill": "I was gone for six minutes. Nothing was misfiled, I hope.", "Kiran": "Hey, man. I was, like, right outside.",
	"Wanda": "Coming, sugar. I was only getting some air.", "Dot": "I leave for four minutes.", "Mom": "I'm back, hon! Are you hungry?"}

const AGAIN := 1500.0 # seconds till somebody out in the street says the same thing to him as he goes by
static var _said := {} # when they last did
static var _in := 0.0
static var _after := "" # what he was looking for, when he last looked
static var _shown: Array = [] # who's been moved, for this place


static func box() -> Dictionary: return Extras.box("astir")
static func num(k: String) -> int: return int(box().get(k, 0))


static func _sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func _list(k: String) -> Array:
	if not box().get(k) is Array: box()[k] = []
	return box()[k]


## The number that makes this town this town. Anybody can shuffle with it.
static func seed_() -> int:
	if not box().has("seed"): box()["seed"] = randi() % 1000000
	return num("seed")


## A dice of its own for one thing on one turn, so it comes out the same however often it's asked.
static func dice(what: String, turn := 0) -> RandomNumberGenerator:
	var r := RandomNumberGenerator.new()
	r.seed = hash("%d %s %d" % [seed_(), what, turn])
	return r


static func on() -> bool: return G.hero == "Norb" and G.special == "" and Pace.open("astir")


# ================================================================ how they feel

static func likes(who: String) -> int: return clampi(int(_sub("likes").get(who, 0)), -3, 3)


static func nudge(who: String, by: int) -> void: _sub("likes")[who] = clampi(likes(who) + by, -3, 3)


static func _pair(a: String, b: String) -> String: return a + "|" + b if a < b else b + "|" + a


## How two of them get on, from -3 to 3.
static func tie(a: String, b: String) -> int: return clampi(int(_sub("ties").get(_pair(a, b), 0)), -3, 3)


static func _tie(a: String, b: String, by: int) -> void: _sub("ties")[_pair(a, b)] = clampi(tie(a, b) + by, -3, 3)


static func fill(t: String, a: String, b: String) -> String: return t.format({"a": a, "b": b})


static func _row(id: String) -> Array:
	for q: Array in ROWS:
		if q[0] == id: return q
	return ROWS[0]


## The falling out somebody's in, if they are.
static func row_of(who: String) -> Dictionary:
	for r: Dictionary in _list("rows"):
		if who in [r.a, r.b]: return r
	return {}


# ================================================================ a turn goes by

static func note(t: String) -> void:
	var l := _list("log")
	l.append(t)
	while l.size() > 7: l.pop_front()


static func turn() -> void:
	var n := num("turn") + 1
	box()["turn"] = n
	var r := dice("turn", n)
	# the ones that are going on get older. Left alone, they end by themselves, one way or the other
	for q: Dictionary in _list("rows").duplicate():
		q["age"] = int(q.age) + 1
		if int(q.age) == 1 and not q.get("heard", false): note("%s and %s aren't speaking. It's about %s." % [q.a, q.b, _row(q.id)[1]])
		if int(q.age) < (8 if q.get("heard", false) else 4): continue
		_list("rows").erase(q)
		if r.randf() < 0.5:
			_tie(q.a, q.b, 1)
			note("%s and %s made up. All by themselves. %s" % [q.a, q.b, _row(q.id)[6]])
		else:
			_tie(q.a, q.b, -2)
			note("%s and %s never did sort out %s. They cross the road now. Both of them. To the same side." % [q.a, q.b, _row(q.id)[1]])
	var free: Array = FOLK.filter(func(w: String) -> bool: return row_of(w).is_empty())
	if _list("rows").size() < 2 and free.size() > 3 and r.randf() < 0.55: _start(r, free)
	elif free.size() > 1:
		var a: String = free[r.randi() % free.size()]
		free.erase(a)
		var b: String = free[r.randi() % free.size()]
		var used := _list("went")
		var l: Array = range(WENT.size()).filter(func(i: int) -> bool: return i not in used and float(i) not in used)
		if l.is_empty():
			used.clear()
			l = range(WENT.size())
		var i: int = l[r.randi() % l.size()]
		used.append(i)
		note(fill(WENT[i][0], a, b))
		_tie(a, b, WENT[i][1])
	if r.randf() < 0.14: note(ODD[r.randi() % ODD.size()])
	# nobody stays cross with him for ever
	if n % 5 == 0:
		for w: String in FOLK:
			if likes(w) < 0: nudge(w, 1)


static func _start(r: RandomNumberGenerator, free: Array) -> void:
	var had := _list("had")
	var l := ROWS.filter(func(q: Array) -> bool: return q[0] not in had)
	if l.is_empty():
		had.clear()
		l = ROWS.duplicate()
	var q: Array = l[r.randi() % l.size()]
	had.append(q[0])
	free.sort_custom(func(x: String, y: String) -> bool: return x < y)
	var a: String = free[r.randi() % free.size()]
	free.erase(a)
	free.sort_custom(func(x: String, y: String) -> bool: return tie(a, x) < tie(a, y)) # the ones who don't get on, more often
	var b: String = free[mini(r.randi() % free.size(), r.randi() % free.size())]
	_list("rows").append({"id": q[0], "a": a, "b": b, "why": ["a", "b", "n"][r.randi() % 3], "age": 0, "at": r.randi() % CLUES.size()})


static func tick(g: Game, _dt: float) -> void:
	if not on() or not g.story.cases_open(): return
	if not box().has("next"):
		box()["next"] = G.seconds + 30.0
		return
	if G.seconds >= float(box().next):
		box()["next"] = G.seconds + TURN
		turn()
	if g.place.key != "pudding" or g.story.now.get("no_cases", false): return
	come_in(g, _dt)
	var after: String = g.story.goal_id() + G.follow + (str(Sides.next(G.follow).get("at", "")) if Sides.on(G.follow) else "")
	if after != _after: box()["furnished"] = -1 # whoever he's just been sent to had better go home
	_after = after
	if num("furnished") != num("turn") or _part != Hours.part() or _wet != wet(g):
		_wet = wet(g)
		_furnish(g)
	_mutter(g)


# ================================================================ in the street

static func people(p: Place) -> void:
	if p.key == "pudding":
		_shown = []
		box()["furnished"] = -1


## Puts everybody where they are this turn, but only where he can't see it happen.
## Whether somebody can go where the time of day wants him: not if he's in the middle of anything with Norb.
static func off_duty(g: Game, w: String) -> bool:
	if _cast(g, w): return false
	if g.story.goal_id() == "@" + w or (g.story.now.get("on", {}) as Dictionary).has("@" + w): return false
	if Petty.on() and Petty.wants("@" + w): return false
	if Sides.on(G.follow) and Sides.next(G.follow).get("at", "") == "@" + w: return false # the side mission he's on has it happen where they work
	return not sent_to().has("@" + w) and not WeeHours.heard_from().has(w)


static var _sent := {}
static var _sent_for: Array = []

## Everywhere the cases would have him go next. Half the town gets asked about in one go, several times a minute, and it's the
## same for all of them, so it's only worked out once a frame.
static func sent_to() -> Dictionary:
	var for_: Array = now_for()
	if for_ == _sent_for: return _sent
	_sent_for = for_
	_sent = {}
	for c: Dictionary in Cases.LIST:
		var n := int(G.cases.get(c.id, 0))
		if n < 0 or not Cases.is_open(c.id): continue
		var next := Cases.next(c.id)
		if n > 0 or G.follow == c.id or next.has("run"): _sent[next.get("at", "")] = true
	return _sent


## What has to be the same for that to be.
static func now_for() -> Array: return [Engine.get_process_frames(), G.cases.hash(), G.follow, G.step_id, G.flags.size(), G.special]


## The story's put them where they are, and it may be about to call them over.
static func _cast(g: Game, w: String) -> bool: return g.place.folk.has(w) and g.place.folk[w].has_meta("cast")


## Nobody wanders off who's wanted for something. A case he hasn't heard of yet can wait: there's nearly always one of those, so with
## it nobody would ever leave the shop. It doesn't start in the street, either (Story._wanted), and if he comes in, so do they.
static func free_to_go(g: Game, w: String) -> bool:
	if w == "Mom" and (g.story.now.get("id", "") == "photos" or g.story.now.get("mom_away", false)): return false # she's got errands of her own to run, and there's only one of her
	if not off_duty(g, w) or _kept_in(w) or int(_sub("in").get(w, -1)) == num("turn"): return false
	var k := g.story.case_at("@" + w)
	return k == "" or k not in ["petty", "tip", "daily", "last"] and not Cases.find(k).is_empty() and int(G.cases.get(k, 0)) == 0 and G.follow != k


## By a part of a side mission. A story of their own (town.gd, neighbors.gd) they can tell out in the street as well.
static func _kept_in(w: String) -> bool:
	return Extras.having("wants").any(func(f: GDScript) -> bool: return f not in [Town, Neighbors] and f.call("wants", "@" + w))


static func strolling(p: Place, w: String) -> bool: return p != null and is_instance_valid(p.folk.get(w)) and p.folk[w].has_meta("stroll")


## He's standing in somebody's shop, and they're out. They saw him go in.
static func come_in(g: Game, dt: float) -> void:
	_in = _in + dt if g.place.inside >= 0 and g.busy == 0 else 0.0
	if _in < 1.2: return
	_in = 0.0
	for w: String in FOLK:
		if not strolling(g.place, w) or WeeHours.away(g.place.folk[w]): continue
		var who: Person = g.place.folk[w]
		var home: Array = who.get_meta("home")
		if g.place.room_of(home[0]) != g.place.inside or g.place.room_of(who.position) == g.place.inside: continue
		_sub("in")[w] = num("turn")
		var at := home[0] as Vector3
		if at.distance_to(g.norb.position) < 0.9: at = g.place.nearest_free(at + Vector3(1.3, 0, 0))
		who.position = at
		who.pose = home[2]
		who.turn(home[1], true)
		if g.place.things.has("@" + w): g.place.things["@" + w]["at"] = at
		who.remove_meta("out")
		who.remove_meta("stroll")
		box()["furnished"] = -1
		Sound.play("door", -8.0)
		g.face(who, g.norb)
		g.bark(COMING[w], who)


## He's only just come in, so they can go straight where they'd be by now.
static func settle(g: Game) -> void:
	_part = -1
	_furnish(g, true)


static func wet(g: Game) -> bool: return g.weather.kind in ["rain", "storm"]


static func _furnish(g: Game, now := false) -> void:
	var p := g.place
	var n := num("turn")
	var all := true
	for w: String in FOLK + Hours.MORE:
		if p.folk.has(w) and p.folk[w].has_meta("up_late"): continue # she's waiting up for him (needs.gd)
		if p.folk.has(w) and p.folk[w].has_meta("stays"): # still where a scene left her
			if now or FirstGames.her_show(): continue
		if not p.folk.has(w) or WeeHours.away(p.folk[w]) or int(p.folk[w].get_meta("up", -1)) == Hours.part(): continue
		var o := Hours.at(w) # what time it is comes first
		var go := not o.is_empty() and off_duty(g, w) and not (wet(g) and p.room_of(Vector3(o[0], 0, o[1])) < 0) # nobody stands about in the rain
		if not go and w in FOLK:
			var r := dice(w, n)
			o = WellMet.spot(g, w, n) # or he's run into somebody
			var met := not o.is_empty()
			if not met: o = OUT[w][r.randi() % 2]
			go = (met or r.randf() < 0.3) and G.hour > 7.0 and G.hour < 20.5 and not wet(g) and free_to_go(g, w)
		var who: Person = p.folk[w]
		if not who.has_meta("home"): who.set_meta("home", [who.position, who.rotation.y, who.pose])
		var home: Array = who.get_meta("home")
		var to := home[0] as Vector3
		if go: to = Vector3(o[0], 0.5, o[1]) if o[3] == "lie" else p.nearest_free(Vector3(o[0], 0, o[1])) # that's how high a bed is
		var stroll: bool = go and Hours.at(w).is_empty()
		if who.position.distance_to(to) < 0.6:
			if go and not who.has_meta("fk"): who.set_meta("out", o) # the same place as last time, and it could be for something else
			continue
		if not now and (minf(who.position.distance_to(g.norb.position), to.distance_to(g.norb.position)) < 15.0 or p.seen(who.position) and p.seen(to)):
			all = false
			continue
		who.position = to
		who.pose = o[3] if go else home[2]
		who.turn(deg_to_rad(o[2]) if go else home[1], true)
		if p.things.has("@" + w): p.things["@" + w]["at"] = to
		if stroll: who.set_meta("stroll", true)
		elif who.has_meta("stroll"): who.remove_meta("stroll")
		if go: who.set_meta("out", o)
		elif who.has_meta("out"): who.remove_meta("out")
	# and whatever's been left lying about
	for i in 2:
		var id := "as_clue%d" % i
		var q: Dictionary = _list("rows")[i] if _list("rows").size() > i else {}
		var there: bool = not q.is_empty() and q.get("heard", false) and not q.get("clue", false)
		if p.things.has(id) and (not there or p.things[id].get("row", "") != q.id): p.remove(id)
		if there and not p.things.has(id):
			var c: Array = CLUES[int(q.at) % CLUES.size()]
			var at := p.nearest_free(Vector3(c[0], 0, c[1]))
			p.put("as_clue", at.x, at.z, 0, {}, {"id": id, "name": "Something about %s" % _row(q.id)[1], "look": "", "reach": 1.5, "free": true})
			p.things[id]["row"] = q.id
	if all:
		box()["furnished"] = n
		_part = Hours.part()


static func _mutter(g: Game) -> void:
	if G.seconds < float(box().get("hush", 0.0)) or g.norb.talking > 0.0: return
	for w: String in FOLK + Hours.MORE:
		var who: Person = g.place.folk.get(w)
		if who == null or not who.has_meta("out") or who.position.distance_to(g.norb.position) > 4.2 or WeeHours.away(who) or not g.place.clear(who.position, g.norb.position): continue
		var l: Array = who.get_meta("out")[4]
		if l.is_empty(): continue # he's talking to somebody else (well_met.gd)
		if who.pose != "lie": who.face_to(g.norb.position)
		box()["hush"] = G.seconds + 22.0
		var new := l.filter(func(t: String) -> bool: return absf(G.seconds - float(_said.get(w + t, -INF))) > AGAIN)
		if new.is_empty(): return # he's heard it. They look up, and that's all
		var t: String = Fresh.of(new)
		_said[w + t] = G.seconds
		g.bark(t, who)
		return


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "as_clue": return false
	m.box(Vector3(0, 0.02, 0), Vector3(0.34, 0.02, 0.44), Color("f0e8d0"))
	m.box(Vector3(0.12, 0.04, 0.1), Vector3(0.3, 0.02, 0.38), Color("e0c890"))
	m.ball(Vector3(-0.1, 0.07, -0.08), Vector3(0.05, 0.05, 0.05), Color("d84a4a"), 0, 0.5)
	return true


static func wants(id: String) -> bool: return id.begins_with("as_clue")


static func verb(id: String) -> String: return "Have a look" if id.begins_with("as_clue") else ""


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("as_clue"): return false
	var which: String = s.g.place.things[id].get("row", "")
	for q: Dictionary in _list("rows").duplicate():
		if q.id != which: continue
		q["clue"] = true
		Sound.play("clue")
		s.g.place.remove(id)
		await s.g.talk([["Norb", fill(_row(q.id)[5][q.why], q.a, q.b)], ["Norb", ["So it WAS {b}. I've got the truth. It's in my pocket.", "So it wasn't {b}. {a}'s got it wrong. I've got the truth. It's heavy.", "So it's nobody's fault. That's the worst kind. There's nobody to write to."][["a", "b", "n"].find(q.why)].format(q)]])
		s.g.ui.toast("The truth about %s" % _row(q.id)[1], "Take it to %s, or %s." % [q.a, q.b], UI.GREEN)
	return true


# ================================================================ talking

static func hello(s: Story, who: String) -> bool:
	if not on() or who not in FOLK + Hours.MORE or s.g.place.key != "pudding" or not s.cases_open() or not s.g.place.folk.has(who): return false
	var g := s.g
	var p: Person = g.place.folk[who]
	var n := num("turn")
	if _sub("said").get(who, -1) == n or int(_sub("said").get(who, -1)) == n: return false
	var q := row_of(who) if who in FOLK else {}
	if not q.is_empty() and not q.get("in_" + ("a" if q.a == who else "b"), false):
		var mine: bool = q.a == who
		q["in_" + ("a" if mine else "b")] = true
		q["heard"] = true
		box()["furnished"] = -1
		_sub("said")[who] = n
		g.face(p, g.norb)
		await g.talk([[who, VOICE[who]["m" if mine else "d"][0]], [who, fill(_row(q.id)[2 if mine else 3], q.a, q.b)],
			["Norb", Fresh.of(["One of you isn't telling the truth. I'll find it. It's what I do.", "There's a truth in here somewhere. I'll look outside.", "I'll need evidence. People leave it lying about."])] if not q.get("clue", false) else ["Norb", "Interesting. INTERESTING. I've got something to tell you."]])
		if not q.get("told", false):
			q["told"] = true
			g.ui.toast("%s and %s" % [q.a, q.b], "They've fallen out, over %s. The truth's somewhere in town." % _row(q.id)[1], UI.AMBER)
		return true
	if p.has_meta("out") and not Extras.wants("@" + who): # a marker over him means somebody else's file has the words
		_sub("said")[who] = n
		g.face(p, g.norb)
		await g.talk(p.get_meta("out")[5])
		return true
	if who in FOLK and likes(who) <= -2:
		_sub("said")[who] = n
		g.face(p, g.norb)
		await g.talk([[who, VOICE[who].b[0]]])
		return true
	for r: Dictionary in _list("rows"): # word gets round
		if who in [r.a, r.b] or r.get("gossip", false): continue
		r["gossip"] = true
		_sub("said")[who] = n
		g.face(p, g.norb)
		await g.talk([[who, "Have you heard about %s and %s?" % [r.a, r.b]], ["Norb", "I hear everything. ...No. What?"], [who, _row(r.id)[4]]])
		return true
	return false


static func chat(s: Story, who: String) -> Array:
	if not on() or who not in FOLK or s.g.place.key != "pudding": return []
	var l: Array = []
	var q := row_of(who)
	if not q.is_empty() and q.get("in_a" if q.a == who else "in_b", false):
		if q.get("clue", false): l.append(["I've got the TRUTH", func() -> void: await tell(s, q, who)])
		else: l.append(["I've got a theory", func() -> void: await guess(s, q, who)])
	elif likes(who) < 0: l.append(["Say sorry", func() -> void: await sorry(s, who)])
	if who == "Mrs. Hendershot" and not _list("log").is_empty(): l.append(["What did I miss?", func() -> void: await missed(s)])
	return l.slice(0, 2)


static func missed(s: Story) -> void:
	var l := _list("log").duplicate()
	_list("log").clear()
	var says: Array = [["Mrs. Hendershot", Fresh.of(["I've got a page and a half for you, Norbert.", "It's all here. In order of how much I minded.", "Sit down. I've used a new pen."])]]
	for t: String in l: says.append(["Mrs. Hendershot", t])
	says.append(["Norb", Fresh.of(["And NOBODY told me?", "You could run a country.", "I was out for ten minutes."])])
	await s.g.talk(says)


## He's got it, and now he has to say it, and there's a way to say it to each of them.
static func tell(s: Story, q: Dictionary, who: String) -> void:
	var g := s.g
	g.lock()
	s.right = VOICE[who].t if g.robot else -1
	var i := await g.ask(WAYS)
	s.right = -1
	g.hush()
	g.loose()
	i = clampi(i, 0, 2)
	var w: Array = _row(q.id)
	var other: String = q.b if q.a == who else q.a
	var lines: Array = TOLD[i].map(func(t: Array) -> Array: return [t[0], (t[1] as String).format({"t": w[1]})])
	lines.append(["Norb", fill(w[5][q.why], q.a, q.b)])
	var well: bool = i == int(VOICE[who].t)
	lines.append([who, "..."])
	lines.append([who, VOICE[who].g[0] if well else Fresh.of(["Well. You could've said it better. But it's said.", "That's true, is it? It's a pity about the way you SAID it.", "I'll allow it. I didn't enjoy it."])])
	await g.talk(lines)
	_list("rows").erase(q)
	_tie(q.a, q.b, 3)
	nudge(who, 1)
	if well: nudge(other, 1)
	box()["solved"] = num("solved") + 1
	G.cred += 1 if num("solved") <= 10 else 0
	G.nerve = minf(1.0, G.nerve + 0.1)
	note("%s and %s are speaking again. It was you, Norbert. %s" % [q.a, q.b, w[6]])
	Sound.play("win" if well else "good")
	g.ui.toast("The truth is OUT", w[6] if well else "It's settled. %s might have liked it said another way." % who, UI.GREEN)
	box()["furnished"] = -1
	Medals.give(g)
	G.save()


## No evidence, only a hat. It's one in three.
static func guess(s: Story, q: Dictionary, who: String) -> void:
	var g := s.g
	g.lock()
	var i := await g.ask([fill("{b} did it.", q.a, q.b), fill("{b} DIDN'T do it.", q.a, q.b), "It was nobody's fault.", "I'll go and look first."])
	g.hush()
	g.loose()
	if i > 2 or i < 0: return
	if ["a", "b", "n"][i] == q.why:
		q["clue"] = true
		box()["furnished"] = -1
		await g.talk([["Norb", "I don't have any evidence. I've just got a feeling. It's in the hat."], [who, "..."], [who, "You know, that would make sense. Have you got anything to back it up?"], ["Norb", fill(_row(q.id)[5][q.why], q.a, q.b)], ["Norb", "...I had it in my pocket. The whole time."]])
		return
	await g.talk([["Norb", "I don't have any evidence. I've just got a feeling. It's in the hat."], [who, VOICE[who].b[0]]])
	nudge(who, -1)
	Sound.play("bad")
	g.ui.toast("That wasn't it", "%s will remember that. There's evidence in town, and it doesn't guess." % who, Color("ff8a7a"))


## It isn't a word he's had much practice with.
static func sorry(s: Story, who: String) -> void:
	var g := s.g
	g.lock()
	var i := await g.ask(["\"I'm s... I'm ssss...\"", "\"MISTAKES were made. By a hat.\"", "\"I'm sorry YOU'RE upset.\""])
	g.hush()
	g.loose()
	if i == 2:
		await g.talk([[who, "That's not a sorry, is it?"], ["Norb", "It's got the word IN it."]])
		return
	await g.talk([[["Norb", "I'm s... I'm sssss... I'm so..."], [who, "Take your time."], ["Norb", "...SORRY."], [who, "There. That didn't hurt."], ["Norb", "It did. It's still going."]], [["Norb", "Mistakes were made. The hat's been SPOKEN to."], [who, "And what did the hat say?"], ["Norb", "...It's sorry."]]][i])
	nudge(who, 1 if i == 1 else 2)
	Sound.play("good")


## For the dossier: only what he has seen, or been told.
static func about(who: String) -> Array:
	var l: Array = []
	if who not in FOLK: return l
	var q := row_of(who)
	if q.get("heard", false): l.append("Not speaking to %s. It's about %s.%s" % [q.b if q.a == who else q.a, _row(q.id)[1], " I know what happened." if q.get("clue", false) else ""])
	var n := likes(who)
	if n != 0: l.append({3: "Thinks I'm all right. MORE than all right. I've asked for it in writing.", 2: "Likes me. I'm looking into it.", 1: "Nodded at me. On purpose.", -1: "A little mad at me. I was only being accurate.", -2: "Mad at me. There may have been an accusation.", -3: "Not speaking to me. LOUDLY."}[n])
	return l


static func medal(id: String) -> bool: return id == "astir" and num("solved") >= 5


static func left() -> Array:
	return [["Fallings out", mini(num("solved"), 5), 5, "They're about something small. It's always something small", "Somebody in town isn't speaking to somebody"]] if on() else []


# ================================================================ a test

static func robot(g: Game) -> void:
	for q: Array in ROWS:
		if q.size() != 7 or q[5].size() != 3: push_error("ROBOT FAILED: %s is missing something" % q[0])
	for w: String in FOLK:
		if not VOICE.has(w) or OUT[w].size() != 2: push_error("ROBOT FAILED: %s has nothing to say" % w)
	Pace.sub("on")["astir"] = 1
	await g.go("pudding", "porch")
	var s := g.story
	var seen := {}
	for i in 60: # a long time, with nobody looking
		turn()
		for q: Dictionary in _list("rows"): seen[q.id] = 1
		if _list("rows").size() > 2: push_error("ROBOT FAILED: %d at once" % _list("rows").size())
	if seen.size() < 8: push_error("ROBOT FAILED: only %d kinds" % seen.size())
	for i in 9: # and then he gets into all of them
		var tries := 0
		while _list("rows").is_empty() and tries < 40:
			turn()
			tries += 1
		if _list("rows").is_empty():
			push_error("ROBOT FAILED: everybody's friends")
			return
		var q: Dictionary = _list("rows")[0]
		var was := num("solved")
		_sub("said").clear()
		if not await hello(s, q.a): push_error("ROBOT FAILED: %s says nothing" % q.a)
		_sub("said").clear()
		if not await hello(s, q.b): push_error("ROBOT FAILED: %s says nothing" % q.b)
		_furnish(g)
		var id := "as_clue%d" % _list("rows").find(q)
		if not g.place.things.has(id):
			push_error("ROBOT FAILED: no evidence")
			return
		if g.place.path(g.norb.position, g.place.things[id].at).is_empty(): push_error("ROBOT FAILED: can't get to the evidence at %s" % g.place.things[id].at)
		await use(s, id)
		await chat(s, q.a)[0][1].call()
		if num("solved") != was + 1: push_error("ROBOT FAILED: it isn't settled")
	for c: Array in CLUES:
		var at := g.place.nearest_free(Vector3(c[0], 0, c[1]))
		if g.place.path(g.norb.position, at).is_empty() or at.distance_to(Vector3(c[0], 0, c[1])) > 1.6: push_error("ROBOT FAILED: %s isn't a good place" % str(c))
	for w: String in FOLK:
		for o: Array in OUT[w]:
			if g.place.path(g.norb.position, g.place.nearest_free(Vector3(o[0], 0, o[1]))).is_empty(): push_error("ROBOT FAILED: %s can't be got to" % w)
	note("Nothing.")
	await missed(s)
	nudge("Dot", -3)
	s.right = 0 # he means it
	await sorry(s, "Dot")
	s.right = -1
	if likes("Dot") < -2: push_error("ROBOT FAILED: Dot's still cross")
	await _called_over(g)


## Payday, with Kiran out for some air at the far end of town. He's got to be at the diner, and if he isn't, he's got to get there.
static func _called_over(g: Game) -> void:
	var s := g.story
	var was := [G.step, s.now, G.flags.duplicate()]
	s.now = s.steps[s.index("paid")]
	G.step = s.index("paid")
	G.flags.erase("paid")
	G.flags.erase("bought")
	s.people("pudding")
	var k: Person = g.place.folk["Kiran"]
	if free_to_go(g, "Kiran") or off_duty(g, "Kiran"): push_error("ROBOT FAILED: Kiran can walk out on payday")
	k.position = Vector3(OUT.Kiran[0][0], 0, OUT.Kiran[0][1])
	g.norb.position = g.place.nearest_free(Vector3(13.6, 0, 57.6))
	var way := g._from_near(k, g.place.path(k.position, g.norb.position))
	var far := 0.0
	for i in way.size(): far += way[i].distance_to(way[i - 1] if i > 0 else k.position)
	if far > 40.0: push_error("ROBOT FAILED: Kiran's got %d m to walk, with everybody waiting" % far)
	G.step = was[0]
	s.now = was[1]
	G.flags = was[2]
	s.people("pudding")

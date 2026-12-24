class_name ShVideo
extends RefCounted
## Rewind Or Else. Wendell's nineteen, and he's never seen any of them, so as not to be biased. People want "something good", and
## Norb reads the backs of the boxes for them. A dollar in the demo set plays the last five minutes of anything.
## In the shops' box: vi_seen {film: true}.

const INFO := {"name": "Rewind Or Else", "sign": "REWIND OR ELSE", "wide": 6.4, "who": "Wendell", "hours": [11, 23, "\"LATE FEES ARE A STATE OF MIND. ALSO $2.\""], "stands": [7.8, 2.0, 0],
	"wall": "3a4a7a", "trim": "e8a020", "ink": "1c1a2a", "floor": "4a3a5a", "floor_p": 4, "paint": "5a5a8a", "glow": "ffd890", "light": "e8e0ff", "roof": "2a2a3a",
	"shut": "Shut. There's a slot in the door for returns. I said \"hello\" into it. It said \"thunk\".", "poor": "That's, like, $%d short. The computer'd know. It's not on, but it'd KNOW.",
	"quiet": "Everybody's got a tape. They're watching them. That's the business model.", "wants": "It's a box you put things in, and they're somebody else's problem. I've wanted one my whole LIFE.",
	"verbs": {"sh_tapes": "Help people pick a tape", "sh_demo": "Put a dollar in the demo set", "sh_slot": "Look at the returns box", "sh_back": "Peek behind the curtain", "lr_slot": "Drop something in"}}
const NAMES := {"Wendell": "ffc860"}
const LOOKS := {"Wendell": {"skin": "c89070", "hair": "2a2024", "hair_style": "long", "top": "e8a020", "legs": "2a3050", "badge": true, "tall": 1.05}}
const NEWS := {"sh_vi": {"when": ["card", 8], "in": "pudding", "thing": "sh_vi_door", "say": ["A video store", "Rewind Or Else. TAPES. You take them home, and then you have to bring them BACK. It's like a library with threats."], "c": "ffc860"}}
const MEDALS := {"sh_endings": ["Spoiled", "I've seen how everything ends. I'm very calm now.", "See the last five minutes of every film at Rewind Or Else."]}
const FACTS := ["If you pause a tape, it isn't still. It's running on the SPOT.", "There's more than a mile of tape in some of those. If you got lost, you could follow it OUT.", "Every time you watch a tape, it wears out a bit. I've got one that's mostly my MOTHER, taping over it.",
	["@Wendell", "He's got a shelf called \"STAFF PICKS\". It's empty. He says he's still thinking."], ["@Wendell", "He's never been late with a tape. He's never TAKEN one."]]
const HELLO := [["Wendell", "Hey. Welcome to Rewind Or Else."], ["Norb", "Or else WHAT?"], ["Wendell", "Nobody's found out. Everybody rewinds."], ["Norb", "What's good?"], ["Wendell", "I don't know. I haven't seen any of them."], ["Norb", "You work in a VIDEO STORE."],
	["Wendell", "I don't want to be biased."], ["Norb", "..."], ["Norb", "That's the most professional thing I've ever HEARD."]]
const TALK := [
	[["Wendell", "A lady brought one back from 1991."], ["Norb", "What did she owe?"], ["Wendell", "Eleven thousand dollars. I said, \"Did you like it?\" She said, \"It was all right.\" I let her go."]],
	[["Norb", "What do people rent the MOST?"], ["Wendell", "\"Dog Mayor.\""], ["Norb", "What do they rent the least?"], ["Wendell", "\"Dog Mayor 2: The Recount.\""]],
	[["Wendell", "Somebody taped over one. It's meant to be a car chase. It's forty minutes of a birthday."], ["Norb", "Did you take it off the shelf?"], ["Wendell", "No, it's our second most popular tape. He gets a bike."]],
	[["Norb", "Don't you ever wonder how they END?"], ["Wendell", "Every night, man."], ["Norb", "So WATCH one."], ["Wendell", "Then I'd have one less."]],
	[["Wendell", "They keep saying video stores are finished."], ["Norb", "Who's THEY?"], ["Wendell", "Everybody who comes in to rent a video."]]]
const TAGS := ["funny", "scary", "sad", "romance", "loud", "quiet", "animals", "food", "boats", "cars", "long"]
## [name, color, what sort of thing it is, what it says on the back, how it ends]
const FILMS := [
	["Dog Mayor", "d8902a", ["funny", "animals", "loud"], "He ran for the ball. He won the ELECTION. A hilarious tail, with barking.", [["Norb", "The dog gives the keys back. He says he only wanted to run."], ["Norb", "He's running. He's just RUNNING. There's nobody chasing him."], ["Norb", "...I've got something in my eye. It's policy."]]],
	["Dog Mayor 2: The Recount", "7a6a8a", ["sad", "animals", "long"], "He's older now. Every vote is counted. On screen. Bring tissues.", [["Norb", "They've counted them all again. He lost by one."], ["Norb", "It was HIS. He voted for the other dog."], ["Norb", "That's integrity. That's three hours and ten minutes of INTEGRITY."]]],
	["Nobody's Submarine", "2a5a6a", ["scary", "boats", "quiet"], "Two hundred feet down. The engine stops. Someone knocks on the hull. From outside.", [["Norb", "It's a knock. They open the hatch. It's the pizza."], ["Norb", "How'd he get DOWN there?"], ["Norb", "They never say. He's just standing there, in the credits. He's DRY."]]],
	["The Long Driveway", "8a8a7a", ["sad", "cars", "long"], "A father. A son. A sedan. It won't start for most of the picture, and neither will they.", [["Norb", "The car starts. They both look at it."], ["Norb", "He says, \"Well.\" And the son says, \"Well.\""], ["Norb", "I need to go and stand next to my DAD for a minute."]]],
	["Volcano Wedding", "c8482a", ["romance", "loud", "scary"], "She said \"I do\". The mountain said \"BOOM\". Not for the nervous.", [["Norb", "The volcano stops. It was never angry. Nobody'd sent it an INVITATION."], ["Norb", "They've put it at table six. With the cousins."], ["Norb", "It's having a nice time."]]],
	["Grandma Karate", "b83a8a", ["funny", "loud", "food"], "They took her recipe. She took a CLASS. Contains nineteen explosions and a pie.", [["Norb", "She's got the recipe back. She opens it. It says \"Follow the box.\""], ["Norb", "All that KICKING."], ["Norb", "She winks at me. Right at me. I'd follow that woman into a KITCHEN."]]],
	["The Butter Affair", "e8c850", ["romance", "food", "quiet"], "Two rival dairies. One small spoon. They hardly say a word.", [["Norb", "She passes him the butter. That's it. That's the end."], ["Norb", "There was a whole SENTENCE in how she did it."], ["Norb", "I'm fine. I've gone very warm in the ears."]]],
	["Six Men In A Barn", "8a5a34", ["quiet", "animals", "long"], "Winter. A cow. Six men, and what they don't say to each other. Four stars. Four hours.", [["Norb", "The sixth man leaves the barn. He shuts the door behind him."], ["Norb", "There's eleven more minutes of the DOOR."], ["Norb", "The cow knew. The cow knew from the START."]]],
	["Captain Lunch", "2a7ab8", ["boats", "food", "funny"], "He sails the seven seas. He's looking for a SANDWICH. Laughs ahoy.", [["Norb", "He finds it. It's been in his hat the entire time."], ["Norb", "He's eating it, and he's crying, and there's a dolphin CLAPPING."], ["Norb", "I'm going to go home and check my hat."]]],
	["Love In The Parking Structure", "7a7ab0", ["romance", "cars", "sad"], "She was on Level 2. He was on Level 3. Neither would back up.", [["Norb", "They're both at the exit. There's one gate."], ["Norb", "He lets her go first. She lets HIM go first. The gate comes down."], ["Norb", "They're still in there. It's been six YEARS. They look happy."]]],
	["Regatta Of Blood", "8a1a2a", ["scary", "boats", "loud"], "Everyone at the boat race is screaming. Turn it down, the neighbors will call.", [["Norb", "It was the man with the flag. It was always going to be the man with the FLAG."], ["Norb", "He just wanted to be in a boat. Nobody'd ever asked him."], ["Norb", "You could stop so much crime with one extra SEAT."]]],
	["Speed Limit", "3a8a4a", ["cars", "funny", "quiet"], "The world's slowest car chase. You could hear a pin drop. You'll be laughing too much.", [["Norb", "He's caught him. They were both doing eleven miles an hour."], ["Norb", "He writes him a ticket. He helps him find his glasses to READ it."], ["Norb", "That's Sheriff Buckley. That's not an actor. That's a DOCUMENTARY."]]],
]


static func inside(p: Place, x: int, z: int) -> void:
	p.put("sh_tapes", x + 2.8, z + 0.4, 0, {}, Shops.u("sh_tapes", "The wall of tapes"))
	p.put("sh_tapes", x + 2.8, z + 3.9, 0, {"low": 1})
	p.put("bar", x + 7.8, z + 3.0, 0, {"w": 2.6, "c": "e8a020", "till": 1})
	p.put("tv", x + 0.7, z + 6.2, 90, {}, Shops.u("sh_demo", "The demo set"))
	p.put("stool", x + 1.9, z + 6.2, 0, {"c": "e8a020"})
	p.put("sh_slot", x + 7.8, z + 7.2, 180, {}, Shops.u("sh_slot", "The returns box"))
	p.put("curtain", x + 8.6, z + 0.12, 0, {}, Shops.u("sh_back", "A curtain", "", 3.6).merged({"free": true}))
	p.put("poster", x + 6.2, z + 0.1, 0, {"c": "2a2a4a", "t": "STAFF\nPICKS:\n(soon)", "px": 0.18}, {"free": true})


static func job() -> ShJob: return Picks.new()


static func uses(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sh_tapes": await Shops.work(s, "vi", Picks.new(), ["They're going to hate those. I mean, I don't KNOW that. Nobody's told me how they end.", "Not bad. One guy smiled. It's on the security tape. We rent that, too.", "Dude. They all said \"thank you\". Nobody's ever said that. They say \"where's the bathroom.\""])
		"sh_demo": await _demo(s)
		"sh_slot": await Shops.buy(s, "slot")
		"sh_back": g.bark(["Behind the curtain. I braced myself. It's documentaries.", "It's the documentaries. There's a man in there. He's holding one about SOIL. We didn't make eye contact."].pick_random())
		"lr_slot": g.bark(["I dropped a sock in. It went \"thunk\". It's somebody else's sock now.", "Mom's started leaving notes in it. The last one said \"IS THIS A HAMPER? LOVE, MOM.\"", "I've returned eleven things. I never borrowed them. I feel WONDERFUL."].pick_random())
		_: return false
	return true


static func _demo(s: Story) -> void:
	var g := s.g
	var seen := Shops.sub("vi_seen")
	var l := range(FILMS.size()).filter(func(i: int) -> bool: return not seen.has(FILMS[i][0]))
	if l.is_empty(): l = range(FILMS.size())
	var from := int(G.seconds / 300.0) * 3 % l.size() # three of them are in the tray at a time
	var three := range(mini(3, l.size())).map(func(k: int) -> int: return l[(from + k) % l.size()])
	var i := await Shops.pick(g, ["Norb", "A dollar plays the last five minutes of anything. It's the only part they're ever ASKED about."], three.map(func(k: int) -> String: return FILMS[k][0]), "(Watch the static. It's free)")
	if i < 0: return
	if await Shops.short(s, "vi", 1): return
	var q: Array = FILMS[three[i]]
	Sound.play("static", -8.0)
	await g.talk([["Norb", "\"%s.\" Here we go. Nobody TALK." % q[0]]] + q[4])
	if not seen.has(q[0]):
		seen[q[0]] = true
		g.ui.toast(q[0], "He's seen the end of %d of %d." % [seen.size(), FILMS.size()], Color("ffc860"))
		if seen.size() == FILMS.size():
			G.points += 1
			await g.talk([["Wendell", "You've seen all of them? The ends?"], ["Norb", "Every one."], ["Wendell", "Does the submarine guy..."], ["Norb", "Do you WANT to know?"], ["Wendell", "..."], ["Wendell", "No. But it's nice that somebody does."]])
	G.save()


static func medal(id: String) -> bool: return id == "sh_endings" and Shops.sub("vi_seen").size() >= FILMS.size()
static func left() -> Array: return [["Endings", Shops.sub("vi_seen").size(), FILMS.size(), "The demo set, in Rewind Or Else. A dollar each.", "There's a video store in town."]]


static func test(s: Story, bad: Callable) -> void:
	for i in FILMS.size():
		s.right = 0
		await _demo(s)
	if not medal("sh_endings"): bad.call("he's seen %d endings of %d" % [Shops.sub("vi_seen").size(), FILMS.size()])
	for a in FILMS.size(): for b in a: if FILMS[a][2].all(func(k: String) -> bool: return k in FILMS[b][2]): bad.call("two films are the same")
	for i in 200:
		var m := Picks.new({"out": {"pay": 0, "good": 0, "done": 0}})
		m.deal()
		var right := range(m.shelf.size()).filter(func(k: int) -> bool: return m.marks(k) == 3).size()
		if right < 1 or right > 2: bad.call("%d right answers for %s" % [right, m.ask_])
		m.free()


# ================================================================ "something good"
class Picks extends ShJob:
	## They want two things, and there's one they can't stand. The boxes say, on the back, if he reads them.
	const WANT := {"funny": ["I could do with a laugh", "something to make me snort"], "scary": ["I want to sleep with the light on", "I want a good scare"], "sad": ["I'd like a good long cry", "I want to be sad, on purpose"], "romance": ["I want two people to end up together", "something with a bit of KISSING"],
		"loud": ["I'm a little deaf, so make it a noisy one", "I want things to blow up"], "quiet": ["I want something peaceful", "I'd like one with no shouting"], "animals": ["there's got to be an animal in it", "my kid likes creatures"], "food": ["I like it when they eat", "I want to come away hungry"],
		"boats": ["I used to be in the navy", "I like it when there's water"], "cars": ["I like a car in a picture", "I want something with an engine"], "long": ["I've got the whole weekend", "I want my money's worth, by the HOUR"]}
	const HATE := {"funny": "I don't care for comedies. I had one once.", "scary": "Nothing scary. I live alone.", "sad": "Nothing sad. It's my birthday.", "romance": "No love stuff. I've just signed the papers.", "loud": "Nothing noisy. The baby's asleep.", "quiet": "Not a quiet one. I'll hear the CLOCK.",
		"animals": "No animals. I worry about them.", "food": "No food. I'm on a diet.", "boats": "Nothing at sea. I get sick.", "cars": "No cars. I drive a bus all day.", "long": "And not a long one. I've got a roast in the oven."}
	const PEOPLE := ["A man in slippers", "A woman with a roast in the oven", "A grandmother, and her cane", "Two sisters who can't agree", "A man who's had a week", "A babysitter", "A trucker", "A very polite teenager", "A man with one hour to live his life", "Somebody on a first date"]
	const GOOD := ["\"That's the ONE. How did you know?\"", "\"Oh, this looks just like my LIFE.\"", "\"You should have your own shelf.\""]
	const FAIR := ["\"Hm. It's nearly it.\"", "\"I'll watch the parts I like.\""]
	const POOR := ["\"Did you listen to ANY of that?\"", "\"My husband's going to blame me for this.\"", "\"I'll put it back myself.\""]
	var them: Array = []
	var shelf: Array = []
	var ask_: Array = [] # want, want, can't stand
	var words_ := ""

	func box_(i: int) -> Rect2: return Rect2(40 + (i % 4) * 118, 166 + (i / 4) * 152, 104, 140)

	func deal() -> void:
		count = 8
		said = ""
		if them.is_empty():
			them = PEOPLE.duplicate()
			them.shuffle()
		var ok := false
		while not ok:
			shelf = range(FILMS.size())
			shelf.shuffle()
			shelf = shelf.slice(0, 8)
			var it: Array = FILMS[shelf[randi() % 8]][2].duplicate()
			it.shuffle()
			var no: Array = TAGS.filter(func(k: String) -> bool: return k not in it and not ("loud" in it and k == "quiet") and not ("quiet" in it and k == "loud"))
			ask_ = [it[0], it[1], no.pick_random()]
			var right := range(8).filter(func(i: int) -> bool: return marks(i) == 3).size()
			ok = right in [1, 2] and range(8).any(func(i: int) -> bool: return marks(i) < 3 and ask_[2] in FILMS[shelf[i]][2]) # somebody has to be put off
		var w: Array = [WANT[ask_[0]].pick_random(), WANT[ask_[1]].pick_random()]
		words_ = "\"%s, and %s. %s\"" % [w[0].left(1).to_upper() + w[0].substr(1), w[1], HATE[ask_[2]]]

	func marks(i: int) -> int:
		var q: Array = FILMS[shelf[i]][2]
		return int(ask_[0] in q) + int(ask_[1] in q) + int(ask_[2] not in q)

	func choose() -> void:
		var k := marks(at_)
		served([0, 0, 1, 3][k], (GOOD.pick_random() + " $3." if k == 3 else FAIR.pick_random() + " $1." if k == 2 else POOR.pick_random()), k == 3)

	func _draw() -> void:
		if shelf.is_empty(): return
		frame("SOMETHING GOOD: %d of %d" % [mini(n + 1, many()), many()], "%s: read the boxes. %s: \"You want THIS one.\" %s: stop" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		var a := area.position
		text(a + Vector2(40, 84), them[n % them.size()], 21, UI.AMBER, Kit.bold)
		words(Rect2(40, 92, 800, 62), words_, 23, UI.TEXT, Kit.hand)
		for i in shelf.size():
			var r := box_(i)
			var q := Rect2(a + r.position, r.size)
			var c := Color(FILMS[shelf[i]][1])
			draw_rect(q, c.darkened(0.45))
			draw_rect(q.grow(-5), c.darkened(0.12))
			draw_rect(Rect2(q.position + Vector2(5, 98), Vector2(94, 37)), Color("1c1a22"))
			for x: float in [30.0, 74.0]: draw_arc(q.position + Vector2(x, 116), 9, 0, TAU, 18, Color("c8c4d0"), 3)
			words(Rect2(r.position + Vector2(11, 10), Vector2(86, 84)), FILMS[shelf[i]][0], 18, Color("fff8e8") if c.get_luminance() < 0.5 else Color("1c1620"), Kit.bold)
			if wait > 0.0 and marks(i) == 3: draw_rect(q, UI.AMBER, false, 5)
		ring(box_(at_))
		var b := Rect2(a + Vector2(530, 166), Vector2(310, 292)) # the back of it
		draw_rect(b, Color(FILMS[shelf[at_]][1]).darkened(0.45))
		draw_rect(b.grow(-8), Color("f0e8d4"))
		words(Rect2(550, 184, 270, 56), FILMS[shelf[at_]][0], 24, Color("2a2030"), Kit.bold)
		words(Rect2(550, 248, 270, 128), FILMS[shelf[at_]][3], 21, Color("3a3040"))
		if said != "":
			draw_rect(Rect2(b.position + Vector2(8, 212), Vector2(294, 72)), Color("1c1a22"))
			words(Rect2(550, 384, 270, 60), said, 21, OK if fine else NO, Kit.hand)
		till(Vector2(700, 492))

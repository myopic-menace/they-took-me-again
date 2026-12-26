class_name LastParty
extends RefCounted
## SPOILERS. The last case, from the board to the lights. He's worked out that N.P. is some poor man the whole town's lying in
## wait for, so he goes to the bingo hall to get him OUT. Everybody in there is trying very hard to be furniture.
## Steps lp_*, run as an aside by the case "last" (story.gd: _theory, _party). Whoever's case he closed has come, or sent something.
## How it goes: docs/spoilers/lastparty-SPOILERS.md

const ASIDES := ["lp"]
const FACTS := [
	"Musical chairs is a game about there not being enough. It's the most honest party game.",
	"A party horn unrolls because it's been told to stay rolled up. You can hear it's had ENOUGH of that.",
	"The first birthday candles were for the moon. You blew them out so it'd get the smoke. It's never written back.",
	"A balloon loses a little air through its own skin, all night. It's the bravest thing in the room.",
	["@Mom", "You were there when I was born, Mother. You're my only witness."]]
const HATS := [["lp_trilby", "The Right One", "Narrow brim. Extra large. They looked it up. It's a trilby.", "won"]]
const NAMES := {"Everybody": "ffd86a"}

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


static func shut(id: String) -> bool: return int(G.cases.get(id, 0)) < 0
static func any(ids: Array) -> bool: return ids.any(shut)
static func steps(s_: Story) -> Array: return LastParty.new(s_)._steps()


func say(who: String, words: String) -> void: await s.say(who, words)


func talk(lines: Array) -> void: await s._case_talk(lines)


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "lp_trilby": return false
	var c := Color("3a3f52")
	m.at(Vector3(0, y, -0.01), Vector3(-6, 0, 3)).cyl(Vector3.ZERO, 0.222, 0.212, 0.018, c, 15, 0, 20).cyl(Vector3(0, 0.015, 0), 0.158, 0.126, 0.15, c, 15, 0, 16)
	m.cyl(Vector3(0, 0.02, 0), 0.161, 0.156, 0.04, Color("e8b83a"), 0, 0.05, 16).box(Vector3(0, 0.166, 0), Vector3(0.04, 0.02, 0.2), c.darkened(0.4))
	m.bar(Vector3(0.155, 0.04, 0.02), Vector3(0.2, 0.17, -0.03), 0.012, Color("f4f0ea"), 0, 0, 6, 0.004).at()
	return true


# ================================================================ the board

## What the loose ends say about HIM. He reads them out. He doesn't hear it.
const KNOWN := {"birds": "He's never left the house when they want him to.", "mayor": "They try it every single year, and he never turns up.", "tenders": "He must really like tenders.", "record": "He's thirty four.", "hole9": "He's got an enormous head."}


func theory() -> void:
	var found := s.ends()
	var l: Array = []
	for i in range(0, mini(found.size(), 12), 4): l.append(["Norb", " ".join(found.slice(i, i + 4))])
	await talk(l)
	g.lock()
	var i := await g.ask(["\"It's a birthday party.\"", "\"It's an ambush.\"", "\"It's a cult. With catering.\""])
	await say("Norb", ["A birthday party. ...In secret? Who hides a birthday party from the person who'd... no. No, it's worse than that.", "An ambush. The whole town, in the dark, in one room. That's not a crime wave. That's a crowd.", "A cult, with hats. And tenders. Honestly, I'd have joined, if they'd asked. But who's it all for?"][i])
	await say("Norb", "Two letters. They're at the bottom of everything. N.P." + (" The poor man I wrote to. My letter never even FOUND him." if Extras.box("np").has("sent") else " It isn't a group. You don't keep a secret from a group. It's one man, and nobody's told him."))
	await say("Norb", "So what do I know about him?")
	var know: Array = KNOWN.keys().filter(shut).map(func(k: String) -> String: return KNOWN[k])
	if know.is_empty(): know = ["He doesn't get out much.", "Everybody goes pink when I ask about him."]
	for k in range(0, mini(know.size(), 6), 3): await say("Norb", " ".join(know.slice(k, k + 3)))
	await say("Norb", "...I think I'd LIKE him.")
	i = await g.ask(["\"Somebody's got to warn him.\"", "\"He'll be terrified.\"", "\"...Do I KNOW him?\""])
	await say("Norb", ["It's too late to warn him. It's Tuesday.", "A shy man, in the dark, and the whole town shouting at once. It'd finish him.", "Do I know him? ...No. I'd have NOTICED a man like that."][i])
	await say("Norb", "The bingo hall. Eight o'clock. I'm not going in there to catch anybody. I'm going in there to get him out.")
	g.hush()
	g.loose()


# ================================================================ who's there

const HIDING := [["Wanda", 104.0, 56.0, 40], ["Mrs. Hendershot", 111.8, 56.2, 300], ["Ms. Quill", 111.6, 54.0, 300], ["Kiran", 104.0, 54.2, 60], ["Dot", 112.8, 58.4, 270], ["Gus", 103.2, 58.2, 80], ["Brad", 109.6, 53.2, 0], ["Sheriff Buckley", 106.2, 53.0, 20], ["Mom", 107.9, 54.0, 0], ["Zib", 103.2, 60.0, 90]]
const AROUND := [["Wanda", 106.4, 54.0, 30], ["Sheriff Buckley", 104.4, 53.4, 40], ["Mrs. Hendershot", 109.6, 54.0, 330], ["Ms. Quill", 111.2, 53.6, 320], ["Kiran", 103.4, 55.8, 70], ["Dot", 112.8, 55.4, 290], ["Gus", 102.9, 57.2, 90], ["Brad", 112.9, 57.0, 270], ["Regular Steve", 104.2, 60.0, 130], ["Mom", 109.8, 58.6, 300], ["Zib", 106.2, 59.9, 150], ["Glorna", 111.0, 60.2, 220]]
## Those who only come if he's closed the case they're from: [who, which, where].
const CAME := [["Dad", "solder", 111.6, 58.9, 290], ["Vern", "wheel", 102.8, 52.2, 40], ["Ruthie", "wheel", 103.7, 52.0, 10], ["Todd", "todd", 113.2, 52.2, 320], ["Tammy", "tenderwar", 113.2, 59.0, 270], ["Hank", "tenderwar", 113.2, 60.2, 270], ["Lonesome Lou", "squeeze", 107.2, 52.0, 0], ["Doris", "lost", 105.6, 52.0, 10], ["Goose", "geese", 108.6, 60.2, 200]]
const PAPER := ["Mom", "Wanda", "Sheriff Buckley", "Mrs. Hendershot", "Ms. Quill", "Kiran", "Dot", "Gus", "Brad", "Regular Steve", "Dad", "Vern", "Ruthie", "Todd", "Tammy", "Hank", "Doris"]


func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	var p := g.place.person(who, x, z, turn, pose)
	if who in PAPER:
		var l: Dictionary = Cast.look(who).duplicate()
		l.hat = "fedora"
		p.wear(l)
	return p


## Everybody being furniture.
func _hide() -> void:
	var p := g.place
	p.lock("bingodoor", "I'm not leaving without him.")
	for q: Array in HIDING: _put(q[0], q[1], q[2], q[3], "cower")
	var lamp := p.person("Regular Steve", 104.8, 59.6, 150)
	var l: Dictionary = Cast.look("Regular Steve").duplicate()
	l.hat = "lampshade"
	lamp.wear(l)
	if p.things.has("lp_sheet"): return
	p.put("lp_sheet", 108.0, 57.0, 0, {}, Places.u("lp_sheet", "Something under a sheet", "", {"reach": 1.6}))
	p.put("lp_chair", 108.0, 53.9, 0, {}, Places.u("lp_chair", "A chair with a card on it", "", {"reach": 1.5}))


## The room with the lights on, and whatever people brought.
func _light() -> void:
	var p := g.place
	if p.things.has("lp_sheet"): # it was a cake
		for id: String in ["lp_sheet", "lp_chair"]:
			p.things[id].node.queue_free()
			p.things.erase(id)
	p.lock("bingodoor", "I'm not leaving. I only just got invited.")
	s._decorate()
	for q: Array in AROUND: _put(q[0], q[1], q[2], q[3])
	for q: Array in CAME:
		if shut(q[1]) or q[0] == "Goose" and any(["vote", "goose"]): _put(q[0], q[2], q[3], q[4], "stand")
	if not p.things.has("lp_pie"): p.put("lp_pie", 105.2, 58.6, 0, {}, Places.u("lp_pie", "The pie", "The tag used to say \"HOLD FOR N.P.\" Somebody's crossed out \"HOLD\".", {"free": true}))
	if shut("golden") and not p.things.has("lp_six"): p.put("lp_six", 111.3, 51.9, 0, {}, Places.u("lp_six", "One tender. Six feet long", "It's on two trestles. There's a little flag in the middle, so that nobody gets lost.", {"reach": 1.7}))
	if shut("falls") and not p.things.has("lp_falls"): p.put("lp_falls", 112.9, 53.9, 0, {}, Places.u("lp_falls", "The honey mustard fountain", "It goes round and round. There's a dipping side and a wishing side. I've used the wrong one."))
	if any(["highscore", "human"]) and not p.things.has("lp_ball"): p.put("mirrorball", 108.0, 55.6, 0, {}, Places.u("lp_ball", "The mirror ball", "I'm in it. I'm in it four HUNDRED times. I'm finally a MAJORITY.", {"free": true, "y": 0.7, "reach": 0.8}))
	if shut("people") and not p.things.has("lp_bass"): p.put("bigbass", 109.1, 51.25, 0, {}, Places.u("lp_bass", "Big Dennis", "On loan from the county. There's a card: \"ONE SONG. ONCE. DON'T PRESS IT TWICE.\"", {"reach": 1.7, "free": true}))


## What they say: the first time, and then the second. The first name in front of a line is the case it's from.
const SAYS := {
	"Mom": [["loaf", [["Mom", "Don't fill up on cake, hon. There's meatloaf for a hundred."], ["Norb", "There's thirty four of us."], ["Mom", "You'll take some home, then."]]],
		["asleep", [["Mom", "You wrapped half of those presents yourself, hon. In your sleep."], ["Norb", "Which half?"], ["Mom", "The neat half."]]],
		["", [["Mom", "You were three weeks early, hon. And then you changed your mind. You wouldn't come out then, either."], ["Norb", "I was gathering evidence."]]]],
	"Wanda": [["", [["Wanda", "That's the seventh cake, sugar. We ate the other six in the parking lot."], ["Norb", "Were they good?"], ["Wanda", "They were a little quiet."]]],
		["reserved", [["Wanda", "I set a place for Mr. Pottle, sugar. Force of habit."], ["Norb", "Did he come?"], ["Wanda", "No. But somebody's had his cake."]]],
		["", [["Wanda", "Don't you go turning it around, now. It's only iced on the front."]]]],
	"Sheriff Buckley": [["dice", [["Sheriff Buckley", "This is yours. I had it drilled. I went back twice about the ring."], ["Norb", "It's a keyring. It's got a KEY on it."], ["Sheriff Buckley", "It's to this hall. So you don't have to wait to be asked."]]],
		["", [["Sheriff Buckley", "I said it early."], ["Norb", "You said you were the wind."], ["Sheriff Buckley", "I panicked, son."]]]],
	"Mrs. Hendershot": [["postcard", [["Mrs. Hendershot", "I'd written down two things to do tonight, dear. \"Wear the hat. Don't cry.\""], ["Norb", "You've got the hat on."], ["Mrs. Hendershot", "Yes. That's the one I managed."]]],
		["clocks", [["Mrs. Hendershot", "I've had a word with the town clock, dear. It's ten to nine till you've finished."], ["Norb", "You can't just STOP it."], ["Mrs. Hendershot", "I had twenty seven minutes put by."]]],
		["klaus", [["Mrs. Hendershot", "Klaus sends his love, dear. All nineteen pieces of him."]]],
		["", [["Mrs. Hendershot", "8:41 PM. Norbert has a second slice."], ["Norb", "I haven't had a FIRST one."], ["Mrs. Hendershot", "I like to get ahead, dear."]]]],
	"Ms. Quill": [["book", [["Ms. Quill", "You had our only copy of \"How To Throw A Surprise Party\" for nine weeks, Mr. Plunkett."], ["Norb", "I thought it was about AMBUSHES."], ["Ms. Quill", "We had to do it from memory. That'll be four dollars ten."]]],
		["", [["Ms. Quill", "Five rehearsals. I gave notes. The Sheriff was early at every one of them."], ["Norb", "He's very consistent."], ["Ms. Quill", "You may be as loud as you like tonight. I've brought earplugs. I've brought them for the street."]]]],
	"Kiran": [["birds", [["Kiran", "Six parties, Gerald's sent me the same thing. \"N.P. HAS NOT LEFT.\" Tonight I got the other one. I had to pull the van over."], ["Norb", "What did it say?"], ["Kiran", "It said \"BRING ICE\"."]]],
		["stars", [["Kiran", "Gerald reviewed you again. He went right across the keys while I was tying balloons."], ["Norb", "How many stars?"], ["Kiran", "Five, man. And then it just says \"GRAVEL\"."]]],
		["", [["Kiran", "You come in every day, man. EVERY day. I had two hundred balloons behind the counter."], ["Norb", "You said they were batteries."], ["Kiran", "And then you explained batteries to me."]]]],
	"Dot": [["gator", [["Dot", "There's two toilets for all of us. I've put a hubcap on each key. Nobody's walking off with it."]]],
		["", [["Dot", "Every one of those balloons came off my pump."], ["Norb", "Is it regular?"], ["Dot", "It's premium. It's your birthday."]]]],
	"Gus": [["ranch", [["Gus", "Forty gallons of ranch. I've backed it up to the door."], ["Norb", "Is it for the fountain?"], ["Gus", "It's for you. The fountain's got its own."]]],
		["", [["Gus", "Best party I ever walked to."], ["Norb", "How many stars?"], ["Gus", "I'd come again. I HAVE come again. This is my seventh."]]]],
	"Brad": [["room6", [["Brad", "I'm not filming it. It's on my invitation. \"BRAD: DO NOT FILM IT.\""], ["Norb", "So what are you going to do?"], ["Brad", "I guess I'm just going to have been here."]]],
		["", [["Brad", "I've known about this for SIX YEARS, man. My whole thing is telling people stuff."], ["Norb", "You debunked my own birthday to my face."], ["Brad", "And it hurt."]]]],
	"Regular Steve": [["", [["Regular Steve", "I WAS THE LAMP."], ["Norb", "You were very good. I nearly hung my coat on you."], ["Regular Steve", "THAT IS A DIFFERENT PART. I ALSO AUDITIONED FOR THAT."]]],
		["suggest", [["Regular Steve", "THERE WAS ONE MORE SUGGESTION IN THE BOX. \"A PARTY FOR NORBERT.\" IT WAS IN CRAYON."], ["Norb", "...That was me."], ["Regular Steve", "YES. NOBODY HAD STARTED."]]],
		["", [["Regular Steve", "I HAVE BROUGHT YOU A GIFT. IT IS A LAMP. HIS NAME IS ALSO STEVE."]]]],
	"Zib": [["smallstep", [["Zib", "Norb! Look out the window! Somebody's turned your Moon to PARTY! It's PINK!"], ["Norb", "That's Kevin. He's closed early for us."]]],
		["whospoon", [["Zib", "I've put the radio under the table. It's on. Come Down's got a paper hat on."], ["Norb", "How do you know?"], ["Zib", "It rustles. And then it goes \"clink\"."]]],
		["", [["Zib", "I've never seen one of these from the TOP side of the table."], ["Norb", "I keep wanting to get under it."], ["Zib", "We could go under it for a bit."]]]],
	"Glorna": [["escaped", [["Glorna", "We came in the wagon, dear. Your mother let me signal."], ["Norb", "Who's looking after it?"], ["Glorna", "That nice guard. He's out there with it now. He's brought it a slice of cake."]]],
		["", [["Glorna", "Is this the one where you hit something with a stick till candy falls out? I've brought a stick."], ["Norb", "That's a different party."], ["Glorna", "I'll keep it by me, dear. You never know."]]]],
	"Dad": [["", [["Dad", "I got you a present, champ. I got it on the way home."], ["Norb", "...It's solder."], ["Dad", "It's the RIGHT solder. I took my time."]]],
		["", [["Dad", "There's a line for the cake. I'm first."], ["Norb", "How long have you been in it?"], ["Dad", "I don't like to say."]]]],
	"Vern": [["", [["Vern", "We came down."], ["Ruthie", "Both feet."], ["Vern", "Both at once. She counted to three."], ["Ruthie", "HE went on two."]]]],
	"Ruthie": [["", [["Ruthie", "It's very low, isn't it? The ground. You forget."], ["Vern", "She's waved at everybody. From about a foot away."]]]],
	"Todd": [["", [["Todd", "They asked me how you hide a whole town in one room."], ["Norb", "How DO you?"], ["Todd", "You don't. You get somebody who's looking for one man."]]]],
	"Tammy": [["", [["Tammy", "It's his sauce. On MY tenders."], ["Norb", "That's peace, Tammy. That's what it tastes like."], ["Tammy", "It's only till midnight. ...It's very good sauce."]]]],
	"Hank": [["", [["Hank", "Don't tell her. I've had nine of hers. I hid the ninth in my hat."]]]],
	"Lonesome Lou": [["", [["Lonesome Lou", "\"Happy Birthday\". The forty minute version. That was the introduction."], ["Norb", "When do the words come in?"], ["Lonesome Lou", "About ten to nine."]]]],
	"Doris": [["", [["Doris", "I've shut the desk for the night, hon. If anybody's lost anything, they'll have to be brave about it."], ["Doris", "I've got something of yours. It'll keep till after the candles."]]]],
	"Goose": [["", [["Goose", "Honk."], ["Norb", "I'm the guest of honor."], ["Goose", "..."], ["Norb", "N.P. It'll be under \"P\"."], ["Goose", "Honk."], ["Norb", "Thank you. Nice sash."]]]]}


## What this one's got to say to him next.
static func words(who: String) -> Array:
	var l: Array = SAYS.get(who, []).filter(func(q: Array) -> bool: return q[0] == "" or shut(q[0]))
	if l.is_empty(): return []
	var n := int(G.looked.get("lp_" + who, 0))
	return l[mini(n, l.size() - 1)][1]


func _met() -> int: return g.place.folk.keys().filter(func(n: String) -> bool: return SAYS.has(n) and G.looked.has("lp_" + n)).size()
func _guests() -> int: return g.place.folk.keys().filter(func(n: String) -> bool: return SAYS.has(n) and g.place.folk[n].position.x > 102.0 and g.place.folk[n].position.z > 51.0).size()


func _meet(who: String) -> void:
	await talk(words(who))
	var new_: bool = not G.looked.has("lp_" + who)
	G.looked["lp_" + who] = int(G.looked.get("lp_" + who, 0)) + 1
	if not new_: return
	s.now["sub"] = "%d of %d said hello to. The cake's in the middle, for when I'm ready." % [_met(), _guests()]
	g.ui.goal(s.now.goal, s.now.sub)
	if _met() == _guests():
		await talk([["Norb", "That's everybody. I've spoken to everybody. On purpose."], ["Mrs. Hendershot", "9:02 PM. He's gone all the way around, dear. I've underlined it."]])


# ================================================================ the steps

const DARK := {"lp_hats": "@Wanda", "lp_lamp": "@Regular Steve", "lp_sheet": "lp_sheet"}


func _steps() -> Array:
	var on := {"@Regular Steve": _lamp, "lp_sheet": _sheet, "lp_chair": _chair} # nobody's THERE. It's a lamp, and some hats
	var verbs := {"@Regular Steve": "Look at the lamp", "lp_sheet": "Look under it", "lp_chair": "Read the card"}
	for q: Array in HIDING:
		on["@" + q[0]] = _hats
		verbs["@" + q[0]] = "Look at the hats"
	var room := {"cake": _cake}
	for who: String in SAYS: room["@" + who] = _meet.bind(who)
	return [
	{"id": "lp_dark", "aside": true, "no_cases": true, "mom_away": true, "place": "pudding", "spot": Vector3(107.5, 0, 60.0), "turn": 180.0, "hour": 20.0, "title": ["TUESDAY. EIGHT O'CLOCK.", "Get Him Out"], "goal": "Find N.P. before they do", "sub": "He's got to be in here somewhere. Look around.",
		"at": func() -> String:
			for k: String in DARK:
				if not G.did(k): return DARK[k]
			return "lp_chair",
		"need": ["lp_lit"], "verbs": verbs,
		"cast": _hide,
		"run": func() -> void:
			G.looked["lp_torch"] = int(G.did("torch_on"))
			G.flags["torch_on"] = true
			g.ui.fade(0.0, 1.2)
			Sound.music("")
			await g.talk([["Norb", "It's unlocked. It's never unlocked. ...Mister P.? Sir?"], ["Norb", "Don't be alarmed. I'm a friend. I've got a flashlight, and a very soft voice."]]),
		"on": on,
		"after": func() -> void:
			G.flags["torch_on"] = int(G.looked.get("lp_torch", 0)) > 0},

	{"id": "lp_room", "aside": true, "no_cases": true, "mom_away": true, "place": "pudding", "back": Vector3(107.7, 0, 59.4), "hour": 20.6, "goal": "Go to my own party", "sub": "Everybody's here. The cake's in the middle, for when I'm ready.", "at": "cake", "need": ["lp_done"], "verbs": {"cake": "Blow out the candles"},
		"cast": _light, "on": room,
		"run": func() -> void:
			g.ui.fade(0.0, 0.4)
			Sound.music("audit"),
		"after": func() -> void:
			g.place.unlock("bingodoor")
			_close()
			s.come_back()}]


func enter() -> void:
	G.follow = "last"
	await g.ui.fade(1.0, 0.8)
	await s.go_aside("lp_dark")


## It's shut. What the room's for, and what it's worth.
func _close() -> void:
	var first := not G.did("party")
	G.cases["last"] = -1
	if G.follow == "last": G.follow = ""
	G.flags["party"] = true
	if first:
		G.cred += 34
		g.ui.toast("Case closed: Who Runs Pudding Falls?", "Everybody. For you. The bingo hall's open now.", UI.AMBER)


# ---- in the dark

func _hats() -> void:
	if G.did("lp_hats"):
		await g.talk([["Norb", "Still breathing. For hats."]])
		return
	await g.talk([["Norb", "Hats. A whole row, behind the pew. Somebody's left their HATS here."], ["Norb", "...They're going up and down."], ["Somebody", "Shh."], ["Somebody else", "YOU shh."], ["Norb", "Old building. The pipes talk."]])
	s.done("lp_hats")


func _lamp() -> void:
	if G.did("lp_lamp"):
		await g.talk([["Regular Steve", "I AM STILL A LAMP."]])
		return
	await g.talk([["Norb", "It's a floor lamp. It's wearing shoes."], ["Regular Steve", "I AM A LAMP."], ["Norb", "...Yes. Sorry. I can see that now."], ["Regular Steve", "THANK YOU. PLEASE DO NOT TURN ME ON."]])
	s.done("lp_lamp")


func _sheet() -> void:
	if G.did("lp_sheet"):
		await g.talk([["Norb", "I'm not looking under there twice. Some things want to be under a sheet."]])
		return
	g.lock()
	await say("Norb", "Something under a sheet. It's three tiers high. I can smell... honey mustard.")
	await say("Sheriff Buckley", "SURPRI")
	g.hush()
	Sound.play("bonk")
	await g.wait(0.9)
	await say("Norb", "WHO SAID THAT?")
	await g.wait(0.5)
	await say("Sheriff Buckley", "...The wind.")
	await say("Norb", "...Okay.")
	g.hush()
	g.loose()
	s.done("lp_sheet")


## There's one seat with a cushion on it.
func _chair() -> void:
	var mom: Person = g.place.folk["Mom"]
	g.lock()
	await say("Norb", "They've got a chair for him. It's the only one with a cushion. There's a card. \"N.P.\"")
	await say("Norb", "It's facing the door. So they can see his face when it happens.")
	await say("Norb", "...Well, I'm here first. Not on MY watch.")
	g.norb.turn(0.0)
	g.norb.pose = "lecture"
	g.cam(Vector3(108.0, 0, 56.0), 11.0)
	await say("Norb", "N.P.! IF YOU CAN HEAR ME! DON'T COME IN! IT'S A TRAP! THEY'VE GOT A CAKE!")
	g.hush()
	Sound.play("tick")
	await g.wait(0.5)
	g.ui.black.color.a = 0.0
	g.set_hour(20.1, true)
	_light()
	g.norb.pose = "panic"
	g.snap_flash()
	Sound.play("cheer")
	g.stage.shake = 0.6
	for n: String in g.place.folk:
		if _in_hall(n): g.place.folk[n].pose = "cheer"
	mom = g.place.folk["Mom"]
	await say("Everybody", "SURPRISE!")
	await say("Norb", "AAAAAAAH! RUN, N.P.! THEY'RE ALL IN HERE! I'LL HOLD THEM OFF!")
	g.hush()
	await g.wait(1.0)
	for n: String in g.place.folk:
		if _in_hall(n): g.place.folk[n].pose = "stand"
	await say("Wanda", "...Norbert.")
	await say("Norb", "STAY BACK! He's a private man! He's got a right to sit quietly in the dark!")
	await g.walk(mom, g.norb.position + Vector3(1.0, 0, 0.7), 2.0)
	g.face(mom, g.norb)
	await say("Mom", "Norbert, honey. Who's N.P.?")
	await say("Norb", "I never found out. He doesn't get out much. He's got a big head, and he likes tenders. And nobody's TOLD him.")
	await say("Mom", "And what's his name, sweetheart? All of it.")
	var i := await g.ask(["\"Nigel... Plum?\"", "\"I just told you, I don't know.\"", "\"...\""])
	if i < 2: await say("Mom", ["No, hon. Try yours.", "I think you do, hon. Try yours."][i])
	g.norb.pose = "stand"
	await say("Norb", "Norbert Plunkett. ...N.")
	g.hush()
	await g.wait(0.7)
	await say("Norb", "...P.")
	g.hush()
	await g.wait(0.9)
	await say("Norb", "Whose birthday is it?")
	await say("Mom", "It's YOURS, honey. It was yours six years ago. We've been trying to get you up here ever since.")
	await say("Wanda", "Every October, sugar. We blow up the balloons, we get down behind the pews, and we wait. And then we eat the cake in the parking lot.")
	await say("Norb", "But my birthday's been and gone.")
	await say("Mom", "We did try it on the day, hon. You said you had a lot of string on.")
	var np := Extras.box("np")
	if np.has("sent"):
		await say("Mom", "We got your letter. It's been on the fridge.")
		match int(np.get("way", 0)):
			0: await say("Sheriff Buckley", "\"Trust nobody.\" I took that one hard, son.")
			1: await say("Wanda", "\"Don't eat the PIE\"? I was up all night, Norbert.")
			_:
				await say("Mom", "\"You're not alone. There's two of us.\"")
				g.hush()
				await g.wait(0.6)
				await say("Mom", "There's thirty four of us, hon.")
	await say("Norb", "I knew you were all hiding something from me. I said so. For SIX YEARS, I said the whole town was in on it!")
	await say("Mrs. Hendershot", "And you were right, Norbert. 8:04 PM. Norbert is right.")
	await _hatbox()
	g.hush()
	g.cam_back()
	g.loose()
	s.done("lp_lit")


func _in_hall(n: String) -> bool:
	var p: Person = g.place.folk[n]
	return p.position.x > 102.0 and p.position.x < 114.0 and p.position.z > 51.0 and p.position.z < 61.0


func _hatbox() -> void:
	await say("Ms. Quill", "We each have a hat, Mr. Plunkett. There's one left. It's extra large.")
	Sound.play("paper")
	await say("Norb", "I hate to be THAT person. But I should say, before I open it, that what you're all wearing is a fedora, and I...")
	await say("Norb", "...This is a trilby.")
	await say("Ms. Quill", "We looked it up.")
	if "lp_trilby" not in G.owned: G.owned.append("lp_trilby")
	g.dress("hat", "fedora")
	g.dress("pick", "lp_trilby")
	Sound.play("win")
	var i := await g.ask(["\"I don't know what to say.\"", "\"It fits.\"", "(Fix the angle. Take your time.)"])
	await say("Norb" if i < 2 else "Mom", ["I don't know what to say. Somebody write down the time.", "It fits. Nothing's ever... it goes all the way down to my head.", "Oh, somebody hold him. He's leaking."][i])


# ---- the cake

func _cake() -> void:
	g.lock()
	if _met() < 3 and not g.robot:
		await say("Mom", "They've all been behind a pew for an hour, hon. Say hello to a few of them first?")
		var j := await g.ask(["\"I'll go around once.\"", "\"Candles first. They're dripping.\""])
		if j == 0:
			g.hush()
			g.loose()
			return
	g.norb.position = g.place.nearest_free(Vector3(108.0, 0, 59.0))
	g.norb.turn(PI, true)
	g.cam(Vector3(108.0, 0, 57.0), 10.0)
	for n: String in g.place.folk:
		if _in_hall(n): g.place.folk[n].face_to(Vector3(108.0, 0, 57.4))
	if shut("butter"): await say("Norb", "There's a little me on the top. In butter. He's holding up very well.")
	if shut("people"):
		await say("Kiran", "Okay. Everybody shut up. He only does it once.")
		Sound.play("tick")
		g.hush()
		await g.wait(0.6)
		await say("Big Dennis", "HAPPY BIRTHDAY. DEAR. NAME. GOES. HERE.")
		await say("Norb", "...That's the most beautiful thing a fish has ever said to me.")
	else:
		await say("Sheriff Buckley", "HAPPY BIRTH")
		await say("Everybody", "DALE.")
		await say("Sheriff Buckley", "...I'll come in with the rest of you.")
	await say("Mom", "Make a wish, hon.")
	g.hush()
	g.loose()
	await g.play(Candles.new())
	g.lock()
	Sound.play("cheer")
	var i := await g.ask(["(Same as every year.)", "(I couldn't think of one.)", "(It'd be easier with a form.)"])
	G.choices["lp_wish"] = i
	await say("Norb", ["It's the same one every year. It was a flying saucer. ...I suppose I'll need a new one.", "I had the whole breath, and I couldn't think of one. I'll have to give it back.", "I wished for it to go right on till I'm tired. I'm not even a LITTLE tired."][i])
	if shut("lost"): await _invitation()
	g.hush()
	Sound.play("cheer")
	for n: String in g.place.folk:
		if _in_hall(n) and n != "Mom": g.place.folk[n].pose = "cheer"
	g.cam(Vector3(108.0, 0, 56.4), 14.0)
	await g.wait(2.0)
	await g.ui.fade(1.0, 1.0)
	for n: String in g.place.folk.keys():
		if _in_hall(n) and n not in ["Mom", "Mrs. Hendershot"]: g.place.drop(n)
	g.norb.position = Vector3(107.2, 0, 59.4)
	g.norb.turn(0.6, true)
	var mom: Person = g.place.folk["Mom"]
	mom.position = Vector3(108.4, 0, 59.5)
	mom.turn(-1.2, true)
	Sound.music("")
	g.cam(Vector3(107.8, 0, 59.2), 9.0)
	await g.ui.fade(0.0, 1.0)
	await say("Mom", "So did you find him, hon? Your N.P.?")
	await say("Norb", "Yeah. He was in here the whole time.")
	await say("Mom", "What's he like?")
	i = await g.ask(["\"Jumpy.\"", "\"He's all right, actually.\"", "\"He's got a great hat.\""])
	await say("Mom", ["He always was. We thought about just turning on a small lamp.", "That's what I've been telling everybody.", "It took them two years to find one that size."][i])
	await say("Norb", "...Is there any cake left?")
	await say("Mom", "There's a whole tier, hon. I sat on the lid.")
	g.hush()
	await g.ui.fade(1.0, 1.4)
	if not g.robot:
		Sound.music("title")
		await g.ui.title("CASE CLOSED", "Who Runs Pudding Falls?", 2.4)
		await g.ui.title("11:52 PM. FROM THE LOG OF I. HENDERSHOT.", "The basement light is off.", 3.0)
	g.cam_back()
	g.loose()
	s.done("lp_done")


## The ones from when he was nine. (lost, in cases.gd)
func _invitation() -> void:
	await say("Doris", "This one's yours, hon. It's a little late. It's had some water on it.")
	Sound.play("paper")
	await say("Norb", "\"You're invited. Norbert's nine. There'll be a UFO cake. Everybody welcome.\"")
	await say("Doris", "I delivered the rest. I hope that's all right. It's only across the street.")
	await say("Kiran", "I got one. I was, like, THREE, man. I came anyway.")
	await say("Wanda", "Mine's in my apron, sugar.")
	await say("Sheriff Buckley", "I've filed mine.")
	g.hush()
	await g.wait(0.8)
	await say("Norb", "...There was going to be a UFO cake.")
	await say("Zib", "I'm parked right outside. Does it have to be the cake part?")


# ================================================================ thirty four candles

class Candles extends Mini:
	## Hold it and blow. A breath only lasts so long, and one of them's a joke.
	const ROWS := [16, 11, 7]
	var flames: Array = [] # [where, how much is left of it, how often it's come back]
	var aim := Vector2(120, 330)
	var air := 1.0
	var blowing := false
	var trick := 0
	var said := ""
	var said_t := 0.0
	var gasp := 0.0

	func begin() -> void:
		var y := area.position.y + 372.0
		for r in ROWS.size():
			for i in int(ROWS[r]):
				var w := 620.0 - r * 170.0
				flames.append([Vector2(area.get_center().x - w / 2 + w * (i + 0.5) / float(ROWS[r]), y - r * 92.0 + sin(i * 2.3) * 5.0), 1.0, 0])
		trick = 20
		aim = area.get_center() + Vector2(-240, 90)

	func left() -> int: return flames.filter(func(f: Array) -> bool: return f[1] > 0.0).size()

	func step(dt: float) -> void:
		if ended: return
		said_t -= dt
		gasp -= dt
		aim += Controls.stick() * 420.0 * dt
		aim = aim.clamp(area.position + Vector2(60, 110), area.end - Vector2(60, 90))
		blowing = (Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)) and gasp <= 0.0 and air > 0.0
		if blowing:
			air -= dt * 0.3
			if air <= 0.0:
				gasp = 1.0
				_say(["That's one lung.", "I should've trained for this.", "The BACK ones know."][mini(2, int(t / 9.0))])
			for f: Array in flames:
				if f[1] <= 0.0: continue
				var off: float = f[0].distance_to(aim)
				if off < 92.0: f[1] -= dt * Settings.by(3.6, 2.6) * (1.15 - off / 92.0)
				if f[1] <= 0.0:
					f[1] = 0.0
					Sound.play("puff" if FileAccess.file_exists("res://sounds/puff.ogg.import") else "tick", -8.0, randf_range(0.9, 1.2))
					poof(f[0], "", Color("d8d8e0"), 3)
		else: air = minf(1.0, air + dt * (0.75 if gasp <= 0.0 else 0.25))
		if left() > 0: return
		var j: Array = flames[trick]
		if j[2] < 2: # Gus bought it
			j[2] += 1
			j[1] = 1.0
			Sound.play("ding", -6.0)
			_say(["It's come back.", "Who bought a trick one? ...GUS."][j[2] - 1])
			return
		Sound.play("win")
		_say("THIRTY FOUR.")
		end(1.0, 1.2)

	func _say(w: String) -> void:
		said = w
		said_t = 2.4

	func _input(e: InputEvent) -> void:
		if e is InputEventMouseMotion: aim = mouse_at(e).clamp(area.position + Vector2(60, 110), area.end - Vector2(60, 90))
		if pressed(e): get_viewport().set_input_as_handled()

	const PIC := Vector2(20, 90)
	var room: Scenery
	var flame: Scenery

	func _room_() -> void:
		room = Scenery.new(self, Vector2(840, 392), 330, {"dim": 0.62})
		room.wall(Color("8a7068"), 8, Color("4a3a30")).ground(Color("5a4438"), 4)
		for i in 24: room.m.at(room.wall_at(18 + i * 35, 20 + sin(i * 0.55) * 9.0, 0.08), Vector3(0, 0, 45)).box(Vector3.ZERO, Vector3(0.26, 0.26, 0.03), [Color("d85a5a"), Color("e8c04a"), Color("5aa8c8"), Color("7ab86a")][i % 4]).at()
		for q: Array in [[46, 150, "d85a8a"], [92, 118, "5aa8d8"], [764, 124, "e8b03a"], [806, 160, "7ab86a"]]:
			room.m.bar(room.wall_at(q[0], q[1], 0.3), room.wall_at(q[0] + 6, 330, 0.3), 0.012, Color("d8d0c0")).ball(room.wall_at(q[0], q[1], 0.3), Vector3(0.3, 0.37, 0.3), Color(q[2]), 0, 0.06, 10, 16)
		room.m.soft(room.wall_at(420, 384, 1.0), Vector3(10.4, 0.42, 2.6), 0.1, Color("e8e0d0"), 15).cyl(room.wall_at(420, 368, 1.0), 4.9, 4.9, 0.07, Color("c8ccd4"), 0, 0, 40)
		var mid := area.get_center().x - area.position.x - PIC.x
		for r in ROWS.size(): # three tiers of tenders
			var w := (680.0 - r * 170.0) / 75.0
			var top := 372.0 - r * 92.0 + 26.0 - PIC.y
			var out := 1.5 - r * 0.42
			var tall := (92.0 if r > 0 else 70.0) / 75.0
			var at := room.wall_at(mid, top, out)
			room.m.soft(at + Vector3(0, -tall / 2.0, -out / 2.0), Vector3(w, tall, out), 0.06, Color("a8641c"))
			for i in int(w / 0.42):
				var x := (i + 0.5) * 0.42 - int(w / 0.42) * 0.21
				var c := Color("d8923a") if i % 2 else Color("c07f2c")
				room.m.bar(at + Vector3(x, -tall + 0.12, 0.03), at + Vector3(x + (i % 3 - 1) * 0.03, -0.2, 0.03), 0.18, c, 12, 0, 9, 0.14)
				for k in 4: room.m.ball(at + Vector3(x + sin(i * 3.0 + k * 2.0) * 0.1, -0.28 - k * 0.18, 0.19), Vector3(0.05, 0.04, 0.03), Color("e8ac58"), 0, 0, 5, 7)
			room.m.soft(at + Vector3(0, -0.02, -out / 2.0 + 0.1), Vector3(w + 0.1, 0.2, out + 0.22), 0.08, Color("f0c83a"), 0, 0.05)
			for i in int(w / 0.7): room.m.ball(at + Vector3((i + 0.5) * 0.7 - w / 2.0, -0.14 - (i % 3) * 0.04, 0.2), Vector3(0.09, 0.14, 0.05), Color("f0c83a"), 0, 0.05)
		for i in flames.size():
			var p: Vector2 = flames[i][0] - area.position - PIC
			var row := 0 if i < ROWS[0] else 1 if i < ROWS[0] + ROWS[1] else 2
			room.m.bar(room.wall_at(p.x, p.y + 34, 1.42 - row * 0.42), room.wall_at(p.x, p.y + 6, 1.42 - row * 0.42), 0.055, [Color("ff9ac8"), Color("8ad0ff"), Color("ffe08a"), Color("a8e8a0")][i % 4])
		flame = Scenery.alone(self, Kit.show(Kit.Mesher.new().ball(Vector3(0, 0.07, 0), Vector3(0.075, 0.08, 0.075), Color("ffb03a"), 0, 1.2).cyl(Vector3(0, 0.1, 0), 0.068, 0.0, 0.18, Color("ffb03a"), 0, 1.2, 10).ball(Vector3(0, 0.07, 0.06), Vector3(0.035, 0.05, 0.03), Color("fff4c8"), 0, 1.6).done()), Vector2(130, 70))

	func _draw() -> void:
		frame("THIRTY FOUR CANDLES", "%s to aim. Hold %s to blow, and let go to breathe." % [Controls.key("move"), Controls.key("use")])
		var c := area.get_center().x
		var y := area.position.y + 372.0
		if room == null: _room_()
		room.show(self, area.position + PIC)
		for i in flames.size():
			var f: Array = flames[i]
			var at: Vector2 = f[0]
			if f[1] <= 0.0: continue
			var lean := (at - aim).limit_length(1.0).x * 9.0 * float(blowing and at.distance_to(aim) < 130.0)
			var tall := (13.0 + sin(t * 11.0 + i * 1.9) * 2.0) * (0.45 + 0.55 * float(f[1]))
			draw_circle(at + Vector2(0, -4), 17, Color(1.0, 0.75, 0.3, 0.13))
			draw_set_transform(at + Vector2(0, 5), lean * 0.05, Vector2(1.0, tall / 14.0))
			flame.stand(self, Vector2.ZERO)
			draw_set_transform(Vector2.ZERO)
		draw_arc(aim, 30, 0, TAU, 28, Color(0, 0, 0, 0.6), 6)
		draw_arc(aim, 30, 0, TAU, 28, UI.TEXT if not blowing else UI.GREEN, 3)
		if blowing:
			for i in 5: draw_arc(aim, 40.0 + fmod(t * 90.0 + i * 11.0, 55.0), i * 1.26, i * 1.26 + 0.7, 8, Color(0.9, 0.95, 1.0, 0.35), 3)
		text(area.position + Vector2(24, 80), "BREATH", 20, UI.DIM)
		bar(area.position + Vector2(120, 66), 260, air, UI.GREEN if gasp <= 0.0 else Color("ff6a5a"))
		text(area.position + Vector2(690, 80), "%d still lit" % left(), 20, UI.TEXT)
		if said_t > 0.0: shout(Vector2(c, area.end.y - 52), said, 24, UI.AMBER, Kit.hand)


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"lp_sheet":
			m.size = Vector3(1.3, 1.8, 1.3)
			m.cyl(Vector3.ZERO, 0.72, 0.62, 0.78, Color("d8d4e0"), 15, 0, 18).cyl(Vector3(0, 0.78, 0), 0.6, 0.42, 0.42, Color("e0dce8"), 15, 0, 16).cyl(Vector3(0, 1.2, 0), 0.42, 0.16, 0.42, Color("e8e4f0"), 15, 0, 14)
			for i in 9: m.bar(Vector3(cos(i * 0.7) * 0.72, 0.02, sin(i * 0.7) * 0.72), Vector3(cos(i * 0.7) * 0.5, 0.95, sin(i * 0.7) * 0.5), 0.03, Color("c8c4d4"), 15)
		"lp_chair":
			m.size = Vector3(0.5, 0.9, 0.5)
			for x: float in [-0.2, 0.2]:
				for z: float in [-0.2, 0.2]: m.box(Vector3(x, 0.22, z), Vector3(0.05, 0.44, 0.05), Color("8a5a34"), 1)
			m.box(Vector3(0, 0.45, 0), Vector3(0.48, 0.05, 0.48), Color("a06a3c"), 1).box(Vector3(0, 0.75, -0.21), Vector3(0.48, 0.5, 0.05), Color("a06a3c"), 1).soft(Vector3(0, 0.51, 0.01), Vector3(0.42, 0.1, 0.4), 0.05, Color("c84a5a"), 15)
			m.box(Vector3(0, 0.8, -0.18), Vector3(0.3, 0.18, 0.01), Color("fffbe8"), 0, 0.15).say(Vector3(0, 0.8, -0.172), Vector3.ZERO, "N.P.", 0.13, Color("3a2a2a"))
		"lp_pie":
			m.size = Vector3(0.6, 0.8, 0.6)
			m.cyl(Vector3.ZERO, 0.05, 0.05, 0.7, Color("8a8e92")).cyl(Vector3.ZERO, 0.2, 0.18, 0.03, Color("8a8e92")).cyl(Vector3(0, 0.7, 0), 0.3, 0.3, 0.03, Color("f4f0e6"), 0, 0, 20)
			m.cyl(Vector3(0, 0.73, 0), 0.19, 0.24, 0.07, Color("b0b4b8"), 0, 0, 18).cyl(Vector3(0, 0.8, 0), 0.23, 0.16, 0.04, Color("d8983a"), 0, 0, 18)
			for i in 3: m.box(Vector3(-0.06 + i * 0.06, 0.842, 0), Vector3(0.015, 0.006, 0.12), Color("8a4a2a"))
		"lp_six":
			m.size = Vector3(2.0, 1.0, 0.5)
			for x: float in [-0.7, 0.7]:
				for z: float in [-0.18, 0.18]: m.bar(Vector3(x, 0.0, z * 1.4), Vector3(x, 0.68, z * 0.4), 0.025, Color("a8804a"), 1)
			m.box(Vector3(0, 0.7, 0), Vector3(1.9, 0.04, 0.42), Color("b8905a"), 1)
			for i in 11: m.soft(Vector3(-0.84 + i * 0.168, 0.8 + sin(i * 1.4) * 0.012, sin(i * 2.1) * 0.02), Vector3(0.24, 0.17, 0.27 + sin(i * 1.7) * 0.03), 0.07, Color("d89a48") if i % 2 else Color("c8883a"))
			m.bar(Vector3(0, 0.88, 0), Vector3(0, 1.16, 0), 0.008, Color("e8e4d8")).box(Vector3(0.07, 1.1, 0), Vector3(0.14, 0.09, 0.008), Color("d83a3a"))
		"lp_falls":
			m.size = Vector3(0.9, 1.3, 0.9)
			m.cyl(Vector3.ZERO, 0.12, 0.1, 0.5, Color("c8ccd0"), 0, 0.1)
			for i in 3:
				var r := 0.44 - i * 0.13
				var y := 0.5 + i * 0.26
				m.cyl(Vector3(0, y, 0), r * 0.7, r, 0.1, Color("c8ccd0"), 0, 0.1, 20).cyl(Vector3(0, y + 0.085, 0), r * 0.93, r * 0.93, 0.02, Color("e8b02a"), 0, 0.2, 20)
				m.cyl(Vector3(0, y + 0.1, 0), 0.05, 0.05, 0.2, Color("e8b02a"), 0, 0.2)
				for k in 8: m.bar(Vector3(cos(k * TAU / 8) * r, y + 0.09, sin(k * TAU / 8) * r), Vector3(cos(k * TAU / 8) * (r + 0.03), y - 0.12, sin(k * TAU / 8) * (r + 0.03)), 0.02, Color("e8b02a"), 0, 0.2)
			m.ball(Vector3(0, 1.3, 0), Vector3(0.06, 0.08, 0.06), Color("f0c040"), 0, 0.3)
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	for who: String in SAYS:
		for q: Array in SAYS[who]:
			for l: Array in q[1]: if String(l[1]).length() > 175: push_error("ROBOT FAILED too long: " + l[1])
	for q: Array in HIDING + AROUND + CAME:
		if not SAYS.has(q[0]): push_error("ROBOT FAILED nothing to say at the party: " + q[0])
	for k: String in KNOWN: if Cases.find(k).is_empty(): push_error("ROBOT FAILED no such case: " + k)
	await g.play(Candles.new())
	for few: bool in [true, false]: # with nothing closed but what it takes, and then with everybody there
		for q: Array in CAME: G.cases[q[1]] = 0 if few else -1
		for id: String in ["loaf", "dice", "postcard", "book", "birds", "gator", "ranch", "room6", "smallstep", "golden", "falls", "human", "people"]: G.cases[id] = 0 if few else -1
		await g.go("pudding", Vector3(107.7, 0, 59.4))
		var it := LastParty.new(g.story)
		it._light()
		g.ui.fade(0.0, 0.0)
		g.set_hour(20.6, true)
		g.cam(Vector3(108.0, 0, 56.6), 15.0)
		var n := it._guests()
		if n != AROUND.size() + (0 if few else CAME.size()): push_error("ROBOT FAILED there are %d at the party" % n)
		for who: String in SAYS:
			if g.place.folk.has(who): await it._meet(who)
			if not few and g.place.folk.has(who): await g.talk(words(who))
	g.cam_back()
	G.cases.clear()

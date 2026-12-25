class_name Midnight
extends RefCounted
## The Midnight Launch: six hours in a line outside the big Circuit Barn, with thirteen other people who could be at home.
## It runs from the case "midnight", from chapter two on. Afterwards Kiran's van (bigdays.gd) goes there. Every line's a new one: deal().
## A turn is half an hour. He can talk to somebody in front of him, or go and get warm, fed or cheered up. Then something happens (HAPPENS).
## The page at the end, and what's on the screen all night, are in midnight_games.gd.
## Extras.box("midnight"): open, n (nights), got (how many times he's got one), run, best (the longest run), front (his best place), pals (the most in a night), whole.

const ASIDES := ["mn"]
const LOT := "mn_lot"
const NAMES := {"Clyde": "ffb07a", "Dwight": "c8d8a0", "Yolanda": "ffb0d0", "Cliff": "a8c8e8", "Hector": "f0c080", "Lars": "c0d8e8", "Rufus": "e0a890", "Vince": "b8b8d8", "Marcy": "ffd890", "Stu": "a8d8b0", "Ingrid": "d8c0f0", "Nadine": "f0a0a0", "Toby": "a0e0e0", "Bettina": "e8d0b0"}
const LOOKS := {
	"Clyde": {"skin": "b07a58", "hair": "3a3230", "hair_style": "ring", "top": "e8703a", "legs": "2a2a34", "badge": true, "lanyard": "ffe08a", "belly": 0.6, "tall": 1.02},
	"Dwight": {"skin": "e8c0a0", "hair": "8a6a4a", "hair_style": "short", "top": "5a7a4a", "legs": "4a4a5a", "glasses": "2a2a2a", "tall": 1.06},
	"Yolanda": {"skin": "8a5c40", "hair": "2a1e1c", "hair_style": "afro", "top": "d84a8a", "legs": "3a3a5a", "belly": 0.3, "tall": 0.98},
	"Cliff": {"skin": "e0b090", "hair": "b8b4ac", "beard": "full", "top": "3a5a8a", "legs": "5a5048", "belly": 0.8, "tall": 1.04},
	"Hector": {"skin": "c08a60", "hair": "1e1a1a", "beard": "tache", "top": "c8782a", "pat": 16, "legs": "3a3a40", "tall": 0.97},
	"Lars": {"skin": "f0d0b8", "hair": "f0e0a0", "hair_style": "long", "top": "8ab0c8", "legs": "e0d8c8", "tall": 1.12},
	"Rufus": {"skin": "6a4632", "hair": "d8d4cc", "hair_style": "ring", "coat": "7a4a3a", "top": "e8e0d0", "legs": "4a3a34", "belly": 0.5, "tall": 0.95},
	"Vince": {"skin": "d8a888", "hair": "2a2430", "hair_style": "spike", "top": "26242c", "print": "a0a0ff", "legs": "2a2a30", "tall": 1.0},
	"Marcy": {"skin": "ecc4a4", "hair": "c8702a", "hair_style": "pony", "top": "e8b83a", "legs": "4a5a7a", "tall": 0.93},
	"Stu": {"skin": "d89a78", "hair": "6a4a30", "hair_style": "short", "top": "4a9a6a", "legs": "8a7a5a", "hat": "bucket", "hat_c": "4a7a5a", "belly": 0.7, "tall": 0.99},
	"Ingrid": {"skin": "f0d4c0", "hair": "c8c4c0", "hair_style": "bun", "coat": "6a5a9a", "top": "f0ece4", "legs": "3a3444", "glasses": "8a6ab0", "tall": 0.92},
	"Nadine": {"skin": "a06a48", "hair": "7a2a2a", "hair_style": "curlers", "dress": "c85a5a", "belly": 0.4, "tall": 0.95},
	"Toby": {"skin": "e8b898", "hair": "3a2a20", "hair_style": "layers", "top": "3ab0b0", "print": "ffffff", "legs": "3a4a6a", "tall": 1.01},
	"Bettina": {"skin": "c89a7a", "hair": "e8d8b0", "hair_style": "beehive", "coat": "b89a6a", "top": "8a4a3a", "legs": "4a3a3a", "tall": 1.0}}
const PLACES := {LOT: {"door": "gate", "zoom": 11.5, "clock": "THE DOORS OPEN AT MIDNIGHT", "notes": [[9, 27, "The van"], [7, 11, "The doors"], [20, 19, "The fire"], [30, 19, "Soup"], [38, 17, "The television"]]}}
const MEDALS := {"mn_front": ["First In Line", "FIRST. I've never been in FRONT of anybody.", "Be first in the line when the doors open."], "mn_pals": ["Save My Place", "Three people saved my place. They know my NAME.", "Have three people saving your place in one night."], "mn_run": ["Every Midnight", "Five in a row. I don't know what any of them DO.", "Get one at five launches running."]}
const HATS := [["mn_tent", "The Hat I Slept In", "It's a tent. It's got a little flap. It's the only hat I own with a DOOR.", "won"]]
const CASES := [
	{"id": "midnight", "from": 2, "needs": ["concon"], "sticker": "locked", "post": ["LINE FORMS AT NIGHT", "Nobody will say what for", "People lined up outside the big Circuit Barn before dinner. Asked why, one said \"midnight.\" Asked what happens then, he said \"shh.\""], "title": "The Line", "lead": "Fourteen people are standing outside a store. In the DARK. When you ask them why, they say \"shh\".",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran works at Circuit Barn. The SMALL one. He'll know what they're up to at the big one.", "talk": [["Norb", "There's a LINE, Kiran. At the big store. At NIGHT."], ["Kiran", "It's a launch, dude. The doors open at midnight. They've only got a few."], ["Norb", "A few WHAT?"], ["Kiran", "I don't know. It's limited."], ["Norb", "...It's LIMITED?"], ["Kiran", "I'll get the van."]], "story": "mn_in"}],
		"at": "@Mom", "place": "pudding", "hint": "I've got questions. I've got soup on my coat, and I've got QUESTIONS. Mom's up.", "talk": [["Mom", "It's two in the morning, honey. Did you get your thing?"], ["Norb", "There's a sign on the door, Mother. A little one. \"ON SALE SINCE 9 AM.\""], ["Norb", "They've got two hundred. They've got a PILE. Anybody could've walked in. After breakfast."], ["Norb", "And everybody in that line KNEW."]],
		"q": ["It was never about the thing", "The nine AM ones are FAKES", "They can't read. None of them. It's a CLUB for it"], "right": 0,
		"wrong": ["", "They came out of the same box, honey. You've got the box on your head.", "One of them was a librarian, honey."],
		"after": [["Mom", "Did you have a nice time?"], ["Norb", "I had a HORRIBLE time. It was freezing. A man called Cliff told me about his boat for an hour."], ["Mom", "And?"], ["Norb", "He's going to paint it. He asked what color."], ["Mom", "Nobody stands next to you in the daytime, honey. They're all going somewhere."], ["Norb", "..."], ["Norb", "They said \"see you next time\", Mother. They said it to me."]],
		"truth": "It's been on sale since nine in the morning. Everybody in the line knows. If anybody said so, they'd all have to go home.", "end": "I'm not telling anyone. Shh. I've bought a chair. I've bought TWO."},
]
## Why they could go home, if only somebody said so: what gives it away, and what they need to hear.
const WHY := {
	"cold": ["You could be WARM. At home", ["I can't feel my thumbs. I wasn't using them.", "Is it the wind, or is it me? I think I might be the wind.", "I wore my summer socks. It was summer at LUNCHTIME.", "I'm not shivering. I'm just agreeing with everybody.", "I've got a cup. There's nothing in it. I'm only holding it."]],
	"hungry": ["There's a kitchen. With FOOD in it", ["I had a sandwich. At four. I think about it.", "Can you smell onions? There aren't any onions.", "I've read the back of my gum. Twice.", "That cloud looks like a potato. They ALL do.", "Somebody said \"roll up\" and I thought they meant a ROLL."]],
	"bored": ["You don't HAVE to be here", ["I've counted the bricks. I'm doing them again, by color.", "I've named my fingers. That one's Phil.", "I don't know what it is. There was a line, so I got in it.", "I've been humming the same song since five. It's my microwave.", "What do YOU think about? Just in general?"]],
	"worried": ["You could just go and CHECK", ["I've got a feeling about the iron. It's not a GOOD feeling.", "My cat can open doors. I've only just remembered.", "The sitter said she was fourteen. She said it like a question.", "I told my wife ten minutes. She's stopped texting.", "Does that alarm sound like a Burdick to you?"]]}
## The ones who aren't going anywhere.
const FAN := ["I was here for the first one. I was here for the one BEFORE that.", "I've already got it. I want the BOX.", "I don't sleep the week before. I don't really sleep.", "I've got a chair. I've got a spare chair. I've got a chair for the CHAIR.", "I've taken the week off. They thought I was having a baby."]
const YES := ["...You know what? Yes. YES. Good night!", "I can just GO? Nobody ever said.", "Oh, thank you. I thought it was only ME.", "You're right. You're so right. Have my cup."]
const NO := ["No, no. It's not that.", "It's sweet of you. That's not it, though.", "I wish it WERE that."]
const THINGS := ["Quasar: The Kart Race", "a smaller version of last year's big one", "a bigger version of last year's small one", "the Special Edition. It's got a TIN", "the same thing, in GREEN", "Farm Lawyer 4", "a box. Nobody's seen inside the box", "the anniversary edition of the anniversary edition", "a controller with one more button"]
## What happens in between: who says what, and either what it does, or what he could say and what each of those does.
## warm, full, cheer: how he's doing. up: places (a minus is back). leave: how many in front go home. few: how many there are inside.
const HAPPENS := [
	{"id": "rain", "say": [["Norb", "It's RAINING. It's raining on the line."]], "do": {"warm": -2, "leave": 2, "say": [["?", "That's it! I'm made of WOOL!"]]}},
	{"id": "news", "say": [["?", "Channel Six! Sir, how long have you been here?"]], "ask": ["Since the BEGINNING", "Turn that light off, I'm UNDERCOVER"], "do": [{"cheer": 2, "say": [["Norb", "Since the beginning of TIME. Is that on? Is this ON?"]]}, {"warm": 1, "say": [["Norb", "...It's a very warm light, though. Come back. Come BACK."]]}]},
	{"id": "cutter", "say": [["?", "I'm just looking for my friend. He's right at the front."]], "ask": ["What's his NAME?", "Go ahead"], "do": [{"cheer": 1, "say": [["?", "...Line?"], ["Norb", "\"LINE\"? Your friend's called LINE?"]]}, {"up": -1, "cheer": 1, "say": [["Norb", "He's got six friends up there now. I've been TOO good."]]}]},
	{"id": "less", "say": [["Clyde", "Folks! I've counted again! There's one LESS!"]], "do": {"few": -1, "leave": 1, "say": [["?", "That's mine. That was MINE."]]}},
	{"id": "more", "say": [["Clyde", "Folks! One of them was behind another one! There's one MORE!"]], "do": {"few": 1, "cheer": 1, "say": [["Norb", "A HIDDEN one."]]}},
	{"id": "raccoon", "say": [["Norb", "There's a raccoon. It's got my crackers. It's looking right AT me."]], "ask": ["Those are MINE", "Let it have them"], "do": [{"full": 1, "warm": -1, "say": [["Norb", "I got them back. I had to run around the lot twice. They're a bit chewed."]]}, {"full": -1, "cheer": 2, "say": [["Norb", "It's joined the line. It's behind Toby. It's got better manners than Trent."]]}]},
	{"id": "song", "say": [["?", "NINETY NINE BOTTLES OF FIZZ ON THE WALL..."]], "ask": ["Join in", "Correct the arithmetic"], "do": [{"cheer": 3, "full": -1, "say": [["Norb", "We got to FOUR. I've lost my voice. I've had a lovely time."]]}, {"leave": 1, "cheer": -1, "say": [["?", "It was only a song."], ["Norb", "It was only wrong."]]}]},
	{"id": "false", "say": [["?", "It's all sold out! Everybody go home! ...Is anyone using that spot?"]], "ask": ["Stand FIRM", "Go and see"], "do": [{"leave": 2, "say": [["Norb", "He wanted the spot. You could hear him wanting it."]]}, {"up": -2, "say": [["Norb", "It ISN'T sold out. And he's got my SPOT."]]}]},
	{"id": "true", "say": [["Clyde", "Folks, the line's moving to the OTHER side of the ropes. It's the same line. It's just that side."]], "ask": ["Move, quickly", "It's a TRICK"], "do": [{"up": 1, "say": [["Norb", "I was READY. I'd been leaning."]]}, {"up": -1, "say": [["Norb", "It wasn't a trick. It was a ROPE."]]}]},
	{"id": "lady", "say": [["?", "Excuse me, dear. Is this the bus?"]], "ask": ["Walk her to the BUS", "Yes. Stand behind me"], "do": [{"up": -1, "cheer": 3, "say": [["Norb", "She gave me a mint. It's from 1980. I'll TREASURE it."]]}, {"warm": 1, "say": [["Norb", "She's got a blanket. It's a long wait for a bus. She's having the time of her LIFE."]]}]},
	{"id": "hat", "say": [["?", "I'll give you my place for that hat."]], "ask": ["NEVER", "...For how long?"], "do": [{"cheer": 2, "say": [["Norb", "I'd sooner give you my head."]]}, {"up": 1, "warm": -2, "say": [["Norb", "Half an hour. My head was OUT. I could feel the WEATHER on it."]]}]},
	{"id": "guard", "say": [["Clyde", "No tents, folks. And no... is that a WARDROBE?"]], "do": {"leave": 1, "say": [["?", "It's a small wardrobe!"]]}},
	{"id": "smell", "say": [["Norb", "Somebody's got CHILI. It's coming down the line. It's coming in waves."]], "ask": ["Ask for some", "Breathe through my hat"], "do": [{"full": 2, "say": [["Norb", "It was mostly beans. It was mostly kindness."]]}, {"leave": 1, "say": [["?", "I can't stand it. I'm going home for CHILI."]]}]},
	{"id": "chair", "say": [["?", "Do you want to sit down for a minute? You look like a coat on a hook."]], "ask": ["Sit", "I STAND for this"], "do": [{"warm": 1, "cheer": 1, "say": [["Norb", "It's got a cup holder. In the ARM. I've been standing up my whole life."]]}, {"full": -1, "say": [["Norb", "I've shown them. I've shown my KNEES."]]}]},
	{"id": "moon", "say": [["?", "Look at that moon."], ["Norb", "I've BEEN looking at it. It's the same side. It's ALWAYS the same side."]], "do": {"cheer": 1, "leave": 1, "say": [["?", "...I think I'll go home now."]]}},
	{"id": "duck", "say": [["Norb", "A duck's walked past. It didn't even look at us."]], "do": {"cheer": 1}},
	{"id": "wind", "say": [["Norb", "That's the wind. That's come all the way from CANADA to do that."]], "do": {"warm": -1, "leave": 1, "say": [["?", "My HAT! It was nice to meet you all!"]]}},
	{"id": "quiet", "say": [["Norb", "Nobody's said anything for a while. It's a good quiet. We're all looking at the same door."]], "do": {"cheer": 2}},
	# what he's told, the first night, if he'd only listen
	{"id": "socks", "first": true, "say": [["Norb", "You've got a Circuit Barn bag. There's something in it. It's square."], ["?", "It's socks."], ["Norb", "They're very SQUARE socks."], ["?", "I've got very square feet."]], "do": {"cheer": 1}},
	{"id": "lunch", "first": true, "say": [["?", "I was only in here at lunch, and I said to Clyde..."], ["?", "I mean, I was AT lunch. In a different place. With a sandwich."], ["Norb", "Everybody's laughing. What's funny about a sandwich?"]], "do": {"cheer": 1}},
	{"id": "notice", "first": true, "say": [["Norb", "What's that little sign say, by the doors? I'm going to go and..."], ["?", "DON'T!"], ["?", "I mean. You'd lose your place, hon. Tell us about the lizards again."], ["Norb", "...You want to hear about the LIZARDS?"]], "do": {"cheer": 2}},
]
const NEEDS := {"warm": ["WARM", "ff9a5a"], "full": ["FULL", "ffd86a"], "cheer": ["CHEER", "8ad8a0"]}
const TURNS := 12

static var night := {}
static var hud: MidnightGames.Hud
static var _busy := false

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("midnight")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return num("front") == 1 if id == "mn_front" else num("pals") >= 3 if id == "mn_pals" else num("best") >= 5
static func steps(st: Story) -> Array: return Midnight.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)
func ask(l: Array) -> int: return await BigDays.new(s).ask(l)


# ================================================================ the line

## Tonight's: who's in it, why they could go home, and what'll happen.
static func deal() -> void:
	var l: Array = NAMES.keys().filter(func(n: String) -> bool: return n != "Clyde")
	l.shuffle()
	var why := {}
	var tell := {}
	var kinds: Array = ["fan", "fan", "fan", "cold", "cold", "hungry", "hungry", "bored", "bored", "worried", "worried", ["cold", "hungry", "bored", "worried"].pick_random(), "fan"]
	var front := kinds.slice(0, 12) # there's always just as many in front of him who could go
	front.shuffle()
	kinds = front + ["fan"]
	var said := {"fan": FAN.duplicate()}
	for k: String in WHY: said[k] = WHY[k][1].duplicate()
	for k: String in said: said[k].shuffle()
	for i in l.size():
		why[l[i]] = kinds[i]
		tell[l[i]] = said[kinds[i]].pop_back()
	var deck: Array = range(HAPPENS.size()).filter(func(i: int) -> bool: return not HAPPENS[i].has("first"))
	deck.shuffle()
	if num("n") == 0: # it's all been said by midnight, for anybody who was listening
		for i in HAPPENS.size(): if HAPPENS[i].has("first"): deck.insert(deck.size() - 1 - deck.filter(func(k: int) -> bool: return HAPPENS[k].has("first")).size(), i)
	l.insert(12, "Norb")
	night = {"turn": 0, "line": l, "why": why, "tell": tell, "met": [], "pals": [], "no": {}, "warm": 4, "full": 4, "cheer": 4, "few": few(), "deck": deck, "what": Fresh.of(THINGS), "low": 0}


static func few() -> int: return [8, 7, 6, 5][clampi(Settings.level, 0, 3)]
static func at() -> int: return night.line.find("Norb") + 1
static func on() -> bool: return not night.is_empty() and int(night.turn) < TURNS


## Somebody goes home. They're the ones who could.
static func leave(who: String) -> void:
	night.line.erase(who)
	night.pals.erase(who)


static func shift(by_: int) -> void: # forward, or back
	var i := at() - 1
	night.line.erase("Norb")
	night.line.insert(clampi(i - by_, 0, night.line.size()), "Norb")


static func in_front() -> Array: return night.line.slice(0, at() - 1)


static func do(d: Dictionary) -> void:
	for k: String in NEEDS: if d.has(k): night[k] = clampi(night[k] + d[k], 0, 5)
	if d.has("few"): night.few = maxi(night.few + d.few, 3)
	if d.has("up"): shift(d.up)
	var l: Array = in_front().filter(func(n: String) -> bool: return night.why[n] != "fan" and n not in night.met) # he can still talk to the ones he's got to know
	l.shuffle()
	for n: String in l.slice(0, int(d.get("leave", 0))): leave(n)


## Half an hour goes by.
func pass_time(away := false) -> void:
	_busy = true
	night.turn += 1
	var t: int = night.turn
	if away and night.pals.is_empty(): # nobody was looking after it
		shift(-1)
		g.ui.toast("Somebody took my place", "I'm one further BACK. I need somebody to save it for me.", UI.AMBER)
	elif away: g.ui.toast("%s saved my place" % night.pals[0], "They told everybody I was a CELEBRITY.", UI.GREEN)
	if t % 2 == 1: do({"warm": -1})
	if t % 3 == 0: do({"full": -1})
	if t % 3 == 1: do({"cheer": -1})
	await g.ui.fade(1.0, 0.25)
	g.set_hour(18.0 + t * 0.5 if t < 12 else 23.99, true)
	stand(g.place)
	await g.ui.fade(0.0, 0.3)
	if t % 2 == 0 and t < TURNS: await happen()
	for k: String in NEEDS: if night[k] <= 0: # he goes and sits in the van
		night.low += 1
		night[k] = 3
		shift(-2)
		stand(g.place)
		await talk([["Norb", {"warm": "I can't feel my HAT. I'm going to sit in the van. Just for a minute.", "full": "I can see TENDERS. They're not there. I'm going to lie down in the van.", "cheer": "What's it all FOR? It's a BOX. I'm going to go and be sad in the van."}[k]]])
		g.ui.toast("Down to %s" % nth(at()), "I had to sit in the van.", UI.AMBER)
	_busy = false
	if t >= TURNS: await doors()


func happen() -> void:
	var h: Dictionary = HAPPENS[night.deck.pop_back()]
	var who: String = night.line.filter(func(n: String) -> bool: return n != "Norb" and n not in night.pals).pick_random()
	var them := func(l: Array) -> Array: return l.map(func(q: Array) -> Array: return [who if q[0] == "?" and h.id not in ["news", "lady", "cutter", "false"] else q[0], q[1]])
	await talk(them.call(h.say))
	var d: Dictionary = h.do if h.do is Dictionary else h.do[await pick(h.ask)]
	var was := at()
	do(d)
	if d.has("say"): await talk(them.call(d.say))
	stand(g.place)
	if at() != was: g.ui.toast("%s in the line" % nth(at()), "I was %s." % nth(was), UI.GREEN if at() < was else UI.AMBER)


## The answers aren't always in the same order.
func pick(l: Array) -> int:
	var how: Array = range(l.size())
	if not g.robot: how.shuffle()
	return how[maxi(await ask(how.map(func(i: int) -> String: return l[i])), 0) % l.size()]


static func nth(n: int) -> String: return "%d%s" % [n, "th" if n % 100 in [11, 12, 13] else {1: "st", 2: "nd", 3: "rd"}.get(n % 10, "th")]


## Talking to somebody in front of him.
func chat(who: String) -> void:
	if who not in in_front():
		await talk([[who, "I'm behind you. I'm behind you all the WAY."]] if who in night.line else [[who, "I'm just going!"]])
		return
	if who in night.pals and in_front().back() == who:
		await talk([[who, "It's you! Do you want to stand in front of me? I can see over you. I can see over the HAT."]])
		if await ask(["YES", "I couldn't"]) != 0: return
		while not in_front().is_empty() and in_front().back() in night.pals: shift(1) # and any friends of theirs
		g.ui.toast("%s in the line" % nth(at()), "%s let me in front." % who, UI.GREEN)
		await pass_time()
		return
	if who in night.pals:
		await talk([[who, Fresh.of(["Go on. I've got your place.", "If anybody asks, you're my cousin.", "I've told them you're COMING BACK."])]])
		return
	var tell: String = night.tell[who]
	if night.why[who] == "fan":
		await talk([[who, tell], [who, "You're not one of those who don't know ANYTHING, are you?"]])
		var q: Array = QuizFacts.NORB.pick_random()
		await talk([[who, "Go on, then. \"%s\"" % q[0]]])
		var how := [0, 1] if q[1] else [1, 0] # the robot always picks the first one
		if not g.robot: how = [0, 1]
		var i: int = how[maxi(await ask([["That's TRUE", "That's not true"][how[0]], ["That's TRUE", "That's not true"][how[1]]]), 0) % 2]
		if (i == 0) == bool(q[1]):
			night.pals.append(who)
			await talk([[who, "You KNOW things. You're all right. I'll save your place, any time you like."]])
		else: await talk([[who, "Oh, dear. No. Come back when you've read something."]])
	else:
		if who not in night.met: night.met.append(who)
		await talk([[who, tell]])
		var no: Array = night.no.get(who, [])
		var l: Array = WHY.keys().filter(func(k: String) -> bool: return k not in no)
		l.erase(night.why[who])
		l.push_front(night.why[who])
		var k: String = l[await pick(l.map(func(q: String) -> String: return WHY[q][0]))]
		if k == night.why[who]:
			await talk([["Norb", WHY[k][0].replace("could just go and", "could just go home and") + "."], [who, Fresh.of(YES)]])
			leave(who)
			Sound.play("good")
			g.ui.toast("%s has gone home" % who, "I'm %s." % nth(at()), UI.GREEN)
		else:
			night.no[who] = no + [k]
			await talk([[who, Fresh.of(NO)]])
	await pass_time()


## The fire, the soup and the television.
func rest(id: String) -> void:
	var k: String = {"mn_fire": "warm", "mn_soup": "full", "mn_tv": "cheer"}[id]
	if night[k] >= 5:
		g.bark({"warm": "I'm WARM. I'm basically toast.", "full": "I'm full of soup. I SLOSH.", "cheer": "I'm as cheerful as I GET."}[k])
		return
	if night.pals.is_empty() and not g.robot:
		if await ask(["Leave my place. It'll be FINE", "Stay in the line"]) != 0: return
	await talk([["Norb", {"warm": ["It's a barrel, with a fire in it. It's the best room in the HOUSE.", "I've done my front. I'm doing my BACK."], "full": ["\"SOUP.\" That's all the sign says. That's all it NEEDS.", "It's tomato. It's been tomato since SIX."], "cheer": ["There's a television in the window. It's the shopping channel. With the sound OFF. I'm doing the voices.", "It's a man selling a knife. He's cut a SHOE in half. Why did he need half a SHOE?"]}[k].pick_random()]])
	do({k: 3})
	await pass_time(true)


## Midnight.
func doors() -> void:
	_busy = true
	Sound.play("alert")
	await talk([["Clyde", "It's MIDNIGHT! Walk, please! Nobody RUN!"]])
	var k: float = await g.play(MidnightGames.Doors.new({"place": at()}))
	if k >= 0.5: shift(1)
	else: shift(-1)
	var n := at()
	var got: bool = n <= int(night.few)
	var o := box()
	o["n"] = num("n") + 1
	o["front"] = n if num("front") == 0 else mini(num("front"), n)
	o["pals"] = maxi(num("pals"), night.pals.size())
	if got:
		o["got"] = num("got") + 1
		o["run"] = num("run") + 1
		o["best"] = maxi(num("best"), num("run"))
		if num("got") <= 3: G.cred += 2
		Sound.play("cheer")
		await talk([["Clyde", "%s! There you go, sir. It's %s." % [nth(n), night.what]], ["Norb", Fresh.of(["I've GOT one. I don't know what it IS. I've GOT one!", "It's so much SMALLER than the line.", "I'm going to keep it in the box. I'm going to keep the box in a BOX."])]])
		if num("got") >= 3 and "mn_tent" not in G.owned:
			G.owned.append("mn_tent")
			g.ui.toast("The hat I slept in", "It's a tent. It's in the wardrobe.", UI.GREEN)
	else:
		o["run"] = 0
		Sound.play("groan")
		await talk([["Clyde", "That was the last one! Sorry, folks! %s in line, sir. So close." % nth(n)], ["Norb", Fresh.of(["I was SO close. I could smell the CARDBOARD.", "I touched the bag. The man in front had a bag, and I TOUCHED it."])]])
	Flyer.tell("midnight", {"won": got, "n": 20 - n, "tens": night.pals.size()})
	night = {}
	_busy = false
	G.save()


# ================================================================ the big Circuit Barn

static func place(key: String, p: Place) -> void:
	if key != LOT: return
	p.size_up(LOT, 46, 32, Color("4a4c54"), 7)
	p.tune = "town"
	p.house("mn", 3, 2, 40, 7, {"c": "b8b0a4", "p": 13, "rc": "4a4a52", "roof": "flat"})
	p.room("mn", "The big Circuit Barn", 3, 2, 40, 7, Color("c8c4bc"), 5, Color("d8d4cc"), 0)
	p.door(7, 9, 0, {"id": "mn_door", "name": "The doors", "c": "e8703a"})
	for x: int in [11, 15, 19, 23, 27, 31]: p.window(x, 9, 0, 2)
	p.ground(3, 9, 40, 4, Color("8a8880"), 7)
	p.spots = {"gate": Vector3(13.0, 0, 25.0), "line": Vector3(33.0, 0, 13.6), "door": Vector3(8.5, 0, 13.4)}
	p.put("mn_sign", 22.0, 9.4, 0, {}, {"free": true})
	p.put("mn_tv", 38.4, 9.8, 0, {}, u("mn_tv", "The television", "", {"reach": 2.2}))
	p.put("mn_notice", 5.4, 9.6, 0, {}, u("mn_notice", "A little notice", "", {"reach": 1.8}))
	p.put("mn_fire", 20.0, 19.0, 0, {}, u("mn_fire", "The fire", "", {"reach": 2.0}))
	p.put("mn_soup", 30.0, 19.0, 0, {}, u("mn_soup", "Soup", "", {"reach": 2.4}))
	p.put("bd_van", 8.0, 27.6, 90, {}, u("mn_van", "Kiran's van", "", {"reach": 2.8}))
	for i in 8: p.ground(22 + i * 3, 23, 1, 5, Color("d8d8d0"), 0)
	for q: Array in [[24.0, 26.0, "8a3a3a"], [33.0, 26.0, "3a5a7a"], [39.0, 26.0, "c8b070"]]: p.put("car", q[0], q[1], 90, {"c": q[2]})
	for q: Array in [[4.4, 16.4], [15.0, 21.4], [26.0, 21.4], [41.6, 20.0]]: p.put("lamppost", q[0], q[1])
	p.put("tent", 35.4, 19.4, 20)
	for i in 5: p.put("cc_rope", 10.4 + i * 3.0, 11.0, 0, {}, {})


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("mn_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var dark := Color("22242a"); var steel := Color("9aa2aa"); var orange := Color("e8703a"); var card := Color("efe6cf")
	match kind:
		"mn_sign":
			m.size = v.call(9.0, 0.1, 0.3)
			m.box(v.call(0, 2.75, 0), v.call(9.0, 1.0, 0.16), dark).say(v.call(0, 2.75, 0.1), z0, "CIRCUIT BARN", 0.62, Color("ffb070"), "title").box(v.call(0, 2.2, 0), v.call(9.0, 0.08, 0.2), orange, 0, 1.2)
			m.light(v.call(0, 2.5, 1.6), Color("ffb080"), 1.2, 7.0)
		"mn_tv":
			m.size = v.call(1.8, 1.8, 0.7)
			m.box(v.call(0, 0.4, 0), v.call(1.7, 0.8, 0.6), Color("6a4a34"), 1).soft(v.call(0, 1.3, 0), v.call(1.5, 1.0, 0.5), 0.06, dark).box(v.call(-0.1, 1.3, 0.26), v.call(1.15, 0.8, 0.02), Color("9ad8f0"), 0, 1.4)
			m.box(v.call(-0.3, 1.2, 0.275), v.call(0.3, 0.5, 0.01), Color("d8a080"), 0, 0.8).bar(v.call(-0.1, 1.2, 0.28), v.call(0.3, 1.4, 0.28), 0.02, Color("f0f4f8"), 0, 1.0)
			for y: float in [1.1, 1.3, 1.5]: m.ball(v.call(0.62, y, 0.26), v.call(0.04, 0.04, 0.03), steel)
			m.light(v.call(0, 1.3, 1.0), Color("a0d8ff"), 0.9, 4.0)
		"mn_notice":
			m.size = v.call(0.5, 1.5, 0.3)
			m.box(v.call(0, 0.02, 0), v.call(0.4, 0.04, 0.3), dark).bar(z0, v.call(0, 1.1, 0), 0.025, steel).box(v.call(0, 1.25, 0.02), v.call(0.42, 0.32, 0.02), card)
			for i in 3: m.box(v.call(0, 1.33 - i * 0.07, 0.034), v.call(0.3 - i * 0.05, 0.018, 0.004), Color("6a5a4a"))
		"mn_fire":
			m.size = v.call(0.9, 1.2, 0.9)
			m.cyl(z0, 0.4, 0.4, 0.95, Color("6a4030"), 0, 0, 16)
			for y: float in [0.1, 0.45, 0.8]: m.cyl(v.call(0, y, 0), 0.42, 0.42, 0.05, Color("8a5a3a"), 0, 0, 16)
			for i in 6: m.box(v.call(0.41 * sin(i * TAU / 6.0), 0.3, 0.41 * cos(i * TAU / 6.0)), v.call(0.08, 0.1, 0.08), Color("ff8a3a"), 0, 2.0)
			for i in 6: m.cyl(v.call(sin(i * 1.9) * 0.19, 0.9, cos(i * 1.9) * 0.19), 0.12, 0.01, 0.36 + (i % 3) * 0.16, [Color("ff8a2a"), Color("ffc84a"), Color("ff6a2a")][i % 3], 0, 2.4, 8)
			m.light(v.call(0, 1.5, 0), Color("ffa050"), 2.0, 7.0)
		"mn_soup":
			m.size = v.call(2.4, 2.3, 1.0)
			m.box(v.call(0, 0.45, 0), v.call(2.4, 0.9, 0.9), Color("a83a32")).box(v.call(0, 0.93, 0), v.call(2.5, 0.06, 1.0), card).say(v.call(0, 0.5, 0.46), z0, "SOUP", 0.46, Color("ffe0b0"), "title")
			for x: float in [-1.15, 1.15]: m.bar(v.call(x, 0.9, 0.4), v.call(x, 2.2, 0.4), 0.03, steel)
			m.box(v.call(0, 2.2, 0.1), v.call(2.6, 0.06, 1.3), Color("e8b83a")).cyl(v.call(-0.4, 0.96, 0), 0.3, 0.3, 0.4, steel, 0, 0, 16).cyl(v.call(-0.4, 1.34, 0), 0.27, 0.27, 0.03, Color("d84a2a"), 0, 0, 16)
			for i in 4: m.cyl(v.call(0.35 + i * 0.2, 0.96, 0.1 * (i % 2)), 0.05, 0.07, 0.14, Color("f4f0e8"), 0, 0, 10)
			m.light(v.call(0, 1.9, 0.6), Color("ffd8a0"), 0.9, 4.5)
		"mn_chair":
			m.size = v.call(0.7, 0.9, 0.6)
			for x: float in [-0.3, 0.3]: m.bar(v.call(x, 0, 0.25), v.call(x, 0.45, -0.22), 0.02, steel).bar(v.call(x, 0, -0.25), v.call(x, 0.45, 0.22), 0.02, steel).bar(v.call(x, 0.45, -0.22), v.call(x, 0.95, -0.3), 0.02, steel)
			m.box(v.call(0, 0.44, 0), v.call(0.62, 0.04, 0.5), Color("5a3a9a")).box(v.call(0, 0.75, -0.27), v.call(0.62, 0.36, 0.03), Color("5a3a9a")).say(v.call(0, 0.76, -0.25), z0, "NORB", 0.16, Color("ffe08a"), "hand")
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "mn_tent": return false
	var c := Color("d8783a")
	m.cyl(Vector3(0, y - 0.01, 0), 0.24, 0.24, 0.015, Color("3a5a4a"), 0, 0, 22).cyl(Vector3(0, y, 0), 0.21, 0.015, 0.3, c, 0, 0, 4)
	m.bar(Vector3(0, y + 0.28, 0), Vector3(0, y + 0.36, 0), 0.008, Color("d8d4cc")).box(Vector3(0.045, y + 0.345, 0), Vector3(0.09, 0.045, 0.006), Color("ffe08a"))
	m.at(Vector3(0, y + 0.075, 0.125), Vector3(-26, 0, 0)).box(Vector3.ZERO, Vector3(0.09, 0.15, 0.012), Color("3a2a24")).box(Vector3(0.055, 0, 0.004), Vector3(0.03, 0.15, 0.012), c.lightened(0.25)).at()
	return true


static func slot(i: int) -> Vector2: return Vector2(9.2 + i * 2.05, 12.0)


## Everybody where they are in the line.
static func stand(p: Place) -> void:
	if p == null or p.key != LOT: return
	for n: String in NAMES: if p.folk.has(n): p.drop(n)
	if p.things.has("mn_mine"): p.remove("mn_mine")
	p.person("Clyde", 10.4, 14.6, 40)
	var l: Array = night.line if not night.is_empty() else NAMES.keys().slice(1, 9) if G.step_id != "mn_after" else []
	for i in l.size():
		var q := slot(i)
		if l[i] == "Norb": p.put("mn_chair", q.x, q.y, 0, {}, u("mn_mine", "My place", "It's got my NAME on it. That's the law, with chairs."))
		else: p.person(l[i], q.x, q.y + [0.0, 0.25, -0.15][i % 3], [270.0, 300.0, 250.0, 20.0][(i * 7) % 4])
	p._mark_paths()


static func people(p: Place) -> void:
	if p.key == LOT: stand(p)


static func verb(id: String) -> String: return {"mn_van": "Ride home", "mn_fire": "Get warm", "mn_soup": "Have some", "mn_tv": "Watch", "mn_notice": "Read it", "mn_door": "Try it"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	var who := id.substr(1) if id.begins_with("@") else ""
	if who != "" and (who == "Clyde" or not NAMES.has(who) or G.place != LOT or not on()): return false
	if who == "" and id not in ["mn_van", "mn_fire", "mn_soup", "mn_tv", "mn_notice", "mn_door"]: return false
	if _busy: return true
	var c := Midnight.new(st)
	var free := not G.step_id.begins_with("mn_")
	if who != "": await c.chat(who)
	elif id == "mn_van":
		if free:
			night = {}
			await st._travel("pudding", "circuit")
		else: c.g.bark("I'm not going HOME. There's a LINE.")
	elif id == "mn_door": c.g.bark("It's not midnight. I pushed it anyway. It's a PULL.")
	elif id == "mn_notice": # he's not to know, the first time
		if G.step_id == "mn_after": return false
		c.g.bark("Everybody's gone QUIET. They're all looking at my hand. I'll read it later." if not free else "\"ON SALE SINCE 9 AM.\" Shh.")
	elif on(): await c.rest(id)
	else: c.g.bark({"mn_fire": "It's a fire in a barrel. It's not even in a HOUSE.", "mn_soup": "I'm saving myself. For the LINE.", "mn_tv": "It's a man, with a knife. He's very HAPPY about it."}[id])
	if G.step_id == "mn_night" and night.is_empty(): st.done("mn_doors")
	elif free and who + id != "mn_van" and night.is_empty() and c.g.place != null: stand(c.g.place)
	return true


func begin() -> void:
	_busy = true
	await g.ui.fade(1.0, 0.3)
	deal()
	g.set_hour(18.0, true)
	stand(g.place)
	show_hud()
	await g.ui.fade(0.0, 0.4)
	_busy = false
	g.ui.toast("%s in the line" % nth(at()), "There's only %d of them. I've got till midnight." % night.few, UI.AMBER)


func show_hud() -> void:
	if hud != null and is_instance_valid(hud): return
	hud = MidnightGames.Hud.new()
	g.ui.add_child(hud)
	g.ui.move_child(hud, 0)


static func hello(st: Story, who: String) -> bool:
	if G.place != LOT or not NAMES.has(who) or G.step_id.begins_with("mn_"): return false
	var c := Midnight.new(st)
	if who != "Clyde":
		await c.talk([[who, Fresh.of(["Shh. Get in line.", "It's better if there's only a few. There's ALWAYS only a few.", "See you at midnight.", "I've got one of these at home. I've got nine."])]])
		return true
	if on():
		await c.talk([["Clyde", "There's %d of them, sir, and it's %d hours till midnight." % [night.few, ceili((TURNS - int(night.turn)) / 2.0)]]])
		return true
	await c.talk([["Clyde", ["Back again, sir! There's only a FEW. There's always only a few.", "Evening, sir. We've got two hundred. I mean SIX.", "It's a big one tonight, sir. I haven't looked.", "Same spot, sir? I've kept it warm. I stood on it.", "They're saying it might be blue, sir. I've said too much."][num("n") % 5]]])
	if await c.ask(["Get in line", "I'm only looking"]) == 0: await c.begin()
	return true


# ================================================================ how it goes

## What he'd be wise to do next.
static func next() -> String:
	if not on(): return "@Clyde"
	for k: String in NEEDS: if night[k] <= 1: return {"warm": "mn_fire", "full": "mn_soup", "cheer": "mn_tv"}[k]
	var l := in_front()
	l.reverse()
	if night.pals.is_empty(): for n: String in l: if night.why[n] == "fan": return "@" + n
	for n: String in l: if night.why[n] != "fan": return "@" + n
	if not l.is_empty() and l[0] in night.pals: return "@" + l[0]
	for n: String in l: if n not in night.pals: return "@" + n
	for k: String in ["warm", "full", "cheer"]: if night[k] < 5: return {"warm": "mn_fire", "full": "mn_soup", "cheer": "mn_tv"}[k]
	return "@" + l[0] if not l.is_empty() else "mn_fire"


func _steps() -> Array:
	return [
	{"id": "mn_in", "aside": true, "no_cases": true, "place": LOT, "spot": "gate", "turn": 180.0, "hour": 18.0, "title": ["THE BIG CIRCUIT BARN, 6 PM.", "The Line"], "goal": "Find out what they're waiting for", "sub": "There's a man in orange, by the doors. He's got a lanyard. He's IN on it.", "at": "@Clyde", "need": ["mn_told"],
		"cast": func() -> void: if G.place == LOT: people(g.place),
		"run": func() -> void:
			night = {}
			people(g.place)
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "Look at them. Standing there. All facing the same way."]] + ([["Norb", "I've done one of these before. It was grass."]] if int(G.cases.get("line", 0)) < 0 else [])),
		"on": {"@Clyde": func() -> void:
			await talk([["Norb", "What are they waiting for?"], ["Clyde", "Midnight, sir. We've only got a few."], ["Norb", "A few what?"], ["Clyde", "They're LIMITED, sir."], ["Norb", "..."], ["Norb", "I NEED one."], ["Clyde", "Back of the line, sir. Most of them would go home, if somebody only told them they COULD."], ["Clyde", "And make a friend. If you go off for soup, you'll want somebody to save your place."]])
			await begin()
			s.done("mn_told")}},

	{"id": "mn_night", "aside": true, "no_cases": true, "place": LOT, "back": "line", "goal": "Get to the front of the line by midnight", "sub": "Everything takes half an hour. The ones who'd rather be home will SAY so, if I listen. The big fans will save my place, if I know my facts.", "at": func() -> String: return next(), "need": ["mn_doors"],
		"cast": func() -> void:
			if G.place != LOT: return
			if night.is_empty(): deal()
			g.set_hour(18.0 + int(night.turn) * 0.5, true)
			people(g.place)
			show_hud(),
		"on": {"@Clyde": func() -> void:
			await talk([["Clyde", "Only %d of them, sir. You're %s." % [night.few, nth(at())] if not night.is_empty() else "Mind the doors, sir."]])}},

	{"id": "mn_after", "aside": true, "no_cases": true, "place": LOT, "back": "door", "hour": 0.4, "goal": "Read the little notice", "sub": "It's by the doors. I wasn't allowed to look at it. They all went QUIET.", "at": "mn_notice", "need": ["mn_read"],
		"cast": func() -> void: if G.place == LOT: people(g.place),
		"on": {
			"@Clyde": func() -> void: await talk([["Clyde", "Good night, sir! Same time next time!"]]),
			"mn_notice": func() -> void:
				await talk([["Norb", "\"ON SALE SINCE 9 AM.\""], ["Norb", "...This MORNING?"], ["Norb", "There's a pile in the window. There's two hundred of them."], ["Clyde", "Shh."], ["Norb", "Do they know?"], ["Clyde", "Every one of them, sir. Most of them bought theirs at lunch."], ["Norb", "Does my MOTHER know about this?"]])
				s.done("mn_read")},
		"after": func() -> void:
			box()["open"] = true
			g.ui.toast("Kiran's van", "It's outside Circuit Barn. The small one. It goes to the big one, any night there's a line. There's always a line.", UI.AMBER)
			await g.ui.fade(1.0, 0.7)
			night = {}
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


# ================================================================ the robot

static func robot(g: Game) -> void:
	for n in 300:
		deal()
		if at() != 13 or night.line.size() != 14 or in_front().filter(func(w: String) -> bool: return night.why[w] == "fan").size() != 3: push_error("ROBOT FAILED: a funny line: %s" % [night])
		for i in 30: do({"up": randi_range(-3, 3), "leave": randi() % 2, "warm": randi_range(-3, 3)})
		if at() < 1 or at() > night.line.size() or night.warm < 0 or night.warm > 5: push_error("ROBOT FAILED: he's off the end of the line")
	box().erase("n")
	deal()
	if night.deck.slice(-5).filter(func(i: int) -> bool: return HAPPENS[i].has("first")).size() != 3: push_error("ROBOT FAILED: not everything's said the first night")
	for h: Dictionary in HAPPENS:
		if h.has("ask") != (h.do is Array) or (h.has("ask") and h.ask.size() != h.do.size()): push_error("ROBOT FAILED: %s doesn't add up" % h.id)
	box()["open"] = true
	await g.go("pudding", "circuit")
	night = {}
	await g.go(LOT, "gate")
	var c := Midnight.new(g.story)
	for n in 2:
		await c.begin()
		var guard := 0
		while on() and guard < 40:
			guard += 1
			await g.story.use(next())
		if not night.is_empty(): push_error("ROBOT FAILED: midnight never came")
	if num("n") != 2 or num("got") != 2: push_error("ROBOT FAILED: two nights, and %s" % box())
	for k: String in ["n", "run", "best", "got"]: box()[k] = float(num(k))
	await c.begin()
	night.cheer = 1 # a bad night
	night.warm = 1
	while on():
		var was: int = night.turn
		await c.pass_time(true)
		if not night.is_empty() and night.turn == was: break
	if num("n") != 3: push_error("ROBOT FAILED: a bad night doesn't end")
	await hello(g.story, "Stu")
	await g.story.use("mn_van")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck in the line")

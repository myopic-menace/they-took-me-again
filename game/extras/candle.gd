class_name Candle
extends Verity
## SPOILERS. Chapter ten, One Candle Short: for once the story's over, he's had his party, and Dad's home. There were thirty four
## candles on his cake, and thirty five holes. The odd one's Mom's: they've got the same birthday, and she gave him hers.
## Case ch10, steps cn_*. The small games are in candle_games.gd.

const BOWLING := "Mom, bowling"
const ASIDES := ["cn"]
const HATS := [["cn_crown", "The Paper Crown", "It's out of the party box. Mother says it SUITS me. It's got a staple in it, so it's real.", "won"]]
const MEDALS := {
	"cn_happy": ["Many Happy Returns", "Case number one. It was open for thirty four years.", "Find out who had the thirty fifth candle."],
	"cn_sit": ["She Never Got Up", "A whole evening. She had her FEET up. I've got a photo.", "Give Mom a whole evening off without her once getting up."]}
const NEWS := {"ch10": {"when": ["after", 999], "case": "ch10", "say": ["There's something wrong with my cake", "I've had another look at it. I've counted. It's in The Files ({board})."]}}
const FACTS := [
	"The heat from ONE person is about a hundred watt bulb. A surprise party's an oven with hats on.",
	"Most of the light in a candle flame is glowing soot. For a thousand years, people read by dirt.",
	"\"Happy Birthday\" was by two sisters from Kentucky. It was called \"Good Morning To All\". It didn't have a CAKE in it.",
	"Put twenty three people in a room, and it's about EVENS that two of them share a birthday. That's math.",
	"The candle doesn't burn. The wax turns into GAS, and the gas burns. I've been saying it's gas for years.",
	"A music box is a computer. It's got pins, and a program, and it only knows one thing. Like Brad.",
	"A man in Minnesota got sick of burnt toast, in 1919. That's why it pops up. That's what one angry man can do.",
	["@Mom", "You've got to offer her three times. The first two \"no, no\"s are just manners."],
	["@Dad", "Solder melts before the wire does. That's the whole trick. It lets go first, so the other thing can hold on."],
	["basement", "Sound goes through a floor better than through a door. I've done thirty years of research. Lying down."],
]

const CASES := [
	{"id": "ch10", "from": 7, "needs": ["last", "solder"], "sticker": "question", "gift": "cn_crown", "title": "One Candle Short", "lead": "I've been back to look at my cake. There's thirty four candles on it. There's thirty FIVE holes. Somebody's had one.",
		"post": ["WOMAN SITS DOWN", "\"It was very nice\"", "Mrs. B. Plunkett of Maple Street sat down on Saturday evening, and stayed sat down. The whole town went to see. She'd like it known that she's up again now, and does anybody want anything."],
		"stops": [
			{"at": "cake", "place": "pudding", "hint": "Start with the cake. It's still in the bingo hall. It's chicken. It keeps.", "talk": [["Norb", "Thirty four candles. I counted them on the night. I was EMOTIONAL, but I counted."], ["Norb", "And thirty five holes."], ["Norb", "There's a hole, right at the back, with nothing in it. There's wax around the edge."], ["Norb", "So it was lit. Somebody lit a candle on my cake, and then they took it away."], ["Norb", "I've been six years finding out who runs this town. And there's been a candle thief in it the whole time."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "Wanda made it. She's at the diner. Ask her if she can count.", "talk": [["Norb", "How many candles did you put on my cake, Wanda?"], ["Wanda", "Thirty five, sugar."], ["Norb", "I was thirty four."], ["Wanda", "You were. It's one over. It's always one over. It's on the order."], ["Norb", "Since when?"], ["Wanda", "Since your first one, I guess. \"Norbert's cake, and pop one extra on the back.\" I never asked what for."], ["Norb", "And where does it go?"], ["Wanda", "Well, that's the funny thing. It's always gone before anybody cuts it. That, and the end piece."], ["Norb", "A candle AND an end piece. Somebody out there is having a whole separate party."]]},
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "The night of my party. Somebody left with a candle. Mrs. Hendershot's next door. She'll have it to the minute.", "talk": [["Norb", "The night of my party, Mrs. Hendershot. After. Who was around?"], ["Mrs. Hendershot", "Let me see. 11:02, the Sheriff walked into your gate. 11:04, he said sorry to it."], ["Mrs. Hendershot", "11:20. Kitchen light on. 11:21. Kitchen light off."], ["Mrs. Hendershot", "11:22. One small flame. Back step of the Plunkett house. Four minutes."], ["Norb", "A FLAME? That's a SIGNAL! Who to?"], ["Mrs. Hendershot", "It's the same whenever there's been a cake, dear. I've got thirty of them."], ["Norb", "THIRTY? You never SAID!"], ["Mrs. Hendershot", "No. Some things you write down, Norbert, and some things you only see."], ["Norb", "Who was it?"], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "I should go and ask your father."]]},
			{"at": "@Dad", "place": "basement", "hint": "\"Ask your father.\" He's in the basement, at his bench.", "talk": [["Norb", "Dad. Every October, on the same night, somebody lights one candle on our back step. In the dark. On her own."], ["Norb", "So I'm going to ask you this straight."], ["Norb", "Is Mother a witch?"], ["Dad", "..."], ["Dad", "What night's this, son?"], ["Norb", "My birthday."], ["Dad", "Oh, heck."], ["Dad", "Is it still the same day?"], ["Norb", "Is what still the same day?"], ["Dad", "Give me a hand, champ. I've lost a toaster."]], "story": "cn_bench"}],
		"at": "@Mom", "place": "pudding", "hint": "One thing left. It's only for the file. Mom's in the kitchen.", "talk": [["Mom", "You've got your pencil out, hon."], ["Norb", "It's the last page. It's the bit that says \"WHY\"."], ["Mom", "And what've you got?"]],
		"q": ["She was HIDING it. She hides everything", "She forgot", "She gave it to me"], "right": 2,
		"wrong": ["I hid it under a cake, hon. With your name on it.", "I've never forgotten a birthday in my life. I send a card to a man in Toledo.", ""],
		"after": [["Norb", "You had one thing that was yours. One day. And I turned up on it."], ["Mom", "Three weeks early."], ["Norb", "And you looked at me, and you said, \"He can have it.\""], ["Mom", "It was a good one. I thought you'd like it."], ["Norb", "I've had it thirty four years. And I never said thank you. I said, \"Is there honey mustard?\""], ["Mom", "And there was."], ["Norb", "..."], ["Norb", "Thank you, Mother."], ["Mom", "You're welcome, hon."], ["Mom", "...Have you eaten?"], ["Norb", "I was going to say, YOU sit down."], ["Mom", "I'll sit down when you've got a sandwich."], ["Norb", "..."], ["Norb", "Ham?"], ["Mom", "Ham."]],
		"truth": "There was always a thirty fifth candle. It was hers. She took it outside to blow it out, so as not to get any on me.", "end": "There's a new line in the file. It says \"October: Mother's birthday.\" And under it, \"October: mine.\" I've put them in the right ORDER."},
]
const JOBS := [
	["cn_j_wanda", "See Wanda about a cake", "At the diner. She's made thirty four of mine. She must know what MOTHER likes.", "@Wanda"],
	["cn_j_dale", "Tell the Sheriff a secret", "At the station, past the square. He's never kept one. We'll have to build up to it.", "@Sheriff Buckley"],
	["cn_j_ida", "Ask Mrs. Hendershot what she saw", "She's next door, in her front room. Thirty years, with binoculars.", "@Mrs. Hendershot"],
	["cn_j_glorna", "Ask Glorna. She's at the lanes", "Pudding Lanes, along from the bingo hall. She's Mother's best friend. If anybody knows, SHE knows.", "@Glorna"]]
const HUNT := [
	["cn_found", "Find Dad's toaster", "In Mom's storage, the green door past the stairs. She'd have put it somewhere soft.", "cn_blanket"],
	["cn_tubbed", "Look in the Tupperware", "Same room. It says \"ODDS & ENDS\", in Mom's good pen.", "cn_tub"],
	["cn_set", "Take it all to Dad", "He's at the bench. He's cleared a space.", "@Dad"]]
const HERE := [["Wanda", 4.3, 5.6, 30], ["Sheriff Buckley", 6.2, 5.7, 340], ["Mrs. Hendershot", 7.7, 5.0, 320], ["Ms. Quill", 3.2, 6.5, 60], ["Kiran", 3.6, 4.2, 50], ["Dot", 2.7, 5.4, 70], ["Gus", 4.4, 9.1, 20], ["Regular Steve", 7.9, 3.4, 290], ["Glorna", 5.3, 4.0, 40], ["Zib", 6.6, 3.7, 0]]


var _times := -1


static func box() -> Dictionary: return Extras.box("cn")
static func over() -> bool: return int(G.cases.get("ch10", 0)) == -1
static func play(which: String) -> Mini: return CandleGames.play(which)
static func steps(s_: Story) -> Array: return Candle.new(s_)._steps()
static func medal(id: String) -> bool: return id == "cn_happy" and over() or id == "cn_sit" and box().get("sat", false)


static func about(who: String) -> Array:
	if not over(): return []
	return {"Mom": ["Her birthday's the same day as mine. She had it first.", "She'd like to sit down, something hot she didn't make, and a little quiet with everybody in it. I asked."],
		"Dad": ["He spent twenty four years eight pins short of a birthday present. He's finished it now."], "Mrs. Hendershot": ["She kept a secret for thirty years. It was four minutes long."], "Wanda": ["She can bake a cake without an end. It's round. I did the geometry."]}.get(who, [])


static func left() -> Array: return [["Evenings off for Mom", int(box().get("sat", false)) + int(box().get("rang", false)), 2, "Tell her she's got the evening off. Or get the phone.", "There's somebody upstairs who's never sat down."]] if over() else []


## What's there once it's over.
static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	if int(G.cases.get("last", 0)) == -1 and not p.things.has("cake"): # a test that never went to the party has a cake to look at, too
		p.unlock("bingodoor")
		p.put("tendercake", 108.0, 57.4, 0, {}, Places.u("cake", "The tender cake", "Three tiers. Honey mustard frosting. There's a hole in the BACK of it."))
	if not over() or p.things.has("cn_toaster"): return
	p.put("cn_toaster", 17.5, 31.5, 200, {"up": 0.76}, Places.u("cn_toaster", "The toaster", "", {"reach": 1.6, "free": true}))


static func verb(id: String) -> String: return {"cn_toaster": "Make toast", "cn_blanket": "Unwrap it", "cn_tub": "Take the lid off"}.get(id, "")


static func use(s: Story, id: String) -> bool:
	if id != "cn_toaster" or not over(): return false
	s.g.lock()
	Sound.play("clunk")
	await s.g.wait(0.4)
	await Candle.new(s).hum(CandleGames.FIRST + CandleGames.LAST, false)
	Sound.play("pop")
	s.g.loose()
	s.g.bark(Fresh.of(["Two minutes ten. It's a perfect toast. It's a perfect song. It's a perfect machine.", "She came in at the end. She just stood there, with the towel.", "It only does the one tune. It's the only one we need.", "Dad says it'll do a bagel. It does the bagel slower."]))
	return true


## One new thing from each of them, after.
## Whatever anybody else has going on comes first. These will keep.
static func hello(s: Story, who: String) -> bool:
	if not _has(who): return false
	for f: GDScript in Extras.having("hello"):
		if f != Candle and await f.call("hello", s, who): return true
	return await _told(s, who)


## Whether there's a line of theirs he hasn't heard.
static func _has(who: String) -> bool:
	if G.hero != "Norb": return false
	if over(): return who in ["Wanda", "Sheriff Buckley", "Mrs. Hendershot", "Dad", "Kiran"] and not box().get("said_" + who, false)
	return who == "Wanda" and int(G.cases.get("last", 0)) < 0 and int(G.cases.get("solder", 0)) < 0 and not box().get("nudge", false)


static func _told(s: Story, who: String) -> bool:
	if not over():
		box()["nudge"] = true
		await s._case_talk([["Wanda", "It was a lovely party, sugar. Everybody was there."], ["Wanda", "...Well. Nearly everybody."], ["Norb", "Who wasn't?"], ["Wanda", "Your daddy, hon. Did you ever look on that bench of his?"]])
		return true
	var says: Dictionary = {
		"Wanda": [["Wanda", "I've changed the order, sugar. \"Plunkett, October. TWO.\""], ["Norb", "Both round?"], ["Wanda", "Both round."]],
		"Sheriff Buckley": [["Sheriff Buckley", "I sent her a card. I put a TEN in it."], ["Norb", "She'll only send it back."], ["Sheriff Buckley", "She did. There was a sandwich with it."]],
		"Mrs. Hendershot": [["Mrs. Hendershot", "11:26 PM. One small flame. Two of them, this time."], ["Norb", "Two flames?"], ["Mrs. Hendershot", "No, dear. One flame."]],
		"Dad": [["Dad", "Twenty four years, for eight pins."], ["Norb", "You could've done it with a PAPER CLIP."], ["Dad", "..."], ["Dad", "Don't tell me that, champ."]],
		"Kiran": [["Kiran", "I called my mom, man. At breakfast. I asked her what she'd like."], ["Norb", "What'd she say?"], ["Kiran", "She cried for like ten minutes. And then she said a cable."]]}
	box()["said_" + who] = true
	await s._case_talk(says[who])
	return true


static func chat(s: Story, who: String) -> Array:
	if who != "Mom" or not over() or G.hero != "Norb": return []
	return [["\"You've got the evening off, Mother.\"", func() -> void: await Candle.new(s)._evening()], ["\"I'll get the phone.\"", func() -> void: await Candle.new(s)._phones()]]


func _evening() -> void:
	await talk([["Mom", Fresh.of(["Oh, I couldn't, hon.", "Again? You'll spoil me.", "Well. If you're sure."])], ["Norb", "That's one \"no\". I'm not leaving till I've had all three."]])
	var m := CandleGames.play("sit2")
	m.o["out"] = {}
	await g.play(m)
	var ups := int(m.o.out.get("ups", 0))
	var first := not box().has("ups")
	if first or ups < int(box().ups): box()["ups"] = ups
	if ups == 0 and not g.robot: box()["sat"] = true
	await talk([["Mom", ["I never got up once. I've gone a little numb.", "I only got up one time. That's as good as a vacation.", "That was very restful, hon. I got quite a lot done."][mini(ups, 2)]]])
	if not first and ups > 0: g.bark("The best I've done is %s. She's FAST, for somebody who's sitting down." % ("one" if int(box().ups) == 1 else str(int(box().ups)) if int(box().ups) else "NONE"))


func _phones() -> void:
	var got := await g.play(CandleGames.play("calls3"))
	if got >= 0.99 and not g.robot: box()["rang"] = true
	await talk([["Mom", "All eight of them? And they were happy?" if got >= 0.99 else "That's very good, hon. Mostly." if got > 0.5 else "They've all called back, hon. To see if you're all right."]])


# ================================================================ things

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "cn_crown": return false
	var c := Color("e85a78")
	m.cyl(Vector3(0, y - 0.03, 0), 0.158, 0.162, 0.07, c, 0, 0, 14)
	for i in 7:
		var a := i * TAU / 7
		m.bar(Vector3(cos(a) * 0.158, y + 0.02, sin(a) * 0.158), Vector3(cos(a) * 0.166, y + 0.14, sin(a) * 0.166), 0.05, c, 0, 0, 6, 0.004)
	m.at()
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := Vector3.ZERO
	match kind:
		"cn_toaster": # a toaster, a crank, and a drum with pins in where the crumbs go
			m.size = Vector3(0.4, 0.4, 0.3)
			v.y = float(o.get("up", 0.0))
			m.soft(v + Vector3(0, 0.15, 0), Vector3(0.42, 0.26, 0.24), 0.07, Color("c8ccd0")).box(v + Vector3(0, 0.02, 0), Vector3(0.4, 0.04, 0.24), Color("3a3230"))
			for z: float in [-0.045, 0.045]: m.box(v + Vector3(0, 0.275, z), Vector3(0.28, 0.012, 0.035), Color("2a2422"), 0, 0.0)
			m.cyl(v + Vector3(0, 0.09, 0.125), 0.02, 0.02, 0.0, Color("c8a040")).bar(v + Vector3(-0.13, 0.08, 0.13), v + Vector3(0.13, 0.08, 0.13), 0.04, Color("c8a040"), 0, 0.05, 12)
			for i in 9: m.ball(v + Vector3(-0.115 + i * 0.029, 0.09 + 0.018 * sin(i * 2.0), 0.168), Vector3(0.006, 0.006, 0.009), Color("fff0c0"), 0, 0.2, 4, 6)
			m.bar(v + Vector3(0.21, 0.13, 0), v + Vector3(0.27, 0.13, 0), 0.012, Color("8a8e92")).bar(v + Vector3(0.27, 0.13, 0), v + Vector3(0.27, 0.22, 0), 0.012, Color("8a8e92")).ball(v + Vector3(0.28, 0.23, 0), Vector3(0.022, 0.022, 0.022), Color("a83a34"))
			m.box(v + Vector3(-0.215, 0.2, 0.0), Vector3(0.02, 0.03, 0.06), Color("2a2422"))
		"cn_blanket":
			m.size = Vector3(0.7, 0.5, 0.6)
			m.box(Vector3(0, 0.1, 0), Vector3(0.66, 0.2, 0.5), Color("a8845a"), 1).soft(Vector3(0, 0.33, 0), Vector3(0.56, 0.32, 0.4), 0.13, Color("9ac0d8")).soft(Vector3(0.05, 0.42, 0.02), Vector3(0.42, 0.18, 0.36), 0.08, Color("a8cce0"))
			for i in 5: m.ball(Vector3(-0.2 + i * 0.1, 0.38 + (i % 2) * 0.06, 0.2), Vector3(0.028, 0.012, 0.01), Color("fff0b0"), 0, 0.1, 4, 8)
			m.bar(Vector3(0.24, 0.36, 0.1), Vector3(0.36, 0.44, 0.14), 0.008, Color("c85a3a"))
		"cn_tub":
			m.size = Vector3(0.5, 0.8, 0.4)
			m.box(Vector3(0, 0.22, 0), Vector3(0.56, 0.44, 0.42), Color("8a6a48"), 1).soft(Vector3(0, 0.55, 0), Vector3(0.42, 0.2, 0.3), 0.04, Color("e8b0c0"))
			if o.has("open"):
				for i in 12: m.bar(Vector3(-0.15 + (i % 6) * 0.06, 0.6, -0.07 + (i / 6) * 0.12), Vector3(-0.15 + (i % 6) * 0.06 + sin(i * 3.0) * 0.02, 0.73, -0.07 + (i / 6) * 0.12), 0.012, Color(["f4a0b8", "a0d0f0", "f8e08a", "b8e0a0"][i % 4]))
				m.at(Vector3(0.26, 0.54, 0.16), Vector3(0, 0, 68)).box(Vector3.ZERO, Vector3(0.42, 0.03, 0.3), Color("f4e0e6")).at()
			else: m.box(Vector3(0, 0.665, 0), Vector3(0.44, 0.035, 0.32), Color("f4e0e6")).box(Vector3(0, 0.55, 0.152), Vector3(0.3, 0.09, 0.005), Color("fffbe8")).say(Vector3(0, 0.55, 0.157), Vector3.ZERO, "ODDS & ENDS", 0.05, Color("3a4a8a"), "hand")
		"cn_cake": # round. There isn't an end to it
			m.size = Vector3(1.2, 1.1, 1.0)
			m.cyl(Vector3.ZERO, 0.08, 0.08, 0.72, Color("7a5a3c"), 1).cyl(Vector3(0, 0.72, 0), 0.6, 0.6, 0.05, Color("f4f0e6"), 5, 0, 24).cyl(Vector3(0, 0.77, 0), 0.4, 0.4, 0.02, Color("e8ecf0"), 0, 0, 24)
			m.cyl(Vector3(0, 0.79, 0), 0.33, 0.33, 0.2, Color("f8d8e0"), 0, 0, 24).cyl(Vector3(0, 0.985, 0), 0.345, 0.335, 0.03, Color("fff4f6"), 0, 0, 24)
			for i in 14: m.ball(Vector3(cos(i * TAU / 14) * 0.31, 1.03, sin(i * TAU / 14) * 0.31), Vector3(0.035, 0.03, 0.035), Color("e8708a") if i % 2 else Color("fff4f6"))
			_stub(m, Vector3(0, 1.01, 0), o.has("lit"))
		"cn_step": # one candle, on a saucer, on the step
			m.size = Vector3(0.9, 0.46, 2.4)
			m.box(Vector3(0, 0.22, 0), Vector3(0.9, 0.44, 2.4), Color("9a958c"), 13)
			m.at(Vector3(0.22, 0.44, 0)).cyl(Vector3(0, 0.03, 0), 0.15, 0.15, 0.02, Color("f4f0e6"), 0, 0, 18).cyl(Vector3(0, 0.05, 0), 0.09, 0.09, 0.06, Color("f8d8e0"), 0, 0, 14)
			_stub(m, Vector3(0, 0.11, 0), o.has("lit"))
			m.at()
			if o.has("lit"): m.light(Vector3(0.22, 0.89, 0), Color("ffb860"), 2.6, 4.5)
		_: return false
	return true


static func _stub(m: Kit.Mesher, at: Vector3, lit: bool) -> void:
	m.cyl(at, 0.016, 0.016, 0.11, Color("f4a0b8"), 0, 0, 8).bar(at + Vector3(0, 0.11, 0), at + Vector3(0, 0.135, 0), 0.004, Color("2a2422"))
	if lit: m.ball(at + Vector3(0, 0.17, 0), Vector3(0.017, 0.038, 0.017), Color("ffc850"), 0, 3.0)


# ================================================================ telling it

## Eight notes of it, or sixteen. Hers, or the toaster's.
func hum(tune: Array, hers := true) -> void:
	if g.robot: return
	for i in tune.size():
		CandleGames.note(tune[i], hers, -2.0 if hers else -4.0)
		await g.wait(CandleGames.LONG[i % 8] * 0.36)


## The lights come up. A step with something to say has to see to that itself.
func _open() -> void:
	g.lock()
	g.ui.fade(0.0, 1.2)
	await g.wait(1.0)
	g.loose()


## Something for whoever presses it again, and something else the time after.
func _again(l: Array) -> void:
	_times += 1
	g.bark(l[_times % l.size()])


func _next(l: Array) -> String:
	for q: Array in l: if not G.did(q[0]): return q[3]
	return ""


func _cellar() -> void:
	if G.place != "basement": return
	var p := g.place
	for n: String in p.folk.keys(): p.drop(n)
	var dad := _put("Dad", 12.2, 2.5, 180)
	if s.now.id != "cn_bench": return
	dad.turn(PI if not G.did("cn_told") else 0.0, true)
	if G.did("cn_told") and p.things.has("storage_door"): p.unlock("storage_door")
	if not G.did("cn_found") and not p.things.has("cn_blanket"): p.put("cn_blanket", 12.8, 9.35, 0, {}, Places.u("cn_blanket", "Something in a blanket", "", {"reach": 1.6}))
	if not p.things.has("cn_tub"): p.put("cn_tub", 14.4, 7.95, 270, {"open": 1} if G.did("cn_tubbed") else {}, Places.u("cn_tub", "Tupperware", "", {"reach": 1.6}))
	p._mark_paths()


func _bench_run() -> void:
	await _open()
	if G.did("cn_told"): return
	await talk([["Dad", "It was right here. Second shelf. With its insides out."], ["Norb", "What were you doing with a toaster, Dad?"], ["Dad", "It was a present. In ninety four. It was meant to be for the both of you. For the day."], ["Norb", "The both of who?"], ["Dad", "Only then I went out for solder."],
		["Norb", "You can't give a person a toaster."], ["Dad", "It wasn't going to BE a toaster, when I'd finished with it."], ["Dad", "I've looked and looked. I asked your mother. I said, \"Barb, where did it go?\" And she said, \"Where did what go, hon?\""], ["Norb", "That's a DEFLECTION. I know that one. I INVENTED that one."],
		["Norb", "She's put it away. She's put it somewhere, and she doesn't want you to know she KEPT it."], ["Norb", "...Mom's storage. It's behind the bowling. It's ALWAYS behind the bowling."]])
	s.done.call_deferred("cn_told")


func _blanket() -> void:
	await talk([[null, "rustle"], ["Norb", "It's a baby blanket. It's got little saucers on it."], ["Norb", "That's MY blanket. That's in the photos."], ["Norb", "She's wrapped a TOASTER in my blanket."], ["Norb", "There's a wire hanging out. There's a handle on the side. And down where the crumbs go, there's a drum. It's got pins in."],
		["Norb", "It's been in here for twenty four years. And there isn't a speck of dust on it."], ["Norb", "...She's been DUSTING it."]])
	Sound.play("item")
	g.place.remove("cn_blanket")
	g.place._mark_paths()
	s.done("cn_found")


func _tub() -> void:
	if G.did("cn_tubbed"):
		_again(["Thirty four of them. I've counted them twice. I wanted it to come out different.", "She's got them in order. The first one's hardly pink anymore."])
		return
	await talk([["Norb", "\"ODDS & ENDS.\" It's the good Tupperware. It's the one with the lid."], [null, "pop"], ["Norb", "They're birthday candles."], ["Norb", "They've all been lit. ONCE. You can tell. They've each got about four minutes gone."], ["Norb", "Thirty one, thirty two, thirty three..."], ["Norb", "Thirty four. There's one for every year. She's kept the evidence in the freshest container in the house."], ["Norb", "...Who are they for?"]])
	g.place.remove("cn_tub")
	s.done("cn_tubbed")
	_cellar()


func _dad() -> void:
	if not G.did("cn_found"):
		_again(["He's cleared a space for it. He's drawn around where it's going to go.", "Mom's storage, he says. The door's open. He's never been ALLOWED in there."])
		return
	if not G.did("cn_tubbed"):
		_again(["There was a TUB in there. I'm not showing him half the evidence.", "\"ODDS & ENDS.\" In Mom's storage, by the wall. You don't put the good LID on odds and ends."])
		return
	if G.did("cn_set"): return
	await talk([["Dad", "That's her. That's the girl. Look at that. Somebody's been looking after her."], [func() -> void:
		if not g.place.things.has("cn_out"): g.place.put("cn_toaster", 12.45, 1.75, 0, {"up": 0.92}, {"id": "cn_out", "free": true})], ["Norb", "Dad. There's thirty four candles in here. That's one a year. What are they for?"], ["Dad", "..."],
		["Dad", "What did your mother tell you, about the day you were born?"], ["Norb", "That I was early. And I was loud."], ["Dad", "You were three weeks early. We hadn't packed. She'd just made a cake."], ["Norb", "What was she making a cake for?"], ["Dad", "For her, son. It was her birthday."],
		["Dad", "She'd lit the candle. She'd gotten as far as shutting her eyes."], ["Norb", "..."], ["Dad", "On the way home she had me pull over. She had you in that blanket. She had a good long look at you, and she said, \"It's a nice one, October. He can have it.\""], ["Norb", "Have what?"], ["Dad", "The day. The whole thing. I said, \"What about you, Barb?\" And she said, \"Oh, I've had lots.\""],
		["Norb", "I've got nine hundred files. I've got one on the MAILMAN'S SHOES. And I never..."], ["Norb", "I live UNDER her."]])
	var i := await pick("cn_dad", ["\"Why didn't anybody TELL me?\"", "\"She's been doing it on her own?\"", "\"We're going to fix this.\""])
	await talk([[["Dad", "She made us promise. She said you'd only feel you'd taken it."], ["Norb", "I DID take it."], ["Dad", "No. You can't take a thing off somebody who's holding it out."]], [["Dad", "I used to sit out there with her. She'd blow, and I'd hold the plate."], ["Dad", "...And then I went out for solder."]], [["Dad", "That's the spirit. Pass me the pliers. No, son. Those are your glasses."]]][i])
	await talk([["Dad", "It's meant to play a tune, when the toast's done. It's hers. You know the one. She does it over the dishes."], ["Norb", "She does it over everything. It comes through the floor."], ["Dad", "Only I can't get it back. I've had twenty four years of mall music. And the pins have all shaken loose."], ["Norb", "..."], ["Norb", "Shh. She's doing it now. LISTEN."]])
	await g.play(CandleGames.play("drum"))
	await talk([["Dad", "That's it. That's her, in that kitchen, with the window open."], ["Norb", "It stops. That's not the end. There's eight more holes in here, and there's nothing in them."], ["Dad", "I never got that far. I asked her how it finished. And she said, \"I'll tell you when I get there.\""], ["Norb", "So nobody knows how it ends."], ["Dad", "She does."],
		["Norb", "Right. RIGHT. Cancel tomorrow. We're having a birthday. It's thirty four years late. Nobody tells Mother."], ["Dad", "Tells her what?"], ["Norb", "..."], ["Norb", "That's PERFECT, Dad. Keep doing that."]])
	s.done("cn_set")


func _town() -> void:
	if G.place != "pudding" or s.now.id != "cn_town": return
	_put("Glorna", 69.4, 58.6, 0, "hips")


func _town_run() -> void:
	await _open()
	await talk([["Norb", "A birthday. For Mother. I need a cake, and people, and a present. And I need to know what she likes."], ["Norb", "..."], ["Norb", "I'll ask somebody."]])


func _wanda() -> void:
	if G.did("cn_j_wanda"):
		_again(["She's got her best tin out. She's told everybody it's for a soup.", "She says to bring her what goes IN it. I'm working on it."])
		return
	await talk([["Norb", "I need a cake, Wanda. It's a SECRET cake."], ["Wanda", "Who's it for, sugar?"], ["Norb", "Mother. It's her birthday. It's the same day as mine. It's ALWAYS been the same day as mine."], ["Wanda", "..."], ["Wanda", "The one over."], ["Wanda", "All those years. \"Pop one extra on the back, Wanda.\" I said, \"What's it for?\" And she said, \"Oh, it's only in case.\""], ["Norb", "What kind of cake does she like?"], ["Wanda", "Well, she always has the end piece."], ["Norb", "So she likes the end."],
		["Wanda", "She always SAYS so. ...You know, I never saw anybody offer her a different piece."]])
	var i := await pick("cn_wanda", ["\"Then make it ALL ends.\"", "\"What does she order in here?\"", "\"What does she do for YOU?\""])
	await talk([[["Wanda", "All ends? I don't know how you'd get it to stand UP, hon."], ["Norb", "It's only geometry, Wanda. You let me worry about the geometry."]], [["Wanda", "Whatever's on your plate that you're not going to finish."], ["Norb", "I FINISH mine."], ["Wanda", "I know you do. She has a lot of coffee."]], [["Wanda", "My first week, I dropped eleven soups. She ate one off the counter. She said she'd been HOPING for a cold one."]]][i])
	await talk([["Wanda", "I'll bake it. You bring me what goes in it. Somebody in this town must know."], ["Norb", "Six o'clock. My basement. Don't knock. She'll ANSWER it."]])
	s.done("cn_j_wanda")


func _sheriff() -> void:
	if G.did("cn_j_dale"):
		_again(["He's got his hand over his mouth. He's doing REALLY well.", "He winked. He's no good at it. It's BOTH eyes."])
		return
	await talk([["Norb", "Dale. Can you keep a secret?"], ["Sheriff Buckley", "No."], ["Norb", "It's a birthday."], ["Sheriff Buckley", "Oh, don't tell me whose. I'll go red."], ["Norb", "It's Mother's."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "Barb's? But Barb does mine. She does everybody's. There's a card through that door every March, with a five in it. I'm forty eight."], ["Norb", "And when's hers?"], ["Sheriff Buckley", "I never asked. I've got a badge, Norbert. It's my whole job. And I never even asked."]])
	var i := await pick("cn_dale", ["\"What would she LIKE, Dale?\"", "\"Nobody did. It's not just you.\"", "\"You're not going to CRY, are you?\""])
	await talk([[["Sheriff Buckley", "She likes to know you've got a coat."], ["Norb", "That's not a present."], ["Sheriff Buckley", "No. I suppose it's one she gives."]], [["Sheriff Buckley", "That's worse. That's a whole TOWN of us."], ["Norb", "...Yeah."]], [["Sheriff Buckley", "It's the dust. It's dusty, in the law."]]][i])
	await talk([["Sheriff Buckley", "She'll be by at noon, with my sandwich. She'll look right at me, and I'll go."], ["Norb", "Then don't BE here. Go and guard something."], ["Sheriff Buckley", "Guard what?"], ["Norb", "Wanda's got an oven."], ["Sheriff Buckley", "...I could guard an oven."]])
	s.done("cn_j_dale")


func _ida() -> void:
	if G.did("cn_j_ida"):
		_again(["\"The little one. Down by the ground.\"", "She's written \"6:00\" in the good notebook. She's underlined it."])
		return
	await talk([["Mrs. Hendershot", "9:06. You've come out of the house walking quickly. You've been talking to your father."], ["Norb", "You knew. You've known the whole time."], ["Mrs. Hendershot", "I was asked not to say, dear. Through the hedge. In 1995."], ["Norb", "What does she do, out there?"], ["Mrs. Hendershot", "She lights it. She says, \"Many happy returns,\" real quiet. And she blows it out. And then she stays there, about four minutes. It's the only time I ever saw her do it."],
		["Norb", "Blow a candle out?"], ["Mrs. Hendershot", "Sit down, dear."], ["Norb", "..."]])
	var i := await pick("cn_ida", ["\"Did she ever look sad?\"", "\"What did she wish for?\"", "\"Why didn't you go over?\""])
	await talk([[["Mrs. Hendershot", "No. That's what I could never work out. She looked like somebody waiting for a kettle."]], [["Mrs. Hendershot", "She never said it out loud. She isn't silly."]], [["Mrs. Hendershot", "I did think about it. Every year. I'd get as far as my slippers."]]][i])
	await talk([["Mrs. Hendershot", "She always looked at the same window, while she did it."], ["Norb", "Which one?"], ["Mrs. Hendershot", "The little one. Down by the ground."], ["Norb", "..."], ["Norb", "That's MY window."], ["Mrs. Hendershot", "Yes, dear."], ["Norb", "...Six o'clock, Mrs. Hendershot. Bring the good notebook."]])
	s.done("cn_j_ida")


func _glorna() -> void:
	if G.did("cn_j_glorna"):
		_again(["She's practicing not saying anything. She's saying it very loudly.", "Three o'clock. A lane for two. I've never seen who the other one's for."])
		return
	await talk([["Glorna", "Norb, dear! She's not here yet. She's got a lane at three."], ["Norb", "I know. That's why I'M here."], ["Glorna", "Ooh. Are we whispering?"], ["Norb", "It's Mother's birthday. It was. It's been it for thirty four years."], ["Glorna", "In October? She told me that was a holiday."], ["Norb", "Every year?"], ["Glorna", "She said it was a small bank."],
		["Norb", "You're her best friend, Glorna. What does she like?"], ["Glorna", "Oh, that's EASY, dear. She likes..."], ["Glorna", "She likes it when I've had a nice week."], ["Glorna", "She liked hearing about my sister's plant."], ["Glorna", "..."], ["Glorna", "I've bowled with that woman since before you had a beard. I've told her about my knees, and my Zib, and my other knees. And I've never once heard her finish a sentence that started with \"I'd like\"."]])
	var i := await pick("cn_glorna", ["\"NOBODY knows. I've asked everybody.\"", "\"What does she say instead?\"", "\"Maybe she doesn't LIKE anything.\""])
	await talk([[["Glorna", "Everybody but one, dear."]], [["Glorna", "\"I'd like... oh, is that your coat, hon? You'll want to hang that up.\""], ["Norb", "That's EXACTLY what she does."]], [["Glorna", "Everybody likes something, dear. She's just never had a gap to say it in."]]][i])
	await talk([["Norb", "Then I'll have to ask her."], ["Glorna", "You will. And then you'll have to not say anything."], ["Norb", "What, for how long?"], ["Glorna", "Till she's finished, dear."], ["Norb", "..."], ["Norb", "I've never DONE that."], ["Glorna", "Three o'clock. She's always got the same lane. She always books it for two."]])
	s.done("cn_j_glorna")


## The one person he can't ask.
func _innocent() -> void:
	_again(["Nothing, Mother. I'm going out. To do nothing. Don't look into it.", "She asked if I had my coat. I said \"NO COMMENT.\" It went really well."])


func _kitchen() -> void:
	if G.place != "pudding" or s.now.id != "cn_phone": return
	for n: String in ["Mom", "Zib"]: g.place.drop(n)
	_put("Mom", 13.7, 28.9, 180)


func _phone() -> void:
	await _open()
	await talk([["Mom", "No, hon. This isn't the muffler place. ...No. ...Well, is it more of a rattle?"], ["Norb", "It's twenty to three, Mother. You've got a lane."], ["Mom", "I know, hon, I'll just do this one. They've all got something today."], [null, "ring"], ["Mom", "And then I'll just do THAT one."], ["Norb", "It's been ringing since lunch."], ["Mom", "It's always been ringing, hon. You've had your headphones on."],
		["Norb", "..."], ["Norb", "Give me the phone."], ["Mom", "You don't like the phone, hon."], ["Norb", "I've had twenty years of internet arguments. I can do a phone."], ["Mom", "They're not arguments, hon. They only want somebody to say it'll be all right."], ["Norb", "What if it won't be?"], ["Mom", "Then you say it slower."]])
	var got := await g.play(CandleGames.play("calls"))
	await talk([["Mom", "You've got a lovely phone voice."], ["Norb", "I just said what YOU'D say. It's really tiring. It's all about them."]] if got > 0.6 else [["Mom", "Well! They'll all have something to think about."], ["Norb", "I was accurate."], ["Mom", "You were, hon. We'll work on the other thing."]])
	await talk([["Norb", "That was Kiran's mother. It's her birthday, and he was going to give her a cable."], ["Mom", "It's the thought, hon."], ["Norb", "...It really isn't, though, is it?"], [null, "ring"], ["Mom", "I'd better just..."], ["Norb", "NO. It's covered."], [func() -> void:
		Sound.play("door")
		g.face(_put("Zib", 14.9, 29.6, 300, "hips"), g.place.folk["Mom"])], ["Zib", "HELLO, THIS IS BARB."], ["Mom", "Is that Zib? In my apron?"], ["Zib", "HAVE YOU EATEN?"], ["Norb", "He's got the main ones, Mother. Get your shoes."], ["Mom", "..."], ["Mom", "Are you coming? To bowl?"], ["Norb", "I've had a look at my schedule. I've got nothing on it. I've got nothing on it till I die."]])
	g.lock()
	await g.ui.fade(1.0, 0.8)
	g.loose()
	s.done.call_deferred("cn_rung")


func _alley() -> void:
	if G.place != "pudding" or s.now.id != "cn_lane": return
	for n: String in ["Mom", "Glorna", BOWLING]: g.place.drop(n)
	_put(BOWLING, 70.8, 59.0, 280)


func _lane() -> void:
	await _open()
	var m := BOWLING
	var out := {}
	await talk([[m, "I always book it for two. It's silly. It's the same price."], ["Norb", "..."], [m, "You don't have to play, you know, hon. You can just sit."], ["Norb", "I'm BOWLING, Mother."], [m, "Oh, honey."], [m, "Let me find you some shoes."]])
	var f := CandleGames.play("frame")
	f.o["out"] = out
	await g.play(f)
	await talk([[m, "Was that nice? When you were little, you used to roll it with both hands. And then you'd run after it."], ["Norb", "I'm asking the questions today, Mother."], [m, "Are you? All right, hon."]])
	var i := await pick("cn_ask1", ["\"Do you really LIKE the end piece?\"", "\"What did you do today?\"", "\"Did you know the pins are made of maple?\""])
	if i == 1: await talk([[m, "Me? Oh, the usual. I did your socks."], ["Norb", "And then what?"], [m, "Then I did your father's."], ["Norb", "...Do you really like the end piece?"]])
	elif i == 2: await talk([[m, "Are they really? Isn't that interesting."], ["Norb", "...I'm doing it again."], [m, "Doing what, hon?"], ["Norb", "Nothing. Do you really like the end piece?"]])
	await talk([[m, "The end? Oh, nobody likes the end, hon. It's all crust."], ["Norb", "Then why..."], [m, "Well, somebody's got to have it."], ["Norb", "..."], ["Norb", "ROUND. It's got to be round."], [m, "What has, sweetie?"], ["Norb", "The ball. I'm just saying. Good thing it's round."]])
	f = CandleGames.play("frame")
	f.o.merge({"out": out, "nth": 1}, true)
	await g.play(f)
	i = await pick("cn_ask2", ["\"Where would you go, if you could go anywhere?\"", "\"What did you want to be?\"", "\"Who looks after YOU?\""])
	await talk([[[m, "I've been to other planets, hon. I spend the whole time wondering if I left the porch light on."], ["Norb", "You did. You do it on purpose."], [m, "Well, there you are."]], [[m, "A bowler."], ["Norb", "You ARE a bowler."], [m, "Isn't that lucky? ...And somebody's mother. I wanted that one more. I didn't like to say."]], [[m, "..."], [m, "I've got a very good coat."]]][i])
	f = CandleGames.play("frame2")
	f.o["out"] = out
	await g.play(f)
	var mine := int(out.get("mine", 0))
	await talk([[m, "Thirty. That's not bad, for a Saturday."], ["Norb", "I got %d. It's not a competition." % mine if mine < 30 else "I got thirty. We've drawn. I've never drawn with anybody. I've never been in the ROOM for it."], [m, "I've had a lovely time, hon."], ["Norb", "What would you like, Mother?"], [m, "What, for supper?"], ["Norb", "No. You. If it was YOUR day. If it was all up to you."], [m, "..."], ["Norb", "...I'm not going to say anything. I'm going to wait. I'm going to do it with my MOUTH SHUT."]])
	var got := await g.play(CandleGames.play("quiet"))
	await talk([[m, "There. Isn't that silly? It's not much to ask a genie for."], ["Norb", "No. That's good. That's very clear. Sit down. Something hot. Quiet, with everybody in it."], [m, "You were listening."], ["Norb", "I only said %s." % ("NOTHING. I said nothing. My ears are ringing" if got > 0.99 else "a bit. Some of it got out. I'm new")], [func() -> void: await hum(CandleGames.LAST)], ["Norb", "What's that?"], [m, "What's what, hon?"], ["Norb", "That bit. You were humming. That's the end. I've never heard the end."], [m, "Haven't you? Well, I only do that bit when I've finished."], ["Norb", "And WHY have I never..."], [m, "I've never finished, hon."],
		["Norb", "..."], ["Norb", "I've got to go. It's about a toaster. Come down to the basement. Six o'clock. It's the dryer. It's making a noise."], [m, "What sort of noise?"], ["Norb", "An OFFICIAL one."]])
	g.lock()
	await g.ui.fade(1.0, 0.8)
	g.loose()
	s.done.call_deferred("cn_bowled")


func _party() -> void:
	if G.place != "basement" or s.now.id != "cn_hide": return
	var p := g.place
	_cellar()
	for id: String in ["pizza", "clothes", "cat"]: if p.things.has(id): p.remove(id)
	for q: Array in HERE: _put(q[0], q[1], q[2], q[3])
	if p.things.has("cn_cake"): return
	p.put("cn_cake", 5.5, 7.5, 0, {}, Places.u("cn_cake", "A round cake", "It's round. It hasn't GOT an end.", {"reach": 1.6}))
	for q: Array in [[1.5, 6.0], [9.4, 7.9], [2.4, 9.4]]: p.put("balloons", q[0], q[1], q[0] * 50.0, {}, {"free": true})
	p.put("sign", 4.6, 1.12, 0, {"t": "HAPPY BIRTHDAY, MOTHER", "w": 3.6, "h": 0.5, "y": 1.75, "px": 0.26, "c": "d8527a"}, {"free": true})
	p.put("cn_toaster", 12.45, 1.75, 0, {"up": 0.92}, {"id": "cn_out", "free": true})
	p._mark_paths()


func _arms_down() -> void:
	for q: Array in HERE: g.place.folk[q[0]].pose = "stand"


func _hide() -> void:
	await _open()
	await talk([["Dad", "I've left you the last eight. It was only right."], ["Norb", "I've GOT it. Nobody talk. It's going out of my ear."]])
	await g.play(CandleGames.play("drum2"))
	await talk([["Dad", "..."], ["Dad", "Well, I'll be. That's how it goes."]])
	g.lock()
	g.cam(Vector3(6.0, 0, 5.8), 9.5)
	await g.walk(g.norb, Vector3(6.2, 0, 7.4), 3.4)
	g.norb.turn(deg_to_rad(200))
	g.loose()
	await talk([["Norb", "Why's everybody standing in the light? She'll be down in ten MINUTES!"], ["Sheriff Buckley", "Where do you want us, Norbert?"], ["Norb", "HIDDEN."], ["Wanda", "Sugar, we've hid from you six years running. We know how to hide."], ["Norb", "That was a bingo hall, Wanda. This is a basement. There are SIGHT LINES."]])
	await g.play(CandleGames.play("hide"))
	g.lock()
	Sound.play("clunk")
	Sound.music("")
	await g.ui.fade(0.93, 0.3)
	g.norb.position = Vector3(6.2, 0, 7.4)
	g.norb.turn(deg_to_rad(60), true)
	g.cam(Vector3(6.6, 0, 6.0), 8.5)
	await g.wait(0.8)
	g.loose()
	await talk([["Kiran", "This is what it was like, man."], ["Norb", "What was?"], ["Kiran", "Your party. Every year. All of us in the dark, just like this. And you'd be down here."], ["Norb", "How long did you wait?"], ["Mrs. Hendershot", "Until eleven, dear."], ["Norb", "Every year?"], ["Dot", "The cake was good."], ["Norb", "..."], ["Norb", "What if she doesn't come down?"], ["Dad", "She always comes down, son."],
		[null, "steps"], ["Mom", "Norbert? It's awful dark, hon. You'll hurt your eyes."], ["Mom", "Is it the dryer?"]])
	g.lock()
	var mom := _put("Mom", 9.3, 6.5, 270)
	for q: Array in HERE: g.place.folk[q[0]].pose = "cheer"
	g.ui.fade(0.0, 0.0)
	g.snap_flash()
	Sound.play("cheer")
	await g.wait(0.5)
	g.loose()
	await talk([["Everybody", "SURPRISE!"], ["Mom", "Oh! Oh, my goodness!"], ["Mom", "Oh, isn't this lovely? Whose birthday is it? I don't have a card."], ["Norb", "It's YOURS, Mother."], [_arms_down], ["Mom", "..."], ["Mom", "No, sweetie. It's yours."], ["Norb", "It was yours first."], ["Mom", "..."], ["Mom", "Who told you?"], ["Norb", "A cake."], ["Dad", "Happy birthday, Barb. I'm a little late."], ["Mom", "Oh, you silly things. All of you. Look at you all, you must be STARVING. I'll just get some plates..."], ["Norb", "SIT DOWN, MOTHER."]])
	_arms_down()
	var sit := CandleGames.play("sit")
	sit.o["out"] = {}
	await g.play(sit)
	var ups := int(sit.o.out.get("ups", 0))
	g.lock()
	mom.position = Vector3(7.0, 0, 6.6)
	mom.turn(deg_to_rad(300), true)
	mom.pose = "sit"
	if not g.place.things.has("cn_chair"): g.place.put("chair", 7.0, 6.6, 300, {}, {"id": "cn_chair", "free": true})
	g.loose()
	await talk([["Mom", "I sat down." if ups == 0 else "I nearly sat down the whole time." if ups < 3 else "I've never sat down so many times."], ["Mrs. Hendershot", "Forty one minutes. I've put it in pen."], ["Wanda", "Here you go, Barb. It's hot. You didn't make it."], ["Mom", "Oh, that IS nice."], ["Wanda", "And there's cake. It's round."], ["Mom", "I'll have the... where's the end?"], ["Norb", "There ISN'T one. It's a circle. It's all middle. I did the geometry."], ["Mom", "..."], ["Mom", "Then I'll have a little of the middle."],
		["Dad", "There's this, as well. It was wrapped. It was in a blanket."], ["Mom", "Oh, you FOUND it. I didn't like to say I'd kept it."], ["Dad", "I got the solder, Barb."], ["Dad", "Push it down."], [null, "clunk"]])
	g.lock()
	g.hush()
	if not g.robot:
		g.cam(Vector3(7.4, 0, 6.2), 6.5)
		for q: Array in HERE: g.place.folk[q[0]].turn(atan2(mom.position.x - g.place.folk[q[0]].position.x, mom.position.z - g.place.folk[q[0]].position.z), false)
		Sound.music("cn_tune")
		await g.wait(11.5)
	g.loose()
	await talk([["Mom", "..."], ["Mom", "That's how it goes."], ["Norb", "It's got an END, Mother. I put it in."], ["Mom", "Yes. I heard."], ["Glorna", "I'm off, dear. I'm gone. Somebody hold my wig."], [null, "pop"], ["Norb", "There's toast, as well."]])
	g.lock()
	await g.ui.fade(1.0, 1.2)
	g.cam_back()
	g.loose()
	s.done.call_deferred("cn_sat")


func _yard() -> void:
	if G.place != "pudding" or s.now.id != "cn_step": return
	var p := g.place
	for id: String in ["momcar"]: if p.things.has(id): p.remove(id)
	for n: String in ["Mom", "Dad"]: p.drop(n)
	_put("Mom", 20.8, 31.9, 90, "sit")
	if not p.things.has("cn_one"): p.put("cn_step", 20.75, 31.3, 0, {}, {"id": "cn_one", "free": true})


func _light(on: bool) -> void:
	g.place.remove("cn_one")
	g.place.put("cn_step", 20.75, 31.3, 0, {"lit": 1} if on else {}, {"id": "cn_one", "free": true})


## The back door, kept shut while they're sat next to it. It'd swing out across him.
func _back_door(shut: bool) -> void:
	for dd: Dictionary in g.place.doors:
		if dd.edge != Vector3i(20, 31, 1): continue
		dd.lock = "Not yet. We're sitting." if shut else ""
		if shut: dd.open = 0.0


func _step() -> void:
	g.lock()
	_back_door(true)
	g.norb.position = Vector3(20.8, 0, 30.7)
	g.norb.turn(deg_to_rad(90), true)
	g.norb.pose = "sit"
	g.cam(Vector3(21.0, 0, 31.2), 6.0)
	Sound.music("cn_tune")
	g.ui.fade(0.0, 1.6)
	await g.wait(1.6) # locked till the end, or he gets up
	await talk([["Mom", "They've all gone. Dale walked into the gate."], ["Norb", "Did he say sorry to it?"], ["Mom", "He did. He's a good boy."], ["Mom", "..."], ["Mom", "I always do it out here. It doesn't set the smoke alarm off."], ["Norb", "I brought one. It's from the Tupperware. It's been lit already."], ["Mom", "They all have, hon. You can light a thing more than once."],
		["Norb", "Mrs. Hendershot says you look at my window."], ["Mom", "She never."], ["Norb", "What did you wish for? All those times?"], ["Mom", "You're not supposed to say, hon."], ["Norb", "There's a STATUTE of LIMITATIONS, Mother."], ["Mom", "..."], ["Mom", "I only ever had the one."], ["Mom", "I wished you'd come up the stairs."], ["Norb", "..."], ["Mom", "Same one, every year. I thought, it'll come in. It's only slow."]])
	var i := await pick("cn_stairs", ["\"I was only downstairs.\"", "\"I'm up now.\"", "\"I'm sorry, Mom.\""])
	await talk([[["Mom", "I know you were. I could hear you typing. It was a great comfort."]], [["Mom", "You are. Look at you. You've even got your outdoor face on."]], [["Mom", "Don't you dare. I had you right under my floor for thirty years. Most people's go to Cleveland."]]][i])
	await talk([["Norb", "You can have it back. The day. I've had a really good go of it."], ["Mom", "I don't want it back, sweetie. I GAVE it."], ["Norb", "Then we'll share. JOINT CUSTODY. I'll have the mornings."], ["Mom", "You're never up in the mornings."], ["Norb", "...You have the mornings."], ["Mom", "Two cakes?"], ["Norb", "Two cakes. Both round."], ["Mom", "Go on, then. You light it."],
		[func() -> void:
			Sound.play("flutter", -6.0)
			_light(true)], ["Norb", "What do I wish for? I've got a list. It's laminated."], ["Mom", "You don't tell me. That's how it works."], ["Norb", "On three."], ["Mom", "One. Two."], ["Norb", "..."]])
	g.hush()
	Sound.play("whoosh", -6.0)
	_light(false)
	await g.wait(1.6)
	await talk([["Mom", "Did you do one?"], ["Norb", "Yeah."], ["Mom", "Was it aliens?"], ["Norb", "..."], ["Norb", "No."], ["Mom", "Shall we go in, hon?"], ["Norb", "In a minute."], ["Mom", "..."], ["Mom", "All right."]])
	await g.wait(1.5)
	await g.ui.fade(1.0, 1.6)
	if not g.robot: await g.ui.title("MANY HAPPY RETURNS", "11:26 PM. Two of them.", 3.6)
	g.norb.pose = "stand"
	_back_door(false)
	g.cam_back()
	g.loose()
	s.done.call_deferred("cn_wished")


func _steps() -> Array:
	var base := {"aside": true, "no_cases": true}
	var l := [
		{"id": "cn_bench", "place": "basement", "spot": Vector3(11.4, 0, 3.4), "turn": 40.0, "hour": 21.5, "title": ["THE BASEMENT.", "With Its Insides Out"], "goal": HUNT[0][1], "sub": HUNT[0][2], "goals": HUNT, "need": ["cn_told", "cn_found", "cn_tubbed", "cn_set"], "at": func() -> String: return _next(HUNT), "cast": _cellar, "run": _bench_run,
			"on": {"cn_blanket": _blanket, "cn_tub": _tub, "@Dad": _dad}, "after": func() -> void: await g.ui.fade(1.0, 0.7)},
		{"id": "cn_town", "place": "pudding", "spot": "porch", "turn": 0.0, "hour": 9.0, "title": ["THE NEXT DAY. 9 AM.", "What Does She Like?"], "goal": JOBS[0][1], "sub": JOBS[0][2], "goals": JOBS, "need": ["cn_j_wanda", "cn_j_dale", "cn_j_ida", "cn_j_glorna"], "at": func() -> String: return _next(JOBS), "cast": _town, "run": _town_run,
			"on": {"@Wanda": _wanda, "@Sheriff Buckley": _sheriff, "@Mrs. Hendershot": _ida, "@Glorna": _glorna, "@Mom": _innocent}, "after": func() -> void: await g.ui.fade(1.0, 0.7)},
		{"id": "cn_phone", "place": "pudding", "spot": Vector3(12.6, 0, 29.8), "turn": 140.0, "hour": 14.7, "title": ["2:40 PM.", "She's Got A Lane"], "goal": "", "sub": "", "need": ["cn_rung"], "cast": _kitchen, "run": _phone},
		{"id": "cn_lane", "place": "pudding", "spot": "bowl", "turn": 80.0, "hour": 15.0, "title": ["PUDDING LANES. 3 PM.", "Booked For Two"], "goal": "", "sub": "", "need": ["cn_bowled"], "cast": _alley, "run": _lane},
		{"id": "cn_hide", "place": "basement", "spot": Vector3(11.4, 0, 3.4), "turn": 40.0, "hour": 17.8, "title": ["THE BASEMENT. TEN TO SIX.", "Everybody Downstairs"], "goal": "", "sub": "", "need": ["cn_sat"], "cast": _party, "run": _hide},
		{"id": "cn_step", "place": "pudding", "spot": Vector3(20.8, 0, 30.55), "turn": 90.0, "hour": 23.37, "title": ["THE BACK STEP. 11:22 PM.", "One Candle"], "goal": "", "sub": "", "need": ["cn_wished"], "cast": _yard, "run": _step, "after": func() -> void:
			G.flags["resume_spot"] = "kitchen"
			s.come_back()}]
	for q: Dictionary in l: q.merge(base)
	return l


static func robot(g_: Game) -> void:
	var st := g_.story
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	G.flags["party"] = true
	await g_.go("pudding", "kitchen")
	st.people("pudding")
	if not g_.place.things.has("cn_toaster"): push_error("ROBOT FAILED: there's no toaster in the kitchen")
	if not g_.place.things.has("cake"): push_error("ROBOT FAILED: there's no cake to look at")
	if not Medals.earned("cn_happy") or Medals.earned("cn_sit"): push_error("ROBOT FAILED: the wrong medals for Mom")
	await use(st, "cn_toaster")
	for q: Array in chat(st, "Mom"): await q[1].call()
	for who: String in ["Wanda", "Sheriff Buckley", "Mrs. Hendershot", "Dad", "Kiran"]:
		if not _has(who) or not await _told(st, who) or _has(who): push_error("ROBOT FAILED: %s has nothing to say about it" % who)
	for i in 40: # whoever turns up, and wherever they'd like to be, it can be done
		var m := CandleGames.play("hide")
		m.begin()
		if m.who.size() < 5 or m.best.size() != m.who.size(): push_error("ROBOT FAILED: nobody to hide")
		for k in m.who.size():
			m.who[k][2] = m.best[k]
			if m.wrong(m.who[k]) != "": push_error("ROBOT FAILED: %s can't be hidden" % m.who[k][0])
		m.free()

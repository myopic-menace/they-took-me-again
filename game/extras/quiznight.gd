class_name QuizNight
extends RefCounted
## Quiz night at the Loyal Order of the Otter: four rounds out of seven, five tables, and a last question to put it all on.
## It runs from the case "quiznight", once ConCon's done. Afterwards Kiran's van (bigdays.gd) goes there.
## The rounds are in quiznight_games.gd and what's on the cards is in quiznight_facts.gd.
## Extras.box("quiznight"): open, n (nights), wins, run, best, tens (rounds he's had ten in), used (round -> the cards that have been out).

const ASIDES := ["tr"]
const ROOM := "tr_lodge"
const NAMES := {"Gordy": "ffd86a", "Agnes": "c8b8f0"}
const LOOKS := {
	"Gordy": {"skin": "d8a080", "hair": "5a4030", "hair_style": "ring", "beard": "tache", "top": "a83a6a", "print": "ffd86a", "tie": "ffd86a", "legs": "2a2430", "hat": "tr_fez", "belly": 0.9},
	"Agnes": {"skin": "ecd0c0", "hair": "f0eee8", "hair_style": "curlers", "dress": "6a5a9a", "pat": 4, "coat": "8a7ab8", "glasses": "3a3a44", "tall": 0.82}}
const PLACES := {ROOM: {"door": "door", "zoom": 10.5, "clock": "THURSDAY. IT'S ALWAYS THURSDAY", "notes": [[11.5, 14, "The door"], [11.5, 3, "The stage"], [11.5, 10, "Our table"]]}}
const MEDALS := {"tr_win": ["Know It All", "All of it. I KNOW it. I've always said so.", "Win a quiz night at the Otter Lodge."], "tr_tens": ["Straight Tens", "Every kind of question there IS.", "Get ten out of ten in every kind of round at quiz night."]}
const HATS := [["tr_fez", "The Order's Fez", "It's got a tassel. I've got to remember not to look around QUICKLY.", "won"]]
const CASES := [
	{"id": "quiznight", "from": 2, "needs": ["concon"], "sticker": "idea", "post": ["TABLE ONE WINS QUIZ AGAIN", "Eleventh year running", "Nobody at the Otter Lodge knows who writes the questions. \"There's an envelope under the door, every Thursday,\" said the quizmaster. \"I just do the voice.\""], "title": "Quiz Night", "lead": "One table's won quiz night for ELEVEN YEARS. And nobody knows who writes the questions. They come in an ENVELOPE.",
		"stops": [
			{"at": "@Ms. Quill", "place": "pudding", "hint": "Ms. Quill wants a word. She's at the library, on Maple Street. She'll want it QUIETLY.", "talk": [["Ms. Quill", "Mr. Plunkett. How much do you know?"], ["Norb", "EVERYTHING. What's happened?"], ["Ms. Quill", "It's quiz night at the Otter Lodge, and my partner has the flu. I need a second chair."], ["Norb", "Why ME?"], ["Ms. Quill", "You've borrowed four hundred books."], ["Norb", "I've never FINISHED one."], ["Ms. Quill", "No. But you've started all of them."]], "story": "tr_in"}],
		"at": "@Mom", "place": "pudding", "hint": "I've got to talk to Mom. She might have heard something. She hears EVERYTHING.", "talk": [["Mom", "How was the quiz, honey?"], ["Norb", "Somebody's been writing down what I SAY, Mother. For ELEVEN YEARS."], ["Mom", "Mm hm."]],
		"q": ["It's Agnes. She's had the answers all along", "It's Gordy. He does the VOICE", "It's... YOU. You write them"], "right": 2,
		"wrong": ["Agnes came to my baby shower, honey. She knitted you that hat.", "Gordy can't spell \"quiz\". He called to ask me.", ""],
		"after": [["Mom", "Well. Somebody had to. Old Mr. Abbott gave it up, and they needed a hand."], ["Norb", "ELEVEN YEARS?"], ["Mom", "You come up for your supper, and you tell me things. And I think, now, is that right? So I go to the library and I look it up."], ["Norb", "...And WAS it?"], ["Mom", "About half, honey."], ["Norb", "You only ever say \"mm hm\". I thought you weren't LISTENING."], ["Mom", "I was writing."]],
		"truth": "Mom writes the quiz. For eleven years she's been writing down what I say at dinner, and going to check.", "end": "There's a shoebox on top of the fridge, with every card in it. The very first one says: \"N. says nobody listens to him.\" She's put FALSE."},
]
## The other tables: who's at them, how good they are, and which round they're best at.
const TABLES := [
	["Table One", ["Agnes"], 0.69, "order"],
	["The Quiz Pro Quos", ["Reginald"], 0.62, "know"],
	["Les Quizerables", ["Hank", "Barb"], 0.5, "look"],
	["Two Kyles, One Pencil", ["Kyle", "Other Kyle"], 0.4, "odd"]]
const US := "Norb, And A Friend"
## Who can have the second chair: what they're like, what they know, and what they say: when he picks them, when they're sure, when they're not.
const MATES := {
	"Ms. Quill": ["Ms. Quill. Words, places, history", ["words", "places", "history", "order"], "Do sit up, Mr. Plunkett.", "It's %s. Shh.", "I'd have to look it up. Perhaps %s?"],
	"Regular Steve": ["Steve. Space, animals, numbers", ["space", "animals", "numbers"], "I HAVE STUDIED YOUR PLANET. OUR PLANET.", "IT IS %s. I HAVE BEEN.", "I WILL SAY %s. IT IS A HUMAN GUESS."],
	"Linda": ["Linda. Food, and what's odd", ["food", "odd", "things"], "I brought soup, sweetheart. For between rounds.", "%s, sweetheart.", "Ooh. %s? Have some soup."],
	"Kiran": ["Kiran. Movies, music, pictures", ["shows", "look", "things"], "Do I get a pencil? Cool. I got a pencil.", "Oh, that's %s. Easy.", "Like, %s? I don't know, man."],
	"Trent": ["Trent. He knows what YOU'D say", ["norb", "town"], "I'm only here to watch you lose, Norm. From up close.", "%s. Obviously.", "%s. I'm never wrong. I'm sometimes early."]}
const SEATS := [[5.4, 5.8], [5.4, 10.2], [17.6, 5.8], [17.6, 10.2]]
const BETS := [0, 2, 5, 10]

static var _on := false

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("quiznight")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return num("wins") > 0 if id == "tr_win" else id == "tr_tens" and box().get("tens", []).size() >= QuizGames.KINDS.size() - 1
static func steps(st: Story) -> Array: return QuizNight.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)
func ask(l: Array) -> int: return await BigDays.new(s).ask(l)


# ================================================================ the cards

## The cases he's closed, as questions. Nothing he hasn't found out for himself.
static func local() -> Array:
	var out: Array = []
	for id: String in G.cases:
		if int(G.cases[id]) != -1: continue
		var c := Cases.find(id)
		if not c.has("q") or not c.has("right") or c.q.size() < 3 or c.q.any(func(w: Variant) -> bool: return not w is String or w.length() > 44): continue
		var l: Array = ["town", "\"%s.\" What did I find out?" % c.title, c.q[c.right]]
		for i in c.q.size(): if i != c.right: l.append(c.q[i])
		out.append(l)
	return out


static func all(kind: String) -> Array:
	match kind:
		"norb": return QuizFacts.NORB
		"near": return QuizFacts.NEAR
		"order": return QuizFacts.ORDER
		"odd": return QuizFacts.ODD
		"know": return QuizFacts.KNOW
		"last": return QuizFacts.LAST
		"town": return local()
	return SwapMeet.ITEMS.keys().map(func(k: String) -> Array: return [k])


## What there is to ask, by name, so that a card's still the same card in the next version.
static func tag(kind: String, q: Array) -> String: return "|".join(q[1]) if kind == "order" else String(q[1]) if kind in ["know", "last", "town"] else String(q[0])


## Fresh cards first. When they've all been out, they're shuffled and it starts again.
static func deal(kind: String) -> Array:
	var n: int = QuizGames.KINDS[kind][1]
	if not box().get("used") is Dictionary: box()["used"] = {}
	var used: Array = box().used.get(kind, [])
	var pile := all(kind).filter(func(q: Array) -> bool: return tag(kind, q) not in used)
	pile.shuffle()
	if pile.size() < n:
		var rest := all(kind).filter(func(q: Array) -> bool: return tag(kind, q) in used)
		rest.shuffle()
		pile += rest
		used = []
	var out := pile.slice(0, n)
	if kind == "norb": # never all one way
		var yes := out.filter(func(q: Array) -> bool: return q[1]).size()
		for want: bool in [true, false]:
			while (yes if want else out.size() - yes) < 3:
				var more := all(kind).filter(func(q: Array) -> bool: return q[1] == want and q not in out)
				var at := range(out.size()).filter(func(i: int) -> bool: return out[i][1] != want)
				out[at[0]] = more.pick_random()
				yes += 1 if want else -1
		out.shuffle()
	box().used[kind] = used + out.map(func(q: Array) -> String: return tag(kind, q))
	if kind == "look": # three more to choose from
		out = out.map(func(q: Array) -> Array:
			var l := SwapMeet.ITEMS.keys().filter(func(k: String) -> bool: return k != q[0])
			l.shuffle()
			return [q[0]] + l.slice(0, 3))
	return out


static func round_(kind: String, more := {}) -> Mini:
	more["q"] = deal(kind)
	return QuizGames.play(kind, more)


## Which four tonight.
static func programme(first: bool) -> Array:
	var l: Array = QuizGames.KINDS.keys().filter(func(k: String) -> bool: return k != "last" and (k != "town" or local().size() >= 5))
	l.shuffle()
	if first:
		l.erase("norb")
		l.insert(1, "norb")
	return l.slice(0, 4)


## How good a table is tonight. They get a little better each time he wins.
static func skill(i: int) -> float:
	return clampf(TABLES[i][2] * Settings.by(0.78, 1.0) + mini(num("wins"), 6) * 0.012, 0.1, 0.9)


static func theirs(i: int, kind: String) -> int:
	var p := skill(i) + (0.08 if TABLES[i][3] == kind else 0.0)
	var n := 0
	for j in 10: n += 1 if randf() < p else 0
	return n


# ================================================================ the lodge

static func place(key: String, p: Place) -> void:
	if key != ROOM: return
	p.size_up(ROOM, 23, 19, Color("33383a"), 7)
	p.tune = "cozy"
	p.house("tr", 3, 2, 17, 13, {"c": "7a5a42", "p": 1, "rc": "4a3a34", "roof": "flat"})
	p.room("tr", "The Loyal Order of the Otter", 3, 2, 17, 13, Color("7a4a34"), 1, Color("3a5a50"), 0)
	p.door(11, 15, 0, {"id": "tr_door", "name": "The door", "c": "5a3a2a"})
	p.spots = {"door": Vector3(11.5, 0, 13.4), "table": Vector3(11.5, 0, 11.6)}
	p.put("tr_stage", 11.5, 3.2, 0, {}, {})
	p.put("tr_env", 9.4, 4.4, 0, {}, u("tr_env", "The envelope", "", {"reach": 2.0}))
	p.put("tr_score", 15.6, 2.5, 0, {}, u("tr_score", "The scoreboard", "", {"reach": 2.0}))
	p.put("tr_otter", 4.4, 3.4, 30, {}, u("tr_otter", "The Otter", "He's stuffed. He's wearing the big hat. That means he's in CHARGE."))
	p.put("trophies", 7.0, 2.6, 0, {}, u("tr_cups", "The trophy shelf", "\"QUIZ NIGHT. TABLE ONE.\" \"QUIZ NIGHT. TABLE ONE.\" There's one from 1988. It's for EATING."))
	p.put("jukebox", 19.1, 3.6, 270, {}, u("tr_juke", "The jukebox", "It's all accordion. I've put a dollar in. I've made a MISTAKE."))
	p.put("tr_wall", 3.2, 8.0, 90, {}, u("tr_wall", "Past Grand Otters", "Forty of them. They've all got the fez on. They've all got the same LOOK. It's the fez."))
	for i in 4: p.put("tr_table", SEATS[i][0], SEATS[i][1], 0, {"n": i + 1, "c": ["6a5a9a", "8a2a3a", "c87a2a", "4a7a5a"][i]}, {})
	p.put("tr_table", 11.5, 9.6, 0, {"n": 5, "c": "3a6ac8"}, u("tr_sit", "Our table", "", {"reach": 2.2}))
	for q: Array in [[7.0, 7.0], [16.0, 7.0], [11.5, 11.0]]: p.put("tube", q[0], q[1], 0, {"lc": "ffd8a0", "e": 0.95, "r": 8.0}, {"free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("tr_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var wood := Color("6a4028"); var dark := Color("241c1e"); var gold := Color("e8b840"); var red := Color("8a2a3a"); var card := Color("f0e8d4"); var fur := Color("7a5238")
	match kind:
		"tr_stage":
			m.size = v.call(6.4, 1.0, 1.7)
			m.box(v.call(0, 0.16, 0), v.call(6.4, 0.32, 1.7), wood, 1).box(v.call(0, 0.33, 0.82), v.call(6.4, 0.05, 0.06), gold)
			for i in 12: m.soft(v.call(-3.0 + i * 0.545, 1.5, -0.72), v.call(0.5, 2.5, 0.2), 0.09, red if i % 2 else red.darkened(0.16))
			m.box(v.call(0, 2.8, -0.6), v.call(6.4, 0.3, 0.3), gold.darkened(0.25)).box(v.call(0, 2.3, -0.56), v.call(3.4, 0.66, 0.05), dark).say(v.call(0, 2.3, -0.52), z0, "QUIZ NIGHT", 0.5, Color("ffe08a"), "title")
			for i in 15: m.ball(v.call(-2.9 + i * 0.414, 0.36, 0.84), v.call(0.05, 0.05, 0.05), Color("ffe8a0"), 0, 1.4)
			m.bar(v.call(0.9, 0.32, 0.3), v.call(0.9, 1.6, 0.3), 0.025, dark).ball(v.call(0.9, 1.66, 0.33), v.call(0.07, 0.08, 0.07), Color("8a929a"))
		"tr_env":
			m.size = v.call(0.9, 1.0, 0.6)
			m.cyl(v.call(0, 0, 0), 0.3, 0.3, 0.05, dark, 0, 0, 14).bar(z0, v.call(0, 0.94, 0), 0.05, wood).box(v.call(0, 0.96, 0), v.call(0.9, 0.05, 0.6), wood, 1)
			m.box(v.call(-0.08, 1.0, 0.02), v.call(0.46, 0.02, 0.32), card).box(v.call(-0.08, 1.012, -0.04), v.call(0.34, 0.01, 0.02), Color("a89878")).ball(v.call(-0.08, 1.014, 0.05), v.call(0.05, 0.012, 0.05), Color("c83a3a"))
			for i in 4: m.box(v.call(0.26, 0.995 + i * 0.012, 0.0 + i * 0.012), v.call(0.2, 0.01, 0.13), card.darkened(i * 0.04))
		"tr_score":
			m.size = v.call(2.2, 2.2, 0.3)
			for x: float in [-0.9, 0.9]: m.box(v.call(x, 1.05, -0.05), v.call(0.08, 2.1, 0.08), wood)
			m.box(v.call(0, 1.4, 0.02), v.call(2.2, 1.5, 0.06), Color("1e3a2e")).box(v.call(0, 2.17, 0.03), v.call(2.3, 0.07, 0.1), wood).box(v.call(0, 0.64, 0.05), v.call(2.3, 0.07, 0.14), wood)
			for i in 5: m.box(v.call(-0.3, 1.94 - i * 0.26, 0.055), v.call(1.2 - (i * 3 % 4) * 0.12, 0.06, 0.01), Color("e8ece4") if i < 4 else Color("ffd86a")).box(v.call(0.8, 1.94 - i * 0.26, 0.055), v.call(0.22, 0.1, 0.01), Color("e8ece4") if i < 4 else Color("ffd86a"))
		"tr_otter":
			m.size = v.call(1.0, 2.0, 1.0)
			m.cyl(z0, 0.55, 0.5, 0.5, wood, 0, 0, 16).box(v.call(0, 0.26, 0.5), v.call(0.6, 0.18, 0.05), gold).say(v.call(0, 0.26, 0.53), z0, "THE OTTER", 0.1, dark, "title")
			m.ball(v.call(0, 0.98, 0), v.call(0.27, 0.52, 0.25), fur).ball(v.call(0, 0.96, 0.1), v.call(0.18, 0.42, 0.18), Color("c8a07a")).ball(v.call(0, 1.52, 0.03), v.call(0.22, 0.2, 0.22), fur).ball(v.call(0, 1.46, 0.2), v.call(0.12, 0.09, 0.09), Color("dcc0a0")).ball(v.call(0, 1.5, 0.28), v.call(0.045, 0.035, 0.03), dark)
			for x: float in [-1.0, 1.0]:
				m.ball(v.call(x * 0.09, 1.57, 0.21), v.call(0.03, 0.035, 0.03), dark).ball(v.call(x * 0.19, 1.66, 0), v.call(0.06, 0.06, 0.04), fur)
				m.bar(v.call(x * 0.22, 1.2, 0.05), v.call(x * 0.07, 1.02, 0.28), 0.07, fur).bar(v.call(x * 0.05, 1.45, 0.27), v.call(x * 0.26, 1.42, 0.24), 0.008, card)
				m.ball(v.call(x * 0.16, 0.54, 0.16), v.call(0.11, 0.06, 0.17), fur)
			m.ball(v.call(0, 1.02, 0.32), v.call(0.13, 0.05, 0.13), Color("d8c8b8")).cyl(v.call(0, 1.68, 0.02), 0.19, 0.15, 0.26, red, 0, 0, 16).bar(v.call(0, 1.95, 0.02), v.call(0.18, 1.8, 0.06), 0.015, gold).ball(v.call(0.19, 1.76, 0.06), v.call(0.03, 0.06, 0.03), gold)
		"tr_wall":
			m.size = v.call(4.2, 0.4, 0.2)
			m.say(v.call(0, 2.34, 0.04), z0, "GRAND OTTERS", 0.26, Color("ffe08a"), "title")
			for i in 10:
				var x := -1.76 + (i % 5) * 0.88
				var y := 1.86 - (i / 5) * 0.72
				var skin: Color = [Color("e8c4ac"), Color("8a5c40"), Color("d8a080"), Color("c89070"), Color("5a3c2c")][i * 3 % 5]
				m.box(v.call(x, y, 0.02), v.call(0.62, 0.62, 0.05), gold.darkened(0.2)).box(v.call(x, y, 0.045), v.call(0.52, 0.52, 0.03), Color("3a4a52")).ball(v.call(x, y - 0.04, 0.07), v.call(0.12, 0.14, 0.03), skin).ball(v.call(x, y - 0.24, 0.06), v.call(0.2, 0.1, 0.02), dark).box(v.call(x, y + 0.13, 0.08), v.call(0.17, 0.13, 0.03), red)
		"tr_table":
			m.size = v.call(1.7, 0.9, 1.7)
			m.cyl(z0, 0.4, 0.36, 0.06, dark, 0, 0, 16).cyl(v.call(0, 0.06, 0), 0.07, 0.07, 0.68, dark).cyl(v.call(0, 0.74, 0), 0.85, 0.85, 0.06, wood, 1, 0, 24).cyl(v.call(0, 0.8, 0), 0.7, 0.7, 0.012, Color(o.get("c", "8a2a3a")), 0, 0, 24)
			for x: float in [-0.3, 0.32]: m.box(v.call(x, 0.822, 0.3), v.call(0.26, 0.01, 0.34), card).bar(v.call(x + 0.17, 0.83, 0.2), v.call(x + 0.2, 0.83, 0.42), 0.012, gold)
			m.box(v.call(0, 0.95, -0.12), v.call(0.26, 0.26, 0.03), card).say(v.call(0, 0.95, -0.1), z0, str(int(o.get("n", 1))), 0.2, dark, "title")
			m.cyl(v.call(-0.42, 0.81, -0.2), 0.07, 0.08, 0.17, Color("c88a3a"), 0, 0, 12).cyl(v.call(-0.42, 0.96, -0.2), 0.08, 0.08, 0.03, Color("f8f0e0"), 0, 0, 12).cyl(v.call(0.44, 0.812, -0.16), 0.15, 0.17, 0.05, Color("b8c0c8"), 0, 0, 14)
			for i in 7: m.ball(v.call(0.44 + sin(i * 2.4) * 0.08, 0.87, -0.16 + cos(i * 2.4) * 0.08), v.call(0.035, 0.03, 0.035), Color("d8a860"))
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "tr_fez": return false
	var gold := Color("ffd040")
	m.cyl(Vector3(0, y - 0.01, 0), 0.15, 0.115, 0.2, Color("a02838"), 0, 0, 18).ball(Vector3(0, y + 0.07, 0.14), Vector3(0.05, 0.05, 0.015), gold).cyl(Vector3(0, y + 0.19, 0), 0.02, 0.02, 0.015, gold, 0, 0, 8).bar(Vector3(0, y + 0.2, 0), Vector3(0.14, y + 0.17, 0.03), 0.012, gold).bar(Vector3(0.14, y + 0.17, 0.03), Vector3(0.16, y + 0.04, 0.04), 0.012, gold).ball(Vector3(0.16, y + 0.02, 0.04), Vector3(0.025, 0.05, 0.025), gold)
	return true


static func people(p: Place) -> void:
	if p.key != ROOM: return
	for n: String in p.folk.keys(): p.drop(n)
	p.person("Gordy", 12.8, 5.4, 0)
	for i in 4:
		var who: Array = TABLES[i][1]
		for j in who.size(): p.person(who[j], SEATS[i][0] + (0.0 if who.size() == 1 else -1.15 + j * 2.3), SEATS[i][1] - (1.15 if who.size() == 1 else 0.1), 0 if who.size() == 1 else 75 - j * 150)
	if G.step_id.begins_with("tr_"): p.person("Ms. Quill", 12.9, 9.7, 290)


static func verb(id: String) -> String: return {"tr_door": "Ride home", "tr_sit": "Sit down", "tr_env": "Look in it"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	if id not in ["tr_door", "tr_sit", "tr_env", "tr_score"]: return false
	var c := QuizNight.new(st)
	var free := not G.step_id.begins_with("tr_")
	match id:
		"tr_door":
			if free: await st._travel("pudding", "circuit")
			else: c.g.bark("I'm not walking out on a QUIZ. That's what they'd WANT.")
		"tr_sit":
			if free: await c.sit()
			else: c.g.bark("I'll get the lay of the LAND first. Who's this Gordy?")
		"tr_env": c.g.bark("It's got my name in it. It doesn't SAY so. I can tell. I've LOOKED." if free else "They've put a STICKER on it. That's a seal. That's a cherry. It's a cherry seal.")
		"tr_score": c.g.bark("It says: nights, %d. Won, %d. Best score, %d. I've asked for it in GOLD." % [num("n"), num("wins"), num("best")] if num("n") > 0 else "\"TABLE ONE.\" \"TABLE ONE.\" \"TABLE ONE.\" It's worn a GROOVE.")
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != ROOM or G.step_id.begins_with("tr_"): return false
	var c := QuizNight.new(st)
	var n := num("n")
	match who:
		"Gordy":
			await c.talk([["Gordy", ["It's THURSDAY, it's the OTTER, and it's NORB!", "There's an envelope. There's ALWAYS an envelope.", "Grab a chair, friend. Watch the otter."][n % 3]]])
			await c.sit()
		"Agnes": await c.talk([[["Agnes", "I don't know much, dear. I've just been around for most of it."]], [["Norb", "How do you know about the moon?"], ["Agnes", "I had a very good seat, dear. It was on the television."]], [["Agnes", "Don't rush. I never do. The clock's only a clock."]], [["Agnes", "I knew your grandmother. She was wrong about things too. It was lovely."]]][n % 4])
		"Reginald": await c.talk([["Reginald", ["One doesn't GUESS, Norbert. One recalls.", "I came in second in 1994. It was in the program."][n % 2]]])
		"Hank", "Barb": await c.talk([[["Barb", "We do it for the nuts."], ["Hank", "They're free. All of them."]], [["Hank", "I put \"Belgium\" for all of them. One day it'll BE Belgium."]]][n % 2])
		"Kyle", "Other Kyle": await c.talk([["Kyle", "We've got one pencil."], ["Other Kyle", "It's my turn."]])
		_: return false
	return true


# ================================================================ the night

func sit() -> void:
	if _on: return
	var who: Array = MATES.keys()
	var i := await ask(who.map(func(w: String) -> String: return MATES[w][0]) + ["Not tonight"])
	if i < 0 or i >= who.size(): return
	await talk([[who[i], MATES[who[i]][2]]])
	await night(who[i])


## Four rounds, then the last question. True if he won it.
func night(mate: String, first := false) -> bool:
	_on = true
	g.lock()
	var now: Array = [0, 0, 0, 0]
	var mine := 0
	var tens := 0
	var kinds := programme(first)
	for r in 4:
		var kind: String = kinds[r]
		var k: float = await g.play(round_(kind, {"mate": mate}))
		var pts := roundi(k * 10.0)
		if pts >= 10:
			tens += 1
			var had: Array = box().get("tens", [])
			if kind not in had: had.append(kind)
			box()["tens"] = had
		var was := now.duplicate()
		for i in 4: now[i] += theirs(i, kind)
		var rows: Array = range(4).map(func(i: int) -> Array: return [TABLES[i][0], was[i], now[i], false])
		rows.append([US, mine, mine + pts, true])
		mine += pts
		if first and kind == "norb": await talk([["Norb", "The deer. The one about the DEER. I said that. I said that on a WEDNESDAY."], ["Ms. Quill", "You do say things quite loudly, Mr. Plunkett."], ["Norb", "Not THAT one. I said that one with my mouth FULL."]])
		var next: String = "Next: %s" % QuizGames.KINDS[kinds[r + 1]][0] if r < 3 else ""
		await g.play(QuizGames.Board.new({"title": "AFTER ROUND %d" % (r + 1), "rows": rows, "foot": next}))
	# the last one
	var rows: Array = range(4).map(func(i: int) -> Array: return [TABLES[i][0], now[i], now[i], false]) + [[US, mine, mine, true]]
	var bets: Array = BETS.filter(func(b: int) -> bool: return b <= maxi(mine, 0))
	var bet := roundi((await g.play(QuizGames.Board.new({"title": "THE LAST QUESTION. HOW SURE ARE YOU?", "rows": rows, "bets": bets}))) * 10.0)
	if bet not in bets: bet = bets[-1]
	var q := deal("last")
	var good: float = await g.play(QuizGames.play("last", {"q": q, "bet": bet, "mate": mate}))
	var was := now.duplicate()
	for i in 4: now[i] = maxi(now[i] + (5 if randf() < skill(i) * 0.8 else -5), 0)
	var end := mine + (bet if good > 0.0 or bet == 0 else -bet)
	rows = range(4).map(func(i: int) -> Array: return [TABLES[i][0], was[i], now[i], false]) + [[US, mine, end, true]]
	var top: int = now.max()
	var won := end >= top
	await g.play(QuizGames.Board.new({"title": "AND THE WINNER IS", "rows": rows, "foot": US.to_upper() + "!" if won and end > top else "A TIE! Agnes says he can have it." if won else "%s. By %d." % [TABLES[now.find(top)][0], top - end]}))
	var b := box()
	b["n"] = num("n") + 1
	var best := num("best")
	b["best"] = maxi(best, end)
	Flyer.tell("quiz", {"won": true, "who": mate if won else "", "n": end, "tens": tens})
	b["run"] = num("run") + 1 if won else 0
	Sound.play("cheer" if won else "groan")
	if won:
		b["wins"] = num("wins") + 1
		if num("wins") <= 3: G.cred += 2
		if "tr_fez" not in G.owned:
			G.owned.append("tr_fez")
			g.ui.toast("They've given me a FEZ", "It's for winners. It's in the closet, with the others.", UI.GREEN)
	if end > best and best > 0: g.ui.toast("My best yet: %d" % end, "It was %d. I'm getting SMARTER." % best, UI.GREEN)
	g.loose()
	_on = false
	if not first:
		await talk([["Gordy", "NORB! And a friend! I don't believe it! I REALLY don't!"], ["Agnes", "Well done, dear. I did leave you the hard ones."]] if won else [["Gordy", Fresh.of(["Good try, table five!", "Round of applause for the man in the hat!", "Same time next week, friend."])], ["Norb", Fresh.of(["The questions are BIASED. Against ANSWERS.", "I knew all of it. I just knew it LATER.", "My pencil was wrong.", "I knew what they MEANT. They should've asked what they meant.", "We came close. Close is a kind of table."])]])
	G.save()
	return won


# ================================================================ how it goes

func _steps() -> Array:
	return [
	{"id": "tr_in", "aside": true, "no_cases": true, "place": ROOM, "spot": "door", "turn": 180.0, "hour": 19.0, "title": ["THE OTTER LODGE, 7 PM.", "Quiz Night"], "goal": "Find out who writes the questions", "sub": "Start with the man in the jacket. Nobody wears a jacket like that by ACCIDENT.", "at": "@Gordy", "need": ["tr_told"],
		"cast": func() -> void: if G.place == ROOM: people(g.place),
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Ms. Quill", "Table five, Mr. Plunkett. Please don't touch the otter."], ["Norb", "He touched me FIRST."]]),
		"on": {
			"@Gordy": func() -> void:
				await talk([["Gordy", "Welcome to the Loyal Order of the Otter! I'm Gordy! I'm your QUIZMASTER!"], ["Norb", "Who writes the questions, Gordy?"], ["Gordy", "No idea, friend. There's an envelope under the door, every Thursday. I just do the voice."], ["Norb", "And who wins?"], ["Gordy", "Table One. Eleven years."], ["Norb", "Table One's an old LADY."], ["Gordy", "That's Agnes. She's ninety one."], ["Ms. Quill", "She was there for most of it, Mr. Plunkett."],
					["Gordy", "Four rounds, ten points each. Then one last question, and you can bet on that. Stuck? Ask your friend. ONCE a round."]])
				s.done("tr_told"),
			"@Agnes": func() -> void: await talk([["Agnes", "Hello, dear. Are you Norbert? You got tall. You'll do well tonight, I think. It's very much your sort of thing."], ["Norb", "What do you mean, my sort of thing?"], ["Agnes", "Have a nut."]]),
			"@Reginald": func() -> void: await talk([["Reginald", "Norbert. I hear there may be a round on hats. I've had my hand up since six."]]),
			"@Hank": func() -> void: await talk([["Hank", "We're just here for the nuts."]]),
			"@Barb": func() -> void: await talk([["Barb", "We're just here for the nuts, hon."]]),
			"@Kyle": func() -> void: await talk([["Kyle", "Trent's not coming. He said it was beneath him."], ["Other Kyle", "He's in the parking lot."]]),
			"@Other Kyle": func() -> void: await talk([["Other Kyle", "Is it my turn with the pencil?"]]),
			"@Ms. Quill": func() -> void: await talk([["Ms. Quill", "I'll take words, places and history. You take... the rest."]])}},

	{"id": "tr_quiz", "aside": true, "no_cases": true, "place": ROOM, "back": "door", "goal": "Sit down at table five", "sub": "With Ms. Quill. Pencils up.", "at": "tr_sit", "need": ["tr_played"],
		"cast": func() -> void: if G.place == ROOM: people(g.place),
		"on": {
			"tr_sit": func() -> void:
				await talk([["Gordy", "Pencils UP, Pudding! It's a FULL envelope tonight!"]])
				var won := await night("Ms. Quill", true)
				await talk([["Gordy", "Table FIVE! In all my YEARS!"], ["Ms. Quill", "...Yes. YES. Excuse me."], ["Norb", "Did you just whoop?"], ["Ms. Quill", "I did not."]] if won else [["Gordy", "Oh, so close, table five! It wasn't, but it's nice to say!"], ["Ms. Quill", "You were very good on the deer, Mr. Plunkett."]])
				s.done("tr_played")}},

	{"id": "tr_card", "aside": true, "no_cases": true, "place": ROOM, "back": "door", "goal": "Look in the envelope", "sub": "Everybody's getting their coats. It's on the little table, by the stage.", "at": func() -> String: return "@Agnes" if G.did("tr_seen") else "tr_env", "need": ["tr_seen", "tr_hand"],
		"cast": func() -> void: if G.place == ROOM: people(g.place),
		"on": {
			"tr_env": func() -> void:
				await talk([["Norb", "They're all by hand. Round letters. Somebody's underlined \"THREE HEARTS\" and put a smiley face."], ["Norb", "And they're written on the backs of things. A coupon. Another coupon. A recipe."], ["Norb", "There's a bit of GRAVY on this one."], ["Norb", "...This one says \"Crop circles are done by deer\". With a DATE. That's the day I SAID it."], ["Norb", "Somebody's been listening to me. Through the FLOOR."]])
				s.done("tr_seen"),
			"@Agnes": func() -> void:
				if not G.did("tr_seen"):
					await talk([["Agnes", "I'm just finding my other glove, dear."]])
					return
				await talk([["Norb", "Agnes. You've read every card there's been. Who IS it?"], ["Agnes", "I couldn't say, dear. But whoever it is thinks a great deal of somebody."], ["Norb", "How can you tell?"], ["Agnes", "Well, you don't write down eleven years of a person if you're not fond of them."], ["Norb", "..."], ["Norb", "I need to ask my mother something."], ["Agnes", "I should think you do."]])
				s.done("tr_hand")},
		"after": func() -> void:
			box()["open"] = true
			g.ui.toast("Kiran's van", "It's outside Circuit Barn. It goes to the Otter Lodge, any time I like. It's always Thursday.", UI.AMBER)
			await g.ui.fade(1.0, 0.7)
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


# ================================================================ the robot

static func robot(g: Game) -> void:
	var c := QuizNight.new(g.story)
	for kind: String in QuizGames.KINDS: # are the cards all right?
		var tags := {}
		for q: Array in all(kind):
			if tags.has(tag(kind, q)): push_error("ROBOT FAILED: the same card twice: %s" % tag(kind, q))
			tags[tag(kind, q)] = true
			var opts: Array = {"order": q[1] if kind == "order" else [], "odd": q.slice(0, 4), "know": q.slice(2), "last": q.slice(2), "town": q.slice(2)}.get(kind, [])
			for w: String in opts: if opts.count(w) > 1: push_error("ROBOT FAILED: an answer twice: %s" % tag(kind, q))
			if kind in ["know", "last", "odd", "order"] and opts.size() != 4: push_error("ROBOT FAILED: %s has %d answers" % [tag(kind, q), opts.size()])
			if kind == "near" and (q[1] < q[2] or q[1] > q[3]): push_error("ROBOT FAILED: %s is off the scale" % q[0])
			if kind == "order": for w: String in q[1]: if w.length() > 26: push_error("ROBOT FAILED: too long: %s" % w)
		if kind == "town": continue
		for n in 30:
			var l := deal(kind)
			if l.size() != QuizGames.KINDS[kind][1]: push_error("ROBOT FAILED: %d cards for %s" % [l.size(), kind])
			if kind == "norb" and (l.filter(func(q: Array) -> bool: return q[1]).size() not in range(3, 8)): push_error("ROBOT FAILED: all one way")
			for q: Array in l: if l.count(q) > 1: push_error("ROBOT FAILED: %s is in there twice" % str(q[0]))
	box().erase("used")
	box()["open"] = true
	await g.go("pudding", "circuit")
	if not g.place.things.has("bd_van"): push_error("ROBOT FAILED: no van")
	await g.go(ROOM, "door")
	for who: String in MATES: await c.night(who)
	if "tr_fez" not in G.owned: push_error("ROBOT FAILED: no fez")
	if not medal("tr_win") or num("n") != 5: push_error("ROBOT FAILED: five nights, and no win: %s" % box())
	for id: String in ["tr_env", "tr_score"]: await g.story.use(id)
	for who: String in ["Agnes", "Reginald", "Hank", "Kyle"]: await hello(g.story, who)
	await g.story.use("tr_sit")
	await g.story.use("tr_door")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck at the lodge")

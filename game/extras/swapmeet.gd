class_name SwapMeet
extends RefCounted
## The swap meet: a field where nothing costs money. He goes in with a spoon, and trades up.
## It runs from the case "swapmeet", from chapter two on. Afterwards Kiran's van (bigdays.gd) goes there, and every Saturday's different.
## Extras.box("swapmeet"): open, day (see new_day), best (the most he's ended a day with), shelf (everything he's ever gone home with).
## The things to trade are in ITEMS, and the two small games and the page for a deal are in swapmeet_games.gd.

const ASIDES := ["sw"]
const LOT := "sw_lot"
const NAMES := {"Merle": "e8c890", "Fay": "ffb0d0", "Opal": "c8b8f0", "Tanya": "ffb070", "Bo": "a8d0a0", "Curtis": "9ad0f0"}
const LOOKS := {
	"Merle": {"skin": "d8a488", "hair": "e8e4dc", "beard": "full", "top": "8a5a3a", "legs": "3a4a6a", "straps": "3a4a6a", "hat": "cap", "hat_c": "c87a2a", "belly": 0.9, "tall": 1.0},
	"Fay": {"skin": "e8c0a8", "hair": "d8a0b8", "hair_style": "curlers", "dress": "8ac0b0", "pat": 4, "glasses": "c85a7a", "belly": 0.4, "tall": 0.88},
	"Opal": {"skin": "7a5038", "hair": "e0dcd6", "hair_style": "bun", "dress": "5a3a7a", "coat": "8a6ab0", "tall": 0.94},
	"Tanya": {"skin": "c08a68", "hair": "2a1c18", "hair_style": "pony", "top": "d8683a", "legs": "3a3a48", "apron": "4a4a54", "tall": 1.04},
	"Bo": {"skin": "e0b090", "hair": "a86a3a", "hair_style": "ring", "beard": "tache", "top": "4a7a5a", "pat": 16, "legs": "6a5a48", "belly": 1.0, "tall": 1.12},
	"Curtis": {"skin": "8a5c40", "hair": "2a2220", "hair_style": "short", "top": "e8e0c8", "legs": "3a4a5a", "glasses": "2a2a2a", "belly": 0.3, "tall": 1.0},
}
const PLACES := {LOT: {"door": "gate", "zoom": 13.0, "clock": "NOTHING COSTS ANYTHING", "notes": [[24, 35, "The gate"], [24, 27, "Merle's rules"], [8, 27, "The bin"], [40, 27, "My table"], [40, 9, "The end stall"]]}}
const MEDALS := {"sw_top": ["Spoon To Throne", "It's a DENTIST'S chair. It goes up AND down.", "End a Saturday at the swap meet with something worth twelve."], "sw_shelf": ["One Of Everything", "Mom says one of us has to go.", "Take home twenty different things from the swap meet."]}
const CASES := [
	{"id": "swapmeet", "from": 2, "needs": ["realm"], "sticker": "question", "post": ["ECONOMY OPERATING IN FIELD", "No money found at scene", "Several hundred goods changed hands on Saturday without a single dollar being seen. \"A man gave me an accordion for a ladder,\" said one witness. \"I don't know which of us is in trouble.\" The bank has asked that people stop calling it."], "title": "The Field Where Nothing Costs Anything", "lead": "There's a field, on Saturdays. People go in with a thing and come out with a DIFFERENT thing. No money. No receipts. That's how you launder a TOASTER.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran went out with a fax machine and came back with a tuba. He's at Circuit Barn.", "talk": [["Norb", "Where'd you get the tuba, Kiran?"], ["Kiran", "The swap meet. I had a fax machine. Now I've got a tuba."], ["Norb", "Do you PLAY the tuba?"], ["Kiran", "I didn't fax, either."], ["Norb", "And how much did it COST?"], ["Kiran", "A fax machine, man. That's what I'm saying."], ["Norb", "So there's a whole economy, in a FIELD, and nobody's told the GOVERNMENT."], ["Kiran", "You just need one thing to get in with."], ["Norb", "I've got a spoon."]], "story": "sw_gate"}],
		"at": "cork", "place": "basement", "hint": "It goes on The Board, in the basement. With a raisin next to it.", "talk": [["Norb", "Twenty five years I've been telling people about that trade. The worst trade in HISTORY. It's in my notes. It's got its own TAB."], ["Norb", "So who got robbed?"]],
		"q": ["ME. For RAISINS", "Curtis. That box has got a dent in it", "Nobody"], "right": 2,
		"wrong": ["That's what it says in my notes. In CAPITALS. I'm going to need a new tab.", "He put the dent there himself. He dropped it, running to find me on the Monday.", ""],
		"after": [["Norb", "I had the best lunchbox in the third grade. And there was a kid with nobody to sit with, and a bag of raisins."], ["Norb", "So I said \"SWAP you.\" So I'd have a reason to sit DOWN."], ["Norb", "And then he moved. And I forgot that bit. I only remembered the raisins."], ["Norb", "..."], ["Norb", "He's brought it every Saturday for six years. In case I came."]],
		"truth": "I've been complaining about the best trade I ever made. It was one lunchbox for one friend. I'd just written down the wrong half.", "end": "There's a raffle at the gate. It's been going since 1991, and nobody's ever claimed first prize. I looked at the stub. Number one. \"N.P.\""},
]
## What there is: what it's called, how much it's worth, what kind of thing it is, and what he says about it.
const ITEMS := {
	"spoon": ["A spoon", 1, "useful", "It's my best spoon. It's done SOUP."],
	"button": ["A big button", 1, "shiny", "It came off something. Something IMPORTANT."],
	"potholder": ["A potholder", 2, "soft", "It's been on fire. So it's had its fire."],
	"candle": ["Half a candle", 2, "old", "It's the good half."],
	"whistle": ["A whistle", 2, "loud", "I'm not going to blow it. ...I'm going to blow it."],
	"globe": ["A snow globe", 3, "shiny", "There's no snow in it. It's a GLOBE."],
	"owl": ["An owl with a clock in it", 3, "weird", "It's always ten to four, in that owl."],
	"scarf": ["A very long scarf", 3, "soft", "Nine feet. They didn't know how to STOP."],
	"horn": ["A bicycle horn", 4, "loud", "HONK. It's got a lovely sort of honk."],
	"iron": ["A flat iron", 4, "old", "It weighs more than my LEG."],
	"fondue": ["A fondue set", 5, "weird", "1974. Never opened. Never LOVED."],
	"cup": ["Somebody's trophy", 5, "shiny", "\"BOWLING. THIRD.\" I've always wanted to come in third."],
	"toolbox": ["A toolbox", 5, "useful", "There's a sandwich in it. It's a TOOL sandwich."],
	"typewriter": ["A typewriter", 6, "old", "There's no N. I'd be Orb."],
	"bear": ["A bear in a tie", 6, "soft", "He's got a job. That's more than... he's got a job."],
	"ladder": ["A ladder", 6, "useful", "It goes UP. That's all it's ever wanted."],
	"accordion": ["An accordion", 7, "loud", "It's breathing. It's ASLEEP."],
	"lamp": ["A lamp shaped like a lamp", 7, "weird", "It's a lamp, with a smaller lamp for a switch. Where does it END?"],
	"cuckoo": ["A cuckoo clock", 8, "old", "The cuckoo's out. He's left a NOTE."],
	"ball": ["A disco ball", 8, "shiny", "I can see forty of me. We all look GREAT."],
	"beanbag": ["A beanbag", 8, "soft", "I sat in it. I was in there for a WHILE."],
	"robot": ["A tin robot", 9, "weird", "He goes forward till there's a wall. Then he goes forward MORE."],
	"gong": ["A gong", 9, "loud", "I looked at it and it HUMMED."],
	"mower": ["A riding mower", 9, "useful", "I'd ride it to the mailbox. I'd ride it to NEBRASKA."],
	"quilt": ["A family quilt", 10, "soft", "It's somebody's whole family. There's an uncle in the corner. He's coming UNSTITCHED."],
	"canoe": ["A canoe", 10, "useful", "It's got one hole. It's a hole for GETTING IN."],
	"armor": ["A suit of armor", 11, "shiny", "It's my size. It's my actual SIZE."],
	"moose": ["A moose, from the neck up", 11, "weird", "He's very calm about it."],
	"jukebox": ["A jukebox", 11, "loud", "It's only got the one song. It's a really LONG one."],
	"chair": ["A dentist's chair", 12, "weird", "It goes UP. It goes DOWN. I'm never sitting on anything else."],
	"pinball": ["A pinball machine", 12, "shiny", "\"LUNAR DAD\". They only made NINE."],
	"dresser": ["A dresser with a secret drawer", 12, "old", "The secret drawer says \"SECRET DRAWER\"."]}
const KINDS := {"useful": ["something USEFUL", "a8c8a0"], "shiny": ["something SHINY", "ffe08a"], "soft": ["something SOFT", "ffc0d0"], "old": ["something OLD", "d8b890"], "loud": ["something LOUD", "ffa080"], "weird": ["something WEIRD", "c8a8f0"]}
## Who's got a stall, and what they say: hello, a deal, no deal, and when he's walked off.
const SELLERS := {
	"Fay": ["It's all from one house, dear. It was my house.", "Lovely. That was my husband's. So was the last one.", "Oh, I couldn't. He'd come back.", "I can still SEE you, dear."],
	"Opal": ["I don't sell. I introduce.", "You'll be very happy together.", "It doesn't want to go with you. Listen.", "It's asking where you went."],
	"Tanya": ["If it's on the table it works. If it's under the table it's ALIVE.", "Done. No returns. Seriously.", "Come on. Come ON.", "I'm putting it back in the van! I'm doing it!"],
	"Bo": ["My wife says I've got to come home with less.", "That's not less. That's the same amount. I'm in trouble.", "I'd love to. I'm not allowed.", "Hang on! Hang on, I've got to CALL her!"],
	"Regular Steve": ["THESE ARE MY HUMAN HEIRLOOMS. I HAVE HAD THEM SINCE THIS MORNING.", "WE HAVE DONE A COMMERCE.", "MY FEELINGS ARE SAYING NO.", "RETURN, SMALL CUSTOMER."],
	"Some Kid": ["Everything's rare. I made the sign.", "Ha! I mean. Thank you.", "Nuh uh.", "I've got other CUSTOMERS, you know!"],
	"Kiran": ["Hey, man. I'm trying to get rid of a tuba.", "Sweet. That's sort of a tuba.", "I'd do it, but, like, I paid a fax machine.", "Dude, I know where you LIVE!"]}
const SPOTS := {"Fay": [9.0, 9.0], "Opal": [18.0, 8.0], "Tanya": [28.6, 8.0], "Bo": [8.4, 18.0], "Regular Steve": [18.0, 17.0], "Some Kid": [28.4, 17.0], "Kiran": [38.4, 18.0]}
## People who've only come to look: where, and what they say.
const LOOKERS := {
	"Walt": [14.6, 12.6, 200, [["Walt", "I came in with a wheelbarrow. I'm going home with a wheelbarrow. It's a different one."], ["Norb", "Is it BETTER?"], ["Walt", "It's the one I had last week."]]],
	"Linda": [33.4, 12.4, 220, [["Linda", "I've been here since Thursday, sweetheart."], ["Norb", "It's only on SATURDAYS."], ["Linda", "Best spot in the field."]]],
	"Reginald": [13.4, 21.4, 180, [["Reginald", "A man has offered me a rake for my vest."], ["Norb", "Was it a good RAKE?"], ["Reginald", "It was a very good rake. I'm not myself."]]],
	"Ms. Quill": [33.0, 21.6, 160, [["Ms. Quill", "Every book on that table is overdue."], ["Norb", "How do you KNOW?"], ["Ms. Quill", "They're mine."]]]}
const HOURS := ["8 AM", "9 AM", "10 AM", "11 AM", "NOON", "1 PM", "2 PM", "3 PM", "SUNDOWN"]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("swapmeet")
static func shelf() -> Array: return box().get("shelf", [])
static func medal(id: String) -> bool: return int(box().get("best", 0)) >= 12 if id == "sw_top" else id == "sw_shelf" and shelf().size() >= 20
static func steps(st: Story) -> Array: return SwapMeet.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
static func today() -> Dictionary: return box().get("day", {})
static func worth(id: String) -> int: return ITEMS[id][1]
## What it's worth to them. Two more, if it's what they're after.
static func to_them(id: String, who: String) -> int: return worth(id) + (2 if ITEMS[id][2] == today().stalls[who].want else 0)


func say(who: String, words: String) -> void: await s.say(who, words)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)


## Who's got what. There's a cheap table, and a dear one, and five in between, and nobody has the same one twice.
static func new_day(have := "") -> void:
	var who := SELLERS.keys()
	who.shuffle()
	var wants := KINDS.keys()
	wants.shuffle()
	wants.append(wants[randi() % 6])
	var used := {have: true}
	var stalls := {}
	var tiers := [[2, 4], [3, 5], [4, 6], [5, 8], [7, 9], [8, 11], [10, 12]]
	for i in who.size():
		var l := ITEMS.keys().filter(func(k: String) -> bool: return worth(k) >= tiers[i][0] and worth(k) <= tiers[i][1] and not used.has(k))
		l.shuffle()
		l = l.slice(0, 3 if i < 4 else 2)
		for k: String in l: used[k] = true
		stalls[who[i]] = {"want": wants[i], "items": l, "done": false, "met": false}
	box()["day"] = {"have": have if have != "" else ["spoon", "button"].pick_random(), "hour": 0, "stalls": stalls, "bin": false, "over": false}


# ================================================================ the field

static func place(key: String, p: Place) -> void:
	if key != LOT: return
	p.size_up(LOT, 48, 40, Color("6a7f42"), 6)
	p.tune = "fair"
	p.ground(22, 10, 4, 28, Color("a08a62"), 7)
	p.ground(4, 11, 40, 3, Color("a08a62"), 7)
	p.ground(4, 20, 40, 3, Color("a08a62"), 7)
	p.ground(0, 36, 48, 4, Color("8a7a5c"), 7)
	p.spots = {"gate": Vector3(24.0, 0, 33.6), "field": Vector3(24.0, 0, 22.0), "end": Vector3(38.6, 0, 11.6), "van": Vector3(31.0, 0, 34.6)}
	p.put("sw_arch", 24.0, 35.2, 0, {}, {"free": true})
	p.put("sw_rules", 27.4, 27.4, 0, {}, u("sw_rules", "Merle's rules", "\"ONE THING IN. ONE THING OUT. NO MONEY. NO CRYING. SOME CRYING.\""))
	p.put("sw_bin", 8.0, 26.6, 0, {}, u("sw_bin", "The bin", "", {"reach": 2.1}))
	p.put("sw_stall", 39.6, 26.4, 0, {"c": "4a2a5a", "c2": "2a2a30", "mine": true}, u("sw_mine", "My table", "", {"reach": 2.0}))
	p.put("bd_van", 33.6, 37.8, 90, {}, u("sw_van", "Kiran's van", "", {"reach": 2.6}))
	for q: Array in [[8.0, 37.8, "8a5a3a"], [15.0, 37.8, "4a6a5a"], [42.0, 37.8, "8a8a92"]]: p.put("car", q[0], q[1], 90, {"c": q[2]})
	var cols := [["d8483a", "f0e8d8"], ["6a4a9a", "e8d8f0"], ["e88a3a", "3a3a44"], ["4a8a5a", "f0e8d8"], ["8a8a92", "d8d8dc"], ["3a8ad8", "ffe08a"], ["d8a03a", "4a5a6a"]]
	for i in SPOTS.size():
		var q: Array = SPOTS.values()[i]
		p.put("sw_stall", q[0], q[1], 0, {"c": cols[i][0], "c2": cols[i][1], "n": i}, {})
	p.put("sw_stall", 40.0, 8.4, 0, {"c": "3a5a7a", "c2": "e8e0c8", "n": 9}, {})
	for q: Array in [[2.4, 3.4], [13.4, 2.8], [23.4, 3.6], [34.0, 2.6], [45.4, 4.0], [46.0, 15.0], [2.0, 14.6], [1.8, 23.0], [46.4, 31.6], [2.4, 32.0]]: p.put("tree", q[0], q[1], q[0] * 37.0)
	for q: Array in [[13.6, 25.0], [33.6, 23.8], [16.0, 30.8], [44.6, 21.4]]: p.put("hay", q[0], q[1], q[0] * 20.0)
	for i in 14: p.put("tuft", 3.0 + (i * 13) % 42, 6.0 + (i * 11) % 28, i * 40.0, {}, {"free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sw_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var wood := Color("8a6440"); var dark := Color("2a2628"); var card := Color("e8dcc0"); var grey := Color("a8a49c")
	match kind:
		"sw_arch":
			m.size = z0
			for x: float in [-3.0, 3.0]: m.box(v.call(x, 1.6, 0), v.call(0.24, 3.2, 0.24), wood, 1)
			m.box(v.call(0, 3.4, 0), v.call(6.6, 0.9, 0.12), Color("c87a2a")).say(v.call(0, 3.5, 0.08), z0, "SWAP MEET", 0.6, Color("fff4d8"), "title").say(v.call(0, 3.1, 0.08), z0, "BRING A THING", 0.2, Color("fff4d8"))
		"sw_rules":
			m.size = v.call(1.6, 1.9, 0.3)
			for x: float in [-0.65, 0.65]: m.box(v.call(x, 0.9, 0), v.call(0.09, 1.8, 0.09), wood)
			m.box(v.call(0, 1.3, 0.05), v.call(1.7, 1.2, 0.06), card).say(v.call(0, 1.7, 0.09), z0, "RULES", 0.26, dark, "title")
			for i in 5: m.box(v.call(-0.1 + (i % 2) * 0.05, 1.46 - i * 0.15, 0.085), v.call(1.1 - (i % 3) * 0.2, 0.05, 0.01), dark)
		"sw_bin":
			m.size = v.call(2.6, 1.1, 1.8)
			for z: float in [-0.85, 0.85]: m.box(v.call(0, 0.5, z), v.call(2.6, 1.0, 0.1), Color("3a6a5a"))
			for x: float in [-1.25, 1.25]: m.box(v.call(x, 0.5, 0), v.call(0.1, 1.0, 1.7), Color("3a6a5a"))
			m.box(v.call(0, 0.7, 0), v.call(2.4, 0.2, 1.6), dark).say(v.call(0, 0.5, 0.91), z0, "ONE OUT, ONE IN", 0.24, card, "title")
			for i in 16: m.at(v.call(-0.95 + (i % 6) * 0.38, 0.92 + (i % 3) * 0.08, -0.55 + (i / 6) * 0.5), v.call(i * 31, i * 53, i * 17)).box(z0, v.call(0.36, 0.2, 0.26), [Color("d8483a"), Color("e8c040"), Color("4a8ad8"), Color("a88a5c"), Color("8a5a9a"), grey][i % 6]).at()
		"sw_stall": # a table, an awning, and somebody's whole attic
			m.size = v.call(3.4, 1.0, 1.1)
			var c := Color(o.get("c", "d8483a")); var c2 := Color(o.get("c2", "f0e8d8"))
			m.box(v.call(0, 0.8, 0), v.call(3.4, 0.08, 1.1), wood, 1).box(v.call(0, 0.45, 0.54), v.call(3.3, 0.66, 0.03), c2.darkened(0.1), 15)
			for x: float in [-1.65, 1.65]:
				m.bar(v.call(x, 0, -1.3), v.call(x, 2.7, -1.3), 0.05, grey)
				m.bar(v.call(x, 0, 0.5), v.call(x, 2.2, 0.5), 0.05, grey)
			for i in 8:
				var x := -1.8 + i * 0.45
				m.quad(v.call(x, 2.16, 0.7), v.call(x + 0.45, 2.16, 0.7), v.call(x + 0.45, 2.74, -1.4), v.call(x, 2.74, -1.4), c if i % 2 else c2)
			if o.get("mine", false):
				m.say(v.call(0, 0.48, 0.56), z0, "NORB. NOT FOR SALE", 0.24, Color("ffe08a"), "title")
				for i in mini(shelf().size(), 24): m.box(v.call(-1.45 + (i % 12) * 0.265, 0.95, -0.25 + (i / 12) * 0.45), v.call(0.18, 0.18 + (i % 3) * 0.07, 0.18), Color(KINDS[ITEMS[shelf()[i]][2]][1]))
				return true
			var n := int(o.get("n", 0))
			for i in 7:
				var x := -1.4 + i * 0.46; var z := -0.2 + (i % 2) * 0.35; var k: Color = [Color("d8483a"), Color("e8c040"), Color("4a8ad8"), Color("a88a5c"), Color("8a5a9a"), Color("5aa85a"), grey][(i + n * 3) % 7]
				match (i * 5 + n) % 5:
					0: m.box(v.call(x, 1.0, z), v.call(0.3, 0.32, 0.26), k)
					1: m.cyl(v.call(x, 0.84, z), 0.13, 0.08, 0.38, k, 0, 0, 12)
					2: m.ball(v.call(x, 0.99, z), v.call(0.16, 0.16, 0.16), k)
					3: m.cyl(v.call(x, 0.84, z), 0.04, 0.04, 0.4, dark, 0, 0, 8).cyl(v.call(x, 1.2, z), 0.2, 0.1, 0.18, k, 0, 0.1, 12)
					4: m.box(v.call(x, 0.92, z), v.call(0.36, 0.16, 0.24), k).box(v.call(x, 1.03, z), v.call(0.2, 0.06, 0.2), dark)
			if n == 9: m.box(v.call(0.35, 1.0, 0.36), v.call(0.42, 0.32, 0.18), Color("4a8ad8")).box(v.call(0.35, 1.0, 0.455), v.call(0.34, 0.24, 0.01), Color("ffd86a")).bar(v.call(0.22, 1.2, 0.36), v.call(0.48, 1.2, 0.36), 0.03, dark)
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key != LOT: return
	for n: String in p.folk.keys(): p.drop(n)
	for who: String in SPOTS: p.person(who, SPOTS[who][0] + 2.3, SPOTS[who][1] + 0.5, 340)
	p.person("Curtis", 37.6, 9.0, 20)
	if G.step_id != "sw_box":
		for who: String in LOOKERS: p.person(who, LOOKERS[who][0], LOOKERS[who][1], LOOKERS[who][2])
	p.person("Merle", 26.0, 29.4, 20)


static func verb(id: String) -> String: return {"sw_bin": "Dig in the bin", "sw_mine": "Look at my things", "sw_van": "Ride home"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	var c := SwapMeet.new(st)
	match id:
		"sw_bin": await c.dig()
		"sw_mine": await c.g.play(SwapGames.Shelf.new())
		"sw_van":
			if G.step_id.begins_with("sw_"): c.g.bark("I'm not leaving. That's my LUNCHBOX.")
			else: await st._travel("pudding", "circuit")
		_: return false
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != LOT: return false
	var c := SwapMeet.new(st)
	if SELLERS.has(who): await c.stall(who)
	elif who == "Merle": await c.merle()
	elif LOOKERS.has(who): await c.talk(LOOKERS[who][3])
	elif who == "Curtis": await c.talk([[["Curtis", "Every Saturday, six years. I'm glad I've got a new reason."], ["Norb", "What's in the lunchbox?"], ["Curtis", "Lunch."]], [["Curtis", "I brought raisins."], ["Norb", "I brought NOTHING."], ["Curtis", "Then sit down."]]][randi() % 2])
	else: return false
	return true


# ================================================================ a deal

## Is there still time, and is there a day at all?
func _going() -> bool:
	if today().is_empty() or today().get("over", false):
		await talk([["Norb", "I need to see Merle first. He's got the BELL."]])
		return false
	return true


func stall(who: String) -> void:
	if not await _going(): return
	var d := today()
	var st: Dictionary = d.stalls[who]
	if st.done:
		await talk([[who, "I've already had one off you, today."], ["Norb", "It's one each. It's Merle's RULES."]] if who != "Regular Steve" else [[who, "WE HAVE ALREADY COMMERCED."]])
		return
	if not st.met: await talk([[who, SELLERS[who][0]]])
	st.met = true
	var i := int(await g.play(SwapGames.Deal.new({"who": who, "have": d.have, "want": st.want, "items": st.items})))
	if i < 0 or i >= st.items.size(): return
	var it: String = st.items[i]
	var short := worth(it) - to_them(d.have, who)
	if short > 2:
		await talk([[who, SELLERS[who][2]], ["Norb", "It was worth a TRY. It wasn't. But it was."]])
		return
	if short > 0:
		var k := await g.play(SwapGames.Walk.new({"who": who, "short": short, "said": SELLERS[who][3]}))
		if k < 0.5:
			st.done = true
			await talk([[who, SELLERS[who][2]], ["Norb", "I walked too WELL."]])
			await _hour()
			return
	var gave: String = d.have
	st.done = true
	st.items[i] = gave
	d.have = it
	Sound.play("item")
	await talk([[who, SELLERS[who][1]], ["Norb", ITEMS[it][3]]])
	g.ui.toast(ITEMS[it][0], "Worth %d. It was %s, and that was worth %d." % [worth(it), ITEMS[gave][0].to_lower(), worth(gave)], UI.GREEN)
	await _hour()


## Every deal takes an hour, whether there's a deal or not.
func _hour() -> void:
	var d := today()
	d.hour = int(d.hour) + 1
	var open: Array = d.stalls.values().filter(func(q: Dictionary) -> bool: return not q.done)
	if G.step_id == "sw_trade":
		if worth(d.have) >= 6: s.done("sw_good")
		elif int(d.hour) >= HOURS.size() - 1 or open.is_empty(): # in the story there's always another crowd
			new_day(d.have)
			await talk([["Merle", "SECOND WAVE! NEW TABLES! SAME FIELD!"], ["Norb", "There's a second WAVE."]])
	elif int(d.hour) >= HOURS.size() - 1 or open.is_empty(): await sundown()
	G.save()


## The end of a Saturday. He goes home with whatever he's holding.
func sundown() -> void:
	var d := today()
	d["over"] = true
	var it: String = d.have
	var b := box()
	var was := int(b.get("best", 0))
	b["best"] = maxi(was, worth(it))
	Flyer.tell("swap", {"n": worth(it)})
	var new: bool = it not in shelf()
	if new: b["shelf"] = shelf() + [it]
	Sound.play("win" if worth(it) > was else "good")
	await talk([["Merle", "THAT'S SUNDOWN! WHAT YOU'RE HOLDING IS YOURS!"], ["Norb", ITEMS[it][3]]])
	g.ui.toast("Home with %s" % ITEMS[it][0].to_lower(), "Worth %d. %s" % [worth(it), "That's a RECORD." if worth(it) > was else "Best: %d." % was] + (" On my table: %d of %d." % [shelf().size(), ITEMS.size()] if new else " I've got one already."), UI.AMBER)


func merle() -> void:
	if G.step_id == "sw_trade" and _next_stall() == "@Merle": # there's nobody left who'd take what he's got
		await talk([["Norb", "Nobody WANTS it. I've asked everybody. One of them LAUGHED."]])
		new_day(today().get("have", "spoon"))
		await talk([["Merle", "SECOND WAVE! NEW TABLES! SAME FIELD!"], ["Norb", "There's a second WAVE."]])
		G.save()
		return
	if G.step_id.begins_with("sw_"):
		await talk([["Merle", "One thing in, one thing out. Find out what they WANT, son. It's never what you've got."]])
		return
	var d := today()
	if d.is_empty() or d.get("over", false):
		await talk([["Merle", "Another Saturday! What did you bring?"]])
		var i := await BigDays.new(s).ask(["A spoon", "A button", "Not now"])
		if i < 0 or i > 1: return
		new_day(["spoon", "button"][i])
		Sound.play("ding")
		await talk([["Merle", "Good luck. The good tables are never where they were."]])
		G.save()
		return
	await talk([["Merle", "It's %s. You're holding %s." % [HOURS[mini(int(d.hour), 8)], ITEMS[d.have][0].to_lower()]]])
	if await BigDays.new(s).ask(["Carry on", "Call it a day"]) == 1: await sundown()


## Once a day. One out, one in.
func dig() -> void:
	if G.step_id == "sw_gate" or G.step_id == "sw_box":
		g.bark("It goes all the way DOWN.")
		return
	if not await _going(): return
	var d := today()
	if d.bin:
		g.bark("I've had my dig. I've got something on my SLEEVE.")
		return
	d.bin = true
	var on_tables: Array = []
	for q: Dictionary in d.stalls.values(): on_tables += q.items
	var l := ITEMS.keys().filter(func(k: String) -> bool: return worth(k) > worth(d.have) and worth(k) <= worth(d.have) + 3 and k not in on_tables)
	if l.is_empty(): l = ["whistle"]
	var it: String = l.pick_random()
	var k := await g.play(SwapGames.Dig.new({"find": it}))
	if k < 0.5:
		await talk([["Norb", "It's in there. It's still IN there."]])
		return
	await talk([["Norb", "%s! Somebody threw that AWAY." % ITEMS[it][0]], ["Merle", "One out, one in!"]])
	if worth(it) > worth(d.have):
		d.have = it
		g.ui.toast(ITEMS[it][0], "Worth %d. The bin's got the other one." % worth(it), UI.GREEN)
	if G.step_id == "sw_trade" and worth(d.have) >= 6: s.done("sw_good")
	G.save()


# ================================================================ how it goes

func _steps() -> Array:
	return [
	{"id": "sw_gate", "aside": true, "no_cases": true, "place": LOT, "spot": "gate", "turn": 180.0, "hour": 8.0, "title": ["A FIELD, SATURDAY, VERY EARLY.", "Bring A Thing"], "goal": "Find out how it works", "sub": "There's a man with a bell. He looks like he'd TELL you.", "goals": [["sw_rule", "Find out how it works", "There's a man with a bell. He looks like he'd TELL you.", "@Merle"], ["sw_saw", "Look at the end stall", "There's something blue on that table. I KNOW that blue.", "@Curtis"]], "need": ["sw_rule", "sw_saw"], "at": func() -> String: return "@Merle" if not G.did("sw_rule") else "@Curtis",
		"run": func() -> void:
			g.ui.fade(0.0, 0.9)
			await talk([["Kiran", "That's my table, with the tuba. Good luck, man."], ["Norb", "I don't need luck. I've got a SPOON."]]),
		"on": _all({
			"@Merle": func() -> void:
				if G.did("sw_rule"):
					await merle()
					return
				await talk([["Merle", "WHAT'D YOU BRING?"], ["Norb", "A spoon."], ["Merle", "HE'S BROUGHT A SPOON!"], [null, "ding"], ["Norb", "Is that GOOD?"], ["Merle", "It's a start. One thing in, one thing out. One deal each. Nobody pays, nobody cries. Not much."], ["Merle", "Everybody's after something. Shiny, loud, soft, old. Find somebody who wants what you've got, and they'll pay over."], ["Norb", "And if they WON'T?"], ["Merle", "Walk away. Slowly. Works on everybody but my wife."]])
				s.done("sw_rule"),
			"@Curtis": func() -> void:
				if G.did("sw_saw"):
					await talk([["Curtis", "Come back when you've got something you'd miss."]])
					return
				await talk([["Norb", "That's a Captain Quasar lunchbox. 1989. With the THERMOS."], ["Curtis", "It is."], ["Norb", "There's a scratch on the K. There's a scratch on the K in \"KASTLE\", because they spelled it WRONG, and I tried to FIX it."], [null, "tick"], ["Norb", "That's MY LUNCHBOX."], ["Curtis", "Is it?"], ["Norb", "I had it in the third grade! I got ROBBED! A kid took it off me for a bag of RAISINS!"], ["Curtis", "...That doesn't sound like a good trade."], ["Norb", "It's the worst trade in HISTORY. What do you want for it?"], ["Curtis", "It's not really for sale."], ["Norb", "I've got a spoon."], ["Curtis", "Come back when you've got something you'd miss."]])
				s.done("sw_saw")}),
		"after": func() -> void: new_day("spoon")},

	{"id": "sw_trade", "aside": true, "no_cases": true, "place": LOT, "goal": "Trade up from a spoon", "sub": "I need something GOOD. Something worth six. The spoon's worth one. It's a GREAT one.", "need": ["sw_good"], "at": _next_stall,
		"run": func() -> void:
			if today().is_empty(): new_day("spoon")
			await talk([["Norb", "Right. Somebody in this field's been waiting their whole LIFE for a spoon."]]),
		"on": _all({"@Curtis": func() -> void: await talk([["Curtis", "Is that something you'd miss?"], ["Norb", "I've only had it ten MINUTES."]])}),
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "sw_box", "aside": true, "no_cases": true, "place": LOT, "spot": "end", "turn": 180.0, "hour": 18.4, "title": ["SUNDOWN. EVERYBODY'S PACKING UP.", "The Worst Trade In History"], "goal": "Get the lunchbox back", "sub": "I've come a long way from a SPOON.", "at": "@Curtis", "need": ["sw_home"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "He's still here. He's the only one who's still HERE."]]),
		"on": _all({"@Curtis": _curtis}, true),
		"after": func() -> void:
			var b := box()
			b["open"] = true
			b["day"] = {}
			g.ui.toast("Kiran's van", "It's outside Circuit Barn. It's always Saturday, in that field. And the tables are never the same.", UI.AMBER)
			await g.ui.fade(1.0, 0.7)
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


## Everybody in the field, for a step in the story.
func _all(more: Dictionary, late := false) -> Dictionary:
	var d := {}
	for who: String in SELLERS: d["@" + who] = func() -> void:
		if late: await talk([[who, "I'm packed up." if who != "Regular Steve" else "MY COMMERCE IS IN ITS BOX."]])
		elif G.step_id == "sw_gate": await talk([["Norb", "I'll find out how it works first. I don't want to look EAGER."]])
		else: await stall(who)
	for who: String in LOOKERS: d["@" + who] = func() -> void: await talk(LOOKERS[who][3])
	d["@Merle"] = func() -> void: await merle()
	d.merge(more, true)
	return d


## Where the arrow goes: the best deal there is.
func _next_stall() -> String:
	var d := today()
	if d.is_empty() or d.get("over", false): return "@Merle"
	var best := ""
	var gain := 0
	for who: String in d.stalls:
		var q: Dictionary = d.stalls[who]
		if q.done: continue
		for it: String in q.items:
			var up := worth(it) - worth(d.have)
			if to_them(d.have, who) + 2 >= worth(it) and up > gain:
				gain = up
				best = who
	return "@" + best if best != "" else "@Merle"


func _curtis() -> void:
	if G.did("sw_home"): return
	var it: String = today().get("have", "spoon")
	await talk([["Norb", "%s. It's worth %d. I started with a SPOON." % [ITEMS[it][0], worth(it)]], ["Curtis", "Would you miss it?"], ["Norb", "...I'd miss it a BIT."], ["Curtis", "Can I tell you about the kid I got this from?"], ["Norb", "The kid who ROBBED me?"], ["Curtis", "It was my first day. I didn't know anybody. I had raisins, because my dad had packed, and he'd panicked."], ["Curtis", "And I'm standing there with my tray. And this kid with a ponytail scoots over and says \"SWAP you.\""], ["Norb", "..."], ["Curtis", "He had the best lunchbox in the school. He had the THERMOS. And he gave it to me for a bag of raisins, and then he ate them. All of them. He hated them. I could tell."], ["Norb", "I hate raisins."], ["Curtis", "I know."], [null, "tick"], ["Norb", "...CURTIS?"], ["Curtis", "Hey, Norb."]])
	await talk([["Norb", "You MOVED. You weren't there on the Monday."], ["Curtis", "They told us on the Friday night. I ran to school to give it back. I dropped it. That's the dent."], ["Curtis", "I've brought it here every week for six years. I figured if you were anywhere, you'd be somewhere with a lot of junk."], ["Norb", "That's FAIR."], ["Curtis", "Open it."], [null, "clunk"], ["Norb", "There's a note in it. It's my mom's writing. \"SHARE WITH SOMEBODY. LOVE, MOM.\""], ["Norb", "..."], ["Norb", "I DID, though."]])
	var i := await BigDays.new(s).ask(["Swap him %s for it" % ITEMS[it][0].to_lower(), "\"You keep it. It's YOURS.\""]) if not g.robot else 0
	if i != 1: await talk([["Curtis", "What would I do with %s?" % ITEMS[it][0].to_lower()], ["Norb", "I don't KNOW. That's how it works. Merle's got a BELL."], ["Curtis", "Done."], ["Norb", "...You can have lunch out of it Saturdays."]])
	else:
		await talk([["Curtis", "Are you sure?"], ["Norb", "It was a FAIR TRADE. I've been telling people it wasn't. I'm going to have to call a lot of people."], ["Curtis", "I'll bring it Saturdays."]])
		box()["shelf"] = [it]
	box()["gave"] = i == 1
	await talk([["Curtis", "I've got something for you, too."], [null, "rustle"], ["Norb", "Is that RAISINS?"], ["Curtis", "Scoot over."]])
	s.done("sw_home")


# ================================================================ the robot

static func robot(g: Game) -> void:
	for id: String in ITEMS:
		if not SwapGames.ICONS.has(id): push_error("ROBOT FAILED: no picture of %s" % id)
	for q: Array in [["Walk", {"who": "Bo", "short": 2, "said": "Hey!"}], ["Dig", {"find": "owl"}]]:
		var m: Mini = SwapGames.Walk.new(q[1]) if q[0] == "Walk" else SwapGames.Dig.new(q[1])
		g.ui.over.add_child(m)
		m.area = Rect2(200, 130, 880, 540)
		for i in 5000:
			if m.ended: break
			m.t += 0.03
			m.step(0.03)
		if not m.ended: push_error("ROBOT FAILED: %s never ends" % q[0])
		m.queue_free()
	box()["open"] = true
	await g.go(LOT, "gate")
	var c := SwapMeet.new(g.story)
	for run in 6:
		new_day("spoon")
		await c.dig()
		for i in 12:
			if today().get("over", false): break
			var who := c._next_stall()
			if who == "@Merle":
				await c.sundown()
				break
			await c.stall(who.substr(1))
		if not today().get("over", false): push_error("ROBOT FAILED: a day that doesn't end")
	if int(box().get("best", 0)) < 6 or shelf().is_empty(): push_error("ROBOT FAILED: best %d" % int(box().get("best", 0)))
	await g.story.use("sw_mine")
	await g.story.use("sw_van")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck in a field")

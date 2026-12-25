class_name Derby
extends RefCounted
## The Gravy Hill Derby: a bathtub, four wheels and a hill. It runs from the case "derby", from chapter two on.
## Afterwards Kiran's van (bigdays.gd) goes there: five hills, three of them in a row, and Cart 13. A hill's never the same twice.
## The race and the bench are in derby_games.gd.
## Extras.box("derby"): open, runs, wins, firsts (hills he's won), best (hill -> seconds), parts (how many he's won), cart, cups, gentle (13, without a bump).

const ASIDES := ["dy"]
const HILL := "dy_hill"
const NAMES := {"Mavis": "ffb070", "Elmer": "a8c890"}
const LOOKS := {
	"Mavis": {"skin": "b87a58", "hair": "c8c4bc", "hair_style": "bun", "top": "e8703a", "print": "ffe08a", "legs": "3a3a48", "glasses": "2a2a34", "belly": 0.5, "tall": 0.9},
	"Elmer": {"skin": "ecc8b0", "hair": "e4e0d8", "hair_style": "ring", "top": "8a7a4a", "straps": "5a4a3a", "legs": "5a5a4a", "belly": 0.3, "tall": 0.94}}
const PLACES := {HILL: {"door": "gate", "zoom": 12.5, "clock": "IT'S ALL DOWNHILL FROM HERE", "notes": [[8, 27, "The van"], [22, 10, "The start"], [33, 12, "The bench"], [12, 13, "Mavis"], [31, 21, "Cart 13"]]}}
const MEDALS := {"dy_hills": ["Downhill From Here", "All five. In a BATHTUB. Mostly in a bathtub.", "Win on all five of the derby's hills."], "dy_long": ["The Long Way Down", "Three hills. One cart. NO brakes.", "Win three hills in a row at the derby."], "dy_last": ["Last, Beautifully", "Not a bump. He had a cup of TEA in his hand.", "Bring Cart 13 down without a single bump."]}
const HATS := [["dy_helmet", "The Crash Hat", "It's a colander. It's got a number on it. That makes it SAFETY equipment.", "won"]]
const CASES := [
	{"id": "derby", "from": 2, "needs": ["concon"], "sticker": "question", "post": ["EMPTY CART LAST AGAIN", "Forty sixth year running", "Cart 13 came in last in the Gravy Hill Derby on Saturday, as it has every year since 1972. There was nobody in it. \"There's never anybody in it,\" said a spokesman. \"It's a lovely tidy finish, though.\""], "title": "Cart 13", "lead": "The same cart's come LAST in the soapbox derby for forty six years. And there's NOBODY IN IT.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran's outside Circuit Barn. There's a BATHTUB on his van.", "talk": [["Kiran", "Dude. Do you want a bathtub?"], ["Norb", "What's WRONG with it?"], ["Kiran", "Nothing. It's got wheels. It's for the soapbox derby. My cousin was going to drive it, but he saw the hill."], ["Norb", "The derby with the EMPTY CART? Cart THIRTEEN?"], ["Kiran", "I guess? It comes in last every year. It's kind of nice."], ["Norb", "It's kind of a GHOST, Kiran."], ["Kiran", "...So do you want the bathtub?"]], "story": "dy_in"}],
		"at": "@Mom", "place": "pudding", "hint": "Elmer won't say WHY. I'll ask Mom. She knows everybody who's ever had a cart.", "talk": [["Mom", "There's hay in your hat, honey."], ["Norb", "I came LAST, Mother. On PURPOSE. With a man called Elmer."], ["Mom", "Oh, how IS he?"], ["Norb", "He's done it for forty six years. He could WIN. Why would anybody want to come LAST?"]],
		"q": ["He's measuring the hill. For THEM", "He's old. It doesn't go any faster", "So that nobody else has to"], "right": 2,
		"wrong": ["With a cushion, honey?", "He drove an ambulance for thirty years. He goes slow when he wants to.", ""],
		"after": [["Mom", "Somebody always came in last. And it was always some little one, and they never came back."], ["Mom", "Then there was Thirteen."], ["Norb", "...So nobody's ever last."], ["Mom", "Well. HE is."], ["Norb", "I was in it, one year. I was EIGHT. I had the laundry basket."], ["Mom", "You came running all the way up the hill. \"I beat one! I BEAT one!\""], ["Norb", "I beat ELMER."], ["Mom", "He came by the house, after. He wanted to know if you'd be back next year."], ["Norb", "I've been telling people that cart's HAUNTED."], ["Mom", "He loves that, honey."]],
		"truth": "Elmer lies down in Cart 13 and comes in last, every year, so that no kid ever has to. Forty six years. One of them was me.", "end": "There's a ribbon on the side of the fridge. It's always been there. \"23rd.\" I never asked how many there were. There were twenty four."},
]
## Who else is on the hill: how good, what colour, and what they say: before, when they've won, when he has.
const RACERS := {
	"Some Kid": [0.965, "e8c040", "Mine's got a BELL.", "Bye!", "That's not fair, you're HEAVIER."],
	"Trent": [0.985, "8a2f36", "It's carbon fiber, Norm. It's mostly carbon fiber. It's a crate.", "I'll be signing the crate.", "My brim caught the wind."],
	"Dolores": [1.0, "c86ab0", "I only came to watch, dear. This is just my chair.", "Was that quick? It felt quick.", "Oh, WELL done. I'll have you next time."],
	"Kiran": [0.95, "6a3a9a", "I took the doors off the van. It's basically the van.", "Dude, I had my eyes shut.", "Nice. Can I have my bathtub back?"],
	"Regular Steve": [0.99, "8ac0a8", "I HAVE BUILT A FALLING CHAIR.", "I FELL THE FASTEST.", "YOU FELL VERY WELL."],
	"Reginald": [0.955, "3a4a7a", "One doesn't RACE. One descends.", "One descended.", "I stopped to let a duck by. One does."],
	"Sir Brenda": [1.005, "a8b0b8", "It's a shield. I'm sitting on a shield.", "FOR THE REALM!", "You ride like a goblin. That's a compliment."],
	"Lionel": [0.975, "4a7a5a", "It's a perfect copy of a bigger cart.", "To the inch.", "The hill isn't to scale."]}
## What there is to win, in this order: which row, and which one.
const PRIZES := [[1, "skates"], [0, "trolley"], [2, "plunger"], [1, "mower"], [0, "couch"], [2, "horn"], [0, "cabinet"], [1, "office"], [0, "trilby"]]
const POINTS := [10, 6, 3, 1]
const SAYS := [[0.05, "Elmer: That's it. Like you're carrying soup."], [0.2, "Elmer: First one was '72. A little girl came in last."], [0.33, "Elmer: She put her cart in the pond."], [0.48, "Elmer: This is the bit where they wave. Wave."], [0.63, "Norb: They've all WAITED."], [0.77, "Elmer: They always wait for Thirteen."], [0.9, "Elmer: Here we go. Last again. BEAUTIFUL."]]

static var _on := false

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("derby")
static func num(k: String) -> int: return int(box().get(k, 0))
static func firsts() -> Array: return box().get("firsts", []).map(func(i: Variant) -> int: return int(i))
static func medal(id: String) -> bool: return firsts().size() >= DerbyGames.HILLS.size() if id == "dy_hills" else num("cups") > 0 if id == "dy_long" else box().get("gentle", false)
static func steps(st: Story) -> Array: return Derby.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)
func ask(l: Array) -> int: return await BigDays.new(s).ask(l)


## What's on the bench, a list for each row.
static func have() -> Array:
	var l: Array = [["tub"], ["pram"], ["duck", "pillow"]]
	for q: Array in PRIZES.slice(0, num("parts")): l[q[0]].append(q[1])
	return l


static func cart() -> Dictionary:
	if not box().get("cart") is Dictionary: box()["cart"] = {"tub": "tub", "wheels": "pram", "nose": "duck"}
	return box().cart


## The hills he can have a go at: there's always one more than he's won.
static func hills() -> int: return mini(firsts().size() + 1, DerbyGames.HILLS.size())


## Three of them, and they're a little better further on.
static func field(hill: int, who: Array = []) -> Array:
	var l: Array = who if not who.is_empty() else RACERS.keys()
	if who.is_empty(): l.shuffle()
	return l.slice(0, 3).map(func(n: String) -> Array: return [n, RACERS[n][0] - 0.02 + hill * 0.01, RACERS[n][1]])


static func run(hill: int, who: Array = [], more := {}) -> DerbyGames.Run:
	return DerbyGames.Run.new({"hill": hill, "cart": cart(), "who": field(hill, who)}.merged(more))


# ================================================================ the top of the hill

static func place(key: String, p: Place) -> void:
	if key != HILL: return
	p.size_up(HILL, 44, 34, Color("6a8a48"), 6)
	p.tune = "fair"
	p.ground(17, 0, 10, 20, Color("5a5a62"), 7)
	p.ground(17, 0, 1, 20, Color("e8e4dc"), 0)
	p.ground(26, 0, 1, 20, Color("e8e4dc"), 0)
	p.ground(2, 24, 40, 5, Color("a08a62"), 7)
	p.ground(17, 20, 10, 5, Color("a08a62"), 7)
	p.spots = {"gate": Vector3(11.5, 0, 26.2), "start": Vector3(22.0, 0, 13.4), "bench": Vector3(33.0, 0, 13.8), "thirteen": Vector3(31.0, 0, 22.6)}
	p.put("bd_van", 8.0, 30.6, 90, {}, u("dy_van", "Kiran's van", "", {"reach": 2.8}))
	p.put("dy_arch", 22.0, 8.6, 0, {}, u("dy_line", "The start", "", {"reach": 2.6}))
	p.put("dy_bench", 33.0, 11.6, 0, {}, u("dy_bench", "The bench", "", {"reach": 2.2}))
	p.put("dy_board", 9.0, 11.4, 0, {}, u("dy_board", "The results", "", {"reach": 2.0}))
	p.put("dy_cart", 31.0, 20.6, 200, {"tub": "13", "c": "4a7a5a"}, u("dy_13", "Cart 13", "", {"reach": 2.0}))
	for q: Array in [[19.6, 11.6, "e8c040"], [24.4, 11.6, "c86ab0"]]: p.put("dy_cart", q[0], q[1], 180, {"tub": "crate", "c": q[2]}, {})
	_mine(p)
	for i in 6:
		p.put("hay", 15.6, 2.0 + i * 3.1, 90, {}, {})
		p.put("hay", 28.4, 2.0 + i * 3.1, 90, {}, {})
	for q: Array in [[36.0, 21.4], [37.6, 21.8], [36.8, 23.0]]: p.put("hay", q[0], q[1], q[0] * 30.0)
	p.put("fairstall", 5.0, 19.6, 0, {"t": "GRAVY", "c": "8a4a1e"}, u("dy_pies", "The gravy stall", "\"GRAVY HILL GRAVY.\" It's gravy, in a CUP. It's a hot drink. I won't hear otherwise."))
	p.put("dy_sign", 29.8, 6.2, 0, {}, u("dy_sign", "A sign", "\"HILL.\" With an arrow. It's pointing DOWN. They've thought of everything."))
	for q: Array in [[3.0, 4.0], [7.4, 2.8], [12.0, 5.0], [33.0, 3.4], [38.4, 4.6], [41.6, 9.0], [41.0, 16.0], [2.4, 13.4], [42.0, 31.6], [30.0, 31.8], [20.0, 32.0]]: p.put("tree", q[0], q[1], q[0] * 37.0)
	for i in 14: p.put("tuft", 3.0 + (i * 13) % 40, 14.0 + (i * 11) % 18, i * 40.0, {}, {"free": true})


static func _mine(p: Place) -> void:
	p.put("dy_cart", 22.0, 11.6, 180, {"tub": cart().tub, "c": "f0f0ec"}, u("dy_mine", "My cart", "", {"reach": 1.6}))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("dy_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var wood := Color("8a6440"); var dark := Color("241e20"); var steel := Color("a8b0b8"); var white := Color("f0ece2"); var red := Color("c8402a")
	match kind:
		"dy_arch": # you go under it, so only the legs are in the way
			m.size = v.call(0.4, 3.6, 0.4)
			for x: float in [-4.7, 4.7]:
				m.box(v.call(x, 1.7, 0), v.call(0.24, 3.4, 0.24), white).box(v.call(x, 0.1, 0), v.call(0.6, 0.2, 0.6), dark)
				for i in 4: m.box(v.call(x, 0.55 + i * 0.8, 0), v.call(0.26, 0.36, 0.26), red)
			m.box(v.call(0, 3.3, 0), v.call(9.7, 0.9, 0.16), red).box(v.call(0, 3.78, 0), v.call(9.8, 0.08, 0.22), Color("ffe08a")).box(v.call(0, 2.84, 0), v.call(9.8, 0.08, 0.22), Color("ffe08a")).say(v.call(0, 3.3, 0.1), z0, "GRAVY HILL DERBY", 0.66, Color("fff4d8"), "title")
			for i in 20: m.box(v.call(-4.5 + i * 0.474, 0.012, 0.5 + (i % 2) * 0.3), v.call(0.47, 0.01, 0.3), Color.WHITE)
		"dy_cart":
			var c := Color(o.get("c", "f0f0ec"))
			var tub: String = o.get("tub", "tub")
			m.size = v.call(1.1, 0.9, 1.7)
			for x: float in [-0.48, 0.48]:
				for z: float in [-0.56, 0.56]: m.at(v.call(x, 0.2, z), v.call(0, 0, 90)).cyl(v.call(0, -0.04, 0), 0.2, 0.2, 0.08, dark, 0, 0, 14).cyl(v.call(0, -0.05, 0), 0.09, 0.09, 0.1, steel, 0, 0, 10).at()
			m.box(v.call(0, 0.22, -0.56), v.call(0.96, 0.05, 0.05), steel).box(v.call(0, 0.22, 0.56), v.call(0.96, 0.05, 0.05), steel).box(v.call(0, 0.28, 0), v.call(0.6, 0.06, 1.5), wood, 1)
			match tub:
				"tub", "13", "crate":
					var y := 0.52
					m.box(v.call(0, 0.34, 0), v.call(0.72, 0.05, 1.46), c.darkened(0.15), 1 if tub == "crate" else 0)
					for x: float in [-0.38, 0.38]: m.box(v.call(x, y, 0), v.call(0.07, 0.4, 1.5), c, 1 if tub == "crate" else 0)
					for z: float in [-0.72, 0.72]: m.box(v.call(0, y, z), v.call(0.8, 0.4, 0.07), c, 1 if tub == "crate" else 0)
					if tub == "tub": m.soft(v.call(-0.4, 0.74, 0), v.call(0.13, 0.07, 1.62), 0.03, white).soft(v.call(0.4, 0.74, 0), v.call(0.13, 0.07, 1.62), 0.03, white).soft(v.call(0, 0.74, -0.76), v.call(0.92, 0.07, 0.13), 0.03, white).soft(v.call(0, 0.74, 0.76), v.call(0.92, 0.07, 0.13), 0.03, white).bar(v.call(0, 0.74, 0.7), v.call(0, 0.94, 0.7), 0.03, Color("c8b060")).bar(v.call(0, 0.94, 0.7), v.call(0, 0.9, 0.56), 0.03, Color("c8b060"))
					elif tub == "13":
						m.box(v.call(0, 0.44, -0.1), v.call(0.62, 0.14, 1.1), Color("a83a4a"), 4).soft(v.call(0, 0.56, -0.5), v.call(0.5, 0.14, 0.3), 0.06, Color("e8d8b8"))
						for x: float in [-1.0, 1.0]: m.at(v.call(x * 0.42, 0.52, 0.1), v.call(0, x * 90, 0)).box(z0, v.call(0.36, 0.3, 0.01), white).say(v.call(0, 0, 0.012), z0, "13", 0.24, dark, "title").at()
						m.at(v.call(0, 0.54, -0.765), v.call(0, 180, 0)).box(z0, v.call(0.4, 0.3, 0.01), white).say(v.call(0, 0, 0.012), z0, "13", 0.24, dark, "title").at()
				"trolley":
					for i in 7:
						for x: float in [-0.36, 0.36]: m.bar(v.call(x, 0.36, -0.66 + i * 0.22), v.call(x, 0.86, -0.66 + i * 0.22), 0.012, steel)
					for i in 4:
						for x: float in [-0.36, 0.36]: m.bar(v.call(x, 0.38 + i * 0.16, -0.68), v.call(x, 0.38 + i * 0.16, 0.68), 0.012, steel)
						for z: float in [-0.68, 0.68]: m.bar(v.call(-0.36, 0.38 + i * 0.16, z), v.call(0.36, 0.38 + i * 0.16, z), 0.012, steel)
					m.bar(v.call(-0.4, 0.94, -0.78), v.call(0.4, 0.94, -0.78), 0.035, red)
				"couch": m.soft(v.call(0, 0.48, 0), v.call(0.96, 0.3, 1.3), 0.08, Color("8a6a4a")).soft(v.call(0, 0.8, -0.56), v.call(0.96, 0.5, 0.26), 0.08, Color("7a5a3c")).soft(v.call(-0.46, 0.66, 0.05), v.call(0.18, 0.3, 1.2), 0.06, Color("7a5a3c")).soft(v.call(0.46, 0.66, 0.05), v.call(0.18, 0.3, 1.2), 0.06, Color("7a5a3c"))
				"cabinet":
					m.box(v.call(0, 0.58, 0), v.call(0.72, 0.54, 1.5), Color("8a929a"))
					for z: float in [-0.36, 0.36]: m.box(v.call(0, 0.86, z), v.call(0.64, 0.02, 0.64), Color("a0a8b0")).box(v.call(0, 0.89, z), v.call(0.2, 0.03, 0.04), dark).box(v.call(0, 0.875, z + 0.16), v.call(0.2, 0.01, 0.1), white)
				"trilby": m.cyl(v.call(0, 0.34, 0), 0.86, 0.86, 0.05, Color("2c2c36"), 0, 0, 24).cyl(v.call(0, 0.38, 0), 0.52, 0.44, 0.46, Color("2c2c36"), 0, 0, 22).cyl(v.call(0, 0.4, 0), 0.535, 0.52, 0.12, Color("6a2f36"), 0, 0, 22)
		"dy_bench":
			m.size = v.call(2.6, 1.0, 0.9)
			m.box(v.call(0, 0.86, 0), v.call(2.6, 0.08, 0.9), wood, 1).box(v.call(0, 0.3, 0), v.call(2.3, 0.05, 0.7), wood.darkened(0.1), 1)
			for x: float in [-1.18, 1.18]: m.box(v.call(x, 0.42, 0), v.call(0.1, 0.84, 0.8), wood.darkened(0.15), 1)
			for i in 3: m.cyl(v.call(-0.9 + i * 0.34, 0.9, -0.1), 0.15, 0.15, 0.06, dark, 0, 0, 14).cyl(v.call(-0.9 + i * 0.34, 0.95, -0.1), 0.06, 0.06, 0.03, steel, 0, 0, 10)
			m.bar(v.call(0.2, 0.93, 0.1), v.call(0.62, 0.93, -0.06), 0.03, steel).box(v.call(0.64, 0.94, -0.07), v.call(0.12, 0.05, 0.12), steel).cyl(v.call(0.98, 0.9, 0.05), 0.11, 0.11, 0.24, Color("e8a83a"), 0, 0, 12)
			m.box(v.call(-0.55, 0.52, 0), v.call(0.7, 0.4, 0.5), red).box(v.call(0.5, 0.46, 0), v.call(0.8, 0.28, 0.5), Color("5a7a9a"))
			m.box(v.call(0, 0.6, 0.46), v.call(1.5, 0.3, 0.02), white).say(v.call(0, 0.6, 0.475), z0, "BUILD IT HERE", 0.17, dark, "title")
		"dy_board":
			m.size = v.call(2.2, 2.2, 0.3)
			for x: float in [-0.95, 0.95]: m.box(v.call(x, 1.05, -0.05), v.call(0.09, 2.1, 0.09), wood, 1)
			m.box(v.call(0, 1.4, 0.02), v.call(2.2, 1.4, 0.06), Color("2a3a44")).box(v.call(0, 2.14, 0.03), v.call(2.3, 0.1, 0.1), red).say(v.call(0, 1.86, 0.06), z0, "RESULTS", 0.22, Color("ffe08a"), "title")
			for i in 4: m.box(v.call(-0.24, 1.58 - i * 0.2, 0.055), v.call(1.1 - (i * 3 % 4) * 0.12, 0.06, 0.01), white).box(v.call(0.76, 1.58 - i * 0.2, 0.055), v.call(0.24, 0.07, 0.01), white)
			m.say(v.call(0, 0.8, 0.06), z0, "LAST: 13", 0.16, Color("ffb0a0"), "title")
		"dy_sign":
			m.size = v.call(0.8, 1.9, 0.2)
			m.bar(z0, v.call(0, 1.5, 0), 0.05, steel).at(v.call(0, 1.5, 0.03), v.call(0, 0, 45)).box(z0, v.call(0.86, 0.86, 0.04), Color("ffc83a")).at().say(v.call(0, 1.56, 0.07), z0, "HILL", 0.28, dark, "title")
			m.bar(v.call(0, 1.42, 0.07), v.call(0, 1.16, 0.07), 0.025, dark).bar(v.call(-0.1, 1.26, 0.07), v.call(0, 1.15, 0.07), 0.025, dark).bar(v.call(0.1, 1.26, 0.07), v.call(0, 1.15, 0.07), 0.025, dark)
		_: return false
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "dy_helmet": return false
	var v := func(x: float, yy: float, z: float) -> Vector3: return Vector3(x, y + yy, z)
	var steel := Color("b8c0c8")
	m.cyl(v.call(0, -0.04, 0), 0.2, 0.2, 0.03, steel, 0, 0, 20).cyl(v.call(0, -0.02, 0), 0.18, 0.15, 0.1, steel, 0, 0, 20).cyl(v.call(0, 0.08, 0), 0.15, 0.08, 0.06, steel, 0, 0, 20)
	for i in 14: m.ball(v.call(sin(i * 0.449) * 0.172, 0.03, cos(i * 0.449) * 0.172), Vector3(0.012, 0.012, 0.012), Color("3a4048"))
	m.box(v.call(0, 0.03, 0.18), Vector3(0.13, 0.11, 0.012), Color("fff8e8")).say(v.call(0, 0.03, 0.19), Vector3.ZERO, "24", 0.1, Color("2a2628"), "title")
	for x: float in [-1.0, 1.0]: m.bar(v.call(x * 0.2, -0.03, 0), v.call(x * 0.25, 0.04, 0), 0.02, Color("2a2628"))
	return true


static func people(p: Place) -> void:
	if p.key != HILL: return
	for n: String in p.folk.keys(): p.drop(n)
	p.person("Mavis", 12.4, 13.6, 30)
	if G.step_id != "dy_slow": p.person("Elmer", 34.6, 21.8, 330)
	p.person("Kiran", 11.4, 29.6, 40)
	p.person("Some Kid", 18.8, 14.4, 60)
	p.person("Dolores", 25.6, 14.2, 330)
	if G.step_id.begins_with("dy_"): p.person("Trent", 24.0, 17.2, 300)
	else: p.person(["Trent", "Regular Steve", "Reginald", "Sir Brenda", "Lionel"][num("runs") % 5], 24.0, 17.2, 300)


static func verb(id: String) -> String: return {"dy_van": "Ride home", "dy_line": "Race", "dy_mine": "Look at it", "dy_bench": "Build", "dy_13": "Look in it"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	if id not in ["dy_van", "dy_line", "dy_mine", "dy_bench", "dy_board", "dy_13"]: return false
	var c := Derby.new(st)
	var free := not G.step_id.begins_with("dy_")
	match id:
		"dy_van":
			if free: await st._travel("pudding", "circuit")
			else: c.g.bark("There's a GHOST CART here. I'm not going ANYWHERE.")
		"dy_line":
			if free: await c.enter()
			else: c.g.bark("I'm not signed up. They'd DISQUALIFY me. I'd never get over it.")
		"dy_bench":
			if free: await c.build()
			else: c.g.bark("There's wheels. There's all SORTS of wheels. I need a word with that woman first.")
		"dy_mine": c.g.bark({"tub": "It's a bathtub with wheels. It's what baths have always WANTED.", "couch": "I've never been this comfortable and this AFRAID."}.get(cart().tub, DerbyGames.TUBS[cart().tub][4]))
		"dy_board":
			var l: Array = box().get("best", {}).keys().map(func(k: String) -> String: return "%s, %.1f seconds" % [DerbyGames.HILLS[int(k)][0], float(box().best[k])])
			c.g.bark("My best: %s. LAST: Cart 13." % ". ".join(l) if not l.is_empty() else "\"LAST: 13.\" \"LAST: 13.\" \"LAST: 13.\" They've stopped rubbing it OUT.")
		"dy_13":
			if free: await c.thirteen()
			else: c.g.bark("It's just SITTING there. Being EMPTY. At me.")
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != HILL or G.step_id.begins_with("dy_"): return false
	var c := Derby.new(st)
	var n := num("runs")
	match who:
		"Mavis":
			await c.talk([["Mavis", ["Feet in, elbows in, and don't argue with the hay.", "There's two rules. Go down. Stop.", "The ducks have been told. They don't care.", "The brakes are your shoes. Wear good shoes.", "Last week a wardrobe won it. Nobody was in it."][n % 5]]])
			await c.enter()
		"Elmer":
			await c.talk([[["Elmer", "You put your hay down soft side out. Folks forget that."]], [["Elmer", "That's a good fast run. I shut my eyes for it."]], [["Elmer", "There's a little fella here today with a cardboard box. He'll do all right."], ["Norb", "He'll come next to LAST."], ["Elmer", "...That's right. He will."]]][n % 3])
		"Kiran": await c.talk([["Kiran", ["I put the tub back on the van, and then I took it off again. It's been a day.", "I had three cups of gravy. I can hear colors.", "My cousin says hi. He's still in the car."][n % 3]]])
		_:
			if who not in RACERS: return false
			await c.talk([[who, RACERS[who][2]]])
	return true


# ================================================================ going down

func build() -> void:
	var was: String = cart().tub
	await g.play(DerbyGames.Bench.new({"have": have(), "cart": cart()}))
	if cart().tub != was and G.place == HILL:
		g.place.remove("dy_mine")
		_mine(g.place)
		g.place._mark_paths()
	G.save()


## Which one today?
func enter() -> void:
	if _on: return
	var l: Array = range(hills()).map(func(i: int) -> String: return "%s%s" % [DerbyGames.HILLS[i][0], "" if i in firsts() else " (new)"])
	if firsts().size() >= 2: l.append("The Long Way Down. Three hills in a row")
	var i := await ask(l + ["Not today"])
	if i < 0 or i >= l.size(): return
	if i < hills():
		await talk([["Mavis", DerbyGames.HILLS[i][8]]])
		await race(i)
	else: await long_way()


## One hill. Where he came, 1 to 4.
func down(i: int, who: Array = [], more := {}) -> int:
	var m := run(i, who, more)
	var got := {}
	m.over.connect(func(k: float) -> void: got.merge({"place": m.place if m.place > 0 else 1 if k >= 1.0 else 4, "clock": m.clock, "raced": m.clock > 8.0 and m.place > 0}))
	await g.play(m)
	var b := box()
	b["runs"] = num("runs") + 1
	var at := int(got.get("place", 4))
	if got.get("raced", false) and not more.has("short"):
		if not b.get("best") is Dictionary: b["best"] = {}
		var was := float(b.best.get(str(i), 0.0))
		if was <= 0.0 or got.clock < was:
			b.best[str(i)] = snappedf(got.clock, 0.1)
			if was > 0.0: g.ui.toast("My best on %s" % DerbyGames.HILLS[i][0], "%.1f seconds. It was %.1f. The bath's getting WARMER." % [got.clock, was], UI.GREEN)
	if at == 1:
		b["wins"] = num("wins") + 1
		if i not in firsts():
			b["firsts"] = firsts() + [i]
			G.cred += 2
	Flyer.tell("derby", {"won": true, "key": str(i), "who": cart().tub, "n": 5 - at})
	return at


func race(i: int) -> int:
	_on = true
	g.lock()
	var all := hills()
	var at := await down(i)
	if at == 1:
		_prize()
		if firsts().size() >= DerbyGames.HILLS.size() and "dy_helmet" not in G.owned:
			G.owned.append("dy_helmet")
			g.ui.toast("They've given me a HELMET", "For all five hills. It's in the closet.", UI.GREEN)
	g.loose()
	_on = false
	var who: String = ["Some Kid", "Dolores"].pick_random()
	if at == 1: await talk([["Mavis", Fresh.of(["First! In THAT!", "Well, I'll be. The bath wins.", "He's done it! Somebody stop him, he can't!"]) if cart().tub == "tub" else "First! What IS that thing?"], [who, RACERS[who][4]]])
	else: await talk([["Mavis", ["Second! Lovely! Watch the pond!", "Third! That's a ribbon! It's a small ribbon.", "Fourth. But look who's behind you."][at - 2]], ["Norb", Fresh.of(["The hill was LEANING.", "I was carrying more HAT than they were.", "I'd have won if it had been UP."])]])
	if hills() > all: g.ui.toast("Another hill's open", "%s. %s" % [DerbyGames.HILLS[hills() - 1][0], DerbyGames.HILLS[hills() - 1][8]], UI.AMBER)
	G.save()
	return at


func _prize() -> void:
	if num("parts") >= PRIZES.size(): return
	var q: Array = PRIZES[num("parts")]
	box()["parts"] = num("parts") + 1
	g.ui.toast("Won: %s" % [DerbyGames.TUBS, DerbyGames.WHEELS, DerbyGames.NOSES][q[0]][q[1]][0].to_lower(), "It's on the bench, for the cart.", UI.GREEN)


## Three hills, the same three people, and points.
func long_way() -> bool:
	_on = true
	g.lock()
	var l: Array = range(DerbyGames.HILLS.size())
	l.shuffle()
	l = l.slice(0, 3)
	var who: Array = field(0).map(func(q: Array) -> String: return q[0])
	var now := {"Norb": 0, who[0]: 0, who[1]: 0, who[2]: 0}
	await talk([["Mavis", "Three hills, one after another. %s, then %s, then %s. No going home in between." % l.map(func(i: int) -> String: return DerbyGames.HILLS[i][0])], [who[2], RACERS[who[2]][2]]])
	for r in 3:
		var at := await down(l[r], who)
		var was := now.duplicate()
		now["Norb"] += POINTS[at - 1]
		var rest: Array = range(4).filter(func(i: int) -> bool: return i != at - 1).map(func(i: int) -> int: return POINTS[i])
		var order := who.duplicate() # the good ones come higher, mostly
		order.sort_custom(func(m: String, n: String) -> bool: return RACERS[m][0] * 10.0 + absf(sin(hash(m + str(r)))) * 0.5 > RACERS[n][0] * 10.0 + absf(sin(hash(n + str(r)))) * 0.5)
		for i in 3: now[order[i]] += rest[i]
		await g.play(QuizGames.Board.new({"title": "AFTER %s" % String(DerbyGames.HILLS[l[r]][0]).to_upper(), "rows": now.keys().map(func(n: String) -> Array: return [n, was[n], now[n], n == "Norb"]), "foot": "Next: %s" % DerbyGames.HILLS[l[r + 1]][0] if r < 2 else ""}))
	var won: bool = now["Norb"] >= now.values().max()
	if won:
		box()["cups"] = num("cups") + 1
		if num("cups") == 1: G.cred += 3
		_prize()
	Flyer.tell("long", {"won": won})
	g.loose()
	_on = false
	await talk([["Mavis", "All the way down! NORB! There's no cup, we used it for the gravy, but there's a HANDSHAKE."], [who[2], RACERS[who[2]][4]]] if won else [[who[2], RACERS[who[2]][3]], ["Norb", "It's not about winning. It's about how I was ROBBED."]])
	G.save()
	return won


## Bringing Thirteen down, last and very gently.
func thirteen(first := false) -> float:
	if not first and await ask(["Bring Thirteen down, with Elmer", "Leave it be"]) != 0: return 0.0
	var says: Array = SAYS if first else [[0.1, "Elmer: Like soup."], [0.4, "Elmer: %s" % Fresh.of(["My wife knitted that cushion.", "You've got a good slow foot.", "I had a nap here in '88."])], [0.75, "Norb: They're WAVING."]]
	var m := DerbyGames.Run.new({"hill": 0, "short": 0.38, "slow": true, "cart": {"tub": "13", "wheels": "pram", "nose": "x"}, "says": says})
	var got := {}
	m.over.connect(func(_k: float) -> void: got.merge({"hits": m.hits, "whole": m.d >= float(m.h.get("long", 1e9))}))
	var k: float = await g.play(m)
	if got.get("whole", false) and int(got.hits) == 0: box()["gentle"] = true
	if not first:
		await talk([["Elmer", "Not a bump. You could've iced a cake." if box().get("gentle", false) and int(got.get("hits", 1)) == 0 else "Bit quick. But they liked it."], ["Mavis", "LAST! Cart Thirteen!"]])
		G.save()
	return k


# ================================================================ how it goes

func _steps() -> Array:
	var cast := func() -> void: if G.place == HILL: people(g.place)
	return [
	{"id": "dy_in", "aside": true, "no_cases": true, "place": HILL, "spot": "gate", "turn": 0.0, "hour": 14.0, "title": ["GRAVY HILL, 2 PM.", "Cart 13"], "goal": "Get in the derby", "sub": "I can't chase a ghost cart on FOOT. I'll have to sign up. She's got a clipboard.", "at": "@Mavis", "need": ["dy_told"],
		"cast": cast,
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "That's a HILL."], ["Kiran", "Yeah. It's mostly hill."]]),
		"on": {
			"@Mavis": func() -> void:
				await talk([["Mavis", "Name?"], ["Norb", "Norb Plunkett. I'm here about Cart THIRTEEN."], ["Mavis", "Everybody is, hon. You racing, or standing in the way?"], ["Norb", "Who DRIVES it?"], ["Mavis", "Nobody. It's on the list when I get here, and it's last when I go home. I've got a stamp for it."], ["Norb", "And you've never LOOKED?"], ["Mavis", "I've got forty kids and nine ducks to look at."],
					["Mavis", "You're number twenty four. Get your cart right at the bench, then come to the line."]])
				s.done("dy_told"),
			"@Elmer": func() -> void: await talk([["Elmer", "Don't mind me. I'm just the hay."], ["Norb", "Have you seen who's in THIRTEEN?"], ["Elmer", "Can't say I have. And I've been here since the first one."]]),
			"@Trent": func() -> void: await talk([["Trent", "Norm. Is that a bathtub?"], ["Norb", "It's a RACING bath."]]),
			"@Dolores": func() -> void: await talk([["Dolores", "Is there somebody in Thirteen? I've always been in front of it, dear. I couldn't tell you."]]),
			"@Some Kid": func() -> void: await talk([["Some Kid", "It's a ghost. My cousin touched it and he got a COLD."], ["Norb", "FINALLY. A witness."]]),
			"@Kiran": func() -> void: await talk([["Kiran", "There's a plug in it. I don't know what it does if you pull it."]])}},

	{"id": "dy_race", "aside": true, "no_cases": true, "place": HILL, "back": "gate", "goal": "Get the cart ready, then get to the line", "sub": "The bench first. Then the big red arch. Then DOWN.", "at": func() -> String: return "dy_line" if G.did("dy_built") else "dy_bench", "need": ["dy_built", "dy_raced"],
		"cast": cast,
		"on": {
			"dy_bench": func() -> void:
				await build()
				s.done("dy_built"),
			"dy_line": func() -> void:
				if not G.did("dy_built"):
					g.bark("Bench first. The front's only on with HOPE.")
					return
				await talk([["Mavis", "Feet in, elbows in! Ready!"], ["Norb", "How do I STOP?"], ["Mavis", "GO!"]])
				g.lock()
				var at := await down(0, ["Some Kid", "Trent", "Dolores"], {"short": 0.85})
				if at == 1: _prize()
				g.loose()
				await talk([["Mavis", ["FIRST! The BATH! Somebody turn the taps OFF!", "Second! In a BATHTUB!", "Third! That's a ribbon!", "Fourth! Good and careful!"][at - 1]], ["Norb", "Why's everybody still HERE? Why's nobody going HOME?"], ["Mavis", "Shh. Thirteen's still coming."],
					["Norb", "...That was SEVEN MINUTES. It came down like a LEAF. And it stopped right on the line."], ["Norb", "And there's NOBODY IN IT. I'm going to look. While it's still WARM."]])
				s.done("dy_raced")}},

	{"id": "dy_look", "aside": true, "no_cases": true, "place": HILL, "back": "gate", "goal": "Look in Cart 13, and find out whose it is", "sub": "It's by the hay. Somebody must have left something in it. A CLUE. Or a FOOT.", "at": func() -> String: return "@Elmer" if G.did("dy_seen") else "dy_13", "need": ["dy_seen", "dy_elmer"],
		"cast": cast,
		"on": {
			"dy_13": func() -> void:
				await talk([["Norb", "There's a cushion. A LONG one. Somebody's knitted it."], ["Norb", "There's a thermos. It's still hot. Ghosts don't have TEA. I've looked into it."], ["Norb", "And the brakes are worn right through. New ones, on top of old ones, on top of OLD ones. It's been braked ALL THE WAY DOWN."], ["Norb", "And there's hay. In the cushion. In the shape of a MAN."], ["Norb", "...Who's got hay on him?"]])
				s.done("dy_seen"),
			"@Elmer": func() -> void:
				if not G.did("dy_seen"):
					await talk([["Elmer", "Nice run. You want to lean before the bend, not during."]])
					return
				await talk([["Norb", "You LIE DOWN in it."], ["Elmer", "..."], ["Elmer", "Forty six years. You're the first one who's looked in the cushion."], ["Norb", "I'm THOROUGH. WHY?"], ["Elmer", "Can't talk now, son. There's the second heat, and Thirteen's down for it. And my back's gone. I can't work the brake."], ["Norb", "So it doesn't RACE."], ["Elmer", "It's got to. It's got to come in last."], ["Norb", "..."], ["Elmer", "I don't suppose you can go SLOWLY?"], ["Norb", "I've been sitting DOWN for eleven years. For THIS."]])
				s.done("dy_elmer")}},

	{"id": "dy_slow", "aside": true, "no_cases": true, "place": HILL, "back": "gate", "goal": "Get in Cart 13", "sub": "With Elmer. All the way down, and not a bit faster than we have to.", "at": "dy_13", "need": ["dy_last"],
		"cast": cast,
		"on": {
			"dy_13": func() -> void:
				await talk([["Elmer", "Down holds it back. Go around the holes. If it's over fifteen, my back'll tell you."], ["Norb", "Do I have to lie DOWN?"], ["Elmer", "Not you, son. You're the brake."]])
				await thirteen(true)
				await talk([["Mavis", "Cart Thirteen! LAST!"], ["Norb", "They're CHEERING. They didn't cheer like that for whoever WON."], ["Elmer", "No. They don't."], ["Norb", "But why do you DO it?"], ["Elmer", "You used to have a laundry basket, didn't you?"], ["Norb", "...How do you know about the LAUNDRY BASKET?"], ["Elmer", "Ask your mother, son. I've got hay to pick up."]])
				s.done("dy_last")},
		"after": func() -> void:
			box()["open"] = true
			g.ui.toast("Kiran's van", "It's outside Circuit Barn. It goes to Gravy Hill, any time I like. There's more hills. There's more WHEELS.", UI.AMBER)
			await g.ui.fade(1.0, 0.7)
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


# ================================================================ the robot

static func robot(g: Game) -> void:
	var c := Derby.new(g.story)
	for n: String in DerbyGames.ACTUALLY: if n.length() > 52: push_error("ROBOT FAILED: too long to say on a hill: " + n)
	for i in DerbyGames.HILLS.size():
		for n in 20:
			var h := DerbyGames.hill(i)
			if h.on.is_empty() or h.on.any(func(p: Array) -> bool: return p[2] not in DerbyGames.THINGS or p[0] < 60.0 or p[0] > h.long): push_error("ROBOT FAILED: something's wrong with %s" % h.name)
	box()["open"] = true
	await g.go("pudding", "circuit")
	if not g.place.things.has("bd_van"): push_error("ROBOT FAILED: no van")
	await g.go(HILL, "gate")
	for i in DerbyGames.HILLS.size():
		if hills() != i + 1: push_error("ROBOT FAILED: %d hills, not %d" % [hills(), i + 1])
		await c.race(i)
	if "dy_helmet" not in G.owned or not medal("dy_hills"): push_error("ROBOT FAILED: five hills, and no hat")
	for i in 5: await c.long_way()
	if not medal("dy_long") or have().any(func(l: Array) -> bool: return l.size() < 4): push_error("ROBOT FAILED: not everything's on the bench: %s" % [have()])
	for t: String in DerbyGames.TUBS:
		cart()["tub"] = t
		await g.go("pudding", "circuit")
		await g.go(HILL, "gate")
	for n in 5:
		box()["runs"] = n
		people(g.place)
		for who: String in g.place.folk.keys(): if who != "Mavis": await hello(g.story, who)
	for id: String in ["dy_bench", "dy_mine", "dy_board", "dy_13", "dy_line", "dy_van"]: await g.story.use(id)
	if G.place != "pudding": push_error("ROBOT FAILED: stuck on the hill")
	for k: String in ["best", "firsts"]: # and after it's been saved, and all the numbers have come back with a dot in
		box()[k] = JSON.parse_string(JSON.stringify(box().get(k, {} if k == "best" else [])))
	if firsts() != range(5) and firsts().size() != 5 or 2 not in firsts(): push_error("ROBOT FAILED: forgot which hills")

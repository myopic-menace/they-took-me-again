class_name LittleTown
extends RefCounted
## The Little Town: the County Model Railroad Society's open weekend. It's all of Pudding Falls, at one to eighty seven, and there's a him in it.
## It runs from the case "littletown", from chapter two on. Afterwards Kiran's van (bigdays.gd) goes there.
## The small games are in littletown_games.gd. Extras.box("littletown"): open, best (game -> score), shift (how many he's worked), where (where the little him went).
## The better he does, the more there is to see on the layout: see BITS.

const ASIDES := ["ry"]
const HALL := "ry_hall"
const NAMES := {"Gordon": "ffb8a0", "Winnie": "a8e0a0", "Lionel": "a8c8f0", "Pete": "e8dcb8"}
const LOOKS := {
	"Gordon": {"skin": "e0ae90", "hair": "d8d4cc", "hair_style": "ring", "beard": "tache", "top": "2a3a5a", "coat": "2a3a5a", "legs": "2a3048", "tie": "a83a32", "hat": "cap", "hat_c": "2a3a5a", "belly": 0.8, "tall": 1.02},
	"Winnie": {"skin": "7a5038", "hair": "d8d4cc", "hair_style": "afro", "top": "6a9a4a", "pat": 4, "legs": "5a4a3a", "apron": "e8e0c8", "glasses": "3a6a4a", "belly": 0.4, "tall": 0.92},
	"Lionel": {"skin": "e8c4ac", "hair": "4a3a2e", "hair_style": "short", "top": "e0e4e8", "legs": "4a4a54", "tie": "3a5a8a", "glasses": "20242a", "tall": 1.16},
	"Pete": {"skin": "d8a488", "hair": "8a8078", "hair_style": "short", "beard": "full", "top": "8a7a5a", "legs": "4a4238", "belly": 0.3, "tall": 0.98},
}
const PLACES := {HALL: {"door": "door", "zoom": 12.0, "clock": "ALL TRAINS ON TIME", "notes": [[17, 25, "The door"], [17, 12, "Pudding Falls (small)"], [5, 8, "The signal box"], [29, 8, "Pete's bench"], [29, 20, "Tea. Real size"]]}}
const MEDALS := {"ry_map": ["On The Map", "I'm three quarters of an INCH. I've checked the hat.", "See the open weekend through, at the Little Town."], "ry_shift": ["Station Master", "It's a real whistle. I'm not allowed to BLOW it.", "Work all five shifts in the signal box."]}
const CASES := [
	{"id": "littletown", "from": 2, "sticker": "eye", "post": ["ENTIRE TOWN FOUND IN HALL", "It has been there since 1962, says man in cap", "A complete copy of Pudding Falls, the size of a parking space, was opened to visitors this weekend. \"We update it Thursdays,\" said the Society. Residents came to look for themselves. Several asked to be made thinner."], "title": "The Other Pudding Falls", "lead": "There's ANOTHER one. Another whole Pudding Falls. It's got my street. It's got my HOUSE. And somebody's been keeping it up to date.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran sold somebody nine hundred very small LIGHT BULBS. He's at Circuit Barn.", "talk": [["Norb", "Nine hundred bulbs, Kiran. The size of a LENTIL. Who's it for?"], ["Kiran", "It's the model railroad guys. They've got, like, the whole town in there."], ["Norb", "WHAT whole town?"], ["Kiran", "This one. It's got the Barn. It's got me out front, with the broom."], ["Norb", "How do they know you've got a BROOM?"], ["Kiran", "...I never thought about that."], ["Norb", "They're WATCHING us, Kiran. They're watching us, and then they're making us very SMALL."], ["Kiran", "It's their open weekend. There's cake."]], "story": "ry_open"}],
		"at": "cork", "place": "basement", "hint": "It goes on The Board. Next to the MAP. It's a better map.", "talk": [["Norb", "Every street. Every lamp. They've even got the pothole. They've got the pothole in the right MOOD."], ["Norb", "So why would four people build a whole town, that they already LIVE in?"]],
		"q": ["To plan an INVASION", "To have one where the trains run on time", "So nobody gets left out of it"], "right": 2,
		"wrong": ["It's one to eighty seven. They'd have to invade us one SHOE at a time.", "The 4:15's never been on time. There's a CAT.", ""],
		"after": [["Norb", "I thought somebody was watching my window so they'd know when I was OUT."], ["Norb", "He was on the last bus. He saw a light on. He thought, there's another one who can't sleep. And he went home and painted me."], ["Norb", "Three quarters of an inch. He'd done the BUTTONS."], ["Norb", "..."], ["Norb", "I've been on somebody's map for nine years. And I've been down here the whole time, thinking I was HIDING."]],
		"truth": "If you leave a light on, somebody sees it. That's all watching IS, mostly. It's somebody on a bus, being glad you're up.", "end": "There's a bench on the little Main Street, under the clock. It isn't on the real one. There's a plate on it, the size of a crumb. I used three magnifying glasses. \"RESERVED. N.P. 1991.\""},
]
const JOBS := [["ry_j1", "Look round: the signal box", "Lionel's got levers. He's got a CHART. I've never wanted anything so much.", "@Lionel"], ["ry_j2", "Look round: Pete's bench", "There's a man putting people down with TWEEZERS.", "ry_bench"], ["ry_j3", "Look round: last week's photograph", "Winnie says things keep MOVING. She says it like it's nothing.", "@Winnie"]]
const ASKS := [["ry_a1", "Who put me in there? Ask Gordon", "He's got the cap. It goes to the TOP.", "@Gordon"], ["ry_a2", "Who put me in there? Ask Lionel", "He measures things. Has he measured ME?", "@Lionel"], ["ry_a3", "Who put me in there? Ask Winnie", "She did my hedge. She got the dead bit RIGHT.", "@Winnie"]]
const SHIFTS := ["Monday, the quiet one", "Tuesday, with a parade", "Wednesday, gravy day", "Thursday, everybody's late", "Friday, all of it"]
## Little things that turn up on the layout as he gets better at it: [what it is, where, what he says].
const BITS := [
	["cow", -4.9, 1.7, "There's a cow on the line. She's got a TICKET."],
	["stand", 1.9, 1.5, "A tender stand! It's got a little sign! \"TENDERS. VERY SMALL.\""],
	["goose", -1.6, 2.7, "It's a goose. It's a quarter of an inch, and I STILL don't like it."],
	["saucer", 4.4, -1.6, "There's a flying saucer over the water tower. It's on a WIRE. Or that's what they want me to think."],
	["van", -3.0, -1.75, "It's Kiran's van! It says \"WEEKENDS\". You need a glass to see it."],
	["mom", -5.2, -1.0, "That's Mom, with the wash. She's hung up my OTHER coat."],
	["castle", -5.75, 2.65, "The Realm. It's a very small castle. So it's exactly like the BIG one."],
	["steve", 3.2, 2.75, "There's Regular Steve, standing in a hedge. He's looking UP. He's the only one who is."],
	["hats", 0.4, -1.8, "It's a hat shop. There's eleven hats in the window. One's a trilby. ...They KNOW."],
	["band", -0.4, 1.2, "There's a brass band. If you put your ear down, you can hear GORDON, humming."],
]
const TALK := {
	"Gordon": [[["Gordon", "Forty one years I drove a bus. It never once ran on time. Then I built one that does."], ["Norb", "And does it?"], ["Gordon", "There's a cat."]], [["Gordon", "Don't lean on the county."]], [["Gordon", "My wife said it was the trains or her. So we made her a bakery. She's in it Thursdays."]]],
	"Winnie": [[["Winnie", "That oak took me nine evenings. It's a bath sponge."], ["Norb", "What about the grass?"], ["Winnie", "That's a different bath sponge."]], [["Winnie", "I used to do the real gardens, for the city. These ones stay how you left them."], ["Norb", "Is that BETTER?"], ["Winnie", "It's quieter."]]],
	"Lionel": [[["Lionel", "One to eighty seven."], ["Norb", "What is?"], ["Lionel", "Everything. If it's done properly."]], [["Lionel", "That man there is one to eighty SIX."], ["Norb", "Does he KNOW?"], ["Lionel", "I've put him behind a bush."]]],
	"Pete": [[["Pete", "..."], ["Norb", "..."], ["Norb", "This is NICE."], ["Pete", "Mm."]], [["Pete", "I did your friend's jacket again. He'd got a new pen."], ["Norb", "You SAW that?"], ["Pete", "It was a good pen."]], [["Pete", "I don't talk much. I look."]]],
	"Kiran": [[["Kiran", "I found me! I'm sweeping! I look, like, really dedicated."]], [["Kiran", "There's a tiny Circuit Barn and it's got a tiny sale on. It's ending Sunday. It's always ending Sunday."]]],
	"Regular Steve": [[["Regular Steve", "I LIKE THIS TOWN. YOU CAN SEE ALL OF IT AT ONCE. THAT IS THE USUAL WAY."], ["Norb", "The usual way for WHO?"], ["Regular Steve", "BIRDS. THE USUAL WAY FOR BIRDS."]]]}

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("littletown")
static func medal(id: String) -> bool: return box().get("open", false) if id == "ry_map" else id == "ry_shift" and int(box().get("shift", 0)) >= SHIFTS.size()
static func steps(st: Story) -> Array: return LittleTown.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
static func best(k: String) -> float: return float((box().get("best", {}) as Dictionary).get(k, 0.0))
## How many of the BITS are out: two for each game he's got the hang of, and one for the shifts.
static func bits() -> int:
	if not box().get("open", false): return 0
	var n := 0
	for k: String in ["people", "changed", "cat", "cab"]: n += (1 if best(k) >= 0.6 else 0) + (1 if best(k) >= 0.85 else 0)
	return mini(n + int(box().get("shift", 0)) / 2, BITS.size())


func say(who: String, words: String) -> void: await s.say(who, words)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)
func ask(l: Array) -> int: return await BigDays.new(s).ask(l)


# ================================================================ the hall

static func place(key: String, p: Place) -> void:
	if key != HALL: return
	p.size_up(HALL, 34, 28, Color("5a6a48"), 6)
	p.tune = "cozy"
	p.ground(0, 26, 34, 2, Color("8a8a84"), 7)
	p.house("hall", 2, 2, 30, 23, {"c": "a8583f", "p": 13, "rc": "4a4238", "roof": "flat"})
	p.room("hall", "The Hall", 2, 2, 30, 23, Color("a8845a"), 1, Color("c8c0a0"), 0)
	p.door(17, 25, 0, {"id": "ry_door", "name": "The Hall", "c": "3a5a8a"})
	p.spots = {"door": Vector3(17.5, 0, 22.8), "town": Vector3(17.0, 0, 17.6), "bench": Vector3(27.6, 0, 9.6), "box": Vector3(6.4, 0, 9.6)}
	p.put("ry_layout", 17.0, 12.0, 0, {}, u("ry_layout", "Pudding Falls", "", {"reach": 6.6}))
	p.put("ry_sign", 17.0, 2.14, 0, {}, {"free": true}).set_meta("wall", true)
	p.put("ry_box", 4.6, 7.6, 60, {}, u("ry_box", "The signal box", "", {"reach": 2.0}))
	p.put("ry_bench", 29.2, 7.4, 300, {}, u("ry_bench", "Pete's bench", "", {"reach": 2.0}))
	p.put("ry_photo", 9.6, 3.0, 0, {}, u("ry_photo", "Last week's photograph", "", {"reach": 1.7}))
	p.put("ry_cab", 24.4, 18.2, 200, {}, u("ry_cab", "The 4:15", "", {"reach": 1.8}))
	p.put("ry_basket", 6.2, 18.6, 30, {}, u("ry_basket", "A Weather Event", "", {"reach": 1.7}))
	p.put("ry_cake", 28.6, 20.6, 90, {}, u("ry_tea", "Tea and cake", "The cake's shaped like a train. Nobody's cut it. Nobody wants to be the one who cuts the ENGINE."))
	for q: Array in [[5.0, 14.0, 90, "The Hall", "It's a model of this hall. With a model in it. With a TINY... I'm going to sit down.", "a8583f"], [29.6, 13.4, 270, "Ohio", "\"OHIO, 1:87.\" It's an empty board. There's a card. \"NOBODY COULD CONFIRM IT.\"", "8a8a84"], [14.6, 3.2, 0, "The mall, 1989", "They've done the fountain. They've done the food court. You can smell the CINNAMON. No. That's Gordon.", "b87aa0"], [19.6, 3.2, 0, "The lake", "It's resin. There's a sign, the size of a tooth. \"NO MONSTER\". So they know about it TOO.", "4a8ab0"]]: p.put("ry_dio", q[0], q[1], q[2], {"c": q[5]}, u("ry_d_%d" % int(q[0]), q[3], q[4]))
	for i in 10: p.put("chair", 8.4 + (i % 5) * 1.3, 20.2 + (i / 5) * 1.5, 180)
	p.put("rug", 17.5, 22.6, 0, {}, {"free": true})
	p.put("plant", 3.2, 23.6)
	p.put("plant", 30.8, 23.6)
	p.put("table", 28.6, 17.6, 90, {}, u("ry_book", "The visitors' book", "\"VERY SMALL.\" \"LOVELY AND SMALL.\" \"WHERE IS THE BATHROOM.\" \"I FOUND MY DAD.\""))
	p.put("ry_flags", 17.0, 7.0, 0, {}, {"free": true})
	p.put("ry_shelf", 24.6, 2.9, 0, {}, u("ry_shelf", "Spare parts", "Forty jars. \"DOGS.\" \"BIGGER DOGS.\" \"MEN, SITTING.\" \"HEDGE.\""))
	for x: float in [5.0, 13.0, 21.0, 29.0]:
		for z: float in [7.0, 18.0]: p.put("tube", x, z, 0, {"lc": "ffe8c0", "e": 0.95, "r": 8.5}, {"free": true})
	for q: Array in [[5.0, 26.8], [28.6, 26.8]]: p.put("car", q[0], q[1], 90, {"c": "6a7a5a"}, {"free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("ry_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var grey := Color("a8a49c"); var dark := Color("2a2628"); var wood := Color("8a6440"); var card := Color("e8dcc0")
	match kind:
		"ry_layout":
			m.size = v.call(12.6, 1.0, 6.4)
			m.box(v.call(0, 0.82, 0), v.call(12.6, 0.16, 6.4), wood, 1).box(v.call(0, 0.915, 0), v.call(12.4, 0.05, 6.2), Color("6f9a4a"), 6)
			for x: float in [-6.0, -2.0, 2.0, 6.0]:
				for z: float in [-2.9, 2.9]: m.box(v.call(x, 0.38, z), v.call(0.14, 0.76, 0.14), wood)
			m.box(v.call(0, 0.55, 3.22), v.call(12.6, 0.5, 0.03), Color("3a5a8a"), 15).say(v.call(0, 0.56, 3.25), z0, "PUDDING FALLS. POPULATION: YOU", 0.3, Color("ffe8b0"), "title")
			for z: float in [-0.35, 1.65]: m.box(v.call(0, 0.945, z), v.call(9.6, 0.012, 0.36), Color("5a5a5e"))
			for x: float in [-3.0, 0.9, 3.9]: m.box(v.call(x, 0.947, 0.65), v.call(0.3, 0.012, 2.3), Color("5a5a5e"))
			for i in 84: # the line, all the way round
				var q := on_line(i / 84.0)
				m.at(v.call(q.x, 0.945, q.y), v.call(0, rad_to_deg(-q.z), 0)).box(z0, v.call(0.05, 0.02, 0.26), Color("6a4e36")).box(v.call(0, 0.02, 0.07), v.call(0.36, 0.02, 0.02), Color("c0c4c8")).box(v.call(0, 0.02, -0.07), v.call(0.36, 0.02, 0.02), Color("c0c4c8")).at()
			var cols := [Color("c86a4a"), Color("d8b04a"), Color("8ab0c0"), Color("e8e0d0"), Color("b87aa0"), Color("6aa07a")]
			for i in 24: # everybody's house
				var x := -4.5 + (i % 8) * 1.28 + (0.1 if i % 3 else 0.0); var z: float = [-1.05, 0.35, 0.98][i / 8]
				var tall := 0.3 + (i * 7 % 5) * 0.05
				if absf(x + 3.0) < 0.42 or absf(x - 0.9) < 0.42 or absf(x - 3.9) < 0.42: x += 0.5
				m.box(v.call(x, 0.94 + tall / 2, z), v.call(0.5, tall, 0.36), cols[(i * 5) % 6]).box(v.call(x, 0.96 + tall, z), v.call(0.56, 0.06, 0.42), Color("5a3a34") if i % 2 else Color("4a4a54"))
				m.box(v.call(x - 0.12, 0.94 + tall * 0.55, z + 0.184), v.call(0.12, 0.1, 0.01), Color("ffe08a"), 0, 0.7).box(v.call(x + 0.13, 0.94 + 0.09, z + 0.184), v.call(0.1, 0.18, 0.01), dark)
			for i in 34: # a bath sponge, and a different bath sponge
				var a := i * 2.4
				var q := Vector2(cos(a) * (5.5 + (i % 3) * 0.2), sin(a) * (2.55 + (i % 2) * 0.28))
				m.cyl(v.call(q.x, 0.93, q.y), 0.02, 0.02, 0.12, wood).ball(v.call(q.x, 1.1, q.y), v.call(0.12, 0.14, 0.12), Color("4a8a3a") if i % 3 else Color("6aa04a"))
			for z: float in [-0.12, 0.12]: # the water tower, and the falls
				for x: float in [4.5, 4.74]: m.bar(v.call(x, 0.93, -1.7 + z), v.call(x, 1.4, -1.7 + z), 0.02, grey)
			m.cyl(v.call(4.62, 1.4, -1.7), 0.2, 0.2, 0.24, Color("e8e4d8"), 0, 0, 14).cyl(v.call(4.62, 1.64, -1.7), 0.22, 0.02, 0.14, Color("a83a32"), 0, 0, 14)
			m.box(v.call(-4.4, 1.2, -1.9), v.call(1.0, 0.55, 0.6), Color("7a746a"), 9).box(v.call(-4.4, 1.2, -1.58), v.call(0.34, 0.54, 0.04), Color("d8a060"), 0, 0.15).cyl(v.call(-4.4, 0.93, -1.3), 0.34, 0.34, 0.02, Color("d8a060"), 0, 0.1, 18)
			m.box(v.call(0.0, 1.02, 2.0), v.call(1.7, 0.1, 0.24), Color("c8b89a")).box(v.call(0.0, 1.26, 1.92), v.call(1.1, 0.05, 0.3), Color("3a6a5a")) # Main Street station
			for x: float in [-0.5, 0.5]: m.bar(v.call(x, 1.06, 1.92), v.call(x, 1.26, 1.92), 0.02, dark)
		"ry_dio": # a little one, on legs, under a lamp
			m.size = v.call(1.7, 1.1, 1.0)
			var c := Color(o.get("c", "8a8a84"))
			m.box(v.call(0, 0.86, 0), v.call(1.7, 0.12, 1.0), wood, 1).box(v.call(0, 0.94, 0), v.call(1.6, 0.05, 0.9), c.lerp(Color("6f9a4a"), 0.5))
			for x: float in [-0.75, 0.75]:
				for z: float in [-0.4, 0.4]: m.box(v.call(x, 0.4, z), v.call(0.08, 0.8, 0.08), wood)
			if c != Color("8a8a84"): # there's nothing in Ohio
				m.box(v.call(-0.1, 1.1, -0.1), v.call(0.9, 0.3, 0.4), c).box(v.call(-0.1, 1.27, -0.1), v.call(0.98, 0.05, 0.48), dark)
				for i in 4: m.box(v.call(-0.4 + i * 0.2, 1.08, 0.105), v.call(0.1, 0.1, 0.01), Color("ffe08a"), 0, 0.7).ball(v.call(0.55, 1.03, -0.3 + i * 0.2), v.call(0.09, 0.11, 0.09), Color("4a8a3a"))
			m.box(v.call(0, 0.86, 0.52), v.call(0.5, 0.1, 0.02), card)
		"ry_cake": # nobody wants to be the one who cuts the engine
			m.size = v.call(1.8, 0.9, 1.0)
			m.box(v.call(0, 0.78, 0), v.call(1.8, 0.08, 1.0), Color("f0ece0"), 15)
			for x: float in [-0.8, 0.8]:
				for z: float in [-0.4, 0.4]: m.box(v.call(x, 0.38, z), v.call(0.08, 0.76, 0.08), wood)
			for i in 3: m.soft(v.call(-0.42 + i * 0.34, 0.92, 0.1), v.call(0.3, 0.2, 0.22), 0.04, [Color("6a9a5a"), Color("6a9a5a"), Color("c8483a")][i]).box(v.call(-0.42 + i * 0.34, 1.03, 0.1), v.call(0.3, 0.03, 0.22), Color("fff4e8"))
			m.cyl(v.call(0.34, 1.04, 0.1), 0.03, 0.04, 0.12, Color("5a3a28"), 0, 0, 8).cyl(v.call(-0.6, 0.82, -0.28), 0.16, 0.13, 0.22, Color("8a5a4a"), 0, 0, 14).bar(v.call(-0.46, 0.94, -0.28), v.call(-0.32, 1.02, -0.28), 0.03, Color("8a5a4a"))
			for i in 4: m.cyl(v.call(-0.2 + i * 0.22, 0.82, -0.3), 0.05, 0.065, 0.1, Color("e8e4dc"), 0, 0, 10)
		"ry_flags": # from one side of the hall to the other
			m.size = z0
			var was := v.call(-14.6, 4.3, 0) as Vector3
			for i in range(1, 25):
				var x := -14.6 + i * 29.2 / 24.0
				var now: Vector3 = v.call(x, 4.3 - (1.0 - pow(fmod(i / 24.0 * 2.0, 1.0) * 2.0 - 1.0, 2.0)) * 0.7 if i % 12 else 4.3, 0)
				m.bar(was, now, 0.02, card)
				var a := was.lerp(now, 0.2); var b := was.lerp(now, 0.8); var tip := (a + b) / 2.0 + Vector3(0, -0.5, 0)
				var c: Color = [Color("d8483a"), Color("e8c040"), Color("4a8ad8"), Color("5aa85a")][i % 4]
				m.quad(a, b, tip, tip, c).quad(b, a, tip, tip, c)
				was = now
		"ry_train":
			m.size = z0
			var c := Color(o.get("c", "b8402e"))
			m.box(v.call(0, 0.1, 0), v.call(0.42, 0.16, 0.18), c).box(v.call(0, 0.19, 0), v.call(0.44, 0.03, 0.2), dark)
			if o.get("front", false): m.cyl(v.call(0.12, 0.2, 0), 0.03, 0.04, 0.1, dark, 0, 0, 8).ball(v.call(0.22, 0.1, 0), v.call(0.03, 0.03, 0.03), Color("fff4c0"), 0, 0.9)
			else:
				for z: float in [-0.093, 0.093]:
					for x: float in [-0.12, 0.0, 0.12]: m.box(v.call(x, 0.12, z), v.call(0.07, 0.06, 0.01), Color("ffe8a0"), 0, 0.6)
		"ry_norb": # three quarters of an inch, but he's easier to see like this
			m.size = z0
			m.cyl(z0, 0.07, 0.07, 0.02, Color("5a7a4a"), 0, 0, 12).box(v.call(0, 0.12, 0), v.call(0.09, 0.18, 0.07), Color("2b2a30")).ball(v.call(0, 0.25, 0), v.call(0.045, 0.045, 0.045), Color("ecc4aa")).cyl(v.call(0, 0.27, 0), 0.075, 0.075, 0.012, dark, 0, 0, 12).cyl(v.call(0, 0.28, 0), 0.045, 0.04, 0.05, dark, 0, 0, 12)
		"ry_bit": _bit(o.get("which", "cow"), m)
		"ry_sign":
			m.size = v.call(10.0, 1.4, 0.1)
			m.box(v.call(0, 3.0, 0), v.call(9.6, 1.2, 0.08), Color("2a4a3a"), 15).say(v.call(0, 3.1, 0.05), z0, "COUNTY MODEL RAILROAD SOCIETY", 0.5, Color("ffe08a"), "title").say(v.call(0, 2.66, 0.05), z0, "PLEASE DO NOT TOUCH. PLEASE DO NOT BREATHE HARD", 0.2, card)
		"ry_box":
			m.size = v.call(2.6, 1.6, 1.0)
			m.box(v.call(0, 0.55, 0), v.call(2.6, 1.1, 0.9), Color("3a6a5a"), 1).box(v.call(0, 1.13, 0), v.call(2.7, 0.08, 1.0), wood)
			for i in 6: m.bar(v.call(-1.0 + i * 0.4, 1.16, 0.1), v.call(-1.0 + i * 0.4, 1.66, 0.28 if i % 2 else -0.06), 0.05, grey).ball(v.call(-1.0 + i * 0.4, 1.7, 0.29 if i % 2 else -0.07), v.call(0.08, 0.08, 0.08), [Color("d8483a"), Color("e8c040"), Color("4a8ad8")][i % 3])
			m.say(v.call(0, 0.62, 0.46), z0, "LEVERS", 0.34, card, "title").say(v.call(0, 0.3, 0.46), z0, "NOT A TOY", 0.16, card)
		"ry_bench":
			m.size = v.call(2.8, 1.0, 1.1)
			m.box(v.call(0, 0.86, 0), v.call(2.8, 0.1, 1.1), wood, 1)
			for x: float in [-1.25, 1.25]:
				for z: float in [-0.44, 0.44]: m.box(v.call(x, 0.42, z), v.call(0.1, 0.84, 0.1), wood)
			for i in 12: m.box(v.call(-1.1 + (i % 6) * 0.2, 1.0, -0.2 + (i / 6) * 0.22), v.call(0.05, 0.16, 0.05), [Color("4a6a9a"), Color("c85a7a"), Color("e8b03a"), Color("5a8a5a")][i % 4]).ball(v.call(-1.1 + (i % 6) * 0.2, 1.11, -0.2 + (i / 6) * 0.22), v.call(0.035, 0.035, 0.035), Color("e0b090"))
			m.bar(v.call(0.7, 0.9, -0.3), v.call(0.5, 1.6, -0.2), 0.05, grey).bar(v.call(0.5, 1.6, -0.2), v.call(0.3, 1.5, 0.2), 0.05, grey).cyl(v.call(0.28, 1.4, 0.22), 0.16, 0.08, 0.14, Color("d8a040"), 0, 0.2, 12).light(v.call(0.2, 1.3, 0.3), Color("ffe0a0"), 0.6, 2.6)
			for i in 4: m.cyl(v.call(0.7 + i * 0.16, 0.91, 0.3), 0.06, 0.06, 0.11, [Color("d8483a"), Color("4a8ad8"), Color("f0ece0"), Color("3a3a40")][i], 0, 0, 10)
		"ry_photo":
			m.size = v.call(2.2, 1.9, 0.3)
			for x: float in [-0.9, 0.9]: m.box(v.call(x, 0.9, 0), v.call(0.08, 1.8, 0.08), wood)
			m.box(v.call(0, 1.35, 0.04), v.call(2.2, 1.3, 0.06), card).box(v.call(0, 1.4, 0.08), v.call(1.9, 0.9, 0.02), Color("6f9a4a")).say(v.call(0, 0.8, 0.09), z0, "LAST WEEK", 0.16, dark, "title")
			for i in 10: m.box(v.call(-0.78 + (i % 5) * 0.39, 1.22 + (i / 5) * 0.4, 0.1), v.call(0.22, 0.18, 0.02), [Color("c86a4a"), Color("d8b04a"), Color("8ab0c0"), Color("b87aa0")][i % 4])
		"ry_cab":
			m.size = v.call(1.5, 1.3, 0.8)
			m.box(v.call(0, 0.5, 0), v.call(1.4, 1.0, 0.7), Color("b8402e")).box(v.call(0, 1.04, 0), v.call(1.5, 0.08, 0.8), dark).cyl(v.call(-0.3, 1.08, 0), 0.22, 0.2, 0.08, grey, 0, 0, 16).bar(v.call(-0.3, 1.16, 0), v.call(-0.12, 1.24, 0.16), 0.05, dark).ball(v.call(0.35, 1.12, 0.05), v.call(0.09, 0.07, 0.09), Color("ffd040")).say(v.call(0, 0.6, 0.36), z0, "4:15", 0.42, Color("ffe08a"), "title")
		"ry_basket":
			m.size = v.call(1.4, 0.6, 1.1)
			m.cyl(z0, 0.6, 0.7, 0.3, Color("a87a4a"), 15, 0, 18).cyl(v.call(0, 0.24, 0), 0.6, 0.6, 0.05, Color("c84a5a"), 0, 0, 18).soft(v.call(-0.06, 0.44, 0), v.call(0.8, 0.36, 0.56), 0.18, Color("d88a4a"))
			m.ball(v.call(0.36, 0.66, 0.2), v.call(0.23, 0.21, 0.21), Color("e09a58")).ball(v.call(0.44, 0.6, 0.38), v.call(0.08, 0.06, 0.06), Color("f8e8d0")).ball(v.call(0.45, 0.63, 0.44), v.call(0.025, 0.02, 0.02), Color("d87a8a"))
			for x: float in [0.22, 0.5]: m.cyl(v.call(x, 0.8, 0.18), 0.085, 0.005, 0.18, Color("d88a4a"), 0, 0, 5).bar(v.call(x + 0.03, 0.69, 0.38), v.call(x + 0.1, 0.69, 0.385), 0.018, dark) # he's asleep
			for i in 4: m.box(v.call(-0.32 + i * 0.13, 0.62, 0), v.call(0.05, 0.02, 0.4), Color("a8602e"))
			for i in 6: m.ball(v.call(-0.42 + i * 0.11, 0.36 + (0.03 if i == 5 else 0.0), 0.36 + sin(i * 0.6) * 0.06), v.call(0.09, 0.075, 0.075), Color("d88a4a") if i % 2 else Color("a8602e"))
		"ry_shelf":
			m.size = v.call(3.0, 1.9, 0.5)
			for y: float in [0.1, 0.7, 1.3, 1.85]: m.box(v.call(0, y, 0), v.call(3.0, 0.06, 0.45), wood)
			for x: float in [-1.47, 1.47]: m.box(v.call(x, 0.95, 0), v.call(0.06, 1.9, 0.45), wood)
			for i in 27: m.cyl(v.call(-1.28 + (i % 9) * 0.32, 0.13 + (i / 9) * 0.6, 0.02), 0.1, 0.1, 0.28, [Color("6aa04a"), Color("d8b04a"), Color("c86a4a"), Color("8ab0c0"), Color("e8e0d0")][(i * 3) % 5], 0, 0, 10)
		_: return false
	return true


## The little things he's earned.
static func _bit(which: String, m: Kit.Mesher) -> void:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var dark := Color("2a2628"); var red := Color("d8483a")
	m.size = z0
	match which:
		"cow":
			m.box(v.call(0, 0.14, 0), v.call(0.26, 0.13, 0.12), Color("f4f0e8")).box(v.call(0.16, 0.2, 0), v.call(0.09, 0.09, 0.09), Color("f4f0e8")).box(v.call(-0.05, 0.15, 0), v.call(0.09, 0.135, 0.125), dark)
			for x: float in [-0.09, 0.09]: m.box(v.call(x, 0.04, 0), v.call(0.03, 0.08, 0.1), Color("f4f0e8"))
		"stand":
			m.box(v.call(0, 0.1, 0), v.call(0.36, 0.2, 0.2), Color("e8b03a")).box(v.call(0, 0.42, 0), v.call(0.42, 0.04, 0.28), red)
			for x: float in [-0.16, 0.16]: m.bar(v.call(x, 0.2, 0.08), v.call(x, 0.42, 0.08), 0.015, dark)
			m.box(v.call(0, 0.54, 0), v.call(0.36, 0.16, 0.02), Color("fff4d8")).say(v.call(0, 0.55, 0.012), z0, "TENDERS", 0.08, red, "title")
		"goose": m.ball(v.call(0, 0.08, 0), v.call(0.09, 0.06, 0.06), Color("f8f8f0")).bar(v.call(0.06, 0.1, 0), v.call(0.09, 0.22, 0), 0.025, Color("f8f8f0")).ball(v.call(0.1, 0.23, 0), v.call(0.03, 0.03, 0.03), Color("f8f8f0")).box(v.call(0.14, 0.225, 0), v.call(0.05, 0.02, 0.03), Color("e8902a"))
		"saucer": m.ball(v.call(0, 1.0, 0), v.call(0.26, 0.06, 0.26), Color("b8c4ca")).ball(v.call(0, 1.05, 0), v.call(0.11, 0.09, 0.11), Color("8af0a0"), 0, 0.6).bar(v.call(0, 0.0, -0.3), v.call(0, 1.0, 0), 0.008, dark)
		"van": m.box(v.call(0, 0.14, 0), v.call(0.4, 0.2, 0.18), Color("d8b050")).box(v.call(0, 0.15, 0), v.call(0.26, 0.08, 0.19), Color("6a3a9a")).box(v.call(0.19, 0.18, 0), v.call(0.03, 0.08, 0.15), Color("8ab0c0"))
		"mom":
			m.bar(v.call(-0.3, 0, 0), v.call(-0.3, 0.3, 0), 0.02, dark).bar(v.call(0.3, 0, 0), v.call(0.3, 0.3, 0), 0.02, dark).bar(v.call(-0.3, 0.29, 0), v.call(0.3, 0.29, 0), 0.008, Color("f0ece0"))
			for i in 4: m.box(v.call(-0.18 + i * 0.12, 0.22, 0), v.call(0.08, 0.13, 0.01), [dark, Color("f0c8d8"), Color("f8f4e8"), Color("8ab0d8")][i])
			m.box(v.call(0.05, 0.1, 0.12), v.call(0.09, 0.18, 0.07), Color("d87aa8")).ball(v.call(0.05, 0.23, 0.12), v.call(0.045, 0.045, 0.045), Color("ecc4aa"))
		"castle":
			m.box(v.call(0, 0.13, 0), v.call(0.5, 0.26, 0.06), Color("a8a49c"))
			for x: float in [-0.3, 0.3]: m.cyl(v.call(x, 0, 0), 0.09, 0.08, 0.36, Color("a8a49c"), 0, 0, 10).cyl(v.call(x, 0.36, 0), 0.11, 0.005, 0.18, Color("8a3a4a"), 0, 0, 10)
		"steve": m.box(v.call(0, 0.13, 0), v.call(0.1, 0.2, 0.07), Color("8a8a6a")).ball(v.call(0, 0.27, 0), v.call(0.05, 0.05, 0.05), Color("d8c8a0")).ball(v.call(-0.12, 0.08, 0.05), v.call(0.14, 0.1, 0.1), Color("4a8a3a")).ball(v.call(0.12, 0.08, 0.05), v.call(0.14, 0.09, 0.1), Color("5a9a4a"))
		"hats":
			m.box(v.call(0, 0.17, 0), v.call(0.56, 0.34, 0.3), Color("6a3a5a")).box(v.call(0, 0.14, 0.153), v.call(0.42, 0.14, 0.01), Color("ffe8a0"), 0, 0.7).box(v.call(0, 0.4, 0.1), v.call(0.6, 0.12, 0.03), Color("fff4d8")).say(v.call(0, 0.4, 0.118), z0, "HATS", 0.1, dark, "title")
			for i in 5: m.box(v.call(-0.16 + i * 0.08, 0.1, 0.162), v.call(0.05, 0.015, 0.01), dark)
		"band":
			for i in 6: m.box(v.call(-0.25 + i * 0.1, 0.1, 0.05 * (i % 2)), v.call(0.06, 0.16, 0.05), red).ball(v.call(-0.25 + i * 0.1, 0.21, 0.05 * (i % 2)), v.call(0.035, 0.035, 0.035), Color("e0b090")).ball(v.call(-0.22 + i * 0.1, 0.15, 0.05 * (i % 2) + 0.05), v.call(0.03, 0.03, 0.03), Color("ffd040"), 0, 0.3)


## Where the line is, 0 to 1 all the way round: x, z, and which way it's pointing.
static func on_line(k: float) -> Vector3:
	const X := 5.1; const Z := 2.3; const R := 1.3 # a rectangle with round corners
	var a := 2.0 * (X - R); var b := 2.0 * (Z - R); var c := R * PI / 2.0
	var d := fposmod(k, 1.0) * (2.0 * a + 2.0 * b + 4.0 * c)
	for side in 4:
		var l := a if side % 2 == 0 else b
		var turn := side * PI / 2.0
		var out := Vector2(X - R, Z - R) if side % 2 == 0 else Vector2(Z - R, X - R) # half the length of this side, and how far out it is
		if d < l: # along the straight
			var p := Vector2(-out.x + d, -out.y - R).rotated(turn)
			return Vector3(p.x, p.y, turn)
		d -= l
		if d < c: # and round the corner
			var p := (Vector2(out.x, -out.y) + Vector2(0, -R).rotated(d / R)).rotated(turn)
			return Vector3(p.x, p.y, turn + d / R)
		d -= c
	return Vector3(-(X - R), -Z, 0.0)


static func people(p: Place) -> void:
	if p.key != HALL: return
	for n: String in p.folk.keys(): p.drop(n)
	for q: Array in [["Gordon", 17.0, 17.0, 180], ["Winnie", 11.6, 4.6, 200], ["Lionel", 7.0, 9.4, 240], ["Pete", 27.4, 8.4, 120], ["Kiran", 24.6, 21.6, 160], ["Regular Steve", 25.4, 13.6, 270]]:
		if q[0] == "Pete" or G.step_id != "ry_pete": p.person(q[0], q[1], q[2], q[3])
	if not p.has_meta("ry_trains"):
		var l: Array = []
		for i in 4: l.append(p.put("ry_train", 17.0, 14.2, 0, {"c": "b8402e" if i == 0 else "3a6a5a", "front": i == 0}, {"free": true, "y": 0.96}))
		p.set_meta("ry_trains", l)
	# the little him
	for n: Node in p.get_meta("ry_me", []): n.queue_free()
	var where := int(box().get("where", 0)) if box().get("open", false) else 0 if not G.did("ry_cat") else -1
	if where >= 0:
		var q: Vector2 = [Vector2(-3.55, 0.72), Vector2(0.3, 2.0), Vector2(0.5, -1.45)][where]
		p.set_meta("ry_me", [p.put("ry_norb", 17.0 + q.x, 12.0 + q.y, 0, {}, {"free": true, "y": 0.94 if where != 1 else 1.07})])
	else: p.set_meta("ry_me", [])
	for i in bits():
		if p.has_meta("ry_bit%d" % i): continue
		p.set_meta("ry_bit%d" % i, true)
		p.put("ry_bit", 17.0 + BITS[i][1], 12.0 + BITS[i][2], 0, {"which": BITS[i][0]}, {"free": true, "y": 0.94})


## The trains go round. They've been going round since 1962.
static func tick(g: Game, _dt: float) -> void:
	if G.place != HALL or not g.place or not g.place.has_meta("ry_trains"): return
	var l: Array = g.place.get_meta("ry_trains")
	var at := fposmod(Time.get_ticks_msec() / 1000.0 / 24.0, 1.0)
	for i in l.size():
		var q := on_line(fposmod(at - i * 0.019, 1.0))
		(l[i] as Node3D).position = Vector3(17.0 + q.x, 0.96, 12.0 + q.y)
		(l[i] as Node3D).rotation.y = -q.z


static func verb(id: String) -> String:
	return {"ry_layout": "Look for yourself", "ry_box": "Take a shift", "ry_bench": "Pick up the tweezers", "ry_photo": "Find what's changed", "ry_cab": "Drive the 4:15", "ry_basket": "Get the cat off the town", "ry_door": "Ride home"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	if id not in ["ry_layout", "ry_box", "ry_bench", "ry_photo", "ry_cab", "ry_basket", "ry_door"]: return false
	var c := LittleTown.new(st)
	if id == "ry_door":
		if G.step_id.begins_with("ry_"): c.g.bark("I'm not leaving. I'm still IN there.")
		else: await st._travel("pudding", "circuit")
		return true
	if G.step_id.begins_with("ry_"): # one thing at a time
		c.g.bark({"ry_layout": "There's the bakery. There's the bus. There's a man with a ladder. What's he looking AT?", "ry_basket": "\"A WEATHER EVENT\". It's on his bowl.", "ry_cab": "It says \"DRIVERS ONLY\". It's so small. It's so OFFICIAL."}.get(id, "I'll ask first. They've got tweezers."))
		return true
	match id:
		"ry_layout": await c.look()
		"ry_box": await c.shift()
		"ry_bench": await c.again("people", "Pete's people")
		"ry_photo": await c.again("changed", "What's changed")
		"ry_cab": await c.again("cab", "The 4:15")
		"ry_basket":
			var two := best("cat") >= 0.6
			var i := await c.ask(["Just the one", "Both of them", "Not now"]) if two else 0
			if i == 0: await c.again("cat", "A Weather Event")
			elif i == 1: await c.again("cats", "Two Weather Events", "cat", {"cats": 2})
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != HALL or not TALK.has(who): return false
	var l: Array = TALK[who]
	var n := int(G.looked.get("ry_t_" + who, 0))
	G.looked["ry_t_" + who] = n + 1
	await LittleTown.new(st).talk(l[n % l.size()])
	return true


## What's new on the table, one thing each time he leans over it.
func look() -> void:
	var n := bits()
	var i := int(G.looked.get("ry_look", 0))
	G.looked["ry_look"] = i + 1
	var l: Array = [["There I am, in my window. The light's ON.", "There I am, on the platform. I look like I'm GOING somewhere.", "There I am, outside the hats. There's a man behind me. I'm in a LINE."][clampi(int(box().get("where", 0)), 0, 2)]]
	for k in n: l.append(BITS[k][3])
	await talk([["Norb", l[i % l.size()]]])
	if n < BITS.size() and i % l.size() == 0: await talk([["Gordon", "There's more to come. You get the trains right, and Pete paints. That's how it works here."]])


## One of them again, for a better score, and something new on the table.
func again(which: String, called: String, game := "", o := {}) -> void:
	var b := box()
	if not b.get("best") is Dictionary: b["best"] = {}
	var had := bits()
	var k: float = snappedf(await g.play(LittleGames.play(which if game == "" else game, o)), 0.01)
	var was := float(b["best"].get(which, 0.0))
	b["best"][which] = maxf(was, k)
	Flyer.tell("town", {"key": which, "n": roundi(k * 100)})
	Sound.play("win" if k > was else "good")
	g.ui.toast("%s: %d" % [called, roundi(k * 100)], "A record! Gordon's written it in the BOOK." if k > was else "Best: %d" % roundi(was * 100), UI.AMBER)
	_new(had)


func _new(had: int) -> void:
	if bits() > had:
		people(g.place)
		await talk([["Pete", "I made you something."], ["Norb", BITS[bits() - 1][3]]])
	G.save()


## The signal box: five shifts, and then the holiday timetable, which doesn't stop.
func shift() -> void:
	var b := box()
	var n := int(b.get("shift", 0))
	var l := range(mini(n + 1, SHIFTS.size())).map(func(i: int) -> String: return SHIFTS[i] + ("" if i < n else "  (next)"))
	if n >= SHIFTS.size(): l.append("The holiday timetable. It doesn't END")
	var i := await ask(l + ["Not now"])
	if i < 0 or i >= l.size(): return
	var had := bits()
	var m := LittleGames.play("box", {"i": i})
	var k := await g.play(m)
	if i == 5:
		var sent: int = roundi(k * 100.0)
		var was := int(b.get("holiday", 0))
		b["holiday"] = maxi(was, sent)
		g.ui.toast("The holiday timetable: %d trains" % sent, "A record. Lionel's sat DOWN." if sent > was else "Best: %d" % was, UI.AMBER)
	elif k < 0.7: await talk([["Lionel", "%d in a hundred." % roundi(k * 100)], ["Norb", "Is that GOOD?"], ["Lionel", "I'd want seventy. They've got jobs to go to."]])
	else:
		await talk([["Lionel", ["A quiet day, well kept.", "The parade wasn't even late.", "Not a drop spilled.", "Everybody's late, but to the RIGHT place.", "...I've nothing to say. That's never happened."][i]]])
		if i == n:
			b["shift"] = n + 1
			g.ui.toast("Shifts worked: %d of %d" % [n + 1, SHIFTS.size()], SHIFTS[n + 1] + " is next." if n + 1 < SHIFTS.size() else "I'm the STATION MASTER. There's a holiday timetable now.", UI.AMBER)
	_new(had)


# ================================================================ how it goes

func _after(l: Array) -> String:
	for q: Array in l:
		if not G.did(q[0]): return q[3]
	return l[-1][3]


func _asked(flag: String, l: Array) -> void:
	if G.did(flag):
		await talk([["Norb", "I'll be BACK."]])
		return
	await talk(l)
	s.done(flag)


func _steps() -> Array:
	return [
	{"id": "ry_open", "aside": true, "no_cases": true, "place": HALL, "spot": "door", "turn": 180.0, "hour": 10.0, "title": ["THE OLD GRANGE HALL, SATURDAY.", "The Other Pudding Falls"], "goal": "Find who's in charge", "sub": "There's a man in a cap. There's always a man in a CAP.", "goals": [["ry_in", "Find who's in charge", "There's a man in a cap. There's always a man in a CAP.", "@Gordon"]] + JOBS, "need": ["ry_in", "ry_j1", "ry_j2", "ry_j3"], "at": func() -> String: return _after([["ry_in", "", "", "@Gordon"]] + JOBS),
		"run": func() -> void:
			g.ui.fade(0.0, 0.9)
			await talk([["Norb", "It's all HERE. That's the diner. That's the bus. That's the POTHOLE."], ["Kiran", "They got the pothole really good."], ["Norb", "Don't touch ANYTHING. We might be connected to it."]]),
		"on": {
			"@Gordon": func() -> void:
				if G.did("ry_in"):
					await hello(s, "Gordon")
					return
				await talk([["Gordon", "Welcome to Pudding Falls! Mind the lake."], ["Norb", "Who's this FOR?"], ["Gordon", "How do you mean?"], ["Norb", "Who are you REPORTING to?"], ["Gordon", "There's a newsletter."], ["Norb", "..."], ["Gordon", "We're one pair of hands short, if you'd like a go. Levers, tweezers, or spotting what's wrong. That's all it is, really. That's all of it."], ["Norb", "I'll do all three. I'll see how DEEP it goes."]])
				s.done("ry_in"),
			"@Lionel": func() -> void:
				if G.did("ry_j1") or not G.did("ry_in"):
					await hello(s, "Lionel")
					return
				await talk([["Lionel", "Four towns. Three levers. Every train is painted for where it's going."], ["Norb", "And what happens if one goes WRONG?"], ["Lionel", "It arrives somewhere else."], ["Norb", "Like PEOPLE."], ["Lionel", "...I'd never thought of that. Please don't lean."]])
				var k := await g.play(LittleGames.play("box", {"i": 0}))
				if k >= 0.7: box()["shift"] = maxi(int(box().get("shift", 0)), 1)
				await talk([["Lionel", "That's better than Gordon's first day."], ["Norb", "What did GORDON do?"], ["Lionel", "He sent a wedding to a quarry."]] if k >= 0.7 else [["Lionel", "Well. Everybody's somewhere."], ["Norb", "That's all anybody can ASK."]])
				s.done("ry_j1"),
			"ry_bench": func() -> void: await _bench(),
			"@Pete": func() -> void: await _bench(),
			"@Winnie": func() -> void:
				if G.did("ry_j3") or not G.did("ry_in"):
					await hello(s, "Winnie")
					return
				await talk([["Winnie", "We take a photograph every week. Then on Thursday we walk round the real one, and see what's different."], ["Norb", "You walk round the TOWN? Writing things DOWN?"], ["Winnie", "Somebody paints a door, we paint a door. Would you check it for me, hon? My eyes are only good for hedges."]])
				await g.play(LittleGames.play("changed"))
				await talk([["Winnie", "You're good at this."], ["Norb", "I've been noticing things since I was NINE."], ["Winnie", "And you never missed one?"], ["Norb", "Not a SINGLE...", ], ["Norb", "...Winnie. Whose house is that?"]])
				s.done("ry_j3")},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "ry_who", "aside": true, "no_cases": true, "place": HALL, "spot": "town", "turn": 180.0, "hour": 14.0, "goal": ASKS[0][1], "sub": ASKS[0][2], "goals": ASKS, "need": ["ry_a1", "ry_a2", "ry_a3"], "at": func() -> String: return _after(ASKS),
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([["Norb", "That's Spoon Lane. That's MY hedge. That's my basement window. It's got a LIGHT in it."], ["Norb", "And that's..."], [null, "tick"], ["Norb", "That's ME. I'm THREE QUARTERS OF AN INCH. I'm at my DESK."], ["Kiran", "Aw. You've got a little hat."], ["Norb", "Nobody's SEEN that, Kiran. Nobody's seen me at my desk. It's one in the morning, in there. I can tell by my SHOULDERS."], ["Norb", "Somebody in this room's been WATCHING me."]]),
		"on": {
			"@Gordon": func() -> void: await _asked("ry_a1", [["Norb", "WHO PUT ME IN THE WINDOW?"], ["Gordon", "I do trains, son. I don't do people."], ["Norb", "Then who DOES people?"], ["Gordon", "Well, they sort of turn up. I came in one Thursday and there was my wife, outside the bakery. With the good coat on."], ["Gordon", "She'd been gone two years, by then."], ["Norb", "..."], ["Gordon", "I never asked. I didn't want him to stop."]]),
			"@Lionel": func() -> void: await _asked("ry_a2", [["Norb", "Have you been MEASURING me?"], ["Lionel", "I checked your trilby. It's correct to a fifth of a millimeter."], ["Norb", "It's a TRILBY. You KNEW."], ["Lionel", "It says so underneath. In pencil. You'd need a glass."], ["Norb", "Who WROTE it?"], ["Lionel", "He's got very small handwriting. I'd look for somebody with very small handwriting."]]),
			"@Winnie": func() -> void: await _asked("ry_a3", [["Norb", "You did my HEDGE."], ["Winnie", "I did. It's got a dead bit. I felt bad for it."], ["Norb", "And who did ME?"], ["Winnie", "You've been in that window nine years, hon. I dust you."], ["Norb", "You DUST me?"], ["Winnie", "Every Thursday. Just the hat."]])},
		"after": func() -> void:
			await talk([["Regular Steve", "EXCUSE ME. THERE IS A VERY LARGE ANIMAL DOWNTOWN."], [null, "meow"], ["Gordon", "Oh no. It's a Weather Event."], ["Norb", "A WHAT?"], ["Gordon", "That's his name. We had to put something in the log."], ["Winnie", "Not the bakery. Somebody get the red dot!"]])
			await g.play(LittleGames.play("cat"))
			G.flags["ry_cat"] = true
			await g.ui.fade(1.0, 0.5)},

	{"id": "ry_gone", "aside": true, "no_cases": true, "place": HALL, "spot": "town", "turn": 180.0, "hour": 16.2, "title": ["AFTER THE WEATHER EVENT.", "Missing"], "goal": "Tell Gordon somebody's missing", "sub": "It's ME. I'm missing. I'm not in my WINDOW.", "at": "@Gordon", "need": ["ry_drove"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([["Winnie", "Two chimneys and a fence. We've had worse. We've had a toddler."], ["Norb", "Wait. The light's on, but there's nobody IN it."], ["Norb", "I've been TAKEN."], ["Kiran", "Again?"]]),
		"on": {
			"@Gordon": func() -> void:
				if G.did("ry_drove"): return
				await talk([["Gordon", "He'll have been knocked off. They turn up. I found the mayor in my sandwich."], [null, "hoot"], ["Regular Steve", "THE SMALL ONE IS ON THE ROOF OF THE TRAIN."], ["Norb", "I'm on the 4:15! I'm on the ROOF of the 4:15!"], ["Gordon", "It'll throw him, on the bend by the carpet. Somebody's got to bring it in gently."], ["Norb", "Give me the CONTROLS."], ["Gordon", "Nobody drives the 4:15 but me."], ["Norb", "Gordon. It's ME up there."], ["Gordon", "..."], ["Gordon", "She pulls to the left."]])
				var k := await g.play(LittleGames.play("cab"))
				await talk([["Gordon", "That's the smoothest she's ever run." if k > 0.7 else "Well, he's still got his hat on. That's what we'll put in the log."], ["Norb", "He's all right. He's holding ON."], ["Norb", "...He's looking at the station. He's never BEEN to the station."]])
				s.done("ry_drove"),
			"@Pete": func() -> void: await talk([["Pete", "..."], ["Norb", "He's gone very PALE."]])},
		"after": func() -> void: await g.ui.fade(1.0, 0.8)},

	{"id": "ry_pete", "aside": true, "no_cases": true, "place": HALL, "spot": "bench", "turn": 60.0, "hour": 20.5, "title": ["EVERYBODY'S GONE HOME.", "The Man With The Tweezers"], "goal": "Talk to Pete", "sub": "He's got very small HANDWRITING.", "at": "@Pete", "need": ["ry_done"],
		"cast": func() -> void:
			if G.place == HALL: people(g.place),
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "They've left the little lights on. You can see everybody's KITCHEN."]]),
		"on": {"@Pete": _pete, "ry_bench": _pete},
		"after": func() -> void:
			box()["open"] = true
			g.ui.toast("Kiran's van", "It's outside Circuit Barn. It goes to the Little Town, any time. It goes to the BIG one as well.", UI.AMBER)
			await g.ui.fade(1.0, 0.7)
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


func _bench() -> void:
	if G.did("ry_j2") or not G.did("ry_in"):
		await hello(s, "Pete")
		return
	await talk([["Pete", "..."], ["Norb", "Are those PEOPLE?"], ["Pete", "Mm."], ["Norb", "Can I..."], ["Pete", "Hold your breath. They blow over."]])
	var k := await g.play(LittleGames.play("people"))
	await talk([["Pete", "That's good. That's a good bride." if k > 0.6 else "He's upside down. That's all right. Some people are."], ["Norb", "How many have you DONE?"], ["Pete", "All of them."]])
	s.done("ry_j2")


func _pete() -> void:
	if G.did("ry_done"): return
	await talk([["Norb", "It was YOU. You did me."], ["Pete", "Mm."], ["Norb", "WHY? Who SENT you?"], ["Pete", "I drove the night bus. The 9. Twenty six years."], ["Pete", "There's nobody on it, after one. You just drive round in the dark. And everybody's asleep."], ["Pete", "And there was this one window."], ["Norb", "..."], ["Pete", "Every night. I'd come round the corner of Spoon Lane, and I'd think, please be on. And it was always on."], ["Pete", "So I wasn't the only one up."], ["Norb", "I thought that bus was following me."], ["Pete", "It sort of was."], [null, "tick"], ["Norb", "I used to look up, when it went by. I used to think, there he goes. I never knew there was a HE."], ["Pete", "I'm retired now. So I leave yours on for me."], ["Norb", "..."], ["Pete", "Here. You've had a big day. Where do you want to go?"]])
	var i := await ask(["Back in my window", "On the platform, with everybody", "In line, at the hat shop"]) if not g.robot else 1
	i = clampi(i, 0, 2)
	box()["where"] = i
	await talk([
		[["Norb", "Back in the window. Somebody might be going BY."], ["Pete", "Mm."], ["Pete", "I'll do you a new bulb."]],
		[["Norb", "On the platform. Next to that lady with the dog."], ["Pete", "She's nice. She's waiting for the 4:15."], ["Norb", "She'll be there a WHILE."], ["Pete", "That's why I put a bench."]],
		[["Norb", "Is there a LINE, at the hat shop?"], ["Pete", "There can be."], [null, "tick"], ["Pete", "There. You're second."], ["Norb", "...Who's FIRST?"], ["Pete", "Me."]]][i])
	await talk([["Norb", "Pete? You've not done a YOU. Not a proper one. I looked."], ["Pete", "Nobody sees the driver."], ["Norb", "Give me the TWEEZERS."]])
	s.done("ry_done")


# ================================================================ the robot

static func robot(g: Game) -> void:
	for w: String in ["box", "people", "changed", "cat", "cab"]:
		var m := LittleGames.play(w)
		g.ui.over.add_child(m)
		m.area = Rect2(200, 130, 880, 540)
		for i in 9000: # left alone, or with somebody asleep on the button
			if m.ended: break
			m.t += 0.03
			m.step(0.03)
			if w == "cab": m.gas = 0.5
		if not m.ended: push_error("ROBOT FAILED: %s never ends" % w)
		m.queue_free()
	box()["open"] = true
	box()["best"] = {"people": 0.9, "changed": 0.9, "cat": 0.9, "cab": 0.9}
	box()["shift"] = 5
	if bits() != BITS.size(): push_error("ROBOT FAILED: %d things on the table" % bits())
	await g.go("pudding", "circuit")
	await g.go(HALL, "door")
	if not g.place.has_meta("ry_bit9"): push_error("ROBOT FAILED: the table's bare")
	for id: String in ["ry_layout", "ry_box", "ry_bench", "ry_photo", "ry_cab", "ry_basket"]: await g.story.use(id)
	if G.place != HALL: push_error("ROBOT FAILED: not in the hall")
	await g.story.use("ry_door")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck in the Little Town")

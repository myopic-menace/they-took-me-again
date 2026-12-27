class_name Bots
extends RefCounted
## Robot Rumble, at the old roller rink. Kitchen things on wheels, hitting each other. Norb's is his mother's vacuum. She's called Susan.
## It runs from the case "rumble", from chapter two on. Afterwards Kiran's van (bigdays.gd) goes there, and there are five to beat and parts to win.

const ASIDES := ["bdb"]
const RINK := "bd_rumble"
const NAMES := {"Marv": "ffb060", "Trish": "8ad8e8", "Neville": "e8d090", "Ambrose": "c8b0f0", "Dolores": "ffa0c0"}
const LOOKS := {
	"Marv": {"skin": "e0ae90", "hair": "b8a898", "hair_style": "ring", "beard": "full", "top": "c87a3a", "legs": "4a4a54", "belly": 0.9, "hat": "cap", "hat_c": "3a3a44", "tall": 1.0},
	"Trish": {"skin": "7a5038", "hair": "1c1818", "hair_style": "pony", "top": "3a8a9a", "legs": "2a2a34", "glasses": "e8c040", "tall": 0.98},
	"Neville": {"skin": "e6c0a8", "hair": "8a7a6a", "hair_style": "short", "beard": "tache", "top": "e8e0c8", "legs": "6a5a48", "tie": "5a3a2a", "glasses": "2a2a2a", "tall": 1.05},
	"Ambrose": {"skin": "a8623c", "hair": "e0dcd6", "hair_style": "tufts", "top": "4a3478", "pat": 15, "legs": "3a3444", "belly": 0.7, "tall": 0.94},
	"Dolores": {"skin": "e4bfa6", "hair": "f0eeea", "hair_style": "bun", "dress": "c87a9a", "pat": 4, "glasses": "8a5a7a", "belly": 0.3, "tall": 0.84},
}
const PLACES := {RINK: {"door": "door", "zoom": 12.5, "clock": "RUMBLE NIGHT", "notes": [[20, 25, "The door"], [20, 13, "The PIT"], [5, 21, "The bench"], [34, 6, "Skate rental. Never closed"]]}}
const MEDALS := {"bdb_champ": ["Susan's Ribbon", "It's not mine. It's hers. I'm only holding it.", "Beat all five at Robot Rumble."], "bdb_open": ["Queen Of The Pit", "She's got a sash. It gets caught in her wheels.", "Win five in a row in the open pit."]}
## The open pit, once she's beaten all five. Anybody's machine, and something's always different about the floor.
const RULES := {
	"holes": ["THE HOLES MOVE", "Neville's put them on a timer."],
	"oil": ["SOMEBODY SPILLED THE NACHO CHEESE", "It's slippery, and it's warm."],
	"dark": ["LIGHTS OUT", "Trish leaned on the switch."],
	"heavy": ["HEAVY NIGHT", "Everybody's machine has had a big dinner."],
	"quick": ["THIRTY SECONDS", "The rink's got a birthday party at four."],
	"none": ["NO HOLES", "Somebody finally asked."]}
const NAMED := {"toast": ["BROWNED OFF", "CRUMB TRAY", "SETTING SEVEN", "THE BAGEL OF DOOM"], "dash": ["RAMPAGE", "DOORSTOP", "WEDGE ISSUE", "MIND THE STEP"], "spin": ["BEATEN EGG", "STIFF PEAK", "THE SPLATTER", "WHISKY BUSINESS"], "slow": ["SUNDAY ROAST", "STEW KNOWS", "THE LAST BEAN", "SLOW COOKER BY NAME"], "all": ["ISOSCELES", "HYPOTENUSE", "ACUTE ANGLE", "ANGLE GRIEVANCE"]}
const OWNERS := {
	"Marv": ["I found this one in the lost and found.", "Nobody's claimed her. I see why."], "Trish": ["Okay, I built this one angry.", "Okay. I'm less angry now."],
	"Neville": ["I made it out of a wedding present.", "Don't tell my wife."], "Ambrose": ["Low and slow. But I've turned the dial.", "I'll turn the dial back."],
	"Dolores": ["My grandson named him. He's four.", "I'll tell him he moved to a farm."], "Regular Steve": ["THIS IS MY MACHINE. I BOUGHT IT. IT WAS A FAN.", "IT IS A FAN AGAIN."]}
const CASES := [
	{"id": "rumble", "from": 2, "sticker": "toaster", "post": ["MACHINES SEEN FIGHTING", "Crowd of sixty \"cheered them on\"", "Kitchen appliances did battle at the old roller rink on Saturday. A toaster was thrown eleven feet. The winner, a vacuum cleaner, was returned to a house on Maple Street, where it did the stairs. Its owner's mother says it's never run better."], "title": "Rise Of The Machines", "lead": "Toasters are going missing. And mixers. And a perfectly good crockpot. They're not being stolen. They're being recruited.",
		"stops": [
			{"at": "microwave", "place": "pudding", "hint": "There's a gap on our kitchen counter, next to the microwave. That's where the TOASTER goes.", "talk": [["Norb", "It's gone. There's four little clean marks where it stood. And a wheel."], ["Norb", "And there's a note. \"GONE TO THE RINK. BACK BY NINE.\""], ["Norb", "..."], ["Norb", "The toaster left a note."], ["Norb", "Dot's mixer went on Wednesday. Gus's crockpot went Friday. Nobody's TAKING them. They're walking out."], ["Norb", "I need somebody on the inside. A machine I can trust. One that's never let me down."], ["Norb", "...I'll need my mother's vacuum."]], "story": "bdb_build"}],
		"at": "pc", "place": "basement", "hint": "Everybody on the forum wants the result. It's on the computer. Susan's charging. She's EARNED it.", "talk": [["Norb", "\"RUMBLE FINAL. WINNER:\" and then there's a box."]],
		"q": ["SUSAN", "MURDER TRIANGLE", "ME"], "right": 2,
		"wrong": ["She had him by the edge. Then I asked about a hinge. That's on MY record, not hers.", "He was in nine pieces, on a blanket. He looked very happy.", ""],
		"after": [["Norb", "They've written back already. \"Who's ME?\""], ["Norb", "\"Undefeated since the spring. Three foot two. In bed by eight.\""]],
		"truth": "The machines aren't rising. The worst one in the county's been driven all year by a four year old, under a table. He says \"vroom\". I've closed the file.", "end": "The toaster's home. It's got a dent, a ribbon, and a look in its eye. Mom says to give it a day before I put any bread near it."},
]
## What Susan can wear: name, what it says, then speed, grip, weight, bite, reach. Later ones are won.
const PARTS := [
	["ON THE FRONT", [["A spatula", "It flips. It was born to flip.", 0, 0, 0, 0.5, 1.0], ["A pizza wheel", "It's sharp. It's still got cheese on it.", 0, 0, 0, 1.0, 0.0], ["A hair dryer", "You don't have to touch them. You just make them uncomfortable.", 0, 0, 0, 0.2, 1.9], ["Mom's rolling pin", "It's been in the family for three fights.", 0, 0, 0.35, 0.9, 0.7]]],
	["ON THE OUTSIDE", [["Just Susan", "She's perfect as she is.", 0, 0, 0, 0, 0], ["A colander", "It's armor. It drains.", -0.1, 0, 0.4, 0, 0], ["A sofa cushion", "They'll bounce right off. So will she.", 0.05, -0.1, 0.25, 0, 0], ["A wok", "It's the wok of a king.", -0.05, 0.05, 0.55, 0, 0]]],
	["UNDERNEATH", [["Roller skates", "Fast. She can't stop. She doesn't WANT to.", 0.35, -0.3, 0, 0, 0], ["Chair wheels", "From my own chair. I'm standing for this.", 0, 0.15, 0, 0, 0], ["Mower wheels", "Slow. But she goes where she's going.", -0.15, 0.4, 0.2, 0, 0], ["Shopping cart wheels", "Three good ones. One with its own ideas.", 0.25, 0.1, 0.1, 0, 0]]]]
## Who's to beat: whose, the machine, colour, speed, weight, bite, trick, before, after.
const LADDER := [
	["Marv", "TOAST MALONE", "d8a060", 0.55, 0.9, 0.4, "toast", "He's a toaster. He's got two slots and one idea.", "He's browned. He'll be fine. He's just browned."],
	["Trish", "DOORMAT", "5aa0a8", 1.05, 0.7, 0.45, "dash", "She's a wedge. She gets under people. So do I.", "Okay, how much does that vacuum weigh?"],
	["Neville", "SIR WHISKS", "d8d8e0", 0.76, 0.85, 0.42, "spin", "He whisks. It's all in the name, really.", "Oh, well fought. He's not even stiff."],
	["Ambrose", "THE CROCKPOT", "8a5a4a", 0.6, 1.7, 1.0, "slow", "Eight hours on low. That's how long you'll be here.", "...She's lifted my lid."],
	["Dolores", "MURDER TRIANGLE", "d83a6a", 1.12, 1.15, 0.95, "all", "Oh, hello, dear. Don't mind him. He only wants to hurt you.", "Well! Isn't she a strong girl."]]
const TALK := {
	"Marv": [[["Marv", "I used to have toast. Now I've got a champion."], ["Norb", "What do you have for breakfast?"], ["Marv", "Bread."]], [["Marv", "He pops when he's happy. He pops when he's on fire. You learn the difference."]]],
	"Trish": [[["Trish", "I'm an accountant. I had to have ONE thing with a blade."]], [["Trish", "I built her in a weekend. Then I built her again for four years."]]],
	"Neville": [[["Neville", "I teach baking. We lost a lot of whisks to this."], ["Norb", "They didn't DIE for nothing."], ["Neville", "No. They died for third place."]], [["Neville", "He can also do a meringue."]]],
	"Ambrose": [[["Ambrose", "My wife said it was me or the crockpot."], ["Norb", "..."], ["Ambrose", "She's over there. She does the wiring."]], [["Ambrose", "There's a stew in him. For the weight. It's a good stew."]]],
	"Dolores": [[["Dolores", "Would you like a toffee, dear?"], ["Norb", "Is it a trick?"], ["Dolores", "It's a toffee."]], [["Dolores", "I used to knit. It's the same thing, really. You just go in and out until it's finished."]]],
	"Kiran": [[["Kiran", "I'm the announcer. I've got a mic and everything."], ["Norb", "What do you say?"], ["Kiran", "Mostly \"whoa\"."]]],
	"Regular Steve": [[["Regular Steve", "I HAVE COME TO SEE THE SMALL ONES FIGHT. IN MY TOWN, WHICH IS THIS TOWN, THE LARGE ONES DO IT."]]]}
const BOUTS := [["bdb_w1", "Get in the pit: Toast Malone", "He's Marv's. He's warm. He's got a grudge against bread.", "@Marv"], ["bdb_w2", "Get in the pit: Doormat", "She's flat, she's fast, and she says welcome.", "@Trish"]]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("bots")
static func medal(id: String) -> bool: return int(box().get("won", 0)) >= LADDER.size() if id == "bdb_champ" else id == "bdb_open" and int(box().get("open_best", 0)) >= 5
static func by(gentle: float, regular: float) -> float: return ConGames.by(gentle, regular)
static func steps(st: Story) -> Array: return Bots.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
static func play(which: String, o := {}) -> Mini: return {"build": Build, "pit": Pit}[which].new(o)
## Which three she's got on.
static func worn() -> Array: return (box().get("worn", [0, 0, 1]) as Array).map(func(v: Variant) -> int: return int(v))
## How many of each there are to pick from: two to start with, and one more as they're beaten.
static func have(row: int) -> int: return mini(2 + (int(box().get("won", 0)) + 2 - row) / 3 + (1 if row == 2 else 0), 4)
static func stat(i: int) -> float: # speed, grip, weight, bite, reach
	var w := worn()
	var n: float = [1.0, 0.6, 1.0, 0.25, 0.0][i]
	for r in 3: n += float(PARTS[r][1][clampi(w[r], 0, 3)][2 + i])
	return n


func say(who: String, words: String) -> void: await s.say(who, words)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)


# ================================================================ the rink

static func place(key: String, p: Place) -> void:
	if key != RINK: return
	p.size_up(RINK, 40, 30, Color("3a3a40"), 7)
	p.tune = "tense"
	p.house("rink", 2, 2, 36, 25, {"c": "8a5a7a", "p": 13, "rc": "4a4a52", "roof": "flat"})
	p.room("rink", "The Rink", 2, 2, 36, 25, Color("b8946a"), 1, Color("6a4a7a"), 8)
	p.door(20, 27, 0, {"id": "bdb_door", "name": "The Rink", "c": "c84a8a"})
	p.spots = {"door": Vector3(20.5, 0, 24.6), "pit": Vector3(20.0, 0, 19.4), "bench": Vector3(6.4, 0, 21.0)}
	p.put("bd_b_pit", 20.0, 12.0, 0, {}, u("bdb_pit", "The Pit", "", {"reach": 6.2}))
	p.put("bd_b_sign", 20.0, 2.14, 0, {}, {"free": true}).set_meta("wall", true)
	p.put("bd_b_bench", 5.0, 19.0, 90, {}, u("bdb_bench", "The bench", "", {"reach": 2.0}))
	p.put("bd_b_susan", 7.6, 17.6, 40, {}, u("bdb_susan", "Susan", "She's had a new belt. She's STANDING differently."))
	for q: Array in [[10.6, 8.6, "toast"], [31.6, 8.4, "mat"], [31.8, 15.6, "whisk"], [9.0, 13.2, "pot"], [27.4, 20.0, "tri"]]: p.put("bd_b_bot", q[0], q[1], q[0] * 23.0, {"sort": q[2]}, u("bdb_b_" + q[2], {"toast": "Toast Malone", "mat": "Doormat", "whisk": "Sir Whisks", "pot": "The Crockpot", "tri": "Murder Triangle"}[q[2]], {"toast": "He's set to seven.", "mat": "She says \"WELCOME\". She doesn't MEAN it.", "whisk": "He's got a little shield. It's a JAR lid.", "pot": "He smells like stew. He is stew.", "tri": "It's got eyes. They're buttons. She's sewn them on."}[q[2]]))
	p.put("bd_b_skates", 34.6, 4.4, 0, {}, u("bdb_skates", "Skate rental", "Four hundred skates. They're all a size six."))
	p.put("bd_b_stuff", 35.8, 21.6, 270, {}, u("bdb_lost", "Lost and found", "A glove. A smaller glove. Something under a sheet that says \"HELLO, N\"."))
	p.put("bleachers", 20.0, 4.6, 0, {}, u("bdb_seats", "The seats", "There's sixty people, on a Saturday, watching a toaster. I've never felt so at home."))
	p.put("vending", 3.0, 8.0, 90, {}, u("bdb_vend", "Vending machine", "I've told it to stay calm. I've told it it's not its fight."))
	for q: Array in [[8, 6, "ff8ad0", 1.0], [20, 12, "fff0d0", 1.7], [32, 6, "8ad0ff", 1.0], [8, 21, "ffe0b0", 0.9], [32, 21, "c0a0ff", 0.9], [20, 22, "ffd0a0", 0.9]]: p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 9.0}, {"free": true})
	for q: Array in [[6.0, 28.4], [30.0, 28.4]]: p.put("car", q[0], q[1], 90, {"c": "5a6a7a"})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("bd_b_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var grey := Color("a8a49c"); var dark := Color("2a2628"); var wood := Color("8a6440"); var steel := Color("b8c4ca")
	match kind:
		"bd_b_pit":
			m.size = v.call(11.0, 0.9, 7.6)
			m.box(v.call(0, 0.05, 0), v.call(10.8, 0.1, 7.4), Color("6a6e74"), 14)
			for x: float in [-5.4, 5.4]: m.box(v.call(x, 0.4, 0), v.call(0.2, 0.8, 7.4), Color("e8c040"))
			for z: float in [-3.7, 3.7]: m.box(v.call(0, 0.4, z), v.call(11.0, 0.8, 0.2), Color("e8c040"))
			for i in 11: m.box(v.call(-5.0 + i * 1.0, 0.4, 3.81), v.call(0.42, 0.8, 0.02), dark)
			m.cyl(v.call(3.4, 0.11, -1.6), 0.9, 0.9, 0.02, dark, 0, 0, 24).cyl(v.call(-3.4, 0.11, 1.6), 0.9, 0.9, 0.02, dark, 0, 0, 24).say(v.call(0, 0.12, 0), v.call(-90, 0, 0), "RUMBLE", 1.3, Color("f0e8d8"), "title")
			for i in 6: m.box(v.call(-3.8 + i * 1.5, 0.13, 2.4 - (i % 3) * 1.8), v.call(0.2, 0.04, 0.3), [Color("d8a060"), steel, Color("d83a6a")][i % 3])
		"bd_b_sign":
			m.size = v.call(9.0, 1.5, 0.1)
			m.box(v.call(0, 1.85, 0), v.call(9.0, 1.3, 0.08), Color("e8dcc0"), 15).say(v.call(0, 1.93, 0.05), z0, "ROBOT RUMBLE", 1.0, Color("c83a6a"), "title").say(v.call(0, 1.35, 0.05), z0, "PLEASE BRING YOUR OWN TAPE", 0.24, dark)
		"bd_b_bench":
			m.size = v.call(3.2, 1.0, 1.0)
			m.box(v.call(0, 0.86, 0), v.call(3.2, 0.1, 1.0), wood, 1)
			for x: float in [-1.45, 1.45]:
				for z: float in [-0.4, 0.4]: m.box(v.call(x, 0.42, z), v.call(0.1, 0.84, 0.1), wood)
			m.box(v.call(-1.1, 0.99, 0.1), v.call(0.5, 0.16, 0.36), Color("c83a32")).cyl(v.call(-0.4, 0.91, -0.1), 0.16, 0.16, 0.1, grey, 0, 0, 14).cyl(v.call(0.2, 0.91, 0.2), 0.24, 0.2, 0.05, steel, 0, 0, 16).bar(v.call(0.7, 0.96, -0.2), v.call(1.3, 0.96, 0.2), 0.05, dark).ball(v.call(1.2, 0.98, -0.25), v.call(0.1, 0.08, 0.1), Color("5ad07a"))
		"bd_b_susan": # an upright, with a face
			m.size = v.call(0.9, 1.6, 0.9)
			m.soft(v.call(0, 0.24, 0.16), v.call(0.8, 0.3, 0.56), 0.08, Color("c84a5a")).soft(v.call(0, 0.86, -0.14), v.call(0.42, 1.0, 0.32), 0.12, Color("e8dcc8")).bar(v.call(0, 1.3, -0.18), v.call(0, 1.75, -0.3), 0.06, grey).bar(v.call(-0.14, 1.75, -0.3), v.call(0.14, 1.75, -0.3), 0.07, dark)
			for x: float in [-0.18, 0.18]: m.ball(v.call(x, 0.3, 0.45), v.call(0.07, 0.08, 0.04), Color("fffdf4"), 0, 0.5).ball(v.call(x, 0.3, 0.485), v.call(0.03, 0.04, 0.02), dark).at(v.call(x * 2.1, 0.1, 0.1), v.call(0, 0, 90)).cyl(z0, 0.1, 0.1, 0.08, dark, 0, 0, 12).at()
			m.box(v.call(0, 0.24, 0.56), v.call(0.34, 0.03, 0.26), steel).say(v.call(0, 1.0, 0.03), z0, "SUSAN", 0.14, Color("a83a52"), "title")
		"bd_b_bot":
			m.size = v.call(1.0, 0.8, 1.0)
			for x: float in [-0.42, 0.42]:
				for z: float in [-0.28, 0.28]: m.at(v.call(x, 0.13, z), v.call(0, 0, 90)).cyl(v.call(0, -0.04, 0), 0.13, 0.13, 0.08, dark, 0, 0, 12).at()
			match o.get("sort", "toast"):
				"toast": m.soft(v.call(0, 0.48, 0), v.call(0.8, 0.6, 0.6), 0.12, steel).box(v.call(0, 0.8, -0.1), v.call(0.5, 0.2, 0.06), Color("d8a060")).box(v.call(0, 0.8, 0.12), v.call(0.5, 0.2, 0.06), Color("d8a060"))
				"mat": m.box(v.call(0, 0.24, 0), v.call(0.95, 0.12, 0.9), Color("8a7a52"), 16).say(v.call(0, 0.31, 0), v.call(-90, 0, 0), "WELCOME", 0.2, dark, "title")
				"whisk":
					m.cyl(v.call(0, 0.2, 0), 0.4, 0.34, 0.36, Color("e8e0c8"), 0, 0, 16).bar(v.call(0, 0.5, 0), v.call(0, 0.8, 0), 0.06, wood)
					for i in 6: m.bar(v.call(0, 0.78, 0), v.call(cos(i * TAU / 6) * 0.18, 1.02, sin(i * TAU / 6) * 0.18), 0.02, steel).bar(v.call(cos(i * TAU / 6) * 0.18, 1.02, sin(i * TAU / 6) * 0.18), v.call(0, 1.25, 0), 0.02, steel)
				"pot": m.cyl(v.call(0, 0.2, 0), 0.46, 0.5, 0.5, Color("8a4a3a"), 0, 0, 20).cyl(v.call(0, 0.7, 0), 0.5, 0.3, 0.12, Color("c8d0d0"), 0, 0, 20).ball(v.call(0, 0.86, 0), v.call(0.07, 0.07, 0.07), dark)
				"tri":
					for q: Array in [[0.0, 0.55, -0.4, -0.35], [-0.4, -0.35, 0.4, -0.35], [0.4, -0.35, 0.0, 0.55]]: m.bar(v.call(q[0], 0.36, q[1]), v.call(q[2], 0.36, q[3]), 0.24, Color("d83a6a"))
					m.box(v.call(0, 0.34, -0.06), v.call(0.36, 0.2, 0.36), Color("b02a54"))
					for x: float in [-0.08, 0.08]: m.cyl(v.call(x, 0.46, 0.05), 0.06, 0.06, 0.04, Color("f4f4ee"), 0, 0, 12).ball(v.call(x, 0.51, 0.05), v.call(0.02, 0.02, 0.02), dark)
		"bd_b_skates":
			m.size = v.call(4.6, 1.8, 0.7)
			m.box(v.call(0, 0.9, -0.3), v.call(4.6, 1.8, 0.1), wood, 1)
			for r in 4:
				m.box(v.call(0, 0.12 + r * 0.44, 0), v.call(4.6, 0.05, 0.6), wood)
				for i in 9: m.box(v.call(-2.0 + i * 0.5, 0.26 + r * 0.44, 0), v.call(0.2, 0.16, 0.4), Color(["e8e0d0", "c84a6a", "3a6a9a"][(i + r) % 3])).box(v.call(-2.0 + i * 0.5, 0.38 + r * 0.44, -0.1), v.call(0.2, 0.14, 0.2), Color(["e8e0d0", "c84a6a", "3a6a9a"][(i + r) % 3]))
		"bd_b_stuff":
			m.size = v.call(2.0, 1.2, 0.9)
			m.box(v.call(0, 0.35, 0), v.call(2.0, 0.7, 0.9), Color("b8925e")).say(v.call(0, 0.4, 0.46), z0, "LOST", 0.4, dark, "title").ball(v.call(-0.4, 0.78, 0), v.call(0.4, 0.4, 0.34), Color("e0dcd0")).ball(v.call(0.5, 0.74, 0.1), v.call(0.2, 0.1, 0.14), Color("c83a32"))
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key != RINK: return
	for n: String in p.folk.keys(): p.drop(n)
	for q: Array in [["Marv", 12.0, 9.4, 90], ["Trish", 30.0, 9.6, 270], ["Neville", 30.4, 14.6, 270], ["Ambrose", 10.6, 14.2, 90], ["Dolores", 26.0, 18.8, 200], ["Kiran", 20.6, 6.9, 0], ["Regular Steve", 16.4, 20.6, 180]]: p.person(q[0], q[1], q[2], q[3])


static func verb(id: String) -> String: return {"bdb_pit": "Get in the pit", "bdb_bench": "Work on Susan"}.get(id, "")


static func use(st: Story, id: String) -> bool:
	if id not in ["bdb_pit", "bdb_bench", "bdb_door"]: return false
	var c := Bots.new(st)
	var free: bool = not G.step_id.begins_with("bdb_")
	match id:
		"bdb_door":
			if not free:
				if G.step_id == "bdb_build": return false
				c.g.bark("I'm not leaving her here. She doesn't know anybody.")
			else: await st._travel("pudding", "circuit")
		"bdb_bench": await c.g.play(Build.new())
		"bdb_pit": await c.ladder() if free else c.g.bark("It's sixty people and a hole. I'll wait till I'm called.")
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != RINK or not TALK.has(who): return false
	var l: Array = TALK[who]
	var n := int(G.looked.get("bdb_t_" + who, 0))
	G.looked["bdb_t_" + who] = n + 1
	await Bots.new(st).talk(l[n % l.size()])
	return true


func ladder() -> void:
	var n := int(box().get("won", 0))
	var l := range(mini(n + 1, LADDER.size())).map(func(i: int) -> String: return "%s, %s%s" % [LADDER[i][1], LADDER[i][0], "" if i < n else "  (next)"])
	if n >= LADDER.size(): l.push_front("The open pit%s" % ("  (%d in a row)" % int(box().get("streak", 0)) if int(box().get("streak", 0)) > 0 else ""))
	var i := await BigDays.new(s).ask(l + ["Not now"])
	if i < 0 or i >= l.size(): return
	if n >= LADDER.size():
		if i == 0:
			await open_pit()
			return
		i -= 1
	await bout(i)
	G.save()


## Somebody new, on a floor that isn't right. A bit harder for every one she's won.
func open_pit() -> void:
	var b := box()
	var run := int(b.get("streak", 0))
	var who: String = OWNERS.keys().filter(func(w: String) -> bool: return w != b.get("last", "")).pick_random()
	var rule: String = RULES.keys().filter(func(r: String) -> bool: return r != b.get("rule", "")).pick_random()
	b["last"] = who
	b["rule"] = rule
	var like: Array = LADDER.pick_random()
	var up := 1.0 + 0.03 * mini(run, 8)
	var q := [who, NAMED[like[6]].pick_random(), ["d8a060", "5aa0a8", "d8d8e0", "8a5a4a", "d83a6a", "8a6ac8", "6aa84a"].pick_random(), float(like[3]) * up, float(like[4]) * (1.5 if rule == "heavy" else 1.0), float(like[5]) * up, like[6]]
	await talk([[who, OWNERS[who][0]], ["Kiran", "%s! %s" % [RULES[rule][0].capitalize(), RULES[rule][1]]]])
	var k := await g.play(Pit.new({"q": q, "rule": rule}))
	if k < 0.5:
		b["streak"] = 0
		await talk([["Norb", "She's going to need a new spatula. And a minute."]])
		g.ui.toast("The open pit: %d in a row" % run, "Best: %d." % int(b.get("open_best", 0)), UI.AMBER)
		return
	b["streak"] = run + 1
	Flyer.tell("pit", {"n": run + 1})
	b["open_best"] = maxi(int(b.get("open_best", 0)), run + 1)
	await talk([[who, OWNERS[who][1]]])
	g.ui.toast("The open pit: %d in a row" % (run + 1), "SUSAN. SUSAN. SUSAN. That's sixty people." if run + 1 >= int(b.open_best) else "Best: %d." % int(b.open_best), UI.AMBER)


## One fight, and what's said on either side of it. Says how it went.
func bout(i: int, rule := "") -> float:
	var q: Array = LADDER[i]
	await talk([[q[0], q[7]]])
	var k := await g.play(Pit.new({"i": i, "rule": rule}))
	if k < 0.5:
		await talk([["Norb", "She let him have that one. She's polite."], [q[0], "Bring her over. I've got tape."]])
		return k
	await talk([[q[0], q[8]]])
	var b := box()
	if i == int(b.get("won", 0)):
		var had := [have(0), have(1), have(2)]
		b["won"] = i + 1
		var new := []
		for r in 3: if have(r) > had[r]: new.append(PARTS[r][1][have(r) - 1][0])
		g.ui.toast("%d of %d beaten" % [i + 1, LADDER.size()], ("New on the bench: %s." % " and ".join(new).to_lower() if not new.is_empty() else "She's got a ribbon. She's got it around her neck."), UI.AMBER)
	return k


# ================================================================ how it goes

func _after(l: Array) -> String:
	for q: Array in l:
		if not G.did(q[0]): return q[3]
	return l[-1][3]


func _fight(flag: String, i: int, before: Array, after: Array, rule := "") -> void:
	if G.did(flag):
		await hello(s, LADDER[i][0])
		return
	await talk(before)
	await bout(i, rule)
	await talk(after)
	s.done(flag)


func _steps() -> Array:
	return [
	{"id": "bdb_build", "aside": true, "no_cases": true, "place": "pudding", "spot": "living", "turn": 90.0, "hour": 11.0, "title": ["MAPLE STREET, SATURDAY MORNING.", "Rise Of The Machines"], "goal": "Get the vacuum", "sub": "She's Mom's. I'll have to ask. I'll have to ask nicely.", "at": "@Mom", "need": ["bdb_susan"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Norb", "Somebody in this house has wheels. And a grudge against crumbs."]]),
		"on": {"@Mom": func() -> void:
			if G.did("bdb_susan"): return
			await talk([["Mom", "You want to vacuum?"], ["Norb", "I want to borrow her. For a... meeting."], ["Mom", "What sort of a meeting, hon?"], ["Norb", "There'll be other appliances."], ["Mom", "Oh, the Rumble! I lent them the toaster, hon. I left you a note."], ["Norb", "YOU left the... Yes. Obviously. I knew it was you."], ["Mom", "Well, it'll be nice for her. She doesn't get out."], ["Norb", "Has she got a name?"], ["Mom", "It's Susan, honey. It's always been Susan. She was at your christening."], ["Norb", "...HELLO, Susan. What do you want on your front?"]])
			await g.play(Build.new())
			await talk([["Mom", "Have her back by nine. And empty her."]])
			s.done("bdb_susan")},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "bdb_rink", "aside": true, "no_cases": true, "place": RINK, "spot": "door", "turn": 180.0, "hour": 19.0, "title": ["THE OLD ROLLER RINK. SIXTY PEOPLE. ONE EXTENSION CORD.", "Robot Rumble"], "goal": BOUTS[0][1], "sub": BOUTS[0][2], "goals": BOUTS, "need": ["bdb_w1", "bdb_w2"], "at": func() -> String: return _after(BOUTS),
		"run": func() -> void:
			g.ui.fade(0.0, 0.9)
			await talk([["Kiran", "WHOA. Hi. Testing. Whoa."], ["Norb", "Stay close, Susan. Don't tell anybody your voltage."]]),
		"on": {
			"@Marv": func() -> void: await _fight("bdb_w1", 0, [["Norb", "Is it... AWAKE?"], ["Marv", "He's plugged in. It's the same thing."]], [["Norb", "She PUSHED him. She's never pushed anybody."], ["Marv", "Look at his little springs! You want to see his springs?"], ["Norb", "...Yes. Yes, I do."], ["Marv", "You're all right. So here's a tip. The triangle, in the corner. Dolores's. I've never seen her touch the controls."]]),
			"@Trish": func() -> void: await _fight("bdb_w2", 1, [["Trish", "Is that a vacuum?"], ["Norb", "Is that a mat?"], ["Trish", "...Fair."], [null, "thump"], ["Kiran", "Whoa. Uh. Who leaned on the lights?"], ["Trish", "That'd be me."], ["Norb", "Leave them off. Susan's got a headlight. She does under the beds."]], [["Trish", "Okay. Before you go in with the triangle. Watch her hands. She knits."], ["Norb", "During the fight?"], ["Trish", "She did a whole sleeve in the spring."], ["Kiran", "Whoa! WHOA! And the final's gonna be, um, Susan! And... oh no."], ["Norb", "What do you mean, oh no?"], ["Dolores", "Is it me, dear? Oh, good. I'll just take his cozy off."]], "dark")},
		"after": func() -> void: await g.ui.fade(1.0, 0.6)},

	{"id": "bdb_final", "aside": true, "no_cases": true, "place": RINK, "spot": "pit", "turn": 90.0, "hour": 20.4, "title": ["THE FINAL.", "Murder Triangle"], "goal": "Face Dolores", "sub": "She's knitted it a hat.", "at": "@Dolores", "need": ["bdb_won"],
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Neville", "She's beaten everyone since the spring. He threw my cousin's rice cooker into the parking lot."], ["Norb", "And nobody's DRIVING him. I've been watching her hands. They're full of wool. It's happened. One of them's looked up."], ["Norb", "Susan. Look at me. You've done the stairs. There's thirteen of them. You can do this."]]),
		"on": {
			"@Marv": func() -> void: await talk([["Marv", "Go for the back wheels. That's what I'd do, if I still had a toaster."]]),
			"@Dolores": func() -> void:
				if G.did("bdb_won"): return
				await talk([["Dolores", LADDER[4][7]], ["Norb", "He's got BUTTONS for eyes."], ["Dolores", "He picked them himself."], ["Norb", "Who's got the controls, Dolores?"], ["Dolores", "Oh, I never touch them, dear. He knows what he wants."], ["Norb", "...That's what I was AFRAID of."]])
				await g.play(Pit.new({"i": 4, "short": true}))
				await talk([[null, "pop"], ["Kiran", "Whoa. He's stopped. The triangle's stopped."], ["A Voice Under The Table", "Uh oh."], ["Norb", "..."], ["Norb", "Dolores. Your tablecloth spoke."], ["Dolores", "That's my grandson, dear. He's four. He likes it under there."], ["Norb", "HE'S been driving? Since the spring?"], ["A Voice Under The Table", "Vroom."],
					 ["Dolores", "Oh dear. Oh, it's his hinge. It's his poor hinge."], ["Norb", "She's got him right by the edge. One push. That's the whole thing. That's the ribbon."], ["Norb", "..."], ["Norb", "...How's it DO that? With the hinge?"], ["Dolores", "What, dear?"], ["Norb", "It went two ways at once. I saw it. How's it do that?"], ["Dolores", "..."], ["Dolores", "...They mostly just scream, dear. I never get to the hinge."], ["Dolores", "Well. You take a corset spring. Hold this. Now, my mother always said..."]])
				await g.ui.fade(1.0, 0.7)
				g.lock()
				await g.wait(0.6)
				g.loose()
				g.ui.fade(0.0, 0.8)
				await talk([["Ambrose", "...and THAT'S why you never use the low setting."], ["Trish", "Can I see in the vacuum? Can I look in her?"], ["Norb", "She's shy. ...Go ON, then."], ["Marv", "That's a beautiful belt."], ["Norb", "I did that. That was me."], ["Dolores", "He's going again! Look at him! Watch your ankles!"], ["Norb", "What time do they shut?"], ["Kiran", "An hour ago. So, like. Who won?"], ["Norb", "..."], ["A Voice Under The Table", "ME."]])
				s.done("bdb_won")},
		"after": func() -> void:
			box()["open"] = true
			g.ui.toast("Kiran's van", "Outside Circuit Barn. Three more to beat, at the rink.", UI.AMBER)
			await g.ui.fade(1.0, 0.6)
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


# ================================================================ the bench

class Build extends Mini:
	## What goes on her front, her outside and her underneath.
	var row := 0
	var w: Array = []

	func auto() -> void: end(1.0)

	func begin() -> void: w = Bots.worn()

	func part(i: int) -> Rect2: return Rect2(area.position + Vector2(350, 74 + i * 134), Vector2(506, 122))

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or (e is InputEventKey and e.echo): return
		if e.is_action_pressed("g_up") or e.is_action_pressed("g_down"): row = posmod(row + (1 if e.is_action_pressed("g_down") else -1), 3)
		elif e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
			w[row] = posmod(w[row] + (1 if e.is_action_pressed("g_right") else -1), Bots.have(row))
			Bots.box()["worn"] = w.duplicate()
		elif e is InputEventMouse:
			var hit := -1
			for i in 3: if part(i).has_point(mouse_at(e)): hit = i
			if hit < 0: return
			row = hit
			if not pressed(e): return
			w[row] = posmod(w[row] + (-1 if mouse_at(e).x < part(row).get_center().x else 1), Bots.have(row))
			Bots.box()["worn"] = w.duplicate()
		elif pressed(e) or e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			Sound.play("good")
			end(1.0)
			return
		else: return
		Sound.play("tick", -8.0)
		get_viewport().set_input_as_handled()

	var shop: Scenery
	var her: Node3D
	var worn: Array = []

	func _shop() -> void: # up on the bench
		shop = Scenery.new(self, Vector2(300, 400), 130, {"tilt": 32.0})
		shop.wall(Color("7a6450"), 1).ground(Color("5a5a58"), 13)
		shop.panel(Rect2(30, 14, 240, 84), Color("b8925e"), 0, 0.04)
		for i in 6: shop.m.bar(shop.wall_at(56 + i * 38, 28, 0.1), shop.wall_at(56 + i * 38, 62 + (i % 3) * 12, 0.1), 0.035, [Color("c84a3a"), Color("8a9298"), Color("d8a83a"), Color("5a7a9a")][i % 4])
		var at := shop.floor_at(150, 226)
		shop.m.box(at + Vector3(0, 0.42, 0), Vector3(3.8, 0.14, 2.2), Color("a87848"), 1)
		for q: Array in [[-1.6, 0.9], [1.6, 0.9]]: shop.m.box(at + Vector3(q[0], -0.4, q[1]), Vector3(0.18, 1.6, 0.18), Color("8a6038"), 1)
		shop.m.cyl(at + Vector3(-1.5, 0.49, -0.7), 0.16, 0.16, 0.3, Color("c84a3a")).box(at + Vector3(1.4, 0.55, -0.7), Vector3(0.6, 0.12, 0.3), Color("3a78b8"))

	func _draw() -> void:
		frame("SUSAN", "Up and down: which part. Left and right: change it. %s when she's ready." % Controls.key("use"))
		var a := area.position
		if shop == null: _shop()
		if worn != w:
			worn = w.duplicate()
			if her: her.queue_free()
			her = shop.put(Bots.susan(w), shop.floor_at(150, 226) + Vector3(0, 0.5, 0), 0.0, 2.3)
		her.rotation_degrees.y = -52.0 + sin(t * 0.8) * 26.0
		shop.again()
		shop.show(self, a + Vector2(24, 70))
		draw_rect(Rect2(a + Vector2(24, 344), Vector2(300, 126)), Color(0.05, 0.05, 0.06, 0.8))
		for i in 5:
			text(a + Vector2(40, 366 + i * 22), ["Speed", "Grip", "Weight", "Bite", "Reach"][i], 17, UI.DIM, Kit.bold)
			bar(a + Vector2(110, 354 + i * 22), 196, clampf([Bots.stat(0) - 0.6, Bots.stat(1), Bots.stat(2) - 0.8, Bots.stat(3), Bots.stat(4) / 1.9][i], 0.05, 1.0), [UI.GREEN, Color("8ad8f0"), Color("d8a060"), ConGames.RED, UI.AMBER][i])
		for r in 3:
			var b := part(r)
			draw_rect(b, Color(1, 1, 1, 0.08 if row == r else 0.03)); draw_rect(b, UI.AMBER if row == r else UI.LINE, false, 3 if row == r else 1)
			text(b.position + Vector2(18, 28), Bots.PARTS[r][0], 18, UI.DIM, Kit.bold)
			var q: Array = Bots.PARTS[r][1][w[r]]
			middle(b.position + Vector2(253, 66), "<   %s   >" % q[0] if row == r else q[0], 30, UI.TEXT, Kit.bold)
			middle(b.position + Vector2(253, 98), q[1], 19, UI.AMBER, Kit.hand)
			for i in 4: draw_circle(b.position + Vector2(430 + i * 18, 22), 6, (UI.GREEN if i == w[r] else UI.DIM) if i < Bots.have(r) else Color("2a2e30"))


## Her, from above, pointing the way she's going.
static func susan(w: Array) -> Node3D:
	var b := Kit.Mesher.new()
	var u := 1.0 / 75.0
	for z: float in [-1.0, 1.0]: for x: float in [-15.0, 15.0]: b.at(Vector3(x * u, 0.12, z * 25 * u), Vector3(90, 0, 0)).cyl(Vector3(0, -0.06, 0), 0.12, 0.12, 0.12, [Color("e8e0d0"), Color("3a383c"), Color("4a4a4a"), Color("8a969c")][w[2]], 0, 0, 12).at()
	b.soft(Vector3(0.06, 0.26, 0), Vector3(0.74, 0.28, 0.66), 0.12, Color("c84a5a")).soft(Vector3(-0.12, 0.46, 0), Vector3(0.46, 0.3, 0.34), 0.1, Color("e8dcc8")).bar(Vector3(-0.3, 0.5, 0), Vector3(-0.52, 0.86, 0), 0.03, Color("8a969c")).bar(Vector3(-0.52, 0.86, -0.1), Vector3(-0.52, 0.86, 0.1), 0.045, Color("2a2a30"))
	match int(w[1]):
		1:
			b.cyl(Vector3(-0.04, 0.4, 0), 0.38, 0.3, 0.14, Color("b8c4ca"), 0, 0, 20)
			for i in 12: b.ball(Vector3(-0.04 + cos(i * TAU / 12.0) * 0.35, 0.47, sin(i * TAU / 12.0) * 0.35), Vector3.ONE * 0.024, Color("4a565c"))
		2:
			for z: float in [-0.38, 0.38]: b.soft(Vector3(-0.06, 0.32, z), Vector3(0.72, 0.34, 0.14), 0.06, Color("6a8a5a"), 15)
			b.soft(Vector3(-0.44, 0.32, 0), Vector3(0.14, 0.34, 0.8), 0.06, Color("6a8a5a"), 15)
		3: b.cyl(Vector3(-0.04, 0.36, 0), 0.32, 0.44, 0.2, Color("3a3a42"), 0, 0, 20).bar(Vector3(-0.44, 0.5, 0), Vector3(-0.78, 0.56, 0), 0.05, Color("6a4a32"))
	for z: float in [-0.13, 0.13]: b.ball(Vector3(0.34, 0.4, z), Vector3(0.09, 0.1, 0.09), Color.WHITE, 0, 0.4).ball(Vector3(0.4, 0.43, z), Vector3(0.045, 0.055, 0.045), Color("16161a"))
	match int(w[0]):
		0: b.bar(Vector3(0.36, 0.22, 0), Vector3(0.54, 0.22, 0), 0.035, Color("8a969c")).box(Vector3(0.66, 0.2, 0), Vector3(0.28, 0.04, 0.36), Color("b8c4ca"))
		1: b.bar(Vector3(0.36, 0.26, 0), Vector3(0.54, 0.26, 0), 0.05, Color("6a4a32")).at(Vector3(0.62, 0.26, 0), Vector3(62, 0, 0)).cyl(Vector3.ZERO, 0.24, 0.24, 0.03, Color("d8e0e4"), 0, 0, 20).ball(Vector3.ZERO, Vector3.ONE * 0.05, Color("3a3a3a")).at()
		2: b.bar(Vector3(0.34, 0.28, 0), Vector3(0.6, 0.28, 0), 0.12, Color("d86ab0")).bar(Vector3(0.6, 0.28, 0), Vector3(0.68, 0.28, 0), 0.14, Color("2a2a30"))
		3: b.bar(Vector3(0.48, 0.28, -0.42), Vector3(0.48, 0.28, 0.42), 0.1, Color("d8b080"), 1).bar(Vector3(0.48, 0.28, -0.56), Vector3(0.48, 0.28, 0.56), 0.045, Color("8a6440"))
	return Kit.show(b.done())


## And whoever she's up against. Whatever goes round is called "spin".
static func rival(sort: String, c: Color) -> Node3D:
	var all := Node3D.new()
	var b := Kit.Mesher.new()
	for z: float in [-0.33, 0.33]: for x: float in [-0.19, 0.19]: b.at(Vector3(x, 0.12, z), Vector3(90, 0, 0)).cyl(Vector3(0, -0.06, 0), 0.12, 0.12, 0.12, Color("2a282c"), 0, 0, 12).at()
	match sort:
		"toast":
			b.soft(Vector3(0, 0.34, 0), Vector3(0.66, 0.42, 0.64), 0.1, Color("b8c4ca"))
			for z: float in [-0.14, 0.14]: b.box(Vector3(0, 0.58, z), Vector3(0.44, 0.16, 0.09), Color("d8a060"))
		"dash":
			for i in 5: b.soft(Vector3(-0.26 + i * 0.16, 0.4 - i * 0.06, 0), Vector3(0.24, 0.1, 0.66 + i * 0.03), 0.03, Color("8a7a52") if i % 2 else Color("a8966a"), 15)
			b.box(Vector3(0.44, 0.1, 0), Vector3(0.14, 0.04, 0.76), Color("c8ccd0"))
		"spin":
			b.cyl(Vector3(0, 0.16, 0), 0.3, 0.22, 0.24, Color("e8e0c8"), 0, 0, 18).cyl(Vector3(0, 0.4, 0), 0.1, 0.1, 0.16, Color("8a6440"))
			var w := Kit.Mesher.new()
			for i in 6: w.bar(Vector3(0, 0.44, 0), Vector3(cos(i * TAU / 6.0) * 0.48, 0.3, sin(i * TAU / 6.0) * 0.48), 0.028, Color("d8e0e4"))
			var turning := Kit.show(w.done())
			turning.name = "spin"
			all.add_child(turning)
		"slow": b.cyl(Vector3(0, 0.12, 0), 0.34, 0.39, 0.32, c, 0, 0, 20).cyl(Vector3(0, 0.44, 0), 0.36, 0.2, 0.1, Color("c8d0d0"), 0, 0.05, 20).ball(Vector3(0, 0.56, 0), Vector3.ONE * 0.07, Color("2a2628"))
		"all":
			for i in 5:
				var k := 1.0 - i * 0.17
				b.quad(Vector3(0.56 * k, 0.18 + i * 0.08, 0), Vector3(0.56 * k, 0.18 + i * 0.08, 0), Vector3(-0.35 * k, 0.18 + i * 0.08, -0.43 * k), Vector3(-0.35 * k, 0.18 + i * 0.08, 0.43 * k), c.darkened(0.06 * i))
				b.bar(Vector3(0.56 * k, 0.16 + i * 0.08, 0), Vector3(-0.35 * k, 0.16 + i * 0.08, -0.43 * k), 0.05, c).bar(Vector3(0.56 * k, 0.16 + i * 0.08, 0), Vector3(-0.35 * k, 0.16 + i * 0.08, 0.43 * k), 0.05, c).bar(Vector3(-0.35 * k, 0.16 + i * 0.08, 0.43 * k), Vector3(-0.35 * k, 0.16 + i * 0.08, -0.43 * k), 0.05, c)
			for z: float in [-0.09, 0.09]: b.ball(Vector3(0.1, 0.56, z), Vector3.ONE * 0.08, Color("f4f4ee"), 0, 0.4).ball(Vector3(0.14, 0.6, z), Vector3.ONE * 0.045, Color("16161a"))
	all.add_child(Kit.show(b.done()))
	return all


# ================================================================ the pit

class Pit extends Mini:
	## Drive into them, not in front of them. There are two holes. Nobody's ever said why.
	const R := Rect2(30, 78, 820, 380)
	var HOLES := [Vector2(230, 350), Vector2(650, 186)]
	var rule := ""
	const SAYS := ["WHOA!", "Whoa.", "Oh, whoa.", "That's, like, a dent!", "He's gonna feel that. If he feels."]
	var q: Array = []
	var me := {}
	var it := {}
	var bits: Array = [] # [where, how fast, colour, how long]
	var shots: Array = [] # toast
	var said := ""
	var said_t := 0.0
	var special := 0.0
	var special_t := 0.0
	var mode := 0.0
	var charge := 0.0
	var gust := 0.0
	var fell := 0.0

	func long_() -> float: return 30.0 if rule == "quick" else 42.0 if o.get("short", false) else 60.0

	func auto() -> void: end(1.0)

	func begin() -> void:
		q = o.get("q", Bots.LADDER[int(o.get("i", 0))])
		rule = o.get("rule", "")
		if rule == "none": HOLES = []
		me = {"at": Vector2(150, 200), "v": Vector2.ZERO, "a": 0.0, "hp": 1.0, "w": Bots.stat(2) * (1.5 if rule == "heavy" else 1.0), "r": 29.0}
		it = {"at": Vector2(730, 330), "v": Vector2.ZERO, "a": PI, "hp": 1.0, "w": float(q[4]), "r": 26.0 + minf(float(q[4]), 1.7) * 5.0}

	func step(dt: float) -> void:
		if ended or t < 1.4: return
		said_t -= dt; charge -= dt; gust -= dt; special -= dt; special_t -= dt
		for b: Array in bits: b[0] += b[1] * dt; b[3] -= dt
		bits = bits.filter(func(b: Array) -> bool: return b[3] > 0.0)
		if fell > 0.0:
			fell -= dt
			if fell <= 0.0:
				if me.hp <= 0.0 or it.hp <= 0.0 or t > long_() + 1.4: _over()
				else: # Kiran's got a hook
					for b: Dictionary in [me, it]:
						if not b.has("gone"): continue
						b.erase("gone")
						b.at = Vector2(110, 160) if (me if b == it else it).at.x > 440 else Vector2(770, 390)
						b.v = Vector2.ZERO
					said = "I got a hook. He's back in!"
					said_t = 1.2
			return
		if rule == "holes": HOLES = [Vector2(440 + cos(t * 0.35 + 1.5) * 270, 268 + sin(t * 0.35 + 1.5) * 110), Vector2(440 + cos(t * 0.35 - 1.64) * 270, 268 + sin(t * 0.35 - 1.64) * 110)]
		var slip := 0.45 if rule == "oil" else 1.0
		# her
		var want := Controls.stick()
		if want.length() > 0.2: me.a = lerp_angle(me.a, want.angle(), 1.0 - exp(-dt * 7.5))
		me.v += want * 640.0 * Bots.stat(0) * dt
		me.v *= exp(-dt * (1.5 + Bots.stat(1) * 1.5) * slip)
		# them
		var hard := Shower.by(0.76, 1.0)
		var to: Vector2 = me.at - it.at
		mode -= dt
		if mode < -2.6: mode = randf_range(0.5, 1.0) # backs off for a bit
		var aim: Vector2 = (to.normalized() if mode <= 0.0 else -to.normalized().rotated(0.7))
		for h: Vector2 in HOLES: # they know where the holes are
			var d: Vector2 = it.at - h
			if d.length() < 105.0: aim += d.normalized() * 1.5 * (1.0 - d.length() / 105.0) * (2.0 if hard >= 1.0 else 1.0)
		var trick: String = q[6]
		var turn := 3.4 if trick != "slow" else 2.0
		it.a = lerp_angle(it.a, aim.angle(), 1.0 - exp(-dt * turn))
		var push := 470.0 * float(q[3]) * hard
		if trick in ["dash", "all"] and special <= 0.0 and to.length() < 330.0 and absf(wrapf(to.angle() - it.a, -PI, PI)) < 0.35:
			special = randf_range(2.6, 4.0)
			special_t = 0.55 # winds up, and goes
			Sound.play("whir", -6.0)
		if special_t > 0.0:
			push = 0.0 if special_t > 0.3 else 2100.0 * hard
		if trick == "spin": push *= 0.85
		it.v += Vector2.from_angle(it.a) * push * dt
		it.v *= exp(-dt * 1.7 * slip)
		if trick in ["toast", "all"] and special <= 0.0 and trick == "toast":
			special = randf_range(1.5, 2.3)
			shots.append([it.at, to.normalized() * 300.0 * hard])
			Sound.play("pop", -4.0, 0.8)
		for sh: Array in shots:
			sh[0] += sh[1] * dt
			if sh[0].distance_to(me.at) < me.r + 9:
				_hurt(me, 0.03 * hard, sh[0])
				me.v += sh[1] * 0.5 / me.w
				sh[1] = Vector2.ZERO
		shots = shots.filter(func(sh: Array) -> bool: return sh[1] != Vector2.ZERO and R.has_point(sh[0]))
		for b: Dictionary in [me, it]:
			b.at += b.v * dt
			var c: Vector2 = b.at.clamp(R.position + Vector2(b.r, b.r), R.end - Vector2(b.r, b.r))
			if c.x != b.at.x: b.v.x *= -0.55
			if c.y != b.at.y: b.v.y *= -0.55
			b.at = c
			for h: Vector2 in HOLES:
				if b.at.distance_to(h) < 27.0 and fell <= 0.0:
					fell = 1.3
					b.at = h
					b["gone"] = true
					b.v = Vector2.ZERO
					b.hp = maxf(b.hp - 0.35, 0.0)
					said = "WHOA! He's in the HOLE!" if b == it else "Oh no. Susan's in the hole."
					said_t = 3.0
					Sound.play("boom")
		_meet(hard)
		if fell <= 0.0 and (me.hp <= 0.0 or it.hp <= 0.0 or t > long_() + 1.4):
			fell = 1.2
			said = "That's TIME!" if me.hp > 0.0 and it.hp > 0.0 else "He's down! It's DOWN!" if it.hp <= 0.0 else "Susan's stopped!"
			said_t = 3.0

	func _meet(hard: float) -> void:
		var d: Vector2 = it.at - me.at
		var gap: float = me.r + it.r
		if d.length() >= gap or d.length() < 0.1: return
		var n := d.normalized()
		var over_ := gap - d.length()
		me.at -= n * over_ * 0.5
		it.at += n * over_ * 0.5
		var hit: float = (me.v - it.v).dot(n)
		if hit <= 0.0: return
		var all: float = me.w + it.w
		me.v -= n * hit * 1.45 * it.w / all
		it.v += n * hit * 1.45 * me.w / all
		if hit < 70.0: return
		var k := clampf(hit / 420.0, 0.0, 1.0)
		var mine: bool = absf(wrapf(n.angle() - me.a, -PI, PI)) < 0.75 # is it her front that's doing the hitting?
		var his: bool = absf(wrapf((-n).angle() - it.a, -PI, PI)) < 0.7 or q[6] == "spin"
		if mine:
			_hurt(it, k * (0.035 + Bots.stat(3) * 0.055), it.at - n * it.r)
			it.v += n * 90.0 * Bots.stat(4)
		if his: _hurt(me, k * (0.03 + float(q[5]) * 0.06) * hard / sqrt(me.w), me.at + n * me.r)
		if k > 0.55:
			said = Fresh.of(SAYS)
			said_t = 0.8
		Sound.play("thud", -8.0 + k * 8.0, randf_range(0.8, 1.2))

	func _hurt(b: Dictionary, n: float, at: Vector2) -> void:
		b.hp = maxf(b.hp - n, 0.0)
		for i in 3 + int(n * 60): bits.append([at, Vector2.from_angle(randf() * TAU) * randf_range(60, 260), Color("ffd86a") if randf() < 0.6 else Color("b8c4ca"), randf_range(0.2, 0.6)])

	func _input(e: InputEvent) -> void:
		if ended or t < 1.4 or fell > 0.0 or charge > 0.0 or (e is InputEventKey and e.echo) or not pressed(e): return
		get_viewport().set_input_as_handled()
		charge = 2.2
		gust = 0.3
		var f := Vector2.from_angle(me.a)
		var d: Vector2 = it.at - me.at
		if Bots.stat(4) >= 1.5: # she blows
			if d.length() < 240.0 and absf(wrapf(d.angle() - me.a, -PI, PI)) < 0.6: it.v += f * 520.0 / it.w
			Sound.play("whoosh")
		else: # she charges
			me.v += f * 430.0
			Sound.play("whir")

	func _over() -> void:
		var won: bool = me.hp > it.hp
		Sound.play("win" if won else "bad")
		end(0.6 + 0.4 * me.hp if won else 0.45 * (1.0 - it.hp))

	var pit: Scenery
	var her: Node3D
	var him: Node3D

	func _pit() -> void:
		pit = Scenery.new(self, R.size + Vector2(32, 32), 0, {"tilt": 64.0})
		pit.ground(Color("7a7e86"), 13, 2.0)
		var z := R.size / 75.0 + Vector2(0.2, 0.2)
		z.y /= sin(deg_to_rad(64.0))
		var c := pit.floor_at(R.size.x / 2.0 + 16, R.size.y / 2.0 + 16)
		for i in 12: pit.m.box(c + Vector3((i - 5.5) * z.x / 12.0, 0.004, 0), Vector3(0.025, 0.01, z.y), Color("62666c"))
		for i in 6: pit.m.box(c + Vector3(0, 0.004, (i - 2.5) * z.y / 6.0), Vector3(z.x, 0.01, 0.025), Color("62666c"))
		for i in 24: # round the edge of it
			var col := Color("e8c040") if i % 2 else Color("2a2628")
			for q: float in [-0.5, 0.5]: pit.m.box(c + Vector3((i - 11.5) * z.x / 23.0, 0.12, q * z.y), Vector3(z.x / 23.0, 0.26, 0.2), col)
			if i < 12: for q: float in [-0.5, 0.5]: pit.m.box(c + Vector3(q * z.x, 0.12, (i - 5.5) * z.y / 11.0), Vector3(0.2, 0.26, z.y / 11.0), col)
		for h: Vector2 in HOLES: pit.m.cyl(pit.floor_at(h.x - R.position.x + 16, h.y - R.position.y + 16), 0.54, 0.52, 0.03, Color("e8c040"), 0, 0, 24).cyl(pit.floor_at(h.x - R.position.x + 16, h.y - R.position.y + 16) + Vector3(0, 0.02, 0), 0.45, 0.45, 0.02, Color("08080a"), 0, 0, 24)
		her = pit.put(Bots.susan(Bots.worn()), c)
		him = pit.put(Bots.rival(q[6], Color(q[2])), c)

	func _draw() -> void:
		frame("THE PIT", "%s drives. %s to charge. Mind the holes." % [Controls.key("move"), Controls.key("use")] if Bots.stat(4) < 1.5 else "%s drives. %s to blow. Mind the holes." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		if pit == null: _pit()
		var her_ := clampf(fell / 1.3, 0.0, 1.0) if me.has("gone") else 1.0
		var his := clampf(fell / 1.3, 0.0, 1.0) if it.has("gone") else 1.0
		var shake := Vector2(randf_range(-3, 3), randf_range(-3, 3)) if special_t > 0.3 else Vector2.ZERO
		_go(her, me.at, me.a, her_)
		_go(him, it.at + shake, it.a, his * float(it.r) / 30.0)
		if him.has_node("spin"): him.get_node("spin").rotation.y = -t * 17.0
		pit.again()
		pit.show(self, a + R.position - Vector2(16, 16))
		middle(a + R.get_center() + Vector2(0, 34), "RUMBLE", 104, Color(1, 1, 1, 0.1), Kit.title)
		if rule == "oil":
			for i in 9: draw_circle(a + Vector2(90 + (i * 211) % 700, 130 + (i * 97) % 270), 26 + (i * 13) % 30, Color(0.95, 0.65, 0.15, 0.35))
		for b: Array in bits: draw_rect(Rect2(a + b[0] - Vector2(3, 3), Vector2(6, 6)), b[2])
		for sh: Array in shots: draw_rect(Rect2(a + sh[0] - Vector2(10, 10), Vector2(20, 20)), Color("d8a060")); draw_rect(Rect2(a + sh[0] - Vector2(7, 7), Vector2(14, 14)), Color("f0d090"))
		if gust > 0.0 and Bots.stat(4) >= 1.5:
			for i in 7: draw_line(a + me.at + Vector2.from_angle(me.a + (i - 3) * 0.16) * 60, a + me.at + Vector2.from_angle(me.a + (i - 3) * 0.16) * 220, Color(1, 1, 1, gust * 1.6), 5)
		if rule == "dark":
			for i in 41:
				for j in 19:
					var p := R.position + Vector2(i * 20, j * 20)
					var far := clampf((minf(p.distance_to(me.at), p.distance_to(it.at) + 60.0) - 95.0) / 150.0, 0.0, 0.86)
					if absf(angle_difference(me.a, (p - me.at).angle())) < 0.38: far *= clampf((p.distance_to(me.at) - 220.0) / 160.0, 0.12, 1.0) # she's got a headlight
					if far > 0.0: draw_rect(Rect2(a + p, Vector2(20, 20)), Color(0.02, 0.02, 0.05, far))
		if rule != "": draw_string(Kit.bold, a + Vector2(440, 452), Bots.RULES[rule][0], HORIZONTAL_ALIGNMENT_RIGHT, 400, 18, Color(1, 1, 1, 0.6))
		for w in 2:
			var b: Dictionary = me if w == 0 else it
			var r := Rect2(a + Vector2(170 + w * 370, 26), Vector2(300, 14))
			draw_rect(r, Color("2a1416")); draw_rect(Rect2(r.position + (Vector2(300 * (1.0 - b.hp), 0) if w == 0 else Vector2.ZERO), Vector2(300 * b.hp, 14)), UI.GREEN if w == 0 else ConGames.RED)
			if w == 0: draw_string(Kit.bold, r.position + Vector2(0, -3), "SUSAN", HORIZONTAL_ALIGNMENT_RIGHT, 300, 16, UI.TEXT)
			else: text(r.position + Vector2(0, -3), q[1], 16, UI.TEXT, Kit.bold)
		middle(a + Vector2(505, 42), str(maxi(ceili(long_() + 1.4 - maxf(t, 1.4)), 0)), 25, UI.AMBER, Kit.bold)
		if t < 1.4: middle(a + R.get_center() + Vector2(0, 20), "READY?" if t < 0.9 else "WHOA!", 74, UI.AMBER, Kit.title)
		elif said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 118), said, UI.AMBER, 24)
		if charge <= 0.0: draw_arc(a + me.at, 40, 0, TAU, 26, Color(0.54, 1.0, 0.78, 0.5), 3)
		else: draw_arc(a + me.at, 40, -PI / 2, -PI / 2 + TAU * (1.0 - charge / 2.2), 26, Color(1, 1, 1, 0.35), 3)

	func _go(n: Node3D, at: Vector2, way: float, k: float) -> void:
		n.visible = k > 0.05
		n.position = pit.floor_at(at.x - R.position.x + 16, at.y - R.position.y + 24) + Vector3(0, Scenery.HIGH, 0)
		n.rotation.y = -way
		n.scale = Vector3.ONE * maxf(k, 0.05)


# ================================================================ the robot

static func robot(g: Game) -> void:
	for i in LADDER.size():
		var m := Pit.new({"i": i})
		g.ui.over.add_child(m)
		m.area = Rect2(200, 130, 880, 540)
		for n in 4000:
			if m.ended: break
			m.t += 0.02
			m.step(0.02)
		if not m.ended: push_error("ROBOT FAILED: the fight never ends")
		m.queue_free()
	box()["open"] = true
	await g.go("pudding", "circuit")
	if not g.place.things.has("bd_van"): push_error("ROBOT FAILED: no van")
	await g.go(RINK, "door")
	for i in LADDER.size(): await Bots.new(g.story).bout(i)
	if not medal("bdb_champ"): push_error("ROBOT FAILED: no ribbon")
	for r in 3: if have(r) != 4: push_error("ROBOT FAILED: %d parts for row %d" % [have(r), r])
	await g.story.use("bdb_bench")
	await g.story.use("bdb_door")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck at the rink")
	for i in 5: await Bots.new(g.story).open_pit()
	if not medal("bdb_open"): push_error("ROBOT FAILED: nobody's queen")
	for r: String in RULES:
		for i in LADDER.size():
			var m := Pit.new({"i": i, "rule": r})
			g.ui.over.add_child(m)
			m.area = Rect2(200, 130, 880, 540)
			for n in 2500:
				if m.ended: break
				m.t += 0.033
				m.step(0.033)
			if not m.ended: push_error("ROBOT FAILED: %s never ends" % r)
			m.queue_free()
		await g.get_tree().process_frame

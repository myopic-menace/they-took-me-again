class_name Mended
extends RefCounted
## SPOILERS. Things keep getting fixed on Biscuit Street in the night. It's Pam, from Custard Street. Her brother Emmett used to fix everything on both
## streets, till he started dropping the hammer, and he'd never ask. She does his first. He thinks it's a plot, and he hasn't had so much fun in years.

const BOX := [81.6, 90.9] # on Biscuit Street
const BENCH := [104.8, 90.7]
const WAGON := [75.0, 128.6] # on Custard Street, across the road from the spoon

const CASES := [
	{"id": "mended", "from": 2, "sticker": "key", "tell": 2, "turn": 10, "title": "Nobody Called a Repairman", "lead": "Things on Biscuit Street are getting fixed. In the night. Nobody asked, and there's never a bill. Emmett says somebody's up to something, and he wants it stopped.",
		"stops": [
			{"at": "fx_box", "place": "pudding", "hint": "Biscuit Street's two streets south of ours. Down Spoon Lane, and turn left. Emmett says to start with the red mailbox. It used to lean.", "no": "Well, that's a nice straight mailbox, hon. It doesn't say who it's nice for.", "got": "The mailbox has been oiled, and straightened, and numbered. It's got a 14 on it.",
				"talk": [["Norb", "This is the one that squeaked. You could tell when anybody on Biscuit Street got a letter."], ["Norb", "...Nothing. Somebody's oiled it. And it doesn't lean. It leaned for twenty years."], ["Norb", "There's a new screw. It's brass. They didn't have to use brass."],
					["Norb", "And there's a bit of tape on the back, with a number on it. 14."], ["Norb", "So there are thirteen others. You could swap a whole street that way, one piece at a time, and nobody'd notice till it was somewhere else."]]},
			{"at": "fx_bench", "place": "pudding", "hint": "If there's a 14, there's a 15. Emmett says there's a bench farther east on Biscuit Street that doesn't pinch anymore. It's a few houses down, on the same side.", "no": "Anybody could sit on that bench, hon. That's what's good about it.", "got": "15's a bench, with a new slat. There are drops of green paint, going over to Custard Street.",
				"talk": [["Norb", "It's got a 15 on it. One slat's new. That's the one that used to get you."], ["Norb", "And they've sanded it on the bottom. Who sands the bottom? You'd have to lie down to see it."], ["Norb", "I'm lying down. It's very smooth."],
					["Norb", "There's a flashlight under here. There's a yellow thread caught in the switch."], ["Norb", "And there's paint on the grass. A drop, and a drop, and a drop. They go south. That's CUSTARD Street."]]},
			{"at": "fx_wagon", "place": "pudding", "hint": "The drops of paint go one street south, over to Custard Street. They stop at a little red wagon, across the road from the big spoon.", "got": "A list, and it's nearly all Emmett's. \"He won't say it's broken. He'll just stop using it.\"",
				"talk": [["Norb", "It's a wagon, with a sheet over it. Oil. Sandpaper. A baby food jar full of brass screws."], ["Norb", "And here's the list. \"1. Hydrant, drips. 2. E.'s step. 3. E.'s gutter, all of it.\" It's crossed out, right down to 15."], ["Norb", "\"16. Birdhouse. He's only gotten halfway.\""],
					["Norb", "It's all Biscuit Street. There's not ONE thing on here from this side."], ["Norb", "And at the bottom, it says, \"Do his first. He won't say it's broken. He'll just stop using it.\""], ["Norb", "...That's a very strange way to talk about somebody you're robbing."]]}],
		"at": "@Custard Street Pam", "place": "pudding", "hint": "There's a lady who's always out in her yard on Custard Street, by the big spoon. She's in the same yellow as that thread. Tell Pam what she's been doing over there.",
		"talk": [["Norb", "Is that your wagon, Pam?"], ["Custard Street Pam", "It's for the garden, hon."], ["Norb", "There's half a birdhouse in it."], ["Custard Street Pam", "It's a big garden."]],
		"doubt": {"mini": "turns:mended", "then": [["Custard Street Pam", "...All right, hon. What is it you think I'm up to?"]]},
		"q": ["You're COPYING Biscuit Street. One screw at a time", "You're wearing them down. First they go soft, then you move IN", "You're fixing it for EMMETT, so he won't have to ask"], "right": 2,
		"wrong": ["Copy it, hon? Have you SEEN it?", "Move in? With that hydrant?", ""],
		"after": [["Custard Street Pam", "Not so loud, hon. He can hear a screwdriver from the porch."], ["Norb", "Why don't you just tell him?"], ["Custard Street Pam", "He used to do all of it. Both streets. If you had a squeak, you got my brother."],
			["Custard Street Pam", "Then he started dropping the hammer. He put it in a drawer, and he told everybody the mailbox was SUPPOSED to lean."], ["Norb", "..."], ["Custard Street Pam", "If I say I'm helping, it's a fight. If it's a mystery, he's out there by seven, in his good hat, looking for footprints."],
			["Norb", "He wants it stopped, Pam."], ["Custard Street Pam", "He's bought a magnifying glass, hon."], ["Norb", "...What size?"], ["Norb", "So what do I tell him?"], ["Custard Street Pam", "What do you usually tell people?"], ["Norb", "That it's bigger than any of us."],
			["Custard Street Pam", "Oh, he'd love that."]],
		"truth": "Nobody's taking over Biscuit Street. There's one lady with a wagon, putting it back the way he had it. I told Emmett it's very big. He's started a chart. I lent him some string.",
		"end": "Last night, somebody polished the big spoon on Custard Street. All of it. Nobody's owned up. Emmett's got a sore arm, and he says it's from pointing.",
		"post": ["BISCUIT STREET IN TOP SHAPE", "Resident demands to know why", "Fifteen things have been repaired on Biscuit Street, and nobody will say who did it. \"I won't stand for it,\" said one homeowner, from the bench. It's never been so comfortable."]},
]

const FACTS := ["The first screwdriver came three hundred years after the first screw. They just had to look at it, till then.", ["@Custard Street Pam", "She's lent me a level. My whole basement leans to the left. I thought it was me."]]


static func at() -> int: return int(G.cases.get("mended", 0)) if G.hero == "Norb" else 0
static func out(p: Place) -> bool: return p.key == "pudding" and G.hero == "Norb" and Biscuit.OUT


static func people(p: Place) -> void:
	if not out(p) or p.things.has("fx_box") or at() >= 0 and not Cases.is_open("mended"): return
	var done := at() < 0
	p.put("fx_box", BOX[0], BOX[1], 0, {}, {"id": "fx_box", "name": "The red mailbox", "look": "It's got a tag on it. \"EVIDENCE. DO NOT OIL.\" That's Emmett's writing." if done else "It's standing up very straight. I don't trust it."})
	p.put("fx_bench", BENCH[0], BENCH[1], 0, {}, {"id": "fx_bench", "name": "A bench", "look": "I've been on all of it. It doesn't pinch anywhere." if done else "It's a good bench. That's what's wrong with it."})
	if not done: p.put("fx_wagon", WAGON[0], WAGON[1], 15, {}, {"id": "fx_wagon", "name": "A little red wagon", "look": "It's got a sheet over it. That's how you know it's a wagon with something to hide."})


static var _wait := 0.0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	if g.busy > 0 or not out(g.place) or g.norb == null: return
	if not g.place.things.has("fx_box"): people(g.place)
	elif at() < 0 and g.place.things.has("fx_wagon") and g.norb.position.distance_to(Vector3(WAGON[0], 0, WAGON[1])) > 30.0: g.place.remove("fx_wagon")


## Each of its things turns up when it's wanted, and can be walked up to.
static func robot(g: Game) -> void:
	var was: Variant = G.cases.get("mended")
	for n in [1, -1]:
		G.cases["mended"] = n
		await g.go("basement", "stairs")
		g.places.erase("pudding")
		await g.go("pudding", "porch")
		people(g.place)
		for id: String in ["fx_box", "fx_bench", "fx_wagon"]:
			var there := g.place.things.has(id)
			if there != (n > 0 or id != "fx_wagon"): push_error("ROBOT FAILED %s at %d: %s" % [id, n, there])
			elif there and g.place.path(g.norb.position, g.place.things[id].at).is_empty(): push_error("ROBOT FAILED no way to " + id)
	if was == null: G.cases.erase("mended")
	else: G.cases["mended"] = was

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	var tape := Color("f0e6c0")
	match kind:
		"fx_box":
			m.size = Vector3(0.6, 1.3, 0.5)
			m.box(Vector3(0, 0.5, 0), Vector3(0.1, 1.0, 0.1), Color("f4efe2"), 1)
			m.box(Vector3(0, 1.12, 0), Vector3(0.34, 0.22, 0.52), Color("c03a30"))
			m.at(Vector3(0, 1.23, 0), Vector3(90, 0, 0)).cyl(Vector3(0, -0.26, 0), 0.17, 0.17, 0.52, Color("c03a30"), 0, 0, 16).at()
			m.box(Vector3(0, 1.14, 0.265), Vector3(0.28, 0.24, 0.02), Color("a82f26")).ball(Vector3(0, 1.24, 0.285), Vector3.ONE * 0.022, Color("e8c860"))
			m.box(Vector3(0.18, 1.3, 0.02), Vector3(0.02, 0.18, 0.05), Color("f0d060"))
			m.box(Vector3(-0.08, 1.05, 0.28), Vector3(0.13, 0.07, 0.006), tape, 0, 0.04)
			m.say(Vector3(-0.08, 1.05, 0.288), Vector3.ZERO, "14", 0.07, Color("2a2420"))
		"fx_bench":
			m.size = Vector3(1.7, 0.9, 0.6)
			var green := Color("4a7a52")
			for x: float in [-0.68, 0.68]:
				m.box(Vector3(x, 0.21, 0), Vector3(0.07, 0.42, 0.46), Color("33383a")).bar(Vector3(x, 0.4, -0.2), Vector3(x, 0.86, -0.3), 0.035, Color("33383a"))
			for i in 4: m.box(Vector3(0, 0.44, -0.17 + i * 0.12), Vector3(1.66, 0.04, 0.1), green if i != 2 else Color("6aa870"), 1)
			for i in 3: m.box(Vector3(0, 0.58 + i * 0.12, -0.235 - i * 0.026), Vector3(1.66, 0.09, 0.03), green, 1)
			m.box(Vector3(0.5, 0.7, -0.235), Vector3(0.13, 0.07, 0.006), tape, 0, 0.04)
			m.say(Vector3(0.5, 0.7, -0.225), Vector3.ZERO, "15", 0.07, Color("2a2420"))
			for q: Array in [[0.9, 0.5], [1.05, 1.0], [0.96, 1.6]]: m.cyl(Vector3(q[0], 0.01, q[1]), 0.06, 0.06, 0.012, Color("6aa870"))
		"fx_wagon":
			m.size = Vector3(1.3, 0.8, 0.7)
			var red := Color("c8342c")
			m.box(Vector3(0, 0.3, 0), Vector3(1.0, 0.06, 0.56), red.darkened(0.2))
			for s: float in [-1.0, 1.0]:
				m.box(Vector3(0, 0.42, s * 0.27), Vector3(1.0, 0.2, 0.03), red).box(Vector3(s * 0.49, 0.42, 0), Vector3(0.03, 0.2, 0.56), red)
				for x: float in [-0.34, 0.34]: m.at(Vector3(x, 0.15, s * 0.3), Vector3(90, 0, 0)).cyl(Vector3(0, -0.03, 0), 0.15, 0.15, 0.06, Color("26262a"), 0, 0, 16).cyl(Vector3(0, 0.03 * s - 0.01, 0), 0.07, 0.07, 0.03, Color("e8e4d8"), 0, 0, 12).at()
			m.bar(Vector3(-0.5, 0.28, 0), Vector3(-0.98, 0.72, 0), 0.025, Color("33383a")).bar(Vector3(-0.98, 0.72, -0.12), Vector3(-0.98, 0.72, 0.12), 0.025, Color("33383a"))
			m.soft(Vector3(0.16, 0.56, 0), Vector3(0.66, 0.24, 0.54), 0.1, Color("f0e8d0"), 15)
			m.cyl(Vector3(-0.32, 0.52, 0.12), 0.05, 0.07, 0.18, Color("3a6aa8")).bar(Vector3(-0.32, 0.6, 0.12), Vector3(-0.38, 0.74, 0.12), 0.012, Color("c8ccd0")) # oil
			m.cyl(Vector3(-0.3, 0.52, -0.12), 0.06, 0.06, 0.13, Color("d8b050")).cyl(Vector3(-0.3, 0.59, -0.12), 0.062, 0.062, 0.03, Color("8a8e96")) # brass screws
			m.box(Vector3(0.2, 0.42, 0.292), Vector3(0.24, 0.17, 0.006), Color("f8f4e8"), 0, 0.04) # the list
			for i in 5: m.box(Vector3(0.18, 0.48 - i * 0.028, 0.297), Vector3(0.16, 0.008, 0.004), Color("4a4a58"))
		_: return false
	return true

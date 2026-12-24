class_name Paint
extends RefCounted
## The big things for the lair: paint, floors, and furniture that costs dollars. The rows are in lair.gd (THINGS with -3,
## and what they cost in PRICES), and this is what they look like, what they do, and the page of The Master Plan called Paint.
## Kept in Extras.box("paint"): "own" {id: true}, "wall" and "floor" which one's up now, "gong" and "ball" how many times.

const KEEPS := ["paint"]
## [id, name, dollars, color, pattern, what he says]
const WALLS := [
	["w_old", "The old paneling", 0, "7a5a3e", 17, "It came with the house. So did I."],
	["w_green", "Command Center Green", 15, "4a6a52", 0, "It's the green they use in SUBMARINES. I've read that. On the TIN."],
	["w_brick", "Bricks", 25, "8a4a3a", 2, "They're real bricks. They're a picture of real bricks."],
	["w_stripe", "Gentleman's Stripe", 20, "5a3a5a", 8, "It makes the ceiling look TALLER. It makes me look like a tent."],
	["w_tartan", "Ancestral Tartan", 25, "7a2a34", 16, "It's my clan's. I don't have a clan. This is the first DAY."],
	["w_ship", "Hull Of A Starship", 25, "6a7a8a", 10, "Every panel's got a number on it. None of them open. I've CHECKED."],
	["w_cow", "Cow", 20, "f0ece4", 18, "People ask \"why cow\". Nobody's ever asked a COW \"why wall\"."],
	["w_night", "The Void", 15, "26263a", 0, "It's black. It's not dark blue. If you say it's dark blue, you can LEAVE."],
]
const FLOORS := [
	["f_old", "Bare concrete", 0, "6f6a64", 13, "It's cold, it's hard, and it's honest. It's the only one down here who IS."],
	["f_wood", "Floorboards", 25, "8a6242", 1, "One of them creaks. I paid EXTRA for that. It's an alarm."],
	["f_shag", "Shag, 1974", 20, "b8743a", 4, "I dropped a chip in it. It's gone. The carpet knows where it is."],
	["f_check", "Black And White Tiles", 25, "d8d4cc", 5, "I can only step on the white ones now. It takes me an hour to get to BED."],
	["f_red", "Red Carpet", 25, "8a2a34", 4, "It's for famous people. I'm known to POLICE."],
	["f_deck", "Bridge Of A Starship", 30, "4a5866", 10, "It hums. That's the boiler. Don't TELL me it's the boiler."],
	["f_grass", "Lawn", 20, "4f8f42", 6, "I've brought the outside IN. On my terms. There's no WEATHER."],
]
const FACTS := [
	"You paint a room from the top down. Gravity does the bottom half. That's why I only bought HALF a tin.",
	"Queen Victoria's wallpaper had arsenic in it. It was a lovely green. People were DYING to have it.",
	"A chandelier's only a lamp that's been to COLLEGE.",
	"The man who invented the bean bag was sitting on something else at the time. Think about THAT.",
	["basement", "Feng shui says never put your bed in line with the door. I haven't GOT a door. I've got stairs, and Mom."],
	["basement", "Beige isn't a color. It's what's left when everybody's compromised."],
	["basement", "This room's got four corners. Most people only use two. AMATEURS."],
]


static func box() -> Dictionary: return Extras.box("paint")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func find(id: String) -> Array:
	for q: Array in WALLS + FLOORS: if q[0] == id: return q
	return []


static func has(id: String) -> bool: return find(id)[2] == 0 or sub("own").has(id)
static func up(id: String) -> bool: return now("floor" if id.begins_with("f_") else "wall")[0] == id


## What's on the walls, or the floor. It's only ever his: in 1989 it's the old paneling.
static func now(which: String) -> Array:
	var l: Array = FLOORS if which == "floor" else WALLS
	var q := find(str(box().get(which, ""))) if G.hero == "Norb" and G.special == "" else []
	return q if q else l[0]


static func page() -> Array:
	return (WALLS + FLOORS).map(func(q: Array) -> Array: return ["paint", q[0], ("Floor: " if q[0][0] == "f" else "Walls: ") + q[1], ("on the floor" if q[0][0] == "f" else "on the walls") if up(q[0]) else ("yours" if has(q[0]) else "$%d" % q[2]), q[5]])


## Puts it up, and he does it all in one night with a very small brush.
static func put_up(g: Game, id: String) -> void:
	box()["floor" if id.begins_with("f_") else "wall"] = id
	if g.place.key != "basement": return
	Sound.play("rustle")
	await g.ui.fade(1.0, 0.3 if not g.robot else 0.01)
	var at := g.norb.position
	var old: Place = g.places.basement
	g.places.erase("basement")
	await g.go("basement", at, 45.0, true)
	old.queue_free()
	await g.ui.fade(0.0, 0.4 if not g.robot else 0.01)
	Sound.play("win")
	g.bark(find(id)[5])


static func medal(id: String) -> bool: return id == "pt_all" and sub("own").size() >= WALLS.size() + FLOORS.size() - 2
const MEDALS := {"pt_all": ["Color Theory", "I've owned every wall. The walls have never owned ME. Mostly.", "Buy every kind of wall and floor for the basement."]}
static func left() -> Array: return [["Walls and floors", sub("own").size(), WALLS.size() + FLOORS.size() - 2, "They're in The Master Plan, under Paint.", "The Master Plan's got a page about it."]]


# ================================================================ what they do

const VERBS := {"lr_gong": "Strike the gong", "lr_fizz": "Get a Fizz", "lr_massage": "Sit in the massage chair", "lr_swing": "Pull the third book", "lr_foosball": "Play foosball, alone", "lr_fog": "Switch on the fog", "lr_cooler": "Stand at the water cooler", "lr_tank": "Look in the castle", "lr_bust": "Look at himself"}


static func verb(id: String) -> String: return VERBS.get(id, "")


static func use(s: Story, id: String) -> bool:
	if not VERBS.has(id): return false
	var g := s.g
	var n := int(box().get(id, 0))
	box()[id] = n + 1
	var turn := func(l: Array) -> Variant: return l[n % l.size()]
	match id:
		"lr_gong":
			Sound.play("clunk")
			Sound.play("thud", -4.0)
			await g.talk(turn.call([[["Mom", "Is it dinner, hon?"], ["Norb", "No, Mother. It's a GONG."], ["Mom", "...Is it dinner NOW?"]], [["Norb", "Let the council be seated."], ["Norb", "The council's seated. The council's got a cramp."]], [["Mom", "Norbert, Mrs. Hendershot's on the phone."], ["Norb", "Tell her it's CEREMONIAL."], ["Mom", "She says it's eleven at night."], ["Norb", "That's WHEN they're held!"]]]))
		"lr_fizz":
			Sound.play("fizz")
			G.nerve = 1.0
			g.bark(turn.call(["My own machine. In my own ROOM. I've put a quarter in, and I've taken the quarter OUT.", "It gave me two. We both know what that means. We're FRIENDS now.", "It says \"SOLD OUT\". It's lying. It wants me to ask NICELY.", "It hums a bit sharp. The boiler's a bit flat. Between them, there's a TUNE."]))
		"lr_massage":
			Sound.play("hum")
			G.nerve = 1.0
			g.bark(turn.call(["Ohhhh nnno. Ohhh nno. It's f-f-found something.", "It's got five settings. They're all \"FISTS\".", "It asked how much I weigh. I said that's between me and the SCALE.", "I've been in here since Tuesday. What day is it? Don't TELL me."]))
		"lr_swing":
			Sound.play("creak")
			await g.talk(turn.call([[["Norb", "You pull the third book, and it swings open."], ["Norb", "And behind it there's a wall."], ["Norb", "I couldn't afford the room."]], [["Norb", "It's a secret door. It's a secret that it's not a DOOR."]], [["Norb", "Somebody's left a note back here. \"Hi hon. Dusted. Love, Mom.\""], ["Norb", "NOWHERE'S safe."]]]))
		"lr_foosball":
			var mine := randi_range(6, 9)
			Sound.play("thump")
			g.bark(["I've won, 10 to %d. I've also LOST, 10 to %d. It's been emotional." % [mine, mine], "Me against me. I know all my MOVES. So does he.", "The goalkeeper's been standing there since 1983. I've given him the day off. He's still THERE."][n % 3])
		"lr_fog":
			Sound.play("whoosh")
			await g.ui.fade(0.45, 0.6)
			g.bark(turn.call(["Atmosphere. You can't BUY that. ...Twenty five dollars.", "I can't see the bed. I can't see my FEET. I couldn't see them before.", "\"Norbert, is something on FIRE?\" It's MOOD, Mother!"]))
			await g.ui.fade(0.0, 1.2)
		"lr_cooler":
			Sound.play("splash", -8.0)
			g.bark(turn.call(["So. Did you see the game? ...No. Me neither. Good TALK.", "Glug, it said. That's the most anybody's said to me at WORK.", "I heard they're letting somebody go. There's only ME here."]))
		"lr_tank": g.bark(turn.call(["There's a castle. There's no fish. They're under SIEGE.", "Something's moved the drawbridge. There's nothing IN there.", "I put a tiny flag on it. It's a claim. I own a CASTLE."]))
		"lr_bust": g.bark(turn.call(["The sculptor asked which was my good side. I said, \"The FRONT.\"", "He's ten percent larger than me. He's what I'm growing INTO.", "I dust him. He's never once dusted ME."]))
	return true


# ================================================================ what they're made of

const STEEL := Color("9aa0a6")
const GOLD := Color("d8a838")
const WOOD := Color("7a5638")
const DARK := Color("26262c")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		"lr_case": # his small plastic people, with a light on them
			m.size = v.call(1.3, 1.8, 0.45)
			m.box(v.call(0, 0.2, 0), v.call(1.3, 0.4, 0.44), WOOD, 1).box(v.call(0, 1.76, 0), v.call(1.3, 0.08, 0.44), WOOD, 1).box(v.call(0, 1.08, -0.2), v.call(1.26, 1.3, 0.03), Color("2a3a4a"))
			for x: float in [-0.63, 0.63]: m.box(v.call(x, 1.08, 0), v.call(0.035, 1.3, 0.42), WOOD, 1)
			var who: Array = Array(str(o.get("figs", "")).split(",", false))
			for i in 3: m.box(v.call(0, 0.42 + i * 0.44, 0), v.call(1.24, 0.025, 0.4), Color("c8dce8"))
			for i in who.size(): ComicBooks.small(m, v.call(-0.52 + (i % 6) * 0.208, 0.44 + (i / 6) * 0.44, 0.04 if i % 2 == 0 else -0.06), who[i], 0.86)
			m.light(v.call(0, 1.4, 0.4), Color("e8f4ff"), 0.8, 2.2)
		"lr_neon":
			m.size = v.call(1.5, 0, 0.1)
			m.box(v.call(0, 1.85, 0.03), v.call(1.4, 0.6, 0.04), DARK).say(v.call(0, 1.83, 0.075), Vector3.ZERO, "LAIR", 0.5, Color("ff5aa8"), "title")
			for q: Array in [[0, 2.11, 1.3, 0.03], [0, 1.59, 1.3, 0.03], [-0.65, 1.85, 0.03, 0.52], [0.65, 1.85, 0.03, 0.52]]: m.box(v.call(q[0], q[1], 0.07), v.call(q[2], q[3], 0.03), Color("5ae8ff"), 0, 2.0)
			m.light(v.call(0, 1.8, 0.6), Color("ff7ac0"), 1.3, 3.2)
		"lr_fizz":
			m.size = v.call(0.9, 1.9, 0.75)
			m.soft(v.call(0, 0.95, 0), v.call(0.9, 1.9, 0.74), 0.05, Color("2a7a4a")).box(v.call(-0.1, 1.3, 0.375), v.call(0.62, 0.9, 0.02), Color("d8f8e0"), 0, 0.9).say(v.call(-0.1, 1.32, 0.39), v.call(0, 0, 90), "FIZZ", 0.34, Color("1c5a34"), "title")
			for i in 5: m.box(v.call(0.34, 1.6 - i * 0.12, 0.38), v.call(0.12, 0.07, 0.02), [Color("e8c848"), Color("e84a3a"), Color("5a9ae8"), Color("f0f0f0"), Color("e88ac0")][i])
			m.box(v.call(-0.02, 0.36, 0.375), v.call(0.66, 0.24, 0.03), DARK).cyl(v.call(-0.1, 0.27, 0.36), 0.04, 0.04, 0.13, Color("5ad87a")).light(v.call(0, 1.2, 0.8), Color("a8ffc0"), 1.0, 2.8)
		"lr_massage":
			m.size = v.call(0.9, 1.3, 1.0)
			var c := Color("3a2a2a")
			m.soft(v.call(0, 0.3, 0.05), v.call(0.86, 0.36, 0.8), 0.1, c, 15).at(v.call(0, 0.8, -0.32), v.call(-14, 0, 0)).soft(Vector3.ZERO, v.call(0.74, 0.95, 0.24), 0.1, c.lightened(0.08), 15)
			for x: float in [-0.12, 0.12]: for y: float in [-0.2, 0.05, 0.28]: m.ball(v.call(x, y, 0.13), v.call(0.06, 0.06, 0.04), c.lightened(0.2))
			m.at()
			for x: float in [-0.4, 0.4]: m.soft(v.call(x, 0.55, 0.05), v.call(0.18, 0.2, 0.74), 0.06, c)
			m.soft(v.call(0, 0.24, 0.55), v.call(0.6, 0.3, 0.2), 0.08, c.lightened(0.1), 15).box(v.call(0.4, 0.67, 0.25), v.call(0.12, 0.03, 0.2), DARK).ball(v.call(0.4, 0.7, 0.25), v.call(0.025, 0.02, 0.025), Color("ff4a3a"), 0, 1.5)
		"lr_gong":
			m.size = v.call(1.2, 1.6, 0.45)
			for x: float in [-0.54, 0.54]: m.box(v.call(x, 0.8, 0), v.call(0.09, 1.6, 0.09), Color("7a2a24")).box(v.call(x, 0.04, 0), v.call(0.12, 0.08, 0.44), Color("7a2a24"))
			m.box(v.call(0, 1.6, 0), v.call(1.36, 0.1, 0.12), Color("7a2a24")).at(v.call(0, 0.9, 0), v.call(90, 0, 0)).cyl(v.call(0, -0.02, 0), 0.42, 0.42, 0.04, GOLD, 0, 0.15, 24).cyl(v.call(0, 0.02, 0), 0.14, 0.12, 0.04, GOLD.lightened(0.2), 0, 0.15, 16).at()
			for x: float in [-0.2, 0.2]: m.bar(v.call(x, 1.56, 0), v.call(x, 1.26, 0), 0.012, DARK)
			m.bar(v.call(0.44, 0.5, 0.1), v.call(0.56, 1.0, 0.1), 0.02, WOOD).ball(v.call(0.44, 0.48, 0.1), v.call(0.07, 0.07, 0.07), Color("f0e8d0"))
		"lr_tank":
			m.size = v.call(1.3, 1.35, 0.5)
			m.box(v.call(0, 0.3, 0), v.call(1.3, 0.6, 0.48), DARK).box(v.call(0, 0.98, -0.2), v.call(1.2, 0.72, 0.04), Color("2a6a9a"), 0, 0.35).box(v.call(0, 0.64, 0), v.call(1.22, 0.07, 0.42), Color("e8b0c0")).box(v.call(0, 1.36, 0), v.call(1.3, 0.05, 0.48), DARK)
			for x: float in [-0.63, 0.63]: m.box(v.call(x, 0.98, 0.2), v.call(0.03, 0.74, 0.03), STEEL)
			for q: Array in [[-0.25, 0.44], [0.25, 0.44], [0.0, 0.32]]: m.cyl(v.call(q[0], 0.67, 0), 0.1, 0.1, q[1], Color("a8a4a0"), 2, 0, 10).cyl(v.call(q[0], 0.67 + q[1], 0), 0.13, 0.01, 0.14, Color("b84a5a"), 0, 0, 10)
			m.box(v.call(0, 0.76, 0.02), v.call(0.5, 0.18, 0.12), Color("a8a4a0"), 2).box(v.call(0, 0.74, 0.09), v.call(0.12, 0.14, 0.01), DARK)
			for x: float in [-0.5, 0.48]: m.bar(v.call(x, 0.66, 0), v.call(x + 0.05, 1.1, 0), 0.03, Color("4a9a4a"), 0, 0, 5, 0.01)
			m.light(v.call(0, 1.1, 0.4), Color("8ad0ff"), 1.0, 2.6)
		"lr_swing":
			m.size = v.call(1.4, 2.0, 0.42)
			m.box(v.call(0, 1.0, -0.18), v.call(1.4, 2.0, 0.04), WOOD.darkened(0.2), 1)
			for x: float in [-0.68, 0.68]: m.box(v.call(x, 1.0, 0), v.call(0.05, 2.0, 0.4), WOOD, 1)
			for i in 5: m.box(v.call(0, 0.03 + i * 0.485, 0), v.call(1.36, 0.05, 0.4), WOOD, 1)
			for i in 44:
				var h := 0.27 + ((i * 7) % 5) * 0.025
				m.box(v.call(-0.6 + (i % 11) * 0.12, 0.06 + (i / 11) * 0.485 + h / 2, 0.02), v.call(0.09, h, 0.26), [Color("7a2a34"), Color("2a4a6a"), Color("3a6a4a"), Color("8a6a3a"), Color("5a3a5a"), Color("c8b898")][(i * 5) % 6])
			m.at(v.call(-0.36, 1.2, 0.12), v.call(24, 0, 0)).box(Vector3.ZERO, v.call(0.1, 0.32, 0.26), Color("d8383a")).at() # the third book
		"lr_chandelier":
			m.size = v.call(0.8, 0, 0.8)
			m.bar(v.call(0, 3.3, 0), v.call(0, 2.75, 0), 0.015, GOLD).ball(v.call(0, 2.7, 0), v.call(0.09, 0.12, 0.09), GOLD)
			for i in 8:
				var a := i * TAU / 8
				var e := Vector3(cos(a) * 0.42, 2.66, sin(a) * 0.42)
				m.bar(v.call(0, 2.62, 0), e, 0.02, GOLD).cyl(e, 0.025, 0.025, 0.12, Color("f4ecd8")).ball(e + v.call(0, 0.16, 0), v.call(0.025, 0.045, 0.025), Color("ffd890"), 0, 2.4)
				m.ball(e + v.call(0, -0.08, 0), v.call(0.025, 0.05, 0.025), Color("d8f0ff"), 0, 0.6).ball(v.call(cos(a + 0.4) * 0.2, 2.5, sin(a + 0.4) * 0.2), v.call(0.022, 0.05, 0.022), Color("d8f0ff"), 0, 0.6)
			m.light(v.call(0, 2.2, 0), Color("ffe0a8"), 1.5, 4.4)
		"lr_goodrug":
			m.size = v.call(2.4, 0, 1.6)
			m.box(v.call(0, 0.026, 0), v.call(2.4, 0.05, 1.6), Color("7a2434"), 15).box(v.call(0, 0.053, 0), v.call(2.16, 0.004, 1.36), Color("d8b060"), 15).box(v.call(0, 0.057, 0), v.call(2.04, 0.004, 1.24), Color("2a3a5a"), 15)
			for q: Array in [[0, 0, 0.7], [-0.66, 0, 0.4], [0.66, 0, 0.4]]: m.at(v.call(q[0], 0.062, q[1]), v.call(0, 45, 0)).box(Vector3.ZERO, v.call(q[2], 0.004, q[2]), Color("d8b060"), 15).box(v.call(0, 0.004, 0), v.call(q[2] * 0.7, 0.004, q[2] * 0.7), Color("a83a44"), 15).at()
			for i in 13: for x: float in [-1.24, 1.24]: m.box(v.call(x, 0.01, -0.72 + i * 0.12), v.call(0.1, 0.012, 0.03), Color("e8dcc0"))
		"lr_foosball":
			m.size = v.call(1.4, 0.95, 0.85)
			for x: float in [-0.58, 0.58]: for z: float in [-0.32, 0.32]: m.box(v.call(x, 0.35, z), v.call(0.09, 0.7, 0.09), DARK)
			m.box(v.call(0, 0.76, 0), v.call(1.4, 0.16, 0.8), WOOD, 1).box(v.call(0, 0.85, 0), v.call(1.26, 0.02, 0.66), Color("3a8a4a")).box(v.call(0, 0.862, 0), v.call(0.02, 0.004, 0.66), Color("f0f0e8"))
			for z: float in [-0.37, 0.37]: m.box(v.call(0, 0.9, z), v.call(1.4, 0.16, 0.06), WOOD, 1)
			for x: float in [-0.67, 0.67]: m.box(v.call(x, 0.9, 0), v.call(0.06, 0.16, 0.8), WOOD, 1)
			for i in 6:
				var x := -0.5 + i * 0.2
				m.bar(v.call(x, 1.0, -0.56), v.call(x, 1.0, 0.56), 0.012, STEEL).bar(v.call(x, 1.0, 0.5 if i % 2 else -0.5), v.call(x, 1.0, 0.62 if i % 2 else -0.62), 0.03, DARK)
				for z: float in ([0.0] if i in [0, 5] else [-0.2, 0.0, 0.2]): m.box(v.call(x, 0.96, z), v.call(0.05, 0.15, 0.06), Color("d8383a") if i % 2 else Color("3a6ad8")).ball(v.call(x, 1.06, z), v.call(0.03, 0.035, 0.03), Color("e0b090"))
		"lr_bust":
			m.size = v.call(0.55, 1.75, 0.5)
			var c := Color("e8e4dc")
			m.box(v.call(0, 0.05, 0), v.call(0.54, 0.1, 0.5), c.darkened(0.12)).cyl(v.call(0, 0.1, 0), 0.19, 0.17, 0.85, c.darkened(0.08), 0, 0, 14).box(v.call(0, 0.98, 0), v.call(0.48, 0.08, 0.44), c.darkened(0.12))
			m.ball(v.call(0, 1.1, 0), v.call(0.24, 0.13, 0.15), c).ball(v.call(0, 1.36, 0), v.call(0.14, 0.17, 0.14), c).ball(v.call(0, 1.24, 0.06), v.call(0.13, 0.12, 0.1), c.darkened(0.06)) # the beard
			m.cyl(v.call(0, 1.47, 0), 0.23, 0.23, 0.02, c).cyl(v.call(0, 1.48, 0), 0.14, 0.12, 0.12, c).ball(v.call(0, 1.35, 0.14), v.call(0.025, 0.035, 0.03), c)
			for x: float in [-0.055, 0.055]: m.ball(v.call(x, 1.4, 0.125), v.call(0.035, 0.03, 0.015), c.darkened(0.25))
			m.box(v.call(0, 0.7, 0.18), v.call(0.26, 0.1, 0.02), GOLD)
		"lr_fog":
			m.size = v.call(0.5, 0.4, 0.4)
			m.box(v.call(0, 0.17, 0), v.call(0.46, 0.28, 0.32), DARK).cyl(v.call(0, 0.31, 0), 0.07, 0.07, 0.08, STEEL).ball(v.call(0.16, 0.2, 0.165), v.call(0.02, 0.02, 0.01), Color("5aff7a"), 0, 1.5)
			for i in 9: m.ball(v.call(sin(i * 2.3) * (0.25 + i * 0.05), 0.03, 0.2 + cos(i * 1.7) * 0.15 + i * 0.04), v.call(0.18, 0.03, 0.13), Color("b8b8d0"), 0, 0.3)
		"lr_cooler":
			m.size = v.call(0.45, 1.5, 0.45)
			m.box(v.call(0, 0.5, 0), v.call(0.42, 1.0, 0.4), Color("e8ecee")).box(v.call(0, 0.78, 0.2), v.call(0.3, 0.2, 0.02), Color("b8c0c4")).cyl(v.call(0, 1.0, 0), 0.07, 0.17, 0.12, Color("8ac8e8"), 0, 0.2).cyl(v.call(0, 1.12, 0), 0.18, 0.18, 0.36, Color("8ac8e8"), 0, 0.2, 14).ball(v.call(0, 1.48, 0), v.call(0.18, 0.05, 0.18), Color("a8d8f0"), 0, 0.2)
			for x: float in [-0.07, 0.07]: m.box(v.call(x, 0.84, 0.23), v.call(0.05, 0.06, 0.05), Color("d8383a") if x > 0 else Color("3a6ad8"))
			m.cyl(v.call(0.25, 0.7, 0.08), 0.04, 0.05, 0.34, Color("f8f8f4"))
		_: return false
	return true


static func robot(g: Game) -> void:
	var s := g.story
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	var cost := 0
	for q: Array in WALLS + FLOORS:
		cost += q[2]
		if q[2] > 0: sub("own")[q[0]] = true
		await put_up(g, q[0])
		if not up(q[0]) or not g.place.things.has("lr_plans") or g.place.key != "basement": push_error("ROBOT FAILED %s didn't go up" % q[0])
	if not medal("pt_all"): push_error("ROBOT FAILED no medal for walls")
	var more := 0
	for id: String in Lair.PRICES:
		more += Lair.PRICES[id]
		Lair.sub("own")[id] = true
		await Lair.arrange(g, id)
		if not g.place.things.has("lr_" + id): push_error("ROBOT FAILED no room for %s" % id)
		else: await Extras.use(s, "lr_" + id)
	for id: String in VERBS:
		if not g.place.things.has(id): push_error("ROBOT FAILED there's no %s" % id)
		for i in 3: await use(s, id)
	print("PAINT walls and floors $", cost, ", furniture $", more)
	for k: String in ["floor", "wall"]: # all still there after a change of walls
		var n: int = Lair.sub("at").size()
		await put_up(g, "w_cow" if k == "wall" else "f_shag")
		if Lair.sub("at").size() != n: push_error("ROBOT FAILED %d things went missing" % (n - Lair.sub("at").size()))
	if not Lair.sub("sets").has("office") or not Lair.sub("sets").has("palace"): push_error("ROBOT FAILED the new sets: %s" % [Lair.sub("sets").keys()])
	# and from the page itself: too poor, and then not
	var m := Lair.Plan.new({"page": 1, "row": 0})
	m.begin()
	Purse.spend(Purse.cash())
	sub("own").erase("w_cow")
	box()["wall"] = "w_old"
	m.at_ = m.rows().find_custom(func(r: Array) -> bool: return r[1] == "w_cow")
	m.choose()
	if has("w_cow"): push_error("ROBOT FAILED he got a cow for nothing")
	Purse.earn(g, 20)
	m.press() # and it asks, before any money goes
	if has("w_cow") or Purse.cash() != 20: push_error("ROBOT FAILED he bought a cow without being asked")
	m.press()
	if not has("w_cow") or Purse.cash() != 0: push_error("ROBOT FAILED he couldn't buy a cow")
	m.free()

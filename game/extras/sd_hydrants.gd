class_name SdHydrants
extends RefCounted
## Somebody's Painting The Hydrants. Six of them, in the streets around his own. Each time he finds one there's a dot on his map, and
## the dots are a face with one eye. So he works out where the other eye goes, and waits there. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Where they are only makes a face on the map, which is seen from the corner (Atlas.spot), so if a street moves, work them out again.
## Sides.sub("sd_hydrants"): f {n: 1} (found), t (when he last found one), eye (what he painted, 1 to 3), told, r (how many reports he's had),
## hand (which one he left his hand on, from 1).

const SIDE := {"id": "sd_hydrants", "n": 2, "title": "Somebody's Painting The Hydrants", "sticker": "eye",
	"lead": "It's a DUCK. It was a fire hydrant YESTERDAY. There's paint on the road, and it goes on. So there's MORE of them.",
	"truth": "It's a face, and it's looking at one window. She's got eight weeks to lie there, and now she's got something to look BACK at."}
const NAMES := {"Tansy": "ffd890"}
const LOOKS := {"Tansy": {"skin": "c08a64", "hair": "241c1c", "hair_style": "pony", "top": "f0d050", "legs": "f0d050", "tall": 0.72}}
const FACTS := ["Every hydrant's got a number. I know ours. I don't say it out LOUD.", "You can't park by a fire hydrant. It's the only thing in town with any PRIVACY.",
	"They used to paint hydrants different colors, for how much water's in them. Yellow's not much. A DUCK, nobody's sure."]

## [x, z, which street, what it is, what he says, what goes on its page]
const ALL := [
	[-31.0, 36.6, "Maple Street", "duck", "It's a DUCK. It was RED yesterday. Somebody's given it a beak. And EYELASHES.", "Maple Street: a duck, with eyelashes."],
	[-7.4, 24.0, "Farm Lane", "bee", "It's a bee. It's wearing SHOES. Only the one pair. I don't know what the other legs are supposed to DO.", "Farm Lane, near ours: a bee, in shoes. One pair."],
	[-0.6, -6.0, "Farm Lane", "space", "It's an ASTRONAUT. There's a flag on the arm. It isn't OUR flag. It's got a hydrant on it.", "Farm Lane, in the middle: an astronaut. Not one of ours."],
	[-7.4, -30.0, "Farm Lane", "cat", "It's a cat. It's got one ear up. It can hear something. It won't say WHAT.", "Farm Lane, at the top: a cat, listening."],
	[-74.0, -19.4, "Syrup Street", "penguin", "A PENGUIN. In a bow tie. At nine in the MORNING. He's overdressed, and he KNOWS it.", "Syrup Street: a penguin, in a bow tie."],
	[-62.6, 22.0, "Whisk Lane", "sheriff", "That's the SHERIFF. That's his mustache. It's the first time I've ever seen him stand up STRAIGHT.", "Whisk Lane: the Sheriff. It's very like him."],
]
const EYE := [-55.6, -47.4] # the hydrant that's always been there, on Butter Street
const MOUTH := [5, 0, 1, 2, 3] # from one end of it to the other
const HOMES := ["b1", "b2", "b4", "b5"] # hers is the first of these that's there, and shut

const EYES := ["An eye. WINKING.", "A man in a very good hat", "Somebody small and green, waving"]
const KINDS := ["", "wink", "hat", "zib"]
const DONE_IT := [
	[["Gladys", "Winking. That's sassy. She'll like that."], ["Norb", "It's not sassy. It's a SIGNAL. It means \"I know, and I know you know.\""], ["Gladys", "That's what sassy IS, rookie."]],
	[["Gladys", "Is that you?"], ["Norb", "It's a man in a HAT. It could be anybody."], ["Gladys", "He's got your chins."], ["Norb", "...He's got my BEARING."]],
	[["Gladys", "Who's that, then?"], ["Norb", "I'm not at liberty to say. He's got a nice WAVE, though."], ["Gladys", "He's missing a finger."], ["Norb", "He ISN'T."]],
]
const SEEN := [
	["Tansy", "It's WINKING! It wasn't there yesterday, and now it's winking at ME!"],
	["Tansy", "It's a man in a hat! He's looking right up here, like he's on GUARD!"],
	["Tansy", "It's an ALIEN! He's WAVING! I waved back! I did it before I could stop!"],
]
const GIVE := ["My second best pen", "How to write it down in CODE", "A title. In WRITING."]
const GAVE := [
	[["Tansy", "It clicks!"], ["Norb", "It clicks TWICE. Once is on. Twice is so they know you're not afraid of them."]],
	[["Norb", "Every letter's the one before it. Except on Sundays."], ["Tansy", "What is it on Sundays?"], ["Norb", "On Sundays you just write it NORMALLY. Nobody expects that."]],
	[["Norb", "\"EYES, BISCUIT STREET. FULL TIME.\" I've signed it. That makes it REAL."], ["Tansy", "Do I get a badge?"], ["Norb", "I'm still waiting for MINE."]],
]
## What she's got for him, if he knocks again.
const REPORTS := [
	["\"Nothing. 9:15. Nothing. 9:16. Mailman. 9:17. Nothing, but you could tell there'd been a mailman.\"", "That's BEAUTIFUL work."],
	["\"Man with a ladder. He goes one way, and he comes back the other way. He's never once gone UP it.\"", "I KNOW. I've got a whole folder on him."],
	["\"Coat. That's you. Walked past. Looked at my window. Pretended to look at a bird.\"", "There WAS a bird."],
	["\"The lady across the street waters her plants. They're plastic. She TALKS to them.\"", "...Leave that one out. That one's hers."],
	["\"The same dog went by four times. It's one dog. It's got the one bent ear.\"", "Or it's four dogs, with ONE set of ears."],
	["\"My brother says he can see the pond from here. You can't. I didn't tell him.\"", "You'll go FAR."],
	["\"The cast comes off on Friday. I can go down and look at them all.\" I don't know. What if they're only hydrants?", "They're the BACKS of hydrants, from down here. You've got the good side."],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func found(i: int) -> bool: return sub().get("f", {}).has(str(i))
static func how_many() -> int: return sub().get("f", {}).size()
static func eye() -> int: return int(sub().get("eye", 0))
static func name_of(i: int) -> String: return "sd_hy%d" % i


static func can(p: Place) -> bool:
	return p.key == "pudding" and Streets.STAGE >= 1 and home(p) != "" and ALL.all(func(q: Array) -> bool: return Vector3(q[0], 0, q[1]).distance_to(p.nearest_free(Vector3(q[0], 0, q[1] + 1.0))) < 2.0)


static func home(p: Place) -> String:
	for k: String in HOMES:
		if Streets.LOTS.get(k, "") == "locked" and p.things.has("hs_k_" + k): return k
	return ""


## The one nearest to him that he hasn't found.
static func nearest(g: Game) -> int:
	var best := -1
	var least := INF
	for i in ALL.size():
		var far := Vector2(ALL[i][0], ALL[i][1]).distance_to(Vector2(g.norb.position.x, g.norb.position.z))
		if not found(i) and far < least:
			least = far
			best = i
	return best


static func note() -> Dictionary:
	var g: Game = Game.me
	if eye(): return {"hint": "There's a girl on Biscuit Street, at the window. Tell her. Don't tell her WHO.", "at": "hs_k_" + (home(g.place) if g.place.key == "pudding" else str(sub().get("home", HOMES[0])))}
	var slow := G.seconds - float(sub().get("t", 0.0)) > (45.0 if Settings.level == 0 else 110.0)
	if how_many() == ALL.size():
		return {"hint": "That's six. They're all on my map (%s). They make something, and there's a bit MISSING. Go where it should be." % Controls.key("map") + (" It's got one EYE. The other one goes on Butter Street." if slow else "")}
	var hint := "Painted hydrants: %d." % how_many()
	if g.place.key != "pudding" or g.norb == null: return {"hint": hint + " There's more of them, around our place."}
	var i := nearest(g)
	hint += " The paint on the road goes off toward %s." % ALL[i][2]
	if slow: hint += " I make it %s." % Sides.bearing(g.norb.position, Vector3(ALL[i][0], 0, ALL[i][1]))
	return {"hint": hint}


static func got() -> Array:
	var l: Array = []
	for i in ALL.size():
		if found(i): l.append(ALL[i][5])
	if eye(): l.append("The Fire Department did it. All of the Fire Department. She's ninety-one.")
	return l


# ================================================================ out in the street

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or p.things.has(name_of(0)): return
	for i in ALL.size(): p.put("sd_hydrant", ALL[i][0], ALL[i][1], 25, {"k": ALL[i][3]}, {"id": name_of(i), "name": "A fire hydrant", "reach": 1.3})
	_eye(p)
	_hand(p)


static func _eye(p: Place) -> void:
	p.remove("sd_hyeye")
	for n: Node3D in p._still.get_children(): # the plain one's under the paint
		if n.position.distance_to(Vector3(EYE[0], 0, EYE[1])) < 0.2: n.visible = false
	p.put("sd_hydrant", EYE[0], EYE[1], 25, {"k": KINDS[eye()]}, {"id": "sd_hyeye", "name": "A fire hydrant", "reach": 1.3, "free": true})


static func verb(id: String) -> String: return "Look at it" if id.begins_with("sd_hy") else ""
static func wants(id: String) -> bool: return id == name_of(0) and Sides.at(SIDE.id) == Sides.WAITING


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_hy"): return false
	var g := s.g
	if id == "sd_hyeye":
		if eye(): g.bark(["", "It's winking at the window. I'm not going to get in the WAY.", "That's a very fine figure of a hydrant.", "He's waving. I waved. It's only POLITE."][eye()])
		elif Sides.on(SIDE.id) and how_many() == ALL.size(): await _wait(s)
		else: g.bark(Fresh.of(["It's a hydrant. It's red. It's not trying to be ANYTHING.", "This one's plain. That's either nothing, or it's NEXT."]))
		return true
	var i := int(id.trim_prefix("sd_hy"))
	if i == hand():
		g.bark("It's still got my hand on it. She left it on. It's the most FAMOUS I've ever been." if eye() else Fresh.of(["I'm standing in front of it. Casually. Until everybody's gone.", "It's still my hand. I was hoping it'd be somebody ELSE'S by now."]))
		return true
	if Sides.at(SIDE.id) == Sides.DONE or found(i):
		g.bark(Fresh.of(["I've got this one down already.", "It hasn't moved. I'd KNOW.", "Whoever did this did the BACK as well. Nobody does the back."]))
		return true
	if not sub().has("f"): sub()["f"] = {}
	sub().f[str(i)] = 1
	sub()["t"] = G.seconds
	if not Sides.on(SIDE.id):
		await g.talk([["Norb", ALL[i][4]], ["Norb", "It's still WET. There's paint on the road, going off that way."], ["Norb", "One's a prank. TWO'S an organization. I'm putting them on the MAP."]])
		Sides.begin(g, SIDE.id)
	elif how_many() == ALL.size():
		await g.talk([["Norb", ALL[i][4]], ["Norb", "That's SIX. And there's no more paint on the road."], ["Norb", "Hold on. They're not just anywhere. They're... I need to look at my MAP."]])
		Sides.found(g, SIDE.id, "Six of them. They make something, on the map.")
		if Sides.frame().z > 0.0: await g.play(Atlas.new())
	elif how_many() == 4 and not sub().has("hand"): # he leans on it, to think
		sub()["hand"] = i + 1
		Sound.play("squeak")
		_hand(g.place)
		await g.talk([["Norb", ALL[i][4]], ["Norb", "That's four. I'm leaning on this one, to think."], ["Norb", "..."], ["Norb", "It's WET."], ["Norb", "That's my HAND. That's all five of them, clear as a bell. I've been careful about those since 2009."],
			["Norb", "I can't wipe it off. That's TAMPERING. I can't leave it. That's a CONFESSION."], ["Norb", "I'll have to solve it before anybody LOOKS."]])
		Sides.found(g, SIDE.id, "Four on the map. One of them's got my hand on it.")
	else:
		g.bark(ALL[i][4])
		Sides.found(g, SIDE.id, "%d on the map." % how_many())
	return true


static func hand() -> int: return int(sub().get("hand", 0)) - 1

static func _hand(p: Place) -> void:
	if hand() < 0 or not p.things.has(name_of(hand())) or p.has_meta("sd_hand"): return
	var n := Kit.prop("sd_hand")
	p.things[name_of(hand())].node.add_child(n)
	p.set_meta("sd_hand", n)


static func _wait(s: Story) -> void:
	var g := s.g
	g.lock()
	var dark := g._light_to > 20.5 or g._light_to < 5.0
	await g.talk([["Norb", "Six dots and they make a FACE. It's got a mouth, and it's got one eye."], ["Norb", "And the other eye goes right HERE."]])
	if not dark:
		g.lock()
		var i := await g.ask(["Wait behind the hedge till it's dark", "Not yet"])
		g.hush()
		g.loose()
		if i == 1:
			g.loose()
			return
	g.ui.fade(1.0, 0.6)
	await g.wait(0.8)
	if not dark: g.set_hour(22.0, true)
	var at := Vector3(EYE[0], 0, EYE[1])
	g.norb.position = g.place.nearest_free(at + Vector3(-1.5, 0, 0.6))
	var her := g.place.nearest_free(at + Vector3(1.2, 0, 0.8))
	g.place.person("Gladys", her.x, her.z, 270)
	g.place.put("sd_steps", at.x + 1.7, at.z - 0.4, 200, {}, {"id": "sd_steps", "name": "A stepladder", "free": true})
	g.face(g.norb, g.place.folk["Gladys"])
	g.cam(at + Vector3(0, 0.5, 0), 7.0)
	g.ui.fade(0.0, 0.8)
	await g.wait(0.9)
	await g.talk([["Norb", "(Somebody's coming. They've got a LADDER.)"], ["Gladys", "Hold this, rookie. Not like that. Like you mean it."], ["Norb", "...You KNEW I was there?"], ["Gladys", "I'm ninety-one, I'm not deaf. You were humming."],
		["Norb", "It's YOU. You're the one who's painting the hydrants."], ["Gladys", "They're my hydrants."], ["Norb", "They make a FACE. On the map. It's a signal. Who's it FOR?"],
		["Gladys", "Tansy, over on Biscuit Street. She's ten. She came off a trampoline. That's eight weeks in bed, and the bed's by the window."],
		["Gladys", "I went up there to see how we'd get her out, if there was ever a fire. So I sat on the end of the bed, and I said, what can you see from here?"], ["Gladys", "And she said, \"Hydrants.\""], ["Norb", "..."], ["Gladys", "Well. That's MY department."],
		["Norb", "You did six of these. In the dark. Up a LADDER."], ["Gladys", "They're two feet tall, rookie. The ladder's to sit on."]] + ([] if hand() < 0 else [["Gladys", "And you'll be the one who patted my %s." % ["duck", "bee", "astronaut", "cat", "penguin", "Sheriff"][hand()]], ["Norb", "I was LEANING. It was an ACCIDENT."], ["Gladys", "I've left it on. It looks like somebody's fond of it."]]) + [
		["Gladys", "There's one eye to go, and my hand's stiff. You'd better do it."], ["Norb", "I don't... I'm more of a CHARTS person."], ["Gladys", "She's not going to mark it."]])
	g.lock()
	var pick := await g.ask(EYES)
	g.hush()
	g.loose()
	g.ui.fade(1.0, 0.5)
	await g.wait(0.7)
	Sound.play("paper")
	sub()["eye"] = pick + 1
	sub()["home"] = home(g.place)
	_eye(g.place)
	g.ui.fade(0.0, 0.7)
	await g.wait(0.8)
	await g.talk(DONE_IT[pick] + [["Gladys", "She'll be awake by seven. Somebody ought to be there to hear her. Don't say it was me. Say it was the Department."], ["Norb", "How many ARE there, in the Department?"], ["Gladys", "One."], ["Gladys", "...Two, tonight."]])
	g.ui.fade(1.0, 0.6)
	await g.wait(0.8)
	g.place.drop("Gladys")
	g.place.remove("sd_steps")
	g.set_hour(7.2, true)
	g.cam_back()
	g.ui.fade(0.0, 0.8)
	await g.wait(0.8)
	g.loose()
	Sides.found(g, SIDE.id, "It's for a girl on Biscuit Street. She's at the window.")


# ================================================================ the window

static func door(s: Story, lot: String) -> bool:
	if not eye() or lot != sub().get("home", ""): return false
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var r := int(sub().get("r", 0))
		sub()["r"] = r + 1
		if r % 3 == 2: return false # somebody else gets to the door first
		var q: Array = REPORTS[(r - r / 3) % REPORTS.size()]
		await g.talk([["Tansy", "Up HERE! I've got a report!"], ["Tansy", q[0]], ["Norb", q[1]]])
		return true
	g.lock()
	await g.talk([["Tansy", "Up here! At the window! You're COAT!"], ["Norb", "I'm WHAT?"], ["Tansy", "In my log! \"Coat. 2:14. Stood by the duck for a long time. Took his hat off to it.\""], ["Tansy", "\"Coat. 2:31. Went the wrong way. Came back. Pretended he MEANT to.\""]] + ([] if hand() < 0 else [["Tansy", "\"Coat. 2:40. Hid one hand in his pocket. Waved with the other one. Nobody was there.\""]]) + [
		["Norb", "...You keep a LOG?"], ["Tansy", "I've got eight weeks! I've done five! I've got every car on this street!"], ["Norb", "What do you put when nothing happens?"], ["Tansy", "\"Nothing.\" And the time."], ["Norb", "..."], ["Norb", "That's the most important KIND."],
		SEEN[eye() - 1], ["Tansy", "It's got both its EYES now! It's a FACE! Who did it?"], ["Norb", "The Department."], ["Tansy", "...Wow."],
		["Tansy", "Mom says it isn't good for me. Looking out of a window all day, writing things down."], ["Norb", "My mom says that."], ["Tansy", "How old are YOU?"], ["Norb", "That's classified."], ["Norb", "Look. You ought to have this."]])
	g.lock()
	var i := await g.ask(GIVE)
	g.hush()
	g.loose()
	await g.talk(GAVE[i] + [["Tansy", "I'll keep watch on this side. You do yours."], ["Norb", "I've been doing it on my OWN."], ["Tansy", "I know. I've got it in the log."]])
	g.loose()
	Purse.earn(g, 12, "In the duck's beak, in an envelope. \"FOR PAINT. FROM THE DEPT.\"")
	Sides.finish(g, SIDE.id)
	return true


# ================================================================ on his map

## A dot for each one he's seen. Up is up, on there, so it's the right way round.
static func sketch(a: Atlas) -> void:
	if Sides.at(SIDE.id) < Sides.ON: return
	if how_many() == ALL.size(): # he's joined them up
		var line := PackedVector2Array(MOUTH.map(func(i: int) -> Vector2: return a.spot(ALL[i][0], ALL[i][1])))
		a.sheet.draw_polyline(line, Color("e8b83a", 0.8), 7.0, true)
	for i in ALL.size():
		if found(i): _dot(a, a.spot(ALL[i][0], ALL[i][1]))
	if eye(): _dot(a, a.spot(EYE[0], EYE[1]))


static func frame() -> Vector3: return Vector3(-37, -6, 4.7) if how_many() == ALL.size() and not eye() else Vector3.ZERO


static func _dot(a: Atlas, at: Vector2) -> void:
	a.sheet.draw_circle(at, 12, Color("3a3f6a"))
	a.sheet.draw_circle(at, 9, Color("e8b83a"))


# ================================================================ what they look like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "sd_hand": # his, in somebody else's paint
		m.size = Vector3.ZERO
		var ink := Color("3a3f6a")
		m.ball(Vector3(0.01, 0.4, 0.135), Vector3(0.05, 0.05, 0.02), ink, 0, 0, 6, 10)
		for i in 4: m.bar(Vector3(-0.026 + i * 0.024, 0.43, 0.14), Vector3(-0.044 + i * 0.036, 0.505 - absf(i - 1.5) * 0.012, 0.142), 0.01, ink, 0, 0, 5)
		m.bar(Vector3(0.045, 0.4, 0.135), Vector3(0.095, 0.44, 0.115), 0.011, ink, 0, 0, 5)
		return true
	if kind == "sd_steps":
		m.size = Vector3(0.5, 1.2, 0.6)
		var c := Color("c8a878")
		for x: float in [-0.22, 0.22]:
			m.bar(Vector3(x, 0, 0.28), Vector3(x * 0.8, 1.15, 0), 0.03, c)
			m.bar(Vector3(x, 0, -0.28), Vector3(x * 0.8, 1.15, 0), 0.03, c.darkened(0.2))
		for i in 3: m.box(Vector3(0, 0.28 + i * 0.28, 0.2 - i * 0.07), Vector3(0.44, 0.03, 0.12), c)
		m.box(Vector3(0, 1.17, 0), Vector3(0.44, 0.04, 0.2), c.lightened(0.1))
		m.cyl(Vector3(0, 1.19, 0), 0.08, 0.09, 0.14, Color("e8b83a"))
		return true
	if kind != "sd_hydrant": return false
	m.size = Vector3(0.36, 0.85, 0.36)
	var k: String = o.get("k", "")
	var c: Color = {"duck": Color("f0c83a"), "bee": Color("f0c02a"), "space": Color("e8ecf0"), "cat": Color("d88a3a"), "penguin": Color("2a3040"), "sheriff": Color("a8895a"), "wink": Color("6ab8d8"), "hat": Color("e0b090"), "zib": Color("7ac86a")}.get(k, Color("b83a30"))
	m.cyl(Vector3(0, 0, 0), 0.15, 0.13, 0.6, c)
	m.ball(Vector3(0, 0.62, 0), Vector3(0.14, 0.13, 0.14), c)
	m.bar(Vector3(-0.2, 0.42, 0), Vector3(0.2, 0.42, 0), 0.06, {"penguin": c.lightened(0.1), "sheriff": Color("6a5a3a")}.get(k, c.darkened(0.15)))
	if k == "": return true
	var white := Color("f4f2ea")
	var black := Color("1a1a1e")
	for x: float in [-0.055, 0.055]: # eyes, on the front
		if k == "wink" and x > 0:
			m.box(Vector3(x, 0.6, 0.135), Vector3(0.07, 0.016, 0.02), black)
			continue
		_bead(m, Vector3(x, 0.61, 0.115), Vector3(0.042, 0.05, 0.03), black if k == "zib" else white)
		if k != "zib": _bead(m, Vector3(x, 0.605, 0.142), Vector3(0.018, 0.022, 0.012), black)
	match k:
		"duck":
			m.soft(Vector3(0, 0.53, 0.17), Vector3(0.13, 0.035, 0.12), 0.015, Color("e8842a"))
			for x: float in [-0.06, 0.06]: m.box(Vector3(x, 0.668, 0.13), Vector3(0.05, 0.012, 0.03), black)
		"bee":
			for i in 3: m.cyl(Vector3(0, 0.08 + i * 0.15, 0), 0.152 - i * 0.004, 0.15 - i * 0.004, 0.07, black)
			for x: float in [-0.06, 0.06]:
				m.bar(Vector3(x, 0.72, 0), Vector3(x * 1.8, 0.86, 0), 0.012, black)
				_bead(m, Vector3(x * 1.8, 0.86, 0), Vector3(0.025, 0.025, 0.025), black)
				m.soft(Vector3(x * 1.3, 0.03, 0.15), Vector3(0.09, 0.06, 0.13), 0.02, Color("c8402e"))
		"space":
			m.cyl(Vector3(0, 0.45, 0), 0.165, 0.165, 0.05, Color("8a929a"))
			m.box(Vector3(0, 0.27, 0.14), Vector3(0.13, 0.1, 0.03), Color("5a6a7a"))
			for x: float in [-0.035, 0.035]: _bead(m, Vector3(x, 0.28, 0.158), Vector3(0.014, 0.014, 0.01), Color("e84a3a") if x < 0 else Color("6ae08a"), 0.5)
			m.bar(Vector3(0.05, 0.74, 0), Vector3(0.05, 0.86, 0), 0.01, Color("8a929a"))
		"cat":
			for x: float in [-0.075, 0.075]: m.cyl(Vector3(x, 0.7, 0), 0.045, 0.0, 0.12 if x > 0 else 0.08, c, 0, 0, 4)
			_bead(m, Vector3(0, 0.56, 0.14), Vector3(0.016, 0.012, 0.012), Color("e8909a"))
			for i in 3: m.box(Vector3(0, 0.14 + i * 0.1, 0.13), Vector3(0.14, 0.025, 0.03), c.darkened(0.3))
			for x: float in [-0.1, 0.1]: m.box(Vector3(x, 0.545, 0.12), Vector3(0.09, 0.006, 0.01), white)
		"penguin":
			_bead(m, Vector3(0, 0.26, 0.05), Vector3(0.105, 0.22, 0.1), white)
			m.cyl(Vector3(0, 0.55, 0.13), 0.025, 0.02, 0.03, Color("e8a03a"))
			for x: float in [-0.04, 0.04]: m.soft(Vector3(x, 0.45, 0.15), Vector3(0.06, 0.05, 0.03), 0.012, Color("c8402e"))
			_bead(m, Vector3(0, 0.45, 0.165), Vector3(0.014, 0.014, 0.01), Color("8a2a20"))
		"sheriff":
			m.cyl(Vector3(0, 0.68, 0), 0.23, 0.23, 0.025, Color("8a6a40"))
			m.cyl(Vector3(0, 0.7, 0), 0.13, 0.11, 0.12, Color("8a6a40"))
			m.soft(Vector3(0, 0.54, 0.14), Vector3(0.15, 0.035, 0.03), 0.014, Color("8a7a6a"))
			_bead(m, Vector3(-0.06, 0.38, 0.13), Vector3(0.03, 0.03, 0.012), Color("f0c83a"), 0.2)
		"wink": m.soft(Vector3(0.0, 0.53, 0.13), Vector3(0.1, 0.02, 0.02), 0.008, Color("c8402e"))
		"hat":
			m.cyl(Vector3(0, 0.68, 0), 0.2, 0.2, 0.022, Color("2e2c30"))
			m.cyl(Vector3(0, 0.7, 0), 0.13, 0.11, 0.11, Color("2e2c30"))
			m.cyl(Vector3(0, 0.7, 0), 0.134, 0.132, 0.03, Color("a83028"))
			m.soft(Vector3(0, 0.51, 0.11), Vector3(0.17, 0.09, 0.08), 0.03, Color("6a4a34"))
			m.cyl(Vector3(0, 0, 0), 0.154, 0.14, 0.4, Color("2a2a30"))
		"zib":
			for x: float in [-0.06, 0.06]:
				m.bar(Vector3(x, 0.73, 0), Vector3(x * 1.5, 0.85, 0), 0.01, c.darkened(0.2))
				_bead(m, Vector3(x * 1.5, 0.86, 0), Vector3(0.028, 0.028, 0.028), Color("e8e06a"), 0.4)
			m.bar(Vector3(0.2, 0.42, 0), Vector3(0.27, 0.62, 0.03), 0.035, c)
			_bead(m, Vector3(0.275, 0.65, 0.03), Vector3(0.05, 0.05, 0.03), c)
	return true


## Something small and round, with no more sides to it than show.
static func _bead(m: Kit.Mesher, p: Vector3, r: Vector3, c: Color, glow := 0.0) -> void: m.ball(p, r, c, 0, glow, 4, 7)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the hydrants, " + t)
	var s := g.story
	G.extra.erase("sides")
	await g.go("pudding", "porch")
	if not can(g.place):
		if Streets.STAGE >= 1: bad.call("one of them can't be got to, or she's got nowhere to live")
		print("ROBOT the hydrants have to wait for the streets")
		return
	# do they still make a face? Straight eyes, a mouth that goes down in the middle, and it's all below them
	var on_map := func(q: Array) -> Vector2: return Vector2(q[0] - q[1], (q[0] + q[1]) * 0.58)
	var pts: Array = ALL.map(on_map)
	var e1: Vector2 = pts[4]
	var e2: Vector2 = on_map.call(EYE)
	if absf(e1.y - e2.y) > 8.0 or e2.x - e1.x < 30.0: bad.call("the eyes aren't level: %s %s" % [e1, e2])
	if pts[1].y < pts[3].y + 20.0 or pts[1].y < pts[5].y - 4.0 or pts[3].y < e1.y or pts[5].y < e1.y: bad.call("it isn't smiling: %s" % [pts])
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	for i in ALL.size():
		if not g.place.things.has(name_of(i)): return bad.call("number %d isn't there" % i)
	await s.use("sd_hyeye")
	if eye(): bad.call("it's done before it's begun")
	for i in ALL.size():
		await s.use(name_of(i))
		if hand() != (3 if i > 2 else -1) or g.place.has_meta("sd_hand") != (i > 2): bad.call("his hand's on the wrong one")
		if how_many() != i + 1: bad.call("number %d doesn't count" % i)
		await s.use(name_of(i))
		if how_many() != i + 1: bad.call("number %d counts twice" % i)
		if i < 5 and ALL[nearest(g)][2] not in note().hint: bad.call("no street in \"%s\"" % note().hint)
		sub()["t"] = -500.0
		if i < 5 and "steps" not in note().hint: bad.call("no help when he's slow")
	if not Sides.on(SIDE.id) or "Butter" not in note().hint: bad.call("he'd never find the last one")
	await g.play(Atlas.new())
	for i in 12:
		if not eye(): await s.use("sd_hyeye") # he can say he'd rather not, yet
	if not eye(): return bad.call("he waited, and nobody came")
	if g.place.things.has("sd_steps") or g.place.folk.has("Gladys"): bad.call("she's still there")
	var lot: String = note().at
	if not g.place.things.has(lot): bad.call("there's no door at %s" % lot)
	await s.use(lot)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	for i in 9: await s.use(lot)
	for i in 3:
		sub()["eye"] = i + 1
		_eye(g.place)
		await s.use("sd_hyeye")
		await g.talk(DONE_IT[i] + GAVE[i] + [SEEN[i]])
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT six hydrants and an eye. She's at %s" % lot)
	G.extra.erase("sides")

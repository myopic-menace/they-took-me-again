class_name NeighborsBarrow
extends RefCounted
## SPOILERS. One more story for neighbors.gd, told from one neighbor to the next: whose wheelbarrow is it? The wheelbarrow's
## really there. It stands wherever the story's got to, with somebody's things in it, and once it's over it goes on around town
## by itself. It only ever moves when he isn't looking.

const FACTS := ["The wheelbarrow was a MILITARY secret once. In China. They called it \"the wooden ox\", so nobody'd ask.",
	"There's no law about lending. There's only a LOOK."]
const MEDALS := {"barrow": ["No Rush", "One wheel, one letter, and a whole town that never asked. I asked EVERYBODY.", "Find out whose wheelbarrow it is."]}

const TALES := {
	"barrow": {"title": "Whose Wheelbarrow Is It?", "slow": [3], "after": "after", "at": {6: "basement"}, "end": "It's out there somewhere. I've oiled the wheel. Only a LITTLE. You've got to be able to hear it coming.", "parts": [
		["Dot", [["Dot", "Is that your wheelbarrow? It's been at pump two since eight."], ["Norb", "I don't HAVE a wheelbarrow."], ["Dot", "I'm charging it for parking. It hasn't said anything."], ["Norb", "So somebody left it. Who LEAVES a wheelbarrow?"], ["Dot", "Somebody who walked home. It's got till noon. Then I call the Sheriff."]]],
		["Sheriff Buckley", [["Norb", "You TOWED it?"], ["Sheriff Buckley", "I wheeled it, son. It's a very easy tow. It does half of it for you."], ["Norb", "Whose is it?"], ["Sheriff Buckley", "No plates. But I lay down and had a look underneath. There's paint. \"NO RUSH. W.\""], ["Norb", "...W."]],
			["\"WANDA.\"", "\"It's an M. It's UPSIDE DOWN.\"", "\"W for WHEELBARROW.\""], [
				[["Sheriff Buckley", "I'd go in easy. She'll be near a griddle."]],
				[["Sheriff Buckley", "I was upside down too, son. So that's a W again."], ["Norb", "...Then it's WANDA."]],
				[["Sheriff Buckley", "You think it signed itself?"], ["Norb", "They're getting SMARTER, Dale. ...Or it's WANDA."]]]],
		["Wanda", [["Norb", "\"NO RUSH. W.\" You're the only W with a motive."], ["Wanda", "What's my motive, sugar?"], ["Norb", "POTATOES. It's full of potatoes. It's right outside."], ["Wanda", "Well, sure. I needed it for the potatoes. Dale had it parked there, and he wasn't using it."], ["Norb", "So you TOOK it."], ["Wanda", "I borrowed it, hon. Like always. I had it for the tenders. Ask Ida who had it before that. She'll have it down to the minute."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "The wheelbarrow? It's got its own page, dear. Carl had it for the golf balls. Ms. Quill had it for the encyclopedia, A to M. She went back for the rest."], ["Mrs. Hendershot", "And Kiran slept in it. I don't think that was the plan."], ["Norb", "And nobody ever asked whose it was?"], ["Mrs. Hendershot", "Everybody thought it belonged to whoever they got it from."], ["Norb", "So who had it first?"], ["Mrs. Hendershot", "I did. It was in the yard one morning. Spring of 1994. I thought it was Harold's."]],
			["\"And what did HAROLD think?\"", "\"You kept it for TWENTY FOUR YEARS?\"", "\"Is it here NOW?\""], [
				[["Mrs. Hendershot", "He thought it was mine, dear. We were both very polite about it."]],
				[["Mrs. Hendershot", "I kept it a week. It said there was no rush."]],
				[["Mrs. Hendershot", "It was, until you started talking. It went off up the road. He's put a lamp in it."]]]],
		["Regular Steve", [["Regular Steve", "NORBERT. COME AND MEET MY CAR."], ["Norb", "Steve. That's a WHEELBARROW."], ["Regular Steve", "IT HAS ONE WHEEL. I AM A BEGINNER."], ["Norb", "Didn't you ask who it belongs to?"], ["Regular Steve", "I READ THE PART UNDERNEATH. IT SAYS \"NO RUSH\". I HAVE NEVER BEEN SO WELL UNDERSTOOD BY A VEHICLE."]],
			["\"Where have you BEEN in it?\"", "\"It's EVIDENCE, Steve.\"", "\"You have to give it BACK.\""], [
				[["Regular Steve", "THE MAILBOX. AND HOME AGAIN. I STOPPED HALFWAY, FOR LUNCH."]],
				[["Regular Steve", "MAY I FINISH MY TRIP?"], ["Norb", "Where are you GOING?"], ["Regular Steve", "HERE."]],
				[["Regular Steve", "YES. TO WHOM?"], ["Norb", "..."], ["Norb", "That's the whole CASE, Steve."]]]],
		["Mom", [["Norb", "Mother. Did you ever borrow a WHEELBARROW?"], ["Mom", "Every spring, hon. For the mulch. It's out front now. I always leave it nice for the next person."], ["Norb", "There's a W on it. It's not Wanda. It's not Winona. I've looked into WEDNESDAY."], ["Mom", "Is it a W with a little tail on the end?"], ["Norb", "...How do you KNOW that?"], ["Mom", "It's on my marriage license, sweetie."], ["Norb", "..."], ["Mom", "He's downstairs. Take him a muffin."]]],
		["Dad", [["Norb", "Dad. Did you ever have a WHEELBARROW?"], ["Dad", "I've got one. Harold's got it. He had a stump."], ["Norb", "That was twenty four YEARS ago."], ["Dad", "I told him there was no rush."], ["Norb", "It's been to everybody, Dad. The whole TOWN'S had it. Nobody knew whose it was."], ["Dad", "Did they use it?"], ["Norb", "Every DAY."], ["Dad", "How's the wheel?"], ["Norb", "It squeaks."], ["Dad", "It always did. ...Did Harold get his stump out?"]],
			["\"The stump's still THERE.\"", "\"Do you want it BACK?\"", "\"Steve DRIVES it.\""], [
				[["Dad", "Well. There's no rush."]],
				[["Dad", "What for? I'd only put it in the garage."], ["Norb", "We haven't GOT a garage."], ["Dad", "Then it's better where it is, champ."]],
				[["Dad", "Does he signal?"], ["Norb", "With BOTH arms."], ["Dad", "That's all you can ask."]]]],
	]},
}

## Where it stands, what's in it, and what he makes of that. The first six go with the story.
const SPOTS := [
	[42.4, 62.7, 100, "", "A wheelbarrow, at a gas pump. It's got one tire. It wouldn't take LONG."],
	[77.2, 36.3, 80, "", "It's between the lines. It's the best parked thing on this STREET."],
	[20.4, 64.7, 70, "potatoes", "Potatoes. They've all got their eyes on me."],
	[21.4, 36.4, 100, "", "There's a handprint on the side, in old mud. It's a small one. Somebody about TEN."],
	[53.0, 36.3, 250, "lamp", "There's a lamp in it, and a seat belt. The seat belt's for the LAMP."],
	[29.6, 36.5, 90, "flowers", "It's been wiped. Somebody's tied a ribbon on the handle. That's not evidence. That's my MOTHER."],
	[66.9, 36.5, 260, "books", "It's the encyclopedia. N to Z. She's come BACK for it."],
	[45.2, 62.8, 80, "balls", "Golf balls. Forty of them. And one egg. I'm not going to be the one who TELLS him."]]


static func medal(id: String) -> bool: return id == "barrow" and Neighbors.over("barrow")


## It can't begin till there's somebody to end it.
static func can() -> bool: return int(G.cases.get("solder", 0)) < 0 and Neighbors.over("line")


## Which of the spots it ought to be at, or -1.
static func due() -> int:
	if not can() or G.hero != "Norb" or G.special != "" or not Game.me.story.at_least("after"): return -1
	if not Neighbors.over("barrow"): return mini(Neighbors.at("barrow"), 5)
	return int(G.seconds / 600.0) % SPOTS.size()


## How far along the street it stands: where it's meant to, or a bit to one side if somebody's left a chair there.
static func _beside(p: Place, q: Array) -> float:
	for by: float in [0.0, 1.5, -1.5, 3.0, -3.0]:
		var free := true
		for x: float in [-0.5, 0.0, 0.5]:
			for z: float in [-0.5, 0.0, 0.5]:
				var c := p.cell(Vector3(q[0] + by + x, 0, q[1] + z))
				if not p.grid.is_in_boundsv(c) or p.grid.is_point_solid(c): free = false
		if free: return q[0] + by
	return q[0]


static func people(p: Place) -> void:
	if p.key != "pudding": return
	var n := due()
	var was: int = p.get_meta("barrow", -1)
	if n == was: return
	if was >= 0: p.remove("nb_barrow")
	p.set_meta("barrow", n)
	if n >= 0:
		var q: Array = SPOTS[n]
		p.put("nb_barrow", _beside(p, q), q[1], q[2], {"in": q[3]}, UpPlaces.u("nb_barrow", "A wheelbarrow", [q[4], "\"NO RUSH. W.\" It's painted on the bottom. You've got to get UNDER it. In the STREET." if not Neighbors.over("barrow") else "\"NO RUSH. W.\" I know that W. I've got it on a birthday card."]))
	p._mark_paths()


static func tick(g: Game, _dt: float) -> void:
	if not g.place or g.place.key != "pudding" or not g.norb or Engine.get_process_frames() % 60 > 0: return
	var n := due()
	var was: int = g.place.get_meta("barrow", -1)
	if n == was: return
	for i: int in [n, was]:
		if i >= 0 and Vector2(g.norb.position.x - SPOTS[i][0], g.norb.position.z - SPOTS[i][1]).length() < 16.0: return
	people(g.place)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "nb_barrow": return false
	var c := Color("4a7a5a")
	var wood := Color("a8845a")
	m.size = Vector3(0.7, 0.7, 1.4)
	m.box(Vector3(0, 0.3, 0.05), Vector3(0.6, 0.04, 0.8), c).quad(Vector3(-0.3, 0.3, 0.45), Vector3(0.3, 0.3, 0.45), Vector3(0.4, 0.68, 0.62), Vector3(-0.4, 0.68, 0.62), c)
	m.quad(Vector3(0.3, 0.3, 0.45), Vector3(-0.3, 0.3, 0.45), Vector3(-0.4, 0.68, 0.62), Vector3(0.4, 0.68, 0.62), c.darkened(0.2))
	for x: float in [-1.0, 1.0]:
		m.quad(Vector3(x * 0.3, 0.3, 0.45), Vector3(x * 0.3, 0.3, -0.35), Vector3(x * 0.4, 0.68, -0.4), Vector3(x * 0.4, 0.68, 0.62), c)
		m.quad(Vector3(x * 0.3, 0.3, -0.35), Vector3(x * 0.3, 0.3, 0.45), Vector3(x * 0.4, 0.68, 0.62), Vector3(x * 0.4, 0.68, -0.4), c.darkened(0.2))
		m.bar(Vector3(x * 0.26, 0.3, 0.3), Vector3(x * 0.3, 0.55, -1.0), 0.03, wood, 1).bar(Vector3(x * 0.26, 0.3, -0.25), Vector3(x * 0.26, 0, -0.35), 0.025, Color("5a5a5e"))
	m.bar(Vector3(-0.05, 0.16, 0.62), Vector3(0.05, 0.16, 0.62), 0.16, Color("3a3a3e"), 0, 0, 12)
	match o.get("in", ""):
		"potatoes": for i in 16: m.ball(Vector3(sin(i * 2.4) * 0.24, 0.54 + (i % 4) * 0.06, cos(i * 1.9) * 0.32), Vector3(0.1, 0.07, 0.08), Color("c8a468").darkened((i % 3) * 0.07), 15)
		"balls":
			for i in 24: m.ball(Vector3(sin(i * 2.4) * 0.25, 0.54 + (i % 4) * 0.05, cos(i * 1.9) * 0.33), Vector3(0.05, 0.05, 0.05), Color("f4f2ea"))
			m.ball(Vector3(0.05, 0.76, 0.1), Vector3(0.05, 0.068, 0.05), Color("e8c8a0"))
		"flowers":
			m.box(Vector3(0, 0.56, 0.08), Vector3(0.66, 0.1, 0.84), Color("5a4030"), 12)
			for i in 14: m.bar(Vector3(sin(i * 2.4) * 0.24, 0.6, cos(i * 1.9) * 0.32), Vector3(sin(i * 2.4) * 0.26, 0.8 + (i % 3) * 0.05, cos(i * 1.9) * 0.34), 0.012, Color("5a8a3a")).ball(Vector3(sin(i * 2.4) * 0.26, 0.82 + (i % 3) * 0.05, cos(i * 1.9) * 0.34), Vector3(0.06, 0.05, 0.06), [Color("e86a5a"), Color("f0c850"), Color("e8a8d0")][i % 3])
			m.ball(Vector3(0.3, 0.6, -0.95), Vector3(0.08, 0.05, 0.03), Color("e8504a"))
		"books": for i in 9: m.box(Vector3(-0.18 + (i % 3) * 0.18, 0.5 + (i / 3) * 0.11, 0.05 + (i % 2) * 0.04), Vector3(0.15, 0.1, 0.5), [Color("6a2f2a"), Color("7a3a30"), Color("5a2824")][i % 3], 1)
		"lamp":
			m.cyl(Vector3(0, 0.33, 0.05), 0.14, 0.12, 0.05, Color("8c7040")).bar(Vector3(0, 0.36, 0.05), Vector3(0, 0.85, 0.05), 0.025, Color("c8a050")).cyl(Vector3(0, 0.8, 0.05), 0.24, 0.13, 0.28, Color("ffe0a0"), 0, 0.9)
			m.box(Vector3(0, 0.62, 0.05), Vector3(0.76, 0.05, 0.05), Color("3a3a44")).light(Vector3(0, 1.0, 0.05), Color("ffe0a0"), 0.8, 3.0)
	return true

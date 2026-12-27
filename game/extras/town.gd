class_name Town
extends RefCounted
## The town's started asking him things. Whatever he tells them, they do, and it stays done.
## Each question: who asks, what's said, his three answers and what comes of each, then who comes back about it, and if he's sorry.

const GAP := 450.0
const ASKS := [
	{"id": "statue", "title": "Something For The Square", "who": "Sheriff Buckley", "ch": 2,
		"lines": [["Sheriff Buckley", "County's given us four hundred dollars for the square. It's got to be art. It's got to be up by Friday."], ["Norb", "Why ask ME?"], ["Sheriff Buckley", "You've got opinions. I've read your letters. I've got a drawer."]],
		"say": ["\"A chicken tender. Ten FEET of it.\"", "\"The Unknown Commenter. He never logged off.\"", "\"A fedora. So big that you can't try it on.\""],
		"then": [[["Sheriff Buckley", "Grilled or fried?"], ["Norb", "I'm going to pretend you didn't SAY that."]], [["Sheriff Buckley", "What did he do?"], ["Norb", "He REPLIED, Dale. To everybody."]], [["Sheriff Buckley", "What if somebody's got a big head?"], ["Norb", "Then he'll finally feel seen."]]],
		"back": "Brad", "moan": [[["Brad", "Bro, the tender. It's four hundred dollars of bronze, and there's NO dip."], ["Brad", "Gus tried to eat it. He's lost a tooth."]], [["Brad", "Bro, the statue's making people argue. I said it was nice, and a guy said \"source?\""], ["Brad", "I don't HAVE a source, bro. I just like it."]], [["Brad", "Bro, it rained in the big hat. There's a family of raccoons in it now. They've got a slide."]]]},
	{"id": "lamps", "title": "The Streetlights", "who": "Dot", "ch": 2,
		"lines": [["Dot", "You wrote that the streetlights are watching us."], ["Norb", "They come ON when it gets dark. Who told them it was dark?"], ["Dot", "I've got a ladder, and a free afternoon. What do you want done to them?"]],
		"say": ["\"Blindfolds.\"", "\"Give them eyes. So we know where they're looking.\"", "\"Little hats. Win them over.\""],
		"then": [[["Dot", "All of them?"], ["Norb", "If you leave one, it'll tell the rest."]], [["Dot", "I've got a box of googly ones."], ["Norb", "Why?"], ["Dot", "It was cheaper than one eye."]], [["Dot", "Bribery."], ["Norb", "DIPLOMACY."]]],
		"back": "Mrs. Hendershot", "moan": [[["Mrs. Hendershot", "Norbert, the streetlights have got their blindfolds on, and I can't see my gnomes. 9:14 PM. \"Something moved.\" 9:15. \"It was me.\""]], [["Mrs. Hendershot", "Norbert, there's a streetlight with eyes looking in at my bathroom."], ["Mrs. Hendershot", "I've started saying good night to it. I don't like how that feels."]], [["Mrs. Hendershot", "The wind took one of the little hats, and put it on a dog. Now the streetlight's got nothing, and the dog won't give it back."]]]},
	{"id": "water", "title": "The Water", "who": "Mrs. Hendershot", "ch": 3,
		"lines": [["Mrs. Hendershot", "My faucet's started ticking, Norbert. Is the water listening to us?"], ["Norb", "..."], ["Norb", "Who else have you asked?"], ["Mrs. Hendershot", "Everybody. They all said, \"Ask Norbert.\""]],
		"say": ["\"Yes. So be POLITE to it.\"", "\"Only the hot.\"", "\"No. It's talking. Nobody's listening.\""],
		"then": [[["Mrs. Hendershot", "Should I wave?"], ["Norb", "It couldn't hurt."]], [["Mrs. Hendershot", "I knew it. I've never trusted a thing that steams."]], [["Mrs. Hendershot", "Oh, the poor thing. And I've been running it down the sink."]]],
		"back": "Wanda", "moan": [[["Wanda", "Hon, I've got a line of people at my sink, saying \"after you\". To the sink."], ["Wanda", "It's not going first, sugar. It never goes first."]], [["Wanda", "Nobody'll touch the hot. I've got forty people washing dishes in cold, and a coffee machine they call \"the snitch\"."]], [["Wanda", "They're all sitting around a hydrant with their heads on one side. Gus says it's told him about its childhood."]]]},
	{"id": "birds", "title": "The Bird Question", "who": "Brad", "ch": 3,
		"lines": [["Brad", "Bro. Kiran says that you say birds aren't real."], ["Norb", "I said SOME birds. I've got a chart."], ["Brad", "So what do we DO about it, bro? I've got a drill, and I'm really upset."]],
		"say": ["\"Build them a charging station.\"", "\"Give them a complaint box.\"", "\"Give them a bus stop. See who leaves.\""],
		"then": [[["Brad", "Bro, what plug does a pigeon take?"], ["Norb", "You'll KNOW it when you see it."]], [["Brad", "What if they've got complaints about me?"], ["Norb", "Then we'll finally have it in writing."]], [["Brad", "That's cold, bro."], ["Norb", "That's science. It's always a bit cold."]]],
		"back": "Ms. Quill", "moan": [[["Ms. Quill", "Mr. Plunkett. Nine people have asked me to charge their telephones on a pigeon."], ["Ms. Quill", "One of them says it worked."]], [["Ms. Quill", "I've emptied the birds' complaint box. There were forty one. It isn't all paper, Mr. Plunkett. Most of it isn't paper."]], [["Ms. Quill", "The birds are waiting at the bus stop. In a line. They let an old lady go first. It's better behaved than the library."]]]},
	{"id": "sign", "title": "The Town Motto", "who": "Wanda", "ch": 4,
		"lines": [["Wanda", "They're painting a new welcome sign, hon, and there's room for a motto. The old one was \"Mind The Step\"."], ["Norb", "What step?"], ["Wanda", "Exactly. So what do we say to people?"]],
		"say": ["\"NOTHING IS GOING ON.\"", "\"WE KNOW WHAT YOU DID.\"", "\"PLEASE COME IN. WE HAVE DIP.\""],
		"then": [[["Wanda", "Won't that make them wonder?"], ["Norb", "It'll make the RIGHT ones wonder."]], [["Wanda", "What did they do?"], ["Norb", "THEY know."]], [["Wanda", "Oh, that's friendly."], ["Norb", "It's bait, Wanda. ...It's friendly bait."]]],
		"back": "Sheriff Buckley", "moan": [[["Sheriff Buckley", "I've had sixty cars pull over at that sign, wanting to know what isn't going on."], ["Sheriff Buckley", "I told them I couldn't discuss it. I just meant I was on my lunch."]], [["Sheriff Buckley", "Eleven people have turned themselves in. ELEVEN. One of them drove here from Iowa. I've only got two cells, Norbert."]], [["Sheriff Buckley", "We're out of dip."], ["Norb", "..."], ["Sheriff Buckley", "There's a man at the town line with a carrot, and he's not leaving."]]]},
	{"id": "week", "title": "The Week", "who": "Gus", "ch": 4,
		"lines": [["Gus", "I've been thinkin' about the week. There's somethin' wrong with it."], ["Norb", "FINALLY. I've been saying that for years. Who decided on seven?"], ["Gus", "Mayor's said nothin' against it. So we can change it. What's it to be?"]],
		"say": ["\"No more Mondays.\"", "\"TWO Saturdays.\"", "\"Everybody lies down at three o'clock.\""],
		"then": [[["Gus", "What comes after Sunday?"], ["Norb", "A LONG Sunday."]], [["Gus", "One after the other?"], ["Norb", "One for DOING things. And one for saying you did."]], [["Gus", "Where?"], ["Norb", "Wherever they are, Gus. It's a matter of trust."]]],
		"back": "Dot", "moan": [[["Dot", "There's no Mondays now, so nobody picks up the trash. It's a Monday thing. The trash thinks it's still Sunday."]], [["Dot", "Everybody's saying they'll do it on the second Saturday. I've got nineteen cars down for a day that I don't think is real."]], [["Dot", "It was three o'clock. I had a man on the pump. He lay down. The PUMP was still going."], ["Dot", "He looked happy, though."]]]}]

const MEDALS := {"townhall": ["Unelected Official", "They asked. I answered. It's all still there. You can SEE it from space.", "Settle all six of the town's big questions."]}


static func box() -> Dictionary:
	return Extras.box("town")


static func medal(id: String) -> bool:
	return id == "townhall" and ASKS.all(func(a: Dictionary) -> bool: return int(box().get(a.id, 0)) >= 2)


## The question that this person's got for him, or has come back about.
static func ready(who: String) -> Dictionary:
	if G.place != "pudding" or G.hero != "Norb" or G.special != "" or not Game.me.story.cases_open() or G.flags.has("resume"): return {}
	if G.seconds < float(box().get("next", 0.0)) or Neighbors.ready(who) != "": return {}
	for a: Dictionary in ASKS:
		var n := int(box().get(a.id, 0))
		if n >= 2 or G.chapter < int(a.ch): continue
		if n == 1 and G.seconds < float(box().get("t_" + a.id, 0.0)): continue
		return a if (a.who if n == 0 else a.back) == who else {} # one thing at a time, in order
	return {}


static func wants(id: String) -> bool:
	return id.begins_with("@") and not ready(id.substr(1)).is_empty()


static func hello(s: Story, who: String) -> bool:
	if not s.g.place.folk.has(who): return false # just gone home
	var a := ready(who)
	if a.is_empty(): return false
	var g := s.g
	var n := int(box().get(a.id, 0))
	g.face(g.place.folk[who], g.norb)
	await s._case_talk(a.lines if n == 0 else a.moan[int(box().get(a.id + "_a", 0))])
	g.lock()
	var i := await g.ask(a.say if n == 0 else ["\"I STAND by it.\"", "\"...I'll put up a sorry.\""])
	g.hush()
	g.loose()
	if n == 0:
		box()[a.id + "_a"] = i
		await s._case_talk(a.then[i])
		g.ui.toast(a.title, "They're going to DO it. Go and look.", UI.AMBER)
	else:
		box()[a.id + "_b"] = i + 1
		await s._case_talk([["Norb", "It's not a mistake. It's early."], [who, {"Brad": "Respect, bro.", "Mrs. Hendershot": "I'll write that down, dear.", "Wanda": "Well, you're consistent, hon.", "Ms. Quill": "I'll make a note of that. In ink.", "Sheriff Buckley": "I'll need that in writing. ...You've brought it in writing.", "Dot": "Fair."}[who]]] if i == 0 else [["Norb", "It can stay. But I'll put a CARD on it."], [who, {"Brad": "That's big of you, bro. For real.", "Mrs. Hendershot": "That's all anybody wants, Norbert. A card.", "Wanda": "Oh, sugar. Now I feel bad for it.", "Ms. Quill": "Two words will do, Mr. Plunkett. TWO.", "Sheriff Buckley": "I've never seen you do that before. Are you all right?", "Dot": "Huh. Didn't know you had one of those."}[who]]])
		G.cred += 2
	box()[a.id] = n + 1
	box()["t_" + a.id] = G.seconds + GAP
	box()["next"] = G.seconds + GAP * 0.5
	Neighbors.box()["breath"] = G.seconds + Neighbors.BREATH
	Sound.play("stamp")
	people(g.place)
	G.save()
	return true


static func people(p: Place) -> void:
	if p.key != "pudding" or G.special != "" or G.hero == OneMore.KID: return
	for a: Dictionary in ASKS:
		if int(box().get(a.id, 0)) < 1: continue
		var o := {"k": int(box().get(a.id + "_a", 0)), "b": int(box().get(a.id + "_b", 0))}
		var id := "town_" + str(a.id)
		if p.things.has(id):
			if p.things[id].get("made", "") == str(o): continue
			p.remove(id)
		var look: String = {
			"statue": ["Ten feet of tender. In bronze. I've got a lump in my throat, and I haven't even eaten.", "The Unknown Commenter. \"HE REPLIED.\" He's got my posture.", "It's a fedora with a door. There's somebody living in it. Good for them."],
			"lamps": ["", "", ""],
			"water": ["\"BE POLITE TO THE WATER.\" ...Good evening.", "\"COLD WATER ONLY. THE HOT KNOWS WHY.\" It does. It knows.", "\"QUIET. WATER TALKING.\" I listened for an hour. It's mostly about pipes."],
			"birds": ["A charging station. For pigeons. Two of them are at forty percent.", "\"BIRDS: TELL US.\" There's a tiny pencil. It's been chewed.", "The Number 9, for birds. It's on time. OURS isn't."],
			"sign": ["\"NOTHING IS GOING ON.\" That's the most suspicious thing I've ever WRITTEN.", "\"WE KNOW WHAT YOU DID.\" I got nervous, and I'm the one who wrote it.", "\"PLEASE COME IN. WE HAVE DIP.\" It's a promise. It's also a trap. It's MOSTLY a promise."],
			"week": ["\"NO MONDAYS.\" I did that. I fixed time.", "There's a Saturday, and then there's the OTHER one.", "\"3 PM: LIE DOWN.\" It's the law. It's the best law."]}[a.id][o.k]
		if o.b > 0: look += " There's a card on it. " + ("\"STILL RIGHT. N.P.\"" if o.b == 1 else "\"SORRY. N.P.\" ...It's a nice card.")
		match str(a.id):
			"lamps":
				for q: Array in [[36.6, 0, [5.0, 23.5, 39.0, 57.0, 74.0, 87.0, 99.0, 114.0]], [64.6, 0, [4.0, 23.5, 46.0, 54.0, 79.0, 97.0, 112.0]], [43.6, 180, [12.0, 32.0, 66.0, 92.0]]]:
					for x: float in q[2]:
						var n := "%s_%d_%d" % [id, int(x), int(q[0])]
						if p.things.has(n): continue
						p.put("town_lamps", x, q[0], q[1], o, {"id": n, "free": true})
			"water": p.put("town_water", 90.2, 63.0, 0, o, Places.u(id, "A sign about water", look))
			"statue": p.put("town_statue", 99.4, 34.4, 0, o, Places.u(id, "Public art", look, {"reach": 2.2}))
			"birds": p.put("town_birds", 94.4, 34.8, 0, o, Places.u(id, "For the birds", look))
			"sign": p.put("town_sign", 3.0, 43.2, 0, o, Places.u(id, "Welcome sign", look, {"reach": 2.0}))
			"week": p.put("town_week", 49.3, 45.4, 0, o, Places.u(id, "The town clock", look))
		if p.things.has(id): p.things[id]["made"] = str(o)
		p._mark_paths()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("town_"): return false
	var k := int(o.get("k", 0))
	var bronze := Color("a8783a")
	var card := Vector3.ZERO
	match kind:
		"town_statue":
			m.size = Vector3(1.4, 3.0, 1.2)
			m.box(Vector3(0, 0.35, 0), Vector3(1.5, 0.7, 1.2), Color("b8b2a4"), 14).box(Vector3(0, 0.74, 0), Vector3(1.3, 0.1, 1.0), Color("c8c2b4"), 14)
			m.say(Vector3(0, 0.4, 0.62), Vector3.ZERO, ["THE TENDER", "HE REPLIED", "THE BRIM"][k], 0.2, Color("4a4438"), "title")
			if k == 0:
				for i in 7: m.ball(Vector3(sin(i * 0.8) * 0.14, 1.0 + i * 0.32, 0), Vector3(0.42 - absf(i - 2.5) * 0.045, 0.3, 0.3), bronze.lightened((i % 3) * 0.06), 12)
			elif k == 1:
				m.box(Vector3(0, 1.05, -0.2), Vector3(0.7, 0.5, 0.5), bronze.darkened(0.1)).ball(Vector3(0, 1.6, -0.15), Vector3(0.42, 0.5, 0.32), bronze).ball(Vector3(0, 2.2, -0.05), Vector3(0.24, 0.27, 0.24), bronze.lightened(0.08))
				m.cyl(Vector3(0, 2.36, -0.05), 0.36, 0.36, 0.04, bronze.darkened(0.15)).cyl(Vector3(0, 2.4, -0.05), 0.22, 0.18, 0.18, bronze.darkened(0.15))
				for sx: float in [-1.0, 1.0]: m.bar(Vector3(sx * 0.36, 1.75, -0.1), Vector3(sx * 0.2, 1.42, 0.36), 0.09, bronze)
				m.box(Vector3(0, 1.36, 0.42), Vector3(0.8, 0.06, 0.28), bronze.lightened(0.15)).bar(Vector3(0, 0.78, 0.42), Vector3(0, 1.34, 0.42), 0.06, bronze.darkened(0.1))
			else:
				m.cyl(Vector3(0, 0.8, 0), 1.05, 1.05, 0.12, Color("3a3440")).cyl(Vector3(0, 0.92, 0), 0.68, 0.54, 1.1, Color("3a3440")).cyl(Vector3(0, 0.94, 0), 0.7, 0.68, 0.26, Color("8a2f3a")).box(Vector3(0.1, 1.18, 0.64), Vector3(0.34, 0.5, 0.06), Color("6a4a34"), 1).ball(Vector3(-0.4, 2.04, 0.1), Vector3(0.14, 0.11, 0.11), Color("7a7670")).box(Vector3(-0.4, 2.06, 0.2), Vector3(0.2, 0.05, 0.04), Color("2a2a2a"))
			card = Vector3(0.5, 0.95, 0.56)
		"town_lamps":
			m.size = Vector3(0.1, 0.1, 0.1)
			match k:
				0: m.box(Vector3(0, 4.12, 1.02), Vector3(0.28, 0.17, 0.3), Color("c8382e")).box(Vector3(0.17, 4.0, 0.95), Vector3(0.05, 0.3, 0.07), Color("a82e26"))
				1:
					for sx: float in [-0.13, 0.13]: m.ball(Vector3(sx, 4.3, 1.16), Vector3(0.14, 0.14, 0.14), Color("ffffff"), 0, 0.3).ball(Vector3(sx + 0.02, 4.27, 1.28), Vector3(0.065, 0.065, 0.05), Color("101014"))
				2: m.cyl(Vector3(0, 4.21, 0.95), 0.3, 0.3, 0.04, Color("4a3a5a")).cyl(Vector3(0, 4.25, 0.95), 0.18, 0.15, 0.2, Color("4a3a5a")).cyl(Vector3(0, 4.25, 0.95), 0.187, 0.182, 0.06, Color("e8b84a"))
			return true
		"town_water":
			m.size = Vector3(1.6, 1.4, 0.3)
			_board(m, 1.9, 0.9, ["BE POLITE TO\nTHE WATER", "COLD WATER ONLY.\nTHE HOT KNOWS\nWHY.", "QUIET.\nWATER\nTALKING"][k], [0.21, 0.165, 0.21][k], Color("3a6a8a"))
			card = Vector3(0.75, 0.62, 0.1)
		"town_birds":
			m.size = Vector3(1.0, 1.3, 0.6)
			if k == 0:
				m.box(Vector3(0, 0.5, 0), Vector3(0.9, 1.0, 0.4), Color("d8dcd8")).box(Vector3(0, 0.78, 0.21), Vector3(0.7, 0.28, 0.02), Color("2a3a34"), 0, 0.3).say(Vector3(0, 0.78, 0.225), Vector3.ZERO, "40%", 0.2, Color("7fd6a0"), "title").say(Vector3(0, 0.4, 0.21), Vector3.ZERO, "PIGEONS ONLY", 0.1, Color("2a2a2a"), "bold")
				for sx: float in [-0.65, 0.65]:
					m.bar(Vector3(sx * 0.6, 0.3, 0.2), Vector3(sx, 0.08, 0.5), 0.02, Color("202024"))
					_bird(m, Vector3(sx, 0, 0.55))
			elif k == 1:
				m.bar(Vector3(0, 0, 0), Vector3(0, 0.9, 0), 0.05, Color("7a5a3a")).box(Vector3(0, 1.05, 0), Vector3(0.62, 0.5, 0.36), Color("b8543a"), 1).box(Vector3(0, 1.32, 0.02), Vector3(0.7, 0.05, 0.44), Color("8a3a2a"), 1).box(Vector3(0, 1.2, 0.185), Vector3(0.34, 0.04, 0.02), Color("1a1210")).say(Vector3(0, 1.0, 0.19), Vector3.ZERO, "BIRDS:\nTELL US", 0.13, Color("f0e8d8"), "bold")
				_bird(m, Vector3(0.0, 1.34, 0.0)); _bird(m, Vector3(0.6, 0, 0.3))
			else:
				m.box(Vector3(0, 0.03, 0), Vector3(1.4, 0.06, 0.6), Color("8c9296")).box(Vector3(0, 0.75, -0.1), Vector3(1.4, 0.05, 0.6), Color("3a6a5a")).box(Vector3(0, 0.4, -0.28), Vector3(1.3, 0.62, 0.03), Color("a8c8d0")).box(Vector3(0, 0.2, -0.12), Vector3(1.0, 0.05, 0.16), Color("8a6242"), 1)
				for sx: float in [-0.66, 0.66]: m.bar(Vector3(sx, 0, 0.1), Vector3(sx, 0.75, 0.1), 0.025, Color("4a5054"))
				m.box(Vector3(0.86, 1.0, 0.1), Vector3(0.36, 0.3, 0.03), Color("3a5a9a")).bar(Vector3(0.86, 0, 0.09), Vector3(0.86, 0.9, 0.09), 0.02, Color("4a5054")).say(Vector3(0.86, 1.0, 0.12), Vector3.ZERO, "9", 0.24, Color.WHITE, "title")
				for i in 4: _bird(m, Vector3(-0.5 + i * 0.32, 0.06, 0.2))
			card = Vector3(-0.5, 0.35, 0.62) if k != 1 else Vector3(0, 0.55, 0.1)
		"town_sign":
			m.size = Vector3(2.8, 1.8, 0.3)
			_board(m, 3.0, 1.35, "PUDDING FALLS\n" + ["NOTHING IS\nGOING ON", "WE KNOW\nWHAT YOU DID", "PLEASE COME IN.\nWE HAVE DIP"][k], 0.25, [Color("5a6a7a"), Color("8a2f2a"), Color("4a7a4a")][k])
			card = Vector3(1.2, 0.72, 0.1)
		"town_week":
			m.size = Vector3(0.7, 3.0, 0.7)
			m.box(Vector3(0, 0.12, 0), Vector3(0.7, 0.24, 0.7), Color("8c8a80"), 14).cyl(Vector3(0, 0.2, 0), 0.1, 0.08, 2.0, Color("2f4a3a")).box(Vector3(0, 2.55, 0), Vector3(0.84, 0.84, 0.24), Color("2f4a3a")).box(Vector3(0, 3.02, 0), Vector3(0.96, 0.08, 0.34), Color("24382c"))
			m.box(Vector3(0, 2.55, 0.125), Vector3(0.7, 0.7, 0.01), Color("f4ecd4"), 0, 0.35)
			var h: float = [0.0, 1.0, 0.25][k] * TAU
			m.bar(Vector3(0, 2.55, 0.14), Vector3(sin(h) * 0.17, 2.55 + cos(h) * 0.17, 0.14), 0.025, Color("1a1a1a")).bar(Vector3(0, 2.55, 0.14), Vector3(0, 2.83, 0.14), 0.016, Color("1a1a1a"))
			m.box(Vector3(0, 1.62, 0.1), Vector3(1.15, 0.52, 0.05), Color("e8dcb8"), 1).say(Vector3(0, 1.62, 0.13), Vector3.ZERO, ["NO\nMONDAYS", "SATURDAY\n(AGAIN)", "3 PM:\nLIE DOWN"][k], 0.2, Color("3a2a1a"), "title")
			card = Vector3(0, 1.15, 0.12)
		_: return false
	if int(o.get("b", 0)) > 0:
		m.box(card, Vector3(0.44, 0.28, 0.02), Color("fff8e4")).say(card + Vector3(0, 0, 0.015), Vector3.ZERO, "STILL RIGHT.\nN.P." if int(o.b) == 1 else "SORRY.\nN.P.", 0.085 if int(o.b) == 1 else 0.11, Color("c0302a") if int(o.b) == 1 else Color("2a4a8a"), "hand")
	return true


static func _board(m: Kit.Mesher, w: float, h: float, t: String, px: float, c: Color) -> void:
	for sx: float in [-w * 0.4, w * 0.4]: m.box(Vector3(sx, 0.5, -0.05), Vector3(0.1, 1.0 + h * 0.5, 0.1), Color("6a4a30"), 1)
	m.box(Vector3(0, 0.55 + h * 0.5, 0), Vector3(w, h, 0.08), Color("f0e8d4"), 1).box(Vector3(0, 0.55 + h * 0.5, 0.02), Vector3(w - 0.1, h - 0.1, 0.08), c, 1).say(Vector3(0, 0.55 + h * 0.5, 0.07), Vector3.ZERO, t, px, Color("fff4dc"), "title")


static func _bird(m: Kit.Mesher, at: Vector3) -> void:
	m.ball(at + Vector3(0, 0.12, 0), Vector3(0.09, 0.08, 0.13), Color("8a909a")).ball(at + Vector3(0, 0.23, 0.1), Vector3(0.055, 0.06, 0.055), Color("5a6a7a")).box(at + Vector3(0, 0.22, 0.17), Vector3(0.02, 0.02, 0.05), Color("e8a040"))


## All six questions, with every answer, and both ways of taking the complaint.
static func robot(g: Game) -> void:
	var s := g.story
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1
	G.chapter = maxi(G.chapter, 4)
	Extras.box("sides")["next"] = 1e12 # whoever has a mission for him says that first
	for id: String in Neighbors.TALES: Neighbors.box()[id] = 99
	for k: String in Afters.CODA: Afters.box()["told_" + k] = 1
	await g.go("pudding", "square")
	for a: Dictionary in ASKS:
		for who: String in [a.who, a.back]:
			G.seconds += GAP * 2.0
			var n := int(box().get(a.id, 0))
			if not wants("@" + who): push_error("ROBOT FAILED: %s has nothing to ask about %s" % [who, a.id])
			await s.use("@" + who)
			if int(box().get(a.id, 0)) != n + 1: push_error("ROBOT FAILED: %s didn't move on" % a.id)
			G.extra = JSON.parse_string(JSON.stringify(G.extra))
		if a.id != "lamps" and not g.place.things.has("town_" + a.id): push_error("ROBOT FAILED: nothing came of " + a.id)
		print("ASK ", a.id)
	for k in 3:
		for a: Dictionary in ASKS: box()[a.id + "_a"] = k
		await g.go("basement", "room")
		await g.go("pudding", "square")
	if not Medals.earned("townhall"): push_error("ROBOT FAILED: no medal")

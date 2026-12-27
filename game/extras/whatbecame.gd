class_name WhatBecame
extends RefCounted
## SPOILERS. What became of everybody. The morning after the party, Mrs. Hendershot takes her log for a walk: it's been pointed at one
## house for thirty one years. She goes to see everybody he's helped, and she writes down how they are now. The last entry's Norb's.
## It plays by itself once the party's over, and after that she'll show him the book whenever he asks. Every case he closes is a page,
## so it goes on growing. The party's own ending is as it was: this comes after it. In a save where the party's long over, she offers.
## A new page for a case is a row in PAGES, or in a const PAGES_TOO of the same shape in any file here.
## Kept in Extras.box("became"): "wait" the party's still to come, "owed" he's never seen it, "p_<page>" he's seen that page.

const IDA := "Mrs. Hendershot"

## [page, the case that has to be shut ("" for always), place, hour, what to look at, how close,
##  who's there: [name, x, z, turn, pose], things: [prop, x, z, turn, options, height], what she's written]
const PAGES := [
	["start", "", "pudding", 6.2, [30.4, 36.4], 8.0, [[IDA, 30.4, 36.4, 45, "hold"]], [], ["6:10 AM. I'm taking the book for a walk. It's been pointed at the one house since 1987. It's due some air."]],
	["numbers", "numbers", "pudding", 6.2, [30.4, 36.4], 6.5, [[IDA, 30.4, 36.4, 45, "hold"]], [], ["The man in Norway read me his list this morning. We're both having the fish."]],
	["snooze", "snooze", "pudding", 6.4, [13.0, 34.6], 11.0, [], [["wb_glow", 13.5, 34.14, 0, {}, 1.45], ["wb_glow", 17.5, 34.14, 0, {}, 1.45]], ["6:15. Two lights on in the Plunkett kitchen. It only takes one light to make coffee."]],
	["forty", "forty", "pudding", 6.6, [38.2, 36.6], 8.0, [["The Paper Kid", 38.2, 36.6, 200, "stand"]], [], ["6:20. The paper came. He threw it on my step, and he said good morning to a hydrant."]],
	["pie", "pie", "pudding", 6.9, [11.6, 58.0], 7.0, [["Wanda", 11.8, 57.0, 0, "stand"], ["Sheriff Buckley", 11.3, 58.75, 180, "sit"]], [], ["6:40. The Sheriff's at the counter, and he's early. Two forks. Neither of them has said the word \"gas\"."]],
	["forecast", "forecast", "pudding", 7.1, [40.2, 35.6], 7.5, [["Lonesome Lou", 40.2, 34.3, 30, "hold"]], [], ["7:00. Lou gave the forecast from my lawn. He held his hand out for a full minute first. \"Some,\" he said."]],
	["fedora", "fedora", "pudding", 7.4, [45.5, 36.4], 7.5, [["Regular Steve", 45.5, 36.4, 30, "stand"]], [], ["7:20. Steve went to work in the hat, tipped back about an inch. He checked the sky was still there. He told it good morning."]],
	["solder", "solder", "pudding", 7.9, [12.0, 36.8], 8.0, [["Dad", 13.0, 36.8, 60, "hold"]], [], ["7:41. Walter Plunkett went out for milk.", "7:52. Walter Plunkett came back."]],
	["book", "book", "pudding", 8.4, [67.8, 36.3], 8.0, [["Ms. Quill", 67.4, 36.3, 60, "stand"], ["Kiran", 70.0, 36.9, 270, "hold"], ["Some Kid", 71.1, 37.0, 270, "stand"]], [], ["8:25. There's a line at the return box, and it's all for the one book. Ms. Quill has bought a second copy. She wouldn't look at me."]],
	["birds", "birds", "pudding", 9.0, [95.6, 35.4], 7.0, [["Kiran", 97.0, 36.6, 230, "cheer"]], [], ["9:00. Gerald left the square by himself. Kiran waved him off. The real one went along, to show him where the pretzels are."]],
	["tweed", "ls3", "pudding", 9.1, [31.4, 41.4], 8.5, [["Officer Tweed", 32.6, 41.6, 200, "hold"], [IDA, 30.0, 36.6, 45, "stand"]], [["wb_easel", 32.0, 40.5, 20, {}, 0.0]], ["9:04. Officer Tweed, across the street, with an easel. He's asked if I'd hold still. I have been holding still since 1987."]],
	["ducks", "ducks", "pudding", 9.6, [35.0, 59.2], 6.5, [["Dot", 37.2, 59.2, 270, "stand"]], [["wb_duck", 36.2, 58.95, 40, {}, 1.05]], ["9:30. A duck came in for a small Blue. He's got his own spot on the counter. Dot says he's a display."]],
	["hoa", "hoa", "pudding", 10.2, [34.2, 36.0], 7.0, [["Marjorie", 34.9, 36.5, 230, "stand"], [IDA, 33.4, 36.3, 70, "hold"]], [], ["10:05. Marjorie from downstairs came up and asked after my hydrangea. Out loud. We both needed a moment."]],
	["hole9", "hole9", "east", 11.4, [23.8, 47.0], 9.0, [["Carl", 24.9, 47.6, 200, "cheer"]], [], ["11:20, Route 9. Carl's finished hole nine. The clown gave him his ball back. It gave him three."]],
	["falls", "falls", "east", 12.0, [81.0, 23.4], 9.0, [["Dot", 80.0, 23.6, 60, "arms"]], [], ["12:00. Dot, at the falls, on her lunch. She says she isn't here."]],
	["crow", "crow", "farm", 14.0, [27.2, 24.4], 9.0, [["Gus", 29.4, 23.0, 20, "stand"]], [], ["2:00, the Tillery farm. Gus has moved the scarecrow a foot to the left. He says he's got a better view from there."]],
	["todd", "todd", "lake", 15.2, [43.4, 25.6], 10.0, [["Todd", 44.5, 23.0, 200, "cower"]], [], ["3:10, the old camp. There's a man behind the notice board who isn't there. I said so, nice and loud. He looked thrilled."]],
	["drivein", "drivein", "east", 20.6, [45.6, 47.4], 11.0, [["Mom", 45.2, 47.6, 180, "stand"]], [], ["8:30, the Starlite. Barb's bought two tickets. She's holding both of them, and she's looking at the road."]],
	["postcard", "postcard", "pudding", 21.0, [31.4, 36.2], 8.0, [[IDA, 31.2, 36.4, 180, "stand"]], [], ["9:00. The Moon went off, and it came on again. I did the same with the porch light. That's him and me both home."]],
	["room6", "room6", "east", 21.7, [52.8, 28.6], 8.0, [["Brad", 52.55, 28.15, 20, "sit"]], [], ["9:40, Route 9. Brad's in his lawn chair, looking up. The other one's taken, he says. It's for nobody. He's brought nobody a soda."]],
	["knock", "knock", "pudding", 22.0, [13.0, 34.6], 11.0, [], [], ["10:00. Three knocks on the Plunketts' basement floor. That means he's turning in. The man underneath can go to sleep."]],
]
const LAST := ["The next day. 7:45 AM. Norbert Plunkett came out of his front door.", "He wasn't chasing anything. He'd just come out.", "He waved. He uses both arms. ...So I did too.", "I saw which way he went. I haven't written it down."]


static func box() -> Dictionary: return Extras.box("became")
static func over() -> bool: return G.did("party")


static func pages() -> Array: # hers, in the order of the day
	var l := (PAGES + Extras.lists("PAGES_TOO")).filter(func(q: Array) -> bool: return q[1] == "" or int(G.cases.get(q[1], 0)) < 0 and not Cases.find(q[1]).is_empty())
	var n := {}
	for i in l.size(): n[l[i][0]] = i
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[3] < b[3] if a[3] != b[3] else n[a[0]] < n[b[0]])
	return l


static func fresh() -> Array: return pages().filter(func(q: Array) -> bool: return not box().has("p_" + q[0]))


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 1.0: return
	_t = 0.0
	var b := box()
	if not over():
		b["wait"] = true
		return
	if b.has("seen") or b.has("owed"): return
	if not b.has("wait"): # it was over before there was a book. She'll bring it up herself.
		b["owed"] = true
		return
	if g.robot or g.busy > 0 or g.norb == null or g.ui.going_dark() or g.ui.black.color.a > 0.05 or G.hero != "Norb" or G.special != "" or not g.story.cases_open(): return
	b["seen"] = true
	await play(g, pages())


static func wants(id: String) -> bool:
	return id == "@" + IDA and over() and box().has("owed") and not box().has("seen")


static func chat(s: Story, who: String) -> Array:
	if who != IDA or not over() or not (box().has("seen") or box().has("owed")) or G.hero != "Norb" or G.special != "": return []
	var g := s.g
	var new_ := fresh()
	if not box().has("seen"): return [["\"Is that your log?\"", func() -> void:
		await g.talk([[IDA, "It is, dear. I took it for a walk, the morning after your party. Would you like to see who I saw?"]])
		box()["seen"] = true
		await play(g, pages())]]
	var l: Array = [["\"May I see the log again?\"", func() -> void:
		await g.talk([[IDA, "From the beginning? Sit down, dear. I'll do the voices."]])
		await play(g, pages())]]
	if not new_.is_empty(): l.push_front(["\"Is there anything new in the log?\"", func() -> void:
		await g.talk([[IDA, "One more page, dear. It's you that keeps doing it." if new_.size() == 1 else "Some new pages, dear. It's you that keeps doing it."]])
		await play(g, new_, false)])
	return l


## The whole walk. "all": with the title, and how it ends.
static func play(g: Game, l: Array, all := true) -> void:
	var back := [G.place, g.norb.position, rad_to_deg(g.norb.rotation.y), G.hour]
	g.lock()
	g.ui.alone = true
	await g.ui.fade(1.0, 0.8)
	Sound.music("")
	Keepsake._note()
	var due := Keepsake.box()
	for id: String in Keepsake.marks(): if due.has(id): due[id] = minf(due[id], G.seconds) # they've all had the night to do it in
	if all: await _card(g, "THE MORNING AFTER", "From The Log Of I. Hendershot")
	for q: Array in l:
		await _page(g, q)
		box()["p_" + q[0]] = true
	if all: await _norb(g)
	if all: await _card(g, "THE LOG OF I. HENDERSHOT", "There's Room For More" if l.size() < PAGES.filter(func(q: Array) -> bool: return q[1] == "" or not Cases.find(q[1]).is_empty()).size() else "Every Page Full")
	g.cam_back()
	g.norb.visible = true
	await g.go(back[0], back[1], back[2], true)
	g.set_hour(back[3], true)
	g.hush()
	await g.ui.fade(0.0, 0.8)
	g.ui.alone = false
	g.loose()
	G.save()


static func _card(g: Game, small: String, big: String) -> void:
	if g.robot: return
	await g.ui.title(small, big, 2.6)


static func _scene(g: Game, key: String, hour: float, at: Array) -> void:
	var here := Vector3(at[0], 0, at[1])
	g.set_hour(hour, true)
	await g.go(key, here, 45, true)
	g.set_hour(hour, true)
	g.norb.visible = false
	# nobody else walks through it
	for who: String in g.place.folk.keys():
		if who != "Norb" and is_instance_valid(g.place.folk[who]) and g.place.folk[who].position.distance_to(here) < 9.0: g.place.drop(who)


static func _page(g: Game, q: Array) -> void:
	await _scene(g, q[2], q[3], q[4])
	for f: Array in q[6]: g.place.person(f[0], f[1], f[2], f[3], f[4])
	var made: Array = []
	for t: Array in q[7]: made.append(g.place.put(t[0], t[1], t[2], t[3], t[4], {"free": true, "y": t[5]}))
	g.cam(Vector3(q[4][0], 0.8, q[4][1]), q[5])
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.6)
	for w: String in q[8]:
		await g.wait(0.5)
		await g.say(IDA, w)
	g.hush()
	await g.ui.fade(1.0, 0.5)
	for n: Node3D in made: n.queue_free()
	for f: Array in q[6]: g.place.drop(f[0])


## He goes out by himself, and nobody asks him where.
static func _norb(g: Game) -> void:
	await _scene(g, "pudding", 7.75, [11.5, 35.0])
	var p := g.place
	g.norb.position = Vector3(11.5, 0, 34.5)
	g.norb.turn(0.0, true)
	g.norb.visible = true
	p.person(IDA, 18.8, 37.3, 270, "hold")
	g.cam(Vector3(14.2, 0.8, 36.4), 10.5)
	await g.wait(0.4)
	await g.ui.fade(0.0, 0.8)
	await g.say(IDA, LAST[0])
	g.hush()
	await g.walk(g.norb, Vector3(11.5, 0, 36.8), 1.4, 90.0)
	await g.say(IDA, LAST[1])
	g.hush()
	g.norb.pose = "cheer"
	await g.wait(1.0)
	p.folk[IDA].pose = "cheer"
	await g.say(IDA, LAST[2])
	g.hush()
	g.norb.pose = "stand"
	p.folk[IDA].pose = "hold"
	await g.walk(g.norb, Vector3(4.0, 0, 37.0), 1.5)
	await g.say(IDA, LAST[3])
	g.hush()
	await g.ui.fade(1.0, 1.4)


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"wb_duck":
			m.size = Vector3(0.3, 0.4, 0.3)
			var c := Color("f4f0e4")
			m.ball(Vector3(0, 0.16, 0), Vector3(0.13, 0.12, 0.2), c).ball(Vector3(0, 0.35, 0.13), Vector3(0.085, 0.09, 0.085), c).bar(Vector3(0, 0.2, 0.08), Vector3(0, 0.34, 0.13), 0.05, c).box(Vector3(0, 0.33, 0.24), Vector3(0.08, 0.03, 0.1), Color("e8a03a")).ball(Vector3(0, 0.2, -0.2), Vector3(0.05, 0.05, 0.08), c)
			for x: float in [-0.06, 0.06]: m.ball(Vector3(x * 1.1, 0.38, 0.18), Vector3(0.014, 0.014, 0.014), Color("1a1a1e")).box(Vector3(x, 0.02, 0.05), Vector3(0.06, 0.03, 0.1), Color("e8a03a"))
			m.cyl(Vector3(0, 0.42, 0.12), 0.07, 0.0, 0.17, Color("5a9ad8"), 0, 0.1, 10).ball(Vector3(0, 0.6, 0.12), Vector3(0.025, 0.025, 0.025), Color("f0d060"), 0, 0.2)
		"wb_glow": # a window, with somebody up
			m.size = Vector3(0.1, 0.1, 0.1)
			m.box(Vector3.ZERO, Vector3(0.84, 0.94, 0.02), Color("ffd890"), 0, 1.1).light(Vector3(0, -0.2, 0.8), Color("ffc870"), 1.2, 3.5)
		"wb_easel":
			m.size = Vector3(0.6, 1.4, 0.4)
			for x: float in [-0.3, 0.3]: m.bar(Vector3(x, 0, 0.15), Vector3(x * 0.3, 1.5, 0), 0.02, Color("8a6238"))
			m.bar(Vector3(0, 0, -0.35), Vector3(0, 1.45, 0), 0.02, Color("8a6238")).at(Vector3(0, 0.95, 0.09), Vector3(-6, 0, 0)).box(Vector3.ZERO, Vector3(0.75, 0.6, 0.03), Color("f8f6f0"), 0, 0.1).soft(Vector3(0, -0.05, 0.02), Vector3(0.16, 0.34, 0.01), 0.05, Color("9a7ab8")).ball(Vector3(0, 0.17, 0.02), Vector3(0.07, 0.07, 0.01), Color("e8c8b0")).at()
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var was := G.cases.duplicate()
	var party := G.did("party")
	G.flags["party"] = true
	for few: bool in [true, false]:
		G.extra.erase("became")
		G.cases.clear()
		if not few:
			for q: Array in PAGES: if q[1] != "": G.cases[q[1]] = -1
		tick(g, 2.0)
		if not box().has("owed") or not wants("@" + IDA): push_error("ROBOT FAILED she hasn't brought it up")
		for q: Array in pages():
			for w: String in q[8]: if w.length() > 175: push_error("ROBOT FAILED too long: " + w)
		if pages().size() != (1 if few else pages().size()): push_error("ROBOT FAILED she's seen somebody he never helped")
		await g.go("pudding", "porch")
		var at := g.norb.position
		var l := chat(g.story, IDA)
		if l.size() != 1: push_error("ROBOT FAILED she won't show it")
		else: await l[0][1].call()
		if G.place != "pudding" or g.norb.position.distance_to(at) > 1.0 or not g.norb.visible or g.stage.watch != null: push_error("ROBOT FAILED he isn't back where he was")
		if not fresh().is_empty() or chat(g.story, IDA).size() != 1: push_error("ROBOT FAILED she's lost her place")
		if few:
			G.cases["pie"] = -1
			if chat(g.story, IDA).size() != 2: push_error("ROBOT FAILED there's no new page")
			else: await chat(g.story, IDA)[0][1].call()
			if box().has("p_pie") == false: push_error("ROBOT FAILED the new page wasn't shown")
	G.cases = was
	if not party: G.flags.erase("party")
	G.extra.erase("became")

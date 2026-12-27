class_name SdLikeness
extends RefCounted
## A Good Likeness. On the snow day somebody's made people out of snow, all over town, each in the very spot where that person always stands.
## The Sheriff wants to know who, because his is getting reports. SPOILERS: docs/spoilers/bigday-SPOILERS.md
##
## Only the snow day hands it out (bigday.gd). Sides.sub("sd_likeness"): seen {which: 1}, no (how often he's asked somebody who didn't),
## told (she's said), out (what she's holding, 1 to 3).

const SIDE := {"id": "sd_likeness", "n": 42, "long": true, "title": "A Good Likeness", "sticker": "eye",
	"lead": "There's a snowman of the Sheriff, outside the Sheriff's. People keep reporting things to it. He'd like to know who made it.",
	"truth": "Nobody was out in the snow, so Mrs. Hendershot had nobody to write down. She put everybody out herself, where they belong. Now she's out there too."}
const FACTS := ["The biggest snowman ever built was a snow woman. She was a hundred and twenty two feet tall. Her eyelashes were skis.",
	["@Mrs. Hendershot", "She's got thirty one years of who walked past. That's not a diary. That's the only copy of the town."]]
const IDA := "Mrs. Hendershot"

## Each of them: where, which way they're facing, and what he says.
const MEN := {
	"cop": [85.7, 36.2, 10, "The Sheriff, in snow", ["He's got his thumbs in his belt. He's got a cone on his belt, for the flashlight.", "That's how he stands when he isn't going to write it down."]],
	"wanda": [17.6, 63.6, 20, "Wanda, in snow", ["She's got a pot. It's in her LEFT hand.", "She only changed over in the spring, because of her wrist. Who'd know that?"]],
	"quill": [69.6, 36.4, 350, "Ms. Quill, in snow", ["She's got one finger up. She's about to say \"shh\".", "She comes out and does that at noon, when the school bus goes by. EVERY noon."]],
	"kiran": [107.2, 35.5, 15, "Kiran, in snow", ["He's leaning on nothing. That's just how he leans.", "His name tag's upside down. It's only upside down when he's opening up."]],
	"norb": [15.4, 36.7, 30, "Me, in snow", ["That's me. My collar's up on one side.", "I only do that side on my way out. Whoever did this has watched me leave."]]}
const GOT := {"cop": "The Sheriff: thumbs in his belt.", "wanda": "Wanda: the pot's in her left hand. It's only been her left since the spring.", "quill": "Ms. Quill: finger up, for the noon bus.",
	"kiran": "Kiran: name tag upside down. He's opening up.", "norb": "Me: collar up on one side. I'm on my way out."}
const SPOT := [29.4, 0.0, 36.9] # by her own gate

## Whoever he asks who didn't.
const NOT_ME := {
	"Mom": [["Norb", "Did you make a snowman of me?"], ["Mom", "I made the first one, hon. It took me nine months."], ["Norb", "...So that's a no."]],
	"Wanda": [["Norb", "Did you put a snow you outside?"], ["Wanda", "Sugar, if I could make another one of me, she'd be in here with a mop."]],
	"Ms. Quill": [["Norb", "Is that you, out there?"], ["Ms. Quill", "It's a remarkable resemblance, Mr. Plunkett. I shushed it, and it had already started."]],
	"Kiran": [["Norb", "Did you make the snow Kiran?"], ["Kiran", "No way, man. I'd have given me a cape."]],
	"Regular Steve": [["Norb", "Did you make these, Steve?"], ["Regular Steve", "NO. THERE IS NOT ONE OF ME. I LOOKED FOR IT FOR SOME TIME."]]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func seen() -> Dictionary:
	if not sub().has("seen"): sub()["seen"] = {}
	return sub().seen
static func can(_p: Place) -> bool: return Sides.at(SIDE.id) != Sides.NONE
static func all_() -> bool: return seen().size() >= MEN.size()


static func note() -> Dictionary:
	if not Seasons.snowed(): return {"hint": "They've melted. Every one. It'll have to wait till it's WINTER again."}
	if sub().has("told"): return {"hint": "There's one missing. I'm going to make it, next to her gate on Maple Street.", "at": "sd_li_spot"}
	if not all_():
		var where := {"cop": "outside the Sheriff's", "quill": "at the library", "kiran": "by Circuit Barn", "norb": "in front of MY house", "wanda": "outside the Greasy Comet"}
		var l: Array = where.keys().filter(func(k: String) -> bool: return not seen().has(k))
		return {"hint": "Look at all of them. There's one %s. (%d of %d.)" % [", and one ".join(l.map(func(k: String) -> String: return where[k])), seen().size(), MEN.size()]}
	if int(sub().get("no", 0)) > 0 or Settings.level == 0: return {"hint": "It's somebody who sits at a window, and writes down the time. Mrs. Hendershot's, next door to us.", "at": "@" + IDA}
	return {"hint": "Whoever made them knows where everybody stands, and when. Who sees all of that? And who isn't out here in snow? I'll go and ask."}


static func got() -> Array:
	var l: Array = ["The snow Sheriff's had four complaints and a confession. The real one can't get anybody to come inside."]
	for k: String in seen(): l.append(GOT.get(k, ""))
	if sub().has("told"): l.append("It was the first page she'd ever had with nobody on it.")
	return l


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	var on := Seasons.white(p) and (Sides.at(SIDE.id) in [Sides.ON, Sides.DONE] or BigDay.deep(p) > 0.0)
	for k: String in MEN:
		var id := "sd_li_" + k
		if on and not p.things.has(id):
			p.put("sd_li_man", MEN[k][0], MEN[k][1], MEN[k][2], {"who": k}, {"id": id, "name": MEN[k][3], "reach": 1.5})
		elif not on and p.things.has(id): p.remove(id)
	if Sides.on(SIDE.id) and sub().has("told") and on and not p.things.has("sd_li_spot"): p.put("sd_li_heap", SPOT[0], SPOT[2], 0, {}, {"id": "sd_li_spot", "name": "A heap of good snow", "reach": 1.5, "free": true})
	if Sides.at(SIDE.id) == Sides.DONE:
		if on and not p.things.has("sd_li_ida"): p.put("sd_li_man", SPOT[0], SPOT[2], 20, {"who": "ida", "has": int(sub().get("out", 1))}, {"id": "sd_li_ida", "name": "Mrs. Hendershot, in snow", "reach": 1.4})
		elif not on and p.things.has("sd_li_ida"): p.remove("sd_li_ida")
		if on and not p.things.has("sd_li_sign"): p.put("sd_li_sign", MEN.cop[0] - 0.9, MEN.cop[1] + 0.3, 10, {}, {"id": "sd_li_sign", "name": "A sign", "reach": 1.2, "free": true})
		elif not on and p.things.has("sd_li_sign"): p.remove("sd_li_sign")


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.place.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE: return
	_t = 1.0
	if g.place.things.has("sd_li_cop") != Seasons.white(g.place): people(g.place)


static func verb(id: String) -> String:
	return {"sd_li_spot": "Make one more", "sd_li_sign": "Read it"}.get(id, "Look at the snowman" if id.begins_with("sd_li_") else "")


static func wants(id: String) -> bool:
	if Sides.at(SIDE.id) == Sides.WAITING: return id == "@Sheriff Buckley" and Seasons.snowed()
	if not Sides.on(SIDE.id) or not Seasons.snowed(): return false
	if sub().has("told"): return id == "sd_li_spot"
	return id == "@" + IDA and all_() and "at" in note() or id.begins_with("sd_li_") and not seen().has(id.trim_prefix("sd_li_"))


static func chat(s: Story, who: String) -> Array:
	if not Seasons.snowed(): return []
	if Sides.at(SIDE.id) == Sides.WAITING and who == "Sheriff Buckley": return [["Is that YOU out there?", func() -> void: await _asked(s)]]
	if not Sides.on(SIDE.id) or not all_() or sub().has("told"): return []
	if who == IDA: return [["\"It was you.\"", func() -> void: await _her(s)]]
	return [["\"Did you make the snow people?\"", func() -> void: await _not(s, who)]] if NOT_ME.has(who) else []


static func _asked(s: Story) -> void:
	await s.g.talk([["Sheriff Buckley", "Son, look out front, and tell me what you see."], ["Norb", "It's you."], ["Sheriff Buckley", "It's snow."], ["Norb", "It's got your belt."], ["Sheriff Buckley", "It's had four complaints since breakfast, and a confession. Nobody's come in here at all."],
		["Norb", "What did they confess to?"], ["Sheriff Buckley", "I don't know, son. I was in here."], ["Norb", "..."], ["Sheriff Buckley", "There's more of them. All over. I'd like to know who's doing it, so I can ask them to put a sign on mine."]])
	Sides.begin(s.g, SIDE.id)
	people(s.g.place)


static func _not(s: Story, who: String) -> void:
	await s.g.talk(NOT_ME[who])
	sub()["no"] = int(sub().get("no", 0)) + 1


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_li_"): return false
	var g := s.g
	var k := id.trim_prefix("sd_li_")
	if id == "sd_li_sign": g.bark("\"NOT THE SHERIFF.\" It's had two more complaints. They're about the sign.")
	elif id == "sd_li_ida": g.bark(Fresh.of(["She's looking right at the snow me. She's going to write THAT down.", "She's got the best view on the street. She always did.", "She's outside. She's finally outside."]))
	elif id == "sd_li_spot": await _make(s)
	elif not MEN.has(k): return false
	elif not Sides.on(SIDE.id) or seen().has(k): g.bark(Fresh.of([MEN[k][4][0], "It's snow. I checked. I checked twice.", "It's a very good likeness."]))
	else:
		await g.talk([["Norb", MEN[k][4][0]], ["Norb", MEN[k][4][1]]])
		seen()[k] = 1
		Sides.found(g, SIDE.id, GOT[k])
		if all_(): await g.talk([["Norb", "Five people. They're all in the right place, at the right time."], ["Norb", "And none of them's whoever made them."]])
	return true


static func _her(s: Story) -> void:
	var g := s.g
	await g.talk([["Norb", "You made the snow people."], [IDA, "What makes you say so, dear?"], ["Norb", "Wanda's got the pot in her left hand. You'd have to have been watching."], [IDA, "It's her wrist. I do hope she's seeing somebody about it."], ["Norb", "But WHY?"],
		[IDA, "7:00. Nobody. 7:15. Nobody. 7:30, a glove."], ["Norb", "It was snowing. Everybody stayed in."], [IDA, "I know it was, dear. I wrote that down. It only takes up the one line."], [IDA, "Thirty one years, and I've never had a page with nobody on it."],
		["Norb", "..."], [IDA, "So I put my boots on, and I put everybody out. And then I came in and filled in the page."], ["Norb", "You did my collar."], [IDA, "You always have it up on that side, when you're off somewhere."],
		["Norb", "There's one missing."], [IDA, "There isn't. I checked them off."], ["Norb", "There's no you."], [IDA, "Well, no, dear. I'm never out there."]])
	sub()["told"] = 1
	people(g.place)
	Sides.found(g, SIDE.id, "She's put the whole town out there, and left herself off. There's some good snow by her gate.")


static func _make(s: Story) -> void:
	var g := s.g
	g.lock()
	g.norb.pose = "hold"
	for i in 3:
		Sound.play("thump", -10.0, 0.9 + i * 0.12)
		await g.wait(0.5)
	g.norb.pose = "stand"
	await g.talk([["Norb", "That's the coat. That's the hair. It leans forward a bit, so it doesn't miss anything."], ["Norb", "It needs something to hold."]])
	s.right = 0 if g.robot else -1
	var i := await g.ask(["The binoculars", "A notebook. MY notebook", "A cup of tea"])
	s.right = -1
	g.hush()
	sub()["out"] = i + 1
	g.place.remove("sd_li_spot")
	Sides.put(SIDE.id, Sides.DONE)
	people(g.place)
	Sides.put(SIDE.id, Sides.ON)
	await g.talk([["Norb", ["They're two bottle caps and a stick. She'll see for miles.", "It's only got what's true in it. And a drawing of a hubcap.", "It's snow tea. It's going to stay warm exactly as long as she does."][i]],
		[IDA, "[From the window.] Who's that by my gate?"], ["Norb", "It's you."], [IDA, "What am I doing?"], ["Norb", "Watching the street."], [IDA, "Is there anybody on it?"], ["Norb", "Everybody."]])
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 15, "From the Sheriff. He's got his complaints back. He says he'd missed them.")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"sd_li_heap":
			m.size = Vector3.ZERO
			for q: Array in [[0.0, 0.0, 0.5], [0.4, 0.1, 0.34], [-0.35, 0.12, 0.38]]: m.ball(Vector3(q[0], 0.05, q[1]), Vector3(q[2], q[2] * 0.7, q[2] * 0.85), Color("e8eefa"), 6)
		"sd_li_sign":
			m.size = Vector3.ZERO
			m.bar(Vector3(0, 0, 0), Vector3(0, 0.75, 0), 0.025, Color("8a6a44"), 1).box(Vector3(0, 0.82, 0.03), Vector3(0.74, 0.36, 0.03), Color("f0e8d4"))
			m.say(Vector3(0, 0.89, 0.05), Vector3.ZERO, "NOT THE", 0.12, Color("a8302a"), "bold").say(Vector3(0, 0.75, 0.05), Vector3.ZERO, "SHERIFF", 0.14, Color("a8302a"), "bold")
		"sd_li_man": _man(m, o)
		_: return false
	return true


## Somebody, in snow, with whatever makes it them.
static func _man(m: Kit.Mesher, o: Dictionary) -> void:
	var who: String = o.get("who", "")
	Props.build("snowman", m, {"hat": "none" if who not in ["norb"] else "fedora", "arms": {"cop": -1.6, "quill": 1.0, "kiran": -0.8, "wanda": 0.2, "ida": 0.1, "norb": -0.6}.get(who, 0.4), "lean": {"kiran": 0.16, "ida": 0.0}.get(who, 0.0)})
	m.size = Vector3(0.8, 1.7, 0.8)
	var wood := Color("5a4030")
	match who:
		"cop":
			m.cyl(Vector3(0, 1.59, 0), 0.33, 0.32, 0.025, Color("a8875a"), 15, 0, 16).cyl(Vector3(0, 1.6, 0), 0.19, 0.14, 0.18, Color("a8875a"), 15, 0, 14).cyl(Vector3(0, 1.61, 0), 0.195, 0.19, 0.04, Color("4a3520"), 0, 0, 14)
			m.cyl(Vector3(0, 0.68, 0), 0.4, 0.39, 0.08, Color("4a3520"), 0, 0, 16).box(Vector3(0, 0.72, 0.4), Vector3(0.12, 0.1, 0.03), Color("d8b04a"), 0, 0.2)
			m.cyl(Vector3(0.36, 0.52, 0.16), 0.08, 0.02, 0.24, Color("ff7a2a"), 0, 0.1, 10).ball(Vector3(-0.13, 1.06, 0.29), Vector3(0.06, 0.06, 0.02), Color("e8c050"), 0, 0.3, 4, 5)
		"wanda":
			m.ball(Vector3(0, 1.68, -0.03), Vector3(0.12, 0.12, 0.12), Color("2a1e1a"), 6).ball(Vector3(0, 1.58, -0.03), Vector3(0.24, 0.1, 0.23), Color("2a1e1a"), 6).box(Vector3(0, 0.62, 0.36), Vector3(0.44, 0.5, 0.04), Color("f0e8e0")).cyl(Vector3(0, 0.82, 0), 0.37, 0.36, 0.05, Color("f0e8e0"), 0, 0, 16)
			m.cyl(Vector3(0.76, 1.02, 0.12), 0.1, 0.12, 0.2, Color("3a2418"), 0, 0, 12).cyl(Vector3(0.76, 1.22, 0.12), 0.1, 0.09, 0.03, Color("d86a2a"), 0, 0, 12) # her left, which is his right
		"quill":
			m.ball(Vector3(0, 1.58, -0.06), Vector3(0.27, 0.15, 0.25), Color("1c1818"), 6).ball(Vector3(-0.2, 1.42, -0.08), Vector3(0.11, 0.2, 0.17), Color("1c1818"), 6).ball(Vector3(0.2, 1.42, -0.08), Vector3(0.11, 0.2, 0.17), Color("1c1818"), 6)
			for x: float in [-0.09, 0.09]: m.cyl(Vector3(x, 1.45, 0.23), 0.06, 0.06, 0.012, Color("a83a32"), 0, 0, 10)
			m.bar(Vector3(0.62, 1.26, 0.1), Vector3(0.62, 1.55, 0.12), 0.016, wood).box(Vector3(-0.7, 1.3, 0.12), Vector3(0.24, 0.3, 0.07), Color("7a3a3a"))
		"kiran":
			m.ball(Vector3(0.16, 1.59, -0.02), Vector3(0.23, 0.1, 0.23), Color("1e1a1c"), 6)
			for x: float in [0.07, 0.25]: m.cyl(Vector3(x, 1.45, 0.23), 0.06, 0.06, 0.012, Color("2a2a2a"), 0, 0, 10)
			m.box(Vector3(0.02, 1.0, 0.32), Vector3(0.2, 0.13, 0.02), Color("f0c83a"))
		"norb":
			m.box(Vector3(0.24, 1.24, 0.02), Vector3(0.05, 0.24, 0.34), Color("2b2a30"), 15).box(Vector3(-0.22, 1.16, 0.02), Vector3(0.05, 0.1, 0.34), Color("2b2a30"), 15)
			for x: float in [-0.1, 0.1]: m.cyl(Vector3(x, 1.44, 0.235), 0.075, 0.075, 0.012, Color("2a2a34"), 0, 0, 10)
			m.box(Vector3(0, 1.1, 0.3), Vector3(0.2, 0.2, 0.02), Color("9ad0e8"))
		"ida":
			m.ball(Vector3(0, 1.6, -0.03), Vector3(0.24, 0.11, 0.23), Color("c4c8d4"), 6).ball(Vector3(0, 1.74, -0.06), Vector3(0.12, 0.11, 0.12), Color("c4c8d4"), 6)
			for x: float in [-0.09, 0.09]: m.cyl(Vector3(x, 1.45, 0.23), 0.06, 0.06, 0.012, Color("c8a040"), 0, 0, 10)
			m.cyl(Vector3(0, 1.17, 0), 0.25, 0.23, 0.08, Color("8a6ab0"), 16, 0, 14).box(Vector3(0, 0.98, 0.31), Vector3(0.05, 0.36, 0.03), Color("8a6ab0"), 16)
			match int(o.get("has", 1)):
				1:
					for x: float in [-0.08, 0.08]: m.at(Vector3(x, 1.49, 0.22), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.06, 0.075, 0.18, Color("2a2a30"), 0, 0, 10).at()
					m.box(Vector3(0, 1.49, 0.27), Vector3(0.12, 0.04, 0.06), Color("2a2a30"))
				2: m.box(Vector3(0.42, 1.06, 0.34), Vector3(0.24, 0.32, 0.04), Color("c8a04a")).box(Vector3(0.42, 1.06, 0.365), Vector3(0.2, 0.28, 0.01), Color("f4f0e0"))
				_: m.cyl(Vector3(0.44, 1.02, 0.32), 0.07, 0.09, 0.13, Color("e8d8e8"), 0, 0, 12).cyl(Vector3(0.44, 1.0, 0.32), 0.14, 0.14, 0.015, Color("e8d8e8"), 0, 0, 14)


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the snow people, " + t)
	var s := g.story
	var was := [Seasons.hold, BigDay.force]
	G.extra.erase("sides")
	Seasons.hold = 3.5
	BigDay.force = "snow"
	Sides.put(SIDE.id, Sides.WAITING)
	await g.go("pudding", "porch")
	people(g.place)
	if chat(s, "Sheriff Buckley").size() != 1: return bad.call("the Sheriff doesn't mind")
	await chat(s, "Sheriff Buckley")[0][1].call()
	for k: String in MEN:
		var id := "sd_li_" + k
		if not wants(id): bad.call("nothing says to look at " + k)
		var at: Vector3 = g.place.things[id].at
		g.norb.position = g.place.nearest_free(at + Vector3(0, 0, 0.9))
		if g.norb.position.distance_to(at) > 1.5: bad.call("he can't get up to %s" % k)
		await s.use(id)
	if not all_() or chat(s, IDA).size() != 1: return bad.call("she isn't asked")
	for who: String in NOT_ME: await chat(s, who)[0][1].call()
	await chat(s, IDA)[0][1].call()
	await s.use("sd_li_spot")
	if Sides.at(SIDE.id) != Sides.DONE or not g.place.things.has("sd_li_ida"): bad.call("it isn't over")
	await s.use("sd_li_sign")
	Seasons.hold = 1.5
	BigDay.force = ""
	people(g.place)
	if g.place.things.has("sd_li_cop"): bad.call("it's July, and they haven't melted")
	Seasons.hold = was[0]
	BigDay.force = was[1]
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")

class_name SdShovel
extends RefCounted
## Nobody Shovels For Nothing. On the snow day the kids from Biscuit Street do everybody's walk, and they won't take a cent for it.
## He asks around about what they DID take, and it all went the same way. SPOILERS: docs/spoilers/bigday-SPOILERS.md
##
## Only the snow day hands it out (bigday.gd). Sides.sub("sd_shovel"): told {who: 1}, saw (he's found the walls), done with the fight.

const SIDE := {"id": "sd_shovel", "n": 41, "long": true, "title": "Nobody Shovels For Nothing", "sticker": "question",
	"lead": "Three kids are shoveling the whole town. For free. They wouldn't even take a quarter. So what are they really getting?",
	"truth": "It was never the money. They wanted the snow. They built two walls out of everybody's front walk, and one of them had my name on it."}
const FACTS := ["Shoveling snow's one of the only jobs where you can see exactly how much you've done, and then it snows.",
	["@Wanda", "A pie box folds out of one piece of cardboard. No glue. It's held up by nothing but spite."]]
const KIDS := {"Augie": "Augie, with a shovel", "Posy": "Posy, with the sled", "Moe": "Moe, with a bucket"}
const WALK := {"Augie": [25.4, 37.0, 60, "hold"], "Posy": [27.0, 37.3, 300, "stand"], "Moe": [26.2, 38.0, 330, "stand"]} # by the walk between his place and Mrs. Hendershot's
const FORT := {"Augie": [48.3, 50.6, 90, "stand"], "Posy": [48.0, 51.9, 90, "stand"], "Moe": [50.6, 50.0, 200, "stand"]}
const WALLS := [[49.3, 51.6, 90], [52.3, 51.6, 90]] # theirs, and his
const ENOUGH := 3

const ASK := {
	"Mrs. Hendershot": [["Norb", "Did you see who did your walk?"], ["Mrs. Hendershot", "Three of them, dear. I went out with a dollar, and they said no, thank you."], ["Norb", "They said no?"], ["Mrs. Hendershot", "They asked if they could keep the pile. I watched them pull it off across the road, by the pond."]],
	"Wanda": [["Norb", "How much did they charge you for the parking lot?"], ["Wanda", "Not a cent, sugar. So I gave them a pie, and they gave it back."], ["Norb", "They gave back a pie?"], ["Wanda", "They kept the box. Then they asked for all my other boxes. They went off up toward the pond with forty of them."]],
	"Regular Steve": [["Regular Steve", "THREE SMALL PEOPLE HAVE TAKEN MY SNOW."], ["Norb", "Did they say what it was for?"], ["Regular Steve", "THEY SAID \"THANK YOU\". THEN THEY PULLED IT OVER THE ROAD, TO THE POND."], ["Norb", "And you just let them?"], ["Regular Steve", "I DID NOT HAVE A RECEIPT FOR IT."]],
	"Ms. Quill": [["Norb", "Have three kids been in here?"], ["Ms. Quill", "They did the steps, Mr. Plunkett. All they wanted was a book. \"Castles, And How To Keep People Out Of Them.\""], ["Norb", "Keep WHO out?"], ["Ms. Quill", "I did ask. The smallest one said, \"It's a surprise.\" They're reading it down by the pond."]]}
const GOT := {"Mrs. Hendershot": "Mrs. Hendershot offered them a dollar. They asked for the pile.", "Wanda": "Wanda gave them a pie. They gave it back, and kept the box. They took forty boxes.",
	"Regular Steve": "Steve's snow is gone. They said thank you, and pulled it over the road.", "Ms. Quill": "They borrowed a book from Ms. Quill. It's about castles. It's about keeping people out."}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func told() -> Dictionary:
	if not sub().has("told"): sub()["told"] = {}
	return sub().told
static func can(_p: Place) -> bool: return Sides.at(SIDE.id) != Sides.NONE
static func snow(p: Place) -> bool: return p != null and p.key == "pudding" and Seasons.white(p)
static func enough() -> bool: return told().size() >= ENOUGH


static func note() -> Dictionary:
	if not Seasons.snowed(): return {"hint": "It's all melted, and they've stopped. They'll need more snow for whatever it is. So we wait for WINTER, them and me."}
	if sub().has("saw"): return {"hint": "They're behind a wall of snow by the pond, across Maple Street from Steve's. One of the walls is mine.", "at": "sd_fo_1"}
	if enough(): return {"hint": "The snow, the boxes, the book. It ALL went to the pond, on Maple Street, across from Steve's. I'm going to go and look.", "at": "sd_fo_0"}
	return {"hint": "What did the kids take, if it wasn't money? Ask whoever's had a walk done: Mrs. Hendershot, Steve, Ms. Quill at the library, Wanda at the Greasy Comet. (%d of %d.)" % [told().size(), ENOUGH]}


static func got() -> Array:
	var l: Array = ["They're doing the whole town. They won't take money. They asked if they could have the snow."]
	for who: String in told(): l.append(GOT.get(who, ""))
	if sub().has("saw"): l.append("Two walls, by the pond. The big one says Norb.")
	return l


static func near(p: Place, x: float, z: float, far: float) -> bool: return Game.me != null and Game.me.norb != null and Game.me.place == p and Vector2(Game.me.norb.position.x - x, Game.me.norb.position.z - z).length() < far


## The three of them, wherever they are by now. They're only there while he's near enough to see, and never with one of them indoors as well.
static func people(p: Place) -> void: _set_out(p, true)


static func _set_out(p: Place, now := false) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Game.me == null or Game.me.norb == null: return
	var how := Sides.at(SIDE.id)
	var fort := snow(p) and (how == Sides.ON and enough() or how == Sides.DONE and BigDay.deep(p) > 0.0)
	if fort and not p.things.has("sd_fo_0") and (now or not near(p, WALLS[0][0], WALLS[0][1], 16.0)):
		for i in 2: p.put("sd_sh_wall", WALLS[i][0], WALLS[i][1], WALLS[i][2], {"n": i}, {"id": "sd_fo_%d" % i, "name": ["A wall made of snow", "The other wall"][i], "reach": 1.7})
	elif not fort and p.things.has("sd_fo_0") and not near(p, WALLS[0][0], WALLS[0][1], 26.0):
		for i in 2: p.remove("sd_fo_%d" % i)
	var spots := WALK if how == Sides.WAITING and snow(p) and BigDay.deep(p) > 0.0 else FORT if fort and p.things.has("sd_fo_0") else {}
	if not SnowFight.ev.is_empty(): spots = {}
	for who: String in KIDS:
		var name_: String = KIDS[who]
		var at: Array = spots.get(who, [])
		if p.folk.has(name_):
			var q: Person = p.folk[name_]
			if at.is_empty() and near(p, q.position.x, q.position.z, 20.0): continue # they're on their way
			if at.is_empty() or not near(p, at[0], at[1], 50.0) or p.inside_house == "b7": p.drop(name_)
		elif not at.is_empty() and near(p, at[0], at[1], 40.0):
			var a := p.nearest_free(Vector3(at[0], 0, at[1]))
			p.person(who, a.x, a.z, at[2], at[3], name_)
			p.things["@" + name_].name = who
	if spots == WALK and not p.things.has("sd_sh_sled") and near(p, 28.0, 38.2, 40.0):
		p.put("sd_sh_sled", 28.2, 37.5, 80, {}, {"id": "sd_sh_sled", "name": "A sled, full of snow", "reach": 1.2, "free": true})
		p.put("sd_sh_shovel", 24.85, 37.35, 40, {}, {"id": "sd_sh_shovel", "free": true})
	elif spots != WALK and p.things.has("sd_sh_sled") and not near(p, 28.0, 38.2, 14.0):
		for it: String in ["sd_sh_sled", "sd_sh_shovel"]: p.remove(it)


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.place.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE: return
	_t = 0.5
	_set_out(g.place)


static func kid(id: String) -> bool: return id.begins_with("@") and id.substr(1) in KIDS.values()


static func verb(id: String) -> String:
	if id == "sd_sh_sled": return "Look at the sled"
	return "" if not id.begins_with("sd_fo_") else "Snowball fight" if Sides.at(SIDE.id) == Sides.DONE or sub().has("saw") else "Look at it"


static func wants(id: String) -> bool:
	if Sides.at(SIDE.id) == Sides.WAITING: return id == "@" + KIDS.Augie
	if not Sides.on(SIDE.id): return false
	if enough(): return id == ("sd_fo_1" if sub().has("saw") else "sd_fo_0")
	return id.begins_with("@") and ASK.has(id.substr(1)) and not told().has(id.substr(1)) and Seasons.snowed()


static func chat(s: Story, who: String) -> Array:
	if not Sides.on(SIDE.id) or enough() or not ASK.has(who) or told().has(who) or not Seasons.snowed(): return []
	return [["What did the kids take?", func() -> void: await _asked(s, who)]]


static func _asked(s: Story, who: String) -> void:
	await s.g.talk(ASK[who])
	told()[who] = 1
	Sides.found(s.g, SIDE.id, GOT[who])
	if enough(): await s.g.talk([["Norb", "Snow. Boxes. A book on how to keep people out. And all of it went to the same pond."]])


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_sh_sled":
		g.bark("It's snow. They're KEEPING it.")
		return true
	if kid(id):
		if Sides.at(SIDE.id) == Sides.WAITING: await _met(s)
		elif enough(): await use(s, "sd_fo_0")
		else: g.bark(Fresh.of(["Can't stop! We've got the whole street!", "It's a secret. It's a GOOD secret.", "Moe, put it in the sled. Don't eat it."]), g.place.folk[id.substr(1)])
		return true
	if not id.begins_with("sd_fo_"): return false
	if Sides.on(SIDE.id) and not sub().has("saw"): await _walls(s)
	elif Sides.on(SIDE.id) or Sides.at(SIDE.id) == Sides.DONE: await _fight(s)
	return true


static func _met(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	for who: String in KIDS: if p.folk.has(KIDS[who]): g.face(p.folk[KIDS[who]], g.norb)
	await g.talk([["Norb", "Who's paying you to do that?"], ["Augie", "Nobody! It's FREE!"], ["Norb", "Nobody shovels for nothing."], ["Posy", "We do. We've done nine houses."],
		["Norb", "What if I gave you a quarter?"], ["Augie", "No, thank you!"], ["Norb", "...I've never seen a kid turn down a quarter."], ["Moe", "Can we have your snow?"], ["Posy", "MOE."], ["Norb", "What do you want it for?"], ["Augie", "Nothing! We've got to go! We've got the library to do!"]])
	Sides.begin(g, SIDE.id)
	g.loose()
	g.bark("They took the snow WITH them. Who takes the snow?")


static func _walls(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	people(p)
	for who: String in KIDS: if p.folk.has(KIDS[who]): g.face(p.folk[KIDS[who]], g.norb)
	await g.talk([["Norb", "It's a wall. It's got pie boxes in it."], ["Augie", "You're not supposed to be here yet! We haven't done the FLAG!"], ["Posy", "He was always going to come early. I said."], ["Norb", "I KNEW it. I knew nobody shovels for nothing."], ["Posy", "It wasn't for nothing. It was for snow."],
		["Norb", "The whole TOWN'S snow. What do you need two walls for?"], ["Augie", "That one's ours."], ["Norb", "And who's that one for?"], ["Moe", "You have to read it."], ["Norb", "..."], ["Norb", "\"NORB.\""], ["Moe", "I did the B."]])
	sub()["saw"] = 1
	Sides.found(g, SIDE.id, "The big wall's got my NAME on it. You can't have a snowball fight with one wall.")
	g.loose()
	await _fight(s)


static func _fight(s: Story) -> void:
	var g := s.g
	g.lock()
	s.right = 0 if g.robot else -1
	var i := await g.ask(["Get behind my wall", "Give me a minute. I'm looking at the B."])
	s.right = -1
	g.hush()
	g.loose()
	if i == 1: return
	var score := await g.play(SnowFight.Fight.new({"who": ["Augie", "Moe", "Posy"], "need": 9, "most": 3, "wall": "NORB"}))
	if score <= 0.0: return
	var won := score >= 0.7
	var b := SnowFight.box()
	b["n"] = SnowFight.num("n") + 1
	if won: b["won"] = SnowFight.num("won") + 1
	b["next"] = G.seconds + 600.0
	if Sides.at(SIDE.id) == Sides.DONE:
		g.bark(Fresh.of(["That's the best wall I've ever had.", "I'm wet, and I'm undefeated.", "Same time tomorrow. If there's still a wall."] if won else ["The wall held. It was the rest of me.", "They've been reading. It shows."]))
		return
	g.lock()
	if won: await g.talk([["Posy", "You won. Even with us having the book."], ["Norb", "I had a very good wall."], ["Augie", "It took us ALL MORNING, that wall."], ["Norb", "Why'd you make mine the big one?"], ["Posy", "You're bigger."], ["Moe", "And there's more of us."], ["Norb", "...That's the fairest thing anybody's ever built me."], ["Moe", "I did the B."]])
	else: await g.talk([["Augie", "We WON! And you had the big wall!"], ["Norb", "I felt very safe, the whole time I was losing."], ["Posy", "You can keep it. It's got your name on it."], ["Norb", "How long does it last?"], ["Posy", "Till it's warm."], ["Norb", "...I've had worse deals than that."], ["Moe", "I did the B."]])
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 14, "All the quarters the kids wouldn't take. Mrs. Hendershot said somebody had better have them.")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_sh_"): return false
	var c := Color("e8eefa")
	match kind:
		"sd_sh_wall":
			var mine := int(o.get("n", 0)) == 1
			var tall := 1.0 if mine else 0.72
			m.size = Vector3(3.2, tall, 0.6)
			m.soft(Vector3(0, tall * 0.45, 0), Vector3(3.2, tall * 0.9, 0.56), 0.12, c, 6)
			for i in 7: m.soft(Vector3(-1.38 + i * 0.46, tall * 0.9 + 0.08, 0), Vector3(0.3, 0.26, 0.42), 0.06, c, 6) # teeth along the top, out of a pie box
			for i in 5: m.box(Vector3(-1.2 + i * 0.6, 0.16 + (i % 2) * 0.26, 0.285), Vector3(0.38, 0.1, 0.03), Color("e8b0b8") if i % 2 else Color("f4f0e6"))
			for i in 8: m.ball(Vector3(-1.6 + i * 0.45, 0.02, 0.28 + (i % 3) * 0.05), Vector3(0.3, 0.13, 0.2), c, 6, 0, 5, 8)
			if mine:
				m.box(Vector3(0, tall * 0.62, 0.31), Vector3(1.3, 0.42, 0.03), Color("a8794a"), 1)
				m.say(Vector3(-0.14, tall * 0.62, 0.33), Vector3.ZERO, "NOR", 0.36, Color("2a2a34"), "hand").say(Vector3(0.42, tall * 0.6, 0.33), Vector3(0, 0, -14), "B", 0.44, Color("c83a2a"), "hand")
			else: m.bar(Vector3(1.3, tall, -0.1), Vector3(1.3, tall + 1.0, -0.1), 0.02, Color("7a5a3a"))
		"sd_sh_sled":
			m.size = Vector3(0.6, 0.5, 1.2)
			for x: float in [-0.24, 0.24]: m.bar(Vector3(x, 0.05, -0.6), Vector3(x, 0.05, 0.55), 0.022, Color("b83a30")).bar(Vector3(x, 0.05, 0.55), Vector3(x, 0.24, 0.72), 0.022, Color("b83a30"))
			for i in 4: m.box(Vector3(-0.21 + i * 0.14, 0.18, 0), Vector3(0.11, 0.03, 1.15), Color("c89a5a"), 1)
			m.ball(Vector3(0, 0.28, -0.05), Vector3(0.34, 0.26, 0.5), c, 6).ball(Vector3(0.08, 0.38, 0.15), Vector3(0.24, 0.2, 0.28), c, 6)
			m.bar(Vector3(0, 0.22, 0.7), Vector3(0.1, 0.06, 1.3), 0.01, Color("e8d8b0"))
		"sd_sh_shovel": # stuck upright in what he's dug so far
			m.size = Vector3(0.5, 1.2, 0.5)
			m.ball(Vector3(0, 0.05, 0), Vector3(0.42, 0.26, 0.36), c, 6).ball(Vector3(0.24, 0.02, 0.1), Vector3(0.26, 0.16, 0.24), c, 6)
			m.box(Vector3(0, 0.32, 0), Vector3(0.36, 0.34, 0.04), Color("b83a30"))
			m.bar(Vector3(0, 0.45, 0), Vector3(0, 1.1, -0.08), 0.022, Color("c89a5a")).bar(Vector3(-0.1, 1.12, -0.08), Vector3(0.1, 1.12, -0.08), 0.022, Color("2a2a34"))
		_: return false
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the shovels, " + t)
	var s := g.story
	var was := [Seasons.hold, BigDay.force]
	G.extra.erase("sides")
	Seasons.hold = 3.5
	BigDay.force = "snow"
	Sides.put(SIDE.id, Sides.WAITING)
	await g.go("pudding", "porch")
	Sides.nip(g, Vector3(22, 0, 36.5))
	if not g.place.folk.has(KIDS.Augie): return bad.call("nobody's shoveling")
	await s.use("@" + KIDS.Augie)
	if not Sides.on(SIDE.id): bad.call("he can't ask them")
	for who: String in ["Mrs. Hendershot", "Wanda", "Regular Steve"]:
		if chat(s, who).size() != 1: bad.call("%s has nothing to say" % who)
		else: await chat(s, who)[0][1].call()
	Sides.nip(g, Vector3(30, 0, 43))
	Sides.nip(g, Vector3(50.8, 0, 53.4))
	if not g.place.things.has("sd_fo_0") or not g.place.folk.has(KIDS.Moe): return bad.call("there aren't any walls")
	for i in 2:
		g.norb.position = g.place.nearest_free(g.place.things["sd_fo_%d" % i].at + Vector3(0.7, 0, 0))
		if g.norb.position.distance_to(g.place.things["sd_fo_%d" % i].at) > 1.7: bad.call("he can't get up to them")
	await s.use("sd_fo_0")
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over: %s" % sub())
	await g.talk(ASK["Ms. Quill"])
	Seasons.hold = 1.5
	BigDay.force = ""
	Sides.put(SIDE.id, Sides.ON)
	if "WINTER" not in note().hint or wants("@Wanda"): bad.call("he's sent for snow in July")
	Seasons.hold = was[0]
	BigDay.force = was[1]
	Sides.nip(g, Vector3(12, 0, 36.5))
	if g.place.things.has("sd_fo_0") and not Seasons.white(g.place): bad.call("the walls haven't melted")
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")

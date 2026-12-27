class_name SdToaster
extends RefCounted
## Robbed Backwards. There's more in Circuit Barn every morning than there was the night before. Kiran's got a night man he's never met, and if he
## asks, head office will come and count. So nobody can know that anybody's looking (sneak_in.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_toaster"): asked, saw {thing: 1}, fails, tried (how many wrong ideas he's had), again.

const SIDE := {"id": "sd_toaster", "n": 4.55, "title": "Robbed Backwards", "sticker": "locked",
	"lead": "Somebody breaks into Circuit Barn every night and LEAVES things. It's up to twenty six toasters. That's not a crime yet. It's a build-up.",
	"truth": "They told him to watch the TVs. Three of them didn't work. He's very thorough."}
const BOY := "Kiran"
const MAN := "Man With Too Many Radios"
const SNEAK := {"side": "sd_toaster", "door": "barndoor", "room": Rect2(103, 25, 12, 10), "who": "Man With Too Many Radios", "from": 21.0, "till": 7.0, "speed": 1.35, "reach": 4.8,
	"points": [Vector3(111.8, 0, 26.6), Vector3(108.8, 0, 27.0), Vector3(103.8, 0, 27.2), Vector3(107.8, 0, 30.4), Vector3(108.4, 0, 33.4), Vector3(113.6, 0, 31.4)],
	"screens": [Rect2(104.0, 28.7, 2.4, 0.7), Rect2(104.0, 31.5, 2.4, 0.7)],
	"closet": [103.75, 33.6, 90], "boards": [[109.4, 32.0, 0], [107.4, 28.4, 90]], "out": Vector3(108.5, 0, 36.6),
	"mutter": ["There you are. It was only ever the fuse.", "Who'd throw YOU out? You've got both slots.", "All quiet. ...Not you. You're allowed to hum.", "Twenty seven. Don't tell the others.", "It says \"DEAD\" on you. It said that on me, at the plant.", "Easy. Easy. That's just your old plug coming off."],
	"asks": [
		["Hold it there! What's that behind your back?", ["\"It's broken.\"", "...Is it? Leave it on the bench, friend. I never saw you."], ["\"Nothing.\"", "Then you've come to take something. It's one or the other."], ["\"It's my other hand.\"", "Then you can use it to open the door."]],
		["You're not from head office?", ["\"Do I LOOK like I'm from head office?\"", "...No. No, you've got gravy on you. Carry on."], ["\"Yes.\"", "In sandals? Out you go, friend."], ["\"Who's asking?\"", "The man with the flashlight. It's in the job."]],
		["You again. What's it about THIS time?", ["\"I heard a hum.\"", "That's a sixty cycle! You can HEAR that? ...Go on. Two minutes. Listen."], ["\"I left something.\"", "Everybody leaves something here. That's how we've got twenty six."], ["\"The door was open.\"", "It wasn't. I check it every hour. I've got nothing else to check."]]],
	"back": ["I've got to walk you out. It's the only thing on the list that I haven't done tonight.", "Watch the step. I fixed that, too.", "Out you go. Come back at nine and BUY something."],
	"home": "Kiran", "why": "He was in with the toasters, Barb. The night man says he was no trouble. He says he hummed."}
const LOOKS := {
	"sd_to_box": ["The box by the workbench", "\"RETURNS. DEAD. DO NOT SELL.\" It's empty. There's a chalk line on the side for every one that's gone. It's a very neat escape.", "The box that says DEAD is empty. Whatever was in it has gotten up."],
	"sd_to_tag": ["A row of toasters", "They've got tags on. \"DIED MARCH 3. BETTER NOW.\" \"ONLY EVER BURNED ONE SIDE. SO DO I.\" Somebody's written to them.", "There are tags on the toasters. \"DIED MARCH 3. BETTER NOW.\""],
	"sd_to_log": ["The night log", "\"9:00, all quiet. 9:40, toaster. 10:15, all quiet, except the toaster. Midnight, soup.\" It's signed. He's dotted the I with a bolt.", "The night log. \"9:40, toaster.\" He writes it all down. Nobody's ever read it. There's a page that just says \"HELLO?\""]}
const IDEAS := [
	["\"He's smuggling toasters in.\"", [[BOY, "From where, man?"], ["Norb", "...There's a toaster belt. In Ohio."], [BOY, "And they come here to be free?"], ["Norb", "I'll look at my notes again."]]],
	["\"He's mending what came back dead.\"", []],
	["\"They're breeding.\"", [[BOY, "The toasters."], ["Norb", "It's warm. It's dark. They've got two slots."], [BOY, "Dude, please don't finish that."], ["Norb", "I'll look at my notes again."]]]]
const FACTS := ["Every toaster has a number on the dial. Nobody knows what it's a number of. I wrote to them. They sent me a toaster.", ["night", "A night watchman's paid for nothing to happen. It's the only job where you can do it perfectly and have nobody notice."]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func saw() -> Dictionary:
	if not sub().get("saw") is Dictionary: sub()["saw"] = {}
	return sub()["saw"]
static func can(p: Place) -> bool: return p.key == "pudding" and G.chapter >= 5 and p.things.has("barndoor") and p.folk.has(BOY)
static func sneaky() -> bool: return has("asked") and saw().size() < LOOKS.size()


static func note() -> Dictionary:
	if not has("asked"): return {"hint": "Ask Kiran about the toasters. He's at Circuit Barn, on Maple Street, till nine.", "at": "@" + BOY}
	if not sneaky(): return {"hint": "That's everything. Kiran's in from nine in the morning, at Circuit Barn on Maple Street. He isn't going to like it. Or he is.", "at": "@" + BOY}
	if G.hour >= 9.0 and G.hour < 21.0: return {"hint": "The night man comes on when Kiran's gone home, and he's gone before Kiran's back. So it's got to be after nine at night. And he can't know I'm there, or head office comes to count.", "at": "barndoor"}
	return {"hint": "He's in there now. I want a look at three things: that box by the workbench, the toasters, and whatever he's been writing in, on the counter.%s" % ("" if "barnkey" in G.items else " The spare key's out back, by the dish."),
		"at": LOOKS.keys().filter(func(k: String) -> bool: return not saw().has(k))[0] if SneakIn.is_in(Game.me) else "barndoor"}


static func got() -> Array:
	var l: Array = ["Nineteen toasters on Friday, and twenty six by Tuesday. Nobody's bought any. Nobody's DELIVERED any."]
	if has("asked"): l.append("There's a night man. Kiran's never seen him. There's just a mug in the morning, and it's been washed.")
	for k: String in LOOKS: if saw().has(k): l.append(LOOKS[k][2])
	if Sides.at(SIDE.id) == Sides.DONE: l.append("He used to mend things at the plant. Then the plant got a machine for it.")
	return l


static func wants(id: String) -> bool:
	if Sides.at(SIDE.id) == Sides.WAITING: return id == "sd_to_sign"
	return Sides.on(SIDE.id) and (id == "@" + BOY and not sneaky() or LOOKS.has(id) and not saw().has(id) and has("asked"))


static func verb(id: String) -> String: return {"sd_to_sign": "Read the sign", "sd_to_log": "Read it"}.get(id, "Have a look" if LOOKS.has(id) else "")


const AT := {"sd_to_box": [113.7, 26.9, 0], "sd_to_tag": [106.7, 34.3, 180], "sd_to_log": [110.2, 30.2, 0]}

static func people(p: Place) -> void:
	if p.key != "pudding": return
	var how := Sides.at(SIDE.id)
	if how == Sides.WAITING and not p.things.has("sd_to_sign"): p.put("sd_to_sign", 106.9, 36.1, 0, {}, {"id": "sd_to_sign", "name": "A handwritten sign", "reach": 1.4, "free": true})
	elif how == Sides.DONE and p.things.has("sd_to_sign") and not p.seen(p.things.sd_to_sign.at): p.remove("sd_to_sign")
	var want: bool = how == Sides.ON and has("asked")
	for id: String in AT:
		if want and not p.things.has(id): p.put(id, AT[id][0], AT[id][1], AT[id][2], {}, {"id": id, "name": LOOKS[id][0], "reach": 1.3, "free": true})
		elif not want and p.things.has(id) and (Game.me.norb == null or not p.seen(p.things[id].at)): p.remove(id)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_to_sign":
		if Sides.at(SIDE.id) != Sides.WAITING:
			g.bark(Fresh.of(["\"PLEASE TAKE A TOASTER.\" Nobody has. You'd want to know why.", "He's crossed out \"two\". That's not a sale. That's a man in trouble."]))
			return true
		await g.talk([["Norb", "\"TOASTERS, HALF OFF.\" That's crossed out. \"TOASTERS, TWO FOR ONE.\" That's crossed out."], ["Norb", "\"PLEASE TAKE A TOASTER.\""], ["Norb", "Nobody says \"please\" about a toaster. Not unless there's something wrong with it. Or something wrong with ALL of them."]])
		Sides.begin(g, SIDE.id)
		return true
	if not LOOKS.has(id): return false
	if saw().has(id) or not Sides.on(SIDE.id):
		g.bark("I've written that down. I've written it down twice.")
		return true
	if not SneakIn.tonight(SIDE.id):
		g.bark(Fresh.of(["Not with the lights on. The night man's the one who knows, and he only comes on at nine.", "It's daytime. In the daytime it's only a store."]))
		return true
	saw()[id] = 1
	Sound.play("paper", -14.0)
	g.bark(LOOKS[id][1])
	if sneaky(): Sides.found(g, SIDE.id, "%d of 3." % saw().size())
	else: Sides.found(g, SIDE.id, "That's all of it. Now out, before he offers me one.")
	return true


static func first(s: Story, id: String) -> bool:
	if id != "@" + BOY or SneakIn.is_in(s.g): return false
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		if has("again") or G.seconds < float(sub().get("at", 0.0)) + 240.0: return false
		sub()["again"] = true
		await g.talk([[BOY, "I leave the dead stuff by the bench now. With a sandwich."], ["Norb", "And?"], [BOY, "This morning there was half a sandwich. With a tag on it."], ["Norb", "What did it say?"], [BOY, "\"BETTER NOW.\""]])
		return true
	if not has("asked"):
		await g.talk([[BOY, "Dude. I've been robbed. Backwards."], ["Norb", "Slowly. From the end."], [BOY, "I had nineteen toasters on Friday. It's twenty six now. There's a blender I've never met."], ["Norb", "That's how it starts. First they give you toasters."],
			[BOY, "Head office hired a night man, back in the fall. I've never seen him, man. I go home, he comes in. All there is in the morning is a mug. It's been washed."], ["Norb", "So ask him."],
			[BOY, "I can't. If I ask him, it's a form. If it's a form, head office comes and counts. And then they find the hammock."], ["Norb", "...What hammock?"], [BOY, "Exactly."],
			[BOY, "I stayed late once, to catch him. He stood across the street till I'd gone. In the RAIN, man."], ["Norb", "So he mustn't see anybody. I'm nearly nobody."], [BOY, "Spare key's out back, by the dish. You didn't get it from me. I'm asleep in a chair."]])
		sub()["asked"] = true
		people(g.place)
		Sides.found(g, SIDE.id, "He comes on when Kiran goes home, at nine. He can't know I'm looking.")
		return true
	if sneaky(): return false
	await _tell(s)
	return true


static func _tell(s: Story) -> void:
	var g := s.g
	await g.talk([[BOY, "So who is it? Is it a gang? Is it a really NICE gang?"]])
	while true:
		s.right = 1
		var i := await g.ask(IDEAS.map(func(q: Array) -> String: return q[0]))
		s.right = -1
		if i == 1: break
		sub()["tried"] = int(sub().get("tried", 0)) + 1
		await g.talk(IDEAS[i][1])
	await g.talk([["Norb", "It's your own returns. He takes them out of the box that says DEAD, and he fixes them, and he puts them back on the shelf."], [BOY, "All of them?"], ["Norb", "He writes them little notes."], [BOY, "Dude, he's the night watchman. That's not even his job."],
		["Norb", "What did they hire him to do? In their own words."], [BOY, "It's on the form, man. Hang on. \"Watch the TVs.\""], ["Norb", "Three of them didn't work."], [BOY, "..."], [BOY, "He fixed them so he could WATCH them?"], ["Norb", "He's very thorough."]])
	sub()["at"] = G.seconds
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 16, "From Kiran. He tried to pay me in toasters. I held out for one.")


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"sd_to_sign":
			m.size = Vector3(0.7, 1.4, 0.2)
			m.box(Vector3(0, 0.55, -0.03), Vector3(0.07, 1.1, 0.06), Color("8a6a48")).box(Vector3(0, 1.02, 0), Vector3(0.96, 0.74, 0.04), Color("d8b888"))
			m.say(Vector3(0, 1.25, 0.024), Vector3.ZERO, "TOASTERS HALF OFF", 0.075, Color("8a6a5a")).box(Vector3(0, 1.25, 0.028), Vector3(0.8, 0.012, 0.004), Color("a83a30"))
			m.say(Vector3(0, 1.12, 0.024), Vector3.ZERO, "2 FOR 1", 0.075, Color("8a6a5a")).box(Vector3(0, 1.12, 0.028), Vector3(0.36, 0.012, 0.004), Color("a83a30"))
			m.say(Vector3(0, 0.88, 0.024), Vector3.ZERO, "PLEASE TAKE\nA TOASTER", 0.11, Color("2a2a2a"))
		"sd_to_box":
			m.size = Vector3(0.9, 0.7, 0.7)
			var c := Color("b08a5a")
			m.box(Vector3(0, 0.03, 0), Vector3(0.9, 0.06, 0.7), c.darkened(0.3))
			for x: float in [-0.43, 0.43]: m.box(Vector3(x, 0.32, 0), Vector3(0.04, 0.6, 0.7), c)
			for z: float in [-0.33, 0.33]: m.box(Vector3(0, 0.32, z), Vector3(0.9, 0.6, 0.04), c)
			m.say(Vector3(0, 0.42, 0.355), Vector3.ZERO, "DEAD", 0.2, Color("7a2a20"))
			for i in 9: m.box(Vector3(-0.32 + i * 0.075, 0.16, 0.355), Vector3(0.014, 0.12, 0.004), Color("fff8e8"))
		"sd_to_tag":
			m.size = Vector3(1.9, 1.1, 0.5)
			m.box(Vector3(0, 0.4, 0), Vector3(1.9, 0.06, 0.5), Color("7a5a40"), 1).box(Vector3(0, 0.86, 0), Vector3(1.9, 0.06, 0.5), Color("7a5a40"), 1)
			for x: float in [-0.92, 0.92]: m.box(Vector3(x, 0.45, 0), Vector3(0.06, 0.9, 0.48), Color("5a4030"))
			var cols := ["d8dce0", "e06a4a", "8ac0a8", "e8c860", "c8ccd4", "7aa0d0", "e8e0d0", "d08aa0"]
			for i in 8:
				var at := Vector3(-0.66 + (i % 4) * 0.44, 0.55 + (0.46 if i > 3 else 0.0), 0.02)
				m.box(at, Vector3(0.32, 0.22, 0.22), Color(cols[i])).box(at + Vector3(0, 0.112, 0.045), Vector3(0.24, 0.006, 0.035), Color("2a2a2a")).box(at + Vector3(0, 0.112, -0.045), Vector3(0.24, 0.006, 0.035), Color("2a2a2a"))
				m.box(at + Vector3(0.09, -0.04, 0.118), Vector3(0.1, 0.13, 0.006), Color("fff4d8")).box(at + Vector3(0.09, -0.03, 0.123), Vector3(0.07, 0.012, 0.004), Color("5a5a6a"))
		"sd_to_log":
			m.size = Vector3.ZERO
			m.box(Vector3(0, 0.4, 0), Vector3(0.44, 0.8, 0.3), Color("4a5a6a")).box(Vector3(0, 0.82, 0.02), Vector3(0.42, 0.04, 0.3), Color("2a4a3a")).box(Vector3(0, 0.845, 0.02), Vector3(0.38, 0.02, 0.26), Color("f4ecd8"))
			m.cyl(Vector3(0.3, 0.8, -0.02), 0.06, 0.055, 0.13, Color("e8e4dc"), 0, 0, 10)
		_: return false
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: robbed backwards, " + t)
	var s := g.story
	var had: Variant = G.extra.get("sides")
	var level := Settings.level
	var follow := G.follow
	Settings.level = 1
	G.extra.erase("sides")
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	var p := g.place
	if not can(p): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	G.follow = SIDE.id
	people(p)
	if p.path(g.norb.position, p.nearest_free(p.things.sd_to_sign.at)).is_empty(): bad.call("he can't get to the sign")
	await s.use("sd_to_sign")
	await s.use("@" + BOY)
	if not has("asked"): return bad.call("Kiran hasn't said")
	if SneakIn._due() != null: bad.call("he's in there by day")
	g.set_hour(22.5, true)
	AfterHours.settle(g)
	var why: String = await SneakIn.check(g, load("res://extras/sd_toaster.gd"), LOOKS.keys())
	if why != "": bad.call(why)
	for id: String in LOOKS:
		if note().get("at", "") != id: bad.call("the arrow isn't on " + id)
		await s.use(id)
	g.norb.position = p.nearest_free(SNEAK.out)
	SneakIn._next = 0.0
	SneakIn.tick(g, 0.3)
	if not g.guards.is_empty() or p.folk.has(MAN): bad.call("he's still in there")
	g.set_hour(10.0, true)
	AfterHours.settle(g)
	await s.use("@" + BOY)
	if Sides.at(SIDE.id) != Sides.DONE or got().size() != 6 or g.busy != 0: bad.call("it doesn't end")
	print("SNEAK toaster ok")
	Settings.level = level
	G.follow = follow
	if had == null: G.extra.erase("sides")
	else: G.extra["sides"] = had

class_name SdGutter
extends RefCounted
## The Worst Bowler In Town. One Peterson's brother goes out at midnight, and he comes home smelling of shoes. The lanes are shut by then, and
## somebody's in there in the dark, bowling, and never hitting a thing (sneak_in.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_gutter"): asked, saw {thing: 1}, seen (he's watched him do it), fails, tried, again.

const SIDE := {"id": "sd_gutter", "n": 7.2, "title": "The Worst Bowler In Town", "sticker": "eye",
	"lead": "One Peterson says the other one goes out at midnight, and comes home smelling of shoes. Not HIS shoes. Everybody's.",
	"truth": "He was practicing how to lose to his brother. So was his brother. Nobody's tried to win on that lane for a year."}
const ONE := "One Peterson"
const OTHER := "The Other Peterson"
const STAND := Vector3(65.2, 0, 64.6)
const SNEAK := {"side": "sd_gutter", "door": "lanesdoor", "room": Rect2(60, 49, 15, 14), "who": "The Other Peterson", "from": 0.0, "till": 4.5, "speed": 1.4, "reach": 5.2, "ajar": true,
	"points": [Vector3(68.6, 0, 59.3), Vector3(72.4, 0, 57.0), Vector3(68.6, 0, 59.3), Vector3(65.0, 0, 59.6), Vector3(62.8, 0, 59.4), Vector3(66.6, 0, 61.4)],
	"screens": [Rect2(72.5, 60.3, 0.7, 2.2)],
	"closet": [74.45, 59.2, 270], "boards": [[69.8, 61.2, 0], [64.0, 61.2, 90]], "out": Vector3(68.5, 0, 64.6),
	"mutter": ["An inch. It's got to look like an accident.", "Too far left. Nobody'd believe that.", "\"Oh, bad luck.\" ...No. \"Oh! Bad LUCK!\" That's better.", "He sighs through his nose when he's winning. I could listen to that all night.", "Not the pins. ANYTHING but the pins.", "Ninety three. I need a ninety three."],
	"asks": [
		["Who's that? ...Peterson?", ["\"No.\"", "Good. If he asks, I was in bed."], ["\"Yes.\"", "Then what's my name?"], ["\"Which one?\"", "That's what I was going to ask you. We're shut."]],
		["You didn't see that ball.", ["\"What ball?\"", "...You're a good man. I've got to go and get it out of the ceiling."], ["\"It went in the gutter.\"", "Which side? No. Don't tell me. Out."], ["\"I saw ALL of it.\"", "Then you've seen enough."]],
		["Are you here about the shoes?", ["\"They're nice shoes.\"", "They're a nine. I'm a ten. Don't tell him."], ["\"I'm here about the bowling.\"", "Nobody's bowling. That's thunder."], ["\"What shoes?\"", "The one that's holding the door. After you."]]],
	"back": ["Mind the shoe.", "I'm not here, and you're not here. You go first.", "It's four dollars a game in the daytime. You could WATCH, in the daytime."],
	"why": "He was in the bowling alley, Barb. I know. I said, \"You mean BARB was?\""}
const LOOKS := {
	"sd_gb_sheet": ["A score sheet", "\"0. 0. 0. 0. 0.\" They've got circles around them. And next to one of them, very small: \"TOO OBVIOUS.\"", "A whole page of zeros. One of them says \"TOO OBVIOUS\"."],
	"sd_gb_chalk": ["A chalk mark on the floor", "It's an arrow. It isn't pointing at the pins. It's pointing exactly one inch to the left of them. He's MEASURED it.", "A chalk arrow, aimed one inch to the left of the pins. Somebody's measured."],
	"sd_gb_book": ["A little notebook", "\"THURSDAYS. HIM 94, ME 93. HIM 71, ME 70. HIM 112, ME 111.\" It's every Thursday for a year. It's always one.", "A year of Thursdays. His brother's always won, and it's always been by one."]}
const IDEAS := [
	["\"He's in trouble.\"", [[ONE, "Is it money?"], ["Norb", "It's gutters."], [ONE, "He owes money to a gutter?"], ["Norb", "I'll say it another way."]]],
	["\"He's practicing. To miss.\"", []],
	["\"He's a terrible bowler.\"", [[ONE, "I know. I've seen him. I see him every Thursday."], ["Norb", "He's been seeing you, too. That's sort of the point."], [ONE, "What?"], ["Norb", "I'll say it another way."]]]]
const FACTS := ["The hardest shot in bowling is the seven ten split. The second hardest is getting your own shoes back.", ["night", "Bowling balls get heavier at night. They don't. But you're picking them up in the DARK, so you'd believe me."]]

static var _look := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func saw() -> Dictionary:
	if not sub().get("saw") is Dictionary: sub()["saw"] = {}
	return sub()["saw"]
static func can(p: Place) -> bool: return p.key == "pudding" and G.chapter >= 8 and p.things.has("lanesdoor")
static func sneaky() -> bool: return has("asked") and not has("seen")


static func note() -> Dictionary:
	if not has("asked"): return {"hint": "One Peterson's outside Pudding Lanes, on Gravy Boulevard, from about noon till midnight. It's definitely that one.", "at": "@" + ONE}
	if has("seen"): return {"hint": "He's got to be told. One Peterson, outside Pudding Lanes, on Gravy Boulevard, from noon till midnight. He'll be pretending to read the hours.", "at": "@" + ONE}
	if G.hour >= 4.5: return {"hint": "Pudding Lanes shuts at midnight, and that's when he goes in. He won't do it with the lights on. I've got to be there after midnight, on Gravy Boulevard.", "at": "lanesdoor"}
	return {"hint": "He's in there, in the dark. The door's propped open with a shoe. There's a score sheet, there's a mark on the floor, and there's something over by the balls.",
		"at": LOOKS.keys().filter(func(k: String) -> bool: return not saw().has(k))[0] if SneakIn.is_in(Game.me) and saw().size() < LOOKS.size() else "lanesdoor"}


static func got() -> Array:
	var l: Array = ["One Peterson isn't worried about his brother. He's made a list of eleven things he isn't worried about."]
	for k: String in LOOKS: if saw().has(k): l.append(LOOKS[k][2])
	if has("seen"): l.append("He knocked down all ten, by accident. He said, \"Oh, no.\"")
	if Sides.at(SIDE.id) == Sides.DONE: l.append("Thursday's score was three to two.")
	return l


static func wants(id: String) -> bool: return Sides.at(SIDE.id) in [Sides.WAITING, Sides.ON] and (id == "@" + ONE and not sneaky() or LOOKS.has(id) and Sides.on(SIDE.id) and not saw().has(id))


static func verb(id: String) -> String: return "Have a look" if LOOKS.has(id) else ""


const AT := {"sd_gb_sheet": [64.2, 60.9, 0], "sd_gb_chalk": [67.6, 58.9, 0], "sd_gb_book": [73.9, 54.0, 270], "sd_gb_shoe": [68.05, 63.35, 20]}

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	var how := Sides.at(SIDE.id)
	var here: bool = how in [Sides.WAITING, Sides.ON] and not sneaky() and G.hour >= 11.5
	var w: Person = p.folk.get(ONE)
	var mine: bool = w != null and w.has_meta("sd_gutter")
	if here and w != null and not mine and (Game.me.norb == null or not p.seen(w.position)): # he was somewhere else in town, and he can't be in both
		p.drop(ONE)
		w = null
	if here and w == null:
		var at := p.nearest_free(STAND)
		w = p.person(ONE, at.x, at.z, 20)
		for m: String in ["sd_gutter", "stays", "cast"]: w.set_meta(m, true)
	elif not here and mine and (Game.me.norb == null or not p.seen(w.position)): p.drop(ONE)
	var want: bool = how == Sides.ON and has("asked") and not has("seen") and WeeHours.between(SNEAK.from, SNEAK.till)
	for id: String in AT:
		if want and not p.things.has(id): p.put(id, AT[id][0], AT[id][1], AT[id][2], {}, {"id": id, "name": LOOKS[id][0] if LOOKS.has(id) else "A bowling shoe", "look": "" if LOOKS.has(id) else "It's holding the door. It's a nine, and it's a rental. He'll never see that deposit again.", "reach": 1.3 if LOOKS.has(id) else 0.8, "free": true})
		elif not want and p.things.has(id) and not SneakIn.is_in(Game.me) and (Game.me.norb == null or not p.seen(p.things[id].at)): p.remove(id)


static func tick(g: Game, dt: float) -> void:
	_look -= dt
	if _look > 0.0 or g.place == null or g.place.key != "pudding" or g.norb == null or Sides.at(SIDE.id) not in [Sides.WAITING, Sides.ON]: return
	_look = 1.5
	if g.place.folk.has(ONE) and g.place.folk[ONE].has_meta("sd_gutter") or g.norb.position.distance_to(STAND) > 16.0 or sneaky(): people(g.place)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + ONE and g.place.folk.has(ONE) and g.place.folk[ONE].has_meta("sd_gutter"):
		if not has("asked"): await _ask(g)
		elif has("seen") and Sides.on(SIDE.id): await _tell(s)
		else: await g.talk([[ONE, "It's midnight he goes. I'd come with you. But he knows my cough."]])
		return true
	if not LOOKS.has(id): return false
	if saw().has(id):
		g.bark("I've got that one. I've got it in writing.")
		return true
	if not SneakIn.tonight(SIDE.id):
		g.bark(Fresh.of(["Not yet. It only means something with the lights off, and HIM in here.", "He'll be in after midnight. I want to see it the way he leaves it."]))
		return true
	saw()[id] = 1
	Sound.play("paper", -14.0)
	g.bark(LOOKS[id][1])
	Sides.found(g, SIDE.id, "%d of 3." % saw().size())
	if saw().size() >= LOOKS.size():
		for i in 60: # he gets to read it first
			if g.norb.talking <= 0.0: break
			await g.wait(0.1)
		await _bowls(g)
	return true


static func first(s: Story, id: String) -> bool:
	if Sides.at(SIDE.id) != Sides.DONE or id not in ["@" + ONE, "@" + OTHER] or _again().has(id) or G.seconds < float(sub().get("at", 0.0)) + 200.0: return false
	_again()[id] = 1
	if id == "@" + ONE: await s.g.talk([["Norb", "How was Thursday?"], [ONE, "Three to two."], ["Norb", "Who won?"], [ONE, "Nobody liked to ask."]])
	else: await s.g.talk([[OTHER, "My brother's gotten a lot worse, lately."], ["Norb", "Has he."], [OTHER, "It's murder. I can hardly keep up."]])
	return true


static func _again() -> Dictionary:
	if not sub().get("again") is Dictionary: sub()["again"] = {}
	return sub()["again"]


# ================================================================ what happens

static func _ask(g: Game) -> void:
	await g.talk([[ONE, "My brother goes out at midnight."], ["Norb", "Every night?"], [ONE, "He comes home smelling of shoes."], ["Norb", "What KIND of shoes?"], [ONE, "Other people's."],
		[ONE, "I asked him. He said he'd been in bed. I was in the next bed."], ["Norb", "And you're worried."], [ONE, "I'm not worried. I've made a list of eleven things I'm not worried about."],
		["Norb", "Did you follow him?"], [ONE, "He heard me coming. I've got his walk."], ["Norb", "..."], ["Norb", "I'm sandals. He'll never see it coming."],
		[ONE, "He goes in here. After it's shut. If you find out what it is, don't tell him I asked. We don't ask. We find out."]])
	sub()["asked"] = true
	Sides.begin(g, SIDE.id)
	people(g.place)


## The pins on the middle lane, all lying down, or all standing up again.
static func _down(p: Place, flat: bool) -> void:
	for n: Node in p._still.get_children():
		if n.is_queued_for_deletion() or n.get_meta("kind", "") != "pins" or (n as Node3D).position.distance_to(Vector3(67.6, 0, 50.0)) > 0.3: continue
		n.queue_free()
		p.put("pins", 67.6, 50.0, 0, {"t": "12", "c": "3a5a7a", "down": flat}, {"free": true})
		return


## He's got all three, and he only has to look up.
static func _bowls(g: Game) -> void:
	var p := g.place
	if not SneakIn.is_in(g) or not p.folk.has(OTHER): # he picked it up on his way out of there
		saw().erase(saw().keys()[-1])
		return
	g.lock()
	g.ui.quiet()
	Racket.hush(g)
	for q: Dictionary in g.guards:
		q.path = PackedVector3Array()
		q.wait = 3.0
	var him: Person = p.folk[OTHER]
	await g.ui.fade(1.0, 0.35)
	SneakIn._stop(g)
	him.position = Vector3(67.6, 0, 59.6)
	him.turn(PI, true)
	g.norb.position = p.nearest_free(Vector3(63.4, 0, 60.4))
	g.face(g.norb, him)
	g.cam(Vector3(66.2, 0.6, 57.6), 9.5)
	await g.ui.fade(0.0, 0.4)
	await g.talk([[OTHER, "One inch. Nice and easy. \"Oh, bad luck, Peterson.\""]])
	g.hush()
	Sound.play("roll", -6.0)
	var ball := p.put("sd_gb_ball", 67.6, 58.4, 0, {}, {"free": true})
	var t := ball.create_tween()
	t.tween_property(ball, "position", Vector3(67.6, 0, 50.6), 1.5)
	await g.wait(1.5)
	Sound.play("pin")
	ball.queue_free()
	_down(p, true)
	var last := p.put("sd_gb_pin", 67.9, 50.9, 90, {}, {"free": true}) # and that one's still going
	var u := last.create_tween().set_parallel()
	u.tween_property(last, "position", Vector3(69.0, 0, 53.4), 3.4).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	u.tween_property(last, "rotation:y", 9.0, 3.4).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	await g.wait(0.9)
	await g.talk([["...", "(All ten. They're still rolling.)"], [OTHER, "...Oh, no."], ["Norb", "(...)"], [OTHER, "Not on a Wednesday. I've got to do it all again."]])
	sub()["seen"] = true
	await g.ui.fade(1.0, 0.4)
	last.queue_free()
	_down(p, false)
	g.hush()
	g.cam_back()
	g.norb.position = p.nearest_free(SNEAK.out)
	p.enter(g.norb.position)
	g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)
	await g.ui.fade(0.0, 0.4)
	g.loose()
	Sides.found(g, SIDE.id, "He's not bad at it. He's WONDERFUL at it. Somebody's got to tell his brother.")


static func _tell(s: Story) -> void:
	var g := s.g
	await g.talk([[ONE, "Well? Is it a woman? Is it a dog?"]])
	while true:
		s.right = 1
		var i := await g.ask(IDEAS.map(func(q: Array) -> String: return q[0]))
		s.right = -1
		if i == 1: break
		sub()["tried"] = int(sub().get("tried", 0)) + 1
		await g.talk(IDEAS[i][1])
	await g.talk([[ONE, "You don't practice missing. You just miss."], ["Norb", "He could beat you with his eyes shut. He loses to you by one, every Thursday. It takes him all week."],
		[ONE, "..."], [ONE, "Oh, no."], ["Norb", "That's what HE said."], [ONE, "I've been trying to lose to him since the spring. I couldn't work out how he kept getting under me. I threw one backward."],
		["Norb", "What for?"], [ONE, "He goes quiet when he wins. It's a nice quiet."], ["Norb", "..."], ["Norb", "So what are you going to say to him?"], [ONE, "Nothing. We don't say. It's Thursday tomorrow."], [ONE, "I've got to go and practice."]])
	sub()["at"] = G.seconds
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 18, "From One Peterson. He said the other one would only have paid seventeen.")


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_gb_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_gb_sheet":
			m.size = Vector3(0.7, 0.8, 0.5)
			m.box(Vector3(0, 0.38, 0), Vector3(0.1, 0.76, 0.1), Color("5a5a62")).at(Vector3(0, 0.78, 0), Vector3(18, 0, 0)).box(Vector3.ZERO, Vector3(0.7, 0.04, 0.5), Color("6a4a8a")).box(Vector3(0, 0.025, 0), Vector3(0.56, 0.01, 0.4), Color("fbf4e0"))
			m.say(Vector3(0, 0.033, 0.0), Vector3(-90, 0, 0), "0 0 0 0\n0 0 0 0", 0.13, Color("a83a30")).at()
		"sd_gb_chalk":
			m.at(Vector3(0, 0.014, 0), Vector3(0, 7, 0)).box(Vector3(0, 0, 0), Vector3(0.05, 0.01, 0.9), Color("f4f4ea"), 0, 0.4)
			m.box(Vector3(-0.09, 0, -0.36), Vector3(0.24, 0.01, 0.05), Color("f4f4ea"), 0, 0.4).box(Vector3(0.09, 0, -0.36), Vector3(0.24, 0.01, 0.05), Color("f4f4ea"), 0, 0.4).at()
		"sd_gb_book":
			m.box(Vector3(0, 0.3, 0), Vector3(0.4, 0.6, 0.4), Color("5a4a6a")).at(Vector3(0, 0.62, 0), Vector3(0, 14, 0)).box(Vector3.ZERO, Vector3(0.24, 0.04, 0.3), Color("a83a30")).box(Vector3(0, 0.022, 0), Vector3(0.16, 0.006, 0.1), Color("fbf4e0")).at()
		"sd_gb_shoe":
			for k in 2: m.box(Vector3(0, 0.05 + k * 0.06, 0.02 - k * 0.07), Vector3(0.13, 0.07, 0.32 - k * 0.13), Color("c84a3a") if k == 0 else Color("3a5aa0"))
			m.say(Vector3(0, 0.13, -0.14), Vector3.ZERO, "9", 0.08, Color("fff4d8"))
		"sd_gb_pin": m.at(Vector3(0, 0.07, -0.16), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.045, 0.065, 0.14, Color("f4f4ea"), 0, 0, 9).cyl(Vector3(0, 0.14, 0), 0.065, 0.03, 0.13, Color("f4f4ea"), 0, 0, 9).cyl(Vector3(0, 0.27, 0), 0.032, 0.032, 0.03, Color("c8392c"), 0, 0, 9).ball(Vector3(0, 0.33, 0), Vector3(0.04, 0.05, 0.04), Color("f4f4ea"), 0, 0, 4, 9).at()
		"sd_gb_ball": m.ball(Vector3(0, 0.15, 0), Vector3(0.14, 0.14, 0.14), Color("2a4a8a"), 0, 0.2)
		_: return false
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the worst bowler, " + t)
	var s := g.story
	var had: Variant = G.extra.get("sides")
	var level := Settings.level
	var follow := G.follow
	var chapter := G.chapter
	Settings.level = 1
	G.chapter = 8
	G.extra.erase("sides")
	g.set_hour(18.0, true)
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	var p := g.place
	if p.folk.has(OTHER): p.drop(OTHER)
	if not p.folk.has(ONE): p.person(ONE, 24.0, 38.0) # he's about in town already, as he is by day
	if not can(p): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	G.follow = SIDE.id
	people(p)
	if not p.folk.has(ONE) or p.path(g.norb.position, p.folk[ONE].position).is_empty(): return bad.call("he can't get to One Peterson")
	await s.use("@" + ONE)
	if not has("asked"): return bad.call("he hasn't asked")
	if SneakIn._due() != null: bad.call("he's in there before midnight")
	g.set_hour(0.5, true)
	AfterHours.settle(g)
	people(p)
	Sides.put("sd_toaster", Sides.ON) # somebody's in the Barn tonight as well
	Sides.sub("sd_toaster")["asked"] = true
	var stood := g.norb.position
	for q: Array in [["barndoor", SdToaster], ["lanesdoor", SdGutter]]:
		g.norb.position = p.nearest_free(p.things[q[0]].at + Vector3(0, 0, 2.0))
		if SneakIn._due() != q[1]: bad.call("two on one night, and nobody's in behind the %s" % q[0])
	g.norb.position = stood
	Sides.box().at.erase("sd_toaster")
	Sides.box().erase("sd_toaster")
	var why: String = await SneakIn.check(g, load("res://extras/sd_gutter.gd"), LOOKS.keys())
	if why != "": bad.call(why)
	AfterHours.settle(g)
	if p.doors.any(func(d: Dictionary) -> bool: return d.id == "lanesdoor" and d.lock != ""): bad.call("the shoe doesn't hold the door")
	for id: String in LOOKS:
		if note().get("at", "") != id: bad.call("the arrow isn't on " + id)
		await s.use(id)
	if not has("seen") or g.busy != 0 or SneakIn.is_in(g): return bad.call("he never bowls")
	SneakIn._next = 0.0
	SneakIn.tick(g, 0.3)
	if not g.guards.is_empty() or p.folk.has(OTHER): bad.call("he's still in there")
	AfterHours.settle(g)
	if AfterHours.sneaking != "" or p.doors.any(func(d: Dictionary) -> bool: return d.id == "lanesdoor" and d.lock == ""): bad.call("nobody's shut the door after him")
	g.set_hour(14.0, true)
	g.norb.position = p.nearest_free(Vector3(80, 0, 65))
	people(p)
	await s.use("@" + ONE)
	if Sides.at(SIDE.id) != Sides.DONE or got().size() != 6 or g.busy != 0: bad.call("it doesn't end")
	print("SNEAK gutter ok")
	Settings.level = level
	G.follow = follow
	G.chapter = chapter
	if had == null: G.extra.erase("sides")
	else: G.extra["sides"] = had

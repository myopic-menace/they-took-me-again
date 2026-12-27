class_name SdLent
extends RefCounted
## Something Borrowed. A storm's put a tree down across Custard Street, right between the two Petersons, who don't get along. It takes four
## seconds to walk around it, and neither of them will. SPOILERS: docs/spoilers/bigday-SPOILERS.md
##
## Only the storm hands it out (storm.gd). Sides.sub("sd_lent"): at (0 the roof, 1 he's got the umbrella, 2 he's got the rake, 3 they're even, 4 the saw), wrong.

const SIDE := {"id": "sd_lent", "n": 45, "long": true, "title": "Something Borrowed", "sticker": "question",
	"lead": "There's a tree across Custard Street, with a Peterson on each side of it. One of them wants to know about the other one's roof. He won't ASK him.",
	"truth": "It was never about the rake. If they'd ever given everything back, neither of them would've had a reason to knock. So now there's a saw, and it's got two ends."}
const FACTS := ["A rake's the only tool that attacks you if you LEAVE it.",
	["@One Peterson", "If you lend somebody a thing for long enough, it isn't lent. It's a relationship."]]
const ONE := "One Peterson"
const OTHER := "The Other Peterson"
const THEM := {ONE: ["One Peterson, by the tree", 18.8, 127.3, 80], OTHER: ["The Other Peterson, by the tree", 23.2, 127.3, 280]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func step() -> int: return int(sub().get("at", 0))
static func can(_p: Place) -> bool: return Sides.at(SIDE.id) != Sides.NONE
static func has_them(who: String) -> bool: return THEM.has(who) and Storm.tree() == "custard" and Game.me != null and Game.me.place != null and Game.me.place.key == "pudding"
static func late() -> bool: return Hours.whole() and WeeHours.between(22.0, 6.0)


static func note() -> Dictionary:
	match step():
		0: return {"hint": "The Other Peterson's behind the tree, on Custard Street. I'm to ask about his roof. I can walk around by the roots.", "at": "@" + THEM[OTHER][0]}
		1: return {"hint": "I've got an umbrella. I \"found\" it. It goes to One Peterson, on the near side of the tree, on Custard Street.", "at": "@" + THEM[ONE][0]}
		2: return {"hint": "I've got a rake. It isn't a loan. It's a loan. It goes to the Other Peterson, on the far side of the tree.", "at": "@" + THEM[OTHER][0]}
		3: return {"hint": "They're even. They've NEVER been even. One Peterson's going to want to know what his brother said.", "at": "@" + THEM[ONE][0]}
	return {"hint": "It's a saw for two. They've each got an end, and somebody's got to say whose turn it is.", "at": "@" + THEM[ONE][0]}


static func got() -> Array:
	var l: Array = ["One Peterson wants to know if his brother's roof is all right. It's for a survey."]
	if step() >= 1: l.append("The roof's fine. He wanted to know if One Peterson got wet.")
	if step() >= 2: l.append("The umbrella's back where it lives. It took six years.")
	if step() >= 3: l.append("The rake's gone back too. He looked at it as if somebody had died.")
	if step() >= 4: l.append("It's a two man saw. He'd need somebody on the other end.")
	return l


# ================================================================ the two of them

static func people(p: Place) -> void: _set_out(p, true)


static func _set_out(p: Place, now := false) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Game.me == null or Game.me.norb == null: return
	var there := Storm.tree() == "custard"
	for who: String in THEM:
		var q: Array = THEM[who]
		var far := Vector2(Game.me.norb.position.x - q[1], Game.me.norb.position.z - q[2]).length()
		if there and not p.folk.has(q[0]) and far < 45.0 and (now or far > 18.0):
			if p.folk.has(who): p.drop(who) # he's just come from the other side of town
			var a := p.nearest_free(Vector3(q[1], 0, q[2]))
			p.person(who, a.x, a.z, q[3], "stand", q[0])
			p.things["@" + q[0]].name = who
		elif p.folk.has(q[0]) and (far > 55.0 or not there and far > 20.0): p.drop(q[0])
	for i in 2:
		var id := "sd_le_chair%d" % i
		var q: Array = THEM.values()[i]
		if there and not p.things.has(id) and (now or Game.me.norb.position.distance_to(Vector3(q[1], 0, q[2])) > 18.0): p.put("sd_le_chair", q[1] + (-1.1 if i == 0 else 1.1), q[2] - 0.7, 90 if i == 0 else 270, {}, {"id": id, "name": "A lawn chair", "reach": 1.0, "free": true})
		elif not there and p.things.has(id): p.remove(id)


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.place.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE: return
	_t = 0.5
	_set_out(g.place)


static func who_is(id: String) -> String:
	for who: String in THEM: if id == "@" + THEM[who][0]: return who
	return ""


static func verb(id: String) -> String: return "Look at the chair" if id.begins_with("sd_le_chair") else ""


static func wants(id: String) -> bool:
	var who := who_is(id)
	if who == "": return false
	if Sides.at(SIDE.id) == Sides.WAITING: return who == ONE
	return Sides.on(SIDE.id) and who == (OTHER if step() in [0, 2] else ONE)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("sd_le_chair"):
		g.bark(Fresh.of(["It's a lawn chair, facing the tree. There's another one on the other side. It's facing the tree.", "He's not sitting in it. He just doesn't want HIM to have the only one."]))
		return true
	var who := who_is(id)
	if who == "": return false
	if Sides.at(SIDE.id) == Sides.WAITING:
		if who == ONE: await _met(s)
		else: await g.talk([[OTHER, "Is he over there?"], ["Norb", "Who?"], [OTHER, "If he wants something, he can say so. I've been standing here so he can say so."]])
	elif not Sides.on(SIDE.id): await _after(s, who)
	elif step() == 0 and who == OTHER: await _roof(s)
	elif step() == 1 and who == ONE: await _umbrella(s)
	elif step() == 2 and who == OTHER: await _rake(s)
	elif step() == 3 and who == ONE: await _even(s)
	elif step() == 4: await _saw(s)
	elif who == ONE: await g.talk([[ONE, ["Did you ask him? Don't say it was me.", "", "He'll be up to his knees in leaves. Go on. Don't tell him it's a loan.", ""][step()]]])
	else: await g.talk([[OTHER, ["", "Go on, then. He's getting rained on, in principle.", "", "I've got my rake. I don't need anything. ...Tell him I don't need anything."][step()]]])
	return true


static func _met(s: Story) -> void:
	await s.g.talk([[ONE, "There's a tree in the road."], ["Norb", "I can SEE that."], [ONE, "Is he there?"], ["Norb", "Who?"], [ONE, "On the other side. I can hear him breathing."], [OTHER, "[Through the leaves.] I can hear YOU breathing."], [ONE, "..."],
		[ONE, "It came down on his side of the street. It's an old roof he's got. I'd like to know if it's all right."], ["Norb", "He's right there. You could ask him."], [ONE, "Then he'd know I asked."], ["Norb", "You could walk around and look."], [ONE, "Then he'd see me look."],
		[ONE, "You go. Tell him it's for a survey."]])
	if late(): await s.g.talk([["Norb", "It's the middle of the night."], [ONE, "I'm not going in till he does."]])
	Sides.begin(s.g, SIDE.id)


static func _roof(s: Story) -> void:
	await s.g.talk([["Norb", "Good day, sir. I'm conducting a survey. It's about roofs."], [OTHER, "Did he send you?"], ["Norb", "It's for the county."], [OTHER, "Put down \"fine\"."], ["Norb", "Fine."],
		[OTHER, "Did he get wet?"], ["Norb", "Did WHO get wet?"], [OTHER, "Nobody. Only I've got his umbrella. It came down for an hour, and I stood in my kitchen, looking at his umbrella."],
		[OTHER, "You'd better take it. Say you found it."]])
	sub()["at"] = 1
	Sound.play("item")
	Sides.found(s.g, SIDE.id, "One umbrella. I \"found\" it. It goes to One Peterson, around the tree.")


static func _umbrella(s: Story) -> void:
	await s.g.talk([["Norb", "I found this."], [ONE, "That's my umbrella."], ["Norb", "I found it a lot."], [ONE, "He's had that for six years."], ["Norb", "His roof's fine."], [ONE, "I didn't ask."], [ONE, "...Fine how?"], ["Norb", "He said to put down \"fine\"."],
		[ONE, "He'll have leaves all over, though. That's a whole tree's worth of leaves, and he hasn't got a rake."], ["Norb", "Who's got his rake?"], [ONE, "I've got MY rake. I got it back in May. Through a window."],
		[ONE, "Take it to him. Don't tell him it's a loan. It's a loan."]])
	sub()["at"] = 2
	Sound.play("item")
	Sides.found(s.g, SIDE.id, "One rake. It isn't a loan. (It's a loan.) It goes to the Other Peterson, around the tree.")


static func _rake(s: Story) -> void:
	await s.g.talk([["Norb", "This is for the leaves."], [OTHER, "That's my rake."], ["Norb", "That's what I heard."], [OTHER, "He gave it back?"], ["Norb", "I thought you'd be pleased."], [OTHER, "He's got his umbrella. I've got my rake."], ["Norb", "So you're even."],
		[OTHER, "We've never been even."], [OTHER, "..."], [OTHER, "What's he going to come over for?"]])
	sub()["at"] = 3
	Sides.found(s.g, SIDE.id, "They've got nothing of each other's. Not one thing. One Peterson's going to ask me what his brother said.")


static func _even(s: Story) -> void:
	var g := s.g
	if not sub().has("wrong"): await g.talk([[ONE, "Did he take it?"], ["Norb", "He took it."], [ONE, "What did he say?"]])
	else: await g.talk([[ONE, "He must have said something else."]])
	while true:
		g.lock()
		s.right = 2 if g.robot else -1
		var i := await g.ask(["He says you're even", "He says thank you", "He says, have you got a saw?"])
		s.right = -1
		g.hush()
		g.loose()
		if i == 2: break
		sub()["wrong"] = 1
		if i == 0: await g.talk([[ONE, "Even."], ["Norb", "That's what he said."], [ONE, "Well. I suppose that's that, then."], ["Norb", "..."], ["Norb", "(That's the saddest a man's ever been about a rake.)"], [ONE, "He didn't say anything else?"]])
		else: await g.talk([[ONE, "He's never said that. Is he ill?"], ["Norb", "He might not have used those exact words."], [ONE, "What were the exact words?"]])
	await g.talk([[ONE, "A saw? What does he want with a saw?"], ["Norb", "There's a tree in the road."], [ONE, "I've got a saw. It's a two man saw, though. He'd need somebody on the other end."], ["Norb", "..."], [ONE, "..."], [ONE, "I'll get my gloves."]])
	_gloves(g)
	sub()["at"] = 4
	Sides.found(g, SIDE.id, "It's a saw with two handles. He's gone and gotten his gloves.")
	await _saw(s)


## He said he would.
static func _gloves(g: Game) -> void:
	var p: Person = g.place.folk.get(THEM[ONE][0])
	if is_instance_valid(p) and not p.look.has("gloves"): p.wear(p.look.merged({"gloves": "f0c020"}))


static func _saw(s: Story) -> void:
	var g := s.g
	_gloves(g)
	if sub().has("tried"): await g.talk([[ONE, "Whose turn is it?"], [OTHER, "[Through the leaves.] He knows whose turn it is."]])
	else: await g.talk([[OTHER, "[Through the leaves.] What's that noise?"], ["Norb", "It's the saw you ASKED for."], [OTHER, "I never asked for a..."], [OTHER, "..."], [OTHER, "Which end's mine?"], ["Norb", "The one that's poking you."], [ONE, "Tell him to pull."], [OTHER, "Tell him to pull first."], ["Norb", "I'll say when."]])
	sub()["tried"] = 1
	var score := await g.play(TwoMan.new())
	if score <= 0.0: return
	g.lock()
	Sound.play("groan")
	Sound.play("thump")
	Storm.open(g)
	Sides.put(SIDE.id, Sides.DONE)
	await g.wait(0.7)
	await g.talk([[ONE, "..."], [OTHER, "..."], [ONE, "You've got a leaf on you."], [OTHER, "So have you."], [ONE, "How's the roof?"], [OTHER, "Fine. Did you get wet?"], [ONE, "A bit."],
		[OTHER, "Well. I'd better hang on to this end."], [ONE, "I'd need that back."], [OTHER, "You'd have to come over for it."], [ONE, "...What time?"]])
	g.loose()
	Sides.put(SIDE.id, Sides.ON)
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 20, "Ten from each of them. They both said not to tell the other one.")


static func _after(s: Story, who: String) -> void:
	await s.g.talk(Fresh.of([[[who, "He's coming over at six. For the saw."], ["Norb", "What'll he do with it?"], [who, "Forget to take it."]],
		[[who, "He's still got a leaf on him. I haven't said."]], [[who, "We did the first bit again. It wasn't in the way. We just did it."]]]))


# ================================================================ whose turn it is

class TwoMan extends HandsOn.Hands:
	## A saw with a Peterson on each end, and neither can see the other. It only cuts when it's pulled, so he says who: hold left for one of them
	## and right for the other. A long pull cuts deep. If it's left at the end of one, it bends.
	const DEEP := 10.0 # long pulls, to get through it
	const WHO := [ONE, OTHER]
	var x := 0.0 # where the saw is, -1 to 1
	var v := 0.0
	var way := 0 # who's pulling
	var from := 0.0 # where that pull began
	var cut := 0.0
	var long := 0
	var pulls := 0
	var stuck := 0.0
	var chips: Array = []
	var yard: Scenery
	var log_: Scenery
	var told := -1

	func matters() -> int: return 1

	func teach() -> Array:
		return ["Hold left, and One Peterson pulls. Hold right, and the Other one does.", "Let each pull go nearly all the way before you change over. Long pulls cut deepest.", "Don't hold it once it's all the way over. The saw bends."]

	func begin() -> void: say("Neither of them's going first. So I'll have to pick.")

	func auto() -> void: pass

	func wanted() -> int:
		if robot: return (1 if x < 0.0 else -1) if absf(x) > 0.9 or way == 0 else way
		var s := Controls.stick().x
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): s = signf(get_local_mouse_position().x - area.get_center().x)
		return int(signf(s)) if absf(s) > 0.35 else 0

	func step(dt: float) -> void:
		said_t += dt
		for q: Array in chips:
			q[1] += dt * 420.0
			q[0] += Vector2(q[2], q[1]) * dt
		chips = chips.filter(func(q: Array) -> bool: return q[0].y < 372.0)
		if ended or t < 0.6: return
		var w := wanted()
		if w != way:
			if way != 0: _done()
			way = w
			from = x
			stuck = 0.0
		var knot := cut > DEEP * 0.45 and cut < DEEP * 0.65 and Settings.level > 0
		if way != 0:
			var was := x
			x = clampf(x + way * dt * (1.55 if knot else 2.3), -1.0, 1.0)
			var moved := absf(x - was)
			if moved > 0.0:
				cut += moved * absf(x - from) * 0.5
				if randf() < dt * 26.0: chips.append([Vector2(420 + randf_range(-20, 20), 292), randf_range(-140, -40), way * randf_range(20, 90)])
			else:
				stuck += dt
				if stuck > 0.55:
					stuck = -0.6
					cut = maxf(0.0, cut - 0.25)
					Sound.play("bonk", -8.0)
					say(Fresh.of(["It's bending. Now the other one.", "He's still pulling. Somebody tell him.", "It's making a noise. It's playing a tune."]), Color("ffb0a0"))
		if knot and told < 1:
			told = 1
			say("That's a knot. It's older than both of them.")
		if cut >= DEEP:
			say("It's through. Mind your feet.", UI.GREEN)
			end(clampf(0.35 + 0.65 * float(long) / maxi(pulls, 1), 0.45, 1.0), 1.2)

	func _done() -> void:
		if from == 0.0: return # the first one starts in the middle
		pulls += 1
		if absf(x - from) > 1.4:
			long += 1
			Sound.play("whoosh", -10.0, 0.7 + 0.1 * (pulls % 3))
			if said_t > 2.2: say(Fresh.of(["That's a good one. Don't tell either of them.", "They're BREATHING at the same time.", "\"Is he tired?\" \"He's asking if YOU'RE tired.\"", "They've got the same elbow."]))
		elif said_t > 1.2: say(Fresh.of(["Too short. Let him finish.", "He'd only just started."]))

	func _make() -> void:
		yard = Scenery.new(self, Vector2(840, 420), 150, {"sky": Looker.sky(Color("9cb4c4")), "tilt": 20.0})
		yard.homes(3)
		yard.m.box(yard.floor_at(420, 330) + Vector3(0, 0.02, 0), Vector3(11.6, 0.04, 2.2), Looker.ground(Color("8a8c8e"), 0.7), 7)

	func _draw() -> void:
		frame("WHOSE TURN IS IT", "%s: hold left for One Peterson, right for the Other. Long pulls cut deepest." % Controls.sides())
		var a := pic().position
		if yard == null: _make()
		yard.show(self, a)
		var pull := x * 62.0
		var y := lerpf(214.0, 276.0, clampf(cut / DEEP, 0.0, 1.0))
		for i in 2:
			var side := -1.0 if i == 0 else 1.0
			var foot := a + Vector2(420.0 + side * 264.0 + pull * 0.9, 366)
			var hand := a + Vector2(420.0 + side * 196.0 + pull, y - 14.0)
			Dolls.draw(self, WHO[i], foot, 1.35, {"face": -side, "right": hand, "left": hand + Vector2(0, 16), "tip": side * (0.12 if way == int(side) else -0.05), "slot": WHO[i], "clip": Rect2(a, Vector2(840, 374))})
		_trunk(a, y)
		var l := a + Vector2(420.0 - 200.0 + pull, y)
		var bend := sin(t * 40.0) * 5.0 if stuck < 0.0 or stuck > 0.3 else 0.0
		var top: PackedVector2Array = []
		for i in 21: top.append(l + Vector2(i * 20.0, -13.0 + sin(i / 20.0 * PI) * bend))
		var blade := top.duplicate()
		for i in range(40, -1, -1): blade.append(l + Vector2(i * 10.0, (8.0 if i % 2 else 15.0) + sin(i / 40.0 * PI) * bend))
		var in_it := Rect2(a + Vector2(338, 196), Vector2(164, 200))
		for part: Array in Geometry2D.clip_polygons(blade, PackedVector2Array([in_it.position, in_it.position + Vector2(164, 0), in_it.end, in_it.position + Vector2(0, 200)])).map(func(q: PackedVector2Array) -> Array: return [q]): draw_colored_polygon(part[0], Color("b8c0c8"))
		for side: float in [0.0, 400.0]:
			draw_line(l + Vector2(side, -34), l + Vector2(side, 14), Color("5a3a22"), 13.0)
			draw_line(l + Vector2(side - 2, -32), l + Vector2(side - 2, 12), Color("a8743e"), 7.0)
		for q: Array in chips: draw_rect(Rect2(a + q[0], Vector2(5, 4)), Color("e8c890"))
		for i in 2: # whose go it is
			var side := -1.0 if i == 0 else 1.0
			var c := a + Vector2(420.0 + side * 330.0, 58)
			var near := x * side < -0.75
			ringed(c, 25.0, 0, TAU, 28, UI.GREEN if near and way != int(side) else UI.AMBER if way == int(side) else Color("8a8c90"), 5.0)
			shout(c + Vector2(0, 9), "<" if i == 0 else ">", 28, UI.TEXT)
		dots(a + Vector2(322, 26), 8, func(i: int) -> Color: return UI.GREEN if i < int(cut / DEEP * 8.0 + 0.01) else Color("4a505c"), 28.0, 8.0)
		strip()

	## The end of the trunk toward us, cut as far down as they've got. The leaves are why they can't see each other.
	func _trunk(a: Vector2, y: float) -> void:
		var c := a + Vector2(420, 290)
		for i in 9:
			var p := Looker.speck(i + 20)
			var at := a + Vector2(330.0 + p.x * 180.0, 92.0 + p.y * 66.0)
			draw_circle(at, 45.0, Color("33472a"))
		for i in 26:
			var p := Looker.speck(i + 40)
			var at := a + Vector2(312.0 + p.x * 216.0 + sin(t * 1.4 + i) * 1.5, 62.0 + p.y * 118.0)
			draw_circle(at, 21.0, Color("4a6236").lightened(0.05 * (i % 4)))
			draw_circle(at - Vector2(6, 7), 11.0, Color("5f7c42").lightened(0.05 * (i % 3)))
		draw_line(a + Vector2(420, 232), a + Vector2(404, 130), Color("4a3828"), 17.0)
		draw_circle(c, 82.0, Color("33261c"))
		draw_circle(c, 77.0, Color("4a3828"))
		draw_circle(c, 68.0, Color("d8b078"))
		for i in 6: draw_arc(c + Vector2(5, 4), 10.0 + i * 10.0, 0, TAU, 40, Color("b88a54"), 2.0)
		if cut > DEEP * 0.4: draw_circle(c + Vector2(24, -6), 11.0, Color("8a5a34"))
		draw_rect(Rect2(a + Vector2(338, y - 13.0), Vector2(164, 14)), Color("33261c"))


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "sd_le_chair": return false
	m.size = Vector3(0.6, 0.9, 0.6)
	var pipe := Color("c8ccd0")
	for x: float in [-0.27, 0.27]:
		m.bar(Vector3(x, 0.02, 0.26), Vector3(x, 0.02, -0.24), 0.018, pipe).bar(Vector3(x, 0.02, 0.26), Vector3(x, 0.56, 0.24), 0.018, pipe).bar(Vector3(x, 0.02, -0.24), Vector3(x, 0.95, -0.34), 0.018, pipe).bar(Vector3(x, 0.56, 0.24), Vector3(x, 0.56, -0.28), 0.024, Color("e8e4d8"))
	for i in 5:
		var c := Color("4a8a6a") if i % 2 == 0 else Color("f0ece0")
		m.box(Vector3(-0.2 + i * 0.1, 0.36, 0.0), Vector3(0.09, 0.015, 0.5), c)
		m.at(Vector3(-0.2 + i * 0.1, 0.65, -0.29), Vector3(-10, 0, 0)).box(Vector3.ZERO, Vector3(0.09, 0.56, 0.015), c).at()
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the Petersons, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("storm")
	await g.go("pudding", "porch")
	Storm.begin(g, "custard")
	if Sides.at(SIDE.id) != Sides.WAITING: return bad.call("nobody's waiting")
	for i in 4:
		var who: String = [ONE, OTHER, ONE, OTHER][i]
		var spot := Vector3(THEM[who][1], 0, THEM[who][2])
		g.norb.position = g.place.nearest_free(spot + Vector3(-1.4 if who == ONE else 1.4, 0, 0.5))
		_set_out(g.place, true)
		var id: String = "@" + THEM[who][0]
		if not g.place.folk.has(THEM[who][0]): return bad.call("%s isn't there" % who)
		if g.place.folk.has(who): bad.call("there are two of " + who)
		if not wants(id): bad.call("nothing says to talk to " + who)
		if g.norb.position.distance_to(g.place.things[id].at) > 2.2: bad.call("he can't get up to " + who)
		await s.use("@" + THEM[OTHER if who == ONE else ONE][0])
		await s.use(id)
	if step() != 3: return bad.call("they aren't even")
	await s.use("@" + THEM[ONE][0])
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
	if not Dolls.dressed(ONE).has("gloves"): bad.call("no gloves in the small game")
	for who: String in THEM: await s.use("@" + THEM[who][0])
	await s.use("sd_le_chair0")
	Storm.end(g)
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	G.extra.erase("storm")

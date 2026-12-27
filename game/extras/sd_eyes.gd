class_name SdEyes
extends RefCounted
## Nobody On The Tape. The water works is getting cameras on Monday, and Morris Teague, who's been its night watchman for thirty one years, is
## getting a cake. If somebody could walk past every one of them, they'd have to keep him. It's a hard one, for late on: it needs the telescoping
## pointer (gear.gd), and the better he is at Sneaking, the less the floor hears. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_eyes"): told (he's asked), stop (how far he's got, 0 to 2), turned (the one that doesn't move is facing the wall), fails, sign, k.

const SIDE := {"id": "sd_eyes", "n": 7.4, "title": "Nobody On The Tape", "sticker": "eye",
	"lead": "They're putting cameras in the water works. There's five. And a floor that listens. They're only firing the man.",
	"truth": "Five cameras, a floor with ears, and one man with a thermos. The man got me."}
const HIM := "Morris Teague"
const NAMES := {HIM: "c8d0a8"}
const LOOKS := {HIM: {"skin": "d8a888", "hair": "d8d8d0", "hair_style": "tufts", "beard": "tache", "top": "4a5a78", "coat": "3a4660", "legs": "2a3040", "tall": 0.98, "belly": 0.4}}
const FACTS := [["night", "A security camera sees everything and notices nothing. My aunt was the other way around."], "The first security camera watched a kettle, so people wouldn't have to get up. That's how it starts."]
const KEY := "sd_eyes"
const PLACES := {KEY: {"door": "in", "out": "sd_ey_out", "zoom": 12.5, "clock": "WATER WORKS", "notes": [[3, 8, "In"], [20, 8, "Loud floor"], [38, 8, "His chair"]]}}
const NEEDS := "point"
const GOOD := 5 # at Sneaking, for the floor not to mind him
## Where he's put back to, and where he's got to be to count as that far.
const STOPS := [["in", 0.0], ["pumps", 14.6], ["hall", 26.6]]
## [where, which way it looks when it's in the middle, how far each way, how fast, how far it sees]
const EYES := [
	[7.5, 3.45, 0.0, 1.05, 0.62, 11.0],
	[12.5, 12.5, -2.3, 0.75, 0.85, 10.0],
	[24.2, 3.45, 0.36, 0.0, 0.0, 12.0], # the one that doesn't move: it has all of the way out, however quiet he is
	[28.2, 12.5, 2.75, 0.8, 0.8, 10.0],
	[33.4, 3.45, -0.3, 0.95, 0.66, 11.0]]
const STILL := 2
const SAID := ["That's me on the tape. I was only THERE for a second.", "It clicked. It got my good side.", "They'll need a wider screen.", "I was nearly furniture."]
const TOO_LOUD := ["The floor heard that. It's telling the others.", "That was one foot. ONE."]
const AFTER := [
	[[HIM, "They took the cameras down. Sent them to the high school. They're watching the lunch line."], ["Norb", "Who's watching the water?"], [HIM, "Same as ever."]],
	[["Norb", "What do you DO all night?"], [HIM, "Same as you. Only somebody signs for it."]],
	[[HIM, "Council wrote me a letter. \"In recognition.\" They didn't say of what."], ["Norb", "They can't. They didn't SEE anything."]]]

static var _t := 0.0
static var _eyes: Array = []
static var _noise := false


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func dark() -> bool: return G.hour >= 21.0 or G.hour < 5.0
static func gate(p: Place) -> Vector3: return p.spots.get("cv_water", Vector3.ZERO)


static func can(p: Place) -> bool: return p.key == "pudding" and p.spots.has("cv_water") and p.things.has("ge_" + NEEDS)


static func note() -> Dictionary:
	if G.place == KEY:
		return {"hint": ["Get to the back without being on the tape. There's corners the cameras can't see into.", "The floor's loud. Creep, and stop when it's listening. And one camera doesn't move, so I'll have to move it." if not has("turned") else "It's looking at the wall. Now the floor. Creep, and stop when it's listening.", "One more hall. Then his chair."][int(sub().get("stop", 0))]}
	if not Gear.has(NEEDS): return {"hint": "One of the cameras doesn't move, so somebody's got to push it. It'd take four feet of reach. There's a pointer for $%d at %s." % [Gear.price(NEEDS), Gear.shop(NEEDS).trim_suffix(".")], "at": "ge_" + NEEDS}
	return {"hint": "I've got the reach. Morris is at the water works gate, on Skillet Road, in the south. After nine, at night." + ("" if Traits.level("sneak") >= GOOD else " The floor's got ears. I'd be better off with more Sneaking."), "at": "@" + HIM}


static func got() -> Array:
	var l: Array = ["Morris Teague's been the night watchman at the water works for thirty one years. On Monday, it's five cameras and a floor that listens.", "If one person can get from the door to his chair and not be on the tape, they'll have to keep him."]
	if has("turned"): l.append("One of them doesn't move. It does now. It's looking at a wall.")
	return l


# ================================================================ at the gate, and inside

static func people(p: Place) -> void:
	if G.hero != "Norb": return
	if p.key == KEY:
		_watch(Game.me)
		return
	if p.key != "pudding" or Sides.at(SIDE.id) == Sides.NONE or p.folk.has(HIM) or not p.spots.has("cv_water"): return
	var a := p.nearest_free(gate(p) + Vector3(1.4, 0, 0.2))
	p.person(HIM, a.x, a.z, 200)


static func wants(id: String) -> bool:
	if id == "@" + HIM: return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and Gear.has(NEEDS)
	return Sides.on(SIDE.id) and id == "sd_ey_push" and not has("turned")


static func verb(id: String) -> String: return {"sd_ey_push": "Push it around" if not has("turned") else "Look at it", "sd_ey_out": "Go out", "sd_ey_sign": "Read it"}.get(id, "")


static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 43, 17, Color("0a0c10"), 0)
	p.sky = false
	p.tint = Color("8a96b8")
	p.glow = 0.72
	p.tune = "night"
	var wall := Color("8a9a9a")
	p.house("ey", 1, 1, 40, 14, {"roof": "none", "c": "101418", "p": 0})
	p.room("ey", "The front hall", 1, 3, 13, 10, Color("7a8484"), 5, wall, 9)
	p.room("ey", "The pumps", 14, 3, 12, 10, Color("6a7078"), 10, wall.darkened(0.12), 13)
	p.room("ey", "The long hall", 26, 3, 9, 10, Color("7a8484"), 5, wall, 9)
	p.room("ey", "The watchman's office", 35, 5, 6, 6, Color("7a6248"), 1, Color("a89a80"), 17)
	for q: Array in [[3, 1], [9, 1], [6, 13], [29, 1], [31, 13]]: # corners to stand in
		p.room("ey", "A corner", q[0], q[1], 2, 2, Color("5a6466"), 5, wall.darkened(0.1), 9)
		p.gap(q[0], 3 if q[1] == 1 else 13, 0, 2)
	p.room("ey", "Behind the tank", 18, 13, 2, 2, Color("565c64"), 10, wall.darkened(0.2), 13)
	p.gap(18, 13, 0, 2)
	p.gap(14, 7, 1, 2)
	p.gap(26, 7, 1, 2)
	p.gap(35, 7, 1, 2)
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_ey_" + id, name_, "", more)
	p.put("sd_ey_door", 1.12, 8.0, 90, {}, u.call("out", "The way out", {"free": true, "reach": 1.5}))
	p.put("notice", 5.7, 3.08, 0, {"t": "THIS WATER\nIS WATCHED", "w": 1.2, "h": 0.6, "px": 0.14}, {"free": true})
	p.put("notice", 16.6, 3.08, 0, {"t": "THIS WATER HAS\nBEEN HERE BEFORE", "w": 1.7, "h": 0.6, "px": 0.14}, u.call("sign", "A sign", {"free": true, "reach": 1.8}))
	for x: float in [16.4, 20.0, 23.4]: p.put("sd_ey_pump", x, 10.4, 0)
	p.put("mopbucket", 13.2, 4.0)
	p.put("bench", 32.0, 11.9, 180)
	for i in EYES.size():
		var turn := 0.0 if EYES[i][1] < 8.0 else 180.0
		p.put("sd_ey_mount", EYES[i][0], 3.1 if turn == 0.0 else 12.9, turn, {"post": turn != 0.0}, {"free": true})
	p.put("bulb", EYES[STILL][0], EYES[STILL][1], 0, {"lc": "ff5040", "e": 0.5, "r": 2.5}, u.call("push", "The one that doesn't move", {"free": true, "reach": 4.8}))
	p.put("desk", 38.6, 7.2, 0)
	p.put("monitors", 40.4, 9.2, 270)
	p.put("filing", 40.4, 5.6)
	for q: Array in [[4.0, 8.0, "c8d8ff", 0.5], [10.6, 8.0, "c8d8ff", 0.5], [17.0, 7.0, "a8c8e8", 0.45], [23.0, 7.0, "a8c8e8", 0.45], [30.4, 8.0, "c8d8ff", 0.5], [38.0, 8.4, "ffd8a0", 1.0]]: p.put("bulb", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 7.0}, {"free": true})
	p.spots = {"in": Vector3(2.0, 0, 8.4), "pumps": Vector3(15.2, 0, 8.0), "hall": Vector3(27.0, 0, 8.0), "chair": Vector3(37.0, 0, 8.6)}


## The cameras are guards who don't walk and aren't there.
static func _watch(g: Game) -> void:
	_eyes = []
	_t = 0.0
	if not Sides.on(SIDE.id): return
	for i in EYES.size():
		var q: Array = EYES[i]
		var e := g.guard("Camera %d" % (i + 1), "Some Kid", [Vector3(q[0], 0, q[1])], {"reach": q[5], "speed": 0.0})
		for c: Node in e.get_children(): if c is Node3D: c.visible = false
		var box := Kit.prop("sd_ey_eye", {})
		e.add_child(box)
		box.scale = Vector3.ONE / e.scale # a guard's as tall as whoever he looks like, and it has to come up to its bracket
		g.place.things["@Camera %d" % (i + 1)].reach = 0.0
		_eyes.append(e)
	_aim(g)


static func _aim(g: Game) -> void:
	for i in _eyes.size():
		if not is_instance_valid(_eyes[i]): continue
		var q: Array = EYES[i]
		var r: float = q[2] + sin(_t * q[4] + i * 1.3) * q[3]
		if i == STILL and has("turned"): r = PI
		_eyes[i].turn(r, true)
	for q: Dictionary in g.guards: # nobody can talk to a camera, not even him
		q.bored = 0.0
		q.sleep = 0.0


static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.place.key != KEY or not Sides.on(SIDE.id) or g.norb == null or g.guards.is_empty(): return
	if not g.tied(): _t += dt * (0.7 if int(sub().get("fails", 0)) > 3 or Settings.level == 0 else 1.0)
	_aim(g)
	if g.tied(): return
	var x := g.norb.position.x
	var stop := int(sub().get("stop", 0))
	if stop + 1 < STOPS.size() and x > STOPS[stop + 1][1] and x < STOPS[stop + 1][1] + 8.0:
		sub()["stop"] = stop + 1
		sub()["fails"] = 0
		Sound.play("clue", -8.0)
		g.ui.toast(SIDE.title, ["", "The floor's loud in here. Hold %s to creep, and stop when it's listening." % Controls.key("sneak"), "Nobody on the tape yet. One more hall."][stop + 1], Color("9ad0c8"))
	if x > 14.0 and x < 26.0:
		_noise = g.norb.speed > 0.1
		if _noise and not g.robot: g.guards[STILL].saw += dt * loud(g.norb.speed > 3.2, g.norb.sneaking)
	if x > 35.4 and not g.robot: await _evening(g)


## How much of a second's walking the floor hears. It forgets half as much, every second. Creeping gets under that with the overshoes, the
## coat taken up, and Sneaking 5.
static func loud(run: bool, creep: bool) -> float:
	if not creep: return 4.0 if run else 2.2
	return maxf(0.2, 1.18 - Traits.level("sneak") * 0.08 - (0.2 if Gear.worn("felt") else 0.0) - (0.12 if Treats.has(Gear.COAT) else 0.0)) * Settings.by(0.75, 1.0)


static func caught(s: Story) -> bool:
	var g := s.g
	if g.place == null or g.place.key != KEY: return false
	sub()["fails"] = int(sub().get("fails", 0)) + 1
	await g.ui.fade(1.0, 0.35)
	g.norb.position = g.place.spots[STOPS[int(sub().get("stop", 0))][0]]
	g.norb.turn(PI * 0.5, true)
	await g.wait(0.3)
	await g.ui.fade(0.0, 0.4)
	g.bark(Fresh.of(TOO_LOUD if _noise else SAID))
	_noise = false
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + HIM:
		if g.place.key == KEY: await _evening(g)
		else: await _gate(s)
		return true
	if not id.begins_with("sd_ey_"): return false
	match id:
		"sd_ey_out":
			await g.go("pudding", g.get_place("pudding").nearest_free(gate(g.get_place("pudding"))))
			g.ui.fade(0.0, 0.5)
		"sd_ey_sign":
			sub()["sign"] = true
			g.bark("\"THIS WATER HAS BEEN HERE BEFORE.\" ...Huh.")
		"sd_ey_push":
			if has("turned"): g.bark("It's looking at the wall. I hope it's a good wall.")
			elif Gear.need(g, NEEDS):
				g.face(g.norb, g.place.things.sd_ey_push.at)
				Sound.play("creak", -8.0, 1.3)
				sub()["turned"] = true
				g.bark("Four feet of reach. It's looking at the wall. It thinks nothing's happening.")
				G.save()
	return true


# ================================================================ Morris

static func _gate(s: Story) -> void:
	var g := s.g
	if Sides.at(SIDE.id) == Sides.DONE:
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk(AFTER[k % AFTER.size()])
		return
	if not has("told"):
		await g.talk([[HIM, "Evening. That's far enough."], ["Norb", "I'm only walking."], [HIM, "I know. I've been listening to it since the corner. You turn your left foot in."], ["Norb", "..."], ["Norb", "You're good."],
			[HIM, "Morris Teague. Nights. Thirty one years, and nobody's ever got in."], ["Norb", "Has anybody tried?"], [HIM, "No. That's how good I am."], [HIM, "It doesn't matter. On Monday it's cameras. Five of them, and a floor that listens. The council got a price. I'm getting a cake."],
			["Norb", "They can't replace a man with CAMERAS! Who watches the cameras?"], [HIM, "That's what I asked. They said, \"Nobody has to.\""], [HIM, "They're switched on now. They're practicing. If one fella walked from that door to my chair, and he wasn't on the tape, they'd have to keep me on."],
			["Norb", "I've spent my whole life trying not to be on that tape."], [HIM, "Then you'll know about the third one. It doesn't move. It looks at the only way out of the pumps, and it doesn't blink. You'd need to push it around from the side. Call it four feet."]])
		sub()["told"] = true
		Sides.begin(g, SIDE.id)
		if not Gear.need(g, NEEDS): return
		await g.talk([["Norb", "(Click. Click. Click.)"], [HIM, "...Well. There's a man who came prepared."]])
	elif not Gear.need(g, NEEDS):
		await g.talk([[HIM, "It's the third one, son. You'll want about four feet of something."]])
		return
	if not dark():
		await g.talk([[HIM, "Not now. There's people in there in the day. They wave at it."]])
		var w := await g.ask(["Wait for nine o'clock", "Come back later"])
		g.hush()
		if w == 1: return
		g.lock()
		await g.ui.fade(1.0, 0.6)
		g.set_hour(21.5, true)
		await g.wait(0.4)
		await g.ui.fade(0.0, 0.6)
		g.loose()
	var lines: Array = [[HIM, "There's corners they can't see into. And go easy on that floor."]]
	if Traits.level("sneak") < GOOD: lines.append([HIM, "You're a bit heavy on your feet, mind. Sneaking %d, I'd say. I'd want a 5 for that floor. But you can stop and start."  % Traits.level("sneak")])
	lines.append([HIM, "I've got my rounds. If you make it, put yourself in my chair."])
	await g.talk(lines)
	var i := await g.ask(["Go in", "Not tonight"])
	g.hush()
	if i == 1: return
	await g.go(KEY, STOPS[int(sub().get("stop", 0))][0], 90.0)
	g.ui.fade(0.0, 0.6)


static func _evening(g: Game) -> void:
	if not Sides.on(SIDE.id) or g.busy > 0: return
	g.lock()
	for q: Dictionary in g.guards: q.saw = 0.0
	var p := g.place
	if not p.folk.has(HIM): p.person(HIM, 38.6, 6.3, 270, "stand")
	g.norb.position = Vector3(37.0, 0, 8.6)
	g.face(g.norb, p.folk[HIM])
	g.face(p.folk[HIM], g.norb)
	g.cam(Vector3(38.0, 0.6, 7.6), 6.0)
	await g.wait(0.6)
	await g.talk([["Norb", "Past ALL of them. Nobody saw a thing. I'm a rumor. I'm a draft."], [HIM, "Evening."], ["Norb", "AAH!"], [HIM, "I did you a coffee. I didn't know how you take it, so it's black."], ["Norb", "HOW did you know I was here?"],
		[HIM, "You stopped to read the sign. Everybody who reads that sign says \"huh\"." if has("sign") else "You said \"excuse me\" to the mop."], ["Norb", "..."], [HIM, "Come on. Let's see what THEY got."]])
	Sound.play("static", -10.0)
	await g.talk([["...", "(It's twenty minutes of a hallway. Then a man comes in, and pours two cups of coffee. He pushes one of them across to nobody.)"], ["Norb", "That's ME! I'm NOBODY!"], [HIM, "That's nine thousand dollars, that hallway."],
		["Norb", "So what'll you tell the council?"], [HIM, "I'll show them the tape. I'll ask them who the other cup's for."], ["Norb", "And then you'll tell them it was me?"], [HIM, "No, no. You weren't there. It's on film."],
		[HIM, "But somebody got in. And they'll want to talk to whoever saw him."], [HIM, "And that's only me."]])
	await g.ui.fade(1.0, 0.6)
	g.cam_back()
	g.guards.clear()
	sub()["stop"] = 0
	var t := g.get_place("pudding")
	Sides.put(SIDE.id, Sides.DONE)
	await g.go("pudding", t.nearest_free(gate(t)), 0.0, true)
	Sides.put(SIDE.id, Sides.ON)
	await g.ui.fade(0.0, 0.6)
	Sides.finish(g, SIDE.id)
	g.loose()
	Purse.earn(g, 45, "From Morris Teague. It's the cake money.")


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_ey_"): return false
	var dark_ := Color("2a3036")
	m.size = Vector3.ZERO
	match kind:
		"sd_ey_eye": # it looks along +z
			m.at(Vector3(0, 2.15, 0), Vector3(24, 0, 0)).box(Vector3(0, 0, 0.1), Vector3(0.24, 0.2, 0.5), Color("d8dce0"), 0, 0.05).box(Vector3(0, 0.12, 0.14), Vector3(0.28, 0.03, 0.56), Color("a8b0b8")).at()
			m.ball(Vector3(0, 2.0, 0.36), Vector3(0.08, 0.08, 0.05), dark_).ball(Vector3(0.09, 2.14, 0.3), Vector3(0.025, 0.025, 0.025), Color("ff3a2a"), 0, 2.0)
		"sd_ey_mount":
			if o.get("post", false): m.bar(Vector3(0, 0, 0), Vector3(0, 2.2, 0), 0.045, Color("5a646c")).cyl(Vector3.ZERO, 0.16, 0.16, 0.05, dark_) # the wall behind it is cut away, so it stands on something
			m.box(Vector3(0, 2.15, 0), Vector3(0.18, 0.3, 0.1), dark_).bar(Vector3(0, 2.2, 0.02), Vector3(0, 2.22, 0.34), 0.03, dark_)
		"sd_ey_door": m.box(Vector3(0, 1.03, 0), Vector3(1.0, 2.06, 0.08), Color("3a5a6a")).box(Vector3(0, 1.0, 0.05), Vector3(0.8, 0.08, 0.05), Color("b8bcc4")).box(Vector3(0, 2.3, 0.02), Vector3(0.6, 0.2, 0.06), Color("4ad07a"), 0, 1.2).say(Vector3(0, 2.3, 0.06), Vector3.ZERO, "OUT", 0.15, Color("ffffff"))
		"sd_ey_pump":
			m.size = Vector3(1.6, 1.3, 1.6)
			m.cyl(Vector3.ZERO, 0.75, 0.75, 0.2, Color("4a5258"), 0, 0, 16).cyl(Vector3(0, 0.2, 0), 0.55, 0.6, 0.8, Color("3a7ab0"), 0, 0, 16).ball(Vector3(0, 1.0, 0), Vector3(0.58, 0.32, 0.58), Color("4a8ac0"), 0, 0, 5, 14)
			m.bar(Vector3(0.5, 0.5, 0), Vector3(1.1, 0.5, 0), 0.16, Color("3a7ab0")).cyl(Vector3(0, 1.3, 0), 0.04, 0.04, 0.2, dark_)
			for k in 8: m.bar(Vector3(cos(TAU * k / 8.0) * 0.2, 1.5, sin(TAU * k / 8.0) * 0.2), Vector3(cos(TAU * (k + 1) / 8.0) * 0.2, 1.5, sin(TAU * (k + 1) / 8.0) * 0.2), 0.03, Color("d84a3a"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: nobody on the tape, " + t)
	var s := g.story
	for k: String in ["sides", "gear"]: G.extra.erase(k)
	var skill: Variant = G.skills.get("sneak", 0.0)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no water works")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if p.path(g.norb.position, p.nearest_free(gate(p))).is_empty(): bad.call("he can't get to the gate")
	Extras.box("purse")["cash"] = 0
	g.set_hour(12.0, true)
	await s.use("@" + HIM)
	if not Sides.on(SIDE.id) or g.place.key == KEY: return bad.call("he went in with no pointer")
	if note().at != "ge_" + NEEDS: bad.call("nothing says where the pointer is")
	Gear.give(NEEDS)
	for i in 12: # he may say not tonight
		if g.place.key != KEY: await s.use("@" + HIM)
	if g.place.key != KEY: return bad.call("he never goes in")
	for e: Person in _eyes: if absf(e.get_child(-1).global_basis.get_scale().y - 1.0) > 0.01: bad.call("a camera hangs under its bracket")
	if g.guards.size() != EYES.size(): bad.call("%d cameras" % g.guards.size())
	var m := g.place
	for k: String in ["pumps", "hall", "chair"]: if m.path(m.spots["in"], m.spots[k]).is_empty(): bad.call("there's no way to the %s" % k)
	for q: Array in STOPS: # nobody's put back where he's seen again at once, whichever way they're looking
		for i in EYES.size():
			var e: Array = EYES[i]
			var d: Vector3 = m.spots[q[0]] - Vector3(e[0], 0, e[1])
			var off := absf(angle_difference(e[2], atan2(d.x, d.z))) - float(e[3])
			if d.length() < e[5] and off < 0.62 and e[3] == 0.0 and m.clear(Vector3(e[0], 0, e[1]), m.spots[q[0]]): bad.call("camera %d never takes its eye off the %s" % [i + 1, q[0]])
	G.skills["sneak"] = 0.0
	if loud(false, true) < 0.5: bad.call("anybody can creep over that floor")
	Gear.give("felt")
	G.skills["sneak"] = Traits.need(GOOD) + 1.0
	if loud(false, true) > (0.5 if Treats.has(Gear.COAT) else 0.62) or loud(false, false) < 1.0: bad.call("the floor doesn't care how good he is")
	G.skills["sneak"] = skill
	await s.use("sd_ey_sign")
	g.norb.position = m.spots.pumps
	tick(g, 0.1)
	if int(sub().get("stop", 0)) != 1: bad.call("he isn't any farther")
	await s.caught()
	if g.norb.position.distance_to(m.spots.pumps) > 0.5: bad.call("he's put back too far")
	await s.use("sd_ey_push")
	_aim(g)
	if not has("turned") or absf(angle_difference(_eyes[STILL].rotation.y, PI)) > 0.1: bad.call("it won't turn")
	g.norb.position = m.spots.chair
	await _evening(g)
	if Sides.at(SIDE.id) != Sides.DONE or g.place.key != "pudding" or g.busy != 0: return bad.call("he isn't out")
	if not g.guards.is_empty(): bad.call("something's still looking")
	for i in 3: await s.use("@" + HIM)
	print("ROBOT and that's only him")
	for k: String in ["sides", "gear"]: G.extra.erase(k)

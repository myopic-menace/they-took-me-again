class_name SdGuard
extends RefCounted
## Four Guards And No Guard. The box factory's guarded all night, and the box factory never hired a guard. Norb buys a uniform and goes
## in as the fifth. The trick here is to be a guard who watches the guards: when they know he's looking they salute, and when they think
## nobody is, they can't help being whoever they are. SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_guard"): saw, said, k, out (undercover.gd), slip {who: 1}, knows {who: 1}, over (only the Sheriff's left), told

const SIDE := {"id": "sd_guard", "n": 4.15, "title": "Four Guards", "sticker": "locked", "ahead": true,
	"lead": "There are four guards on the box factory at night. The Sheriff called the factory. The factory hasn't got a guard. It's got boxes.",
	"truth": "None of them's a guard. The first one only wanted somewhere to be at night. The other three thought the job was open."}
const KEY := "sdboxes"
const FIT := "gu"
const DOOR := "ld_b_door"
const DALE := "Sheriff Buckley"
const LOLLY := "Retired Crossing Guard"
const SUIT := "Man In An Interview Suit"
const SUB := "Substitute Teacher"
const BUS := "Bus Driver Off Duty"
const FACTS := ["Nobody guards a thing that's worth nothing. So if you want people to think it's worth something, stand next to it.", "A badge doesn't have to say anything. I've read a lot of them. Most of them say \"badge\"."]

## Who they are when nobody's looking: [where they walk, what they do, what he writes down, what he could say they are, which is right, what they say to that]
const WHO := {
	LOLLY: [[Vector3(4.0, 0, 3.6), Vector3(9.0, 0, 3.6), Vector3(9.0, 0, 7.4)], ["Hold it. Hold it. ...All right, sweetheart, walk.", "Both ways, hon. Even in here."], "She held up a hand and stopped the traffic. There's no traffic. It's a box factory.",
		["A crossing guard", "A traffic cop", "A choir director"], 0, "...Thirty years, on the corner of Custard and Third. They put in a light."],
	SUIT: [[Vector3(18.0, 0, 3.4), Vector3(18.0, 0, 7.6), Vector3(13.4, 0, 7.6)], ["My greatest strength? Guarding. My greatest weakness? ...Guarding too much.", "Firm handshake. Eye contact. Thank you for seeing me, sir."], "He shook hands with a stack of boxes. He asked it when he'd hear back.",
		["The boss", "A man looking for a job", "A shoe salesman"], 1, "I came in to ask if they were hiring. She said, \"You're late.\" So I stood over there."],
	SUB: [[Vector3(4.0, 0, 11.8), Vector3(4.0, 0, 16.2), Vector3(9.4, 0, 16.2)], ["I'll wait. ...I can wait all night.", "Who can tell me how many sides a box has? Anybody? The box?"], "He told the boxes he'd wait for quiet. They were quiet. He waited anyway.",
		["A librarian", "A judge", "A substitute teacher"], 2, "I only ever get called on Mondays. Here they need somebody every night."],
	BUS: [[Vector3(17.6, 0, 11.6), Vector3(17.6, 0, 16.0), Vector3(12.8, 0, 16.0)], ["Next stop, crates. Crates, next.", "Watch the doors, folks. Move all the way to the back."], "He walked past the crates, and he called the stop. Then he waited for somebody to get off.",
		["A bus driver", "A pilot", "An usher"], 0, "I get off at eight at night, and I'm wide awake. I'd only drive around. I saw a light on."]}

const JOB := {"key": KEY, "clock": "NIGHT SHIFT", "side": "sd_guard", "fit": FIT,
	"busy": {
		"sd_gu_key": ["Turn the watchman's key", "Click. It writes down that I was here. I was. I'd like that on record more often.", "Click. Somebody'll read that, one day, and know I was on time.", "Click. That's a round. I don't know what I'm around."],
		"sd_gu_dock": ["Rattle the big door", "It's locked. I've told it so.", "Still locked. We have an understanding.", "Nobody's come in. I'd have been standing in the way."]},
	"look": {
		"sd_gu_log": {"verb": "Read the logbook", "says": "\"9:00. Nothing.\" \"9:30. Nothing, both ways.\" \"10:00. NOTHING. See me after.\" It's four kinds of handwriting, and it goes back to spring.", "note": "The logbook: four kinds of handwriting. \"Nothing, both ways.\" \"See me after.\"", "again": "\"2:15. Nothing. Running on time.\" They're so PROUD of it."},
		"sd_gu_mugs": {"verb": "Look at the mugs", "says": "Four mugs, on four hooks. They've put their names on. \"GUARD.\" \"GUARD.\" \"GUARD.\" \"GUARD (SUB).\"", "note": "Four mugs. They all say \"GUARD\". One of them says \"(SUB)\".", "again": "There's a fifth hook. It's got tape on it, with no name yet."}},
	"quiz": [
		{"who": LOLLY, "q": "Evening, sir. Are you from the... from the head office?", "a": ["That's right", "What office?", "I'm a tourist"], "right": 0, "yes": [["Norb", "That's right. I'm the head of it."], [LOLLY, "All clear, sir. Both ways."]],
			"no": [[], [["Norb", "What office?"], [LOLLY, "...The one you're from, hon."]], [["Norb", "I'm a tourist."], [LOLLY, "In THAT?"]]]},
		{"who": SUIT, "q": "Sir! Could I ask how I'm doing, sir?", "a": ["You're fired", "Who are you?", "Keep it up"], "right": 2, "yes": [["Norb", "Keep it up."], [SUIT, "Thank you, sir. Is that... is that in writing?"]],
			"no": [[["Norb", "You're fired."], [SUIT, "...From WHAT, sir? I mean. Yes, sir."]], [["Norb", "Who are you?"], [SUIT, "I'm the... Aren't you supposed to KNOW, sir?"]], []]},
		{"who": SUB, "q": "You'll have read the log. When did somebody last take a box?", "a": ["Never. Not one", "Last night", "What's a box?"], "right": 0, "know": "sd_gu_log", "yes": [["Norb", "Never. Not one."], [SUB, "Correct. You may sit down. ...Sir."]],
			"no": [[], [["Norb", "Last night."], [SUB, "Did you read the log, or did you look at the cover?"]], [["Norb", "What's a box?"], [SUB, "It's what's all around you."]]]}],
	"out": [[[BUS, "Hey. You with the badge. What's it say?"], ["Norb", "\"Badge.\""], [BUS, "...Off. Next stop."]], [[LOLLY, "Hold it right there, sweetheart."], ["Norb", "I was just..."], [LOLLY, "Now turn around. And walk."]]]}

static var _t := {} # who: how long he's been watching, and they don't know
static var _hush := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func slips() -> Dictionary: return Undercover.table(JOB, "slip")
static func open() -> bool: return G.hour >= 21.0 or G.hour < 5.0
static func can(p: Place) -> bool: return p.key == "pudding" and SdApron.over() and G.chapter >= 5 and p.things.has(DOOR) and p.get_meta("shops", {}).has("ar")
static func gate(p: Place) -> Vector3: return p.nearest_free(p.things[DOOR].at + Vector3(0, 0, 1.3))


static func note() -> Dictionary:
	if has("over"): return {"hint": "Tell Sheriff Buckley who's guarding the box factory. And from what.", "at": "@" + DALE}
	if not Disguise.has(FIT): return {"hint": "I need a guard's uniform. Leftover War sells old ones, %s. That's Edith's, the army surplus." % Disguise.where(FIT).get_slice(", ", 1), "at": "dg_gu"}
	if G.place == KEY:
		if slips().size() < WHO.size(): return {"hint": "They salute when they see me. So I get behind some boxes, stand still, and watch them when they think nobody's looking. %d of %d." % [slips().size(), WHO.size()], "at": "", "place": KEY}
		return {"hint": "I know what all four of them are. There's a whistle, by the watchman's clock. That ought to get them in one place.", "at": "sd_gu_whistle", "place": KEY}
	return {"hint": "The box factory's in the south, behind Skillet Road. The guards come on at 9 at night, and they go home at 5.", "at": DOOR}


static func got() -> Array:
	var l: Array = ["The factory's got no guards on the books. There are four in the building."]
	for who: String in WHO: if slips().has(who): l.append(WHO[who][2])
	return l + Undercover.notes(JOB)


# ================================================================ the box factory, at night

const STACKS := [[6.4, 5.6, 0], [11.4, 4.2, 1], [15.4, 5.4, 0], [6.6, 9.6, 1], [11.2, 9.8, 2], [15.2, 9.4, 1], [6.6, 13.8, 0], [10.8, 13.4, 1], [15.0, 13.8, 0], [20.2, 9.6, 2], [2.4, 7.6, 2]]


static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 23, 21, Color("0a0806"), 0)
	p.sky = false
	p.tint = Color("5a5a78")
	p.glow = 0.4
	p.tune = "tense"
	p.house("gu", 1, 1, 21, 18, {"roof": "none", "c": "6a5a48", "p": 13})
	p.room("gu", "Pudding Falls Box Company", 1, 1, 21, 18, Color("6a625a"), 1, Color("9a8a70"), 2)
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_gu_" + id, name_, "", {"reach": 1.7}.merged(more, true))
	for i in STACKS.size(): p.put("sd_gu_stack", STACKS[i][0], STACKS[i][1], STACKS[i][2] * 90, {"n": i})
	p.put("table", 11.2, 17.4, 0, {"w": 1.8, "d": 0.9}, u.call("log", "The logbook"))
	p.put("sd_gu_book", 11.2, 17.4, 0, {}, {"free": true})
	p.put("sd_gu_hooks", 13.6, 1.06, 0, {}, u.call("mugs", "Some mugs, on hooks"))
	p.put("sd_gu_clock", 6.4, 1.06, 0, {}, u.call("key", "The watchman's clock"))
	p.put("sd_gu_whistle", 8.0, 1.06, 0, {}, u.call("whistle", "A whistle, on a nail"))
	p.put("sd_gu_dock", 18.4, 1.06, 0, {}, u.call("dock", "The loading door", {"reach": 2.0}))
	p.put("sd_ap_door", 2.6, 18.9, 180, {}, u.call("out", "The way out", {"reach": 1.5}))
	for q: Array in [[6.4, 7.6], [15.6, 7.4], [11.0, 15.4]]: p.put("tube", q[0], q[1], 0, {"lc": "f0e0b0"}, {"free": true})
	p.spots = {"in": Vector3(2.8, 0, 17.6), "table": Vector3(11.2, 0, 16.0)}


static func prop(what: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match what:
		"sd_gu_stack":
			m.size = v.call(1.9, 1.9, 1.3)
			var n := int(o.get("n", 0))
			for i in 7:
				var c := Color("b08a54").darkened(0.05 * ((i + n) % 4))
				var at: Vector3 = [v.call(-0.48, 0.32, 0), v.call(0.48, 0.32, 0.03), v.call(-0.5, 0.95, 0.02), v.call(0.44, 0.92, -0.03), v.call(-0.4, 1.55, 0), v.call(0.5, 1.46, 0.04), v.call(0.1 - 0.2 * (n % 2), 2.02, 0)][i]
				var s: Vector3 = [v.call(0.9, 0.64, 1.15), v.call(0.94, 0.64, 1.1), v.call(0.86, 0.6, 1.0), v.call(0.92, 0.56, 1.06), v.call(0.8, 0.56, 0.9), v.call(0.7, 0.5, 0.84), v.call(0.74, 0.4, 0.7)][i]
				m.box(at, s, c, 0).box(at + v.call(0, 0, s.z / 2.0 + 0.005), v.call(0.09, s.y, 0.01), Color("d8c498"))
		"sd_gu_book": m.box(v.call(0, 0.8, 0), v.call(0.6, 0.03, 0.42), Color("3a4a3a")).box(v.call(-0.14, 0.82, 0), v.call(0.27, 0.02, 0.38), Color("f0ece0")).box(v.call(0.14, 0.82, 0), v.call(0.27, 0.02, 0.38), Color("f0ece0")).bar(v.call(0.36, 0.8, -0.1), v.call(0.42, 0.8, 0.14), 0.012, Color("e8b040"))
		"sd_gu_hooks":
			m.box(v.call(0, 1.62, 0), v.call(1.7, 0.12, 0.05), Color("6a4a30"))
			for i in 5:
				m.box(v.call(-0.68 + i * 0.34, 1.6, 0.05), v.call(0.03, 0.06, 0.08), Color("b0b0b8"))
				if i < 4: m.cyl(v.call(-0.68 + i * 0.34, 1.44, 0.1), 0.085, 0.085, 0.18, Color(["c84a3a", "e8e0d0", "4a7aa8", "5a8a5a"][i]))
				else: m.box(v.call(-0.68 + i * 0.34, 1.74, 0.03), v.call(0.2, 0.08, 0.01), Color("e8e4c8"))
		"sd_gu_clock":
			m.box(v.call(0, 1.5, 0.04), v.call(0.6, 0.8, 0.14), Color("5a4030"))
			m.at(v.call(0, 1.62, 0.12), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.22, 0.22, 0.03, Color("f0ece0")).at()
			m.bar(v.call(0, 1.62, 0.15), v.call(0, 1.78, 0.15), 0.012, Color("2a2a2a")).bar(v.call(0, 1.62, 0.15), v.call(-0.1, 1.6, 0.15), 0.012, Color("2a2a2a")).box(v.call(0, 1.24, 0.13), v.call(0.06, 0.14, 0.03), Color("d8b050"), 0, 0.3)
		"sd_gu_whistle": m.box(v.call(0, 1.72, 0.03), v.call(0.03, 0.03, 0.08), Color("b0b0b8")).bar(v.call(0, 1.7, 0.05), v.call(0.02, 1.42, 0.05), 0.012, Color("c83a3a")).cyl(v.call(0.02, 1.36, 0.06), 0.06, 0.06, 0.09, Color("d8d8e0"), 0, 0.4).box(v.call(0.1, 1.38, 0.06), v.call(0.12, 0.05, 0.07), Color("d8d8e0"), 0, 0.4)
		"sd_gu_dock":
			m.box(v.call(0, 1.25, 0.02), v.call(3.2, 2.5, 0.08), Color("8a7a62"))
			for i in 9: m.box(v.call(0, 0.15 + i * 0.28, 0.07), v.call(3.1, 0.03, 0.02), Color("6a5c48"))
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key != KEY or Game.me == null or has("over") or not open(): return
	_t = {}
	for who: String in WHO:
		Game.me.guard(who, who, WHO[who][0], {"speed": 0.9, "reach": 4.8})
		p.folk[who].wear(Cast.look(who).merged({"hat": "cap", "hat_c": "2c3c68"}, true))


static func wants(id: String) -> bool:
	if id == "@" + DALE: return G.place == "pudding" and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("over"))
	return id == "sd_gu_whistle" and Sides.on(SIDE.id) and slips().size() == WHO.size() and not has("over")


static func verb(id: String) -> String:
	if id == "sd_gu_out": return "Go off duty"
	if id == "sd_gu_whistle": return "Blow the whistle" if slips().size() == WHO.size() and not has("over") else "Look at the whistle"
	return Undercover.verb(id) if id.begins_with("sd_gu_") else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + DALE and Sides.at(SIDE.id) == Sides.WAITING and g.place.key == "pudding":
		await _begin(s)
		return true
	if not id.begins_with("sd_gu_"): return false
	match id:
		"sd_gu_out": await Undercover.leave(g, JOB)
		"sd_gu_whistle":
			if slips().size() < WHO.size() or has("over"): g.bark("It's a whistle. If I blow it, they'll all come. I'd want to know WHO'S coming." if not has("over") else "I've blown it once. It's a big thing, a whistle.")
			else: await _whistle(s)
		_: return await Undercover.use(s, id)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + DALE and Sides.on(SIDE.id) and has("over") and g.place.key == "pudding":
		await _report(s)
		return true
	if g.place.key == KEY and id.begins_with("@") and WHO.has(id.trim_prefix("@")):
		var who := id.trim_prefix("@")
		g.face(g.place.folk[who], g.norb)
		g.bark({LOLLY: "Nothing, sir. Both ways.", SUIT: "Sir. Nothing to report, sir. I'd be happy to expand on that.", SUB: "Nothing. I've got my eye on it.", BUS: "Nothing, sir. We're running on time."}[who], g.place.folk[who])
		return true
	return false


static func door(s: Story, lot: String) -> bool:
	if lot != DOOR or Sides.at(SIDE.id) < Sides.ON: return false
	var g := s.g
	if over() or has("over"):
		g.bark("\"NIGHT WATCH. RING FOR BOXES.\" They've got their own sign now." if over() else "They're on duty in there. For real, this time. Dale's got to hear about it.")
		return true
	if not Disguise.has(FIT):
		g.bark("There's somebody in there. I can hear them being on duty. I'm not going in as me.")
		return true
	if not open() and not await Undercover.till(g, 21.0, "It's shut, and there's nobody in there. The guards come on at 9 at night."): return true
	return await Undercover.enter(g, JOB, "in", 180.0) or true


## Standing still, somewhere they can't see him, and they can be seen.
static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.place.key != KEY or not Sides.on(SIDE.id) or has("over") or g.tied() and not g.robot: return
	_hush -= dt
	for q: Dictionary in g.guards:
		if not is_instance_valid(q.p) or slips().has(q.who): continue
		var to: Vector3 = g.norb.position - q.p.position
		var eyed: bool = to.length() < float(q.reach) + 0.6 and absf(angle_difference(q.p.rotation.y, atan2(to.x, to.z))) < 0.9
		if to.length() < 8.5 and g.norb.speed < 0.3 and not eyed and g.place.clear(q.p.position, g.norb.position): _t[q.who] = float(_t.get(q.who, 0.0)) + dt
		else: _t[q.who] = maxf(0.0, float(_t.get(q.who, 0.0)) - dt * 0.5)
		if float(_t.get(q.who, 0.0)) > 1.6 and _hush <= 0.0 and Disguise.fits(KEY):
			_slip(g, q)
			return


static func _slip(g: Game, q: Dictionary) -> void:
	_hush = 5.0
	slips()[q.who] = 1
	q.wait = maxf(float(q.wait), 3.0)
	q.p.pose = "point" if q.who in [LOLLY, BUS] else "stand"
	g.bark(WHO[q.who][1][slips().size() % 2], q.p)
	Sound.play("clue", -8.0)
	Disguise.busy()
	g.ui.toast("%d of %d" % [slips().size(), WHO.size()], WHO[q.who][2], Color("9ad0c8"))
	G.save()
	await g.wait(2.6)
	if is_instance_valid(q.p) and q.p.pose == "point": q.p.pose = "stand"


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[DALE, "Son. You ever look at the box factory? At night?"], ["Norb", "I look at everything at night."], [DALE, "It's got four guards on it. Good ones. I drive by, and they salute."], ["Norb", "What are they guarding?"], [DALE, "Boxes."], ["Norb", "What's IN them?"],
		[DALE, "Nothing. They're new. So I called up the factory, to say well done. They said, \"What guards?\""], ["Norb", "..."], [DALE, "They've never had one. Not since 1922. They lock up at six and go home."], ["Norb", "So who's in there?"],
		[DALE, "I went to ask. They stood up so straight, I didn't have the heart. And they won't say a thing to a badge."], ["Norb", "They'd say it to ANOTHER guard."], [DALE, "That's what I was thinking. Edith's got an old uniform in her window. It's about your size. It's about everybody's size."]])
	g.loose()
	Sides.begin(g, SIDE.id)


static func _whistle(s: Story) -> void:
	var g := s.g
	g.lock()
	Sound.play("alert", 0.0, 1.8)
	await g.wait(0.5)
	g.guards.clear()
	g.norb.position = g.place.nearest_free(g.place.spots.table)
	g.norb.turn(PI, true)
	var i := 0
	for who: String in WHO:
		var p: Person = g.place.folk[who]
		p.position = g.place.nearest_free(g.norb.position + Vector3(-2.4 + i * 1.6, 0, -2.0))
		p.pose = "stand"
		p.face_to(g.norb.position)
		i += 1
	g.cam(g.norb.position + Vector3(0, 0.6, -1.0), 7.0)
	await g.talk([[SUIT, "Is this the review, sir?"], ["Norb", "Something like that."], [LOLLY, "We'd like to say it's been an honor, working for the company."], ["Norb", "I'm going to go down the line. And I'm going to say what you are."]])
	for who: String in WHO:
		g.face(g.norb, g.place.folk[who])
		while true:
			await g.say("Norb", {LOLLY: "You. With your hand up.", SUIT: "You. You asked a box when you'd hear back.", SUB: "You. You were waiting for the boxes to settle down.", BUS: "And you. You called the stop."}[who])
			var k := await g.ask(WHO[who][3])
			g.hush()
			if k == WHO[who][4]: break
			Sound.play("bonk", -10.0)
			await g.talk([[who, {LOLLY: "No, sir. I'm a guard.", SUIT: "I could LEARN to be, sir.", SUB: "Try again. Think about it first.", BUS: "Wrong bus, sir."}[who]]])
		Undercover.table(JOB, "knows")[who] = 1
		Sound.play("clue", -6.0)
		await g.talk([[who, WHO[who][5]]])
	await g.talk([[LOLLY, "Hold on. Aren't ANY of you guards?"], [SUB, "I thought you were."], [SUIT, "I thought YOU were the boss."], [BUS, "I thought there was a route."], [LOLLY, "I just came in to get out of the rain. In April. Then he walked in, and he said \"Evening,\" so I said \"All clear.\""],
		["Norb", "And you've been guarding it ever since."], [SUIT, "Nobody's taken a single box."], [BUS, "..."], [BUS, "You're firing us, aren't you."], ["Norb", "I'm..."], ["Norb", "I'm not from the company."], [SUB, "Then what ARE you?"], ["Norb", "It's got a badge on it. It says \"badge\"."]])
	await g.wait(0.6)
	await g.talk([[LOLLY, "There's a fifth hook, hon."], ["Norb", "...I saw it."]])
	sub()["over"] = 1
	g.loose()
	Sides.found(g, SIDE.id, "Four people who can't sleep, and a building that needed somebody. The Sheriff's waiting to hear.")
	g.cam_back()
	await Undercover.leave(g, JOB)


static func _report(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[DALE, "Well, son? Who are they?"], ["Norb", "..."]])
	var k := await g.ask(["They're trespassing. All four of them", "They're the best guards in Ohio"])
	g.hush()
	sub()["told"] = k
	await g.talk([[["Norb", "They're trespassing. All four. They've been doing it on time, every night, since April."], [DALE, "Take anything?"], ["Norb", "Turns. They take turns."], [DALE, "..."]],
		[["Norb", "They're the best guards in Ohio. They've got a logbook, Dale. \"Nothing, both ways.\""], [DALE, "But they don't work there."], ["Norb", "That's what's so good about it."]]][k])
	await g.talk([[DALE, "I'd better call the factory."], [DALE, "..."], [DALE, "(Yes, ma'am. Four. No, they'd like to. Every night. ...No, ma'am, for nothing.)"], [DALE, "She says they can have a key. And there's a heater in the back."], ["Norb", "And that's IT?"], [DALE, "She asked if any of them could start Monday. As a real one. Days."], ["Norb", "...There's one who's dressed for it."],
		[DALE, "Here. I've got a bit put by, for informants. I've never had one."]])
	Purse.earn(g, 18, "The Sheriff's informant money. All of it.")
	g.loose()
	Sides.finish(g, SIDE.id)


# ================================================================ a test

static func shots() -> Array: return [[KEY, Vector3(9, 0, 8.4), {}, 22.0], [KEY, "table", {"over": 1}, 22.0]]


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the guards, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("disguise")
	Sides.put(SdApron.SIDE.id, Sides.DONE)
	G.chapter = maxi(G.chapter, 5)
	Disguise.give(g, "st", true)
	g.set_hour(14.0, true)
	await g.go("pudding", "sh_ar_in")
	await g.wait(0.5)
	if not can(g.place): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	await use(s, "@" + DALE)
	if not Sides.on(SIDE.id): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	await s.use(DOOR)
	if G.place == KEY: bad.call("he got in as himself")
	if not g.place.things.has("dg_gu"): return bad.call("there's no uniform for sale")
	var had := Purse.cash()
	Purse.earn(g, 100, "a test")
	s.right = 0
	await s.use("dg_gu")
	if not Disguise.has(FIT) or Purse.cash() != had + 100 - Disguise.price(FIT): return bad.call("he can't buy it")
	if g.place.things.has("dg_gu"): bad.call("it's still for sale")
	s.right = 1
	await s.use(DOOR)
	if G.place == KEY: bad.call("he didn't want to wait")
	s.right = 0
	await s.use(DOOR)
	if G.place != KEY or not open(): return bad.call("he can't get in, at %.1f" % G.hour)
	for t: String in Undercover.amiss(g, JOB): bad.call(t)
	if g.guards.size() != 4: bad.call("there aren't four of them")
	for id: String in JOB.busy.keys() + JOB.look.keys(): await s.use(id)
	for i in JOB.quiz.size():
		s.right = JOB.quiz[i].right
		if not await Undercover.quiz(g, JOB, i): bad.call("question %d" % i)
	for who: String in WHO: # from behind, and from somewhere there is
		var q: Dictionary = g.guards.filter(func(o: Dictionary) -> bool: return o.who == who)[0]
		_hush = 0.0
		for i in 1200:
			if slips().has(who): break
			g.norb.position = g.place.nearest_free(q.p.position - Vector3(sin(q.p.rotation.y), 0, cos(q.p.rotation.y)) * 2.0)
			g.norb.speed = 0.0
			tick(g, 0.05)
			if i % 20 == 0: await g.get_tree().process_frame
		if not slips().has(who): bad.call("%s never slips" % who)
	for who: String in WHO: # and there's somewhere to do it from, all along where they walk
		for at: Vector3 in WHO[who][0]: if g.place.path(g.place.spots["in"], at).is_empty(): bad.call("%s can't get to %s" % [who, at])
	await _whistle_all(s)
	if not has("over") or G.place != "pudding": return bad.call("it doesn't end")
	s.right = 1
	await s.use("@" + DALE)
	if not over() or g.busy != 0: bad.call("it isn't over")
	Disguise.put_on(g, "")
	G.follow = ""
	print("ROBOT all clear, both ways")


## The robot only knows one right answer at a time, so it tries them all.
static func _whistle_all(s: Story) -> void:
	s.right = -1
	await s.use("sd_gu_whistle")

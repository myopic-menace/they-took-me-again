class_name SdHour
extends RefCounted
## One Hour Owed. The middle school calls Norb's name over the loudspeaker: he's still got an hour of detention left, from when he was twelve, for
## ringing the bell. He never rang it. So he sits down with everybody else who owes one, and passes notes. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_hour"): n (how many notes have come back, 0 to 4), no (how often he's blamed the wrong one), k (looks since).

const SIDE := {"id": "sd_hour", "n": 10.5, "title": "One Hour Owed", "sticker": "wanted",
	"lead": "The middle school called my name, on a LOUDSPEAKER, in front of the whole street. I'm thirty four. They say I owe them an hour.",
	"truth": "I did the hour. I was on the other side of the desk. It's a lot LONGER from there."}
const MISS := "Mrs. Crisp"
const HORN := "The Loudspeaker"
const NAMES := {MISS: "f0b8a0", HORN: "e8d890"}
const LOOKS := {MISS: {"skin": "e4b898", "hair": "b8743a", "hair_style": "bun", "top": "8a4a3a", "legs": "4a4038", "glasses": "2a2a2a", "tall": 0.98}}
const FACTS := ["School bells used to be rung by hand, by whichever kid was the most trusted. I'd have been so GOOD at it.", "There are schools with thirteen on the clock. It's a misprint. They still have to stay till three.",
	"Chalk's made of very small sea creatures. So everything I ever learned was written in shrimp."]
const SPEAKER := [338.8, 206.4]
const DESK := [334.4, 217.4]
const BOARD := [335.8, 213.5]
const AS := ", owing an hour" # so that they can be somewhere else as well
const CLASS := [["Brad", 336.2, 217.4], ["Officer Tweed", 338.0, 217.4], ["Man With A Ladder", 339.8, 217.4], ["Regular Steve", 338.9, 219.2]]
## [what he asks, who it's for, what he gets back, what he makes of it, for his page]
const NOTES := [
	["WHO RANG THE BELL? (CHECK ONE.)", "Brad", "\"not me. i was gonna copy off you. but we never even got the test. what was it on\"", "There was a test? Nobody ever gave us a test. We just SAT there. And then the bell rang.", "Brad: there was going to be a big spelling test. They never got it."],
	["DID ANYBODY LEAVE THE ROOM?", "Officer Tweed", "\"I was Door Monitor. I've still got the log. MISS FRYE, OUT, 10:02. BELL, 10:10. MISS FRYE, IN, 10:11. She was out of breath.\"", "He was twelve. He wrote it in pen.", "Officer Tweed was Door Monitor. Miss Frye went out at 10:02, and the bell rang at 10:10."],
	["WHERE'S MISS FRYE NOW?", "Man With A Ladder", "\"I did her roof. She married one of the Crisps.\"", "One of the Crisps.", "Miss Frye got married. The man with the ladder did the roof. It's a Crisp roof."],
	["AND WHAT DID YOU DO?", "Regular Steve", "\"I WAS NOT AT THIS SCHOOL. I SAW THE CHAIRS. I AM VERY SORRY FOR WHAT I DID. PLEASE TELL ME WHAT IT WAS.\"", "He just wanted to JOIN in.", "Regular Steve isn't from here. He saw the chairs, and he felt guilty."],
]
const BLAME := ["It was Brad.", "It was Steve. He's sorry.", "It was Miss Frye."]
const WRONG := [
	[["Norb", "It was Brad."], ["Brad", "Dude."], [MISS, "Bradley had his hand in a jar at the time, Norbert. It took three of us."], ["Brad", "There was a marble."], ["Norb", "...I withdraw the Brad."]],
	[["Norb", "It was Steve. He's sorry."], ["Regular Steve", "I AM."], [MISS, "Did you go to this school, dear?"], ["Regular Steve", "NOT YET."], ["Norb", "...I withdraw the Steve."]],
]
const AFTER := ["\"PLUNKETT, N. ONE HOUR. PAID.\" It's on the sign. For the whole street.", "It's quiet. She's got it switched off. I said \"testing\" at it, and somebody in there said \"NO, Norbert.\""]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func done() -> int: return int(sub().get("n", 0))
static func day() -> bool: return G.hour >= 8.0 and G.hour < 20.0


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.things.has("cv_mid_gate") and [[SPEAKER[0], SPEAKER[1] + 0.8], [DESK[0], DESK[1] + 1.0]].all(func(q: Array) -> bool: return p.nearest_free(Vector3(q[0], 0, q[1])).distance_to(Vector3(q[0], 0, q[1])) < 1.2)


static func note() -> Dictionary:
	if done() == 4: return {"hint": "No test. Out at 10:02. The bell, at 10:10. And a roof. I know who rang it. I'm going to sit down, and put my HAND up.", "at": "sd_ho_desk"}
	return {"hint": "My desk's on the grass, across from the middle school. Somebody sitting there knows who rang that bell. (By day. %d of 4.)" % done() if done() > 0 else "I never rang that bell. There's a desk on the grass, across from the middle school, with my name scratched in it. (By day.)", "at": "sd_ho_desk"}


static func got() -> Array:
	var l: Array = ["\"PLUNKETT, N. Rang the bell in the middle of a test. ONE HOUR.\" It's in the book. I never TOUCHED it."]
	for i in done(): l.append(NOTES[i][4])
	return l


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	if not p.things.has("sd_ho_horn"): p.put("sd_ho_horn", SPEAKER[0], SPEAKER[1], 0, {}, {"id": "sd_ho_horn", "name": "A loudspeaker", "reach": 1.6})
	var on := Sides.on(SIDE.id)
	if on and not p.things.has("sd_ho_desk"):
		p.put("sd_ho_desk", DESK[0], DESK[1], 0, {}, {"id": "sd_ho_desk", "name": "A desk, with N.P. on it", "reach": 1.4})
		for c: Array in CLASS: p.put("sd_ho_desk", c[1], c[2], 0, {}, {"id": "sd_ho_d" + c[0], "name": "A desk", "reach": 0.1})
		p.put("sd_ho_board", BOARD[0], BOARD[1], 0, {}, {"id": "sd_ho_board", "name": "A blackboard", "reach": 1.2})
	var sat: bool = on and day() and G.special == ""
	if sat and not p.folk.has(MISS):
		p.person(MISS, BOARD[0] + 1.6, BOARD[1] + 0.7, 0)
		for c: Array in CLASS:
			var q := p.person(c[0], c[1], c[2] + 0.12, 180, "sit", c[0] + AS)
			p.things["@" + q.who].name = c[0]
	elif not sat and p.folk.has(MISS) and Game.me.busy == 0: _empty(p)


static func _empty(p: Place) -> void:
	p.drop(MISS)
	for c: Array in CLASS: p.drop(c[0] + AS)


static func _clear(p: Place) -> void:
	_empty(p)
	for id: String in ["sd_ho_desk", "sd_ho_board"] + CLASS.map(func(c: Array) -> String: return "sd_ho_d" + c[0]): p.remove(id)


static var _t := 0.0
static var _calls := 0

static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0 or g.norb == null or g.place == null or g.place.key != "pudding" or g.busy > 0: return
	_t = 1.0
	if Sides.on(SIDE.id): people(g.place)
	if Sides.at(SIDE.id) != Sides.WAITING or not g.place.things.has("sd_ho_horn") or g.robot or not day(): return
	var far := g.norb.position.distance_to(Vector3(SPEAKER[0], 0, SPEAKER[1]))
	if far > 26.0: return
	_t = 9.0
	Sound.play("static", -16.0)
	g.bark(["NORBERT PLUNKETT TO THE FRONT GATE.", "PLUNKETT, NORBERT. I CAN SEE YOU.", "THE BOY IN THE HAT. YES. YOU."][_calls % 3], g.place.things.sd_ho_horn.get("node"))
	_calls += 1


static func verb(id: String) -> String: return {"sd_ho_horn": "Report to it" if Sides.at(SIDE.id) == Sides.WAITING else "Listen", "sd_ho_desk": "Put a hand up" if done() == 4 else "Sit down", "sd_ho_board": "Read it"}.get(id, "")
static func wants(id: String) -> bool: return id == "sd_ho_horn" and Sides.at(SIDE.id) == Sides.WAITING or id == "sd_ho_desk" and Sides.on(SIDE.id)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_ho_horn":
		if Sides.at(SIDE.id) == Sides.WAITING:
			if day(): await _begin(s)
			else: g.bark("It's a loudspeaker. It's off. It's got a LOOK about it.")
		elif Sides.at(SIDE.id) == Sides.DONE:
			g.bark(AFTER[mini(int(sub().get("k", 0)), 1)])
			sub()["k"] = int(sub().get("k", 0)) + 1
		else: g.bark("It's humming. It KNOWS I'm here.")
	elif id == "sd_ho_board": g.bark("\"I WILL NOT RING THE BELL.\" A hundred times. She's numbered them.")
	elif id == "sd_ho_desk":
		if not g.place.folk.has(MISS): g.bark("Nobody's here. I could just leave. ...It's still got my name on it.")
		elif done() == 4: await _hand_up(s)
		else: await _pass(s)
	elif id.begins_with("sd_ho_"): return true
	elif id == "@" + MISS: await g.talk([[MISS, "Sit down, Norbert."], ["Norb", "I've got a few questions."], [MISS, "Sitting down, they're quieter."]])
	elif id.ends_with(AS): g.bark(Fresh.of({"Brad": ["This desk's like a KEYCHAIN, dude.", "She called me Bradley. I got chills."], "Officer Tweed": ["I came straight here, sir. I left the car running.", "I've been waiting for this call for twenty two years."],
		"Man With A Ladder": ["They made me leave the ladder at the front.", "I never did hand in my volcano."], "Regular Steve": ["I LOVE BEING IN TROUBLE.", "I HAVE SAT DOWN CORRECTLY."]}[id.trim_prefix("@").trim_suffix(AS)]), g.place.folk[id.trim_prefix("@")])
	else: return false
	return true


# ================================================================ the scenes

static func _begin(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.talk([[HORN, "NORBERT PLUNKETT. STAND UP STRAIGHT."], ["Norb", "I'm thirty four."], [HORN, "THEN YOU'VE HAD TIME TO PRACTICE."]])
	var at := p.nearest_free(Vector3(SPEAKER[0] - 1.6, 0, SPEAKER[1] + 0.2))
	Sound.play("creak")
	p.person(MISS, at.x, at.z, 60)
	g.face(p.folk[MISS], g.norb)
	g.face(g.norb, p.folk[MISS])
	await g.wait(0.5)
	await g.talk([[MISS, "Vice Principal Crisp. The old detention book has to be signed off, every line. There are four of you who never finished."], ["Norb", "Never finished what?"], [MISS, "\"Plunkett, N. Seventh grade. Rang the bell in the middle of a test. One hour.\""],
		["Norb", "I didn't ring it! I said so at the TIME!"], [MISS, "Everybody says so at the time."], ["Norb", "Nobody ever found out who DID!"], [MISS, "..."], [MISS, "It's an hour, Norbert. The room's being painted, so you'll all be on the grass."]]
		+ ([["Norb", "There's SNOW on the grass."], [MISS, "Then nobody will be tempted to nap."]] if Seasons.white(p) else []) + [
		["Norb", "What if I just go home?"], [MISS, "It goes on your permanent record."], ["Norb", "..."], ["Norb", "(There IS one. I knew it.)"]])
	p.drop(MISS)
	Sides.begin(g, SIDE.id)
	people(p)
	g.loose()


static func _seat(g: Game, on: bool) -> void:
	var p := g.place
	if on:
		g.norb.position = Vector3(DESK[0], 0, DESK[1] + 0.12)
		g.norb.turn(PI, true)
		g.norb.pose = "sit"
		g.cam(Vector3(337.2, 0.4, 216.4), 8.0)
	else:
		g.norb.pose = "stand"
		g.norb.position = p.nearest_free(Vector3(DESK[0], 0, DESK[1] + 1.1))
		g.cam_back()


static func _pass(s: Story) -> void:
	var g := s.g
	var p := g.place
	var i := done()
	g.lock()
	_seat(g, true)
	var miss: Person = p.folk[MISS]
	miss.turn(PI, true)
	await g.wait(0.5)
	if i == 0 and not sub().has("sat"):
		await g.talk([["Norb", "It's the same desk. It's got \"N.P.\" on it. ...And under that, it's got \"NO TALKING.\" I wrote that myself."], [MISS, "No talking."], ["Norb", "(So we'll do it the old way.)"]])
		sub()["sat"] = 1
	var n := await g.play(Pass.new({"n": i}))
	if n <= 0.0:
		_seat(g, false)
		miss.turn(0.0)
		await g.talk([["Norb", "May I be excused?"], [MISS, "You may be excused. You may not be finished."]])
		g.loose()
		return
	Sound.play("paper")
	if i == 3: await g.talk([["Norb", "(She passed it on. Is she ALLOWED to do that?)"]])
	await g.talk([[NOTES[i][1], NOTES[i][2]], ["Norb", "(%s)" % NOTES[i][3]]])
	sub()["n"] = i + 1
	miss.turn(0.0)
	_seat(g, false)
	g.loose()
	Sides.found(g, SIDE.id, ["There was a test. Nobody ever GOT it.", "Miss Frye went out at 10:02. The bell rang at 10:10.", "Miss Frye married a Crisp.", "That's everybody. I know who rang it. I'm going to put my HAND up."][i])


static func _hand_up(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	_seat(g, true)
	var miss: Person = p.folk[MISS]
	miss.turn(0.0)
	await g.wait(0.5)
	g.norb.pose = "cheer" # as near as he gets to a hand up
	await g.wait(0.6)
	g.norb.pose = "sit"
	await g.talk([[MISS, "Yes, Norbert?"], ["Norb", "I know who rang the bell."]] if not sub().has("no") else [[MISS, "Yes, Norbert. AGAIN."]])
	var i := await g.ask(BLAME)
	if g.robot and sub().has("no"): i = 2
	g.hush()
	if i != 2:
		sub()["no"] = int(sub().get("no", 0)) + 1
		await g.talk(WRONG[i])
		_seat(g, false)
		g.loose()
		return
	await g.talk([["Norb", "It was Miss Frye."], [MISS, "..."], ["Norb", "There was a big test. And nobody ever got it. She went out at 10:02. And at 10:10 there's a BELL, and everybody's on the grass."], [MISS, "And where's Miss Frye now, Norbert?"], ["Norb", "She married a Crisp."]])
	Sound.play("clue")
	for c: Array in CLASS: g.face(p.folk[c[0] + AS], miss)
	await g.wait(0.6)
	await g.talk([["Everybody", "Ooooooooh."], [MISS, "..."], [MISS, "It was my first week. There were thirty of you, all sharpening. And I'd left the test on the bus."], [MISS, "So I rang the bell. And you all ran outside, and it was the loveliest morning."],
		["Norb", "You wrote down ME!"], [MISS, "You were standing right next to it. You were having your lunch."], ["Officer Tweed", "At ten past ten, sir?"], ["Norb", "I ate with the bell. We had an understanding."], [MISS, "You'd given it a name."], ["Norb", "...Belinda."], ["Norb", "Belinda wouldn't go off for nothing. I TOLD them that."],
		["Norb", "But if you KNEW, why did you call me back?"], [MISS, "I got to your line, and I couldn't sign it. Twenty two years, I've been meaning to say so."], [MISS, "I got as far as the loudspeaker. And then I said it was an hour."], [MISS, "I did rather hope somebody would put a hand up."],
		["Norb", "That's ONE HOUR, Miss Frye."], [MISS, "...That's fair."]])
	await g.ui.fade(1.0, 0.4)
	for c: Array in CLASS: p.drop(c[0] + AS)
	miss.position = Vector3(DESK[0], 0, DESK[1] + 0.12)
	miss.turn(PI, true)
	miss.pose = "sit"
	g.norb.pose = "stand"
	g.norb.position = p.nearest_free(Vector3(BOARD[0] - 1.6, 0, BOARD[1] + 1.0))
	g.face(g.norb, miss)
	g.cam(Vector3(335.6, 0.4, 216.0), 6.5)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.6)
	await g.talk([["Norb", "Everybody else can go. Class dismissed. I've waited twenty two years to say that."], ["Norb", "And I'm going home."], [MISS, "Somebody's got to watch me, Norbert."], ["Norb", "...For how long?"], [MISS, "It's an hour. It's in the book."]])
	await g.ui.fade(1.0, 0.5)
	await g.wait(0.5)
	g.ui.fade(0.0, 0.5)
	g.norb.pose = "bored"
	await g.wait(1.0)
	await g.talk([["Norb", "Is that clock stopped?"], [MISS, "It's been four minutes."], ["Norb", "..."]])
	miss.pose = "cheer"
	await g.wait(0.7)
	miss.pose = "sit"
	await g.talk([["Norb", "YES, Miss Frye?"], [MISS, "Can I ring the bell?"], ["Norb", "ONE time."]])
	g.norb.pose = "stand"
	for i_ in 3:
		Sound.play("bell", -2.0)
		await g.wait(0.45)
	await g.wait(0.8)
	await g.ui.fade(1.0, 0.4)
	_clear(p)
	g.norb.position = p.nearest_free(Vector3(BOARD[0], 0, BOARD[1] + 1.6))
	g.cam_back()
	Sides.finish(g, SIDE.id)
	g.ui.fade(0.0, 0.5)
	g.loose()
	Purse.earn(g, 15, "From Mrs. Crisp. \"For lunch. Have it with whoever you LIKE.\"")


# ================================================================ passing notes

class Pass extends Mini:
	## She's writing on the board. Hold the button, and the note goes along the row. When the chalk stops, let go, because she may turn around.
	const NEED := 7.2 # seconds of passing, all told
	const CAUGHT := ["She's reading it out. \"'Who rang the bell?' You've spelled 'bell' with a hat on it.\"", "She's reading it out. \"'Did anybody leave?' Nobody's leaving NOW, Norbert.\"", "She's reading it out. \"'Where's Miss Frye?' ...Eyes FRONT.\"", "She's kept that one. She's put it in a drawer. There's a drawer."]
	const OVER_HERE := ["\"AND WHAT DID YOU DO?\"", "The chalk's stopped...", "She's coming over.", "She's got it. She's READING it.", "She's... passed it on."] # the last one
	const LINES := ["I WILL NOT RING THE BELL.", "I WILL NOT EAT WITH THE BELL.", "THE BELL IS NOT A PERSON.", "I WILL NOT PASS NOTES."]
	enum Doing {WRITE, HUSH, LOOK}
	var n := 0
	var doing := Doing.WRITE
	var left := 2.4
	var along := 0.0
	var on := false # he's passing it, just now
	var seen := 0.0
	var caught := 0
	var told := 0.0
	var wrote := 0.0
	var kind := 1.0
	var sent := 0.0
	var part := 0 # how far along the last one is, and since when
	var stage_t := 0.0
	var miss_x := 522.0

	func helped() -> void: kind = 0.7
	func begin() -> void:
		n = int(o.get("n", 0))
		if Settings.easy: kind = 0.75

	func hold() -> bool:
		return Input.is_action_pressed("g_use") or Input.is_action_pressed("g_right") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void:
		if ended: return
		if sent > 0.0:
			sent += dt
			if sent > 0.9 and is_inside_tree(): end(clampf(1.0 - caught * 0.2, 0.2, 1.0))
			return
		if n == 3:
			_walk(dt)
			return
		told = maxf(0.0, told - dt)
		if not robot: on = hold() and t > 0.5 and told <= 1.6
		left -= dt
		if doing == Doing.WRITE:
			wrote += dt
			if fmod(wrote, 0.34) < dt: Sound.play("tick", -20.0)
		if left <= 0.0: _next()
		if on and doing != Doing.LOOK: along += dt / NEED
		seen = maxf(0.0, seen + (dt if on and doing == Doing.LOOK else -dt * 0.5))
		if seen > 0.2 / kind:
			seen = 0.0
			caught += 1
			told = 3.4
			along = maxf(0.0, along - 0.3)
			Sound.play("bonk", -6.0)
		if along >= 1.0:
			sent = 0.01
			Sound.play("good", -4.0)

	## The last one. She turns around, and she comes over, and she takes it. And then she passes it on.
	func _walk(dt: float) -> void:
		stage_t += dt
		var was := part
		for i in 4: if stage_t > [1.6, 2.3, 4.2, 6.6][i]: part = i + 1
		doing = [Doing.WRITE, Doing.HUSH, Doing.LOOK, Doing.LOOK, Doing.LOOK][part]
		if part == 0: wrote += dt
		along = minf(0.42, stage_t * 0.2) if part < 4 else minf(1.0, along + dt * 0.45)
		miss_x = lerpf(522.0, 440.0, smoothstep(2.4, 4.0, stage_t)) if part < 4 else lerpf(440.0, 706.0, along * 1.72 - 0.72)
		if part != was and part in [1, 3]: Sound.play("tick" if part == 1 else "paper", -8.0)
		if along >= 1.0:
			sent = 0.01
			Sound.play("good", -4.0)

	## The chalk always stops before she turns. Sometimes it stops and she doesn't.
	func _next() -> void:
		match doing:
			Doing.WRITE:
				doing = Doing.HUSH
				left = lerpf(0.62, 0.48, n / 3.0) / kind
			Doing.HUSH:
				if randf() < 0.28 + n * 0.05:
					doing = Doing.WRITE
					left = randf_range(0.7, 1.5)
				else:
					doing = Doing.LOOK
					left = randf_range(0.9, 1.9)
			_:
				doing = Doing.WRITE
				left = randf_range(1.3, 2.9) - n * 0.15

	func auto() -> void: on = doing == Doing.WRITE

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif not e.is_action("g_use") and not e.is_action("g_right"): return
		get_viewport().set_input_as_handled()

	var room: Scenery
	var desk: Scenery
	var chair: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(832, 346), 190, {"tilt": 16.0})
		room.wall(Color("c8d0a8"), 0, Color("7a8a5a")).ground(Color("b89468"), 1)
		room.panel(Rect2(150, 12, 532, 128), Color("6a4a30"), 1, 0.06).panel(Rect2(158, 20, 516, 112), Color("2c4438"), 0, 0.09).panel(Rect2(158, 134, 516, 7), Color("8a6440"), 1, 0.2)
		for i in 3: room.m.bar(room.wall_at(220 + i * 40, 132, 0.18), room.wall_at(232 + i * 40, 132, 0.18), 0.025, Color("f4f0e8"))
		for x: float in [74.0, 758.0]:
			room.panel(Rect2(x - 52, 18, 104, 104), Color("f0ece0"), 0, 0.05).panel(Rect2(x - 45, 25, 90, 90), Color("a8d8f0"), 0, 0.07, 0.4).panel(Rect2(x - 2, 25, 4, 90), Color("f0ece0"), 0, 0.09).panel(Rect2(x - 45, 68, 90, 4), Color("f0ece0"), 0, 0.09)
		for i in 13: room.m.box(room.wall_at(162 + i * 42, 3, 0.05), Vector3(0.4, 0.16, 0.02), [Color("d85a5a"), Color("e8c04a"), Color("5aa8c8"), Color("7ab86a")][i % 4])
		var b := Kit.Mesher.new().box(Vector3(0, 0.84, 0), Vector3(1.36, 0.09, 0.62), Color("c89a5a"), 1).box(Vector3(0, 0.7, 0), Vector3(1.2, 0.2, 0.5), Color("8a9298"))
		for x: float in [-0.56, 0.56]: b.bar(Vector3(x, 0, 0.2), Vector3(x, 0.8, 0.2), 0.03, Color("6a7278")).bar(Vector3(x, 0, -0.2), Vector3(x, 0.8, -0.2), 0.03, Color("6a7278"))
		desk = Scenery.alone(self, Kit.show(b.done()), Vector2(140, 100), {"tilt": 16.0})
		b = Kit.Mesher.new().soft(Vector3(0, 0.62, 0), Vector3(0.94, 0.34, 0.08), 0.04, Color("4a7a9a")).box(Vector3(0, 0.3, -0.24), Vector3(0.84, 0.07, 0.5), Color("4a7a9a"))
		for x: float in [-0.36, 0.36]: b.bar(Vector3(x, 0, 0.02), Vector3(x, 0.72, 0), 0.03, Color("8a9298"))
		chair = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 80), {"tilt": 16.0})

	func _draw() -> void:
		frame("PASS IT ON", "Hold %s to pass it. Let go when the chalk stops" % Controls.key("use") if part < 2 else "")
		var a := area.position + Vector2(24, 62)
		if room == null: _room()
		room.show(self, a)
		for i in 4: # what she's written so far
			var k := clampi(int(wrote * 7.0) - i * 26, 0, 26)
			text(a + Vector2(176, 46 + i * 25), LINES[(i + n) % 4].left(k), 18, Color("e8ece0"), Kit.hand)
		if part < 2: _miss(a + Vector2(522, 176))
		var from := Vector2(96, 262)
		var to := Vector2([330.0, 500.0, 670.0, 756.0][n], 262)
		var pal := [Color("2a2a2e"), Color("e8e8ee"), Color("3a4a78"), Color("e8e4dc"), Color("c8a878")]
		for i in 5:
			var x: float = [96.0, 266.0, 436.0, 606.0, 756.0][i]
			_kid(a + Vector2(x, 262), pal[i], i, on and doing != Doing.LOOK)
		var at := a + from.lerp(to, along) + Vector2(0, 26 - absf(sin(along * 14.0)) * (22.0 if on else 6.0))
		draw_set_transform(at, sin(along * 30.0) * 0.25)
		draw_rect(Rect2(-17, -11, 34, 22), Color("fdf8e8"))
		draw_line(Vector2(-17, -11), Vector2(0, 3), Color("c8c0a8"), 2)
		draw_line(Vector2(17, -11), Vector2(0, 3), Color("c8c0a8"), 2)
		draw_set_transform(Vector2.ZERO)
		if part >= 2: _miss(a + Vector2(miss_x, 176 + 70.0 * smoothstep(2.4, 4.0, stage_t)))
		if doing == Doing.LOOK and n < 3: draw_colored_polygon(PackedVector2Array([a + Vector2(522, 120), a + Vector2(0, 330), a + Vector2(832, 330)]), Color(1, 0.85, 0.5, 0.16 if not on else 0.4))
		draw_rect(Rect2(a + Vector2(0, 356), Vector2(832, 60)), Color("1c1f20"))
		if told > 0.0: middle(a + Vector2(416, 394), CAUGHT[n] if caught == 1 else CAUGHT[3], fit(Kit.hand, CAUGHT[n] if caught == 1 else CAUGHT[3], 23, 800), Color("ffb08a"), Kit.hand)
		elif sent > 0.0: middle(a + Vector2(416, 394), "%s's got it." % ["Brad", "Officer Tweed", "The man with the ladder", "Steve"][n], 24, UI.GREEN, Kit.hand)
		elif n == 3: middle(a + Vector2(416, 394), OVER_HERE[part], 24, UI.TEXT if part < 4 else UI.GREEN, Kit.hand)
		else: middle(a + Vector2(416, 394), ["\"%s\"" % NOTES[n][0], "The chalk's stopped...", "She's looking."][doing], 24, [UI.TEXT, Color("ffe08a"), Color("ff7a5a")][doing], Kit.hand)

	## Mrs. Crisp, from the back, or not.
	func _miss(c: Vector2) -> void:
		var look := doing == Doing.LOOK
		var arm := c + Vector2(-48, -78 + sin(wrote * 18.0) * 9.0) if doing == Doing.WRITE else c + Vector2(-46, -70) if doing == Doing.HUSH else c + Vector2(-40, -14)
		Dolls.draw(self, MISS, c + Vector2(0, 62), 1.25, {"turn": 0.0 if look else 180.0, "lids": 1.0, "left": arm, "walk": 0.0})

	## One of them, from behind, at a desk that's too small.
	func _kid(c: Vector2, coat: Color, i: int, lean: bool) -> void:
		var tilt := sin(t * 7.0 + i) * 3.0 if lean else 0.0
		desk.stand(self, c + Vector2(0, 66))
		var who: Variant = ["Norb", "Brad", "Officer Tweed", {"skin": "a87450", "hair": "2a2422", "beard": "full", "top": coat.to_html(false), "hat": "cap", "hat_c": "f0ece4", "belly": 0.5}, "Regular Steve"][i]
		Dolls.bust(self, who, c + Vector2(tilt, -42), 20.0, {"turn": 180.0, "clip": Rect2(c + Vector2(-90, -140), Vector2(180, 196))})
		chair.stand(self, c + Vector2(0, 82))


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_ho_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_ho_horn":
			m.size = Vector3(0.4, 3.2, 0.4)
			m.cyl(Vector3.ZERO, 0.06, 0.05, 3.0, Color("8a9096"), 0, 0, 8)
			for x: float in [-1.0, 1.0]:
				m.at(Vector3(0.12 * x, 2.86, 0.06), Vector3(78, 32 * x, 0)).cyl(Vector3.ZERO, 0.07, 0.27, 0.42, Color("b8bcb4"), 0, 0, 12).at()
			m.box(Vector3(0, 1.45, 0.07), Vector3(0.3, 0.36, 0.09), Color("5a6468"))
		"sd_ho_desk":
			m.size = Vector3(0.9, 0.8, 0.9)
			m.box(Vector3(0, 0.44, 0.12), Vector3(0.44, 0.04, 0.4), Color("3a6a8a")).box(Vector3(0, 0.74, 0.31), Vector3(0.42, 0.28, 0.035), Color("3a6a8a"))
			for x: float in [-0.19, 0.19]: for z: float in [-0.04, 0.3]: m.bar(Vector3(x, 0, z), Vector3(x, 0.44, z), 0.016, Color("a0a6aa"))
			m.box(Vector3(0.0, 0.7, -0.34), Vector3(0.62, 0.035, 0.34), Color("d8b078")).bar(Vector3(0.27, 0.42, 0.1), Vector3(0.27, 0.69, -0.3), 0.018, Color("a0a6aa"))
		"sd_ho_board":
			m.size = Vector3(2.4, 1.9, 0.4)
			for x: float in [-1.0, 1.0]: m.bar(Vector3(x, 0, 0.1), Vector3(x, 1.9, 0), 0.03, Color("6a4a30"))
			m.box(Vector3(0, 1.3, 0.02), Vector3(2.2, 1.1, 0.05), Color("6a4a30")).box(Vector3(0, 1.3, 0.05), Vector3(2.06, 0.98, 0.02), Color("2c4438"))
			for i in 4: m.say(Vector3(0, 1.64 - i * 0.22, 0.065), Vector3.ZERO, "I WILL NOT RING THE BELL.", 0.12, Color("e8ece0"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the hour, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("the desks won't go on the grass")
		print("ROBOT no school today")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	for q: Array in [SPEAKER, DESK]: if p.path(g.norb.position, p.nearest_free(Vector3(q[0], 0, q[1] + 1.0))).is_empty(): bad.call("he can't get to %s" % [q])
	g.norb.position = p.nearest_free(Vector3(SPEAKER[0], 0, SPEAKER[1] + 1.2))
	await s.use("sd_ho_horn")
	if not Sides.on(SIDE.id) or not p.folk.has(MISS): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	await s.use("@" + MISS)
	for c: Array in CLASS: await s.use("@" + c[0] + AS)
	await s.use("sd_ho_board")
	for i in 4:
		note()
		await s.use("sd_ho_desk")
	if done() != 4: return bad.call("the notes aren't getting through")
	note()
	for i in 4: if Sides.on(SIDE.id): await s.use("sd_ho_desk")
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
	if p.folk.has(MISS) or p.things.has("sd_ho_desk"): bad.call("they're all still there")
	await s.use("sd_ho_horn")
	if g.busy != 0 or g.norb.pose != "stand": bad.call("he's stuck")
	for how in 3: # somebody a bit slow, somebody who never lets go, and somebody who never starts
		var worst := 0
		for go in 8:
			var m := Pass.new({"n": go % 3})
			m.robot = true
			m.begin()
			var late: Array = []
			var time := 0.0
			while m.sent <= 0.0 and time < 90.0:
				late.append(m.doing == Pass.Doing.WRITE)
				m.on = how == 1 or how == 0 and late.size() > 17 and late[-17]
				m.step(0.02)
				time += 0.02
			if how == 0:
				if time >= 90.0: bad.call("the note never gets there")
				worst = maxi(worst, m.caught)
			else: worst += m.caught if how == 1 else int(m.sent > 0.0)
			m.free()
		if how == 0 and worst > 1: bad.call("somebody who's paying attention gets caught %d times" % worst)
		if how == 1 and worst < 12: bad.call("he can just hold the button")
		if how == 2 and worst > 0: bad.call("it passes itself")
		print("ROBOT caught ", worst)
	var last := Pass.new({"n": 3})
	last.robot = true
	last.begin()
	for i in 600: last.step(0.02)
	if last.sent <= 0.0 or last.caught > 0: bad.call("she's kept the last one")
	last.free()
	print("ROBOT one time")
	G.extra.erase("sides")

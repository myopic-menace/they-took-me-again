class_name SdOwls
extends RefCounted
## Night People. Four of them are only about after dark, one to a night, and each has a small thing that needs doing there and then:
## a bus driver, a statue, a nurse and a baker. Once he's seen to all four they go on turning up by turns. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_owls"): k (whose turn it is), told (he's asked, this one), night (the last one he saw to somebody), and for each of them
## seen (the driver: what he's looked at), lamps (the baker: how many woke up), done {step: 1}, spent {step: when they'll be asleep again}, met {who: how often he's talked to them since}.

const SIDE := {"id": "sd_owls", "n": 1.3, "long": true, "title": "Night People", "sticker": "eye",
	"lead": "Some people are only here when I am. After nine, when it's dark. There's one a night, and they all need something.",
	"truth": "A driver, a statue, a nurse and a baker. I thought I was the only one on nights. I've been on a shift this whole time."}
const DRIVER := "Bus Driver Off Duty"
const STATUE := "Living Statue"
const NURSE := "Night Nurse"
const BAKER := "Baker On The Early Shift"
const WHO := [DRIVER, STATUE, NURSE, BAKER]
const LOOKS := {STATUE: {"skin": "a87a44", "hair": "8a6236", "hair_style": "short", "top": "b08048", "coat": "94683a", "legs": "7a5630", "shoes": "6a4a28", "hat": "cap", "hat_c": "94683a", "tall": 1.02}}
const NAMES := {STATUE: "d8a860"}
const FROM := 21.0
const TILL := 4.5
const PAY := 12
const FACTS := [["night", "There's a whole other town that's only here at night. It's got the same streets. It's got a better class of person."],
	["night", "Somebody's awake right now to make sure it's morning later. Nobody ever thanks them. I nod."]]

## Where each of them is, in the words he'd use.
const WHERE := ["There's a bus driver at the stop on Gravy Boulevard, after nine at night. He's off duty, and he's still at the stop.",
	"There's a man on a box in the town square, after nine at night. He's not moving. I don't think he's allowed.",
	"There's a nurse outside the hospital, after nine at night. She's asleep, or she's about to be.",
	"There's a baker on Maple Street, after nine at night, just along from my house. He keeps lifting up his feet."]
const NOW := ["Something on Maple Street makes a whole busload smile, a little after nine. It's on the left as the bus goes east, before the library.", "Get up on the box, and don't move.", "Keep her awake till the bus.",
	"Bags on doorsteps, on Maple Street, by the front doors. Creep the last bit, or a light goes on."]

static var _look := 0.0
static var _t := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func num(k: String) -> int: return int(sub().get(k, 0))
static func _of(k: String) -> Dictionary:
	if not sub().get(k) is Dictionary: sub()[k] = {}
	return sub()[k]
static func can(p: Place) -> bool: return p.key == "pudding" and Streets.STAGE >= 3 and G.chapter >= 2 and DOORS.all(func(id: String) -> bool: return p.things.has(id)) and p.spots.has("busstop") and p.things.has("cv_hosp_out")


## Who's about tonight. "" if it isn't night, or if tonight's has been and gone.
static func who() -> String:
	if Sides.at(SIDE.id) == Sides.NONE or not WeeHours.between(FROM, TILL): return ""
	if Sides.at(SIDE.id) == Sides.DONE: return WHO[posmod(Patrol.night(), WHO.size())]
	return WHO[clampi(num("k"), 0, 3)] if _tonight() else ""


static func _tonight() -> bool: return int(sub().get("night", -9)) != Patrol.night() or num("k") == 0


static func note() -> Dictionary:
	var k := clampi(num("k"), 0, 3)
	if sub().get("told", false):
		if k == 0 and _of("seen").has("window"): return {"hint": "It's me. It's MY window. Somebody's got to tell the driver. He's at the stop on Gravy Boulevard.", "at": "@" + DRIVER}
		if k == 3 and _of("done").size() >= 3: return {"hint": "That's all three bags. Back to the baker, on Maple Street.", "at": "@" + BAKER}
		return {"hint": NOW[k], "at": _next_step() if k == 3 else "" if k == 0 else "@" + WHO[k]}
	if not _tonight(): return {"hint": "That's tonight's. There'll be somebody else out tomorrow night, after nine. There always is."}
	return {"hint": WHERE[k], "at": "@" + WHO[k]}


static func got() -> Array:
	var l: Array = []
	var k := num("k") if Sides.at(SIDE.id) != Sides.DONE else 4
	if k > 0: l.append("Everybody on the last bus looks left on Maple Street, and smiles. It's me. I'm in the window, with a pan lid on.")
	if k > 1: l.append("A statue has to sneeze sometimes. Somebody's got to be the statue.")
	if k > 2: l.append("There's a ward at the hospital that couldn't sleep. I explained gravel to them.")
	if k > 3: l.append("The cinnamon roll on our step is from Nobody. Nobody's my mother.")
	return l


static func wants(id: String) -> bool:
	if Sides.at(SIDE.id) not in [Sides.WAITING, Sides.ON]: return false
	return id == "@" + who() and not (sub().get("told", false) and (num("k") == 0 and not _of("seen").has("window") or num("k") == 3 and _of("done").size() < 3))


static func verb(id: String) -> String: return {"sd_ow_window": "Look in", "sd_ow_box": "Look at it"}.get(id, ("Look at the bag" if _of("done").has(id.right(1)) else "Put the bag down") if id.begins_with("sd_ow_step") else "")


# ================================================================ who's where

static func _spot(p: Place, w: String) -> Vector3:
	match w:
		DRIVER: return p.nearest_free(p.spots.busstop + Vector3(1.8, 0, 0.1))
		STATUE: return p.nearest_free(Vector3(101.0, 0, 33.6))
		NURSE: return p.nearest_free(p.things.cv_hosp_out.at + Vector3(-4.0, 0, 2.6))
	return p.nearest_free(Vector3(24.2, 0, 36.6))


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	var w := who() if can(p) else ""
	for n: String in WHO:
		var here: Person = p.folk.get(n)
		var mine: bool = here != null and here.has_meta("sd_owls")
		if n == w and not mine:
			var at := _spot(p, n)
			if n == STATUE:
				here = p.person(n, at.x, at.z, 0)
				here.position.y = 0.36
				if not p.things.has("sd_ow_box"): p.put("sd_ow_box", at.x, at.z, 0, {}, {"id": "sd_ow_box", "name": "A box", "look": "\"THANK YOU.\" It's got nine dollars in it, and a leaf.", "reach": 0.4, "free": true})
			else: here = Walks.take(p, n, at)
			here.set_meta("sd_owls", true)
			here.set_meta("cast", true)
		elif n != w and mine and (Game.me == null or Game.me.norb == null or here.position.distance_to(Game.me.norb.position) > 20.0 and not p.seen(here.position)):
			p.drop(n)
			Walks.taken.erase(n)
			if n == STATUE: p.remove("sd_ow_box")
	var on: bool = Sides.on(SIDE.id) and bool(sub().get("told", false))
	if on and num("k") == 0 and not p.things.has("sd_ow_window") and not p.things.has("sd_aw_window"):
		p.put("sd_aw_window", SdAwake.WINDOW[0], SdAwake.WINDOW[1], 0, {}, {"id": "sd_ow_window", "name": "A basement window", "reach": 1.4, "free": true})
	elif (not on or num("k") != 0) and p.things.has("sd_ow_window"): p.remove("sd_ow_window")
	for i in 3:
		var id := "sd_ow_step%d" % i
		var want: bool = on and num("k") == 3
		if want and not p.things.has(id) and i < _doors(p).size():
			var at: Vector3 = _doors(p)[i]
			p.put("sd_ow_bag", at.x + 0.75, at.z + 0.7, 0, {"there": _of("done").has(str(i))}, {"id": id, "name": "The doorstep", "look": "", "reach": 1.5, "free": true})
		elif not want and p.things.has(id) and (Game.me.norb == null or not p.seen(p.things[id].at)): p.remove(id)


## Three front doors on his own street.
const DOORS := ["idadoor", "stevedoor", "hs_k_m6"]

static func _doors(p: Place) -> Array: return DOORS.filter(func(id: String) -> bool: return p.things.has(id)).map(func(id: String) -> Vector3: return p.things[id].at)


static func _next_step() -> String:
	for i in 3: if not _of("done").has(str(i)): return "sd_ow_step%d" % i
	return ""


static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if p == null or p.key != "pudding" or g.norb == null or Sides.at(SIDE.id) == Sides.NONE: return
	if num("k") == 3 and Sides.on(SIDE.id) and sub().get("told", false): _creep(g, dt)
	_look -= dt
	if _look > 0.0: return
	_look = 1.0
	people(p)
	var w := who()
	if w == STATUE and p.folk.has(w) and p.folk[w].has_meta("sd_owls"): p.folk[w].turn(0.0) # he doesn't look at anybody


# ================================================================ talking to them

static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_ow_window":
		await _window(g)
		return true
	if id.begins_with("sd_ow_step"):
		_bag(g, id)
		return true
	if not id.begins_with("@") or id.substr(1) not in WHO or not g.place.folk.has(id.substr(1)) or not g.place.folk[id.substr(1)].has_meta("sd_owls"): return false
	var w := id.substr(1)
	if Sides.at(SIDE.id) == Sides.DONE or w != WHO[clampi(num("k"), 0, 3)] or not _tonight():
		await _again(g, w)
		return true
	if Sides.at(SIDE.id) == Sides.WAITING: Sides.begin(g, SIDE.id)
	g.lock()
	match w:
		DRIVER: await _driver(g)
		STATUE: await _statue(g)
		NURSE: await _nurse(g)
		BAKER: await _baker(g)
	g.hush()
	g.loose()
	G.save()
	return true


## The one he's helped has been helped. The next is out tomorrow.
static func _done(g: Game, pay: int, why: String) -> void:
	sub()["told"] = false
	sub()["night"] = Patrol.night()
	sub()["k"] = num("k") + 1
	Purse.earn(g, pay, why)
	if num("k") >= 4: Sides.finish(g, SIDE.id)
	else: Sides.found(g, SIDE.id, "One down. There'll be somebody else out tomorrow night.")


# ---------------------------------------------------------------- the bus

static func _driver(g: Game) -> void:
	if not sub().get("told", false):
		await g.talk([[DRIVER, "Do I know you from somewhere?"], ["Norb", "Nobody does. I've seen to it."], [DRIVER, "It'll come to me."],
			[DRIVER, "I had forty eight people on the last bus. On Maple Street, every one of them turned to the left, and smiled."], ["Norb", "At what?"], [DRIVER, "I don't know. I've got to look at the road. Eleven years I've driven past it."],
			["Norb", "Forty eight people. The same smile, at the same time. That's how it starts."], [DRIVER, "It's a little after nine, going east, before the library. I'd go myself, but I've got to be up at five to drive past it."]])
		sub()["told"] = true
		people(g.place)
		return
	if not _of("seen").has("window"):
		await g.talk([[DRIVER, "On the left, going east. Before the library."]])
		return
	await g.talk([["Norb", "It's a man in a basement window."], [DRIVER, "What's he doing?"], ["Norb", "He's standing on a box with a pan lid on his head, and he's counting the passengers."], [DRIVER, "..."], [DRIVER, "THAT'S where I know you from."],
		["Norb", "I check the bus at ten past nine. It's routine."], [DRIVER, "They say you wave."], ["Norb", "That isn't a wave. That's a jamming signal."], [DRIVER, "My wife rides on Thursdays, just for that."], ["Norb", "..."], [DRIVER, "How many did you get tonight?"], ["Norb", "Forty nine."], [DRIVER, "Forty eight."], ["Norb", "You didn't count yourself."]])
	_done(g, PAY, "From the driver. It's a day's worth of dropped change.")


static func _window(g: Game) -> void:
	g.lock()
	g.face(g.norb, g.place.things.sd_ow_window.at if g.place.things.has("sd_ow_window") else g.norb.position + Vector3.FORWARD)
	await g.talk([["Norb", "There's a light on. There's a box to stand on. There's a pan lid on a nail, about as high as a head."], ["Norb", "A notebook. \"BUS. 9:10. 48, and him.\" That's a trained observer."], ["Norb", "He's even got the same lamp as me."], ["Norb", "..."], ["Norb", "That's my window."]])
	_of("seen")["window"] = 1
	Sides.found(g, SIDE.id, "It's me. They're all smiling at me.")
	g.loose()


## Things on the way there that might have been it.
static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id) or num("k") != 0 or not sub().get("told", false) or _of("seen").has("window"): return false
	if id == "sd_aw_window": # it's there for somebody else's reasons already
		await _window(s.g)
		return true
	if id.begins_with("gnome") and not _of("seen").has("gnome"):
		_of("seen")["gnome"] = 1
		await s.g.talk([["Norb", "Gnomes. A whole row. People smile at a gnome."], ["Norb", "But they've got their backs to the road. All a bus gets is hats."]])
		return true
	return false


# ---------------------------------------------------------------- the statue

## Who goes by while he's up there, what they say, and what he mustn't.
const TEMPT := [
	["Teenager", ["Whoa. Is that a new one?", "Nice fedora."], "It's a TRILBY", ["It's a trilby.", "The statue's got, like, opinions."], 4.5, ["It's in the brim. Look at the brim.", "I'm going to go look at a different statue."]],
	["Retired Pilot", ["Folks, on our left, a bronze of a man who's never been anywhere."], "I've been to SPACE", ["I've been to space.", "...Folks, we're turning around."], 5.0, ["TWICE.", "Folks, please remain calm. It's a very well made bronze."]],
	["Man In An Interview Suit", ["I'm practicing small talk. You don't mind, do you?", "So. Nobody's ever really been abducted. Have they?"], "Well, ACTUALLY", ["Well, actually...", "Oh! ...I'll put that down as an interview."], 7.0, ["There's a FORM for it.", "Do you validate parking?"]]]

static var _slip := false # the robot can't help itself

static func _statue(g: Game) -> void:
	var p := g.place
	var him: Person = p.folk[STATUE]
	var at := him.position
	if not sub().get("told", false):
		await g.talk([[STATUE, "Psst."], ["Norb", "The statue's talking."], [STATUE, "Don't look at me. Look at the library."], [STATUE, "I've got to sneeze. I've had it since Tuesday."], ["Norb", "So sneeze."],
			[STATUE, "I can't do it here. Nobody's ever seen me move. You don't throw that away on a sneeze."], [STATUE, "I need two minutes, around a corner. And I can't leave an empty box. People ask questions of an empty box."], ["Norb", "I know. I'm usually the one asking."],
			[STATUE, "So get up here. All you do is nothing. If anybody talks to you, it's still nothing."], ["Norb", "I've been training for that my whole life."]])
		sub()["told"] = true
	else: await g.talk([[STATUE, "It's coming back, kid. Up you get."]])
	await g.ui.fade(1.0, 0.4)
	g.norb.position = Vector3(at.x, 0.36, at.z)
	g.norb.turn(0.0, true)
	him.position = p.nearest_free(Vector3(at.x + 1.6, 0, at.z + 0.8))
	him.remove_meta("cast")
	g.cam(Vector3(at.x, 0.6, at.z + 1.0), 8.0)
	await g.ui.fade(0.0, 0.4)
	await g.say(STATUE, "Chin up. You're waiting for a bus. It isn't coming, and you're at peace with that.")
	g.hush()
	await g.walk(him, p.nearest_free(Vector3(at.x + 9.0, 0, at.z + 1.6)), 2.8)
	him.visible = false
	if not Extras.box("sd_owls_ui").has("told"):
		Extras.box("sd_owls_ui")["told"] = 1
		g.ui.toast("Don't press anything", "He'll want to. Don't let him.", UI.AMBER)
	var moved := 0
	for i in TEMPT.size():
		var tries := 0
		while not await _hold(g, TEMPT[i], at, tries):
			moved += 1
			tries += 1
			if tries >= (1 if Settings.level == 0 else 2): break # they've had their answer
	await g.wait(0.4)
	Sound.play("boom", -16.0, 1.5)
	g.bark("ACHOO!", him)
	him.visible = true
	await g.wait(1.4)
	await g.walk(him, p.nearest_free(Vector3(at.x + 1.6, 0, at.z + 0.8)), 2.8)
	g.face(him, g.norb)
	await g.talk([[STATUE, "Oh, that was a good one. They heard that on Gravy Boulevard."], [STATUE, "Did anybody say anything?"], ["Norb", "Somebody called it a fedora."], [STATUE, "And you didn't move."] if moved == 0 else [STATUE, "And you told them."],
		["Norb", "I've never been so quiet in my life. I think I pulled something."] if moved == 0 else ["Norb", "I had to. It was a matter of record."], [STATUE, "That's the job, kid. The sneezing's extra."] if moved == 0 else [STATUE, "It's all right. I'll say you were from a different school."]])
	g.hush()
	await g.ui.fade(1.0, 0.4)
	g.norb.position = p.nearest_free(Vector3(at.x + 1.4, 0, at.z + 1.4))
	him.position = at
	him.turn(0.0, true)
	him.set_meta("cast", true)
	g.cam_back()
	await g.ui.fade(0.0, 0.4)
	_done(g, PAY if moved == 0 else PAY - 2, "From the box. He nodded. Nobody'll ever believe me.")


## Somebody comes by and says it. True if he kept still.
static func _hold(g: Game, t: Array, at: Vector3, tries: int) -> bool:
	var p := g.place
	var there: bool = p.folk.has(t[0])
	var from := p.nearest_free(Vector3(at.x - 7.0, 0, at.z + 2.4))
	if there: from = p.folk[t[0]].position
	var w: Person = p.folk[t[0]] if there else Walks.take(p, t[0], from, 90.0)
	if tries == 0:
		await g.walk(w, p.nearest_free(Vector3(at.x - 0.4, 0, at.z + 2.4)), 2.4)
		g.face(w, g.norb)
		for l: String in t[1]:
			await g.say(t[0], l)
		g.hush()
	else: g.bark(str(t[1][-1]).trim_suffix(".") + "?", w)
	var ok := await _itch(g, t[2], float(t[4]) * Settings.by(0.7, 1.0))
	g.ui.prompt.visible = false
	if not ok:
		var l: Array = t[3 if tries == 0 else 5]
		await g.talk([["Norb", l[0]], [t[0], l[1]]])
		if tries < (0 if Settings.level == 0 else 1): return false
	elif tries > 0 or t[0] == "Teenager": g.bark("...Huh.", w)
	await g.walk(w, p.nearest_free(Vector3(at.x - 8.0, 0, at.z + 2.4)), 2.8)
	if not there:
		p.drop(t[0])
		Walks.taken.erase(t[0])
	return ok


## The button for it's right there, and all he's got to do is not press it.
static func _itch(g: Game, words: String, secs: float) -> bool:
	if g.robot: return not _slip
	var t := 0.0
	var pushed := true # whatever he was still pressing from before doesn't count
	while t < secs:
		await g.get_tree().process_frame
		t += g.get_process_delta_time()
		var k := t / secs
		g.ui.prompt.visible = true
		g.ui.prompt_label.text = "%s  %s%s" % [Controls.key("use"), words, "!".repeat(int(k * 4.0))]
		g._prompt_at(g.norb.position + Vector3(randf_range(-0.02, 0.02) * k, 2.2, 0))
		var now: bool = Input.is_action_pressed("g_use") or Input.get_vector("g_left", "g_right", "g_up", "g_down", 0.4).length() > 0.0
		if not now: pushed = false
		elif not pushed and t > 0.35: return false
	return true


# ---------------------------------------------------------------- the nurse

## [what he could say, what she says to it, and whether it keeps her up]
const TOPICS := [
	[["\"What's the worst thing you saw tonight?\"", "A man with a spoon on his nose. He'd come in about his knee. He hadn't noticed.", true], ["\"There are four kinds of gravel.\"", "Four. That's... that's a nice number.", false], ["\"The average curb is six inches.\"", "Mm. ...Six.", false]],
	[["\"Is that your bus?\"", "WHERE? ...That was mean. Do it again in a minute.", true], ["\"I'll start with bolts.\"", "Bolts. ...Sure. You go ahead, hon.", false], ["\"I've got a chart of every curb in town.\"", "Don't... show me... the chart.", false]],
	[["\"What do you do to people who wake you up?\"", "I know where every nerve is.", true], ["\"To understand it, we've got to go back to 1947.\"", "...", false], ["\"Shh. You can hear the streetlight.\"", "Mmmmm.", false]]]

static func _nurse(g: Game) -> void:
	var s := g.story
	if not sub().get("told", false):
		await g.talk([[NURSE, "Talk to me."], ["Norb", "What about?"], [NURSE, "Anything. That was fourteen hours. If I shut my eyes, I'll wake up in Dayton."], ["Norb", "You've come to the right man. I've got material."], [NURSE, "The bus is in five minutes. Just don't let me go."]])
		sub()["told"] = true
	else: await g.talk([[NURSE, "I'm up. I'm up. Talk to me."]])
	var out := 0
	for row: Array in TOPICS:
		var l := range(3)
		l.shuffle()
		s.right = l.find(0)
		var i := await g.ask(l.map(func(n: int) -> String: return row[n][0]))
		s.right = -1
		var q: Array = row[l[i]]
		if not q[2]: out += 1
		await g.say(NURSE, q[1])
		if not q[2]:
			await g.say("...", "(Her head goes down. It comes up again.)" if out == 1 else "(She's asleep. She's standing up, and she's still got her keys out.)")
			if out > 1: await g.talk([["Norb", "...Hello?"], [NURSE, "I'm up! Room six! ...How long was that?"], ["Norb", "You missed the good part."]])
	if out == 0: await g.talk([[NURSE, "Well. I'm awake. What do you do, hon? Radio?"], ["Norb", "I'm an independent researcher. I've got forty minutes on gravel."], [NURSE, "Say a bit."], ["Norb", "There are four kinds."], ["...", "(Her knees go.)"], [NURSE, "Oh, you're good."]])
	else: await g.talk([[NURSE, "I haven't gone under like that since nursing school. What do you call that?"], ["Norb", "Facts."]])
	await g.talk([[NURSE, "I've got a ward up there that hasn't slept since Sunday. It's the man with the hiccups. Nobody can drop off."], [NURSE, "...Night desk? It's me. Put this on the speaker. No, just listen. Go on, hon. Say the one about the gravel."],
		["Norb", "They want to hear it? All of it?"], [NURSE, "From the beginning."], ["Norb", "There are four kinds of gravel."]])
	g.hush()
	await g.ui.fade(1.0, 0.7)
	await g.wait(0.6)
	await g.ui.fade(0.0, 0.7)
	await g.talk([["Norb", "...which brings us to the THIRD kind."], ["...", "(On the second floor, the windows are going dark. One, and then another one.)"], ["Norb", "They're turning the lights off. That's so they can concentrate."], [NURSE, "That's it, hon."]])
	_done(g, PAY, "From the night desk. There's a note. \"SAME TIME TOMORROW?\"")


# ---------------------------------------------------------------- the baker

static func _baker(g: Game) -> void:
	if not sub().get("told", false):
		await g.talk([[BAKER, "Shh. Listen."], ["...", "(Squeak.)"], ["Norb", "What WAS that?"], [BAKER, "New shoes. I've got three doorsteps to do, and I can't lift a foot. I did the first one last night. Eleven people came out in robes."], ["Norb", "What did they want?"], [BAKER, "To talk."],
			["Norb", "..."], ["Norb", "That's the worst thing I ever heard."], [BAKER, "I've seen the way you walk around at night. Well. I haven't. That's what I'm getting at."],
			[BAKER, "Three bags. By the front doors, up and down the street here. Creep the last bit, or a light goes on. It's fourteen dollars, less two for every light."]])
		sub()["told"] = true
		people(g.place)
		g.ui.toast("Three doorsteps", "%s to creep when I'm close. It stays on till I press it again." % Controls.key("sneak"), UI.AMBER)
		return
	if _of("done").size() < 3:
		await g.talk([[BAKER, "%s to go. ...No, don't make me point. My sleeve squeaks." % ["Three", "Two", "One"][_of("done").size()]]])
		return
	var lamps := num("lamps")
	await g.talk([[BAKER, "Not one light. I thought you'd gone home."] if lamps == 0 else [BAKER, "%s. I heard it from here. I heard the talking." % ("One light" if lamps == 1 else "%d lights" % lamps)], [BAKER, "There's one more. I always leave that till last. He's up all night."],
		["Norb", "What does it say?"], [BAKER, "\"N. P., basement.\" It's a cinnamon roll. Same as every week."], ["Norb", "..."], ["Norb", "There's been a cinnamon roll on that step every week for six years. The bag says it's from Nobody."], ["Norb", "I've had it dusted. I've had it X-RAYED."],
		[BAKER, "His mother pays by the year."], ["Norb", "...It says it's from Nobody."], [BAKER, "That's what she has me write."], ["Norb", "I've got forty pages on Nobody."]])
	G.nerve = 1.0
	Sound.play("munch", -8.0)
	_done(g, maxi(6, 14 - lamps * 2), "From the baker. It's warm. So's the roll.")


## Close to a step, anything but creeping wakes somebody.
static func _creep(g: Game, dt: float) -> void:
	if g.tied(): return
	var loud: bool = g.norb.speed > 0.5 and not g.norb.sneaking
	for i in _doors(g.place).size():
		var at: Vector3 = _doors(g.place)[i]
		if _of("done").has(str(i)) or at.distance_to(g.norb.position) > 4.6 or awake(i): continue
		_t = _t + dt * (1.0 if g.norb.speed < 3.2 else 2.0) if loud else maxf(0.0, _t - dt)
		if _t < 0.7 * Settings.by(1.5, 1.0): return
		_t = 0.0
		wake(g, i)
		return


## Whether that house is one of the three, and it's dark: "" if it's nothing to do with him, "off" or "lamp".
static func at_home(p: Place, house: String) -> String:
	if not out_with_bags(): return ""
	for i in DOORS.size():
		if house == ["ida", "steve", "m6"][i] or p.houses.has(house) and p.things.has(DOORS[i]) and Rect2(p.houses[house].rect).grow(0.7).has_point(Vector2(p.things[DOORS[i]].at.x, p.things[DOORS[i]].at.z)): return "lamp" if awake(i) else "off"
	return ""


static func out_with_bags() -> bool: return Sides.on(SIDE.id) and num("k") == 3 and bool(sub().get("told", false))


static func awake(i: int) -> bool: return G.seconds < float(_of("spent").get(str(i), -9.0))


const WOKE := ["Who's there? Say it slowly, dear. I'm writing.", "HELLO. I AM AWAKE. I HAVE ALWAYS BEEN AWAKE. SHALL WE TALK.", "Is that rolls? Come in! I've got photographs!"] # by door
const DOWN := ["They're at the window. I'm a hedge. I'm a hedge with a bag.", "A light. There's always one who wants to talk."]

static func wake(g: Game, i: int) -> void:
	sub()["lamps"] = num("lamps") + 1
	_of("spent")[str(i)] = G.seconds + 9.0
	Sound.play("alert", -12.0)
	var at: Vector3 = _doors(g.place)[i]
	var n := g.place.put("bulb", at.x, at.z + 0.7, 0, {"lc": "ffe0a0", "e": 1.6, "r": 6.0}, {"free": true})
	if i < 2: n.add_child(_panes(g.place, ["ida", "steve"][i], n.position))
	n.create_tween().tween_callback(func() -> void: if is_instance_valid(n): n.queue_free()).set_delay(9.0)
	g.bark(WOKE[i], n)
	await g.wait(4.4) # when that's been read, or the two are on top of each other
	if g.busy == 0: g.bark(Fresh.of(DOWN))


## The windows of a house that he can go into, with the light on. The ones on the lots have their own: hs_lots.gd's lamps().
static func _panes(p: Place, house: String, from: Vector3) -> Node3D:
	var m := Kit.Mesher.new()
	var r := Rect2i(p.houses[house].rect)
	for k: Vector3i in p.edges:
		if p.edges[k].kind != "window": continue
		if k.z == 0 and k.y == r.end.y and k.x >= r.position.x and k.x < r.end.x: m.box(Vector3(k.x + 0.5, 1.47, k.y) - from, Vector3(0.94, 1.0, 0.05), Color("ffe0a0"), 0, 1.3)
		elif k.z == 1 and k.x == r.end.x and k.y >= r.position.y and k.y < r.end.y: m.box(Vector3(k.x, 1.47, k.y + 0.5) - from, Vector3(0.05, 1.0, 0.94), Color("ffe0a0"), 0, 1.3)
	return Kit.show(m.done())


static func _bag(g: Game, id: String) -> void:
	var i := int(id.right(1))
	if _of("done").has(str(i)):
		g.bark("It's done. Three rolls, and a note that says \"PLEASE STAY IN BED\".")
		return
	if awake(i):
		g.bark("They're still up. I'll give it a second.")
		return
	_of("done")[str(i)] = 1
	Sound.play("paper", -10.0)
	g.place.remove(id)
	people(g.place)
	if _of("done").size() >= 3: Sides.found(g, SIDE.id, "That's all three. Nobody saw me. It's a public service.")
	else: g.bark(["One. They'll think it was the wind. The wind bakes.", "Two. I should've been a baker. I've got the hours."][_of("done").size() - 1])


# ================================================================ after that

const AGAIN := {
	DRIVER: [[[DRIVER, "Forty one tonight."], ["Norb", "I got forty one, too."], [DRIVER, "I didn't count myself."], ["Norb", "...Neither did I."]], [[DRIVER, "They asked me if you were ill. You weren't in the window on Monday."], ["Norb", "I was eating."], [DRIVER, "I'll tell them. They were worried."]],
		[["Norb", "Why are you always at the stop?"], [DRIVER, "I like to see it from this side."]]],
	STATUE: [[[STATUE, "Psst. Library."], ["Norb", "I'm looking at it."], [STATUE, "Good. Anything?"], ["Norb", "It's shut."], [STATUE, "That's what I thought."]], [["Norb", "Do you ever go home?"], [STATUE, "Every night at five. I walk very slowly, so nobody's sure."]],
		[[STATUE, "A pigeon proposed to me today."], ["Norb", "What did you say?"], [STATUE, "What do I ever say?"]]],
	NURSE: [[[NURSE, "Ward three's asking for you. They want to know how it ends."], ["Norb", "Asphalt."], [NURSE, "Don't tell them that."]], [[NURSE, "I used the one about the curbs on my husband."], ["Norb", "What did he think?"], [NURSE, "It's been two days."]],
		[[NURSE, "You've got good color tonight."], ["Norb", "Which one?"], [NURSE, "That's enough questions, hon."]]],
	BAKER: [[[BAKER, "They've stopped squeaking."], ["Norb", "The shoes?"], [BAKER, "The street. I gave everybody a second roll."]], [["Norb", "Is Nobody well?"], [BAKER, "She asked me if you'd worked it out yet."], ["Norb", "What did you tell her?"], [BAKER, "I said nobody had."]],
		[[BAKER, "It's four hundred rolls a night, and nobody's ever seen me do it."], ["Norb", "I've seen you."], [BAKER, "That's one."]]]}

static func _again(g: Game, w: String) -> void:
	var n := int(_of("met").get(w, 0))
	_of("met")[w] = n + 1
	await g.talk(AGAIN[w][n % AGAIN[w].size()])


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"sd_ow_box":
			m.size = Vector3(0.9, 0.36, 0.9)
			m.box(Vector3(0, 0.18, 0), Vector3(0.9, 0.36, 0.9), Color("8a6238"), 1).box(Vector3(0, 0.345, 0), Vector3(0.96, 0.04, 0.96), Color("a87a48"), 1).say(Vector3(0, 0.18, 0.46), Vector3.ZERO, "THANK YOU", 0.13, Color("f0e4c0"))
			m.cyl(Vector3(0.72, 0, 0.3), 0.14, 0.18, 0.2, Color("2a2a30"), 0, 0, 12)
		"sd_ow_bag":
			m.size = Vector3.ZERO
			if o.get("there", false): m.box(Vector3(0, 0.17, 0), Vector3(0.26, 0.34, 0.18), Color("b88a56")).box(Vector3(0, 0.33, 0), Vector3(0.28, 0.05, 0.2), Color("a07644")).say(Vector3(0, 0.18, 0.095), Vector3.ZERO, "ROLLS", 0.07, Color("4a3018"))
			else: m.box(Vector3(0, 0.012, 0), Vector3(0.6, 0.02, 0.36), Color("8a6a4a")).say(Vector3(0, 0.026, 0), Vector3(-90, 0, 0), "HELLO", 0.12, Color("f0e4c8"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: night people, " + t)
	var s := g.story
	var had: Variant = G.extra.get("sides")
	G.extra.erase("sides")
	var level := Settings.level
	Settings.level = 1
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("they can't come out")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	if WHO.any(func(w: String) -> bool: return p.folk.has(w) and p.folk[w].has_meta("sd_owls")): bad.call("one of them's out in the daytime")
	for k in 4:
		Extras.box("hours")["days"] = 60 + k
		g.set_hour(22.0, true)
		g.norb.position = p.nearest_free(Vector3(11, 0, 36.6))
		people(p)
		var w: String = WHO[k]
		if who() != w or not p.folk.has(w): return bad.call("%s isn't out" % w)
		if p.path(g.norb.position, p.nearest_free(p.folk[w].position)).is_empty(): bad.call("he can't get to %s" % w)
		if note().get("hint", "") == "": bad.call("nothing says where %s is" % w)
		g.norb.position = p.nearest_free(Vector3(p.folk[w].position.x, 0, p.folk[w].position.z + 1.2))
		await s.use("@" + w)
		match k:
			0:
				if not p.things.has("sd_ow_window"): return bad.call("there's no window")
				if p.nearest_free(p.things.sd_ow_window.at).distance_to(p.things.sd_ow_window.at) > 1.3: bad.call("he can't get to the window")
				await s.use("gnome1")
				await s.use("sd_ow_window")
				await s.use("@" + w)
			3:
				if _doors(p).size() != 3: return bad.call("%d doors" % _doors(p).size())
				wake(g, 0)
				_bag(g, "sd_ow_step0")
				if _of("done").size() != 0: bad.call("they were up, and they never noticed")
				_of("spent").clear()
				for i in 3:
					if p.path(g.norb.position, p.nearest_free(_doors(p)[i] + Vector3(0, 0, 1.0))).is_empty(): bad.call("no way to door %d" % i)
					await s.use("sd_ow_step%d" % i)
				await s.use("@" + w)
		if g.busy != 0: return bad.call("%s never let go of him" % w)
		if num("k") != k + 1: return bad.call("%s isn't seen to" % w)
		if k < 3 and who() != "": bad.call("somebody else is out on the same night as %s" % w)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	for k in 4: # and then they come around by turns
		Extras.box("hours")["days"] = 70 + k
		g.norb.position = p.nearest_free(Vector3(300, 0, 200))
		people(p)
		if who() == "" or not p.folk.has(who()): bad.call("nobody's out")
		else: for i in 3: await s.use("@" + who())
	sub()["k"] = 1 # and he can't keep it in
	sub().erase("night")
	Sides.put(SIDE.id, Sides.ON)
	Extras.box("hours")["days"] = 80
	people(p)
	_slip = true
	g.norb.position = p.nearest_free(p.folk[STATUE].position + Vector3(0, 0, 1.2))
	await s.use("@" + STATUE)
	_slip = false
	if num("k") != 2 or g.busy != 0: bad.call("telling them it's a trilby is the end of it")
	g.set_hour(14.0, true)
	await g.go("pudding", Vector3(300, 0, 200))
	p = g.place
	people(p)
	if WHO.any(func(w: String) -> bool: return p.folk.has(w) and p.folk[w].has_meta("sd_owls")): bad.call("they never went home")
	print("OWLS: doors %s" % [_doors(p)])
	Settings.level = level
	G.extra.erase("sides")
	if had != null: G.extra["sides"] = had
	print("ROBOT and nobody's ever seen him do it")

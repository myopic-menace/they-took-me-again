class_name SdAwake
extends RefCounted
## Wide Awake. There's a bed on a lawn on Syrup Street, and whoever's it is can't sleep. Neither can whoever's keeping him up, or whoever's keeping
## THEM up. It goes all the way around town, and back. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_awake"): n (how far around he's got, 0 to 6, see TRAIL), k (looks since).

const SIDE := {"id": "sd_awake", "n": 6.5, "title": "Wide Awake", "sticker": "eye",
	"lead": "There's a BED on a lawn on Syrup Street. It's got a note on it. \"IT FOLLOWS ME.\"",
	"truth": "Nobody started it. It goes round. I explained it to the whole town at once, and it stopped. For nearly ten minutes."}
const ARNIE := "Arnie"
const BERNARD := "Bernard"
const CECIL := "Cecil"
const FLOYD := "Floyd"
const PHONE := "The Phone"
const NAMES := {PHONE: "e8d8a0"}
const FACTS := ["Dolphins sleep with half their brain at a time. I do that at FAMILY events.", "The record for staying awake is eleven days. By the end he couldn't do sums. I can't do sums now.",
	"A yawn's catching. You can catch one from a dog. You can catch one from READING about it. I'm sorry."]
const EARLY := "Whatever it is, it's only after nine at night. By day everybody around here just looks tired."
const TRAIL := [ARNIE, BERNARD, CECIL, FLOYD] # who's next, for n 0 to 3. At 4 it's the microphone, and at 5 the one light that's left
const BED := [-86.6, -22.6]
const MIC := [316.6, 284.4]
const WINDOW := [14.6, 34.12]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func far() -> int: return int(sub().get("n", 0))
static func dark() -> bool: return G.hour >= 21.0 or G.hour < 5.0


static func can(p: Place) -> bool:
	var homes: Dictionary = p.get_meta("hs_homes", {})
	return p.key == "pudding" and homes.has("ball") and homes.has("fish") and homes.has("letters") and p.things.has("es_light") and p.things.has("sv_radoor") \
		and [BED, MIC, WINDOW].all(func(q: Array) -> bool: return p.nearest_free(Vector3(q[0], 0, q[1] + 0.9)).distance_to(Vector3(q[0], 0, q[1] + 0.9)) < 1.5)


static func note() -> Dictionary:
	var n := far()
	var l: Array = [
		["That bed's from the house beside it, on Syrup Street, at the west end. The mat says boing. I'll ask what FOLLOWS him.", "@" + ARNIE],
		["A light that goes around all night. One long, two short. It comes from the south, where Spoon Lane runs out.", "@" + BERNARD],
		["Somebody rings up about the tide. There's bubbling. He's on Noodle Street, on the far east side, and he's got a landlord.", "@" + CECIL],
		["Somebody's typing, up in the north hills. It's very polite typing. Butter Street, between Ladle and Colander.", "@" + FLOYD],
		["They've ALL got to stop at once. There's an old radio station on Skillet Road, at the very south. It's still switched on.", "sd_aw_mic"],
		["Every light in town's gone out but one. It's on Maple Street. Somebody heard everything.", "sd_aw_window"]]
	return {"hint": l[mini(n, 5)][0] + ("" if dark() else " (After nine, at night. I can wait there.)"), "at": l[mini(n, 5)][1]}


static func got() -> Array:
	return ["There's a bed on a lawn. It's been slept NEXT to.", "Arnie's up because of a light. Every time it goes by, he puts another rubber band on the ball. TWANG.", "Bernard only turns the light when he's up. He's up because the phone keeps ringing.",
		"It's Cecil who rings. The fish can't sleep, and he likes to know the tide. The fish is up because of a typewriter.", "Floyd types because he's up. He's up because of a noise. The noise goes twang.",
		"I told the whole town, on the radio. They put their lights out. One of them didn't."].slice(0, far() + 1)


## Around the town, on his map: a string from each to the next.
static func sketch(a: Atlas) -> void:
	if Sides.at(SIDE.id) < Sides.ON or far() < 1: return
	var at := [Vector2(-92, -28), Vector2(64, 196), Vector2(329, 139), Vector2(224, -57), Vector2(-92, -28)]
	for i in mini(far(), 4):
		a.sheet.draw_line(a.spot(at[i].x, at[i].y), a.spot(at[i + 1].x, at[i + 1].y), Color("d8503a", 0.85), 6.0, true)
		a.sheet.draw_circle(a.spot(at[i].x, at[i].y), 9, Color("3a2a14"))
		a.sheet.draw_circle(a.spot(at[i].x, at[i].y), 6, Color("f0c050"))


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	if not p.things.has("sd_aw_window"):
		if not can(p): return
		p.put("sd_aw_window", WINDOW[0], WINDOW[1], 0, {}, {"id": "sd_aw_window", "name": "A basement window", "reach": 1.3, "free": true})
		p.put("sd_aw_mic", MIC[0], MIC[1], 0, {}, {"id": "sd_aw_mic", "name": "A microphone, on the outside", "reach": 1.4})
	if Sides.at(SIDE.id) != Sides.DONE and not p.things.has("sd_aw_bed"): p.put("sd_aw_bed", BED[0], BED[1], 0, {}, {"id": "sd_aw_bed", "name": "A bed, on the lawn", "reach": 1.7})


static func verb(id: String) -> String: return {"sd_aw_bed": "Read the note", "sd_aw_mic": "Tell everybody" if far() == 4 and Sides.on(SIDE.id) else "Say something", "sd_aw_window": "Look in"}.get(id, "")
static func wants(id: String) -> bool:
	if id == "sd_aw_bed": return Sides.at(SIDE.id) == Sides.WAITING
	return Sides.on(SIDE.id) and dark() and note().at == id


static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id) or far() > 3 or id != "@" + str(TRAIL[far()]) or s.g.place.key != "pudding" or not s.g.place.folk.has(TRAIL[far()]): return false
	var g := s.g
	if not dark() and await Waits.hold(s, EARLY, 21.5): return true
	g.lock()
	g.face(g.place.folk[TRAIL[far()]], g.norb)
	g.face(g.norb, g.place.folk[TRAIL[far()]])
	match far():
		0: await _arnie(g)
		1: await _bernard(g)
		2: await _cecil(g)
		3: await _floyd(g)
	sub()["n"] = far() + 1
	g.loose()
	Sides.found(g, SIDE.id, ["He's up because of a light. One long, two short.", "The light's up because of the phone.", "The phone's up because of the fish.", "It goes all the way around. They're keeping each OTHER up."][far() - 1])
	return true


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_aw_"): return false
	var g := s.g
	match id:
		"sd_aw_bed":
			if Sides.at(SIDE.id) == Sides.WAITING:
				g.lock()
				await g.talk([["Norb", "It's a bed. On a lawn. It's still warm."], ["Norb", "There's a note, on the pillow. \"MOVED IT TWICE. IT FOLLOWS ME.\""], ["Norb", "..."], ["Norb", "WHAT does?"]]
					+ ([["Norb", "There's snow on it. There's snow on everything but the pillow."]] if Seasons.white(g.place) else []))
				Sides.begin(g, SIDE.id)
				g.loose()
			else: g.bark("\"IT FOLLOWS ME.\" I looked behind me. I looked behind the bed." if far() == 0 else "He's still got it out here. He says it's easier to see it coming.")
		"sd_aw_mic":
			if Sides.on(SIDE.id) and far() == 4:
				if dark() or not await Waits.hold(s, "\"OUTSIDE BROADCASTS.\" It's still plugged in. But they're all up now. I need them all up when they SHOULDN'T be.", 21.5): await _on_air(s)
			elif Sides.at(SIDE.id) == Sides.DONE:
				g.bark(["Good evening. This is a repeat.", "I read them the back of a soup can. Two whole streets went out.", "Somebody's left a note on it. \"MORE FLIES, PLEASE.\""][int(sub().get("k", 0)) % 3])
				sub()["k"] = int(sub().get("k", 0)) + 1
			else: g.bark("\"OUTSIDE BROADCASTS. STAFF ONLY.\" The red light's on. I said \"...hello?\" and two dogs answered.")
		"sd_aw_window":
			if Sides.on(SIDE.id) and far() == 5:
				if dark() or not await Waits.hold(s, "There's a light on in there. By day there's a light on everywhere. I'll need it dark, to see who's the last one up.", 21.5): await _window(s)
			else: g.bark(Fresh.of(["That's my basement window. It's always on. If they're going to look in, I want them to see me looking.", "My own window. From OUT here. ...I should move that lamp."]))
	return true


# ================================================================ all the way around

static func _arnie(g: Game) -> void:
	await g.talk([[ARNIE, "DUCK!"], ["Norb", "WHERE?"], [ARNIE, "It's gone over. It'll be back in a second."], ["Norb", "WHAT will?"], [ARNIE, "The light. It comes in the window, and it goes right across my face. I put the bed outside, and it found me there."]])
	Sound.play("whoosh", -10.0)
	await g.talk([[ARNIE, "THERE it goes! One long, two short. All night, since Tuesday."], ["Norb", "It's LOOKING for somebody."], [ARNIE, "So every time it goes by, I get up and put another band on the ball. It passes the time."]])
	Sound.play("pop", -4.0, 0.6)
	await g.talk([["...", "(TWANG.)"], [ARNIE, "That's four thousand and six."], ["Norb", "Doesn't that wake people up?"], [ARNIE, "Who'd be asleep?"], ["Norb", "..."], ["Norb", "Which way does it come from?"], [ARNIE, "South. Way down where Spoon Lane runs out."]])


static func _bernard(g: Game) -> void:
	await g.talk([["Norb", "Your light's been going around since Tuesday."], [BERNARD, "Aye. One long, two short."], ["Norb", "There's a man on Syrup Street who's sleeping on his lawn."], [BERNARD, "Well, I only turn her when I'm up. And I'm up."], ["Norb", "WHY are you up?"], [BERNARD, "Wait."]])
	for i in 2:
		Sound.play("ring", -6.0)
		await g.wait(0.7)
	await g.talk([[BERNARD, "That's why. Every hour. You take it. I've run out of answers."], ["Norb", "...Hello?"], [PHONE, "(Bubbling.)"], ["Norb", "WHO IS THIS?"], [PHONE, "Good evening. When's high tide, please?"], ["Norb", "..."], ["Norb", "We're in Ohio."], [PHONE, "I know. But he likes to be told."],
		["Norb", "WHO likes to be told?"], [PHONE, "My landlord."], [PHONE, "(Bubbling.)"]])
	var i := await g.ask(["\"Ten past four.\"", "\"It's out.\"", "\"Who's your landlord?\""])
	g.hush()
	await g.talk([["Norb", ["Ten past four.", "It's out. It's been out for three hundred million years.", "Who's your landlord?"][i]], [PHONE, ["Oh, he'll like that. That's a good one.", "He'll be so disappointed. I'll break it to him slowly.", "I'd better not say. He's right here. He's got no eyelids."][i]], [PHONE, "Good night."]])
	Sound.play("clunk", -10.0)
	await g.talk([["Norb", "Where's he CALLING from?"], [BERNARD, "East side. Noodle Street, by the sound of it."], ["Norb", "What does Noodle Street SOUND like?"], [BERNARD, "Wet."]])


static func _cecil(g: Game) -> void:
	await g.talk([[CECIL, "Shh! He'd only just settled."], ["Norb", "You've been ringing the lighthouse."], [CECIL, "It's Mr. Prentiss. He can't sleep. He goes around, and around, and around. If I tell him when the tide is, he does a slow one."],
		["Norb", "He's in a tank."], [CECIL, "He likes to keep up."], ["Norb", "What's keeping him awake?"], [CECIL, "Listen."]])
	for i in 5:
		Sound.play("tick", -8.0)
		await g.wait(0.16)
	Sound.play("ding", -10.0)
	await g.talk([["...", "(Clack, clack, clack, clack. DING.)"], [CECIL, "There. And off he goes again."], ["Norb", "That's a typewriter."], [CECIL, "Every time it dings, he turns around."], ["Norb", "Somebody's writing it all down. In the middle of the night. What's it saying?"],
		[CECIL, "I couldn't tell you. But it's very polite. You can hear him stop, and think of a nicer word."], ["Norb", "Where's it COMING from?"], [CECIL, "Up north, in the hills. It comes down off Butter Street like rain."]])


static func _floyd(g: Game) -> void:
	await g.talk([[FLOYD, "\"Dear Sirs. It is the middle of the night. I have no complaints.\""], ["Norb", "It's YOU! You're the typing!"], [FLOYD, "I'm writing to the noise people."], ["Norb", "WHAT noise?"], [FLOYD, "The one that keeps me up. It's very well made, whatever it is. It hasn't missed once."], ["Norb", "What's it SOUND like?"], [FLOYD, "Hold on. It's about due."]])
	Sound.play("pop", -12.0, 0.6)
	await g.talk([["...", "(...twang.)"], [FLOYD, "There."], ["Norb", "..."], ["Norb", "That's a RUBBER BAND."]])
	Sound.play("clue")
	await g.talk([["Norb", "Arnie's up because of the light. The light's up because of the phone. The phone's up because of the fish."], ["Norb", "The fish is up because of the typing. And the typing's up because of ARNIE!"], ["Norb", "It goes ROUND!"], [FLOYD, "Well, who started it?"], ["Norb", "Nobody did! It's the perfect CRIME! They're all doing it to each OTHER!"],
		[FLOYD, "I'd better write to them."], ["Norb", "There's no TIME! If one of them stops, the rest'll only start him up again. They've all got to stop at once."], [FLOYD, "There's the old radio station, on Skillet Road. They moved up the hill, and they left it switched on. I wrote and told them. It's still a very good switch."],
		["Norb", "..."], ["Norb", "I could tell the whole town."], [FLOYD, "You could. I would keep it short."], ["Norb", "I'm going to explain ALL of it."]])


static func _on_air(s: Story) -> void:
	var g := s.g
	g.lock()
	g.norb.turn(PI, true)
	g.cam(Vector3(MIC[0] + 2.0, 0.6, MIC[1] - 1.0), 9.0)
	await g.talk([["Norb", "\"OUTSIDE BROADCASTS. STAFF ONLY.\""], ["Norb", "..."], ["Norb", "I'm staff."]])
	Sound.play("static", -8.0)
	await g.talk([["Norb", "Attention, PUDDING FALLS. This is Norb Plunkett. If you're lying there awake, it's not your fault. It's all connected."], ["Norb", "I'm going to go through it, from the beginning. It starts with a lighthouse."]])
	var how := await g.play(Chain.new({}))
	if how <= 0.0:
		g.cam_back()
		await g.talk([["Norb", "...We'll be right back, after this."], ["Norb", "(I need a drink of water. And a bigger board.)"]])
		g.loose()
		return
	await g.talk([["Norb", "And THAT'S what's going on in this town! Any questions?"], ["Norb", "..."], ["Norb", "Hello?"], ["Norb", "..."], ["Norb", "They've put their lights out. The whole town. They've gone dark. They BELIEVE me!"]])
	g.norb.turn(-PI * 0.75)
	await g.wait(0.8)
	await g.talk([["Norb", "..."], ["Norb", "There's one left. A long way off. On MAPLE Street."], ["Norb", "Somebody sat up, and heard the WHOLE thing. Somebody who already knows."]])
	sub()["n"] = 5
	g.cam_back()
	g.loose()
	Sides.found(g, SIDE.id, "One light's still on. It's on MAPLE Street.")


static func _window(s: Story) -> void:
	var g := s.g
	g.lock()
	g.norb.position = g.place.nearest_free(Vector3(WINDOW[0], 0, WINDOW[1] + 0.9))
	g.norb.turn(PI, true)
	g.cam(Vector3(WINDOW[0], 0.3, WINDOW[1] + 0.6), 5.5)
	await g.talk([["Norb", "(This is it. This is the one that never went out.)"], ["Norb", "(There's nobody in the chair. There's a radio, and it's still on.)"], ["Norb", "(There's a board. There's STRING on it. There's photographs. There's... the lighthouse. There's the fish.)"], ["Norb", "(Whoever lives here's completely OBSESSED.)"], ["Norb", "..."], ["Norb", "(I've got that lamp.)"], ["Norb", "..."], ["Norb", "That's MY window. I left it on."]])
	await g.wait(0.4)
	await g.talk([["Norb", "(I'm the only one in town who heard me.)"], ["Norb", "...Well, I'll put it OUT, then. And everybody gets some sleep."]])
	await g.ui.fade(1.0, 0.6)
	Sound.play("clunk", -8.0)
	await g.wait(1.0)
	await g.talk([["Norb", "..."], ["Norb", "It's very DARK in here."], ["Norb", "..."], ["Norb", "How does anybody sleep in THIS?"]])
	await g.wait(0.6)
	Sound.play("clunk", -8.0)
	g.ui.fade(0.0, 0.6)
	await g.talk([["Norb", "There. That's better."]])
	await g.wait(1.1)
	Sound.play("pop", -14.0, 0.6)
	await g.talk([["...", "(...twang.)"], ["Norb", "..."], ["Norb", "...Sorry, Arnie."]])
	sub()["n"] = 6
	g.cam_back()
	Sides.finish(g, SIDE.id)
	g.place.remove("sd_aw_bed")
	g.loose()
	Purse.earn(g, 22, "From a man with a lawn. \"BEST TEN MINUTES I'VE HAD ALL WEEK.\"")


# ================================================================ it's all connected

class Chain extends Mini:
	## Each thing begins with the end of the one before. He says it all, and out there, one after another, the windows go dark.
	## [the word, where it's cut, what carries on, what doesn't, what doesn't, what he's got to say about the one that does]
	const ALL := [
		["LIGHTHOUSE", 5, "HOUSEFLY", "SEAGULL", "LAMPSHADE", "A housefly hums in F. ALL of them. So who gave them the note?"],
		["HOUSEFLY", 5, "FLYPAPER", "SPIDERWEB", "FIREHOUSE", "And what's written on flypaper? NOTHING. That's how they get you to look closer."],
		["FLYPAPER", 3, "PAPERBACK", "BUTTERFLY", "GLUE STICK", "There's blank pages at the end of every paperback. THREE of them. What did they take out?"],
		["PAPERBACK", 5, "BACKFIRE", "NEWSPAPER", "HARDCOVER", "\"It's only a car backfiring.\" Everybody says it. The same five words. Who's handing them out?"],
		["BACKFIRE", 4, "FIREWORK", "PIGGYBACK", "MUFFLER", "They make fireworks all YEAR, and they let them off for one day. Where are they the rest of the time?"],
		["FIREWORK", 4, "WORKDAY", "CAMPFIRE", "SPARKLER", "Eight hours of work, and eight hours of sleep. And then there's another eight. Has anybody ever seen YOURS?"],
		["WORKDAY", 4, "DAYLIGHT", "HOMEWORK", "WEEKEND", "They SAVE daylight. An hour a year. That's a hundred hours by now. I want to know where they keep it."],
		["DAYLIGHT", 3, "LIGHTHOUSE", "BIRTHDAY", "SUNBURN", "And that's where we came IN! It goes ROUND! It was round the whole TIME!"],
	]
	const OUT := ["(Three lights just went out. They're listening.)", "(Three more. They're hiding. GOOD.)", "(The whole of Custard Street. They're taking cover.)", "(They can't even look at each other.)", "(The hospital. The HOSPITAL'S gone dark.)", "(I can hear them. It's a sort of low rumble. It's all over town.)", "(Nearly there. Nobody's moved.)", ""]
	const HUH := ["\"...Hm? What? How does that follow?\"", "\"Wait. Go back. I was nearly off.\"", "\"That doesn't go with ANYTHING!\""]
	const WINDOWS := 24
	var n := 0
	var pick := 0
	var order: Array = []
	var out: Array = [] # which have gone dark, in turn
	var wrong: Array = [] # what he's tried here
	var says := 0.0 # how long he's been saying it
	var huh := 0.0
	var fails := 0
	var words := ""

	func matters() -> int: return 1
	func rolls() -> Array: return ["g_left", "g_right"]
	func begin() -> void: _deal()

	func _deal() -> void:
		order = [2, 3, 4]
		order.shuffle()
		wrong = []
		pick = 1

	func step(dt: float) -> void:
		if ended: return
		huh = maxf(0.0, huh - dt)
		if says <= 0.0: return
		var was := says
		says += dt
		for i in 3: if was < 0.5 + i * 0.35 and says >= 0.5 + i * 0.35 and out.size() < WINDOWS - 1: _one_out()
		if says > (4.6 if n < ALL.size() - 1 else 5.4): _on()

	func _one_out() -> void:
		var l := range(WINDOWS).filter(func(i: int) -> bool: return i not in out and i != 9)
		if l.is_empty(): return
		out.append(l.pick_random())
		Sound.play("tick", -14.0, 0.7)

	func _on() -> void:
		says = 0.0
		n += 1
		if n >= ALL.size():
			n = ALL.size() - 1
			while out.size() < WINDOWS - 1: _one_out()
			if is_inside_tree(): end(clampf(1.0 - fails * 0.1, 0.25, 1.0))
			return
		_deal()

	func take() -> void:
		if ended: return
		if says > 0.0:
			if says > 1.3: _on()
			return
		var k: int = order[pick]
		if k in wrong: return
		if k == 2:
			says = 0.01
			words = ALL[n][5]
			Sound.play("good", -8.0)
			return
		wrong.append(k)
		fails += 1
		huh = 2.6
		Sound.play("bad", -10.0)
		if not out.is_empty(): out.pop_back() # and somebody's sat up again

	func auto() -> void:
		pick = order.find(2)
		take()

	func card(i: int) -> Rect2: return Rect2(area.position + Vector2(54 + i * 262, 338), Vector2(246, 62))

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif e.is_action_pressed("g_left"): pick = posmod(pick - 1, 3)
		elif e.is_action_pressed("g_right"): pick = posmod(pick + 1, 3)
		elif e.is_action_pressed("g_use"): take()
		elif e is InputEventMouseMotion:
			for i in 3: if card(i).has_point(mouse_at(e)): pick = i
			return
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if says > 0.0: take()
			for i in 3:
				if says <= 0.0 and card(i).has_point(mouse_at(e)):
					pick = i
					take()
					break
		else: return
		get_viewport().set_input_as_handled()

	var town: Scenery

	func _town() -> void:
		town = Scenery.new(self, Vector2(832, 268), 168, {"sky": Color("141c30"), "night": true, "tilt": 24.0})
		town.ground(Color("33483c") if not Looker.white() else Color("8a98b0"), 6, 3.0)
		for i in 12: # they're all the same size as the lights in them
			var tall := (44.0 + (i * 17) % 30) / 75.0 / cos(deg_to_rad(24.0))
			var at := town.floor_at(37 + i * 69, 196 - (i * 7) % 26)
			var c: Color = [Color("6a7490"), Color("7a6a80"), Color("5e7a80")][i % 3]
			town.m.box(at + Vector3(0, tall / 2.0, -0.35), Vector3(0.78, tall, 0.7), c, 9).gable(at + Vector3(0, tall, -0.35), Vector3(0.92, 0.36, 0.84), Color("4a4a66") if not Looker.white() else Color("aab4c8"), 0 if Looker.white() else 3, c)
			town.m.box(at + Vector3(0, 0.12, 0.01), Vector3(0.14, 0.24, 0.02), Color("3a2a30"))
		# and the board, as far as it's got
		town.m.at(town.floor_at(416, 234) + Vector3(0, 0.5, 0.6), Vector3(-24, 0, 0)).box(Vector3(0, -0.24, 0), Vector3(12.0, 68.0 / 75.0, 0.1), Color("b08a5a"), 1).at()

	func _draw() -> void:
		frame("IT'S ALL CONNECTED", "Each one starts with the end of the last" if says <= 0.0 and n < 2 else "")
		var a := area.position + Vector2(24, 62)
		if town == null: _town()
		town.show(self, a)
		for i in 26: draw_circle(a + Vector2(Looker.speck(i).x * 826.0 + 3, Looker.speck(i).y * 74.0 + 6), 1.3, Color("c8d0e8", 0.7))
		for i in 12: _house(a + Vector2(8 + i * 69, 196 - (i * 7) % 26), i)
		var mid := a + Vector2(416, 243)
		var w: Array = ALL[n]
		if says > 0.0 and n < ALL.size(): _word(mid, w[2], 0 if n + 1 >= ALL.size() else int(ALL[n + 1][1]), true)
		else: _word(mid, w[0], w[1], false)
		draw_line(a + Vector2(20, 236), mid - Vector2(170, 6), Color("d8402a"), 3)
		draw_line(mid + Vector2(170, -6), a + Vector2(812, 236), Color("d8402a", 1.0 if says > 0.0 else 0.25), 3)
		if says <= 0.0:
			for i in 3:
				var r := card(i)
				var k: int = order[i]
				var dead := k in wrong
				draw_rect(r, Color("fdf8e8") if not dead else Color("6a665a"))
				if i == pick: draw_rect(r.grow(4), UI.AMBER, false, 4)
				middle(r.get_center() + Vector2(0, 10), w[k], 27, Color("22201c") if not dead else Color("1c1a16"), Kit.bold)
			middle(a + Vector2(416, 372), HUH[(fails - 1) % 3] if huh > 0.0 else "It goes from there to...", 23, Color("ffb08a") if huh > 0.0 else UI.TEXT, Kit.hand)
		else:
			var cut := words.rfind(" ", words.length() / 2 + 6) if words.length() > 58 else words.length()
			var so_far := int(says * 60.0)
			middle(a + Vector2(416, 304), words.left(mini(cut, so_far)), 24, UI.TEXT, Kit.hand)
			middle(a + Vector2(416, 334), words.substr(cut + 1, maxi(0, so_far - cut)), 24, UI.TEXT, Kit.hand)
			if says > 1.9: middle(a + Vector2(416, 378), OUT[n], 23, UI.GREEN, Kit.hand)

	## A word, on a card, with the end of it in red.
	func _word(at: Vector2, w: String, cut: int, new: bool) -> void:
		draw_rect(Rect2(at - Vector2(170, 32), Vector2(340, 50)), Color("fdf8e8"))
		draw_circle(at - Vector2(0, 30), 6, Color("d8402a"))
		var wide := Kit.bold.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 34).x
		var x := at.x - wide / 2.0
		if cut == 0: cut = 5
		text(Vector2(x, at.y + 5), w.left(cut), 34, Color("22201c"), Kit.bold)
		text(Vector2(x + Kit.bold.get_string_size(w.left(cut), HORIZONTAL_ALIGNMENT_LEFT, -1, 34).x, at.y + 5), w.substr(cut), 34, Color("22201c") if new else Color("c02a1a"), Kit.bold)

	func _house(at: Vector2, i: int) -> void:
		var tall := 44.0 + (i * 17) % 30
		for k in 2:
			var j := i * 2 + k
			draw_rect(Rect2(at + Vector2(9 + k * 24, -tall + 12), Vector2(16, 18)), Color("0e1424") if j in out else Color("ffd878"))


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("sd_aw_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_aw_bed":
			m.size = Vector3(1.3, 0.9, 2.1)
			for x: float in [-0.55, 0.55]: for z: float in [-0.92, 0.92]: m.box(Vector3(x, 0.14, z), Vector3(0.08, 0.28, 0.08), Color("6a4a30"))
			m.box(Vector3(0, 0.5, -1.0), Vector3(1.25, 1.0, 0.07), Color("7a5a3a")).box(Vector3(0, 0.3, 0), Vector3(1.2, 0.1, 2.0), Color("7a5a3a"))
			m.soft(Vector3(0, 0.46, 0), Vector3(1.16, 0.24, 1.94), 0.08, Color("ece4d4"), 0, 0.02).soft(Vector3(0.03, 0.53, 0.32), Vector3(1.24, 0.2, 1.3), 0.08, Color("c8a03a"), 0, 0.02)
			m.soft(Vector3(0, 0.64, -0.68), Vector3(0.78, 0.16, 0.42), 0.07, Color("fdfaf0"), 0, 0.02).box(Vector3(0.1, 0.735, -0.62), Vector3(0.24, 0.01, 0.2), Color("f0e070"), 0, 0.02)
		"sd_aw_mic":
			m.size = Vector3(0.7, 1.6, 0.5)
			m.cyl(Vector3.ZERO, 0.24, 0.2, 0.06, Color("2a2a30"), 0, 0, 14).cyl(Vector3.ZERO, 0.025, 0.025, 1.3, Color("a8acb4"), 0, 0, 8)
			m.soft(Vector3(0, 1.42, 0.02), Vector3(0.2, 0.3, 0.14), 0.06, Color("c8ccd4")).box(Vector3(0, 1.42, 0.1), Vector3(0.22, 0.03, 0.02), Color("3a2a6a"))
			m.box(Vector3(0, 1.02, 0.06), Vector3(0.52, 0.26, 0.03), Color("3a2a6a")).say(Vector3(0, 1.07, 0.08), Vector3.ZERO, "OUTSIDE", 0.09, Color("ffe08a")).say(Vector3(0, 0.96, 0.08), Vector3.ZERO, "BROADCASTS", 0.075, Color("ffe08a"))
			m.ball(Vector3(0.2, 1.21, 0.06), Vector3(0.035, 0.035, 0.035), Color("ff4a3a"), 0, 1.6).bar(Vector3(0, 0.03, -0.1), Vector3(0.5, 0.03, -0.9), 0.018, Color("1c1c20"))
		"sd_aw_window":
			m.size = Vector3(1.0, 0.45, 0.2)
			m.box(Vector3(0, 0.22, 0.0), Vector3(1.0, 0.44, 0.1), Color("d8d4c8")).box(Vector3(0, 0.22, 0.05), Vector3(0.86, 0.32, 0.03), Color("ffd878"), 0, 0.9)
			m.box(Vector3(0, 0.22, 0.07), Vector3(0.05, 0.34, 0.02), Color("d8d4c8")).box(Vector3(0, 0.03, 0.12), Vector3(1.1, 0.06, 0.2), Color("8a8880"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: wide awake, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.hour = 12.0
	g.set_hour(12.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("something won't go where it should")
		print("ROBOT everybody's asleep")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(p)
	for q: Array in [BED, MIC, WINDOW]: if p.path(g.norb.position, p.nearest_free(Vector3(q[0], 0, q[1] + 1.0))).is_empty(): bad.call("he can't get to %s" % [q])
	for id: String in ["sd_aw_mic", "sd_aw_window", "sd_aw_bed", "sd_aw_bed"]: await s.use(id)
	if not Sides.on(SIDE.id): return bad.call("the bed isn't odd enough")
	G.follow = SIDE.id
	var where := [Vector3(-93, 0, -26.5), Vector3(66, 0, 197), Vector3(329, 0, 140), Vector3(224, 0, -56)]
	for i in 4:
		G.hour = 12.0
		Sides.nip(g, where[i])
		if not p.folk.has(TRAIL[i]): return bad.call("%s isn't in" % TRAIL[i])
		s.right = 1 # he'd rather come back later
		await first(s, "@" + str(TRAIL[i]))
		s.right = -1
		if far() != i: bad.call("%s can't sleep at noon" % TRAIL[i])
		G.hour = [23.0, 0.5, 2.0, 4.5][i]
		if await first(s, "@" + str(TRAIL[(i + 1) % 4])): bad.call("%s talks out of turn" % TRAIL[(i + 1) % 4])
		if note().at != "@" + str(TRAIL[i]) or not wants(note().at): bad.call("no arrow to %s" % TRAIL[i])
		await s.use("@" + str(TRAIL[i]))
		if far() != i + 1: return bad.call("%s isn't telling" % TRAIL[i])
	G.hour = 12.0
	s.right = 1
	await s.use("sd_aw_mic")
	s.right = -1
	if far() != 4: bad.call("he's on the air at noon")
	G.hour = 22.0
	g.norb.position = p.nearest_free(Vector3(MIC[0], 0, MIC[1] + 1.0))
	await s.use("sd_aw_mic")
	if far() != 5: return bad.call("nobody heard")
	await s.use("sd_aw_window")
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it isn't over")
	if p.things.has("sd_aw_bed") or g.busy != 0 or g.norb.pose != "stand": bad.call("he's stuck, or the bed's still out")
	for i in 3: await s.use("sd_aw_mic")
	await s.use("sd_aw_window")
	for i in Chain.ALL.size(): # each goes on from the last, and nothing else on the table does
		var w: Array = Chain.ALL[i]
		var tail: String = w[0].substr(w[1])
		if not w[2].begins_with(tail) or w[3].begins_with(tail) or w[4].begins_with(tail): bad.call("%s doesn't add up" % w[0])
		if w[2] != Chain.ALL[(i + 1) % Chain.ALL.size()][0]: bad.call("it breaks after %s" % w[0])
	for how in 2: # somebody who's right every time, and somebody who tries them all
		var m := Chain.new({})
		m.begin()
		for k in 6000:
			if m.says <= 0.0:
				m.pick = m.order.find(2) if how == 0 or m.wrong.size() == 2 else m.order.find(3 + m.wrong.size())
				m.take()
			m.step(0.02)
			if m.n == Chain.ALL.size() - 1 and m.says > 5.3: break
		if m.n != Chain.ALL.size() - 1 or how == 0 and m.out.size() != Chain.WINDOWS - 1: bad.call("%d lights are out, at %s" % [m.out.size(), Chain.ALL[m.n][0]])
		if 9 in m.out: bad.call("they've ALL gone out")
		m.free()
	print("ROBOT sorry, Arnie")
	G.extra.erase("sides")

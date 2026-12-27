class_name Decaf
extends RefCounted
## SPOILERS. The Decaf Incident: the whole town's been up all night, and somebody bought the wrong beans.
## The story runs from the case of that name (cases.gd). The Long Morning, on the title screen, is the same thing with no end but breakfast.
## Steps work as in story.gd.

const PATH := "user://decaf.save"
const POTS := [[13.6, 35.4], [33.6, 35.3], [48.6, 35.4], [68.4, 36.0], [81.6, 35.9], [96.4, 37.0], [110.2, 35.9], [17.2, 64.0], [35.6, 62.0], [70.0, 63.9], [86.4, 63.0], [104.6, 62.0], [56.6, 50.0]]
const HARD := [["Light sleeper", "You were up at seven anyway.", 0.7, 10], ["One sugar", "How it comes.", 1.0, 8], ["Black", "No milk. No mercy. No milk.", 1.45, 6]]

var s: Story
var night: Night
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Lines, noises ([null, "bonk"]) and things that happen ([func]).
func talk(lines: Array) -> void:
	g.lock()
	for l: Array in lines:
		if l[0] is Callable: await l[0].call()
		elif l[0] == null: Sound.play(l[1])
		else: await say(l[0], l[1])
	g.hush()
	g.loose()


func _put(who: String, x: float, z: float, turn: float, pose := "stand") -> Person:
	return g.place.person(who, x, z, turn, pose)


## Everything that every step out there has in common.
func _step(q: Dictionary) -> Dictionary:
	q.merge({"aside": true, "no_cases": true, "place": "pudding",
		"tick": func(dt: float) -> void: if night: night.tick(dt),
		"horde": func(id: String) -> void: if night: night.shove(id),
		"hints": func() -> String: return "%s coffee     %s shove     %s run     %s sneak     %s light" % [Controls.key("lecture"), Controls.key("use"), Controls.key("run"), Controls.key("sneak"), Controls.key("torch")] if night and night.cap > 0 else "%s shove     %s run     %s sneak" % [Controls.key("use"), Controls.key("run"), Controls.key("sneak")],
		"slow": func() -> float: return night.drag() * (1.45 if night.on("shot") else 1.0) if night else 1.0})
	return q


func _fresh(cups: int) -> void:
	if night: night.stop()
	night = Night.new(g)
	night.cups = cups
	night.cap = 8 if cups > 0 else 0
	night.fell = _nodded


func _nodded() -> void:
	g.lock()
	g.norb.pose = "lie"
	Sound.play("sleep")
	await g.wait(0.8)
	await g.ui.fade(1.0, 0.6)
	if not g.robot: await g.ui.title("YOU NODDED OFF", Fresh.of(["It Was Quite Nice, Actually.", "Somebody Leaned On You, And You Leaned Back.", "You Dreamed About Toast."]), 1.8)
	var at: Variant = g.place.spots.get(s.now.get("back", s.now.get("spot", "porch")))
	g.norb.position = g.place.nearest_free(at)
	g.norb.pose = "stand"
	night.awake = 1.0
	night.cups = night.cap
	night.scatter(g.norb.position)
	if s.now.has("again"): s.now.again.call()
	g.loose()
	await g.ui.fade(0.0, 0.6)


func _near(spot: String, flag: String, far := 2.6) -> void:
	if g.busy == 0 and not G.did(flag) and g.place.spots.has(spot) and g.norb.position.distance_to(g.place.spots[spot]) < far: s.done(flag)


# ================================================================ half past five

func steps() -> Array:
	return [
	_step({"id": "dc_wake", "spot": "hall", "turn": 90.0, "hour": 5.3, "title": ["MAPLE STREET, 5:18 AM.", "The Decaf Incident"], "goal": "See if Mom's all right", "sub": "She's in the kitchen. She's making a noise.", "at": "@Mom", "need": ["dc_seen"],
		"cast": func() -> void:
			_put("Mom", 17.4, 29.8, 200, "shamble")
			_props(),
		"run": func() -> void:
			_fresh(0)
			Sound.music("decaf")
			g.ui.fade(0.0, 0.8)
			await g.wait(0.9)
			await talk([["Norb", "It's five in the morning. Nobody's up at five in the morning. That's when I go to bed."], [null, "groan"], ["Norb", "...Mother?"]]),
		"on": {"@Mom": func() -> void:
				var m: Person = g.place.folk["Mom"]
				await talk([["Norb", "Mother? Why are you walking like that?"], [func() -> void: m.face_to(g.norb.position); Sound.play("groan"); await g.wait(1.0)], ["Mom", "Cof... feeeee..."], ["Norb", "..."], ["Mom", "Sit up... straight... they're all... behind the couch..."], ["Norb", "WHO'S behind the couch?"], ["Norb", "It's happened. It's finally happened."], ["Norb", "I've planned for this. I've got a kit. It's under the TV. Behind the Christmas things. Behind the OTHER Christmas things."]])
				s.done("dc_seen")}}),

	_step({"id": "dc_kit", "back": "kitchen", "goal": "Get the kit", "sub": "By the TV, in the living room. IN CASE OF END.", "at": "dc_kit", "need": ["dc_kitted"],
		"cast": func() -> void:
			_put("Mom", 17.4, 29.8, 200, "shamble")
			_props(),
		"run": func() -> void: _fresh(0),
		"on": {"dc_kit": func() -> void:
			await talk([["Norb", "\"IN CASE OF END.\" One water cannon. One thermos. One hat, spare. One can of coffee, best before 1999."], ["Norb", "They're groaning for coffee. So we GIVE them coffee. In the face. From a distance."], [null, "item"], [func() -> void:
				g.place.remove("dc_kit")
				_fresh(8)
				g.norb.pose = "hold"
				await g.wait(0.8)
				g.norb.pose = "stand"]])
			s.done("dc_kitted")}}),

	_step({"id": "dc_mom", "back": "living", "goal": "Wake Mom up", "sub": "", "at": "@Mom", "need": ["dc_momup"],
		"cast": func() -> void: _props(),
		"run": func() -> void:
			if night == null or night.cap == 0: _fresh(8)
			g.ui.goal("Wake Mom up", "{lecture}: coffee. Point it at her. Say sorry.")
			s.now["sub"] = "{lecture}: coffee. Point it at her. Say sorry."
			night.add(_put("Mom", 17.4, 30.4, 270, "shamble"), 1, "Oh! ...Is it Thursday?")
			night.on_wake = func(p: Person) -> void:
				if p.who == "Mom": _mom_up()}),

	_step({"id": "dc_out", "back": "porch", "goal": "Get to the Greasy Comet", "sub": "Across from home, on Gravy Boulevard. Fill up at the hot pots.", "at": "diner", "need": ["dc_there"],
		"cast": func() -> void: _props(),
		"run": func() -> void:
			_fresh(8)
			_pots(13)
			_crowd()
			Sound.music("decaf")
			await talk([["Norb", "Oh, boy. It's ALL of them. It's the whole town."], ["Norb", "They can't see so well. They can hear running. And if enough of them lean on me, I'll go too. It's very warm."]]),
		"tick": func(dt: float) -> void:
			if night: night.tick(dt)
			_near("diner", "dc_there", 3.0),
		"on": _pot_uses()}),

	_step({"id": "dc_beans", "spot": "diner", "turn": 200.0, "goal": "Wake Wanda", "sub": "She's face down on the counter. There's a tender stuck to her.", "at": "@Wanda", "need": ["dc_brew"],
		"cast": func() -> void:
			_props()
			_put("Wanda", 12.4, 56.8, 0, "bored"),
		"run": func() -> void:
			if night: night.stop()
			night = null
			g.ui.fade(0.0, 0.5),
		"on": {"@Wanda": _wanda,
			"dc_sacks": func() -> void: await talk([["Norb", "\"SLEEPY JOE'S. HALF PRICE.\" There's little writing. There's ALWAYS little writing. \"DECAFFEINATED.\""], ["Norb", "...Who DOES that?"]])}}),

	_step({"id": "dc_siege", "back": "diner", "hour": 6.3, "goal": "Find out what they're dreaming", "sub": "They're all in here, and they're all talking. The Sheriff's the loudest.", "at": _next_said, "need": ["dc_held"], "hints": func() -> String: return "%s: listen" % Controls.key("use"),
		"cast": func() -> void:
			_props()
			_put("Wanda", 12.4, 56.8, 0)
			for q: Array in SAID:
				var at := g.place.nearest_free(Vector3(q[1], 0, q[2]))
				_put(q[0], at.x, at.z, q[3], "shamble"),
		"run": func() -> void:
			if night: night.stop()
			night = null
			said = 0
			quiet = 0.0
			Sound.music("decaf")
			await talk([[null, "door"], ["Norb", "They're IN! They're all IN! They're..."], ["Norb", "..."], ["Norb", "They've gone to their usual seats."], ["Wanda", "The urn wants a minute and a half, hon. Don't wake them till there's something to give them."], ["Norb", "They're talking. Every one of them. ...It's all the same conversation."]]),
		"tick": func(dt: float) -> void: if g.busy == 0: quiet += dt,
		"on": _said_uses()}),

	_step({"id": "dc_rain", "spot": "square2", "turn": 200.0, "hour": 6.8, "goal": "Hook the urn up to the hydrant", "sub": "Forty gallons. One town. One hose.", "at": "dc_urn", "need": ["dc_poured"],
		"cast": func() -> void:
			_props()
			_put("Wanda", 82.8, 64.0, 90)
			for i in ASLEEP.size(): _put(ASLEEP[i][0], 78.0 + (i % 4) * 2.6, 67.0 + (i / 4) * 1.7, 180.0 + i * 13.0, "shamble"),
		"run": func() -> void:
			if night: night.stop()
			night = null
			g.ui.fade(0.0, 0.5)
			await talk([["Wanda", "It's brewed! It's forty gallons! Where do you WANT it, hon?"], ["Norb", "EVERYWHERE, Wanda. I want it everywhere."]]),
		"on": {"dc_urn": _rain},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 1.0)
			if not g.robot:
				await g.ui.title("THIS IS HOW YOU MISSED BREAKFAST", "It Was Eggs.", 2.8)
			for id: String in ["dc_urn", "dc_kit", "dc_sacks"]: g.place.remove(id)
			for i in 13: g.place.remove("dc_pot%d" % i)
			g.loose()
			s.come_back()})]


const ASLEEP := [["Sheriff Buckley", "Swamp... GAS! What? Who? What time's it?"], ["Mrs. Hendershot", "I wasn't asleep. I was listening with my eyes shut."], ["Brad", "Bro. BRO. I was having the SAME DREAM as everybody."], ["Gus", "...Is it cows?"], ["Ms. Quill", "Shhh. Oh. Sorry. Reflex."], ["Dot", "Who's minding the store? ...Me? ME?"], ["Kiran", "Did I miss Thursday?"], ["Carl", "Fore! ...Where am I?"]]


## What's put out for the morning, if it isn't out already.
func _props() -> void:
	var p := g.place
	var id: String = s.now.id
	if id in ["dc_wake", "dc_kit"] and not p.things.has("dc_kit"):
		p.put("dc_kit", 13.7, 33.3, 0, {}, Places.u("dc_kit", "A crate", "\"IN CASE OF END.\" It's not the end yet. I'm not allowed to open it till it's the end.", {"reach": 1.7}))
	if id in ["dc_beans", "dc_siege"] and not p.things.has("dc_sacks"):
		p.put("dc_sacks", 16.4, 57.2, 0, {}, Places.u("dc_sacks", "Sacks of beans", "Decaf. Forty pounds of it. It smells like nothing."))
	if id == "dc_rain" and not p.things.has("dc_urn"):
		p.put("dc_urn", 85.8, 65.6, 0, {}, Places.u("dc_urn", "The big urn", "", {"reach": 1.9}))
	p._mark_paths()


func _pots(n: int) -> void:
	for i in n:
		if not g.place.things.has("dc_pot%d" % i):
			g.place.put("dc_pot", POTS[i][0], POTS[i][1], 0, {}, Places.u("dc_pot%d" % i, "Hot coffee", "", {"reach": 1.5}))
	g.place._mark_paths()


func _pot_uses() -> Dictionary:
	var d := {}
	for i in 13: d["dc_pot%d" % i] = func() -> void: night.fill("dc_pot%d" % i)
	return d


func _crowd() -> void:
	var spots := [[24, 38], [34, 40], [41, 37], [52, 39], [55, 44], [57, 52], [50, 41], [22, 41], [30, 43], [54, 60], [50, 66], [44, 65], [38, 67], [30, 65], [26, 68], [22, 65], [16, 67], [60, 66], [64, 40], [12, 66]]
	for i in spots.size():
		var at := g.place.nearest_free(Vector3(spots[i][0], 0, spots[i][1]))
		if i < ASLEEP.size(): night.add(_put(ASLEEP[i][0], at.x, at.z, randf() * 360.0, "shamble"), 2 if ASLEEP[i][0] == "Gus" else 1, ASLEEP[i][1])
		else: night.spawn(at)


func _mom_up() -> void:
	await g.wait(0.7)
	var m: Person = g.place.folk["Mom"]
	g.face(m, g.norb)
	await talk([["Mom", "NORBERT! Why am I wet? What time is it?"], ["Norb", "You were one of THEM, Mother. You've been asleep on your feet."], ["Mom", "I've been up all night, hon. We ALL have."], ["Norb", "Who's all? Doing WHAT?"], ["Mom", "..."], ["Mom", "Bingo."], ["Norb", "Bingo's been canceled for SIX YEARS."], ["Mom", "I had three cups of Wanda's this morning, and it didn't touch the sides. Go and see if she's all right. And wear a jacket."], ["Norb", "I'm WEARING a jacket."]])
	s.done("dc_momup")


func _wanda() -> void:
	await talk([["Norb", "Wanda. WANDA. I'm sorry about this."], [null, "splash"], [func() -> void:
		g.place.folk["Wanda"].pose = "stand"
		await g.wait(0.6)], ["Wanda", "...Two eggs, over ea... Norb? I've poured four hundred cups since midnight. They just keep coming."], ["Norb", "Where'd you get the beans?"], ["Wanda", "They were half PRICE, hon."],
		["Norb", "Wanda. Read me the bag."], ["Wanda", "\"Sleepy Joe's. De...\""], ["Wanda", "\"...caffeinated.\""], ["Wanda", "Oh, no."], ["Norb", "You've given an entire town a hot drink and a bedtime story."], ["Norb", "I've got a tin. It's from 1999. It's more of a brick. How big's your urn?"], ["Wanda", "Forty gallons. It'll take a minute and a half."], [null, "groan"], ["Norb", "...They can SMELL it."]])
	s.done("dc_brew")


## One long sentence, and each of them has a bit of it: [who, where, which way they're facing, what they say, what he makes of it].
## Whoever comes next is in what they say. If he can't tell who that is, the arrow can, after a while.
const SAID := [["Sheriff Buckley", 14.6, 58.9, 60, [["Sheriff Buckley", "Zzz... places... everybody, places... Ida... is he on the step?"], ["Norb", "Is WHO on the step?"]]],
	["Mrs. Hendershot", 16.4, 61.9, 200, [["Mrs. Hendershot", "Zzz... he's at the gate, dear... he's tying his shoe... Would the curtain please stop breathing..."], ["Norb", "I tie my shoe at the gate. It's a good gate for it. ...What curtain?"]]],
	["Gus", 20.4, 58.7, 300, [["Gus", "Zzz... I'm a curtain... I'm doin' my best... who's got the string..."], ["Norb", "He's standing very still. He's better at it than some curtains."]]],
	["Dot", 11.4, 59.0, 90, [["Dot", "Zzz... I've got the string, hon... there's two hundred on it... I'm not letting go till Carl's done counting..."], ["Norb", "Two hundred WHAT?"]]],
	["Carl", 18.2, 58.4, 180, [["Carl", "Zzz... thirty two... thirty three... it's a lot to light... would somebody tell the bro to get off his phone..."], ["Norb", "They're all hiding. In the dark. They're waiting for some poor man."]]],
	["Brad", 13.4, 61.2, 120, [["Brad", "Zzz... I'm not filming, bro... I'm on the light switch... she said no talking... she's got a FINGER up..."], ["Norb", "I know that finger. I've had that finger since second grade."]]],
	["Ms. Quill", 17.6, 60.4, 270, [["Ms. Quill", "Zzz... shhh... not until we hear the door... Kiran... has he left the basement?"], ["Norb", "He lives in a basement? They're going to jump out at a man who lives in a..."]]],
	["Kiran", 15.4, 60.4, 0, [["Kiran", "Zzz... he never leaves, man... he's never going to... wait... wait..."], ["Kiran", "...He's left."]]]]
var said := 0 # how far through it he is
var quiet := 0.0 # since the last of it


func _next_said() -> String: return "@" + SAID[said][0] if said < SAID.size() and (said == 0 or quiet > 9.0 or g.robot) else ""


func _said_uses() -> Dictionary:
	var d := {}
	for i in SAID.size(): d["@" + SAID[i][0]] = _listen.bind(i)
	return d


func _listen(i: int) -> void:
	if said >= SAID.size(): return
	if i != said:
		quiet += 4.0
		var who: String = SAID[i][0]
		await talk([[who, Fresh.of(["Zzz... is it me yet...", "Zzz... not my turn...", "Zzz... I go after somebody..."]) if i > said else "Zzz... I've done mine..."]])
		return
	await talk(SAID[i][4])
	said += 1
	quiet = 0.0
	if said < SAID.size():
		var l: Array = SAID[i][4][0]
		s.now["sub"] = "%s: \"%s\"" % [SAID[i][0], str(l[1]).trim_prefix("Zzz... ").trim_suffix("...")]
		g.ui.goal(s.now.goal, s.now.sub)
		return
	await _leap()


## They've been practicing it since midnight, and they do it for him, with their eyes shut.
func _leap() -> void:
	g.lock()
	g.ui.goal("", "")
	await g.walk(g.norb, Vector3(15.2, 0, 61.6), 2.2)
	Sound.play("ding")
	await say("Norb", "That was the door. I only LEANED on it.")
	Sound.play("thump")
	g.ui.fade(0.55, 0.15)
	for q: Array in SAID:
		var p: Person = g.place.folk[q[0]]
		p.face_to(g.norb.position)
		p.pose = "cower"
	await g.wait(1.0)
	await say("Norb", "They've all got down. All at once. Wanda? What are they doing?")
	await say("Sheriff Buckley", "Zzz... not yet... not yet... NOW...")
	g.ui.fade(0.0, 0.1)
	g.stage.shake = 0.4
	for q: Array in SAID: g.place.folk[q[0]].pose = "cheer"
	Sound.play("pop")
	await say("Everybody", "SUR...")
	Sound.play("ding")
	await g.wait(0.6)
	for q: Array in SAID: g.place.folk[q[0]].pose = "shamble"
	await talk([["Wanda", "That's the urn! It's DONE!"], ["Norb", "SUR? Sur WHAT? They never finished it!"], ["Norb", "...SURRENDER. They were going to tell him to surrender."], ["Wanda", "..."], ["Wanda", "That'll be it, hon. Help me with this. It goes out the back."], ["Norb", "Is there a back?"], ["Wanda", "There's a hatch. For the pies."]])
	g.loose()
	await g.ui.fade(1.0, 0.5)
	s.done("dc_held")


func _rain() -> void:
	g.lock()
	await say("Norb", "Hose on the urn. Urn on the hydrant. This is the hydrant that does the whole town.")
	await say("Norb", "Good MORNING, Pudding Falls.")
	g.norb.pose = "hold"
	Sound.play("clunk")
	await g.wait(0.5)
	var f := Spray.new()
	g.place.add_child(f)
	f.position = Vector3(84.6, 0.6, 64.4)
	Sound.play("splash")
	Sound.play("whoosh")
	g.stage.shake = 0.8
	g.cam(Vector3(82.6, 0, 66.6), 14.0)
	await g.wait(1.4)
	for q: Array in ASLEEP:
		g.place.folk[q[0]].pose = "cheer"
		Sound.play("pop", -8.0, randf_range(0.8, 1.3))
		await g.wait(0.15)
	g.set_hour(8.0)
	await say("Brad", "It's raining COFFEE!")
	await say("Mrs. Hendershot", "It's got SUGAR in it!")
	for q: Array in ASLEEP: g.place.folk[q[0]].pose = "stand"
	g.cam_back()
	var b: Person = g.place.folk["Sheriff Buckley"]
	await g.walk(b, Vector3(83.6, 0, 66.4), 2.2)
	g.face(b, g.norb)
	await say("Sheriff Buckley", "Plunkett. Did you hook a coffee urn to the municipal water supply?")
	await say("Norb", "Sheriff, you walked into a mailbox, and you APOLOGIZED to it.")
	await say("Sheriff Buckley", "...")
	await say("Sheriff Buckley", "Is there any left?")
	await say("Norb", "What were you all doing? Up all night? The whole town?")
	await say("Sheriff Buckley", "...")
	await say("Ms. Quill", "Book club.")
	await say("Dot", "Bowling.")
	await say("Sheriff Buckley", "Swamp gas.")
	await say("Norb", "ONE of those isn't true. And you all talk in your sleep. I've got it on my hand. \"Is he on the step? Not yet. NOW.\"")
	await say("Mrs. Hendershot", "That's a very old lullaby, dear.")
	await say("Norb", "Who's the man in the basement?")
	await say("Sheriff Buckley", "...It's a very sad lullaby, son.")
	g.hush()
	f.queue_free()
	g.loose()
	s.done("dc_poured")


class Spray extends CPUParticles3D:
	func _init() -> void:
		amount = 500
		lifetime = 2.6
		local_coords = false
		direction = Vector3(-0.25, 1, 0.25)
		spread = 32.0
		gravity = Vector3(0, -7.0, 0)
		initial_velocity_min = 6.0
		initial_velocity_max = 10.5
		scale_amount_min = 0.6
		scale_amount_max = 1.6
		var q := SphereMesh.new()
		q.radius = 0.07
		q.height = 0.14
		q.radial_segments = 6
		q.rings = 3
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.albedo_color = Color("7a4a24")
		q.material = m
		mesh = q


# ================================================================ The Long Morning

## Its own steps, from the title screen. `G.looks.hard` is which of the three.
func long_steps() -> Array:
	return [_step({"id": "lm_play", "spot": "porch", "turn": 0.0, "hour": 4.0, "ch": 1, "need": ["lm_never"], "at": func() -> String: return night.look_at_this() if night else "",
		"cast": func() -> void: _pots(13),
		"run": func() -> void: _long(),
		"on": _pot_uses()})]


const STARTS := [["porch", 0.0], ["square2", 200.0], ["diner", 0.0], ["dc_east", 0.0]]


## The same, for Wanda, in the middle of the main game: see extras/nodoff.gd.
func shift_steps() -> Array:
	return [_step({"id": "nd_shift", "spot": "diner", "turn": 0.0, "hour": 4.0, "need": ["nd_done"], "at": func() -> String: return night.look_at_this() if night else "",
		"cast": func() -> void: _pots(13),
		"run": func() -> void: _long(),
		"on": _pot_uses(),
		"leave": ["That's enough coffee", func() -> void: # he can walk out of it: nothing's lost, and nothing's paid
			if night: night.stop()
			night = null
			s.done("nd_done")],
		"after": func() -> void:
			if g.ui.black.color.a < 0.9: await g.ui.fade(1.0, 0.6)
			for i in 13: g.place.remove("dc_pot%d" % i)
			s.come_back()})]


## By itself, from the title screen, and not one of Wanda's shifts.
func _alone() -> bool: return G.special == "decaf"


func _hard() -> int: return clampi(int(G.looks.get("hard", "1")) if _alone() else NodOff.num("hard"), 0, 2)


func _long() -> void:
	var h: Array = HARD[_hard()]
	var first: bool = _alone() and not Saves.card("decaf", Saves.at("decaf")).get("taught", false) and not g.robot
	if _alone(): G.flags["files"] = false
	for who: String in g.place.folk.keys(): g.place.drop(who) # they're out there. They're just not UP
	g.place.spots.merge({"dc_east": Vector3(104.0, 0, 40.0)}, true)
	if not first and _alone(): # somewhere else, now that he knows how it goes
		var at: Array = STARTS.pick_random()
		g.norb.position = g.place.nearest_free(g.place.spots[at[0]])
		g.norb.turn(deg_to_rad(at[1]), true)
		g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)
		g.place.enter(g.norb.position)
	_fresh(h[3])
	night.cap = h[3]
	night.cups = h[3]
	night.long = float(h[2])
	night.know = true
	night.dry = true
	night.fell = _over.bind(false)
	night.held = _over.bind(true)
	night.plan = Morning.EVENTS.keys()
	night.plan.shuffle()
	night.friends = Night.FRIENDS.keys()
	night.friends.shuffle()
	for c: Array in [[60, 40], [40, 42], [96, 40], [30, 66], [70, 67]]: night.around.append(Vector3(c[0], 0, c[1]))
	Sound.music("decaf")
	g.lock()
	if not g.robot: await g.ui.title("THESE ARE THE FINAL HOURS OF SLEEP", "The Long Morning" if _alone() else "The Early Shift", 1.8)
	g.loose()
	g.ui.fade(0.0, 0.8)
	if first: night.teach()
	else: night.say_so("Stay awake until breakfast", "It's at nine. Fill up wherever there's steam. The arrow points at something good.")


func _over(won: bool) -> void:
	g.lock()
	var n := night
	n.calm_down()
	g.norb.pose = "cheer" if won else "lie"
	Sound.play("win" if won else "sleep")
	if won:
		for q in n.list:
			if q.state != "up" and is_instance_valid(q.p):
				q.p.pose = "cheer"
				Sound.play("pop", -14.0, randf_range(0.8, 1.3))
	await g.wait(1.6 if won else 1.2)
	await g.ui.fade(1.0, 0.7)
	var clock := "%d:%02d AM" % [int(g.hour), int(fmod(g.hour, 1.0) * 60)]
	var hours := 5 if won else int(n.gone / Morning.HOUR)
	var lines := [["%d woken up" % n.woken, n.woken * 10]]
	if not n.friends_up.is_empty(): lines.append(["%d you know by name" % n.friends_up.size(), n.friends_up.size() * 40])
	if n.gone >= 6.0: lines.append(["Awake for %d:%02d" % [int(n.gone / 60.0), int(n.gone) % 60], int(n.gone / 6.0)])
	if n.clean > 0: lines.append(["%s nobody leaned" % ("An hour" if n.clean == 1 else "%d hours" % n.clean), n.clean * 50])
	if n.streak_best >= 10: lines.append(["%d in a row" % n.streak_best, n.streak_best * 2])
	if won: lines.append(["Breakfast", 250])
	var score := 0
	for q: Array in lines: score += int(q[1])
	var best := Saves.best("decaf") if _alone() else NodOff.num("best")
	if _alone():
		if score > best:
			Settings.decaf = maxi(score, Settings.decaf)
			Settings.save()
		if not g.robot: Saves.scored("decaf", score)
	n.stop()
	night = null
	if won and not g.robot: await _breakfast(n)
	var hard := _hard()
	var got := ", ".join(n.picks.map(func(k: String) -> String: return Morning.PICKS[k][0]))
	var tip := "" if won else str(Morning.TIPS["empty" if n.cups == 0 else "leaned" if n.leant > 12.0 else "loud" if hours < 2 else "slow"])
	var pay := 0 if _alone() else NodOff.shift_over(score, won, n.woken)
	if pay > 0: tip = "%d Good Boy Points, and pie.  %s" % [pay, tip]
	if g.robot and not _alone():
		g.loose()
		s.done("nd_done")
		return
	var rows := [["Again", func() -> void: _again()]]
	if hard != (2 if won else 0): rows.append(["Something harder" if won else "Something easier", func() -> void: _again(hard + (1 if won else -1))])
	rows.append(["Back to the title" if _alone() else "That's enough coffee", func() -> void:
		for c in g.ui.over.get_children(): c.queue_free()
		g.busy = 0
		if _alone():
			s.tell("")
			g.title()
		else: s.done("nd_done")])
	g.ui.black.color.a = 0.0 # or how it went is behind it, and all there is to see is black
	g.ui.over.add_child(Morning.Check.new({"head": "YOU MADE BREAKFAST" if won else "YOU NODDED OFF", "when": "%s, %s" % [HARD[hard][0], "9:00 AM" if won else clock],
		"score": score, "best": best, "lines": lines, "got": "With: " + got if got != "" else "", "tip": tip, "rows": rows}))


## The table, the sun, and his mother.
func _breakfast(n: Night) -> void:
	g.set_hour(9.0, true)
	g.ui.goal("")
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(g.place.spots.porch)
	var m := _put("Mom", g.norb.position.x + 1.2, g.norb.position.z + 0.2, 270)
	m.position = g.place.nearest_free(m.position)
	g.face(m, g.norb)
	g.face(g.norb, m)
	var at := 0
	for who in n.friends_up:
		if who == "Mom": continue
		var spot := g.place.nearest_free(g.norb.position + Vector3(-3.0 + at * 1.7, 0, 3.0))
		g.face(_put(who, spot.x, spot.z, 0), g.norb)
		at += 1
	g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)
	g.place.enter(g.norb.position)
	Sound.music("cozy")
	await g.ui.title("NINE O'CLOCK", "Breakfast.", 1.4)
	await g.ui.fade(0.0, 0.8)
	await talk(Morning.LAST[int(Settings.decaf + n.woken) % Morning.LAST.size()])
	await g.ui.fade(1.0, 0.7)


func _again(hard := _hard()) -> void:
	for c in g.ui.over.get_children(): c.queue_free()
	g.busy = 0
	if not _alone():
		NodOff.box()["hard"] = hard
		s._enter()
		return
	Settings.decaf_hard = hard
	Settings.save()
	G.wipe()
	G.looks["hard"] = str(hard)
	g.begin()


# ================================================================ the sleepers

class Night extends RefCounted:
	const WOKE := ["Is it nine?", "I was having a lovely dream about a filing cabinet.", "Who's driving? WHO'S DRIVING?", "Five more minutes. ...No? Okay.", "Is this decaf? ...Oh, thank goodness.", "I left the oven on in 1986.", "It's a school day! ...I'm fifty.", "Did somebody say pancakes?", "I'm up. I'm up, I'm up, I'm up.", "Ow. HOT. Thank you."]
	const MOAN := ["Cof... feeee...", "Fiiive... more... minutes...", "Snooooze...", "Miiilk... no sugar...", "Mondaaay...", "Laaatte..."]
	## What the ones he knows are saying in their sleep. They've all been up since midnight, practicing the same thing.
	const DREAMS := {"Sheriff Buckley": ["Is it now? ...Is it NOW?", "Surp... no... not yet..."], "Mrs. Hendershot": ["Get down... he'll see your hat...", "Somebody's breathing... it's Gus..."], "Brad": ["I'm not... filming it, bro...", "My foot's... asleep..."],
		"Gus": ["I'm behind... the curtain...", "Yep... I'm a curtain..."], "Ms. Quill": ["Shhh... he's on the step...", "Everybody... shhh..."], "Dot": ["Two hundred... blow... blow...", "Who's got... the string..."],
		"Kiran": ["Gerald says... he hasn't left...", "He never... leaves..."], "Carl": ["Thirty three... thirty four...", "That's a lot... of candles..."]}
	const HEARD := {1: "They're talking in their sleep. I'll write it on my hand.", 3: "It's all the same dream. And it isn't about coffee.", 5: "I'm running out of hand."}
	var heard := {}
	var g: Game
	var list: Array[Dictionary] = []
	var awake := 1.0
	var cups := 0
	var cap := 0
	var woken := 0
	var gone := 0.0 # how long it's been
	var cool := 0.0
	var fell: Callable
	var held: Callable
	var on_wake: Callable
	var over := false
	var hud: Hud
	# more of them
	var rate := 0.0
	var most := 0
	var next := 2.0
	var around: Array = []
	var know := false # they know where he is, wherever that is
	var long := 0.0 # The Long Morning, and how hard
	var dry := false # a pot's empty for a bit once it's been used
	var empty := {}
	# a door
	var door := ""
	var boards := 0
	var left := 0.0
	var made := 0
	# lying about in the street, for ten or twelve seconds each
	const FINDS := {"shot": ["Double espresso", "Twice the speed. Half the blinking.", 14.0], "clock": ["Alarm clock", "It's got two bells and no manners.", 0.0], "thermos": ["Thermos", "Two more cups. For good.", 0.0], "tender": ["Breakfast tender", "It was on the ground. It's STILL breakfast.", 0.0],
		"record": ["Accordion record", "They can't resist it. Nobody knows why.", 13.0], "brim": ["Very wide brim", "Nobody can lean on me. They can't reach.", 16.0]}
	# people worth waking up: [how many cups, what they say, where, what they do]
	const FRIENDS := {"Mom": [2, "Norbert! You're UP! ...Have you got a jacket?", Vector3(20, 0, 41.4), "Mom's put a pot on. AWAKE goes down slower."], "Wanda": [2, "Who's making this coffee? It's terrible. Move over.", Vector3(18, 0, 64.6), "Wanda's filled every pot in town."], "Sheriff Buckley": [3, "Everybody BACK! Nothing to lean on here!", Vector3(82, 0, 37.0), "The Sheriff's moved everybody along."],
		"Mrs. Hendershot": [2, "Is it a school night? Pass me that broom.", Vector3(34, 0, 41.4), "Mrs. Hendershot's got a broom. She's on YOUR side."], "Kiran": [3, "Man. I've got forty alarm clocks in the back.", Vector3(108, 0, 41.4), "Every alarm clock in Circuit Barn went off."]}
	var perks := {}
	var lying := {} # what's on the ground: the thing's id, and which it is
	var next_find := 14.0
	var next_friend := 40.0
	var friends_up: Array[String] = []
	var broom := 0.0
	var calm := 1.0
	var decoy := Vector3.INF
	var truck: Node3D
	var bus := false
	var full := 0 # how many are still on it
	var stop_at := 0.0
	var broomed := 0.0
	var pushed := -9.0
	# what sets this one apart, see morning.gd
	var picks: Array = []
	var plan: Array = [] # what turns up at five, six, seven and eight
	var friends: Array = []
	var happening := ""
	var late := 0 # how many hours have gone by
	var since := 0.0 # since what's happening started
	var began := true
	var again_at := 0.0
	var crowed := 30.0
	var blew := -99.0
	var tips := 0
	var eaten := false
	var lesson := 0 # which part of being shown how
	var lesson_t := 0.0
	var taught: Person
	var short := false # only a street of them, in the main game (nodoff.gd)
	var decaf: Array = [] # pots with the wrong beans in
	# how it's gone
	var streak := 0
	var streak_best := 0
	var leant := 0.0
	var leant_now := false # in this hour
	var clean := 0

	func _init(game: Game) -> void:
		g = game
		hud = Hud.new()
		hud.n = self
		g.ui.add_child(hud)
		g.ui.move_child(hud, 0)

	func stop() -> void:
		if is_instance_valid(truck): truck.queue_free()
		truck = null
		if g.place:
			for id: String in lying: g.place.remove(id)
		over = true
		calm_down()
		for q in list:
			if is_instance_valid(q.p) and g.place and g.place.folk.get(q.p.who) == q.p: g.place.drop(q.p.who)
		list.clear()
		if is_instance_valid(hud): hud.queue_free()
		if g.torch and door != "": lock_door(false)

	func has(k: String) -> bool: return k in picks

	func say_so(what: String, more: String) -> void:
		g.story.now["goal"] = what
		g.story.now["sub"] = more
		g.ui.goal(what, more)

	## Whatever's going on this hour is over.
	func calm_down() -> void:
		if happening == "fog": Weather.force = ""
		if happening == "power" and g.stage: g.stage.relight()
		for id: String in decaf: _pot(id, false, "dry" if empty.has(id) else "")
		decaf = []
		happening = ""

	## The same pot, looking different: "" is hot, "dry" is brewing, "decaf" is a trap.
	func _pot(id: String, _now: bool, how: String) -> void:
		if not g.place or not g.place.things.has(id): return
		var q: Dictionary = g.place.things[id]
		var old: Node3D = q.node
		if str(old.get_meta("how", "")) == how: return
		var n := Kit.prop("dc_pot", {"how": how})
		n.set_meta("how", how)
		n.position = old.position
		n.rotation = old.rotation
		old.get_parent().add_child(n)
		for t: Vector2i in g.place.blocks: # it's in the way just as much as the last one
			for b: Array in g.place.blocks[t]:
				if b[1] == old: b[1] = n
		q.node = n
		old.queue_free()

	# ---------------------------------------------------------------- being shown how

	func teach() -> void:
		lesson = 1
		_lesson_one("Somebody's coming", "They're asleep, and they want to LEAN on you. Face them and press {lecture} for coffee.", 7.0)

	func _lesson_one(what: String, more: String, far: float) -> void:
		lesson_t = 0.0
		say_so(what, more)
		var at := _somewhere(g.norb.position, far - 1.5, far + 2.0)
		spawn(at if at != Vector3.INF else g.place.nearest_free(g.norb.position + Vector3(far, 0, 3)))
		taught = list[-1].p

	func _teach(dt: float) -> void:
		lesson_t += dt
		var there := is_instance_valid(taught) and list.any(func(q: Dictionary) -> bool: return q.p == taught and q.state != "up")
		var stuck := lesson_t > 45.0
		match lesson:
			1:
				if cups == 0: cups = 2 # he's only learning
				if not there or stuck:
					lesson = 2
					lesson_t = 0.0
					cups = 1
					say_so("Now fill up", "Wherever there's a HOT sign and steam. It wakes you up a bit too.")
			2:
				if cups == cap or stuck:
					lesson = 3
					cups = 0
					_lesson_one("Out of coffee, and here's another", "Get up close and press {use} to shove. It's free, and it buys you a moment.", 6.0)
			3:
				if not there or stuck or list.any(func(q: Dictionary) -> bool: return q.p == taught and q.state == "down"):
					lesson = 0
					cups = cap
					awake = 1.0
					Saves.note("decaf", Saves.at("decaf"), {"taught": true, "at": int(Time.get_unix_time_from_system())})
					g.ui.toast("That's all there is to it", "Coffee, pots, shoving. Now the rest of them.", UI.GREEN)
					say_so("Stay awake until breakfast", "It's at nine. The arrow points at something good.")

	# ---------------------------------------------------------------- the top of the hour

	func _next_hour() -> void:
		late += 1
		if not leant_now: clean += 1
		leant_now = false
		calm_down()
		began = false
		since = 0.0
		scatter(g.norb.position) # a second to breathe
		for q in list:
			if is_instance_valid(q.p): q.p.speed = 0.0
		g.norb.speed = 0.0
		Sound.play("bell", -4.0)
		var l := Morning.offer(picks)
		var i := int(await g.play(Morning.Pick.new({"l": l, "head": "%d AM" % (4 + late)})))
		if over: return
		take(l[clampi(i, 0, l.size() - 1)])

	func take(k: String) -> void:
		picks.append(k)
		if k == "flask":
			cap += 4
			cups = cap
		awake = minf(1.0, awake + 0.15)
		g.ui.toast(Morning.PICKS[k][0], Morning.PICKS[k][1], UI.GREEN)

	func _begin_event() -> void:
		began = true
		var k: String = plan[(late - 1) % plan.size()]
		var e: Array = Morning.EVENTS[k]
		say_so("%d AM: %s" % [4 + late, e[0]], e[1])
		g.bark(e[2])
		Sound.play("alert", -8.0)
		bring(k)

	func bring(k: String) -> void:
		happening = k
		again_at = 0.0
		var me := g.norb.position
		match happening:
			"fog": Weather.force = "fog"
			"power": Sound.play("clunk")
			"conga":
				var front := {}
				for i in 8:
					var at: Vector3 = _somewhere(me, 13.0, 19.0) if front.is_empty() else front.p.position + Vector3(randf(), 0, randf())
					if at == Vector3.INF: at = _any()
					spawn(g.place.nearest_free(at))
					var q: Dictionary = list[-1]
					q.deep = 2 if front.is_empty() else 1
					q.v = 1.15
					if front.is_empty():
						front = q
						q.front = true
						q.line = "I was leading? Leading WHERE?"
						q.p.wear(q.p.look.merged({"hat": "nightcap", "top": "e85a4a", "legs": "e85a4a"}, true)) # so he can be told from the rest
					else:
						q.behind = front
						q.place = i
			"big":
				var at := _somewhere(me, 13.0, 19.0)
				if at == Vector3.INF: at = _any()
				var p := g.place.person("Gus", at.x, at.z, 0, "shamble")
				p.scale = Vector3.ONE * 1.55
				add(p, 5, "...Is it cows?")
				list[-1].v = 0.8
				list[-1].big = true
			"joggers": _club(me)
			"beans":
				var pots := g.place.things.keys().filter(func(id: String) -> bool: return id.begins_with("dc_pot"))
				pots.shuffle()
				decaf = pots.slice(0, 5)
				for id: String in decaf: _pot(id, true, "decaf")

	func _any() -> Vector3: return g.place.nearest_free(around.pick_random())

	func _club(me: Vector3) -> void:
		var at := _somewhere(me, 15.0, 20.0)
		if at == Vector3.INF: at = _any()
		for i in 5:
			spawn(g.place.nearest_free(at + Vector3((i % 3) * 0.8, 0, (i / 3) * 0.8)))
			list[-1].v = 2.3
			list[-1].jog = true
			list[-1].sure = 9.0
			list[-1].line = Fresh.of(["Nine miles! ...What? WHERE?", "Did we win?", "I don't even LIKE running.", "Is this still the warm-up?"])

	func _event(dt: float) -> void:
		since += dt
		if not began:
			if since > 5.0: _begin_event()
			return
		again_at -= dt
		match happening:
			"power": if fmod(since, 0.3) < dt: g.stage._lamps(0.0)
			"joggers":
				if since > 40.0 and since - dt <= 40.0: _club(g.norb.position)
			"trash", "bus":
				if again_at <= 0.0 and truck == null and (happening == "trash" or since < 60.0):
					again_at = 24.0 if happening == "trash" else 40.0
					_drive()

	func _drive() -> void:
		bus = happening == "bus"
		truck = g.place.put("bus" if bus else "lm_truck", 3.0, 40.0, 90, {}, {"free": true, "y": 0.0})
		full = 8 if bus else 0
		stop_at = clampf(g.norb.position.x + randf_range(-6.0, 6.0), 16.0, g.place.x0 + g.place.w - 16.0)
		Sound.play("honk", 0.0, 0.5)

	func lock_door(on: bool) -> void:
		for dd in g.place.doors:
			if dd.id == door: dd.lock = "nailed" if on else ""
		g.place._mark_paths()

	func _dream(p: Person) -> void:
		g.bark(Fresh.of(DREAMS[p.who]), p)
		if heard.has(p.who): return
		heard[p.who] = 1
		var n := heard.size()
		if not HEARD.has(n): return
		await g.wait(2.4)
		if not over and g.busy == 0: g.bark(HEARD[n])

	func add(p: Person, deep := 1, line := "") -> void:
		list.append({"p": p, "state": "roam", "deep": deep, "line": line, "path": PackedVector3Array(), "think": randf(), "sure": 0.0, "moan": randf_range(1.0, 8.0), "t": 0.0, "v": randf_range(0.85, 1.35)})

	## Nobody in particular.
	func spawn(at: Vector3) -> void:
		made += 1
		var skins := ["e8c0a4", "d8a07c", "a87250", "7a5038", "e4b49a", "c88a64"]
		var look := {"skin": skins.pick_random(), "hair": ["2a2220", "6a4a2c", "c8a04a", "a8542a", "b8b0a8", "8a7a6a"].pick_random(), "hair_style": ["short", "bun", "curlers", "long", "spike", "ring", "curlers", "afro"].pick_random(), "belly": randf_range(0.0, 0.9), "tall": randf_range(0.88, 1.08)}
		var c: String = ["8ab0d0", "d8a0b8", "a8c89a", "e8d8a0", "b8a0d0", "d88a7a", "e8e4d8"].pick_random()
		if randf() < 0.35: look.merge({"dress": c, "pat": [4, 16, 8].pick_random(), "shoes": "e8a0b8"})
		else: look.merge({"top": c, "pat": [8, 16, 15].pick_random(), "legs": c, "shoes": "a87a5a"})
		if randf() < 0.3: look["hat"] = "nightcap"
		if randf() < 0.2: look["beard"] = ["full", "tache"].pick_random()
		var p := Person.make("Sleeper %d" % made, look)
		p.position = at
		p.pose = "shamble"
		g.place.add_child(p)
		g.place.folk[p.who] = p
		g.place.things["@" + p.who] = {"node": p, "at": at, "name": "Sleeper", "reach": 1.1, "look": "", "person": p}
		add(p, 2 if long > 0.0 and gone > 120.0 and randf() < 0.16 * long else 1)
		if long > 0.0 and gone > 75.0 and randf() < 0.1 + gone * 0.0005 * long: # they do it every morning. They don't have to be there for it
			list[-1].v = 2.35
			list[-1].jog = true
			list[-1].line = "Nine miles! ...What? WHERE?"

	func on(perk: String) -> bool:
		return perks.get(perk, 0.0) > 0.0

	## Where the arrow points: somebody worth waking, or something worth having.
	func look_at_this() -> String:
		for q in list:
			if FRIENDS.has(q.p.who) and q.state != "up": return "@" + q.p.who
		for id: String in lying: return id
		return ""

	func _extras(dt: float) -> void:
		var me := g.norb.position
		for k: String in perks.keys():
			perks[k] -= dt
			if perks[k] <= 0.0:
				perks.erase(k)
				if k == "record":
					decoy = Vector3.INF
					Sound.music("decaf")
		next_find -= dt
		if next_find <= 0.0 and lying.size() < 2:
			next_find = randf_range(20.0, 30.0)
			var kinds := FINDS.keys()
			if cap >= 14: kinds.erase("thermos")
			var at := _somewhere(me, 12.0, 26.0)
			if at != Vector3.INF:
				var id := "lm_find%d" % int(gone * 10.0)
				var k: String = kinds.pick_random()
				g.place.put("lm_find", at.x, at.z, 0, {"k": k}, Places.u(id, FINDS[k][0], "", {"free": true, "reach": 0.0}))
				lying[id] = k
		for id: String in lying.keys():
			if not g.place.things.has(id): lying.erase(id)
			elif g.place.things[id].at.distance_to(me) < 1.3: pick(id)
			else: g.place.things[id].node.rotation.y += dt * 1.6
		next_friend -= dt
		if next_friend <= 0.0:
			next_friend = 55.0
			for who: String in friends:
				if friends_up.has(who) or g.place.folk.has(who): continue
				var at := g.place.nearest_free(FRIENDS[who][2])
				if at.distance_to(me) < 9.0: continue
				var p := g.place.person(who, at.x, at.z, randf() * 360.0, "shamble")
				add(p, FRIENDS[who][0], FRIENDS[who][1])
				list[-1].v = 0.7
				g.ui.toast("%s is out there, asleep" % who, "Worth waking. Follow the arrow.", UI.AMBER)
				break
		if broom > 0.0: # she's having a lovely time
			broom -= dt
			broomed -= dt
			if broomed <= 0.0:
				broomed = 1.5
				var far := 9.0
				var best := {}
				for q in list:
					if q.state != "up" and q.p.position.distance_to(me) < far:
						far = q.p.position.distance_to(me)
						best = q
				if not best.is_empty():
					best.line = Fresh.of(["She HIT me!", "Ow! It's got BRISTLES!", "All right, all RIGHT!"])
					Sound.play("bonk", -8.0)
					_wake(best)
		if is_instance_valid(truck): _road(dt, me)

	func _road(dt: float, me: Vector3) -> void:
		var x := truck.position.x
		if bus and full > 0 and x >= stop_at: # everybody off
			again_at = maxf(again_at, 30.0)
			if fmod(since, 0.5) < dt:
				full -= 1
				spawn(g.place.nearest_free(truck.position + Vector3(randf_range(-1.5, 1.5), 0, 2.4)))
				Sound.play("thud", -12.0, randf_range(0.8, 1.2))
				if full == 0: Sound.play("honk", -4.0, 0.7)
			return
		truck.position.x += dt * (7.0 if bus else 9.0)
		if fmod(truck.position.x, 14.0) < dt * 9.0: Sound.from(truck.position, "honk", -4.0 - truck.position.distance_to(me) * 0.3, 0.5)
		if not bus:
			for q in list:
				if q.state != "up" and q.p.position.distance_to(truck.position) < 5.0:
					q.line = Fresh.of(["Is it TRASH day?", "I haven't put the BLUE one out!", "It's Thursday? Since WHEN?"])
					_wake(q)
		if absf(truck.position.x - me.x) < 3.0 and absf(truck.position.z - me.z) < 1.5:
			g.norb.position = g.place.nearest_free(Vector3(me.x, 0, truck.position.z + (3.0 if me.z >= truck.position.z else -3.0)))
			g.stage.shake = 0.4
			awake = maxf(0.05, awake - 0.1)
			g.bark("I'm WALKING here!")
		if truck.position.x > g.place.x0 + g.place.w - 4:
			truck.queue_free()
			truck = null

	func _somewhere(me: Vector3, a: float, b: float) -> Vector3:
		for i in 14:
			var r := randf() * TAU
			var at := me + Vector3(cos(r), 0, sin(r)) * randf_range(a, b)
			if at.x < g.place.x0 + 3 or at.z < g.place.z0 + 3 or at.x > g.place.x0 + g.place.w - 3 or at.z > g.place.z0 + g.place.d - 3: continue
			at = g.place.nearest_free(at)
			if g.place.room_of(at) < 0 and g.place.path(me, at).size() > 1: return at
		return Vector3.INF

	func pick(id: String) -> void:
		var k: String = lying[id]
		var at: Vector3 = g.place.things[id].at
		lying.erase(id)
		g.place.remove(id)
		Sound.play("item")
		g.ui.toast(FINDS[k][0], FINDS[k][1], UI.AMBER)
		if FINDS[k][2] > 0.0: perks[k] = FINDS[k][2]
		match k:
			"thermos":
				cap += 2
				cups = cap
			"tender":
				awake = 1.0
				Sound.play("munch")
				g.bark("Crumb's gone a bit soft. Still got it.")
			"clock": ring(at, 13.0)
			"record":
				decoy = at
				Sound.music("hill")
				for q in list: q.think = randf() * 0.4

	## Everybody round here is awake now. Whether they like it or not.
	func ring(at: Vector3, far: float, most_ := 99, bells := true) -> void:
		if bells:
			Sound.play("ring", 0.0, 1.2)
			g.stage.shake = maxf(g.stage.shake, 0.3)
		var n := 0
		var l := list.filter(func(q: Dictionary) -> bool: return is_instance_valid(q.p))
		l.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.p.position.distance_squared_to(at) < b.p.position.distance_squared_to(at))
		for q: Dictionary in l:
			if q.state == "up" or q.p.position.distance_to(at) > far: continue
			n += 1
			if n > most_: return
			_wake(q)

	func _friend(who: String) -> void:
		friends_up.append(who)
		g.ui.toast(who + "'s awake", FRIENDS[who][3], UI.GREEN)
		match who:
			"Mom": calm = 0.7
			"Wanda":
				for id: String in empty: _pot(id, false, "decaf" if id in decaf else "")
				empty.clear()
				cups = cap
				awake = 1.0
			"Sheriff Buckley": scatter.call_deferred(g.norb.position)
			"Mrs. Hendershot": broom = 40.0
			"Kiran": ring.call_deferred(g.norb.position, 200.0, 14)

	func scatter(at: Vector3) -> void:
		for q in list:
			if q.state == "up": continue
			if q.p.position.distance_to(at) < 14.0:
				var a := randf() * TAU
				q.p.position = g.place.nearest_free(at + Vector3(cos(a), 0, sin(a)) * randf_range(15, 20))
			q.state = "roam"
			q.sure = 0.0

	func leaning() -> int:
		return list.filter(func(q: Dictionary) -> bool: return q.state == "lean").size()

	func drag() -> float:
		return 1.0 / (1.0 + leaning() * 0.55)

	func tick(dt: float) -> void:
		if over: return
		if lesson == 0: gone += dt
		else: _teach(dt)
		cool -= dt
		for k: String in empty.keys():
			empty[k] -= dt
			if empty[k] <= 0.0:
				empty.erase(k)
				if k not in decaf: _pot(k, false, "")
		var me := g.norb.position
		var loud := 9.0 if g.norb.speed > 3.2 else 4.5 if g.norb.speed > 0.5 and not g.norb.sneaking else 1.6
		var lit := 11.0 if G.did("torch_on") else 7.5
		if has("slippers"): loud *= 0.6
		if happening == "fog": lit *= 0.5
		if g.robot: loud = 30.0
		if lesson > 0: loud = 30.0
		if long > 0.0 and lesson == 0:
			_long(dt)
			if over or g.busy > 0: return
		if left > 0.0:
			left -= dt
			if left <= 0.0:
				over = true
				held.call()
				return
		if rate > 0.0:
			next -= dt
			if next <= 0.0 and list.size() < most:
				next = rate * randf_range(0.7, 1.3)
				_arrive(me)
		var n := 0
		for q: Dictionary in list.duplicate():
			if not is_instance_valid(q.p):
				list.erase(q)
				continue
			_one(q, dt, me, loud, lit)
			if q.state == "lean":
				if on("brim"):
					q.state = "down"
					q.t = 1.2
					q.p.pose = "ground"
				else: n += 3 if q.has("big") else 1
		if n > 0:
			leant += dt
			leant_now = true
			streak = 0
		var tired := 0.0025 if long == 0.0 else (0.004 + late * 0.0016) * long * (0.5 if has("shower") else 1.0)
		if lesson > 0: tired = 0.0
		awake -= dt * calm * (tired + n * 0.08 * (0.5 if has("pillow") else 1.0) * Settings.by(0.6, 1.0))
		if Input.is_action_pressed("g_lecture") and cool <= 0.0: squirt()
		if g.robot:
			awake = 1.0
			cups = cap
			if cool <= 0.0: squirt()
		if awake <= 0.0 and lesson > 0: awake = 0.3
		if awake <= 0.0 and has("sandwich") and not eaten:
			eaten = true
			awake = 0.6
			scatter(g.norb.position)
			Sound.play("munch")
			g.ui.toast("The sandwich", "It was in your pocket. It was still warm.", UI.AMBER)
		if awake <= 0.0:
			awake = 0.0
			if long > 0.0: over = true
			fell.call()
		hud.queue_redraw()

	func _arrive(me: Vector3) -> void:
		for i in 12:
			var at: Vector3
			if around.is_empty() or long > 0.0 and i < 9:
				var a := randf() * TAU
				at = me + Vector3(cos(a), 0, sin(a)) * randf_range(12, 19)
			else: at = around.pick_random() + Vector3(randf_range(-2, 2), 0, randf_range(-2, 2))
			if at.x < g.place.x0 + 1 or at.z < g.place.z0 + 1 or at.x > g.place.x0 + g.place.w - 1 or at.z > g.place.z0 + g.place.d - 1: continue
			at = g.place.nearest_free(at)
			if g.place.room_of(at) >= 0 or at.distance_to(me) < 10.0 or g.place.path(at, me).size() < 3: continue
			spawn(at)
			return

	func _long(dt: float) -> void:
		g.hour = 4.0 + gone / Morning.HOUR # seven minutes to breakfast
		g._light_to = g.hour
		# it comes in waves: quiet at the top of the hour, and busy by the end of it
		var into := fmod(gone, Morning.HOUR) / Morning.HOUR
		var wave := 0.75 + into * 0.6
		rate = maxf(0.7, (4.6 / long - gone * 0.0095) / wave)
		most = int(minf(38.0, (7.0 + gone * 0.08) * long * wave))
		if late < 4 and gone >= (late + 1) * Morning.HOUR:
			_next_hour()
			return
		if late > 0: _event(dt)
		_extras(dt)
		if has("rooster"):
			crowed -= dt
			if crowed <= 0.0:
				crowed = 30.0
				Sound.play("cluck", 0.0, 0.7)
				ring(g.norb.position, 13.0, 2, false)
		if g.hour >= 9.0:
			over = true
			held.call()

	func _see(q: Dictionary, me: Vector3, loud: float, lit: float) -> bool:
		var p: Person = q.p
		var d := me - p.position
		if d.length() < loud: return true
		return d.length() < lit and p.facing().dot(d.normalized()) > 0.35 and g.place.clear(p.position, me)

	func _one(q: Dictionary, dt: float, me: Vector3, loud: float, lit: float) -> void:
		var p: Person = q.p
		var far := (me - p.position).length()
		q.t += dt
		q.moan -= dt
		if q.moan <= 0.0 and q.state in ["roam", "hunt", "bang"]:
			q.moan = randf_range(5.0, 13.0)
			if far < 13.0:
				Sound.from(p.position, "groan", -8.0 - far * 1.1, randf_range(0.75, 1.3))
				if p.visible and long == 0.0 and DREAMS.has(p.who): _dream(p)
				elif randf() < 0.5 and p.visible: g.bark(Fresh.of(MOAN), p)
		match q.state:
			"down": # shoved
				p.speed = 0.0
				if q.t > 3.4:
					p.pose = "shamble"
					q.state = "roam"
			"lean":
				p.pose = "shamble"
				p.speed = g.norb.speed
				var side := g.norb.position + Vector3(cos(q.side), 0, sin(q.side)) * 0.62
				p.position = p.position.lerp(side, 1.0 - exp(-dt * 12.0))
				p.face_to(me)
			"up": # awake, and off home
				if q.t > 1.6:
					p.speed = 2.6
					if q.path.is_empty(): q.path = g.place.path(p.position, p.position + Vector3(randf_range(-20, 20), 0, randf_range(-20, 20)).limit_length(18.0))
					_along(q, 2.6, dt)
				if q.t > 6.0 or q.t > 2.6 and not p.visible:
					list.erase(q)
					if p.who.begins_with("Sleeper"): g.place.drop(p.who)
			"bang":
				p.speed = 0.0
				if boards <= 0 or left <= 0.0: q.state = "hunt"
				elif q.t > 1.5:
					q.t = randf() * 0.4
					boards -= 1
					g.stage.shake = maxf(g.stage.shake, 0.12)
					Sound.play("bonk", -7.0, randf_range(0.7, 1.0))
					if boards <= 0:
						Sound.play("slam")
						lock_door(false)
						g.bark("They're IN! Use the COFFEE!")
			_:
				q.think -= dt
				if on("record"): q.sure = 0.0
				elif know and long == 0.0 or _see(q, me, loud, lit): q.sure = 4.0
				q.sure = maxf(0.0, q.sure - dt)
				var hunting: bool = q.sure > 0.0
				q.state = "hunt" if hunting else "roam"
				if q.has("behind") and is_instance_valid(q.behind.p) and q.behind.state != "up" and far > 1.6: # one behind the other
					var lead: Person = q.behind.p
					var spot := lead.position - lead.facing() * 0.8 * float(q.place)
					if q.think <= 0.0:
						q.think = 0.4
						q.path = g.place.path(p.position, spot)
					_along(q, q.v * (0.9 if p.position.distance_to(spot) < 0.7 else 1.7), dt)
					return
				if q.think <= 0.0:
					q.think = randf_range(0.45, 0.9) if hunting else randf_range(3.0, 7.0)
					var to := decoy if on("record") and decoy != Vector3.INF else me if hunting else me + Vector3(randf_range(-9, 9), 0, randf_range(-9, 9)) if know else p.position + Vector3(randf_range(-6, 6), 0, randf_range(-6, 6))
					q.path = g.place.path(p.position, to)
				if boards > 0 and door != "":
					var dd: Vector3 = g.place.things[door].at
					if p.position.distance_to(dd) < 1.5 and g.place.room_of(p.position) < 0:
						q.state = "bang"
						q.t = 0.0
						p.face_to(dd)
						return
				_along(q, q.v * (1.25 if hunting else 0.65) * (1.0 + (long - 0.7) * 0.3 + minf(gone, 420.0) * 0.0011 * long if long > 0.0 and not q.has("jog") else 1.0), dt)
				if far < 0.85 and not on("brim") and g.place.clear(p.position, me):
					q.state = "lean"
					q.side = atan2(p.position.z - me.z, p.position.x - me.x)
					Sound.play("thump", -6.0)
					if leaning() == 1 and randf() < 0.5: g.bark(Fresh.of(["Get off. You're so warm.", "No! No LEANING!", "He's DROOLING. On the coat."]))

	func _along(q: Dictionary, v: float, dt: float) -> void:
		var p: Person = q.p
		while not q.path.is_empty() and (q.path[0] - p.position).length() < 0.3: q.path.remove_at(0)
		var step := Vector3.ZERO
		if not q.path.is_empty(): step = ((q.path[0] - p.position) * Vector3(1, 0, 1)).normalized() * v * dt
		for o in list: # nobody likes to be stood in
			if o != q and o.state != "lean" and is_instance_valid(o.p):
				var d: Vector3 = p.position - o.p.position
				if d.length() < 0.6 and d.length() > 0.01: step += d.normalized() * dt * 0.8
		var was := p.position
		if step.length() > 0.0001: p.position = g.place.slide(p.position, step)
		p.speed = (p.position - was).length() / maxf(dt, 0.001)
		if step.length() > 0.0001 and v > 0.0: p.turn(atan2(step.x, step.z))

	## Whoever's nearest, in front of him.
	func aim() -> Dictionary:
		var best := {}
		var far := 8.0 if has("hose") else 5.4
		for q in list:
			if q.state == "up": continue
			var d: Vector3 = q.p.position - g.norb.position
			var l := d.length() - (2.0 if q.state == "lean" else 0.0)
			if l < far and (l < 1.4 or g.robot or g.norb.facing().dot(d.normalized()) > 0.3) and g.place.clear(g.norb.position, q.p.position):
				far = l
				best = q
		return best

	func squirt() -> void:
		if cap == 0 or over: return
		if cups <= 0:
			if Input.is_action_just_pressed("g_lecture"):
				g.bark(Fresh.of(["Empty. EMPTY! I need a pot!", "It just WHEEZED.", "That's the last drop. Good to the... no. It's gone."]))
				Sound.play("fizz", -10.0)
			return
		var q := aim()
		if q.is_empty() and g.robot: return
		cool = 0.35 if on("shot") else 0.6
		if not on("shot"): cups -= 1
		Sound.play("splash", -8.0, randf_range(1.1, 1.4))
		var a := g.norb.position + Vector3(0, 1.1, 0)
		var b: Vector3 = q.p.position + Vector3(0, 1.35, 0) if not q.is_empty() else a + g.norb.facing() * 5.0
		if not q.is_empty(): g.norb.face_to(q.p.position)
		for i in 9: # what it looks like
			var m := MeshInstance3D.new()
			m.mesh = _drop()
			m.position = a
			g.place.add_child(m)
			var mid := a.lerp(b, 0.5) + Vector3(randf_range(-0.1, 0.1), 0.5, randf_range(-0.1, 0.1))
			var tw := m.create_tween()
			tw.tween_interval(i * 0.022)
			tw.tween_property(m, "position", mid, 0.1)
			tw.tween_property(m, "position", b + Vector3(randf_range(-0.2, 0.2), randf_range(-0.3, 0.2), randf_range(-0.2, 0.2)), 0.1)
			tw.tween_property(m, "position:y", 0.05, 0.22).set_ease(Tween.EASE_IN)
			tw.tween_callback(m.queue_free)
		if q.is_empty(): return
		q.deep -= 2 if has("double") else 1
		if has("wide"):
			var by := 0
			for o in list.duplicate():
				if o != q and by < 2 and o.deep == 1 and o.state != "up" and o.p.position.distance_to(q.p.position) < 2.1:
					by += 1
					_wake.call_deferred(o)
		if q.deep > 0:
			g.bark(["Mmm... cream...", "Moo...", "Is it... cows...", "Five more... acres..."][clampi(q.deep - 1, 0, 3)] if q.has("big") else "Mmm... cream...", q.p)
			q.state = "down"
			q.t = 1.8
			return
		_wake.call_deferred(q)

	static var drop_: SphereMesh

	static func _drop() -> SphereMesh:
		if drop_ == null:
			drop_ = SphereMesh.new()
			drop_.radius = 0.075
			drop_.height = 0.15
			drop_.radial_segments = 6
			drop_.rings = 3
			var m := StandardMaterial3D.new()
			m.albedo_color = Color("6a3c1a")
			m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			drop_.material = m
		return drop_

	func _wake(q: Dictionary) -> void:
		if over or not is_instance_valid(q.p) or q.state == "up": return
		q.state = "up"
		q.t = 0.0
		q.path = PackedVector3Array()
		q.p.pose = "stand"
		q.p.speed = 0.0
		woken += 1
		streak += 1
		streak_best = maxi(streak_best, streak)
		if has("jar"):
			tips += 1
			if tips % 5 == 0: cups = mini(cap, cups + 1)
		if q.has("front"):
			for o in list.duplicate():
				if is_same(o.get("behind"), q):
					o.line = Fresh.of(["Whose SHOULDERS are these?", "Is it over?", "I was only holding on."])
					_wake.call_deferred(o)
		if q.has("big"): ring.call_deferred(q.p.position, 9.0, 99, false)
		Sound.play("pop", -6.0, randf_range(0.9, 1.3))
		g.bark(q.line if q.line != "" else Fresh.of(WOKE), q.p)
		if long > 0.0 and FRIENDS.has(q.p.who): _friend(q.p.who)
		g.place.things["@" + q.p.who]["reach"] = 0.0
		if on_wake.is_valid(): on_wake.call(q.p)

	## Hands on the shoulders. It's not violent. It's more of a redirection.
	func shove(id: String) -> void:
		if g.robot == false and gone - pushed < 0.9: return
		pushed = gone
		var hit := false
		for q in list:
			if q.state in ["up", "down"]: continue
			if "@" + q.p.who == id or q.state == "lean" or q.p.position.distance_to(g.norb.position) < 1.1:
				var d: Vector3 = (q.p.position - g.norb.position).normalized()
				q.state = "down"
				q.t = 0.0
				q.p.pose = "ground"
				q.p.position = g.place.slide(q.p.position, d * 0.7)
				hit = true
		if has("horn") and gone - blew > 20.0:
			blew = gone
			Sound.play("horn", -2.0)
			ring(g.norb.position, 5.0, 5, false)
		if hit:
			Sound.play("thud", -4.0)
			g.stage.shake = maxf(g.stage.shake, 0.15)
			awake = maxf(0.02, awake - 0.03)

	func fill(id: String, always := false) -> void:
		if empty.has(id):
			g.bark("Still brewing. %s. I'm not a BARISTA." % Kit.count(ceili(empty[id]), "second"))
			return
		if id in decaf:
			awake = maxf(0.08, awake - 0.15)
			Sound.play("sleep", -6.0)
			g.bark("That's decaf. I can feel my eyebrows going to bed.")
			return
		cups = cap
		awake = minf(1.0, awake + 0.35)
		if dry or not always and long > 0.0:
			empty[id] = (40.0 + 20.0 * long) * (0.5 if has("barista") else 1.0)
			_pot(id, true, "dry")
		Sound.play("item", -4.0)
		Sound.play("fizz", -8.0)
		g.bark(Fresh.of(["Full. And one for me.", "Black. Like my coat.", "That's hot. That's HOT. That's perfect."]))

	func nail() -> void:
		if boards >= 8:
			g.bark("It's more board than door.")
			return
		for q in list:
			if q.p.position.distance_to(g.place.things[door].at) < 1.0 and boards <= 0:
				g.bark("There's somebody IN it. I can't shut it on somebody.")
				return
		boards = mini(8, maxi(boards, 0) + 2)
		lock_door(true)
		Sound.play("bonk", -2.0, 1.3)
		g.norb.pose = "hold"
		g.lock()
		await g.wait(0.55)
		g.norb.pose = "stand"
		g.loose()


class Hud extends Control:
	var n: Night
	var what := ""
	var many := 0 # how many there are to wake, if that's the end of it

	func _init() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_to_group("corner")

	func _process(_dt: float) -> void:
		if not Game.me.playing: n.stop() # he's gone back to the title

	func low() -> float: return 0.0 if n == null or n.over else UI.lower(100.0 if n.cap == 0 else 148.0 + (n.perks.size() + int(n.broom > 0.0)) * 30.0)

	func _draw() -> void:
		if n == null or n.over or n.g.busy > 0 and n.g.ui.black.color.a > 0.5: return
		var c := Vector2(size.x - 250, 58)
		if n.awake < 0.4: _lids(n.awake)
		UI.closer(self, Vector2(size.x - 6, 48))
		draw_rect(Rect2(c + Vector2(-14, -10), Vector2(244, 92 if n.cap > 0 else 44)), Color(0.05, 0.06, 0.07, 0.78))
		# how awake he is: an eye
		var a := n.awake
		draw_circle(c + Vector2(12, 11), 12, Color.WHITE)
		draw_circle(c + Vector2(12, 11), 5, Color("3a6a4a"))
		draw_rect(Rect2(c + Vector2(-1, -2), Vector2(26, 26 * (1.0 - a) * 0.85)), Color("ecc4aa"))
		draw_rect(Rect2(c + Vector2(36, 3), Vector2(180, 15)), Color("2a2e34"))
		draw_rect(Rect2(c + Vector2(36, 3), Vector2(180 * a, 15)), Color("8affc8") if a > 0.5 else Color("ffc85a") if a > 0.25 else Color("ff6a5a"))
		draw_string(Kit.plain(Kit.bold), c + Vector2(42, 16), "AWAKE", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0, 0, 0, 0.8) if a > 0.4 else UI.TEXT)
		if n.cap > 0:
			for i in n.cap: # cups
				var x := c + Vector2(4 + i * minf(21.0, 216.0 / n.cap), 38)
				var on := i < n.cups
				draw_rect(Rect2(x, Vector2(13, 15)), Color("f0ece0") if on else Color("3a3e44"))
				if on: draw_rect(Rect2(x + Vector2(2, 2), Vector2(9, 4)), Color("6a3c1a"))
				draw_arc(x + Vector2(14, 7), 4, -PI / 2, PI / 2, 8, Color("f0ece0") if on else Color("3a3e44"), 2)
			draw_string(Kit.plain(Kit.bold), c + Vector2(0, 76), "%d woken up" % n.woken if many == 0 else "%d of %d woken up" % [n.woken, many], HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color("d8dcd4"))
			if n.long > 0.0: # how far off breakfast is
				for i in 5:
					var r := Rect2(c + Vector2(112 + i * 21, 63), Vector2(18, 9))
					draw_rect(r, Color("2a2e34"))
					draw_rect(Rect2(r.position, Vector2(18 * clampf(n.gone / Morning.HOUR - i, 0.0, 1.0), 9)), Color("ffc85a"))
			var y := 0
			var show := n.perks.duplicate()
			if n.broom > 0.0: show["broom"] = n.broom
			for k: String in show: # what he's got on the go
				var most: float = 40.0 if k == "broom" else n.FINDS[k][2]
				var r := Rect2(c + Vector2(-14, 90 + y * 30), Vector2(244, 25))
				draw_rect(r, Color(0.05, 0.06, 0.07, 0.78))
				draw_rect(Rect2(r.position, Vector2(244 * clampf(show[k] / most, 0, 1), 25)), Color("c8843a", 0.55))
				draw_string(Kit.plain(Kit.bold), r.position + Vector2(12, 18), "Mrs. Hendershot's broom" if k == "broom" else n.FINDS[k][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)
				y += 1
		if n.door != "":
			if Settings.large: draw_set_transform(Vector2(708 - size.x / 2, 0)) # between what he's after and this
			draw_rect(Rect2(size.x / 2 - 200, 56, 400, 22), Color(0.05, 0.06, 0.07, 0.8))
			draw_rect(Rect2(size.x / 2 - 196, 60, 392 * (1.0 - n.left / 90.0), 14), Color("c8843a"))
			draw_string(Kit.bold, Vector2(size.x / 2 - 190, 73), "%s  %d" % [what, ceili(n.left)], HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color.WHITE)
			for i in 8: draw_rect(Rect2(size.x / 2 - 100 + i * 25, 86, 21, 9), Color("c89a5a") if i < n.boards else Color("3a3228"))
			draw_string(Kit.bold, Vector2(size.x / 2 - 160, 97), "DOOR", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color.WHITE)


	## His eyes, closing.
	func _lids(a: float) -> void:
		var shut := (0.4 - a) / 0.4 * 0.27 + maxf(0.0, sin(n.gone * 1.7) - 0.86) * 0.9 * (0.4 - a)
		var top := PackedVector2Array([Vector2.ZERO])
		var low := PackedVector2Array([Vector2(0, size.y)])
		for i in 33:
			var x := i / 32.0
			var y := size.y * shut * (1.0 - 0.55 * sin(x * PI))
			top.append(Vector2(size.x * x, y))
			low.append(Vector2(size.x * x, size.y - y))
		top.append(Vector2(size.x, 0))
		low.append(size)
		draw_colored_polygon(top, Color(0.04, 0.02, 0.02, 0.88))
		draw_colored_polygon(low, Color(0.04, 0.02, 0.02, 0.88))

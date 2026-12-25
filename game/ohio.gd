class_name Ohio
extends RefCounted
## SPOILERS. Ohioland: the most Ohio anybody up there has ever seen, and one room in it that's exactly right.
## It runs from the case "The Happiest State" (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd.

const NORBS := {"Norb #1": [61.0, 41.4, 200], "Norb #2": [63.2, 41.0, 180], "Norb #3": [65.4, 41.4, 160]}
const FIX := ["oh_fposter", "oh_fchair", "oh_fpc", "oh_fbed", "oh_fpizza"]
const RIDES := [["oh_r_commute", "Ride The Commute", "It's their fastest ride. It's cars.", "@Ride Vleem"], ["oh_r_dmv", "Stand in line at the DMV", "It's the most popular thing here. That's not a joke. There's a LINE.", "@Line Vleem"], ["oh_r_lawn", "See The Lawn", "Somebody's paying to mow it.", "@Lawn Vleem"], ["oh_r_food", "Eat something from Earth", "\"TENDERS, WE THINK.\"", "@Fry Vleem"]]

var s: Story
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


func _clear() -> void:
	for n: String in g.place.folk.keys(): g.place.drop(n)


func _open() -> void:
	for i in 2:
		if g.place.things.has("oh_rope%d" % i): g.place.remove("oh_rope%d" % i)
	g.place._mark_paths()


func folk() -> void:
	if G.place != "ohioland": return
	_clear()
	var id: String = s.now.id
	if id != "oh_gate": _open()
	if id == "oh_night": # after closing
		_put("Glorna", 58.6, 17.0, 180, "sit")
		_fixed()
		return
	_put("Gate Vleem", 8.6, 28.6, 270)
	_put("Ride Vleem", 14.4, 27.0, 0)
	_put("Line Vleem", 34.0, 22.6, 0)
	_put("Lawn Vleem", 20.0, 41.6, 90, "cheer")
	_put("Fry Vleem", 34.6, 36.6, 0)
	for q: Array in [["Vleem", 31.0, 24.4, 0], ["Vleem 2", 32.6, 24.4, 0], ["Vleem 3", 23.0, 39.0, 200]]: _put(q[0], q[1], q[2], q[3])
	if id in ["oh_audition", "oh_show"]:
		_put("Director Vlan", 58.8, 45.0, 90, "hips")
		if id == "oh_audition":
			for n: String in NORBS: _put(n, NORBS[n][0], NORBS[n][1], NORBS[n][2])
		else:
			_fixed()
			_put("Norb #1", 46.6, 16.6, 0)
			_put("Norb #2", 48.6, 17.2, 0)
			_put("Norb #3", 50.6, 16.6, 0)
			_put("Director Vlan", 51.4, 24.2, 180)
			for q: Array in [["Vleem", 46.6, 25.0, 180], ["Vleem 2", 54.6, 24.8, 180], ["Vleem 3", 56.8, 25.0, 180]]: _put(q[0], q[1], q[2], q[3])
			_put("Glorna", 59.6, 17.6, 90)


# ================================================================ the days

func steps() -> Array:
	var fixes := []
	for q: Array in [["oh_f_poster", "The poster", "oh_fposter"], ["oh_f_chair", "The Throne", "oh_fchair"], ["oh_f_pc", "The computer", "oh_fpc"], ["oh_f_bed", "The bed", "oh_fbed"], ["oh_f_pizza", "The pizza boxes", "oh_fpizza"]]: fixes.append([q[0], "Fix it: " + q[1], "It's nearly right. That's the worst kind of WRONG.", q[2]])
	return [
	{"id": "oh_gate", "aside": true, "no_cases": true, "place": "ohioland", "spot": "gate", "turn": 90.0, "hour": 10.0, "title": ["SOMEWHERE THAT ISN'T OHIO", "Ohioland!"], "goal": "Get in", "sub": "There's somebody at the turnstile. She's got a lanyard. They've ALL got lanyards.", "at": "@Gate Vleem", "need": ["oh_in"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			await g.wait(1.0)
			await say("Norb", "\"OHIOLAND. THE HAPPIEST STATE.\" ...That's how you know it's not Ohio.")
			await say("Norb", "They've built us. They've built a WHOLE us. With a gift shop.")
			g.hush()
			g.loose(),
		"on": {"@Gate Vleem": func() -> void:
				await talk([["Gate Vleem", "Welcome to Ohioland! The most Ohio you can have with your shoes off!"], ["Norb", "I'm FROM Ohio."], ["Gate Vleem", "That's the spirit! Staff go around the side."], ["Norb", "I'm not staff. I'm a HUMAN."], ["Gate Vleem", "Wow. That's really good. The pointing, and everything."], ["Gate Vleem", "You're the new Norb! Norb Number Four. You're late. Here's your badge."],
					["Norb", "The new WHAT?"], ["Gate Vleem", "Auditions are at three. Your beard's coming off at the side."], ["Norb", "That's my FACE."], ["Gate Vleem", "Never breaks character. LOVE it."]])
				Sound.play("item")
				_open()
				s.done("oh_in")}},

	{"id": "oh_main", "aside": true, "no_cases": true, "place": "ohioland", "back": "gate", "goal": "See how they've got us wrong", "sub": "", "at": func() -> String:
			for q: Array in RIDES:
				if not G.did(q[0]): return q[3]
			return "",
		"need": ["oh_r_commute", "oh_r_dmv", "oh_r_lawn", "oh_r_food"], "goals": RIDES, "keep": true,
		"cast": folk,
		"on": {
			"@Ride Vleem": func() -> void:
				if G.did("oh_r_commute"):
					g.bark("I've done that ride. I did it for a whole summer. It was called a JOB.")
					return
				await talk([["Ride Vleem", "The Commute! It's our fastest ride! It doesn't move!"], ["Norb", "It's a traffic jam."], ["Ride Vleem", "Forty minutes! People come out WEEPING! When the light goes green, you honk at the one in front. That's all there is!"], ["Norb", "...That's all there IS."]])
				var k := await g.play(Commute.new())
				await talk([["Ride Vleem", "You honked like you MEANT it!"] if k > 0.6 else ["Ride Vleem", "You let somebody IN! There's a button for that! It had DUST on it!"], ["Norb", "I don't even know who I was ANGRY at."], ["Ride Vleem", "That's in the brochure!"]])
				s.done("oh_r_commute"),
			"@Line Vleem": func() -> void:
				if G.did("oh_r_dmv"):
					await talk([["Line Vleem", "Back again? It's a different line now. It's the same line."]])
					return
				await talk([["Norb", "How long's the line?"], ["Line Vleem", "The line IS the ride."], ["Norb", "What happens when you get to the front?"], ["Line Vleem", "It's the wrong form. You go to the back. They SCREAM."], ["Norb", "Does anybody ever get a license?"], ["Line Vleem", "What's a license?"], ["Norb", "..."], ["Norb", "I don't think anybody KNOWS."]])
				s.done("oh_r_dmv"),
			"@Lawn Vleem": func() -> void:
				if G.did("oh_r_lawn"):
					g.bark("He's doing the edges. He's gone SOMEWHERE. I'm not going to wake him.")
					return
				await talk([["Lawn Vleem", "I mowed a STRIPE! And then a stranger went past, and I looked at the sky, and I said \"SUPPOSED TO RAIN LATER\"!"], ["Norb", "And what did the stranger say?"], ["Lawn Vleem", "He said \"WE NEED IT\"!"], ["Norb", "..."], ["Norb", "That's the most Ohio thing I've ever heard. I need to hold on to the BUS."], ["Lawn Vleem", "What's rain?"]])
				s.done("oh_r_lawn"),
			"@Fry Vleem": func() -> void:
				if G.did("oh_r_food"):
					await talk([["Fry Vleem", "I've put the feeling in. Try it now."], [null, "munch"], ["Norb", "...That's a spoon. But it's a spoon that CARES."]])
					return
				await talk([["Fry Vleem", "Real Earth food! Fresh from the ground!"], ["Norb", "That's a remote control. In BREADCRUMBS."], ["Fry Vleem", "It's very crunchy."], ["Norb", "The sign says TENDERS."], ["Fry Vleem", "It says \"TENDERS, WE THINK\". We looked it up. It said tender's a feeling."], ["Norb", "It's not a feeling, it's a..."], ["Norb", "..."], ["Norb", "No. It is. It IS a feeling. But it's ALSO a chicken. Get a pencil. I'm only going to say this for an HOUR."]])
				await g.ui.fade(1.0, 0.4)
				g.set_hour(14.8, true)
				if not g.robot: await g.ui.title("AN HOUR LATER", "And Then He Did The Sauces", 1.6)
				await g.ui.fade(0.0, 0.4)
				await talk([["Fry Vleem", "I'm crying. Is that part of it?"], ["Norb", "That's the MUSTARD. ...Yeah. It's part of it."]])
				s.done("oh_r_food")},
		"after": func() -> void: await g.talk([["Norb", "They got the traffic right. And the DMV. And the lawn. It's all WRONG, and they got it right."], ["Norb", "It's three o'clock. There's an audition. For ME. I think I've got a CHANCE."]])},

	{"id": "oh_audition", "aside": true, "no_cases": true, "place": "ohioland", "back": "stage", "goal": "Audition for the part of Norb", "sub": "The stage, at the far end of Main Street. I've been rehearsing for thirty four YEARS.", "at": "@Director Vlan", "need": ["oh_fourth"],
		"cast": folk,
		"on": {"@Director Vlan": _audition,
			"@Norb #1": func() -> void: await talk([["Norb #1", "WELL, ACTUALLY. WELL, ACTUALLY. WELL, ACTUALLY."], ["Norb", "What's he actually-ing?"], ["Norb #1", "I DO NOT KNOW. IS THERE A SECOND HALF?"]]),
			"@Norb #2": func() -> void: await talk([["Norb #2", "I am in a BASEMENT. I have a HAT. My mother is UPSTAIRS."], ["Norb", "...That's just FACTS."]]),
			"@Norb #3": func() -> void: await talk([["Norb #3", "...Tender."], ["Norb", "Oh, he's GOOD."]])}},

	{"id": "oh_night", "aside": true, "no_cases": true, "place": "ohioland", "spot": "show", "turn": 180.0, "hour": 22.0, "title": ["OHIOLAND, AFTER CLOSING", "The Basement Experience"], "goal": "Put your basement right", "sub": "", "at": func() -> String:
			for q: Array in fixes:
				if not G.did(q[0]): return q[3]
			return "@Glorna",
		"need": ["oh_f_poster", "oh_f_chair", "oh_f_pc", "oh_f_bed", "oh_f_pizza", "oh_kitchen"], "goals": fixes + [["oh_kitchen", "See who's next door", "There's a light on.", "@Glorna"]],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			await g.wait(0.9)
			await say("Norb", "\"THE BASEMENT EXPERIENCE. OPENS TOMORROW.\" It's my ROOM. They're going to stand behind a rope and look at my ROOM.")
			await say("Norb", "Well, if it's got my name on it, it's going to be RIGHT.")
			g.hush()
			g.loose(),
		"on": {
			"oh_fposter": func() -> void: await _fix("oh_f_poster", "oh_fposter", [["Norb", "\"THEY'RE OUT TO LUNCH.\" No! Out THERE! They're out THERE!"], [null, "squeak"], ["Norb", "There. ...They might ALSO be at lunch."]]),
			"oh_fchair": func() -> void: await _fix("oh_f_chair", "oh_fchair", [["Norb", "The Throne. It's CLEAN. It goes all the way UP. Who sits like that? A JUDGE?"], [null, "clunk"], ["Norb", "Tape. Crumbs. And a lean. It's got to have a LEAN."]]),
			"oh_fpc": func() -> void: await _fix("oh_f_pc", "oh_fpc", [["Norb", "That's a microwave. They've put a keyboard on a MICROWAVE."], [null, "beep"], ["Norb", "...It's faster than mine. I hate that. I'm slowing it DOWN."]]),
			"oh_fbed": func() -> void: await _fix("oh_f_bed", "oh_fbed", [["Norb", "It's MADE. Somebody's made the bed. With CORNERS. What do they think I am, a PRISONER?"], [null, "rustle"], ["Norb", "Better. You can see the shape of a man who gave UP."]]),
			"oh_fpizza": func() -> void: await _fix("oh_f_pizza", "oh_fpizza", [["Norb", "One pizza box. ONE. Closed. With a pizza in it. It's like they've never met anybody."], [null, "slam"], ["Norb", "Nine. Empty. Load bearing. THAT'S a home."]]),
			"oh_fcat": func() -> void: await talk([["Norb", "\"COMMANDER BISCUITS.\" It's a biscuit. It's a biscuit with EARS."], ["Norb", "..."], ["Norb", "Leave it. Leave it EXACTLY like that."]]),
			"@Glorna": _kitchen},
		"after": func() -> void: await g.ui.fade(1.0, 0.8)},

	{"id": "oh_show", "aside": true, "no_cases": true, "place": "ohioland", "spot": "show", "turn": 180.0, "hour": 11.0, "title": ["OHIOLAND, OPENING DAY", "The Basement Experience"], "goal": "Teach three Norbs to stand wrong", "sub": "They've gone stiff. It's NERVES. They've got POSTURE.", "at": "@Norb #3", "need": ["oh_opened"],
		"cast": folk,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await g.wait(0.8)
			await say("Director Vlan", "It's a DISASTER! There's two hundred people out there, and my Norbs are standing UP!")
			await say("Norb #1", "WELL, ACTUALLY, I AM VERY NERVOUS.")
			await say("Norb", "Out of the way. This is a job for the worst Norb there IS.")
			g.hush()
			g.loose(),
		"on": {"@Norb #1": _show, "@Norb #2": _show, "@Norb #3": _show, "@Director Vlan": _show,
			"@Glorna": func() -> void: await talk([["Glorna", "I've dusted. And then I put some of it back."]])},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.6)
			if not g.robot: await g.ui.title("OHIOLAND", "Supposed To Rain Later.", 2.8)
			_clear()
			g.loose()
			s.come_back()}]


func _fixed() -> void:
	for q: Array in [["oh_f_poster", "oh_fposter"], ["oh_f_chair", "oh_fchair"], ["oh_f_pc", "oh_fpc"], ["oh_f_bed", "oh_fbed"], ["oh_f_pizza", "oh_fpizza"]]:
		if G.did(q[0]): _swap(q[1])


func _swap(id: String) -> void:
	var n: Node3D = g.place.things[id]["node"]
	if n.has_node("Right"): return
	for c in n.get_children(): c.hide()
	var r := Kit.prop(id + "2", {})
	r.name = "Right"
	n.add_child(r)


func _fix(flag: String, id: String, lines: Array) -> void:
	if G.did(flag):
		g.bark("That's the one thing in this whole place that's ACCURATE.")
		return
	g.lock()
	await say(lines[0][0], lines[0][1])
	Sound.play(lines[1][1])
	_swap(id)
	await g.wait(0.3)
	await say(lines[2][0], lines[2][1])
	g.hush()
	g.loose()
	s.done(flag)
	for f: String in ["oh_f_poster", "oh_f_chair", "oh_f_pc", "oh_f_bed", "oh_f_pizza"]:
		if not G.did(f): return
	g.bark("There's a light on. Next door. ...Is that MEATLOAF?")


func _audition() -> void:
	if G.did("oh_fourth"): return
	await talk([["Director Vlan", "Norbs! On the stage! We open TOMORROW! Give me your BEST!"], ["Norb #1", "WELL, ACTUALLY. MY MOTHER IS UPSTAIRS."], ["Norb #2", "I am in a BASEMENT. I have a HAT."], ["Norb #3", "...Tender."], ["Norb", "That last one's pretty GOOD."], ["Director Vlan", "And you! Number Four! You've got the look. You've got the SLOUCH. Let's see if you can ACT."]])
	g.lock()
	await say("Director Vlan", "It's two in the afternoon. What does Norb DO?")
	await g.ask(["Go back to sleep", "Check the forum", "Put on a hat, and go back to sleep"])
	await say("Director Vlan", "No, no, no. Norb would SALUTE THE MOON.")
	await say("Norb", "I've never saluted the...")
	await say("Director Vlan", "Somebody tells Norb his hat's nice. What does he SAY?")
	var i := await g.ask(["\"It's a TRILBY.\"", "\"...Thank you.\"", "\"WHO SENT YOU?\""])
	await say("Director Vlan", ["Too angry.", "\"Thank you\"? Norb would never say thank you. Everybody knows that.", "Too friendly."][i])
	await say("Norb", "...")
	await say("Director Vlan", "Last one. Norb. Why do you live in a basement?")
	i = await g.ask(["\"It's STRATEGIC.\"", "\"Somebody's got to listen.\"", "\"...I don't know.\""])
	await say("Norb", ["It's strategic. It's... underground. It's where you'd put a... It's strategic.", "Somebody's got to listen. In case anybody calls. What if they called, and nobody was UP?", "...I don't know. I went down there to fix the radio. And then it was a different YEAR."][i])
	await say("Director Vlan", "...")
	await say("Director Vlan", "Hm. No. Too real. Our Norb's a COMEDY.")
	await say("Director Vlan", "In fourth place: Number Four!")
	await say("Norb", "There ARE only four of us!")
	await say("Director Vlan", "And the winner is Number THREE!")
	g.place.folk["Norb #3"].pose = "cheer"
	Sound.play("cheer")
	await say("Norb #3", "TENDER!")
	await say("Norb", "I lost. At being ME.")
	g.face(g.place.folk["Norb #3"], g.norb)
	await say("Norb #3", "You're really good. You've just got to believe in it more.")
	await say("Norb", "...He's got a normal VOICE.")
	g.hush()
	await g.ui.fade(1.0, 0.8)
	g.loose()
	s.done("oh_fourth")


func _kitchen() -> void:
	if G.did("oh_kitchen"): return
	for f: String in ["oh_f_poster", "oh_f_chair", "oh_f_pc", "oh_f_bed", "oh_f_pizza"]:
		if not G.did(f):
			g.bark("There's somebody in there. I'll finish my own room FIRST.")
			return
	var gl: Person = g.place.folk["Glorna"]
	g.lock()
	g.face(g.norb, gl)
	await say("Norb", "This is Mom's KITCHEN.")
	await say("Norb", "The faucet drips. The clock's eight minutes fast. Everything else in this place is wrong, and this is PERFECT. Nobody up here could KNOW that.")
	await say("Glorna", "Nine minutes, dear. It lost one in the spring.")
	await say("Norb", "...Glorna?")
	await say("Glorna", "It's my park, dear. I drew it all on napkins. I've only ever really seen the one room, you see. And what's out the window.")
	await say("Norb", "You built the whole of OHIO. From a WINDOW.")
	await say("Glorna", "There was a man mowing. He looked so happy. And there was a bit of road, and the cars never moved, so I thought, well, that must be a ride.")
	await say("Norb", "What about the DMV?")
	await say("Glorna", "Your mother described it. I thought she was being poetic.")
	await g.wait(0.6)
	await say("Norb", "Why, though? Why would you build all THIS?")
	await say("Glorna", "She comes on Thursdays, dear.")
	await say("Glorna", "It's a long way, between Thursdays.")
	await say("Norb", "...")
	await say("Glorna", "So I thought, I'll just put the kitchen somewhere. And then a kitchen wants a house. And a house wants a street. And before I knew where I was, I had a gift shop.")
	g.norb.position = g.place.spots["seat"]
	g.norb.turn(0.0, true)
	g.norb.pose = "sit"
	await g.wait(0.8)
	await say("Norb", "The cup's wrong.")
	await say("Glorna", "Is it? Which one?")
	await say("Norb", "Hers has got a chip in it. On the handle side. I did it when I was six. I said it was the cat.")
	await say("Glorna", "We all knew, dear.")
	await g.wait(0.5)
	Sound.play("ding", -4.0)
	await say("Norb", "There. NOW it's right.")
	await say("Glorna", "...So it is.")
	await say("Glorna", "Would you like some meatloaf? It's her recipe.")
	await say("Norb", "Is it terrible?")
	await say("Glorna", "It's exactly as terrible.")
	await say("Norb", "...I'll have two.")
	g.hush()
	await g.ui.fade(1.0, 1.0)
	g.norb.pose = "stand"
	g.loose()
	s.done("oh_kitchen")


func _show() -> void:
	if G.did("oh_opened"): return
	await talk([["Norb", "Shoulders. Let them GO. No. Further. You're not tired, you're DISAPPOINTED."], ["Norb #2", "In WHAT?"], ["Norb", "Start with birds. Work OUT. Do what I do."]])
	var k := await g.play(Slouch.new())
	g.lock()
	for n: String in NORBS: g.place.folk[n].pose = "hips" if n == "Norb #1" else "bored" if n == "Norb #2" else "type"
	Sound.play("cheer")
	await say("Director Vlan", "They're SAGGING! It's MAGNIFICENT!" if k > 0.5 else "They've fallen over! ...It's MAGNIFICENT!")
	await say("Norb #1", "WELL, ACTUALLY... it's a TRILBY.")
	await say("Norb", "That's three of me. That's three of me, and nobody's LAUGHING. They're... they're taking notes.")
	var m := _put("Mom", 53.0, 24.6, 180)
	Sound.play("door")
	await g.wait(0.5)
	g.face(g.norb, m)
	await say("Mom", "Norbert! What are you doing up here?")
	await say("Norb", "I came in fourth, Mother.")
	await say("Mom", "Oh, WELL done, hon.")
	g.cam(Vector3(56.5, 0, 18.5), 10.0)
	m.position = Vector3(56.6, 0, 17.4)
	m.turn(PI / 2, true)
	g.face(g.place.folk["Glorna"], m)
	await g.wait(0.7)
	await say("Mom", "Glorna. This is my kitchen.")
	await say("Glorna", "Do you mind, dear?")
	await say("Mom", "...")
	await say("Mom", "The clock's nine minutes fast.")
	await say("Glorna", "I know, dear.")
	await say("Mom", "I'll put the kettle on.")
	await say("Norb", "In front of all these PEOPLE?")
	Sound.play("whoosh", -6.0)
	await g.wait(0.8)
	Sound.play("cheer")
	await say("Norb", "They're clapping. They're clapping a KETTLE.")
	g.cam_back()
	g.face(g.norb, g.place.folk["Norb #3"])
	await say("Norb #3", "...Tender.")
	await say("Norb", "Yeah.")
	await say("Norb", "Yeah. It is.")
	g.hush()
	g.loose()
	s.done("oh_opened")


# ================================================================ two small games

static func play(which: String) -> Mini:
	return Slouch.new() if which == "slouch" else Commute.new()


class Commute extends Mini:
	## The light goes green. The one in front hasn't noticed.
	const ROUNDS := 6
	const FAKE := [Color("b86aff"), Color("4ab8ff"), Color("ffb030"), Color("ff8ad0")]
	var n := 0
	var wait := 1.6
	var green := false
	var held := 0.0 # how long it's been green
	var fake := -1
	var sum := 0.0
	var said := "Wait for GREEN."
	var honk := 0.0
	var roll := 0.0
	var pause := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		honk = maxf(0.0, honk - dt)
		roll = move_toward(roll, 0.0, dt * 0.8)
		if ended or t < 0.7: return
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0:
				n += 1
				green = false
				fake = -1
				wait = randf_range(1.0, 2.6)
				if n >= ROUNDS:
					n = ROUNDS - 1
					end(clampf(sum / ROUNDS, 0.2, 1.0))
			return
		if green:
			held += dt
			if held > Settings.by(2.0, 1.4):
				said = "The one BEHIND honked first. At YOU."
				Sound.play("honk", -8.0, 0.7)
				pause = 1.3
			return
		wait -= dt
		if wait <= 0.0:
			if fake < 0 and n > 1 and randf() < 0.6:
				fake = randi() % FAKE.size()
				wait = randf_range(0.6, 1.1)
			else:
				green = true
				fake = -1
				held = 0.0
				Sound.play("tick")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.7 or pause > 0.0 or not Mini.pressed(e): return
		honk = 0.4
		Sound.play("honk")
		if green:
			sum += clampf(1.25 - held, 0.4, 1.0)
			said = "%.2f seconds. %s" % [held, "RUTHLESS." if held < 0.35 else "That's Ohio." if held < 0.65 else "A bit polite."]
			roll = 1.0
		else:
			said = Fresh.of(["That's not a COLOR here.", "It wasn't green. He's looking in his MIRROR.", "Too soon. Now it's PERSONAL."])
		pause = 1.3

	func _draw() -> void:
		frame("THE COMMUTE", "%s to honk, the moment it goes green. Only green." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 420))
		draw_rect(r, Color("b89ad8"))
		draw_rect(Rect2(r.position + Vector2(0, 190), Vector2(832, 230)), Color("4a4a54"))
		for i in 8: draw_rect(Rect2(r.position + Vector2(fposmod(i * 120.0 - roll * 60.0, 900.0) - 30, 300), Vector2(46, 8)).intersection(r), Color("e8d060"))
		for i in 5: draw_rect(Rect2(r.position + Vector2(74 + i * 170, 160), Vector2(12, 30)), Color("6a4a30")); draw_circle(r.position + Vector2(80 + i * 170, 140), 34, Color("6a9a5a"))
		var l := r.position + Vector2(690, 26)
		draw_rect(Rect2(l + Vector2(38, 150), Vector2(14, 120)), Color("2a2a30")); draw_rect(Rect2(l, Vector2(90, 160)), Color("2a2a30"))
		draw_circle(l + Vector2(45, 40), 28, Color("ff4a3a") if not green and fake < 0 else Color("4a1a1a"))
		draw_circle(l + Vector2(45, 112), 28, Color("4aff6a") if green else FAKE[fake] if fake >= 0 else Color("1a3a1e"))
		_car(r.position + Vector2(560 + (1.0 - roll) * 0.0 + (roll * 70.0 if roll > 0 else 0.0), 262), Color("8a5a4a"), true)
		_car(r.position + Vector2(300, 262), Color("6a8a9a"), false)
		if honk > 0.0:
			for i in 3: draw_arc(r.position + Vector2(420, 262), 20 + i * 18 + (0.4 - honk) * 60, -0.6, 0.6, 12, Color(1, 1, 0.6, honk * 2.0), 5)
			text(r.position + Vector2(400, 214), "HONK", 34, Color("fff0a0"), Kit.bold)
		draw_rect(Rect2(r.position + Vector2(8, 378), Vector2(816, 34)), Color(0, 0, 0, 0.7))
		text(r.position + Vector2(20, 403), said, 23, UI.TEXT)
		for i in ROUNDS: draw_circle(r.position + Vector2(660 + i * 28, 395), 8, UI.GREEN if i < n or i == n and pause > 0.0 else Color("3a4048"))

	func _car(at: Vector2, c: Color, theirs: bool) -> void:
		draw_rect(Rect2(at + Vector2(-100, 0), Vector2(200, 52)), c); draw_rect(Rect2(at + Vector2(-62, -44), Vector2(122, 46)), c.darkened(0.15)); draw_rect(Rect2(at + Vector2(-52, -37), Vector2(48, 36)), Color("c8e0f0")); draw_rect(Rect2(at + Vector2(4, -37), Vector2(46, 36)), Color("c8e0f0"))
		for x: float in [-60.0, 60.0]: draw_circle(at + Vector2(x, 54), 22, Color("1a1a1e")); draw_circle(at + Vector2(x, 54), 9, Color("8a8a90"))
		draw_rect(Rect2(at + Vector2(-104, 10), Vector2(10, 16)), Color("ff4a3a")); draw_rect(Rect2(at + Vector2(94, 10), Vector2(10, 16)), Color("fff0b0"))
		if theirs:
			draw_circle(at + Vector2(26, -14), 13, Color("a48cc4"))
			for x: float in [-6.0, 6.0]: draw_line(at + Vector2(26 + x, -24), at + Vector2(26 + x * 1.6, -48), Color("a48cc4"), 4); draw_circle(at + Vector2(26 + x * 1.6, -50), 6, Color.WHITE); draw_circle(at + Vector2(24 + x * 1.6, -50), 2.5, Color.BLACK)
		else:
			draw_circle(at + Vector2(26, -12), 14, Color("ecc4aa"))
			if not Worn.on(self, at + Vector2(26, -23), 40): draw_rect(Rect2(at + Vector2(6, -27), Vector2(40, 4)), Color("33313a")); draw_rect(Rect2(at + Vector2(15, -40), Vector2(23, 14)), Color("33313a"))


class Slouch extends Mini:
	## Not dignified. Not asleep. In between.
	var a := 0.15 # 0 is a soldier, 1 is a puddle
	var v := 0.0
	var good := 0.0
	var push := 0.0
	var next := 1.2
	var spent := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.7: return
		spent += dt
		next -= dt
		if next <= 0.0:
			next = randf_range(0.7, 1.5)
			push = randf_range(-0.55, 0.55)
		v += (push + Controls.stick().y * 1.5) * dt
		v *= pow(0.12, dt)
		a = clampf(a + v * dt, 0.0, 1.0)
		if a in [0.0, 1.0]: v = 0.0
		if right(): good += dt
		if good >= 6.0 or spent > 26.0:
			Sound.play("win")
			end(clampf(good / 6.0 * (1.0 if spent < 14.0 else 0.75), 0.2, 1.0), 0.6)

	func right() -> bool:
		return absf(a - 0.62) < Settings.by(0.15, 0.115)

	func _draw() -> void:
		frame("THE SLOUCH", "Up and down to slump. Hold it in the green, and they'll copy you.")
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 420))
		draw_rect(r, Color("5a4630"))
		for i in 20: draw_line(r.position + Vector2(i * 42, 0), r.position + Vector2(i * 42, 340), Color("4a3826"), 3)
		draw_rect(Rect2(r.position + Vector2(0, 340), Vector2(832, 80)), Color("6f6a64"))
		var c := [Color("c8a870"), Color("8aa878"), Color("a88ac8")]
		for i in 3: _him(r.position + Vector2(330 + i * 160, 350), clampf(lerpf(0.05, a, clampf(good / 6.0 * 1.4 - i * 0.12, 0, 1)), 0, 1), 0.78, c[i], true)
		_him(r.position + Vector2(150, 372), a, 1.2, Color("ecc4aa"), false)
		var b := Rect2(r.position + Vector2(790, 30), Vector2(22, 290))
		draw_rect(b, Color("14181c"))
		var w := Settings.by(0.15, 0.115)
		draw_rect(Rect2(b.position + Vector2(0, (0.62 - w) * 290), Vector2(22, w * 580)), Color(0.3, 0.8, 0.5, 0.8))
		draw_rect(Rect2(b.position + Vector2(-8, a * 290 - 4), Vector2(38, 8)), UI.AMBER)
		text(b.position + Vector2(-116, 14), "SOLDIER", 20, UI.TEXT)
		text(b.position + Vector2(-60, 0.62 * 290 + 6), "HIM", 20, UI.GREEN, Kit.bold)
		text(b.position + Vector2(-112, 288), "PUDDLE", 20, UI.TEXT)
		bar(r.position + Vector2(20, 390), 760, good / 6.0, UI.GREEN)

	func _him(foot: Vector2, k: float, z: float, skin: Color, them: bool) -> void:
		var lean := k * 46.0 * z
		var h := lerpf(150.0, 74.0, k) * z
		var hip := foot + Vector2(0, -62 * z * (1.0 - k * 0.35))
		var neck := hip + Vector2(lean, -h * 0.62)
		for x: float in [-13.0, 13.0]: draw_line(hip + Vector2(x * z, 0), foot + Vector2((x * 1.4 - k * 14.0) * z, 0), Color("3a3a44"), 15 * z)
		draw_line(hip, neck, Color("1f1e26"), 46 * z)
		draw_circle(hip + Vector2(10 + k * 12, -12) * z, (27 + k * 10) * z, Color("6a6a72"))
		draw_line(neck + Vector2(0, 14 * z), neck + Vector2(18 + k * 20, 74 + k * 16) * z, Color("1f1e26"), 14 * z)
		var head := neck + Vector2(16 * k, -22 + k * 14) * z
		draw_circle(head, 21 * z, skin)
		if them:
			for x: float in [-9.0, 9.0]: draw_circle(head + Vector2(x, -4) * z, 7 * z, Color.WHITE); draw_circle(head + Vector2(x + 2, -3) * z, 3 * z, Color.BLACK)
		else:
			for x: float in [-7.0, 9.0]: draw_circle(head + Vector2(x, -2) * z, 6 * z, Color.WHITE); draw_circle(head + Vector2(x + 1, -1) * z, 2.4 * z, Color.BLACK)
		draw_circle(head + Vector2(2, 13) * z, 13 * z, Color("8a5a34"))
		if not Worn.on(self, head + Vector2(0, -15) * z, 64 * z): draw_rect(Rect2(head + Vector2(-32, -21) * z, Vector2(64, 6) * z), Color("33313a")); draw_rect(Rect2(head + Vector2(-18, -40) * z, Vector2(36, 21) * z), Color("33313a")); draw_rect(Rect2(head + Vector2(-18, -25) * z, Vector2(36, 5) * z), Color("8a2f36"))

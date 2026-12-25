class_name Tuesday
extends RefCounted
## SPOILERS. It's Tuesday. Again: the same morning, five times over, in the same town, with chalk marks on the ground.
## It runs from the case "It's Tuesday. Again." (cases.gd), in the middle of whatever else he was doing, and then puts him back there.
## Steps work as in story.gd.

## The street, from his gate to the square: who is on it, where they stand, and how far along he has to be to set them off.
const CREW := {"Paperboy": [19.0, 40.4, 270], "Mrs. Hendershot": [31.4, 36.8, 0], "Regular Steve": [47.0, 36.8, 0], "Some Kid": [61.0, 42.9, 180], "Man With A Ladder": [71.6, 36.9, 90], "Brad": [74.0, 36.9, 270], "Sheriff Buckley": [84.6, 36.8, 0], "Wanda": [97.2, 35.5, 0]}
const AT := [15.0, 29.0, 44.6, 58.6, 70.0, 82.4] # each a little after the last
const DOES := [["Paperboy", "Paper, mister!"], ["Mrs. Hendershot", "Lovely day for it, Norbert!"], ["Regular Steve", "HELLO, NORBERT. THIS IS A TUESDAY."], ["Some Kid", "My BALLOON!"], ["Brad", "OW! My FACE!"], ["Sheriff Buckley", "SURPR... Morning, Norbert."]]
## What he makes of it, day by day.
const HIM := [
	[["Norb", "My HAT! ...It's the news. The news HIT me."], ["Norb", "Lovely day for what, Ida?"], ["Norb", "...Thank you, Steve."], ["Norb", "That balloon said \"HAPPY\". And then it went. That's a METAPHOR."], ["Norb", "Ha! ...I mean. Is the ladder okay?"], ["Norb", "He was going to say something ELSE. Nobody says \"SURPR\"."]],
	[["Norb", "AGAIN? Same paper. Same HAT."], ["Norb", "She said that YESTERDAY."], ["Norb", "He said that yesterday. ...To be fair, he says it on Fridays."], ["Norb", "The same balloon. The SAME balloon."], ["Norb", "The same ladder. The same BRAD. The same sound it MAKES."], ["Norb", "Wait. Wait, wait, wait, wait."]],
	[["Norb", "I ducked! I knew it was com... ow. There's a SECOND one."], ["Norb", "It's ALWAYS a lovely day for it, Ida!"], ["Norb", "It IS, Steve. It's NEVER anything else."], ["Norb", "And... pop. There it goes."], ["Norb", "That's the one part that never gets OLD."], ["Norb", "Nearly, Sheriff. One of these days you'll finish it."]],
	[["Norb", "...Every time. Right in the BRIM."], ["Norb", "And that's Ida. On the DOT."], ["Norb", "Thanks, Steve. I'd lost track."], ["Norb", "Pop."], ["Norb", "Bonk."], ["Norb", "\"SURPR.\" Every day, Sheriff. Every single DAY."]]]
const FILMS := [["Catch the paper", "Paperboy", "lo_g_paper"], ["Save the balloon", "Some Kid", "lo_g_kid"], ["Turn the ladder around", "Man With A Ladder", "lo_g_brad"], ["Be nice to Mom", "Mom", "lo_g_mom"]]

var s: Story
var g: Game:
	get: return s.g
var seen := {} # what's gone off already this morning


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


func _day() -> int: # 1 to 5, and 6 is what comes after
	return {"lo_one": 1, "lo_two": 2, "lo_three": 3, "lo_four": 4, "lo_five": 5}.get(s.now.id, 6)


# ================================================================ the street

func _thing(kind: String, id: String, x: float, z: float, turn := 0.0, o := {}, use := {}) -> void:
	if not g.place.things.has(id): g.place.put(kind, x, z, turn, o, use if not use.is_empty() else Places.u(id, "", "", {"free": true, "reach": 0.0}))


func _set_up() -> void:
	if G.place != "pudding": return
	var p := g.place
	var d := _day()
	Sound.music("tuesday")
	_clear()
	seen = {}
	_thing("lo_cart", "lo_cart", 95.4, 35.5, 0, {}, Places.u("lo_cart", "Free Tender Tuesday", "", {"reach": 1.9}))
	for who: String in CREW:
		var q: Array = CREW[who]
		if d < 6: _put(who, q[0], q[1], q[2])
		if d < 6: _thing("lo_x", "lo_x" + who, q[0], q[1] + 0.05, 0, {"t": who.split(" ")[-1].to_upper()}, Places.u("lo_x" + who, "A chalk mark", "", {"free": true, "reach": 0.9}))
	if d < 6:
		_thing("lo_balloon", "lo_balloon", 61.45, 42.9)
		p.things["lo_balloon"]["node"].show()
	if d in [2, 3, 4, 5]: _put("Ms. Quill", 57.4, 44.9, 160, "cower")
	if d == 4: _put("Kiran", 57.2, 36.9, 0)
	if d == 5: _put("Mom", 13.0, 34.9, 0)
	if G.did("lo_w_car"): _sink()
	if G.did("lo_w_tache"): _thing("lo_tache", "lo_tache", 96.5, 29.5)
	p._mark_paths()


## The Sheriff's car, where it was left.
func _sink() -> void:
	if not g.place.things.has("copcar"): return
	var n: Node3D = g.place.things["copcar"]["node"]
	n.position = Vector3(37.4, -0.55, 48.4)
	n.rotation_degrees = Vector3(14, 70, 8)


func _tidy() -> void:
	var p := g.place
	_clear()
	for id: String in p.things.keys():
		if id.begins_with("lo_"): p.remove(id)
	if p.things.has("copcar"):
		var n: Node3D = p.things["copcar"]["node"]
		n.position = Vector3(89.0, 0, 31.5)
		n.rotation_degrees = Vector3.ZERO
	p._mark_paths()


func _shout(l: Array, after := 0.0) -> void:
	if after > 0.0: await g.wait(after)
	if G.place != "pudding" or not is_instance_valid(g.norb): return
	if l[0] != "Norb" and not g.place.folk.has(l[0]): return
	g.bark(l[1], g.norb if l[0] == "Norb" else g.place.folk[l[0]])


func _street(_dt: float) -> void:
	if G.place != "pudding": return
	var at := g.norb.position
	if at.z < 34.6 or at.z > 46.0: return
	for i in AT.size():
		if not seen.has(i) and at.x > AT[i] and at.x < AT[i] + 9.0:
			seen[i] = true
			_goes_off(i)
			return


func _goes_off(i: int) -> void:
	var d := _day()
	if d > 5 or d == 5 and i in [0, 3, 4]: return # today he's going to stop it
	if not g.place.folk.has(DOES[i][0]): return
	var who: Person = g.place.folk[DOES[i][0]]
	g.face(who, g.norb)
	match i:
		0:
			_shout(DOES[0])
			for n in 2 if d == 3 else 1:
				await _throw(who.position + Vector3(0, 1.2, 0))
		3:
			Sound.play("pop")
			g.place.things["lo_balloon"]["node"].hide()
			_shout(DOES[3])
			who.pose = "panic"
		4:
			var man: Person = g.place.folk["Man With A Ladder"]
			man.turn(deg_to_rad(270), false)
			await g.wait(0.35)
			Sound.play("bonk")
			who.pose = "panic"
			_shout(DOES[4])
		_: _shout(DOES[i])
	if d <= HIM.size(): await _shout(HIM[d - 1][i], 1.9)
	if i == 4 and g.place.folk.has("Brad"): g.place.folk["Brad"].pose = "stand"


func _throw(from: Vector3) -> void:
	var n := Kit.prop("lo_paper", {})
	g.place.add_child(n)
	Sound.play("whoosh", -8.0)
	for k in 14:
		if not is_instance_valid(g.norb) or not is_instance_valid(n): return
		var to := g.norb.position + Vector3(0, 1.6, 0)
		n.position = from.lerp(to, k / 13.0) + Vector3(0, sin(k / 13.0 * PI) * 0.9, 0)
		n.rotation = Vector3(k * 0.7, k * 0.4, 0)
		await g.wait(0.03)
	Sound.play("bonk", -5.0)
	n.queue_free()


# ================================================================ the days

## He's walked up that street twice. After that he's nearly there when it starts.
func _morning(lines: Array, at := Vector3.ZERO) -> void:
	g.lock()
	await say("Mom", "NORBERT! It's Tuesday!")
	for l: Array in lines: await say(l[0], l[1])
	g.hush()
	if at != Vector3.ZERO: _along(at)
	g.ui.fade(0.0, 0.8)
	await g.wait(0.5)
	g.loose()


func _along(at: Vector3) -> void:
	g.norb.position = g.place.nearest_free(at)
	g.norb.turn(PI / 2, true)
	g.place.enter(g.norb.position)
	g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)


func _tray() -> void:
	g.face(g.place.folk["Wanda"], g.norb)
	await say("Wanda", "Oh! Look who it is! What a...")
	Sound.play("slam")
	g.stage.shake = 0.15
	await say("Wanda", "...tray. What a tray. I've dropped it.")


## A chalk cross, with a name by it.
func _cross(who: String) -> void:
	g.bark(Fresh.of(["An X. In chalk. With \"%s\" written on it. The universe marks its SPOTS." % who.split(" ")[-1].to_upper(), "It's chalk. Time leaves RESIDUE."]) if _day() > 1 else "Somebody's drawn an X on the ground. Kids. Or PIRATES.")


func _step(q: Dictionary) -> Dictionary:
	q.merge({"aside": true, "no_cases": true, "place": "pudding", "spot": "porch", "turn": 0.0, "hour": 9.0, "cast": _set_up, "tick": _street})
	for who: String in CREW: q["on"]["lo_x" + who] = _cross.bind(who)
	if not q["on"].has("@Ms. Quill"):
		q["on"]["@Ms. Quill"] = func() -> void: await talk([["Norb", "Ms. Quill? Why are you in a bush?"], ["Ms. Quill", "I'm bird watching."], ["Norb", "With a clipboard?"], ["Ms. Quill", "They're very organized birds."]])
	return q


func _wild() -> Array:
	return [["lo_w_eat", "Eat every tender on the cart", "There's a sign. It says one each. Signs are for people with a WEDNESDAY.", "lo_cart"], ["lo_w_brad", "Tell Brad what you really think", "I've got it written down. It's laminated.", "@Brad"], ["lo_w_car", "Drive the Sheriff's car", "It's by the station. He leaves the keys in it.", "copcar"], ["lo_w_tache", "Improve the founder", "The statue, in the square. I've brought a marker.", "statue"]]


func _next(list: Array) -> String:
	for q: Array in list:
		if not G.did(q[0]): return q[3]
	return "lo_cart"


func _tick_off(flag: String, last: String) -> void:
	s.done(flag)
	for q: Array in _wild():
		if not G.did(q[0]): return
	if last != "": g.bark(last)


func steps() -> Array:
	var nice := []
	for q: Array in FILMS: nice.append([q[2], q[0], "It's what they do in the movies.", "@" + q[1]])
	return [
	_step({"id": "lo_one", "title": ["TUESDAY", "9 AM. Free Tenders."], "goal": "Get your free tender", "sub": "Wanda's cart, in the town square. East along Maple Street. Tuesdays only.", "at": "lo_cart", "need": ["lo_ate1"],
		"run": func() -> void: await _morning([["Norb", "I KNOW it's Tuesday, Mother! It's TENDER Tuesday!"]]),
		"on": {"lo_cart": func() -> void:
				await talk([[_tray], ["Norb", "Is that one still good?"], ["Wanda", "It's been on the floor, hon."], ["Norb", "That wasn't the QUESTION."], ["Wanda", "Here's a clean one. One each. Tuesdays only."], [null, "munch"], ["Norb", "...Mmf. That's it. That's the best morning of my LIFE."], ["Norb", "I wish every day was TUESDAY."]])
				await g.ui.fade(1.0, 0.8)
				s.done("lo_ate1")}}),

	_step({"id": "lo_two", "title": ["TUESDAY", "9 AM. Free Tenders."], "goal": "Get your... free tender?", "sub": "Wanda's cart. In the square. Wasn't that YESTERDAY?", "at": "lo_cart", "need": ["lo_ate2"],
		"run": func() -> void: await _morning([["Norb", "...No, it isn't."], ["Mom", "It IS, hon! Free tenders!"], ["Norb", "...FREE tenders?"]]),
		"on": {"lo_cart": func() -> void:
				await talk([[_tray], ["Norb", "Wanda. What day is it?"], ["Wanda", "It's Tuesday, hon."], ["Norb", "It was Tuesday YESTERDAY."], ["Wanda", "Well. It's Tuesday today."], ["Norb", "The paper. The balloon. The ladder. The TRAY. It's the same. It's ALL the same. Do you know what this MEANS?"], ["Wanda", "...No?"],
					["Norb", "It's a TIME LOOP. I've seen fourteen films about this. I'm the only one who REMEMBERS."], ["Wanda", "Oh. ...Oh, good."], ["Norb", "I'm trapped. In one morning. FOREVER. With no way out, and nobody to..."], ["Norb", "...Is the tender free again?"], ["Wanda", "It's Tuesday, hon."], [null, "munch"], ["Norb", "There's no TOMORROW, Wanda. You know what that means? There's no CONSEQUENCES."]])
				await g.ui.fade(1.0, 0.8)
				s.done("lo_ate2")}}),

	_step({"id": "lo_three", "title": ["TUESDAY", "No Consequences."], "goal": "Live like there's no Wednesday", "sub": "", "at": func() -> String: return _next(_wild()), "need": ["lo_w_eat", "lo_w_brad", "lo_w_car", "lo_w_tache"], "goals": _wild(),
		"run": func() -> void: await _morning([["Norb", "YES! It IS!"], ["Mom", "...You're up. You're DRESSED."], ["Norb", "I can do anything I LIKE, Mother! None of it COUNTS!"]], Vector3(72.0, 0, 37.0)),
		"on": {
			"lo_cart": func() -> void:
				if G.did("lo_w_eat"):
					g.bark("There's nothing left. There's only batter, and REGRET. And not even regret.")
					return
				await talk([[_tray], ["Norb", "I'll have the tender, Wanda."], ["Wanda", "There you go, hon. One each."], ["Norb", "And that one. And that one. And those."], ["Wanda", "Norbert, it's one EACH."], [null, "munch"], ["Norb", "It doesn't MATTER. They'll all be back in the morning!"], [null, "munch"], ["Wanda", "That's thirty six."], [null, "munch"], ["Norb", "What are you writing down?"], ["Wanda", "Nothing, hon."]])
				_tick_off("lo_w_eat", ""),
			"@Brad": func() -> void:
				if G.did("lo_w_brad"):
					g.bark("I've said what I came to say. It had BULLET points.")
					return
				await talk([["Norb", "Brad. I'm going to tell you what I really THINK. And tomorrow you won't remember a word of it."], ["Brad", "...Okay?"], ["Norb", "Your podcast has four listeners. And three of them are ME."], ["Brad", "..."], ["Brad", "You listen to it?"], ["Norb", "That's not the POINT, Brad!"], ["Brad", "Three TIMES?"], ["Norb", "I'm being CRUEL to you!"], ["Brad", "I've got to go and look at something. Over there. ...It's on my face."]])
				_tick_off("lo_w_brad", ""),
			"copcar": _drive,
			"statue": func() -> void:
				if G.did("lo_w_tache"):
					g.bark("He's never looked BETTER.")
					return
				await talk([["Norb", "Ezekiel Pudding. Our founder. A hundred and sixty years, and nobody's ever had the nerve."], [func() -> void:
						Sound.play("squeak")
						_thing("lo_tache", "lo_tache", 96.5, 29.5)
						await g.wait(0.6)], ["Norb", "A MUSTACHE. In permanent marker. Permanent until MORNING."]])
				_tick_off("lo_w_tache", ""),
			"@Wanda": func() -> void: await s._use("lo_cart") if not G.did("lo_w_eat") else g.bark("She's gone quiet. She's adding something UP.")},
		"after": func() -> void:
			await g.talk([["Norb", "That's the best Tuesday yet. And nobody'll ever know. That's the only sad PART."]])
			await g.ui.fade(1.0, 0.8)}),

	_step({"id": "lo_four", "title": ["TUESDAY", "Somebody Has To Believe Me."], "goal": "Prove it to Kiran", "sub": "He's by the stop sign on Maple Street. He's seen all the same films.", "at": "@Kiran", "need": ["lo_proved"],
		"run": func() -> void: await _morning([["Norb", "...Yeah."], ["Mom", "Are you all right, hon?"], ["Norb", "I had thirty six tenders yesterday, Mother. And I'll never be able to TELL anybody."]]),
		"on": {
			"lo_cart": func() -> void: g.bark("I can't. Not today. I never thought I'd SAY that."),
			"@Kiran": func() -> void:
				await talk([["Norb", "Kiran. Listen to me. I'm stuck in a time loop. This is my fourth Tuesday."], ["Kiran", "...Whoa."], ["Norb", "I can PROVE it. Turn around. Look at the street. I'll tell you everything that's going to happen, before it happens."], ["Kiran", "Dude, you really don't have to..."], ["Norb", "WATCH."]])
				var k := await g.play(Called.new())
				await talk([["Kiran", "That's... yeah. You got all of that."] if k > 0.6 else ["Kiran", "You, uh. You got some of that."], ["Norb", "What are the odds, Kiran?"], ["Kiran", "Really, really good, actually."], ["Norb", "What's that piece of paper?"], ["Kiran", "My lines. LINES. Of... code. It's lines of code."], ["Norb", "How do I get out? What do they do in the movies?"],
					["Kiran", "I mean. Usually the guy has to have, like. One perfect day. He's got to be nice to everybody."], ["Norb", "To EVERYBODY? ...Even Brad?"], ["Kiran", "Especially Brad, man. He's been in the bathroom since yesterday."], ["Norb", "There IS no yesterday, Kiran."], ["Kiran", "Right. Yeah. Totally."]])
				await g.ui.fade(1.0, 0.8)
				s.done("lo_proved")}}),

	_step({"id": "lo_five", "title": ["TUESDAY", "The Good One."], "goal": "Have the perfect day", "sub": "", "at": func() -> String: return _next(nice), "need": ["lo_g_paper", "lo_g_kid", "lo_g_brad", "lo_g_mom", "lo_tray"], "goals": nice + [["lo_tray", "Be there for the tray", "Wanda's cart. After everybody else.", "lo_cart"]],
		"run": func() -> void: await _morning([["Norb", "Thank you, Mother."], ["Mom", "...What did you say?"], ["Norb", "I said THANK you. For telling me. Every time."]]),
		"on": {
			"@Paperboy": func() -> void:
				if G.did("lo_g_paper"):
					g.bark("He's counting his dollar. He's got to ONE.")
					return
				await talk([["Paperboy", "Paper, mist..."], [null, "pop"], ["Norb", "Got it. Nice arm. Here's a dollar."], ["Paperboy", "...That's not in the..."], ["Norb", "In the what?"], ["Paperboy", "In the budget. I don't have a budget for that. Thanks, mister."]])
				s.done("lo_g_paper"),
			"@Some Kid": func() -> void:
				if G.did("lo_g_kid"):
					g.bark("Still up. Still says \"HAPPY\". It's a good WORD, when you get to read all of it.")
					return
				await talk([["Norb", "Kid. Hold still. It goes around your wrist. Twice. That's a radio operator's knot."], ["Some Kid", "What if it pops?"], ["Norb", "Everything pops. But not YET."], ["Some Kid", "..."], ["Some Kid", "Nobody ever saved it before."]])
				seen[3] = true
				s.done("lo_g_kid"),
			"@Man With A Ladder": func() -> void:
				if G.did("lo_g_brad"):
					g.bark("He's gone the other way. He's seeing the whole street for the first TIME.")
					return
				await talk([["Norb", "Stop. Don't turn around. Turn the OTHER way."], ["Man With A Ladder", "That way? I've never been that way."], [func() -> void:
						var m: Person = g.place.folk["Man With A Ladder"]
						await g.walk(m, Vector3(68.4, 0, 37.0), 1.6)
						g.face(g.norb, g.place.folk["Brad"])], ["Brad", "What just happened?"], ["Norb", "Nothing, Brad. Nothing happened to you. You're WELCOME."], ["Brad", "Did you mean it? What you... never mind."], ["Norb", "Episode nine. The one about the fish."], ["Brad", "...Yeah?"], ["Norb", "It was FINE, Brad."], ["Brad", "...It was FINE?"], ["Norb", "Don't push it."]])
				s.done("lo_g_brad"),
			"@Mom": func() -> void:
				if G.did("lo_g_mom"):
					await talk([["Mom", "I'm keeping the cup."], ["Norb", "It's OUR cup, Mother."]])
					return
				await talk([["Mom", "Off you go, hon. You'll miss the..."], ["Norb", "Mother. I made you a coffee."], ["Mom", "You MADE it?"], ["Norb", "It's mostly water. I didn't know where the coffee was."], ["Mom", "...It's lovely, hon."], ["Norb", "You've woken me up every day for thirty four years. And you've never once been LATE."], ["Mom", "Well. Somebody's got to."], ["Norb", "I love you, Mother. Don't put that on the FRIDGE."], ["Mom", "It's going on the fridge."]])
				s.done("lo_g_mom"),
			"lo_cart": func() -> void:
				for q: Array in FILMS:
					if not G.did(q[2]):
						g.bark("Not yet. The tray's LAST. It's got to be the big finish.")
						return
				await talk([["Wanda", "Oh! Look who it is! What a..."], ["Norb", "I've GOT it!"]])
				var k := await g.play(Catch.new())
				await talk([["Wanda", "..."], ["Wanda", "You caught the tray."] if k > 0.6 else ["Wanda", "You caught... some of the tray."], ["Norb", "I know where it GOES, Wanda. I know where all of it goes."], ["Wanda", "I've dropped that tray forty times, hon. Tonight I let go of it, and it STAYED. You have them. Have all of them."], ["Norb", "No. ONE each. It's TUESDAY."], [null, "munch"], ["Norb", "...And tomorrow's going to be WEDNESDAY."]])
				s.done("lo_tray")},
		"after": func() -> void: await g.ui.fade(1.0, 1.0)}),

	_step({"id": "lo_six", "title": ["...", ""], "goal": "Find out what day it is", "sub": "ANYBODY. Ask ANYBODY.", "at": "lo_cart", "need": ["lo_told"], "tick": func(_dt: float) -> void: pass,
		"cast": _sunday,
		"run": func() -> void:
			g.lock()
			await say("Norb", "...")
			await say("Norb", "Mother? MOTHER! What DAY is it?")
			await say("Mom", "It's Sunday, hon.")
			if not g.robot: await g.ui.title("SUNDAY", "SUNDAY!", 1.8)
			g.hush()
			_along(Vector3(74.0, 0, 37.0))
			g.ui.fade(0.0, 0.8)
			g.norb.pose = "cheer"
			await say("Norb", "SUNDAY! It WORKED! I'm OUT! Hello, street! Hello, bush! Hello, gnomes, you horrible little SPIES!")
			g.norb.pose = "stand"
			await say("Norb", "Wait till I tell Wanda. She won't remember a THING.")
			g.hush()
			g.loose(),
		"on": {
			"@Paperboy": func() -> void: await talk([["Norb", "You there! BOY! What day is it?"], ["Paperboy", "I'm fifty two."], ["Norb", "What a remarkable BOY!"]]),
			"@Mrs. Hendershot": func() -> void: await talk([["Norb", "It's SUNDAY, Ida!"], ["Mrs. Hendershot", "I know, Norbert. My feet know. I've been standing here since Tuesday."]]),
			"@Regular Steve": func() -> void: await talk([["Regular Steve", "HELLO, NORBERT. THIS IS A... I HAVE NOT GOT ANYTHING FOR SUNDAY."]]),
			"copcar": func() -> void: g.bark("The Sheriff's car. In the pond. That's... that was TUESDAY. That shouldn't still BE there."),
			"duckpond": func() -> void: g.bark("\"NO DUCKS.\" One cruiser."),
			"statue": func() -> void: g.bark("The founder's got a mustache. That should've gone back. Why hasn't it gone BACK?"),
			"@Ms. Quill": func() -> void: await _bill(),
			"@Sheriff Buckley": func() -> void: await _bill(), "@Wanda": func() -> void: await _bill(), "@Brad": func() -> void: await _bill(), "lo_cart": func() -> void: await _bill()},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.6)
			if not g.robot: await g.ui.title("SUNDAY", "To Be Followed By A Monday.", 2.6)
			_tidy()
			g.loose()
			s.come_back()})]


func _drive() -> void:
	if G.did("lo_w_car"):
		g.bark("It's in the pond. It'll be back by the MORNING.")
		return
	await talk([["Norb", "The keys are in it. He leaves the KEYS in it. I've wanted to do this since I was SIX."], ["Norb", "Mirror. Seat. Hat. The siren's broken. I'll do the siren."]])
	g.lock()
	Sound.play("beepbeep", -6.0)
	var n: Node3D = g.place.things["copcar"]["node"]
	g.norb.hide()
	g.cam(n)
	var way := [Vector3(89.0, 0, 40.0), Vector3(60.0, 0, 40.4), Vector3(42.0, 0, 40.0), Vector3(39.0, 0.9, 45.0), Vector3(37.4, -0.55, 48.4)]
	for i in way.size():
		var from := n.position
		var to: Vector3 = way[i]
		var secs := from.distance_to(to) / (17.0 if i < 3 else 9.0)
		var turn := atan2(to.x - from.x, to.z - from.z)
		var k := 0.0
		while k < 1.0:
			k = minf(1.0, k + (g.get_process_delta_time() / secs if not g.robot else 0.5))
			n.position = from.lerp(to, k)
			n.rotation.y = lerp_angle(n.rotation.y, turn, 0.2)
			await g.get_tree().process_frame
		if i == 1: _shout(["Norb", "WEEEEE-OOOO, WEEEEE-OOOO!"])
		if i == 2: _shout(["Norb", "Which one's the brake?"])
	Sound.play("splash")
	g.stage.shake = 0.3
	_sink()
	await g.wait(1.0)
	g.norb.position = g.place.nearest_free(Vector3(37.0, 0, 44.4))
	g.norb.show()
	g.cam_back()
	g.loose()
	await talk([["Norb", "None of them. NONE of them were the brake."], ["Norb", "It's FINE. It'll be back in the morning. Everything's back in the MORNING."]])
	_tick_off("lo_w_car", "")


func _sunday() -> void:
	_set_up()
	if G.place != "pudding": return
	Sound.music("town")
	_put("Paperboy", 78.5, 36.6, 0, "sit")
	_put("Mrs. Hendershot", 83.0, 37.4, 0, "bored")
	_put("Regular Steve", 88.0, 36.8, 0)
	_put("Wanda", 97.2, 35.5, 0, "arms")
	_put("Sheriff Buckley", 93.4, 36.4, 60, "arms")
	_put("Brad", 99.0, 37.0, 300)
	_put("Ms. Quill", 99.2, 35.2, 280)
	_put("Some Kid", 92.2, 34.8, 90)


func _bill() -> void:
	if G.did("lo_told"): return
	g.norb.position = g.place.nearest_free(Vector3(96.6, 0, 37.6))
	g.face(g.norb, g.place.folk["Wanda"])
	for who: String in ["Wanda", "Sheriff Buckley", "Brad", "Ms. Quill", "Some Kid"]: g.face(g.place.folk[who], g.norb)
	g.lock()
	g.cam(Vector3(97.0, 0, 38.0), 8.0)
	await say("Norb", "Wanda! You won't believe it. You won't remember. But I've lived this same day FIVE TIMES, and...")
	await say("Wanda", "Thirty nine tenders.")
	await say("Norb", "...What?")
	await say("Wanda", "One Tuesday. One Tuesday. Thirty six Tuesday. One Tuesday. It's all here, hon. That's a hundred and eight dollars.")
	await say("Norb", "But that's all GONE. That was the LOOP!")
	await say("Sheriff Buckley", "My car's in the pond, Norbert.")
	await say("Norb", "How do you remember that?")
	await say("Sheriff Buckley", "I was in it.")
	await say("Sheriff Buckley", "I was resting my eyes in the back.")
	await say("Norb", "...")
	await say("Norb", "Hold on. You remember. You ALL remember. Then it wasn't a loop.")
	await say("Norb", "Then you all did the SAME THING. Five days in a row. On PURPOSE. With a LADDER.")
	g.face(g.place.folk["Wanda"], g.place.folk["Sheriff Buckley"])
	g.face(g.place.folk["Sheriff Buckley"], g.place.folk["Ms. Quill"])
	g.face(g.place.folk["Ms. Quill"], g.place.folk["Wanda"])
	await g.wait(1.4)
	await say("Sheriff Buckley", "...Fire drill.")
	await say("Norb", "For FIVE DAYS?")
	await say("Wanda", "It's a big town.")
	await say("Norb", "It's got one TRAFFIC LIGHT.")
	await say("Wanda", "It's a big fire.")
	await say("Ms. Quill", "And I thought we were all much better on Friday.")
	await say("Norb", "...")
	await say("Norb", "A five day fire drill. That's the most RESPONSIBLE thing this town's ever done.")
	await say("Some Kid", "Mister? It's still up.")
	g.face(g.norb, g.place.folk["Some Kid"])
	await say("Norb", "...So it is, kid. So it is.")
	await say("Brad", "And you said it was fine.")
	await say("Norb", "I said that in a LOOP, Brad!")
	await say("Brad", "It wasn't a loop.")
	await say("Norb", "...")
	await say("Norb", "It was FINE, Brad.")
	g.hush()
	g.cam_back()
	g.loose()
	s.done("lo_told")


# ================================================================ two small games

static func play(which: String) -> Mini:
	return Catch.new() if which == "catch" else Called.new()


## The six things that happen on a Tuesday, drawn small.
static func icon(c: CanvasItem, i: int, at: Vector2, k := 1.0) -> void:
	match i:
		0:
			c.draw_set_transform(at, -0.35, Vector2(k, k))
			c.draw_rect(Rect2(-46, -18, 92, 36), Color("e8e4d8"))
			for q in 3: c.draw_line(Vector2(-36, -8 + q * 9), Vector2(24 + q * 5, -8 + q * 9), Color("6a6a70"), 3)
			c.draw_rect(Rect2(-6, -20, 9, 40), Color("c84a4a"))
		1:
			c.draw_set_transform(at, 0.0, Vector2(k, k))
			c.draw_circle(Vector2(0, 0), 25, Color("e8c0a8")); c.draw_circle(Vector2(0, -20), 26, Color("dcdce4")); c.draw_circle(Vector2(0, 5), 21, Color("e8c0a8"))
			for x: float in [-9.0, 9.0]:
				c.draw_arc(Vector2(x, 2), 8, 0, TAU, 14, Color("8a5a9a"), 3); c.draw_circle(Vector2(x, 2), 2.4, Color.BLACK)
			c.draw_arc(Vector2(0, 10), 9, 0.3, PI - 0.3, 10, Color("a83a4a"), 3)
			for q in 8: c.draw_line(Vector2(48, -28) + Vector2.from_angle(q * TAU / 8) * 13, Vector2(48, -28) + Vector2.from_angle(q * TAU / 8) * 20, Color("ffd84a"), 3)
			c.draw_circle(Vector2(48, -28), 9, Color("ffd84a"))
		2:
			c.draw_set_transform(at, 0.0, Vector2(k, k))
			c.draw_rect(Rect2(-24, -32, 48, 58), Color("e0b898")); c.draw_rect(Rect2(-26, -40, 52, 15), Color("5a3a24"))
			for x: float in [-10.0, 10.0]: c.draw_circle(Vector2(x, -10), 6, Color.WHITE); c.draw_circle(Vector2(x, -10), 3, Color.BLACK)
			c.draw_rect(Rect2(-14, 8, 28, 6), Color.WHITE); c.draw_rect(Rect2(40, -34, 5, 54), Color("8a6440")); c.draw_rect(Rect2(28, -40, 44, 26), Color("f0ece0"))
			c.draw_string(Kit.bold, Vector2(33, -21), "TUES", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.BLACK)
		3:
			c.draw_set_transform(at, 0.0, Vector2(k, k))
			for q in 9: c.draw_line(Vector2.from_angle(q * TAU / 9) * 24, Vector2.from_angle(q * TAU / 9) * (44 + (q % 2) * 8), Color("ffd84a"), 5)
			for q in 5: c.draw_circle(Vector2.from_angle(q * 1.3) * 15, 9, Color("e05a6a"))
			c.draw_line(Vector2(0, 14), Vector2(8, 54), Color("e8e4d8"), 2)
		4:
			c.draw_set_transform(at, -0.2, Vector2(k, k))
			for y: float in [-14.0, 8.0]: c.draw_line(Vector2(-62, y), Vector2(28, y), Color("c8a040"), 6)
			for q in 5: c.draw_line(Vector2(-52 + q * 18, -14), Vector2(-52 + q * 18, 8), Color("c8a040"), 5)
			c.draw_set_transform(at + Vector2(44, 0) * k, 0.0, Vector2(k, k))
			c.draw_circle(Vector2.ZERO, 22, Color("e8b898")); c.draw_circle(Vector2(0, -14), 20, Color("c89a4a")); c.draw_circle(Vector2(0, 5), 17, Color("e8b898")); c.draw_circle(Vector2(4, 11), 5, Color("6a2a2a"))
			for q in 3: c.draw_line(Vector2(-14, -34 + q * 5), Vector2(-26 - q * 5, -46 + q * 11), Color("ff6a5a"), 4)
		_:
			c.draw_set_transform(at, 0.0, Vector2(k, k))
			c.draw_circle(Vector2(0, 6), 23, Color("d8a88a")); c.draw_rect(Rect2(-36, -14, 72, 7), Color("a8906a")); c.draw_rect(Rect2(-20, -36, 40, 24), Color("a8906a"))
			c.draw_rect(Rect2(-14, 12, 28, 8), Color("7a7a7a"))
			for q in 5: c.draw_line(Vector2(0, 46) + Vector2.from_angle(q * TAU / 5 - PI / 2) * 12, Vector2(0, 46) + Vector2.from_angle((q + 2) * TAU / 5 - PI / 2) * 12, Color("ffd84a"), 4)
	c.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


class Called extends Mini:
	## Six things, always in the same order. Which one's next?
	const WHAT := ["The paper", "Ida says hello", "Steve says the day", "The balloon pops", "The ladder", "\"SURPR...\""]
	const WAYS := [[2, [2, 4, 0]], [4, [5, 3, 4]], [1, [1, 5, 2]], [5, [3, 0, 5]], [3, [4, 3, 1]]]
	var n := 0
	var on := 1
	var hits := 0
	var left := 8.0
	var said := 0.0
	var good := false

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		if ended or t < 0.7: return
		if said > 0.0:
			said -= dt
			if said <= 0.0:
				n += 1
				left = 8.0
				on = 1
				if n >= WAYS.size():
					n = WAYS.size() - 1
					end(float(hits) / WAYS.size())
			return
		left -= dt * Settings.by(0.6, 1.0)
		if left <= 0.0: call_it(-1)

	func call_it(i: int) -> void:
		good = i >= 0 and WAYS[n][1][i] == WAYS[n][0]
		hits += 1 if good else 0
		said = 1.2
		Sound.play("win" if good else "bad", -4.0)
		Sound.play(["bonk", "pop", "pop", "pop", "bonk", "alert"][WAYS[n][0]], -6.0)

	func card(i: int) -> Rect2:
		return Rect2(area.position + Vector2(210 + i * 220, 265), Vector2(200, 190))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.7 or said > 0.0: return
		if e.is_action_pressed("g_left"): on = maxi(0, on - 1)
		elif e.is_action_pressed("g_right"): on = mini(2, on + 1)
		elif e is InputEventMouseMotion:
			for i in 3:
				if card(i).has_point(mouse_at(e)): on = i
		elif Mini.pressed(e):
			if e is InputEventMouseButton and not card(on).has_point(mouse_at(e)): return
			get_viewport().set_input_as_handled()
			call_it(on)

	func _draw() -> void:
		frame("CALL IT", "Left and right to choose. %s to call it, before it happens." % Controls.key("use"))
		var p := area.position
		var last: int = posmod(int(WAYS[n][0]) - 1, 6)
		draw_rect(Rect2(p + Vector2(24, 66), Vector2(832, 172)), Color("8ab0c8"))
		draw_rect(Rect2(p + Vector2(24, 186), Vector2(832, 52)), Color("6a6a70"))
		for i in 7: draw_rect(Rect2(p + Vector2(24 + i * 119, 120 - (i % 3) * 14), Vector2(112, 66 + (i % 3) * 14)), [Color("a87858"), Color("7a8a9a"), Color("b8a878")][i % 3])
		text(p + Vector2(44, 98), "JUST NOW:", 24, Color("10181e"), Kit.bold)
		Tuesday.icon(self, last, p + Vector2(270, 160), 1.25)
		draw_rect(Rect2(p + Vector2(350, 140), Vector2(Kit.bold.get_string_size(WHAT[last], HORIZONTAL_ALIGNMENT_LEFT, -1, 30).x + 24, 44)), Color(0.05, 0.05, 0.06, 0.86))
		text(p + Vector2(362, 172), WHAT[last], 30, UI.TEXT, Kit.bold)
		if said > 0.0: shout(p + Vector2(730, 170), "CALLED IT." if good else "...DIFFERENT TUESDAY.", 32 if good else 22, UI.GREEN if good else Color("ff6a5a"), Kit.bold)
		text(p + Vector2(36, 350), "AND NEXT", 30, UI.AMBER, Kit.bold)
		text(p + Vector2(36, 384), "IT'S...", 30, UI.AMBER, Kit.bold)
		for i in 3:
			var r := card(i)
			var k: int = WAYS[n][1][i]
			draw_rect(r, Color("2a3440") if i == on else Color("1a1e24"))
			if said > 0.0 and k == WAYS[n][0]: draw_rect(r, Color(0.2, 0.7, 0.4, 0.45))
			draw_rect(r, UI.AMBER if i == on else UI.LINE, false, 4 if i == on else 2)
			Tuesday.icon(self, k, r.position + Vector2(100, 82), 1.15)
			middle(r.position + Vector2(100, 176), WHAT[k], 19, UI.TEXT)
		bar(p + Vector2(210, 470), 640, left / 8.0, UI.AMBER)
		for i in WAYS.size(): draw_circle(p + Vector2(46 + i * 30, 430), 9, UI.GREEN if i < n or i == n and said > 0.0 else Color("333a40"))


class Catch extends Mini:
	## The tray's gone up. Be under it.
	var x := 0.5
	var bits: Array = [] # where, how fast, spin, still falling
	var got := 0
	var lost := 0
	var next := 0.0
	var made := 0
	var face := 0.0

	func matters() -> int: return 2

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		face = maxf(0.0, face - dt)
		if ended or t < 0.7: return
		x = clampf(x + Controls.stick().x * dt * 0.95, 0.06, 0.94)
		next -= dt
		if made < 18 and next <= 0.0:
			next = lerpf(0.62, 0.34, made / 18.0) * Settings.by(1.35, 1.0)
			var to := clampf(x + randf_range(-0.36, 0.36), 0.08, 0.92)
			bits.append([Vector2(to, 0.0), randf_range(0.42, 0.62) * Settings.by(0.8, 1.0), randf() * TAU, made % 6 == 5])
			made += 1
		for b: Array in bits:
			var was: float = b[0].y
			b[0].y += b[1] * dt
			b[2] += dt * 5.0
			if was < 0.8 and b[0].y >= 0.8 and absf(b[0].x - x) < 0.085:
				got += 1
				face = 0.25
				b[0].y = 9.0
				Sound.play("pop", -8.0, 0.9 + got * 0.03)
			elif was < 0.97 and b[0].y >= 0.97:
				lost += 1
				Sound.play("thud", -12.0)
		bits = bits.filter(func(b: Array) -> bool: return b[0].y < 0.97)
		if made >= 18 and bits.is_empty(): end(got / 18.0, 0.5)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion: x = clampf((mouse_at(e).x - area.position.x - 24) / 832.0, 0.06, 0.94)

	func _draw() -> void:
		frame("THE TRAY", "%s to be where the tenders are." % Controls.key("move"))
		var r := Rect2(area.position + Vector2(24, 60), Vector2(832, 420))
		draw_rect(r, Color("8ab8d8"))
		draw_circle(r.position + Vector2(700, 80), 40, Color("fff0b0"))
		for i in 5: draw_rect(Rect2(r.position + Vector2(i * 168, 190 - (i % 2) * 34), Vector2(158, 190)), [Color("a87858"), Color("8a9aa8"), Color("c8b080")][i % 3])
		draw_rect(Rect2(r.position + Vector2(0, 360), Vector2(832, 60)), Color("9a968a"))
		draw_rect(Rect2(r.position + Vector2(330, 0), Vector2(172, 12)), Color("c8d0d8"))
		for b: Array in bits:
			var at: Vector2 = r.position + Vector2(b[0].x * 832, b[0].y * 420)
			draw_set_transform(at, b[2], Vector2.ONE)
			draw_rect(Rect2(-26, -9, 52, 18), Color("c8842e") if not b[3] else Color("ffd84a")); draw_circle(Vector2(-26, 0), 9, Color("c8842e") if not b[3] else Color("ffd84a")); draw_circle(Vector2(26, 0), 9, Color("c8842e") if not b[3] else Color("ffd84a"))
			for i in 4: draw_circle(Vector2(-18 + i * 12, -3 + (i % 2) * 6), 3, Color("e8b060"))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		var p := r.position + Vector2(x * 832, 350)
		var skin := Color("ecc4aa")
		draw_circle(p + Vector2(0, 46), 34, Color("6a6a72")); draw_circle(p + Vector2(0, 2), 20, skin); draw_circle(p + Vector2(0, 14), 14, Color("8a5a34"))
		if not Worn.on(self, p + Vector2(0, -11), 62): draw_rect(Rect2(p + Vector2(-31, -17), Vector2(62, 6)), Color("33313a")); draw_rect(Rect2(p + Vector2(-18, -36), Vector2(36, 21)), Color("33313a")); draw_rect(Rect2(p + Vector2(-18, -22), Vector2(36, 5)), Color("8a2f36"))
		for sx: float in [-1.0, 1.0]:
			draw_circle(p + Vector2(sx * 8, 0), 6, Color.WHITE); draw_circle(p + Vector2(sx * 8, -2), 3, Color.BLACK)
			draw_line(p + Vector2(sx * 28, 36), p + Vector2(sx * 56, -8), Color("6a6a72"), 13)
		draw_rect(Rect2(p + Vector2(-72, -24 - face * 30), Vector2(144, 10)), Color("d8dce4")); draw_rect(Rect2(p + Vector2(-72, -17 - face * 30), Vector2(144, 4)), Color("98a0a8"))
		for i in mini(got, 14): draw_rect(Rect2(p + Vector2(-62 + (i % 7) * 18, -34 - (i / 7) * 10 - face * 30), Vector2(17, 9)), Color("c8842e"))
		text(area.end + Vector2(-190, -498), "%d caught" % got, 25, UI.GREEN, Kit.bold)

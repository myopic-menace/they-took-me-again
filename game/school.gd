class_name School
extends RefCounted
## SPOILERS. Night School: sixteen years late, and one credit short. It runs from the case "The Missing Diploma" (cases.gd).
## Steps work as in story.gd. The place is in places10.gd.

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## Who's in tonight, and where.
func folk() -> void:
	var p := g.place
	if G.place != "school":
		return
	if s.now.id in ["n_first", "n_quiz"]:
		p.person("Moss, teacher", 11.0, 7.2, 0, "stand", "Mr. Moss, teacher")
		for q: Array in [["Regular Steve", 6.6, 10.5], ["Dot", 11.8, 10.5], ["Brad", 11.8, 12.9], ["Zib", 14.4, 12.9]]: p.person(q[0], q[1], q[2], 180)
	elif s.now.id == "n_lunch":
		p.person("Moss, lunch", 41.0, 6.2, 0, "stand", "Mr. Moss, lunch")
		for q: Array in [["Brad", 34.8, 12.9, 180], ["Regular Steve", 37.0, 12.9, 180], ["Dot", 42.0, 12.9, 180], ["Zib", 47.4, 12.9, 180]]: p.person(q[0], q[1], q[2], q[3])
	elif s.now.id == "n_gym":
		p.person("Moss, coach", 17.6, 28.0, 0, "stand", "Mr. Moss, coach")
		for q: Array in [["Brad", 9.0, 35.0, 90], ["Regular Steve", 8.0, 37.6, 90], ["Dot", 9.4, 32.4, 90], ["Zib", 24.0, 34.6, 270]]: p.person(q[0], q[1], q[2], q[3])
	elif s.now.id == "n_voice":
		p.person("Moss, principal", 60.0, 7.6, 0, "stand", "Mr. Moss, principal")
	elif s.now.id == "n_grad":
		_dress(p)


func _dress(p: Place) -> void:
	if not p.has_meta("grad"):
		p.set_meta("grad", true)
		p.put("gradstage", 15.0, 28.8, 0, {}, {"free": true})
		p.put("clothbanner", 15.0, 24.0, 0, {"t": "CLASS OF 2002\n(AND LATER)", "w": 7.0}, {"free": true})
		p.put("balloons", 10.2, 30.6)
		p.put("balloons", 19.8, 30.6)
	p.person("Moss, principal", 17.8, 28.8, 0, "stand", "Mr. Moss, everything")
	var row := [["Mom", 15.0], ["Brad", 12.4], ["Zib", 17.6], ["Regular Steve", 9.8], ["Dot", 20.2]]
	for q: Array in row: p.person(q[0], q[1], 34.4, 180)
	for q: Array in [["Wanda", 11.0], ["Gus", 13.6], ["Ms. Quill", 16.2], ["Sheriff Buckley", 18.8], ["Mrs. Hendershot", 21.4]]: p.person(q[0], q[1], 36.4, 180)


func steps() -> Array:
	return [
	{"id": "n_first", "no_cases": true, "place": "school", "spot": "door", "hour": 21.0, "title": ["WEDNESDAY, 9 PM", "Night School"], "goal": "Get to Room 3", "sub": "Down the hall, on the left. DON'T RUN.", "at": "@Mr. Moss, teacher", "need": ["n_in"],
		"cast": folk,
		"run": func() -> void:
			folk()
			g.lock()
			g.ui.fade(0.0, 1.0)
			await g.wait(0.7)
			await say("Norb", "Pudding Falls High. It's smaller. It's dark. It STILL smells like dodgeball.")
			Sound.play("ring")
			await g.wait(0.6)
			await say("The PA", "WOULD NORBERT PLUNKETT PLEASE REPORT TO ROOM THREE.")
			await say("Norb", "...How do they know I'm HERE?")
			await say("The PA", "YOU'RE LATE, MR. PLUNKETT. YOU'RE SIXTEEN YEARS LATE.")
			g.hush()
			g.loose(),
		"on": {"@Mr. Moss, teacher": func() -> void:
			g.lock()
			await say("Mr. Moss", "Ah. Plunkett. Sit down, sit down. We kept your desk.")
			await say("Norb", "I'm just here for my diploma.")
			await say("Mr. Moss", "And you'll have it. You're one credit short.")
			await say("Norb", "In what?")
			await say("Mr. Moss", "Gym.")
			await say("Norb", "...I'll take the case to the SUPREME COURT.")
			await say("Mr. Moss", "One night. Quiz, lunch, and gym. Everybody here's short of something.")
			await say("Regular Steve", "I AM HERE TO LEARN HUMAN. I AM IN THE SLOW GROUP.")
			await say("Dot", "I never finished poetry. There was a rush on corn nuggets.")
			await say("Brad", "Science, bro. Don't tell my channel.")
			await say("Zib", "I am an exchange student! From Ohio Two!")
			await say("Norb", "ZIB? What did they exchange you FOR?")
			await say("Zib", "Kevin. He is having a lovely time.")
			g.hush()
			g.loose()
			s.done("n_in")}},

	{"id": "n_quiz", "no_cases": true, "place": "school", "back": "room", "goal": "Sit down at your old desk", "sub": "Second row. It's got a duck on it.", "at": "n_desk", "need": ["n_marked"],
		"cast": folk,
		"on": {"n_desk": func() -> void:
			g.lock()
			await say("Norb", "\"N.P. WAS HERE.\" ...\"N.P. IS STILL HERE.\" I wrote that in DETENTION.")
			await say("Mr. Moss", "Pencils up. It's a pop quiz.")
			await say("Norb", "What's it on?")
			await say("Mr. Moss", "Everything.")
			g.hush()
			await g.play(Exam.new())
			await say("Mr. Moss", "Well now. Some of these are wrong in a way I've never seen before.")
			await say("Norb", "Thank you.")
			await say("Brad", "Psst. Bro. What did you get for \"birds\"?")
			await say("Norb", "I got EVERYTHING for birds.")
			await say("Mr. Moss", "You've passed. You passed it last time, too. It was never the brains, Plunkett. Get your gym clothes. It's in your locker.")
			await say("Norb", "Eighty eight. I haven't opened that since... what's the COMBINATION?")
			await say("Mr. Moss", "You said if we wrote it down, THEY'D get it.")
			g.hush()
			g.loose()
			s.done("n_marked")}},

	{"id": "n_locker", "no_cases": true, "place": "school", "back": "room", "goal": "Open locker 88", "sub": "Out in the hall. He never wrote the combination down. He'd have to LISTEN.", "at": "n_locker", "need": ["n_open"],
		"cast": folk,
		"on": {"n_locker": func() -> void:
			await g.play(Combo.new())
			g.lock()
			await say("Norb", "I'm in. Oh, no. It's PRESERVED.")
			await say("Norb", "One pair of gym shorts. Still folded. One tender. Still CRISP. How is that... never mind. I'll have it later.")
			await say("Norb", "And a letter. It's in my handwriting. \"To me. When I'm old. If they've gotten me.\"")
			var i := await g.ask(["Read it", "Read it, but suspiciously", "Smell it first"])
			await say("Norb", ["\"Dear me.\"", "\"Dear me.\" That's EXACTLY what I'd say.", "Paprika. It's genuine. \"Dear me.\""][i])
			await say("Norb", "\"Have you found them yet? Are you tall? Have you got your own basement?\"")
			await say("Norb", "\"I had lunch in the boiler room again. It's fine. It's quieter. I'm going to find something so BIG that everybody has to come and sit at MY table.\"")
			await say("Norb", "\"P.S. If you did it, save me a seat.\"")
			await say("Norb", "...")
			await say("Norb", "I'm still not tall, kid.")
			g.hush()
			Sound.play("clue")
			g.loose()
			s.done("n_open")}},

	{"id": "n_lunch", "no_cases": true, "place": "school", "back": "locker", "goal": "Get your lunch", "sub": "The cafeteria. Across the hall. Follow the crunch.", "need": ["n_tray", "n_sat"],
		"at": func() -> String: return "@Mr. Moss, lunch" if not G.did("n_tray") else "@Zib",
		"goals": [["n_tray", "Get your lunch", "The cafeteria. Follow the crunch."], ["n_sat", "Find somewhere to sit", "This was always the hard part."]],
		"cast": folk,
		"on": {"@Mr. Moss, lunch": func() -> void:
			if G.did("n_tray"):
				g.bark("He's given me five. The rule's THREE. He winked.")
				return
			await g.talk([["Mr. Moss", "Next. Tenders, or tenders?"], ["Norb", "...Aren't you my teacher?"], ["Mr. Moss", "Teacher's gone home. I'm lunch."], ["Norb", "You've got the same MUSTACHE."], ["Mr. Moss", "It's a popular mustache. Keep the line moving."], ["Norb", "I'm the only one IN it."]])
			s.done("n_tray"),
		"@Brad": func() -> void: await g.talk([["Brad", "Uh. This table's for guys who lift, bro."], ["Regular Steve", "I HAVE LIFTED A LAMP."], ["Brad", "...Steve's in. You can have the end, if you want. Nobody ever takes the end."], ["Norb", "I'll think about it."]]),
		"@Dot": func() -> void: await g.talk([["Dot", "I'm writing a poem. \"Pump four. There is no more.\""], ["Norb", "That's beautiful, Dot."], ["Dot", "It's a stock report."]]),
		"@Zib": func() -> void:
			if not G.did("n_tray"):
				g.bark("He's put his lanyard on the chair next to him.")
				return
			g.lock()
			await say("Zib", "Norb! I have saved you a seat! I have been guarding it. A boy asked. I HISSED.")
			await say("Norb", "...You saved me a seat?")
			await say("Zib", "It is a table. You sit. Is that not how it is done?")
			await say("Norb", "I used to have mine in the boiler room.")
			await say("Zib", "Why?")
			var i := await g.ask(["\"It was quieter.\"", "\"The boiler never asked questions.\"", "\"Nobody hissed for me.\""])
			await say("Zib", ["I can be quiet! ...I am being quiet. ...Can you hear it?", "I have only ONE question. Are you going to eat that?", "Then I will hiss EVERY day."][i])
			g.hush()
			for q: Array in [["Regular Steve", 46.0, 13.0], ["Dot", 48.8, 12.9], ["Brad", 45.2, 9.9]]:
				if g.place.folk.has(q[0]): g.walk(g.place.folk[q[0]], Vector3(q[1], 0, q[2]), 3.0)
			await g.wait(2.2)
			await say("Regular Steve", "IS THIS WHERE THE LUNCH IS BETTER.")
			await say("Dot", "Budge up.")
			await say("Brad", "The other table's wobbly. That's the only reason.")
			await say("Norb", "...They're all at MY table.")
			await say("Norb", "Hey, kid. I saved you a seat.")
			await say("Zib", "Who are you talking to?")
			await say("Norb", "Nobody. Pass the ranch.")
			await say("The PA", "GYM. FIVE MINUTES. PLUNKETT, THAT'S A REAL PAIR OF SHORTS, THEY WON'T BITE.")
			g.hush()
			g.loose()
			s.done("n_sat")}},

	{"id": "n_gym", "no_cases": true, "place": "school", "back": "tables", "goal": "Go to gym", "sub": "The big double doors. He's gone sixteen years without this. He could go SEVENTEEN.", "at": "@Mr. Moss, coach", "need": ["n_ball"],
		"cast": folk,
		"on": {"@Mr. Moss, coach": func() -> void:
			g.lock()
			await say("Norb", "...Lunch.")
			await say("Mr. Moss", "Coach.")
			await say("Norb", "You've got a WHISTLE now.")
			await say("Mr. Moss", "Dodgeball. You don't have to win, Plunkett. You've just got to still be in the room when the bell rings.")
			await say("Norb", "I've never been in the room when the bell RANG.")
			await say("Mr. Moss", "I know. I've got the notes.")
			await say("Norb", "What notes?")
			Sound.play("ring")
			g.hush()
			var n := await g.play(Dodge.new())
			await say("Mr. Moss", "That's the bell.")
			await say("Norb", "Is it over? Am I dead? Is my HAT all right?")
			await say("Mr. Moss", "You're standing up." if n > 0.5 else "You're lying down. But you're lying down in the ROOM.")
			await say("Norb", "...I did gym.")
			await say("Zib", "You did GYM! I also did gym! I was hit nine times! I LOVE it!")
			await say("Brad", "Nice arm, bro. For, like, a coat with a man in it.")
			await say("Mr. Moss", "One credit. Come and see the principal. He'll sign it off.")
			g.hush()
			g.loose()
			s.done("n_ball")}},

	{"id": "n_voice", "no_cases": true, "place": "school", "back": "gym", "goal": "See the principal", "sub": "Far end of the hall. Nobody's ever SEEN the principal. They've only ever heard him.", "need": ["n_hats", "n_told"],
		"at": func() -> String: return "n_caps" if not G.did("n_hats") else "@Mr. Moss, principal",
		"goals": [["n_hats", "Look around the office", "There are hats on the wall. Hats are his SUBJECT."], ["n_told", "Talk to the principal", "Politely. He's got a stamp."]],
		"cast": folk,
		"on": {"n_caps": func() -> void:
			g.lock()
			await say("Norb", "Teacher. Coach. Lunch. Science. Principal. Five hats. Five JOBS.")
			await say("Norb", "Seven and an eighth. Seven and an eighth. Seven and an EIGHTH.")
			await say("Norb", "They've all got the same HEAD.")
			await say("Norb", "And there's a letter, pinned up behind them. \"DEAR MR. MOSS. PUDDING FALLS HIGH SCHOOL IS NOW CLOSED. PLEASE LEAVE YOUR KEYS.\"")
			await say("Norb", "It's from ELEVEN YEARS AGO.")
			g.hush()
			g.loose()
			s.done("n_hats"),
		"@Mr. Moss, principal": func() -> void:
			if not G.did("n_hats"):
				g.bark("He's busy. He's stamping something. I'll have a look around first.")
				return
			g.lock()
			await say("Norb", "I know, Mr. Moss.")
			await say("Mr. Moss", "Principal Moss, at this hour.")
			await say("Norb", "There's no principal. There's no coach. There isn't even a SCHOOL.")
			s.right = 2
			var i := await g.ask(["\"You're a GHOST!\"", "\"You're from the BUREAU!\"", "\"You're the JANITOR!\""])
			s.right = -1
			await say("Mr. Moss", ["No, no. I'd have saved on lunches.", "They did send a man. I gave him a D.", "Twenty two years. Yes."][i])
			await say("Mr. Moss", "They closed it over a summer. I came in to do the floors, and there was nobody to do them for.")
			await say("Mr. Moss", "Then somebody knocked. Wanted to finish her math. And I thought, well. I've HEARD all the lessons. I've been mopping behind them since 1996.")
			await say("Norb", "Eleven years. On your OWN?")
			await say("Mr. Moss", "Sixty three graduates. You'd make sixty four.")
			await say("Norb", "Who pays you?")
			await say("Mr. Moss", "Folks leave casseroles.")
			await say("Norb", "Does the town know?")
			await say("Mr. Moss", "Who do you think does the heating, son? Your mother's had the boiler going since Christmas.")
			await say("Norb", "...It's not even a REAL diploma.")
			await say("Mr. Moss", "It's got a stamp. I carved it myself. It says you showed up.")
			await say("Norb", "...")
			await say("Norb", "I'll take it.")
			await say("Mr. Moss", "Gym. Ten minutes. Wear something nice. ...Well. Wear the coat.")
			g.hush()
			g.loose()
			s.done("n_told")}},

	{"id": "n_grad", "no_cases": true, "place": "school", "spot": "gym", "title": ["10 PM, SHARP", "Graduation"], "goal": "Go up and get it", "sub": "There are a lot of people here. They're all looking THIS way.", "at": "@Mr. Moss, everything", "need": ["n_done"],
		"cast": folk,
		"run": func() -> void:
			folk()
			g.lock()
			g.ui.fade(0.0, 1.0)
			await g.wait(0.6)
			await say("Norb", "That's EVERYBODY. Who told everybody?")
			await say("Mom", "NORBERT! STAND UP STRAIGHT! I'VE GOT THE CAMERA!")
			await say("Norb", "...Never mind.")
			g.hush()
			g.loose(),
		"on": {"@Mr. Moss, everything": func() -> void:
			g.lock()
			g.norb.position = Vector3(15.0, 0.5, 29.0)
			g.norb.turn(0.0, true)
			g.cam(Vector3(15.0, 0, 31.6), 9.5)
			await g.wait(0.8)
			await say("Mr. Moss", "Class of 2002. Norbert Plunkett. One credit. Gym.")
			await say("Mr. Moss", "He'd like to say a few words. I've asked him to keep it under an hour.")
			var i := await g.ask(["\"I'd like to thank me.\"", "\"The truth is in THIS ROOM.\"", "\"...I didn't prepare anything.\""])
			await say("Norb", ["I'd like to thank me. I did most of it. In the LAST FOUR HOURS.", "The truth's in this room! It's in ALL of us! It's mostly in ME!", "I didn't prepare anything. I've been saying that for sixteen years."][i])
			await say("Norb", "I used to have my lunch in the boiler room. I thought it was because nobody wanted me at the table.")
			await say("Norb", "It turns out, nobody knew where I WAS.")
			await say("Norb", "So. If anybody's in a boiler room. Come out. There's tenders.")
			g.hush()
			await g.wait(0.6)
			await say("Gus", "...That was good. Short.")
			await say("Mr. Moss", "Turn your tassel, son.")
			await say("Norb", "It's a HAT. You don't TURN a hat. You TIP it.")
			g.hush()
			Sound.play("win")
			g.stage.flash(0.5) if g.stage.has_method("flash") else null
			await g.wait(1.2)
			await say("Mom", "That's the best one I've ever taken. I had my eyes shut.")
			g.hush()
			await g.ui.fade(1.0, 0.8)
			g.cam_back()
			G.flags["diploma"] = true
			g.loose()
			s.done("n_done")},
		"after": func() -> void:
			G.flags["after_in"] = true
			G.place = "pudding"
			G.follow = "diploma"
			G.step = s.index("after") - 1}
	]


# ================================================================ games

static func play(w: String) -> Mini:
	match w:
		"exam": return Exam.new()
		"combo": return Combo.new()
	return Dodge.new()


class Exam extends Mini:
	## Everything has a right answer. These aren't them.
	const ASK := [
		["What is the capital of Ohio?", [["O", "Technically true. I hate it."], ["Mom's house", "I'll allow it."], ["That's what they WANT you to think", "Who? WHO, Plunkett?"]]],
		["A train leaves at 4:00. Another leaves at 5:00. When do they meet?", [["They're the same train", "...I've checked. You're right."], ["Who's DRIVING?", "Good question. Nobody asked it."], ["When they're ready", "Lovely. Wrong. But lovely."]]],
		["What do birds eat?", [["Batteries", "See me."], ["Seeds (as COVER)", "See me again."], ["Whatever they're told", "I've moved your desk away from the window."]]],
		["Use \"however\" in a sentence.", [["However.", "It IS a sentence. Darn."], ["It's not a fedora, however", "However what?"], ["However did you find me?", "Your coat was in the hall."]]],
		["What is mitochondria?", [["The powerhouse of the cell", "Everybody gets this one. NOBODY knows why."], ["A village near Cleveland", "Nice people. Bad roads."], ["I'd have to ask my mother", "She said \"the powerhouse of the cell\"."]]],
		["Draw a circle. Label it.", [["The Earth", "Round. Good. We've had trouble with that one."], ["A tender, from the front", "I can see the crumbs. Bravo."], ["DON'T", "I got to the end of the quiz, and I'd run out of PENCIL."]]]]
	var at_ := 0
	var pick := 0
	var mark := ""
	var wait := 0.0

	func matters() -> int: return 1

	func auto() -> void:
		if wait <= 0.0: choose(randi() % 3)

	func step(dt: float) -> void:
		if wait > 0.0:
			wait -= dt
			if wait <= 0.0:
				if at_ >= ASK.size() - 1:
					wait = 99.0
					end(1.0)
				else:
					at_ += 1
					pick = 0
					mark = ""

	func choose(i: int) -> void:
		pick = i
		mark = ASK[at_][1][i][1]
		wait = 0.3 if robot else 2.4
		Sound.play("key")

	func row(i: int) -> Rect2:
		return Rect2(area.position + Vector2(150 - aside(), 190 + i * 62), Vector2(600, 54))

	## Clear of what it says about the way out, when that's bigger.
	func aside() -> float: return 90.0 if Settings.large else 0.0

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		var used := true
		if wait > 0.0:
			if Mini.pressed(e): wait = minf(wait, 0.01)
			else: used = false
		elif e.is_action_pressed("g_up"): pick = maxi(0, pick - 1)
		elif e.is_action_pressed("g_down"): pick = mini(2, pick + 1)
		elif e.is_action_pressed("g_use"): choose(pick)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 3:
				if row(i).has_point(mouse_at(e)): choose(i); break
		else: used = false
		if used: get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow(640)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.62))
		var p := Rect2(area.position + Vector2(90 - aside(), -30), Vector2(700, 600))
		draw_rect(Rect2(p.position + Vector2(8, 8), p.size), Color(0, 0, 0, 0.4))
		draw_rect(p, Color("f6f2e2"))
		for i in 17: draw_line(p.position + Vector2(0, 70 + i * 31), p.position + Vector2(p.size.x, 70 + i * 31), Color("b8d0e8"), 1)
		draw_line(p.position + Vector2(44, 0), p.position + Vector2(44, p.size.y), Color("e8a0a0"), 2)
		text(p.position + Vector2(60, 50), "Name:  Norbert (they know)", 28, Color("2a3a7a"), Kit.hand)
		text(p.position + Vector2(560, 50), "%d of %d" % [at_ + 1, ASK.size()], 24, Color("5a5a5a"), Kit.hand)
		draw_multiline_string(Kit.bold, p.position + Vector2(60, 120), ASK[at_][0], HORIZONTAL_ALIGNMENT_LEFT, 600, 30, 2, Color("22222a"))
		for i in 3:
			var r := row(i)
			if i == pick: draw_rect(r, Color(1, 0.85, 0.2, 0.35))
			draw_arc(r.position + Vector2(24, 27), 12, 0, TAU, 20, Color("22222a"), 2)
			if i == pick and mark != "": draw_line(r.position + Vector2(14, 25), r.position + Vector2(23, 37), Color("2a3a7a"), 4); draw_line(r.position + Vector2(23, 37), r.position + Vector2(42, 8), Color("2a3a7a"), 4)
			text(r.position + Vector2(50, 37), ASK[at_][1][i][0], 28, Color("2a3a7a"), Kit.hand)
		if mark != "":
			draw_set_transform(p.position + Vector2(70, 490), -0.05)
			draw_multiline_string(Kit.hand, Vector2.ZERO, mark, HORIZONTAL_ALIGNMENT_LEFT, 580, 34, 2, Color("c82a2a"))
			draw_set_transform(Vector2.ZERO)


class Combo extends Mini:
	## A locker he never wrote the number down for. Turn it, and listen: it's loudest where it's right.
	var want: Array = []
	var got := 0
	var at_ := 0.0
	var spin := 0.0
	var ticked := 0
	var said := ""
	var said_t := 0.0

	func matters() -> int: return 1

	func begin() -> void:
		for i in 3: want.append((8 + randi() % 28) if i == 0 else (int(want[i - 1]) + 9 + randi() % 20) % 40)

	func off() -> float: # how far from the right number
		var d := fposmod(at_ - float(want[mini(got, 2)]) + 20.0, 40.0) - 20.0
		return absf(d)

	func near_() -> float: # how close counts
		return 1.3 * Settings.by(1.5, 1.0)

	func auto() -> void:
		at_ = want[mini(got, 2)]
		press()

	func press() -> void:
		if ended: return
		if off() < near_():
			said = ["Clunk. That's ONE.", "Clunk. I've still GOT it.", "It's OPEN."][got]
			got += 1
			Sound.play("good")
			if got == 3: end(1.0, 1.2)
		else:
			said = Fresh.of(["That's not it. It SCOFFED.", "No. Listen. LISTEN.", "Wrong. It's laughing at the coat."])
			Sound.play("bad", -6.0)
		said_t = 2.0

	func step(dt: float) -> void:
		said_t -= dt
		if ended or t < 0.5: return
		var w := Input.get_axis("g_left", "g_right")
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): pass
		spin = move_toward(spin, w * 13.0, dt * 40.0)
		if absf(w) < 0.1 and absf(spin) < 1.0: spin = 0.0
		at_ = fposmod(at_ + spin * dt * (0.45 if off() < 3.0 else 1.0), 40.0)
		if int(at_) != ticked:
			ticked = int(at_)
			Sound.play("tick", lerpf(0.0, -22.0, clampf(off() / 7.0, 0.0, 1.0)), 0.7 if off() < near_() else 1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		if e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			at_ = fposmod(at_ + (1.0 if e.button_index == MOUSE_BUTTON_WHEEL_UP else -1.0), 40.0)
			get_viewport().set_input_as_handled()
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			press()

	func _draw() -> void:
		frame("LOCKER 88", "Left and right turn it. %s, when it's LOUDEST." % Controls.key("use"))
		var c := area.position + Vector2(300, 290)
		draw_circle(c, 176, Color("26282c")); draw_circle(c, 166, Color("121416"))
		for i in 40:
			var a := -PI / 2 + (i - at_) * TAU / 40.0
			var long := i % 5 == 0
			draw_line(c + Vector2(cos(a), sin(a)) * (138 if long else 148), c + Vector2(cos(a), sin(a)) * 162, Color.WHITE, 3 if long else 1.5)
			if long: middle(c + Vector2(cos(a), sin(a)) * 116 + Vector2(0, 8), str(i), 24, Color.WHITE, Kit.bold)
		draw_circle(c, 62, Color("b8bcc0")); draw_circle(c, 54, Color("8a9096"))
		for i in 12: draw_line(c + Vector2.from_angle(i * TAU / 12 - at_ * TAU / 40.0) * 40, c + Vector2.from_angle(i * TAU / 12 - at_ * TAU / 40.0) * 54, Color("5a6066"), 3)
		draw_colored_polygon([c + Vector2(-10, -196), c + Vector2(10, -196), c + Vector2(0, -172)], Color("e02a2a"))
		var x := area.position.x + 540
		text(Vector2(x, area.position.y + 120), "HIS EAR", 24, UI.DIM)
		var loud := 1.0 - clampf(off() / 7.0, 0.0, 1.0)
		for i in 12: draw_rect(Rect2(x + i * 23, area.position.y + 138, 18, 44), Color("33383c") if i >= loud * 12.0 else (UI.GREEN if i < 9 else UI.AMBER))
		for i in 3:
			var r := Rect2(x + i * 90, area.position.y + 230, 76, 84)
			draw_rect(r, Color("1b1e20")); draw_rect(r, UI.GREEN if i < got else (UI.AMBER if i == got else UI.DIM), false, 2)
			middle(r.get_center() + Vector2(0, 14), str(want[i]) if i < got else "?", 42, UI.GREEN if i < got else UI.DIM, Kit.bold)
		if said_t > 0.0: text(Vector2(x, area.position.y + 370), said, 24, UI.TEXT, Kit.bold)


class Dodge extends Mini:
	## He doesn't have to win. He just has to be in the room when the bell rings.
	var me := Vector2(200, 300)
	var zib := Vector2(120, 180)
	var foes := [["Brad", Vector2(690, 150), 1.0, true], ["Steve", Vector2(760, 290), 1.8, true], ["Dot", Vector2(690, 420), 2.6, true]] # who, where, when they throw next, still in
	var balls: Array = [] # [where, which way, whose, lift]
	var clock := 34.0
	var hits := 0
	var held := false
	var reach := 0.0 # hands up, to catch
	var hurt := 0.0
	var said := "Hands up to catch. Or run. RUN's good."
	var said_t := 4.0
	const LOST := ["That's a SANDAL. I was USING that.", "My GLASSES! Everything's a SMUDGE!", "NOT THE HAT!"]
	const BOX := Rect2(20, 60, 840, 420)

	func matters() -> int: return 2

	func auto() -> void:
		clock = 0.0

	func speak(w: String) -> void:
		said = w
		said_t = 2.4

	func step(dt: float) -> void:
		said_t -= dt
		hurt = maxf(0.0, hurt - dt)
		reach = maxf(0.0, reach - dt)
		if ended or t < 0.8: return
		clock -= dt
		if clock <= 0.0:
			Sound.play("ring")
			end(1.0 if hits < 3 else 0.4, 1.4)
			return
		var way := Input.get_vector("g_left", "g_right", "g_up", "g_down")
		me += way * dt * (250.0 if hits < 1 else 215.0)
		me = me.clamp(Vector2(60, 110), Vector2(410, 450))
		zib = zib.lerp(Vector2(200 + sin(t * 2.3) * 150, 280 + sin(t * 3.1) * 150), dt * 2.0)
		for f: Array in foes:
			if not f[3]: continue
			f[1].y += sin(t * 1.4 + f[1].x) * 40.0 * dt
			f[2] -= dt
			if f[2] <= 0.0:
				f[2] = randf_range(1.3, 2.5) * Settings.by(1.3, 1.0) * (0.75 if clock < 12 else 1.0)
				var to: Vector2 = me if randf() < 0.72 else zib
				balls.append([f[1], (to - f[1]).normalized() * randf_range(330, 430) * Settings.by(0.8, 1.0) * (0.8 if f[0] == "Dot" else 1.0), f[0], 0.0])
				Sound.play("whoosh", -14.0)
		for b: Array in balls.duplicate():
			b[0] += b[1] * dt
			b[3] += dt
			if b[2] == "Norb":
				for f: Array in foes:
					if f[3] and f[1].distance_to(b[0]) < 36:
						f[3] = false
						balls.erase(b)
						Sound.play("good")
						speak({"Brad": "Brad's OUT! It hit him in the BRAND!", "Steve": "Steve's out. He's thanking the ball.", "Dot": "Sorry, Dot! SORRY! ...Dot's OUT!"}[f[0]])
						break
			elif b[0].distance_to(me) < 58 and reach > 0.0 and not held:
				balls.erase(b)
				held = true
				Sound.play("win", -8.0)
				speak("I CAUGHT it! What do I DO with it? THROW it?")
			elif b[0].distance_to(me) < 27 and hurt <= 0.0:
				balls.erase(b)
				Sound.play("bad")
				hurt = 1.3
				if hits < 3:
					speak(LOST[hits])
					hits += 1
				else: speak(Fresh.of(["OW.", "OW! Same PLACE!", "I'm telling my MOTHER!"]))
			elif b[0].distance_to(zib) < 26 and hurt <= 1.1:
				balls.erase(b)
				Sound.play("chitter", -8.0)
				speak(Fresh.of(["ZIB: AGAIN!", "ZIB: IT TOUCHED ME! I AM PART OF IT!", "ZIB: SPORTS!"]))
			elif not BOX.grow(30).has_point(b[0]): balls.erase(b)
		if foes.all(func(f: Array) -> bool: return not f[3]): # nobody left. They come back. It's gym
			for f: Array in foes: f[3] = true; f[2] = randf_range(1.0, 2.6)
			speak("I got them ALL! ...They're coming BACK?!")

	func press() -> void:
		if held:
			held = false
			var best: Array = foes[0]
			for f: Array in foes:
				if f[3] and (not best[3] or absf(f[1].y - me.y) < absf(best[1].y - me.y)): best = f
			balls.append([me + Vector2(20, -10), (best[1] - me).normalized() * 520.0, "Norb", 0.0])
			Sound.play("whoosh", -6.0)
		elif reach <= -0.0: reach = 0.34

	func _input(e: InputEvent) -> void:
		if not ended and t > 0.8 and Mini.pressed(e):
			get_viewport().set_input_as_handled()
			press()

	func man(at: Vector2, top: Color, skin: Color, hair: Color, up: bool) -> void:
		Net.Pic._oval(self, at + Vector2(0, 30), Vector2(20, 6), Color(0, 0, 0, 0.3))
		draw_rect(Rect2(at + Vector2(-10, 14), Vector2(7, 16)), Color("2a2a34")); draw_rect(Rect2(at + Vector2(3, 14), Vector2(7, 16)), Color("2a2a34"))
		draw_rect(Rect2(at + Vector2(-13, -10), Vector2(26, 26)), top)
		for s: float in [-1.0, 1.0]: draw_line(at + Vector2(s * 13, -6), at + Vector2(s * 20, -26 if up else 8), top, 7)
		draw_circle(at + Vector2(0, -20), 11, skin); draw_arc(at + Vector2(0, -22), 9, PI, TAU, 10, hair, 5)

	func _draw() -> void:
		frame("DODGEBALL", "Move. %s: hands up to catch it, then again to throw it back. Last until the bell." % Controls.key("use"))
		var o_ := area.position
		draw_rect(Rect2(o_ + BOX.position, BOX.size), Color("c8924a"))
		for i in 21: draw_line(o_ + Vector2(20 + i * 42, 60), o_ + Vector2(20 + i * 42, 480), Color("b87e3a"), 1)
		draw_rect(Rect2(o_ + BOX.position + Vector2(10, 10), BOX.size - Vector2(20, 20)), Color("f0e8d8"), false, 3)
		draw_line(o_ + Vector2(440, 70), o_ + Vector2(440, 470), Color("d03a2a"), 5); draw_arc(o_ + Vector2(440, 270), 54, 0, TAU, 32, Color("d03a2a"), 4)
		draw_set_transform(o_)
		for f: Array in foes:
			if not f[3]: continue
			var c: Array = {"Brad": ["f4f4f4", "f0c8a0", "f0d050"], "Steve": ["c8b48a", "e8c8a8", "4a3a2a"], "Dot": ["d85a8a", "e8b890", "8a8a92"]}[f[0]]
			man(f[1], Color(c[0]), Color(c[1]), Color(c[2]), f[2] < 0.4)
		man(zib, Color("8a5ad8"), Color("8ad8a0"), Color("8ad8a0"), true)
		if fmod(hurt, 0.2) < 0.12:
			man(me, Color("1c1a22"), Color("e8c0a0"), Color("6a4a32"), reach > 0.0 or held)
			if hits < 3: Net.Pic.hat(self, me + Vector2(0, -27), 0.34, "trilby", Color("2c2a32"))
			if hits < 2:
				for q: float in [-4.5, 4.5]: draw_arc(me + Vector2(q, -19), 4, 0, TAU, 10, Color.BLACK, 1.6)
		if held: draw_circle(me + Vector2(0, -44), 12, Color("c8322a"))
		if reach > 0.0: draw_arc(me + Vector2(0, -10), 50, 0, TAU, 28, Color(0.5, 1, 0.8, 0.6), 3)
		for b: Array in balls:
			Net.Pic._oval(self, b[0] + Vector2(0, 26), Vector2(11, 4), Color(0, 0, 0, 0.3))
			draw_circle(b[0], 12, Color("c8322a")); draw_arc(b[0], 8, b[3] * 9, b[3] * 9 + 1.6, 6, Color("f0a090"), 2)
		draw_set_transform(Vector2.ZERO)
		if hits >= 2: draw_rect(Rect2(o_ + BOX.position, BOX.size), Color(0.8, 0.8, 0.9, 0.16)) # no glasses
		if said_t > 0.0: middle(o_ + Vector2(440, 100), said, 25, Color("2a1a10"), Kit.bold)
		text(o_ + Vector2(660, 40), "BELL IN %d" % ceili(maxf(0.0, clock)), 26, UI.AMBER if clock > 8 else UI.GREEN, Kit.bold)

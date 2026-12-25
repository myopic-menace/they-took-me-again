class_name Mayor
extends RefCounted
## SPOILERS. Norb For Mayor: what happens when somebody leans on the mayor. It runs from the case "The Mayor Fell Over" (cases.gd), and goes back to the town square.
## Steps work as in story.gd.

const SLOGANS := ["ASK QUESTIONS.\nTIP HATS.", "HE'S ALREADY\nLOOKED INTO IT.", "LESS SUN.\nMORE TENDERS."]
const KID := "Some Kid, manager" # there's another one of him, who only follows people about
const YARDS := [[27.0, 36.6], [62.4, 36.6], [49.0, 44.2], [106.0, 36.6]]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


## The square while the mayor's on his back, and for ever after with somebody new in the job.
static func square(p: Place) -> void:
	var over: bool = G.did("m_over")
	var old: Node3D = p.things.mayor.node
	old.rotation_degrees.x = -84.0 if G.did("m_down") and not over else 0.0
	old.position.y = 0.12 if G.did("m_down") and not over else 0.0
	old.visible = not over
	if over and not p.has_meta("goosed"):
		p.set_meta("goosed", true)
		p.set_meta("goose", p.put("goosemayor", 98.6, 32.0, 330, {}, {"free": true}))
		p.things.mayor.name = "The mayor"
		p.things.mayor.look = "The mayor. He's got a sash. He's got a STARE. He's never once said \"no comment\"."


## The sign by the pond, once he's been at it with a marker.
static func sign_(p: Place) -> void:
	if not G.did("case_goose") or p.has_meta("onegoose"): return
	p.set_meta("onegoose", true)
	(p.things.duckpond.node as Node3D).visible = false
	p.put("sign", 33.0, 44.8, 0, {"t": "DUCK POND\nNO DUCKS\nONE GOOSE", "w": 1.7, "h": 1.0, "y": 0.75, "px": 0.26}, {"free": true})
	p.things.duckpond.look = "\"NO DUCKS. ONE GOOSE.\" It's the most accurate sign in town."


func folk() -> void:
	var p := g.place
	if G.place == "pudding":
		square(p)
		p.person("Sheriff Buckley", 95.0, 34.6, 40)
		p.person("Some Kid", 88.0, 43.6, 0, "stand", KID)
		for i in YARDS.size():
			var id := "yard%d" % i
			if not p.things.has(id):
				var q: Array = YARDS[i]
				p.put("yardsign", q[0], q[1], 0, {}, Places.u(id, "A good spot", "", {"free": true, "reach": 1.7}))
				if i == 2: p.put("yardsign", q[0] + 1.5, q[1], 8, {"t": "BRAD:\nPROBABLY\nNOTHING", "c": "e8e8ee", "tc": "c83a32"}, {"free": true})
				if i == 3: p.put("yardsign", q[0] + 1.5, q[1], -6, {"goose": 1, "c": "f4f0e4"}, {"free": true})
			if G.did("m_p%d" % i): _plant(i)
		if G.did("m_debated"):
			p.person("Ms. Quill", 96.5, 35.0, 0)
			for q: Array in [["Brad", 93.6, 36.0, 60], ["Mom", 99.6, 35.4, 320], ["Wanda", 101.0, 36.4, 300], ["Gus", 92.2, 34.0, 80]]:
				p.person(q[0], q[1], q[2], q[3])
			p.person("Some Kid", 98.0, 36.8, 330, "stand", KID)
			if not p.has_meta("ballot"):
				p.set_meta("ballot", true)
				var box := p.put("ballotbox", 95.4, 35.4, 0, {}, {"free": true})
				p.set_meta("ballotbox", box)
	elif G.place == "fair":
		p.person("Some Kid", 29.8, 43.2, 300, "stand", KID)
		if G.did("m_shook") and not G.did("m_refused"):
			p.person("Agent Taupe", 59.0, 17.4, 90)
		if G.did("m_forgiven"):
			p.person("Lonesome Lou", 56.8, 43.0, 60)
			p.person("Brad", 62.8, 42.2, 330)
			for q: Array in [["Mom", 57.4], ["Wanda", 58.8], ["Gus", 60.2], ["Dot", 61.6], ["Mrs. Hendershot", 63.0], ["Sheriff Buckley", 64.4]]:
				p.person(q[0], q[1], 45.0, 180)
			if not p.has_meta("rival"):
				p.set_meta("rival", true)
				p.set_meta("rivalgoose", p.put("goosemayor", 64.6, 42.0, 0, {"podium": 1}, {"free": true}))


## Puts the sign up, with whatever it is he decided to stand for.
func _plant(i: int) -> void:
	var p := g.place
	if p.has_meta("planted%d" % i):
		return
	p.set_meta("planted%d" % i, true)
	p.things["yard%d" % i].node.visible = false
	p.put("yardsign", YARDS[i][0], YARDS[i][1], 0, {"t": "NORB\n" + SLOGANS[int(G.looked.get("slogan", 0))], "c": "2a4a3a", "tc": "8affc8"}, {"free": true})


## Afterwards: takes all of it down again, apart from the goose.
static func tidy() -> void:
	for k: String in ["pudding", "fair"]:
		if Game.me.places.has(k):
			var p: Place = Game.me.places[k]
			for n in ["ballotbox", "rivalgoose"]:
				if p.has_meta(n): (p.get_meta(n) as Node3D).visible = false


func _yard(i: int) -> void:
	var f := "m_p%d" % i
	if G.did(f):
		g.bark("It's up. It's level. It's the best looking sign in the COUNTY.")
		return
	G.flags[f] = true
	Sound.play("bonk")
	_plant(i)
	match i:
		0: await g.talk([["Mrs. Hendershot", "Norbert. What's that on my verge?"], ["Norb", "It's DEMOCRACY, Mrs. Hendershot."], ["Mrs. Hendershot", "It's crooked. I'm writing that down. \"Democracy is crooked.\""]])
		1: await g.talk([["Ms. Quill", "I've corrected your sign, Mr. Plunkett."], ["Norb", "There wasn't anything WRONG with it."], ["Ms. Quill", "It was missing a period. Now it means it."]])
		2: await g.talk([["Norb", "\"BRAD. PROBABLY NOTHING.\" That's his SLOGAN? That's not a slogan. That's a DIAGNOSIS."]])
		3: await g.talk([["Norb", "And who's THIS? There's no name. There's no slogan. It's just a picture of a goose."], ["Norb", "...It's very good."]])
	s.done(f)


func _spot() -> String:
	for i in 4:
		if not G.did("m_p%d" % i): return "pudding:yard%d" % i
	return ""


func steps() -> Array:
	return [
	{"id": "m_fall", "no_cases": true, "place": "pudding", "spot": "square", "hour": 11.0, "title": ["THE MAYOR IS DOWN", "Norb For Mayor"], "goal": "Get a campaign manager", "sub": "Somebody who asks a lot of questions. Somebody cheap. There's a kid, down on the corner.", "at": "@Some Kid, manager", "need": ["m_kid"],
		"cast": folk,
		"run": func() -> void:
			G.flags["m_down"] = true
			folk()
			g.lock()
			g.ui.fade(0.0, 1.0)
			await g.wait(0.6)
			await say("Norb", "I barely LEANED on him.")
			await say("Sheriff Buckley", "Norbert.")
			await say("Norb", "There was a pulse! I felt CORRUGATION!")
			await say("Sheriff Buckley", "Town ordinance number nine. Whoever knocks over the mayor...")
			await say("Norb", "Goes to PRISON?")
			await say("Sheriff Buckley", "Runs for mayor.")
			await say("Norb", "...")
			await say("Norb", "Could I have prison?")
			await say("Sheriff Buckley", "Vote's tomorrow, son. You'll need a slogan, a handshake, and somebody who can count.")
			g.hush()
			g.loose(),
		"on": {"@Some Kid, manager": func() -> void:
			g.lock()
			await say("Norb", "You. Kid. You ask a lot of questions.")
			await say("Some Kid", "Why?")
			await say("Norb", "EXACTLY. I need a campaign manager. I'm running for mayor.")
			await say("Some Kid", "WHY?")
			await say("Norb", "Because I knocked him over.")
			await say("Some Kid", "...That's the best reason anybody's ever had.")
			await say("Some Kid", "What's your slogan?")
			var i := await g.ask(["\"Ask questions. Tip hats.\"", "\"He's already looked into it.\"", "\"Less sun. More tenders.\""])
			G.looked["slogan"] = i
			await say("Some Kid", ["It's got manners. Old people are going to cry.", "It sounds like a threat. I love it.", "You could put that on a HAT."][i])
			await say("Some Kid", "I charge two tenders an hour. Here's four signs and a hammer.")
			await say("Norb", "Who gave you a HAMMER?")
			await say("Some Kid", "Why?")
			g.hush()
			g.loose()
			s.done("m_kid")}},

	{"id": "m_signs", "no_cases": true, "place": "pudding", "back": "square", "goal": "Put up four signs", "sub": "Along Maple Street. Everybody else already has.", "at": _spot, "need": ["m_p0", "m_p1", "m_p2", "m_p3"],
		"cast": folk,
		"on": {"yard0": _yard.bind(0), "yard1": _yard.bind(1), "yard2": _yard.bind(2), "yard3": _yard.bind(3)}},

	{"id": "m_hands", "no_cases": true, "place": "fair", "back": "bus", "goal": "Shake every hand in town", "sub": "They're all at the fair. The Number 9. Ask Chuck to form a line.", "at": "fair:@Chuck", "need": ["m_shook"],
		"cast": folk,
		"on": {"@Chuck": func() -> void:
			await g.talk([["Chuck", "LADIES AND GENTLEMEN, THE CANDIDATE! FORM A LINE! HE'S HAD HIS SHOTS!"], ["Norb", "How many hands IS that?"], ["Some Kid", "All of them."]])
			await g.play(Fair.Hands.new())
			await g.talk([["Norb", "I've touched forty people. FORTY. I've got other people all OVER me."], ["Some Kid", "You're up nine points."], ["Norb", "Because of my POLICIES?"], ["Some Kid", "Because of the noise you make."],
				["Some Kid", "There's a man over by the wheel. He says he's nobody. He's very beige."]])
			s.done("m_shook")}},

	{"id": "m_wheel", "no_cases": true, "place": "fair", "back": "midway", "goal": "Meet the man by the big wheel", "sub": "He's not hiding. He's just hard to look at.", "at": "fair:@Agent Taupe", "need": ["m_refused"],
		"cast": folk,
		"on": {"@Agent Taupe": func() -> void:
			g.lock()
			await say("Agent Taupe", "Mr. Plunkett. Shall we go around?")
			await g.ui.fade(1.0, 0.4)
			g.norb.visible = false
			if g.place.folk.has("Agent Taupe"): g.place.folk["Agent Taupe"].visible = false
			var wheel: Props11.Ride = g.place.find_children("*", "", false, false).filter(func(n: Node) -> bool: return n is Props11.Ride and n.kind == "wheel")[0]
			g.cam(wheel.board(["Norb", "Agent Taupe"], 3), 4.6)
			Sound.play("whoosh")
			s.score("noir")
			await g.ui.fade(0.0, 0.6)
			await say("Agent Taupe", "Nice evening. If you go in for those.")
			await say("Norb", "I KNEW it. I knew you'd come. What do you want?")
			await say("Agent Taupe", "Drop out of the race. And we'll give you one answer. Any question you like. The real one.")
			await say("Norb", "...ANY question?")
			var i := await g.ask(["\"Who built the MOON?\"", "\"Where do my left socks GO?\"", "\"What happens on TUESDAY?\""])
			await say("Agent Taupe", ["We kept the receipt. It's in the envelope.", "Oh, we've got a man on that. He's got nine thousand of them. It's in the envelope.", "...Not that one. We all signed a CARD."][i])
			G.looked["m_asked"] = i
			await say("Norb", "Eleven years. Eleven thousand posts. And it's in an ENVELOPE.")
			await say("Agent Taupe", "All you've got to do is go home. You like home.")
			await say("Norb", "...")
			await say("Norb", "I LOVE home.")
			await say("Norb", "But if it was worth knowing, you wouldn't need me to stop ASKING.")
			await say("Agent Taupe", "I thought you'd say that. So there are two envelopes. This one goes to the newspaper.")
			await say("Norb", "It's a photo. It's me. It's me with a...")
			await say("Norb", "...That's a NUGGET.")
			await say("Agent Taupe", "It's very well lit. Drop out, and nobody ever sees it. She'd never have to know.")
			await say("Norb", "Wanda reads that paper with her COFFEE.")
			i = await g.ask(["\"Then print it.\"", "\"...How big is the FIRST envelope?\"", "\"It was for a CASE.\""])
			await say("Agent Taupe", ["You're sure? It's the front page. There's an arrow.", "Letter size.", "They're always for a case, Mr. Plunkett."][i])
			await say("Norb", "I'd rather she saw it than never get to ASK. Print it. ...Can I see the arrow?")
			await say("Agent Taupe", "No. It'll be on her counter at six.")
			await say("Norb", "What time is it NOW? Stop the wheel. STOP THE WHEEL!")
			await say("Agent Taupe", "It doesn't stop.")
			await say("Norb", "...How long have you been ON here?")
			await say("Agent Taupe", "What month is it?")
			g.hush()
			await g.ui.fade(1.0, 0.5)
			wheel.empty(3)
			g.norb.visible = true
			g.place.drop("Agent Taupe")
			g.cam_back()
			await g.ui.fade(0.0, 0.5)
			g.loose()
			s.done("m_refused")}},

	{"id": "m_nugget", "no_cases": true, "place": "pudding", "back": "busstop", "goal": "Get to Wanda before the paper does", "sub": "The Greasy Comet. It comes out at six. She ought to hear it from ME.", "need": ["m_paper", "m_forgiven"],
		"at": "pudding:@Wanda",
		"goals": [["m_forgiven", "Get to Wanda before the paper does", "The Greasy Comet. It comes out at six. She ought to hear it from ME."]],
		"cast": folk,
		"on": {"newsbox": func() -> void:
			if not G.did("m_paper"):
				await g.talk([["Norb", "\"CANDIDATE PLUNKETT SEEN WITH NUGGET.\""], ["Norb", "There's a PHOTO. It's got my good side. It's got the NUGGET'S good side."], ["Norb", "It was ONE TIME. It was for a CASE. I was UNDERCOVER."],
					["Norb", "\"Local diner owner declined to comment. She just looked out the window.\""], ["Norb", "...Wanda."]])
				s.done("m_paper")
			else: g.bark("I can't look at it. It's so well LIT."),
		"@Wanda": func() -> void:
			g.lock()
			await say("Norb", "Wanda! Don't open the... there's a photo. It's me. I had a NUGGET. I wanted to tell you before the paper did.")
			await say("Wanda", "It comes at five, sugar. It says six on the box.")
			await say("Norb", "...Oh.")
			await say("Wanda", "You're out of breath. Did you RUN here?")
			await say("Norb", "They said they'd bury it, if I dropped out. They'd have given me one true answer, too. In an envelope.")
			if int(G.looked.get("m_asked", 0)) == 2:
				await say("Wanda", "And what'd you ask them?")
				await say("Norb", "What happens on Tuesday.")
				await say("Wanda", "...Did you? Well. I'm sure it's nothing, hon.")
			await say("Wanda", "Twenty years of tenders. And you let them print it.")
			await say("Norb", "I thought you'd rather be mad at me than not KNOW.")
			await say("Wanda", "...")
			await say("Wanda", "Was it crispy?")
			s.right = 2
			var i := await g.ask(["\"It was FINE.\"", "\"It was mostly BREADING.\"", "\"I thought about yours the whole time.\""])
			s.right = -1
			await say("Wanda", ["\"Fine.\" He says it was FINE, Desmond.", "They always are, hon. It's mostly coat.", "...Did you, sugar?"][i])
			await say("Norb", "I closed my EYES, Wanda. I pretended it was LONGER.")
			await say("Wanda", "...")
			await say("Wanda", "Sit down. You look thin.")
			await say("Norb", "I'm going to have that FRAMED.")
			await say("Some Kid", "Debate's in ten minutes. At the fair. Have you got any policies?")
			await say("Norb", "Is \"tenders\" a policy?")
			await say("Some Kid", "It's two. One for the front, one for the back.")
			await say("Wanda", "I'm closing early. I want to sit somewhere that Bradley can see me.")
			G.flags["m_paper"] = true
			g.hush()
			g.loose()
			s.done("m_forgiven")}},

	{"id": "m_debate", "no_cases": true, "place": "fair", "back": "stage", "goal": "Win the debate", "sub": "The big stage at the fair. Three candidates. One of them bites.", "at": "fair:fairpodium", "need": ["m_debated"],
		"cast": folk,
		"on": {"fairpodium": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.3)
			g.norb.position = Vector3(60.4, 0, 41.2)
			g.norb.turn(0.0, true)
			g.cam(Vector3(60.4, 0, 43.0), 10.5)
			await g.ui.fade(0.0, 0.4)
			await say("Lonesome Lou", "Evening, folks. Three candidates. One microphone. No biting. First question. What'll you do about the potholes?")
			await say("Brad", "There aren't any potholes, bro. That's just road that's lower.")
			await _honk()
			await say("Lonesome Lou", "Strong stuff, from the goose. Norb?")
			var i := await g.ask(["\"There are thirty four. I've got a MAP.\"", "\"They're not potholes. They're EXITS.\"", "\"Fill them with RANCH.\""])
			for l: Array in [[["Lonesome Lou", "Thirty four. You counted?"], ["Norb", "It's so I know where they ARE."], ["Dot", "He still finds them."]], [["Lonesome Lou", "Exits for who, son?"], ["Gus", "I been down one. It don't go anyplace."], ["Norb", "That's what they SAY, when they come back."]], [["Gus", "I can have a truck here by Thursday."], ["Lonesome Lou", "That's the first promise of the campaign with a DATE on it, folks."]]][i]:
				await say(l[0], l[1])
			await say("Lonesome Lou", "Second question. What would you change about this town?")
			await say("Brad", "Less mystery. More parking.")
			await _honk()
			await say("Lonesome Lou", "He's really connecting with people. Norb?")
			i = await g.ask(["\"Nothing. Don't tell anybody I said that.\"", "\"The SUN. Turn it DOWN.\"", "\"Every house gets a BASEMENT.\""])
			for l: Array in [[["Lonesome Lou", "You're on a microphone, Norb."], ["Mom", "WE HEARD, HON!"]], [["Goose", "Honk."], ["Lonesome Lou", "The goose would like to second that."], ["Norb", "...I didn't think we'd agree on ANYTHING."]], [["Mrs. Hendershot", "What would we do with them all, dear?"], ["Norb", "Nothing. That's what they're FOR. You'd just have somewhere to be, when it's loud."], ["Sheriff Buckley", "...I'd like one of those."]]][i]:
				if l[0] == "Goose": Sound.play("honk")
				await say(l[0], l[1])
			await say("Brad", "Can I just say something? This guy ate a NUGGET. It's in the paper. There's an arrow.")
			for n: String in ["Gus", "Dot", "Mrs. Hendershot"]:
				if g.place.folk.has(n): g.place.folk[n].pose = "panic"
			await say("Wanda", "HE TOLD ME HIMSELF, BRADLEY. SIT DOWN.")
			await say("Brad", "...There aren't any chairs, Wanda.")
			for n: String in ["Gus", "Dot", "Mrs. Hendershot"]:
				if g.place.folk.has(n): g.place.folk[n].pose = "stand"
			await say("Lonesome Lou", "Last one. Why should this town vote for you?")
			await say("Norb", "...")
			await say("Norb", "I don't know. I don't go outside much. You all WAVE at me, and I've got a file on why.")
			await say("Norb", "But I know there's thirty four potholes. Because I've fallen in all of them.")
			await say("Norb", "And every single time, somebody came out of their house, and asked me if I was okay.")
			await say("Norb", "I thought that was SUSPICIOUS.")
			await say("Norb", "...")
			await say("Norb", "I'd put up a sign. \"WATCH THE HOLE.\" That's it. That's my whole plan.")
			g.hush()
			await g.wait(1.2)
			Sound.play("cheer")
			for n: String in ["Mom", "Wanda", "Gus", "Dot", "Mrs. Hendershot", "Sheriff Buckley"]:
				if g.place.folk.has(n): g.place.folk[n].pose = "cheer"
			await say("Mom", "THAT'S MY BOY! HE'S SINGLE!")
			await say("Lonesome Lou", "Well, I'll be. ...And in closing, the goose.")
			await _honk()
			await _honk()
			g.stage.shake = 0.4
			await say("Lonesome Lou", "Good LORD.")
			await say("Norb", "...He's GOOD.")
			g.hush()
			g.cam_back()
			g.loose()
			s.done("m_debated")}},

	{"id": "m_count", "no_cases": true, "place": "pudding", "spot": "square", "hour": 19.4, "goal": "Hear the results", "sub": "Ms. Quill's got the ballot box. She's counted it twice. She enjoyed it.", "at": "@Ms. Quill", "need": ["m_counted"],
		"cast": folk,
		"on": {"@Ms. Quill": func() -> void:
			g.lock()
			await say("Ms. Quill", "The results. Brad: two votes.")
			await say("Brad", "TWO? Who's the other one?")
			await say("Ms. Quill", "Your mother, Bradley.")
			await say("Brad", "...Thanks, Mom.")
			await say("Ms. Quill", "Norbert Plunkett. Two hundred and six.")
			await say("Norb", "...WHO? Who voted for ME? I want NAMES. I want to THANK them. Suspiciously.")
			await say("Ms. Quill", "And the goose. Two hundred and six.")
			await say("Sheriff Buckley", "Well, that's a tie.")
			await say("Ms. Quill", "There's one more in the box. It's blank. It's got a thumbprint on it, in honey mustard.")
			await say("Norb", "I was still THINKING about it.")
			await say("Ms. Quill", "Then think out loud, Norbert. We've all got homes.")
			var i := await g.ask(["Vote for NORB", "Vote for THE GOOSE"])
			G.flags["m_self"] = i == 0
			if i == 0:
				await say("Ms. Quill", "Norbert Plunkett wins. By one.")
				Sound.play("cheer")
				await say("Norb", "I WON? I won. I'm the mayor. I'm the GOVERNMENT.")
				await say("Norb", "...Oh no. I'm THEM.")
				await say("Sheriff Buckley", "Here's the key to the office, Mr. Mayor. The door sticks.")
			else:
				await say("Ms. Quill", "The goose wins. By one.")
				Sound.play("cheer")
				await say("Norb", "He's never lied to me. He's never asked me how I AM. He's got my vote.")
				await say("Mom", "You came SECOND, honey! Out of THREE!")
				await say("Sheriff Buckley", "Somebody ought to show him the office, son. Loser gets the key. It's tradition. The door sticks.")
			g.hush()
			g.loose()
			s.done("m_counted")}},

	{"id": "m_office", "no_cases": true, "place": "office", "spot": "door", "hour": 20.5, "need": ["m_o1", "m_o2", "m_o3"],
		"goal": "Find out what they've been hiding", "sub": "The mayor's office. The ONE room in town I've never been in.",
		"at": func() -> String: return "office:oldmayors" if not G.did("m_o1") else ("office:holemap" if not G.did("m_o2") else "office:mayordesk"),
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await say("Norb", "This is it. The mayor's office. Forty years of secrets. I can SMELL them. They smell like carpet.")
			g.hush()
			g.loose(),
		"on": {"oldmayors": func() -> void:
			await g.talk([["Norb", "All the mayors. They start out smiling. Then they get older. Then they get CARDBOARD."]])
			s.done("m_o1"),
		"holemap": func() -> void:
			await g.talk([["Norb", "It's a map. There's thirty four pins in it. Thirty four... it's the POTHOLES."], ["Norb", "Somebody's drawn a little hat next to six of them. That's where I fell in."], ["Norb", "...Somebody was keeping TRACK."]])
			s.done("m_o2"),
		"mayordesk": func() -> void:
			if not G.did("m_o1") or not G.did("m_o2"):
				g.bark("The desk. I'm saving the desk. You always save the DESK.")
				return
			await _drawer()
			s.done("m_o3")},
		"after": func() -> void:
			G.flags["m_over"] = true
			G.flags["after_in"] = true
			G.place = "pudding"
			Mayor.tidy()
			G.step = s.index("after") - 1}]


func _honk() -> void:
	g.hush()
	Sound.play("honk")
	await g.wait(0.7)
	Sound.play("cheer", -4.0)
	await g.wait(0.9)


func _drawer() -> void:
	g.lock()
	await say("Norb", "Bottom drawer. Locked. \"FOR THE MAYOR'S EYES ONLY.\" This is what it's all been FOR.")
	Sound.play("lock")
	await say("Norb", "One envelope. It's old. It's from Mayor Dobbs.")
	await say("Norb", "\"DEAR MAYOR. I'VE LOOKED EVERYWHERE. THERE ISN'T A SECRET. IT'S JUST POTHOLES. SORRY. GONE FOR A SANDWICH.\"")
	await say("Norb", "...")
	await say("Norb", "It's just POTHOLES.")
	await say("Norb", "...That's what they'd WANT a mayor to think.")
	Sound.play("honk", -4.0)
	await g.wait(0.8)
	if G.did("m_self"):
		await say("Norb", "You're right. I can't be the mayor. Who'd investigate ME? I'd see me COMING.")
		await say("Norb", "This town needs somebody on the outside. Well. Not OUTSIDE. In a basement.")
		await say("Norb", "And it needs somebody in here who can't be bought. Somebody who bites.")
	else:
		await say("Norb", "It's all yours. The chair spins. The drawer sticks. Don't sign anything beige.")
		await say("Norb", "Somebody's got to run things. And somebody's got to stand outside and SHOUT about it.")
	await say("Norb", "I hereby appoint you mayor. Don't let them put you in a parade.")
	Sound.play("honk")
	await g.wait(0.9)
	await say("Norb", "...He's going to be better than ANY of us.")
	g.hush()
	await g.ui.fade(1.0, 1.0)
	if not g.robot:
		await g.ui.title("NORB FOR MAYOR", "He Lost. Everybody Won.", 2.6)
	g.loose()

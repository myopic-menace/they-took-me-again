class_name Zibs
extends RefCounted
## SPOILERS. The Sub-Basement Files: how Zib went outside, saw some very blurry footage, and called a human.
## You play as Zib. It runs from the case "Is Human Real?" (cases.gd), and then goes back to where Norb was.
## Steps work as in story.gd. While one of these is on, G.hero is "Zib".

const LOOKS := {
	"vrig": "Three screens, four sodas, zero sunlight. This is where history happens. Eventually.",
	"zseat": "My throne. It's held together with tape. So am I.",
	"zboard": "Every human sighting for nine years. All connected. With string. String is expensive.",
	"ztoys": "Tiny humans. Mint. Boxed. The \"Regional Manager\" is worth more than this house.",
	"zposter": "\"They're down there.\" That's the famous one. The Basement Man. You can almost see his knees.",
	"znest": "I sleep here. In the day. When it's safe.",
	"zpizza": "Eleven boxes. The box is the best part. There's something round in them. I throw it away.",
	"ztread": "It's for walking, indoors. I've hung a coat on it, so nobody gets hurt.",
	"zcat": "Captain Crackers. Six legs. He's never told me what he knows.",
	"fountain": "They say if you make a wish, it throws a coin at you. It's always the eye.",
	"idol": "The Binder of All Things. It came from Earth. It joins what was apart. ...I got my finger in it once.",
	"snackstall": "Human snacks. It's gravel. I had three.",
	"giftshop": "Little snow domes, with a \"HOUSE\" in them. Humans live inside snow. It explains the coats.",
	"shoestall": "Left shoes. Why only left ones? Do humans have a right foot? NOBODY WILL SAY.",
	"museumcar": "\"The Human.\" Four wheels. Hard shell. I've got NOTES about this exhibit.",
	"museumpic": "\"Barb the Unafraid.\" They say she was a real human. They also say the Moon's real.",
	"case0": "The Binder's little brother. Praise.",
	"case2": "\"Food bag, worn.\" It smells like a foot, and of freedom.",
	"case3": "The royal scepter. Every human king has one, by the throne. For emergencies.",
	"case4": "The Bread Prison. Two at a time. They're let out when they're sorry.",
	"case5": "Two hats, conjoined. For friends.",
	"glornacouch": "The good couch. We're not allowed on the good couch. We've had it for ninety years.",
	"glornatv": "Dr. Lance. He's lost his memory. I've seen this one. So has he.",
	"glornapic": "Mother and her bowling friend. She's got a very good human costume. She never takes it off.",
	"glornafridge": "\"NOT YOURS.\" \"ZIB.\" And one with nothing on it. That one's the government's.",
	"glornatupper": "Mother's boxes. Half of them say \"B. PLUNKETT\". It must be a brand.",
	"glornatable": "Two cups. Mother has a friend over every Thursday. She shuts the door.",
	"customs": "Transit. People go through there. They come back smelling of shoes.",
	"homepad": "The far end of Lane 13. Mother says it's just for bowling. I don't bowl. Bowling's just gravity for quitters.",
	"mothercar": "Mother's saucer. I'm not insured. I'm not insured for anything.",
	"mildstreet": "Mild Street. I've lived here my whole life. I've been on it twice.",
	"auditsign": "Office of Planetary Audit. They keep saying they'll get around to Earth. As if it exists.",
	"crossing": "\"Human Crossing.\" It's a joke sign. For tourists. ...I waited here for four hours once.",
	"conkit": "\"Build your own human.\" Some bones may be missing.",
	"kneebooth": "\"DO HUMANS HAVE KNEES?\" Two pamphlets. One says yes. One says \"KNEES\", and has a drawing of an elbow.",
	"flatbooth": "The Flat Earth Society. They say the Earth's a dish. With a lid. There's a casserole on the table, for evidence.",
	"soundbooth": "\"Genuine human sounds.\" It's a tape. \"Nnngh. My back.\" \"Where are my glasses.\" \"Not NOW, Karen.\" Chilling.",
	"hoaxbooth": "\"BLAD DEBUNKS.\" He's got a banner. He's got a light. I hate him so much.",
	"concoffee": "\"COFFEE.\" It's brown, it's hot, and it's a carpet sample.",
	"conboard": "Today: \"Do They Dream?\" \"Shoes: Why?\" \"Humans: Threat, Or Pet?\"",
	"conexit": "The way home. I could just go home.",
	"trophytable": "First prize: a real human umbrella. Second: half of one.",
	"coatman": "Contestant one. It hasn't moved. It's in its head.",
	"contoilet": "\"HUMANS\" and \"OTHER\". ...It's a trick.",
	"case1": "The wand. You point it at the box, and you go still. We've got one at home. Mother says it's the remote.",
	"conglobe": "Earth. It's got Ohio in the middle. That's how you can tell it's by somebody who's read up.",
	"constage": "\"MOST HUMAN HUMAN.\" You'd have to go up there. And be looked at. On purpose.",
	"filmscreen": "Forty seconds. I can see it with my eyes shut. I've got eleven kinds of eyelid, and I can see it with ALL of them.",
	"contube": "The tube. It goes everywhere. That's my whole problem with it.",
	"zup": "Up to Mother's. She'll say I look pale. I'm green.",
}
const SHRUGS := ["It's probably nothing. That's what they want.", "I'll look that up. When I get home. Soon.", "Outside is so big. Who's it all for?", "I've read about these.", "Normal. SUSPICIOUSLY normal.", "I'll put that down as \"unexplained\". With a question mark. Two.", "There's a whole forum about those. It's mostly me.", "I'm not touching it. It might be a tradition.", "I should've brought gloves. And a different pair of gloves.", "Everything here is so close to the ground."]
const ACTUALLYS := ["Well, ACTUALLY, it's a Homo sapiens. Sapiens means \"with pants\".", "A common misconception. They have two eyes. TWO.", "There are nine kinds of human. One: Kevin.", "First, some background on the elbow.", "I'll keep it brief. It began with a duck.", "It's pronounced \"Ohio\". I have a chart."]
## What people say to him, and not to Norb: [name, which steps ([] for all of them), lines].
const SAYS := [
	["Vleem", [], ["YOU ARE OUTSIDE. DOES YOUR MOTHER KNOW YOU ARE OUTSIDE?", "I SAW A HUMAN ONCE. IT WAS A PICTURE OF A HUMAN. I RAN."]],
	["Vleem 2", [], ["IS IT TRUE THAT YOU LIVE UNDER A HOUSE? ON PURPOSE?", "THE SKY IS QUITE SAFE. I HAVE BEEN UNDER IT ALL DAY. IT HAS HARDLY MOVED."]],
	["Vleem 3", [], ["SNOW DOMES. THERE IS A LITTLE HOUSE IN EVERY ONE. NOBODY IS EVER HOME.", "YOU MUST BE NEW. YOU WERE BORN NEXT DOOR? WELL. WELCOME."]],
	["Little Vleem", [], ["ARE YOU THE BOY IN THE FLOOR?", "MY MOM SAYS IF I STAY INDOORS I'LL TURN INTO YOU. HOW LONG DOES IT TAKE?"]],
	["Glorna", ["z_call"], ["You're back! It's nearly ten! Did you meet anybody nice?", "There's a plate in the kitchen, dear. I've put another plate on it."]],
	["Glorna", [], ["You're still here, Zibbert. It's that way, dear. It's the door with the LIGHT around it.", "Stand up straight, dear. No. ALL of you."]],
	["Blurna", [], ["Have a nice time, dear. The panel's in the back. The coffee's on the left. I'd pick the panel.", "If you're sick, there's a bucket. If you're having fun, there's a form."]],
	["Costume seller", [], ["Very convincing, sir. Slouch a little. ...Oh, you are.", "The beard's machine washable. The hat isn't. The hat's a commitment."]],
	["Blad", [], ["ZIB? You came outside? Is there a fire?", "I've got nine million viewers. It's my mom. She's got a lot of screens."]],
	["Professor Gloob", [], ["Thirty years I've taught humans. I'd give anything to MEET one. But where would you even look?", "The knee, the elbow, and the other knee. That's the whole first semester."]],
	["Human Fan", [], ["I'm dressed as a \"Kevin\". It took me nine weeks. Do I look tired?", "I stood in a line for an hour! There was nothing at the end of it! It was so REAL!"]],
	["Human Fan 2", [], ["I can't talk. I'm in character. I'm in a meeting.", "How about this weather? ...I've been practicing that since the spring."]],
	["Mom", ["z_stage"], ["Are you nervous, sweetie? Look at the back wall. That's what my boy does. He's never been on a stage. He just likes a wall."]],
	["Mom", [], ["Still here, hon? You've got a radio to finish.", "Go on, sweetie. It's nearly ten. Somebody might be listening."]],
]
const FILES := "My files are at home. On the wall. With the string."

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


static func hero_look() -> Dictionary:
	var l: Dictionary = Cast.look("Zib").duplicate()
	if not G.did("z_suited"): # before he had the look
		for k: String in ["beard", "beard_c", "hat", "coat"]:
			l.erase(k)
		l["top"] = "5a6a7a"
	return l


func folk() -> void:
	if G.place == "con":
		g.place.person("Blurna", 25.0, 31.4, 0)
		g.place.person("Costume seller", 9.2, 21.5, 60)
		g.place.person("Blad", 41.0, 21.4, 0)
		g.place.person("Professor Gloob", 14.0, 5.8, 0)
		g.place.person("Human Fan", 20.0, 22.0, 200, "cheer")
		g.place.person("Human Fan 2", 33.6, 15.4, 330)
		if G.did("z_quizzed"):
			g.place.person("Mom", 38.6, 7.6, 60)
			g.place.things["@Mom"].name = "Barb, contestant 3"
	elif G.place == "home":
		g.place.person("Glorna", 66.4, 12.6, 0)


## He's got the batteries, and there's somebody coming. There's an armchair. He's dressed for it.
func _at_rest() -> void:
	g.guards.clear()
	g.lock()
	for n: String in ["Museum guard", "Museum guard 2"]:
		if g.place.folk.has(n): g.place.drop(n)
	Sound.play("alert", -6.0)
	await say("Zib", "Footsteps. FOOTSTEPS. There's nowhere to... There's an armchair.")
	g.hush()
	await g.walk(g.norb, Vector3(20.9, 0, 17.5), 4.0)
	g.norb.position = Vector3(22.1, 0, 17.4)
	g.norb.turn(-PI / 2, true)
	g.norb.pose = "sit"
	g.cam(Vector3(20.6, 0, 17.4), 7.5)
	var w := g.place.person("Guard", 15.4, 18.2, 90, "stand", "Museum guard")
	await g.walk(w, Vector3(19.4, 0, 17.8), 1.8)
	g.face(w, g.norb)
	await say("Guard", "\"The Human At Rest.\" Oh, good. It's back.")
	await say("Zib", "(He thinks I'm the exhibit.)")
	await say("Guard", "It's got buttons now. I love a button.")
	g.hush()
	var k := await g.play(AtRest.new())
	if k > 0.7:
		await say("Guard", "Look at that. It's so sad. You'd swear there was somebody in there.")
	else:
		await say("Guard", "It sticks a little. ...It's trying, though. You can tell it's trying.")
	await say("Guard", "I know they're not real. But I always say goodnight to it.")
	await say("Guard", "Goodnight, human.")
	g.hush()
	await g.walk(w, Vector3(15.0, 0, 18.4), 1.6)
	g.place.drop("Museum guard")
	Sound.play("door")
	await g.wait(0.8)
	await say("Zib", "...")
	await say("Zib", "He BELIEVED me. A trained professional.")
	await say("Zib", "And it's really nice, being a human. You just sit there. And somebody says goodnight.")
	g.hush()
	g.norb.pose = "stand"
	g.norb.position = Vector3(20.9, 0, 17.5)
	g.cam_back()
	g.loose()


func _forum() -> Array:
	return [["DoYourOwn", [
		{"title": "HUMAN-CON TODAY. CIVIC DOME.", "from": "Blad_Debunks, 9,014 replies", "text": "Costumes compulsory. Come and laugh at the believers.\n\nSPECIAL exhibit: \"NEW FOOTAGE\" of the so called BASEMENT MAN.\n\nIt's a guy in a suit. It's always a guy in a suit.\n\n> BelieverInSurface: THEN WHO MADE THE SUIT, Blad.\n\n> Blad_Debunks: a suit guy"},
		{"title": "Rules of the forum", "from": "BelieverInSurface, moderator", "text": "1. Humans are real.\n2. See rule 1.\n3. No cave gas. BLAD.\n4. Please do not tell my mother I post here."},
		{"title": "Lights UNDER my house, night 3,290", "from": "BelieverInSurface, 0 replies", "text": "Three lights. In a row. Going around a small green planet.\n\nMy mother says it's \"probably just Ohio\".\n\nWHAT IS AN OHIO.\n\n(edit: bump)\n(edit: hello)"},
		{"title": "I SAW A KNEE", "from": "Anonymous, 2 replies", "text": "It was in the distance. It bent.\n\n> BelieverInSurface: Which way?\n\n> Anonymous: i ran"}]],
		["Mail", [
		{"title": "DINNER", "from": "Mother (from upstairs)", "text": "ZIBBERT\n\nMEATLOAF AT SIX\n\nIT IS THE NEW RECIPE FROM BARB\n\nIT HAS A \"CRUST\"\n\nLOVE MOTHER\n\nPS WHY ARE MY LETTERS SO BIG"},
		{"title": "Your application", "from": "Department of Abduction", "text": "Dear Mr. Zib,\n\nThank you for applying two hundred and eleven times.\n\nThe Department does not exist. If it did, you would need to be able to go outside.\n\nPlease stop sending us drawings of knees."}]],
		["Shop", [
		{"title": "Human beard, glue on, one size", "from": "14 credits, bought 0 times", "text": "\"Look like the Basement Man!\"\n\nIn stock at HUMAN-con.\n\n(In your basket for six years.)"},
		{"title": "The Moon: Real, Or A Rest Stop?", "from": "A book, 9 credits", "text": "Neither. Read on.\n\nWith forty pictures of one light switch."}]]]


func steps() -> Array:
	return [
	{"id": "z_wake", "hero": "Zib", "no_cases": true, "place": "zib", "spot": "room", "turn": 45.0, "hour": 14.0, "title": ["MEANWHILE, BEFORE ALL THIS, 4.3 LIGHT YEARS AWAY", "The Sub-Basement Files"], "goal": "Check the forum", "sub": "Nine years of posts. Today could be the day.", "at": "vrig", "need": ["z_read"],
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.4)
			await g.wait(1.0)
			await say("Glorna", "ZIBBERT! It's two o'clock!")
			await say("Zib", "In the MORNING?")
			await say("Glorna", "In the AFTERNOON, Zibbert!")
			await say("Zib", "...Then why did you wake me.")
			await say("Zib", "Another day on the front line. The surface. The humans. The socks. Somebody has to watch ALL of it.")
			await say("Zib", "From down here. The truth makes my eyes itch.")
			g.hush()
			g.loose(),
		"on": {"vrig": func() -> void:
			Sound.play("boot")
			g.norb.position = g.place.spots["zib"]
			g.norb.turn(PI, true)
			g.norb.pose = "type"
			await g.play(Mini.Computer.new({"apps": _forum()}))
			g.norb.pose = "stand"
			await g.talk([["Zib", "HUMAN-con. Today. In the Civic Dome. \"New footage of the BASEMENT MAN.\""], ["Zib", "New footage. There hasn't been new footage in eleven years."],
				["Zib", "It's at the Civic Dome. That's... outside. That's through the door."], ["Zib", "..."], ["Zib", "I'll need a jacket."]])
			s.done("z_read")}},

	{"id": "z_out", "hero": "Zib", "no_cases": true, "place": "zib", "back": "room", "goal": "Get past Mother", "sub": "Upstairs. She'll be in the kitchen. She'll have questions.", "at": "home:@Glorna", "need": ["z_leave"],
		"cast": folk,
		"on": {"@Glorna": func() -> void:
			await g.talk([["Glorna", "Zibbert? You're up. You're up, and you're on the carpet."], ["Zib", "I'm going out, Mother. It's for science."], ["Glorna", "OUT out?"], ["Zib", "To a dome."], ["Glorna", "Will there be other young people there?"], ["Zib", "There'll be experts."],
				["Glorna", "..."], ["Glorna", "You'll be home by supper. Whatever a supper is. You explained it twice."], ["Glorna", "Take a jacket. And if you see my friend Barb, be nice. She's in town for it. You'll know her, dear. She's got a VERY good costume."]])
			s.done("z_leave")}},

	{"id": "z_tube", "hero": "Zib", "no_cases": true, "place": "home", "back": "hall", "goal": "Go to Human-Con", "sub": "The tube to the Civic Dome's on the plaza. Outside.", "at": "home:contube", "need": ["z_there"],
		"cast": folk,
		"arrive": func(p: String) -> void:
			if p == "home" and not G.did("z_sky"):
				G.flags["z_sky"] = true
				g.bark("The sky's still up there. All of it. Just hanging.")
			elif p == "con":
				await g.talk([["Blurna", "Costumes only, dear. It's a HUMAN convention."], ["Zib", "I'm a researcher."], ["Blurna", "You're a researcher in a T shirt. There's a stall. Over by the wall."]])
				s.done("z_there"),
		"on": {"contube": func() -> void: await s._travel("con", "door")}},

	{"id": "z_suit", "hero": "Zib", "no_cases": true, "place": "con", "back": "door", "goal": "Get a human costume", "sub": "The costume stall, on the left.", "at": "con:@Costume seller", "need": ["z_suited"],
		"cast": folk,
		"on": {"@Costume seller": func() -> void:
			g.lock()
			await say("Costume seller", "Welcome to Skin And Things. What kind of human are we today?")
			await say("Zib", "An accurate one.")
			while true:
				s.right = 0
				var i := await g.ask(["That flat, dark hat", "A traffic cone", "A lampshade"])
				s.right = -1
				if i == 0: break
				await say("Costume seller", ["", "Oh, that's a classic. Very \"roadside\".", "That's how they dress for parties. Is it a party?"][i])
			await say("Costume seller", "The fedora. Good choice.")
			await say("Zib", "...I don't know why, but I feel like that's NOT what it's called.")
			while true:
				s.right = 1
				var i := await g.ask(["A second nose", "The beard. Under the chin. ONLY under the chin", "Nothing. Humans are smooth"])
				s.right = -1
				if i == 1: break
				await say("Costume seller", ["One for each eye. Lovely.", "", "That's a dolphin, sir."][i])
			await say("Costume seller", "On the neck? Nobody puts it on the neck.")
			await say("Zib", "HE does.")
			g.hush()
			await g.ui.fade(1.0, 0.4)
			G.flags["z_suited"] = true
			g.dress("hat", G.looks.hat)
			Sound.play("item")
			await g.ui.fade(0.0, 0.5)
			g.norb.pose = "cheer"
			await say("Zib", "Oh. Oh, that's... I look like I know things.")
			g.norb.pose = "stand"
			await say("Costume seller", "You look like you live in a hole, sir.")
			await say("Zib", "THANK you.")
			g.hush()
			g.loose()
			s.done("z_suited")}},

	{"id": "z_film", "hero": "Zib", "no_cases": true, "place": "con", "back": "door", "goal": "See the footage", "sub": "The big screen, at the end of the hall.", "at": "con:filmscreen", "need": ["z_seen"],
		"cast": folk,
		"on": {"filmscreen": func() -> void:
			await g.talk([["Zib", "This is it. Forty seconds. Filmed by a \"Regular Steve\". From behind a bush."], ["Zib", "Everybody be quiet. I'm going to go through it one frame at a time."]])
			await g.play(Footage.new())
			await g.talk([["Zib", "The hat. The coat. The way it looked at that mailbox. Like it OWED him something."], ["Zib", "You can't fake that. Nobody'd fake that."],
				["Blad", "Debunked! It's a guy in a suit!"], ["Zib", "It hasn't got a suit! It's got SHORTS!"], ["Blad", "Shorts guy. In a suit."], ["Zib", "..."], ["Zib", "I'm going to PROVE it, Blad. I'm going to go in there, and I'm going to talk to a professor."]])
			s.done("z_seen")}},

	{"id": "z_panel", "hero": "Zib", "no_cases": true, "place": "con", "back": "door", "goal": "Go to the panel", "sub": "\"Humans: Threat, Or Pet?\" Professor Gloob, in the lecture room. Back left.", "at": "con:@Professor Gloob", "need": ["z_quizzed"],
		"cast": folk,
		"on": {"@Professor Gloob": func() -> void:
			g.lock()
			await say("Professor Gloob", "Any questions? No? Then I have some for you. Three right answers, and you're in the final.")
			await say("Zib", "The final of WHAT?")
			await say("Professor Gloob", "Question one. What does a human keep in its pockets?")
			var ok := 0
			var i := await g.ask(["Its young", "Smaller pockets", "Its hands, when it doesn't know what to do"])
			ok += 1 if i == 2 else 0
			await say("Professor Gloob", ["That's a kangaroo. Or a very small minivan.", "All the way down? Fascinating. Wrong.", "...I've never heard it put so sadly. Correct."][i])
			await say("Professor Gloob", "Question two. A human says \"I'm fine\". What does it mean?")
			i = await g.ask(["It's fine", "It is NOT fine", "It is about to buy a boat"])
			ok += 1 if i == 1 else 0
			await say("Professor Gloob", ["Oh, you sweet thing.", "Correct. The most dangerous sound on Earth.", "In about four months, yes. But today, no."][i])
			await say("Professor Gloob", "Question three. Humans: threat, or pet?")
			i = await g.ask(["Threat", "Pet", "...Neighbor"])
			ok += 1 if i == 2 else 0
			await say("Professor Gloob", ["To a SANDWICH, perhaps.", "We tried. It kept asking for the manager.", "..."][i])
			if i == 2:
				await say("Professor Gloob", "Thirty years of that question, and I've only got a card for the OTHER two answers.")
			await say("Professor Gloob", ["Zero out of three. We're short of contestants. You're in.", "One out of three. That's a professorship, where I'm from. You're in.", "Two out of three. You're in.", "Full marks. Have you considered leaving the house more?"][ok])
			await say("Zib", "In WHAT?")
			await say("Professor Gloob", "The Human Lookalike Contest, dear boy. You're contestant two.")
			g.hush()
			g.loose()
			s.done("z_quizzed")}},

	{"id": "z_stage", "hero": "Zib", "no_cases": true, "place": "con", "back": "door", "goal": "Win the Human Lookalike Contest", "sub": "The stage, back right. Be a person. How hard can it be?", "at": "con:constage", "need": ["z_won"],
		"cast": folk,
		"on": {"constage": func() -> void:
			g.lock()
			g.norb.position = Vector3(36.6, 0, 6.6)
			g.norb.turn(0.3, true)
			g.cam(Vector3(38.4, 0, 8.0), 9.0)
			await say("Professor Gloob", "Three finalists! Contestant one: a coat rack. Contestant two: Zib. Contestant three: BARB!")
			await say("Mom", "Hello, everybody. It's only me.")
			await say("Zib", "Wow. Your costume's good. Who did your WRINKLES?")
			await say("Mom", "Two boys and a mortgage, hon. Well, one boy. It feels like two.")
			g.hush()
			await g.play(BePerson.new())
			Sound.play("cheer")
			await say("Professor Gloob", "The judges have decided! In third place: Barb!")
			await say("Professor Gloob", "Too much. Nobody's got THAT many teeth.")
			await say("Mom", "Oh, well. It's just nice to be asked.")
			await say("Professor Gloob", "In second place: Zib!")
			await say("Professor Gloob", "And the winner. For stillness. For quiet dignity. For the hat. It's the coat rack!")
			await say("Zib", "It's not even ENTERED! It's a COAT RACK!")
			await say("Professor Gloob", "And yet we all felt something.")
			g.hush()
			g.cam_back()
			g.loose()
			s.done("z_won")}},

	{"id": "z_barb", "hero": "Zib", "no_cases": true, "place": "con", "back": "stage", "goal": "Talk to Barb", "sub": "Contestant three. She's got a tray of something.", "at": "con:@Mom", "need": ["z_hanger"],
		"cast": folk,
		"on": {"@Mom": func() -> void:
			s.score("mom") # nobody's told him who she is
			await g.talk([["Mom", "You were robbed, sweetie. Have a lemon bar."], ["Zib", "I don't care about winning. I want proof. I've built a radio. It's nine years of work. And it only gets Dr. Lance."],
				["Mom", "What've you got for an antenna, hon?"], ["Zib", "A fork."], ["Mom", "Oh, no. No, no. You want a coat hanger. Copper core. My son SWEARS by them. Here, have mine."],
				["Zib", "You've got a son? Does he like humans?"], ["Mom", "...He's never met enough of them to say."],
				["Mom", "You could try 1280, on the dial. About ten at night. I'm not saying there's anybody there. I'm just saying, I'd listen."], ["Zib", "How do you KNOW that?"], ["Mom", "Oh, I hear things. Through the floor."],
				["Mom", "You'll need batteries. Double A. And a jacket."]])
			Sound.play("item")
			g.ui.toast("Coat hanger", "Copper core. It smells like a different planet.", UI.AMBER)
			s.done("z_hanger")}},

	{"id": "z_wand", "hero": "Zib", "no_cases": true, "place": "con", "back": "door", "goal": "Find double A batteries", "sub": "The only two are in the Museum of Man. It's shut.", "at": "home:case1", "need": ["z_batteries"], "hour": 22.0,
		"cast": func() -> void:
			folk()
			if G.place == "home":
				for q: Array in [["rug", 21.6, 17.6, 0, {"w": 3.0, "d": 2.4, "c": "8a4a3a"}], ["armchair", 22.4, 17.4, 270, {"c": "a87a4a"}], ["lamp", 22.8, 15.9, 0, {}]]: g.place.put(q[0], q[1], q[2], q[3], q[4], {"free": q[0] == "rug"})
				g.place.put("sign", 20.9, 15.7, 0, {"t": "THE HUMAN\nAT REST", "w": 1.5, "h": 0.7, "y": 0.8, "px": 0.18, "c": "4a3a5a"}, Places.u("zrest", "Exhibit: The Human At Rest", "\"THE HUMAN AT REST. Press a button, and see what it does.\" The chair's empty. It's out being cleaned."))
				g.place._mark_paths()
				g.guard("Museum guard", "Guard", [Vector3(9.0, 0, 13.0), Vector3(20.0, 0, 13.4)], {"reach": 5.0, "speed": 1.3})
				g.guard("Museum guard 2", "Guard", [Vector3(19.4, 0, 18.4), Vector3(9.4, 0, 18.4)], {"reach": 4.6, "speed": 1.1}),
		"arrive": func(p: String) -> void:
			if p == "home" and not G.did("z_night"):
				G.flags["z_night"] = true
				g.bark("The museum's shut. I've been thrown out of it nine times. I know EVERY tile."),
		"caught": func() -> void:
			await say("Guard", ["Closed. Take a leaflet.", "It's YOU again. Go HOME, Zib.", "Sir, this is a museum. You can't just CARE about it at night."][int(G.looked.get("z_caught", 0)) % 3])
			G.looked["z_caught"] = int(G.looked.get("z_caught", 0)) + 1
			g.hush()
			await g.go("home", Vector3(15.0, 0, 23.6), 0.0)
			g.ui.fade(0.0, 0.4),
		"on": {"case1": func() -> void:
			await g.talk([["Zib", "\"Magic Wand. Humans point it at the box, and become still.\""], ["Zib", "There's a little door. On the back. And behind the little door..."], ["Zib", "Two of them. Double A. Oh, they're beautiful."],
				["Zib", "I'm not stealing. I'm borrowing. From history."]])
			Sound.play("item")
			g.ui.toast("AA batteries", "Liberated from a holy relic.", UI.AMBER)
			await _at_rest()
			s.done("z_batteries")}},

	{"id": "z_call", "hero": "Zib", "no_cases": true, "place": "home", "back": "museum", "goal": "Go home, and make the call", "sub": "The sub-basement. Hanger on. Batteries in. Ten o'clock.", "at": "zib:vrig", "need": ["z_called"],
		"cast": folk,
		"on": {"vrig": func() -> void:
			g.lock()
			g.norb.position = g.place.spots["zib"]
			g.norb.turn(PI, true)
			g.norb.pose = "type"
			await say("Zib", "Hanger's on. Batteries are in. 1280. Please. PLEASE don't be Dr. Lance.")
			g.hush()
			g.loose()
			await g.play(HandsOn.play("rig", {"at": 64.0, "from": 90.0, "who": "Zib", "words": ["...crunch.", "...crunch", "crunch..."]}))
			g.lock()
			await say("A human", "...and that's not a plane. That's what they WANT you to think. A plane's got a... hang on. This one's shaped like a dinosaur.")
			await say("Zib", "It's a voice. It's a VOICE. It's... eating. LOUDLY.")
			await say("Zib", "Okay. Okay okay okay. Nine years. What do I say?")
			var i := await g.ask(["Something wise", "Something about knees", "Hide under the desk"])
			await say("Zib", ["\"People of the surface...\" No. \"Greetings, warm ones...\" NO.", "\"Do they bend?\" Do they bend? You can't OPEN with that!", "I'm under the desk. I'm under the desk with the microphone. This is fine."][i])
			await say("Zib", "Just ask it. Just ask it the one thing.")
			await say("Zib", "...IS... HUMAN... REAL...")
			g.hush()
			await g.wait(1.4)
			var said := int(G.choices.get("radio", 0)) # whatever he said that night
			await say("A human", ["Yes! Human real! Human very real! Human has a TRILBY!", "This is TruthHound_88! Identify yourself, or I'll... keep listening!", "Hi, yes, is this... is this the pizza place?"][said])
			await say("Zib", ["HUMAN REAL. HUMAN REAL! MOTHER! MOTHER, COME DOWN HERE! IT SPOKE!", "IT HAS A NAME. IT HAS NUMBERS IN THE NAME. MOTHER! MOTHER!", "WHAT IS PIZZA. IT IS A CODE. MOTHER! MOTHER, THEY HAVE CODES!"][said])
			await say("Glorna", "That's nice, hon! Get off the line! I need to call Barb!")
			await say("Zib", "...sorry, I have to go, she wants the line...")
			await say("A human", "Wait! WAIT!")
			g.hush()
			Sound.play("tick")
			await g.wait(1.6)
			g.norb.pose = "stand"
			await say("Zib", "...")
			await say("Zib", ["A TRILBY. It's called a trilby.", "Eighty eight. There could be eighty seven MORE of them.", "PIZZA. It's called pizza."][said])
			g.hush()
			await g.wait(0.8)
			await g.go("home", "parlor", 45.0)
			g.norb.visible = false
			g.cam(Vector3(66.4, 0, 12.6), 8.0)
			g.ui.fade(0.0, 0.6)
			await say("Glorna", "Barb? It's me.")
			await say("Glorna", "He CALLED somebody. He went out, Barb. He talked to people. He came home, and he called somebody.")
			await say("Glorna", "...")
			await say("Glorna", "...It's an onion, Barb.")
			await say("Glorna", "Is yours wearing a jacket? ...Well. I'll send Plorb over tonight, then. Tell him not to scream.")
			g.hush()
			await g.ui.fade(1.0, 1.0)
			if not g.robot:
				await g.ui.title("THE SUB-BASEMENT FILES", "Case Closed: Human Is Real", 2.6)
			g.cam_back()
			g.loose()
			s.done("z_called")},
		"after": func() -> void:
			G.flags["after_in"] = true
			G.owned.append("basementman")
			G.place = "basement"
			G.step = s.index("after") - 1}]


# ================================================================ the human at rest
class AtRest extends Mini:
	## Zib's an exhibit. The guard presses a button on the plaque, and he does what it says on it. In between, he doesn't move.
	const DOES := [["g_left", "SIGHS", "Haaaaah."], ["g_up", "LOOKS FOR ITS GLASSES", "\"Where are my...\""], ["g_right", "SLAPS ITS KNEES", "\"WELP.\""]]
	const TURNS := 7
	var n := 0
	var lit := -1
	var left := 0.0
	var rest := 1.6 # until he presses the next one
	var good := 0
	var slips := 0
	var doing := -1
	var show_ := 0.0
	var last := -1
	var said := "\"PRESS A BUTTON.\" He's thinking about it."

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func rect(i: int) -> Rect2:
		return Rect2(area.position + Vector2(34 + i * 274, 380), Vector2(262, 70))

	func step(dt: float) -> void:
		show_ = maxf(0.0, show_ - dt)
		if show_ <= 0.0: doing = -1
		if ended or t < 1.0: return
		if lit >= 0:
			left -= dt
			if left <= 0.0:
				said = "Guard: \"Hm. Is it plugged in?\""
				Sound.play("bonk", -4.0)
				_next()
			return
		rest -= dt
		if rest <= 0.0:
			lit = randi() % 3
			if lit == last: lit = (lit + 1) % 3
			last = lit
			left = Settings.by(2.6, 1.7) - n * 0.09
			said = "He's pressed \"%s\"." % DOES[lit][1]
			Sound.play("ding", -4.0)

	func _next() -> void:
		lit = -1
		n += 1
		rest = randf_range(1.0, 2.2)
		if n >= TURNS:
			Sound.play("win" if good >= 5 else "ding")
			end(clampf(float(good) / TURNS - slips * 0.07, 0.0, 1.0), 1.4)

	func _does(i: int) -> void:
		doing = i
		show_ = 0.9
		if lit < 0:
			slips += 1
			rest = maxf(rest, 1.0)
			said = "Guard: \"...Did it just move?\""
			Sound.play("alert", -8.0)
		elif i == lit:
			good += 1
			said = ["Guard: \"I do that. I do that on Mondays.\"", "Guard: \"They're on its head. That's very good.\"", "Guard: \"Ha! It's leaving. It never leaves.\""][i]
			Sound.play(["whoosh", "rustle", "thud"][i], -6.0)
			_next()
		else:
			said = "Guard: \"That isn't the one I pressed. ...I like it, though.\""
			Sound.play("bonk", -4.0)
			_next()

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or show_ > 0.45: return
		for i in 3:
			if e.is_action_pressed(DOES[i][0]) or e is InputEventMouseButton and Mini.pressed(e) and rect(i).has_point(mouse_at(e)):
				_does(i)
				get_viewport().set_input_as_handled()
				return

	var room: Scenery
	var front: Scenery # what he's behind: the arms of the chair, and the rope
	var torch: Scenery

	func _room() -> void:
		room = Scenery.new(self, Vector2(840, 304), 236, {"dim": 0.72, "tilt": 12.0})
		room.wall(Color("7a627a"), 8, Color("4a3444")).ground(Color("7a5644"), 1)
		room.m.box(room.floor_at(320, 262) + Vector3(0, 0.02, 0), Vector3(5.4, 0.04, 2.4), Color("8a4a4a"), 4)
		room.panel(Rect2(40, 60, 92, 66), Color("8a6440"), 1, 0.06).panel(Rect2(48, 68, 76, 50), Color("8ab8d0"), 0, 0.08)
		room.m.ball(room.wall_at(80, 104, 0.1), Vector3(0.3, 0.14, 0.02), Color("6a9a5a")).ball(room.wall_at(104, 80, 0.1), Vector3.ONE * 0.07, Color("ffe08a"))
		room.panel(Rect2(596, 40, 190, 54), Color("e8e0cc"), 0, 0.06) # what it says about him
		for i in 3: room.panel(Rect2(610, 52 + i * 12, 162 - i * 30, 4), Color("6a5a50"), 0, 0.07)
		var wood := Color("b8824c")
		room.m.soft(room.wall_at(300, 146, 0.3), Vector3(2.9, 2.7, 0.4), 0.2, Color("9a6a3a"), 15).soft(room.wall_at(300, 120, 0.5), Vector3(2.5, 1.7, 0.2), 0.16, wood, 15).soft(room.wall_at(300, 214, 0.9), Vector3(2.6, 0.5, 1.2), 0.14, wood, 15)
		room.m.cyl(room.floor_at(480, 250), 0.24, 0.2, 0.06, Color("3a2a20")).bar(room.floor_at(480, 250), room.floor_at(480, 250) + Vector3(0, 2.4, 0), 0.04, Color("3a2a20")).cyl(room.floor_at(480, 250) + Vector3(0, 2.3, 0), 0.64, 0.38, 0.6, Color("ffe0a0"), 15, 0.9, 22)
		room.m.light(room.floor_at(480, 250) + Vector3(0, 2.4, 0.4), Color("ffe0a0"), 2.4, 4.0)
		front = Scenery.new(self, Vector2(840, 304), 236, {"clear": true, "dim": 0.72, "tilt": 12.0})
		for x: float in [-117.0, 117.0]: front.m.soft(front.wall_at(300 + x, 206, 1.0), Vector3(0.46, 1.36, 1.3), 0.16, Color("9a6a3a"), 15)
		for i in 5: front.m.bar(front.floor_at(20 + i * 200, 300), front.floor_at(20 + i * 200, 300) + Vector3(0, 0.74, 0), 0.04, Color("c8a050")).ball(front.floor_at(20 + i * 200, 300) + Vector3(0, 0.78, 0), Vector3.ONE * 0.07, Color("c8a050"))
		for i in 32:
			var y := func(k: int) -> Vector3: return front.floor_at(20 + k * 25, 300) + Vector3(0, 0.68 - sin((k % 8) / 8.0 * PI) * 0.16, 0)
			front.m.bar(y.call(i), y.call(i + 1), 0.045, Color("a83a42"))
		torch = Scenery.alone(self, Kit.show(Kit.Mesher.new().bar(Vector3(0.28, 0.2, 0), Vector3(-0.1, 0.2, 0), 0.08, Color("3a3a42")).bar(Vector3(-0.1, 0.2, 0), Vector3(-0.26, 0.2, 0), 0.09, Color("5a5a62"), 0, 0, 12, 0.15).ball(Vector3(-0.27, 0.2, 0), Vector3(0.05, 0.13, 0.13), Color("fff4c0"), 0, 1.4).done()), Vector2(130, 70), {"tilt": 0.0})

	func _draw() -> void:
		frame("THE HUMAN AT REST", "Do what he pressed: left, up, or right. When nothing's lit, DON'T MOVE.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 304))
		if room == null: _room()
		room.show(self, r.position)
		var c := r.position + Vector2(300, 150)
		var up := -26.0 if doing == 2 else 0.0
		var sag := 10.0 * sin(show_ / 0.9 * PI) if doing == 0 else 0.0
		var b := c + Vector2(0, up + sag)
		var hands: Array = [[Vector2(-70, 62), Vector2(70, 62)], [Vector2(-34, -84), Vector2(34, -84)], [Vector2(-34, 104), Vector2(34, 104)]][maxi(doing, 0)]
		if doing == 2 and show_ > 0.6: hands = [Vector2(-50, 50), Vector2(50, 50)]
		Dolls.draw(self, Dolls.him_in({"alien": true, "head": "grey", "skin": "5cb08c", "eyes": 2, "hair_style": "none"}), b + Vector2(0, 104 - up * 0.2), 1.55, {"pose": "stand" if doing == 2 else "sit", "crouch": 0.9 if doing == 2 else 0.0, "walk": 0.0, "left": b + hands[0], "right": b + hands[1], "gaze": Vector2(0.001, 0.0)}) # him, in a robe
		front.show(self, r.position)
		if doing >= 0: shout(r.position + Vector2(122, 62), DOES[doing][2], 27, Color("ffe08a"), Kit.title)
		elif t > 1.0 and lit < 0 and not ended: shout(r.position + Vector2(122, 62), "...", 32, Color("a8b8a0"), Kit.title)
		var w := r.position + Vector2(690, 176 + sin(t * 2.0) * 2.0) # the guard, with his flashlight
		if lit < 0: draw_colored_polygon(PackedVector2Array([w + Vector2(-60, 10), c + Vector2(10, -120), c + Vector2(10, 100)]), Color("fff4c0", 0.16))
		Dolls.bust(self, "Guard", w, 44.0, {"face": -1.0, "turn": 30.0, "left": w + Vector2(-58, 40), "clip": r})
		torch.stand(self, w + Vector2(-75, 65))
		draw_rect(Rect2(r.position + Vector2(0, 266), Vector2(840, 38)), Color(0, 0, 0, 0.75))
		middle(r.position + Vector2(420, 293), said, 22, UI.AMBER if lit >= 0 else UI.TEXT, Kit.bold)
		for i in 3:
			var q := rect(i)
			var on := i == lit
			draw_rect(q, Color("d8a840") if on else Color("2a2c30")); draw_rect(q, Color("fff0b0") if on else UI.LINE, false, 3)
			var mid := q.position + Vector2(30, 35)
			var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT][i]
			draw_colored_polygon(PackedVector2Array([mid + d * 13, mid - d * 8 + d.orthogonal() * 12, mid - d * 8 - d.orthogonal() * 12]), Color("1a1610") if on else UI.TEXT)
			var words: String = DOES[i][1]
			middle(q.position + Vector2(154, 43), words, mini(23, int(390.0 / words.length())), Color("1a1610") if on else UI.TEXT, Kit.bold)
		if lit >= 0: bar(area.position + Vector2(34, 456), 810, clampf(left / 2.6, 0, 1), UI.GREEN if left > 0.7 else Color("ff6a5a"))


# ================================================================ the first ever human to Vleem high five

class Greeting extends Mini:
	## Two people who've never met anybody. Each goes for what the other one did last time. Somebody has to do the same thing TWICE.
	const DOES := [["g_left", "HIGH FIVE"], ["g_up", "FIST BUMP"], ["g_right", "HANDSHAKE"]]
	const MISS := [["", "You've high fived a fist. It's like slapping a potato.", "You've slapped the air. He's shaking your elbow."],
		["You've punched his palm. He says it's a CUSTOM now.", "", "He's shaking your fist. Up. And down."],
		["You're shaking hands with nobody. He's up there.", "He's bumped your handshake. You're both sorry.", ""]]
	const SORRY := ["Both: \"Sorry.\" \"No, me.\"", "Zib: \"I'll do what YOU did!\"", "Both: \"Okay. Okay. Same again.\"", "Zib: \"I keep doing the one you just DID!\"", "Norb: \"Nobody move. Nobody be polite.\""]
	const MOST := 7
	var mine := -1
	var his := -1
	var last := -1
	var goes := 0
	var show_ := 0.0
	var met := false
	var said := "Zib: \"I've read about this. You go first. No, I'LL go first.\""

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func rect(i: int) -> Rect2:
		return Rect2(area.position + Vector2(34 + i * 274, 384), Vector2(262, 62))

	func step(dt: float) -> void:
		if ended or show_ <= 0.0: return
		show_ -= dt
		if show_ > 0.0: return
		if met or goes >= MOST:
			end(1.0 if goes <= 3 else 0.8 if met else 0.5, 0.1)
			return
		said = SORRY[mini(goes - 1, SORRY.size() - 1)]
		mine = -1
		his = -1

	func _go(i: int) -> void:
		mine = i
		his = last if last >= 0 else (i + 1 + randi() % 2) % 3 # what he saw last time. The first time, it can't go right
		last = i
		goes += 1
		met = mine == his
		show_ = 2.2 if not met else 2.4
		if met:
			said = ["It landed. It echoed.", "Knuckles. Across FOUR LIGHT YEARS.", "A firm one. Up. Down. DONE."][i]
			Sound.play("slam")
			Sound.play("cheer", -6.0)
		elif goes >= MOST:
			said = "It's turned into a hug. Neither of them knows how it happened."
			Sound.play("chime")
		else:
			said = MISS[i][his]
			Sound.play("bonk", -6.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0: return
		if show_ > 0.0:
			if Mini.pressed(e) and show_ < 1.4:
				show_ = 0.01
				get_viewport().set_input_as_handled()
			return
		for i in 3:
			if e.is_action_pressed(DOES[i][0]) or e is InputEventMouseButton and Mini.pressed(e) and rect(i).has_point(mouse_at(e)):
				_go(i)
				get_viewport().set_input_as_handled()
				return

	func _hand(p: Vector2, k: int, side: float, skin: Color, sleeve: Color) -> void:
		var from := Vector2(area.get_center().x + side * 412.0, p.y) # out of the picture, at that side
		from.y = minf(from.y + absf(from.x - p.x) * 0.27, area.position.y + 292.0) # and over the words, not on them
		draw_line(from, p, sleeve, 54)
		draw_line(from.lerp(p, 0.72), p, skin, 38)
		match k:
			0: # flat, and up
				draw_circle(p, 34, skin)
				for i in 4: draw_line(p + Vector2(-24 + i * 16, -14), p + Vector2(-28 + i * 19, -70 + absf(i - 1.5) * 8), skin, 14); draw_circle(p + Vector2(-28 + i * 19, -70 + absf(i - 1.5) * 8), 7, skin)
				draw_line(p, p + Vector2(side * 46, -24), skin, 15)
			1:
				draw_circle(p, 36, skin); draw_circle(p + Vector2(-side * 14, 0), 32, skin)
				for i in 4: draw_circle(p + Vector2(-side * 34, -22 + i * 15), 11, skin.lightened(0.08))
			2:
				draw_circle(p, 30, skin)
				for i in 4: draw_line(p + Vector2(0, -16 + i * 11), p + Vector2(-side * 62, -14 + i * 10), skin.darkened(i * 0.03), 11)
				draw_line(p + Vector2(0, -14), p + Vector2(-side * 26, -44), skin, 14)
			_: # not sure yet
				draw_circle(p, 32, skin); for i in 4: draw_line(p, p + Vector2(-side * (30 + i * 4), -28 + i * 16), skin, 12)

	var hall: Scenery

	func _draw() -> void:
		frame("THE FIRST EVER HELLO", "Left, up, or right. You've both got to do the SAME one.")
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 310))
		if hall == null:
			hall = Scenery.new(self, r.size, 236, {"dim": 0.6})
			hall.wall(Color("6a8a84"), 10, Color("2e3e3c")).ground(Color("7a8a86"), 5)
			for i in 3: hall.panel(Rect2(105 + i * 250, 48, 130, 74), Color("22302e"), 0, 0.06).panel(Rect2(111 + i * 250, 54, 118, 62), Color("3a5a9a"), 0, 0.08, 0.25)
			hall.prop("alienplant", 60, 250)
			hall.prop("alienplant", 786, 250)
		hall.show(self, r.position)
		var c := r.position + Vector2(420, 150)
		var in_ := clampf((2.2 - show_) * 5.0, 0.0, 1.0) if show_ > 0.0 else 0.0
		var shake := Vector2(sin(t * 60.0), cos(t * 47.0)) * 5.0 * maxf(0.0, 1.0 - absf(in_ - 1.0) * 4.0) * clampf(show_ - 1.6, 0.0, 1.0)
		var gap := lerpf(210.0, 26.0, in_) + sin(t * 3.0) * 8.0 * (1.0 - in_)
		_hand(c + Vector2(-gap, 0 if mine != 0 or his == 0 else -16) + shake, mine, -1.0, Color("ecc4aa"), Color("2b2a30"))
		_hand(c + Vector2(gap, (0 if his == mine else -46 if his == 0 else 40) * in_) - shake, his, 1.0, Color(Cast.look("Zib").skin), Color(Cast.look("Zib").coat))
		if met and show_ > 1.2:
			for i in 14: draw_line(c + Vector2.from_angle(i * TAU / 14) * 96, c + Vector2.from_angle(i * TAU / 14) * (126 + (i % 2) * 24), Color("ffe08a"), 7)
			shout(c + Vector2(0, -98), "SMACK!" if mine == 0 else "BUMP!" if mine == 1 else "SHAKE!", 44, Color("ffe08a"), Kit.title)
		draw_rect(Rect2(r.position + Vector2(0, 268), Vector2(840, 42)), Color(0, 0, 0, 0.75)); middle(r.position + Vector2(420, 297), said, 23, UI.AMBER if met else UI.TEXT, Kit.bold)
		for i in 3:
			var q := rect(i)
			var on := i == mine
			draw_rect(q, Color("d8a840") if on else Color("2a2c30")); draw_rect(q, Color("fff0b0") if on else UI.LINE, false, 3)
			var mid := q.position + Vector2(30, 31)
			var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT][i]
			draw_colored_polygon(PackedVector2Array([mid + d * 13, mid - d * 8 + d.orthogonal() * 12, mid - d * 8 - d.orthogonal() * 12]), Color("1a1610") if on else UI.TEXT)
			middle(q.position + Vector2(150, 40), DOES[i][1], 25, Color("1a1610") if on else UI.TEXT, Kit.bold)


# ================================================================ be a person

class BePerson extends Mini:
	## On stage, in three parts. Walk into a room and stop when he's forgotten why. Leave, by not leaving. Sit down, and make the noise.
	const ACTS := ["WALK INTO A ROOM. FORGET WHY.", "LEAVE A PARTY. DON'T GO.", "SIT DOWN. MAKE THE NOISE."]
	const HOW := ["Hold right to walk in. When he forgets, let go.", "%s to say you're off. Keep SAYING it. Don't walk out.", "Hold %s to sit. Let go when you land."]
	const BYES := ["\"Well.\"", "\"I should let you go.\"", "\"Anyway.\"", "\"No, I really must.\"", "\"Okay. Bye. ...How's your knee?\"", "\"ANYWAY.\"", "\"This time I MEAN it.\""]
	var act := 0
	var x := 0.0 # across the room, or down to the chair
	var forgot := 0.0
	var at := 0.55
	var still := 0.0
	var byes := 0
	var clock := 0.0
	var show_ := 0.0
	var marks: Array = []
	var held := false
	var walking := false
	var said := "Professor Gloob: \"Contestant two! Show us a HUMAN!\""

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func begin() -> void:
		at = randf_range(0.42, 0.74)

	func _mark(ok: bool, words: String) -> void:
		marks.append(ok)
		show_ = 2.6
		said = words
		Sound.play("cheer" if ok else "bonk", -6.0)

	func step(dt: float) -> void:
		if ended or t < 1.4: return
		if show_ > 0.0:
			show_ -= dt
			if show_ > 0.0: return
			if act == 2:
				end([0.2, 0.5, 0.8, 1.0][marks.count(true)], 0.2)
				return
			act += 1
			x = 0.0
			clock = 0.0
			held = false
			said = ["", "Professor Gloob: \"And now! The GOODBYE!\"", "Professor Gloob: \"The hardest one. The chair.\""][act]
			return
		clock += dt
		walking = Input.is_action_pressed("g_right") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and act == 0
		match act:
			0:
				if walking: x += dt * 0.3
				if x >= at and forgot <= 0.0: # it's gone
					forgot = 0.01
					said = "...Why did I come in here?"
					Sound.play("ding", -4.0)
				if forgot > 0.0:
					forgot += dt
					still = 0.0 if walking else still + dt
					if still > 1.1: _mark(true, "Professor Gloob: \"He's FORGOTTEN! Look at his little HANDS!\"")
					elif x > at + 0.3 or forgot > Settings.by(5.0, 3.5): _mark(false, "Professor Gloob: \"He remembered. Nobody remembers.\"")
				elif clock > 14.0: _mark(false, "Professor Gloob: \"He never came in. ...That's very human too.\"")
			1:
				if walking: x += dt * 0.7
				if x > 0.45: _mark(false, "Professor Gloob: \"He said he was leaving, and he left? What IS he?\"")
				elif byes >= BYES.size(): _mark(true, "Professor Gloob: \"He's still HERE! He's got his coat on!\"")
				elif clock > Settings.by(11.0, 7.5): _mark(false, "Professor Gloob: \"He's gone quiet. They don't DO that.\"")
			2:
				var now := Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
				if now and clock > 0.5:
					held = true
					x += dt * Settings.by(0.42, 0.6)
				if x > 1.16: _mark(false, "Professor Gloob: \"That's the FLOOR, dear boy.\"")
				elif held and not now:
					if x > 0.86: _mark(true, "Professor Gloob: \"The NOISE! He did the NOISE! I've got GOOSEBUMPS!\"")
					else:
						held = false # up he gets, and has another go
						x = maxf(0.0, x - 0.4)
						said = "Professor Gloob: \"He's hovering. Is he hovering?\""
				elif clock > 16.0: _mark(false, "Professor Gloob: \"He'd rather stand. They always SAY that.\"")

	func _input(e: InputEvent) -> void:
		if ended or t < 1.4 or show_ > 0.0 or act != 1 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		if byes >= BYES.size(): return
		said = "Zib: " + BYES[byes]
		byes += 1
		Sound.play("tick", -6.0)

	func _zib(p: Vector2, sit := 0.0) -> void:
		var up := forgot > 0.0 and act == 0
		var o_ := {"face": 1.0, "turn": 0.0 if sit > 0.0 else 30.0, "crouch": sit * 1.05, "walk": 1.6 if walking and show_ <= 0.0 else 0.0}
		if up: o_.right = p + Vector2(30, -34) # what did he come in here for
		Dolls.draw(self, "Zib", p + Vector2(0, 142 - sit * 8.0), 1.55, o_)

	var stage_: Scenery
	var sets: Array[Node3D] = [] # what's on it, for each act
	var shown := -1

	func _stage() -> void:
		stage_ = Scenery.new(self, Vector2(840, 360), 262, {"dim": 0.7})
		stage_.wall(Color("4a2440")).ground(Color("a87848"), 1)
		for i in 29: stage_.m.cyl(stage_.wall_at(i * 30.0, 268, 0.12 + 0.1 * (i % 2)), 0.24, 0.2, 4.0, Color("8a3a62").darkened(0.12 if i % 2 else 0.0), 15, 0, 8)
		for x: float in [125.0, 705.0]:
			var way := Kit.Mesher.new().box(Vector3(0, 1.27, 0), Vector3(1.5, 2.54, 0.06), Color("20141c"))
			for q: float in [-0.79, 0.79]: way.box(Vector3(q, 1.31, 0.04), Vector3(0.12, 2.62, 0.16), Color("c8a070"), 1)
			sets.append(stage_.put(Kit.show(way.box(Vector3(0, 2.6, 0.04), Vector3(1.7, 0.12, 0.16), Color("c8a070"), 1).done()), stage_.floor_at(x, 276))) # a door, and nothing else
		sets.append(stage_.prop("armchair", 420, 286, {"c": "a84a5a"}, 0.0, 2.0))

	func _draw() -> void:
		frame("BE A PERSON", HOW[act] % Controls.key("use") if "%s" in HOW[act] else HOW[act])
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 360))
		if stage_ == null: _stage()
		if shown != act:
			shown = act
			for i in sets.size(): sets[i].visible = i == act
			stage_.again()
		stage_.show(self, r.position)
		draw_colored_polygon(PackedVector2Array([r.position + Vector2(330, 0), r.position + Vector2(510, 0), r.position + Vector2(690, 278), r.position + Vector2(150, 278)]), Color(1, 0.95, 0.7, 0.1))
		middle(r.position + Vector2(420, 36), ACTS[act], 26, Color("ffe8c0"), Kit.bold)
		for i in 3: draw_circle(r.position + Vector2(780 + i * 22 - 22, 28), 8, Color("5a4a58") if i >= marks.size() else UI.GREEN if marks[i] else Color("ff6a5a"))
		match act:
			0:
				var p := r.position + Vector2(130 + x * 600, 146)
				_zib(p)
				if forgot > 0.0: shout(p + Vector2(86, -40), "?", 54, Color("ffe08a"), Kit.title)
			1:
				middle(r.position + Vector2(705, 116), "OUT", 22, Color("8affa0"), Kit.bold)
				for i in 3: Dolls.draw(self, ["Vleem 2", "Tourist", "Vleem 3"][i], r.position + Vector2(120 + i * 62, 296 - (i % 2) * 12), 1.1, {"face": 1.0 if i == 0 else -1.0, "walk": 0.0}) # the party
				_zib(r.position + Vector2(430 + x * 260, 146))
				bar(r.position + Vector2(320, 334), 200, float(byes) / BYES.size(), UI.GREEN)
			2:
				_zib(r.position + Vector2(420, 166), clampf(x, 0.0, 1.0)) # his feet stay where they are, in front of it
				if x > 0.05: shout(r.position + Vector2(640, 170), "O" + "o".repeat(int(clampf(x, 0.0, 1.2) * 9.0)) + ("f." if show_ > 0.0 else ""), 34, Color("ffe08a"), Kit.title)
				bar(r.position + Vector2(320, 334), 200, x / 1.16, UI.GREEN if x > 0.86 else UI.AMBER)
				draw_rect(Rect2(r.position + Vector2(320 + 200 * 0.86 / 1.16, 330), Vector2(3, 24)), Color.WHITE)
		middle(Vector2(area.get_center().x, area.position.y + 452), said, 23, UI.AMBER, Kit.bold)


# ================================================================ the famous footage
class Footage extends Mini:
	## Forty seconds of a human and a mailbox. Stop it on the three frames where you can see something.
	const LINES := ["Frame one. It comes out of the DWELLING.", "It's stopped. It's looking at the sun. It does NOT like the sun.", "It's walking. Look at the arms. They don't do anything.", "The mailbox. It's going to... it's opening it. It's a RITUAL.", "Bills. It's shouting at paper.", "It's seen the bush. It's looking RIGHT AT US.", "It's running. It's running the WRONG WAY.", "...It fell over a gnome."]
	const GOOD := [[6.4, 8.0, "THE KNEE. You can see the knee."], [15.2, 17.2, "IT LOOKED AT THE CAMERA."], [21.4, 23.4, "IT FELL OVER. NOBODY FAKES THAT."]]
	var at := 0.0
	var got: Array = []
	var yard: Scenery
	var hedge: Scenery
	var pause := 0.0
	var said := ""

	func matters() -> int: return 1

	func step(dt: float) -> void:
		if ended:
			return
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0 and got.size() >= GOOD.size():
				Sound.play("win")
				end(1.0, 0.4)
			return
		var s := Controls.stick().x # he can wind it, both ways
		at = maxf(0.0, at + dt * (1.0 if absf(s) < 0.25 else s * 4.5))
		if absf(s) >= 0.25 and fmod(t, 0.09) < dt: Sound.play("tick", -18.0, 1.5)
		if at > 26.0:
			at = 0.0
			Sound.play("tick")

	func _input(e: InputEvent) -> void:
		if ended or pause > 0.0 or not Mini.pressed(e):
			return
		get_viewport().set_input_as_handled()
		Sound.play("camera")
		pause = 1.0
		said = "A SMUDGE. A NORMAL SMUDGE."
		for i in GOOD.size():
			if at > GOOD[i][0] - 0.2 and at < GOOD[i][1] + 0.2:
				said = GOOD[i][2] if i not in got else "YES. WE'VE GOT THAT ONE."
				if i not in got:
					got.append(i)
					pause = 1.9
					Sound.play("clue")
					poof(area.position + Vector2(836, 150 + i * 40), "", UI.GREEN, 14, "star")

	func _draw() -> void:
		frame("THE BASEMENT MAN (0:40)", "%s winds the film. %s stops it. Find a knee and a face." % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(100, 60), Vector2(680, 360))
		var sh := Vector2(sin(at * 7.0) * 6 + sin(at * 3.1) * 10, cos(at * 5.3) * 6) if pause <= 0.0 else Vector2.ZERO
		if yard == null: # it's bigger than the picture, for shaking about in
			yard = Scenery.new(self, Vector2(740, 410), 214, {"sky": Color("a8b8a0"), "dim": 0.9})
			yard.ground(Color("6a7a50"), 6)
			yard.put(Scenery.house(2.6, 1.9, Color("9a8a74"), Color("6a4e42")), yard.floor_at(155, 218))
			for q: Array in [[330, 1.1], [430, 0.8], [600, 1.2], [690, 0.9], [20, 1.0]]: yard.prop("bush", q[0], 212, {}, q[0], q[1])
			yard.prop("tree", 640, 214)
			var n := yard.floor_at(530, 285)
			yard.m.box(n + Vector3(0, 0.45, 0), Vector3(0.1, 0.9, 0.1), Color("6a5a4a"), 1).soft(n + Vector3(0, 1.0, 0), Vector3(0.6, 0.34, 0.3), 0.08, Color("c8ccd0")).box(n + Vector3(0.32, 1.1, 0), Vector3(0.03, 0.2, 0.05), Color("c84a3a"))
			n = yard.floor_at(360, 306) # the gnome
			yard.m.cyl(n, 0.13, 0.1, 0.24, Color("4a6a9a")).ball(n + Vector3(0, 0.3, 0), Vector3.ONE * 0.09, Color("e0b89c")).ball(n + Vector3(0, 0.24, 0.05), Vector3(0.08, 0.1, 0.06), Color("f0ece0")).cyl(n + Vector3(0, 0.34, 0), 0.12, 0.01, 0.28, Color("c84a3a"))
			var b := Kit.Mesher.new()
			for i in 9: b.ball(Vector3(-4.4 + i * 1.1, 0.35, 0.1 * (i % 2)), Vector3(0.8, 0.62 + 0.1 * (i % 3), 0.5), Color("3a5a34"), 20)
			hedge = Scenery.alone(self, Kit.show(b.done()), Vector2(760, 110), {"tilt": 6.0})
		yard.stand(self, r.position + Vector2(340, 375) + sh, r)
		yard.stand(self, r.position + Vector2(344, 377) + sh, r, Color(1, 1, 1, 0.5)) # out of focus, on purpose
		# him
		var x := 150.0
		if at > 3.5: x = lerpf(150, 470, clampf((at - 3.5) / 7.0, 0, 1))
		if at > 18.5: x = lerpf(470, 345, clampf((at - 18.5) / 2.6, 0, 1))
		var fell := at > 21.2
		var p := r.position + Vector2(x, 190) + sh
		var walk := sin(at * (6.0 if at < 18.5 else 14.0)) * (8.0 if (at > 3.5 and at < 10.5) or (at > 18.5 and not fell) else 0.0)
		var him := Dolls.him_in({"shorts": true})
		if fell:
			var down := minf((at - 21.2) * 3.0, 1.0)
			for z: float in [-2.5, 2.5]: Dolls.draw(self, him, p + Vector2(40 + z, 84), 1.15, {"face": -1.0, "tip": -1.45 * down, "walk": 0.0, "clip": r, "tint": Color(1, 1, 1, 0.65)})
		else:
			var goes := walk != 0.0
			var look := at > 15.0 and at < 17.6
			for z: float in [-2.5, 2.5]: Dolls.draw(self, him, p + Vector2(z, 86), 1.15, {"tint": Color(1, 1, 1, 0.65), "face": 0.0 if look or not goes else 1.0 if at < 18.0 else -1.0, "walk": (3.4 if at > 18.5 else 1.4) if goes else 0.0, "gape": 0.8 if look else 0.0, "lids": 1.0 if look else 0.5, "clip": r})
			if at > 6.2 and at < 8.2: draw_arc(p + Vector2(8 - walk * 0.4, 54), 13, 0, TAU, 20, Color(1, 1, 0.8, 0.5), 2.0)
		draw_rect(r, Color(0.42, 0.5, 0.3, 0.16)) # it's an old film
		hedge.stand(self, r.position + Vector2(340, 372) + sh * 1.8, r)
		for i in 26:
			draw_rect(Rect2(r.position + Vector2(fmod(i * 97.0 + floorf(at * 14.0) * 53.0, 676), fmod(i * 61.0 + floorf(at * 14.0) * 31.0, 354)), Vector2(3, 2 + i % 6)), Color(1, 1, 1, 0.16))
		draw_rect(Rect2(area.position + Vector2(20, 58), Vector2(80, 366)), Color("121416"))
		draw_rect(Rect2(area.position + Vector2(780, 58), Vector2(80, 366)), Color("121416"))
		draw_rect(Rect2(r.position + Vector2(0, 360), Vector2(680, 74 if Settings.large else 84)), Color("121416")) # and not over the hint, which is taller then
		draw_rect(Rect2(area.position + Vector2(30, 46), Vector2(800, 14)), Color("121416"))
		text(r.position + Vector2(14, 28), "REC  0:%02d" % int(at * 40.0 / 26.0), 24, Color("e04a3a"), Kit.pc)
		for i in GOOD.size():
			draw_circle(area.position + Vector2(836, 150 + i * 40), 12, UI.GREEN if i in got else Color("2a2e30"))
		middle(Vector2(area.get_center().x, area.position.y + 456), LINES[clampi(int(at / 3.25), 0, 7)], 24, UI.TEXT)
		if pause > 0.0:
			shout(Vector2(area.get_center().x, area.position.y + 110), said, 34, UI.AMBER if said != "A SMUDGE. A NORMAL SMUDGE." else Color("ff8a6a"), Kit.title)

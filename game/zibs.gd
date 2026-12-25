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
	"ztread": "It's for walking, INDOORS. I've hung a coat on it, so nobody gets hurt.",
	"zcat": "Captain Crackers. Six legs. He's never told me what he knows.",
	"fountain": "They say if you make a wish, it throws a coin at you. It's always the eye.",
	"idol": "The Binder of All Things. It came from Earth. It joins what was apart. ...I got my finger in it once.",
	"snackstall": "Human snacks. It's gravel. I had three.",
	"giftshop": "Little snow domes, with a \"HOUSE\" in them. Humans live inside snow. It explains the coats.",
	"shoestall": "Left shoes. Why only left ones? Do humans have a right foot? NOBODY WILL SAY.",
	"museumcar": "\"The Human.\" Four wheels. Hard shell. I've got NOTES about this exhibit.",
	"museumpic": "\"Barb the Unafraid.\" They say she was a real human. They also say the Moon's real.",
	"case0": "The Binder's little brother. Praise.",
	"case2": "\"Food bag, worn.\" It smells of a foot, and of freedom.",
	"case3": "The royal scepter. Every human king has one, by the throne. For emergencies.",
	"case4": "The Bread Prison. Two at a time. They're let out when they're SORRY.",
	"case5": "Two hats, conjoined. For friends.",
	"glornacouch": "The good couch. We're not allowed on the good couch. We've had it for ninety years.",
	"glornatv": "Dr. Lance. He's lost his memory. I've seen this one. So has he.",
	"glornapic": "Mother and her bowling friend. She's got a very good human costume. She never takes it OFF.",
	"glornafridge": "\"NOT YOURS.\" \"ZIB.\" And one with nothing on it. That one's the government's.",
	"glornatupper": "Mother's boxes. Half of them say \"B. PLUNKETT\". It must be a brand.",
	"glornatable": "Two cups. Mother has a friend over every Thursday. She shuts the door.",
	"customs": "Transit. People go through there. They come back smelling of SHOES.",
	"homepad": "The far end of Lane 13. Mother says it's just for bowling. I don't bowl. Bowling's just gravity for quitters.",
	"mothercar": "Mother's saucer. I'm not insured. I'm not insured for ANYTHING.",
	"mildstreet": "Mild Street. I've lived here my whole life. I've been on it twice.",
	"auditsign": "Office of Planetary Audit. They keep saying they'll get around to Earth. As if it EXISTS.",
	"crossing": "\"Human Crossing.\" It's a joke sign. For tourists. ...I waited here for four hours once.",
	"conkit": "\"Build your own human.\" Some bones may be missing.",
	"kneebooth": "\"DO HUMANS HAVE KNEES?\" Two pamphlets. One says yes. One says \"KNEES\", and has a drawing of an elbow.",
	"flatbooth": "The Flat Earth Society. They say the Earth's a dish. With a LID. There's a casserole on the table, for evidence.",
	"soundbooth": "\"Genuine human sounds.\" It's a tape. \"Nnngh. My back.\" \"Where are my glasses.\" \"Not NOW, Karen.\" Chilling.",
	"hoaxbooth": "\"BLAD DEBUNKS.\" He's got a banner. He's got a LIGHT. I hate him so much.",
	"concoffee": "\"COFFEE.\" It's brown, it's hot, and it's a carpet sample.",
	"conboard": "Today: \"Do They Dream?\" \"Shoes: Why?\" \"Humans: Threat, Or Pet?\"",
	"conexit": "The way home. I could just go HOME.",
	"trophytable": "First prize: a real human umbrella. Second: half of one.",
	"coatman": "Contestant one. It hasn't moved. It's in its HEAD.",
	"contoilet": "\"HUMANS\" and \"OTHER\". ...It's a TRICK.",
}
const SHRUGS := ["It's probably nothing. That's what they WANT.", "I'll look that up. When I get home. Soon.", "Outside is so big. Who's it all FOR?", "I've read about these.", "Normal. SUSPICIOUSLY normal."]
const ACTUALLYS := ["Well, ACTUALLY, it's a Homo sapiens. Sapiens means \"with pants\".", "A common misconception. They have two eyes. TWO.", "There are nine kinds of human. One: Kevin.", "First, some background on the elbow.", "I'll keep it brief. It began with a duck.", "It's pronounced \"Ohio\". I have a chart."]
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


func _forum() -> Array:
	return [["DoYourOwn", [
		{"title": "HUMAN-CON TODAY. CIVIC DOME.", "from": "Blad_Debunks, 9,014 replies", "text": "Costumes compulsory. Come and laugh at the believers.\n\nSPECIAL EXHIBIT: \"NEW FOOTAGE\" of the so called BASEMENT MAN.\n\nIt's a guy in a suit. It's ALWAYS a guy in a suit.\n\n> BelieverInSurface: THEN WHO MADE THE SUIT, BLAD.\n\n> Blad_Debunks: a suit guy"},
		{"title": "Rules of the forum", "from": "BelieverInSurface, moderator", "text": "1. Humans are real.\n2. See rule 1.\n3. No cave gas. BLAD.\n4. Please do not tell my mother I post here."},
		{"title": "Lights UNDER my house, night 3,290", "from": "BelieverInSurface, 0 replies", "text": "Three lights. In a row. Going around a small green planet.\n\nMy mother says it's \"probably just Ohio\".\n\nWHAT IS AN OHIO.\n\n(edit: bump)\n(edit: hello)"},
		{"title": "I SAW A KNEE", "from": "Anonymous, 2 replies", "text": "It was in the distance. It bent.\n\n> BelieverInSurface: Which WAY?\n\n> Anonymous: i ran"}]],
		["Mail", [
		{"title": "DINNER", "from": "Mother (from upstairs)", "text": "ZIBBERT\n\nMEATLOAF AT SIX\n\nIT IS THE NEW RECIPE FROM BARB\n\nIT HAS A \"CRUST\"\n\nLOVE MOTHER\n\nPS WHY ARE MY LETTERS SO BIG"},
		{"title": "Your application", "from": "Department of Abduction", "text": "Dear Mr. Zib,\n\nThank you for applying two hundred and eleven times.\n\nThe Department does not exist. If it did, you would need to be able to go outside.\n\nPlease stop sending us drawings of knees."}]],
		["Shop", [
		{"title": "Human beard, glue on, one size", "from": "14 credits, bought 0 times", "text": "\"Look like the Basement Man!\"\n\nIn stock at HUMAN-CON.\n\n(In your basket for six years.)"},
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
			await say("Zib", "Another day on the front line. The surface. The humans. The SOCKS. Somebody has to watch ALL of it.")
			await say("Zib", "From down here. The truth makes my stalks itch.")
			g.hush()
			g.loose(),
		"on": {"vrig": func() -> void:
			Sound.play("boot")
			g.norb.position = g.place.spots["zib"]
			g.norb.turn(PI, true)
			g.norb.pose = "type"
			await g.play(Mini.Computer.new({"apps": _forum()}))
			g.norb.pose = "stand"
			await g.talk([["Zib", "HUMAN-CON. Today. In the Civic Dome. \"New footage of the BASEMENT MAN.\""], ["Zib", "New FOOTAGE. There hasn't been new footage in eleven YEARS."],
				["Zib", "It's at the Civic Dome. That's... outside. That's through the DOOR."], ["Zib", "..."], ["Zib", "I'll need a jacket."]])
			s.done("z_read")}},

	{"id": "z_out", "hero": "Zib", "no_cases": true, "place": "zib", "back": "room", "goal": "Get past Mother", "sub": "Upstairs. She'll be in the kitchen. She'll have QUESTIONS.", "at": "home:@Glorna", "need": ["z_leave"],
		"cast": folk,
		"on": {"@Glorna": func() -> void:
			await g.talk([["Glorna", "Zibbert? You're UP. You're up, and you're on the CARPET."], ["Zib", "I'm going out, Mother. It's for science."], ["Glorna", "OUT out?"], ["Zib", "To a dome."], ["Glorna", "Will there be other young people there?"], ["Zib", "There'll be EXPERTS."],
				["Glorna", "..."], ["Glorna", "You'll be home by supper. Whatever a supper is. You explained it twice."], ["Glorna", "Take a jacket. And if you see my friend Barb, be nice. She's in town for it. You'll know her, love. She's got a VERY good costume."]])
			s.done("z_leave")}},

	{"id": "z_tube", "hero": "Zib", "no_cases": true, "place": "home", "back": "hall", "goal": "Go to Human-Con", "sub": "The tube to the Civic Dome's on the plaza. Outside. Past all the sky.", "at": "home:contube", "need": ["z_there"],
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
			await say("Costume seller", "On the NECK? Nobody puts it on the NECK.")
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
			await g.talk([["Zib", "This is it. Forty seconds. Filmed by a \"Regular Steve\". From behind a bush."], ["Zib", "Everybody be QUIET. I'm going to go through it one frame at a time."]])
			await g.play(Footage.new())
			await g.talk([["Zib", "The hat. The coat. The way it looked at that mailbox. Like it OWED him something."], ["Zib", "You can't fake that. Nobody'd fake THAT."],
				["Blad", "Debunked! It's a guy in a suit!"], ["Zib", "It hasn't GOT a suit! It's got SHORTS!"], ["Blad", "Shorts guy. In a suit."], ["Zib", "..."], ["Zib", "I'm going to PROVE it, Blad. I'm going to go in there, and I'm going to talk to a professor."]])
			s.done("z_seen")}},

	{"id": "z_panel", "hero": "Zib", "no_cases": true, "place": "con", "back": "door", "goal": "Go to the panel", "sub": "\"Humans: Threat, Or Pet?\" Professor Gloob, in the lecture room. Back left.", "at": "con:@Professor Gloob", "need": ["z_quizzed"],
		"cast": folk,
		"on": {"@Professor Gloob": func() -> void:
			g.lock()
			await say("Professor Gloob", "Any questions? No? Then I have some for YOU. Three right answers, and you're in the final.")
			await say("Zib", "The final of WHAT?")
			await say("Professor Gloob", "Question one. What does a human keep in its pockets?")
			var ok := 0
			var i := await g.ask(["Its young", "Smaller pockets", "Its hands, when it doesn't know what to do"])
			ok += 1 if i == 2 else 0
			await say("Professor Gloob", ["That's a KANGAROO. Or a very small minivan.", "All the way down? Fascinating. Wrong.", "...I've never heard it put so SADLY. Correct."][i])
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
			await say("Zib", "Wow. Your costume's GOOD. Who did your WRINKLES?")
			await say("Mom", "Two boys and a mortgage, hon. Well, one boy. It feels like two.")
			g.hush()
			await g.play(Mini.Timing.new({"title": "BE A PERSON", "yes": "SO HUMAN.", "no": "TOO MANY ELBOWS.", "rounds": [["Walk into a room. Forget why.", 0.22, 0.85], ["Say \"working hard, or hardly working?\"", 0.18, 1.05], ["Sit down. Make the noise.", 0.14, 1.2]]}))
			Sound.play("cheer")
			await say("Professor Gloob", "The judges have decided! In third place: Barb!")
			await say("Professor Gloob", "Too much. Nobody's got THAT many teeth.")
			await say("Mom", "Oh, well. It's the taking part.")
			await say("Professor Gloob", "In second place: Zib!")
			await say("Professor Gloob", "And the winner. For stillness. For quiet dignity. For the HAT. It's the coat rack!")
			await say("Zib", "It's not even ENTERED! It's a COAT RACK!")
			await say("Professor Gloob", "And yet we all felt something.")
			g.hush()
			g.cam_back()
			g.loose()
			s.done("z_won")}},

	{"id": "z_barb", "hero": "Zib", "no_cases": true, "place": "con", "back": "stage", "goal": "Talk to Barb", "sub": "Contestant three. She's got a tray of something.", "at": "con:@Mom", "need": ["z_hanger"],
		"cast": folk,
		"on": {"@Mom": func() -> void:
			await g.talk([["Mom", "You were robbed, sweetie. Have a lemon bar."], ["Zib", "I don't care about winning. I want PROOF. I've built a radio. It's nine years of work. And it only gets Dr. Lance."],
				["Mom", "What've you got for an antenna, hon?"], ["Zib", "A fork."], ["Mom", "Oh, no. No, no. You want a coat hanger. Copper core. My son SWEARS by them. Here, have mine."],
				["Zib", "You've got a SON? Does he like humans?"], ["Mom", "...He's never met enough of them to say."],
				["Mom", "You could try 1280, on the dial. About ten at night. I'm not saying there's anybody there. I'm just saying, I'd LISTEN."], ["Zib", "How do you KNOW that?"], ["Mom", "Oh, I hear things. Through the floor."],
				["Mom", "You'll need batteries. Double A. And a jacket."]])
			Sound.play("item")
			g.ui.toast("Coat hanger", "Copper core. It smells of a different planet.", UI.AMBER)
			s.done("z_hanger")}},

	{"id": "z_wand", "hero": "Zib", "no_cases": true, "place": "con", "back": "door", "goal": "Find double A batteries", "sub": "The only two on the planet are in the Museum of Man. In the Magic Wand. It's shut.", "at": "home:case1", "need": ["z_batteries"], "hour": 22.0,
		"cast": func() -> void:
			folk()
			if G.place == "home":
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
			await g.talk([["Zib", "\"Magic Wand. Humans point it at the box, and become still.\""], ["Zib", "There's a little door. On the back. And behind the little door..."], ["Zib", "Two of them. Double A. Oh, they're BEAUTIFUL."],
				["Zib", "I'm not stealing. I'm borrowing. From HISTORY."]])
			Sound.play("item")
			g.ui.toast("AA batteries", "Liberated from a holy relic.", UI.AMBER)
			g.guards.clear()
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
			await g.play(Mini.Radio.new({"at": 64.0, "fine": 0.35, "from": 90.0, "say": "\"...crunch. ...crunch crunch...\""}))
			g.lock()
			await say("A human", "...and that's not a PLANE. That's what they WANT you to think. A plane's got a... hang on. This one's shaped like a dinosaur.")
			await say("Zib", "It's a voice. It's a VOICE. It's... eating. LOUDLY.")
			await say("Zib", "Okay. Okay okay okay. Nine years. What do I SAY?")
			var i := await g.ask(["Something wise", "Something about knees", "Hide under the desk"])
			await say("Zib", ["\"People of the surface...\" No. \"Greetings, warm ones...\" NO.", "\"Do they bend?\" Do they BEND? You can't OPEN with that!", "I'm under the desk. I'm under the desk with the microphone. This is fine."][i])
			await say("Zib", "Just ask it. Just ask it the one thing.")
			await say("Zib", "...IS... HUMAN... REAL...")
			g.hush()
			await g.wait(1.4)
			var said := int(G.choices.get("radio", 0)) # whatever he said that night
			await say("A human", ["Yes! Human real! Human very real! Human has a TRILBY!", "This is TruthHound_88! Identify yourself, or I'll... keep listening!", "Hi, yes, is this... is this the pizza place?"][said])
			await say("Zib", ["HUMAN REAL. HUMAN REAL! MOTHER! MOTHER, COME DOWN HERE! IT SPOKE!", "IT HAS A NAME. IT HAS NUMBERS IN THE NAME. MOTHER! MOTHER!", "WHAT IS PIZZA. IT IS A CODE. MOTHER! MOTHER, THEY HAVE CODES!"][said])
			await say("Glorna", "That's nice, love! Get off the line! I need to ring Barb!")
			await say("Zib", "...sorry, I have to go, she wants the line...")
			await say("A human", "Wait! WAIT!")
			g.hush()
			Sound.play("tick")
			await g.wait(1.6)
			g.norb.pose = "stand"
			await say("Zib", "...")
			await say("Zib", ["A TRILBY. It's called a TRILBY.", "Eighty EIGHT. There could be eighty seven MORE of them.", "PIZZA. It's called PIZZA."][said])
			g.hush()
			await g.wait(0.8)
			await g.go("home", "parlor", 45.0)
			g.norb.visible = false
			g.cam(Vector3(66.4, 0, 12.6), 8.0)
			g.ui.fade(0.0, 0.6)
			await say("Glorna", "Barb? It's me.")
			await say("Glorna", "He CALLED somebody. He went OUT, Barb. He talked to people. He came home, and he CALLED somebody.")
			await say("Glorna", "...")
			await say("Glorna", "No, I'm not crying. YOU'RE crying.")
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


# ================================================================ the famous footage
class Footage extends Mini:
	## Forty seconds of a human and a mailbox. Stop it on the three frames where you can see something.
	const LINES := ["Frame one. It comes out of the DWELLING.", "It's stopped. It's looking at the sun. It does NOT like the sun.", "It's walking. Look at the ARMS. They don't do anything.", "The mailbox. It's going to... it's opening it. It's a RITUAL.", "Bills. It's shouting at paper.", "It's seen the bush. It's looking RIGHT AT US.", "It's running. It's running the WRONG WAY.", "...It fell over a gnome."]
	const GOOD := [[6.4, 8.0, "THE KNEE. You can see the KNEE."], [15.2, 17.2, "IT LOOKED AT THE CAMERA."], [21.4, 23.4, "IT FELL OVER. NOBODY FAKES THAT."]]
	var at := 0.0
	var got: Array = []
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

	func blob(p: Vector2, r: Vector2, c: Color) -> void:
		for k in 4: # out of focus, on purpose
			draw_set_transform(p, 0.0, r / 20.0 * (1.35 - k * 0.14))
			draw_circle(Vector2.ZERO, 20, Color(c, 0.26 + k * 0.12))
		draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		frame("THE BASEMENT MAN (0:40)", "%s winds the film. %s stops it. Find a knee, a face, and the truth." % [Controls.key("move"), Controls.key("use")])
		var r := Rect2(area.position + Vector2(100, 60), Vector2(680, 360))
		draw_rect(r, Color("5a6a48"))
		var sh := Vector2(sin(at * 7.0) * 6 + sin(at * 3.1) * 10, cos(at * 5.3) * 6) if pause <= 0.0 else Vector2.ZERO
		draw_rect(Rect2(r.position, Vector2(680, 130)), Color("a8b8a0"))
		draw_rect(Rect2(r.position + Vector2(40, 50) + sh, Vector2(170, 150)), Color("8a7a68"))
		draw_rect(Rect2(r.position + Vector2(110, 110) + sh, Vector2(44, 90)), Color("4a3a34"))
		draw_colored_polygon(PackedVector2Array([r.position + Vector2(26, 52) + sh, r.position + Vector2(125, 6 + 4) + sh, r.position + Vector2(224, 52) + sh]), Color("5a4238"))
		var box := r.position + Vector2(500, 190) + sh
		draw_rect(Rect2(box + Vector2(-4, 0), Vector2(8, 70)), Color("5a4a3a"))
		blob(box, Vector2(22, 14), Color("c8ccd0"))
		blob(r.position + Vector2(330, 262) + sh, Vector2(10, 20), Color("c84a3a")) # the gnome
		# him
		var x := 150.0
		if at > 3.5: x = lerpf(150, 470, clampf((at - 3.5) / 7.0, 0, 1))
		if at > 18.5: x = lerpf(470, 345, clampf((at - 18.5) / 2.6, 0, 1))
		var fell := at > 21.2
		var p := r.position + Vector2(x, 190) + sh
		var walk := sin(at * (6.0 if at < 18.5 else 14.0)) * (8.0 if (at > 3.5 and at < 10.5) or (at > 18.5 and not fell) else 0.0)
		if fell:
			p += Vector2(-20, 66)
			blob(p, Vector2(58, 20), Color("2b2a30"))
			blob(p + Vector2(-60, 4), Vector2(16, 14), Color("e0b89c"))
			blob(p + Vector2(-96, -34 + minf(at - 21.2, 1.0) * 30.0), Vector2(22, 8), Color("26242c"))
			blob(p + Vector2(60, -8), Vector2(9, 18), Color("e0b89c"))
		else:
			blob(p + Vector2(-9 + walk, 64), Vector2(8, 24), Color("e0b89c"))
			blob(p + Vector2(9 - walk, 64), Vector2(8, 24), Color("e0b89c"))
			if at > 6.2 and at < 8.2: draw_circle(p + Vector2(12 - walk, 58), 7, Color("f0c8ac"))
			blob(p + Vector2(0, 14), Vector2(30, 44), Color("2b2a30"))
			blob(p + Vector2(0, -40), Vector2(17, 18), Color("e0b89c"))
			blob(p + Vector2(0, -58), Vector2(27, 8), Color("26242c"))
			blob(p + Vector2(0, -68), Vector2(16, 11), Color("26242c"))
			if at > 15.0 and at < 17.6:
				for e: float in [-6.0, 6.0]:
					draw_circle(p + Vector2(e, -41), 5, Color.WHITE)
					draw_circle(p + Vector2(e, -41), 2.2, Color.BLACK)
				draw_circle(p + Vector2(0, -29), 5, Color("5a2a24"))
		for i in 3: # the bush it was filmed from
			blob(r.position + Vector2(165 + i * 175, 366) + sh * 1.8, Vector2(98, 46), Color("2f4a2a"))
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

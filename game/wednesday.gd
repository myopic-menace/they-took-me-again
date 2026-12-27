class_name Wednesday
extends RefCounted
## SPOILERS. The chapter on Route 9: two mattress stores, one Bureau, and the only people who ever read his reports.
## Steps work as in story.gd.

const BEDS := {"bed1": "Too soft. It's like lying on an apology.", "bed2": "Too firm. It's like lying on a fact.", "bed3": "It's tartan. I can HEAR it.",
	"bed5": "Oh no. Oh, it's perfect. I live here now. This is my... NO. The truth, Norbert. Get up."}
const SHOOED := ["Sir. You're not here.", "Neither am I, sir. That's policy.", "I'm going to walk you back to where you never were."]

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void:
	s = story


func say(who: String, words: String) -> void:
	await s.say(who, words)


func agents(list: Array) -> void:
	for q: Array in list:
		g.place.person("Agent", q[1], q[2], q[3], q[4], q[0])


func shooed() -> void:
	var n := int(G.looked.get("shooed", 0))
	G.looked["shooed"] = n + 1
	await say("Agent Khaki", SHOOED[n % SHOOED.size()])
	g.hush()
	await g.go("bunker", "landing" if not G.did("coat") else "cloak", 90.0)
	g.ui.fade(0.0, 0.4)


func steps() -> Array:
	return [
	{"id": "card", "place": "basement", "spot": "room", "hour": 11.0, "title": ["WEDNESDAY", "The Men in Beige"], "goal": "Check the computer", "at": func() -> String: return "basement:pc" if not G.did("no_mouse") else "pudding:@Mom", "need": ["no_mouse", "card"], "gives": ["card"],
		"goals": [["no_mouse", "Check the computer", "Something's different. It smells like... lemon."], ["card", "Ask Mom who's been down here", "Upstairs. She'd open the front door to anybody."]],
		"run": func() -> void:
			await g.dropped("They're getting closer. That was nearly the rug.")
			await g.talk([["Norb", "Hang on. Somebody's been down here."], ["Norb", "My sodas are in ALPHABETICAL ORDER."]]),
		"on": {"pc": func() -> void:
				if G.did("no_mouse"):
					g.bark("No mouse. I've been declawed.")
					return
				await g.talk([["Norb", "The mouse. They took my mouse. They left the cable. They COILED it."], ["Norb", "And there's a receipt. \"ONE MOUSE. BORROWED. BY NOBODY.\""], ["Norb", "This was professionals."]])
				s.done("no_mouse"),
			"@Mom": func() -> void:
				if not G.did("no_mouse"):
					await s._chat("Mom")
					return
				if G.did("dish"): await g.talk([["Norb", "Mother. I've brought your dish back. It was in space."], ["Mom", "Oh, good! Did they wash it?"], ["Norb", "(She's in shock.) ...They let it soak."], ["Mom", "And where's the lid, hon?"], ["Norb", "The lid's evidence."], ["Mom", "Then I'll put you down for one lid."]])
				await g.talk([["Norb", "Now. Who was in my basement?" if G.did("dish") else "Mother. Who was in my basement?"], ["Mom", "Oh! Two nice young men. Such soft voices. I gave them meatloaf."], ["Norb", "What did they look like?"], ["Mom", "You know, I couldn't tell you. I was looking right at them."], ["Mom", "They were sort of... beige."],
					["Norb", "The Men in BLACK, Mother?"], ["Mom", "No, hon. Beige. It was very slimming."], ["Mom", "They left a card. They asked me not to read it, so I had it laminated."]])
				g.give("card")
				await g.talk([["Norb", "\"BUREAU OF NOT ALIENS. WE WEREN'T HERE.\" And an address, crossed out."], ["Norb", "That's who WRITES BACK. Two hundred and twelve reports, and two hundred and twelve times it was a balloon. And now they've been in my chair."], ["Norb", "One more thing, Mother. BIG PASTA. What do you know?"], ["Mom", "I like the little bow ties, hon."], ["Norb", "...She doesn't know anything. If anyone saw which way they went, it's the woman who's never once looked away."]])
				s.done("card")}},

	{"id": "plate", "place": "pudding", "goal": "Ask Mrs. Hendershot what she saw", "sub": "Next door. She'll have the time, the plate, and an opinion.", "at": "pudding:@Mrs. Hendershot", "need": ["plate"],
		"on": {"@Mrs. Hendershot": func() -> void:
			await g.talk([["Mrs. Hendershot", "9:02 AM. Beige car. Two men, beige. They parked properly. I didn't like it."], ["Norb", "Did you get the plate?"], ["Mrs. Hendershot", "I got a photo, a sketch, and a rubbing. And I don't like what they say."], ["Norb", "Show me everything."]])
			var saw := await g.play(FirstGames.play("numberplate"))
			await g.talk(([["Mrs. Hendershot", "There. You only had to look at it properly, dear."]] if saw < 0.7 else []) + [["Norb", "\"N0T-1.\" ...NOT ONE. Not one WHAT?"], ["Mrs. Hendershot", "That's what I made it, dear. I thought it was my glasses. I've had them cleaned twice."], ["Norb", "It isn't your glasses, Ida."], ["Mrs. Hendershot", "...Well. That's nice to know. One does wonder."], ["Norb", "You're wasted on begonias."],
				["Mrs. Hendershot", "They went out to Route 9. By the mattress stores."], ["Norb", "...The mattress stores."], ["Mrs. Hendershot", "Two of them. Side by side. I've watched for thirty years and I've never seen anybody carry out a mattress. Not in daylight, dear."], ["Norb", "I KNEW it. I've always known it. I've got a pamphlet."], ["Mrs. Hendershot", "Will you take a cookie for the bus?"], ["Norb", "I can't. I'm working."], ["Mrs. Hendershot", "No. Well. They keep, dear."]])
			s.done("plate")}},

	{"id": "bus", "place": "pudding", "goal": "Take the bus to Route 9", "sub": "The Number 9 stops on Gravy Boulevard, just west of the lanes.", "at": "pudding:busstop", "need": ["rode"], "verbs": {"busstop": "Take the Number 9"},
		"on": {"busstop": func() -> void:
			await _first_bus()
			await g.talk([["Norb", "Public transport. Strangers. Seats with a pattern. This had better be worth it."]])
			await s._travel("east", "bus")
			await g.talk([["Norb", "Route 9. I haven't been out here since the school trip. I wasn't invited then, either."], ["Norb", "And there they are. Two mattress stores. One beige car. Zero customers."]])
			s.done("rode")}},

	{"id": "beds", "place": "east", "back": "road", "goal": "Look into the mattress stores", "at": func() -> String: return "east:@The Mattress King" if not G.did("king") else ("east:@The Mattress Queen" if not G.did("queen") else "east:bed4"), "need": ["king", "queen", "fell"],
		"goals": [["king", "Question the Mattress King", "The red one. \"SALE ENDS NEVER\"."], ["queen", "Question the Mattress Queen", "Next door. \"NOT RELATED\"."], ["fell", "Find the bed that isn't a bed", "In the King's store. \"Look for the one with no dust.\""]],
		"verbs": {"bed1": "Lie on The Budget", "bed2": "Lie on The Baron", "bed3": "Lie on The Duke", "bed4": "Lie on The Agent", "bed5": "Lie on The King Himself"},
		"on": {"@The Mattress King": func() -> void:
				if G.did("king"):
					await g.talk([["The Mattress King", Fresh.of(["The sale is still on, sir. It can't stop. We've tried.", "Please don't tell the Queen I'm afraid of her."])]])
					return
				g.lock()
				await say("The Mattress King", "Welcome. To Mattress King. I am a salesman. I sell the beds.")
				await say("Norb", "I'd like to buy a mattress.")
				await say("The Mattress King", "...")
				await say("The Mattress King", "Nobody's ever said that before. I don't know what happens now.")
				var i := await g.ask(["\"You take my money.\"", "\"You ring the bell.\"", "\"You tell me who you WORK for.\""])
				await say("The Mattress King", ["That sounds stressful for both of us.", "We don't have a bell. We have a button. We're not allowed to press the button.", "The King. I'm... I'm the King. I work for me. It's a small business."][i])
				await say("Norb", "Whose beige car is that?")
				await say("The Mattress King", "What car? What's beige? I've never seen a color in my life.")
				await say("Norb", "Then I'll just take a nap. On ALL of them.")
				g.hush()
				g.loose()
				s.done("king"),
			"@The Mattress Queen": func() -> void:
				if G.did("queen"):
					await g.talk([["The Mattress Queen", Fresh.of(["No dust. That's all I'm saying. NO dust.", "He wears that crown at HOME, you know."])]])
					return
				g.lock()
				await say("The Mattress Queen", "Did HE send you? What did he say about my prices?")
				await say("Norb", "Ma'am, how long have you worked next door to him?")
				await say("The Mattress Queen", "Thirty years. Same training. Same exam. And who gets the store with the good carpet? HIM.")
				await say("Norb", "What training?")
				await say("The Mattress Queen", "...Bed training.")
				await say("The Mattress Queen", "I'll tell you one thing about that man. He's got a bed he won't sell. It's had its plastic on since 1989. Look for the dust. There ISN'T any.")
				await say("Norb", "So somebody's using it.")
				await say("The Mattress Queen", "Twice a day. And they never wipe their feet.")
				g.hush()
				g.loose()
				s.done("queen"),
			"bed1": func() -> void: await lie("bed1"), "bed2": func() -> void: await lie("bed2"), "bed3": func() -> void: await lie("bed3"), "bed5": func() -> void: await lie("bed5"),
			"bed4": func() -> void:
				await on_bed("bed4")
				await say("Norb", "Plastic wrap. No dust. And two footprints, on the pillow.")
				var king: Person = g.place.folk.get("The Mattress King")
				if king:
					g.face(king, g.norb)
					await say("The Mattress King", "Sir. Sir! Not THAT one, sir, that one's not a...")
				g.hush()
				Sound.play("slam")
				g.stage.shake = 0.7
				g.bark("AAAAAAAAAAAAAAA")
				var t := g.create_tween()
				t.tween_property(g.norb, "position:y", -4.0, 0.5).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
				await g.wait(0.4)
				await g.ui.fade(1.0, 0.25)
				g.norb.position.y = 0.0
				g.loose()
				G.flags["king"] = true
				G.flags["queen"] = true
				s.done("fell")}},

	{"id": "coat", "place": "bunker", "spot": "landing", "turn": 90.0, "title": ["UNDER ROUTE 9", "The Bureau of Not Aliens"], "goal": "Find something to wear", "sub": "The cloakroom's across the corridor. Everyone here is very, very beige.", "at": "coats", "need": ["coat"], "wears": {"coat": "beige"},
		"cast": func() -> void:
			g.guard("Agent Khaki", "Agent", [Vector3(12.6, 0, 17.4), Vector3(27, 0, 17.4)], {"speed": 1.4})
			g.guard("Agent Sand", "Agent", [Vector3(44, 0, 17.4), Vector3(30, 0, 17.4)], {"speed": 1.3}),
		"caught": shooed,
		"run": func() -> void:
			g.lock()
			g.norb.position = Vector3(6.6, 0.5, 17.4)
			g.norb.pose = "lie"
			g.ui.fade(0.0, 0.8)
			await g.wait(1.0)
			await say("Norb", "Ow. Mattresses. They fell me onto mattresses. That's... considerate.")
			await say("Loudspeaker", "Attention. There is nobody on the landing. Please continue not noticing.")
			await say("Norb", "A secret base. Under a mattress store. Somebody owes me SUCH an apology.")
			await say("Norb", "But I stick out down here. I've got COLORS on.")
			g.hush()
			g.norb.pose = "stand"
			g.norb.position = g.place.spots["landing"]
			g.loose(),
		"on": {"coats": func() -> void:
			G.flags["coat"] = true
			g.dress("coat", "beige")
			Sound.play("item")
			await g.talk([["Norb", "Beige coat. Beige lining. A tag: \"ONE SIZE FITS NOBODY YOU'D REMEMBER\"."], ["Norb", "I can feel my personality leaving."]])
			await _unseen()
			await g.talk([["Norb", "There's a card in the pocket. \"WALK. DON'T RUN. DON'T SNEAK. DON'T EXPLAIN THINGS.\" ...Oh, this is going to be hard."]])
			s._check()}},

	{"id": "blend", "place": "bunker", "back": "cloak", "goal": "Find out where they keep my reports", "sub": "Department of Denials. Walk like a normal person. Don't run, and DON'T sneak.", "at": "@Agent Ecru", "need": ["blend"],
		"cast": func() -> void:
			patrol()
			agents([["Agent Ecru", 27.4, 13.6, 0, "stand"], ["Agent Oatmeal", 22.6, 8.0, 200, "sit"], ["Agent Fawn", 31.0, 12.2, 200, "sit"]]),
		"caught": shooed,
		"run": func() -> void: g.bark("Be boring, Norbert. Think about gravel."),
		"on": {"@Agent Ecru": func() -> void:
			g.lock()
			await say("Agent Ecru", "Good morning. I don't recognize you. Well done.")
			await say("Norb", "Thank you. I've been practicing.")
			var first := true
			for q: Array in [["How was your weekend?", ["\"It had two days in it.\"", "\"I was TAKEN by a ship.\"", "\"I learned to juggle.\""], ["", "Hm. That's a lot of capital letters.", "Juggling. That's... quite interesting."]],
					["Did you see anything in the sky last night?", ["\"Three lights and a mothership.\"", "\"No. It was up.\"", "\"Define 'sky'.\""], ["Three WHAT?", "", "I'd rather not. It's above my pay grade."]],
					["And how do you take your coffee?", ["\"With truth.\"", "\"Iced, with sprinkles.\"", "\"In a cup.\""], ["We don't stock that.", "SPRINKLES? Are you all right?", ""]]]:
				var ok: int = q[2].find("")
				while true:
					await say("Agent Ecru", q[0])
					s.right = ok
					var i := await g.ask(q[1])
					s.right = -1
					if first: G.choices["weekend"] = i # it gets around
					first = false
					if i == ok:
						break
					Sound.play("bonk", -8.0)
					await say("Agent Ecru", q[2][i])
					await say("Agent Ecru", "Let's try that again. More like a wall this time.")
			await say("Agent Ecru", "Wonderful. I've forgotten you already. What do you need?")
			await say("Norb", "The Plunkett reports. All two hundred and twelve.")
			await say("Agent Ecru", "You and everyone else. They're in the Reading Room. It's Wednesday. Nobody gets in on a Wednesday.")
			await say("Norb", "What would clear the building?")
			await say("Agent Ecru", "Only a smell. The machine's across the corridor. Please don't. ...I've said too much. I've said NINE sentences.")
			g.hush()
			g.loose()
			s.done("blend")}},

	{"id": "gas", "place": "bunker", "back": "denial", "goal": "Look at the machine", "sub": "The green door, across the corridor. Walk. Don't run.", "at": "gasmachine", "need": ["gassed"], "verbs": {"gasmachine": "Look at the machine"},
		"cast": func() -> void:
			patrol()
			agents([["Agent Ecru", 27.4, 13.6, 0, "stand"], ["Agent Oatmeal", 22.6, 8.0, 200, "sit"], ["Agent Fawn", 31.0, 12.2, 200, "sit"]]),
		"caught": shooed,
		"on": {"gasmachine": func() -> void:
			g.lock()
			g.cam(Vector3(32.4, 0, 22.4), 8.5)
			await say("Norb", "\"SWAMP GAS, GENUINE. MARK FOUR.\"")
			await say("Norb", "They MAKE it. Every time there's a light in the sky, they squirt this out and call the Sheriff.")
			await say("Norb", "So when Dale said it was swamp gas...")
			await say("Norb", "...it WAS swamp gas.")
			await say("Norb", "I need a minute.")
			await say("Norb", ["\"DO NOT USE INDOORS. DO NOT USE NEAR A SHERIFF.\" It's all on the label.", "It's a good floor. It's never told me it was something else.", "You were only doing your job. I'm not angry at you."][await g.ask(["(Read the label again.)", "(Sit down on the floor.)", "(Say something to the machine.)"])])
			g.hush()
			await g.wait(0.8)
			await say("Norb", "Right. The pipe goes up and out to the town. But if I turn a few of these around, it goes to the BREAK ROOM.")
			g.hush()
			g.loose()
			await g.play(Pipes.new({"title": "SWAMP GAS, MARK FOUR", "to": "BREAK ROOM", "room": "plant"}))
			g.lock()
			Sound.play("fizz")
			g.stage.shake = 0.5
			await say("Loudspeaker", "Attention. There is a smell. It is not a smell. Please leave in an ordinary manner.")
			if int(G.choices.get("weekend", 0)) == 1: await say("Loudspeaker", "Attention. Nobody was taken by a ship this weekend. If you were, please use the other stairs.")
			elif int(G.choices.get("weekend", 0)) == 2: await say("Loudspeaker", "Attention. If you have learned to juggle, please do not do it on the stairs.")
			await say("Norb", "Oh, that's RIPE. That's an alibi and a half.")
			g.hush()
			g.cam_back()
			g.guards.clear()
			for n: String in g.place.folk.keys():
				g.place.drop(n)
			g.place.unlock("readdoor")
			g.loose()
			s.done("gassed")}},

	{"id": "reading", "place": "bunker", "back": "gas", "goal": "Get into the Reading Room", "sub": "The red door at the end of the corridor.", "at": "reportwall", "need": ["read_out"], "gives": ["mouse"], "takes": ["card"], "clues": ["beige"], "wears": {"coat": ""}, "verbs": {"reportwall": "Look at the books"},
		"cast": func() -> void:
			g.place.unlock("readdoor")
			agents([["Agent Beige", 42.0, 23.8, 40, "sit"], ["Agent Taupe", 46.0, 23.8, 320, "sit"]]),
		"on": {"reportwall": func() -> void:
			g.lock()
			var beige: Person = g.place.folk["Agent Beige"]
			var taupe: Person = g.place.folk["Agent Taupe"]
			g.cam(Vector3(44.0, 0, 22.8), 9.0)
			await say("Agent Beige", "\"...and then the third light went OUT, like an eye that had seen enough. And I, alone, on the lawn, ate a corn nugget.\"")
			await say("Agent Taupe", "Oh, that's good. Oh, he's so good.")
			await say("Norb", "That's mine. That's report ninety one.")
			g.face(beige, g.norb)
			g.face(taupe, g.norb)
			beige.pose = "stand"
			taupe.pose = "stand"
			Sound.play("alert")
			await say("Agent Taupe", "There's nobody here. Sir, there's nobody... wait.")
			await say("Agent Beige", "The hat. The socks. It's him.")
			await say("Agent Taupe", "TruthHound_88?")
			await say("Norb", "...You read them?")
			await say("Agent Beige", "Every Wednesday. Out loud. We've had them bound.")
			await say("Norb", ["It's report 88. Somebody's kept their place. With a ribbon. With a clover.", "It's all the hums. They've put my hums together. There's footnotes.", "\"Gnomes: see Lawns. Lawns: see Gnomes.\" That's... that's how I'd have done it."][await g.ask(["(Open the one with a ribbon in it.)", "(Open the thickest one.)", "(Look something up in the index.)"])])
			await say("Agent Taupe", "Report 114. The geese. I had to go and stand in the corridor.")
			await say("Norb", "You wrote back that it was a BALLOON! Two hundred and twelve TIMES!")
			await say("Agent Beige", "We have to. It's the job. We're only allowed to say one word about any of it.")
			await say("Norb", "What word?")
			await say("Agent Beige", "No.")
			var i := await g.ask(["\"Are there aliens?\"", "\"Am I crazy?\"", "\"Did something happen here in 1989?\""])
			await say("Norb", ["Are there aliens?", "Am I crazy?", "Did something happen here in 1989?"][i])
			await say("Agent Beige", "No.")
			if i == 1:
				await say("Agent Taupe", "That one was just the truth.")
			else:
				await say("Norb", "You're nodding.")
				await say("Agent Beige", "No, I'm not.")
				await say("Norb", "You're nodding REALLY hard.")
			await say("Agent Taupe", "We definitely don't have a photo. And I'm definitely not leaving it on this table while I look at the ceiling.")
			g.hush()
			await g.wait(0.7)
			await say("Norb", "\"PUDDING LANES. A THURSDAY, 1989. NOTHING HAPPENED.\" It's a photo of the bowling alley. At night. It's glowing.")
			await say("Norb", "\"Nothing\" is underlined. Twice.")
			g.clue("beige")
			await say("Agent Taupe", "We can't stop anything, you know. There are only nine of us, and one of us is a plant.")
			s.score("cozy")
			await say("Agent Beige", "But you keep writing. And as long as somebody's asking, they have to keep paying us to say no.")
			await say("Agent Beige", "Here's your mouse. We cleaned it. We only wanted to see where the MAGIC happened.")
			g.give("mouse")
			await say("Norb", "Eleven years. I thought nobody was...")
			await say("Norb", "...Well. ACTUALLY. I could read you one.")
			i = await g.ask(["(Report 140. The hum.)", "(Report 62. The mail carrier.)", "(Report 203. The one with a diagram.)"])
			await say("Norb", ["The one you want is report 140. The hum. I did voices.", "The one you want is report 62. The mail carrier. You've got to do the walk.", "The one you want is report 203. There's a diagram. It only works if it's read out loud."][i])
			await say("Agent Taupe", ["He did voices.", "There's a walk.", "We've had it upside down."][i])
			g.hush()
			g.loose()
			G.choices["report"] = i # it comes up through the beds
			var how := await g.play(FirstGames.play("aloud", {"n": i}))
			g.lock()
			await say("Agent Taupe", "I felt that in my lanyard." if how > 0.7 else "I know that one by heart. I've never heard it with THOSE words in it.")
			await say("Agent Beige", "Could you do another? ...Could you do four?")
			g.hush()
			await g.ui.fade(1.0, 1.0)
			if not g.robot:
				await g.ui.title("FOUR REPORTS LATER", "He did all the voices", 2.0)
			g.dress("coat", "")
			g.cam_back()
			g.loose()
			s.done("read_out")}},

	{"id": "busride", "place": "east", "spot": "road", "turn": 45.0, "hour": 19.0, "goal": "Catch the bus home", "sub": "Or have a look around first. Route 9's got files of its own now.", "at": "east:busback", "need": ["bused"], "verbs": {"busback": "Take the bus home to bed"},
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await g.talk([["Norb", "They clapped. People clapped. Beige people. But people."], ["Norb", "1989. Pudding Lanes. Something happened on a Thursday. And tomorrow's Thursday."], ["Norb", "Bed first. In a bed that's a bed."]]),
		"on": {"busback": func() -> void:
			await _last_bus()
			g.lock()
			Sound.play("whoosh")
			await g.ui.fade(1.0, 0.8)
			g.loose()
			s.done("bused")}},
	]


## Somebody at the stop talks to him, and he's been trained for it.
func _first_bus() -> void:
	const HIM := "Grandpa With A Thermos"
	if G.looked.get("chatted", false) or g.place == null or g.place.key != "pudding": return
	g.lock()
	var at: Vector3 = g.place.nearest_free(g.norb.position + Vector3(4.4, 0, 1.2))
	var k: Person = g.place.person(HIM, at.x, at.z, 270, "stand", "Grandpa, at the stop")
	if not g.robot: await g.walk(k, g.place.nearest_free(g.norb.position + Vector3(1.4, 0, 0.2)), 1.7)
	g.face(k, g.norb)
	g.face(g.norb, k)
	g.loose()
	await g.talk([[HIM, "Is this where the Nine stops?"], ["Norb", "(He's talking. There's nobody else here. He means me.)"], ["Norb", "(It's Experiment Two. You've had TRAINING for this, Norbert.)"]])
	var i := await g.ask(["\"How about that weather?\"", "\"Do you have any hobbies?\"", "(Look at your sandals.)"])
	await g.talk([[[HIM, "I can't complain. My knees would, but I don't ask them."], ["Norb", "I've got knees."], [HIM, "Well, there you go."]], [[HIM, "Birds. I'm no good at it. They see me coming."], ["Norb", "They see EVERYBODY coming. That's what they're for."], [HIM, "Is that so. And yourself?"], ["Norb", ["I hunt aliens.", "I moderate.", "...Who's asking?"][int(G.choices.get("hobby", 0)) % 3]], [HIM, "Well. It's good to keep busy."]],
		[[HIM, "Those are good sandals."], ["Norb", "...Thank you. I've had them since they were new."], [HIM, "That's the time to get them."]]][i])
	await g.talk([["Norb", "(That was a whole conversation. Nobody was hurt.)"], ["Norb", "Here it comes. After you, sir."], [HIM, "Oh, I'm not going anywhere, son. I just like to ask."]])
	G.looked["chatted"] = true


## The King locks up, and he's waiting for the same bus.
func _last_bus() -> void:
	var k: Person = g.place.folk.get("The Mattress King") if g.place and g.place.key == "east" else null
	if k == null or WeeHours.away(k): return
	g.lock()
	if not g.robot:
		k.position = g.place.nearest_free(g.norb.position + Vector3(4.6, 0, -1.6))
		await g.walk(k, g.place.nearest_free(g.norb.position + Vector3(1.4, 0, -0.3)), 1.9)
	g.face(k, g.norb)
	g.face(g.norb, k)
	g.loose()
	await g.talk([["The Mattress King", "Is this the line?"], ["Norb", "It's a bench."], ["The Mattress King", ["Somebody was HUMMING under bed four. All afternoon. I didn't sell a thing.", "Somebody was walking around under bed four. Then they were skipping.", "Somebody was shouting about a duck. Under bed four. For an hour."][int(G.choices.get("report", 0)) % 3]], ["Norb", "...There's nothing under there."], ["The Mattress King", "That's what the two gentlemen said."],
		["The Mattress King", "You lay down on all of them today. I went home at lunch and told my mother."], ["Norb", "Do you ever sell one?"],
		["The Mattress King", "Once. In 1989. A lady came in at midnight, in curlers. She wanted eight and a half feet of it."], ["Norb", "Who's eight and a half feet tall?"], ["The Mattress King", "A friend who was staying over, she said. She paid in casserole."], ["Norb", "...In curlers."]])
	G.looked["nine"] = true
	var i := await g.ask(["\"What kind of casserole?\"", "\"Which way did she go?\"", "\"It was a good store today.\""])
	await g.talk([[["The Mattress King", "Tuna, sir. I wrote it on the receipt."], ["Norb", "Lots of people make tuna. It's a very popular fish."]], [["The Mattress King", "Up, sir. I've always said \"up the road\". But it was more just up."]],
		[["The Mattress King", "..."], ["The Mattress King", "I'll leave the light on over The King Himself, sir. In case you're ever tired."]]][i])


## He tries it out on somebody. It works, and he'd rather it didn't.
func _unseen() -> void:
	var at: Vector3 = g.place.nearest_free(g.norb.position + Vector3(4.0, 0, 1.0))
	var a: Person = g.place.person("Agent Flax", at.x, at.z, 270, "stand")
	g.lock()
	if not g.robot: await g.walk(a, g.place.nearest_free(g.norb.position + Vector3(1.4, 0, 0.3)), 3.4)
	g.face(a, g.norb)
	g.face(g.norb, a)
	g.loose()
	await g.talk([["Agent Flax", "Was there a man in here just now? Hat, sandals, opinions?"], ["Norb", "...No."], ["Agent Flax", "Thought not. Thank you, nobody."], ["Norb", "It works. ...He looked right at me. I had things to SAY to him."]])
	g.place.drop("Agent Flax")


func patrol() -> void:
	g.guard("Agent Khaki", "Agent", [Vector3(12.6, 0, 17.4), Vector3(26, 0, 17.4)], {"speed": 1.4})
	g.guard("Agent Sand", "Agent", [Vector3(44, 0, 17.4), Vector3(28, 0, 17.4)], {"speed": 1.3})


func on_bed(id: String) -> void:
	g.lock()
	var at: Vector3 = g.place.things[id].at
	g.norb.position = Vector3(at.x, 0.72, at.z + 0.75)
	g.norb.rotation.y = 0.0
	g.norb.turn(0.0, true)
	g.norb.pose = "lie"
	await g.wait(0.6)


func lie(id: String) -> void:
	await on_bed(id)
	await say("Norb", BEDS[id])
	g.hush()
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(g.place.things[id].at + Vector3(0, 0, 1.6))
	g.loose()


# ================================================================ pipes

class Pipes extends Mini:
	## Turn the pieces until the gas gets from the machine to the vent.
	const W := 7
	const H := 4
	const DIRS := [Vector2i(0, -1), Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0)]
	var kind: Array = [] # which ways each piece opens, before turning
	var turned: Array = []
	var spin: Array = []
	var at_ := Vector2i(0, 1)
	var wet := {}
	var from := 1
	var to := 2
	var fill := 0.0
	var by: Looker = null # who's watching, along the bottom
	var far := 0

	func matters() -> int: return 1

	func begin() -> void:
		for i in W * H:
			kind.append([[0, 2], [0, 1], [0, 1], [0, 1, 2]][randi() % 4])
			turned.append(randi() % 4)
			spin.append(0.0)
		# lay a wandering way through, so there is always an answer
		var y := from
		var enter := 3
		for x in W:
			var goal := randi() % H if x < W - 1 else to
			while y != goal:
				var step := 2 if goal > y else 0
				kind[y * W + x] = [0, 1] if enter == 3 else [0, 2]
				enter = (step + 2) % 4
				y += signi(goal - y)
			kind[y * W + x] = [0, 2] if enter == 3 else [0, 1]
			enter = 3
		_flow()
		while won():
			turned[randi() % turned.size()] = randi() % 4
			_flow()
		if o.has("by"): by = Looker.new(o.by)
		far = reach()

	## How many it's got through.
	func reach() -> int: return wet.size()

	func auto() -> void:
		end()

	func opens(i: int) -> Array:
		var l: Array = []
		for k: int in kind[i]:
			l.append((k + int(turned[i])) % 4)
		return l

	func _flow() -> void:
		wet = {}
		if 3 not in opens(from * W):
			return
		var q: Array = [Vector2i(0, from)]
		wet[q[0]] = true
		while not q.is_empty():
			var c: Vector2i = q.pop_back()
			for k: int in opens(c.y * W + c.x):
				var n: Vector2i = c + DIRS[k]
				if n.x < 0 or n.y < 0 or n.x >= W or n.y >= H or wet.has(n):
					continue
				if (k + 2) % 4 in opens(n.y * W + n.x):
					wet[n] = true
					q.append(n)

	func won() -> bool:
		return wet.has(Vector2i(W - 1, to)) and 1 in opens(to * W + W - 1)

	func turn_piece() -> void:
		var i := at_.y * W + at_.x
		turned[i] = (turned[i] + 1) % 4
		spin[i] = -1.0
		Sound.play("tick")
		_flow()
		if won():
			Sound.play("win")
			if by: by.say("done")
			end(1.0, 1.1)
		elif by and absi(reach() - far) > 1: by.say("good" if reach() > far else "ok")
		far = reach()

	func cell(c: Vector2i) -> Rect2:
		return Rect2(area.position + Vector2(132 + c.x * 88, (86 if by == null else 72) + c.y * 88), Vector2(86, 86))

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended:
			return
		for k: Array in [["g_up", 0], ["g_right", 1], ["g_down", 2], ["g_left", 3]]:
			if e.is_action_pressed(k[0]):
				at_ = Vector2i(posmod(at_.x + DIRS[k[1]].x, W), posmod(at_.y + DIRS[k[1]].y, H))
		if e is InputEventMouseMotion:
			for i in W * H:
				if cell(Vector2i(i % W, i / W)).has_point(mouse_at(e)): at_ = Vector2i(i % W, i / W)
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			turn_piece()

	func step(dt: float) -> void:
		if by: by.step(dt)
		for i in spin.size():
			spin[i] = move_toward(spin[i], 0.0, dt * 6.0)
		if won():
			fill = minf(1.0, fill + dt * 1.5)

	func _draw() -> void:
		frame(o.get("title", "PIPES"), o.get("hint", "%s turns a piece. Get the gas from the left to the right.") % Controls.key("use"))
		var gas := Color(o.get("color", "a8d860"))
		if o.has("room"): Looker.room(self, Rect2(area.position + Vector2(16, 54), Vector2(848, 440)), o.room)
		if by:
			by.face(self, Rect2(area.position + Vector2(28, 432), Vector2(58, 58)))
			by.words(self, area.position + Vector2(100, 438), 700, 50)
		for i in W * H:
			var c := Vector2i(i % W, i / W)
			var r := cell(c)
			draw_rect(r, Color("1c211c"))
			draw_rect(r, Color("2c332c"), false, 1.0)
			var on: bool = wet.has(c)
			var col := gas if on else Color("6c7678")
			for k: int in opens(i):
				var d := Vector2(DIRS[k]).rotated(float(spin[i]) * PI / 2)
				draw_line(r.get_center(), r.get_center() + d * 43, Color("0c0e0c"), 30)
			for k: int in opens(i):
				var d := Vector2(DIRS[k]).rotated(float(spin[i]) * PI / 2)
				draw_line(r.get_center(), r.get_center() + d * 43, col.darkened(0.25), 24)
				draw_line(r.get_center(), r.get_center() + d * 43, col.lightened(0.15 + (0.12 * sin(t * 6.0 - c.x) if on else 0.0)), 10)
			draw_circle(r.get_center(), 14, col.darkened(0.25))
			draw_circle(r.get_center(), 6, col.lightened(0.15))
			if c == at_:
				draw_rect(r.grow(-1), UI.GREEN, false, 4)
		var a := cell(Vector2i(0, from))
		draw_rect(Rect2(a.position + Vector2(-96, 18), Vector2(94, 50)), gas.darkened(0.3))
		text(a.position + Vector2(-84, 51), o.get("from", "GAS"), 28, Color("1a2010"), Kit.bold)
		var b := cell(Vector2i(W - 1, to))
		draw_rect(Rect2(b.end.x + 2, b.position.y + 10, 112, 66), gas.darkened(0.2) if won() else Color("4a4438"))
		draw_multiline_string(Kit.bold, Vector2(b.end.x + 8, b.position.y + 40), o.get("to", "OUT"), HORIZONTAL_ALIGNMENT_CENTER, 100, 22, 2, Color("1a2010") if won() else UI.TEXT)
		if won():
			middle(Vector2(area.get_center().x, area.position.y + 72), o.get("won", "THAT'S DISGUSTING."), 30, gas, Kit.title)

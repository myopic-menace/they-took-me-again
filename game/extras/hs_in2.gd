class_name HsIn2
extends RefCounted
## SPOILERS. Inside the other six homes of hs_homes.gd: heat, clocks, plants, show, noises and ball.

const VERBS := {"hs_heat_dial": "Look at the thermostat", "hs_heat_plant": "Look behind it", "hs_plants_p0": "Part the leaves", "hs_plants_p1": "Part the leaves", "hs_plants_p2": "Part the leaves", "hs_plants_p3": "Part the leaves", "hs_plants_p4": "Part the leaves",
	"hs_noises_bench": "Guess the noise", "hs_ball_ball": "Add a rubber band", "hs_show_fridge": "Look in it", "hs_show_couch": "Look behind it", "hs_show_oven": "Look in it"}

const HEAT := [
	[["Enid", "It's FREEZING in here."], ["Burt", "It's an OVEN."], ["Enid", "You. In the hat. Tell him it's freezing."], ["Burt", "Tell her I'm in SHORTS, and I'm still losing."], ["Norb", "What's it set to?"], ["Enid", "Seventy."], ["Burt", "SEVENTY."], ["Norb", "...How long has this been going on?"], ["Burt", "What year is it?"]],
	[["Enid", "I got married in a sweater."], ["Burt", "It was JULY."]],
	[["Burt", "I sleep on top of the covers."], ["Enid", "I sleep under them, and his."], ["Norb", "That's a perfectly good SYSTEM."], ["Burt", "Whose side are you on?"]],
	[["Norb", "Have you thought about two houses?"], ["Enid", "And who'd I tell to turn it up?"]],
	[["Burt", "Thirty one years. I've never once won."], ["Enid", "Neither have I."], ["Norb", "Then who's WINNING?"], ["Burt", "...The gas company."]]]
const HEAT_AFTER := [
	[["Enid", "We've stopped arguing about the heat."], ["Norb", "How is it?"], ["Burt", "Quiet. We didn't care for it."], ["Enid", "So we've started on the curtains."]],
	[["Burt", "They're OPEN."], ["Enid", "They're CLOSED."], ["Norb", "They're halfway."], ["Enid", "You see what I live with?"]],
	[["Enid", "He made me a cup of tea."], ["Norb", "That's nice."], ["Enid", "It was COLD."], ["Burt", "It was ROOM TEMPERATURE."]]]

## Where they hang: [x, z, turn, how it's made, how far out it is in hours, what he says about it]
const DIALS := [
	[1.1, 0.07, 0, {"c": "6a4a30"}, 3.3, "It's got a coat of dust on it. It's been wrong for a while, and it's COMFORTABLE."],
	[2.5, 0.09, 0, {"c": "7a4a34", "bird": true}, 7.75, "The bird's retired. It just opens the door and LOOKS at you."],
	[3.9, 0.07, 0, {"c": "3a4a5a", "r": 0.3}, 5.1, "It's from a train station. It's still waiting for one."],
	[5.4, 0.3, 0, {"c": "5a3626", "tall": true}, 9.4, "It's a grandfather clock. It's got a grandfather's opinion about what time it is."],
	[6.8, 0.07, 0, {"c": "a89a80", "r": 0.2}, 1.6, "It came out of a school. It's always nearly THREE, in there."],
	[8.1, 0.07, 0, {"c": "2a2a30", "r": 0.26}, 10.6, "It's very sure of itself. They're always the ones."],
	[0.07, 1.5, 90, {"c": "8a5a3a"}, 4.45, "The numbers are all twelve. I've checked. They're ALL twelve."],
	[0.09, 3.1, 90, {"c": "4a6a4a", "bird": true}, 8.2, "This one's bird isn't a bird. I'm not going to say what it is till I'm SURE."]]
const MORTIMER := [
	[["Mortimer", "Come in. You're early. Or it's Wednesday."], ["Norb", "Why's every clock in here DIFFERENT?"], ["Mortimer", "Because one of them's right, and I don't like the others to know."], ["Norb", "Which one?"], ["Mortimer", "Ah. I've forgotten. I've been late for dinner since the spring."], ["Mortimer", "You look like you'd know what time it is. Find me the right one."]],
	[["Mortimer", "The trouble with one clock is, you believe it."], ["Norb", "..."], ["Norb", "Can I write that DOWN?"]],
	[["Norb", "What happens at midnight?"], ["Mortimer", "Which one?"], ["Norb", "All of them."], ["Mortimer", "It takes from about eight till four. The neighbors have been very decent."]],
	[["Mortimer", "I was a railroad man. Forty years, never a minute late. When I retired, I said, that's it. I'm going to be late for EVERYTHING."], ["Norb", "How is it?"], ["Mortimer", "Restful. I missed the war on drugs."]],
	[["Mortimer", "My wife gave me a watch."], ["Norb", "Is it right?"], ["Mortimer", "It's in a drawer. I can hear it, being right."]]]

## Behind each of the five big ones: [what he finds, the talk]
const BEHIND := [
	["the couch", [["Norb", "There's a COUCH in here."], ["Ivy", "Oh, THAT'S where I sat."], ["Norb", "When?"], ["Ivy", "It was a smaller room then. I mean, it was the same room."]]],
	["the phone", [["Norb", "There's a phone. It's got a tendril round it. It's DIALING."], ["Ivy", "It does that. It rings the garden center."], ["Norb", "What does it SAY?"], ["Ivy", "It breathes. They know who it is."]]],
	["the television", [["Norb", "It's a TV. It's ON. It's a gardening show."], ["Ivy", "They found the remote before I did."], ["Norb", "They're WATCHING it. They're leaning."], ["Ivy", "They like the one with the shears. It's a horror movie, to them."]]],
	["the mailman", [["Norb", "There's a FACE in here."], ["Wendell", "Hi. Is it still Tuesday?"], ["Norb", "...Who ARE you?"], ["Wendell", "Wendell. I had something that needed signing. I took a left at the ficus."], ["Ivy", "Wendell! I thought you were a HAT STAND."], ["Wendell", "It's fine. It's very peaceful. One of them's been holding my bag."]]],
	["the back door", [["Norb", "It's a DOOR. You've got a back door."], ["Ivy", "I've got a back YARD?"], ["Norb", "..."], ["Ivy", "Is there room in it?"], ["Norb", "Don't tell THEM. ...They heard. They all just turned round."]]]]
const IVY := [
	[["Ivy", "Mind the... yes. That one bites. Not you. It's more of a general policy."], ["Norb", "This is a JUNGLE."], ["Ivy", "It was a spider plant. Somebody gave me ONE. For the windowsill."], ["Norb", "Where's the windowsill?"], ["Ivy", "Now you're asking. There's a whole front room in here somewhere. If you find any of it, sing out."]],
	[["Ivy", "I talk to them. They say it helps."], ["Norb", "WHO says?"], ["Ivy", "They do."]],
	[["Norb", "What do you feed them?"], ["Ivy", "Water, light, and the crossword. They won't touch the sports pages."]],
	[["Ivy", "That big one's leaning toward you."], ["Norb", "Is that GOOD?"], ["Ivy", "It leaned toward the last fellow. He's got a lovely tan now."]]]
const WENDELL := [
	[["Wendell", "I should finish my route."], ["Norb", "How much is left?"], ["Wendell", "Wednesday. And after that, I suppose, all of them."]],
	[["Wendell", "They made me a chair. Out of a branch. Nobody at the post office ever made me a chair."]],
	[["Norb", "Is anybody LOOKING for you?"], ["Wendell", "They sent a letter. I'd have been the one to deliver it."]]]

const CANDACE := [
	[["Candace", "Welcome HOME! That's just what I say. This is a three bed, two bath, one of everything. Nobody lives here!"], ["Norb", "Somebody's LIVING here."], ["Candace", "Nobody lives here!"], ["Norb", "..."], ["Norb", "That's fake fruit."], ["Candace", "Everything's fake! That's how you know it's NEW."]],
	[["Norb", "The books are all called \"BOOK.\""], ["Candace", "Buyers don't like to feel judged."]],
	[["Norb", "Who's the family in the picture?"], ["Candace", "They came with the frame."], ["Norb", "They look HAPPY."], ["Candace", "They've never had to refinance."]],
	[["Candace", "What would it take to get you into this home today?"], ["Norb", "I'm IN it."], ["Candace", "...You're good."]]]
const CANDACE_AFTER := [
	[["Candace", "I've put a real plant in. Look. It's DYING. It's wonderful."]],
	[["Candace", "I had soup last night. At the table. In a bowl that wasn't glued down."], ["Norb", "How was it?"], ["Candace", "It moved."]],
	[["Candace", "I showed a couple round this morning. They said it felt lived in. I said, \"Thank you.\""]]]
const REAL := ["fridge", "couch", "oven"] # the three things in it that aren't made of cardboard

## [the sound, how high it's played, what it looks like when he does it, what it is, two wrong ones]
const NOISES := [
	["rain", 1.0, "(SHHHHHHHHHHHHHHH)", "Rain", "Bacon", "An audience, a long way off", "It's bacon. On the radio, it's ALWAYS bacon. I've never recorded rain. I don't like to go out."],
	["thunder", 1.0, "(BA-WOBBA-WOBBA)", "Thunder", "A cookie sheet", "Somebody upstairs", "A cookie sheet! My wife's. She wants it back. It's been thundering since 1974."],
	["honk", 1.0, "(HONK)", "A goose", "An old car", "A very cross trumpet", "That one was a goose. That was an ACTUAL goose. He just turned up. He's got an agent now."],
	["creak", 1.0, "(EEEEEEEERRRRK)", "A haunted house", "My knee", "A ship", "That's my knee. I've been haunted houses in four states."],
	["pop", 0.7, "(POP)", "A cork", "A finger in a cheek", "A very small explosion", "Finger in the cheek. That's twenty two New Year's Eves, on the one cheek."],
	["purr", 0.8, "(PRRRRRRRRRRR)", "A cat", "A motorboat", "Snoring", "It's a cat. Slowed down, he's a motorboat. Sped up, he's a sewing machine. He gets paid in tuna."],
	["squeak", 1.0, "(EEK)", "A mouse", "A balloon and a wet thumb", "A shoe on a gym floor", "It's a balloon. You'd be amazed what hasn't got a mouse in it."],
	["flutter", 1.0, "(FWP FWP FWP FWP)", "A bird taking off", "A pair of gloves", "Somebody shuffling cards", "Gloves! A pair of leather gloves. I've flown the whole Atlantic in those gloves."],
	["bell", 1.0, "(DINNNNNG)", "A bicycle", "A hotel desk", "A very good idea", "It's a bicycle bell. But if I'd told you it was a good idea, you'd have HAD one."]]
const FOLEY := [
	[["Mr. Foley", "Shhh! ...All right. Clear. Come in."], ["Norb", "What are you DOING?"], ["Mr. Foley", "Forty one years, radio. Sound effects. Every door you ever heard shut, that was me."], ["Norb", "Every DOOR?"], ["Mr. Foley", "And the horses. And the kiss at the end. That was a sponge."], ["Norb", "..."], ["Norb", "What's REAL?"], ["Mr. Foley", "The applause, mostly. Come over to the bench. I'll do you a few, and you tell me what they are."]],
	[["Mr. Foley", "Nobody wants the real thing. I played them a real punch once. They wrote in. They said it sounded fake."]],
	[["Norb", "Have you ever done a flying saucer?"], ["Mr. Foley", "Once. I used the vacuum, and a lid. Then a fellow in a gray suit came and asked me how I KNEW."], ["Norb", "..."], ["Mr. Foley", "He was from the vacuum company."]],
	[["Mr. Foley", "I did a whole blizzard with a bag of cornstarch. Folks in Cleveland put on a coat."]],
	[["Norb", "What does QUIET sound like?"], ["Mr. Foley", "Ah. That's the hard one. You've got to put something in it. A clock. A dog, two streets away. Or nobody believes you."]]]

const ARNIE := [
	[["Arnie", "Careful! She's bigger than she looks."], ["Norb", "She looks ENORMOUS."], ["Arnie", "Thank you. Eleven thousand rubber bands. I started with the one off the newspaper."], ["Norb", "WHY?"], ["Arnie", "..."], ["Arnie", "You know, you're the first person to ask, and I haven't got anything ready."], ["Arnie", "Here. Put one on. Go on. Everybody who comes in puts one on."]],
	[["Norb", "Does it bounce?"], ["Arnie", "We don't KNOW. We only get to find out once."]],
	[["Arnie", "I dream about it. It rolls up to the bed, and it says, \"Arnie. More.\""], ["Norb", "That's not a dream. That's a DEMAND."]],
	[["Norb", "How will you get it out of the house?"], ["Arnie", "Out?"], ["Norb", "It won't go through the door."], ["Arnie", "...I hadn't thought about OUT."]],
	[["Arnie", "The fellow in Kansas has got twine. It's not the same. Twine just sits there. This wants to GO somewhere."]]]
## What's said when it gets to so many of his.
const GROWN := {
	1: [["Norb", "It's on. ...It feels like I'm PART of something."], ["Arnie", "You are. You're the eleven thousand and first."]],
	3: [["Arnie", "She's gone up a shoe size. Look at that."], ["Norb", "It hasn't GOT shoes."], ["Arnie", "Not that fit."]],
	5: [["Arnie", "I had to move the lamp."], ["Norb", "You had to move the WALL."]],
	7: [["Arnie", "The record people wrote back! The biggest one in the world's in Florida. It weighs nine thousand pounds."], ["Norb", "How far off are we?"], ["Arnie", "About nine thousand pounds."], ["Norb", "...That's only a number."]],
	10: [["Arnie", "That's it. She won't go through the door now. I've measured. She lives here."], ["Norb", "And you?"], ["Arnie", "I'm in the kitchen. I've got a cot."], ["Norb", "..."], ["Norb", "I'm going to say something, and I want you to know I'm an EXPERT. You're in too deep, and I respect it."],
		["Arnie", "I named it, you know. This morning. I thought, it ought to have a name, if it's staying."], ["Norb", "What did you name it?"], ["Arnie", "Norb."], ["Norb", "..."], ["Arnie", "It's round, it's stubborn, and everybody who meets it goes home and talks about it."], ["Norb", "That's the nicest thing anybody's ever named after me. It's the ONLY thing."]]}


static func fit(home: String, r: HsHomes.Fit) -> void:
	match home:
		"heat":
			r.put("bulb", 3.2, 3.2)
			r.put("bulb", 8.2, 3.2, 0, {"e": 1.2})
			r.put("rug", 4.6, 3.6, 0, {"w": 3.4, "d": 2.0, "c": "6a5a48"}, "", "", "", {"free": true})
			r.put("hs_in_thermostat", 4.6, 0.07, 0, {}, "dial", "The thermostat", "", {"reach": 1.5})
			r.put("armchair", 2.6, 1.2, 10, {"c": "5a7a8a"}, "his", "His chair", "It's under the vent. There's a fan on it. He's asked for ANOTHER fan.")
			r.put("armchair", 6.8, 1.2, -10, {"c": "9a5a4a"}, "hers", "Her chair", "Four blankets, and a hot water bottle with a FACE. The face has given up.")
			r.put("plant", 5.6, 0.5, 0, {}, "plant", "A potted plant", "")
			r.put("tv", 0.45, 3.0, 90, {}, "tv", "The TV", "It's the weather. They've both got a hand on the remote.")
			r.put("dresser", 9.6, 0.4, 0, {}, "drawers", "A chest of drawers", "His side: one pair of shorts. Her side won't SHUT.")
			r.put("couch", 9.9, 3.2, 270, {"c": "7a6a5a"})
			r.put("clock", 8.4, 0.07, 0)
		"clocks":
			r.put("bulb", 4.5, 3.2, 0, {"e": 1.8})
			r.put("rug", 4.2, 3.6, 0, {"w": 3.4, "d": 2.2, "c": "5a3a3a"}, "", "", "", {"free": true})
			for i in DIALS.size():
				var q: Array = DIALS[i]
				var n := r.put("hs_in_dial", q[0], q[1], q[2], q[3], "c%d" % i, "A clock", "", {"reach": 1.5, "free": not q[3].get("tall", false)})
				var out: float = 0.222 if q[3].get("tall", false) else 0.102
				for j in 2:
					var hand := Kit.prop("hs_in_hand", {"l": q[3].get("r", 0.24) * [0.6, 0.86][j], "w": [0.03, 0.02][j]})
					hand.name = ["Hours", "Minutes"][j]
					hand.position = Vector3(0, 1.75, out + j * 0.008)
					n.add_child(hand)
			r.put("workbench", 0.6, 5.0, 90, {}, "bench", "His bench", "Springs. Cogs. A sandwich with a cog in it. He's been BUSY.")
			r.put("armchair", 7.6, 3.0, 270, {"c": "4a5a4a"})
			r.put("table", 7.9, 4.6, 0, {"w": 0.8, "d": 0.8}, "dinner", "His dinner", "It's a plate with a lid on it. There's a note. \"SPRING.\"")
		"plants":
			r.put("bulb", 3.5, 3.2, 0, {"lc": "e8f0b0", "e": 1.8})
			r.put("hs_in_vine", 1.8, 0.05, 0, {"n": 7})
			r.put("hs_in_vine", 5.4, 0.05, 0, {"n": 6})
			r.put("hs_in_vine", 0.05, 3.0, 90, {"n": 9})
			var at := [[1.0, 1.1], [3.0, 0.9], [5.4, 1.0], [0.9, 3.5], [6.7, 2.9]]
			for i in 5: r.put("hs_in_fern", at[i][0], at[i][1], i * 40.0, {"s": [1.15, 1.0, 1.2, 1.05, 0.95][i], "c": ["4f7a43", "5a8a3e", "3e6e4a", "6a8a4a", "4a7a5a"][i], "pot": ["a5603f", "4a6a8a", "a5603f", "c8b088", "7a4a5a"][i]}.merged({"bloom": "e87a5a"} if i == 1 else {}), "p%d" % i, "A very large plant", "", {"reach": 1.5})
			r.put("hs_in_fern", 4.1, 0.55, 0, {"s": 0.6, "c": "7a9a4a"})
			for i in 5: r.put("hs_in_fern", [7.4, 7.5, 4.4, 5.9, 0.6][i], [0.7, 4.4, 6.3, 6.2, 5.2][i], i * 70.0, {"s": [0.9, 0.7, 0.5, 0.6, 0.6][i], "c": ["3e6e4a", "7a9a4a", "5a8a3e", "4f7a43", "6a8a4a"][i], "pot": ["4a6a8a", "a5603f", "c8b088", "a5603f", "7a4a5a"][i]}.merged({"bloom": "d87ab0"} if i == 3 else {}))
			r.put("hs_in_fern", 1.9, 0.5, 0, {"s": 0.65, "bloom": "e8d05a"})
			r.put("mushroom", 7.3, 5.8, 0, {}, "mush", "A mushroom", "It's a mushroom. INDOORS. It's paying more attention than I'd like.", {"s": 0.32})
			r.put("birdbath", 5.0, 4.9, 0, {}, "bath", "A birdbath", "There's a bird in it. It looked at me like I should've KNOCKED.")
		"show":
			r.put("bulb", 3, 3.2, 0, {"lc": "fff0d8"})
			r.put("bulb", 7.6, 3.2, 0, {"lc": "fff0d8"})
			r.put("couch", 3.0, 1.5, 0, {"c": "e4ddd0"}, "couch", "The couch", "")
			r.put("rug", 3.0, 3.2, 0, {"w": 3.0, "d": 1.8, "c": "8a9aa4"}, "", "", "", {"free": true})
			r.put("shelf", 0.35, 2.0, 90, {"of": "books", "c": "e8e0d0", "n": 5}, "books", "The bookshelf", "\"BOOK.\" \"BOOK.\" \"BOOK.\" \"BOOK 2.\" I'd like to know what happened at the end of BOOK.")
			r.put("picture", 4.6, 0.07, 0, {"w": 0.8, "h": 0.6, "c": "a8c0c8"}, "photo", "The family", "It says \"8 x 10, $4.99\" across the baby.")
			r.put("tv", 0.5, 4.2, 90, {}, "tv", "The TV", "It's cardboard. It's a PICTURE of a TV. ...It's still better than channel nine.")
			r.put("fridge", 6.0, 0.45, 0, {}, "fridge", "The fridge", "")
			r.put("counter", 6.95, 0.45, 0, {"c": "f0ece4"})
			r.put("stove", 7.9, 0.45, 0, {}, "oven", "The oven", "")
			r.put("sink", 8.9, 0.45, 0, {"c": "f0ece4"}, "sink", "The sink", "I turned the tap. A little flag came out. It says \"WATER.\"")
			r.put("hs_in_fruit", 7.6, 3.2, 0, {}, "fruit", "A bowl of fruit", "It's wax. Somebody's bitten the pear. Somebody bit it, and then put it BACK.")
			r.put("hs_in_easel", 8.9, 5.2, 30, {}, "price", "A sign", "\"LIVE HERE! (NOT YET.)\" That's the most honest one I've seen all week.")
			r.put("plant", 5.1, 0.5, 0, {}, "plant", "A plant", "It's plastic. It's been WATERED.")
		"noises":
			r.put("bulb", 5.0, 2.0, 0, {"e": 1.4})
			r.put("hs_in_soundbench", 4.4, 0.55, 0, {}, "bench", "The bench", "", {"reach": 1.5})
			r.put("hs_in_light", 4.4, 0.07, 0)
			r.put("bigshelf", 1.6, 0.4, 0, {}, "shelf", "His shelves", "They've all got labels. \"FOOTSTEPS (GUILTY).\" \"FOOTSTEPS (IN LOVE).\" \"SOUP.\"")
			r.put("curtain", 0.12, 2.6, 90, {"c": "4a3a5a"}, "", "", "", {"free": true})
			r.put("crate", 6.7, 0.5, 0, {}, "crate", "A crate of shoes", "It's one shoe of EVERY kind. He's a whole crowd. He's a whole TOWN.")
			r.put("couch", 9.3, 0.6, 0, {"c": "6a4a3a"}, "couch", "The couch", "I sat on it. It didn't make a noise. He looked very HURT.")
			r.put("radio", 7.7, 0.5, 0, {}, "radio", "An old radio", "It's playing one of his. It's a door. ...It's a REALLY good door.")
		"ball":
			r.put("bulb", 4, 3.4)
			r.put("rug", 4.6, 2.9, 0, {"w": 3.2, "d": 3.0, "c": "6a7a5a"}, "", "", "", {"free": true})
			r.put("hs_in_chart", 2.4, 0.07, 0, {}, "chart", "A chart", "It goes UP. That's the only way it goes. He's run out of wall.")
			r.put("boxes", 0.8, 0.8, 0, {"t": "BANDS"}, "bands", "Boxes of rubber bands", "He's got a cousin at the post office. The post office has started asking QUESTIONS.")
			r.put("bed", 7.2, 1.3, 0, {"c": "7a6a8a"}, "bed", "His bed", "It's been pushed up against the wall. It's not the ball's fault. It's nobody's FAULT.")
			r.put("poster", 5.4, 0.07, 0, {"t": "KANSAS HAS\nGOT TWINE", "px": 0.14}, "poster", "A poster", "It's got a thumbtack in every letter. It's PERSONAL.")
			r.put("lamp", 0.5, 2.4, 90)
			r.put("workbench", 0.6, 4.6, 90, {}, "bench", "Where he sorts them", "Thick ones. Thin ones. One that says \"BROCCOLI.\" He's keeping that one for a SPECIAL occasion.")
			r.put("couch", 5.6, 5.9, 180, {"c": "6a5a4a"}, "couch", "The couch", "It's where people sit to look at the ball. It's got a very good view of the ball.")


static func fill(home: String, r: HsHomes.Fit) -> void:
	match home:
		"heat":
			r.person("Burt", 3.3, 2.7, 60)
			r.person("Enid", 5.9, 2.7, 300)
			_weather(r)
		"clocks":
			r.person("Mortimer", 4.6, 2.6, 20)
			if _right < 0: _right = randi() % DIALS.size()
			_hands(r.p)
		"plants":
			r.person("Ivy", 3.4, 3.2, 20)
			if HsHomes.num("plants") & 8: r.person("Wendell", 1.9, 3.9, 60)
		"show": r.person("Candace", 5.2, 3.0, 20)
		"noises": r.person("Mr. Foley", 5.7, 1.5, 330)
		"ball":
			r.person("Arnie", 2.9, 3.0, 50)
			_grow(r)


static func beat(g: Game, home: String, dt: float) -> void:
	if home != "clocks": return
	_ticks += dt
	if _ticks < 0.5: return
	_ticks = 0.0
	_hands(g.place)


static func go(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("hs_clocks_c"): await _which(s, int(id.right(1)))
	elif id.begins_with("hs_plants_p"): await _part(s, int(id.right(1)))
	else:
		match id:
			"hs_heat_dial": await _dial(s)
			"hs_heat_plant": await _wire(s)
			"hs_noises_bench": await _listen(s)
			"hs_ball_ball": await _band(s)
			"hs_show_fridge", "hs_show_couch", "hs_show_oven": await _real(s, id.trim_prefix("hs_show_"))
			_: return false
	G.save()
	return true


static func meet(s: Story, who: String) -> bool:
	var g := s.g
	match who:
		"Burt", "Enid": await g.talk(HsHomes.next("heat2", HEAT_AFTER) if HsHomes.num("heat_told") == 1 else HsHomes.next("heat", HEAT))
		"Mortimer": await g.talk(HsHomes.next("mortimer", MORTIMER))
		"Ivy": await g.talk(HsHomes.next("ivy", IVY))
		"Wendell": await g.talk(HsHomes.next("wendell", WENDELL))
		"Candace": await g.talk(HsHomes.next("candace2", CANDACE_AFTER) if HsHomes.num("done_show") > 0 else HsHomes.next("candace", CANDACE))
		"Mr. Foley": await g.talk(HsHomes.next("foley", FOLEY))
		"Arnie": await g.talk(HsHomes.next("arnie", ARNIE))
		_: return false
	return true


# ================================================================ seventy degrees

static func _weather(r: HsHomes.Fit) -> void:
	var t := HsHomes.num("temp", 70)
	for q: Array in [["hs_in_snowman", "snow", t <= 64, "A snowman", "It's got her scarf on. It's INSIDE. It's not even dripping."], ["hs_in_cactus", "cactus", t >= 76, "A cactus", "That wasn't here before. It says it's from Arizona, and it feels right at HOME."]]:
		if q[2] and not r.has(q[1]): r.put(q[0], 8.0, 1.0, 0, {}, q[1], q[3], q[4])
		elif not q[2] and r.has(q[1]): r.gone(q[1])
	r.p._mark_paths()


static func _dial(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_heat") == 0: await meet(s, "Enid")
	var t := HsHomes.num("temp", 70)
	if HsHomes.num("heat_told") == 1:
		g.bark("It's at %d. It's at %d FOREVER. It's an ornament." % [t, t])
		return
	await Workshop.say(s, [["Norb", "It's at %d. They're both watching my HANDS." % t]])
	var i := await Workshop.choose(s, ["Turn it up", "Turn it down", "Leave it at %d" % t])
	if i == 2:
		await Workshop.say(s, [["Burt", "He's a coward."], ["Enid", "He's a coward, and he's FREEZING."], ["Norb", "I'm SWITZERLAND."]])
		return
	t = clampi(t + (2 if i == 0 else -2), 62, 78)
	HsHomes.put("temp", t)
	HsHomes.put("ties", HsHomes.num("ties") + 1)
	Sound.play("tick")
	_weather(HsHomes.at_home(g.place, "heat"))
	if i == 0: await Workshop.say(s, [["Enid", ["Oh, that's BETTER. I can feel it already.", "I can feel my TOES. I'd forgotten which ones they were.", "Now we're getting somewhere. I'm down to two sweaters."][t % 3]], ["Burt", ["I'm going to stand in the fridge.", "My ICE CUBES are sweating.", "Tell my brother he can have the boat."][t % 3]]])
	else: await Workshop.say(s, [["Burt", ["Aaah. That's the stuff. Feel that? That's a BREEZE.", "Now a man can think.", "I might put on a SOCK. One."][t % 3]], ["Enid", ["I can see my breath. It's leaving.", "I've got a sweater for my SWEATER.", "If I'm not up by nine, send for a dog with a barrel."][t % 3]]])
	if HsHomes.num("ties") == 2: g.bark("That dial's very LOOSE. There ought to be a wire. I wonder where it goes.")


static func _wire(s: Story) -> void:
	var g := s.g
	if HsHomes.num("done_heat") > 0:
		g.bark("Two inches of wire, and then WALL. " + ("They took it very well." if HsHomes.num("heat_told") == 1 else "I'm taking it to my GRAVE."))
		return
	if HsHomes.num("ties") < 2:
		g.bark("It's a plant. There's a bit of wire behind it. It's probably nothing. ...It's NEVER nothing.")
		return
	await Workshop.say(s, [["Norb", "There's the wire. It comes out of the thermostat, it goes behind the plant, and it..."], ["Norb", "..."], ["Norb", "It stops. It isn't connected to ANYTHING."], ["Norb", "Thirty one years. It's been seventy degrees the whole TIME."], ["Enid", "What have you found, dear?"], ["Burt", "Is it bad?"]])
	var i := await Workshop.choose(s, ["\"It's not connected.\"", "\"It's a very nice plant.\""])
	if i == 0:
		HsHomes.put("heat_told", 1)
		await Workshop.say(s, [["Norb", "It's not connected. To anything. It never was."], ["Burt", "..."], ["Enid", "..."], ["Burt", "Then what have we been arguing about?"], ["Norb", "NOTHING. For thirty one years."], ["Enid", "..."], ["Enid", "It's been lovely, though."], ["Burt", "It has, hasn't it?"]])
		g.ui.toast("Seventy degrees", "They're holding hands. His is hot. Hers is cold. It comes out about RIGHT.", UI.AMBER)
	else:
		HsHomes.put("heat_told", 2)
		await Workshop.say(s, [["Norb", "It's a very nice plant."], ["Enid", "It's PLASTIC."], ["Burt", "It's WILTING. It's the heat."], ["Enid", "It's the COLD."], ["Norb", "..."], ["Norb", "I know a cover up when I see one. This one's holding up the HOUSE."]])
		g.ui.toast("A secret, kept", "I tell everybody everything. I'm not telling anybody THIS.", UI.AMBER)
	HsHomes.done("heat")
	G.cred += 1


# ================================================================ what time it is

static var _right := -1 # which clock has it right, till he finds it
static var _ticks := 0.0

static func _reads(i: int) -> float:
	return fposmod(G.hour if Game.me == null else Game.me.hour, 12.0) + (0.0 if i == _right else float(DIALS[i][4]))


static func _hands(p: Place) -> void:
	for i in DIALS.size():
		var n: Node3D = p.things["hs_clocks_c%d" % i].node
		var h := _reads(i)
		n.get_node("Hours").rotation.z = -TAU * h / 12.0
		n.get_node("Minutes").rotation.z = -TAU * fmod(h, 1.0)


static func _which(s: Story, i: int) -> void:
	var g := s.g
	if HsHomes.num("t_mortimer") == 0: await meet(s, "Mortimer")
	var h := _reads(i)
	var says := "%d:%02d" % [(int(h) + 11) % 12 + 1, int(fmod(h, 1.0) * 60)]
	if not HsHomes.rested("clocks", 300.0):
		g.bark("It says %s. He's shuffled them. He's enjoying himself." % says)
		return
	await Workshop.say(s, [["Norb", "This one says %s." % says], ["Norb", DIALS[i][5]]])
	if await Workshop.choose(s, ["This is the right one", "Keep looking"]) != 0: return
	if i != _right:
		await Workshop.say(s, [["Mortimer", Fresh.of(["Is it? Then I've had breakfast twice.", "If that's right, the sun wants a word with somebody.", "No, that one told me it was my birthday. Three times."])], ["Norb", "I should check what time it IS. I've got a clock. I've had it the whole time. Top right."]])
		return
	var n := HsHomes.num("clocked")
	HsHomes.put("clocked", n + 1)
	HsHomes.now("clocks")
	Sound.play("chime")
	match n:
		0:
			await Workshop.say(s, [["Mortimer", "%s! So THAT'S what time it is."  % says], ["Norb", "Aren't you going to set the others?"], ["Mortimer", "Good heavens, no. I'm going to mix them up again. Here's five dollars. It's a dollar for every minute I've got left till supper."]])
			Purse.earn(g, 5, "For knowing what time it was.")
		1: await Workshop.say(s, [["Mortimer", "Right again! How do you do it?"], ["Norb", "I look at the CORNER of things."], ["Mortimer", "...So that's where they keep it."]])
		2:
			await Workshop.say(s, [["Mortimer", "Three times running. I had a stationmaster like you. We called him Noon."], ["Norb", "What HAPPENED to him?"], ["Mortimer", "He was exactly on time for everything. And then one day he was early, and he saw what they all do before you get there."], ["Norb", "What do they DO?"], ["Mortimer", "They wait for you."], ["Norb", "..."], ["Norb", "Nobody's ever told me that."]])
			HsHomes.done("clocks")
			G.nerve = minf(1.0, G.nerve + 0.3)
			G.cred += 1
			g.ui.toast("Exactly on time", "He's put my name on one of them. It's nine minutes slow. He says it's a COMPLIMENT.", UI.AMBER)
		_: await Workshop.say(s, [["Mortimer", ["That's it! I'm late for something. Isn't it marvelous?", "Correct. Now look away, and I'll hide it."][n % 2]]])
	_right = (i + 1 + randi() % (DIALS.size() - 1)) % DIALS.size()


# ================================================================ a front room, somewhere

static func _part(s: Story, i: int) -> void:
	var g := s.g
	if HsHomes.num("t_ivy") == 0: await meet(s, "Ivy")
	var got := HsHomes.num("plants")
	if got & (1 << i):
		g.bark("That's where %s is. They've closed UP again." % BEHIND[i][0] if i != 3 else "That's where the mailman was. There's a mailman SHAPE.")
		return
	Sound.play("rustle")
	HsHomes.put("plants", got | (1 << i))
	if i == 3: fill("plants", HsHomes.at_home(g.place, "plants"))
	await Workshop.say(s, BEHIND[i][1])
	var n := range(5).filter(func(j: int) -> bool: return HsHomes.num("plants") & (1 << j)).size()
	if n < 5:
		g.ui.toast("Found: " + BEHIND[i][0], "%d of the 5 big ones to go." % (5 - n), Color("b0dc88"))
		return
	await Workshop.say(s, [["Ivy", "That's the whole room! You've found the whole ROOM. I'd forgotten I had a couch. I've been so happy, and I've been standing UP."], ["Norb", "You could cut some of it back."], ["Ivy", "Shhh! ...Not in FRONT of them."], ["Ivy", "Here. Ten dollars. It was down the back of the couch, so really it's from them."]])
	Purse.earn(g, 10, "For finding a room, in a room.")
	HsHomes.done("plants")
	G.cred += 1


# ================================================================ nobody lives here

static func _real(s: Story, what: String) -> void:
	var g := s.g
	var got := HsHomes.num("real")
	var bit := 1 << REAL.find(what)
	if HsHomes.num("done_show") > 0:
		g.bark({"fridge": "There's MILK in it. Real milk. It's got a date on it and everything.", "couch": "The sleeping bag's gone. There's a bed, now, in the back. It's got a person's SHAPE in it.", "oven": "There's a pie in it. It's burnt. It's the realest thing in the house."}[what])
		return
	if got & bit:
		g.bark("I saw it. It's REAL. I'm not going to make a thing of it.")
		return
	HsHomes.put("real", got | bit)
	Sound.play("creak", -6.0)
	await Workshop.say(s, {"fridge": [["Norb", "Cardboard milk. Cardboard ham. ...And half a sandwich. With a BITE in it."], ["Candace", "That's a sample!"], ["Norb", "It's got a name on it. It says CANDACE. It says PLEASE."]],
		"couch": [["Norb", "There's a sleeping bag behind the couch."], ["Candace", "That's for scale!"], ["Norb", "It's got a teddy bear in it."], ["Candace", "He's ALSO for scale."]],
		"oven": [["Norb", "It's a cardboard turkey. And a toothbrush. In a MUG."], ["Candace", "It's a very flexible kitchen!"], ["Norb", "It's WET."]]}[what])
	if HsHomes.num("real") < 7: return
	await Workshop.say(s, [["Norb", "Candace."], ["Candace", "Nobody lives here!"], ["Norb", "..."], ["Norb", "I live in a basement. My mother's upstairs. I know what it looks like when somebody LIVES somewhere and doesn't want to say."], ["Candace", "..."], ["Candace", "It didn't sell. Three years. I kept coming to turn on the lights, and then I didn't see the point of going home to turn them on THERE."]])
	var i := await Workshop.choose(s, ["\"It's a nice house.\"", "\"I'll give you forty dollars.\""])
	if i == 0: await Workshop.say(s, [["Norb", "It's a nice house."], ["Candace", "It IS, isn't it? It gets the sun in the morning. I never put that in the listing. I didn't want anybody to know."], ["Norb", "You should buy it."]])
	else: await Workshop.say(s, [["Norb", "I'll give you forty dollars."], ["Candace", "It's eighty nine thousand."], ["Norb", "Forty ONE."], ["Candace", "...You know, that's the first offer. That's the first offer I've ever had."], ["Norb", "You should take a better one. YOURS."]])
	await Workshop.say(s, [["Candace", "..."], ["Candace", "Can I do that? Can I sell it to me?"], ["Norb", "What would it take to get you into this home TODAY?"], ["Candace", "...You're GOOD."], [null, "stamp"]])
	HsHomes.done("show")
	G.cred += 1
	g.ui.toast("Sold", "Eighty nine thousand dollars. She knocked herself down to eighty five.", UI.AMBER)


# ================================================================ the sound department

static func _listen(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_foley") == 0: await meet(s, "Mr. Foley")
	if not HsHomes.rested("noise", 300.0):
		await g.talk([["Mr. Foley", "Let it settle. You can wear a noise out."]])
		return
	HsHomes.now("noise")
	var from := HsHomes.num("noise_n")
	HsHomes.put("noise_n", from + 1)
	var right := 0
	for j in 3:
		var q: Array = NOISES[(from * 3 + j) % NOISES.size()]
		var truth := 1 if q[0] in ["rain", "thunder", "creak", "pop", "flutter", "squeak"] else 0
		var order := [0, 1, 2]
		order.shuffle()
		while true:
			Sound.play(q[0], 0.0, q[1])
			await Workshop.say(s, [["Mr. Foley", q[2]]])
			var i := await Workshop.choose(s, order.map(func(k: int) -> String: return q[3 + k]) + ["Again"])
			if i == 3: continue
			var ok: bool = order[i] == truth
			if ok:
				right += 1
				Sound.play("ding", -6.0)
			await Workshop.say(s, [["Mr. Foley", ("HA! He's got it. " if ok else ["Everybody says that. ", "That's what I WANT you to think. ", "Close! Not very close. "][j]) + q[6]]])
			break
	if right == 3 and HsHomes.num("noise_all") == 0:
		HsHomes.put("noise_all")
		await Workshop.say(s, [["Mr. Foley", "Three out of three. Nobody's fooled me like that since my mother."], ["Norb", "I've been listening for SIXTEEN YEARS."], ["Mr. Foley", "It shows. Here, eight dollars. Session rate."]])
		Purse.earn(g, 8, "Session work.")
	if from + 1 == 3:
		await Workshop.say(s, [["Mr. Foley", "That's my whole career, that is. Nine noises, and you've heard them all."], ["Norb", "Is there a TENTH one?"], ["Mr. Foley", "..."], ["Mr. Foley", "There's one I never got. A house, with somebody in it. Not talking. Just in the next room. I've tried everything. Slippers. A newspaper. A kettle."], ["Norb", "..."], ["Norb", "I know that one. It comes through my CEILING."], ["Mr. Foley", "Does it? What's it like?"], ["Norb", "...It's a good one."]])
		HsHomes.done("noises")
		G.nerve = minf(1.0, G.nerve + 0.3)
		G.cred += 1
		g.ui.toast("The tenth noise", "I listened to it all the way home. It isn't IN there. It's only at the house.", UI.AMBER)


# ================================================================ the ball

static func _grow(r: HsHomes.Fit) -> void:
	var n := HsHomes.num("bands")
	if r.has("ball") and r.p.things["hs_ball_ball"].get("n", -1) == n: return
	if r.has("ball"): r.gone("ball")
	r.put("hs_in_ball", 4.7, 2.7, n * 25.0, {"r": 0.55 + minf(n, 16) * 0.035}, "ball", "The ball", "", {"reach": 1.5 + minf(n, 16) * 0.03})
	r.p.things["hs_ball_ball"].n = n
	r.p._mark_paths()


static func _band(s: Story) -> void:
	var g := s.g
	if HsHomes.num("t_arnie") == 0: await meet(s, "Arnie")
	if not HsHomes.rested("band", 240.0):
		await g.talk([["Arnie", Fresh.of(["One a visit. She's got to get used to it.", "Let that one settle. You don't want a LOOSE one."])]])
		return
	var n := HsHomes.num("bands") + 1
	HsHomes.put("bands", n)
	HsHomes.now("band")
	Sound.play("boot" if n % 2 else "pop", -4.0, 1.4)
	_grow(HsHomes.at_home(g.place, "ball"))
	var out := g.place.nearest_free(g.norb.position) # it's bigger than it was
	if out.distance_to(g.norb.position) > 0.3: g.norb.position = out
	if GROWN.has(n): await Workshop.say(s, GROWN[n])
	else: g.bark(Fresh.of(["Snap. It's got MY fingerprints on it now.", "It's bigger. I can tell. It's got its own WEATHER.", "One more. I don't know what it's FOR. That's how you know it's important.", "It hummed. Did it hum? It HUMMED."]))
	if n == 10:
		HsHomes.done("ball")
		G.cred += 1
		g.ui.toast("The ball's name is Norb", "I've had a sandwich named after me. This is BIGGER.", UI.AMBER)
	elif not GROWN.has(n): g.ui.toast("The ball", "%d rubber bands, and %d of them are mine." % [11000 + n, n], UI.DIM)

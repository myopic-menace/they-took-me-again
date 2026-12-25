class_name NeighborsMore
extends RefCounted
## Five more of the stories in neighbors.gd, told the same way. "in" is where he has to be to hear it (the town, if it doesn't say).

const TALES := {
	"cross": {"title": "Seven Letters", "end": "It's framed. It's in the basement, past the stairs. I got it RIGHT. Sort of.", "parts": [
		["Mom", [["Mom", "You're good with words, hon. \"Large, stubborn, lives below.\" Seven letters."], ["Norb", "..."], ["Norb", "BADGERS."], ["Mom", "Well, it fits."], ["Norb", "They live below, Mother. It's their whole THING."]]],
		["Mom", [["Mom", "\"Wears it indoors.\" Three letters."]],
			["\"HAT.\"", "\"BIB.\"", "\"WIG.\""], [[["Mom", "That's what I'd have said."], ["Norb", "...Hang on. Who WRITES these?"]], [["Mom", "Is that how you see yourself, sweetie?"], ["Norb", "How I see... who WRITES these?"]], [["Mom", "Ooh. Who's got a wig?"], ["Norb", "I'll make a list. Who WRITES these?"]]]],
		["Mom", [["Norb", "Mother. The crossword's about ME."], ["Mom", "Is it, hon?"], ["Norb", "\"Corrects the television.\" \"Asleep till two.\" \"Finished the good yogurt.\" That was in on TUESDAY. I finished it on MONDAY."], ["Mom", "Lots of people like yogurt."], ["Norb", "It's signed. \"Set by B. O'NEGG.\" I'm being watched by an IRISHMAN."]]],
		["Mom", [["Norb", "I've been down to the Post. The crossword comes in the mail. In an envelope. With a COUPON in it."], ["Mom", "That's thoughtful."], ["Norb", "There's gravy on the grid."], ["Mom", "That could be anybody's gravy."]],
			["\"I'll find him. I'll find O'Negg.\"", "\"It TASTED like ours.\"", "\"He knows about the YOGURT, Mother.\""], [[["Mom", "I'm sure you will, hon. You've got his nose."], ["Norb", "WHOSE nose?"], ["Mom", "Eat something."]], [["Mom", "...You TASTED it?"], ["Norb", "I'm THOROUGH."]], [["Mom", "It had your name on it, hon."], ["Norb", "It DID have my name on it. I wrote it on AFTERWARDS."]]]],
		["Mom", [["Norb", "There's no O'Neggs in the phone book. So I said it out loud. In the kitchen. SLOWLY."], ["Norb", "B. O'Negg. Beef. Onion. EGG."], ["Mom", "..."], ["Mom", "Well, you've got to sign it something."], ["Norb", "It's YOU. How LONG?"], ["Mom", "Since you were about twelve. You'd stopped coming up for breakfast. But you'd always take the paper down."], ["Mom", "I thought, if I put a bit in there for him, he'll know I'm thinking about him."], ["Norb", "...I never got one of them right."], ["Mom", "I know, hon. I do the marking."]]],
		["Mom", [["Mom", "They gave me the whole page today. There's only the one clue."], ["Norb", "\"Comes up for breakfast.\" Seven letters."]],
			["\"NORBERT.\"", "\"PANCAKE.\"", "\"...Is it BADGERS?\""], [[["Mom", "There he is."], ["Norb", "It FITS. It fits BADGERS as well. It ALWAYS fit."], ["Mom", "Sit down, hon. I've done eggs."]], [["Mom", "...That fits as well."], ["Norb", "It's got the right number of EVERYTHING."], ["Mom", "Sit down, hon. I'll do both."]], [["Mom", "It's always been a bit badgers, hon."], ["Norb", "What time's breakfast?"], ["Mom", "It's whenever you come up."]]]]]},
	"tape": {"title": "Track One", "end": "It's on the sign outside Circuit Barn. There's a speaker. He's turned it up to TWO.", "parts": [
		["Kiran", [["Kiran", "Hey. So I made a song. It's on a tape."], ["Norb", "Play it."], ["Kiran", "Oh, no. No, I'm not going to play it. I just wanted somebody to know there's a tape."]],
			["\"What's it called?\"", "\"Who are you hiding it FROM?\"", "\"I've got excellent ears.\""], [[["Kiran", "\"Track One.\""], ["Norb", "How many are there?"], ["Kiran", "That's how many there are."]], [["Kiran", "Like, everybody, man. It's got a feeling in it."]], [["Kiran", "You once told me my dial tone was flat."], ["Norb", "It WAS."]]]],
		["Kiran", [["Kiran", "I played it to the microwaves."], ["Norb", "What did they DO?"], ["Kiran", "They went \"ding\". All of them. At the end."], ["Norb", "Kiran. That's a STANDING OVATION."], ["Kiran", "They were on a timer. But still."]]],
		["Kiran", [["Kiran", "So I put it on the stereo, in the shop. Really low. And a guy came in for batteries, and he stood there for the whole song."], ["Norb", "And what did he SAY?"], ["Kiran", "He said \"triple A\"."]],
			["\"That's a GRADE.\"", "\"He was STUNNED.\"", "\"Did he buy any?\""], [[["Kiran", "..."], ["Kiran", "Dude. That's the best one."]], [["Kiran", "He did forget his change."], ["Norb", "He'd been CHANGED already."]], [["Kiran", "Eight. He only came in for four."], ["Norb", "The song SOLD him, Kiran. It's a HIT."]]]],
		["Kiran", [["Kiran", "Lou says he'll play it on WPUD. I asked for three in the morning. When there's nobody up."], ["Norb", "I'M up."], ["Kiran", "Yeah. I know. That's who I'm scared of."], ["Norb", "I'll listen with my hat ON."], ["Kiran", "...Thanks, man."]]],
		["Kiran", [["Norb", "I heard it. The bit in the middle. Where it all stops."], ["Kiran", "Where I sneezed?"], ["Norb", "That's the best BIT."], ["Kiran", "Four people called in. Lou's never had four people. One of them was crying. He thinks it was the Sheriff."], ["Kiran", "They want to know who it IS. What do I tell them?"]],
			["\"KIRAN. That's who it is.\"", "\"THE DISPLAY MODELS.\"", "\"KIRAN AND THE MICROWAVES.\""], [[["Kiran", "Just my name? Just, like, out there?"], ["Norb", "It's a good name. It's on your SHIRT."]], [["Kiran", "...Because you can look, but you can't take it home."], ["Norb", "Because they're better than the ones in the BOX."]], [["Kiran", "They'd want a cut."], ["Norb", "They've EARNED it."]]]]]},
	"kale": {"title": "Don't Eat Kale", "end": "He's in the square now. In a planter. He's got a headband. DON'T touch his leaves.", "parts": [
		["Brad", [["Brad", "Bro. The lettuce company sent me a lettuce. I've got to eat it on camera. Like, the whole thing."], ["Norb", "So eat it."], ["Brad", "...I gave him a name."], ["Norb", "WHAT name?"], ["Brad", "Kale."], ["Norb", "He's a LETTUCE."], ["Brad", "He doesn't know that, bro."]]],
		["Brad", [["Brad", "He's doing so good. I've got him on a program. Water, light, and I tell him he's crushing it."], ["Norb", "How big is he?"], ["Brad", "He's up to here."], ["Norb", "That's your KNEE, Brad."], ["Brad", "He never skips leaf day."]]],
		["Brad", [["Brad", "The company called. They want the video Friday. \"BRAD EATS HIS GREENS.\" I said he's injured."]],
			["\"Use a stunt lettuce.\"", "\"Tell them the TRUTH.\"", "\"You can hide him at mine.\""], [[["Brad", "Like, an iceberg? In a wig?"], ["Brad", "...I'd know, bro. I'd be chewing, and I'd know."]], [["Brad", "The truth? I've got a BRAND."], ["Norb", "So has a COW, Brad. It still gets to be a cow."]], [["Brad", "In a basement? He needs LIGHT, bro. No offense."], ["Norb", "...Some taken."]]]],
		["Brad", [["Brad", "I went live. I had the fork. I had the bib. And I looked at him."], ["Brad", "And I said, \"Guys. This is Kale. He's not my lunch. He's my friend.\""], ["Norb", "What did they SAY?"], ["Brad", "Nothing. For, like, a whole minute. And then one guy put \"hi Kale\"."], ["Brad", "And then it was ALL \"hi Kale\". It was, like, four thousand of them."], ["Norb", "..."], ["Brad", "Who's \"Definitely_Not_Norb\"?"], ["Norb", "I couldn't tell you. He sounds BRAVE."]]],
		["Brad", [["Brad", "So the lettuce guys dropped me. But I've got a FERTILIZER company now."], ["Norb", "How's Kale?"], ["Brad", "Four feet across. He's got his own channel. He's got more subscribers than ME, bro."]],
			["\"How do you FEEL about that?\"", "\"Debunk him.\"", "\"Does he need a manager?\""], [[["Brad", "Proud. It's so weird. I just want him to do better than I did."], ["Norb", "My mother says that."], ["Brad", "About you?"], ["Norb", "She says it with a lot of HOPE."]], [["Brad", "I tried. He's real, bro. He's the realest thing I've got."]], [["Brad", "He's got one. It's me. I make his shakes."], ["Norb", "What's IN them?"], ["Brad", "It's mostly manure. He says I'm crushing it."]]]]]},
	"denise": {"title": "Wish You Were Here", "in": "farm", "after": "board", "end": "She's got her own parking spot, by the barn. It's reserved. Tuesdays.", "parts": [
		["Gus", [["Gus", "Mail came."], ["Norb", "From WHO?"], ["Gus", "Forty seven. It's a postcard. \"Dear 46. The parking's good. Nobody chews. Yours, Denise.\""], ["Norb", "She's changed her NAME?"], ["Gus", "Folks do, when they move."]]],
		["Gus", [["Gus", "Read it out to 46. She got up, and she walked off."]],
			["\"She MISSES her.\"", "\"She's jealous of the PARKING.\"", "\"She can't read, Gus.\""], [[["Gus", "Yep. Eleven years, they stood next to each other. Facing opposite ways."], ["Norb", "WHY?"], ["Gus", "For the flies. You do hers, she does yours."], ["Norb", "...That's the most romantic thing I've ever HEARD."]], [["Gus", "Could be. She's got a spot by the trough. Nobody's ever painted it."]], [["Gus", "Nope. But she heard me."]]]],
		["Gus", [["Gus", "She's off her buttermilk. It's gone quiet."], ["Norb", "Can milk BE quiet?"], ["Gus", "You'd know if you heard it. Somebody ought to write back."], ["Norb", "I'll take it down. I speak a LITTLE cow."]],
			["\"Dear Denise. The field's got a gap in it.\"", "\"Dear Denise. There's been an incident with the milk.\"", "\"Dear Denise. Moo.\""], [[["Gus", "..."], ["Gus", "Yep. That's what she said."]], [["Gus", "She'd want to know that. She was always fair."]], [["Gus", "Good. Don't overdo it."]]]],
		["Gus", [["Norb", "Did she SIGN it? She never signs anything."], ["Gus", "She stood on it."], ["Norb", "That's a SIGNATURE."], ["Gus", "Answer's come, too. It's long. Both sides. Says it's dark up there. Says there's nobody to stand next to. Says don't tell Gus."], ["Norb", "She told you not to TELL you?"], ["Gus", "I haven't told me. I just read it out."]]],
		["Gus", [["Gus", "They had a word, up there. Fella with a lanyard. She gets dropped off Tuesdays, now. Eight o'clock till milking."], ["Norb", "She's coming HOME?"], ["Gus", "Visiting. She likes the parking."], ["Norb", "What did they SAY to each other?"], ["Gus", "Nothing. Stood there all day. Facing opposite ways."], ["Norb", "For the flies."], ["Gus", "Nope."], ["Gus", "There's no flies, this time of year."]]]]},
	"line": {"title": "Next, Please", "in": "basement", "after": "after", "end": "There's a sign by the workbench now. It doesn't go anywhere. It's just for standing in.", "parts": [
		["Dad", [["Norb", "Dad. What are you doing behind the boiler?"], ["Dad", "I thought there was a line, champ."], ["Norb", "It's a BOILER."], ["Dad", "I know. I just thought I'd see if it moved up."]]],
		["Dad", [["Dad", "I went to the bank. There was nobody in there. I walked straight up to the window."], ["Norb", "That's GOOD."], ["Dad", "It was awful, champ. I hadn't thought what to say."]],
			["\"You could've gone out and come in again.\"", "\"What DID you say?\"", "\"I'd have stood behind you.\""], [[["Dad", "I did. Twice. The lady gave me a pen."]], [["Dad", "I said, \"After you.\" There wasn't anybody."]], [["Dad", "Would you? You'd like it. You get a lot of thinking done."]]]],
		["Dad", [["Dad", "I found a good one, at the Pump and Pantry. I let eleven people go in front of me."], ["Norb", "There's never been eleven people IN there."], ["Dad", "Some of them went around again. And then Dot came out from behind the counter, and stood behind me. She thought something was happening."], ["Norb", "Was it?"], ["Dad", "It was starting to."]]],
		["Dad", [["Norb", "What was it LIKE? Being second. All that TIME."], ["Dad", "You'd think it'd be the waiting. But the fella in front always looked like he was nearly done."], ["Dad", "So I'd get it ready. What I'd say to you, when I got in. I had it really good, by the end. I had it down to a minute."], ["Norb", "...What was it?"], ["Dad", "I don't know, champ. You came around the corner in my hat, and it went right out of my head."]]],
		["Dad", [["Norb", "I've made you something. It's a SIGN. I used a ruler."], ["Dad", "\"LINE STARTS HERE.\" Where does it go?"], ["Norb", "Nowhere. It's just for standing in. And you're FIRST."], ["Dad", "I've never been first. I don't know how you do it."]],
			["\"I'll stand behind you.\"", "\"I'll go in FRONT, then.\"", "\"You can let people in.\""], [[["Dad", "..."], ["Norb", "Has it moved?"], ["Dad", "Not yet."], ["Norb", "Good."]], [["Dad", "That's better. That's a lot better."], ["Dad", "You always look like you're nearly done, champ."]], [["Dad", "Can I? Your mother likes to be let in."], ["Norb", "Everybody likes to be let in, Dad."]]]]]},
}


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, said: Callable) -> void:
	if p.key == "basement":
		if over.call("cross"): add.call("nb_cross", "nb_cross", 8.1, 8.1, {"a": ["NORBERT", "PANCAKE", "BADGERS"][said.call("cross_5")]}, "One across", "\"Comes up for breakfast.\" Seven letters. She's given me a GOLD STAR.")
		if over.call("line"): add.call("nb_line", "sign", 13.3, 2.9, {"t": "LINE\nSTARTS\nHERE", "w": 0.7, "h": 0.6, "y": 0.6, "px": 0.15, "c": "3a5a8a"}, "The line", "He's put a doormat down. He's let the CAT in twice.")
	if p.key == "farm" and over.call("denise"):
		add.call("nb_denise", "cow", 6.6, 9.2, {"t": "47"}, "Denise", "She does 46's flies. 46 does hers. There aren't any FLIES.")
		add.call("nb_park", "sign", 8.6, 8.6, {"t": "RESERVED\nDENISE\nTUES.", "w": 0.9, "h": 0.7, "y": 0.5, "px": 0.16, "c": "3a5a8a"}, "A parking spot", "\"RESERVED: DENISE.\" She's parked very WELL. I'd have gone in backwards.")
	if p.key == "pudding":
		if over.call("tape"): add.call("nb_tape", "sign", 112.4, 35.9, {"t": "NOW PLAYING:\nTRACK ONE\nBY " + ["KIRAN", "THE\nDISPLAY MODELS", "KIRAN AND\nTHE MICROWAVES"][said.call("tape_4")], "w": 1.7, "h": 1.0, "y": 0.6, "px": 0.18, "c": "4a3a6a"}, "Kiran's sign", "There's a little speaker. You've got to get right up CLOSE. There's the sneeze.")
		if over.call("kale"): add.call("nb_kale", "nb_kale", 98.6, 34.4, {}, "Kale", "\"HI. I'M KALE. PLEASE DON'T.\" ...Hi, Kale. You're CRUSHING it.")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"nb_cross":
			m.size = Vector3(0.6, 1.4, 0.4)
			for sx: float in [-0.3, 0.3]: m.bar(Vector3(sx, 0, 0.1), Vector3(sx * 0.4, 1.45, -0.05), 0.025, Color("8a6844"))
			m.bar(Vector3(0, 0, -0.3), Vector3(0, 1.4, -0.06), 0.025, Color("7a5a3a")).at(Vector3(0, 0.95, 0.04), Vector3(-8, 0, 0)).box(Vector3.ZERO, Vector3(1.0, 0.72, 0.04), Color("b8923a"), 1).box(Vector3(0, 0, 0.02), Vector3(0.9, 0.62, 0.02), Color("f4f0e2"))
			for i in 7: m.box(Vector3(-0.36 + i * 0.12, 0.02, 0.035), Vector3(0.11, 0.13, 0.006), Color.WHITE).say(Vector3(-0.36 + i * 0.12, 0.02, 0.042), Vector3.ZERO, str(o.get("a", "NORBERT"))[i], 0.1, Color("2a3a8a"), "hand")
			for i in 5: m.box(Vector3(-0.24 + i * 0.12, 0.15 if i % 2 else -0.11, 0.035), Vector3(0.11, 0.11, 0.006), Color("20202a"))
			m.ball(Vector3(0.36, 0.23, 0.04), Vector3(0.05, 0.05, 0.015), Color("f0c83a")).at()
		"nb_kale":
			m.size = Vector3(1.6, 1.2, 1.2)
			m.box(Vector3(0, 0.22, 0), Vector3(1.7, 0.44, 1.1), Color("9a6a44"), 1).box(Vector3(0, 0.45, 0), Vector3(1.55, 0.06, 0.95), Color("4a3424"))
			for ring in 3:
				for i in 9 - ring * 2:
					var a := i * TAU / (9 - ring * 2) + ring * 0.4
					var r := 0.6 - ring * 0.18
					m.ball(Vector3(cos(a) * r, 0.68 + ring * 0.17, sin(a) * r * 0.75), Vector3(0.3, 0.27, 0.22), Color("5a9a3a").lerp(Color("c4e08a"), ring * 0.38 + (i % 2) * 0.09), 15)
			m.ball(Vector3(0, 1.1, 0), Vector3(0.3, 0.26, 0.28), Color("d4ec9a"), 15).cyl(Vector3(0, 1.12, 0), 0.315, 0.315, 0.08, Color("d8344a"))
			m.box(Vector3(0, 0.22, 0.57), Vector3(0.9, 0.3, 0.02), Color("f4f0e2")).say(Vector3(0, 0.22, 0.585), Vector3.ZERO, "HI. I'M KALE.\nPLEASE DON'T.", 0.1, Color("2a5a2a"), "hand")
		_: return false
	return true

class_name NeighborsAcross
extends RefCounted
## Four more stories for neighbors.gd. Nobody has the whole of one of these: each bit's told by somebody else, and he carries it
## across town. A bit that's told outside of town says where, in "at" (which bit: which place). The bits in "slow" need a while first.

const FACTS := ["A telephone rings in two places. Here, and wherever they're HOPING.", "A bench is a chair that's expecting company.",
	"They stamp your hand at the fair so you can come back in. Nobody's checked mine since 2009. I could walk in TODAY.",
	["@Wanda", "The counter was invented so you could sit next to somebody and not have to LOOK at them. It's genius."]]

const TALES := {
	"frank": {"title": "Who's Frank?", "slow": [6], "after": "after", "end": "There's a blue truck outside the diner. It doesn't go. It's Frank's.", "parts": [
		["Wanda", [[null, "ring"], ["Wanda", "Diner. ...No, hon. He's just stepped out."], ["Norb", "WHO has?"], ["Wanda", "Frank."], ["Norb", "Who's FRANK?"], ["Wanda", "No idea, sugar. Somebody calls for him every Thursday. I didn't like to say there isn't one."]],
			["\"How long's this been going ON?\"", "\"What did they SOUND like?\"", "\"Has he got a TAB?\""], [
				[["Wanda", "Since we got the wall phone. He takes the longest lunch in Ohio."]],
				[["Wanda", "Hopeful. You can't say \"wrong number\" to hopeful. It's like shutting a door on a dog."]],
				[["Wanda", "He does now. I put a coffee on it, so it'd look right."], ["Norb", "Did he PAY?"], ["Wanda", "He's good for it."]]]],
		["Dot", [["Norb", "Do you know a FRANK?"], ["Dot", "Drives the blue truck."], ["Norb", "You've SEEN him?"], ["Dot", "Nope. But she called up and asked if he was all right for gas. So I gave him a truck."], ["Norb", "She calls HERE?"], ["Dot", "Tuesdays. I tell her he's out back, kicking the tires."], ["Norb", "...What KIND of blue?"], ["Dot", "Like a mailbox. It's got a dent. I got carried away."]]],
		["Sheriff Buckley", [["Norb", "I need everything you've got on a FRANK. Blue truck. Drinks coffee on credit."], ["Sheriff Buckley", "Big fella. Bad knee."], ["Norb", "You KNOW him?"], ["Sheriff Buckley", "A lady called the station. She was worried about him, so I said I'd seen him Sunday, and he looked well."], ["Sheriff Buckley", "Then she asked after the knee. I didn't know he HAD a knee, son. I said it was on the mend."]],
			["\"That's a false REPORT, Dale.\"", "\"Which KNEE?\"", "\"That's three of you, covering for one man.\""], [
				[["Sheriff Buckley", "It's not a report. It's a kindness with a badge number."]],
				[["Sheriff Buckley", "The left. ...I've started favoring mine."]],
				[["Sheriff Buckley", "What would you call that?"], ["Norb", "An OPERATION."], ["Sheriff Buckley", "I'd have said manners."]]]],
		["Ms. Quill", [["Norb", "I've opened a file. Blue truck. Bad knee. Runs a tab. He's the best documented man in Ohio, and he's never been SEEN."], ["Ms. Quill", "He has a library card."], ["Norb", "He has a WHAT?"], ["Ms. Quill", "She called to ask if he was reading. I said westerns. And then it preyed on me, Mr. Plunkett. So I made him a card."], ["Norb", "Has he got anything OUT?"], ["Ms. Quill", "Three. He's very prompt."]]],
		["Mrs. Hendershot", [["Norb", "You write down EVERYBODY. Have you got a Frank?"], ["Mrs. Hendershot", "\"Thursday, 4:10. No sign of Frank.\" \"Thursday, 4:10. No sign of Frank.\""], ["Norb", "You've been WATCHING for him?"], ["Mrs. Hendershot", "Well, they all say he's stepped out, dear. I thought, sooner or later he'll have to step back."], ["Norb", "And the lady who CALLS?"], ["Mrs. Hendershot", "She's in town. I can hear the noon whistle down the line, and then I can hear it out the window."], ["Norb", "She's HERE? Then why doesn't she just come and LOOK for him?"], ["Mrs. Hendershot", "...I'll put a line under that. That's rather good."]]],
		["Wanda", [[null, "ring"], ["Wanda", "Get that, would you, sugar? I've got a pie in each hand."], ["Norb", "...Diner. TruthHound sp... Hello."], ["A voice", "Oh! Hello. Is Frank there?"], ["Norb", "..."], ["Norb", "He's just stepped OUT."], ["A voice", "Has he? And how was he looking?"]],
			["\"He's got a new HAT.\"", "\"He was asking after YOU.\"", "\"The knee's better.\""], [
				[["A voice", "Oh, good for him. I do like a hat."], ["Norb", "...There ISN'T a Frank. Is there?"], ["A voice", "There is, dear. It's short for Frances."], ["A voice", "I'd been in town four days, and I hadn't met a soul. So I called the diner, to ask if I'd come in yet."], ["A voice", "And a lady said, \"He's just stepped out.\" As if I came in all the TIME."], ["A voice", "And then somebody gave me a TRUCK."], ["Norb", "It's blue."], ["A voice", "I know. I love it."], ["Norb", "...You could step IN. You owe for a coffee."]],
				[["A voice", "...He's never done that before."], ["Norb", "...There ISN'T a Frank. Is there?"], ["A voice", "There is, dear. It's short for Frances."], ["A voice", "I'd been in town four days, and I hadn't met a soul. So I called the diner, to ask if I'd come in yet."], ["A voice", "And a lady said, \"He's just stepped out.\" As if I came in all the TIME."], ["A voice", "And then somebody gave me a TRUCK."], ["Norb", "It's blue."], ["A voice", "I know. I love it."], ["Norb", "...You could step IN. You owe for a coffee."]],
				[["A voice", "It is. I went up a whole flight on Monday."], ["Norb", "...YOU did?"], ["A voice", "Well, yes, dear. It's short for Frances."], ["A voice", "I'd been in town four days, and I hadn't met a soul. So I called the diner, to ask if I'd come in yet."], ["A voice", "And a lady said, \"He's just stepped out.\" As if I came in all the TIME."], ["A voice", "And then somebody gave me a TRUCK."], ["Norb", "It's blue."], ["A voice", "I know. I love it."], ["Norb", "...You could step IN. You owe for a coffee."]]]],
		["Wanda", [["Wanda", "She came in, Norbert. Little bitty thing, in a green coat. She sat right down there, and she said, \"I'm Frank.\""], ["Wanda", "And the whole counter stood up."], ["Norb", "What did she HAVE?"], ["Wanda", "Coffee, black. She can't stand it black. She said she didn't like to let him down."], ["Norb", "And the truck?"], ["Wanda", "Dot found her one. Mailbox blue. It doesn't go. Dale put the dent in it himself."], [null, "ring"], ["Wanda", "Diner. ...Frank? Hold on, hon. She's right here."]]],
	]},
	"bench": {"title": "Four Inches", "slow": [1, 5], "after": "after", "end": "The bench has stopped. It got where it was going.", "parts": [
		["Sheriff Buckley", [["Sheriff Buckley", "You measure things, don't you, Norbert?"], ["Norb", "PROFESSIONALLY."], ["Sheriff Buckley", "There's a bench gone from outside the old picture house."], ["Norb", "Stolen?"], ["Sheriff Buckley", "That's just it. It's still there. It's just not where it was."]],
			["\"Since WHEN?\"", "\"Did you QUESTION it?\"", "\"Is it ARMED?\""], [
				[["Sheriff Buckley", "I set my coffee down on the arm of it, mornings. Monday, I set my coffee down on nothing."]],
				[["Sheriff Buckley", "I sat with it for an hour. I did most of the talking."]],
				[["Sheriff Buckley", "It's got two of them, son. It's a bench."]]]],
		["Ms. Quill", [["Norb", "I've had chalk around it for a WEEK. It's moved four inches. East. ALL of it."], ["Ms. Quill", "I have a photograph from 1991. It's four hundred and seventy feet further up the road."], ["Norb", "Four inches a week. For..."], ["Ms. Quill", "Twenty seven years. It comes out exactly. I did it twice, and then I had to go and shelve something."], ["Norb", "Then it's not the BENCH. The bench is standing still. It's the TOWN. Somebody's reeling us IN."], ["Ms. Quill", "Toward what, Mr. Plunkett?"], ["Norb", "That's what I'd ask the BENCH."]]],
		["Regular Steve", [["Regular Steve", "NORBERT. I SAT ON THE BENCH ALL NIGHT, TO SEE HOW IT GOES."], ["Norb", "And?"], ["Regular Steve", "IT WOULD NOT GO WHILE I WAS LOOKING. IT IS SHY."], ["Regular Steve", "THEN A LADY CAME, WITH A BROOM. SHE SAID, \"FEET UP, DEAR.\" I PUT MY FEET UP. AND THEN I WAS FOUR INCHES AWAY."], ["Norb", "What LADY?"], ["Regular Steve", "SHE ASKED ME NOT TO SAY. SO I WILL NOT SAY."], ["Regular Steve", "SHE HAS A HEDGE."]]],
		["Mrs. Hendershot", [["Norb", "It's YOU."], ["Mrs. Hendershot", "I give it a push on Sundays. With my hip."], ["Norb", "Since 1991?"], ["Mrs. Hendershot", "It was all the way up there, Norbert. People sit on it. They sit, and they talk, and I can't make out a WORD."], ["Mrs. Hendershot", "I've got twenty seven years of \"man and woman, bench, laughing\". I'd like to know what was funny."]],
			["\"There's an ORDINANCE about benches.\"", "\"You could walk UP to it.\"", "\"When does it ARRIVE?\""], [
				[["Mrs. Hendershot", "It says nobody's to take one. It doesn't say how long they can take."]],
				[["Mrs. Hendershot", "And sit there on my own? People would think I was waiting for somebody."], ["Norb", "..."]],
				[["Mrs. Hendershot", "Five years this March. I've got it in the diary, under \"bench\"."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "Well? Who's moving it?"]],
			["\"It's the town. The town's MOVING.\"", "\"Nobody. It's SETTLING.\"", "\"Somebody who'd like to hear a joke.\""], [
				[["Sheriff Buckley", "That's about what I'd figured I'd have to write."], ["Sheriff Buckley", "...How far's she got left to go? The town."], ["Norb", "Ninety feet."], ["Sheriff Buckley", "Huh. I'd help, only I've got a knee. A fella your age could shift that in one night."]],
				[["Sheriff Buckley", "Four hundred feet's a lot of settling."], ["Norb", "It's a very tired BENCH."], ["Sheriff Buckley", "...And how far's it got left to settle?"], ["Norb", "Ninety feet."], ["Sheriff Buckley", "Huh. A fella your age could settle that in one night."]],
				[["Sheriff Buckley", "..."], ["Sheriff Buckley", "She used to bring the station cookies. She'd stay on the step. How far's she got left?"], ["Norb", "Ninety feet."], ["Sheriff Buckley", "Huh. A fella your age could do that in one night. I'd never see a thing."]]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "Norbert. It's outside my gate."], ["Norb", "IS it?"], ["Mrs. Hendershot", "It was ninety feet away on Sunday."], ["Norb", "That's how it is with continents. Nothing, nothing, nothing, INDIA."], ["Mrs. Hendershot", "There's chalk on your knees, dear."], ["Norb", "..."], ["Mrs. Hendershot", "Well. It's here. I had it down for March. I don't know what I'm to do with it NOW."], ["Norb", "You sit on it."], ["Mrs. Hendershot", "And what do people SAY?"]],
			["\"'Nice evening.'\"", "\"'Did you see that SEDAN?'\"", "\"I don't know. I've never been on one with somebody.\""], [
				[["Mrs. Hendershot", "It is, isn't it? It's a very nice evening."], ["Mrs. Hendershot", "6:20. \"Man and woman, bench.\""], ["Norb", "You left off \"laughing\"."], ["Mrs. Hendershot", "Give it a minute, dear."]],
				[["Mrs. Hendershot", "The gray one? With the HUBCAP?"], ["Norb", "He's got a hat on the back SEAT."], ["Mrs. Hendershot", "He had a different hat on Sunday. ...Oh, this is much better than the window."], ["Mrs. Hendershot", "6:20. \"Man and woman, bench.\" Give the rest a minute, dear."]],
				[["Mrs. Hendershot", "No. Well. Nor me."], ["Norb", "..."], ["Mrs. Hendershot", "Gerald's fallen over again. Look at him. He looks like you getting off the bus."], ["Norb", "HA!"], ["Mrs. Hendershot", "6:20. \"Man and woman, bench, laughing.\" There. So that's what it is."]]]],
	]},
	"admit": {"title": "Admit One", "slow": [5], "after": "after", "end": "It's up in Steve's yard. He's had it laminated. Twice.", "parts": [
		["Dot", [["Dot", "Found a ham, in the bottom of the ice chest. It's got a ribbon on it."], ["Norb", "WHOSE ham?"], ["Dot", "County fair, eight years back. \"To our ten thousandth visitor.\" They rang a bell and everything. He never came up for it."], ["Norb", "So there's somebody in this town with a winning ticket. And they don't KNOW."], ["Dot", "Or they don't care for ham."], ["Norb", "Nobody walks away from a HAM, Dot. Not unless they've got something to HIDE."]]],
		["Brad", [["Brad", "Don't talk to me about the fair, bro."], ["Norb", "What number WERE you?"], ["Brad", "Nine thousand, nine hundred, and ninety nine."], ["Norb", "...Oh, BRAD."], ["Brad", "I stopped to do my hair. If I'd stopped to do BOTH sides, that's my ham."], ["Norb", "Who was in line BEHIND you?"], ["Brad", "I've got the footage. It's all me. There's just an elbow. In a suit. In JULY."]]],
		["Ms. Quill", [["Ms. Quill", "The Post for that July. \"Record Crowd At Fair.\" That's Bradley, crying. And behind him..."], ["Norb", "There's a man holding his ticket up to the camera. With both HANDS. Like it's a PASSPORT."], ["Ms. Quill", "Do you know him?"], ["Norb", "He's looking right down the lens. He's smiling with ALL his teeth. He's got his hat on SIDEWAYS."], ["Norb", "...Yeah. I know him."]]],
		["Regular Steve", [["Norb", "Steve. Eight years ago, at the fair. Did a man give you a TICKET?"], ["Regular Steve", "YES. THOSE ARE MY PAPERS."], ["Norb", "Your what?"], ["Regular Steve", "IT WAS MY FIRST DAY. THERE WAS A GATE. I DID NOT KNOW IF I WAS ALLOWED. AND A MAN GAVE ME A CARD, AND IT SAYS, \"ADMIT ONE\"."], ["Regular Steve", "I AM ONE."], ["Regular Steve", "I HAVE CARRIED IT EVERY DAY SINCE. IN CASE SOMEBODY ASKS."]],
			["\"...Has anybody ever asked?\"", "\"Where do you KEEP it?\"", "\"Steve. It's for a HAM.\""], [
				[["Regular Steve", "NO. I THINK IT IS BECAUSE I LOOK SO SURE."], ["Norb", "..."], ["Norb", "Don't give that to ANYBODY, Steve. I'll be back."]],
				[["Regular Steve", "IN MY SHOE. THE OTHER SHOE IS FOR MONEY."], ["Norb", "..."], ["Norb", "Leave it in the shoe, Steve. I'll be back."]],
				[["Regular Steve", "WHAT IS FOR A HAM?"], ["Norb", "..."], ["Norb", "Nothing. Nothing's for a ham. Put it back in your shoe. I'll be back."]]]],
		["Sheriff Buckley", [["Norb", "Say there's a man. HYPOTHETICALLY. And the only thing he's got that says he can live here is a ticket to a fair."], ["Sheriff Buckley", "Hypothetically, how tall is he?"], ["Norb", "TALL."], ["Sheriff Buckley", "I've been at it twenty five years, son. I've never asked anybody for their papers. I wouldn't know what they looked like."], ["Norb", "HE would. He'd really like some."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "I've got a typewriter, and I've got a stamp that says \"RECEIVED\". Give me a minute."], [null, "stamp"], ["Norb", "...He'll need a frame."]]],
		["Regular Steve", [["Norb", "It's from the SHERIFF. It's got a stamp."], ["Regular Steve", "\"TO WHOM IT MAY CONCERN. HE'S WITH US.\""], ["Regular Steve", "..."], ["Regular Steve", "WHO IS IT CONCERNING?"], ["Norb", "Nobody, Steve. That's the POINT."], ["Norb", "So you can hand the ticket in now. You were the ten thousandth. You've won a ham."], ["Regular Steve", "I WAS ADMITTED. AND THERE WAS ALSO A HAM?"]],
			["\"There was a BELL, too.\"", "\"Eight years ago. I wouldn't EAT it.\"", "\"You could give it to Brad.\""], [
				[["Regular Steve", "I HEARD THE BELL. I THOUGHT IT WAS FOR BRAD."], ["Regular Steve", "I WILL KEEP THE TICKET. ONE SAYS I CAN COME IN. THE OTHER SAYS I CAN STAY."], ["Regular Steve", "THE HAM SAYS \"KEEP FROZEN\". I DO NOT KNOW WHO IT IS TALKING TO."]],
				[["Regular Steve", "I WOULD NEVER EAT HIM. WE ARRIVED ON THE SAME DAY."], ["Regular Steve", "I WILL KEEP THE TICKET, TOO. ONE SAYS I CAN COME IN. THE OTHER SAYS I CAN STAY."], ["Regular Steve", "THE HAM SAYS \"KEEP FROZEN\". HE CAN BE IN CHARGE OF THE FREEZER."]],
				[["Regular Steve", "YES. HE CRIED VERY HARD FOR IT."], ["Regular Steve", "BUT I WILL KEEP THE TICKET. ONE SAYS I CAN COME IN. THE OTHER SAYS I CAN STAY."], ["Norb", "He'll say the ham's FAKE."], ["Regular Steve", "THEN HE WILL BE HAPPY TWICE."]]]],
	]},
	"tune": {"title": "How Does It End?", "slow": [5], "after": "after", "at": {4: "hill"}, "end": "It's on the shelf in the basement. I'm not telling ANYBODY.", "parts": [
		["Kiran", [["Kiran", "\"Come on down to Merriman's... where the sofas are...\""], ["Norb", "Are WHAT?"], ["Kiran", "Oh, man. Was I singing? It was in there when I got here."], ["Norb", "Where the sofas are WHAT, Kiran?"], ["Kiran", "It doesn't say. It goes up, and it stops. It's been going up since I was a kid."]]],
		["Dot", [["Norb", "\"Come on down to Merriman's...\""], ["Dot", "\"...where the sofas are...\""], ["Norb", "You TOO?"], ["Dot", "I've been pumping gas to that since 1983. I figure it's CHEAP. \"Where the sofas are cheap.\" But then you'd have to sing \"cheap\", and nobody can."], ["Norb", "Who's MERRIMAN?"], ["Dot", "Sold sofas. Shut a long time back. People kept coming in and asking him how it went. It wore him down."]]],
		["Mom", [["Mom", "\"...where the sofas are...\" Oh, don't look at me like that, sweetie. It's only the commercial."], ["Norb", "How does it END, Mother?"], ["Mom", "It didn't. It was on the radio, the first night they ran it. And it got as far as \"are\", and the storm took the power out."], ["Norb", "All of it?"], ["Mom", "The whole town, hon. We all just stood there in the dark."], ["Norb", "So everybody's got the same song in their head, with the end cut off. And your brain can't let go of a thing till it's FINISHED."], ["Norb", "Nobody's done that on PURPOSE. That's what worries me. It WORKS."]]],
		["Ms. Quill", [["Norb", "I need the end of a SONG."], ["Ms. Quill", "Merriman's. I've had forty one requests. I've got a page of guesses. \"Deep.\" \"Yours.\" \"Waiting.\""], ["Norb", "\"Where the sofas are WAITING\"?"], ["Ms. Quill", "That was mine. I was in a mood."], ["Ms. Quill", "The recording would be up at the radio station, if it's anywhere. I've never liked to ask. ...You'll tell me if I was close?"]]],
		["Lonesome Lou", [["Lonesome Lou", "Merriman's. Yeah. I was on that night, son. Lights came back, and there was the tape. Thirty seconds in. Two to go."], ["Norb", "And how does it END?"], ["Lonesome Lou", "Never played it. I figured the moment had gone."], ["Norb", "You've had it here since 1983?"], ["Lonesome Lou", "I look at it sometimes."]],
			["\"Play it.\"", "\"Play it QUIETLY.\"", "\"...Are we sure?\""], [
				[["Lonesome Lou", "Then you'll be the only one who knows, son. You and me."], [null, "static"], ["A tape", "\"...where the sofas are... SOFAS.\""], ["Norb", "..."], ["Norb", "That's IT?"], ["Lonesome Lou", "He wasn't a songwriter. He was a sofa man."], ["Norb", "The whole TOWN..."], ["Lonesome Lou", "Yep. So. You want to go and tell 'em?"]],
				[["Lonesome Lou", "I'll turn it down to one."], [null, "static"], ["A tape", "\"...where the sofas are... sofas.\""], ["Norb", "..."], ["Norb", "That's IT?"], ["Lonesome Lou", "He wasn't a songwriter. He was a sofa man."], ["Norb", "The whole TOWN..."], ["Lonesome Lou", "Yep. So. You want to go and tell 'em?"]],
				[["Lonesome Lou", "Nope. That's why there's dust on it."], [null, "static"], ["A tape", "\"...where the sofas are... SOFAS.\""], ["Norb", "..."], ["Norb", "That's IT?"], ["Lonesome Lou", "He wasn't a songwriter. He was a sofa man."], ["Norb", "The whole TOWN..."], ["Lonesome Lou", "Yep. So. You want to go and tell 'em?"]]]],
		["Kiran", [["Kiran", "\"...where the sofas are...\" Hey, man. Did you ever find out how it goes?"]],
			["\"'Sofas.' It's just 'SOFAS'.\"", "\"It doesn't END, Kiran.\"", "\"What do YOU think it is?\""], [
				[["Kiran", "...Huh."], ["Kiran", "..."], ["Kiran", "It's really quiet in here now, man."], ["Norb", "I'm sorry. I'm SORRY. I shouldn't have..."], ["Kiran", "\"Come on down to Merriman's...\""], ["Norb", "...Oh, thank goodness."]],
				[["Kiran", "Huh. Yeah. That's kind of nice, actually."], ["Norb", "I've found out something TRUE. The whole town wants to know it. And I'm not going to POST it."], ["Kiran", "What?"], ["Norb", "Nothing. Sing it again."]],
				[["Kiran", "I always figured it was \"home\"."], ["Norb", "..."], ["Norb", "It's \"home\"."], ["Kiran", "For REAL?"], ["Norb", "I heard the tape."], ["Kiran", "...I KNEW it."]]]],
	]},
}


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key == "basement" and over.call("tune"): add.call("nb_reel", "nb_reel", 13.0, 8.2, {}, "A reel of tape", ["\"MERRIMAN'S. 30 SEC.\" There's two seconds on there that'd stop the whole TOWN.", "I hum the first bit to it. It's only fair."])
	if p.key != "pudding": return
	if over.call("frank"): add.call("nb_truck", "nb_truck", 25.0, 59.5, {}, "Frank's truck", ["Mailbox blue. There's a dent in it. It's just like everybody SAID.", "There's three westerns on the seat, and a cushion, so she can see over the wheel. It doesn't GO anywhere."])
	if over.call("bench"): add.call("nb_bench", "bench", 26.4, 36.4, {}, "The bench", ["Four hundred and seventy feet, in twenty seven years. It's the fastest anybody's ever moved for me on this STREET.", "There's a cushion on one end, and a notebook on the other. I'm allowed the middle."])
	if over.call("admit"): add.call("nb_papers", "sign", 43.6, 35.4, {"t": "TO WHOM IT\nMAY CONCERN:\nHE'S WITH US.\nD. BUCKLEY", "w": 1.4, "h": 1.0, "y": 0.6, "px": 0.16, "c": "f4f0e2", "tc": "2a2a34"}, "Steve's papers", ["\"TO WHOM IT MAY CONCERN. HE'S WITH US.\" It's got a stamp on it. The stamp says \"RECEIVED\".", "He dusts it. He's got the ticket in the corner of the frame."])


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"nb_truck":
			m.size = Vector3(1.9, 1.8, 4.2)
			var c := Color("2a5aa8")
			for z: float in [-1.3, 1.3]:
				for x: float in [-0.86, 0.86]: m.at(Vector3(x, 0.34, z), Vector3(0, 0, 90)).cyl(Vector3(0, -0.1, 0), 0.34, 0.34, 0.2, Color("1c1c20"), 0, 0, 14).cyl(Vector3(0, -0.11, 0), 0.16, 0.16, 0.22, Color("c8ccd0")).at()
			m.soft(Vector3(0, 0.72, 0), Vector3(1.8, 0.52, 4.2), 0.12, c).soft(Vector3(0, 1.3, 0.35), Vector3(1.6, 0.8, 1.4), 0.16, c)
			m.box(Vector3(0, 1.38, 0.35), Vector3(1.63, 0.38, 0.95), Color("8ab0c0")).box(Vector3(0, 1.38, 1.03), Vector3(1.3, 0.4, 0.05), Color("8ab0c0"))
			m.box(Vector3(0, 1.0, -1.25), Vector3(1.4, 0.03, 1.4), Color("1c2c44"))
			for x: float in [-0.8, 0.8]: m.box(Vector3(x, 1.08, -1.25), Vector3(0.1, 0.22, 1.6), c)
			m.box(Vector3(0, 1.08, -2.02), Vector3(1.7, 0.22, 0.08), c).box(Vector3(0, 0.5, 2.12), Vector3(1.7, 0.16, 0.1), Color("c8ccd0")).box(Vector3(0, 0.5, -2.12), Vector3(1.7, 0.16, 0.1), Color("c8ccd0"))
			for x: float in [-0.62, 0.62]: m.ball(Vector3(x, 0.78, 2.08), Vector3(0.13, 0.13, 0.05), Color("ffe8b0"))
			m.ball(Vector3(0.88, 0.74, -0.7), Vector3(0.03, 0.14, 0.2), Color("1c4080")) # the dent
			for i in 3: m.box(Vector3(0.3, 1.24 + i * 0.05, 0.86), Vector3(0.2, 0.045, 0.14), [Color("a8643a"), Color("d8b050"), Color("7a3a2a")][i])
		"nb_reel":
			m.size = Vector3(0.5, 0.95, 0.4)
			m.box(Vector3(0, 0.4, 0), Vector3(0.46, 0.8, 0.36), Color("7a5a3c"), 1).box(Vector3(0, 0.82, 0), Vector3(0.52, 0.04, 0.42), Color("8a6844"), 1)
			m.at(Vector3(0, 1.0, 0.02), Vector3(80, 0, 0)).cyl(Vector3.ZERO, 0.16, 0.16, 0.02, Color("c8ccd0"), 0, 0, 18).cyl(Vector3(0, 0.02, 0), 0.12, 0.12, 0.03, Color("3a2820"), 0, 0, 18).cyl(Vector3(0, 0.05, 0), 0.16, 0.16, 0.012, Color("c8ccd0"), 0, 0, 18).cyl(Vector3(0, 0.06, 0), 0.03, 0.03, 0.012, Color("3a2820")).at()
			m.box(Vector3(0, 0.6, 0.185), Vector3(0.36, 0.12, 0.01), Color("f4f0e2")).say(Vector3(0, 0.6, 0.195), Vector3.ZERO, "MERRIMAN'S", 0.07, Color("2a2a34"), "hand")
		_: return false
	return true

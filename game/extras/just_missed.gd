class_name JustMissed
extends RefCounted
## SPOILERS. There's a man in a raincoat asking for Norb all over town, and Norb's always just missed him.

const MAN := "Murray"
const LOOKS := {MAN: {"skin": "e8bc9c", "hair": "e0dcd4", "hair_style": "short", "glasses": "4a4038", "top": "f0ece0", "tie": "6a8a5a", "coat": "d8b440", "legs": "5a5048", "belly": 0.3, "tall": 0.9}}
const NAMES := {MAN: "ffd860"}

const CASES := [
	{"id": "missed", "from": 2, "sticker": "eye", "tell": 3, "title": "You Just Missed Him", "lead": "There's a man in a raincoat asking for me. He's been to every store in town. Everywhere I go, I've JUST missed him. That's not luck. That's training.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "He was at Circuit Barn a minute ago. Kiran's behind the counter. Get a description.", "got": "He's small and polite, in a yellow raincoat. He's got an old envelope with CRAYON on it.",
				"talk": [["Kiran", "Oh, man. You just missed him."], ["Norb", "Who? WHO did I miss?"], ["Kiran", "Little guy. Yellow raincoat. Super polite. He said he's looking for \"a man in a hat\"."], ["Norb", "What did you say?"], ["Kiran", "I said, \"Is it a fedora?\" He said, \"I wouldn't call it that to his face.\""], ["Norb", "...He's done his research."],
					["Kiran", "He had an envelope. A really old one. It had crayon on it. I told him you'd be at the diner."], ["Norb", "KIRAN!"], ["Kiran", "You're always at the diner."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "He's gone to the diner. Kiran SENT him there. If I hurry, I can get there before me.", "got": "He asked if I was still about this high. He's paid for my coffee.",
				"talk": [["Wanda", "You just missed him, hon. I sent him over to Circuit Barn."], ["Norb", "I was AT Circuit Barn!"], ["Wanda", "Well, that's why I sent him."], ["Norb", "What did he want?"], ["Wanda", "You. He asked if you were still about this high. He held his hand out. It was down here, by the napkins."], ["Norb", "I haven't been that high since 1992!"],
					["Wanda", "That's what I said. I said, \"Not lately.\" Then he bought you a coffee. It's still hot."], ["Norb", "He knows how I TAKE it!"], ["Wanda", "He asked me, hon. I said six sugars. He wrote it down."]]},
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Somebody must've seen where he goes. Mrs. Hendershot sees where everybody goes. She's next door.", "got": "He's always one minute BEHIND me. And he's chased me before, in 1992. He got off the same bus.",
				"talk": [["Mrs. Hendershot", "You've been past my window six times today, Norbert. And so has he."], ["Norb", "You've SEEN him? How far ahead is he?"], ["Mrs. Hendershot", "He isn't ahead, dear. \"2:10, Norbert, going north. 2:11, raincoat, going north. 2:24, Norbert, going south. 2:25, raincoat.\""], ["Norb", "He's behind me? I'm behind HIM!"], ["Mrs. Hendershot", "Yes. It's been like watching a very small parade."],
					["Mrs. Hendershot", "It isn't the first time, either. I looked him up."], ["Mrs. Hendershot", "\"October 9, 1992. 3:15, bus. Norbert gets off. Man in yellow raincoat gets off, waving. Norbert runs. Man runs. Norbert runs faster.\" I gave you a star."], ["Norb", "He's been after me for TWENTY SIX YEARS."], ["Mrs. Hendershot", "It's the same raincoat, dear. He's kept it very nice."]]},
			{"at": "statue", "place": "pudding", "cast": true, "hint": "Everybody goes looking for ME, and nobody's ever just missed the statue. It's in the square. Think about why.", "got": "He's caught me. He's out of breath. He says his name's Murray.",
				"talk": [["Norb", "Ezekiel Pudding. A hundred and seven years in one spot. Not ONE person's ever just missed him."], ["Norb", "There's something in that. I don't have time to think about it. That man was here a MINUTE ago."]],
				"mini": "turns:missed", "then": [["Murray", "Excuse me. Are you the man... Give me a second. Are you the man in the hat?"], ["Norb", "WHO SENT YOU?"], ["Murray", "Nobody. It's my day off. They're all my day off now."], ["Murray", "You're a very brisk walker, son. You always were."]]}],
		"at": "@Murray", "place": "pudding", "hint": "He's by the statue, in the yellow raincoat. He's got the envelope. This time, don't run.", "talk": [["Murray", "I'm Murray. I've got something here for you. I tried to give it to you once before, and you went over a hedge."], ["Norb", "I know who you are. I know what's in the envelope. I've worked it out."], ["Murray", "Have you? I've always wondered."]],
		"q": ["It's a BILL. I ran out on a hot dog", "It's ORDERS. You're my handler", "It's MINE. I left it on the bus"], "right": 2,
		"wrong": ["Then you'd owe me, and I'd have run a lot faster.", "I was in carpets, son. The only thing I ever handled was carpet.", ""],
		"after": [["Murray", "On the seat. You got off, so I got off. I said, \"Excuse me, son!\" And you ran."], ["Norb", "You were a strange man in a RAINCOAT!"], ["Murray", "It was raining."], ["Norb", "\"TOP SECRET. PROPERTY OF N. PLUNKETT, AGE SEVEN AND A LOT. DO NOT OPEN.\" ...Did you open it?"], ["Murray", "It says not to."], ["Norb", "You had it for twenty six YEARS!"], ["Murray", "It says it on both sides."],
			["Norb", "It's a list. \"THINGS I HAVE NOTICED. ONE. The moon follows our car. TWO. Mom can tell when I'm not asleep.\""], ["Norb", "\"THREE. There's a man on this bus in a yellow raincoat. He SMILED at me. I think he's going to follow me.\""], ["Murray", "...Well."], ["Norb", "I was right."], ["Murray", "You were, son. All the way to the hedge."],
			["Norb", "Everybody said I IMAGINED you! Why now? Why today?"], ["Murray", "I retired Friday. I had three things on my list. This, the gutters, and Portugal."], ["Norb", "You could've MAILED it!"], ["Murray", "It says TOP SECRET, son."], ["Norb", "..."], ["Norb", "Where do you even live?"], ["Murray", "Around the corner from you. The whole time. I wave."], ["Norb", "That's YOU? I've got you down as \"SIGNALING\"!"]],
		"truth": "I was followed, all along, by a man with very good manners. I made it happen by leaving the evidence on the bus. It's the best detective work I've ever done, and I was seven.",
		"end": "Murray waved this morning, and I waved back. It's strange. I feel like I've lost a suspect, and I've got a very nice man in a RAINCOAT.",
		"post": ["MAN CATCHES UP WITH OTHER MAN", "Pursuit covers four blocks, twenty six years", "A chase that began at a Pudding Falls bus stop in 1992 has ended by the statue, when one party stood still. The other has asked to sit down. Both are expected to be waving by the weekend."]},
]

const FACTS := ["If two people are lost, and they both go looking, it takes twice as long as if one of them stands still. Somebody's worked that out. I'd like to know who LOST them."]


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	if int(G.cases.get("missed", 0)) == 4 and not p.folk.has(MAN): p.person(MAN, 96.6, 32.2, 20)

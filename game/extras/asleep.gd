class_name Asleep
extends RefCounted
## SPOILERS. Somebody's been tidying the basement at night. For once it's not his mother. He's got a chart, he's got three papers, and
## every single thing she says is true.

const CASES := [
	{"id": "asleep", "from": 4, "sticker": "print", "tell": 1, "title": "Somebody's Been Tidying", "lead": "My basement's getting tidier. One thing a night. I go to sleep, and I wake up, and something's been put away.",
		"stops": [
			{"at": "comics", "place": "basement", "hint": "It started with the comics. In the basement.", "got": "The comics are in order of how much I LIKE them.", "talk": [["Norb", "These were in a heap. It was a system. Now they're in order."], ["Norb", "It isn't by date. It isn't by number. \"Law Duck\" nine. Then \"Law Duck\" two. That's not how you'd... oh."], ["Norb", "It's how much I like them. That isn't written down anywhere."]]},
			{"at": "washer", "place": "basement", "hint": "I set up a camera last night, on a string. It's on top of the washing machine.", "got": "3:12 AM. My bed was empty.",
				"find": {"kind": "photo", "title": "THE BASEMENT, 3:12 AM", "ask": "One picture. The string was pulled at 3:12. What's WRONG with it?", "clue": 0, "indoors": true,
					"things": [["bed", -3.9, -1.4, "The bed. It's empty.", "It's empty. At three in the morning. Somebody's MOVED me."], ["boxes", 4.4, -1.6, "The comics.", "They're in order already. He works fast."],
						["bin", 1.9, -1.7, "The trash. It's been taken out.", "It's empty. It's never empty. But he could have done that at ANY time."], ["washer", -1.2, -1.9, "The washing machine.", "There's one shirt in it. It's sitting very nicely. It's not a witness."]],
					"folk": [["Norb", 0.4, 0.2, "Me.", "That's only me. Standing up, with my eyes shut and a duster. I know where I was. I want to know who ELSE was there.", "shamble"]]},
				"talk": [["Norb", "So he waits till I'm asleep. He gets me out of the bed. He makes the bed. And then he puts me back."], ["Norb", "And he's left footprints. Bare ones, from the bed to the washer. Size ten. He's even got MY FEET."], ["Norb", "There's only one person who's ever made that bed."]]}],
		"at": "@Mom", "place": "pudding", "hint": "Go up and see Mom. Take the chart.", "talk": [["Norb", "Mother. Stay there. I've got a chart."], ["Mom", "Oh, it's lovely, hon. Is that my nose?"], ["Norb", "You're the only suspect. There were going to be others. I ran out of pen."], ["Norb", "I've got the comics. I've got the footprints. And I've got Mrs. Hendershot's log, from next door. 9:40 PM. Barb's light goes out."]],
		"doubt": {"mini": "turns:mom", "then": [["Norb", "They're all true. Every one. She's innocent."], ["Mom", "Is that good, sweetie?"], ["Norb", "It's a disaster. I used the big paper."]]},
		"q": ["It's a very tidy BURGLAR", "The basement's doing it ITSELF", "It's ME. In my SLEEP."], "right": 2,
		"wrong": ["He'd have taken something, hon. He wouldn't have left a coaster.", "It's had thirty years to start, sweetie.", ""],
		"after": [["Norb", "Who knows which \"Law Duck\" I like? ME. Who's got feet like that? ME."], ["Mom", "You did the dishes in March. With your eyes shut. You did the insides of the cups."], ["Norb", "Why didn't you say anything?"], ["Mom", "Well, you'd have stopped."],
			["Norb", "..."], ["Mom", "You could've asked me to help, you know. With the case. Before you did the chart."], ["Norb", "You were the suspect."], ["Mom", "I'd have been good, though."], ["Norb", "...You can hold the string on the next one."], ["Mom", "I'll get my coat."]],
		"truth": "It's me. I get up at three, I put everything away, and I've never once thanked myself. I accused my mother, with a chart. She's asked to keep it.",
		"end": "There was a note in my sandal this morning. \"DO YOUR SOCKS. N.P.\" So now he's been in my HOUSE.",
		"post": ["INTRUDER TIDIES BASEMENT", "\"I'd have him back,\" says victim's mother", "A man who's been getting into a basement on Maple Street to put things away has been identified. He lives there. His mother would like it noted that she was in bed by ten."]},
]

const FACTS := ["A sleepwalker can cook, drive and hold a conversation. So can a guard. How would you know?"]


## The photograph, on its own, for a look at it.
static func play(_which: String) -> Mini: return Finds.make(CASES[0].stops[1].find)

class_name Klaus
extends RefCounted
## SPOILERS. Somebody's killed a gnome, and the trouble isn't finding out who. The trouble is that everybody's confessed.

const CASES := [
	{"id": "klaus", "from": 2, "sticker": "gnome", "tell": 3, "title": "Who Killed Klaus?", "lead": "Klaus is in nineteen pieces. He's a GNOME. He never hurt anybody. And five people have already CONFESSED.",
		"stops": [
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot's next door. She's asked for me by NAME. She's never done that. She's done it by number.", "got": "Klaus is dead. Five people say they did it.",
				"talk": [["Mrs. Hendershot", "It's Klaus, Norbert. He's on my desk, in a dish towel."], ["Norb", "Who'd DO that? He was the NICE one."], ["Mrs. Hendershot", "Well, that's the trouble. I telephoned five people, and all five of them said, \"I'm so sorry, it was me.\""], ["Norb", "...Did they say it all together?"], ["Mrs. Hendershot", "Go and have a look at him, dear. You notice things. It's a great nuisance, most of the time."]]},
			{"at": "idalog", "place": "pudding", "hint": "He's on her desk, in the back room. Take your hat off. Then put it back ON, so you look like a detective.", "got": "He's been broken before. FIVE times. There's five kinds of glue.",
				"talk": [["Norb", "Nineteen pieces. Poor little guy. He's still smiling. That's the worst PART."], ["Norb", "Hold on. There's glue on him. It's OLD. And it isn't all the same glue."], ["Norb", "This isn't the first time somebody's broken Klaus."]],
				"mini": "turns:klaus", "then": [["Norb", "So that's what they've all confessed to. The wrong DAY."], ["Norb", "And there's one crack with no glue in it at all. That's the one that got him. That's from this MORNING."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff confessed first. He confessed before she'd said what it was. He's on Maple Street.", "got": "The Sheriff did it in 2009. He's been carrying that around.",
				"talk": [["Sheriff Buckley", "I did it, son. I backed the cruiser up. I heard a crunch, and there was a little red hat."], ["Norb", "WHEN, Dale?"], ["Sheriff Buckley", "Two thousand nine."], ["Norb", "He died this MORNING."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "I've sent that woman a card every year. She must think I'm very fond of her."], ["Norb", "You're all guilty, and none of you DID it. This is the worst case I've ever had."]]},
			{"at": "gnome2", "place": "pudding", "hint": "Five old crimes and one new one. Go back to where it happened. It's the front lawn, next door.", "got": "No footprints. No tire marks. One yellow DUSTER, in the grass.",
				"talk": [["Norb", "This is his spot. There's another one standing in it. He's wearing a sign. \"ACTING KLAUS.\""], ["Norb", "There's no footprints. There's no tire marks. Nobody ran. Nobody even hurried."], ["Norb", "There's a duster in the grass. It's yellow. It's still got polish on it."], ["Norb", "And the other eight are all shiny down ONE side. Somebody stopped, halfway along."]]}],
		"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Go and tell her. Go GENTLY. She's in the front room.", "talk": [["Mrs. Hendershot", "Well? Which of them was it?"], ["Norb", "They all broke him, Ida. Years ago. They all glued him, and they all hoped you'd never look."], ["Mrs. Hendershot", "And this morning?"], ["Norb", "..."]],
		"q": ["It was the WIND", "He JUMPED", "You were DUSTING him"], "right": 2,
		"wrong": ["That's what you told me in 1991, dear.", "He had everything to live for, Norbert. He had a view of the bus stop.", ""],
		"after": [["Mrs. Hendershot", "I only turned him around to do the back."], ["Norb", "You could've just GLUED him. Why'd you call five people?"], ["Mrs. Hendershot", "I've told this whole street to watch those gnomes since 1961. And then it was ME. I wanted to hear how it's done."], ["Norb", "They thought they'd gotten AWAY with it."],
			["Mrs. Hendershot", "Look under his boot."], ["Norb", "It's pencil. \"Dale, 2009. Wanda, 2003. Kiran, last Easter.\" You KNEW? You never SAID?"], ["Mrs. Hendershot", "They'd gone to such trouble with the glue."],
			["Norb", "There's one more. Right at the top. \"Norbert, age six.\""], ["Mrs. Hendershot", "You looked me in the eye, and you said it was the wind."], ["Norb", "...What did I use?"], ["Mrs. Hendershot", "Bubble gum, dear. It's the only part of him that's never come off."]],
		"truth": "Everybody on this street's broken Klaus, and everybody's fixed him. He's mostly glue by now. He's the strongest gnome in Ohio.",
		"end": "He's back on the lawn. There's a new line under his boot, in pencil. \"Ida. Dusting.\" She's left some room underneath.",
		"post": ["GNOME FOUND IN PIECES", "Five confess, all to the wrong day", "A garden gnome on Maple Street is recovering after what police call \"nine years of guilt\". The Sheriff has asked anybody else who broke him to form a line. There's a line."]},
]

const FACTS := ["Garden gnomes were banned from the fanciest flower show in the world for a hundred years. ALL of them. For something ONE of them did."]

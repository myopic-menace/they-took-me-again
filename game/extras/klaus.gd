class_name Klaus
extends RefCounted
## SPOILERS. Somebody's killed a gnome, and the trouble isn't finding out who. The trouble is that everybody's confessed.
## It was Ida, and she really doesn't know: she turned him around to dust his back, went in to the telephone, and he tipped over.

const CASES := [
	{"id": "klaus", "from": 2, "sticker": "gnome", "tell": 3, "title": "Who Killed Klaus?", "lead": "Klaus is in nineteen pieces. He's a gnome. He never hurt anybody. And five people have already confessed.",
		"stops": [
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot's next door. She's asked for me by name. She's never done that. She's done it by number.", "got": "Klaus is dead. Five people say they did it.",
				"talk": [["Mrs. Hendershot", "It's Klaus, Norbert. He's on my desk, in a dish towel."], ["Norb", "Who'd DO that? He was the nice one."], ["Mrs. Hendershot", "I was out seeing to them this morning, and the telephone rang. I wasn't gone two minutes. And there he was, on the grass."], ["Mrs. Hendershot", "So I called five people I've had my eye on. And all five of them said, \"I'm so sorry, it was me.\""], ["Mrs. Hendershot", "Wanda. Kiran. Ms. Quill. Steven. And Dale said it before I'd told him what IT was."], ["Norb", "...Did they say it all together?"], ["Mrs. Hendershot", "They can't ALL have. Go and have a look at him, dear. You notice things. It's a great nuisance, most of the time."]]},
			{"at": "idalog", "place": "pudding", "hint": "He's on her desk, in the back room. Take your hat off. Then put it back ON, so you look like a detective.", "got": "He's been broken before. FIVE times. There's five kinds of glue.",
				"talk": [["Norb", "Nineteen pieces. Poor little guy. He's still smiling. That's the worst part."], ["Norb", "Hold on. There's glue on him. It's old. And it isn't all the same glue."], ["Norb", "This isn't the first time somebody's broken Klaus."]],
				"mini": "turns:klaus", "then": [["Norb", "Five old breaks, and five kinds of glue. So that's what they've all confessed to. The wrong day."], ["Norb", "And there's one crack with no glue in it at all. That's the one that got him. That's from this morning."], ["Norb", "He won't stand up, either. There's so much glue in his boots, he leans. He'd only ever stay up facing one way."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff confessed first. He confessed before she'd said what it was. He's on Maple Street.", "got": "The Sheriff did it in 2009. He's been carrying that around.",
				"talk": [["Sheriff Buckley", "I did it, son. I backed the cruiser up. I heard a crunch, and there was a little red hat."], ["Norb", "WHEN, Dale?"], ["Sheriff Buckley", "Two thousand nine."], ["Norb", "He died this morning."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "I've sent that woman a card every year. She must think I'm very fond of her."], ["Norb", "You're all guilty, and none of you DID it. This is the worst case I've ever had."]]},
			{"at": "gnome2", "place": "pudding", "hint": "Five old crimes and one new one. Go back to where it happened. It's the front lawn, next door.", "got": "No footprints. No tire marks. One yellow DUSTER, in the grass.",
				"talk": [["Norb", "This is his spot. There's another one standing in it. He's wearing a sign. \"ACTING KLAUS.\""], ["Norb", "There's no footprints. There's no tire marks. Nobody ran. Nobody even hurried."], ["Norb", "There's a duster in the grass. It's yellow. It's still got polish on it."], ["Norb", "And the other eight are all shiny down ONE side. Somebody stopped, halfway along."]]}],
		"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Go and tell her. Go gently. She's in the front room.", "talk": [["Mrs. Hendershot", "Well? Which of them was it?"], ["Norb", "They all broke him, Ida. Years ago. They all glued him, and they all hoped you'd never look."], ["Mrs. Hendershot", "And this morning?"], ["Norb", "..."]],
		"q": ["It was the WIND", "He JUMPED", "You were DUSTING him"], "right": 2,
		"wrong": ["That's what you told me in 1991, dear.", "He had everything to live for, Norbert. He had a view of the bus stop.", ""],
		"after": [["Mrs. Hendershot", "I only turned him around to do the back. And then the telephone rang."], ["Norb", "He can't STAND that way around, Ida. He's more glue than gnome. You went in, and over he went."], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "I've told this whole street to watch those gnomes since 1961. And it was me."],
			["Norb", "So why'd you call those five? How'd you know they'd ever TOUCHED him?"], ["Mrs. Hendershot", "Look under his boot."], ["Norb", "It's pencil. \"Dale, 2009. Wanda, 2003. Kiran, last Easter.\" You knew? You never said?"], ["Mrs. Hendershot", "They'd gone to such trouble with the glue."],
			["Norb", "There's one more. Right at the top. \"Norbert, age six.\""], ["Mrs. Hendershot", "You looked me in the eye, and you said it was the wind."], ["Norb", "...What did I use?"], ["Mrs. Hendershot", "Bubble gum, dear. It's the only part of him that's never come off."],
			["Norb", "Gum isn't glue. That's why I only counted five."]],
		"truth": "Everybody on this street's broken Klaus, and everybody's fixed him. He's mostly glue by now. He's the strongest gnome in Ohio.",
		"end": "He's back on the lawn. There's a new line under his boot, in pencil. \"Ida. Dusting.\" She's left some room underneath.",
		"post": ["GNOME FOUND IN PIECES", "Five confess, all to the wrong day", "A garden gnome on Maple Street is recovering after what police call \"nine years of guilt\". The Sheriff has asked anybody else who broke him to form a line. There's a line."]},
]

const FACTS := ["Garden gnomes were banned from the fanciest flower show in the world for a hundred years. ALL of them. For something one of them did."]

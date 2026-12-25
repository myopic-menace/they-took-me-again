class_name Reserved
extends RefCounted
## SPOILERS. There's a booth at the diner that's been kept for somebody since 1987. Everybody's met him, and no two of them have met the same man.

const MAN := "Mr. Pottle"
const LOOKS := {MAN: {"skin": "f0d4bc", "hair": "c8602a", "hair_style": "bald", "beard": "full", "top": "7a8a9a", "legs": "4a4a52", "tall": 1.12}}
const NAMES := {MAN: "ff9a5a"}

const CASES := [
	{"id": "reserved", "from": 2, "sticker": "question", "tell": 3, "title": "Reserved", "lead": "There's a booth at the diner with a little sign on it. \"RESERVED.\" It's been reserved since 1987. That's not a booking. That's an alibi.",
		"stops": [
			{"at": "@Wanda", "place": "pudding", "hint": "It's Wanda's sign. She dusts it. She's at the counter, at the Greasy Comet.", "got": "It's for a Mr. Pottle. He called in 1987. There was quacking. I told her I knew him. I don't know him.",
				"talk": [["Norb", "Thirty one years, Wanda. Who's the booth for?"], ["Wanda", "Mr. Pottle, hon. Table for one. He called up in 1987, and he said he was on his way."], ["Norb", "And?"], ["Wanda", "And he's on his way."], ["Wanda", "Lovely manners. There was a lot of quacking on the line. But you know Mr. Pottle. Everybody knows Mr. Pottle."],
					["Norb", "...Oh, SURE. Pottle. Good old POTTLE."], ["Wanda", "Isn't he a dear?"], ["Norb", "I don't know why I said that. It just came out."]]},
			{"at": "@Dot", "place": "pudding", "hint": "I need somebody who's SEEN him. Dot's seen everybody. She's at the Gulp 'n' Go, on Gravy Boulevard.", "got": "Dot says he's got a long face, and one eyebrow. It's over both eyes.",
				"talk": [["Norb", "Do you know a Mr. Pottle?"], ["Dot", "...Pottle? Sure. Who doesn't know Pottle?"], ["Norb", "What's he look like?"], ["Dot", "Long face. Real long. One eyebrow."], ["Norb", "Over which eye?"], ["Dot", "Both."], ["Dot", "Why? Is somebody saying I don't know him?"]]},
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot writes down everybody. She's written down a leaf. She'll have pages on him.", "got": "She's never written him down. Not once. She says it's a round face, and a red beard, ironed flat.",
				"talk": [["Norb", "Mr. Pottle. What have you got on him?"], ["Mrs. Hendershot", "I don't have him written down, dear."], ["Norb", "You wrote down a leaf. In 2006. You gave it a number."], ["Mrs. Hendershot", "Yes. Well. I know him so well, I've never needed to."], ["Mrs. Hendershot", "A round face. As round as a plate. And a red beard, very long, and very straight. It looked ironed."],
					["Norb", "Dot says it's a LONG face."], ["Mrs. Hendershot", "Does she? She can't have been looking."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "I've got two witnesses, and two different FACES. I need a police sketch. The Sheriff's got the pencils.", "got": "I've drawn him, from four witnesses. NOBODY has ever looked like this.",
				"talk": [["Norb", "I need a police sketch, Dale. It's Pottle."], ["Sheriff Buckley", "Pottle! Great guy. We go way back."], ["Norb", "When did you meet him?"], ["Sheriff Buckley", "Way back."], ["Sheriff Buckley", "You draw, son. My horses come out as dogs. He's got these eyes. He looks right at you, and he looks right at the pie."], ["Norb", "At the same time?"], ["Sheriff Buckley", "It's a gift."]],
				"mini": "turns:reserved", "then": [["Sheriff Buckley", "That's him! That's Pottle!"], ["Norb", "That's not a man, Dale. That's a ransom note."], ["Sheriff Buckley", "...He's had a hard life, son."]]}],
		"at": "@Wanda", "place": "pudding", "hint": "Four witnesses, and one face that can't exist. Take the sketch back to Wanda. Think about what I said when she asked if I KNEW him.", "talk": [["Norb", "I've got a sketch of him, Wanda. It took four of us."], ["Wanda", "...Oh. Oh, my."], ["Norb", "Somebody in this town hasn't been telling me the truth."]],
		"q": ["He's a master of DISGUISE", "There's FOUR of him", "NOBODY's met him. We all fibbed"], "right": 2,
		"wrong": ["On the phone, hon? Who'd he be doing it for?", "And not one of them's stopped by to eat?", ""],
		"after": [["Wanda", "..."], ["Wanda", "Everybody said he was lovely. I thought it was only me who'd never met him."], ["Wanda", "HEY! Who in here's ever actually met Mr. Pottle?"], ["Norb", "It's gone very quiet. Somebody's put down a fork."], ["Wanda", "Thirty one years, I've been dusting that booth."],
			["Norb", "I did it too. It took me two seconds. You said \"you know Mr. Pottle\", and I'd have told you his birthday."], ["Wanda", "So there's no such man."], ["Norb", "There's a wrong number, and there's some ducks."], ["Wanda", "Well. I guess I can take the sign down."], ["Norb", "...Wanda. That was the door."]],
		"encore": {"mini": "turns:pottle", "then": [["Mr. Pottle", "Pottle. Table for one. I'm so sorry I'm late. There was traffic."], ["Wanda", "...Right this way, hon. We kept it for you."], ["Mr. Pottle", "And you'll be Norbert. We've met."], ["Norb", "HAVE we?"], ["Mr. Pottle", "Everybody's met me."]]},
		"truth": "Nobody'd ever met him. The whole town made him up, to be polite, one bit each. Then he came in, and they'd all gotten it right. I've got no theory. I've written \"HUH\".",
		"end": "He had the pie. The duck had toast. He's booked the same booth for 2049, and this time EVERYBODY wrote it down.",
		"post": ["MAN KEEPS RESERVATION", "\"Traffic,\" he says, after thirty one years", "A Mr. Pottle, whom everybody knows, has had the pie at the Greasy Comet. Diners say he and his duck were exactly as they remembered. Asked when they'd last seen him, several of them had to leave."]},
]

const FACTS := [["@Sheriff Buckley", "Four people can see the same man, and tell you about four different men. That's not lying. That's eyes. That's why I only trust brims. A brim's a number."]]

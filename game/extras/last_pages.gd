class_name LastPages
extends RefCounted
## SPOILERS. Every whodunit in the library stops one page early. Nobody's reported it, and that's the first clue.

const CASES := [
	{"id": "pages", "from": 2, "sticker": "print", "tell": 3, "title": "It Just Stops", "lead": "Wanda was up till two in the morning with a murder mystery. The last page is gone. She doesn't know who did it. NOBODY does.",
		"stops": [
			{"at": "@Wanda", "place": "pudding", "hint": "Wanda's at the diner. She's burned a waffle. She never burns a waffle.", "got": "Wanda's library book stops one page before the end.",
				"talk": [["Wanda", "Norb, hon. You do mysteries. Who killed Lord Pemberton?"], ["Norb", "When?"], ["Wanda", "It's a book. \"The Butler Wept\". He gets them all in one room. He says, \"The murderer is in this room, and it is\". And then it's the back cover."], ["Norb", "...Was it the back cover?"],
					["Wanda", "I thought about that. I had to go over there and ask Ms. Quill how it ends. She was so nice about it. She said, \"Well, who do YOU think?\" I was in there an hour, and I still don't know."], ["Norb", "An hour? The most I've ever gotten is a due date."]]},
			{"at": "libshelf2", "place": "pudding", "hint": "The whodunits are at the library, on the shelf with the UFOs. Check the REST of them.", "got": "Forty one whodunits. No last pages. The cuts are perfectly straight.",
				"talk": [["Norb", "Forty one whodunits. I've looked at the back of every one, and not one of them's got an end."], ["Norb", "And it's only the whodunits. There's a book here about drainpipes, and you find out everything."], ["Norb", "They're cut dead straight, right along the spine. No crumbs. It's the tidiest crime I've ever seen."],
					["Norb", "There's a notice on the shelf. \"SOMEBODY HAS FOLDED A CORNER IN 'KNOW YOUR GUTTERS'. PAGE 40. I WILL FIND YOU.\""], ["Norb", "There's nothing about the whodunits. She can't have noticed. I'll have to break it to her gently."]]},
			{"at": "@Ms. Quill", "place": "pudding", "hint": "Ms. Quill's at the front desk. Tell her about the books. Bring a chair.", "got": "Ms. Quill gave me a list of suspects. She'd already typed it.",
				"talk": [["Norb", "You'd better sit down. Somebody's been cutting up your books."], ["Ms. Quill", "Which ones?"], ["Norb", "All the whodunits. The last page."], ["Ms. Quill", "Oh, dear."], ["Norb", "You're taking it very well."], ["Ms. Quill", "I'm a professional, Mr. Plunkett. I expect you'd like a list of suspects."], ["Norb", "I'd like that more than anything in the world."], ["Ms. Quill", "These six had one out this month. I've typed it up for you."]],
				"mini": "turns:pages", "then": [["Norb", "It's Dale. I should have known. He's the only man in town who brings his own cushion."], ["Ms. Quill", "Goodness. Do let me know how it comes out."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff's the only one left on the list. He's on Maple Street. He's got a book with him.", "got": "Dale's read fourteen. He thought that was how they end.",
				"talk": [["Sheriff Buckley", "I've read fourteen of them, son. I like how they end."], ["Norb", "How do they end?"], ["Sheriff Buckley", "They don't. He gets everybody in one room, he clears his throat, and that's it. It's very true to life."], ["Norb", "Dale. There's a PAGE missing."], ["Sheriff Buckley", "...There's more?"], ["Norb", "There's always one more. He says who did it."], ["Sheriff Buckley", "He knows?"],
					["Sheriff Buckley", "I did ask Ms. Quill if that was all there was. She said, \"What do you think, Dale?\" We were there till they turned the heat off. I've been back thirteen times."], ["Norb", "It isn't him. You can't fake a face like that. And that's everybody on the list."]]}],
		"at": "@Ms. Quill", "place": "pudding", "hint": "Six suspects, and it wasn't any of them. Go back to the library, and think about who wrote the list.", "talk": [["Ms. Quill", "Well, Mr. Plunkett? How does it end?"], ["Norb", "I've been through your whole list, and nobody on it did it."], ["Ms. Quill", "What a shame. It was such a good list."], ["Norb", "There's one person who wasn't ON it..."]],
		"q": ["The PRINTER. It eats paper", "Somebody who hates endings", "YOU. So they'd come and ask"], "right": 2,
		"wrong": ["It has an alibi. It's been jammed since August.", "Then they'd have stopped after one, surely. You'd never know how it came out.", ""],
		"after": [["Ms. Quill", "..."], ["Ms. Quill", "Do you know what people say to me all day?"], ["Norb", "Nothing. You SHUSH them."], ["Ms. Quill", "That was one summer. It stuck."], ["Ms. Quill", "They say, \"The printer's jammed.\" Then in April, a page fell out of \"The Butler Wept\". All by itself. And five people came up to my desk, and asked me how it ends."],
			["Ms. Quill", "Gus thought it was the horse. He had reasons."], ["Norb", "So you got the scissors."], ["Ms. Quill", "I got the good scissors."], ["Norb", "You threatened somebody over a folded CORNER!"], ["Ms. Quill", "That was vandalism. This was conversation."],
			["Norb", "You could've put up a sign."], ["Ms. Quill", "I did. \"ASK ME ABOUT BOOKS.\" In 2011. One man asked me where the bathroom was."], ["Norb", "...That was me."], ["Ms. Quill", "I know it was. Second door on the left."], ["Norb", "Have you still got the pages?"], ["Ms. Quill", "In a folder, in order. I'm not an animal."]],
		"encore": {"mini": "turns:pagesback", "then": [["Norb", "Which one's the best one? Out of all of them?"], ["Ms. Quill", "..."], ["Ms. Quill", "You'd better sit down, Mr. Plunkett."]]},
		"truth": "I've been in that library every week since I was ten. I've asked her about the printer, the bathroom, and the mayor's home address. I never once asked her about a book.",
		"end": "The pages are back in. There's a note on every one of them now, in very small pencil. \"Come and tell me if you guessed.\" There was a LINE today.",
		"post": ["LIBRARY FINDS 41 ENDINGS", "\"It was the nephew,\" says shaken Sheriff", "Every whodunit at the library has its last page again. Sheriff Buckley has started over from the first one. He says he had no idea they could be SOLVED, and he'd like to try the thing with the room."]},
]

const FACTS := ["The first detective story ever was from 1841, and an orangutan did it. I guessed the orangutan. I was in the ROOM with that book."]

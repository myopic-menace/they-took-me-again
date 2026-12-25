class_name NeighborsRound
extends RefCounted
## Three more stories for neighbors.gd, told from one neighbor to the next, as in neighbors_across.gd. These go around in a circle:
## a poster, a dish and a whisper, and each one ends up back where it came from.

const FACTS := ["A photocopier can't copy anything it hasn't SEEN. So it's a witness.", "The first potluck was just a lot of people who couldn't agree on a MENU.",
	"A yawn goes around a room. So does a whisper. Nobody's ever caught the first person DOING it.",
	["@Kiran", "Watch ads always say ten past ten, Kiran. So the watch looks like it's SMILING. Nobody's that happy at ten past ten."]]

const TALES := {
	"poster": {"title": "Have You Seen This?", "slow": [6], "after": "after", "end": "There's one still up, by the diner. Nine people have written \"YES\" on it.", "parts": [
		["Sheriff Buckley", [["Sheriff Buckley", "Somebody put forty of these up in the night. It wasn't me."], ["Norb", "\"HAVE YOU SEEN THIS?\" And there's a picture. WHO is it?"], ["Sheriff Buckley", "I was hoping you'd know him. You don't forget a nose like that."], ["Norb", "That's a CHIN."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "Turn it around. No. Go back."]],
			["\"What's he WANTED for?\"", "\"Is there a REWARD?\"", "\"He looks like he KNOWS.\""], [
				[["Sheriff Buckley", "Doesn't say. That's how you know it's bad."]],
				[["Sheriff Buckley", "Doesn't say. I'd go as high as nine dollars, to know what I'm looking at."]],
				[["Sheriff Buckley", "He's looking right at me, son. I've had to turn mine to the wall."]]]],
		["Dot", [["Norb", "Have you seen this MAN?"], ["Dot", "That's my ex husband."], ["Norb", "You were MARRIED?"], ["Dot", "Till he saw the bill."], ["Norb", "What did he DO?"], ["Dot", "Nothing. For six years. That's him doing it."], ["Norb", "So he's got a chin, he's on the run, and he's behind on his PAYMENTS."]]],
		["Wanda", [["Wanda", "Oh, that's my sister's boy. I'd know those ears anywhere."], ["Norb", "Dot says it's her HUSBAND. And those aren't ears. That's a COLLAR."], ["Wanda", "He was always a scruffy child."], ["Norb", "Two names. Two families. And neither of them's met the OTHER one. He's leading a double LIFE, Wanda."], ["Wanda", "He's in dental school, sugar."]]],
		["Regular Steve", [["Regular Steve", "NORBERT. IT IS A PICTURE OF A MAN. AND IT ASKS ME IF I HAVE SEEN HIM."], ["Regular Steve", "I LOOKED AT THE PICTURE. SO NOW I HAVE. I WROTE \"YES\"."], ["Norb", "That's not what it... How many did you FILL IN?"], ["Regular Steve", "ALL OF THEM. I DID NOT WANT HIM TO THINK NOBODY HAD."]]],
		["Mrs. Hendershot", [["Norb", "Somebody put forty posters up on this street, and you were at your WINDOW."], ["Mrs. Hendershot", "\"5:50 AM. Young man, stapler, eyes shut. Said 'my bad' to a pole.\""], ["Norb", "His EYES were shut?"], ["Mrs. Hendershot", "He did the whole street like that. He stapled one to Gerald."], ["Norb", "There's only one man in this town who'd apologize to a POLE."]]],
		["Kiran", [["Norb", "Who IS he, Kiran?"], ["Kiran", "Oh, man. That's not a he. That's the copier. It's been doing that since Monday. So I put a note on it, for my manager. \"Have you seen this?\""], ["Norb", "And the FORTY?"], ["Kiran", "He left me a note to make forty copies for the big sale, and put them up. So I did. I'd been up all night, man."], ["Norb", "You copied the NOTE."], ["Kiran", "..."], ["Kiran", "So nobody knows there's a sale."]],
			["\"Then who's the MAN?\"", "\"Dot was MARRIED to it.\"", "\"Take them all DOWN.\""], [
				[["Kiran", "It's a smudge, man."], ["Norb", "It's a smudge with a CHIN."], ["Kiran", "...Whoa. It is, though."]],
				[["Kiran", "To a smudge?"], ["Norb", "For six YEARS."], ["Kiran", "That's rough. He looks like a good listener."]],
				[["Kiran", "I tried. Everybody says I can't have theirs. Dot's got hers behind the register. She yells at it."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "Well? Who is he?"], ["Norb", "It's a smudge. The copier's DIRTY."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "I've had nineteen calls. He's been seen in Dayton. He bought a boat."], ["Norb", "He's a SMUDGE, Sheriff."], ["Sheriff Buckley", "Then he's a smudge with a boat, son. I'm leaving it open."]]],
	]},
	"dish": {"title": "The Dish", "slow": [5], "after": "after", "end": "There's a sign up, outside the library. You can borrow a pan. You can't EVER give it back.", "parts": [
		["Wanda", [["Wanda", "Do me a favor, sugar? Tell Ida I've still got her dish. She sent it over with a coffee cake in it, and I can't send it back empty."], ["Norb", "What are you putting IN it?"], ["Wanda", "Macaroni."], ["Norb", "Then SHE can't send it back empty."], ["Wanda", "That's how it works, hon."], ["Norb", "How long's this been going ON?"], ["Wanda", "I was thinner."]]],
		["Mrs. Hendershot", [["Mrs. Hendershot", "My dish? I haven't got a dish out, dear. That's Barb's."], ["Norb", "It's got \"IDA\" on the bottom. On TAPE."], ["Mrs. Hendershot", "I put that on so she'd know who had it. Pull it off, and see."], [null, "rustle"], ["Norb", "\"BARB.\" ...There's tape under the TAPE."], ["Mrs. Hendershot", "Well, she'd have wanted people to know who had it."]]],
		["Mom", [["Norb", "Mother. There's a dish going around this town with your NAME in it."], ["Mom", "The big one, with the chip? That's not mine, sweetie. It came with a tuna bake in it, the week you were born. I thought it was Dot's."], ["Norb", "That's thirty four YEARS."], ["Mom", "I've tried, hon. Every time I get it washed, somebody has a baby."], ["Norb", "It's been inside every house in Pudding Falls. It SAT in the middle of the table. It's heard EVERYTHING. That's the best placed agent in OHIO."], ["Mom", "It's microwave safe, too."]]],
		["Dot", [["Dot", "Nope. Not mine. I had it for one winter. I rented it out."], ["Norb", "Then whose IS it?"], ["Dot", "Couldn't say. There's a stamp on the bottom, under all that tape. I never read it."], ["Norb", "WHY not?"], ["Dot", "Because then I'd have known whose it was, hon. And I'd have had to give it back."], ["Norb", "...That's how it's DONE. That's how EVERYTHING'S done. Nobody's guilty. They just didn't turn it OVER."]]],
		["Ms. Quill", [["Norb", "Turn it OVER, Ms. Quill."], ["Ms. Quill", "Fourteen layers of tape. Is that a carbon date?"], [null, "rustle"], ["Ms. Quill", "..."], ["Ms. Quill", "\"PROPERTY OF THE PUDDING FALLS PUBLIC LIBRARY.\""], ["Norb", "It's YOURS?"], ["Ms. Quill", "We used to lend pans. Two weeks. It was a very popular shelf. We never could work out why it was empty."], ["Norb", "When's it DUE?"], ["Ms. Quill", "March the ninth. 1979."]],
			["\"How much is the FINE?\"", "\"Put it on MY card.\"", "\"You could say you never SAW it.\""], [
				[["Ms. Quill", "Ten cents a day. One thousand, four hundred and thirty dollars. Between fourteen people."], ["Norb", "They'll never PAY that."], ["Ms. Quill", "I shall write to them, Mr. Plunkett. Firmly."]],
				[["Ms. Quill", "There's a hold on your card. There has been since you were nine."], ["Norb", "That book was already WET."], ["Ms. Quill", "I shall write to the other fourteen, Mr. Plunkett. Firmly."]],
				[["Ms. Quill", "Everybody in this town has said that about it for thirty nine years. That's how it got to be thirty nine years."], ["Ms. Quill", "I shall write to them, Mr. Plunkett. Firmly."]]]],
		["Ms. Quill", [["Ms. Quill", "They all came, Mr. Plunkett. All fourteen, on the same evening. They were mortified."], ["Norb", "Did they bring the MONEY?"], ["Ms. Quill", "They brought supper."], ["Norb", "What IN?"], ["Ms. Quill", "..."], ["Ms. Quill", "Fourteen dishes. They've all gone home, and I've washed them, and there's not a name on one of them."], ["Norb", "You can't send them back EMPTY."], ["Ms. Quill", "No, Mr. Plunkett. I'm aware of that. I don't cook."]],
			["\"I'll ask my MOTHER.\"", "\"Lend them OUT.\"", "\"RUN.\""], [
				[["Ms. Quill", "She's already offered. She'd like to know if you've got a clean dish."]],
				[["Ms. Quill", "...Two weeks. Ten cents a day."], ["Norb", "They'll never come BACK."], ["Ms. Quill", "They will if I put a pie in the first one."]],
				[["Ms. Quill", "Where would I go? They know where I live. They've brought me a casserole."]]]],
	]},
	"time": {"title": "Why Is Everybody Whispering?", "slow": [6], "after": "after", "end": "There's a sign outside the library. \"THIS IS MY VOICE.\"", "parts": [
		["Mom", [["Mom", "(Good morning, sweetie.)"], ["Norb", "(Why are we WHISPERING?)"], ["Mom", "(I don't know, hon. Ida was doing it.)"], ["Norb", "(Who's LISTENING?)"], ["Mom", "(I didn't like to ask. She seemed very sure.)"]]],
		["Mrs. Hendershot", [["Norb", "(What do you KNOW?)"], ["Mrs. Hendershot", "(Nothing, dear.)"], ["Norb", "(Then why are you whispering?)"], ["Mrs. Hendershot", "(\"8:05. Sheriff at gate. Whispers 'good morning.'\" When a man with a badge whispers at you, you don't shout back.)"], ["Norb", "(Did he look WORRIED?)"], ["Mrs. Hendershot", "(He looked like he was carrying a cake.)"]],
			["\"(It's a RAID.)\"", "\"(Somebody's ASLEEP.)\"", "\"(I've been ready for this for YEARS.)\""], [
				[["Mrs. Hendershot", "(On whom, dear? I've got a load in.)"]],
				[["Mrs. Hendershot", "(All day? In the whole town? Well, I hope they feel better.)"]],
				[["Mrs. Hendershot", "(I can tell. You're the only one who's any good at it.)"]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "(Mornin', son.)"], ["Norb", "(Dale. What's the SITUATION?)"], ["Sheriff Buckley", "(I was hoping you'd know. I stopped for gas, and Dot was whispering. I figured somebody was behind the counter with her.)"], ["Norb", "(Was there?)"], ["Sheriff Buckley", "(I looked. It was only the hot dogs. So I whispered at them, too, to be safe.)"]]],
		["Dot", [["Norb", "(Dot. Blink twice if you're being ROBBED.)"], ["Dot", "(I've got a dollar ten in there. Be my guest.)"], ["Norb", "(So why are you WHISPERING?)"], ["Dot", "(Had a customer, first thing. She whispered. I whispered. It's good service.)"], ["Norb", "(WHO was it?)"], ["Dot", "(Ten dollars, regular, exact change. Told me my restroom sign has a comma in it.)"]]],
		["Ms. Quill", [["Norb", "(It started with YOU.)"], ["Ms. Quill", "What did, Mr. Plunkett?"], ["Norb", "(You bought gas. You WHISPERED at Dot. She whispered at the Sheriff. He whispered at Ida, and she whispered at my MOTHER.)"], ["Norb", "(The whole town's been whispering since eight o'clock. WHAT DO YOU KNOW?)"], ["Ms. Quill", "..."], ["Ms. Quill", "Mr. Plunkett."], ["Ms. Quill", "This is my voice."]],
			["\"(...ALWAYS?)\"", "\"(So nobody's LISTENING.)\"", "\"(How do you order at a DRIVE-THRU?)\""], [
				[["Ms. Quill", "I was a cheerleader for one afternoon. They thought it was a gas leak."]],
				[["Ms. Quill", "In twenty four years, Mr. Plunkett, not one person. It's in the job description."]],
				[["Ms. Quill", "I hold up a card."], ["Norb", "(What does it SAY?)"], ["Ms. Quill", "\"Shh. One small fries.\""]]]],
		["Mr. Fenn", [["Mr. Fenn", "GOOD MORNING!"], [null, "shake"], ["Norb", "..."], ["Norb", "(They'll HEAR you!)"], ["Mr. Fenn", "THEY'VE BEEN COMING IN ALL DAY WITH SORE THROATS! NOT ONE OF THEM CAN SPEAK UP! I'VE SOLD FORTY BOXES OF LOZENGES!"], ["Norb", "(It's not their throats. They're being POLITE.)"], ["Mr. Fenn", "WELL, IT'S GOING AROUND!"], ["Norb", "..."], ["Norb", "I think you just CURED it. I heard a car horn. I heard Dot tell somebody \"no\"."], ["Mr. Fenn", "(Oh, dear. I'd ordered more lozenges.)"]]],
		["Mom", [["Mom", "(Norbert.)"], ["Norb", "It's OVER, Mother. It was only Ms. Quill. That's how she TALKS."], ["Mom", "(I know, hon. Ida called.)"], ["Norb", "So why are you still WHISPERING?"], ["Mom", "(There's one piece of pie left.)"], ["Norb", "..."], ["Norb", "(Who KNOWS about this?)"]],
			["\"(Two FORKS.)\"", "\"(It's yours, Mother.)\"", "\"(Is it the PEACH?)\""], [
				[["Mom", "(They're already out, sweetie.)"]],
				[["Mom", "(It was, hon. That's why there's one piece.)"]],
				[["Mom", "(It's the peach.)"], ["Norb", "(SHUT THE DOOR.)"]]]],
	]},
}


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key != "pudding": return
	if over.call("poster"): add.call("nb_poster", "nb_poster", 22.4, 64.6, {}, "A poster", ["\"HAVE YOU SEEN THIS?\" Somebody's written \"YES\". So has everybody else. In nine different PENS.", "It's a smudge. I KNOW it's a smudge. ...He's got kind eyes."])
	if over.call("dish"): add.call("nb_pans", "sign", 59.8, 36.2, {"t": "PANS.\nTWO WEEKS.\nDO NOT BRING\nBACK EMPTY.", "w": 1.6, "h": 1.0, "y": 0.6, "px": 0.18, "c": "4a5a7a"}, "The pan shelf", ["\"DO NOT BRING BACK EMPTY.\" She's written it down. It's LAW now.", "Fourteen pans out. None of them back. She says it's a very popular shelf."])
	if over.call("time"): add.call("nb_voice", "sign", 71.9, 36.4, {"t": "THIS IS\nMY VOICE.\nMS. QUILL", "w": 1.4, "h": 0.9, "y": 0.5, "px": 0.2, "c": "4a5a7a"}, "Ms. Quill's sign", ["\"THIS IS MY VOICE.\" It's in very small LETTERS. Of course it is.", "I said good morning to her at a normal volume. She held on to the DESK."])


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "nb_poster": return false
	m.size = Vector3(0.7, 1.7, 0.14)
	m.box(Vector3(0, 0.85, 0), Vector3(0.1, 1.7, 0.1), Color("6e5234"), 1).box(Vector3(0, 1.22, 0.07), Vector3(0.66, 0.82, 0.03), Color("8a6a44"), 1).box(Vector3(0, 1.22, 0.09), Vector3(0.56, 0.72, 0.012), Color("f0ece0"))
	m.say(Vector3(0, 1.5, 0.1), Vector3.ZERO, "HAVE YOU\nSEEN THIS?", 0.075, Color("2a2a34"))
	m.ball(Vector3(0.0, 1.22, 0.095), Vector3(0.13, 0.15, 0.012), Color("55555e"), 12).ball(Vector3(0.05, 1.12, 0.096), Vector3(0.1, 0.07, 0.012), Color("3e3e48"), 12).ball(Vector3(-0.09, 1.29, 0.096), Vector3(0.06, 0.05, 0.012), Color("6a6a74"), 12)
	for i in 5: m.say(Vector3(-0.2 + (i % 3) * 0.19, 0.99 - (i / 3) * 0.07, 0.1), Vector3(0, 0, (i * 7) % 16 - 8), "YES", 0.055, [Color("2a4a9a"), Color("a02a2a"), Color("2a2a34"), Color("2a7a4a"), Color("7a3a8a")][i], "hand")
	return true

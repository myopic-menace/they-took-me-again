class_name NeighborsRound
extends RefCounted
## Three more stories for neighbors.gd, told from one neighbor to the next, as in neighbors_across.gd. These go around in a circle:
## a poster, a dish and the time of day, and each one ends up back where it came from.

const FACTS := ["A photocopier can't copy anything it hasn't SEEN. So it's a witness.", "The first potluck was just a lot of people who couldn't agree on a MENU.",
	"Railroads made up time zones. Before that, every town had its own noon. We had TWO.",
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
		["Mom", [["Norb", "Mother. There's a dish going around this town with your NAME in it."], ["Mom", "The big one, with the chip? That's not mine, sweetie. It came with a tuna bake in it, the week you were born. I thought it was Dot's."], ["Norb", "That's thirty four YEARS."], ["Mom", "I've tried, hon. Every time I get it washed, somebody has a baby."], ["Norb", "It's been inside every house in Pudding Falls. It's sat in the middle of the TABLE. It's heard EVERYTHING. That's the best placed agent in OHIO."], ["Mom", "It's microwave safe, too."]]],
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
	"time": {"title": "At The Tone", "slow": [5, 6], "after": "after", "end": "At the tone, it's past my bedtime. She SAID so.", "parts": [
		["Kiran", [["Kiran", "Hey, do you ever call the Time Lady?"], ["Norb", "It's a RECORDING, Kiran."], ["Kiran", "I know, man. I called her last night, and I sneezed."], ["Norb", "And?"], ["Kiran", "She said, \"Bless you. At the tone, the time will be ten after two.\""], ["Norb", "..."], ["Kiran", "It's a really good recording."]]],
		["Dot", [["Dot", "The Time Lady? I call her Sundays. You don't have to say anything. It's restful."], ["Norb", "And what does SHE say?"], ["Dot", "The time. And then last week it was, \"You sound tired, hon.\""], ["Norb", "You hadn't SAID anything!"], ["Dot", "That's what I thought. I thought, wow. They've really worked on that thing. Ask Ansel, at the clock store. He writes to it."]]],
		["Ansel", [["Ansel", "Sorry, sorry. The Time Lady? She was four seconds slow, in the spring. I wrote to the phone company."], ["Norb", "And what did they DO?"], ["Ansel", "The next day she said, \"At the tone, the time will be noon. And tell Ansel I had a sandwich in my mouth.\""], ["Norb", "And you STILL think it's a machine?"], ["Ansel", "I thought, that's a very honest machine. Most of mine won't admit to it."], ["Norb", "Where do they KEEP her?"], ["Ansel", "The police station, son. In the closet, with the mops. I offered to go over and oil it."]],
			["\"It can HEAR us.\"", "\"It's a PARROT.\"", "\"It's LEARNING.\""], [
				[["Ansel", "Oh, dear. Then I'm sorry about the letter. I used the word \"lazy\"."]],
				[["Ansel", "I had a parrot. He'd have been late. He used to say, \"Sorry, sorry, I'm here.\""]],
				[["Ansel", "Good for her. I've got a cuckoo that's been out twice."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "The time machine? The county put it in back in '88."], ["Norb", "The WHAT?"], ["Sheriff Buckley", "It tells the time, son. It's in the closet, down the hall. I don't go in there. The first week, it made a terrible noise, and then it stopped, and Bernice said to leave it be."], ["Norb", "Who's BERNICE?"], ["Sheriff Buckley", "My dispatcher. Thirty years. She's never taken a day. Come to think of it, I couldn't tell you where she sits."], ["Norb", "..."], ["Norb", "Dale. Does the machine ever take a BREAK?"], ["Sheriff Buckley", "Around noon. It says, \"At the tone, I'll be back.\""]]],
		["Kiran", [["Kiran", "You want to call her? Go ahead, man. It's my break."], [null, "ring"], ["The Time Lady", "At the tone, the time will be..."], ["Norb", "BERNICE."], ["The Time Lady", "..."], ["The Time Lady", "Beep."], ["Norb", "I know it's YOU. You're in with the MOPS."], ["The Time Lady", "Who is this?"], ["Norb", "It's NORB. I'm a..."], ["The Time Lady", "Maple Street. Hat. Muttering."], ["Norb", "...Yes."],
			["The Time Lady", "The machine broke the first week, hon. I said I'd fill in till the man came."], ["Norb", "And when's he COMING?"], ["The Time Lady", "He came in 1990. He listened to me for a minute. He said, \"Sounds fine to me.\" So I went back in."]],
			["\"I won't tell a SOUL.\"", "\"You should get a RAISE.\"", "\"How do you do the BEEP?\""], [
				[["The Time Lady", "At the tone, I'll be very grateful. Beep."], ["Kiran", "What time is it?"], ["Norb", "...She says bless you."]],
				[["The Time Lady", "The machine got one, hon. It's got a better pension than I do."], ["Kiran", "What time is it?"], ["Norb", "...It's later than I THOUGHT."]],
				[["The Time Lady", "Beep."], ["Norb", "That's REALLY good."], ["The Time Lady", "It's all in the lips."], ["Kiran", "What time is it?"], ["Norb", "...I forgot to LISTEN."]]]],
		["Sheriff Buckley", [["Sheriff Buckley", "The county's sending a man, son. He's going to take out the time machine. They say everybody's got a phone that does it now."], ["Norb", "He CAN'T! It isn't a... She's not..."], ["Sheriff Buckley", "..."], ["Sheriff Buckley", "You called her, then."], ["Norb", "You KNOW?"], ["Sheriff Buckley", "Thirty years, son. The machine's never had a cold on a week when Bernice didn't."], ["Norb", "You call her every MORNING! She's twelve feet AWAY!"], ["Sheriff Buckley", "She told me once I sounded tired. She'd never say that across a desk."]],
			["\"Tell him it's EVIDENCE.\"", "\"Tell HER you know.\"", "\"Let him call the number.\""], [
				[["Sheriff Buckley", "Evidence of what?"], ["Norb", "Of what TIME it was."], ["Sheriff Buckley", "...I'd let that in."]],
				[["Sheriff Buckley", "And then she'd have to come out of the closet and sit at a desk like anybody. No, son. She's got a chair in there. I put it in during her lunch, so she wouldn't see."]],
				[["Sheriff Buckley", "What good would that do?"], ["Norb", "It's what worked in 1990."]]]],
		["Kiran", [["Kiran", "Dude. The county guy came for the Time Lady. He called her up first, to check it was the right machine."], ["Norb", "And?"], ["Kiran", "He was on there for forty minutes. The Sheriff brought him a chair."], ["Norb", "What did he SAY?"], ["Kiran", "He hung up, and he wiped his glasses, and he said it sounds fine to him."], ["Kiran", "And he asked if it's busy on Sundays."]]],
	]},
}


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key != "pudding": return
	if over.call("poster"): add.call("nb_poster", "nb_poster", 22.4, 64.6, {}, "A poster", ["\"HAVE YOU SEEN THIS?\" Somebody's written \"YES\". So has everybody else. In nine different PENS.", "It's a smudge. I KNOW it's a smudge. ...He's got kind eyes."])
	if over.call("dish"): add.call("nb_pans", "sign", 59.8, 36.2, {"t": "PANS.\nTWO WEEKS.\nDO NOT BRING\nBACK EMPTY.", "w": 1.6, "h": 1.0, "y": 0.6, "px": 0.18, "c": "4a5a7a"}, "The pan shelf", ["\"DO NOT BRING BACK EMPTY.\" She's written it down. It's LAW now.", "Fourteen pans out. None of them back. She says it's a very popular shelf."])
	if over.call("time"): add.call("nb_tone", "sign", 52.8, 36.2, {"t": "NEED THE TIME?\nCALL HER.\nSHE'S UP.", "w": 1.5, "h": 0.9, "y": 0.5, "px": 0.19, "c": "3a5a7a"}, "A sign about the time", ["\"NEED THE TIME? CALL HER. SHE'S UP.\" It's in the Sheriff's handwriting. He's underlined \"HER\".", "I called. She said, \"At the tone, you'll be standing in front of my SIGN.\""])


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "nb_poster": return false
	m.size = Vector3(0.7, 1.7, 0.14)
	m.box(Vector3(0, 0.85, 0), Vector3(0.1, 1.7, 0.1), Color("6e5234"), 1).box(Vector3(0, 1.22, 0.07), Vector3(0.66, 0.82, 0.03), Color("8a6a44"), 1).box(Vector3(0, 1.22, 0.09), Vector3(0.56, 0.72, 0.012), Color("f0ece0"))
	m.say(Vector3(0, 1.5, 0.1), Vector3.ZERO, "HAVE YOU\nSEEN THIS?", 0.075, Color("2a2a34"))
	m.ball(Vector3(0.0, 1.22, 0.095), Vector3(0.13, 0.15, 0.012), Color("55555e"), 12).ball(Vector3(0.05, 1.12, 0.096), Vector3(0.1, 0.07, 0.012), Color("3e3e48"), 12).ball(Vector3(-0.09, 1.29, 0.096), Vector3(0.06, 0.05, 0.012), Color("6a6a74"), 12)
	for i in 5: m.say(Vector3(-0.2 + (i % 3) * 0.19, 0.99 - (i / 3) * 0.07, 0.1), Vector3(0, 0, (i * 7) % 16 - 8), "YES", 0.055, [Color("2a4a9a"), Color("a02a2a"), Color("2a2a34"), Color("2a7a4a"), Color("7a3a8a")][i], "hand")
	return true

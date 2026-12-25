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
	"time": {"title": "What Time Is It?", "slow": [6], "after": "after", "end": "It's the right time now. I'm the only one who knows it was ever WRONG.", "parts": [
		["Kiran", [["Kiran", "Hey, man. You watch TV. Have you ever seen the start of something?"], ["Norb", "The START?"], ["Kiran", "I turn it on right at eight. And there's always already a dead guy. Every show. It's, like, nine minutes in."], ["Norb", "That's how they WRITE them now."], ["Kiran", "Even the news?"], ["Norb", "...What do you set your CLOCKS by, Kiran?"], ["Kiran", "Dot's sign. It comes on at six, on the dot. That's how I remember it."]]],
		["Dot", [["Norb", "How do you know when it's SIX?"], ["Dot", "I look across the street. She unlocks the library, I throw the switch. That woman's never been late in her life."], ["Norb", "Have you ever looked at a CLOCK?"], ["Dot", "What for? She's free."]]],
		["Ms. Quill", [["Norb", "Ms. Quill. How do you know when to OPEN?"], ["Ms. Quill", "The Sheriff walks by for his coffee, Mr. Plunkett. You could set your watch by him."], ["Norb", "DO you?"], ["Ms. Quill", "Yes."], ["Norb", "And who does HE set his by?"], ["Ms. Quill", "He's an officer of the law. I assumed they were issued one."]]],
		["Sheriff Buckley", [["Norb", "What time do you go for your COFFEE?"], ["Sheriff Buckley", "When I smell pie, son. First one's out at ten to six. Wanda's like a clock."], ["Norb", "You don't own a WATCH?"], ["Sheriff Buckley", "County gave me one, for twenty years' service. It stopped in the box. I took it as a sign."]]],
		["Wanda", [["Norb", "When does the first pie go IN?"], ["Wanda", "When your mother's kitchen light comes on, hon. I can see it from the back step. She's up at the same time every day of her life."], ["Norb", "..."], ["Norb", "Kiran goes by Dot. Dot goes by the library. The library goes by the Sheriff, and he goes by the PIE. And the pie goes by my MOTHER."], ["Wanda", "Well, somebody has to know what time it is, sugar."]]],
		["Mom", [["Norb", "Mother. How do you know when to get UP?"], ["Mom", "I hear you go to bed, sweetie."], ["Norb", "..."], ["Norb", "I go to bed when Kiran's sign goes ON."], ["Mom", "Well, there you are."], ["Norb", "No. No, that's a CIRCLE. There's nobody holding the END of it! This whole town's going by ME!"], ["Mom", "You did stay up late, one time. To see how that show finished. In 1998."], ["Norb", "...How late?"], ["Mom", "Oh, not long, hon. Nine minutes."]],
			["\"I'll go to bed EARLY.\"", "\"We can't tell ANYBODY.\"", "\"What if I stay up till NOON?\""], [
				[["Mom", "You? Early?"], ["Norb", "Nine minutes. One night. It's for the TOWN."], ["Mom", "I'll put your slippers out."]],
				[["Mom", "Nobody'd mind, sweetie."], ["Norb", "They'd have a MEETING. And they'd all be nine minutes late to it. ...I'll go to bed early. One night. Say NOTHING."]],
				[["Mom", "Then it's pie for supper, and the library's open in the dark."], ["Norb", "It's too much POWER for one man. ...I'll go to bed nine minutes early. Then I'm OUT."]]]],
		["Kiran", [["Kiran", "Dude. I saw a beginning."], ["Norb", "Did you?"], ["Kiran", "Last night. There's a SONG. And they tell you everybody's name, and there's this guy walking around, and he's fine."], ["Norb", "Who IS he?"], ["Kiran", "He's the dead guy, man."], ["Kiran", "..."], ["Kiran", "I kind of liked it better before I'd met him."]],
			["\"I could put it BACK.\"", "\"It was me. I went to BED.\"", "\"What time do you make it?\""], [
				[["Kiran", "Could you? Just for Thursdays."], ["Norb", "It doesn't come in THURSDAYS, Kiran."]],
				[["Kiran", "Cool, man. You look good. You look rested."], ["Norb", "I moved a whole TOWN."], ["Kiran", "Yeah, sleep's amazing."]],
				[["Kiran", "Uh. Dot's sign's on. So, six."], ["Norb", "...It's the RIGHT six."], ["Kiran", "There's another one?"]]]],
	]},
}


## What's left behind when they're over.
static func furnish(p: Place, add: Callable, over: Callable, _said: Callable) -> void:
	if p.key != "pudding": return
	if over.call("poster"): add.call("nb_poster", "nb_poster", 22.4, 64.6, {}, "A poster", ["\"HAVE YOU SEEN THIS?\" Somebody's written \"YES\". So has everybody else. In nine different PENS.", "It's a smudge. I KNOW it's a smudge. ...He's got kind eyes."])
	if over.call("dish"): add.call("nb_pans", "sign", 59.8, 36.2, {"t": "PANS.\nTWO WEEKS.\nDO NOT BRING\nBACK EMPTY.", "w": 1.6, "h": 1.0, "y": 0.6, "px": 0.18, "c": "4a5a7a"}, "The pan shelf", ["\"DO NOT BRING BACK EMPTY.\" She's written it down. It's LAW now.", "Fourteen pans out. None of them back. She says it's a very popular shelf."])


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "nb_poster": return false
	m.size = Vector3(0.7, 1.7, 0.14)
	m.box(Vector3(0, 0.85, 0), Vector3(0.1, 1.7, 0.1), Color("6e5234"), 1).box(Vector3(0, 1.22, 0.07), Vector3(0.66, 0.82, 0.03), Color("8a6a44"), 1).box(Vector3(0, 1.22, 0.09), Vector3(0.56, 0.72, 0.012), Color("f0ece0"))
	m.say(Vector3(0, 1.5, 0.1), Vector3.ZERO, "HAVE YOU\nSEEN THIS?", 0.075, Color("2a2a34"))
	m.ball(Vector3(0.0, 1.22, 0.095), Vector3(0.13, 0.15, 0.012), Color("55555e"), 12).ball(Vector3(0.05, 1.12, 0.096), Vector3(0.1, 0.07, 0.012), Color("3e3e48"), 12).ball(Vector3(-0.09, 1.29, 0.096), Vector3(0.06, 0.05, 0.012), Color("6a6a74"), 12)
	for i in 5: m.say(Vector3(-0.2 + (i % 3) * 0.19, 0.99 - (i / 3) * 0.07, 0.1), Vector3(0, 0, (i * 7) % 16 - 8), "YES", 0.055, [Color("2a4a9a"), Color("a02a2a"), Color("2a2a34"), Color("2a7a4a"), Color("7a3a8a")][i], "hand")
	return true

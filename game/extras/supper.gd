class_name Supper
extends RefCounted
## SPOILERS. Supper, when the day's list is done (today.gd). Mom asks what he did, and he tells her about two of the things he
## really did. She asks him one thing back. Then there's another letter on the fridge, and he works out what it's spelling.
## If she's out there's a plate, with a plate on it, and a note.
##
## Extras.box("today"): "good" how many suppers, "menu" tonight's, "ate" [menus lately], "asked" how many of her questions, "told" {id: how often}

## [what it's called, what's said when he sits down, the color of it]
const MENU := [
	["MEATLOAF", [["Mom", "It's meatloaf, hon."], ["Norb", "It was meatloaf on Monday."], ["Mom", "That was a different one. That one had raisins."]], "8a5030"],
	["MEATLOAF, BUT ROUND", [["Mom", "The loaf pan was in the sink, so I used the cake pan."], ["Norb", "So it's a cake."], ["Mom", "You can blow on it if you like, sweetie."]], "8a5030"],
	["BREAKFAST", [["Norb", "This is breakfast."], ["Mom", "It is."], ["Norb", "It's suppertime."], ["Mom", "I know that, hon. The eggs don't."]], "f0d050"],
	["DINOSAUR TENDERS", [["Mom", "I made you the dinosaurs."], ["Norb", "...These are all STEGOSAURUSES."], ["Mom", "I went through the bag."]], "d09040"],
	["SOUP", [["Norb", "What's in it?"], ["Mom", "Everything that was on the second shelf."], ["Norb", "And what's on the second shelf now?"], ["Mom", "A lovely clean shelf."]], "c86a30"],
	["SPAGHETTI", [["Norb", "It's string. It's a board you can eat."], ["Mom", "Don't pin it to anything, hon."]], "e0b860"],
	["FISH STICKS", [["Norb", "What kind of fish is a stick?"], ["Mom", "A tidy one."]], "d8a050"],
	["IDA'S CASSEROLE", [["Mom", "Ida sent a casserole over."], ["Norb", "What does she want to know?"], ["Mom", "What time you went to bed."], ["Norb", "...It's a GOOD casserole. Tell her two."]], "b8a060"],
	["GRILLED CHEESE", [["Mom", "I cut it in triangles."], ["Norb", "Triangles are the strongest SHAPE, Mother."], ["Mom", "I can cut you squares, hon."], ["Norb", "No. It's what they'd use for a bridge."]], "e0a848"],
	["CHILI", [["Norb", "How hot is it?"], ["Mom", "I wrote it on the lid."], ["Norb", "It says \"SOME\"."], ["Mom", "I had a taste, and I went with \"some\"."]], "a03828"],
	["LEFTOVERS", [["Norb", "Left over from what?"], ["Mom", "You'll recognize bits of it."], ["Norb", "...HELLO, Tuesday."]], "9a7850"],
	["PANCAKES", [["Mom", "This one came out like Florida."], ["Norb", "Has anybody else seen this?"], ["Mom", "I had Idaho. It was a bit dry."]], "d8a860"],
	["POT PIE", [["Norb", "There's a lid on it."], ["Mom", "That's the crust, sweetie."], ["Norb", "I'll go in through the roof."]], "d0a058"],
	["TACOS", [["Mom", "It's tacos. You build your own."], ["Norb", "Are there plans?"], ["Mom", "You put it in the thing, hon."], ["Norb", "And who signs off on it?"]], "d8a030"],
	["ROAST CHICKEN", [["Norb", "What's the occasion?"], ["Mom", "The pan was on sale. And then I had a pan."]], "c88038"],
	["SALAD", [["Mom", "Don't make that face."], ["Norb", "This is my face for evidence."], ["Mom", "There's bacon under it."], ["Norb", "...I'd like to REOPEN the salad."]], "6a9a40"],
	["STUFFED PEPPERS", [["Mom", "It's a pepper with supper in it."], ["Norb", "So the bowl's a vegetable."], ["Mom", "You can eat the bowl, hon."], ["Norb", "That's the most efficient thing you've ever made."]], "4a8a3a"],
	["CORN DOGS", [["Norb", "It's on a stick."], ["Mom", "It's Friday."], ["Norb", "It's Wednesday."], ["Mom", "It felt like a Friday, so I got the sticks out."]], "c08038"],
	["TUNA MELT", [["Mom", "Watch it, it's hot."], ["Norb", "How hot?"], ["Mom", "I said \"ooh\" when I took it out."], ["Norb", "...I'll give it a minute."]], "d8a860"],
	["BEEF STEW", [["Mom", "It's been on since ten."], ["Norb", "What's it been doing?"], ["Mom", "Thinking it over."]], "7a4428"],
	["BAKED POTATO", [["Norb", "It's wearing foil."], ["Mom", "That's to keep the heat in, sweetie."], ["Norb", "That's not what foil's for."], ["Mom", "Well, you can have it after."]], "b8a078"],
	["MACARONI AND CHEESE", [["Mom", "I put the crumbs on top."], ["Norb", "Why does that make it better?"], ["Mom", "I don't know, hon. Nobody does. We just all agreed."]], "e8b030"],
	["CABBAGE ROLLS", [["Mom", "It was my mother's recipe."], ["Norb", "What did she put in it?"], ["Mom", "She wouldn't tell me. I've been guessing for forty years."], ["Norb", "...I think you've GOT it, Mother."]], "8a9a58"],
	["SLOPPY JOES", [["Norb", "Who's Joe?"], ["Mom", "Nobody's ever come forward."]], "a04a28"],
	["PORK CHOPS", [["Mom", "I only burned the one."], ["Norb", "Which one?"], ["Mom", "The one I'm having."]], "a8683a"],
	["ALPHABET SOUP", [["Mom", "Don't read it. Just eat it."], ["Norb", "It says \"QOVN\"."], ["Mom", "It always says that."], ["Norb", "...ALWAYS?"]], "c86a30"],
]

## What he tells her about it, one way or the other.
const DID := {
	"odd": [[["Norb", "I had a JOB today, Mother. A small one."], ["Mom", "Did they pay you?"], ["Norb", "In money."]], [["Norb", "Somebody hired me. On purpose."], ["Mom", "Did you wear the nice shirt?"], ["Norb", "I wore the hat."]],
		[["Norb", "I got paid today. I gave the man a receipt."], ["Mom", "Did he want one?"], ["Norb", "He does now."]]],
	"round": [[["Norb", "I delivered the paper. To people's actual houses."], ["Mom", "I heard one land, hon. I thought, that's my boy."]], [["Norb", "I know what everybody on this street READS now."], ["Mom", "What do they read?"], ["Norb", "The paper, Mother. I gave it to them."]],
		[["Norb", "Somebody waved at me from a porch. In a robe."], ["Mom", "Was it Mr. Henry?"], ["Norb", "It was a brown robe. Good stitching. We nodded."]]],
	"cross": [[["Norb", "I stopped a truck today. With a sign."], ["Mom", "You've always had a good firm arm."]], [["Norb", "I got people across the road. They wouldn't tell me where they were going."], ["Mom", "Across the road, sweetie."]],
		[["Norb", "A duck used my crosswalk."], ["Mom", "On its own?"], ["Norb", "It had two behind it. I held everybody. I'd hold them again."]]],
	"lost": [[["Norb", "I gave a man back his umbrella."], ["Mom", "Was he pleased?"], ["Norb", "He said, \"That's not how I remember it.\" I've made a NOTE of that."]], [["Norb", "Everybody's lost something, Mother. There's a whole table of it."], ["Mom", "Did you see my good scissors?"], ["Norb", "...I'll open a file."]],
		[["Norb", "There was one glove. Nobody came for it."], ["Mom", "Somebody will, hon. It's got a partner."], ["Norb", "That's what I told it."]]],
	"night": [[["Norb", "I worked a whole night."], ["Mom", "And you're still sitting up straight. Look at you."]], [["Norb", "I've been up since yesterday. For wages."], ["Mom", "You've been up since yesterday before, hon."], ["Norb", "Never for wages."]],
		[["Norb", "You know who's up at four in the morning, Mother?"], ["Mom", "Bakers."], ["Norb", "Bakers and me."], ["Mom", "I left the porch light on for the both of you."]]],
	"stand": [[["Norb", "I served the public. They stood in a line."], ["Mom", "Did they say thank you?"], ["Norb", "One of them said \"more\"."]], [["Norb", "I'm a businessman now. I sold snacks."], ["Mom", "Did you have any yourself?"], ["Norb", "I did the quality control."]],
		[["Norb", "A boy paid me in pennies. He counted them out."], ["Mom", "How long did that take?"], ["Norb", "We had a very nice talk."]]],
	"petty": [[["Norb", "I closed a file for the Sheriff. A real crime. With a NUMBER on it."], ["Mom", "Was anybody hurt?"], ["Norb", "Somebody's feelings."]], [["Norb", "I solved something today that Dale couldn't."], ["Mom", "Don't tell him, hon. He tries so hard."], ["Norb", "I left it on his desk. He can FIND it."]],
		[["Norb", "It was the smallest crime I've ever seen."], ["Mom", "Did you get to the bottom of it?"], ["Norb", "It didn't have a bottom. It was about a rake."]]],
	"cart": [[["Norb", "I took a shopping cart home."], ["Mom", "To ours?"], ["Norb", "To ITS home, Mother."]], [["Norb", "There was a cart out there, all by itself."], ["Mom", "And you walked it back."], ["Norb", "We went at its pace."]],
		[["Norb", "One of the wheels squeaked. All the way there."], ["Mom", "Did you oil it?"], ["Norb", "I got used to it. I kept the conversation going."]]],
	"chore": [[["Norb", "I did something on the chart."], ["Mom", "I saw, sweetie. I went and stood in front of it for a bit."]], [["Norb", "I did a chore. Nobody ASKED me."], ["Mom", "I asked you in March, hon."], ["Norb", "And I've been THINKING about it."]],
		[["Norb", "That's done. It's DONE done."], ["Mom", "I noticed, sweetie. I used the good sponge to celebrate."]]],
	"tip": [[["Norb", "The red phone rang. I dealt with it."], ["Mom", "Is that what that was? I took a pie out."]], [["Norb", "Somebody saw something, and they called me."], ["Mom", "Well, who else would they call?"], ["Norb", "That's what I said."]],
		[["Norb", "I told the caller to stay calm."], ["Mom", "Was he calm?"], ["Norb", "He was very calm. He was asking for the pizza place."]]],
	"daily": [[["Norb", "I did today's conspiracy."], ["Mom", "All of it?"], ["Norb", "There's another one tomorrow. They don't rest."]], [["Norb", "It was in the calendar, Mother. It was right there on the page."], ["Mom", "Mine's got kittens on it."], ["Norb", "...Which kittens?"]],
		[["Norb", "Today's was a big one. I had to sit down."], ["Mom", "You were already sitting down, hon."], ["Norb", "I had to sit down harder."]]],
	"snack": [[["Norb", "I invented something today."], ["Mom", "Is that what's in my good bowl?"], ["Norb", "It's not a bowl now. It's a record."]], [["Norb", "I've been cooking. For science."], ["Mom", "I know, hon. I could hear you announcing it."]],
		[["Norb", "I think I've found a new flavor."], ["Mom", "What's it like?"], ["Norb", "It's like if a tender went to college."]]],
	"tape": [[["Norb", "Master Doug says I've got good feet."], ["Mom", "You get those from my side."]], [["Norb", "I trained today. With the blade."], ["Mom", "Out past the car?"], ["Norb", "WELL past the car."], ["Mom", "That's all I ask."]],
		[["Norb", "I bowed to the lamp."], ["Mom", "That's good manners."], ["Norb", "It didn't bow back. I respect a lamp that knows its rank."]]],
	"pinball": [[["Norb", "I got a very high number, Mother."], ["Mom", "What do you win?"], ["Norb", "You get to know."]], [["Norb", "I've been at the pinball."], ["Mom", "Oh, good. I brought the laundry in. I thought it was hail."]],
		[["Norb", "The ball went down the middle."], ["Mom", "That's not your fault, hon."], ["Norb", "That's what I said. To the ball."]]],
	"forum": [[["Norb", "I posted something today. People nodded."], ["Mom", "How can you tell, on a computer?"], ["Norb", "There's a number."]], [["Norb", "Somebody on the forum agreed with me."], ["Mom", "Did you write down the date?"], ["Norb", "I wrote down the minute."]],
		[["Norb", "Forty people read my post."], ["Mom", "Forty!"], ["Norb", "One of them was me. I read it a few times."], ["Mom", "Well, I'd read it, sweetie."]]],
	"radio": [[["Norb", "I found a new station. It's right in between two others."], ["Mom", "What do they play?"], ["Norb", "They were about to say."]], [["Norb", "There's somebody new on the radio. I said hello."], ["Mom", "Did he say it back?"], ["Norb", "He gave me the weather. It was friendly."]],
		[["Norb", "I heard a man reading out numbers."], ["Mom", "Were they nice ones?"], ["Norb", "There was a seven. He said it like he MEANT it."]]],
	"dream": [[["Norb", "I had a dream today."], ["Mom", "Was I in it?"], ["Norb", "You're in ALL of them. You're usually holding the coats."]], [["Norb", "I had a nap. In the daytime. On purpose."], ["Mom", "Well, it suits you, hon. You've got color."]],
		[["Norb", "I was late for something, and I was in my socks."], ["Mom", "What was it for?"], ["Norb", "I never found out. Everybody clapped, though."]]],
	"soap": [[["Norb", "That was a good one, today. With the..."], ["Mom", "Don't, hon. I'm still thinking about it."]], [["Norb", "He OUGHT to write things down, Mother."], ["Mom", "He does, sweetie. He forgets where."]],
		[["Norb", "They ended it on a door opening."], ["Mom", "Who was at the door?"], ["Norb", "That's TOMORROW, Mother."], ["Mom", "I'll move my hair appointment."]]],
	"mile": [[["Norb", "I went on the treadmill."], ["Mom", "I felt it in the plates, hon."], ["Norb", "A TENTH of a mile."], ["Mom", "They did move about that far."]], [["Norb", "My legs are tired. From using them on purpose."], ["Mom", "I'll put you down for the bigger half."]],
		[["Norb", "I could see the kitchen from there. The whole time."], ["Mom", "It didn't get any closer?"], ["Norb", "It never does. I've spoken to it."]]],
	"comic": [[["Norb", "I bought something today. It goes in a sleeve."], ["Mom", "Are you going to read it?"], ["Norb", "Mother. It's in a sleeve."]], [["Norb", "I had a talk with a man at a truck, about a price."], ["Mom", "Your grandfather was like that with melons."]],
		[["Norb", "There's a page missing. I counted."], ["Mom", "Can you get another one?"], ["Norb", "I'm going to imagine it. It'll be better."]]],
	"tale": [[["Norb", "Somebody told me something today. I listened."], ["Mom", "All the way to the end?"], ["Norb", "I only corrected one date."]], [["Norb", "People keep telling me things, Mother."], ["Mom", "You've got a face that stays put, sweetie. People like that."]],
		[["Norb", "He'd been waiting to tell somebody that for years."], ["Mom", "And you were there."], ["Norb", "I was only holding a sandwich."]]],
	"cat": [[["Norb", "I met with a cat. We came to an understanding."], ["Mom", "Did it sit on you?"], ["Norb", "It sat NEAR me."]], [["Norb", "There's a cat who knows something. I asked it twice."], ["Mom", "What did it do?"], ["Norb", "It shut its eyes. SLOWLY."], ["Mom", "That means it likes you, hon."]],
		[["Norb", "I think we've got a cat who's working for somebody."], ["Mom", "Is it the one with the bell?"], ["Norb", "He TAKES IT OFF, Mother."]]],
	"debate": [[["Norb", "I won a debate today."], ["Mom", "Did they know they were in one?"], ["Norb", "By the end."]], [["Norb", "I said \"well, actually\", and somebody said \"go on\"."], ["Mom", "Oh, sweetie."]],
		[["Norb", "I ran out of things to say."], ["Mom", "What did you do?"], ["Norb", "I listened to him. It's a very aggressive move."]]],
	"goings": [[["Norb", "There's something going on in town."], ["Mom", "I know, hon. We all went and had a look at it."], ["Norb", "Did you take notes?"], ["Mom", "I took a sandwich."]], [["Norb", "I've been looking into that thing in town."], ["Mom", "Everybody says you're being very thorough."], ["Norb", "Who's everybody?"]],
		[["Norb", "Half the town's out there looking at it."], ["Mom", "Is it doing anything?"], ["Norb", "It's being looked at. It's very GOOD at it."]]],
	"arcade": [[["Norb", "I went to the arcade."], ["Mom", "Did you see my name up there?"], ["Norb", "...We don't have to talk about that."]], [["Norb", "I gave a machine a quarter, and it gave me a lesson."], ["Mom", "That's what your father said about parking meters."]],
		[["Norb", "There was a line behind me."], ["Mom", "Were they waiting?"], ["Norb", "They were WATCHING, Mother. There's a difference. One of them had a pretzel."]]],
	"stakeout": [[["Norb", "I watched somebody today, from a chair."], ["Mom", "What did they do?"], ["Norb", "Nothing. They did it BRILLIANTLY."]], [["Norb", "I sat outdoors today. For justice."], ["Mom", "Did you put something on your nose?"], ["Norb", "I've got a BRIM, Mother."]],
		[["Norb", "He bought a newspaper, and he went home."], ["Mom", "That's nice."], ["Norb", "I've got it down to the minute. If anybody ever asks him, he's covered."]]],
}

## What she asks him: [the question, [what he can say, what she says to that], [or this, and that]]
const ASKS := [
	["Do you want the end piece, or the middle?", ["\"The end. It's got a hard edge.\"", "You and your father. I've never once had to fight for the middle."], ["\"The middle. Nobody can sneak UP on it.\"", "I'll save the end for later. I know you."]],
	["Is it cold down there? I can turn it up.", ["\"It's the right temperature for the equipment.\"", "I've left a blanket on the stairs. It's for the equipment."], ["\"...A bit.\"", "There. That wasn't hard. I'll turn it up."]],
	["Who was that you were talking to, out on the street?", ["\"A SOURCE.\"", "Well, your source has left their glove on our mailbox."], ["\"A friend. I think.\"", "You bring them in, next time. There's a chair."]],
	["What are you going to do with your money, hon?", ["\"Keep it safe. For when it all comes out.\"", "I'll get you a jar."], ["\"I've got my eye on something. It's in a box.\"", "Is it the kind you open, or the kind you don't?"]],
	["Do you ever think you'd like to do something different, Norbert?", ["\"No. I'm needed here.\"", "Well. You are, you know."], ["\"I'd like a bigger board.\"", "I'll ask at the hardware store. They know me there."]],
	["Shall we have the radio on?", ["\"Yes. LOW. I want to know who's on it.\"", "It's a man singing about a river, hon."], ["\"No. This is all right.\"", "...Yes. It is, isn't it."]],
	["Will you do the dishes, or shall I?", ["\"I'll do them.\"", "I'm putting that on the chart. In the GOOD pen."], ["\"I'll dry. I like to see them COME OUT of it.\"", "I'll wash slowly, then. So you don't miss any."]],
	["Ida says you waved at her. Did you?", ["\"It was a signal.\"", "Well, she signaled back. She's been at that window ever since."], ["\"I waved.\"", "She's told everybody. She had to sit down first."]],
	["What was the best thing you saw today?", ["\"A pigeon. He was on duty.\"", "I hope somebody brings him a sandwich."], ["\"This. The plate.\"", "Eat up, you."]],
	["Are you sleeping all right, sweetie?", ["\"I sleep with one ear open.\"", "You get that from the cat."], ["\"Like a log. A vigilant one.\"", "I know. I stop on the stairs and listen. I've always done it."]],
	["Do you remember when you wouldn't come off that swing?", ["\"I was CONDUCTING something.\"", "You were six. That's just what you said then, too."], ["\"It was a good swing.\"", "It still is, hon. It's only over by the pond."]],
	["If you had them all here at this table, what would you ask them?", ["\"What do you want?\"", "They'd want what everybody wants, hon. Seconds."], ["\"Who's driving?\"", "That's a good one. You'd want to know that."]],
	["Is that hat staying on for supper?", ["\"It's a LOAD BEARING hat.\"", "Then you'd better keep it on, sweetie. I just painted the ceiling."], ["\"...I can put it on the chair.\"", "I'll set it a place."]],
	["Does that computer of yours ever get any fresh air?", ["\"It's got a FAN, Mother.\"", "I'm glad. Everybody should have one."], ["\"Air's how they get in.\"", "I'll do the window from this side, then."]],
	["What's the first thing you'd eat, if you came back from up there?", ["\"A tender. To make sure it's Earth.\"", "I'll keep a bag in the freezer. For that."], ["\"Whatever's on the stove.\"", "You're a good boy. It's usually soup."]],
	["Somebody asked me what you do, hon. What should I tell them?", ["\"Say it's classified.\"", "I said you were in communications."], ["\"Say I'm looking into it.\"", "I said, \"He's looking into it.\" They seemed relieved."]],
	["Do you want me to knock when I bring the laundry down?", ["\"Two short and one long.\"", "I've got a basket, sweetie. You'll get one thump."], ["\"No. You can just come in.\"", "Well. I'll still cough on the third step."]],
	["What were you humming, on the stairs?", ["\"It's stuck. Somebody put it there.\"", "It's the grocery store, hon. It got me too."], ["\"I didn't know I was.\"", "You do it when you're happy. I don't bring it up."]],
	["If you had the whole day, and nobody needed anything, what would you do?", ["\"File.\"", "I'll get you the good folders."], ["\"...This. Mostly.\"", "Pass me your plate. You're getting seconds."]],
	["Did you lock the shed?", ["\"I locked it twice.\"", "So it's open, then. I'll go."], ["\"I locked it, and I said good night to it.\"", "That's your father all over."]],
	["I found your old lunch box. Do you want it?", ["\"Is the note still in it?\"", "It says \"BE NICE TO BRAD.\" I'll leave it in."], ["\"I've been LOOKING for that. It's got a map in the lid.\"", "I know. I've been dusting around the map."]],
	["Do I worry too much, do you think?", ["\"Somebody's got to. You're very GOOD at it.\"", "I had a lot of practice. You climbed things."], ["\"You can take Sundays off.\"", "I'll try it. I'll worry about it on Saturday."]],
	["Would you say you've got a best friend, hon?", ["\"I've got CONTACTS.\"", "I set out a chair for one of those."], ["\"I think I might have a few.\"", "I know. I've been buying the bigger loaf."]],
]

## When there's nobody in: [what's on the note, what he says]
const NOTES := [
	["GONE TO IDA'S. IT'S %s. THE TOP PLATE'S A LID. LOVE, MOM", "A plate, with a plate ON it. That's how they do it in hotels."],
	["BACK SOON. IT'S %s. THERE'S MORE BEHIND THE MILK. SIT DOWN TO EAT IT. MOM", "\"Sit down to eat it.\" She's not even HERE, and I'm sitting down."],
	["HAD TO RUN OUT. %s. I'VE WRITTEN YOUR NAME ON IT, IN PEAS. MOM", "It says \"NORBE\". She ran out of peas. I'm not going to finish it. ...I'm going to finish it."],
	["%s, HON. DON'T WAIT FOR ME. TELL ME WHAT YOU DID WHEN I'M BACK. MOM", "I'll write it DOWN for her. I'll do headings."],
]

## The letters on the fridge. One for every supper, and what he makes of it so far.
const WORDS := "PROUDOFYOUSWEETIE"
const READS := ["There's a P on the fridge. In red. P, for pattern.", "P, R. Public relations. She's hired somebody.", "\"PRO.\" Well. It's about time somebody noticed.", "\"PROU.\" That's not a word. That's a code.",
	"\"PROUD.\" Of WHAT, Mother? You can't just leave that there.", "\"PROUD O.\" He sounds Irish. I'd trust him.", "\"PROUD OF.\" She's building up to something.", "\"PROUD OF Y.\" It's a fridge. It's going to be yogurt.",
	"\"PROUD OF YO.\" I KNEW it. Yogurt.", "\"PROUD OF YOU.\" Who's been in the kitchen? Who's she TALKING to?", "There's an S now. \"PROUD OF YOUS.\" There's more than ONE of them.", "S, W. Southwest. It's a heading. What's southwest of the fridge?",
	"S, W, E. Sweden. She's proud of Sweden.", "\"SWEE.\" That's the noise the kettle makes.", "\"SWEET.\" It's about the pie. It's been about the pie this whole time.", "\"SWEETI.\" She's run out of E's. I know where there's an E. It's in my cereal.", "..."]
const AFTER := ["That's supper. With a person. I'll go and write it up.", "I had seconds. I'm not going to say what of. It's between me and the dish.", "She said \"same time tomorrow\". Just like that. Like it's a thing.", "I'm full. I'm going to stand here and be full.", "I ate it at a table. Like in a movie.", "She cut mine in half without asking. I'm thirty four. I didn't say anything.", "There's nothing on that plate. There's barely a PATTERN on that plate.", "We didn't talk for a whole minute there. It was a good minute.", "I put my own plate in the sink. She looked at it. She looked at me."]
const PAY := 8
const NORB := Vector3(17.6, 0, 32.55)
const MOM := Vector3(16.6, 0, 30.9)
const HUES := ["b82626", "1f5cb0", "8f6200", "1d7030", "a8307e"]


static func box() -> Dictionary: return Extras.box("today")


## Tonight's. Not one they've had lately.
static func next_menu() -> int:
	var ate: Array = box().get_or_add("ate", [])
	var l := range(MENU.size()).filter(func(i: int) -> bool: return not ate.any(func(v: Variant) -> bool: return int(v) == i))
	var i: int = l.pick_random()
	ate.append(i)
	while ate.size() > 9: ate.pop_front()
	return i


static func here(g: Game) -> bool: return g.place.folk.has("Mom") and not WeeHours.abed(g.place.folk["Mom"]) and not g.story.now.get("mom_away", false)


static func verb_(id: String) -> String:
	if id != "table" or G.place != "pudding" or Today.list().is_empty() or not Game.me.story.cases_open(): return ""
	return "Sit down to supper" if Today.all_done() else "See what's for supper"


static func use_(s: Story, id: String) -> bool:
	var g := s.g
	if G.place != "pudding" or not Today.ready() or not s.cases_open(): return false
	if id == "td_letters":
		await g.play(Door.new({"n": mini(Today.num("good"), WORDS.length())}))
		return true
	if id != "table" or Today.list().is_empty(): return false
	if not Today.all_done():
		var left := 3 - Today.done()
		g.bark("There's a card. \"TONIGHT: %s.\" I've got %s first." % [MENU[Today.num("menu")][0], "one more thing to do" if left == 1 else "%s things to do" % ["", "", "two", "three"][left]])
		return true
	await sit(s)
	return true


## Sets somebody down at the table, and says how to put them back.
static func _seat(p: Person, at: Vector3, turn: float) -> Callable:
	var was := [p.position, p.rotation.y, p.pose]
	p.position = at
	p.turn(deg_to_rad(turn), true)
	p.pose = "sit"
	return func() -> void:
		if not is_instance_valid(p): return
		p.position = was[0]
		p.turn(was[1], true)
		p.pose = was[2]


static func did(id: String) -> Array: return DID.get(id, Today.more(id).get("mom", []))


## Two of the three things, told a way he hasn't told them lately.
static func tell(ids: Array) -> Array:
	var told: Dictionary = box().get_or_add("told", {})
	var l: Array = ids.filter(func(id: String) -> bool: return not did(id).is_empty())
	var out: Array = []
	if TableDays.on() != "" and TableDays.num("went") == 1: out = TableDays.DAYS[TableDays.on()].mom.duplicate()
	l.sort_custom(func(a: String, b: String) -> bool: return int(told.get(a, 0)) < int(told.get(b, 0)))
	for id: String in l.slice(0, 2 if out.is_empty() else 1):
		out += did(id)[int(told.get(id, 0)) % did(id).size()]
		told[id] = int(told.get(id, 0)) + 1
	return out


static func sit(s: Story) -> void:
	var g := s.g
	var p := g.place
	var in_ := here(g)
	var m: Array = MENU[Today.num("menu")]
	g.lock()
	await g.ui.fade(1.0, 0.4)
	var up: Array = [_seat(g.norb, NORB, 180.0)]
	if in_: up.append(_seat(p.folk["Mom"], MOM, 0.0))
	var plates := p.put("td_supper", 17.0, 31.6, 0, {"c": m[2], "two": in_}, {"id": "td_supper", "name": "Supper", "free": true, "reach": 0.01})
	await g.wait(0.3)
	await g.ui.fade(0.0, 0.5)
	if in_:
		for l: Array in m[1]: await g.say(l[0], l[1])
		await g.say("Mom", ["So, what did you do today?", "Go on, then. What have you been up to?", "And how was your day, sweetie?", "Tell me something that happened.", "You've got a leaf on your hat. Where have you been?", "Sit up, and tell me about it.", "I heard your name at the store. What did you do?", "Did anybody say anything nice today?"][Today.num("good") % 8])
		for l: Array in tell(Today.list()): await g.say(l[0], l[1])
		var q: Array = ASKS[Today.num("asked") % ASKS.size()]
		box()["asked"] = Today.num("asked") + 1
		await g.say("Mom", q[0])
		var i := await g.ask([q[1][0], q[2][0]])
		await g.say("Mom", q[1 + clampi(i, 0, 1)][1])
	else:
		var q: Array = NOTES[Today.num("good") % NOTES.size()]
		await g.say("Norb", "\"%s.\"" % (q[0] as String % m[0]))
		await g.say("Norb", q[1])
	g.hush()
	Sound.play("munch")
	await g.ui.fade(1.0, 0.5)
	p.remove("td_supper")
	for back: Callable in up: back.call()
	g.norb.position = p.nearest_free(Vector3(17.2, 0, 30.0))
	g.norb.turn(PI, true)
	if Hours.whole() and G.hour > 9.0 and G.hour < 18.5: g.set_hour(18.5, true)
	G.nerve = 1.0
	G.fizz = 1.0
	Needs.dined(Needs.DINNER)
	G.points += 1
	var n := Today.num("good") + 1
	box()["good"] = n
	fridge(p)
	await g.wait(0.3)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	Purse.earn(g, PAY, "Supper, and a Good Boy Point. Mom's put it by his plate.")
	if n <= WORDS.length(): await g.play(Door.new({"n": n, "new": true}))
	if n > WORDS.length(): g.bark(AFTER[n % AFTER.size()])
	elif n == WORDS.length(): await Workshop.say(s, [["Norb", "\"PROUD OF YOU, SWEETIE.\""], ["Norb", "..."], ["Norb", "It wasn't yogurt."]] + ([["Mom", "I only put one up at a time, hon."], ["Norb", "Why?"], ["Mom", "I wanted you to come up for the next one."]] if in_ else [["Norb", "It was never about the yogurt. It was me. I've been reading my own mail."]]))
	if n == 10 and "td_napkin" not in G.owned: await s._new_hat("td_napkin")
	Today.deal()
	Medals.give(g)
	G.save()


class Door extends Workshop.Paper:
	## The fridge, from as close as he gets to it. With "new", the last letter's only just gone up.
	const ROWS := [[5, 0.0], [2, -150.0], [3, 100.0], [7, 0.0]]

	func begin() -> void:
		if o.get("new", false): Sound.play("clunk", -6.0)

	func auto() -> void: end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.4: return
		if Mini.pressed(e) or e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"):
			get_viewport().set_input_as_handled()
			end()

	func _draw() -> void:
		grow(650)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		var c := area.get_center().x
		var r := Rect2(c - 330, area.position.y - 10, 660, 560)
		draw_rect(r.grow(6), Color(0, 0, 0, 0.45))
		draw_rect(r, Color("dce8cc"))
		draw_rect(Rect2(r.position, Vector2(660, 10)), Color("eaf2de"))
		draw_rect(Rect2(r.position + Vector2(24, 60), Vector2(18, 190)), Color("7a847a"))
		draw_rect(Rect2(r.position + Vector2(28, 60), Vector2(5, 190)), Color("d8e0d8"))
		var n: int = o.n
		var at := 0
		for i in ROWS.size():
			var y: float = r.position.y + [130.0, 255.0, 255.0, 380.0][i]
			var gap := 82.0 if i < 3 else 76.0
			for k: int in ROWS[i][0]:
				if at >= n: break
				var fresh: bool = o.get("new", false) and at == n - 1
				var big := 1.0 + maxf(0.0, 0.35 - t) * 2.5 if fresh else 1.0
				var w := Kit.bold.get_string_size(WORDS[at], HORIZONTAL_ALIGNMENT_LEFT, -1, 104).x
				draw_set_transform(Vector2(c + 14 + ROWS[i][1] + (k - (ROWS[i][0] - 1) / 2.0) * gap, y), deg_to_rad((at * 7 % 5 - 2) * 4.0), Vector2(big, big))
				draw_string(Kit.bold, Vector2(-w / 2 + 3, 40), WORDS[at], HORIZONTAL_ALIGNMENT_LEFT, -1, 104, Color(0, 0, 0, 0.28))
				draw_string(Kit.bold, Vector2(-w / 2, 36), WORDS[at], HORIZONTAL_ALIGNMENT_LEFT, -1, 104, Color(HUES[at % HUES.size()]))
				at += 1
		draw_set_transform(Vector2.ZERO)
		if n < WORDS.length(): # on the back of an envelope
			sheet(Rect2(r.position + Vector2(40, 440), Vector2(580, 96)), Color("f4eed8"))
			hand(r.position + Vector2(60, 480), READS[n - 1], 27, INK, 545, 72)
		middle(Vector2(c, r.end.y + 38), Controls.tidy("%s: step back" % Controls.key("back")), 22, UI.TEXT)


# ================================================================ in the kitchen

static func fridge(p: Place) -> void:
	p.remove("td_letters")
	var n := mini(Today.num("good"), WORDS.length())
	if n > 0: p.put("td_letters", 15.5, 28.9, 0, {"n": n}, {"id": "td_letters", "name": "Letters on the fridge", "free": true, "reach": 1.1})


static func build(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"td_letters": # PROUD / OF YOU / SWEETIE, each one a bit crooked
			var n: int = o.get("n", 1)
			var at := 0
			for row: Array in [[5, 1.68], [2, 1.52], [3, 1.52], [7, 1.36]]:
				var x := -0.29 if row[1] != 1.52 or row[0] == 2 else 0.01
				for i: int in row[0]:
					if at >= n: return true
					m.say(Vector3(x + i * (0.095 if row[0] == 7 else 0.12), row[1] + (0.012 if at % 2 else -0.008), 0.02), Vector3(0, 0, (at * 7 % 5 - 2) * 5.0), WORDS[at], 0.15, Color(HUES[at % HUES.size()]))
					at += 1
		"td_supper":
			for q: Array in [[0.55, 0.22], [-0.4, -0.22]] if o.get("two", true) else [[0.55, 0.22]]:
				var c := Color(o.get("c", "8a5030"))
				m.cyl(Vector3(q[0], 0.785, q[1]), 0.15, 0.16, 0.015, Color("f0ece2")).ball(Vector3(q[0] - 0.02, 0.81, q[1]), Vector3(0.09, 0.045, 0.07), c)
				m.ball(Vector3(q[0] + 0.08, 0.805, q[1] + 0.05), Vector3(0.035, 0.02, 0.035), Color("6a9a4a")).cyl(Vector3(q[0] - 0.24, 0.785, q[1]), 0.035, 0.04, 0.11, Color("b0c8d0"))
			m.cyl(Vector3(0.05, 0.785, 0), 0.11, 0.14, 0.07, Color("4a7a9a")).cyl(Vector3(0.05, 0.85, 0), 0.12, 0.12, 0.012, Color(o.get("c", "8a5030")))
		_: return false
	return true


static func hat_(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "td_napkin": return false
	var c := Color("f4f0e6")
	for side: float in [-1.0, 1.0]:
		m.at(Vector3(0, y + 0.05, side * 0.11), Vector3(side * -24.0, 0, 0)).box(Vector3.ZERO, Vector3(0.44, 0.13, 0.012), c)
		m.box(Vector3(0, 0.09, 0), Vector3(0.28, 0.07, 0.012), c).box(Vector3(0, 0.15, 0), Vector3(0.12, 0.06, 0.012), c)
		m.box(Vector3(0, -0.04, side * 0.008), Vector3(0.45, 0.02, 0.006), Color("c84a42")).at()
	return true


# ================================================================ the test

static func robot_(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED supper: " + w)
	var s := g.story
	if READS.size() != WORDS.length(): bad.call("he's got %d things to say about %d letters" % [READS.size(), WORDS.length()])
	await g.go("pudding", "kitchen", 45.0, true)
	g.ui.fade(0.0, 0.0)
	var ids := DID.keys()
	for n in WORDS.length() + 2:
		if not g.place.folk.has("Mom") and n % 4 != 3: g.place.person("Mom", 18.6, 29.5, 200, "stand")
		if n % 4 == 3: g.place.drop("Mom") # she's out
		box().merge({"list": [ids[n % ids.size()], ids[(n + 7) % ids.size()], ids[(n + 13) % ids.size()]], "was": [0, 0, 0], "ok": [1, 1, 1]}, true)
		if Extras.verb("table") != "Sit down to supper": bad.call("the table doesn't say so")
		var mom: Vector3 = g.place.folk.Mom.position if g.place.folk.has("Mom") else Vector3.ZERO
		var good := Today.num("good")
		await s.use("table")
		await g.wait(0.1)
		if Today.num("good") != good + 1: bad.call("it didn't count")
		if g.place.folk.has("Mom") and g.place.folk.Mom.position != mom: bad.call("she's still sitting there")
		if g.place.things.has("td_supper"): bad.call("nobody's cleared the plates")
		if Today.all_done() or Today.list().is_empty(): bad.call("there's no new page")
		await s.use("table")
		await s.use("td_letters")
		for i in 160: await g.get_tree().process_frame
	if "td_napkin" not in G.owned: bad.call("no napkin")
	if not Today.medal("td_fridge"): bad.call("he hasn't read it all")

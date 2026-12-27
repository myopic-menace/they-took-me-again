class_name Cases
## SPOILERS. The other things they don't want you to know: small town mysteries to solve between abductions.
## Each case is a few stops in order, then a question with one right answer. `end` is the bit that does not
## fit, and every one of them is a piece of the last case.

const TOWN := [
	{"id": "pie", "from": 1, "title": "The Fortieth Pie", "lead": "Wanda bakes forty pies a night. Every morning there are thirty nine.",
		"stops": [
			{"at": "@Wanda", "hint": "Ask Wanda at The Greasy Comet. It's right across Maple Street. The door's around the other side.", "talk": [
				["Norb", "Wanda. I came as fast as I could without running."], ["Wanda", "Forty pies I bake, hon. Every morning, thirty nine. Eleven weeks."],
				["Norb", "What did the Sheriff say?"], ["Wanda", "Swamp gas."],
				["Norb", "Who has keys to this place?"], ["Wanda", "We don't lock it. It's a diner."], ["Norb", "Then everyone's a suspect. Nobody leave town."], ["Wanda", "I'm on till ten, sugar."],
				["Wanda", "And Norbert? They wash the fork after. Anybody that hungry, and that polite, could've asked me, hon. I'd like to know who thinks they can't."]]},
			{"at": "dinerfridge", "turn": true, "hint": "Search the fridge in the diner kitchen, behind the counter.", "talk": [
				["Norb", "She's just baked the next forty. If there's one missing already, they've come early. Nobody talk to me."], ["Wanda", "Talk to you about what, hon?"]], "mini": "handson:pies", "then": [
				["Norb", "Forty. All here. So he hasn't struck yet today."], ["Norb", "One's got a tag on it. \"HOLD FOR N.P.\" ...National Pastry. They've got one set aside."],
				["Norb", "Here's where he sits. One fork, washed. One napkin, folded into a triangle. Who folds a napkin at a robbery?"], ["Norb", "And on the floor: sugar, crust, and a very small star. Off a uniform."]]},
			{"at": "copcoffee", "turn": true, "hint": "Follow the star. The Sheriff's office is on Maple Street, east of the library.", "talk": [
				["Norb", "Decaf. One napkin, folded into a triangle. And a fork, hidden in a pencil cup. Oh, you're GOOD, Dale."], ["Sheriff Buckley", "Can I help you, Norbert?"], ["Norb", "Just admiring your cup."]],
				"mini": "turns:cherry", "then": [["Norb", "Is that cherry on your badge?"], ["Sheriff Buckley", "It's evidence."]]}],
		"at": "@Wanda", "hint": "Tell Wanda who did it.", "talk": [["Wanda", "Well? Who's been eating my pie?"]],
		"q": ["The Sheriff", "Brad", "Big Pastry"], "right": 0,
		"wrong": ["", "Brad only eats things he's filmed, hon. Try again.", "Sugar, I AM Big Pastry."],
		"after": [["Wanda", "DALE? He told me swamp gas. He looked me right in the apron."], ["Norb", "There's cherry on his badge, Wanda."], ["Wanda", "...Eleven weeks. That's when Marge left him. Why wouldn't he just ask me?"], ["Norb", "You'd have said, \"How's Marge?\""], ["Wanda", "..."], ["Norb", "Do I arrest him? I don't know how."],
			["Wanda", "No, hon. I'll bake forty one. And I'll leave out two forks, in case he's ever got company."], ["Norb", "And we don't tell him we know."], ["Wanda", "Not a word, sugar."],
			["Norb", "Wanda. That's a conspiracy."], ["Wanda", "Conspiracy's just folks being nice behind your back, hon."]],
		"truth": "It was the Sheriff. Wanda bakes forty one now. Officially, it's still swamp gas.", "end": "One pie, tagged: HOLD FOR N.P."},

	{"id": "tenders", "from": 1, "title": "The Tender Shortage", "lead": "There's not a chicken tender left in this town. Not one. I haven't had a tendie since Sunday. My hands are shaking.",
		"stops": [
			{"at": "fridge", "hint": "Check the fridge at home first. Upstairs, in the kitchen.", "talk": [["Norb", "Meatloaf. Meatloaf. Meatloaf. And one bag of dino tenders. Empty."], ["Norb", "They left the bag. They wanted me to see it."], ["Norb", "There's a receipt. Gulp 'n' Go. This is the best lead I've ever had, and I'm so hungry."]]},
			{"at": "snacks", "hint": "Follow the receipt to the Gulp 'n' Go, on Gravy Boulevard.", "talk": [["Norb", "You're open on Christmas?", "xmas"], ["Dot", "People run out of things, hon. Mostly other people.", "xmas"],
				["Norb", "An empty shelf. Shaped like tenders."], [null, "go:Norb:@Dot"], ["Dot", "Sold out. Every bag. Somebody came in with a wheelbarrow. Paid in quarters, and one pie."], ["Norb", "What kind of pie?"], ["Dot", "A good one. That's all you're getting."], ["Norb", "And the honey mustard?"], ["Dot", "That too."],
				["Dot", "One tender left, behind the counter. It's yours, if you can dip it. House rules."]],
				"mini": "mustard",
				"then": [["Norb", "Crisp. Golden. Four out of four chicken. I'm myself again."], ["Norb", "There's a trail of breading out the door. It goes to the diner."]]},
			{"at": "dinerbin", "turn": true, "hint": "The breading leads to the dumpster, around the side of The Greasy Comet.", "find": {"kind": "follow", "him": "Wanda", "seed": 9,
				"notes": ["Those are bags. She's got them under her apron.", "She's stopped. She's counting. She's writing it on her hand.", "She's patted one. She said \"not yet\". To a tender."]}, "talk": [["Norb", "Did you SEE that? She patted a tender. Right here. She told it, \"Not yet.\""], ["Norb", "Forty bags, all empty. Dino tenders, star tenders, tenders shaped like OTHER tenders."], ["Norb", "And the honey mustard's still sealed. Who opens forty bags, and no sauce?"],
				["Norb", "Ten to a bag. Four hundred tenders, and nobody's dipped one. So nobody's EATEN one. Nobody's that strong. I'm not that strong."], ["Norb", "So she isn't hungry. That's so much worse."]]}],
		"at": "@Wanda", "hint": "Ask Wanda. Try not to cry.", "talk": [["Norb", "Where are the tenders, Wanda?"], ["Wanda", "What tenders, hon?"], ["Norb", "You've got breading on your elbow."]],
		"doubt": {"mini": "turns:elbow", "then": [["Wanda", "You know what, sugar? You're wasted on that basement."], ["Norb", "Nobody ate them. Nobody's going to eat them. So what are they for?"]]},
		"q": ["You're building something", "The chickens have unionized", "They're a very quiet audience"], "right": 0,
		"wrong": ["", "Good for them. No.", "I did karaoke, hon. I know what a quiet audience looks like. No."],
		"after": [["Wanda", "...You weren't supposed to look in the freezer."], ["Norb", "I didn't look in the freezer."], ["Wanda", "Oh. Then there's nothing in the freezer."], [null, "at:dinerfreezer"], [null, "creak"], ["Norb", "Wanda, there's a four foot TOWER in here. It's got tiers."],
			["Norb", "You used a level. It's still in here."], [null, "at:"], ["Wanda", "Here's your basket. And stay out of my freezer till Tuesday."], ["Norb", "What's it for?"], ["Wanda", "It's structural, hon."]],
		"truth": "Wanda has four hundred chicken tenders in her freezer, and she hasn't eaten one. I'd have lasted a minute. She's had them since Sunday.", "end": "A tower of tenders, three tiers high. Holes drilled in the top. Thirty four of them."},

	{"id": "fedora", "from": 1, "title": "The Fedora Copycat", "lead": "Somebody's putting fedoras on things. My look. MY look. And they're not even trilbies.",
		"stops": [
			{"at": "statue", "hint": "It started with the statue in the town square.", "talk": [["Norb", "Ezekiel Pudding. In a fedora. The brim's two and three quarter inches. Amateurs."], ["Norb", "A fedora has a wide brim. A trilby has a narrow brim. This isn't hard. I have a pamphlet."], ["Norb", "Still. He wears it well. One must be civil."], ["Norb", "M'statue."],
				["Norb", "He didn't tip it back. He can't. It's two sizes too big for him, and somebody's packed it with the sports page."], ["Norb", "There's paint on the brim. Red. That's gnome paint."]]},
			{"at": "gnome2", "hint": "Check Mrs. Hendershot's gnomes, next door to home.", "talk": [["Norb", "They got to Klaus. It comes down to his beard. He looks like a very small detective. I'd hire him."], ["Norb", "There's a packing slip in it."], ["Norb", "\"QUANTITY: THIRTY FOUR. SIZE: SEVEN AND THREE EIGHTHS.\" ALL of them? Who's a seven and three..."], ["Norb", "..."], ["Norb", "That's MY head."]]},
			{"at": "stevebox", "hint": "Thirty four hats have to be delivered somewhere. Check Regular Steve's mailbox.", "turn": true, "talk": [["Norb", "It's stuffed with order slips. For hats. Steve's only got the one head."], ["Norb", "And somebody's been at the names with a marker. Somebody with a lot of marker."]],
				"mini": "turns:slips", "then": [["Norb", "A bun, a badge, a child, a set of curlers. And they've all ordered the same hat."], ["Norb", "There's a stamp on the back of every one. Circuit Barn. KIRAN."], ["Norb", "You sold me out, Kiran. You sold my silhouette."]]}],
		"at": "@Kiran", "hint": "Have it out with Kiran at Circuit Barn.", "talk": [["Norb", "Thirty four fedoras, Kiran. Every one of them in my size."], ["Kiran", "I thought it was a trilby."], ["Norb", "MINE'S a trilby. Yours are fedoras."]],
		"q": ["You're building an army of MEs", "Everybody in town is getting one", "There's one man with a lot of heads"], "right": 1,
		"wrong": ["I couldn't feed them, man. I've seen you with a tender.", "", "Then I'd have given him a discount."],
		"after": [["Kiran", "Yeah. Okay. All thirty four. That's counting the gnome. It's a... theme. For a Tuesday."], ["Norb", "Who told you the size of my head?"], ["Kiran", "Your mom brought the hat in. In tissue paper. She stood right there while I measured it. She wouldn't let me put it down."], ["Norb", "...She said it was at the cleaner's."],
			["Kiran", "And I told them all, I can do your own size. They wanted yours."], ["Norb", "So there'll be thirty four of me. And there's only ONE chair."], ["Kiran", "Nobody wants to sit in your chair, man."]],
		"truth": "The whole town's bought a fedora, in seven and three eighths. That's MY size. Most of them won't be able to see.", "end": "Thirty four fedoras, and every one's signed for. The slip says: \"FOR THE BIG MOMENT. N.P. MUST NOT KNOW.\""},

	{"id": "pump", "from": 2, "title": "Pump Four", "lead": "The Gulp 'n' Go has pumps one, two and four. Dot says there's no pump four. Dot also says there's no pump three.",
		"stops": [
			{"at": "pump", "hint": "Count the pumps at the Gulp 'n' Go, on Gravy Boulevard.", "talk": [["Norb", "One. Two. And no three. You don't skip a number unless you're hiding a number."], ["Norb", "Somebody's shoveled a path around the back. You don't shovel a path to nothing.", "snow"], ["Norb", "There's a hose. It goes around the back of the building. Follow the hose, Norbert."]]},
			{"at": "pump4", "turn": true, "hint": "Follow the hose behind the Gulp 'n' Go.", "talk": [["Norb", "Pump four. It's real. It's got a smiley face on it, and it's the least happy thing I've ever seen."], ["Norb", "I'll just take a small sample. For science."]],
				"mini": "turns:sample",
				"then": [[null, "squeak"], ["Norb", "Norbert PLUNK... oh. OH. My voice is up here now. What have they done to me?"], ["Norb", "There's a coffee can behind the pump. It's full of string. Two hundred pieces, and nobody's CUT them. Every one's been untied."],
					["Norb", "\"SAVE FOR NEXT YEAR.\" It says that six times. The first five are crossed out."]]}],
		"at": "@Dot", "hint": "Confront Dot at the Gulp 'n' Go counter.", "talk": [["Dot", "There's no pump four."], [null, "squeak"], ["Norb", "Then what did I just breathe, Dot?"], ["Dot", "...Say that again."], [null, "squeak"], ["Norb", "This is a serious inquiry."],
			["Dot", "Fine. It's helium. You need a permit for helium. I don't have a permit for helium."], ["Norb", "Two hundred balloons. And I know what happens to them."]],
		"q": ["They lift something that weighs SIX POUNDS", "They're all still up there. WAITING.", "Somebody lets them go"], "right": 2,
		"wrong": ["What's six pounds, Norbert? ...No. Don't tell me. I'd have to order it.", "If they were, I'd be charging them for parking.", ""],
		"after": [["Dot", "Midnight, out by the pump. One at a time. They untie every one, so I can have my string back."], ["Norb", "Who does?"], ["Dot", "Whoever's turn it is. They draw straws."], ["Norb", "Who buys two hundred balloons, and lets them all go?"], ["Dot", "People with a party, and no guest."],
			["Norb", "What kind of a person doesn't show up to two hundred balloons?"], ["Dot", "..."], ["Dot", "There's no pump four."]],
		"truth": "Bootleg helium, for two hundred balloons a year. Somebody unties them all at midnight, and gives Dot her string back.", "end": "Two hundred balloons a year. Billed to the bingo hall. Order name: N.P."},

	{"id": "mayor", "from": 2, "title": "The Mayor Never Turns Around", "lead": "Four terms. Never blinked. Never once been photographed from the side.",
		"stops": [
			{"at": "mayor", "hint": "He's in the town square, by the statue. He's always in the town square.", "talk": [["Norb", "Mr. Mayor. Norbert Plunkett, independent press. A question about the potholes."], ["Norb", "...No comment. Typical."], ["Norb", "He's got two inches of snow on his head, and he hasn't brushed it off. That's discipline.", "snow"], ["Norb", "Nobody's ever seen the back of him. That's not normal. Everybody's got a back."]],
				"mini": "turns:mayor", "then": [["Norb", "Sir, there's a bird on you."], ["Norb", "He's not even flinching. What do they TRAIN these people on?"]]},
			{"at": "cv_hall_fountain", "hint": "The Post's box is empty. It went fast. Somebody's left one on the fountain, in front of City Hall. That's on Biscuit Street. It's the first thing downtown, after Fork Lane.", "find": {"kind": "photo", "title": "THE PUDDING POST, PAGE ONE", "ask": "\"MAYOR WINS FOURTH TERM.\" Something about him isn't right. What is it?", "clue": 2,
				"things": [["tree", 4.6, -1.8, "A tree. In the background.", "It's leaning in. It wants to be in the paper. I understand that."], ["bench", -3.0, -1.2, "A bench.", "He never sits. I've got that written down. But it isn't the bench."],
					["mayor", 2.6, -0.6, "The mayor. All of him. There's something on his shoe.", "A price sticker. \"$14.99\". The man's been MARKED DOWN."], ["bin", 0.4, -0.4, "A trash can.", "It's full of other candidates' flyers. That's just politics."],
					["newsbox", -4.6, 0.3, "A newspaper box.", "It's a picture of the box, IN the box. Don't look at it too long."]],
				"folk": [["Sheriff Buckley", -1.4, 0.4, "The Sheriff. Clapping.", "He's holding the mayor up. No. He's... no, he's just close."]]}, "talk": [["Norb", "\"MAYOR WINS FOURTH TERM. DECLINES TO TURN AROUND.\""], ["Norb", "\"Voters praise his calm.\" There's a photo. There's a price sticker on his shoe."]]},
			{"at": "microfilm", "hint": "Look him up on the library's microfilm.", "talk": [["Norb", "1996. \"MAYOR DOBBS STEPS OUT FOR LUNCH.\" And then... nothing. No \"MAYOR DOBBS RETURNS FROM LUNCH\"."], ["Norb", "That's a LONG lunch."]]}],
		"at": "@Sheriff Buckley", "hint": "Take it to the Sheriff.", "talk": [["Norb", "Dale. It's about the mayor. You'd better sit down."], ["Sheriff Buckley", "I'm sitting down."], ["Norb", "Good. Stay there."]],
		"q": ["He's a lizard, side on", "He's just very thin", "He's made of cardboard"], "right": 2,
		"wrong": ["We checked. No tail.", "He IS thin. That's the job, son, it's stressful.", ""],
		"after": [["Sheriff Buckley", "...Close the door."], [null, "door"], ["Sheriff Buckley", "Dobbs went for a sandwich in '96. We put the cutout up so nobody'd worry. Then he won."], ["Norb", "You let CARDBOARD run the town?"],
			["Sheriff Buckley", "Taxes went down. He's never raised his voice. He's polling at eighty percent, Norbert."], ["Norb", "...Honestly, I'd vote for him."], ["Sheriff Buckley", "You did. Twice."]],
		"truth": "The mayor is a cardboard cutout. He's the best one they've ever had.", "end": "A calendar is taped to the mayor's back. One day is circled, every year. \"N.P. DAY. TRY AGAIN.\""},

	{"id": "book", "from": 3, "title": "The Book Nobody Returns", "lead": "One library book has been out for six years. Borrowed thirty one times. Never once on the shelf.",
		"stops": [
			{"at": "libshelf1", "hint": "Search the local shelf at the library, on Maple Street.", "talk": [["Norb", "There's a gap. A gap with a little sign. \"HOW TO THROW A SURPRISE\"... and the last word's been scratched out. There's one leg still sticking out. It could be a P."], ["Norb", "How to throw a surprise what?"]]},
			{"at": "copier", "turn": true, "hint": "There's whispering in the library's staff room, by the photocopier.", "find": {"kind": "listen", "title": "THE STAFF ROOM", "sign": "STAFF",
				"lines": [["SOMEBODY ELSE", "No, it isn't in. It hasn't been in for six years."], ["SOMEBODY", "The fellow with the mustache had it on Monday."], ["SOMEBODY", "Did you try the soup today?", false], ["SOMEBODY ELSE", "Then it was a lady with a bowling bag."], ["SOMEBODY", "I only got as far as step nine. I had to photocopy it."]]}, "talk": [["Norb", "A man with a mustache. A lady with a bowling bag. It's never the same person twice. He's very good."], ["Norb", "They've left five pages under the lid. And they've dropped them first. They're all out of order."], ["Norb", "It's a plan. I'll put it back together. I'm very good with string."]],
				"mini": "turns:steps",
				"then": [["Norb", "Pick a victim. Whisper. Lights out. LEAP. That's an ambush. They've got a book on how to do an ambush."], ["Norb", "What's \"CAKE\" code for? It can't just be cake."]]}],
		"at": "@Ms. Quill", "hint": "Ask Ms. Quill who has it.", "talk": [["Ms. Quill", "We're closed, Mr. Plunkett. It's Christmas Day.", "xmas"], ["Norb", "You're here.", "xmas"], ["Ms. Quill", "I'm not here either. Wipe your feet.", "xmas"], ["Norb", "Who has the book, Ms. Quill?"], ["Ms. Quill", "Library records are private, Mr. Plunkett."], ["Norb", "Blink if I'm right."]],
		"q": ["ONE man, with thirty one disguises", "Everybody", "The book has itself"], "right": 1,
		"wrong": ["He'd need a great many coats, Mr. Plunkett.", "", "That's rather good. No."],
		"after": [["Ms. Quill", "...It's been around the whole town. Twice."], ["Norb", "Even the Sheriff?"], ["Ms. Quill", "In March. He cried at step four."], ["Norb", "They're ALL reading it. Then it takes a whole town to throw one. A surprise what, Ms. Quill?"], ["Ms. Quill", "I couldn't say, Mr. Plunkett. It's been scratched out."], ["Norb", "Then I'll do it by ELIMINATION."]],
		"encore": {"mini": "turns:word", "then": [["Norb", "A surprise COUP, Ms. Quill! With CATERING!"], ["Ms. Quill", "Shh."], ["Norb", "...Is it a good book?"], ["Ms. Quill", "It's a little hopeful."]]},
		"truth": "The whole town is passing around one book. In secret. Smiling.", "end": "\"How To Throw A Surprise ____\". There's a name inside the cover, in pencil: N.P."},

	{"id": "numbers", "from": 3, "title": "The Numbers Station", "lead": "Every morning at six, a voice on the radio reads out numbers. \"Seven. Nine. Four. Eggs. Milk. Four.\"",
		"stops": [
			{"at": "tapes", "hint": "Circuit Barn sells blank tapes, east on Maple Street, past the square. Some of them aren't.", "talk": [["Norb", "Tape forty one. Not blank. \"Seven. Nine. Four. Eggs. Milk.\" It's a woman. She sounds... disappointed."], ["Norb", "And a sound behind her. A little clink. Porcelain. Like somebody dusting a gnome."]]},
			{"at": "idaboard", "hint": "Get a look at Mrs. Hendershot's board. Her house is next to yours, and the back room's where she keeps it.", "talk": [["Norb", "A microphone. A sixty foot antenna, disguised as a clothesline. And a code book. \"EGGS. MILK. PRUNES.\""], ["Norb", "Prunes. What does PRUNES mean? Is that a city?"], ["Norb", "And here's yesterday's, on the pad. \"CANDLES. THIRTY FOUR.\" Thirty four WHAT? Besides candles?"], ["Norb", "There's a little card tucked in. \"DOT. BY EIGHT, PLEASE.\" She's got a contact."], ["Norb", "And the microphone's still on. I could put in a word of my own. One word. And see where it turns up."]],
				"mini": "turns:voice", "turn": true, "cast": true, "then": [["Norb", "It's gone out. MARSHMALLOWS. Whoever's taking orders from this thing, they'll be taking that one."]]},
			{"at": "@Dot", "once": true, "hint": "\"DOT. BY EIGHT, PLEASE.\" Go and see what her contact does with the message. The Gulp 'n' Go.", "talk": [["Norb", "Fourteen paper bags. In a row. And every one of them's the same. Eggs, milk, prunes. And... MARSHMALLOWS."], ["Dot", "That's a new one. I had to go up to the attic. The phone hasn't stopped, hon."], ["Norb", "I did that. I did that with one word. Who are they all for?"], ["Dot", "It's just the pickup. One's Olmstead. One's both Pams."], ["Norb", "They've all had the same orders."], ["Dot", "They've all got the same radio."], ["Norb", "Mr. Olmstead's got prunes sticking out of his COAT, Dot. Does he like prunes?"], ["Dot", "I don't believe anybody does. They keep getting them, though."]]}],
		"at": "@Mrs. Hendershot", "hint": "Confront Mrs. Hendershot, next door.", "talk": [["Mrs. Hendershot", "I was out in the yard, Norbert, and I heard myself on the radio. I wanted marshmallows."], ["Norb", "...How was I?"], ["Mrs. Hendershot", "You slouched."], ["Norb", "I know what the numbers are. And I know how many people are listening."]],
		"q": ["Those are LAUNCH codes. For the big one", "It's your shopping. They all COPY it", "It's my weight, over time"], "right": 1,
		"wrong": ["Launch what? I can't even launch the dog.", "", "Those numbers don't go that high."],
		"after": [["Mrs. Hendershot", "I only read it out for Dot. I don't care for the telephone. It's tapped."], ["Norb", "By who?"], ["Mrs. Hendershot", "By me. I know what goes on."], ["Norb", "Fourteen houses, Ida. If you say eggs, they have eggs. You're the most powerful woman in Ohio."],
			["Mrs. Hendershot", "Well, I do say a sensible list. ...What about the prunes?"], ["Norb", "They've got CLOSETS full. They think you know something."], ["Mrs. Hendershot", "I can't stand prunes. I had a cold, in 1988. I was asking for spoons."], ["Norb", "So why do you still say it?"], ["Mrs. Hendershot", "Dot kept sending them. I thought she needed to get rid of them."],
			["Norb", "Thirty years. Fourteen houses. And nobody wanted to be rude."], ["Norb", "And yesterday? \"Candles. Thirty four.\" What in this town is THIRTY FOUR?"], ["Mrs. Hendershot", "...Did I say that on the air?"], ["Mrs. Hendershot", "How old are you now, Norbert?"], ["Norb", "Don't change the subject."]],
		"truth": "It's her groceries, and fourteen houses buy whatever she says. They've been eating prunes since 1988. It was meant to be spoons.", "end": "Yesterday's broadcast ended with: \"Candles. Thirty four. Tell nobody.\" And fourteen people wrote it down."},

	{"id": "birds", "from": 2, "title": "The Pigeon Is Watching", "lead": "Birds aren't real. I've said it for years. But this one's not even trying.",
		"stops": [
			{"at": "pigeon", "hint": "Take a look at the pigeon in the town square. He's been there since spring.", "talk": [["Norb", "Hello, \"bird\". Nice \"feathers\"."], ["Norb", "There's snow all over this square. There isn't any on him. He's melted it.", "snow"], ["Norb", "It's got a screw in its neck. It's humming. It's got a sticker that says \"IF FOUND, DON'T\"."], ["Norb", "And there's a little counter under the wing. \"FLIGHTS SINCE MARCH: 4.\" Four? I've had COLDS that got out more."]]},
			{"at": "parts", "hint": "Somebody bought those parts at Circuit Barn.", "talk": [["Norb", "Tiny motors. Sold out. Tiny cameras. Sold out. Bag of feathers, HALF PRICE?"], ["Kiran", "Those are for... crafts."], ["Norb", "What KIND of crafts, Kiran? AIRCRAFTS?"], ["Norb", "There's a note on the register. \"GERALD ONLY FLIES WHEN HE GOES OUT. HE FOLLOWS THE HAT. HE STOPS AT THE BASEMENT.\" When WHO goes out?"], ["Kiran", "...Do you need a bag for that note, man?"]]}],
		"at": "@Kiran", "hint": "Put it to Kiran.", "talk": [["Norb", "Say it. Say what we both know about birds."], ["Kiran", "Okay. ONE bird. I built it. His name's Gerald."], ["Norb", "And he's following somebody. Don't tell me who. I'll work it out."]],
		"doubt": {"mini": "turns:gerald", "then": [["Kiran", "So who've you got, man?"], ["Norb", "I had six people, and I crossed out five. That's just not enough people."]]},
		"q": ["The mayor. He never moves.", "The goose. It knows what it did.", "Some poor man who never goes out"], "right": 2,
		"wrong": ["Gerald would fall asleep, man. He's a drone. He'd still find a way.", "I'm not putting a camera near that goose. It'd want to DIRECT.", ""],
		"after": [["Kiran", "...Yeah. Yeah, man. Some guy."], ["Norb", "And who's paying for this?"], ["Kiran", "They all chipped in. They just like to know when he leaves the house."], ["Norb", "How often do you charge it?"], ["Kiran", "The battery lasts a day. I haven't charged it since March."],
			["Norb", "That poor man. Doesn't he have any friends?"], ["Kiran", "He's got a ton of friends. They built him a bird."], ["Norb", "Well, somebody should tell him."], ["Kiran", "...Yeah. Somebody should."]],
		"truth": "Most birds are real. Gerald isn't. He's waiting for some poor man to go outside.", "end": "Gerald's flight log: \"N.P. HAS NOT LEFT. N.P. HAS NOT LEFT. N.P. HAS NOT LEFT.\""},

	{"id": "ducks", "from": 3, "title": "Where The Ducks Went", "lead": "One spring there were forty ducks on that pond. Then one night, no ducks. The Sheriff wrote \"MIGRATED (GAS)\".",
		"stops": [
			{"at": "duckpond", "hint": "Take a sample from the duck pond, in the park between the streets.", "talk": [["Norb", "Hm. Blue. Bluer than a pond should be. And it's... bubbling."], ["Norb", "I'm going to taste the pond."], ["Norb", "I've made a mistake. A delicious mistake."]]},
			{"at": "cooler", "hint": "You've tasted that blue before. The Gulp 'n' Go has a whole cooler of it.", "find": {"kind": "photo", "title": "THE POND, THE DAY BEFORE", "ask": "What's in this picture that has no business near a pond?", "clue": 3,
				"things": [["tree", -4.6, -1.8, "A tree.", "It's a tree. It's allowed."], ["bench", -2.4, -0.9, "A bench. Nobody on it.", "Nobody's on it. Nobody's EVER on it. That's another case."],
					["bin", 3.1, -1.2, "A trash can.", "Trash goes IN it. That's how they work."], ["cooler", 1.0, -1.7, "Is that a soda cooler?", "A soda cooler. In a park. And there's a pipe. It goes to the pond."],
					["birdbath", 4.4, 0.5, "A birdbath.", "It's got a bird's name on it. It checks out."], ["bush", -0.6, 0.7, "A bush.", "I've BEEN in that bush. It's clean."]],
				"folk": [["Dot", -3.4, 0.9, "Dot. On her break.", "She's allowed a break. Is she? She's never had one."]]}, "talk": [["Norb", "\"Blue. Now with more Blue.\" It's the same. Same fizz. Same regret."], ["Norb", "Which means there's a pipe. And the ducks would want somewhere high. Somewhere with real water."]]},
			{"at": "watertower", "hint": "Listen at the water tower, in the lot east of the bowling alley.", "talk": [["Norb", "Shh. Listen."], [null, "squeak"], ["Norb", "QUACKING. They're up there. All forty of them. They've got a deck."], ["Norb", "And they're wearing hats. Little pointy hats. Every last one. It's a cult."]]}],
		"at": "@Dot", "hint": "Ask Dot why the ducks left.", "talk": [["Norb", "I found the ducks, Dot."], ["Dot", "What ducks."], ["Norb", "EXACTLY."]],
		"q": ["They were abducted", "The pond is soda", "They quacked under the pressure"], "right": 1,
		"wrong": ["Aliens don't want ducks. I asked. ...I mean, I'd guess.", "", "You've been saving that one up."],
		"after": [["Dot", "Slush machine's got to drain somewhere."], ["Norb", "You drained it into the pond?"], ["Dot", "The ducks loved it. Nobody in this town slept for a week. They moved up the tower for their health."], ["Norb", "And the hats?"], ["Dot", "Somebody bought two hundred. Ducks got the spares."]],
		"truth": "The pond is mostly Blue. The ducks live in the water tower now. They're doing great.", "end": "Forty ducks. Forty tiny pointed paper hats. With elastic."},

	{"id": "bingo", "from": 7, "title": "Bingo Is Canceled", "lead": "The bingo hall's been shut for six years. \"NUMBERS MISSING\". Which numbers?",
		"stops": [
			{"at": "bingodoor", "hint": "Try the bingo hall, on Gravy Boulevard, east of the lanes.", "talk": [["Norb", "Locked. Curtains shut. But there's glitter under the door."], ["Norb", "Nobody has glitter by accident. Well. Everybody has glitter by accident. That's how glitter works."], ["Norb", "And there's a boot print in it. Size twelve. He's tried to wipe his feet. He's just given it a glow."], ["Norb", "So it's a burglar. With big feet. And he sparkles."]]},
			{"at": "swampfile", "turn": true, "hint": "There must have been a police report. The Sheriff's filing cabinet, on Maple Street.", "talk": [["Norb", "Bingo, bingo... \"STOLEN: ONE NUMBER THREE. ONE NUMBER FOUR. SUSPECT: SWAMP GAS.\""], ["Norb", "\"DOOR LOCKED. NO SIGN OF A BREAK-IN. REPORTED ON MONDAY. STOLEN ON WEDNESDAY.\""], ["Norb", "That's very fast police work."], ["Sheriff Buckley", "We like to stay ahead of it, son."], ["Norb", "A three and a four. Then there's no thirteen. There's no forty. That's most of the forties, Dale. He's not robbing a bingo. He's robbing arithmetic."], ["Sheriff Buckley", "That's a good theory. I'd stay on that one."], ["Norb", "Don't go anywhere, Dale. I need somebody official to WATCH me do this."]],
				"mini": "turns:bingo",
				"then": [["Norb", "...Dale."], ["Sheriff Buckley", "Norbert."], ["Norb", "You robbed the bingo."], ["Sheriff Buckley", "I'd want to see some evidence for that."], ["Norb", "You TYPED it."]]}],
		"at": "@Sheriff Buckley", "hint": "Tell the Sheriff what happened to the numbers.", "talk": [["Sheriff Buckley", "You've got that look again, son."], ["Norb", "I know who, Dale. You know I know who. Now I want to know what they're for."], ["Norb", "First it's the bingo. Then I got to thinking. There's no pump three. When did you last see a four o'clock bus? They're coming off one at a time. It's been going on for years."], ["Sheriff Buckley", "Keep going, son. This is better than mine."]],
		"q": ["A date. The third of April.", "Somebody needed a big 34", "The end. They're canceling the numbers"], "right": 1,
		"wrong": ["What happens on the third of April?", "", "I'd miss the sevens."],
		"after": [["Sheriff Buckley", "...You worked that out all by yourself?"], ["Norb", "It's a code. Three. Four. It's how many of them there are. Thirty four members. Meeting in secret. In a hall full of glitter."], ["Sheriff Buckley", "Yep. You got us, Norbert."], ["Norb", "...US?"], ["Sheriff Buckley", "Swamp gas."]],
		"truth": "The Sheriff took the 3 and the 4. He wrote it up two days early, so he wouldn't forget. He won't say what they're for. He winked.", "end": "The bingo hall has a sign inside, turned to face the wall. It's six feet wide. It ends in \"!\""},

	{"id": "falls", "since": "busride", "title": "The Falls Are Off", "lead": "The town's named after a waterfall. It's four feet tall, and a sign says it closes at nine.",
		"stops": [
			{"at": "@Ranger Pip", "place": "east", "hint": "Ask the ranger at The Falls Experience, on Route 9.", "talk": [["Norb", "Ranger. Your waterfall turns off at nine."], ["Ranger Pip", "All waterfalls turn off at nine. That's just science."], ["Norb", "Niagara doesn't."], ["Ranger Pip", "Niagara's got funding."]]},
			{"at": "binoculars", "place": "east", "hint": "The pay binoculars, up by the falls. The sign says they shut at nine at night. I want to SEE that.", "hours": [20.9, 23.9], "wait": 21.0, "early": "Rocks. Water. A duck. Hello, duck. It says it shuts at nine. I want to see it shut.", "talk": [["Norb", "Nine o'clock. Twenty five cents. Rocks. Water. A duck."], [null, "squeak"], ["Norb", "It's stopped. It's gone drip. The duck's looking at his watch."], ["Norb", "Wait. Zoom in. There's a faucet. Behind the rocks. There's a faucet on the waterfall."]]},
			{"at": "hosereel", "place": "east", "hint": "Go around the east end of the water, and look behind the rocks.", "talk": [["Norb", "A garden hose. Green. Two inches. It goes all the way back to town."], ["Norb", "There's a label. Somebody's scratched the name off. They've left \"PLEASE STOP ASKING\"."], ["Norb", "And there's a drip on the end. It's very slightly blue."]]}],
		"at": "@Dot", "hint": "There's only one place in town that sells anything blue. Have a word with Dot at the Gulp 'n' Go.", "talk": [["Norb", "Pudding Falls, Dot. What's it made of?"], ["Dot", "Water."], ["Norb", "Whose water, Dot?"]],
		"q": ["Yours. It's a hose.", "Nobody's. It's a hologram.", "It's Blue."], "right": 0,
		"wrong": ["", "It gets you wet, Norbert.", "That's the pond. Don't mix them up. Really. Don't mix them."],
		"after": [["Dot", "River dried up in '62. A town called Pudding Falls, with no falls. What's that leave us?"], ["Norb", "Pudding."], ["Dot", "Pudding. So my dad ran a hose out. And I keep it running. Fourteen dollars a month."], ["Norb", "You pay for the falls?"], ["Dot", "People like something to look at. Tell anyone and I'll deny it. I'll deny you."]],
		"truth": "The falls are a garden hose. Dot pays the bill, and doesn't want thanking.", "end": "The hose is booked for a Tuesday. \"SWITCH FROM WATER TO HONEY MUSTARD, 8 PM. FOR N.P.\""},

	{"id": "hole9", "since": "busride", "title": "Hole Nine", "lead": "Forty years. Eighteen thousand games. Nobody's ever finished hole nine.",
		"stops": [
			{"at": "@Carl", "place": "east", "hint": "Ask Carl, in the golf hut at Putt-ing Falls on Route 9.", "talk": [["Norb", "Hole nine. What's the prize?"], ["Carl", "Don't know. Nobody's won it."], ["Norb", "What happens to the balls, Carl?"], ["Carl", "Clown gets 'em."]]},
			{"at": "clown", "place": "east", "hint": "Play hole nine.", "talk": [["Norb", "Just you and me, Chuckles."]],
				"mini": "turns:putt",
				"then": [["Norb", "It went in! It's... still rolling. I can still hear it."], ["Norb", "It's been a full minute. That's a chute. I'll send another one down. With a note on it. \"WHO'S THERE?\""], [null, "whoosh"], [null, "squeak"], ["Norb", "He SPIT it out. It's come back up. There's an answer. It's typed."], ["Norb", "\"NOBODY. WE DO NOT HAVE FOUR THOUSAND GOLF BALLS.\" ...It's been stamped. In beige."]]},
			{"at": "golfprizes", "place": "east", "hint": "Check the prize shelf in the golf hut.", "talk": [["Norb", "Hole nine's prize. A box. Wrapped. With a ribbon."], ["Norb", "And a note: \"ALREADY CLAIMED\". By who? I only won it just NOW!"]]}],
		"at": "@Carl", "place": "east", "hint": "Tell Carl where the balls go. It's on the stamp.", "talk": [["Carl", "Well? Where do they go?"], ["Norb", "Down to the men in beige. They wrote to say they haven't got four THOUSAND of them. So that's how many they've got."], ["Carl", "What do they want with 'em?"]],
		"q": ["They're building one BIG one", "They don't know how to give them back", "It's a code. It's in the DIMPLES"], "right": 1,
		"wrong": ["We'd have heard it roll.", "", "I've read a few. They say \"Carl's\"."],
		"after": [["Carl", "...Fella in a tan suit brings me fifty a month. \"For the balls.\" He can't look at me."], ["Norb", "They kept the first one, and it got awkward. And then it was four thousand."], ["Carl", "Forty years."], ["Carl", "I'd have just taken 'em back."], ["Norb", "Do you want me to go down there and tell them?"], ["Carl", "Nah. I'll write it on the next ball."]],
		"truth": "Hole nine drains into the Bureau. It's the most powerful office in the country, and it's too SHY to say sorry to Carl.", "end": "The prize box rattles. One party hat, extra large. The tag says: \"HOLD FOR N.P.\""},

	{"id": "drivein", "since": "busride", "title": "Now Showing: ???", "lead": "The drive-in plays the same movie, every single night. And every single night, they sell ONE ticket. So who's it for?",
		"stops": [
			{"at": "screen", "place": "east", "hint": "Watch the movie at the Starlite Drive-In, on Route 9.", "talk": [["Norb", "It's a man. A round man. In a bathtub. With a colander on his head."], ["Norb", "Strong jaw. Kind eyes. Who IS this handsome..."], ["Norb", "...That's me. That's me when I was nine. That's eight FEET of me!"]]},
			{"at": "projector", "place": "east", "hint": "Get into the projection booth.", "talk": [["Norb", "The can says \"N.P., THE EARLY YEARS. REEL ONE OF NINE.\""], ["Norb", "Nine reels? I didn't DO nine reels of things!"], ["Norb", "And there's a window. The whole lot's weeds. Except one bare patch, right in the middle. Somebody parks there every night. It's the size of a car."], ["Norb", "There's a cracker in it. I know that cracker. That's one of Mom's GOOD crackers."]]},
			{"at": "momcar", "place": "pudding", "once": true, "hint": "A bare patch the size of a car, and one of Mom's good crackers. Take a look at Mom's car. It's outside the house.", "talk": [["Norb", "There's a blanket on the front seat. There's half a sleeve of crackers. I KNEW it. She's been delivering the film."], ["Norb", "And the visor's full of little stubs. \"STARLITE. ADMIT ONE.\" That's March. That's all of March. That's April."], ["Norb", "...You don't need a ticket for a delivery."]]}],
		"at": "@Mom", "hint": "Ask Mom about the home movies.", "talk": [["Norb", "Mother. Where's the home movie box?"], ["Mom", "Which one, hon?"], ["Norb", "The one with the bathtub."], ["Mom", "Oh, Kiran's cleaning them up for me. He has to test them on something."], ["Norb", "On a FORTY FOOT SCREEN? For WHO?"]],
		"q": ["You sold my childhood to Hollywood", "There's a second Norbert", "You go and watch it every night"], "right": 2,
		"wrong": ["I tried, hon. They had notes.", "Oh, honey. One was plenty.", ""],
		"after": [["Mom", "Not when it's windy, sweetie. The screen flaps."], ["Norb", "It's ME, Mother. I'm right downstairs. You can see me for free."], ["Mom", "I know, hon. But there's a part, right after the colander. You look straight at the camera, and you wave."],
			["Norb", "That's it? You drive out there for a wave?"], ["Mom", "It's a very good one. You use both arms."], ["Norb", "I could wave. I've still got both arms. I could do mornings."], ["Mom", "That'd be nice, honey."], ["Norb", "What's in reel nine, Mother?"], ["Mom", "...Nothing, hon. Stand up straight."]],
		"truth": "It's Mom's home movies, and it's Mom's ticket. She goes for the part where I wave.", "end": "The last can's sealed with tape. \"REEL NINE. PLAY AFTER THE CANDLES.\""},

	{"id": "truthcon", "since": "busride", "title": "The Other TruthHounds", "lead": "TruthCon's at The Restless Inn. And they're holding a lookalike contest. For me.",
		"stops": [
			{"at": "@Desmond", "place": "east", "hint": "Sign in at the front desk of The Restless Inn, on Route 9.", "talk": [["Desmond", "Name for the badge?"], ["Norb", "TruthHound_88. THE TruthHound_88."], ["Desmond", "I've already given out four of those."], ["Norb", "Four?"], ["Desmond", "One of them had a better hat."]]},
			{"at": "constage", "place": "east", "hint": "Enter the contest. The stage is at the back of The Pudding Room.", "talk": [["Norb", "Ladies and gentlemen. Prepare to be... reminded of me."]],
				"mini": "turns:tillery",
				"then": [[null, "go:Desmond:Norb"], ["Desmond", "And in THIRD place... number six!"], ["Norb", "THIRD? I'm HIM!"], ["Desmond", "The judges didn't believe the walk."]]},
			{"at": "mannequin", "place": "east", "hint": "Inspect the second-place mannequin.", "talk": [["Norb", "Second place. Beaten by a dummy. And it's got better posture."], ["Norb", "There's a sign-up sheet in its pocket. Forty names. That's half of Maple Street. \"BRING YOUR OWN HAT.\""], ["Norb", "And under \"REASON FOR ENTERING\", they've ALL put the same thing. \"Tuesday.\""]]}],
		"at": "@Desmond", "place": "east", "hint": "Ask Desmond who won. And why.", "talk": [["Norb", "Who took first place, Desmond?"], ["Desmond", "G. Tillery. Very moving. He did the sigh."], ["Norb", "Why's the whole town entering a contest to be ME?"]],
		"q": ["They want to REPLACE me, one part at a time", "They're all getting READY for something", "I'm just that handsome"], "right": 1,
		"wrong": ["Then they'd have to go down there. Nobody wants to go down there.", "", "...Third place, sir."],
		"after": [["Desmond", "It's for a... thing. On a Tuesday. We've all got to be able to do the voice."], ["Norb", "What voice?"], ["Desmond", "\"Well, actually.\""], ["Norb", "I don't sound like that."], ["Desmond", "\"I don't SOUND like that.\""], ["Norb", "Stop it."], ["Desmond", "\"Stop it.\" See, I'd have given myself second."]],
		"truth": "Everybody in town can do an impression of me. They've been rehearsing.", "end": "Page two of the rules: \"WHEN THE LIGHTS COME ON, EVERYONE SHOUTS TOGETHER.\""},

	{"id": "room6", "since": "busride", "title": "Room 6", "lead": "Brad's car has been outside the motel for a month. What's a debunker doing on Route 9 every night?",
		"stops": [
			{"at": "bradcar9", "place": "east", "hint": "Brad's yellow hatchback is outside The Restless Inn, on Route 9.", "talk": [["Norb", "Brad's car. Parking slip: Room 6. A blanket. Sixteen empty batteries. And a book: \"So You've Seen A Light\"."], ["Norb", "Research, Brad? Know thy enemy?"]]},
			{"at": "room6", "place": "east", "hint": "Room 6. The curtains are shut, and somebody's talking. Get an ear to the door, and then knock.", "cast": true, "find": {"kind": "listen", "title": "ROOM 6", "sign": "6",
				"lines": [["SOMEBODY", "Day thirty one. I'm out of towels."], ["THE TV", "...and THAT'S how you grout.", false], ["SOMEBODY", "It's got to come back. It came back for everybody else."], ["THE ICE", "Clunk.", false], ["SOMEBODY", "Was that the door? I'm not in. I'm NOT IN."]]}, "talk": [["Norb", "Room service."], ["Brad", "I didn't order anything."], ["Norb", "It's... tenders."], ["Brad", "...What kind?"], ["Norb", "DINO."], ["Brad", "Hang on. Hang on, I'm coming."]]},
			{"at": "bradcam", "place": "east", "hint": "Look around Brad's room.", "talk": [["Norb", "A camera. Pointed at the sky. Six hundred hours of sky."], ["Brad", "Dude. Where are the tenders?"], ["Norb", "There are no tenders, Brad. There never were. What's all this?"]]}],
		"at": "@Brad", "place": "east", "hint": "Ask Brad what he's doing here.", "talk": [["Brad", "It's for a video. It's a bit. It's a debunking bit."]],
		"q": ["You're a spy for the Bureau", "You're behind on rent", "You believe"], "right": 2,
		"wrong": ["I sent them my resume. They sent back a sticker.", "I mean, yeah. But that's not why.", ""],
		"after": [["Brad", "...I was nine. It was right over the fork. It was so BRIGHT, man."], ["Brad", "I told everybody at school. They laughed for a year. So I figured, next time... I'd be the one laughing first."], ["Norb", "Forty thousand subscribers."], ["Brad", "And every night I'm out here, looking for it. Don't tell anyone."],
			["Norb", "Brad. The string work on this board."], ["Brad", "Yeah?"], ["Norb", "It's excellent."], ["Brad", "...Thanks, man."]],
		"truth": "Brad saw a light when he was nine. He's been looking for it ever since. I told nobody. I'm telling my file.", "end": "Brad's logbook, last page. \"3:12 AM. LIGHT OVER THE FORK. It was just Norbert, with a flashlight. I waved. He didn't see.\""},

	{"id": "trilby", "from": 4, "title": "Whose Hat Is This?", "lead": "I've worn this hat since I was nine. I found it on a hook in the basement. I never asked whose hook.",
		"stops": [
			{"at": "@Reginald", "place": "mall", "hint": "Lids & Lords, at Pudding Plaza. The Number 9 bus goes there too.", "talk": [["Reginald", "Good afternoon, sir. May I interest sir in... oh. Oh, my."], ["Norb", "It's a trilby. The brim's narrow. Don't start."], ["Reginald", "I know what it is, sir. I made it."]]},
			{"at": "hatscale", "place": "mall", "hint": "Put the hat on the brim scale.", "talk": [["Norb", "Easy. Easy. Don't look at my hair. Nobody's seen my hair since Tuesday."]],
				"mini": "handson:brim",
				"then": [["Norb", "It's real. It's a real one. I've had grown men on the internet tell me it was a costume."], ["Reginald", "There's only one like it, sir. The customer was very particular. He wanted room for wires."]]},
			{"at": "hatbook", "place": "mall", "hint": "Look him up in the sales ledger, on the shelf by the counter.", "talk": [["Norb", "\"1993. One trilby, charcoal. Sold to... W. PLUNKETT.\""], ["Norb", "W. ...Walt."], ["Norb", "Dad."]]}],
		"at": "@Reginald", "place": "mall", "hint": "Ask Reginald about the man who bought it.", "talk": [["Norb", "The man who bought this. What was he like?"], ["Reginald", "He explained radios to me for two hours, sir. I hadn't asked."]],
		"q": ["\"He sounds awful.\"", "\"That's my dad.\"", "\"He sounds AMAZING.\""], "right": 1,
		"wrong": ["A little, sir. I rather looked forward to it.", "", "He was, sir. But who WAS he?"],
		"after": [["Reginald", "He said he had a boy at home, with a big head and a bigger brain. He bought it two sizes up."], ["Norb", "...It's always been loose."], ["Reginald", "So you'd grow into it, sir."], ["Norb", "It was loose in high school. It was loose when I was thirty."], ["Norb", "It's not loose now."]],
		"truth": "It's Dad's hat. He bought it two sizes up, so I'd grow into it.", "end": "There's a second line in the ledger, same day. \"ONE LADIES' HAT, BLUE. WILL COLLECT TOMORROW.\" Nobody ever collected it."},

	{"id": "tenderwar", "from": 4, "title": "The Tender War", "lead": "Two chicken stands. One food court. Seven years of war. And I'm the only man in the county qualified to judge.",
		"stops": [
			{"at": "@Tammy", "place": "mall", "hint": "Tammy's stand or Hank's stand, in the food court. Whoever I ask first, the other one's going to know.", "either": {"talk": [["Hank", "Don't you listen to her. You listen to me. Nuggets. No corners. No tears."], ["Norb", "What's wrong with tenders?"], ["Hank", "Nothing's wrong with them. ...How'd she look? Did she look all right?"], ["Norb", "I haven't been over there yet."], ["Hank", "Well, when you do, tell her the sauce was good today. Tell her I said it angry."]],
				"next": [["Tammy", "I saw you. You went to HIM first."], ["Norb", "He says the sauce was good today. He said it angry."], ["Tammy", "...He said that? Which sauce?"], ["Norb", "What's wrong with nuggets, ma'am?"], ["Tammy", "A nugget's a tender that gave up. Tell him I said that."]]}, "talk": [["Tammy", "Don't you look at him. You look at me. Tenders. Hand cut."], ["Norb", "What's wrong with nuggets?"], ["Tammy", "A nugget's a tender that gave up."]]},
			{"at": "@Hank", "place": "mall", "hint": "Talk to Hank at Nugget Nation. Keep your hands visible.", "talk": [["Hank", "Nugget's the perfect shape. No corners. No tears."], ["Norb", "She says you gave up."], ["Hank", "She say anything else? She say how she's doing?"], ["Norb", "...No."], ["Hank", "Tell her the sauce was good today. Tell her I said it angry."]]},
			{"at": "tenderbox", "place": "mall", "hint": "There's a delivery box, exactly halfway between them. Do a blind tasting.", "talk": [["Norb", "One tender. One nugget. One blindfold. I've trained my whole life for this. I've got the body for it."]],
				"mini": "handson:tasting",
				"then": [["Norb", "Pepper. Paprika. A hint of lemon. And the nugget's... pepper. Paprika. A hint of..."], ["Norb", "It's the SAME CHICKEN. It's the same box. It's been the same box for SEVEN YEARS."]]}],
		"at": "@Tammy", "place": "mall", "hint": "Confront Tammy. Bring the box.", "talk": [["Norb", "One supplier, Tammy. One recipe. Explain."], ["Tammy", "You keep your voice down."]],
		"q": ["You're both working for BIG CHICKEN", "You're the same person", "You're married"], "right": 2,
		"wrong": ["Hon, I'm a medium chicken at best.", "Have you SEEN his ankles?", ""],
		"after": [["Tammy", "Twenty six years in June."], ["Norb", "Then what's the war for?"], ["Tammy", "Nobody drives to a mall for lunch anymore. But folks'll cross a county to watch a fight."], [null, "go:Hank:Norb"], ["Hank", "We do the yelling at noon and at six. Saturdays, she throws a tray."], ["Tammy", "He ducks so beautiful."],
			["Norb", "I took SIDES, Tammy. I made a banner."], ["Hank", "It's a great banner."], ["Norb", "I'm keeping the banner."], ["Hank", "You doing anything at noon? My knee's gone. And somebody's got to get YELLED at."]],
		"encore": {"mini": "turns:trays", "then": [["Norb", "She MISSED me. Nearly every time. On purpose."], ["Tammy", "Twenty six years, hon. I've never hit him once."], ["Hank", "...Once."], ["Tammy", "That was our anniversary."]]},
		"truth": "Tammy and Hank are married. The war's just how they flirt, and how they pay the rent.", "end": "I've still got my banner. There's a label sewn in the corner. \"HAND WASH ONLY. LOVE, HANK.\" He'd made it for HER side."},

	{"id": "santa", "from": 4, "title": "He Never Left", "lead": "Santa's been at the mall since December. December 1993. What's he WAITING for?",
		"stops": [
			{"at": "@Santa", "place": "mall", "hint": "Santa's Grotto, at Pudding Plaza. Follow the smell of old candy canes.", "talk": [["Santa", "Ho. ...Ho."], ["Norb", "It's not Christmas.", "not xmas"], ["Santa", "It's always NEARLY Christmas.", "not xmas"],
				["Norb", "It's Christmas Eve. Shouldn't you be on a roof?", "eve"], ["Santa", "I've got one more to see first. Then I'll see about the roof.", "eve"],
				["Norb", "It's Christmas day. You've missed it. You're meant to be in bed.", "xmas"], ["Santa", "I've been saying it's nearly Christmas since 1993. It's a relief, kid.", "xmas"],
				 ["Norb", "Who are you really?"], ["Santa", "Depends. Are you going to sit, or are you going to hover?"]]},
			{"at": "santagifts", "place": "mall", "hint": "Check the tags on the presents.", "talk": [["Norb", "Every name in town. Brad. Kiran. Dot. All checked off."], ["Norb", "All but one. It's got a letter pinned to it, from 1993. In crayon. With a diagram."], ["Norb", "...I know that diagram."]]},
			{"at": "santacam", "place": "mall", "hint": "There's only one way to be sure. Have your picture taken.", "talk": [["Norb", "This is for the investigation."]],
				"mini": "handson:cheese",
				"then": [["Santa", "There he is. N. Plunkett. Last time, you got as far as the fountain."], ["Norb", "I was nine. The line was long. You were VERY LOUD."]]}],
		"at": "@Santa", "place": "mall", "hint": "Ask him why he's still here.", "talk": [["Norb", "Twenty five years, in that chair. Why?"]],
		"q": ["You're hiding from the IRS", "You're waiting for me", "You're stuck"], "right": 1,
		"wrong": ["Ho ho no. I file early.", "", "...That's also true. But no."],
		"after": [["Santa", "I tell every kid the same thing. Nobody goes home till everybody's had a turn."], ["Norb", "You could have just gone home."], ["Santa", "And break a promise? To a kid? In THIS hat?"], ["Santa", "So. What do you want for Christmas, Norbert?"], ["Norb", "...Batteries. Double A."], ["Santa", "And?"], ["Norb", "And somebody to talk to about it."], ["Santa", "Ho ho. Try UPSTAIRS, kid."],
			["Santa", "Merry Christmas, Norbert.", "xmas"], ["Norb", "...You said that at a very reasonable volume.", "xmas"], ["Santa", "I've had time to work on it.", "xmas"]],
		"truth": "He promised he'd stay till every kid had a turn. I was the last one.", "end": "He's checked my name off. Under it, in the same pen, there's one more. \"NICK.\" There's no Nick in this town. I've checked the phone book."},

	{"id": "highscore", "from": 4, "title": "M.O.M.", "lead": "Every machine at the arcade's got the same high score. Three letters. M, O, M. It's an acronym. It's ALWAYS an acronym.",
		"stops": [
			{"at": "cab0", "place": "mall", "hint": "Quarter Life, the arcade at Pudding Plaza. Play Gnome Invaders.", "talk": [["Norb", "Nine million, nine hundred and ninety nine thousand. That's not possible. Stand back. I'm a professional."]], "mini": "invaders", "then": [["Norb", "I've played this for twenty years. And I'm not even in the top ten. The top ten's all M.O.M. And then there's one D.A.D. FOUR HUNDRED points."]]},
			{"at": "prizes", "place": "mall", "hint": "Check the ticket book on the prize counter.", "talk": [["Norb", "\"M.O.M. Four million tickets. SAVING UP.\""], ["Norb", "Ministry Of Machines. Masters Of Mankind. MOLES. Of. MARS."], ["Norb", "And they come in every Monday. With a casserole."]]},
			{"at": "glampic", "place": "mall", "hint": "Somebody must have a photo of the champion. Try Glamour Zone, next door.", "talk": [["Norb", "Mother. 1989. And on her jacket, in rhinestones..."], ["Norb", "\"GNOME INVADERS. COUNTY CHAMPION.\""], ["Norb", "No."], ["Norb", "NO."]]}],
		"at": "@Mom", "hint": "Ask Mom what M.O.M. stands for.", "talk": [["Norb", "Mother. What does M, O, M stand for?"], ["Mom", "...It's just me, hon."]],
		"q": ["Ministry Of Machines?", "You CHEATED. On the gnomes. There's a trick to it", "You're the greatest player who ever lived"], "right": 2,
		"wrong": ["That sounds tiring, sweetie.", "On gnomes? What would your grandmother say?", ""],
		"after": [["Mom", "Oh, it's only something to do with my hands."], ["Norb", "NINE MILLION, Mother."], ["Mom", "You get into a rhythm. It's like shelling peas."], ["Norb", "You told me video games would ROT my brain."], ["Mom", "Well, you weren't very good at them, honey. I didn't want you to get hurt."]],
		"truth": "Mom's the greatest Gnome Invaders player in the county. Possibly in the world.", "end": "She's cashed in every one. Four million tickets. \"ONE MIRROR BALL. THIRTY FOUR PARTY HORNS. N.P.\""},

	{"id": "solder", "from": 7, "title": "Where Dad Went", "lead": "Dad went out for solder in 1994. \"Back in five.\" I've searched the sky ever since. Should've checked the receipts.",
		"stops": [
			{"at": "workbench", "place": "basement", "hint": "Start at Dad's workbench. It's in the basement, by the washing machine.", "talk": [["Norb", "Dad's bench. Nobody's moved a thing. Half a radio. And a list."], ["Norb", "\"SOLDER. MILK. BACK IN FIVE. LOVE, W.\""], ["Norb", "This radio's got my name on it. He was fixing MY radio."]]},
			{"at": "@Kiran", "hint": "Ask Kiran where you'd buy solder in 1994.", "talk": [["Norb", "Kiran. It's 1994. You need solder. Where do you go?"], ["Kiran", "Circuit Hut, man. At Pudding Plaza. Everybody did, till it shut."], ["Norb", "When did it shut?"], ["Kiran", "The sign says \"back in five minutes\". So... technically? It hasn't."], ["Kiran", "Here. Take a roll of the good stuff. On the house."]]},
			{"at": "hutshutter", "place": "mall", "hint": "Circuit Hut, at Pudding Plaza. Take the Number 9.", "talk": [["Norb", "\"BACK IN 5 MINUTES.\" And a rope. And one man, at the front of the line."], ["Norb", "That's my hat. No, that's my hat's brother. And under it, that's... that's my chin."]], "cast": true}],
		"at": "@Dad", "place": "mall", "hint": "Talk to the man waiting at Circuit Hut.", "talk": [["Dad", "There's a line, son."], ["Norb", "You're the only one IN it."], ["Dad", "Well. Somebody's got to be first."]],
		"q": ["The aliens dropped you here", "You're in witness protection", "You've been in LINE since 1994"], "right": 2,
		"wrong": ["Aliens? No. Nice fellas, though. They asked if I was being helped.", "Who from? The milk?", ""],
		"after": [["Dad", "It said five minutes."], ["Norb", "TWENTY FOUR YEARS, Dad!"], ["Dad", "You can't leave a line, Norbert. You'd lose your place."], ["Norb", "I thought you'd been taken. I bought a dish."], ["Dad", "Taken? Your mother brings me a casserole every Monday. Didn't she say?"], ["Norb", "...She said you were at the store."], ["Dad", "I'm AT the store."],
			["Norb", "Dad. I've got some solder."], ["Dad", "..."], ["Dad", "Is that sixty forty? With the rosin core?"], ["Norb", "Yeah."], ["Dad", "Well, then. I suppose I can come home."], ["Dad", "...You grew into the hat."]],
		"truth": "Nobody took Dad. Dad was in line.", "end": "There are six invitations in his cooler, one for every year. \"TUESDAY. N.P. WOULD LOVE YOU THERE.\" He'd have lost his place."},

	{"id": "chain", "from": 3, "title": "Do Not Delete", "lead": "I've got an email. \"FORWARD THIS TO TEN PEOPLE, OR CAROL WILL BE DISAPPOINTED.\" Who's Carol?",
		"stops": [
			{"at": "pc", "place": "basement", "hint": "It's on the computer, in the basement. Don't delete it. Don't even hover.", "talk": [["Norb", "I'm not hovering. I'm looking."]], "mail": {"title": "FWD: FWD: FWD: FWD: DO NOT DELETE", "from": "Dot", "text": "Carol is a ghost.\n\nCarol checks her email.\n\nFORWARD THIS TO TEN PEOPLE, OR CAROL WILL BE DISAPPOINTED."}, "then": [["Norb", "I don't have ten people. I've got four, and one's a fish."], ["Norb", "It came from Dot. Somebody sent it to her. I'm following this thing back to where it started."]]},
			{"at": "@Dot", "hint": "Ask Dot who sent it to her. The Gulp 'n' Go, on Gravy Boulevard.", "talk": [["Norb", "Who sent you Carol?"], ["Dot", "Kiran. I forwarded it to ten people. I only know eight. I sent it to pump four twice."]]},
			{"at": "@Kiran", "hint": "Kiran, at Circuit Barn. Look him in the eyes.", "talk": [["Kiran", "I got it off the library computer, man. It's the oldest email in town."], ["Kiran", "I didn't forward it once. Then my toaster broke. I'm not saying it's Carol. I'm saying it was a GOOD toaster."]]},
			{"at": "@Ms. Quill", "hint": "Ms. Quill, at the library. The trail goes cold in Nonfiction.", "talk": [["Ms. Quill", "The Carol letter. Yes. We keep one of everything. It's been changed a good deal, on its way around."], ["Norb", "Let me see. All of them. In a row."]], "mini": "turns:chain", "turn": true, "then": [["Ms. Quill", "That's the first. Somebody printed it out, in 1998, on our printer. Forty copies. In color."], ["Norb", "Who?"], ["Ms. Quill", "They signed it with a drawing of a wizard."], ["Norb", "...How many stars on his hat?"]]}],
		"at": "@Mom", "hint": "I need to talk to Mom about some old drawings.", "talk": [["Norb", "Mother. Hypothetically. Who drew a lot of wizards in 1998?"], ["Mom", "Oh, sweetie. I've still got them all."]],
		"q": ["\"Carol's REAL, isn't she?\"", "\"It was the GOVERNMENT.\"", "\"It was me. I started it.\""], "right": 2,
		"wrong": ["She was real to you, honey.", "They don't have your eye for hats, hon.", ""],
		"after": [["Mom", "You were thirteen. You'd just gotten your email address, and nobody'd written to it."], ["Norb", "So I wrote to everybody."], ["Mom", "You said if you sent out enough of them, one would have to come back."], ["Norb", "It took twenty years, Mother."], ["Mom", "Well, it's a very small town, but the internet's quite big."], ["Norb", "...I should forward it to ten people."], ["Mom", "I'll be one, sweetheart."]],
		"truth": "I started it. I was thirteen. I just wanted somebody to write back.", "end": "A reply came in while I was standing there. \"hi its carol. im 71. is this still going\""},

	{"id": "deadair", "from": 4, "title": "Dead Air", "lead": "Every time I go on the radio, somebody talks over me. Same frequency. A woman's voice. Reading out TRASH DAYS.",
		"stops": [
			{"at": "radio", "place": "basement", "hint": "Listen in, on the rig in the basement.", "talk": [["Norb", "There. Under my show. Listen."], ["The Numbers", "...and the Tillerys had FOUR bags out, and one of them was clinking."], ["Norb", "She's on MY frequency. She's jamming me. I need to get up high, with an antenna, and find out where she is."]]},
			{"at": "hillscope", "place": "hill", "hint": "WPUD Hill. Highest point in the county. The Number 9 goes up there. Set up by the overlook.", "talk": [["Norb", "Okay. One loop antenna. One hill. One man who's had two sodas."]], "mini": "hunt", "then": [["Norb", "It's NEXT DOOR. It's coming from NEXT DOOR TO MY HOUSE."], ["Norb", "I live next door to a pirate."]]}],
		"at": "@Mrs. Hendershot", "hint": "Go to the house next door to mine. Bring the map.", "talk": [["Norb", "\"Ida At Night.\" Eleven till late. That's you."], ["Mrs. Hendershot", "I've been on the air since 1961, Norbert. You're on MY frequency."]],
		"q": ["\"You're jamming me for the GOVERNMENT!\"", "\"How many listeners have you GOT?\"", "\"Nobody listens to trash days!\""], "right": 1,
		"wrong": ["The government's on Wednesdays. Recycling.", "", "Then how did you know what it was about?"],
		"after": [["Mrs. Hendershot", "Four hundred. Four hundred and one, when Mr. Pickles is in."], ["Norb", "FOUR HUNDRED? I've got..."], ["Mrs. Hendershot", "Two. And one's your mother. I know, dear. I'm the one who told her how to find it."], ["Norb", "..."],
			["Mrs. Hendershot", "You're too fast, you mumble, and you eat on the air. But you mean it. People can hear when you mean it."], ["Mrs. Hendershot", "You can have the hour after me. I'll tell them to stay on."], ["Norb", "...Is that an order?"], ["Mrs. Hendershot", "It's a lead in."]],
		"truth": "Mrs. Hendershot's got four hundred listeners. I had two. Now I've got the hour after hers.", "listeners": 400, "end": "It's on her schedule, in pencil. \"1:00 AM. NORBERT. IF HE MUMBLES, TURN THE TREBLE UP.\""},

	{"id": "squeeze", "from": 4, "title": "Forty Minutes Of Accordion", "lead": "WPUD's played the same accordion record since 1983. Nobody's ever SEEN the DJ. What are they covering up? And why's it a waltz?",
		"stops": [
			{"at": "shhposter", "place": "hill", "hint": "WPUD, up on the hill. The Number 9 bus goes there. Start in reception.", "find": {"kind": "listen", "title": "STUDIO ONE", "sign": "ON AIR",
				"lines": [["SOMEBODY", "And now, forty minutes of accordion."], ["THE TUNE", "Oom. Pah. Pah."], ["A CHAIR", "Squeak.", false], ["THE TUNE", "Oom. Pah. ...Pah."], ["SOMEBODY", "Ninety seconds. Ninety seconds. Where's my sandwich?"]]}, "talk": [["Norb", "\"SHH. HE'S ON.\" It's coming through the wall. It's been the same tune since I was NEGATIVE ONE."], ["Norb", "That's a long time for one needle. I want to see that record."]]},
			{"at": "records", "place": "hill", "hint": "The record library's behind reception. Find the record.", "talk": [["Norb", "\"Accordion Moods.\" Empty. \"Accordion After Dark.\" Empty. \"Accordion's Greatest Hit.\""], ["Norb", "They're ALL empty. Four hundred sleeves. Not one record."]]},
			{"at": "recordbin", "place": "hill", "hint": "Check the trash can at WPUD.", "talk": [["Norb", "Half a record. And the other half. Snapped clean in two. \"JULY 9, 1983.\""], ["Norb", "The record broke in 1983. Then what have we been LISTENING to?"]]}],
		"at": "@Lonesome Lou", "place": "hill", "hint": "Go into Studio A. Quietly. He's on.", "talk": [["Lonesome Lou", "Shh. I've got a ninety second gap. What do you want, son?"], ["Norb", "I know about the record, Lou."]],
		"q": ["\"You're a ROBOT.\"", "\"It's LIVE. It's you. It's always been YOU.\"", "\"You're selling accordions to KIDS.\""], "right": 1,
		"wrong": ["Robots get weekends.", "", "Kids can't lift them."],
		"after": [["Lonesome Lou", "I sat on it. First night on the job. The only record we had."], ["Lonesome Lou", "Forty minutes of dead air, coming up. So I went and got my grandma's squeezebox out of the truck."], ["Norb", "And you've been playing it ever since?"], ["Lonesome Lou", "I kept meaning to say something. Then folks started writing in. \"Love the record.\""], ["Norb", "THIRTY FIVE YEARS, Lou."],
			["Lonesome Lou", "You should see my forearms."], ["Norb", "...Do you even like the accordion?"], ["Lonesome Lou", "Son, I can't stand it."], ["Lonesome Lou", "But there's a lady on Maple who can't sleep without it. So."]],
		"truth": "There's no record. Lou's been playing it live, by hand, for thirty five years, so nobody'd have to sit in the quiet.", "end": "There's one request pinned to the desk. \"TUESDAY. 'HAPPY BIRTHDAY'. THE FORTY MINUTE VERSION. N.P.\""},

	{"id": "forecast", "from": 4, "gift": "rainfedora", "title": "Thirty Five Years Of Showers", "lead": "Lonesome Lou's given the same forecast every morning since 1983. \"Showers.\" He's said it for a blizzard. He's said it for an eclipse. He's not PREDICTING the weather. He's ORDERING it.",
		"stops": [
			{"at": "radio", "place": "basement", "hint": "Listen to the forecast, on the rig in the basement.", "talk": [["Lonesome Lou, radio", "And now the weather. Showers, starting at six. Clearing up by ten past."], ["Norb", "Ten past? Nobody knows that. Nobody knows when rain's going to stop."], ["Norb", "Unless he's the one with his hand on the faucet."]]},
			{"at": "wxset", "place": "hill", "hint": "WPUD, up on the hill. Studio A. Find out where he keeps the weather.", "talk": [["Norb", "It's a TV. It says \"WEATHER\" on it. It's raining. On the TV."], ["Norb", "That's not the parking lot. That's not the hill. So where's THIS?"], ["Norb", "There's a gnome in it. There's a gnome in the corner of the weather."]]},
			{"at": "skycam", "place": "pudding", "hint": "The picture had a gnome in it. There's only one house with a gnome problem. It's next door.", "talk": [["Norb", "\"WPUD SKYCAM 1.\" It's slipped. There's one screw left in it. It's been looking down."], ["Norb", "It's not looking at the sky at all. It's looking at..."]]},
			{"at": "sprinkler", "place": "pudding", "hint": "The skycam's pointing at Mrs. Hendershot's lawn. Be there at six in the MORNING, when the showers start.", "hours": [5.9, 6.4], "wait": 6.0, "early": "It's a lawn. It isn't SIX yet. If he says six, I want to be standing here at six.", "talk": [["Norb", "Every morning, at six. For ten minutes. Then it clears up."], ["Norb", "Oh, Lou. Oh, LOU."]]}],
		"at": "@Lonesome Lou", "place": "hill", "hint": "Go and tell Lou. Gently. He's on.", "talk": [["Lonesome Lou", "Shh. I've got ninety seconds, and then it's the weather."], ["Norb", "It's the weather I've come about, Lou."]],
		"q": ["\"You've got a machine that makes RAIN.\"", "\"It's not the sky you've been looking at.\"", "\"Who's PAYING you to say showers?\""], "right": 1,
		"wrong": ["Son, I don't have a machine that makes coffee.", "", "Nobody's paid me since 1991."],
		"after": [["Norb", "It's a sprinkler, Lou. It's Mrs. Hendershot's sprinkler. It's on a timer."], ["Lonesome Lou", "..."], ["Lonesome Lou", "I called off the Fourth of July, son. ELEVEN times."], ["Norb", "I know."], ["Lonesome Lou", "I haven't been outside since '96. I didn't want to get wet."],
			["Norb", "You could look out the window."], ["Lonesome Lou", "What window?"], ["Norb", "...Tell you what. I'm out there all the time. I've got a hat. I could do it."], ["Lonesome Lou", "You'd go outside? Every day? And look up?"], ["Norb", "I've been doing it for thirty years. You'd only be giving me a microphone."]],
		"truth": "The WPUD weather is one sprinkler. It's been right about that sprinkler for thirty five years. I do the weather now. I look up, and I say what I see. Nobody can stop me. It's my job.", "end": "Lou's drawn himself a window. He's taped it up over the desk. It's a very good window. It's raining in it."},

	{"id": "hangup", "from": 4, "title": "You Hang Up", "lead": "Two people breathing, on the radio. \"You hang up.\" \"No, you hang up.\" It never stops. It's a code. Hang WHAT up?",
		"stops": [
			{"at": "steamcar", "place": "hill", "hint": "The signal's coming from the parking spot on WPUD Hill. Take the Number 9.", "talk": [["Norb", "Knock knock. Truth Hounds. Come out with your hands where I can... Oh."], ["Norb", "You're not teenagers."], ["June", "We were when we parked, dear."]], "cast": true},
			{"at": "@Earl", "place": "hill", "hint": "Ask Earl by the car.", "talk": [["Earl", "Evening. Is she still on?"], ["Norb", "She's on the other side of the CAR, sir."], ["Earl", "Don't hang up on my account."]]}],
		"at": "@June", "place": "hill", "hint": "Ask June by the car.", "talk": [["June", "He never would hang up first. Fifty three years."], ["Norb", "Ma'am, step aside. I'm good with stubborn."]],
		"doubt": {"mini": "turns:hangup", "then": [["Norb", "Ma'am, I've got to ask."]]},
		"q": ["\"Who are you SIGNALING?\"", "\"You're both in the same car.\"", "\"What's your phone BILL?\""], "right": 1,
		"wrong": ["Only Earl, dear.", "", "It's a walkie talkie, dear. We did have a phone. It got repossessed in the eighties."],
		"after": [["June", "Well, I know that. HE knows that."], ["Norb", "Then why not just talk to each other?"], ["June", "We do that at home. This is for the parts you can't say with somebody looking at you."], ["Norb", "That's the whole internet, ma'am. You've just described the internet."], ["Earl", "What's he say?"], ["June", "He says you hang up."], ["Earl", "No, YOU hang up."]],
		"truth": "It's Earl and June. They've been saying good night since 1965. Neither one's ever wanted to go first.", "end": "There's a card on the dash, in her writing. \"DON'T FORGET TO HANG UP.\" Somebody's turned it over. \"YOU FIRST.\""},

	{"id": "human", "from": 7, "title": "Is Human Real?", "lead": "Somebody 4.3 light years away spent nine years looking for me. I never asked him how he found me. That's an UNSOLVED CASE.",
		"stops": [
			{"at": "@Zib", "place": "basement", "hint": "Zib's in the basement. Ask him how it happened, on his side.", "talk": [["Norb", "Zib. Before you called me. What was it like, down there?"], ["Zib", "Oh. It's a long story. It has a coat rack in it."], ["Norb", "I've got string. I've got sodas. Start at the beginning."]], "story": "z_wake"}],
		"at": "@Zib", "place": "basement", "hint": "Talk to Zib. I've got questions.", "talk": [["Norb", "...I was Bigfoot?"], ["Zib", "Bigfoot is much more famous. You were regional."]],
		"q": ["\"Did I look COOL, in the footage?\"", "\"You lost to a COAT RACK?\"", "\"You went OUTSIDE. For ME.\""], "right": 2,
		"wrong": ["You fell over a gnome. But you got up. We watched that part a lot.", "It was a very good coat rack. We still write.", ""],
		"after": [["Zib", "I'd never been past the mailbox. But there was a picture of you. You looked like you hated the sun too."], ["Norb", "I DO hate the sun."], ["Zib", "I know. I thought: if he can go to a mailbox, I can go to a dome."], ["Norb", "I only went to the mailbox because Mother made me."],
			["Zib", "...Mine packed me a jacket."], ["Norb", "Zib. Do you ever think our mothers might be..."], ["Zib", "What?"], ["Norb", "No. No, it's too big. Even for US."]],
		"truth": "He'd never been outside either. He went because of a blurry picture of me, going to get the mail.", "end": "The picture's in his wallet. It's me, and the mailbox. It's been folded so many times that I don't have knees."},

	{"id": "lane89", "from": 7, "gift": "partyfedora", "title": "Vanishes For Weekend", "lead": "1989. My mother bowls a perfect game, and disappears for a weekend. It was in the paper. I was five. Where was I? Where was SHE?",
		"stops": [
			{"at": "microfilm", "hint": "The old papers, in the library. Look up 1989.", "talk": [["Norb", "\"LOCAL MOTHER BOWLS PERFECT GAME, VANISHES FOR WEEKEND, WINS TROPHY.\""], ["Norb", "There's a picture of the parking lot. There's a clean rectangle in it. The size of a Burdick."], ["Norb", "\"FAMILY UNAVAILABLE FOR COMMENT. SON UNDER TABLE.\" ...That's me. I'm SON UNDER TABLE."]]},
			{"at": "crate89", "place": "basement", "hint": "Mom's crate, marked 1989. It's in her storage room, in the basement.", "talk": [["Norb", "One bowling shoe. Right foot. One slipper. A program: \"LEAGUE FINAL. THURSDAY.\""], ["Norb", "And a birthday card. \"FIVE TODAY!\" It's got a rocket on it."], ["Norb", "That was my birthday. She went to space on my birthday?"]]},
			{"at": "@Mom", "hint": "Ask Mom. She's in the kitchen. Ask her nicely.", "talk": [["Norb", "Mother. 1989. Lane five. Start talking."], ["Mom", "Oh, honey. You've found the slipper."], ["Norb", "You left me under a table."], ["Mom", "...I did, sweetheart. Sit down. I'll put the tenders in. It's a long one."], [null, "go:Mom:stove"]], "story": "b_party"}],
		"at": "@Mom", "hint": "Talk to Mom.", "talk": [["Norb", "I don't remember any of that."], ["Mom", "You wouldn't, hon. You had a lot of frosting."], ["Mom", "By Monday, you had a coat hanger on the roof. I asked what it was for. You said you'd forgotten. But it was important."]],
		"q": ["\"So I got the crystal from ZIB?\"", "\"They've still got the Burdick.\"", "\"I was looking for YOU.\""], "right": 2,
		"wrong": ["Your father soldered it in himself. It's never once picked up the ball game.", "It's in a museum, hon. They dust it. It's never been so clean.", ""],
		"after": [["Norb", "All this time. The dish. The string. Eleven thousand posts. I thought I was looking for aliens."], ["Mom", "You said you'd find them. And tell them to give me back."], ["Norb", "...You were upstairs."], ["Mom", "I was upstairs, sweetheart."], ["Norb", "..."],
			["Mom", "Do you know what I thought, every night, when I heard that radio go on? I thought: he's still coming to get me."], ["Norb", "There's a lot of dust in this kitchen."], ["Mom", "I know, hon. I'll get a rag."], [null, "go:Mom:sink"], [null, "go:Mom:Norb"], ["Mom", "Here. You never wore your party hat."]],
		"truth": "I wasn't looking for aliens. I was looking for Mom. She was upstairs the whole time.", "end": "There's a second banner, folded up in the crate. Same staples. \"HAPPY BIRTHDAY NOR...\" and the rest's been cut off. For REUSE."},

	{"id": "diploma", "from": 7, "gift": "gradfedora", "title": "The Missing Diploma", "lead": "I finished high school in 2002. My diploma never came. They said it was \"in the mail\". It's been in the mail for SIXTEEN YEARS. Who's got it? What do they want with my spelling?",
		"stops": [
			{"at": "@Ms. Quill", "hint": "The library's got every yearbook. Ask Ms. Quill for 2002.", "talk": [["Norb", "2002. Page nineteen. I want to see my picture."], ["Ms. Quill", "\"Norbert Plunkett. Not pictured.\""], ["Norb", "And 2001?"], ["Ms. Quill", "\"Not pictured.\""], ["Norb", "...It's like I wasn't even there."], ["Ms. Quill", "There's a slip in the back. \"INCOMPLETE. SEE ME. NIGHTS.\" It's stamped by the school."], ["Norb", "The school's been SHUT for eleven years."], ["Ms. Quill", "Then it's odd that this is dated Monday."]]},
			{"at": "@Sheriff Buckley", "hint": "A closed school that's still stamping things. Ask the Sheriff who's in there.", "talk": [["Norb", "There's a light on in the high school, Dale."], ["Sheriff Buckley", "Swamp..."], ["Norb", "Don't."], ["Sheriff Buckley", "...Number 9 goes past at nine. He leaves the side door open. Take a pencil, son."], ["Norb", "Who leaves it open?"], ["Sheriff Buckley", "And wear socks. That floor's just been done."]], "story": "n_first"}],
		"at": "@Mom", "hint": "Go home, and show Mom. She was there. Show her anyway.", "talk": [["Norb", "Mr. Moss said he had notes. About gym. What notes?"], ["Mom", "Oh, sweetie. I wrote you a few."], ["Norb", "How many's a few?"], ["Mom", "Sixty one."]],
		"q": ["\"You didn't want me to get HURT?\"", "\"You FORGED sixty one notes?\"", "\"You knew where I was having lunch?\""], "right": 2,
		"wrong": ["From a foam ball? No, sweetheart. That's not it. Think where you went, instead.", "I signed every one, hon. It's not forging if you're the mother. That's not why, though.", ""],
		"after": [["Mom", "Mr. Moss telephoned. He said there's a boy in the boiler room, every lunch and every gym, and he talks to the pipes."], ["Mom", "He said, shall I send him out? I said, is he happy?"], ["Norb", "What did he say?"], ["Mom", "He said you'd named them."], ["Norb", "...Clive, Big Susan, and the Whistler."], ["Mom", "So I wrote you a note. And Mr. Moss put a chair in there. You thought you'd FOUND that chair."],
			["Norb", "I thought it was ABANDONED."], ["Mom", "It had a cushion, Norbert."], ["Norb", "I sat at the table tonight. They all came over."], ["Mom", "I know, hon. I saw your face. I've got it on film."]],
		"truth": "I thought I'd hidden in the boiler room. They'd put a chair out for me.", "end": "The chair's still in the boiler room. There's a new cushion on it. And somebody's given the pipes different names, in crayon."},

	{"id": "record", "from": 7, "needs": ["diploma"], "title": "Your Permanent Record", "lead": "\"This will go on your PERMANENT RECORD.\" They told me that for twelve years. I've SEEN it now. It's a whole wall. What does it say about me? What does it say about everybody?",
		"stops": [
			{"at": "n_records", "place": "school", "hint": "The boiler room, at Pudding Falls High. The Number 9 goes there now. Find P.", "talk": [["Norb", "\"BUCKLEY, D. Ate paste.\" \"HENDERSHOT, I. Watched him eat it.\""], ["Norb", "\"PLUNKETT, B. Bowled a lunch lady over. Literally.\" MOTHER."], ["Norb", "\"PLUNKETT, N.\" It's empty. There's just a card. \"OUT. SEE PRINCIPAL.\""]]},
			{"at": "n_files", "place": "school", "hint": "Somebody's had it out. Try the principal's filing cabinet.", "talk": [["Norb", "\"P: PARKING. PENCILS. PLUNKETT.\" It's this thick. It's got a RIBBON on it."], ["Norb", "\"Age six. Asked where the sky ends. Teacher went home early.\""], ["Norb", "\"Age nine. Asked who checks the maps. We've checked the maps. He was right.\""], ["Norb", "\"Age fourteen. Asked why there's a thirteenth step to the roof. There is now a sign.\""], ["Norb", "...This isn't a record. This is a list of everything I ever asked."]], "mini": "turns:record", "turn": true, "then": [["Norb", "There's a drip on the last page. It's soapy water. It smells like pine."]]}],
		"at": "@Mr. Moss", "place": "school", "hint": "Mr. Moss is mopping, out in the hall. Ask him who's been writing it down.", "talk": [["Norb", "Somebody wrote down every question I ever asked. For TWELVE YEARS."], ["Mr. Moss", "That'd be me."]],
		"q": ["\"You were INFORMING on me!\"", "\"You wanted the answers?\"", "\"You were going to BLACKMAIL me?\""], "right": 1,
		"wrong": ["Who'd I inform, Plunkett? I was the only one still reading it.", "", "With \"why is Tuesday\"? I wouldn't know what to charge."],
		"after": [["Mr. Moss", "I'd be mopping, and I'd hear you through the door. And I'd think, well, where DOES the sky end?"], ["Mr. Moss", "So I'd write it down, and I'd look it up. That's how I got to know enough to teach."], ["Norb", "You learned everything... from me?"], ["Mr. Moss", "From the asking. Your answers were terrible."], ["Norb", "...Can I see the last page?"], ["Mr. Moss", "\"Do not ever tell this boy to stop.\" That's Principal Dobbs's writing. He meant it as a warning. I've always read it the other way."]],
		"truth": "The permanent record's real. Mine's just questions. Somebody kept them all.", "end": "There's a new card, at the back, in fresh ink. \"AGE THIRTY FOUR. HASN'T ASKED ABOUT TUESDAY YET. N.P.\""},

	{"id": "carton", "from": 7, "needs": ["diploma"], "title": "The Boy On The Milk", "lead": "There's a boy on the milk cartons at the high school. MISSING. He's got a hat that's too big. ...He's got MY NAME. How long have I been missing? And has anybody told Mom?",
		"stops": [
			{"at": "n_milk", "place": "school", "hint": "The milk, in the cafeteria at Pudding Falls High. Look at him. LOOK at him.", "talk": [["Norb", "\"MISSING. NORBERT PLUNKETT.\" There's no picture. There's just a gray square, with a hat drawn on it."], ["Norb", "And a phone number. Five five five, oh one one nine. That's the Gulp 'n' Go."]]},
			{"at": "@Dot", "hint": "The number's for the Gulp 'n' Go. Ask Dot how long she's been looking for me.", "talk": [["Norb", "I'm here, Dot. You can stop looking. I've been found."], ["Dot", "That's nice, hon. Who lost you?"], ["Norb", "You did! You put me on the MILK!"], ["Dot", "...Oh! I was on the yearbook committee. We ran a notice. Gus did the printing, at the dairy."]]},
			{"at": "@Gus", "place": "farm", "hint": "Gus printed the cartons. Ask him what it was SUPPOSED to say.", "talk": [["Norb", "You put me on eleven thousand cartons, Gus."], ["Gus", "Nope. Didn't have your face. That was the trouble."], ["Gus", "It was a long notice. Short carton. It goes around the back."]]}],
		"at": "n_milk", "place": "school", "hint": "Short carton. It goes around the back. Turn it over.", "talk": [["Norb", "\"MISSING. NORBERT PLUNKETT...\" Okay. Around the back. Slowly."]],
		"doubt": {"mini": "turns:carton", "then": [["Norb", "It isn't \"Norbert Plunkett\". It's \"Norbert Plunkett's\". So it was never ME that was missing. It was something of mine."]]},
		"q": ["\"...REWARD OFFERED.\"", "\"...PHOTO. PLEASE BRING ONE IN.\"", "\"...LAST SEEN IN A BASEMENT.\""], "right": 1,
		"wrong": ["No. There's no reward. That STINGS, actually.", "", "No. That's just true. That's not news."],
		"after": [["Norb", "\"MISSING: NORBERT PLUNKETT'S PHOTO. PLEASE BRING ONE IN. WE'D LIKE HIM IN THE BOOK.\""], ["Norb", "They wanted me in the book."], ["Norb", "They put it on eleven thousand cartons. And I don't DRINK milk. I told everybody why. For an hour."], ["Norb", "I've got one here. It's from the graduation. Mom gave me a dozen copies."], ["Norb", "There. Page nineteen. \"NORBERT PLUNKETT. PICTURED.\""]],
		"truth": "I was never missing. My picture was. They'd looked everywhere for it.", "end": "There's one new carton in the case, all on its own. Same photo as page nineteen. It just says \"FOUND.\""},

	{"id": "vote", "from": 7, "needs": ["mayor"], "gift": "boater", "title": "The Mayor Fell Over", "lead": "The mayor's cardboard. I've made my peace with that. But he's been leaning. For weeks. Somebody ought to check on him. Carefully. With one finger.",
		"stops": [
			{"at": "mayor", "place": "pudding", "hint": "The town square. Check on the mayor. GENTLY.", "talk": [["Norb", "Mr. Mayor? It's me. I know. I KNOW you know I know."], ["Norb", "I'm just going to straighten your tie. It's painted on. That's fine. That's..."], [null, "slam"], ["Norb", "..."], ["Norb", "Nobody saw that."]], "story": "m_fall"}],
		"at": "mayor", "place": "pudding", "hint": "Go and see how the new mayor's getting on. He's in the square.", "talk": [["Norb", "Mr. Mayor. Norbert Plunkett. Independent press. Nobody gets to be this popular by accident."], [null, "honk"]],
		"q": ["He's a plant. Somebody put him there", "He's a spy", "He's just GOOD at it"], "right": 2,
		"wrong": ["He can't be a plant. He EATS plants. I've watched him do it.", "A spy would've asked me something by now.", ""],
		"after": [["Norb", "Twenty two years, nobody fixed a pothole. He's done three since Friday."], ["Norb", "...He's sitting in them. People drive AROUND him."], [null, "honk"], ["Norb", "No further questions, Your Honor. ...Actually, one. Is it true about the pension?"], [null, "honk"], ["Norb", "Finally. A straight answer."]],
		"truth": "The last mayor was cardboard, and the new one's a goose. Things are looking up. I got two hundred and six votes. I've still got the list.", "end": "His first official order's pinned to the statue. It's a footprint. Nobody knows what it means. Everybody's doing their best."},

	{"id": "golden", "from": 2, "gift": "goldfedora", "title": "The Golden Tender", "lead": "Every tender in this county comes from one place. Batterby's. Nobody's seen inside since 1961. Nobody goes in. And now there's five golden tickets.",
		"stops": [
			{"at": "sv_nw_hours", "place": "pudding", "hint": "It's in the Pudding Post. They put the front page up in the window of their own office. It's downtown, on Noodle Street, at the corner of Fork Lane.", "talk": [["Norb", "\"FIVE GOLDEN TENDERS. FIVE BAGS. FIVE LUCKY GUESTS WILL SEE INSIDE BATTERBY'S.\""], ["Norb", "\"FOUR FOUND SO FAR. BRAD. REGULAR STEVE. A CHILD. AND MRS. I. HENDERSHOT, WHO WAS LOOKING FOR PEAS.\""], ["Norb", "BRAD'S got one? Brad thinks a tender's a kind of nugget."], ["Norb", "There's one left. And they're getting SHORTER, those tenders. I've got charts. I'm getting in there."]]},
			{"at": "snacks", "place": "pudding", "hint": "The Gulp 'n' Go, on Gravy Boulevard. One bag. That's all it takes. Or nine.", "talk": [["Dot", "That's eight bags, hon."], ["Norb", "It's research."], ["Dot", "You've got one left, and forty cents."], ["Norb", "Nobody breathe."]],
				"mini": "handson:bag",
				"then": [["Norb", "...It's gold."], [null, "win"], ["Norb", "It's GOLD! I've got a GOLDEN TENDER! I bit it! I've broken a TOOTH!"], ["Dot", "That's nice, hon. That's a dollar nine."], ["Norb", "\"BRING A COAT. BRING AN APPETITE. NO NUGGETS. C. BATTERBY.\" There's a truck outside. It's shaped like a tender."]], "story": "gt_gate"}],
		"at": "snacks", "place": "pudding", "hint": "Dot will want to know what's in them. EVERYBODY will. The Gulp 'n' Go.", "talk": [["Dot", "You were IN there. So go on, hon. What's in 'em?"], ["Norb", "..."]],
		"q": ["Tell her everything", "\"It's chicken.\"", "\"I signed a form.\""], "right": 2,
		"wrong": ["I can't. Look at her face. She sells forty bags a week. She calls them her little guys.", "\"It's ch...\" I can't even SAY it. My eye's twitching.", ""],
		"after": [["Norb", "I signed a form, Dot."], ["Dot", "That good, huh?"], ["Norb", "Four out of four."], ["Dot", "Well. They're on the house today. You look like a man who's seen something."], ["Norb", "I've seen a CARDIGAN, Dot. That's all I can say."]],
		"truth": "I know what's in the tenders. I've got nine hundred files, and that's the only page I've ever left blank. Some things, people need to believe in. Also, they never got shorter. I got bigger. I don't want to talk about it.", "end": "It was on the order board. \"ONE TENDER. SIX FEET LONG. TUESDAY. N.P.\" Who eats a SIX FOOT TENDER? Besides me."},

	{"id": "smallhat", "from": 3, "gift": "thimble", "title": "The Small Hat", "lead": "It was on the hook. It's always on the hook. Now there's just a hook, and a smell. LAVENDER.",
		"stops": [
			{"at": "laundry", "place": "basement", "hint": "Something smells like lavender. The laundry basket, by the washer.", "talk": [["Norb", "It's a note. \"NORBERT. I washed your hat, for a surprise. Love, Mom.\""], ["Norb", "She washed it. You don't wash a hat. You brush it. On Sundays. With the nap. There's TWENTY FOUR YEARS of thinking in that hat."]]},
			{"at": "washer", "place": "basement", "hint": "It's still in there. The washing machine.", "talk": [["Norb", "\"DO NOT CLIMB IN.\" I'm not climbing. I'm leaning."], ["Norb", "I can see it. It's right at the back. It looks... far away. It looks... SMALL."], ["Norb", "I'll just lean a bit more. It's fine. I've got excellent..."], [null, "meow"], ["Norb", "Biscuits. No. Biscuits, that's the dial. Don't SIT on the..."], [null, "splash"]], "story": "lt_town"}],
		"at": "@Mom", "hint": "Mom's got a sock in her hand. ONE sock. She'll be in the kitchen.", "talk": [["Mom", "That's another odd one. Where do they all GO, Norbert?"], ["Norb", "..."]],
		"q": ["\"The dryer eats them.\"", "\"They're waiting for somebody.\"", "\"It's the GOVERNMENT.\""], "right": 1,
		"wrong": ["I can't say that. I've met them. One of them's got a whistle.", "", "It's not the government. I've checked. The government's got its own socks."],
		"after": [["Mom", "Waiting for who, hon?"], ["Norb", "Their other half. You should put that one behind the machine. Leave it there. There's a town."], ["Mom", "..."], ["Mom", "All right, sweetheart."], ["Norb", "And could we vacuum on Fridays?"]],
		"truth": "Nobody steals the socks. The left ones got picked up. The right ones are waiting behind the washer, with the lights on, in case. Also, there's a monster under my bed, and he's the best roommate I've ever had.", "end": "There's a new hook, next to mine. It's about a foot off the floor. There's nothing on it. Yet."},

	{"id": "lasttender", "from": 4, "gift": "noirfedora", "title": "The Last Tender", "lead": "Karaoke night at the Greasy Comet. One tender left, on the counter, under the lamp. Nobody wants to be the one to take it. NOBODY takes the last one. That's the law.",
		"stops": [
			{"at": "@Wanda", "place": "pudding", "hint": "It's karaoke night at the Greasy Comet, on Gravy Boulevard. See Wanda about that tender.", "talk": [["Norb", "Is anybody having that?"], ["Wanda", "It's the last one, hon. It's got a little flag in it."], ["Norb", "I'm just looking. I'm allowed to look."], ["Wanda", "You've been looking for forty minutes."], [null, "clunk"], ["Wanda", "Oh! There go the lights!"], ["Norb", "Nobody MOVE!"], [null, "munch"], ["Wanda", "...Where'd the TENDER go?"], ["Norb", "..."], ["Norb", "Get me a coat. A DIFFERENT coat."]], "story": "nr_office"}],
		"at": "@Wanda", "place": "pudding", "hint": "There's a form for the insurance. Wanda, at the Greasy Comet.", "talk": [["Wanda", "It wants to know who did it, hon. There's a box."], ["Norb", "..."]],
		"q": ["\"It was the GOOSE.\"", "\"It was an inside job.\"", "\"I'd like a lawyer.\""], "right": 1,
		"wrong": ["I can't. He's an elected official. And he was asleep in a puddle. I SAW him.", "", "I know a lawyer. He's got a bus bench. He's ON the bus bench. He lives there."],
		"after": [["Wanda", "Inside who?"], ["Norb", "Me, Wanda. It's inside me."], ["Wanda", "I'll just put \"weather\"."], [null, "stamp"], ["Norb", "How'd I solve it, though? Out of ten?"], ["Wanda", "You solved it better than anybody ever ate a tender, hon."]],
		"truth": "The detective did it. In the dark, by reflex, in nine seconds, without tasting it. It's the only case I've ever closed where I got a confession, and it was mine.", "end": "The flag said \"RESERVED. N.P.\" Wanda says it stands for \"Not Pork\". ...Then who's been buying two hundred Not Pork balloons?"},

	{"id": "notreal", "from": 4, "gift": "cubefedora", "title": "None Of This Is Real", "lead": "Kiran's made a video game. It's about a man in a town, and nothing in the town makes sense. ...Kiran. That's just Monday.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Kiran's got something to show you, at Circuit Barn. It goes on your head.", "talk": [["Kiran", "So you put it on, man, and you're IN it. It's the whole town. I did it from memory."], ["Norb", "Have you done my house?"], ["Kiran", "I've done the front."], ["Norb", "What about the people?"], ["Kiran", "They've got two lines each. I ran out of tapes."], ["Norb", "I'll know. I'll know RIGHT away. You can't fool a man who's been watching reality this closely for thirty four years."], ["Kiran", "Okay, man. Hold still. Watch your glasses."], [null, "clunk"]], "story": "sm_street"}],
		"at": "@Kiran", "place": "pudding", "hint": "He wants a review. Kiran, at Circuit Barn. Out of ten.", "talk": [["Kiran", "So? What do I put on the box? I need a quote. From a gamer."], ["Norb", "..."]],
		"q": ["\"It isn't real.\"", "\"It needs a better tree.\"", "\"9 out of 10. The hat's not right.\""], "right": 2,
		"wrong": ["He knows. He MADE it. That's like telling a baker about bread.", "He's got a list of trees. He got upset about the trees.", ""],
		"after": [["Kiran", "What's wrong with the hat?"], ["Norb", "Nothing. That's the box one's. Blorb's. That one's perfect. I mean mine."], ["Kiran", "...You've got a favorite, and it's the cube."], ["Norb", "He's got no neck, and he's got a SONG, Kiran."], [null, "item"], ["Kiran", "I printed you one. It's all corners."]],
		"truth": "I never left. I took off my glasses, and I stood in a store for nine hours, explaining things to a tutorial. The town's real. I checked. I leaned on EVERY tree.", "end": "There was a man in there, in a basement, with headphones on. He was playing a game. It was about a man in a town. Kiran says he didn't put him in."},

	{"id": "airport", "from": 2, "gift": "wingfedora", "title": "They Go In. They Come Out.", "lead": "People drive to the airport. They go in. An hour later, somebody ELSE comes out, in their clothes, in their car. And nobody's ever seen a plane.",
		"stops": [
			{"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot's just back from the airport. She was only gone for an hour.", "talk": [["Mrs. Hendershot", "Well? Notice anything different?"], ["Norb", "...You look ten years younger."], ["Mrs. Hendershot", "I've been to the airport!"], ["Norb", "Where did you go?"], ["Mrs. Hendershot", "The airport! I just said. I always go on a Monday. There's a lovely man called the Captain. You sit down, you close your eyes, and you come out a new person."], ["Norb", "...What's nine times seven?"], ["Mrs. Hendershot", "I was never any good at that."], ["Norb", "That's what the OLD one would've said. They're good."]], "story": "ap_front"}],
		"at": "@Mrs. Hendershot", "place": "pudding", "hint": "Mrs. Hendershot ought to be told. Gently. She's on her porch.", "talk": [["Mrs. Hendershot", "Did you go? Did you see the Captain? You don't LOOK any different."], ["Norb", "Mrs. Hendershot. About that sign."]],
		"q": ["\"I'm having it CLOSED.\"", "\"I'm putting the H back.\"", "\"...It's a very good airport.\""], "right": 2,
		"wrong": ["Then where would Mr. Olmstead go?", "He'd find out. He's all packed. I can't do that to a man with layers like that.", ""],
		"after": [["Mrs. Hendershot", "Isn't it? And they never lose your luggage."], ["Norb", "They never move it."], ["Mrs. Hendershot", "You should let him do the back, dear."], ["Norb", "It's load-bearing."]],
		"truth": "There's no planes. There never were. There's a chair that goes up three feet, and a man who asks you about your vacation, and he waits for the answer. I've been to space. It's got nothing on the chair.", "end": "Mr. Olmstead's suitcase is still by the door. I looked at the tag. It says \"MAYBE NEXT WEEK.\""},

	{"id": "dice", "from": 3, "gift": "rollfedora", "title": "Roll For Suspicion", "lead": "I've got one lucky die. Old Twenty. I've had it since I was nine. It lives in a box, on a sock. And tonight there's just the sock.",
		"stops": [
			{"at": "@Kiran", "place": "pudding", "hint": "Four people know about that box. Kiran's one of them. He's at Circuit Barn.", "talk": [["Norb", "Kiran. Where's Old Twenty?"], ["Kiran", "Your die? Isn't it in the box?"], ["Norb", "How do you know it was in a box?"], ["Kiran", "You showed us, man. You do a little speech."], ["Norb", "Somebody's TAKEN it. You. Brad. Mrs. Hendershot. Or the Sheriff. Nobody else has seen the speech."], ["Kiran", "So what are you going to do?"], ["Norb", "I'm going to get everybody I suspect in one room. I'm going to look them in the eye. And I'm going to tell them there's a goblin."], ["Kiran", "...Is it game night?"], ["Norb", "It's game night. Bring chips."]], "story": "rs_table"}],
		"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff's back on duty, on Maple Street. He's not Not The Sheriff anymore.", "talk": [["Sheriff Buckley", "Good game, Norbert. I've still got a coaster stuck to my boot."], ["Norb", "It came back. Old Twenty. It was in the box this morning. On the sock."], ["Sheriff Buckley", "Did it? Well. How about that."], ["Norb", "It's got a little HOLE in it. Somebody's drilled a little hole."], ["Sheriff Buckley", "..."]],
		"q": ["\"You're under ARREST.\"", "\"Will it still roll?\"", "\"It was the CHAIR.\""], "right": 1,
		"wrong": ["You can't arrest me, Norbert. I'd have to do the paperwork.", "", "He couldn't have. He's got no hands."],
		"after": [["Sheriff Buckley", "I expect so. Give it a try."], [null, "roll"], ["Norb", "Twenty."], ["Sheriff Buckley", "You're a lucky man."], ["Norb", "It's not luck. I held it up to the window this morning. I'd never really looked. They're ALL twenties."], ["Sheriff Buckley", "...All of them?"], ["Norb", "Every side. My dad gave me that die."], ["Sheriff Buckley", "..."], ["Norb", "I'm still going to use it."], ["Sheriff Buckley", "I would."]],
		"truth": "I rolled a one. In front of everybody. And four people who can't agree what DAY it is looked at it, and said it was a twenty. That's a conspiracy. That's the biggest one I've ever been in the middle of. I'm not going to look into it.", "end": "There was a tag in the box, on a bit of ribbon. \"ONE KEYRING, DRILLED AND POLISHED. FOR N.P.\" So now N.P.'s got keys."},

	{"id": "fedorajob", "from": 2, "gift": "ladyfedora", "title": "The Fedora Job", "lead": "The very first fedora in the world is in the county museum. It's been in a CRATE for forty years. And nobody's allowed to read the label. What are they hiding?",
		"stops": [
			{"at": "@Ms. Quill", "place": "pudding", "hint": "Ms. Quill knows something about the museum. She's got a leaflet.", "talk": [["Norb", "The First Fedora. It's at the county museum. What do you know?"], ["Ms. Quill", "It's on show. Just for tonight. They're putting it back in the vault at midnight."], ["Norb", "And what's on the label?"], ["Ms. Quill", "I couldn't tell you. It's never been a popular label. You could just go and..."], ["Norb", "Go and STEAL it. You're right. It's the only way."], ["Ms. Quill", "That's not what I..."], ["Norb", "I'll need a crew. You. Somebody with a truck. Somebody with a cow. My place. Nine o'clock. Wear black."], ["Ms. Quill", "I always wear green."], ["Norb", "...DARK green."]], "story": "fj_crew"}],
		"at": "@Ms. Quill", "place": "pudding", "hint": "Debrief Ms. Quill at the library.", "talk": [["Ms. Quill", "I tried to tell you it was open, Norbert."], ["Norb", "You COULD have shouted."], ["Ms. Quill", "I'm a librarian."]],
		"q": ["\"The label's a FORGERY.\"", "\"I'm wearing a lady's hat.\"", "\"I want my tenders back.\""], "right": 1,
		"wrong": ["I've looked it up. There was a play. There was a princess. There's a photograph of her in the hat.", "", "They're in a case. There's a plaque. It says \"MODERN\"."],
		"after": [["Ms. Quill", "And how do you feel about that?"], ["Norb", "Every man on the internet who's ever tipped his hat at me. All of them. They're all dressed as a princess."], ["Ms. Quill", "Yes."], ["Norb", "And NONE of them know."], ["Ms. Quill", "No."], ["Norb", "I've never been so happy in my life."]],
		"truth": "The first fedora was a lady's hat. So was the second. A princess wore it in a play, and it was so good that a hundred years of men have been copying her. I'm not embarrassed. I'm in costume.", "end": "There's a card behind the princess. \"WORN ONSTAGE FOR ONE SEASON. THEN WORN TO THE STORE, EVERY DAY, UNTIL IT FELL APART.\""},

	{"id": "tuesday", "from": 3, "gift": "loopfedora", "title": "It's Tuesday. Again.", "lead": "The paper says there's free tenders in the square on Tuesday. FREE. There's always a catch. I'm going to find it. And then I'm going to eat it.",
		"stops": [
			{"at": "newsbox", "place": "pudding", "hint": "It's in the Pudding Post. The box by the town square.", "talk": [["Norb", "\"FREE TENDER TUESDAY. ONE EACH. BE THERE AT NINE.\" Nine in the morning?"], ["Norb", "They're trying to get me up early. Why would anybody want me up early?"], ["Norb", "...One each. ONE each. I'm going to bed. In my shoes."]], "story": "lo_one"}],
		"at": "@Ms. Quill", "place": "pudding", "hint": "Ms. Quill had a clipboard. In a bush. Ask her, at the library.", "talk": [["Norb", "There's no such thing as a five day fire drill. I looked it up. In YOUR library."], ["Ms. Quill", "...You used the library?"], ["Norb", "So what was it, really?"]],
		"q": ["\"Time broke. And you're covering for it.\"", "\"You were all practicing something.\"", "\"It was Brad.\""], "right": 1,
		"wrong": ["If time had broken, Norbert, I'd have caught up on my reading.", "", "Brad was hit with a ladder five times. If it were his idea, he'd have worn a helmet."],
		"after": [["Ms. Quill", "Practicing? What on earth for?"], ["Norb", "I don't know. That's why it's a mystery. Who needs to practice saying hello?"], ["Ms. Quill", "Some of us are very bad at it."], ["Norb", "...Yeah."], ["Norb", "Did it help?"], ["Ms. Quill", "I think it did, Norbert. I think it helped quite a lot."]],
		"truth": "Time's fine. It was them. The whole town did the same morning, five days running, off a clipboard. Nobody'll say what it was for. I had five perfect chances to be a better person. I used one. That's twenty percent.", "end": "There was a page in the gutter, by one of the crosses. \"FIFTH TRY. MUCH BETTER. SHERIFF: STOP SAYING IT EARLY. N.P. CAN'T GUESS.\""},

	{"id": "tenth", "from": 3, "gift": "duckfedora", "title": "The Tenth One's Free", "lead": "There's a card in the mailbox. It's got ten little squares on it, and three of them are stamped. Eye contact. Small talk. A snack. ...Somebody's keeping count.",
		"stops": [
			{"at": "mailbox", "place": "pudding", "hint": "Check the mailbox at home. No stamp. It was STILL WARM.", "talk": [["Norb", "\"FREQUENT GUEST CARD. TEN VISITS, AND THE TENTH ONE'S FREE.\""], ["Norb", "They've got a loyalty program. I've been ABDUCTED, and I've got a loyalty program."], ["Norb", "\"TO BOOK: PLEASE STAND ON THE MAT.\" ...What mat?"]]},
			{"at": "exmat", "place": "pudding", "hint": "There's a mat on the lawn, by my satellite dish. It wasn't there this morning.", "talk": [["Norb", "\"WELCOME. PLEASE STAND STILL.\" I'm not going to just STAND here. I've got my dignity."], ["Norb", "...Seven more, though. And then it's free."]], "beam": true, "story": "ex_laugh"},
			{"at": "exmat", "place": "pudding", "hint": "Four stamps. Stand on the mat again.", "talk": [["Norb", "Table for one."]], "beam": true, "story": "ex_wrong"},
			{"at": "exmat", "place": "pudding", "hint": "Five stamps. Back on the mat.", "talk": [["Norb", "Halfway. I've never been halfway to anything."]], "beam": true, "story": "ex_door"},
			{"at": "exmat", "place": "pudding", "hint": "Six stamps. Back to the lawn mat.", "talk": [["Norb", "I wiped my feet. On the mat. Before I stood on it. I don't know how mats work."]], "beam": true, "story": "ex_fetch"},
			{"at": "exmat", "place": "pudding", "hint": "Seven stamps. Back to the lawn mat.", "talk": [["Norb", "Mrs. Hendershot's watching. I'm just a man, on a MAT, Ida."]], "beam": true, "story": "ex_leave"},
			{"at": "exmat", "place": "pudding", "hint": "Eight stamps. Back to the lawn mat. It's got a dent in it now. It's me.", "talk": [["Norb", "I've brought snacks. Last time, there was only green."]], "beam": true, "story": "ex_hide"},
			{"at": "exmat", "place": "pudding", "hint": "Nine stamps. Back to the mat. Next one's free.", "talk": [["Norb", "This is it. Number ten. I've never finished a punch card in my life. The sandwich place closed on purpose."]], "beam": true, "story": "ex_free"}],
		"at": "pc", "place": "basement", "hint": "Write it up on the basement computer. The world's got a right to know.", "talk": [["Norb", "Ten experiments. I've seen the clipboard. I've HELD the clipboard. I know what they're after."]],
		"q": ["Our secrets, for the invasion", "Our tenders", "They just wanted to know what it's like"], "right": 2,
		"wrong": ["Secrets? They asked me how to leave a barbecue.", "He only ate one. And he asked to have the bag framed.", ""],
		"after": [["Norb", "They're not studying our weaknesses. They're studying our doors. And our knees. And how you stand in a driveway."], ["Norb", "Nobody goes four light years for that. Unless they think it's... good."], ["Norb", "I'm putting it under \"Threats\". But in pencil."]],
		"truth": "Ten experiments, and one finding. They don't know how we do it, and they'd quite like to. I told them we don't know either. They wrote that down twice.", "end": "The card's got an eleventh square. Somebody's drawn it on, by hand. \"JUST COME OVER.\""},

	{"id": "people", "from": 4, "gift": "wigfedora", "title": "The People V. My Cat", "lead": "They've arrested Commander Biscuits. A forty one pound fish has gone missing from the courthouse, and he was asleep in its box. He's got no alibi. He's got no lawyer. He's got me.",
		"stops": [
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "The Sheriff left a note on the cat's bowl. \"NORBERT. IT'S ABOUT THE CAT.\"", "talk": [["Sheriff Buckley", "Norbert. You'd better sit down."], ["Norb", "I'm already leaning."], ["Sheriff Buckley", "It's your cat. We've had to bring him in."], ["Norb", "In where? For what?"], ["Sheriff Buckley", "The county courthouse. He's wanted for a fish."], ["Norb", "They're all wanted for a fish, Dale! He's a CAT!"], ["Sheriff Buckley", "This one was on a plaque."], ["Norb", "...Get the car."]], "story": "jd_cell"}],
		"at": "@Sheriff Buckley", "place": "pudding", "hint": "Tell the Sheriff how to write it up.", "talk": [["Sheriff Buckley", "I've got to put something in the drawer, Norbert. Who took Big Dennis?"]],
		"q": ["The cat. But he had his reasons", "The judge. He lent him out", "Nobody. Dennis left"], "right": 1,
		"wrong": ["We've just had a whole trial about that.", "", "He's been stuffed since 1961, Norbert."],
		"after": [["Sheriff Buckley", "Well. That's the first thing I've put in this drawer that's got an ending."], ["Norb", "How's the judge?"], ["Sheriff Buckley", "He's sentenced himself to forty hours of community service. He's appealing it."], ["Norb", "And the jury?"], ["Sheriff Buckley", "They won't leave. We've had to buy a second radiator."], ["Norb", "That's justice, Dale."]],
		"truth": "The judge took his own fish off his own wall, and he signed himself in as a cat. Mine didn't do it. Mine was asleep. He's got twelve witnesses now, and they were ALSO asleep.", "end": "There's a work order in the judge's robe. \"ONE BASS. TO SING ONE SONG, ONCE. TUESDAY. N.P.\""},

	{"id": "ohio", "from": 6, "gift": "cornfedora", "title": "The Happiest State", "lead": "Regular Steve's got a leaflet. It's for a theme park, and the theme's Ohio. It isn't in Ohio. It isn't in anywhere. Who'd build another one? What was wrong with THIS one?",
		"stops": [
			{"at": "@Regular Steve", "place": "pudding", "hint": "Steve's got a leaflet. He keeps showing it to the mailbox.", "talk": [["Regular Steve", "HELLO NORBERT. I HAVE TWO TICKETS. TO A PLACE OF FUN."], ["Norb", "\"OHIOLAND.\" Steve. We're IN Ohio."], ["Regular Steve", "YES. IT IS LIKE HERE. BUT CORRECT."], ["Norb", "There's a picture of a LAWN on this. There's a height limit."], ["Regular Steve", "I HAVE BEEN NINE TIMES. I CRY AT THE TRAFFIC."], ["Norb", "...How do we get there?"], ["Regular Steve", "STAND CLOSER TO ME. IT IS A FAMILY TICKET."]], "story": "oh_gate"}],
		"at": "@Regular Steve", "place": "pudding", "hint": "Tell Steve who's behind it. He's on Maple Street.", "talk": [["Regular Steve", "DID YOU ENJOY THE STATE."], ["Norb", "I know who BUILT it, Steve. And I know why."]],
		"q": ["\"It's practice. For the INVASION.\"", "\"Somebody missed her friend.\"", "\"It's the gift shop. It's ALWAYS the gift shop.\""], "right": 1,
		"wrong": ["NOBODY WOULD INVADE OHIO. THERE IS A LINE.", "", "THE GIFT SHOP LOSES MONEY. THEY GIVE THE KEYS AWAY."],
		"after": [["Regular Steve", "..."], ["Regular Steve", "THAT IS WHY I GO ALSO."], ["Norb", "You miss somebody, Steve?"], ["Regular Steve", "NO. WHEN I AM THERE I MISS HERE. THEN I COME HOME. AND IT IS STILL HERE."], ["Norb", "That's the best review of Ohio I've ever heard."]],
		"truth": "There's a whole Ohio up there, and every bit of it's wrong, except one kitchen. She built the rest so she'd have somewhere to put it. I came in fourth at being me. I'm told that's very good.", "end": "There's a map on the back of the leaflet. They've put my house on it. There's an arrow. \"YOU WERE HERE.\""},

	{"id": "decaf", "from": 2, "title": "The Decaf Incident", "gift": "beanfedora", "lead": "Nobody in town finished a sentence today. They just sort of... stopped. And leaned. I've seen movies about this. I've seen ALL the movies about this.",
		"stops": [
			{"at": "@Ms. Quill", "place": "pudding", "hint": "Ms. Quill's asleep standing up, at the library. That's not like her. She's usually awake AT you.", "talk": [[null, "pose:Ms. Quill:bored"], ["Norb", "Ms. Quill. You've been stamping the same book for ten minutes."], ["Ms. Quill", "...Mm? It's due back... it's due... back..."], ["Norb", "Did you sleep last night?"], ["Ms. Quill", "Nobody did. We were all at the... it's a book club. It's a very LOUD book club."], ["Norb", "What about coffee?"], ["Ms. Quill", "I've had seven. It's not doing anything. It's like drinking a... a warm..."], [null, "thud"], ["Norb", "She's asleep on the stamp. It says \"OVERDUE\" on her forehead."], ["Norb", "I'm going home. I'm going to bed. And if this is what I THINK it is, I'm setting an alarm."]], "story": "dc_wake"}],
		"at": "@Wanda", "place": "pudding", "hint": "Wanda wants a word about the beans. At the Greasy Comet.", "talk": [["Wanda", "I've got thirty eight pounds of this stuff left, hon. What do I DO with it?"]],
		"q": ["\"BURN it.\"", "\"Sell it after eight PM.\"", "\"Give it to Brad.\""], "right": 1,
		"wrong": ["It won't burn. I tried a bit. It just sighed.", "", "He'd stop altogether. He's only just running as it is."],
		"after": [["Wanda", "\"Goodnight Joe.\" With a cookie. Oh, that's lovely. That's a whole menu."], ["Norb", "I'll want a cut."], ["Wanda", "You can have a cookie."], ["Norb", "...That's a cut."]],
		"truth": "It wasn't the end of the world. It was half price beans. But for about two hours, the only thing between this town and a very long nap was ME, with a water cannon and a brick of coffee from 1999. Nobody's going to put up a statue. I checked.", "end": "Nobody will say what they were all doing up at four in the morning. Mom said bingo. Dot said bowling. There's glitter on the Sheriff. GLITTER. And a note on the bingo hall door. \"REHEARSAL 2. EVERYBODY SHOUT IT TOGETHER THIS TIME. N.P.\" Shout what?"},

	{"id": "goose", "from": 7, "needs": ["vote"], "gift": "goosefedora", "title": "A Day In Office", "lead": "Where does the mayor GO all day? Nobody knows. Nobody's asked. I'm going to follow him, from dawn till dusk. Undercover. I've got a bush.",
		"stops": [
			{"at": "mayor", "place": "pudding", "hint": "The town square. Tell the mayor you're watching him. It's only fair.", "talk": [["Norb", "Your Honor. Norbert Plunkett. Tomorrow, somebody's going to follow you around all day. I can't say who."], ["Norb", "If you see a bush, and you think, that's a big bush: no, it isn't."], [null, "honk"], ["Norb", "...He knows. That's fine. That makes it more natural."]], "story": "h_swim"}],
		"at": "duckpond", "place": "pudding", "hint": "The duck pond. The sign's wrong. It's been wrong for a while.", "talk": [["Norb", "\"DUCK POND. NO DUCKS.\" I've got five hours of tape. It's mostly honking, and one very long nap. Some of the nap was his."], ["Norb", "Three geese went south. He watched them go. He's got the same wings THEY have. So why's he still here?"]],
		"q": ["He can't fly. It's a COVER-up.", "It's the bread. He's been bought.", "Somebody's got to stay"], "right": 2,
		"wrong": ["No. He can fly. I've seen him land on Brad.", "You can get bread anywhere. That's the thing about bread.", ""],
		"after": [["Norb", "Somebody's got to know where all the potholes are."], ["Norb", "I'm changing the sign. I've brought a marker. It's my OWN marker."], ["Norb", "\"NO DUCKS. ONE GOOSE.\""], ["Norb", "There. That's journalism."]],
		"truth": "He gets up. He goes to work. He looks after a town that thinks he's a bit much. Then he sits by the water, and he doesn't go anywhere. I don't know what I expected. I've been doing it for thirty four years.", "end": "Somebody'd left a note on the bread. \"FOR ALL YOUR HARD WORK.\" It's not signed. It's got a jam thumbprint on it, about the size of the Sheriff."},

	{"id": "knock", "from": 2, "title": "The Knocking From Below", "lead": "Three knocks. Every night. From UNDER the basement. There's nothing under a basement. That's what makes it a basement.",
		"stops": [
			{"at": "hatch", "place": "basement", "hint": "It's coming from the laundry. From the floor.", "talk": [["Norb", "There's a hatch. It's been under the laundry basket for eleven years. I've never moved the basket. Nobody TOLD me to move the basket."], [null, "bonk"], [null, "bonk"], [null, "bonk"], ["Norb", "...Come in?"]]},
			{"at": "underchair", "place": "under", "hint": "Go down the hatch. QUIETLY.", "talk": [["Norb", "There's a man. There's a man asleep, in a chair, directly under my chair."], ["Norb", "And there's a logbook, on the desk. Right on the other side of the noisiest floor I've ever seen."]], "mini": "tiptoe", "then": [["Norb", "Got it. \"11:42 PM. He's explaining something. There's nobody there.\""], ["Norb", "\"1:15 AM. Accordion. 2:10 AM. He's crying. Then: it's all right, it's only a movie.\""], ["Norb", "It's me. It's eleven years of me. With tabs."]]},
			{"at": "brooms", "place": "under", "hint": "Look at those broom handles.", "talk": [["Norb", "Nine broom handles. All worn down at the end. And the ceiling's got a dent. Right under my desk."], ["Norb", "He's been trying to break in. With a broom. For ELEVEN YEARS."]]}],
		"at": "@Mr. Underhill", "place": "under", "hint": "Wake him up. Ask him.", "talk": [["Mr. Underhill", "Mm? Oh. Oh, my. You're so much louder in person."], ["Norb", "Explain the brooms."]],
		"q": ["\"You're a SPY. You've been LISTENING.\"", "\"You're one of the MOLE PEOPLE.\"", "\"...You're my downstairs neighbor.\""], "right": 2,
		"wrong": ["Listening? I've got two pillows and a helmet.", "I'm from Cleveland.", ""],
		"after": [["Mr. Underhill", "Apartment 0B. I moved down for the quiet."], ["Norb", "How long have you been here?"], ["Mr. Underhill", "Eleven years. I've left notes."], ["Norb", "Under the LITTER BOX? I thought those were threats."], ["Mr. Underhill", "They said please."],
			["Norb", "What do you want?"], ["Mr. Underhill", "I'd like you to stop jumping."], ["Norb", "I don't jump. That's just how I sit."], ["Mr. Underhill", "..."], ["Mr. Underhill", "You're quite funny, you know. When you think there's nobody in."], ["Norb", "...I could get a rug."], ["Mr. Underhill", "I would WEEP, Norbert."]],
		"truth": "There's a man living under my basement. He's had eleven years of me, and nine brooms. I got a rug.", "gift": "quietrug", "end": "There's one loud day on his calendar. \"TUESDAY. STAMP FEET. SHOUT. MAKE A NOISE, FOR ONCE. N.P.\""},

	{"id": "gator", "from": 2, "needs": ["knock"], "title": "It's In The Pipes", "lead": "My toilet growled at me. I growled back. This has been going on for a year.",
		"stops": [
			{"at": "toilet", "place": "pudding", "hint": "Upstairs bathroom. Approach with a plunger.", "talk": [["Norb", "There. Hear that? It's low. It's slow. It's got a WHISTLE at the end."]], "mini": "turns:growl", "then": [["Norb", "That's not plumbing. That's breathing. I've got to get under this house."]]},
			{"at": "canalsign", "place": "under", "hint": "The hatch, in the basement laundry. The main drain's down there somewhere.", "talk": [["Norb", "\"NO FISHING. SHE DOESN'T LIKE IT.\""], ["Norb", "She. It's a she."]]},
			{"at": "linda", "place": "under", "hint": "There's somebody in a deck chair.", "talk": [["Norb", "That's an alligator. That's an alligator, in a deck chair, reading a magazine."], ["Norb", "Nobody panic. I've got half a tender in my pocket. For emergencies. This is what it's for."], [null, "munch"]], "then": [["Norb", "She took it so gently. She's got better manners than me."], ["Norb", "...She's patting the other deck chair. With her tail."]]}],
		"at": "@Duke", "place": "under", "hint": "There's a man with a wrench. Ask him about the alligator.", "talk": [["Duke", "I see you've met Linda."], ["Norb", "LINDA?"]],
		"q": ["\"You're breeding an ARMY of them.\"", "\"She's from SPACE. She's got the EYES for it.\"", "\"She WORKS here.\""], "right": 2,
		"wrong": ["Just the one. She doesn't like a crowd.", "She's from the county fair.", ""],
		"after": [["Duke", "Since '88. Somebody won her at the fair, got scared, and flushed her. She was about so big."], ["Norb", "And she stayed?"], ["Duke", "First day down here, she cleared the Noodle Street clog. With her face. I put her on salary."],
			["Norb", "Then what's all the growling?"], ["Duke", "That's snoring. Your pipe comes down right over her bed."], ["Norb", "So every night, for a year, I've been saying good night to an alligator."], ["Duke", "She says it back, you know."], ["Norb", "...I KNOW she does."]],
		"truth": "There's an alligator in the drains. She's the best plumber in the county, and she's got dental. She says good night.", "end": "It's on the job board. \"TUESDAY. ONE HUNDRED GUESTS. TWO TOILETS. BOTH SHIFTS. GOD HELP US. N.P.\""},

	{"id": "metro", "from": 3, "needs": ["knock"], "title": "The 3:33", "lead": "Every night, at 3:33 exactly, the whole house shakes. It's not a truck. It's not a quake. It's got a whistle.",
		"stops": [
			{"at": "metroarrow", "place": "under", "hint": "It's coming from below. Down the hatch, in the laundry, and along the street.", "talk": [["Norb", "\"METRO.\" There's a metro. In a town with one traffic light."], ["Norb", "Who's it for? Where does it go? And why did nobody TELL me? I've been taking the bus."]]},
			{"at": "metromap", "place": "under", "hint": "Find the station. Read the map.", "talk": [["Norb", "Forty stations. \"Maple Street, OPEN.\" \"Town Hall, SOON.\" \"Paris, SOON.\""], ["Norb", "PARIS? There's a secret tunnel to Paris?"]]},
			{"at": "@Clarence", "place": "under", "hint": "Talk to the man in the uniform.", "talk": [["Clarence", "Good evening, sir. The 3:33 is on time."], ["Norb", "Where does it go?"], ["Clarence", "Forward, sir. Would you care to drive?"], ["Norb", "Would I care to... YES. Yes, I would care to drive."]], "mini": "train", "then": [["Norb", "That was incredible. Where are we? Is it Paris?"], ["Norb", "...That's the same KIND of bench. They've built Paris to match."]]}],
		"at": "@Clarence", "place": "under", "hint": "Ask Clarence where you just went.", "talk": [["Clarence", "Thank you for traveling with us, sir."], ["Norb", "Clarence. Where did we go?"]],
		"q": ["\"It's an escape tunnel, for the MAYOR.\"", "\"It goes to the end of the street. And back.\"", "\"It runs on a LOOP. In TIME.\""], "right": 1,
		"wrong": ["He'd have to turn around, sir. He won't do that.", "", "It does feel that way, on Sundays."],
		"after": [["Clarence", "Ninety feet, sir. The money ran out in 1961."], ["Norb", "And you've been driving it ever since?"], ["Clarence", "Nobody said to stop. And one does like to be on time."], ["Norb", "How many passengers have you had?"], ["Clarence", "One, sir. In 1988. She wanted the other direction."],
			["Norb", "..."], ["Norb", "One, please. Return."], ["Clarence", "Very good, sir. Where to?"], ["Norb", "...The end of the street."], ["Clarence", "An excellent choice, sir. It's lovely this time of year."]],
		"truth": "There's a railroad under Pudding Falls. Ninety feet. Never late. Never been anywhere.", "gift": "traintoken", "end": "Clarence punched me a ticket, on my way out. It's good for one ride. It says \"THE OTHER DIRECTION, IF YOU CAN FIND IT.\""},

	{"id": "hoa", "from": 4, "needs": ["knock"], "title": "The Lawn Beneath", "lead": "Somebody moved Mrs. Hendershot's gnome. Two inches to the left. And they stuck a note on it. \"BETTER.\"",
		"stops": [
			{"at": "gnome0", "place": "pudding", "hint": "Next door. The gnomes. One of them's got a note on him.", "talk": [["Norb", "\"BETTER.\" And there's a stamp. \"L.P.H.O.A.\" And a fine. For four dollars. For moss."], ["Norb", "And he's got dirt on him. On the bottom. Somebody moved this gnome from underneath."]]},
			{"at": "undergnome", "place": "under", "hint": "Down the hatch. There's a street under the street. Look for gnomes.", "talk": [["Norb", "It's a lawn. It's a plastic lawn, with a gnome on it. And he's looking straight up."], ["Norb", "There's a whole other MAPLE STREET. With rules."]]},
			{"at": "lawnmap", "place": "under", "hint": "\"Homeowners Association.\" Go in. Wipe your feet.", "talk": [["Norb", "It's every garden in town, from below. There's Mrs. Hendershot's. \"PRESSURE WASHER. SUNDAYS. 6 AM. MONSTER.\""], ["Norb", "And there's ours. \"MOSS. AGAIN. ALSO A HOT TUB OF SOME KIND? ALSO, DANGLING.\" That's just where I SPILLED something."]]}],
		"at": "@Marjorie", "place": "under", "hint": "Talk to the lady with the stamps.", "talk": [["Marjorie", "Plunkett. Number three hundred. You've got a FILE, young man."], ["Norb", "I've got a file on you."]],
		"q": ["\"You're going to INVADE. Lawn by LAWN.\"", "\"You're after our GNOMES.\"", "\"You just want us to trim our roots.\""], "right": 2,
		"wrong": ["Up there? With that sky? It's not up to code.", "We've got gnomes, dear. OURS are level.", ""],
		"after": [["Marjorie", "Forty years, we've lived under your gardens. Do you know what's on my ceiling? YOUR HYDRANGEA."], ["Norb", "I don't garden. I've never touched a plant. I've been touched BY one."], ["Marjorie", "There's a carrot in my HALL, Mr. Plunkett. It's six feet long. It's got a doormat on it now. We've had to be nice to it."],
			["Norb", "Why don't you just come up and ask?"], ["Marjorie", "We don't like to make a fuss."], ["Norb", "You've fined me seventy times!"], ["Marjorie", "Yes. QUIETLY."], ["Norb", "I'll talk to Mrs. Hendershot about the carrot."], ["Marjorie", "Would you? She frightens me."], ["Norb", "She frightens EVERYBODY, Marjorie."]],
		"encore": {"mini": "turns:hoa", "then": [["Marjorie", "There's a hole in my ceiling now, Mr. Plunkett."], ["Norb", "I'm sorry. I can FILL it."], ["Marjorie", "Don't you dare. There's a star in it."], ["Marjorie", "...I'll have to fine it, of course."]]},
		"truth": "There's a street under our street, and they've been fining us for moss since 1983. They just want somebody to trim the roots.", "end": "There's a new fine on my mat. It's for minus one dollar. In the box for the reason, she's put \"THANK YOU.\""},

	{"id": "lost", "from": 7, "needs": ["knock"], "title": "Lost And Found", "lead": "Things I've lost: six umbrellas, a retainer, and most of 2003. They didn't stop EXISTING. They went somewhere.",
		"stops": [
			{"at": "lostdesk", "place": "under", "hint": "Lower Maple Street, under the basement. Right at the far end. \"Lost Property\".", "talk": [["Norb", "\"RING ONCE. IF YOU'VE LOST THE BELL, SHOUT.\""], ["Norb", "Hello?"], ["Doris", "Take a number, hon."], ["Norb", "It says nine thousand and four."], ["Doris", "You're next."]]},
			{"at": "lostshelf3", "place": "under", "hint": "Doris says have a look around. Try the far shelf.", "talk": [["Norb", "That's my retainer. That's my library card. That's my imaginary friend. Hello, Gary."], ["Norb", "It's ALL here. Everything anybody in this town ever dropped, or left, or gave up on."], ["Doris", "You look like you notice things, hon. Would you do me a tray?"]],
				"mini": "turns:lost", "then": [["Norb", "You KNEW whose they were. You knew every one."], ["Doris", "I like to see if somebody else does."]]},
			{"at": "lostbox", "place": "under", "hint": "Everything down here's an inch deep in dust. Everything but ONE thing. Look around for whatever's been dusted.", "amiss": {"lostshelf0": "Umbrellas. There's a good quarter inch of dust. Nobody's touched these since they came in.", "lostshelf1": "Single gloves. All waving. There's a spider, and she's got a routine. It isn't this.",
				"lostshelf2": "Remotes. I pressed one. Something beeped, a long way off. But they're all dusty.", "lostdesk": "Doris's desk. She dusts AROUND the bell. That's just Doris."}, "talk": [["Norb", "There's no name on it. Just a date. My birthday. The year I turned nine."], ["Norb", "It's envelopes. Forty of them. They've got WATER on them. They've been down a drain."], ["Norb", "...That's my handwriting."]]}],
		"at": "@Doris", "place": "under", "hint": "Ask Doris about the box.", "talk": [["Doris", "Ah. You found the box."], ["Norb", "What is this place, Doris? What's it for?"]],
		"q": ["\"You STEAL them. In the night.\"", "\"It's a PORTAL. Isn't it? Things fall THROUGH.\"", "\"You keep them. In case somebody comes back.\""], "right": 2,
		"wrong": ["I've got four hundred umbrellas, hon. I'm not looking for more.", "It's a grate, hon. It's outside the post office.", ""],
		"after": [["Doris", "Most folks don't come. They buy another. But you never know."], ["Norb", "And these?"], ["Doris", "They came down in the rain. A whole bundle, still tied. Somebody'd dropped them on the way to the mailbox."],
			["Norb", "\"You're invited. Norbert's nine. There'll be a UFO cake. Everybody welcome.\""], ["Norb", "I sat at that table till it got dark. I had a hat on. I thought nobody came."], ["Doris", "Oh, honey. Nobody knew."], ["Norb", "Can I leave them here? Just a bit longer?"], ["Doris", "I'll keep dusting."]],
		"truth": "When I was nine, nobody came to my birthday. The invitations went down a drain. They've been under this town the whole time.", "end": "There's one thing on that shelf without a label. It's a small red mitten. Doris says she hasn't lost it. She's just keeping an eye on it."},

	{"id": "dessie", "from": 4, "title": "The Lake Disappointment Monster", "lead": "There's a new sign at the lake. \"NO MONSTER.\" Nobody puts up a sign about a thing that isn't there.",
		"stops": [
			{"at": "lakesign", "place": "lake", "hint": "The Number 9 goes out to Lake Disappointment. Read the sign by the dock.", "talk": [["Norb", "\"No swimming. No fishing. No monster.\""], ["Norb", "Two of those are rules. One of them's a denial."]],
				"mini": "turns:dessie", "then": [["Norb", "I need somebody official. And I need a boat."]]},
			{"at": "@Ranger Peg", "place": "lake", "hint": "Talk to the ranger. She's by the dock.", "talk": [["Ranger Peg", "Officially? There's no monster."], ["Norb", "And UNofficially?"], ["Ranger Peg", "Unofficially, it's had two paddles, a picnic, and most of a wedding."], ["Norb", "Did I mention the boat?"], ["Ranger Peg", "Take the Unsinkable. It's the third one."]]},
			{"at": "rowboat", "place": "lake", "hint": "Take the rowboat out. It's tied up at the dock.", "talk": [["Norb", "I've never rowed. I've WATCHED rowing. I've had opinions about rowing."]], "mini": "row", "then": [["Norb", "I got it. I got the neck, the head, and a little bit of a door."], ["Norb", "...Why has it got a door?"]]}],
		"at": "@Ranger Peg", "place": "lake", "hint": "Show Ranger Peg the photo.", "talk": [["Ranger Peg", "Well. Look at that. You got her good side."], ["Norb", "It's got bolts, Peg. It's got a door. And there's a banner around its neck."]],
		"q": ["\"It's a plesiosaur, in a DISGUISE.\"", "\"It's a parade float. And you SANK it.\"", "\"It's the Navy. They're hiding a DUCK.\""], "right": 1,
		"wrong": ["Where would it get the bolts?", "", "...I can't talk about the duck."],
		"after": [["Ranger Peg", "Founders' Day, 1974. Forty foot of goose. \"The Goose Of Progress\". I was nineteen, and I said I could drive it."], ["Norb", "And you couldn't."], ["Ranger Peg", "I could drive it. I couldn't STOP it."], ["Ranger Peg", "She floats up whenever it's warm. First time, some fella from Dayton screamed \"MONSTER\". And I thought, well. That's better than \"PEG\"."],
			["Norb", "So you put up the sign."], ["Ranger Peg", "Nobody came here for the lake, hon. It's called Disappointment. But folks'll drive two hundred miles for a thing you tell 'em isn't there."], ["Norb", "...I've driven two hundred miles for less. I've been driven. Mother drove."]],
		"truth": "The Lake Disappointment Monster is a parade float. Ranger Peg drove it into the lake in 1974, and forty four years of tourists have paid for the toilets.", "gift": "goosebeak", "end": "A tourist sent his photo in. The goose is winking in it. Peg says there's no motor in the eye."},

	{"id": "brim", "from": 4, "title": "The Order Of The Brim", "lead": "Men in hats. In the woods. At dusk. Every week. Either it's a secret society, or it's the best day of my life. Or both.",
		"stops": [
			{"at": "hatstump", "place": "lake", "hint": "The woods past the lake, off to the left. Somebody's left a hat on a stump.", "talk": [["Norb", "There's a card under it. \"THE ORDER OF THE BRIM. WE MEET AT DUSK. BRING A HAT. SAY NOTHING.\""], ["Norb", "They run the world. They run the world from Ohio. And they've got a DRESS CODE that I ALREADY MEET."]]},
			{"at": "@The Grand Brim", "place": "lake", "hint": "Walk into the circle. Tip nothing until you have to.", "find": {"kind": "follow", "him": "A man in a bowler", "where": "woods", "night": true, "seed": 6, "look": {"skin": "e0b090", "hair": "8a8a88", "top": "3a4a5a", "legs": "2a2a30", "hat": "bowler"},
				"notes": ["He's tipped his hat. To a tree. It's a very good tip.", "He's looked at his watch. He's walking faster. There's a schedule.", "He's humming. It's deep. It's... it's a lawn mower ad."]}, "talk": [["The Grand Brim", "WHO APPROACHES THE BRIM?"], ["Norb", "Norbert Plunkett. Trilby. Eleven years."], ["The Grand Brim", "A TRILBY. Then you must face the Challenge. When the owl calls, you tip. Not before. Never before."], ["Norb", "I've trained for this. At buses. At mannequins. At a WOMAN, once, by accident."]], "mini": "tip", "then": [["The Grand Brim", "...He is of the Brim. Somebody get him a chair."]]},
			{"at": "snacktable", "place": "lake", "hint": "There's a sheet over something long, at the edge of the circle. Look under it.", "talk": [["Norb", "This is it. This is the ALTAR. This is where they put the..."], ["Norb", "Tenders."], ["Norb", "Forty tenders, and six dips. And a schedule. \"7:00, chanting. 7:05, tenders. 7:20, sit. 9:00, home.\""], ["Norb", "Sit? Sit and do what?"]]}],
		"at": "@The Grand Brim", "place": "lake", "hint": "Ask the Grand Brim what it's all for.", "talk": [["Norb", "I've seen the schedule. What's the sitting? What happens in the sitting?"], ["The Grand Brim", "What do you think happens, brother?"]],
		"q": ["\"You decide who's PRESIDENT.\"", "\"You control the WEATHER. All of it.\"", "\"Nothing. You just come out here to sit.\""], "right": 2,
		"wrong": ["We tried to decide on a dip once. It took four years.", "If we did that, Len's knee would be better.", ""],
		"after": [["The Grand Brim", "Since 1911. A hundred years of men who said they were going out for a bit, and went and sat down."], ["Norb", "And the robes?"], ["The Grand Brim", "If you tell your wife you're going to go and sit in the woods, she's got questions. If you tell her it's a CULT, she says have a nice time."],
			["Norb", "...Hang on. I know that voice. You're MISTER Hendershot. I thought you were dead."], ["The Grand Brim", "That was Harold. He was the first. Ida lets people think it's me. It keeps the salesmen off."], ["Norb", "Can I join?"], ["The Grand Brim", "Is there going to be talking?"], ["Norb", "I've got SO much to say."], ["The Grand Brim", "We know, son. We took a vote. You can be a member by mail."]],
		"truth": "The most secret society in Ohio is nineteen husbands, in hats, taking the weight off. I'm an honorary member. By mail.", "gift": "brimrobe", "end": "It's in the minutes. \"MOTION: THAT NOBODY EVER TELLS IDA ABOUT THE WOODS. WITHDRAWN. IDA SEWED THE ROBES.\""},

	{"id": "todd", "from": 7, "title": "The Counselor Who Vanished", "lead": "July 1986. Camp Soggy Bottom. A counselor walks into the woods, laughing. He's never seen again. They shut the camp. They kept the sign.",
		"stops": [
			{"at": "campboard", "place": "lake", "hint": "Camp Soggy Bottom, by the lake. Look at the bulletin board.", "talk": [["Norb", "\"MISSING. TODD. SEVENTEEN. LAST SEEN: NOT BEING SEEN.\""], ["Norb", "That's not a description. That's a boast."], ["Norb", "There's a card pinned to it. \"D. FENN. DENTIST. TWO LOCATIONS.\" And on the back, in pen: \"I GOT TO FORTY. THEN IT WAS ICE CREAM. IF ANYBODY SEES TODD, TELL HIM I'M SORRY. DOUG.\""], ["Norb", "And the old sign. \"CLOSED. AUGUST, 1986.\" I'm taking both of those."]]},
			{"at": "cabinbunk", "place": "lake", "hint": "His bunk's in Cabin 4. Over on the right.", "talk": [["Norb", "His diary. \"Day 1. They'll NEVER find me.\" \"Day 2. Doug walked right past. Ha.\""], ["Norb", "\"Day 400. Doug's stopped looking. It's a trick.\""], ["Norb", "\"Day 9,000. I've grown a beard. I think it's helping.\""], ["Norb", "...The ink's still wet."]]},
			{"at": "hollowtree", "place": "lake", "hint": "\"I'm in the tree with the hole. DON'T write this down, Todd.\" Find it.", "talk": [["Norb", "Hello? It's got a welcome mat. It's got a little mailbox. Somebody's breathing in here."], ["Todd", "...Is that Doug?"], ["Norb", "No. It's Norb."], ["Todd", "...Are you IT?"]], "cast": true}],
		"at": "@Todd", "place": "lake", "hint": "Talk to the man in the tree.", "talk": [["Todd", "Get down. He'll SEE you."], ["Norb", "Who will?"], ["Todd", "DOUG. He's counting to a hundred."], ["Norb", "...Since WHEN? Todd, come out of the tree. I've got today's newspaper on me."]],
		"doubt": {"mini": "turns:todd", "then": [["Todd", "So it's a LONG game."], ["Norb", "..."], ["Todd", "He's very GOOD, isn't he?"]]},
		"q": ["\"The GOVERNMENT erased you, Todd.\"", "\"Are you a GHOST? Blink if you're a ghost.\"", "\"Nobody ever told you it was over, did they?\""], "right": 2,
		"wrong": ["Would the government look in a tree?", "I'm trying NOT to blink. It gives me away.", ""],
		"after": [["Todd", "...It's over?"], ["Norb", "Doug got to forty, and somebody rang the bell for ice cream. He's a dentist now."], ["Todd", "So nobody... nobody FOUND me."], ["Norb", "Nobody found you, Todd."], ["Todd", "..."], ["Todd", "Did I win?"], ["Norb", "Todd. I think you won HARDER than anybody's ever won anything."],
			["Todd", "I knew it. I KNEW it. I've been in this tree since Reagan."], ["Norb", "You could come out. There's snacks. There's an internet."], ["Todd", "...Best of three?"], ["Norb", "..."], ["Norb", "One. Two. Three. Four."]],
		"truth": "Todd wasn't taken. He was hiding. He's been winning at hide and seek since 1986, because nobody told him it was over.", "end": "Doug the dentist has a map of the camp up in his waiting room. It's all trees. He's been crossing them off, one a weekend. He's on the last row."},

	{"id": "rustle", "from": 7, "title": "The Breaded Trail", "lead": "Two hundred frozen tenders fell off a truck on the lake road. By the time the driver'd stopped, they were gone. No tracks. No witnesses. Just crumbs.",
		"stops": [
			{"at": "crumbs1", "place": "lake", "hint": "The lake road, by the ranger's truck. Look at the ground.", "talk": [["Norb", "Panko. Buttermilk. A hint of paprika. It's still crisp. We're an hour behind them. Less."], ["Norb", "They went into the trees."]]},
			{"at": "campbins", "place": "lake", "hint": "Follow the crumbs. They go past the camp dumpster.", "talk": [["Norb", "Two bear locks and a keypad. Somebody's picked all three. And they've left prints."], ["Norb", "Five fingers. Tiny. TINY little hands."], ["Norb", "It's a gang of babies."]]},
			{"at": "thedon", "place": "lake", "hint": "The crumbs stop at a hollow log. Somebody's sitting in front of it.", "talk": [["Norb", "...He's a raccoon. He's a raccoon in a hat. And a tie."], ["Norb", "He's washing a nickel. Slowly. He hasn't looked up."], ["Norb", "He's put three cups on the stump. I think it's a job interview."]], "mini": "cups", "then": [["Norb", "He nodded. One nod. I've never felt so SEEN by a thing that lives in a log."]]}],
		"at": "thedon", "place": "lake", "hint": "Talk business with the Don.", "talk": [["Norb", "I know what's in the boxes. YOU know what's in the boxes. Let's not insult each other."], ["Norb", "He's washing the nickel faster."]],
		"q": ["\"Hand them over, or I call the SHERIFF.\"", "\"I'm going to need to speak to your lawyer.\"", "\"What is it you really want?\""], "right": 2,
		"wrong": ["He's showing me a badge. It's the Sheriff's badge.", "Another raccoon's come out. It's got a tiny briefcase.", ""],
		"after": [["Norb", "He's put the nickel down. He's pointing at the camp. At the dumpster. At the lock."], ["Norb", "They used to leave it open. When there was a camp. There were forty kids, and none of them ate the crusts."], ["Norb", "He doesn't want to steal. He wants to be invited."], ["Norb", "..."], ["Norb", "Okay. A plate. On the stump. Every Monday. You give back a hundred and sixty. You keep forty, as a delivery fee."],
			["Norb", "He spit on his hand. Oh, no. Oh, it's so small."], ["Norb", "It's the best deal I've ever made. I'm a MADE MAN."]],
		"truth": "The raccoons took the tenders because the camp shut, and nobody'd left a plate out since. Now there's a plate. Mondays.", "end": "There was something on the plate this morning, where the tenders had been. It's a nickel. It's the cleanest nickel I've ever seen."},

	{"id": "postcard", "from": 7, "title": "Running Late", "lead": "Kevin gave me a postcard for his mom. No name. No address. Just \"MOM\". I've had worse leads.",
		"stops": [
			{"at": "microfilm", "hint": "He left in 1972. The library keeps every old Pudding Post, on microfilm.", "talk": [["Norb", "1972. 1972. Here. \"LOCAL BOY CHOSEN AS SPARE ASTRONAUT. MOTHER PROUD, SAYS WEAR A COAT.\""], ["Norb", "\"KEVIN...\" Oh. Oh no. Oh, I know that name. It's on the MAILBOX next door."]]},
			{"at": "idalog", "hint": "It's next door. Look at the log on Mrs. Hendershot's desk.", "talk": [["Norb", "Every night at nine. Same entry. Forty six years of it. \"9:00 PM. Waved.\""], ["Norb", "She was never watching me. My house was just... underneath."]]}],
		"at": "@Mrs. Hendershot", "hint": "Give Mrs. Hendershot her mail.", "talk": [["Norb", "Ida. I've got some mail for you. It's a bit late."], ["Mrs. Hendershot", "How late?"], ["Norb", "...Forty six years."]],
		"q": ["\"You've been waving at the Moon.\"", "\"You've been signaling the RUSSIANS.\"", "\"You owe the postage.\""], "right": 0,
		"wrong": ["", "I'm eighty one, Norbert. I'm signaling for a sandwich.", "I'll owe it, then. Give it here."],
		"after": [["Mrs. Hendershot", "\"Running late.\""], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "He was late for his own birth."], ["Norb", "He's got a good job. He's in customer service."], ["Mrs. Hendershot", "Is he eating?"], ["Norb", "There's a cheese counter."],
			["Mrs. Hendershot", "{clock}. Norbert Plunkett did something kind. ...I'm putting that one in pen."]],
		"truth": "Mrs. Hendershot isn't nosy. She's been looking up. She just had to look past me to do it.", "end": "The next page of her log's already filled in. \"TUESDAY, 8 PM. WEAR THE HAT. DON'T CRY. N.P.\""},

	{"id": "smallstep", "from": 7, "title": "One Small Step, And Another One", "lead": "Two sets of footprints next to the lander. One's boots. The other's slippers. Who goes to the Moon in slippers?",
		"stops": [
			{"at": "smallstep", "place": "moon", "hint": "The footprints are on the near side of the Moon, by the lander. Glorna's saucer is parked on Mild Street.", "talk": [["Norb", "Size ten. Left foot turned out. Fluffy. These are bedroom slippers."], ["Norb", "They come out of the hut. They stop here. And they stand here for... a long time."], ["Norb", "I've put my feet in them. I'm looking at what he was looking at."], ["Norb", "It's just sky. There's nothing there."]]},
			{"at": "lander", "place": "moon", "hint": "Check the lander.", "talk": [["Norb", "There's a note under the clamp. \"BACK IN FIVE. PLEASE WAIT. K.\""], ["Norb", "They didn't leave him behind by accident. They didn't see the note."]]}],
		"at": "@Kevin", "place": "moon", "hint": "Ask Kevin about the slippers. He's behind the register.", "talk": [["Norb", "Show me your feet, Kevin."], ["Kevin", "People usually buy something first."]],
		"q": ["You FAKED the footprints", "You ran out to wave", "You were chasing a duck"], "right": 1,
		"wrong": ["I dust them once a week. It's in the job. But I didn't fake them.", "", "...There WAS a duck. That's another story."],
		"after": [["Kevin", "I heard the engine. I had soap in my eyes. I ran out in my slippers."], ["Kevin", "They were already up there. You could see them waving. So I waved."], ["Norb", "They thought you were saying goodbye."], ["Kevin", "I was saying \"HEY\"."], ["Norb", "..."], ["Kevin", "It's all right. The job came with a pension. Forty more years and it's mine."]],
		"truth": "The landing was real. So were the slippers. Kevin wasn't saying goodbye.", "end": "There's a dial on the wall, by Kevin's register. DAY. NIGHT. PARTY. There's a sticky note on party. \"CLOSE EARLY. N.P.\""},

	{"id": "socks", "from": 7, "title": "Big Sock", "lead": "One sock from every pair, on every planet. Nobody's that careless. Somebody's got a warehouse.",
		"stops": [
			{"at": "sockpile", "place": "moon", "hint": "Lost Property, on the Moon. Start at the top of the pile.", "talk": [["Norb", "They're all left socks. ALL of them. Somebody's choosing."], ["Norb", "And they've been washed. And there's a tag. \"CEDRIC. BIT SHY.\" They've NAMED them."]], "mini": "turns:socks", "turn": true, "then": [["Norb", "Folded. Washed. Name tags. You don't do that to a thing you've stolen."]]},
			{"at": "lostshelf", "place": "moon", "hint": "Look through the labeled boxes at the back.", "talk": [["Norb", "\"PLUNKETT, N.\" There's a box with my name on it."], ["Norb", "\"BIRTHDAY WISHES, UNUSED. 1996 TO NOW.\""], ["Norb", "...I didn't lose those. I just stopped making them."]]}],
		"at": "@Vleem", "place": "moon", "hint": "There's a Vleem in the Moon's parking lot who smells like fabric softener.", "talk": [["Norb", "Ma'am. You've got fluff on your lanyard."], ["Vleem", "Oh! I'm only here for the parking."]],
		"q": ["You're running a DATING agency", "You're building a giant foot", "You felt sorry for them"], "right": 2,
		"wrong": ["They're all left ones! We did hold a dance. It just went around in a circle!", "Not any more.", ""],
		"after": [["Vleem", "They were all by themselves! Behind the machine! In the dark!"], ["Norb", "So you brought them here."], ["Vleem", "Now they've got forty thousand friends."], ["Norb", "...That's the nicest crime I've ever solved."], ["Vleem", "We think everybody should get picked up, eventually."]],
		"truth": "Nobody's stealing socks. Somebody's keeping the lonely ones company.", "end": "I took one back out of the box. Just the one, to see if it still worked. I'm not saying what it was. That's how they work."},

	# ---------------------------------------------------------------- things that are only what they are
	{"id": "loaf", "from": 1, "title": "What's In The Meatloaf", "lead": "I've eaten it four thousand times. There's a secret ingredient. If the frozen food people ever get hold of it, she's finished. I've got to find it first.",
		"stops": [
			{"at": "stove", "hint": "Start at the source. Mom's stove, in the kitchen.", "talk": [["Norb", "There's one in the oven. There's always one in the oven. She never writes anything down."], ["Norb", "It smells like being six. How do you get that in a pan?"]]},
			{"at": "fridge", "hint": "Take a sample. The fridge.", "talk": [["Norb", "One sample. For science."], ["Norb", "...And a second sample. To check the first one."], ["Norb", "It's sweet. It's a bit red. The science is going very well."]]},
			{"at": "tupper", "turn": true, "hint": "Something in Mom's kitchen's been moved since breakfast. ONE thing. I know this kitchen like my own hat.", "amiss": {"stove": "The stove. The pot's where it always is. The spoon's where it always is. She runs a tight ship.", "sink": "Eleven cups. Same as this morning. It isn't the cups.", "fridge": "Three loaves. Same as before. A bit less of one of them. That was science."}, "talk": [["Norb", "There's a card, under the lids. \"MEATLOAF. BEEF. ONION. EGG. KETCHUP. AND...\""], ["Norb", "And then she's REDACTED it. With a heart."], ["Norb", "Fine. I've got a list, a kitchen, and five very small pans."]],
				"mini": "turns:loaf", "then": [["Norb", "I did it right. I did everything on the card. And mine's just... supper."], ["Norb", "So it isn't what she puts in. It's something she does."]]}],
		"at": "@Mom", "anywhere": true, "hint": "Mine came out wrong, every time. Ask the chef to make one. And don't miss a thing.", "talk": [["Norb", "Mom. I know about the loaf."], ["Mom", "I should hope so, hon. You've used all my pans."], ["Norb", "Make one. Right now. I'm going to watch."], ["Mom", "It's Christmas, hon. The turkey's only just out.", "xmas"], ["Norb", "This is SCIENCE, Mother.", "xmas"], ["Mom", "All right, sweetie."], [null, "go:Mom,Norb:stove"], ["Mom", "Beef. Onion. Egg. Ketchup. In she goes. Hm, hm, hmm..."], ["Norb", "...Hold on. That isn't on the card."]],
		"q": ["You switched the onion", "You never set the timer", "There's a second oven"], "right": 1,
		"wrong": ["It's an onion, honey. It's got nothing to hide.", "", "If I had a second oven, sweetie, I'd rent it out."],
		"after": [["Norb", "You didn't even look at the clock. How do you know when it's done?"], ["Mom", "I hum, hon. It's one song, eleven times through."], ["Norb", "What song?"], ["Mom", "The one that used to get you to sleep. I'd put the loaf in, and I'd come up and sit with you. And when I came down, it'd be ready."], ["Norb", "Eleven times?"], ["Mom", "You never got past four, sweetie. I just liked to finish."], ["Norb", "Could you hum it now? ...For the file."]],
		"truth": "Beef, onion, egg, ketchup, and one song, eleven times. The frozen food people can have the list. They'll never get the song.", "end": "There's a second card behind the first. \"MEATLOAF FOR ONE HUNDRED. TUESDAY. DON'T LET HIM SMELL IT. N.P.\""},

	{"id": "hatgnome", "from": 4, "title": "Hat A Gnome", "lead": "There's a stall at the fair. You throw hats at gnomes. Nobody's won since 1988. The prize is under a cloth. WHY'S IT UNDER A CLOTH?",
		"stops": [
			{"at": "@Lonnie", "place": "fair", "hint": "The Harvest Fair's on. The Number 9 goes there. Find the stall with the gnomes.", "talk": [["Lonnie", "Step right up. Hat a gnome, win a prize."], ["Norb", "What's the prize?"], ["Lonnie", "It's under the cloth, pal."], ["Norb", "What's under the cloth?"], ["Lonnie", "The prize."], ["Norb", "...He's good."]],
				"mini": "toss", "then": [["Norb", "That was a perfect throw. It bounced right OFF him. It didn't count. He ducked."], ["Lonnie", "They're ceramic, pal."], ["Norb", "Then he ducked CERAMICALLY."]]},
			{"at": "hatcrate", "place": "fair", "hint": "Something's off about those hats. There's a crate beside the stall.", "talk": [["Norb", "\"FEDORAS. BLACK. ONE GROSS.\" That's a good, honest crate."], ["Norb", "And then there's a sticker. \"THREE TO FIVE.\" Three to five WHAT?"]]}],
		"at": "@Lonnie", "place": "fair", "hint": "Go back to the stall. Tell him what you know.", "talk": [["Norb", "I've cracked it, Lonnie. I know why nobody ever wins."], ["Lonnie", "Go ahead, pal. Dazzle me."]],
		"q": ["The gnomes are alive", "The hats are too small", "There's nothing under the cloth"], "right": 1,
		"wrong": ["If they were, I'd have to pay them.", "", "There is, though. It's lovely. I look at it when I'm sad."],
		"after": [["Lonnie", "Three to five. That's YEARS, pal."], ["Lonnie", "So throw a bigger one. If you've got one."], ["Norb", "...No."], ["Lonnie", "That's a nice hat you've got there."], ["Norb", "No. Not her."], [null, "whoosh"], [null, "win"], ["Lonnie", "WE HAVE A WINNER! First since 1988!"], ["Norb", "I did it! What is it? What's under the cloth?"], ["Lonnie", "One gentleman's fedora. Black. Slightly warm."], ["Norb", "It's a trilby. It's... that's mine. That's MY HAT."], ["Lonnie", "Congratulations, pal. It suits you."]],
		"truth": "The hats are for toddlers. I threw my own, and I won my own. I've never been so proud of something I already had.", "end": "He's put the cloth back. There's something under it again. I've got my hat on. So what's he got?"},

	{"id": "contest", "from": 4, "title": "Sixty One Tenders", "lead": "Carl from the mini golf ate SIXTY ONE tenders at last year's fair. In ten minutes. He's a small man. Where did they go?",
		"stops": [
			{"at": "champ", "place": "fair", "hint": "The Harvest Fair, on the Number 9. Look at the champion's wall, in the Eating Tent.", "talk": [["Norb", "\"CARL. SIXTY ONE.\" I've done this math. That's four pounds of chicken."], ["Norb", "I've stood next to Carl. He's mostly cardigan."]]},
			{"at": "eattable", "place": "fair", "hint": "There's only one way to watch him up close. Enter.", "talk": [["Norb", "I've got to get inside this thing. And the only way inside is to eat."], [null, "go:Chuck:eattable"], ["Chuck", "LADIES AND GENTLEMEN, WE HAVE A LATE ENTRY! HE'S BROUGHT HIS OWN BIB!"], ["Norb", "It's my GOOD bib."]],
				"mini": "eat", "then": [["Chuck", "TIME! NORBERT PLUNKETT, THIRTY EIGHT! AND CARL, WITH SIXTY TWO!"], ["Norb", "...Look at him. There isn't a CRUMB on him. I look like a beach."]]},
			{"at": "faircrumbs", "place": "fair", "hint": "Carl's chair was very clean. Look on the floor of the tent.", "talk": [["Norb", "Crumbs. They go under the tablecloth, and they don't come out."], ["Norb", "And there's a napkin. It's very small. It's been folded."]]}],
		"at": "@Carl, fair", "place": "fair", "hint": "Ask Carl where they went. He's in the Eating Tent.", "talk": [["Norb", "Nobody eats like that and walks away, Carl."], ["Carl, fair", "I've got a very good chair."]],
		"q": ["You're hollow. It goes straight through", "There are TWO of you. You take turns", "There's somebody UNDER the table"], "right": 2,
		"wrong": ["Only on weekdays, Norbert.", "My wife says one's plenty.", ""],
		"after": [["Carl, fair", "...Keep your voice down. They're shy."], [null, "chitter"], ["Norb", "RACCOONS. You've been feeding the raccoons."], ["Carl, fair", "There were sixty one of them last year. One each. It has to come out even, or there's a fight."], ["Norb", "And this year it was sixty two."], ["Carl, fair", "Somebody had a baby."], ["Norb", "What about YOU? Don't you want one?"], ["Carl, fair", "I'm a vegetarian, Norbert."], ["Norb", "...I've never seen one in the wild."]],
		"truth": "Carl's never eaten a tender in his life. He enters so that every raccoon in the county gets one each. It's cheating. It's the nicest cheating I've ever seen.", "end": "The raccoons left me the napkin. \"TUESDAY. ONE EACH. WE WILL WIPE OUR FEET. N.P.\" Who taught them to write?"},

	{"id": "butter", "from": 5, "title": "Who's In The Butter?", "lead": "There's a statue at the Harvest Fair, made of butter. It's got a hat. It's got a neck. It's got MY neck. Somebody's been studying me.",
		"stops": [
			{"at": "butternorb", "place": "fair", "hint": "The Butter Room, at the Harvest Fair. The Number 9 goes there.", "talk": [["Norb", "It's life size. It's got my coat. It's got my finger."], ["Norb", "It's even got the mole. NOBODY knows about the mole."]]},
			{"at": "@Nan", "place": "fair", "hint": "Somebody's holding the knife. Ask her.", "talk": [["Norb", "WHO ORDERED THIS?"], ["Nan", "Folks vote, dear. Every spring. Last year was the cow."], ["Norb", "And this year it was ME? Out of everybody?"], ["Nan", "It wasn't close, dear."], ["Norb", "...That's what worries me."]]},
			{"at": "butterfridge", "place": "fair", "turn": true, "hint": "If they voted, there are ballots. Try the refrigerator.", "talk": [["Norb", "They're in with the salted. Four hundred ballots. \"NORBERT. NORBERT. NORBERT.\""], ["Norb", "One of them says \"THE COW AGAIN.\" ...That's Brad. I'd know that Y anywhere. So who are the REST of them?"]],
				"mini": "turns:butter", "then": [["Norb", "It's ALL of them. They're all in on it."]]}],
		"at": "@Nan", "place": "fair", "hint": "Get the truth out of the butter lady.", "talk": [["Norb", "Why would a whole town want me in butter?"], ["Nan", "Why do you think, dear?"]],
		"q": ["It's for VOODOO", "It's a BODY DOUBLE", "...Because they LIKE me?"], "right": 2,
		"wrong": ["With butter, dear? You'd only get a warm feeling.", "It wouldn't last the bus ride.", ""],
		"after": [["Nan", "The theme was \"Local Treasure\", dear."], ["Norb", "It's cold in here. My glasses are doing something."], ["Nan", "I had trouble with the finger. What are you saying, when you do that?"], ["Norb", "\"Actually.\""], ["Nan", "Oh, good. Then it's perfect."]],
		"truth": "They voted for a local treasure, and they picked me. I've checked it for microphones. It's just butter. It's just... butter.", "end": "Nan's got another order on her hook. \"ONE MORE NORBERT. SMALL. FOR THE TOP OF THE CAKE. TUESDAY. N.P.\""},

	{"id": "geese", "from": 5, "title": "Nine Hundred World Records", "lead": "The racing geese at the fair have broken nine hundred world records. GEESE. Somebody's putting something in the bread.",
		"stops": [
			{"at": "race", "place": "fair", "hint": "The Harvest Fair, on the Number 9. The betting window's by the goose track.", "talk": [["Norb", "One bottle cap, on Goose Two. My good bottle cap."], ["Norb", "There's nobody in the window. There's just two little eyes. ...He gave me a receipt."]],
				"mini": "race", "then": [["Chuck", "A NEW WORLD RECORD! THAT'S THIRTEEN TODAY!"], ["Norb", "Goose Four came in last. AGAIN. He didn't even look upset."]]},
			{"at": "@Chuck", "place": "fair", "hint": "Ask the man with the loudspeaker voice.", "talk": [["Norb", "What are you feeding them?"], ["Chuck", "NOTHING SPECIAL, SIR!"], ["Norb", "You can stop shouting."], ["Chuck", "I REALLY CAN'T, SIR!"]]},
			{"at": "goosepens", "place": "fair", "hint": "Take a look at where they sleep.", "talk": [["Norb", "Goose One's under a blanket. Goose Two's packed a bag."], ["Norb", "Goose Three's got a photo of Goose Four. It's turned to the wall."]]}],
		"at": "@Chuck", "place": "fair", "hint": "You know why they're so fast. Tell Chuck.", "talk": [["Norb", "Nine hundred world records. And Goose Four's come in last in every single one."], ["Chuck", "HE'S JUST HAPPY TO TAKE PART, SIR!"]],
		"q": ["They're on bread", "They're drones", "They're not racing"], "right": 2,
		"wrong": ["WE TEST FOR BREAD, SIR!", "DRONES DON'T HISS, SIR!", ""],
		"after": [["Norb", "They're not racing. They're RUNNING AWAY. From him."], ["Chuck", "..."], ["Chuck", "FOLKS, THERE'LL BE A SHORT DELAY!"], ["Norb", "What does he do if he catches them?"], ["Chuck", "WE DON'T KNOW, SIR! NOBODY'S EVER BEEN SLOW ENOUGH!"], ["Norb", "..."], ["Norb", "...I'M slow enough."]],
		"encore": {"mini": "turns:stroll", "then": [["Norb", "He's gone. He touched my knee, and he honked, and he ran. He's never run in his life."], ["Chuck", "NEW WORLD RECORD, SIR!"], ["Norb", "He's standing over there. He's LOOKING at me. ...What did I say?"]]},
		"truth": "Nine hundred world records, and it's three geese trying to get away from a fourth one. I let him catch me. He's very good company.", "end": "They've listened to the tape from the finish line. Goose Four says something. It's one honk. They've sent it to a woman in Toledo."},

	{"id": "guess", "from": 5, "title": "How Does She Know?", "lead": "Madame Ounce, at the fair. She guesses your weight, your age, and your secrets. She got all three. I've never told ANYBODY all three.",
		"stops": [
			{"at": "@Madame Ounce", "place": "fair", "hint": "The Harvest Fair. The Number 9 goes there. She's next to the big scale.", "talk": [["Madame Ounce", "Two hundred and forty pounds."], ["Norb", "That's the coat."], ["Madame Ounce", "Thirty four years old. Going on nine."], ["Norb", "...That's classified."], ["Madame Ounce", "And you sleep with a stuffed rabbit."], ["Norb", "His name is MAJOR. WHO TOLD YOU?"]]},
			{"at": "weighscale", "place": "fair", "hint": "Look at the big scale next to her, or ask Skip, at the wheel, what she guessed about him. Whichever I like first.", "either": {}, "talk": [["Norb", "It isn't plugged in. It isn't even a scale. It's a clock."], ["Norb", "I weigh twenty past four."]]},
			{"at": "@Skip", "place": "fair", "hint": "See if she's done it to anybody else. Ask the kid who runs the big wheel.", "talk": [["Norb", "What did she guess about YOU?"], ["Skip", "That I don't care."], ["Norb", "And was she right?"], ["Skip", "Whatever."], ["Norb", "...She's a witch."]]},
			{"at": "@Mom", "place": "pudding", "once": true, "hint": "Set a trap. Tell Mom something that isn't true, and see if it gets to the fair.",
				"talk": [["Mom", "You're in front of my purse, hon. I've got to be somewhere at two."], ["Norb", "This won't take long, Mother. I've got some news."]], "mini": "turns:lies",
				"then": [["Mom", "Well! I don't know where to start. I'll be telling everybody."], ["Norb", "Telling who? Where are you going at two?"], ["Mom", "Just my usual, sweetie. Don't touch the top of my head on the way past, it's all got to come down."]]}],
		"at": "@Madame Ounce", "place": "fair", "hint": "Back to the fair. Don't tell her anything. Let her talk.", "talk": [["Madame Ounce", "You've joined the Navy. You're moving out. And you don't believe in aliens."], ["Norb", "I made those up. In a kitchen."], ["Madame Ounce", "And you've taken up jogging. She had to stop for a minute, at that one."], ["Norb", "...WHO did?"]],
		"q": ["You're psychic", "You've BUGGED me. It's in the hat", "You do my mother's hair"], "right": 2,
		"wrong": ["If I was, dear, I'd have worn a coat.", "I wouldn't need to. You shout.", ""],
		"after": [["Madame Ounce", "Every other week, at two. Wash, set, and forty minutes of you."], ["Norb", "Forty minutes?"], ["Madame Ounce", "She starts with the rabbit. She ends with how proud she is."], ["Norb", "...Proud of what?"], ["Madame Ounce", "That's the only one I've never guessed. She just says, \"All of it.\""]],
		"truth": "There's no such thing as a psychic. There's only a hairdresser who listens. And Mom. Who talks.", "end": "There's a box on my bed. Running shoes. They light up. \"SO PROUD. LOVE, MOM.\" I'm going to have to take up jogging."},

	{"id": "spook", "from": 6, "title": "The Haunted House Is Haunted", "lead": "They had to close the haunted house at the fair. Because it's haunted. It's the first time it's ever had a line.",
		"stops": [
			{"at": "ghostbed", "place": "fair", "hint": "The Haunted House, at the Harvest Fair. Look in the back room.", "talk": [["Norb", "The bed's been made. With corners. There's a towel, and it's folded into a swan."], ["Norb", "There's a mint on the pillow. ...It's gravel. It's a gravel mint."]]},
			{"at": "guestbook", "place": "fair", "hint": "Ghosts don't make beds. Read the visitors' book.", "talk": [["Norb", "\"LOVELY VIEW OF THE SCREAMING.\" \"THE BATHROOM HAD WATER IN IT. BRAVE.\""], ["Norb", "\"WE ESPECIALLY ENJOYED THE ROUND MAN IN THE HAT, WHO TAKES OUT THE TRASH AND SHOUTS.\""], ["Norb", "...ROUND?"]], "cast": true}],
		"at": "@Gleeb", "place": "fair", "hint": "They're back in their room. Go and introduce yourself.", "talk": [["Gleeb", "BOO."], ["Norb", "AAAGH!"], ["Sploosh", "OH, HE IS VERY GOOD. DO IT AGAIN."]],
		"doubt": {"mini": "turns:spook", "then": [["Norb", "All right. Who are you? And who folded the swan?"], ["Gleeb", "WE DID. IT IS A CLASS THEY GIVE."]]},
		"q": ["You're ghosts", "You're invaders", "You're on vacation"], "right": 2,
		"wrong": ["NO. WE ARE FROM THE SUBURBS.", "NOT UNTIL CHECK OUT.", ""],
		"after": [["Gleeb", "TWO WEEKS. BREAKFAST INCLUDED. IT IS EXTREMELY FRIGHTENING."], ["Norb", "What, the haunted house?"], ["Sploosh", "NO. THE HOUSE IS LOVELY. THE TOWN."], ["Gleeb", "PEOPLE WAVE AT YOU. AND THEN THEY ASK HOW YOU ARE."], ["Norb", "...I know. FINALLY. Somebody gets it."], ["Sploosh", "WOULD YOU SCREAM FOR A PHOTO? THE LAST MAN ONLY SAID \"OH\"."], ["Norb", "...I've been practicing for this my whole life."]],
		"encore": {"mini": "turns:scream", "then": [["Sploosh", "THIS ONE. THE ONE WHERE HE IS RED."], ["Gleeb", "WE WILL HANG IT OVER THE BED."], ["Norb", "...You're having me framed?"], ["Gleeb", "ONLY THE ONE WALL."]]},
		"truth": "The haunted house is a vacation rental. It had four stars. I got it the fifth one. I did it by screaming.", "end": "They left a review. \"TOWN: FIVE STARS. ROUND MAN: FIVE STARS. GRAVEL: NOT AS FRESH AS AT HOME.\""},

	{"id": "wheel", "from": 6, "title": "Who's In Car Nine?", "lead": "The big wheel at the fair hasn't stopped since 2003. And there's somebody ON it. Car nine. I've seen elbows.",
		"stops": [
			{"at": "@Skip", "place": "fair", "hint": "The Harvest Fair, on the Number 9. Ask the kid who runs the wheel.", "talk": [["Norb", "Why can't you stop the wheel?"], ["Skip", "I can stop the wheel."], ["Norb", "Then why DON'T you?"], ["Skip", "Nobody's asked."], ["Norb", "There are PEOPLE up there!"], ["Skip", "Yeah. They tip."]]},
			{"at": "generator", "place": "fair", "hint": "There's a rope behind the wheel, by the generator.", "talk": [["Norb", "It's a basket, on a rope. It's got a lunch in it. \"CAR NINE. NO MUSTARD. SHE KNOWS WHY.\""], ["Norb", "And there's a bill. For fifteen YEARS of sandwiches."]]}],
		"at": "ferris", "place": "fair", "hint": "Get up there. Take the car behind them.", "talk": [["Norb", "One ticket. Car eight. I'm only afraid of heights, widths and depths."], [null, "whoosh"], ["Norb", "HELLO? CAR NINE? BLINK IF YOU'RE BEING HELD."], ["Vern", "Don't you turn around, Ruthie."], ["Ruthie", "I wasn't going to, Vern."], ["Norb", "They can't hear me. I'll have to go louder."]],
		"doubt": {"mini": "turns:wheel", "then": [["Norb", "Nobody's making you stay up here, are they?"], ["Vern", "Ask her."], ["Ruthie", "Ask him."]]},
		"q": ["They're prisoners", "They're FUGITIVES", "They had a fight"], "right": 2,
		"wrong": ["There isn't even a door on it. They could've gotten off any time.", "Nobody on the run goes in a circle.", ""],
		"after": [["Vern", "She said I'd be the one to want to get off first."], ["Ruthie", "And he said it'd be me."], ["Norb", "That was in 2003!"], ["Vern", "And I haven't said a word."], ["Ruthie", "Best view in the county, hon. And nobody calls."], ["Norb", "...Do you even want to get down?"], ["Ruthie", "Shh. Don't tell him."], ["Vern", "Don't tell her."]],
		"truth": "Vern and Ruthie had a fight about who'd give up first. Neither of them wants to get off. It's the longest they've ever agreed on anything.", "end": "There was a note in the basket, going down. \"SAME THING TOMORROW. ONE SHAKE. TWO STRAWS. WE'RE STILL NOT SPEAKING.\""},

	{"id": "star", "from": 2, "title": "What's The Star For?", "lead": "\"ALL YOU CAN EAT TENDERS*\". Look at the end. There's a little star. What's it a star for? What's it hiding?",
		"stops": [
			{"at": "dinerstar", "hint": "Inspect the sign outside The Greasy Comet.", "talk": [["Norb", "\"ALL YOU CAN EAT TENDERS.\" And then a star. Up in the corner. Where they hope you won't look."], ["Norb", "It should go to some small print. There ISN'T any small print. It's a star, and it goes nowhere."]]},
			{"at": "@Ms. Quill", "turn": true, "hint": "The library keeps the old papers. Ask Ms. Quill.", "talk": [["Norb", "I need everything you've got on the star."], ["Ms. Quill", "The asterisk, Mr. Plunkett."], ["Norb", "You know him?"], ["Ms. Quill", "July, 1984. Third drawer. Wear the gloves."], ["Norb", "\"DINER EATEN EMPTY.\" And it's in five pieces. Who cuts up a newspaper and KEEPS it?"]],
				"mini": "turns:star",
				"then": [["Norb", "One lady. One table. Forty one tenders. And she came in alone."], ["Norb", "There was a photo. Somebody's cut it out. They used the good scissors. They went around every curl."], ["Ms. Quill", "Yes. She was very careful."]]}],
		"at": "@Wanda", "hint": "Somebody ate everything in that diner. Ask Wanda who.", "talk": [["Norb", "July, 1984. One lady ate your whole kitchen. Nobody can DO that, Wanda. Not on their own."], ["Wanda", "She never said she was on her own, sugar."]],
		"q": ["It was a BEAR, in a dress", "She was in a contest", "There were TWO of her"], "right": 2,
		"wrong": ["A bear would've left the coleslaw, hon.", "Against who? They'd all gone home.", ""],
		"after": [["Wanda", "She was eating for two. Six months along. Every time she put the fork down, he kicked."], ["Norb", "He sounds like a monster."], ["Wanda", "\"One more, then,\" she'd say. And she'd pat him. All afternoon."], ["Norb", "And he's still OUT there. Somewhere. He'd be about my... oh."], ["Norb", "I'M the reason there's a star."],
			["Wanda", "Your mama asked me for the photo. I said, honey, it's you with gravy on your chin. She said no it isn't. It's his first picture."], ["Wanda", "We framed the bib."]],
		"truth": "The star means \"except Barb\". And, technically, except me. I've been banned from this buffet since before I was born.", "end": "There's a page in the diner's reservation book. \"ALL YOU CAN EAT. TUESDAY. TAKE THE STAR DOWN, JUST FOR ONE NIGHT. N.P.\""},

	{"id": "ranch", "from": 3, "title": "Where Does Ranch COME From?", "lead": "Ranch. It's on every table in America. Has anybody ever seen the ranch? Where is it? Who's GUARDING it?",
		"stops": [
			{"at": "@Wanda", "hint": "It's on every table at the diner. Ask Wanda who brings it.", "talk": [["Norb", "This sauce. \"RANCH.\" WHICH ranch, Wanda?"], ["Wanda", "It comes in a bucket, hon. Four in the morning, at the back door."], ["Norb", "Who brings the bucket?"], ["Wanda", "Big fella. Long coat, hat down low. I say \"morning\". He says \"mm\"."],
				["Norb", "You've never looked him in the eye?"], ["Wanda", "You don't like to stare, sugar. He ate my window box, though. Twice."],
				["Norb", "There's a hair on this bucket. It's short. It's brown. It smells of farm."]]},
			{"at": "silo", "place": "farm", "hint": "There were short brown hairs on the bucket. Tillery Farm. Try the silo.", "talk": [["Norb", "It's cold. It's humming. And somebody's put a TAP on it."], ["Norb", "It's white. It's thick. It's got little green bits. I need to run a test. I need a tender."]], "mini": "dip",
				"then": [["Norb", "That's fresh. And there's a deed on the wall. \"TILLERY RANCH.\" So ranch comes from a ranch. It's written on the bottle."], ["Norb", "That's only WHERE, though. Whose coat's this? It's on a hook. It buttons down the back."], ["Norb", "And the truck doesn't have a driver's seat. Somebody's taken it out. You'd have to drive it standing up."]]}],
		"at": "@Gus", "place": "farm", "hint": "Ask Gus who does his deliveries.", "talk": [["Norb", "Who drives the truck, Gus? At four in the morning. In a long coat."], ["Gus", "Somebody reliable."]],
		"q": ["YOU do. In a disguise.", "Cow 46. In a coat.", "A man with a very bad back"], "right": 1,
		"wrong": ["Four in the morning? That's what she's for. ...That's what he's for.", "", "He'd want a seat."],
		"after": [["Gus", "Took you long enough."], ["Norb", "She drives?"], ["Gus", "Not on the highway."], ["Norb", "Wanda's been saying good morning to a COW, Gus. For years."], ["Gus", "And she's been saying it back."],
			["Norb", "I was right. It's the craziest thing I've ever said out loud, and I was right. I've got to tell everybody."], ["Gus", "Yep."], ["Norb", "They won't believe me, will they?"], ["Gus", "Nope."]],
		"truth": "Ranch comes from a ranch, and a cow in a long coat brings it to your door. I've told eight people. Six of them felt my forehead.", "end": "There's a clipboard by the truck. \"40 GALLONS, FOR THE FOUNTAIN.\" Somebody's signed for it. It's a hoof."},

	{"id": "sniper", "from": 3, "gift": "stratoliner", "title": "The Hat Sniper", "lead": "Every hat I've ever bid on. Every single one. Somebody beats me. By one dollar. At the last second. It isn't luck. It's a campaign.",
		"stops": [
			{"at": "pc", "place": "basement", "hint": "There's a hat on BidBarn right now. A big one. Sit down at the computer, and WIN it.", "talk": [["Norb", "Stratoliner. 1958. One owner. One head. This is it. This is the one they'll bury me in."]], "mini": "snipe", "then": [["Norb", "\"SOLD. TO LUCKYDUCK_61.\" ...I had it. I HAD it. By a dollar."], ["Norb", "Who ARE you, LuckyDuck? And how many heads have you got?"]]},
			{"at": "@Kiran", "hint": "Somebody who knows computers could trace the bid. Kiran, at Circuit Barn. He KIND of knows computers.", "talk": [["Norb", "I need you to trace a duck."], ["Kiran", "Okay. So it's a username. And it's on dial-up. And the phone line's... huh."], ["Norb", "Huh what?"], ["Kiran", "Dude. The bids are coming from inside your house."], ["Norb", "I'm bidding against myself? In my sleep?"], ["Kiran", "Is there, like... anybody ELSE in your house?"], ["Norb", "No. Just me and Mom.", "not dad"], ["Norb", "Just me, Mom and Dad. And Dad's been gone for most of the bids. He's got an alibi.", "dad"]]},
			{"at": "momdresser", "hint": "It's somebody in the house. Check upstairs. Start with Mom's room, to rule her out.", "talk": [["Norb", "Jewelry. Coupons. A receipt. A receipt. A receipt. \"BIDBARN. SOLD TO...\""], ["Norb", "There's a list. In her handwriting. \"Hats he's nearly bought.\" It's got PRICES on it."], ["Norb", "Somebody's planted this in my mother's room. That's low."]]}],
		"at": "@Mom", "hint": "Warn Mom that she's being framed.", "talk": [["Norb", "Mother. Don't panic. Somebody's been using your dresser."], ["Mom", "Have they, hon?"], ["Norb", "A sniper. A hat sniper. They call themselves LuckyDuck."], ["Mom", "...Quack."]],
		"q": ["\"They've got to you TOO?\"", "\"You've been buying my hats?\"", "\"Who taught you to quack?\""], "right": 1,
		"wrong": ["Nobody's got to me, sweetheart. Think it through. Take your time.", "", "Your father. It was a whole thing. Try again, hon."],
		"after": [["Norb", "Forty one dollars, Mother! I had FORTY ONE DOLLARS!"], ["Mom", "I know you did, hon. That was the phone bill."], ["Mom", "You always bid the phone bill. So I bid a dollar more, and I put it in the closet, and you get it at Christmas."], ["Norb", "...Every hat I ever lost."], ["Mom", "You haven't lost one yet, Norbert. You've just had them slowly."], ["Norb", "What about the one with the feather?"], ["Mom", "March."], ["Mom", "Here. I can't sit on this one till Christmas. You did look so sad.", "not xmas"],
			["Mom", "Here. It's only a day early. You did look so sad.", "eve"], ["Mom", "Here. This is today's. I was only waiting till you'd had something to eat.", "xmas"]],
		"truth": "Nobody's stealing my hats. My mother's been keeping them warm.", "end": "There's a hat box at the back of the closet, with a bow on it. The tag says \"NOT THIS ONE. NOT YET. N.P.\""},

	{"id": "crunch", "from": 2, "title": "The Man Called CrunchDaddy", "lead": "TenderRank's top reviewer. Four hundred reviews. He writes about tenders like they're his own children. He's better than me. Nobody's better than me. Who IS he?",
		"stops": [
			{"at": "pc", "place": "basement", "hint": "Read his latest review. It's on the computer, in the basement. Bring a tissue.", "talk": [["Norb", "\"There is a moment, just before the bite, when the whole world holds its breath.\""], ["Norb", "\"The tender knows. You know. And then... thunder.\""], ["Norb", "...I read it out to the toaster. It popped."], ["Norb", "He posted it from The Greasy Comet. Eleven minutes ago. He's local."]]},
			{"at": "@Wanda", "hint": "He eats at The Greasy Comet. Wanda sees everybody. Ask her.", "talk": [["Norb", "I'm looking for a poet, Wanda. He'd be alone. He'd be chewing."], ["Wanda", "Back booth. Hood up. Sunglasses. Orders a salad, real loud."], ["Norb", "A SALAD?"], ["Wanda", "Then he whispers \"and the usual\". Then he cries a little. Good tipper."]]},
			{"at": "dinerbin", "cast": true, "hint": "Somebody ordered a salad, and never ate it. Check the dumpster, around the side of the diner.", "talk": [["Norb", "Salads. Forty salads. Not one of them's been touched. Somebody wants to be SEEN with a salad."], ["Norb", "And a protein shake. And a parking ticket. For a truck with a SAUCER crossed out on the door."]]}],
		"at": "@Brad", "hint": "Somebody's crossed out a SAUCER on the door of his own truck. I only know one man who'd do that. Brad, on Maple Street. Take a tender. Watch his eyes.", "talk": [["Norb", "Nice day, Brad. Tender?"], ["Brad", "Nah, bro. I'm clean. Chicken, rice, abs."], ["Norb", "It's going cold, Brad. It's losing its thunder."], ["Brad", "...Don't."]],
		"q": ["\"You KNOW CrunchDaddy!\"", "\"You're scared of chicken!\"", "\"You ARE CrunchDaddy!\""], "right": 2,
		"wrong": ["I... yeah. He's a friend. He's a really good writer. Everybody says.", "I'm not SCARED of it, bro. That's the whole problem.", ""],
		"after": [["Brad", "Keep it DOWN! I'm sponsored by a lettuce company!"], ["Norb", "\"And then... thunder.\" You wrote THAT?"], ["Brad", "It just comes OUT, man. I take one bite, and I'm, like... Shakespeare."], ["Norb", "It's the best thing I've ever read."], ["Brad", "...For real?"], ["Norb", "I've got it on my wall, Brad. I hated you so much."], ["Brad", "Bro. You're TruthHound? You wrote \"Golden. Brave. Slightly to the left of perfect\"?"], ["Norb", "You read that?"], ["Brad", "I've got it on my mirror."]],
		"encore": {"mini": "turns:crunch", "then": [["Brad", "That's the best thing either of us has ever done."], ["Norb", "We could send it to a magazine."], ["Brad", "Bro. We could send it to my mom."]]},
		"truth": "CrunchDaddy's Brad. He debunks everything, except a tender.", "end": "He's drafted his next one. \"Tender 406. Ate it with a friend. Tender: three stars.\" He's crossed out the three."},

	{"id": "knows", "from": 4, "title": "The Website That Knows", "lead": "There's a website. It says what I'm doing. Not what I did. What I'm doing. It's called \"IsNorbertUp\". It just said \"YES. HE'S READING THIS.\"",
		"stops": [
			{"at": "pc", "place": "basement", "hint": "It's on the computer. Look at it. Then look BEHIND you.", "talk": [["Norb", "\"2:14 PM. NORBERT IS AT HIS COMPUTER.\" ...Anybody could guess that."], ["Norb", "\"2:15 PM. NORBERT HAS PUT HIS LEFT HAND UP.\""], ["Norb", "...\"2:15 PM. NORBERT HAS PUT IT DOWN AGAIN.\""]],
				"mini": "turns:knows", "then": [["Norb", "It's right. I was JUST about to look for a camera."], ["Norb", "And it's got subscribers."]]},
			{"at": "gnome5", "hint": "There's got to be a camera. Something small, out front, that never blinks. Try under a gnome.", "talk": [["Norb", "No wires. No lens. Just a worm. He looks as surprised as I am."], ["Norb", "And a pencil shaving. Fresh. It's from up there. Somebody's been sharpening. At a window."]]},
			{"at": "idalog", "hint": "A sharp pencil, at a window. I live next door to a woman like that. Check her logbooks, in the back room.", "talk": [["Norb", "\"2:15 PM. LEFT HAND UP.\" It's all here. In pencil. It's word for word."], ["Norb", "There's a stamp inside the cover. \"PROPERTY OF THE LIBRARY. SCANNED DAILY.\" She isn't posting it. Somebody's COLLECTING her."]]}],
		"at": "@Ms. Quill", "hint": "Property of the library. Go and ask Ms. Quill what I'm doing in there.", "talk": [["Norb", "I'm on the INTERNET, Ms. Quill."], ["Ms. Quill", "You're in the archive, Mr. Plunkett. It happens to be ON the internet."]],
		"q": ["\"You've made me a REALITY SHOW?\"", "\"You're selling me to the BUREAU?\"", "\"I'm LOCAL HISTORY?\""], "right": 2,
		"wrong": ["There's no prize, and very little reality. Think quietly.", "They asked. I told them it was reference only.", ""],
		"after": [["Ms. Quill", "Mrs. Hendershot's logs are the only full record of this town. Weather. Deaths. Parking. It just so happens that most of it's you."], ["Norb", "Who'd want to read that?"], ["Ms. Quill", "It's got forty one subscribers."], ["Norb", "...FORTY ONE?"], ["Ms. Quill", "When you were taken, there was nothing on it for a day and a half. The telephone didn't stop."], ["Norb", "Who called?"], ["Ms. Quill", "All of them, Mr. Plunkett."], ["Norb", "...What's it say now?"], ["Ms. Quill", "\"Norbert is at the library. He's got something in his eye.\""]],
		"truth": "Forty one people look at that website before bed. It says I got home. Then they turn the light off.", "end": "There's a new subscriber, since this morning. Forty two. It's my computer. I only wanted to see if I got home."},

	{"id": "gasman", "from": 3, "title": "Who Is GasMan_Dale?", "lead": "\"Swamp gas.\" \"Nice gnomes.\" \"Swamp mint.\" GasMan_Dale's answered every post I've ever made. For eleven years. Who's he WORKING for?",
		"stops": [
			{"at": "swampfile", "hint": "Dale's got an account. I want to know why. Start with the filing cabinet in the Sheriff's office.", "talk": [["Norb", "Every file says \"SWAMP GAS\". Same words as the forum. Same spelling."], ["Norb", "There's a sticker on this one. \"NORBERT, LIGHTS, NIGHT 4,017. ANSWERED.\" Answered."], ["Norb", "And he's got a bookmark in it. \"LIBRARY COMPUTER. ONE HOUR EACH.\""]]},
			{"at": "@Ms. Quill", "hint": "The posts come from the library's computer. Ask Ms. Quill who uses it.", "talk": [["Norb", "Who's on the library computer at three in the morning?"], ["Ms. Quill", "We close at eight, Mr. Plunkett."], ["Norb", "EXACTLY."], ["Ms. Quill", "...He's got a key. He brings his own coffee. It's decaf. He types with one finger."]]},
			{"at": "copcoffee", "hint": "One finger. Decaf. Look at the coffee in the Sheriff's office.", "find": {"kind": "follow", "him": "Sheriff Buckley", "night": true, "seed": 4,
				"notes": ["That's a key. That's the library's key. On HIS belt.", "He's brought his own coffee. He's SMELLING it. Decaf.", "He's practicing. In the air. With ONE FINGER."]}, "talk": [["Norb", "There's a notebook, behind the filters. He writes them out first."], ["Norb", "\"GASMAN_DALE. REPLY 4,016.\" ...They're all to me. Every one of them's to me."]]}],
		"at": "@Sheriff Buckley", "hint": "Unmask him.", "talk": [["Norb", "Dale. Or should I say... DALE."], ["Sheriff Buckley", "That's my name, Norbert."]],
		"q": ["\"You're a BUREAU plant!\"", "\"You're GASMAN DALE!\"", "\"You're hooked on GAS!\""], "right": 1,
		"wrong": ["I can't even keep a fern, son.", "", "That's between me and Marge."],
		"after": [["Sheriff Buckley", "It's got my name in it, son. And a photo. Of me. In the hat."], ["Norb", "But why? Eleven years! Eleven thousand posts! And it's swamp gas, every TIME!"], ["Sheriff Buckley", "You'd put up these long things. Three in the morning. And there'd be nobody there."], ["Sheriff Buckley", "I couldn't think what to say. I only know the one thing."], ["Norb", "...You stayed up?"], ["Sheriff Buckley", "Somebody ought to answer a fella."], ["Norb", "It's still not swamp gas, Dale."], ["Sheriff Buckley", "It's a LITTLE bit swamp gas."]],
		"truth": "GasMan_Dale is the Sheriff. In eleven years he's never once been right. And he's never once not answered.", "end": "There's one he typed at four in the morning, and never sent. \"What if it isn't swamp gas.\" It's been sitting there for seven years."},

	{"id": "snooze", "from": 3, "title": "The Tenth Minute", "lead": "Every alarm clock in the world snoozes for NINE minutes. Not ten. Nine. Where's the tenth minute going? Who's using it?",
		"stops": [
			{"at": "bed", "place": "basement", "turn": true, "hint": "I'm the world's leading expert on snooze. Go back to the lab. The bed.", "talk": [["Norb", "Nine minutes. I've done it six thousand times. But today, I've got a plan."]],
				"mini": "turns:snooze", "then": [["Norb", "Nine minutes. Then it goes off. And right BEFORE it goes off, there's a creak. On the stairs."]]},
			{"at": "@Kiran", "hint": "Clocks are Kiran's department. Circuit Barn.", "talk": [["Norb", "Nine minutes. Where's the tenth one, Kiran?"], ["Kiran", "It's just the gears, man. In the old clocks. Ten wouldn't fit."], ["Norb", "The TRUTH wouldn't fit?"], ["Kiran", "The gear. The gear wouldn't fit."]]}],
		"at": "@Mom", "hint": "There was a creak on the stairs. Only one person in that house makes that creak.", "talk": [["Norb", "Every morning. Nine minutes. And then somebody's on the stairs."], ["Mom", "It's the afternoon, hon. But go on."]],
		"q": ["The BANKS are taking it", "The ALIENS are taking it", "YOU'RE taking it"], "right": 2,
		"wrong": ["They take plenty, honey. But not that.", "Glorna sleeps till noon. ...I mean, who?", ""],
		"after": [["Mom", "I come halfway down. I check you're breathing. And then I go back up."], ["Norb", "Every day?"], ["Mom", "It's a nice minute. It's quiet. You look about six."], ["Norb", "You can have it. You can have the other nine too."], ["Mom", "The other nine's for my coffee."]],
		"truth": "The tenth minute's Mom's. She's had it for thirty years. Nobody tell the banks.", "end": "Mom's got an alarm of her own. It's set for one minute before mine. The label just says \"GO.\""},

	{"id": "shapes", "from": 4, "title": "Boot, Bell, Bone, Ball", "lead": "Nuggets come in four shapes. Boot. Bell. Bone. Ball. Only four. Who chose them? What are they trying to say?",
		"stops": [
			{"at": "nuggetstall", "place": "mall", "hint": "Nugget Nation, in the food court at Pudding Plaza.", "talk": [["Norb", "Boot. Bell. Bell. Bone. They don't come out at random. There's an order. It's a code."], ["Norb", "And there's a sign over the counter. \"HELP W NTED.\" There's a nugget glued on, where the A should be. A boot."], ["Norb", "So BOOT is A. He's put the key to the whole cipher on the wall. The nerve of the man."]]},
			{"at": "@Tammy", "place": "mall", "hint": "Ask the competition. Tammy knows how he thinks.", "talk": [["Tammy", "Mine don't come in shapes, hon. Mine are free."], ["Norb", "What do they mean, Tammy? The boot? The bell?"], ["Tammy", "I only get the bell. He brings me one. Every day at three. He puts it on a napkin."], ["Norb", "Every day? Does he say anything?"], ["Tammy", "He says, \"This one came out good.\" Then he goes red, and he walks into the pretzel stand."], ["Norb", "...So it's a CODE, and it's got a timetable."]]},
			{"at": "@Hank", "place": "mall", "hint": "Get inside. Go undercover. Ask Hank to show you the line.", "talk": [["Norb", "I'd like to see the line. I'm just a man who likes a line."], ["Hank", "You're late. Put this on. It's a paper hat."], ["Norb", "...Over the trilby?"], ["Hank", "Under it, if you like. Break's at three."]], "mini": "line", "then": [["Norb", "Four hours. Six hundred boots. My cover's perfect. He's even given me a name tag."], ["Norb", "Boot, bell, bone, ball. I've written it all down. It just says AAAAA."], ["Norb", "And at three o'clock he went through two hundred bells, and picked one. He's either sending a message, or he's got a very good eye for a bell."]]}],
		"at": "@Hank", "place": "mall", "hint": "The message is clear. Tell Hank you've cracked it.", "talk": [["Norb", "I've cracked it, Hank. I know what you're trying to say. It's been over your counter the whole time."], ["Hank", "Go on."]],
		"q": ["\"It's a NAVAL code!\"", "\"You need HELP!\"", "\"It's a love letter to TAMMY!\""], "right": 1,
		"wrong": ["I get seasick on an escalator, son.", "", "It's not. ...Did she SAY something? What did she say?"],
		"after": [["Hank", "Sure do. That's why I put the sign up."], ["Norb", "And I'm the only one who DECODED it."], ["Hank", "You're the only one who showed up. Here's your nine dollars."], ["Norb", "What nine dollars?"], ["Hank", "For the shift."], ["Norb", "That was a job? I've had a job?"],
			["Hank", "You talk to the nuggets. They come out better for it. You're on again Thursday."], ["Norb", "NOBODY can know about this."], ["Hank", "You're Employee Of The Month, son. There's a photo."]],
		"truth": "The nuggets don't mean anything. He had four molds. I went undercover so well that I got paid.", "gift": "ninedollars", "end": "He's kept my paper hat. It's on a hook, behind the fryer. The hook's got my name on it. He's had it laminated."},

	{"id": "crow", "from": 4, "title": "The Best Dressed Man In Ohio", "lead": "Gus's scarecrow's got a new hat. AGAIN. That's six this month. He doesn't have a job. He doesn't have legs. Where's he getting the money?",
		"stops": [
			{"at": "scarecrow", "place": "farm", "hint": "Take a good look at him. Tillery Farm.", "talk": [["Norb", "Felt. Silk band. Hand stitched. That's a better hat than mine."], ["Norb", "I don't like him. I've NEVER liked him."], ["Norb", "There's a receipt in his straw. \"REGINALD'S HATS. PAID IN FULL. IN BOTTLE CAPS.\""]]},
			{"at": "@Reginald", "place": "mall", "hint": "Ask at the hat shop, at Pudding Plaza.", "talk": [["Norb", "Who's buying hats with bottle caps?"], ["Reginald", "Most agreeable customers, sir. About forty of them."], ["Norb", "Forty?"], ["Reginald", "Small gentlemen. Black coats. They stand in line beautifully."]]},
			{"at": "@Gus", "place": "farm", "hint": "Forty small gentlemen in black coats. Ask Gus what comes at night.", "talk": [["Norb", "Your scarecrow. Does he work, Gus?"], ["Gus", "Him? Never scared a thing. Crows sit all over him."], ["Norb", "...They sit on him?"], ["Gus", "Every night. They seem to talk."]]}],
		"at": "scarecrow", "place": "farm", "hint": "Go and look him in the button.", "talk": [["Norb", "All right, straw man. It's just you and me. Who's buying you the hats?"]],
		"doubt": {"mini": "turns:crow", "then": [["Norb", "Hang on. Nobody's come to sit with me."], ["Norb", "They LIKE him."]]},
		"q": ["He's ALIVE, and he's got a credit card", "Reginald's in LOVE with him", "The CROWS are buying them"], "right": 2,
		"wrong": ["He didn't blink. He's good. Or he's buttons.", "I've seen how Reginald looks at that hat. But he looks at EVERY hat like that.", ""],
		"after": [["Norb", "He's the only one out here who never chased them off. So they bring him things."], ["Norb", "Caps. Buttons. A hat."], ["Norb", "He's the worst scarecrow in Ohio. And he's got forty friends."], ["Norb", "I've got a hat. Does anybody want to sit on my arms?"], [null, "flutter"], ["Norb", "...One. I've got one. Don't move, Norbert. Don't ANYBODY move."]],
		"truth": "The crows dress him, because he's never once scared them. He's terrible at his job. He's great at everything else.", "end": "There's a hat box in the straw. It isn't his size. There's a button on the lid, and it's the one off MY coat."},
]


static var _all: Array = []
## Every case there is, with the ones from extras/.
static var LIST: Array:
	get:
		if _all.is_empty(): _all = TOWN + Extras.lists("CASES")
		return _all


static func find(id: String) -> Dictionary:
	if id == "tip":
		return Tips.now()
	if id == "daily":
		return Daily.now()
	if id == "petty":
		return Petty.now()
	if id == "hiding":
		return Secrets.now()
	if Sides.mine(id):
		return Sides.now(id)
	var i := nth(id)
	return _his_way_round(Plus.mix(LIST[i])) if i >= 0 else Chores.find(id)


static var _turned := {}
## Two stops that can go in either order: the first of them has "either", with what's said if he goes to the second one first
## ("talk") and then to this one ("next"). Which way round he's done it is in G.looked till the case is closed.
static func _his_way_round(c: Dictionary) -> Dictionary:
	if not G.looked.has("either_" + str(c.get("id", ""))): return c
	var k := "%s%s" % [c.id, Plus.changed(c.id)]
	if _turned.has(k): return _turned[k]
	var n := c.duplicate()
	n.stops = c.stops.duplicate()
	for i in c.stops.size() - 1:
		if not c.stops[i].has("either"): continue
		var a: Dictionary = c.stops[i].duplicate()
		var b: Dictionary = c.stops[i + 1].duplicate()
		b.merge({"talk": a.either.get("talk", b.talk), "slot": i + 1}, true)
		a.merge({"talk": a.either.get("next", a.talk), "slot": i, "hint": "Now the other one. " + str(a.hint) if a.either.is_empty() else "Now %s, at the other stand. They'll have SEEN me." % str(a.at).trim_prefix("@")}, true)
		a.erase("either")
		n.stops[i] = b
		n.stops[i + 1] = a
		break
	_turned[k] = n
	return n


## Where a case goes next: {at, hint}. Nothing once it is closed.
static func next(id: String) -> Dictionary:
	if id == "petty":
		return Petty.next()
	if id == "hiding":
		return Secrets.next()
	if Sides.mine(id):
		return Sides.next(id)
	if id == "last":
		if not G.cases.has("last") or G.cases.last < 0:
			return {}
		return [{"at": "basement:cork", "hint": "All those loose ends. Lay them out on The Board, in the basement."}, {"at": "bingodoor", "hint": "Tonight. The bingo hall. Gravy Boulevard, east of the lanes."}][int(G.cases.last)]
	var c := find(id)
	var n := int(G.cases.get(id, 0))
	if c.is_empty() or n < 0 or not is_open(id):
		return {}
	return _said_so(c.stops[n] if n < c.stops.size() else c)


## Where the next thing to do hangs on something he chose: "hints" is {when (on_the_day.gd): what it says then}.
## Somebody in a store is only there when he's close by and it's open: till then it's "door" he's after.
static func _said_so(s: Dictionary) -> Dictionary:
	if s.has("door") and Game.me != null and Game.me.place != null and Game.me.place.things.has(s.door) and not Game.me.place.things.has(s.at): return s.merged({"at": s.door}, true)
	if not s.has("hints"): return s
	for k: String in s.hints: if OnTheDay.fits(k): return s.merged({"hint": s.hints[k]}, true)
	return s


## Whether it's been long enough since another case was closed: "rest" is [which, how many cases since]. An hour and a half of play
## does as well, for when there aren't that many left. In a save from before this was kept, it was closed long ago.
static func rested(q: Array) -> bool:
	if int(G.cases.get(q[0], 0)) >= 0 or Plus.changed(q[0]): return false
	var had: Array = Extras.box("pace").get("shut_at", {}).get(q[0], [0, -INF])
	return closed() - int(had[0]) >= int(q[1]) or G.seconds - float(had[1]) >= 5400.0


## How many of a case's clues he's got, and how many there are. Nothing for the ones that aren't kept that way.
static func clues(id: String) -> Vector2i:
	var c := find(id)
	var all: int = c.get("stops", []).size()
	if id == "last" or c.has("chore") or c.has("tip") or id in ["petty", "hiding"] or Sides.mine(id): return Vector2i.ZERO
	var n := int(G.cases.get(id, 0))
	if n < 0: return Vector2i(all, all)
	n = mini(n, all)
	return Vector2i(n - (1 if n > 0 and Clues.still_on(c.stops[n - 1]) else 0), all) # a mission's clue comes at the end of it


## The same, in words.
static func tally(id: String) -> String:
	var n := clues(id)
	return "" if n.y == 0 else "%d of %d clue%s" % [n.x, n.y, "" if n.y == 1 else "s"]


## The answers to a case, in the order they're offered. Every town has its own, or the right one's nearly always in the middle.
static func dealt(c: Dictionary) -> Array:
	var l: Array = range(c.q.size())
	var r := RandomNumberGenerator.new() # what's left over when a hash is divided by three only goes by its last letter
	r.seed = hash([NewTown.number(), "answers", str(c.id)])
	for i in range(l.size() - 1, 0, -1):
		var n := r.randi() % (i + 1)
		var was: int = l[i]
		l[i] = l[n]
		l[n] = was
	return l


## Cases turn up as the story goes along.
static func is_open(id: String) -> bool: return Pace.lets(id) and could(id)


## Whether the story's got far enough for it. Whether it has turned up yet is for Pace to say.
static func could(id: String) -> bool:
	var c := find(id)
	if id == "last":
		return true
	if c.has("client") and not Clients.known(id): return false # nobody's knocked yet
	if int(G.cases.get(id, 0)) > 0: return true # he's on it already, in a save from when it turned up sooner
	if c.has("thread") and not Wall.tied(id): return false # it's three photos on the wall, till he sees what they've got in common
	if int(G.cases.get(id, 0)) == 0 and c.get("needs", []).any(func(k: String) -> bool: return int(G.cases.get(k, 0)) >= 0):
		return false
	if c.has("rest") and int(G.cases.get(id, 0)) == 0 and not rested(c.rest): return false
	return reached(c)


## Whether the story has come as far as a case needs.
static func reached(c: Dictionary) -> bool: return Game.me.story.at_least(c.since) if c.has("since") else G.chapter >= int(c.get("from", 1))


static var _nth := {}

## Its place in the list, or -1.
static func nth(id: String) -> int:
	if _nth.is_empty():
		for i in LIST.size(): _nth[LIST[i].id] = i
	return _nth.get(id, -1)


static func closed() -> int:
	var n := 0
	for c: Dictionary in LIST:
		n += 1 if int(G.cases.get(c.id, 0)) < 0 else 0
	return n


## The next one he's already started, for when he finishes with another.
static func unfinished() -> String:
	for c: Dictionary in LIST:
		if int(G.cases.get(c.id, 0)) > 0: return c.id
	return ""


## The first step of the mission a case turns into, for the ones that can be played over.
static func mission(id: String) -> String:
	for s: Dictionary in find(id).get("stops", []):
		if s.has("story") and (Story.ASIDES + Extras.lists("ASIDES")).has((s.story as String).get_slice("_", 0)): return s.story
	return ""


## Which part of The Files it goes in: the main story, something he can do in a few minutes, or something that'll take a while.
## The main story's chapters after the ending are cases, but nobody'd call them that.
static func part(id: String) -> int:
	if id in ["ch7", "ch8", "ch9", "dayoff", "whospoon", "escaped", "ch10", "ch11", "last"]: return 0
	if id == Track.STORY: return part(Track._mission().get("id", "")) if Track.kind(id) == "MISSION" else 0 # a mission goes where its case does
	if id == "": return 2
	if Sides.mine(id): return 3
	return 2 if id == "hiding" or find(id).get("stops", []).any(func(s: Dictionary) -> bool: return s.has("story")) else 1


## The page that lists them all.
class Files extends Mini:
	const PARTS := ["MAIN STORY", "QUICK CASES", "LONG EPISODES", "AROUND TOWN", "CLOSED"]
	const ROOM := 412.0 # how much of the list there's room for
	var at_ := 0
	var top := 0 # the first line on the page. A line is a case, or what a few of them come under
	var lines: Array = [] # a number for each case, its place in ids(), and words for what's over them
	var again := "" # a mission he wants to do over
	var stickers: Texture2D = Art.pic("stickers")
	var onto := "" # the one he wants to see on the map
	var by := {} # a word on where each of them goes

	func begin() -> void:
		sheet = Control.new()
		sheet.clip_contents = true
		sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
		sheet.draw.connect(_page)
		sheet.draw.connect(func() -> void: trails_off(sheet, tall, scroll))
		add_child(sheet)
		var rows := ids()
		for k: String in rows:
			if not _shut(k) and k in rows and Game.me.story.case_wait(k) == "" and not Otherwise.lost(Game.me): by[k] = Atlas.word(k)
		at_ = maxi(0, rows.find(Track.now()))
		pins = Game.me.story.pinned()

	func auto() -> void:
		end()

	var sheet: Control # the page on the right, which cuts off whatever's still to come
	var scroll := 0.0
	var tall := 0.0
	var shown_ := -1

	var pins: Array = [] # Story.pinned()
	var ids_: Array = [] # nothing opens or shuts while he's reading

	func ids() -> Array:
		if ids_.is_empty(): ids_ = _ids()
		return ids_

	func _ids() -> Array:
		var l: Array = []
		for c: Dictionary in Cases.LIST:
			if Cases.is_open(c.id):
				l.append(c.id)
		# what he's in the middle of, then what's new, in the order it turned up
		l.sort_custom(func(a: String, b: String) -> bool:
			var x := int(G.cases.get(a, 0)) > 0
			var y := int(G.cases.get(b, 0)) > 0
			return x if x != y else Pace.rank(a) * 1000 + Cases.nth(a) < Pace.rank(b) * 1000 + Cases.nth(b))
		if G.cases.has("last"):
			l.push_front("last")
		if Tips.on():
			l.append("tip")
		if Daily.on():
			l.append("daily")
		if Petty.on():
			l.append("petty")
		if Secrets.on() and Secrets.ready():
			l.push_front("hiding")
		l += Sides.listed()
		for c: Dictionary in Chores.open(): # the ones he's on
			if G.follow == c.id or int(G.cases.get(c.id, 0)) > 0: l.append(c.id)
		if Track.story_goal() != "": l.push_front(Track.STORY)
		var out: Array = []
		lines.clear()
		for i in PARTS.size():
			var some := l.filter(func(k: String) -> bool: return (4 if _shut(k) else Cases.part(k)) == i)
			if some.is_empty(): continue
			lines.append("%s: %d" % [PARTS[i], some.size()] if i > 0 else PARTS[i])
			for k: String in some:
				lines.append(out.size())
				out.append(k)
		return out

	func _tall(n: int) -> float: return 27.0 if lines[n] is String else 37.0

	## Where a line goes, or nowhere, if it's off the page.
	func spot(n: int) -> Rect2:
		if n < top: return Rect2()
		var y := 0.0
		for i in range(top, n): y += _tall(i)
		return Rect2(area.position + Vector2(20, 60 + y), Vector2(370, _tall(n) - 4)) if y + _tall(n) <= ROOM else Rect2()

	func row(i: int) -> Rect2: return spot(lines.find(i))

	func on_page(i: int) -> bool: return row(i).has_area()

	## Moves the page along till what he's on is there, and what it comes under, if it's the first of them.
	func _turn() -> void:
		if ids().is_empty(): return
		var n := lines.find(at_)
		if n > 0 and lines[n - 1] is String: top = mini(top, n - 1)
		top = mini(top, n)
		while not spot(n).has_area(): top += 1

	func step(dt: float) -> void:
		_turn()
		if shown_ != at_:
			shown_ = at_
			scroll = 0.0
		_slide((Input.get_action_strength("g_farther") - Input.get_action_strength("g_near")) * dt * 420.0)
		sheet.queue_redraw()

	func _slide(d: float) -> void:
		scroll = clampf(scroll + d, 0.0, maxf(0.0, tall - sheet.size.y))

	func _input(e: InputEvent) -> void:
		if ended:
			return
		var n := ids().size()
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % maxi(1, n)
		elif e.is_action_pressed("g_up"): at_ = (at_ + maxi(1, n) - 1) % maxi(1, n)
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			choose()
		elif e.is_action_pressed("g_map") and mappable():
			onto = ids()[at_]
			get_viewport().set_input_as_handled()
			end()
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_prev") or e.is_action_pressed("g_right") or e.is_action_pressed("g_left"):
			flip = true
			leaf = 1 if e.is_action_pressed("g_next") or e.is_action_pressed("g_right") else -1
			get_viewport().set_input_as_handled()
			end()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_board"):
			get_viewport().set_input_as_handled()
			end()
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP] and mouse_at(e).x > area.position.x + 400:
			_slide(44.0 if e.button_index == MOUSE_BUTTON_WHEEL_DOWN else -44.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP]:
			at_ = clampi(at_ + (1 if e.button_index == MOUSE_BUTTON_WHEEL_DOWN else -1), 0, maxi(0, n - 1))
		elif e is InputEventMouseMotion:
			for i in n:
				if on_page(i) and row(i).has_point(mouse_at(e)): at_ = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in n:
				if on_page(i) and row(i).has_point(mouse_at(e)):
					at_ = i
					choose()

	func choose() -> void:
		if ids().is_empty(): return
		var id: String = ids()[at_]
		if _shut(id):
			again = Cases.mission(id)
			if again != "":
				Sound.play("clue")
				end()
			return
		if id != Track.now() or not Game.me.errand.is_empty(): # he may only want to drop what he asked the way to
			Sound.play("item")
			Hints.used("track")
			Track.pick(id)
		elif Track.can_stop():
			Sound.play("tick")
			Track.stop()

	## Whether the map has somewhere to point to, for the one he's reading.
	func mappable() -> bool:
		if ids().is_empty() or _shut(ids()[at_]) or not Atlas.mapped(Game.me.place.key) or Otherwise.lost(Game.me): return false
		var p := Track.where(ids()[at_])
		return Game.me.story.target(_thing(ids()[at_])) != null if p == Game.me.place.key else Atlas.named(p) != ""

	func _shut(id: String) -> bool: return id != Track.STORY and Cases.next(id).is_empty()

	func _draw() -> void:
		frame("THE BASEMENT FILES", "")
		folder()
		_standing()
		var l := ids()
		if l.is_empty(): # just a town, on a quiet day
			middle(area.get_center() + Vector2(0, -14), "Nothing's open. Nothing's even AJAR.", 26, UI.TEXT)
			middle(area.get_center() + Vector2(0, 22), "That's the most suspicious thing I've ever seen.", 21, UI.DIM)
			return
		for n in range(top, lines.size()):
			var r := spot(n)
			if not r.has_area(): break
			if lines[n] is String:
				text(r.position + Vector2(2, 19), lines[n], 18, UI.AMBER, Kit.bold)
				var from := 12.0 + Kit.bold.get_string_size(lines[n], HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
				draw_line(r.position + Vector2(from, 13), r.position + Vector2(r.size.x, 13), Color(UI.AMBER, 0.3), 1.0)
				continue
			var i: int = lines[n]
			var id: String = l[i]
			var shut := _shut(id)
			draw_rect(r, Color("d8bf8a").darkened(0.5 if shut else (0.0 if i == at_ else 0.18)))
			draw_rect(Rect2(r.position + Vector2(0, -3), Vector2(90, 3)), Color("d8bf8a").darkened(0.5 if shut else (0.0 if i == at_ else 0.18))) # the folder's tab
			if i == at_:
				draw_rect(r.grow(2), UI.GREEN, false, 3)
			var name_ := Track.title(id)
			var px := 23
			var where: String = by.get(id, "")
			var small := 16
			while small > 11 and Kit.bold.get_string_size(where, HORIZONTAL_ALIGNMENT_LEFT, -1, small).x > 92.0: small -= 1
			var room := 340.0 if shut else minf(238.0, r.size.x - 50.0 - Kit.bold.get_string_size(where, HORIZONTAL_ALIGNMENT_LEFT, -1, small).x)
			while px > 17 / Kit.large and Kit.bold.get_string_size(name_, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > room: px -= 1
			if Kit.bold.get_string_size(name_, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > room: # all of it is on the page next to it
				while name_.length() > 8 and Kit.bold.get_string_size(name_ + "...", HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > room: name_ = name_.left(-1)
				name_ = name_.strip_edges().trim_suffix(":") + "..."
			text(r.position + Vector2(12, 24), name_, px, Color("efe2c0") if shut else Color("2a2018"), Kit.bold)
			var got := Cases.clues(id)
			var begun := got.y > 0 and got.x > 0 and not shut
			if where != "":
				_right(r.position + Vector2(r.size.x - 30, 14 if begun else 22), where, small, Color("2f5a38"))
			if begun: _right(r.position + Vector2(r.size.x - 30, 29 if where != "" else 23), "%d of %d" % [got.x, got.y], 15 if where != "" else 19, Color("6a3a20"))
			if not shut and Track.where(id) == Game.me.place.key: # the next bit's in this very place
				draw_colored_polygon(PackedVector2Array([r.position + Vector2(2, 9), r.position + Vector2(9, 16), r.position + Vector2(2, 23)]), Color("2a7a4a"))
			if id in pins:
				draw_line(r.position + Vector2(4, 2), r.position + Vector2(-2, -4), Color("e8e8f0"), 2.0)
				draw_circle(r.position + Vector2(-4, -6), 5, Color("d8322a"))
			if Track.now() == id:
				draw_circle(r.position + Vector2(r.size.x - 17, 16), 8, Color("d8322a"))
		if l.any(func(k: String) -> bool: return not _shut(k) and Track.where(k) == Game.me.place.key):
			var o := area.position + Vector2(32, 516)
			draw_colored_polygon(PackedVector2Array([o + Vector2(0, -14), o + Vector2(7, -7), o]), UI.GREEN)
			text(o + Vector2(14, 0), "next bit's %s" % ("in town" if Game.me.place.key == "pudding" else "right here"), 17 if Settings.large else 20, UI.DIM)
		if top > 0:
			draw_colored_polygon(PackedVector2Array([area.position + Vector2(370, 54), area.position + Vector2(390, 54), area.position + Vector2(380, 42)]), UI.AMBER)
		if not spot(lines.size() - 1).has_area():
			draw_colored_polygon(PackedVector2Array([area.position + Vector2(370, 476), area.position + Vector2(390, 476), area.position + Vector2(380, 488)]), UI.AMBER)
		var id: String = l[at_]
		var page := Rect2(area.position + Vector2(410, 58), Vector2(450, 414))
		Filing.folder(self, page, 6.0)
		Filing.clip(self, page.position + Vector2(326, 3), -0.05, 0.8)
		sheet.position = page.position + Vector2(0, 6)
		sheet.size = Vector2(450, page.size.y - 48)
		if _shut(id):
			if Cases.mission(id) != "":
				draw_rect(Rect2(page.position + Vector2(12, 374), Vector2(426, 32)), Color("3a6a3a"))
				text(page.position + Vector2(24, 397), "%s: play this one again" % Controls.key("use"), 21, Color("f4efdc"), Kit.bold)
				var b := "%d of %d badges" % Badges.count(id)
				text(page.position + Vector2(428 - Kit.bold.get_string_size(b, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x, 396), b, 18, Color("ffd05a"), Kit.bold)
		else:
			var on := Track.now() == id
			draw_rect(Rect2(page.position + Vector2(12, 374), Vector2(426, 32)), Color("a83028") if on else Color("3a6a3a"))
			text(page.position + Vector2(24, 397), does(id), 20, Color("f4efdc"), Kit.bold)
			if mappable():
				var see := "%s Map" % Controls.key("map")
				text(page.position + Vector2(428 - Kit.bold.get_string_size(see, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x, 397), see, 20, Color("f4efdc"), Kit.bold)
		if tall > sheet.size.y + 4.0:
			draw_rect(Rect2(page.end.x - 6, page.position.y + 6 + scroll / tall * sheet.size.y, 4, sheet.size.y * sheet.size.y / tall), Color("a83028", 0.6))
			if scroll < tall - sheet.size.y - 4.0:
				var on_ := "%s: read on" % Controls.key("farther")
				text(Vector2(page.end.x - Kit.ui.get_string_size(on_, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x, page.end.y + 27), on_, 18, UI.DIM)

	func _right(at: Vector2, s: String, px: int, c: Color) -> void:
		draw_string(Kit.bold, at - Vector2(Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x, 0), s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)

	## What the button does to this one, or what it's done already.
	func does(id: String) -> String:
		var use := Controls.key("use")
		if Track.now() != id: return "%s: track this one" % use
		if not Game.me.errand.is_empty(): return "%s: back to tracking this one" % use
		if id == Track.STORY: return "Tracking this one"
		if Track.can_stop(): return "Tracking this one.  %s: stop" % use
		return "Tracking this one" if Track.on_case() else "Tracking this one, as soon as I can"

	## What there is to go to for it, in the place he's in.
	func _thing(id: String) -> String:
		var st := Game.me.story
		return st.goal_id() if id == Track.STORY else str(Cases.next(id).get("at", "")).get_slice(":", str(Cases.next(id).get("at", "")).count(":")) if st.case_wait(id) == "" else ""

	## Where that is, if it's somewhere he knows.
	func _where_is(y: float, id: String) -> float:
		var p := Track.where(id)
		var words := Atlas.whereabouts(_thing(id), p) if p == Game.me.place.key and _thing(id) != "" else "Right here." if p == Game.me.place.key else Atlas.whereabouts("", p, id) if Atlas.named(p) != "" else ""
		return y if words == "" else _para(y, Kit.bold, words, 19, Color("3a6a3a"))

	## The page itself. It's as long as it needs to be, so it slides.
	func _page() -> void:
		if ids().is_empty(): return
		var id: String = ids()[at_]
		var c := Cases.find(id)
		var ink := Color("2a2420")
		var red := Color("a83028")
		var y := 8.0 - scroll
		sheet.draw_set_transform(Vector2(384, 58 - scroll), (absi(id.hash()) % 7 - 3) * 0.05)
		sheet.draw_texture_rect_region(stickers, Rect2(-52, -52, 104, 104), Art.sticker(id))
		sheet.draw_set_transform(Vector2.ZERO)
		y = _para(y, Kit.bold, Track.title(id), 28, ink, 300)
		if not _shut(id) and _waits(id): y = _para(y, Kit.bold, "The main story waits.", 19, Color("3a6a3a"), 300)
		y += 6
		y = maxf(y, 112.0 - scroll)
		if id == Track.STORY:
			_story(y, ink)
			return
		var lead: String = c.get("lead", "The pie. The balloons. The hats. The tenders. It's all ONE thing. It's always been one thing.")
		var n := Cases.next(id)
		if n.is_empty():
			y = _para(y, Kit.hand, lead, 22, Color("23407a")) + 12
			y = _para(y, Kit.hand, c.get("truth", "It was a party. It was MY party."), 22, ink) + 12
			if Ways.note(id) != "": y = _para(y, Kit.hand, Ways.note(id), 21, Color("3a6a3a")) + 12
			if c.has("end"):
				var knew := Np.knew(c.end)
				var high := 19.0 + Kit.bold.get_height(19) + Kit.hand.get_multiline_string_size(c.end, HORIZONTAL_ALIGNMENT_LEFT, 410, 21).y + (Kit.hand.get_multiline_string_size(knew, HORIZONTAL_ALIGNMENT_LEFT, 410, 23).y if knew != "" else 0.0)
				Filing.sheet(sheet, Rect2(10, y, 426, high), Filing.NOTE)
				Filing.tape(sheet, Vector2(330, y + 2), 0.04, 66.0)
				y = _para(y + 7, Kit.bold, "LOOSE END", 19, red)
				y = _para(y, Kit.hand, c.end, 21, red)
				if knew != "": y = _para(y, Kit.hand, knew, 23, Color("3a6a3a"))
				y += 14
			y = Badges.draw(sheet, id, y)
			Filing.stamp(sheet, Vector2(190, 82 - scroll), "CLOSED", 28, Color(red).lightened(0.15), -0.1)
		else:
			if id in pins: y = _para(y, Kit.bold, "Red pin: there's a loose end in this one, for The Board.", 19, red) + 8
			y = _para(y, Kit.bold, "NEXT", 19, Color("3a6a3a"))
			y = _para(y, Kit.hand, Game.me.story.case_hint(id), 22, ink)
			y = _where_is(y, id) + 12
			var got := Cases.clues(id)
			if got.y > 0:
				var words := Cases.tally(id).to_upper() + (": TIME TO NAME NAMES" if got.x == got.y else "")
				var under: bool = 40.0 + Kit.bold.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x > 418.0 - got.y * 24 # a lot of them get a line of their own
				var down := y + (39.0 if under else 13.0)
				for i in got.y:
					sheet.draw_circle(Vector2(28 + i * 24 if under else 418 - (got.y - 1 - i) * 24, down), 8, red if i < got.x else Color(red, 0.2))
				y = _para(y, Kit.bold, words, 19, red) + (36 if under else 10)
			var have := [] if Clues.from_memory(id) else Clues.got(id)
			if not have.is_empty():
				y = _para(y, Kit.bold, "WHAT I'VE GOT", 19, red)
				for q: String in have: y = _para(y, Kit.hand, q, 22, Color("23407a")) + 5
				y += 7
			y = _para(y, Kit.hand, lead, 22, Color("23407a"))
		tall = y + scroll

	## What they make of him, along the bottom.
	func _standing() -> void:
		var at := area.position + Vector2(410, 503)
		text(at + Vector2(0, 27), Standing.next(), 14 if Settings.large else 16, UI.DIM)
		text(at, "Credibility %d: %s" % [G.cred, Standing.name_of()], 17 if Settings.large else 19, Standing.GOLD, Kit.bold)
		draw_rect(Rect2(at + Vector2(0, 7), Vector2(300, 5)), Color(UI.DIM, 0.35))
		draw_rect(Rect2(at + Vector2(0, 7), Vector2(300 * Standing.along(G.cred), 5)), Standing.GOLD)

	## A long one, that keeps him from the main story. What sort the others are is over them in the list.
	func _waits(id: String) -> bool:
		return id != Track.STORY and Track.kind(id) != "CHORE" and Cases.part(id) == 2 and Track.kind(Track.STORY) == "MAIN STORY" and Track.story_goal() != ""

	## The main story, or the mission he's in the middle of: what he's meant to be doing, and what's happened so far.
	func _story(y: float, ink: Color) -> void:
		var ui := Game.me.ui
		y = _para(y, Kit.bold, "NEXT", 19, Color("3a6a3a"))
		y = _para(y, Kit.bold, ui.goal_label.text, 23, ink) + 2
		if ui.goal_sub.text != "": y = _para(y, Kit.hand, ui.goal_sub.text, 22, ink)
		y = _where_is(y, Track.STORY)
		y = _para(y + 12, Kit.bold, "SO FAR", 19, Color("a83028"))
		for q: String in Recall.so_far(Game.me): y = _para(y, Kit.hand, q, 22, Color("23407a")) + 4
		tall = y + scroll

	func _para(y: float, f: Font, s: String, px: int, c: Color, wide := 410) -> float:
		sheet.draw_multiline_string(f, Vector2(20, y + f.get_ascent(px)), s, HORIZONTAL_ALIGNMENT_LEFT, wide, px, -1, c)
		return y + f.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, wide, px).y

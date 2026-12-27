class_name Spy
extends RefCounted
## Spy gear. SPOILERS: docs/spoilers/spy-SPOILERS.md
## There's a catalog under Norb's mattress. He's had it since he was seven. He isn't allowed to buy anything in it, and he
## hasn't got the money anyway. So: he gets himself allowed, one signature at a time, and he earns the money by doing a
## bit of discreet work for people, who leave him notes behind a loose brick. (The small games are spy_games.gd.)
##
## Extras.box("spy"): met (he's shown us the catalog), level (0 to 3, who he's allowed to be), ring, got_<item>, way_<item>
## (seconds till it turns up behind the brick, and then 0.1), best_<job> (1 to 3 stars, 4 for a mess), jobs, slot_<0 to 2>,
## last, land (what his country's called), nose_<who> (they've met him in disguise), pass (satellite pictures he has had).

const NEWS := {"spy": {"when": ["card", 5], "in": "basement", "thing": "sp_catalog", "say": ["Under the mattress", "There's a corner of something sticking out. He's had it since he was seven."], "c": "7ad8c8"}}
const NAMES := {"The Catalog": "7ad8c8"}
const HATS := [["sp_nose", "Disguise No. 4", "It's a hat, glasses, a nose, and a mustache. Underneath, I've got glasses, a nose and a mustache.", "won"], ["sp_dish", "The Big Ear (Wearable)", "It turns when I turn. I heard a man two streets away decide against soup.", "won"]]
const MEDALS := {"sp_gear": ["Fully Equipped", "Everything in the catalog. I was SEVEN when I circled it.", "Get one of everything in the spy catalog."],
	"sp_jobs": ["Discreet Inquiries", "Fifteen secrets. I've told nobody. I've told Biscuits.", "Do every job that's left behind the loose brick."],
	"sp_state": ["A Government", "Population: one. Possibly two. She's thinking about it.", "Get allowed to order from the last page of the catalog."]}
const FACTS := ["During the war they trained a cat to be a spy. It cost twenty million dollars. It went to look at a TAXI.", "Invisible ink's just lemon juice. Every lemon's a LETTER, if you think about it. I think about it.",
	"The spy's never the man in the dark glasses. It's the one who holds the door. Say thank you. But say it slowly.", "Pigeons used to carry cameras. They'd take a hundred pictures. Ninety nine of them were of the OTHER pigeons.",
	"The first rule of tailing somebody is, don't look at them. The second rule is, don't look at anything ELSE for too long, either.", "A code's when you swap the words. A cipher's when you swap the letters. If you mix them up, that's a sandwich.",
	["basement", "There's a loose tile in here with a secret behind it. It's more tile."], ["night", "This is when the satellites are easiest to see. It's also when I'm easiest to see. By satellite."], ["@Sheriff Buckley", "You leave prints on everything you touch. You could follow his from here to the doughnuts."]]

const BRICK := Vector3(75.2, 0, 35.3) # in town, between the library and the station
const WAIT := 40.0 # allow six weeks for delivery

## name, dollars, who's allowed to have it, what the catalog says, what he says, what they write back if he isn't allowed, and what it's good for
const GEAR := {
	"ring": ["Decoder Ring", 0, 0, "BE THE ONLY ONE WHO KNOWS! (Except us.) Eleven box tops and one stamp.", "I sent off for it. I was seven. \"Allow six weeks.\" It's been a bit longer than that.", "", "for reading what isn't meant for him"],
	"paper": ["Newspaper With Holes", 12, 1, "NOBODY SUSPECTS A READER! Eye holes cut by hand. State your hat size.", "It's got REAL news in it. From 1987. I don't mind. I'll be looking through it.", "\"Dear Sir or Boy. This item is only for persons with a signed note from their mother.\"", "for following people"],
	"kit": ["Fingerprint Kit", 20, 1, "EVERYBODY TOUCHES SOMETHING! Brush, powder, and forty little cards.", "I've always wanted to dust. That's the only way I've ever wanted to dust.", "\"Dear Sir or Boy. Powders are not sent to anybody without a mother.\"", "for finding out who touched it"],
	"nose": ["Disguise No. 4", 15, 1, "YOUR OWN MOTHER WON'T KNOW YOU! Hat, spectacles, nose, mustache.", "What were One to Three? They won't say. That's how good they were.", "\"Dear Sir or Boy. We can see from your handwriting that you'd only wear it to bed.\"", "for not being Norbert"],
	"ear": ["The Big Ear", 35, 2, "HEAR A PIN DROP! (Pin not included.) Range: one park.", "It's a dish. On a handle. With headphones. I've dreamed about the headphones.", "\"Dear Mr. Plunkett. This item is for licensed investigators. Your library card isn't a license.\"", "for listening from a long way off"],
	"car": ["The Mouse Car", 45, 2, "IT GOES WHERE YOU DON'T FIT! With a real camera, and a real horn.", "It's a car. With a camera. For under the furniture. Who thought of that? I'd like to shake their hand. With a glove.", "\"Dear Mr. Plunkett. We asked if you had a license. You sent a drawing of one.\"", "for looking under things"],
	"specs": ["Looking Behind You Glasses", 28, 2, "WHO'S THERE? NOW YOU'LL KNOW!", "There's a little mirror in each side. I can see where I've been.", "\"Dear Mr. Plunkett. Two people have already walked into the sea.\"", "for a bit more warning, when he's following somebody"],
	"sat": ["Satellite (One Twelfth)", 90, 3, "YOURS ON WEDNESDAYS! Governments only, please.", "It's a share. In a satellite. It goes right over my house. It'd be rude not to.", "\"Dear Mr. Plunkett. Sorry. This one's only for governments. Are you a government?\"", "for looking at the whole town, from above"]}
const ORDER := ["ring", "paper", "kit", "nose", "ear", "car", "specs", "sat"]
const LEVELS := ["A BOY", "A BOY WITH A NOTE FROM HIS MOTHER", "A LICENSED INVESTIGATOR", "A GOVERNMENT"]
const NEXT := ["Mom gets the mail. I should ask MOM about my ring.", "That one needs a license. The Sheriff does licenses. He'll want to see some work first.", "That one's for governments. Ms. Quill has a form for everything. I'll do some more jobs, and then I'll ask her."]
const NEED := {2: 3, 3: 8} # how many jobs, before anybody will sign

## what with, for whom, what the note says, the game, what's said before, and after
const JOBS := {
	"d_kiran": ["ring", "Kiran", "THERE'S WRITING UNDER CABINET SIX. IT'S FROM THE OLD CHAMPION. IT ISN'T WORDS.", {"msg": "IT WAS UNPLUGGED THE WHOLE TIME"},
		[["Kiran", "He had the high score for nineteen years. Then he left town. He left that."], ["Norb", "He left a cipher? On an ARCADE MACHINE?"], ["Kiran", "He left a sock too. I dealt with the sock."]],
		[["Kiran", "\"It was unplugged.\" ...The whole time?"], ["Norb", "Nineteen years."], ["Kiran", "So who's been playing it?"], ["Norb", "...I've got to go."]]],
	"d_wanda": ["ring", "Wanda", "BOOTH FOUR LEAVES A NOTE EVERY WEEK, HON. I THOUGHT IT WAS POLISH.", {"msg": "PLEASE STOP GIVING ME EXTRA PEAS"},
		[["Wanda", "He folds it up under the plate. Every Thursday. Then he runs."], ["Norb", "He runs?"], ["Wanda", "Well, he's got good shoes for it."]],
		[["Wanda", "Oh, that poor man. I thought he LIKED them. He always looked so surprised."], ["Norb", "What are you going to do?"], ["Wanda", "Carrots, hon."]]],
	"d_lou": ["ring", "Lonesome Lou", "FAN MAIL. I THINK. IT'S EITHER FAN MAIL OR A SCRATCHED TRUCK.", {"msg": "WE ARE LISTENING ALL ELEVEN OF US"},
		[["Lonesome Lou", "It came in the mail, friend. There's no name on it. I get so little, I didn't like to complain about the spelling."], ["Norb", "It's not the spelling. It's a CIPHER, Lou."]],
		[["Lonesome Lou", "..."], ["Lonesome Lou", "Eleven."], ["Norb", "That's not a lot, for a radio station."], ["Lonesome Lou", "Friend, I'd been doing it for one."]]],
	"t_ida": ["paper", "Mrs. Hendershot", "WHERE DOES THAT BOY GO ON TUESDAYS. HE WALKS FUNNY COMING BACK.", {"him": "Brad", "seed": 1, "notes": ["He's stopped at the shoe repair. He's got ONE shoe out of a bag. It's shiny.", "He's looking at himself in a window. He's doing something with his ankles.", "He's knocked at the church hall. Three knocks. And a shuffle. And a kick."]},
		[["Mrs. Hendershot", "Every Tuesday, Norbert. At six. With a bag."], ["Norb", "What's in the bag?"], ["Mrs. Hendershot", "If I knew that, I'd be out of a hobby."]],
		[["Norb", "It's tap dancing. It's BEGINNERS' tap. I looked in the window. He's the only one there under seventy."], ["Mrs. Hendershot", "Is he any good?"], ["Norb", "..."], ["Norb", "He's REALLY good. Don't tell him I said."]]],
	"t_gary": ["paper", "Gary", "THE SHERIFF IS OUT EVERY NIGHT. WALKING. I'M OUT EVERY NIGHT. IS HE ON MY SHIFT?", {"him": "Sheriff Buckley", "night": true, "seed": 2, "notes": ["He's tried the door of the hardware store. It's locked. He's patted it.", "He's stopped at a parking meter. He's telling it something. He's put a DIME in.", "He's taken his hat off to the statue. He's waited, in case it does it back."]},
		[["Gary", "I do rounds. He does rounds. There's only so much round."], ["Norb", "You want me to follow the police?"], ["Gary", "Discreetly. If he arrests you, you never met me."], ["Norb", "I've met you about ninety times."]],
		[["Norb", "He says goodnight to the meters, Gary. By name. That's all it is."], ["Gary", "..."], ["Gary", "I say goodnight to the escalator."], ["Norb", "You two should have lunch."]]],
	"t_quill": ["paper", "Ms. Quill", "MR. STEVE HAS TAKEN OUT THE SAME BOOK EIGHT TIMES. IT IS ABOUT WALKING. KINDLY LOOK INTO IT.", {"him": "Regular Steve", "seed": 3, "notes": ["He's stopped. He's looked at his wrist. There's no WATCH on it. He's nodded.", "He's waved at a trash can. He said \"HELLO, DAVID\". It didn't say anything.", "He's got a newspaper out. It's got HOLES in it. He's reading it at a hedge."]},
		[["Ms. Quill", "It's called \"Your First Steps\". It has pictures of a bear."], ["Norb", "And you want me to see where he walks?"], ["Ms. Quill", "I want to know if he's reached chapter two."]],
		[["Norb", "He was following somebody. To see how it's done. He'd picked out one ordinary person, and he was copying his walk."], ["Ms. Quill", "Whose?"], ["Norb", "I couldn't work it out. We went around the block four times. He was always right there in front of..."], ["Norb", "..."], ["Norb", "It was me."], ["Ms. Quill", "He could've done worse, Mr. Plunkett. He could have picked Bradley."]]],
	"p_dale": ["kit", "Sheriff Buckley", "SOMEBODY'S BEEN AT THE EVIDENCE DOUGHNUTS. THERE WERE SIX. THERE'S A BOX.", {"on": "On the lid of the box", "what": "Six people have been in the station today.", "yes": "It's a match. It's got powdered sugar in it. That's a confession.", "who": [["Sheriff Buckley", [0, 0.0, 1.2, 0.6]], ["Gary", [0, 0.0, 0.9, -10.0]], ["Brad", [1, 0.2, 1.1, -10.0]], ["Wanda", [2, 0.0, 1.0, -10.0]], ["Regular Steve", [3, 0.0, 1.0, -10.0]], ["Mrs. Hendershot", [4, 0.3, 1.1, 0.6]]]},
		[["Sheriff Buckley", "They were evidence, son. In the Doughnut Case."], ["Norb", "What's the Doughnut Case?"], ["Sheriff Buckley", "Well, it's this one, now."]],
		[["Norb", "They're YOURS, Dale."], ["Sheriff Buckley", "No."], ["Norb", "All six."], ["Sheriff Buckley", "...I do get up in the night."], ["Sheriff Buckley", "I'd better read me my rights. You'll want to step outside. I might take it badly."]]],
	"p_pip": ["kit", "Ranger Pip", "SOMEBODY'S EATING THE PICNICS! THEY'RE LEAVING THE PLATES REALLY CLEAN!", {"on": "On a very clean plate", "what": "Everybody who was at the falls. EVERYBODY.", "yes": "That's not a finger. That's not even a hand.", "who": [["Biter", [5, 0.0, 1.0, -10.0]], ["Carl", [0, 0.2, 1.1, -10.0]], ["Lady With A Leash", [2, -0.2, 1.0, -10.0]], ["Ranger Pip", [4, 0.0, 1.2, -10.0]], ["Gus", [1, 0.0, 1.3, 0.9]], ["Brad", [1, 0.2, 1.1, -10.0]]]},
		[["Ranger Pip", "Three picnics! This week! They even folded the napkins!"], ["Norb", "What kind of a monster folds the napkins?"], ["Ranger Pip", "I've got a print of everybody! They thought it was finger painting!"]],
		[["Norb", "It's a raccoon. You did finger painting with a raccoon?"], ["Ranger Pip", "He got in LINE!"], ["Norb", "Why's he called Biter?"], ["Ranger Pip", "He's really sorry about that."]]],
	"p_mom": ["kit", "Mom", "Norbert, there's a mark on the inside of the pantry door. I know whose it is. See if you do. Mom x", {"on": "Inside the pantry door, quite low down", "what": "It's small. It's got jam in it.", "yes": "...That's mine. That's mine from when I was small.", "who": [["Me", [4, 0.0, 1.0, 0.0]], ["Mom", [2, 0.0, 1.0, -10.0]], ["Dad", [4, 0.0, 1.35, -10.0]], ["Mrs. Hendershot", [4, 0.3, 1.1, 0.6]], ["Sheriff Buckley", [0, 0.0, 1.2, 0.6]], ["Zib", [3, 0.0, 0.7, 1.2]]]},
		[["Norb", "It's two feet off the floor, Mom. We're looking for somebody short."], ["Mom", "Are we, hon?"], ["Norb", "Somebody short, with jam."]],
		[["Mom", "Strawberry. You'd had the whole jar. You told me it was a burglar."], ["Norb", "It could STILL have been a burglar."], ["Mom", "I've painted that door three times. I go around it."], ["Norb", "..."], ["Norb", "It's evidence. You did the right thing."]]],
	"l_carl": ["ear", "Carl", "TWO PEOPLE BY THE WINDMILL. THEY STOP TALKING WHEN I COME. THEY LOOK AT THE WINDMILL.", {"looks": [{"skin": "e0ac88", "hair": "6a4a2a", "top": "3a7a9a", "legs": "c8b890", "hat": "visor"}, {"skin": "a87850", "hair": "2a1a14", "hair_style": "bun", "top": "e88a4a", "legs": "f0ece0"}],
			"lines": [[0, "He can't know till Saturday."], [1, "Where will we hide it?"], [0, "In the windmill. Nobody looks up."], [1, "It goes AROUND, Pete."], [0, "Then it'll be a layer cake."], [1, "Does he even know it's his birthday?"]], "also": ["My ball's in the clown again.", "I don't think that IS par.", "Is that man wearing a dish?", "The snack bar's just a bar."]},
		[["Carl", "I'm not a worrier. I only thought, what if it's the windmill they don't like?"], ["Norb", "They're plotting, Carl. People don't whisper about nothing."], ["Carl", "They could be whispering about something nice."], ["Norb", "That's never ONCE happened."]],
		[["Carl", "Was it about the windmill?"], ["Norb", "..."], ["Norb", "Yes. They like it. They like it a lot. Be here on Saturday."], ["Carl", "I'm always here on Saturday."], ["Norb", "Wear a clean shirt."]]],
	"l_ida": ["ear", "Mrs. Hendershot", "TWO WOMEN STAND ACROSS THE ROAD AND LOOK AT MY GNOMES. I WANT IT WORD FOR WORD.", {"looks": [{"skin": "f0d0b8", "hair": "d8d4d0", "hair_style": "bun", "top": "9a6ab0", "legs": "4a4a5a"}, {"skin": "6a4430", "hair": "1a1a1a", "top": "4aa88a", "legs": "3a3a44", "tall": 1.04}],
			"lines": [[1, "That's the one. With the little rake."], [0, "Do you think she'd ever sell?"], [1, "You ask her."], [0, "I'm not asking her. She frightens me."], [1, "She frightens everybody. It's wonderful."], [0, "I'd like to be like that when I'm eighty."]], "also": ["I'm nearly sure that gnome moved.", "Why's that man got a dish?", "It's a nice street. It's a LOOKING street.", "He's still there. Wave."]},
		[["Mrs. Hendershot", "Every afternoon. They point."], ["Norb", "At which one?"], ["Mrs. Hendershot", "At Nigel."], ["Norb", "...Poor Nigel."]],
		[["Norb", "They said you're frightening."], ["Mrs. Hendershot", "Did they?"], ["Norb", "They want to be you when they're eighty."], ["Mrs. Hendershot", "..."], ["Mrs. Hendershot", "I'm seventy one."], ["Mrs. Hendershot", "What a lovely thing to say. Here. Don't tell anyone I smiled."]]],
	"l_kiran": ["ear", "Kiran", "TWO KIDS HAVE BEEN CASING THE CLAW MACHINE FOR A WEEK. THEY'VE DRAWN A MAP OF IT.", {"looks": [{"skin": "c88a60", "hair": "1a1a1a", "top": "e8483a", "legs": "2a3a5a", "tall": 0.78}, {"skin": "f0c8a8", "hair": "d8a040", "hair_style": "bun", "top": "4a8ae0", "legs": "4a4a4a", "tall": 0.72}],
			"lines": [[0, "It has to be tonight."], [1, "You get him by the ear. The LEFT ear."], [0, "What if somebody sees us?"], [1, "Then we say we were never here."], [0, "And we put him right at the front?"], [1, "Yeah. So somebody can win him. He's been in our room long enough."]], "also": ["This is my last quarter. So was that.", "Who's winning? The machine?", "He's pointing a dish at a child.", "I had a bear like that."]},
		[["Kiran", "They come in, they look at it, they write something down, they go."], ["Norb", "That's a heist. I've been on a heist. That's how you hold the pencil."]],
		[["Kiran", "What are they taking?"], ["Norb", "They're not taking. They're putting one back. They won him two years ago. They think it's somebody else's turn."], ["Kiran", "..."], ["Kiran", "I'll leave the light on."]]],
	"r_wanda": ["car", "Wanda", "I LOST SOMETHING UNDER THE BOOTHS, HON. IT WAS A WHILE BACK. IT WAS 1991.", {"room": "diner", "found": ["It's a fork. It's got a little flag on it. It thinks it LIVES here.", "It's a tooth. It's a very SMALL tooth. There's a note with it. \"I.O.U.\"", "It's an earring. It's shaped like a pie. It's got a tiny slice OUT of it."]},
		[["Wanda", "It's only small. My aunt gave them to me, the day I started. I've been wearing the other one."], ["Norb", "For all this time? I thought that was a look."], ["Wanda", "It turned into one, hon."]],
		[["Wanda", "Oh. Oh, look at you. There's the slice."], ["Norb", "There's a tooth down there too."], ["Wanda", "That's Dale's. He was six. Leave it where it is, hon. He comes in and looks at that booth, sometimes."]]],
	"r_kiran": ["car", "Kiran", "SOMETHING LIVES UNDER THE MACHINES. IT'S GOT BETTER AT PINBALL THAN ME.", {"room": "arcade", "found": ["Tokens. In piles. They've been sorted. They've been sorted by year.", "It's a bed. It's a glove, with a ticket for a blanket. It's made. It's made nicely.", "It's a mouse. He's looking right at the camera. He's wearing a token. He's saluted."]},
		[["Kiran", "Every morning there's one more credit on the machines than there was at night."], ["Norb", "Maybe it's a ghost."], ["Kiran", "A ghost would be more of a two player thing."]],
		[["Norb", "He's got savings, Kiran. He's got more in the bank than me."], ["Kiran", "So he's been putting money in?"], ["Norb", "He's your best customer."], ["Kiran", "I'm going to get him a very small stool."]]],
	"r_gus": ["car", "Gus", "THERE'S A NOISE UNDER THE HAY. IT ISN'T HAY. I KNOW WHAT HAY SOUNDS LIKE.", {"room": "barn", "found": ["It's an egg. It's in a sock. Somebody's keeping it warm.", "It's a hen. She's looking at the camera. She's put a wing over the lens.", "It's kittens. There's four of them. There's a hen sitting on two. She's doing her best."]},
		[["Gus", "Listen. There. That was a squeak."], ["Norb", "Could it be the barn?"], ["Gus", "Barn's more of a groan."]],
		[["Norb", "It's kittens, Gus. One of your hens has ADOPTED them."], ["Gus", "Which hen?"], ["Norb", "She had a sort of a look."], ["Gus", "That's Maureen. She's always said she wanted something different."]]]}
const TITLE := {"ring": "Something to decode", "paper": "Somebody to follow", "kit": "A print to match", "ear": "Somebody to listen to", "car": "Something to look under"}
const PAY := [5, 10, 14, 19] # by stars. It's more than a couch, and he's got to buy the car first
const FIRST := 6
const DONE := ["It didn't go well. Nobody saw. Well, everybody saw. They paid me to stop.", "It's solved. There was some noise.", "Very neat. If anybody asks, I was at home.", "PERFECT. I was never there. I'm not even here now."]
const AGAIN := ["It's happened again. It ALWAYS happens again. That's what keeps me in business.", "They'd like it checked. I'd like it checked. I've got the GEAR out now anyway.", "Same job. New week. People don't change. They just change bags."]

## What people say to somebody they've never met before, with a big nose.
const NOSE := {
	"Mom": [["Mom", "Hello. Are you a friend of Norbert's?"], ["Norb", "...Yes. How did you know?"], ["Mom", "You've got his socks on, hon."]],
	"Sheriff Buckley": [["Sheriff Buckley", "Evening, stranger."], ["Norb", "Evening."], ["Sheriff Buckley", "If you see Norbert, tell him his mustache is coming off."], ["Norb", "...Which ONE?"]],
	"Wanda": [["Wanda", "What can I get you, sir?"], ["Norb", "The usual."], ["Wanda", "Tenders. No pickle. Coming up, Norbert."], ["Norb", "I walked right INTO that."]],
	"Mrs. Hendershot": [["Mrs. Hendershot", "Eleven oh four. Strange man on the path. Norbert's shoes."], ["Norb", "Lots of people have these shoes."], ["Mrs. Hendershot", "Nobody has those shoes."]],
	"Brad": [["Brad", "Hey, man. You new in town?"], ["Norb", "YES. I'm new. I'm from... Away."], ["Brad", "Cool. There's a guy here called Norbert. You'd like him. He's kind of a legend."], ["Norb", "..."], ["Norb", "Say that again."]],
	"Ms. Quill": [["Ms. Quill", "Do you have a library card, sir?"], ["Norb", "I'm only passing through."], ["Ms. Quill", "Then you won't mind paying Mr. Plunkett's fine. He speaks very highly of you."]],
	"Regular Steve": [["Regular Steve", "AT LAST. ANOTHER ONE."], ["Norb", "Another what?"], ["Regular Steve", "ANOTHER REGULAR PERSON. WITH A FACE THAT COMES OFF. I WILL SAY NO MORE."]],
	"Gary": [["Gary", "Hold it. Nose."], ["Norb", "What about it?"], ["Gary", "No masks in the mall. It's on the sign."], ["Norb", "We're not IN the mall."], ["Gary", "...No masks near me."]],
	"Carl": [["Carl", "Hello there! First time? You've got a face I'd remember."], ["Norb", "It's my first time. I've never been here before."], ["Carl", "Then I'll give you your usual putter."]],
	"Gus": [["Gus", "Cows know it's you."], ["Norb", "How do YOU know it's me?"], ["Gus", "Cows told me."]],
	"Kiran": [["Kiran", "I like the nose."], ["Norb", "What nose? This is my nose."], ["Kiran", "Then I like it even more."]],
	"Dot": [["Dot", "Somebody's been in here buying hot dogs with that face."], ["Norb", "...It wasn't me."], ["Dot", "No. He tipped."]],
	"Lonesome Lou": [["Lonesome Lou", "And we've got a mystery guest in the studio, folks."], ["Norb", "You're only a voice on the radio. You're not supposed to SEE me."], ["Lonesome Lou", "I'm told he's got a very large nose."]]}
## What goes by under one twelfth of a satellite: where in town (0 to 1), and what it is
const PASSES := [[0.12, 0.42, "That's my house. That's my roof. There's a frisbee on it. So THAT'S where that went."], [0.27, 0.41, "Mrs. Hendershot. She's in her yard. She's looking straight up. She's writing it down."], [0.4, 0.43, "Steve's on his lawn. He's lying on his back. He's waving. How does he know?"], [0.56, 0.4, "The library's got something written on the roof. It says \"QUIET\". That's for birds."],
	[0.7, 0.42, "The Sheriff's car. It's parked across two spaces. He's given it a ticket."], [0.85, 0.5, "It's the mayor. In the fountain. There's a line of people waiting to see him. They've all brought bread."], [0.32, 0.8, "Dot's having her break, behind the store. She's got her shoes off. I'll look at something else."], [0.14, 0.78, "Carl's windmill. From up here it's going the other way. It's been going BACKWARD all this time."],
	[0.6, 0.78, "That's a bus. It isn't moving. The driver's got out. He's picking a flower."], [0.5, 0.62, "There's a truck with comics in it. I can see the lid. I can nearly read it. I can't. It's the roof."], [0.8, 0.8, "It's Brad. He's in a parking lot. He's practicing. His arms go up when he does the big one."], [0.2, 0.6, "It's just trees. It's just some trees, and a bench, and nobody on it. I don't know why I took that one. I like it."],
	[0.92, 0.3, "There's another man on another roof. He's got a dish. It's pointing at MY satellite. We've got the same slippers."], [0.12, 0.47, "It's my mom. She's getting the mail. She's stopped. She's waving at the sky. She does that every Wednesday."]]


static func box() -> Dictionary: return Extras.box("spy")
static func at(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, n := 1) -> void: box()[k] = n
static func has(id: String) -> bool: return at("got_" + id) > 0
static func owned() -> int: return ORDER.filter(func(k: String) -> bool: return has(k)).size()
static func stars(k: String) -> int: return at("best_" + k) % 4
static func done() -> int: return JOBS.keys().filter(func(k: String) -> bool: return at("best_" + k) > 0).size()
static func ready() -> bool: return G.did("files") and G.special == "" and G.hero == "Norb" and Pace.open("spy")
## He's got the catalog out, so there's a catalog.
static func open() -> bool: return at("met") > 0


static func medal(id: String) -> bool:
	return id == "sp_gear" and owned() == ORDER.size() or id == "sp_jobs" and done() == JOBS.size() or id == "sp_state" and at("level") >= 3


static func left() -> Array:
	return [["Spy gear", owned(), ORDER.size(), "It's in the catalog, under his mattress. Somebody has to say he's allowed.", "There's something under his mattress. It isn't what you'd think."],
		["Discreet inquiries", done(), JOBS.size(), "There's a loose brick between the library and the station.", "First he'll need a ring."]]


# ================================================================ where it is

static func people(p: Place) -> void:
	if not ready(): return
	if p.key == "basement" and not p.things.has("sp_catalog"): p.put("sp_catalog", 2.72, 8.18, 12, {}, {"id": "sp_catalog", "name": "Something under the mattress", "free": true, "reach": 1.5})
	if p.key == "basement" and has("sat") and not p.things.has("sp_screen"): p.put("sp_screen", 1.55, 1.6, 40, {}, {"id": "sp_screen", "name": "One twelfth of a satellite", "free": true, "reach": 1.7})
	if p.key == "pudding" and has("ring") and not p.things.has("sp_brick"): p.put("sp_brick", BRICK.x, BRICK.z, 0, {}, {"id": "sp_brick", "name": "A loose brick", "reach": 1.7})


static func tick(g: Game, dt: float) -> void:
	for k: String in ORDER:
		var w := float(box().get("way_" + k, 0.0))
		if w <= 0.1: continue
		box()["way_" + k] = maxf(0.1, w - dt)
		if w - dt <= 0.1: g.ui.toast("Something's come", "It's behind the brick, by the library.", Color("7ad8c8"))


static func here() -> Array: # what's behind the brick and hasn't been fetched
	return ORDER.filter(func(k: String) -> bool:
		var w := float(box().get("way_" + k, 0.0))
		return w > 0.0 and w <= 0.1)


static func wants(id: String) -> bool:
	if id == "sp_catalog": return at("met") == 0
	if id == "sp_screen": return at("pass") == 0
	return id == "sp_brick" and (at("brick") == 0 or not here().is_empty() or range(3).any(func(i: int) -> bool: return slot(i) != "" and at("best_" + slot(i)) == 0))


static func verb(id: String) -> String:
	return {"sp_catalog": "Pull it out" if at("met") == 0 else "Look at the catalog", "sp_brick": "Look behind the brick", "sp_screen": "See what it can see"}.get(id, "")


static func use(s: Story, id: String) -> bool:
	match id:
		"sp_catalog":
			if at("met") == 0:
				put("met")
				await Workshop.say(s, [["Norb", "It's still here. \"EYES ONLY. The Catalog For People Who Were Never There.\""], ["Norb", "I got it when I was seven. I sent off for it with a coupon. I used to read it under the covers, with a flashlight, till the flashlight gave out."], ["Norb", "I wasn't allowed any of it. I circled it all."]])
			await shelf(s.g, false)
		"sp_brick": await _brick(s)
		"sp_screen":
			var n := at("pass")
			put("pass", n + 1)
			await s.g.play(FromAbove.new({"n": n % PASSES.size()}))
			G.save()
		_: return false
	return true


static func hello(s: Story, who: String) -> bool:
	if G.looks.get("hat", "") != "sp_nose" or not NOSE.has(who) or at("nose_" + who) > 0 or not ready(): return false
	put("nose_" + who)
	await Workshop.say(s, NOSE[who])
	return true


static func chat(s: Story, who: String) -> Array:
	if not open() or not ready(): return []
	if who == "Mom" and at("level") == 0: return [["\"Did anything ever come for me?\"", func() -> void: await Spy.mom(s)]]
	if who == "Sheriff Buckley" and at("level") == 1 and done() >= NEED[2]: return [["\"I'd like a license.\"", func() -> void: await Spy.dale(s)]]
	if who == "Ms. Quill" and at("level") == 2 and done() >= NEED[3]: return [["\"I need to be a government.\"", func() -> void: await Spy.quill(s)]]
	if at("brick") > 0 and s.g.at_large():
		for i in 3:
			var k := slot(i)
			if k != "" and JOBS[k][1] == who: return [["That discreet matter", func() -> void: await Spy.work(s, k)]]
	return []


# ================================================================ getting allowed

static func mom(s: Story) -> void:
	await Workshop.say(s, [["Norb", "Mom. When I was seven, I sent off for a ring. It said to allow six weeks."], ["Mom", "Oh, Norbert."], ["Mom", "It came, sweetheart. It came on the first day of the seventh week. You'd stopped waiting by the mailbox the night before."],
		["Norb", "What?"], ["Mom", "It had a chip in it. I sent it back. They sent another one, and that had a chip in it too. I've been writing to them ever since."], ["Mom", "This one came on Tuesday. It doesn't have a chip."], ["Norb", "..."], ["Norb", "You've been writing to them for thirty years?"], ["Mom", "They're very nice. One of them's called Colin."]])
	put("got_ring")
	Sound.play("win")
	s.g.ui.toast("The Decoder Ring", "It fits. It's adjustable. It's ALWAYS been adjustable.", Color("7ad8c8"))
	await Workshop.say(s, [["Norb", "There's a bit of paper in the box! It's in CODE! It's a message from HEADQUARTERS!"]])
	await s.g.play(SpyGames.Decode.new({"msg": "TELL NOBODY EXCEPT YOUR MOTHER"}))
	await Workshop.say(s, [["Norb", "\"TELL NOBODY EXCEPT YOUR MOTHER.\""], ["Mom", "That'll be Colin."], ["Norb", "Mom. There's a form, in the back of the catalog. It says I've got to have a signed note. From you."], ["Mom", "\"My son is allowed to have a newspaper with holes in it.\" Well, I don't see why not. You've been very patient."]])
	put("level")
	G.cred += 1
	s.g.ui.toast("Allowed: a boy with a note from his mother", "Three more things in the catalog.", UI.GREEN)
	s.g.ui.toast("There's a loose brick in town", "In the wall between the library and the station.", UI.AMBER)
	G.save()


static func dale(s: Story) -> void:
	await Workshop.say(s, [["Norb", "I want a license, Dale. To investigate. PRIVATELY."], ["Sheriff Buckley", "I've been hearing about you. I've been hearing it from people who told me not to tell you they'd told me."], ["Sheriff Buckley", "There's an exam. It's one question. What's the first thing you do, when you get to the scene?"]])
	await Workshop.quiz(s, ["\"Dust everything.\"", "\"Tell everybody not to touch the donuts.\"", "\"Look for the ONE thing that's out of place.\""], [["Sheriff Buckley", "It'd be nice. I found a sandwich under H through K. But no."], ["", ""], ["Sheriff Buckley", "That's in the movies, son. In here it's all out of place. Try again."]], 1)
	await Workshop.say(s, [["Sheriff Buckley", "That's right. You'd be amazed how many get that wrong."], ["Sheriff Buckley", "There. \"PRIVATE INVESTIGATOR.\" I've laminated it. I've laminated the laminator's instructions. I had the afternoon."], ["Norb", "There's a hair in it."], ["Sheriff Buckley", "That's so nobody can forge it."]])
	_up(s, 2, "Allowed: a licensed investigator", "The Big Ear. The Mouse Car. I've got a license. I'm going to read it in the tub.")


static func quill(s: Story) -> void:
	await Workshop.say(s, [["Norb", "How does a person get to be a government?"], ["Ms. Quill", "Form 1, Mr. Plunkett. It's the very first form. Nobody's asked for it since the town."], ["Ms. Quill", "Is there any land?"], ["Norb", "There's a basement."], ["Ms. Quill", "And what is it called?"]])
	var names := ["Norbania", "The United State", "Lower Plunkett"]
	var i := await Workshop.choose(s, names)
	box()["land"] = names[i]
	await Workshop.say(s, [["Ms. Quill", "\"%s.\" Population?" % names[i]], ["Norb", "One."], ["Norb", "And a cat. And my mother owns it. And there's somebody under the laundry, sometimes."], ["Ms. Quill", "I'll put \"growing\"."], ["Ms. Quill", "And its chief export?"]])
	var j := await Workshop.choose(s, ["\"The truth.\"", "\"Cans.\"", "\"We don't export. We've got standards.\""])
	await Workshop.say(s, [["Ms. Quill", ["Most countries put \"wheat\". This is more ambitious.", "That's the first honest answer anybody has ever given on this form.", "An isolationist. How bracing."][j]], ["Ms. Quill", "Congratulations, Your Excellency. You owe this library four dollars."], ["Norb", "I'm IMMUNE."], ["Ms. Quill", "You are not."]])
	_up(s, 3, "Allowed: a government", "%s's first act is to buy one twelfth of a satellite." % names[i])


static func _up(s: Story, n: int, a: String, b: String) -> void:
	put("level", n)
	G.cred += 1
	Sound.play("stamp")
	Sound.play("win")
	s.g.ui.toast(a, b, UI.GREEN)
	G.save()


# ================================================================ buying it

## The catalog, open at whatever's next. In a shop (`now`), it's handed over there and then. Await it.
static func shelf(g: Game, now := true) -> void:
	if at("met") == 0:
		put("met")
		await g.talk([["Norb", "That's from the catalog. That's from the catalog under my mattress. I didn't know you could just WALK UP to it."]])
	var m := Catalog.new({"shop": now})
	await g.play(m)
	var k := m.chosen
	if k == "": return
	if not Purse.spend(int(GEAR[k][1]), GEAR[k][0]): return
	Sound.play("cash" if FileAccess.file_exists("res://sounds/cash.wav") else "item")
	if now: await _take(g, k)
	else:
		box()["way_" + k] = WAIT
		g.ui.toast("Sent off for: %s" % GEAR[k][0], "\"Allow six weeks.\" It'll be behind the loose brick, in town.", Color("7ad8c8"))
	G.save()


static func _take(g: Game, k: String) -> void:
	box().erase("way_" + k)
	put("got_" + k)
	Sound.play("win")
	g.ui.toast(GEAR[k][0], "It's %s." % GEAR[k][6], Color("7ad8c8"))
	await g.talk([["Norb", {"paper": "The holes are EXACTLY where my eyes are. It's like they knew me.", "kit": "It's got a little brush. It's got a little pot. I'm going to do the whole house. Mom'll be thrilled.", "nose": "I've got it on. Nobody move. ...Who's THAT, in the mirror?", "ear": "I can hear the neighbors. I can hear the neighbors' fridge. It wants more milk.",
		"car": "It goes! It goes under the bed! It's found a SOCK! It's found another sock! It's my sock!", "specs": "There's a man behind me. It's me. It's the mirror. They really work.", "sat": "It's only mine on Wednesdays. The rest of the week it belongs to eleven other people. I'd like to meet them. I'd like to know what they've seen."}[k]]])
	if k == "nose": await g.story._new_hat("sp_nose")
	G.points += 2
	G.save()


# ================================================================ behind the brick

static func slot(i: int) -> String:
	if float(box().get("rest_%d" % i, -1.0)) > G.seconds: return ""
	var k := str(box().get("slot_%d" % i, ""))
	if JOBS.has(k): return k
	var up: Array = range(3).map(func(j: int) -> String: return str(box().get("slot_%d" % j, "")))
	var l := JOBS.keys().filter(func(q: String) -> bool: return has(JOBS[q][0]) and q not in up)
	var fresh := l.filter(func(q: String) -> bool: return at("best_" + q) == 0)
	if fresh.is_empty():
		if done() < JOBS.size(): return "" # he wants something new to do it with
		fresh = l.filter(func(q: String) -> bool: return q != str(box().get("last", "")))
		fresh.shuffle()
	var kinds: Array = up.filter(func(q: String) -> bool: return JOBS.has(q)).map(func(q: String) -> String: return JOBS[q][0])
	for q: String in fresh: # one of each, if there is one
		if JOBS[q][0] not in kinds:
			k = q
			break
	if not JOBS.has(k):
		if fresh.is_empty(): return ""
		k = fresh[0]
	box()["slot_%d" % i] = k
	return k


static func _brick(s: Story) -> void:
	if at("brick") == 0:
		put("brick")
		await Workshop.say(s, [["Norb", "It comes out. There's a gap. It's the size of a sandwich. It's got a sandwich in it. That's mine. I left it here to test it."], ["Norb", "I'll put a card in the library. \"DISCREET INQUIRIES. LEAVE A NOTE BEHIND THE BRICK. YOU DIDN'T HEAR IT FROM ME. N.\""], ["Norb", "...There's one already. They must have been waiting."]])
	for k: String in here(): await _take(s.g, k)
	var up := range(3).map(func(i: int) -> String: return slot(i))
	if up.all(func(k: String) -> bool: return k == ""):
		s.g.bark("Nothing I can do without better gear. It's in the catalog. It's under my mattress." if done() < JOBS.size() else "Nobody's left anything. The town's behaving. I don't LIKE it.")
		return
	var m := Notes.new({"up": up})
	await s.g.play(m)
	if m.chosen != "": await work(s, m.chosen)


static func work(s: Story, k: String) -> void:
	var g := s.g
	var j: Array = JOBS[k]
	var first := at("best_" + k) == 0
	await Workshop.say(s, j[4] if first else [["Norb", Fresh.of(AGAIN)]])
	var o: Dictionary = (j[3] as Dictionary).duplicate()
	o["glasses"] = has("specs")
	g.lock()
	await g.ui.fade(1.0, 0.3)
	g.ui.fade(0.0, 0.3)
	var n := clampi(int(await g.play(game(j[0], o))), 0, 3)
	n = g.fair(n)
	g.loose()
	put("best_" + k, 4 if n == 0 and first else at("best_" + k) if n < stars(k) or n == 0 else n)
	put("jobs", at("jobs") + 1)
	box()["last"] = k
	for i in 3:
		if box().get("slot_%d" % i, "") == k:
			box().erase("slot_%d" % i)
			if done() == JOBS.size(): box()["rest_%d" % i] = G.seconds + 150.0
	await Workshop.say(s, j[5] if first else [["Norb", DONE[n]]])
	Purse.earn(g, PAY[n] + (FIRST if first else 0), "★".repeat(n) + "☆".repeat(3 - n) + "  " + DONE[n])
	G.points += 1 + (2 if first else 0)
	if j[1] in Astir.FOLK and n == 3: Astir.nudge(j[1], 1)
	if first and done() == NEED[2] and at("level") == 1: g.ui.toast("People are talking", "Quietly. The Sheriff might give me a LICENSE now.", UI.AMBER)
	if first and done() == NEED[3] and at("level") == 2: g.ui.toast("That's a lot of secrets for one man", "I should see Ms. Quill about a form.", UI.AMBER)
	if done() == JOBS.size() and "sp_dish" not in G.owned: await s._new_hat("sp_dish")
	G.save()


static func game(kind: String, o: Dictionary) -> Mini:
	match kind:
		"ring": return SpyGames.Decode.new(o)
		"paper": return SpyGames.Tail.new(o)
		"kit": return SpyGames.Dusting.new(o)
		"ear": return SpyGames.Listen.new(o)
	return SpyGames.Car.new(o)


## For the pictures. (tests/minis.gd)
static func play(w: String) -> Mini:
	if not w.begins_with("sp_"): return null
	if w == "sp_catalog":
		put("level", 1)
		put("got_ring")
		Extras.box("purse")["cash"] = 14
		return Catalog.new({})
	if w == "sp_notes":
		put("best_d_wanda", 2)
		return Notes.new({"up": ["d_wanda", "t_quill", "p_mom"]})
	if w.begins_with("sp_sky"): return FromAbove.new({"n": int(w.substr(6))})
	return game(JOBS[w.substr(3)][0], JOBS[w.substr(3)][3])


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which == "sp_dish":
		m.cyl(Vector3(0, y - 0.01, 0), 0.25, 0.25, 0.022, Color("3a4a44"), 15, 0, 20).cyl(Vector3(0, y, 0), 0.165, 0.145, 0.13, Color("3a4a44"), 15, 0, 16)
		m.bar(Vector3(0, y + 0.12, 0), Vector3(0, y + 0.24, 0), 0.018, Color("8a9298"))
		m.at(Vector3(0, y + 0.3, 0.03), Vector3(65, 0, 0)).cyl(Vector3.ZERO, 0.05, 0.19, 0.08, Color("e8ecf0"), 0, 0.15, 18).bar(Vector3.ZERO, Vector3(0, 0.17, 0), 0.01, Color("8a9298")).ball(Vector3(0, 0.18, 0), Vector3(0.025, 0.025, 0.025), Color("ff5a4a"), 0, 1.0).at()
		return true
	if which != "sp_nose": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.27, 0.25, 0.022, Color("8a7a5a"), 15, 0, 20).cyl(Vector3(0, y, 0), 0.165, 0.14, 0.14, Color("8a7a5a"), 15, 0, 16).cyl(Vector3(0, y + 0.01, 0), 0.169, 0.163, 0.035, Color("2a2420"), 0, 0, 16)
	for x: float in [-0.07, 0.07]: m.at(Vector3(x, y - 0.115, 0.205), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.058, 0.058, 0.014, Color("1a1a1a"), 0, 0, 14).cyl(Vector3(0, 0.006, 0), 0.042, 0.042, 0.014, Color("dce8f0"), 0, 0.3, 14).at()
	m.ball(Vector3(0, y - 0.17, 0.245), Vector3(0.048, 0.062, 0.06), Color("f0a890"), 0, 0.1)
	for x: float in [-1.0, 1.0]: m.ball(Vector3(x * 0.05, y - 0.225, 0.225), Vector3(0.066, 0.028, 0.03), Color("241a14"))
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sp_"): return false
	return SpyProps.prop(kind, m, o)


# ================================================================ pages

class Catalog extends Workshop.Paper:
	## One thing to a page, and a stamp on the ones he can't have.
	var chosen := ""
	var n := 0
	var letter := ""
	var no := 0.0

	func begin() -> void:
		for i in Spy.ORDER.size():
			if state(i) != "got":
				n = i
				break

	func state(i: int) -> String:
		var k: String = Spy.ORDER[i]
		if Spy.has(k): return "got"
		if float(Spy.box().get("way_" + k, 0.0)) > 0.0: return "way"
		if k == "ring": return "ring"
		if int(Spy.GEAR[k][2]) > Spy.at("level"): return "no"
		return "ok" if Purse.cash() >= int(Spy.GEAR[k][1]) else "poor"

	func auto() -> void:
		for i in Spy.ORDER.size():
			if state(i) == "ok":
				chosen = Spy.ORDER[i]
				break
		end(1.0)

	func step(dt: float) -> void: no -= dt

	func flip_to(d: int) -> void:
		n = posmod(n + d, Spy.ORDER.size())
		letter = ""
		Sound.play("paper")

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e.is_action_pressed("g_right"): flip_to(1)
		elif e.is_action_pressed("g_left"): flip_to(-1)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and (mouse_at(e).x < area.position.x or mouse_at(e).x > area.end.x): flip_to(1 if mouse_at(e).x > area.end.x else -1)
		elif Mini.pressed(e):
			var k: String = Spy.ORDER[n]
			match state(n):
				"ok":
					chosen = k
					Sound.play("stamp")
					end(1.0)
				"no":
					letter = Spy.GEAR[k][5]
					Sound.play("paper")
					no = 0.4
				"poor":
					Purse.want(Spy.GEAR[k][0], int(Spy.GEAR[k][1]))
					letter = "I've got $%d. It's $%d. I've counted it twice. I've checked the couch." % [Purse.cash(), Spy.GEAR[k][1]]
					Sound.play("bonk", -8.0)
					no = 0.4
				"ring": letter = Spy.NEXT[0]
				"way": letter = "It's on its way. I've sent off for it. I'm not going to stand by the mailbox. I'm going to stand NEAR it."
				_: letter = "I've GOT that. I just like looking at the picture."
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow(650)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.7))
		var k: String = Spy.ORDER[n]
		var q: Array = Spy.GEAR[k]
		var st := state(n)
		var r := Rect2(area.position + Vector2(20, -14), Vector2(840, 562))
		sheet(r, Color("e8d8a8"))
		draw_line(Vector2(r.get_center().x, r.position.y), Vector2(r.get_center().x, r.end.y), Color(0.3, 0.2, 0.1, 0.3), 4.0)
		draw_rect(Rect2(r.position, Vector2(r.size.x, 58)), Color("b8322a"))
		text(r.position + Vector2(22, 41), "EYES ONLY", 36, Color("ffe8a8"), Kit.bold)
		text(r.position + Vector2(218, 38), "The Catalog For People Who Were Never There", 22, Color("ffe8a8"), Kit.hand)
		text(r.position + Vector2(742, 38), "page %d" % (n + 1), 22, Color("ffe8a8"), Kit.hand)
		var pic := Rect2(r.position + Vector2(36, 86), Vector2(346, 330))
		draw_rect(pic, Color("f4ecd0"))
		for i in 14: draw_line(pic.get_center(), pic.get_center() + Vector2.from_angle(i * TAU / 14 + t * 0.05) * 160.0, Color(0.85, 0.3, 0.2, 0.13), 14.0)
		_art(k, pic.get_center())
		draw_arc(pic.get_center(), 156.0, 0.3, TAU + 0.12, 60, Color(0.75, 0.15, 0.1, 0.75), 4.0) # he circled it. He was seven
		var x := r.position.x + 444.0
		var name_ := (q[0] as String).to_upper()
		var px := fit(Kit.bold, name_, 34, 380)
		var long := name_.length() > 24 # over two lines
		while not long and Kit.bold.get_string_size(name_, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 380: px -= 1
		draw_multiline_string(Kit.bold, Vector2(x, r.position.y + 114), name_, HORIZONTAL_ALIGNMENT_LEFT, 380, px, 2, Color("8a2018"))
		var y := r.position.y + (190.0 if long else 156.0)
		hand(Vector2(x, y), q[3], 23, Color("3a2a1a"), 376, 112)
		hand(Vector2(x, y + 118), q[4], 21, INK, 376, 118)
		text(Vector2(x, r.position.y + 418), "$%d" % q[1] if q[1] > 0 else "11 BOX TOPS", 44, Color("2a6a3a") if st in ["ok", "got", "way", "ring"] else Color("8a2018"), Kit.bold)
		if st in ["no", "got", "way"] or st == "ring":
			var s: String = {"no": "ONLY FOR: " + ["", "BOYS WITH A NOTE", "THE LICENSED", "GOVERNMENTS"][int(q[2])], "got": "GOT IT", "way": "SENT OFF FOR", "ring": "SENT OFF FOR. ALLOW SIX WEEKS"}[st]
			var c := Color("2a7a4a") if st == "got" else Color("3a5a9a") if st in ["way", "ring"] else Color("c8201a")
			var w := Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 24.0
			draw_set_transform(pic.get_center() + Vector2(0, 118), -0.09 + (sin(t * 50.0) * 0.03 if no > 0.0 else 0.0))
			draw_rect(Rect2(-w / 2, -22, w, 40), Color("f4ecd0"))
			draw_rect(Rect2(-w / 2, -22, w, 40), c, false, 4.0)
			middle(Vector2(0, 8), s, 24, c, Kit.bold)
			draw_set_transform(Vector2.ZERO)
		if letter != "":
			var l := Rect2(r.position + Vector2(26, 432), Vector2(788, 112))
			sheet(l, Color("fbf7ea"))
			hand(l.position + Vector2(18, 34), letter, 22, INK, 752, 70)
			if st == "no": hand(l.position + Vector2(18, 98), Spy.NEXT[Spy.at("level")], 19, Color("8a2a2a"), 752)
		else:
			hand(r.position + Vector2(36, 474), "Allowed: %s" % (Spy.LEVELS[Spy.at("level")] as String).to_lower(), 22, Color("5a4a3a"), 366)
			hand(Vector2(x, r.position.y + 474), "In my sock: $%d" % Purse.cash(), 22, Color("5a4a3a"), 366)
		middle(Vector2(r.get_center().x, r.end.y + 34), "%s: turn the page     %s: %s     %s: put it back" % [Controls.key("move"), Controls.key("use"), "$%d more to go" % (int(q[1]) - Purse.cash()) if st == "poor" else "BUY it" if o.get("shop", false) else "send off for it", Controls.key("back")], 21, UI.TEXT)

	func _art(k: String, c: Vector2) -> void:
		var ink := Color("2a2420")
		match k:
			"ring":
				draw_arc(c + Vector2(0, 40), 58.0, 0, TAU, 40, Color("d8a830"), 16.0)
				draw_circle(c + Vector2(0, -34), 60.0, Color("d8a830"))
				draw_circle(c + Vector2(0, -34), 50.0, Color("b8322a"))
				for i in 13: draw_circle(c + Vector2(0, -34) + Vector2.from_angle(i * TAU / 13 + t * 0.3) * 41.0, 4.0, Color("ffe8b0"))
				draw_circle(c + Vector2(0, -34), 24.0, Color("fff4d0"))
				draw_circle(c + Vector2(sin(t) * 7.0, -34), 11.0, ink)
			"paper":
				var p := Rect2(c + Vector2(-110, -90), Vector2(220, 180))
				draw_rect(p.grow(3), ink)
				draw_rect(p, Color("f8f4e4"))
				middle(p.position + Vector2(110, 32), "THE POST", 28, ink, Kit.bold)
				for i in 6: for q in 2: draw_rect(Rect2(p.position + Vector2(14 + q * 100, 108 + i * 11), Vector2(90, 4)), Color(0.2, 0.2, 0.2, 0.4))
				for q in 2:
					var e := p.position + Vector2(66 + q * 88, 72)
					draw_circle(e, 27.0, Color("e8b898"))
					draw_circle(e, 17.0, Color.WHITE)
					draw_circle(e + Vector2(sin(t * 1.3) * 7.0, 0), 8.0, ink)
			"kit":
				draw_rect(Rect2(c + Vector2(-100, 0), Vector2(200, 90)), Color("5a3a2a"))
				draw_rect(Rect2(c + Vector2(-90, 10), Vector2(180, 70)), Color("a83a3a"))
				draw_line(c + Vector2(-64, -80), c + Vector2(-20, 56), Color("c89858"), 14.0)
				draw_circle(c + Vector2(-68, -90), 24.0, Color("f0ece0"))
				draw_rect(Rect2(c + Vector2(20, 18), Vector2(48, 56)), Color("e8e4dc"))
				middle(c + Vector2(44, 52), "DUST", 15, ink, Kit.bold)
				for i in 5: draw_arc(c + Vector2(52, -58), 8.0 + i * 8.0, PI * 0.9, TAU + 0.3, 24, Color("2a3a6a"), 3.0)
			"nose":
				for x: float in [-52.0, 52.0]:
					draw_circle(c + Vector2(x, -30), 46.0, ink)
					draw_circle(c + Vector2(x, -30), 36.0, Color("dce8f0"))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-12, -34), c + Vector2(12, -34), c + Vector2(32, 34), c + Vector2(0, 48), c + Vector2(-32, 34)]), Color("f0a890"))
				for x: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([c + Vector2(0, 46), c + Vector2(x * 46, 40), c + Vector2(x * 86, 66), c + Vector2(x * 44, 74)]), Color("3a2618"))
			"ear":
				draw_line(c + Vector2(10, 20), c + Vector2(50, 110), ink, 16.0)
				draw_circle(c + Vector2(0, -20), 84.0, Color("8a9298"))
				draw_circle(c + Vector2(-6, -24), 74.0, Color("dfe6ea"))
				draw_circle(c + Vector2(-14, -28), 44.0, Color("c0ccd2"))
				draw_line(c + Vector2(0, -20), c + Vector2(-46, -58), ink, 6.0)
				draw_circle(c + Vector2(-46, -58), 10.0, Color("e83a2a"))
				for i in 3: draw_arc(c + Vector2(-46, -58), 26.0 + i * 16.0 + fmod(t * 16.0, 16.0), PI, PI * 1.5, 16, Color(0.8, 0.2, 0.1, 0.6 - i * 0.15), 4.0)
			"car":
				draw_colored_polygon(PackedVector2Array([c + Vector2(-96, 40), c + Vector2(-96, 0), c + Vector2(-56, -10), c + Vector2(-34, -48), c + Vector2(34, -48), c + Vector2(56, -8), c + Vector2(100, 4), c + Vector2(100, 40)]), Color("c83a3a"))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-46, -10), c + Vector2(-28, -40), c + Vector2(28, -40), c + Vector2(44, -10)]), Color("bfe0ec"))
				for x: float in [-56.0, 58.0]:
					draw_circle(c + Vector2(x, 42), 24.0, ink)
					draw_circle(c + Vector2(x, 42), 10.0, Color("c8ccd0"))
				draw_rect(Rect2(c + Vector2(-20, -80), Vector2(44, 30)), ink)
				draw_circle(c + Vector2(28, -65), 13.0, Color("5ab0d8"))
				draw_line(c + Vector2(-74, -4), c + Vector2(-90, -110), ink, 3.0)
			"specs":
				for x: float in [-58.0, 58.0]:
					draw_circle(c + Vector2(x, 0), 52.0, ink)
					draw_circle(c + Vector2(x, 0), 43.0, Color("3a4a5a"))
					draw_circle(c + Vector2(x * 1.35, -8), 17.0, Color("bfe0ec"))
					draw_circle(c + Vector2(x * 1.35, -4), 6.0, ink) # there's somebody there
				draw_line(c + Vector2(-10, -10), c + Vector2(10, -10), ink, 9.0)
			"sat":
				var a := sin(t * 0.6) * 0.15
				draw_set_transform(c, a - 0.4)
				for x: float in [-1.0, 1.0]:
					draw_rect(Rect2(Vector2(x * 78 - 48, -24), Vector2(96, 48)), Color("2a4a9a"))
					for i in 5: draw_line(Vector2(x * 78 - 48 + i * 24, -24), Vector2(x * 78 - 48 + i * 24, 24), Color("8ab0e8"), 2.0)
				draw_rect(Rect2(-28, -34, 56, 68), Color("e8c040"))
				draw_circle(Vector2(0, 52), 24.0, Color("e8ecf0"))
				draw_set_transform(Vector2.ZERO)
				middle(c + Vector2(0, -88), "(your twelfth is shown)", 17, ink, Kit.hand)


class Notes extends Workshop.Paper:
	## Three folded notes, on top of a sandwich.
	var wall: Scenery
	var chosen := ""
	var n := 0
	var no := 0.0

	func begin() -> void:
		while n < 2 and o.up[n] == "": n += 1

	func auto() -> void:
		chosen = o.up[n]
		end(1.0)

	func step(dt: float) -> void: no -= dt

	func card(i: int) -> Rect2: return Rect2(area.position + Vector2(16 + i * 292, 96), Vector2(264, 386))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var was := n
		if e.is_action_pressed("g_right"): n = posmod(n + 1, 3)
		elif e.is_action_pressed("g_left"): n = posmod(n - 1, 3)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"): end(0.0)
		elif e is InputEventMouseMotion: for i in 3: if card(i).has_point(mouse_at(e)): n = i
		elif Mini.pressed(e):
			if e is InputEventMouseButton and not card(n).has_point(mouse_at(e)): return
			if o.up[n] != "":
				chosen = o.up[n]
				Sound.play("paper")
				end(1.0)
			else:
				no = 0.5
				Sound.play("bonk", -8.0)
		else: return
		if was != n: Sound.play("pick", -10.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.66))
		if wall == null:
			wall = Scenery.new(self, area.size + Vector2(36, 36), area.size.y + 36, {"tilt": 0.0})
			wall.wall(Color("a4604a"), 2)
			var z := Vector2(884, 424)
			var mid := Vector2(18, 96) + z / 2.0
			wall.panel(Rect2(mid - z / 2.0, z), Color("241814"), 2, 0.04)
			for q: Array in [[Vector2(0, -z.y / 2.0), Vector2(z.x, 14)], [Vector2(0, z.y / 2.0), Vector2(z.x, 14)], [Vector2(-z.x / 2.0, 0), Vector2(14, z.y)], [Vector2(z.x / 2.0, 0), Vector2(14, z.y)]]:
				wall.m.soft(wall.wall_at(mid.x + q[0].x, mid.y + q[0].y, 0.12), Vector3(q[1].x / 75.0, q[1].y / 75.0, 0.24), 0.05, Color("8a4e3c"), 2)
		wall.show(self, area.position - Vector2(18, 18))
		middle(area.position + Vector2(440, 48), "BEHIND THE BRICK", 34, Color("ffe8c8"), Kit.bold)
		for i in 3:
			var r := card(i)
			var k: String = o.up[i]
			if i == n: r.position.x += sin(t * 60.0) * 5.0 * maxf(0.0, no)
			if k == "":
				draw_rect(r, Color(1, 1, 1, 0.04))
				if i == n: draw_rect(r.grow(4), UI.AMBER, false, 3.0)
				shout(r.get_center(), "(half a sandwich)", 22, Color("d8c8b0"), Kit.hand)
				continue
			if i == n: draw_rect(r.grow(7), UI.AMBER)
			sheet(r, [Color("f6f0dc"), Color("dce8f0"), Color("f0e0e4")][i])
			draw_line(r.position + Vector2(0, 128), r.position + Vector2(264, 128), Color(0, 0, 0, 0.12), 2.0)
			var j: Array = Spy.JOBS[k]
			hand(r.position + Vector2(16, 38), Spy.TITLE[j[0]], 23, Color("8a2a2a"), 236, 66)
			hand(r.position + Vector2(16, 104), "With: %s" % Spy.GEAR[j[0]][0], fit(Kit.hand, "With: %s" % Spy.GEAR[j[0]][0], 18, 236), Color("4a4a5a"), 236)
			hand(r.position + Vector2(16, 160), j[2], 20, INK, 236, 166)
			hand(r.position + Vector2(16, 334), "(%s)" % j[1], fit(Kit.hand, "(%s)" % j[1], 18, 236), Color("4a4a5a"), 236)
			for q in 3: _star(r.position + Vector2(30 + q * 28, 362), 11.0, q < Spy.stars(k))
			hand(r.position + Vector2(170, 368), "$%d+" % Spy.PAY[1], 24, Color("2a6a3a"))
		middle(Vector2(area.get_center().x, area.end.y - 8), "%s: look into it     %s: put the brick back" % [Controls.key("use"), Controls.key("back")], 21, UI.TEXT)

	func _star(c: Vector2, r: float, on: bool) -> void:
		var pts := PackedVector2Array()
		for i in 10: pts.append(c + Vector2.from_angle(-PI / 2 + i * PI / 5) * (r if i % 2 == 0 else r * 0.45))
		draw_colored_polygon(pts, Color("d89a2a") if on else Color(0, 0, 0, 0.15))


class FromAbove extends Workshop.Paper:
	## Pudding Falls, from very high up, on a Wednesday.
	func _draw() -> void:
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.72))
		var r := Rect2(area.position + Vector2(20, 4), Vector2(840, 420))
		draw_rect(r.grow(14), Color("2a2c30"))
		draw_rect(r, Color("20382c"))
		var g := Color("7ad8a0")
		for q: Array in [[0.0, 0.485, 1.0, 0.055], [0.0, 0.845, 1.0, 0.055], [0.44, 0.5, 0.035, 0.4]]: draw_rect(Rect2(r.position + Vector2(q[0], q[1]) * r.size, Vector2(q[2], q[3]) * r.size), Color("4a7a62"))
		for i in 90:
			var p := Vector2(fmod(i * 0.7549 + 0.03, 1.0), fmod(i * 0.5698 + 0.07, 1.0))
			if absf(p.y - 0.51) < 0.06 or absf(p.y - 0.87) < 0.06: continue
			draw_circle(r.position + p * r.size, 7.0 + i % 4 * 2.0, Color("2f5a42"))
		for q: Array in [[0.07, 0.3, 0.1, 0.13], [0.23, 0.32, 0.085, 0.12], [0.355, 0.33, 0.07, 0.1], [0.51, 0.3, 0.11, 0.15], [0.655, 0.33, 0.085, 0.12], [0.26, 0.68, 0.1, 0.12], [0.06, 0.66, 0.12, 0.13], [0.55, 0.67, 0.09, 0.12], [0.74, 0.66, 0.13, 0.14], [0.8, 0.3, 0.12, 0.13]]:
			var b := Rect2(r.position + Vector2(q[0], q[1]) * r.size, Vector2(q[2], q[3]) * r.size)
			draw_rect(Rect2(b.position + Vector2(7, 7), b.size), Color(0, 0, 0, 0.35))
			draw_rect(b, Color("5a9a78"))
			draw_line(b.position + Vector2(0, b.size.y / 2), b.position + Vector2(b.size.x, b.size.y / 2), Color("8ad8a8"), 2.0)
		for i in 7: # somebody's going somewhere
			var q := Vector2(fmod(i * 0.37 + t * (0.02 + i % 3 * 0.008), 1.0), 0.505 if i % 2 else 0.865)
			draw_rect(Rect2(r.position + (q if i % 4 else Vector2(1.0 - q.x, q.y + 0.015)) * r.size, Vector2(13, 6)), Color("d8ffe4") if i % 3 else Color("9ad8b0"))
		var at: Array = Spy.PASSES[int(o.n)]
		var c := r.position + Vector2(at[0], at[1]) * r.size
		var k := 1.0 - clampf(t / 1.2, 0.0, 1.0)
		var h := 34.0 + k * k * 300.0
		for q: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(-1, 1), Vector2(1, 1)]:
			var e := (c + q * h).clamp(r.position, r.end)
			draw_line(e, e - Vector2(q.x * 16, 0), UI.AMBER, 3.0)
			draw_line(e, e - Vector2(0, q.y * 16), UI.AMBER, 3.0)
		draw_circle(c, 4.0 + sin(t * 5.0), Color("eafff0"))
		for i in 70: draw_rect(Rect2(r.position + Vector2(0, i * 6), Vector2(r.size.x, 2)), Color(0, 0, 0, 0.13))
		draw_rect(Rect2(r.position + Vector2(0, fmod(t * 60.0, r.size.y - 10.0)), Vector2(r.size.x, 9)), Color(0.6, 1.0, 0.7, 0.07))
		text(r.position + Vector2(14, 28), "SHARE 7 OF 12     OWNER: %s     WEDNESDAY" % str(Spy.box().get("land", "Norbania")).to_upper(), 20, g, Kit.pc)
		if t > 1.0:
			var s: String = (at[2] as String).substr(0, int((t - 1.0) * 60.0))
			draw_multiline_string(Kit.ui, area.position + Vector2(40, 470), s, HORIZONTAL_ALIGNMENT_CENTER, 800, fit(Kit.ui, s, 25, 800, 56), 2, UI.TEXT)
		middle(Vector2(area.get_center().x, area.end.y + (8 if Settings.large else 26)), "%s: that's enough for this Wednesday" % Controls.key("use"), 20, UI.DIM)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0: return
		if Mini.pressed(e) or e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"):
			end(1.0)
			get_viewport().set_input_as_handled()


# ================================================================ the robot

## Gets the ring, gets the note, does every job there is, buys everything, and founds a country.
static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> bool:
		if not ok: push_error("ROBOT FAILED the spy gear: " + what)
		return ok
	while s.now.get("id", "") != "after" or g.busy > 0: await g.get_tree().process_frame
	box().clear()
	Extras.box("purse").clear()
	for q: String in SpyGames.Car.ROOMS: # there's a way to everything
		var map: Array = SpyGames.Car.ROOMS[q].map
		var from := Vector2i(0, 0)
		for y in map.size():
			if not need.call((map[y] as String).length() == SpyGames.Car.WIDE, "a crooked room: " + q): return
			for x in SpyGames.Car.WIDE: if map[y][x] in ["1", "2", "3"] and not need.call(not SpyGames.Car.route(map, from, Vector2i(x, y)).is_empty(), "can't drive to %s in the %s" % [map[y][x], q]): return
	for k: String in JOBS: if JOBS[k][0] == "ring" and not need.call((JOBS[k][3].msg as String).split("").size() > 0 and (JOBS[k][3].msg as String).replace(" ", "").to_upper() == (JOBS[k][3].msg as String).replace(" ", ""), "not in capitals: " + k): return
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	var there := func(id: String) -> bool:
		if not need.call(g.place.things.has(id), "there's no " + id): return false
		var q: Dictionary = g.place.things[id]
		var way := g.place.path(g.place.nearest_free(g.norb.position), g.place.nearest_free(q.at))
		if g._robot.film != "":
			g.norb.position = g.place.nearest_free(q.at + Vector3(0.7, 0, 0.9))
			g.place.enter(g.norb.position)
			await g._robot.snap(id)
		return need.call(not way.is_empty() and way[-1].distance_to(q.at) < float(q.reach), "can't get to " + id)
	if not await there.call("sp_catalog"): return
	if not need.call(wants("sp_catalog"), "nothing over the mattress"): return
	await s.use("sp_catalog")
	if not need.call(open() and at("level") == 0 and Purse.cash() == 0 and chat(s, "Mom").size() == 1, "he could buy something, or he can't ask"): return
	await mom(s)
	if not need.call(has("ring") and at("level") == 1, "no ring"): return
	await g.go("pudding", BRICK + Vector3(0, 0, 1.6))
	g.ui.fade(0.0, 0.0)
	if not await there.call("sp_brick"): return
	for round in 40:
		if done() == JOBS.size() and owned() == ORDER.size(): break
		if at("level") == 1 and done() >= NEED[2]:
			if not need.call(chat(s, "Sheriff Buckley").size() == 1, "the Sheriff won't hear of it"): return
			await dale(s)
		if at("level") == 2 and done() >= NEED[3]: await quill(s)
		await shelf(g, round % 2 == 0)
		if g._robot.film == "": Purse.earn(g, 4) # from the couches
		tick(g, 100.0)
		var was := done()
		await s.use("sp_brick")
		if not need.call(g.busy == 0, "still busy"): return
		if done() > was: print("GADGET ", box().last, ": ", at("best_" + str(box().last)), " stars, $", Purse.cash(), ", ", owned(), " things")
	if not need.call(done() == JOBS.size(), "only did %d" % done()): return
	if not need.call(owned() == ORDER.size() and medal("sp_state") and medal("sp_gear") and medal("sp_jobs"), "only got %d things, level %d, $%d" % [owned(), at("level"), Purse.cash()]): return
	if not need.call("sp_nose" in G.owned and "sp_dish" in G.owned, "no hats"): return
	box()["rest_0"] = 0.0
	await s.use("sp_brick") # and again
	G.looks["hat"] = "sp_nose"
	if g.place.folk.has("Brad"):
		for i in 8: if at("nose_Brad") == 0: await hello(s, "Brad") if i == 7 else await s.use("@Brad") # there may be other things to say first
		need.call(at("nose_Brad") == 1, "Brad knew him")
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	if not await there.call("sp_screen"): return
	for i in 3: await s.use("sp_screen")
	need.call(at("pass") == 3 and g.busy == 0, "no pictures")

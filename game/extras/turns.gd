class_name Turns
extends RefCounted
## SPOILERS. Working it out, for a case that would only have been "walk up to it and press the button". Five small games made of
## what he's really found: cross out everybody it can't be, put what happened in the right order, hold what somebody says up
## against what's in the file, try things on somebody till one of them gives, and tie things to whoever they belong to. They can't be lost, only done better or worse, and nothing's in a hurry.
##
## A stop has "mini": "turns:key", and the key's in SETS. What goes in each is written out over the class that plays it.

const SETS := {
	"sample": {"kind": "squeak", "title": "ONE SMALL SAMPLE", "ask": "It's not breathing in if it's for science.",
		"words": ["This", "is a", "SERIOUS", "inquiry.", "I'm a", "calm", "and", "ordinary", "man."], "name": "NORBERT PLUN...", "last": "\"...KETT!\" ...Who SAID that?"},
	"elbow": {"kind": "sink", "title": "IS WANDA FIBBING?", "who": "Wanda", "ask": "I've got three papers. One of them's got her NAME on it, more or less.",
		"papers": ["Every tender at the Gulp 'n' Go, sold. For quarters, and one pie.", "Forty bags, and the sauce still sealed. Nobody ATE any.", "By the dumpster, Wanda patted a tender. She told it, \"Not yet.\""],
		"says": [["I haven't bought a tender since June, hon. I lost my taste for them.", 0, "It's a very common pie, sugar. Lots of people have that pie."],
			["All right. We had a rush on. Folks came in and ate everything.", 1, "...They like them dry, hon."],
			["I'd never let you go without, Norbert. You know that.", -1, "There's a basket under the counter. It's had your name on it since Monday."],
			["And they're only tenders. There's nothing special about these ones.", 2, "You weren't meant to hear that. IT wasn't meant to hear that."]],
		"no": ["That's got nothing to do with it, hon. More coffee?", "You've put down the wrong paper, sugar. I'll wait.", "Read it back to yourself, hon. Slowly."]},
	"cherry": {"kind": "sink", "title": "IS THE SHERIFF FIBBING?", "who": "Sheriff Buckley", "ask": "I've got three papers. If he fibs, one of them's going to TELL on him.",
		"papers": ["A napkin folded into a triangle, from Wanda's kitchen.", "A small star off a uniform, from Wanda's kitchen floor.", "What he told Wanda, when her pies went missing: \"Swamp gas.\""],
		"says": [["I've never been in that kitchen, son. I wouldn't know where she keeps the stool.", 1, "...So that's where that went. I've been using a sticker."],
			["This napkin? It fell like that. You won't see another one in the county.", 0, "...They teach us that at the academy. It's the only thing I passed."],
			["It's a long night, son, when you're the only one up.", -1, "Thank you, son. ...It's a big house, is all. You hear the fridge."],
			["And I never told anybody it was gas.", 2, "...I'd like to go back to the napkin."]],
		"no": ["That's a good paper, son. It's about something else.", "I'd put that one back. It's sticky.", "Take your time. I've got all night. All day. I said day."]},
	"star": {"kind": "order", "title": "JULY, 1984", "ask": "Five clippings, and no times on them. What order did it happen in?",
		"cards": ["\"Just a small basket,\" she says. \"I'm not that hungry.\"", "The small basket's gone. The cook laughs. He's got forty more.", "The cook isn't laughing now. He's down to his last one.", "Out of tenders. She's looking at the fish.", "There's no fish. She tips two dollars, and asks if there's a mint."],
		"tight": {1: "He had forty. Then he had one. That's what they call a trend.", 2: "That's the last tender in the building. And she's still SITTING there."},
		"last": "And the next morning, there's a star on the sign."},
	"steps": {"kind": "order", "title": "STEPS FIVE TO NINE", "ask": "They've dropped the pages. What do you do first, if you're up to something?",
		"cards": ["Choose somebody who doesn't suspect a thing.", "Tell everyone except them.", "Get them to the door. Say whatever you have to.", "They're at the door. Lights off. Get down.", "Lights on. LEAP OUT. Then cut the cake."],
		"tight": {1: "Everybody knows but one. That's a conspiracy. That's the actual definition.", 3: "You can't leap out with the lights off. Somebody'd lose an eye."},
		"last": "It's got a last step. They all have cake."},
	"bingo": {"kind": "who", "title": "WHO ROBBED THE BINGO?", "ask": "The Sheriff's watching over my shoulder. He's breathing quite fast.",
		"them": [["Sheriff Buckley", "Has a key. Size twelve boots. Very helpful."], ["Mrs. Hendershot", "Has a key. Size five slippers."], ["Gus", "Size twelve boots. No key. No door."],
			["Wanda", "Has a key. Size twelve boots, for the freezer."], ["Kiran", "No key. Sneakers. He plays bingo online."], ["Dot", "Has a key. Size six. Hasn't left the counter since June."]],
		"facts": [["The door was locked, and nobody broke it. They had a key.", ["Gus", "Kiran"], "Four keys. That's a lot of keys, for a hall with nothing in it."],
			["The boot print in the glitter's a size twelve.", ["Mrs. Hendershot", "Dot"], "That leaves two people with very big feet and very kind faces."],
			["Reported on Monday. Stolen on Wednesday. Whoever TYPED this up knew before it happened.", ["Wanda"], "Wanda doesn't have a typewriter. I know somebody who does. I can HEAR it."]],
		"last": "The report's got one name on it. It's at the bottom. He SIGNED it."},
	"mom": {"kind": "sink", "title": "IS MOM FIBBING?", "who": "Mom", "ask": "Three papers against one woman in an apron. If she slips, I'll have her.",
		"papers": ["Mrs. Hendershot's log. \"9:40 PM. Barb's light goes out.\"", "My comics, in order of love. To her, they're all one comic.", "Bare footprints, from the bed to the washer. Size ten."],
		"says": [["I was asleep by ten, sweetie.", -1, "Ida writes it down, hon. I can always look it up, if I'm not sure."], ["I'd never touch your comics. I dusted one in 2003, and you didn't speak till supper.", -1, "It was meatloaf. You held out till the gravy."],
			["And I've got very small feet.", -1, "Size five, honey. You borrowed my slippers once. They went on your thumbs."]],
		"no": ["That doesn't say I did, hon. It says I didn't. Read me the end again.", "Careful of the chart, sweetie. You're leaning on my nose.", "Take your time. I've got a pie in the oven."]},
	"nine": {"kind": "sink", "title": "CLEVELAND'S ON THE LINE", "who": "Cleveland", "stamp": ["THAT'S TRUE", "EXPLAINED"], "true": "Say nothing. For once in my life.", "wants": "Which paper explains that? Or do I say nothing?",
		"how": ["Cleveland asks about what you wrote.", "Pick the paper that explains it away.", "If none of them does, pick the green card."],
		"ask": "I wrote these people four pages. Now I've got to talk them out of me.",
		"papers": ["Flood report. \"EIGHT FEET of water, aisle nine.\"", "My hearing test. \"HEARS THINGS.\" Mom had it framed.", "The rule book. \"Four hundred WELCOMES a day.\""],
		"says": [["Mr. Plunkett? You wrote to us. \"There is a gap, eight feet wide, and I have PACED it.\"", 0, "Eight feet of water. Eight feet of gap. ...That does add up. I like it when it adds up."],
			["Page two. \"I put my ear to the door, and I could hear BUBBLING.\"", 1, "\"Hears things.\" It's got a stamp on it. ...I'm sorry, Mr. Plunkett. I had no idea."],
			["Page three. \"The boy said they'd PRACTICED.\" What have they been practicing?", 2, "Four hundred a day. Well, you'd have to. I say it myself, in the car."],
			["So the last aisle's ten, and there are nine of them. Is that what you're telling me?", -1, "...You've gone very quiet. Then it's my list that's wrong. I'll take one off."]],
		"no": ["I don't see what that's got to do with it, sir. I'm writing down that you said it.", "That isn't what I asked. I've been on this call for ninety four seconds. I count them.", "Take your time, sir. It's Cleveland's dime."]},
	"gerald": {"kind": "who", "title": "WHO'S GERALD WATCHING?", "ask": "Everybody goes in. Even me. It has to be fair.",
		"them": [["Jogging Man", "Out by five. Comes back. Goes out again."], ["Mrs. Hendershot", "Hardly goes out. Wouldn't wear a hat. It'd flatten her."], ["Regular Steve", "Stays in. Owns a hat. Asked what a basement is."],
			["Norb", "Me. Innocent. I'm only in this to be fair."], ["Brad", "Never home. He films himself not being home."], ["Paperboy", "Every street, every morning. Twice, if it's windy."]],
		"facts": [["It's flown four times since March. He hardly ever goes out.", ["Jogging Man", "Brad", "Paperboy"], "Three down. All that fresh air. It's given them an alibi."],
			["It follows the hat. So he wears a hat.", ["Mrs. Hendershot"], "A man of taste, then. I'm starting to like him."],
			["It stops at the basement. So his house has got one.", ["Regular Steve"], "He's got a hat, a basement, and nowhere to be. He sounds like my kind of person."]],
		"no": {"Norb": "I can't cross out me. I haven't been anywhere. That's my whole alibi."},
		"last": "That only leaves me. And I'm not a suspect. So it's somebody I haven't met."},
	"mayor": {"kind": "tries", "title": "MAKE HIM TURN AROUND", "need": 3, "ask": "I only need to see the BACK of him. Three goes ought to do it.",
		"tries": [["\"Free PIE, Mr. Mayor! Right behind you!\"", "The whole LINE turned around. Not him. That's willpower."],
			["Drop a dollar. Loudly.", "Nothing. He looked straight past it. A politician who doesn't want a dollar."],
			["Ask him about the potholes.", "He's thinking. He's still thinking. That's the longest anybody's ever thought about potholes."],
			["Walk around behind him, very fast.", "He went thin. For a second there wasn't any mayor at all. Then I ran out of breath."],
			["\"Is that your opponent?\"", "He doesn't have one. He's never HAD one. I felt bad for bringing it up."]],
		"last": "He won't turn, he won't blink, and he can't be bought. He's either a saint, or he's hiding something."},
	"knows": {"kind": "tries", "title": "ISNORBERTUP.COM", "need": 3, "ask": "Fine. Let's see it guess this.",
		"tries": [["Stand on one leg.", "\"2:17 PM. NORBERT IS ON ONE LEG. HE'S HOLDING THE DESK.\" I'm only TOUCHING the desk."],
			["Do nothing. Do nothing at all.", "\"2:19 PM. NORBERT IS DOING NOTHING, ON PURPOSE.\" How can it tell it's on purpose?"],
			["Eat a cracker. Under the blanket.", "\"2:21 PM. BLANKET. CRUNCHING.\""],
			["Say something I've never said before.", "I said \"marmalade\". \"2:22 PM. NORBERT WOULD LIKE SOME MARMALADE.\" ...I WOULD, though."],
			["Hide the hat.", "\"2:24 PM. HAT'S OFF. IT'LL BE BACK ON BY 2:30.\" It was back on by 2:25."]],
		"last": "\"2:26 PM. HE'S STOPPED TESTING IT. HE'S GOING TO LOOK FOR A CAMERA.\""},
	"crow": {"kind": "tries", "title": "ONE MAN, ONE SCARECROW", "need": 3, "ask": "Everybody talks in the end. You've only got to ask it the right way.",
		"tries": [["\"Where were you last night?\"", "On that pole. Forty witnesses. He's got a better alibi than I'VE ever had."],
			["\"Nice hat, for a man with no pockets.\"", "A crow's just landed on his shoulder. It's looking at MY pockets."],
			["The long, hard stare.", "He won. It's the buttons. He never needs to blink. Two more crows sat down to watch."],
			["\"I'm your friend. Tell me who bought it.\"", "A crow dropped a bottle cap on my foot. He's waiting. ...Is that for ME?"],
			["\"BOO!\"", "He didn't jump. None of them jumped. One of them went and stood BEHIND him, like you would for a friend."]],
		"last": "He hasn't said a word. But he's not alone up there. He's got a whole TABLE of them."},
	"dessie": {"kind": "tries", "title": "HOW DO YOU CALL A MONSTER?", "need": 3, "ask": "She's in there somewhere. I've got a dock, a whistle, and half a sandwich.",
		"tries": [["Whistle for her.", "A duck came. And another duck. That's not a monster. That's a following."],
			["Throw in the sandwich.", "It floated. Nothing came up for it. What sort of monster doesn't like EGG SALAD?"],
			["\"I don't believe in you!\"", "Something under the water went CLANK. She heard me. She's hurt."],
			["Knock on the lake. With a paddle.", "It knocked back. It sounded like a hubcap. Lakes don't have hubcaps."],
			["Read her the sign.", "\"No monster.\" There was a long, slow bubble. It smelled like paint."]],
		"last": "She clanks, she doesn't eat, and she won't come when she's called. I'm going to have to go out there."},
	"butter": {"kind": "pairs", "title": "WHOSE WRITING IS THAT?", "ask": "They didn't sign them. They didn't have to.",
		"left": ["\"Norbert. 9:04 AM. Voted. 9:05 AM. Still in robe.\"", "\"One Norbert. To be returned by Monday.\"", "\"HUMAN NORBERT. VERY NORMAL. I WOULD KNOW.\"", "\"Norb, hon. And tell him he's too thin.\"", "\"Put me down for swamp gas. No. For the boy.\""],
		"right": ["Mrs. Hendershot", "Ms. Quill", "Regular Steve", "Wanda", "Sheriff Buckley"],
		"yes": ["She's voted for me, and she's still timed it.", "There's a LATE FEE on it. I'm flattered.", "He's drawn me. I'm a circle, with a smaller circle. It's a very good likeness.", "There's gravy on it. That's as good as a signature.", "He's crossed out \"swamp gas\". He's never crossed out swamp gas for anybody."],
		"last": "That's five. There are three hundred and ninety more. And they're all in different pens."},
	"lost": {"kind": "pairs", "title": "WHO LOST THAT?", "ask": "Doris says I've got a good eye. She's got a tray of things that nobody's come for.",
		"left": ["A whistle, on a cord. It's full of cherry pie.", "A speech. \"Thank you for this award.\" Never unfolded.", "A list, from 1998. \"1. Close early.\" It's not checked off.", "A pencil, an inch long. Sharpened every day of its life.", "A pamphlet. \"BEING HUMAN.\" Page one's worn out."],
		"right": ["Sheriff Buckley", "Brad", "Dot", "Mrs. Hendershot", "Regular Steve"],
		"yes": ["He told me he'd given it to a kid. He was too embarrassed to say.", "It thanks his mom, and it thanks \"Norb, for all the content\". ...I'm content?", "She didn't lose that. She just hasn't gotten around to it.", "Doris says there's a box of these. She keeps the short ones for good.", "Everybody's got to start somewhere."],
		"last": "Doris hasn't written any of it down. She just nodded. She KNEW whose they were."},
	"spook": {"kind": "tries", "title": "HOW TO GET RID OF A GHOST", "need": 3, "ask": "Stay back. I've read a BOOK about this.",
		"tries": [["Throw salt at them.", "\"OH. THERE IS SEASONING.\" The small one's opened its mouth for more."],
			["\"Knock once for YES!\"", "They've both knocked. They've knocked quite a lot. The tall one's got rhythm."],
			["\"What do you want?\"", "\"A LATE BREAKFAST. AND IS THE SCREAMING EVERY NIGHT, OR ONLY WEEKENDS?\""],
			["Walk through them.", "They're not see-through. They're quite firm. I've said sorry."],
			["Hold up a mirror.", "They took turns. The tall one fixed its hair. It came off, and it put it back on."]],
		"last": "They made the bed. They're asking about breakfast. That isn't how you haunt."},
	"wheel": {"kind": "ride", "title": "CAR EIGHT TO CAR NINE", "ask": "I'll have to shout. There's twelve feet of nothing between us.",
		"lines": [["Are you two being held up here against your will?", "ARE YOU TWO BEING HELD", "\"Only the one hand, hon.\"", "\"Whose will?\" \"He doesn't HAVE one. I've told him about that.\""],
			["Do you want me to get somebody to stop the wheel?", "DO YOU WANT ME TO GET SOMEBODY", "\"We've got somebody. Thanks, though.\"", "They've both gone very quiet. They're looking at me as if I'd offered to stop the Moon."],
			["Which one of you actually wants to get off first?", "WHICH ONE OF YOU ACTUALLY WANTS", "\"The pickle.\" They BOTH said the pickle.", "\"HER.\" \"HIM.\" It came out at exactly the same time."]],
		"last": "There's one blanket over there. There's two people under it. HOSTAGES don't tuck each other in."},
	"scream": {"kind": "scream", "title": "ONE FOR THE ALBUM", "ask": "\"FLASH ON THREE. BE SCREAMING.\"",
		"shots": [["ONE.", "TWO.", "THREE."], ["ONE.", "TWO.", "SEVEN.", "THREE."], ["NO COUNTING THIS TIME. WATCH THE RED LIGHT."]],
		"early": "\"YOU HAVE FINISHED. WE HAVE A PICTURE OF A MAN WHO HAS FINISHED.\"", "late": "\"YOU LOOK CALM. WE CAN GET CALM AT HOME.\"",
		"yes": ["\"OH, YOU CAN SEE HIS BREAKFAST.\"", "\"BEAUTIFUL. THE HAT HAS LIFTED.\"", "\"THAT ONE IS REAL. THAT ONE IS FOR MOTHER.\""],
		"last": "Three pictures, and I'm not blinking in ANY of them. That's never happened. Not even in the yearbook."},
	"stroll": {"kind": "stroll", "title": "SLOW ENOUGH", "ask": "Three geese and nine hundred races, and nobody's ever just WALKED with him.",
		"ahead": "Not so fast. He'll think I'm leaving too.", "behind": "He's looking around for me. Hang ON, I've got one speed.",
		"says": [["honk.", "\"Norbert. Hi.\" He's looking at my hat. He LIKES it."],
			["honk honk.", "I said I don't do much running either. It's mostly the coat."],
			["...honk.", "I didn't get that one. I said \"me too\". It felt like the right thing."],
			["HONK.", "He's touched me on the knee. With one wing. Very gently."]]},
	"voice": {"kind": "tries", "title": "BE IDA HENDERSHOT", "need": 3, "ask": "The light's on. The whole town's listening. I've only got to sound like her.",
		"tries": [["Go up higher.", "\"Hellooo.\" Something out on Maple Street's started howling back."],
			["Tap a gnome with a spoon.", "Clink. ...That's very good. That's about half of her, RIGHT there."],
			["Think about a leaf blower.", "My whole face has gone thin. I can feel both my eyebrows. Keep that."],
			["Sit up straight.", "I've gone up two inches, and I've never been so sure I'm right. And I'm ALWAYS sure."],
			["Be disappointed in somebody.", "I thought about Brad. It came out perfect. A dog in the yard just sat down."]],
		"last": "\"Seven. Nine. Four. Eggs. Milk. ...MARSHMALLOWS.\" Nobody could tell. I'm not even sure I could."},
	"lies": {"kind": "tries", "title": "FOUR THINGS THAT AREN'T TRUE", "need": 4, "ask": "I've never lied to her before. I've left things out. This is different.",
		"tries": [["\"I've joined the Navy.\"", "\"That's nice, hon. Will you be home for supper?\""],
			["\"I'm moving out.\"", "She laughed for quite a while. Then she looked at me, and went and got a tissue, and laughed some more."],
			["\"There's no such thing as aliens.\"", "She felt my forehead. She's gone to get the good thermometer."],
			["\"I've taken up jogging.\"", "She didn't say anything. She put down her cup. Her eyes went all shiny."]],
		"last": "Four lies. Nobody on Earth knows them except my mother. If the fair knows by tonight, I've got my leak."},
	"hangup": {"kind": "tries", "title": "MAKE SOMEBODY HANG UP", "need": 3, "ask": "Fifty three years. It ends tonight. Somebody's got to go first.",
		"tries": [["Tell Earl that June's gone.", "\"No she hasn't. I can hear her not saying anything.\""],
			["Count to three for them.", "One. Two. Three. \"Are you still there?\" \"Are YOU?\" I got to forty."],
			["Do a dial tone.", "I did it for a whole minute. June says it's very good, and can I do the busy one?"],
			["Take out the batteries.", "They didn't stop. They just leaned in a bit closer."],
			["Say good night for BOTH of them.", "\"Good night, dear.\" \"Good night, dear.\" They were talking to me. I said it back."]],
		"last": "Nobody's hanging up. And whoever they're talking to, they can hear them just fine without the radio."},
	"snooze": {"kind": "tries", "title": "HOW DO YOU CATCH A MINUTE?", "need": 3, "ask": "Six thousand mornings, and I slept through all of them. Not THIS one.",
		"tries": [["String across the stairs.", "It's been untied. It's been wound up in a neat little ball. With a bow."],
			["Flour on the third step.", "There's one footprint. It's a slipper. It's stopped, and it's turned around."],
			["Leave out a cracker, as bait.", "The cracker's gone. There's a better cracker."],
			["Pretend to be asleep.", "I heard the creak. Then somebody breathed. Then I was asleep. I'm very convincing."],
			["Set two alarms.", "They both went off. Somebody'd put a sock on the second one, so it wouldn't startle me."]],
		"last": "Somebody comes down the stairs, every morning. They stop halfway. And they don't TAKE anything."},
	"loaf": {"kind": "tries", "title": "WHAT'S THE HEART?", "need": 3, "ask": "Beef, onion, egg, ketchup, and something. Let's find out what's missing.",
		"tries": [["Nothing. Just what's on the card.", "It's meatloaf. It's perfectly good meatloaf. It isn't hers."],
			["Cinnamon.", "It tastes like Christmas, but at a gas station. I've opened a window."],
			["Twice the ketchup.", "You'd have to serve it in a glass."],
			["Make it in the shape of a heart.", "It tastes just the same. And now I feel bad about cutting it."],
			["Say something nice to it.", "I told it that it was a good loaf. I felt like an idiot. It was a TINY bit better. That can't be right."]],
		"last": "Everything in that oven's the same as in ours. So what's she doing that isn't IN it?"},
	"klaus": {"kind": "pairs", "title": "FIVE KINDS OF GLUE", "ask": "Everybody fixes a thing with whatever's in their pocket. So whose POCKET was it?",
		"left": ["Meringue. Set like concrete. It's got little PEAKS.", "Evidence tape. It's got a case number. \"PENDING.\"", "Solder. Somebody's SOLDERED a gnome.", "Library paste. Perfectly straight. A bit smug.", "Something purple. It's still warm. It's humming."],
		"right": ["Wanda", "Sheriff Buckley", "Kiran", "Ms. Quill", "Regular Steve"],
		"yes": ["She's even browned it. That took a BLOWTORCH.", "He opened a case on himself. And then he didn't solve it. That's integrity.", "His ear conducts electricity now. That could come in useful.", "She's put the elbow back a tiny bit better than it was.", "He's put the left hand on the right arm. He'd have thought that was how they came."],
		"last": "Five breaks. Five repairs. And five people who've been walking past this house a bit too fast."},
	"chain": {"kind": "order", "title": "FWD: FWD: FWD: FWD:", "ask": "It's all one letter. Everybody made it a little worse. So which came first?",
		"cards": ["\"Hello. Please write back. It can be short. Carol's a ghost. She likes mail.\"", "\"Please write back. Carol is a ghost, and she would like some mail.\"", "\"Write back. Carol is a ghost, and she is waiting.\"", "\"Pass this on. Carol is a ghost. She knows if you didn't.\"", "\"FORWARD THIS TO TEN PEOPLE, OR CAROL WILL BE DISAPPOINTED.\""],
		"tight": {1: "Somebody's taken out \"it can be short\". That was the nicest bit.", 3: "And that's where it stopped asking for a letter, and started asking for ten."},
		"last": "It didn't start out as a threat. It was somebody saying please."},
	"todd": {"kind": "sink", "title": "IT'S STILL GOING ON", "who": "Todd", "pic": "tree", "stamp": ["THAT'S TRUE", "THAT ISN'T SO"], "wants": "Which one shows that isn't so? Or is he right?",
		"how": ["Todd says something. Is it so?", "If one of your three things shows it isn't, pick that.", "If he's right, pick the green card."], "ask": "He thinks it's been an afternoon. I've got three things on me that say it hasn't.",
		"papers": ["A Pudding Post. It's today's. It's got the YEAR on it.", "The camp sign. \"CLOSED. AUGUST, 1986.\"", "Doug's business card. \"D. FENN. DENTIST. TWO LOCATIONS.\""],
		"says": [["It hasn't been THAT long. They'll be putting lunch out.", 0, "...That's a very big number. Is that the price?"],
			["I can hear the other kids. They're just over there.", 1, "Then those are owls. ...They've been very good owls."],
			["I've got to stay put. Doug's ten. He never gives up.", 2, "Doug's got a tie? In this picture, he's got a tie."],
			["I haven't been lonely. I've had the game.", -1, "There's two cups in there. One's for whoever finds him."]],
		"no": ["SHH. He'll hear you unfolding it.", "That's a trick. That's what a TRICK looks like.", "I can't read that from here. I'm not leaning out."]},
	"socks": {"kind": "pairs", "title": "WHO'S GOT THE OTHER ONE?", "ask": "I know feet. I've had to. So who's walking around with the RIGHT ones?",
		"left": ["Tan. Ironed. There's cherry pie on it.", "White, once. There's cherry pie on this one too.", "Gray. Ironed. Numbered. There's a decimal point.", "It says \"NO DAYS OFF\". It looks exhausted.", "Somebody's written LEFT on it. And foot. And an arrow."],
		"right": ["Sheriff Buckley", "Wanda", "Ms. Quill", "Brad", "Regular Steve"],
		"yes": ["He reported it missing, in 2004. He wrote \"FOUL PLAY\".", "She's worn one green one ever since. I thought it was a statement.", "She's got her socks in order. There's a gap at 646.4. She'll never forgive it.", "He tells people he only NEEDS the one.", "He's hung the other one on his door. I think he thought it was a flag."],
		"last": "Forty thousand of them, and somebody's darned every hole."},
	"record": {"kind": "pairs", "title": "WHO DID I ASK?", "ask": "There's no names on these. Just the question. Who'd I go and bother?",
		"left": ["Age seven. How does the gravy get inside?", "Age eight. What's the siren saying, and is it all right?", "Age ten. What does a book do when it's shut?", "Age eleven. Do the crows know it isn't a man?", "Age twelve. Can I be picked up later? I'm not done."],
		"right": ["Wanda", "Sheriff Buckley", "Ms. Quill", "Gus", "Mom"],
		"yes": ["She let me watch. I was in there four hours. I've never told a soul.", "He turned it off, and we sat and listened. He said, \"It's better now.\"", "\"It waits,\" she said. And she gave me a card. It's the first one I ever had.", "\"Yep,\" he said. That was the whole field trip.", "She brought a flashlight and a sandwich. She sat in the car till I was done."],
		"last": "There's an answer next to every one of them, in pencil. Somebody went and looked them all up."},
	"pages": {"kind": "who", "title": "WHO'S GOT THE ENDINGS?", "ask": "She's typed out everything about them. It's a very thorough list. I'm almost suspicious.",
		"them": [["Sheriff Buckley", "Safety scissors. Here at three every day. Own cushion."], ["Gus", "Has a hoof knife. Everything he cuts looks startled."], ["Kiran", "Forty screwdrivers. Opens his mail with his teeth."],
			["Wanda", "Good scissors. Can't leave the grill until five."], ["Mrs. Hendershot", "Good scissors. On her porch from two to four. Since 1961."], ["Regular Steve", "Good scissors. Returned his last book to the mailbox."]],
		"facts": [["The cuts are dead straight. Somebody's got SCISSORS, and can use them.", ["Gus", "Kiran"], "I've seen Kiran open a birthday card. It wasn't him. There'd be marks."],
			["It's done in the afternoon. They get dusted at noon, and they're all present.", ["Wanda", "Mrs. Hendershot"], "Two more down. One's got a grill, and one's got a chair. You can't argue with a chair."],
			["Every book's been put back on the right shelf. In order. Facing out.", ["Regular Steve"], "He did try. It got as far as Dayton."]],
		"last": "He's got the scissors, he's got the time, and he's got a cushion. This one's premeditated."},
	"pagesback": {"kind": "pairs", "title": "PUT THE ENDINGS BACK", "bits": true, "ask": "Five to go. She says I can do these, if I've washed my hands. I've washed them twice.",
		"left": ["\"Death Takes the Bus\"", "\"The Butler Wept\"", "\"Murder at the Pie Contest\"", "\"The Lighthouse Has No Stairs\"", "\"Who Shot the Weatherman?\""],
		"right": ["\"...and he had the exact change.\"", "\"...so I dried my eyes, sir, and rang for the police.\"", "\"...and there was no BAKING in it at all.\"", "\"...then how did you get DOWN, Miss Vane?\"", "\"...a forty percent chance of me.\""],
		"yes": ["The driver knew the whole time. The driver ALWAYS knows.", "It wasn't him! He was just SAD! I've been so unfair to that man.", "Store bought. They took his ribbon, and THEN they took him away.", "There's a gasp there. She's written \"gasp\" in the margin. In 1988.", "I guessed that one. I'm calling it a DEDUCTION."],
		"no": ["No. That'd be a very different book.", "It nearly fits. Then there'd be a lighthouse on a bus.", "I'd read that. But nobody WROTE that."],
		"last": "Forty one endings, all back where they go. I feel like I've closed forty one cases."},
	"missed": {"kind": "loop", "title": "AFTER HIM", "ask": "He's only a minute ahead. If I'm quick, I'll come up behind him.",
		"shops": [["CIRCUIT BARN", "\"Dude. You just missed him.\""], ["LIBRARY", "\"He went that way, Mr. Plunkett.\""], ["DINER", "\"Just missed him, hon!\""], ["POLICE", "\"He's looking for you, son!\""]],
		"laps": ["That's the whole block. He's STILL in front. How's he still in front?", "I went faster, and so did he. It's like he knows exactly where I've been."],
		"lace": "My shoelace has come undone. I've got to stop. In the open. By a mailbox.",
		"still": ["Hold on. Nobody ever just misses the statue.", "There's somebody behind me. I can hear a raincoat.", "Don't run. Don't run. My legs have already started."],
		"bolt": "I ran. I'm sorry. It's a reflex.", "last": "\"Excuse me,\" said somebody. Very politely. From behind."},
	"crunch": {"kind": "duet", "title": "TENDER 405", "who": "Brad", "head": "TENDER 405. THE GREASY COMET.", "signed": "CrunchDaddy, with TruthHound_88", "ask": "One tender. Two pens. He says I can start.",
		"lines": [["It came out of the basket", ["like a sunrise, but salty.", "\"Salty sunrise. Bro.\""], ["without an appointment.", "\"It just showed up. That's so real.\""], ["and it looked right at me.", "\"They DO that? I thought it was only me!\""]],
			["The crust was", ["loud.", "\"One word. ONE WORD. I've got chills.\""], ["a small, brave roof.", "\"What's it keeping OUT, man? What's it keeping out?\""], ["a door, in a dream I had once.", "\"I've been through that door. It was a push.\""]],
			["I thought about", ["everybody I've ever blocked.", "\"...I'm going to go unblock some people.\""], ["the chicken. Then I stopped.", "\"Good call. You don't go in there.\""], ["lettuce, and I laughed.", "\"They're going to drop me, bro. Keep it in.\""]],
			["And then,", ["thunder.", "\"You're using my thunder? ...Yeah. Okay. Yeah.\""], ["it was gone, and I was taller.", "\"I need a second. I'm going to look at the parking lot.\""], ["somebody asked if I was finished.", "\"And the answer's no, bro. The answer's always no.\""]]]},
	"carton": {"kind": "carton", "title": "AROUND THE BACK", "ask": "\"Short carton. It goes around the back.\" Okay. Slowly.", "sticker": 1, "price": "29 CENTS",
		"sides": [["MISSING. NORBERT PLUNKETT", "CALL 555-0147", "That's where it stops. That's where EVERYBODY stopped.", "hat"], ["'S", "", "There's an S. \"Norbert Plunkett'S.\" And then a price sticker, right on TOP of it."],
			["ONE COW'S BEST", "SHE WAS ASKED NICELY", "That's not the notice. That's just manners."], ["CONTAINS: MILK", "SHAKE IT IF YOU WANT TO", "Sixteen years, I've warned people about this milk. That's all it says."]]},
	"hoa": {"kind": "pull", "title": "SIX FEET OF CARROT", "ask": "Midnight. Ida's flower bed. Marjorie's underneath, with a broom. Three knocks. I pull on three.",
		"ups": ["That's a foot. It's a perfectly normal carrot, so far.", "Two feet. It's got shoulders.", "Three. It's as big as a dog now. I've started calling it \"sir\".", "Four. There's a coat hook on it. There's a coat.", "Five. I've lost a shoe. I don't want to know where it went.", "It's OUT! And it's brought the DOORMAT!"],
		"miss": ["Too soon. I pulled a leaf off. It was a nice leaf.", "There was a cough from under the lawn. It was a very POLITE cough.", "I said three. She said three. My ARMS said two."],
		"late": "That was three. I was listening to it. I forgot I was IN it."},
	"reserved": {"kind": "sketch", "title": "POLICE SKETCH", "name": "MR. POTTLE", "ask": "It's a real pencil. It's EVIDENCE grade. Let's see him, then.", "each": 0.12,
		"rows": [["DOT, AND MRS. HENDERSHOT", "\"Long face.\" \"Round face.\"", ["A long face", "A round face", "Long, and THEN round"], 2, "They can't both be right. ...Unless they are. He's shaped like a light bulb."],
			["DOT", "\"One eyebrow.\" \"Over which eye?\" \"Both.\"", ["One, all the way across", "One, on the left", "Two, very close friends"], 0, "That isn't an eyebrow. That's a shelf."],
			["SHERIFF BUCKLEY", "\"He looks right at you, and he looks right at the pie.\"", ["Both at the pie", "One each", "He's enjoying it"], 1, "So one's on me. And one's on dessert. That's a man who's been burgled."],
			["MRS. HENDERSHOT", "\"Red. Very long. It looked ironed.\"", ["Red, and bouncy", "Red, and flat", "Long, gray and wise"], 1, "I've ironed a beard. You've got to use the WOOL setting."],
			["WANDA, ON THE PHONE", "\"There was a lot of quacking on the line.\"", ["A duck", "A horn", "A briefcase"], 0, "He takes it WITH him. He took it to the phone. In 1987."]],
		"no": ["No. That's not what they said. I've got it written on my hand.", "I erased it. He looks relieved.", "That'd be a normal person. We're way past that."]},
	"pottle": {"kind": "meet", "title": "TABLE FOR ONE", "ask": "There's a man in the door. I've still got the sketch. I'm going to hold it up.",
		"checks": [["FACE", "Long. And then round. He had to turn sideways for one of them."], ["EYEBROW", "One. It came in a bit before he did."], ["EYES", "One's on me. One's on the pie."], ["BEARD", "It's red. It's ironed. There's a crease."], ["DUCK", "..."]]},
	"clockchain": {"kind": "order", "title": "WHO WINDS WHO?", "ask": "Everybody sets their clock by somebody else. So who goes first?",
		"cards": ["Somebody's light goes on.", "Mrs. Hendershot sets her clock, and waters the gnomes.", "The gnomes are wet, so Dale goes for pie.", "Dale's having pie, so Wanda flips the sign.", "The sign's flipped, so Dot sets her clock."],
		"tight": {2: "He's never once wondered why he gets hungry when he sees a wet gnome.", 4: "And Dot sells the watches. She sets them all by hers."},
		"last": "There isn't a clock in this town that's ever met another clock. They've only heard stories."},
	"clocks": {"kind": "morning", "title": "SEVEN O'CLOCK, MORE OR LESS", "ask": "Three snoozes, and then the light. Not two. Not four. I've got a TOWN to think of.",
		"early": "It hasn't rung yet. You can't snooze a thing that hasn't happened.", "slow": "I nearly woke up. That would've been a disaster.",
		"dreams": ["One. I've been doing this for TWENTY FIVE years. I didn't know it was a job.", "Two. I can feel them out there. All looking at my window.", "Three. Next time it rings, it's the light. This is the big one."],
		"town": [["Mrs. Hendershot", "\"Seven o'clock!\" She's got the hose out.", "She's got one hand on the clock."], ["Sheriff Buckley", "Wet gnomes. Pie time.", "He's looking at a dry gnome."], ["Wanda", "\"Morning, Dale!\" The sign's gone over.", "She's holding a plate up. Just holding it."],
			["Dot", "Ding. The Gulp 'n' Go's open.", "She's got one foot in the door."], ["Ms. Quill", "The library's unlocked. Quietly.", "She's got the key in the lock."]],
		"last": "I turned a lamp on, and the whole town started."},
	"suggest": {"kind": "wish", "title": "ONE TENDER. THAT'S ALL.", "start": "I WOULD LIKE...", "ask": "He does exactly what it says. So I've got to say exactly what I mean. I've never done that before.",
		"slots": [[["A TENDER", "It's a boat. It's a small boat, for helping a big boat. It's called a tender. It's on the lawn.", "boat"], ["SOME TENDERS", "I can't open the front door. I can't SEE the front door. How many did he think was some?", "heap"], ["ONE CHICKEN TENDER", "", ""]],
			[["WARM", "It's warm. It's warm because she's still WEARING it. Her name's Petunia. I've got to walk her home.", "hen"], ["HOT", "It's on fire. It was on fire when it got here. It's very punctual.", "fire"], ["COOKED, AND WARM", "", ""]],
			[["DELIVERED", "It's been delivered. I didn't say who to. The mayor's got it. He looks thrilled.", "mayor"], ["BROUGHT TO ME", "It was three in the morning. It was an inch from my nose. Somebody was HOLDING it. We both screamed.", "dark"], ["LEFT ON MY DOORMAT", "", ""]],
			[["SOON", "There's a card. 2131. I guess that's soon, if you've come from far enough.", "card"], ["EVERY NIGHT", "EVERY night. He's gone back and done the ones before I asked.", "stack"], ["TONIGHT. JUST THE ONCE", "", ""]]],
		"last": "One. Chicken. Cooked. Warm. On the mat. Once. It took me longer than my taxes, and it's beautiful."},
	"stars": {"kind": "reviews", "title": "FOUR HUNDRED OPINIONS", "ask": "He never says what he's TALKING about. Just what he thinks of it.",
		"rows": [[5, "\"Dropped half of it. Did not want it back.\"", ["The library", "The Sheriff's lunch", "Pump four"], 1, "It's the tuna. He eats it on the bench, with his eyes shut. You could take a WHEEL off him."],
			[1, "\"Ran at me. Both arms out. LAUGHING.\"", ["The bus", "Mrs. Hendershot", "Some Kid"], 2, "That's his hello. He did it to me once. I gave him my wallet."],
			[2, "\"Wide. Flat. Good place to stand. MOVES.\"", ["My hat", "The diner's roof", "A parking space"], 0, "He's been on my hat? When? WHEN has he been on my hat?"],
			[0, "\"Could not see it. Found it with my face.\"", ["The fog", "The library window", "The point"], 1, "Ms. Quill does keep it very clean. There's a mark on it. It's sort of a surprised shape."],
			[1, "\"Looks like me. Said hello. It just hummed.\"", ["Regular Steve", "GERALD", "The mayor"], 1, "Gerald's a bird. Gerald's a BATTERY bird. Who looks like..."]],
		"no": ["No. Read it again. Think like somebody who's been let down by a window.", "It got the wrong number of stars for that.", "I'd have given it the same, but no."]},
	"peck": {"kind": "peck", "title": "PLEASE RATE YOUR MAN", "ask": "He pecks the crumb. So land it on the five. It's not cheating. It's catering.",
		"bits": ["STOOD STILL.", "HAD A CRACKER.", "WOULD SIT ON AGAIN."], "good": ["FIVE! \"Stood still.\" I did stand still. He noticed!", "Five again! The door's blown open. I'll have to allow for the breeze.", "\"Would sit on again.\" I'm having that framed."],
		"low": ["ONE star. He looked right at me while he did it.", "Two. We've been HERE before.", "Three. \"Far.\" That's what he gave the Moon.", "Four! What did I lose the one for?"], "miss": "It went off the edge. He watched it go. He's writing something down."},
	"slips": {"kind": "slips", "title": "SIZE SEVEN AND THREE EIGHTHS", "ask": "Five order slips. Somebody's blacked out the names. They forgot to black out the heads.",
		"rows": [["\"Please allow for the bun. Do NOT send a feather.\"", ["round", "bun", "goat"], 1, "It's a hat on a bun. It's just sort of parked there. It could roll."],
			["\"I will be on duty. Can it go on over my other one?\"", ["badge", "tall", "gnome"], 0, "Two hats. At once. There's got to be a law, and he'd be the one who KNEW it."],
			["\"Too big is good. I want it to go down to my NOSE!!!\"", ["curlers", "round", "small"], 2, "I can't see who it is now. Neither can they. They've just walked into a bush."],
			["\"I set it on Fridays. It won't be coming out for a hat.\"", ["bun", "curlers", "badge"], 1, "Those are load bearing. You could land a small PLANE on that."],
			["\"IT IS FOR MY HEAD. I HAVE THE USUAL NUMBER.\"", ["gnome", "small", "round"], 2, "That's the only one it nearly fits. I don't like that at all."]],
		"no": ["It's not for that one. Read it again. Think about what's on top.", "It'd slide right off. There's no grip.", "No. That one's got its own arrangements."],
		"last": "A bun, a badge, a child, a set of curlers. They wouldn't share a bus. What are they doing sharing a hat?"},
	"word": {"kind": "who", "bits": true, "title": "HOW TO THROW A SURPRISE WHAT?", "ask": "These are all the things you can throw. I've been thorough. If it's not up here, it isn't a word.",
		"them": [["PUNCH", "One arm. One person. It's over very quickly."], ["TANTRUM", "You need a floor, and somebody watching."], ["PLATE", "They do it at weddings. In daylight, so you can duck."],
			["COUP", "Everybody's in on it, except whoever's in charge."], ["BOOMERANG", "It comes back. I don't see what you'd gain."], ["PILLOW", "I've done it alone. For hours. You get tired of fetching it."]],
		"facts": [["There's a bit of a letter sticking out of the scratching. It's the leg of a P.", ["TANTRUM", "BOOMERANG"], "Four left, with a P in. There aren't any others. I went through them twice."],
			["You do it with the lights off.", ["PLATE"], "You'd want to see where that was going. Everybody would."],
			["It takes the WHOLE TOWN.", ["PUNCH", "PILLOW"], "Then there's only one word it can be. Oh, that's not good. That's a FRENCH one."]],
		"no": {"COUP": "It fits. That's what's worrying me. It fits."},
		"last": "The whole town. In the dark. And then they leap. I know what you call that."},
	"shuffle": {"kind": "shuffle", "title": "HOLDING MY PLACE", "ask": "When Lyle moves up, I move up. Not before. There are only two rules, and that's the big one.",
		"good": ["One step! We're moving. It's really happening.", "Another one. They must be letting people in.", "I can smell the front. It smells like a farm. A nice one.", "That's four. I can see what Lyle uses in his hair.", "Five. I'm standing in Lyle's shoes. I mean I'm IN them."],
		"soon": ["Sorry. SORRY. I thought you'd gone.", "That was his heel. He's being very nice about it.", "He was only shifting his weight. He's allowed to do that."], "late": "A pigeon's cut in. It just walked in. It didn't even look at me!"},
	"guests": {"kind": "guests", "title": "PUTTING THEM TO SLEEP", "title2": "\"So. ENVELOPES.\"", "ask": "I need a subject that NOBODY can join in with. If one of them likes it, he'll wake up.",
		"who": [["His cousin", "boats", "3a5a7a", "6a4a2c"], ["The other cousin", "driving", "7a3a3a", "2a2224"], ["Curt", "snacks", "5a6a3a", "a87a4a"]],
		"go": [[["The history of the paper clip", -1], ["Twelve kinds of knot", 0, "Oh! Do the bowline!"], ["How roads get their numbers", 1, "Now, I took the 80 to get here."]],
			[["Who decides how long a yard is", -1], ["The man who invented the corn chip", 2, "I'd like to shake his hand."], ["Lighthouses that had to be moved", 0, "We've moored by one of those!"]],
			[["Why the alphabet's in that order", -1], ["What's in the glue on an envelope", 2, "Is that the minty kind? I like that kind."], ["Bridges with a weight limit", 1, "Want to know what mine weighs?"]],
			[["The underneath of carpets", -1], ["Salt, and where they keep it", 2, "Did somebody say chips?"], ["Water, and what floats", 0, "You know what floats? MINE does."]],
			[["Forms you fill in to get other forms", -1], ["Cheese that's been to space", 2, "Did it come back?"], ["The inventor of the parking space", 1, "I got a great one outside!"]]],
		"good": ["His cousin's stopped chewing.", "The other cousin just looked at his watch. It's not even on.", "There goes one. He said he'd left the oven on. In Nebraska.", "That's two. He didn't even look for his hat.", "And that's Curt. He shook my hand. He said it was lovely, and what time's breakfast?"]},
	"right": {"kind": "right", "title": "HE WAS RIGHT ABOUT", "ask": "There's room for ONE thing. She's got to agree with it.",
		"says": [["ALIENS", "I'd want you to show your work, dear.", false], ["THE TENDERS", "Full marks. You showed your work.", true], ["THE MOON", "You told the class it was a LAMP, Norbert.", false], ["PIGEONS", "We had one in class for a week. It napped.", false],
			["THE BUS", "It was only late. It wasn't following you.", false], ["ONE THING", "That's a C, dear. But a C is a pass.", true], ["HIS SHOELACES", "They're undone right now.", false], ["NAPS", "You said somebody ought to stay up. ...Well. Somebody ought to.", true]]},
	"homes": {"kind": "homes", "title": "EVERYBODY OUT, EVERYBODY IN", "ask": "One house is empty. Whose IS it? Look at what's inside, and send them home.",
		"who": [["Dudley", "It's the smallest one. There's a clock in every room, and one in the fridge.", "I'll have to buy a pillow."], ["Eunice", "There's a scrapbook. It's got one clipping in it, about some beans.", "They kept my beans! They've been dusting my BEANS!"],
			["Howie", "There are nineteen pairs of pants. They've all got the TAGS on.", "I know how this ends. I read ahead."], ["Prue", "The table's set for dinner. It's for this coming Friday.", "Finally! I've been ready since March!"], ["Winslow", "It's all beds. Even the kitchen's a bed.", "Mm? ...Oh, that's the good one. That's MY one."]],
		"no": ["Oh, no, that isn't mine. It's lovely, though.", "I couldn't. I'd only get used to it.", "It's very nice. It's just not very me.", "I'll wait. I don't want to be any trouble."], "happy": ["I'm in! I'm not coming out again.", "I'm fine where I am. For once."],
		"good": "That's all five. It took four minutes. It took them MONTHS not to mention it.", "all": "Everybody's home. The clock's empty. It's stopped snoring."},
	"bump": {"kind": "bump", "title": "PLAYING A TRUCK", "ask": "Each truck slides everything one square right. Lose the black king. Keep ours.",
		"games": [
			{"men": [["w", "king", 0, 4], ["b", "king", 2, 3], ["b", "horse", 1, 1]], "keep": ["king"], "hold": [["w", "king"], ["w", "king"], ["w", "king"]]},
			{"men": [["w", "king", 0, 3], ["w", "queen", 1, 5], ["b", "king", 2, 4], ["b", "queen", 0, 1]], "keep": ["king", "queen"], "hold": [["w", "queen"], ["w", "queen"]]},
			{"men": [["w", "king", 1, 5], ["w", "queen", 1, 3], ["w", "horse", 2, 5], ["b", "king", 2, 3], ["b", "queen", 0, 2]], "keep": ["king", "queen"], "hold": [["w", "king"], ["w", "king"], ["w", "king"]]}],
		"good": ["There goes the king. He didn't even say GOOD GAME.", "Off the edge! And the queen never moved a HAIR!", "That's checkmate. That's better than checkmate. He's on the grass."],
		"no": ["That one was ours. It's under the bench. Again.", "It's gone down the drain. I'll get it later. Again.", "The truck's good. I'll give it that. Again."], "slow": "He's still up there. We're out of trucks till tomorrow. Again."},
	"roll": {"kind": "roll", "title": "WHO'S A PERSON", "ask": "Cross out everybody who ISN'T a person. Look at where he leaves the paper.",
		"list": [["MR. A. HEDGE", "Butter Street. Leave it in him.", false, "Mr. Hedge. He was a good listener. He was a hedge."], ["ROSE BUSCH", "12 Syrup Street. Mind the dog.", true, "She's got a dog. A bush wouldn't get a dog. It'd know better."],
			["MR. F. HYDRANT", "Corner of Whisk Lane. Short, red.", false, "Short, red, and full of water. I've got an UNCLE like that. But no."], ["MS. L. POST", "Syrup Street. Tie it on.", false, "You don't tie a paper to a woman."],
			["STEPHEN STONE", "4 Waffle Street. He's upstairs.", true, "He's got an upstairs. A rock hasn't got an upstairs."], ["MRS. B. DRAIN", "Butter Street. Drop it in.", false, "She's a long way down. You have to wait for the splash."],
			["WOODY FENCE", "9 Waffle Street. Tips at Christmas.", true, "He tips. A fence has never given anybody a dollar."], ["MR. W. BARROW", "Behind the Finches'. Tip him first.", false, "You don't tip him money. You just tip him."],
			["IVY WALL", "7 Butter Street. Always wants two.", true, "She wants two. One's for her sister. Walls don't have sisters."], ["MISS STUMP", "End of Butter Street. Sit down.", false, "Everybody's sat on her. She never said a word."]]},
	"stare": {"kind": "stare", "title": "WHOEVER BLINKS FIRST", "ask": "Look him in the eyes. Things are going to go by. They'll WANT you to look.",
		"go": [["bus", [1, 0.1], "That's the Number 9. It's early. Don't look. Don't LOOK."], ["pigeon", [0, -1], "There's a pigeon on his hat. He hasn't moved. He's not even ticklish."], ["dog", [-1, 0.6], "That's a very good dog. I can tell without looking."],
			["donut", [-1, -0.5], "Somebody's walking by with a donut. It's got sprinkles. That's a trap."], ["saucer", [1, -0.8], "Something round just went over the roof. This is the worst day of my life."]],
		"no": ["I blinked. He saw. He's not even gloating.", "Dust! That was DUST! That one doesn't count.", "I wasn't blinking. I was thinking, with my eyes shut."], "good": "All right. ALL RIGHT. You win. Who trained you?"},
	"torn": {"kind": "torn", "title": "THE REST OF THE SIGN", "ask": "The wind got it in four pieces. They'll only fit ONE way. Look at how they're torn.",
		"says": ["PLEASE WAIT", "UNTIL THIS GRASS IS UP.", "THERE IS NO NEED", "TO FORM A LINE."], "stray": ["LOST: ONE GLOVE. HAVE THE OTHER.", "PIANO LESSONS. BRING A PIANO.", "FREE KITTENS. ALL GONE.", "FOUND: ONE GLOVE.", "YARD SALE. YARD NOT FOR SALE.", "HAVE YOU SEEN THIS SIGN?"],
		"good": ["It fits. I knew it. I said GRASS, and it's grass.", "\"There is no need.\" No need for what? Don't stop THERE!", "...Oh, for..."],
		"no": ["That's off a different sign. This square's FULL of opinions.", "It doesn't fit. There's a gap you could mail a LETTER through.", "No. Follow the edge along. It goes up where the other one goes up."]},
	"shouts": {"kind": "shouts", "title": "SAY SOMETHING ELSE", "ask": "I've got about five good shouts in me. Then it's just wheezing. Pick the ones it can't fake.",
		"last": "I've got ONE left.",
		"says": [["TESTING! ONE! TWO!", "TESTING! ONE! TWO! THREE!", "It went AHEAD of me. It couldn't wait."], ["SHE SELLS SEASHELLS!", "SHE SHELLS... HELLO!", "It gave up. An echo can't give up. It doesn't have the option."], ["BLESS YOU!", "THANK YOU!", "I heard it sniff. That's twice today I've been polite to a lake."],
			["YOU'RE NOT AN ECHO!", "YOU'RE NOT AN ECHO!", "...That could go either way."], ["HA HA HA!", "HA.", "It didn't think that was funny."], ["WHAT'S FOR LUNCH?", "WHAT'S FOR LUNCH? ...HAM!", "HAM. It's got ham. There's a sandwich out there."], ["MARCO!", "POLO!", "...POLO. It said Polo. I never said POLO!"]]},
	"swan": {"kind": "swan", "title": "FOG", "ask": "I shout MARCO, and it says Polo. The louder, the nearer. That's science.",
		"far": ["That was a long way off. It sounded like a man in a closet.", "It's getting louder. I can hear it pedaling.", "That was right in my EAR!"], "weeds": [[250, 200], [400, 310], [560, 90], [330, 80]], "neck": [450, 200],
		"bump": ["Excuse me. ...That was a log. It had a very long neck, for a log.", "It's that log again. It's LOOKING at me."], "found": "MARCO! ...POLO! ...OW!"},
	"jinx": {"kind": "jinx", "title": "ONE OF US IS AN ECHO", "ask": "I just need to say ONE thing he wasn't about to say. How hard can it be?",
		"rounds": [["YOU COPIED ME!", "I WAS HERE FIRST!", "STOP DOING THAT!", "He said it WITH me. At the same time. He didn't even look up."], ["PINEAPPLE!", "FORTY ONE AND A HALF!", "MY MOM MAKES A GOOD HAM!", "How did he know? He's always there, the second I open my mouth."],
			["RUTABAGA! SIDEWAYS! BLUE!", "QUACK!", "I GOT STUCK IN A PHOTO BOOTH!", "He can only do it when I talk. An echo can't go first. It's got to wait for me."], ["WHAT AM I GOING TO SAY NEXT?", "SAY SOMETHING ELSE!", "NO, YOU SAY SOMETHING ELSE!", "It's no good. Every time I SAY something. If I'd only shut up for a minute."], ["AAAAAAAAA!", "OOOOOOOOO!", "BANANAS!", "That's it. That's everything I know."]],
		"out": "(There's nothing left to say.)", "first": "...I HAD A SANDWICH IN THAT BOAT.", "won": "He went FIRST! I never said a WORD!"},
	"hold": {"kind": "hold", "title": "HOLDING A STRING", "ask": "\"Hold this. Don't let go.\" That's all he said. I'm very good at instructions.", "first": "This is easy. I could do this all day.",
		"wants": [["MY NOSE ITCHES.", "Let go to scratch it", "It's moved. It's behind my EAR now. It's testing me.", "It wasn't even an itch. It was a decoy. I've got it back."], ["A PAY PHONE'S RINGING.", "Let go to answer it", "Twenty rings. Somebody really wants to talk to a wall.", "It was for somebody named Carol. I've got the string back."],
			["FREE SAMPLES. ONE EACH.", "Let go to take one", "It was cheese. I could SMELL it. It was on a little stick.", "It was cheese! It was WORTH it! I've got the string back."], ["A MAN'S WAVING AT ME.", "Let go to wave back", "He's stopped. He looks hurt. I NODDED, sir. I nodded as hard as I could.", "He wasn't waving at me. It was a TAXI. I've got it back."],
			["IT MOVED. IT TUGGED.", "Let go if that was you", "It wasn't me. I'd have FELT it.", "It nearly got AWAY! It's got a head for corners!"], ["THERE'S A BUTTERFLY ON MY HAT.", "Let go to look at it", "I couldn't look. An old lady said it was blue.", "It's gone. It was only a leaf. I've got the string back."],
			["WELL DONE! THAT'S IT!", "You can let go now", "It wasn't it! Nobody said that! I nearly fell for my own THUMB!", "It wasn't it! Who said that? Give me that STRING!"]],
		"won": "That's my whole arm gone. He's left his CONE here. I'll just...", "lost": "I'm not built for this. But I know who is. That cone."},
	"heldit": {"kind": "order", "title": "FIVE PAGES OF A NOTEBOOK", "ask": "No names. No times. Just who had it, and why they let go. Put the shortest one first.",
		"cards": ["LADY WITH A SANDWICH. She said no thank you. She wiped my face.", "MAN WITH A PHONE. Held it for one video. It was a video of him.", "WAITRESS. Longer than the phone man. Then her pie was done.", "POLICEMAN. Longer than a pie. He let go for lunch. He said sorry.", "TALL MAN, VERY LOUD. Lunch came. He didn't have any. STILL GOING."],
		"last": "It's how long. It's how long they all held on.", "no": ["No. Somebody on here had a PIE in, and somebody never even took the string.", "It isn't that. One of them let go for lunch, and one of them didn't."]},
	"chart": {"kind": "chart", "title": "SOME KID, GRADE THREE", "long": "That's me. With an itchy nose. And it's not even near the top.", "short": "That's me. There was a lot going on. There was a butterfly."},
	"clips": {"kind": "clips", "title": "A VERY SERIOUS NOTE", "ask": "I've got one magazine. It's \"Casserole Monthly\". I'll have to work with what's IN it.", "from": "In \"Casserole Monthly\":", "keep": "first",
		"parts": ["DEAR", [["CRIMINALS", "VALUED CUSTOMER", "SOUS CHEF"], ["Straight in. No small talk.", "That's polite. That'll CONFUSE them.", "It was that, or \"dear leek\"."]], "\n", "I WANT MY", [["LOVED ONE", "LARGE BROWN DISH", "PIANO, BUT WORSE"], ["It said \"cook for your loved one\". I've left out the cooking.", "It's brown. It's large. They'll know what I mean.", "It's three clippings. It took me a while."]], "BACK.", "\n",
			"IF IT IS", [["OVERCOOKED", "LONELY", "SOGGY IN THE MIDDLE"], ["If there's one black note on it, they'll pay.", "It's not used to being on its own.", "I don't know what they've been DOING to it."]], "I will", [["PRESS FIRMLY", "CRY FOR HOURS", "STIR UNTIL SMOOTH"], ["It was about dough. It sounds TERRIBLE now.", "That was on the onion page. It's a THREAT, though.", "Let them wonder what that means."]], "\n",
			"SIGNED,", [["NOBODY YOU KNOW", "SERVES FOUR TO SIX", "NOT NORB"], ["They'll never work it out.", "Now they'll think there's SIX of us.", "That's one suspect they can cross off."]]],
		"won": "There. It's got everything. It's got feeling. And there's a coupon on the back."},
	"harp": {"kind": "harp", "title": "ALL THE WAY DOWN MAPLE STREET", "ask": "It's got wheels. That's good. It's downhill. That's... we'll see.",
		"good": ["It's playing something! It's playing it by ITSELF!", "I know this one! It's the one from the BANK! When they put you on HOLD!"],
		"hit": {"pothole": "That was a pothole! It went right through the low NOTES!", "cone": "Sorry! SORRY! It doesn't have BRAKES!", "goose": "He didn't move! He just LOOKED at it! He's never heard a harpsichord!", "pie": "Who leaves a pie in the street? ...It's cherry.", "bin": "That's trash day! That's trash day in F SHARP!"},
		"won": "There's the HOUSE! Whoa! WHOA! How do you tell it whoa?"},
	"clips2": {"kind": "clips", "title": "ANOTHER VERY SERIOUS NOTE", "ask": "I've still got the first one. I can cut \"HARPSICHORD\" out of THEIR note. It's never been so easy.", "from": "In a drawer at the Gulp 'n' Go:", "keep": "second",
		"parts": ["BRAD.", "WE HAVE YOUR HARPSICHORD.", "\n", "IT IS", [["CRYING", "ASKING FOR YOU", "VERY, VERY HEAVY"], ["He'll go to pieces. He can't even watch a sad dog.", "He's never been ASKED for. He'll run all the way.", "I'm not a monster. He ought to bring gloves."]], "\n", "IT MISSES YOUR", [["ELBOWS", "CHANNEL", "LOVELY SHOES"], ["He does have good elbows. He'll wonder how we know.", "He'll believe that. He'll put it in a video.", "They're new. He's been waiting for somebody to say."]], "\n",
			"BRING FOUR DOLLARS AND", [["A STRONG FRIEND", "NO QUESTIONS", "A LONG ROPE"], ["That's Steve. That's TWO birds.", "He's never had one anyway.", "He'll figure out why. About halfway down."]], "\n", "SIGNED,", [["DEFINITELY NOT NORB", "A PROFESSIONAL", "THE NIGHT"], ["He'd have thought of me. Now he can't.", "I've done two of these. That's a career.", "It gave me a chill. And I'm the one with the glue."]]],
		"won": "Dot, have you got a stamp? ...She's got a whole roll. How many of these has she sent?"},
	"form": {"kind": "form", "title": "A FORM, FOR HOSTAGES", "head": "PERSON BEING HELD", "ask": "There it goes. Let them talk. They always say more than they meant to.",
		"calls": [["\"Hi! He's in the bathtub, like it says. He's twenty two pounds, and he keeps bobbing up. Do I put something on top of him?\"", ["WHERE THEY'VE GOT HIM", ["Ohio", "A bathtub", "A motel by the airport"], 1, ["It narrows it down. But it isn't what she said.", "A TUB. And he keeps coming up for air. Good for him.", "It's usually a motel. She said something with a faucet."]], ["HOW BIG HE IS", ["Twenty two pounds", "Two hundred and twenty pounds", "Wouldn't say"], 0, ["That's nothing. That's a man and a half. The other way.", "She said twenty two. I asked myself twice.", "She DID say. She was proud of it."]]],
			["\"I've tied his legs, and I've rubbed him all over with butter. My husband says I should've done it the other way around. He's very slippery.\"", ["TIED BY", ["The hands", "The shoelaces", "The legs"], 2, ["She never said a word about hands. That worries me.", "He'd have to have shoes. She'd have mentioned shoes.", "Just the legs. So his hands are free. ...What's he waiting for?"]], ["WHAT THEY'VE DONE TO HIM", ["Buttered him", "Questioned him", "Hurt his feelings"], 0, ["BUTTERED. I've never seen that on a form. I've had to draw a new box.", "They haven't asked him ONE question. It's just been butter.", "It's got to. But she didn't say so."]]],
			["\"We got him Friday. He was right at the bottom, with nine of them on top of him. And now it says there's a little bag, and we can't find the bag.\"", ["LAST SEEN", ["Under nine others", "Getting on a bus", "In a good mood"], 0, ["NINE to one. He never stood a chance.", "With what for a ticket? It's not that.", "Nobody's in a good mood with that many people on top of him."]], ["WHAT THEY'RE AFTER", ["The keys", "A little bag", "The recipe"], 1, ["It wasn't keys. It was smaller than that. You could hear them looking.", "They can't find it, and he's not talking.", "Nobody wants a recipe that badly. It was a bag."]]]],
		"down": ["I've hung up. Quick, before I lose it. Where did she say he WAS?", "I hung up. My hand's shaking. Write it DOWN, Norbert.", "That's enough. That's all I can take. What did he say?"], "won": "It's all here. It's everything but his name."},
	"slide": {"kind": "slide", "title": "THREE MEN, ESCAPING", "ask": "They're so small. They're so fast. Get them into the other cart!",
		"good": ["He went right IN! He didn't even look BACK!", "Got him! He's so cold. He's in shock.", "That's the big one! He nearly took the cart with him!"], "fast": ["He bounced OUT! He doesn't want to be SAVED!", "Too fast! He hit the back, and kept GOING!", "He went in, and he went through."],
		"short": ["He's stopped. He's only resting. I'll carry him. ...He's heavy.", "He's given up. Don't give UP, sir! I'll come and get you.", "He's run out of road. I'm coming, big fella."], "past": ["He's under a station wagon. He's safe. He's as safe as he's going to get.", "Missed! He's gone behind the tires. I'll use the HOOK end.", "He's met the curb. The curb's all right. The curb's cracked."],
		"won": "That's all three. They haven't said a word. They're so brave.", "lost": "I had to pick them all up by hand. They're freezing. Who would DO this?"},
	"jacks": {"kind": "jacks", "title": "GO AHEAD, CALLER", "ask": "Is it a bird, or is it one of MINE? They never say. You've got to listen.",
		"calls": [["\"It's round, it's golden, and there's steam coming off it. My whole family's standing around it with forks.\"", 0, "RESTING NICELY", "Nobody takes a fork to a saucer. Not twice.", "With forks? I've sent her to look out the window. She's very hungry."],
			["\"There's a bright light, and it's turning around, really slowly. It's right over the barn.\"", 1, "TOLD HIM: FOIL", "Over a barn. That's one of mine.", "I told him to check the rack. He says there isn't a rack. There's a cow."],
			["\"It's been up there for three hours, and it's not getting any browner.\"", 0, "WRONG SHELF", "Nobody ever waited for a saucer to get brown.", "I told her to run. She's run. It's still not brown."],
			["\"I was just looking at it, and it beeped at me, and the light went off by itself.\"", 0, "IT'S THE TIMER", "That's a timer. I've been fooled by that myself. I've got it on tape.", "I told him they've made contact. It was the timer. He's put a tie on."],
			["\"It's got legs! They weren't there before! They just came DOWN!\"", 1, "GAVE IT TWENTY MINUTES", "That's landing gear. If a turkey does that, you call a priest.", "I told her that means it's done. She's going out there with a fork."],
			["\"My wife says to give it a poke, and see what comes out. I can't reach it. I'm on the roof.\"", 1, "TOLD HIM: DON'T OPEN IT UP", "The roof. Don't poke it, sir! Not till it's LANDED!", "I told him to try a longer fork. He's asked his neighbor for a rake."]],
		"won": "It's the same three answers. EVERY time. She's the best investigator this county's ever had."},
	"tillery": {"kind": "pose", "title": "THE TRUTHHOUND_88 LOOKALIKE CONTEST", "by": "Official Drawing, by Desmond", "ask": "All I've got to do is look like me. According to that drawing.",
		"rounds": [["THE SIGH", [-1, -1, -1, -1], "I've never sighed like that in my life. They're all standing up."], ["THE POINT", [1, 0, -1, 1], "What am I pointing at? Nobody's asked. That man in the front row's crying."], ["\"WELL, ACTUALLY\"", [-1, 1, 1, 1], "I went and did the finger. The whole room said it with me."]],
		"slow": ["That's my REAL sigh! That's what it looks like!", "I point with my ELBOW in! I've always pointed with my elbow in!", "I say it quietly. I say it like a doctor."],
		"marks": [[9, 9, 3], [9, 10, 2], [10, 10, 2]], "third": ["\"He breathes in first. I've read about it.\"", "\"Too friendly.\"", "\"I've met him. He's taller.\""], "won": "Two of them loved me. Who's the one on the end? What's he got against me BEING me?"},
	"orange": {"kind": "bounce", "title": "ONE ORANGE, TWO STREETS", "ask": "Off the gutter, off the board, and onto the pillow. And not down the drain.",
		"wide": ["It's gone straight past the board. There goes breakfast.", "A dog's got that one. He looks very pleased with it.", "That's somebody's hedge. It's an orange tree now."],
		"past": ["Good bounce. Wrong house.", "It went by the crate. It didn't even wave.", "So close. That one's halfway to the lake."],
		"drain": ["Right down the storm drain. Somebody down there's going to be so happy.", "That's the drain again. I'm feeding the drain."],
		"good": ["In one. I'd like that in writing.", "Right on the pillow. It bounced once, and it lay down."], "last": "...I walked down there, and I put it on the pillow. That's how the pros do it."},
	"mended": {"kind": "sink", "title": "IS PAM FIBBING?", "who": "Custard Street Pam", "ask": "She's got a wagon, and a very nice smile. I've got three papers.",
		"papers": ["A mailbox on Biscuit Street. Oiled, straightened, and numbered 14.", "A bench with a new slat. There's paint on the road, all the way over to Custard Street.", "The list. \"He won't say it's broken. He'll just stop using it.\""],
		"says": [["I haven't set foot over there in years, hon. It's the principle of the thing.", 1, "...The can said quick drying."],
			["That mailbox just stopped squeaking by itself, I expect. They do.", 0, "I suppose they don't number themselves."],
			["I like the look of that street, hon. Always have. Don't you repeat that.", -1, "I mean it. He'd have it put on a sign."],
			["And it isn't for anybody in particular. I just enjoy a screwdriver.", 2, "...Give me that, hon. That one's private."]],
		"no": ["That's a lovely piece of paper, hon. It's not about that.", "Try another one. I'm not going anywhere.", "I think you've got that one upside down, hon."]},
	"putt": {"kind": "putt", "title": "HOLE NINE", "ask": "Around the rocks, and in between the teeth. He blinks with his mouth. Everybody knows that.",
		"tooth": ["That was a tooth. He didn't even flinch.", "The left tooth's a trap. I SAID it was a trap. I hit it anyway.", "He's chewing. He's chewing at me.", "That one had a crown on it. It rang.", "I've flossed him. That's all I've done.", "He's smiling. He was painted like that. I don't care."],
		"rest": ["I'm playing it from there. That's golf.", "It isn't level. NOTHING out here's level.", "I've been closer to the Moon. I've BEEN to the Moon."],
		"one": "In ONE! IN ONE! Forty YEARS! Did anybody see that? Carl! CARL!", "won": "It's IN! Right down the THROAT! ...Why can I still hear it?", "lost": "He leaned down. He leaned down, and he ATE it. That's in. I'm calling that in."},
	"growl": {"kind": "growl", "title": "GOOD NIGHT, WHOEVER YOU ARE", "ask": "There it goes. Same time EVERY night. It's rude not to answer.",
		"says": [[[0.7], "Short one. That's \"hello\". I'm nearly sure it's \"hello\".", "Hello. We've said hello. My mother doesn't know about this."], [[1.6], "That's a long one. It's had a long day.", "Me too. I had to talk to a mailman."],
			[[0.5, 0.5, 1.2], "That's a question. It went up at the end.", "I don't know what I just said yes to."], [[2.3], "That's the big one. It's got a whistle on the end. That's \"good night\".", "Good night. ...It bubbled. It's never BUBBLED before."]],
		"no": ["It's gone quiet. I think I said something about its mother.", "That wasn't a word. You can tell. It's thinking.", "I had something in my throat. PARDON me. Go again."], "won": "That's the best conversation I've had all week."},
	"trays": {"kind": "duck", "title": "SATURDAY, TWELVE NOON", "ask": "They're all LOOKING at me. Somebody's brought a folding chair. What do I do?", "signs": ["NUGGET NATION", "TAMMY'S TENDERS"], "what": ["tray"],
		"yells": ["\"You call that a nugget?\"", "\"My mother WARNED me about you!\"", "\"You've got crumbs in your BEARD, Hank!\"", "\"Twenty six YEARS I've been looking at that apron!\"", "\"You said you'd fix the FAUCET!\"", "\"I know what you put in the COLESLAW!\"",
			"\"Hold STILL, so I can miss you!\"", "\"That's for the BOAT, Hank!\"", "\"You SNORE! In the CAR! While you're driving it!\"", "\"Your sauce is only ketchup with a JOB!\"", "\"And don't forget it's TRASH night!\"", "\"And I'd do it all again, you big LUMP!\""],
		"hit": ["OW! That's a TRAY! That's a real TRAY!", "That one had COLESLAW on it!", "He never SAID they'd be this fast!", "I've lost my HAT! ...I've got it. Go again."], "won": "They're standing up! They're CLAPPING! I took a bow, and one went over that too!", "lost": "I got most of them with my head. They loved it. They're asking what time I'm on tomorrow."},
}


static func play(which: String) -> Mini:
	var o: Dictionary = SETS.get(which, {})
	match o.get("kind", ""):
		"who": return Who.new(o)
		"order": return Order.new(o)
		"sink": return Sink.new(o)
		"tries": return Tries.new(o.merged({"key": which}))
		"squeak": return Goes.Sample.new(o)
		"pairs": return Pairs.new(o)
		"ride": return FairGames.Ride.new(o)
		"scream": return FairGames.Scream.new(o)
		"duet": return HomeMade.Duet.new(o)
		"carton": return HomeMade.Carton.new(o)
		"pull": return HomeMade.Pull.new(o)
		"sketch": return Sketch.Draw.new(o)
		"meet": return Sketch.Meet.new(o)
		"morning": return TownClock.SevenOClock.new(o)
		"wish": return Suggest.Wish.new(o)
		"shuffle": return TheLine.Shuffle.new(o)
		"torn": return TheLine.Torn.new(o)
		"guests": return TheScore.Guests.new(o)
		"stare": return TheSteady.Stare.new(o)
		"bump": return TheBump.Bump.new(o)
		"roll": return FortyPapers.Roll.new(o)
		"right": return ThePlot.Right.new(o)
		"homes": return OneOver.Movers.new(o)
		"clips": return GiveItBack.Clips.new(o)
		"harp": return GiveItBack.Harp.new(o)
		"pose": return Doing.Pose.new(o)
		"bounce": return Downhill.Bounce.new(o)
		"putt": return Doing.Putt.new(o)
		"growl": return Doing.Growl.new(o)
		"duck": return Doing.Duck.new(o)
		"form": return RoastLine.Form.new(o)
		"slide": return RoastLine.Slide.new(o)
		"jacks": return RoastLine.Jacks.new(o)
		"hold": return HoldThis.Hold.new(o)
		"chart": return HoldThis.Chart.new(o)
		"shouts": return LakeSays.Shouts.new(o)
		"swan": return LakeSays.Swan.new(o)
		"jinx": return LakeSays.Jinx.new(o)
		"slips": return HatSlips.new(o)
		"reviews": return TwoStars.Reviews.new(o)
		"peck": return TwoStars.Peck.new(o)
		"loop": return FairGames.Loop.new(o)
		"stroll": return FairGames.Stroll.new(o)
	return Mini.new()


const PAPER := Color("efe8d2")
const INK := Color("2a2420")
const BLUE := Color("23407a")
const RED := Color("a83028")


## What they all have in common: somewhere to pin things, and what he says about it along the bottom.
class Desk extends Mini:
	var said := ""
	var good := true
	var slips := 0
	var faces := {} # held on to, or they're gone again before they're drawn
	var hush := 0.0 # nothing can be pressed while something's being shown

	func matters() -> int: return 1

	func rolls() -> Array: return ["left", "right", "up", "down"]

	func step(dt: float) -> void: hush = maxf(0.0, hush - dt)

	func say(s: String, right := true) -> void:
		said = s
		good = right
		if not right: slips += 1
		Sound.play("clue" if right else "bonk", -4.0)

	func marks() -> float: return clampf(1.0 - slips * float(o.get("each", 0.1)), 0.35, 1.0)

	## Which way he's pushed, if he has.
	func way(e: InputEvent) -> Vector2i:
		for q: Array in [["g_left", Vector2i.LEFT], ["g_right", Vector2i.RIGHT], ["g_up", Vector2i.UP], ["g_down", Vector2i.DOWN]]:
			if e.is_action_pressed(q[0]): return q[1]
		return Vector2i.ZERO

	func cork(r: Rect2) -> void:
		draw_rect(r, Color("7a5834"))
		for i in 70: draw_circle(r.position + Vector2(4 + fmod(i * 137.5, r.size.x - 8), 4 + fmod(i * 71.3, r.size.y - 8)), 2, Color(0, 0, 0, 0.12))

	func paper(r: Rect2, c := PAPER, on := false) -> void:
		draw_rect(Rect2(r.position + Vector2(4, 5), r.size), Color(0, 0, 0, 0.3))
		draw_rect(r, c)
		if on: draw_rect(r.grow(3), UI.GREEN, false, 4)

	func tack(at: Vector2) -> void:
		draw_circle(at, 7, Color("c83028"))
		draw_circle(at - Vector2(2, 2), 2.5, Color("ff9a8a"))

	## Words in a space, as big as they fit.
	func block(r: Rect2, s: String, px: int, c: Color, f: Font = null, mid := false) -> void:
		var ff := f if f else Kit.hand
		while px > 12 and ff.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px).y > r.size.y: px -= 1
		var tall := ff.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px).y
		var y := r.position.y + ff.get_ascent(px) + (maxf(0.0, r.size.y - tall) / 2.0 if mid else 0.0)
		draw_multiline_string(ff, Vector2(r.position.x, y), s, HORIZONTAL_ALIGNMENT_CENTER if mid else HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px, -1, c)

	func speaks(y: float) -> void:
		if said != "": block(Rect2(area.position + Vector2(40, y), Vector2(800, 56)), said, 23, UI.GREEN if good else UI.AMBER, Kit.hand, true)

	func face(who: String, r: Rect2, dim := Color.WHITE) -> void:
		draw_rect(r, Color("3a4a4c"))
		if not faces.has(who): faces[who] = Art.face(who, {})
		if faces[who] != null: draw_texture_rect(faces[who], r, false, dim)


# ================================================================ cross them out
class Who extends Desk:
	## them: [[name, what he knows about them], ...]: up to six, and they've all been painted.
	## facts: [[what he knows about whoever did it, [who that rules out], what he says when they're gone], ...]
	## no: {name: what he says if he crosses them out and it could still be them}. Otherwise one of NOPE.
	## last: what he says to whoever's left. bits: they're words, and there's nobody to have a face.
	const NOPE := ["No. That one could still be them. I'm not a BULLY.", "I crossed them out, and it felt wrong. I've uncrossed them.", "It fits them. I read it again. It still FITS them."]
	var pick := 0
	var n := 0 # which fact
	var out: Array = [] # crossed out
	var fresh := {} # when each was
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func teach() -> Array: return ["Read the note at the top.", "Cross out every word it rules out." if o.has("bits") else "Cross out everybody it rules out.", "Do that for each note, till there's only one left."]

	func left_() -> Array: return (o.facts[n][1] as Array).filter(func(w: String) -> bool: return w not in out)

	func spot(i: int) -> Rect2:
		var wide := 274.0
		var many: int = o.them.size()
		var row := i / 3
		var of := mini(3, many - row * 3)
		return Rect2(area.position + Vector2(440 - of * (wide + 10) / 2.0 + (i % 3) * (wide + 10) + 5, 132 + row * 146), Vector2(wide, 134))

	func auto() -> void:
		for i in o.them.size():
			if o.them[i][0] in left_():
				pick = i
				cross()
				return

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		var many: int = o.them.size()
		if w.x != 0: pick = posmod(pick + w.x, many)
		elif w.y != 0: pick = clampi(pick + w.y * 3, 0, many - 1) if pick / 3 + w.y in [0, (many - 1) / 3] else pick
		elif e is InputEventMouseMotion:
			for i in many: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if hush <= 0.0: cross()

	func cross() -> void:
		var w: String = o.them[pick][0]
		if w in out: return
		if w not in left_():
			say(o.get("no", {}).get(w, NOPE[slips % NOPE.size()]), false)
			return
		out.append(w)
		fresh[w] = t
		Sound.play("tick")
		poof(spot(pick).get_center(), "", UI.AMBER, 6)
		if not left_().is_empty():
			said = ""
			return
		say(o.facts[n][2])
		hush = 0.5
		if n + 1 < o.facts.size(): n += 1
		else:
			done = true
			for i in o.them.size(): if o.them[i][0] not in out: pick = i
			Sound.play("win")
			end(marks(), 2.8)

	func _draw() -> void:
		frame(o.title, "%s: pick     %s: cross out what the note rules out" % [Controls.key("move"), Controls.key("use")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		var top := Rect2(area.position + Vector2(60, 64), Vector2(760, 52))
		paper(top, Color("f4ecc0"))
		block(top.grow_individual(-14, -2, -14, -2), o.get("last", "") if done else o.facts[n][0], 25, RED if done else BLUE, Kit.hand, true)
		for i in o.facts.size(): draw_circle(area.position + Vector2(838, 74 + i * 18), 6, UI.GREEN if done or i < n else UI.AMBER if i == n else Color(0, 0, 0, 0.4))
		for i in o.them.size():
			var r := spot(i)
			var w: String = o.them[i][0]
			var gone := w in out
			paper(r, PAPER.darkened(0.45 if gone else 0.0), i == pick and not done)
			if o.has("bits"): # it's a word, and not a person
				block(Rect2(r.position + Vector2(10, 10), Vector2(254, 44)), w, 34, INK, Kit.bold, true)
				block(Rect2(r.position + Vector2(12, 58), Vector2(250, 70)), o.them[i][1], 21, INK if gone else BLUE)
			else:
				face(w, Rect2(r.position + Vector2(8, 8), Vector2(90, 90)), Color(0.45, 0.45, 0.45) if gone else Color.WHITE)
				block(Rect2(r.position + Vector2(8, 101), Vector2(258, 28)), w, 20, INK, Kit.bold)
				block(Rect2(r.position + Vector2(106, 8), Vector2(160, 92)), o.them[i][1], 20, INK if gone else BLUE)
			if gone:
				var k := clampf((t - float(fresh[w])) * 6.0, 0.0, 2.0)
				var a := r.position + Vector2(12, 12)
				var b := r.position + (Vector2(262, 122) if o.has("bits") else Vector2(94, 94))
				draw_line(a, a.lerp(b, minf(k, 1.0)), Color("d8301e"), 7.0)
				if k > 1.0: draw_line(Vector2(b.x, a.y), Vector2(b.x, a.y).lerp(Vector2(a.x, b.y), k - 1.0), Color("d8301e"), 7.0)
			elif done:
				draw_arc(r.position + (Vector2(137, 60) if o.has("bits") else Vector2(53, 53)), 58.0, -1.4, -1.4 + TAU * 1.05 * clampf((t - float(fresh[out[-1]]) - 0.4) * 1.8, 0.0, 1.0), 40, Color("d8301e"), 6.0)
		speaks(436)


# ================================================================ in the right order
class Order extends Desk:
	## cards: what happened, first to last, up to five. Each has something in it that says where it goes.
	## ask: what he's trying to work out. last: what he says when it's right. no: [what he says when one's put somewhere, and it isn't yet]
	## tight: {which card comes first of two: what he says when those two are next to each other}, if it's worth saying.
	var pick := 0
	var held := false
	var row: Array = [] # which card's in each place
	var lit := {} # pairs he's been told about
	var done := -1.0
	var slide := {} # where each one is drawn, on its way to where it goes
	const NOPE := ["Closer. The string's gone a bit less SAGGY.", "That's an order. It isn't THE order.", "Time only goes one way. I've checked with a clock."]

	func matters() -> int: return 1

	func teach() -> Array: return ["Put the cards in order, the first on the left.", "Pick one up, move it along, and put it down.", "The string goes tight between two that are right."]

	func begin() -> void:
		var many: int = o.cards.size()
		row = range(many)
		var tries := 0
		while tries < 40 and (range(many - 1).any(func(i: int) -> bool: return row[i + 1] == row[i] + 1) or tries == 0): # none of it's right to begin with
			row.shuffle()
			tries += 1
		if tries >= 40: row.reverse()

	func rolls() -> Array: return []

	func spot(i: int) -> Rect2:
		var many := row.size()
		var wide := minf(210.0, 832.0 / many - 10.0)
		return Rect2(area.position + Vector2(440 - many * (wide + 10) / 2.0 + i * (wide + 10) + 5, 146 + sin(i * 2.3) * 9.0 + 16.0 * sin(PI * (i + 0.5) / many)), Vector2(wide, 190))

	func auto() -> void:
		row.sort()
		check()

	func _input(e: InputEvent) -> void:
		if ended or done >= 0.0: return
		var w := way(e)
		var many := row.size()
		if w.x != 0:
			var to := clampi(pick + w.x, 0, many - 1)
			if held and to != pick:
				var c: int = row[pick]
				row[pick] = row[to]
				row[to] = c
				Sound.play("tick")
			pick = to
		elif e is InputEventMouseMotion:
			for i in many:
				if i != pick and spot(i).has_point(mouse_at(e)):
					if held:
						var c: int = row.pop_at(pick)
						row.insert(i, c)
					pick = i
		elif e.is_action_pressed("g_use") or e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT and e.pressed != held:
			get_viewport().set_input_as_handled()
			if hush > 0.0: return
			held = not held
			Sound.play("item" if held else "tick", -6.0)
			if not held: check()

	func check() -> void:
		var many := row.size()
		var news := ""
		var some := false
		for i in many - 1:
			if row[i + 1] != row[i] + 1 or lit.has(row[i]): continue
			lit[row[i]] = true
			some = true
			news = o.get("tight", {}).get(row[i], news)
		if range(many).all(func(i: int) -> bool: return row[i] == i):
			done = 0.0
			held = false
			say(o.get("last", "That's it. That's how it went."))
			Sound.play("win")
			end(marks(), 3.0)
		elif some: say(news if news != "" else "Those two go together. I can feel it in the string.")
		else:
			var l: Array = o.get("no", NOPE)
			said = l[slips % l.size()]
			good = false
			slips += 1

	func marks() -> float: return clampf(1.0 - maxi(0, slips - 2) * 0.08, 0.4, 1.0)

	func step(dt: float) -> void:
		super(dt)
		if done >= 0.0: done += dt
		for i in row.size():
			var to := spot(i).position + (Vector2(0, -16) if held and i == pick else Vector2.ZERO)
			slide[row[i]] = to if not slide.has(row[i]) else (slide[row[i]] as Vector2).lerp(to, 1.0 - exp(-dt * 16.0))

	func _draw() -> void:
		frame(o.title, "%s: move along     %s: %s" % [Controls.key("move"), Controls.key("use"), "put it here" if held else "pick it up"])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		block(Rect2(area.position + Vector2(40, 62), Vector2(800, 40)), o.get("ask", ""), 25, PAPER, Kit.hand, true)
		var many := row.size()
		if slide.size() < many: return
		var wide := spot(0).size.x
		for i in many - 1: # the string, which goes tight where it's right
			var a: Vector2 = slide[row[i]] + Vector2(wide / 2, 0)
			var b: Vector2 = slide[row[i + 1]] + Vector2(wide / 2, 0)
			var tight: bool = row[i + 1] == row[i] + 1 and (lit.has(row[i]) and not held or done >= 0.0)
			var pts := PackedVector2Array()
			for k in 13: pts.append(a.lerp(b, k / 12.0) + Vector2(0, 0.0 if tight else 30.0 * sin(PI * k / 12.0)))
			draw_polyline(pts, Color("ff5a48") if tight else Color("8a2a20"), 5.0 if tight else 3.0)
		for i in many: if not (held and i == pick): _card(i)
		_card(pick)
		text(area.position + Vector2(36, 418), "FIRST", 19, Color(PAPER, 0.75), Kit.bold)
		text(area.position + Vector2(800, 418), "LAST", 19, Color(PAPER, 0.75), Kit.bold)
		speaks(436)

	func _card(i: int) -> void:
		var c: int = row[i]
		var r := Rect2(slide[c], spot(0).size)
		if held and i == pick: draw_rect(Rect2(r.position + Vector2(10, 22), r.size), Color(0, 0, 0, 0.35))
		paper(r, [PAPER, Color("dbe6ea"), Color("f4ecc0"), Color("ecd8d0"), Color("dce8cc")][c % 5 * 2 % 5], i == pick and done < 0.0)
		block(r.grow_individual(-10, -20, -10, -8), o.cards[c], 21, BLUE)
		tack(r.position + Vector2(r.size.x / 2, 4))


# ================================================================ that isn't so
class Sink extends Desk:
	## who: who's talking. papers: what's in the file, up to three, a line each.
	## says: [[what they say, which paper shows it isn't so, or -1 if it's true, what they say to that], ...]
	## no: [what they say to the wrong paper]. pic: "tree", for somebody who's in one. With no face and no pic, it's the phone
	## wants: what he's to work out about each thing they say. how: how it's played, if it isn't about fibbing.
	const TRUE := "THAT'S TRUE. None of these says it isn't."
	const WANTS := "Does a paper prove that's a fib? Or is it true?"
	const HOW := ["They say something. Is it a fib?", "If a paper proves it is, pick that paper.", "If none of them does, pick the green card."]
	var tried: Array = [] # what he's put down for this one, and it was something else
	var room: Scenery
	var tree: Scenery
	var pick := 0
	var n := 0
	var back := "" # what they said to it
	var clock := 0.0
	var hit := -9.0
	var shown := 0.0 # letters of what they're saying
	var fine := false # the last one was true

	func begin() -> void: said = o.get("ask", "")

	func teach() -> Array: return o.get("how", HOW)

	func many() -> int: return o.papers.size() + 1

	## Along the row, past whatever he's tried already.
	func _along(by: int) -> void:
		for i in many():
			pick = posmod(pick + by, many())
			if pick not in tried: return

	## Whoever it is, they've only rung up.
	func _phone(r: Rect2) -> void:
		Solid.table(self, r, Color("4c6468"), 8)
		var hop := roundi(absf(sin(t * 22.0)) * 2.0 * float(back == "" and shown < 60.0))
		Solid.stand(self, "phone %d" % hop, r.get_center() + Vector2(0, 74), 1.0, _phone_.bind(hop * 2.5), {"size": Vector2(190, 160), "pitch": 14.0, "clip": r})

	func _phone_(k: Solid, hop: float) -> void:
		var c := Vector2(0, -48)
		k.deep = 34.0
		k.draw_colored_polygon(PackedVector2Array([c + Vector2(-46, -34), c + Vector2(46, -34), c + Vector2(74, 48), c + Vector2(-74, 48)]), Color("a83028"))
		k.deep = 8.0
		k.disc(c + Vector2(0, 8), 30, PAPER)
		for i in 10: k.disc(c + Vector2(0, 8) + Vector2.from_angle(i * TAU / 11.0 - 0.6) * 21, 4.5, INK)
		k.disc(c + Vector2(0, 8), 10, Color("a83028"))
		k.deep = 30.0
		k.draw_line(c + Vector2(-60, -54 - hop), c + Vector2(60, -54 - hop), Color("8a2620"), 20.0)
		for x: float in [-62.0, 62.0]: k.draw_circle(c + Vector2(x, -46 - hop), 20, Color("8a2620"))

	## Two eyes, in a hole, in a tree.
	func _tree(r: Rect2) -> void:
		var c := r.get_center()
		var w := r.size.x
		if tree == null:
			tree = Scenery.new(self, r.size, r.size.y, {"tilt": 0.0, "dim": 0.8})
			tree.wall(Color("3d6a44"), 20)
			tree.m.cyl(tree.wall_at(w / 2.0, r.size.y, -0.4), w * 0.4 / 75.0, w * 0.36 / 75.0, 3.0, Color("7a5638"), 1, 0, 24)
			for i in 14:
				var u := i * TAU / 14.0
				tree.m.ball(tree.wall_at(w / 2.0 + cos(u) * w * 0.25, r.size.y / 2.0 + sin(u) * w * 0.3, 0.72), Vector3(0.18, 0.18, 0.14), Color("9a7650"), 1)
			tree.m.ball(tree.wall_at(w / 2.0, r.size.y / 2.0, 0.62), Vector3(w * 0.24 / 75.0, w * 0.29 / 75.0, 0.1), Color("140e0a"))
		tree.show(self, r.position)
		var shut := fmod(t, 3.1) < 0.14
		var look := Vector2(sin(t * 1.7) * 4.0, 1.0)
		for x: float in [-1.0, 1.0]:
			var e := c + Vector2(x * w * 0.09, -12)
			if shut: draw_line(e - Vector2(9, 0), e + Vector2(9, 0), Color("c8a888"), 3)
			else:
				draw_circle(e, 11, Color("f4f0e0"))
				draw_circle(e + look, 5, INK)
		for i in 7: draw_line(c + Vector2((i - 3) * 8, 16), c + Vector2((i - 3) * 9, 54 - absf(i - 3) * 5), Color("9a8a78"), 10) # that's a beard

	func which() -> int: return pick if pick < o.papers.size() else -1

	func auto() -> void:
		if back != "" or clock > 0.0: clock = 0.0
		else:
			pick = int(o.says[n][1]) if int(o.says[n][1]) >= 0 else o.papers.size()
			show_()

	func spot(i: int) -> Rect2:
		var wide := 832.0 / many() - 10.0
		return Rect2(area.position + Vector2(24 + i * (wide + 10), 316), Vector2(wide, 112))

	func _input(e: InputEvent) -> void:
		if ended: return
		var w := way(e)
		if w.x != 0:
			if back == "": _along(w.x)
		elif e is InputEventMouseMotion:
			for i in many(): if back == "" and i not in tried and spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if back != "":
				if clock < 1.2 or hush > 0.0: return
				clock = 0.0
				return
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if shown < (o.says[n][0] as String).length(): shown = 999.0
			elif hush <= 0.0: show_()

	func show_() -> void:
		var q: Array = o.says[n]
		if which() != int(q[1]):
			var l: Array = o.get("no", ["That's got nothing to do with it."])
			say("\"%s\"" % l[slips % l.size()], false)
			tried.append(pick)
			_along(1)
			hush = 0.3
			return
		fine = int(q[1]) < 0
		back = q[2]
		hit = t
		clock = 9.0
		hush = 0.9
		said = ""
		Sound.play("item" if fine else "slam")
		if not fine: poof(area.position + Vector2(520, 170), "", UI.AMBER, 16, "star")

	func step(dt: float) -> void:
		super(dt)
		shown += dt * 46.0
		if back == "": return
		clock -= dt * (6.0 if robot else 1.0)
		if clock > 0.0: return
		if n + 1 >= o.says.size():
			if not ended:
				Sound.play("win")
				end(marks(), 0.4)
			return
		n += 1
		back = ""
		clock = 0.0
		shown = 0.0
		pick = 0
		tried = []

	func _draw() -> void:
		frame(o.title, "%s: pick a paper     %s: %s" % [Controls.key("move"), Controls.key("use"), "go on" if back != "" else "put it on the table"])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if room == null: # a wall, and the table
			room = Scenery.new(self, r.size, 238, {"tilt": 34.0, "dim": 0.75})
			room.wall(Color("5a4a40"), 8).ground(Color("7a5638"), 17)
			room.m.soft(room.wall_at(424, 234, 0.1), Vector3(12, 0.16, 0.2), 0.04, Color("8a6442"), 1)
		room.show(self, r.position)
		var since := t - hit
		var shake := sin(t * 60.0) * 8.0 * clampf(0.5 - since, 0.0, 0.5) if back != "" and not fine else 0.0
		var f := Rect2(area.position + Vector2(32 + shake, 72), Vector2(212, 212))
		if Art.face(o.who, {}) != null: face(o.who, f)
		elif o.get("pic", "") == "tree": _tree(f)
		else: _phone(f)
		draw_rect(f, UI.LINE, false, 2)
		var b := Rect2(area.position + Vector2(268, 72), Vector2(580, 150))
		draw_rect(b, PAPER)
		draw_colored_polygon(PackedVector2Array([b.position + Vector2(1, 60), b.position + Vector2(-18, 78), b.position + Vector2(1, 92)]), PAPER)
		block(Rect2(b.position + Vector2(18, 8), Vector2(420, 26)), (o.who as String).to_upper(), 19, RED, Kit.bold)
		var words: String = back if back != "" and since > 0.8 else o.says[n][0]
		if back == "" or since > 0.8: block(Rect2(b.position + Vector2(18, 38), Vector2(544, 104)), words.left(int(shown)) if back == "" else words, 27, INK, Kit.ui)
		for i in o.says.size(): draw_circle(area.position + Vector2(282 + i * 26, 244), 8, UI.GREEN if i < n or i == n and back != "" else UI.AMBER if i == n else Color(1, 1, 1, 0.16))
		if back != "" and since < 0.8:
			var k := clampf(since / 0.14, 0.0, 1.0)
			draw_set_transform(b.get_center(), -0.09, Vector2.ONE * lerpf(2.0, 1.0, k))
			var s: String = o.get("stamp", ["THAT'S TRUE", "THAT'S A FIB"])[0 if fine else 1]
			var c := Color("2f6a38") if fine else RED
			draw_rect(Rect2(-190, -36, 380, 68), Color(PAPER, 0.9))
			draw_rect(Rect2(-190, -36, 380, 68), c, false, 5)
			middle(Vector2(0, 14), s, 38, c, Kit.bold)
			draw_set_transform(Vector2.ZERO)
		if back == "" and shown > float((o.says[n][0] as String).length()): # till then, there's nothing to answer yet
			shout(area.position + Vector2(440, 292), o.get("wants", WANTS) if tried.is_empty() else "Not that one. " + o.get("wants", WANTS), 23, UI.AMBER if tried.is_empty() else Color("ffc9a0"), Kit.bold)
		for i in many():
			var p := spot(i)
			var on := i == pick and back == ""
			if on: p.position.y -= 8
			if back != "" and i == pick: p.position.y -= 22.0 * clampf(since * 6.0, 0.0, 1.0)
			var last: bool = i == o.papers.size()
			var gone := i in tried and back == ""
			paper(p, (Color("dce8cc") if last else PAPER).darkened(0.5 if gone else 0.0), on)
			block(p.grow_individual(-10, -10, -10, -6), o.get("true", TRUE) if last else o.papers[i], 20, INK if gone else Color("2f6a38") if last else BLUE, Kit.hand, last)
		speaks(436)


# ================================================================ see what gives
class Tries extends Desk:
	## tries: [[what he could do, what comes of it], ...], up to five. need: how many before he's seen enough.
	## None of them's wrong. last: what he makes of it all. What he does for each is in goes.gd: a few seconds of really doing it.
	var pick := 0
	var did: Array = []
	var shown := 0.0
	var clock := 0.0
	var done := false
	var go_: Goes = null # what he's in the middle of doing
	var oops := ""

	func matters() -> int: return 1

	func begin() -> void: said = o.get("ask", "")

	func many() -> int: return o.tries.size()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(36, 68 + i * 48), Vector2(396, 42))

	func rolls() -> Array: return [] if go_ else super()

	func auto() -> void:
		if go_: did_it()
		elif clock > 0.0: clock = 0.0
		else:
			for i: int in many():
				if i not in did:
					pick = i
					go()
					return

	func _input(e: InputEvent) -> void:
		if ended or done: return
		if go_:
			go_.input(e)
			if Mini.pressed(e): get_viewport().set_input_as_handled()
			return
		var w := way(e)
		if w.y != 0 or w.x != 0: pick = posmod(pick + (w.y if w.y != 0 else w.x), many())
		elif e is InputEventMouseMotion:
			for i in many(): if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			if not did.is_empty() and shown < (o.tries[did[-1]][1] as String).length(): shown = 999.0
			elif hush <= 0.0 and pick not in did: go()

	func go() -> void:
		oops = ""
		said = ""
		Sound.play("paper")
		if Goes.has(o.get("key", ""), pick): go_ = Goes.new(self, o.key, pick)
		else: came()

	## However it went, something comes of it.
	func did_it() -> void:
		if go_.over < 0:
			slips += 1
			oops = Fresh.of(Goes.OOPS[go_.kind])
		go_ = null
		came()

	func came() -> void:
		did.append(pick)
		shown = 0.0
		hush = 0.6
		clock = 4.0
		Sound.play("item")

	func step(dt: float) -> void:
		super(dt)
		if go_:
			go_.step(dt)
			if go_.out > 0.75: did_it()
			return
		shown += dt * 46.0
		if did.is_empty() or done: return
		if shown < (o.tries[did[-1]][1] as String).length(): return
		clock -= dt * (6.0 if robot else 1.0)
		if did.size() < int(o.get("need", 3)) or clock > 1.0: return
		done = true
		say(o.last)
		Sound.play("win")
		end(marks(), 3.4)

	func marks() -> float: return clampf(1.0 - slips * 0.15, 0.5, 1.0)

	func _draw() -> void:
		if go_:
			frame(o.title, go_.hint())
			go_.draw()
			return
		frame(o.title, "%s: pick     %s: try it     %d of %d" % [Controls.key("move"), Controls.key("use"), mini(did.size(), int(o.get("need", 3))), int(o.get("need", 3))])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		for i in many():
			var r := spot(i)
			var gone := i in did
			paper(r, PAPER.darkened(0.35 if gone else 0.0), i == pick and not done)
			block(r.grow_individual(-12, -4, -12, -4), o.tries[i][0], 21, Color(INK, 0.6) if gone else BLUE, Kit.hand)
			if gone: draw_line(r.position + Vector2(8, 22), r.position + Vector2(8 + 380 * clampf((t - 0.0) if i != did[-1] else shown / 12.0, 0.0, 1.0), 22), Color(RED, 0.7), 3.0)
		var b := Rect2(area.position + Vector2(456, 68), Vector2(392, 234))
		paper(b, Color("f4ecc0"))
		tack(b.position + Vector2(b.size.x / 2, 6))
		if did.is_empty(): block(b.grow(-20), "WHAT HAPPENED:", 24, Color(INK, 0.35), Kit.bold)
		else:
			var words: String = o.tries[did[-1]][1]
			var px := 27
			while px > 16 and Kit.hand.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, b.size.x - 40, px).y > b.size.y - 40: px -= 1
			block(b.grow(-20), words.left(int(shown)), px, INK)
		for i in int(o.get("need", 3)): draw_circle(area.position + Vector2(470 + i * 26, 326), 8, UI.GREEN if i < did.size() else Color(0, 0, 0, 0.35))
		if oops != "" and not done: block(Rect2(area.position + Vector2(40, 346), Vector2(800, 76)), oops, 24, Color("ffc9a0"), Kit.hand, true)
		elif said != "": block(Rect2(area.position + Vector2(40, 346), Vector2(800, 76)), said, 26, PAPER, Kit.hand, true)


# ================================================================ whose is it?
class Pairs extends Desk:
	## left: what there is, up to five. right: whose each one is, in the same order, and they've all been painted.
	## bits: they're torn off things, and there's nobody to have a face.
	## yes: what he says when he's tied one to the right person. no: [what he says when he hasn't]
	const NOPE := ["No. That's not them. The string knew. It went limp.", "They'd never. Not on a weekday.", "I'd LIKE it to be them. That isn't the same thing."]
	var pick := 0
	var to := 0
	var held := false
	var tied: Array = [] # which on the left are done
	var order: Array = [] # who's in each place on the right
	var done := false
	var since := 0.0 # it was finished

	func begin() -> void:
		said = o.get("ask", "")
		order = range(many())
		var tries := 0
		while tries < 40 and (tries == 0 or order.any(func(i: int) -> bool: return order[i] == i)):
			order.shuffle()
			tries += 1

	func teach() -> Array: return ["Everything on the left goes with something on the right." if o.has("bits") else "Everything on the left goes with somebody on the right.", "Pick one, then tie it to where it belongs."]

	func many() -> int: return o.left.size()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(36, 62 + i * 73), Vector2(470, 66))

	func seat(i: int) -> Rect2: return Rect2(area.position + Vector2(590, 62 + i * 73), Vector2(258, 66))

	func _free(i: int, by: int, on: bool) -> int:
		for k in many():
			i = posmod(i + by, many())
			if (order[i] if on else i) not in tied: return i
		return i

	func auto() -> void:
		if pick in tied: pick = _free(pick, 1, false)
		held = true
		to = order.find(pick)
		tie()

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w.y != 0:
			if held: to = _free(to, w.y, true)
			else: pick = _free(pick, w.y, false)
		elif w.x != 0:
			if (w.x > 0) != held: _take(w.x > 0)
		elif e is InputEventMouseMotion:
			for i in many():
				if spot(i).has_point(mouse_at(e)) and i not in tied and not held: pick = i
				if seat(i).has_point(mouse_at(e)) and order[i] not in tied and held: to = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if hush > 0.0: return
			if e is InputEventMouseButton:
				for i in many():
					if spot(i).has_point(mouse_at(e)) and i not in tied:
						pick = i
						_take(true)
						return
				if not held or not seat(to).has_point(mouse_at(e)): return
			if held: tie()
			else: _take(true)

	func _take(on: bool) -> void:
		held = on
		if on and order[to] in tied: to = _free(to, 1, true)
		Sound.play("item" if on else "tick", -6.0)

	func tie() -> void:
		if order[to] != pick:
			var l: Array = o.get("no", NOPE)
			say(l[slips % l.size()], false)
			hush = 0.2
			return
		held = false
		tied.append(pick)
		say(o.yes[pick])
		hush = 0.4
		if tied.size() < many():
			pick = _free(pick, 1, false)
			to = _free(to, 1, true)
			return
		done = true
		Sound.play("win")
		end(marks(), 6.0 if o.has("last") else 3.0)

	func step(dt: float) -> void:
		super(dt)
		if not done: return
		since += dt
		if since > 2.6 and o.has("last") and said != o.last: say(o.last)

	func _string(a: Vector2, b: Vector2, sag: float, c: Color) -> void:
		var pts := PackedVector2Array()
		for k in 13: pts.append(a.lerp(b, k / 12.0) + Vector2(0, sag * sin(PI * k / 12.0)))
		draw_polyline(pts, c, 4.0)

	func _draw() -> void:
		frame(o.title, "%s: pick     %s: %s" % [Controls.key("move"), Controls.key("use"), ("tie it to that" if o.has("bits") else "tie it to them") if held else "take its string"])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		if order.size() < many(): return
		for i in many():
			var r := spot(i)
			paper(r, PAPER.darkened(0.2 if i in tied else 0.0), i == pick and not held and not done)
			block(r.grow_individual(-12, -6, -22, -4), o.left[i], 21, Color(BLUE, 0.7) if i in tied else BLUE, Kit.hand, true)
			var q := seat(i)
			paper(q, PAPER.darkened(0.2 if order[i] in tied else 0.0), i == to and held and not done)
			if o.has("bits"): # torn off something, and not a person
				block(Rect2(q.position + Vector2(24, 4), Vector2(228, 58)), o.right[order[i]], 20, INK, Kit.bold, true)
				continue
			face(o.right[order[i]], Rect2(q.position + Vector2(24, 4), Vector2(58, 58)))
			block(Rect2(q.position + Vector2(92, 4), Vector2(160, 58)), o.right[order[i]], 20, INK, Kit.bold, true)
		for i: int in tied: _string(spot(i).position + Vector2(460, 33), seat(order.find(i)).position + Vector2(10, 33), 0.0, Color("ff5a48"))
		if held: _string(spot(pick).position + Vector2(460, 33), seat(to).position + Vector2(-8, 33), 26.0 + 4.0 * sin(t * 5.0), Color("c83028"))
		for i in many():
			tack(spot(i).position + Vector2(460, 33))
			tack(seat(i).position + Vector2(10, 33))
		speaks(436)

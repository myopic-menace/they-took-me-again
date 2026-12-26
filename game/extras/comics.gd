class_name ComicBooks
extends RefCounted
## The Longbox: a shop in a truck, on Maple Street. Eight comics, six issues each, that he can read, and eighteen
## figures to stand in a case at home. It takes dollars (purse.gd), and the lady who runs it can be talked down.
## Kept in Extras.box("comics"): "own" {"vex1": how many times he's read it}, "figs" {id: true}, "rack" what's out today,
## "until" when it changes, "met", "scenes" how many plays he's put on, "done" {series: true}.

const PLACES := {"longbox": {"door": "in", "out": "cx_out", "zoom": 9.0, "clock": "OPEN. DON'T TOUCH", "notes": [[7, 3, "Comics"], [3, 3, "Figures"], [11, 4, "Odette"]]}}
const KEEPS := ["comics"]
const NEWS := {"comics": {"when": ["card", 8], "in": "pudding", "thing": "cx_truck", "say": ["There's a truck on Maple Street", "It says THE LONGBOX on it. Comics, and small plastic people. It takes money."], "c": "ffb070"}}
const NAMES := {"Odette": "c8d8f0"}
const LOOKS := {"Odette": {"skin": "8a5a3c", "hair": "d8d4d0", "hair_style": "bun", "top": "2a3444", "coat": "e8ecf0", "legs": "3a4048", "belly": 0.1, "glasses": "22222a"}}
const HATS := [["cx_beanie", "The Propeller Beanie", "It came free with forty eight comics. It's the only thing in here that moves.", "won"]]
const MEDALS := {"cx_all": ["First Issues, And The Rest", "I've got closure. I don't CARE for it.", "Collect all forty eight comics."], "cx_figs": ["Eighteen Small Friends", "They're not friends. They're acquisitions. ...Goodnight, everybody.", "Collect every figure from the Longbox."], "cx_play": ["Director's Cut", "All the voices are me. ALL of them. The horse was the hardest.", "Put on ten plays with the figures."]}
const NEW_EVERY := 480.0

## id: [title, colors: behind, body, trim; what's on its head, what shape it is, the emblem; what he says about it]
const SERIES := {
	"vex": ["CAPTAIN VEX", "2a3a7a", "c83a4a", "e8c848", "helmet", "man", "V", "It's the only comic that's ever got the TAXES right."],
	"beige": ["THE BEIGE AVENGER", "c8b898", "d8c8a8", "a89878", "mask", "man", "-", "He strikes from the middle of the room. Nobody ever remembers him leaving."],
	"ham": ["DETECTIVE HAM", "3a3a44", "e89aa0", "f0ece0", "fedora", "ham", "", "He's a ham. He's a detective. It's never explained. Somebody wrote in to ask, once. They printed his letter upside down."],
	"mom": ["MOON MOM", "1a1a34", "7ab8d8", "f0f0f4", "curls", "man", "M", "She's got the whole Moon to run, and she STILL cuts the crusts off."],
	"duck": ["LAW DUCK", "6a4a34", "f0e0a0", "2a2a30", "wig", "duck", "", "Everything in it's legally accurate. I've checked. Except that he's a duck."],
	"tales": ["TALES OF THE MILDLY UNEXPECTED", "4a2a5a", "8ad88a", "2a1a34", "", "ghost", "?", "I had to read it with the light on. I've ALWAYS got the light on. But this time it was because of the comic."],
	"gramp": ["ROBOT GRANDPA", "8a4a2a", "a8b0b8", "e8782a", "cap", "robot", "G", "He's got lasers. He just can't remember which button."],
	"no": ["THE INVISIBLE GARY", "4a7a6a", "4a7a6a", "f0ece0", "", "nobody", "", "You can't see him in any of the pictures. The artist's a genius."],
	"night": ["KNIGHT SHIFT", "26304a", "a8b0b8", "c83a34", "helm", "man", "K", "It's about honor, and duty, and propane."],
	"shush": ["LASER LIBRARIAN", "6a3a4a", "4a7a6a", "f0e0c0", "bun", "man", "!", "I read it in a whisper. It's the only respectful way."],
	"foot": ["BIGFOOT'S DAY OFF", "4a6a8a", "7a5638", "d8483a", "", "beast", "", "It's the most accurate one there is. I can't say how I know."],
	"snail": ["THE FASTEST SNAIL ALIVE", "8a7a3a", "c8a070", "d8483a", "", "snail", "", "It's the slowest thing I've ever read. I couldn't put it down."],
}
const ORDER := ["vex", "beige", "ham", "mom", "duck", "tales", "gramp", "no"]
const MORE := ["night", "shush", "foot", "snail"] # only the shop has these (nerdshop.gd)
## What happens in them: [what the issue's called, and then the three pictures]
const STORY := {
	"vex": [
		["The Form Of Doom", "Captain Vex has defeated the Moon Landlord. Again. The galaxy is safe.", "\"Not so fast,\" says a voice. It's The Accountant. \"You claimed the spaceship as a HOME OFFICE.\"", "\"It has a DESK in it,\" says Vex. But his eyes say otherwise. TO BE CONTINUED."],
		["Audit On Asteroid Nine", "\"Show me a receipt,\" says The Accountant, \"for this laser.\"", "Vex pats every pocket he has. He has no pockets. It is a leotard.", "\"It was a gift,\" says Vex. From behind the asteroid, somebody gasps."],
		["Who Gave Vex The Laser?", "It was Lady Quasar. It was their anniversary. He'd forgotten there WAS an anniversary.", "\"Six points of articulation,\" she says, \"and not one of them's your HEART.\"", "He gives her the asteroid. It's a rental."],
		["The Horse's Tale", "While the grown-ups argue, Vex's horse, Horse, looks out the window.", "He can see a planet with grass on it. Nobody's asked him. Nobody ever asks him.", "He presses the big red button. It was the one for the door."],
		["Horse Alone", "Four pages with no words. It's just a horse, in space, looking all right about it.", "On page five he meets another horse. They stand near each other.", "It won eleven awards. The writer never spoke about it, and then he retired."],
		["The Return", "Vex finds Horse. Vex says he's sorry. He says it to the wrong horse.", "The right horse forgives him, by standing slightly closer.", "\"Deductible,\" whispers The Accountant, and wipes his glasses. THE END. (Until the reboot.)"]],
	"beige": [
		["Nobody Saw A Thing", "Midnight. The bank. Six men in masks. And a seventh man, by the plant.", "\"How long's he been there?\" says one. \"Who?\" says another. There's six masks, and nobody's brought a list.", "They're all in handcuffs by page nine. The police thank the plant."],
		["A Man Of Average Height", "The villain has a sketch of the hero. It's an oval.", "\"It could be ANYBODY!\" he cries. \"It could be ME!\" He arrests himself, to be sure.", "The Beige Avenger has a sandwich. It's cheese. It's fine."],
		["Enter: MAGENTA", "She's loud. She's bright. She lands on a car. Everybody looks at her.", "So nobody's looking at him. They stop four robberies before lunch.", "\"We make a good team,\" says Magenta. \"Sorry, who ARE you?\""],
		["Date Night", "He's told her where he'll be sitting. He's told her what he'll be wearing.", "She walks past him six times. He waves. A waiter hangs a coat on him.", "He pays for both dinners, and he leaves a tip. It's fifteen percent. EXACTLY fifteen."],
		["The Accent Wall", "His nemesis has painted ONE WALL of the city. It's called \"Terracotta Dream\".", "Against it, for the first time ever, you can see him. A child points.", "\"He's just a man,\" says the child. \"Yes,\" says the Avenger. \"That's the whole POWER.\""],
		["Eggshell", "Magenta comes to the wall. She puts her hand on his. There's a smudge.", "Where they touch, it's a sort of a dusty rose.", "\"I can see you,\" she says. He's got no idea what to do with his face. THE END."]],
	"ham": [
		["The Glazed Look", "She came into my office like a bill. I'm a ham. I sat there. I'm good at it.", "\"My husband's missing,\" she said. \"And lunch is at one.\" She was holding a fork.", "I've been in this business twenty two years. I know when somebody wants a slice."],
		["Bone In", "The trail led to the docks. A ham can't walk. A kid pushed me there on a cart.", "\"You're asking a lot of questions,\" said the big guy, \"for a ham.\"", "I hadn't said anything. That's how you get them to talk."],
		["Honey, Roasted", "They found out where I live. It's a fridge. They'd left the door open. All night.", "I've kept my cool ever since. It was all in the one cooler.", "On the shelf, one clue. Mustard. HOT mustard. I only know one woman who takes it hot."],
		["The Cold Cut", "\"You're the husband,\" I didn't say. I just sat there, facing him.", "\"All RIGHT!\" he cried. \"I left her! I couldn't take the FORK anymore!\"", "Seventeen confessions this year. The Commissioner wants to know how I do it. I'm a ham."],
		["Best Before", "The doc looked at my label. He looked at me. He took off his glasses.", "\"How long have I got?\" I'd have said. \"Thursday,\" he said. He was crying. So was the mustard.", "One last case, then. I've always wanted to see the sea."],
		["The Big Sleep, With Pineapple", "The kid wheeled me down to the beach. He'd solved it himself. He'd just wanted company.", "\"You never said a word,\" said the kid. \"But you were always THERE.\"", "A gull took me at sunset. I'd do it all again. THE END. The kid's got his own office now. He's got a ham in it."]],
	"mom": [
		["One Small Step, And Wipe Your Feet", "Somebody's got to run the Moon. The men are all outside, jumping.", "\"Lunch!\" she calls. There's no air. They can't hear her. They all come in anyway.", "Eleven helmets by the door. She's labeled them. She's done it in pen."],
		["The Dark Side", "The laundry's on the dark side. It takes two weeks to dry, and then it's a cracker.", "There's something moving, behind the sheets. It's got too many arms.", "\"Good,\" says Moon Mom. \"You can hold the other end.\""],
		["He's Not A Pet", "The thing's called Terrence. He's nine feet tall, and he's scared of the vacuum. It's ALL vacuum.", "\"Can we keep him?\" say the men. \"He's a PERSON,\" says Moon Mom. \"He's got a coat.\"", "Terrence does the dishes. All of them. At the same time."],
		["Houston Calls On Sundays", "\"Moon Mom, we need you to launch the missile.\" \"I'm on the other line,\" she says.", "There IS no other line. She's looking at the phone. She's thinking about Terrence.", "She puts the missile keys where nobody'll ever look. It's the vegetable drawer."],
		["Meatloaf Protocol", "They've sent a General. He's very clean. He wants to know who's in charge.", "She gives him a plate. He has three helpings. He tells her about his mother.", "He goes home with a tub of it. He tells them the Moon's closed."],
		["Earthrise", "Everybody's asleep. She's got one cup of tea, and the whole Earth in the window.", "Terrence comes and sits by her. He's got four of the hands around a mug.", "\"I left the oven on,\" she says. \"Down there. In 1969.\" They both look at it for a while. THE END."]],
	"duck": [
		["Objection", "\"Quack,\" says Law Duck. The court goes silent. The bailiff takes his hat off.", "\"Could the counselor rephrase?\" says the judge. Law Duck looks at her sideways. It's the only way he can.", "\"...Sustained,\" says the judge. The jury's in tears."],
		["Bread, And Other Bribes", "Somebody's thrown bread at him. In court. Eleven slices. It's a white loaf.", "He knows it's bad for him. He knows it's from the mob. He LOOKS at it.", "He eats the evidence. The case collapses. He was working for the other side."],
		["Swan Lake City", "The new prosecutor's a swan. She's got a neck like a question.", "She tells the court that he was once a swan himself. An ugly one. It's a different duck. It's a different story.", "He says nothing. He's got water on his back. It rolls off."],
		["The People Vs. The Pond", "They want to fill it in. They want to put up a mattress shop.", "He calls the pond to the stand. They bring it in, in buckets. It takes all morning.", "\"Still waters,\" says the judge, very quietly, and she puts down her gavel."],
		["Out Of Season", "It's October. There's a man in the gallery with a hat with flaps on.", "Law Duck does the whole summing up from under the table.", "It's his best ever. You can only see the wig."],
		["Migration", "They all go south in the end. He's got his briefcase. He can't fly with it. He's tried.", "The whole court's come out on the steps. The swan's holding his wig.", "She keeps it. She puts it on. \"Quack,\" she says, to nobody. She means it. THE END."]],
	"tales": [
		["The Extra Stair", "A man goes down to his cellar every night. Twelve stairs. One night, there are thirteen.", "He measures them. He gets a carpenter. The carpenter says, \"It's a nice job, that.\"", "He got used to it. That's the horror. HE GOT USED TO IT."],
		["Somebody Else's Leftovers", "She lives alone. There's a tub in the fridge. It says \"DAVE\".", "She doesn't know a Dave. She eats it. It's lasagna. It's VERY good.", "The next night, there's a note. \"No problem,\" it says. \"DAVE.\""],
		["The Polite Knock", "Three knocks at the door. At three in the morning. He doesn't answer.", "\"Sorry,\" says a voice. \"Wrong house.\" The footsteps go away.", "Then, from the CLOSET: \"Was that for me?\""],
		["It Came From The Lost And Found", "One glove. It's in the box every morning. Whoever takes it brings it back.", "They won't say why. They all say the same thing. \"It holds ON.\"", "The last panel's just the box. It's got TWO gloves in it."],
		["The Portrait Blinks", "The painting's eyes follow you around the room. Then, one day, they don't.", "They're looking at something behind you.", "It turned out to be a very nice lamp. But he never sat with his back to it again."],
		["The Reader", "This one's about somebody reading a comic. In a basement. It's late.", "They get to the last picture. They think, \"This is about ME.\"", "It isn't. It's about the fellow standing behind you. THE END."]],
	"gramp": [
		["Reboot", "They built him to end all wars. He's eighty now. He's got a cardigan.", "\"GRANDPA, ALIENS!\" says the boy. \"In MY day,\" says Robot Grandpa, \"we had PROPER aliens.\"", "He gets up. It takes nine pages. The aliens wait. They're not animals."],
		["The Wrong Button", "The laser's on the left arm. Or that's the soup. One of them's the soup.", "The alien queen's covered in minestrone. She's never been so angry. She's never been so warm.", "\"There's more in the elbow,\" says Robot Grandpa."],
		["He Tells The One About The War", "It's a long story. The aliens have sat down. One of them's got a blanket.", "\"...and THAT'S why you never trust a toaster.\" Nobody's breathing. Some of them can't.", "The queen looks at her army. They're all asleep. She puts his feet up on a stool."],
		["Batteries Not Included", "He's slowing down. He's started calling the boy by the vacuum cleaner's name.", "The battery he needs isn't made anymore. There was only ever one shop.", "The boy gets on his bike. It's fifty miles. It's raining."],
		["The Shop At The End", "An old man behind a counter. \"I only sell them to family,\" he says.", "\"He's my GRANDPA,\" says the boy. The old man looks at him for a very long time.", "\"I built him, you know,\" he says. \"Nobody's ever called him that.\""],
		["Full Charge", "He wakes up. He knows the boy's name. He knows EVERYBODY'S name.", "\"I've remembered what the big red button does,\" he says. Everybody steps back.", "It plays a waltz. They're all dancing. Even the queen's come. THE END."]],
	"no": [
		["You Didn't Notice", "Here's a picture of a park. Gary's in it. He's by the bench.", "Here's the bench again. He's sat down now. You can tell by the pigeon's face.", "\"Nice day,\" says Gary. Nobody answers. It WAS a nice day."],
		["The Interview", "Three chairs. Two people in suits. One chair that's slightly pulled out.", "\"And where do you see yourself in five years?\" they ask.", "There's a very, very long silence. He got the job. He's still never been paid."],
		["Gary Fights Crime", "The burglar's looking at a vase. The vase is looking at him. It's floating.", "\"Put it back,\" says the vase. The burglar's a priest now.", "It was Gary's vase. It was Gary's house. He's on every page of this one."],
		["The Birthday", "A cake. One candle. Eleven empty chairs. Or are they? They ARE, though.", "The candle goes out.", "\"I'm not telling you what I wished for,\" says nobody."],
		["Somebody Else", "Another park. Another bench. This time there are TWO dents in it.", "\"I can't see you,\" says a voice. \"I can't see YOU,\" says Gary.", "The pigeon doesn't know where to look."],
		["The Wedding", "It's a very expensive photograph of a very empty church.", "Two rings, about four feet off the ground. The minister's looking somewhere in the middle.", "If you hold the last page up to a lamp, there's nothing there. They look so happy. THE END."]],
	"night": [
		["Ten Till Six", "He took an oath to guard the gate. It's a gas station. It's got a gate. It's for the propane.", "\"Halt,\" he tells a man in pajamas. \"State thy purpose.\" \"Milk,\" says the man.", "\"Then PASS,\" says the knight. It's $3.19. He bows to every single one of them."],
		["The Dragon On Pump Four", "It's enormous. It's breathing fire. It's parked across TWO bays.", "\"No smoking by the pumps,\" says the knight, and he points at the sign with his lance.", "The dragon's very sorry. It's been a long drive. It buys a little paper tree for the mirror."],
		["The Coffee", "It's been on since the reign of the last king. It doesn't pour anymore. It has to be cut.", "He drinks it. All of it. A quest's a quest.", "He sees through time. He sees the start of the world. He restocks the gum."],
		["The Black Knight", "He works at the gas station across the road. It's a penny cheaper.", "They meet at dawn, on the yellow line. They've both got name tags.", "\"Our restroom's CLEAN,\" says the Black Knight. The whole restaurant puts its fork down."],
		["Ye Olde Break Room", "It's one chair and a microwave. Somebody's eaten the king's burrito.", "\"It had my NAME on it,\" says the king. It's a small kingdom. He does Tuesdays.", "The knight confesses. They give him a mop. It's the heaviest sword he's ever held."],
		["Dawn", "Six o'clock. The day manager's here. Her name's Dawn. He's never seen her in the light.", "\"Quiet night?\" she says. There's a dragon asleep by the air pump. \"Verily,\" he says.", "She's brought two coffees. They're from across the road. He takes off his helmet, and he drinks it anyway. THE END."]],
	"shush": [
		["Overdue", "The book's forty years late. The man who borrowed it has got an army now.", "\"Nobody fines ME,\" says the Warlord. There's a small cough, right behind him.", "It's ten cents a day. It's one thousand, four hundred and sixty dollars. He pays in pennies. She COUNTS them."],
		["Shh", "She's only got the one power. It goes through walls.", "She shushed an avalanche, in 1971. It went back up.", "In the reading room, a man's opening a bag of chips. One finger at a time. He's been at it since noon."],
		["The Man Who Folded Corners", "Page 212. Page 340. He's left a trail. He WANTS to be caught.", "\"It's only a corner,\" he says. \"So's this,\" she says, and she puts him in it.", "His cell's got one book in it, and no bookmark. She isn't a monster. She's told him the page."],
		["Large Print", "Something's been eating the letters. It started with the vowels.", "\"T'S BHND Y,\" says the sign. She's a professional. She TURNS AROUND.", "It's a moth. It's read everything. It only wanted somebody to TALK to. She gives it a card."],
		["The Restricted Section", "There's a door with a chain on it. Behind it there's another door. Behind that, there's a shelf.", "There's one book on it. It's about her. There's a bookmark in it. It's at today.", "She doesn't read on. She puts it back where it goes. Under fiction."],
		["Closing Time", "\"The library will close in ten minutes.\" She's said it every night for fifty years.", "Nobody's leaving. They've all come in. The Warlord. The moth. The man with the chips. He's brought her some.", "\"...Fifteen minutes,\" she says. THE END."]],
	"foot": [
		["Out Of Focus", "He gets one day off a year. He puts on the good scarf. He's going to town.", "Everybody points. Everybody's got a camera. And every single picture comes out blurry.", "He only wanted one nice one. For his mother."],
		["Size Thirty One", "The man in the shoe shop measures the left. He measures the right. He goes and gets his brother.", "\"What'll you be using them for?\" \"Walking away from people,\" says Bigfoot.", "They fit. They light up at the heels. He's going to be SO easy to find."],
		["Matinee", "He sits in the back row, so he isn't in anybody's way. He cries at the previews.", "The film's about a monster in the woods. It's a man in a suit.", "\"I'd never run like that,\" he tells the lady next to him. She gives him a tissue. It's not ENOUGH tissue."],
		["The Yeti's In Town", "It's his cousin. He's got a condo now. He's had himself waxed.", "\"You should let them find you,\" says the Yeti. \"I do CRUISES.\"", "Bigfoot has the soup. He thinks about trees. He pays for both of them."],
		["Lost Dog", "There's a poster on a pole. There's a small boy under the poster. He's not crying. He's just leaking.", "And nobody in the whole county knows more about not being found.", "It's three in the morning, and it's raining. It was under the porch. It's ALWAYS under the porch."],
		["In Focus", "\"Can I take your picture?\" says the boy. Nobody's ever ASKED him before.", "He holds still. The dog holds still. The whole wood holds still.", "It's the best one anybody's ever got. The boy never shows it to a soul. Except that he mails one, to a cave. THE END."]],
	"snail": [
		["Struck By Lightning", "There's a flash. There's a smell like garlic. He can run a mile in nine hours.", "\"They're robbing the BANK!\" somebody shouts. \"I'm on my WAY!\" he says.", "He's on his way."],
		["Still On His Way", "Page one: the corner. Page two: the corner, but closer.", "A leaf overtakes him. He nods at it. He knows a professional when he sees one.", "The robbers have retired. They've got grandchildren. One of the grandchildren's a banker."],
		["Race Against Time", "Time's winning. It's ahead by a street.", "\"It isn't how fast you go,\" says an old man on a bench. \"It's who you're going TO.\"", "He thinks about that. It takes him until Wednesday."],
		["The Salt", "It's been waiting for years. It's a shaker. It's on a table, outside a cafe.", "It can't move either. They look at one another for eleven pages.", "Then the waiter clears the table. Neither of them's ever SPOKEN of it."],
		["He Arrives", "The bank's a coffee shop now. He pushes the door. It says \"PULL\". He's got all day.", "\"Nobody MOVE!\" he shouts. Nobody had been. It's that sort of place.", "An old man puts down his cup, and he puts up his hands. \"I KNEW you'd come,\" he says."],
		["The Long Way Home", "The old man gives him a ride. He carries him, on one finger, up where he can feel the wind.", "\"Is this fast?\" says the old man. \"It's the fastest I've ever BEEN,\" says the snail.", "It's four blocks. They take all evening over it. THE END."]],
}
## What's drawn in each picture: where (n space, b a burst of light, r a room, c the city, g a park, w the sea), and then who and
## what: h him, B him close up, s the other one (PALS), H a horse, q a queen, f a fridge, d a door, t a table with a candle,
## l a lamp, p a phone, x a box, o two rings, e the Earth, k bread, i a ship, v a vase
const DRAWN := {
	"vex": ["nhe nis rhx", "nsx nB nhs", "bB nhs nhe", "niH neH bx", "nH nHH nHH", "nhH nhH bsH"],
	"beige": ["cv csss bB", "rs css rhk", "bs bhs chs", "rhst rt rh", "cl gh bB", "chs bhs bB"],
	"ham": ["rhl rsh bB", "wh wsh bB", "rfh bB rfv", "rhs bsh rhl", "rBl rhl wh", "wsh wB wh"],
	"mom": ["nhe nhx rd", "nex ns nhs", "nsh rhs rst", "rhp bB rf", "rs rhst nie", "nhe nhse nBe"],
	"duck": ["bB rsh rsss", "rhk bB rk", "rs bB wh", "gs gx rl", "gh rt bB", "wh bhs ws"],
	"tales": ["rds rs rd", "rfs rsk rf", "rds rd rds", "rx rsx bx", "rsl rsv rl", "rsl bB bh"],
	"gramp": ["rhs nqqq bB", "bB bqk rh", "rhqq bB rqq", "rh rsx cs", "rxl bs rx", "bB bh bhqs"],
	"no": ["gh gs ghs", "cs rh bB", "cv bv rhv", "rt rx bB", "gh ghs gs", "ro bo bB"],
	"night": ["chx rsh bB", "cD chD bD", "rht bB nhe", "cs chs bs", "rfx rsh bB", "chl csh wsh"],
	"shush": ["rsx bhs rsh", "bB gh rsk", "rx bsh rsd", "rl bB rhl", "rdd rhx bB", "rhl rsss bB"],
	"foot": ["gh css bB", "rsh bB ch", "rsh rhx rhs", "cs bs rhst", "csl gh rsd", "gsh gB bh"],
	"snail": ["bB cs ch", "ch cl rsss", "chl gsh bB", "ct bh cht", "rdh rhs bs", "chs bhs wsh"],
}
const PALS := {"vex": ["6a6a70", "e0b090", "glasses"], "beige": ["e83a9a", "e8b898", "hair"], "ham": ["4a7ab0", "d89a70", "cap"], "mom": ["7ad8b8", "8ae0c4", "arms"], "duck": ["f4f4f8", "f4f4f8", "swan"], "tales": ["5a6a8a", "d8a888", "hair"], "gramp": ["d8483a", "e0b090", "cap"], "no": ["8a909a", "8a909a", "pigeon"], "night": ["4a3a5a", "e0b090", "hair"], "shush": ["3a3a44", "d89a70", "cap"], "foot": ["4a8ac8", "e8b898", "cap"], "snail": ["8a5a4a", "e0b090", "glasses"]}
## [id, name, dollars, colors, how he starts, how he answers back, what he says when he gets it]
const TOYS := [
	["vex2", "Captain Vex (Office Edition)", 18, ["c83a4a", "2a3a7a"], "\"Nobody leaves this room until somebody's seen my stapler.\"", "\"I've saved the galaxy. I can save this.\"", "He comes with a tiny mug. It says \"MONDAYS\". There's a tiny Monday IN it."],
	["agent", "Agent Beige, With Folding Chair", 14, ["d8c8a8", "8a7a68"], "\"I was never here. I've been never here since nine.\"", "\"That's classified. So's the fact that it's classified.\"", "The chair folds. HE doesn't. That's the whole tragedy."],
	["quack", "Law Duck (In Court)", 16, ["f0e0a0", "2a2a30"], "\"Quack.\"", "\"Quack. QUACK. I rest my case.\"", "You press his back, and he objects."],
	["hamfig", "Detective Ham (Actual Size)", 12, ["e89aa0", "3a3a44"], "It says nothing. It's a ham. It's seen it all.", "The ham looks at him. The ham knows.", "It's just a small plastic ham. It's the best thing I own."],
	["terry", "Terrence, With Four Mugs", 20, ["7ad8b8", "4a6a8a"], "\"I made tea. I made ALL the tea.\"", "\"I could hug you. I could hug you twice. At once.\"", "Four arms. FOUR. Do you know what that costs in plastic?"],
	["gran", "Robot Grandpa (Sitting)", 18, ["a8b0b8", "e8782a"], "\"In MY day, this shelf was all fields.\"", "\"Which one of you's touched the thermostat?\"", "He says six things. Five of them are \"WHAT?\""],
	["magenta", "Magenta, Landing On A Car", 24, ["e83a9a", "f8d0e8"], "\"I've arrived. Whose car was that?\"", "\"Boring! NEXT!\"", "The car's included. The car's not all RIGHT, though."],
	["gary", "The Invisible Gary", 30, ["26262c", "26262c"], "...Nobody says anything. It's Gary.", "\"I've been here the whole time,\" says a voice.", "I paid thirty dollars for a stand. He's ON it. She said he's on it."],
	["queen", "The Alien Queen (Soup Damage)", 22, ["6a3a8a", "e8782a"], "\"KNEEL. Not there. That's where the soup was.\"", "\"I have ended worlds for less. ...Is there more?\"", "She smells faintly of minestrone. That's a feature."],
	["knightf", "A Knight With One Line", 12, ["9aa0a6", "6a4a34"], "\"Verily.\"", "\"Verily?\"", "He's got the one line. He's never wasted it."],
	["goosef", "Goose (Weapon Not Shown)", 16, ["f4f4f0", "e8902a"], "\"Honk.\" Everybody takes one step back.", "The goose has the keys. How has the goose got the keys?", "It says \"AGES 8 AND UP\". It means the goose."],
	["lunchf", "Lunch Lady Supreme", 14, ["f0ece0", "8a3a4a"], "\"You'll have what you're given.\"", "\"That's not a portion. THAT'S a portion.\"", "She's got a ladle. It's not removable. I've read that it's emotional."],
	["weather", "The Weatherman (Wrong)", 12, ["3a5a9a", "e8e0d0"], "\"It'll be dry. All week. You've got my word.\"", "\"Nobody could have seen this coming. I'm the one who's MEANT to.\"", "He points at things. He's pointing at the damp patch. He's RIGHT for once."],
	["mimef", "Mime In A Box (No Box)", 14, ["f4f0ec", "1c1a1e"], "(He's opened a door. There's no door. There's a draft.)", "(He's crying. He's leaning on it. It's holding.)", "The box is empty. The box was ALWAYS empty. You pay extra for that."],
	["mothf", "The Mothman's Accountant", 18, ["5a4a5a", "c8a048"], "\"Before anybody turns that lamp on, I'd like to see the bill.\"", "\"We can't keep spending like this, Kenneth.\"", "He's got a briefcase. In the briefcase there's a tiny sweater, with a hole in it."],
	["pigf", "The Pig From The Trial", 20, ["e8a0a0", "4a2a34"], "\"I'd like a different lawyer.\"", "\"I was at home. I'm ALWAYS at home. I'm a pig.\"", "France. 1386. It's the only courtroom set they ever made."],
	["gold", "Golden Horse (1 Of 11)", 60, ["e8b830", "a87818"], "The horse gazes at something none of them will ever understand.", "The horse stands slightly closer.", "Sixty dollars. SIXTY. ...He's looking out the window. I've put him by the window. There's no window."],
	["mystery", "The One Under The Cloth", 60, ["3a2a4a", "c8b8e0"], "\"You may take off the cloth,\" it says. \"ONCE.\"", "Something under the cloth's laughing. It's a nice laugh. That's worse.", "She made me sign for it. I haven't looked. I've looked. I'm not going to TALK about it."],
]
## The shop's own
const TOYS2 := [
	["kshift", "Sir Nightshift, With Mop", 16, ["a8b0b8", "c83a34"], "\"Halt. The floor is wet.\"", "\"I gave my word. Until six.\"", "The mop's got real bristles. The knight doesn't have a real face. They put the money where it matters."],
	["shushf", "Laser Librarian (Real Shush)", 20, ["4a7a6a", "f0e0c0"], "\"Shh.\" The whole shelf goes quiet. Even the horse.", "\"I said,\" she says. \"SHH.\"", "You press her back, and she shushes you. I've stopped pressing her back. She still DOES it."],
	["footf", "Bigfoot, In Focus", 24, ["7a5638", "d8483a"], "\"Is it all right if I sit down? I've come a long way.\"", "\"I was behind the tree. I've been behind the tree since you were born.\"", "It's the only clear one there is. I've got to go and make some calls."],
	["yetif", "The Yeti (Waxed)", 18, ["f0d8d0", "3a6aa8"], "\"I do cruises.\"", "\"You should really think about MOISTURIZING.\"", "He's got no fur. He comes with a tiny towel. He seems HAPPIER than me."],
	["snailf", "The Fastest Snail Alive", 12, ["c8a070", "d8483a"], "\"I'm on my way!\" He's on his way.", "He's halfway across. Nobody has the heart.", "It says \"WITH REAL MOVEMENT\". I've been watching since noon. It's NOT a lie."],
	["saltf", "The Salt", 10, ["f4f4f0", "9aa0a6"], "The Salt says nothing. The Salt's got time.", "Somebody's knocked The Salt over. That's seven years. Or is that mirrors?", "It's a salt shaker. It's got \"VILLAIN\" written on the bottom. It's got real salt IN it."],
	["dragonf", "Dragon, Badly Parked", 28, ["3a8a5a", "e8a03a"], "\"I'll only be FIVE MINUTES.\"", "\"Is this YOUR bay? I didn't see a sign.\"", "It takes up two spaces on the shelf. That's character."],
	["mothr", "A Very Well Read Moth", 14, ["a89a8a", "5a4a5a"], "\"I've read this one. You all die.\"", "\"It's better in the original dust.\"", "She's got a library card. It's in HER name. It's more than I've got."],
	["warlord", "The Warlord (Overdue)", 22, ["8a2a34", "2a2a30"], "\"I have crushed nine cities, and I'd like to renew this, please.\"", "\"I had it on Tuesday. It was under the war.\"", "He comes with one penny. There were meant to be more pennies."],
]
const WHERE := ["The court of the Moon King.", "A bus stop. It's raining. There's no bus.", "The deck of a sinking ship. The band's playing.", "Dinner. Everybody's here. Nobody's talking to grandma.", "A bank. Eleven in the morning. Somebody's got a mask on.", "The end of the world. It's a Tuesday.", "A tiny desert. It's a sandwich crust. Use your imagination.", "An operating theater. The patient's a muffin.", "The final of the county bake-off.", "A lighthouse. The light's gone out. There's a knock.", "Space. It's black felt. It's still space.", "A wedding. Somebody's about to object."]
const TWIST := ["%s was the twin ALL ALONG.", "And then %s takes off the mask. Underneath, there's a smaller mask.", "%s falls off the shelf. That wasn't in the script. It STAYS in.", "Everybody dies, except %s, who has to do the paperwork.", "%s wins. There's a parade. The parade's a sock.", "It was all a dream. It was %s's dream. We were only ever IN it.", "And %s says the title of the play. That's how you know it's good.", "%s looks at the audience. There's only me. That's enough."]
const FACTS := [
	"The first comic with a superhero in it cost ten cents. I've got ten cents. I was BORN too late.",
	"A comic's stapled twice. Once for the pages. Once for luck.",
	"You turn the page with the flat of the finger. If I see a THUMB, I'm calling somebody.",
	"It isn't a doll. A doll's got hair you can brush. This has got articulation.",
	"\"Mint\" means nobody's ever loved it. I think about that. I think about that a lot.",
	["longbox", "This truck used to sell ice cream. That's why the comics are so well preserved."],
	["longbox", "There's a right way to flip through a longbox. From the top. Like a man looking for a file."],
	["@Odette", "White gloves leave more behind than clean hands. I read that. I read it with clean hands."],
	["@Odette", "Technically, it's a \"graphic novel\" if it's got a spine. So I'm not one either."],
	["@Odette", "You've filed Law Duck under L. He's a duck. He's a duck first."],
]


static func box() -> Dictionary: return Extras.box("comics")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func ready() -> bool: return G.did("files") and G.hero == "Norb" and G.special == "" and Pace.open("comics")
static func own(id: String) -> bool: return sub("own").has(id)
static func books() -> int: return sub("own").keys().filter(func(id: String) -> bool: return id.left(-1) in ORDER).size()
static func toys() -> int: return TOYS.filter(func(q: Array) -> bool: return sub("figs").has(q[0])).size()
static func books2() -> int: return sub("own").size() - books()
static func toys2() -> int: return sub("figs").size() - toys()
static func whole(k: String) -> bool: return range(1, 7).all(func(i: int) -> bool: return own(k + str(i)))


## Number one costs the most, there's one in every series that's hard to find, and the rest are cheap.
static func price(id: String) -> int:
	for q: Array in TOYS + TOYS2: if q[0] == id: return q[2]
	return [9, 4, 3, 7, 4, 5][int(id.right(1)) - 1]


static func title(id: String) -> String:
	for q: Array in TOYS + TOYS2: if q[0] == id: return q[1]
	return "%s No. %s" % [SERIES[id.left(-1)][0], id.right(1)]


static func toy(id: String) -> Array:
	for q: Array in TOYS + TOYS2: if q[0] == id: return q
	return []


static func medal(id: String) -> bool:
	match id:
		"cx_all": return books() >= ORDER.size() * 6
		"cx_figs": return toys() >= TOYS.size()
	return id == "cx_play" and int(box().get("scenes", 0)) >= 10


static func left() -> Array:
	return [["Comics", books(), ORDER.size() * 6, "The rack in the truck changes every few minutes.", "There's a truck on Maple Street with a longbox in it."], ["Figures from the truck", toys(), TOYS.size(), "They're behind the glass, in the truck. Odd jobs pay for them.", "There's a truck on Maple Street. Look behind the glass."]]


## Six comics and three figures. Mostly ones he hasn't got, so nobody has to wait for the last one. The shop's rack is its
## own, with its name in front of everything: "s_rack". It's got the shop's own first, and then some of the truck's.
static func rack(k_ := "") -> Array:
	if box().get(k_ + "rack", []).is_empty() or G.seconds >= float(box().get(k_ + "until", 0.0)):
		var l: Array = []
		var old: Array = []
		for k: String in (MORE if k_ != "" else ORDER):
			for i in 6: (old if own(k + str(i + 1)) else l).append(k + str(i + 1))
		l.shuffle()
		old.shuffle()
		if k_ != "":
			var some: Array = []
			for k: String in ORDER: for i in 6: if not own(k + str(i + 1)): some.append(k + str(i + 1))
			some.shuffle()
			l += some
		# the next one along in something he's already reading comes first
		var next: Array = l.filter(func(id: String) -> bool: return int(id.right(1)) > 1 and own(id.left(-1) + str(int(id.right(1)) - 1)))
		var out: Array = next.slice(0, 2)
		for id: String in l + old: if out.size() < 6 and id not in out: out.append(id)
		var figs: Array = (TOYS2 if k_ != "" else TOYS).map(func(q: Array) -> String: return q[0])
		figs.shuffle()
		figs.sort_custom(func(a: String, b: String) -> bool: return int(sub("figs").has(a)) < int(sub("figs").has(b)))
		box()[k_ + "rack"] = out + figs.slice(0, 3)
		box()[k_ + "until"] = G.seconds + NEW_EVERY
		box()[k_ + "least"] = range(9).map(func(_i: int) -> float: return randf_range(0.55, 0.95))
		box()[k_ + "calm"] = 3
	return box()[k_ + "rack"]


# ================================================================ where it is

static func people(p: Place) -> void:
	if p.key == "pudding" and ready() and not p.things.has("cx_truck"):
		p.put("cx_truck", 54.4, 31.0, -90, {}, {"id": "cx_truck", "name": "The Longbox", "reach": 2.4})
		p._mark_paths()
	if p.key == "longbox" and not p.things.has("@Odette"): p.person("Odette", 11.2, 2.7, 0)
	if p.key == "basement" and p.things.has("lr_case") and int(box().get("cased", -1)) != toys(): # somebody new's moved in
		box()["cased"] = toys()
		var a: Array = Lair.sub("at").case
		Lair._put(p, "case", a[0], a[1], a[2])
	if p.key == "basement" and sub("own").size() > 0 and p.things.has("comics"): p.things.comics.look = ""


static func place(which: String, p: Place) -> void:
	if which != "longbox": return
	p.size_up("longbox", 15, 8, Color("0a0a0c"), 0)
	p.sky = false
	p.tint = Color("a8a8b8")
	p.glow = 0.7
	p.tune = "audit"
	p.house("cx", 1, 1, 12, 5, {"roof": "none", "c": "2a3444", "p": 0})
	p.room("cx", "The Longbox", 1, 1, 12, 5, Color("8a6a4a"), 1, Color("a8b0b8"), 10)
	p.put("cx_glass", 2.9, 1.5, 0, {}, Places.u("cx_glass", "Behind the glass", "", {"reach": 1.7}))
	p.put("cx_rack", 6.0, 1.45, 0, {}, Places.u("cx_rack", "The rack", "", {"reach": 1.7}))
	p.put("cx_rack", 8.4, 1.45, 0, {"n": 1}, Places.u("cx_rack2", "The other rack", "", {"reach": 1.7}))
	p.put("bar", 11.2, 3.8, 0, {"w": 2.6, "c": "3a4a5a", "till": 1, "p": 1})
	for i in 3: p.put("cx_long", 4.4 + i * 1.6, 4.9, 180, {"n": i}, Places.u("cx_long%d" % i, "A longbox", ["\"DAMAGED.\" By what? By eyes?", "They're in order. There's an order UNDER the order. He's done it by how much they'd miss each other.", "\"A TO B.\" That's the whole box. There's a lot of B."][i]))
	p.put("cx_sign", 9.9, 1.06, 0, {}, Places.u("cx_sign", "A sign", "\"LOOK WITH YOUR EYES.\" I was GOING to.", {"free": true}))
	p.put("stool", 9.6, 3.4, 0)
	p.put("cx_exit", 1.1, 3.5, 90, {}, Places.u("cx_out", "Out of the truck", "", {"free": true, "reach": 1.6}))
	p.put("bulb", 4.0, 3.0, 0, {}, {"free": true})
	p.put("bulb", 9.0, 3.0, 0, {}, {"free": true})
	p.spots = {"in": Vector3(2.2, 0, 3.5)}


static func verb(id: String) -> String:
	return {"cx_truck": "Get in the truck", "cx_out": "Get out of the truck", "cx_rack": "Look through the rack", "cx_rack2": "Look through the rack", "cx_glass": "Look at the figures", "comics": "Read a comic" if sub("own").size() > 0 else "", "lr_case": "The figures"}.get(id, "")


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "cx_beanie": return false
	for i in 4: m.at(Vector3(0, y - 0.02, 0), Vector3(0, i * 90, 0)).soft(Vector3(0.075, 0.06, 0.075), Vector3(0.17, 0.14, 0.17), 0.06, [Color("d8383a"), Color("e8c848"), Color("3a7ab8"), Color("4aa85a")][i])
	m.at().cyl(Vector3(0, y + 0.1, 0), 0.012, 0.012, 0.09, Color("9aa0a6")).at(Vector3(0, y + 0.19, 0), Vector3(0, 30, 0)).box(Vector3.ZERO, Vector3(0.3, 0.012, 0.05), Color("e8782a")).at()
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"cx_truck":
			Sound.play("door")
			await g.go("longbox", "in", 90.0)
			g.ui.fade(0.0, 0.4)
			if not box().has("met"):
				box()["met"] = true
				await g.talk([["Odette", "Gloves are on the hook."], ["Norb", "I've got my own."], ["Odette", "I worked in a museum for twenty two years. Nobody ever ran in. Nobody ever said \"FINALLY\"."], ["Odette", "So I bought a truck."], ["Norb", "How much is Detective Ham?"], ["Odette", "Three dollars. He was worth three dollars in 1988. It's been a hard life for both of you."]])
		"cx_out":
			Sound.play("door")
			await g.go("pudding", Vector3(54.0, 0, 36.9), 0.0)
			g.ui.fade(0.0, 0.4)
		"@Odette": await _hello(s)
		"cx_rack", "cx_rack2": await _shop(s, 0)
		"cx_glass": await _shop(s, 6)
		"comics":
			if sub("own").is_empty(): return false
			await _read(s)
		"lr_case": await _case(s)
		_: return false
	return true


static func _hello(s: Story) -> void:
	var g := s.g
	var l: Array = [
		[["Odette", "The rack changes every few minutes. I get bored of the covers looking at me."], ["Norb", "Do YOU read them?"], ["Odette", "I hold them. It's a different thing."]],
		[["Odette", "You can offer me less. People do."], ["Norb", "And you'd TAKE less?"], ["Odette", "Three times, I'll listen. Then I'm deaf until the rack changes."]],
		[["Odette", "A man tried to fold one yesterday. I stood up."], ["Norb", "...Which one?"], ["Odette", "Moon Mom."], ["Norb", "I understand him. I don't FORGIVE him."]],
		[["Odette", "In the museum we had a spoon. Four thousand years old. People walked straight past it, to the cafe."], ["Norb", "What did they want in the cafe?"], ["Odette", "Spoons."]],
		[["Norb", "Is there an issue seven? Of any of them?"], ["Odette", "Everything in this truck's got an ending."], ["Norb", "That's the most frightening thing anybody's ever SAID to me."]]]
	var n := int(box().get("chat", 0))
	box()["chat"] = n + 1
	await g.talk(l[n % l.size()])


static func _shop(s: Story, at: int, k_ := "") -> void:
	var g := s.g
	var bought: Array = [] # the page puts them in here, because it's gone by the time it's shut
	await g.play(Rack.new({"at": at, "bag": bought, "shop": k_}))
	if bought.is_empty(): return
	var last: String = bought[-1]
	for id: String in bought:
		if toy(id): continue
		var k := id.left(-1)
		if whole(k) and not sub("done").has(k):
			sub("done")[k] = true
			G.points += 1
			g.ui.toast("All six: %s" % SERIES[k][0], "%d of %d. +1 Good Boy Point" % [sub("done").size(), ORDER.size() + MORE.size()], Color("ffb070"))
	if toy(last): g.bark(toy(last)[6])
	else: g.bark(SERIES[last.left(-1)][7])
	if toys() > 0 and k_ == "" and not Lair.has("case") and not box().has("case"):
		box()["case"] = true
		await g.talk([["Odette", "Where will you keep it?"], ["Norb", "In a SAFE place. In my hand."], ["Odette", "You want a case. With a light in it. Your catalog has one."], ["Norb", "Everybody knows about the catalog?"]])
	if medal("cx_all") and "cx_beanie" not in G.owned: await s._new_hat("cx_beanie")
	G.save()


static func _read(s: Story) -> void:
	var g := s.g
	var at := 0
	while true:
		var out := {"id": "", "at": at}
		await g.play(Longbox.new({"at": at, "out": out}))
		var pick: String = out.id
		if pick == "": return
		at = out.at
		var first := int(sub("own")[pick]) == 0
		sub("own")[pick] = int(sub("own")[pick]) + 1
		Sound.play("paper")
		await g.play(Reader.new({"id": pick}))
		G.nerve = minf(1.0, G.nerve + 0.15)
		if first: Traits.learn("sit", 1.0)
		if first and pick.ends_with("6"): g.bark(Fresh.of(["I've closed it. I've opened it again. It ends the same.", "And that's IT? That's how it ends? ...It's perfect. I'm furious.", "I need to go and stand somewhere.", "He SAID he'd come back. It's right there in the bubble.", "I've got a theory about page nine. I've got nobody to tell. I'll tell everybody.", "To be continued. They've always got to do that. I've got a life to live, in between."]))
		if g.robot: return


## Every small person he's got, from the truck and off the ground: [name, how it starts, how it answers back]
static func cast() -> Array:
	var l: Array = []
	for q: Array in TOYS + TOYS2: if sub("figs").has(q[0]): l.append([q[1].get_slice(" (", 0).get_slice(", ", 0), q[4], q[5]])
	var old := {"timmy": ["\"Golly, Captain! My ARM!\"", "\"It's all right! I've got a SPARE!\""], "accountant": ["\"I've found a discrepancy.\"", "\"That's not deductible. NOTHING'S deductible.\""], "gloop": ["\"I'll gloop you! I'll gloop you ALL!\"", "\"I've been licked by a cow. Do you think I fear YOU?\""], "quasar": ["\"I've crossed nine galaxies to tell you I'm leaving.\"", "\"I loved you once. It was a Tuesday.\""], "horse": ["The horse comes in. Nobody knows who invited the horse.", "\"Neigh,\" says the horse. It's a no."], "landlord": ["\"The rent's gone up.\"", "\"The rent's gone up again. Just now. While you were talking.\""], "mother": ["\"Has everybody eaten?\"", "\"Don't you speak to him like that. I know your mother.\""], "lamp": ["The lamp's on. It's the only honest one here.", "The lamp flickers. They all know what it means."]}
	for q: Array in Mint.FIGS: if Mint.sub("figs").has(q[0]): l.append([q[1].get_slice(" (", 0)] + old[q[0]])
	return l


static func _case(s: Story) -> void:
	var g := s.g
	var all := cast()
	g.lock()
	var i := await g.ask(["Put on a play" if all.size() >= 3 else "Put on a play (needs three figures)", "Just look at them", "(Close the case)"])
	g.hush()
	g.loose()
	if i == 1:
		g.bark((TOYS + TOYS2).filter(func(q: Array) -> bool: return sub("figs").has(q[0])).pick_random()[6] if sub("figs").size() > 0 else "It's empty. It's lit up, and it's empty. It's the saddest room in the house.")
		return
	if i != 0: return
	if all.size() < 3:
		g.bark("I need three. Two's a chat. One's a man alone on a stage.")
		return
	var c: Array = []
	for k in 3: # he picks them, or leaves it to fate
		var rest: Array = all.filter(func(q: Array) -> bool: return q not in c)
		rest.shuffle()
		g.lock()
		await g.say("Norb", ["Who's the hero?", "And who comes in and RUINS it?", "And who's been behind the curtain the whole time?"][k])
		var some: Array = rest.slice(0, 4)
		var j := await g.ask(some.map(func(q: Array) -> String: return q[0]) + ["(Whoever my hand lands on)"])
		g.hush()
		g.loose()
		c.append(some[j] if j >= 0 and j < some.size() else rest.pick_random())
	var n := int(box().get("scenes", 0))
	box()["scenes"] = n + 1
	Sound.play("paper")
	var l: Array = [["Norb", "\"%s.\" A play. In one act. By me." % Fresh.of(["The %s Affair" % c[0][0].trim_prefix("The "), "%s, Alone" % c[1][0], "A Night With %s" % c[2][0]])], ["Norb", Fresh.of(WHERE)]]
	l.append(["Norb", "%s: %s" % [c[0][0], c[0][1]]])
	l.append(["Norb", "Enter %s: %s" % [c[1][0], c[1][1]]])
	l.append(["Norb", "%s: %s" % [c[0][0], c[0][2]]])
	l.append(["Norb", "And from behind the sock, %s: %s" % [c[2][0], c[2][1] if randf() < 0.5 else c[2][2]]])
	l.append(["Norb", Fresh.of(TWIST) % c.pick_random()[0]])
	if n % 3 == 2: l += [["Mom", "Who's down there with you, hon?"], ["Norb", "Nobody, Mother. It's a TABLE READ."], ["Mom", "Well, the horse was very good."]] if c.any(func(q: Array) -> bool: return "Horse" in q[0]) else [["Mom", "I liked the ending, sweetie!"], ["Norb", "It's a CLOSED REHEARSAL, Mother!"]]
	await g.talk(l)
	if n + 1 <= 5: Traits.learn("talk", 2.0)
	G.save()


static func robot(g: Game) -> void:
	var s := g.story
	var cost := 0
	for k: String in ORDER: for i in 6: cost += price(k + str(i + 1))
	var more: int = TOYS.reduce(func(n: int, q: Array) -> int: return n + q[2], 0)
	print("COMICS cost $", cost, " and the figures $", more)
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	if not g.place.things.has("cx_truck"): push_error("ROBOT FAILED no truck")
	else:
		var to: Vector3 = g.place.things.cx_truck.at
		var way := g.place.path(g.norb.position, to)
		if way.is_empty() or way[-1].distance_to(to) > 2.4: push_error("ROBOT FAILED can't walk to the truck")
	await s.use("cx_truck")
	for id: String in ["cx_rack", "cx_rack2", "cx_glass", "cx_out", "@Odette"]:
		var to: Vector3 = g.place.things[id].at
		var way := g.place.path(g.norb.position, to)
		if way.is_empty() or way[-1].distance_to(to) > 1.75: push_error("ROBOT FAILED can't reach %s in the truck" % id)
	for i in 6: await use(s, "@Odette")
	var goes := 0
	while (books() < ORDER.size() * 6 or toys() < TOYS.size()) and goes < 40:
		goes += 1
		Purse.earn(g, 200)
		await _shop(s, 0)
		box()["until"] = 0.0
	print("COMICS all bought after ", goes, " racks")
	if not medal("cx_all") or not medal("cx_figs") or "cx_beanie" not in G.owned: push_error("ROBOT FAILED %d comics, %d figures" % [books(), toys()])
	# talked down, by somebody who guesses in the middle
	var saved := 0.0
	for i in 200:
		box()["until"] = 0.0
		var m := Rack.new({"at": 0, "bag": []})
		m.begin()
		saved += 1.0 - float(m.talk_down()) / price(m.list[0])
		m.free()
	print("COMICS a careful haggler saves ", roundi(saved / 2.0), " in 100 on the first one")
	await use(s, "cx_out")
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	for k: String in ORDER + MORE:
		for i in 6:
			if (DRAWN[k][i] as String).split(" ").size() != 3: push_error("ROBOT FAILED %s %d hasn't got three pictures" % [k, i + 1])
	for id: String in sub("own"):
		var r := Reader.new({"id": id})
		r.begin()
		r.free()
	await use(s, "comics")
	s.right = 0
	for i in 10: await _case(s)
	s.right = -1
	if not medal("cx_play"): push_error("ROBOT FAILED no plays")


# ================================================================ drawing a cover, and a picture
## Somebody from one of the comics, standing with his feet at `at`.
static func hero(m: Variant, at: Vector2, k: float, id: String, arm := 0.0) -> void:
	var q: Array = SERIES[id]
	var body := Color(q[2])
	var trim := Color(q[3])
	var skin := Color("e0b090")
	var ink := Color("1c1a1e")
	var v := func(x: float, y: float) -> Vector2: return at + Vector2(x, y) * k
	match q[5]:
		"nobody":
			m.draw_line(v.call(-16, 0), v.call(-6, 0), Color(0, 0, 0, 0.35), 4 * k) # two dents in the grass
			m.draw_line(v.call(6, 0), v.call(16, 0), Color(0, 0, 0, 0.35), 4 * k)
			m.draw_line(v.call(26, -60), v.call(20, -52), trim, 2.5 * k)
			m.draw_line(v.call(30, -48), v.call(22, -46), trim, 2.5 * k)
			return
		"ham":
			var l := PackedVector2Array()
			for i in 20: l.append(v.call(cos(i * TAU / 20) * (30 - 6 * sin(i * TAU / 20)), -34 + sin(i * TAU / 20) * 28))
			m.draw_colored_polygon(l, body)
			m.draw_arc(v.call(0, -30), 18 * k, 0.4, PI - 0.4, 12, body.lightened(0.35), 5 * k)
			m.draw_circle(v.call(26, -14), 7 * k, Color("f4ecd8"))
			m.draw_rect(Rect2(v.call(-15, -78), Vector2(30, 17) * k), Color("4a4850"))
			m.draw_line(v.call(-28, -61), v.call(28, -61), Color("4a4850"), 5 * k)
			return
		"beast":
			for x: float in [-13.0, 13.0]:
				m.draw_line(v.call(x, -24), v.call(x, -4), body.darkened(0.15), 14 * k)
				m.draw_line(v.call(x - 6, -2), v.call(x + 12, -2), body.darkened(0.25), 7 * k)
			m.draw_line(v.call(-20, -58), v.call(-33, -20), body.darkened(0.12), 11 * k)
			m.draw_line(v.call(20, -58), v.call(33 + arm * 5, -20 - arm * 60), body.darkened(0.12), 11 * k)
			m.draw_circle(v.call(0, -40), 24 * k, body)
			m.draw_circle(v.call(0, -56), 21 * k, body)
			m.draw_circle(v.call(0, -76), 15 * k, body)
			m.draw_circle(v.call(0, -73), 10 * k, Color("c89a78"))
			for x: float in [-4.5, 4.5]: m.draw_circle(v.call(x, -76), 2.2 * k, ink)
			m.draw_line(v.call(-4, -68), v.call(4, -68), ink, 1.6 * k)
			m.draw_line(v.call(-15, -61), v.call(15, -61), trim, 7 * k)
			m.draw_line(v.call(9, -60), v.call(13, -40), trim, 7 * k)
			return
		"snail":
			m.draw_line(v.call(-32, -5), v.call(28, -5), body, 11 * k)
			m.draw_line(v.call(26, -6), v.call(34, -32), body, 11 * k)
			for x: float in [30.0, 40.0]:
				m.draw_line(v.call(x + 2, -34), v.call(x + 4, -48), body, 2.5 * k)
				m.draw_circle(v.call(x + 4, -49), 3.4 * k, ink)
			m.draw_circle(v.call(-3, -28), 23 * k, trim)
			for i in 3: m.draw_arc(v.call(-3 + i * 2, -27 + i), (19 - i * 6) * k, 0.4 * i, TAU - 0.6, 16, Color("f0d8a0"), 3 * k)
			m.draw_colored_polygon(PackedVector2Array([v.call(22, -26), v.call(-44 - arm * 8, -38), v.call(-46 - arm * 8, -20)]), Color(ink, 0.35))
			for i in 3: m.draw_line(v.call(-38 - i * 2, -8 - i * 11), v.call(-48 - i * 2, -8 - i * 11), Color(1, 1, 1, 0.6), 2 * k)
			return
		"ghost":
			var l := PackedVector2Array()
			for i in 11: l.append(v.call(-cos(i * PI / 10) * 28, -58 - sin(i * PI / 10) * 28))
			for i in 7: l.append(v.call(28 - i * 9.3, -8 if i % 2 == 0 else 2))
			m.draw_colored_polygon(l, body)
			for x: float in [-9.0, 9.0]: m.draw_circle(v.call(x, -58), 5.5 * k, ink)
			m.draw_circle(v.call(0, -42), 5 * k, ink)
			return
		"duck":
			m.draw_circle(v.call(0, -24), 23 * k, body)
			m.draw_colored_polygon(PackedVector2Array([v.call(-16, -30), v.call(-40, -42), v.call(-20, -14)]), body)
			m.draw_circle(v.call(12, -56), 15 * k, body)
			m.draw_colored_polygon(PackedVector2Array([v.call(24, -60), v.call(42, -54), v.call(24, -48)]), Color("e8902a"))
			m.draw_circle(v.call(16, -60), 3 * k, ink)
			for i in 4: m.draw_circle(v.call(-3 + (i % 2) * 5, -66 + i * 7), 6 * k, Color("f4f4f0"))
			m.draw_rect(Rect2(v.call(-8, -38), Vector2(18, 22) * k), trim)
			for x: float in [-6.0, 8.0]: m.draw_line(v.call(x, -3), v.call(x + 6, 0), Color("e8902a"), 4 * k)
			return
	for x: float in [-8.0, 8.0]:
		m.draw_line(v.call(x, -28), v.call(x * 1.3, 0), trim.darkened(0.25) if q[5] != "robot" else body.darkened(0.3), 9 * k)
	if id in ["vex", "beige"]: m.draw_colored_polygon(PackedVector2Array([v.call(-12, -58), v.call(12, -58), v.call(30, -8), v.call(-30, -10)]), trim.darkened(0.15))
	m.draw_rect(Rect2(v.call(-16, -60), Vector2(32, 34) * k), body)
	m.draw_line(v.call(-16, -54), v.call(-30, -34), body.darkened(0.12), 8 * k)
	m.draw_line(v.call(16, -54), v.call(30 + arm * 6, -34 - arm * 42), body.darkened(0.12), 8 * k)
	m.middle(v.call(0, -38), q[6], maxi(8, int(17 * k)), trim, Kit.title)
	if q[5] == "robot":
		m.draw_rect(Rect2(v.call(-14, -86), Vector2(28, 25) * k), body.lightened(0.1))
		for x: float in [-6.0, 6.0]: m.draw_circle(v.call(x, -74), 3.6 * k, Color("ff8a3a"))
		m.draw_rect(Rect2(v.call(-10, -68), Vector2(20, 4) * k), Color("f0ece0")) # the mustache
	else:
		m.draw_circle(v.call(0, -73), 14 * k, skin)
		for x: float in [-5.0, 5.0]: m.draw_circle(v.call(x, -74), 2.2 * k, ink)
	match q[4]:
		"helmet":
			m.draw_arc(v.call(0, -73), 15 * k, PI * 0.9, PI * 2.1, 14, trim, 6 * k)
			m.draw_line(v.call(0, -88), v.call(0, -99), trim, 5 * k)
		"mask": m.draw_rect(Rect2(v.call(-14, -79), Vector2(28, 9) * k), body.darkened(0.25))
		"curls":
			for i in 7: m.draw_circle(v.call(-cos(i * PI / 6) * 15, -77 - sin(i * PI / 6) * 12), 6.5 * k, Color("8a4a2a"))
			m.draw_arc(v.call(0, -74), 23 * k, 0, TAU, 22, Color(1, 1, 1, 0.55), 2.5 * k)
		"helm":
			m.draw_circle(v.call(0, -74), 16 * k, body.lightened(0.08))
			m.draw_rect(Rect2(v.call(-16, -74), Vector2(32, 15) * k), body.lightened(0.08))
			m.draw_line(v.call(-11, -75), v.call(11, -75), ink, 5 * k)
			m.draw_line(v.call(0, -75), v.call(0, -61), ink, 2 * k)
			m.draw_line(v.call(0, -89), v.call(-9, -101), trim, 8 * k)
		"bun":
			m.draw_arc(v.call(0, -74), 13 * k, PI * 0.95, PI * 2.05, 14, Color("5a3a2a"), 7 * k)
			m.draw_circle(v.call(0, -93), 7 * k, Color("5a3a2a"))
			for x: float in [-6.0, 6.0]: m.draw_arc(v.call(x, -74), 5 * k, 0, TAU, 12, trim.darkened(0.5), 1.8 * k)
		"cap":
			m.draw_rect(Rect2(v.call(-13, -93), Vector2(26, 9) * k), Color("7a6a4a"))
			m.draw_line(v.call(4, -85), v.call(24, -85), Color("7a6a4a"), 4 * k)


static func cover(m: Mini, r: Rect2, id: String, shut := false) -> void:
	var k := id.left(-1)
	var n := int(id.right(1))
	var q: Array = SERIES[k]
	var u := r.size.x / 150.0
	m.draw_rect(Rect2(r.position + Vector2(3, 4) * u, r.size), Color(0, 0, 0, 0.4))
	if shut:
		m.draw_rect(r, Color("1b1e20"))
		m.middle(r.get_center() + Vector2(0, 8), str(n), maxi(12, int(44 * u)), Color("3a3f42"), Kit.bold)
		return
	var back := Color.from_hsv(fposmod(Color(q[1]).h + (n - 1) * 0.055, 1.0), Color(q[1]).s, clampf(Color(q[1]).v + (n % 3) * 0.08, 0.0, 1.0))
	m.draw_rect(r, back)
	var c := r.position + Vector2(r.size.x / 2, r.size.y * 0.62)
	match n % 3:
		0: for i in 12: if i % 2: m.draw_colored_polygon(PackedVector2Array([c, _edge(r, c, i * TAU / 12), _edge(r, c, (i + 0.98) * TAU / 12)]), back.lightened(0.14))
		1:
			m.draw_circle(c - Vector2(0, 12) * u, 56 * u, back.lightened(0.16))
			m.draw_rect(Rect2(r.position + Vector2(0, r.size.y * 0.86), Vector2(r.size.x, r.size.y * 0.14)), back.darkened(0.3))
		2: for i in 5: m.draw_rect(Rect2(r.position + Vector2(8 + i * 29, 90 + (i * 37) % 50) * u, Vector2(20, 0) * u + Vector2(0, r.end.y - r.position.y - (90 + (i * 37) % 50) * u)), back.darkened(0.25))
	var big: float = [1.15, 0.95, 1.3, 0.8, 1.05, 1.2][n - 1]
	hero(m, r.position + Vector2([75, 92, 70, 52, 84, 75][n - 1] * u, r.size.y - 12 * u), u * big, k, 1.0 if n % 2 else 0.0)
	var words: String = q[0]
	var px := 26.0 if words.length() < 13 else (19.0 if words.length() < 19 else 14.0)
	var band := Color(q[3]) if k != "tales" else Color("8ad88a")
	m.draw_rect(Rect2(r.position, Vector2(r.size.x, 38 * u)), band)
	var lines := [words] if words.length() < 19 else [words.left(words.rfind(" ", words.length() / 2 + 2)), words.substr(words.rfind(" ", words.length() / 2 + 2) + 1)]
	for i in lines.size():
		var w := Kit.title.get_string_size(lines[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x
		var s := minf(px * u, 136.0 * u / w * 100.0)
		m.middle(Vector2(r.get_center().x, r.position.y + (28 if lines.size() == 1 else 16 + i * 17) * u), lines[i], maxi(5, int(s)), Color("1c1a1e") if band.get_luminance() > 0.25 else Color("f4ecd8"), Kit.title)
	m.draw_circle(r.position + Vector2(18, 54) * u, 12 * u, Color("f4ecd8"))
	m.middle(r.position + Vector2(18, 59) * u, str(n), maxi(6, int(16 * u)), Color("c83a34"), Kit.title)
	if u > 0.9:
		m.draw_rect(Rect2(r.position + Vector2(0, r.size.y - 22 * u), Vector2(r.size.x, 22 * u)), Color(0, 0, 0, 0.6))
		m.middle(Vector2(r.get_center().x, r.end.y - 7 * u), STORY[k][n - 1][0], mini(int(13 * u), int(136 * u / Kit.bold.get_string_size(STORY[k][n - 1][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 100).x * 100)), Color("f4ecd8"), Kit.bold)


## One picture from inside. `what` is from DRAWN: where it is, and then who's in it, from left to right.
static func panel(m: Mini, r: Rect2, back: Color, k: String, what: String, n: int) -> void:
	var o := r.position
	var ink := Color("1c1a1e")
	var c := r.get_center()
	match what[0]:
		"b": for j in 12: if j % 2: m.draw_colored_polygon(PackedVector2Array([c, _edge(r, c, j * TAU / 12), _edge(r, c, (j + 0.98) * TAU / 12)]), back.lightened(0.18))
		"n":
			m.draw_rect(r, Color("1a1a34").lerp(back, 0.18))
			for j in 26: m.draw_circle(o + Vector2((j * 71 + n * 13) % 256 + 4, (j * 47) % 150 + 6), 1.0 + j % 3 * 0.7, Color(1, 1, 1, 0.8))
			m.draw_rect(Rect2(o + Vector2(0, 196), Vector2(264, 40)), Color("8a8a98"))
			for j in 4: m.draw_line(o + Vector2(20 + j * 66, 212 + j % 2 * 10), o + Vector2(46 + j * 66, 212 + j % 2 * 10), Color("6a6a78"), 6)
		"r":
			m.draw_rect(Rect2(o + Vector2(0, 184), Vector2(264, 52)), back.darkened(0.32))
			m.draw_rect(Rect2(o + Vector2(166, 22), Vector2(70, 66)), back.lightened(0.35))
			m.draw_line(o + Vector2(201, 22), o + Vector2(201, 88), back.darkened(0.2), 4)
			m.draw_line(o + Vector2(166, 55), o + Vector2(236, 55), back.darkened(0.2), 4)
		"c":
			for j in 6: m.draw_rect(Rect2(o + Vector2(4 + j * 44, 70 + (j * 53) % 60), Vector2(36, 166 - (j * 53) % 60)), back.darkened(0.25))
			for j in 12: m.draw_rect(Rect2(o + Vector2(12 + (j % 6) * 44, 136 + (j / 6) * 24), Vector2(8, 10)), back.lightened(0.4))
			m.draw_circle(o + Vector2(222, 36), 20, back.lightened(0.45))
			m.draw_rect(Rect2(o + Vector2(0, 208), Vector2(264, 28)), back.darkened(0.45))
		"g":
			m.draw_rect(Rect2(o + Vector2(0, 176), Vector2(264, 60)), Color("5a8a4a"))
			m.draw_rect(Rect2(o + Vector2(218, 110), Vector2(12, 80)), Color("6a4a34"))
			m.draw_circle(o + Vector2(224, 92), 34, Color("4a7a3e"))
			for y: float in [146.0, 166.0]: m.draw_line(o + Vector2(36, y), o + Vector2(150, y), Color("7a5638"), 8)
			for x: float in [48.0, 138.0]: m.draw_line(o + Vector2(x, 146), o + Vector2(x, 194), ink, 5)
		"w":
			m.draw_circle(o + Vector2(190, 130), 38, Color("f8d088"))
			m.draw_rect(Rect2(o + Vector2(0, 130), Vector2(264, 106)), Color("3a6a8a"))
			for j in 5: m.draw_line(o + Vector2(14 + j * 50, 146 + j % 2 * 12), o + Vector2(44 + j * 50, 146 + j % 2 * 12), Color("a8d0e0"), 3)
			m.draw_rect(Rect2(o + Vector2(0, 186), Vector2(264, 50)), Color("d8c08a"))
	var who := what.substr(1)
	for j in who.length():
		var at := o + Vector2(264.0 * (j + 0.5) / who.length(), 224)
		var big := 1.65 if who.length() == 1 else (1.4 if who.length() == 2 else (1.1 if who.length() == 3 else 0.9))
		_thing(m, at, big, k, who[j], float((n + j) % 2), n)


static func _thing(m: Variant, at: Vector2, u: float, k: String, w: String, arm: float, n: int) -> void:
	var v := func(x: float, y: float) -> Vector2: return at + Vector2(x, y) * u
	var ink := Color("1c1a1e")
	match w:
		"h": hero(m, at, u, k, arm)
		"B": hero(m, at + Vector2(0, 6), 2.05, k, arm)
		"s":
			var q: Array = PALS[k]
			var c := Color(q[0])
			if q[2] in ["swan", "pigeon"]:
				var z := 1.0 if q[2] == "swan" else 0.5
				m.draw_circle(v.call(0, -24 * z), 21 * u * z, c)
				m.draw_colored_polygon(PackedVector2Array([v.call(16 * z, -34 * z), v.call(40 * z, -42 * z), v.call(18 * z, -14 * z)]), c.darkened(0.08))
				m.draw_line(v.call(-14 * z, -28 * z), v.call(-20 * z, (-74 if z == 1.0 else -46) * z), c, 9 * u)
				m.draw_circle(v.call(-22 * z, (-76 if z == 1.0 else -52) * z), 9 * u * maxf(z, 0.8), c)
				m.draw_line(v.call(-28 * z, (-75 if z == 1.0 else -51) * z), v.call(-42 * z, (-71 if z == 1.0 else -47) * z), Color("e8902a"), 5 * u)
				m.draw_circle(v.call(-24 * z, (-78 if z == 1.0 else -54) * z), 1.8 * u, ink)
				return
			for x: float in [-7.0, 7.0]: m.draw_line(v.call(x, -26), v.call(x, 0), c.darkened(0.45), 8 * u)
			m.draw_rect(Rect2(v.call(-14, -56), Vector2(28, 32) * u), c)
			for x: float in [-1.0, 1.0]:
				m.draw_line(v.call(x * 14, -52), v.call(x * 25, -32), c.darkened(0.12), 7 * u)
				if q[2] == "arms": m.draw_line(v.call(x * 14, -46), v.call(x * 30, -62), c.darkened(0.12), 7 * u)
			m.draw_circle(v.call(0, -68), 13 * u, Color(q[1]))
			for x: float in [-5.0, 5.0]: m.draw_circle(v.call(x, -69), 2 * u, ink)
			match q[2]:
				"glasses":
					for x: float in [-5.0, 5.0]: m.draw_arc(v.call(x, -69), 5 * u, 0, TAU, 12, ink, 1.6 * u)
					m.draw_line(v.call(0, -55), v.call(0, -38), Color("c83a4a"), 4 * u)
				"hair": m.draw_arc(v.call(0, -69), 13 * u, PI * 0.8, PI * 2.2, 12, Color("4a2a34"), 7 * u)
				"cap":
					m.draw_rect(Rect2(v.call(-13, -84), Vector2(26, 9) * u), Color("c8483a"))
					m.draw_line(v.call(-22, -76), v.call(0, -76), Color("c8483a"), 4 * u)
				"arms": for x: float in [-8.0, 8.0]: m.draw_line(v.call(x * 0.6, -79), v.call(x, -92), c, 3 * u)
		"H":
			var c := Color("a87850") if arm > 0.5 else Color("6a4a3a")
			m.draw_rect(Rect2(v.call(-30, -50), Vector2(52, 24) * u), c)
			for x: float in [-26.0, -14.0, 8.0, 18.0]: m.draw_line(v.call(x, -28), v.call(x, 0), c.darkened(0.15), 6 * u)
			m.draw_line(v.call(18, -44), v.call(32, -74), c, 13 * u)
			m.draw_line(v.call(30, -74), v.call(48, -66), c, 11 * u)
			m.draw_line(v.call(13, -52), v.call(25, -80), ink, 5 * u)
			m.draw_line(v.call(-30, -48), v.call(-40, -22), ink, 5 * u)
			m.draw_circle(v.call(34, -75), 2 * u, ink)
		"q":
			var c := Color("7a4a9a")
			m.draw_colored_polygon(PackedVector2Array([v.call(-24, 0), v.call(-9, -56), v.call(9, -56), v.call(24, 0)]), c)
			m.draw_circle(v.call(0, -66), 14 * u, Color("9ad88a"))
			for x: float in [-5.0, 0.0, 5.0]: m.draw_circle(v.call(x, -67 - (3 if x == 0.0 else 0)), 2.4 * u, ink)
			for x: float in [-9.0, 0.0, 9.0]: m.draw_line(v.call(x * 0.8, -78), v.call(x, -91), Color("e8c848"), 4 * u)
		"f":
			m.draw_rect(Rect2(v.call(-24, -100), Vector2(48, 100) * u), Color("e8ecf0"))
			m.draw_line(v.call(-24, -66), v.call(24, -66), Color("a8b0b8"), 3 * u)
			for y: float in [-84.0, -48.0]: m.draw_line(v.call(16, y - 6), v.call(16, y + 6), Color("7a8088"), 4 * u)
		"d":
			m.draw_rect(Rect2(v.call(-24, -102), Vector2(48, 102) * u), ink)
			m.draw_rect(Rect2(v.call(-20, -98), Vector2(40, 98) * u), Color("7a4a34"))
			m.draw_circle(v.call(13, -46), 3.5 * u, Color("e8c848"))
		"t":
			m.draw_line(v.call(-34, -32), v.call(34, -32), Color("7a5638"), 7 * u)
			for x: float in [-28.0, 28.0]: m.draw_line(v.call(x, -32), v.call(x, 0), Color("5a3e28"), 5 * u)
			m.draw_rect(Rect2(v.call(-14, -48), Vector2(28, 13) * u), Color("f8d0e0"))
			m.draw_line(v.call(0, -48), v.call(0, -62), Color("f4ecd8"), 4 * u)
			m.draw_circle(v.call(0, -67), 5 * u, Color("ffc04a"))
		"l":
			m.draw_circle(v.call(0, -76), 34 * u, Color(1, 0.9, 0.5, 0.22))
			m.draw_line(v.call(0, -4), v.call(0, -64), Color("4a4850"), 4 * u)
			m.draw_line(v.call(-13, -2), v.call(13, -2), Color("4a4850"), 5 * u)
			m.draw_colored_polygon(PackedVector2Array([v.call(-20, -62), v.call(-10, -90), v.call(10, -90), v.call(20, -62)]), Color("ffd880"))
		"p":
			m.draw_rect(Rect2(v.call(-20, -24), Vector2(40, 24) * u), Color("c83a34"))
			m.draw_line(v.call(-24, -32), v.call(24, -32), Color("c83a34").darkened(0.15), 9 * u)
			for x: float in [-22.0, 22.0]: m.draw_circle(v.call(x, -28), 7 * u, Color("c83a34").darkened(0.15))
			m.draw_circle(v.call(0, -11), 8 * u, Color("f4ecd8"))
		"x":
			m.draw_rect(Rect2(v.call(-26, -34), Vector2(52, 34) * u), Color("b88a5a"))
			m.draw_line(v.call(-32, -36), v.call(32, -36), Color("9a7044"), 5 * u)
			m.draw_circle(v.call(0, -17), 8 * u, Color("c83a34"))
		"D":
			var c := Color("4a9a5a")
			m.draw_colored_polygon(PackedVector2Array([v.call(-14, -50), v.call(-34, -92), v.call(8, -56)]), c.darkened(0.25))
			m.draw_circle(v.call(-6, -32), 25 * u, c)
			m.draw_circle(v.call(-2, -24), 16 * u, c.lightened(0.3))
			m.draw_line(v.call(-26, -20), v.call(-50, -6), c, 10 * u)
			for x: float in [-16.0, 8.0]: m.draw_line(v.call(x, -14), v.call(x, 0), c.darkened(0.15), 10 * u)
			m.draw_line(v.call(10, -46), v.call(20, -74), c, 13 * u)
			m.draw_line(v.call(18, -76), v.call(38, -70), c, 13 * u)
			m.draw_circle(v.call(22, -79), 2.4 * u, ink)
			m.draw_circle(v.call(52, -68), 8 * u, Color("ff8a3a"))
			m.draw_circle(v.call(49, -68), 5 * u, Color("ffd86a"))
		"o": for x: float in [-13.0, 13.0]: m.draw_arc(v.call(x, -58), 11 * u, 0, TAU, 20, Color("e8c848"), 4 * u)
		"e":
			m.draw_circle(v.call(0, -112), 24 * u, Color("4a8ac8"))
			for q: Vector2 in [Vector2(-8, -118), Vector2(7, -108), Vector2(-3, -102)]: m.draw_circle(v.call(q.x, q.y), 7 * u, Color("6ab06a"))
		"k":
			for i in 3: m.draw_rect(Rect2(v.call(-22 + i * 13, -26 + i % 2 * 5), Vector2(17, 21) * u), [Color("e8c890"), Color("d8b070"), Color("f0d8a8")][i])
		"i":
			m.draw_colored_polygon(PackedVector2Array([v.call(-13, -20), v.call(-13, -74), v.call(0, -104), v.call(13, -74), v.call(13, -20)]), Color("d8dce0"))
			for x: float in [-1.0, 1.0]: m.draw_colored_polygon(PackedVector2Array([v.call(x * 13, -42), v.call(x * 28, -12), v.call(x * 13, -20)]), Color("c83a34"))
			m.draw_circle(v.call(0, -68), 7 * u, Color("4a8ac8"))
			m.draw_colored_polygon(PackedVector2Array([v.call(-9, -20), v.call(0, 4), v.call(9, -20)]), Color("ffb040"))
		"v":
			m.draw_circle(v.call(0, -40), 15 * u, Color("3a7ab0"))
			m.draw_rect(Rect2(v.call(-6, -66), Vector2(12, 16) * u), Color("3a7ab0"))
			m.draw_line(v.call(-13, -41), v.call(13, -41), Color("f4ecd8"), 4 * u)


## Where a line from the middle would leave the page.
static func _edge(r: Rect2, c: Vector2, a: float) -> Vector2:
	var d := Vector2.from_angle(a)
	var t := 9999.0
	if d.x > 0.001: t = minf(t, (r.end.x - c.x) / d.x)
	if d.x < -0.001: t = minf(t, (r.position.x - c.x) / d.x)
	if d.y > 0.001: t = minf(t, (r.end.y - c.y) / d.y)
	if d.y < -0.001: t = minf(t, (r.position.y - c.y) / d.y)
	return c + d * t


## A figure, flat, for the glass.
## The same, standing there for real.
static func toy_solid(c: CanvasItem, at: Vector2, k: float, id: String, clip := Rect2()) -> void:
	Solid.stand(c, "toy " + id, at, k, func(s: Solid) -> void: toy_flat(s, Vector2.ZERO, 1.0, ComicBooks.toy(id)), {"size": Vector2(130, 110), "clip": clip})


static func toy_flat(m: Variant, at: Vector2, k: float, q: Array) -> void:
	var c := Color(q[3][0])
	var d := Color(q[3][1])
	m.draw_rect(Rect2(at - Vector2(24, 0) * k, Vector2(48, 7) * k), Color("26262c"))
	match q[0]:
		"hamfig": hero(m, at, k * 0.8, "ham")
		"quack": hero(m, at, k * 0.85, "duck", 0.0)
		"gary": return
		"footf": hero(m, at, k * 0.85, "foot")
		"snailf": hero(m, at, k * 0.8, "snail")
		"kshift": hero(m, at, k * 0.85, "night")
		"shushf": hero(m, at, k * 0.85, "shush")
		"dragonf": _thing(m, at, k * 0.8, "no", "D", 0.0, 0)
		"saltf":
			m.draw_colored_polygon(PackedVector2Array([at + Vector2(-13, 0) * k, at + Vector2(-9, -44) * k, at + Vector2(9, -44) * k, at + Vector2(13, 0) * k]), c)
			m.draw_circle(at + Vector2(0, -44) * k, 9 * k, d)
			for x: float in [-4.0, 0.0, 4.0]: m.draw_circle(at + Vector2(x, -48) * k, 1.2 * k, Color("1c1a1e"))
		"mystery":
			m.draw_colored_polygon(PackedVector2Array([at + Vector2(-26, 0) * k, at + Vector2(-16, -52) * k, at + Vector2(0, -64) * k, at + Vector2(18, -50) * k, at + Vector2(26, 0) * k]), d)
			for x: float in [-10.0, 4.0]: m.draw_line(at + Vector2(x, -44) * k, at + Vector2(x - 6, 0) * k, d.darkened(0.2), 3 * k)
		"gold", "pigf", "goosef":
			m.draw_circle(at + Vector2(-4, -26) * k, 17 * k, c)
			m.draw_circle(at + Vector2(12, -26) * k, 14 * k, c)
			for x: float in [-14.0, -4.0, 8.0, 18.0]: if q[0] != "goosef" or absf(x) < 9.0: m.draw_line(at + Vector2(x, -14) * k, at + Vector2(x, 0) * k, d if q[0] != "gold" else c, 5 * k)
			if q[0] == "pigf": m.draw_circle(at + Vector2(28, -32) * k, 11 * k, c.lightened(0.1))
			else: m.draw_line(at + Vector2(18, -32) * k, at + Vector2(26, -60) * k, c, 9 * k)
			m.draw_line(at + Vector2(26, -60) * k, at + Vector2(40, -58) * k, d if q[0] == "goosef" else c, 7 * k) if q[0] != "pigf" else m.draw_circle(at + Vector2(38, -31) * k, 5 * k, d)
		_:
			for x: float in [-7.0, 7.0]: m.draw_line(at + Vector2(x, -24) * k, at + Vector2(x, 0) * k, d, 8 * k)
			m.draw_rect(Rect2(at + Vector2(-15, -54) * k, Vector2(30, 32) * k), c)
			for x: float in [-1.0, 1.0]: m.draw_line(at + Vector2(x * 15, -50) * k, at + Vector2(x * 24, -30) * k, c.darkened(0.12), 7 * k)
			if q[0] == "terry": for x: float in [-1.0, 1.0]: m.draw_line(at + Vector2(x * 15, -42) * k, at + Vector2(x * 28, -54) * k, c.darkened(0.12), 6 * k)
			m.draw_circle(at + Vector2(0, -66) * k, 12 * k, Color("e0b090") if q[0] not in ["terry", "gran", "queen", "mothf", "knightf"] else c.lightened(0.15))
			for x: float in [-4.0, 4.0]: m.draw_circle(at + Vector2(x, -66) * k, 2 * k, Color("1c1a1e"))
			m.draw_rect(Rect2(at + Vector2(-12, -80) * k, Vector2(24, 8) * k), d)


# ================================================================ in the shop
class Rack extends Mini:
	## Six comics on top, three figures below. Buy one, or say a smaller number.
	var list: Array = []
	var at_ := 0
	var offer := 0
	var glass: Scenery
	var said := "Look with your eyes."
	## What she says, and then what her sister in the shop says instead
	const LINES := {
		"hi": ["Look with your eyes.", "Roll up! Look with your HANDS! Look with your ELBOWS!"],
		"got": ["You have that one. I remember the way you held it.", "You've got that one, sweetheart! I'll sell it to you twice, I've no SHAME!"],
		"poor": ["That's more than you've got. I can hear it. It's mostly pennies.", "You don't have it! I can tell! I used to guess people's WEIGHT!"],
		"deaf": ["I've gone deaf. It's the full price, until the rack changes.", "The clown's gone HOME, sweetheart! Full price, till the rack changes!"],
		"near": ["Close. I felt something.", "Ooh! WARM! My ears are tingling!"],
		"far": ["No. But I've heard worse.", "Cold, but I like your NERVE!"],
		"no": ["Somebody typed that number in, and nobody stopped them.", "HA! Ladies and gentlemen, he's a COMEDIAN!"],
		"last": ["That's three. I'm deaf now.", "Three goes! That's the show! No more!"],
		"deal": ["Hm. All right. $%d. Don't tell the others.", "$%d! SOLD! To the man in the enormous coat!"]}

	func say(k: String) -> String: return LINES[k][int(o.get("shop", "") != "")]

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void:
		list = ComicBooks.rack(o.get("shop", ""))
		said = say("hi")
		choose(int(o.get("at", 0)))

	func got(i: int) -> bool: return ComicBooks.sub("figs").has(list[i]) if i >= 6 else ComicBooks.own(list[i])
	func full() -> int: return ComicBooks.price(list[at_])

	func choose(i: int) -> void:
		at_ = i
		offer = full()

	func auto() -> void:
		for i in list.size():
			choose(i)
			hand_over()
		end()

	func least() -> int: return ceili(full() * float((ComicBooks.box()[str(o.get("shop", "")) + "least"] as Array)[at_]))

	func hand_over() -> void:
		if got(at_):
			said = say("got")
			return
		if offer > Purse.cash():
			said = say("poor")
			if at_ >= 6: Purse.want(ComicBooks.title(list[at_]), full())
			Sound.play("bonk", -8.0)
			return
		if offer < full():
			var calm := int(ComicBooks.box().get(str(o.get("shop", "")) + "calm", 3))
			if calm <= 0:
				said = say("deaf")
				Sound.play("bonk", -8.0)
				return
			if offer < least():
				ComicBooks.box()[str(o.get("shop", "")) + "calm"] = calm - 1
				var off := least() - offer
				said = say("near") if off <= 1 else (say("far") if off <= 3 else say("no"))
				if calm == 1: said = say("last")
				Sound.play("bonk", -8.0)
				return
		Purse.spend(offer, ComicBooks.title(list[at_]))
		var id: String = list[at_]
		if at_ >= 6: ComicBooks.sub("figs")[id] = true
		else: ComicBooks.sub("own")[id] = 0
		o.bag.append(id)
		said = (["I'll put it in a bag. And a board. And another bag.", "Goodbye, little one.", "It'll be happier with you. Dustier."] if o.get("shop", "") == "" else ["Full price! I could KISS you! I won't!", "Somebody give this man a balloon! ...We don't HAVE balloons!", "In a bag! In a board! Out of a CANNON!"]).pick_random() if offer == full() else say("deal") % offer
		Sound.play("ding", -4.0)

	## Somebody who tries four fifths, then nine tenths, then gives in. What they'd pay.
	func talk_down() -> int:
		for f: float in [0.75, 0.88]: if ceili(full() * f) >= least(): return ceili(full() * f)
		return full()

	func spot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(22 + i * 92, 62), Vector2(84, 118)) if i < 6 else Rect2(area.position + Vector2(22 + (i - 6) * 184, 212), Vector2(176, 138))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseMotion or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			for i in 9:
				if spot(i).has_point(mouse_at(e)):
					if i != at_: choose(i)
					elif e is InputEventMouseButton: hand_over()
			return
		if e.is_action_pressed("g_right"): choose((at_ + 1) % 9)
		elif e.is_action_pressed("g_left"): choose((at_ + 8) % 9)
		elif e.is_action_pressed("g_down"): choose(6 + at_ / 2 if at_ < 6 else (at_ - 6) * 2)
		elif e.is_action_pressed("g_up"): choose((at_ - 6) * 2 if at_ >= 6 else 6 + at_ / 2)
		elif e.is_action_pressed("g_prev"): offer = maxi(1, offer - 1)
		elif e.is_action_pressed("g_next"): offer = mini(full(), offer + 1)
		elif e.is_action_pressed("g_use"): hand_over()
		elif e.is_action_pressed("g_back"): end()
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -12.0)

	func _draw() -> void:
		if list.is_empty(): return
		frame("THE LONGBOX" if o.get("shop", "") == "" else "THE LONGEST BOX", "%s: buy it. [%s] [%s]: offer less, or more. %s: that's all" % [Controls.key("use"), Controls.key("prev"), Controls.key("next"), Controls.key("back")])
		var a := area.position
		for i in 9:
			var r := spot(i)
			if i < 6: ComicBooks.cover(self, r, list[i])
			else:
				if glass == null:
					glass = Scenery.new(self, r.size, 112, {"tilt": 16.0, "dim": 1.1})
					glass.wall(Color("3a4c5c"), 15).ground(Color("7a5638"), 1)
					for x: float in [3.0, 173.0]: glass.m.box(glass.wall_at(x, 60, 0.2), Vector3(0.09, 2.2, 0.5), Color("5a3e28"), 1)
				glass.show(self, r.position)
				ComicBooks.toy_solid(self, r.position + Vector2(r.size.x / 2, r.size.y - 14), 1.3, list[i], r)
				draw_line(r.position + Vector2(12, 60), r.position + Vector2(50, 10), Color(1, 1, 1, 0.1), 9)
			if got(i):
				draw_rect(r, Color(0, 0, 0, 0.62))
				middle(r.get_center() + Vector2(0, 7), "GOT IT", 20, UI.GREEN, Kit.bold)
			middle(Vector2(r.get_center().x, r.end.y + 21), "" if got(i) else "$%d" % ComicBooks.price(list[i]), 19, UI.AMBER, Kit.bold)
			if i == at_: draw_rect(r.grow(4), UI.GREEN, false, 3)
		var p := a + Vector2(594, 62)
		draw_rect(Rect2(p, Vector2(264, 420)), Color("1c242c"))
		var id: String = list[at_]
		if at_ < 6: ComicBooks.cover(self, Rect2(p + Vector2(62, 14), Vector2(140, 196)), id)
		else: ComicBooks.toy_solid(self, p + Vector2(132, 200), 2.0, id, Rect2(p, Vector2(264, 420)))
		draw_multiline_string(Kit.bold, p + Vector2(14, 240), ComicBooks.title(id), HORIZONTAL_ALIGNMENT_CENTER, 236, 19, 2, UI.TEXT)
		middle(p + Vector2(132, 318), "$%d" % offer, 44, UI.AMBER if offer <= Purse.cash() else Color("ff8a7a"), Kit.title)
		middle(p + Vector2(132, 342), "the asking price" if offer == full() else "asking $%d" % full(), 17, UI.DIM)
		text(p + Vector2(14, 374), "She'll listen:", 17, UI.DIM)
		for i in 3: draw_circle(p + Vector2(122 + i * 24, 368), 7, UI.GREEN if i < int(ComicBooks.box().get(str(o.get("shop", "")) + "calm", 3)) else Color("3a4046"))
		text(p + Vector2(14, 404), "He's got $%d" % Purse.cash(), 21, Color("9ad07a"), Kit.bold)
		text(a + Vector2(24, 412), "Odette" if o.get("shop", "") == "" else "Odile", 19, Color("c8d8f0") if o.get("shop", "") == "" else Color("ffb0c8"), Kit.bold)
		draw_multiline_string(Kit.hand, a + Vector2(24, 440), said, HORIZONTAL_ALIGNMENT_LEFT, 550, 23, 2, UI.TEXT)


# ================================================================ at home
class Longbox extends Mini:
	## Everything he's got, a row for each. Pick one, and read it.
	var at_ := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void: at_ = o.at
	func id(i: int) -> String: return (ComicBooks.ORDER + ComicBooks.MORE)[i / 6] + str(i % 6 + 1)
	func shop() -> bool: return ComicBooks.books2() > 0 or ComicBooks.box().has("shop") # the ones from the shop are on a page of their own
	func many() -> int: return 48 if at_ < 48 else 24
	func first() -> int: return 48 if at_ >= 48 else 0
	func go_to(i: int) -> void: at_ = first() + posmod(i - first(), many())

	func other() -> void:
		if shop(): at_ = 0 if at_ >= 48 else 48

	func auto() -> void:
		o.out.id = ComicBooks.sub("own").keys()[0]
		end()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(22 + (i % 48 / 24) * 292 + (i % 6) * 47, 58 + (i / 6 % 4) * 106), Vector2(42, 59) * 1.0)

	func go() -> void:
		if not ComicBooks.own(id(at_)):
			Sound.play("bonk", -10.0)
			return
		o.out.merge({"id": id(at_), "at": at_}, true)
		end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if e is InputEventMouseMotion or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			for i in range(first(), first() + many()):
				if spot(i).has_point(mouse_at(e)):
					at_ = i
					if e is InputEventMouseButton: go()
			return
		if e.is_action_pressed("g_right"): at_ = at_ + 1 if at_ % 6 < 5 else (at_ + 19) % 48 if at_ < 48 else at_ - 5
		elif e.is_action_pressed("g_left"): at_ = at_ - 1 if at_ % 6 > 0 else (at_ + 29) % 48 if at_ < 48 else at_ + 5
		elif e.is_action_pressed("g_down"): go_to(at_ + 6)
		elif e.is_action_pressed("g_up"): go_to(at_ - 6)
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_prev"): other()
		elif e.is_action_pressed("g_use"): go()
		elif e.is_action_pressed("g_back"): end()
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -12.0)

	func _draw() -> void:
		frame("COMICS. DO NOT BREATHE: %d of 48" % ComicBooks.books() if at_ < 48 else "THE SHOP'S OWN: %d of 24" % ComicBooks.books2(), ("[%s] [%s]: the other box. " % [Controls.key("prev"), Controls.key("next")] if shop() else "") + "%s: which one? %s: read it. %s: close" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		for i in range(first(), first() + many()):
			var r := spot(i)
			var q := id(i)
			if i % 6 == 0: text(r.position + Vector2(0, 80), (ComicBooks.SERIES[q.left(-1)][0] as String).capitalize(), 14, UI.AMBER if ComicBooks.whole(q.left(-1)) else UI.DIM)
			ComicBooks.cover(self, r, q, not ComicBooks.own(q))
			if ComicBooks.own(q) and int(ComicBooks.sub("own")[q]) == 0: draw_circle(r.position + Vector2(39, 3), 6, Color("ff5a4a"))
			if i == at_: draw_rect(r.grow(3), UI.GREEN, false, 3)
		var p := area.position + Vector2(612, 62)
		var q := id(at_)
		ComicBooks.cover(self, Rect2(p, Vector2(244, 342)), q, not ComicBooks.own(q))
		middle(p + Vector2(122, 376), "" if ComicBooks.own(q) else "Odette might have it." if at_ < 48 else "The shop might have it.", 19, UI.DIM)
		if ComicBooks.own(q) and int(ComicBooks.sub("own")[q]) == 0: middle(p + Vector2(122, 376), "Not read yet", 19, Color("ff8a7a"))


class Reader extends Mini:
	## Three pictures, one after the other.
	var shown := 1

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		if pressed(e):
			get_viewport().set_input_as_handled()
			if shown < 3:
				shown += 1
				Sound.play("paper", -6.0)
			else: end()
		elif e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end()

	func _draw() -> void:
		var id: String = o.id
		var k := id.left(-1)
		var n := int(id.right(1))
		var q: Array = ComicBooks.SERIES[k]
		frame("%s No. %d: %s" % [q[0], n, ComicBooks.STORY[k][n - 1][0]], "%s: %s" % [Controls.key("use"), "go on" if shown < 3 else "close it, gently"])
		var a := area.position + Vector2(22, 58)
		draw_rect(Rect2(a, Vector2(836, 426)), Color("efe8d4"))
		for i in 3:
			var r := Rect2(a + Vector2(14 + i * 272, 14), Vector2(264, 398))
			if i >= shown:
				draw_rect(r, Color("e2dac2"))
				continue
			var pic := Rect2(r.position, Vector2(264, 236))
			var h := Color(q[1])
			var back := Color.from_hsv(fposmod(h.h + (n * 3 + i) * 0.09, 1.0), clampf(h.s, 0.25, 0.6), clampf(h.v + 0.15 + 0.1 * ((n + i) % 3), 0.35, 0.85))
			draw_rect(pic, back)
			ComicBooks.panel(self, pic, back, k, (ComicBooks.DRAWN[k][n - 1] as String).get_slice(" ", i), n + i)
			draw_rect(pic, Color("1c1a1e"), false, 4)
			draw_multiline_string(Kit.hand, r.position + Vector2(6, 270), ComicBooks.STORY[k][n - 1][i + 1], HORIZONTAL_ALIGNMENT_LEFT, 254, 21 if ComicBooks.STORY[k][n - 1][i + 1].length() < 100 else 18, 7, Color("2a2420"))


# ================================================================ what it's made of
static func small(m: Kit.Mesher, at: Vector3, id: String, k := 1.0) -> void:
	var q := toy(id)
	var c := Color(q[3][0])
	var d := Color(q[3][1])
	var v := func(x: float, y: float, z: float) -> Vector3: return at + Vector3(x, y, z) * k
	m.cyl(at, 0.09 * k, 0.09 * k, 0.02 * k, Color("26262c"), 0, 0, 10)
	match id:
		"gary": return
		"hamfig": m.ball(v.call(0, 0.12, 0), Vector3(0.1, 0.1, 0.08) * k, c).cyl(v.call(0, 0.2, 0), 0.09 * k, 0.09 * k, 0.012 * k, d).cyl(v.call(0, 0.21, 0), 0.05 * k, 0.05 * k, 0.05 * k, d)
		"mystery": m.cyl(v.call(0, 0.02, 0), 0.1 * k, 0.05 * k, 0.34 * k, d).ball(v.call(0, 0.36, 0), Vector3(0.055, 0.05, 0.055) * k, d)
		"saltf": m.cyl(v.call(0, 0.02, 0), 0.07 * k, 0.05 * k, 0.24 * k, c, 0, 0, 10).ball(v.call(0, 0.27, 0), Vector3(0.05, 0.04, 0.05) * k, d)
		"snailf": m.box(v.call(0.01, 0.05, 0), Vector3(0.26, 0.05, 0.07) * k, c).ball(v.call(-0.02, 0.14, 0), Vector3(0.09, 0.1, 0.05) * k, d).bar(v.call(0.12, 0.05, 0), v.call(0.15, 0.17, 0), 0.02 * k, c)
		"dragonf": m.ball(v.call(-0.03, 0.15, 0), Vector3(0.12, 0.11, 0.09) * k, c).bar(v.call(0.05, 0.2, 0), v.call(0.11, 0.36, 0), 0.035 * k, c).box(v.call(0.15, 0.37, 0), Vector3(0.12, 0.06, 0.06) * k, c).box(v.call(-0.06, 0.32, 0), Vector3(0.14, 0.18, 0.02) * k, c.darkened(0.25)).ball(v.call(0.23, 0.36, 0), Vector3(0.03, 0.03, 0.03) * k, d, 0, 0.8)
		"footf": m.ball(v.call(0, 0.18, 0), Vector3(0.11, 0.14, 0.09) * k, c).ball(v.call(0, 0.36, 0), Vector3(0.07, 0.08, 0.07) * k, c).cyl(v.call(0, 0.27, 0), 0.085 * k, 0.085 * k, 0.04 * k, d).bar(v.call(-0.1, 0.26, 0), v.call(-0.16, 0.08, 0.03), 0.028 * k, c).bar(v.call(0.1, 0.26, 0), v.call(0.17, 0.38, 0.03), 0.028 * k, c)
		"gold", "pigf", "goosef", "quack":
			m.ball(v.call(0, 0.17, 0), Vector3(0.11, 0.07, 0.06) * k, c, 0, 0.3 if id == "gold" else 0.0)
			for x: float in [-0.06, 0.06]: m.box(v.call(x, 0.07, 0), Vector3(0.025, 0.12, 0.07) * k, c if id == "gold" else d)
			m.bar(v.call(0.08, 0.2, 0), v.call(0.12, 0.33, 0), 0.03 * k, c).ball(v.call(0.14, 0.34, 0), Vector3(0.055, 0.04, 0.035) * k, c)
			if id != "gold": m.box(v.call(0.2, 0.33, 0), Vector3(0.05, 0.02, 0.03) * k, Color("e8902a") if id != "pigf" else d)
		_:
			for x: float in [-0.035, 0.035]: m.box(v.call(x, 0.09, 0), Vector3(0.05, 0.15, 0.05) * k, d)
			m.box(v.call(0, 0.23, 0), Vector3(0.14, 0.15, 0.08) * k, c).ball(v.call(0, 0.36, 0), Vector3(0.05, 0.055, 0.05) * k, Color("e0b090") if id not in ["terry", "gran", "queen", "mothf", "knightf"] else c.lightened(0.15))
			for x: float in [-1.0, 1.0]: m.bar(v.call(x * 0.08, 0.29, 0), v.call(x * 0.12, 0.18, 0.05), 0.02 * k, c)
			m.box(v.call(0, 0.41, -0.005), Vector3(0.11, 0.04, 0.11) * k, d)


## Books on a slope, faces out.
static func _faces(m: Kit.Mesher, at: Vector3, n: int) -> void:
	for i in 4:
		var q: Array = SERIES[ORDER[(n * 4 + i) % 8]]
		m.at(at + Vector3(-0.66 + i * 0.44, 0, 0), Vector3(-16, 0, 0)).box(Vector3.ZERO, Vector3(0.36, 0.5, 0.02), Color(q[1])).box(Vector3(0, 0.19, 0.012), Vector3(0.36, 0.11, 0.006), Color(q[3])).ball(Vector3(0, 0.0, 0.012), Vector3(0.07, 0.07, 0.01), Color("e0b090") if q[5] == "man" else Color(q[2]).lightened(0.1)).box(Vector3(0, -0.14, 0.012), Vector3(0.15, 0.16, 0.008), Color(q[2])).at()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var dark := Color("26262c")
	var navy := Color("2a3a5a")
	var wood := Color("7a5638")
	match kind:
		"cx_truck": # it faces the houses, and the cab's at the left
			m.size = v.call(5.4, 2.7, 2.0)
			m.soft(v.call(0.7, 1.55, 0), v.call(3.9, 2.1, 2.0), 0.08, navy).box(v.call(0.7, 0.5, 0), v.call(3.8, 0.12, 1.8), dark)
			m.soft(v.call(-1.9, 1.15, 0), v.call(1.35, 1.35, 1.86), 0.14, Color("c8d0d8")).box(v.call(-2.0, 1.45, 0), v.call(1.2, 0.5, 1.9), Color("8ab8d0")).box(v.call(-2.4, 0.75, 0), v.call(0.7, 0.5, 1.8), Color("c8d0d8")).box(v.call(-2.0, 1.75, 0), v.call(1.26, 0.12, 1.88), Color("c8d0d8"))
			for x: float in [-1.8, 1.7]:
				for z: float in [-0.92, 0.92]: m.at(v.call(x, 0.38, z - 0.1), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.38, 0.38, 0.2, dark, 0, 0, 14).cyl(v.call(0, -0.01, 0), 0.16, 0.16, 0.22, Color("b8bec4"), 0, 0, 10).at()
			for z: float in [-1.0, 1.0]: # both sides say so
				m.box(v.call(0.7, 2.25, z), v.call(3.4, 0.5, 0.03), Color("f0ece0")).say(v.call(0.7, 2.23, z * 1.02), v.call(0, 0 if z > 0 else 180, 0), "THE LONGBOX", 0.42, Color("c83a34"), "title")
				m.say(v.call(0.9 * z, 0.95, z * 1.01), v.call(0, 0 if z > 0 else 180, 0), "COMICS. FIGURES. SILENCE", 0.17, Color("c8d8f0"))
			m.box(v.call(1.9, 1.35, -1.01), v.call(0.8, 1.6, 0.03), Color("4a5a7a")).box(v.call(1.9, 0.4, -1.2), v.call(0.8, 0.08, 0.4), Color("8a8f94")).light(v.call(1.9, 1.7, -1.5), Color("ffd8a0"), 0.8, 2.8)
			for i in 4: m.box(v.call(-0.75 + i * 0.44, 1.5, -1.015), v.call(0.36, 0.5, 0.02), Color(SERIES[ORDER[i]][1])).box(v.call(-0.75 + i * 0.44, 1.69, -1.028), v.call(0.36, 0.11, 0.01), Color(SERIES[ORDER[i]][3])).box(v.call(-0.75 + i * 0.44, 1.44, -1.028), v.call(0.14, 0.3, 0.01), Color(SERIES[ORDER[i]][2]))
			for i in 4: m.box(v.call(-0.75 + i * 0.44, 1.5, 1.015), v.call(0.36, 0.5, 0.02), Color(SERIES[ORDER[i + 4]][1])).box(v.call(-0.75 + i * 0.44, 1.69, 1.028), v.call(0.36, 0.11, 0.01), Color(SERIES[ORDER[i + 4]][3])).box(v.call(-0.75 + i * 0.44, 1.44, 1.028), v.call(0.14, 0.3, 0.01), Color(SERIES[ORDER[i + 4]][2]))
			m.cyl(v.call(1.2, 2.6, 0), 0.22, 0.02, 0.5, Color("e8c890")).ball(v.call(1.2, 3.2, 0), v.call(0.24, 0.24, 0.24), Color("f0a8b8")) # it used to sell ice cream
		"cx_rack":
			m.size = v.call(2.0, 1.9, 0.6)
			m.box(v.call(0, 0.95, -0.24), v.call(1.96, 1.86, 0.06), wood, 1).box(v.call(0, 0.1, 0), v.call(1.96, 0.18, 0.54), wood, 1)
			for i in 3:
				m.box(v.call(0, 0.36 + i * 0.54, 0.02 - i * 0.06), v.call(1.9, 0.04, 0.2), wood.lightened(0.12), 1)
				_faces(m, v.call(0, 0.62 + i * 0.54, 0.0 - i * 0.06), i + int(o.get("n", 0)) * 2)
		"cx_glass":
			m.size = v.call(2.2, 1.9, 0.6)
			m.box(v.call(0, 0.25, 0), v.call(2.2, 0.5, 0.56), navy).box(v.call(0, 1.86, 0), v.call(2.2, 0.08, 0.56), navy).box(v.call(0, 1.18, -0.26), v.call(2.2, 1.3, 0.03), Color("c8d4dc"), 0, 0.15)
			for i in 2: m.box(v.call(0, 0.52 + i * 0.66, 0), v.call(2.16, 0.03, 0.5), Color("d8e8f0"))
			for i in 12: small(m, v.call(-0.9 + (i % 6) * 0.36, 0.54 + (i / 6) * 0.66, 0.04), TOYS[i][0], 1.1)
			for x: float in [-1.08, 1.08]: m.box(v.call(x, 1.18, 0.26), v.call(0.04, 1.3, 0.04), Color("9aa0a6"))
			m.light(v.call(0, 1.5, 0.5), Color("e8f4ff"), 0.9, 2.6)
		"cx_long":
			m.size = v.call(1.2, 0.8, 0.5)
			m.box(v.call(0, 0.24, 0), v.call(1.2, 0.46, 0.5), wood, 1).box(v.call(0, 0.6, 0), v.call(1.1, 0.28, 0.42), Color("f0ece0"))
			for i in 11: m.box(v.call(-0.48 + i * 0.096, 0.73, 0), v.call(0.02, 0.14, 0.36), Color(SERIES[ORDER[(i + int(o.get("n", 0))) % 8]][1 + i % 3]))
			m.say(v.call(0, 0.6, 0.215), Vector3.ZERO, ["DAMAGED", "IN ORDER", "A TO B"][int(o.get("n", 0))], 0.12, dark)
		"cx_sign":
			m.size = v.call(0.8, 0, 0.06)
			m.box(v.call(0, 1.7, 0.03), v.call(0.8, 0.5, 0.03), Color("f0ece0")).say(v.call(0, 1.7, 0.05), Vector3.ZERO, "LOOK WITH\nYOUR EYES", 0.13, Color("c83a34"))
		"cx_exit":
			m.size = v.call(1.0, 0, 0.1)
			m.box(v.call(0, 1.0, 0.03), v.call(1.0, 2.0, 0.05), Color("4a5a7a")).box(v.call(0, 1.4, 0.06), v.call(0.6, 0.6, 0.01), Color("a8d8f0"), 0, 0.6).box(v.call(0.36, 0.95, 0.08), v.call(0.05, 0.2, 0.04), Color("d8dce0"))
			m.light(v.call(0, 1.4, 0.6), Color("d8f0ff"), 0.7, 2.4)
		_: return false
	return true

class_name Plus
extends RefCounted
## SPOILERS. Again, From The Top: the whole story a second time, by a man who remembers some of it. He keeps his hats, what he's
## good at and what he's collected. Some of the cases have a different answer now, so what he remembers can be wrong.
## `mix` is asked for every case (Cases.find). What's in MIXED replaces what's in cases.gd; anything else has its answers dealt again.

const MEDALS := {
	"np_twice": ["Again", "I've done all this. Nobody believes me. That's how I KNOW I've done it.", "Start again, once it's all over."],
	"np_hunch": ["Total Recall", "Ten cases closed from MEMORY. I didn't even take my slippers off.", "The second time around, close ten cases without looking at a clue."],
	"np_mixed": ["It's Different Now", "I had ten of them RIGHT, and they went and changed.", "Close ten cases that aren't how he remembers them."]}

## What comes along that isn't in the story: whole boxes of extras/ that don't lean on it.
const BOXES := ["mint", "blade", "debate", "realm", "errands", "forum", "letters", "shop", "lair", "snacks", "stand"]
## But not what's timed by the old game's clock.
const LEFT := {"lair": ["cleaned", "post"], "snacks": ["on", "until", "rest"], "forum": ["tired", "tired_at"], "shop": ["can"]}

## A case that isn't how he remembers it. `clue` is which stop says something else, and what. `post` is the front page.
const MIXED := {
	"pie": {"clue": [2, [["Norb", "A salad. Dale. That's a SALAD."], ["Sheriff Buckley", "Since June, son. Doctor's orders."], ["Norb", "Then who dropped THIS by the fridge? It's pink. It's a hair curler."], ["Sheriff Buckley", "I couldn't say, Norbert. I really couldn't say."]]],
		"q": ["The Sheriff. AGAIN.", "My own MOTHER", "The pie. It's leaving by ITSELF."], "right": 1, "wrong": ["He's on salads, hon. He cried at a crouton.", "", "If it could leave, sugar, it'd have gone by now."],
		"after": [["Wanda", "She comes in at five in the morning. Before you've gone to bed."], ["Norb", "She told me that was CHOIR."], ["Wanda", "She has one slice, and she writes things down. Then she leaves three dollars and a note. \"More nutmeg.\""], ["Norb", "She's SPYING on you."], ["Wanda", "She's right about the nutmeg, hon."]],
		"truth": "Mom's been reviewing the pie. Four stars. It was the nutmeg.", "post": ["LOCAL PIE GETS FOUR STARS", "\"More nutmeg,\" says woman in curlers", "An unnamed critic has reviewed the cherry pie at the Greasy Comet. Wanda has had it framed. The critic has been back, and says the frame wants dusting."]},
	"tenders": {"clue": [2, [["Norb", "One bag. ONE. With a padlock on it."], ["Norb", "There's a chart taped to the lid. It's got days on it. It's got a little drawing of a man in a hat, and he's WAVING."]]],
		"q": ["You're building something. AGAIN.", "The dinosaurs came back for them", "You're hiding them from ME"], "right": 2, "wrong": ["I'm not building a thing, sugar. Not till October.", "They'd have taken the sauce.", ""],
		"after": [["Wanda", "You had eleven baskets on Saturday. Your doctor rang me."], ["Norb", "Why would he ring YOU?"], ["Wanda", "It's on your form, hon. Next of kin: \"the diner\"."], ["Norb", "So you bought every tender in TOWN."], ["Wanda", "You can have two a day. If you finish your peas, you get a sticker."], ["Norb", "...What KIND of sticker?"]],
		"truth": "Wanda bought every tender in town, to keep me off them. I'm on a chart. I've got three stickers.", "end": "The rest are in her freezer. \"HOLD FOR TUESDAY.\" It's a LOT of tenders for a Tuesday.",
		"post": ["MAN PLACED ON CHART", "Two a day, \"and he's to finish his peas\"", "The tender shortage was deliberate, a diner has admitted. It was for one man's own good. He has asked the Post to print that the peas are touching."]},
	"fedora": {"clue": [2, [["Norb", "Here's the order form. \"QUANTITY.\" And somebody's typed \"3-4\"."], ["Norb", "Three to four. Three TO four. And then the machine's printed... oh, no."]]],
		"q": ["You want to steal my identity. STILL.", "Everybody in town's getting one. I REMEMBER.", "You pressed the wrong BUTTON"], "right": 2, "wrong": ["I've got one, man. It's got a gym membership.", "They are NOW.", ""],
		"after": [["Kiran", "I wanted three hats. Maybe four. I put \"3-4\"."], ["Norb", "And the computer doesn't do MAYBE."], ["Kiran", "Thirty four hats, man. No returns. So I gave one to the statue."], ["Norb", "And one to a GNOME?"], ["Kiran", "I had a LOT of hats."]],
		"truth": "Kiran wanted three hats, or four. The computer sent thirty four. The computer's got no doubts about ANYTHING. I respect it.", "end": "He could've sold the rest. He's kept them in a box. \"THEY'LL COME IN USEFUL. N.P.\"",
		"post": ["HYPHEN BLAMED FOR HATS", "\"It's a very small line,\" says shopkeeper", "Circuit Barn has thirty one more fedoras than it meant to. The computer that sent them stands by its work. It has since suggested a second statue."]},
	"pump": {"clue": [1, [["Norb", "Pump four. I KNEW it was here. I dreamed about this hose."], ["Norb", "I'll take a deep breath, and my voice'll go up, and... no. It's wet. It's COLD. It's gone up my nose."], [null, "fizz"], ["Norb", "Why does it taste of WINNING?"]]],
		"q": ["Helium. Like LAST time.", "Mountain Fizz. On TAP.", "Secret gas, for secret cars"], "right": 1, "wrong": ["What last time?", "", "Secret cars don't tip."],
		"after": [["Dot", "It's the overflow. The soda machine's got a pressure problem."], ["Norb", "People put this in their CARS, Dot."], ["Dot", "One fella does. He gets six more miles to the gallon. He burps at stop signs."], ["Norb", "How much is it?"], ["Dot", "Same as gas."], ["Norb", "...Fill up my HAT."]],
		"truth": "Pump Four's Mountain Fizz. Eighty nine octane. So am I, now.", "end": "There's a second hose on it. It goes to the bingo hall. \"PUNCH BOWL. N.P.\"",
		"post": ["CARS \"HAPPIER\"", "Gulp 'n' Go denies there's a Pump Four", "Several drivers report a sweeter smell and better hills. Asked if she was selling soda as gasoline, an employee said she was selling gasoline as soda, and that it was none of our business."]},
	"mayor": {"clue": [2, [["Norb", "1996. \"MAYOR DOBBS STEPS OUT FOR LUNCH.\" Yes, yes. I've READ this one."], ["Norb", "Hold on. There's more. 2004. \"MAYOR GREETS SELF AT PARADE.\""], ["Norb", "They were in the same PICTURE."]]],
		"q": ["He's made of cardboard", "He's a lizard, side on", "There are TWO of him"], "right": 2, "wrong": ["Well, yes, son. Everybody knows THAT. What's the case?", "We'd have seen the tail when we rolled him up.", ""],
		"after": [["Sheriff Buckley", "...One of them's at the cleaner's. We swap them over, for elections."], ["Norb", "Which one did I VOTE for?"], ["Sheriff Buckley", "The left one."], ["Norb", "And who ran against him?"], ["Sheriff Buckley", "The right one. It was close. We did a recount. We laid one on top of the other."]],
		"truth": "There are two mayors. They can't be seen together, because there's only one stand.", "end": "Somebody's drawn a party hat on the spare. In pencil. \"TRY FOR SIZE. N.P. DAY.\"",
		"post": ["MAYOR WINS, LOSES", "Concedes to himself in \"moving\" silence", "The mayor has beaten his only rival by four votes. The two men stood back to back for the photograph. From the side, neither was visible."]},
	"book": {"clue": [1, [["Norb", "A page, under the lid. \"WHEN THEY START TO SUSPECT: Say 'swamp gas'.\""], ["Norb", "And it's the borrower's card. There's one name at the bottom. I know that handwriting. It's very GOOD handwriting."]]],
		"q": ["Everybody. AGAIN.", "The pigeon", "...Me. It's under my BED."], "right": 2, "wrong": ["They've all finished with it, Mr. Plunkett.", "He prefers large print.", ""],
		"after": [["Ms. Quill", "You took it out in March. You said it was evidence."], ["Norb", "I never READ it."], ["Ms. Quill", "I'd rather counted on that."], ["Norb", "What's it ABOUT?"], ["Ms. Quill", "Shelving."], ["Norb", "There are BALLOONS on the cover, Ms. Quill."], ["Ms. Quill", "It's very good shelving."]],
		"truth": "I've had it the whole time. It's holding up the bed. I've put it back under the bed.", "post": ["OVERDUE BOOK FOUND", "\"It was structural,\" says borrower", "The library's most wanted book has been under a local man's bed for months. He has promised not to look inside it. The librarian thanked him twice, which isn't like her."]},
	"numbers": {"clue": [1, [["Norb", "The microphone. The antenna. The code book. It's all where I LEFT it."], ["Norb", "What's this? It's a little cage. With a little handle. And seventy five little BALLS in it."]]],
		"q": ["Eggs. Milk. I KNOW this one.", "Coordinates. For the SQUIRRELS.", "You're calling BINGO"], "right": 2, "wrong": ["I've had my eggs, dear. Try again.", "The squirrels know where everything is.", ""],
		"after": [["Mrs. Hendershot", "Well, the hall's shut. People had cards left over."], ["Norb", "Who's PLAYING?"], ["Mrs. Hendershot", "Anybody with a radio and a pen. Gus has a system. It's not a good system."], ["Norb", "And \"Eggs. Milk\"?"], ["Mrs. Hendershot", "That's the jackpot, Norbert."]],
		"truth": "It's secret bingo, at six in the morning. Eleven people play. First prize is eggs.", "end": "She never calls thirty four. She gets to it, and she looks at my house, and she draws again.",
		"post": ["MAN WINS EGGS", "\"I've got a system,\" says farmer with hens", "Gus Tillery has won a dozen eggs on the radio. He has several hundred eggs. He says that isn't the point, and he'd like the Post to print that he was very fast."]},
	"birds": {"clue": [1, [["Norb", "Tiny motors. Tiny cameras. All still here. You haven't sold ANY."], ["Kiran", "Haven't needed them, man. Not since May."], ["Norb", "What happened in MAY?"], ["Kiran", "He met somebody."]]],
		"q": ["That one's a drone. We've DONE this.", "That one's REAL. The drone QUIT.", "They're all drones. ESPECIALLY the goose."], "right": 1, "wrong": ["That's what I'd have said. In April.", "", "The goose is the realest thing I've ever met."],
		"after": [["Kiran", "Gerald just took off one day. South. So I put some bread on the wire, and this guy turned up."], ["Norb", "He's just a BIRD?"], ["Kiran", "He's better at it. He never needs charging, and he really LOOKS at you."], ["Norb", "So who's watching that poor man's front door?"], ["Kiran", "Still the bird. He likes the porch light."]],
		"truth": "The drone's gone. The new one's an ordinary pigeon. He got the job on merit.", "end": "There's a postcard, from the south. It's a picture of a wire. \"HAS N.P. COME OUT YET?\"",
		"post": ["PIGEON REPLACED BY PIGEON", "\"You can hardly tell,\" say residents", "The town's favorite pigeon has retired. His replacement has no experience, no references and no batteries. He started on Monday. He's been very good with the statue."]},
	"ducks": {"clue": [2, [["Norb", "Quacking. The hats. The deck. I KNEW it. I knew it before I got here."], ["Norb", "That's new, though. There's a time clock. There are forty little cards in it. They've all punched IN."]]],
		"q": ["The pond's soda. STILL.", "They're a CULT", "They work for YOU"], "right": 2, "wrong": ["It is. They like it now. That's not why.", "We looked into that. It's just the hats.", ""],
		"after": [["Dot", "Night shift. Somebody's got to keep the pigeons off my sign."], ["Norb", "What do you PAY them?"], ["Dot", "Bread. And dental."], ["Norb", "Ducks haven't got TEETH, Dot."], ["Dot", "It's a very cheap plan."]],
		"truth": "The ducks work nights at the Gulp 'n' Go. They've got dental. Nobody's told them.", "post": ["FORTY NEW JOBS COME TO TOWN", "Applicants \"kept it brief\"", "Unemployment in Pudding Falls has dropped to one, after the Gulp 'n' Go took on forty night staff. The one was asked for a comment. He said he's between things."]},
	"bingo": {"clue": [1, [["Norb", "\"STOLEN: ONE NUMBER THREE. ONE NUMBER FOUR.\" Then it's crossed out. It says \"BORROWED\"."], ["Norb", "There's a thumbprint on it. It's a GOLD thumbprint."], ["Sheriff Buckley", "Mustard."], ["Norb", "It SPARKLES, Dale."]]],
		"q": ["Somebody needed a big 34. I REMEMBER.", "They ran off together", "You're PAINTING them"], "right": 2, "wrong": ["I'd forgotten I told you that. ...I didn't tell you that.", "We'd have had a card.", ""],
		"after": [["Sheriff Buckley", "...Two coats. They were looking tired."], ["Norb", "Who paints a three GOLD?"], ["Sheriff Buckley", "A man with a brush and an evening, son."], ["Norb", "You've got it on your EAR."], ["Sheriff Buckley", "It was windy."]],
		"truth": "The Sheriff's painting the three and the four. Gold. Two coats. He won't say what for. I've never seen him so HAPPY.", "end": "There's a lot of glitter in the cruiser. He says it's for the siren.",
		"post": ["NUMBERS \"SAFE AND WELL\"", "Sheriff found covered in evidence", "The missing three and four have been located, and will be back when they're dry. The Sheriff would like whoever has his good brush to come forward. No questions will be asked."]},
	"falls": {"clue": [2, [["Norb", "The hose. HELLO, hose. I remember you being colder."], ["Norb", "There's a box on it now. It's got a dial. It's set to \"COZY\"."]]],
		"q": ["It's a hose. I KNOW about the hose.", "You've had it HEATED", "It's a very tall puddle"], "right": 1, "wrong": ["Everybody knows about the hose, Norbert. You put it in the paper.", "", "That's the river you're thinking of."],
		"after": [["Dot", "Pip says folks kept falling in. So I thought, let's make it nice for them."], ["Norb", "It's got LAVENDER in it."], ["Dot", "Just a capful."], ["Norb", "It's a BATH, Dot. You've built a public BATH."], ["Dot", "Our reviews have gone right up. Don't use the soap. The soap's for the geese."]],
		"truth": "The falls are a bath now. I fell in. It was a very GOOD fall.", "post": ["VISITORS TO FALLS STAY FOR HOURS", "\"I've gone all wrinkly,\" says tourist", "Pudding Falls has been named the most relaxing four feet of water in the state. Visitors are asked to bring a towel, and to stop bringing candles."]},
	"hole9": {"clue": [2, [["Norb", "Same box. Same ribbon. But there's a receipt in it, from the flea market."], ["Norb", "\"FORTY GOLF BALLS, USED. SOLD TO: CARL.\" And another. And another. They go back to 1984."]]],
		"q": ["The men in beige. They've got a BOX.", "You keep buying the same ones BACK", "The moon"], "right": 1, "wrong": ["They returned those. Nice fellas. They'd polished them.", "", "That's a different hole."],
		"after": [["Carl", "There's a guy at the flea market. He does me a price on used balls."], ["Norb", "Carl. Where does he GET them?"], ["Carl", "He never says. He's always got wet sleeves."], ["Norb", "He gets them out of hole NINE, Carl."], ["Carl", "..."], ["Carl", "I let him park here for free."]],
		"truth": "Carl's been buying the same forty balls since 1984. He says they've gone up. They HAVE.", "post": ["GOLF BALLS \"LOOK FAMILIAR\"", "Owner has now paid for them 2,000 times", "Carl, of Carl's Mini Golf, has named one of them. \"That's Susan,\" he told the Post. \"She's got a nick.\" Susan is believed to have cost him four thousand dollars."]},
	"drivein": {"clue": [1, [["Norb", "\"N.P., THE EARLY YEARS.\" I remember this. I remember the CRUMBS."], ["Norb", "But somebody's been at it with scissors. And there's a list. \"LOSE THE SANDBOX. SLOW MIDDLE. MORE HAT.\""]]],
		"q": ["You lent them to Kiran. AGAIN.", "You're EDITING me", "It's a PREQUEL"], "right": 1, "wrong": ["He's got his own copy, hon. He asked for one.", "", "There's nothing before it, honey. I'd have noticed."],
		"after": [["Mom", "Nine reels is a lot, sweetie. People have work in the morning."], ["Norb", "What did you CUT, Mother?"], ["Mom", "Six to eleven."], ["Norb", "Six to eleven WHAT? Minutes?"], ["Mom", "...Years, hon. You can feel it drag. It picks up again when you find the hat."]],
		"truth": "Mom's cut my childhood down to ninety minutes. She says it's tighter now. She's kept the bath.", "post": ["DRIVE-IN FILM \"MUCH SHORTER\"", "Star \"wasn't consulted\"", "The picture showing nightly on Route 9 has lost five years from its middle. Critics say the lead is less wooden without them. He says that WAS wood. It was a tree. He was a tree."]},
	"truthcon": {"clue": [2, [["Norb", "Second place. The dummy. I remember you. You've still got better posture."], ["Norb", "There's an entry form in its pocket. \"NAME: N. PLUNKETT. THE REAL ONE.\" I didn't fill this IN."]]],
		"q": ["They're practicing. For the THING.", "Somebody entered ME", "The dummy's a COP"], "right": 1, "wrong": ["What thing, sir? Who's been talking?", "", "He'd have shown us a badge, sir. We did ask."],
		"after": [["Desmond", "Your mother sent it in, sir. With a photograph."], ["Norb", "How did I DO?"], ["Desmond", "Fourth."], ["Norb", "I AM me!"], ["Desmond", "Yes, sir. The judges found it a little broad."]],
		"truth": "I was entered in a contest to look like me. I came fourth. I've asked for a recount. Of my FACE.", "post": ["PLUNKETT FOURTH AT PLUNKETT CONTEST", "\"He overdid the sigh\"", "A local man has failed to place in a contest to look like him. First prize went to a farmer. The runner-up, a mannequin, was praised for saying less."]},
	"tenderwar": {"clue": [2, [["Norb", "Pepper. Paprika. Lemon. It's the same recipe. I KNOW it's the same recipe."], ["Norb", "But hers has got his crunch on it. And his has got her crumbs. And her apron says \"HANK\"."]]],
		"q": ["You're MARRIED. I've got the BANNER.", "You've swapped STANDS", "It's the sauce. The sauce is in CHARGE."], "right": 1, "wrong": ["Everybody knows that, hon. Keep your voice down.", "", "It has its days."],
		"after": [["Tammy", "It was our anniversary. I wanted to see what he does all day."], ["Hank", "She does my yelling now. She's better at it."], ["Norb", "So I've been booing the WRONG SIDE?"], ["Tammy", "You booed beautiful, sugar."], ["Norb", "I've got to repaint the whole BANNER."]],
		"truth": "Tammy's being Hank, and Hank's being Tammy. It's the most romantic thing I've ever eaten.", "post": ["TENDER WAR: SIDES SWAPPED", "Nobody noticed for nine weeks", "Shoppers at the food court have been cheering for the wrong chicken since the spring. Hank says he now understands his wife much better. He says her feet HURT."]},
	"squeeze": {"clue": [2, [["Norb", "Half a record, and the other half. I remember that."], ["Norb", "And a box for a tape. \"ME, BEING THE RECORD. NINETY MINUTES. DO NOT TAPE OVER.\""]]],
		"q": ["It's LIVE. It's YOU. It's STILL you.", "It's a tape of you, being the RECORD", "It's coming out of the WALLS"], "right": 1, "wrong": ["Not since my elbows went, son.", "", "That's just the damp."],
		"after": [["Lonesome Lou", "Doctor said I had to rest my elbows. So I taped a night of it."], ["Norb", "So it IS a recording."], ["Lonesome Lou", "It's a recording of a man pretending to be a recording."], ["Norb", "What do YOU do all night, then?"], ["Lonesome Lou", "I sit next to it. With the squeezebox on my knee. In case it stops."]],
		"truth": "It's a tape now. Lou sits up with it every night anyway, in case the lady on Maple ever has to hear the quiet.", "post": ["ACCORDION RECORD \"SOUNDS RESTED\"", "Listeners praise its elbows", "WPUD's only record is sounding better than it has in years. Asked for its secret, the station said \"ice\", and then said \"what record\", and then played it again."]},
	"highscore": {"clue": [2, [["Norb", "Mother. 1989. The jacket. The rhinestones. I've made my PEACE with this."], ["Norb", "Who's that next to her? She's got the same jacket on. She's holding a BROOM."]]],
		"q": ["You're the greatest player who ever lived", "It's Mrs. HENDERSHOT now. She's using your NAME.", "The machine's just SCARED of you"], "right": 1, "wrong": ["That was the eighties, sweetie. I've got a knee now.", "", "It ought to be, hon. But it isn't that."],
		"after": [["Mom", "I taught her, hon. We used to share a quarter."], ["Norb", "TEN MILLION, Mother."], ["Mom", "She does it with her elbow. I've told her. It's murder on the elbow."], ["Norb", "She said she was at the DOCTOR'S."], ["Mom", "She was. He's got one in the waiting room."]],
		"truth": "Mrs. Hendershot's M.O.M. now. She won it off Mom, fair and square, at Thanksgiving. Nobody TOLD me.", "post": ["ARCADE CHAMPION, 74, \"JUST WARMING UP\"", "Opponent, 9, asks for a rematch", "The name at the top of every machine has changed hands, though not letters. The new champion plays with her elbow, and a thermos. She'd like the music turned down."]}}

## Somebody he's done all this with before. Once each, every time around.
const AGAIN := {
	"Mom": [["Norb", "Mother. Have we had this conversation?"], ["Mom", "Every day since you were four, hon."], ["Norb", "No. THIS one. I say \"every day\", and then you say... meatloaf."], ["Mom", "I was going to say it's meatloaf."], ["Norb", "I'm a PROPHET."]],
	"Wanda": [["Norb", "You're about to ask if I want coffee."], ["Wanda", "You want coffee, hon?"], ["Norb", "How do I KNOW these things?"], ["Wanda", "It's a diner."]],
	"Sheriff Buckley": [["Norb", "Dale. I've lived this day before. All of it. There were ALIENS."], ["Sheriff Buckley", "Gas."], ["Norb", "You said that LAST time!"], ["Sheriff Buckley", "Then I'm consistent. That's all folks want in a sheriff."]],
	"Mrs. Hendershot": [["Norb", "Check your notebook, Ida. Have I been here before?"], ["Mrs. Hendershot", "4:12 PM. \"Norbert asks if he's been here before.\" That's now, dear."], ["Norb", "And the one ABOVE it?"], ["Mrs. Hendershot", "\"4:12 PM. Norbert will ask if he's been here before.\" I like to get ahead."]],
	"Kiran": [["Norb", "Do you ever feel like you've done all this already?"], ["Kiran", "I work retail, man."], ["Norb", "But you're in a LOOP."], ["Kiran", "I get a discount in it."]],
	"Ms. Quill": [["Norb", "Have you got a book on doing everything twice?"], ["Ms. Quill", "Yes. You've had it out before."], ["Norb", "...When?"], ["Ms. Quill", "Twice."]],
	"Dot": [["Norb", "I've already bought this can. In my MIND."], ["Dot", "Then you've already paid for it."], ["Norb", "...Yes."], ["Dot", "In your mind."], ["Norb", "I'll get my wallet."]],
	"Brad": [["Norb", "Brad. Have we ever been on the same SIDE?"], ["Brad", "Bro. I had a dream like that."], ["Norb", "Was I in a cape?"], ["Brad", "You're ALWAYS in a cape, bro."]],
	"Gus": [["Norb", "Your cows. Are they stacked YET?"], ["Gus", "Not till Tuesday."], ["Norb", "How do you know they'll be stacked on TUESDAY?"], ["Gus", "How do you?"]],
	"Regular Steve": [["Norb", "Steve. I KNOW about you."], ["Regular Steve", "I AM A REGULAR MAN. I HAVE A LAMP."], ["Norb", "I know. It's all right. We've done this bit."], ["Regular Steve", "WAS I CONVINCING?"], ["Norb", "...You were GREAT, Steve."]],
	"Tammy": [["Norb", "I remember this chicken."], ["Tammy", "Everybody does, hon. That's the paprika."]],
	"Lonesome Lou": [["Norb", "Lou, have you ever played the same day twice?"], ["Lonesome Lou", "Son, I've played the same RECORD since 1983."]],
	"Carl": [["Norb", "I'm going to miss the windmill. By four inches. To the left."], ["Carl", "You haven't picked up a club."], ["Norb", "I don't NEED to."]],
	"Desmond": [["Norb", "We've met, haven't we?"], ["Desmond", "You'd know, sir. You've got a very complete website."]]}

## What's stayed with him, from the way chapter nine came out last time.
const LAST := {
	"truth": "I've got a feeling I told somebody something. EVERYBODY. And they all said \"nice hat\".",
	"hoax": "I've got a feeling I told a lie once. ONE. My mustache has never recovered.",
	"camera": "I keep wanting to open a box. I don't know what BOX. I looked in the fridge. It wasn't that box.",
	"dark": "I keep looking at the plugs. I want to pull one OUT. A big one."}
## The first time he's somewhere, this time around.
const BACK_AT := {"pudding": "Eleven steps to the mailbox. I didn't count. I just KNEW.", "farm": "There's going to be a cow on another cow. Any minute. I'm not going to act surprised.", "ship": "Ah. The corridor. I'll want the second door. I'll take the FIRST one, so they don't suspect.", "home": "Last time I cried here. I've brought a napkin.", "mall": "I know where Santa is. I know what he WANTS. I've got batteries.",
	"east": "Route 9. The fork's still looking at me.", "hill": "I can hear the accordion. I've had it in my head for a YEAR.", "lake": "It's bug o'clock. It was bug o'clock LAST time.", "fair": "The corn dog's on the left. The regret's on the right.", "under": "It's 3:33. It's going to stay 3:33. Don't wait up for it.", "zib": "This room smells like MY room. I said that last time, too.", "con": "I've still got the sticker. Nobody's going to ask to see the sticker."}

static var _was := {} # each of the cases he's looked at, as they are this time


# ================================================================ starting again

static func rows(g: Game) -> Array:
	if not G.saved().get("flags", {}).get("after_in", false): return []
	return [["Again, from the top", _ask.bind(g), 0, "He remembers it all, more or less. Keep your hats, skills and collections, and start over. Some of the cases have changed."]]


static func _ask(g: Game) -> void:
	var shut := g._shut
	g.ui.over.add_child(Mini.Menu.new({"head": "AGAIN, FROM THE TOP", "sub": "The game you finished stays as it is, under \"Saved games\".", "back": shut, "rows": [
		["He's done this before", func() -> void:
			shut.call()
			var was := G.saved()
			var n := Saves.spare("story")
			if n == 0:
				g.full()
				return
			G.wipe()
			if await g._form():
				Saves.take("story", n)
				begin(was)
				g._from_title()], ["Not now", shut]]}))


static func forget() -> void:
	_was.clear()


## A new game, with what comes along from the old one. Traits are on the form, so he can be somebody else this time.
static func begin(was: Dictionary) -> void:
	_was.clear()
	for k: String in ["owned", "skills", "finds", "daily"]:
		if was.has(k): G.set(k, was[k].duplicate(true))
	G.points = int(was.get("points", 0))
	for k: String in was.get("looked", {}):
		if k.begins_with("medal_") or k.begins_with("best_") or k.begins_with("wayused_"): G.looked[k] = was.looked[k]
	G.cases.erase("daily")
	G.daily.erase("on")
	var x: Dictionary = was.get("extra", {})
	for k: String in BOXES:
		if x.has(k):
			G.extra[k] = x[k].duplicate(true)
			for t: String in LEFT.get(k, []): G.extra[k].erase(t)
	var c: Dictionary = was.get("choices", {})
	if c.has("endings"): G.choices["endings"] = c.endings.duplicate()
	var old: Dictionary = x.get("plus", {})
	G.extra["plus"] = {"n": int(old.get("n", 1)) + 1, "ending": c.get("ending", ""), "mem": {}, "said": {}, "hunches": int(old.get("hunches", 0)), "mixed": int(old.get("mixed", 0))}


## Which time around this is. 1 is the first.
static func times() -> int:
	return int(G.extra.get("plus", {}).get("n", 1))


static func on() -> bool:
	return times() > 1


static func medal(id: String) -> bool:
	var b: Dictionary = G.extra.get("plus", {})
	match id:
		"np_twice": return on()
		"np_hunch": return int(b.get("hunches", 0)) >= 10
		"np_mixed": return int(b.get("mixed", 0)) >= 10
	return false


# ================================================================ the cases

static func changed(id: String) -> bool:
	return on() and MIXED.has(id) and (times() == 2 or absi(("%s%d" % [id, times()]).hash()) % 2 == 0)


## A case, the way it is this time.
static func mix(c: Dictionary) -> Dictionary:
	if not on() or not c.has("q") or c.has("tip") or c.has("daily"): return c
	var k := "%s%d" % [c.id, times()]
	if _was.has(k): return _was[k]
	var n := c.duplicate()
	if changed(c.id):
		var m: Dictionary = MIXED[c.id]
		for f: String in ["q", "right", "wrong", "after", "truth", "end"]:
			if m.has(f): n[f] = m[f]
		n.stops = c.stops.duplicate()
		var s: Dictionary = c.stops[m.clue[0]].duplicate()
		s["then" if s.has("then") else "talk"] = m.clue[1]
		n.stops[m.clue[0]] = s
	else: # the same as it was, but not in the same order
		var l: Array = range(c.q.size())
		var by := absi(k.hash())
		l = l.slice(by % l.size()) + l.slice(0, by % l.size())
		n.q = l.map(func(i: int) -> String: return c.q[i])
		n.wrong = l.map(func(i: int) -> String: return c.wrong[i])
		n.right = l.find(int(c.right))
	_was[k] = n
	return n


## The front page, if it's a different story now.
static func paper(id: String, was: Array) -> Array:
	return MIXED[id].post if changed(id) else was


## Before the first clue: he could just say who it was. True if he's going to.
static func recall(s: Story, c: Dictionary) -> bool:
	if not on() or not c.has("q") or c.has("tip") or c.has("daily") or c.stops.any(func(q: Dictionary) -> bool: return q.has("story") or q.has("cast") or q.has("beam")): return false
	var g := s.g
	g.lock()
	await s.say("Norb", ["\"%s\". I KNOW this one." % c.title, "Hold on. I've closed this. I've got the FILE.", "This again? I can see the ending from HERE.", "\"%s\". It's coming back to me. It's coming back in the wrong ORDER." % c.title][absi(str(c.id).hash()) % 4])
	s.right = 0
	var i := await g.ask(["Do it properly, clue by clue", "Skip to the end. He REMEMBERS."])
	s.right = -1
	g.hush()
	g.loose()
	if i == 0: return false
	G.cases[c.id] = c.stops.size()
	G.extra.plus.mem[c.id] = 1
	G.follow = c.id
	g.ui.toast("From memory: " + c.title, c.hint, UI.AMBER)
	G.save()
	return true


## One's closed. `first` is whether he had it right the first time.
static func shut(id: String, first: bool) -> void:
	if not on(): return
	var b: Dictionary = G.extra.plus
	if changed(id): b.mixed = int(b.get("mixed", 0)) + 1
	if b.mem.has(id):
		if first: b.hunches = int(b.get("hunches", 0)) + 1
		b.mem.erase(id)


# ================================================================ he's been here before

static func chat(s: Story, who: String) -> Array:
	if not on() or G.hero != "Norb" or not AGAIN.has(who) or G.extra.plus.said.has(who): return []
	return [["\"Haven't we DONE this?\"", func() -> void:
		G.extra.plus.said[who] = 1
		await s.g.talk(AGAIN[who])
		G.nerve = minf(1.0, G.nerve + 0.1)]]


static func tick(g: Game, _dt: float) -> void:
	if not on(): return
	var said: Dictionary = G.extra.plus.said
	if not said.has("_first"):
		said["_first"] = 1
		var last: String = LAST.get(G.extra.plus.get("ending", ""), "")
		g.talk(([["Norb", "..."], ["Norb", "I've sat in this chair before."], ["Norb", "I mean, I've ALWAYS sat in this chair. But I've sat in it like THIS. In this ORDER."],
			["Norb", "There's going to be a light. Then a cow. Then I'm going to lose my pants. I'd better put on GOOD ones."]] if times() == 2 else [["Norb", "Time number %d. I'm not even going to stand UP till it gets interesting." % times()], ["Norb", "...It's a very good chair. I'll say that every time."]]) + ([["Norb", last]] if last != "" else []))
	elif BACK_AT.has(G.place) and not said.has("at_" + G.place) and g.norb.speed > 0.5:
		said["at_" + G.place] = 1
		g.bark(BACK_AT[G.place])


# ================================================================ the robot

## Every case that's changed, clue by clue and again from memory. And that what should come along does, twice over.
static func robot(g: Game) -> void:
	var s := g.story
	G.owned = ["sleuthfedora"]
	G.skills = {"explain": 40.0}
	G.points = 12
	G.looked["medal_pie"] = 1
	G.looked["chat_Mom_0"] = 3
	G.extra["mint"] = {"have": {"1": 2}}
	G.extra["snacks"] = {"made": {"a": 1}, "until": 900.0}
	G.save()
	var was := G.saved()
	for n in 2:
		G.wipe()
		begin(was)
		if times() != n + 2 or G.points != 12 or "sleuthfedora" not in G.owned or not G.looked.has("medal_pie") or G.looked.has("chat_Mom_0") or not G.extra.has("mint") or G.extra.snacks != {"made": {"a": 1.0}} or not G.cases.is_empty(): push_error("ROBOT FAILED what he kept: %s" % G.extra)
		was = JSON.parse_string(JSON.stringify({"owned": G.owned, "skills": G.skills, "points": G.points, "looked": G.looked, "extra": G.extra, "choices": {"ending": "truth", "endings": ["truth"]}}))
	G.extra.plus.n = 2
	for c: Dictionary in Cases.LIST:
		var m := Cases.find(c.id)
		if not m.has("q"): continue
		if m.wrong[m.right] != "" or m.q.size() != m.wrong.size() or m.wrong.count("") != 1: push_error("ROBOT FAILED the answers to " + c.id)
		if not changed(c.id) and m.q[m.right] != c.q[c.right]: push_error("ROBOT FAILED the wrong answer's right: " + c.id)
	G.flags["files"] = true
	for id: String in MIXED:
		for way in 2:
			var c := Cases.find(id)
			G.cases[id] = 0
			G.cases.erase("last")
			G.follow = id
			G.extra.plus.mem.erase(id)
			if way == 1:
				G.cases[id] = c.stops.size()
				G.extra.plus.mem[id] = 1
			for i in 9:
				if int(G.cases[id]) < 0: break
				await s._case(id)
			if int(G.cases[id]) >= 0: push_error("ROBOT FAILED it won't close: " + id)
	var b: Dictionary = G.extra.plus
	if int(b.mixed) != MIXED.size() * 2 or int(b.hunches) != MIXED.size(): push_error("ROBOT FAILED counted wrong: %s" % b)
	for id: String in MIXED:
		if not Post.LIST.has(id) or paper(id, Post.LIST[id])[0] != MIXED[id].post[0] or MIXED[id].post.size() != 3: push_error("ROBOT FAILED it's not in the paper: " + id)
	for e: String in LAST: await g.talk([["Norb", LAST[e]]])
	if LAST.keys() != Live.ENDINGS.keys(): push_error("ROBOT FAILED an ending he doesn't remember")
	await g.play(Post.Page.new())
	for who: String in AGAIN: await g.talk(AGAIN[who])
	print("%d cases aren't how he remembers them" % MIXED.size())

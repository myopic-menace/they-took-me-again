class_name Plus
extends RefCounted
## SPOILERS. Again, From The Top: the whole story a second time, by a man who remembers some of it. He keeps his hats, what he's
## good at and what he's collected. Some of the cases have a different answer now, so what he remembers can be wrong.
## `mix` is asked for every case (Cases.find). What's in MIXED replaces what's in cases.gd; anything else has its answers dealt again.

const MEDALS := {
	"np_twice": ["Again", "I've done all this. Nobody believes me. That's how I KNOW I've done it.", "Start again, once it's all over."],
	"np_hunch": ["Total Recall", "Ten cases closed from memory. I didn't even take my slippers off.", "The second time around, close ten cases without looking at a clue."],
	"np_mixed": ["It's Different Now", "I had ten of them RIGHT, and they went and changed.", "Close ten cases that aren't how he remembers them."]}

## What comes along that isn't in the story: whole boxes of extras/ that don't lean on it. A new file says so itself, with KEEPS.
const BOXES := ["mint", "blade", "debate", "realm", "errands", "forum", "letters", "shop", "lair", "snacks", "stand", "nights", "purse", "odd"]
## Only the records, where the rest of the box is story.
const SOME := {"concon": ["best", "book"], "littletown": ["best"], "swapmeet": ["best", "shelf"], "weekender": ["best", "cups"],
	"derby": ["best", "firsts", "wins"], "murder": ["best", "whole"], "midnight": ["best", "front", "got"], "quiznight": ["best", "wins"], "lockedroom": ["best"], "mime": ["best"]}
## But not what's timed by the old game's clock.
const LEFT := {"lair": ["cleaned", "post"], "snacks": ["on", "until", "rest"], "forum": ["tired", "tired_at"], "shop": ["can", "lots_at"], "badges": ["run"], "nights": ["hour"], "chill": ["ill", "last"], "comics": ["until", "s_until"]}

## A case that isn't how he remembers it. `clue` is which stop says something else, and what. `talk` and `hint` are for the last
## conversation, if the old one leans on the old answer. `besides` is one more stop, its talk, and what goes on the list of clues. `post` is the front page.
const MIXED := {
	"pie": {"clue": [2, [["Norb", "A salad. Dale. That's a salad."], ["Sheriff Buckley", "Since June, son. Doctor's orders."], ["Norb", "Then who dropped THIS by the fridge? It's pink. It's a hair curler."], ["Sheriff Buckley", "I couldn't say, Norbert. I really couldn't say."]]],
		"q": ["The Sheriff. AGAIN.", "My own MOTHER", "The pie. It's leaving by itself."], "right": 1, "wrong": ["He's on salads, hon. He cried at a crouton.", "", "If it could leave, sugar, it'd have gone by now."],
		"after": [["Wanda", "Your mother? So that's who writes the notes. \"More nutmeg.\" Every morning. I thought it was the county."], ["Norb", "She told me five in the morning was choir."], ["Wanda", "And there's three dollars under every one. I had that down as a tip."], ["Norb", "She's SPYING on you."], ["Wanda", "She's right about the nutmeg, hon."]],
		"truth": "Mom's been reviewing the pie. Four stars. It was the nutmeg.", "post": ["LOCAL PIE GETS FOUR STARS", "\"More nutmeg,\" says woman in curlers", "An unnamed critic has reviewed the cherry pie at the Greasy Comet. Wanda has had it framed. The critic has been back, and says the frame wants dusting."]},
	"tenders": {"clue": [2, [["Norb", "One bag. ONE. With a padlock on it."], ["Norb", "There's a chart taped to the lid. It's got days on it. It's got a little drawing of a man in a hat, and he's waving."]]],
		"q": ["You're building something. AGAIN.", "The dinosaurs came back for them", "You're hiding them from ME"], "right": 2, "wrong": ["I'm not building a thing, sugar. Not till October.", "They'd have taken the sauce.", ""],
		"after": [["Wanda", "You had eleven baskets on Saturday. Your doctor called me."], ["Norb", "Why would he call YOU?"], ["Wanda", "It's on your form, hon. Next of kin: \"the diner\"."], ["Norb", "So you bought every tender in town."], ["Wanda", "You can have two a day. If you finish your peas, you get a sticker."], ["Norb", "...What kind of sticker?"]],
		"truth": "Wanda bought every tender in town, to keep me off them. I'm on a chart. I've got three stickers.", "end": "The rest are in her freezer. \"HOLD FOR TUESDAY.\" It's a LOT of tenders for a Tuesday.",
		"post": ["MAN PLACED ON CHART", "Two a day, \"and he's to finish his peas\"", "The tender shortage was deliberate, a diner has admitted. It was for one man's own good. He has asked the Post to print that the peas are touching."]},
	"fedora": {"clue": [2, [["Norb", "Here's the order form. \"QUANTITY.\" And somebody's typed \"3-4\"."], ["Norb", "Three to four. Three TO four. And then the machine's printed... oh, no."]]],
		"q": ["You want to steal my identity. STILL.", "Everybody in town's getting one. I remember.", "You pressed the wrong button"], "right": 2, "wrong": ["I've got one, man. It's got a gym membership.", "They are now.", ""],
		"after": [["Kiran", "I wanted three hats. Maybe four. I put \"3-4\"."], ["Norb", "And the computer doesn't do maybe."], ["Kiran", "Thirty four hats, man. No returns. So I gave one to the statue."], ["Norb", "And one to a gnome?"], ["Kiran", "I had a LOT of hats."]],
		"truth": "Kiran wanted three hats, or four. The computer sent thirty four. The computer's got no doubts about anything. I'd like to know what that's like.", "end": "He could've sold the rest. He's kept them in a box. \"THEY'LL COME IN USEFUL. N.P.\"",
		"post": ["HYPHEN BLAMED FOR HATS", "\"It's a very small line,\" says shopkeeper", "Circuit Barn has thirty one more fedoras than it meant to. The computer that sent them stands by its work. It has since suggested a second statue."]},
	"pump": {"clue": [1, [["Norb", "Pump four. I KNEW it was here. I dreamed about this hose."], ["Norb", "I'll take a deep breath, and my voice'll go up, and... no. It's wet. It's cold. It's gone up my nose."], [null, "fizz"], ["Norb", "Why does it taste like winning?"]]],
		"talk": [["Dot", "There's no pump four."], ["Norb", "Then what's gone up my nose, Dot?"], ["Dot", "What does it feel like?"], ["Norb", "Like a Saturday."], ["Dot", "...You'd better come around the counter."]],
		"q": ["Helium. Like LAST time.", "Mountain Fizz. On tap.", "Secret gas, for secret cars"], "right": 1, "wrong": ["What last time?", "", "Secret cars don't tip."],
		"after": [["Dot", "It's the overflow. The soda machine's got a pressure problem."], ["Norb", "People put this in their CARS, Dot."], ["Dot", "One fella does. He gets six more miles to the gallon. He burps at stop signs."], ["Norb", "How much is it?"], ["Dot", "Same as gas."], ["Norb", "...Fill up my hat."]],
		"truth": "Pump Four's Mountain Fizz. Eighty nine octane. So am I, now.", "end": "There's a second hose on it. It goes to the bingo hall. \"PUNCH BOWL. N.P.\"",
		"post": ["CARS \"HAPPIER\"", "Gulp 'n' Go denies there's a Pump Four", "Several drivers report a sweeter smell and better hills. Asked if she was selling soda as gasoline, an employee said she was selling gasoline as soda, and that it was none of our business."]},
	"mayor": {"clue": [2, [["Norb", "1996. \"MAYOR DOBBS STEPS OUT FOR LUNCH.\" Yes, yes. I've READ this one."], ["Norb", "Hold on. There's more. 2004. \"MAYOR GREETS SELF AT PARADE.\""], ["Norb", "They were in the same picture."]]],
		"q": ["He's made of cardboard", "He's a lizard, side on", "There are TWO of him"], "right": 2, "wrong": ["Well, yes, son. Everybody knows that. What's the case?", "We'd have seen the tail when we rolled him up.", ""],
		"after": [["Sheriff Buckley", "...One of them's at the cleaner's. We swap them over, for elections."], ["Norb", "Which one did I vote for?"], ["Sheriff Buckley", "The left one."], ["Norb", "And who ran against him?"], ["Sheriff Buckley", "The right one. It was close. We did a recount. We laid one on top of the other."]],
		"truth": "There are two mayors. They can't be seen together, because there's only one stand.", "end": "Somebody's drawn a party hat on the spare. In pencil. \"TRY FOR SIZE. N.P. DAY.\"",
		"post": ["MAYOR WINS, LOSES", "Concedes to himself in \"moving\" silence", "The mayor has beaten his only rival by four votes. The two men stood back to back for the photograph. From the side, neither was visible."]},
	"book": {"clue": [1, [["Norb", "A page, under the lid. \"WHEN THEY START TO SUSPECT: Say 'swamp gas'.\""], ["Norb", "And it's the borrower's card. There's one name at the bottom. I know that handwriting. It's very GOOD handwriting."]]],
		"q": ["Everybody. AGAIN.", "The pigeon", "...Me. It's under my bed."], "right": 2, "wrong": ["They've all finished with it, Mr. Plunkett.", "He prefers large print.", ""],
		"after": [["Ms. Quill", "You took it out in March. You said it was evidence."], ["Norb", "I never READ it."], ["Ms. Quill", "I'd rather counted on that."], ["Norb", "What's it about?"], ["Ms. Quill", "Shelving."], ["Norb", "There are BALLOONS on the cover, Ms. Quill."], ["Ms. Quill", "It's very good shelving."]],
		"truth": "I've had it the whole time. It's holding up the bed. I've put it back under the bed.", "post": ["OVERDUE BOOK FOUND", "\"It was structural,\" says borrower", "The library's most wanted book has been under a local man's bed for months. He has promised not to look inside it. The librarian thanked him twice, which isn't like her."]},
	"numbers": {"clue": [1, [["Norb", "The microphone. The antenna. The code book. It's all where I LEFT it."], ["Norb", "What's this? It's a little cage. With a little handle. And seventy five little balls in it."]]],
		"talk": [["Mrs. Hendershot", "You've been at my desk, Norbert. You left it tidier."], ["Norb", "I saw the little cage, Ida."], ["Mrs. Hendershot", "Then you'll have seen the little handle."], ["Norb", "I know what the numbers are. I've known for ages. I'm only here to say it out loud."]],
		"q": ["Eggs. Milk. I KNOW this one.", "Coordinates. For the SQUIRRELS.", "You're calling bingo"], "right": 2, "wrong": ["I've had my eggs, dear. Try again.", "The squirrels know where everything is.", ""],
		"after": [["Mrs. Hendershot", "Well, the hall's shut. People had cards left over."], ["Norb", "Who's playing?"], ["Mrs. Hendershot", "Anybody with a radio and a pen. Gus has a system. It's not a good system."], ["Norb", "And \"Eggs. Milk\"?"], ["Mrs. Hendershot", "That's the jackpot, Norbert."]],
		"truth": "It's secret bingo, at six in the morning. Eleven people play. First prize is eggs.", "end": "She never calls thirty four. She gets to it, and she looks at my house, and she draws again.",
		"post": ["MAN WINS EGGS", "\"I've got a system,\" says farmer with hens", "Gus Tillery has won a dozen eggs on the radio. He has several hundred eggs. He says that isn't the point, and he'd like the Post to print that he was very fast."]},
	"birds": {"clue": [1, [["Norb", "Tiny motors. Tiny cameras. All still here. You haven't sold any."], ["Kiran", "Haven't needed them, man. Not since May."], ["Norb", "What happened in May?"], ["Kiran", "He met somebody."]]],
		"q": ["That one's a drone. We've DONE this.", "That one's REAL. The drone QUIT.", "They're all drones. Especially the goose."], "right": 1, "wrong": ["That's what I'd have said. In April.", "", "The goose is the realest thing I've ever met."],
		"after": [["Kiran", "Gerald just took off one day. South. So I put some bread on the wire, and this guy turned up."], ["Norb", "He's just a bird?"], ["Kiran", "He's better at it. He never needs charging, and he really LOOKS at you."], ["Norb", "So who's watching that poor man's front door?"], ["Kiran", "Still the bird. He likes the porch light."]],
		"truth": "The drone's gone. The new one's an ordinary pigeon. He got the job on merit.", "end": "There's a postcard, from the south. It's a picture of a wire. \"HAS N.P. COME OUT YET?\"",
		"post": ["PIGEON REPLACED BY PIGEON", "\"You can hardly tell,\" say residents", "The town's favorite pigeon has retired. His replacement has no experience, no references and no batteries. He started on Monday. He's been very good with the statue."]},
	"ducks": {"clue": [2, [["Norb", "Quacking. The hats. The deck. I KNEW it. I knew it before I got here."], ["Norb", "That's new, though. There's a time clock. There are forty little cards in it. They've all punched in."]]],
		"q": ["The pond's soda. STILL.", "They're a CULT", "They work for YOU"], "right": 2, "wrong": ["It is. They like it now. That's not why.", "We looked into that. It's just the hats.", ""],
		"after": [["Dot", "Night shift. Somebody's got to keep the pigeons off my sign."], ["Norb", "What do you pay them?"], ["Dot", "Bread. And dental."], ["Norb", "Ducks don't have TEETH, Dot."], ["Dot", "It's a very cheap plan."]],
		"truth": "The ducks work nights at the Gulp 'n' Go. They've got dental. Nobody's told them.", "post": ["FORTY NEW JOBS COME TO TOWN", "Applicants \"kept it brief\"", "Unemployment in Pudding Falls has dropped to one, after the Gulp 'n' Go took on forty night staff. The one was asked for a comment. He said he's between things."]},
	"bingo": {"clue": [1, [["Norb", "\"STOLEN: ONE NUMBER THREE. ONE NUMBER FOUR.\" Then it's crossed out. It says \"BORROWED\"."], ["Norb", "There's a thumbprint on it. It's a GOLD thumbprint."], ["Sheriff Buckley", "Mustard."], ["Norb", "It SPARKLES, Dale."]]],
		"q": ["Somebody needed a big 34. I remember.", "They ran off together", "You're PAINTING them"], "right": 2, "wrong": ["I'd forgotten I told you that. ...I didn't tell you that.", "We'd have had a card.", ""],
		"after": [["Sheriff Buckley", "...Two coats. They were looking tired."], ["Norb", "Who paints a three gold?"], ["Sheriff Buckley", "A man with a brush and an evening, son."], ["Norb", "You've got it on your ear."], ["Sheriff Buckley", "It was windy."]],
		"truth": "The Sheriff's painting the three and the four. Gold. Two coats. He won't say what for. I've never seen him so happy.", "end": "There's a lot of glitter in the cruiser. He says it's for the siren.",
		"post": ["NUMBERS \"SAFE AND WELL\"", "Sheriff found covered in evidence", "The missing three and four have been located, and will be back when they're dry. The Sheriff would like whoever has his good brush to come forward. No questions will be asked."]},
	"falls": {"clue": [2, [["Norb", "The hose. HELLO, hose. I remember you being colder."], ["Norb", "There's a box on it now. It's got a dial. It's set to \"COZY\"."]]],
		"q": ["It's a hose. I KNOW about the hose.", "You've had it HEATED", "It's a very tall puddle"], "right": 1, "wrong": ["Everybody knows about the hose, Norbert. You put it in the paper.", "", "That's the river you're thinking of."],
		"after": [["Dot", "Pip says folks kept falling in. So I thought, let's make it nice for them."], ["Norb", "It's got LAVENDER in it."], ["Dot", "Just a capful."], ["Norb", "It's a BATH, Dot. You've built a public bath."], ["Dot", "Our reviews have gone right up. Don't use the soap. The soap's for the geese."]],
		"truth": "The falls are a bathtub now. I fell in. It was a very GOOD fall.", "post": ["VISITORS TO FALLS STAY FOR HOURS", "\"I've gone all wrinkly,\" says tourist", "Pudding Falls has been named the most relaxing four feet of water in the state. Visitors are asked to bring a towel, and to stop bringing candles."]},
	"hole9": {"clue": [2, [["Norb", "Same box. Same ribbon. But there's a receipt in it, from the flea market."], ["Norb", "\"FORTY GOLF BALLS, USED. SOLD TO: CARL.\" And another. And another. They go back to 1984."]]],
		"hint": "Show Carl his own receipts.",
		"talk": [["Norb", "I've found your receipts, Carl. There's one for every spring since 1984."], ["Carl", "Balls don't grow on trees, kid."], ["Norb", "No. So where do they come from?"]],
		"q": ["The men in beige. They've got a box.", "You keep buying the same ones back", "The moon"], "right": 1, "wrong": ["They returned those. Nice fellas. They'd polished them.", "", "That's a different hole."],
		"after": [["Carl", "There's a guy at the flea market. He does me a price on used balls."], ["Norb", "Carl. Where does he get them?"], ["Carl", "He never says. He's always got wet sleeves."], ["Norb", "He gets them out of hole NINE, Carl."], ["Carl", "..."], ["Carl", "I let him park here for free."]],
		"truth": "Carl's been buying the same forty balls since 1984. He says they've gone up. They have.", "post": ["GOLF BALLS \"LOOK FAMILIAR\"", "Owner has now paid for them 2,000 times", "Carl, of Carl's Mini Golf, has named one of them. \"That's Susan,\" he told the Post. \"She's got a nick.\" Susan is believed to have cost him four thousand dollars."]},
	"drivein": {"clue": [1, [["Norb", "\"N.P., THE EARLY YEARS.\" I remember this. I remember the crumbs."], ["Norb", "But somebody's been at it with scissors. And there's a list. \"LOSE THE SANDBOX. SLOW MIDDLE. MORE HAT.\""]]],
		"q": ["You lent them to Kiran. AGAIN.", "You're EDITING me", "It's a PREQUEL"], "right": 1, "wrong": ["He's got his own copy, hon. He asked for one.", "", "There's nothing before it, honey. I'd have noticed."],
		"after": [["Mom", "Nine reels is a lot, sweetie. People have work in the morning."], ["Norb", "What did you cut, Mother?"], ["Mom", "Six to eleven."], ["Norb", "Six to eleven what? Minutes?"], ["Mom", "...Years, hon. You can feel it drag. It picks up again when you find the hat."]],
		"truth": "Mom's cut my childhood down to ninety minutes. She says it's tighter now. She's kept the tub.", "post": ["DRIVE-IN FILM \"MUCH SHORTER\"", "Star \"wasn't consulted\"", "The picture showing nightly on Route 9 has lost five years from its middle. Critics say the lead is less wooden without them. He says that WAS wood. It was a tree. He was a tree."]},
	"truthcon": {"clue": [2, [["Norb", "Second place. The dummy. I remember you. You've still got better posture."], ["Norb", "There's an entry form in its pocket. \"NAME: N. PLUNKETT. THE REAL ONE.\" I didn't fill this in."]]],
		"q": ["They're practicing. For the thing.", "Somebody entered ME", "The dummy's a COP"], "right": 1, "wrong": ["What thing, sir? Who's been talking?", "", "He'd have shown us a badge, sir. We did ask."],
		"after": [["Desmond", "Your mother sent it in, sir. With a photograph."], ["Norb", "How did I DO?"], ["Desmond", "Fourth."], ["Norb", "I AM me!"], ["Desmond", "Yes, sir. The judges found it a little broad."]],
		"truth": "I was entered in a contest to look like me. I came in fourth. I've asked for a recount. Of my face.", "post": ["PLUNKETT FOURTH AT PLUNKETT CONTEST", "\"He overdid the sigh\"", "A local man has failed to place in a contest to look like him. First prize went to a farmer. The runner-up, a mannequin, was praised for saying less."]},
	"tenderwar": {"clue": [2, [["Norb", "Pepper. Paprika. Lemon. It's the same recipe. I KNOW it's the same recipe."], ["Norb", "But hers has got his crunch on it. And his has got her crumbs. And her apron says \"HANK\"."]]],
		"q": ["You're MARRIED. I've got the BANNER.", "You've swapped STANDS", "It's the sauce. The sauce is in charge."], "right": 1, "wrong": ["Everybody knows that, hon. Keep your voice down.", "", "It has its days."],
		"after": [["Tammy", "It was our anniversary. I wanted to see what he does all day."], ["Hank", "She does my yelling now. She's better at it."], ["Norb", "So I've been booing the WRONG SIDE?"], ["Tammy", "You booed beautiful, sugar."], ["Norb", "I've got to repaint the whole banner."]],
		"truth": "Tammy's being Hank, and Hank's being Tammy. It's the most romantic thing I've ever eaten.", "post": ["TENDER WAR: SIDES SWAPPED", "Nobody noticed for nine weeks", "Shoppers at the food court have been cheering for the wrong chicken since the spring. Hank says he now understands his wife much better. He says her feet hurt."]},
	"squeeze": {"clue": [2, [["Norb", "Half a record, and the other half. I remember that."], ["Norb", "And a box for a tape. \"ME, BEING THE RECORD. NINETY MINUTES. DO NOT TAPE OVER.\""]]],
		"q": ["It's LIVE. It's YOU. It's STILL you.", "It's a tape of you, being the record", "It's coming out of the walls"], "right": 1, "wrong": ["Not since my elbows went, son.", "", "That's just the damp."],
		"after": [["Lonesome Lou", "Doctor said I had to rest my elbows. So I taped a night of it."], ["Norb", "So it IS a recording."], ["Lonesome Lou", "It's a recording of a man pretending to be a recording."], ["Norb", "What do YOU do all night, then?"], ["Lonesome Lou", "I sit next to it. With the squeezebox on my knee. In case it stops."]],
		"truth": "It's a tape now. Lou sits up with it every night anyway, in case the lady on Maple ever has to hear the quiet.", "post": ["ACCORDION RECORD \"SOUNDS RESTED\"", "Listeners praise its elbows", "WPUD's only record is sounding better than it has in years. Asked for its secret, the station said \"ice\", and then said \"what record\", and then played it again."]},
	"highscore": {"clue": [2, [["Norb", "Mother. 1989. The jacket. The rhinestones. I've made my PEACE with this."], ["Norb", "Who's that next to her? She's got the same jacket on. She's holding a broom."]]],
		"q": ["You're the greatest player who ever lived", "It's Mrs. HENDERSHOT now. She's using your NAME.", "The machine's just SCARED of you"], "right": 1, "wrong": ["That was the eighties, sweetie. I've got a knee now.", "", "It ought to be, hon. But it isn't that."],
		"after": [["Mom", "I taught her, hon. We used to share a quarter."], ["Norb", "TEN MILLION, Mother."], ["Mom", "She does it with her elbow. I've told her. It's murder on the elbow."], ["Norb", "She said she was at the doctor's."], ["Mom", "She was. He's got one in the waiting room."]],
		"truth": "Mrs. Hendershot's M.O.M. now. She won it off Mom, fair and square, at Thanksgiving. Nobody TOLD me.", "post": ["ARCADE CHAMPION, 81, \"JUST WARMING UP\"", "Opponent, 9, asks for a rematch", "The name at the top of every machine has changed hands, though not letters. The new champion plays with her elbow, and a thermos. She'd like the music turned down."]},
	"loaf": {"clue": [2, [["Norb", "There's a card, under the lids. \"MEATLOAF. BEEF. ONION. EGG.\" And a heart. Yes. I KNOW about the heart."], ["Norb", "This is new, though. It's an order slip. \"ONE LOAF, TO GO. SAME AS YESTERDAY.\""]]],
		"hint": "Ask Mom about the order slip. Watch her eyes.",
		"talk": [["Norb", "Mom. I know about the loaf."], ["Mom", "You know about the song, hon. You cried."], ["Norb", "There's an order slip under the lids, Mother."], ["Mom", "...Is there, sweetie?"]],
		"q": ["It's KETCHUP. I've DONE this.", "It's WANDA'S", "It's CINNAMON. FINALLY."], "right": 1, "wrong": ["It is, hon. But it's not MY ketchup.", "", "Not after the pancakes, sweetie."],
		"after": [["Mom", "Since March, honey. It's my wrists."], ["Norb", "I've had it every day. I'd have known."], ["Mom", "You said it was the best one I'd ever made."], ["Norb", "I said that to your face."], ["Mom", "I was so pleased for her."], ["Norb", "Then who does the song?"], ["Mom", "I go over there at four, and hum it in."]],
		"truth": "It's Wanda's loaf. It's still Mom's song. She drives it over there every day, and she hums it in person.", "post": ["MEATLOAF CHANGES HANDS", "\"He didn't notice,\" says everyone", "A local meatloaf has been made by somebody else since March. The man who eats it called it her finest work. Both women have asked the Post not to tell him which one."]},
	"ranch": {"clue": [1, [["Norb", "It's fresh. It's cold. It's ranch. It's from a ranch. I've BEEN here."], ["Norb", "What's this in the bucket? It's a brush. It's six inches wide."], ["Norb", "...Nobody's bread is six inches wide."]]],
		"hint": "Ask Gus what he needs a brush that size for.",
		"talk": [["Norb", "Gus. There's a brush in the ranch."], ["Gus", "Yep."], ["Norb", "It's a very big brush."], ["Gus", "Big job."]],
		"q": ["It's a RANCH. I've got it in WRITING.", "You're PAINTING with it", "It's for the cows' hair"], "right": 1, "wrong": ["Still is. Says so on the deed.", "", "They do their own."],
		"after": [["Gus", "Barn wanted doing. Paint's forty dollars."], ["Norb", "You painted a barn. With ranch."], ["Gus", "Two coats. Rain runs right off."], ["Norb", "...I stood next to that barn for an HOUR, Gus. In the spring. I didn't know why I was so happy."], ["Gus", "I saw. Figured you liked the color."]],
		"truth": "The barn's ranch. I'd wondered why I liked it so much. I thought it was the architecture.", "post": ["BARN \"TANGY\"", "Farmer saves forty dollars, gains flies", "Tillery's barn has been repainted in something with chives in it. Visitors are asked not to bring carrots. The barn has already been voted third best sauce in the county."]},
	"gator": {"clue": [2, [["Norb", "She took it so gently. She always does. Hello, Linda."], ["Norb", "What's she reading? It isn't a magazine. It's the property pages. She's circled one. With her tooth."], ["Norb", "\"ONE BATH. QUIET STREET.\" That's... that's our bath."]]],
		"q": ["She WORKS here. I've sent her a CARD.", "She's coming to VIEW our bathroom", "She's from SPACE. She's just being POLITE."], "right": 1, "wrong": ["She got it. It's on her wall.", "", "She's never been further than Gravy Boulevard."],
		"after": [["Duke", "She likes the light in there. She's been up twice."], ["Norb", "That was her? I said good morning! I thought it was a TOWEL!"], ["Duke", "She said you were very polite. She said you knocked."], ["Norb", "What's she offering?"], ["Duke", "A month up front. It's fish."], ["Norb", "...I'll have to ask Mother."]],
		"truth": "The alligator wants to rent our bathroom. She's got references. She's got better references than me.", "post": ["TENANT SOUGHT FOR TUB", "\"Would suit quiet professional, or reptile\"", "A bathroom on Maple Street has had its first viewing. The applicant has steady work, no pets, and her own teeth. The homeowner says she'd only ask that the mat's hung up."]},
	"knock": {"clue": [2, [["Norb", "Nine broom handles. He'd like some quiet. I know. I bought a rug about it, in my head."], ["Norb", "There's a music stand, though. \"NORBERT, OVERHEAD. ARRANGED FOR BROOM.\" It's got a slow movement."]]],
		"q": ["You're my NEIGHBOR. You want me to stop JUMPING.", "You've been playing along", "You're one of the MOLE PEOPLE. You've got the CHAIR."], "right": 1, "wrong": ["I did. Then I heard what you were doing with it.", "", "I'm still from Cleveland."],
		"after": [["Mr. Underhill", "You walk in four four. Nobody walks in four four."], ["Norb", "I've got flat feet."], ["Mr. Underhill", "You've got a wonderful left one."], ["Norb", "So the knocking's..."], ["Mr. Underhill", "Percussion. I come in after the fridge."], ["Norb", "Have I ever been any good?"], ["Mr. Underhill", "In March, you dropped something heavy, and said \"oh no\". I stood up. I clapped."], ["Mr. Underhill", "I've bought you a rug. It's for the quiet part."]],
		"truth": "I've been in a band for eight years. There's two of us. I'm the feet. Nobody TOLD me.", "post": ["DUO MEET AFTER EIGHT YEARS", "\"I thought he was the pipes,\" says feet", "A piece for shoes and nine brooms has been heard on Maple Street, by accident. One critic called it \"mostly furniture\". It's already been asked to stop, which the players are calling an encore."]},
	"crunch": {"clue": [2, [["Norb", "Salads. Forty salads. Hello, Brad's salads."], ["Norb", "But there's a pile of order slips under them. \"TABLE SIX. TWO COFFEES. THERE IS A MOMENT, JUST BEFORE THE BITE. ONE PIE.\""], ["Norb", "That isn't Brad's writing. Brad does his i's with a little fist."]]],
		"q": ["It's YOU. It's always BEEN you.", "It's WANDA. You just TYPE.", "It's the CHICKEN'S side of it"], "right": 1, "wrong": ["I wish, bro. I cried at half of them.", "", "Bro. That'd be so dark."],
		"after": [["Brad", "She says them out loud, man. While she's wiping stuff. I just, like, catch them."], ["Norb", "She's reviewing her OWN TENDERS?"], ["Brad", "She gave them four stars. She said there's room."], ["Norb", "\"And then... thunder.\" That was Wanda?"], ["Brad", "She was changing a light bulb."], ["Norb", "I've been asking her for NAPKINS, Brad. I've been asking Shakespeare for napkins."]],
		"truth": "CrunchDaddy's Wanda. Brad does the typing, and the crying. I've asked for her autograph. She put it on the bill.", "post": ["POET \"JUST BUSY\"", "Critic revealed to have been holding a coffee pot", "The nation's leading writer on tenders has been working double shifts at the Greasy Comet. Asked about her influences, she said \"hunger\", and then said \"hot plate\", and then said \"watch your arm, hon\"."]},
	"deadair": {"clue": [1, [["Norb", "It's next door. It's Ida. It's ALWAYS been Ida. I'll just write that... hold on."], ["Norb", "It's moving. It's going down Maple Street. It's doing about two miles an hour."], ["Norb", "It stops at every TRASH CAN."]]],
		"q": ["\"You're next DOOR. You're a PIRATE. We've DONE this.\"", "\"You've gone MOBILE.\"", "\"How many listeners is it NOW?\""], "right": 1, "wrong": ["I haven't been next door since four o'clock, dear.", "", "Four hundred and six. But that isn't what you came about."],
		"after": [["Mrs. Hendershot", "It's in the shopping cart. With a blanket over it."], ["Norb", "You're broadcasting from a cart."], ["Mrs. Hendershot", "The trash doesn't come to ME, Norbert. I'm a roving reporter."], ["Norb", "Then who's in the studio?"], ["Mrs. Hendershot", "Mr. Pickles. He sits on the button."], ["Mrs. Hendershot", "You can have the hour after me. You'll have to walk behind. And you'll have to push, on the hill."]],
		"truth": "Ida At Night's a traveling show now. I've got the hour after hers. It's uphill.", "end": "There's a route, taped to the cart. It's got one big circle on it. \"TUESDAY. PARK HERE. TURN IT DOWN. N.P.\"", "post": ["RADIO PIRATE WARNED FOR SPEEDING", "Cart clocked at three miles an hour", "The Sheriff has given a verbal warning to a shopping cart with an antenna. It thanked him, on the air, and told everybody what he'd had for lunch."]},
	"shapes": {"clue": [2, [["Norb", "Boot. Bell. Bone. Ball. \"Help wanted.\" I've read the SIGN, Hank. I've had the job."], ["Norb", "Boot, bell, bone... HAT."], ["Norb", "There's a fifth one. It's got a brim. It's got a chin."]]],
		"q": ["\"It's a cry for HELP! STILL!\"", "\"That's ME. You've made one of ME.\"", "\"It's the MAYOR!\""], "right": 1, "wrong": ["I've had help. You were it. There's a form for that, and I haven't filled it in.", "", "You can't do the mayor, son. He comes out flat."],
		"after": [["Hank", "Kids kept asking for the guy."], ["Norb", "WHAT guy?"], ["Hank", "The guy who came in shouting about boots."], ["Norb", "...Are they selling?"], ["Hank", "It's mostly breading. It won't sit straight. It's never done in the middle. It's you, son. It's the best one I've made."], ["Norb", "Do I get a cut?"], ["Hank", "Nine dollars."]],
		"truth": "I'm a nugget. Boot, bell, bone, ball, Norb. A boy bit my head off, right in front of me. He said \"mmm\".", "end": "There's another mold, still in its box. It's a 3 and a 4. \"FOR TUESDAY. N.P.\"", "post": ["FIFTH SHAPE ADDED", "\"It's got a neck,\" say children", "Nugget Nation has a new nugget, its first since 1981. It comes with a small hat. Nobody has managed to eat one without it seeming to have an opinion."]},
	"hatgnome": {"clue": [1, [["Norb", "\"THREE TO FIVE.\" And that's been crossed out. \"EXTRA LARGE.\" He's got new HATS in."], ["Norb", "They fit. I've tried one on a gnome. It went on. It stayed on for a second. And then it slid off, and went across the road."], ["Norb", "My hand smells like toast."]]],
		"q": ["The hats are too SMALL. I've BROUGHT mine.", "You've BUTTERED them", "They're DUCKING. In CERAMIC."], "right": 1, "wrong": ["Not any more, pal. Some guy complained.", "", "I'd pay to see that. I'd pay me."],
		"after": [["Lonnie", "Nan does the statue. I get the ends."], ["Norb", "That's cheating."], ["Lonnie", "It's a fair, pal. It's in the small print. The print's buttered, too."], ["Norb", "...What sticks to butter?"], ["Lonnie", "Crumbs, I guess."], ["Norb", "..."], ["Norb", "Lonnie. I'm MADE of crumbs."], [null, "whoosh"], [null, "win"], ["Lonnie", "WE HAVE A WINNER! It's stuck! It's STUCK ON!"], ["Lonnie", "One gnome. Buttered. He's all yours."]],
		"truth": "The gnomes were buttered. I won with crumbs. It was a home game.", "post": ["GNOME STALL FINED FOR DAIRY", "Champion used \"natural grip\"", "A man has won at Hat A Gnome with a hat he'd been eating over. Officials checked the brim, and found most of a sandwich. The result stands. So does the hat. It won't come off."]},
	"butter": {"besides": [1, [["Norb", "WHO ORDERED THIS?"], ["Nan", "Folks vote, dear. Every spring. Last year was the cow."], ["Norb", "And this year it was ME? Out of everybody?"], ["Nan", "It was very close, dear."], ["Norb", "...That's what worries me."]], "Folks VOTE for it. It was very close."],
		"clue": [2, [["Norb", "Four hundred ballots. They voted for me. I remember. I had to go and stand behind a curtain."], ["Norb", "There's two piles, though. \"THE COW.\" Two hundred and one. \"NORBERT.\" A hundred and ninety nine."], ["Norb", "I lost. I lost to the cow. Then why's it ME?"]]],
		"q": ["...Because they LIKE me. I've read this one.", "It STARTED as the cow", "It's VOODOO. It's just SLOW."], "right": 1, "wrong": ["They do, dear. But they liked her slightly more.", "", "You'd be softer, dear."],
		"after": [["Nan", "Her head came off, dear. In the heat. I'd already done the body."], ["Norb", "That's a COW'S body?"], ["Nan", "I stood back and looked at what I had left. And I thought, well. That's Norbert."], ["Norb", "..."], ["Nan", "I hardly had to change a thing."], ["Norb", "I only lost by two."], ["Nan", "One of them was yours, dear. You voted for the cow."], ["Norb", "...She's a very good cow."]],
		"truth": "I'm two thirds cow. I came in second. I voted against myself, and I'd do it again.", "post": ["BUTTER COW NOW MAN", "\"The legs are the same,\" says artist", "A late change has been made to the Butter Room's main exhibit. The cow has been told. She's said to be flattered, except about the neck."]},
	"geese": {"clue": [2, [["Norb", "They're not racing. They're running away from Goose Four. I KNOW this."], ["Norb", "Hang on. There's a sign over the pens. It's down low. It's at goose height."], ["Norb", "\"NO TAG BACKS.\""]]],
		"q": ["They're RUNNING AWAY. I've MET him.", "It's TAG", "It's the BREAD. It's always the BREAD."], "right": 1, "wrong": ["THEY WOULDN'T STOP FOR A PHOTO THEN, SIR!", "", "THEY'RE GLUTEN FREE, SIR!"],
		"after": [["Chuck", "GOOSE FOUR'S BEEN \"IT\" SINCE 1998, SIR!"], ["Norb", "Has nobody ever let him catch one?"], ["Chuck", "HE WON'T HAVE IT, SIR! HE'S GOT HIS PRIDE!"], ["Norb", "What if he gets somebody?"], ["Chuck", "THEN THEY'D BE \"IT\", SIR! AND THEY'D CATCH HIM IN A SECOND! HE'S VERY SLOW!"], ["Norb", "...So he's PROTECTING himself. By losing."], ["Chuck", "HE'S THE GREATEST ATHLETE I'VE EVER SEEN, SIR!"]],
		"truth": "It's a game of tag. It's been going since 1998. Goose Four's losing it on purpose. I've never respected a bird so much.", "post": ["GOOSE STILL \"IT\"", "\"Another good year,\" says trainer", "Goose Four has once again caught nobody. His trainer calls it a tactical masterpiece. The other three have asked if they can go home now. They were told they'd have to touch the fence."]},
	"guess": {"clue": [1, [["Norb", "It's a clock. I weigh twenty past four. I weighed twenty past four LAST time."], ["Norb", "There's a printout behind it. It's got a graph on it. I know that graph. I made that graph."], ["Norb", "\"MY BODY, BY NUMBERS. WEEK 412. A HARD WEEK FOR THE KNEE.\""]]],
		"hint": "Back to the fair. Bring the graph up. Casually.",
		"talk": [["Madame Ounce", "The left knee's better, dear. The right one's sulking."], ["Norb", "I haven't sat down yet."], ["Madame Ounce", "You had soup on Thursday. You gave it a seven."], ["Norb", "...It was a seven."]],
		"q": ["You do my mother's HAIR. EVERYBODY knows that.", "You read my WEBSITE", "You're PSYCHIC. It's just taken you a WHILE."], "right": 1, "wrong": ["She's gone to a girl at the mall, dear. We don't discuss it.", "", "If I was, dear, I'd have stopped at week nine."],
		"after": [["Madame Ounce", "Every Sunday night. I have a small sherry with it."], ["Norb", "That's for the community."], ["Madame Ounce", "I am the community, dear. It's me and a gentleman in Norway."], ["Norb", "Hold on. YOU'RE \"ounce_of_truth\"? You said my calves were brave."], ["Madame Ounce", "They are, dear. Look at what they're up against."]],
		"truth": "She isn't psychic. She's a fan. I've got two. The other one's in Norway, and he's only there for the knee.", "post": ["FORTUNE TELLER \"JUST SUBSCRIBED\"", "Week 412 \"the best yet\"", "Madame Ounce has explained how she knows so much about one local man. He tells everybody, every Sunday, with a graph. She says the future's harder. Nobody's posted it yet."]},
	"wheel": {"clue": [1, [["Norb", "The basket. The sandwich. \"NO MUSTARD. SHE KNOWS WHY.\" I know why, too."], ["Norb", "There's a playing card in here. It's a seven. It's got a note on it."], ["Norb", "\"TAKE YOUR TIME. V.\" It's dated 2003."]]],
		"q": ["They had a FIGHT. It's a MARRIAGE.", "They're in the middle of a game", "They're PRISONERS. They've got used to the FOOD."], "right": 1, "wrong": ["We made up in 2011, hon. That was a different thing.", "", "Are we? Vern, are we?"],
		"after": [["Vern", "It's her move."], ["Ruthie", "I'm thinking."], ["Norb", "You've been thinking since 2003?"], ["Ruthie", "If I ask him for a seven, he'll go all quiet."], ["Vern", "I haven't said a word."], ["Ruthie", "You see? THAT quiet."], ["Norb", "What are you playing?"], ["Vern", "Go Fish."], ["Norb", "...Has he got a seven?"], ["Ruthie", "Don't you DARE tell me."]],
		"truth": "They're in the middle of a game of Go Fish. It's been her move for fifteen years. He's got the seven. I SAW it. I'll take it to my grave.", "post": ["NO WINNER YET ON BIG WHEEL", "\"It's tense,\" says sandwich", "The county's longest card game reached no conclusion again last night. Crowds of up to one have gathered to watch. The player to move has asked for a glass of water, and for everybody to stop breathing like that."]},
	"rustle": {"clue": [1, [["Norb", "Tiny little hands. Raccoons. They want a plate left out. I've got one in my bag."], ["Norb", "What's this? They've dropped a napkin. It's cloth. It's been ironed."], ["Norb", "It says \"CHEZ DON\"."]]],
		"q": ["\"You want to be INVITED. I brought the PLATE.\"", "\"You're opening a RESTAURANT.\"", "\"I know the Sheriff. I know his BADGE.\""], "right": 1, "wrong": ["He's taken the plate. He's put it with the OTHER plates. He's got forty.", "", "He's got a different badge now. He's been promoted."],
		"after": [["Norb", "He's pulled back a curtain. It's a sock. There's six stumps, and every one's got a candle."], ["Norb", "There's a very small raccoon, in a very small apron. He's asked if I've booked."], ["Norb", "It's a menu. It's on bark. It says \"TENDERS\". That's all it says. It's the best menu I've ever read."], ["Norb", "...That's the best one I've ever had. It's been washed. I'd never have thought of WASHING it."], ["Norb", "He's kissed me on both cheeks. His hands are freezing."]],
		"truth": "The raccoons have opened a restaurant. I'm their first review. Four stars. It's a bit low down.", "post": ["WOODLAND BISTRO OPENS", "\"Damp, but attentive,\" says critic", "A new place by the lake serves one dish, rinsed. Diners pay by the nickel. It's already got a waiting list, which is a raccoon, and he bites."]},
	"forecast": {"clue": [3, [["Norb", "It's a sprinkler. It's a SPRINKLER, Lou. I remember. I had a lovely speech."], ["Norb", "There's a note, though. On the faucet. It's in a plastic bag, so it won't get wet."], ["Norb", "\"SIX TILL TEN PAST. EVERY DAY. HE'D BE SO DISAPPOINTED.\""]]],
		"q": ["\"It's a SPRINKLER. I've TOLD you this.\"", "\"Somebody's been making it rain FOR you.\"", "\"Who's paying HER to say showers?\""], "right": 1, "wrong": ["You haven't, son. I'd have sat down.", "", "Who's HER?"],
		"after": [["Norb", "It's Mrs. Hendershot. She's up at five, and at six she turns it on. So you'll be right."], ["Lonesome Lou", "..."], ["Lonesome Lou", "I said \"sunny\" once. In '91. I'd read the wrong line."], ["Norb", "She went out and dried the lawn, Lou. With a towel."], ["Lonesome Lou", "Every day?"], ["Norb", "She's got a coat for it."], ["Lonesome Lou", "Well, now. ...Son, you go out and do the real one. You've got the hat. I'll keep reading hers."], ["Norb", "What are you going to say?"], ["Lonesome Lou", "Showers. And then I'm going to say thank you."]],
		"truth": "It only rains on Maple Street because she couldn't stand for him to be wrong. I do the other weather now. The real one. It's not as good.", "end": "There's one day she's crossed out on that note. \"NOT TUESDAY. EVERYBODY'S IN THEIR NICE SHOES. N.P.\"", "post": ["FORECAST THANKS SPRINKLER", "\"And to whoever's up at six,\" it adds", "The WPUD weather ran two seconds long today. Nobody has said why. One lawn on Maple Street is reported to be a little wetter than it needs to be, right about where a person might stand."]},
	"room6": {"clue": [2, [["Norb", "A camera. But it's not pointed at the sky. It's pointed at the door. There's a clapperboard. \"NORB AND BRAD. SCENE ONE. TAKE FORTY.\""], ["Brad", "Dude. Where are the tenders?"], ["Norb", "Who's playing ME, Brad? Why's there a pillow in this coat?"]]],
		"q": ["You BELIEVE. I've GOT this one.", "You're making a MOVIE about us", "You're replacing me with a pillow"], "right": 1, "wrong": ["I mean, yeah. You knew that, man. That's not what this is.", "", "He's only a stand in. He's got no range."],
		"after": [["Brad", "It's a buddy picture. One of them believes, and one of them doesn't. They share a car."], ["Norb", "Who drives?"], ["Brad", "They fight about it. That's act two."], ["Norb", "And how does it end?"], ["Brad", "I don't know, man. I don't have the last scene. I thought maybe we'd... just see."], ["Norb", "..."], ["Norb", "My character wouldn't say \"dude\"."], ["Brad", "That's MY line, dude."]],
		"truth": "Brad's making a movie about two men and a light. I'm played by a pillow. The pillow's very good.",
		"post": ["PILLOW \"BORN TO PLAY\" MAN", "Local film stuck on take forty one", "A picture is being shot in Room 6 of the Restless Inn. It's about friendship, says the director, and also about a car. The maid would like the pillow back."]},
	"hangup": {"clue": [1, [["Earl", "Evening. Is she still on?"], ["Norb", "She's STILL on the other side of the car, sir. What's that you're writing down?"], ["Earl", "The score."]]],
		"q": ["\"You just don't want to go FIRST.\"", "\"This is a CONTEST?\"", "\"Is it still the INTERNET?\""], "right": 1, "wrong": ["Well, no, dear. If I go first, I lose.", "", "I don't know what that is, dear. Is it a kind of net?"],
		"after": [["June", "Eleven thousand and six to eleven thousand and five."], ["Norb", "Who's winning?"], ["June", "I am. He sneezed in 1994. It counts as a hang up."], ["Earl", "It was HAY FEVER, June!"], ["Norb", "What does the winner get?"], ["June", "They get to do the dishes."], ["Norb", "...That's what you get if you lose."], ["June", "He does put them away in the wrong place, dear."]],
		"truth": "It's a fifty three year grudge match. They're one point apart. Neither of them would miss it for the world.",
		"post": ["LOCAL COUPLE GO TO EXTRA TIME", "Sneeze ruling \"stands\"", "A match that began in 1965 has entered its fifty fourth year with one point in it. The referee is a Burdick. Spectators are asked to park facing the other way."]},
	"carton": {"clue": [2, [["Norb", "It's short for \"missing photo\". I KNOW, Gus. I brought one in."], ["Gus", "That was the last lot. This is the new lot."], ["Gus", "Different notice. Same hat. Goes around the back."], ["Norb", "Somebody's drawn a little horse on this one. Just the head."]]],
		"q": ["\"...PHOTO. STILL.\"", "\"...LAST SEEN IN A BASEMENT.\"", "\"...FROM CHESS CLUB. IT'S YOUR MOVE.\""], "right": 2, "wrong": ["No. It's not the photo. I'm on page nineteen. I looked.", "No. They know where I am. They've stopped putting it on milk.", ""],
		"after": [["Norb", "\"MISSING FROM CHESS CLUB: NORBERT PLUNKETT. IT'S YOUR MOVE. NO RUSH. EST. 2001.\""], ["Norb", "..."], ["Norb", "I went to the bathroom. In the middle of a game. And then there was a very interesting poster."], ["Norb", "He's been sitting there for SEVENTEEN YEARS?"], ["Norb", "...Knight to F six. Put THAT on your carton."]],
		"truth": "I'm not missing. I'm thinking. It was my move for seventeen years, and it was a very good one.",
		"post": ["CHESS GAME RESUMES", "\"I'd nearly got up,\" says opponent", "A school chess match that stopped in 2001 has started again, by milk. The next move is expected by the end of the month, or by the date on the lid, whichever's first."]},
	"todd": {"clue": [1, [["Norb", "It's his diary. \"Day 1. They'll NEVER find me.\" Yes. And then he's in the tree. And then it's very moving."], ["Norb", "There's a new page. \"Day 11,500. Doug was here. He brought soup.\""], ["Norb", "\"Day 11,501. DON'T TELL DOUG I SAW HIM.\" ...Doug knows?"]]],
		"q": ["\"It's OVER, Todd. I told you LAST time.\"", "\"Doug's found you. He won't SAY.\"", "\"You're a GHOST. A hungry one.\""], "right": 1, "wrong": ["It can't be over. He's still counting. I can hear him. He does it very quietly.", "", "Ghosts don't get soup. ...Do they?"],
		"after": [["Todd", "He leaves it on the stump. He says, very loud, \"I WONDER WHERE TODD IS.\" And he goes home."], ["Norb", "How long's that been going on?"], ["Todd", "Since 1988."], ["Norb", "And you've never said anything?"], ["Todd", "He's having such a nice time looking."], ["Norb", "..."], ["Norb", "He's a dentist, Todd. Does he ever leave you a toothbrush?"], ["Todd", "Every six months."]],
		"truth": "Doug found Todd in 1988. He's kept on looking, so that Todd could keep on winning. Todd knows. That's FOUR kinds of secret, and one tree.",
		"post": ["SEEKER \"GETTING WARMER\"", "He's said so every Sunday since 1988", "A local dentist was seen in the woods at noon with a thermos, shouting \"NOT IN HERE\" at a tree. He asks the Post to say that he doesn't have a clue. We're saying it."]},
	"crow": {"clue": [1, [["Reginald", "Most agreeable customers, sir. About forty of them. But they haven't been in since the spring."], ["Norb", "Then who's buying them?"], ["Reginald", "A gentleman who doesn't speak, sir. He stands outside with his arms out. One doesn't like to rush him."]]],
		"q": ["It's the CROWS again", "He's buying his own hats", "Gus is LONELY"], "right": 1, "wrong": ["They don't have pockets. I checked. I got pecked.", "", "He's got cows. He's got one that's HIGHER UP than the others."],
		"after": [["Norb", "He's got straw in the mall. There's straw on the bus. There's a bus PASS in his glove."], ["Norb", "He stands in a field all day, being looked at. And one day he thought: I could look nicer."], ["Norb", "..."], ["Norb", "I'm not even frightened. I'm impressed. How do you get up the escalator?"], [null, "flutter"], ["Norb", "He moved. He moved. No. It was wind. It was very well DRESSED wind."]],
		"truth": "The scarecrow does his own shopping. He takes the Number 9. The driver says he's no trouble, and he always gives up his seat.",
		"post": ["SCARECROW SEEN IN MALL", "\"He was just browsing\"", "Shoppers at Pudding Plaza have been asked not to help the tall gentleman by the hats. He knows what he wants. He's a fall. Everything he owns is a fall."]},
	"gasman": {"clue": [2, [["Norb", "There's the notebook, behind the filters. \"GASMAN_DALE.\" I KNOW it's you, Dale."], ["Norb", "Hang on. These ones aren't to me. They're FROM me. \"LONE_TRUTH_54. MAY I ASK AN EXPERT ABOUT GAS?\""], ["Norb", "I never WROTE that."]]],
		"q": ["\"You're GasMan Dale! STILL!\"", "\"You've been asking YOURSELF questions!\"", "\"Somebody's writing in as ME!\""], "right": 1, "wrong": ["I am, son. We did this. You cried. I cried. Marge made a casserole.", "", "Nobody could, Norbert. Nobody's got the stamina."],
		"after": [["Sheriff Buckley", "You had a week off. You had a cold. And there was nothing to answer."], ["Norb", "So you made up another ONE of me?"], ["Sheriff Buckley", "He isn't as good. He says \"please\"."], ["Norb", "What do you tell him?"], ["Sheriff Buckley", "Swamp gas. He took it very well."], ["Norb", "..."], ["Norb", "I'll try not to get a cold, Dale."], ["Sheriff Buckley", "Wear a scarf, son."]],
		"truth": "When I was ill, the Sheriff wrote in as me, so that he'd have somebody to tell it was swamp gas.",
		"post": ["GAS EXPERT CORRECTS SELF", "\"Good question,\" he adds, to himself", "Four thousand replies in, the town's best known gas man has been caught agreeing with himself online. It was very polite. It was the most polite the internet's been in years."]},
	"snooze": {"clue": [0, [["Norb", "Nine minutes. Then the creak on the stairs. It's Mom. It's her minute. It's very nice, and I'm not going to look."], ["Norb", "I looked. It wasn't Mom. It was the cat. He's got a paw on the button."]]],
		"q": ["YOU'RE taking it. It's all right. I know.", "The cat's been pressing snooze", "The BANKS. They came BACK for it."], "right": 1, "wrong": ["I gave it up, hon. My knees. I'm on a different minute now.", "", "They've got their own cat, honey."],
		"after": [["Mom", "Every nine minutes. He puts his paw on it, and he looks at me, and he gets back on your head."], ["Norb", "So how long have I been sleeping in?"], ["Mom", "How old's the cat?"], ["Norb", "He's eleven."], ["Mom", "Well, then."], ["Norb", "..."], ["Norb", "He's a genius. He's the only one in this house who gets things done."]],
		"truth": "I don't oversleep. I'm held. By an animal. With a very clear idea of what time breakfast isn't.",
		"post": ["CAT IN CHARGE OF TIME", "Nine minutes, \"and not a minute more\"", "A Maple Street cat has been running one man's mornings for eleven years. Asked for a comment, he sat on our notebook. He's sitting on it now."]},
	"contest": {"clue": [2, [["Norb", "Crumbs. They go under the tablecloth. It's the raccoons. It's one each. It's lovely."], ["Norb", "...There's nobody under here. There's a tiny sign. \"ON STRIKE.\" It's got a paw on it."]]],
		"q": ["There's RACCOONS under the table. Hello, RACCOONS.", "There are TWO of you. I've waited a year to say that.", "You had to eat them"], "right": 2, "wrong": ["There aren't, Norbert. That's the trouble.", "There's barely one of me, Norbert. Not today.", ""],
		"after": [["Carl, fair", "They wanted a dip. I said there wasn't time for a dip. They walked out, in a line."], ["Norb", "So you ate SIXTY TWO?"], ["Carl, fair", "I'm a vegetarian. I ate four. I've put the rest in my cardigan."], ["Norb", "...That's why you're sitting like that."], ["Carl, fair", "Don't hug me, Norbert."], ["Norb", "I wasn't going to."], ["Carl, fair", "I'm just telling everybody."]],
		"truth": "The raccoons went on strike, over a dip. Carl's got fifty eight tenders in his cardigan. He's asked for a coat hanger and some privacy.",
		"post": ["CHAMPION HELPED TO CAR", "\"He crunched,\" says witness", "Carl has kept his title, and is walking carefully. Talks with the raccoons go on tonight, by the trash cans. It's understood they'll settle for ranch."]},
	"spook": {"clue": [1, [["Norb", "\"LOVELY VIEW OF THE SCREAMING.\" It's the ones from the suburbs. I know them. I've got a photo with them."], ["Norb", "There's a new one. \"WE CAME FOR THE WEEKEND. THAT WAS IN MARCH. WE HAVE PAINTED THE HALL.\""]]],
		"q": ["You're on vacation. Aaagh. There. I've screamed.", "You've MOVED IN", "You're really GHOSTS this time"], "right": 1, "wrong": ["NO. THAT WAS A LOVELY SCREAM. BUT NO.", "", "WE ARE NOT DEAD. WE ARE FROM OUT OF TOWN. IT IS DIFFERENT."],
		"after": [["Gleeb", "WE HAVE A MAILBOX NOW. WE HAVE A LIBRARY CARD."], ["Norb", "But you were FRIGHTENED of this town."], ["Sploosh", "YES. THEY ASKED HOW WE WERE. EVERY DAY. AND ONE DAY WE TOLD THEM."], ["Norb", "What happened?"], ["Sploosh", "THERE WAS A PIE."], ["Norb", "..."], ["Norb", "It's always a pie."]],
		"truth": "They came for a weekend, and somebody was nice to them, and now they've painted the hall. That's the most frightening thing that's ever happened in that house.",
		"post": ["HAUNTED HOUSE NOW JUST A HOUSE", "\"We like the ceiling,\" say residents", "The fair has lost its scariest ride to a couple who only wanted somewhere quiet. Visitors may still go around, if they take their shoes off, and ask about the hall."]},
	"star": {"clue": [1, [["Norb", "I need the star again. I know, the asterisk. July, 1984. It was Mom. It was me."], ["Ms. Quill", "That was the old star, Mr. Plunkett. It fell off in the spring. This one's new. Second drawer."], ["Norb", "\"DINER OWNER SEEN ON LADDER WITH GLITTER.\" ...GLITTER?"]]],
		"q": ["It's my mother. And technically me.", "It's a REAL star. It FELL.", "It's a GOLD star. It's for being good."], "right": 2, "wrong": ["We took that one down, sugar. She's paid it off.", "It's from the craft store, hon. It fell off a shelf.", ""],
		"after": [["Wanda", "The health man gave us ten out of ten. First time ever. He said it was the coleslaw."], ["Norb", "So you put up a star."], ["Wanda", "I never got one at school, sugar. I thought, well, I've got a ladder."], ["Norb", "..."], ["Norb", "It's a bit crooked."], ["Wanda", "I know it is."], ["Norb", "Leave it. It's excellent."]],
		"truth": "It isn't hiding anything. Wanda gave herself a gold star. She'd waited forty years for somebody else to do it.",
		"post": ["DINER GETS STAR", "\"I bought it myself,\" says owner", "The Greasy Comet is now a one star restaurant. The owner's very proud, and nobody's going to explain it to her. The coleslaw's been asked to stay humble."]},
	"santa": {"clue": [1, [["Norb", "Every name in town, checked off. And mine. CHECKED. We did this. I asked for batteries."], ["Norb", "But there's a new list. It's very short. It's got one name on it. \"NICK.\" Who's Nick?"]]],
		"q": ["You're waiting for ME. I'm right here.", "You're waiting for your turn", "You're STUCK. It's the CHAIR, isn't it?"], "right": 1, "wrong": ["Ho ho. You've had yours, kid. Twice, if you count the crying.", "", "A bit. But that's never been the reason."],
		"after": [["Santa", "Forty years, I've asked everybody what they want. You notice something about that?"], ["Norb", "...Nobody's ever asked you."], ["Santa", "It's not a complaint. It's a big chair. It only faces the one way."], ["Norb", "Get up. Come on. Stand over there. I'm sitting down."], [null, "clunk"], ["Norb", "Ho. ...Ho. What do you want for Christmas, Nick?"], ["Santa", "...Slippers."], ["Norb", "What kind?"], ["Santa", "...The kind with a back."]],
		"truth": "Santa wanted slippers. Tartan. With a back on them. He'd been waiting since 1993 for somebody to ask.",
		"post": ["SANTA ASKED", "\"Tartan,\" he said, and had to sit down", "The town's Santa has been given a pair of slippers by a man in a trilby, who then tried to get down the chimney of a cardboard house. Nobody was hurt. The house was."]},
	"hoa": {"clue": [2, [["Norb", "Every garden in town, from below. It's the roots. It's the carrot. I've TALKED to Ida about the carrot."], ["Norb", "This is new, though. All the fines have been crossed out. And there's a big red circle, round our house. \"WINNER?\""]]],
		"q": ["\"It's the ROOTS. I brought CLIPPERS.\"", "\"You're going to INVADE. You've picked our LAWN.\"", "\"It's a GARDEN SHOW.\""], "right": 2, "wrong": ["They're much better, dear. We can stand up in the hall.", "We'd never. Have you SEEN your lawn?", ""],
		"after": [["Marjorie", "Best Underside. We do it every year. It's usually the library."], ["Norb", "And we've won?"], ["Marjorie", "That stain. Where you spilled something. It's come through as a sort of a sunset."], ["Norb", "That was a Mountain Fizz, and most of a chili."], ["Marjorie", "People bring folding chairs, Mr. Plunkett. There's a man who paints it."], ["Norb", "..."], ["Norb", "Should I spill another one?"], ["Marjorie", "A little to the left."]],
		"truth": "From below, our lawn's the most beautiful thing in town. Nobody up here will ever see it. I've started watering it with soda.",
		"post": ["WORST LAWN WINS PRIZE", "Judges \"looked at it the other way up\"", "A brown patch on Maple Street has been given a ribbon, in the mail, with no stamp and some soil. The owners have been told not to mow. They hadn't been going to."]},
	"chain": {"clue": [3, [["Ms. Quill", "The Carol letter. Yes. Your wizard, 1998. We've been through this, Mr. Plunkett."], ["Norb", "Then why's it going around again?"], ["Ms. Quill", "It isn't. That's the reply."], ["Norb", "...The WHAT?"]]],
		"q": ["\"It was me. I started it. AGAIN.\"", "\"Carol's REAL. She wrote BACK.\"", "\"You're Carol. You've ALWAYS been Carol.\""], "right": 1, "wrong": ["You started the first one, sweetie. This one came with a stamp on it.", "", "I'm a Barb, hon. It's on the trophies."],
		"after": [["Mom", "She's a lady in Nebraska. It took a while to get to her. She's on the slow internet."], ["Norb", "What does she say?"], ["Mom", "\"Dear Norbert. I'm not disappointed in you at all. I'm sorry this is late. Nobody'd ever put me in a letter before.\""], ["Norb", "..."], ["Norb", "I made her up."], ["Mom", "Well. She's sent a photo of her dog."], ["Norb", "...What's the dog called?"], ["Mom", "Forward."]],
		"truth": "There's a real Carol. She got it in the end. She isn't disappointed. She's got a dog called Forward.",
		"post": ["CAROL FOUND", "\"I check my email on Thursdays\"", "The lady at the end of a very long chain has written to thank everybody. She'd like it known that she's never haunted anybody, and that her toaster went, too."]},
	"socks": {"clue": [0, [["Norb", "Left socks. All of them. They've got names, and they've been picked up. It's very moving. I moved last time."], ["Norb", "Hold on. There's gaps. Cedric's gone. There's only his tag."], ["Norb", "\"CEDRIC. SETTLED IN NICELY.\""]]],
		"q": ["You felt SORRY for them. I've still got the lump.", "You're finding them new homes", "The giant FOOT. It's BACK ON."], "right": 1, "wrong": ["We did! That was the first part! There's a second part!", "", "We ran out of ankle."],
		"after": [["Vleem", "They go to people with one cold foot! We do INTERVIEWS!"], ["Norb", "...That's why there's a sock in my drawer I've never seen before."], ["Vleem", "That's CEDRIC! Is he happy?"], ["Norb", "He's got a hole in him."], ["Vleem", "He's always had that! It's on his FORM!"], ["Norb", "..."], ["Norb", "I'm wearing him now. He's doing very well."], ["Vleem", "Could we have a photo? For the wall?"], [null, "camera"]],
		"truth": "The odd sock in your drawer isn't what's left. He's just moved in. Be nice to him. He's a bit shy.", "post": ["ODD SOCKS \"CHOSE YOU\"", "Do not try to find his brother, say experts", "Anybody who finds a sock they don't remember buying is asked to make it welcome. It may be quiet at first. Do not put it in with the towels."]}}

## Somebody he's done all this with before. Once each, every time around.
const AGAIN := {
	"Mom": [["Norb", "Mother. Have we had this conversation?"], ["Mom", "Every day since you were four, hon."], ["Norb", "No. THIS one. I say \"every day\", and then you say... meatloaf."], ["Mom", "I was going to say it's meatloaf."], ["Norb", "I'm a PROPHET."]],
	"Wanda": [["Norb", "You're about to ask if I want coffee."], ["Wanda", "You want coffee, hon?"], ["Norb", "How do I know these things?"], ["Wanda", "It's a diner."]],
	"Sheriff Buckley": [["Norb", "Dale. I've lived this day before. All of it. There were aliens."], ["Sheriff Buckley", "Gas."], ["Norb", "You said that LAST time!"], ["Sheriff Buckley", "Then I'm consistent. That's all folks want in a sheriff."]],
	"Mrs. Hendershot": [["Norb", "Check your notebook, Ida. Have I been here before?"], ["Mrs. Hendershot", "4:12 PM. \"Norbert asks if he's been here before.\" That's now, dear."], ["Norb", "And the one ABOVE it?"], ["Mrs. Hendershot", "\"4:12 PM. Norbert will ask if he's been here before.\" I like to get ahead."]],
	"Kiran": [["Norb", "Do you ever feel like you've done all this already?"], ["Kiran", "I work retail, man."], ["Norb", "But you're in a loop."], ["Kiran", "I get a discount in it."]],
	"Ms. Quill": [["Norb", "Have you got a book on doing everything twice?"], ["Ms. Quill", "Yes. You've had it out before."], ["Norb", "...When?"], ["Ms. Quill", "Twice."]],
	"Dot": [["Norb", "I've already bought this can. In my mind."], ["Dot", "Then you've already paid for it."], ["Norb", "...Yes."], ["Dot", "In your mind."], ["Norb", "I'll get my wallet."]],
	"Brad": [["Norb", "Brad. Have we ever been on the same side?"], ["Brad", "Bro. I had a dream like that."], ["Norb", "Was I in a cape?"], ["Brad", "You're ALWAYS in a cape, bro."]],
	"Gus": [["Norb", "Your cows. Are they stacked yet?"], ["Gus", "Not till Tuesday."], ["Norb", "How do you know they'll be stacked on Tuesday?"], ["Gus", "How do you?"]],
	"Regular Steve": [["Norb", "Steve. I KNOW about you."], ["Regular Steve", "I AM A REGULAR MAN. I HAVE A LAMP."], ["Norb", "I know. It's all right. We've done this bit."], ["Regular Steve", "WAS I CONVINCING?"], ["Norb", "...You were GREAT, Steve."]],
	"Tammy": [["Norb", "I remember this chicken."], ["Tammy", "Everybody does, hon. That's the paprika."]],
	"Lonesome Lou": [["Norb", "Lou, have you ever played the same day twice?"], ["Lonesome Lou", "Son, I've played the same RECORD since 1983."]],
	"Carl": [["Norb", "I'm going to miss the windmill. By four inches. To the left."], ["Carl", "You haven't picked up a club."], ["Norb", "I don't NEED to."]],
	"Desmond": [["Norb", "We've met, haven't we?"], ["Desmond", "You'd know, sir. You've got a very complete website."]]}

## What's stayed with him, from the way chapter nine came out last time.
const LAST := {
	"truth": "I've got a feeling I told somebody something. EVERYBODY. And they all said \"nice hat\".",
	"hoax": "I've got a feeling I told a lie once. ONE. My mustache has never recovered.",
	"camera": "I keep wanting to open a box. I don't know what box. I looked in the fridge. It wasn't that box.",
	"dark": "I keep looking at the plugs. I want to pull one out. A big one."}
## The first time he's somewhere, this time around.
const BACK_AT := {"pudding": "Eleven steps to the mailbox. I didn't count. I just knew.", "farm": "There's going to be a cow on another cow. Any minute. I'm not going to act surprised.", "ship": "Ah. The corridor. I'll want the second door. I'll take the FIRST one, so they don't suspect.", "home": "Last time I cried here. I've brought a napkin.", "mall": "I know where Santa is. I know what he wants. I've got batteries.",
	"east": "Route 9. The fork's still looking at me.", "hill": "I can hear the accordion. I've had it in my head for a year.", "lake": "It's bug o'clock. It was bug o'clock LAST time.", "fair": "The corn dog's on the left. The regret's on the right.", "under": "It's 3:33. It's going to stay 3:33. Don't wait up for it.", "zib": "This room smells like MY room. I said that last time, too.", "con": "I've still got the sticker. Nobody's going to ask to see the sticker."}

static var _was := {} # each of the cases he's looked at, as they are this time


# ================================================================ starting again

static func rows(g: Game) -> Array:
	if not G.saved().get("flags", {}).get("after_in", false): return []
	return [["Again, from the top", _ask.bind(g), 0, "Start over with your hats, skills, money and finds. The cases are new again."]]


static func _ask(g: Game) -> void:
	var shut := g._shut
	g.ui.over.add_child(Mini.Menu.new({"head": "AGAIN, FROM THE TOP", "sub": "The game you finished stays as it is, under \"Saved games\".", "back": shut, "rows": [
		["He's done this before", func() -> void:
			shut.call()
			Otherwise.pick(g, _go.bind(g))], ["Not now", shut]]}))


## `way` is what's different about it (plus_more.gd).
static func _go(way: String, g: Game) -> void:
	g._shut()
	var was := G.saved()
	var n := Saves.spare("story")
	if n == 0:
		g.full()
		return
	G.wipe()
	if await g._form():
		Saves.take("story", n)
		begin(was)
		G.extra.plus["way"] = way
		g._from_title()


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
	for k: String in BOXES + Extras.lists("KEEPS"):
		if x.has(k):
			G.extra[k] = x[k].duplicate(true)
			for t: String in LEFT.get(k, []): G.extra[k].erase(t)
	for k: String in SOME:
		for t: String in SOME[k]:
			if x.get(k, {}).has(t): Extras.box(k)[t] = x[k][t].duplicate(true) if x[k][t] is Dictionary or x[k][t] is Array else x[k][t]
	var told: Dictionary = x.get("pace", {}).get("told", {}).duplicate() # he isn't told twice, except that there's a chapter
	for k: String in Pace.NEWS:
		if Pace.NEWS[k].has("case"): told.erase(k)
	Extras.box("pace")["told"] = told
	if G.extra.get("forum", {}).has("told"): G.extra.forum["told"] = 0.0 # the online game waits a few minutes from then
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
		for f: String in ["hint", "talk", "q", "right", "wrong", "after", "truth", "end"]:
			if m.has(f): n[f] = m[f]
		n.stops = c.stops.filter(func(q: Dictionary) -> bool: return not q.has("once")) # a stop that only fits the first answer
		var s: Dictionary = c.stops[m.clue[0]].duplicate()
		if s.has("turn"): # it's all in what he works out there, and he's worked it out
			for f: String in ["mini", "play", "then"]: s.erase(f)
		s["then" if s.has("then") else "talk"] = m.clue[1]
		n.stops[m.clue[0]] = s
		if m.has("besides"): # something else that was said there wouldn't be true any more
			n.stops[m.besides[0]] = c.stops[m.besides[0]].duplicate()
			n.stops[m.besides[0]]["talk"] = m.besides[1]
		n.erase("doubt")
		n.erase("encore")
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
	await s.say("Norb", ["\"%s\". I KNOW this one." % c.title, "Hold on. I've closed this. I've got the file.", "This again? I can see the ending from here.", "\"%s\". It's coming back to me. It's coming back in the wrong order." % c.title][absi(str(c.id).hash()) % 4])
	s.right = 0
	var i := await g.ask(["Do it properly, clue by clue", "Skip to the end. He remembers."])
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
		g.talk(([["Norb", "..."], ["Norb", "I've sat in this chair before."], ["Norb", "I mean, I've ALWAYS sat in this chair. But I've sat in it like this. In this order."],
			["Norb", "There's going to be a light. Then a cow. Then I'm going to lose my pants. I'd better put on GOOD ones."]] if times() == 2 else [["Norb", "Time number %d. I'm not even going to stand up till it gets interesting." % times()], ["Norb", "...It's a very good chair. I'll say that every time."]]) + ([["Norb", last]] if last != "" else []))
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
	G.extra["badges"] = {"won": {"fj": {"hands": true}}, "run": {"of": "fj"}}
	G.extra["shop"] = {"lots": 2, "lots_at": 9000.0}
	G.extra["concon"] = {"best": {"panel": 0.9}, "open": true, "wins": 3}
	G.extra["pace"] = {"new": true, "told": {"shop": 1, "ch7": 1}}
	G.extra["purse"] = {"cash": 40, "earned": 90}
	G.extra["comics"] = {"own": {"cap1": 1}, "until": 90000.0, "s_until": 90000.0}
	G.extra["derby"] = {"open": true, "firsts": 3}
	G.save(true)
	var was := G.saved()
	for n in 2:
		G.wipe()
		begin(was)
		if times() != n + 2 or G.points != 12 or "sleuthfedora" not in G.owned or not G.looked.has("medal_pie") or G.looked.has("chat_Mom_0") or not G.extra.has("mint") or G.extra.snacks != {"made": {"a": 1.0}} or not G.cases.is_empty(): push_error("ROBOT FAILED what he kept: %s" % G.extra)
		Extras.box("pace")["new"] = true # as it is from the first step
		if G.extra.concon != {"best": {"panel": 0.9}} or G.extra.pace.told != {"shop": 1.0} or Pace.new_game() or not Pace.open("lair"): push_error("ROBOT FAILED what he's had already: %s %s" % [G.extra.concon, G.extra.pace])
		if Badges.total() != 1 or G.extra.badges.has("run") or G.extra.shop.has("lots_at"): push_error("ROBOT FAILED badges and auctions: %s %s" % [G.extra.badges, G.extra.shop])
		if Purse.cash() != 40 or G.extra.comics != {"own": {"cap1": 1.0}} or G.extra.derby != {"firsts": 3.0}: push_error("ROBOT FAILED his money, his comics and his cart: %s %s %s" % [G.extra.purse, G.extra.comics, G.extra.derby])
		was = JSON.parse_string(JSON.stringify({"owned": G.owned, "skills": G.skills, "points": G.points, "looked": G.looked, "extra": G.extra, "choices": {"ending": "truth", "endings": ["truth"]}}))
	G.extra.plus.n = 2
	for c: Dictionary in Cases.LIST:
		var m := Cases.find(c.id)
		if not m.has("q"): continue
		if m.wrong[m.right] != "" or m.q.size() != m.wrong.size() or m.wrong.count("") != 1: push_error("ROBOT FAILED the answers to " + c.id)
		if not changed(c.id) and m.q[m.right] != c.q[c.right]: push_error("ROBOT FAILED the wrong answer's right: " + c.id)
	G.flags["files"] = true
	Blocking.anywhere = true # he's in his basement for all of these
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

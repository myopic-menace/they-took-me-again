class_name Debate
## "Well, actually." A duel of words, with anybody in town who'll stand still for it. They do one of four things, and it's written
## over their head before they do it. He has four answers: one of them is right for it, and three in the right order are a combo.
## Whoever runs out first has lost: they've got patience, and he's got dignity.

const SIGH := 0
const WELL := 1
const NOTE := 2
const HAT := 3
const MOVES := [["SIGH", "+2 breath. The next \"well\" hits harder"], ["WELL, ACTUALLY", "2 breath. The big one"], ["FOOTNOTE", "1 breath. Makes everything after it sharper"], ["TIP THE HAT", "Dignity. Takes the edge off anything"]]
const KEYS := ["g_left", "g_up", "g_right", "g_down"]
const LETTER := ["S", "W", "F", "H"]

## What they can do: [what's over their head, what beats it, how much it hurts, how to see it coming]
const DOES := {
	"ask": ["ASKING A QUESTION", NOTE, 3],
	"story": ["TELLING A STORY", WELL, 2],
	"shrug": ["SHRUGGING", SIGH, 1],
	"dig": ["GETTING PERSONAL", HAT, 5],
	"yep": ["AGREEING WITH YOU", HAT, 0], # the hardest one there is
}

## Three in a row: [id, the three, its name, what it does in a few words, damage, dignity, breath, extra footnotes]
const COMBOS := [
	["prof", [SIGH, SIGH, WELL], "THE DISAPPOINTED PROFESSOR", 5, 0, 0, 0, ["I'm not angry, class. I'm just TALLER than this.", "I expected more. I always do. It's a CURSE."]],
	["peer", [NOTE, NOTE, WELL], "PEER REVIEWED", 5, 0, 0, 0, ["It's been reviewed by my peers. There's one. He's me.", "Two sources. They cite each OTHER. It's airtight."]],
	["gent", [HAT, SIGH, WELL], "THE GENTLEMAN'S CORRECTION", 4, 1, 1, 0, ["Forgive me. No, STAY there. Forgive me from there.", "With respect. And then without."]],
	["ibid", [NOTE, SIGH, NOTE], "IBID.", 3, 0, 1, 1, ["See above. See WAY above.", "Ibid. That's Latin. It means \"as I SAID\"."]],
	["brim", [HAT, HAT, SIGH], "THE LONG BRIM", 2, 4, 0, 0, ["*lowers the brim, slowly, for eleven seconds*", "You can't see my eyes now. IMAGINE them."]],
	["finish", [WELL, SIGH, WELL], "LET ME FINISH", 6, 0, 0, 0, ["I wasn't DONE. I'm never DONE.", "That was a COMMA you heard."]],
	["app", [NOTE, HAT, NOTE], "SEE APPENDIX B", 4, 1, 0, 0, ["It's in the appendix. The appendix is in my other pants.", "Appendix B. A was a drawing."]],
	["www", [WELL, WELL, WELL], "WELL, WELL, WELL", 9, 0, 0, 0, ["Well. WELL. And furthermore: WELL.", "Three wells. That's a WATER supply."]],
]
const FULL := 6 # as much breath as he can hold

## What he says when there's nothing better: for each of the four answers.
const HIS := [
	["*sighs, through the nose*", "*sighs, and looks at a wall as if it would understand*", "Hhhhhh.", "*takes off his glasses. Breathes on them. Puts them back on. Sighs.*", "Oh, boy. Oh, BOY.", "*sighs in two parts, with a gap in the middle for effect*"],
	["Well, ACTUALLY, it's the opposite of that.", "Well, ACTUALLY, I've got a binder on this.", "Well, ACTUALLY, that's a common mistake. Among the COMMON.", "Well, ACTUALLY, I think you'll find that you won't find that.", "Well, ACTUALLY, it's pronounced the way I pronounce it.", "Well, ACTUALLY. (That's the whole point. Think about it.)"],
	["As I wrote in 2011, in a comment.", "Source: a pamphlet. It was LAMINATED.", "Footnote: I was there. Footnote to that: near there.", "It's in the encyclopedia. Volume M. We've only GOT volume M.", "Page 212. Paragraph four. The bit I underlined.", "Citation: a man on the bus. He had a BADGE."],
	["*tips the hat*", "*tips the hat, two inches. That's one more than you'd give a STRANGER*", "I'll allow it.", "M'opponent.", "*tips the hat. Something falls out. Nobody mentions it.*", "Let us remain civil. I'LL go first."],
]
const WHEEZE := ["Well, ac... hhh. Hang on. HANG on.", "Well... I need to sit DOWN.", "Well, actu... *cough* ...it's the DUST."]
const UM := ["Um.", "...I had it. I HAD it.", "The point is. The POINT is.", "Don't tell me. Don't TELL me."]

## Who's got what in them. of: how often they ask, tell, shrug and dig. "has" is the thing about arguing with them.
const PEOPLE := {
	"Mom": {"patience": 22, "of": [3, 3, 2, 2], "way": "feeds", "note": "Keeps handing him food",
		"ask": ["Is that what you think, sweetie?", "And have you got a clean shirt on under that?", "Do you want to have this talk sitting down, hon?"],
		"story": ["You said that when you were six. You were stood in the same spot.", "Carol's boy used to argue. He's in Denver now.", "Your grandmother had a hat like that. It was on a lamp."],
		"shrug": ["Well, that's lovely.", "If you say so, hon.", "Mm hm. Lift your feet."],
		"dig": ["I've seen you cry at a mattress commercial.", "You still can't do your own top button.", "I know what you wrote in the Christmas letter, Norbert."],
		"topics": [
			{"it": "WHETHER MEATLOAF IS A LOAF", "says": "It's got \"loaf\" in it, hon. I put it there.", "well": ["Well, ACTUALLY, a loaf RISES. That's never risen. That's STAYED.", "Well, ACTUALLY, if meat can be a loaf, then bread can be a STEAK."], "note": ["A loaf: see BREAD. Bread: see NOT THIS.", "I've sliced both. One of them slices BACK."],
				"won": "All right, sweetie. It's a meat brick. Do you want the end piece?", "lost": "It's a loaf, hon. It's in a loaf pan. Eat up."},
			{"it": "HOW MANY SOCKS IS ENOUGH", "says": "You've got eleven, Norbert. It isn't even an even number.", "well": ["Well, ACTUALLY, eleven's prime. Nobody can divide my SOCKS.", "Well, ACTUALLY, a sock's only dirty if somebody LOOKS at it."], "note": ["A soldier carries four. I'm carrying ELEVEN. Do the math on who's braver.", "The left ones outlive the right ones. It's DOCUMENTED."],
				"won": "Well, you've clearly thought about it. That's more than the socks have had.", "lost": "I've put them in the wash, hon. All of them. While you were talking."}]},
	"Sheriff Buckley": {"patience": 18, "of": [1, 2, 5, 1], "way": "gas", "note": "His shrugs give him patience back",
		"ask": ["You got a form for that, son?", "Is this about the toenails?"], "story": ["Had a fella in here once who was right. It didn't help him.", "My first week, somebody reported the Moon. It was you."],
		"shrug": ["Swamp gas.", "Could be gas.", "I'd call that gas-adjacent.", "Yep. That'll be the gas."], "dig": ["Your mother's got my number, son. My HOME number.", "I've got a drawer with your name on it. It's the big one."],
		"topics": [
			{"it": "WHETHER SWAMP GAS NEEDS A SWAMP", "says": "It doesn't have to be a wet swamp, son. There's dry ones.", "well": ["Well, ACTUALLY, a dry swamp's a FIELD. You've been blaming a FIELD.", "Well, ACTUALLY, we've got no swamp. You've been to the end of the road. It's a SIGN and then OHIO."], "note": ["Nearest swamp: 41 miles. Nearest gas: Pump two.", "Swamp gas is mostly methane. So's Gus's north field. Did Gus FLY?"],
				"won": "All right. We don't have a swamp. ...I'll put in for one.", "lost": "It's called drift, son. It blew in. Mind the step."},
			{"it": "WHAT COUNTS AS AN EMERGENCY", "says": "\"A noise that stopped\" isn't one, Norbert.", "well": ["Well, ACTUALLY, that's the WORST kind. Something was making it. Now it's LISTENING.", "Well, ACTUALLY, it's 911, not \"911 IF YOU'RE BUSY\"."], "note": ["I called at 3:02. By 3:04 it was even QUIETER.", "Emergency: from the Latin. It means \"to come out\". Something DID."],
				"won": "Fine. You can have one noise a week. I'm writing \"noise\" on the calendar.", "lost": "Son, the refrigerator's allowed to stop. That's how it rests."}]},
	"Mrs. Hendershot": {"patience": 18, "of": [3, 3, 1, 2], "way": "diary", "note": "Her diary cancels a footnote now and then",
		"ask": ["At what time was that, dear? I'll check.", "And were you wearing trousers?"], "story": ["In 1983, a man leaned on that fence. He's never been back.", "I had a budgerigar who made the same point. Better."],
		"shrug": ["Noted, dear.", "I've put \"mumbled\"."], "dig": ["2:14 AM, Norbert. The dressing gown. The bin. Shall I go on?", "I've seen you wave at a car that wasn't waving at you.", "You sang, on the fourth. To the hedge."],
		"topics": [
			{"it": "WHOSE HEDGE IT IS", "says": "The trunk's on my side, dear. The rest is visiting.", "well": ["Well, ACTUALLY, a hedge belongs to whoever's hiding in it. That's ME.", "Well, ACTUALLY, it leans toward US. It's made its CHOICE."], "note": ["Survey of 1961: \"hedge, mutual\". MUTUAL.", "I've got a leaf in my pocket. It doesn't have your NAME on it."],
				"won": "Then you'll be the one trimming it. I've got the shears here, dear. I've had them behind my back.", "lost": "I planted it the day your mother moved in, dear. I've got the receipt. It says \"tall\"."},
			{"it": "WHETHER WATCHING IS SNOOPING", "says": "I sit by my own window. If things go past it, that's their business.", "well": ["Well, ACTUALLY, you've got a second pair of binoculars. For GUESTS.", "Well, ACTUALLY, when I do it, it's RESEARCH. There's a hat involved."], "note": ["Snoop: from the Dutch. \"To eat on the sly.\" You had a BISCUIT, Hendershot.", "I counted. The curtain moved eleven times. There wasn't any WIND."],
				"won": "Very well. I snoop. I'm extremely good at it. You've a tender in your beard, from Tuesday.", "lost": "Snooping's when you hide it, dear. I wave."}]},
	"Ms. Quill": {"patience": 18, "of": [4, 2, 1, 2], "way": "shush", "note": "Won't stand for two \"wells\" in a row",
		"ask": ["Which edition, Mr. Plunkett?", "And did you finish the book, or only the cover?", "Could you say that again, as a sentence?"], "story": ["A man argued with me in 2004. He's still in Biography.", "There's a book about that. You're sitting on it."],
		"shrug": ["Shh.", "Mm. It's a view."], "dig": ["You spelled \"evidence\" with two Vs. On the poster.", "Page 88. Ranch dressing. I know it was you.", "You've had the large print edition since March. We don't mind."],
		"topics": [
			{"it": "WHERE THE UFO BOOKS GO", "says": "Fiction, Mr. Plunkett. Between trolls and used cars.", "well": ["Well, ACTUALLY, they belong in TRAVEL.", "Well, ACTUALLY, I moved them to Biography myself. Some of them are about FRIENDS."], "note": ["Dewey put it at 001.9. \"Mysteries.\" That's right next to KNOWLEDGE.", "The author has a PHOTO on the back. Would a liar have a photo?"],
				"won": "001.9. ...That's correct. I'd like you to know how much I dislike this.", "lost": "When one lands and applies for a card, I'll move them."},
			{"it": "WHETHER A BOOKMARK CAN BE FOOD", "says": "It was a chicken tender, Mr. Plunkett. In an atlas.", "well": ["Well, ACTUALLY, it's flat, it's dry, and it kept my PLACE.", "Well, ACTUALLY, monks used bacon. PROBABLY."], "note": ["Corners get folded. Ribbons get lost. Nobody forgets a TENDER.", "It was in Belgium. It's STILL in Belgium. That's what a bookmark DOES."],
				"won": "I'll concede that it marked the page. All the way through to Portugal.", "lost": "The library's position is \"no gravy\", Mr. Plunkett. It's on the door. You're why it's on the door."}]},
	"Kiran": {"patience": 16, "of": [3, 2, 3, 1], "way": "hurry", "note": "He's on his break. Less time to answer",
		"ask": ["Is this about a refund, man?", "Do you want it in a bag?", "Did you try turning it off?"], "story": ["Guy yesterday said the same thing. About a toaster.", "My manager tried to win one of these. He's in lawn care now."],
		"shrug": ["Cool, cool.", "I just work here, man.", "Store policy."], "dig": ["You waved at the security monitor for ten minutes. That's you, man. That's a camera.", "Your loyalty card's got a loyalty card."],
		"topics": [
			{"it": "WHETHER TAPE SOUNDS BETTER", "says": "It hisses, man. That's the tape telling you to stop.", "well": ["Well, ACTUALLY, the hiss is the ROOM. It's the only honest instrument.", "Well, ACTUALLY, you can fix a tape with a PENCIL. Try that on a cloud."], "note": ["I've got the same song on both. On tape, it's LONGER.", "Side B exists. Name another thing with a Side B. PANTS don't count."],
				"won": "Okay, the pencil thing's pretty good. I'll give you the pencil thing.", "lost": "We sell those now as \"vintage\", man. They're in the gift section. Next to the mugs."},
			{"it": "WHAT \"WATERPROOF\" MEANS", "says": "It means splashes, man. You took it in the lake.", "well": ["Well, ACTUALLY, \"proof\" means PROOF. I PROVED it. It's in the lake.", "Well, ACTUALLY, a lake's only a splash that hasn't FINISHED."], "note": ["The box shows a FISH, Kiran. What's the fish for?", "Page two: \"suitable for all weather\". I was under some WEATHER."],
				"won": "The fish. Yeah. I've always wondered about the fish. Here, take a new one.", "lost": "That's the logo, man. The company's called Trout."}]},
	"Wanda": {"patience": 19, "of": [2, 4, 1, 2], "way": "yep", "note": "She'll agree with you if you aren't careful",
		"ask": ["You want gravy on that point, sugar?", "Who's been telling you that, hon?"], "story": ["My second husband argued like that. My third one didn't.", "Had a trucker cry on that stool. Same subject.", "There was a man who only ate beige. We buried him in a cream suit."],
		"shrug": ["Order's up.", "Mm. Pass me that cloth."], "dig": ["You asked for the kids' menu, sugar. Last Tuesday. You did the maze.", "I cut your pancakes up. I've never charged for it."], "yep": ["You know what, sugar? You're right.", "I was just saying that to Dot."],
		"topics": [
			{"it": "WHETHER A TENDER IS A NUGGET", "says": "Same bird, sugar. One's had a longer day.", "well": ["Well, ACTUALLY, a nugget's a SHAPE. A tender's a CALLING.", "Well, ACTUALLY, you can't dip a nugget with DIGNITY. Your fingers go in."], "note": ["The Code of Honor, article one. I WROTE article one.", "A tender has a front and a back. Look at a nugget. Which way's it GOING?"],
				"won": "A calling. ...I'm putting that on the menu, sugar. You're not getting paid for it.", "lost": "I make them both out of the same bucket, hon. I've seen the bucket."},
			{"it": "HOW LONG YOU CAN SIT WITH ONE COFFEE", "says": "Till it's a different temperature than the room, sugar. That was Wednesday.", "well": ["Well, ACTUALLY, I'm not sitting WITH it. We're both just HERE.", "Well, ACTUALLY, I bought the coffee. The stool came FREE. I'm using the free part."], "note": ["The sign says \"Sit as long as you like\". It doesn't say who \"you\" IS. It's ME.", "The record's six hours, ten minutes. There's a plaque. I MADE the plaque."],
				"won": "You keep the stool, hon. I'd only have to look at the wall.", "lost": "I've been topping it up, sugar. You've had fourteen. That's why you're talking like this."}]},
	"Dot": {"patience": 13, "of": [3, 0, 3, 2], "way": "short", "note": "Hardly any patience, and she hits hard",
		"ask": ["Why?", "That it?", "You buying gas?"], "story": ["Knew a guy. Same."], "shrug": ["Nope.", "Pump's free.", "Uh huh."], "dig": ["You drive a mower, hon.", "You called me about a squeak. It was your shoe.", "Hat's on backwards."],
		"topics": [
			{"it": "HOW TO CHECK OIL", "says": "Stick. Look. Done.", "well": ["Well, ACTUALLY, the stick only tells you what the oil WANTS you to know.", "Well, ACTUALLY, you've got to let it settle. For a WEEK. In the DARK."], "note": ["The manual's got forty pages on it. You used three WORDS.", "I dipped it twice. Two different answers. It's LYING, Dot."],
				"won": "Huh. ...No, I've got nothing. Huh.", "lost": "It's a mower, hon."},
			{"it": "WHETHER PUMP FOUR EXISTS", "says": "Doesn't.", "well": ["Well, ACTUALLY, there's a three and there's a five. Explain the GAP.", "Well, ACTUALLY, there's a hose there. It's humming. Put your EAR on it."], "note": ["Receipt, 1997. \"Pump 4: $6.\" Mom's got it FRAMED.", "Four concrete bases. Three pumps. That's a MISSING PUMP."],
				"won": "Don't go telling people.", "lost": "There's no five either. That's the vacuum."}]},
	"Gus": {"patience": 21, "of": [2, 2, 2, 0], "way": "yep", "note": "Agrees with you, and means it",
		"ask": ["You all right, Norb?", "Is that a yes?"], "story": ["Had a cow with that opinion.", "It rained, the day my father said that. He quit saying it."], "shrug": ["Yep.", "Could be.", "Tuesday."], "dig": ["Cow's scared of the hat."], "yep": ["Yep. That's right.", "I'd say so.", "That's what I always thought."],
		"topics": [
			{"it": "WHETHER COWS CAN COUNT", "says": "One of 'em can. She don't like to be asked.", "well": ["Well, ACTUALLY, they stand in GROUPS. You don't get groups without MATH.", "Well, ACTUALLY, they know when one's missing. That's SUBTRACTION."], "note": ["Four stomachs. That's a cow, keeping TALLY.", "I showed her three fingers. She blinked FOUR times. She's checking my WORK."],
				"won": "I'll tell her you stuck up for her.", "lost": "She says it's eleven, whatever you were going to ask."},
			{"it": "THE RIGHT WAY TO LEAN ON A FENCE", "says": "There's one elbow, and there's two elbow.", "well": ["Well, ACTUALLY, there's a third way. It's HIP. Nobody TEACHES it anymore.", "Well, ACTUALLY, the fence is leaning on YOU, Gus. Think about it."], "note": ["I fell over yours at 4:15. It wasn't built for a NOVICE.", "Physics. Every lean has an equal and opposite POST."],
				"won": "Hip. ...Well, I'll be. That's comfortable.", "lost": "You're in the trough, Norb."}]},
	"Brad": {"patience": 15, "of": [2, 3, 2, 3], "way": "loud", "note": "Gets personal. For the camera",
		"ask": ["Bro, do you even have a channel?", "Is that a source or a sandwich?"], "story": ["So I did a video on this. Eleven minutes. Smash that button.", "My old roommate believed that. He's a dentist now, so."],
		"shrug": ["Debunked.", "Bird.", "Next."], "dig": ["Nice cape, bro.", "Your mom subscribed to me. She's got the bell on.", "It's a FEDORA, bro."],
		"topics": [
			{"it": "WHETHER THE SKY IS EVEN INTERESTING", "says": "It's air, bro. Then more air. Then it's night.", "well": ["Well, ACTUALLY, it's the only thing EVERYBODY'S under. That's called a LEAD.", "Well, ACTUALLY, you've filmed it four hundred times. For something that isn't THERE."], "note": ["Your video, minute six. You flinched at a CLOUD.", "The sky's older than your channel. It's got better NUMBERS."],
				"won": "Okay, the cloud thing. I thought we edited that out. Don't post that.", "lost": "That's going in the video, bro. I'm calling it \"MAN LOSES TO AIR\"."},
			{"it": "WHO WAS HERE FIRST", "says": "I've been debunking since ninth grade, bro.", "well": ["Well, ACTUALLY, I've been wrong since KINDERGARTEN. I mean RIGHT.", "Well, ACTUALLY, you can't have a debunk without a BUNK. I'm the BUNK."], "note": ["My first post: 1999. Yours: a photo of your ABS. 2012.", "There's a stool in the diner with a dent. That's my DENT, Brad."],
				"won": "I'm not saying you invented me. ...I'm not saying that on camera.", "lost": "Forty one thousand followers, bro. You've got a guy called FirstGuy."}]},
	"Regular Steve": {"patience": 17, "of": [3, 3, 2, 1], "way": "odd", "note": "Nobody knows what he's going to do next",
		"ask": ["IS THIS A QUARREL OR A DANCE?", "DO I WIN THE HAT?", "WHICH OF US IS THE LOUD ONE?"], "story": ["I TOO WAS A CHILD. IT WAS SHORT. I WAS SHORT.", "ONE TIME, I HAD A LAWN. THIS IS THAT TIME."],
		"shrug": ["I AM MOVING MY SHOULDERS. THAT IS ALL OF THEM.", "HA. HA. WEATHER."], "dig": ["YOUR FACE HAS A SECOND FACE GROWING ON IT.", "I HAVE SEEN YOUR KNEES. THEY ARE THE SAME AS EACH OTHER."],
		"topics": [
			{"it": "WHAT LAMPS ARE FOR", "says": "THEY ARE FOR LUNCH. I MEAN, THEY ARE FOR A ROOM.", "well": ["Well, ACTUALLY, you look at things BY them. Not AT them. And not with your MOUTH.", "Well, ACTUALLY, that one's still got the PRICE on it. So's your tie."], "note": ["The box says \"60 watts\". It doesn't say \"serves four\".", "There's a bite out of the shade, Steve. It's YOUR bite. I've got a cast."],
				"won": "I SURRENDER THE LAMP. PLEASE. TAKE IT BEFORE I AM HUNGRY.", "lost": "THEN WHY IS IT WARM. ANSWER THAT. THEN WHY IS IT WARM."},
			{"it": "HOW MANY EYES IS NORMAL", "says": "TWO. I LOOKED IT UP. TWO IS THE NUMBER.", "well": ["Well, ACTUALLY, nobody's ever had to look that UP, Steve.", "Well, ACTUALLY, it's two in the FRONT. You're counting like there's a BACK."], "note": ["You blinked one at a time. Left. Right. Then the TIE moved.", "Potatoes have nine. Nobody calls a potato NORMAL."],
				"won": "YOU HAVE BEATEN ME. I WILL NOW CLOSE BOTH. AND ALSO THE OTHERS. I MEAN BOTH.", "lost": "TWO IS THE NUMBER. I HAVE THE CARD. IT IS FROM A SHOP."}]},
	"Zib": {"patience": 17, "of": [3, 3, 1, 1], "way": "yep", "note": "He's only pleased to be asked",
		"ask": ["Do YOU say \"well, actually\"? We say it with a click.", "Is this what friends do? Is this it?"], "story": ["I had this argument once. With the wall. I lost.", "My mother says the same thing. Then she vacuums."], "shrug": ["That's fair. That's also canon.", "Hm. In the director's cut, maybe."], "dig": ["You breathe through the mouth when you're losing. So do I."], "yep": ["YES. EXACTLY. That's what I've been SAYING.", "I've got that on a shirt."],
		"topics": [
			{"it": "WHICH ONE OF US IS THE ALIEN", "says": "From here, it's you. I checked on a map.", "well": ["Well, ACTUALLY, I was the one LOOKING. The alien's whoever's FOUND.", "Well, ACTUALLY, you've got the ship. That's a very alien thing to HAVE."], "note": ["Dictionary: \"belonging to a foreign place\". I don't belong in ANY of them. I WIN.", "Three TV shows and a cereal agree with me."],
				"won": "I'm the alien. I'm the ALIEN! I've got to tell Mom.", "lost": "It says \"HUMAN\" on your visitor pass. In red. With a little skull."},
			{"it": "WHETHER THE CHAIR RECLINES TOO FAR", "says": "There's no \"too far\". There's only \"the floor\".", "well": ["Well, ACTUALLY, past eleven clicks it's a BED. And then you've got to make it.", "Well, ACTUALLY, the best angle's 112 degrees. You can see the snack AND the screen."], "note": ["I've still got the mark. On the wall. From the back of my HEAD.", "Chairs have a warranty. It ends at \"supine\"."],
				"won": "112. Hang on. Hang on. ...Oh. Oh, that's HOME.", "lost": "I haven't seen my own feet since spring. I'm not going back."}]},
}

## For anybody else who's standing about.
const ANYONE := {"patience": 14, "of": [3, 3, 2, 2], "way": "", "note": "",
	"ask": ["Are you all right?", "Is this for a school thing?", "Do I know you?", "What was the question?", "Can this be quick?", "Are you from the bank?"],
	"story": ["My cousin says that. He lives in a van. By choice.", "I read about that once, at the dentist.", "I saw a man do this at an airport. They let him go.", "We had a dog who'd look at you like that."],
	"shrug": ["Okay.", "Huh.", "I suppose.", "I'll have to ask my wife.", "Takes all sorts."],
	"dig": ["Does your mother know you're out here?", "You've got something in your beard. No. The other thing.", "Is that a cape?", "I think your sandal's on the wrong foot."]}
const ANY_TOPICS := [
	{"it": "WHETHER IT'S A TRILBY", "says": "Nice fedora.", "well": ["Well, ACTUALLY, it's a TRILBY. The brim's NARROW. Like my patience.", "Well, ACTUALLY, a fedora's got two inches and a half. This has one and seven eighths. I've MEASURED."], "note": ["BrimWatch, 2003. There's a diagram. I'm IN the diagram.", "It's named after a play. So's YOURS. If you had one."],
		"won": "Okay! It's a trilby! What do I get?", "lost": "It says \"FEDORA\" inside it. I can see it from here."},
	{"it": "WHETHER TIME FEELS FASTER LATELY", "says": "Is it Thursday already?", "well": ["Well, ACTUALLY, the days are the same. It's YOU that's got shorter.", "Well, ACTUALLY, my watch has been at 4:10 since March. It's been a LOVELY March."], "note": ["A week in 1994 had nine days in it. I was THERE. I felt every one.", "They took a second off in 2016. Nobody's asked who's GOT it."],
		"won": "You know, I did feel something go, in 2016.", "lost": "I think that was the bell. I've got to run. See? Fast."},
	{"it": "THE BEST SEAT ON A BUS", "says": "I just sit where there's room.", "well": ["Well, ACTUALLY, it's third from the back, on the left. The heater's there, and so's the TRUTH.", "Well, ACTUALLY, \"where there's room\" is how they CATCH you."], "note": ["I've ridden the Number 9 eleven times. I've got a CHART. It's got wind on it.", "The driver only checks one mirror. Guess which SEAT it can't see."],
		"won": "Third from the back. I'm going to try that. I don't even need the bus.", "lost": "That's the seat with the stain."},
	{"it": "WHAT A PIGEON KNOWS", "says": "They're just birds, aren't they?", "well": ["Well, ACTUALLY, they come home from ANYWHERE. I get lost at the MALL.", "Well, ACTUALLY, one of them's been behind you this whole time. NODDING."], "note": ["Thirty two pigeons got medals in the war. How many have YOU got?", "They walk like they've remembered something. Every STEP."],
		"won": "He IS nodding. How long's he been nodding?", "lost": "He's eating a button."},
	{"it": "WHETHER YOU CAN BE EARLY FOR NOTHING", "says": "I'm just waiting.", "well": ["Well, ACTUALLY, waiting's when you know what FOR. This is a STAKEOUT.", "Well, ACTUALLY, I've been early for things that never HAPPENED. I was the only one who made it."], "note": ["The sign says \"back in five minutes\". It's said it since 1988. I've got it on FILM.", "If nobody comes, you were FIRST. Write that down."],
		"won": "So I'm winning? I've been winning since ten o'clock?", "lost": "My ride's here."},
	{"it": "HOW TO SAY \"GIF\"", "says": "I've never had to.", "well": ["Well, ACTUALLY, there's four ways. Three of them get you BANNED.", "Well, ACTUALLY, the man who made it said it wrong. I've WRITTEN to him."], "note": ["Page nine of the thread. There are 2,114 PAGES.", "I lost a friend over this. FirstGuy. He came back. He said it WORSE."],
		"won": "I'll just say \"the moving picture\".", "lost": "I'd say it with a J. ...Are you okay? Do you need some water?"},
	{"it": "WHETHER SOUP IS A DRINK", "says": "I had soup earlier.", "well": ["Well, ACTUALLY, you DRANK soup. Unless you chewed it. Did you CHEW it?", "Well, ACTUALLY, a spoon's only a cup with a long NECK."], "note": ["Soup comes in a mug at the bank. NOTHING at the bank is a meal.", "Cereal's soup. I've proved that. I'm not doing it AGAIN."],
		"won": "I did chew it. I've been chewing it for years. Why did nobody say?", "lost": "It had a crouton in it."},
	{"it": "WHO'S IN CHARGE OF THE MOON", "says": "Isn't it just up there?", "well": ["Well, ACTUALLY, \"just up there\" is a POSITION. Somebody HOLDS that position.", "Well, ACTUALLY, it's got a flag in it. You don't put a flag in a thing with no BOSS."], "note": ["It's kept the same face to us for four billion years. That's MANNERS. Or it's hiding its BACK.", "Tides. That's a MONTHLY payment."],
		"won": "I've never thanked it. I feel terrible.", "lost": "I'll look it up when I get home. Oh, look. Home."},
]

## What Mom's got ready, when he's beaten nearly everybody else.
const FINAL := {"it": "WHETHER HE NEEDS A JACKET", "says": "I've heard you've been winning, sweetie. Take a jacket.", "well": ["Well, ACTUALLY, cold's only a lack of HEAT. I've got a lack of a LACK.", "Well, ACTUALLY, I'm already IN a coat. It's got a LINING, Mother."],
	"note": ["The low tonight's fifty four. I've stood in fifty TWO. In SANDALS.", "The jacket's got a TOGGLE, Mom. I'm a grown man. I can't be seen with a TOGGLE."],
	"won": "You're right, sweetie. You don't need one. You're a grown man, and you'll know if you're cold.", "lost": "It's in your hand, hon. You've been holding it since \"well\"."}

const TITLES := [[0, "Unheard"], [1, "Man With A Point"], [3, "Town Pedant"], [6, "Pedant, First Class"], [10, "County Pedant"], [15, "Pedant Without Borders"], [22, "The Actually"]]
const START := 12


const MEDALS := {"db_ten": ["The Golden Footnote", "Ten people. I was right at ALL of them.", "Win a debate with ten different people."], "db_combos": ["The Full Repertoire", "Eight ways to say the same thing. The thing's \"no\".", "Find every combo."]}

const FIRST := [["Norb", "Well..."], ["Norb", "...ACTUALLY."]]
## What he says walking away: [won, lost].
const AFTER := [["I'd like that in WRITING.", "Another one. I've got a gift. It's mostly BREATH.", "Education. It's like helping, but they don't THANK you.", "I'll put that on the forum. TWICE."], ["I LET that happen.", "I've thought of something. I've just thought of it. It's PERFECT. It's too LATE.", "They'll be up all night. Thinking about how they WON.", "I wasn't warmed up. You've got to warm the JAW up."]]


# ================================================================ starting one

static func chat(s: Story, who: String) -> Array:
	if G.hero != "Norb" or G.chapter < 2 or not s.g.can_hurry() or not s.g.place.folk.has(who) or who.begins_with("Guard"): return []
	return [["Well, ACTUALLY... (debate)", Debate.start.bind(s, who)]]


static func start(s: Story, who: String) -> void:
	var g := s.g
	var p: Person = g.place.folk.get(who)
	if p == null: return
	var b := box()
	var w := person(who)
	var last := who == "Mom" and final_due()
	var t_ := topic(who)
	var met: Dictionary = b.get("met", {})
	met[who] = int(met.get(who, 0)) + 1
	b["met"] = met
	var won_: Dictionary = b.get("won", {})
	var again := int(won_.get(who, 0))
	var was := p.pose
	var turned := p.rotation.y
	if p.position.distance_to(g.norb.position) < 1.5: # room for the arms
		var back := (g.norb.position - p.position) * Vector3(1, 0, 1)
		var to := g.place.nearest_free(p.position + (back.normalized() if back.length() > 0.1 else Vector3.BACK) * 1.7)
		if g.place.clear(p.position, to): g.norb.position = to
	g.lock()
	g.face(g.norb, p)
	g.face(p, g.norb)
	if not b.has("told"):
		b["told"] = 1
		for l: Array in FIRST: await s.say(l[0], l[1])
		g.hush()
	g.cam((p.position + g.norb.position) / 2.0 + Vector3(0, 0, 0.9), 6.4)
	var score := await g.play(Debate.Duel.new({"who": who, "them": p, "words": w, "topic": t_, "tougher": mini(6, again * 2) + (2 if last else 0)}))
	g.cam_back()
	g.norb.pose = "stand"
	if not is_instance_valid(p):
		g.loose()
		return
	p.pose = was if was != "asleep" else "stand"
	if score > 0.0:
		await s.say(who, t_.won)
		await s.say("Norb", AFTER[0][int(met[who]) % 4])
	elif score == 0.0:
		await s.say(who, t_.lost)
		await s.say("Norb", AFTER[1][int(met[who]) % 4])
	else: await s.say("Norb", "I'm leaving. That's not LOSING. That's leaving.")
	if last and score >= 0.0:
		b["final"] = true
		await s.say("Mom", "It's by the door, hon.")
		await s.say("Norb", "...I'm taking it. Because I WANT to.")
	g.hush()
	g.loose()
	p.turn(turned)
	G.nerve = maxf(0.0, G.nerve - 0.05 * Traits.people())
	Traits.learn("explain", 3.0 if score > 0.0 else 1.5)
	if score > 0.0:
		var before := rank_of(beaten())
		won_[who] = again + 1
		b["won"] = won_
		if again == 0: G.cred += 1
		var now_ := rank_of(beaten())
		Sound.play("win")
		if now_ != before: g.ui.toast("He's now: " + now_, "%d %s out-argued. He's telling people it's a TITLE." % [beaten(), "person" if beaten() == 1 else "people"], UI.AMBER)
		else: g.ui.toast("Debate won: " + (t_.it as String).to_lower(), "%s: %d. Nobody asked him to keep score." % [who, again + 1], UI.AMBER)
		var k := unknown()
		if k != "" and learn(k):
			for q: Array in COMBOS:
				if q[0] == k: g.ui.toast("New combo: " + (q[2] as String).capitalize(), ", ".join((q[1] as Array).map(func(i: int) -> String: return ["sigh", "well", "footnote", "hat"][i])), Color("9ad0ff"))
	G.save()


# ================================================================ keeping count

static func box() -> Dictionary:
	return Extras.box("debate")


static func beaten() -> int:
	return (box().get("won", {}) as Dictionary).size()


static func rank_of(n: int) -> String:
	var s := ""
	for q: Array in TITLES:
		if n >= int(q[0]): s = q[1]
	return s


static func knows(id: String) -> bool:
	return id in ["prof", "peer"] or id in box().get("combos", [])


static func learn(id: String) -> bool:
	if id == "" or knows(id): return false
	var b := box()
	b["combos"] = b.get("combos", []) + [id]
	return true


## One he hasn't got yet, or nothing.
static func unknown() -> String:
	for q: Array in COMBOS:
		if not knows(q[0]): return q[0]
	return ""


static func person(who: String) -> Dictionary:
	return PEOPLE.get(who, ANYONE)


## What they'll argue about today. It goes round, and the same person never has the same one twice running.
static func topic(who: String) -> Dictionary:
	if who == "Mom" and final_due(): return FINAL
	var n := int((box().get("met", {}) as Dictionary).get(who, 0))
	if PEOPLE.has(who): return PEOPLE[who].topics[n % PEOPLE[who].topics.size()]
	return ANY_TOPICS[(absi(who.hash()) + n) % ANY_TOPICS.size()]


static func medal(id: String) -> bool:
	return beaten() >= 10 if id == "db_ten" else COMBOS.all(func(q: Array) -> bool: return knows(q[0]))


static func final_due() -> bool:
	return beaten() >= 10 and not box().get("final", false)


# ================================================================ the duel

class Duel extends Mini:
	## o: who, look at them (a Person, or nothing if it's online), topic, words (a dictionary like PEOPLE's), tougher (0 to 4)
	var who := ""
	var words := {}
	var top := {}
	var them: Person
	var patience := 12
	var most := 12
	var dignity := START
	var best := START
	var breath := 4
	var notes := 0
	var sighs := 0
	var chain: Array = []
	var last_combo := ""
	var plan: Array = [] # what they're about to do, and what's after that
	var turns := 0
	var left := 1.0 # of the time to answer in
	var secs := 7.0
	var stage_ := 0 # 0 they've said something, his go. 1 he's said it, and it's landing. 2 it's over
	var hold := 0.0
	var their_line := ""
	var his_line := ""
	var news := "" # a combo's name, or what went wrong
	var news_c := UI.AMBER
	var hurt := [0.0, 0.0] # him, them: how lately
	var said := {} # which lines have been used up
	var asked := 0
	var online := false
	var full_mouth := false
	var hinted := 0

	func begin() -> void:
		who = o.who
		words = o.words
		top = o.topic
		them = o.get("them")
		online = o.get("online", false)
		most = maxi(6, roundi((int(words.patience) + int(o.get("tougher", 0))) / Settings.by(1.25, 1.0)))
		patience = most
		best = roundi(START * Settings.by(1.3, 1.0)) + mini(1, Traits.level("explain") / 5)
		dignity = best
		secs = 99.0 if Settings.easy else Settings.by(13.0, 9.0) * (0.75 if words.way == "hurry" else 1.0)
		plan = [_next(), _next()]
		their_line = top.says
		his_line = ""

	## Something nobody's said yet today, from a list.
	func fresh(k: String, l: Array) -> String:
		if l.is_empty(): return "..."
		var used: Array = said.get(k, [])
		if used.size() >= l.size(): used = []
		var i := randi() % l.size()
		while i in used: i = (i + 1) % l.size()
		used.append(i)
		said[k] = used
		return l[i]

	func _next() -> String:
		if words.way == "yep" and turns > 1 and randf() < 0.22: return "yep"
		var of: Array = words.of
		var n := 0
		for i: int in of: n += i
		var r := randi() % n
		for i in 4:
			r -= int(of[i])
			if r < 0: return ["ask", "story", "shrug", "dig"][i]
		return "ask"

	## Whether what they're up to can be read at all.
	func plain(i: int) -> bool:
		if i == 1: return words.way != "odd" and not o.get("blind", false)
		return words.way != "odd" or (turns * 7 + asked) % 3 != 1

	## Three in a row, if that's what this would make.
	static func combo_of(l: Array) -> Array:
		if l.size() < 3: return []
		for q: Array in COMBOS:
			if q[1] == l.slice(-3): return q
		return []

	func answer(k: int) -> void:
		if stage_ != 0 or ended: return
		var does: Array = DOES[plan[0]]
		var right: bool = k == int(does[1])
		var hit := 0
		var took := int(does[2]) + (1 if words.way in ["loud", "short"] and int(does[2]) > 2 else 0)
		news = ""
		var wheezed := k == WELL and breath < 2 or k == NOTE and breath < 1
		var hushed: bool = k == WELL and words.way == "shush" and not chain.is_empty() and chain[-1] == WELL
		if wheezed or hushed:
			his_line = "Well, ac..." if hushed else fresh("wheeze", WHEEZE)
			news = "SHUSHED" if hushed else "OUT OF BREATH"
			news_c = Color("ff7a6a")
			chain = []
			breath = mini(FULL, breath + 1)
			sighs = 0
		else:
			match k:
				SIGH:
					hit = 1
					breath = mini(FULL, breath + 2)
					sighs = mini(2, sighs + 1)
					his_line = fresh("0", HIS[SIGH])
				WELL:
					hit = 3 + sighs + notes
					breath -= 2
					sighs = 0
					his_line = fresh("w", top.well) if said.get("w", []).size() < top.well.size() else fresh("1", HIS[WELL])
				NOTE:
					hit = 1 + notes
					breath -= 1
					notes = mini(3, notes + 1)
					his_line = fresh("n", top.note) if said.get("n", []).size() < top.note.size() else fresh("2", HIS[NOTE])
				HAT:
					took = maxi(0, took - 1)
					his_line = fresh("3", HIS[HAT])
			if plan[0] == "shrug" and k == WELL: hit = maxi(1, hit - 3) # it goes straight past them
			if plan[0] == "yep":
				if k == HAT: hit = 4 # accepted, with grace
				else:
					hit = 0
					chain = []
					news = "THEY AGREED WITH YOU"
					news_c = Color("ff7a6a")
			if right:
				took = maxi(0, took - 2)
				if plan[0] != "yep": hit += 1
			if news == "":
				chain.append(k)
				var c := combo_of(chain)
				if not c.is_empty():
					hit += int(c[3])
					dignity = mini(best, dignity + int(c[4]))
					breath = mini(FULL, breath + int(c[5]))
					notes = mini(3, notes + int(c[6]))
					his_line = fresh(c[0], c[7])
					news = c[2]
					news_c = UI.AMBER
					last_combo = c[0]
					if Debate.learn(c[0]): news += "!  (That's a new one)"
					chain = []
					Sound.play("slam", -4.0)
					if Game.me: Game.me.stage.shake = 0.3
		if words.way == "gas" and plan[0] == "shrug" and not right: patience = mini(most, patience + 2)
		patience -= hit
		dignity -= took
		if hit > 0: hurt[1] = 1.0
		if took > 0: hurt[0] = 1.0
		Sound.play("bonk" if wheezed or hushed else "good" if right or hit > 5 else "key", -8.0)
		stage_ = 1
		hold = 0.05 if robot else clampf(0.8 + his_line.length() * 0.028, 1.3, 2.8)
		_poses(k)

	func _poses(k: int) -> void:
		if not is_instance_valid(them): return
		var n := Game.me.norb
		n.pose = ["stand", "lecture", "point", "hips"][k]
		n.talking = 1.4
		them.pose = "stand"

	func _late() -> void: # he's had all day
		dignity -= 1
		hurt[0] = 1.0
		chain = []
		his_line = fresh("um", UM)
		news = "TOO SLOW"
		news_c = Color("ff7a6a")
		Sound.play("bad", -8.0)
		stage_ = 1
		hold = 0.05 if robot else 1.3

	func _their_go() -> void:
		turns += 1
		plan = [plan[1], _next()]
		if plan[0] == "yep" and not words.has("yep"): plan[0] = "shrug"
		if words.way == "feeds" and turns % 4 == 3:
			breath = mini(FULL, breath + 2)
			full_mouth = true
			chain = []
			news = "SHE'S HANDED YOU A BISCUIT"
			news_c = UI.AMBER
		elif words.way == "diary" and turns % 4 == 2 and notes > 0:
			notes -= 1
			news = "SHE'S CHECKED THAT FOOTNOTE. IT'S OUT"
			news_c = Color("ff7a6a")
		else: news = ""
		their_line = fresh(plan[0], words.get(plan[0], ANYONE.get(plan[0], ["..."])))
		his_line = ""
		left = 1.0
		stage_ = 0
		if is_instance_valid(them):
			them.pose = {"ask": "hips", "story": "point", "shrug": "arms", "dig": "point", "yep": "stand"}[plan[0]]
			them.talking = 1.6
			Game.me.norb.pose = "stand"

	## What a sensible person would do, for the robot, and for whoever would rather skip it.
	func wise() -> int:
		var right := int(DOES[plan[0]][1])
		if plan[0] in ["dig", "yep"]: return HAT
		for k in 4:
			if not combo_of(chain + [k]).is_empty() and not (k == WELL and breath < 2) and not (k == NOTE and breath < 1) and int(combo_of(chain + [k])[3]) >= 4: return k
		if right == WELL and breath < 2 or right == NOTE and breath < 1: return SIGH
		return right

	func auto() -> void:
		if stage_ == 0 and hold <= 0.0: answer(wise())

	func step(dt: float) -> void:
		for i in 2: hurt[i] = maxf(0.0, hurt[i] - dt * 2.0)
		if ended or t < 0.7: return
		hold -= dt
		match stage_:
			0:
				if secs < 90.0 and not robot:
					left -= dt / (secs + (4.0 if turns == 0 else 0.0))
					if left <= 0.0: _late()
			1:
				if hold > 0.0: return
				if patience <= 0 or dignity <= 0:
					stage_ = 2
					Sound.play("win" if patience <= 0 else "groan", -4.0)
					end(1.0 if patience <= 0 else 0.0, 0.0 if robot else 0.7)
				else: _their_go()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.7: return
		for k in 4:
			if e.is_action_pressed(KEYS[k]):
				get_viewport().set_input_as_handled()
				answer(k)
				return
		if e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			if stage_ == 1: hold = minf(hold, 0.0) # he's read it
		elif e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			stage_ = 2
			end(-1.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for k in 4:
				if slot(k).has_point(e.position):
					answer(k)
					return
			if stage_ == 1: hold = 0.0

	# ================================================================ drawing it

	func slot(k: int) -> Rect2:
		var w := minf(290.0, (size.x - 60.0) / 4.0 - 10.0)
		return Rect2(size.x / 2 + (k - 2) * (w + 10.0) + 5.0, size.y - 86, w, 62)

	func _hatrow(at: Vector2, n: int, of: int, col: Color, right := false) -> void:
		for i in of:
			var p := at + Vector2((-1 if right else 1) * i * 23.0, 0)
			var c := col if i < n else Color(1, 1, 1, 0.13)
			draw_rect(Rect2(p + Vector2(-9, 0), Vector2(18, 3)), c)
			draw_rect(Rect2(p + Vector2(-5, -8), Vector2(10, 8)), c)

	func _wrap(at: Vector2, w: float, s: String, px: int, c: Color, f: Font, lines := 3, side := HORIZONTAL_ALIGNMENT_LEFT) -> float:
		draw_multiline_string(f, at, s, side, w, px, lines, c)
		return f.get_multiline_string_size(s, side, w, px, lines).y

	func _draw() -> void:
		var dark := Color(0.045, 0.045, 0.055, 0.92)
		if online:
			draw_rect(Rect2(Vector2.ZERO, size), Color("0c1418"))
			for i in 2: # a window each
				var name_: String = ["TruthHound_88", who][i]
				var r := Rect2(size.x / 2 + [-330.0, 90.0][i] + sin(t * 60) * hurt[i] * 5, 212, 240, 262)
				draw_rect(r, Color("c9c5b8"))
				draw_rect(Rect2(r.position + Vector2(4, 4), Vector2(232, 28)), Color("1a2a6a") if i == 0 else Color("7a2a2a"))
				text(r.position + Vector2(12, 25), name_, 20, Color.WHITE, Kit.pc)
				var f := Rect2(r.position + Vector2(12, 40), Vector2(216, 210))
				var face := Art.avatar(name_)
				if face: draw_texture_rect(face, f, false, Color.WHITE.lerp(Color("ff7a6a"), hurt[i]))
				else:
					draw_rect(f, Color.from_hsv(absi(name_.hash()) % 100 / 100.0, 0.45, 0.6))
					middle(f.get_center() + Vector2(0, 40), "?", 120, Color.WHITE, Kit.pc)
			middle(Vector2(size.x / 2, 350), "VS", 44, UI.AMBER, Kit.title)
		# the top: what it's about, and how they're both doing
		draw_rect(Rect2(0, 0, size.x, 74), dark)
		draw_line(Vector2(0, 74), Vector2(size.x, 74), UI.LINE, 2)
		middle(Vector2(size.x / 2, 34), str(top.it), 25, UI.AMBER, Kit.bold)
		middle(Vector2(size.x / 2, 60), words.note if words.note != "" else "A stranger. No notes.", 18, UI.DIM)
		text(Vector2(24, 30), "HIS DIGNITY", 19, UI.GREEN.lerp(Color.RED, hurt[0]), Kit.bold)
		_hatrow(Vector2(34, 56), dignity, best, UI.GREEN.lerp(Color("ff5a4a"), hurt[0]))
		var name_ := (who + "'S PATIENCE").to_upper()
		text(Vector2(size.x - 24 - Kit.bold.get_string_size(name_, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x, 30), name_, 19, Color("ffb070").lerp(Color.WHITE, hurt[1]), Kit.bold)
		bar(Vector2(size.x - 284, 42), 260, float(patience) / most, Color("ffb070").lerp(Color.WHITE, hurt[1]))
		# what they're up to
		var head := Vector2(size.x * 0.66, 150)
		if online: head = Vector2(size.x / 2 + 210, 192)
		if is_instance_valid(them) and Game.me: head = Game.me.stage.to_screen(them.position + Vector3(0, 2.25, 0))
		head = head.clamp(Vector2(220, 172), Vector2(size.x - 420, size.y - 330))
		if stage_ == 0 and t > 0.5:
			var tell: String = DOES[plan[0]][0] if plain(0) else "???"
			var w := Kit.bold.get_string_size(tell, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 36
			var r := Rect2(head - Vector2(w / 2, 62), Vector2(w, 38))
			draw_rect(r, Color("2a1c14"))
			draw_rect(r, Color("ffb070"), false, 2)
			middle(r.get_center() + Vector2(0, 8), tell, 24, Color("ffd8b0"), Kit.bold)
			if plain(1):
				var next_ := "then: " + str(DOES[plan[1]][0]).to_lower()
				var long := Kit.ui.get_string_size(next_, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x + 20
				draw_rect(Rect2(r.get_center() + Vector2(-long / 2, 20), Vector2(long, 25)), dark)
				middle(r.get_center() + Vector2(0, 38), next_, 18, UI.TEXT)
		# what's been said
		var b := Rect2(size.x / 2 - 460, size.y - 226, 920, 126)
		draw_rect(b, dark)
		draw_rect(b, UI.LINE, false, 2)
		text(b.position + Vector2(20, 32), who + ":", 21, Color("ffb070"), Kit.bold)
		_wrap(b.position + Vector2(196, 32), 706, their_line, 23, UI.TEXT if stage_ == 0 else UI.DIM, Kit.pc if online else Kit.ui, 2)
		if his_line != "":
			text(b.position + Vector2(20, 92), ("TruthHound_88" if online else "Norb") + ":", 21, UI.GREEN, Kit.bold)
			_wrap(b.position + Vector2(196, 92), 706, his_line, 23, UI.TEXT, Kit.pc if online else Kit.ui, 2)
		elif stage_ == 0 and secs < 90.0:
			bar(b.position + Vector2(196, 88), 706, left, UI.GREEN if left > 0.35 else Color("ff6a5a"))
		if news != "":
			var w := Kit.title.get_string_size(news, HORIZONTAL_ALIGNMENT_LEFT, -1, 38).x + 50
			var at := Vector2(size.x / 2, b.position.y - 22)
			draw_rect(Rect2(at - Vector2(w / 2, 38), Vector2(w, 52)), Color(0, 0, 0, 0.72))
			middle(at, news, 38, news_c, Kit.title)
		# breath, and how sharp he is
		draw_rect(Rect2(b.position.x, b.position.y - 36, 330 if notes > 0 else 204, 32), dark)
		text(Vector2(b.position.x + 8, b.position.y - 14), "BREATH", 18, UI.DIM, Kit.bold)
		for i in FULL:
			draw_circle(Vector2(b.position.x + 84 + i * 20, b.position.y - 20), 7, Color("9ad0ff") if i < breath else Color(1, 1, 1, 0.14))
		if notes > 0: text(Vector2(b.position.x + 212, b.position.y - 14), "FOOTNOTES " + "¹²³".substr(0, notes), 18, UI.AMBER, Kit.bold)
		# his four answers
		for k in 4:
			var r := slot(k)
			var can := stage_ == 0 and not (k == WELL and breath < 2) and not (k == NOTE and breath < 1)
			var makes := combo_of(chain + [k])
			var shows: bool = not makes.is_empty() and Debate.knows(makes[0]) and can
			draw_rect(r, Color("3a3018") if shows else Color("24352d") if can else Color("1b1e20"))
			draw_rect(r, UI.AMBER if shows else UI.GREEN if can else Color("3a3e40"), false, 2)
			middle(r.position + Vector2(r.size.x / 2 + 11, 27), MOVES[k][0], 23, UI.TEXT if can else UI.DIM, Kit.bold)
			_arrow(r.position + Vector2(r.size.x / 2 - 10 - Kit.bold.get_string_size(MOVES[k][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 23).x / 2, 19), k, UI.AMBER if can else UI.DIM)
			middle(r.position + Vector2(r.size.x / 2, 50), makes[2] if shows else MOVES[k][1], 14 if not shows else 16, UI.AMBER if shows else UI.DIM)
		# the combos he knows, and how far along each one is
		var known := COMBOS.filter(func(q: Array) -> bool: return Debate.knows(q[0]))
		var x := size.x - 292
		var y := 92.0
		draw_rect(Rect2(x - 12, y, 292, 34 + COMBOS.size() * 25), Color(0.045, 0.045, 0.055, 0.8))
		text(Vector2(x, y + 24), "COMBOS  %d of %d" % [known.size(), COMBOS.size()], 18, UI.DIM, Kit.bold)
		for i in COMBOS.size():
			var q: Array = COMBOS[i]
			var yy := y + 50 + i * 25
			if not Debate.knows(q[0]):
				text(Vector2(x, yy), "?  ?  ?", 17, Color(1, 1, 1, 0.22), Kit.bold)
				continue
			var on := 0
			for n in [2, 1]:
				if chain.size() >= n and chain.slice(-n) == (q[1] as Array).slice(0, n):
					on = n
					break
			for j in 3:
				var c := Rect2(x + j * 23, yy - 15, 20, 20)
				draw_rect(c, UI.AMBER if j < on else Color("33383c"))
				_arrow(c.get_center(), q[1][j], Color("1a1408") if j < on else UI.TEXT)
			text(Vector2(x + 76, yy), (q[2] as String).capitalize(), 16, UI.AMBER if on > 0 else UI.DIM)
		draw_rect(Rect2(12, 92, 262, 158), Color(0.045, 0.045, 0.055, 0.8))
		text(Vector2(24, 116), "WHAT WORKS ON WHAT", 18, UI.DIM, Kit.bold)
		for i in 4:
			var kind: String = ["ask", "story", "shrug", "dig"][i]
			var lit: bool = stage_ == 0 and plan[0] == kind and plain(0)
			text(Vector2(24, 140 + i * 22), ["A question", "A story", "A shrug", "Personal"][i], 17, UI.TEXT if lit else UI.DIM)
			_arrow(Vector2(134, 134 + i * 22), DOES[kind][1], UI.AMBER if lit else UI.DIM)
			text(Vector2(150, 140 + i * 22), ["Footnote", "Well, actually", "Sigh", "Tip the hat"][i], 17, UI.AMBER if lit else UI.DIM)
		text(Vector2(24, 238), "%s: read on   %s: walk away" % [Controls.key("use"), Controls.key("back")], 16, UI.TEXT)

	func _arrow(c: Vector2, k: int, col: Color) -> void:
		var d: Vector2 = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT, Vector2.DOWN][k]
		var s := d.orthogonal()
		draw_colored_polygon([c + d * 6, c - d * 4 + s * 5, c - d * 4 - s * 5], col)


# ================================================================ the test

## For tests/minis.tscn: --only=debate:Mom,debate:late,debate:FirstGuy
static func play(w: String) -> Mini:
	var on: bool = Forum.RIVALS.has(w)
	var who := w if on or PEOPLE.has(w) else "Mrs. Hendershot"
	var words: Dictionary = Forum.RIVALS[w] if on else PEOPLE[who]
	var m := Duel.new({"who": who, "words": words, "topic": words.topic if on else words.topics[0], "online": on, "them": null if on else Game.me.place.folk.get(who)})
	if w == "late":
		m.ready.connect(func() -> void:
			for k: int in [SIGH, NOTE, WELL]:
				m.answer(k)
				if k != WELL: m._their_go()
			m.t = 2.0)
	return m

static func robot(g: Game) -> void:
	for q: Array in COMBOS:
		if Duel.combo_of(q[1]) != q: push_error("ROBOT FAILED: a combo that isn't: " + q[0])
	G.extra.erase("debate")
	await g.go("pudding", "porch", 45.0, true)
	for i in 30: await g.get_tree().process_frame
	var all: Array = PEOPLE.keys() + ["Some Kid", "One Peterson"]
	for turn in 2:
		for who: String in all:
			if not g.place.folk.has(who): g.place.person(who, 40.0, 38.0, 0)
			if chat(g.story, who).is_empty(): push_error("ROBOT FAILED: nothing to argue about with " + who)
			g.norb.position = g.place.nearest_free(g.place.folk[who].position + Vector3(0, 0, 1.2))
			await start(g.story, who)
	if beaten() < all.size() / 2: push_error("ROBOT FAILED: he only beat %d" % beaten())
	if not box().get("final", false) and beaten() >= 10: # and the one that's been waiting for him
		await start(g.story, "Mom")
		if not box().get("final", false): push_error("ROBOT FAILED: no final")
	# everybody who can be argued with, a great many times: a sensible player mostly wins, and it always ends
	var was := Settings.level
	for who: String in PEOPLE.keys() + Forum.RIVALS.keys():
		var w: Dictionary = PEOPLE[who] if PEOPLE.has(who) else Forum.RIVALS[who]
		for level in 4:
			Settings.level = level
			var won_ := 0
			var long := 0
			for i in 40:
				var m := Duel.new({"who": who, "words": w, "topic": w.topic if w.has("topic") else w.topics[i % w.topics.size()], "online": true})
				m.robot = true
				m.begin()
				m.t = 1.0
				var n := 0
				while m.patience > 0 and m.dignity > 0 and n < 200:
					m.answer(m.wise() if randf() < 0.8 else randi() % 4)
					if m.patience > 0 and m.dignity > 0: m._their_go()
					n += 1
				if m.patience <= 0: won_ += 1
				long = maxi(long, n)
				m.free()
			print("DEBATE level %d %s: won %d of 40, longest %d" % [level, who, won_, long])
			if won_ < [26, 17, 8, 1][level] or long >= 200: push_error("ROBOT FAILED: too hard: " + who)
	Settings.level = was
	print("DEBATES ", beaten(), " ", rank_of(beaten()))

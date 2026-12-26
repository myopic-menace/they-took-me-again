class_name Debate
## "Well, actually." A duel of words, with anybody in town who'll stand still for it. They do one of four things, and it's written
## over their head before they do it. He has four answers: one of them is right for it, and three in the right order are a combo.
## Whoever runs out first has lost: they've got patience, and he's got dignity.

const SIGH := 0
const WELL := 1
const NOTE := 2
const HAT := 3
const MOVES := [["SIGH", "+2 breath. Next \"well\" is harder"], ["WELL, ACTUALLY", "2 breath. The big one"], ["FOOTNOTE", "1 breath. The rest gets sharper"], ["TIP THE HAT", "Dignity. Softens anything"]]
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
	["prof", [SIGH, SIGH, WELL], "THE DISAPPOINTED PROFESSOR", 5, 0, 0, 0, ["I'm not angry, class. I'm just TALLER than this.", "I expected more. I always do. It's a curse."]],
	["peer", [NOTE, NOTE, WELL], "PEER REVIEWED", 5, 0, 0, 0, ["It's been reviewed by my peers. There's one. He's me.", "Two sources. They cite each other. It's airtight."]],
	["gent", [HAT, SIGH, WELL], "THE GENTLEMAN'S CORRECTION", 4, 1, 1, 0, ["Forgive me. No, STAY there. Forgive me from there.", "With respect. And then without."]],
	["ibid", [NOTE, SIGH, NOTE], "IBID.", 3, 0, 1, 1, ["See above. See WAY above.", "Ibid. That's Latin. It means \"as I SAID\"."]],
	["brim", [HAT, HAT, SIGH], "THE LONG BRIM", 2, 4, 0, 0, ["*lowers the brim, slowly, for eleven seconds*", "You can't see my eyes now. IMAGINE them."]],
	["finish", [WELL, SIGH, WELL], "LET ME FINISH", 6, 0, 0, 0, ["I wasn't done. I'm never done.", "That was a COMMA you heard."]],
	["app", [NOTE, HAT, NOTE], "SEE APPENDIX B", 4, 1, 0, 0, ["It's in the appendix. The appendix is in my other pants.", "Appendix B. A was a drawing."]],
	["www", [WELL, WELL, WELL], "WELL, WELL, WELL", 9, 0, 0, 0, ["Well. WELL. And furthermore: WELL.", "Three wells. That's a WATER supply."]],
	["tut", [SIGH, SIGH, SIGH], "THE LONG EXHALE", 3, 0, 4, 0, ["*sighs for so long that somebody opens a window*", "Hhhhhhhhhh. ...hhhhh. That's the whole argument."]],
	["cite", [SIGH, NOTE, WELL], "CITATION NEEDED", 6, 0, 0, 0, ["Says WHO? No. Says who? I'll wait. I've brought a chair.", "I asked for a source. That's a face."]],
	["deck", [NOTE, WELL, NOTE], "NEXT SLIDE, PLEASE", 4, 0, 0, 2, ["Next slide. Next slide. No, go back. THERE.", "There's thirty more of these. The last one's a photo of me."]],
	["exit", [WELL, HAT, HAT], "EXIT, PURSUED BY NOBODY", 3, 3, 1, 0, ["*tips the hat, leaves, comes back for the reaction*", "I'm going. I'm just going slowly. So you can think about it."]],
]
const FULL := 6 # as much breath as he can hold

## What he says when there's nothing better: for each of the four answers.
const HIS := [
	["*sighs, through the nose*", "*sighs, and looks at a wall as if it would understand*", "Hhhhhh.", "*takes off his glasses. Breathes on them. Puts them back on. Sighs.*", "Oh, boy. Oh, BOY.", "*sighs in two parts, with a gap in the middle for effect*"],
	["Well, actually, it's the opposite of that.", "Well, actually, I've got a binder on this.", "Well, actually, that's a common mistake. Among the common.", "Well, actually, I think you'll find that you won't find that.", "Well, actually, it's pronounced the way I pronounce it.", "Well, actually. (That's the whole point. Think about it.)"],
	["As I wrote in 2011, in a comment.", "Source: a pamphlet. It was laminated.", "Footnote: I was there. Footnote to that: near there.", "It's in the encyclopedia. Volume M. We've only GOT volume M.", "Page 212. Paragraph four. The bit I underlined.", "Citation: a man on the bus. He had a badge."],
	["*tips the hat*", "*tips the hat, two inches. That's one more than you'd give a STRANGER*", "I'll allow it.", "M'opponent.", "*tips the hat. Something falls out. Nobody mentions it.*", "Let us remain civil. I'll go first."],
]
const WHEEZE := ["Well, ac... hhh. Hang on. HANG on.", "Well... no. It's gone. It was a good one, too.", "Well, actu... *cough* ...it's the dust."]
const UM := ["Um.", "...I had it. I HAD it.", "The point is. The POINT is.", "Don't tell me. Don't tell me."]

## Who's got what in them. of: how often they ask, tell, shrug and dig. "has" is the thing about arguing with them.
const PEOPLE := {
	"Mom": {"patience": 22, "of": [3, 3, 2, 2], "way": "feeds", "note": "Keeps handing him food",
		"ask": ["Is that what you think, sweetie?", "And have you had something to eat, hon?", "Do you want to have this talk sitting down, hon?"],
		"story": ["You said that when you were six. You were standing in the same spot.", "Carol's boy used to argue. He's in Denver now.", "Your grandmother had a hat like that. It was on a lamp."],
		"shrug": ["Well, that's lovely.", "If you say so, hon.", "Mm hm. Lift your feet."],
		"dig": ["I've seen you cry at a mattress commercial.", "You still can't do your own top button.", "I know what you wrote in the Christmas letter, Norbert."],
		"topics": [
			{"it": "WHETHER MEATLOAF IS A LOAF", "says": "It's got \"loaf\" in it, hon. I put it there.", "well": ["Well, ACTUALLY, a loaf rises. That's never risen. That's stayed.", "Well, actually, if meat can be a loaf, then bread can be a steak."], "note": ["A loaf: see bread. Bread: see NOT THIS.", "I've sliced both. One of them slices back."],
				"won": "All right, sweetie. It's a meat brick. Do you want the end piece?", "lost": "It's a loaf, hon. It's in a loaf pan. Eat up."},
			{"it": "HOW MANY SOCKS IS ENOUGH", "says": "You've got eleven, Norbert. It isn't even an even number.", "well": ["Well, actually, eleven's prime. Nobody can divide my socks.", "Well, ACTUALLY, it's five pairs and a spare. That's called planning."], "note": ["A soldier carries four. I'm carrying eleven. Do the math on who's braver.", "The left ones outlive the right ones. It's documented."],
				"won": "Well, you've clearly thought about it. That's more than the socks have had.", "lost": "I've put them in the wash, hon. All of them. While you were talking."},
			{"it": "WHO LEFT THE LIGHT ON", "says": "It's been on since Sunday, hon. I can see it under the door.", "well": ["Well, actually, that's the light that tells me the OTHER lights are off.", "Well, actually, light's a wave. You can't leave a wave on."], "note": ["A bulb lasts longer if you never turn it off. There's one in a firehouse. It's got a birthday.", "I left it on so I'd know if I'd been home."],
		"won": "All right, sweetie. We'll call it a night light.", "lost": "I've put it on a timer, hon. So are you."}]},
	"Sheriff Buckley": {"patience": 18, "of": [1, 2, 5, 1], "way": "gas", "note": "His shrugs give him patience back",
		"ask": ["You got a form for that, son?", "Is this about the jars?"], "story": ["Had a fella in here once who was right. It didn't help him.", "My first week, somebody reported the Moon. It was you."],
		"shrug": ["Swamp gas.", "Could be gas.", "I'd call that gas-adjacent.", "Yep. That'll be the gas."], "dig": ["Your mother's got my number, son. My HOME number.", "I've got a drawer with your name on it. It's the big one."],
		"topics": [
			{"it": "WHETHER SWAMP GAS NEEDS A SWAMP", "says": "It doesn't have to be a wet swamp, son. There's dry ones.", "well": ["Well, ACTUALLY, a dry swamp's a field. You've been blaming a field.", "Well, actually, we've got no swamp. You've been to the end of the road. It's a SIGN and then Ohio."], "note": ["Nearest swamp: 41 miles. Nearest gas: Pump two.", "Swamp gas is mostly methane. So's Gus's north field. Did Gus fly?"],
				"won": "All right. We don't have a swamp. ...I'll put in for one.", "lost": "It's called drift, son. It blew in. Watch the step."},
			{"it": "WHAT COUNTS AS AN EMERGENCY", "says": "\"A noise that stopped\" isn't one, Norbert.", "well": ["Well, ACTUALLY, that's the worst kind. Something was making it. Now it's listening.", "Well, ACTUALLY, it's 911, not \"911 IF YOU'RE BUSY\"."], "note": ["I called at 3:02. By 3:04 it was even quieter.", "Emergency: from the Latin. It means \"to come out\". Something did."],
				"won": "Fine. You can have one noise a week. I'm writing \"noise\" on the calendar.", "lost": "Son, the refrigerator's allowed to stop. That's how it rests."},
			{"it": "WHETHER A MOWER'S A VEHICLE", "says": "It's got a seat and you were doing four miles an hour, son. In the drive-thru.", "well": ["Well, ACTUALLY, it's a chair with ambitions.", "Well, actually, if it was a vehicle, it'd have a horn. I do the horn myself."], "note": ["State code, section 12: \"motor carriage\". There's no carriage. There's a bag.", "I signaled. With my arm. For six blocks."],
		"won": "Fine. It's a chair. Then you were loitering, at speed.", "lost": "That's a citation, son. The paper kind. You like those."}]},
	"Mrs. Hendershot": {"patience": 18, "of": [3, 3, 1, 2], "way": "diary", "note": "Her diary cancels a footnote now and then",
		"ask": ["At what time was that, dear? I'll check.", "And which slipper was it, dear? The left?"], "story": ["In 1983, a man leaned on that fence. He's never been back.", "I had a budgerigar who made the same point. Better."],
		"shrug": ["Noted, dear.", "I've put \"mumbled\"."], "dig": ["2:14 AM, Norbert. The robe. The trash can. Shall I go on?", "I've seen you wave at a car that wasn't waving at you.", "You sang, on the fourth. To the hedge."],
		"topics": [
			{"it": "WHOSE HEDGE IT IS", "says": "The trunk's on my side, dear. The rest is visiting.", "well": ["Well, actually, a hedge belongs to whoever's hiding in it. That's me.", "Well, ACTUALLY, it leans toward US. It's made its choice."], "note": ["Survey of 1961: \"hedge, mutual\". MUTUAL.", "I've got a leaf in my pocket. It doesn't have your name on it."],
				"won": "Then you'll be the one trimming it. I've got the shears here, dear. I've had them behind my back.", "lost": "I planted it the day your mother moved in, dear. I've got the receipt. It says \"tall\"."},
			{"it": "WHETHER WATCHING IS SNOOPING", "says": "I sit by my own window. If things go past it, that's their business.", "well": ["Well, actually, you've got a second pair of binoculars. For guests.", "Well, actually, when I do it, it's research. There's a hat involved."], "note": ["Snoop: from the Dutch. \"To eat on the sly.\" You had a BISCUIT, Hendershot.", "I counted. The curtain moved fourteen times. There wasn't any wind."],
				"won": "Very well. I snoop. I'm extremely good at it. You hum when you think nobody's in, dear. It's rather nice.", "lost": "Snooping's when you hide it, dear. I wave."},
			{"it": "WHAT YOU CAN TELL FROM A TRASH CAN", "says": "Everything, dear. You've changed your cereal.", "well": ["Well, actually, that's what I WANT the can to say.", "Well, actually, it's not my cereal. It's a decoy cereal."], "note": ["I put out one can. You wrote down two. Who's the other one, Hendershot?", "The lid was at eleven o'clock. I left it at ten."],
		"won": "A decoy. ...I've written forty pages on that cereal, dear.", "lost": "You've also had a birthday. One candle. Oh, Norbert."}]},
	"Ms. Quill": {"patience": 18, "of": [4, 2, 1, 2], "way": "shush", "note": "Won't stand for two \"wells\" in a row",
		"ask": ["Which edition, Mr. Plunkett?", "And did you finish the book, or only the cover?", "Could you say that again, as a sentence?"], "story": ["A man argued with me in 2004. He's still in Biography.", "There's a book about that. You're sitting on it."],
		"shrug": ["Shh.", "Mm. It's a view."], "dig": ["You spelled \"evidence\" with two Vs. On the poster.", "Page 88. Ranch dressing. I know it was you.", "You've had the large print edition since March. We don't mind."],
		"topics": [
			{"it": "WHERE THE UFO BOOKS GO", "says": "Fiction, Mr. Plunkett. Between trolls and used cars.", "well": ["Well, ACTUALLY, they belong in travel.", "Well, actually, I moved them to Biography myself. Some of them are about friends."], "note": ["Dewey put it at 001.9. \"Mysteries.\" That's right next to Knowledge.", "The author has a PHOTO on the back. Would a liar have a photo?"],
				"won": "001.9. ...That's correct. I'd like you to know how much I dislike this.", "lost": "When one lands and applies for a card, I'll move them."},
			{"it": "WHETHER A BOOKMARK CAN BE FOOD", "says": "It was a chicken tender, Mr. Plunkett. In an atlas.", "well": ["Well, actually, it's flat, it's dry, and it kept my place.", "Well, actually, monks used bacon. PROBABLY."], "note": ["Corners get folded. Ribbons get lost. Nobody forgets a tender.", "It was in Belgium. It's STILL in Belgium. That's what a bookmark does."],
				"won": "I'll concede that it marked the page. All the way through to Portugal.", "lost": "The library's position is \"no gravy\", Mr. Plunkett. It's on the door. You're why it's on the door."},
			{"it": "WHETHER A LATE BOOK IS STILL A LOAN", "says": "It's been nine years, Mr. Plunkett. We've had its chair filled.", "well": ["Well, actually, a loan's got no end. That's what makes it trust.", "Well, ACTUALLY, I'm not late. I'm thorough."], "note": ["The stamp says \"MAY 4\". It doesn't say which.", "I've been keeping it warm. Has the library ever kept a book warm?"],
		"won": "Which May. ...I've stamped forty thousand books, and I never once put the year.", "lost": "The fine is now worth more than the building. We're considering selling you."}]},
	"Kiran": {"patience": 16, "of": [3, 2, 3, 1], "way": "hurry", "note": "He's on his break. Less time to answer",
		"ask": ["Is this about a refund, man?", "Do you want it in a bag?", "Did you try turning it off?"], "story": ["Guy yesterday said the same thing. About a toaster.", "My manager tried to win one of these. He's in lawn care now."],
		"shrug": ["Cool, cool.", "I just work here, man.", "Store policy."], "dig": ["You waved at the security monitor for ten minutes. That's you, man. That's a camera.", "Your loyalty card's got a loyalty card."],
		"topics": [
			{"it": "WHETHER TAPE SOUNDS BETTER", "says": "It hisses, man. That's the tape telling you to stop.", "well": ["Well, actually, the hiss is the room. It's the only honest instrument.", "Well, actually, you can fix a tape with a pencil. Try that on a cloud."], "note": ["I've got the same song on both. On tape, it's longer.", "Side B exists. Name another thing with a Side B. PANTS don't count."],
				"won": "Okay, the pencil thing's pretty good. I'll give you the pencil thing.", "lost": "We sell those now as \"vintage\", man. They're in the gift section. Next to the mugs."},
			{"it": "WHAT \"WATERPROOF\" MEANS", "says": "It means splashes, man. You took it in the lake.", "well": ["Well, ACTUALLY, \"proof\" means proof. I proved it. It's in the lake.", "Well, actually, a lake's only a splash that hasn't finished."], "note": ["The box shows a FISH, Kiran. What's the fish for?", "Page two: \"suitable for all weather\". I was under some weather."],
				"won": "The fish. Yeah. I've always wondered about the fish. Here, take a new one.", "lost": "That's the logo, man. The company's called Trout."},
			{"it": "IF THE EXTENDED WARRANTY'S A TRAP", "says": "It's nineteen dollars, man. I get a sticker if you say yes.", "well": ["Well, actually, if they thought it'd WORK, they wouldn't need to promise.", "Well, ACTUALLY, who's it extended from? Where's it been standing?"], "note": ["Page six. \"Not valid indoors.\" It's a lamp, Kiran.", "I had one on a toaster. The toaster died. The warranty CAME TO THE FUNERAL."],
		"won": "Not valid indoors. Huh. I've sold like two hundred of these.", "lost": "I got the sticker, man. You said \"yes, but\". That counts."}]},
	"Wanda": {"patience": 19, "of": [2, 4, 1, 2], "way": "yep", "note": "She'll agree with you if you aren't careful",
		"ask": ["You want gravy on that point, sugar?", "Who's been telling you that, hon?"], "story": ["My second husband argued like that. My third one didn't.", "Had a trucker cry on that stool. Same subject.", "There was a man who only ate beige. We buried him in a cream suit."],
		"shrug": ["Order's up.", "Mm. Pass me that cloth."], "dig": ["You asked for the kids' menu, sugar. Last Tuesday. You did the maze.", "I cut your pancakes up. I've never charged for it."], "yep": ["You know what, sugar? You're right.", "I was just saying that to Dot."],
		"topics": [
			{"it": "WHETHER A TENDER IS A NUGGET", "says": "Same bird, sugar. One's had a longer day.", "well": ["Well, ACTUALLY, a nugget's a shape. A tender's a calling.", "Well, actually, you can't dip a nugget with dignity. Your fingers go in."], "note": ["The Code of Honor, article one. I WROTE article one.", "A tender has a front and a back. Look at a nugget. Which way's it going?"],
				"won": "A calling. ...I'm putting that on the menu, sugar. You're not getting paid for it.", "lost": "I make them both out of the same bucket, hon. I've seen the bucket."},
			{"it": "HOW LONG YOU CAN SIT WITH ONE COFFEE", "says": "Till it's a different temperature than the room, sugar. That was Wednesday.", "well": ["Well, ACTUALLY, I'm not sitting with it. We're both just here.", "Well, actually, I bought the coffee. The stool came free. I'm using the free part."], "note": ["The sign says \"Sit as long as you like\". It doesn't say who \"you\" is. It's me.", "The record's six hours, ten minutes. There's a plaque. I made the plaque."],
				"won": "You keep the stool, hon. I'd only have to look at the wall.", "lost": "I've been topping it up, sugar. You've had fourteen. That's why you're talking like this."},
			{"it": "WHETHER PIE'S A BREAKFAST", "says": "It's got fruit in it, sugar. So's the parking lot.", "well": ["Well, ACTUALLY, it's a danish with a roof.", "Well, actually, breakfast isn't a food. It's a time. And I've just got up."], "note": ["Crust: wheat. Filling: apple. That's cereal and a FRUIT CUP. In a hat.", "The menu says \"Pie, all day\". Morning's IN the day. I looked it up."],
		"won": "In a hat. All right, hon. I'll put a sausage next to it and we'll call it legal.", "lost": "You had it last night too, sugar. That's not breakfast. That's a shift."}]},
	"Dot": {"patience": 13, "of": [3, 0, 3, 2], "way": "short", "note": "Hardly any patience, and she hits hard",
		"ask": ["Why?", "That it?", "You buying gas?"], "story": ["Knew a guy. Same."], "shrug": ["Nope.", "Pump's free.", "Uh huh."], "dig": ["You drive a mower, hon.", "You called me about a squeak. It was your shoe.", "Hat's on backwards."],
		"topics": [
			{"it": "HOW TO CHECK OIL", "says": "Stick. Look. Done.", "well": ["Well, actually, the stick only tells you what the oil WANTS you to know.", "Well, actually, you've got to let it settle. For a week. In the dark."], "note": ["The manual's got forty pages on it. You used three words.", "I dipped it twice. Two different answers. It's LYING, Dot."],
				"won": "Huh. ...No, I've got nothing. Huh.", "lost": "It's a mower, hon."},
			{"it": "WHETHER PUMP FOUR EXISTS", "says": "Doesn't.", "well": ["Well, actually, there's a three and there's a five. Explain the gap.", "Well, actually, there's a hose there. It's humming. Put your EAR on it."], "note": ["Receipt, 1997. \"Pump 4: $6.\" Mom's got it framed.", "Four concrete bases. Three pumps. That's a missing pump."],
				"won": "Don't go telling people.", "lost": "There's no five either. That's the vacuum."},
			{"it": "IF THE AIR SHOULD BE FREE", "says": "Air's a dollar.", "well": ["Well, ACTUALLY, it's already mine. I've been using it.", "Well, actually, you're not selling air. You're selling a hose."], "note": ["There's five quadrillion tons of it. That's a LOT of dollars, Dot.", "I brought my own. In a bag. You charged me for the bag."],
		"won": "Fine. Hose is a dollar.", "lost": "Then hold your breath."}]},
	"Gus": {"patience": 21, "of": [2, 2, 2, 0], "way": "yep", "note": "Agrees with you, and means it",
		"ask": ["You all right, Norb?", "Is that a yes?"], "story": ["Had a cow with that opinion.", "It rained, the day my father said that. He quit saying it."], "shrug": ["Yep.", "Could be.", "Tuesday."], "dig": ["Cow's scared of the hat."], "yep": ["Yep. That's right.", "I'd say so.", "That's what I always thought."],
		"topics": [
			{"it": "WHETHER COWS CAN COUNT", "says": "One of 'em can. She don't like to be asked.", "well": ["Well, actually, they stand in groups. You don't get groups without math.", "Well, ACTUALLY, they know when one's missing. That's SUBTRACTION."], "note": ["Four stomachs. That's a cow, keeping tally.", "I showed her three fingers. She blinked FOUR times. She's checking my work."],
				"won": "I'll tell her you stuck up for her.", "lost": "She says it's eleven, whatever you were going to ask."},
			{"it": "THE RIGHT WAY TO LEAN ON A FENCE", "says": "There's one elbow, and there's two elbow.", "well": ["Well, actually, there's a third way. It's hip. Nobody TEACHES it anymore.", "Well, actually, the fence is leaning on you, Gus. Think about it."], "note": ["I fell over yours at 4:15. It wasn't built for a novice.", "Physics. Every lean has an equal and opposite post."],
				"won": "Hip. ...Well, I'll be. That's comfortable.", "lost": "You're in the trough, Norb."},
			{"it": "WHAT THE SCARECROW'S FOR", "says": "He's not for anything. He just turned up.", "well": ["Well, ACTUALLY, it's a crow he's scaring. It's in the name.", "Well, actually, he's got my COAT on, Gus. I've been looking for that coat."], "note": ["Eleven crows on him, Tuesday. One of them had the chair.", "He faces the road at night. He faces the house by day."],
		"won": "I figured he was yours.", "lost": "He says it's his coat, Norb."}]},
	"Brad": {"patience": 15, "of": [2, 3, 2, 3], "way": "loud", "note": "Gets personal. For the camera",
		"ask": ["Bro, do you even have a channel?", "Is that a source or a sandwich?"], "story": ["So I did a video on this. Eleven minutes. Smash that button.", "My old roommate believed that. He's a dentist now, so."],
		"shrug": ["Debunked.", "Bird.", "Next."], "dig": ["Nice cape, bro.", "Your mom subscribed to me. She's got the bell on.", "It's a FEDORA, bro."],
		"topics": [
			{"it": "WHETHER THE SKY IS EVEN INTERESTING", "says": "It's air, bro. Then more air. Then it's night.", "well": ["Well, ACTUALLY, it's the only thing everybody's under. That's called a lead.", "Well, actually, you've filmed it four hundred times. For something that isn't there."], "note": ["Your video, minute six. You flinched at a cloud.", "The sky's older than your channel. It's got better numbers."],
				"won": "Okay, the cloud thing. I thought we edited that out. Don't post that.", "lost": "That's going in the video, bro. I'm calling it \"MAN LOSES TO AIR\"."},
			{"it": "WHO WAS HERE FIRST", "says": "I've been debunking since ninth grade, bro.", "well": ["Well, ACTUALLY, I've been wrong since kindergarten. I mean right.", "Well, actually, you can't have a debunk without a bunk. I'm the bunk."], "note": ["My first post: 2007. Yours: a photo of your abs. 2012.", "There's a stool in the diner with a dent. That's my DENT, Brad."],
				"won": "I'm not saying you invented me. ...I'm not saying that on camera.", "lost": "Forty one thousand followers, bro. You've got a guy called FirstGuy."},
			{"it": "IF ANYBODY'S EVER READ THE COMMENTS", "says": "I've got a guy for that, bro. He cries.", "well": ["Well, actually, I've read all of yours. I WROTE half of them.", "Well, actually, a comment's a letter that's brave enough to be wrong in public."], "note": ["\"nice vid\", 2016. You pinned that. It was your mother, Brad.", "Four hundred and six people said \"first\". Do the math."],
		"won": "You're TruthHound? You're the guy who corrects my captions? ...They're better now. Thanks.", "lost": "Comments are off, bro."}]},
	"Regular Steve": {"patience": 17, "of": [3, 3, 2, 1], "way": "odd", "note": "Nobody knows what he's going to do next",
		"ask": ["IS THIS A QUARREL OR A DANCE?", "DO I WIN THE HAT?", "WHICH OF US IS THE LOUD ONE?"], "story": ["I TOO WAS A CHILD. IT WAS SHORT. I WAS SHORT.", "ONE TIME, I HAD A LAWN. THIS IS THAT TIME."],
		"shrug": ["I AM MOVING MY SHOULDERS. THAT IS ALL OF THEM.", "HA. HA. WEATHER."], "dig": ["YOUR FACE HAS A SECOND FACE GROWING ON IT.", "I HAVE SEEN YOUR KNEES. THEY ARE THE SAME AS EACH OTHER."],
		"topics": [
			{"it": "WHAT LAMPS ARE FOR", "says": "THEY ARE FOR LUNCH. I MEAN, THEY ARE FOR A ROOM.", "well": ["Well, actually, you look at things BY them. Not at them. And not with your mouth.", "Well, actually, that one's still got the price on it. So's your tie."], "note": ["The box says \"60 watts\". It doesn't say \"serves four\".", "There's a bite out of the shade, Steve. It's YOUR bite. I've got a cast."],
				"won": "I SURRENDER THE LAMP. PLEASE. TAKE IT BEFORE I AM HUNGRY.", "lost": "THEN WHY IS IT WARM. ANSWER THAT. THEN WHY IS IT WARM."},
			{"it": "HOW MANY EYES IS NORMAL", "says": "TWO. I LOOKED IT UP. TWO IS THE NUMBER.", "well": ["Well, actually, nobody's ever had to look that UP, Steve.", "Well, actually, it's two in the front. You're counting like there's a back."], "note": ["You blinked one at a time. Left. Right. Then the tie moved.", "Potatoes have nine. Nobody calls a potato normal."],
				"won": "YOU HAVE BEATEN ME. I WILL NOW CLOSE BOTH. AND ALSO THE OTHERS. I MEAN BOTH.", "lost": "TWO IS THE NUMBER. I HAVE THE CARD. IT IS FROM A SHOP."},
			{"it": "WHAT A HANDSHAKE IS", "says": "IT IS WHEN TWO ARMS AGREE.", "well": ["Well, actually, you've got to let GO at the end, Steve. It's been a minute.", "Well, ACTUALLY, it's one hand. You brought three."], "note": ["Two pumps for business. Three for a wedding. You did forty one. I'm married now.", "The hand's meant to be attached. To the same person."],
		"won": "TAKE IT BACK THEN. I HAVE A DRAWER OF THEM. OF HANDSHAKES. I MEAN FRIENDS.", "lost": "AND YET YOU ARE STILL HOLDING IT."}]},
	"Zib": {"patience": 17, "of": [3, 3, 1, 1], "way": "yep", "note": "He's only pleased to be asked",
		"ask": ["Do YOU say \"well, actually\"? We say it with a click.", "Is this what friends do? Is this it?"], "story": ["I had this argument once. With the wall. I lost.", "My mother says the same thing. Then she vacuums."], "shrug": ["That's fair. That's also canon.", "Hm. In the director's cut, maybe."], "dig": ["You breathe through the mouth when you're losing. So do I."], "yep": ["YES. EXACTLY. That's what I've been saying.", "I've got that on a shirt."],
		"topics": [
			{"it": "WHICH ONE OF US IS THE ALIEN", "says": "From here, it's you. I checked on a map.", "well": ["Well, ACTUALLY, I was the one looking. The alien's whoever's found.", "Well, actually, you've got the ship. That's a very alien thing to have."], "note": ["Dictionary: \"belonging to a foreign place\". I don't belong in ANY of them. I win.", "Three TV shows and a cereal agree with me."],
				"won": "I'm the alien. I'm the ALIEN! I've got to tell Mom.", "lost": "It says \"HUMAN\" on your visitor pass. In red. With a little skull."},
			{"it": "WHETHER THE CHAIR RECLINES TOO FAR", "says": "There's no \"too far\". There's only \"the floor\".", "well": ["Well, actually, past eleven clicks it's a bed. And then you've got to make it.", "Well, actually, the best angle's 112 degrees. You can see the snack AND the screen."], "note": ["I've still got the mark. On the wall. From the back of my head.", "Chairs have a warranty. It ends at \"supine\"."],
				"won": "112. Hang on. Hang on. ...Oh. Oh, that's home.", "lost": "I haven't seen my own feet since spring. I'm not going back."},
			{"it": "WHICH SEASON WAS THE BEST ONE", "says": "Four. The one where you fell in the lake.", "well": ["Well, ACTUALLY, I was pushed. By a duck. The show left out the duck.", "Well, ACTUALLY, there aren't seasons, Zib. That was my life."], "note": ["Season two had the van. EVERYBODY likes the van.", "I've had my birthday in every one. You can't do that with a show."],
		"won": "We all cried at the duck. We just didn't know it was the duck.", "lost": "Four's got the hat on fire. I'm sorry. It's four."}]},
}

## For anybody else who's standing about.
const ANYONE := {"patience": 14, "of": [3, 3, 2, 2], "way": "", "note": "",
	"ask": ["Are you all right?", "Is this for a school thing?", "Do I know you?", "What was the question?", "Can this be quick?", "Are you from the bank?"],
	"story": ["My cousin says that. He lives in a van. By choice.", "I read about that once, at the dentist.", "I saw a man do this at an airport. They let him go.", "We had a dog who'd look at you like that."],
	"shrug": ["Okay.", "Huh.", "I suppose.", "I'll have to ask my wife.", "Takes all sorts."],
	"dig": ["Does your mother know you're out here?", "Have you rehearsed this? You've got a card.", "Is that a cape?", "I think your sandal's on the wrong foot."]}
const ANY_TOPICS := [
	{"it": "WHETHER IT'S A TRILBY", "says": "Nice fedora.", "well": ["Well, ACTUALLY, it's a trilby. The brim's narrow. Like my patience.", "Well, actually, a fedora's got two inches and a half. This has one and seven eighths. I've measured."], "note": ["BrimWatch, 2003. There's a diagram. I'm IN the diagram.", "It's named after a play. So's yours. If you had one."],
		"won": "Okay! It's a trilby! What do I get?", "lost": "It says \"FEDORA\" inside it. I can see it from here."},
	{"it": "WHETHER TIME FEELS FASTER LATELY", "says": "Is it Thursday already?", "well": ["Well, actually, the days are the same. It's YOU that's got shorter.", "Well, actually, my watch has been at 4:10 since March. It's been a lovely March."], "note": ["A week in 1994 had nine days in it. I was there. I felt every one.", "They took a second off in 2016. Nobody's asked who's GOT it."],
		"won": "You know, I did feel something go, in 2016.", "lost": "I think that was the bell. I've got to run. See? Fast."},
	{"it": "THE BEST SEAT ON A BUS", "says": "I just sit where there's room.", "well": ["Well, actually, it's third from the back, on the left. The heater's there, and so's the truth.", "Well, actually, \"where there's room\" is how they CATCH you."], "note": ["I've ridden the Number 9 seventeen times. I've got a chart. It's got wind on it.", "The driver only checks one mirror. Guess which seat it can't see."],
		"won": "Third from the back. I'm going to try that. I don't even need the bus.", "lost": "That's the seat with the stain."},
	{"it": "WHAT A PIGEON KNOWS", "says": "They're just birds, aren't they?", "well": ["Well, ACTUALLY, they come home from anywhere. I get lost at the mall.", "Well, actually, one of them's been behind you this whole time. NODDING."], "note": ["Thirty two pigeons got medals in the war. How many have you got?", "They walk like they've remembered something. Every step."],
		"won": "He IS nodding. How long's he been nodding?", "lost": "He's eating a button."},
	{"it": "WHETHER YOU CAN BE EARLY FOR NOTHING", "says": "I'm just waiting.", "well": ["Well, ACTUALLY, waiting's when you know what for. This is a stakeout.", "Well, actually, I've been early for things that never happened. I was the only one who made it."], "note": ["The sign says \"back in five minutes\". It's said it since 1988. I've got it on film.", "If nobody comes, you were first. Write that down."],
		"won": "So I'm winning? I've been winning since ten o'clock?", "lost": "My ride's here."},
	{"it": "HOW TO SAY \"GIF\"", "says": "I've never had to.", "well": ["Well, actually, there's four ways. Three of them get you banned.", "Well, actually, the man who made it said it wrong. I've WRITTEN to him."], "note": ["Page nine of the thread. There are 2,114 pages.", "I lost a friend over this. FirstGuy. He came back. He said it worse."],
		"won": "I'll just say \"the moving picture\".", "lost": "I'd say it with a J. ...Are you okay? Do you need some water?"},
	{"it": "WHETHER SOUP IS A DRINK", "says": "I had soup earlier.", "well": ["Well, actually, you DRANK soup. Unless you chewed it. Did you chew it?", "Well, actually, a spoon's only a cup with a long neck."], "note": ["Soup comes in a mug at the bank. Nothing at the bank is a meal.", "Cereal's soup. I've proved that. I'm not doing it again."],
		"won": "I did chew it. I've been chewing it for years. Why did nobody say?", "lost": "It had a crouton in it."},
	{"it": "WHO'S IN CHARGE OF THE MOON", "says": "Isn't it just up there?", "well": ["Well, ACTUALLY, \"just up there\" is a position. Somebody holds that position.", "Well, actually, it's got a flag in it. You don't put a flag in a thing with no boss."], "note": ["It's kept the same face to us for four billion years. That's manners. Or it's hiding its back.", "Tides. That's a MONTHLY payment."],
		"won": "I've never thanked it. I feel terrible.", "lost": "I'll look it up when I get home. Oh, look. Home."},
	{"it": "WHETHER A TOMATO'S A FRUIT", "says": "I just need it for a sandwich.", "well": ["Well, ACTUALLY, it's a berry. So's a banana. A strawberry isn't. Sit down.", "Well, actually, it's a fruit that got in with the wrong salad."], "note": ["Supreme Court, 1893. They called it a vegetable. It had no lawyer.", "It's got seeds. So has GRAVEL, according to a man I know."],
		"won": "A berry. I've been putting berries on burgers.", "lost": "Then why isn't it in the pie?"},
	{"it": "IF YOU CAN FOLD A FITTED SHEET", "says": "I just sort of ball it up.", "well": ["Well, ACTUALLY, that's what they're counting on.", "Well, actually, it's got four corners and no sides. It's a TRAP with a thread count."], "note": ["There's a video. The woman in it has never been seen again.", "I did it once. In 2013. Nobody was home."],
		"won": "So it's not just me? It's not just ME?", "lost": "I've got a guy who does it. He's my husband."},
	{"it": "WHO INVENTED THE HIGH FIVE", "says": "Everybody knows what a high five is.", "well": ["Well, actually, it was invented in 1977. Before that, people just STOOD there.", "Well, actually, the low five came first. We went up. Ask yourself why."], "note": ["Eleven Tuesdays I've held my hand out. That's a study.", "A five needs a SECOND person. It's basically a contract."],
		"won": "Before 1977 they just stood there. That's so sad.", "lost": "Up high. ...Too slow."},
	{"it": "WHETHER THE MALL FOUNTAIN GRANTS WISHES", "says": "I threw a dime in once.", "well": ["Well, ACTUALLY, a dime's only a maybe. You want a quarter.", "Well, actually, somebody's GETTING those coins. There's a man with a net and a very good car."], "note": ["I wished for a hat. I have a hat. Explain that.", "Twelve dollars in it on Monday. None on Tuesday. That's a lot of wishes for a janitor."],
		"won": "So where's my pony?", "lost": "It worked, though. I wished you'd stop following me. Any minute now."},
	{"it": "HOW LONG A MINUTE IS", "says": "I'll only be a minute.", "well": ["Well, ACTUALLY, nobody's ever been a minute. I've timed them.", "Well, ACTUALLY, it's sixty seconds. But whose seconds?"], "note": ["My mother's minute: eleven. The dentist's: forty. HIS clock's got no hands.", "I counted one once. I got to fifty eight."],
		"won": "I've never been a minute. Not once. My poor kids.", "lost": "That was four. You've had four."},
	{"it": "WHETHER GEESE KNOW WHERE THEY'RE GOING", "says": "South, isn't it?", "well": ["Well, ACTUALLY, the one in front's guessing. The rest are being polite.", "Well, ACTUALLY, it's a V. For what? Nobody's asked."], "note": ["I followed them once. They went to a golf course.", "They swap leaders every mile. That's not teamwork. That's blame."],
		"won": "They looked so sure. They always look so sure.", "lost": "One's looking at you. I'd go."},
	{"it": "IF ELEVATOR BUTTONS DO ANYTHING", "says": "I press it twice, to be safe.", "well": ["Well, actually, the CLOSE DOOR one isn't even PLUGGED IN.", "Well, actually, it comes when it likes. You're only telling it you're sad."], "note": ["I pressed one for an hour. The building had one floor.", "There's no thirteen. So who's on fourteen?"],
		"won": "Not plugged in. All those years. All that pressing.", "lost": "This is my floor. This is a parking lot, but it's my floor."},
	{"it": "WHAT'S IN A HOT DOG", "says": "I try not to think about it.", "well": ["Well, ACTUALLY, that's step one. Of what they want.", "Well, actually, it's not hot, and it's not a dog. That's two lies in one bun."], "note": ["Ten in a pack. Eight buns. Somebody's EATING the other two.", "It says \"meat\". In QUOTES. On the PACKET."],
		"won": "Two lies in one bun. And I PAID for it.", "lost": "Mustard, mostly."},
]

## What Mom's got ready, when he's beaten nearly everybody else.
const FINAL := {"it": "WHETHER HE NEEDS A JACKET", "says": "I've heard you've been winning, sweetie. Take a jacket.", "well": ["Well, actually, cold's only a lack of heat. I've got a lack of a lack.", "Well, ACTUALLY, I'm already in a coat. It's got a lining, Mother."],
	"note": ["The low tonight's fifty four. I've stood in fifty two. In sandals.", "The jacket's got a TOGGLE, Mom. I'm a grown man. I can't be seen with a toggle."],
	"won": "You're right, sweetie. You don't need one. You're a grown man, and you'll know if you're cold.", "lost": "It's in your hand, hon. You've been holding it since \"well\"."}

const TITLES := [[0, "Unheard"], [1, "Man With A Point"], [3, "Town Pedant"], [6, "Pedant, First Class"], [10, "County Pedant"], [15, "Pedant Without Borders"], [22, "The Actually"]]
const START := 12


const MEDALS := {"db_ten": ["The Golden Footnote", "Ten people. I was right at ALL of them.", "Win a debate with ten different people."], "db_combos": ["The Full Repertoire", "Eight ways to say the same thing. The thing's \"no\".", "Find the first eight combos."], "db_mic": ["Headliner", "Ten in a row. They had to turn the LIGHTS off.", "Out-argue ten people in a row at the open mic."],
	"db_cup": ["The County Cup", "The handle's loose. It's ALWAYS been loose.", "Win the cup at the open mic."]}

const FIRST := [["Norb", "Well..."], ["Norb", "...ACTUALLY."]]
## What he says walking away: [won, lost].
const AFTER := [["I'd like that in writing.", "Another one. I've got a gift. It's mostly breath.", "Education. It's like helping, but they don't THANK you.", "I'll put that on the forum. TWICE.",
	"That's the thing about being right. It's lonely.", "I didn't even use the good footnote.", "They'll thank me. In about nine years.", "I'd shake their hand, but I've got a finger up.", "My jaw hurts. That's what winning is.", "Somebody should've been writing that down. I was. In my head.",
	"I'm not gloating. This is my ordinary face.", "They said \"okay\". That's Latin for \"you win\"."], ["I LET that happen.", "I've thought of something. I've just thought of it. It's perfect. It's too late.", "They'll be up all night. Thinking about how they won.", "I wasn't warmed up. You've got to warm the JAW up.",
	"They had facts. Nobody told me there'd be facts.", "I'm asking for a recount.", "I'll win it in the shower. I'll win it in there for weeks.", "That's one opinion. It's the RIGHT one, but it's only one."]]


## The next one of those, so that it's a while before he says any of them again.
static func _parting(lost: int) -> String:
	var k := "parting%d" % lost
	box()[k] = int(box().get(k, -1)) + 1
	return AFTER[lost][int(box()[k]) % AFTER[lost].size()]


# ================================================================ starting one

static func chat(s: Story, who: String) -> Array:
	if G.hero != "Norb" or G.chapter < 2 or not Pace.open("debate") or not s.g.at_large() or not s.g.place.folk.has(who) or who.begins_with("Guard"): return []
	return [["Well, actually... (debate)", Debate.start.bind(s, who)]]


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
		await s.say("Norb", _parting(0))
	elif score == 0.0:
		await s.say(who, t_.lost)
		await s.say("Norb", _parting(1))
	else: await s.say("Norb", "I'm leaving. That's not losing. That's leaving.")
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
		if now_ != before: g.ui.toast("He's now: " + now_, "%d %s out-argued. He's telling people it's a title." % [beaten(), "person" if beaten() == 1 else "people"], UI.AMBER)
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
	if id == "db_mic": return int(box().get("mic", 0)) >= 10
	if id == "db_cup": return int(box().get("cups", 0)) > 0
	return beaten() >= 10 if id == "db_ten" else COMBOS.slice(0, 8).all(func(q: Array) -> bool: return knows(q[0]))


static func final_due() -> bool:
	return beaten() >= 10 and not box().get("final", false)


# ================================================================ the open mic

## People who only turn up for that.
const REGULARS := {
	"Gavin The Auctioneer": {"patience": 17, "of": [2, 3, 1, 2], "way": "hurry", "note": "Talks fast. Less time to answer",
		"ask": ["Do I hear a reason? Do I hear two? Two reasons, the man in the hat!", "Any advance on \"because\"?"], "story": ["Sold a barn once with the family still in it. They came to nine hundred.", "Going once. That's a true story. Going twice."], "shrug": ["No bid.", "Pass. Next lot."], "dig": ["What am I bid for the cape? ...Nothing. Nothing for the cape.", "Lot 14: one gentleman, slight wear."],
		"topics": [{"it": "WHAT ANYTHING'S WORTH", "says": "Whatever two fools'll pay for it, sir. I only need the one.", "well": ["Well, actually, worth's on the inside. That's why they shake the box.", "Well, actually, I've got a cup you can't put a price on. I've tried. It's got a chip."], "note": ["1954 hat. Went for eleven dollars. I'd have paid twelve. I had to go to bed.", "You sold a barn, Gavin. With a FAMILY in it."],
		"won": "Sold! To the gentleman. I don't know what. But sold.", "lost": "Going once. Going twice. Gone, sir. That was you."}]},
	"Marjorie And Little Pete": {"patience": 18, "of": [3, 2, 1, 3], "way": "yep", "note": "One of them agrees with you. It's the puppet",
		"ask": ["Pete wants to know if that's your real beard.", "What do YOU think, Pete?"], "story": ["We did a cruise once, Pete and me. They only paid for one lunch.", "He was a chair leg, before. He doesn't like to talk about it."], "shrug": ["Pete's thinking.", "*the puppet looks at the ceiling*"], "dig": ["Pete says your sandals are crying.", "Pete says things. I can't stop him. I've tried a sock."], "yep": ["\"HE'S RIGHT, MARJORIE.\" ...Pete!", "\"I LIKE HIM.\" You like everybody, Pete."],
		"topics": [{"it": "WHO'S DOING THE TALKING", "says": "It's all Pete, love. I'm only here for the arms.", "well": ["Well, ACTUALLY, your lips moved. Pete's didn't. Pete's the better actor.", "Well, actually, if he's doing the talking, who's paying his rent?"], "note": ["I watched your throat. It said \"bottle of beer\". It said \"gottle\".", "He's got a hole in the back, Marjorie. So's my case. I mean yours."],
		"won": "\"HE GOT US, MARJORIE.\" ...He did, Pete. He got us.", "lost": "\"GOODNIGHT, EVERYBODY!\" He always gets the last word. I don't know how."}]},
	"A Lawyer From Toledo": {"patience": 20, "of": [4, 1, 2, 2], "way": "diary", "note": "Objects to a footnote now and then",
		"ask": ["And where were you on the night of any of this?", "Is that hearsay, or did somebody say it?", "Yes or no. ...I haven't asked it yet."], "story": ["I once cross-examined a parrot. It settled."], "shrug": ["No further questions.", "Let the record show he shrugged first."], "dig": ["Isn't it true that you live downstairs?", "I put it to you that it's a fedora."],
		"topics": [{"it": "WHETHER ANY OF THIS IS ADMISSIBLE", "says": "Objection.", "well": ["Well, actually, you can't object. I haven't started. That's a PRE-jection.", "Well, actually, I'm my own lawyer. My client's innocent, and he's got a lovely voice."], "note": ["Exhibit A: this napkin. Exhibit B: what's ON the napkin.", "Habeas corpus. \"You have the body.\" I've got all of mine, thank you."],
		"won": "I'd like a recess. I'd like to call my father. He always said Toledo.", "lost": "Sustained. I can do that. I checked. Nobody's in charge here."}]},
	"The Town Crier (Retired)": {"patience": 19, "of": [1, 4, 1, 3], "way": "loud", "note": "Gets personal, at volume",
		"ask": ["WHO GOES THERE? ...FORCE OF HABIT."], "story": ["TEN O'CLOCK, AND ALL'S WELL! IT'S FOUR. BUT IT WAS TEN ONCE.", "THEY REPLACED ME WITH A SIGN! THE SIGN FELL DOWN!", "I ANNOUNCED MY OWN WEDDING! SHE HADN'T SAID YES YET!"], "shrug": ["HM!"], "dig": ["HEAR YE! THE MAN'S PRACTICED THIS IN THE MIRROR!", "OYEZ! HIS FLY! OYEZ!"],
		"topics": [{"it": "WHAT TIME IT IS", "says": "FOUR O'CLOCK! AND ALL'S WELL!", "well": ["Well, actually, it's 4:10, and I can think of THREE things that aren't.", "Well, ACTUALLY, all's never well. Somebody's always got a splinter."], "note": ["My watch has two hands. Yours are full of bell.", "You said \"four\" at four, and you're still saying it. It's moved."],
		"won": "IT'S FOUR TEN! AND HE'S RIGHT! AND I'M GOING HOME!", "lost": "CAN'T HEAR YOU! BELL!"}]},
}
## The other one. He turns up at the mic, a round later every time, till there's nothing left to settle but the cup. Then it's most nights.
## when: which round he's waiting in. before, won and lost: what's said around it.
const PYM := {"patience": 20, "of": [3, 1, 2, 3], "way": "diary", "note": "He's got footnotes for your footnotes",
	"ask": ["Technically, is that a question?", "Do you say \"whom\"? You ought to. I'd have noticed.", "And you've measured that, have you? With what?"], "story": ["I once corrected a clock. In a bank. They've kept it the way I left it.", "My aunt says I was born two weeks late, with an explanation."], "shrug": ["Debatable.", "Technically, yes. ...Technically."], "dig": ["That's a stingy brim. I'm not being rude. That's what it's called.", "There's a hole in your argument. No, lower. In the cape."],
	"topics": [
		{"it": "WHO SAID IT FIRST", "says": "Well, technically.", "well": ["Well, ACTUALLY, it's \"well, ACTUALLY\". I've been saying it since school.", "Well, actually, \"technically\" is only \"actually\" with a TIE on."], "note": ["I said it at my own christening. There's a tape.", "\"Technically\": from the Greek. \"Actually\": from me."], "won": "I'll allow it. I won't enjoy it. I'll allow it.", "lost": "Technically, that's a win. I'd have it looked at."},
		{"it": "TRILBY OR BOWLER", "says": "It's a bowler. It's the last hat anybody finished.", "well": ["Well, actually, a bowler's a helmet that lost its nerve.", "Well, ACTUALLY, you can't tip a bowler. You can only lift it. Like a lid."], "note": ["1849. Made for gamekeepers. So BRANCHES wouldn't get them. Where's your branch, Leonard?", "It's got no dent. A hat with no dent has never been held."], "won": "...It has never been held. That's quite right. That's none of your business, and it's quite right.", "lost": "It's domed. Everything slides off. So did that."},
		{"it": "WHO'S THE COUNTY CHAMPION", "says": "I am. There's a cup. It's in my aunt's cabinet, next to the shepherdess.", "well": ["Well, actually, you can't be champion of a thing nobody else entered.", "Well, ACTUALLY, 1988 was a long time ago. I've had teeth since then."], "note": ["County Debating Cup, 1988. Entries: ONE. It's in the paper, Leonard.", "They held it the same night as the moon eggs finale. Everybody was in."], "won": "Nobody came. I'd done cards. I'd done them in two colors. I stood there, and they gave it to me, and they turned the lights off.", "lost": "Undefeated. Since 1988. Technically."},
		{"it": "THE CUP", "says": "I've brought it. If it's going to be won, it ought to be won.", "well": ["Well, actually, I've waited my whole LIFE for somebody to say that.", "Well, actually, I'd have come. In 1988. If I'd known. I'd have come in a cape."], "note": ["You've used eleven footnotes tonight, Leonard. I checked them. They were all good.", "My mother's saved a shelf. She's had it saved since I was seven."], "won": "Well, technically... no. No, I don't have one. That was just very good.", "lost": "Mine. Again. ...You'll be here next week, though? You'll come and get it?"},
		{"it": "WHETHER TOAST IS COOKED TWICE", "says": "Thursday again. I've brought notes. Toast.", "well": ["Well, ACTUALLY, bread's cooked. Toast's convinced.", "Well, actually, if it's cooked twice, then what's a crumb?"], "note": ["Biscuit. From the Latin. \"Cooked twice.\" So toast's a BISCUIT, and you're welcome.", "I asked the toaster. It popped at \"NO\"."], "won": "Yours, then. Watch the handle, it's loose. It's always been loose. See you Thursday.", "lost": "I'll take that home, then. My aunt's kept the gap. See you Thursday."},
		{"it": "WHICH WAY A DOOR OPENS", "says": "Every door's a pull, from one side or the other. Discuss.", "well": ["Well, ACTUALLY, mine sticks. It's a push and a pull. It's a relationship.", "Well, actually, a door doesn't open. The ROOM does."], "note": ["I've pushed a door that said \"pull\" for six years. It gave up. It's a push now.", "The library's got one that slides. You didn't have a side for that."], "won": "I'd never considered the room. I'll have to go home and look at it.", "lost": "And that's shut. Cup, please."}],
	"when": [2, 3, 4, 6],
	"before": [
		[["Leonard Pym", "Well, technically, it's MY turn."], ["Norb", "...What did you say?"], ["Leonard Pym", "\"Technically.\""], ["Norb", "Wanda. WANDA. There's another one."], ["Wanda", "I see him, sugar."]],
		[["Leonard Pym", "I've been home. I've typed it up. You made two errors on Tuesday."], ["Norb", "I made one. The other one was a trap."], ["Leonard Pym", "It's a bowler, by the way. You were looking."]],
		[["Leonard Pym", "I ought to have said. You're arguing with the county champion."], ["Norb", "There's a champion?"], ["Leonard Pym", "There's a cup."], ["Norb", "There's a cup?!"]],
		[["Leonard Pym", "I told my aunt there was somebody. She said \"a girl?\" I said no. Better. He's got sources."], ["Norb", "What's in the bag, Leonard?"], ["Leonard Pym", "It wants a polish. I didn't like to, till I knew who for."]]],
	"after": [
		[["Norb", "Who WAS that?"], ["Wanda", "Leonard Pym. Lives with his aunt, over the bridge. He sent back a glass of water once."], ["Norb", "...What was wrong with it?"], ["Wanda", "He told me, sugar. At length."]],
		[["Norb", "He's insufferable."], ["Wanda", "Mm hm."], ["Norb", "He's got a CARD INDEX, Wanda. In his coat. It's got tabs."], ["Wanda", "You want me to tell him you're here Thursdays?"], ["Norb", "...I'm here Thursdays."]],
		[["Norb", "Leonard. I'd have come."], ["Leonard Pym", "You'd have been a child."], ["Norb", "I'd have had notes."], ["Leonard Pym", "...I believe you would."]],
		[["Leonard Pym", "It's yours. Keep it dry. The little man on top comes off, so don't let anybody hold him."], ["Norb", "I'm not KEEPING it."], ["Leonard Pym", "It's a cup. You won it. That's what they're for."], ["Norb", "It's a CUP, Leonard. You've got to come and try and get it back. Every week. That's what they're for."],
			["Leonard Pym", "..."], ["Leonard Pym", "Well, technically, that would make it a league."], ["Wanda", "I'll get you boys a booth."]]]}


## Which of his it is tonight: how far their story's got, or one of the ordinary Thursdays after it.
static func pym_topic() -> Dictionary:
	var at := int(box().get("pym", 0))
	return PYM.topics[at] if at < 4 else PYM.topics[4 + int(box().get("cups", 0)) % 2]


static func pym_due(n: int) -> bool:
	var at := int(box().get("pym", 0))
	return n == (int(PYM.when[at]) if at < 4 else 5)


## What's written on the cards, for one night only: [name, what it does].
const CARDS := {
	"deep": ["Speak From The Belt", "a \"well\" hits 1 harder"], "sad": ["Think Of The Prequels", "a sigh hits 1 harder"], "ink": ["Smaller Writing", "a footnote hits 1 harder"], "brim": ["A Stiffer Brim", "tipping the hat takes 1 more off"],
	"combo": ["Practiced In The Mirror", "combos hit 2 harder"], "lungs": ["Took The Stairs", "2 more breath"], "prep": ["Did The Reading", "start with a footnote"], "thick": ["Thicker Coat", "3 more dignity"],
	"slow": ["Clear The Throat", "40% more time to answer"], "tells": ["Sat In The Front Row", "always see what's coming next"], "water": ["Glass Of Water", "get back 2 more dignity between rounds"], "pie": ["Wanda's Slid Him A Pie", "all his dignity back, now"],
}


static func people(p: Place) -> void:
	if p.key != "pudding" or p.things.has("db_mic") or G.chapter < 2: return
	p.put("micstand", MIC.x, MIC.z, 0, {}, {"id": "db_mic", "name": "Open mic. Every night. Nobody's signed up", "reach": 1.4})

const MIC := Vector3(19.6, 0, 57.5)


static func verb(id: String) -> String:
	return "Take the open mic" if id == "db_mic" else ""


static func wants(id: String) -> bool:
	return id == "db_mic" and not box().has("mic_seen")


static func use(s: Story, id: String) -> bool:
	if id != "db_mic": return false
	await mic(s)
	return true


## Who's next. The ones who only come for this are every third; the rest are whoever's in.
static func rival(n: int, seen: Array) -> String:
	if n % 10 == 0: return "Mom"
	var l: Array = REGULARS.keys() if n % 3 == 0 else PEOPLE.keys().filter(func(k: String) -> bool: return k not in ["Mom", "Zib"])
	var left: Array = l.filter(func(k: String) -> bool: return k not in seen)
	return (left if not left.is_empty() else l).pick_random()


static func deal(have: Array) -> Array:
	var l: Array = CARDS.keys().filter(func(k: String) -> bool: return not (k == "tells" and k in have) and not (k == "prep" and have.count(k) > 2))
	l.shuffle()
	return l.slice(0, 3)


static func mic(s: Story) -> void:
	var g := s.g
	var b := box()
	g.lock()
	if G.hero != "Norb" or not s.cases_open():
		await s.say("Norb", "Not now. I'd want to prepare.")
		g.hush()
		g.loose()
		return
	if not b.has("mic_seen"):
		b["mic_seen"] = 1
		await s.say("Wanda", "It's for singing, sugar. We've had it since March. It's mostly held up the pie list.")
		await s.say("Norb", "I'm not going to SING, Wanda.")
		await s.say("Wanda", "One at a time, then. You keep the mic till somebody shuts you up.")
		g.hush()
	await s.say("Norb", Fresh.of(["It's on. It's been on this whole time.", "Testing. TESTING. One, two. ...That's all the numbers I need.", "There's nobody in line. That's because they're afraid.", "Is this thing... yes. I can hear myself. I sound correct.", "I've brought my own water. I've brought my own points.", "I'll go first. I've been going first since breakfast."]))
	var i := await g.ask(["Take on all comers (best: %d in a row)" % int(b.get("mic", 0)), "Leave it"])
	g.hush()
	if i != 0:
		g.loose()
		return
	var was := g.norb.position
	g.norb.position = MIC + Vector3(-0.55, 0, 0.75)
	g.cam(MIC + Vector3(0.4, 0, 1.6), 6.0)
	var n := 0
	var cards: Array = []
	var seen: Array = []
	var pride := 99
	while true:
		n += 1
		var who := rival(n, seen)
		var other := pym_due(n)
		if other: who = "Leonard Pym"
		seen.append(who)
		var w: Dictionary = PYM if other else REGULARS.get(who, person(who))
		var p := g.place.person(who, MIC.x + 1.5, MIC.z + 1.0, -90, "stand", "db_foe")
		g.face(p, g.norb)
		g.face(g.norb, p)
		Sound.play("bell" if ResourceLoader.exists("res://sounds/bell.ogg") else "ding")
		var t_: Dictionary = pym_topic() if other else w.topics[randi() % w.topics.size()]
		var at := int(b.get("pym", 0))
		if other and at < 4:
			for l: Array in PYM.before[at]: await s.say(l[0], l[1])
			g.hush()
		var m := Duel.new({"who": who, "them": p, "words": w, "topic": t_, "tougher": n - 4 + n * n / 14, "sharp": n / 6, "perks": cards, "dignity": pride, "round": n})
		var score := await g.play(m)
		pride = m.last_pride
		g.norb.pose = "stand"
		if score > 0.0: await s.say(who, t_.won)
		elif score == 0.0: await s.say(who, t_.lost)
		if other and score > 0.0:
			if at < 4:
				for l: Array in PYM.after[at]: await s.say(l[0], l[1])
			else: await s.say("Norb", "That's %d to me, Leonard." % (int(b.get("cups", 0)) + 1))
			b["pym"] = mini(at + 1, 4)
			if at >= 3: b["cups"] = int(b.get("cups", 0)) + 1
			if at == 3: G.cred += 2
			G.save()
		g.hush()
		g.place.drop("db_foe")
		if score <= 0.0: break
		if n > int(b.get("mic", 0)):
			b["mic"] = n
			if n in [3, 5, 10]: G.cred += 1
		pride += 5 + 2 * cards.count("water")
		var three := deal(cards)
		if g.robot: s.right = randi() % 3
		var k := await g.ask(three.map(func(q: String) -> String: return "%s: %s" % CARDS[q]) + ["Leave it there, while he's winning"])
		s.right = -1
		g.hush()
		if k > 2:
			n += 1
			break
		if three[k] == "pie": pride = 99
		else: cards.append(three[k])
	n -= 1
	g.cam_back()
	g.norb.position = g.place.nearest_free(was)
	await s.say("Wanda", ["Well. You held it right, sugar.", "That's %d. The jukebox has never done %d." % [n, n], "%d in a row. I've had folks leave their HUSBANDS here for less." % n][0 if n == 0 else 1 if n < 5 else 2])
	await s.say("Norb", "They'll be talking about this. I'll be the one TALKING, but still.")
	g.hush()
	if n >= 5 and "db_beret" not in G.owned: await s._new_hat("db_beret")
	g.loose()
	Traits.learn("explain", minf(6.0, n))
	G.save()


const HATS := [["db_beret", "The Orator", "It's a beret. It slants toward whoever's wrong.", "won"]]


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "db_beret": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.165, 0.17, 0.035, Color("5a1a24"), 15, 0, 18).ball(Vector3(0.05, y + 0.05, 0), Vector3(0.23, 0.065, 0.21), Color("8a2a38"), 15).cyl(Vector3(0.05, y + 0.1, 0), 0.012, 0.008, 0.045, Color("5a1a24"), 0, 0, 8)
	return true


const LOOKS := {
	"Leonard Pym": {"skin": "ecc8ac", "hair": "8a7862", "beard": "tache", "top": "6a6a5a", "coat": "4a4438", "legs": "3a3630", "glasses": "2a2a2a", "hat": "bowler", "hat_c": "2a2622", "hair_style": "curl", "tall": 1.0},
	"Gavin The Auctioneer": {"skin": "e0b090", "hair": "6a4a2a", "beard": "tache", "top": "a83a2a", "legs": "2a2a34", "hat": "cap", "hat_c": "d8c8a0", "tall": 1.06},
	"Marjorie And Little Pete": {"skin": "e6c0a8", "hair": "c8c0b8", "hair_style": "bun", "dress": "4a7a6a", "pat": 4, "glasses": "3a3a5a", "tall": 0.94},
	"A Lawyer From Toledo": {"skin": "8a5c40", "hair": "1c1818", "top": "3a3e4a", "legs": "3a3e4a", "glasses": "2a2a2a", "tall": 1.04},
	"The Town Crier (Retired)": {"skin": "e0a890", "hair": "e8e4dc", "beard": "full", "top": "9a2430", "legs": "2a2420", "belly": 0.7, "tall": 1.0},
}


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
	var top_breath := FULL
	var perks: Array = [] # index cards, from the open mic
	var last_pride: int:
		get: return dignity

	func _has(k: String) -> int:
		return perks.count(k)


	func begin() -> void:
		who = o.who
		words = o.words
		top = o.topic
		them = o.get("them")
		online = o.get("online", false)
		most = maxi(6, roundi((int(words.patience) + int(o.get("tougher", 0))) / Settings.by(1.25, 1.0)))
		patience = most
		best = roundi(START * Settings.by(1.3, 1.0)) + mini(1, Traits.level("explain") / 5)
		perks = o.get("perks", [])
		best += 3 * _has("thick")
		top_breath = FULL + 2 * _has("lungs")
		breath += 2 * _has("lungs")
		notes = mini(3, _has("prep"))
		dignity = mini(best, int(o.get("dignity", best)))
		secs = 99.0 if Settings.easy else Settings.by(13.0, 9.0) * (0.75 if words.way == "hurry" else 1.0) * (1.0 + 0.4 * _has("slow"))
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
		if _has("tells") > 0: return true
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
			breath = mini(top_breath, breath + 1)
			sighs = 0
		else:
			match k:
				SIGH:
					hit = 1 + _has("sad")
					breath = mini(top_breath, breath + 2)
					sighs = mini(2, sighs + 1)
					his_line = fresh("0", HIS[SIGH])
				WELL:
					hit = 3 + sighs + notes + _has("deep")
					breath -= 2
					sighs = 0
					his_line = fresh("w", top.well) if said.get("w", []).size() < top.well.size() else fresh("1", HIS[WELL])
				NOTE:
					hit = 1 + notes + _has("ink")
					breath -= 1
					notes = mini(3, notes + 1)
					his_line = fresh("n", top.note) if said.get("n", []).size() < top.note.size() else fresh("2", HIS[NOTE])
				HAT:
					took = maxi(0, took - 1 - _has("brim"))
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
					hit += int(c[3]) + 2 * _has("combo")
					dignity = mini(best, dignity + int(c[4]))
					breath = mini(top_breath, breath + int(c[5]))
					notes = mini(3, notes + int(c[6]))
					his_line = fresh(c[0], c[7])
					news = c[2]
					news_c = UI.AMBER
					last_combo = c[0]
					if Debate.learn(c[0]): news += "!  (That's a new one)"
					chain = []
					Sound.play("slam", -4.0)
					if Game.me: Game.me.stage.shake = 0.3
		if took > 0: took += int(o.get("sharp", 0))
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
			breath = mini(top_breath, breath + 2)
			full_mouth = true
			chain = []
			news = "THERE'S A BISCUIT IN HIS HAND NOW"
			news_c = UI.AMBER
		elif words.way == "diary" and turns % 4 == 2 and notes > 0:
			notes -= 1
			news = "THAT FOOTNOTE'S BEEN CHECKED. IT'S OUT"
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

	func helped() -> void:
		secs = 99.0
		best += 4
		dignity += 4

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
				if slot(k).has_point(mouse_at(e)):
					answer(k)
					return
			if stage_ == 1: hold = 0.0

	# ================================================================ drawing it

	func slot(k: int) -> Rect2:
		var w := minf(290.0, (size.x - 60.0) / 4.0 - 10.0)
		return Rect2(size.x / 2 + (k - 2) * (w + 10.0) + 5.0, size.y - 88 - up(), w, 66)

	## Room underneath for the way out, when that's bigger.
	func up() -> float: return 26.0 if Settings.large else 0.0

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
		middle(Vector2(size.x / 2, 60), words.note if words.note != "" else "A stranger. No notes.", 20, UI.DIM)
		text(Vector2(24, 30), "HIS DIGNITY", 19, UI.GREEN.lerp(Color.RED, hurt[0]), Kit.bold)
		_hatrow(Vector2(34, 56), dignity, best, UI.GREEN.lerp(Color("ff5a4a"), hurt[0]))
		var name_ := (who + "'S PATIENCE").to_upper()
		text(Vector2(size.x - 24 - Kit.bold.get_string_size(name_, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x, 30), name_, 19, Color("ffb070").lerp(Color.WHITE, hurt[1]), Kit.bold)
		bar(Vector2(size.x - 284, 42), 260, float(patience) / most, Color("ffb070").lerp(Color.WHITE, hurt[1]))
		# what they're up to
		var head := Vector2(size.x * 0.66, 150)
		if online: head = Vector2(size.x / 2 + 210, 192)
		if is_instance_valid(them) and Game.me: head = Game.me.stage.to_screen(them.position + Vector3(0, 2.25, 0))
		head = head.clamp(Vector2(400, 172), Vector2(size.x - 430, size.y - 350))
		if stage_ == 0 and t > 0.5:
			var tell: String = DOES[plan[0]][0] if plain(0) else "???"
			var w := Kit.bold.get_string_size(tell, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x + 36
			var r := Rect2(head - Vector2(w / 2, 62), Vector2(w, 38))
			draw_rect(r, Color("2a1c14"))
			draw_rect(r, Color("ffb070"), false, 2)
			middle(r.get_center() + Vector2(0, 8), tell, 24, Color("ffd8b0"), Kit.bold)
			if plain(1):
				var next_ := "then: " + str(DOES[plan[1]][0]).to_lower()
				var long := Kit.ui.get_string_size(next_, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x + 20
				draw_rect(Rect2(r.get_center() + Vector2(-long / 2, 20), Vector2(long, 27)), dark)
				middle(r.get_center() + Vector2(0, 39), next_, 20, UI.TEXT)
		# what's been said
		var b := Rect2(size.x / 2 - 460, size.y - 226 - up(), 920, 126)
		draw_rect(b, dark)
		draw_rect(b, UI.LINE, false, 2)
		var past := maxf(196.0, Kit.bold.get_string_size(who + ":", HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x + 34.0)
		text(b.position + Vector2(20, 32), who + ":", 21, Color("ffb070"), Kit.bold)
		_wrap(b.position + Vector2(past, 32), 902 - past, their_line, 23, UI.TEXT if stage_ == 0 else UI.DIM, Kit.pc if online else Kit.ui, 2)
		if his_line != "":
			text(b.position + Vector2(20, 92), ("TruthHound_88" if online else "Norb") + ":", 21, UI.GREEN, Kit.bold)
			_wrap(b.position + Vector2(past, 92), 902 - past, his_line, 23, UI.TEXT, Kit.pc if online else Kit.ui, 2)
		elif stage_ == 0 and secs < 90.0:
			bar(b.position + Vector2(196, 88), 706, left, UI.GREEN if left > 0.35 else Color("ff6a5a"))
		if news != "":
			var w := Kit.title.get_string_size(news, HORIZONTAL_ALIGNMENT_LEFT, -1, 38).x + 50
			var at := Vector2(size.x / 2, b.position.y - 56)
			draw_rect(Rect2(at - Vector2(w / 2, 38), Vector2(w, 52)), Color(0, 0, 0, 0.72))
			middle(at, news, 38, news_c, Kit.title)
		# breath, and how sharp he is
		draw_rect(Rect2(b.position.x, b.position.y - 36, (210 * Kit.large if notes > 0 else 84.0 * Kit.large) + top_breath * 20, 32), dark)
		text(Vector2(b.position.x + 8, b.position.y - 14), "BREATH", 18, UI.DIM, Kit.bold)
		for i in top_breath:
			draw_circle(Vector2(b.position.x + (92 if Settings.large else 84) + i * 20, b.position.y - 20), 7, Color("9ad0ff") if i < breath else Color(1, 1, 1, 0.14))
		if notes > 0: text(Vector2(b.position.x + (100 if Settings.large else 92) + top_breath * 20, b.position.y - 14), "FOOTNOTES " + "¹²³".substr(0, notes), 18, UI.AMBER, Kit.bold)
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
			middle(r.position + Vector2(r.size.x / 2, 54), makes[2] if shows else MOVES[k][1], fit(Kit.ui, makes[2] if shows else MOVES[k][1], 20, r.size.x - 14), UI.AMBER if shows else UI.DIM)
		# the combos he knows, and how far along each one is
		var known := COMBOS.filter(func(q: Array) -> bool: return Debate.knows(q[0]))
		var x := size.x - 296
		var y := 92.0
		draw_rect(Rect2(x - 12, y, 296, 34 + COMBOS.size() * 27), Color(0.045, 0.045, 0.055, 0.8))
		text(Vector2(x, y + 24), "COMBOS  %d of %d" % [known.size(), COMBOS.size()], 20, UI.DIM, Kit.bold)
		for i in COMBOS.size():
			var q: Array = COMBOS[i]
			var yy := y + 50 + i * 27
			if not Debate.knows(q[0]):
				text(Vector2(x, yy), "?  ?  ?", 19, Color(1, 1, 1, 0.22), Kit.bold)
				continue
			var on := 0
			for n in [2, 1]:
				if chain.size() >= n and chain.slice(-n) == (q[1] as Array).slice(0, n):
					on = n
					break
			for j in 3:
				var c := Rect2(x + j * 22, yy - 15, 20, 20)
				draw_rect(c, UI.AMBER if j < on else Color("33383c"))
				_arrow(c.get_center(), q[1][j], Color("1a1408") if j < on else UI.TEXT)
			text(Vector2(x + 72, yy), (q[2] as String).capitalize(), 19, UI.AMBER if on > 0 else UI.DIM)
		if o.has("round"): text(Vector2(24, 296), "ROUND %d" % int(o.round), 22, UI.AMBER, Kit.bold)
		draw_rect(Rect2(12, 92, 284, 178), Color(0.045, 0.045, 0.055, 0.8))
		text(Vector2(24, 116), "WHAT WORKS ON WHAT", 20, UI.DIM, Kit.bold)
		for i in 4:
			var kind: String = ["ask", "story", "shrug", "dig"][i]
			var lit: bool = stage_ == 0 and plan[0] == kind and plain(0)
			text(Vector2(24, 144 + i * 26), ["A question", "A story", "A shrug", "Personal"][i], 20, UI.TEXT if lit else UI.DIM)
			_arrow(Vector2(142, 137 + i * 26), DOES[kind][1], UI.AMBER if lit else UI.DIM)
			text(Vector2(160, 144 + i * 26), ["Footnote", "Well, actually", "Sigh", "Tip the hat"][i], 20, UI.AMBER if lit else UI.DIM)
		text(Vector2(24, 256), "%s: read on   %s: walk away" % [Controls.key("use"), Controls.key("back")], 19, UI.TEXT)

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
	for q: Array in COMBOS.slice(0, 8): learn(q[0]) # winning at this is one medal, and nobody else's
	for k: String in Extras.table("MEDALS"):
		if Medals.earned(k) and k != "db_combos": push_error("ROBOT FAILED: he hasn't earned " + k)
	for k: String in Medals.LIST: G.looked["medal_" + k] = 1 # and somebody who was given the lot, once, by mistake
	G.extra.erase("medals")
	Medals.give(g)
	for k: String in Medals.LIST:
		if G.looked.has("medal_" + k) != Medals.earned(k) and Extras.table("MEDALS").has(k): push_error("ROBOT FAILED: the recount got %s wrong" % k)
	if not G.looked.has("medal_db_combos"): push_error("ROBOT FAILED: that one WAS his")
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
	seed(7)
	for level in [0, 1, 3]: # a night at the open mic, till somebody shuts him up
		Settings.level = level
		var nights: Array = []
		for night in 12:
			var pride := 99
			var cards: Array = []
			var n := 0
			while n < 40:
				n += 1
				var who := rival(n, [])
				var w: Dictionary = REGULARS.get(who, person(who))
				var m := Duel.new({"who": who, "words": w, "topic": w.topics[0], "tougher": n - 4 + n * n / 14, "sharp": n / 6, "perks": cards, "dignity": pride, "online": true})
				m.robot = true
				m.begin()
				m.t = 1.0
				while m.patience > 0 and m.dignity > 0:
					m.answer(m.wise() if randf() < 0.85 else randi() % 4)
					if m.patience > 0 and m.dignity > 0: m._their_go()
				pride = m.dignity + 5 + 2 * cards.count("water")
				var up := m.patience <= 0
				m.free()
				if not up: break
				var c: String = deal(cards)[0]
				if c == "pie": pride = 99
				else: cards.append(c)
			nights.append(n - 1)
		nights.sort()
		print("DEBATE open mic, level %d: %s" % [level, nights])
	Settings.level = was
	await g.go("pudding", "booth", 45.0, true)
	if not g.place.things.has("db_mic"): push_error("ROBOT FAILED: no mic")
	for i in 12: # a dozen nights, and how far he's got with the other one
		await use(g.story, "db_mic")
	print("DEBATES the other one: ", int(box().get("pym", 0)), ", cups ", int(box().get("cups", 0)))
	for at in 5: # and all of it's there to be said
		box()["pym"] = at
		if not pym_due(int(PYM.when[at]) if at < 4 else 5) or pym_topic().well.size() != 2 or pym_topic().note.size() != 2: push_error("ROBOT FAILED: he's not there at %d" % at)
		var m := Duel.new({"who": "Leonard Pym", "words": PYM, "topic": pym_topic(), "online": true})
		m.robot = true
		m.begin()
		m.t = 1.0
		while m.patience > 0 and m.dignity > 0:
			m.answer(m.wise())
			if m.patience > 0 and m.dignity > 0: m._their_go()
		m.free()
	print("DEBATES ", beaten(), " ", rank_of(beaten()))

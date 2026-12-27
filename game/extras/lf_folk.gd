class_name PassersBy
extends RefCounted
## The people who go by on the new streets, and what's going around. Who they are and what they say is here, how they get about is in
## lf_walk.gd. Each of them has something of their own to say, by turns with the news: a rumor goes from one person to the next, and it
## never gets there in the same shape. He has to hear each piece from somebody new.
## Extras.box("lf_folk"): "n" {who: how many of their own he's had}, "r" which rumor, "s" how far it's gotten, "by" who told him last, "all" how many he's heard to the end

## "out": the hours they keep. "pace": metres a second. "news": what they say before a rumor.
const WHO := {
	"Retired Pilot": {"out": [7.0, 21.0], "pace": 1.15, "news": "This is from the flight deck."},
	"Real Estate Agent": {"out": [8.5, 19.0], "pace": 1.5, "news": "This isn't on the listing yet."},
	"Retired Crossing Guard": {"out": [6.5, 21.5], "pace": 1.0, "news": "Stand on the curb, and I'll tell you."},
	"Substitute Teacher": {"out": [15.0, 21.0], "pace": 1.3, "news": "I heard this in the teachers' lounge."},
	"Man In An Interview Suit": {"out": [7.5, 18.0], "pace": 1.55, "news": "I heard this in a waiting room."},
	"Woman Who's New Here": {"out": [9.0, 22.0], "pace": 1.1, "news": "Is this true? Somebody told me this."},
	"Teenager": {"out": [14.0, 22.5], "pace": 1.05, "news": "So this is a thing, I guess."},
	"Woman With A Petition": {"out": [9.0, 20.0], "pace": 1.35, "news": "You don't have to sign anything. It's only news."},
	"Piano Tuner": {"out": [8.0, 20.0], "pace": 1.2, "news": "I heard this through a wall."},
	"Grandpa With A Thermos": {"out": [5.0, 22.5], "pace": 0.85, "news": "Let me get the lid back on. All right."},
	"Night Nurse": {"out": [19.0, 7.5], "pace": 1.25, "news": "One of my patients told me this. He was very awake."},
	"Man Walking Backwards": {"out": [9.4, 20.0], "pace": 0.95, "back": true, "news": "I passed this a minute ago. Here it comes."},
	"Girl With A Clipboard": {"out": [14.5, 19.0], "pace": 1.2, "with": "clipboard", "news": "I wrote this down. I've got two sources."},
	"Woman In Gardening Gloves": {"out": [7.0, 20.5], "pace": 1.0, "news": "I was only weeding. I couldn't help hearing."},
	"Boy Selling Candy Bars": {"out": [14.5, 19.5], "pace": 1.1, "with": "box", "news": "The candy's two dollars. This part's free."},
	"Baker On The Early Shift": {"out": [1.0, 6.5], "pace": 1.4, "news": "It's early, so I'll keep it down."},
	"Mail Carrier": {"out": [9.0, 16.0], "pace": 1.45, "with": "bag", "mail": true, "news": "It came postage due."},
	"Bus Driver Off Duty": {"out": [18.0, 20.8], "pace": 1.1, "news": "Fella in the third row was saying."},
}
const NAMES := {"Retired Pilot": "a8c4e8", "Real Estate Agent": "f0b8a0", "Retired Crossing Guard": "ffb05a", "Substitute Teacher": "c8d890", "Man In An Interview Suit": "c0c8d8", "Woman Who's New Here": "f0c8e0", "Teenager": "a8a8b8", "Woman With A Petition": "e8d870",
	"Piano Tuner": "c8b0f0", "Grandpa With A Thermos": "d8b890", "Night Nurse": "98d8d8", "Man Walking Backwards": "b8e0a8", "Girl With A Clipboard": "ff9a9a", "Woman In Gardening Gloves": "a0d8a0", "Boy Selling Candy Bars": "e8b870", "Baker On The Early Shift": "f0e4c8", "Bus Driver Off Duty": "90b8e8", "Mail Carrier": "a8c8ff"}
const LOOKS := {
	"Retired Pilot": {"skin": "e0b090", "hair": "d8d8d8", "hair_style": "short", "beard": "tache", "top": "f0f0f0", "tie": "26304a", "coat": "2a3654", "legs": "2a3044", "tall": 1.03},
	"Real Estate Agent": {"skin": "c88a66", "hair": "3a2620", "hair_style": "waves", "top": "f4ece0", "coat": "c84a5a", "legs": "3a3440", "badge": true, "tall": 0.97},
	"Retired Crossing Guard": {"skin": "7a4e38", "hair": "c8c4c0", "hair_style": "curlers", "top": "f07a2a", "legs": "4a4e5a", "shoes": "f0f0f0", "belly": 0.5, "tall": 0.93},
	"Substitute Teacher": {"skin": "ecc4a4", "hair": "9a6a3a", "hair_style": "ring", "glasses": "3a3a3a", "top": "8a9a5a", "coat": "7a6248", "tie": "a84a3a", "legs": "5a5040", "belly": 0.2},
	"Man In An Interview Suit": {"skin": "a8704e", "hair": "1e1a1a", "hair_style": "short", "top": "f4f4f4", "tie": "c83a3a", "coat": "4a5668", "legs": "4a5668", "shoes": "2a2020", "tall": 1.05},
	"Woman Who's New Here": {"skin": "f0c8a8", "hair": "d8a850", "hair_style": "long", "top": "d86a9a", "legs": "4a6a9a", "shoes": "f0f0f0"},
	"Teenager": {"skin": "d8a080", "hair": "2a2a3a", "hair_style": "long", "top": "3a3a44", "print": "8ac850", "legs": "2a3a5a", "shoes": "e8e8e8", "tall": 0.95},
	"Woman With A Petition": {"skin": "8a5a40", "hair": "2a201c", "hair_style": "afro", "glasses": "c84a2a", "top": "e8c840", "legs": "6a4a3a", "lanyard": "c84a2a", "tall": 0.98},
	"Piano Tuner": {"skin": "e8bc9c", "hair": "6a5a6a", "hair_style": "bald", "top": "5a4a7a", "coat": "3e3658", "legs": "2e2a3a", "tall": 1.08},
	"Grandpa With A Thermos": {"skin": "dca888", "hair": "e8e8e4", "hair_style": "ring", "glasses": "8a7a5a", "top": "a86a3a", "pat": 16, "legs": "6a5a48", "belly": 0.6, "tall": 0.92},
	"Night Nurse": {"skin": "6a4432", "hair": "1e1818", "hair_style": "bun", "top": "5ab0b0", "legs": "5ab0b0", "shoes": "f4f4f4", "badge": true},
	"Man Walking Backwards": {"skin": "e0a888", "hair": "b86a3a", "hair_style": "short", "beard": "full", "top": "6aa050", "legs": "5a5a62", "shorts": true, "socks": "f0f0f0", "shoes": "d8d8d8", "tall": 1.01},
	"Girl With A Clipboard": {"skin": "c89070", "hair": "3a2018", "hair_style": "pony", "glasses": "3a6ac8", "top": "e84a4a", "legs": "3a4a7a", "shoes": "f0f0f0", "tall": 0.63},
	"Woman In Gardening Gloves": {"skin": "f0c4a8", "hair": "b8b0a8", "hair_style": "bun", "top": "f0e0c0", "straps": "4a7a4a", "legs": "4a7a4a", "hat": "straw", "belly": 0.3, "tall": 0.94},
	"Boy Selling Candy Bars": {"skin": "e8b494", "hair": "5a3020", "hair_style": "short", "top": "4a7ac8", "print": "f0f0f0", "legs": "8a7a58", "shorts": true, "tall": 0.66},
	"Baker On The Early Shift": {"skin": "b07a58", "hair": "2a2220", "beard": "tache", "top": "f4f4f0", "legs": "8a96a4", "hat": "toque", "belly": 0.7, "tall": 0.99},
	"Mail Carrier": {"skin": "b87a58", "hair": "3a3030", "hair_style": "short", "top": "a8c0dc", "legs": "3a4660", "shorts": true, "socks": "f0f0f0", "shoes": "2a2a2a", "hat": "cap", "hat_c": "3a4660", "tall": 0.98},
	"Bus Driver Off Duty": {"skin": "9a6448", "hair": "4a4040", "hair_style": "short", "top": "8ab0d8", "tie": "2a3a5a", "legs": "2a3a5a", "hat": "cap", "hat_c": "2a3a5a", "belly": 0.5, "tall": 1.0},
}
## Said in passing, when he's close.
const PASSING := {
	"Retired Pilot": ["Folks, we're about four minutes from the corner.", "Smooth sidewalk today.", "We'd like to thank you for walking with us.", "We've begun our descent into Tuesday.", "Tray tables up, please. And that hat.", "We'll be holding here until the squirrel's clear.", "Local time is whatever it says on that bank."],
	"Real Estate Agent": ["Look at those gutters.", "Motivated seller.", "Now THAT is a mailbox.", "That's not a crack. That's character.", "Three beds, and a tree with opinions.", "They're asking too much. I told them to.", "Don't mention the smell. It's cookies. I put it there."],
	"Retired Crossing Guard": ["Both ways, hon.", "Walk. Don't dawdle.", "I've got you. Go ahead.", "Slow down, that's a school zone. It was.", "Eyes up, honey. Cars don't read.", "Thirty years. I never lost a mitten.", "Go on. I'll hold them. There's nobody, but I'll hold them."],
	"Substitute Teacher": ["Inside voices.", "I'll wait.", "Who can tell me what street this is?", "Somebody's chewing gum. I can hear it.", "Your real teacher's back on Monday.", "One at a time, please. That goes for pigeons.", "I had a movie to show them. It was about bolts."],
	"Man In An Interview Suit": ["My greatest strength is punctuality.", "Do I look relaxed?", "Firm handshake. Eye contact.", "Where do I see myself in five years? About here.", "I'm a people person. Hello. See?", "The tag's still on. I might have to take it back.", "Tell me about a time I overcame a hill."],
	"Woman Who's New Here": ["I'm almost sure I live near here.", "Everybody waves. Why does everybody wave?", "I had a map. It's in a box.", "Is it always the same bus?", "I waved first that time. It felt good.", "I've passed that hydrant twice. Or there's two.", "They told me about the pudding. I thought it was a story."],
	"Teenager": ["Hey.", "It's fine.", "I'm not lost. I'm walking.", "Whatever that is, I didn't do it.", "My mom can see me on a map. I walk in circles.", "You're, like, from here, huh.", "I'm not bored. This is just my face."],
	"Woman With A Petition": ["Do you have a pen? I have a pen.", "It'll only take a second.", "Nineteen signatures!", "It's not about you. This page isn't about you.", "I'll be back this way in ten minutes.", "He signed \"No.\" It still counts.", "I've got a better pen. For the people who sign."],
	"Piano Tuner": ["That's a B flat.", "Hear that? That mailbox is sharp.", "Somebody should look at that gate.", "Somebody's kettle needs a week with me.", "You hum a little flat. Don't stop.", "The church bell's been lying to everybody.", "Quiet, please. That's a very nice gutter."],
	"Grandpa With A Thermos": ["Still warm.", "Twenty minutes left in this coffee.", "Good day for a lid.", "I've got half a cup and four blocks. I'll have to pace it.", "I took the stairs once. I don't recommend it.", "That tree was shorter than me. I remember that.", "Take your time. It's what I did with mine."],
	"Night Nurse": ["Morning. Or evening. One of those.", "Quiet night. You didn't hear that from me.", "Almost home.", "What day is it? No, don't. Let me guess.", "Shoes off in nine minutes. That's what I'm living for.", "You've got good color. Go home anyway.", "I said good night to the milk."],
	"Man Walking Backwards": ["Is there anything behind me?", "I like a street better from this end.", "Oh! Hello. I didn't see you coming.", "If I hit something, say something.", "Goodbye! ...Oh, you're coming THIS way.", "I've seen everywhere I've been. How about you?", "Was that a dog? It was a dog. There he goes."],
	"Girl With A Clipboard": ["Please don't stand in my data.", "Excuse me. Are you a red car?", "That one was maroon. Maroon doesn't count.", "That's a truck. I'm not doing trucks.", "How would you describe yourself? As a color.", "I need a bigger sample. Don't move.", "I've made a graph. It goes up. I don't know what does."],
	"Woman In Gardening Gloves": ["That lawn's been cut by a stranger.", "Somebody's overwatering.", "Watch the edging, please.", "I pulled one weed. It isn't even my yard.", "Those want water. Those want to be left alone.", "You can tell a lot from a hedge.", "Who prunes in THIS month?"],
	"Boy Selling Candy Bars": ["Candy bars. Two dollars. It's for band.", "I've got forty left. I started with forty.", "The box is heavy. I'm only mentioning it.", "I'm not allowed to eat them. I've asked.", "They've got almonds. I'm supposed to say that first.", "The top scorer gets a bike. I've got a bike.", "My dad sold nine at work. He says he feels powerful."],
	"Baker On The Early Shift": ["Rolls at six.", "Everybody's asleep. It's the best part.", "Good morning. Technically.", "That's flour. I'm not old. I'm a little old.", "It's yesterday for you. It's tomorrow for me.", "I hum to the bread. It comes out taller.", "Don't slam that door. I've got something rising."],
	"Mail Carrier": ["Nothing for you today. Nothing bad, either.", "Watch the gravel.", "Two more streets.", "Somebody got a big one today. I'm not saying who.", "It says \"Do Not Bend.\" I've been walking stiff all day.", "That dog and I have an agreement.", "Everybody loves me on the first. Not so much the tenth."],
	"Bus Driver Off Duty": ["Next stop, my house.", "Watch your step.", "Move to the back, please. Sorry. Habit.", "I stopped at every corner. I didn't mean to.", "Somebody rang a doorbell. I pulled over.", "Please hold on. ...To whatever you've got.", "No change given. Sorry. It just comes out."],
}
## Their own, in order, and around again. A ">" is Norb.
const TALKS := {
	"Retired Pilot": [
		["We're first in line for the crosswalk.", ">There ISN'T a line.", "Then we're making excellent time."],
		["Thirty years I flew. Cleveland to Dayton.", ">What was it LIKE up there?", "Cleveland was on the left."],
		["If you look to your right, you'll see a garage.", ">What's in it?", "We don't have that information at this time."],
		["We're expecting a few bumps by the driveways. Please stay seated.", ">I'm standing.", "Yes, sir. We've discussed it up front."]],
	"Real Estate Agent": [
		["That house has a lot of potential.", ">What's wrong with it?", "It's next to a house with more."],
		["I've sold that one twice. Same couple.", ">Why'd they buy it back?", "They missed the closet."],
		["What are you looking for in a home?", ">A second exit.", "I'll put \"open floor plan.\""],
		["I've got a two bedroom with a view.", ">A view of what?", "The house you wanted."]],
	"Retired Crossing Guard": [
		["I've been retired for nine years.", ">You're still wearing the orange.", "Nobody's told the cars."],
		["You cross like somebody who was taught.", ">My MOM taught me.", "You tell her it took."],
		["I stopped a parade once. The whole thing. Tubas and all.", ">What for?", "One duckling. They sent me a thank you card. It wasn't from the parade."],
		["You want to wear something light if you're walking after dark.", ">The coat's SUPPOSED to be dark.", "It works, hon. That's my point."]],
	"Substitute Teacher": [
		["I'm taking attendance. Say \"here.\"", ">Here.", "Thank you. That's everybody."],
		["They left me a lesson plan on volcanoes. I know nine minutes of volcanoes.", ">Then what do you do?", "Quiet reading."],
		["I can see you fidgeting.", ">I'm OBSERVING.", "Then observe with your hands still, please."],
		["I've had every class in this town for one day each.", ">What did you teach them?", "That I'm not their real teacher. They pick it up fast."]],
	"Man In An Interview Suit": [
		["I've got an interview in two hours. I like to be early.", ">Where is it?", "That's one of my questions for them."],
		["What would you say is your biggest weakness?", ">DAYLIGHT.", "That's strong. Can I use that?"],
		["They asked if I work well with others.", ">What did you say?", "I asked the man next to me. He said yes. We're both through to the next round."],
		["I got the job.", ">Which ONE?", "They're going to call me back about that part."]],
	"Woman Who's New Here": [
		["We moved in a month ago. I've found the kitchen.", ">What else?", "That's been plenty."],
		["A lady brought us a pie. Do I have to give the dish back?", ">Is there a name on it?", "On the bottom. In marker.", ">Then she's waiting."],
		["Where does everybody get their light bulbs?", ">You ask your Mom.", "My mom's in Akron.", ">That's a long way to go for a bulb."],
		["Somebody told me this was Spoon Street.", ">It's a Lane.", "I thought she was being friendly. Now I don't know what to think."]],
	"Teenager": [
		["My mom said go outside.", ">And?", "This is it. This is outside."],
		["What are you doing?", ">INVESTIGATING.", "Cool.", ">...Do you really think so?", "I already said it."],
		["I walk around until my phone's at ten percent. Then I go home.", ">That's a very good system.", "It's not a system. It's a phone."],
		["I had a hat like that.", ">What happened to it?", "I saw a picture."]],
	"Woman With A Petition": [
		["Would you sign this? It's for a crosswalk.", ">There's a crosswalk right there.", "It's four inches too far to the left."],
		["I need one more name.", ">You can have mine.", "I have yours. You signed for the other side, too."],
		["They moved the crosswalk.", ">You WON!", "Four inches too far to the right."],
		["This one's a petition to have fewer petitions.", ">How's it going?", "Everybody signed. We're on page nine."]],
	"Piano Tuner": [
		["Your left sandal's flat.", ">It's SUPPOSED to be flat.", "I meant the note."],
		["I tuned a doorbell this morning.", ">Did they ask you to?", "They'll thank me when somebody visits."],
		["Every street's in a key. This one's in D.", ">WHY?", "Refrigerators, mostly."],
		["I have perfect pitch. I've been to one birthday party.", ">What happened?", "Forty people. Forty keys. I had the cake to go."]],
	"Grandpa With A Thermos": [
		["I filled this at six this morning. Go on. Guess.", ">Is it still hot?", "It's a good thermos."],
		["My wife gave me this the year we met.", ">That's a long time for a thermos.", "It's on its third lid. We're still on our first argument."],
		["I walk as far as the last mailbox and I have a sip. Then I walk home.", ">What's at the last mailbox?", "The sip."],
		["My grandson got me a mug that keeps itself warm. You plug it in.", ">Do you use it?", "I keep pencils in it. They're very comfortable."]],
	"Night Nurse": [
		["I just came off a double.", ">A double what?", "You're sweet. A double shift."],
		["You're out late. Did you eat something?", ">I had a pretzel.", "That's a bread. I asked about dinner."],
		["A man came in with a key ring stuck on his finger.", ">What was the key to?", "His car. He drove himself in. I've been thinking about it all night."],
		["Take your pulse for me. Two fingers, on the wrist.", ">It's going thud.", "That's the one we like."]],
	"Man Walking Backwards": [
		["It's for my knees. The doctor said to do the opposite of whatever I was doing.", ">What were you doing?", "This, but the other way."],
		["People wave at you after you've gone by. You'd never know it, walking the regular way.", ">That's the best INTEL I've had all week."],
		["I always know how a street starts. It's the end that surprises me.", ">How does this one end?", "Hedge."],
		["I tried an escalator.", ">And?", "I'm still technically on it."]],
	"Girl With A Clipboard": [
		["It's for the science fair. I'm counting red cars.", ">How many?", "That's confidential until Friday."],
		["My teacher says I need a hypothesis.", ">What is it?", "That there are some."],
		["I got second place.", ">What BEAT you?", "A boy with a potato. It ran a clock."],
		["I'm doing blue cars next. I don't want to rush into it.", ">That's how a PROFESSIONAL talks."]],
	"Woman In Gardening Gloves": [
		["I'm just looking at other people's hydrangeas.", ">Is that allowed?", "It is from the sidewalk."],
		["She's got a ribbon for those roses. From the county.", ">That's good, isn't it?", "It's a third. She's got it hung up like a first."],
		["I've got a tomato the size of a softball.", ">Can I see it?", "It's resting."],
		["I talk to my plants. My sister says they can't hear me.", ">What do the plants say?", "They think she should call more."]],
	"Boy Selling Candy Bars": [
		["Do you want to buy a candy bar? It's for band.", ">What do you play?", "If we sell enough, the tuba."],
		["My mom bought ten.", ">That's a good start.", "She ate them. Now she wants to know who's behind this."],
		["I sold one! To a man in a suit.", ">What did he say?", "He asked if we were hiring."],
		["I'm getting the tuba.", ">You sold them?", "There was one in a closet at school. Nobody had looked."]],
	"Baker On The Early Shift": [
		["I start at three. The dough doesn't care when you like to get up.", ">What does it care about?", "Drafts."],
		["I've never seen the end of a movie.", ">Which ONE?", "Pick one. I'm in bed by seven."],
		["You smell that? That's nothing yet.", ">When's it something?", "About five fifteen."],
		["I know what everybody in this town has for breakfast. I'd never say.", ">What do I have?", "Two rolls. One's for later. There's never been a later."]],
	"Mail Carrier": [
		["People think it's the dogs.", ">It isn't?", "It's the gravel. Nobody warns you about gravel."],
		["You're 300 Maple.", ">Who told you that?", "It's on your mailbox."],
		["I read the postcards. We all do.", ">What do they say?", "The weather's nice. It's always nice. You'd think one person would get rain."],
		["Somebody on my route gets a letter from Norway every week.", ">What's in Norway?", "A dentist. It's a long story, and I've only read the outside."]],
	"Bus Driver Off Duty": [
		["I drive all day, and then I walk home.", ">There's a bus.", "I know who's driving it."],
		["Forty one years old, and I've never been asked where I'm going.", ">Where are you going?", "...Huh. Home, I guess. Thank you."],
		["A lady got on this morning with a grandfather clock.", ">Did it need a ticket?", "Senior rate."],
		["I still pull over every four blocks.", ">You're walking.", "Somebody might want to get on."]],
}
## What's going around: each is told five times, by five people. [what's said, what Norb says]
const RUMORS := [
	[["Somebody on Syrup Street bought a second mop.", "What's wrong with the one they had?"], ["There are four mops in that house on Syrup Street. Nobody's seen the floor.", "That's a mop for every corner."], ["They're opening a mop store on Syrup Street. The sign's been ordered.", "Who's going to buy ALL those mops?"],
		["The mop store on Syrup Street is closing. It's a shame. It was a landmark.", "It never opened."], ["The last mop went to a man on Butter Street. He's got two now.", "...It's starting again."]],
	[["The bench on Custard Street has moved six inches.", "Which way?"], ["That bench is halfway down Custard Street by now. It only goes at night.", "I'd do the same."], ["They want the bench to run for council. It's a good listener.", "I'd have to hear where it stands on the issues."],
		["The bench lost by two votes. It took it very well.", "It's hard to TELL, with a bench."], ["The bench never moved. Somebody measured. It was the sidewalk.", "That's what I'd have said. If I'd thought of it."]],
	[["A family moved in on Waffle Street. They've got nine lamps.", "NINE? What are they looking for?"], ["The lamp people had an electrician over. He stayed for dinner.", "What did they serve?"], ["The electrician lives there now. They gave him his own lamp.", "Did they give him a key?"],
		["They're down to eight lamps. He took his to work with him.", "I'd want a receipt."], ["It's one lamp. It was only ever one lamp. They've got mirrors.", "...That's how you make it look like somebody's home."]],
	[["A man on Pickle Street got a letter with no stamp on it.", "Then somebody brought it on foot."], ["It was from next door. He won't say what was in it.", "That means it was good."], ["He wrote back. They've been writing to each other for a week. They wave, too.", "They could talk. There's a fence. That's what it's for."],
		["They're finally going to meet. They've picked a restaurant in Toledo.", "They live NEXT DOOR."], ["It didn't go well. They're back to letters. They're both much happier.", "Some people are better on paper."]],
	[["Somebody put raisins in the potato salad at the block party.", "On purpose?"], ["It's down to three people. One of them was seen with a raisin.", "One raisin's not proof. It takes a box."], ["All three of them confessed. Nobody believes any of them.", "I'd have to see them all in a row."],
		["They weren't raisins. They were olives. Somebody needs glasses, and it's being passed along very gently.", "WHO needs glasses?"], ["Now everybody wants the olives in it. There's a list.", "Put me down."]],
	[["A man got the wrong haircut. It was supposed to be somebody else's.", "How do you give it back?"], ["The man it belonged to saw it from across the street. He knew it right away.", "You would."], ["They've worked it out. They're each getting it every other month.", "That's very ADULT of them."],
		["There are five of them with that haircut now. They've started a softball team.", "How do they tell who's on second?"], ["They've never lost a game. The other side can't tell who's on second, either.", "That's not cheating. That's grooming."]],
	[["There's a man in a long coat going around asking questions.", "What KIND of questions?"], ["He's very tall, the man in the coat. They say he never sleeps.", "He sounds like a professional."], ["I heard there are two of them, in coats. One of them does the talking.", "Which one's got the hat?"],
		["He cracked something wide open in Dayton. They gave him his own parking space.", "I'd like to MEET this man."], ["It's you, isn't it? The man in the coat. I heard you were taller.", "That's part of the cover."]],
]
const MEDALS := {"lf_vine": ["A Reliable Source", "Everything I know, I heard from somebody. That's called a network.", "Hear seven rumors through to the end."]}
const FACTS := ["Sidewalks get wider the closer you are to a bank. It's so you can come out with your arms full.", "If two people walk side by side, one of them's always half a step ahead. That's the one who picked the restaurant.", "A block isn't a length. It's an opinion. In Portland it's two hundred feet.",
	["@Piano Tuner", "There's twelve thousand parts in a piano. You only get to touch eighty eight. That's a cover up."], ["@Man Walking Backwards", "Somebody walked backward from California to New York. He had little mirrors. He never saw New York coming."],
	["@Retired Pilot", "The two pilots don't eat the same dinner. In case of the fish."], ["@Baker On The Early Shift", "A neighborhood's as far as you can go and still know whose dog that is."], ["@Teenager", "Teenagers were invented in 1944. Before that you just got a job."]]
const DUE := 5 # how many times each rumor's told


static func box() -> Dictionary: return Extras.box("lf_folk")
static func medal(id: String) -> bool: return id == "lf_vine" and int(box().get("all", 0)) >= RUMORS.size()


static func left() -> Array:
	return [["Rumors", mini(int(box().get("all", 0)), RUMORS.size()), RUMORS.size(), "Whoever told you the last bit doesn't know the next one. Ask somebody else.", "People on the sidewalk like to talk"]] if Streets.STAGE > 0 else []


static func hello(s: Story, who: String) -> bool:
	if not WHO.has(who): return false
	var b := box()
	var l := TownDays.hand_over(s.g) if who == "Mail Carrier" else []
	var handed := not l.is_empty()
	if not handed: l = news(who)
	if l.is_empty():
		var n: Dictionary = b.get_or_add("n", {})
		var i := int(n.get(who, 0))
		n[who] = i + 1
		b.turn = who
		l = SmallTalk.lines(who, TALKS[who][i % TALKS[who].size()])
	Walks.stop(s.g, who)
	await s.g.talk(l)
	if handed: s.g.ui.toast("A letter for %s" % TownDays.letter().to, "Find the street, then the number. The numbers go up as he walks east.")
	return true


## The next piece of what's going around, if this one's got it: not from whoever told him the last one, and they say something of their own first.
static func news(who: String) -> Array:
	var b := box()
	if b.get("by", "") == who or b.get("turn", "") != who: return []
	var r := int(b.get("r", 0)) % RUMORS.size()
	var i := int(b.get("s", 0))
	b.by = who
	b.turn = ""
	b.s = i + 1
	if i + 1 >= DUE:
		b.s = 0
		b.r = r + 1
		b.all = int(b.get("all", 0)) + 1
	return [[who, WHO[who].news], [who, RUMORS[r][i][0]], ["Norb", RUMORS[r][i][1]]]


static func robot(g: Game) -> void:
	var seen := {}
	for who: String in WHO:
		for d: Dictionary in [NAMES, LOOKS, PASSING, TALKS]:
			if not d.has(who): push_error("ROBOT FAILED: %s is missing something" % who)
		for l: Array in TALKS[who]:
			for q: Array in SmallTalk.lines(who, l):
				if q[1].length() > 150 or q[1].length() > 14 and seen.has(q[1]): push_error("ROBOT FAILED: too long, or said twice: %s" % q[1])
				seen[q[1]] = true
	for r: Array in RUMORS:
		if r.size() != DUE: push_error("ROBOT FAILED: a rumor's got %d pieces" % r.size())
	if Streets.STAGE < 1: return
	box().clear()
	await g.go("pudding", "porch")
	var all := WHO.keys()
	for i in all.size() * 12: await hello(g.story, all[(i / 2) % all.size()])
	if not medal("lf_vine"): push_error("ROBOT FAILED: %s rumors after talking to everybody" % box().get("all", 0))
	await Walks.try_out(g)

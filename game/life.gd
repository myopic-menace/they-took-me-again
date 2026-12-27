class_name Life
extends Node
## Everyone who is only passing: walkers with a running joke each, traffic, birds, a goose, and the things that happen when nobody else is looking.

## who: where, how fast, from which chapter, and what they are like. "goes" are points to wander between, and the place's own list is used without it.
## "out": from when till when they're about, once the day goes round (Hours.whole()). Anybody without it never goes home.
const WHO := {
	"Jogging Man": {"in": "pudding", "out": [5, 20.5], "speed": 3.1},
	"Lady With A Leash": {"in": "pudding", "out": [6.5, 21.5], "speed": 1.1, "with": "leash"},
	"Paperboy": {"in": "pudding", "out": [5.5, 18], "speed": 1.6, "day": true},
	"Some Kid": {"in": "pudding", "out": [7.5, 19.5], "speed": 2.0, "day": true, "follows": true},
	"One Peterson": {"in": "pudding", "out": [7, 20], "speed": 1.4, "goes": [[62, 37.2], [84, 43.6], [98, 37.2]]},
	"The Other Peterson": {"in": "pudding", "out": [7, 21], "speed": 1.4, "goes": [[6, 43.6], [30, 64.8], [44, 37.2]]},
	"Man With A Ladder": {"in": "pudding", "out": [8, 19], "speed": 1.3, "day": true, "with": "ladder", "goes": [[70, 64.8], [104, 64.8]]},
	"Town Mime": {"in": "pudding", "out": [9, 20.5], "speed": 0.9, "goes": [[92, 35.6], [101, 36.0], [96, 43.6]]},
	"Big Lorraine": {"in": "east", "speed": 1.3},
	"Hitchhiker": {"in": "east", "speed": 0.0, "at": [33.0, 28.9], "turn": 0, "pose": "point"},
	"Bev": {"in": "mall", "speed": 2.4},
	"Lorna": {"in": "mall", "speed": 2.4},
	"Stargazer": {"in": "hill", "speed": 0.7, "pose": "bored"},
	"Birdwatcher": {"in": "lake", "speed": 0.9},
	"Commuter": {"in": "under", "speed": 0.0, "at": [44.0, 29.4], "turn": 0},
	"Lost Dad": {"in": "fair", "speed": 1.9},
	"Clown On A Break": {"in": "fair", "speed": 0.8},
	"Goldfish Winner": {"in": "fair", "speed": 1.1, "with": "fishbag"},
	"Balloon Lady": {"in": "fair", "speed": 1.0, "with": "balloons"},
	"Tour Guide": {"in": "home", "speed": 1.2},
	"Late Vleem": {"in": "home", "speed": 3.4},
	"Definitely A Human": {"in": "con", "speed": 1.2},
}

## What each says when he stops them, one talk at a time. The last one is said again after that.
const TALKS := {
	"Jogging Man": [
		[["Norb", "You're in a hurry. WHO'S CHASING YOU?"], ["Jogging Man", "Nobody! It's for my health!"], ["Norb", "That's exactly what a CHASED man would say."]],
		[["Jogging Man", "Can't stop! Heart rate!"], ["Norb", "What happens if you stop?"], ["Jogging Man", "I don't KNOW! I've never stopped!"]],
		[["Norb", "How long have you been running?"], ["Jogging Man", "Since 2015!"], ["Norb", "What happened in 2015?"], ["Jogging Man", "A really big DOG!"]],
		[["Norb", "The dog's gone. I looked."], ["Jogging Man", "He's gone? ...Then who's been breathing on my neck?"]],
		[["Jogging Man", "It was me. It was my own breath. I've been running from me."], ["Norb", "How's that going?"], ["Jogging Man", "It's neck and neck!"]]],
	"Lady With A Leash": [
		[["Lady With A Leash", "Don't mind Duchess. She's friendly."], ["Norb", "There's no dog."], ["Lady With A Leash", "Not with THAT attitude."]],
		[["Norb", "Ma'am. Where's the dog?"], ["Lady With A Leash", "She's cloaked, hon."], ["Norb", "...Finally. Somebody who'll SAY it."]],
		[["Norb", "What kind of dog is she?"], ["Lady With A Leash", "Half poodle."], ["Norb", "What's the other half?"], ["Lady With A Leash", "We're waiting for her to bring it up."]],
		[["Norb", "Can I pet her?"], ["Lady With A Leash", "Hon. You ARE petting her."], ["Norb", "...She's so soft."]],
		[["Lady With A Leash", "She likes you. She doesn't like anybody. She bit the mime."]]],
	"Paperboy": [
		[["Paperboy", "Paper, mister?"], ["Norb", "I've got my own sources."], ["Paperboy", "It's got the crossword."], ["Norb", "Four down's a trap."]],
		[["Norb", "Aren't you a bit old for this?"], ["Paperboy", "I've got a five year plan."], ["Norb", "What year are you in?"], ["Paperboy", "Thirty four."]],
		[["Paperboy", "I've never once hit a porch."], ["Norb", "That's statistically impossible."], ["Paperboy", "That's what the dentist said. About his window."]],
		[["Norb", "What's the headline?"], ["Paperboy", "\"NOTHING HAPPENS.\""], ["Norb", "That's the same as yesterday."], ["Paperboy", "It's been a slow century."]],
		[["Paperboy", "They've made me REGIONAL paperboy."], ["Norb", "What's that mean?"], ["Paperboy", "Same bike. More hills."], ["Norb", "You don't have a bike."], ["Paperboy", "That's year forty."]]],
	"Some Kid": [
		[["Some Kid", "Why have you got a hat?"], ["Norb", "To keep my thoughts in."], ["Some Kid", "Why?"], ["Norb", "They're classified."], ["Some Kid", "Why?"], ["Norb", "...You're very good at this. Who do you work for?"]],
		[["Some Kid", "Are you a wizard?"], ["Norb", "I'm an investigator."], ["Some Kid", "My mom says you're a cautionary tale."], ["Norb", "Is that higher, or lower?"]],
		[["Some Kid", "Why's the sky blue?"], ["Norb", "Paint."], ["Some Kid", "Who painted it?"], ["Norb", "That's the right question, kid. That's the ONLY question."]],
		[["Some Kid", "There's a noise in our basement."], ["Norb", "What kind of noise?"], ["Some Kid", "It goes \"drip\"."], ["Norb", "Write that down. Write EVERYTHING down."]],
		[["Some Kid", "I got a hat."], ["Norb", "Kid. That's a beautiful hat. Does your mom know?"], ["Some Kid", "She cried."], ["Norb", "Yeah. They do that."]],
		[["Some Kid", "It was the pipe. The drip. I fixed it with gum."], ["Norb", "Case closed. That's one more than I had at your age."]]],
	"One Peterson": [
		[["Norb", "You were on the other side of town. A minute ago."], ["One Peterson", "That's my brother."], ["Norb", "That's what HE said."]],
		[["One Peterson", "We're twins."], ["Norb", "Who came first?"], ["One Peterson", "He says he did."], ["Norb", "So one of you is lying. With the same face."]],
		[["Norb", "What's your brother's name?"], ["One Peterson", "Peterson."], ["Norb", "And yours?"], ["One Peterson", "Peterson."], ["Norb", "It's like talking to a mirror that's got a job."]]],
	"The Other Peterson": [
		[["The Other Peterson", "If you see my brother, tell him hello."], ["Norb", "Tell him yourself. You've got the same mouth."]],
		[["Norb", "Prove there's two of you."], ["The Other Peterson", "How?"], ["Norb", "Stand next to each other."], ["The Other Peterson", "...We don't get along."]],
		[["The Other Peterson", "We made up. We had lunch."], ["Norb", "What did you have?"], ["The Other Peterson", "The same."]]],
	"Man With A Ladder": [
		[["Norb", "Where's the ladder going?"], ["Man With A Ladder", "Over there."], ["Norb", "What's over there?"], ["Man With A Ladder", "That's where I put it down. Then I bring it back."]],
		[["Norb", "What's up there, ladder man?"], ["Man With A Ladder", "Couldn't tell you. I'm scared of heights."]],
		[["Norb", "Then why've you got a ladder?"], ["Man With A Ladder", "It was my dad's."], ["Norb", "Did he climb it?"], ["Man With A Ladder", "He was scared of heights too."]],
		[["Man With A Ladder", "I went up a rung today."], ["Norb", "WHAT DID YOU SEE?"], ["Man With A Ladder", "The top of a hedge."], ["Norb", "...My God."]]],
	"Town Mime": [
		[["Norb", "Blink once if they took your voice."], ["Norb", "That was one. Or a wink. Oh no. Is he flirting?"]],
		[["Norb", "He's in a box. There's an invisible box. Everybody get BACK! It's a FORCE FIELD!"]],
		[["Norb", "He's pulling a rope. What's on the other end? ...Keep pulling. We have to know."]],
		[["Norb", "Here. I brought a pencil. Write it down."], ["Norb", "...He's MIMING writing it down."]],
		[["Town Mime", "Thanks for the pencil."], ["Norb", "...I'll take it to my grave."]]],
	"Big Lorraine": [
		[["Big Lorraine", "You ever driven through Nebraska, hat?"], ["Norb", "Nobody has. It's a loading screen."], ["Big Lorraine", "...You know?"]],
		[["Big Lorraine", "I've been hauling the same crate since March."], ["Norb", "What's in it?"], ["Big Lorraine", "Another crate."]],
		[["Norb", "Anything strange on the CB?"], ["Big Lorraine", "Just a fella asking if humans are real."], ["Norb", "What'd you tell him?"], ["Big Lorraine", "Depends on the truck stop."]],
		[["Big Lorraine", "I opened the second crate."], ["Norb", "And?"], ["Big Lorraine", "Packing peanuts. And a note. \"Thanks, Lorraine.\""], ["Norb", "...That's either beautiful, or a tracker."]]],
	"Hitchhiker": [
		[["Hitchhiker", "Going my way?"], ["Norb", "Which way's that?"], ["Hitchhiker", "I've narrowed it down to four."]],
		[["Norb", "How long have you been out here?"], ["Hitchhiker", "A car stopped once. I panicked. I said, \"No, thank you.\""]],
		[["Norb", "There's a bus. It's right there."], ["Hitchhiker", "I couldn't. I've put so much into this."]],
		[["Hitchhiker", "My thumb's insured."], ["Norb", "For how much?"], ["Hitchhiker", "One hand."]]],
	"Bev": [
		[["Bev", "Can't stop, hon! Lap nine hundred!"], ["Norb", "Who's counting?"], ["Bev", "Lorna is! And Lorna LIES!"]],
		[["Norb", "There aren't any shops. What are you walking for?"], ["Bev", "Spite, hon. And the floor's level."]],
		[["Bev", "I've worn a groove. Gary says it's holding up the food court."]]],
	"Lorna": [
		[["Lorna", "Nine hundred and two."], ["Norb", "She said nine hundred."], ["Lorna", "She stopped for a pretzel in 2015. I don't count pretzel laps."]],
		[["Norb", "What happens when somebody wins?"], ["Lorna", "Oh, hon. Nobody's ever told us."]],
		[["Lorna", "Bev's getting slower. So I've gotten slower too. Don't tell her."], ["Norb", "Why not just win?"], ["Lorna", "Who'd I walk with?"]]],
	"Stargazer": [
		[["Norb", "You're looking at the ground."], ["Stargazer", "Everybody's watching the sky, man. That's how it gets you."]],
		[["Stargazer", "It's all down there. Worms. Pipes. Somebody's lawn."], ["Norb", "...Whose lawn?"]],
		[["Stargazer", "I looked up once. It was just more."]]],
	"Birdwatcher": [
		[["Birdwatcher", "Shh! You'll scare it."], ["Norb", "Scare what?"], ["Birdwatcher", "The last one that's real."]],
		[["Birdwatcher", "See that one? It's got a battery door."], ["Norb", "YES. Thank you. I've got six binders on this. One of them's just feet."]],
		[["Birdwatcher", "I've watched birds for forty years. Last week, one of them took a note."]]],
	"Commuter": [
		[["Commuter", "Is this right for the surface?"], ["Norb", "It's up the ladder."], ["Commuter", "I'll wait for the train, thanks. I've paid."]],
		[["Norb", "The train's right there."], ["Commuter", "That's the local. I'm waiting for the express."]],
		[["Commuter", "What's it like up there these days?"], ["Norb", "Loud. Bright. People ask how you are."], ["Commuter", "...I'll get the next one."]]],
	"Lost Dad": [
		[["Lost Dad", "Have you seen three kids?"], ["Norb", "Which three?"], ["Lost Dad", "Any three. I've got to bring back three."]],
		[["Lost Dad", "I said \"meet me by the pumpkin.\" There are four hundred pumpkins."]],
		[["Norb", "Any luck?"], ["Lost Dad", "I found two. They're not mine. They're very polite. I'm thinking about it."]],
		[["Lost Dad", "They've been on the loudspeaker. \"WE HAVE A LOST DAD.\" They've got a desk."], ["Norb", "Are you going to go?"], ["Lost Dad", "In a minute. It's quiet out here."]]],
	"Clown On A Break": [
		[["Norb", "Do a trick."], ["Clown On A Break", "I'm on my break."], ["Norb", "When does it end?"], ["Clown On A Break", "It started in March."]],
		[["Clown On A Break", "I'm not sad. This is just how they paint it."]],
		[["Norb", "How many of you came in that car?"], ["Clown On A Break", "Just me, now. I get the front seat. It's awful."]],
		[["Clown On A Break", "Kid asked me for a balloon dog. I made him a balloon mortgage."], ["Norb", "Did he like it?"], ["Clown On A Break", "He cried. He's asked for a copy."]]],
	"Goldfish Winner": [
		[["Goldfish Winner", "I won him. His name's Kenneth."], ["Norb", "Why Kenneth?"], ["Goldfish Winner", "He told me."]],
		[["Goldfish Winner", "Kenneth says you walk like a detective."], ["Norb", "...I LIKE Kenneth."]],
		[["Goldfish Winner", "Kenneth says don't trust the cider."], ["Norb", "What's in the cider?"], ["Goldfish Winner", "His cousin."]],
		[["Norb", "Does Kenneth know anything about aliens?"], ["Goldfish Winner", "He says he'll forget it if you tell him. He says that's why they talk to him."]]],
	"Balloon Lady": [
		[["Balloon Lady", "Balloon, sir? Dollar each. Two hundred for two hundred."], ["Norb", "That isn't a deal."], ["Balloon Lady", "Somebody took it, sir."]],
		[["Balloon Lady", "I used to have more. I used to be higher."]],
		[["Norb", "What's in them?"], ["Balloon Lady", "Mostly me, sir. I've been here since six."]]],
	"Tour Guide": [
		[["Tour Guide", "ON YOUR LEFT, A CHAIR. HUMANS ALSO HAVE THESE."], ["Norb", "That's accurate. Somebody's done the reading."]],
		[["Tour Guide", "IF YOU ARE SEPARATED FROM THE GROUP, PLEASE ACCEPT IT."]],
		[["Tour Guide", "AND HERE, A VERY LIFELIKE HUMAN."], ["Norb", "Boo."], ["Tour Guide", "THEY DID NOT PAY FOR SOUND."]]],
	"Late Vleem": [
		[["Late Vleem", "LATE LATE LATE LATE."], ["Norb", "What for?"], ["Late Vleem", "FOR BEING LATE. IT STARTS AT NINE."]],
		[["Late Vleem", "MY ALARM WENT OFF IN A DIFFERENT CENTURY."]],
		[["Late Vleem", "I WAS ON TIME TODAY. IT WAS HORRIBLE. THEY GAVE ME THINGS TO DO."]]],
	"Definitely A Human": [
		[["Definitely A Human", "HELLO, FELLOW. HOW ABOUT THAT WEATHER. IT IS OUTSIDE."], ["Norb", "Where'd you get the mustache?"], ["Definitely A Human", "I GREW IT. AT THE STORE."]],
		[["Definitely A Human", "I ALSO HAVE A MORTGAGE. I KEEP IT IN A CAGE."]],
		[["Definitely A Human", "WHAT IS YOUR FAVORITE FOOD? MINE IS NAPKIN."], ["Norb", "...This guy's better at it than I am."]]],
}

## Said in passing, when he is close.
const PASSING := {
	"Jogging Man": ["On your left!", "Is it behind me? Don't tell me!", "Four thousand and one! Four thousand and two!", "I've got a second wind! It's a different wind!", "Love the hat! Can't stop!", "Which way did I come from?", "These are new shoes! They're FAST!", "If I stop, I'll have to go home!", "I can't stop! I don't know how!", "Nine miles! I live next DOOR!", "On your right! No! Your OTHER left!"],
	"Lady With A Leash": ["Duchess, heel.", "Don't jump up, Duchess. He's shy.", "She's only sniffing, dear.", "Duchess, leave the squirrel. He's got a family.", "Somebody wants a biscuit.", "Sit. ...Good girl. Did you see that?", "She's pulling today. It's the weather.", "Not on the lawn, Duchess. We've been written to.", "She only does that to people she respects.", "Duchess, leave the man's coat alone.", "We're not talking today, Duchess and I."],
	"Paperboy": ["Extra! Extra! Not much!", "Watch your windows!", "Read all about it! It's short!", "Sports! Somebody lost!", "I'm four houses behind. Since Tuesday.", "Coupons on page two! Page two's all coupons!", "Weather: some!", "I had a paper for you. It's on your roof.", "Read all about it! There's two lines!", "Extra! Weather same as yesterday!", "Man buys bread! More on page nine!"],
	"Some Kid": ["Why?", "But WHY, though?", "What's that? What's that?", "Where are we going?", "Do you know any spies?", "I can hold my breath for a whole street.", "Is it a big secret, or a little one?", "My mom says hi. She doesn't. But she would.", "Is that a real hat?", "Are you somebody's dad?", "I can count to a hundred. Do you want to hear it?"],
	"One Peterson": ["{Part}.", "Have you seen my brother?", "If he asks, I was never here.", "He's borrowed my rake. Again.", "Don't ask him about the weather. He'll have some.", "People keep waving at me. It's him they know.", "I'm the one with the hedge.", "We flipped a coin for this side of the street.", "I'm the other one. No. He is.", "He's got my umbrella."],
	"The Other Peterson": ["{Part}.", "You've met my brother.", "It was always MY rake.", "I'm the one without the hedge.", "Don't tell him you saw me smile.", "I had this walk first.", "Somebody waved at me. I waved back. No idea.", "New shoes. He won't have noticed.", "I was just looking for me.", "Did he say anything about an umbrella?"],
	"Man With A Ladder": ["Watch your head.", "Ladder coming through.", "It's lighter on the way back.", "Which way's up? No, don't tell me.", "It's got nine rungs. I've met one of them.", "Don't walk under it. It gets nervous.", "Can't wave. I've only got two hands.", "It isn't for anything. People always ask.", "Big turn! Everybody DOWN!"],
	"Big Lorraine": ["Ten four, hat.", "Eighteen gears. I use six.", "Coffee's fresh. It WAS fresh.", "That's my rig. Don't lean on her, she leans back.", "Two hundred miles by supper. Or I could have supper.", "Watch your toes. She's got eighteen wheels.", "I've got a bobblehead who looks like you."],
	"Bev": ["Nine hundred and one!", "Swing those arms, Lorna!", "On your right, hon! No, your OTHER right!", "I can smell the finish line! It's cinnamon!", "She's gaining! Don't tell her she's gaining!", "Look at that floor! Not a BUMP in it!"],
	"Lorna": ["Pretzel lap!", "I'm right behind you, Bev!", "She cuts the corner by the fountain. I've got it written down.", "My step counter's asked if I'm all right.", "That's a lap. That's a REAL lap.", "Lift your knees, Bev!"],
	"Birdwatcher": ["Shh!", "It's reloading.", "Don't look at it. LOG it.", "That's the third time that one's gone past.", "Two short, one long. It's calling it in.", "You've scared off a wren. Or it's changing shifts."],
	"Stargazer": ["Deep, man. It's all so deep.", "That's a worm. ...That's another worm.", "There's an ant down here with plans.", "You're standing on the good part.", "Grass is just the ground's hair, man.", "Whoa. Gravel."],
	"Lost Dad": ["Kids? KIDS?", "Has anyone lost a pumpkin?", "I had a map. One of them's got the map.", "If you hear somebody asking for ten dollars, that's them.", "I've been past that goat three times. He knows.", "I said five minutes. That was at noon."],
	"Clown On A Break": ["Honk. There. That's the whole show.", "The flower's off duty too.", "These shoes were a mistake. In 1998.", "Don't make me juggle.", "I used to be in insurance. THAT was funny.", "Somebody's sitting on my nose. Not this one. The good one."],
	"Goldfish Winner": ["Kenneth says hi.", "He's remembering something.", "Don't tap the bag. He's thinking.", "Kenneth likes your hat. He'd like one.", "He's been all the way around. He says it's nice there.", "Shh. He's doing his numbers."],
	"Balloon Lady": ["Balloons! Get your balloons off me!", "I'm a hundred and forty pounds, sir. TODAY.", "Don't let the red one hear you.", "If the wind gets up, tell my sister.", "Buy two, sir! I'd like to feel my heels!", "I can see the parking lot from here. I shouldn't."],
	"Tour Guide": ["KEEP UP, PLEASE. HOLD A TENTACLE.", "ON YOUR RIGHT: THE SAME WALL.", "NO QUESTIONS UNTIL THE QUESTION AREA.", "THIS WAY TO THE OTHER WAY.", "PLEASE DO NOT FEED THE GUIDE. UNLESS IT IS SOUP.", "WE HAVE LOST GARY. WE LOSE GARY EVERY TOUR."],
	"Late Vleem": ["LATE LATE LATE.", "MOVE, PLEASE. I AM VERY BEHIND.", "THE MEETING WAS YESTERDAY. I CAN STILL MAKE IT.", "I HAVE THREE WATCHES. THEY DISAGREE.", "IF ANYONE ASKS, I WAS HERE AT NINE.", "NO TIME. I LEFT IT ON THE BUS."],
	"Definitely A Human": ["HA HA. TAXES.", "I MUST GO HOME TO MY WIFE AND MY LAWN.", "I SLEPT EIGHT HOURS. IN A ROW. LYING DOWN.", "WHAT A NICE DAY TO HAVE ELBOWS.", "I ENJOY SPORTS. MY TEAM IS THE BLUE ONE.", "EXCUSE ME WHILE I BLINK."],
}

## And once, by whoever's nearest, in the minutes after he's closed a case.
const HEARD := {
	"Jogging Man": ["I heard you cracked it! I heard it while PASSING!", "Good work! Can't clap! Need my arms!", "Another one! You're FASTER than me!", "I ran past it! I didn't see a THING! Good job!", "That's how you finish something! I should TRY it!", "I told everybody! They were in CARS! They might not have heard!", "Case closed! Legs open! Got to GO!", "I had a theory! I left it back at the corner!"],
	"Lady With A Leash": ["Duchess heard you solved it. She hears everything.", "Well done, dear. Duchess would shake your hand.", "We had our own suspicions, dear. Duchess wouldn't go near them.", "Duchess says she could smell it a mile off.", "We walked past there every day. She pulled. I should've listened.", "She'd like to help with the next one. She's very hard to spot.", "You've earned a treat, dear. ...That was for her. Well, you have it."],
	"Paperboy": ["You're in the paper, mister! Page one! There's a page one!", "Case closed! I've got forty of these to throw!", "They've spelled your name right! I checked! It's a first!", "Late edition! I had to do the whole street TWICE!", "My mom cut you out! You're on the fridge! Next to the pizza place!", "They've moved the crossword for you! People are FURIOUS!", "You're under the fold! It's still good! It's warmer!", "Thirty four words, all about you! One of them's \"robe\"!"],
	"Some Kid": ["You solved it! Did you use a magnifying glass?", "Can I help with the next one? I've got a flashlight.", "Did they cry? Did YOU cry?", "How did you know? How, though?", "I solved one too. It was the cat.", "We played you at recess. I was the hat.", "Did you get to say \"aha\"?", "What do you do with the clues, after?"],
	"One Peterson": ["Heard you closed one. My brother'll say he knew.", "I was about to say it was them. My brother talked over me.", "We had a bet on it. I'm owed a rake.", "Good work. Don't start on us.", "They asked me about it. They'd asked the wrong one."],
	"The Other Peterson": ["Heard you closed one. I knew.", "I had it down as the other fella. I usually do.", "We had a bet on it. I'm not discussing it.", "If you ever look into a missing rake, I'm available.", "You've closed another one. My brother still can't close a gate."],
	"Man With A Ladder": ["Heard you got to the bottom of it. That's where I like it.", "I could've told you, from up here. Nobody asks up.", "You took it one step at a time. That's the only way I know.", "Case closed? Then I can fold this.", "I'd shake your hand, but I'm holding a ladder."],
	"Big Lorraine": ["Heard it on the radio, hat. Four states know about you now.", "They were talking about you at the pumps. Ten four on that.", "You closed another one? I've got loads that take longer."],
	"Bev": ["We heard you got them! We heard it by the shoes!", "That's the way! Finish strong, hon!"],
	"Lorna": ["Bev says she knew. Bev did NOT know.", "You solved it standing still? I can't do anything standing still."],
	"Birdwatcher": ["I had you in the book. \"Large brown hat. Solving.\"", "Nice work. Quietly, though."],
	"Stargazer": ["You found out, man. That's heavy. How do you put it down?", "I heard. The grass told me. It was the wind. Same thing."],
	"Balloon Lady": ["Heard about you, sir! News travels UP!", "You got to the bottom of it! I never do, sir!"],
	"Clown On A Break": ["Heard you cracked one. I crack them all day. Nobody writes it up.", "Good for you. That's my serious face. It's under the other one."],
	"Goldfish Winner": ["Kenneth heard. He's told himself about it nine times.", "Kenneth says well done. Then he went behind the plant."],
}

## Things with no explanation. [id, name, words, where it can happen]
const ODD := [
	["glitch", "Four Seconds", "Everybody in town stopped. For four seconds. Then they carried on. I've got it on my watch.", ["pudding"]],
	["tender", "Manna", "A chicken tender fell out of a clear sky. It landed on its end, and it STOOD there. I'm not made of stone.", ["pudding", "farm", "east", "lake", "hill", "fair"]],
	["shadow", "The Round Shadow", "Something went over. Clouds don't brake.", ["pudding", "farm", "east", "lake", "fair"]],
	["lamps", "Lamps In Code", "The streetlights blinked out a word, in Morse. The word was \"SORRY\".", ["pudding"]],
	["grid", "Birds In A Grid", "Sixteen birds. Four rows of four. Nobody's in a grid by accident.", ["pudding", "farm", "east"]],
	["cow", "Cow With An Appointment", "A cow went down the street like she was late for something. Nobody looked. I looked.", ["pudding", "east"]],
	["beige", "The Slow Sedan", "A beige car. Four miles an hour. The window went down, and it said \"NOTHING TO SEE\". It was a very nice voice.", ["pudding", "east"]],
	["me", "The Other Me", "I saw myself. Across the street. He tipped his hat. I've got to stand up straighter.", ["pudding", "east", "farm", "lake"]],
	["gnome", "Gnome Now, Gnome Later", "There was a gnome. I looked away. Then there wasn't.", ["pudding", "farm", "hill", "lake", "under", "fair"]],
	["ducks", "Nine Ducks", "Nine ducks, in step. The last one had a lanyard.", ["pudding", "lake", "fair"]],
	["wave", "Everybody Waved", "They all stopped, and waved. At me. What do they know?", ["pudding", "mall", "fair"]],
	["hum", "The Hum", "The Hum's back. It's in the key of G. I hummed along, and it got embarrassed.", ["pudding", "farm", "east", "hill", "lake", "under", "fair"]],
	["confetti", "Light Confetti", "It rained confetti. For about a second. One piece said \"SOON\".", ["pudding", "farm", "mall", "fair"]],
]
const GOES := {
	"pudding": [[6, 37.2], [22, 37.2], [40, 37.2], [58, 37.2], [74, 37.2], [92, 37.2], [108, 37.2], [8, 43.6], [30, 43.6], [48, 43.6], [64, 43.6], [88, 43.6], [110, 43.6], [4, 64.8], [26, 64.8], [46, 64.8], [64, 64.8], [90, 64.8], [108, 64.8], [50.6, 54], [58, 54]],
	"home": [[9.4, 42.6], [38, 31.6], [31, 35.2], [64, 30.6], [44, 40], [24, 36]],
	"fair": [[8, 22.4], [23, 22.4], [31, 22.4], [48, 22.4], [62, 21], [71, 22.4], [38, 30], [38, 44], [56, 26], [55.6, 37.6], [16.6, 41], [27, 41]],
	"mall": [[24, 26], [41, 20], [58, 26], [58, 40], [41, 44], [24, 40]],
}
## Traffic: [the road's line, which way along x, how far the road runs]. It starts where the map does. On a long road, only the
## stretch he's on has cars: they turn in from a side street, out of sight.
const NEAR := 60.0
const ROADS := {"pudding": [[39.1, 1, 378], [41.0, -1, 378], [67.1, 1, 378], [69.0, -1, 378], [-16.9, 1, 48], [95.1, 1, 378], [125.0, -1, 378], [151.1, 1, 378], [181.0, -1, 378], [207.1, 1, 378]], "up_town": [[59.1, 1, 116], [61.0, -1, 116]], "east": [[31.1, 1, 92], [33.0, -1, 92]]}
## Animals: [kind, how many, x, z, spread]
const BEASTS := {
	"pudding": [["bird", 6, 96, 35, 6], ["bird", 5, 60, 48, 8], ["bird", 4, 28, 45, 7], ["squirrel", 2, 24, 40, 12], ["squirrel", 2, 92, 46, 10], ["raccoon", 2, 40, 62, 10], ["goose", 1, 84, 47, 5]],
	"up_town": [["bird", 6, 18, 48, 6], ["bird", 5, 62, 50, 9], ["squirrel", 2, 26, 32, 8], ["goose", 1, 9, 44, 5], ["raccoon", 1, 80, 48, 6]],
	"bk_woods": [["bird", 5, 70, 60, 5], ["bird", 4, 36, 61, 5], ["squirrel", 2, 74, 66, 6], ["squirrel", 2, 40, 17, 5]],
	"farm": [["chicken", 6, 16, 24, 6], ["bird", 6, 30, 30, 9], ["bird", 4, 52, 42, 7]],
	"east": [["bird", 6, 46, 46, 10], ["bird", 4, 14, 34, 7], ["squirrel", 2, 70, 28, 7]],
	"lake": [["goose", 2, 30, 20, 7], ["bird", 5, 44, 36, 9], ["squirrel", 3, 40, 40, 14], ["raccoon", 2, 62, 40, 5]],
	"fair": [["goose", 1, 46, 41, 5], ["raccoon", 2, 28, 26, 7], ["bird", 6, 50, 33, 6], ["chicken", 4, 18, 26, 5]],
	"hill": [["bird", 4, 28, 28, 7], ["squirrel", 1, 14, 22, 6]],
	"mall": [["bird", 2, 41, 30, 9]],
	"under": [["rat", 4, 26, 16, 14]],
	"home": [["blob", 5, 38, 30, 12]],
	"moon": [["bird", 1, 44, 30, 4]],
}
const CARS := ["7a3b38", "4a6a7a", "8a7a5a", "5a6a4a", "c8a84a", "6a5a7a", "a8a498"]

var g: Game
var place: Place
var crew: Array = [] # {p, path, wait, bark, say}
var cars: Array = []
var beasts: Array = []
var _closed := 0 # how many cases he'd closed when somebody last said something about it
var _closed_in := -1 # and which sitting that was
var frozen := 0.0
var _shift := 0.0
var going := false # something odd is happening
var _bits: Array = [] # what it left lying about


## Everyone is put out again whenever the place is peopled.
func fill() -> void:
	if _closed_in != g._sitting or _closed > Cases.closed(): # another save, or another day
		_closed_in = g._sitting
		_closed = Cases.closed()
	var off: bool = G.hero != "Norb" or g.place == null or g.story.now.get("no_cases", false)
	var same := place == g.place and place != null and not off
	var were := {}
	for c: Dictionary in crew:
		if same:
			were[c.who] = c.last
	crew.clear()
	if not same:
		for l: Array in [beasts, cars, _bits]:
			for q: Variant in l:
				var n: Variant = q.n if q is Dictionary else q
				if n != null and is_instance_valid(n):
					n.queue_free()
			l.clear()
	place = g.place
	if off:
		place = null
		return
	var night: bool = Hours.dark(g._light_to)
	for who: String in WHO:
		var w: Dictionary = WHO[who]
		if w.in != place.key or place.folk.has(who) and place.folk[who].has_meta("stays"): # somebody else has put him where he's to be
			continue
		if not _waits(who) and (night and w.get("day", false) and not WeeHours.needed(g, who) or not _about(who)):
			continue
		var at := Vector3(w.at[0], 0, w.at[1]) if w.has("at") else _stop(who)
		_join(who, were.get(who, place.nearest_free(at)))
	if same:
		return
	for b: Array in BEASTS.get(place.key, []):
		if not _up(b[0], night): continue
		for i in b[1]:
			var at := place.nearest_free(Vector3(b[2] + randf_range(-b[4], b[4]), 0, b[3] + randf_range(-b[4], b[4])))
			if place.room_of(at) < 0 or not place.sky:
				beasts.append(_beast(b[0], at))
	if ROADS.has(place.key) and not Traffic.on(place): # in town that's extras/lf_traffic.gd
		for road: Array in ROADS[place.key]:
			if road[0] > place.z0 + place.d: continue # that street isn't there yet
			var r: Array = [road[0], road[1], mini(road[2], place.x0 + place.w), place.x0]
			cars.append({"n": null, "r": r, "t": randf_range(2.0, 25.0), "v": 0.0, "honk": 0.0})


func _join(who: String, at: Vector3) -> void:
	var w: Dictionary = WHO[who]
	var p := place.person(who, at.x, at.z, w.get("turn", randf() * 360.0), w.get("pose", "stand"))
	if who == "Some Kid" and int(G.looked.get("w_" + who, 0)) >= 4:
		var l: Dictionary = Cast.look(who).duplicate()
		l.hat = "fedora"
		p.wear(l)
	if w.has("with"):
		_carry(p, w.with)
	crew.append({"p": p, "who": who, "w": w, "path": PackedVector3Array(), "wait": randf() * 6.0, "said": randf() * 10.0, "with": 0.0, "last": at})


## Whether he's been told where to find them, and they're not to be anywhere else till he has.
func _waits(who: String) -> bool: return place != null and place.key == "pudding" and Clients.spot(who) != Vector3.INF


## Whether somebody's out at this hour, or he needs them to be.
func _about(who: String) -> bool:
	if SdDesk.posing(who): return false # they're having their picture taken
	if SdLent.has_them(who): return false # they're both on Custard Street
	var q: Array = WHO[who].get("out", [])
	return q.is_empty() or not Hours.whole() or WeeHours.between(q[0], q[1]) or WeeHours.needed(g, who)


## Which animals are awake.
func _up(kind: String, night: bool) -> bool:
	if place.key not in ["pudding", "up_town"]: return true
	if kind == "raccoon": return night or place.key == "up_town" and not Hours.whole()
	return kind not in ["bird", "squirrel"] or not night or not Hours.whole()


## The street changes over as it gets late, or early. Nobody comes or goes where he can see it.
func _change_over() -> void:
	if place == null: return
	for who: String in WHO:
		if WHO[who].in == place.key and not place.folk.has(who) and _waits(who) and (g.robot or _stop(who).distance_to(g.norb.position) > 15.0 and not place.seen(_stop(who))): _join(who, place.nearest_free(_stop(who)))
	if g.robot or not Hours.going(g) or not Hours.whole(): return
	var me := g.norb.position
	for c: Dictionary in crew.duplicate():
		if _about(c.who) or _waits(c.who) or not is_instance_valid(c.p) or c.p.position.distance_to(me) < 15.0 or place.seen(c.p.position): continue
		crew.erase(c)
		place.drop(c.who)
	for who: String in WHO:
		if WHO[who].in != place.key or place.folk.has(who) or not _about(who): continue
		var at := place.nearest_free(_stop(who))
		if at.distance_to(me) > 15.0 and not place.seen(at): _join(who, at)
	var night := Hours.dark(g.hour)
	for b: Dictionary in beasts.duplicate():
		if _up(b.kind, night) or is_instance_valid(b.n) and (b.n.position.distance_to(me) < 15.0 or place.seen(b.n.position)): continue
		beasts.erase(b)
		if is_instance_valid(b.n): b.n.queue_free()
	for b: Array in BEASTS.get(place.key, []):
		if not _up(b[0], night) or beasts.any(func(q: Dictionary) -> bool: return q.kind == b[0] and Vector2(q.home.x - b[2], q.home.z - b[3]).length() < b[4] * 1.5): continue
		var n := beasts.size()
		for i in b[1]:
			var at := place.nearest_free(Vector3(b[2] + randf_range(-b[4], b[4]), 0, b[3] + randf_range(-b[4], b[4])))
			if place.room_of(at) < 0 and at.distance_to(me) > 15.0 and not place.seen(at): beasts.append(_beast(b[0], at))
		if beasts.size() > n: return # the rest of them next time: they don't all get up at once


func _stop(who: String) -> Vector3:
	if _waits(who): return Clients.spot(who)
	var l: Array = WHO[who].get("goes", GOES.get(place.key, []))
	if l.is_empty():
		var v: Array = place.spots.values()
		return v[randi() % v.size()]
	var q: Array = l[randi() % l.size()]
	return Vector3(q[0] + randf_range(-1.0, 1.0), 0, q[1] + randf_range(-0.4, 0.4))


func _carry(p: Person, what: String) -> void:
	var m := Kit.Mesher.new()
	if what == "ladder":
		for x: float in [-0.16, 0.16]:
			m.bar(Vector3(0.42, 1.28 + x, -1.3), Vector3(0.42, 1.28 + x, 1.3), 0.025, Color("c8a060"))
		for i in 7:
			m.bar(Vector3(0.42, 1.12, -1.1 + i * 0.36), Vector3(0.42, 1.44, -1.1 + i * 0.36), 0.018, Color("c8a060"))
	elif what == "fishbag":
		m.ball(Vector3(0.36, 0.72, 0.16), Vector3(0.13, 0.15, 0.13), Color("8ac8e8"), 0, 0.2).ball(Vector3(0.38, 0.72, 0.27), Vector3(0.055, 0.035, 0.03), Color("ff8a2a"), 0, 0.4)
	elif what == "balloons":
		for i in 6:
			var a := i * 1.05
			var top := Vector3(0.36 + cos(a) * 0.34, 2.3 + (i % 3) * 0.24, 0.1 + sin(a) * 0.34)
			m.bar(Vector3(0.36, 0.85, 0.15), top, 0.006, Color("e8e4d8"), 0, 0, 3).ball(top + Vector3(0, 0.18, 0), Vector3(0.17, 0.21, 0.17), [Color("d84a4a"), Color("e8b83a"), Color("4a9ad8"), Color("6ac07a")][i % 4], 0, 0.12)
	else: # stiff, with a collar on the end, and nobody in it
		m.bar(Vector3(0.36, 0.86, 0.2), Vector3(0.42, 0.42, 1.25), 0.014, Color("c83a4a"))
		for i in 8:
			var a := i * TAU / 8
			m.ball(Vector3(0.42 + cos(a) * 0.09, 0.4 + sin(a) * 0.09, 1.28), Vector3(0.028, 0.028, 0.028), Color("e8c84a"))
	p.add_child(Kit.show(m.done()))


# ---------------------------------------------------------------- talking

func chat(who: String) -> void:
	var p: Person = g.place.folk.get(who) # a mission may have put them there itself, with nobody else out
	if p == null: return
	var l: Array = OneStar.talks(who)
	if l.is_empty(): l = TALKS[who]
	var n := int(G.looked.get("w_" + who, 0))
	G.looked["w_" + who] = n + 1
	p.speed = 0.0
	p.face_to(g.norb.position)
	G.nerve = maxf(0.0, G.nerve - 0.02 * Traits.people())
	Traits.learn("talk", 1.5)
	var more: Array = SmallTalk.next(g.story, who) if n >= l.size() else []
	await g.talk(l[mini(n, l.size() - 1)] if more.is_empty() else more)
	if n == l.size() - 1 and is_instance_valid(p):
		g.ui.toast("Regular: %s" % who, "That's everything they've got to say. For now.", UI.AMBER)
	if who == "Some Kid" and n == 3 and is_instance_valid(p):
		var k: Dictionary = Cast.look(who).duplicate()
		k.hat = "fedora"
		p.wear(k)
	for c: Dictionary in crew:
		if c.who == who:
			c.wait = 1.5
			c.said = 12.0
			c.with = 0.0
			c.path = PackedVector3Array()


# ---------------------------------------------------------------- every frame

func tick(dt: float) -> void:
	if place == null or g.place != place or g.norb == null:
		return
	frozen = maxf(0.0, frozen - dt)
	var me := g.norb.position
	if frozen <= 0.0:
		for c: Dictionary in crew:
			if is_instance_valid(c.p):
				_walk(c, dt, me)
				c.last = c.p.position
		if Traffic.on(place): Traffic.run(g, dt)
		else:
			for c: Dictionary in cars: _drive(c, dt, me)
		for b: Dictionary in beasts:
			_live(b, dt, me)
	if g.tied() or g.robot or going or not g.guards.is_empty() or g.story.now.has("tick"):
		return
	_shift -= dt
	if _shift <= 0.0:
		_shift = 1.5
		_change_over()
	var b := Extras.box("life") # "next": how long till the next odd thing. It's saved, or every time he sat down to play there'd be one
	b.next = float(b.get("next", 75.0 if odd_count() == 0 else randf_range(180.0, 480.0))) - dt
	if G.special == "" and not g.story.at_least("pants"): b.next = maxf(b.next, 30.0) # the first day's strange enough, and nothing should talk over his first case
	if b.next <= 0.0 and (place.inside < 0 or not place.sky):
		var l := ODD.filter(func(o: Array) -> bool: return place.key in o[3] and not G.looked.has("odd_" + o[0]) and (o[0] != "lamps" or g.hour > 20.0 or g.hour < 5.5))
		b.next = 20.0 if l.is_empty() else randf_range(480.0, 900.0) # there are only thirteen, and it's a big town
		if not l.is_empty():
			happen(l[randi() % l.size()][0])


func _walk(c: Dictionary, dt: float, me: Vector3) -> void:
	var p: Person = c.p
	var far := p.position.distance_to(me)
	c.said = maxf(0.0, c.said - dt)
	if g.busy == 0: c["by"] = far
	if g.busy > 0 and float(c.get("by", far)) < 2.4 and far < 2.4: # he was standing right there when it began: he may be who it's about
		p.speed = 0.0
		return
	if g.busy > 0 and far < 5.5 and c.with <= 0.0 and not c.path.is_empty(): # nobody strolls into the middle of a scene: on past it, or somewhere else
		var to: Vector3 = (c.path[0] - p.position) * Vector3(1, 0, 1)
		if to.dot(me - p.position) > 0.0:
			c.path = PackedVector3Array()
			c.wait = randf_range(1.0, 3.0)
	if far < 3.2 and c.said <= 0.0 and not g.tied() and PASSING.has(c.who) and not g.robot and g.guards.is_empty() and g.norb.talking <= 0.0 and place.clear(p.position, me): # and not through a wall
		c.said = randf_range(14.0, 30.0)
		var just := Cases.closed() > _closed and HEARD.has(c.who)
		if just: _closed = Cases.closed()
		var side := "" if just or G.hero != "Norb" or place.key != "pudding" or randf() < 0.4 else Sides.echo(c.who) # something small he's seen through to the end, or hasn't found
		g.bark(side if side != "" else Fresh.of(OneStar.passing(c.who) if not just and not OneStar.passing(c.who).is_empty() else (HEARD if just else PASSING)[c.who]), p)
		if c.w.get("follows", false):
			c.with = 18.0
	if c.w.speed == 0.0:
		if far < 3.0:
			p.face_to(me)
		return
	c.with = maxf(0.0, c.with - dt)
	if c.with > 0.0 and place.sky and place.inside >= 0: # it's rude to follow somebody indoors. He waits for a bit, and then he's bored
		c.path = PackedVector3Array()
		p.speed = 0.0
		if far < 8.0: p.face_to(me)
		return
	if c.with > 0.0: # after him, asking
		if far > 1.7 and far < 12.0:
			c.wait -= dt
			if c.path.is_empty() or c.wait < -0.5:
				c.wait = 0.0
				c.path = place.path(p.position, me)
		else:
			c.path = PackedVector3Array()
			p.face_to(me)
	elif c.path.is_empty():
		p.speed = 0.0
		c.wait -= dt
		if c.wait > 0.0:
			return
		c.path = place.path(p.position, _stop(c.who))
		c.wait = randf_range(0.3, 5.0) if c.w.speed < 2.3 else (0.0 if c.path.size() > 1 else 2.0)
	if c.path.is_empty():
		p.speed = 0.0
		return
	var pace: float = c.w.speed * (1.45 if c.with > 0.0 else 1.0)
	var d: Vector3 = (c.path[0] - p.position) * Vector3(1, 0, 1)
	if d.length() < 0.15:
		c.path.remove_at(0)
		return
	for q: Dictionary in cars: # looks before crossing
		if q.n and is_instance_valid(q.n) and absf(q.n.position.x - p.position.x) < 6.0 and absf(q.n.position.z - p.position.z - signf(d.z) * 1.6) < 0.7 and absf(d.z) > absf(d.x):
			if float(q.v) < 0.2: # it's stopped, and it may be for him: they'd both wait for ever, and the whole street with them
				var to := p.position + d.normalized() * 0.4
				if float(c.get("look", 0.0)) >= 3.0 or not Traffic._touches(q.n, Vector2(to.x, to.z), 1.4): continue
				c["look"] = float(c.get("look", 0.0)) + dt
			p.speed = 0.0
			return
	if d.length() > 0.0 and not cars.any(func(q: Dictionary) -> bool: return q.n and is_instance_valid(q.n) and q.n.position.distance_to(p.position) < 5.0): c["look"] = 0.0
	var step := _round(p, d.limit_length(minf(d.length(), pace * dt)), me)
	c["held"] = float(c.get("held", 0.0)) + dt if step == Vector3.ZERO else 0.0
	if step == Vector3.ZERO and float(c.held) < 2.0:
		p.speed = 0.0
		if d.length() < 0.7: c.path.remove_at(0) # somebody's standing right there: on to the next bit
		return
	if step == Vector3.ZERO: step = d.limit_length(minf(d.length(), pace * dt)) # nobody waits for ever
	p.position += step
	p.speed = pace
	p.turn(atan2(step.x, step.z))


## The way past whoever's standing there, him or anybody else: straight on, a bit to one side, or not at all just now.
func _round(p: Person, step: Vector3, me: Vector3) -> Vector3:
	if g.robot: return step
	var near: Array[Vector3] = []
	if me.distance_to(p.position) < 1.2 and g.norb.visible: near.append(me)
	for q: Variant in place.folk.values():
		if is_instance_valid(q) and q != p and q.visible and q.position.distance_to(p.position) < 1.2: near.append(q.position)
	if near.is_empty(): return step
	for turn: float in [0.0, 0.6, -0.6, 1.2, -1.2, 1.7, -1.7]:
		var by := step.rotated(Vector3.UP, turn)
		var to := p.position + by
		if turn != 0.0 and place.hits(to, 0.24): continue
		if near.all(func(o: Vector3) -> bool:
			var off := (o - to) * Vector3(1, 0, 1)
			return off.length() > 0.62 or off.length() > ((o - p.position) * Vector3(1, 0, 1)).length()): return by
	return Vector3.ZERO


## Something's standing in the road this evening: chairs, a truck. Then nobody drives there.
func _shut(z: float, x: float) -> bool:
	for n: Node3D in place._still.get_children():
		if absf(n.position.z - z) < 2.6 and absf(n.position.x - x) < NEAR + 5.0 and not n.is_queued_for_deletion():
			var s: Vector3 = n.get_meta("size", Vector3.ZERO)
			var deep := s.x if absf(n.basis.z.x) > 0.7 else s.z
			if s.y > 0.25 and n.position.y < 1.0 and absf(n.position.z - z) < 0.9 + deep * 0.5: return true
	return false


func _headlights(n: Node3D) -> void:
	var m := Kit.Mesher.new()
	for x: float in [-0.62, 0.62]:
		m.box(Vector3(x, 0.64, 2.07), Vector3(0.34, 0.16, 0.02), Color("fff2c8"), 0, 3.0)
		m.box(Vector3(x * 1.06, 0.66, -2.07), Vector3(0.28, 0.16, 0.02), Color("e83a2a"), 0, 1.6)
	n.add_child(Kit.show(m.done()))
	n.add_child(Kit.lamp(Vector3(0, 0.9, 4.2), Color("ffedc0"), 1.6, 6.5))


func _drive(c: Dictionary, dt: float, me: Vector3) -> void:
	var way: float = c.r[1]
	if c.n == null:
		c.t -= dt
		if c.t <= 0.0:
			if me.x < c.r[3] - NEAR or me.x > c.r[2] + NEAR or absf(me.z - c.r[0]) > 45.0:
				c.t = 2.0
				return
			var x0 := maxf(c.r[3] + 2.5, me.x - NEAR) if way > 0 else minf(c.r[2] - 2.5, me.x + NEAR)
			if absf(me.x - x0) < 13.0 and absf(me.z - c.r[0]) < 12.0:
				c.t = 3.0 # not while he is watching the end of the world
				return
			if _shut(c.r[0], me.x):
				c.t = 6.0
				return
			c.n = Kit.prop("car", {"c": CARS[randi() % CARS.size()]})
			place.add_child(c.n)
			c.n.position = Vector3(x0, 0, c.r[0])
			c.n.rotation.y = PI / 2 * way
			c.v = 5.0
			if Hours.dark(g.hour): _headlights(c.n)
		return
	var n: Node3D = c.n
	var want: float = c.get("top", 6.0)
	var ahead := (me.x - n.position.x) * way
	var side := absf(me.z - n.position.z)
	if side < 1.5 and ahead > 0.0 and ahead < 6.5:
		want = 0.0
		c.honk -= dt
		if c.honk <= 0.0 and c.v < 1.0:
			c.honk = 3.5
			Sound.play("beepbeep", -8.0)
	for w: Dictionary in crew:
		if is_instance_valid(w.p):
			var a: float = (w.p.position.x - n.position.x) * way
			if a > 0.0 and a < 5.0 and absf(w.p.position.z - n.position.z) < 1.3:
				want = 0.0
	for who: String in place.folk: # and for everybody else
		var q: Person = place.folk[who]
		if is_instance_valid(q) and q.visible and absf(q.position.z - n.position.z) < 1.3:
			var a := (q.position.x - n.position.x) * way
			if a > 0.0 and a < 5.0: want = 0.0
	c.v = move_toward(c.v, want, dt * (9.0 if want == 0.0 else 3.0))
	n.position.x += way * c.v * dt
	n.visible = place.inside < 0 or place.seen(n.position)
	if side < 1.15 and absf(ahead) < 2.3 and not g.robot and g.busy == 0: # nobody walks through a car
		g.norb.position = place.slide(g.norb.position, Vector3(0, 0, (1.0 if me.z >= n.position.z else -1.0) * dt * 5.0))
	if n.position.x < c.r[3] + 2.0 or n.position.x > c.r[2] - 2.0 or absf(n.position.x - me.x) > NEAR + 10.0 or absf(n.position.z - me.z) > 60.0:
		if absf(me.x - n.position.x) > 13.0 or c.v > 3.0:
			n.queue_free()
			c.n = null
			c.erase("top")
			c.t = randf_range(9.0, 34.0) * (2.5 if g.hour > 21.0 or g.hour < 6.0 else 1.0)


# ---------------------------------------------------------------- animals

func _beast(kind: String, at: Vector3) -> Dictionary:
	var n := Node3D.new()
	place.add_child(n)
	n.position = at
	n.rotation.y = randf() * TAU
	var b := {"n": n, "kind": kind, "home": at, "t": randf() * 3.0, "fear": 0.0, "to": at, "off": 0.0, "v": 0.0, "wing": null}
	var m := Kit.Mesher.new()
	match kind:
		"bird":
			var c: Color = [Color("6a7078"), Color("8a7a6a"), Color("585c66")][randi() % 3]
			m.ball(Vector3(0, 0.13, 0), Vector3(0.075, 0.075, 0.13), c).ball(Vector3(0, 0.23, 0.1), Vector3(0.05, 0.05, 0.055), c.darkened(0.25)).bar(Vector3(0, 0.23, 0.14), Vector3(0, 0.22, 0.2), 0.014, Color("d8a040"))
			m.box(Vector3(0, 0.14, -0.16), Vector3(0.07, 0.02, 0.12), c.darkened(0.3))
			for x: float in [-0.03, 0.03]: m.bar(Vector3(x, 0, 0), Vector3(x, 0.08, 0), 0.008, Color("d87a4a"))
			var w := Kit.Mesher.new()
			for x: float in [-1.0, 1.0]: w.box(Vector3(x * 0.17, 0, 0), Vector3(0.26, 0.015, 0.13), c.darkened(0.1))
			b.wing = Kit.show(w.done())
			b.wing.position.y = 0.17
			b.wing.visible = false
			n.add_child(b.wing)
			if randi() % 5 == 0: # one in five has a lens
				m.ball(Vector3(0, 0.24, 0.155), Vector3(0.02, 0.02, 0.02), Color("ff3a2a"), 0, 2.0)
		"squirrel", "rat", "raccoon":
			var c: Color = {"squirrel": Color("a8683a"), "rat": Color("7a7478"), "raccoon": Color("7c7c84")}[kind]
			var s := 1.7 if kind == "raccoon" else 1.0
			m.ball(Vector3(0, 0.12, 0) * s, Vector3(0.08, 0.09, 0.14) * s, c).ball(Vector3(0, 0.2, 0.14) * s, Vector3(0.06, 0.055, 0.07) * s, c.lightened(0.08))
			for x: float in [-1.0, 1.0]: m.ball(Vector3(x * 0.04, 0.26, 0.12) * s, Vector3(0.02, 0.028, 0.015) * s, c.darkened(0.2)).ball(Vector3(x * 0.03, 0.21, 0.195) * s, Vector3(0.012, 0.012, 0.01) * s, Color.BLACK)
			if kind == "squirrel": m.bar(Vector3(0, 0.12, -0.12), Vector3(0, 0.36, -0.2), 0.05, c.lightened(0.12), 15, 0, 7, 0.07)
			elif kind == "rat": m.bar(Vector3(0, 0.08, -0.12), Vector3(0.04, 0.05, -0.36), 0.012, Color("d89a9a"))
			else:
				m.box(Vector3(0, 0.36, 0.33), Vector3(0.17, 0.045, 0.03), Color("26242a"))
				for i in 5: m.ball(Vector3(0, 0.2, -0.24 - i * 0.07), Vector3(0.06, 0.06, 0.045), Color("35343a") if i % 2 else c)
				m.bar(Vector3(-0.07, 0.24, 0.42), Vector3(0.07, 0.26, 0.42), 0.028, Color("e0a040"))
		"chicken":
			m.ball(Vector3(0, 0.24, 0), Vector3(0.13, 0.13, 0.17), Color("ece6d8")).ball(Vector3(0, 0.42, 0.13), Vector3(0.06, 0.08, 0.06), Color("ece6d8")).box(Vector3(0, 0.52, 0.13), Vector3(0.02, 0.05, 0.08), Color("c8382e")).bar(Vector3(0, 0.42, 0.18), Vector3(0, 0.41, 0.24), 0.018, Color("e0a030"))
			m.box(Vector3(0, 0.34, -0.17), Vector3(0.05, 0.14, 0.08), Color("d8d0be"))
			for x: float in [-0.05, 0.05]: m.bar(Vector3(x, 0, 0), Vector3(x, 0.14, 0), 0.012, Color("e0a030"))
		"goose", "duck":
			var c := Color("ece8dc") if kind == "goose" else Color("a8845a")
			var s := 1.0 if kind == "goose" else 0.6
			m.ball(Vector3(0, 0.34, 0) * s, Vector3(0.18, 0.17, 0.28) * s, c).bar(Vector3(0, 0.4, 0.2) * s, Vector3(0, 0.82, 0.27) * s, 0.055 * s, c, 0, 0, 8, 0.045 * s).ball(Vector3(0, 0.86, 0.29) * s, Vector3(0.065, 0.06, 0.085) * s, c).bar(Vector3(0, 0.85, 0.35) * s, Vector3(0, 0.84, 0.46) * s, 0.035 * s, Color("e8902a"), 0, 0, 6, 0.02 * s)
			m.box(Vector3(0, 0.4, -0.3) * s, Vector3(0.16, 0.05, 0.16) * s, c.darkened(0.1))
			for x: float in [-1.0, 1.0]: m.ball(Vector3(x * 0.055, 0.88, 0.32) * s, Vector3(0.014, 0.014, 0.012) * s, Color.BLACK).bar(Vector3(x * 0.07, 0, 0) * s, Vector3(x * 0.07, 0.2, 0) * s, 0.02 * s, Color("e8902a")).box(Vector3(x * 0.07, 0.01, 0.05) * s, Vector3(0.09, 0.02, 0.13) * s, Color("e8902a"))
		"blob":
			var c := Color.from_hsv(randf(), 0.35, 0.9)
			m.ball(Vector3(0, 0.12, 0), Vector3(0.15, 0.13, 0.15), c, 0, 0.25)
			m.ball(Vector3(0, 0.18, 0.12), Vector3(0.045, 0.045, 0.03), Color.WHITE).ball(Vector3(0, 0.18, 0.148), Vector3(0.018, 0.018, 0.01), Color.BLACK)
	n.add_child(Kit.show(m.done()))
	return b


func _live(b: Dictionary, dt: float, me: Vector3) -> void:
	var n: Node3D = b.n
	if not is_instance_valid(n):
		return
	n.visible = b.off <= 0.0 and place.seen(n.position)
	var far := (n.position - me).length()
	b.fear = maxf(0.0, b.fear - dt)
	if b.off > 0.0: # flown away for a bit
		b.off -= dt
		if b.off <= 0.0:
			if far > 9.0:
				n.position = b.home
			else:
				b.off = 4.0
		return
	match b.kind:
		"bird":
			if b.has("up"):
				b.up += dt
				n.position += Vector3(b.go.x, 0.85, b.go.z) * dt * 4.6
				b.wing.visible = true
				b.wing.rotation.z = sin(b.up * 34.0) * 0.9
				if b.up > 2.2:
					b.erase("up")
					b.wing.visible = false
					b.off = randf_range(9.0, 22.0)
				return
			if far < (1.4 if g.norb.sneaking else 2.9) and not b.has("grid"):
				var a := (n.position - me).normalized().rotated(Vector3.UP, randf_range(-0.7, 0.7))
				b.go = a
				b.up = 0.0
				n.rotation.y = atan2(a.x, a.z)
				if far < 4.0: Sound.play("flutter", -12.0, randf_range(0.9, 1.2))
				return
		"goose":
			if _goose(b, dt, me, far):
				return
		_:
			if far < (1.2 if g.norb.sneaking else 2.4) and b.fear <= 0.0 and b.kind != "duck":
				b.fear = 1.3
				b.to = n.position + (n.position - me).normalized().rotated(Vector3.UP, randf_range(-0.6, 0.6)) * 5.0
				if b.kind == "chicken": Sound.play("cluck", -12.0)
				elif b.kind == "raccoon": Sound.play("chitter", -10.0)
	b.t -= dt
	if b.t <= 0.0:
		b.t = randf_range(0.8, 3.4)
		b.to = b.home + Vector3(randf_range(-2.5, 2.5), 0, randf_range(-2.5, 2.5))
	_go(b, b.to, (4.4 if b.fear > 0.0 else 0.8), dt)


## One step on the ground, hopping, and round nothing: they just stop at walls.
func _go(b: Dictionary, to: Vector3, pace: float, dt: float) -> void:
	var n: Node3D = b.n
	var d := (to - n.position) * Vector3(1, 0, 1)
	if d.length() < 0.15:
		n.position.y = 0.0
		return
	var was := n.position
	n.position.y = 0.0
	n.position = place.slide(n.position, d.normalized() * pace * dt, 0.15)
	if n.position.distance_to(Vector3(was.x, 0, was.z)) < pace * dt * 0.2:
		b.to = n.position
	b.v += dt * pace * (6.0 if b.kind != "goose" else 4.0)
	n.position.y = absf(sin(b.v)) * (0.06 if b.kind not in ["goose", "duck"] else 0.02)
	n.rotation = Vector3(0, lerp_angle(n.rotation.y, atan2(d.x, d.z), 1.0 - exp(-dt * 12.0)), sin(b.v) * 0.12 if b.kind in ["goose", "duck", "chicken"] else 0.0)


const GOOSE_LOOKS := ["It's looking at me.", "Nice goose. Nice... it's not a nice goose.", "Don't run. They can smell running.", "He's got his neck down. That's the BUSINESS end.", "I'm only passing, sir. It's a public pond.", "Same goose. Same look."]
const GOOSE_LEAVES := ["That's right. Walk away. ...PLEASE walk away.", "He's gone. I'll wait until my knees have heard.", "And STAY by your pond. If that suits you.", "I won that. On points."]
const GOOSE_BITES := ["OW! I don't have ANYTHING! I LIVE WITH MY MOTHER!", "OW! That's my good elbow!", "OW! I only looked at you!", "He got the coat. The coat's seen worse. The coat's been to space.", "Again? What did I do? Was it the hat?"]
const GOOSE_SNACKS := ["It BIT me. And it's got my snack.", "He went straight for the food. He's done this before.", "That's a toll. That's what that is. It's a toll goose."]
const GOOSE_ROBS := ["It's a MUGGING! I'm being mugged by a GOOSE!", "He's taken it. He doesn't even know what it's for.", "Fine! KEEP it! ...I'd like it back, please."]
const GOOSE_PEACE := ["He nodded. I nodded. We've come to an understanding.", "Evening, sir. Just going around. The LONG way.", "He let me by. I think I'm on a list. The good one."]
const TRUCE := 600 # seconds of play that two bites are good for


## The next one of these, so that none comes round again until they've all been heard.
func _in_turn(key: String, lines: Array) -> String:
	var n := int(G.looked.get(key, 0))
	G.looked[key] = n + 1
	return lines[n % lines.size()]


## The goose has decided. True while it is busy with him.
func _goose(b: Dictionary, dt: float, me: Vector3, far: float) -> bool:
	var n: Node3D = b.n
	if g.busy > 0 or g.robot or b.fear > 0.0 or place.inside >= 0:
		return false
	if G.seconds < float(G.looked.get("goose_truce", 0)): # he's been bitten enough for now, and the goose knows it
		b.erase("mad")
		if far < 3.0 and not b.has("nod"):
			b.nod = true
			Sound.play("honk", -12.0, 1.2)
			n.rotation.y = atan2(me.x - n.position.x, me.z - n.position.z)
			g.bark(_in_turn("goose_peace", GOOSE_PEACE))
		return false
	if not b.has("mad"):
		if far < 4.2 and not g.norb.sneaking:
			b.mad = 7.0
			Sound.play("honk", -4.0)
			g.bark(_in_turn("goose", GOOSE_LOOKS))
		return false
	b.mad -= dt
	if b.mad < 0.0 or n.position.distance_to(b.home) > 19.0:
		b.erase("mad")
		b.fear = 15.0
		b.to = b.home
		b.t = 9.0
		if far < 8.0: g.bark(_in_turn("goose_left", GOOSE_LEAVES))
		return true
	if fmod(b.mad, 1.7) < dt: Sound.play("honk", -7.0, randf_range(0.9, 1.15))
	_go(b, me, 3.7, dt)
	if far < 0.75:
		b.erase("mad")
		b.fear = 40.0
		b.to = b.home
		b.t = 9.0
		Sound.play("honk", -2.0, 0.85)
		_pecked()
	return true


func _pecked() -> void:
	var bites := int(G.looked.get("goose_bites", 0)) + 1
	G.looked["goose_bites"] = bites
	if bites % 2 == 0: G.looked["goose_truce"] = int(G.seconds) + TRUCE
	var it := ""
	for k: String in G.finds:
		if int(G.finds[k]) > 0 and Loot.FINDS.has(k) and Loot.FINDS[k][2] != "":
			it = k
	g.norb.pose = "panic"
	Sound.play("bonk", -4.0)
	g.stage.shake = 0.5
	G.nerve = maxf(0.0, G.nerve - 0.15)
	if it != "":
		G.finds[it] = int(G.finds[it]) - 1
		g.bark(_in_turn("goose_snack", GOOSE_SNACKS) if Loot.FINDS[it][2] == "food" else _in_turn("goose_rob", GOOSE_ROBS))
		g.ui.toast("Goose", "It took: %s." % Loot.FINDS[it][0], Color("ff8a7a"))
	else:
		g.bark(_in_turn("goose_bit", GOOSE_BITES))
	await g.wait(1.1)
	if g.norb and g.norb.pose == "panic":
		g.norb.pose = "stand"


# ---------------------------------------------------------------- things that happen

func _bit(n: Node3D, at: Vector3) -> Node3D:
	place.add_child(n)
	n.position = at
	_bits.append(n)
	return n


func _done(id: String) -> void:
	going = false
	if G.looked.has("odd_" + id):
		return
	G.looked["odd_" + id] = 1
	for o: Array in ODD:
		if o[0] == id:
			g.ui.toast("Unexplained %d of %d: %s" % [odd_count(), ODD.size(), o[1]], o[2], Color("c8a8ff"))
	Sound.play("clue", -4.0)


static func odd_count() -> int:
	return ODD.filter(func(o: Array) -> bool: return G.looked.has("odd_" + o[0])).size()


## A free bit of ground near him, about this far off, that he can see.
func _near(far: float) -> Vector3:
	for i in 24:
		var at := g.norb.position + Vector3(far, 0, 0).rotated(Vector3.UP, randf() * TAU)
		if at.x < place.x0 + 2 or at.z < place.z0 + 2 or at.x > place.x0 + place.w - 2 or at.z > place.z0 + place.d - 2:
			continue
		at = place.nearest_free(at)
		if place.clear(g.norb.position, at) and (not place.sky or place.room_of(at) < 0):
			return at
	return place.nearest_free(g.norb.position + Vector3(1, 0, 1))


func happen(id: String) -> void:
	going = true
	var here := place
	var me := g.norb.position
	match id:
		"glitch":
			frozen = 4.0
			for c: Dictionary in crew: c.p.speed = 0.0
			for c: Dictionary in crew: c.p.process_mode = Node.PROCESS_MODE_DISABLED
			Sound.play("static", -14.0)
			await g.wait(1.6)
			g.bark("...Did EVERYBODY just stop?")
			await g.wait(2.6)
			for c: Dictionary in crew:
				if is_instance_valid(c.p): c.p.process_mode = Node.PROCESS_MODE_INHERIT
		"tender":
			var m := Kit.Mesher.new()
			m.bar(Vector3(-0.12, 0.05, 0), Vector3(0.12, 0.06, 0.03), 0.055, Color("e0a040"), 14, 0.1, 8, 0.04)
			var n := _bit(Kit.show(m.done()), _near(1.6) + Vector3(0, 9, 0))
			while is_instance_valid(n) and n.position.y > 0.0:
				n.position.y = maxf(0.0, n.position.y - 9.0 * get_process_delta_time())
				n.rotation.x += get_process_delta_time() * 9.0
				await get_tree().process_frame
			if not is_instance_valid(n): return
			n.rotation.x = 0.0
			Sound.play("thud", -8.0)
			await g.wait(0.7)
			g.bark("A tender. From the sky. ...I ASKED for a sign.")
			G.finds["tender"] = int(G.finds.get("tender", 0)) + 1
			await g.wait(2.2)
			if is_instance_valid(n): n.queue_free()
		"shadow":
			var m := Kit.Mesher.new()
			m.cyl(Vector3.ZERO, 3.4, 3.4, 0.01, Color(0.01, 0.01, 0.03), 0, 0, 28)
			var s := Kit.show(m.done())
			s.material_override = StandardMaterial3D.new()
			s.material_override.albedo_color = Color(0, 0, 0.03, 0.55)
			s.material_override.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			s.material_override.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			s.material_override.render_priority = 110
			var n := _bit(s, me + Vector3(-22, 0.06, -6))
			Sound.play("roll", -10.0, 0.5)
			var t := 0.0
			while is_instance_valid(n) and t < 5.2:
				t += get_process_delta_time()
				var fast := 9.0 if t < 1.9 or t > 3.4 else 0.6 # it slows down, for a look
				n.position.x += fast * get_process_delta_time()
				await get_tree().process_frame
				if t > 2.4 and t < 2.4 + get_process_delta_time() * 1.5: g.bark("That's a cloud. ...Clouds don't brake.")
			if is_instance_valid(n): n.queue_free()
		"lamps":
			for k in "... --- .-. .-. -.--":
				if g.place != here: break
				g.stage._lamps(0.1 if k == " " else 1.6)
				await g.wait(0.36 if k == "-" else 0.14)
				g.stage._lamps(0.1)
				await g.wait(0.12)
			g.stage.relight()
			g.bark("That's Morse. It says... \"sorry\". Sorry for what?")
			await g.wait(2.0)
		"grid":
			var at := _near(4.0)
			var l: Array = []
			for i in 16:
				var b := _beast("bird", at + Vector3((i % 4) * 0.55, 0, (i / 4) * 0.55))
				b.n.rotation.y = 0.0
				b.grid = true
				b.t = 99.0
				l.append(b)
				beasts.append(b)
			await g.wait(1.8)
			g.bark("They're in a grid. Nobody's in a grid by accident.")
			await g.wait(3.4)
			for b: Dictionary in l:
				b.erase("grid")
				if is_instance_valid(b.n): b.merge({"go": Vector3(1, 0, -0.6).normalized(), "up": 0.0}, true)
			Sound.play("flutter", -4.0)
			await g.wait(2.0)
			for b: Dictionary in l:
				if is_instance_valid(b.n): b.n.queue_free()
				beasts.erase(b)
		"cow", "ducks", "me":
			var a := place.nearest_free(me + Vector3(-9, 0, 3.2) if me.x > 12 else me + Vector3(9, 0, 3.2))
			var z := place.nearest_free(Vector3(me.x * 2 - a.x, 0, a.z))
			var way := place.path(a, z)
			var l: Array = []
			if id == "me":
				var p := Person.make("him", Game.norb_look())
				l.append(_bit(p, a))
			else:
				for i in (1 if id == "cow" else 9):
					var n: Node3D = Kit.prop("cow", {}) if id == "cow" else _beast("duck", a).n
					if n.get_parent(): n.get_parent().remove_child(n)
					l.append(_bit(n, a))
			var said := false
			var gone := 0.0
			var t := 0.0
			while not way.is_empty() and t < 22.0 and g.place == here:
				var dt := get_process_delta_time()
				t += dt
				gone += dt * (1.9 if id != "ducks" else 1.3)
				for i in l.size(): # each a little further back along the same line
					if not is_instance_valid(l[i]): return
					var k := clampf((gone - i * 0.55) / 0.5, 0.0, way.size() - 1.001)
					var q := way[int(k)].lerp(way[mini(int(k) + 1, way.size() - 1)], fmod(k, 1.0))
					var d: Vector3 = q - l[i].position
					if Vector2(d.x, d.z).length() > 0.002: l[i].rotation.y = lerp_angle(l[i].rotation.y, atan2(d.x, d.z), 1.0 - exp(-dt * 8.0))
					l[i].position = q + Vector3(0, absf(sin(gone * 7.0 + i * PI)) * (0.03 if id != "me" else 0.0), 0)
					l[i].visible = gone - i * 0.55 > 0.0
					if l[i] is Person: l[i].speed = 1.9
				if not said and gone > way.size() * 0.25:
					said = true
					if id == "me":
						l[0].speed = 0.0
						l[0].face_to(g.norb.position)
						l[0].pose = "hold"
						await g.wait(1.6)
						if is_instance_valid(l[0]): l[0].pose = "stand"
						g.bark("That's me. ...I've got to stand up straighter.")
					elif id == "cow":
						Sound.play("moo", -8.0)
						g.bark("A cow. Walking like she's got an appointment.")
					else:
						g.bark("Nine ducks. In step. That last one's got a lanyard.")
				if gone > (way.size() - 1) * 0.5 + (l.size() - 1) * 0.55: break
				await get_tree().process_frame
			for n: Variant in l:
				if is_instance_valid(n): n.queue_free()
		"beige" when Traffic.on(place): await Traffic.beige(g)
		"beige":
			var r: Array = ROADS[place.key][0]
			for q: Array in ROADS[place.key]:
				if absf(q[0] - me.z) < absf(r[0] - me.z): r = q
			for c: Dictionary in cars:
				if c.r == r:
					if c.n: c.n.queue_free()
					c.n = Kit.prop("car", {"c": "b8a684"})
					place.add_child(c.n)
					c.n.position = Vector3(clampf(me.x - 11.0 * r[1], place.x0 + 3, r[2] - 3), 0, r[0])
					c.n.rotation.y = PI / 2 * r[1]
					c.v = 2.0
					c.top = 2.0
					await g.wait(4.0)
					if c.n and is_instance_valid(c.n):
						g.bark("NOTHING TO SEE.", c.n)
						await g.wait(2.4)
						c.top = 7.0
						g.bark("It's got a very nice voice. I've told it my birthday.")
		"gnome":
			var n := _bit(Kit.prop("gnome", {}), _near(2.4))
			n.rotation.y = atan2(me.x - n.position.x, me.z - n.position.z)
			await g.wait(1.2)
			g.bark("Was that gnome there?")
			var t := 0.0
			while is_instance_valid(n) and t < 14.0 and g.place == here:
				t += get_process_delta_time()
				var d := (n.position - g.norb.position).normalized()
				if t > 2.5 and (g.norb.facing().dot(d) < -0.1 or n.position.distance_to(g.norb.position) > 7.0): break
				await get_tree().process_frame
			if is_instance_valid(n): n.queue_free()
			Sound.play("pick", -10.0)
			await g.wait(1.4)
			g.bark("...It's gone. It was there, and now it's gone.")
		"wave":
			frozen = 3.6
			for c: Dictionary in crew:
				c.p.speed = 0.0
				c.p.face_to(me)
				c.p.pose = "cheer"
			await g.wait(1.0)
			g.bark("They're waving. ALL of them. What do they know?")
			await g.wait(2.6)
			for c: Dictionary in crew:
				if is_instance_valid(c.p): c.p.pose = c.w.get("pose", "stand")
		"hum":
			for i in 5:
				Sound.play("hum", -9.0)
				await g.wait(0.75)
				if i == 2: g.bark("The Hum. It's back.")
			await g.wait(1.0)
		"confetti":
			var l: Array = []
			for i in 46:
				var m := Kit.Mesher.new()
				m.box(Vector3.ZERO, Vector3(0.09, 0.01, 0.06), Color.from_hsv(randf(), 0.6, 0.95), 0, 0.2)
				l.append(_bit(Kit.show(m.done()), me + Vector3(randf_range(-3, 3), randf_range(4, 7), randf_range(-3, 3))))
			var t := 0.0
			while t < 6.0 and g.place == here:
				var dt := get_process_delta_time()
				if t < 2.6 and t + dt >= 2.6: g.bark("Confetti. Who's CELEBRATING? ...This one says \"SOON\".")
				t += dt
				for i in l.size():
					if not is_instance_valid(l[i]): continue # he's been away, and it was swept up
					var n: Node3D = l[i]
					if n.position.y > 0.03:
						n.position += Vector3(sin(t * 2.0 + i), -1.6, cos(t * 1.7 + i)) * dt
						n.rotation += Vector3(3, 2, 4) * dt
				await get_tree().process_frame
			for n: Variant in l:
				if is_instance_valid(n): n.queue_free()
	if g.place == here:
		_done(id)
	going = false

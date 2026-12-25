class_name OpenLine
## Words for the parts of the game that fill up by themselves: the call-in station on the radio dial, the notes Mom leaves at the foot of the stairs,
## and the forum on an ordinary day. Many of them began as Dot's.

## WPUD's Open Line, one call after another. The dial (onair.gd) remembers where he'd got to.
const CALLS := [
	["Lonesome Lou, radio", "This is Open Line, on WPUD. You're on the air. I'm sorry about that."],
	["Gus, radio", "That thing over my field's back. Could you play somethin' slow?"], ["Lonesome Lou, radio", "You scared, Gus?"], ["Gus, radio", "No. It's tryin' to land. You're givin' it a hell of a beat."],
	["Wanda, radio", "Who's got the blue sedan, with the lights on?"], ["Lonesome Lou, radio", "Wanda, you're live across the county."], ["Wanda, radio", "Good. Now who's got the blue sedan with the lights on?"],
	["Norb, radio", "I'm calling anonymously, from a secure location."], ["Lonesome Lou, radio", "Your mother wants to use the phone."], ["Norb, radio", "She can wait. ...No, she can't. Bye."],
	["Dot, radio", "I'd like to sell a ladder. Twelve foot."], ["Lonesome Lou, radio", "What condition's it in?"], ["Dot, radio", "I'm calling you from a tree."],
	["Brad, radio", "I can prove ANYBODY can fake a sighting. Look west."], ["Lonesome Lou, radio", "I see two of them."], ["Brad, radio", "...Two?"],
	["Sheriff Buckley, radio", "Please quit calling in the suspicious van on Maple."], ["Lonesome Lou, radio", "Undercover?"], ["Sheriff Buckley, radio", "It's my van. I'm trying to sell it. Mention that the seats fold down."],
	["Ms. Quill, radio", "Somebody's left a love letter in the copier."], ["Lonesome Lou, radio", "Well, go on. Read it."], ["Ms. Quill, radio", "I can't. They copied the wrong side. It's two hands. They look nervous."],
	["Dale", "You know that low moan, every night, at ten?"], ["Lonesome Lou, radio", "We've all heard it."], ["Dale", "That's me, getting out of the recliner. I wanted to say sorry to the valley."],
	["Mom, radio", "I'd like to dedicate the next one to my son."], ["Lonesome Lou, radio", "What's the occasion?"], ["Mom, radio", "He's doing the dishes. Keep it long."],
	["Norb, radio", "A white beam came under my door. It moved across the floor. It stopped on a single sock."], ["Lonesome Lou, radio", "And then what?"], ["Norb, radio", "Then Mother said \"that one too\", and turned the hall light off."],
	["Wanda, radio", "Anybody know a six letter word for a man who won't leave?"], ["Lonesome Lou, radio", "Linger?"], ["Wanda, radio", "No, I've got it. It's Norbert. I'm just short a box."],
	["Earl, radio", "There's a voice in my fillings. It keeps telling me to turn left."], ["Lonesome Lou, radio", "Are you driving, Earl?"], ["Earl, radio", "I'm flossing. He sounds terrified."],
	["Dot, radio", "Cancel my ladder."], ["Lonesome Lou, radio", "You got down?"], ["Dot, radio", "No. I got a better offer on the tree."],
	["Brad, radio", "Big news, Debunkers. I've got my first sponsor."], ["Lonesome Lou, radio", "Well, congratulations."], ["Brad, radio", "Can you say that again? I forgot to turn the camera on."],
	["Mrs. Hendershot, radio", "There's a man in my hedge, with binoculars."], ["Lonesome Lou, radio", "Call the Sheriff, Ida."], ["Mrs. Hendershot, radio", "I did. He'd like his binoculars back."],
	["Norb, radio", "Play your station tape backwards. There's a man on it, asking for help."], ["Lonesome Lou, radio", "That's our intern."], ["Norb, radio", "Then HELP him!"],
	["Gus, radio", "What's the goin' rate for a crop circle?"], ["Lonesome Lou, radio", "Have you got one?"], ["Gus, radio", "Got an estimate. Seems high, for just layin' down corn."],
	["Sheriff Buckley, radio", "A reminder, folks. You can't reserve a parking spot with a traffic cone."], ["Lonesome Lou, radio", "Not even an official one?"], ["Sheriff Buckley, radio", "ESPECIALLY an official one. We're down to a hat and a carrot."],
	["Norb, radio", "I've invented a sauce you can eat in total darkness."], ["Lonesome Lou, radio", "Can't you do that with any sauce?"], ["Norb, radio", "...Please don't run this call."],
	["Kiran, radio", "Hey. There's a line of people outside my store. For the midnight release."], ["Lonesome Lou, radio", "Which game?"], ["Kiran, radio", "No, I locked myself in. They're waiting for ME."],
	["Dot, radio", "Can you say \"you're almost there\"? Real soft?"], ["Lonesome Lou, radio", "...You're almost there."], ["Dot, radio", "Thanks. That got the bolt loose."],
	["Gus, radio", "Somebody's left a big silver disk in the north pasture."], ["Lonesome Lou, radio", "Any markings on it?"], ["Gus, radio", "Says \"SIDE B\". I could use a hand turnin' it over."],
	["Mrs. Hendershot, radio", "That wasn't thunder. That was me. I dropped my button tin."], ["Lonesome Lou, radio", "It went on for twenty minutes, Ida."], ["Mrs. Hendershot, radio", "I have a lot of stairs."],
	["Norb, radio", "I can hear my own voice, seven seconds in the past."], ["Lonesome Lou, radio", "Turn your radio down, son."], ["Norb, radio", "I knew you'd say that. Hang on. ...There it is."],
	["Wanda, radio", "I'd like to thank the gentleman who tipped me a gold coin."], ["Lonesome Lou, radio", "Real gold?"], ["Wanda, radio", "Real chocolate. I needed that more."],
	["Mom, radio", "Can I get a recording of yesterday's show?"], ["Lonesome Lou, radio", "Which part, Barb?"], ["Mom, radio", "My boy called in. He laughed. Right at the end. He hasn't done that one since he was seven."],
	["Lonesome Lou, radio", "That's all the time we've got. It isn't. But that's all I can take."],
]

## What Mom's left on the bottom step. One each time he comes down, till they run out.
const MOM := [
	"Norbert, I washed the trench coat. The little man in the pocket was a cough drop. He went very peacefully.",
	"Your lunch is in the fridge, behind the salad. That's the green bowl. The one you call \"the decoy\".",
	"Please take your string off the furnace man. He says he'll come back Thursday. I believe him.",
	"I moved the good scissors. You can find them the same way you used to find your Christmas presents.",
	"If you hear footsteps upstairs tonight, it's me. If you don't, it's also me. New slippers.",
	"There were six tenders in the oven. There's five. I checked one, so you wouldn't burn your mouth.",
	"Honey, I know what a perimeter is. Yours needs mowing.",
	"Your friend called. I forgot his name, but I wrote down all the underscores.",
	"You left the kitchen light on for three nights. Whatever's coming can see the house number just fine.",
	"Please stop putting a glass to the ceiling. If you want to know how bowling went, ask. I got a 212. Ask anyway.",
	"Your hat's drying on the salad spinner. Do NOT get ideas. I barely caught it the first time.",
	"I signed for the package marked \"EYES ONLY\". I told the driver it was socks. He said it usually is.",
	"I've had a headache since four. Could you investigate quietly, till supper? You can yell your findings at six.",
	"If you take my good pan out again, bring it home facing up. We lost a whole lasagna learning that.",
	"I found your other sandal. Tell the Sheriff thank you, and that you were wrong. In that order, or he'll hang up.",
	"I don't mind you keeping a file on me. My birthday's the sixteenth. That's twice you've missed it, with a file.",
	"The nice lady at the library asked how you were. I said fine. I didn't know how much was classified.",
	"I've left the hall light on. You can be thirty four, and still like knowing somebody did that.",
]

## An ordinary day on the forum. A few at a time: which ones moves on with the story, and then with the cases he's closed.
const POSTS := [
	["Enhanced the photo", "TruthHound_88, 1 reply", "The blur's got a smaller blur inside it.\n\nIt looks like it's holding its hand.\n\n> MOM_55: THATS SWEET"],
	["How do I leave a group", "GusT, 0 replies", "I mean physically. There's six guys at my gate with matching shirts. I just wanted to talk about tractors."],
	["FOUND: black hat", "WandaAtTheComet, 5 replies", "Booth four. Describe the lining.\n\n> TruthHound_88: burgundy\n\n> WandaAtTheComet: What's on it\n\n> TruthHound_88: please check your private messages"],
	["Etiquette", "BelieverInSurface, 1 reply", "WHEN A HUMAN SAYS \"PULL UP A CHAIR\", HOW FAR UP DO THEY USUALLY LIKE IT?\n\n> GusT: Depends on the chair"],
	["I owe this board an apology", "GasMan_Dale, 0 replies", "Went back with proper equipment. It wasn't swamp gas.\n\nIt was regular gas. I regret the trip."],
	["My dog can tell the time", "MapleWitness, 2 replies", "Every day at five he stands at the door. Today I came home at four, and caught him moving the little hand.\n\n> SourceGuy: Source?\n\n> MapleWitness: he won't talk"],
	["Free dirt", "GusT, 1 reply", "Bring a bucket. Please quit asking how deep it goes. It's dirt all the way to somebody else's dirt.\n\n> TruthHound_88: WHOSE?"],
	["Research help", "MsQuill, 0 replies", "The library has acquired a SECOND book on unexplained phenomena. You can stop taking turns to read over that poor man's shoulder."],
	["FIELD REPORT", "TruthHound_88, 1 reply", "Made it to the end of the block. Completely undetected.\n\n> Ida_On_Maple: You left your drink on my wall again."],
	["Why is it always 3 AM", "ThirdShift, 1 reply", "Every blurry photo. Every haunting. Does nothing ever happen at lunch?\n\n> WandaAtTheComet: Come and stand by my fryer at 12:15."],
	["Chicken fingers", "BelieverInSurface, 412 replies", "HOW MANY OF THESE MUST I COLLECT BEFORE I HAVE A CHICKEN?\n\nI HAVE BEEN AT THIS SINCE SPRING."],
	["Brim angle poll", "TruthHound_88, 21 votes", "A. Inviting ........ 19 votes\nB. Dangerous ....... 1 vote\nC. A secret third way  1 vote\n\n> MOM_55: I VOTED FOR A"],
	["No more returns", "KiranAtWork, 1 reply", "If the disposable camera comes back full of pictures of my counter getting further away, I KNOW you used it.\n\n> TruthHound_88: That was a test roll."],
	["Anyone else hearing tapping", "TinRoofTed, 1 reply", "Three short. Three long. Three short. It's been going since Sunday.\n\n> DotFixes: Let me out of the attic, Ted."],
	["We are being MONITORED", "TruthHound_88, 1 reply", "Somebody's printed out every post I've made since Tuesday.\n\n> MsQuill: You clicked \"Print Entire Thread\". It's $48."],
	["That hum near the garage", "DotFixes, 0 replies", "I had to hum it all day, so I'd remember it for the mechanic. I'm the mechanic. Anyway, I forgot."],
	["Unedited footage", "Brad_Debunks, 1 reply", "One continuous shot of an empty field. Ninety minutes. NOTHING HAPPENS. You're welcome.\n\n> GusT: At 48:12 you can see me decide against a second fence."],
	["LOST: invisible fence", "MapleWitness, 0 replies", "Never mind. I found out where it was by watching a very good dog make a very hard decision."],
	["Password reminder", "TruthHound_88, moderator", "Please stop guessing my mother's maiden name. Some of you are getting closer than I am."],
	["Special today", "WandaAtTheComet, 2 replies", "Two tenders and a biscuit.\n\n> TruthHound_88: This board is for Unexplained Events.\n\n> WandaAtTheComet: Two dollars.\n\n> TruthHound_88: Pinned."],
	["Local history project", "MsQuill, 1 reply", "Seeking older residents who remember when Spoon Lane was paved.\n\n> Ida_On_Maple: I'll let you know if it happens."],
	["Blending in", "BelieverInSurface, 0 replies", "I HAVE BOUGHT A SHIRT THAT SAYS \"STAFF\". I CAN GO ANYWHERE.\n\nUNFORTUNATELY, I HAVE TO HELP WHEN I GET THERE."],
	["My trail camera's caught a thief", "TruthHound_88, 1 reply", "He's carrying my other trail camera. In the second picture, he's a lot closer.\n\n> Brad_Debunks: bro that's a mirror"],
	["Eclipse glasses", "GusT, 0 replies", "Do I need a pair for each cow, or can they take turns? No hurry.\n\n(edit) Some hurry."],
	["Keeping felt dry", "BrimDoctor, 1 reply", "Walk between the drops.\n\n> TruthHound_88: He charged me TWELVE DOLLARS for the rest of this. The rest is a diagram of a porch."],
	["Site offline tonight", "TruthHound_88, 2 replies", "We're moving to a better server.\n\n> KiranAtWork: He's moving the tower off the heat vent.\n\n> TruthHound_88: It's better by every measure."],
	["To whoever shoveled my steps", "Ida_On_Maple, 0 replies", "You missed one.\n\n(edit) I've just seen the little path you made for my cat. You're all right."],
]


static func posts() -> Array:
	var from := G.chapter * 3 + (Cases.closed() / 4 * 3 if G.chapter >= 7 else 0)
	var out := []
	for i in 3:
		var q: Array = POSTS[(from + i) % POSTS.size()]
		out.append({"title": q[0], "from": q[1], "text": q[2]})
	return out

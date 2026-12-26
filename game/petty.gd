class_name Petty
## The Petty Drawer: the Sheriff's pile of crimes nobody wants. A new one every time: who did it, what they were wearing, what they'd been eating,
## who they say they were with, and who's lying are all dealt out afresh, and it can always be worked out.
##
## How: two clues are left behind, and everybody in town is noted down as he talks to them. The clues leave one, two or three people.
## Everybody honest has somebody who says the same as they do. Whoever did it hasn't. Later on somebody else hasn't either, for reasons of their own,
## but then the clues don't fit them. And now and then nobody fits at all, because it wasn't a person.
##
## The one he's on is kept in G.petty (state.gd): {now: the crime, solved, gone, streak, best, seen}.

## What gives them away: [what he writes about somebody, what he finds, how it looks in the notebook]
const SIGNS := {
	"feet": [["Mud on the boots.", "A boot print. Muddy. Whoever it was, they walked like they had somewhere to be.", "muddy boots"],
		["Slippers. In the daytime.", "That's a slipper. It's shuffled. Nobody shuffles when they're innocent.", "slippers"],
		["Clogs. Actual clogs.", "A clog. You can tell by the confidence.", "clogs"],
		["New sneakers. They squeak.", "There's a squeak mark. That's rubber. That's a new sneaker.", "new sneakers"]],
	"food": [["Smells like pickles.", "A drop of brine. I'd know it in the dark. That's pickle.", "pickles"],
		["There's popcorn in the collar.", "Popcorn. One piece. Buttered. Still warm.", "popcorn"],
		["Minty. SUSPICIOUSLY minty.", "A mint wrapper. Somebody had something to hide. On their breath.", "mints"],
		["Chewing. That's jerky.", "Jerky. One end's been chewed. It's hickory. I've got a chart.", "jerky"]],
	"fluff": [["Red wool, on the sleeve.", "A thread. Red wool. It's caught on the corner.", "red wool"],
		["Yellow felt. On BOTH elbows.", "A bit of yellow felt. Nobody needs yellow felt. Not at night.", "yellow felt"],
		["Glitter. They think I can't see it.", "Glitter. You never get it all off. NOBODY has. Ever.", "glitter"],
		["Cat hair. And no cat.", "Cat hair. It's not the Commander's. I'd know his anywhere.", "cat hair"]],
}
const CALLED := {"feet": "ON THEIR FEET", "food": "BEEN EATING", "fluff": "ON THE SLEEVE"}

## [id, the name of the case, what the Sheriff says, [where it happened, what he sees], [where the trail goes, what he sees], what it was for, in anybody's words]
const CRIMES := [
	["gnome", "The Gnome That Went Swimming", "Somebody put one of Ida's gnomes in the duck pond. In a little life jacket.",
		["idapic", "There's a portrait of him, on the wall. And a gap on the lawn. And a very small towel, folded."], ["duckpond", "He's in the middle. He's on an inflatable ring. He's the best duck that pond's ever had."],
		"He'd been looking at that pond for forty years. Somebody had to take him."],
	["flamingo", "Lamp, Interrupted", "Steve's reported a lamp. Not missing. EXTRA. He's got one more than he had.",
		["stevelamps", "Eleven, twelve, thirteen. Thirteen lamps. One of them's got a bow on it."], ["stevebox", "There's a receipt in the mailbox. \"ONE LAMP. NO REASON.\""],
		"He's always so pleased with them. I wanted to see what one more would do."],
	["copies", "Four Hundred Elbows", "The library copier's out of paper. There's four hundred copies of an elbow.",
		["copier", "It's a good elbow. It's a STRONG elbow. It gets more confident as it goes along."], ["microfilm", "One's been filed, in the microfilm. Under \"HISTORY, LOCAL\"."],
		"I only wanted one. For a friend. I couldn't find the button that makes it stop."],
	["hat", "The Statue's Been Knitted For", "Somebody's put a scarf on Ezekiel Pudding. It's fourteen feet long. The scarf.",
		["statue", "It's been wrapped around him four times. It's been tucked in. That's not vandalism, that's parenting."], ["pigeon", "The pigeon's got one too. It's to scale."],
		"He's out there in all kinds of weather. He's got nobody. He's bronze."],
	["milk", "Who Moved The Dumpster?", "The diner's dumpster's gone six feet to the left. It weighs a ton. Nobody heard a thing.",
		["dinerbin", "Six feet, exactly. There's a chalk line. There's a chalk line, and a little \"X\", and \"BETTER VIEW\"."], ["alleycat", "The alley cat saw it all. He went over, and he sat where the dumpster was. He's come back pleased."],
		"The cat likes the sun there. It was in his way. That's all it was. It took me till four."],
	["swings", "The Swing's Been Oiled", "The swing at the pond doesn't squeak anymore. We've had complaints. People liked the squeak.",
		["swing", "It's silent. It's so smooth. I went back and forth nine times, to be sure. That's evidence."], ["busstop", "There's an oil can under the bench at the bus stop. It's got a label. \"SWING. DOOR. KNEE.\""],
		"I live by that squeak. I lie there every night, and I think: is it the swing, or is it ME?"],
	["news", "All The Crosswords Are Done", "Every paper in the box. Somebody's done the crossword. In every one. In pen.",
		["newsbox", "Forty papers. Forty crosswords. And they've got seven across wrong in all of them."], ["trophies", "There's one more, folded up on the trophy case. This one's got it right. There's a little star next to it."],
		"I got one wrong. I couldn't leave it like that, for everybody to see. So I did them again. And then I got it wrong again."],
	["tower", "Something's Been In The Water Tower", "The tap water tastes like lemon. It's lovely. We've got to put a stop to it.",
		["watertower", "There's a ladder. There are lemon seeds. There's a sign: \"STIR.\""], ["pump4", "There's a crate behind pump four. \"LEMONS, 200\". It's empty. It's been empty since Tuesday."],
		"Everybody looked tired. I thought: lemons."],
	["cruiser", "They Washed My Car, Son", "It was dirty when I went to bed. Now it's clean. And there's an air freshener. It's a little pine.",
		["copcar", "They've done the wheels. They've done inside the HUBCAPS. There's a note: \"YOU DESERVE NICE THINGS.\""], ["fizz", "There's a bucket behind the Fizz machine. It's all suds. There's a sponge in it, shaped like a heart."],
		"I walked past it for a year. A person can only walk past a thing for so long."],
	["balls", "Somebody Named The Bowling Balls", "Every ball at the lanes has got a name on it. Engraved. The eight pounder's called Susan.",
		["balls", "\"SUSAN.\" \"BIG SUSAN.\" \"NOT SUSAN.\" This one's just called \"WHY\"."], ["lanepad", "There's an engraving pen by lane thirteen. It's still warm. It's got \"SUSAN\" on it."],
		"You wouldn't throw something you hadn't been introduced to. Would you?"],
	["tractor", "The Mayor's Mustache", "Somebody's been at the mayor's face with a marker. He looks distinguished. It's a disgrace.",
		["mayor", "I can see where it was. It's been wiped off since. It was a very GOOD mustache. It had ends."], ["parts", "There's a gap in the parts, at Circuit Barn. \"MARKERS, PERMANENT, BLACK.\" One gone. A dollar left in its place."],
		"He's got a very bare face. He looked cold. I gave him something for his lip."],
	["bus", "The Bus Was On Time", "The Number 9 was on time on Monday. It's never been on time. Somebody's done something to the clock.",
		["busstop", "Somebody changed the schedule. Crossed out \"9:00\" and wrote \"WHENEVER HE GETS HERE\". Now he's ALWAYS on time."], ["gassign", "They did the gas station sign too. \"GAS: SOME.\""],
		"I was tired of him being late. He tries so hard. So I fixed it so he wasn't."],
	["fridge", "Somebody Cleaned Up The Walk-In", "Wanda says somebody broke into the diner, cleaned the refrigerator, and left. She's furious. She can't find the slaw.",
		["dinerfridge", "It's alphabetical. APPLES. BACON. CHEESE. There's a section for \"DON'T KNOW\"."], ["jukebox", "They did the jukebox too. It's by MOOD now. There's nine songs under \"SOUP\"."],
		"I came in for a pickle. I saw the state of the shelves. I don't remember much after that."],
	["mower", "One Stripe", "Somebody mowed one stripe through every lawn on the street. Just the one. It's very straight.",
		["mower", "This is it. This is the weapon. It's got everybody's grass in it. It's been in every yard."], ["gnome0", "And it stops here. Right at the gnomes. It goes around them. In a little loop."],
		"I wanted to see if I could go the whole way in one line. I could. I turned around at the end, and I looked at it, and I had nobody to tell."],
	["cans", "The Trash Got A Compliment", "Folks are finding notes in their trash. \"NICE BOXES.\" \"GOOD CHOICE OF SOUP.\" It's unsettling.",
		["normbin", "I've got one. \"THAT'S A LOT OF TENDERS. YOU KEEP GOING.\" ...I'm going to frame it."], ["cooler", "There's a pad behind the cooler at the gas station. Same paper. The top one says \"BE NICE TO WANDA'S COFFEE GROUNDS\"."],
		"Nobody ever says anything nice to anybody's trash. You do your best with it, all week, and then it's just gone."],
	["shed", "The Shed's Got A Doorbell", "Your shed, son. Somebody's put a doorbell on it. It's wired up right and everything.",
		["shed", "I called it. It went \"ding dong\". It's a shed. ...I waited. I don't know what for."], ["dish", "They ran the wire off my satellite dish. It's very neat. It's neater than mine."],
		"You can't just walk in on a shed. It might be busy."],
	["tapes", "All The Blank Tapes Are Full", "Kiran sells blank tapes. They're not blank. Somebody's recorded on every one of them. It's humming.",
		["tapes", "I've got one here. It's humming. It's a tune. It's nearly a tune. It stops, and it says \"no\", and it starts again."], ["arcade", "There's a tape recorder on top of Space Raccoon. It's still running. It's got ME on it now."],
		"I've had it in my head since 1994. I thought if I got it OUT, one of those tapes could have it instead."],
	["logs", "Somebody Corrected The Logbook", "Ida's logbook. Somebody's been through it, with a red pen. \"SEE ME.\" \"GOOD.\" \"SPELLING.\"",
		["idalog", "\"2:14 AM. Light over the Plunkett house.\" And next to that, in red: \"LOVELY. BUT HOW DID IT MAKE YOU FEEL?\""], ["idaboard", "They've graded the board too. It's a B plus. She's livid. She thinks it's an A."],
		"It's the best thing anybody's written in this town. It only needed a little encouragement."],
	["wanted", "He's Got Three Naps Now", "My wanted poster. \"A NAP.\" Well, somebody's gone and brought me some. There was a pillow at the door, and a warm brick.",
		["wanted", "\"REWARD CLAIMED.\" And a phone number. It goes through to a recording of the ocean."], ["copcoffee", "They've swapped the coffee for warm milk. It's got a saucer on it. To keep it warm."],
		"He asked for ONE thing. It's been up on that wall for six years."],
	["stevepic", "The Picture's Been Straightened", "Steve's got a picture on his wall. It was crooked. Now it isn't. He says he feels \"observed\".",
		["stevepic", "It's dead level. There's a pencil mark. There's a tiny level taped behind it, with \"JUST CHECKING\"."], ["stevecouch", "They did the couch too. It was facing the wall. He LIKED it facing the wall."],
		"I saw it through the window. In April. I've been thinking about it ever since."],
	["town", "Somebody Moved The Town Line", "The sign on the edge of town. It's four inches further out. That's four inches of road we've got to plow.",
		["leaving", "Four inches. There's a flag in it. A very small flag. We've ANNEXED something."], ["pump", "They bought gas. Four inches' worth. The pump's stopped on eleven cents."],
		"I just thought we could use a little more room."],
	["tupper", "A Very Good Casserole", "Barb's had a casserole back. She lent it out in 1997. It's still hot. That's not a crime, son, but I'd like it LOOKED at.",
		["tupper", "It's hers. It's got her name on the bottom. It's got a note: \"SORRY. IT WAS VERY FILLING.\""], ["momcar", "They left it on the hood of her car, first. There's a ring. It's melted a perfect circle."],
		"I've been meaning to give that back. Every year it got harder. You wouldn't understand. ...You would?"],
]

## Everybody who could have: [what they say, with {at} and {who}; what they say if they were by themselves; what they say when he gets it right; when he gets it wrong]
const WHO := {
	"Mom": ["Last night, sweetie? I was at {at}. With {who}. We stayed out till ten.", "Last night? Just me and my stories, hon. Nobody else. ...Why do you ask?",
		"Oh, Norbert. I was hoping it'd be you that found out. You've got such a good brain.", "ME, Norbert? I'm your mother. ...I'm not mad. I'm just going to be quiet for a bit."],
	"Mrs. Hendershot": ["I was at {at}, with {who}. I've got it written down. I've got it written down twice.", "I was at home, watching out the window. Who was with me? The WINDOW, Norbert.",
		"Well. I shall have to report myself. I'll need a fresh page.", "I report things, Norbert. I don't DO them. I shall be reporting this."],
	"Ms. Quill": ["I was at {at}, Mr. Plunkett, with {who}. We didn't speak. It was perfect.", "I was alone, with a book. I'd rather not say which. It has a man on the cover.",
		"I see. Yes. I believe the penalty is ten cents a day.", "I'm a librarian, Mr. Plunkett. If I'd done it, you'd never have found the right section."],
	"Kiran": ["Oh, man, last night? I was at {at}. With {who}. It got pretty wild. We had two sodas.", "Last night? Nothing. Nobody. I mean, there was nobody there. I was there. I wasn't doing anything.",
		"Okay. OKAY. It was me. Oh, that feels so good, man. I've been sweating since Tuesday.", "Whoa. Not cool, man. I give you a discount."],
	"Wanda": ["I was at {at}, hon, with {who}. First night off since the flood.", "Closing up, sugar. All by myself. Just me and the mop, and the mop doesn't talk.",
		"You got me, sugar. You want it with fries?", "You're lucky you're a regular, hon. That's going on your bill."],
	"Dot": ["{at}. With {who}. I didn't enjoy it.", "Nowhere. With nobody. It was the best night I've had in years.",
		"Yep. ...That it? I've got a line.", "Nope. Buy something or leave."],
	"Regular Steve": ["I WAS AT {at}. {who} WAS ALSO THERE. WE WERE BOTH AT THE SAME PLACE, LIKE FRIENDS.", "I WAS ALONE, IN MY HOUSE, STANDING UP. IT IS HOW I RELAX.",
		"IT WAS I. I HAVE NEVER BEEN CAUGHT BEFORE. IS THIS WHAT IT IS LIKE? IT IS WARM.", "I DID NOT DO IT. I AM NOT ANGRY. THIS IS MY FACE FOR WHEN I AM FINE."],
	"Brad": ["I was at {at}, with {who}. I've got forty minutes of footage. It's mostly my chin.", "I was home. Editing. Alone. There's no footage of that, which IS weird, now that you say it.",
		"FINE. It was me. Don't put it online. I'll put it online. ...In a good light.", "Where's your evidence, Norb? Huh? DEBUNKED. ...That actually kind of hurt."],
	"Gus": ["Was at {at}. {who} was there. Had a pretzel.", "Out in the field. By myself. Forty seven cows'll tell you. ...Forty six.",
		"Ayup. That was me.", "Nope. ...Had me wondering, though."],
}
## And other ways of saying the same four things, so the next case doesn't sound like the last one.
const MORE := {
	"Mom": [["I was at {at}, hon. With {who}. We only meant to stay a minute.", "Out, sweetie! At {at}. With {who}. I wore the good earrings."],
		["I was right here, hon. I took a bath, and I thought things over. Nobody saw either one.", "I had an early night, sweetie. You'll have to take my word for it."],
		["Well, you got there, hon. I left you a casserole for when you did.", "I nearly told you at breakfast. You were enjoying your eggs."],
		["It wasn't me, sweetie. Did you try asking nicely? ...You did? Well. Ask somebody else nicely.", "Me? No, hon. I'd have used the good tape."]],
	"Mrs. Hendershot": [["{at}. With {who}. We arrived at ten past. I left first. I like to see who stays.", "I was at {at}, dear, with {who}. I've got a receipt, and I've got a sketch."],
		["I was at my post, dear. Alone. That's how a post works.", "At home. I saw everybody. Nobody saw me. I can see how that sounds."],
		["I left you three clues, dear. I thought two was a bit mean.", "I've had that in the logbook since Tuesday. I was waiting for you to ask."],
		["You'll want to turn back a page, Norbert. And say sorry, while you're there.", "I was watching YOU, dear. That's my alibi."]],
	"Ms. Quill": [["{at}, with {who}. I can give you the hours, Mr. Plunkett, and the exact shelf.", "I was at {at} with {who}. There was some light conversation. I put a stop to it."],
		["I was at home, re-reading the ending. One doesn't bring company to an ending.", "By myself, Mr. Plunkett. It was wonderfully quiet. That's all I can prove."],
		["Correct. You may keep your library card for another month.", "You worked that out from the evidence? In order? ...I've underestimated you."],
		["I'm afraid you've misfiled me, Mr. Plunkett.", "No. But I did enjoy being suspected. It's been a slow week."]],
	"Kiran": [["I was at {at}, man. With {who}. We, like, lost track of time? It was eight thirty.", "{at}, dude. With {who}. It was meant to be a quick thing."],
		["I was home, man. I fell asleep on a keyboard. I've still got the space bar on my face.", "Just me, dude. I was untangling something. I don't want to talk about what."],
		["How did you know? Was it my face? It's always my face.", "Yeah. That was me. I was going to put it back, and then it got, like, famous."],
		["No, man. I can't even take a free pen.", "It wasn't me, dude. But now I feel like it was. Is that a thing?"]],
	"Wanda": [["{at}, sugar. With {who}. I even sat down.", "I was at {at} with {who}, hon. I got as far as taking my apron off."],
		["I was soaking my feet, sugar. That's not a thing you invite people to.", "Counting the tips, hon. On my own. It didn't take long."],
		["Well, look at you. Sit down. Pie's on the house. So's the confession.", "Took you long enough, sugar. I'd nearly started dropping hints in the gravy."],
		["Not me, hon. I've got enough on my plate, and everybody else's.", "Sugar, if I'd done it, there'd be a doily under it."]],
	"Dot": [["{at}, with {who}. I left when it got friendly.", "I was at {at}. {who} saw me. Ask them how my night was. I wasn't listening."],
		["Home. Lights off. In case somebody knocked.", "By myself. That's the good kind."],
		["Fine. You got me. You still owe me for the jerky.", "Yep. I'd do it again. It'd be neater."],
		["Wrong. That's two dollars.", "Nope. I'd have charged for it."]],
	"Regular Steve": [["I WAS AT {at}, WITH {who}. I SAID \"HOW ABOUT THIS WEATHER\". IT WENT VERY WELL.", "I WAS AT {at} WITH {who}. I STOOD THE CORRECT DISTANCE AWAY."],
		["I WAS AT HOME, WATCHING THE OVEN. IT WAS NOT ON.", "I WAS ALONE. I PRACTICED SITTING. I HAVE NO WITNESSES. I HAVE A CHAIR."],
		["YES. I FOLLOWED A FEELING. NOBODY TOLD ME THEY COULD GO THAT FAR.", "YOU HAVE SOLVED ME. SHOULD I LIE DOWN, OR IS THAT FOR SOMETHING ELSE?"],
		["IT WAS NOT I. BUT THANK YOU FOR THINKING OF ME.", "NO. I ONLY DO CRIMES BY ACCIDENT, AND I WRITE THEM DOWN."]],
	"Brad": [["{at}, with {who}. I'm in the background of, like, nine people's photos.", "I was at {at} with {who}, okay? They didn't ask for a selfie. I offered."],
		["Home. By myself. Reading comments. Don't make me say which ones.", "Nowhere. I was doing a digital detox. I posted about it."],
		["Okay, it was me, but you can't prove I was being nice.", "How'd you... whatever. Lucky guess, Norb. ...It was a really good guess."],
		["Wow. WOW. I'm going to make a video about this. It's going to be short, because I didn't do it.", "It wasn't me. I'd have put a watermark on it."]],
	"Gus": [["{at}. With {who}. Didn't say much. Neither did I.", "Went to {at} with {who}. Wore the other overalls."],
		["Home. Sat on the step till it was dark. Then I sat there in the dark.", "On my own. Fixed a gate. Gate'll tell you."],
		["Yep. Wondered when you'd be by.", "Was me. Felt like it needed doing."],
		["Wasn't me. Would've been, if I'd thought of it.", "Nope. I was up at four, though. If that's any use."]],
}
const SPOTS := ["the lanes", "the diner", "the duck pond", "Circuit Barn", "the library", "the gas station", "the bus stop", "Spoon Lane, looking at a hole"]
## Where they stand when the town's put out without them.
const STANDS := {"Regular Steve": [47.4, 35.0, 0], "Brad": [96.0, 32.6, 0], "Gus": [94.4, 31.4, 90]}
const ASKS := ["Where were you last night? And who SAW you?", "Routine questions. Where were you, last night? Roughly? To the minute?", "I'm asking everybody. I'm asking you first. Where were you last night?", "Don't be nervous. I've got a notebook. Where were you last night?",
	"Last night. In your own words. I'll put them in better ones.", "This won't take long. It'll take as long as you were out last night. Where WERE you?", "It's about last night. You don't have to tell me. I'll just write down that you didn't.", "I'm going to say a time, and you say a place. Last night.",
	"You're not a suspect. Nobody's a suspect. Where were you last night?", "I like to ask it casually. So. Last night, huh?"]
## Why somebody who didn't do it hasn't got an alibi either.
const SECRETS := ["I was at a dance class. I'm the one who holds the coats. Don't tell anybody.", "I was in the car, singing. For two hours. I did the high part.", "I was practicing my signature. In case.",
	"I went to the drive-in, and I cried at the snack ad.", "I was learning to whistle. I'm nearly there. Don't make me show you.", "I was at home, writing a poem. It's about soup. It isn't finished.",
	"I was lying on the kitchen floor. It's cool, and it's quiet. You should try it.", "I was trying on hats. ...I look terrible in hats. You're so lucky.", "I was in the ball pit, at the mall. It shuts at nine. I was in it till ten past.",
	"I was getting a haircut. I didn't like it. This is the second one.", "I was at the park. I read to the ducks. We're on chapter four.", "I was lost. I was one street from home. I'd rather it didn't get around.",
	"I was at the drugstore, reading all the birthday cards. I had something in my eye.", "I was asleep by seven. On a Friday.", "I was driving around with a cake on the seat. I'd put the seat belt on it. I ate it in the end.",
	"I was learning to juggle. That's where the eggs went.", "I was calling a radio show. I hung up. I called back to say sorry."]
## When it wasn't anybody. [what it was, how he knows, what the Sheriff says]
const NOBODY := [
	["THE GOOSE", "Nobody fits. NOBODY. So who's got no shoes, no sleeves, and no friends? ...He's looking right at me. He's not even sorry.", "I'm not arresting him, son. You arrest him."],
	["A RACCOON", "Nobody fits. Unless it's two raccoons, on each other's shoulders. In a coat. In clogs.", "I had them in here Tuesday. I sold them a raffle ticket."],
	["THE WIND", "Everybody's telling the truth. All of them. In THIS town. So it was the wind. It was a very particular wind.", "Wind. That's just swamp gas with ambition."],
	["ME", "Nobody fits. Everybody's got an alibi. Everybody but... Where was I, last night? ...I'm in my socks. They're wet.", "You've been sleepwalking, son. You waved."],
	["COW 47", "It wasn't any of them. It's somebody with four feet, and two pairs of sneakers. ...How'd she do the laces?", "She's on a farm, son. On the other side of town. ...Mostly."],
	["A SECOND, SMALLER SHERIFF", "Nobody in this town fits. So it's somebody I haven't met. There's a very small badge here. It's tin.", "...Don't write that down."],
]
const NOBODY_FITS := "NONE OF THEM"
const RANKS := [[0, "Nobody In Particular"], [1, "Deputy's Deputy"], [3, "Petty Officer"], [6, "Inspector Of Small Things"], [10, "Detective, If Anybody Asks"], [15, "The Nose Of Pudding County"], [25, "Chief Inspector Of Everything"], [40, "The Last Word In Petty"]]


static func ready() -> bool:
	return G.did("files") and G.chapter >= 2 and G.hero == "Norb"


static func on() -> bool:
	return int(G.cases.get("petty", -1)) >= 0 and G.petty.has("now")


static func solved() -> int:
	return int(G.petty.get("solved", 0))


static func rank() -> String:
	var r := ""
	for q: Array in RANKS:
		if solved() >= q[0]: r = q[1]
	return r


## 1: the clues fit one person. 2: they fit two. 3: they fit three, and somebody else is lying too.
static func level() -> int:
	return 1 if solved() < 2 else 2 if solved() < 5 else 3


static func crime(id: String) -> Array:
	for q: Array in CRIMES:
		if q[0] == id: return q
	return []


## Whose it was in the first place. They can be asked, but it's never them: nobody breaks in to clean their own refrigerator.
const OWN := {"gnome": "Mrs. Hendershot", "flamingo": "Regular Steve", "copies": "Ms. Quill", "milk": "Wanda", "fridge": "Wanda", "tapes": "Kiran", "logs": "Mrs. Hendershot", "stevepic": "Regular Steve", "tupper": "Mom"}


## Deals out a crime. It gives back everything there is to know about it, whoever did it included.
static func deal(id: String, lv: int, nobody: bool, rng: RandomNumberGenerator) -> Dictionary:
	var pick := func(l: Array) -> Variant: return l.pop_at(rng.randi() % l.size())
	var names: Array = WHO.keys()
	var them: Array = []
	for i in 3 + lv: them.append(pick.call(names))
	if them[0] == OWN.get(id, ""): them.append(them.pop_front())
	var kinds: Array = SIGNS.keys()
	var a: String = pick.call(kinds)
	var b: String = pick.call(kinds)
	var c: String = kinds[0]
	var va := rng.randi() % 4
	var vb := rng.randi() % 4
	var other := func(not_: int) -> int: return (not_ + 1 + rng.randi() % 3) % 4
	var signs := {}
	var by: String = "" if nobody else them[0]
	var fits: Array = [] if nobody else them.slice(0, lv) # everybody both clues fit
	var rest: Array = them.filter(func(w: String) -> bool: return w not in fits)
	for i in them.size():
		var w: String = them[i]
		var s := {c: rng.randi() % 4}
		if w in fits: s.merge({a: va, b: vb})
		else: # one clue each, turn about, or neither
			var half := rest.find(w) % 3
			s.merge({a: va if half == 0 else other.call(va), b: vb if half == 1 else other.call(vb)})
		signs[w] = s
	# who was with whom. Anybody with nobody to back them up is on their own
	var alone: Array = [] if nobody else [by]
	if lv == 3 and not nobody: alone.append(rest[rng.randi() % rest.size()])
	var good: Array = them.filter(func(w: String) -> bool: return w not in alone)
	var mixed: Array = []
	while not good.is_empty(): mixed.append(pick.call(good))
	var spots: Array = SPOTS.duplicate()
	var says := {}
	while not mixed.is_empty():
		var party: Array = mixed.slice(0, 3 if mixed.size() == 3 or mixed.size() == 5 else 2)
		mixed = mixed.slice(party.size())
		var at: String = pick.call(spots)
		for w: String in party: says[w] = [at, party.filter(func(v: String) -> bool: return v != w)]
	var honest: Array = says.keys()
	for i in alone.size():
		if honest.is_empty() or (lv > 1 and rng.randi() % 2 == 0): says[alone[i]] = ["", []]
		else: says[alone[i]] = [pick.call(spots), [honest[rng.randi() % honest.size()]]] # and that's news to them
	var order: Array = []
	var l := them.duplicate()
	while not l.is_empty(): order.append(pick.call(l))
	return {"id": id, "lv": lv, "by": by, "nobody": rng.randi() % NOBODY.size(), "them": order, "clues": [[a, va], [b, vb]], "signs": signs, "says": says,
		"shy": alone[1] if alone.size() > 1 else "", "secret": rng.randi() % SECRETS.size(), "found": [false, false], "met": [], "out": [], "wrong": 0}


## Everybody the clues and the alibis both point at. There's never more than one, and the tests see to it.
static func suspects(c: Dictionary) -> Array:
	return (c.them as Array).filter(func(w: String) -> bool: return fits(c, w) and not backed(c, w))


static func fits(c: Dictionary, w: String) -> bool:
	return (c.clues as Array).all(func(q: Array) -> bool: return int(c.signs[w][q[0]]) == int(q[1]))


## Somebody else says they were in the same place, with them.
static func backed(c: Dictionary, w: String) -> bool:
	return (c.says[w][1] as Array).any(func(v: String) -> bool: return c.says[v][0] == c.says[w][0] and w in c.says[v][1])


static func now() -> Dictionary:
	if not on(): return {}
	var q := crime(G.petty.now.id)
	return {"id": "petty", "title": q[1], "lead": "The Sheriff: \"%s\"" % q[2], "stops": [], "petty": true, "truth": "", "at": "@Sheriff Buckley"}


## Where the arrow points: the scene, the trail, whoever he hasn't talked to that's nearest, and then the Sheriff.
static func next() -> Dictionary:
	if not on(): return {}
	var c: Dictionary = G.petty.now
	var q := crime(c.id)
	for i in 2:
		if not c.found[i]: return {"at": q[3 + i][0], "place": "pudding", "hint": ["Start where it happened: %s.", "There's a trail. It goes to: %s."][i] % thing(q[3 + i][0])}
	var left := unmet()
	if not left.is_empty():
		var me := Game.me
		if G.place == "pudding" and me.norb:
			left.sort_custom(func(x: String, y: String) -> bool: return _far(x) < _far(y))
		return {"at": "@" + left[0], "place": "pudding", "hint": "%d of them still to talk to: %s." % [left.size(), ", ".join(left)]}
	return {"at": "@Sheriff Buckley", "place": "pudding", "hint": "Everybody's been talked to. Check the notebook, and then tell the Sheriff who it was."}


static func _far(who: String) -> float:
	var p: Node3D = Game.me.place.folk.get(who)
	return Game.me.norb.position.distance_to(p.position) if p else 9999.0


static func thing(id: String) -> String:
	return THINGS.get(id, "over there")


const THINGS := {"idapic": "Mrs. Hendershot's front room", "duckpond": "the duck pond", "stevelamps": "Regular Steve's lamps", "stevebox": "Steve's mailbox", "copier": "the library copier", "microfilm": "the microfilm reader, in the library",
	"statue": "the statue, in the square", "pigeon": "the pigeon in the square", "dinerbin": "the dumpster by the diner", "alleycat": "the alley cat, by the lanes", "swing": "the swings, by the pond", "busstop": "the bus stop",
	"newsbox": "the newspaper box, on Maple Street", "trophies": "the trophy case, at the lanes", "watertower": "the water tower", "pump4": "pump four, at the gas station", "copcar": "the Sheriff's cruiser", "fizz": "the Fizz machine, outside Circuit Barn",
	"balls": "the bowling balls, at the lanes", "lanepad": "lane thirteen", "mayor": "the mayor, in the square", "parts": "the parts, in Circuit Barn", "gassign": "the gas station sign", "dinerfridge": "the diner's refrigerator", "jukebox": "the jukebox, in the diner",
	"mower": "Steve's mower", "gnome0": "Mrs. Hendershot's gnomes", "normbin": "our own trash can", "cooler": "the cooler, in the gas station", "shed": "our own shed", "dish": "my own satellite dish", "tapes": "the tapes, in Circuit Barn", "arcade": "Space Raccoon, in Circuit Barn",
	"idalog": "Mrs. Hendershot's logbooks", "idaboard": "Mrs. Hendershot's board", "wanted": "the poster in the Sheriff's office", "copcoffee": "the Sheriff's coffee", "stevepic": "the picture in Steve's house", "stevecouch": "Steve's couch",
	"leaving": "the town line, down south", "pump": "the gas pump", "tupper": "our own kitchen, by the Tupperware", "momcar": "Mom's car"}


static func unmet() -> Array:
	return (G.petty.now.them as Array).filter(func(w: String) -> bool: return w not in G.petty.now.met)


## Whether he wants a word with this, just now, whatever order he's doing it in.
static func wants(id: String) -> bool:
	if not on() or G.place != "pudding": return false
	var c: Dictionary = G.petty.now
	if id == "@Sheriff Buckley": return true
	if id.begins_with("@"): return id.substr(1) in unmet()
	var q := crime(c.id)
	return (id == q[3][0] and not c.found[0]) or (id == q[4][0] and c.found[0] and not c.found[1])


## Whoever's needed and isn't out today.
static func people(p: Place) -> void:
	if not on() or p.key != "pudding" or G.hero != "Norb": return
	for w: String in G.petty.now.them:
		if not p.folk.has(w) and STANDS.has(w): p.person(w, STANDS[w][0], STANDS[w][1], STANDS[w][2])


## The drawer, in the Sheriff's office.
static func open(s: Story) -> void:
	var g := s.g
	if on():
		g.bark("I've got one out already. \"%s\". One at a time. That's what separates us from the raccoons." % crime(G.petty.now.id)[1])
		G.follow = "petty"
		return
	if not ready() or not s.cases_open():
		s.look("swampfile")
		return
	if not G.petty.has("solved"):
		await s._case_talk([["Sheriff Buckley", "Not that one, son. That's the swamp gas. You want the one underneath."], ["Norb", "\"PETTY.\""], ["Sheriff Buckley", "It's the ones nobody's got time for. Somebody washed my car. Somebody knitted a scarf for the statue."], ["Norb", "And you want ME to..."],
			["Sheriff Buckley", "It's not deputy work. There's no badge. There's no pay. I'd just like it to be able to shut."], ["Norb", "..."], ["Norb", "I'll need a notebook."],
			["Sheriff Buckley", "Look at where it happened. Have a word with folks. See what they've got on them, and who says they were with who. Then come and tell me a name."]])
		G.petty = {"solved": 0, "gone": 0, "streak": 0, "best": 0, "seen": []}
	var seen: Array = G.petty.seen
	var l := CRIMES.filter(func(q: Array) -> bool: return q[0] not in seen)
	if l.is_empty():
		var last: String = seen.back()
		seen.clear()
		l = CRIMES.filter(func(q: Array) -> bool: return q[0] != last)
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	var q: Array = l[rng.randi() % l.size()]
	start(q[0], deal(q[0], level(), solved() >= 3 and rng.randi() % 7 == 0, rng))
	Sound.play("paper")
	await s._case_talk([["Sheriff Buckley", q[2]], ["Norb", ["I'll take the case.", "Say no more. ...Say a BIT more.", "This has all the marks of something enormous. Or something quite small.", "Nobody leave town. ...I'll tell them myself. I'll go around.", "Finally. A crime worthy of my hat.", "Give me an hour, and a clean pencil.", "I've got a theory already. It's wrong, but it's a start.", "That's how it always begins. Something small, on a Tuesday."][rng.randi() % 8]]])
	s.people(G.place)
	g.ui.toast("The Petty Drawer: " + q[1], "%d people to talk to. Notebook: %s" % [G.petty.now.them.size(), Controls.key("board")], UI.AMBER)
	G.save()


static func start(id: String, c: Dictionary) -> void:
	G.petty.now = c
	G.petty.seen.append(id)
	G.cases["petty"] = 0
	G.follow = "petty"


static func use(s: Story, id: String) -> void:
	var g := s.g
	var c: Dictionary = G.petty.now
	var q := crime(c.id)
	if not Track.on_story() and (G.follow == "" or int(G.cases.get(G.follow, 0)) <= 0): G.follow = "petty"
	if id == "@Sheriff Buckley":
		await _tell(s)
		return
	if id.begins_with("@"):
		await _ask(s, id.substr(1))
		return
	var i := 0 if id == q[3][0] else 1
	var sign_: Array = SIGNS[c.clues[i][0]][int(c.clues[i][1])]
	await s._case_talk([["Norb", q[3 + i][1]], ["Norb", sign_[1]]])
	c.found[i] = true
	Sound.play("clue")
	g.ui.toast("Clue: " + sign_[2], "The trail goes to: %s." % thing(q[4][0]) if i == 0 else "See who that fits, in the notebook (%s)." % Controls.key("board"), UI.GREEN)
	G.save()


## What somebody says about last night, the way they'd say it.
## The same all through one case, and different in the next.
static func _says(who: String, i: int) -> String:
	var l: Array = [WHO[who][i]] + MORE[who][i]
	return l[(solved() + int(G.petty.get("gone", 0)) + WHO.keys().find(who)) % l.size()]


static func alibi(c: Dictionary, who: String) -> String:
	var q: Array = c.says[who]
	if q[0] == "": return _says(who, 1)
	var up := who == "Regular Steve"
	var at: String = q[0].to_upper() if up else q[0]
	var with := " and ".join((q[1] as Array).map(func(w: String) -> String: return "Barb" if w == "Mom" and who != "Norb" else w))
	if up: with = with.to_upper()
	var t: String = _says(who, 0).format({"at": at, "who": with})
	if (q[1] as Array).size() > 1: t = t.replace(" WAS ALSO", " WERE ALSO").replace("WE WERE BOTH", "WE WERE ALL").replace(" was there", " were there")
	return t[0].to_upper() + t.substr(1)


static func _ask(s: Story, who: String) -> void:
	var g := s.g
	var c: Dictionary = G.petty.now
	g.face(g.place.folk[who], g.norb)
	g.face(g.norb, g.place.folk[who])
	await s._case_talk([["Norb", Fresh.of(ASKS)], [who, alibi(c, who)]])
	c.met.append(who)
	var notes: Array = []
	for k: String in SIGNS: notes.append(SIGNS[k][int(c.signs[who][k])][0])
	Sound.play("item")
	g.ui.toast("Notebook: " + who, " ".join(notes), UI.GREEN)
	if unmet().is_empty() and c.found[1]: g.ui.toast("That's everybody", "Who fits both clues, and was alone? Check the notebook (%s), then see the Sheriff." % Controls.key("board"), UI.AMBER)
	G.save()


## Naming names.
static func _tell(s: Story) -> void:
	var g := s.g
	var c: Dictionary = G.petty.now
	var q := crime(c.id)
	if not c.found[1] and c.met.is_empty():
		await s._case_talk([["Sheriff Buckley", "Got a name for me, son?"], ["Norb", "I've got a feeling."], ["Sheriff Buckley", "Start with where it happened."]])
		return
	g.lock()
	await s.say("Sheriff Buckley", "Got a name for me, son?")
	var i := await g.ask(["I know who did it", "Not yet", "It's too petty. Drop it, and my notes on it"])
	g.hush()
	g.loose()
	if i == 1: return
	if i == 2:
		await s._case_talk([["Sheriff Buckley", "Back in the drawer, then. It'll keep."], ["Norb", "It'll HAUNT me."]])
		_close(s)
		return
	var m := Book.new({"tell": true})
	await g.play(m)
	if m.named == "": return
	await name_(s, m.named)


static func name_(s: Story, who: String) -> void:
	var g := s.g
	var c: Dictionary = G.petty.now
	var q := crime(c.id)
	var right: bool = who == (c.by if c.by != "" else NOBODY_FITS)
	if not right:
		c.wrong = int(c.wrong) + 1
		if who == NOBODY_FITS: await s._case_talk([["Norb", "It wasn't ANY of them. It was somebody we've never even met."], ["Sheriff Buckley", "It wasn't, son. It was somebody on that list."]])
		else:
			await s._case_talk([["Norb", "It was %s. I'd stake my HAT on it." % ("my own MOTHER" if who == "Mom" else who)], ["Sheriff Buckley", "I'll give them a call."], [null, "ring"], [who, _says(who, 3)], [null, "tick"], ["Norb", "..."]])
			if who not in c.out: c.out.append(who)
		if int(c.wrong) < 2:
			await s._case_talk([["Sheriff Buckley", "You get one more, son. Then I've got to send out apology casseroles."]])
			G.save()
			return
		var by: String = c.by if c.by != "" else NOBODY[int(c.nobody)][0].capitalize()
		await s._case_talk([["Sheriff Buckley", "That's two. I'll put it down as swamp gas."], ["Norb", "They're still OUT there."], ["Sheriff Buckley", "There's a postcard here for you."], ["Norb", "\"DEAR NORB. IT WAS ME. HA HA. LOVE, %s.\"" % by.to_upper()], ["Norb", "...They've drawn a little face on it."]])
		G.petty.gone = int(G.petty.gone) + 1
		G.petty.streak = 0
		_close(s)
		g.ui.toast("It got away: " + q[1], "It was %s. Next time." % by, Color("ff8a7a"))
		return
	if c.by == "":
		var n: Array = NOBODY[int(c.nobody)]
		await s._case_talk([["Norb", n[1]], ["Norb", "It was %s." % n[0]], ["Sheriff Buckley", n[2]]])
	else:
		var l: Array = [["Norb", "It was %s." % ("Mom. It was my own mother" if who == "Mom" else who)], ["Sheriff Buckley", "I'll give them a call."], [null, "ring"], [who, _says(who, 2)], [who, q[5].to_upper() if who == "Regular Steve" else q[5]], [null, "tick"]]
		if c.shy != "": l += [["Sheriff Buckley", "And %s called in. Wants to clear something up." % ("your mother" if c.shy == "Mom" else c.shy)], [c.shy, SECRETS[int(c.secret)].to_upper() if c.shy == "Regular Steve" else SECRETS[int(c.secret)]], ["Norb", "I didn't ask."]]
		await s._case_talk(l)
	await s._case_talk([["Sheriff Buckley", ["Well, that's one less.", "Good work, son. Don't tell anybody I said so.", "I'll have a stern word. ...I'll have a word.", "Huh. I had it down as gas.", "I'll stamp it. I don't get to use the stamp much.", "That's the nicest crime we've had all month.", "Drawer's lighter already. I can feel it.", "I'll let them off with a wave.", "You want the pencil back in the cup, son. ...Thank you.", "I'll tell the mayor. He won't say anything."][solved() % 10]]])
	var had := rank()
	var first := int(c.wrong) == 0
	G.petty.solved = solved() + 1
	G.petty.streak = int(G.petty.streak) + 1 if first else 0
	G.petty.best = maxi(int(G.petty.best), int(G.petty.streak))
	G.cred += 3 if first else 1
	Traits.learn("detect", 6.0 if first else 3.0)
	_close(s)
	Sound.play("win")
	g.ui.toast("PETTY CRIME SOLVED: " + q[1], "First try. That's %d in a row." % int(G.petty.streak) if first else "Second try. It still counts. I've checked.", UI.AMBER)
	Purse.earn(g, 4 if first else 2, "Out of the Sheriff's coffee tin.")
	if rank() != had: g.ui.toast("Promoted: " + rank(), "He said it out loud. He used BOTH hands.", UI.GREEN)
	if solved() >= 5 and "sleuthfedora" not in G.owned: await s._new_hat("sleuthfedora")
	G.save()


static func _close(s: Story) -> void:
	G.petty.erase("now")
	G.cases["petty"] = -1
	if G.follow == "petty": G.follow = Cases.unfinished()
	s.people(G.place)
	G.save()


## His notebook: everybody, what's on them, and who they say they were with. He can cross people out.
class Book extends Mini:
	var at_ := 0
	var named := ""

	func rows() -> Array:
		return G.petty.now.them + ([Petty.NOBODY_FITS] if o.get("tell", false) else [])

	func auto() -> void:
		named = o.get("say", G.petty.now.by if G.petty.now.by != "" else Petty.NOBODY_FITS) if o.get("tell", false) else ""
		end()

	func row(i: int) -> Rect2:
		return Rect2(area.position + Vector2(20, 150 + i * 47), Vector2(840, 43))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var n := rows().size()
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_up"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			choose()
		elif not o.get("tell", false) and (e.is_action_pressed("g_next") or e.is_action_pressed("g_prev") or e.is_action_pressed("g_right") or e.is_action_pressed("g_left")):
			flip = true
			get_viewport().set_input_as_handled()
			end()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_board"):
			get_viewport().set_input_as_handled()
			end()
		elif e is InputEventMouseMotion:
			for i in n:
				if row(i).has_point(mouse_at(e)): at_ = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in n:
				if row(i).has_point(mouse_at(e)):
					at_ = i
					choose()

	func choose() -> void:
		var who: String = rows()[at_]
		if o.get("tell", false):
			named = who
			Sound.play("stamp")
			end(1.0, 0.2)
			return
		var out: Array = G.petty.now.out
		if who in out: out.erase(who)
		else: out.append(who)
		Sound.play("tick")

	func _draw() -> void:
		var tell: bool = o.get("tell", false)
		var c: Dictionary = G.petty.now
		corner = false # the paper goes all the way up
		frame("", "")
		out_at(("%s Files     " % Controls.key("next") if sides[1] != "" and not tell else "") + "%s %s" % [Controls.key("back"), "Go back" if tell else "Close"], area.end - Vector2(22, 15))
		var paper := Rect2(area.position + Vector2(10, 10), Vector2(860, 488))
		draw_rect(paper, Color("f0ecd8"))
		for i in 13: draw_line(Vector2(paper.position.x, paper.position.y + 46 + i * 34), Vector2(paper.end.x, paper.position.y + 46 + i * 34), Color("b8c8d8", 0.35))
		var ink := Color("2a2a3a")
		var red := Color("a83028")
		text(area.position + Vector2(24, 42), "WHO WAS IT?" if tell else Petty.crime(c.id)[1], 28, red if tell else ink, Kit.bold)
		var got := "THE CLUES:  "
		var known: Array = []
		for i in 2:
			if c.found[i]:
				known.append(c.clues[i])
				got += ("" if known.size() == 1 else "  and  ") + Petty.SIGNS[c.clues[i][0]][int(c.clues[i][1])][2].to_upper()
		text(area.position + Vector2(24, 78), got if not known.is_empty() else "Start where it happened.", 23, red, Kit.bold)
		var x := {"feet": 190.0, "food": 322.0, "fluff": 432.0}
		for k: String in x: text(area.position + Vector2(x[k], 128), Petty.CALLED[k], 16, Color("5a6a7a"), Kit.bold)
		text(area.position + Vector2(552, 128), "SAYS THEY WERE", 16, Color("5a6a7a"), Kit.bold)
		var l := rows()
		for i in l.size():
			var r := row(i)
			var who: String = l[i]
			var out: bool = who in c.out
			if i == at_:
				draw_rect(r, Color("ffe08a", 0.65))
				var does := "%s %s" % [Controls.key("use"), "Name them" if tell else "Put back" if out else "Cross out"]
				text(r.position + Vector2(832 - Kit.ui.get_string_size(does, HORIZONTAL_ALIGNMENT_LEFT, -1, 19).x, 28), does, 19, ink)
			var col := Color(ink, 0.38) if out else ink
			text(r.position + Vector2(6, 28), who, 22 if who != "Mrs. Hendershot" else 20, col, Kit.bold)
			if who == Petty.NOBODY_FITS:
				text(r.position + Vector2(190, 28), "Nobody fits. It was something else.", 20, col, Kit.hand)
				continue
			if who not in c.met:
				text(r.position + Vector2(170, 28), "Not asked yet", 20, Color(ink, 0.7), Kit.hand)
				continue
			for k: String in x:
				var v := int(c.signs[who][k])
				var hit: bool = known.any(func(q: Array) -> bool: return q[0] == k and int(q[1]) == v)
				text(r.position + Vector2(x[k] - 20, 28), Petty.SIGNS[k][v][2], 20, Color(red, 0.4 if out else 1.0) if hit else col, Kit.hand)
			var s: Array = c.says[who]
			if s[0] == "": text(r.position + Vector2(532, 28), "alone", 20, col, Kit.hand)
			else:
				text(r.position + Vector2(532, 19), (s[0] as String).get_slice(",", 0), 18, col, Kit.hand)
				text(r.position + Vector2(532, 38), "with " + " and ".join(s[1]), 18 if (s[1] as Array).size() < 2 else 16, col, Kit.hand)
			if out: draw_line(r.position + Vector2(4, 22), r.position + Vector2(834, 21), Color(red, 0.75), 2.5)
		text(area.position + Vector2(24, 488), "%s: %d solved" % [Petty.rank(), Petty.solved()], 18, Color("5a6a7a"))

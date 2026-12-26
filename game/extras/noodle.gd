class_name Noodle
extends RefCounted
## Noodle Street and Pickle Street, between the buildings. On Noodle Street everything's long: the dog, the list, the goodbye, and
## a cord that comes up an inch short. On Pickle Street everybody's in one. There's something on each that isn't on the arrow:
## the cord, which can be followed, and a jar, which can be asked after. The roads and the lots are in streets.gd, the big things in
## noodle_props.gd.
##
## Extras.box("noodle"): un0, un1, un2 (what the cord was caught on), lit, jar (it's open), face (the pickle's turned round),
## half (he's seen the small door), gave (the parcel's there), tip, t_<who> (how far through what they say), n_<id> (times used).

const N := "n4" # the lots with the big things on them
const P := "p3"
const LOOKS := {
	"Herb": {"skin": "d8a484", "hair": "c8c0b4", "hair_style": "ring", "beard": "tache", "top": "6a7a5a", "pat": 16, "legs": "5a5048", "hat": "cap", "hat_c": "8a5a3a", "belly": 0.4, "jowl": 0.6, "tall": 0.96},
	"Cora": {"skin": "8a5c40", "hair": "241c1e", "hair_style": "bun", "dress": "c87a4a", "pat": 4, "glasses": "2a4a5a", "belly": 0.2, "jowl": 0.2, "tall": 0.93},
	"Wilma": {"skin": "e8c0a8", "hair": "b0a8a0", "hair_style": "curlers", "dress": "6a8a9a", "pat": 4, "apron": "f0e4c8", "belly": 0.5, "tall": 0.89},
	"Stan": {"skin": "e0ac8c", "hair": "9a9690", "hair_style": "tufts", "top": "8c3e28", "pat": 16, "legs": "6a6254", "glasses": "4a4030", "belly": 0.7, "jowl": 1.0, "tall": 1.01},
	"Lyman": {"skin": "c08a68", "hair": "4a2e20", "beard": "full", "top": "4a6a7a", "straps": "7a5a3a", "legs": "5a5a4a", "belly": 0.3, "tall": 1.03},
	"Ned": {"skin": "e8b898", "hair": "8a3e20", "hair_style": "short", "top": "8a6a42", "legs": "8a6a42", "shorts": true, "socks": "e8e4d8", "hat": "cap", "hat_c": "6a4630", "badge": true, "tall": 0.99},
	"Connie": {"skin": "a87250", "hair": "1e181c", "hair_style": "waves", "top": "a84a6a", "legs": "3a4a5a", "glasses": "e8d8b0", "tall": 0.95},
	"Gene": {"skin": "e4b49a", "hair": "4a2c1c", "hair_style": "short", "beard": "tache", "top": "c8a84a", "legs": "4a4a58", "belly": 0.6, "jowl": 0.9, "tall": 1.02},
	"Arlene": {"skin": "e0b090", "hair": "6a2024", "hair_style": "updo", "top": "4a8a7a", "legs": "3a3444", "tall": 0.94},
}
const NAMES := {"Herb": "b8d89a", "Cora": "ffb888", "Wilma": "a8d0e0", "Stan": "f0b080", "Lyman": "9ac0d8", "Ned": "d8b888", "Connie": "ff9ab8", "Gene": "ffe08a", "Arlene": "8ae0c8"}
## Out walking: the street, from x, to x, how far from the road's edge, how fast, whether they're out after dark. Up one line and back on another.
const WALKERS := {"Herb": ["n", 7.0, 114.0, -0.55, 0.8, false], "Cora": ["n", 60.0, 116.0, 4.75, 0.7, false], "Lyman": ["p", 6.0, 88.0, -0.55, 0.75, true], "Ned": ["p", 30.0, 116.0, 4.75, 1.25, false]}
const SWING := 0.2
## And standing about: the street, x, how far from the road's edge, which way he's facing by day, how he stands, how he stands at night.
const STANDERS := {"Wilma": ["n", 24.6, 6.6, 245, "stand", "stand"], "Stan": ["n", 23.2, 6.3, 65, "stand", "stand"], "Connie": ["p", 99.0, 7.6, 180, "sit", "sit"], "Gene": ["p", 71.6, 7.4, 90, "hold", "sit"], "Arlene": ["p", 74.6, 7.4, 270, "hold", "sit"]}
const MEDALS := {"nk_noodle": ["An Inch", "The whole street was dark for twenty seven years. For an inch. Check your PLUGS, people.", "Find out why the big noodle's dark."],
	"nk_jar": ["Righty Loosey", "I don't open jars. I UNDERSTAND them.", "Get the better of a jar on Pickle Street."]}
const FACTS := [
	"The longest noodle ever made was nearly two miles. Nobody's found the end. They've found a very full man.",
	"A pickle's only a cucumber that's been told a secret.",
	"There's a left handed screw on the left pedal of every bike. The left's been going the wrong way THIS WHOLE TIME.",
	"An extension cord's just a wall that comes to you.",
	["@Herb", "A dachshund was bred to go down a badger's hole, Herb. Yours could go down it and come out."],
	["@Ned", "They used to mail children, Ned. In the parcel post. You put the stamps on their coat."],
	["@Lyman", "The bucket's older than the wheel, Lyman. So for a while there, you just had to CARRY everything."],
]
## What's said behind the door, when he knocks (extras/hs_lots.gd). It's all them, so none of it's his.
const HEARD := {
	"n1": ["Anyway, I'll let you go! ...Not you. I'm on the phone. ...Anyway. ...Well, anyway.", "No, YOU hang up. No, YOU. ...Wallace, are you on the other phone?"],
	"n2": ["Coming! ...I'm in the hall! ...It's a long hall!", "Nearly there! ...I've stopped for a sandwich!"],
	"n3": ["It says to simmer! ...It doesn't say when to stop!", "Come back when the chili's done! ...No, I don't know what YEAR!"],
	"n5": ["That was the short song! Do you want the long one?", "There are nine more verses! You're going to want to sit down!"],
	"n6": ["...And THEN the dragon said... Is that the door? ...No, sweetie, that wasn't the dragon.", "Dad, keep going. ...Dad, I'm thirty. ...KEEP GOING."],
	"n7": ["One minute! I'm in the middle of a note!", "It's a trombone! It takes a while to get to the BOTTOM of it!"],
	"n8": ["Don't ring the bell! It's got four verses! ...Now we have to stand up!", "Ding dong, ding dong... Sorry! It gets in your HEAD!"],
	"n9": ["Do you want the short version? ...There isn't one! Goodnight!", "It's a long story! ...It's about a short man!"],
	"n10": ["We're watching Ellis's slides! We've gotten to the parking lot!", "Help! ...I mean, hello! ...There are two more carousels!"],
	"ne1": ["Who is it? ...And who's THAT? ...And who's behind him?", "Knock knock! ...No, you go. ...No, I insist."],
	"ne3": ["We're only on the toast! ...It's a nine course breakfast!"],
	"p1": ["I can't come to the door! I'm holding the shelf! ...I've been holding it since Saturday!", "If I let go, it falls! If SHE lets go, it falls! ...Have you got the pizza?"],
	"p2": ["Don't push it! It's leaning on it! ...What do you mean, what is? EVERYTHING is!", "Is it still up? ...Then don't KNOCK!"],
	"p4": ["Don't knock! It's cards! It's forty floors of CARDS!", "...Thirty nine."],
	"p5": ["They're both the hot one! ...Then what does the cold one do? ...That's the doorbell?", "I'm in the shower! ...It was a coat closet this morning!"],
	"p6": ["I'm stuck in the sweater! ...I don't know which sweater! It's DARK!", "Now we're BOTH in it! ...It's actually very nice!"],
	"p7": ["It's the one with the colored dots! ...We've been here since noon! ...Whose foot is this?", "Left foot, blue! ...I can't! ...Then we live here now!"],
	"p8": ["I told her I'd been to France! So she's bringing a FRENCHMAN! ...Bonjour! ...Go away!", "Baguette! ...Baguette. ...How do I sound?"],
	"p9": ["He's glued it! ...Come and shake his hand! ...No, don't!", "There's three of us! We can all come, or none of us can!"],
	"p10": ["It says to insert tab A! ...I think I'm SITTING on tab A!", "It was supposed to be a crib! ...It's got OARS!"],
	"pe1": ["I can't open it! I painted it shut! ...Then I painted the WINDOWS!", "Is it Thursday? ...Then it's nearly dry!"],
	"pe2": ["I said I'd be five minutes! ...Is she still in the car? ...How does she look?", "Tell her I went out the back! ...There isn't a back!"],
}

const TALKS := {
	"Herb": [
		[["Norb", "That's a long dog."], ["Herb", "He's not all here yet."], ["Norb", "..."], ["Herb", "Give him a minute."]],
		[["Norb", "What's he called?"], ["Herb", "Lasagna."], ["Norb", "Because of the layers?"], ["Herb", "Because he takes forty five minutes."]],
		[["Herb", "He wagged his tail on Thursday."], ["Norb", "What about?"], ["Herb", "Something that happened to him Wednesday."]],
		[["Norb", "Does he do any tricks?"], ["Herb", "He sits."], ["Norb", "That's it?"], ["Herb", "In stages. People bring chairs."]],
		[["Herb", "We met ourselves at the corner this morning."], ["Norb", "What happened?"], ["Herb", "He growled. Then he wagged. Then he was very embarrassed."]],
		[["Herb", "The front of him says hello. The back'll be along."]],
		[["Norb", "I petted him. All of him. I've missed lunch."], ["Herb", "He'll remember that. In about an hour."]]],
	"Cora": [
		[["Norb", "Ma'am, you've dropped your... It's still going."], ["Cora", "It's my to-do list, hon. Watch your feet. You're on March."]],
		[["Norb", "What's at the top?"], ["Cora", "\"Make a list.\""], ["Norb", "So you've DONE one."], ["Cora", "I'm pacing myself."]],
		[["Cora", "Two hundred and six. \"Say hello to somebody.\""], ["Norb", "Hello."], ["Cora", "Oh, wonderful. Now, where's my pen? ...That's two hundred and seven."]],
		[["Norb", "Who ELSE is on this? That's different handwriting."], ["Cora", "That end's my mother's. I'm working my way up to mine."], ["Norb", "...What was her last one?"], ["Cora", "\"Tell Cora to sit down for a minute.\""], ["Norb", "Did you?"], ["Cora", "I've put it on the list."]],
		[["Cora", "I crossed something off today!"], ["Norb", "What?"], ["Cora", "\"Cross something off.\""]],
		[["Cora", "\"Wave at man in hat.\" There. We've both had a very good day."]],
		[["Cora", "Don't tell me what's on the back of it. I've never turned it over."]]],
	"Stan": [
		[["Stan", "Well. I'd better get going."], ["Wilma", "You'd better. You'll hit the traffic."], ["Norb", "There ISN'T any traffic."], ["Stan", "Oh! You must be a neighbor."], ["Wilma", "He was just leaving."]],
		[["Norb", "How long have you been leaving?"], ["Wilma", "Since lunch."], ["Norb", "Today's lunch?"], ["Stan", "Easter's."]],
		[["Stan", "So how's your sister?"], ["Wilma", "I told you. At the door."], ["Stan", "That was the front door. This is the car door."]],
		[["Wilma", "Take some potato salad."], ["Stan", "I couldn't."], ["Wilma", "It's already in the car."], ["Norb", "WHEN did you..."], ["Stan", "Which time?"]],
		[["Stan", "Anyway."], ["Wilma", "Anyway."], ["Norb", "...Anyway?"], ["Stan", "Oh, are you off, too?"]],
		[["Wilma", "Drive safe!"], ["Stan", "I will!"], ["Norb", "The engine's not on."]]],
	"Lyman": [
		[["Norb", "There's a bucket on your foot."], ["Lyman", "Is there? That'd explain the stairs."]],
		[["Norb", "How did it happen?"], ["Lyman", "I was trying to open a jar."], ["Norb", "With your foot?"], ["Lyman", "You haven't met this jar."]],
		[["Norb", "Where's the jar now?"], ["Lyman", "I passed it on. There's a lady in a lawn chair, looking at a house. Don't ask her why."]],
		[["Lyman", "Doctor says it'll come off by itself, in the fall."], ["Norb", "What kind of doctor?"], ["Lyman", "Trees."]],
		[["Norb", "Doesn't it bother you?"], ["Lyman", "It did. Then it rained, and I had the only dry foot in town."], ["Norb", "...And after that?"], ["Lyman", "After that I had the only pond."]],
		[["Lyman", "I've stopped fighting it. You put your best foot forward. This one's the other one."]],
		[["Norb", "Have you tried pulling it?"], ["Lyman", "Every day. We're very close now."]]],
	"Ned": [
		[["Ned", "Forty one and a half. Have you seen a forty one and a half?"], ["Norb", "There's a forty one. There's a forty two."], ["Ned", "I've been to those. They were very nice about it."]],
		[["Norb", "What's in it?"], ["Ned", "It says \"THIS WAY UP\"."], ["Norb", "On which side?"], ["Ned", "All of them."]],
		[["Ned", "I've had it since April. It's getting heavier."], ["Norb", "Or you're getting sadder."], ["Ned", "...Could be both. There's room."]],
		[["Ned", "I've looked at every house on this street. Front and back."], ["Norb", "Maybe it's a SMALL one."], ["Ned", "How small?"], ["Norb", "HALF."], ["Ned", "...I've been looking up."]],
		[["Ned", "I can't go home till it's delivered. They've sent me a birthday card. To the street."]],
		[["Ned", "Forty one and three quarters? No. No, that's a hat size."]]],
	"Ned, after": [
		[["Ned", "They signed for it. With a very small pen."]],
		[["Ned", "I've got nothing to carry. My arms keep going up by themselves."]],
		[["Norb", "What are you walking up and down for?"], ["Ned", "I like it here. I've never seen it from in front of a box before."]]],
	"Connie": [
		[["Norb", "Are you all right out here?"], ["Connie", "I'm fine. I'm looking at my house."], ["Norb", "Why aren't you in it?"], ["Connie", "You can't see it from in there."]],
		[["Norb", "Are you locked out?"], ["Connie", "No. The house is locked in."]],
		[["Connie", "I do have a spare key. I put it somewhere nobody'd ever get at it."], ["Norb", "Where?"], ["Connie", "..."], ["Connie", "...I can't get at it either."]],
		[["Connie", "That's my phone ringing. I like to guess who it is."], ["Norb", "Who is it?"], ["Connie", "It's a wrong number. You can tell. They're so hopeful."]],
		[["Connie", "I can see my couch from here. It looks comfortable."]],
		[["Connie", "It's nearly time for my show. I can see it, if she leans to the left."], ["Norb", "If who does?"], ["Connie", "The lamp."]]],
	"Connie, after": [
		[["Connie", "I've been in. I had a sandwich. I came back out for the chair."], ["Norb", "And?"], ["Connie", "And I sat down in it."]],
		[["Connie", "I've got a new place for the key. Nobody'll ever find it."], ["Norb", "Is it a jar?"], ["Connie", "...It's a different jar."]],
		[["Norb", "How's the house?"], ["Connie", "Smaller. It looks bigger from the front."]]],
	"Gene": [
		[["Gene", "Left."], ["Arlene", "My left?"], ["Gene", "The couch's left."], ["Norb", "A couch doesn't HAVE a left."], ["Arlene", "Don't say that in front of it."]],
		[["Norb", "Which house is it for?"], ["Gene", "That one."], ["Arlene", "The other one."], ["Norb", "Have you two met?"], ["Arlene", "We're married."]],
		[["Norb", "Has there been a jar through here?"], ["Gene", "We had it under the short leg. It's the only time she's been level."], ["Arlene", "Then a man took it. He said he had an idea."], ["Gene", "He had a bucket, too. I thought that was the idea."]],
		[["Arlene", "Nineteen years we've been married."], ["Gene", "Thirteen of them, we've been moving this couch."], ["Norb", "What did you do before that?"], ["Arlene", "Argued."]],
		[["Gene", "Right."], ["Arlene", "Right, right? Or right, correct?"], ["Gene", "...Right."]],
		[["Norb", "Have you tried going straight?"], ["Gene", "..."], ["Arlene", "..."], ["Gene", "He's got a lot to learn about couches."]]],
	"Gene, at night": [
		[["Gene", "We'll do it in the morning."], ["Arlene", "We said that in the spring."], ["Gene", "And we've had a lovely summer."]],
		[["Gene", "This is a nice spot."], ["Arlene", "Don't you dare."], ["Gene", "I'm only saying. There's a streetlight. We could get a rug."]],
		[["Arlene", "Scoot over. Let him sit down."], ["Norb", "I can't stay. I'm on a case."], ["Gene", "That's what we said."]]],
}
const SHARE := {"Wilma": "Stan", "Arlene": "Gene"} # they've got one conversation between them
## Said as he goes by.
const PASSING := {"Herb": ["Come on, Lasagna. All of you.", "Morning. Mind his middle.", "He's coming around the corner. Give him a minute.", "That's his front end. The rest's still at the mailbox."], "Cora": ["A hundred and ninety... no. A hundred and ninety...", "Watch the paper, hon!", "Don't tell me a number. Don't tell me ANY number.", "My knees gave out in the hundreds, hon."], "Lyman": ["Clank. Pardon me.", "Clank. Step. Clank.", "Clank. It's lighter in the mornings.", "Clank. I've stopped hearing it. Clank."], "Ned": ["Forty one... forty two... NO.", "Excuse me. Big box.", "There's a lamp in here somewhere. I can hear it.", "This one says \"MISC.\" They all say \"MISC.\""],
	"Stan": ["Well!", "I should really get on the road.", "Is that the time?", "I'll just say one more thing, and then I'm off."], "Wilma": ["Call when you get there!", "Did you get your dish back?", "Wave, everybody! ...He's not in the car yet.", "Take a sandwich for the driveway!"], "Connie": ["Just enjoying the air. The OUTDOOR air.", "I'm not waiting for anything.", "I like it out here. It's got no corners.", "I could go in. I could go in any time."], "Gene": ["Left. LEFT.", "On three. ...Whose three?", "Is it past the thing? ...Which thing?", "I can see the door from here. That's all I can do."], "Arlene": ["Lift with your KNEES, Gene.", "My end's fine. It's always been fine.", "He measured it. He measured it in HIS feet.", "Tilt it. The other tilt, Gene."]}

## Things to look at, and what he says about them, one after the other.
const SAYS := {
	"nk_sign": ["\"THE WORLD'S SECOND LONGEST NOODLE.\" It doesn't say who's got the first. It says \"WE DON'T TALK ABOUT NEBRASKA\".", "\"LIGHTS UP AT DUSK.\" There's a sticker over it. \"SORRY.\" The sticker's from 1991. The cord goes off across the street."],
	"nk_sign2": ["\"LIGHTS UP AT DUSK.\" Somebody's peeled off the sticker. It was me.", "\"THE WORLD'S SECOND LONGEST NOODLE.\" People are slowing down for it. It's never going to be first. It's never looked happier."],
	"nk_cord": ["It's an extension cord. It's got bulbs on it, and they're all out. One end goes to the noodle. So where's the OTHER end?", "Orange. Outdoor grade. Somebody MEANT this. I'd go west. It feels like it goes west."],
	"nk_hop": ["It's hopscotch. It starts at a hundred and ninety one. Where's the REST of it?", "I did four squares. My coat did five. We're calling it nine."],
	"nk_hop2": ["Two hundred and twelve. It just says \"KEEP GOING\". That's the end of the chalk.", "Some kid went through a whole box of chalk for this. I got to forty. I had to lie down on the seven."],
	"nk_house": ["It's a doghouse. It's got a front door, and a hallway. It says \"LASAGNA\". It says it twice.", "There's a window halfway along. So his middle can see out."],
	"nk_scarf": ["It's a scarf. It goes all the way down the fence. There's a note. \"FOR THE BABY.\" It's dated 1983.", "The needles are still in it. It's got a row for every winter. The baby sells INSURANCE now. He's coming to pick it up when it's done."],
	"nk_bench": ["It's a bench. It seats fourteen. There's a brass plate. \"FOR WALLACE, WHO LIKED HIS SPACE.\"", "I sat at one end. Then I walked down, and I sat at the other end. It's a different view."],
	"nk_rhyme0": ["\"THIS SIGN IS SHORT.\" There's another one. They're in a row."],
	"nk_rhyme1": ["\"BUT NOT THE TALE.\" All right. I'm in."],
	"nk_rhyme2": ["\"OF HOW I LOST.\" Lost WHAT? You can't stop there."],
	"nk_rhyme3": ["\"MY GARDEN SNAIL.\" Oh, no."],
	"nk_rhyme4": ["\"HE WENT FOR MILK.\" They always say that."],
	"nk_rhyme5": ["\"IN EIGHTY THREE.\" ...That's a long time to go for milk."],
	"nk_rhyme6": ["\"HE SHOULD BE BACK. IN TIME FOR TEA.\" I need a minute."],
	"nk_snail": ["It's a snail. He's got a very small carton. He's nine feet from the last sign. He's MAKING it.", "I didn't pick him up. You don't do that to a man on his way home."],
	"nk_bill": ["\"GRAND OPENING. SATURDAY.\" It doesn't say of what. It doesn't say WHICH Saturday. The balloon's been up since 1991.", "That's the BACK of it. Nobody on this street knows what's on the front. They've got theories. The trees know. The trees aren't talking."],
	"nk_bill2": ["\"GRAND OPENING. SATURDAY.\" It still doesn't say of what. But look at that face. I'd go.", "He's looking at me. I went left. He looked left. It's the wind. It's a very FRIENDLY wind."],
	"nk_stand": ["There's a shelf, with a ring on it where a jar was. \"THE JAR. STUCK SINCE 1991. HAD YOUR TURN? PASS IT ON.\" There's a list. It ends with \"THE YARD WITH THE BIRDS\".", "Nineteen names, all crossed out. One of them's just a drawing of a hand. With a bandage on it."],
	"nk_birds": ["Five flamingos. One's upside down. He's looking for something. There's a card on his foot. \"WE TRIED THE JAR. WE TRIED IT AS A FAMILY. GAVE IT TO THE TWO WITH THE COUCH.\"", "They're plastic. They're all looking the same way. Except for him. Every group's got one, and it's always the interesting one."],
	"nk_paint": ["Somebody's painted a deck. He started at the edges. There's a stool in the middle, and a set of footprints that goes up to it and stops.", "There's a note, on a string. \"SEND LUNCH.\" It's dry now. It's been dry for years. Nobody's had the heart to tell him."],
	"nk_mower": ["It's a lawn mower, on a rope, on a post. It's gone around, and around, and around. That's the neatest circle in the county.", "They'll say it was a saucer. I'll say it was a saucer. But it was a man called Pete, and he went in to answer the phone."],
	"nk_gate": ["It's a gate. There isn't a fence. It's locked. There's a sign on it. \"LOST KEY. PLEASE USE OTHER GATE.\"", "I walked around it. I felt like a criminal."],
	"nk_saw": ["It's a seesaw. There's a boulder on the other end. There's a very small shoe, a long way off.", "I pushed my end down. It pushed back. It's been waiting for somebody its own size."],
}
const RHYME := ["THIS SIGN\nIS SHORT", "BUT NOT\nTHE TALE", "OF HOW\nI LOST", "MY GARDEN\nSNAIL", "HE WENT\nFOR MILK", "IN\nEIGHTY THREE", "HE SHOULD BE BACK\nIN TIME FOR TEA"]
## Where the cord goes, from the noodle to the other end: x, and how far from the road's edge.
const CORD := [[66.0, -6.0], [65.6, -3.4], [65.2, 0.0], [64.7, 4.2], [63.0, 7.3], [60.0, 7.9], [54.0, 8.0], [49.0, 7.8], [45.6, 8.3], [42.6, 7.2], [38.4, 8.8], [34.6, 8.5], [31.0, 7.3], [27.0, 8.2], [22.0, 8.1], [17.6, 7.4], [13.0, 8.9], [8.8, 7.6], [5.9, 8.2]]
const SNAGS := {"nk_snag0": [45.6, 8.5], "nk_snag1": [34.4, 8.7], "nk_snag2": [20.4, 8.0]}
const WAYS := ["Twist it HARD", "Say something NICE to it", "Twist it the WRONG way", "(Not yet)"]

static var crew := {} # who's out: {p, to, wait, said, trail, bits}
static var _due := [] # who hasn't been brought out yet. They come one at a time, and only once he's on his way there
static var _in: Place
static var _wanted := [] # the spots that have to be clear: x, z, half as wide, half as deep
static var _last := {} # where they'd got to
static var _awake := false
static var _next := 0.0
static var _t := 0.0


static func box() -> Dictionary: return Extras.box("noodle")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v: int) -> void: box()[k] = v
static func edge(k: String) -> float: return float(Streets.ROWS[k][1])
static func caught_on() -> int: return 3 - num("un0") - num("un1") - num("un2")
static func dark() -> bool: return G.hour >= 20.5 or G.hour < 6.0
static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool: return NoodleProps.prop(kind, m, o)
static func medal(id: String) -> bool: return id == "nk_noodle" and num("lit") > 0 or id == "nk_jar" and num("jar") > 0


static func left() -> Array:
	if not Streets.out(N): return []
	return [["Two long streets", num("lit") + num("face") + num("gave"), 3, "Follow the orange cord. Or ask after the jar. Or look down.", "Have a walk down Noodle Street, and then Pickle Street."]]


# ================================================================ what's always there

static func street(p: Place) -> void:
	if Streets.out(N): _noodle(p)
	if Streets.out(P): _pickle(p)
	clear_out(p, Rect2(-66, edge("n"), 190, edge("p") + 18.0 - edge("n")))


## Something's going here, so whatever was growing here can't be, and nor can the trees he'd be looking at it through.
static func _room(x: float, z: float, wide: float, deep := 1.0) -> void: _wanted.append([x, z, wide / 2, deep / 2])


## Like Place.unblock, but it only looks near by: the town's a big place, and going through all of it takes a tenth of a second. What
## comes back in the same spot is as big as what went, or very nearly, so the paths stay as they are.
static func _unblock(p: Place, n: Node3D) -> void:
	var at := Vector2i(floori(n.position.x), floori(n.position.z))
	for x in range(at.x - 4, at.x + 5):
		for z in range(at.y - 4, at.y + 5):
			var t := Vector2i(x, z)
			if p.blocks.has(t): p.blocks[t] = p.blocks[t].filter(func(b: Array) -> bool: return b[1] != n)


## All of it in one go, since there's a whole town to look through.
static func clear_out(p: Place, where: Rect2) -> void:
	for n: Node3D in p._still.get_children():
		if not where.has_point(Vector2(n.position.x, n.position.z)): continue
		var kind := str(n.get_meta("kind", ""))
		if kind not in ["tree", "pine", "bush", "bench"]: continue
		var tall := kind in ["tree", "pine"]
		for q: Array in _wanted:
			var d := Vector2(n.position.x - q[0], n.position.z - q[1])
			if absf(d.x) - q[2] > (5.0 if tall and d.x > 0 else 0.9) or absf(d.y) - q[3] > (6.6 if tall and d.y > 0 else 0.6): continue
			_unblock(p, n)
			p._trees.erase(n)
			for id: String in p.things.keys():
				if p.things[id].node == n: p.things.erase(id)
			n.free()
			break
	_wanted.clear()


static func _lay(p: Place, kind: String, x: float, z: float, wide: float, o := {}, use_ := {}, turn := 0.0, deep := 1.0) -> void:
	_room(x, z, wide, deep)
	p.put(kind, x, z, turn, o, use_)


static func _look(id: String, name_: String, more := {}) -> Dictionary: return {"id": id, "name": name_, "look": SAYS[id][0]}.merged(more)


static func _noodle(p: Place) -> void:
	var z := edge("n")
	var at := Streets.corner(N)
	p.ground(at.x + 2, at.y + 2, 10, 12, Places.WALK, 14)
	for q: Array in [[0.9, 3.0, 3], [13.0, 3.4, 5], [1.0, 9.6, 1], [13.1, 9.8, 6]]: p.put("tree", at.x + q[0], at.y + q[1], 0, {"n": q[2], "s": 0.75})
	for x: float in [3.2, 10.8]: p.put("bench", at.x + x, at.y + 11.6, 180)
	for s: Array in CORD.slice(4): _room(s[0], z + s[1], 2.4)
	_lay(p, "nk_hop", 71.0, z + 4.9, 20.0, {}, {"free": true})
	p.put("nk_mark", 62.0, z + 5.0, 0, {}, _look("nk_hop", "Hopscotch", {"free": true, "reach": 1.1}))
	p.put("nk_mark", 80.0, z + 5.0, 0, {}, _look("nk_hop2", "The end of the hopscotch", {"free": true, "reach": 1.1}))
	_lay(p, "nk_house", 77.0, z + 7.4, 5.2, {}, _look("nk_house", "A long doghouse", {"reach": 2.0}))
	for i in 16: _lay(p, "picket", 84.5 + i, z + 9.0, 1.0)
	p.put("nk_scarf", 92.0, z + 9.0, 0, {}, {"free": true})
	p.put("nk_mark", 91.0, z + 8.6, 0, {}, _look("nk_scarf", "A scarf", {"free": true, "reach": 1.6}))
	_lay(p, "nk_bench", 109.0, z + 8.2, 8.4, {}, _look("nk_bench", "A bench", {"reach": 2.4}), 180)
	for i in RHYME.size(): _lay(p, "sign", -5.0 - i * 6.6, z + 7.6, 2.0, {"t": RHYME[i], "w": 1.7 if i < 6 else 2.3, "h": 0.66, "y": 0.45, "px": 0.2, "c": "a8402e"}, _look("nk_rhyme%d" % i, "A sign", {"reach": 1.6}))
	_lay(p, "nk_snail", -53.6, z + 7.8, 0.6, {}, _look("nk_snail", "A snail", {"reach": 1.0}), 90)


static func _pickle(p: Place) -> void:
	var z := edge("p")
	var at := Streets.corner(P)
	p.ground(at.x + 5, at.y + 4, 4, 10, Color("8a7a5a"), 12)
	for q: Array in [[1.0, 2.0, 2], [12.8, 2.2, 4], [0.9, 8.4, 0]]: p.put("tree", at.x + q[0], at.y + q[1], 0, {"n": q[2], "s": 0.75})
	p.put("bench", at.x + 11.2, at.y + 7.6, 0)
	p.put("nk_stand", at.x + 4.0, at.y + 8.0, 0, {}, _look("nk_stand", "An empty shelf"))
	_lay(p, "nk_birds", 14.0, z + 8.6, 4.4, {}, _look("nk_birds", "Flamingos", {"reach": 2.1}))
	_lay(p, "nk_paint", -2.0, z + 8.9, 4.2, {}, _look("nk_paint", "A painted deck", {"reach": 2.5, "free": true}), 0, 3.0)
	p.block(Vector3(-2.0, 0, z + 8.9), Vector3(0.5, 1, 0.5)) # the stool, and the sign
	p.block(Vector3(-0.25, 0, z + 10.2), Vector3(0.6, 1, 0.2))
	_lay(p, "couch", 73.1, z + 7.6, 5.0, {"c": "8a5a7a"}, {"id": "nk_couch", "name": "The couch", "look": "It's a nice couch. It's got a very good view of two houses it isn't in.", "reach": 1.2})
	_lay(p, "nk_mower", 66.0, z + 9.0, 5.4, {}, _look("nk_mower", "A lawn mower", {"reach": 2.5, "free": true}), 0, 3.4)
	p.block(Vector3(66.0, 0, z + 9.0), Vector3(0.25, 1, 0.25)) # the post, and the mower, but not the grass
	p.block(Vector3(67.2, 0, z + 9.6), Vector3(0.7, 1, 0.9))
	_room(99.8, z + 7.6, 6.0)
	p.put("lawnchair", 99.0, z + 7.7, 180)
	_lay(p, "nk_half", 115.0, z + 8.6, 1.4, {}, {"id": "nk_half", "name": "Something small, by a stump", "look": "It's a front door. It's as big as a playing card.", "reach": 1.2}, 40)
	_lay(p, "nk_gate", -20.0, z + 8.2, 2.4, {}, _look("nk_gate", "A gate", {"reach": 1.7}), 0, 2.6)
	_lay(p, "nk_saw", -9.6, z + 8.6, 4.4, {}, _look("nk_saw", "A seesaw", {"reach": 2.2}))


# ================================================================ what changes, and who's about

static func people(p: Place) -> void:
	if p.key != "pudding" or not Streets.out(P): return
	_changed(p)
	_clear()
	if p != _in: _awake = false
	_in = p
	if G.hero != "Norb" or G.special != "": return
	_due = WALKERS.keys() + STANDERS.keys()
	if _awake: # he's standing there
		while not _due.is_empty(): _bring(p, _due.pop_back())


## The same thing in the same place, looking the way it does by now. What's only there to be looked at from a distance is kept to
## one side, so that nothing offers him the button for it.
static func _swap(p: Place, id: String, kind: String, x: float, z: float, o: Dictionary, use_: Dictionary, turn := 0.0) -> void:
	var big := big_things(p)
	if big.has(id) and big[id].as != o: p.things[id] = big[id]
	if big.has(id) and not p.things.has(id): return
	if p.things.has(id):
		if p.things[id].get("as", {}) == o: return
		var n: Node3D = p.things[id].node
		_unblock(p, n)
		p.things.erase(id)
		n.queue_free()
	p.put(kind, x, z, turn, o, use_.merged({"id": id}))
	p.things[id]["as"] = o
	if use_.get("reach", 1.0) == 0.0:
		big[id] = p.things[id]
		p.things.erase(id)


static func big_things(p: Place) -> Dictionary:
	if not p.has_meta("noodle"): p.set_meta("noodle", {})
	return p.get_meta("noodle")


static func _changed(p: Place) -> void:
	var z := edge("n")
	var at := Streets.corner(N)
	var on := num("lit")
	_swap(p, "nk_noodle", "nk_noodle", at.x + 7, at.y + 7, {"lit": on}, {"name": "The noodle", "reach": 0.0})
	_swap(p, "nk_sign", "sign", at.x + 7, at.y + 11.8, {"t": "WORLD'S SECOND\nLONGEST NOODLE", "w": 3.0, "h": 0.9, "y": 0.7, "px": 0.27, "c": "8a3a2a", "lit": on}, {"name": "The noodle's sign", "reach": 1.9})
	var i := 0
	for part: Array in [[0, 7], [6, 11], [10, 15], [14, 19]]: # in four, so that it needn't all be drawn at once
		_swap(p, "nk_run%d" % i, "nk_cord", 0.0, z, {"from": part[0], "to": part[1], "lit": on}, {"name": "The cord", "free": true, "reach": 0.0})
		i += 1
	for q: Array in [["nk_cord", 62.4, 7.5], ["nk_cord1", 40.4, 8.0], ["nk_cord2", 13.0, 8.9]]:
		if not p.things.has(q[0]): p.put("nk_mark", q[1], z + q[2], 0, {}, {"id": q[0], "name": "An orange cord", "free": true, "reach": 1.0, "look": SAYS.nk_cord[0]})
	_swap(p, "nk_snag0", "nk_gnome", 45.6, z + 8.5, {"n": num("un0")}, {"name": "A gnome" if num("un0") else "A gnome, all wound up", "reach": 1.3})
	_swap(p, "nk_snag1", "nk_bow", 34.4, z + 8.7, {"n": num("un1")}, {"name": "A bench" if num("un1") else "A bench, with a bow on", "reach": 1.5}, 180)
	_swap(p, "nk_goodbye", "car", 22.0 + num("un2") * 0.5, z + 8.0, {"c": "9a8a5a"}, {"name": "Stan's car", "reach": 0.0}, 90)
	if not p.things.has("nk_snag2"): p.put("nk_mark", 20.4, z + 9.1, 0, {}, {"id": "nk_snag2", "name": "The back wheel", "free": true, "reach": 1.15})
	_swap(p, "nk_plug", "nk_plug", 5.2, z + 8.2, {"in": on}, {"name": "The other end", "reach": 1.3})
	z = edge("p")
	at = Streets.corner(P)
	_swap(p, "nk_crank", "nk_crank", at.x + 7, at.y + 6.5, {}, {"name": "A crank", "reach": 1.6})
	_swap(p, "nk_bill", "sign", at.x + 2.6, at.y + 11.8, {"t": "GRAND OPENING\nSATURDAY", "w": 2.6, "h": 0.9, "y": 0.7, "px": 0.27, "c": "4a6a3a", "face": num("face")}, {"name": "A poster for something", "reach": 1.7})
	_swap(p, "nk_pickle", "nk_pickle", at.x + 7, at.y + 6.5, {}, {"name": "The balloon", "free": true, "reach": 0.0, "y": 12.6})
	big_things(p).nk_pickle.node.rotation.y = deg_to_rad(45 if num("face") else 225)
	_swap(p, "nk_jar", "nk_jar", 101.6, z + 7.6, {"open": num("jar")}, {"name": "THE JAR", "reach": 1.2})
	_swap(p, "nk_parcel", "nk_parcel", 114.2 if num("gave") else 114.21, z + 8.5, {"here": num("gave")}, {"name": "The parcel", "reach": 0.0})


static func _clear() -> void:
	for who: String in crew.keys(): _drop(who)
	crew.clear()


static func _drop(who: String) -> void:
	var c: Dictionary = crew[who]
	if is_instance_valid(c.p): _last[who] = c.p.position
	for n: Variant in c.bits:
		if is_instance_valid(n): n.queue_free()
	crew.erase(who)


static func _bring(p: Place, who: String) -> void:
	if WALKERS.has(who):
		var w: Array = WALKERS[who]
		if dark() and not w[5]: return
		var from: Vector3 = _last.get(who, Vector3(lerpf(w[1], w[2], 0.35 if who in ["Herb", "Ned"] else 0.6), 0, edge(w[0]) + w[3]))
		var q := p.person(who, from.x, from.z, 90)
		var c := {"p": q, "to": 1.0 if hash(who) % 2 else -1.0, "wait": 0.0, "said": 6.0, "trail": [], "bits": []}
		crew[who] = c
		_carry(p, who, c)
	else:
		var s: Array = STANDERS[who]
		var night: bool = dark() and s[5] != s[4]
		var x: float = s[1]
		if night: x = 72.7 if who == "Gene" else 73.5 # on it
		var q := p.person(who, x, edge(s[0]) + s[2] + (0.32 if night else 0.0), 0.0 if night else s[3], s[5] if night else s[4])
		crew[who] = {"p": q, "said": 4.0, "night": dark(), "bits": []}


## The dog, the list, the parcel and the bucket.
static func _carry(p: Place, who: String, c: Dictionary) -> void:
	var q: Person = c.p
	match who:
		"Herb":
			for i in 15:
				var n := Kit.prop("nk_dog", {"part": "head" if i == 0 else "tail" if i == 14 else "legs" if i in [2, 12] else "body"})
				p.add_child(n)
				c.bits.append(n)
			var n := Kit.prop("nk_leash", {})
			p.add_child(n)
			c.bits.append(n)
		"Cora":
			for i in 22:
				var n := Kit.prop("nk_list", {"n": i % 4})
				p.add_child(n)
				c.bits.append(n)
			var n := Kit.prop("nk_list", {"n": 9})
			n.position = Vector3(0.32, 0.62, 0.16)
			q.add_child(n)
		"Ned":
			if num("gave") == 0:
				q.pose = "hold"
				var n := Kit.prop("nk_parcel", {"here": 1})
				n.position = Vector3(0, 0.88, 0.44)
				q.add_child(n)
		"Lyman":
			var n := Kit.prop("nk_bucket", {})
			n.position = Vector3(0, -0.36, 0.05)
			q._shin[1].add_child(n)
	_follow(c, who)


## A row of things that go where he's been, a little later.
static func _follow(c: Dictionary, who: String) -> void:
	if who not in ["Herb", "Cora"]: return
	var at: Vector3 = c.p.position
	var t: Array = c.trail
	if t.is_empty(): # as if he'd come along the sidewalk
		for i in 64: t.append(at - Vector3(c.to * i * 0.1, 0, 0))
	while at.distance_to(t[0]) > 0.1:
		t.push_front((t[0] as Vector3).move_toward(at, 0.1))
		if t.size() > 64: t.pop_back()
	var n := 15 if who == "Herb" else 22
	var first := 1.0 if who == "Herb" else 0.35
	var step := 0.27 if who == "Herb" else 0.24
	for i in n:
		var b: Node3D = c.bits[i]
		var k := (first + i * step - at.distance_to(t[0])) / 0.1
		var a := clampi(floori(k), 0, t.size() - 2)
		var pos: Vector3 = (t[a] as Vector3).lerp(t[a + 1], clampf(k - a, 0.0, 1.0))
		var way: Vector3 = t[maxi(a - 1, 0)] - t[mini(a + 2, t.size() - 1)]
		b.position = pos
		if way.length() > 0.01: b.rotation.y = atan2(way.x, way.z)
		b.visible = c.p.visible
	if who == "Herb":
		var leash: Node3D = c.bits[n]
		var a: Vector3 = at + Vector3(0, 0.8, 0)
		var b: Vector3 = c.bits[0].position + Vector3(0, 0.36, 0)
		leash.position = a
		leash.scale = Vector3(1, 1, a.distance_to(b))
		leash.rotation = Vector3(-asin(clampf((b - a).normalized().y, -1.0, 1.0)), atan2(b.x - a.x, b.z - a.z), 0)
		leash.visible = c.p.visible


## Nobody moves a muscle while he's in another part of town.
static func _rest(awake: bool) -> void:
	if awake == _awake: return
	_awake = awake
	for who: String in crew:
		var p: Variant = crew[who].p
		if is_instance_valid(p): p.process_mode = Node.PROCESS_MODE_INHERIT if awake else Node.PROCESS_MODE_DISABLED


static func tick(g: Game, dt: float) -> void:
	if _in == null or g.place != _in or crew.is_empty() and _due.is_empty(): return
	var me := g.norb.position
	var near := me.z > edge("n") - 34.0 and me.z < edge("p") + 34.0
	_rest(near)
	if not near: return
	if not _due.is_empty():
		_bring(_in, _due.pop_back())
		return
	_t += dt
	_hang(g, dt, me)
	_next -= dt
	if _next <= 0.0:
		_next = 2.0
		_change_over(g, me)
	for who: String in crew: _stroll(g, who, crew[who], dt, me)


## The pickle's on a rope. It bobs, and once it's been let round, it likes to look at people.
static func _hang(_g: Game, dt: float, me: Vector3) -> void:
	var n: Node3D = big_things(_in).nk_pickle.node
	n.position.y = 12.6 + sin(_t * 0.7) * 0.16
	n.rotation.z = sin(_t * 0.5) * 0.04
	if num("face"): n.rotation.y = lerp_angle(n.rotation.y, atan2(me.x - n.position.x, me.z - n.position.z), 1.0 - exp(-dt * 0.5))


## Some of them go in at night. Nobody sees them do it.
static func _change_over(g: Game, me: Vector3) -> void:
	for who: String in WALKERS.keys() + STANDERS.keys():
		var here := crew.has(who)
		var out: bool = not dark() or STANDERS.has(who) or WALKERS[who][5]
		if here and not is_instance_valid(crew[who].p): return # somebody's cleared the place
		if here and (not out or STANDERS.has(who) and crew[who].night != dark() and STANDERS[who][4] != STANDERS[who][5]):
			if crew[who].p.position.distance_to(me) < 21.0: continue
			_drop(who)
			g.place.drop(who)
			here = false
		if not here and out:
			var from: Vector3 = _last.get(who, Vector3.INF)
			if from != Vector3.INF and from.distance_to(me) < 21.0: continue
			_bring(g.place, who)


static func _stroll(g: Game, who: String, c: Dictionary, dt: float, me: Vector3) -> void:
	if not is_instance_valid(c.p): return
	var p: Person = c.p
	var far := p.position.distance_to(me)
	c.said = maxf(0.0, c.said - dt)
	if far < 3.2 and c.said <= 0.0 and g.busy == 0 and not g.robot and g.guards.is_empty() and g.norb.talking <= 0.0:
		c.said = randf_range(16.0, 34.0)
		g.bark(Fresh.of(PASSING[who]), p)
	if not WALKERS.has(who): return
	_follow(c, who)
	var w: Array = WALKERS[who]
	var ahead: float = (me.x - p.position.x) * c.to
	c.wait = maxf(0.0, c.wait - dt)
	if c.wait > 0.0 or g.busy > 0 and far < 3.0 or absf(me.z - p.position.z) < 0.6 and ahead > 0.0 and ahead < 1.0:
		p.speed = 0.0
		return
	# there on one side of the sidewalk, and back on the other
	var line: float = edge(w[0]) + w[3] + SWING * c.to
	var d := Vector3(c.to, 0, clampf((line - p.position.z) * 1.5, -0.8, 0.8)).normalized()
	p.position += d * w[4] * dt
	p.speed = w[4]
	p.set_meta("out", true)
	p.turn(atan2(d.x, d.z))
	if c.to > 0 and p.position.x > w[2] or c.to < 0 and p.position.x < w[1]:
		c.to = -c.to
		c.wait = randf_range(1.0, 4.0)


# ================================================================ what he can do

static func verb(id: String) -> String:
	match id:
		"nk_sign", "nk_bill", "nk_gate": return "Read the sign"
		"nk_cord", "nk_cord1", "nk_cord2": return "Look at the cord"
		"nk_snag0": return "Say hello to the gnome" if num("un0") else "Unwind it"
		"nk_snag1": return "Sit down" if num("un1") else "Untie the bow"
		"nk_snag2": return "Look at the wheel"
		"nk_plug": return "Admire it" if num("lit") else "Plug it in"
		"nk_crank": return "Turn the crank"
		"nk_jar": return "Have a pickle" if num("jar") else "Have a turn"
		"nk_half": return "Look closer"
		"nk_bench", "nk_couch": return "Sit down"
		"nk_hop": return "Hop"
	return "Read the sign" if id.begins_with("nk_rhyme") else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("@"):
		if not crew.has(id.substr(1)): return false
		await _chat(g, id.substr(1))
		return true
	if not id.begins_with("nk_"): return false
	var n := num("n_" + id)
	put("n_" + id, n + 1)
	match id:
		"nk_sign": _say(g, "nk_sign2" if num("lit") else id, n)
		"nk_bill": _say(g, "nk_bill2" if num("face") else id, n)
		"nk_cord", "nk_cord1", "nk_cord2":
			if num("lit"): g.bark(["It's warm. It's humming. It's got a job.", "All the bulbs are on. The whole STREET'S got a string of lights now. Nobody's asked who did it. I'm available."][n % 2])
			else: _say(g, "nk_cord", n)
		"nk_snag0": await _gnome(g, n)
		"nk_snag1": await _bow(g, n)
		"nk_snag2": _wheel(g, n)
		"nk_plug": await _plug(g, n)
		"nk_crank": await _crank(g, n)
		"nk_jar": await _jar(g, n)
		"nk_half": await _half(g, n)
		"nk_couch":
			g.bark(["I sat down. They picked it up. I went left. Then I went right. I got off.", "It's a nice couch. It's got a very good view of two houses it isn't in."][n % 2])
		_:
			if not SAYS.has(id): return false
			_say(g, id, n)
	return true


static func _say(g: Game, id: String, n: int) -> void: g.bark(SAYS[id][n % SAYS[id].size()])


## What somebody says next. After the last one they go on with the last two, turn about.
static func _next_of(key: String, who: String) -> Array:
	var l: Array = TALKS[key]
	var n := num("t_" + who)
	put("t_" + who, n + 1)
	return l[n] if n < l.size() else l[l.size() - 2 + (n - l.size()) % 2]


static func _chat(g: Game, who: String) -> void:
	var p: Person = g.place.folk[who]
	p.speed = 0.0
	if p.pose != "sit": p.face_to(g.norb.position)
	G.nerve = maxf(0.0, G.nerve - 0.02 * Traits.people())
	var lead: String = SHARE.get(who, who)
	if lead == "Stan" and num("un2") == 0 and num("n_nk_snag2") > 0: await _welp(g)
	elif who == "Ned" and num("gave") == 0 and num("half"): await _deliver(g)
	else:
		var key := lead
		if lead == "Connie" and num("jar") or lead == "Ned" and num("gave"): key += ", after"
		if lead == "Gene" and p.pose == "sit": key += ", at night"
		await g.talk(_next_of(key, key))
	if crew.has(who) and is_instance_valid(p):
		crew[who].said = 14.0
		if STANDERS.has(who) and p.pose != "sit": p.turn(deg_to_rad(STANDERS[who][3]))


# ---------------------------------------------------------------- the cord

## One of the three things it's caught on isn't, any more.
static func _loose(g: Game, i: int) -> void:
	put("un%d" % i, 1)
	Sound.play("whoosh", -6.0)
	_changed(g.place)
	var k := caught_on()
	g.ui.toast("The cord's got some slack", ["It's not caught on anything now. It'd reach.", "It's still caught on one more thing.", "It's still caught on two more things."][k], Color("ffa050"))
	G.save()


static func _gnome(g: Game, n: int) -> void:
	if num("un0"):
		g.bark(["He's stretching. He's not. But he WANTS to.", "I said, \"At ease.\" He's FINALLY at ease."][n % 2])
		return
	await g.talk([["Norb", "The cord goes around the gnome. It goes around him fourteen times."], ["Norb", "He hasn't said a WORD about it. That's discipline."], ["Norb", "Hold still, soldier. Fourteen. Thirteen. ...Excuse me. Twelve."]])
	_loose(g, 0)


static func _bow(g: Game, n: int) -> void:
	if num("un1"):
		Sound.play("creak", -8.0)
		G.nerve = 0.0
		g.bark(["It's an ordinary bench now. It's a relief. For both of us.", "I saved the bow. In my head. It was a very good bow."][n % 2])
		return
	await g.talk([["Norb", "Somebody's tied the cord around the bench. In a bow."], ["Norb", "It's a really good bow. They've done the ENDS and everything."], ["Norb", "...Happy birthday to me."]])
	_loose(g, 1)


static func _wheel(g: Game, n: int) -> void:
	if num("un2"): g.bark(["It rolled a foot. It's the furthest he's gotten since Easter.", "He's nearly at the next house. Give it a year."][n % 2])
	else: g.bark(["The car's parked on the cord. It's on it by a foot. He's saying goodbye. So he'll be moving any minute. ...I'll go and ask.", "They're still going. Somebody's got to END this. Somebody's got to say the word."][mini(n, 1)])


static func _welp(g: Game) -> void:
	await g.talk([["Stan", "Well, I'd better let you go."], ["Wilma", "No, no. I'd better let YOU go."]])
	g.lock()
	var i := await g.ask(["Slap your knees, and say \"WELP\"", "\"Do you HAVE to go?\"", "\"Is that the TIME?\""])
	g.hush()
	g.loose()
	if i == 1:
		await g.talk([["Stan", "Well. If you insist."], ["Wilma", "I'll put some coffee on."], ["Norb", "I've made it worse."]])
		return
	if i == 2:
		await g.talk([["Stan", "It's a quarter till."], ["Norb", "A quarter till what?"], ["Stan", "Oh, all of it."]])
		return
	await _said_it(g)


static func _said_it(g: Game) -> void:
	await g.talk([["Norb", "My mother can do this. I've only ever watched."], ["Norb", "..."]])
	Sound.play("thump")
	await g.talk([["Norb", "WELP."], ["Wilma", "..."], ["Stan", "..."], ["Stan", "He's right. WELP. I'm going. Look at me go."]])
	Sound.play("whir")
	_loose(g, 2)
	await g.talk([["Stan", "...Oh! Before I forget."], ["Wilma", "I KNEW there was something."], ["Norb", "It went one foot."], ["Norb", "I'll take it. A foot's TWELVE of what I need."]])


static func _plug(g: Game, n: int) -> void:
	if num("lit"):
		g.bark(["It's in. It's STAYING in. I've put a sign on it. The sign's a look.", "I plugged in a noodle. They can put that on my hat."][n % 2])
		return
	var k := caught_on()
	if k > 0:
		if n == 0: await g.talk([["Norb", "This is it. This is the OTHER END. There's the socket, on the post. There's the plug."], ["Norb", "...It doesn't reach."], ["Norb", "It comes all the way down the street, and it's an INCH SHORT."]])
		g.bark(["", "I pulled. One thing's still pulling back. I'll have to walk along it.", "I pulled. It's caught on something. It's caught on TWO somethings, back along the street.", "I pulled. It's caught on something, back along the street. It's caught in THREE places. That's not bad luck. That's a street."][k])
		return
	await g.talk([["Norb", "It reaches. It reaches with an inch to spare."], ["Norb", "Stand back, everybody."], ["Norb", "...There's nobody here. I'll stand back myself."]])
	g.lock()
	Sound.play("clunk")
	put("lit", 1)
	_changed(g.place)
	var at: Vector3 = big_things(g.place).nk_noodle.at
	g.cam(at + Vector3(0, 6.5, 0), 22.0)
	Sound.play("chime")
	await g.wait(2.4)
	await g.talk([["Norb", "...It's a noodle."], ["Norb", "It's been up there in the dark this whole time. It only needed an inch."]])
	g.cam_back()
	g.loose()
	Purse.earn(g, 40, "It was taped under the socket. \"FOR WHOEVER GETS AROUND TO IT.\"")
	G.save()


# ---------------------------------------------------------------- the jar

static func _jar(g: Game, n: int) -> void:
	if num("jar"):
		Sound.play("munch")
		G.nerve = 0.0
		g.bark(["It's a 1991. You can taste the effort.", "Crunchy. After all that. That's a pickle with character.", "They've all come by for one. There's a LINE some days. There's always one left."][n % 3])
		return
	if n == 0: await g.talk([["Norb", "It's a jar of pickles. There's a card. \"THE JAR. STUCK SINCE 1991. GOOD LUCK.\""], ["Norb", "There's tooth marks. There's a dent from a BOWLING BALL."]])
	g.lock()
	var i := await g.ask(WAYS)
	g.hush()
	g.loose()
	match i:
		0: await g.talk([["Norb", "Nnnnnnngh."], ["Norb", "My HAT moved. The lid didn't."]])
		1: await g.talk([["Norb", "You're a very good jar. You've made your point."], ["Norb", "...It's thinking about it."]])
		2: await _open(g)


static func _open(g: Game) -> void:
	var her := g.place.folk.has("Connie")
	await g.talk([["Norb", "Everybody's gone left. \"Lefty loosey.\" Who BENEFITS from that?"], ["Norb", "So I'm going right."]])
	Sound.play("pop")
	put("jar", 1)
	_changed(g.place)
	await g.talk([["Norb", "..."]] + ([["Connie", "..."]] if her else []) + [["Norb", "The lid's on backwards. The whole street's been TIGHTENING it."], ["Norb", "There's a card in it, in a sandwich bag. \"THE CRANK GOES THE WRONG WAY, TOO. SORRY.\""], ["Norb", "And there's a key."]]
		+ ([["Connie", "Oh, that's my... That's somebody's key. I'll look after it."], ["Norb", "Is it for your house?"], ["Connie", "It might be. I'll go and check. In a minute. I don't want to look eager."]] if her else []))
	Purse.earn(g, 40, "Everybody who had a turn put a dollar in the pot. Forty of them had a turn.")
	G.save()


static func _crank(g: Game, n: int) -> void:
	if num("face"):
		Sound.play("whir", -8.0)
		g.bark(["I gave it half a turn. He nodded.", "Around it goes. The wrong way. It's the only thing in town that agrees with me."][n % 2])
		return
	if num("jar") == 0:
		Sound.play("locked")
		g.bark(["It's a crank. It's for the balloon. It won't turn. There's a tag. \"INSTRUCTIONS: IN THE JAR.\"", "I leaned on it. It leaned back. I'd need the instructions. They're in a JAR, it says."][n % 2])
		return
	await g.talk([["Norb", "The WRONG way. All right."], ["Norb", "...It's going."]])
	g.lock()
	Sound.play("whir")
	put("face", 1)
	_changed(g.place)
	var b: Node3D = big_things(g.place).nk_pickle.node
	b.rotation.y = deg_to_rad(225)
	g.cam(b.position - Vector3(0, 3.0, 0), 17.0)
	var t := g.create_tween()
	t.tween_property(b, "rotation:y", deg_to_rad(405), 0.1 if g.robot else 3.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await t.finished
	Sound.play("cheer", -8.0)
	await g.talk([["Norb", "It's got a face."], ["Norb", "It's been smiling at the trees. Since 1991."]])
	g.cam_back()
	g.loose()
	g.ui.toast("The other side of the pickle", "The whole street can see it now.", Color("a8e07a"))
	_changed(g.place)
	G.save()


# ---------------------------------------------------------------- forty one and a half

static func _half(g: Game, n: int) -> void:
	if num("gave"):
		if num("tip") == 0:
			put("tip", 1)
			await g.talk([["Norb", "The box has gone in. I don't know how. The door's the size of a playing card."], ["Norb", "They've left something on the mat. It's folded up very small."]])
			Purse.earn(g, 15, "\"FOR THE MAN WHO LOOKED DOWN.\" He needed his glasses to read it.")
			G.save()
			return
		g.bark(["There's a light on. There's a tiny radio. It's the BALL GAME.", "I knocked with one finger. Somebody turned the radio down. We're all being very polite."][n % 2])
		return
	if num("half") == 0:
		put("half", 1)
		await g.talk([["Norb", "It's a front door. It's as big as a playing card."], ["Norb", "It's got a mat. It's got a mailbox. It's got a number."], ["Norb", "\"41½.\""]])
		G.save()
		return
	g.bark(["Forty one and a half. Somebody ought to be told. Somebody with a box.", "The doorstep's been swept. With what, an eyelash?"][n % 2])


static func _deliver(g: Game) -> void:
	await g.talk([["Norb", "Forty one and a half. It's down by the stump. At the end."], ["Ned", "There's no house by the stump."], ["Norb", "Look down."], ["Ned", "..."], ["Ned", "I've walked past that four thousand times."], ["Ned", "I said good morning to it. I thought it was a mushroom."]])
	put("gave", 1)
	put("t_Ned, after", 0)
	Sound.play("item")
	_drop("Ned")
	_last.erase("Ned")
	g.place.drop("Ned")
	_changed(g.place)
	g.ui.toast("Delivered", "It only took since April.", Color("d8b888"))
	G.save()


# ================================================================ the robot

## One thing used, and he has to be able to walk away from it afterwards.
static func _tried(g: Game, id: String) -> void:
	var was := g.busy
	await g.story.use(id)
	if g.busy != was: push_error("ROBOT FAILED: he can't move after \"%s\" (%d, and it was %d)" % [id, g.busy, was])


static func robot(g: Game) -> void:
	if not Streets.out(P): return print("Noodle Street isn't out yet")
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: Noodle Street, " + t)
	var s := g.story
	box().clear()
	_last.clear()
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	for lot: String in HEARD:
		if not Streets.LOTS.has(lot): bad.call("there's no %s" % lot)
	for who: String in TALKS:
		for l: Array in TALKS[who]:
			for q: Array in l:
				if q[1].length() > 150: bad.call("too much to say: " + q[1])
	for id: String in SAYS:
		if id.right(1) != "2" and p.things.has(id) and p.path(g.norb.position, p.things[id].at).is_empty(): bad.call("can't walk to %s" % id)
	if not crew.is_empty(): bad.call("they're out, and he's across town")
	_all_out(g)
	for q: Array in p.get_meta("lf_bays", []):
		if absf(q[1] - edge("n") - 5.0) < 1.0 and q[0] > -66.0 and q[0] < 120.0 or absf(q[1] - edge("p") - 5.0) < 1.0 and q[0] > -24.0 and q[0] < 120.0: bad.call("there's a parking space at %s" % [q])
	for q: Array in [["the mower", 67.2, 9.6], ["the chair", 99.0, 7.7], ["the stool", -2.0, 8.9]]:
		if not p.hits(Vector3(q[1], 0, edge("p") + q[2]), 0.2): bad.call("he walks through %s" % q[0])
	if p.path(g.norb.position, p.nearest_free(p.folk.Connie.position)).is_empty(): bad.call("he can't get to Connie")
	# there and back again, and nobody walks through anything
	for who: String in WALKERS:
		if not crew.has(who): bad.call("%s isn't out" % who); continue
		var w: Array = WALKERS[who]
		for to: float in [-1.0, 1.0]:
			var x: float = w[1]
			while x < w[2]:
				if p.hits(Vector3(x, 0, edge(w[0]) + w[3] + SWING * to), 0.2): bad.call("%s walks into something at %.1f" % [who, x]); break
				x += 0.2
	g.norb.position = Vector3(66.0, 0, edge("n") + 5.0)
	var herb: Vector3 = crew.Herb.p.position
	for i in 4000: tick(g, 0.05)
	if crew.Herb.p.position.distance_to(herb) < 0.5 or absf(crew.Herb.p.position.z - edge("n") + 0.55) > 0.5: bad.call("Herb's at %s" % crew.Herb.p.position)
	var long: float = crew.Herb.bits[0].position.distance_to(crew.Herb.bits[14].position)
	if long > 4.2: bad.call("the dog's %.1f long" % long)
	# the cord
	await _tried(g, "nk_plug")
	if num("lit"): bad.call("it reached")
	for id: String in ["nk_snag0", "nk_snag1", "nk_snag2"]: await _tried(g, id)
	if caught_on() != 1: bad.call("it's caught on %d things" % caught_on())
	for i in 12:
		if num("un2") == 0: await _tried(g, "@Stan")
	if num("un2") == 0: await _said_it(g)
	await _tried(g, "nk_plug")
	if num("lit") == 0 or not medal("nk_noodle"): bad.call("it's still dark")
	# the jar, and the balloon
	await _tried(g, "nk_crank")
	if num("face"): bad.call("the crank turned by itself")
	for i in 12:
		if num("jar") == 0: await _tried(g, "nk_jar")
	if num("jar") == 0: await _open(g)
	await _tried(g, "nk_crank")
	if num("face") == 0 or not medal("nk_jar"): bad.call("it never turned around")
	# the parcel
	await _tried(g, "nk_half")
	await _tried(g, "@Ned")
	await _tried(g, "nk_half")
	if num("gave") == 0 or num("tip") == 0: bad.call("the parcel's still out")
	if crew.has("Ned"): bad.call("Ned's still carrying it")
	for who: String in crew.keys():
		for i in TALKS[SHARE.get(who, who)].size() + 2: await _tried(g, "@" + who)
	for id: String in p.things.keys():
		if id.begins_with("nk_") and s.usable(id):
			for i in 3: await _tried(g, id)
	# out of a save, and in the dark
	G.extra["noodle"] = JSON.parse_string(JSON.stringify(box()))
	g.set_hour(23.0, true)
	await g.go("pudding", "porch")
	_all_out(g)
	if num("lit") != 1 or p.things.nk_plug["as"].in != 1: bad.call("it's gone out again")
	if crew.has("Herb") or not crew.has("Lyman") or crew.Gene.p.pose != "sit": bad.call("the wrong people are out at night: %s" % [crew.keys()])
	await _tried(g, "@Gene")
	g.set_hour(9.0, true)
	g.norb.position = Vector3(20, 0, 100)
	_change_over(g, g.norb.position)
	if not crew.has("Herb") or crew.Gene.p.pose == "sit" or not crew.has("Ned"): bad.call("nobody's got up: %s" % [crew.keys()])
	print("Noodle Street and Pickle Street: %d out" % crew.size())


static func _all_out(g: Game) -> void:
	g.norb.position = Vector3(66.0, 0, edge("n") + 5.0)
	for i in 12: tick(g, 0.01)

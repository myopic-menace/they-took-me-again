class_name Wanderers
extends RefCounted
## The people who go to everything. Whichever weekend he's at, one or two of them are there as well, and each of them has something
## going on that carries on from where he left it, the way he pushed it. Who turns up, and where, is never the same twice.
## Extras.box("wanderers"): met {name: how many parts of theirs he's been in}, chose {name: [what he said each time]}, band, pins [place, ...].
## The file has to come after the weekends in the alphabet: some of them clear a place out before they fill it.

const KEEPS := ["wanderers"]
## Where they go, and what's not to be interrupted there.
const WHERE := {"concon": ["curb", "cc_", "ConCon"], "bd_realm": ["gate", "bd_", "the Realm"], "bd_rumble": ["door", "bdb_", "Robot Rumble"], "ry_hall": ["door", "ry_", "the Little Town"], "sw_lot": ["gate", "sw_", "the swap meet"], "tr_lodge": ["door", "tr_", "quiz night"], "dy_hill": ["gate", "dy_", "Gravy Hill"], "ca_inn": ["door", "ca_", "the Plumley Arms"], "mn_lot": ["gate", "mn_", "the line"]}
const NAMES := {"Alvin": "c8d8a0", "Gail": "9ad8e8", "Roz": "ff9ac0", "Maxine": "e8c890", "Paula": "ffb8a0", "Ralph": "a8c0e8", "Duncan": "d8d8e0", "Beryl": "e8d8ff", "Milo": "ffe070"}
const LOOKS := {
	"Alvin": {"skin": "e0b898", "hair": "8a7a6a", "hair_style": "ring", "top": "9a9a72", "coat": "b0a888", "legs": "5a5a62", "glasses": "4a4a4a", "belly": 0.4, "tall": 0.98},
	"Gail": {"skin": "d89a78", "hair": "c85a3a", "hair_style": "curlers", "top": "2a6a9a", "print": "ffffff", "legs": "f0ece0", "belly": 0.4, "tall": 0.94},
	"Roz": {"skin": "8a5c40", "hair": "d83a7a", "hair_style": "spike", "top": "26242a", "print": "ff5a9a", "legs": "2a2a3a", "tall": 1.02},
	"Maxine": {"skin": "c89070", "hair": "2a2022", "hair_style": "bun", "top": "d8c8a0", "tie": "8a3a4a", "legs": "4a4038", "glasses": "8a3a4a", "tall": 0.97},
	"Paula": {"skin": "ecc8b0", "hair": "b89a5a", "hair_style": "long", "top": "d8786a", "legs": "6a7a5a", "belly": 0.4, "tall": 0.92},
	"Ralph": {"skin": "e0b090", "hair": "9a9a9a", "beard": "tache", "top": "5a7ab0", "pat": 16, "legs": "b0a078", "hat": "bucket", "hat_c": "b0a078", "belly": 0.8, "tall": 1.0},
	"Duncan": {"skin": "e8c0a0", "hair": "3a2a20", "hair_style": "short", "top": "f0f0f4", "tie": "3a6ac8", "legs": "2a2a34", "badge": true, "tall": 1.06},
	"Beryl": {"skin": "6a4632", "hair": "e8e4e0", "hair_style": "short", "dress": "6a4a8a", "coat": "8a6ab0", "glasses": "ffd86a", "lanyard": "ffd86a", "belly": 0.5, "tall": 0.88},
	"Milo": {"skin": "d8a080", "hair": "4a3020", "hair_style": "short", "top": "f0c040", "print": "3a7ac8", "legs": "3a5a8a", "tall": 0.62}}
const HATS := [["wa_pins", "The Pin Hat", "Nine pins. It rattles when I think.", "won"]]
const MEDALS := {"wa_all": ["Oh, It's YOU Again", "I know EVERYBODY. At all of it. They all know my hat.", "See every weekend regular's story to the end."]}
const FACTS := [["@Alvin", "The most common color for a car is white, Alvin. It's also the most common color for a car to be when you can't FIND it."], ["@Gail", "The front of a boat's the bow. The back's the stern. The middle's where you say SORRY, Gail."], ["@Roz", "A bass is only a guitar that's calmed DOWN, Roz."],
	["@Maxine", "Four out of five people will say \"four out of five\", Maxine."], ["@Ralph", "North wasn't always at the top. On the old maps it was EAST. That's why it's called \"orienting\", Ralph."], ["@Duncan", "The cup holder was on wagons first, Duncan. It was called a LAP."],
	["@Beryl", "The safety pin was invented in an afternoon, Beryl. He sold it for four hundred dollars. He's still MAD about it."], ["@Milo", "If you're lost, stay where you are. If EVERYBODY'S lost, that's a parade, Milo."]]

## Each part of somebody's story: what's said, what he could say, and what happens. "was" is said first instead, going by what he picked the time before.
const TALES := {
	"Alvin": {"call": "Excuse me!", "parts": [
		{"hi": [["Alvin", "Excuse me. Have you seen a car?"], ["Norb", "I've seen LOTS of cars."], ["Alvin", "It's sort of a car color."]],
			"ask": ["Where did you LEAVE it?", "Cars don't get lost. They LEAVE"], "say": [
			[["Alvin", "By a tree."], ["Norb", "Which tree?"], ["Alvin", "A green one."], ["Norb", "...We're going to need more CHALK."]],
			[["Alvin", "You think it's left me?"], ["Norb", "Did you ever wash it?"], ["Alvin", "..."], ["Alvin", "When I find it, I'll wash it."]]]},
		{"was": [[["Alvin", "It's you! I've done the trees. All of them. It's not a tree thing."]], [["Alvin", "It's you! I've bought a sponge. For when it comes back."]]], "hi": [["Norb", "Then let's think like a CAR."]],
			"ask": ["What was IN it?", "What's it CALLED?"], "say": [
			[["Alvin", "A sandwich."], ["Norb", "What kind?"], ["Alvin", "Cheese. From March."], ["Norb", "Then follow the FLIES, Alvin."]],
			[["Alvin", "It doesn't have a name."], ["Norb", "That's why it won't COME."], ["Alvin", "...Deborah."], ["Norb", "Now SHOUT it."], ["Alvin", "DEBORAH!"], ["Norb", "Somebody waved. It's a start."]]]},
		{"was": [[["Alvin", "I found the sandwich. It was in my coat."]], [["Alvin", "Four Deborahs. All very nice. None of them a car."]]], "hi": [["Alvin", "And I've remembered something. I had it in 2011."], ["Norb", "You've been looking since 2011?"], ["Alvin", "No, no. I SOLD it in 2011."]],
			"ask": ["Then it isn't LOST", "Then it's MORE lost"], "say": [
			[["Alvin", "Then what have I been doing?"], ["Norb", "WALKING, Alvin. You look great."]],
			[["Norb", "Somebody else is driving it. To places you've never BEEN."], ["Alvin", "...I hope they're nice places."]]]},
		{"hi": [["Alvin", "I took the bus here."], ["Norb", "And?"], ["Alvin", "It was right where they said it would be. There's one every half hour. All day long. Right where you left them."], ["Norb", "It's a car that comes to YOU."], ["Alvin", "I'm never looking for anything again."], ["Alvin", "...Have you seen a hat? It's sort of a hat color."]]}],
		"after": [[["Alvin", "I've got a seat I like, on the bus. By the window."]], [["Alvin", "There was a car that looked like mine. I let it go."]], [["Alvin", "The driver calls me Al. I'm not even looking for him."]]]},
	"Gail": {"call": "NIGEL!", "parts": [
		{"hi": [["Gail", "NIGEL!"], ["Norb", "I'm not Nigel."], ["Gail", "Nigel, it's GAIL. From the BOAT."]],
			"ask": ["I've never BEEN on a boat", "...Hello, Gail"], "say": [
			[["Gail", "That's exactly what you said on the boat."]],
			[["Gail", "I KNEW it. You look terrible. You still owe me a kayak."], ["Norb", "I'll have it by FRIDAY."]]]},
		{"was": [[["Gail", "Nigel. I've decided to forgive you, for saying you're not Nigel."]], [["Gail", "Nigel. It's been Friday TWICE."]]], "hi": [["Norb", "Gail. We need to talk about this."]],
			"ask": ["What did Nigel DO?", "I've got the wrong FACE, Gail"], "say": [
			[["Gail", "You sang. At the captain."], ["Norb", "Was it good?"], ["Gail", "He cried, Nigel. He turned the boat around."]],
			[["Gail", "It's the right face. It's the hat that's new."], ["Norb", "This hat's ELEVEN."]]]},
		{"hi": [["Gail", "I've got something of yours. You left it on the boat."], ["Norb", "It's a harmonica."], ["Gail", "It's got your name on it."], ["Norb", "It's got NIGEL on it."]],
			"ask": ["I'll see that he GETS it", "...I'll look after it"], "say": [
			[["Gail", "That who gets it?"], ["Norb", "NIGEL."], ["Gail", "You've gone very deep, haven't you?"]],
			[["Gail", "Well, go on. Play something."], ["Norb", "HWEEEE."], ["Gail", "..."], ["Gail", "You're not Nigel."], ["Norb", "I've been SAYING."], ["Gail", "Nigel could PLAY."]]]},
		{"hi": [["Gail", "I met him! The real Nigel! In a bank!"], ["Gail", "He doesn't look a thing like you."], ["Norb", "Then WHY did you..."], ["Gail", "It's how you stand there. Like it's all just about to happen. He used to do that."]],
			"ask": ["What's he like NOW?", "Does he want his harmonica?"], "say": [
			[["Gail", "He sells boats."], ["Norb", "...He turned it AROUND."]],
			[["Gail", "He says to keep it. He says it was never his. It's always been yours."], ["Norb", "I'VE NEVER BEEN ON THE BOAT."]]]}],
		"after": [[["Gail", "Hello, Not Nigel."]], [["Gail", "Nigel says hi. He says he's heard a lot about you."]], [["Gail", "You'd love it, you know. The boat."], ["Norb", "I'd sing at the captain."], ["Gail", "I know you would."]]]},
	"Roz": {"call": "Hey, Hat!", "parts": [
		{"hi": [["Roz", "Hey, Hat. We need a name. There's three of us, and we've got one gig."], ["Norb", "When?"], ["Roz", "An hour ago."]],
			"ask": ["The Unexplained", "Norb And The Others", "Soup"], "band": true, "say": [
			[["Roz", "\"%s\". It's on the drum now. It's in marker."]], [["Roz", "\"%s\". Who's Norb? Doesn't matter. It's on the drum."]], [["Roz", "\"%s\". ...Yeah. YEAH. Hot, and there's bits in it."]]]},
		{"hi": [["Roz", "We played! As %s! To nine people!"], ["Norb", "NINE!"], ["Roz", "Four of them were us."], ["Norb", "There's THREE of you."], ["Roz", "Somebody got counted twice."]],
			"ask": ["What do you SOUND like?", "You need a LOGO"], "say": [
			[["Roz", "Like a fridge falling in love."], ["Norb", "I'd buy that. I'd buy it TWICE."]],
			[["Roz", "We've got one. It's the name, but it's on fire."], ["Norb", "On purpose?"], ["Roz", "It is now."]]]},
		{"hi": [["Roz", "%s are in trouble. The drummer wants to go slower. The singer wants to go home."]],
			"ask": ["Go SLOWER", "Go HOME"], "say": [
			[["Roz", "How slow?"], ["Norb", "Till they've got time to THINK about it."], ["Roz", "...Slow. Huh. We've got a guy who can do slow. We've been trying to FIRE him."]],
			[["Roz", "Like, quit?"], ["Norb", "No. Play it at HOME. In the basement. It's the best venue in the WORLD."], ["Roz", "...Her mom does sandwiches."]]]},
		{"was": [[["Roz", "The song's forty minutes long now. There's a man who comes and KNITS to it."]], [["Roz", "We do every Friday in her basement now. There's a list to get in. It's her mom's list."]]], "hi": [["Roz", "And we wrote one about you."], ["Norb", "What's it called?"], ["Roz", "\"Man In A Hat (He Explained It To Me)\"."], ["Norb", "How does it go?"], ["Roz", "It starts. And then it keeps starting."], ["Norb", "...That's my whole LIFE."]]}],
		"after": [[["Roz", "%s are number nine in the county."], ["Norb", "How many are there?"], ["Roz", "Nine."]], [["Roz", "We've got a T-shirt now. You have to share it."]], [["Roz", "Somebody asked for the hat song. Somebody who ISN'T her mom."]]]},
	"Maxine": {"call": "One question, sir?", "parts": [
		{"hi": [["Maxine", "Would you mind answering one question? \"On a scale of one to ten.\""], ["Norb", "What's the question?"], ["Maxine", "That's the question."]],
			"ask": ["Seven", "Which end's TEN?"], "say": [
			[["Maxine", "Everybody says seven."], ["Norb", "Then it's too LOW."]],
			[["Maxine", "...Nobody's ever asked. I'll have to call somebody."]]]},
		{"was": [[["Maxine", "You're my seven."]], [["Maxine", "I called somebody. They said it's whichever end you're standing at."]]], "hi": [["Maxine", "Next question. \"Would you say that you're the sort of person who'd say so?\""]],
			"ask": ["YES", "I'd rather not SAY"], "say": [
			[["Maxine", "Thank you. That's the first yes."], ["Norb", "I'm always the FIRST."]],
			[["Maxine", "I'll put that down as a yes."], ["Norb", "That's HOW they get you."]]]},
		{"hi": [["Maxine", "Last one. \"Who's asking?\""], ["Norb", "YOU are."], ["Maxine", "No, that's the question. I don't know, either. They come in an envelope."], ["Norb", "They ALWAYS come in an envelope."]],
			"ask": ["Follow the ENVELOPE", "Who reads the ANSWERS?"], "say": [
			[["Maxine", "I did. It's from me. I mailed it in 2015, and then I moved."], ["Norb", "You've been surveying for yourself?"], ["Maxine", "I wanted to know what people thought."]],
			[["Maxine", "Nobody. They go in a room."], ["Norb", "Whose room, Maxine?"], ["Maxine", "...It's my room."]]]},
		{"hi": [["Maxine", "The results are in. Nine hundred people. I've worked out the most ordinary man in the county."], ["Norb", "Poor guy."], ["Maxine", "It's you."]],
			"ask": ["Count it AGAIN", "...In EVERY way?"], "say": [
			[["Maxine", "I counted it four times. You're right in the middle of everything."], ["Norb", "The MIDDLE. So it all goes AROUND me."], ["Maxine", "That's one way to read it."]],
			[["Maxine", "Shoes. Sandwiches. Hours of sleep. But the hat's an outlier."], ["Norb", "The hat's an OUTLIER."], ["Maxine", "It's got its own page."]]]}],
		"after": [[["Maxine", "One question. \"Still?\""], ["Norb", "STILL."], ["Maxine", "Thank you."]], [["Maxine", "I've started a new one. It's only boxes. People love it."]], [["Maxine", "You've moved, you know. You're a six now. In a good way."]]]},
	"Paula": {"with": "Ralph", "call": "Ask HIM, then.", "parts": [
		{"hi": [["Paula", "Tell him."], ["Ralph", "Tell HER."], ["Norb", "Tell them what?"], ["Paula", "We've got one map."], ["Ralph", "And it's the right way UP."]],
			"ask": ["It's upside DOWN, Ralph", "There's no such thing as UP"], "say": [
			[["Paula", "HA."], ["Ralph", "I've driven four hundred miles on that map!"], ["Paula", "We live nine miles away, Ralph."]],
			[["Ralph", "See? HE gets it."], ["Paula", "Don't encourage him. He'll want you to sit with us."]]]},
		{"was": [[["Ralph", "It's the map police."]], [["Paula", "It's the man who's against UP."]]], "hi": [["Paula", "We're not speaking."], ["Ralph", "SHE'S not speaking."], ["Paula", "HE'S not speaking."]],
			"ask": ["What's it ABOUT?", "Good. It's nice and QUIET"], "say": [
			[["Paula", "I said, how's the soup? He said, \"it's fine\"."], ["Norb", "And WAS it?"], ["Paula", "It was my MOTHER'S soup."], ["Ralph", "It was fine!"]],
			[["Ralph", "...It is, isn't it?"], ["Paula", "It's kind of nice."], ["Ralph", "Are we speaking?"], ["Paula", "Don't ruin it."]]]},
		{"hi": [["Ralph", "It's our anniversary. Thirty years."], ["Paula", "Thirty ONE, Ralph."], ["Norb", "What did you get her?"], ["Ralph", "...This. This is it. We're in it."]],
			"ask": ["It's PERFECT", "Go and get her a CORN DOG"], "say": [
			[["Paula", "It's a Saturday, hon."], ["Ralph", "You like Saturdays."], ["Paula", "..."], ["Paula", "I do like Saturdays."]],
			[["Paula", "He's RUN. He hasn't run since the wedding."], ["Norb", "He's got TWO."], ["Paula", "He's got mustard on the MAP."]]]},
		{"hi": [["Paula", "We got a new map. It talks."], ["Ralph", "It says \"turn around when possible\"."], ["Paula", "It's been saying it since Tuesday."]],
			"ask": ["Then do what it SAYS", "Turn it OFF"], "say": [
			[["Paula", "We turned around. We went right back to where we first met."], ["Ralph", "It's a bank now."], ["Paula", "We had lunch in the bank."]],
			[["Ralph", "We turned it off, and we got lost."], ["Paula", "For three days. It's the best vacation we've ever had."], ["Ralph", "I've still got the map. It's got mustard on it."]]]}],
		"after": [[["Ralph", "Tell her she's right. I've got my mouth full."]], [["Paula", "We're not lost. We're EARLY."]], [["Paula", "Twenty eight years. Tell him."], ["Norb", "Thirty ONE, Ralph."], ["Ralph", "I KNOW."]]]},
	"Duncan": {"call": "Nice van. Is that your ride?", "parts": [
		{"hi": [["Duncan", "Came with the yellow one, did you? I'm Duncan. Weekends PLUS. We've got cup holders."]],
			"ask": ["How MANY?", "I ride with KIRAN"], "say": [
			[["Duncan", "One each."], ["Norb", "One each?"], ["Duncan", "You think about it."]],
			[["Duncan", "Loyal. I like it. We've got a card for that. There's a hole in it already."]]]},
		{"was": [[["Duncan", "You've been thinking about it."], ["Norb", "I've been thinking about it NIGHTS."]], [["Duncan", "It's the loyal guy."]]], "hi": [["Duncan", "Free trial. One seat. It RECLINES."]],
			"ask": ["How far BACK?", "Kiran's seat has got a spring in it"], "say": [
			[["Duncan", "All the way."], ["Norb", "Then I'd be lying DOWN, Duncan. In the back of a VAN. I've READ about that."]],
			[["Duncan", "That sounds awful."], ["Norb", "He's got a name. He's called Gary."]]]},
		{"hi": [["Duncan", "I don't get it. Twelve seats. Twelve cup holders. NOBODY. What's he got that I haven't?"]],
			"ask": ["He WAITS for you", "He's never on TIME"], "say": [
			[["Duncan", "Waits?"], ["Norb", "If you're late. He just sits there. He's got a BOOK."], ["Duncan", "...I leave at four. On the dot."], ["Norb", "That's the PLUS, Duncan. That's what's WRONG with it."]],
			[["Duncan", "And people LIKE that?"], ["Norb", "You get to see how things END."], ["Duncan", "...I've never seen how anything ends."]]]},
		{"hi": [["Duncan", "I've closed the company. I asked Kiran for a job."], ["Norb", "What did he say?"], ["Duncan", "He said, \"Sure, man, get in.\""], ["Duncan", "So now there's two of us, and one van. And Gary."], ["Norb", "Who gets Gary?"], ["Duncan", "We take turns."], ["Duncan", "I brought the cup holders."], ["Norb", "...One EACH."]]}],
		"after": [[["Duncan", "I waited for a man today. Twenty minutes. He CRIED."]], [["Duncan", "Gary's getting worse. I love him."]], [["Duncan", "I've got a book now. It's about vans."]]]},
	"Milo": {"call": "I'm not lost.", "parts": [
		{"hi": [["Milo", "I'm not lost."], ["Norb", "Who said you were?"], ["Milo", "My mom's lost. I know where I am."]],
			"ask": ["Let's find your MOM", "Stand still and YELL"], "say": [
			[["Milo", "She's over there. She's asking people if they've seen me."], ["Norb", "HAVE they?"], ["Milo", "You have."]],
			[["Milo", "MOOOOM!"], ["Norb", "MOOOOOM!"], ["Milo", "Yours won't hear you from here."], ["Norb", "You'd be SURPRISED."]]]},
		{"hi": [["Milo", "She's lost again."], ["Norb", "Where did you last see her?"], ["Milo", "She was holding my hand."]],
			"ask": ["She needs a WHISTLE", "Write your number ON her"], "say": [
			[["Milo", "She's got one. She blew it at a policeman."]],
			[["Milo", "I did. In pen. She was asleep."], ["Norb", "That's GOOD work."]]]},
		{"hi": [["Milo", "..."], ["Milo", "I AM lost. Today."], ["Norb", "Since when?"], ["Milo", "Since the big noise."]],
			"ask": ["Me too. Let's be lost TOGETHER", "See that yellow VAN?"], "say": [
			[["Milo", "What do we do?"], ["Norb", "We stand here. We look like we MEANT to."], ["Milo", "...It's working."], ["Norb", "It ALWAYS works."], ["Milo", "That's her! She's found!"]],
			[["Milo", "There's a man in it. He's reading."], ["Norb", "That's Kiran. He WAITS for people."], ["Milo", "...Can you walk me to the man?"], ["Norb", "I was going that WAY."]]]},
		{"hi": [["Milo", "I'm seven now. I don't get lost."], ["Norb", "So what do you do here?"], ["Milo", "I help. There was a grown up who couldn't find his CAR."], ["Norb", "That's ALVIN."], ["Milo", "I told him to stand still and yell."], ["Norb", "...You've got a real future in this."]]}],
		"after": [[["Milo", "I found four moms today."]], [["Milo", "You look a little lost. It's all right."]], [["Milo", "I've got a whistle now. I only blow it if it's a DAD."]]]}}
## Beryl's pins: one for each place, and what's on it.
const PINS := {"concon": "It's a badge, with a badge on it.", "bd_realm": "It's a tiny noodle. It says \"HIT\".", "bd_rumble": "It's a robot. It's been HIT. They've enameled the smoke.", "ry_hall": "It's a train. It's life size, for them.", "sw_lot": "It says \"SWAP\". You're not allowed to swap it.", "tr_lodge": "It's an otter with a very small hat.", "dy_hill": "It's a bathtub going down a line. The line's the hill.", "ca_inn": "It's two shoes, sticking out from under a sheet. They're very POLISHED.", "mn_lot": "It's a very small line. It's eleven pins long. I got the LAST one."}
const TRUE_ := ["A wombat's droppings are cubes", "Venus spins the wrong way around", "Sharks are older than trees", "Oxford's older than the Aztecs", "Honey can keep for thousands of years", "Koalas have fingerprints", "Bubble wrap was going to be wallpaper", "Scotland's animal is the unicorn", "The first computer mouse was wooden", "A cloud can weigh a million pounds", "Carrots used to be purple", "Ohio's flag isn't a rectangle", "Cows have best friends", "Hot water can sound different from cold"]
const FALSE_ := ["Bats are completely blind", "You can see the Great Wall from the Moon", "We only use a tenth of our brains", "Goldfish forget after three seconds", "Vikings had horns on their helmets", "Bulls get angry at red", "Lightning never strikes twice", "Napoleon was four feet tall", "Hair grows back thicker if you shave it", "Chameleons match any wallpaper", "Penguins fall over looking at planes", "Swallowed gum stays for seven years", "Ostriches bury their heads in sand", "The Sun is on fire, like a log"]

static var _talking := false
static var _at: Place # where he is now

var s: Story


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("wanderers")
static func part(who: String) -> int: return int(box().get("met", {}).get(who, 0))
static func pins() -> Array: return box().get("pins", [])
static func through(who: String) -> bool: return part(who) >= TALES[who].parts.size()
static func medal(_id: String) -> bool: return TALES.keys().all(through)
static func band() -> String: return box().get("band", "The Unexplained")


static func left() -> Array:
	var n := 0
	var all := PINS.size()
	for k: String in TALES:
		n += mini(part(k), TALES[k].parts.size())
		all += TALES[k].parts.size()
	return [["Weekend regulars", n + pins().size(), all, "The same faces turn up at all the weekends. Go anywhere in Kiran's van, and say hello by the door.", "Kiran's van goes places, once you've been there. You won't be the only one."]]


## Is he just there for fun?
static func idle(key: String) -> bool:
	return WHERE.has(key) and G.hero == "Norb" and G.special == "" and not WHERE.keys().any(func(k: String) -> bool: return G.step_id.begins_with(WHERE[k][1]))


## Who's come today: always somebody, and quite often two of them.
static func today(key: String) -> Array:
	var last: Array = box().get("last", [])
	var l: Array = TALES.keys().filter(func(k: String) -> bool: return k not in last)
	l.shuffle()
	l.sort_custom(func(a: String, b: String) -> bool: return not through(a) and through(b)) # whoever's still got something to say
	var out: Array = l.slice(0, 1 if randf() < 0.55 else 2)
	if key not in pins() and randf() < 0.45: out[-1] = "Beryl"
	return out


static func clear(p: Place) -> void:
	for who: String in p.get_meta("wa_here", []):
		p.drop(who)
		p.remove_meta("wa_c_" + who)
		if TALES.get(who, {}).has("with"): p.drop(TALES[who]["with"])
	p.remove_meta("wa_here")


static func people(p: Place) -> void:
	if p != _at: # he's been somewhere else since, so it's another day
		_at = p
		clear(p)
	if not idle(p.key): return
	if not p.has_meta("wa_here"):
		p.set_meta("wa_here", today(p.key))
		p.set_meta("wa_said", [])
		box()["last"] = p.get_meta("wa_here")
	var at: Vector3 = p.spots[WHERE[p.key][0]]
	var side := 0
	for who: String in p.get_meta("wa_here"):
		if not p.folk.has(who):
			var q := p.nearest_free(at + Vector3([-3.4, 3.4][side], 0, -2.6))
			p.person(who, q.x, q.z, [40.0, 320.0][side])
			if TALES.get(who, {}).has("with"):
				var r := p.nearest_free(q + Vector3(1.3, 0, 0.2))
				p.person(TALES[who]["with"], r.x, r.z, 330)
		side += 1


## They call out when he comes by, the first time.
static func tick(g: Game, _dt: float) -> void:
	var p := g.place
	if p == null or not p.has_meta("wa_here") or g.busy > 0 or _talking: return
	for who: String in p.get_meta("wa_here"):
		if who in p.get_meta("wa_said") or p.has_meta("wa_c_" + who) or not p.folk.has(who): continue
		if p.folk[who].position.distance_to(g.norb.position) < 4.6 and p.clear(p.folk[who].position, g.norb.position):
			p.set_meta("wa_c_" + who, true)
			g.bark("Psst. Pins." if who == "Beryl" else TALES[who].call if not through(who) else "Hey, it's Norb!", p.folk[who])
			return


static func hello(st: Story, who: String) -> bool:
	if who == "Ralph": who = "Paula"
	if who != "Beryl" and not TALES.has(who): return false
	if _talking: return true
	_talking = true
	var w := Wanderers.new(st)
	if who == "Beryl": await w.beryl()
	else: await w.go(who)
	_talking = false
	return true


func talk(l: Array) -> void: await ConCon.new(s).talk(l.map(func(q: Array) -> Array: return [q[0], q[1].replace("%s", band())]))
func ask(l: Array) -> int: return await BigDays.new(s).ask(l)


func go(who: String) -> void:
	var p := s.g.place
	var said: Array = p.get_meta("wa_said", [])
	var tale: Dictionary = TALES[who]
	if who in said or through(who):
		await talk(tale.after[randi() % tale.after.size()] if through(who) else [[who, {"Alvin": "I'll do the far end next.", "Gail": "See you on the boat, Nigel.", "Roz": "Can't stop. Soundcheck. There's only one sound.", "Maxine": "One each, I'm afraid.", "Paula": "We're fine. He's just got to find his hat.", "Duncan": "Cup holders. Think about it.", "Milo": "I'm still not lost."}[who]]])
		return
	said.append(who)
	p.set_meta("wa_said", said)
	var n := part(who)
	var now: Dictionary = tale.parts[n]
	var b := box()
	if not b.get("met") is Dictionary: b["met"] = {}
	if not b.get("chose") is Dictionary: b["chose"] = {}
	var chose: Array = b.chose.get(who, [])
	if now.has("was") and not chose.is_empty(): await talk(now.was[clampi(int(chose[-1]), 0, now.was.size() - 1)])
	await talk(now.hi)
	var i := 0
	if now.has("ask"):
		i = maxi(await ask(now.ask), 0) % now.ask.size()
		if now.get("band", false): b["band"] = now.ask[i]
		await talk(now.say[i])
	chose.append(i)
	b.chose[who] = chose
	b.met[who] = n + 1
	if through(who):
		G.cred += 1
		Sound.play("good")
	G.save()


## Two things, and only one of them's true. If he gets it right, there's a pin.
func beryl() -> void:
	var key: String = s.g.place.key
	if key in pins():
		await talk([["Beryl", Fresh.of(["One of each, dear. That's the rule. It's my rule.", "You've got this one. Go somewhere ELSE.", "Look at them all, on your hat." if "wa_pins" in G.owned else "There's nine, dear. Have you been everywhere?"])]])
		return
	if "Beryl" in s.g.place.get_meta("wa_said", []):
		await talk([["Beryl", "Next time, dear. I'll be about. I'm always about."]])
		return
	s.g.place.set_meta("wa_said", s.g.place.get_meta("wa_said", []) + ["Beryl"])
	await talk([["Beryl", "I do pins, dear. One for every place there is, and you can't buy them." if pins().is_empty() else "You again! I've got one for here, too."], ["Beryl", "Tell me something TRUE, and it's yours."]])
	var l := [Fresh.of(TRUE_), Fresh.of(FALSE_)]
	var good: String = l[0]
	l.shuffle()
	var i := await ask(l)
	if i >= 0 and i < 2 and l[i] == good:
		box()["pins"] = pins() + [key]
		Sound.play("pin")
		await talk([["Beryl", "So it is. Here you are."], ["Norb", PINS[key]]])
		if pins().size() >= PINS.size() and "wa_pins" not in G.owned:
			G.owned.append("wa_pins")
			s.g.ui.toast("All nine pins", "They're on a hat now. It's in the closet.", UI.GREEN)
			await talk([["Beryl", "That's all of us. We'll have to start telling the truth now, and none of us are any good at it."], ["Norb", "What do I do now?"], ["Beryl", "You wear the hat, dear. And people ask."]])
		else: s.g.ui.toast("A pin: %d of %d" % [pins().size(), PINS.size()], "Beryl's got one for every weekend there is.", UI.GREEN)
	else: await talk([["Beryl", "Ooh. No, dear. Everybody thinks that one."], ["Norb", "I've got it in a BOOK."], ["Beryl", "Try me next time."]])
	G.save()


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "wa_pins": return false
	m.cyl(Vector3(0, y - 0.01, 0), 0.23, 0.23, 0.02, Color("4a4a72"), 0, 0, 22).cyl(Vector3(0, y, 0), 0.165, 0.14, 0.15, Color("5a5a8a"), 0, 0, 20).ball(Vector3(0, y + 0.15, 0), Vector3(0.14, 0.05, 0.14), Color("5a5a8a"))
	for i in 7:
		var a := -1.35 + i * 0.45
		m.ball(Vector3(sin(a) * 0.165, y + 0.05 + (i % 2) * 0.055, cos(a) * 0.165), Vector3(0.03, 0.03, 0.018), [Color("ffd86a"), Color("ff7a6a"), Color("8ae0b0"), Color("8ac0ff"), Color("ffffff"), Color("ffa0d0"), Color("ffb04a")][i])
	return true


# ================================================================ the robot

static func robot(g: Game) -> void:
	for who: String in TALES:
		for q: Dictionary in TALES[who].parts:
			if q.has("ask") and (q.ask.size() != q.say.size() or q.ask.any(func(w: String) -> bool: return w.length() > 36)): push_error("ROBOT FAILED: %s: %s" % [who, q.ask])
	for t: String in TRUE_ + FALSE_: if t.length() > 44: push_error("ROBOT FAILED: too long: " + t)
	Extras.box("swapmeet")["open"] = true
	var seen := {}
	for n in 60:
		var key: String = WHERE.keys()[n % WHERE.size()]
		if key == "concon" and not ConCon.open(): G.cases["concon"] = -1
		if n < 21: await g.go(key, WHERE[key][0])
		else: # another day at the last one, without the ride
			clear(g.place)
			people(g.place)
		var here: Array = g.place.get_meta("wa_here", [])
		if here.is_empty(): push_error("ROBOT FAILED: nobody at %s, at step %s" % [key, G.step_id])
		for who: String in here:
			if not g.place.folk.has(who): push_error("ROBOT FAILED: %s isn't at %s" % [who, key])
			var was := part(who) if TALES.has(who) else 0
			for i in 2: await hello(g.story, who)
			if TALES.has(who) and was < TALES[who].parts.size() and part(who) != was + 1: push_error("ROBOT FAILED: %s didn't get any further" % who)
			seen[who] = true
	print("WANDER met ", box().met, " pins ", pins().size())
	if not medal("wa_all"): push_error("ROBOT FAILED: not everybody's story's done after sixty weekends: %s" % box().met)
	if seen.size() != TALES.size() + 1: push_error("ROBOT FAILED: somebody never came: %s" % seen.keys())
	for key: String in PINS:
		if key not in pins(): box()["pins"] = pins() + [key]
	box()["pins"] = PINS.keys().filter(func(k: String) -> bool: return k != "dy_hill")
	await g.go("dy_hill", "gate")
	for i in 40:
		if "wa_pins" in G.owned: break
		g.place.set_meta("wa_said", [])
		await Wanderers.new(g.story).beryl()
	if "wa_pins" not in G.owned: push_error("ROBOT FAILED: nine pins, and no hat")

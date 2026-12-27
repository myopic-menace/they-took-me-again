class_name Tonight
extends RefCounted
## SPOILERS (docs/spoilers/tonight-SPOILERS.md). Three cases against the clock: somebody, or something, leaves town at half past nine. The clock is the
## town's own, so he can always see it, and the line in the corner says when it goes and what time it is now. Once he's started, the hours
## go by slowly enough that there's time to walk it all. If he misses it, they're still here in the morning, for a reason of their own, he
## keeps every clue, and it's half past nine again tomorrow.
##
## Extras.box("tonight"): by case, {"due": when, in hours since the first midnight, "from": when he started, "rate": real seconds to an hour,
## "late": how often he's missed it, "said": 0, 1 (halfway) or 2 (nearly)}.

const GOES := 21.5
const LEAST := 1.5 # hours. If there's less than that left of tonight, it's tomorrow
const LASTS := [20.0, 14.0, 11.5, 9.5] # minutes, at least, from start to half past nine: by how hard he likes it
const HERE := 13.0 # metres. Once he's as near as that to whoever he's come for, nobody leaves
const TUNER := "Piano Tuner"
const DRIVER := "Bus Driver Off Duty"
const NEW := "Woman Who's New Here"
const ONE := "One Peterson"
const TWO := "The Other Peterson"
const STOP := Vector3(63.8, 0, 65.7)
const BUS := Vector3(65.2, 0, 68.6)
const TRUCK := Vector3(28.6, 0, 62.15)
const FRONT := Vector3(3.7, 0, 1.0) # from the middle of it
const LAWN := Vector3(67.6, 0, 91.4)
## What he says when he's missed it, what the line in the corner says about it, halfway there, and near the end.
const WORDS := {
	"tn1": ["That's the 9:30. ...He's still here. He missed it. He was listening to it.", "He missed his bus. He says the brakes are in G, and he wanted to hear them again.", "That's half my time gone. Whoever it is, they've got a bus at 9:30.", "It's nearly 9:30. I'd better run."],
	"tn2": ["It's 9:30. ...The truck's still here. They each thought the other one had the keys.", "The truck didn't go. They each thought the other one had the keys.", "That's half my time gone. That truck goes at 9:30.", "It's nearly 9:30. I can hear somebody looking for his keys."],
	"tn3": ["It's 9:30. ...She wouldn't start. She just sat there. Wanda's squeezed \"(AGAIN)\" onto the cake.", "It didn't go. They had the cake, and the speech, and she wouldn't start. So it's all on again.", "That's half my time gone. It's all happening at 9:30.", "It's nearly 9:30. You can't be late for GOODBYE."]}

## And before he's got to the last of it, when he can't know who it's about, or what.
const EARLY := {
	"tn1": ["That's the 9:30. ...The suitcase is still there. Nobody came for it.", "The suitcase is still there. Whoever it is, they missed their bus."],
	"tn2": ["It's 9:30. ...The truck's still here.", "The truck didn't go."],
	"tn3": ["It's 9:30. ...And nothing's happened. They're all still here.", "Nothing went anywhere. They've put it off."]}

const CASES := [
	{"id": "tn1", "from": 2, "sticker": "key", "tell": 2, "proves": [2], "title": "The Last Name On The List", "lead": "There's a suitcase at the bus stop, and there's nobody with it. There's a hammer in it. And there's a list.",
		"stops": [
			{"at": "tn_case", "place": "pudding", "hint": "It's at the bus stop, on Gravy Boulevard, by the bowling alley. I'm only going to look at it.", "got": "A small hammer, white gloves, wire, and a list. WANDA and DOT are crossed off. The last name's PLUNKETT.", "no": "It's a very small hammer, Mr. Plunkett.",
				"talk": [["Norb", "There's a ticket on it. \"THE 9:30. TOLEDO. ONE WAY.\" So they're nearly DONE here."], ["Norb", "White gloves. Wire. A little hammer. And a square of felt. It says \"TO KEEP IT QUIET\"."], ["Norb", "And there's a list. \"WANDA. DOT.\" They've been crossed off."], ["Norb", "There's one name left."], ["Norb", "\"PLUNKETT.\""], ["Norb", "...I've got till half past nine."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "WANDA's crossed off. Please let her be all right. She's at the diner, on Gravy Boulevard.", "got": "He put something of Wanda's \"out of its misery\". He listened to it first, and he said that he was sorry.", "no": "It was a very old timer. It didn't feel a thing.",
				"talk": [["Norb", "Wanda! You're ALIVE!"], ["Wanda", "So far, hon."], ["Norb", "Has there been a man in here? With a little hammer?"], ["Wanda", "Oh, him! What a sweetheart. He came about the pie timer. It's been going \"eeeeh\" since the fall."], ["Norb", "And what did he DO to it?"],
					["Wanda", "He put his ear on it, and he shut his eyes. And he said, \"I'm so sorry. I can put it out of its misery.\""], ["Norb", "..."], ["Wanda", "It was very quick. He'd brought his own felt."]]},
			{"at": "@Dot", "place": "pudding", "hint": "DOT's crossed off, too. She's at the Gulp 'n' Go, two doors down, on Gravy Boulevard. If anybody could take a hammer, it's Dot.", "got": "He hits a thing, and then he listens to it. Dot's door went \"dunk\" for ten years. Now it goes \"ding\".",
				"talk": [["Dot", "He hit my bell."], ["Norb", "He HIT it?"], ["Dot", "With the little hammer. Then he listened. Then he hit it again, but nicer."], ["Dot", "It used to go \"dunk\". Ten years. I told people it was the door."], [null, "ding"], ["Norb", "...That's a \"ding\"."], ["Dot", "I know. I've been in and out nine times. I've charged myself."],
					["Norb", "What does he WANT, Dot?"], ["Dot", "He's got one more to do, and then he can go. He says it's the worst one he's ever heard. He says it keeps him up."]]},
			{"at": "@Mom", "place": "pudding", "hint": "He's got one more to do, and it's PLUNKETT. That's me. It's also my mother! I've got to get home!", "got": "Mom CALLED him. It's about \"the noise\". It happens every time anybody comes to see us.", "no": "She was very nice about it. She said it was nobody's fault.",
				"talk": [["Norb", "MOTHER! Lock the door! There's a man coming!"], ["Mom", "I know, hon. I'm making him a sandwich."], ["Norb", "You KNOW about him?"], ["Mom", "I called him, sweetie. About the noise."], ["Norb", "WHAT noise?"], ["Mom", "You know. THE noise. Every time somebody comes to the house."], ["Norb", "...Do I make a noise?"], ["Mom", "You do, hon. This is a different one."]]}],
		"at": "@Piano Tuner", "place": "pudding", "hint": "He won't go without his suitcase. He'll be at the bus stop, on Gravy Boulevard, by the bowling alley. I'm going to get to him first.",
		"talk": [[TUNER, "Mr. Plunkett. I was just coming to do you."], ["Norb", "(He's put the gloves on.)"], [TUNER, "It won't take ten minutes. You might like to stand out in the yard. Some people find it upsetting."]],
		"q": ["You're a HIT MAN. And I'm next", "You do pianos. We haven't GOT a piano", "It's our DOORBELL"], "right": 2,
		"wrong": ["I've got a piano in Toledo at eight in the morning. When would I find the time?", "I know. I listened through the wall. It was a great disappointment.", ""],
		"after": [[TUNER, "It's a flat E. And then it gives up."], ["Norb", "It goes \"dunk\"."], [TUNER, "It ought to go \"ding dong\", Mr. Plunkett. There's a whole other half."], ["Norb", "There's a DONG?"], [TUNER, "There's always been a dong."], ["Norb", "..."], ["Norb", "I've lived there my whole life."],
			[TUNER, "I walk around by Syrup Street, so I don't have to hear it. It's forty minutes."], ["Norb", "Why now?"], [TUNER, "I've done all the pianos. There's only the nine. So I thought I'd do the rest of the town."], ["Norb", "And Toledo?"], [TUNER, "That's one piano. I'll be back by lunch."], ["Norb", "Why was I the last name on the list?"], [TUNER, "I was working up to it."]],
		"encore": {"mini": "tonight:bell", "then": [[TUNER, "\"Ding dong.\""], ["Norb", "It sounds like somebody's here."], [TUNER, "That's all it's ever wanted to say."], ["Norb", "Do it again."], [TUNER, "I can't. That's my bus. ...It's in B flat."]]},
		"truth": "He isn't a hit man. Well, he hits things. Our doorbell's been stopping halfway since before I was born, and nobody ever let it finish.",
		"end": "Somebody rang our bell this morning. \"Ding dong.\" It was Mom. She'd gone out to hear it.",
		"post": ["MAN WITH HAMMER LEAVES TOWN", "He'll be back by lunch", "A piano tuner who ran out of pianos has been seeing to everything else. A timer, a shop bell and a doorbell are all said to be resting comfortably. The mayor has asked if he does fountains. He does. He'd rather not talk about it."]},

	{"id": "tn2", "from": 4, "needs": ["tn1"], "rest": ["tn1", 6], "sticker": "print", "tell": 0, "proves": [0, 1], "title": "Are You Moving?", "lead": "Two men asked Regular Steve if he was moving. He said YES. Now they've got his lamps.",
		"stops": [
			{"at": "@Regular Steve", "place": "pudding", "hint": "Regular Steve's lamps have gone. He's on Maple Street, just past Mrs. Hendershot's. He'll be the one in the dark.", "got": "Two men took Steve's spare lamps out. And they carried a box of somebody's towels in.",
				"talk": [["Regular Steve", "NORBERT. MY SPARE LAMPS HAVE LEFT."], ["Norb", "Who took them?"], ["Regular Steve", "TWO MEN WITH A TRUCK. THEY SAID, \"ARE YOU MOVING?\""], ["Norb", "And what did you say?"], ["Regular Steve", "I SAID YES. I AM RARELY STILL."], ["Norb", "Oh, Steve."],
					["Regular Steve", "THEY WERE VERY PLEASED. ONE CAME OUT WITH A LAMP. ONE WENT IN WITH A BOX."], ["Norb", "Went in?"], ["Regular Steve", "IT SAYS \"TOWELS\". I HAVE NEVER MET THESE TOWELS."], ["Regular Steve", "THE TRUCK GOES TO TOLEDO AT 9:30. I HAVE NOT TOLD THE OTHER LAMPS."]]},
			{"at": "tn_truck", "place": "pudding", "hint": "There's a truck parked outside the Gulp 'n' Go, on Gravy Boulevard. That's got to be it.", "got": "One Peterson puts things ON the truck. It was half full when he started, and he never asked why.",
				"talk": [["Norb", "You're a MOVER?"], [ONE, "It's a side job. Him and me. We thought it'd give us something to talk about."], ["Norb", "Does it?"], [ONE, "There's usually a couch in the way."], ["Norb", "Those are Steve's lamps."], [ONE, "He said he was moving. So I'm loading. I've been loading since breakfast."],
					["Norb", "This truck was half full before you got to Steve's."], [ONE, "I figured he'd made a start."], ["Norb", "What's it say on the paper?"], [ONE, "\"THE NEW HOUSE, BISCUIT STREET.\" There isn't one. We've been up and down. They're all old."], [ONE, "Whatever's left on there at 9:30 goes back to Toledo. That's the rule."]]},
			{"at": "@Woman Who's New Here", "place": "pudding", "hint": "\"The new house.\" The houses on Biscuit Street aren't new. But there's SOMEBODY who is. She's out in front, just past Spoon Lane.", "got": "She moved in a month ago, and her things are \"coming Tuesday\". There's one towel. They take turns.", "no": "That's a shame. Somebody ought to bring that lady a couch.",
				"talk": [[NEW, "Hi! You're the first person who's come to the house."], ["Norb", "There's nothing IN it."], [NEW, "It's coming Tuesday."], ["Norb", "Which Tuesday?"], [NEW, "They didn't say. That was a month ago."], ["Norb", "What do you sit on?"], [NEW, "The kitchen."], ["Norb", "..."],
					[NEW, "We've got a towel. We take turns. I'm Thursdays."], ["Norb", "Did it say \"TOWELS\" on the box? In marker?"], [NEW, "How did you KNOW that?"], ["Norb", "They're on vacation at Steve's."]]}],
		"at": "@The Other Peterson", "place": "pudding", "hint": "Back to the truck, outside the Gulp 'n' Go, on Gravy Boulevard. It's the OTHER Peterson I want.",
		"talk": [[TWO, "Don't tell my brother, but I'm winning. I've been at it since breakfast, and it's nearly half empty."], ["Norb", "It was half empty this morning."], [TWO, "It's a very big truck."]],
		"q": ["Steve's leaving town, and he couldn't SAY it", "You're burglars. You're just POLITE ones", "You take it off. He puts it back ON"], "right": 2,
		"wrong": ["He said he was. He did us a little dance.", "I left that man nine towels. What kind of a burglar is that?", ""],
		"after": [[TWO, "..."], [TWO, "He's been putting it on?"], ["Norb", "All day."], [TWO, "I passed him in the doorway. Eleven times. I said, \"'Scuse me.\""], ["Norb", "Nobody's moving out. Somebody moved in. A month ago. She's been sitting on a kitchen."], [TWO, "There's no new house on Biscuit Street."], ["Norb", "It's new to her."],
			[TWO, "..."], [TWO, "We went by there nine times. She waved."], ["Norb", "Everybody waves."], [TWO, "I thought it was him she was waving at."]],
		"encore": {"mini": "tonight:load", "then": [[ONE, "That's just the couch left. After you."], [TWO, "No. After you."], ["Norb", "One of you's got to walk backward."], [ONE, "..."], [ONE, "I'll do it."], [TWO, "He's never offered before."], ["Norb", "Just look at each other, and walk."], [ONE, "...You've got a nice face."], [TWO, "It's yours."]]},
		"truth": "One brother was filling the truck, and the other one was emptying it. They'd been at it since breakfast. Nobody was leaving town. Somebody'd only just gotten here.",
		"end": "There's a lamp in every window of that house on Biscuit Street. Steve says they wanted to travel.",
		"post": ["TRUCK HALF FULL ALL DAY", "\"We don't talk at work,\" say movers", "A family on Biscuit Street has a couch, a month late. A resident of Maple Street has most of his lamps. The movers would like it known that they carried the couch the whole way without a word, and that it was the best talk they'd had in years."]},

	{"id": "tn3", "from": 5, "needs": ["tn2"], "rest": ["tn2", 6], "sticker": "donut", "tell": 2, "proves": [2], "title": "Goodbye", "lead": "Wanda's made a cake. It says GOODBYE. Everybody's being very nice to me, and nobody will say why.",
		"stops": [
			{"at": "@Wanda", "place": "pudding", "hint": "Wanda's got a cake that says GOODBYE. She's at the diner, on Gravy Boulevard. I'm going to ask her straight out who's going.", "got": "There's a cake that says GOODBYE, for 9:30, at the bus stop. Wanda gave me a coffee, and it was FREE.", "no": "That's a cake, sir. It doesn't say whose.",
				"talk": [["Norb", "Who's the cake for, Wanda?"], ["Wanda", "What cake, sugar?"], ["Norb", "The one you're standing in front of. It says GOODBYE."], ["Wanda", "...It's for half past nine. At the bus stop. Everybody's chipped in."], ["Norb", "Who's leaving?"], ["Wanda", "I said I wouldn't say. There's going to be crying, hon. I've put out the good napkins."],
					["Wanda", "Here. Have a coffee. It's on me."], ["Norb", "WHY'S it on you?"], ["Wanda", "No reason, sugar. You just take care of yourself."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "She gave me a free coffee. It's ME, isn't it? The Sheriff will know. He's on Maple Street, and he can't keep a secret.", "got": "The Sheriff's got a speech. \"Never once left anybody behind. You could hear it coming. Smelled a little.\"", "no": "That's a fine speech, sir. You could say that about a lot of folks.",
				"talk": [["Sheriff Buckley", "I can't talk now, son. I'm doing the speech."], ["Norb", "What speech?"], ["Sheriff Buckley", "\"In all that time, never once left anybody behind.\""], ["Norb", "...That's very kind."], ["Sheriff Buckley", "\"Rain or snow, always there. You could hear it coming a mile off.\""], ["Norb", "I've got a cough."],
					["Sheriff Buckley", "\"Smelled a little. We got used to that.\""], ["Norb", "I'm standing right HERE, Dale."], ["Sheriff Buckley", "(He's squeezing my shoulder. He's got something in his eye.)"]]},
			{"at": "@Dot", "place": "pudding", "hint": "He squeezed my shoulder. I want to hear it from somebody who isn't nice. That's Dot, at the Gulp 'n' Go, on Gravy Boulevard.", "got": "\"Her knees have gone.\" She's off to live at Gus's farm, and she'll have chickens IN her.",
				"talk": [["Norb", "Give it to me straight, Dot. Where am I being sent?"], ["Dot", "You?"], ["Dot", "It's her knees. They've gone. You've got to take a big step up now, and Ida can't do it."], ["Norb", "WHOSE knees?"], ["Dot", "Gus has got a spot for her, out by the coop. She'll have the chickens in her by the weekend."], ["Norb", "...IN her?"], ["Dot", "They like a window seat."],
					["Dot", "You want to sign the card? It's a quarter."], ["Norb", "\"THANKS FOR ALL THE RIDES.\""], ["Norb", "I've never given anybody a ride in my life."]]}],
		"at": "@Bus Driver Off Duty", "place": "pudding", "hint": "It's at the bus stop, on Gravy Boulevard, by the bowling alley. I'd like to get there before the crying starts.",
		"talk": [[DRIVER, "You're early. They'll all be along at half past. I wanted a minute with her first."], ["Norb", "(There's a ribbon on the bus. It goes all the way around.)"], [DRIVER, "You know what it's about, then?"]],
		"q": ["It's about ME. I'm being sent away", "It's about YOU. You're retiring", "It's about the BUS"], "right": 2,
		"wrong": ["You? ...Where would you go?", "Me? No, sir. I'm on at six in the morning. I've got my thermos.", ""],
		"after": [[DRIVER, "She does her last run tonight. There's a new Number 9 in the morning. It kneels."], ["Norb", "It kneels?"], [DRIVER, "You push a button, and it goes down for you. It's very polite. I don't know what to say to it."], ["Norb", "How long have you had her?"], [DRIVER, "Since my first day. She showed me the route. I just held on."],
			[DRIVER, "She waited for you once, you know."], ["Norb", "When?"], [DRIVER, "2011. You were coming down Spoon Lane, with a satellite dish. I'd shut the doors. She wouldn't go. She sat there for forty minutes."], [DRIVER, "Then you got on, and she started first time."], ["Norb", "..."], ["Norb", "I thought that was you."], [DRIVER, "I thought it was the battery."],
			[DRIVER, "She's got one more time around the block in her. Somebody's got to hold the cake."]],
		"encore": {"mini": "tonight:cake", "then": [[DRIVER, "Last stop, folks."], ["Norb", "(Nobody got off for a while.)"], [DRIVER, "Feel that? She's pulling to the left."], ["Norb", "What's to the left?"], [DRIVER, "The farm. She knows."]]},
		"truth": "The Number 9's gone to live at Gus's, with the chickens. The whole town came out to say goodbye to a bus. For a few hours I thought it was me. They were very NICE hours.",
		"end": "The new Number 9 knelt down for me this morning. I told it to get up. We're all friends here.",
		"post": ["NUMBER 9 RETIRES", "The new one's also the Number 9", "The town said goodbye to its bus on Gravy Boulevard, with a cake. The Sheriff got as far as \"smelled a little\" and had to sit down. The bus now lives on a farm, where it is on time for the first time. The chickens board at the front."]},
]
const FACTS := ["There's twenty four hours in a day, and they've put the bus on ONE of them.", "Half of being on time is telling people it starts at nine.", "Nobody's ever missed a bus. The bus has missed them. That's how I put it on the form.", "The first bus had horses. It knew the way home. They've been trying to get that back ever since."]


static func box() -> Dictionary: return Extras.box("tonight")
static func at(id: String) -> int: return int(G.cases.get(id, 0))
static func time() -> float: return Hours.days() * 24.0 + G.hour
static func out(p: Place) -> bool: return p != null and p.key == "pudding" and G.hero == "Norb" and G.special == ""


# ================================================================ the clock

## Which of them he's in the middle of, or "". There's never more than one: each waits till well after the one before.
static func running() -> String:
	if G.hero != "Norb": return ""
	for id: String in WORDS: if at(id) > 0 and box().has(id): return id
	return ""


static func start(id: String) -> void:
	var due := Hours.days() * 24.0 + GOES
	if due - time() < LEAST: due += 24.0
	box()[id] = {"due": due, "from": time(), "rate": float(LASTS[clampi(Settings.level, 0, 3)]) * 60.0 / (due - time()), "late": 0, "said": 0}


static func left_of(id: String) -> float: return float(box()[id].due) - time()


## How many real seconds an hour takes: as many as it always does, or more, if there wouldn't be time to walk it all.
static func slow(usual: float) -> float:
	var id := running()
	if id == "": return usual
	var far := left_of(id)
	if far > 14.0 or far <= 0.0: return usual
	if _here(id) or Settings.level == 0 and far <= 0.25: return INF # on Gentle it's a quarter of an hour late, for as long as it takes
	return maxf(usual, float(box()[id].rate))


## He's got to the last of it, and he's standing right there: they won't go without hearing him out.
static func _here(id: String) -> bool:
	var g := Game.me
	if g == null or g.place == null or g.norb == null or at(id) < Cases.find(id).stops.size(): return false
	var who: String = Cases.find(id).at
	return g.place.things.has(who) and g.place.things[who].at.distance_to(g.norb.position) < HERE


static func _missed(id: String) -> Array: return (WORDS if at(id) >= Cases.find(id).stops.size() else EARLY)[id]


## What the line in the corner ends with: when it goes, and what time it is now.
static func note(id: String) -> String:
	if not WORDS.has(id) or at(id) <= 0 or not box().has(id): return ""
	var far := left_of(id)
	var today := float(box()[id].due) - Hours.days() * 24.0 < 24.0
	if Settings.level == 0 and today and far <= 0.26: return " It's running late. There's still time."
	return " It goes at 9:30 tonight." if today else " It's on again tomorrow, at 9:30." if int(box()[id].late) > 0 else " I've got till 9:30 tomorrow night."


static func _watch(g: Game) -> void:
	for id: String in WORDS: if at(id) > 0 and not box().has(id): start(id)
	var id := running()
	if id == "" or g.busy > 0 or g.story.now.has("aside"): return
	var b: Dictionary = box()[id]
	var far := left_of(id)
	if far <= 0.0:
		if _here(id): return
		while float(b.due) <= time(): b.due = float(b.due) + 24.0
		b.late = int(b.late) + 1
		b.said = 2
		Sound.play("horn" if id != "tn2" else "clunk", -10.0)
		g.bark(_missed(id)[0])
	elif far <= 0.6 and int(b.said) < 2:
		b.said = 2
		g.bark(WORDS[id][3])
	elif int(b.said) < 1 and far <= (float(b.due) - float(b.from)) / 2.0 and far < 6.0:
		b.said = 1
		g.bark(WORDS[id][2])
	elif int(b.said) == 2 and far > 1.0 and far < 14.0 and int(b.late) > 0: b.said = 1 # it's all to come again


# ================================================================ who's where

static func moved(s: Story, id: String) -> void:
	_met = false
	if WORDS.has(id):
		if at(id) == 1: start(id)
		if at(id) < 0 and box().has(id):
			if int(box()[id].late) == 0: Purse.earn(s.g, 10, "For being on time. It was in an envelope.")
			box().erase(id)
	if out(s.g.place) and s.g.norb != null: _set_out(s.g.place)


static func people(p: Place) -> void:
	if out(p): _set_out(p)
	elif p.key == "farm" and G.hero == "Norb" and at("tn3") < 0 and not p.things.has("tn_coop"):
		p.put("tn_bus", FARM.x, FARM.z, 90, {"n": 1}, {"id": "tn_coop", "name": "The Number 9", "reach": 3.4, "look": Fresh.of(["There's a chicken in the driver's seat. She's looking in the mirror.", "They board at the front. They get off at the back. Nobody TAUGHT them that.", "\"PLEASE KEEP YOUR HEAD INSIDE.\" None of them are.", "I sat in my old seat. There was an egg on it. I sat in the other one."])})


const FARM := Vector3(24.8, 0, 34.4)
static var _soon := 0.0

static func tick(g: Game, dt: float) -> void:
	_soon -= dt
	if _soon > 0.0: return
	_soon = 0.5
	_watch(g)
	if not out(g.place) or g.norb == null: return
	_set_out(g.place)
	if at("tn2") < 1: return
	if g.robot and not (g.place.folk.has(ONE) and g.place.folk.has(TWO)): g.life._change_over() # a robot doesn't walk up the street first
	for q: Array in [[ONE, 200], [TWO, 20]]:
		var to := Clients.spot(q[0])
		if to == Vector3.INF or to != spot(q[0]) or not g.place.folk.has(q[0]): continue
		var p: Person = g.place.folk[q[0]]
		var me := g.norb.position
		if p.position.distance_to(to) > 3.0 and (g.robot or p.position.distance_to(me) > 15.0 and to.distance_to(me) > 15.0 and not g.place.seen(p.position) and not g.place.seen(to)):
			p.position = g.place.nearest_free(to) # he was at the other end of town, and it's a long way to go for a truck
			for c: Dictionary in g.life.crew: if c.who == q[0]: c.path = PackedVector3Array()
		Clients._stay(g, q[0], to, q[1], "stand")


## Where the brothers are while he needs them: at the back of the truck, looking the other way from each other.
static func spot(who: String) -> Vector3:
	if at("tn2") < 1 or G.hero != "Norb": return Vector3.INF
	return TRUCK + (FRONT + Vector3(1.4, 0, 0.3) if _met else Vector3(-3.6, 0, 0.9)) if who == ONE else TRUCK + FRONT if who == TWO else Vector3.INF


static var _met := false

## They've both come around to the same end of it.
static func _together(g: Game) -> void:
	_met = true
	if g == null or g.place == null or not g.place.folk.has(ONE) or not g.place.folk.has(TWO): return
	var p: Person = g.place.folk[ONE]
	if p.position.distance_to(g.place.folk[TWO].position) < 2.5: return
	p.position = g.place.nearest_free(g.place.folk[TWO].position + Vector3(1.4, 0, 0.3))
	p.face_to(g.place.folk[TWO].position)
	for c: Dictionary in g.life.crew: if c.who == ONE: c.path = PackedVector3Array()


## [the thing, or who it is, where, how it's turned, whether it's there now]
static func _set_out(p: Place) -> void:
	var one := at("tn1")
	var new_ := _thing(p, "tn_case", STOP + Vector3(-0.9, 0, 0.1), 0, one > 0 or one == 0 and Cases.is_open("tn1") and Cases.could("tn1"), {"name": "A suitcase", "reach": 1.5, "look": "\"THE 9:30. TOLEDO. ONE WAY.\" There's one name left on that list."})
	new_ = _thing(p, "tn_truck", TRUCK, 90, at("tn2") > 0, {"name": "The Petersons' truck", "reach": 2.4, "look": ["\"PETERSON & PETERSON. WE MOVE.\" There's a lamp in the window. It's got its seat belt on.", "It's half full. Or it's half empty. It depends which end of it you're standing at."][1 if at("tn2") > 1 else 0]}) or new_
	new_ = _thing(p, "tn_bus", BUS, -90, at("tn3") == 3, {"name": "The old Number 9", "reach": 0.0}) or new_
	for q: Array in [[TUNER, STOP + Vector3(0.6, 0, 0.0), one == 4], [NEW, LAWN, at("tn2") == 2], [DRIVER, STOP + Vector3(-5.6, 0, 0.5), at("tn3") == 3]]:
		var mine: bool = Extras.box("tonight").get("held", []).has(q[0])
		if q[2] and not (Walks.taken.has(q[0]) and p.folk.has(q[0])):
			Walks.take(p, q[0], p.nearest_free(q[1]), 10.0)
			if not mine: box()["held"] = box().get("held", []) + [q[0]]
			new_ = true
		elif not q[2] and mine and not (p.folk.has(q[0]) and p.seen(p.folk[q[0]].position)): # they walk off once he isn't looking
			Walks.let_go(p, q[0])
			box()["held"] = box().held.filter(func(w: String) -> bool: return w != q[0])
	if new_ and Game.me != null and Game.me.place == p and Game.me.norb != null: p.mark_new()


static func _thing(p: Place, id: String, where: Vector3, turn: float, want: bool, u: Dictionary) -> bool:
	if want == p.things.has(id): return false
	if not want:
		if not p.seen(where) or p.things[id].node.get_meta("size").x < 1.0: p.remove(id)
		return false
	if id != "tn_case" and Game.me != null and Game.me.place == p and Game.me.norb != null:
		var h := Rect2(where.x, where.z, 0, 0).grow_individual(4.6, 1.8, 4.6, 1.8)
		if h.has_point(Vector2(Game.me.norb.position.x, Game.me.norb.position.z)): return false # not on top of him
	p.put(id, where.x, where.z, turn, {}, u.merged({"id": id}))
	return true


# ================================================================ the send-off

const CROWD := {"Sheriff Buckley": [Vector3(-1.6, 0, 1.9), 0], "Wanda": [Vector3(-0.2, 0, 2.1), 0], DRIVER: [Vector3(2.9, 0, 1.9), 0], "Dot": [Vector3(-3.2, 0, 3.3), 120], "Mrs. Hendershot": [Vector3(2.1, 0, 3.2), 215], "Mom": [Vector3(-2.2, 0, 4.4), 150]} # in the road, on this side of it, from the middle of the bus
static var _from := {}

## They're all at the bus, saying goodbye to it.
static func gathered() -> bool: return not _from.is_empty()

static var _trees: Array = [] # and what stood in front of them

## Half past nine, and there they all are.
static func send_off(g: Game) -> void:
	var p := g.place
	if p.key != "pudding": return
	g.lock()
	await g.ui.fade(1.0, 0.7)
	if Hours.whole() and G.hour < 21.4 and G.hour > 5.0: Hours.skip(g, 21.4)
	for w: String in CROWD:
		if not is_instance_valid(p.folk.get(w)): continue
		var q: Person = p.folk[w]
		_from[w] = [q.position, q.rotation.y, q.pose, q.get_meta("busy", false)]
		q.set_meta("busy", true)
		q.position = BUS + CROWD[w][0]
		q.pose = "stand"
		q.speed = 0.0
		q.visible = true
		q.turn(deg_to_rad(CROWD[w][1]), true)
		if w == "Wanda": p.put("tn_cake", q.position.x + 0.1, q.position.z + 0.42, 0, {}, {"id": "tn_cake", "name": "The cake", "free": true, "y": 0.0, "reach": 0.0})
	g.norb.position = BUS + Vector3(1.0, 0, 2.2)
	if p.folk.has("Sheriff Buckley"): g.norb.face_to(p.folk["Sheriff Buckley"].position)
	for n: Variant in p._trees: # nothing's in the way of it
		if is_instance_valid(n) and n.visible and Rect2(BUS.x - 9.0, BUS.z + 1.0, 22.0, 18.0).has_point(Vector2(n.position.x, n.position.z)):
			n.visible = false
			_trees.append(n)
	g.cam(BUS + Vector3(1.4, 0.0, 4.4), 8.0) # they're in the upper half, and what they say is under them
	await g.ui.fade(0.0, 0.8)
	await g.talk([["Sheriff Buckley", "\"In all that time, she never once left anybody behind.\""], ["Sheriff Buckley", "\"Rain or snow, always there. You could hear her coming a mile off.\""], ["Sheriff Buckley", "\"Smelled a little...\""], ["Sheriff Buckley", "..."], ["Dot", "We got used to it, Dale."],
		["...", "(He folds it up, very small, and he puts it in his hat.)"], ["Mrs. Hendershot", "Somebody give me a hand up. I'm not saying goodbye to her from down here."], ["Norb", "It's a big step, Mrs. Hendershot."], ["Mrs. Hendershot", "It always was, dear. I used to have a run at it."],
		["Wanda", "You hold the cake, sugar. You're the only one without a hanky out."], ["Norb", "(I've got one in my sleeve. I'm not telling her.)"]])
	g.hush()
	g.loose()


## They go home, or wherever it was.
static func all_home(g: Game) -> void:
	var p := g.place
	if _from.is_empty(): return
	g.lock()
	await g.ui.fade(1.0, 0.7)
	for w: String in _from:
		if not is_instance_valid(p.folk.get(w)): continue
		var q: Person = p.folk[w]
		q.position = _from[w][0]
		q.turn(_from[w][1], true)
		q.pose = _from[w][2]
		if not _from[w][3]: q.remove_meta("busy")
	_from.clear()
	for n: Variant in _trees: if is_instance_valid(n): n.visible = true
	_trees.clear()
	p.remove("tn_cake")
	g.cam_back()
	await g.ui.fade(0.0, 0.7)
	g.loose()


## Nobody drives down there while the old bus is at the stop.
static func no_cars(p: Place, near_: Vector3) -> bool: return p.things.has("tn_bus") and near_.distance_to(BUS) < 45.0


static func verb(id: String) -> String: return {"tn_case": "Open it", "tn_truck": "Look in the back", "tn_coop": "Look in the window"}.get(id, "")


# ================================================================ how it's all made

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var black := Color("1c1c20")
	match kind:
		"tn_case":
			m.size = Vector3(0.8, 0.6, 0.4)
			var c := Color("6a3a2a")
			m.soft(Vector3(0, 0.3, 0), Vector3(0.8, 0.56, 0.3), 0.06, c).box(Vector3(0, 0.3, 0), Vector3(0.82, 0.03, 0.32), c.darkened(0.4))
			for x: float in [-0.26, 0.26]: m.box(Vector3(x, 0.3, 0.005), Vector3(0.06, 0.58, 0.31), Color("c8a058"), 0, 0.05)
			m.bar(Vector3(-0.12, 0.62, 0), Vector3(0.12, 0.62, 0), 0.03, black)
			m.at(Vector3(0.06, 0.42, 0.165), Vector3(0, 0, -9)).box(Vector3.ZERO, Vector3(0.36, 0.17, 0.008), Color("f4efe0"), 0, 0.15).say(Vector3(0, 0, 0.008), Vector3.ZERO, "9:30", 0.13, Color("a83028")).at()
			m.bar(Vector3(0.46, 0.0, 0.1), Vector3(0.4, 0.42, 0.16), 0.022, Color("b8864a")).box(Vector3(0.4, 0.44, 0.16), Vector3(0.15, 0.06, 0.06), Color("8a9098")) # the hammer
		"tn_truck":
			m.size = Vector3(2.0, 2.6, 5.2)
			var w := Color("e8e0cc")
			m.box(Vector3(0, 0.55, 0), Vector3(1.7, 0.25, 5.0), black).box(Vector3(0, 1.6, -0.75), Vector3(1.96, 1.9, 3.5), w).box(Vector3(0, 1.2, 1.75), Vector3(1.8, 1.15, 1.3), Color("b0503a")).box(Vector3(0, 1.45, 2.41), Vector3(1.5, 0.5, 0.03), Color("26333c"), 0, 0.1)
			m.box(Vector3(0, 1.55, -2.51), Vector3(1.7, 1.7, 0.03), Color("2a2420")) # the back's open
			for q: Array in [[-0.5, 0.95, "a9824f"], [0.35, 1.0, "b8925f"], [-0.4, 1.45, "c0a070"]]: m.box(Vector3(q[0], q[1], -2.5), Vector3(0.62, 0.48, 0.12), Color(q[2]))
			m.bar(Vector3(0.45, 1.25, -2.5), Vector3(0.45, 1.75, -2.5), 0.03, Color("8a7a50")).bar(Vector3(0.45, 1.75, -2.5), Vector3(0.45, 2.0, -2.5), 0.2, Color("ffe0a0"), 0, 0.7, 10, 0.1) # a lamp of Steve's
			for x: float in [-1.0, 1.0]:
				m.at(Vector3(x * 0.99, 1.0, -0.75), Vector3(0, x * 90, 0)).box(Vector3(0, 0, 0), Vector3(3.5, 0.16, 0.012), Color("b0503a")).at(Vector3(x * 0.995, 1.8, -0.75), Vector3(0, x * 90, 0)).say(Vector3(0, 0.2, 0), Vector3.ZERO, "PETERSON", 0.34, Color("2a3a5a")).say(Vector3(0, -0.2, 0), Vector3.ZERO, "& PETERSON", 0.34, Color("2a3a5a")).at()
				m.box(Vector3(x * 0.91, 1.45, 1.8), Vector3(0.02, 0.42, 0.7), Color("26333c"), 0, 0.1)
				for z: float in [1.6, -1.6]: m.at(Vector3(x * 0.84, 0.4, z), Vector3(0, 0, 90)).cyl(Vector3(0, -0.12, 0), 0.4, 0.4, 0.24, black, 0, 0, 14).at()
				m.box(Vector3(x * 0.6, 0.85, 2.42), Vector3(0.26, 0.18, 0.04), Color("f0e8c0"), 0, 0.5)
		"tn_cake":
			m.size = Vector3.ZERO
			m.cyl(Vector3(0, 0.98, 0), 0.24, 0.24, 0.02, Color("d8dce4"), 0, 0, 16).cyl(Vector3(0, 1.0, 0), 0.19, 0.19, 0.13, Color("f4e4d0"), 0, 0, 16).cyl(Vector3(0, 1.12, 0), 0.2, 0.19, 0.03, Color("fff6ec"), 0, 0, 16).cyl(Vector3(0, 1.05, 0), 0.195, 0.195, 0.025, Color("e8a0a8"), 0, 0, 16)
			for i in 3: m.bar(Vector3(-0.09 + i * 0.09, 1.15, 0), Vector3(-0.09 + i * 0.09, 1.24, 0), 0.012, Color("7ab8d8")).ball(Vector3(-0.09 + i * 0.09, 1.26, 0), Vector3(0.014, 0.022, 0.014), Color("ffd060"), 0, 1.5)
			m.light(Vector3(0, 1.35, 0.2), Color("ffd890"), 0.7, 2.6)
		"tn_item": _item(m, int(o.get("n", 0)))
		"tn_bus":
			m.size = Vector3(2.4, 2.9, 8.0)
			var farm: bool = o.has("n")
			var c := Color("c8b48a") if not farm else Color("b8a47c")
			m.soft(Vector3(0, 1.6, 0), Vector3(2.4, 2.4, 8.0), 0.18, c).box(Vector3(0, 1.05, 0), Vector3(2.43, 0.2, 7.8), Color("3f6a68"))
			for x: float in [-1.0, 1.0]:
				for i in 6: m.box(Vector3(x * 1.2, 2.0, -3.0 + i * 1.15), Vector3(0.03, 0.75, 0.95), Color("26333c") if farm else Color("e8c880"), 0, 0.0 if farm else 0.35)
				for z: float in [-2.6, 2.6]: m.at(Vector3(x * 1.08, 0.45, z), Vector3(0, 0, 90)).cyl(Vector3(0, -0.15, 0), 0.45, 0.45, 0.3, black, 0, 0, 14).at()
				m.box(Vector3(x * 0.85, 0.85, 4.0), Vector3(0.35, 0.22, 0.05), Color("f0e8c0"), 0, 0.6 if not farm else 0.1)
				if farm: for i in 3: _hen(m, Vector3(x * 1.2, 1.78, -1.85 + i * 2.3), x * 90.0)
				else: m.box(Vector3(x * 1.23, 1.45, 0), Vector3(0.02, 0.24, 8.0), Color("c83a4a"), 0, 0.1) # the ribbon
			m.box(Vector3(0, 2.0, 4.0), Vector3(2.0, 0.95, 0.04), Color("26333c")).box(Vector3(0, 2.66, 4.0), Vector3(1.5, 0.26, 0.05), black)
			m.say(Vector3(0, 2.66, 4.03), Vector3.ZERO, "9: HERE" if farm else "9: GOODBYE", 0.22, Color("ffb050"))
			if farm:
				_hen(m, Vector3(0.3, 2.78, 1.2), 30.0)
				_hen(m, Vector3(0.5, 1.75, 3.95), 0.0)
			else:
				m.box(Vector3(0, 1.45, 4.01), Vector3(2.4, 0.24, 0.02), Color("c83a4a"), 0, 0.1)
				for x: float in [-1.0, 1.0]: m.at(Vector3(x * 0.24, 1.45, 4.08), Vector3(0, 0, x * 24)).soft(Vector3.ZERO, Vector3(0.46, 0.3, 0.1), 0.05, Color("e04a5a")).at()
				m.ball(Vector3(0, 1.45, 4.12), Vector3(0.1, 0.1, 0.08), Color("a82a3a"))
		_: return false
	return true


## What's on the back of the truck, one by one: Load.THINGS.
static func _item(m: Kit.Mesher, n: int) -> void:
	var card := Color("b8905c")
	var tag := Color("f4efe0")
	var ink := Color("2a2a2a")
	match n:
		0:
			m.cyl(Vector3.ZERO, 0.24, 0.2, 0.06, Color("8a6a3a"), 0, 0, 16).bar(Vector3(0, 0.05, 0), Vector3(0, 0.95, 0), 0.035, Color("c8a058")).cyl(Vector3(0, 0.9, 0), 0.42, 0.24, 0.5, Color("f0d8a0"), 0, 0.35, 18)
			m.bar(Vector3(0.1, 0.92, 0.3), Vector3(0.28, 0.66, 0.36), 0.008, ink).at(Vector3(0.32, 0.5, 0.38), Vector3(0, 0, -7)).box(Vector3.ZERO, Vector3(0.62, 0.34, 0.012), tag).say(Vector3(0, 0, 0.012), Vector3.ZERO, "THIS LAMP\nIS ORDINARY.", 0.11, ink, "bold").at()
		1: m.box(Vector3(0, 0.5, 0), Vector3(1.5, 1.0, 0.8), card).box(Vector3(0, 1.005, 0), Vector3(1.5, 0.01, 0.16), Color("d8c090")).say(Vector3(0, 0.62, 0.41), Vector3.ZERO, "BATHROOM", 0.24, ink, "bold").say(Vector3(0, 0.34, 0.41), Vector3(0, 0, 3), "OPEN FIRST!!!", 0.2, Color("b0302a"), "bold")
		2:
			m.at(Vector3(0, 0.62, 0), Vector3(-6, 0, 0)).box(Vector3.ZERO, Vector3(1.3, 1.2, 0.08), Color("6a4a2c")).box(Vector3(0, 0, 0.042), Vector3(1.14, 1.04, 0.01), Color("9ab0b0"))
			m.box(Vector3(0, -0.02, 0.055), Vector3(0.4, 0.06, 0.02), Color("a8622a")).box(Vector3(0, 0.18, 0.052), Vector3(0.36, 0.34, 0.012), Color("c07a3a"))
			for x: float in [-0.16, 0.16]: m.box(Vector3(x, -0.17, 0.052), Vector3(0.05, 0.28, 0.012), Color("8a4e22"))
			m.box(Vector3(0, -0.42, 0.056), Vector3(0.62, 0.15, 0.01), tag).say(Vector3(0, -0.42, 0.066), Vector3.ZERO, "MY CHAIR.", 0.12, ink, "bold").at()
		3:
			for i in 5: m.at(Vector3(-0.52 + i * 0.26, 0.5 + (0.09 if i == 3 else 0.0), 0), Vector3(0, 32 if i % 2 else -32, 9 if i == 3 else 0)).box(Vector3.ZERO, Vector3(0.3, 0.86, 0.012), Color("e8e0b8") if i % 2 else Color("d8d8a8")).box(Vector3(0, 0.1 * (i % 3), 0.009), Vector3(0.3, 0.035, 0.006), Color("c8503a")).box(Vector3(0.05, -0.16, 0.009), Vector3(0.03, 0.44, 0.006), Color("4a80a8")).box(Vector3(-0.07, -0.26, 0.009), Vector3(0.11, 0.18, 0.006), Color("7aa860")).at()
		4:
			for i in 9:
				var col := Color(["5a3a24", "2a2a30", "a83a30", "3a5a8a", "8a6a3a", "e8e0d0", "4a6a4a", "7a3a6a", "c89030"][i])
				m.at(Vector3(-0.62 + (i % 5) * 0.31 + (0.15 if i > 4 else 0.0), 0, -0.2 if i > 4 else 0.25), Vector3(0, 8, 0)).box(Vector3(0, 0.025, 0.02), Vector3(0.15, 0.05, 0.4), Color("1c1c20")).soft(Vector3(-0.012, 0.09, 0.08), Vector3(0.15, 0.12, 0.27), 0.05, col).soft(Vector3(0, 0.14, -0.1), Vector3(0.14, 0.2, 0.16), 0.05, col).at()
		5:
			var c := Color("7a8a5a")
			m.soft(Vector3(0, 0.3, 0), Vector3(1.9, 0.42, 0.8), 0.08, c).soft(Vector3(0, 0.66, -0.3), Vector3(1.9, 0.72, 0.24), 0.1, c.lightened(0.06))
			for x: float in [-1.0, 1.0]: m.soft(Vector3(x * 0.95, 0.46, 0), Vector3(0.24, 0.62, 0.82), 0.1, c.darkened(0.08))
			m.soft(Vector3(-0.42, 0.55, 0.06), Vector3(0.8, 0.16, 0.64), 0.06, c.lightened(0.14)).at(Vector3(0.43, 0.63, 0.06), Vector3(0, 0, 11)).soft(Vector3.ZERO, Vector3(0.8, 0.16, 0.64), 0.06, c.lightened(0.14)).at()
			for q: Array in [[0.2, "d83a3a", 12], [0.42, "3a7ad8", -18], [0.6, "e8b030", 30]]: m.at(Vector3(q[0], 0.43, 0.41), Vector3(0, 0, q[2])).box(Vector3.ZERO, Vector3(0.24, 0.025, 0.012), Color(q[1])).at()
		6: m.box(Vector3(0, 0.5, 0), Vector3(1.5, 1.0, 0.8), card).box(Vector3(0, 1.005, 0), Vector3(1.5, 0.01, 0.16), Color("d8c090")).say(Vector3(0, 0.5, 0.41), Vector3.ZERO, "HUMAN ITEMS.", 0.22, ink, "bold")
		7: m.at(Vector3(0, 0.42, 0), Vector3(68, 0, 0)).box(Vector3.ZERO, Vector3(1.6, 0.05, 0.9), Color("a87a44")).box(Vector3(0, 0.03, 0), Vector3(1.46, 0.02, 0.76), Color("c09258")).say(Vector3(0, 0.045, 0), Vector3(-90, 0, 0), "WELCOME", 0.32, Color("3a2a1c"), "bold").at()
		8:
			m.soft(Vector3(0, 0.36, 0), Vector3(1.0, 0.62, 0.5), 0.12, Color("c0c8d0")).box(Vector3(0, 0.05, 0), Vector3(1.0, 0.1, 0.5), Color("26262c")).box(Vector3(0.52, 0.4, 0), Vector3(0.08, 0.06, 0.16), Color("26262c"))
			m.cyl(Vector3(0, 0.66, 0), 0.5, 0.5, 0.03, Color("3a3440"), 0, 0, 18).cyl(Vector3(0, 0.69, 0), 0.3, 0.27, 0.3, Color("3a3440"), 0, 0, 18).cyl(Vector3(0, 0.7, 0), 0.31, 0.305, 0.07, Color("8a2a34"), 0, 0, 18)


static func _hen(m: Kit.Mesher, where: Vector3, turn: float) -> void:
	var w := Color("f4efe4")
	m.at(where, Vector3(0, turn, 0))
	m.ball(Vector3(0, 0.14, 0), Vector3(0.14, 0.13, 0.18), w, 15).ball(Vector3(0, 0.32, 0.13), Vector3(0.075, 0.085, 0.075), w).bar(Vector3(0, 0.2, 0.08), Vector3(0, 0.3, 0.13), 0.06, w)
	m.bar(Vector3(0, 0.31, 0.19), Vector3(0, 0.29, 0.26), 0.022, Color("e8a030"), 0, 0, 5, 0.006).ball(Vector3(0, 0.41, 0.12), Vector3(0.02, 0.045, 0.05), Color("d8382c")).at()


# ================================================================ the small games

static func play(which: String) -> Mini:
	match which:
		"bell": return Bell.new({"title": "OUR DOORBELL", "each": 0.05})
		"load": return Load.new({"title": "THE BACK OF THE TRUCK", "each": 0.1})
		"cake": return Cake.new({"title": "ONCE AROUND THE BLOCK", "each": 0.12})
	return Mini.new()


class Bell extends Turns.Desk:
	## There's a ding and there's a dong, and a screw for each. Turn it, ring it, and Mom says which way it wants to go, through the door.
	const MANY := 15
	const HIGH := ["That's a mouse, hon. Bring it down a lot.", "That's too high, sweetie. That's a kettle.", "It's a tiny bit high. It sounds surprised."]
	const LOW := ["That's a cow, hon. Bring it up a lot.", "That's too low, sweetie. That's a boat.", "It's a tiny bit low. It sounds like it's got a cold."]
	var to := [0, 0]
	var x := [7, 7]
	var n := 0
	var rung := [[], []] # where he's tried
	var ringing := 0.0
	var done := false

	func teach() -> Array: return ["Turn the screw with left and right, then ring the bell.", "Mom's inside. She'll shout if it's too high or too low.", "Get the \"ding\" right, and then the \"dong\"."]

	func begin() -> void:
		to = [randi_range(9, 14), randi_range(1, 6)]
		said = "\"Ready when you are, hon!\" That's Mom. She's behind the door."

	func pitch(k: int, i: int) -> float: return pow(2.0, (i - to[k]) * 0.07) * (1.0 if k == 0 else 0.72)

	func auto() -> void:
		if hush > 0.0: return
		x[n] = to[n]
		ring_it()

	func step(dt: float) -> void:
		super(dt)
		ringing = maxf(0.0, ringing - dt * 1.4)

	func _input(e: InputEvent) -> void:
		if ended or done or hush > 0.0: return
		var w := way(e).x
		if w != 0:
			x[n] = clampi(x[n] + w, 0, MANY - 1)
			Sound.play("tick", -8.0)
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			var p: Vector2 = get_global_transform().affine_inverse() * e.global_position - area.position
			if absf(p.y - 330) < 34 and p.x > 150 and p.x < 730: x[n] = clampi(int((p.x - 160) / 560 * MANY), 0, MANY - 1)
			else: ring_it()
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			ring_it()

	func ring_it() -> void:
		ringing = 1.0
		hush = 0.25
		Sound.play("ding", -2.0, pitch(n, x[n]))
		var off: int = x[n] - to[n]
		if off != 0:
			var many: int = rung[n].size()
			if not x[n] in rung[n]: rung[n].append(x[n])
			good = false
			if many >= 3: slips += 1 # the first few are only listening
			said = "\"%s\"" % (HIGH if off > 0 else LOW)[2 if absi(off) == 1 else 1 if absi(off) <= 4 else 0]
			return
		good = true
		rung[n].append(x[n])
		if n == 0:
			n = 1
			hush = 0.9
			said = "\"THAT'S it! That's a DING!\" It's very pleased with itself. Now for the other half."
			return
		done = true
		said = "\"...Norbert? Hon? There's somebody at the DOOR!\""
		_both()

	func _both() -> void:
		await get_tree().create_timer(0.7, false).timeout
		if not is_inside_tree(): return
		ringing = 1.0
		Sound.play("ding", 0.0, 1.0)
		await get_tree().create_timer(0.55, false).timeout
		if not is_inside_tree(): return
		ringing = 1.0
		Sound.play("ding", 0.0, 0.72)
		end(marks(), 2.2)

	var porch: Scenery

	func _draw() -> void:
		frame(o.title, "" if done else "%s: turn the screw     %s: ring it" % [Controls.sides(), Controls.key("use")])
		var a := area.position
		if porch == null: # by the front door, and she's behind it
			porch = Scenery.new(self, Vector2(840, 230), 214)
			porch.wall(Color("d8d2bc")).ground(Color("8a8478"))
			for i in 9: porch.panel(Rect2(0, 12 + i * 23, 840, 2), Color("b4ae98"), 0, 0.012)
			porch.panel(Rect2(48, 0, 150, 214), Color("f0ece0"), 0, 0.04).panel(Rect2(60, 0, 126, 210), Color("7a4030"), 1, 0.06).panel(Rect2(80, 20, 86, 74), Color("f0c878"), 0, 0.075, 0.5).panel(Rect2(80, 56, 86, 5), Color("7a4030"), 0, 0.085).panel(Rect2(168, 118, 9, 9), Color("d8b048"), 0, 0.12)
			porch.panel(Rect2(676, 26, 124, 104), Color("f0ece0"), 0, 0.04).panel(Rect2(686, 36, 104, 84), Color("f0c878"), 0, 0.055, 0.5).panel(Rect2(735, 36, 6, 84), Color("f0ece0"), 0, 0.07).panel(Rect2(686, 75, 104, 6), Color("f0ece0"), 0, 0.07)
		porch.show(self, a + Vector2(20, 58))
		for k in 2: # two brass bars, on a board
			var c := a + Vector2(330 + k * 220, 170)
			var on: bool = k == n and not done
			var shake := sin(t * 70.0) * ringing * 4.0 if k == n or done else 0.0
			draw_rect(Rect2(c - Vector2(80, 96), Vector2(160, 196)), Color("4a3a2c"))
			if on: draw_rect(Rect2(c - Vector2(82, 98), Vector2(164, 200)), UI.GREEN, false, 3)
			draw_rect(Rect2(c + Vector2(-22 + shake, -84), Vector2(44, 128 if k == 0 else 158)), Color("d8b048") if k <= n or done else Color("8a7440"))
			draw_rect(Rect2(c + Vector2(-16 + shake, -80), Vector2(8, 110 if k == 0 else 140)), Color(1, 1, 1, 0.25))
			middle(c + Vector2(0, 90), ["DING", "DONG"][k], 20, UI.TEXT if on or done or k < n else UI.DIM, Kit.bold)
		var line := Rect2(a + Vector2(160, 326), Vector2(560, 8))
		draw_rect(line, Color("3a4a4c"))
		for i in MANY:
			var p := line.position + Vector2((i + 0.5) * line.size.x / MANY, 4)
			draw_circle(p, 5, UI.DIM)
			if i in rung[n]: middle(p + Vector2(0, -14), "^" if i < to[n] else "v" if i > to[n] else "*", 20, UI.AMBER if i != to[n] else UI.GREEN, Kit.bold)
			if i == x[n]:
				draw_circle(p, 17, Color("c8a058"))
				draw_line(p + Vector2(-10, -6).rotated(i * 0.7), p + Vector2(10, 6).rotated(i * 0.7), Color("3a2a1c"), 4.0)
		text(a + Vector2(100, 337), "Low", 18, UI.DIM)
		text(a + Vector2(738, 337), "High", 18, UI.DIM)
		speaks(410)


class Load extends Turns.Desk:
	## Nine things on the back of a truck, and two houses. Regular Steve's things are ever so slightly too regular.
	## [what it is, whether it's hers, what he says when it's right, what he says when it's wrong]
	const THINGS := [["A lamp, with a tag. \"THIS LAMP IS ORDINARY.\"", false, "Nobody writes that about an ordinary lamp.", "She's got nothing to prove about a lamp."], ["A box. \"BATHROOM. OPEN FIRST!!!\"", true, "Three exclamation points. That's a month without a bath mat.", "Steve doesn't rush a box. That's somebody who's been waiting."],
		["A picture, in a frame. It's a photo of a chair. \"MY CHAIR.\"", false, "He's proud of it. It's a good chair.", "You'd take a photo of who's IN the chair. Unless you're Steve."], ["A road map. It's folded wrong.", true, "She told somebody it was in a box. She'll be able to find the bus.", "Steve doesn't fold. He's never been lost. He says he's \"ALWAYS HERE\"."],
		["Nine left shoes. \"FOR WALKING.\"", false, "He's got the right idea. He's only got half of it.", "I've seen her walk. She uses both."], ["A couch. There's crayon under one of the cushions.", true, "That's a family couch. They'll need it. They've been sitting on a kitchen.", "Steve stands up. He says sitting's \"FOR LATER\"."],
		["A box. \"HUMAN ITEMS.\"", false, "I'm not going to open it.", "...Read it again. Slowly."], ["A welcome mat. Nobody's ever stepped on it.", true, "It's about to be the most stepped on thing on Biscuit Street.", "Steve's got one. His says \"MAT\"."], ["A toaster. It's got a hat on.", false, "\"IT WAS COLD.\" I can HEAR him saying it.", "Who'd put a HAT on a... It's Steve. It's always Steve."]]
	var n := 0
	var side := 0 # -1 is Steve's, 1 is hers, while it's on its way there
	var gone := 0.0
	var order: Array = []
	var tried := false
	var done := false

	func teach() -> Array: return ["Half of this is Steve's, and half of it's for the new people.", "Left sends it back to Steve. Right takes it to Biscuit Street.", "There's a clue on every one of them."]

	func begin() -> void:
		order = range(THINGS.size())
		order.shuffle()
		said = "All right. One thing at a time. Whose is THIS?"
		Tonight._together(Game.me)

	func auto() -> void: if side == 0 and hush <= 0.0: send(1 if THINGS[order[n]][1] else -1)

	func step(dt: float) -> void:
		super(dt)
		if side == 0 or done: return
		gone += dt * (8.0 if robot else 0.4) # his answer has to be read while it's still there
		if gone < 1.0: return
		side = 0
		gone = 0.0
		tried = false
		if n + 1 >= order.size():
			done = true
			end(marks(), 0.6)
			return
		n += 1
		said = ""

	func _input(e: InputEvent) -> void:
		if ended or done or side != 0: return
		var w := way(e).x
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: w = -1 if (get_global_transform().affine_inverse() * e.global_position).x < area.get_center().x else 1
		if w == 0: return
		get_viewport().set_input_as_handled()
		send(w)

	func send(w: int) -> void:
		var q: Array = THINGS[order[n]]
		if q[1] == (w > 0):
			side = w
			say(q[2])
		elif not tried or said != q[3]:
			say(q[3], false)
			tried = true

	var bay: Scenery
	var item: Scenery
	var shown := -1

	func _draw() -> void:
		frame("%s   %d of %d" % [o.title, n + 1, THINGS.size()], "" if done else "%s: back to Steve's, or on to Biscuit Street" % Controls.sides())
		var a := area.position
		var all := Rect2(a + Vector2(20, 60), Vector2(840, 330))
		if bay == null: # in the back of it, with everything else that's still to come
			bay = Scenery.new(self, all.size, 196)
			bay.wall(Color("8f8878"), 1).ground(Color("6a5238"), 1)
			for i in 6: bay.panel(Rect2(66 + i * 140, 0, 12, 196), Color("6f6a60"), 0, 0.06)
			for q: Array in [[60, 232, 0], [150, 214, 1], [92, 206, 2], [700, 214, 1], [790, 230, 0], [742, 204, 2]]: bay.prop("boxes" if q[2] == 0 else "crate", q[0], q[1], {}, q[2] * 9.0)
		bay.show(self, all.position)
		draw_rect(Rect2(all.position + Vector2(0, 262), Vector2(840, 68)), Color(0.05, 0.05, 0.06, 0.72))
		for k in 2:
			var r := Rect2(a + Vector2(40 + k * 640, 100), Vector2(160, 160))
			face(["Regular Steve", Tonight.NEW][k], r)
			if side == (k * 2 - 1): draw_rect(r.grow(4), UI.GREEN, false, 4)
			middle(a + Vector2(120 + k * 640, 352), ["STEVE'S", "BISCUIT STREET"][k], 19, UI.AMBER, Kit.bold)
		for k: float in [-1.0, 1.0]: for y: float in [-15.0, 15.0]: draw_line(a + Vector2(440 + k * 218, 180), a + Vector2(440 + k * 188, 180 + y), UI.TEXT, 4.0)
		if done: return
		var far := smoothstep(0.55, 1.0, gone)
		if shown != order[n]:
			shown = order[n]
			if item: item.view.queue_free()
			item = Scenery.alone(self, Kit.prop("tn_item", {"n": shown}), Vector2(300, 210), {"per": 118.0, "tilt": 16.0})
		item.turned(self, a + Vector2(440 + side * far * 330, 306 + sin(far * PI) * -40.0), side * far * 0.3, Vector2.ZERO, all, 1.0 - far * 0.6)
		if far <= 0.0: block(Rect2(a + Vector2(220, 326), Vector2(440, 60)), THINGS[order[n]][0], 24, Color("f0e4c8"), Kit.hand, true)
		speaks(400)


class Cake extends Turns.Desk:
	## He's on the back seat, with a cake on a tray. The bus goes one way, and the cake goes the other.
	## [what the driver calls, when it comes, how long it lasts, which way the cake goes and how hard]
	const ROAD := [["\"Left, onto Spoon Lane.\"", 3.0, 1.7, 1.0], ["\"Mind the bump. I always say good morning to it.\"", 7.0, 0.35, -2.2], ["\"Right, onto Biscuit Street.\"", 10.0, 1.8, -1.05], ["\"Somebody's rung the bell. We'll stop. ...Nobody. She does that.\"", 14.2, 1.1, 1.15], ["\"Right again. That's the diner. She's slowing down to look.\"", 18.0, 2.0, -1.0], ["\"Bump. Good night, bump.\"", 22.4, 0.35, 2.3], ["\"Last one, folks. Right, onto Gravy.\"", 25.0, 1.9, -1.2]]
	const LONG := 29.0
	const WORD := "GOODBYE"
	const ENDS := {7: "It still says GOODBYE. Every bit of it. I'm not crying. It's frosting.", 6: "It says GOODBY. She was never much of a speller.", 5: "It says GOODB. She'll know what we meant.", 4: "It says GOOD. ...That's better, actually. That's all of it."}
	var x := 0.0
	var v := 0.0
	var tip := 0.0
	var go := 0.0
	var many := 7
	var crumbs := 0.0
	var done := false

	func teach() -> Array: return ["When the bus turns left, the cake slides right.", "Tip the tray with left and right, to keep it in the middle.", "The driver always says what's coming."]

	func begin() -> void: said = "I've got the cake. I've got it. Nobody breathe."

	func push_() -> float:
		var f := 0.0
		for q: Array in ROAD: if go > q[1] and go < q[1] + q[2]: f += q[3] * sin((go - q[1]) / q[2] * PI)
		return f + sin(go * 1.9) * 0.1

	func step(dt: float) -> void:
		super(dt)
		if done: return
		go += dt
		crumbs = maxf(0.0, crumbs - dt)
		var w := Input.get_axis("g_left", "g_right") if not robot else clampf(-x * 4.0 - v * 2.0, -1.0, 1.0)
		if not robot and w == 0.0 and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): w = clampf((get_global_mouse_position().x - (get_global_transform() * area.get_center()).x) / 200.0, -1.0, 1.0)
		tip = lerpf(tip, w, minf(1.0, dt * 7.0))
		v += (push_() * 1.9 * Settings.by(0.7, 1.0) + tip * 1.7) * dt
		v *= exp(-dt * 1.1)
		x += v * dt
		for q: Array in ROAD:
			if go > q[1] - 1.5 and go - dt <= q[1] - 1.5:
				said = q[0]
				good = true
				Sound.play("tick", -10.0)
		if absf(x) > 1.0:
			x = signf(x) * 0.72
			v *= -0.25
			crumbs = 1.0
			if many > 4:
				many -= 1
				slips += 1
				said = "There goes %s. It's on my lap." % ["the D", "the B", "the Y", "the E"][many - 3]
				good = false
			Sound.play("bonk", -6.0)
		if go > LONG:
			done = true
			said = ENDS[many]
			good = true
			Sound.play("clue", -6.0)
			end(marks(), 3.0)

	var seat: Scenery

	func _draw() -> void:
		frame(o.title, "" if done else "%s: tip the tray" % Controls.sides())
		var a := area.position
		var win := Rect2(a + Vector2(40, 64), Vector2(800, 130)) # the back window, and the town going away in it
		draw_rect(win.grow(8), Color("5a5244"))
		draw_rect(win, Color("1a2244"))
		var lean := push_() * 0.03
		for i in 9:
			var far := fposmod(i * 0.113 - go * 0.09, 1.0)
			var size_ := lerpf(74.0, 14.0, far)
			for s: float in [-1.0, 1.0]:
				var p := Vector2(win.get_center().x + s * lerpf(330.0, 60.0, far) - lean * 900.0 * far, win.position.y + 118 - far * 34.0)
				var h := Rect2(p - Vector2(size_ / 2, size_), Vector2(size_, size_)).intersection(win)
				if h.size.x < 2.0 or h.size.y < 2.0: continue
				draw_rect(h, Color("2c3658").lerp(Color("1a2244"), far * 0.6))
				var lit := Rect2(p - Vector2(size_ * 0.2, size_ * 0.6), Vector2(size_ * 0.36, size_ * 0.26)).intersection(win)
				if lit.size.x > 1.0 and lit.size.y > 1.0 and i % 3 != 1: draw_rect(lit, Color("ffd890"))
		draw_rect(Rect2(win.position + Vector2(0, 116), Vector2(win.size.x, 14)), Color("20242c"))
		if seat == null: # the back of it: one long bench, with the stuffing coming out in one place
			seat = Scenery.new(self, Vector2(800, 180), 178, {"tilt": 6.0})
			seat.wall(Color("33413f"))
			for i in 7: seat.m.soft(seat.wall_at(66 + i * 111, 88, 0.12), Vector3(1.42, 1.95, 0.34), 0.13, Color("4a6a68") if i % 2 else Color("456360"))
			seat.m.box(seat.wall_at(400, 172, 0.36), Vector3(10.8, 0.3, 0.5), Color("3a5553"))
			seat.m.box(seat.wall_at(622, 70, 0.3), Vector3(0.34, 0.05, 0.03), Color("e8dcc0")).box(seat.wall_at(622, 70, 0.31), Vector3(0.05, 0.3, 0.03), Color("c8c0a8"))
		seat.show(self, a + Vector2(40, 206))
		var c := a + Vector2(440, 356)
		draw_set_transform(c, tip * 0.12 + lean)
		draw_rect(Rect2(-250, 0, 500, 12), Color("b8bcc4"))
		draw_rect(Rect2(-258, -10, 10, 20), Color("d8dce4"))
		draw_rect(Rect2(248, -10, 10, 20), Color("d8dce4"))
		var at_ := x * 118.0
		draw_rect(Rect2(at_ - 128, -76, 256, 76), Color("f4e4d0"))
		draw_rect(Rect2(at_ - 128, -44, 256, 10), Color("e8a0a8"))
		draw_rect(Rect2(at_ - 132, -92, 264, 24), Color("fff6ec"))
		for i in 9: draw_circle(Vector2(at_ - 120 + i * 30, -68), 11, Color("fff6ec"))
		for i in 3:
			draw_rect(Rect2(at_ - 62 + i * 60, -122, 6, 32), Color("7ac0d8"))
			draw_circle(Vector2(at_ - 59 + i * 60 - v * 5.0, -128), 6, Color("ffc850"))
		draw_string(Kit.hand, Vector2(at_ - 118, -10), WORD.left(many), HORIZONTAL_ALIGNMENT_CENTER, 236, 38, Color("b83a4a"))
		if crumbs > 0.0: for i in 8: draw_circle(Vector2(signf(x) * (150 + i * 12), -30 + (1.0 - crumbs) * 60 + (i % 3) * 14), 4, Color("e8a0a8"))
		draw_set_transform(Vector2.ZERO)
		speaks(408)


# ================================================================ a test
static func robot(g: Game) -> void:
	var s := g.story
	var need_ := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: tonight, " + what)
	await g.go("pudding", "busstop")
	need_.call(Hours.whole(), "the day doesn't go around")
	var level := Settings.level
	for id: String in WORDS:
		for other: String in WORDS: G.cases.erase(other)
		for hard in 4:
			Settings.level = hard
			for h: float in [8.0, 15.0, 19.5, 21.0, 2.0]:
				g.set_hour(h, true)
				G.cases[id] = 1
				G.follow = id
				start(id)
				var b: Dictionary = box()[id]
				need_.call(float(b.due) - time() >= LEAST and float(b.due) - time() < 25.0, "%s at %s leaves %s hours" % [id, h, float(b.due) - time()])
				need_.call(("tomorrow" in note(id)) == (h == 21.0), "%s at %s says \"%s\"" % [id, h, note(id)])
				need_.call("9:30" in s.case_hint(id), "he isn't told when")
				if h == 21.0: continue
				var secs := 0.0
				var last := left_of(id)
				while int(b.late) == 0 and secs < 4000.0:
					Hours.pass_(g, 0.5)
					_watch(g)
					secs += 0.5
					if left_of(id) > last + 0.01 and int(b.late) == 0: need_.call(false, "the clock went back")
					last = left_of(id)
				if hard == 0:
					need_.call(int(b.late) == 0 and "still time" in note(id), "Gentle was late")
					continue
				need_.call(secs >= LASTS[hard] * 59.0, "%s from %s took %d seconds" % [id, h, secs])
				need_.call(int(b.late) == 1 and left_of(id) > 23.0 and "again tomorrow" in note(id), "%s was missed, and it isn't on again: %s" % [id, note(id)])
				need_.call(at(id) == 1, "he lost a clue")
	Settings.level = level
	for id: String in WORDS:
		G.cases.erase(id)
		box().erase(id)
	# he's there, so nobody goes
	G.cases["tn1"] = 4
	G.follow = "tn1"
	g.set_hour(20.0, true)
	start("tn1")
	_set_out(g.place)
	need_.call(g.place.folk.has(TUNER), "the tuner isn't there")
	g.norb.position = g.place.nearest_free(STOP + Vector3(2, 0, 0))
	need_.call(slow(60.0) == INF, "it goes while he's talking")
	# and everybody can be got to
	for q: Array in [["tn1", 4, "@" + TUNER], ["tn2", 1, "@" + ONE], ["tn2", 2, "@" + NEW], ["tn2", 3, "@" + TWO], ["tn3", 3, "@" + DRIVER], ["tn2", 1, "tn_truck"]]:
		for id: String in WORDS: G.cases.erase(id)
		G.cases[q[0]] = q[1]
		G.follow = q[0]
		g.norb.position = g.place.spots.gulp
		_set_out(g.place)
		g.life._change_over()
		await g.wait(0.8)
		need_.call(g.place.things.has(q[2]), "%s isn't there" % q[2])
		if not g.place.things.has(q[2]): continue
		var to: Vector3 = g.place.things[q[2]].at
		var way := g.place.path(g.place.spots.busstop, to)
		need_.call(not way.is_empty() and way[-1].distance_to(to) < 2.6, "he can't get to %s" % q[2])
	for id: String in WORDS:
		G.cases.erase(id)
		box().erase(id)
	await g.go("basement", "room")

class_name Snacks
extends RefCounted
## Snack science: a soda, a dip and a crunch. Thirty six of the ways to do it have a name, a small power, and a side
## effect that's worse. Kept in Extras.box("snacks"): "got" {ingredient found}, "made" {recipe: how many}, "browns",
## "fed" {who}, "asked" {who}, "carry" the one he's saving, "on" what he's under, "until" and "rest" in seconds played.
##
## The balance: one at a time, a tenth at most, three minutes, then a rest. Only in town: never on a mission, in the
## long morning or in the case of the day, and nothing in the game needs one. k() is the only place that says how much.

const HATS := [["sn_colander", "The Colander", "It drains the bad ideas. It's been empty for YEARS.", "won"]]
const MEDALS := {"sn_book": ["Doctor Of Snacks", "It's a real degree. I laminated it.", "Discover every recipe."], "sn_fed": ["Head Chef", "They all said \"what's IN this\". They all had SECONDS.", "Bring all eight people what they're craving."], "sn_brown": ["The Brown Period", "Every great artist has one.", "Make Brown. Again. And again."]}
const LAST := 180.0
const REST := 120.0
## [id, name, colour, where it's found (nothing if he starts with it), what he thinks]
const SODAS := [["fizz", "Mountain Fizz", "8ad83a", [], "The mother of all sodas. Not MY mother. She's water."], ["cola", "Flat cola", "4a2418", [], "It's not flat. It's RESTING."], ["grape", "Grape Idea", "7a3ab8", [], "There's no grape in it. There's an IDEA of one."],
	["ginger", "Gingerish Ale", "d8b060", ["farm", 27.0, 38.6], "For the stomach. AGAINST the stomach, really."], ["swamp", "Fizzy lake water", "4a7a4a", ["lake", 42.0, 23.0], "I didn't add the bubbles."], ["expired", "Cola, 1987", "2a1a2a", ["east", 36.0, 46.4], "It's thicker than I remember. It remembers ME."]]
const DIPS := [["ranch", "Ranch", "f0ece0", [], "The only dressing with LAND."], ["queso", "Cold queso", "f0a830", [], "At this temperature it's a building material."], ["onion", "Onion dip", "d8c8a0", [], "I cry every time. It's the onion. It's NOT the onion."],
	["gravy", "Gravy", "8a5a34", ["pudding", 66.0, 64.4], "It's a dip if you BELIEVE."], ["fluff", "Marshmallow fluff", "f8d8e0", ["mall", 34.0, 33.0], "It got on the ceiling. I wasn't using the ceiling."], ["jam", "Angry blueberry jam", "4a3a8a", ["farm", 14.0, 30.0], "There was a wasp in it. There ISN'T now. I don't know."]]
const CRUNCH := [["chips", "Plain chips", "e8c860", [], "A blank canvas. With salt."], ["puffs", "Cheese puffs", "f08a2a", [], "It's ninety percent air. I've gone up a pant size on AIR."], ["pretzel", "Pretzels", "9a5a2a", [], "Bread that gave up on being straight."],
	["pickle", "Pickle chips", "7aa83a", ["mall", 14.0, 33.0], "A cucumber that's SEEN things."], ["jerky", "Jerky, 1974", "6a2a24", ["east", 66.0, 29.0], "It's older than me. It's more flexible than me."], ["candy", "Candy corn", "f0a030", ["fair", 50.0, 25.0], "It's always the same bag. There was only ever ONE bag."]]
## [id, name, soda, dip, crunch, the clue in the book, the power, the side effect, what he says when it's down]
const RECIPES := [
	["courage", "Liquid Courage (Soft)", "cola", "ranch", "chips", "What every bowling alley is made of. Everything plain, everything tired.", "people", "burp", "I could talk to a CASHIER. I could ask how their DAY was."],
	["mile", "The Green Mile An Hour", "fizz", "ranch", "puffs", "Bright green, bright white, bright orange. It should have a siren.", "pace", "squeak", "My legs are ahead of me. WAIT for me, legs."],
	["ahem", "Grape Expectations", "grape", "onion", "pretzel", "The purple one, the one that makes you cry, and a knot.", "learn", "hiccup", "I'm learning. I can feel it going IN. Hic."],
	["queso", "Queso Mundo", "fizz", "queso", "chips", "Green, gold and plain. Like the flag of somewhere hot.", "food", "truth", "I could eat a whole bench. I've looked at the bench. We've TALKED."],
	["weekend", "The Long Weekend", "cola", "onion", "puffs", "Flat, sad and orange. It's Monday tomorrow.", "thirst", "yawn", "I don't need water. I don't need ANYTHING. I need a FLOOR."],
	["squared", "Cheese Squared", "cola", "queso", "puffs", "Cheese. And then, for balance, cheese. With bubbles that aren't trying.", "bores", "orange", "I can explain cheese. I can explain ALL of it."],
	["ledger", "The Accountant", "grape", "ranch", "pretzel", "Purple ink, white paper, and a clip.", "learn", "numbers", "I've understood TAX. Quick, somebody ask me about TAX."],
	["reign", "Purple Rain Check", "grape", "queso", "chips", "Purple and gold and plain. He'll be king, but not today.", "people", "tall", "Everybody seems further down. It's respect. It's DOWNWARD respect."],
	["knot", "Knot Again", "fizz", "onion", "pretzel", "Green bubbles, tears, and something that's tied itself up.", "pace", "hiccup", "I've got a spring in my step. It's in the left one. I can feel the COIL."],
	["bog", "The Bog Standard", "swamp", "ranch", "pickle", "From the lake, past the salad bar, to the jar. Nearly all green.", "learn", "green", "The swamp's very old. It's told me THINGS. They're mostly about mud."],
	["feast", "Thanksgiving, Compressed", "ginger", "gravy", "pretzel", "The whole holiday through a straw: a settled stomach, a brown river, and bread.", "food", "yawn", "I'm full. I'm grateful. I'm having an argument with my UNCLE."],
	["travel", "The Time Traveler", "expired", "onion", "jerky", "An eighties drink, a seventies meat, and something to cry about.", "find", "olden", "I can see the past. It's got a lot of CARPET."],
	["camp", "Campfire Incident", "cola", "fluff", "pretzel", "Something white, on a stick, over something dark. Watch your eyebrows.", "bores", "sparks", "I know a story. It's about a man with a HOOK. It's four hours long."],
	["breakfast", "Breakfast, Allegedly", "ginger", "jam", "chips", "Toast, jam, and something for the stomach. There's no toast.", "thirst", "cluck", "It's the most important meal. I've had it at ELEVEN PM."],
	["ride", "Fair Warning", "grape", "fluff", "candy", "Purple, sticky, and from October. Go around twice.", "pace", "small", "WHEEE. I mean, noted."],
	["cow", "Cow 49", "ginger", "ranch", "jerky", "For the stomach, from the dairy, and from the cow herself.", "people", "moo", "I feel calm. I feel four stomachs' worth of CALM."],
	["fog", "Fog Machine", "swamp", "fluff", "puffs", "Lake, cloud and air. There's hardly anything there.", "learn", "bubbles", "I'm mist. Mist gets into EVERYTHING. That's how it learns."],
	["toolbox", "Dad's Toolbox", "expired", "queso", "pretzel", "An old can, some grout, and a bent bit you can't throw out.", "find", "clunk", "I know where things ARE. I can hear a screw rolling, in OHIO."],
	["screen", "Blue Screen", "fizz", "jam", "candy", "Green, then blue, then a bright little triangle. Have you tried turning it off?", "bores", "error", "I have SO much information. None of it's responding."],
	["sink", "The Unsinkable", "swamp", "gravy", "chips", "Two brown waters and a raft.", "thirst", "splash", "I'm at least sixty percent water. The rest is GRAVY."],
	["browner", "Three Browns", "cola", "gravy", "jerky", "Brown. Brown. BROWN. They said it couldn't be done. They said it SHOULDN'T.", "food", "burp", "It's got notes of brown. And then, at the end, a sort of brown."],
	["diplomat", "The Diplomat", "ginger", "onion", "pickle", "A calm drink, a good cry, and something sour, passed politely.", "people", "truth", "I see both sides. They're both WRONG. But I see them."],
	["abductee", "The Abductee", "grape", "jam", "puffs", "Purple, blue, and lighter than air.", "find", "float", "I'm not worried. I've been higher. By FORCE."],
	["tube", "The Lava Tube", "cola", "queso", "pretzel", "Black, then gold, then a twist. Don't touch the sides.", "bores", "sparks", "I've got pressure. I've got DEPTH. I've got a rumble."],
	["nurse", "School Nurse", "ginger", "onion", "chips", "\"Sip this. Have a cry. Eat something plain. Go back to class.\"", "food", "yawn", "I'm not sick. I'm just LOVED."],
	["envelope", "Sealed Envelope", "grape", "ranch", "chips", "Purple wax, white paper, and nothing inside.", "learn", "echo", "I know something. I know something. ...I'm not allowed to say WHAT."],
	["phone", "Party Line", "fizz", "queso", "puffs", "Green light, orange light, orange light. Somebody's calling.", "people", "ring", "Hello? HELLO? It's for me. It's from me."],
	["tide", "Low Tide", "swamp", "onion", "chips", "The lake's gone out. It's left a smell, and some flat things.", "find", "splash", "You can see what's on the BOTTOM of everything."],
	["attic", "Attic Floor", "expired", "jam", "puffs", "Old, and sticky, and mostly insulation.", "find", "clunk", "There's something up there. There's something up THERE, in my HEAD."],
	["purring", "The Commander's Reserve", "ginger", "gravy", "jerky", "What a cat would order, if a cat had a wallet.", "people", "purr", "I could knock a glass off a table. I could look right AT you, while I did it."],
	["birthday", "Somebody's Birthday", "fizz", "fluff", "candy", "Loud, then soft, then a handful of something orange. Make a wish.", "pace", "bubbles", "It's MY birthday. It isn't. It's got the FEELING, though."],
	["museum", "Gift Shop Only", "expired", "ranch", "pickle", "From behind the glass. A relic, some marble, and a little green souvenir.", "learn", "olden", "I've learned so much. I've learned where the EXIT is."],
	["wizard", "The Wizard's Lunchbox", "grape", "gravy", "candy", "Purple robe, brown bread, and a pointy orange hat.", "bores", "green", "I've got LORE. It's coming out whether you want it or not."],
	["canoe", "Two In A Canoe", "swamp", "jam", "jerky", "On the lake, all day, with a sandwich and something your uncle dried.", "thirst", "hiccup", "I paddled on one side. I've been here before. I've been HERE before."],
	["quiet", "The Quiet Car", "cola", "fluff", "chips", "Nothing in it makes a noise. Not even the bubbles. Not even the CRUNCH.", "learn", "echo", "Shh. ...Shh. That was the drink."],
	["last", "Everything Must Go", "expired", "fluff", "candy", "The oldest can, the softest jar, and the worst corn.", "pace", "all", "I regret the order. I'd do it again in the SAME order."],
]
## [what it says it does, on the card]
const POWERS := {"people": "People tire you out a bit less", "pace": "You walk and run a bit faster", "learn": "You get better at things a bit sooner", "food": "Food does a bit more good", "thirst": "Fizz lasts a bit longer", "bores": "You explain people to sleep a bit quicker", "find": "You feel it when there's something left to find", "none": "Nothing. It's just brown"}
const SIDES := {"burp": "Fizzing. You can hear it", "squeak": "Your shoes squeak", "hiccup": "Hiccups", "truth": "Honesty", "yawn": "Yawning", "orange": "Everything's orange", "numbers": "Counting", "tall": "Slightly too tall", "green": "Glowing", "olden": "Speaking like it's 1880", "sparks": "Smoking", "cluck": "Clucking", "small": "Slightly too small", "moo": "Mooing", "bubbles": "Bubbles", "clunk": "Clunking", "error": "Errors", "splash": "Sloshing", "float": "Not quite touching the floor", "echo": "An echo", "ring": "Ringing", "purr": "Purring", "all": "All of them"}
## What comes out of him: [sound, lines]
const NOISES := {
	"burp": ["fizz", ["Psssht. ...That was me. I've been OPENED.", "I'm carbonated. If anybody shakes my hand, stand BACK.", "Listen. No, listen. That's my ELBOWS."]],
	"squeak": ["squeak", ["That's not me. That's the SHOES.", "Squeak. Squeak. I'm a very large dog toy.", "I can't sneak up on anybody. I can't sneak up on MYSELF."]],
	"hiccup": ["pop", ["HIC.", "HIC. I'm f- HIC. Fine.", "Everybody says hold your breath. I'm HIC. Holding it."]],
	"truth": ["ding", ["I've never read the terms and conditions. I clicked AGREE.", "I don't like that hat. I've said I do. I DON'T.", "I waved at a man, and he was waving at somebody else. In 1998. I think about it DAILY.", "I don't know what a mortgage is. At this point I can't ask."]],
	"yawn": ["sleep", ["Hhhaaaaauuugh.", "I'm just resting my WHOLE FACE.", "If I lie down on this sidewalk, that's legal. I've checked."]],
	"orange": ["munch", ["I touched my glasses. It's all orange. It's all orange NOW.", "I've left a handprint on Tuesday.", "It doesn't wash off. It has to be FORGIVEN."]],
	"numbers": ["tick", ["Eleven steps. Twelve. I've lost count. ONE.", "That's four windows. That's an EVEN number of windows.", "There are eighty two cracks in this path. I'm billing for it."]],
	"olden": ["creak", ["Forsooth, a HATCHBACK.", "Good morrow. Wherefore is the bus?", "I'll have thee know I've paid for that mule."]],
	"sparks": ["fizz", ["Is something burning? Is it me? It's a BIT me.", "It's not smoke. It's STEAM. From the smoke.", "Don't worry. I'm mostly out."]],
	"cluck": ["cluck", ["Buk.", "Buk buk. I don't know why I said that. BUK.", "I had the sudden urge to sit on something. Carefully."]],
	"moo": ["moo", ["Moo.", "Excuse me. MOO. Excuse me.", "I looked at some grass. I looked at it like it was a MENU."]],
	"bubbles": ["pop", ["Bubbles. Out of the EARS. That's new.", "I said a word, and it floated off. I'll need that word.", "Pop. That was a good thought, too."]],
	"clunk": ["clunk", ["Clunk. That was my KNEE.", "Something's come loose. I'll find out what when I sit down.", "I need a quarter turn to the left. All of me."]],
	"error": ["beep", ["NORB HAS STOPPED RESPONDING. ...I'm back.", "Forty percent. Forty percent. Forty one.", "Are you sure you want to walk? YES. NO. CANCEL."]],
	"splash": ["splash", ["I sloshed. I turned left, and it turned LATER.", "There's a tide in me. It's going OUT.", "Don't shake me."]],
	"echo": ["hoot", ["Hello. Hello. hello.", "I said it once. Said it once. It once.", "I'm not repeating myself. Repeating myself."]],
	"ring": ["ring", ["Is anybody going to GET that? ...It's me.", "I'm ringing. I'll call me back.", "Leave a message. After the ring. I'm the ring."]],
	"purr": ["purr", ["Prrrrr. Don't. Don't say ANYTHING.", "I saw a sunbeam. I got in it.", "Somebody scratched behind my ear. It was me."]],
	"tall": ["whir", ["I can see on top of the fridge. From OUT here.", "Is it cold up there? It's cold up HERE."]],
	"small": ["squeak", ["The curb's gotten ambitious.", "I'm still me. I'm just me from further AWAY."]],
	"green": ["hum", ["I'm lit. I'm actually lit. I'm a NIGHT LIGHT.", "A moth landed on me. We had a moment."]],
	"float": ["whoosh", ["I'm not touching the ground. The ground hasn't NOTICED.", "If I sneeze, I'm in the next county."]]}
## [who, what they're after, how they put it, once they've had it]
const WANTS := [
	["Tammy", "courage", "I grew up behind the shoe counter at the lanes, hon. I'd give a week's tips to TASTE it again.", "That's it. That's lane four, on a Friday. I could tell you everybody's shoe size."],
	["Hank", "queso", "I had a drink once, on a beach. It was green and gold, and it was crunchy at the end. I was so happy, I moved to the MIDDLE.", "There it is. There's the beach. I can hear the, the... that's the ice machine. Leave me with it."],
	["Lonesome Lou", "weekend", "You know Sunday night? When it's gone all flat, and there's one sad puff in the bowl? I'd DRINK that, son.", "Mm. Sunday, 9 PM. School in the morning. Beautiful."],
	["Marjorie", "ledger", "I want something with a clip in it. Purple. Neat. I don't want to DISCUSS it.", "Acceptable. I'll take another. In triplicate."],
	["Clarence", "feast", "I work every holiday, sir. The trains don't stop. I've often thought: if only one could have the whole dinner on the MOVE.", "My word. Turkey, gravy, and a row with my brother. All in one sip."],
	["Doris", "diplomat", "All day long I say \"next\". I'd like something that'll help me say \"next\" NICELY.", "Oh, that's sour. Oh, that's sad. Oh, I feel WONDERFUL. NEXT, sweetheart!"],
	["Ranger Peg", "bog", "I've looked at that lake for thirty years. I'd like to know what it's THINKING.", "Hm. It's thinking \"pickles\". I always said so."],
	["Earl", "sink", "My wife made a thing with gravy, in the boat. It got wet. It was the best thing I ever ate. Never could say WHY.", "It's the lake. The lake was the secret. Fifty three years, and it was the LAKE."],
]


static func box() -> Dictionary:
	return Extras.box("snacks")


static func sub(k: String) -> Dictionary:
	if not box().has(k): box()[k] = {}
	return box()[k]


static func ready() -> bool:
	return G.did("files") and G.hero == "Norb" and G.special == "" and Pace.open("snacks")


static func find(id: String) -> Array:
	for q: Array in RECIPES:
		if q[0] == id: return q
	return []


static func what(a: String, b: String, c: String) -> String:
	for q: Array in RECIPES:
		if q[2] == a and q[3] == b and q[4] == c: return q[0]
	return "brown"


static func has(q: Array) -> bool:
	return q[3].is_empty() or sub("got").has(q[0])


static func made() -> int:
	return RECIPES.filter(func(q: Array) -> bool: return sub("made").has(q[0])).size()


static func fed() -> int:
	return sub("fed").size()


static func medal(id: String) -> bool:
	match id:
		"sn_book": return made() == RECIPES.size()
		"sn_fed": return fed() == WANTS.size()
		"sn_brown": return int(box().get("browns", 0)) >= 10
	return false


## What he's under, if it's still going and he's somewhere it counts.
static func on() -> String:
	if G.special != "" or G.hero != "Norb" or not G.extra.has("snacks"): return ""
	return String(box().get("on", "")) if G.seconds < float(box().get("until", 0.0)) else ""


static func power() -> String:
	var q := find(on())
	return "" if q.is_empty() else q[6]


## What to multiply something by. A tenth, one way or the other, or nothing at all.
static func k(which: String) -> float:
	if power() != which or Game.me == null or not Game.me.story.cases_open(): return 1.0
	return 0.9 if which in ["people", "thirst"] else 1.1


# ================================================================ where it all is

static func people(p: Place) -> void:
	if not ready(): return
	for q: Array in SODAS + DIPS + CRUNCH:
		if not has(q) and q[3][0] == p.key and not p.things.has("sn_in_" + q[0]):
			var at := p.nearest_free(Vector3(q[3][1], 0, q[3][2]))
			p.put("sn_find", at.x, at.z, 20, {"c": q[2], "n": 0 if q in SODAS else (1 if q in DIPS else 2)}, {"id": "sn_in_" + q[0], "name": q[1], "free": true, "reach": 1.2})
	if p.key == "basement" and not p.things.has("sn_table"):
		var at := Lair.spot_of("sn_table", [4.25, 9.4, 0.0])
		p.put("sn_table", at[0], at[1], at[2], {}, {"id": "sn_table", "name": "Snack Laboratory", "reach": 1.5})
		p._mark_paths()


static func verb(id: String) -> String:
	if id.begins_with("sn_in_"): return "Take it. For science"
	return "Do science" if id == "sn_table" else ""


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "sn_colander": return false
	m.cyl(Vector3(0, y - 0.02, 0), 0.21, 0.17, 0.09, Color("b8bec4"), 0, 0, 14).cyl(Vector3(0, y + 0.07, 0), 0.17, 0.08, 0.08, Color("c4cad0"), 0, 0, 14).cyl(Vector3(0, y - 0.03, 0), 0.23, 0.23, 0.015, Color("9aa0a6"), 0, 0, 14)
	for i in 12: m.ball(Vector3(cos(i * TAU / 12) * 0.186, y + 0.03 + 0.03 * (i % 2), sin(i * TAU / 12) * 0.186), Vector3(0.014, 0.014, 0.014), Color("3a3e42"))
	for x: float in [-0.25, 0.25]: m.box(Vector3(x, y - 0.01, 0), Vector3(0.05, 0.015, 0.1), Color("9aa0a6"))
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("sn_in_"):
		for q: Array in SODAS + DIPS + CRUNCH:
			if "sn_in_" + q[0] == id:
				sub("got")[q[0]] = true
				g.place.remove(id)
				g.near = ""
				Sound.play("item")
				g.ui.toast(q[1], "For the Snack Laboratory, in the basement.", Color("ffb070"))
				g.bark(q[4])
		G.save()
	elif id == "sn_table": await _lab(s)
	else: return false
	return true


static func _lab(s: Story) -> void:
	var g := s.g
	if not box().has("met"):
		box()["met"] = true
		await g.talk([["Norb", "A soda. A dip. A crunch. Separately, they're lunch."], ["Norb", "TOGETHER, they're SCIENCE."], ["Mom", "Is that my good card table, hon?"], ["Norb", "It's a LABORATORY, Mother."]])
	var m := Mix.new()
	var score := await g.play(m)
	if score < 0.0: return
	await _mixed(s, m.pick, score)


static func _mixed(s: Story, pick: Array, score: float) -> void:
	var g := s.g
	var id := what(pick[0], pick[1], pick[2])
	if id == "brown":
		box()["browns"] = int(box().get("browns", 0)) + 1
		Sound.play("groan", -6.0)
		var near := RECIPES.any(func(q: Array) -> bool: return not sub("made").has(q[0]) and int(q[2] == pick[0]) + int(q[3] == pick[1]) + int(q[4] == pick[2]) == 2)
		await g.talk([["Norb", Fresh.of(["It's Brown.", "It's gone Brown. It's a KIND of Brown.", "Brown. We meet again.", "I had such hopes for that. They were Brown.", "It's Brown. But it's TRYING.", "That's Brown, with a bit of an accent."])], ["Norb", "Two thirds of that was RIGHT, though. I can taste a better drink behind it." if near else "It isn't even close to anything. It's a drink with no NEIGHBORS."]])
		G.save()
		return
	var q := find(id)
	var first := not sub("made").has(id)
	sub("made")[id] = int(sub("made").get(id, 0)) + 1
	Sound.play("win" if first else "good")
	if first: g.ui.toast("New recipe: " + q[1], "%d of %d in the book." % [made(), RECIPES.size()], Color("ffb070"))
	var rest := float(box().get("rest", 0.0)) - G.seconds
	g.lock()
	await g.say("Norb", "%s. %s." % [q[1], ["It's got lumps", "It's a bit off", "It's perfect"][clampi(int(score * 3.0), 0, 2)]])
	var i := await g.ask(["Drink it", "Save it for somebody", "(Pour it down the sink. Salute.)"])
	g.hush()
	g.loose()
	if i == 1:
		box()["carry"] = id
		g.ui.toast(q[1], "In a jar, in the coat. It's moving.", Color("ffb070"))
	elif i == 0:
		if rest > 0.0: g.bark("Not yet. The last one's still DECIDING.")
		else: drink(g, id, score)
	if made() == RECIPES.size() and first: await g.talk([["Norb", "That's the last one. That's the whole BOOK."], ["Norb", "They said I'd never amount to anything. I've amounted to THIRTY SIX things."]])
	G.save()


static func drink(g: Game, id: String, score := 1.0) -> void:
	var q := find(id)
	var secs := LAST * (0.7 + 0.3 * score) # poured badly, it wears off sooner
	box()["on"] = id
	box()["until"] = G.seconds + secs
	box()["rest"] = G.seconds + secs + REST
	_next = 6.0
	Sound.play("fizz")
	g.ui.toast("%s, for about %d minutes" % [POWERS[q[6]], roundi(secs / 60.0)], "Side effect: %s." % SIDES[q[7]], Color("ffb070"))
	g.bark(q[8])


# ================================================================ what it does to him

static var _next := 6.0
static var _was := "" # the side effect that shows on him, so that it can be taken off again
static var _bits: Node3D


static func tick(g: Game, dt: float) -> void:
	if not G.extra.has("snacks") or g.norb == null: return
	var id := on() if g.story.cases_open() else ""
	if id == "":
		if _was != "": _off(g)
		if String(box().get("on", "")) != "" and G.seconds >= float(box().get("until", 0.0)):
			box()["on"] = ""
			G.fizz = maxf(0.15, G.fizz - 0.12)
			Sound.play("groan", -6.0)
			g.bark(Fresh.of(["It's worn off. I can feel my own CHIN again.", "And there's the bill.", "It's over. It wants to say goodbye. PERSONALLY.", "That's it gone. I can hear my normal ears again.", "I'm back to regular. It's a bit quiet in here.", "It's worn off. I was somebody ELSE for a minute. I liked him."]))
		return
	var q := find(id)
	var side: String = q[7]
	if side == "all": side = ["burp", "moo", "cluck", "squeak", "float", "green", "olden", "clunk"][int(G.seconds / 25.0) % 8]
	if side != _was:
		_off(g)
		_was = side
		_dress(g, side)
	var tall_: float = {"tall": 1.16, "small": 0.8}.get(side, 1.0) * g.norb.tall
	g.norb.scale = g.norb.scale.lerp(Vector3.ONE * tall_, minf(1.0, dt * 3.0))
	if side == "float": g.norb.position.y = 0.16 + sin(G.seconds * 2.2) * 0.05
	if is_instance_valid(_bits) and _bits.is_inside_tree():
		_bits.global_position = g.norb.global_position
		for i in _bits.get_child_count():
			var n := _bits.get_child(i) as Node3D
			if n is MeshInstance3D: n.position = Vector3(sin(i * 2.1 + G.seconds) * 0.35, 1.1 + fposmod(G.seconds * 0.5 + i * 0.22, 1.3), cos(i * 1.7 + G.seconds * 0.8) * 0.35)
	_next -= dt
	if _next > 0.0: return
	_next = randf_range(14.0, 22.0)
	Sound.play(NOISES[side][0], -7.0)
	if side == "hiccup":
		var up := g.norb.create_tween()
		up.tween_property(g.norb, "position:y", 0.28, 0.09)
		up.tween_property(g.norb, "position:y", 0.0, 0.12)
	if q[6] == "find" and randf() < 0.6: g.bark(_left(g.place))
	else: g.bark(Fresh.of(NOISES[side][1]))


static func _dress(g: Game, side: String) -> void:
	if side not in ["green", "orange", "bubbles", "sparks"]: return
	_bits = Node3D.new()
	g.place.add_child(_bits)
	if side in ["green", "orange"]:
		_bits.add_child(Kit.lamp(Vector3(0, 1.1, 0.3), Color("7aff6a") if side == "green" else Color("ff9a3a"), 1.6, 3.2))
		return
	for i in 7:
		var m := Kit.Mesher.new()
		var r := 0.03 + 0.012 * (i % 3)
		m.ball(Vector3.ZERO, Vector3(r, r, r), Color("c8e8ff") if side == "bubbles" else Color("6a6668"), 0, 0.5 if side == "bubbles" else 0.0)
		_bits.add_child(Kit.show(m.done()))


static func _off(g: Game) -> void:
	_was = ""
	g.norb.scale = Vector3.ONE * g.norb.tall
	g.norb.position.y = 0.0
	if is_instance_valid(_bits): _bits.queue_free()
	_bits = null


## What there is still to pick up in this place. It's a feeling, not a map.
static func _left(p: Place) -> String:
	var n := 0
	for id: String in p.things:
		if id.begins_with("mt_pack") or id.begins_with("mt_fig_") or id.begins_with("lr_curb_") or id.begins_with("lr_crate") or id.begins_with("sn_in_") or id == "bl_tape": n += 1
	if n == 0: return "My elbow's quiet. There's nothing left to find around here."
	return "My elbow's tingling. There's something around here I haven't picked up." if n == 1 else "My elbow's tingling. There are %d things around here I haven't picked up." % n


# ================================================================ other people's stomachs

static func chat(s: Story, who: String) -> Array:
	if made() < 2: return []
	for q: Array in WANTS:
		if q[0] == who and not sub("fed").has(who): return [["Talk about snacks", func() -> void: await _offer(s, q)]]
	return []


static func _offer(s: Story, q: Array) -> void:
	var g := s.g
	var c := String(box().get("carry", ""))
	sub("asked")[q[0]] = true
	if c == "":
		await g.talk([["Norb", "If you could drink ANYTHING. With lumps in."], [q[0], q[2]], ["Norb", "Say no more. Actually, no. That was exactly enough."]])
		return
	g.lock()
	await g.say(q[0], q[2])
	var i := await g.ask(["Hand over the %s" % find(c)[1], "(Keep it in the coat)"])
	g.hush()
	g.loose()
	if i != 0: return
	Sound.play("fizz")
	if c != q[1]:
		await g.talk([[q[0], "...No. But it's very BRAVE."], ["Norb", "I'll take that back. It's still good. It's still MOVING."]])
		return
	box()["carry"] = ""
	sub("fed")[q[0]] = true
	G.points += 1
	Traits.learn("talk", 3.0)
	Sound.play("win")
	await g.talk([[q[0], q[3]]])
	g.ui.toast("%d of %d cravings" % [fed(), WANTS.size()], "And a Good Boy Point, for sharing.", Color("ffb070"))
	if fed() == WANTS.size(): await s._new_hat("sn_colander")
	G.save()


static func robot(g: Game) -> void:
	var s := g.story
	var seen := {}
	for q: Array in RECIPES: # they're all different, and all made of real things
		var key := "%s %s %s" % [q[2], q[3], q[4]]
		if seen.has(key) or not POWERS.has(q[6]) or not SIDES.has(q[7]): push_error("ROBOT FAILED recipe %s" % q[0])
		seen[key] = true
		for i in 3:
			if not [SODAS, DIPS, CRUNCH][i].any(func(r: Array) -> bool: return r[0] == q[2 + i]): push_error("ROBOT FAILED no such thing: " + q[2 + i])
	for q: Array in WANTS:
		if find(q[1]).is_empty(): push_error("ROBOT FAILED %s wants nothing" % q[0])
	for p: String in ["pudding", "farm", "east", "mall", "lake", "fair"]:
		await g.go(p, g.get_place(p).spots.keys()[0])
		g.ui.fade(0.0, 0.0)
		for id: String in g.place.things.keys():
			if id.begins_with("sn_in_"):
				var at: Vector3 = g.place.things[id].at
				var way := g.place.path(g.norb.position, at)
				if way.is_empty() or way[-1].distance_to(at) > 1.2: push_error("ROBOT FAILED can't walk to %s in %s" % [id, p])
				await use(s, id)
	if sub("got").size() != 9: push_error("ROBOT FAILED found %d of 9" % sub("got").size())
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	await _lab(s)
	await _mixed(s, ["fizz", "queso", "pretzel"], 1.0)
	for i in 10: box()["browns"] = i + 1
	s.right = 1
	for q: Array in RECIPES: await _mixed(s, [q[2], q[3], q[4]], 1.0)
	s.right = 0
	for q: Array in WANTS:
		box()["carry"] = "last"
		await _offer(s, q)
		box()["carry"] = q[1]
		await _offer(s, q)
	s.right = -1
	# every one of them, drunk: what it does, that it's never more than a tenth, and that it comes off again
	for q: Array in RECIPES:
		box()["rest"] = 0.0
		drink(g, q[0])
		for i in 40:
			_next -= 1.0
			await g.get_tree().process_frame
		var n := 0
		for w: String in ["people", "pace", "learn", "food", "thirst", "bores"]:
			if absf(k(w) - 1.0) > 0.101: push_error("ROBOT FAILED %s is too strong" % q[0])
			n += int(k(w) != 1.0)
		if n != int(q[6] != "find"): push_error("ROBOT FAILED %s does %d things" % [q[0], n])
		G.special = "claus" # and nothing at all in the other games
		if k(q[6]) != 1.0: push_error("ROBOT FAILED %s gets out" % q[0])
		G.special = ""
		box()["until"] = 0.0
		for i in 3: await g.get_tree().process_frame
		if on() != "" or _was != "" or absf(g.norb.scale.y - g.norb.tall) > 0.01 or g.norb.position.y > 0.3: push_error("ROBOT FAILED %s doesn't wear off" % q[0])
	for id: String in MEDALS:
		if not medal(id): push_error("ROBOT FAILED no medal " + id)


# ================================================================ the laboratory
class Mix extends Mini:
	## Pick three. Pour them to the line. Then give it a shake, but not TOO much of a shake.
	var pick := ["", "", ""]
	var col := 0
	var at_ := [0, 0, 0]
	var stage_ := 0 # 0 choosing, 1 pouring, 2 shaking, 3 done
	var page := -1 # the book, when it's open
	var n := 0 # which one's being poured
	var level := 0.0
	var pours: Array = [] # how high each one came
	var marks: Array = []
	var held := false
	var good := 0.0
	var froth := 0.0
	var shake := 0.0
	var last := 0
	var left := 9.0
	var said := "A soda, a dip and a crunch."

	func matters() -> int: return 1

	func shelf(i: int) -> Array: return [Snacks.SODAS, Snacks.DIPS, Snacks.CRUNCH][i]

	func auto() -> void:
		pick = ["cola", "ranch", "chips"]
		end(1.0)

	func cell(c: int, i: int) -> Rect2: return Rect2(area.position + Vector2(24 + c * 196, 104 + i * 58), Vector2(186, 50))

	func book() -> Rect2: return Rect2(area.position + Vector2(626, 58), Vector2(230, 424))

	func entry() -> Array: return Snacks.RECIPES[posmod(page, Snacks.RECIPES.size())]

	func step(dt: float) -> void:
		if stage_ == 1:
			if held and not (Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)): # let go, maybe with the menu up
				held = false
				if level > 0.02: poured() # and a tap isn't a pour
			if held: level += dt * [0.42, 0.3, 0.52][n] * Blade.by(0.75, 1.0) * (1.0 + 0.35 * sin(t * 7.0 + n)) # the dip comes in lumps
			if level > 1.0: poured()
		elif stage_ == 2:
			left -= dt
			froth = maxf(0.0, froth - dt * 0.34)
			if froth > 0.45 and froth < 0.45 + Blade.by(0.42, 0.3): shake += dt / 2.6
			if froth >= 1.0:
				said = "It got on the ceiling. The ceiling's DELICIOUS."
				Sound.play("splash")
				good -= 0.35
				finish()
			elif shake >= 1.0: finish()
			elif left <= 0.0:
				good -= 0.2
				finish()

	func finish() -> void:
		stage_ = 3
		Sound.play("fizz")
		end(clampf(good, 0.0, 1.0), 0.9)

	func poured() -> void:
		var off := absf(level - marks[n])
		good += clampf(1.0 - off / Blade.by(0.34, 0.24), 0.0, 1.0) / 3.0
		said = ["Exactly right. I didn't even BREATHE.", "Close enough for a snack.", "That's a lot of that.", "That's a HINT of that."][0 if off < 0.04 else (1 if off < 0.12 else (2 if level > marks[n] else 3))]
		Sound.play("good" if off < 0.12 else "bonk", -6.0)
		pours.append(minf(level, 1.0))
		level = 0.0
		held = false
		n += 1
		if n == 3:
			stage_ = 2
			said = "Now shake it. Keep it in the green."

	func go() -> void:
		for i in 3: pick[i] = shelf(i)[at_[i]][0]
		marks = [randf_range(0.5, 0.85), randf_range(0.35, 0.75), randf_range(0.5, 0.85)]
		stage_ = 1
		said = "Hold it to pour. Let go at the line."
		Sound.play("clunk", -8.0)

	func rolls() -> Array: return ["up", "down", "left", "right"] if stage_ == 0 else []

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25: return
		var click: bool = e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT
		if stage_ == 0: _choosing(e, click and e.pressed)
		elif stage_ == 1:
			if e.is_action_pressed("g_use") or (click and e.pressed): held = true
			elif e.is_action_pressed("g_back"): end(-1.0)
			else: return
			get_viewport().set_input_as_handled()
		elif stage_ == 2:
			var d := 1 if e.is_action_pressed("g_right") else (-1 if e.is_action_pressed("g_left") else 0)
			if (click and e.pressed) or e.is_action_pressed("g_use"): d = -last if last != 0 else 1
			if d == 0 or d == last: return
			last = d
			froth += 0.15
			Sound.play("shake", -10.0, 0.8 + froth * 0.5)
			get_viewport().set_input_as_handled()

	func _choosing(e: InputEvent, click: bool) -> void:
		if e is InputEventMouseMotion:
			for c in 3:
				for i in 6:
					if cell(c, i).has_point(mouse_at(e)): col = c
			return
		if click:
			for c in 3:
				for i in 6:
					if cell(c, i).has_point(mouse_at(e)): choose(c, i)
			if col == 3 or Rect2(area.position + Vector2(24, 460), Vector2(578, 44)).has_point(mouse_at(e)): go()
			elif book().has_point(mouse_at(e)): page = posmod(page + (1 if mouse_at(e).x > book().get_center().x else -1), Snacks.RECIPES.size())
			return
		if e.is_action_pressed("g_right"): col = (col + 1) % 3
		elif e.is_action_pressed("g_left"): col = (col + 2) % 3
		elif e.is_action_pressed("g_down"): choose(col, at_[col] + 1, 1)
		elif e.is_action_pressed("g_up"): choose(col, at_[col] - 1, -1)
		elif e.is_action_pressed("g_next"): page = posmod(page + 1, Snacks.RECIPES.size())
		elif e.is_action_pressed("g_prev"): page = posmod(page - 1, Snacks.RECIPES.size())
		elif e.is_action_pressed("g_use"): go()
		elif e.is_action_pressed("g_back"): end(-1.0)
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -12.0)

	## Only what he's got. Going past the ones he hasn't, if he's using the keys.
	func choose(c: int, i: int, way := 0) -> void:
		col = c
		i = posmod(i, 6)
		while way != 0 and not Snacks.has(shelf(c)[i]): i = posmod(i + way, 6)
		if Snacks.has(shelf(c)[i]):
			at_[c] = i
			said = shelf(c)[i][4]
		else: said = "It's out there. In a town that doesn't know what it's HOLDING."

	func _draw() -> void:
		frame("THE SNACK LABORATORY", ["%s: choose. [%s] [%s]: the book. %s: mix it. %s: leave it" % [Controls.key("move"), Controls.key("prev"), Controls.key("next"), Controls.key("use"), Controls.key("back")], "%s: hold to pour, let go at the line. %s: leave it" % [Controls.key("use"), Controls.key("back")], "Left, right, left, right. Not too hard.", ""][stage_])
		if stage_ == 0: _shelves()
		else: _bench()

	func _shelves() -> void:
		for c in 3:
			text(area.position + Vector2(28 + c * 196, 88), ["Soda", "Dip", "Crunch"][c], 22, UI.AMBER if c == col else UI.DIM, Kit.bold)
			for i in 6:
				var q: Array = shelf(c)[i]
				var r := cell(c, i)
				var got := Snacks.has(q)
				draw_rect(r, Color("24352d") if at_[c] == i else Color("1b1e20"))
				if at_[c] == i: draw_rect(r, UI.GREEN if c == col else UI.LINE, false, 2)
				if got: jar(r.position + Vector2(20, 25), Color(q[2]), c)
				var s: String = q[1] if got else "???"
				var px := 19
				while Kit.ui.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > 138: px -= 1
				text(r.position + Vector2(42, 31), s, px, UI.TEXT if got else UI.DIM)
		draw_string(Kit.hand, area.position + Vector2(28, 484), said, HORIZONTAL_ALIGNMENT_LEFT, 580, 22, UI.AMBER)
		var b := book()
		draw_rect(b, Color("e8dfc4"))
		draw_rect(Rect2(b.position, Vector2(12, b.size.y)), Color("8a2f2a"))
		var at := b.position + Vector2(26, 36)
		text(at, "Recipes: %d of %d" % [Snacks.made(), Snacks.RECIPES.size()], 22, Color("8a2f2a"), Kit.bold)
		if page < 0:
			draw_multiline_string(Kit.hand, at + Vector2(0, 44), "Every page is a clue. I wrote them in my SLEEP.\n\n%s and %s turn the page." % [Controls.key("prev"), Controls.key("next")], HORIZONTAL_ALIGNMENT_LEFT, 192, 21, 9, Color("3a342c"))
			return
		var q := entry()
		var known := Snacks.sub("made").has(q[0])
		var able := Snacks.has(row_of(0, q[2])) and Snacks.has(row_of(1, q[3])) and Snacks.has(row_of(2, q[4]))
		draw_multiline_string(Kit.bold, at + Vector2(0, 40), "%d. %s" % [posmod(page, Snacks.RECIPES.size()) + 1, q[1] if known else "?????"], HORIZONTAL_ALIGNMENT_LEFT, 192, 21, 2, Color("2a2420"))
		if known:
			for i in 3: text(at + Vector2(0, 98 + i * 26), "- " + row_of(i, q[2 + i])[1], 18, Color("3a342c"))
			draw_multiline_string(Kit.ui, at + Vector2(0, 198), Snacks.POWERS[q[6]] + ".", HORIZONTAL_ALIGNMENT_LEFT, 192, 18, 3, Color("2a6a3a"))
			draw_multiline_string(Kit.ui, at + Vector2(0, 278), "But: " + Snacks.SIDES[q[7]].to_lower() + ".", HORIZONTAL_ALIGNMENT_LEFT, 192, 18, 3, Color("a8322a"))
		else:
			draw_multiline_string(Kit.hand, at + Vector2(0, 100), q[5], HORIZONTAL_ALIGNMENT_LEFT, 192, 21, 8, Color("3a342c"))
			if not able: draw_multiline_string(Kit.ui, at + Vector2(0, 338), "I don't have everything for this one yet.", HORIZONTAL_ALIGNMENT_LEFT, 192, 16, 2, Color("8a8068"))

	func row_of(c: int, id: String) -> Array:
		for q: Array in shelf(c):
			if q[0] == id: return q
		return shelf(c)[0]

	func jar(p: Vector2, c: Color, kind: int) -> void:
		if kind == 0:
			draw_rect(Rect2(p - Vector2(8, 13), Vector2(16, 26)), c)
			draw_rect(Rect2(p - Vector2(8, 15), Vector2(16, 3)), Color("b8bec4"))
			draw_rect(Rect2(p - Vector2(8, 4), Vector2(16, 6)), c.lightened(0.45))
		elif kind == 1:
			draw_rect(Rect2(p - Vector2(12, 4), Vector2(24, 15)), Color("d8d4c8"))
			draw_circle(p - Vector2(0, 4), 11, c)
		else:
			draw_colored_polygon(PackedVector2Array([p + Vector2(-10, -13), p + Vector2(10, -13), p + Vector2(12, 13), p + Vector2(-12, 13)]), c.darkened(0.15))
			draw_circle(p, 6, c.lightened(0.35))

	func _bench() -> void:
		var a := area.position
		draw_rect(Rect2(a + Vector2(22, 400), Vector2(836, 84)), Color("5a4230"))
		draw_rect(Rect2(a + Vector2(22, 400), Vector2(836, 8)), Color("7a5a40"))
		var wob := Vector2(last * 13.0 * maxf(0.0, froth), 0) if stage_ == 2 else Vector2.ZERO
		var jar_ := Rect2(a + Vector2(340, 110) + wob, Vector2(200, 292))
		draw_rect(jar_, Color(0.8, 0.9, 1.0, 0.08))
		var each := (jar_.size.y - 16) / 3.0
		var y := jar_.end.y - 5
		var all := pours.duplicate()
		if stage_ == 1: all.append(level)
		for i in all.size():
			var h: float = all[i] * each
			var c := Color(row_of(i, pick[i])[2])
			if stage_ >= 2: c = c.lerp(Color(row_of(0, pick[0])[2]).lerp(Color(row_of(1, pick[1])[2]), 0.5), shake)
			draw_rect(Rect2(Vector2(jar_.position.x + 5, y - h), Vector2(190, h)), c)
			if i == 2 and shake < 0.6:
				for j in int(h / 9.0): draw_circle(Vector2(jar_.position.x + 22 + (j * 53) % 158, y - 8 - (j * 9) % maxi(1, int(h - 8))), 9, c.lightened(0.25 if j % 2 else -0.15))
			if i == 0: for j in 9: draw_circle(Vector2(jar_.position.x + 16 + (j * 47) % 170, y - fposmod(t * 34 + j * 23, maxf(1.0, h))), 3, Color(1, 1, 1, 0.45))
			if stage_ == 1 and i == n:
				var line: float = y - marks[n] * each
				for j in 10: draw_line(Vector2(jar_.position.x - 12 + j * 23, line), Vector2(jar_.position.x + j * 23, line), UI.GREEN, 3)
			y -= h
		if stage_ == 1 and held: draw_rect(Rect2(Vector2(jar_.get_center().x - 9, a.y + 84), Vector2(18, maxf(0, y - a.y - 84))), Color(row_of(n, pick[n])[2]))
		if stage_ >= 2:
			for j in int(froth * 26): draw_circle(Vector2(jar_.position.x + 12 + (j * 41) % 178, y - 4 - (j * 17) % int(8 + froth * 60)), 10, Color(1, 0.97, 0.9, 0.9))
		draw_rect(jar_, Color(0.85, 0.93, 1.0, 0.75), false, 5)
		draw_line(jar_.position + Vector2(24, 30), jar_.position + Vector2(24, 210), Color(1, 1, 1, 0.3), 7)
		if stage_ == 1:
			for i in 3:
				text(a + Vector2(40, 130 + i * 44), row_of(i, pick[i])[1], 22, UI.AMBER if i == n else (UI.DIM if i > n else UI.GREEN), Kit.bold)
		else:
			var g_ := Rect2(a + Vector2(610, 120), Vector2(44, 260))
			draw_rect(g_, Color("1b1e20"))
			var w := Blade.by(0.42, 0.3)
			draw_rect(Rect2(g_.position + Vector2(0, g_.size.y * (1.0 - 0.45 - w)), Vector2(44, g_.size.y * w)), Color("2a6a44"))
			draw_rect(Rect2(g_.position + Vector2(4, g_.size.y * (1.0 - minf(1.0, froth))), Vector2(36, g_.size.y * minf(1.0, froth))), Color(1, 0.95, 0.8, 0.8))
			draw_rect(g_, UI.LINE, false, 2)
			text(g_.position + Vector2(60, 26), "Mixed", 22, UI.DIM)
			bar(g_.position + Vector2(60, 40), 170, shake, UI.GREEN)
		draw_multiline_string(Kit.hand, a + Vector2(40, 310), said, HORIZONTAL_ALIGNMENT_LEFT, 270, 24, 6, UI.AMBER)


# ================================================================ what it's all made of

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"sn_table": # Mom's good card table, with everything on it
			m.size = Vector3(1.3, 0.95, 0.62)
			for x: float in [-0.58, 0.58]:
				for z: float in [-0.25, 0.25]: m.bar(Vector3(x, 0.72, z), Vector3(x * 1.04, 0, z * 1.04), 0.02, Color("8a8e94"))
			m.box(Vector3(0, 0.74, 0), Vector3(1.3, 0.05, 0.62), Color("4a6a4a")).box(Vector3(0, 0.74, 0), Vector3(1.32, 0.03, 0.64), Color("8a5a34"))
			for i in 6:
				var c := Color(SODAS[i][2])
				m.cyl(Vector3(-0.56 + i * 0.1, 0.765, -0.2), 0.036, 0.036, 0.13, c).cyl(Vector3(-0.56 + i * 0.1, 0.81, -0.2), 0.038, 0.038, 0.04, c.lightened(0.4))
			for i in 3: m.cyl(Vector3(-0.5 + i * 0.17, 0.765, 0.03), 0.06, 0.07, 0.07, Color("e8e4d8")).cyl(Vector3(-0.5 + i * 0.17, 0.83, 0.03), 0.06, 0.05, 0.02, Color(DIPS[i][2]))
			for i in 3: m.at(Vector3(0.2 + i * 0.15, 0.88, -0.2), Vector3(-6, i * 12 - 12, 0)).soft(Vector3.ZERO, Vector3(0.14, 0.23, 0.07), 0.03, Color(CRUNCH[i][2]).darkened(0.1)).box(Vector3(0, 0.02, 0.036), Vector3(0.09, 0.07, 0.004), Color("f0ece0")).at()
			m.cyl(Vector3(0.12, 0.765, 0.06), 0.09, 0.09, 0.02, Color("b8d8e8")).cyl(Vector3(0.12, 0.785, 0.06), 0.085, 0.085, 0.12, Color("8ad83a"), 0, 0.9).cyl(Vector3(0.12, 0.905, 0.06), 0.085, 0.085, 0.05, Color("f0a830"), 0, 0.5).cyl(Vector3(0.12, 0.955, 0.06), 0.09, 0.09, 0.09, Color("c8e0f0"))
			m.at(Vector3(0.42, 0.772, 0.1), Vector3(0, -14, 0)).box(Vector3.ZERO, Vector3(0.26, 0.015, 0.19), Color("f0ece0")).box(Vector3(0, 0.006, 0), Vector3(0.012, 0.016, 0.19), Color("8a2f2a")).at()
			m.light(Vector3(0.12, 1.15, 0.2), Color("b8ff7a"), 0.9, 2.4)
		"sn_find":
			m.size = Vector3.ZERO
			var c := Color(o.get("c", "8ad83a"))
			match int(o.get("n", 0)):
				0: m.cyl(Vector3.ZERO, 0.1, 0.1, 0.32, c).cyl(Vector3(0, 0.1, 0), 0.103, 0.103, 0.11, c.lightened(0.45)).cyl(Vector3(0, 0.32, 0), 0.09, 0.08, 0.02, Color("b8bec4"))
				1: m.cyl(Vector3.ZERO, 0.14, 0.14, 0.22, Color("e8e4d8")).cyl(Vector3(0, 0.05, 0), 0.143, 0.143, 0.11, c).cyl(Vector3(0, 0.22, 0), 0.15, 0.15, 0.05, c.darkened(0.3))
				_: m.at(Vector3(0, 0.2, 0), Vector3(-14, 0, 6)).soft(Vector3.ZERO, Vector3(0.28, 0.4, 0.13), 0.05, c).box(Vector3(0, 0.03, 0.066), Vector3(0.18, 0.13, 0.004), Color("f0ece0")).at()
			m.light(Vector3(0, 0.7, 0.2), Color("ffd890"), 0.5, 1.5)
		_: return false
	return true

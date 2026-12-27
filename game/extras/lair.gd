class_name Lair
extends RefCounted
## The lair: his end of the basement, done up. Things to find and buy, put down wherever he likes, a throne that
## grows, a fort made of snacks, air with a rating, and seven guests who all want something different.
## Kept in Extras.box("lair"): "own" {thing: true}, "at" {thing: [x, z, turn]}, "throne" and "fort" 0 to 5,
## "crates" {number: true}, "cleaned" {what: the second he did it}, "sniffs" how many times, "guests" {who: true},
## "sets" {set: true} once they've been out together, "issue" magazine covers so far, "post" the second the next one comes.
## A thing never goes down where it would stop him getting to anything else, so no arrangement can block the story.

const HATS := [["lr_crown", "The Paper Crown", "From a children's meal. Mom's kept it since 1991. It still fits. I've been a KING this whole time.", "won"]]
const MEDALS := {"lr_king": ["Lord Of The Basement", "I've had seven guests. SEVEN. That's six more than ever.", "Impress all seven guests who come to see the lair."], "lr_fort": ["Fort Crunch", "It'll stand for a thousand years. Or until somebody wants a chip.", "Finish the snack fort."], "lr_sets": ["Interior Decorator", "It's all about the flow. The flow's blocked by a tub.", "Put out seven matching sets, one time or another."], "lr_cover": ["Cover Star", "Ten covers. My mother's got them all. The mailman's got one.", "Be on the front of Modern Basement, every issue."], "lr_air": ["Fresh Air", "I felt a draft. I've never had my own draft before.", "Get the basement down to Stuffy 10 or less."]}
const ROOM := Rect2(1, 1, 9, 9)
const BOARD := Rect2(6.8, 1, 1.9, 1.6) # nothing new goes in front of The Board
## Everything: [id, name, where ("floor", "wall", "flat"), points (0 if it's found), majesty, comfort, weirdness, smell, what he says about it]
const THINGS := [
	["rope", "Velvet rope", "floor", 1, 3, 0, 0, 0, "It's there to keep people out. It's never been tested."],
	["fern", "Plastic fern", "floor", 1, 1, 2, 0, 0, "I water it. It seems rude not to."],
	["candle", "Candle: Grandpa's Garage", "floor", 1, 0, 2, 0, -12, "Oil, sawdust, and a radio that's always on low. It's the best one they do."],
	["lights", "String lights", "wall", 1, 1, 3, 0, 0, "One bulb went, so they all went. I replaced sixty bulbs. It was the plug."],
	["fan", "Box fan", "floor", 1, 0, 1, 0, -12, "It's the same air. It just feels like it's got plans."],
	["trees", "Sixteen little paper trees", "wall", 1, 0, 0, 1, -14, "One's for a car. Sixteen's a forest."],
	["globe", "Globe", "floor", 2, 2, 0, 2, 0, "It's got one country too many. I've counted. I've written to the country."],
	["knight", "Suit of armor", "floor", 3, 5, 0, 1, 0, "He's got one arm. He's never complained. That's chivalry."],
	["couch", "Half a couch", "floor", 0, 0, 4, 1, 6, "It's the left half. The right half's with her."],
	["cone", "Traffic cone lamp", "floor", 0, 0, 2, 3, 0, "It was a cone. I put a bulb in it. Now it's a cone that KNOWS something."],
	["barrel", "Barrel table", "floor", 0, 1, 2, 1, 0, "It says \"PICKLES 1974\". I haven't looked. I'm not ready."],
	["sign", "Road sign: NO OUTLET", "wall", 0, 0, 0, 3, 0, "It was lying down. A sign that's lying down is just a metal."],
	["brenda", "Brenda", "floor", 0, 0, 0, 4, 0, "That's Brenda. She was in ladies' coats. She doesn't talk about it."],
	["fishy", "A fish on a board", "wall", 0, 1, 0, 3, 4, "You press the button, and he sings. I've lost the button. He still sings."],
	["stain", "Rug in the shape of a stain", "flat", 0, 0, 3, 1, 0, "It's covering a stain. In the shape of a rug."],
	["signal", "Traffic light", "floor", 0, 1, 0, 3, 0, "It still works. I waited fifteen minutes to get to bed."],
	["tub", "A bathtub", "floor", 0, 1, 3, 2, -6, "There's no taps. It isn't for washing. I THINK in it."],
	["tapestry", "Tapestry of a hunt", "wall", 2, 4, 1, 0, 0, "Six men and a dog, chasing a pig. If you look closely, the pig's winning."],
	["portrait", "Portrait of him", "wall", 3, 5, 0, 1, 0, "I posed for it. The painter asked me to stop talking. I said nobody'd know who it was."],
	["map", "Map of the county, with string", "wall", 1, 1, 0, 2, 0, "The red string means it's connected. The blue string means I ran out of red."],
	["disco", "Mirror ball", "flat", 2, 1, 1, 3, 0, "Sixty little mirrors. I'm in ALL of them."],
	["moat", "The Moat", "flat", 1, 3, 1, 1, 0, "It's a blue rug. You have to go around. I can't stop you. But you'd know."],
	["popcorn", "Popcorn cart", "floor", 2, 0, 3, 0, -4, "It's from a movie theater that closed. There's one piece left in it, from the last show."],
	["bubble", "Bubble lamp", "floor", 1, 0, 2, 2, 0, "It's just water that's had some good news."],
	["periscope", "Periscope", "floor", 1, 1, 0, 3, 0, "It goes up through the flowerbed. I can see a snail. The snail can see me."],
	["jukebox", "Jukebox", "floor", 0, 1, 3, 1, 0, "It's got one record. It's the B side. It's the B side on BOTH sides."],
	["meter", "Parking meter", "floor", 0, 0, 0, 3, 0, "I put a quarter in it every hour. I'd get a TICKET otherwise. From me."],
	["gator", "Inflatable alligator", "floor", 0, 0, 2, 3, 0, "He leaks. So do I. We top each other up."],
	["clock", "Cuckoo clock", "wall", 0, 1, 1, 2, 0, "It's six minutes slow. The bird's doing its best."],
	["booth", "Booth from the Greasy Comet", "floor", -1, 1, 5, 0, 2, "Booth four. I've cried in it twice. Now I can do it at home."],
	["strip", "Glowing strips", "wall", -1, 2, 2, 2, 0, "They change color with my mood. They've been on beige for a week."],
	["normal", "A NORMAL LAMP", "floor", -1, 0, 1, 5, 0, "Steve gave it to me. It's warm. It isn't plugged in."],
	["barrier", "Sheriff's barricade", "floor", -1, 3, 0, 2, 0, "\"DO NOT CROSS.\" I've crossed it. I live DANGEROUSLY, near my own bed."],
	["drawers", "Card catalog", "floor", -1, 4, 1, 1, 0, "Every thought I've ever had, by subject. There's a lot under \"HAM\"."],
	["lookout", "Binoculars on a stand", "floor", -1, 1, 0, 4, 0, "She gave me her SECOND best ones. They're still pointing at our house."],
	["sword", "The Blade, on its stand", "floor", -2, 6, 0, 1, 0, "It rests. It has earned it. It's cut a melon."],
	["case", "Display case", "floor", -3, 3, 0, 1, 0, "They can see out. I hadn't thought about that."],
	["neon", "Neon sign: LAIR", "wall", -3, 2, 0, 3, 0, "It buzzes. It buzzes the word \"LAIR\"."],
	["fizz", "Fizz machine", "floor", -3, 1, 4, 1, 0, "My own machine. In my own room."],
	["massage", "Massage chair", "floor", -3, 1, 6, 0, 0, "It's got five settings. They're all \"FISTS\"."],
	["gong", "The Gong", "floor", -3, 4, 0, 2, 0, "It's for announcements. I've got a LOT of announcements."],
	["tank", "Castle, in a fish tank", "floor", -3, 2, 1, 2, 0, "There's a castle. There's no fish. They're under siege."],
	["swing", "Bookcase that swings", "floor", -3, 3, 0, 3, 0, "You pull the third book, and it swings open. Behind it, there's a wall."],
	["chandelier", "Chandelier", "flat", -3, 6, 1, 0, 0, "It's got eight bulbs. I've got a nine foot ceiling and an eight foot HAT situation."],
	["goodrug", "The Good Rug", "flat", -3, 3, 3, 0, 0, "It's not for STEPPING on. It's a rug that's looked at."],
	["foosball", "Foosball table", "floor", -3, 0, 4, 1, 0, "Me against me. I know all my moves."],
	["bust", "Bust of himself", "floor", -3, 6, 0, 1, 0, "He's ten percent larger than me. He's what I'm growing into."],
	["fog", "Fog machine", "floor", -3, 1, 0, 4, 0, "It's only on low. It's only ever on low."],
	["cooler", "Water cooler", "floor", -3, 0, 2, 1, 0, "It's where people talk at work. I stand here. I'm ready."],
	["pinball", "Pinball table", "floor", -3, 1, 5, 3, 0, "It's called THE TRUTH IS UP HERE. It's down here. That's the first clue."],
	["tall", "The Tall Shelf", "floor", -4, 2, 0, 2, 0, "It's for the ones that don't fit in the case. Socially."],
	["bigdie", "A die, to sit on", "floor", -4, 0, 2, 3, 0, "It's got twenty sides. I've sat on eleven of them. Seventeen's the COMFY one."],
	["tapes", "Tower of tapes", "floor", -4, 0, 1, 2, 0, "Forty hours of a show that ran for thirty. There's a lot of WEATHER on them."],
	["vexman", "Captain Vex, in cardboard", "floor", -4, 3, 0, 3, 0, "He's life size. We don't know what size his life is."],
	["pegs", "Wall for tools", "wall", -5, 2, 0, 2, 0, "There's an outline for every tool. There aren't any tools. It's a memorial."],
	["ring", "The Big One", "floor", -5, 1, 1, 4, 0, "I've walked all the way around it. There's no front. There's no back. It's just donut."],
	["slot", "Returns box", "floor", -5, 1, 0, 3, 0, "\"RETURNS. WE KNOW.\" It's in MY house now. It's stopped being a threat. It's a friend."],
	["trap", "Carol", "floor", -5, 0, 1, 3, -2, "She's a flytrap. She keeps the air moving. She's got more teeth than a zipper."],
	["recline", "The Recliner", "floor", -5, 0, 3, 2, -1, "It leans back. You think that's all it does. Then it leans back more."],
	["granddad", "Grandfather clock", "floor", -5, 2, 1, 3, 1, "It strikes thirteen. Everybody else's clock is just too scared to SAY it."],
	["witness", "Tank, with somebody in it", "floor", -5, 0, 3, 3, 0, "His name's Witness. He's behind the castle. He'll come out when he's ready to talk."],
	["wail", "Theremin", "floor", -5, 3, 0, 4, 0, "You play it by not touching it. It's the only instrument that lets you keep your distance."],
	["grail", "The Grail", "wall", -4, 8, 0, 1, 0, "Captain Vex, number one. The first printing. I've turned the light down. He's seen enough light."],
]
## The ones he pays for with his own money (extras/paint.gd has what they look like, and what they do)
const PRICES := {"case": 35, "neon": 40, "fizz": 90, "massage": 60, "gong": 45, "tank": 40, "swing": 55, "chandelier": 50, "goodrug": 30, "foosball": 45, "bust": 60, "fog": 25, "cooler": 20, "pinball": 100}
## Things from elsewhere that he can move about: [thing in the basement, name, majesty, comfort, weirdness]
const OTHERS := [["own_beanbag", "Bean bag", 0, 3, 0], ["own_fish", "Roswell the fish", 1, 1, 1], ["own_lava", "Lava lamp", 0, 1, 2], ["own_cabinet9", "Arcade cabinet", 1, 2, 1], ["own_plushcow", "Plush cow", 0, 1, 2], ["mt_binder", "The Collection", 3, 0, 1], ["sn_table", "Snack Laboratory", 0, 0, 2]]
## Left out for the trash: [thing, place, x, z]
const CURB := [["couch", "pudding", 22.0, 36.8], ["cone", "pudding", 152.0, 259.0], ["barrel", "pudding", 58.0, 177.0], ["sign", "pudding", -128.0, 65.0], ["brenda", "mall", 52.0, 33.0], ["fishy", "lake", 34.0, 25.0], ["stain", "east", 30.0, 29.0], ["signal", "east", 60.0, 46.6], ["tub", "farm", 17.0, 20.6], ["jukebox", "fair", 48.0, 30.0], ["meter", "east", 40.0, 46.6], ["gator", "lake", 44.0, 26.0], ["clock", "pudding", 66.0, 37.0]]
const LAMPS := ["candle", "cone", "lights", "signal", "strip", "normal", "disco", "bubble", "neon", "chandelier"]
## Things that belong together: [id, name, which, what it adds, what he says]
const SETS := [
	["court", "The Royal Court", ["rope", "knight", "tapestry", "portrait"], {"m": 4}, "I've got a court. It's one knight and some string. That's how FRANCE started."],
	["road", "The Road Home", ["cone", "sign", "signal", "meter"], {"w": 4}, "You could drive through here. You'd have to STOP a lot."],
	["garage", "Grandpa's Garage", ["candle", "barrel", "trees", "fan"], {"s": -10}, "It smells like a man who knows where his wrench is."],
	["diner", "The Late Shift", ["booth", "jukebox", "popcorn"], {"c": 4}, "All I need's a waitress who's disappointed in me. MOTHER?"],
	["water", "The Water Feature", ["tub", "fishy", "moat", "gator"], {"c": 2, "w": 2}, "It's a whole ecosystem. There's no water. That's what makes it safe."],
	["watch", "The Watch Room", ["map", "globe", "periscope", "lookout"], {"w": 2, "m": 2}, "Nothing gets past me. Nothing's tried."],
	["club", "Club Basement", ["lights", "strip", "disco", "bubble"], {"c": 2, "w": 2}, "There's a dress code. I'm the only one who meets it. I'm the only one here."],
	["office", "The Executive Floor", ["cooler", "massage", "bust", "fizz"], {"m": 2, "c": 2}, "I've promoted myself. I had to let some people go. It was the cat."],
	["palace", "The Palace", ["chandelier", "goodrug", "gong", "tank"], {"m": 4}, "All it needs is a servant. ...She says she'll be down in a minute."],
]
## "Modern Basement", and what it wants to see on the cover: [the issue, what it wants, the letter, what they print]
const ISSUES := [
	["Cozy Corners", {"c": 12}, "Dear reader: is your basement soft? Send a picture of somewhere to sit.", "\"We sat down. It took three of us to get up.\""],
	["Found Objects", {"curb": 4}, "Dear reader: one man's curb is another man's cover.", "\"All of this was free. You can tell. It's wonderful.\""],
	["The Glow Issue", {"lamps": 4}, "Dear reader: show us your lamps. All your lamps.", "\"Our photographer has asked for the afternoon off, and an eye test.\""],
	["Less Is Less", {"few": 3, "c": 5}, "Dear reader: three things. No more. Still comfortable, please.", "\"He let go of so much. You can see it in the pile behind the door.\""],
	["Walls: The Other Floor", {"walls": 5}, "Dear reader: have you looked at your walls? Put something on them.", "\"At last, a room you can bump into on purpose.\""],
	["Breathe", {"s": 25}, "Dear reader: a draft is only a room saying hello.", "\"We breathed in every corner. They were all good.\""],
	["Castles Of The Midwest", {"m": 24}, "Dear reader: is there a KING down there?", "\"There is a man in a chair. We bowed. We don't know why.\""],
	["Weird Is The New Beige", {"w": 26}, "Dear reader: frighten us.", "\"We've sent the picture to a professional.\""],
	["A Matching Set", {"sets": 2}, "Dear reader: two whole sets, at once. Anybody can own a cone.", "\"It all goes together. We don't know where, but it goes together.\""],
	["The Big One", {"many": 22}, "Dear reader: EVERYTHING. We've got a fold-out page.", "\"There's a floor in there somewhere. Congratulations to everybody.\""],
]
const ASKS := {"m": "Majesty %d", "c": "Comfort %d", "w": "Weirdness %d", "s": "Stuffy %d or less", "curb": "%d things off a curb", "lamps": "%d things that glow", "few": "%d things out, at the most", "many": "%d things out", "walls": "%d things on the walls", "sets": "%d whole sets"}
const CRATES := [["pudding", 16.0, 64.4], ["pudding", -44.0, 121.0], ["pudding", 284.0, 93.0], ["pudding", 212.0, 205.0], ["farm", 38.0, 20.0], ["east", 50.0, 29.0], ["east", 10.0, 46.4], ["mall", 20.0, 33.0], ["mall", 70.0, 33.0], ["fair", 30.0, 30.0]]
const FLAVORS := ["Ranch Regret", "Extra Beige", "Cheese (Alleged)", "Sour Cream And Sorrow", "Barbecue, 4 PM", "Dill Or Nothing", "Pizza, Remembered", "Hot Lawn", "Plain, But Angry", "Mystery (It's Plain)"]
const THRONE := [
	[1, "Armrests", "Two of them. One for each opinion."],
	[1, "The platform", "It's a pallet. It's four inches up. The AIR'S different up here."],
	[2, "The backrest of yardsticks", "Eleven yardsticks, fanned out. It's thirty three feet of power."],
	[2, "The canopy", "It's a shower curtain. There are ducks on it. They're HERALDIC ducks."],
	[3, "Gold spray paint", "I did it indoors. I saw a horse. The horse called me \"sire\"."],
]
const FORT := ["The foundation. It's crunchy.", "Walls. Real walls. Don't lean on the ranch.", "A gate. It's a flap. You have to know which flap.", "Towers. For looking at the washing machine.", "A flag, and a roof. It's finished. It's got a better roof than the house."]
const SMELLS := [[10, "Fresh. It's unsettling."], [25, "A Room"], [40, "Lived In"], [55, "Vintage"], [70, "Under A House"], [85, "Load Bearing"], [100, "Visible"]]
## What makes it stuffy, and how much.
const NOSE := {
	"pizza": [24, "An empty box, in an empty box, in an empty box. I stopped at the fourth. It might go down."],
	"clothes": [20, "A sweater, behind the heater. It's been drying since the spring. It's very dry."],
	"cat": [16, "The Commander's been keeping a fish. For leverage."],
	"cans": [10, "Eleven cans, all still fizzing. It sounds like a very small audience."],
	"norb": [14, "It's my thinking cushion. I've been thinking on it since Monday. I've given it a shake."],
	"wall": [16, "It's behind the paneling. It's a ham. I don't remember a ham."]}
## [who, what they need, hello, what they ask about a thing, happy, what they leave him]
const GUESTS := [
	["Wanda", {"c": 8, "s": 60}, "Well, look at this. It's like a diner with no doors, hon.", "Now what's THAT, sugar?", "I sat down. I didn't want to get up. I don't say that about much.", "booth"],
	["Kiran", {"w": 6, "f": 2}, "Whoa. You LIVE down here? Like, on purpose?", "Dude. Is that legal?", "This is the best room I've ever been in. I'm not being ironic. It's frightening.", "strip"],
	["Sheriff Buckley", {"m": 9, "s": 55}, "I'm not here as the law. The hat's just on.", "And you've got a receipt for that?", "Now THAT'S a chair. I saluted it. It just happened.", "barrier"],
	["Regular Steve", {"w": 13}, "HELLO. I AM INSIDE YOUR HOUSE WITH PERMISSION.", "WHAT DOES THIS ONE EAT.", "THIS IS VERY LIKE MY HOME. I MEAN MY HOUSE. I MEAN NOTHING.", "normal"],
	["Ms. Quill", {"m": 11, "s": 30}, "I can give you ten minutes, Mr. Plunkett. I've brought my own chair.", "And how is that filed?", "Orderly. Grand. And I can breathe. I'm going to have to rewrite your card.", "drawers"],
	["Mrs. Hendershot", {"c": 11, "w": 11, "s": 40}, "So this is where the noises are.", "I've been wondering about that one. Since March.", "I couldn't find anything wrong. I've been here an hour. I'm furious.", "lookout"],
	["Mom", {"m": 15, "c": 14, "s": 30, "t": 5}, "Is it all right to come down, hon? I knocked. I always knock.", "And what's this one, sweetie?", "", ""],
]
const NEED := {"m": ["Majesty", "It could be GRANDER in here."], "c": ["Comfort", "There's nowhere soft to sit."], "w": ["Weirdness", "It's a bit... normal."], "s": ["Stuffy", "It's a bit close down here. Is there a window? ...No."], "f": ["Snack fort", "I heard there was a fort."], "t": ["Throne", "Is that chair finished?"]}


static func box() -> Dictionary:
	return Extras.box("lair")


static func sub(k: String) -> Dictionary:
	if not box().has(k): box()[k] = {}
	return box()[k]


static func ready() -> bool:
	return G.did("files") and G.hero == "Norb" and G.special == "" and Pace.open("lair")


static func find(id: String) -> Array:
	for q: Array in THINGS:
		if q[0] == id: return q
	return []


static func num(k: String) -> int:
	return int(box().get(k, 0))


static func has(id: String) -> bool:
	return sub("own").has(id) or (id == "sword" and Blade.done() >= Blade.TAPES.size())


## Where something's been put, or where it'd be if he hadn't touched it.
static func spot_of(id: String, else_: Array) -> Array:
	return sub("at").get(id, else_)


## How grand, comfy and odd it is down there, and what it's like to breathe. f and t are the fort and the throne.
static func score() -> Dictionary:
	var d := {"m": num("throne") * 2, "c": num("fort"), "w": num("fort"), "s": 0.0, "f": num("fort"), "t": num("throne")}
	for q: Array in THINGS:
		if has(q[0]) and sub("at").has(q[0]):
			d.m += q[4]; d.c += q[5]; d.w += q[6]; d.s += q[7]
	for q: Array in OTHERS:
		if _got(q[0]): d.m += q[2]; d.c += q[3]; d.w += q[4]
	for q: Array in SETS:
		if whole(q): for k: String in q[3]: d[k] += q[3][k]
	for k: String in NOSE:
		var was := float(sub("cleaned").get(k, -99999.0))
		d.s += NOSE[k][0] * clampf(0.2 + (G.seconds - was) / 5400.0, 0.2, 1.0)
	d.s = clampi(roundi(d.s), 0, 100)
	return d


static func whole(q: Array) -> bool:
	return q[2].all(func(id: String) -> bool: return has(id) and sub("at").has(id))


static func out_() -> Array:
	return THINGS.filter(func(q: Array) -> bool: return has(q[0]) and sub("at").has(q[0]))


## What the magazine counts.
static func count(k: String) -> int:
	match k:
		"curb": return out_().filter(func(q: Array) -> bool: return q[3] == 0).size()
		"lamps": return out_().filter(func(q: Array) -> bool: return q[0] in LAMPS).size()
		"walls": return out_().filter(func(q: Array) -> bool: return q[2] == "wall").size()
		"few", "many": return out_().size()
		"sets": return SETS.filter(whole).size()
	return score()[k]


static func short_of(want: Dictionary) -> Array:
	return want.keys().filter(func(k: String) -> bool: return count(k) > want[k] if k in ["s", "few"] else count(k) < want[k])


## Something went down: is that a set? The first time, it's worth a point.
static func matched(g: Game) -> void:
	for q: Array in SETS:
		if whole(q) and not sub("sets").has(q[0]):
			sub("sets")[q[0]] = true
			G.points += 1
			Sound.play("win")
			g.ui.toast("A matching set: " + q[1], Perks.SETS[q[0]][2] + " +1 Good Boy Point", Color("ffb070"))
			Perks.first(q[0])
			g.bark(q[4])


## Everything into the pile, or everything back where it was.
static func clear(p: Place) -> void:
	box()["kept"] = {}
	for q: Array in out_():
		box().kept[q[0]] = sub("at")[q[0]]
		sub("at").erase(q[0])
		if p.things.has("lr_" + q[0]): p.remove("lr_" + q[0])
	p._mark_paths()


static func back_again(p: Place) -> void:
	var was: Dictionary = box().get("kept", {})
	box().erase("kept")
	for q: Array in out_(): # whatever he put out for the picture goes back to its old place too
		if was.has(q[0]):
			p.remove("lr_" + q[0])
			sub("at").erase(q[0])
	for q: Array in THINGS:
		if not was.has(q[0]) or not has(q[0]): continue
		var a: Array = was[q[0]]
		_put(p, q[0], a[0], a[1], a[2])
		if fits(p, "lr_" + q[0], Vector3(a[0], 0, a[1]), a[2], q[2]): sub("at")[q[0]] = a
		else: p.remove("lr_" + q[0])
	p._mark_paths()


static func _cover(s: Story) -> void:
	var g := s.g
	var q: Array = ISSUES[num("issue")]
	Sound.play("camera")
	await g.ui.fade(0.7, 0.08)
	await g.ui.fade(0.0, 0.3)
	box()["issue"] = num("issue") + 1
	box()["post"] = G.seconds + 600.0
	G.points += 1
	await g.talk([["Norb", "I'm on the cover. It says:"], ["Norb", q[3]]])
	Sound.play("win")
	g.ui.toast("Modern Basement: %s" % q[0], "%d of %d covers. +1 Good Boy Point" % [num("issue"), ISSUES.size()], Color("ffb070"))


static func _got(id: String) -> bool:
	return id.trim_prefix("own_") in G.owned if id.begins_with("own_") else id == "sn_table" or Extras.box("mint").get("packs", {}).size() > 0


static func smell(n: int) -> String:
	for q: Array in SMELLS:
		if n <= q[0]: return q[1]
	return SMELLS[-1][1]


static func medal(id: String) -> bool:
	match id:
		"lr_king": return sub("guests").size() >= GUESTS.size()
		"lr_fort": return num("fort") >= 5
		"lr_sets": return sub("sets").size() >= 7
		"lr_cover": return num("issue") >= ISSUES.size()
		"lr_air": return box().get("fresh", false)
	return false


# ================================================================ where it all is

static func people(p: Place) -> void:
	if not ready(): return
	for q: Array in CURB:
		if q[1] == p.key and not has(q[0]) and not p.things.has("lr_curb_" + q[0]):
			var at := p.nearest_free(Vector3(q[2], 0, q[3]))
			p.put("lr_curb", at.x, at.z, 30, {"of": q[0]}, {"id": "lr_curb_" + q[0], "name": find(q[0])[1], "free": true, "reach": 1.6})
	for k in CRATES.size():
		if CRATES[k][0] == p.key and not sub("crates").has(str(k)) and not p.things.has("lr_crate%d" % k):
			var at := p.nearest_free(Vector3(CRATES[k][1], 0, CRATES[k][2]))
			p.put("lr_crate", at.x, at.z, k * 31.0, {"n": k % 3}, {"id": "lr_crate%d" % k, "name": "A crate of snacks", "free": true, "reach": 1.3})
	if p.key != "basement": return
	if not p.things.has("lr_plans"):
		p.put("lr_plans", 8.1, 8.3, 0, {}, {"id": "lr_plans", "name": "The Master Plan", "free": true, "reach": 1.4})
		for q: Array in OTHERS:
			if p.things.has(q[0]) and sub("at").has(q[0]):
				var a: Array = sub("at")[q[0]]
				move(p, q[0], a[0], a[1], a[2])
		for q: Array in THINGS:
			if has(q[0]) and sub("at").has(q[0]):
				var a: Array = sub("at")[q[0]]
				_put(p, q[0], a[0], a[1], a[2])
				if not fits(p, "lr_" + q[0], Vector3(a[0], 0, a[1]), a[2], q[2]): # something newer is standing there
					p.remove("lr_" + q[0])
					sub("at").erase(q[0])
		if sub("at").has("fort"): _put(p, "fort", sub("at").fort[0], sub("at").fort[1], sub("at").fort[2])
	_throne(p)
	if score().s > 85 and not p.things.has("lr_flies"): p.put("lr_flies", 4.7, 7.6, 0, {}, {"id": "lr_flies", "name": "The air", "free": true, "look": "It's so stuffy, it's got a shape. I've named it Roland. He's a good listener.", "reach": 0.9})


## He's got a plan.
const NEWS := {"lair": {"when": ["board", 9], "in": "basement", "thing": "lr_plans", "say": ["The Master Plan", "It's on the floor by the comics. This isn't a basement. It's a lair."], "c": "ffb070"}}


static func _throne(p: Place) -> void:
	if p.things.has("lr_throne"): p.remove("lr_throne")
	var n := num("throne")
	if n == 0 or not p.things.has("gamechair"): return
	p.put("lr_throne", 3.3, 2.6, 188, {"n": n}, {"id": "lr_throne", "name": "", "free": true, "reach": 0.0})
	p.things.gamechair.look = THRONE[n - 1][2]


static func _put(p: Place, id: String, x: float, z: float, turn: float) -> void:
	if p.things.has("lr_" + id): p.remove("lr_" + id)
	var q := find(id)
	p.put("lr_" + id if id != "sword" else "bl_sword", x, z, turn, {"n": num("fort")} if id == "fort" else ({"figs": ",".join(ComicBooks.TOYS.map(func(t: Array) -> String: return t[0]).filter(func(t: String) -> bool: return ComicBooks.sub("figs").has(t)))} if id == "case" else ({"on": NerdShop.on_shelf()} if id == "tall" else {})), {"id": "lr_" + id, "name": q[1] if q else "Fort Crunch", "free": q and q[2] != "floor", "reach": 1.9 if id == "fort" else (0.5 if q[2] == "flat" else 1.5)})
	p._mark_paths()


## Picks something up and puts it down somewhere else.
static func move(p: Place, id: String, x: float, z: float, turn: float) -> void:
	var n: Node3D = p.things[id].node
	p.unblock(n)
	n.position = Vector3(x, n.position.y, z)
	n.rotation.y = deg_to_rad(turn)
	p.things[id].at = n.position
	var s: Vector3 = n.get_meta("size")
	if s.x > 0.0 and s.z > 0.15 and not _flat(id): p.block(n.position, s, turn, n)
	p._mark_paths()


static func _flat(id: String) -> bool:
	var q := find(id.trim_prefix("lr_"))
	return not q.is_empty() and q[2] != "floor"


static func foot(p: Place, id: String, at: Vector3, turn: float) -> Rect2:
	var s: Vector3 = p.things[id].node.get_meta("size")
	if absf(sin(deg_to_rad(turn))) > 0.7: s = Vector3(s.z, s.y, s.x)
	return Rect2(at.x - s.x / 2, at.z - s.z / 2, s.x, s.z)


## Whether something that's in the room could stand there, with everything else still in reach.
static func fits(p: Place, id: String, at: Vector3, turn: float, how := "floor") -> bool:
	var r := foot(p, id, at, turn)
	if how == "wall":
		var left := at.x < 1.5
		for n: Node in p._still.get_children():
			if n is Node3D and n != p.things[id].node and not n.is_queued_for_deletion() and n.has_meta("size") and (n.has_meta("wall") or n.get_meta("lr_wall", false)):
				var q: Vector3 = (n as Node3D).position
				var w: float = maxf(0.9, (n.get_meta("size") as Vector3).x)
				if left and q.x < 1.5 and absf(q.z - at.z) < (w + maxf(r.size.x, r.size.y)) / 2: return false
				if not left and q.z < 1.5 and absf(q.x - at.x) < (w + maxf(r.size.x, r.size.y)) / 2: return false
		return true
	if not ROOM.grow(-0.06).encloses(r): return false
	if how == "flat": return true
	if r.intersects(Rect2(3.25, 7.85, 0.7, 0.7)): return false # neighbors.gd keeps something there
	for q: Array in [["mt_binder", Rect2(1.1, 1.1, 1.25, 1.1)], ["sn_table", Rect2(3.6, 9.0, 1.3, 0.8)]]: # spoken for
		if not p.things.has(q[0]) and not sub("at").has(q[0]) and r.intersects(q[1]): return false
	var me: Node = p.things[id].node
	for t: Vector2i in p.blocks:
		for b: Array in p.blocks[t]:
			if b[1] != me and r.intersects((b[0] as Rect2).grow(-0.02)): return false
	for k: String in p.spots: # nobody wakes up inside a couch
		if r.grow(0.3).has_point(Vector2(p.spots[k].x, p.spots[k].z)): return false
	var was: Array = p.things[id].node.get_meta("lr_was", [])
	if was.is_empty(): # how close he can get to everything without it there
		p.unblock(me)
		was = _reach(p)
		me.set_meta("lr_was", was)
	else: p.unblock(me)
	p.block(at, me.get_meta("size"), turn, me)
	p._mark_paths()
	var now := _reach(p)
	for i in was.size():
		if now[i] > was[i] + 0.45: return false
	return true


## How far short of each thing he'd have to stop, coming down the stairs.
static func _reach(p: Place) -> Array:
	var l: Array = []
	var from: Vector3 = p.spots.stairs
	for at: Vector3 in p.spots.values() + p.things.keys().filter(func(k: String) -> bool: return not k.begins_with("lr_") or k == "lr_plans").map(func(k: String) -> Vector3: return p.things[k].at):
		var flat := Vector3(at.x, 0, at.z)
		var way := p.path(from, flat)
		l.append(99.0 if way.is_empty() else way[-1].distance_to(flat))
	return l


static func verb(id: String) -> String:
	if id.begins_with("lr_curb_"): return "Rescue: " + find(id.trim_prefix("lr_curb_"))[1]
	if id.begins_with("lr_crate"): return "Take the snacks"
	return {"lr_plans": "Unroll The Master Plan", "lr_fort": "Get in the fort", "lr_tub": "Sit in the tub", "lr_brenda": "Ask Brenda", "lr_fishy": "Look at the fish"}.get(id, "")


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "lr_crown": return false
	m.cyl(Vector3(0, y - 0.02, 0), 0.185, 0.19, 0.09, Color("e8c040"), 0, 0, 14)
	for i in 7: m.at(Vector3(cos(i * TAU / 7) * 0.185, y + 0.1, sin(i * TAU / 7) * 0.185), Vector3(0, -rad_to_deg(i * TAU / 7) + 90, 0)).box(Vector3.ZERO, Vector3(0.07, 0.11, 0.012), Color("e8c040")).ball(Vector3(0, 0.06, 0), Vector3(0.022, 0.022, 0.012), Color("d8383a"))
	m.at()
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("lr_curb_"):
		var q := find(id.trim_prefix("lr_curb_"))
		sub("own")[q[0]] = true
		g.place.remove(id)
		g.near = ""
		Sound.play("item")
		g.ui.toast(q[1], "It's in the basement. Place it with The Master Plan.", Color("ffb070"))
		g.bark(Fresh.of(["Somebody threw this out. Somebody's got no vision.", "I'll carry it home under the coat. It's a big coat.", "One man's trash is ALSO mine.", "There's nothing wrong with this. It's just been lonely.", "I had one of these in my head already. It goes by the lamp."]))
		G.save()
	elif id.begins_with("lr_crate"):
		var k := int(id.substr(8))
		sub("crates")[str(k)] = true
		g.place.remove(id)
		g.near = ""
		Sound.play("rustle")
		g.ui.toast("Crate of %s" % FLAVORS[k], "Building material for the snack fort: %d to use." % spare(), Color("ffb070"))
		G.save()
	elif id == "lr_plans": await _plans(s)
	elif id == "lr_fort": await _fort(s)
	elif id.begins_with("lr_") and find(id.substr(3)): _thing(g, id.substr(3))
	else: return false
	return true


static func spare() -> int:
	return sub("crates").size() - num("fort") * 2


static func _thing(g: Game, id: String) -> void:
	var line: String = find(id)[8]
	match id:
		"brenda": line = [line, "Brenda? ...She's thinking.", "She says it's the lizards. She didn't. But she would.", "I moved her arm on Sunday. She moved it back."].pick_random()
		"fishy": Sound.play("hum")
		"signal": Sound.play("clunk", -6.0)
		"tub":
			G.nerve = minf(1.0, G.nerve + 0.2)
			line = [line, "No water. Water's a distraction.", "Eureka. ...No. It's gone."].pick_random()
		"couch", "booth": G.nerve = minf(1.0, G.nerve + 0.2)
	g.bark(line)


static func _fort(s: Story) -> void:
	var g := s.g
	if num("fort") < 5:
		g.bark(FORT[num("fort") - 1])
		return
	var said: Array = [
		[["Norb", "Halt. Who goes there?"], ["Norb", "It's me."], ["Norb", "What's the password?"], ["Norb", "I'm not telling you. You might be anybody."], ["Norb", "...Correct."]],
		[["Norb", "It's quiet in here. It's all crumbs and quiet."], ["Norb", "I ate the north wall. Tactically."]],
		[["Mom", "Are you in the fort, hon?"], ["Norb", "There's no fort, Mother."], ["Mom", "All right. I'll put your sandwich by the no fort."]],
		[["Norb", "I've drawn up a constitution. Article one: no shoes."], ["Norb", "Article two: no other people."], ["Norb", "There's no article three. It's a very GOOD constitution."]]]
	var n := num("sat")
	box()["sat"] = n + 1
	Sound.play("rustle")
	await g.ui.fade(0.75, 0.3)
	await g.talk(said[n % said.size()])
	G.nerve = 1.0
	await g.ui.fade(0.0, 0.3)


# ================================================================ the plan

static func _plans(s: Story) -> void:
	var g := s.g
	var page := 0
	var row := 0
	while true:
		var m := Plan.new({"page": page, "row": row})
		var k := await g.play(m)
		page = m.page
		row = m.at_
		if k < 0.0 or m.pick.is_empty(): break
		var id: String = m.pick[1]
		match m.pick[0]:
			"thing": await arrange(g, id)
			"paint":
				await Paint.put_up(g, id)
				break
			"throne":
				G.points -= int(THRONE[num("throne")][0])
				box()["throne"] = num("throne") + 1
				_throne(g.place)
				Sound.play("win")
				g.ui.toast("The Throne: " + THRONE[num("throne") - 1][1], "", Color("ffb070"))
				g.bark(THRONE[num("throne") - 1][2])
				Perks.risen(g)
				break
			"fort":
				if not sub("at").has("fort"):
					box()["fort"] = 1
					await arrange(g, "fort")
					if not sub("at").has("fort"):
						box()["fort"] = 0
						continue
				else:
					box()["fort"] = num("fort") + 1
					var a: Array = sub("at").fort
					_put(g.place, "fort", a[0], a[1], a[2])
				Sound.play("win")
				g.bark(FORT[num("fort") - 1])
				Perks.risen(g)
				break
			"move": await arrange(g, "fort")
			"nose":
				await _sniff(g)
				break
			"clear", "back":
				if m.pick[0] == "clear": clear(g.place)
				else: back_again(g.place)
				if g.norb and g.place.grid.is_point_solid(g.place.cell(g.norb.position)): g.norb.position = g.place.nearest_free(g.norb.position)
				Perks.risen(g)
				Sound.play("thump")
				g.bark("It's all in the pile. It echoes. I don't like what it's saying." if m.pick[0] == "clear" else "Everything's back. I missed it. I missed the cone.")
				break
			"cover":
				await _cover(s)
				break
			"guest":
				await guest(s, id)
				break
	G.save()


static func _sniff(g: Game) -> void:
	var dirty: Array = NOSE.keys().filter(func(k: String) -> bool: return G.seconds - float(sub("cleaned").get(k, -99999.0)) > 300.0)
	if dirty.is_empty():
		g.bark("I've just done it. It needs time to come back.")
		return
	var m := Sniff.new({"what": dirty})
	await g.play(m)
	for k: String in m.found: sub("cleaned")[k] = G.seconds
	if m.found.is_empty():
		g.bark("I couldn't find it. It's found me.")
		return
	box()["sniffs"] = num("sniffs") + 1
	var n: int = score().s
	if n <= 10: box()["fresh"] = true
	if num("sniffs") <= 5: G.points += 1
	if n <= 85 and g.place.things.has("lr_flies"): g.place.remove("lr_flies")
	g.ui.toast("The air: %s (%d)" % [smell(n), n], "Mom left a Good Boy Point on the stairs." if num("sniffs") <= 5 else "It'll be back.", Color("ffb070"))
	Perks.risen(g)


## Carrying it about, until it's down or put away again.
static func arrange(g: Game, id: String) -> void:
	var p := g.place
	var real := id if p.things.has(id) else "lr_" + id
	var was: Array = sub("at").get(id, [])
	var other := OTHERS.any(func(q: Array) -> bool: return q[0] == id)
	if other:
		if not p.things.has(id): return
		var n: Node3D = p.things[id].node
		was = [n.position.x, n.position.z, rad_to_deg(n.rotation.y)]
	else: _put(p, id, 5.0, 5.0, 0.0)
	var node: Node3D = p.things[real].node
	if node.has_meta("lr_was"): node.remove_meta("lr_was")
	var how: String = find(id)[2] if find(id) else "floor"
	if how == "wall": node.set_meta("lr_wall", true)
	g.cam(Vector3(5.2, 0, 5.4), 11.0)
	var m := Decor.new({"g": g, "id": real, "how": how, "from": was, "name": find(id)[1] if find(id) else "Fort Crunch"})
	var k := await g.play(m)
	g.cam_back()
	if k > 0.0:
		sub("at")[id] = [m.at.x, m.at.z, m.turn]
		move(p, real, m.at.x, m.at.z, m.turn)
		Sound.play("thump")
		matched(g)
		Perks.risen(g)
	elif other or (id == "fort" and was): move(p, real, was[0], was[1], was[2]) # that one can't be put away
	else:
		sub("at").erase(id)
		p.remove(real)
	Perks.again()
	if g.norb and p.grid.is_point_solid(p.cell(g.norb.position)): g.norb.position = p.nearest_free(g.norb.position)
	G.save()


static func meets(need: Dictionary) -> Array: # what's still wrong
	var d := score()
	return need.keys().filter(func(k: String) -> bool: return d[k] > need[k] if k == "s" else d[k] < need[k])


static func guest(s: Story, who: String) -> void:
	var g := s.g
	var p := g.place
	var q: Array = GUESTS.filter(func(r: Array) -> bool: return r[0] == who)[0]
	var wrong := meets(q[1])
	g.lock()
	await g.ui.fade(1.0, 0.3)
	var had: bool = p.things.has("@" + who)
	var them := p.person(who, p.spots.stairs.x - 0.6, p.spots.stairs.z + 0.3, 270)
	g.norb.position = p.nearest_free(Vector3(6.6, 0, 7.2))
	g.face(g.norb, them)
	await g.ui.fade(0.0, 0.3)
	await g.say(who, q[2])
	var out: Array = THINGS.filter(func(r: Array) -> bool: return has(r[0]) and sub("at").has(r[0]))
	out.shuffle()
	for r: Array in out.slice(0, 2):
		var at: Vector3 = p.things["lr_" + r[0]].at
		await g.walk(them, p.nearest_free(Vector3(at.x, 0, at.z)), 3.4)
		g.face(them, p.things["lr_" + r[0]].node)
		await g.say(who, q[3])
		await g.say("Norb", r[8])
	if out.is_empty(): await g.say(who, "It's very... EMPTY, isn't it?" if who != "Regular Steve" else "I LIKE WHAT YOU HAVE NOT DONE.")
	g.face(them, g.norb)
	var first := not sub("guests").has(who)
	if not wrong.is_empty():
		var line: String = NEED[wrong[0]][1]
		if who == "Regular Steve": line = line.to_upper()
		elif who != "Mom" and who != "Wanda": line = line.replace(", hon", "")
		await g.say(who, line)
		await g.say("Norb", Fresh.of(["It's a WORK IN PROGRESS. So's the pyramids.", "I'll be taking that to the committee. I'm the committee.", "Noted. And RESENTED.", "I'll fix it. I'll fix it by getting used to it.", "She's right. I'm not telling her."]))
	elif who == "Mom":
		for l: Array in [["Mom", "Oh, Norbert."], ["Mom", "When your father left all his boxes down here, I thought, well, that's what it is now. It's where things go."], ["Mom", "And you went and made it a place."], ["Norb", "It's a lair, Mother."], ["Mom", "It's a lovely lair, hon."], ["Mom", "I've got something. You had it on for three days, when you were little. You wouldn't take it off in the tub."]]: await g.say(l[0], l[1])
	else: await g.say(who, q[4])
	g.hush()
	await g.ui.fade(1.0, 0.3)
	if not had: p.drop(who)
	await g.ui.fade(0.0, 0.3)
	g.loose()
	if not wrong.is_empty() or not first: return
	sub("guests")[who] = true
	Sound.play("win")
	if who == "Mom": await s._new_hat("lr_crown")
	else:
		sub("own")[q[5]] = true
		G.points += 2
		g.ui.toast(find(q[5])[1], "%s left it. And two Good Boy Points, from Mom, for having a friend." % who, Color("ffb070"))


static func robot(g: Game) -> void:
	var s := g.story
	for p: String in ["pudding", "farm", "east", "mall", "lake", "fair"]:
		await g.go(p, g.get_place(p).spots.keys()[0])
		g.ui.fade(0.0, 0.0)
		for id: String in g.place.things.keys():
			if id.begins_with("lr_"):
				var at: Vector3 = g.place.things[id].at
				var way := g.place.path(g.norb.position, at)
				if way.is_empty() or way[-1].distance_to(at) > 1.2: push_error("ROBOT FAILED can't walk to %s in %s" % [id, p])
				await use(s, id)
	if sub("crates").size() != CRATES.size() or sub("own").size() != CURB.size(): push_error("ROBOT FAILED not everything could be picked up")
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	G.owned.append_array(["beanbag", "fish", "cabinet9"])
	Chores.furnish(g.place)
	var before := _reach(g.place)
	for who: Array in GUESTS: # nobody's happy with a bare floor
		if meets(who[1]).is_empty(): push_error("ROBOT FAILED %s is too easy" % who[0])
	await guest(s, "Wanda")
	while num("throne") < 5:
		G.points = 9
		await g.play(_do(["throne", ""]))
		box()["throne"] = num("throne") + 1
		_throne(g.place)
	for i in 5:
		box()["fort"] = i + 1
		if i == 0: await arrange(g, "fort")
		else: _put(g.place, "fort", sub("at").fort[0], sub("at").fort[1], sub("at").fort[2])
	if not sub("at").has("fort"): push_error("ROBOT FAILED there's no room for the fort")
	await _fort(s)
	for q: Array in THINGS:
		if q[3] >= 0:
			sub("own")[q[0]] = true
			await arrange(g, q[0])
	for i in 2: await _sniff(g)
	for q: Array in GUESTS: # everything there is to buy and find, and then what they bring
		if not meets(q[1]).is_empty(): push_error("ROBOT FAILED %s can't be pleased: %s of %s" % [q[0], meets(q[1]), score()])
		await guest(s, q[0])
		if q[5] == "strip": # the walls are full by now
			for k: String in ["tapestry", "trees"]:
				g.place.remove("lr_" + k)
				sub("at").erase(k)
		if q[5] != "": await arrange(g, q[5])
	if sub("sets").size() < 7: push_error("ROBOT FAILED only these sets came together: %s" % [sub("sets").keys()])
	while num("issue") < ISSUES.size():
		var want: Dictionary = ISSUES[num("issue")][1]
		if want.has("few"):
			var n_: int = out_().size()
			clear(g.place)
			for k: String in ["couch", "booth"]: await arrange(g, k)
			if not short_of(want).is_empty(): push_error("ROBOT FAILED the small issue: %s" % [score()])
			back_again(g.place)
			if out_().size() < n_ - 2: push_error("ROBOT FAILED only %d of %d things came back" % [out_().size(), n_])
		elif not short_of(want).is_empty(): push_error("ROBOT FAILED %s wants %s" % [ISSUES[num("issue")][0], short_of(want)])
		await _cover(s)
	if hobbies().size() < 8: push_error("ROBOT FAILED hobbies are missing")
	if spare() != 0: push_error("ROBOT FAILED %d crates over" % spare())
	print("LAIR ", score(), " with ", sub("at").size(), " things out")
	var after := _reach(g.place)
	for i in before.size():
		if after[i] > before[i] + 1.0: push_error("ROBOT FAILED something's walled in: %d" % i)
	await arrange(g, "own_beanbag")
	# and it's all still there when he comes back down
	var n: int = sub("at").size()
	G.save()
	await g.go("pudding", "porch")
	await g.go("basement", "stairs")
	g.ui.fade(0.0, 0.0)
	if sub("at").size() != n: push_error("ROBOT FAILED %d things went missing" % (n - sub("at").size()))
	for id: String in ["lr_brenda", "lr_fishy", "lr_tub", "lr_couch", "lr_signal"]:
		if g.place.things.has(id): await use(s, id)
	await _plans(s)
	if not medal("lr_king") or not medal("lr_fort") or not medal("lr_air") or not medal("lr_sets") or not medal("lr_cover"): push_error("ROBOT FAILED a medal's missing")


static func _do(what: Array) -> Mini:
	return Plan.new({"page": 2, "row": 0, "pick": what})


## How far he's got with everything he calls a hobby, and where to look next: rows for the plan.
static func hobbies() -> Array:
	var l: Array = []
	var add := func(name: String, n: int, of: int, next: String, after := "That's all of it. I don't know who I AM now.") -> void:
		l.append(["look", "", name, "done" if n >= of else "%d of %d" % [n, of], next if n < of else after])
	if Blade.ready():
		if not Blade.box().get("got", false): l.append(["look", "", "The Blade", "not yet", "There's a long box out in the yard. I ordered it myself. I signed for it as \"A Warlord\"."])
		else:
			add.call("The Blade: lessons", Blade.done(), Blade.TAPES.size(), "The next tape's out there. The Way is long, and it's on VHS.")
			if Blade.done() >= Blade.TAPES.size(): add.call("The Blade: rivals", Blade.beaten(), Blade.RIVALS.size(), "%s wants a turn. At the TV in the yard." % Blade.RIVALS[mini(Blade.beaten(), Blade.RIVALS.size() - 1)][0], "I'll take on the whole street at once, if they ask nicely.")
	if Mint.ready():
		var left: int = Mint.PACKS.size() - Mint.sub("packs").size()
		add.call("Cards", Mint.found(), Mint.CARDS.size(), "%d pack%s still lying about. After that it's swaps, and beating people." % [left, "" if left == 1 else "s"] if left > 0 else "The packs are all found. The rest are in people's drawers. Talk to them about cards.")
		add.call("Small plastic people", Mint.figs(), Mint.FIGS.size(), "They're on the ground somewhere. In eight different kinds of danger.")
		add.call("Who'd Win", Mint.beaten(), Mint.TABLE.size(), "Somebody in town still thinks they're better than me at rectangles.")
		if Mint.beaten() >= 4: add.call("The Kitchen Table Open", mini(1, int(Mint.box().get("cups", 0))), 1, "It's held at The Collection. I'm the host. I'm also the favorite.", "I've won it %d time%s. The mug's full of smaller mugs." % [int(Mint.box().get("cups", 0)), "" if int(Mint.box().get("cups", 0)) == 1 else "s"])
		if Mint.spare() >= 3 or Mint.sub("gilt").size() > 0: add.call("Gold edges", Mint.sub("gilt").size(), Mint.CARDS.size(), "Three spare cards make one gold edge. It's in the binder.")
	if Snacks.ready():
		add.call("Snack recipes", Snacks.made(), Snacks.RECIPES.size(), "The notebook at the laboratory has a clue for every one of them. In my HANDWRITING, sadly.")
		add.call("Cravings", Snacks.fed(), Snacks.WANTS.size(), "Somebody in town's got a craving. They'll say so, if I've got something in my hand.")
		if SnackStand.open(): add.call("Snack stand stars", SnackStand.all_stars(), SnackStand.SHIFTS.size() * 3, "It's at the end of the driveway. The people are hungry. Some of them are people.")
		else: l.append(["look", "", "???", "three recipes", "I've got a business idea. I need three things to SELL first."])
	if has("pinball"): add.call("Pinball: names beaten", Pinball.beaten(), Pinball.SCORES.size(), "Best yet: %d. Somebody's still ahead. Somebody with an apron." % Pinball.best())
	add.call("The lair: guests", sub("guests").size(), GUESTS.size(), "Somebody still hasn't been impressed. They're on their own page.")
	add.call("The lair: matching sets", sub("sets").size(), SETS.size(), "Some things belong together. It's under Plans.")
	add.call("Modern Basement covers", num("issue"), ISSUES.size(), "They want a picture. It's under Plans.")
	return l


# ================================================================ the page
class Plan extends Mini:
	## What he's got, what it could be, and who's coming.
	const TABS := ["Things", "Paint", "Plans", "Guests", "Hobbies"]
	const SHOWN := 11
	var page := 0
	var at_ := 0
	var top := 0
	var pick: Array = []
	var said := ""
	var sure := "" # what he's been asked about, before anything's paid for

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void:
		page = o.page
		at_ = mini(o.row, rows().size() - 1)

	func auto() -> void: end(-1.0)

	## [what it is, which, its name, how it stands, what it says]
	func rows() -> Array:
		var l: Array = []
		if page == 0:
			var own := Lair.sub("at")
			for q: Array in Lair.THINGS:
				if Lair.has(q[0]): l.append(["thing", q[0], q[1], "out" if own.has(q[0]) else "in the pile", q[8]])
			for q: Array in Lair.OTHERS:
				if Lair._got(q[0]) and Game.me.place.things.has(q[0]): l.append(["thing", q[0], q[1], "out", "That can go somewhere else. Everything can go somewhere else. Except me."])
			for q: Array in Lair.THINGS:
				if not Lair.has(q[0]) and q[3] > 0: l.append(["buy", q[0], q[1], "%d point%s" % [q[3], "" if q[3] == 1 else "s"], "Mom's catalog has it. Page 212."])
			for q: Array in Lair.THINGS:
				if not Lair.has(q[0]) and q[3] == -3: l.append(["cash", q[0], q[1], "$%d" % Lair.PRICES[q[0]], "It takes real money. They won't take a chart with STARS on it. I've asked."])
			for q: Array in Lair.THINGS:
				if not Lair.has(q[0]) and q[3] == -4: l.append(["none", q[0], q[1], "in the comic shop", "It's $%d, at The Longest Box. They won't MAIL it. I've asked." % NerdShop.PRICES[q[0]]])
			for q: Array in Lair.THINGS:
				if not Lair.has(q[0]) and q[3] == -5: l.append(["none", q[0], q[1], "in a store in town", "It's $%d, at %s. I've stood NEAR it." % [Loyal.off(Shops.SOLD_AT[q[0]], Shops.PRICES[q[0]]), Shops.info(Shops.SOLD_AT[q[0]]).name]])
			for q: Array in Lair.THINGS:
				if not Lair.has(q[0]) and q[3] <= 0 and q[3] > -3: l.append(["none", q[0], "???", "on a curb" if q[3] == 0 else ("from a guest" if q[3] == -1 else "from the yard"), ["It's out there. By the side of a road. In the RAIN, probably.", "Somebody'll bring it. If they like it down here.", "It has to be earned. With tapes."][-q[3]]])
		elif page == 1: l = Paint.page()
		elif page == 2:
			var n := Lair.num("throne")
			if n < 5: l.append(["throne", "", "The Throne: " + Lair.THRONE[n][1], "%d point%s" % [Lair.THRONE[n][0], "" if Lair.THRONE[n][0] == 1 else "s"], "%d of 5 done. It began as a chair. We all began as something." % n])
			else: l.append(["none", "", "The Throne", "finished", "There's nothing left to add. I've added the nothing."])
			var f := Lair.num("fort")
			if f < 5: l.append(["fort", "", "Snack fort: level %d" % (f + 1), "2 crates", "%d crate%s to use. They fall off trucks. All over the county." % [Lair.spare(), "" if Lair.spare() == 1 else "s"]])
			if f > 0: l.append(["move", "", "Move the snack fort", "", "It's never moved in its life. I'll need you to be brave."])
			var s: int = Lair.score().s
			l.append(["nose", "", "Find out why it's so stuffy", "%d, %s" % [s, Lair.smell(s)], "Follow the nose. It's the only part of me that's trained."])
			var i := Lair.num("issue")
			if i < Lair.ISSUES.size():
				var q: Array = Lair.ISSUES[i]
				if G.seconds < float(Lair.box().get("post", 0.0)): l.append(["none", "", "Modern Basement", "in the mail", "The next issue's on its way. I've told the mailman to hurry. He tipped his hat. I tipped mine."])
				else:
					var want := ""
					for k: String in q[1]: want += ("" if want == "" else ", ") + Lair.ASKS[k] % q[1][k] + (" (it's %d)" % Lair.count(k) if k not in ["m", "c", "w"] else "")
					l.append(["cover", "", "Modern Basement: " + q[0], "take the picture" if Lair.short_of(q[1]).is_empty() else "not yet", "%s It wants: %s." % [q[2], want]])
			if not (Lair.box().get("kept", {}) as Dictionary).is_empty(): l.append(["back", "", "Put it all back", "%d things" % Lair.box().kept.size(), "Just how it was. I took a picture. In my mind."])
			elif Lair.out_().size() > 3: l.append(["clear", "", "Clear the room", "%d things" % Lair.out_().size(), "I'll remember where it all was. I've got a gift. It doesn't help from the pile, though."])
			var d := Lair.score()
			for k: String in Perks.SCORES:
				var up := Perks.step(k, d[k])
				l.append(["look", "", Lair.NEED[k][0] if k != "s" else "Fresh air", "step %d of 3" % up, Perks.says(k, d[k])])
			for q: Array in Lair.SETS:
				var in_: int = q[2].filter(func(id: String) -> bool: return Lair.sub("at").has(id)).size()
				var names := ""
				for id: String in q[2]: names += ("" if names == "" else ", ") + ((Lair.find(id)[1] as String) if Lair.has(id) or Lair.find(id)[3] > 0 else "???")
				l.append(["look", "", "Set: " + q[1], "out" if Lair.whole(q) else ("%d of %d%s" % [in_, q[2].size(), ", done once" if Lair.sub("sets").has(q[0]) else ""]), Perks.SETS[q[0]][2] + " Needs: " + names + "."])
		elif page == 4:
			l = Lair.hobbies()
		else:
			for q: Array in Lair.GUESTS:
				var last: bool = q[0] == "Mom" and Lair.sub("guests").size() < 6
				var want := ""
				for k: String in q[1]: want += "%s%s %s%d" % ["" if want == "" else ", ", Lair.NEED[k][0], "under " if k == "s" else "", q[1][k] + int(k == "s")]
				l.append(["none" if last else "guest", q[0], "Mom" if q[0] == "Mom" else q[0], "impressed" if Lair.sub("guests").has(q[0]) else ("last of all" if last else "invite"), "Likes: " + want])
		return l

	func step(_dt: float) -> void: top = clampi(top, maxi(0, at_ - SHOWN + 1), at_)

	func row(i: int) -> Rect2: return Rect2(area.position + Vector2(22, 104 + (i - top) * 31), Vector2(514, 29))

	func tab(i: int) -> Rect2: return Rect2(area.position + Vector2(22 + i * 103, 58), Vector2(98, 34))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var n := rows().size()
		if e is InputEventMouseMotion:
			for i in range(top, mini(n, top + SHOWN)):
				if row(i).has_point(mouse_at(e)) and i != at_:
					at_ = i
					_never_mind()
			return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in TABS.size():
				if tab(i).has_point(mouse_at(e)): turn(i)
			for i in range(top, mini(n, top + SHOWN)):
				if row(i).has_point(mouse_at(e)):
					at_ = i
					press()
			return
		if e.is_action_pressed("g_down") or e.is_action_pressed("g_up"): _never_mind()
		if e.is_action_pressed("g_down"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_up"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_right"): turn((page + 1) % 5)
		elif e.is_action_pressed("g_prev") or e.is_action_pressed("g_left"): turn((page + 4) % 5)
		elif e.is_action_pressed("g_use"): press()
		elif e.is_action_pressed("g_back"): end(-1.0)
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -12.0)

	## What was said was about the one he was on.
	func _never_mind() -> void:
		sure = ""
		said = ""

	## What the button does to the one he's on. Nothing, for the ones that are only there to be read.
	func does() -> String:
		var r: Array = rows()[at_]
		if sure == r[0] + str(r[1]): return "yes, buy it"
		var more := 0
		match r[0]:
			"cash": more = int(Lair.PRICES[r[1]]) - Purse.cash()
			"paint": more = 0 if Paint.has(r[1]) else int(Paint.find(r[1])[2]) - Purse.cash()
			"buy": if G.points < int(Lair.find(r[1])[3]): return "%s to go" % Kit.count(int(Lair.find(r[1])[3]) - G.points, "more point")
		if more > 0: return "$%d more to go" % more
		if r[0] == "paint": return "" if Paint.up(r[1]) else "put it up" if Paint.has(r[1]) else "buy it, and put it up"
		return {"thing": "move it" if r[3] == "out" else "put it out", "buy": "buy it", "cash": "buy it", "throne": "build it", "fort": "build it", "move": "move it", "nose": "go and look", "cover": "send it in", "clear": "clear it", "back": "put it back", "guest": "ask them down"}.get(r[0], "")

	## Whatever costs something asks once more first. If he can't pay, choose() says so.
	func press() -> void:
		var r: Array = rows()[at_]
		var cost := ""
		match r[0]:
			"buy": if G.points >= int(Lair.find(r[1])[3]): cost = r[3]
			"cash": if Purse.cash() >= Lair.PRICES[r[1]]: cost = r[3]
			"paint": if not Paint.has(r[1]) and Purse.cash() >= int(Paint.find(r[1])[2]): cost = r[3]
			"throne": if G.points >= int(Lair.THRONE[Lair.num("throne")][0]): cost = r[3]
		if cost != "" and sure != r[0] + str(r[1]):
			sure = r[0] + str(r[1])
			said = "That's %s, and they don't do refunds. %s again if I'm sure." % [cost, Controls.key("use")]
			return
		sure = ""
		choose()

	func turn(i: int) -> void:
		page = i
		at_ = 0
		top = 0
		_never_mind()

	func choose() -> void:
		if ended: return
		var r: Array = rows()[at_]
		said = ""
		match r[0]:
			"look": return
			"none": said = "Not yet." if r[3] != "finished" else "It's perfect. Don't TOUCH it."
			"buy":
				var q := Lair.find(r[1])
				if G.points < q[3]: said = "Not enough Good Boy Points. Mom's chart has chores on it."
				else:
					G.points -= int(q[3])
					Lair.sub("own")[q[0]] = true
					Sound.play("win")
					pick = ["thing", q[0]]
					end(1.0)
					return
			"cash":
				if not Purse.spend(Lair.PRICES[r[1]], r[2]): said = "He's got $%d. Somebody in town needs something doing. Somebody ALWAYS does." % Purse.cash()
				else:
					Lair.sub("own")[r[1]] = true
					Sound.play("win")
					pick = ["thing", r[1]]
					end(1.0)
					return
			"paint":
				if Paint.up(r[1]): said = "That's what's there now."
				elif not Paint.has(r[1]):
					if not Purse.spend(Paint.find(r[1])[2], r[2]): said = "He's got $%d. Somebody in town needs something doing. Somebody ALWAYS does." % Purse.cash()
					else: Paint.sub("own")[r[1]] = true
			"throne":
				if G.points < Lair.THRONE[Lair.num("throne")][0]: said = "Not enough Good Boy Points. Mom's chart has chores on it."
			"cover":
				if not Lair.short_of(Lair.ISSUES[Lair.num("issue")][1]).is_empty(): said = "It's not what they're after. YET."
			"fort":
				if Lair.spare() < 2: said = "Not enough snacks. I never thought I'd say that."
		if said != "":
			Sound.play("bonk", -10.0)
			return
		pick = [r[0], r[1]]
		end(1.0)

	func _draw() -> void:
		var it := does()
		frame("THE MASTER PLAN", "[%s] [%s]: another page. %s%s: roll it up" % [Controls.key("prev"), Controls.key("next"), "%s: %s. " % [Controls.key("use"), it] if it != "" else "", Controls.key("back")])
		draw_rect(Rect2(area.position + Vector2(554, 58), Vector2(306, 426)), Color("1c3a5a"))
		for i in 11: draw_line(area.position + Vector2(554, 58 + i * 42), area.position + Vector2(860, 58 + i * 42), Color(1, 1, 1, 0.05), 1)
		for i in TABS.size():
			draw_rect(tab(i), Color("24352d") if i == page else Color("1b1e20"))
			middle(tab(i).get_center() + Vector2(0, 8), TABS[i], 21, UI.GREEN if i == page else UI.DIM, Kit.bold)
		var l := rows()
		for i in range(top, mini(l.size(), top + SHOWN)):
			var r := row(i)
			if i == at_: draw_rect(r, Color("24352d"))
			var dull: bool = l[i][0] == "none"
			text(r.position + Vector2(12, 22), l[i][2], 21, UI.DIM if dull else UI.TEXT)
			var w := Kit.ui.get_string_size(l[i][3], HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
			text(r.position + Vector2(r.size.x - 12 - w, 21), l[i][3], 18, UI.GREEN if l[i][3] in ["on the walls", "on the floor", "out", "impressed", "take the picture", "done", "step 3 of 3"] else (UI.AMBER if l[i][0] in ["buy", "throne", "fort", "cash"] or l[i][3].begins_with("$") else UI.DIM))
		if l.size() > SHOWN: draw_rect(Rect2(area.position + Vector2(540, 104 + 341.0 * top / l.size()), Vector2(4, 341.0 * SHOWN / l.size())), UI.LINE)
		var at := area.position + Vector2(574, 96)
		text(at, "What guests look at", 25, Color("d8e8f8"), Kit.hand)
		var d := Lair.score()
		var y := 38
		for k: String in ["m", "c", "w", "s"]:
			text(at + Vector2(0, y), Lair.NEED[k][0], 20, Color("a8c4e0"))
			bar(at + Vector2(100, y - 14), 126, d[k] / (100.0 if k == "s" else 55.0), Color("8ab84a") if k == "s" else Color("e8c040"))
			for n: int in Perks.MARKS[k]: # a notch for every step
				var x := 100 + 126 * n / (100.0 if k == "s" else 55.0)
				draw_rect(Rect2(at + Vector2(x - 1, y - 16), Vector2(2, 16)), Color("1c3a5a") if d[k] >= n else Color("a8c4e0"))
			text(at + Vector2(238, y), str(d[k]), 21, Color.WHITE, Kit.bold)
			y += 34
		text(at + Vector2(0, y), "\"%s\"" % Lair.smell(d.s), 21, Color("8ab84a"), Kit.hand)
		text(at + Vector2(0, y + 34), "%d Good Boy Point%s" % [G.points, "" if G.points == 1 else "s"], 20, UI.AMBER)
		text(at + Vector2(200, y + 34), "$%d" % Purse.cash(), 22, Purse.GREEN, Kit.bold)
		var words: String = said if said != "" else l[at_][4]
		var px := 23
		while px > 16 and Kit.hand.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, 270, px).y > (100.0 if l[at_][0] in ["paint", "thing", "buy", "cash"] else 118.0): px -= 1 # all of it, over what's at the bottom
		draw_multiline_string(Kit.hand, at + Vector2(0, y + 82), words, HORIZONTAL_ALIGNMENT_LEFT, 270, px, 6, Color("ff9a8a") if said != "" else Color("f0f4f8"))
		if l[at_][0] == "paint": # a bit of it, to look at
			var q := Paint.find(l[at_][1])
			draw_rect(Rect2(area.position + Vector2(574, 444), Vector2(266, 32)), Color(q[3]))
			middle(area.position + Vector2(707, 466), q[1], 18, Color("1c1a1e") if Color(q[3]).get_luminance() > 0.3 else Color("f0ece0"), Kit.bold)
		if l[at_][0] in ["thing", "buy", "cash"]:
			var q := Lair.find(l[at_][1])
			if q: text(area.position + Vector2(574, 470), "Majesty %d  Comfort %d  Weird %d%s" % [q[4], q[5], q[6], "  Stuffy %+d" % q[7] if q[7] != 0 else ""], 16, Color("a8c4e0"))
			for r: Array in Lair.SETS: if l[at_][1] in r[2]: text(area.position + Vector2(574, 450), "Set: " + r[1], 16, UI.AMBER)


# ================================================================ putting it down
class Decor extends Mini:
	## The room itself, with something in his hands. Green, it'll go there. Red, it won't.
	var g: Game
	var at := Vector3(5, 0, 5)
	var turn := 0.0
	var ok := false
	var hand_ := Vector3(5, 0, 5) # where he's holding it, before it's lined up
	var seen := Vector3.INF
	var seen_turn := -1.0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func begin() -> void:
		g = o.g
		var f: Array = o.from
		if f:
			hand_ = Vector3(f[0], 0, f[1])
			turn = fposmod(snappedf(f[2], 90.0), 360.0)
		else: look_for()
		settle()

	## Somewhere it'd fit, to begin with.
	func look_for() -> void:
		for r in range(0, 18):
			for j in range(-r, r + 1):
				for i in range(-r, r + 1):
					if maxi(absi(i), absi(j)) != r: continue
					hand_ = Vector3(5.0 + i * 0.5, 0, 5.0 + j * 0.5)
					if not Lair.ROOM.has_point(Vector2(hand_.x, hand_.z)): continue
					for a in [0.0, 90.0]:
						turn = a
						settle()
						if ok: return

	func auto() -> void:
		settle()
		if not ok: look_for()
		if not ok: push_error("ROBOT FAILED nowhere to put " + o.name)
		end(1.0 if ok else 0.0)

	func settle() -> void:
		hand_ = hand_.clamp(Vector3(1.1, 0, 1.1), Vector3(9.9, 0, 9.9))
		at = Vector3(snappedf(hand_.x, 0.25), 0, snappedf(hand_.z, 0.25))
		if o.how == "wall":
			if hand_.x < hand_.z:
				at.x = 1.08
				turn = 90.0
			else:
				at.z = 1.08
				turn = 0.0
			at = at.clamp(Vector3(1.08, 0, 1.08), Vector3(9.4, 0, 9.4))
		if at == seen and turn == seen_turn: return
		seen = at
		seen_turn = turn
		var n: Node3D = g.place.things[o.id].node
		n.position = Vector3(at.x, n.position.y, at.z)
		n.rotation.y = deg_to_rad(turn)
		ok = Lair.fits(g.place, o.id, at, turn, o.how)
		if ok and o.how == "floor" and Lair.foot(g.place, o.id, at, turn).intersects(Lair.BOARD): ok = not o.from.is_empty() and at.is_equal_approx(Vector3(o.from[0], 0, o.from[1])) # what's already there may stay

	func step(dt: float) -> void:
		if ended or g == null or robot: return
		var s := Controls.stick() * 4.0 * dt
		if s != Vector2.ZERO: hand_ += Vector3(s.x + s.y, 0, s.y - s.x) * 0.707
		settle()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25: return
		if e is InputEventMouseMotion:
			var q := g.stage.to_ground(e.position)
			hand_ = Vector3(q.x, 0, q.z)
			return
		if e.is_action_pressed("g_next") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_RIGHT): turn = fposmod(turn + 90.0, 360.0)
		elif e.is_action_pressed("g_prev"): turn = fposmod(turn - 90.0, 360.0)
		elif e.is_action_pressed("g_use") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			settle()
			if ok: end(1.0)
			else: Sound.play("bonk", -8.0)
		elif e.is_action_pressed("g_back"): end(0.0)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		var c := Color("5affa0") if ok else Color("ff5a4a")
		var r := Lair.foot(g.place, o.id, at, turn)
		if o.how == "wall": r = Rect2(at.x, at.z - 0.6, 0.12, 1.2) if turn == 90.0 else Rect2(at.x - 0.6, at.z, 1.2, 0.12)
		var l := PackedVector2Array()
		for q: Vector2 in [r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]: l.append(g.stage.to_screen(Vector3(q.x, 0.02, q.y)))
		draw_colored_polygon(l, Color(c, 0.22))
		l.append(l[0])
		draw_polyline(l, c, 3.0)
		var w := 780.0
		var b := Rect2(size.x / 2 - w / 2, size.y - 128, w, 96)
		draw_rect(b, Color("121416", 0.92))
		draw_rect(b, UI.LINE, false, 2)
		var what: String = o.name + ("" if ok else ": not there. Something's in the way, or would be.")
		middle(b.position + Vector2(w / 2, 36), what, fit(Kit.bold, what, 25, w - 24), UI.TEXT if ok else c, Kit.bold)
		middle(b.position + Vector2(w / 2, 72), "%s: move. %s%s: put it down. %s: put it back" % [Controls.key("move"), "" if o.how == "wall" else "[%s] [%s]: turn. " % [Controls.key("prev"), Controls.key("next")], Controls.key("use"), Controls.key("back")], 20, UI.DIM)


# ================================================================ follow your nose
class Sniff extends Mini:
	## Three things are in here somewhere. The nose knows how close. Dig where it's worst.
	var list: Array = [] # [what, where, found]
	var at := Vector2(410, 420)
	var left := 45.0
	var found: Array = []
	var digs := 6
	var holes: Array = []
	var said := "Sniff about. Dig where it's stuffiest."
	var puff := 0.0
	var over_ := false
	const ROOM_ := Rect2(28, 66, 560, 410)

	func begin() -> void:
		left = Blade.by(70.0, 45.0)
		var l: Array = o.what.duplicate()
		l.shuffle()
		for k: String in l.slice(0, 3):
			var p := Vector2.ZERO
			for i in 60:
				p = Vector2(randf_range(60, 556), randf_range(98, 444))
				if list.all(func(q: Array) -> bool: return q[1].distance_to(p) > 150.0): break
			list.append([k, p, false])

	func auto() -> void:
		for q: Array in list: found.append(q[0])
		end()

	## How bad it is, right there. 0 to 1.
	func bad(p: Vector2) -> float:
		var n := 0.0
		for q: Array in list:
			if not q[2]: n = maxf(n, 1.0 - q[1].distance_to(p) / 260.0)
		return clampf(n, 0.0, 1.0)

	func step(dt: float) -> void:
		if over_ or ended: return
		left -= dt
		at = (at + Controls.stick() * 250.0 * dt).clamp(ROOM_.position + Vector2(14, 14), ROOM_.end - Vector2(14, 14))
		puff -= dt * (1.0 + bad(at) * 9.0)
		if puff <= 0.0:
			puff = 1.4
			Sound.play("puff" if false else "tick", -16.0 + bad(at) * 8.0, 0.7 + bad(at) * 0.7)
		if left <= 0.0: finish("I have to stop. I can taste colors.")

	func finish(s: String) -> void:
		over_ = true
		said = s
		end(float(found.size()), 1.6 if not robot else 0.0)

	func dig() -> void:
		var hit := false
		for q: Array in list:
			if not q[2] and q[1].distance_to(at) < Blade.by(50.0, 36.0):
				q[2] = true
				hit = true
				found.append(q[0])
				said = Lair.NOSE[q[0]][1]
				Sound.play("good")
		if not hit:
			digs -= 1
			holes.append(at)
			Sound.play("bonk", -6.0)
			said = Fresh.of(["Carpet. More carpet. CARPET.", "A quarter. It's not what I'm here for. I've kept it.", "That's structural.", "Nothing. And now there's a hole."])
		if found.size() == list.size(): finish(said)
		elif digs <= 0: finish("I've run out of floor.")

	func _input(e: InputEvent) -> void:
		if ended or over_ or t < 0.3: return
		if e is InputEventMouseMotion:
			at = (mouse_at(e) - area.position).clamp(ROOM_.position + Vector2(14, 14), ROOM_.end - Vector2(14, 14))
			return
		if pressed(e): dig()
		elif e.is_action_pressed("g_back"): finish("Some things are better left.")
		else: return
		get_viewport().set_input_as_handled()

	var room: Scenery
	var nose: Scenery

	func _room() -> void: # his end of it, from up by the pipes
		room = Scenery.new(self, ROOM_.size, 0, {"tilt": 66.0, "dim": 0.85})
		room.ground(Color("6a6058"), 13, 2.0)
		room.prop("rug", 262, 206, {"c": "4a5a6a"}, 0.0, 1.0)
		room.m.box(room.floor_at(262, 204) + Vector3(0, 0.02, 0), Vector3(2.8, 0.03, 2.2), Color("4a5a6a"), 4).box(room.floor_at(262, 204) + Vector3(0, 0.03, 0), Vector3(2.5, 0.03, 1.9), Color("5e6e80"), 4)
		var bed := room.floor_at(62, 292)
		room.m.box(bed + Vector3(0, 0.2, 0), Vector3(1.4, 0.4, 2.3), Color("6a4a34"), 1).soft(bed + Vector3(0, 0.48, 0.04), Vector3(1.3, 0.26, 2.1), 0.1, Color("d8d4c8"), 15).soft(bed + Vector3(0.02, 0.56, 0.34), Vector3(1.38, 0.24, 1.5), 0.1, Color("6a7a9a"), 16).soft(bed + Vector3(-0.05, 0.66, -0.76), Vector3(0.84, 0.2, 0.46), 0.09, Color("f0ece0"), 15)
		var desk := room.floor_at(168, 42)
		room.m.box(desk + Vector3(0, 0.7, 0), Vector3(1.8, 0.08, 0.7), Color("8a6440"), 1).box(desk + Vector3(0, 0.34, 0), Vector3(1.6, 0.66, 0.5), Color("5a3e28"), 1).soft(desk + Vector3(-0.2, 0.98, -0.08), Vector3(0.56, 0.44, 0.4), 0.05, Color("c8c4b4")).cyl(desk + Vector3(0.6, 0.74, 0.1), 0.09, 0.09, 0.18, Color("c84a3a"))
		var shelf_ := room.floor_at(506, 186)
		room.m.box(shelf_ + Vector3(0, 0.5, 0), Vector3(1.3, 1.0, 2.0), Color("7a6a58"), 1)
		for i in 5: room.m.soft(shelf_ + Vector3(-0.1 + (i % 2) * 0.2, 1.12, -0.76 + i * 0.38), Vector3(0.7, 0.24, 0.3), 0.04, [Color("a86a4a"), Color("5a7a6a"), Color("c8b070"), Color("7a5a8a"), Color("8a8a92")][i])
		room.prop("beanbag", 398, 336, {}, 20.0, 1.0)
		for i in 9: # socks
			var p := room.floor_at(40 + (i * 137) % 470, 76 + (i * 89) % 300) + Vector3(0, 0.05, 0)
			var c := Color("6a8a4a") if i % 2 else Color("4a7ab8")
			var way := Vector3(cos(i * 2.1), 0, sin(i * 2.1))
			room.m.bar(p, p + way * 0.22, 0.07, c, 15, 0, 8).bar(p + way * 0.22, p + way * 0.26 + way.rotated(Vector3.UP, 1.4) * 0.16, 0.07, c.lightened(0.15), 15, 0, 8)
		for q: Array in [[330, 60], [60, 130], [210, 360], [440, 60]]: room.m.box(room.floor_at(q[0], q[1]) + Vector3(0, 0.02, 0), Vector3(0.34, 0.02, 0.44), Color("e8e4d8"))
		var b := Kit.Mesher.new().ball(Vector3(0, 0.4, 0), Vector3(0.2, 0.28, 0.2), Color("ecc4aa")).ball(Vector3(0, 0.24, 0.12), Vector3(0.2, 0.17, 0.2), Color("f0c0a4"))
		for x: float in [-0.15, 0.15]: b.ball(Vector3(x, 0.2, 0.05), Vector3(0.12, 0.11, 0.13), Color("ecc4aa"))
		nose = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 70))

	func _draw() -> void:
		frame("WHAT IS THAT", "%s: sniff about. %s: dig. %s: leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		var a := area.position
		if room == null: _room()
		room.show(self, a + ROOM_.position)
		draw_rect(Rect2(a + ROOM_.position, ROOM_.size), Color("3a322c"), false, 3)
		for h: Vector2 in holes:
			draw_circle(a + h, 15, Color("2a2420"))
		for q: Array in list:
			if q[2]:
				draw_circle(a + q[1], 20, Color("2a2420"))
				draw_line(a + q[1] + Vector2(-9, 0), a + q[1] + Vector2(-2, 8), UI.GREEN, 5)
				draw_line(a + q[1] + Vector2(-2, 8), a + q[1] + Vector2(11, -9), UI.GREEN, 5)
		var n := bad(at)
		for i in 5: # what the nose can feel
			var w := fposmod(t * (0.5 + n) + i * 0.2, 1.0)
			draw_arc(a + at + Vector2(sin(t * 5 + i * 2) * 5, 8 - w * 44), 5 + w * 13, PI * 1.1, PI * 1.9, 8, Color(0.55, 0.8, 0.3, (1.0 - w) * (0.15 + n * 0.85)), 3)
		var p := a + at
		nose.stand(self, p + Vector2(0, 21))
		for x: float in [-5.0, 5.0]: draw_circle(p + Vector2(x, 8), 3 + n * 2 * absf(sin(t * (4 + n * 10))), Color("7a4a3a"))
		var g_ := a + Vector2(612, 90)
		text(g_, "The nose says", 22, UI.DIM)
		text(g_ + Vector2(0, 40), ["Fine", "Hm", "HM", "Oh no", "OH NO", "HERE"][mini(5, int(n * 6.0))], 40, Color("8ab84a").lerp(Color("ff5a4a"), n), Kit.title)
		bar(g_ + Vector2(0, 62), 236, n, Color("8ab84a").lerp(Color("ff5a4a"), n))
		text(g_ + Vector2(0, 126), "Found: %d of %d" % [found.size(), list.size()], 23, UI.TEXT)
		text(g_ + Vector2(0, 156), "Digs left: %d" % digs, 23, UI.TEXT)
		text(g_ + Vector2(0, 186), "Breath: %d" % ceili(maxf(0, left)), 23, UI.TEXT if left > 10 else Color("ff8a7a"))
		draw_multiline_string(Kit.hand, g_ + Vector2(0, 246), said, HORIZONTAL_ALIGNMENT_LEFT, 240, 24, 6, UI.AMBER)


# ================================================================ what it's all made of

const STEEL := Color("9aa0a6")
const GOLD := Color("d8a838")
const WOOD := Color("7a5638")
const DARK := Color("26262c")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match kind:
		"lr_plans": # a blueprint, unrolled, with a mug on each end
			m.size = Vector3.ZERO
			m.box(v.call(0, 0.012, 0), v.call(1.0, 0.012, 0.66), Color("2a5a8a")).box(v.call(0, 0.02, 0), v.call(0.9, 0.004, 0.56), Color("3a6a9c"))
			for q: Array in [[0, -0.2, 0.7, 0.02], [0, 0.2, 0.7, 0.02], [-0.35, 0, 0.02, 0.4], [0.35, 0, 0.02, 0.4], [0.1, 0.05, 0.02, 0.28], [-0.12, -0.05, 0.4, 0.02]]: m.box(v.call(q[0], 0.024, q[1]), v.call(q[2], 0.004, q[3]), Color("d8e8f8"), 0, 0.3)
			m.cyl(v.call(-0.46, 0.02, 0.28), 0.06, 0.06, 0.11, Color("c83a34")).cyl(v.call(0.45, 0.02, -0.26), 0.06, 0.06, 0.11, Color("e8e4d8"))
			m.bar(v.call(0.5, 0.05, -0.33), v.call(0.5, 0.05, 0.33), 0.035, Color("2a5a8a"))
			m.light(v.call(0, 0.6, 0), Color("a8d0ff"), 0.5, 1.6)
		"lr_curb":
			Props.build("lr_" + o.get("of", "cone"), m, {})
			m.size = Vector3.ZERO
			m.at(v.call(0.55, 0.32, 0.5), v.call(-12, 0, 3)).box(v.call(0, 0, 0), v.call(0.5, 0.34, 0.02), Color("b48d5c")).say(v.call(0, -0.02, 0.015), Vector3.ZERO, "FREE", 0.17, Color("2a2420"), "hand").at()
			m.light(v.call(0, 1.4, 0.5), Color("ffd890"), 0.5, 2.0)
		"lr_crate":
			m.size = Vector3.ZERO
			_crate(m, Vector3.ZERO, int(o.get("n", 0)))
			m.light(v.call(0, 0.9, 0.3), Color("ffd890"), 0.4, 1.4)
		"lr_flies":
			m.size = Vector3.ZERO
			for i in 14: m.ball(v.call(sin(i * 2.4) * 0.7, 0.7 + (i % 5) * 0.22, cos(i * 1.7) * 0.6), v.call(0.02, 0.02, 0.02), Color("d8ccaa"))
			for i in 5: m.at(v.call(sin(i * 1.3) * 0.5, 0.75 + i * 0.2, cos(i * 2.1) * 0.4), v.call(0, i * 40, 20)).box(Vector3.ZERO, v.call(0.02, 0.3, 0.02), Color("c8b890"), 0, 0.5)
			m.at().light(v.call(0, 1.0, 0), Color("ffe0a0"), 1.1, 2.6)
		"lr_throne": _throne_prop(m, int(o.get("n", 1)))
		"lr_fort": _fort_prop(m, int(o.get("n", 1)))
		"lr_rope":
			m.size = v.call(1.3, 1.0, 0.36)
			for x: float in [-0.55, 0.55]: m.cyl(v.call(x, 0, 0), 0.16, 0.14, 0.05, GOLD).cyl(v.call(x, 0.05, 0), 0.03, 0.03, 0.85, GOLD).ball(v.call(x, 0.94, 0), v.call(0.06, 0.06, 0.06), GOLD)
			for i in 8:
				var a := i / 8.0
				var b := (i + 1) / 8.0
				m.bar(v.call(-0.55 + a * 1.1, 0.82 - sin(a * PI) * 0.26, 0), v.call(-0.55 + b * 1.1, 0.82 - sin(b * PI) * 0.26, 0), 0.04, Color("a82a3a"))
		"lr_fern":
			m.size = v.call(0.6, 1.1, 0.6)
			m.cyl(v.call(0, 0, 0), 0.18, 0.24, 0.36, Color("b8623a"))
			for i in 12:
				var a := i * TAU / 12.0
				var k := 0.32 + 0.12 * (i % 3)
				var mid := Vector3(cos(a) * k * 0.6, 0.85 + 0.08 * (i % 2), sin(a) * k * 0.6)
				m.bar(v.call(0, 0.36, 0), mid, 0.02, Color("3a7a3a")).bar(mid, Vector3(cos(a) * k, 0.62, sin(a) * k), 0.045, Color("4a9a4a"), 0, 0, 5, 0.01)
			m.box(v.call(0.16, 0.5, 0.16), v.call(0.1, 0.07, 0.01), Color("f0ece0"))
		"lr_candle":
			m.size = v.call(0.44, 0.7, 0.44)
			m.box(v.call(0, 0.24, 0), v.call(0.42, 0.48, 0.42), WOOD, 1).cyl(v.call(0, 0.48, 0), 0.11, 0.11, 0.17, Color("6a7a5a")).box(v.call(0, 0.56, 0.112), v.call(0.12, 0.09, 0.004), Color("f0e8d0")).ball(v.call(0, 0.71, 0), v.call(0.025, 0.05, 0.025), Color("ffd070"), 0, 2.0)
			m.light(v.call(0, 0.9, 0), Color("ffb860"), 1.0, 2.6)
		"lr_fan":
			m.size = v.call(0.62, 0.66, 0.26)
			for q: Array in [[0, 0.03, 0.62, 0.06], [0, 0.63, 0.62, 0.06], [-0.28, 0.33, 0.06, 0.6], [0.28, 0.33, 0.06, 0.6]]: m.box(v.call(q[0], q[1], 0), v.call(q[2], q[3], 0.22), Color("d8d4c4"))
			m.ball(v.call(0, 0.33, 0), v.call(0.07, 0.07, 0.07), Color("4a7ab8"))
			for i in 5: m.at(v.call(0, 0.33, 0), v.call(0, 0, i * 72)).box(v.call(0, 0.14, 0), v.call(0.12, 0.2, 0.03), Color("6a9ad0")).at()
			for i in 7: m.box(v.call(-0.24 + i * 0.08, 0.33, 0.1), v.call(0.01, 0.56, 0.01), STEEL)
			for x: float in [-0.12, 0.1]: m.at(v.call(x, 0.45, 0.24), v.call(60, 0, 0)).box(Vector3.ZERO, v.call(0.03, 0.26, 0.01), Color("e85a8a")).at()
		"lr_globe":
			m.size = v.call(0.6, 1.1, 0.6)
			for i in 3: m.bar(v.call(0, 0.4, 0), v.call(cos(i * TAU / 3) * 0.26, 0, sin(i * TAU / 3) * 0.26), 0.03, WOOD)
			m.cyl(v.call(0, 0.38, 0), 0.04, 0.04, 0.16, GOLD).ball(v.call(0, 0.8, 0), v.call(0.27, 0.27, 0.27), Color("4a86b8"))
			for q: Array in [[0.12, 0.86, 0.2, 0.13], [-0.14, 0.9, 0.16, 0.1], [0.02, 0.66, 0.2, 0.09], [0.2, 0.72, 0.1, 0.1], [-0.2, 0.74, 0.1, 0.08]]: m.ball(v.call(q[0], q[1], q[2]), v.call(q[3], q[3] * 0.7, 0.05), Color("7aa850"))
			m.ball(v.call(-0.05, 0.8, 0.255), v.call(0.05, 0.035, 0.025), Color("e84a5a")).bar(v.call(-0.2, 1.05, 0), v.call(0.2, 0.53, 0), 0.015, GOLD)
		"lr_knight":
			m.size = v.call(0.7, 1.95, 0.5)
			m.box(v.call(0, 0.05, 0), v.call(0.66, 0.1, 0.5), WOOD, 1)
			for x: float in [-0.12, 0.12]: m.soft(v.call(x, 0.48, 0), v.call(0.18, 0.76, 0.2), 0.06, STEEL).box(v.call(x, 0.14, 0.08), v.call(0.17, 0.09, 0.32), STEEL.darkened(0.15))
			m.soft(v.call(0, 1.16, 0), v.call(0.54, 0.62, 0.34), 0.12, STEEL.lightened(0.08)).box(v.call(0, 1.16, 0.172), v.call(0.02, 0.5, 0.01), STEEL.darkened(0.3)).box(v.call(0, 0.86, 0), v.call(0.46, 0.08, 0.36), Color("6a4a34"))
			m.soft(v.call(0, 1.66, 0), v.call(0.3, 0.36, 0.32), 0.12, STEEL).box(v.call(0, 1.69, 0.155), v.call(0.2, 0.035, 0.02), DARK).bar(v.call(0, 1.84, 0), v.call(-0.02, 2.02, -0.14), 0.05, Color("c83a4a"), 0, 0, 6, 0.02)
			m.soft(v.call(0.34, 1.32, 0), v.call(0.2, 0.2, 0.24), 0.09, STEEL).bar(v.call(0.36, 1.26, 0), v.call(0.4, 0.92, 0.1), 0.07, STEEL).bar(v.call(0.42, 0.1, 0.18), v.call(0.42, 1.9, 0.18), 0.02, WOOD).ball(v.call(0.42, 1.95, 0.18), v.call(0.05, 0.12, 0.02), STEEL)
			m.soft(v.call(-0.3, 1.32, 0), v.call(0.14, 0.18, 0.2), 0.07, STEEL.darkened(0.3))
		"lr_couch":
			m.size = v.call(1.0, 0.85, 0.9)
			var c := Color("7a8a4a")
			m.soft(v.call(0, 0.28, 0), v.call(1.0, 0.44, 0.9), 0.08, c, 15).soft(v.call(0, 0.62, -0.33), v.call(0.96, 0.62, 0.26), 0.1, c, 15).soft(v.call(-0.4, 0.44, 0.02), v.call(0.24, 0.5, 0.88), 0.09, c.darkened(0.1), 15).soft(v.call(0.1, 0.53, 0.1), v.call(0.76, 0.17, 0.62), 0.07, c.lightened(0.08), 15)
			m.box(v.call(0.49, 0.4, -0.05), v.call(0.03, 0.62, 0.7), Color("d8c08a"), 16) # where the other half was
			m.box(v.call(0.3, 0.06, 0.4), v.call(0.36, 0.08, 0.12), Color("a83a32")) # a brick
		"lr_cone":
			m.size = v.call(0.5, 1.6, 0.5)
			m.cyl(v.call(0, 0, 0), 0.2, 0.16, 0.05, DARK).cyl(v.call(0, 0.05, 0), 0.025, 0.025, 1.0, STEEL)
			m.box(v.call(0, 1.03, 0), v.call(0.46, 0.04, 0.46), Color("e8682a"), 0, 0.5).cyl(v.call(0, 1.05, 0), 0.18, 0.04, 0.5, Color("ff7a30"), 0, 0.9).cyl(v.call(0, 1.18, 0), 0.142, 0.115, 0.1, Color("fff0d8"), 0, 1.2)
			m.light(v.call(0, 1.0, 0.1), Color("ff9a4a"), 1.5, 4.0)
		"lr_barrel":
			m.size = v.call(0.72, 0.86, 0.72)
			m.cyl(v.call(0, 0, 0), 0.27, 0.34, 0.4, Color("8a6238"), 1, 0, 14).cyl(v.call(0, 0.4, 0), 0.34, 0.27, 0.4, Color("8a6238"), 1, 0, 14)
			for y: float in [0.1, 0.62]: m.cyl(v.call(0, y, 0), 0.315, 0.315, 0.05, STEEL.darkened(0.3), 0, 0, 14)
			m.cyl(v.call(0, 0.8, 0), 0.36, 0.36, 0.04, WOOD.lightened(0.1), 1, 0, 14).say(v.call(0, 0.4, 0.345), Vector3.ZERO, "PICKLES\n1974", 0.1, Color("2a2018"))
			m.cyl(v.call(0.1, 0.84, 0.05), 0.045, 0.045, 0.13, Color("6ab84a")).box(v.call(-0.12, 0.86, 0.02), v.call(0.2, 0.03, 0.15), Color("c83a4a"))
		"lr_brenda":
			m.size = v.call(0.5, 1.75, 0.4)
			var c := Color("e8d8c8")
			m.cyl(v.call(0, 0, 0), 0.22, 0.22, 0.04, STEEL).cyl(v.call(0, 0.04, 0), 0.025, 0.025, 0.7, STEEL)
			m.soft(v.call(0, 0.86, 0), v.call(0.34, 0.3, 0.24), 0.1, Color("4a6a8a")).soft(v.call(0, 1.2, 0), v.call(0.36, 0.5, 0.22), 0.1, Color("4a6a8a")).cyl(v.call(0, 1.42, 0), 0.05, 0.05, 0.1, c).ball(v.call(0, 1.63, 0), v.call(0.11, 0.145, 0.12), c)
			m.bar(v.call(0.18, 1.38, 0), v.call(0.34, 1.14, 0.1), 0.045, c).bar(v.call(0.34, 1.14, 0.1), v.call(0.3, 1.42, 0.22), 0.035, c) # waving
			m.bar(v.call(-0.18, 1.38, 0), v.call(-0.24, 0.98, 0.04), 0.045, c)
			m.ball(v.call(0, 1.76, -0.01), v.call(0.16, 0.06, 0.16), Color("8a7a5a")).cyl(v.call(0, 1.74, -0.01), 0.22, 0.22, 0.015, Color("8a7a5a")) # one of his hats
			for x: float in [-0.04, 0.04]: m.ball(v.call(x, 1.65, 0.112), v.call(0.018, 0.01, 0.01), Color("5a4a48"))
		"lr_stain":
			m.size = v.call(1.7, 0.0, 1.4)
			for q: Array in [[0, 0, 0.62], [0.42, 0.2, 0.36], [-0.44, 0.24, 0.32], [0.3, -0.38, 0.28], [-0.34, -0.3, 0.36], [0.72, 0.42, 0.11], [-0.76, -0.1, 0.12]]: m.cyl(v.call(q[0], 0.0, q[1]), q[2], q[2], 0.04, Color("7a3a4a"), 15, 0, 18)
			for q: Array in [[0, 0, 0.4], [0.36, 0.18, 0.2], [-0.3, -0.24, 0.2]]: m.cyl(v.call(q[0], 0.0, q[1]), q[2], q[2], 0.046, Color("9a5060"), 15, 0, 18)
		"lr_signal":
			m.size = v.call(0.44, 1.7, 0.44)
			m.cyl(v.call(0, 0, 0), 0.22, 0.2, 0.08, DARK).cyl(v.call(0, 0.08, 0), 0.04, 0.04, 0.7, DARK).box(v.call(0, 1.22, 0), v.call(0.36, 0.94, 0.26), Color("d8a020"))
			for i in 3: m.ball(v.call(0, 1.53 - i * 0.3, 0.13), v.call(0.1, 0.1, 0.03), [Color("ff4a3a"), Color("6a5a20"), Color("205a30")][i], 0, 1.6 if i == 0 else 0.0).box(v.call(0, 1.64 - i * 0.3, 0.18), v.call(0.24, 0.02, 0.12), DARK)
			m.light(v.call(0, 1.5, 0.35), Color("ff5a40"), 1.2, 3.0)
		"lr_tub":
			m.size = v.call(1.5, 0.75, 0.75)
			m.soft(v.call(0, 0.42, 0), v.call(1.5, 0.5, 0.75), 0.18, Color("ece8e0")).soft(v.call(0, 0.665, 0), v.call(1.24, 0.02, 0.5), 0.1, Color("b8b0a4")).soft(v.call(0.2, 0.67, 0), v.call(0.8, 0.06, 0.46), 0.05, Color("a83a5a"), 16)
			for x: float in [-0.5, 0.5]:
				for z: float in [-0.22, 0.22]: m.ball(v.call(x, 0.08, z), v.call(0.06, 0.09, 0.06), GOLD)
			m.soft(v.call(-0.46, 0.76, 0), v.call(0.3, 0.16, 0.4), 0.07, Color("e8c848"), 16).bar(v.call(0.68, 0.6, 0), v.call(0.68, 0.9, 0), 0.025, GOLD).bar(v.call(0.68, 0.9, 0), v.call(0.54, 0.86, 0), 0.025, GOLD)
		"lr_tapestry":
			m.size = v.call(1.5, 0, 0.1)
			m.bar(v.call(-0.8, 2.15, 0.05), v.call(0.8, 2.15, 0.05), 0.025, GOLD).box(v.call(0, 1.6, 0.03), v.call(1.4, 1.05, 0.03), Color("7a2a34"), 16).box(v.call(0, 1.62, 0.05), v.call(1.2, 0.84, 0.01), Color("4a6a4a"), 16)
			for i in 6: m.ball(v.call(-0.5 + i * 0.13, 1.68, 0.06), v.call(0.035, 0.04, 0.01), Color("e0b090")).box(v.call(-0.5 + i * 0.13, 1.57, 0.06), v.call(0.06, 0.14, 0.01), [Color("c8a040"), Color("4a6ab8"), Color("b84a3a")][i % 3])
			m.ball(v.call(0.42, 1.5, 0.06), v.call(0.12, 0.08, 0.012), Color("e8a0a0")).ball(v.call(0.54, 1.53, 0.06), v.call(0.05, 0.05, 0.014), Color("e8a0a0"))
			for i in 9: m.box(v.call(-0.64 + i * 0.16, 1.03, 0.03), v.call(0.05, 0.1, 0.02), GOLD)
		"lr_portrait":
			m.size = v.call(1.0, 0, 0.1)
			m.box(v.call(0, 1.7, 0.03), v.call(0.92, 1.12, 0.06), GOLD).box(v.call(0, 1.7, 0.065), v.call(0.74, 0.94, 0.01), Color("3a2a28"))
			m.soft(v.call(0, 1.42, 0.075), v.call(0.56, 0.34, 0.02), 0.08, Color("26262c")).ball(v.call(0, 1.76, 0.08), v.call(0.15, 0.18, 0.02), Color("e0b090")).ball(v.call(0, 1.64, 0.09), v.call(0.11, 0.09, 0.015), Color("6a4a30"))
			m.box(v.call(0, 1.9, 0.095), v.call(0.44, 0.03, 0.012), DARK).box(v.call(0, 1.97, 0.095), v.call(0.26, 0.13, 0.012), DARK)
			for x: float in [-0.055, 0.055]: m.ball(v.call(x, 1.79, 0.1), v.call(0.018, 0.018, 0.006), DARK)
			m.ball(v.call(0.2, 1.5, 0.09), v.call(0.05, 0.03, 0.012), Color("e8b850"))
		"lr_map":
			m.size = v.call(1.4, 0, 0.08)
			m.box(v.call(0, 1.6, 0.02), v.call(1.36, 0.96, 0.03), Color("b48d5c")).box(v.call(0, 1.6, 0.04), v.call(1.2, 0.8, 0.008), Color("e8dfc0")).box(v.call(-0.3, 1.7, 0.046), v.call(0.5, 0.4, 0.004), Color("a8c090")).box(v.call(0.36, 1.42, 0.046), v.call(0.36, 0.3, 0.004), Color("8ab8d0"))
			var pins := [Vector3(-0.45, 1.8, 0.06), Vector3(0.1, 1.9, 0.06), Vector3(0.45, 1.5, 0.06), Vector3(-0.1, 1.35, 0.06), Vector3(-0.5, 1.45, 0.06)]
			for i in 5: m.ball(pins[i], v.call(0.025, 0.025, 0.025), Color("d8383a")).bar(pins[i], pins[(i + 2) % 5], 0.006, Color("d8383a") if i < 4 else Color("3a6ad8"))
		"lr_disco": # it hangs, over nothing in particular
			m.size = v.call(0.5, 0, 0.5)
			m.bar(v.call(0, 3.2, 0), v.call(0, 2.75, 0), 0.01, DARK).ball(v.call(0, 2.55, 0), v.call(0.22, 0.22, 0.22), Color("c8d4e0"), 0, 0.7)
			for i in 16: m.ball(v.call(sin(i * 2.4) * (0.3 + (i % 5) * 0.2), 0.02, cos(i * 2.4) * (0.3 + (i % 5) * 0.2)), v.call(0.07, 0.004, 0.05), [Color("ffd0f0"), Color("d0f0ff"), Color("fff0c0")][i % 3], 0, 1.0)
			m.light(v.call(0, 2.0, 0), Color("e0d0ff"), 1.0, 3.6)
		"lr_moat":
			m.size = v.call(2.0, 0, 1.0)
			m.soft(v.call(0, 0.012, 0), v.call(2.0, 0.024, 1.0), 0.01, Color("3a7ab0"), 15)
			for i in 7: m.box(v.call(-0.8 + i * 0.27, 0.027, 0.2 * sin(i * 2.0)), v.call(0.18, 0.004, 0.03), Color("a8d8f0"))
			m.box(v.call(0.5, 0.028, -0.2), v.call(0.26, 0.005, 0.1), Color("4a8a4a")).box(v.call(0.66, 0.028, -0.2), v.call(0.06, 0.005, 0.16), Color("4a8a4a"))
		"lr_popcorn":
			m.size = v.call(0.8, 1.6, 0.6)
			for x: float in [-0.34, 0.34]: m.at(v.call(x, 0.2, 0.24), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.2, 0.2, 0.03, GOLD, 0, 0, 14).at()
			m.box(v.call(0, 0.5, 0), v.call(0.74, 0.5, 0.5), Color("c8343a")).box(v.call(0, 0.5, 0.253), v.call(0.6, 0.26, 0.01), Color("f4ecd8")).say(v.call(0, 0.5, 0.262), Vector3.ZERO, "POPCORN", 0.12, Color("c8343a"), "title")
			m.box(v.call(0, 1.06, 0), v.call(0.66, 0.6, 0.44), Color("b8ccd8")).soft(v.call(0, 0.9, 0), v.call(0.68, 0.26, 0.46), 0.08, Color("f8e090"))
			for x: float in [-0.35, 0.35]: m.box(v.call(x, 1.06, 0.22), v.call(0.05, 0.62, 0.05), Color("c8343a"))
			m.box(v.call(0, 1.42, 0), v.call(0.8, 0.12, 0.56), Color("c8343a")).soft(v.call(0, 1.52, 0), v.call(0.6, 0.12, 0.42), 0.05, Color("f4ecd8")).light(v.call(0, 1.1, 0.4), Color("ffe0a0"), 0.2, 1.6)
		"lr_bubble":
			m.size = v.call(0.4, 1.6, 0.4)
			m.cyl(v.call(0, 0, 0), 0.19, 0.17, 0.16, DARK).cyl(v.call(0, 0.16, 0), 0.12, 0.12, 1.3, Color("5ab8e0"), 0, 0.8).cyl(v.call(0, 1.46, 0), 0.15, 0.13, 0.08, DARK)
			for i in 9: m.ball(v.call(sin(i * 2.1) * 0.08, 0.26 + i * 0.13, 0.09), v.call(0.03, 0.035, 0.03), Color("e8faff"), 0, 1.4)
			m.light(v.call(0, 0.9, 0.2), Color("6ac8ff"), 1.0, 3.0)
		"lr_periscope":
			m.size = v.call(0.44, 1.9, 0.44)
			m.cyl(v.call(0, 0, 0), 0.2, 0.18, 0.06, STEEL.darkened(0.3)).cyl(v.call(0, 1.1, 0), 0.07, 0.07, 1.5, Color("6a7a84")).soft(v.call(0, 1.1, 0), v.call(0.22, 0.32, 0.2), 0.05, Color("4a5a64")).cyl(v.call(0, 0.06, 0), 0.03, 0.03, 0.9, STEEL.darkened(0.2))
			for x: float in [-1.0, 1.0]: m.bar(v.call(x * 0.1, 1.06, 0), v.call(x * 0.26, 1.02, 0.04), 0.022, DARK).ball(v.call(x * 0.05, 1.18, 0.11), v.call(0.035, 0.035, 0.03), DARK)
		"lr_jukebox":
			m.size = v.call(0.85, 1.5, 0.55)
			m.box(v.call(0, 0.55, 0), v.call(0.82, 1.1, 0.5), WOOD, 1).at(v.call(0, 1.08, -0.25), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.41, 0.41, 0.5, WOOD, 1, 0, 18).at()
			m.at(v.call(0, 1.08, 0.25), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.36, 0.36, 0.012, Color("ffb040"), 0, 1.0, 18).cyl(v.call(0, 0.012, 0), 0.26, 0.26, 0.008, Color("3a2a3a"), 0, 0, 18).at()
			for x: float in [-0.35, 0.35]: m.box(v.call(x, 0.56, 0.256), v.call(0.07, 1.0, 0.02), Color("ff6a8a"), 0, 1.3)
			for i in 5: m.box(v.call(0, 0.24 + i * 0.09, 0.258), v.call(0.5, 0.04, 0.012), STEEL)
			m.box(v.call(0, 0.84, 0.27), v.call(0.5, 0.12, 0.04), Color("f4ecd8")).light(v.call(0, 1.0, 0.6), Color("ff9a5a"), 1.2, 3.0)
		"lr_meter":
			m.size = v.call(0.36, 1.45, 0.36)
			m.ball(v.call(0, 0.04, 0), v.call(0.2, 0.1, 0.2), Color("a8a49a")).cyl(v.call(0, 0.1, 0), 0.03, 0.03, 0.95, STEEL).soft(v.call(0, 1.16, 0), v.call(0.2, 0.26, 0.14), 0.05, Color("5a6a78")).ball(v.call(0, 1.29, 0), v.call(0.1, 0.1, 0.07), Color("5a6a78")).box(v.call(0, 1.3, 0.066), v.call(0.12, 0.05, 0.012), Color("e8e4d8")).box(v.call(0, 1.13, 0.074), v.call(0.06, 0.02, 0.008), DARK).box(v.call(0.02, 1.3, 0.074), v.call(0.008, 0.05, 0.008), Color("d8383a"))
		"lr_gator":
			m.size = v.call(1.5, 0.6, 0.55)
			var c := Color("5ab85a")
			m.ball(v.call(0, 0.24, 0), v.call(0.42, 0.22, 0.25), c).ball(v.call(0.44, 0.26, 0), v.call(0.2, 0.17, 0.18), c).soft(v.call(0.62, 0.19, 0), v.call(0.32, 0.12, 0.24), 0.05, c).soft(v.call(0.62, 0.11, 0), v.call(0.3, 0.05, 0.22), 0.02, Color("f0e8a0")).bar(v.call(-0.36, 0.22, 0), v.call(-0.74, 0.3, 0.06), 0.13, c, 0, 0, 8, 0.03)
			for i in 5: m.ball(v.call(-0.32 + i * 0.16, 0.45 - 0.02 * absi(i - 2), 0), v.call(0.05, 0.06, 0.03), Color("e8d040"))
			for z: float in [-1.0, 1.0]: m.ball(v.call(0.46, 0.43, z * 0.09), v.call(0.055, 0.06, 0.055), Color.WHITE).ball(v.call(0.5, 0.44, z * 0.1), v.call(0.025, 0.03, 0.03), DARK).ball(v.call(0.2, 0.09, z * 0.25), v.call(0.11, 0.08, 0.08), c).ball(v.call(-0.24, 0.09, z * 0.25), v.call(0.11, 0.08, 0.08), c)
		"lr_clock":
			m.size = v.call(0.6, 0, 0.16)
			m.box(v.call(0, 1.75, 0.07), v.call(0.36, 0.38, 0.14), WOOD, 1)
			for x: float in [-1.0, 1.0]: m.at(v.call(x * 0.12, 1.99, 0.08), v.call(0, 0, -x * 38)).box(Vector3.ZERO, v.call(0.36, 0.04, 0.22), WOOD.darkened(0.25), 1).at()
			m.at(v.call(0, 1.7, 0.14), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.11, 0.11, 0.01, Color("f0ece0"), 0, 0, 14).at().bar(v.call(0, 1.7, 0.155), v.call(0.05, 1.76, 0.155), 0.008, DARK).bar(v.call(0, 1.7, 0.155), v.call(-0.02, 1.62, 0.155), 0.008, DARK)
			m.box(v.call(0, 1.88, 0.142), v.call(0.08, 0.09, 0.006), DARK).ball(v.call(0, 1.88, 0.2), v.call(0.035, 0.035, 0.05), Color("4a8ad8")).ball(v.call(0, 1.88, 0.255), v.call(0.012, 0.012, 0.025), Color("e8a030"))
			for x: float in [-0.08, 0.08]: m.bar(v.call(x, 1.56, 0.08), v.call(x, 1.16 + x, 0.08), 0.006, GOLD).ball(v.call(x, 1.12 + x, 0.08), v.call(0.03, 0.06, 0.03), WOOD.darkened(0.2))
		"lr_booth":
			m.size = v.call(1.3, 1.1, 1.0)
			m.box(v.call(0, 0.2, -0.24), v.call(1.3, 0.4, 0.5), DARK).soft(v.call(0, 0.45, -0.22), v.call(1.28, 0.16, 0.54), 0.06, Color("c8343a")).soft(v.call(0, 0.8, -0.44), v.call(1.28, 0.62, 0.14), 0.05, Color("c8343a"))
			for i in 5: m.box(v.call(-0.5 + i * 0.25, 0.8, -0.367), v.call(0.02, 0.54, 0.01), Color("8a2028"))
			m.cyl(v.call(0, 0, 0.26), 0.05, 0.05, 0.68, STEEL).box(v.call(0, 0.71, 0.26), v.call(1.1, 0.05, 0.46), Color("e8e4d8")).box(v.call(0, 0.71, 0.26), v.call(1.12, 0.03, 0.48), STEEL).cyl(v.call(0.35, 0.735, 0.2), 0.04, 0.035, 0.15, Color("c8342a")).say(v.call(-0.2, 0.74, 0.28), v.call(-90, 0, 0), "6", 0.2, Color("8a8478"))
		"lr_normal":
			m.size = v.call(0.44, 1.6, 0.44)
			m.cyl(v.call(0, 0, 0), 0.18, 0.16, 0.05, Color("b8b0cc")).cyl(v.call(0, 0.05, 0), 0.03, 0.03, 1.1, Color("b8b0cc")).cyl(v.call(0, 1.1, 0), 0.24, 0.16, 0.34, Color("a8f0d0"), 0, 1.0)
			for i in 3: m.bar(v.call(0, 0.5, 0), v.call(cos(i * TAU / 3) * 0.2, 0.0, sin(i * TAU / 3) * 0.2), 0.02, Color("8a7ab0"))
			m.box(v.call(0.06, 0.8, 0.05), v.call(0.2, 0.12, 0.01), Color("f0ece0")).say(v.call(0.06, 0.79, 0.058), Vector3.ZERO, "LAMP", 0.06, DARK)
			m.ball(v.call(0, 1.22, 0.2), v.call(0.05, 0.05, 0.02), Color.WHITE).ball(v.call(0.01, 1.22, 0.215), v.call(0.02, 0.025, 0.02), DARK) # it's looking
			m.light(v.call(0, 1.1, 0), Color("8affc8"), 0.8, 3.0)
		"lr_barrier":
			m.size = v.call(1.3, 1.0, 0.4)
			for x: float in [-0.5, 0.5]: m.bar(v.call(x, 0.95, 0), v.call(x, 0, 0.18), 0.03, WOOD).bar(v.call(x, 0.95, 0), v.call(x, 0, -0.18), 0.03, WOOD)
			m.box(v.call(0, 0.78, 0.06), v.call(1.3, 0.22, 0.04), Color("f0ece0"))
			for i in 5: m.at(v.call(-0.52 + i * 0.26, 0.78, 0.083), v.call(0, 0, 0)).quad(v.call(-0.1, -0.11, 0), v.call(0.02, -0.11, 0), v.call(0.12, 0.11, 0), v.call(0, 0.11, 0), Color("e8682a")).at()
			m.box(v.call(0, 0.42, 0.1), v.call(1.1, 0.14, 0.03), Color("f0ece0")).say(v.call(0, 0.42, 0.12), Vector3.ZERO, "DO NOT CROSS", 0.1, DARK)
			m.ball(v.call(0.5, 1.0, 0.04), v.call(0.06, 0.07, 0.06), Color("ffb030"), 0, 1.6).light(v.call(0.5, 1.1, 0.2), Color("ffb030"), 0.7, 2.0)
		"lr_drawers":
			m.size = v.call(1.0, 1.25, 0.5)
			m.box(v.call(0, 0.62, 0), v.call(1.0, 1.24, 0.46), WOOD, 1).box(v.call(0, 1.25, 0), v.call(1.06, 0.04, 0.5), WOOD.lightened(0.1), 1)
			for i in 20: m.box(v.call(-0.36 + (i % 4) * 0.24, 0.2 + (i / 4) * 0.22, 0.235), v.call(0.21, 0.18, 0.02), WOOD.lightened(0.14), 1).box(v.call(-0.36 + (i % 4) * 0.24, 0.22 + (i / 4) * 0.22, 0.25), v.call(0.1, 0.05, 0.01), Color("f0e8d0")).ball(v.call(-0.36 + (i % 4) * 0.24, 0.155 + (i / 4) * 0.22, 0.255), v.call(0.018, 0.018, 0.018), GOLD)
			m.box(v.call(0.12, 0.64, 0.36), v.call(0.21, 0.18, 0.24), WOOD.lightened(0.14), 1).box(v.call(0.12, 0.7, 0.36), v.call(0.16, 0.14, 0.18), Color("f0e8d0"))
		"lr_lookout":
			m.size = v.call(0.56, 1.5, 0.56)
			for i in 3: m.bar(v.call(0, 1.15, 0), v.call(cos(i * TAU / 3) * 0.28, 0, sin(i * TAU / 3) * 0.28), 0.025, DARK)
			for x: float in [-0.07, 0.07]: m.bar(v.call(x, 1.25, -0.14), v.call(x, 1.29, 0.2), 0.05, Color("3a4a3a"), 0, 0, 8, 0.075).ball(v.call(x, 1.29, 0.2), v.call(0.06, 0.06, 0.015), Color("9ac8e8"), 0, 0.5)
			m.box(v.call(0, 1.26, 0.02), v.call(0.1, 0.04, 0.12), DARK).box(v.call(0.2, 0.72, 0.1), v.call(0.18, 0.24, 0.02), Color("f0e8a0"))
		"lr_lights":
			m.size = v.call(1.6, 0, 0.1)
			for i in 10:
				var a := i / 10.0
				var b := (i + 1) / 10.0
				var sag := func(k: float) -> float: return 2.1 - absf(sin(k * PI * 2.0)) * 0.24
				m.bar(v.call(-0.8 + a * 1.6, sag.call(a), 0.04), v.call(-0.8 + b * 1.6, sag.call(b), 0.04), 0.01, Color("2a4a2a"))
				m.ball(v.call(-0.8 + b * 1.6, sag.call(b) - 0.05, 0.05), v.call(0.03, 0.045, 0.03), [Color("ff5a4a"), Color("ffd040"), Color("5ad85a"), Color("5a9aff"), Color("ff7ac8")][i % 5], 0, 1.8)
			m.light(v.call(0, 1.8, 0.5), Color("ffc890"), 1.2, 3.2)
		"lr_strip":
			m.size = v.call(1.6, 0, 0.1)
			m.box(v.call(0, 2.2, 0.02), v.call(1.6, 0.05, 0.03), Color("c86aff"), 0, 2.2).box(v.call(-0.78, 1.5, 0.02), v.call(0.05, 1.4, 0.03), Color("6a8aff"), 0, 2.2).box(v.call(0.78, 1.5, 0.02), v.call(0.05, 1.4, 0.03), Color("ff6ab8"), 0, 2.2)
			m.light(v.call(-0.4, 1.7, 0.5), Color("8a6aff"), 1.5, 3.6).light(v.call(0.5, 1.7, 0.5), Color("ff6ab8"), 1.0, 3.0)
		"lr_trees":
			m.size = v.call(1.0, 0, 0.1)
			for i in 16:
				var x := -0.42 + (i % 6) * 0.17 + (i / 6) * 0.05
				var y := 1.95 - (i / 6) * 0.3
				var c: Color = [Color("3a8a4a"), Color("e8c040"), Color("4a7ac8"), Color("c84a5a")][i % 4]
				m.box(v.call(x, y + 0.15, 0.03), v.call(0.006, 0.08, 0.006), Color("e8e4d8"))
				for j in 3: m.box(v.call(x, y + 0.08 - j * 0.055, 0.03 + (i % 3) * 0.008), v.call(0.05 + j * 0.035, 0.05, 0.01), c)
				m.box(v.call(x, y - 0.08, 0.03), v.call(0.03, 0.05, 0.01), c)
		"lr_sign":
			m.size = v.call(0.9, 0, 0.1)
			m.at(v.call(0, 1.65, 0.03), v.call(0, 0, 45)).soft(Vector3.ZERO, v.call(0.64, 0.64, 0.03), 0.05, DARK).soft(v.call(0, 0, 0.006), v.call(0.6, 0.6, 0.03), 0.05, Color("f0b820")).at().say(v.call(0, 1.65, 0.06), v.call(0, 0, 0), "NO\nOUTLET", 0.15, DARK)
			for q: Array in [[0.2, 1.8], [-0.24, 1.58]]: m.ball(v.call(q[0], q[1], 0.055), v.call(0.025, 0.025, 0.01), DARK)
		"lr_fishy":
			m.size = v.call(0.9, 0, 0.12)
			m.soft(v.call(0, 1.6, 0.03), v.call(0.86, 0.42, 0.05), 0.1, WOOD, 1).ball(v.call(-0.02, 1.62, 0.1), v.call(0.27, 0.1, 0.06), Color("6a8a5a")).ball(v.call(-0.02, 1.58, 0.11), v.call(0.24, 0.06, 0.055), Color("d8d0a8"))
			m.at(v.call(0.3, 1.62, 0.09), v.call(0, 0, 0)).box(v.call(0, 0.06, 0), v.call(0.1, 0.12, 0.02), Color("5a7a4a")).box(v.call(0, -0.05, 0), v.call(0.1, 0.1, 0.02), Color("5a7a4a")).at()
			m.ball(v.call(-0.2, 1.65, 0.15), v.call(0.03, 0.03, 0.015), Color.WHITE).ball(v.call(-0.205, 1.65, 0.162), v.call(0.013, 0.013, 0.01), DARK).ball(v.call(-0.29, 1.6, 0.11), v.call(0.03, 0.025, 0.02), Color("a83a3a")).box(v.call(0.05, 1.74, 0.09), v.call(0.16, 0.08, 0.02), Color("5a7a4a")).box(v.call(0, 1.43, 0.06), v.call(0.26, 0.05, 0.01), GOLD)
		_: return false
	return true


static func _crate(m: Kit.Mesher, at: Vector3, n: int, turn := 0.0) -> void:
	var c: Color = [Color("c8543a"), Color("4a7ab8"), Color("d8a838")][n % 3]
	m.at(at, Vector3(0, turn, 0)).box(Vector3(0, 0.2, 0), Vector3(0.5, 0.4, 0.4), c).box(Vector3(0, 0.2, 0), Vector3(0.505, 0.1, 0.405), Color("f0e8d4")).say(Vector3(0, 0.2, 0.206), Vector3.ZERO, ["CHIPS", "PUFFS", "CRUNCH"][n % 3], 0.09, c.darkened(0.4)).box(Vector3(0, 0.402, 0), Vector3(0.08, 0.005, 0.4), Color("d8c8a0")).at()


## Everything round the chair. The chair's own shape is left alone: other things use it.
static func _throne_prop(m: Kit.Mesher, n: int) -> void:
	m.size = Vector3.ZERO
	var c := GOLD if n >= 5 else WOOD
	for x: float in [-0.4, 0.4]:
		m.soft(Vector3(x, 0.8, 0.04), Vector3(0.17, 0.09, 0.5), 0.04, Color("8a2a34"), 16).ball(Vector3(x, 0.8, 0.31), Vector3(0.085, 0.085, 0.085), c).box(Vector3(x, 0.6, -0.1), Vector3(0.08, 0.34, 0.1), c, 1 if n < 5 else 0)
	if n >= 2:
		for i in 6: m.box(Vector3(0, 0.05, -0.62 + i * 0.25), Vector3(1.4, 0.05, 0.2), c.darkened(0.1 * (i % 2)), 1)
		for x: float in [-0.6, 0, 0.6]: m.box(Vector3(x, 0.02, 0), Vector3(0.1, 0.05, 1.4), WOOD.darkened(0.3), 1)
		m.box(Vector3(0, 0.08, 0.2), Vector3(0.6, 0.012, 1.0), Color("a82a3a"), 15)
	if n >= 3:
		for i in 11:
			var a := deg_to_rad(-65.0 + i * 13.0)
			m.at(Vector3(sin(a) * 0.3, 1.0 + cos(a) * 0.3, -0.42), Vector3(0, 0, -rad_to_deg(a))).box(Vector3(0, 0.36, 0), Vector3(0.055, 0.92, 0.018), Color("e8c040") if n >= 5 else Color("d8b070"), 0, 0.15 if n >= 5 else 0.0)
			for j in 6: m.box(Vector3(0.012, 0.04 + j * 0.13, 0.01), Vector3(0.03, 0.008, 0.004), DARK)
		m.at()
	if n >= 4:
		for x: float in [-0.74, 0.74]: m.bar(Vector3(x, 0, -0.6), Vector3(x, 2.25, -0.6), 0.03, c).ball(Vector3(x, 2.3, -0.6), Vector3(0.06, 0.06, 0.06), GOLD)
		m.bar(Vector3(-0.74, 2.2, -0.6), Vector3(0.74, 2.2, -0.6), 0.025, c)
		for x: float in [-0.74, 0.74]: m.bar(Vector3(x, 2.2, -0.6), Vector3(x, 2.05, 0.35), 0.022, c)
		for i in 9: # the ducks go over the top, and hang down a bit behind
			var at := -0.66 + i * 0.165
			var blue := Color("9ad0e0") if i % 2 else Color("8ac4d6")
			m.at(Vector3(at, 2.14, -0.12), Vector3(9, 0, 0)).box(Vector3.ZERO, Vector3(0.17, 0.015, 0.98), blue).at()
			m.box(Vector3(at, 2.0 - 0.03 * (i % 2), -0.62), Vector3(0.17, 0.4, 0.015), blue)
		for q: Array in [[-0.5, 1.98], [0.05, 2.02], [0.5, 1.94]]:
			for z: float in [-0.632, 0.0]: # and one of each on the top, looking up
				if z < 0.0: m.at(Vector3(q[0], q[1], z), Vector3(0, 180, 0))
				else: m.at(Vector3(q[0], 2.17, -0.12), Vector3(-81, 180, 0))
				m.ball(Vector3.ZERO, Vector3(0.07, 0.05, 0.02), Color("f0d040")).ball(Vector3(0.055, 0.055, 0.002), Vector3(0.036, 0.036, 0.02), Color("f0d040")).ball(Vector3(0.095, 0.055, 0.005), Vector3(0.02, 0.011, 0.015), Color("e8782a"))
		m.at()
	if n >= 5:
		m.ball(Vector3(0, 1.62, -0.38), Vector3(0.09, 0.09, 0.04), Color("d8383a"), 0, 0.8)
		m.light(Vector3(0, 1.7, 0.3), Color("ffd070"), 0.9, 2.6)


static func _fort_prop(m: Kit.Mesher, n: int) -> void:
	m.size = Vector3(1.75, 1.6 if n > 2 else 0.8, 1.5)
	# three walls and a way in, a row at a time
	for y in mini(n, 3):
		var k := 0
		for q: Array in [[-0.6, -0.52, 0], [-0.08, -0.52, 0], [0.44, -0.52, 0], [-0.64, -0.02, 90], [0.64, -0.02, 90], [-0.6, 0.5, 0], [0.6, 0.5, 0]]:
			if y == 2 and k == 1: # a window
				k += 1
				continue
			_crate(m, Vector3(q[0] + (0.03 if y % 2 else 0.0), y * 0.4, q[1]), k + y * 2, q[2] + (k % 3 - 1) * 3.0)
			k += 1
	if n >= 3: # the gate
		m.at(Vector3(0, 0.55, 0.6), Vector3(-14, 0, 0)).box(Vector3.ZERO, Vector3(0.66, 1.05, 0.03), Color("b48d5c")).say(Vector3(0, 0.12, 0.02), Vector3.ZERO, "NO\nADULTS", 0.13, DARK, "hand").at()
	if n >= 4:
		for x: float in [-0.62, 0.62]:
			_crate(m, Vector3(x, 1.2, 0.48), 1 if x > 0 else 2)
			for i in 3: m.cyl(Vector3(x - 0.16 + i * 0.16, 1.6, 0.48), 0.05, 0.05, 0.16, Color("5ab84a") if i != 1 else Color("c83a4a"))
	if n >= 5:
		m.at(Vector3(0, 1.36, -0.1), Vector3(5, 0, 0)).box(Vector3.ZERO, Vector3(1.6, 0.05, 1.05), Color("4a5a8a"), 16).at()
		m.bar(Vector3(0, 1.35, -0.45), Vector3(0, 2.3, -0.45), 0.02, WOOD).box(Vector3(0.24, 2.1, -0.45), Vector3(0.46, 0.32, 0.015), Color("e8c040")).ball(Vector3(0.24, 2.1, -0.44), Vector3(0.12, 0.08, 0.012), Color("d87a2a"))
		for i in 6: m.ball(Vector3(-0.7 + i * 0.28, 1.36, 0.42), Vector3(0.03, 0.04, 0.03), [Color("ff5a4a"), Color("ffd040"), Color("5ad85a")][i % 3], 0, 1.8)
		m.light(Vector3(0, 0.8, 0.9), Color("ffc070"), 1.1, 2.6)

class_name Mint
extends RefCounted
## Mint in box: thirty six cards, eight figures, some very bad fakes, and one toy he must never open.
## Kept in Extras.box("mint"): "cards" {number: how many}, "packs" opened, "figs" found, "beat" who he's beaten,
## "swaps" done with whom, "fakes" he's stuck with, "vex" the legendary one, "tries" how often he's nearly opened it,
## "five" the hand he's picked, "cups" tournaments won, "gilt" cards with a gold edge.

const NAMES := {"The Box": "ffb0b0"}
const HATS := [["mt_cardhelm", "The Captain's Helmet", "Made of the box a second box came in. Not THE box. Obviously not the box.", "won"]]
const MEDALS := {"mt_set": ["All Thirty Six", "In order. In sleeves. In a drawer.", "Find every Monster of the Midwest."], "mt_shut": ["Never Opened", "I have wanted things before. I've never NOT had them this hard.", "Leave something shut. Repeatedly."], "mt_wins": ["Who'd Win", "Me. I would.", "Beat everybody in town at cards."], "mt_cup": ["Kitchen Table Champion", "It's a mug. It's got a handle. It counts.", "Win the Kitchen Table Open."], "mt_gold": ["Gilt Trip", "I've got a dozen gold ones. I've got gold on my face.", "Put a gold edge on twelve cards."]}
const RARE := ["Common", "Odd", "Rare", "Foil"]
const TINT := ["8a9a7a", "c8963a", "8a5ab8", "4ab8c8"]
const STATS := ["Dread", "Appetite", "Paperwork"]
## [name, how rare, dread, appetite, paperwork, [body, colour, eyes, legs, on its head], what it says underneath]
const CARDS := [
	["Soybean Man", 0, 4, 2, 5, ["tall", "a8b848", 2, 2, "leaf"], "He's outstanding in his field. He's been asked to come in."],
	["The Duffel Beast", 0, 5, 4, 2, ["wide", "4a6a8a", 2, 0, "strap"], "Seen at eleven bus stations. Never boards."],
	["Gravy Hound", 0, 3, 8, 1, ["dog", "8a5a34", 2, 4, "ears"], "It isn't lost. It's working."],
	["Thing In The Culvert", 0, 6, 4, 2, ["blob", "5a7a5a", 3, 0, ""], "The county says it's a branch. It's asked the county to stop."],
	["Lawn Ghoul", 0, 4, 2, 7, ["tall", "7aa86a", 2, 2, "horns"], "It only haunts grass over six inches."],
	["Two Dads", 0, 3, 5, 6, ["wide", "a87a58", 4, 4, "cap"], "They're looking under the hood. There's no car."],
	["The Hum", 0, 7, 1, 3, ["ball", "c8a8d8", 0, 0, "rays"], "Is it a monster? It's in the deck."],
	["Corn Bishop", 0, 5, 3, 7, ["tall", "e8c848", 2, 0, "mitre"], "Blesses the crop. Will not say which one."],
	["Mothmaam", 0, 6, 3, 4, ["bird", "8a7a8a", 2, 2, "feelers"], "She's just come about the lamp."],
	["Deck Possum", 0, 2, 7, 1, ["dog", "b8b0a8", 2, 4, "ears"], "It's playing dead. It's been a long week."],
	["Unpaid Intern", 0, 1, 6, 8, ["tall", "d8b898", 2, 2, "cap"], "Nobody knows who hired it. It's very good."],
	["Basement Eel", 0, 5, 5, 1, ["wide", "3a5a6a", 1, 0, ""], "If your basement has one, you'd know. Check."],
	["The Neighbor's Boat", 0, 2, 1, 7, ["wide", "e8e4d8", 0, 2, "sail"], "Eighteen years in the driveway. It's waiting for something."],
	["Half A Deer", 0, 7, 2, 2, ["dog", "a8784a", 2, 2, "horns"], "The front half. Nobody's asked it."],
	["Casserole Wraith", 0, 4, 8, 2, ["blob", "d8a048", 2, 0, "steam"], "It appears when somebody's sick. It wants the dish back."],
	["Parking Lot Gull", 0, 4, 9, 1, ["bird", "e8e8ec", 2, 2, ""], "Nine hundred miles from any sea. It doesn't care for the sea."],
	["The Coupon Witch", 0, 5, 3, 8, ["tall", "6a4a7a", 2, 2, "witch"], "Her curses expire. Read the back."],
	["Large Regular Dog", 0, 3, 6, 2, ["dog", "d8b078", 2, 4, "ears"], "There's nothing wrong with this one. Good dog."],
	["Water Tower Baby", 1, 8, 7, 1, ["ball", "e8b8a8", 2, 0, "curl"], "Forty feet tall. Six weeks old. Needs changing."],
	["Sheriff Of Nothing", 1, 6, 3, 9, ["tall", "a88a58", 2, 2, "cowboy"], "He's got a badge. It says \"BADGE\"."],
	["The Tuesday", 1, 7, 5, 6, ["ball", "7a8aa8", 7, 0, "rays"], "It comes every week. You can't stop it."],
	["Bog Aunt", 1, 6, 9, 4, ["blob", "4a6a4a", 2, 2, "curl"], "She says you've gotten tall. From UNDER the bog."],
	["Goat, Upright", 1, 8, 6, 3, ["tall", "e0d8c8", 2, 2, "horns"], "It learned to stand. It won't say why."],
	["Mall Minotaur", 1, 7, 8, 3, ["wide", "8a4a3a", 2, 2, "horns"], "He isn't lost. The mall is."],
	["The Long Clerk", 1, 5, 2, 9, ["tall", "b8b0a0", 2, 2, "visor"], "Window Four. There are three windows."],
	["Snow Uncle", 1, 5, 7, 5, ["ball", "e8f0f8", 2, 0, "tophat"], "Shows up in December. Gone by the dishes."],
	["Lake Error", 1, 8, 4, 6, ["wide", "4a5ab8", 5, 0, ""], "It's not in the lake. It IS the lake."],
	["Combine Harvey", 1, 8, 8, 2, ["wide", "c84a3a", 2, 4, "cap"], "Harvey went in. Harvey came out. He's bigger."],
	["The Mothfather", 2, 9, 5, 7, ["bird", "5a4a5a", 2, 2, "tophat"], "He'll ask you for a favor. It'll be a lamp."],
	["Queen Of Ohio", 2, 7, 6, 9, ["tall", "c84a7a", 2, 2, "crown"], "She rules by mail."],
	["Eleven Raccoons, One Coat", 2, 6, 9, 8, ["tall", "7a7a84", 6, 2, "fedora"], "He had references."],
	["The Unanswered Door", 2, 9, 1, 8, ["tall", "7a4a34", 1, 0, ""], "Don't. They'll go away. They've never gone away."],
	["Moon, Close Up", 2, 9, 3, 6, ["ball", "e8e4c8", 2, 0, "crater"], "It's fine. It just wanted a better look."],
	["Grandma Lightning", 2, 9, 8, 5, ["ball", "f0d860", 2, 2, "curl"], "Struck eleven times. Still drives."],
	["The First Fedora", 3, 9, 7, 9, ["blob", "26262c", 2, 0, "fedora"], "It wasn't made. It was found. On a rock. In the rain."],
	["Your Mother, 50 Feet Tall", 3, 9, 9, 9, ["tall", "c87a8a", 2, 2, "curl"], "She isn't angry. She's just very, very large."],
]
## Packs, lying about where somebody would have dropped one: outside where they're sold, under a bench, by the swings. [place, x, z]
## They're remembered by number, so one can be moved, but not taken out.
const PACKS := [["basement", 3.4, 6.7], ["pudding", 64.0, 121.0], ["pudding", 31.4, 62.2], ["pudding", 158.6, 35.0], ["pudding", 206.0, 91.0], ["pudding", 234.0, -42.0], ["pudding", 105.0, 36.6], ["pudding", -104.0, 177.0], ["pudding", 344.0, 149.0], ["pudding", 20.0, 250.0],
	["farm", 11.0, 14.0], ["farm", 43.5, 15.5], ["farm", 34.0, 39.6], ["east", 5.4, 29.8], ["east", 37.6, 18.8], ["east", 72.6, 46.4], ["mall", 42.6, 33.0], ["mall", 40.0, 11.6], ["mall", 60.0, 16.6], ["hill", 12.6, 5.0], ["lake", 26.0, 20.0], ["lake", 50.0, 28.6], ["fair", 39.0, 25.0], ["fair", 57.0, 40.0]]
## Loose figures: [id, name, place, x, z, colours, what he thinks]
const FIGS := [
	["timmy", "Sidekick Timmy", "pudding", -30.0, 112.0, ["e8c848", "3a6aa8"], "Sidekick Timmy. He's missing an arm. In the show he's missing the OTHER arm."],
	["accountant", "The Accountant", "pudding", 133.0, 63.0, ["6a6a74", "3a3a44"], "The Accountant! He was in one episode. He did Vex's taxes. It was the best episode."],
	["gloop", "General Gloop", "farm", 24.0, 31.0, ["6ab84a", "3a6a2a"], "General Gloop. A cow's been at him. He looks better."],
	["quasar", "Lady Quasar", "east", 25.0, 28.0, ["c84ab8", "e8c8e8"], "Lady Quasar. My first love. She had six points of articulation."],
	["horse", "Vex's Horse, Horse", "fair", 23.0, 44.0, ["a87848", "6a4428"], "It's called Horse. It's a horse. The writers were tired."],
	["landlord", "The Moon Landlord", "mall", 25.0, 18.0, ["c8c4b8", "8a4a3a"], "The Moon Landlord. Pull the string, and he raises the rent."],
	["mother", "Captain Vex's Mother", "lake", 48.0, 30.0, ["d87a8a", "e8e0d0"], "They made a figure of his mother. She comes with a tiny sandwich."],
	["lamp", "A Lamp (Rare)", "hill", 22.6, 20.6, ["f0e0a0", "8a6a4a"], "It's just the lamp from his office. They made four. FOUR."],
]
## Who plays, in the order they're hard: [who, what they always go for (or -1), how strong, hello, when he wins, when he doesn't]
const TABLE := [
	["Wanda", 1, 0, "I found these in the booth, hon. I just like the hungry ones.", "Well, look at you. Take one, sugar. They're sticky anyway.", "Aw, hon. Did you want to cry in the walk-in? Everybody does."],
	["Dot", -1, 0, "Slow day. It's always a slow day. Deal.", "I sell these, you know. I could've just had more.", "Don't lean on the counter when you're sad."],
	["Kiran", 0, 1, "Okay, but we play it ironically.", "Dude. DUDE. I was being ironic, and it still hurt.", "I'm not even good. That's the bad part. For you."],
	["Gus", 1, 1, "I only play the ones with legs.", "Cow could've told you that. Cow DID tell you that.", "Shouldn't have led with the boat, son."],
	["Sheriff Buckley", 0, 1, "Is this gambling? I'd have to look it up. I'm not going to look it up.", "I'm letting you off with a win.", "That's one for the law."],
	["Ms. Quill", 2, 2, "I have been sorting these since you were eleven, Mr. Plunkett.", "Hm. I'll make a note. In pencil.", "Paperwork, Mr. Plunkett. It always comes down to paperwork."],
	["Mrs. Hendershot", 0, 2, "I've been watching you play. All week. With binoculars.", "3:14 PM. I lost. I'm leaving that out.", "3:14 PM. He picked the boat. AGAIN."],
	["Regular Steve", -1, 3, "I ENJOY THE GAME OF RECTANGLES.", "YOUR RECTANGLES WERE BETTER RECTANGLES.", "MY RECTANGLE HAD THE BIGGER NUMBER. IS THAT GOOD."],
	["Mom", -1, 3, "Oh, are we playing? I'll get my deck, hon.", "Well done, sweetie. I wasn't even letting you.", "Sorry, hon. Do you want the crusts cut off your sandwich?"],
]
## What people will swap: [who, card number, hello, once it's done]
const SWAPS := [
	["Wanda", 21, "Some trucker left it as a tip.", "That's better than most tips I get."],
	["Dot", 24, "It came in with the milk.", "No refunds. I've got a sign."],
	["Kiran", 30, "I got it online. The guy had, like, two stars.", "He had two stars out of two, though."],
	["Kiran", 33, "Okay, this one I found in a drawer. Of cables.", "It's still a bit... cabley."],
	["Gus", 28, "It was in the combine.", "Harvey says hello."],
	["Sheriff Buckley", 20, "It's evidence. It's old evidence. Nobody's come.", "If anybody asks, it was swamp gas."],
	["Ms. Quill", 25, "Somebody was using it as a bookmark. In a cookbook.", "That will be due back never, Mr. Plunkett."],
	["Mrs. Hendershot", 32, "It was on my step. I didn't answer.", "Good. Now it's on YOUR step."],
	["Regular Steve", 31, "I MADE IT. I MEAN I FOUND IT. WHICH IS BETTER.", "IT IS A NORMAL SWAP BETWEEN TWO MEN."],
	["Wanda", 34, "This was my mother's. She drove a school bus. In STORMS.", "You look after her, hon."],
]
## What the five he picks may add up to: a common one is 1, an odd one 2, a rare one 3, a foil one 4.
const MOST := 8
## House rules, one to a round: id: [name, what it means]
const TWISTS := {
	"small": ["Small Is Big", "The LOWER number wins."],
	"swap": ["Pass To The Left", "You play their five. They play yours."],
	"one": ["Hungry Only", "It's always Appetite. Nobody calls anything."],
	"under": ["Underdogs", "Every common card gets 3 more."],
	"open": ["Nothing Up My Sleeve", "Their cards are face up. So is their face."]}
const VEX := {
	"look": ["Captain Vex. First run. 1989. He's got a cape. I can see a CORNER of the cape.", "There's a sticker. \"PRESS HERE TO HEAR VEX.\" Through the plastic. Nobody's ever pressed it. Nobody EVER will.", "His little hand's up against the window. He isn't waving. It's the packaging.", "The back says there's a secret compartment. It doesn't say what's IN it. It just says there's one."],
	"shake": ["Something rattled. Something in there's loose. Is it him? Is it an accessory? Is it his foot?", "I'm not shaking it. I'm holding it, and I'M shaking.", "It rattled twice. There are supposed to be THREE accessories.", "It's stopped rattling. That's worse."],
	"light": ["I can see a shape. It's him, or it's the instructions.", "If I hold it up to the bulb, there's a shadow that isn't on the list.", "He's facing the wrong way. He was facing the RIGHT way.", "I can read some of the leaflet. Backwards. It says \"MAY\". May WHAT?"],
	"smell": ["1989. It smells like 1989. Carpet, and hope.", "I've got my nose on the seal. I'm not opening it. This is just what LOVE looks like.", "It's changed. It's getting fainter. He's running out."],
}
const NEARLY := [
	[["Norb", "I'm just resting my thumb on the flap."], ["Norb", "It's a thumb. It lives on my hand. It's allowed to rest."], ["Norb", "...NO."]],
	[["Norb", "What if I opened it perfectly? And closed it perfectly?"], ["Norb", "There's a man in Dayton who tried that. He sells insurance now."]],
	[["Norb", "The tape's lifting. By itself. If it opened by itself, that's not me."], ["Norb", "..."], ["Norb", "I've pressed it back down. My thumbs aren't allowed in that room anymore."]],
	[["Norb", "I could cut the bottom. Nobody ever looks at the bottom."], ["Mom", "Everything all right down there, hon?"], ["Norb", "NOTHING'S HAPPENING, MOTHER."]],
	[["Norb", "I had the dream again. I opened it. There was a smaller box."], ["Norb", "And in the smaller box there was a tiny me. And he was holding a box."]],
	[["Norb", "Think about it logically. He's a toy. Toys want to be played with. Everybody's seen that movie."], ["Norb", "He's not a toy. He's an investment. He doesn't want anything."]],
	[["Mom", "Is that the one from the closet? I can get you the good scissors."], ["Norb", "PUT THEM DOWN. Put them down, and walk backward."], ["Mom", "They're only for coupons, sweetie."]],
	[["Norb", "I know what this is. It isn't about what's in the box."], ["Norb", "It's that she got me the right one. She stood in a line. She got the RIGHT one. And as long as it's shut, it's still my birthday."], ["Norb", "..."], ["Norb", "I'm getting it a second box."]],
]


static func box() -> Dictionary:
	return Extras.box("mint")


static func sub(k: String) -> Dictionary:
	if not box().has(k): box()[k] = {}
	return box()[k]


static func ready() -> bool:
	return G.did("files") and G.hero == "Norb" and G.special == "" and Pace.open("mint")


static func have(n: int) -> int:
	return int(sub("cards").get(str(n), 0))


static func found() -> int:
	return range(1, CARDS.size() + 1).filter(func(n: int) -> bool: return have(n) > 0).size()


static func spare() -> int: # doubles
	var n := 0
	for k in range(1, CARDS.size() + 1): n += maxi(0, have(k) - 1)
	return n


## The five he's picked, if he's still got them.
static func five() -> Array:
	return (box().get("five", []) as Array).map(func(n: Variant) -> int: return int(n)).filter(func(n: int) -> bool: return have(n) > 0)


static func cost(l: Array) -> int:
	var n := 0
	for c: int in l: n += CARDS[c - 1][1] + 1
	return n


static func gild(n: int) -> bool: # three doubles, to GenuineGerry, in a sock
	if have(n) == 0 or sub("gilt").has(str(n)) or spare() < 3: return false
	for i in 3:
		var give := 0
		for k in range(1, CARDS.size() + 1): if have(k) > 1 and (give == 0 or have(k) > have(give)): give = k
		sub("cards")[str(give)] = have(give) - 1
	sub("gilt")[str(n)] = true
	return true


static func figs() -> int:
	return sub("figs").size()


static func beaten() -> int:
	return TABLE.filter(func(q: Array) -> bool: return sub("beat").has(q[0])).size()


static func gain(n: int) -> void:
	sub("cards")[str(n)] = have(n) + 1


## The ones still to come, commonest first.
static func missing(rarest := 3) -> Array:
	var l: Array = range(1, CARDS.size() + 1).filter(func(n: int) -> bool: return have(n) == 0 and CARDS[n - 1][1] <= rarest)
	l.sort_custom(func(a: int, b: int) -> bool: return CARDS[a - 1][1] < CARDS[b - 1][1])
	return l


## What's in a pack. Everybody's packs are different, and between them they hold every common one, every odd one, and one of the rare.
static func inside(k: int) -> Array:
	if not box().has("seed"): box()["seed"] = randi() % 100000
	var rng := RandomNumberGenerator.new()
	rng.seed = int(box().seed)
	var deal: Array = []
	for n in range(1, CARDS.size() + 1):
		var r: int = CARDS[n - 1][1]
		for i in [2, 2, int(n == 29), 0][r]: deal.append(n) # the other rare ones are in people's drawers
	while deal.size() < PACKS.size() * 3: deal.append(1 + rng.randi() % 18)
	for i in range(deal.size() - 1, 0, -1):
		var j := rng.randi() % (i + 1)
		var was: int = deal[i]
		deal[i] = deal[j]
		deal[j] = was
	return deal.slice(k * 3, k * 3 + 3)


static func medal(id: String) -> bool:
	match id:
		"mt_set": return found() == CARDS.size()
		"mt_shut": return int(box().get("tries", 0)) >= NEARLY.size()
		"mt_wins": return beaten() == TABLE.size()
		"mt_cup": return int(box().get("cups", 0)) > 0
		"mt_gold": return sub("gilt").size() >= 12
	return false


# ================================================================ where it all is

static func people(p: Place) -> void:
	if not ready(): return
	for k in PACKS.size():
		var id := "mt_pack%d" % k
		if PACKS[k][0] == p.key and not sub("packs").has(str(k)) and not p.things.has(id):
			var at := p.nearest_free(Vector3(PACKS[k][1], 0, PACKS[k][2]))
			p.put("mt_pack", at.x, at.z, k * 47.0, {}, {"id": id, "name": "A pack of cards", "free": true, "reach": 1.1})
	for q: Array in FIGS:
		var id: String = "mt_fig_" + q[0]
		if q[2] == p.key and not sub("figs").has(q[0]) and sub("packs").size() > 0 and not p.things.has(id):
			var at := p.nearest_free(Vector3(q[3], 0, q[4]))
			p.put("mt_fig", at.x, at.z, 45, {"id": q[0]}, {"id": id, "name": "A small plastic person", "free": true, "reach": 1.1})
	if p.key == "basement" and sub("packs").size() > 0: _shelf(p)
	if p.key == "pudding" and int(box().get("vex", 0)) == 0 and found() >= 12 and figs() >= 3 and not p.things.has("mt_gift"):
		p.put("mt_gift", 13.9, 27.4, 15, {}, {"id": "mt_gift", "name": "Something behind Mom's closet door", "free": true, "reach": 1.5})


## His collection, on the crates in the corner by the computer. It fills up.
static func _shelf(p: Place) -> void:
	if p.things.has("mt_binder"): p.remove("mt_binder")
	var got: Array = FIGS.filter(func(q: Array) -> bool: return sub("figs").has(q[0])).map(func(q: Array) -> String: return q[0])
	var at := Lair.spot_of("mt_binder", [1.72, 1.4, 0.0])
	p.put("mt_shelf", at[0], at[1], at[2], {"figs": got, "vex": int(box().get("vex", 0)), "cup": int(box().get("cups", 0)) > 0}, {"id": "mt_binder", "name": "The Collection", "reach": 1.5})
	p._mark_paths()


static func verb(id: String) -> String:
	if id.begins_with("mt_pack"): return "Pick up the pack"
	if id.begins_with("mt_fig_"): return "Rescue the small plastic person"
	return {"mt_binder": "Look at The Collection", "mt_gift": "Reach behind the closet door"}.get(id, "")


static func wants(id: String) -> bool:
	return id == "mt_gift"


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "mt_cardhelm": return false
	m.soft(Vector3(0, y + 0.02, 0), Vector3(0.36, 0.3, 0.36), 0.04, Color("b48d5c")).box(Vector3(0, y - 0.02, 0.182), Vector3(0.24, 0.07, 0.01), Color("26262c"))
	m.box(Vector3(0, y + 0.2, -0.02), Vector3(0.03, 0.12, 0.3), Color("c83a4a")).box(Vector3(0, y + 0.09, 0.184), Vector3(0.1, 0.08, 0.01), Color("e8c848"))
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id.begins_with("mt_pack"): await _pack(s, int(id.substr(7)))
	elif id.begins_with("mt_fig_"):
		for q: Array in FIGS:
			if "mt_fig_" + q[0] == id:
				sub("figs")[q[0]] = true
				g.place.remove(id)
				g.near = ""
				Sound.play("item")
				g.ui.toast("%s (%d of %d)" % [q[1], figs(), FIGS.size()], "On the shelf in the basement", Color("ffb070"))
				g.bark(q[6])
		_all(s)
		G.save()
	elif id == "mt_gift": await _gift(s)
	elif id == "mt_binder": await _collection(s)
	else: return false
	return true


static func _pack(s: Story, k: int) -> void:
	var g := s.g
	var l := inside(k)
	var first := sub("packs").is_empty()
	var new_: Array = l.map(func(n: int) -> bool: return have(n) == 0)
	sub("packs")[str(k)] = true # they're his before he's looked at them, so stopping halfway loses nothing
	for n: int in l: gain(n)
	g.place.remove("mt_pack%d" % k)
	g.near = ""
	G.save()
	if first:
		await g.talk([["Norb", "Monsters of the Midwest. It's sealed. I haven't seen one of these since I was eight."], ["Norb", "I had all thirty six. I lent them to somebody. I can't remember who. I've been to three HYPNOTISTS."]])
	await g.play(Open.new({"cards": l, "new": new_}))
	g.ui.toast("Monsters of the Midwest: %d of %d" % [found(), CARDS.size()], "Packs left out there: %d" % (PACKS.size() - sub("packs").size()), Color("ffb070"))
	if first:
		await g.talk([["Norb", "There'll be more. People drop things. People have always been CARELESS with what matters."], ["Norb", "And half this town's got a few at the back of a drawer. I'll ask. Politely. With my elbows."]])
		if g.place.key == "basement": _shelf(g.place)
	else: g.bark(Fresh.of(["The gum's from 1989. I've left it in. It's a witness.", "A double. That isn't a waste. That's CURRENCY.", "I opened that with my teeth. Like a gentleman.", "I know this ink. They only made that blue for ONE summer.", "Nine commons, and a coupon. The coupon's from a DIFFERENT country.", "I sorted them by how they made me feel. Then by number.", "They've spelled \"gauntlet\" wrong. That's either a mistake, or it's retirement.", "I kept the wrapper flat. You never know. I've got forty of them, never knowing."]))
	_all(s)


## Whether that was the last of them.
static func _all(s: Story) -> void:
	if found() < CARDS.size() or figs() < FIGS.size() or box().get("all", false): return
	box()["all"] = true
	await s.g.talk([["Norb", "That's it. That's ALL of them. Every card. Every small plastic person."], ["Norb", "I thought I'd feel different. I feel exactly the same, but in order."]])
	await s._new_hat("mt_cardhelm")


# ================================================================ other people's cards

static func chat(s: Story, who: String) -> Array:
	if found() < 5 or TABLE.filter(func(q: Array) -> bool: return q[0] == who).is_empty(): return []
	return [["Talk about cards", func() -> void: await _cards(s, who)]]


static func offer(who: String) -> Array:
	for i in SWAPS.size():
		if SWAPS[i][0] == who and not sub("swaps").has(str(i)) and have(SWAPS[i][1]) == 0: return [i] + SWAPS[i]
	return []


static func _cards(s: Story, who: String) -> void:
	var g := s.g
	var q: Array = TABLE.filter(func(r: Array) -> bool: return r[0] == who)[0]
	var of := offer(who)
	var rows := ["Play Who'd Win", "Pick my five first"]
	if not of.is_empty(): rows.append("Swap for %s" % CARDS[of[2] - 1][0])
	rows.append("(Put the cards away)")
	g.lock()
	await g.say(who, q[3])
	var i := await g.ask(rows)
	g.hush()
	g.loose()
	if i == rows.size() - 1: return
	if i == 1: await g.play(Binder.new({"pick": true}))
	if i <= 1: await duel(s, q)
	else: await _swap(s, of)


static func _swap(s: Story, of: Array) -> void:
	var g := s.g
	var who: String = of[1]
	if spare() == 0:
		await g.talk([[who, "What have you got for it?"], ["Norb", "I've only got ONE of each. I can't break up a family."], ["Norb", "I need some doubles. There are packs all over town."]])
		return
	var tries := sub("offers")
	var n := int(tries.get(str(of[0]), 0))
	var real: bool = (n + int(box().get("seed", 0)) + of[0]) % 2 == 0 or n >= 3
	await g.talk([[who, of[3]], [who, "I'd take one of your doubles for it."], ["Norb", "Let me see it. Closely. I've been hurt before."]])
	var m := Loupe.new({"card": of[2], "real": real})
	await g.play(m)
	tries[str(of[0])] = n + 1
	if m.answer < 0: return
	if m.answer == 1: # he'll have it
		var give := 0
		for k in range(1, CARDS.size() + 1):
			if have(k) > 1 and (give == 0 or have(k) > have(give)): give = k
		sub("cards")[str(give)] = have(give) - 1
		if real:
			gain(of[2])
			sub("swaps")[str(of[0])] = true
			Sound.play("win")
			g.ui.toast("%s (%d of %d)" % [CARDS[of[2] - 1][0], found(), CARDS.size()], "He gave up a spare %s for it." % CARDS[give - 1][0], Color("ffb070"))
			await g.talk([[who, of[4]]])
		else:
			box()["fakes"] = int(box().get("fakes", 0)) + 1
			Sound.play("bad")
			await g.talk([["Norb", "Pleasure doing business."], ["Norb", "...Wait."], ["Norb", "%s It's a fake. I've been had, by somebody who doesn't know they've had me." % m.why()], [who, "Is it? Oh, no. I'll see if there's another one."]])
			if int(box().fakes) % 2 == 0: await _fakes(s)
	elif real:
		await g.talk([["Norb", "Nice try. That's a fake."], [who, "Is it? It's been in the family for years."], ["Norb", "...It's real. I can see that now. From over here."], [who, "Well, I'll hang on to it. Come back when you're less sure of yourself."]])
	else:
		G.cred += 1
		Traits.learn("detect", 4.0)
		await g.talk([["Norb", "%s It's a fake!" % m.why()], [who, "Well, I never. You've got an eye, hon." if who in ["Wanda", "Mom"] else "Huh. You can tell that from there?"], ["Norb", "I've got TWO eyes. And they've both been hurt."], [who, "I think there's another one somewhere. Ask me again."]])
	_all(s)
	G.save()


## Two bad ones are worth one good one, to the right man.
static func _fakes(s: Story) -> void:
	var l := missing(1)
	if l.is_empty(): return
	gain(l[0])
	await s.g.talk([["Norb", "There's a man on the forum who collects fakes. \"GenuineGerry\". He says they're the only ones nobody's faked."], ["Norb", "Two of mine for one of his. It was a good trade. I've washed my hands twice."]])
	s.g.ui.toast("%s (%d of %d)" % [CARDS[l[0] - 1][0], found(), CARDS.size()], "From GenuineGerry. It came in a sock.", Color("ffb070"))


static func duel(s: Story, q: Array) -> void:
	var g := s.g
	var m := Duel.new({"who": q[0], "likes": q[1], "strong": q[2]})
	var k := await g.play(m)
	if k < 0.0: return
	if k < 1.0:
		await g.talk([[q[0], q[5]]])
		return
	var first := not sub("beat").has(q[0])
	sub("beat")[q[0]] = int(sub("beat").get(q[0], 0)) + 1
	await g.talk([[q[0], q[4]]])
	var l := missing(1 if not first else 2)
	if beaten() == TABLE.size() and have(36) == 0: l = [36]
	elif beaten() >= 5 and have(35) == 0: l = [35]
	if not l.is_empty():
		gain(l[0])
		Sound.play("win")
		g.ui.toast("%s (%d of %d)" % [CARDS[l[0] - 1][0], found(), CARDS.size()], "Won from %s." % q[0], Color("ffb070"))
	elif not first:
		var d := 1 + randi() % 28
		gain(d)
		g.ui.toast("A spare %s" % CARDS[d - 1][0], "Won from %s. Three spares make a gold edge." % q[0], Color("ffb070"))
	elif first: g.ui.toast("Beat %s" % q[0], "%d of %d people in town." % [beaten(), TABLE.size()], Color("ffb070"))
	_all(s)
	G.save()


## The Kitchen Table Open: four of them, one after the other, and somebody's made up a rule for each.
static func open_(s: Story) -> void:
	var g := s.g
	var field: Array = [TABLE[randi() % 3], TABLE[3 + randi() % 3], TABLE[6 + randi() % 2], TABLE[8]]
	var rules: Array = TWISTS.keys()
	rules.shuffle()
	if int(box().get("cups", 0)) == 0: await g.talk([["Norb", "Welcome to the Kitchen Table Open. It's in the basement. The kitchen table's got LAUNDRY on it."], ["Mom", "I made little sandwiches, hon. They're cut into the suits."], ["Norb", "There aren't any SUITS, Mother."], ["Mom", "This one's a shoe."]])
	for k in field.size():
		var q: Array = field[k]
		var rule: String = rules[k] if k < 3 else ""
		while true:
			g.lock()
			await g.say("Norb", "Round %d: %s. %s" % [k + 1, q[0], "\"%s.\" %s" % TWISTS[rule] if rule != "" else "The final. No special rules. She doesn't need any."])
			var i := await g.ask(["Sit down", "Pick my five first", "(Call it off)"])
			g.hush()
			g.loose()
			if i == 1:
				await g.play(Binder.new({"pick": true}))
				if g.robot: break
			elif i == 0: break
			else: return
		var m := Duel.new({"who": q[0], "likes": q[1], "strong": q[2], "twist": rule})
		if await g.play(m) < 1.0:
			await g.talk([[q[0], q[5]], ["Norb", ["Out in the first round. To somebody I invited.", "Two rounds. I peaked at one.", "One off the final. I could smell the mug.", "Second. Second's just first, for people who've got a mother."][k]]])
			return
		Sound.play("good")
	var first := int(box().get("cups", 0)) == 0
	box()["cups"] = int(box().get("cups", 0)) + 1
	for i in 3: gain(1 + randi() % 28)
	if first:
		G.points += 2
		G.cred += 2
		await g.talk([["Mom", "And the winner is my little boy! I've got you a mug, hon."], ["Norb", "It says \"WORLD'S OKAYEST GOLFER\"."], ["Mom", "It was that or the one with the chip."], ["Norb", "I'll treasure it. I'll never drink from it. I might drink from it once."]])
	else: g.bark(Fresh.of(["Still the champion. The sandwiches were stale. VICTORY wasn't.", "They keep coming back. I keep having better rectangles.", "I'd like to thank me."]))
	Sound.play("win")
	g.ui.toast("Kitchen Table Champion", "Three spare cards%s." % (", two Good Boy Points, and a mug" if first else ""), Color("ffb070"))
	if g.place.key == "basement": _shelf(g.place)
	_all(s)
	G.save()


# ================================================================ the one he must never open

static func _gift(s: Story) -> void:
	var g := s.g
	g.place.remove("mt_gift")
	g.near = ""
	box()["vex"] = 1
	G.save()
	Sound.play("rustle")
	await g.talk([
		["Norb", "I was only looking for a hanger. For a DIFFERENT antenna."],
		["Norb", "It's a present. It's wrapped. It's got DUST on it."],
		["Norb", "\"To Norbert. Happy 6th birthday. Hid it too well! Love, Mom.\""]])
	Sound.play("clue")
	await g.talk([
		["Norb", "It's him. It's Captain Vex. First run. In the box. It's never been opened."],
		["Mom", "Oh! You found it! I turned this house upside down for that, hon. I stood in line four hours."],
		["Norb", "Mother. Do you know what this is worth?"],
		["Mom", "It was $6.99, sweetie. Aren't you going to open it?"],
		["Norb", "..."],
		["Norb", "I must NEVER open it."]])
	g.ui.toast("Captain Vex, mint in box", "He's on the shelf in the basement. He must never be opened.", Color("ffb070"))


static func _collection(s: Story) -> void:
	var g := s.g
	while true:
		var rows := ["Open the binder (%d of %d)" % [found(), CARDS.size()], "Look at the figures (%d of %d)" % [figs(), FIGS.size()]]
		var vex := int(box().get("vex", 0))
		if beaten() >= 4: rows.append("Hold the Kitchen Table Open%s" % ("" if int(box().get("cups", 0)) == 0 else " (won: %d)" % int(box().cups)))
		if vex > 0: rows.append("Captain Vex")
		rows.append("(Step back. Slowly.)")
		g.lock()
		var i := await g.ask(rows)
		g.hush()
		g.loose()
		if i == 0: await g.play(Binder.new())
		elif i == 1:
			if figs() == 0: g.bark("There's a gap on the shelf. It's an eight figure gap. They're out there. ALONE.")
			else:
				var l := FIGS.filter(func(q: Array) -> bool: return sub("figs").has(q[0]))
				g.bark(l.pick_random()[6])
			return
		elif i < rows.size() - 1 and i >= 0 and rows[i].begins_with("Hold"):
			await open_(s)
			return
		elif i < rows.size() - 1 and i >= 0:
			await _vex(s)
			return
		else: return
		if g.robot: return


static func _vex(s: Story) -> void:
	var g := s.g
	if int(box().vex) >= 2:
		g.bark(Fresh.of(["He's in a box, in a box. He's never been safer. I've never been worse.", "I could open the OUTER box. That's allowed. ...No. It's a gateway box.", "Happy birthday to me."]))
		return
	g.lock()
	await g.say("Norb", "Captain Vex. Mint. In box. I'm just going to...")
	var i := await g.ask(["Look at him", "Shake him. Gently.", "Hold him up to the light", "Smell the box", "Open it", "(Put him down)"])
	g.hush()
	g.loose()
	if i > 4: return
	if i < 4:
		var k: String = ["look", "shake", "light", "smell"][i]
		var n := int(sub("vexed").get(k, 0))
		sub("vexed")[k] = n + 1
		Sound.play(["paper", "shake", "hum", "rustle"][i], -4.0)
		await g.talk([["Norb", VEX[k][n % VEX[k].size()]]])
		return
	var t := int(box().get("tries", 0))
	Sound.play("creak", -4.0)
	await g.talk(NEARLY[mini(t, NEARLY.size() - 1)])
	box()["tries"] = t + 1
	G.nerve = maxf(0.2, G.nerve - 0.1)
	if t + 1 >= NEARLY.size():
		box()["vex"] = 2
		_shelf(g.place)
		Sound.play("ding")
		g.ui.toast("Captain Vex, mint in box in box", "Nobody will ever know. That's the point of him.", Color("ffb070"))
	G.save()


## Every pack, every figure, a swap, a game with everybody, and eight goes at not opening it.
static func robot(g: Game) -> void:
	var s := g.story
	for p: String in ["basement", "pudding", "farm", "east", "mall", "hill", "lake", "fair"]:
		for again in 2: # the figures come out once there's a pack
			await g.go("pudding" if p != "pudding" else "basement", g.get_place("pudding" if p != "pudding" else "basement").spots.values()[0])
			await g.go(p, g.get_place(p).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
			for id: String in g.place.things.keys():
				if id.begins_with("mt_pack") or id.begins_with("mt_fig_"):
					var at: Vector3 = g.place.things[id].at
					var way := g.place.path(g.norb.position, at)
					if way.is_empty() or way[-1].distance_to(at) > 1.2: push_error("ROBOT FAILED can't walk to %s in %s" % [id, p])
					await use(s, id)
	if sub("packs").size() != PACKS.size() or figs() != FIGS.size(): push_error("ROBOT FAILED %d packs and %d figures" % [sub("packs").size(), figs()])
	if missing(1).size() > 0: push_error("ROBOT FAILED the packs don't hold %s" % [missing(1)])
	print("CARDS FROM PACKS ", found(), " and ", spare(), " doubles")
	for q: Array in SWAPS:
		for i in 5:
			var of := offer(q[0])
			if not of.is_empty(): await _swap(s, of)
	for q: Array in TABLE: await duel(s, q)
	if found() != CARDS.size(): push_error("ROBOT FAILED no way to get %s" % [missing()])
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	if int(box().get("vex", 0)) == 0: await _gift(s)
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	await _collection(s)
	s.right = 4
	for i in NEARLY.size(): await _vex(s)
	s.right = -1
	s.right = 0
	await open_(s)
	s.right = -1
	for i in 60: gain(1 + i % 18)
	for n in range(1, 13): gild(n)
	if not medal("mt_cup") or not medal("mt_gold"): push_error("ROBOT FAILED no mug, or no gold")
	if not medal("mt_set") or not medal("mt_shut") or not medal("mt_wins"): push_error("ROBOT FAILED a medal's missing")
	odds("")
	for l: Array in [[36, 9, 14, 16, 5], [34, 21, 14, 16, 9], [20, 23, 28, 9, 16], [14, 7, 16, 3, 17]]: # as good as eight points gets
		if cost(l) > MOST: continue
		box()["five"] = l
		odds("")
	box().erase("five")
	for k: String in TWISTS: odds(k)


## A great many games between two players who both know what they're doing, to see that it's fair.
static func odds(rule: String) -> void:
	var l: Array = []
	for lv in 4:
		var won := 0
		for i in 200:
			var m := Duel.new({"who": "Mom", "likes": -1, "strong": lv, "twist": rule})
			m.deal()
			while m.mine < 3 and m.his < 3 and not m.hand.is_empty(): m.settle(m.think(m.hand, m.call_, 3) if m.call_ >= 0 else m.think(m.hand, -1, 3))
			won += int(m.mine > m.his)
			m.free()
		l.append(won / 2)
	print("WHO'D WIN in 100, rule '", rule, "', his five ", five(), ": ", l)


# ================================================================ drawing a card

const WIDE := Vector2(150, 210)


## One card, `k` times its size. `o.bad` is what's wrong with it, if it's a fake. `o.lens` is where he's looking: small print only shows there.
static func card(m: Mini, at: Vector2, k: float, n: int, o := {}) -> void:
	var q: Array = CARDS[n - 1]
	var r := Rect2(at, WIDE * k)
	var bad: String = o.get("bad", "")
	var show := func(p: Vector2) -> bool: return not o.has("lens") or (o.lens as Vector2).distance_to(at + p * k) < float(o.reach)
	m.draw_rect(Rect2(r.position + Vector2(3, 4) * k, r.size), Color(0, 0, 0, 0.35))
	m.draw_rect(r, Color("f0e8d4"))
	var edge := Color(TINT[q[1]])
	if sub("gilt").has(str(n)) and bad == "" and not o.has("lens"): m.draw_rect(r.grow(1.5 * k), Color("e8b830").lerp(Color("fff4c0"), 0.5 + 0.5 * sin(m.t * 2.0 + n)), false, 5 * k)
	m.draw_rect(Rect2(at + Vector2(6, 6) * k, (WIDE - Vector2(12, 12)) * k), edge)
	if q[1] == 3:
		for i in 7: m.draw_line(at + Vector2(10 + i * 20, 8) * k, at + Vector2(6, 12 + i * 28) * k if i < 7 else at, Color(1, 1, 1, 0.16 + 0.1 * sin(m.t * 3.0 + i)), 5 * k)
	m.draw_rect(Rect2(at + Vector2(11, 27) * k, Vector2(128, 92) * k), Color("c8d4c0") if q[1] == 0 else (Color("e8d0a0") if q[1] == 1 else (Color("c8b8d8") if q[1] == 2 else Color("b8e0e4"))))
	m.draw_rect(Rect2(at + Vector2(11, 92) * k, Vector2(128, 27) * k), edge.lerp(Color("5a6a4a"), 0.6))
	var small := 0.8 if q[5][0] in ["tall", "ball"] and q[5][4] != "" else 0.95 # room for the hat
	beast(m, at + Vector2(75, 108 - 32 * small) * k, k * small, q[5], 1.0 if bad != "looks" else -1.0)
	var px := 15.0 if (q[0] as String).length() < 16 else (12.5 if (q[0] as String).length() < 22 else 10.0)
	m.text(at + Vector2(12, 22) * k, q[0], roundi(px * k), Color("1c1a1e"), Kit.bold)
	m.draw_rect(Rect2(at + Vector2(11, 122) * k, Vector2(128, 40) * k), Color("f0e8d4"))
	for i in 3:
		var v: int = q[2 + i]
		if bad == "eleven" and i == 1: v = 11
		m.text(at + Vector2(15, 133 + i * 12.5) * k, STATS[i], m.fit(Kit.ui, STATS[i], roundi(11 * k), 49 * k), Color("4a4238"), Kit.ui)
		if show.call(Vector2(112, 130 + i * 12.5)) or not o.has("lens"): m.text(at + Vector2(118, 133 + i * 12.5) * k, str(v), roundi(12 * k), Color("8a2f2a"), Kit.bold)
		m.draw_rect(Rect2(at + Vector2(66, 126 + i * 12.5) * k, Vector2(minf(v, 9) * 5.0, 6) * k), edge.darkened(0.15))
	var words := Kit.plain(Kit.hand) # the card's drawn bigger as it is
	var fit := roundi(9 * k)
	while fit > 5 and words.get_multiline_string_size(q[6], HORIZONTAL_ALIGNMENT_LEFT, 124 * k, fit).y > words.get_height(fit) * 2.5: fit -= 1
	m.draw_multiline_string(words, at + Vector2(13, 173) * k, q[6], HORIZONTAL_ALIGNMENT_LEFT, 124 * k, fit, 2, Color("2a2420"))
	# the small print, and the pudding
	if show.call(Vector2(45, 198)):
		m.text(at + Vector2(12, 201) * k, "%s  %s  %d/36" % [{"name": "GRUB & SONS"}.get(bad, "GRUBB & SONS"), {"year": "(C)1998"}.get(bad, "(C)1989"), n], roundi(7.5 * k), Color("1c1a1e"), Kit.ui)
	var p := at + Vector2(131, 34) * k
	if show.call(Vector2(131, 34)):
		m.draw_colored_polygon(PackedVector2Array([p + Vector2(-6, 6) * k, p + Vector2(6, 6) * k, p + Vector2(4, -2) * k, p + Vector2(-4, -2) * k]), Color("a8682a"))
		if bad != "cherry": m.draw_circle(p + Vector2(0, -4) * k, 2.6 * k, Color("d8242e"))


static func back(m: Mini, at: Vector2, k: float) -> void:
	m.draw_rect(Rect2(at + Vector2(3, 4) * k, WIDE * k), Color(0, 0, 0, 0.35))
	m.draw_rect(Rect2(at, WIDE * k), Color("f0e8d4"))
	m.draw_rect(Rect2(at + Vector2(6, 6) * k, (WIDE - Vector2(12, 12)) * k), Color("3a2a4a"))
	for i in 5: m.draw_arc(at + WIDE * k / 2, (14 + i * 11) * k, 0, TAU, 24, Color("c8963a") if i % 2 else Color("5a3a6a"), 5 * k)
	m.middle(at + Vector2(75, 40) * k, "MONSTERS", roundi(18 * k), Color("f0d890"), Kit.title)
	m.middle(at + Vector2(75, 182) * k, "OF THE MIDWEST", roundi(12 * k), Color("f0d890"), Kit.title)


## Whatever it is. It's looking to the right, unless it's a fake.
static func beast(m: Mini, c: Vector2, k: float, q: Array, way := 1.0) -> void:
	var col := Color(q[1])
	var dark := col.darkened(0.3)
	var half: Vector2 = {"tall": Vector2(19, 33), "wide": Vector2(42, 20), "ball": Vector2(29, 29), "blob": Vector2(35, 26), "bird": Vector2(24, 25), "dog": Vector2(33, 17)}[q[0]]
	var foot := c.y + 32 * k
	var mid := Vector2(c.x, foot - (half.y + (13 if q[3] > 0 else 1)) * k)
	for i in int(q[3]):
		var x: float = (float(i) - (q[3] - 1) / 2.0) * half.x * (1.7 / maxf(1.0, q[3] - 1.0)) * k
		m.draw_line(Vector2(c.x + x, mid.y), Vector2(c.x + x, foot), dark, 7 * k)
		m.draw_line(Vector2(c.x + x - 2 * k, foot), Vector2(c.x + x + 6 * k * way, foot), dark, 5 * k)
	if q[0] == "bird":
		for h: float in [-1.0, 1.0]: m.draw_colored_polygon(PackedVector2Array([mid + Vector2(h * 14, -12) * k, mid + Vector2(h * 54, -26) * k, mid + Vector2(h * 46, 4) * k, mid + Vector2(h * 14, 14) * k]), dark)
	var shape := PackedVector2Array()
	for i in 28:
		var a := TAU * i / 28.0
		var e := Vector2(cos(a), sin(a))
		if q[0] in ["tall", "wide"]: e = Vector2(signf(e.x) * pow(absf(e.x), 0.55), signf(e.y) * pow(absf(e.y), 0.55))
		if q[0] == "blob": e *= 1.0 + 0.08 * sin(a * 5.0)
		shape.append(mid + e * half * k)
	m.draw_colored_polygon(shape, col)
	var head := mid + Vector2(0, -half.y * 0.25) * k
	if q[0] == "dog":
		head = mid + Vector2(26 * way, -17) * k
		m.draw_circle(head, 15 * k, col)
		m.draw_circle(head + Vector2(12 * way, 4) * k, 7 * k, col.lightened(0.15))
		m.draw_circle(head + Vector2(18 * way, 2) * k, 2.6 * k, Color("1c1a1e"))
		m.draw_line(mid + Vector2(-30 * way, -8) * k, mid + Vector2(-44 * way, -24) * k, col, 6 * k)
	elif q[0] == "bird": m.draw_colored_polygon(PackedVector2Array([head + Vector2(10 * way, 4) * k, head + Vector2(30 * way, 10) * k, head + Vector2(10 * way, 14) * k]), Color("e8a030"))
	elif q[2] > 0: m.draw_arc(head + Vector2(4 * way, 11) * k, 8 * k, 0.3, PI - 0.3, 10, Color("1c1a1e"), 2.4 * k)
	for i in int(q[2]):
		var e := head + Vector2((float(i % 4) - (mini(4, q[2]) - 1) / 2.0) * 13, -float(i / 4) * 12) * k
		m.draw_circle(e, 6 * k, Color.WHITE)
		m.draw_circle(e + Vector2(2.6 * way, 0.5) * k, 3 * k, Color("1c1a1e"))
	var top := Vector2(head.x if q[0] == "dog" else mid.x, (head.y - 14 * k) if q[0] == "dog" else mid.y - half.y * k)
	var p := func(x: float, y: float) -> Vector2: return top + Vector2(x, y) * k
	match q[4]:
		"leaf": for h: float in [-1.0, 1.0]: m.draw_colored_polygon(PackedVector2Array([p.call(0, 2), p.call(h * 16, -14), p.call(h * 4, -16)]), Color("5a9a3a"))
		"strap": m.draw_arc(p.call(0, 4), 20 * k, PI, TAU, 14, dark, 5 * k)
		"ears": for h: float in [-1.0, 1.0]: m.draw_colored_polygon(PackedVector2Array([p.call(h * 12, 6), p.call(h * 13, -8), p.call(h * 3, 0)]), dark)
		"horns": for h: float in [-1.0, 1.0]: m.draw_polyline(PackedVector2Array([p.call(h * 8, 3), p.call(h * 15, -6), p.call(h * 13, -16)]), Color("e8e0c8"), 4 * k)
		"cap":
			m.draw_rect(Rect2(p.call(-14, -7), Vector2(28, 10) * k), Color("c83a34"))
			m.draw_line(p.call(8 * way, 2), p.call(26 * way, 2), Color("c83a34"), 4 * k)
		"rays": for i in 9: m.draw_line(mid + Vector2.from_angle(i * TAU / 9 + m.t * 0.2) * 34 * k, mid + Vector2.from_angle(i * TAU / 9 + m.t * 0.2) * 42 * k, col.darkened(0.15), 3 * k)
		"mitre": m.draw_colored_polygon(PackedVector2Array([p.call(-13, 4), p.call(13, 4), p.call(11, -10), p.call(0, -21), p.call(-11, -10)]), Color("f0ece0"))
		"feelers": for h: float in [-1.0, 1.0]: m.draw_line(p.call(h * 5, 4), p.call(h * 15, -14), dark, 3 * k)
		"steam": for i in 3: m.draw_line(p.call(i * 13 - 13, -4), p.call(i * 13 - 9, -15), Color(1, 1, 1, 0.7), 3 * k)
		"witch":
			m.draw_colored_polygon(PackedVector2Array([p.call(-13, 3), p.call(13, 3), p.call(4, -20)]), Color("26222c"))
			m.draw_line(p.call(-24, 4), p.call(24, 4), Color("26222c"), 5 * k)
		"sail":
			m.draw_line(p.call(0, 2), p.call(0, -28), Color("6a4a34"), 3 * k)
			m.draw_colored_polygon(PackedVector2Array([p.call(2, -26), p.call(2, -4), p.call(24, -4)]), Color("d85a4a"))
		"curl": for i in 5: m.draw_circle(p.call(i * 8 - 16, 2 - 4 * sin(i * PI / 4)), 7 * k, dark)
		"cowboy", "fedora", "visor":
			var felt := Color("7a5a34") if q[4] == "cowboy" else (Color("4a4850") if q[4] == "fedora" else Color("4a8a5a"))
			if q[4] != "visor": m.draw_rect(Rect2(p.call(-13, -12), Vector2(26, 14) * k), felt)
			m.draw_line(p.call(-26, 3), p.call(26, 3), felt, 5 * k)
			if q[4] == "fedora": m.draw_line(p.call(-13, -1), p.call(13, -1), Color("c83a4a"), 3 * k)
		"tophat":
			m.draw_rect(Rect2(p.call(-12, -20), Vector2(24, 23) * k), Color("26222c"))
			m.draw_line(p.call(-21, 3), p.call(21, 3), Color("26222c"), 4 * k)
		"crown": m.draw_colored_polygon(PackedVector2Array([p.call(-15, 4), p.call(-15, -13), p.call(-7, -4), p.call(0, -16), p.call(7, -4), p.call(15, -13), p.call(15, 4)]), Color("e8c040"))
		"crater": for e: Array in [[-13, 18, 5], [12, 36, 7], [15, 12, 3], [-8, 44, 4]]: m.draw_circle(p.call(e[0], e[1]), e[2] * k, dark.lightened(0.25))


# ================================================================ opening a pack
class Open extends Mini:
	## Tear, and three cards turn over, one at a time.
	var shown := 0
	var clock := 0.0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end()

	func step(dt: float) -> void:
		clock += dt

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or not (pressed(e) or e.is_action_pressed("g_back")): return
		get_viewport().set_input_as_handled()
		if shown < 3:
			shown += 1
			clock = 0.0
			var r: int = Mint.CARDS[o.cards[shown - 1] - 1][1]
			Sound.play("win" if r >= 2 else "paper", 0.0 if r >= 2 else -4.0)
		else: end()

	func _draw() -> void:
		frame("MONSTERS OF THE MIDWEST", "%s: %s" % [Controls.key("use"), "turn one over" if shown < 3 else "put them away"])
		for i in 3:
			var at := area.position + Vector2(58 + i * 266, 92)
			var k := 1.55
			if i >= shown: Mint.back(self, at, k)
			else:
				var up := clampf(clock * 6.0, 0.0, 1.0) if i == shown - 1 else 1.0
				draw_set_transform(at + Vector2(Mint.WIDE.x * k * (1.0 - up) / 2, 0), 0.0, Vector2(maxf(0.05, up), 1.0))
				Mint.card(self, Vector2.ZERO, k, o.cards[i])
				draw_set_transform(Vector2.ZERO)
				var r: int = Mint.CARDS[o.cards[i] - 1][1]
				middle(at + Vector2(Mint.WIDE.x * k / 2, 352), ("NEW! " if o.new[i] else "A double. ") + Mint.RARE[r], 23, UI.GREEN if o.new[i] else UI.DIM, Kit.bold)


# ================================================================ the binder
class Binder extends Mini:
	## Twelve to a page. With `o.pick`, it's where he chooses the five he'll play.
	var at_ := 0
	var five: Array = []
	var said := ""

	func begin() -> void: five = Mint.five()

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end()

	func spot(i: int) -> Rect2:
		return Rect2(area.position + Vector2(26 + (i % 6) * 92, 72 + (i / 6) * 196), Vector2(84, 118))

	## The green button: into the five and out again, or a gold edge.
	func go() -> void:
		var n := at_ + 1
		said = ""
		if Mint.have(n) == 0: return
		if o.has("pick"):
			if n in five: five.erase(n)
			elif five.size() >= 5: said = "Five's the most. I've only got ONE hand."
			elif Mint.cost(five + [n]) > Mint.MOST: said = "That's over %d. She's too GOOD for them." % Mint.MOST if n == 36 else "That's over %d points." % Mint.MOST
			else: five.append(n)
			Sound.play("bonk" if said != "" else "paper", -8.0)
			Mint.box()["five"] = five.duplicate()
		elif Mint.gild(n):
			Sound.play("win")
			said = "GOLD. He did it with a pen. I'd like to know where he got the pen."
			G.save()
		elif not Mint.sub("gilt").has(str(n)):
			said = "I need three spares for a gold edge. I've got %d." % Mint.spare()
			Sound.play("bonk", -8.0)

	func _input(e: InputEvent) -> void:
		if ended: return
		var page := at_ / 12
		if e.is_action_pressed("g_right"): at_ = mini(at_ + 1, 35)
		elif e.is_action_pressed("g_left"): at_ = maxi(at_ - 1, 0)
		elif e.is_action_pressed("g_down"): at_ = mini(at_ + 6, 35)
		elif e.is_action_pressed("g_up"): at_ = maxi(at_ - 6, 0)
		elif e.is_action_pressed("g_next"): at_ = mini(2, page + 1) * 12
		elif e.is_action_pressed("g_prev"): at_ = maxi(0, page - 1) * 12
		elif e is InputEventMouseMotion:
			for i in 12:
				if spot(i).has_point(mouse_at(e)): at_ = page * 12 + i
			return
		elif e.is_action_pressed("g_use") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and spot(at_ % 12).has_point(mouse_at(e))):
			if t > 0.3: go()
			get_viewport().set_input_as_handled()
			return
		elif e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end()
			return
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("paper" if at_ / 12 != page else "tick", -12.0)

	func _draw() -> void:
		var pick := o.has("pick")
		frame("PICK YOUR FIVE" if pick else "THE BINDER: %d of %d" % [Mint.found(), Mint.CARDS.size()], "[%s] [%s]: turn the page. %s: %s. %s: %s" % [Controls.key("prev"), Controls.key("next"), Controls.key("use"), "in or out" if pick else "gold edge (it takes 3 spares)", Controls.key("back"), "done" if pick else "close it"])
		if pick: text(area.position + Vector2(596, 62), "%d of 5 cards, %d of %d points" % [five.size(), Mint.cost(five), Mint.MOST], 21, UI.AMBER, Kit.bold)
		elif Mint.spare() > 0: text(area.position + Vector2(596, 58), "Spares: %d. Gold: %d" % [Mint.spare(), Mint.sub("gilt").size()], 21, UI.AMBER, Kit.bold)
		if said != "": middle(area.position + Vector2(300, 470), said, 21, UI.AMBER, Kit.hand)
		for i in 12:
			var n := at_ / 12 * 12 + i + 1
			var r := spot(i)
			if Mint.have(n) > 0: Mint.card(self, r.position, 0.56, n)
			else:
				draw_rect(r, Color("1b1e20"))
				middle(r.get_center() + Vector2(0, 10), str(n), 28, Color("3a3f42"), Kit.bold)
			if pick and n in five:
				draw_rect(r, Color(1, 0.75, 0.2, 0.22))
				draw_rect(r.grow(2), UI.AMBER, false, 4)
			if n == at_ + 1: draw_rect(r.grow(4), UI.GREEN, false, 3)
			middle(Vector2(r.get_center().x, r.end.y + 24), "x%d" % Mint.have(n) if Mint.have(n) > 1 else "", 18, UI.AMBER)
			middle(Vector2(r.get_center().x, r.end.y + 44), Mint.RARE[Mint.CARDS[n - 1][1]] + (": %d" % (Mint.CARDS[n - 1][1] + 1) if pick else ""), 16, UI.DIM)
		var at := area.position + Vector2(596, 72)
		if Mint.have(at_ + 1) > 0: Mint.card(self, at, 1.72, at_ + 1)
		else:
			Mint.back(self, at, 1.72)
			middle(at + Vector2(129, 385), ["In a pack, somewhere.", "In a pack, or a swap.", "Somebody in town's got one.", "Somebody has to be BEATEN for it."][Mint.CARDS[at_][1]], 20, UI.DIM)


# ================================================================ is it real
class Loupe extends Mini:
	## Look it over through the glass, against the guide. Then say what it is.
	const TELLS := {
		"name": ["The printer is GRUBB & SONS. Two Bs.", "\"GRUB & SONS\". One B."],
		"year": ["It says 1989.", "1998. The factory burned down in 1990."],
		"cherry": ["The little pudding has a cherry.", "There's no CHERRY on the pudding."],
		"looks": ["They all look to the right.", "It's looking left. They never look left."],
		"eleven": ["No number is over 9.", "An appetite of eleven? It only goes to nine."]}
	var bad := ""
	var lens := Vector2(300, 200)
	var asking := false
	var at_ := 0
	var answer := -1 # 1 he'll take it, 0 it's a fake

	func begin() -> void:
		if not o.real: bad = TELLS.keys().pick_random()

	func why() -> String: return TELLS[bad][1] if bad != "" else ""

	func auto() -> void:
		answer = 1 if o.real else 0
		end()

	func button(i: int) -> Rect2: return Rect2(area.position + Vector2(470 + i * 192, 408), Vector2(180, 52))

	func step(dt: float) -> void:
		if not asking: lens = (lens + Controls.stick() * 330.0 * dt).clamp(Vector2(40, 60), Vector2(430, 480))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if e is InputEventMouseMotion:
			lens = (mouse_at(e) - area.position).clamp(Vector2(40, 60), Vector2(430, 480))
			for i in 2:
				if button(i).has_point(mouse_at(e)):
					asking = true
					at_ = i
			return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in 2:
				if button(i).has_point(mouse_at(e)): say(i)
			return
		if e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			if asking: asking = false
			else: end()
		elif e.is_action_pressed("g_use"):
			if asking: say(at_)
			else:
				asking = true
				Sound.play("tick")
		elif asking and (e.is_action_pressed("g_left") or e.is_action_pressed("g_right")): at_ = 1 - at_
		else: return
		get_viewport().set_input_as_handled()

	func say(i: int) -> void:
		if ended: return
		answer = 1 - i
		Sound.play("stamp")
		end(1.0)

	func _draw() -> void:
		frame("IS IT REAL?", ("%s: move the glass. %s: decide. %s: leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")]) if not asking else "%s: say so. %s: look again" % [Controls.key("use"), Controls.key("back")])
		var reach := 62.0 * Blade.by(1.35, 1.0)
		Mint.card(self, area.position + Vector2(84, 62), 1.98, o.card, {"bad": bad, "lens": area.position + lens, "reach": reach * 1.15})
		var c := area.position + lens
		draw_line(c + Vector2(0.7, 0.7) * reach, c + Vector2(0.7, 0.7) * (reach + 70), Color("3a2a20"), 14)
		draw_circle(c, reach, Color(1, 1, 0.9, 0.12))
		draw_arc(c, reach, 0, TAU, 40, Color("c8a048"), 8)
		draw_arc(c + Vector2(-8, -8), reach * 0.75, PI, PI * 1.5, 12, Color(1, 1, 1, 0.5), 4)
		var g := area.position + Vector2(470, 66)
		draw_rect(Rect2(g, Vector2(376, 316)), Color("e8dfc4"))
		text(g + Vector2(18, 38), "The Collector's Guide", 25, Color("8a2f2a"), Kit.title)
		text(g + Vector2(18, 68), "On a REAL one:", 21, Color("3a342c"), Kit.bold)
		var i := 0
		for k: String in TELLS:
			text(g + Vector2(18, 108 + i * 38), "- " + TELLS[k][0], fit(Kit.ui, "- " + TELLS[k][0], 21, 346), Color("3a342c"))
			i += 1
		text(g + Vector2(18, 304), "The small print only shows through the glass.", fit(Kit.ui, "The small print only shows through the glass.", 17, 346), Color("7a7260"))
		for j in 2:
			var on := asking and at_ == j
			draw_rect(button(j), Color("24352d") if on else Color("1b1e20"))
			draw_rect(button(j), UI.GREEN if on else UI.LINE, false, 2)
			middle(button(j).get_center() + Vector2(0, 8), ["It's real", "It's a fake"][j], 24, UI.TEXT if on or not asking else UI.DIM)


# ================================================================ who'd win
class Duel extends Mini:
	## Five cards each. One of them calls a number, and both put down a card. The bigger one takes it. First to three.
	var hand: Array = []
	var them: Array = []
	var mine := 0
	var his := 0
	var call_ := -1 # what they've called, or -1 if it's his turn to call
	var turn := true # his turn to call
	var at_ := 0
	var stat := 0
	var stage_ := 0 # 0 choosing a card, 1 choosing a number, 2 both down
	var down: Array = [] # [his card, theirs, the number]
	var clock := 0.0
	var said := ""

	func teach() -> Array: return ["Whoever's turn it is calls a number. The bigger one wins the card.", "So play a card, and call its best number.", "First to three."] if twist() == "" else []

	func begin() -> void: deal()

	func deal() -> void:
		var l: Array = range(1, Mint.CARDS.size() + 1).filter(func(n: int) -> bool: return Mint.have(n) > 0)
		l.shuffle()
		hand = Mint.five()
		if not hand.is_empty(): l = l.filter(func(n: int) -> bool: return Mint.CARDS[n - 1][1] == 0) # he picked some: common ones make it up
		for n: int in l: if hand.size() < 5 and n not in hand: hand.append(n)
		while hand.size() < 5: hand.append(1 + randi() % 18)
		# somebody who plays a lot has better ones
		var pool: Array = range(1, 35)
		pool.shuffle()
		var strong: int = o.strong
		them = []
		for n: int in pool:
			if them.size() < 5 and Mint.CARDS[n - 1][1] <= [0, 1, 1, 2][strong]: them.append(n)
		if strong >= 2: them[0] = [19, 22, 28][randi() % 3] if strong == 2 else [29, 31, 34][randi() % 3]
		if twist() == "swap":
			var was := hand
			hand = them
			them = was
		turn = randi() % 2 == 0
		_call()

	func auto() -> void:
		mine = 3
		end(1.0)

	func twist() -> String: return o.get("twist", "")

	func value(n: int, s: int) -> int: return Mint.CARDS[n - 1][2 + s] + (3 if twist() == "under" and Mint.CARDS[n - 1][1] == 0 else 0)

	func worth(n: int, s: int) -> int: return 10 - value(n, s) if twist() == "small" else value(n, s)

	## Which card, for this number. Or, with nothing called, the card he'd lead with: [card, number].
	func think(l: Array, s: int, clever: int) -> Variant:
		if s < 0:
			var best: Array = [l[0], 1 if twist() == "one" else 0]
			for n: int in l:
				for k in ([1] if twist() == "one" else [0, 1, 2]):
					var liked: float = 1.5 if int(o.likes) == k and l == them else 0.0
					if worth(n, k) + liked + randf() * [3.0, 1.5, 0.6, 0.2][clever] > worth(best[0], best[1]) + (1.5 if int(o.likes) == best[1] and l == them else 0.0): best = [n, k]
			return best
		var c: Array = l.duplicate()
		c.sort_custom(func(a: int, b: int) -> bool: return worth(a, s) > worth(b, s))
		if clever == 0 and randf() < 0.45: return l.pick_random()
		if worth(c[0], s) < 7 and clever >= 2: return c[-1] # not worth fighting for
		return c[0]

	func _call() -> void:
		stage_ = 0
		at_ = clampi(at_, 0, maxi(0, hand.size() - 1))
		call_ = -1
		if not turn:
			_lead = think(them, -1, o.strong)
			call_ = _lead[1]

	var _lead: Array = []

	## Both cards go down. `with` is his card, or [card, number] when it's his call.
	func settle(with: Variant) -> void:
		var a: int = with[0] if with is Array else with
		var s: int = with[1] if with is Array else call_
		var clever: int = clampi(int(o.strong) + int(Blade.by(1.0, 2.0) * 2.0) - 4, 0, 3)
		var b: int = think(them, s, clever) if with is Array else _lead[0]
		down = [a, b, s]
		hand.erase(a)
		them.erase(b)
		var d := worth(a, s) - worth(b, s)
		mine += int(d > 0)
		his += int(d < 0)
		said = "%s wins." % Mint.CARDS[(a if d > 0 else b) - 1][0] if d != 0 else "Nobody wins. It's the most honest answer."
		turn = not turn
		if not hand.is_empty(): _call()

	func _put(with: Variant) -> void:
		settle(with)
		stage_ = 2
		clock = 0.0
		var d := worth(down[0], down[2]) - worth(down[1], down[2])
		Sound.play("good" if d > 0 else ("bonk" if d < 0 else "tick"))

	func step(dt: float) -> void: clock += dt

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(area.size.x / 2 + (i - hand.size() / 2.0) * 124 + 4, 330), Vector2(114, 160))

	func over_() -> bool: return mine >= 3 or his >= 3 or hand.is_empty()

	func next() -> void:
		if over_():
			Sound.play("win" if mine > his else "bad")
			end(1.0 if mine > his else 0.0)
		else: stage_ = 0

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		var click: bool = e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT
		if stage_ == 2:
			if clock > 0.5 and (click or e.is_action_pressed("g_use")):
				get_viewport().set_input_as_handled()
				next()
			return
		if e is InputEventMouseMotion:
			for i in hand.size():
				if spot(i).has_point(mouse_at(e)) and stage_ == 0: at_ = i
			for i in 3:
				if stage_ == 1 and pick(i).has_point(mouse_at(e)): stat = i
			return
		if stage_ == 0:
			if e.is_action_pressed("g_right"): at_ = (at_ + 1) % hand.size()
			elif e.is_action_pressed("g_left"): at_ = (at_ + hand.size() - 1) % hand.size()
			elif e.is_action_pressed("g_use") or (click and spot(at_).has_point(mouse_at(e))):
				if call_ >= 0: _put(hand[at_])
				elif twist() == "one": _put([hand[at_], 1])
				else: stage_ = 1
			elif e.is_action_pressed("g_back"): end(-1.0)
			else: return
		else:
			if e.is_action_pressed("g_down"): stat = (stat + 1) % 3
			elif e.is_action_pressed("g_up"): stat = (stat + 2) % 3
			elif e.is_action_pressed("g_use") or (click and pick(stat).has_point(mouse_at(e))): _put([hand[at_], stat])
			elif e.is_action_pressed("g_back"): stage_ = 0
			else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -12.0)

	func pick(i: int) -> Rect2: return Rect2(area.position + Vector2(330, 112 + i * 56), Vector2(220, 48))

	func _draw() -> void:
		var tip := "%s: which card? %s: play it. %s: leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")]
		if stage_ == 1: tip = "%s: which number? %s: call it. %s: another card" % [Controls.key("move"), Controls.key("use"), Controls.key("back")]
		if stage_ == 2: tip = "%s: carry on" % Controls.key("use")
		frame("WHO'D WIN?" if twist() == "" else "%s: %s" % [(Mint.TWISTS[twist()][0] as String).to_upper(), Mint.TWISTS[twist()][1]], tip)
		text(area.position + Vector2(24, 84), o.who, 24, UI.AMBER, Kit.bold)
		text(area.position + Vector2(24, 300), "Norb", 24, UI.GREEN, Kit.bold)
		for i in 3:
			draw_circle(area.position + Vector2(34 + i * 28, 108), 9, UI.AMBER if i < his else Color("2a2e30"))
			draw_circle(area.position + Vector2(100 + i * 28, 292), 9, UI.GREEN if i < mine else Color("2a2e30"))
		if twist() == "open":
			for i in 3: text(area.position + Vector2(212 + i * 34, 136), ["D", "A", "P"][i], 17, UI.DIM, Kit.bold)
			for i in them.size():
				var n: int = them[i]
				var called: bool = stage_ < 2 and not _lead.is_empty() and not turn and n == _lead[0]
				text(area.position + Vector2(24, 160 + i * 26), Mint.CARDS[n - 1][0], fit(Kit.ui, Mint.CARDS[n - 1][0], 18 if (Mint.CARDS[n - 1][0] as String).length() < 21 else 14, 180), UI.AMBER if called else UI.TEXT)
				for j in 3: text(area.position + Vector2(212 + j * 34, 160 + i * 26), str(value(n, j)), 19, UI.AMBER if called else UI.TEXT, Kit.bold)
		else: for i in them.size(): Mint.back(self, area.position + Vector2(24 + i * 26, 130), 0.5)
		if stage_ == 2:
			var s: int = down[2]
			for i in 2: Mint.card(self, area.position + Vector2(318 + i * 172, 64), 1.02, down[i])
			middle(area.position + Vector2(748, 130), STATS_[s], 24, Color.WHITE, Kit.title)
			middle(area.position + Vector2(748, 190), "%d - %d" % [value(down[0], s), value(down[1], s)], 48, UI.GREEN if worth(down[0], s) > worth(down[1], s) else Color("ff8a7a"), Kit.title)
			middle(area.position + Vector2(440, 306), said, 24, UI.TEXT, Kit.hand)
		elif stage_ == 1:
			for i in 3:
				var on := i == stat
				draw_rect(pick(i), Color("24352d") if on else Color("1b1e20"))
				draw_rect(pick(i), UI.GREEN if on else UI.LINE, false, 2)
				text(pick(i).position + Vector2(18, 33), "%s: %d" % [STATS_[i], value(hand[at_], i)], 25, UI.TEXT if on else UI.DIM)
		else:
			middle(area.position + Vector2(480, 150), "%s calls" % o.who if call_ >= 0 else "Your call.", 26, UI.DIM)
			if call_ >= 0: middle(area.position + Vector2(480, 204), STATS_[call_].to_upper() + "!", 48, UI.AMBER, Kit.title)
			var asks := "Answer it. Or throw away your worst one." if call_ >= 0 else "Lead with something they can't beat."
			middle(area.position + Vector2(480, 246), asks, fit(Kit.ui, asks, 21, 380), UI.DIM)
		if stage_ < 2 and at_ < hand.size(): Mint.card(self, area.position + Vector2(676, 52), 1.2, hand[at_]) # big enough to read
		for i in hand.size():
			var on := i == at_ and stage_ < 2
			Mint.card(self, spot(i).position - Vector2(0, 14 if on else 0), 0.76, hand[i])
			if on: draw_rect(Rect2(spot(i).position - Vector2(3, 17), Vector2(120, 166)), UI.GREEN, false, 3)
			if stage_ == 0 and call_ >= 0:
				draw_rect(Rect2(spot(i).position + Vector2(38, -44), Vector2(38, 28)), Color("14181a")) # the big card's behind the last one
				middle(spot(i).position + Vector2(57, -22), str(value(hand[i], call_)), 24, UI.AMBER if on else UI.TEXT, Kit.bold)

	const STATS_ := ["Dread", "Appetite", "Paperwork"]


# ================================================================ what it's all made of

static func figure(m: Kit.Mesher, at: Vector3, id: String, k := 1.0) -> void:
	var c := Color("888888")
	var d := Color("444444")
	for q: Array in FIGS:
		if q[0] == id:
			c = Color(q[5][0])
			d = Color(q[5][1])
	var v := func(x: float, y: float, z: float) -> Vector3: return at + Vector3(x, y, z) * k
	m.cyl(at, 0.09 * k, 0.09 * k, 0.02 * k, Color("26262c"), 0, 0, 10)
	if id == "lamp":
		m.cyl(v.call(0, 0.02, 0), 0.03 * k, 0.015 * k, 0.2 * k, d).cyl(v.call(0, 0.2, 0), 0.1 * k, 0.05 * k, 0.12 * k, c, 0, 0.8)
		return
	if id == "horse":
		m.soft(v.call(0, 0.2, 0), Vector3(0.24, 0.11, 0.1) * k, 0.04 * k, c).bar(v.call(0.1, 0.22, 0), v.call(0.17, 0.35, 0), 0.03 * k, c).box(v.call(0.2, 0.36, 0), Vector3(0.11, 0.05, 0.05) * k, c)
		for x: float in [-0.09, 0.09]:
			for z: float in [-0.03, 0.03]: m.box(v.call(x, 0.09, z), Vector3(0.025, 0.15, 0.025) * k, d)
		return
	for x: float in [-0.035, 0.035]: m.box(v.call(x, 0.09, 0), Vector3(0.05, 0.15, 0.05) * k, d)
	m.box(v.call(0, 0.23, 0), Vector3(0.14, 0.15, 0.08) * k, c).ball(v.call(0, 0.36, 0), Vector3(0.05, 0.055, 0.05) * k, Color("e0b090") if id != "gloop" else c)
	for x: float in [-1.0, 1.0]:
		if id != "timmy" or x > 0: m.bar(v.call(x * 0.08, 0.29, 0), v.call(x * 0.12, 0.18, 0.05), 0.02 * k, c)
	m.box(v.call(0, 0.41, -0.005), Vector3(0.11, 0.04, 0.11) * k, d)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"mt_pack":
			m.size = Vector3.ZERO
			m.at(Vector3(0, 0.12, 0), Vector3(-62, 0, 0)).box(Vector3.ZERO, Vector3(0.32, 0.46, 0.05), Color("c8963a"), 0, 0.25).box(Vector3(0, 0, 0.028), Vector3(0.26, 0.24, 0.004), Color("3a2a4a")).ball(Vector3(0, 0.01, 0.03), Vector3(0.08, 0.08, 0.01), Color("7ac87a"), 0, 0.4)
			for x: float in [-0.03, 0.03]: m.ball(Vector3(x, 0.03, 0.04), Vector3(0.02, 0.02, 0.008), Color.WHITE)
			for y: float in [-0.215, 0.215]: m.box(Vector3(0, y, 0.002), Vector3(0.33, 0.03, 0.054), Color("f0e0b0"))
			m.at().light(Vector3(0, 0.5, 0), Color("ffd890"), 0.5, 1.5)
		"mt_fig":
			m.size = Vector3.ZERO
			figure(m, Vector3.ZERO, o.get("id", "timmy"), 1.25)
			m.light(Vector3(0, 0.6, 0.2), Color("ffd890"), 0.4, 1.3)
		"mt_gift":
			m.size = Vector3(0.5, 0.6, 0.35)
			m.box(Vector3(0, 0.3, 0), Vector3(0.44, 0.6, 0.26), Color("4a7ab8")).box(Vector3(0, 0.3, 0), Vector3(0.07, 0.61, 0.27), Color("e84a5a")).box(Vector3(0, 0.34, 0), Vector3(0.45, 0.07, 0.27), Color("e84a5a"))
			for x: float in [-0.08, 0.08]: m.ball(Vector3(x, 0.66, 0), Vector3(0.08, 0.05, 0.05), Color("e84a5a"))
		"mt_shelf":
			m.size = Vector3(1.1, 1.0, 0.45)
			for i in 2: # two crates, one on the other
				m.box(Vector3(0, 0.03 + i * 0.44, 0), Vector3(1.1, 0.05, 0.42), Props.PINE, 1).box(Vector3(0, 0.24 + i * 0.44, -0.19), Vector3(1.1, 0.4, 0.03), Props.PINE.darkened(0.2), 1)
				for x: float in [-0.54, 0.54]: m.box(Vector3(x, 0.24 + i * 0.44, 0), Vector3(0.04, 0.42, 0.42), Props.PINE.darkened(0.08), 1)
			m.box(Vector3(0, 0.9, 0), Vector3(1.14, 0.05, 0.44), Props.PINE, 1)
			var got: Array = o.get("figs", [])
			for i in got.size(): figure(m, Vector3(-0.39 + (i % 4) * 0.26, 0.055 + (0.44 if i < 4 else 0.0), 0.06), got[i], 0.85)
			m.at(Vector3(-0.3, 0.94, 0.02), Vector3(0, 12, 0)).box(Vector3(0, 0.03, 0), Vector3(0.36, 0.06, 0.3), Color("6a2a34")).box(Vector3(0, 0.065, 0), Vector3(0.2, 0.006, 0.1), Color("f0d890")).at()
			if o.get("cup", false): m.cyl(Vector3(0.03, 0.93, 0.08), 0.05, 0.05, 0.12, Color("f0ece0")).box(Vector3(0.03, 0.99, 0.13), Vector3(0.05, 0.03, 0.005), Color("3a8a4a")).box(Vector3(0.095, 0.99, 0.08), Vector3(0.03, 0.07, 0.015), Color("f0ece0"))
			var vex := int(o.get("vex", 0))
			if vex == 1:
				m.box(Vector3(0.28, 1.18, -0.02), Vector3(0.36, 0.5, 0.2), Color("2a3a7a")).box(Vector3(0.28, 1.14, 0.082), Vector3(0.26, 0.32, 0.006), Color("a8d8e8"), 0, 0.5).say(Vector3(0.28, 1.36, 0.09), Vector3.ZERO, "VEX", 0.11, Color("ffd040"), "title")
				m.box(Vector3(0.28, 1.1, 0.088), Vector3(0.1, 0.16, 0.006), Color("c83a4a")).ball(Vector3(0.28, 1.22, 0.088), Vector3(0.04, 0.045, 0.006), Color("e0b090"))
			elif vex == 2:
				m.box(Vector3(0.28, 1.21, -0.02), Vector3(0.44, 0.58, 0.28), Color("b48d5c")).box(Vector3(0.28, 1.21, 0.122), Vector3(0.08, 0.58, 0.004), Color("d8c8a0")).say(Vector3(0.28, 1.28, 0.13), Vector3.ZERO, "NO.", 0.16, Color("a83a32"), "hand")
			m.light(Vector3(0, 1.4, 0.6), Color("ffd8a0"), 0.6, 2.2)
		_: return false
	return true

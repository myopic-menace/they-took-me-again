class_name ShQuick
extends RefCounted
## The smaller stores downtown. Each has somebody in it and one thing to come back for, and there's no job to do in any of them.
## What they share with the bigger ones is in shops.gd, and what's standing in them is in sh_props3.gd.
## In the shops' box: ta_n pockets, an_ {what: right}, cr_ {card: times}, mt_ {bed: true}, pw_ how many have gone home, ar_n cans,
## ct_ the one on the shelf, ct_n how many have sold, bu_n solved, po_n delivered, la_n loads watched. <store>_next is when there's more.

const NAMES := {"Winona": "c8a0c8", "Irma": "f8d880", "Tilda": "d8a878", "Ramona": "b898e8", "Roscoe": "e8887a", "Quincy": "a8b8c8", "Edith": "a8b878", "Mabel": "ffa0b8", "Juno": "80c0f0", "Mr. Fenn": "a0d8c8", "Bruno": "f0a080", "Odessa": "90a8e0"}
const LOOKS := {
	"Winona": {"skin": "5a3a2c", "hair": "b4b0ac", "hair_style": "messy", "top": "6a3a5a", "sleeves": "f0ece0", "legs": "2a2a34", "tie": "e8d040", "tall": 1.04},
	"Irma": {"skin": "ecc8b0", "hair": "e0dce0", "hair_style": "curlers", "top": "e8c860", "pat": 16, "legs": "8a7a6a", "jowl": 0.7, "tall": 0.84},
	"Tilda": {"skin": "f0ccb0", "hair": "a8441e", "hair_style": "neck", "top": "7a5a40", "pat": 13, "legs": "4a4038", "glasses": "8a6a3a", "tall": 0.98},
	"Ramona": {"skin": "c09070", "hair": "2a1e28", "hair_style": "waves", "top": "6a4a9a", "legs": "3a2a4a", "tall": 1.0},
	"Roscoe": {"skin": "e0a088", "hair": "6a3820", "hair_style": "short", "beard": "full", "top": "b8303a", "legs": "3a3a44", "tie": "e8c040", "hat": "crown", "belly": 0.6, "jowl": 1.0, "tall": 1.1},
	"Quincy": {"skin": "7a5040", "hair": "2a2024", "hair_style": "none", "top": "8a8f98", "legs": "6a6f78", "tie": "3a4a6a", "tall": 1.02},
	"Edith": {"skin": "ecc8b0", "hair": "f0f0f0", "hair_style": "messy", "top": "5a6a3a", "pat": 14, "legs": "4a5030", "wide": 1.12, "tall": 0.82},
	"Mabel": {"skin": "f4c8b0", "hair": "dca03c", "hair_style": "curl", "top": "4a7ac0", "sleeves": "f8f0f0", "legs": "4a7ac0", "belly": 0.4, "jowl": 0.3, "tall": 0.95},
	"Juno": {"skin": "6a4434", "hair": "201a1e", "hair_style": "locs", "top": "3a6a9a", "legs": "2a2e3a", "badge": true, "tall": 1.0},
	"Mr. Fenn": {"skin": "ecccb8", "hair_style": "messy", "top": "f4f4f0", "legs": "4a4a50", "tie": "8a3a3a", "tall": 1.05, "hair": "b0aca6"},
	"Bruno": {"skin": "c89470", "hair": "1e1a1c", "hair_style": "short", "beard": "tache", "top": "c8483a", "apron": "f4f0e8", "legs": "3a3a44", "belly": 0.5, "wide": 1.1, "hat": "boater", "jowl": 0.4, "tall": 1.03},
	"Odessa": {"skin": "5e3c2e", "hair": "a8a4a0", "hair_style": "messy", "top": "4a6090", "legs": "2a3450", "badge": true, "glasses": "c8a040", "tall": 0.97}}
const MEDALS := {"sh_pocket": ["Deep Pockets", "Six new pockets. I'm not carrying anything else. I'm just carrying it in more places.", "Have six pockets sewn into the coat at Let It Out."],
	"sh_what": ["What It's For", "Ten things, and I knew what every one of them was for. Nobody's going to need me to. I'm READY, though.", "Work out what all ten things are at Old News."],
	"sh_cards": ["The Whole Deck", "I've had every card there is. The future's got nothing LEFT on me.", "Turn over all twelve cards at Vibes Unlimited."],
	"sh_beds": ["Lying In State", "Six beds in one afternoon. I've slept in none of them. I've got notes.", "Try every bed at Down For The Count."],
	"sh_home": ["Gone Home", "Everything on that shelf had somebody missing it. The shelf's empty. It's a very nice empty.", "Send all six things on the shelf at Second Thoughts back to whoever misses them."],
	"sh_cans": ["No Label Needed", "Ten cans. Nobody knew. I went in first, with a spoon.", "Open ten cans with no labels from Leftover War."],
	"sh_lineup": ["The Usual Sausages", "Eight cases closed, and no parking. That's how it's DONE, Sheriff.", "Settle eight arguments at Prime Suspects."],
	"sh_mail": ["Sort Of Addressed", "Every one of them got where it was going. People KNOW where things should go. They just can't spell it.", "Work out where all eight letters go at the post office."]}
const FACTS := ["Pockets used to be separate. You tied them on. People carried their pockets around in their HANDS, thinking, \"There must be a better way.\"", "Dryers run hot, and then they don't, and then they do. I've known people like that. One. He's upstairs, on Saturdays.",
	"A butcher can tell what an animal had for breakfast. A detective has to ask.", "Every bed store's having its last sale. They've been closing since before I was born.",
	["@Winona", "She can tell how tall you are by the way you come in. She wrote mine down. She rounded up."], ["@Quincy", "He's got the saddest shop in town, and he says it's the most hopeful. Everybody who comes in is planning to come back."], ["@Edith", "She was a cook in the Army for thirty years. She can say \"seconds?\" so that you stand up straight."],
	["@Mr. Fenn", "He's got a very quiet voice for the things that don't matter."], ["@Juno", "She rides to work backward on Fridays. It's to see if anybody's looking. I was."]]


static func medal(id: String) -> bool:
	match id:
		"sh_pocket": return Shops.num("ta_n") >= Tailor.POCKETS.size()
		"sh_what": return Shops.sub("an_").size() >= Antiques.WHAT.size()
		"sh_cards": return Shops.sub("cr_").size() >= Cards.DECK.size()
		"sh_beds": return Shops.sub("mt_").size() >= Beds.BEDS.size()
		"sh_home": return Shops.num("pw_") >= Pawn.SHELF.size()
		"sh_cans": return Shops.num("ar_n") >= Surplus.CANS.size()
		"sh_lineup": return Shops.num("bu_n") >= 8
		"sh_mail": return Shops.num("po_n") >= Mail.LETTERS.size()
	return false


static func left() -> Array:
	return [["Pockets in the coat", Shops.num("ta_n"), Tailor.POCKETS.size(), "Winona, at Let It Out.", "There's a tailor in town."], ["Old things worked out", Shops.sub("an_").size(), Antiques.WHAT.size(), "The table at Old News.", "There's an antique store in town."],
		["Cards turned over", Shops.sub("cr_").size(), Cards.DECK.size(), "The table at Vibes Unlimited.", "There's a crystal shop in town."], ["Beds tried", Shops.sub("mt_").size(), Beds.BEDS.size(), "Down For The Count. Any bed he hasn't been on.", "There's a mattress store in town."],
		["Things sent home", Shops.num("pw_"), Pawn.SHELF.size(), "The shelf by the window at Second Thoughts.", "There's a pawn shop in town."], ["Cans with no label", mini(Shops.num("ar_n"), Surplus.CANS.size()), Surplus.CANS.size(), "The pile at Leftover War.", "There's an army surplus store in town."],
		["Arguments settled", mini(Shops.num("bu_n"), 8), 8, "The case at Prime Suspects.", "There's a butcher in town."], ["Letters worked out", Shops.num("po_n"), Mail.LETTERS.size(), "The drawer at the post office.", "There's a post office downtown."]]


## What every one of them has, even if there's nothing to say about it.
class Small extends RefCounted:
	static func job() -> ShJob: return null
	static func inside(_p: Place, _x: int, _z: int) -> void: pass
	static func uses(_s: Story, _id: String) -> bool: return false
	static func test(_s: Story, _bad: Callable) -> void: pass


# ================================================================ Let It Out
class Tailor extends Small:
	const INFO := {"name": "Let It Out", "sign": "LET IT OUT", "wide": 5.2, "who": "Winona", "hours": [9, 17, "\"MEASURE TWICE. KNOCK ONCE.\""], "stands": [7.6, 2.0, 0],
		"wall": "7a4a6a", "trim": "e8d8b0", "ink": "4a2a40", "floor": "8a6a50", "paint": "d8c0c8", "paint_p": 8, "glow": "ffe8d8", "roof": "3a2a34",
		"shut": "Shut. There's a man in there with no head, in a very good jacket. I think he's the manager.", "poor": "You are $%d short. I am precise about everything.",
		"verbs": {"sh_mirror": "Have a pocket put in", "sh_dummy": "Look at the man with no head"}}
	const HELLO := [["Winona", "Thirty-six sleeve. Don't move."], ["Norb", "I only came in to look."], ["Winona", "Everyone who comes in to look has a loose button. Yours is the third one down."], ["Norb", "How long has it been like that?"], ["Winona", "Since a year ago October."]]
	const TALK := [[["Norb", "Can you make a coat bigger?"], ["Winona", "I can let it out one inch. After that, it's a tent."], ["Norb", "What's wrong with a tent?"], ["Winona", "The sleeves."]], [["Winona", "A man wanted his wedding suit to fit again. I offered to alter the suit. He said he would alter himself."], ["Norb", "Did he?"], ["Winona", "I altered the suit. He thinks he did it."]],
		[["Norb", "What's the hardest thing you've ever sewn?"], ["Winona", "A parachute. The customer was in a hurry."]], [["Winona", "That is a good coat. Whose was it?"], ["Norb", "It's mine."], ["Winona", "The left cuff was turned by hand. Twice. Somebody looks after you."], ["Norb", "...That'd be my mother."], ["Winona", "She drops a stitch on the corners. Tell her nobody else would notice."]]]
	## [what it's for, what he says]
	const POCKETS := [["receipts", "A pocket for receipts. I can prove where I've been. Nobody's asked. When they do, I'll be there all afternoon."], ["the other pocket's list", "There's a list in this one, of what's in the other one. If I lose the list, I'll know which pocket to blame."],
		["something flat", "It's a flat pocket. I don't own anything flat. I'm going to start."], ["string", "It's only for string. It's got a little hole, and the string comes OUT of it. I'm a dispenser."],
		["nothing at all", "It's empty. It's staying empty. If somebody searches me, that's the one that'll make them think."], ["a hand", "It's just for my hand. It's flannel. She put it in for free, and then she charged me for the thread. I'm still working it out."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_mirror", x + 2.2, z + 0.5, 0, {}, Shops.u("sh_mirror", "The mirror"))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "6a3a5a", "till": 1, "wood": 1})
		p.put("sh_dummy", x + 1.0, z + 4.6, 60, {}, Shops.u("sh_dummy", "A man with no head"))
		p.put("sh_bolts", x + 7.6, z + 0.3, 0, {}, Shops.u("sh_bolts", "Cloth", "Forty kinds of gray. She says there's forty-one.").merged({"reach": 3.2}, true))
		p.put("rug", x + 3.6, z + 4.4, 0, {"c": "8a5a7a"}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		if id == "sh_dummy":
			g.bark(Fresh.of(["He's got pins in him, and he's never complained. I'd have written a letter.", "It's a forty two regular. I'd like to be a regular anything.", "I turned him to face the window. He'd been looking at a wall."]))
			return true
		if id != "sh_mirror": return false
		var n := Shops.num("ta_n")
		if n >= POCKETS.size():
			g.bark(Fresh.of(["There's no room for another one. I'm at capacity.", "I look the same from outside. That's a professional."]))
			return true
		if await Shops.pick(g, ["Winona", "I can put a pocket in that lining. This one would be for %s. Five dollars." % POCKETS[n][0]], ["Stand still for it: $5"], "(It's fine as it is)") < 0: return true
		if await Shops.short(s, "ta", 5): return true
		Shops.add("ta_n")
		Sound.play("rustle")
		await g.talk([["Winona", ["Done. You may breathe.", "Done. You twitched. I sewed around it.", "Done. That one is on the bias. You won't know what that means.", "Done. Watch the hole. It's on purpose.", "Done. I have never charged for less.", "Done. Hands get cold. That's all that is."][n]], ["Norb", POCKETS[n][1]]])
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		s.right = 0
		for i in POCKETS.size() + 1: await uses(s, "sh_mirror")
		if not ShQuick.medal("sh_pocket"): bad.call("six pockets, and no medal")


# ================================================================ Spin Cycle
class Laundry extends Small:
	const INFO := {"name": "Spin Cycle", "sign": "SPIN CYCLE", "wide": 5.2, "who": "Irma", "hours": [6, 22, "\"LAST WASH AT 9. I MEAN IT, RUSSELL.\""], "stands": [8.4, 2.0, 0],
		"wall": "8ac0c8", "brick": 9, "trim": "e8c040", "ink": "3a3a2a", "floor": "d0d8d8", "floor_p": 5, "paint": "e8ecd8", "glow": "f0ffff", "light": "e8f8ff", "roof": "4a6a70",
		"shut": "Shut. One of them's still going around in there. Somebody's going to come back to a very clean surprise.", "poor": "You're $%d short, honey. I'd cover you, but then I'd have to cover Russell.",
		"verbs": {"sh_washers": "Watch a load go around: $1"}}
	const HELLO := [["Irma", "Sit anywhere, honey. Not there. That's Russell's."], ["Norb", "There's nobody in it."], ["Irma", "He'll be back. He's got a load in."], ["Norb", "When did he put it in?"], ["Irma", "August."]]
	const TALK := [[["Irma", "You learn a lot about folks from their laundry. I don't repeat it."], ["Norb", "That's very professional."], ["Irma", "Somebody on Butter Street owns forty-one napkins."], ["Norb", "..."], ["Irma", "That's not repeating. That's arithmetic."]],
		[["Norb", "Where do the socks go?"], ["Irma", "Behind number four. I moved it once. There was a whole other person back there, from the ankles down."]], [["Irma", "My husband and I met at that dryer. He'd taken my towels out. They were still damp."], ["Norb", "That's terrible."], ["Irma", "Thirty-eight years I let him make it up to me."]],
		[["Irma", "Does your mother still do yours?"], ["Norb", "We've got a system."], ["Irma", "Does the system fold?"], ["Norb", "...The system folds."]]]
	const SHOWS := ["It's towels. White ones. They're all in it together, and then one goes pink. I won't say who did it. It was the sock.", "It's one sneaker. Just the one. It goes up. It comes down. You find yourself hoping it'll make it THIS time.", "It's somebody's whole bedroom. The sheet's in charge. The pillowcases do what they're told.",
		"It's jeans. It's very slow. It's more of an art film.", "There's a red sweater in there with a blanket. They went around forever. At the end, they were both a little smaller. That's marriage.", "It stopped. That's the end. It just stops. You sit there. You think about your own life, and then it buzzes."]

	static func inside(p: Place, x: int, z: int) -> void:
		for i in 5: p.put("washer", x + 1.0 + i * 0.95, z + 0.6, 0, {}, {} if i != 2 else Shops.u("sh_washers", "The washers", "", 2.4))
		p.put("bar", x + 8.4, z + 3.0, 0, {"w": 1.8, "c": "e8c040", "till": 1})
		p.put("sh_dryers", x + 0.5, z + 4.6, 90, {}, Shops.u("sh_dryers", "The dryers", "Number three's got a note on it. \"HOT.\" That's the whole review."))
		p.put("sh_socks", x + 7.2, z + 0.12, 0, {}, Shops.u("sh_socks", "The sock board", "", 3.4).merged({"free": true}))
		for i in 3: p.put("chair", x + 3.4 + i * 0.9, z + 4.4, 180)

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		if id == "sh_socks":
			if await WvSocks.use(s, id): return true
			g.bark(Fresh.of(["\"SINGLE SOCKS.\" There's thirty of them, pinned up by the toe. It's a very quiet kind of DATING service.", "There's a green one with a hole. The card says \"GOOD LISTENER\".", "Two of these match. They're on opposite ends of the board. I moved one over. I didn't make a speech."]))
			return true
		if id != "sh_washers": return false
		if await Shops.short(s, "la", 1): return true
		var n := Shops.add("la_n") - 1
		Sound.play("hum")
		G.nerve = 1.0
		g.bark(SHOWS[n % SHOWS.size()])
		G.save()
		return true

	static func test(s: Story, _bad: Callable) -> void:
		for i in SHOWS.size() + 1: await uses(s, "sh_washers")


# ================================================================ Old News
class Antiques extends Small:
	const INFO := {"name": "Old News", "sign": "OLD NEWS", "wide": 4.6, "who": "Tilda", "hours": [10, 18, "\"BUILT IN 1908. SO WAS THE HEATING.\""], "stands": [7.6, 2.0, 0],
		"wall": "7a6a4a", "trim": "6a2a2a", "floor": "6a4a34", "paint": "a89870", "paint_p": 8, "glow": "ffe0a0", "light": "ffe0a8", "roof": "3a3428",
		"shut": "Shut. Everything in there's a hundred years old, and it's still got a curfew.", "poor": "You're $%d short. I could show you something older and worse.",
		"verbs": {"sh_whatsit": "Work out what something's for"}}
	const HELLO := [["Tilda", "Quick. Before you think about it. What's this?"], ["Norb", "It's a spoon."], ["Tilda", "What KIND of spoon?"], ["Norb", "..."], ["Tilda", "Me neither. It's been on my desk since March, and it's ruining my life."]]
	const TALK := [[["Tilda", "People ask what a thing's worth. They never ask what it was for."], ["Norb", "What's it worth?"], ["Tilda", "See, that was a trick, and you walked right into it."]], [["Norb", "What's the newest thing in here?"], ["Tilda", "The price tags. And some of those are from my uncle."]],
		[["Tilda", "I found a letter in a desk last month. Sealed. Seventy years old."], ["Norb", "What did it say?"], ["Tilda", "I didn't open it. It's not addressed to me."], ["Norb", "How do you sleep?"], ["Tilda", "Badly."]], [["Norb", "Do you ever sell something and miss it?"], ["Tilda", "There was a chair. I drive past it sometimes. They've put a plant on it."]]]
	## [what it looks like, three things it might be for (the first one's true), what he says when he's got it]
	const WHAT := [
		["It's wood. It's the shape of a mushroom. It's very smooth on top.", ["Holding a sock while you mend it", "Teaching children about mushrooms", "Knocking on a very small door"], "You put it in the sock, and then there's a FOOT in there. A wooden one. So the sock doesn't know."],
		["It's a teacup. It's got a little shelf inside, right under the rim.", ["Keeping a mustache dry", "Keeping a cookie warm", "Measuring half a cup"], "It's a mustache guard. They had a whole different set of problems, and they SOLVED them."],
		["It's a hook on a handle, about as long as a pencil. There's nothing sharp about it.", ["Doing up the buttons on a boot", "Getting pickles out of a jar", "Pulling a tooth, politely"], "Twenty buttons on every boot. You'd start on Monday and leave the house on Thursday."],
		["It's like a pair of scissors that doesn't cut. The ends are flat, and they open when you squeeze.", ["Stretching the fingers of a glove", "Turning over a small fish", "Holding a stamp"], "It's for gloves. Somebody had tight gloves, and they didn't buy bigger ones. They built a machine."],
		["It's a tin with holes in the lid, like for pepper. There's sand in it.", ["Drying the ink on a letter", "Making a tiny beach", "Feeding canaries"], "You'd shake sand on your writing. That's why old letters are so gritty. I thought that was the tone."],
		["It's a brass cone on the end of a long, thin handle.", ["Putting out a candle", "Listening through a wall", "A hat for a goat"], "You put the cone on, and the light goes out. You don't blow. Blowing's for birthdays."],
		["It's a glass bottle with a hole in the bottom. It stands on three little feet.", ["Catching flies", "Catching rain", "Growing one onion"], "They fly UP into it. They never think to go back down. I know people like that."],
		["It's a wooden paddle with a picture of a bird carved in it. The bird's backward.", ["Pressing a picture into cookies", "Signing for a package", "Fanning a duke"], "The bird comes out the right way around on the cookie. So the paddle's the secret, and the cookie's the message."],
		["It's an iron bar, set in a block of stone. It was by somebody's front door.", ["Scraping mud off your boots", "Tying up a boat", "Winning an argument"], "Boot scraper. Mother'd put in five of those. She'd have a scraper for the scraper."],
		["It's a long pole, with a little pan on the end, and a lid. The pan's copper.", ["Warming up a bed", "Frying an egg from across the room", "Scooping up a frog"], "You put hot coals in it, and you put it in your bed. On purpose. Those people weren't afraid of anything."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_whatsit", x + 3.4, z + 4.2, 0, {}, Shops.u("sh_whatsit", "The table of whatever these are"))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "6a2a2a", "till": 1, "wood": 1})
		p.put("sh_dresser", x + 2.4, z + 0.5, 0, {}, Shops.u("sh_dresser", "A hutch", "It's full of plates nobody was ever allowed to use. They've WAITED a hundred years. They look nervous."))
		p.put("sh_gramo", x + 0.6, z + 4.4, 90, {}, Shops.u("sh_gramo", "A phonograph", "It's got a horn, a crank and one record. It's a man laughing. It's four minutes long."))
		p.put("rug", x + 3.4, z + 4.4, 0, {"c": "8a3a34", "w": 3.4, "d": 2.2}, {"free": true})
		p.put("sh_chairs", x + 8.6, z + 6.5, 200, {}, Shops.u("sh_chairs", "Chairs, on chairs", "They've stacked the chairs on chairs. If you went to the top, you'd be sitting on history."))

	static func uses(s: Story, id: String) -> bool:
		if id != "sh_whatsit": return false
		var g := s.g
		var had := Shops.sub("an_")
		if had.size() >= WHAT.size():
			await g.talk([["Tilda", "You've done the whole table. I sat in one of the chairs. We're not allowed to sit in the chairs."], ["Norb", "What about the spoon?"], ["Tilda", "We don't talk about the spoon."]])
			return true
		if not Shops.rested("an_next", 100.0):
			await g.talk([["Tilda", "Just the one a visit. I've still got to write its tag."]])
			return true
		var i := 0
		while had.has(str(i)): i += 1
		var q: Array = WHAT[i]
		var l: Array = q[1].duplicate()
		var turn := (i * 2 + int(G.seconds) / 100) % 3
		for k in turn: l.append(l.pop_front())
		g.lock()
		await g.say("Tilda", q[0] + " Two dollars if you know what it's for.")
		var k: int = await g.ask(l)
		if k >= 0 and l[k] == q[1][0]:
			had[str(i)] = true
			Sound.play("win", -6.0)
			await g.say("Tilda", ["YES. Thank you. That's been driving me up the wall.", "That's it! Oh, that's it.", "Of course it is. I had it upside down.", "Oh, you're good.", "That's been under my nose since March."][i % 5])
			await g.say("Norb", q[2])
			g.hush()
			Purse.earn(g, 2, "Old News. That's %d of %d worked out." % [had.size(), WHAT.size()])
		else:
			Sound.play("bonk", -8.0)
			await g.say("Tilda", ["I tried that. It isn't that.", "No. I wish. That would be so much better.", "I don't think so. But I'm writing it on the tag.", "That was my husband's guess, too.", "Not quite. It's a very good wrong answer."][(i + k + 3) % 5])
			g.hush()
		g.loose()
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		for go in 200:
			if Shops.sub("an_").size() >= WHAT.size(): break
			Shops.box()["an_next"] = 0
			s.right = go % 3
			await uses(s, "sh_whatsit")
		if not ShQuick.medal("sh_what"): bad.call("ten old things, and no medal")


# ================================================================ Vibes Unlimited
class Cards extends Small:
	const INFO := {"name": "Vibes Unlimited", "sign": "VIBES UNLIMITED", "wide": 6.8, "who": "Ramona", "hours": [12, 23, "\"YOU KNEW THAT.\""], "stands": [7.6, 2.0, 0],
		"wall": "4a3a7a", "trim": "2a8a8a", "floor": "4a3a4a", "floor_p": 4, "paint": "6a5a9a", "glow": "e0c8ff", "light": "e0d0ff", "roof": "2a2240",
		"shut": "Shut. If she was any good, she'd have known I was coming.", "poor": "You're $%d short. I had a feeling.",
		"verbs": {"sh_cards": "Turn over a card: $2", "sh_rocks": "Hold a rock", "sh_ball": "Look in the ball"}}
	const HELLO := [["Ramona", "Hi. Before you ask, no, I can't."], ["Norb", "Can't what?"], ["Ramona", "Any of it. I do it for the rent. I'm very good at the voice."], ["Norb", "But the cards are real."], ["Ramona", "They're printed in Dayton."], ["Norb", "...That's where I'd print them. If they were real."]]
	const TALK := [[["Ramona", "A lady asked if her husband would ever change. I said, \"The cards see a new shirt.\""], ["Norb", "And?"], ["Ramona", "She bought him a shirt. They're very happy."]], [["Norb", "What does this crystal do?"], ["Ramona", "Four ninety-nine."], ["Norb", "What does it do to the energy?"], ["Ramona", "It sits on it."]],
		[["Ramona", "I took one of those tests, for being psychic. I got exactly what you'd get by guessing."], ["Norb", "Exactly?"], ["Ramona", "To the decimal."], ["Norb", "What are the odds of that?"], ["Ramona", "...Don't do this to me."]], [["Ramona", "You believe in everything else. Why do you squint at my cards?"], ["Norb", "I need evidence."], ["Ramona", "You have a map with yarn on it."], ["Norb", "That's yarn BETWEEN evidence."]]]
	## [the card, what she says it means, what he says]
	const DECK := [["The Mailbox", "News is coming. It's mostly coupons.", "I got a coupon on Monday. How far ahead can these things see?"], ["The Two Chairs", "One of them's for you.", "Who's the other one for? ...I'll keep it free."], ["The Fool, With A Map", "You're on a journey, and you're holding it upside down.", "I turned it over. It's still me. He's got my coat."], ["The Closed Door", "It's a pull.", "I've been pushing. For years. This card's worth more than two dollars."],
		["The Patient Dog", "Somebody's waiting for you to get home.", "He's a cat. Otherwise, that's very good."], ["The Six Lamps", "You left something on.", "...I've got to call my mother."], ["The King Of Sandwiches", "You'll have what you want. Then you'll want chips.", "How did it KNOW about the chips?"], ["The Moon, Winking", "Somebody knows something.", "I knew it. Wait. Is it me? Do I know it?"],
		["The Long Road", "It's a long road.", "She didn't even turn it over to look. She knew."], ["The Small Umbrella", "You're ready for a very small problem.", "I'm ready for a very BIG one. I've been neglecting the small ones."], ["The Laughing Stone", "It's a rock with a face. I don't know. I didn't draw them.", "I do. He's heard it before."], ["The Empty Frame", "It's a mirror, if you hold it right.", "There's a man in a hat. He looks tired. He looks like he's getting somewhere, though."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_cards", x + 3.4, z + 4.2, 0, {}, Shops.u("sh_cards", "The table"))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "2a8a8a", "till": 1})
		p.put("sh_rocks", x + 2.4, z + 0.5, 0, {}, Shops.u("sh_rocks", "Rocks, in order of feelings"))
		p.put("sh_ball", x + 0.7, z + 4.4, 90, {}, Shops.u("sh_ball", "The ball"))
		p.put("sh_drapes", x + 6.6, z + 0.12, 0, {}, {"free": true})
		p.put("rug", x + 3.4, z + 4.4, 0, {"c": "5a3a8a", "w": 3.4, "d": 2.4}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		match id:
			"sh_rocks": g.bark(Fresh.of(["\"FOR CALM.\" I held it. I was calm. Then I thought about being calm, and it wore off.", "\"FOR COURAGE.\" It's got a price on the bottom. That's when you NEED it.", "This one doesn't say what it's for. It's just a rock. It's my favorite."]))
			"sh_ball": g.bark(Fresh.of(["I can see a man. He's upside down, and his nose is enormous. He looks worried about me.", "It's cloudy. It's cloudy OUTSIDE, too. That's two for two.", "\"MADE OF GLASS. KEEP OUT OF THE SUN.\" So the FUTURE'S flammable."]))
			"sh_cards":
				if not Shops.rested("cr_next", 60.0):
					await g.talk([["Ramona", "Give them a minute. They need shuffling, and I need coffee."]])
					return true
				if await Shops.pick(g, ["Ramona", "\"The veil is thin tonight.\" That's the voice. Two dollars."], ["Turn one over: $2"], "(The veil's fine where it is)") < 0:
					Shops.box()["cr_next"] = 0
					return true
				if await Shops.short(s, "cr", 2):
					Shops.box()["cr_next"] = 0
					return true
				var had := Shops.sub("cr_")
				var l := range(DECK.size()).filter(func(i: int) -> bool: return not had.has(str(i)))
				var i: int = l.pick_random() if not l.is_empty() else randi() % DECK.size()
				had[str(i)] = int(had.get(str(i), 0)) + 1
				G.nerve = 1.0
				Sound.play("chime", -6.0)
				g.ui.toast(DECK[i][0], "%d of %d cards." % [had.size(), DECK.size()], Color("b898e8"))
				await g.talk([["Ramona", DECK[i][1]], ["Norb", DECK[i][2]]])
				G.save()
			_: return false
		return true

	static func test(s: Story, bad: Callable) -> void:
		s.right = 0
		for i in DECK.size() + 1:
			Shops.box()["cr_next"] = 0
			await uses(s, "sh_cards")
		if not ShQuick.medal("sh_cards"): bad.call("twelve cards, and no medal")


# ================================================================ Down For The Count
class Beds extends Small:
	const INFO := {"name": "Down For The Count", "sign": "DOWN FOR THE COUNT", "wide": 8.0, "who": "Roscoe", "hours": [10, 21, "\"WE'LL LEAVE A LIGHT ON.\""], "stands": [8.4, 2.0, 0],
		"wall": "8a8aa8", "trim": "b8303a", "floor": "a09890", "floor_p": 4, "paint": "c8c8dc", "glow": "ffe0e0", "light": "f8f4ff", "roof": "4a4a5a",
		"shut": "Shut. The Count's gone home to his own bed. I'd like to know which one.", "poor": "You're $%d short, my good man.",
		"verbs": {"sh_bed0": "Lie down", "sh_bed1": "Lie down", "sh_bed2": "Lie down", "sh_bed3": "Lie down", "sh_bed4": "Lie down", "sh_bed5": "Lie down"}}
	const HELLO := [["Roscoe", "WELCOME, welcome, to DOWN FOR THE COUNT."], ["Norb", "You've got a crown on. Are you a king?"], ["Roscoe", "There's a King out on Route 9. There's a Queen next door to him. They took the good ones."], ["Norb", "So you're..."], ["Roscoe", "I'm the Count. I've got four hundred pillows, and I know where every one of them is."], ["Norb", "Do I bow?"], ["Roscoe", "You lie down. That's the great thing about it."]]
	const TALK := [[["Norb", "Is it hard, being next in line after the king?"], ["Roscoe", "He's got a jingle. I've got a jingle. Mine's just the word \"mattress\", sung twice."], ["Norb", "Sing it."], ["Roscoe", "Not while I'm working."]], [["Roscoe", "Hundred nights, free trial. If you don't love it, bring it back."], ["Norb", "What do you do with the ones that come back?"], ["Roscoe", "I've never had one fit through the door twice."]],
		[["Roscoe", "Between you and me, I sleep on a couch."], ["Norb", "Why?"], ["Roscoe", "You work at an ice cream place, you stop wanting ice cream."], ["Norb", "I wouldn't."], ["Roscoe", "No. I can see that about you."]], [["Roscoe", "A couple came in, married fifty years. They each lay down on a different one. Then they looked at each other."], ["Norb", "And?"], ["Roscoe", "Two singles, and a very small table for between."]]]
	## [name, what he says lying on it]
	const BEDS := [["The Commoner", "It's a mattress. I can feel the floor through it. I can feel OHIO through it."], ["The Duke", "It knew where my shoulders were. I never told it."], ["The Slab", "\"EXTRA FIRM.\" I lay down, and it lay down on me. We parted as equals."],
		["The Cloud", "I've gone in. I can't see the store. Tell my mother I was comfortable."], ["The Adjustable", "I pushed a button. My feet went up. I pushed the other one. EVERYTHING went up. I've been a letter V. Roscoe came and got me."], ["The Archduke", "It's so wide. I rolled over, and I was still on it. I rolled over again. I met nobody."]]

	static func inside(p: Place, x: int, z: int) -> void:
		for i in 6: p.put("sh_bed", x + 1.3 + (i % 3) * 2.05, z + 1.3 + (i / 3) * 3.6, 0, {"n": i}, Shops.u("sh_bed%d" % i, BEDS[i][0]))
		p.put("bar", x + 8.4, z + 3.0, 0, {"w": 1.8, "c": "b8303a", "till": 1})
		p.put("poster", x + 8.2, z + 0.1, 0, {"c": "f0d040", "tc": "a82020", "t": "ONE,\nTWO,\nZZZ", "px": 0.24}, Shops.u("sh_final", "A sign", "\"ONE, TWO, ZZZ.\" That's his whole advertising campaign. I read it twice, and I had to lean on something.", 3.4).merged({"free": true}))

	static func uses(s: Story, id: String) -> bool:
		if not id.begins_with("sh_bed") or id.length() != 7: return false
		var i := int(id.right(1))
		var had := Shops.sub("mt_")
		var fresh := not had.has(str(i))
		had[str(i)] = true
		G.nerve = 1.0
		Sound.play("rustle")
		if fresh: s.g.ui.toast(BEDS[i][0], "%d of %d beds." % [had.size(), BEDS.size()], Color("e8887a"))
		s.g.bark(BEDS[i][1])
		if had.size() == BEDS.size() and fresh: await s.g.talk([["Roscoe", "That's every bed in the store! What'll it be?"], ["Norb", "I've got one at home."], ["Roscoe", "Everybody's got one at home."], ["Norb", "It's got a dent. The dent's exactly me."], ["Roscoe", "...Well, I can't sell against that."]])
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		for i in 6: await uses(s, "sh_bed%d" % i)
		if not ShQuick.medal("sh_beds"): bad.call("six beds, and no medal")


# ================================================================ Second Thoughts
class Pawn extends Small:
	const INFO := {"name": "Second Thoughts", "sign": "SECOND THOUGHTS", "wide": 7.0, "who": "Quincy", "hours": [9, 19, "\"I'LL HOLD IT FOR YOU.\""], "stands": [7.6, 2.0, 0],
		"wall": "5a5a4a", "trim": "c8a030", "ink": "2a2a20", "floor": "6a6058", "floor_p": 5, "paint": "9a9a88", "glow": "ffe8a0", "roof": "34342c",
		"shut": "Shut. There's a trumpet in the window, looking out.", "poor": "That's $%d short, my friend. It'll be here. I'll make sure it's here.",
		"verbs": {"sh_shelf": "Send something home"}}
	const HELLO := [["Quincy", "Take your time, my friend. Nobody's ever in a good mood when they come in here."], ["Norb", "I'm in a FINE mood."], ["Quincy", "Then you're buying."], ["Norb", "What's on that shelf by the window?"], ["Quincy", "Those aren't for sale. Not to most people. Those are the ones I think about."]]
	const TALK := [[["Quincy", "Man brings in his trumpet every January, and buys it back every March."], ["Norb", "What happens in February?"], ["Quincy", "His neighbors send me a card."]], [["Norb", "What's the strangest thing anybody's brought in?"], ["Quincy", "A door."], ["Norb", "To what?"], ["Quincy", "He was locked out. He was making a point."]],
		[["Quincy", "My wife says I'm bad at this business."], ["Norb", "Are you?"], ["Quincy", "I lend money to people who'll come back, on things I'd hate to sell. I'm terrible at it."]], [["Norb", "Have you ever kept anything?"], ["Quincy", "A watch. It was my own. I pawned it to open the place. Been meaning to buy it back."]]]
	## [what it is, the tag, what it costs, the note that comes back]
	const SHELF := [["A clarinet", "It's a schoolgirl's. Her dad brought it in for the electric bill. She waited in the car.", 6, "THANK YOU. I PLAYED IT AT THE WINDOW SO THE WHOLE STREET COULD SAY THANK YOU TOO. MR. LOWELL SAYS HE'S FINE NOW."], ["A bowling trophy", "Third place, 1988. He said it was only brass. He came back twice to look at it.", 6, "I TOLD MY WIFE I'D FOUND IT IN THE GARAGE. SHE SAID, \"THAT'S LUCKY.\" SHE'D ALREADY DUSTED THE SPOT."],
		["A pair of ice skates", "She's eighty. She said she wouldn't be needing them. She'd just had them sharpened.", 8, "I WENT ONCE AROUND THE POND, VERY SLOWLY, AT SIX IN THE MORNING. NOBODY SAW. I THOUGHT SOMEBODY SHOULD KNOW."], ["A chess set", "One of the knights is a salt shaker. Two brothers. They aren't speaking.", 8, "HE CALLED ME ABOUT THE SALT SHAKER. WE'RE ON MOVE FOURTEEN. HE STILL CHEATS."],
		["A camera", "There's a roll of film in it. He wouldn't say what of. He couldn't look at it.", 10, "IT WAS THE DOG. IT WAS ALL THE DOG. THIRTY-SIX PICTURES OF A VERY GOOD DOG. THANK YOU."], ["A music box", "It plays half of something. A young fella. He was going to propose with it.", 10, "SHE SAID YES. SHE'D HAVE SAID YES WITHOUT IT. BUT SHE SAID IT TWICE."]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_shelf", x + 0.45, z + 4.2, 90, {}, Shops.u("sh_shelf", "The shelf he thinks about"))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.8, "c": "4a4a3a", "till": 1})
		p.put("sh_pawned", x + 2.8, z + 0.4, 0, {}, Shops.u("sh_pawned", "Everything else", "Six drills, four violins and a rowing machine. It's the story of somebody's whole January.").merged({"reach": 2.6}, true))
		p.put("sh_glass", x + 3.6, z + 4.4, 0, {}, Shops.u("sh_glass", "Rings and watches", "There's a watch in here that's still set for somebody's lunch."))

	static func uses(s: Story, id: String) -> bool:
		if id != "sh_shelf": return false
		var g := s.g
		var n := Shops.num("pw_")
		var note := Shops.num("pw_read") # one behind: they need a day to write back
		if note < n:
			if not Shops.rested("pw_next", 200.0):
				g.bark(Fresh.of(["It's in the mail. It'll be THERE by now. It's got further today than I have.", "Quincy says they'll write. He says they always do. He's bought a frame."]))
				return true
			Shops.add("pw_read")
			Sound.play("rustle")
			await g.talk([["Quincy", "You've got something. It came with the %s's compliments." % (SHELF[note][0] as String).trim_prefix("A pair of ").trim_prefix("A ").to_lower()], ["A note", "\"%s\"" % SHELF[note][3]], ["Norb", ["At the window. So the whole street could hear it.", "She'd DUSTED it.", "Six in the morning. On her own.", "Fourteen moves. That's a conversation.", "Thirty-six. That's the right number.", "Twice. ...I'd like a minute."][note]]])
			G.save()
			return true
		if n >= SHELF.size():
			g.bark(Fresh.of(["It's an empty shelf. Quincy won't put anything on it. He says it's full.", "He's framed all six. They're over the register. He looks at them when it's slow."]))
			return true
		var q: Array = SHELF[n]
		if await Shops.pick(g, ["Quincy", "%s. %s Cover what I lent, and I'll mail it back tonight." % [q[0], q[1]]], ["Send it home: $%d" % q[2]], "(Not today)") < 0: return true
		if await Shops.short(s, "pw", q[2]): return true
		Shops.add("pw_")
		Shops.box()["pw_next"] = int(G.seconds) + 200
		Sound.play("item")
		await g.talk([["Quincy", "I won't say who it was from."], ["Norb", ["Say it was from the town.", "Say it fell off the shelf. In their direction.", "Say you had a clerical error. People love those.", "Don't say anything. Just put the salt shaker on top.", "Say somebody thought they'd want it.", "Say good luck. ...That's all. Just good luck."][n]]])
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		s.right = 0
		for i in SHELF.size() * 2 + 1:
			Shops.box()["pw_next"] = 0
			await uses(s, "sh_shelf")
		if not ShQuick.medal("sh_home"): bad.call("six things sent home, and no medal")


# ================================================================ Leftover War
class Surplus extends Small:
	const INFO := {"name": "Leftover War", "sign": "LEFTOVER WAR", "wide": 5.8, "who": "Edith", "hours": [6, 16, "\"IF YOU'RE ON TIME, YOU'RE LATE.\""], "stands": [7.6, 2.0, 0],
		"wall": "5a6040", "trim": "3a3a2a", "floor": "706850", "paint": "8a8c68", "glow": "f0f0c0", "roof": "34382a",
		"shut": "Shut. There's a light on, and it's moving. I think she does patrols.", "poor": "You are $%d short, private.",
		"verbs": {"sh_cans": "Buy a can with no label: $1", "sh_tent": "Look in the tent"}}
	const HELLO := [["Edith", "Shoulders."], ["Norb", "...What about them?"], ["Edith", "Better. What do you need?"], ["Norb", "I'm preparing for something."], ["Edith", "Good. What?"], ["Norb", "I don't know yet."], ["Edith", "Then you'll want socks. It's nearly always socks."]]
	const TALK := [[["Norb", "What do I wear if I don't want to be seen?"], ["Edith", "A clipboard."]], [["Edith", "I fed four hundred men, three times a day, out of two pots."], ["Norb", "What was in the pots?"], ["Edith", "One was coffee."], ["Norb", "What was the other one?"], ["Edith", "We had a vote. It was inconclusive."]],
		[["Norb", "What's the most useful thing in here?"], ["Edith", "A second blanket."], ["Norb", "What's the first one for?"], ["Edith", "Whoever's next to you."]], [["Edith", "Whose canteen is that? It's not regulation."], ["Norb", "It's got a cat on it. It was a gift."], ["Edith", "Then it's regulation."]]]
	const CANS := ["Peaches. PEACHES! I shouted it. Edith said, \"At ease.\"", "Beans. It's all right. Somebody has to be beans.", "It's another can. It was inside the first one. I'm leaving the next one for the experts.", "Gravy. Just gravy. Cold. I stood there and went over my choices. They were good.", "It's pudding. In THIS town. They've been hiding it in the army.",
		"Corn. That's coals to Newcastle, around here. Whatever Newcastle is.", "It's crackers. In a can. They'd held up better than I have.", "Fruit salad. I got the cherry. There's only ever one, and I GOT it.", "It's bread. In a can. It's got a crust. It's got a crust on the shape of a can.", "Spaghetti. From before I was born. It's the same age as the moon landing, and it's holding up."]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_cans", x + 3.6, z + 4.4, 0, {}, Shops.u("sh_cans", "A pile of cans"))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "4a5030", "till": 1, "wood": 1})
		p.put("sh_kit", x + 2.6, z + 0.5, 0, {}, Shops.u("sh_kit", "Boots, belts and buckets", "Every boot's got a number, and they're lined up by height. I stood next to them. I was the third boot.").merged({"reach": 2.6}, true))
		p.put("sh_tent", x + 1.3, z + 4.2, 90, {}, Shops.u("sh_tent", "A tent"))
		p.put("poster", x + 7.6, z + 0.1, 0, {"c": "d8d0a0", "tc": "3a4028", "t": "HAVE YOU\nPACKED\nA SPOON?", "px": 0.2}, Shops.u("sh_spoon", "A poster", "\"HAVE YOU PACKED A SPOON?\" ...I have. I've packed TWO.", 3.4).merged({"free": true}))

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		if id == "sh_tent":
			g.bark(Fresh.of(["It sleeps two. It says so. It doesn't say they ENJOYED it.", "I got in. It's very green in there. I could've been anywhere. Edith said, \"I can see your shoes.\"", "I zipped it up behind me. That's the most privacy I've had since the door."]))
			return true
		if id != "sh_cans": return false
		if await Shops.short(s, "ar", 1): return true
		var n := Shops.add("ar_n")
		Sound.play("clunk")
		G.nerve = 1.0
		g.bark(CANS[(n - 1) % CANS.size()])
		if n <= CANS.size(): g.ui.toast("A can", "%d of %d opened." % [n, CANS.size()], Color("a8b878"))
		if n == CANS.size(): await g.talk([["Edith", "Ten cans. No complaints."], ["Norb", "I had one complaint. About the gravy. I kept it to myself."], ["Edith", "I saw your face. You held it together."], ["Edith", "Carry on, corporal."], ["Norb", "...CORPORAL."]])
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		for i in CANS.size() + 1: await uses(s, "sh_cans")
		if not ShQuick.medal("sh_cans"): bad.call("ten cans, and no medal")


# ================================================================ Hot Glue
class Crafts extends Small:
	const INFO := {"name": "Hot Glue", "sign": "HOT GLUE", "wide": 4.6, "who": "Mabel", "hours": [9, 20, "\"CAREFUL, THE DOOR'S STILL WET.\""], "stands": [7.6, 2.0, 0],
		"wall": "e8a8b8", "brick": 9, "trim": "4a7ac0", "floor": "d8c8a8", "paint": "f0e8c0", "glow": "ffd8f0", "light": "fff8e8", "roof": "8a5a6a",
		"shut": "Shut. There's glitter coming under the door.", "poor": "Aw, you're $%d short!",
		"verbs": {"sh_make": "Make something", "sh_yarn": "Look at the yarn"}}
	const HELLO := [["Mabel", "Hi! Did you bring a shoebox?"], ["Norb", "No."], ["Mabel", "That's okay! I've got two hundred."], ["Norb", "What do you do with two hundred shoeboxes?"], ["Mabel", "I haven't had the idea yet! But when it comes, oh boy."]]
	const TALK := [[["Mabel", "Somebody returned a glue gun. She said it was too sticky!"], ["Norb", "What did you say?"], ["Mabel", "I said, \"Would you put that in writing?\" I've got it on the wall. I made a frame."]], [["Norb", "Is there anything you can't fix with glue?"], ["Mabel", "My sister's wedding."], ["Mabel", "I got pretty close, though."]],
		[["Mabel", "I put googly eyes on the register, and now I feel bad when I shut it."], ["Norb", "What's it called?"], ["Mabel", "I'm not naming it. I can't get attached. It's got a warranty."]], [["Norb", "Do you sell yarn by the mile? It's for a project. There's a map."], ["Mabel", "Ooh! What does it show?"], ["Norb", "Everything."], ["Mabel", "What color's everything?"], ["Norb", "...Red."], ["Mabel", "Classic."]]]
	const BODY := ["An egg carton", "A sock", "A pine cone", "Half a tennis ball"]
	const FACE := ["Two googly eyes", "One very big googly eye", "A button, thinking", "A mustache"]
	const HAT := ["A bottle cap", "A tiny scarf", "A lot of glitter", "Antennas"]
	const CALLED := ["The Mayor", "Little Dennis", "The Inspector", "Somebody's Uncle", "Moon Man", "Duchess Of Nowhere", "Mr. Saturday Night", "The Understudy", "Big Philip", "Nobody You Know"]
	const SOLD := ["A lady bought it for her dentist. She said it had his expression.", "A boy traded me a whole dollar and a really good rock. You get the dollar.", "Somebody put it back twice, and then came in again at closing time.", "A man said, \"What is it?\" I said, \"That's up to you.\" He got quiet, and he bought it.", "Two people wanted it! They had to do rock, paper, scissors."]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_make", x + 3.6, z + 4.4, 0, {}, Shops.u("sh_make", "The making table"))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "e88aa0", "till": 1})
		p.put("sh_yarn", x + 2.6, z + 0.4, 0, {}, Shops.u("sh_yarn", "Yarn").merged({"reach": 2.6}, true))
		p.put("sh_boxes2", x + 0.6, z + 4.6, 90, {}, Shops.u("sh_boxes2", "Shoeboxes", "Two hundred shoeboxes, all empty. It's the start of something. Or it's the END of something with a lot of shoes."))
		p.put("rug", x + 3.6, z + 4.6, 0, {"c": "80b8d8", "w": 3.2, "d": 2.2}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		if id == "sh_yarn":
			g.bark(Fresh.of(["They've got SEVEN reds. I've been using one red. I didn't know I was allowed options.", "\"SAGE.\" \"MOSS.\" \"FERN.\" They're all the same green. Somebody got paid for that."]))
			return true
		if id != "sh_make": return false
		var it := Shops.sub("ct_")
		if it.has("name"):
			if not Shops.rested("ct_next", 240.0):
				g.bark("\"%s.\" It's on the counter, with a price on it. I made that. It's got a PRICE on it." % it.name)
				return true
			var n := Shops.add("ct_n")
			var pay := 3 + n % 4
			var called: String = it.name
			it.clear()
			await g.talk([["Mabel", "Guess what sold! \"%s\"!" % called], ["Mabel", SOLD[(n - 1) % SOLD.size()]], ["Norb", ["I'm in a collection.", "I hope they've got a good shelf.", "It's out there now. On its own."][n % 3]]])
			Purse.earn(g, pay, "Hot Glue. That's %d of his out in the world." % n)
			G.save()
			return true
		g.lock()
		await g.say("Mabel", ["Okay! Start with a body.", "Back to work! What's it made of?", "Ooh, what'll it be this time?"][Shops.num("ct_n") % 3])
		var a := clampi(await g.ask(BODY), 0, 3)
		await g.say("Mabel", ["Now it needs to look at you.", "Give it a face!", "How does it feel about things?"][Shops.num("ct_n") % 3])
		var b := clampi(await g.ask(FACE), 0, 3)
		await g.say("Mabel", "And the finishing touch!")
		var c := clampi(await g.ask(HAT), 0, 3)
		var called: String = CALLED[(a * 7 + b * 3 + c + Shops.num("ct_n")) % CALLED.size()]
		Sound.play("item")
		await g.say("Norb", "%s. %s. %s. ...It's looking at me like it knows." % [BODY[a], FACE[b], HAT[c]] if b < 2 else "%s. %s. %s. It's got more dignity than most people." % [BODY[a], FACE[b], HAT[c]])
		await g.say("Mabel", "I'm calling it \"%s\", and I'm putting it right by the register!" % called)
		g.hush()
		g.loose()
		it.name = called
		Shops.box()["ct_next"] = int(G.seconds) + 240
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		for i in 8:
			s.right = i % 4
			Shops.box()["ct_next"] = 0
			await uses(s, "sh_make")
		if Shops.num("ct_n") != 4: bad.call("they didn't sell what he made")


# ================================================================ Spoke Too Soon
class Bikes extends Small:
	const INFO := {"name": "Spoke Too Soon", "sign": "SPOKE TOO SOON", "wide": 6.6, "who": "Juno", "hours": [8, 18, "\"RING BELL. ANY BELL.\""], "stands": [7.6, 2.0, 0],
		"wall": "4a7a9a", "trim": "e8e4d8", "ink": "2a4a60", "floor": "908880", "floor_p": 5, "paint": "c8d4d8", "glow": "e0f4ff", "light": "f0f8ff", "roof": "2a3a48",
		"shut": "Shut. There's thirty wheels in there, and not one of them's going anywhere.", "poor": "That's $%d short. No rush. It's not like they've got engines.",
		"verbs": {"sh_bells": "Ring a bell", "sh_rack": "Look at the bicycles"}}
	const HELLO := [["Juno", "Hey. Helmet?"], ["Norb", "It's a hat."], ["Juno", "What's it rated for?"], ["Norb", "Compliments."], ["Juno", "...Okay, I'm keeping that."]]
	const TALK := [[["Juno", "Guy came in, said his bike was making a noise. I rode it around. Nothing."], ["Norb", "What was it?"], ["Juno", "He hums."]], [["Norb", "Can you ride one with no hands?"], ["Juno", "Yep."], ["Norb", "With no feet?"], ["Juno", "Downhill."]],
		[["Juno", "I fixed up a tandem last week. Only one of the seats was worn."], ["Norb", "That's the saddest thing I've ever heard."], ["Juno", "They'd been swapping. They wanted it to be fair, and they'd bought a new seat. It's fine. You're fine."]], [["Norb", "How far do you think somebody could go on one of these?"], ["Juno", "Farther than they think. It's coming back that gets you."]]]
	const BELLS := [["Ding.", 1.0, "It's a bell. It says, \"Excuse me.\" That's all it says. That's all ANYBODY needs."], ["Ding ding.", 1.35, "That one says it twice. That's a bell with a grievance."], ["Dong.", 0.6, "That's too big for a bicycle. That's a bell that wants a church."], ["Tink.", 1.8, "It was so small. I said, \"After you.\""], ["...", 0.0, "Nothing came out. Juno looked up anyway. She said, \"Who's there?\""]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.6, "c": "3a5a78", "till": 1})
		p.put("sh_parts", x + 3.6, z + 4.4, 0, {}, Shops.u("bi_counter", "Things for a bicycle", "Streamers, horns, and a tiny license plate that says \"TODD\". He's everywhere."))
		p.put("sh_rack", x + 2.6, z + 0.7, 0, {}, Shops.u("sh_rack", "The bicycles").merged({"reach": 2.6}, true))
		p.put("sh_bells", x + 0.3, z + 4.4, 90, {}, Shops.u("sh_bells", "The wall of bells"))
		p.put("sh_wheels", x + 7.4, z + 0.12, 0, {}, {"free": true})

	static func uses(s: Story, id: String) -> bool:
		if id == "sh_rack":
			s.g.bark(Fresh.of(["They're all spoken for. There's a name on every tag. It's like a dance, and I've come late.", "\"21 SPEEDS.\" I've only got the two. There's this one, and there's \"mother's calling\".", "This one's got a basket on the front. For a sandwich. Or a very small passenger."]))
			return true
		if id != "sh_bells": return false
		var q: Array = BELLS[(Shops.add("bi_n") - 1) % BELLS.size()]
		if q[1] > 0.0: Sound.play("ding", -4.0, q[1])
		s.g.bark("%s %s" % [q[0], q[2]])
		return true

	static func test(s: Story, _bad: Callable) -> void:
		for i in 6: await uses(s, "sh_bells")


# ================================================================ Pill Hill Drugs
class Drugs extends Small:
	const INFO := {"name": "Pill Hill Drugs", "sign": "PILL HILL DRUGS", "wide": 6.8, "who": "Mr. Fenn", "hours": [8, 21, "\"PLEASE SPEAK UP. I WILL.\""], "stands": [7.6, 2.0, 0],
		"wall": "d8dcd0", "brick": 9, "trim": "2a7a5a", "floor": "e0e0d8", "floor_p": 5, "paint": "d8ece0", "glow": "d8ffe8", "light": "f0fff8", "roof": "5a6a60",
		"shut": "Shut. There's a cardboard man in the window with a headache. He's had it since spring.", "poor": "That's $%d short, I'm afraid.",
		"verbs": {"sh_cuff": "Put an arm in the machine", "sh_greet": "Read a greeting card"}}
	const HELLO := [["Mr. Fenn", "WELCOME TO PILL HILL. IS IT PERSONAL?"], ["Norb", "...It's cough drops."], ["Mr. Fenn", "COUGH DROPS! AISLE ONE! FOR HIS COUGH!"], ["Norb", "I don't have a cough. I like the HONEY ones."], ["Mr. Fenn", "NO COUGH! HE JUST LIKES THEM!"], ["Mr. Fenn", "(It's all quite confidential.)"]]
	const TALK := [[["Mr. Fenn", "YOUR MOTHER'S PRESCRIPTION IS READY."], ["Norb", "Is she all right?"], ["Mr. Fenn", "(It's a birthday card. She has me hold it, so you won't find it.)"], ["Norb", "...When's my birthday?"]], [["Norb", "What's behind the counter that you can't have out front?"], ["Mr. Fenn", "(My lunch.)"]],
		[["Mr. Fenn", "SIDE EFFECTS MAY INCLUDE A FEELING OF WELL-BEING."], ["Norb", "How do you get rid of that?"], ["Mr. Fenn", "(The bill.)"]], [["Mr. Fenn", "My father had this store. He used to shout everything."], ["Norb", "You don't say."], ["Mr. Fenn", "(I promised myself I'd be different.)"]]]
	const PRESSURE := ["It says I'm calm. Somebody's gotten to the machine.", "It squeezed my arm and let go. That's the longest anybody's held my arm in a year. It says I'm fine.", "\"120 OVER 80.\" Over 80 what? You can't just stop there.", "It says \"PLEASE REMAIN STILL.\" I'm the stillest man in Ohio. I've got references.", "\"NORMAL.\" I asked it to check again."]
	const GREET := ["\"SORRY I FORGOT YOUR BIRTHDAY.\" There's a whole SHELF of those. There's one card that says \"HAPPY BIRTHDAY\".", "\"THINKING OF YOU.\" It doesn't say WHAT they're thinking. That's a threat with a daisy on it.", "\"TO A SPECIAL NEPHEW.\" So there's a REGULAR nephew card somewhere. I bet it's blank.",
		"\"CONGRATULATIONS ON YOUR NEW BOAT.\" They've got four of those. They KNOW something.", "\"GET WELL SOON.\" Under it, there's one that says \"WELL?\"", "It plays a song when you open it. I can't get it to stop. I've put it back. I'm walking away. I'm walking normally."]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_pills", x + 7.4, z + 0.3, 0, {}, Shops.u("sh_pills", "Bottles", "Every one of them says \"DO NOT\" on it somewhere.").merged({"reach": 3.2}, true))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.8, "c": "2a7a5a", "till": 1})
		p.put("sh_cuff", x + 1.0, z + 4.6, 90, {}, Shops.u("sh_cuff", "The arm machine"))
		p.put("sh_greet", x + 3.8, z + 4.4, 0, {}, Shops.u("sh_greet", "Greeting cards"))
		p.put("bigshelf", x + 2.4, z + 1.4, 0, {"w": 3.0}, Shops.u("sh_aisle", "Aisle one", "Cough drops, foot powder and a beach ball. It's a very specific vacation."))

	static func uses(s: Story, id: String) -> bool:
		match id:
			"sh_cuff": s.g.bark(Fresh.of(PRESSURE))
			"sh_greet": s.g.bark(Fresh.of(GREET))
			_: return false
		return true


# ================================================================ Prime Suspects
class Butcher extends Small:
	const INFO := {"name": "Prime Suspects", "sign": "PRIME SUSPECTS", "wide": 6.4, "who": "Bruno", "hours": [8, 18, "\"WE NEVER SLEEP. WE SHUT AT 6.\""], "stands": [6.4, 1.7, 0],
		"wall": "e0d8c8", "trim": "a83030", "floor": "d8d4c8", "floor_p": 5, "paint": "e8e4d8", "glow": "ffd8d0", "roof": "6a4a44",
		"shut": "Shut. The hams are all hanging there in the dark. I'd talk. In the end, I'd talk.", "poor": "You're $%d short, chief.",
		"verbs": {"sh_meat": "Settle an argument"}}
	const HELLO := [["Bruno", "You. In the hat. You ever do detective work?"], ["Norb", "...Who told you?"], ["Bruno", "Nobody. It's the hat. Listen. Every night I read a mystery. Every night I guess the butler. It's never the butler!"], ["Norb", "It's never the butler BECAUSE you'd guess the butler."],
		["Bruno", "See, this. This is what I need. I got customers. They all did it, or nobody did it. You sort it out, there's two bucks in it."]]
	const TALK := [[["Bruno", "I read one where it was the horse."], ["Norb", "Did the horse confess?"], ["Bruno", "He tapped it out. I cried like a baby."]], [["Norb", "What's in the sausage?"], ["Bruno", "You read the last page first, too?"]],
		[["Bruno", "My wife knows who did it by page ten. She won't tell me. She just goes, \"Huh.\""], ["Norb", "That's torture."], ["Bruno", "Thirty years, chief. I married the detective."]], [["Bruno", "You want to know the secret of a good steak?"], ["Norb", "I want to know ALL the secrets."], ["Bruno", "You leave it alone. That's it. That's most of 'em."]]]
	const WHO := ["Mrs. Lindqvist", "Coach Barlow", "The new dentist", "Little Franklin", "Pastor Dunleavy", "The piano tuner"]
	const DID := ["Somebody took the last pork chop, and left a button.", "Somebody's been in the free cheese, with a straw.", "Somebody took number 40 and number 41. So nobody got called.", "Somebody drew a mustache on my poster of the cow.", "Somebody put a fork back in the case. Used.", "Somebody leaned on the bell. For a whole minute."]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_meat", x + 6.4, z + 2.8, 0, {}, Shops.u("sh_meat", "The case"))
		p.put("bar", x + 3.6, z + 2.8, 0, {"w": 2.0, "c": "a83030", "till": 1})
		p.put("sh_hams", x + 6.2, z + 0.2, 0, {}, Shops.u("sh_hams", "The hams", "Seven of them, all lined up. Number four's the one I'd watch.", 4.0).merged({"free": true}))
		p.put("sh_slicer", x + 8.4, z + 5.4, 0, {}, Shops.u("sh_slicer", "The scale", "I put my hat on it. Six ounces. I'd always thought of it as more."))
		p.put("sh_block", x + 1.6, z + 5.4, 0, {}, Shops.u("sh_block", "Bruno's paperbacks", "\"THE COLD CUT.\" \"DEATH AT THE DELI.\" \"IT WAS THE HORSE.\" That one's given it away."))
		p.put("poster", x + 0.1, z + 3.4, 90, {"c": "f0e8d8", "tc": "8a2a2a", "t": "KNOW\nYOUR\nCOW", "px": 0.24}, Shops.u("sh_cow", "A poster of a cow", "She's got dotted lines on her. She looks like she's been told it's a haircut.").merged({"free": true}))

	## Three people, and what each of them says: [who it's about, whether they did it]. How many of them are telling the truth, and who
	## did it. There's only ever one answer.
	static func puzzle() -> Dictionary:
		while true:
			var said: Array = []
			for i in 3: said.append([(i + randi() % 3) % 3, randf() < 0.45])
			if said[0] == said[1] or said[1] == said[2] or said[0] == said[2]: continue
			if range(3).any(func(i: int) -> bool: return said[i] == [i, true]): continue # nobody owns up
			var honest := 1 + randi() % 2
			var fits := range(3).filter(func(who: int) -> bool: return said.filter(func(q: Array) -> bool: return (q[0] == who) == q[1]).size() == honest)
			if fits.size() == 1: return {"said": said, "honest": honest, "it": fits[0]}
		return {}

	static func uses(s: Story, id: String) -> bool:
		if id != "sh_meat": return false
		var g := s.g
		if not Shops.rested("bu_next", 90.0):
			await g.talk([["Bruno", "It's quiet, chief. Too quiet. Come back when somebody's done something."]])
			return true
		var q := puzzle()
		var who := WHO.duplicate()
		who.shuffle()
		g.lock()
		await g.say("Bruno", Fresh.of(DID))
		for i in 3:
			var about: int = q.said[i][0]
			await g.say("Bruno", "%s says, \"%s\"" % [who[i], ("It wasn't me." if about == i else "It was %s." % _mid(who[about])) if q.said[i][1] or about == i else "It wasn't %s." % _mid(who[about])])
		await g.say("Bruno", "And I know this much. %s of them's telling the truth." % "Only one" if q.honest == 1 else "And I know this much. Two of them are telling the truth. The other one's lying.")
		var k: int = await g.ask(who.slice(0, 3))
		if k == q.it:
			Sound.play("win", -6.0)
			var n := Shops.add("bu_n")
			await g.say("Bruno", ["You're a genius. I had the butler.", "That's what my wife said! She said, \"Huh.\"", "I KNEW it. I didn't know it. But now I knew it."][n % 3])
			g.hush()
			Purse.earn(g, 2, "Prime Suspects. That's %d settled." % n)
		else:
			Sound.play("bonk", -8.0)
			await g.say("Bruno", "Can't be. If it was %s, then the numbers don't work. It's %s. Look at it again." % [_mid(who[maxi(k, 0)]), _mid(who[q.it])])
			g.hush()
		g.loose()
		G.save()
		return true

	static func _mid(w: String) -> String: return w.replace("The ", "the ").replace("Little", "little")

	static func test(s: Story, bad: Callable) -> void:
		for i in 60:
			if ShQuick.medal("sh_lineup"): break
			Shops.box()["bu_next"] = 0
			s.right = i % 3
			await uses(s, "sh_meat")
		if not ShQuick.medal("sh_lineup"): bad.call("sixty tries, and eight weren't right")


# ================================================================ The post office
class Mail extends Small:
	const INFO := {"name": "The post office", "sign": "POST OFFICE", "wide": 5.6, "who": "Odessa", "hours": [8, 17, "\"SO DOES THE MAIL.\""], "stands": [7.6, 2.0, 0],
		"wall": "a89a80", "trim": "2a3a6a", "floor": "8a8478", "floor_p": 5, "paint": "d0d4d8", "glow": "e0e8ff", "roof": "4a4a50",
		"shut": "Shut. Everything in there's trying to get to somewhere else.", "poor": "You're $%d short. I can't do half a stamp.",
		"verbs": {"sh_dead": "Look in the drawer", "sh_wanted": "Read the wall"}}
	const HELLO := [["Odessa", "Next."], ["Norb", "There's nobody ELSE here."], ["Odessa", "That's why you're next."], ["Norb", "..."], ["Odessa", "You're the basement. You get a lot of flat packages."], ["Norb", "How do you know that?"], ["Odessa", "Baby, I'm the post office."]]
	const TALK := [[["Norb", "Do you ever read the postcards?"], ["Odessa", "I don't read them. I notice them."], ["Norb", "What's the difference?"], ["Odessa", "About twenty years, federal."]], [["Odessa", "A boy mailed himself to his grandma. He'd put on the right postage and everything."], ["Norb", "What did you do?"], ["Odessa", "She lives across the street. I walked him over. He signed for himself."]],
		[["Norb", "Neither snow, nor rain, nor... what's the rest of it?"], ["Odessa", "Nor Mr. Alvarez's dog."]], [["Odessa", "It's all bills and catalogs now. But every day there's one with handwriting. I put that one on top."], ["Norb", "Every day?"], ["Odessa", "Every single day. Somebody's still doing it."]]]
	## [what's on the envelope, three places it might be for (the first one's right), what he says]
	const LETTERS := [["\"TO THE LADY WHO KNOWS WHAT EVERY DRAWER IS FOR.\"", ["Birdie, at the hardware store", "The library", "Down For The Count"], "She'll never be able to READ it. Somebody'll have to do it for her. ...I'll do it."], ["\"THE HOLE IN ONE. PUDDING FALLS.\"", ["The Hole Truth", "The golf course", "The well"], "We don't have a golf course. It's a donut man. It was right in front of us."],
		["\"I LEFT MY UMBRELLA IN YOUR TOWN IN MARCH. PLEASE SAY HELLO TO IT.\"", ["Second Helpings", "The weather station", "Vibes Unlimited"], "Everything anybody ever left behind goes to Bernadine. It's got a HOOK there. It's fine."], ["\"YOU TOLD ME IT WAS FLAT. YOU WERE RIGHT. P.S. IT'S A TUBA.\"", ["Off Key", "Spoke Too Soon", "Down For The Count"], "It was the P.S. that did it. It's nearly always the P.S."],
		["\"THE NOBLEMAN WITH THE PILLOWS.\"", ["Down For The Count", "City hall", "The bowling alley"], "It's an electric bill. Even COUNTS get them."], ["\"TO WHOEVER LIVES UNDER MRS. PLUNKETT.\"", ["Norb", "The gas company", "Moles"], "That's me. It's a catalog for lamps. How long's it been here?"],
		["\"HE HAS SIXTY CLOCKS AND HE WAS STILL LATE.\"", ["About Time", "The bus station", "The Sheriff"], "It's an invitation. To a wedding. It was LAST week. ...He'll be there by Friday."], ["\"SOMEBODY NICE.\"", ["Odessa", "The church", "Return it to sender"], "She said, \"That can't be right.\" I said, \"It's the only one I was SURE about.\""]]

	static func inside(p: Place, x: int, z: int) -> void:
		p.put("sh_boxwall", x + 2.6, z + 0.3, 0, {}, Shops.u("sh_boxwall", "The boxes", "There's a box for everybody in town. Number 88's got a light on in it. I've knocked. It went out.").merged({"reach": 2.6}, true))
		p.put("bar", x + 7.6, z + 3.0, 0, {"w": 2.8, "c": "2a3a6a", "till": 1, "wood": 1})
		p.put("sh_dead", x + 3.8, z + 4.4, 0, {}, Shops.u("sh_dead", "\"WHO KNOWS\""))
		p.put("sh_wanted", x + 0.1, z + 4.4, 90, {}, Shops.u("sh_wanted", "The wall").merged({"free": true}))
		p.put("sh_scale", x + 1.0, z + 6.6, 180, {}, Shops.u("sh_scale", "Parcels", "That one's ticking. It says \"CLOCK\". That's what I'D write."))

	static func uses(s: Story, id: String) -> bool:
		var g := s.g
		if id == "sh_wanted":
			g.bark(Fresh.of(["\"WANTED: A GOOD HOME FOR A PIANO.\" There's a picture of the piano. It looks innocent.", "\"LOST: ONE MITTEN.\" \"FOUND: ONE MITTEN.\" They're next to each other. I've drawn an arrow.", "\"HAVE YOU SEEN THIS MAN?\" It's a mirror. That's a very good PRANK. ...It's a mirror, isn't it?"]))
			return true
		if id != "sh_dead": return false
		var n := Shops.num("po_n")
		if n >= LETTERS.size():
			g.bark(Fresh.of(["The drawer's empty. Odessa's put a plant in it.", "Nothing. Everybody's gotten their mail."]))
			return true
		if not Shops.rested("po_next", 120.0):
			await g.talk([["Odessa", "That's all for now. They come in when they come in."]])
			return true
		var q: Array = LETTERS[n]
		var l: Array = q[1].duplicate()
		for k in (n * 2 + 1) % 3: l.append(l.pop_front())
		g.lock()
		await g.say("Odessa", "%s No street. No stamp, either, but I let that go. Who's it for?" % q[0])
		var k: int = await g.ask(l)
		if k >= 0 and l[k] == q[1][0]:
			Shops.add("po_n")
			Sound.play("win", -6.0)
			await g.say("Odessa", ["Of course it is.", "Well, look at you.", "Huh. That's it. That's the one."][n % 3] if n < LETTERS.size() - 1 else "...That can't be right.")
			await g.say("Norb", q[2])
			g.hush()
			Purse.earn(g, 2, "The post office. %d of %d delivered." % [n + 1, LETTERS.size()])
		else:
			Sound.play("bonk", -8.0)
			await g.say("Odessa", ["I tried them. It came back with a note. The note says \"NO.\"", "Baby, no. Think about it, and come back.", "That's where I sent the last one. They kept it, and it wasn't theirs."][(n + maxi(k, 0)) % 3])
			g.hush()
		g.loose()
		G.save()
		return true

	static func test(s: Story, bad: Callable) -> void:
		for i in LETTERS.size() * 3 + 1:
			Shops.box()["po_next"] = 0
			s.right = i % 3
			await uses(s, "sh_dead")
		if not ShQuick.medal("sh_mail"): bad.call("eight letters, and no medal")

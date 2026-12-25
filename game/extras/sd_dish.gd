class_name SdDish
extends RefCounted
## Whose Dish Is This? A casserole dish turns up by his mailbox. Everybody it's been to only knows who had it before them, and what
## that lot had in their front yard. So he walks, and he looks at yards. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Which houses it's been to is worked out from the map as it is, so houses can move. Sides.sub("sd_dish"): run [lots], n (how many he's
## found), no (wrong doors since the last one), asked {lot: 1}, put (what he sent it back with), out (where it is these days), gone (when it moved).

const SIDE := {"id": "sd_dish", "n": 1, "any_door": true, "title": "Whose Dish Is This?", "sticker": "dish",
	"lead": "A casserole dish. It says \"PLEASE RETURN TO\", and then it's worn OFF. I've eaten what was in it. So now I'm INVOLVED.",
	"truth": "Twenty-four years, all over town, and nobody ever once sent it back empty. It was Mom's. It isn't now. It's everybody's."}
const VOICE := HsLots.VOICE
const STOPS := 6
const HOME := [12.7, 36.9] # by his own mailbox, and a bit along from it
const FACTS := ["A casserole's the only food that's named after its own FURNITURE.", "Every dish at a potluck goes home with somebody else. That's how they keep TABS.", "You can tell how long a family's lived somewhere by how many of their lids don't FIT."]

## How people put it, for each thing there can be in a yard (HsYards.LIST).
const YARDS := {
	"flamingos": "the ones with all the FLAMINGOS", "boat": "the folks with the BOAT. It's got flowers in it", "pool": "that house with the wading POOL", "tarp": "the fella with the car under a SHEET", "birdhouses": "the one with all the BIRDHOUSES, up a pole",
	"well": "the house with the wishing WELL", "veg": "the vegetable people. There's LABELS", "swan": "the ones with the SWAN. It used to be a tire", "washing": "whoever's always got their LAUNDRY out", "hoop": "the family with the basketball HOOP",
	"mower": "the guy with half a LAWN. He stopped for lunch", "snowman": "the people with a SNOWMAN up. All year", "chess": "the house where the GNOMES play chess", "ants": "the one with a TELESCOPE. It's pointing at the grass", "sale": "the place with too many SIGNS. Ask Don",
	"sandbox": "the ones with a SANDBOX, and all the dinosaurs", "goose": "the lady with the concrete GOOSE. It's got a bonnet", "vanes": "the house with four WEATHER VANES", "bath": "the folks with a BATHTUB out front", "cards": "the ones with the giant CARD game",
	"phone": "the house with a TELEPHONE in the flowerbed", "boots": "the guy with BOOTS sticking out of the leaves", "trampoline": "the ones with the TRAMPOLINE", "kennel": "the people with the very nice DOGHOUSE", "rocks": "the family that's painted themselves on ROCKS",
	"tie": "the house with the SCARECROW. He's in a tie", "rocket": "wherever that kid with the ROCKET lives", "hose": "the ones whose garden HOSE has got eyes"}
## Shorter, for his notes.
const NOTES := {
	"flamingos": "flamingos", "boat": "a boat full of flowers", "pool": "a wading pool", "tarp": "a car under a sheet", "birdhouses": "birdhouses on a pole", "well": "a wishing well", "veg": "vegetables, with labels", "swan": "a swan made of tire", "washing": "laundry on the line",
	"hoop": "a basketball hoop", "mower": "half a mowed lawn", "snowman": "a plastic snowman", "chess": "two gnomes playing chess", "ants": "a telescope", "sale": "far too many signs", "sandbox": "a sandbox and dinosaurs", "goose": "a concrete goose", "vanes": "four weather vanes",
	"bath": "a bathtub", "cards": "a giant card game", "phone": "a telephone on a post", "boots": "boots in a pile of leaves", "trampoline": "a trampoline", "kennel": "a very nice doghouse", "rocks": "painted rocks", "tie": "a scarecrow in a tie", "rocket": "a cardboard rocket", "hose": "a hose with eyes"}

## Behind each door, the last one to have it first. %s is who they had it from.
const DOORS := [
	[[VOICE, "Is that the DISH? Is it EMPTY?"], ["Norb", "...I was testing it."], [VOICE, "Good! That's what it's FOR, hon! We heard you'd been up all week with your aliens. We said, that boy needs FEEDING."], ["Norb", "This was for ME? On PURPOSE?"], [VOICE, "It's not ours, though! It came to us when the car died! We had it from %s!"]],
	[[VOICE, "Shh! They're ASLEEP. Both of them. At the same TIME."], ["Norb", "(Is this your DISH?)"], [VOICE, "(No! It came the week we had the twins! There was macaroni in it! I ate it standing up, and I CRIED!)"], ["Norb", "(Where did it come FROM?)"], [VOICE, "(From %s!)"]],
	[[VOICE, "I know that dish! I broke my leg in 2011! Fell off the roof!"], ["Norb", "What were you DOING up there?"], [VOICE, "Putting up a sign! \"MIND THE ROOF\"!"], [VOICE, "It had tuna in it! I can't STAND tuna! I never told a soul! I had seconds!"], ["Norb", "Who MADE it?"], [VOICE, "Never knew! It was left by %s!"]],
	[[VOICE, "Oh! It's still going AROUND!"], [VOICE, "That was our first night here. We didn't know anybody. We had one chair. We were taking turns in the chair."], [VOICE, "And there was a knock, and nobody there. Only that."], ["Norb", "How'd you find out who it WAS?"], [VOICE, "We gave it a year, and then we asked everybody. It was %s."]],
	[[VOICE, "...I haven't seen that since my Helen went."], [VOICE, "I couldn't cook. I could do toast. It turned up every Thursday that month. Something different in it every time, and always that dish."], ["Norb", "..."], [VOICE, "So I learned one thing. Chili. So I could send it on with something IN it. You don't send a dish back empty, son."], ["Norb", "It's... it's empty NOW."], [VOICE, "Well. You've got till you find her."], ["Norb", "HER?"], [VOICE, "That's all I know! Try %s!"]],
	[[VOICE, "Come up close, dear, where I can see it. Turn it over. ...Well, I never."], [VOICE, "October, 1994. I'd put my back out. I was four days on the kitchen floor. I could see right under the refrigerator."], [VOICE, "And she came in with that. She had her little boy with her. He had a colander on. He told me what the refrigerator was REALLY for. It took an hour."],
		["Norb", "What did he SAY it was for?"], [VOICE, "Listening."], ["Norb", "...He sounds very BRIGHT."], [VOICE, "It was the week his father went out for solder. She had nothing in that house but noodles, and him. And she made supper for ME."], [VOICE, "Her name's on the bottom, dear. Under the tape. It's always been on the bottom."]],
]
const LAST := [["Norb", "There's more tape. It's the old kind. It's gone brown."], ["Norb", "\"B. PLUNKETT.\""], ["Norb", "That's... that's a very common NAME."], ["Norb", "That's my mother's HANDWRITING. That's how she does her K's."], ["Norb", "..."], ["Norb", "I can't give it back empty."]]

## At the wrong door. Each says so in a way of its own, and he's told how near he is.
const NOT_OURS := ["That's not OURS! Ours has a chicken on it!", "Is it full? ...Then it's not for us!", "We had it ONCE! It went off down the street without so much as a goodbye!", "Never seen it! It's a lovely dish! I'd SAY if I had!", "Is it a RAFFLE? What do I win? ...I don't want it!", "No, hon! But you keep GOING!"]
## What he's got out of each, for his notes.
const GOT := ["It was for ME. Because I'd been up all week. Somebody NOTICED.", "They had it when the twins came. There was macaroni in it.", "He broke his leg in 2011. He had seconds, and he HATES tuna.",
	"Their first night in town. One chair. A knock, and nobody there.", "It came every Thursday, the month he lost his wife. You don't send a dish back EMPTY.", "October, 1994. There's a name on the bottom. It's my MOTHER'S."]
## What he sends it back with: [his words, what happens].
const FILL := [
	["My last tender. The GOOD one.", [["Norb", "It's got something in it. It's only the one."], ["Mom", "Is this out of the bag you hide behind the radio?"], ["Norb", "...You KNOW about the bag?"], ["Mom", "I fill the bag, hon."]]],
	["A drawing. It's the refrigerator. LISTENING.", [["Norb", "It's got something in it. I drew it."], ["Mom", "Oh, it's the Hallorans' refrigerator!"], ["Norb", "How'd you know it was THEIRS?"], ["Mom", "It's got the same ears you gave it the first time, sweetie. I've still got that one."]]],
	["A note. \"SOURCE: MY MOTHER.\"", [["Mom", "\"Source.\" Is that good, hon?"], ["Norb", "It's the best one there IS."], ["Mom", "..."], ["Mom", "I'm going to have to sit on the counter a minute."]]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func num(k: String) -> int: return int(sub().get(k, 0))
static func yard_of(p: Place, lot: String) -> String: return p.things.get("hs_y_" + lot, {}).get("yard", "")
static func road(lot: String) -> String: return Streets.ROWS.get(row(lot), ["their street"])[0]
## Which street a lot's on: "Y5" and "y2" are both ends of the same one.
static func row(lot: String) -> String: return lot.left(1).to_lower()


## Every house that's got a door to knock on, and something in the yard that nobody else on that street has.
static func houses(p: Place) -> Array:
	var l: Array = []
	var n := {}
	for id: String in p.things:
		if not id.begins_with("hs_y_"): continue
		var lot := id.trim_prefix("hs_y_")
		var y := yard_of(p, lot)
		n[row(lot) + y] = n.get(row(lot) + y, 0) + 1
		if YARDS.has(y) and p.things.has("hs_k_" + lot) and Streets.LOTS.get(lot, "") == "locked": l.append(lot)
	return l.filter(func(lot: String) -> bool: return n[row(lot) + yard_of(p, lot)] == 1)


static func spot(p: Place, lot: String) -> Vector3: return p.things["hs_k_" + lot].at


## The six it's been to. Each is a fair walk from the one before, the first is the nearest, and no two have the same thing out front.
static func deal(p: Place) -> Array:
	var l := houses(p)
	var from := Vector3(HOME[0], 0, HOME[1])
	var run: Array = []
	var yards: Array = []
	while run.size() < STOPS:
		var best := ""
		var least := INF
		for lot: String in l:
			if lot in run or yard_of(p, lot) in yards: continue
			var far := spot(p, lot).distance_to(from)
			var off := absf(far - (62.0 if run.size() > 0 else 45.0)) + (28.0 if run.size() > 0 and row(run[-1]) == row(lot) else 0.0) + 14.0 * run.filter(func(k: String) -> bool: return row(k) == row(lot)).size()
			if off < least:
				least = off
				best = lot
		if best == "": return []
		run.append(best)
		yards.append(yard_of(p, best))
		from = spot(p, best)
	return run


static func can(p: Place) -> bool: return p.key == "pudding" and deal(p).size() == STOPS


## Where it's been. If the town's been built on since, whoever he hasn't got to yet is picked again.
static func run() -> Array:
	var p: Place = Game.me.place
	if p == null or p.key != "pudding": return sub().get("run", [])
	var had: Array = sub().get("run", [])
	var was: Array = sub().get("yards", [])
	var good := had.size() == STOPS and was.size() == STOPS
	if good:
		for i in range(num("n"), STOPS): good = good and p.things.has("hs_k_" + had[i]) and yard_of(p, had[i]) == was[i]
	if not good:
		var l := deal(p)
		if l.is_empty(): return had
		sub()["run"] = l
		sub()["yards"] = l.map(func(k: String) -> String: return yard_of(p, k))
	return sub().run


static func who(i: int) -> String:
	var l := run()
	if i >= l.size(): return ""
	return "somebody on %s. %s" % [road(l[i]), (YARDS[sub().yards[i]] as String).left(1).to_upper() + (YARDS[sub().yards[i]] as String).substr(1)]


# ================================================================ what's next

static func note() -> Dictionary:
	if num("n") >= STOPS: return {"hint": "It's Mom's. Take it back to her. NOT empty.", "at": "@Mom"}
	var l := run()
	if l.is_empty(): return {"hint": "I've lost the thread. I had it a minute ago."}
	var hint := "Somebody on %s, with %s. Find the yard, and knock." % [road(l[num("n")]), NOTES[sub().yards[num("n")]]]
	var g: Game = Game.me
	if g.place.key == "pudding" and num("no") >= (1 if Settings.level == 0 else 2) and g.norb:
		hint += " I make it %s of here." % Sides.bearing(g.norb.position, spot(g.place, l[num("n")]))
	return {"hint": hint}


static func got() -> Array: return GOT.slice(0, num("n"))


static func verb(id: String) -> String:
	return "Pick it up" if id == "sd_dish" else "Look at the dish" if id == "sd_dishout" else ""


static func wants(id: String) -> bool:
	return id == "sd_dish" or id == "@Mom" and Sides.on(SIDE.id) and num("n") >= STOPS


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	if Sides.at(SIDE.id) == Sides.WAITING and not p.things.has("sd_dish"):
		var at := p.nearest_free(Vector3(HOME[0], 0, HOME[1]))
		p.put("sd_dish", at.x, at.z, 15, {"foil": 1}, {"id": "sd_dish", "name": "A casserole dish", "reach": 1.4, "free": true})
	if Sides.at(SIDE.id) != Sides.DONE: return
	var l := houses(p) # it never stops anywhere for long
	if l.is_empty(): return
	if G.seconds > float(sub().get("gone", -1000.0)) + 900.0 or not p.things.has("hs_k_" + str(sub().get("out", ""))):
		sub()["gone"] = G.seconds
		sub()["out"] = l[(l.find(sub().get("out", "")) + 7) % l.size()]
		p.remove("sd_dishout")
	if p.things.has("sd_dishout"): return
	var q := spot(p, sub().out)
	p.put("sd_dish", q.x + 0.75, q.z + 0.5, -20, {"foil": 1}, {"id": "sd_dishout", "name": "THE dish", "reach": 1.3, "free": true})


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "sd_dishout":
		g.bark(Fresh.of(["It's out again. Somebody in there's having a WEEK.", "There's foil on it. It's lasagna. I didn't LOOK. I leaned.", "It's not my turn. That's all right. That means I'm FINE.", "I straightened the foil. I'm part of the CHAIN.", "There's a dish out. There's a fork, too. Somebody's thought about it."]))
		return true
	if id != "sd_dish": return false
	g.place.remove("sd_dish")
	if Seasons.white(g.place): await g.talk([["Norb", "Something's melted a hole in the snow. It's the exact shape of SUPPER."]])
	await g.talk([["Norb", "It's a casserole. Right next to our own MAILBOX. There's nobody THERE."], ["Norb", "It could be from ANYBODY. There's no NAME on it. ...It's still warm."], ["Norb", "..."], ["Norb", "It was noodles, with the crunchy bits on. I'd just like that WRITTEN DOWN."],
		["Norb", "There's tape on the lid. \"PLEASE RETURN TO\". And the rest's worn off."], ["Norb", "I can't keep it. It said PLEASE."]])
	run()
	Sides.begin(g, SIDE.id)
	await g.talk([["Norb", "There's a card stuck to the bottom. \"FROM ACROSS TOWN. WE'RE ON %s.\"" % road(run()[0]).to_upper()], ["Norb", "And somebody's drawn what's in their yard. It's %s." % NOTES[sub().yards[0]]]])
	return true


# ================================================================ on the doorstep

static func door(s: Story, lot: String) -> bool:
	var g := s.g
	var n := num("n")
	var l := run()
	if n >= STOPS or l.is_empty(): return false
	g.lock()
	Sound.play("thud", -8.0, 1.5)
	await g.wait(0.18)
	Sound.play("thud", -8.0, 1.5)
	await g.wait(0.7)
	g.loose()
	if lot != l[n]:
		if lot in l.slice(0, n): await g.talk([[VOICE, "It's not back AGAIN, is it? Go ON! You're doing fine!"]])
		else:
			if not sub().has("asked"): sub()["asked"] = {}
			if not sub().asked.has(lot): sub()["no"] = num("no") + 1
			sub().asked[lot] = 1
			await g.talk([[VOICE, NOT_OURS[absi(hash(lot)) % NOT_OURS.size()]]] + ([["Norb", "Not this one. I want %s, on %s." % [NOTES[sub().yards[n]], road(l[n])]]] if num("no") % 2 == 1 else []))
		return true
	var lines: Array = []
	for q: Array in DOORS[n]: lines.append([q[0], q[1] % who(n + 1) if "%s" in q[1] else q[1]])
	await g.talk(lines)
	sub()["n"] = n + 1
	sub()["no"] = 0
	sub()["asked"] = {}
	if n + 1 == STOPS:
		Sound.play("paper")
		await g.talk(LAST)
	Sides.found(g, SIDE.id, GOT[n])
	return true


static func chat(s: Story, who_: String) -> Array:
	if who_ != "Mom" or not Sides.on(SIDE.id) or num("n") < STOPS: return []
	return [["Give her the dish", func() -> void: await _home(s)]]


static func _home(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "Mother. I've got something of YOURS."], ["Mom", "What is it, hon?"], ["Mom", "...Oh."], ["Mom", "Well, look at THAT. I did wonder where that got to."], ["Norb", "It's been around the whole TOWN. It's been to everybody. It's been going for twenty-four YEARS."],
		["Norb", "You were... it was the week that... why'd you make supper for somebody ELSE?"], ["Mom", "She'd hurt her back, sweetie."], ["Norb", "But WE didn't have..."], ["Mom", "I know what we didn't have. I'd have only sat and looked at it."], ["Mom", "It's a good dish. It ought to be OUT."]])
	g.lock()
	var i := await g.ask(FILL.map(func(q: Array) -> String: return q[0]))
	g.hush()
	g.loose()
	sub()["put"] = i
	await g.talk(FILL[i][1])
	await g.talk([["Mom", "Now, then. There's a girl on %s who's got the flu, and a deadline." % road(run()[2])], ["Norb", "You're sending it OUT again? I only just got it HOME!"], ["Mom", "That's what it's for, hon. You had some, didn't you?"], ["Norb", "...It had the crunchy bits on."],
		["Mom", "I know. I gave them the recipe."]] + ([["Mom", "Your father asked me where it went, you know. First thing he said. Not \"how are you\". \"Where's the good dish?\""]] if int(G.cases.get("solder", 0)) < 0 else []))
	g.loose()
	Purse.earn(g, 12, "From Mom, for shoe leather. He'd said he didn't want it. She'd put it in his pocket already.")
	sub()["gone"] = G.seconds
	sub()["out"] = run()[2]
	Sides.finish(g, SIDE.id)
	people(g.place)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "sd_dish": return false
	m.size = Vector3(0.6, 0.2, 0.4)
	var blue := Color("5a86a8")
	m.swept(Vector3(0, 0.008, 0), 1.5, 1.3) # it's warm
	m.soft(Vector3(0, 0.1, 0), Vector3(0.56, 0.18, 0.36), 0.06, blue)
	for x: float in [-0.31, 0.31]: m.soft(Vector3(x, 0.15, 0), Vector3(0.12, 0.05, 0.18), 0.02, blue.darkened(0.12))
	for i in 5: m.ball(Vector3(-0.2 + i * 0.1, 0.09, 0.178), Vector3(0.022, 0.03, 0.012), Color("f0e6cc"), 0, 0.0, 4, 6)
	if int(o.get("foil", 0)):
		m.soft(Vector3(0, 0.205, 0), Vector3(0.58, 0.05, 0.38), 0.02, Color("c4ccd2"), 0, 0.12)
		for i in 4: m.box(Vector3(-0.2 + i * 0.13, 0.232, 0.05 - (i % 2) * 0.1), Vector3(0.09, 0.012, 0.02), Color("e2e8ec"), 0, 0.15)
		m.box(Vector3(0.05, 0.238, 0.08), Vector3(0.3, 0.012, 0.1), Color("e8d8a8"), 0, 0.05)
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the dish, " + t)
	for k: String in HsYards.LIST:
		if not YARDS.has(k) or not NOTES.has(k): push_warning("nobody's got a way to describe the %s, so no house with one is asked" % k)
	var s := g.story
	G.extra.erase("sides")
	await g.go("pudding", "porch")
	if not can(g.place):
		if Streets.STAGE >= 1: bad.call("there aren't enough houses for it")
		print("ROBOT the dish has to wait for more houses")
		return
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	if not g.place.things.has("sd_dish"): return bad.call("it isn't there")
	await s.use("sd_dish")
	if not Sides.on(SIDE.id) or g.place.things.has("sd_dish"): bad.call("he can't pick it up")
	var l: Array = run().duplicate()
	var walk := 0.0
	var from := Vector3(HOME[0], 0, HOME[1])
	for i in STOPS:
		if run() != l: bad.call("it's changed its mind about where it's been")
		if road(l[i]) not in note().hint: bad.call("no street in \"%s\"" % note().hint)
		var other: String = houses(g.place).filter(func(k: String) -> bool: return k not in l)[i]
		for k in 2: await s.use("hs_k_" + other)
		if num("n") != i or num("no") != 1: bad.call("a wrong door counted for something: %s" % sub())
		sub()["no"] = 2
		if "steps" not in note().hint: bad.call("he's still lost after two wrong doors")
		g.norb.position = g.place.nearest_free(spot(g.place, l[i]) + Vector3(0, 0, 1))
		if g.norb.position.distance_to(spot(g.place, l[i])) > 1.9: bad.call("he can't get to the door at " + l[i])
		walk += spot(g.place, l[i]).distance_to(from)
		from = spot(g.place, l[i])
		await s.use("hs_k_" + l[i])
		if num("n") != i + 1: bad.call("the right door at %s didn't count" % l[i])
	print("ROBOT the dish goes %s, %d metres of it" % [l, walk])
	if note().get("at", "") != "@Mom" or chat(s, "Mom").size() != 1: bad.call("he can't give it to Mom")
	else: await chat(s, "Mom")[0][1].call()
	if Sides.at(SIDE.id) != Sides.DONE or not g.place.things.has("sd_dishout"): bad.call("it isn't over")
	else: await s.use("sd_dishout")
	for i in FILL.size(): await g.talk(FILL[i][1])
	sub()["gone"] = -5000.0
	var was: String = sub().out
	people(g.place)
	if sub().out == was: bad.call("it's stopped going around")
	# the town's been built on since he began
	sub().merge({"n": 2, "run": ["b1", "zz9", "zz8", "b2", "b3", "b4"], "yards": ["", "", "", "", "", ""]}, true)
	Sides.put(SIDE.id, Sides.ON)
	if run().size() != STOPS or not g.place.things.has("hs_k_" + run()[2]): bad.call("he's sent to a house that isn't there")
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")

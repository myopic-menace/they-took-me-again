extends RefCounted
class_name NewTown
## A new town each game. One number, picked when a new story starts, settles what's in every drawer, where the hats are,
## what Mom's chart charges for things, and which cases turn up first. Who's hiding what is in secrets.gd, from the same number.
## Extras.box("newtown"): seed. A save from before this hasn't got one, and its town stays exactly as it was.

## He says one of these the first time he's out in a town he hasn't got the measure of.
const FEEL := ["Something's different. They've MOVED things. They think I won't notice.", "Same streets. Same faces. Different DRAWERS. I can feel it.", "It's a normal day. That's the first thing that's wrong with it.", "Everybody's smiling. In a different ORDER.",
	"The town's hiding something. It's hiding it somewhere NEW.", "I had a dream that all the hats swapped places. I woke up, and I had a hat on."]


static func box() -> Dictionary: return Extras.box("newtown")


## This town's number, or nothing for the one everybody had before.
static func number() -> int: return int(G.extra.get("newtown", {}).get("seed", 0))


## A new story. The town's own life (astir.gd) goes by the same number.
static func begin(n := 0) -> void:
	if n == 0: n = randi_range(1, 999999)
	box()["seed"] = n
	Extras.box("astir")["seed"] = n


## Always the same answer for the same thing in the same town.
static func roll(what: String) -> int: return absi(("%s#%d" % [what, number()]).hash())


## The same things are always in the same places, until it's a different town.
static func drawer(what: String) -> int: return what.hash() if number() == 0 else roll(what)


## Now and then there's something in a drawer that's got no business being there.
static func stray(what: String) -> bool: return number() != 0 and roll("stray" + what) % 6 == 0


## What a thing on Mom's chart costs here. The same prices, on different things. Food's always one, and something's always a bargain.
static func price(id: String) -> int:
	var was: int = Chores.reward(id)[2]
	if number() == 0 or Chores.reward(id)[4] == "food": return was
	var l: Array = Chores.REWARDS.filter(func(r: Array) -> bool: return r[4] != "food")
	var costs: Array = l.map(func(r: Array) -> int: return r[2])
	var order: Array = l.map(func(r: Array) -> String: return r[0])
	order.sort_custom(func(a: String, b: String) -> bool: return roll("price" + a) < roll("price" + b))
	var i := order.find(id)
	return 1 if i == 0 else costs[i]


## Cases turn up in a different order: a small one can come a couple of dozen places later.
static func order(was: int, id: String) -> int: return was if number() == 0 else was + roll("order" + id) % 24


static func tick(g: Game, _dt: float) -> void:
	if number() == 0 or box().has("felt") or G.place != "pudding" or not G.did("files") or g.story.now.has("aside"): return
	box()["felt"] = true
	g.bark(FEEL[number() % FEEL.size()])


static func robot(g: Game) -> void:
	await g.go("pudding", "square")
	var p := g.place
	var was: Variant = G.extra.get("newtown")
	G.extra.erase("newtown")
	var boxes: Array = p.things.keys().filter(func(id: String) -> bool: return p.things[id].has("kind") and Loot.KINDS.has(p.things[id].kind))
	var old := {}
	for id: String in boxes: old[id] = Loot.inside(p, id)
	var same := RandomNumberGenerator.new()
	for id: String in boxes: # it's the town he knows
		same.seed = ("%s/%s" % [p.key, id]).hash()
		if NewTown.drawer("%s/%s" % [p.key, id]) != ("%s/%s" % [p.key, id]).hash(): push_error("ROBOT FAILED his old town moved")
	if NewTown.price("wizard") != 3 or NewTown.order(14, "gator") != 14: push_error("ROBOT FAILED his old town's prices moved")
	var towns := {}
	for n in 40:
		begin(1000 + n)
		var moved := 0
		var hats := 0
		for id: String in boxes:
			var l := Loot.inside(p, id)
			if l != Loot.inside(p, id): push_error("ROBOT FAILED a drawer changed its mind")
			if l != old[id]: moved += 1
			hats += l.filter(func(k: String) -> bool: return not Loot.words(k).is_empty()).size()
		if moved < boxes.size() / 2: push_error("ROBOT FAILED only %d of %d drawers are new" % [moved, boxes.size()])
		for h: Array in Loot.HATS:
			if (h[3] as String).get_slice(":", 0) == p.key and Loot.where(p, h) not in boxes: push_error("ROBOT FAILED %s is nowhere" % h[0])
		towns[str(boxes.map(func(id: String) -> Array: return Loot.inside(p, id)))] = hats
		var costs: Array = Chores.REWARDS.map(func(r: Array) -> int: return NewTown.price(r[0]))
		if costs.min() < 1 or costs.max() > 4 or costs.count(1) != 2: push_error("ROBOT FAILED prices %s" % [costs])
	if towns.size() != 40 or towns.values().any(func(h: int) -> bool: return h != towns.values()[0]): push_error("ROBOT FAILED %d towns, with hats %s" % [towns.size(), towns.values()])
	if was == null: G.extra.erase("newtown")
	else: G.extra["newtown"] = was
	print("40 towns, %d drawers, and no two the same" % boxes.size())

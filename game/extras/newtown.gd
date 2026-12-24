extends RefCounted
class_name NewTown
## A new town each game. One number, picked when a new story starts, settles what's in every drawer, where the hats are,
## what Mom's chart charges for things, and which cases turn up first. Who's hiding what is in secrets.gd, from the same number.
## Extras.box("newtown"): seed. A save from before this hasn't got one, and its town stays exactly as it was.

## He says one of these the first time he's out in a town he hasn't got the measure of.
const FEEL := ["Something's different. They've MOVED things. They think I won't notice.", "Same streets. Same faces. Different DRAWERS. I can feel it.", "It's a normal day. That's the first thing that's wrong with it.", "Everybody's smiling. In a different ORDER.",
	"The town's hiding something. It's hiding it somewhere NEW.", "I had a dream that all the hats swapped places. I woke up, and I had a hat on."]
## Or one of these, if it's the only game there's ever been, and there's nothing for it to be different from.
const FIRST := ["Upstairs. It's got WINDOWS. Anybody could look out of one and see something.", "It's very BRIGHT up here. I don't know how she stands it.", "It's a normal day. That's the first thing that's wrong with it."]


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


## Where each sort of thing is sure to be. Everywhere else it's up to chance, and chance leaves things out.
const SURE := {"kitchen": ["pudding"], "clothes": ["basement", "lake", "pudding"], "paper": ["pudding"], "garage": ["farm", "pudding"], "trash": ["basement", "fair", "pudding"], "couch": ["pudding"], "junk": ["mall", "pudding", "basement"], "shop": ["pudding", "east"],
	"alien": ["ship"], "moon": ["moon"], "bureau": ["bunker"], "woods": ["lake"], "below": ["under"]}
## What there is to go through in those, so that a thing's only sent where there's somewhere it would really be. The robot says if this is out of date.
const HOLDS := {"basement": ["pizza", "cans", "clothes", "boxes"], "pudding": ["bin", "armchair", "couch", "stove", "sink", "fridge", "filing", "shelf", "mailbox", "bigshelf", "desk", "bed", "workbench", "booth", "counter", "bags", "crate", "boxes"],
	"farm": ["hay", "trough", "mailbox"], "mall": ["bin", "couch", "gifts", "showbed", "desk"], "lake": ["picnic", "stove", "bunk"], "fair": ["bin", "picnic", "hay", "counter", "armchair"]}

static var _sure := {} # place: {drawer: [things]}, for the town it was worked out for


## What's got to be in this drawer, so that every last thing's in this town somewhere.
static func sure(p: Place, id: String) -> Array:
	if _sure.get("town") != number() or not is_same(_sure.get("save"), G.extra): _sure = {"town": number(), "save": G.extra}
	if not _sure.has(p.key):
		var out := {}
		var dealt := {}
		for sort: String in Loot.WHERE:
			var l: Array = []
			for k: String in Loot.WHERE[sort]:
				if not dealt.has(k):
					dealt[k] = 1
					l.append(k)
			var at: Array = SURE[sort]
			if p.key not in at: continue
			l.sort_custom(func(a: String, b: String) -> bool: return roll("sure" + a) < roll("sure" + b))
			var all: Array = p.things.keys().filter(func(x: String) -> bool: return x.begins_with("x_") and Loot.KINDS.has(p.things[x].get("kind", "")))
			all.sort()
			for j in l.size():
				if _town_for(l[j], sort, at, j) != p.key: continue
				var room := func(x: String) -> bool: return out.get(x, []).size() < 4 and l[j] in Loot.pool(p, x) # somewhere it would really be
				var mine: Array = all.filter(func(x: String) -> bool: return Loot.sort(p, x) == sort and room.call(x))
				if mine.is_empty(): mine = all.filter(room)
				if mine.is_empty(): mine = all.duplicate()
				if not G.finds.has(l[j]) and mine.any(func(x: String) -> bool: return Loot.full(p, x)): # not in one he's already been through
					mine = mine.filter(func(x: String) -> bool: return Loot.full(p, x))
				mine.sort_custom(func(a: String, b: String) -> bool: return out.get(a, []).size() < out.get(b, []).size() or out.get(a, []).size() == out.get(b, []).size() and roll("deal" + a) < roll("deal" + b))
				out.get_or_add(mine[0], []).append(l[j])
		_sure[p.key] = out
	return _sure[p.key].get(id, [])


## Which of those places a thing is dealt to: they take turns, but not if there's nowhere there for it.
static func _town_for(what: String, sort: String, at: Array, turn: int) -> String:
	for i in at.size():
		var key: String = at[(turn + i) % at.size()]
		if sort == "shop" or not HOLDS.has(key) or HOLDS[key].any(func(k: String) -> bool: return Loot.KINDS[k] == sort and what in Loot.ONLY.get(k, Loot.WHERE[sort])): return key
	return at[turn % at.size()]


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
	var l: Array = FEEL if Saves.all("story").size() > 1 or Plus.on() else FIRST
	g.bark(l[number() % l.size()])


static func robot(g: Game) -> void:
	await _all_there(g)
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
	begin(777) # an old save, with half the drawers open already: a hat he hasn't got is never in one of those
	var looked := G.looked.duplicate()
	var owned := G.owned.duplicate()
	G.owned.clear()
	for i in boxes.size():
		if i % 2 == 0: G.looked["got_%s_%s" % [p.key, boxes[i]]] = 1
	for h: Array in Loot.HATS:
		if (h[3] as String).get_slice(":", 0) == p.key and not Loot.full(p, Loot.where(p, h)): push_error("ROBOT FAILED %s is in a drawer he's emptied" % h[0])
	G.looked = looked
	G.owned = owned
	if was == null: G.extra.erase("newtown")
	else: G.extra["newtown"] = was
	print("40 towns, %d drawers, and no two the same" % boxes.size())


## Whichever town it is, every last thing is in a drawer somewhere.
static func _all_there(g: Game) -> void:
	var was: Variant = G.extra.get("newtown")
	var ps: Array = ["basement", "pudding", "farm", "east", "mall", "hill", "bunker", "lake", "fair", "under", "con", "ship", "home", "moon", "zib"].map(func(k: String) -> Place: return g.get_place(k))
	var short := {}
	var odd := {}
	for n in 60:
		begin(2000 + n)
		var got := {}
		for p: Place in ps:
			for id: String in p.things:
				if p.things[id].has("kind") and Loot.KINDS.has(p.things[id].kind):
					var l := Loot.inside(p, id)
					if l.any(func(k: String) -> bool: return Loot.FINDS.has(k) and k not in Loot.pool(p, id)): odd[id] = l
					if l.size() > 5: push_error("ROBOT FAILED %d things in one drawer: %s %s" % [l.size(), p.key, id])
					for k: String in l: got[k] = 1
		for k: String in Loot.FINDS:
			if not got.has(k): short[k] = int(short.get(k, 0)) + 1
	if not short.is_empty(): push_error("ROBOT FAILED not in every town: %s" % [short])
	if not odd.is_empty(): push_error("ROBOT FAILED things that don't belong where they are: %s" % [odd])
	if "--count" in OS.get_cmdline_user_args():
		for p: Place in ps:
			var c := {}
			for id: String in p.things:
				if p.things[id].has("kind"): c[Loot.KINDS.get(p.things[id].kind, "?")] = int(c.get(Loot.KINDS.get(p.things[id].kind, "?"), 0)) + 1
			print("COUNT ", p.key, c)
	if was == null: G.extra.erase("newtown")
	else: G.extra["newtown"] = was

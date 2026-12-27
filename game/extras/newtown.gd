extends RefCounted
class_name NewTown
## A new town each game. One number, picked when a new story starts, settles what's in every drawer, where the hats are,
## what Mom's chart charges for things, and which cases turn up first. Who's hiding what is in secrets.gd, from the same number.
## Extras.box("newtown"): seed. A save from before this hasn't got one, and its town stays exactly as it was.

## He says one of these the first time he's out in a town he hasn't got the measure of.
const FEEL := ["Something's different. They've MOVED things. They think I won't notice.", "Same streets. Same faces. Different drawers. I can feel it.", "It's a normal day. That's the first thing that's wrong with it.", "Everybody's smiling. In a different order.",
	"The town's hiding something. It's hiding it somewhere new.", "I had a dream that all the hats swapped places. I woke up, and I had a hat on."]
## Or one of these, if it's the only game there's ever been, and there's nothing for it to be different from.
const FIRST := ["Nice and quiet. That's how they want it.", "Two people said hello. They didn't even know each other. Supposedly.", "It's a normal day. That's the first thing that's wrong with it."]

const FACTS := ["Most drawers are empty. The other ones are the ones they WANT you to open.", "The average house has got nineteen drawers and one battery. The battery's always dead.", "An empty box isn't empty. It's got a box's worth of nothing in it. They ship it like that.", "The junk drawer was invented by accident. Somebody put a battery down for a minute, in 1951. It's STILL there."]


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


## The same, for putting things in order. roll() by itself puts them in nearly the same order in every town.
static func _turn(what: String) -> int: return roll(what) if number() == 0 else rand_from_seed(roll(what))[0]


## The same things are always in the same places, until it's a different town.
static func drawer(what: String) -> int: return what.hash() if number() == 0 else roll(what)


## Where each sort of thing is sure to be. Everywhere else it's up to chance, and chance leaves things out.
const SURE := {"kitchen": ["pudding", "lake", "fair", "hill"], "clothes": ["basement", "lake", "pudding", "under"], "paper": ["pudding", "mall", "under"], "garage": ["farm", "pudding"], "trash": ["basement", "fair", "pudding", "mall", "east", "under"],
	"couch": ["pudding", "mall", "hill", "fair", "east"], "junk": ["mall", "pudding", "basement", "hill"], "shop": ["pudding", "east"], "alien": ["ship"], "moon": ["moon"], "bureau": ["bunker"], "woods": ["lake"], "below": ["under"]}
## The same, for the town everybody had before there was a new one each game: what's in it stays where it was.
const SURE_FIRST := {"kitchen": ["pudding"], "clothes": ["basement", "lake", "pudding"], "paper": ["pudding"], "garage": ["farm", "pudding"], "trash": ["basement", "fair", "pudding"], "couch": ["pudding"], "junk": ["mall", "pudding", "basement"], "shop": ["pudding", "east"],
	"alien": ["ship"], "moon": ["moon"], "bureau": ["bunker"], "woods": ["lake"], "below": ["under"]}
## What there is to go through in those, so that a thing's only sent where there's somewhere it would really be. The robot says if this is out of date.
const HOLDS := {"basement": {"pizza": 1, "cans": 3, "clothes": 2, "boxes": 1},
	"pudding": {"bin": 1, "armchair": 1, "couch": 1, "stove": 3, "sink": 2, "fridge": 1, "filing": 3, "shelf": 1, "mailbox": 1, "bigshelf": 3, "desk": 1, "bed": 1, "workbench": 2, "booth": 4, "counter": 1, "bags": 1, "crate": 2, "boxes": 1},
	"farm": {"hay": 2, "trough": 2, "mailbox": 1}, "mall": {"bin": 1, "couch": 1, "gifts": 1, "showbed": 3, "desk": 1}, "lake": {"picnic": 3, "stove": 1, "bunk": 1}, "fair": {"bin": 5, "picnic": 2, "hay": 1, "counter": 1, "armchair": 1},
	"east": {"mattstack": 1, "couch": 1, "bin": 1}, "hill": {"counter": 1, "armchair": 1, "recordshelf": 1, "picnic": 1}, "under": {"mailbox": 1, "bin": 1, "counter": 4, "filing": 1, "coatrack": 1}}

const AFAR := 100.0 # meters from his front door. The good things in town are out past here, and what's closer is mostly what's in anybody's drawers
const KEEP := 0.12 # and how often one of the good ones is somewhere close all the same, or there's nothing good in one that's far away

## Whether one that's in town is a walk from his house, for a town with a number.
static func afar(p: Place, id: String) -> bool: return p.key == "pudding" and (p.things[id].at as Vector3).distance_to(p.spots["porch"]) > AFAR


## Whether a thing's the sort you'd cross town for: worth something, or a part for something he can build.
static func good(what: String) -> bool: return Loot.FINDS[what][2] == "shiny" or Loot.FINDS[what][2] != "food" and Loot.useful(what)


## The ones that are where a thing like that ought to be, or all of them, if there aren't any.
static func placed(p: Place, l: Array, out_there: bool) -> Array:
	if p.key != "pudding" or number() == 0: return l
	var some := l.filter(func(x: String) -> bool: return afar(p, x) == out_there)
	return l if some.is_empty() else some


static var _plan := {} # thing: place, for a town with a number
static var _sure := {} # place: {drawer: [things]}, for the town it was worked out for


## What's got to be in this drawer, so that every last thing's in this town somewhere.
static func sure(p: Place, id: String) -> Array:
	if _sure.get("town") != number() or not is_same(_sure.get("save"), G.extra) or _sure.over != Loot.over():
		_sure = {"town": number(), "save": G.extra, "over": Loot.over()}
		_plan = {} if number() == 0 else _deal()
	if not _sure.has(p.key):
		var out := {}
		var dealt := {}
		for sort: String in Loot.WHERE:
			var l: Array = []
			for k: String in Loot.WHERE[sort]:
				if not dealt.has(k):
					dealt[k] = 1
					l.append(k)
			var at: Array = (SURE if number() != 0 else SURE_FIRST)[sort]
			if p.key not in at and number() == 0 and not (_sure.over and at.any(func(q: String) -> bool: return Loot.GONE.get(q, "") == p.key)): continue
			l.sort_custom(func(a: String, b: String) -> bool: return _turn("sure" + a) < _turn("sure" + b))
			var all: Array = p.things.keys().filter(func(x: String) -> bool: return x.begins_with("x_") and Loot.KINDS.has(p.things[x].get("kind", "")) and not Loot.shut(p, x))
			all.sort()
			for j in l.size():
				var there: String = _town_for(l[j], sort, at, j) if number() == 0 else _plan[l[j]]
				var moved: bool = _sure.over and Loot.GONE.has(there)
				if (Loot.GONE[there] if moved else there) != p.key or G.finds.has(l[j]): continue # he has had one: it needn't be anywhere now
				var room := func(x: String) -> bool: return out.get(x, []).size() < 4 and l[j] in Loot.pool(p, x) # somewhere it would really be
				var mine: Array = all.filter(func(x: String) -> bool: return Loot.sort(p, x) == sort and room.call(x))
				if good(l[j]) and p.key == "pudding" and number() != 0 and not mine.any(func(x: String) -> bool: return afar(p, x)): mine += all.filter(func(x: String) -> bool: return afar(p, x) and room.call(x))
				if good(l[j]): mine = placed(p, mine, true) # everyday things can be anywhere: there are many more drawers out there than here
				if moved and p.key == "pudding": mine = all.filter(func(x: String) -> bool: return p.things[x].kind in ["filing", "desk"] and out.get(x, []).size() < 4 and Loot.full(p, x)) # it's been filed
				if mine.is_empty(): mine = all.filter(room)
				if mine.is_empty(): mine = all.filter(func(x: String) -> bool: return l[j] in Loot.pool(p, x))
				if mine.is_empty(): mine = all.duplicate()
				if mine.any(func(x: String) -> bool: return Loot.full(p, x)): # not in one he's already been through
					mine = mine.filter(func(x: String) -> bool: return Loot.full(p, x))
				elif all.any(func(x: String) -> bool: return Loot.full(p, x)): # better in an odd place than nowhere
					mine = all.filter(func(x: String) -> bool: return Loot.full(p, x))
				mine.sort_custom(func(a: String, b: String) -> bool: return out.get(a, []).size() < out.get(b, []).size() or out.get(a, []).size() == out.get(b, []).size() and _turn("deal" + a) < _turn("deal" + b))
				out.get_or_add(mine[0], []).append(l[j])
		_sure[p.key] = out
	return _sure[p.key].get(id, [])


## How many of the drawers in any part of a place have got something in. The rest are empty.
const SHARE := 0.34
const BLOCK := 48.0 # how big a part is, in metres, where it's all one big place outdoors

static var _odd := {} # place: {drawer: 1}, the ones with something in by chance

## Whether there's something in this one, besides what's got to be. It's chance which, but not how many: every part of
## every place has its share, so there's no street with nothing on it, and none with something in every drawer.
static func by_chance(p: Place, id: String) -> bool:
	sure(p, id)
	if not is_same(_odd.get("sure"), _sure): _odd = {"sure": _sure}
	if not _odd.has(p.key):
		var parts := {}
		for x: String in p.things:
			if not Loot.full(p, x) or not Loot.KINDS.has(p.things[x].kind): continue # what he's been through doesn't count, or they'd fill up behind him
			var at: Vector3 = p.things[x].at
			parts.get_or_add(Vector2i(floori(at.x / BLOCK), floori(at.z / BLOCK)) if p.sky else Vector2i.ZERO, []).append(x)
		var out := {}
		var spare := 0.5 # what's left over from one part goes on to the next one
		var keys := parts.keys()
		keys.sort()
		for part: Vector2i in keys:
			var l: Array = parts[part]
			var free := l.filter(func(x: String) -> bool: return sure(p, x).is_empty())
			var due: float = l.size() * SHARE + spare
			var n := clampi(floori(due) - (l.size() - free.size()), 0, free.size())
			spare = clampf(due - floorf(due), 0.0, 1.0)
			var turn := {}
			for x: String in free: turn[x] = -log((_turn("chance%s/%s" % [p.key, x]) % 100000 + 1) / 100001.0) / Loot.LIKELY.get(Loot.sort(p, x), 0.3)
			free.sort_custom(func(a: String, b: String) -> bool: return turn[a] < turn[b] if turn[a] != turn[b] else a < b)
			for x: String in free.slice(0, n): out[x] = 1
		_odd[p.key] = out
	return _odd[p.key].has(id)


## Which of those places a thing is dealt to: they take turns, but not if there's nowhere there for it.
static func _town_for(what: String, sort: String, at: Array, turn: int) -> String:
	for i in at.size():
		var key: String = at[(turn + i) % at.size()]
		if sort == "shop" or not HOLDS.has(key) or HOLDS[key].keys().any(func(k: String) -> bool: return Loot.KINDS[k] == sort and what in Loot.ONLY.get(k, Loot.WHERE[sort])): return key
	return at[turn % at.size()]


## Where everything goes in a town with a number: spread out, so that no one drawer ends up with a pile of it.
static func _deal() -> Dictionary:
	var out := {}
	var load := {} # [place, kind]: how many it's got to hold
	var left := _left()
	for sort: String in Loot.WHERE:
		var at: Array = SURE[sort]
		var l: Array = Loot.WHERE[sort].filter(func(k: String) -> bool: return not out.has(k))
		l.sort_custom(func(a: String, b: String) -> bool: return roll("sure" + a) < roll("sure" + b))
		for j in l.size():
			var fits: Array = []
			if sort != "shop": fits = _fits(left, at, func(k: String) -> bool: return Loot.KINDS[k] == sort and l[j] in Loot.ONLY.get(k, Loot.WHERE[sort]))
			if fits.is_empty() and HOLDS.keys().any(func(k: String) -> bool: return k in at) and sort not in ["shop", "woods", "below"]: # wherever else somebody might really have left one
				fits = _fits(left, HOLDS.keys(), func(k: String) -> bool: return l[j] in Loot.ONLY.get(k, []))
			if fits.is_empty():
				out[l[j]] = at[j % at.size()]
				continue
			var much := func(f: Array) -> float: return float(load.get(f, 0)) / left[f[0]][f[1]]
			fits.sort_custom(func(a: Array, b: Array) -> bool: return much.call(a) < much.call(b) if much.call(a) != much.call(b) else _turn(l[j] + str(a)) < _turn(l[j] + str(b)))
			if not G.finds.has(l[j]): load[fits[0]] = int(load.get(fits[0], 0)) + 1
			out[l[j]] = fits[0][0]
	return out


## What he hasn't been through yet, so that nothing he's missing is only ever somewhere he's already looked.
static func _left() -> Dictionary:
	var l := HOLDS.duplicate(true)
	for k: String in G.looked:
		if not k.begins_with("got_"): continue
		var b := k.split("_") # got, place, x, kind, where
		if b.size() > 4 and b[2] == "x" and l.has(b[1]) and l[b[1]].has(b[3]): l[b[1]][b[3]] -= 1
	return l


static func _fits(left: Dictionary, places: Array, ok: Callable) -> Array:
	var l: Array = []
	for key: String in places:
		if left.has(key):
			for k: String in left[key]:
				if left[key][k] > 0 and ok.call(k): l.append([key, k])
	return l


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
	if number() == 0 or box().has("felt") or G.place != "pudding" or not G.did("files") or g.story.now.has("aside") or g.story.now.id == "pie": return # the first time out has a line of its own
	if g.tied() or g.place == null or g.place.inside_house != "": return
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
	var ps: Array = ["basement", "pudding", "farm", "east", "mall", "hill", "bunker", "lake", "fair", "under", "con", "ship", "home", "moon", "zib", "up_town", "school"].map(func(k: String) -> Place: return g.get_place(k))
	var short := {}
	var odd := {}
	var many := 0
	var none := 0
	var boxes := 0
	var bare := {}
	var first: Variant = G.flags.get("first_finds")
	G.flags["first_finds"] = true
	for n in 60:
		begin(2000 + n)
		Loot.still = n % 2 == 0 # while there's still a story, and once it's over
		var owned := G.owned
		G.owned = []
		for h: Array in Loot.HATS: # each in one place, that he can get into
			var in_ := ps.filter(func(p: Place) -> bool: return Loot.where(p, h) != "") if ":" in h[3] else [null]
			if in_.size() != 1 or in_[0] != null and (Loot.shut(in_[0], Loot.where(in_[0], h)) or not Loot.still and Loot.GONE.has(in_[0].key)): push_error("ROBOT FAILED %s can't be found" % h[0])
		G.owned = owned
		var got := {}
		for p: Place in ps:
			var some := 0
			var of := 0
			for id: String in p.things:
				if p.things[id].has("kind") and Loot.KINDS.has(p.things[id].kind):
					var l := Loot.inside(p, id)
					some += int(not l.is_empty())
					of += 1
					if l.any(func(k: String) -> bool: return Loot.FINDS.has(k) and k not in Loot.pool(p, id) and not (not Loot.still and p.key == "pudding" and k in Loot.WHERE.bureau + Loot.WHERE.alien)): odd[id] = l
					many += l.size()
					none += int(l.is_empty())
					boxes += 1
					if l.size() > 5: push_error("ROBOT FAILED %d things in one drawer: %s %s" % [l.size(), p.key, id])
					if not Loot.shut(p, id) and (Loot.still or not Loot.GONE.has(p.key)): for k: String in l: got[k] = 1
			var had: Array = bare.get_or_add(p.key, [of, some, some])
			bare[p.key] = [of, mini(had[1], some), maxi(had[2], some)]
		for k: String in Loot.FINDS:
			if not got.has(k): short[k] = int(short.get(k, 0)) + 1
	Loot.still = false
	if not short.is_empty(): push_error("ROBOT FAILED not in every town: %s" % [short])
	for k: String in bare:
		if bare[k][0] >= 6 and bare[k][1] < bare[k][0] * 0.2: push_error("ROBOT FAILED %s is nearly bare: %d of %d" % [k, bare[k][1], bare[k][0]])
	print("How many drawers there are in each, and the fewest and the most with something in: ", bare)
	if not odd.is_empty(): push_error("ROBOT FAILED things that don't belong where they are: %s" % [odd])
	print("%.2f things in a drawer, and %d in 100 of them empty" % [float(many) / boxes, none * 100 / boxes])
	if many > boxes * 0.75 or none < boxes * 0.4 or none > boxes * 0.75: push_error("ROBOT FAILED there's too much in the drawers, or too little") # he said there was far too much
	var looked := G.looked
	var finds := G.finds
	for n in 20: # a game that's half played, with some of everything found and some of the drawers empty
		G.looked = {}
		G.finds = {}
		for k: String in Loot.FINDS:
			if rand_from_seed(("%s%d" % [k, n]).hash())[0] % 2: G.finds[k] = 1
		for p: Place in ps:
			for id: String in p.things.keys().filter(func(x: String) -> bool: return x.begins_with("x_")).slice(1):
				if rand_from_seed(("%s%s%d" % [p.key, id, n]).hash())[0] % 2: G.looked["got_%s_%s" % [p.key, id]] = 1
		begin(3000 + n)
		var got := {}
		for p: Place in ps:
			for id: String in p.things:
				if Loot.full(p, id) and Loot.KINDS.has(p.things[id].kind):
					for k: String in Loot.inside(p, id): got[k] = 1
		for k: String in Loot.FINDS:
			if not G.finds.has(k) and not got.has(k): push_error("ROBOT FAILED %s is only where he's already looked" % k)
	G.looked = looked
	G.finds = finds
	_sure = {}
	if first == null: G.flags.erase("first_finds")
	else: G.flags["first_finds"] = first
	if "--count" in OS.get_cmdline_user_args():
		for p: Place in ps:
			var c := {}
			for id: String in p.things:
				if p.things[id].has("kind"): c[Loot.KINDS.get(p.things[id].kind, "?")] = int(c.get(Loot.KINDS.get(p.things[id].kind, "?"), 0)) + 1
			print("COUNT ", p.key, c)
	if was == null: G.extra.erase("newtown")
	else: G.extra["newtown"] = was

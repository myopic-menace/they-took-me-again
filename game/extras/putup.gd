class_name PutUp
extends RefCounted
## Not everything that's up on a wall was there this morning. Some of it only goes up after dark, and some only once the story's got
## somewhere (prints.gd has the rest). Whatever he's read stays up for good, so nobody loses one.

## id: {"step": the first step of the story it's up for, "from" and "till": the hours it's up}
const WHEN := {
	"poster-pin-drop": {"step": "circle", "from": 17.0, "till": 6.0},
	"poster-lawn": {"step": "circle", "from": 20.5, "till": 6.0},
	"ad-hush-cases": {"step": "board", "from": 20.5, "till": 6.0},
}
## Rooms that take something off the workbench to get into: which one.
const BEHIND := {"ws_stor": "key", "ws_roof": "hook", "ws_dogs": "whistle", "ws_cave": "goggles", "ws_meet": "badge", "ws_sky": "balloon"}
const NOTICED := ["That wasn't up before.", "Somebody's put something up. While I was out.", "New paper. Old wall. Somebody's been busy.", "There's something on that wall. There wasn't."]
const FACTS := ["Paper's made from trees. So a poster's a tree, telling you about a sale.", "Nobody ever sees who puts posters up. Ask anybody. They were just there."]

const APART := 18.0 # how far from each other they have to be in town, in metres
const ROOMY := 9.0 # and anywhere else, where there's less room
const NEARBY := 7 # how many can be up within 110 metres of his house on the first day, his own included

static var _at: Place # where it was last sorted out
static var _off := {} # what's not up there just now, and what there was to say about it


static func up(g: Game, id: String) -> bool:
	if not WHEN.has(id) or G.looked.has("pr_" + id) or G.special != "" or G.hero != "Norb": return true
	return g.story.at_least(WHEN[id].step) and in_hours(id, g.hour)


static func in_hours(id: String, h: float) -> bool:
	var q: Dictionary = WHEN[id]
	if not q.has("from"): return true
	return h >= q.from and h < q.till if q.from < q.till else h >= q.from or h < q.till


## Puts them up and takes them down. Not while he's looking at a page.
static func tick(g: Game, _dt: float) -> void:
	if g.place == null or g.busy > 0: return
	if _at != g.place:
		_at = g.place
		_off = {}
	for id: String in WHEN:
		var k := "pr_" + id
		if Prints.LIST[id][1] != g.place.key or not (g.place.things.has(k) or _off.has(k)): continue
		var on := up(g, id)
		if on and _off.has(k):
			g.place.things[k] = _off[k]
			_off.erase(k)
		elif not on and g.place.things.has(k):
			_off[k] = g.place.things[k]
			g.place.things.erase(k)
		else:
			if on: _notice(g, id)
			continue
		(g.place.things[k] if on else _off[k]).node.get_child(0).visible = on # the paper: whether the wall can be seen is up to the place


## He says so, the first time he comes near one that's gone up since.
static func _notice(g: Game, id: String) -> void:
	var box := Extras.box("putup")
	if G.special != "" or G.hero != "Norb" or box.has(id) or G.looked.has("pr_" + id) or g.norb == null: return
	var q: Dictionary = g.place.things["pr_" + id]
	if g.norb.position.distance_to(q.at) > 4.5 or not g.place.clear(g.norb.position, q.at + q.node.basis.z.normalized() * 0.4): return
	box[id] = 1
	g.bark(NOTICED[box.size() % NOTICED.size()])


## For the coat: what to say about one that he couldn't get to yet, or nothing.
static func not_yet(id: String) -> String:
	if WHEN.has(id) and not Game.me.story.at_least(WHEN[id].step): return "It isn't up yet. Somebody's still at the printer's."
	var by: String = BEHIND.get(Prints.LIST[id][1], "")
	if by != "" and Workshop.at("made_" + by) == 0: return "Somewhere you can't get into yet. It'll take something off Dad's workbench."
	return ""


static func hours(id: String) -> String:
	if not WHEN.has(id) or not WHEN[id].has("from"): return ""
	return {5.0: " Mornings only.", 17.0: " It goes up at five in the afternoon.", 20.5: " It's only up after dark."}[WHEN[id].from]


static func robot(g: Game) -> void:
	var bad := func(s: String) -> void: push_error("ROBOT FAILED " + s)
	var was := [G.looked.duplicate(), G.step, g.hour, G.extra.duplicate(true)]
	for id: String in WHEN:
		if not Prints.LIST.has(id) or not g.story.steps.any(func(q: Dictionary) -> bool: return q.id == WHEN[id].step): bad.call("%s never goes up" % id)
	var spot := func(id: String) -> Vector2: return Vector2(Prints.LIST[id][3], Prints.LIST[id][4])
	var town := g.get_place("pudding")
	var door := Vector2(town.spots.porch.x, town.spots.porch.z)
	for id: String in Prints.LIST: # he isn't to come across a whole wall of them
		for other: String in Prints.LIST:
			var where: String = Prints.LIST[id][1]
			var apart: float = spot.call(id).distance_to(spot.call(other))
			if id < other and Prints.LIST[other][1] == where and apart < (APART if where == "pudding" else ROOMY): bad.call("%s and %s are only %.0f metres from each other" % [id, other, apart])
	for key: String in ["pudding"]:
		await g.go(key, g.get_place(key).spots.keys()[0])
		var here: Array = WHEN.keys().filter(func(id: String) -> bool: return Prints.LIST[id][1] == key)
		var seen := {}
		for id: String in here: G.looked.erase("pr_" + id)
		for h: float in [8.0, 15.0, 18.0, 22.0]:
			g.hour = h
			tick(g, 0.0)
			for id: String in here:
				if g.place.things.has("pr_" + id) != in_hours(id, h): bad.call("%s at %.0f" % [id, h])
				if g.place.things.has("pr_" + id): seen[id] = g.place.things["pr_" + id].node.get_child(0).visible
		if seen.size() != here.size() or not seen.values().all(func(b: bool) -> bool: return b): bad.call("only %s of %d go up" % [seen, here.size()])
		g.hour = 15.0
		G.looked["pr_poster-lawn"] = true
		tick(g, 0.0)
		if not g.place.things.has("pr_poster-lawn"): bad.call("one he's read has gone")
		G.looked.erase("pr_poster-lawn")
		G.step = g.story.index("pie")
		tick(g, 0.0)
		var easy: Array = Prints.LIST.keys().filter(func(id: String) -> bool: return Prints.LIST[id][1] == key and g.place.things.has("pr_" + id))
		if here.any(func(id: String) -> bool: return id in easy): bad.call("some are up on the first day that shouldn't be")
		var near: Array = easy.filter(func(id: String) -> bool: return spot.call(id).distance_to(door) < 110.0)
		if near.size() > NEARBY: bad.call("too many are up near home on the first day: %s" % [near])
		for id: String in Prints.LIST:
			if Prints.rough(id) == "": bad.call("no hint for " + id)
		print("PUT UP: ", near.size(), " near home and ", easy.size(), " in town on the first day, of ", Prints.LIST.size(), " ", easy)
	for id: String in Prints.LIST: # and there's a way to every one of them, from where he comes in. He has the keys by now
		var p := g.get_place(Prints.LIST[id][1])
		if p.key == "pudding": Keys._swing(p)
		p._mark_paths()
		var from: Vector3 = p.spots.values()[0]
		var n: Node3D = p.things["pr_" + id].node if p.things.has("pr_" + id) else _off["pr_" + id].node
		var at := n.position + n.basis.z.normalized() * 0.9
		var there := false
		for dx in range(-1, 2):
			for dz in range(-1, 2):
				var a := Vector2i(int(from.x * 2), int(from.z * 2))
				var b := Vector2i(int(at.x * 2) + dx, int(at.z * 2) + dz)
				if not there and p.grid.is_in_boundsv(b) and not p.grid.is_point_solid(b) and p.clear(Vector3(b.x * 0.5 + 0.25, 0, b.y * 0.5 + 0.25), at): there = not p.grid.get_id_path(a, b).is_empty()
		if not there: bad.call("there's no way to %s, in %s" % [id, p.key])
	G.looked = was[0]
	G.step = was[1]
	g.hour = was[2]
	G.extra = was[3]
	tick(g, 0.0)
	print("ROBOT PUTUP done")

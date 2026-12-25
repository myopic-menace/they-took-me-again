class_name Sides
extends RefCounted
## Side missions around town. They've nothing to do with who runs Pudding Falls, and nothing else ever needs one. One new one
## turns up at a time, and it waits. If he doesn't come across it, there's another, up to three. Most have no arrow: what he knows so far is in the corner and in The Files, in his words.
##
## One mission, one file, sd_<name>.gd, hooked in by having these (all static). Plans and endings: docs/spoilers/sides-SPOILERS.md
##   const SIDE := {"id": "sd_x", "n": 1 (its turn, 2.5 comes between two and three), "title", "lead", "sticker", "truth"}, and "ahead" if it comes as soon as it can
##   can(p) -> bool            whether everything it needs is on the map. Until then it isn't offered
##   note() -> Dictionary      what to do next: {"hint": words, "at": a thing's id if there's to be an arrow, "place": where}
##   got() -> Array            what he's found out, a line each, for its page
##   door(s, lot) -> bool      optional: he knocked at a house that doesn't open, while this one's on, or once it's over. True if it answered. It can await
##   first(s, id) -> bool      optional: he used something, or talked to somebody ("@Name"), of anybody's. True if this one's dealt with it
##   sketch(atlas)             optional: what he's drawn on his map of town (Atlas.spot says where)
##   frame() -> Vector3        optional: while he's following it, his map opens on x, z, this big (0: as usual)
## The mission puts its own things out in people(), by asking Sides.at("sd_x").
##
## Extras.box("sides"): at {id: WAITING, ON or DONE}, next (when another can turn up), and a table for each mission under its id.

const NONE := 0
const WAITING := 1 # it's out there, and he hasn't come across it
const ON := 2
const DONE := 3
const REST := 200.0 # seconds from the end of one to the start of the next
const NEWS := {"sides": {"when": ["card", 4], "in": "pudding", "say": ["Small things are going on", "Not CASES. Just people. When I've picked one up, it's in The Files ({board}), under AROUND TOWN."], "c": "9ad0c8"}}
const MEDALS := {"sd_three": ["Good Neighbor", "I'm not HELPING. I'm investigating people until they feel better.", "See three things around town through to the end."]}
const FACTS := ["A good deed's the only crime with no motive. So I look into ALL of them.", "Every street's got somebody who takes in everybody's packages. That's not kindness. That's INTELLIGENCE.",
	"In the old days a town had one telephone, and one person who listened in. We've still got the PERSON."]


static func box() -> Dictionary: return Extras.box("sides")
static func files() -> Array: return Extras.files().filter(func(f: GDScript) -> bool: return f.get_script_constant_map().has("SIDE"))


static func sub(id: String) -> Dictionary:
	if not box().get(id) is Dictionary: box()[id] = {}
	return box()[id]


static func file(id: String) -> GDScript:
	for f: GDScript in _sorted():
		if f.SIDE.id == id: return f
	return null


static var _list: Array = []

static func _sorted() -> Array:
	if _list.is_empty():
		_list = files()
		_list.sort_custom(func(a: GDScript, b: GDScript) -> bool: return a.SIDE.n < b.SIDE.n)
	return _list


static func at(id: String) -> int: return int(box().get("at", {}).get(id, NONE))
static func on(id: String) -> bool: return at(id) == ON
static func mine(id: String) -> bool: return id.begins_with("sd_")
static func done() -> int: return _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == DONE).size()


static func put(id: String, how: int) -> void:
	if not box().has("at"): box()["at"] = {}
	box().at[id] = how


## He's come across it.
static func begin(g: Game, id: String) -> void:
	if at(id) >= ON: return
	put(id, ON)
	var q: Dictionary = file(id).SIDE
	Sound.play("clue")
	if G.follow == "" and not Track.on_story() or Cases.next(G.follow).is_empty() and not Track.on_story(): G.follow = id
	g.ui.toast("Around town: " + q.title, "It's in The Files. %s to track it." % Controls.key("board") if G.follow != id else q.lead, Color("9ad0c8"))
	G.save()


## A bit more of it. Said once, and it's on its page from then on.
static func found(g: Game, id: String, words: String) -> void:
	Sound.play("clue")
	g.ui.toast(file(id).SIDE.title, words, Color("9ad0c8"))
	G.save()


static func finish(g: Game, id: String) -> void:
	if at(id) == DONE: return
	put(id, DONE)
	box()["next"] = G.seconds + REST
	if G.follow == id: G.follow = Cases.unfinished()
	Sound.play("win")
	g.ui.toast("All done: " + file(id).SIDE.title, file(id).SIDE.truth, UI.AMBER)
	G.save()


## When he gets to town, there may be something new in it. One at a time, and never more than two he hasn't finished.
static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or G.special != "" or not Pace.open("sides") or not Game.me.story.cases_open(): return
	if G.seconds < float(box().get("next", 0.0)): return
	var l := _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) != DONE and f.can(p))
	for f: GDScript in l: # one that everything he's done so far leads to doesn't wait for the rest
		if f.SIDE.has("ahead") and at(f.SIDE.id) == NONE:
			put(f.SIDE.id, WAITING)
			box()["next"] = G.seconds + REST * 2.0
			f.call("people", p)
			return
	if l.filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == WAITING).size() > 2 or l.filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == ON).size() > 1: return
	for f: GDScript in l:
		if at(f.SIDE.id) == NONE:
			put(f.SIDE.id, WAITING)
			box()["next"] = G.seconds + REST * 2.0 # he hasn't come across it by then, so there's another, somewhere else
			if has(f, "people"): f.call("people", p) # it may have had its turn already
			return


## Who gets to answer, in turn: what he's following, then whoever wants just the one door, then whoever has a word at every door in town.
static func at_doors() -> Array:
	var l := _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) >= ON and has(f, "door"))
	var turn := func(f: GDScript) -> int: return 0 if f.SIDE.id == G.follow else 2 if f.SIDE.has("any_door") else 1
	return range(3).reduce(func(got: Array, n: int) -> Array: return got + l.filter(func(f: GDScript) -> bool: return turn.call(f) == n), [])


## Somebody's front door, or a shut one (closed.gd). They ask before anybody in there says one of the usual things.
static func door(s: Story, lot: String) -> bool:
	for f: GDScript in at_doors():
		if await f.call("door", s, lot): return true
	return false


## Anything at all that he uses, and anybody he talks to, before anybody else has a say. For missions that need somebody else's people.
static func first(s: Story, id: String) -> bool:
	if G.special != "" or G.hero != "Norb": return false
	for f: GDScript in _sorted():
		if at(f.SIDE.id) >= ON and has(f, "first"):
			if await f.call("first", s, id): return true
	return false


static func sketch(a: Atlas) -> void:
	for f: GDScript in _sorted():
		if has(f, "sketch"): f.call("sketch", a)


## When it's the whole of what he's drawn that matters, the map opens on that: x, z and how big. Nothing to do with it if z is 0.
static func frame() -> Vector3:
	var f := file(G.follow) if on(G.follow) else null
	return f.call("frame") if f != null and has(f, "frame") else Vector3.ZERO


static func has(f: GDScript, what: String) -> bool: return f.get_script_method_list().any(func(m: Dictionary) -> bool: return m.name == what)


# ================================================================ in The Files

static func now(id: String) -> Dictionary:
	var f := file(id)
	return {} if f == null else {"stops": [], "at": ""}.merged(f.SIDE)


static func next(id: String) -> Dictionary:
	return {"at": "", "place": "pudding"}.merged(file(id).call("note"), true) if file(id) != null and on(id) else {}


static func got(id: String) -> Array: return file(id).call("got") if file(id) != null and at(id) >= ON else []


## What goes on the list there: what he's on, and what he's seen through.
static func listed() -> Array: return _sorted().map(func(f: GDScript) -> String: return f.SIDE.id).filter(func(k: String) -> bool: return at(k) >= ON)


static func medal(id: String) -> bool: return id == "sd_three" and done() >= 3


static func left() -> Array:
	if not Pace.open("sides") or _sorted().is_empty(): return []
	return [["Around town", done(), _sorted().size(), "Somebody's got something small going on. Walk around.", "Have a look around town, on the way to somewhere else."]]


# ================================================================ for the missions

## Which way something is from here, and how far, the way he'd put it: "About sixty steps north and a bit west".
static func bearing(from: Vector3, to: Vector3) -> String:
	var d := Vector2(to.x - from.x, to.z - from.z)
	var ns := "north" if d.y < 0 else "south"
	var ew := "west" if d.x < 0 else "east"
	var far := maxi(10, int(roundf(d.length() / 0.75 / 10.0)) * 10)
	var way := "%s, and a bit %s" % [ns, ew] if absf(d.y) > absf(d.x) * 2.5 else "%s, and a bit %s" % [ew, ns] if absf(d.x) > absf(d.y) * 2.5 else ns + " " + ew
	return "about %d steps %s" % [far, way]


## For the robots: he goes and stands somewhere. Plenty of people only come out once he's near.
static func nip(g: Game, at: Vector3) -> void:
	g.norb.position = g.place.nearest_free(at)
	Extras.people(g.place)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: sides, " + t)
	var seen := {}
	for f: GDScript in _sorted():
		var q: Dictionary = f.SIDE
		if not mine(q.id) or seen.has(q.id) or seen.has(q.n): bad.call("two of %s" % q.id)
		seen[q.id] = true
		seen[q.n] = true
		if q.lead.length() > 190 or q.truth.length() > 190: bad.call("%s has too much to say" % q.id)
		if at(q.id) != NONE: bad.call("%s has begun already" % q.id)
	G.extra.erase("sides")
	await g.go("pudding", "porch")
	var offered := func() -> Array: return _sorted().filter(func(f: GDScript) -> bool: return at(f.SIDE.id) == WAITING)
	if offered.call().size() > 1: bad.call("they all turned up at once")
	people(g.place)
	if offered.call().size() > 1: bad.call("another turned up on top")
	for f: GDScript in _sorted(): # each on its page, on and then done
		var id: String = f.SIDE.id
		if not f.can(g.place): continue
		put(id, ON)
		if id not in Cases.Files.new().ids(): bad.call("%s isn't in The Files" % id)
		if Cases.next(id).get("hint", "") == "": bad.call("%s doesn't say what's next" % id)
		put(id, DONE)
		if not Cases.next(id).is_empty(): bad.call("%s won't shut" % id)
	for f: GDScript in _sorted(): put(f.SIDE.id, ON if f.can(g.place) else NONE)
	if done() + listed().size() > 0: await g.play(Cases.Files.new())
	print("ROBOT %d side missions, %d of them on the map" % [_sorted().size(), _sorted().filter(func(f: GDScript) -> bool: return f.can(g.place)).size()])
	G.extra.erase("sides")

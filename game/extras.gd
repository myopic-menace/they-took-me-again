class_name Extras
## Everything in extras/ hooks itself in. One feature, one file, and nobody else's lines to change.
## docs/extras.md says what a file can have. All of it is optional.

const DIR := "res://extras/"

static var _files: Array = []
static var _with := {}


static func files() -> Array:
	if _files.is_empty():
		var names := {}
		for f: String in ResourceLoader.list_directory(DIR):
			if f.ends_with(".gd"): names[f] = true
		var l := names.keys()
		l.sort()
		for f: String in l: _files.append(load(DIR + f))
	return _files


## The files that have a function of this name.
static func having(what: String) -> Array:
	if _with.is_empty(): _look_up()
	return _with.get(what, NOBODY)


const NOBODY := []
static var _lists := {} # of lists()
static var _consts: Array = [] # every file's own, in the same order


## Who has what, all of it at once and behind the title. Going through three hundred files takes too long to do it a name at a
## time, the first time each one's needed: that was in the middle of a walk.
static func _look_up() -> void:
	for f: GDScript in files():
		_consts.append(f.get_script_constant_map())
		var own := {}
		for m: Dictionary in f.get_script_method_list():
			if m.flags & METHOD_FLAG_STATIC == 0 or own.has(m.name): continue # a small game's own functions aren't for this
			own[m.name] = true
			_with.get_or_add(m.name, []).append(f)


## Every file's list of this name, one after the other.
static func lists(what: String) -> Array:
	if not _lists.has(what):
		if _with.is_empty(): _look_up()
		var l: Array = []
		for own: Dictionary in _consts: l += own.get(what, [])
		_lists[what] = l
	return _lists[what].duplicate()


## Every file's table of this name, put together.
static func table(what: String) -> Dictionary:
	if not _with.has("=" + what):
		if _with.is_empty(): _look_up()
		var d := {}
		for i in _consts.size():
			var own: Variant = _consts[i].get(what, {})
			if own is Dictionary: d.merge(own)
			else: push_error("ROBOT FAILED: %s has a %s of its own, and it isn't a table" % [_files[i].resource_path, what])
		_with["=" + what] = d
	return _with["=" + what]


## Where a feature keeps what has to be remembered. It's saved with everything else, and it's empty in a new game.
static func box(name_: String) -> Dictionary:
	if not G.extra.has(name_): G.extra[name_] = {}
	return G.extra[name_]


static func people(p: Place) -> void:
	for f: GDScript in having("people"): f.call("people", p)


static func tick(g: Game, dt: float) -> void:
	for f: GDScript in having("tick"): f.call("tick", g, dt)


## True if one of them had something to do with it.
static func use(s: Story, id: String) -> bool:
	if await Sides.first(s, id): return true # somebody he's helping out comes before whatever they usually say
	if await WvKind.thanks(s, id): return true # and so does somebody who's found out that somebody's been kind
	for f: GDScript in having("use"):
		if await f.call("use", s, id): return true
	return false


## A guard saw him, in a place of somebody's own. True if it's been dealt with.
static func caught(s: Story) -> bool:
	for f: GDScript in having("caught"):
		if await f.call("caught", s): return true
	return false


## A case has gone on to its next stop, or it's closed: what's only out there for some of it changes over at once.
static func moved_on(s: Story, id: String) -> void:
	for f: GDScript in having("moved"): f.call("moved", s, id)


## He's been through something that he hadn't been through before.
static func searched(s: Story, id: String) -> void:
	for f: GDScript in having("searched"): await f.call("searched", s, id)


static func wants(id: String) -> bool:
	return having("wants").any(func(f: GDScript) -> bool: return f.call("wants", id))


static func verb(id: String) -> String:
	for f: GDScript in Sides.wanting(id) + having("verb"):
		if not Sides.has(f, "verb"): continue
		var v: String = f.call("verb", id)
		if v != "": return v
	return ""


## What else he could say to somebody, once they've said hello: [[what it says, what to do], ...]
static func chat(s: Story, who: String) -> Array:
	var l: Array = []
	for f: GDScript in having("chat"): l += f.call("chat", s, who)
	return l


static func steps(s: Story) -> Array:
	var l: Array = []
	for f: GDScript in having("steps"): l += f.call("steps", s)
	return l


## A whole game of its own, with its own save: its steps.
static func tale(which: String, s: Story) -> Array:
	for f: GDScript in having("tale"):
		var l: Array = f.call("tale", which, s)
		if not l.is_empty(): return l
	return []


static func rows(g: Game) -> Array:
	var l: Array = []
	for f: GDScript in having("rows"): l += f.call("rows", g)
	return l


## Games beside the story: [[key, "Name", what opens it, "a few words"]]. The key's what it's called in tale() and saves.gd.
static func modes(g: Game) -> Array:
	var l: Array = []
	for f: GDScript in having("modes"): l += f.call("modes", g)
	return l


static func place(key: String, p: Place) -> void:
	for f: GDScript in having("place"): f.call("place", key, p)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	return having("prop").any(func(f: GDScript) -> bool: return f.call("prop", kind, m, o))


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	return having("hat").any(func(f: GDScript) -> bool: return f.call("hat", which, m, y))


## Only the file whose medal it is gets asked. Plenty of them end in "or else, have I won everything?", and a yes to that
## from one used to be a yes to every medal there is.
static func medal(id: String) -> bool:
	if not _with.has("whose medal"):
		var d := {}
		for f: GDScript in having("medal"):
			for k: String in f.get_script_constant_map().get("MEDALS", {}): d[k] = f
		_with["whose medal"] = d
	return _with["whose medal"].has(id) and _with["whose medal"][id].call("medal", id)


## Hello, to somebody only they know. True if it was said.
static func hello(s: Story, who: String) -> bool:
	for f: GDScript in having("hello"):
		if await f.call("hello", s, who): return true
	return false

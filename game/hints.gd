class_name Hints
## The buttons along the bottom. Each one's there while it's new, steps back once he's used it a few times, and they all come
## back when he stands about or gets nowhere for a while. Settings can have them always, or never.

const ENOUGH := 3 # times he's used it
const IDLE := 9.0 # seconds stood still, with nothing pressed
const NOWHERE := 240.0 # seconds on his feet with nothing found, said or done
const HELP := 12.0 # how long they stay for that
const OLD := 900.0 # a save that was this far on already knows its way about

static var _idle := 0.0
static var _moved := 0.0
static var _still := 0.0
static var _help := 0.0
static var _was: Array = []


static func box() -> Dictionary:
	var b := Extras.box("hints")
	if b.is_empty():
		b["n"] = {}
		if G.seconds > OLD:
			for k: String in ["move", "use", "run", "sneak", "lecture", "bag", "map"]: b.n[k] = ENOUGH
			if G.did("files"): b.n["board"] = ENOUGH
			if G.has("camera"): b.n["photo"] = ENOUGH
			if G.has("torch"): b.n["torch"] = ENOUGH
	return b


static func used(k: String) -> void:
	var n: Dictionary = box().n
	if int(n.get(k, 0)) < ENOUGH: n[k] = int(n.get(k, 0)) + 1


static func knows(k: String) -> bool: return int(box().n.get(k, 0)) >= ENOUGH


static func helping() -> bool: return _help > 0.0 or _idle > IDLE


## Whether to say what does this, just now.
static func wanted(k: String, g: Game) -> bool:
	if Settings.hints != 0: return Settings.hints == 1
	if not knows(k) or helping(): return true
	return k in ["sneak", "lecture"] and not g.guards.is_empty() or k == "photo" and g.story.now.get("id", "") == "photos"


## Every frame that he's free to walk.
static func tick(g: Game, dt: float) -> void:
	_help = maxf(0.0, _help - dt)
	if g.norb.speed > 0.3:
		_moved += dt
		if _moved > 0.4 and _idle > IDLE: _help = maxf(_help, 3.0) # long enough to have been read
		if _moved > 0.4: _idle = 0.0
		if _moved > 4.0:
			_moved = 0.5
			used("move")
	else:
		_idle += dt
		_moved = 0.0
	if Input.is_action_just_pressed("g_run"): # a trigger, so it isn't one press but a great many
		_idle = 0.0
		used("run")
	var now := [G.step, G.cases.hash(), G.looked.size(), G.flags.size(), G.place]
	_still = _still + dt if now == _was else 0.0
	_was = now
	if _still > NOWHERE:
		_still = 0.0
		_help = HELP


## A button, while he's free to walk.
static func pressed(e: InputEvent, g: Game) -> void:
	for k: String in ["use", "sneak", "lecture", "bag", "map", "board", "photo", "torch"]:
		if e.is_action_pressed("g_" + k):
			_idle = 0.0
			if k != "use" or g.near != "": used(k)


## What goes along the bottom, in its order. A step with its own words has them for a start, and then only when he needs them.
static func line(g: Game) -> String:
	if g.story.now.has("hints"):
		if Settings.hints == 2 or Settings.hints == 0 and not helping() and G.seconds - _began(g) > 45.0: return ""
		return g.story.now.hints.call()
	var him := G.hero == "Norb"
	var l: Array = []
	if him and not G.did("files"): l += [["move", "walk"], ["use", "use"]] # the first minutes
	l += [["run", "run"], ["sneak", "sneak"], ["lecture", "honk" if G.hero == "Goose" else "explain things"]]
	if him:
		if G.did("files"): l.append(["board", "files"])
		if G.has("camera"): l.append(["photo", "photo"])
		if G.has("torch"): l.append(["torch", "light"])
		l.append(["bag", "pockets"])
		if not Atlas.notes(g.place.key).is_empty(): l.append(["map", "map"])
	return "     ".join(l.filter(func(q: Array) -> bool: return wanted(q[0], g)).map(func(q: Array) -> String: return "%s %s" % [Controls.key(q[0]), q[1]]))


static var _step := ""
static var _from := 0.0

static func _began(g: Game) -> float:
	var id := "%s%s" % [G.special, g.story.now.get("id", "")]
	if id != _step or _from > G.seconds:
		_step = id
		_from = G.seconds
	return _from

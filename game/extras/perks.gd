class_name Perks
extends RefCounted
## What the basement does for him, once it's done up (lair.gd). How grand, comfy, odd and airy it is each helps with one thing,
## in three steps, and a matching set does something of its own for as long as it's all out. He takes it everywhere with him,
## missions too. All of it's small, a tenth at most, and nothing in the game needs any of it. It's under Plans in The Master Plan.
##
## Extras.box("perks"): "best" {score: the highest step he's been told about}, "on" [sets that were out last time it looked],
## "told" once he knows about it at all.

const STEPS := [0, 4, 7, 10] # in a hundred
const MARKS := {"m": [8, 18, 30], "c": [8, 18, 30], "w": [8, 18, 30], "s": [55, 35, 15]} # for "s", the air, less is better
## score: [what it helps with, whether less of that is better, what it does, and what's to come]
const SCORES := {
	"m": ["people", true, "People tire him out %d%% less.", "People will tire him out less"],
	"c": ["thirst", true, "Fizz runs out %d%% slower.", "Fizz will last longer"],
	"w": ["bores", false, "He explains %d%% quicker.", "He'll explain quicker"],
	"s": ["breath", false, "He can run for %d%% longer.", "He'll run for longer"]}
## set: [what it helps with, times how much (or how much more, for the ones in MORE), what it does]
const SETS := {
	"court": ["cred", 1, "Each closed case adds 1 more credibility."],
	"road": ["bike", 1.04, "The bicycle's a bit faster."],
	"garage": ["odd", 1, "Odd jobs pay $1 more."],
	"diner": ["food", 1.1, "Food does a bit more good."],
	"water": ["rest", 2.0, "Resting at home takes half as long."],
	"watch": ["noticed", 0.95, "Guards have to be a bit closer to notice him."],
	"club": ["pace", 1.03, "He walks and runs a bit faster."],
	"office": ["case", 1, "Each closed case pays $1 more."],
	"palace": ["learn", 1.05, "Skills go up a bit sooner."]}
const MORE := ["cred", "odd", "case"]
const COLOR := Color("ffb070")
const EVERY := 30 # frames before it looks again
const FACTS := [
	"Versailles has 2,300 rooms. I've got one. I can REACH everything in mine.",
	"Museums began as one man's cupboard of odd things. He opened the door, and he explained. That's all I'm doing.",
	["basement", "A moat's also there so nobody can dig a tunnel under you. I've got concrete. And a rug."],
	["basement", "If a chair's comfortable enough, it stops being furniture. It's equipment."],
]

static var _k := {} # what everything comes to, just now
static var _next := -1
static var _t := 0.0


static func box() -> Dictionary: return Extras.box("perks")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


## Which step a score has got to, 0 to 3.
static func step(k: String, n: int) -> int:
	return MARKS[k].filter(func(at: int) -> bool: return n <= at if k == "s" else n >= at).size()


## Which sets are all out.
static func sets() -> Array:
	return Lair.SETS.filter(Lair.whole).map(func(q: Array) -> String: return q[0])


## Something's been moved, so it has to look again.
static func again() -> void: _next = -1


static func _look() -> void:
	var f := Engine.get_process_frames()
	if _next >= 0 and f < _next: return
	_next = f + EVERY
	_k = {}
	if not Lair.ready(): return
	var d := Lair.score()
	for k: String in SCORES:
		var by: float = STEPS[step(k, d[k])] / 100.0
		_k[SCORES[k][0]] = 1.0 - by if SCORES[k][1] else 1.0 + by
	for id: String in sets(): _k[SETS[id][0]] = SETS[id][1]


## What to multiply something by.
static func k(which: String) -> float:
	_look()
	return float(_k.get(which, 1.0))


## How many more of something he gets: dollars, or credibility.
static func more(which: String) -> int:
	_look()
	return int(_k.get(which, 0))


## What a score does for him now, and where the next step is.
static func says(k: String, n: int) -> String:
	var i := step(k, n)
	var now: String = "" if i == 0 else SCORES[k][2] % STEPS[i] + " "
	if i == 3: return now + "That's as far as it goes."
	var at := "%d%s" % [MARKS[k][i], " or less" if k == "s" else ""]
	return now + ("%s at %s." % [SCORES[k][3], at] if i == 0 else "At %s, it's %d%%." % [at, STEPS[i + 1]])


## Something's gone down, or been cleaned: does it do more for him than it ever has?
static func risen(g: Game) -> void:
	again()
	if not Lair.ready(): return
	var d := Lair.score()
	for k: String in SCORES:
		var i := step(k, d[k])
		if i <= int(sub("best").get(k, 0)): continue
		sub("best")[k] = i
		box()["told"] = true
		g.ui.toast("%s: step %d of 3" % ["Fresh air" if k == "s" else Lair.NEED[k][0], i], SCORES[k][2] % STEPS[i], COLOR)
	var on := sets()
	var was: Array = box().get("on", on)
	for q: Array in Lair.SETS: # the first time, lair.gd says so
		if q[0] in on and q[0] not in was and Lair.sub("sets").has(q[0]) and not q[0] in _new: g.ui.toast(q[1] + " is back", SETS[q[0]][2], COLOR)
	_new = []
	box()["on"] = on


static var _new: Array = [] # sets that lair.gd has just said something about


static func first(id: String) -> void:
	_new.append(id)
	box()["told"] = true


## Somebody who'd done it up before it did anything gets told once, and it's all counted already.
static func tick(_g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0: return
	_t = 3.0
	if box().has("on") or not Lair.ready(): return
	var d := Lair.score()
	for k: String in SCORES: sub("best")[k] = step(k, d[k])
	box()["on"] = sets()
	if box().has("told") or sets().is_empty() and sub("best").values().all(func(n: int) -> bool: return n == 0): return
	box()["told"] = true
	Pace.later("The basement's paying off", "What's down there helps him now. See Plans, in The Master Plan.", COLOR)


static func robot(g: Game) -> void:
	var need := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: the basement's help, " + what)
	var all := func() -> Array:
		again()
		return [Traits.people(), Traits.thirst(), Traits.bores(), Wind.lasts(), Traits.food(), Traits.noticed(), Traits.pace(true, false), k("bike"), k("rest"), k("learn"), more("cred"), more("odd"), more("case")]
	await g.go("basement", "room")
	g.ui.fade(0.0, 0.0)
	G.owned = G.owned.filter(func(id: String) -> bool: return not id.begins_with("own_"))
	for x: String in ["lair", "perks"]: Extras.box(x).clear()
	var bare: Array = all.call()
	need.call(k("people") == 1.0 and k("breath") == 1.0 and more("odd") == 0, "a bare floor does something")
	for id: String in SETS: need.call(Lair.SETS.any(func(q: Array) -> bool: return q[0] == id), "there's no set called " + id)
	need.call(SETS.size() == Lair.SETS.size(), "a set that does nothing")
	# a set works while it's out, and only then
	for q: Array in Lair.SETS:
		Lair.sub("at").clear()
		for id: String in q[2]:
			need.call(not sets().has(q[0]), q[0] + " before it's whole")
			Lair.sub("own")[id] = true
			Lair.sub("at")[id] = [5.0, 5.0, 0.0]
		again()
		var it: Array = SETS[q[0]]
		need.call(more(it[0]) == it[1] if it[0] in MORE else k(it[0]) == it[1], q[0] + " doesn't do what it says")
		Lair.sub("at").erase(q[2][0])
		again()
		need.call(more(it[0]) == 0 if it[0] in MORE else k(it[0]) == 1.0, q[0] + " still helps from the pile")
	# everything at once: every number moves the right way, and none of them far
	for q: Array in Lair.THINGS:
		Lair.sub("own")[q[0]] = true
		Lair.sub("at")[q[0]] = [5.0, 5.0, 0.0]
	Lair.box().merge({"throne": 5, "fort": 5}, true)
	for id: String in Lair.NOSE: Lair.sub("cleaned")[id] = G.seconds
	var full: Array = all.call()
	for i in 10:
		var by: float = full[i] / bare[i]
		need.call(by != 1.0 and (by < 1.0) == (i in [0, 1, 5]), "number %d goes the wrong way: %f" % [i, by])
		if i != 8: need.call(absf(by - 1.0) < 0.101, "number %d is too much: %f" % [i, by])
	need.call(full.slice(10) == [1, 1, 1], "it pays %s" % [full.slice(10)])
	for x: String in SCORES: need.call(step(x, Lair.score()[x]) == 3, "%s can't get to the top: %d" % [x, Lair.score()[x]])
	# nobody else gets it
	G.hero = "Mom"
	need.call(all.call()[7] == 1.0, "Mom's got it as well")
	G.hero = "Norb"
	# an old save: counted at once, told once, and nothing's moved
	box().clear()
	_t = 0.0
	var at: String = str(Lair.sub("at"))
	tick(g, 0.1)
	need.call(box().has("told") and int(sub("best").m) == 3 and (box().on as Array).size() == SETS.size() and str(Lair.sub("at")) == at, "an old save isn't counted")
	risen(g)
	need.call((box().on as Array).size() == SETS.size(), "it forgot what's out")
	# it says so when it gets better, and the numbers come back whole from a save
	Lair.sub("at").clear()
	Lair.box().merge({"throne": 0, "fort": 0}, true)
	box().clear()
	risen(g)
	need.call(int(sub("best").get("m", 0)) == 0, "majesty, out of nothing")
	for id: String in ["knight", "tapestry"]: Lair.sub("at")[id] = [5.0, 5.0, 0.0]
	risen(g)
	need.call(int(sub("best").get("m", 0)) == 1 and k("people") == 0.96, "the first step: %s" % [Lair.score()])
	for x: String in SCORES: for n in 101: need.call(says(x, n).length() < 90 and "%%" not in says(x, n), "%s at %d: %s" % [x, n, says(x, n)])
	Lair.sub("at").clear()
	Lair.sub("own").clear()
	again()
	print("PERKS ", full)

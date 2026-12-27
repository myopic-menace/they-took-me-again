class_name Pace
## How the town opens up. A new game doesn't get everything at once: a handful of cases at a time, one thing to
## try at a time, and somebody tells him about it when there's room to listen. Saves from before this was here
## keep all they had (`new` is only set at the very first step), but they get the news one at a time too.
##
## Something new says when it's his turn in a table of its own, NEWS (see docs/extras.md), and asks Pace.open("id").

## The order cases turn up in. Big ones have small ones in between. Any that aren't here come after these, as they open.
const ORDER := ["pie", "ch7", "ch8", "ch9", "bingo",
	"tenders", "fedora", "loaf", "pump", "mayor", "el1", "shower", "crunch", "star", "klaus", "aisle9",
	"golden", "birds", "line", "knock", "concon", "gator", "book", "mlady", "ducks", "pr1", "ls1", "ransom", "decaf", "tn1", "stars", "ranch", "littletown", "fedorajob", "snooze", "lockedroom",
	"numbers", "smallhat", "suggest", "quiznight", "truthcon", "tenth", "metro", "realm", "gasman", "falls", "dice", "derby", "pr2", "ls2", "chain", "murder", "hole9", "roast", "missed", "swapmeet", "airport",
	"room6", "tn2", "midnight", "reserved", "sniper", "tuesday", "drivein", "rumble",
	"solder", "tn3", "el2", "tookme", "trilby", "deadair", "lasttender", "santa", "dessie", "highscore", "asleep", "people", "lakesays", "onestar", "squeeze", "hatgnome", "hangup", "pages",
	"forecast", "notreal", "brim", "clocks", "knows", "holdthis", "hoa", "crow",
	"butter", "guess", "wheel",
	"el3", "geese", "human", "vote", "diploma", "spook", "lane89", "goose", "record", "ohio", "carton", "contest", "ls3", "postcard", "shapes", "todd", "lost", "tenderwar", "smallstep", "rustle", "socks"]
## How many he hasn't touched yet can be waiting, by chapter. There's always room for the story's own.
const ROOM := [3, 3, 5, 6, 7, 7, 7, 10]
const FRESH := 3 # a new chapter brings at least this many of its own
const HERE := 2 # and somewhere new has this many that start there
const MARKS := 6 # how many of them have a marker over them
const GAP := 100.0 # seconds from one piece of news to the next, at least
const APART := 180.0 # seconds of being about, from one new thing in town to the next. The story opens the door to two dozen of them on one morning
const DRY := 420.0 # and when nothing's turned up for this long, the next one doesn't wait for its cases
const AHEAD := 3 # as long as it's no more than this many short of them
const PICK := 5 # the next case is one of the next few in line: whichever's least like what he's just done, and what he's got waiting
const AFIELD := 2 # how many that go to the other end of town can wait at once. The rest are kept for later
const STEPS := 12 # the first this many each take him a little farther than the last: the street outside, then one over, and so on
const FIRST := 30.0 # meters from the front door, for the very first
const STRIDE := 9.0 # and how much farther, each time
const SETTLED := 3 # and nothing's across town until he's closed this many
const QUIET := 20.0 # and it waits for a real gap, so that notices don't come one on top of another

## What isn't in extras/, and has to be told some time.
const NEWS := {
	"more": {"new": true, "when": ["sheriff", 1], "say": ["There's always another case", "They turn up in The Files ({board}) as you go. Pick one there and {arrow} leads to it."]},
	"track": {"when": ["parts", 1], "say": ["I can pick what I'm working on", "{board} opens The Files. {use} on the main story, a case or a mission, and {arrow} leads to that one."], "c": "7ddc78"},
	"ch7": {"when": ["after", 999], "case": "ch7", "say": ["You've got mail", "It's on the computer, in the basement. It isn't a coupon."]},
	"daily": {"when": ["post", 3], "in": "basement", "thing": "daycal", "say": ["The calendar's got a new page", "By the radio. One small case, a different one every day you play."]}}

static var _front: Array = [] # what has a marker
static var _still := 0.0


static func box() -> Dictionary: return Extras.box("pace")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


## A game that began with this in it. A test that jumps in somewhere has it all, like an old save.
## The second time around, he knows his way about, and it's all there.
static func new_game() -> bool: return G.special == "" and box().get("new", false) and not Plus.on()


static func news() -> Dictionary:
	var d := NEWS.duplicate()
	d.merge(Extras.table("NEWS"))
	if Game.me != null and Game.me.story != null: for id: String in d.keys(): if d[id].has("moot") and Game.me.story.at_least(d[id].moot): d.erase(id) # the story's told him by now
	return d


## Whether something has turned up yet.
static func open(id: String) -> bool: return not new_game() or sub("on").has(id)


## Everything that waits for the same morning (Wednesday's card) comes one at a time, in the order of how many cases each asks for.
static func in_turn(q: Dictionary) -> bool: return q.get("when", ["", 0])[0] == "card"


## Whose turn it is, or "": the first in line, if he's earned it, or it's been too quiet for too long.
static func whose_turn(s: Story) -> String:
	var w := news()
	var first := ""
	for id: String in w:
		if in_turn(w[id]) and not sub("on").has(id) and (first == "" or int(w[id].when[1]) < int(w[first].when[1])): first = id
	if first == "": return ""
	var since := G.seconds - float(box().get("came", -INF))
	var n := int(w[first].when[1]) - Cases.closed()
	if since >= APART and (n <= 0 or s.at_least(w[first].when[0])): return first
	return first if since >= DRY and n <= AHEAD and s.at_least("pants") else ""


## Opens whatever's next in line. Only where he can go and look for it.
static func _next_one(s: Story) -> void:
	if not new_game() or G.place not in ["pudding", "basement"]: return
	if not box().has("came"): box()["came"] = G.seconds - APART # the first of them needn't wait
	var id := whose_turn(s)
	if id == "": return
	sub("on")[id] = G.seconds
	box()["came"] = G.seconds


static var _near := 0.0

## A door he's been to on his own is no news.
static func _been(g: Game, dt: float) -> void:
	_near += dt
	if _near < 0.5 or g.norb == null: return
	_near = 0.0
	var w := news()
	for id: String in w:
		var at: String = w[id].get("thing", "")
		if at.ends_with("_door") and g.place.things.has(at) and g.norb.position.distance_to(g.place.things[at].at) < 1.3: sub("told")[id] = 1


## Whether a case has. Once it's there, it stays.
static func lets(id: String) -> bool:
	return not new_game() or sub("off").has(id) or int(G.cases.get(id, 0)) != 0 or id.begins_with("c_") or G.follow == id


static func rank(id: String) -> int:
	if Cases.find(id).has("turn"): return int(Cases.find(id).turn) # one that's in extras/ can say so itself, and isn't shuffled
	var i := 3 if id in ["ch10", "ch11", "dayoff", "whospoon", "escaped"] else 4 if id == Bike.CASE else ORDER.find(id) # a chapter goes first, and he ought to have his wheels early on. They aren't in the list, since NewTown counts from its places
	return i if i in range(5) else NewTown.order(i if i >= 0 else 1000, id)


## Whether an untouched case is one of the few with a marker.
static func marks(id: String) -> bool:
	return id in _front or int(G.cases.get(id, 0)) != 0 or id == G.follow or id in ["tip", "daily", "petty", "last"]


## What to follow once a case is closed: the next chapter, or something he'd already started.
static func after(k: String) -> String:
	var up: String = {"ch7": "ch8", "ch8": "ch9"}.get(k, "")
	return up if up != "" and Cases.could(up) and int(G.cases.get(up, 0)) >= 0 else Cases.unfinished()


## How much alike two cases are: the same small game, the same person or thing at either end, or both of them long ones.
static func alike(a: Dictionary, b: Dictionary) -> int:
	if a.is_empty() or b.is_empty(): return 0
	var x := _traits(a)
	var y := _traits(b)
	var n := 0
	for k: String in x: n += {"end": 2, "game": 3, "long": 2, "start": 1}[x[k]] if y.has(k) and y[k] == x[k] else 0
	return n


static func _traits(c: Dictionary) -> Dictionary:
	var t := {}
	if c.get("at", "") != "": t[c.at] = "end"
	if not c.stops.is_empty():
		if not t.has(c.stops[0].at): t[c.stops[0].at] = "start"
		t["in " + _at(c)] = "start"
	for q: Dictionary in c.stops:
		if q.has("story"): t["long"] = "long"
		if q.has("play"): t["play"] = "game"
		var m: Variant = q.get("mini", q.get("find", ""))
		m = m.get("kind", "") if m is Dictionary else str(m).get_slice(":", 0)
		if m not in ["", "turns"]: t[m] = "game"
	return t


## The next one in: out of the first few, the one that's the biggest change.
static func _change(l: Array, had: Array) -> Dictionary:
	var best: Dictionary = l[0]
	if rank(best.id) < 5: return best
	var low := 9999
	var last: Array = (box().get("last", []) as Array).map(Cases.find)
	var out := had.filter(far).size()
	var nth := Cases.closed() + had.size()
	var early := nth < STEPS
	var few: Array = l if early else l.slice(0, PICK)
	if not early and out == 0 and not few.any(far): few += l.filter(far).slice(0, 1) # there's always a reason to cross town, if there's one left
	for c: Dictionary in few:
		var n := 0
		for b: Dictionary in had: n += alike(c, b)
		for i in last.size(): n += alike(c, last[i]) * (2 if i == last.size() - 1 else 1)
		if early: n += off_by(c, FIRST + STRIDE * nth) + mini(l.find(c) / 3, 4) + (20 if far(c) and Cases.closed() < SETTLED else 0)
		elif far(c): n += -8 if out == 0 else 0 if out < AFIELD else 8 # it's a big town, and he's been hanging around the house. But there aren't many of them, and they've got to last
		if n < low:
			low = n
			best = c
	return best


const FAR := 120.0 # meters from the front door

## How far from there a case ever takes him in town, or 0 if it's all somewhere else. It's written down, for when he's down in the basement.
static func reach(c: Dictionary) -> float:
	var most := 0.0
	for q: Dictionary in c.get("stops", []) + [c]:
		if q.get("place", "pudding") == "pudding": most = maxf(most, float(Known.AWAY.get((q.get("at", "") as String).trim_prefix("pudding:"), 0.0)))
	return most


## How badly a case fits, when it ought to go about that far. One that's somewhere else altogether neither helps nor hurts.
static func off_by(c: Dictionary, want: float) -> int: return 5 if reach(c) == 0.0 else roundi(absf(reach(c) - want) / 8.0)


## Whether it takes him to the other end of town.
static func far(c: Dictionary) -> bool: return reach(c) > FAR or bool(c.get("far", false)) # some say so themselves, if their things only turn up once it's begun


## Which case he's just closed, for the next one to be a change from.
static func shut(k: String) -> void:
	var l: Array = box().get("last", [])
	l.append(k)
	box()["last"] = l.slice(-3)
	sub("shut_at")[k] = [Cases.closed(), G.seconds] # some of them come back, but not for a good while


static func _at(c: Dictionary) -> String:
	if c.stops.is_empty(): return "pudding"
	var s: Dictionary = c.stops[0]
	return (s.at as String).get_slice(":", 0) if ":" in s.at else s.get("place", "pudding")


## Lets in whatever there's room for. Called at each step of the story, when a case opens or shuts, and in each new place.
static func look_round(s: Story, chapter := false) -> void:
	if G.special != "" or not G.did("files"): return
	if new_game():
		var w := news()
		for id: String in w:
			var q: Array = w[id].get("when", ["", 0])
			if not sub("on").has(id) and not in_turn(w[id]) and (q[0] == "" or s.at_least(q[0]) or Cases.closed() >= int(q[1])): sub("on")[id] = G.seconds
	var l: Array = Cases.LIST.filter(func(c: Dictionary) -> bool: return int(G.cases.get(c.id, 0)) == 0 and Cases.could(c.id))
	l.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return rank(a.id) < rank(b.id))
	if new_game():
		var off := sub("off")
		var just: Array = []
		var let_in := func(c: Dictionary) -> void:
			off[c.id] = 1
			just.append(c)
		var out := l.filter(func(c: Dictionary) -> bool: return off.has(c.id)).size()
		var line := l.filter(func(c: Dictionary) -> bool: return not off.has(c.id))
		while not line.is_empty() and (out < ROOM[clampi(G.chapter, 0, 7)] or rank(line[0].id) < 5):
			var c := _change(line, l.filter(func(q: Dictionary) -> bool: return off.has(q.id)))
			line.erase(c)
			let_in.call(c)
			out += 1
		if chapter:
			var mine := l.filter(func(c: Dictionary) -> bool: return int(c.get("from", 0)) == G.chapter)
			var n := mine.filter(func(c: Dictionary) -> bool: return off.has(c.id)).size()
			for c: Dictionary in mine:
				if n < FRESH and not off.has(c.id):
					let_in.call(c)
					n += 1
		if G.place != "pudding":
			var mine := l.filter(func(c: Dictionary) -> bool: return _at(c) == G.place)
			var n := mine.filter(func(c: Dictionary) -> bool: return off.has(c.id)).size()
			for c: Dictionary in mine:
				if n < HERE and not off.has(c.id):
					let_in.call(c)
					n += 1
		if G.did("case_pie"): _tell(s, just, chapter) # not on the way to his very first
	else: # he can see them all, and hears about the ones that weren't there before: a new chapter, or a new version
		var had := sub("off")
		var first := had.is_empty()
		var just := l.filter(func(c: Dictionary) -> bool: return not had.has(c.id))
		for c: Dictionary in just: had[c.id] = 1
		if chapter or not first: _tell(s, just.filter(func(c: Dictionary) -> bool: return not first or int(c.get("from", 1)) == G.chapter), chapter)
	_front = l.filter(func(c: Dictionary) -> bool: return lets(c.id)).slice(0, MARKS).map(func(c: Dictionary) -> String: return c.id)


static func _tell(s: Story, just: Array, at_once: bool) -> void:
	if just.is_empty(): return
	var w := _words(just)
	if at_once and not hush(s): s.g.ui.toast(w[0], w[1], UI.AMBER)
	else: later(w[0], w[1], UI.AMBER, just.map(func(c: Dictionary) -> String: return c.id))


static func _words(just: Array) -> Array:
	if just.size() == 1: return ["New case: " + just[0].title, just[0].lead] # nobody reads a dozen of them, one on top of the other
	return ["%d new cases" % just.size(), "\"%s\"%s \"%s\"%s in The Files (%s), for whenever you like." % [just[0].title, " and" if just.size() == 2 else ",", just[1].title, " are" if just.size() == 2 else ", and more. They're", Controls.key("board")]]


## Something to say once it's quiet, and not on top of anything else.
## If it's about new cases, ids says which: he may have started on them before he's told.
static func later(title: String, words: String, c: Color, ids := []) -> void:
	if not box().get("wait") is Array: box()["wait"] = []
	box()["wait"].append([title, words, c.to_html(false), ids])


const CARD := 150.0 # seconds that a new chapter has to itself
static var _card := -INF

## A chapter's just begun. One he's come back to has had its moment.
static func card(fresh: bool) -> void: _card = -INF if fresh and G.step_id != "wake" else G.seconds


## The big moments are the story's own. From the evening he follows his mother until he's home for good, and for a while after
## each chapter card, the town keeps its news to itself.
static func hush(s: Story) -> bool:
	if G.special != "": return false
	if s.at_least("tail") and not s.at_least("after") or s.now.get("id", "") == "circle": return true # or while he waits for a light, dressed as a cow
	return G.seconds >= _card and G.seconds - _card < CARD


## Every frame that he's free to walk: one thing at a time, and never two close together.
static func tick(g: Game, dt: float) -> void:
	if not G.did("files") or Chase.on() or hush(g.story) or not g.story.cases_open() or not g.story._open_at(G.place) or g.ui.toasts.get_child_count() > 0: # never in the middle of something only the story goes to
		_still = 0.0
		return
	_been(g, dt)
	_still += dt
	if _still < QUIET or G.seconds < float(box().get("next", 0.0)): return
	_still = QUIET - 1.0 # look again in a second
	_next_one(g.story)
	var told := sub("told")
	var w := news()
	var ids := w.keys() # whatever came first gets said first
	var at := ids.duplicate()
	var on := sub("on")
	ids.sort_custom(func(a: String, b: String) -> bool:
		var x := float(on.get(a, 0.0))
		var y := float(on.get(b, 0.0))
		return x < y or x == y and at.find(a) < at.find(b))
	for id: String in ids:
		var q: Dictionary = w[id]
		if told.has(id): continue
		if G.did(q.get("flag", "")) or (G.extra.get(q.get("box", id), {}) as Dictionary).get("told", false) or id == "daily" and Daily.done() > 0: # he knows, from before
			told[id] = 1
			continue
		if q.has("new") and not new_game() or q.has("case") and (int(G.cases.get(q.case, 0)) != 0 or G.follow == q.case):
			told[id] = 1
			continue
		if q.has("case") and Cases.next(q.case).is_empty() or not open(id) or q.has("in") and q["in"] != g.place.key or q.has("thing") and not g.place.things.has(q.thing) or q.has("after") and not (G.extra.get(q.after[0], {}) as Dictionary).get(q.after[1], false): continue
		told[id] = 1
		g.ui.toast(q.say[0], (q.say[1] as String).format({"arrow": "the green arrow" if Settings.arrow else "the map", "map": Controls.key("map"), "use": Controls.key("use"), "board": Controls.key("board")}), Color(q.get("c", "ffd166")))
		box()["next"] = G.seconds + GAP
		return
	var l: Variant = box().get("wait")
	if l is Array and not l.is_empty():
		var q: Array = l.pop_front()
		if q.size() > 3 and not q[3].is_empty():
			var fresh: Array = q[3].filter(func(id: String) -> bool: return int(G.cases.get(id, 0)) == 0 and G.follow != id).map(Cases.find).filter(func(k: Dictionary) -> bool: return not k.is_empty())
			if fresh.is_empty(): return
			var now := _words(fresh)
			q[0] = now[0]
			q[1] = now[1]
		g.ui.toast(q[0], q[1], Color(q[2]))
		box()["next"] = G.seconds + GAP

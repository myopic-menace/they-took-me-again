class_name Undercover
extends RefCounted
## What the missions with an outfit share (sd_*.gd, one of Sides' each). Somewhere he can only get into dressed for it, people who
## watch, places to look busy, things to look at while nobody's looking, and questions that he can answer if he's been paying attention.
##
## A mission has const JOB := {
##   "key": its place, "side": its SIDE id, "fit": the outfit, "never": [who isn't fooled],
##   "busy": {thing: [what's on the button, what he says, the next time, ...]},
##   "look": {thing: {"verb", "says": what he makes of it, "note": for its page, "nosy": true if nobody may see, "again": once he has}},
##   "quiz": [{"who", "q": what they ask, "a": three answers, "right": which, "yes": [lines], "no": [lines], "know": what he has to have looked at before it's asked}],
##   "out": [[lines, if he's thrown out], ...]}
## and it has gate(p) -> Vector3, where he comes out in town. Its own scenes are its own business.
## In Sides.sub(side): saw {thing: 1}, said {number of the question: 1}, k {thing: how often}.

const REST := 24.0 # seconds between one question and the next
const HURRY := 7.0 # and from when he comes in to the first
const TIRED := 14.0 # seconds till looking busy with the same thing counts again

static var _next := 0.0
static var _did := {} # thing: when
static var _was := {} # what he had on before he went in


static func _files() -> Array: return Extras.files().filter(func(f: GDScript) -> bool: return f.get_script_constant_map().get("JOB") is Dictionary and f.JOB.has("fit"))
static var _known: Array = []

static func file_at(place: String) -> GDScript:
	if _known.is_empty(): _known = _files()
	for f: GDScript in _known:
		if f.JOB.key == place: return f
	return null


static func job_at(place: String) -> Dictionary:
	var f := file_at(place)
	return {} if f == null else f.JOB


## The outfit that what he's on needs, so that nobody holds on to it.
static func needed() -> String:
	if _known.is_empty(): _known = _files()
	for f: GDScript in _known:
		if Sides.on(f.SIDE.id): return f.JOB.fit
	return ""


static func sub(j: Dictionary) -> Dictionary: return Sides.sub(j.side)
static func table(j: Dictionary, k: String) -> Dictionary:
	if not sub(j).get(k) is Dictionary: sub(j)[k] = {}
	return sub(j)[k]
static func saw(j: Dictionary, id: String) -> bool: return sub(j).get("saw", {}).has(id)
static func many(j: Dictionary) -> int: return j.look.keys().filter(func(id: String) -> bool: return saw(j, id)).size()
static func notes(j: Dictionary) -> Array: return j.look.keys().filter(func(id: String) -> bool: return saw(j, id) and j.look[id].get("note", "") != "").map(func(id: String) -> String: return j.look[id].note)


# ================================================================ in and out

## Changed, and through the door. False if he can't.
static func enter(g: Game, j: Dictionary, spot := "in", turn := 0.0) -> bool:
	if not Disguise.has(j.fit): return false
	if Disguise.held(j.fit):
		g.bark("Somebody's still got %s. I'm not going in there as myself." % (Disguise.name_of(j.fit) as String).to_lower())
		return false
	if Disguise.out_of(j.key):
		g.bark(Fresh.of(["Not yet. They're still looking at the door.", "I'll give them a minute. People forget a face. They never forget a coat."]))
		return false
	g.lock()
	await g.ui.fade(1.0, 0.35)
	if Disguise.wearing() != j.fit:
		_was = {"on": str(Disguise.box().get("on", ""))}
		Disguise.put_on(g, j.fit)
		Sound.play("item")
	if Sides.on(j.side) and G.follow != j.side: # the corner says what he's doing in here
		_was.follow = G.follow
		G.follow = j.side
	await g.go(j.key, spot, turn)
	g.ui.fade(0.0, 0.4)
	g.loose()
	_next = G.seconds + HURRY
	_did.clear()
	return true


## It isn't time yet. He can stand and wait for it, right here. True if he does.
static func till(g: Game, hour: float, says: String) -> bool:
	g.lock()
	g.norb.pose = "stand"
	await g.say("Norb", says)
	var k := await g.ask(["Wait here till %s" % Shops.clock(hour), "Come back later"])
	g.hush()
	if k == 0:
		await g.ui.fade(1.0, 0.5)
		g.set_hour(hour, true)
		await g.wait(0.3)
		g.ui.fade(0.0, 0.5)
	g.loose()
	return k == 0


## Out again, in whatever he came in.
static func leave(g: Game, j: Dictionary) -> void:
	g.lock()
	var f := file_at(j.key)
	await g.go("pudding", f.gate(g.get_place("pudding")))
	Disguise.put_on(g, _was.get("on", ""))
	if _was.has("follow") and G.follow == j.side: G.follow = _was.follow
	_was = {}
	g.ui.fade(0.0, 0.4)
	g.loose()


## Somebody's had a proper look at him.
static func thrown_out(s: Story) -> bool:
	var j := job_at(G.place)
	if j.is_empty(): return false
	var n := int(sub(j).get("out", 0))
	sub(j)["out"] = n + 1
	Disguise.sub("out")[j.key] = G.seconds
	await s.g.talk(j.out[n % j.out.size()])
	await leave(s.g, j)
	s.g.bark(Fresh.of(["I'll walk around the block. I'll come back with a different FACE on.", "They'll have forgotten in a minute. Nobody looks at the staff. That's the whole trick of staff."]))
	return true


# ================================================================ what he does in there

static func verb(id: String) -> String:
	var j := job_at(G.place)
	if j.is_empty(): return ""
	if j.busy.has(id): return j.busy[id][0]
	return j.look[id].verb if j.look.has(id) else ""


static func use(s: Story, id: String) -> bool:
	var j := job_at(G.place)
	if j.is_empty(): return false
	if j.busy.has(id):
		await _work(s.g, j, id)
		return true
	if j.look.has(id):
		await look(s, j, id)
		return true
	return false


static func _work(g: Game, j: Dictionary, id: String) -> void:
	var l: Array = j.busy[id]
	var n := int(table(j, "k").get(id, 0))
	table(j, "k")[id] = n + 1
	if G.seconds < float(_did.get(id, -INF)) + TIRED and not g.robot:
		g.bark(Fresh.of(["I've only just done that. Doing it twice looks like I ENJOY it.", "That's done. I'd better be seen doing something else."]))
		return
	_did[id] = G.seconds
	g.lock()
	g.face(g.norb, g.place.things[id].node)
	g.norb.pose = "hold"
	for i in 3:
		Sound.play("item", -14.0, 0.9 + i * 0.1)
		await g.wait(0.45)
	g.norb.pose = "stand"
	g.loose()
	Disguise.busy()
	g.bark(l[1 + n % (l.size() - 1)])


## True if it was the first time.
static func look(s: Story, j: Dictionary, id: String) -> bool:
	var g := s.g
	var q: Dictionary = j.look[id]
	if saw(j, id):
		g.bark(q.get("again", q.says))
		return false
	if q.get("nosy", false) and Disguise.nosy(g) and not table(j, "k").has("nosy"):
		table(j, "k")["nosy"] = 1
		await g.wait(0.6)
	table(j, "saw")[id] = 1
	Sound.play("clue", -8.0)
	g.bark(q.says)
	G.save()
	return true


## Anybody who's near enough, and has got something to ask. It's only ever something he's had the chance to find out.
static func step(g: Game, _dt: float) -> void:
	if g.guards.is_empty() or g.tied() or g.robot or g.busy > 0 or G.seconds < _next: return
	var j := job_at(G.place)
	if j.is_empty() or not Disguise.fits(j.key): return
	for i: int in due(j):
		var p: Person = g.place.folk.get(j.quiz[i].who)
		if p == null or p.position.distance_to(g.norb.position) > 2.6 or not g.place.clear(p.position, g.norb.position): continue
		_next = G.seconds + REST
		await quiz(g, j, i)
		return


## Which questions there are left that he could know the answer to.
static func due(j: Dictionary) -> Array:
	return range(j.get("quiz", []).size()).filter(func(i: int) -> bool: return not table(j, "said").has(str(i)) and (not j.quiz[i].has("know") or saw(j, j.quiz[i].know)))


static func quiz(g: Game, j: Dictionary, i: int) -> bool:
	var q: Dictionary = j.quiz[i]
	g.lock()
	g.face(g.norb, g.place.folk[q.who])
	g.face(g.place.folk[q.who], g.norb)
	Sound.play("alert", -8.0)
	for l: Array in q.get("first", []): await g.say(l[0], l[1])
	await g.say(q.who, q.q)
	var k := await g.ask(q.a)
	g.hush()
	var good: bool = k == q.right
	await g.talk(q.yes if good else q.no[k] if q.no[0][0] is Array or q.no[0].is_empty() else q.no)
	if good:
		table(j, "said")[str(i)] = 1
		Disguise.busy()
	else: Disguise.wrong()
	g.loose()
	G.save()
	return good


# ================================================================ for the missions' own tests

## Everything that's the matter with a job, before anybody's played it.
static func amiss(g: Game, j: Dictionary) -> Array:
	var bad := []
	if Sides.on(j.side) and not (G.follow == j.side and Track.on_case() and Game.me.story.case_hint(G.follow) != ""): bad.append("the corner doesn't say what he's doing here")
	if not j.has("clock"): bad.append("the clock doesn't say anything")
	var p := g.place
	for id: String in j.busy.keys() + j.look.keys():
		if not p.things.has(id): bad.append(id + " isn't there")
		elif p.path(p.spots["in"], p.nearest_free(p.things[id].at)).is_empty(): bad.append("he can't get to " + id)
	for q: Dictionary in j.get("quiz", []):
		if q.a.size() != 3 or q.right not in range(3): bad.append("three answers, and one's right: " + q.q)
		if q.has("know") and not j.look.has(q.know): bad.append("nothing says so: " + q.q)
	return bad

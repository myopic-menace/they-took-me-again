class_name Blocking
extends RefCounted
## Somebody who says they're doing a thing goes to where it's done. In the middle of a case's talk (Story._case_talk):
##   [null, "go:Mom:stove"]       she walks over to the stove, and gets on with it, with her back to him till the talk's over
##   [null, "go:Mom,Norb:stove"]  the same, and he goes along and stands beside her
##   [null, "go:Mom:Norb"]        she comes over to him
##   [null, "turn:Mom"]           she stops what she's doing, and looks round at him
##   [null, "pose:Mom:hold"]      how she stands from here on (person.gd)
## Whoever's there already only turns to it. Afterwards they stay there until he's gone, and then they're back at their day.

## Where the last one goes can be a thing's id, somebody ("@Dot"), or "home": their own spot, where they work.
##
## And nobody has to write this one: a stop or an ending of a case that's with somebody who's out in the street, or at the television,
## begins with them taking him in, because that's where it's written for (at_home). A stop with "anywhere": true doesn't.
static var anywhere := false # a test that has the talks without going to where they are
static var by_hand := false # the same, where only how far off everybody is means nothing (robot.gd: --extra, --daily)

const BESIDE := 1.15 # how far apart two people stand at the same thing
const FAR := 14.0 # more of a walk than this, and it's skipped

## What they say on the way in.
const COME := {
	"Mom": ["Come in the kitchen, hon. I've got something on the stove.", "Tell me in the kitchen, sweetie. I'll feed you while you're at it."],
	"Mrs. Hendershot": ["Come over to the house, dear. Not in front of the gnomes.", "Come along, dear. I've left my notebook at home."],
	"Sheriff Buckley": ["Step into the office, son. I think better sitting down.", "Walk with me, son. I've got a sandwich waiting."],
	"Ms. Quill": ["Not out here, Mr. Plunkett. Inside.", "Come to the library, Mr. Plunkett. We'll do this properly."],
	"Kiran": ["Come inside, man. I've left the register open.", "Can we do this at the store? I'm sort of on the clock."],
	"Wanda": ["Walk with me, sugar. I've got pies in.", "Come on in, hon. The coffee's getting lonely."],
	"Dot": ["Come on in, hon. I've left the counter on its own.", "Tell me inside, hon. The hot dogs need turning."],
}


static func is_one(l: Array) -> bool:
	return l[0] == null and (l[1] as String).get_slice(":", 0) in ["go", "turn", "pose"]


static func run(s: Story, l: Array) -> void:
	var q := (l[1] as String).split(":")
	var g := s.g
	match q[0]:
		"go": await go(g, q[1].split(","), q[2])
		"turn":
			var p := who(g, q[1])
			if p == null: return
			p.remove_meta("at_work")
			g.face(p, g.norb)
			g.face(g.norb, p)
		"pose":
			var p := who(g, q[1])
			if p: p.pose = q[2]


static func who(g: Game, n: String) -> Person:
	return g.norb if n == G.hero else g.place.speaker(n, g.norb.position)


## Whether somebody's in the middle of something, so they don't look up for every line.
static func working(p: Person) -> bool: return p.has_meta("at_work")


## The talk's over.
static func rest(g: Game) -> void:
	for p: Variant in g.place.folk.values() + [g.norb]:
		if is_instance_valid(p) and p.has_meta("at_work"): p.remove_meta("at_work")


## Where to stand to use a thing: in front of it.
static func front(p: Place, what: String) -> Vector3:
	var n: Node3D = p.things[what].node
	var at: Vector3 = p.things[what].at
	return p.nearest_free(at + Vector3(sin(n.rotation.y), 0, cos(n.rotation.y)) * 1.05)


## And where the next one stands: whichever side there's room, and not in anybody.
static func beside(p: Place, at: Vector3, from: Vector3, taken: Array = []) -> Vector3:
	var best := Vector3.INF
	var least := INF
	for i in 8:
		var by := p.nearest_free(at + Vector3(BESIDE, 0, 0).rotated(Vector3.UP, i * PI / 4.0))
		if by.distance_to(at) < 0.85 or by.distance_to(at) > 2.0 or not p.clear(by, at) or taken.any(func(q: Vector3) -> bool: return q.distance_to(by) < 0.7): continue
		var off := (by - at).normalized()
		var far := by.distance_to(from) + (5.0 if absf(off.x + off.z) > 1.2 else 0.0) # right in front of him or behind him, one of them hides the other
		if far < least:
			least = far
			best = by
	return best if best.is_finite() else from


## This part of the case is with somebody who's not where it's written for. They take him there first.
static func at_home(s: Story, stop: Dictionary) -> void:
	if anywhere: return
	var g := s.g
	var here := g.place
	var w := (stop.at as String).trim_prefix("@")
	var p: Person = here.folk.get(w)
	if stop.at == w: await _back_in(g, stop.get("talk", []))
	for l: Array in stop.get("talk", []): # they shout it from indoors, so that's where they are
		var by: Person = here.folk.get(l[0]) if l[0] is String and str(l[1]).begins_with(INSIDE) else null
		if by and here.room_of(by.position) < 0 and by.has_meta("home") and here.room_of(by.get_meta("home")[0]) >= 0:
			g.lock()
			await _home(g, by, [])
			g.loose()
	if here.key != "pudding" or stop.at == w or stop.has("anywhere") or not COME.has(w) or p == null or who(g, w) != p or p.has_meta("cast") or not p.has_meta("home"): return
	if stop.has("scene") and p.has_meta("stays"): return # a scene's left them there
	var home: Vector3 = p.get_meta("home")[0]
	if p.position.distance_to(home) < 1.6: return
	g.lock()
	if p.pose in ["asleep", "lie"]: p.pose = "stand"
	g.face(p, g.norb)
	g.face(g.norb, p)
	await s.say(w, Fresh.of(COME[w]))
	await go(g, [w, G.hero], "home")
	g.loose()


## He's in somebody's shop to look at a thing, they've got something to say about it, and they're out the front.
static func _back_in(g: Game, talk: Array) -> void:
	for w: String in COME:
		var p: Person = g.place.folk.get(w)
		if p == null or not p.has_meta("home") or p.has_meta("cast") or not talk.any(func(l: Array) -> bool: return l[0] is String and l[0] == w): continue
		var home: Vector3 = p.get_meta("home")[0]
		if g.place.room_of(home) != g.place.room_of(g.norb.position) or p.position.distance_to(home) < 1.6: continue
		Sound.play("door", -8.0)
		g.lock() # or he can start the same talk again while they walk
		await _home(g, p, [])
		g.loose()


## How far it is on foot.
static func steps(p: Place, a: Vector3, b: Vector3) -> float:
	var far := 0.0
	for q in p.path(a, b):
		far += a.distance_to(q)
		a = q
	return far


## Where somebody stands to talk to who's at that spot: near enough, with nothing but a counter in between, on the side he's come from.
static func before(p: Place, at: Vector3, from: Vector3) -> Vector3:
	var best := from
	var least := INF
	for r: float in [1.3, 1.8, 2.3]:
		for i in 12:
			var by := p.nearest_free(at + Vector3(r, 0, 0).rotated(Vector3.UP, i * PI / 6.0))
			if by.distance_to(at) < 1.0 or by.distance_to(at) > 2.6 or p.room_of(by) != p.room_of(at): continue
			var far := steps(p, from, by)
			if far > 0.0 and far < least:
				least = far
				best = by
	return best


## It's late, and it's shut. But it's her door, and she's got the key. It shuts again behind him (keys.gd).
static func _let_in(p: Place, at: Vector3) -> void:
	for d: Dictionary in p.doors:
		var q: Dictionary = Keys.LOCKS.get(d.id, {})
		if q.is_empty() or q.place != p.key or d.lock != q.get("shut", "") or not (q["in"] as Rect2).has_point(Vector2(at.x, at.z)): continue
		p.unlock(d.id)
		Keys.padlock(d.leaf, false)
		Sound.play("door", -8.0)


## Both of them to where the first one works.
static func _home(g: Game, w: Person, with: Array) -> void:
	var here := g.place
	var home: Array = w.get_meta("home")
	var at: Vector3 = home[0]
	var spots := [here.nearest_free(at)]
	for n: String in with: spots.append(before(here, at, who(g, n).position))
	var all: Array = [w] + with.map(func(n: String) -> Person: return who(g, n))
	g.hush()
	_let_in(here, at)
	if steps(here, w.position, at) > FAR:
		await g.ui.fade(1.0, 0.3)
		for i in all.size():
			_up(g, all[i])
			all[i].position = spots[i]
		here.enter(g.norb.position)
		g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)
		await g.ui.fade(0.0, 0.35)
	else:
		var left := [all.size()]
		for i in all.size(): _one(g, all[i], spots[i], i * 0.35, left)
		while left[0] > 0 and g.place == here: await g.get_tree().process_frame
	if g.place != here or not is_instance_valid(w): return
	w.position = at
	w.pose = home[2]
	w.turn(home[1])
	for i in range(1, all.size()): g.face(all[i], w)


static func go(g: Game, names: Array, what: String) -> void:
	var here := g.place
	if what == "home":
		var w := who(g, names[0])
		if w and w.has_meta("home"): await _home(g, w, names.slice(1))
		elif g.robot: push_error("ROBOT FAILED: %s has no home to go to" % names[0])
		return
	var to_norb := what == G.hero
	if not to_norb and not here.things.has(what):
		if g.robot and not anywhere: push_error("ROBOT FAILED: %s can't go to the %s, there isn't one in %s" % [names[0], what, here.key])
		return
	if to_norb:
		for n: String in names: _fetch(g, n)
	var at: Vector3 = beside(here, g.norb.position, who(g, names[0]).position if who(g, names[0]) else g.norb.position) if to_norb else before(here, here.things[what].at, who(g, names[0]).position) if what.begins_with("@") and who(g, names[0]) else front(here, what)
	var left := [0]
	var taken := []
	g.hush()
	for i in names.size():
		var p := who(g, names[i])
		if p == null:
			if g.robot and not anywhere: push_error("ROBOT FAILED: %s isn't here to go to the %s" % [names[i], what])
			continue
		var to := at if i == 0 else beside(here, g.norb.position if to_norb else at, p.position, taken)
		taken.append(to)
		left[0] += 1
		_one(g, p, to, i * 0.35, left)
	while left[0] > 0 and g.place == here: await g.get_tree().process_frame
	if g.place != here: return
	for i in names.size():
		var p := who(g, names[i])
		if p == null: continue
		if to_norb: g.face(p, g.norb)
		else: p.face_to(here.things[what].node.global_position)
		if i == 0 and not to_norb: p.set_meta("at_work", what)
	if to_norb: g.face(g.norb, who(g, names[0]))


const SHOWN := 7.0 # as much of a long walk as anybody wants to watch

## Somebody he's called for who's streets away, or indoors: they come round the corner.
static func _fetch(g: Game, n: String) -> void:
	if who(g, n) and who(g, n).position.distance_to(g.norb.position) < SHOWN * 2.0: return
	var here := g.place
	var from := g.norb.position
	for i in 12:
		var by := here.nearest_free(g.norb.position + Vector3(SHOWN, 0, 0).rotated(Vector3.UP, i * PI / 6.0))
		if here.room_of(by) == here.room_of(g.norb.position) and steps(here, by, g.norb.position) > 0.0 and steps(here, by, g.norb.position) < SHOWN * 1.6:
			from = by
			if from.distance_to(g.norb.position) > SHOWN * 0.7: break
	var p := who(g, n)
	if p == null: p = here.folk.get(n)
	if p == null: p = here.person(n, from.x, from.z, 0)
	_up(g, p)
	p.position = from


## Somebody comes over from wherever he is. If that's a long way, it's only the last few steps that show.
static func over(g: Game, p: Person) -> void:
	if p.position.distance_to(g.norb.position) < 3.0: return
	var to := beside(g.place, g.norb.position, p.position)
	var way := g.place.path(p.position, to)
	var left := 0.0
	var i := way.size() - 1
	while i > 0 and left < 6.0:
		left += way[i].distance_to(way[i - 1])
		i -= 1
	g.lock()
	if i > 0: p.position = way[i]
	await g.walk(p, to, 2.4)
	g.face(p, g.norb)
	g.face(g.norb, p)
	g.loose()


static func _one(g: Game, p: Person, to: Vector3, late: float, left: Array) -> void:
	_up(g, p)
	if p.position.distance_to(to) > 0.7:
		if late > 0.0: await g.wait(late)
		await g.walk(p, to, 2.6)
		if g.robot and is_instance_valid(p) and p.position.distance_to(to) > 1.0: push_error("ROBOT FAILED: %s couldn't get there (%s)" % [p.who, to])
	left[0] -= 1


## Onto their feet, and they're with him now, and not out for a walk.
static func _up(g: Game, p: Person) -> void:
	if p != g.norb and not p.has_meta("home"): p.set_meta("home", [p.position, p.rotation.y, p.pose])
	if p.pose in ["sit", "lie", "asleep", "ground", "type"]:
		p.pose = "stand"
		p.position = g.place.nearest_free(Vector3(p.position.x, 0, p.position.z))
	if p == g.norb: return
	p.set_meta("stays", true)
	if p.has_meta("out"): p.remove_meta("out")
	if p.has_meta("stroll"): p.remove_meta("stroll")


# ================================================================ the robot looks

const HEARD := 7.0 # nobody has a talk from farther off than this
const SHOUTED := 14.0 # an announcer can
const CALLED := 5.5 # from the next room
const INSIDE := "(from inside)" # through the front door

## What somebody can't say unless they're where, or how, they say they are: [the words, what has to be true, as a word below].
const SAYS := [["I'm sitting down", "sits"], ["this kitchen", "kitchen"], ["In she goes", "stove"], ["Close the door", "indoors"], ["behind this counter", "indoors"], ["leave the register", "indoors"], ["Here's your ", "near"], ["Here. ", "near"], ["Here you are", "near"]]


## Every line of a case, when the robot plays it. Whoever's talking is up, and near enough, and doing what the line says.
## A telephone that's rung, or a letter that's been opened, and it can be anybody, from anywhere.
static func check(g: Game, p: Person, name_: String, words: String, lines: Array) -> void:
	if anywhere: return
	var why := misplaced(g, p, words)
	if p == null and not by_hand and g.place.folk.has(name_) and not lines.any(func(l: Array) -> bool: return l[0] == null and l[1] in ["ring", "paper"]): why = "is at the other end of town, %s, and he's at %s, following %s, in %s" % [g.place.folk[name_].position.round() if is_instance_valid(g.place.folk[name_]) else "gone", g.norb.position.round(), G.follow, g.story._doing]
	if why != "": push_error("ROBOT FAILED: %s %s, at %.1f, for \"%s\"" % [name_, why, G.hour, words.left(60)])


static func misplaced(g: Game, p: Person, words: String) -> String:
	if p == null or not is_instance_valid(p): return "" # on the telephone, or behind a door
	var here := g.place
	if p != g.norb:
		if p.pose in ["asleep", "lie"]: return "talks lying down"
	if words.begins_with(INSIDE):
		if here.room_of(p.position) < 0: return "is outdoors"
		return "is %.0f m away" % p.position.distance_to(g.norb.position) if p.position.distance_to(g.norb.position) > SHOUTED else ""
	if p != g.norb and not by_hand:
		var far := p.position.distance_to(g.norb.position)
		if far > (SHOUTED if words == words.to_upper() else HEARD): return "is %.0f m away" % far
		if far > CALLED and here.room_of(p.position) != here.room_of(g.norb.position): return "is in another room"
	for q: Array in SAYS:
		if not words.contains(q[0]): continue
		match q[1]:
			"near": if p != g.norb and not by_hand and p.position.distance_to(g.norb.position) > 3.2: return "is too far off to hand it over"
			"sits": if p.pose != "sit": return "isn't sitting"
			"indoors": if here.room_of(p.position) < 0: return "is outdoors"
			"kitchen": if not here.things.has("stove") or here.room_of(here.things["stove"].at) != here.room_of(p.position): return "isn't in the kitchen"
			"stove": if not here.things.has("stove") or p.position.distance_to(here.things["stove"].at) > 1.8: return "isn't at the stove"
	return ""

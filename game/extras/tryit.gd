class_name TryIt
extends RefCounted
## Things that anybody would try, wherever they are in town: a bench is for sitting on, a swing swings, a piano plays and a hoop's
## there to be missed. Every one of them that nobody else has given a use to gets it here, by what kind of prop it is.
##
## Sitting: he stays there for as long as he likes, and he's up as soon as he walks. He gets his breath back, and his nerve. Out
## in the street, pressing it again lets an hour go by, for when a shop's shut.
##
## Extras.box("tryit"): shots, in (at the hoops), wishes, tramp (he's looked at the trampoline behind Custard Street).

## How high the seat is over the one his sitting is made for, how far forward he sits, and how far to the side there's still room.
const SEATS := {"bench": ["A bench", -0.02, 0.06, 0.5], "waitbench": ["A bench", -0.02, 0.06, 0.4], "pew": ["A long bench", -0.02, 0.06, 0.65], "stool": ["A stool", 0.2, 0.0, 0.0],
	"chair": ["A chair", 0.0, 0.04, 0.0], "armchair": ["An armchair", 0.04, 0.1, 0.0], "couch": ["A couch", 0.04, 0.1, 0.55], "lawnchair": ["A lawn chair", -0.08, 0.04, 0.0], "logseat": ["A log", -0.06, 0.0, 0.0]}
const OTHERS := {"drinker": ["Drinking fountain", 1.1], "newsbox": ["Newspaper box", 1.1], "swing": ["Swings", 1.7], "slide": ["A slide", 1.7], "hoop": ["A basketball hoop", 2.2], "piano": ["A piano", 1.4], "tub": ["The bathtub", 1.4]}
## Places that aren't for sitting about in.
const NOT := ["ship", "cell", "dream", "sim", "plant", "bunker"]

const SAYS := {
	"bench": ["I'm not resting. I'm holding this bench down.", "From here you can see the whole street. That's either a bench or a lookout.", "Somebody's carved \"J + ?\" in it. I hope J found out.", "My feet stopped talking. They'd had a lot to say.",
		"A bench is a couch that trusts everybody.", "Nobody ever asks a man on a bench what he's doing. I should've bought one years ago.", "There's room for one more. I'll put my hat there. It's been a long day for the hat."],
	"night": ["It's a different bench at night. It's cooler, and it's got better secrets.", "One window's still lit, up the street. So that's two of us.", "I can hear the streetlight. It's got one note, and it's holding it.", "Nobody's out. I've finally got a whole town to myself."],
	"wet": ["It's wet. Now I'm wet too. We've reached an agreement.", "I sat in a puddle. On purpose, if anybody asks."],
	"pew": ["It's a long bench. It wants company. It's got me.", "The back's straight. It's sitting up better than I am.", "You could lie down on this, if nobody was looking. Somebody's always looking.", "Everybody who sits here is waiting for something. I'm waiting to find out what."],
	"stool": ["It turns! It turns all the way around. I've been behind me the whole time.", "My feet don't reach. It's like being six, with better pockets.", "No back on it. You've got to watch your own.", "I'm at counter height. I feel like a salt shaker."],
	"chair": ["It's a good chair. It doesn't roll, so you know where you left it.", "This one's got a wobble. I put a coupon under the leg. You're welcome.", "It isn't my chair. My chair would know.", "I sat down, and I said \"ahh\". It's started. I'm my mother."],
	"soft": ["Oh, that's soft. That's how they get you.", "It's still warm. I'm choosing not to follow that up.", "I went down further than I meant to. I can see the ceiling.", "There's a spring in the left side. It's got opinions."],
	"lawnchair": ["It made a noise. The chair did. I want that on record.", "I'm in somebody's lawn chair. If they come out, I'm a relative.", "This is what they do all summer? They just sit outside? With no roof?", "It's holding me with five strips and good intentions."],
	"logseat": ["It's a log. It's been sitting here longer than anybody.", "It's bumpy, and there's an ant with a route planned. I've moved over."],
	"drinker": ["It's cold. It goes straight to the middle of your head. Everything's clearer now.", "It came up higher than I was ready for. My hat got some.", "I had seven gulps. I count them. You should always know how much water you've got.", "It hums when you drink. It hums when you don't, too. I waited."],
	"swing": ["Higher than last time. I could nearly see over the fence. I could nearly see WHY there's a fence.", "I closed my eyes at the top. It's a lot like being picked up, but they give you back.", "I didn't jump off at the end. I got off, like a gentleman."],
	"slide": ["It's shorter than it looks from the top. Most things are.", "I went down facing front. I like to see what's coming.", "Three seconds. I'd planned what to think about, and I didn't get to it."],
	"piano": ["That one's a C. Or it's near enough that nobody's going to press charges.", "I played a high one. Somewhere, a dog looked up.", "Half a song, that's all Dad ever learned. I've got one note of it. I'll find the rest.", "I played a low one. The whole room leaned in."],
	"tub": ["It's still warm. So somebody's been in it. It was Mom. I've closed that case.", "I put one finger in. One finger's plenty. It'll tell the rest.", "It's full. She never leaves it full. ...She's soaking a tablecloth. I've said sorry to it."],
	"in": ["It went in. It WENT IN. Did anybody... no. Of course not.", "Straight through. It didn't even touch the sides. I've gone tingly.", "In. That's science. I just let go of it at the right time."],
	"out": ["It hit the rim, and it thought about it.", "Over the top. That's a home run, in the other one.", "Not even close. It went where it wanted. I respect that.", "The wind took it. There's always some wind up there."],
	"wish": ["That's one dollar. I wished for... no. You can't say. That's how they void it.", "It went \"plip\". That's a receipt.", "I wished for the same thing as always. She's still got the light on for him.", "I asked for a sign. Then I saw there's a sign. \"PLEASE DON'T.\"", "I didn't wish for me, that time. I felt taller all the way to the sidewalk."],
	"bounce": ["The sign says no jumping. That was hopping, several times, upward.", "I was up there long enough to have a thought. It was \"roof\".", "My hat came down after I did. We've agreed not to discuss it.", "Boing. That's not a sound I make. That's the sound it makes when I'm right."],
	"later": ["That's an hour. I counted most of it.", "An hour's gone by. It went past slowly, and it nodded.", "I thought about one thing for a whole hour. It was gravel.", "Nothing happened for an hour. I got ALL of it."]}
const FACTS := ["A park bench is the only furniture that's allowed to stay out all night.", "You never sit down in the same river twice. You shouldn't sit in it once.",
	"The first basketball hoop was a peach basket. Somebody had to go up a ladder every time. Ask who paid for the ladder.", "People throw about three thousand dollars a day into one fountain in Rome. That's not wishing. That's a payroll."]

static var _on := "" # what he's sitting on
static var _was := Vector3.ZERO # and where he was standing before


static func box() -> Dictionary: return Extras.box("tryit")


static func say(k: String) -> String: return Fresh.of(SAYS[k])


static func people(p: Place) -> void:
	_on = ""
	if p.key in NOT or G.hero != "Norb": return
	var used := {} # what somebody's already given a use to
	for id: String in p.things: used[p.things[id].node] = id
	for n: Node in p._still.get_children():
		if not n is Node3D or not n.has_meta("kind") or n.is_queued_for_deletion(): continue
		var kind: String = n.get_meta("kind")
		if kind == "swing" and not n.has_meta("ty_seats"): _hang(p, n)
		if used.has(n) or not SEATS.has(kind) and not OTHERS.has(kind): continue
		if kind == "tub" and p.key != "pudding": continue
		var id := "ty_%s_%d_%d" % [kind, roundi(n.position.x * 10.0), roundi(n.position.z * 10.0)]
		if p.things.has(id) or n.position.y > 0.3: continue
		if SEATS.has(kind):
			p.add_thing(id, n, SEATS[kind][0], SAYS[_words(kind)][0], 0.65 + float(SEATS[kind][3]))
			p.things[id].seat = kind
		else:
			p.add_thing(id, n, OTHERS[kind][0], SAYS[{"hoop": "out", "newsbox": "bench"}.get(kind, kind)][0], OTHERS[kind][1])


static func _words(kind: String) -> String: return {"waitbench": "bench", "armchair": "soft", "couch": "soft"}.get(kind, kind)


## Which kind of thing it is, if it's one that works the same wherever it stands.
static func _kind(id: String) -> String:
	var q: Dictionary = Game.me.place.things.get(id, {}) if Game.me and Game.me.place else {}
	return q.node.get_meta("kind", "") if q.has("node") and is_instance_valid(q.node) else ""


static func verb(id: String) -> String:
	if id == _on and _on != "": return "Let an hour go by"
	if id.begins_with("ty_"):
		if Game.me.place.things[id].has("seat"): return "Sit down"
		match _kind(id):
			"drinker": return "Have a drink"
			"newsbox": return "Read the paper"
			"slide": return "Go down the slide"
			"hoop": return "Take a shot"
			"tub": return "Test the water"
	if id == "bsc_tramp" and box().has("tramp"): return "Have a bounce"
	match _kind(id):
		"swing": return "Have a swing"
		"piano": return "Play one note"
	return ""


# ---------------------------------------------------------------- sitting down

static func down(g: Game) -> bool: return _on != "" and g.norb != null and g.norb.pose == "sit" and g.place.things.has(_on)


## Whether an hour can go by out here, with the story not minding.
static func _can_wait(g: Game) -> bool:
	return g.place.inside < 0 and Hours.going(g) and g.guards.is_empty() and Trouble.ev.is_empty() and (Hours.whole() or g.hour + 1.0 <= Hours._till(g))


## What's added to how far off a seat is, for Game._nearest: anything else comes first, and he's got to be looking at it.
static func shy(g: Game, id: String) -> float:
	if down(g): return (0.0 if _can_wait(g) else 99.0) if id == _on else 0.3 if id.begins_with("@") else 99.0
	if not g.place.things[id].has("seat"): return 0.0
	var to: Vector3 = (g.place.things[id].at - g.norb.position) * Vector3(1, 0, 1)
	if to.length() > 0.1 and g.norb.facing().dot(to.normalized()) < 0.6 or not g.guards.is_empty() or _room(g.place, id) == null: return 99.0
	return 0.8


## Where on it there's nobody, or null.
static func _room(p: Place, id: String) -> Variant:
	var n: Node3D = p.things[id].node
	if not is_instance_valid(n): return null
	var s: Array = SEATS[p.things[id].seat]
	for by: float in ([0.0, s[3], -s[3]] if s[3] > 0.0 else [0.0]):
		var at: Vector3 = n.position + Vector3(by, 0, s[2]).rotated(Vector3.UP, n.rotation.y)
		var free := true
		for who: String in p.folk:
			var q: Variant = p.folk[who]
			if is_instance_valid(q) and ((q.position - at) * Vector3(1, 0, 1)).length() < 0.55: free = false
		if free: return at + Vector3(0, s[1], 0)
	return null


## Which way he faces on a stool: whatever it's been pulled up to, and if that's nothing, the way he was going.
static func _to_counter(g: Game, at: Vector3) -> float:
	var way := g.norb.facing()
	var best := way
	var most := -INF
	for to: Vector3 in [Vector3.FORWARD, Vector3.BACK, Vector3.LEFT, Vector3.RIGHT]:
		var there := at * Vector3(1, 0, 1) + to * 0.9
		if not g.place.grid.is_point_solid(g.place.cell(there)): continue
		if g.place.things.keys().any(func(k: String) -> bool: return g.place.things[k].get("seat", "") == "stool" and (g.place.things[k].at * Vector3(1, 0, 1)).distance_to(there) < 0.6): continue
		if way.dot(to) > most:
			most = way.dot(to)
			best = to
	return atan2(best.x, best.z)


static func _sit(g: Game, id: String) -> void:
	var at: Variant = _room(g.place, id)
	if at == null:
		g.bark("Somebody's got there first.")
		return
	_was = g.norb.position
	_on = id
	g._going = Vector3.ZERO
	g.route = PackedVector3Array()
	g.norb.position = at
	g.norb.turn(_to_counter(g, at) if g.place.things[id].seat == "stool" else g.place.things[id].node.rotation.y, true)
	g.norb.speed = 0.0
	g.norb.pose = "sit"
	G.nerve = maxf(0.0, G.nerve - 0.3)
	Sound.play("creak", -16.0)
	var kind := _words(g.place.things[id].seat)
	if g.place.inside < 0 and g.place.sky and kind == "bench":
		if g.weather.amount > 0.4 and not g.place.snow: kind = "wet"
		elif Hours.dark(g.hour): kind = "night"
	g.bark(say(kind))


## He's walked, or been moved, so he's not on it any more.
static func tick(g: Game, _dt: float) -> void:
	if _on == "": return
	if g.norb.pose == "sit" and g.place.things.has(_on): return
	if g.place.things.has(_on) and (g.norb.position - g.place.things[_on].at).length() < 1.6: g.norb.position = g.place.nearest_free(_was)
	_on = ""


static func _wait(g: Game) -> void:
	var to := g.hour + 1.0
	g.lock()
	await g.ui.fade(1.0, 0.7)
	if to >= 24.0: Hours._midnight()
	g.set_hour(fposmod(to, 24.0), true)
	G.nerve = 0.0
	Astir.turn()
	await g.wait(0.4)
	g.ui.fade(0.0, 0.7)
	await g.wait(0.4)
	g.loose()
	g.bark(say("later"))


# ---------------------------------------------------------------- the rest

static func use(s: Story, id: String) -> bool:
	var g := s.g
	if _on != "" and id == _on:
		if _can_wait(g): await _wait(g)
		return true
	var kind := _kind(id)
	if id == "bsc_tramp" and box().has("tramp"):
		await bounce(g, g.place.things[id].node)
		return true
	if id == "bsc_tramp": box()["tramp"] = 1
	if kind == "piano": # wherever it is, and whatever he's got to say about it
		Sound.play("ding", -4.0, pow(2.0, ([0, 2, 4, 5, 7, 9, 11, 12].pick_random() - 5) / 12.0))
	if kind == "swing":
		await _swing(g, g.place.things[id].node, "" if not id.begins_with("ty_") else say("swing"))
		return id.begins_with("ty_") # the ones with a story to them tell it afterwards
	if not id.begins_with("ty_"): return false
	if g.place.things[id].has("seat"):
		_sit(g, id)
		return true
	match kind:
		"drinker":
			Sound.play("splash", -16.0, 1.6)
			Wind.left = 1.0
			g.bark(say("drinker"))
		"newsbox": await s._paper()
		"slide": await _slide(g, g.place.things[id].node)
		"hoop": await shoot(g, g.place.things[id].node)
		"piano": g.bark(say("piano"))
		"tub":
			Sound.play("splash", -16.0, 1.4)
			g.bark(say("tub"))
		_: return false
	return true


## He's on something for a few seconds. f says where he is after that long, and then he's back where he was, or at `off`.
static func _ride(g: Game, secs: float, f: Callable, off: Variant = null) -> void:
	var n := g.norb
	var was := n.position
	g.lock()
	n.speed = 0.0
	if g.robot:
		for i in 5: f.call(secs * i / 4.0)
	else:
		var t := 0.0
		while t < secs and is_instance_valid(n) and g.norb == n:
			await g.get_tree().process_frame
			if not is_instance_valid(g) or not g.is_inside_tree(): return # he's quit, halfway through
			if g.get_tree().paused: continue
			t += g.get_process_delta_time()
			f.call(minf(t, secs))
	g.loose()
	if not is_instance_valid(n) or g.norb != n: return
	n.pose = "stand"
	n.speed = 0.0
	n.position = g.place.nearest_free(was if off == null else off)
	n.rotation.x = 0.0
	n.rotation.z = 0.0
	G.nerve = maxf(0.0, G.nerve - 0.25)


## Seats that move, for a swing that's been put up without any ({"bare": 1}).
static func _hang(p: Place, n: Node3D) -> void:
	var l: Array = []
	for x: float in [-0.6, 0.6]:
		var q := Kit.prop("ty_seat")
		q.position = Vector3(x, 2.3, 0)
		n.add_child(q)
		l.append(q)
	n.set_meta("ty_seats", l)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "ty_seat": return false
	m.size = Vector3.ZERO
	for x: float in [-0.2, 0.2]: m.bar(Vector3(x, 0, 0), Vector3(x, -1.8, 0), 0.01, Color("8a9298"), 0, 0, 4)
	m.box(Vector3(0, -1.8, 0), Vector3(0.46, 0.04, 0.2), Color("26242a"))
	return true


static func _swing(g: Game, n: Node3D, line: String) -> void:
	var l: Array = n.get_meta("ty_seats", [])
	if l.is_empty(): return
	var seat: Node3D = l[0]
	for q: Node3D in l: if q.global_position.distance_to(g.norb.position) < seat.global_position.distance_to(g.norb.position): seat = q
	var top: Vector3 = seat.global_position
	var turn := n.rotation.y
	var last := [0]
	await _ride(g, 8.0, func(t: float) -> void:
		var a := sin(t * 2.4) * minf(t * 0.16, 0.8) * clampf((8.0 - t) / 1.6, 0.0, 1.0)
		seat.rotation.x = a
		g.norb.pose = "sit"
		g.norb.turn(turn, true)
		g.norb.rotation.x = a
		g.norb.position = top + (Vector3(0, -1.78 * cos(a), -1.78 * sin(a)) + Vector3(0, -0.5, 0).rotated(Vector3.RIGHT, a)).rotated(Vector3.UP, turn)
		if int(t * 2.4 / PI) != last[0]:
			last[0] = int(t * 2.4 / PI)
			Sound.play("creak", -17.0, 1.3))
	if not is_instance_valid(g): return
	if is_instance_valid(seat): seat.rotation.x = 0.0
	if line != "": g.bark(line)


static func _slide(g: Game, n: Node3D) -> void:
	var b := Basis(Vector3.UP, n.rotation.y)
	Sound.play("steps", -14.0)
	await _ride(g, 3.0, func(t: float) -> void:
		g.norb.turn(n.rotation.y, true)
		if t < 1.4:
			g.norb.pose = "stand"
			g.norb.speed = 1.2
			g.norb.position = n.position + b * Vector3(0, 0, -1.3).lerp(Vector3(0, 1.6, -0.75), t / 1.4)
		else:
			g.norb.speed = 0.0
			g.norb.pose = "sit"
			var k := pow(clampf((t - 1.6) / 1.2, 0.0, 1.0), 2.0)
			g.norb.position = n.position + b * Vector3(0, lerpf(1.18, -0.2, k), lerpf(-0.5, 1.4, k)), n.position + b * Vector3(0, 0, 1.9))
	if not is_instance_valid(g): return
	g.bark(say("slide"))



## On a trampoline, once he's said that he won't.
static func bounce(g: Game, n: Node3D) -> void:
	var last := [-1]
	await _ride(g, 5.6, func(t: float) -> void:
		var hop := int(t / 0.8) # seven of them, and the middle one's the best
		if hop != last[0]:
			last[0] = hop
			Sound.play("thump", -14.0, 1.5)
		var k := fposmod(t, 0.8) / 0.8
		g.norb.pose = "stand"
		g.norb.position = n.position + Vector3(0, 0.6 + 4.0 * k * (1.0 - k) * [0.3, 0.6, 0.9, 1.3, 1.0, 0.6, 0.3, 0.0][mini(hop, 7)], 0))
	if not is_instance_valid(g): return
	g.bark(say("bounce"))


## One shot at a hoop, from wherever he is. The rim's 1.92 up, and a bit out from the post.
static func shoot(g: Game, n: Node3D) -> void:
	var rim := n.position + Vector3(0, 1.95, 0.36).rotated(Vector3.UP, n.rotation.y)
	var shots := int(box().get("shots", 0)) + 1
	var good := shots % 7 == 3 or randf() < 0.3
	box()["shots"] = shots
	if good: box()["in"] = int(box().get("in", 0)) + 1
	var ball := Kit.prop("pk_thing", {"k": "ball"})
	ball.scale = Vector3.ONE * 1.6
	g.place.add_child(ball)
	var from := g.norb.position + Vector3(0, 1.5, 0)
	var to := rim if good else rim + Vector3([-0.4, 0.4].pick_random(), 0.1, 0.0).rotated(Vector3.UP, n.rotation.y)
	g.lock()
	g.norb.face_to(rim)
	g.norb.act = ""
	Sound.play("whoosh", -10.0)
	var t := 0.0
	while t < 1.5 and is_instance_valid(ball):
		var k := minf(t / 0.8, 1.0)
		if k < 1.0: ball.position = from.lerp(to, k) + Vector3(0, sin(k * PI) * 1.1, 0)
		else: ball.position = to + (Vector3.ZERO if good else (to - rim) * (t - 0.8) * 2.0) + Vector3(0, -maxf(0.0, t - 0.8) * maxf(0.0, t - 0.8) * 4.2, 0)
		ball.position.y = maxf(ball.position.y, 0.12)
		if g.robot: t += 0.5
		else:
			await g.get_tree().process_frame
			if not is_instance_valid(g) or not g.is_inside_tree(): return # he's quit, halfway through
			if g.get_tree().paused: continue
			t += g.get_process_delta_time()
	if is_instance_valid(ball): ball.queue_free()
	Sound.play("good" if good else "bonk", -8.0)
	g.loose()
	g.bark("That's %d in, out of %d. I'm keeping the average to myself." % [int(box().get("in", 0)), shots] if shots % 5 == 0 else say("in" if good else "out"))


## A dollar down a wishing well.
static func wish(g: Game) -> void:
	if not Purse.spend(1):
		g.bark("I haven't got a dollar. I wished anyway. I'll owe it.")
		return
	box()["wishes"] = int(box().get("wishes", 0)) + 1
	Sound.play("splash", -12.0, 1.7)
	G.nerve = 0.0
	g.bark(say("wish"))


static func robot(g: Game) -> void:
	await g.go("pudding", "porch")
	var p := g.place
	var kinds := {}
	for id: String in p.things:
		if id.begins_with("ty_") and not kinds.has(_kind(id)): kinds[_kind(id)] = id
	for k: String in ["bench", "pew", "stool", "chair", "lawnchair", "drinker", "newsbox", "swing", "slide", "hoop", "tub"]:
		if not kinds.has(k): push_error("ROBOT FAILED: nowhere in town has a %s to try" % k)
	var hour := g.hour
	for k: String in kinds:
		var id: String = kinds[k]
		g.norb.position = p.nearest_free(p.things[id].at)
		var was := g.norb.position
		if k == "newsbox": continue # that's a page he has to shut
		await g.story.use(id)
		if p.things[id].has("seat"):
			if not down(g): push_error("ROBOT FAILED: he can't sit on a " + k)
			if k == "bench":
				if _can_wait(g):
					await g.story.use(id)
					if absf(fposmod(g.hour - hour, 24.0) - 1.0) > 0.2: push_error("ROBOT FAILED: an hour didn't go by, %s to %s" % [hour, g.hour])
				elif Hours.going(g) and Hours.whole(): push_error("ROBOT FAILED: he can't wait on a bench")
			g.norb.pose = "stand"
			tick(g, 0.0)
		if _on != "" or p.hits(g.norb.position, 0.2) or k not in ["slide"] and g.norb.position.distance_to(was) > 1.5: push_error("ROBOT FAILED: he's stuck on a " + k)
		if g.busy > 0: push_error("ROBOT FAILED: %s never let go of him" % k)
	await bounce(g, p.things.bsc_tramp.node)
	if p.hits(g.norb.position, 0.2) or g.norb.position.y > 0.1: push_error("ROBOT FAILED: he never came down off the trampoline")
	var cash := Purse.cash()
	Purse.earn(null, 1)
	wish(g)
	if Purse.cash() != cash: push_error("ROBOT FAILED: a wish isn't a dollar")

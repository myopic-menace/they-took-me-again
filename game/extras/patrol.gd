class_name Patrol
extends RefCounted
## The Sheriff's rounds. From nine till one he isn't at his desk: he's out in the cruiser, slowly, and if his headlights find Norb he pulls up
## and asks what he's doing out. The first time it's only a question. After that he wants a reason, and what works on him is whatever saves him
## a form. A bad one costs Norb a short ride back the way he came, and the third bad one in a day is a call to his mother (mom_ride.gd).
## He can be seen coming a street off. Anywhere to hide will do, or a side street, or creeping along out of the lights.
##
## Anybody else who has the law called on him: `await Patrol.pinched(s, "He was in the bakery, Barb.")`. True if his mother's been, and then
## he's at home. False if he wasn't sent anywhere, and that's up to them.
##
## Extras.box("patrol"): asked (how many times he's had to have a reason), met, knows (he's said why he drives around), night, tonight, by (how often he's gone right past).

const DALE := "Sheriff Buckley"
const FROM := 21.0
const TILL := 1.0
const CLOSED := 3 # cases, before any of it
const SLOW := 3.1
const LIGHTS := 10.0 # metres
const WIDE := 0.5 # and to either side, in radians
const FACTS := [["night", "Police cars are black and white so you can see them at night AND in the snow. They've thought about it. That's what worries me."],
	"The Sheriff's car has got a pillow on the dash. It's not for sleeping. It's for the hat. I asked."]

const FIRST := [[DALE, "Evening, son. Do you know what time it is?"], ["Norb", "{clock}."], [DALE, "Thank you. This one's said four since the spring."], [DALE, "What are you doing out?"]]
const REASONS := [
	["\"Walking.\"", "On purpose? I'll put \"exercise\". Nobody's going to believe me."],
	["\"Investigating.\"", "Me too. What've you got? ...No. Same here."],
	["\"What are YOU doing out?\"", "Nine till one, every night. Then I check on the diner. It's usually fine."]]
const FIRST_OUT := [DALE, "Mind how you go. Next time I'll want a reason, son. There's a box for it."]

## What he asks, what lets him off the form, and two that don't.
const ASKS := [
	["What's the reason tonight, son?",
		["\"I couldn't sleep.\"", "There's no form for that. I've looked. I'd be on it."],
		["\"I'm following a man.\"", "Then that's two forms, son. One for him."],
		["\"There's something in the sky.\"", "That's the gas form. It's the long one."]],
	["Somebody rang in a suspicious man. Long coat. Hat. Talking to a hedge.",
		["\"Did they say which way he went?\"", "...They didn't. That's a good question. I'll go and look."],
		["\"It wasn't a hedge.\"", "So you were there."],
		["\"What did the hedge say?\"", "It hasn't come forward, son. You'll have to do."]],
	["I've got a quota, son. One suspicious person a night.",
		["\"Have you tried Brad?\"", "...He does point a lot."],
		["\"I'm VERY suspicious.\"", "That's what I like about you. No fuss."],
		["\"Put yourself down.\"", "I did that last night. They notice."]],
	["Does your mother know you're out?",
		["\"She said to wear a scarf.\"", "Well, then. That's higher up than me."],
		["\"I'm thirty four.\"", "That isn't what I asked, son."],
		["\"She thinks I'm in the basement.\"", "Then one of us has to tell her. And I've got the car."]],
	["What's in the pockets, son?",
		["\"String.\"", "Same as mine. Carry on."],
		["\"Evidence.\"", "Of what? No, don't. That's a whole drawer."],
		["\"Whose pockets?\"", "The ones with your hands in."]],
	["You're walking like a man who's done something.",
		["\"It's new soles.\"", "Ah. They'll do that. I creaked for a month."],
		["\"I haven't done it yet.\"", "I'll need you to write down the \"yet\"."],
		["\"I'm walking like a man who KNOWS something.\"", "That's the same walk, son. I had to do a course on it."]]]
const BACK := ["Hop in. I'll run you back to where I'd have missed you.", "Come on. We'll call it a warning, and I'll drop you back there a bit.", "Get in, son. I'll put you back where I found you, only earlier."]
const DROPPED := ["There. Now you're somebody else's street.", "This is where you were when I hadn't seen you.", "I never got out of the car. That saves a page."]
const LET := ["Go on, then. I'll say it was a deer.", "Go on. I'll put you down as weather."]
const CALL := "He's been out three times tonight, Barb. He had a different reason every time."

## He's had enough reasons to fill the box, so he says it. Once.
const WHY := [[DALE, "I'm not going to ask tonight, son."], ["Norb", "Is this a trick?"], [DALE, "No. The radio's been quiet since nine."], ["Norb", "That's when you've got to worry."], [DALE, "It's quiet every night. All the years I've driven around till one, I've never caught anybody."],
	["Norb", "You've caught me. You've caught me a lot."], [DALE, "Well. That's it, son. You're the only one who's ever out."], [DALE, "I go around twice, so I don't miss you."]]
const FRIENDS := ["Evening, son. I've got you down as \"present\".", "There you are. I was about to go around again.", "All quiet, son. I checked it twice.", "You're late tonight. I'd started to put \"none\"."]
const LIFT := ["Keep walking", "\"Could you run me home?\""]
const LIFTED := [[["Norb", "Can I put the siren on?"], [DALE, "No, son."], ["Norb", "..."], [DALE, "Once."]], [["Norb", "Do I sit in the back?"], [DALE, "It only opens from the outside. I've been stuck in there myself."]], [["Norb", "What's the hat pillow for?"], [DALE, "It gets tired, son. It's up there all day."]]]

## What he says to somebody who works nights.
const AT_WORK := {"gu": "Evening. All quiet your end?", "hv": "Working late? Good man.", "sc": "Evening, doctor.", "dl": "That's a late parcel. Somebody'll be pleased."}

const COMING := ["Headlights. Slow ones. That's not a man who's going anywhere. That's the law.", "It's the Sheriff. I could be a bush. I've been a bush.", "He drives like he's looking for his glasses. He's looking for me."]
const MISSED := ["He went right by. I'm a rumor.", "He looked straight at me and saw a bush. It's my best work.", "Nobody here, officer. Just the night, breathing.", "Three miles an hour, and he still missed me."]

static var _car := {}
static var _next := 25.0
static var _look := 0.0
static var _near := INF # how close he's been, this time
static var _missed := false # and whether Norb was up to something at the time
static var _trail: Array = [] # where Norb's been walking, newest last
static var _try := false # the robot wants him


static func box() -> Dictionary: return Extras.box("patrol")
static func num(k: String) -> int: return int(box().get(k, 0))
static func knows() -> bool: return bool(box().get("knows", false))


## Whether he's out in it. Nobody who needs him has to go looking: then he's at his desk.
static func out() -> bool:
	return WeeHours.between(FROM, TILL) and WeeHours.on() and Cases.closed() >= CLOSED and not WeeHours.needed(Game.me, DALE) and not Extras.having("no_cars").any(func(f: GDScript) -> bool: return f.call("no_cars", Game.me.place, Game.me.norb.position))


## The night it is, by the evening it began on.
static func night() -> int: return Hours.days() - int(G.hour < 12.0)


static func tonight() -> int: return num("tonight") if num("night") == night() else 0


## He's been called to something, and it's Norb. It counts with the times he's been picked up in the street.
static func pinched(s: Story, why := CALL) -> bool:
	if not MomRide.third("patrol"): return false
	await MomRide.fetch(s, why)
	return true


# ================================================================ the cruiser

static func _is_out() -> bool: return not _car.is_empty() and _car.get("n") != null and is_instance_valid(_car.n)


static func _send(g: Game) -> void:
	_car = Traffic.send(g, "car", {"c": "d8d4c4", "police": 1})
	if not _is_out(): return
	_car["top"] = SLOW
	_car["pick"] = _way
	_near = INF
	_missed = false
	_car.n.add_child(_beam())


## At a corner he goes toward wherever he'd expect somebody, once. Then he's been, and he goes wherever he likes.
static func _way(c: Dictionary, l: Array) -> Dictionary:
	if c.get("been", false): return {}
	var me := Vector2(Game.me.norb.position.x, Game.me.norb.position.z)
	var best: Dictionary = l[0]
	for q: Dictionary in l: if Geometry2D.get_closest_point_to_segment(me, q.a, q.b).distance_to(me) < Geometry2D.get_closest_point_to_segment(me, best.a, best.b).distance_to(me): best = q
	return best


## The light on the road, as far as he can see by it.
static func _beam() -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var lit := Color(1.0, 0.93, 0.68, 0.3)
	var from := Vector3(0, 0.05, 1.9)
	for i in 12:
		var a := lerpf(-WIDE, WIDE, i / 12.0)
		var b := lerpf(-WIDE, WIDE, (i + 1) / 12.0)
		for r: float in [a, b, INF]:
			st.set_color(lit if r == INF else Color(lit, 0.03))
			st.add_vertex(from if r == INF else Vector3(sin(r) * LIGHTS, 0.05, cos(r) * LIGHTS))
	var n := MeshInstance3D.new()
	n.name = "beam"
	n.mesh = st.commit()
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.vertex_color_use_as_albedo = true
	m.render_priority = 110 # after the outlines
	n.material_override = m
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return n


## Whether he can see him from there.
static func sees(g: Game, n: Node3D) -> bool:
	if g.locker != "" or g.place.inside >= 0 or Rooftops.on(): return false
	var d := g.norb.position - n.position
	var off := absf(angle_difference(n.rotation.y, atan2(d.x, d.z)))
	var far := LIGHTS if off < WIDE else 5.0 if off < 1.9 else 2.4
	return d.length() < far * (0.6 if g.norb.sneaking else 1.0) * Traits.noticed() and g.place.clear(n.position, g.norb.position)


static func _drop() -> void:
	if _is_out():
		Traffic._gone(_car)
		Game.me.life.cars.erase(_car)
	_car = {}


# ================================================================ at the station

static func people(p: Place) -> void:
	if p.key == "pudding" and Game.me != null and Game.me.place == p and Game.me.norb != null: _station(p, out())


## It can't be in the yard as well.
static func _station(p: Place, gone: bool) -> void:
	if gone == not p.things.has("copcar"): return
	var at := Vector3(89.0, 0, 31.5)
	if Game.me.norb.position.distance_to(at) < 3.0 or not Game.me.robot and p.seen(at) and p.has_meta("pt_yard"): return
	p.set_meta("pt_yard", true)
	if gone:
		p.set_meta("pt_car", p.things.copcar.duplicate())
		p.remove("copcar")
	elif p.has_meta("pt_car"):
		var t: Dictionary = p.get_meta("pt_car")
		p.put("car", at.x, at.z, 0, {"c": "d8d4c4", "police": 1}, {"id": "copcar", "name": t.name, "look": t.look})


static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if p == null or g.norb == null or p.key != "pudding" or G.hero != "Norb":
		_car = {}
		return
	if g.robot and not _try: return
	_look -= dt
	if _look <= 0.0:
		_look = 0.25
		_station(p, out())
		if p.inside < 0 and not g.tied() and (_trail.is_empty() or _trail[-1].distance_to(g.norb.position) > 1.0):
			if not _trail.is_empty() and _trail[-1].distance_to(g.norb.position) > 6.0: _trail.clear() # he didn't walk there
			_trail.append(g.norb.position)
			if _trail.size() > 60: _trail.pop_front()
	if g.tied() or p.inside >= 0: return
	if not _is_out():
		if not _car.is_empty() and _near > 20.0: _next = minf(_next, 12.0) # he took another street. He'll be around again
		_car = {}
		if not out() or not g.guards.is_empty(): return
		_next -= dt
		if _next > 0.0: return
		_send(g)
		_next = randf_range(70.0, 130.0) if _is_out() else 4.0
		return
	var n: Node3D = _car.n
	var far := n.position.distance_to(g.norb.position)
	if _car.get("been", false): return
	if far < 24.0 and num("coming") < COMING.size() and num("saw") != night() + 1 and p.clear(n.position, g.norb.position) and not Traffic.out_of_sight(g, n.position, 0.0) and g.norb.talking <= 0.0:
		box()["saw"] = night() + 1
		box()["coming"] = num("coming") + 1
		g.bark(COMING[num("coming") - 1])
	if far < 13.0 and (g.locker != "" or g.norb.sneaking): _missed = true
	_near = minf(_near, far)
	if g.guards.is_empty() and sees(g, n):
		_car["been"] = true
		if tonight() >= (1 if Settings.level == 0 or knows() else 2) or g.norb.pose == "ride" or not out():
			Sound.from(n.position, "beepbeep", -12.0, 1.2)
			g.bark(Fresh.of(["Evening, son.", "Still you, then.", "Mind how you go."]), n)
			return
		if AT_WORK.has(Disguise.wearing()): # they've got every reason to be out
			g.bark(AT_WORK[Disguise.wearing()], n)
			return
		await _pull_up(g)
	elif _near < 13.0 and far > _near + 6.0:
		_car["been"] = true
		if not _missed: return
		box()["by"] = num("by") + 1
		Traits.learn("sneak", 4.0)
		if num("by") <= 3 or randf() < 0.4: g.bark(Fresh.of(MISSED))


# ================================================================ what are you doing out?

static func _pull_up(g: Game) -> void:
	var s := g.story
	var c := _car
	g.lock()
	Sound.play("beepbeep", -10.0, 0.8)
	var was := INF
	for i in 40: # he rolls up beside him
		var d: float = c.n.position.distance_to(g.norb.position) if is_instance_valid(c.n) else 0.0
		if d < 5.0 or d > was + 0.05: break
		was = d
		g.face(g.norb, c.n)
		await g.wait(0.1)
	c["halt"] = true
	if is_instance_valid(c.n):
		g.face(g.norb, c.n)
		g.cam((c.n.position + g.norb.position) / 2.0, 9.0)
	await g.wait(0.4)
	if num("night") != night(): box()["tonight"] = 0
	box()["night"] = night()
	box()["tonight"] = num("tonight") + 1
	if not box().has("met"): await _first(g)
	elif knows(): await _friend(g)
	elif num("asked") >= 4:
		box()["knows"] = true
		await g.talk(WHY)
	else: await _ask(s)
	g.hush()
	c["halt"] = false
	c["top"] = 5.0
	if g.place.key == "pudding": g.cam_back()
	g.loose()
	G.save()


static func _first(g: Game) -> void:
	await g.talk(FIRST)
	var i := await g.ask(REASONS.map(func(q: Array) -> String: return q[0]))
	await g.say(DALE, REASONS[i][1])
	await g.say(FIRST_OUT[0], FIRST_OUT[1])
	box()["met"] = true
	g.ui.toast("The Sheriff's rounds", "Nine till one. If his lights find me, he'll want a reason. If I hide or creep, they won't.", UI.AMBER)


static func _ask(s: Story) -> void:
	var g := s.g
	var row: Array = ASKS[num("asked") % ASKS.size()]
	box()["asked"] = num("asked") + 1
	await g.say(DALE, row[0])
	var l := [1, 2, 3]
	if Traits.level("talk") >= 5: l.erase(2) # he can hear for himself that it's a bad one, as in nabbed.gd
	l.shuffle()
	s.right = l.find(1)
	var i := await g.ask(l.map(func(n: int) -> String: return row[n][0]))
	s.right = -1
	await g.say(DALE, row[l[i]][1])
	if l[i] == 1: Sound.play("clue", -8.0)
	elif Settings.level == 0: await g.say(DALE, Fresh.of(LET))
	elif not await pinched(s): await _back(g)


## As far as he walked in the last quarter of a minute or so, and no farther.
static func _back(g: Game) -> void:
	var at := g.norb.position
	for i in range(_trail.size() - 1, -1, -1):
		if _trail[i].distance_to(g.norb.position) > 26.0: break
		at = _trail[i]
	if at.distance_to(g.norb.position) < 8.0: # he's hardly moved
		await g.say(DALE, Fresh.of(LET))
		return
	await g.say(DALE, Fresh.of(BACK))
	g.hush()
	await g.ui.fade(1.0, 0.5)
	_drop()
	g.cam_back()
	g.norb.position = g.place.nearest_free(at)
	g.norb.speed = 0.0
	g.place.enter(g.norb.position)
	g.stage.focus = g.norb.position + Vector3(0, 0.8, 0)
	_trail.clear()
	Sound.play("door", -8.0)
	await g.ui.fade(0.0, 0.5)
	await g.say(DALE, Fresh.of(DROPPED))


static func _friend(g: Game) -> void:
	await g.say(DALE, Fresh.of(FRIENDS))
	g.story.right = 0
	var i := await g.ask(LIFT)
	g.story.right = -1
	if i == 0: return
	await g.talk(LIFTED[num("lifts") % LIFTED.size()])
	box()["lifts"] = num("lifts") + 1
	await g.ui.fade(1.0, 0.5)
	_drop()
	g.cam_back()
	await g.go("pudding", "porch", 180.0)
	await g.ui.fade(0.0, 0.5)


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the Sheriff's rounds, " + t)
	var had: Variant = G.extra.get("patrol")
	var level := Settings.level
	var follow := G.follow
	G.follow = ""
	G.extra.erase("patrol")
	Settings.level = 1
	for row: Array in ASKS: if row.size() != 4: bad.call("not three things to say to \"%s\"" % row[0])
	var cases := G.cases.duplicate()
	for c: Dictionary in Cases.LIST: if Cases.closed() < CLOSED: G.cases[c.id] = -1
	if Cases.closed() < CLOSED or not WeeHours.on(): return bad.call("it's too early for him")
	_try = true
	g.set_hour(15.0, true)
	await g.go("pudding", "porch")
	if out() or not g.place.things.has("copcar"): bad.call("he's out in the middle of the day")
	g.set_hour(22.0, true)
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	_look = 0.0
	tick(g, 0.1)
	if not out(): return bad.call("he isn't out, and it's ten")
	if g.place.things.has("copcar"): bad.call("the cruiser's in two places")
	if not WeeHours.away(g.place.folk.get(DALE)): bad.call("so is he")
	var stand := g.place.nearest_free(Vector3(30, 0, 36.4))
	for turn in 16: # a reason each night, till he says why. Some nights he takes other streets
		if num("asked") >= 4 and knows(): break
		Extras.box("hours")["days"] = 40 + turn
		g.set_hour(22.0, true)
		g.norb.position = stand
		_trail = []
		_drop()
		for i in 30:
			if _is_out(): break
			_send(g)
		if not _is_out(): return bad.call("there's no car")
		for i in 900: # and it finds him
			if _car.get("been", false): break
			await g.wait(0.1)
			if not _is_out(): _send(g) # he took another street
		for i in 400:
			if g.busy == 0: break
			await g.wait(0.1)
	if not box().has("met"): bad.call("he never found him")
	if num("asked") < 4 or not knows(): bad.call("sixteen nights, and he's asked %d times" % num("asked"))
	print("PATROL: asked %d, knows %s, nights %d" % [num("asked"), knows(), num("night")])
	# hiding works, and creeping nearly does
	_drop()
	for i in 30:
		if _is_out(): break
		_send(g)
	if _is_out():
		_car["been"] = true
		var n: Node3D = _car.n
		n.position = Vector3(stand.x, 0, stand.z + 3.0)
		g.norb.position = stand
		n.rotation.y = PI
		if not sees(g, n): bad.call("he's right in the lights")
		g.locker = "hide_x"
		if sees(g, n): bad.call("he can see into a bush")
		g.locker = ""
	# and a bad reason only costs a few steps, unless it's the third
	_trail = range(20).map(func(i: int) -> Vector3: return stand + Vector3(20.0 - i, 0, 0))
	g.norb.position = stand
	await _back(g)
	if g.norb.position.distance_to(stand) > 27.0 or g.norb.position.distance_to(stand) < 7.0: bad.call("he's put down %d metres off" % g.norb.position.distance_to(stand))
	G.extra.erase("mom_ride")
	if await pinched(g.story) or await pinched(g.story) or not await pinched(g.story): bad.call("his mother doesn't come on the third")
	if g.place.inside_house != "norb": bad.call("and he isn't home")
	G.extra.erase("mom_ride")
	box()["knows"] = true
	g.set_hour(22.0, true)
	await g.go("pudding", "porch")
	_drop()
	g.set_hour(15.0, true)
	_station(g.place, false)
	if not g.place.things.has("copcar"): bad.call("the cruiser never came back")
	WeeHours.people(g.place)
	if WeeHours.away(g.place.folk[DALE]): bad.call("he never came back")
	_try = false
	G.cases = cases
	Settings.level = level
	G.follow = follow
	G.extra.erase("patrol")
	if had != null: G.extra["patrol"] = had
	print("ROBOT and he goes around twice")

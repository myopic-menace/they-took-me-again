class_name BigDay
extends RefCounted
## What a big day looks like: the town snowed in, or with the power out. Only in town, and it's all put on over what's there already, so
## nothing has to be put back: the snow's deeper in the shader, and there are banks of it along the roads. With the power out nothing
## that's plugged in is lit (`mains` in the shader, and Stage._lamps), and what's lit instead are candles and lanterns.
## They each come once: the snow day in the first winter, the blackout late on. What there is to find out: sd_shovel.gd and
## sd_likeness.gd, sd_nine14.gd and sd_cord.gd, and docs/spoilers/bigday-SPOILERS.md.
##
## Extras.box("bigday"): "on" which it is now, "since" when it began, "told" he's been told, "day" and "winter" of the last one, "dark" once
## there's been a blackout, "melting" on its way out, "said" who's said something about it.

const DEEP := 1.0 # how much deeper than any other snow
const REACH := 34.0 # how far the banks go, from him
const BANKS := 620
const LANTERNS := 9

static var force := "" # for tests and pictures: "snow" or "dark"
static var heavy := 1.0 # how hard it comes down that day: 0 is any other snow
static var pitch := 1.0 # how dark it gets without the street lights: 0 is any other night

const FACTS := ["The longest anybody's ever been snowed in is on a mountain, in Antarctica, on purpose. They get a hat.",
	"A snow plow's just a truck that's been told it can't get through.",
	["night", "When the lights went out in Los Angeles, people called the police about a big cloud in the sky. It was the MILKY WAY. It had been there the whole time."],
	["night", "A candle's got about the same light in it as one firefly's good weekend. I worked it out on a napkin."]]
const CASES_ := {"snow": ["sd_shovel", "sd_likeness"], "dark": ["sd_nine14", "sd_cord"]}
const LENGTH := 1500.0 # seconds a snow day goes on for, where the sun doesn't go down
const SOURCE := Vector3(58.0, 0, 43.6) # where the power comes back from

## What people have got to say about it, the once.
const TALK := {
	"snow": {
		"Mom": [["Mom", "School's closed, hon."], ["Norb", "I finished school, Mother."], ["Mom", "I know. I just like telling you."]],
		"Wanda": [["Wanda", "I've had one customer. He came on skis."], ["Norb", "What did he order?"], ["Wanda", "A mop."]],
		"Dot": [["Dot", "Sold out of shovels."], ["Norb", "How many did you have?"], ["Dot", "One."]],
		"Kiran": [["Kiran", "Nobody's coming in today, man. I've put on a movie with a desert in it."], ["Norb", "Is it helping?"], ["Kiran", "I'm thirsty, dude."]],
		"Regular Steve": [["Regular Steve", "THE GROUND HAS GONE UP."], ["Norb", "It's only for today, Steve."], ["Regular Steve", "I HAVE GONE UP WITH IT. TO BE POLITE."]],
		"Ms. Quill": [["Ms. Quill", "Every book that's due today is forgiven, Mr. Plunkett."], ["Norb", "What about the ones that were due in March?"], ["Ms. Quill", "Those are between you and the snow."]]},
	"dark": {
		"Mom": [["Mom", "Mind the coffee table, sweetie. It's where it always is."], ["Norb", "It's never been in the DARK before."], ["Mom", "It's been in the dark every night, hon."]],
		"Wanda": [["Wanda", "The freezer's off, so it's all half price till it melts."], ["Norb", "What's melted so far?"], ["Wanda", "Me, sugar. I've been carrying ice cream."]],
		"Dot": [["Dot", "Pumps are out."], ["Norb", "What about the donuts?"], ["Dot", "Donuts don't plug in."]],
		"Kiran": [["Kiran", "It's so quiet, dude. I can hear my own shirt."], ["Norb", "What's it saying?"], ["Kiran", "\"Go home, Kiran.\""]],
		"Sheriff Buckley": [["Sheriff Buckley", "Evening, son. Watch your step."], ["Norb", "Is there anything I should know?"], ["Sheriff Buckley", "There's a curb. It's got me twice."]],
		"Regular Steve": [["Regular Steve", "SOMEBODY HAS TURNED OFF THE OUTSIDE."], ["Norb", "It'll come back on."], ["Regular Steve", "I WILL WAIT HERE, AND LOOK SURPRISED."]]}}


static func box() -> Dictionary: return Extras.box("bigday")


## Which it is today, if it's either. It's only a look, so any bit of story that needs the town as it always is gets it.
static func kind() -> String:
	if force != "": return force
	var g := Game.me
	if g == null or g.story == null or str(box().get("on", "")) == "" or G.hero != "Norb" or G.special != "" or Dreams.on != "": return ""
	if g.story.now.get("no_cases", false) or g.story.now.has("tick") or g.story.now.has("horde") or g.story.now.has("aside") or not g.guards.is_empty(): return ""
	return box().on


## Panes that aren't a house's, as they're made (lf_lights.gd).
static func pane(n: Node3D) -> void:
	if n is GeometryInstance3D: (n as GeometryInstance3D).set_instance_shader_parameter("candle", 0.8)


static func dark(p: Place) -> bool: return p != null and p.key == "pudding" and kind() == "dark"
static func deep(p: Place) -> float: return DEEP * _left if p != null and p.key == "pudding" and kind() == "snow" else 0.0

static func blizzard(p: Place) -> float: return heavy * _left if deep(p) > 0.0 else 0.0


# ================================================================ the power's out

## What's left of a lamp, for Stage._lamps(). A house has candles in it.
static func lamp(l: OmniLight3D, outside: bool) -> float:
	if not l.has_meta("color"): l.set_meta("color", l.light_color)
	if l.global_position.distance_to(SOURCE) < _wave:
		l.light_color = l.get_meta("color")
		return 1.0
	l.light_color = (l.get_meta("color") as Color).lerp(Color("ff9a48"), 0.0 if outside else 0.75)
	return 0.0 if outside else 0.5


## No street lights, so the night's as dark as it used to be. By day nobody'd know.
static func night(s: Stage, up: float) -> void:
	var k := (1.0 - clampf(up * 3.0, 0.0, 1.0)) * pitch * (1.0 - clampf(_wave / 60.0, 0.0, 1.0))
	s.sun.light_energy *= 1.0 - 0.62 * k
	s.env.ambient_light_energy *= 1.0 - 0.6 * k


static func lit_again(l: OmniLight3D) -> void:
	if l.has_meta("color"): l.light_color = l.get_meta("color")


## Something with power of its own. It's lit the way it always is.
static func plugged(n: Node3D) -> void:
	if n is GeometryInstance3D: (n as GeometryInstance3D).set_instance_shader_parameter("candle", 2.0)
	for q in n.find_children("*", "OmniLight3D", true, false): q.set_meta("own", true)


## The windows of anybody who's up: a candle, not a lamp.
static func windows(p: Place) -> void:
	var on := dark(p)
	if p.get_meta("bg_candles", false) == on: return
	p.set_meta("bg_candles", on)
	for q: Array in p.get_meta("hs_lamps", []):
		(q[1] as GeometryInstance3D).set_instance_shader_parameter("candle", 0.8 if on else 0.0)


## Somebody's put a lantern out by their door. There are only ever a few, wherever he is.
static func _lanterns(p: Place, me: Vector3) -> void:
	var l: Array = p.get_meta("bg_lanterns", [])
	if not dark(p):
		for n: Node3D in l: n.visible = false
		return
	if l.is_empty():
		for i in LANTERNS:
			var n := Kit.prop("bg_lantern")
			(n as GeometryInstance3D).set_instance_shader_parameter("candle", 1.0)
			for q in n.find_children("*", "OmniLight3D", true, false): q.set_meta("own", true)
			p.add_child(n)
			l.append(n)
		p.set_meta("bg_lanterns", l)
	var doors: Array = p.get_meta("bg_doors", [])
	if doors.is_empty():
		for id: String in p.things:
			if (id.begins_with("hs_k_") or id.ends_with("_door")) and absi(hash(id)) % 5 < 3: doors.append(p.things[id].at)
		p.set_meta("bg_doors", doors)
	var near := doors.filter(func(at: Vector3) -> bool: return at.distance_squared_to(me) < 900.0)
	near.sort_custom(func(a: Vector3, b: Vector3) -> bool: return a.distance_squared_to(me) < b.distance_squared_to(me))
	for i in l.size():
		l[i].visible = i < near.size() and p.inside < 0
		if i < near.size(): l[i].position = near[i] + Vector3(0.75, 0, 0.35)


# ================================================================ snowed in

static func _banks(p: Place, me: Vector3) -> void:
	var n: MultiMeshInstance3D = p.get_meta("bg_banks") if p.has_meta("bg_banks") else null
	if deep(p) == 0.0:
		if n: n.visible = false
		return
	if n == null:
		var m := Kit.Mesher.new()
		var c := Color("aebdd6")
		m.ball(Vector3(-0.1, -0.02, 0), Vector3(0.85, 0.3, 0.36), c, 0, 0, 5, 10).ball(Vector3(0.5, -0.03, 0.05), Vector3(0.6, 0.22, 0.32), c, 0, 0, 4, 8).ball(Vector3(-0.45, -0.02, -0.04), Vector3(0.5, 0.36, 0.3), c, 0, 0, 5, 8)
		n = MultiMeshInstance3D.new()
		n.multimesh = MultiMesh.new()
		n.multimesh.transform_format = MultiMesh.TRANSFORM_3D
		n.multimesh.mesh = m.done()
		n.multimesh.instance_count = BANKS
		n.multimesh.visible_instance_count = 0
		n.material_override = Kit.solid
		n.custom_aabb = AABB(Vector3(-500, -5, -500), Vector3(1000, 10, 1000))
		p.add_child(n)
		p.set_meta("bg_banks", n)
	n.visible = true
	n.scale.y = maxf(0.02, deep(p))
	var was: Vector3 = n.get_meta("at", Vector3.INF)
	if was.distance_to(me) < 6.0: return
	n.set_meta("at", me)
	var i := 0
	for along: bool in [true, false]:
		for r: Dictionary in Roads.net(p).rows if along else Roads.net(p).lanes:
			var by: float = me.z if along else me.x
			if absf(by - r.at - 2.0) > REACH: continue
			var mid: float = me.x if along else me.z
			for k in range(ceili(maxf(r.a, mid - REACH) / 1.05), floori(minf(r.b, mid + REACH) / 1.05)):
				for side: float in [-0.12, 4.12]:
					var h := absi(hash([k, side, r.name]))
					var at := Vector3(k * 1.05 + (h % 7) * 0.05, 0, r.at + side) if along else Vector3(r.at + side, 0, k * 1.05 + (h % 7) * 0.05)
					if i >= BANKS or not _piled(p, at, along): continue
					var big := (0.72 + (h % 11) * 0.045) * (1.0 + 0.4 * heavy)
					n.multimesh.set_instance_transform(i, Transform3D(Basis(Vector3.UP, (0.0 if along else PI / 2) + (h % 5 - 2) * 0.08).scaled(Vector3(big, big * (0.8 + (h % 3) * 0.2), big)), at))
					i += 1
	n.multimesh.visible_instance_count = i


## Not on a corner, not where somebody drives in, and not up to a front path.
static func _piled(p: Place, at: Vector3, along: bool) -> bool:
	for r: Dictionary in Roads.net(p).lanes if along else Roads.net(p).rows:
		var by: float = at.x if along else at.z
		if by > r.at - 2.6 and by < r.at + 6.6: return false
	var off := Vector3(0, 0, -2.6) if along else Vector3(-2.6, 0, 0)
	if along and p.underfoot(at + off) != 6 and p.underfoot(at + off * -1.0) != 6 and p.room_of(at + off) < 0: return p.underfoot(at + off) == 13
	return true


# ================================================================

static func show(p: Place) -> void:
	RenderingServer.global_shader_parameter_set("mains", 0.0 if dark(p) and _wave <= 0.0 else 1.0)
	if p == null or p.key != "pudding": return
	windows(p)


static func people(p: Place) -> void: show(p)
static func no_cars(p: Place, at: Vector3) -> bool: return deep(p) > 0.0 or dark(p) and at.distance_to(SOURCE) < 45.0


static var _wait := 0.0
static var _left := 1.0 # of the snow that came down for it: it goes in a minute, once the day's over
static var _wave := 0.0 # how far the lights have come back on, from SOURCE

static func tick(g: Game, dt: float) -> void:
	if _wave > 0.0:
		_wave += dt * 26.0
		g.stage.relight()
		if _wave > 230.0: _over(g)
	elif box().has("melting"):
		_left = maxf(0.0, _left - dt / 60.0)
		if _left <= 0.0 or g.place.key != "pudding": _over(g)
	_wait -= dt
	if _wait > 0.0: return
	_wait = 0.4
	if not g.robot and force == "": _turn(g)
	if g.place.key != "pudding": return
	show(g.place)
	_lanterns(g.place, g.norb.position)
	_banks(g.place, g.norb.position)


# ================================================================ when they come

static func calm(g: Game) -> bool:
	return G.hero == "Norb" and G.special == "" and Dreams.on == "" and g.busy == 0 and g.story.cases_open() and g.guards.is_empty() and Trouble.ev.is_empty() and SnowFight.ev.is_empty() \
		and not g.story.now.has("tick") and not g.story.now.has("horde") and not g.story.now.has("aside") and not Pace.hush(g.story) and G.seconds - g.story.since > 20.0


## Which winter this is. There's one snow day in each, for as long as there's something in it that he hasn't seen to the end.
static func winter() -> int: return int((Seasons.START + float(Seasons.box().get("t", 0.0)) / Seasons.YEAR * 4.0) / 4.0)
static func fresh(k: String) -> bool: return CASES_[k].any(func(id: String) -> bool: return Sides.at(id) == Sides.NONE)


## It's come down since he last looked out: he's downstairs, or somewhere else altogether, and it's a winter's morning.
static func snows(g: Game) -> bool:
	var t := Seasons.at()
	if g.place.key == "pudding" or Seasons.hold >= 0.0 or t < 3.2 or t > 3.6 or int(box().get("winter", -1)) == winter() or not fresh("snow"): return false
	if SnowFight.num("n") < 1 and t < 3.45: return false
	if RealDays.today() != "": return false
	return WeeHours.between(5.0, 11.0) if Hours.whole() else Hours.light(G.hour) and G.hour < 15.0


## Everything in town goes off at fourteen minutes past nine. If he's out there, he sees it happen.
static func fails(g: Game) -> bool:
	if not Hours.whole() or g.story.chapter() < 5 or Cases.closed() < 10 or box().has("dark") or not fresh("dark") or int(box().get("day", -9)) == Hours.days(): return false
	if Seasons.box().has("t") and Seasons.at() > 3.0 and int(box().get("winter", -1)) != winter() and Seasons.at() < 3.6: return false # the snow day has this winter
	return WeeHours.between(21.234, 22.5) if g.place.key != "pudding" else WeeHours.between(21.234, 21.4)


static func _turn(g: Game) -> void:
	var on: String = box().get("on", "")
	if on == "":
		if not calm(g): return
		if snows(g): start(g, "snow")
		elif fails(g): start(g, "dark")
		return
	if on == "snow":
		if not box().get("told", false) and g.place.key == "pudding" and g.place.inside < 0 and g.busy == 0:
			box()["told"] = true
			g.ui.toast("Snow day", "It came down all at once. There isn't a car on the road. EVERYBODY'S home, or they're out in it.", Color("cfe4ff"))
		if Hours.whole() and WeeHours.between(21.0, 5.0) or not Hours.whole() and G.seconds - float(box().get("since", 0.0)) > LENGTH: box()["melting"] = true
	elif _wave <= 0.0:
		if not box().get("told", false) and g.place.key == "pudding" and g.busy == 0: _told(g)
		if not Hours.whole() or WeeHours.between(5.0, 21.0): _over(g) # somebody on the day shift has seen to it


static func _told(g: Game) -> void:
	box()["told"] = true
	g.ui.toast("The power's out", "It went at 9:14. The whole town. That wasn't a fuse.", Color("ffb870"))
	g.bark("I've got a flashlight, and I've got a coat. I've been READY for this.")


static func start(g: Game, k: String) -> void:
	box().merge({"on": k, "since": G.seconds, "told": false, "day": Hours.days()}, true)
	box().erase("melting")
	_left = 1.0
	_wave = 0.0
	box()["winter" if k == "snow" else "dark"] = winter()
	Trouble.box()["next"] = maxf(float(Trouble.box().get("next", 0.0)), G.seconds + 400.0)
	for id: String in CASES_[k]: if Sides.at(id) == Sides.NONE: Sides.put(id, Sides.WAITING)
	if g.place.key != "pudding": return
	Sound.play("clunk")
	Sound.play("groan")
	show(g.place)
	g.stage.relight()
	Extras.people(g.place)


## The lights come back, a street at a time.
static func restore(_g: Game) -> void:
	if kind() == "dark": _wave = 0.1


static func _over(g: Game) -> void:
	var was: String = box().get("on", "")
	box()["on"] = ""
	box().erase("melting")
	_left = 1.0
	_wave = 0.0
	if was == "": return
	show(g.place)
	g.stage.relight()


## Nobody goes to bed on a night like that.
static func up(who: String) -> bool: return kind() == "dark" and who in ["Mom", "Mrs. Hendershot", "Kiran", "Wanda", "Ms. Quill", "Sheriff Buckley"] and WeeHours.between(20.0, 2.0)


static func hello(s: Story, who: String) -> bool:
	var k := kind()
	if s.g.place.key != "pudding" or not TALK.get(k, {}).has(who) or k + who in box().get("said", []): return false
	if not box().has("said"): box()["said"] = []
	box().said.append(k + who)
	await s.g.talk(TALK[k][who])
	return true


static func prop(what: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if what != "bg_lantern": return false
	m.size = Vector3.ZERO
	var iron := Color("3a3a40")
	m.cyl(Vector3(0, 0, 0), 0.11, 0.1, 0.05, iron, 0, 0, 8).cyl(Vector3(0, 0.05, 0), 0.075, 0.075, 0.2, Color("ffb860"), 0, 1.4, 8).cyl(Vector3(0, 0.25, 0), 0.11, 0.04, 0.07, iron, 0, 0, 8)
	for i in 4: m.bar(Vector3(cos(i * PI / 2) * 0.085, 0.05, sin(i * PI / 2) * 0.085), Vector3(cos(i * PI / 2) * 0.085, 0.25, sin(i * PI / 2) * 0.085), 0.01, iron)
	m.bar(Vector3(-0.06, 0.32, 0), Vector3(0, 0.4, 0), 0.01, iron).bar(Vector3(0.06, 0.32, 0), Vector3(0, 0.4, 0), 0.01, iron)
	m.light(Vector3(0, 0.55, 0.15), Color("ffa850"), 1.5, 4.6)
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: a big day, " + t)
	G.extra.erase("bigday")
	await g.go("pudding", "porch")
	var seasons: Dictionary = Seasons.box().duplicate(true)
	if kind() != "" or deep(g.place) > 0.0 or dark(g.place): bad.call("it's one already")
	g.set_hour(9.0, true)
	Seasons.box()["t"] = (3.5 - Seasons.START) / 4.0 * Seasons.YEAR
	if snows(g): bad.call("it came down while he was looking")
	await g.go("basement", "room")
	if not snows(g): bad.call("it never snows")
	g.set_hour(20.0, true)
	if snows(g): bad.call("a snow day began at night")
	g.set_hour(9.0, true)
	start(g, "snow")
	await g.go("pudding", "porch")
	tick(g, 1.0)
	if deep(g.place) <= 0.0 or g.weather.due() != "snow" or Traffic.want(g.place, g.norb.position, 9.0) != 0: bad.call("it isn't much of one")
	if fresh("snow") or snows(g): bad.call("there'd be another")
	if not await hello(g.story, "Wanda") or await hello(g.story, "Wanda"): bad.call("nobody mentions it, or she never stops")
	g.guards.append({"p": g.norb})
	if kind() != "": bad.call("it's in the way of a mission")
	g.guards.clear()
	box()["melting"] = true
	for i in 70: if box().on != "": tick(g, 1.0)
	if kind() != "" or deep(g.place) > 0.0: bad.call("it never goes")
	Seasons.box()["t"] = 0.0
	g.set_hour(21.0, true)
	if fails(g): bad.call("the power went early")
	start(g, "dark")
	g.set_hour(21.5, true)
	tick(g, 1.0)
	if not dark(g.place) or not up("Mom"): bad.call("it isn't dark")
	restore(g)
	for i in 30: if box().on != "": tick(g, 0.5)
	if dark(g.place) or _wave > 0.0: bad.call("the lights never come back")
	Seasons.box().clear()
	Seasons.box().merge(seasons)
	G.extra.erase("bigday")
	G.extra.erase("sides")
	if g.busy != 0: bad.call("he's stuck")

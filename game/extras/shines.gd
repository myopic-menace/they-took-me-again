class_name Shines
extends RefCounted
## What the lamps are for (gearbox.gd). When he's out on the bicycle in the dark with one on, now and then something by the side of the road
## shines back. There are twelve of them to find, and Bernadine pays two dollars for each. One at a time, and three in a night, or six with
## the twin headlights.
##
## Extras.box("shines"): "n" (how many, in the order of LIST), "day" and "night" (how many on that day)

const LIST := [["A reflector", "It's off a bicycle. It's been lying here, waiting for another bicycle."], ["A house key", "It says \"DO NOT COPY\". There's two of them on the ring."],
	["Half a pair of glasses", "One side. So somebody's out there, half SURE."], ["A belt buckle", "It says \"BUCKLE\". That's for in case it comes up."], ["A very small trophy", "\"SECOND PLACE.\" It's an inch tall. What did THIRD get?"],
	["The end of a trumpet", "It's the bit you blow in. So somewhere there's a trumpet that can only listen."], ["A thimble", "Armor. For one finger. Whose finger was in TROUBLE?"], ["A compass", "It says north's over there. It's very calm about it."],
	["A tin badge", "\"JUNIOR FIRE MARSHAL.\" It doesn't say when it runs out. So I outrank people."], ["A bell, off a collar", "Some cat got tired of being ANNOUNCED."], ["A watch", "It's stopped at 4:40. It's been right twice a day, out here, with nobody around."],
	["A bicycle bell", "I rang it. Mine answered. I had both of my hands in my pockets."]]
const SEEN := ["Something shined back.", "There. By the curb. That WINKED at me.", "The lamp's found something. Good lamp."]
const WORTH := 2
const NIGHTLY := 3
const APART := 50.0 # seconds on the road between two of them
const THING := "gs_it"
const KEEPS := ["shines"]
const MEDALS := {"gs_all": ["Curb Appeal", "Twelve shiny things. The road had them the whole time. It never SAID.", "Find everything that shines back at the bicycle lamp."]}

static var _wait := 14.0
static var _t := 0.0


static func box() -> Dictionary: return Extras.box("shines")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "gs_all" and num("n") >= LIST.size()
static func left() -> Array:
	return [["Things that shine back", mini(num("n"), LIST.size()), LIST.size(), "They're by the side of the road, after dark. The lamp finds them."]] if Gearbox.has("gb_lamp") else []
static func wants(id: String) -> bool: return id == THING
static func verb(id: String) -> String: return "Pick it up" if id == THING else ""


static func _wide() -> int: return 2 if Gearbox.on("gb_lamp") == "twin" else 1
static func _more() -> bool: return num("n") < LIST.size() and (num("day") != TownDays.day() + 1 or num("night") < NIGHTLY * _wide())


static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if p == null or p.key != "pudding": return
	if p.things.has(THING):
		_t += dt
		var n: Node3D = p.things[THING].node
		n.scale = Vector3.ONE * (0.8 + 0.35 * absf(sin(_t * 2.6)))
		n.rotation.y = _t * 0.8
		if not Gearbox.dark(g) or n.position.distance_to(g.norb.position) > 60.0:
			p.remove(THING) # it'll turn up again, somewhere else
			_wait = 10.0
		return
	if not Bike.on or not Gearbox.has("gb_lamp") or not Gearbox.dark(g) or Bike.speed < 2.0 or Chase.on() or not _more(): return
	_wait -= dt
	if _wait > 0.0: return
	_wait = 1.0
	var at := _spot(g)
	if at != Vector3.ZERO: _drop(g, at)


static func _drop(g: Game, at: Vector3) -> void:
	_wait = APART / _wide()
	g.place.put(THING, at.x, at.z, 0, {}, {"id": THING, "name": LIST[num("n")][0], "reach": 1.6, "free": true})
	g.bark(Fresh.of(SEEN))


## By a curb, a little way ahead of him, where he can walk up to it.
static func _spot(g: Game) -> Vector3:
	var p := g.place
	var me := g.norb.position
	var way := Vector3(sin(Bike.head), 0, cos(Bike.head))
	for q: Dictionary in Traffic.legs(p):
		var a: Vector2 = Geometry2D.get_closest_point_to_segment(Vector2(me.x, me.z) + Vector2(way.x, way.z) * 13.0, q.a, q.b) + Vector2(-q.d.y, q.d.x) * 1.5
		var at := Vector3(a.x, 0, a.y)
		var to := at - me
		if to.length() < 8.0 or to.length() > 18.0 or to.normalized().dot(way) < 0.8 or p.room_of(at) >= 0 or p.hits(at, 0.3) or not p.clear(me, at): continue
		return at
	return Vector3.ZERO


static func use(s: Story, id: String) -> bool:
	if id != THING: return false
	var g := s.g
	var q: Array = LIST[num("n") % LIST.size()]
	g.place.remove(THING)
	Sound.play("item")
	if num("day") != TownDays.day() + 1: box().merge({"day": TownDays.day() + 1, "night": 0}, true)
	box()["night"] = num("night") + 1
	box()["n"] = num("n") + 1
	g.bark(q[1])
	Purse.earn(g, WORTH, "%s. Bernadine pays for whatever shines" % q[0])
	G.save()
	return true


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != THING: return false
	m.size = Vector3.ZERO
	var c := Color("fff4c0")
	m.ball(Vector3(0, 0.07, 0), Vector3(0.06, 0.05, 0.06), Color("d8dce4"), 0, 0.6)
	for d: Vector3 in [Vector3(0.2, 0, 0), Vector3(0, 0.26, 0), Vector3(0, 0, 0.2)]: m.bar(Vector3(0, 0.3, 0) - d, Vector3(0, 0.3, 0) + d, 0.012, c, 0, 2.6, 4)
	m.ball(Vector3(0, 0.3, 0), Vector3(0.045, 0.045, 0.045), c, 0, 3.0)
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: shines, " + t)
	await g.go("pudding", "porch")
	var p := g.place
	G.extra.erase("shines")
	g.set_hour(22.0, true)
	G.hour = 22.0
	for i in 5: await g.get_tree().process_frame
	if not Gearbox.dark(g): bad.call("it isn't dark")
	Bike.box()["built"] = true
	Bike.own()["gb_lamp"] = "round"
	Bike.on = true
	Bike.speed = 5.0
	var spots := 0
	var tried := 0
	for q: Dictionary in Traffic.legs(p): # from the start of every road there is, on the way down it
		if q.a.distance_to(q.b) < 26.0 or q.from < 0: continue
		tried += 1
		var a: Vector2 = q.a + q.d * 8.0
		g.norb.position = Vector3(a.x, 0, a.y)
		Bike.head = atan2(q.d.x, q.d.y)
		var at := _spot(g)
		if at == Vector3.ZERO: continue
		spots += 1
		if p.path(p.nearest_free(g.norb.position), at).is_empty(): bad.call("he can't get to %s" % at)
	print("  %d of %d roads have somewhere for it" % [spots, tried])
	if spots * 3 < tried: bad.call("there's hardly anywhere to put one")
	for i in LIST.size():
		if i % NIGHTLY == 0: box().erase("day")
		if not _more(): bad.call("no more, after %d" % i)
		_drop(g, p.nearest_free(p.spots.porch))
		tick(g, 0.1)
		var had := Purse.cash()
		await use(g.story, THING)
		if Purse.cash() != had + WORTH or p.things.has(THING): bad.call("%d wasn't picked up" % i)
	if _more() or not medal("gs_all"): bad.call("that isn't all of them")
	Bike.on = false
	Bike.own().erase("gb_lamp")
	G.extra.erase("shines")
	print("ROBOT it all shines")

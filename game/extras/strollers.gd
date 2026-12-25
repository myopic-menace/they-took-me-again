class_name Strollers
extends RefCounted
## People out on a street, and what's heard through its doors. A street's own file (last_street.gd, east_side.gd) makes one with who
## they are and what they say, and calls look() when the place fills up and tick() every frame. It also has the helpers for finding
## room in somebody's yard, which don't need one.

var folk := {} # name: {"speed": 0.8, "day": true, "with": what they carry}
var spots: Callable # (name) -> the places they walk between, Array[Vector3]
var carry: Callable # (person, what) puts it in their hands
var passing := {} # name: what they say as he goes by
var murmur: Array = [] # what's heard behind a door that stays shut: [the line, what he makes of it]
var late: Array = [] # and at night
var box: Dictionary # "l" and "heard" are kept in here
var doors: Array = [] # [the door, when it can be heard again]
var walks := {} # name: {path, wait, said}
var t := 0.0
var hush := 4.0 # before anybody says anything else
var _reply := ["", 0.0]
var _look := 0.0
var here := false # he has been near enough for them to come out


static func awake(q: Dictionary, hour: float) -> bool:
	var day := hour > 7.0 and hour < 21.0
	return day if q.get("day", false) else not day if q.get("night", false) else true


## The doors that stay shut, on any of these lots.
func listen_at(p: Place, ids: Array) -> void:
	for id: String in ids:
		var at: Dictionary = p.things.get("hs_k_" + id, {}) # only a house nobody can go in has one
		if not at.is_empty(): doors.append([{"at": at.at, "leaf": at.node}, 0.0])


## They come out once he's somewhere near, because a person takes a while to make. After that they come and go when he's not there to see it.
func look(p: Place) -> void:
	var g := Game.me
	var me := g.norb.position if g and is_instance_valid(g.norb) and g.place == p else Vector3(-999, 0, -999)
	for who: String in folk:
		var up := awake(folk[who], G.hour)
		if p.folk.has(who):
			if not up and p.folk[who].position.distance_to(me) > 24.0:
				p.drop(who)
				walks.erase(who)
		elif up and (here or g and g.robot):
			var at: Vector3 = spots.call(who).pick_random()
			if _look > 0.0 and at.distance_to(me) < 24.0: continue
			var q := p.person(who, at.x, at.z, 90)
			if folk[who].has("with"): carry.call(q, folk[who]["with"])
			walks[who] = {"path": PackedVector3Array(), "wait": randf() * 5.0, "said": 0.0}


func gone(p: Place) -> void:
	for who: String in passing: if p.folk.has(who): p.drop(who)
	for who: String in folk: if p.folk.has(who): p.drop(who)
	walks.clear()


func tick(g: Game, dt: float) -> void:
	var p := g.place
	var me := g.norb.position
	t += dt
	here = true
	if t > _look and p.inside < 0:
		look(p)
		_look = t + 6.0
	_step(g, dt)
	hush = maxf(0.0, hush - dt)
	if _reply[0] != "":
		_reply[1] -= dt
		if _reply[1] <= 0.0:
			g.bark(_reply[0])
			_reply[0] = ""
			hush = 9.0
	if hush > 0.0 or g.robot or g.norb.talking > 0.0 or not g.guards.is_empty() or p.inside >= 0: return
	hush = 0.4
	for who: String in passing:
		if not p.folk.has(who) or p.folk[who].position.distance_to(me) > 3.2 or walks.get(who, {}).get("said", 0.0) > t: continue
		if not walks.has(who): walks[who] = {"path": PackedVector3Array(), "wait": 1e9, "said": 0.0} # they stay where they are
		walks[who].said = t + randf_range(18.0, 34.0)
		hush = 4.0
		g.bark(Fresh.of(passing[who]), p.folk[who])
		return
	for q: Array in doors:
		if q[1] > t or me.distance_to(q[0].at) > 5.2: continue
		listen(g, q)
		return


## What's going on behind that one.
func listen(g: Game, q: Array) -> void:
	q[1] = t + 45.0
	var night := g.hour > 22.5 or g.hour < 6.0
	var l := late if night else murmur
	var n := int(box.get("l", 0))
	var i := n % l.size()
	box["l"] = n + 1
	if not box.get("heard") is Dictionary: box["heard"] = {}
	box["heard"][("z" if night else "l") + str(i)] = 1
	g.bark(l[i][0], q[0].leaf)
	_reply = [l[i][1], 1.8 + l[i][0].length() * 0.05]
	hush = 10.0


## Somebody's just been talked to.
func met(who: String) -> void:
	hush = 8.0
	if walks.has(who) and folk.has(who):
		walks[who].wait = 2.0
		walks[who].path = PackedVector3Array()


func _step(g: Game, dt: float) -> void:
	var p := g.place
	var me := g.norb.position
	for who: String in walks:
		if not p.folk.has(who) or not folk.has(who): continue
		var q: Person = p.folk[who]
		var near := q.position.distance_to(me)
		if near > 34.0:
			q.speed = 0.0
			continue
		var w: Dictionary = walks[who]
		if w.path.is_empty():
			q.speed = 0.0
			w.wait -= dt
			if near < 2.2: q.face_to(me)
			if w.wait > 0.0: continue
			w.wait = randf_range(2.0, 8.0)
			w.path = p.path(q.position, spots.call(who).pick_random())
			continue
		var d: Vector3 = (w.path[0] - q.position) * Vector3(1, 0, 1)
		if d.length() < 0.15:
			w.path.remove_at(0)
			continue
		if near < 1.3 and d.dot(me - q.position) > 0.0 or _car(g, q.position, d): # waits for him, or for a car
			q.speed = 0.0
			continue
		var pace: float = folk[who].speed
		q.position += d.limit_length(minf(d.length(), pace * dt))
		q.speed = pace
		q.set_meta("out", true)
		q.turn(atan2(d.x, d.z))


static func _car(g: Game, at: Vector3, d: Vector3) -> bool:
	if absf(d.z) < absf(d.x): return false
	return g.life.cars.any(func(c: Dictionary) -> bool: return c.n != null and is_instance_valid(c.n) and absf(c.n.position.x - at.x) < 6.0 and absf(c.n.position.z - at.z - signf(d.z) * 1.6) < 0.7)


# ---------------------------------------------------------------- finding room

## Is there room for it? Not in a house, or on anything, or between a front door and the street.
static func room(p: Place, r: Rect2) -> bool: return _fits(p, r, _near(p, r))


## The houses, and the ways to their doors, that could be in the way of anything in there.
static func _near(p: Place, r: Rect2) -> Array:
	var l: Array = p.houses.values().map(func(h: Dictionary) -> Rect2: return Rect2(h.rect).grow(0.3))
	for dd: Dictionary in p.doors:
		if dd.edge.z == 0: l.append(Rect2(dd.at.x - 1.0, dd.at.z, 2.0, 5.0))
	for id: String in Streets.LOTS:
		if p.things.has("hs_k_" + id): l.append(Rect2(p.things["hs_k_" + id].at.x - 1.0, p.things["hs_k_" + id].at.z, 2.0, 5.0))
	return l.filter(r.intersects)


static func _fits(p: Place, r: Rect2, near: Array) -> bool:
	if not Rect2(p.x0 + 1, p.z0 + 1, p.w - 2, p.d - 2).encloses(r) or near.any(r.intersects): return false
	for j in range(floori(r.position.y), floori(r.end.y) + 1):
		for i in range(floori(r.position.x), floori(r.end.x) + 1):
			if p.underfoot(Vector3(i + 0.5, 0, j + 0.5)) in [7, 13] and Rect2(i, j, 1, 1).intersects(r): return false
			for b: Array in p.blocks.get(Vector2i(i, j), []):
				if (b[0] as Rect2).grow(0.25).intersects(r): return false
	return true


## Puts something down as near to there as there's room for it. Nothing if there isn't any.
static func lay(p: Place, kind: String, x: float, z: float, o := {}, use := {}, turn := 0.0) -> Node3D:
	var n := Kit.prop(kind, o)
	var s: Vector3 = n.get_meta("size")
	n.free()
	if absf(sin(deg_to_rad(turn))) > 0.7: s = Vector3(s.z, s.y, s.x)
	var near := _near(p, Rect2(x - 8.4 - s.x / 2, z - s.z / 2, 16.8 + s.x, s.z))
	for i in 40:
		var at := Vector2(x + (i + 1) / 2 * 0.4 * (1 if i % 2 else -1), z)
		if _fits(p, Rect2(at.x - s.x / 2, at.y - s.z / 2, s.x, s.z), near): return p.put(kind, at.x, at.y, turn, o, use)
	return null


## Whatever the street put there by itself, gone.
static func clear(p: Place, r: Rect2) -> void:
	for n: Node3D in p._still.get_children():
		if n.get_meta("kind", "") in ["tree", "pine", "bush", "bench", "flowerbed"] and r.has_point(Vector2(n.position.x, n.position.z)):
			p._trees.erase(n)
			p.unblock(n)
			p._still.remove_child(n)
			n.queue_free()

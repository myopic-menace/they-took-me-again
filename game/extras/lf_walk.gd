class_name Walks
extends RefCounted
## How people get along the sidewalks of the new streets. There are only ever a few, near him, and they come and go where he can't see it.
## Somebody walks along one side of a street till there's a corner, and then goes straight over, turns, or crosses to the other side.
## They look before they cross, and cars stop for them as well (see lf_traffic.gd). Traffic.run() calls step(), so they carry on
## while he's talking to somebody else.

const FAR := 46.0 # somebody this far off has gone home

static var _in: Place
static var taken := {} # whoever's busy with a mission, and isn't out for a walk
static var _out: Array = [] # {"who", "p": the Person, "road", "along", "low": on the north or west side, "dir", "to": where they're off to, "path", "cross", "wait", "stop"}
static var _next := 1.0
static var _hush := 6.0


## When there's hardly anybody out. One goes by now and then, and in between the street's empty.
static func late(h: float) -> bool: return h < 5.5 or h >= 21.0


static func _gap(h: float) -> float: return randf_range(50.0, 130.0) if h < 5.0 or h >= 23.0 else randf_range(18.0, 50.0) if late(h) else randf_range(0.6, 2.0)


## How many there should be. The old town has its own.
static func want(p: Place, me: Vector3, h: float) -> int:
	if Streets.STAGE < 1 or p.key != "pudding": return 0
	var n := 1 if late(h) else 2 if h < 7.5 or h >= 19.5 else 6
	if Rect2(-4, 20, 126, 56).has_point(Vector2(me.x, me.z)): return mini(n, 2)
	n += 2 if n > 1 and Parked.busy(p, me) else 0
	var others := Traffic.more_folk.size() # twelve people about him, counting everybody, and a parade
	for who: String in p.folk:
		if not PassersBy.WHO.has(who) and is_instance_valid(p.folk[who]) and p.folk[who].position.distance_squared_to(me) < 3600.0: others += 1
	return clampi(n, 0, maxi(1, 12 - others))


static func home(who: String, h: float) -> bool:
	var o: Array = PassersBy.WHO[who].out
	return not (h >= o[0] and h < o[1] if o[0] < o[1] else h >= o[0] or h < o[1])


# ---------------------------------------------------------------- which way

## How far over they walk: next to the grass, and behind anything that's parked.
static func _line(p: Place, w: Dictionary, at: float) -> float:
	if w.low: return w.road.at - 0.75
	if w.along:
		for q: Array in p.get_meta("lf_pockets", []):
			if q[2] == w.road.at and at > q[0] - 1.0 and at < q[1] + 1.0: return w.road.at + 7.0
	return w.road.at + 4.8


static func _spot(p: Place, w: Dictionary, at: float) -> Vector3:
	var o := _line(p, w, at)
	return Vector3(at, 0, o) if w.along else Vector3(o, 0, at)


static func _far(w: Dictionary, at: Vector3) -> float: return at.x if w.along else at.z


## Where to next: a dozen metres on, or the corner, and at the corner, whichever way they fancy.
static func _on(p: Place, w: Dictionary) -> void:
	var at := _far(w, w.p.position)
	var net := Roads.net(p)
	w.cross = false
	var go: float = at + w.dir * 12.0
	var rounds: bool = PassersBy.WHO[w.who].has("mail")
	if rounds and absf(at - w.get("box", INF)) < 0.4: # a letter in this one
		w.box = INF
		w.wait = 1.8
		w.p.speed = 0.0
		w.p.turn(PI)
		return
	for c: Dictionary in net.cross:
		if not is_same(c.row if w.along else c.lane, w.road): continue
		var other: Dictionary = c.lane if w.along else c.row
		var near: float = other.at - 0.75 if w.dir > 0 else other.at + 4.8
		var off: float = (near - at) * w.dir
		if off > 0.6 and off < 13.0:
			go = near
			break
		if absf(off) > 0.6: continue
		# they're on the corner
		var r := 1.0 if rounds else randf()
		if r < 0.27: # around it, without crossing anything
			var side: float = -1.0 if w.low else 1.0
			var turned := {"road": other, "along": not w.along, "low": w.dir > 0, "dir": side}
			if _leads(turned, _far(turned, w.p.position)):
				w.merge(turned, true)
				go = _far(w, w.p.position) + side * 12.0
				break
		elif r < 0.42 and _leads({"road": w.road, "dir": w.dir}, at): # over to the other side of this one
			w.low = not w.low
			w.cross = true
			go = at
			break
		go = other.at + (4.8 if w.dir > 0 else -0.75)
		w.cross = true
		break
	if not w.cross and (go < w.road.a + 1.0 or go > w.road.b - 1.0): # that's the end of it
		w.dir = -w.dir
		go = clampf(at + w.dir * 8.0, w.road.a + 2.0, w.road.b - 2.0)
	if rounds and w.along and w.low and not w.cross:
		for q: Array in p.get_meta("lf_numbers", []):
			var off: float = (q[0].x - at) * w.dir
			if off > 0.6 and off < (go - at) * w.dir and q[0].z < w.road.at and q[0].z > w.road.at - 4.0:
				go = q[0].x
				w.box = go
	w.to = _spot(p, w, go)
	w.path = _path(p, w.p.position, w.to)
	if w.path.is_empty(): # there's something there. Back the way they came
		w.dir = -w.dir
		w.wait = 1.0


static func _leads(w: Dictionary, at: float) -> bool: return at + w.dir * 10.0 > w.road.a and at + w.dir * 10.0 < w.road.b


## Straight there, if there's nothing in the way.
static func _path(p: Place, a: Vector3, b: Vector3) -> PackedVector3Array:
	var n := ceili(a.distance_to(b) / 0.5)
	var clear := true
	for i in range(1, n + 1):
		if p.hits(a.lerp(b, float(i) / n), 0.3):
			clear = false
			break
	return PackedVector3Array([b]) if clear else p.path(a, b)


## Somewhere on a sidewalk near him that he can't see.
static func _somewhere(g: Game, mail := false) -> Dictionary:
	var p := g.place
	var me := g.norb.position
	var l: Array = []
	for along: bool in [true, false]:
		for r: Dictionary in Roads.net(p).rows if along else Roads.net(p).lanes:
			var by: float = me.z if along else me.x
			if absf(by - r.at - 2.0) < 34.0: l.append([r, along])
	for i in 8:
		if l.is_empty(): return {}
		var q: Array = l.pick_random()
		if mail and not q[1]: continue
		var w := {"road": q[0], "along": q[1], "low": mail or randf() < 0.5, "dir": 1.0}
		var mid := _far(w, me)
		var at := randf_range(maxf(q[0].a + 4.0, mid - 38.0), minf(q[0].b - 4.0, mid + 38.0))
		if at < q[0].a + 4.0 or at > q[0].b - 4.0: continue
		var spot := _spot(p, w, at)
		if spot.distance_to(me) > FAR - 6.0 or not Traffic.out_of_sight(g, spot, 90.0) or p.hits(spot, 0.4) or p.room_of(spot) >= 0 or Traffic.busy_at(g, spot): continue
		if q[1] and Rect2(-2, 30, 122, 44).has_point(Vector2(spot.x, spot.z)) and _out.size() > 1: continue
		w.dir = 1.0 if mid > at else -1.0 # toward him
		w.at = spot
		return w
	return {}


# ---------------------------------------------------------------- every frame

static func step(g: Game, dt: float) -> void:
	var p := g.place
	if _in != p or not is_instance_valid(_in):
		_in = p
		_out.clear()
		_next = _gap(g.hour) * 0.5 if late(g.hour) else 0.0
	if Streets.STAGE < 1: return
	var me := g.norb.position
	for i in range(_out.size() - 1, -1, -1):
		var w: Dictionary = _out[i]
		if not is_instance_valid(w.p) or w.p.is_queued_for_deletion(): _out.remove_at(i)
		elif w.p.position.distance_to(me) > FAR or (home(w.who, g.hour) or p.inside >= 0) and Traffic.out_of_sight(g, w.p.position, 60.0):
			_away(p, w)
			_out.remove_at(i)
			if late(g.hour): _next = _gap(g.hour)
		else: _walk(g, w, dt)
	_next -= dt
	if _next <= 0.0:
		_next = randf_range(0.6, 2.0) # or he hasn't found a spot, and he tries again
		if p.inside < 0 and _out.size() < want(p, me, g.hour): _come(g)


static func _come(g: Game) -> void:
	var l := PassersBy.WHO.keys().filter(func(who: String) -> bool: return not home(who, g.hour) and not g.place.folk.has(who) and not taken.has(who))
	if l.is_empty(): return
	var who: String = "Mail Carrier" if "Mail Carrier" in l and randf() < 0.3 else Fresh.of(l)
	var w := _somewhere(g, PassersBy.WHO[who].has("mail"))
	if not w.is_empty(): start(g, who, w)


static func start(g: Game, who: String, w: Dictionary) -> void:
	w.who = who
	var kept: Dictionary = g.place.get_meta("lf_kept", {})
	if kept.has(who) and is_instance_valid(kept[who]) and not kept[who].is_queued_for_deletion(): # it takes a moment to make somebody, so nobody's made twice
		w.p = kept[who]
		w.p.position = w.at
		w.p.visible = true
		w.p.process_mode = Node.PROCESS_MODE_INHERIT
		g.place.folk[who] = w.p
		g.place.things["@" + who] = {"node": w.p, "at": w.at, "name": who, "reach": 1.4, "look": "", "person": w.p}
	else:
		w.p = g.place.person(who, w.at.x, w.at.z, 90.0 if w.along else 0.0)
		_carry(w.p, PassersBy.WHO[who].get("with", ""))
	w.merge({"path": PackedVector3Array(), "cross": false, "wait": 0.0, "stop": 0.0, "said": 0.0, "met": 0.0, "look": 0.0, "held": 0.0})
	_out.append(w)


static func _away(p: Place, w: Dictionary) -> void:
	p.folk.erase(w.who)
	p.things.erase("@" + w.who)
	w.p.speed = 0.0
	w.p.visible = false
	w.p.process_mode = Node.PROCESS_MODE_DISABLED
	var kept: Dictionary = p.get_meta("lf_kept", {})
	kept[w.who] = w.p
	p.set_meta("lf_kept", kept)


static func _carry(who: Person, what: String) -> void:
	var m := Kit.Mesher.new()
	match what:
		"clipboard": m.box(Vector3(0.3, 0.95, 0.24), Vector3(0.26, 0.36, 0.03), Color("8a6a44")).box(Vector3(0.3, 0.94, 0.26), Vector3(0.22, 0.3, 0.02), Color("f4f0e4")).box(Vector3(0.3, 1.12, 0.265), Vector3(0.1, 0.05, 0.03), Color("b8bec4"))
		"bag": m.soft(Vector3(-0.3, 0.72, 0.02), Vector3(0.16, 0.36, 0.44), 0.05, Color("8a6a44")).box(Vector3(-0.39, 0.8, 0.02), Vector3(0.02, 0.18, 0.4), Color("6e5234")).bar(Vector3(-0.28, 0.9, 0.0), Vector3(0.16, 1.34, 0.12), 0.02, Color("6e5234"))
		"box": m.box(Vector3(0, 0.9, 0.36), Vector3(0.46, 0.2, 0.3), Color("c85a3a")).box(Vector3(0, 1.0, 0.36), Vector3(0.4, 0.06, 0.24), Color("5a3424"))
	if not m.v.is_empty(): who.add_child(Kit.show(m.done()))


## A mission wants them, there. Whoever was out for a walk has gone.
static func take(p: Place, who: String, at: Vector3, turn := 0.0) -> Person:
	taken[who] = 1
	for i in range(_out.size() - 1, -1, -1):
		if _out[i].who == who: _out.remove_at(i)
	var q := p.person(who, at.x, at.z, turn)
	_carry(q, PassersBy.WHO[who].get("with", ""))
	return q


static func let_go(p: Place, who: String) -> void:
	if not taken.has(who): return
	taken.erase(who)
	p.drop(who)


## He's talking to them.
static func stop(g: Game, who: String) -> void:
	for w: Dictionary in _out:
		if w.who == who and is_instance_valid(w.p):
			w.stop = 1.5
			w.met = 25.0
			w.p.speed = 0.0
			w.p.face_to(g.norb.position)


static func _walk(g: Game, w: Dictionary, dt: float) -> void:
	var q: Person = w.p
	var me := g.norb.position
	var near := q.position.distance_to(me)
	w.met = maxf(0.0, w.met - dt)
	w.said -= dt
	_hush -= dt / maxf(1.0, _out.size())
	if g.busy == 0: w["by"] = near
	if g.busy > 0 and near < 2.6 and float(w.get("by", near)) < 2.6: # right there when it began: it may be about them
		q.speed = 0.0
		return
	if g.busy > 0 and near < 5.5 and not w.cross and not w.path.is_empty() and ((w.path[0] - q.position) * Vector3(1, 0, 1)).dot(me - q.position) > 0.0: # not through the middle of somebody's scene: back the way they came
		w.dir = -w.dir
		w.path = PackedVector3Array()
		w.wait = randf_range(1.2, 2.4)
	if near < 3.2 and _hush <= 0.0 and w.said <= 0.0 and g.busy == 0 and not g.robot and g.guards.is_empty() and g.norb.talking <= 0.0 and g.place.inside < 0:
		_hush = randf_range(16.0, 34.0)
		w.said = 70.0
		var hat := Disguise.hail()
		if hat == "": hat = YouWore.passing()
		if hat == "" and randf() < 0.5: hat = Pointed.word(g) # something odd, a street or two over
		g.bark(hat if hat != "" else Fresh.of(PassersBy.PASSING[w.who]), q)
	if near < 1.9 and w.met <= 0.0 and not w.cross: # a moment, in case he wants something
		w.met = 22.0
		w.stop = 2.6
	w.stop -= dt
	w.wait -= dt
	if w.stop > 0.0 or w.wait > 0.0:
		q.speed = 0.0
		if w.stop > 0.0 and near < 4.0: q.face_to(me)
		return
	if w.path.is_empty():
		_on(g.place, w)
		if w.path.is_empty(): return
	var d: Vector3 = (w.path[0] - q.position) * Vector3(1, 0, 1)
	if d.length() < 0.15:
		w.path.remove_at(0)
		return
	if w.cross and Roads.on_road(g.place, q.position + d.normalized() * 1.2) and not Roads.on_road(g.place, q.position): # at the curb
		if w.look < 7.0 and _coming(g, q.position, w.to):
			w.look += dt
			q.speed = 0.0
			return
	else: w.look = 0.0
	if Roads.on_road(g.place, q.position): # somebody's going by right in front of them
		var to := q.position + d.normalized() * 0.4
		if w.held < 3.0 and g.life.cars.any(func(c: Dictionary) -> bool: return c.n != null and is_instance_valid(c.n) and Traffic._touches(c.n, Vector2(to.x, to.z), 1.4)):
			w.held += dt if g.life.cars.all(func(c: Dictionary) -> bool: return c.n == null or c.v < 0.2 or c.n.position.distance_to(q.position) > 5.0) else 0.0
			q.speed = 0.0
			return
	else: w.held = 0.0
	var pace: float = PassersBy.WHO[w.who].pace * (1.25 if w.cross else 1.0)
	q.position += d.limit_length(minf(d.length(), pace * dt))
	q.speed = pace
	q.set_meta("out", true)
	q.turn(atan2(d.x, d.z) + (PI if PassersBy.WHO[w.who].has("back") else 0.0))


## Anything on its way to where they'd cross?
static func _coming(g: Game, a: Vector3, b: Vector3) -> bool:
	for c: Dictionary in g.life.cars:
		if c.n == null or not is_instance_valid(c.n) or c.v < 0.4: continue
		var at: Vector3 = c.n.position
		var on := Geometry3D.get_closest_point_to_segment(at, a, b)
		if on.distance_to(at) < 3.0 + c.v * 2.2 and (on - at).dot(c.n.basis.z) > -1.0: return true
	return false


# ---------------------------------------------------------------- the robot

static func try_out(g: Game) -> void:
	var p := g.place
	var over := {}
	var most := 0
	var short := 0 # places where fewer are out than want() asks for
	var moved := 0.0
	g.set_hour(15.0, true)
	for at: Vector3 in [Vector3(-60, 0, 100), Vector3(200, 0, 99), Vector3(340, 0, 155)]:
		g.norb.position = p.nearest_free(at)
		var had := {}
		for i in 60 * 30:
			Traffic.run(g, 1.0 / 30.0)
			most = maxi(most, _out.size())
			for w: Dictionary in _out:
				if had.has(w.who): moved += had[w.who].distance_to(w.p.position)
				had[w.who] = w.p.position
				if p.hits(w.p.position, 0.15): over["%s is standing in something at %s" % [w.who, w.p.position.snapped(Vector3.ONE)]] = true
				if p.room_of(w.p.position) >= 0: over["%s has gone indoors at %s" % [w.who, w.p.position.snapped(Vector3.ONE)]] = true
		if _out.size() < want(p, g.norb.position, g.hour) - 1: short += 1 # one may just have gone home
	for k: String in over: push_error("ROBOT FAILED: " + k)
	if most < 4 or short > 0 or moved < 500.0: push_error("ROBOT FAILED: hardly anybody's out: %d of them, %d metres" % [most, moved])
	var again: String = PassersBy.WHO.keys().filter(func(q: String) -> bool: return not p.folk.has(q))[0] # home, out again, and everybody's sent off just as they're wanted back
	var w := {"at": g.norb.position + Vector3(9, 0, 0), "along": true}
	start(g, again, w)
	_away(p, w)
	start(g, again, {"at": w.at, "along": true})
	p.drop(again)
	start(g, again, {"at": w.at, "along": true})
	_out.clear()
	await g.get_tree().process_frame
	await g.get_tree().process_frame
	if p.folk.has(again) and not is_instance_valid(p.folk[again]): push_error("ROBOT FAILED: somebody's out who isn't there any more")
	print("WALKS: %d out at the most, %d metres between them" % [most, moved])

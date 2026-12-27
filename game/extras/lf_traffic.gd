class_name Traffic
extends RefCounted
## Cars that are on their way somewhere. They keep to the right, turn corners, take turns at the crossings, and stop for anybody.
## There are only ever a few, near him and out of his sight when they come and go, however big the town is.
##
## A car has a route: points half a metre apart, a couple of corners ahead of it. A "gate" is the stretch of that route that goes
## through a crossing. Only one car at a time has a crossing, and it doesn't take it until it can see its way out the other side, so
## nobody ever waits for somebody who's waiting for them.
##
## Anything that goes its rounds (the garbage truck, the ice cream truck) is one of these as well: see send().

const STEP := 0.5 # from one point of a route to the next
const LONG := 2.05 # from the middle of a car to its bumper
const FAR := 52.0 # a car this far off is gone
const KINDS := [["car", 9], ["lf_pickup", 3], ["lf_van", 2]]
const PAINT := ["7a3b38", "4a6a7a", "8a7a5a", "5a6a4a", "c8a84a", "6a5a7a", "a8a498", "3e4a5e", "b8b4a8", "8a5a3a", "5a7a78"]
const SHY := ["He waved me across. I waved him across. We were there a while.", "It STOPPED for me. They only do that if they know who you are.", "He's not honking at me. He's honking at the situation.", "Pedestrians have the right of way. I've got it on a card.", "I looked both ways. Then I looked up. Nobody ever looks up."]
const FACTS := ["The yellow lines aren't yellow. They're \"federal yellow\". There's a NUMBER for it.", "The first speeding ticket was for eight miles an hour. The policeman was on a bicycle.", "There were stop signs before there was anybody to stop. They were YELLOW, till 1954. Then something happened. In 1954.",
	"A car spends ninety five percent of its life parked. So it's mostly a CLOSET, with a radio.", "The left lane was invented by a woman in California. She'd met a truck."]

static var _next := 1.0
static var _own := {} # crossing: the car that has it


## Where this is what drives, instead of life.gd.
static func on(p: Place) -> bool: return p != null and p.key == "pudding"


## How many there should be about, around him, at this hour.
static func want(p: Place, at: Vector3, h: float) -> int:
	if Extras.having("no_cars").any(func(f: GDScript) -> bool: return f.call("no_cars", p, at)): return 0
	var n := 1 if h < 5.0 or h >= 23.0 else 2 if h >= 21.0 or h < 6.5 else 3 if h >= 19.5 else 5 if h >= 7.5 and h < 9.0 or h >= 16.5 and h < 18.5 else 4
	return clampi(n - int(quiet(p, at)), 0 if n == 1 else 1, maxi(2, 10 - Parked.near(p, at))) # ten cars about him, counting the parked ones


## How long till the next one, once one's gone by. At night the road's empty for a while in between.
static func _gap(h: float) -> float: return randf_range(35.0, 90.0) if h < 5.0 or h >= 23.0 else randf_range(10.0, 28.0) if h >= 21.0 or h < 6.0 else randf_range(0.8, 3.0)


## Houses, and nothing else, for a way around.
static func quiet(p: Place, at: Vector3) -> bool: return Roads.street_of(p, at).get("name", "") not in ["Maple Street", "Gravy Boulevard"]


# ---------------------------------------------------------------- the ways there are to go

## Every road in both directions, cut up at the crossings: {"from", "to": which crossing (-1: off the map), "a", "b": Vector2, "d": which way}
static func legs(p: Place) -> Array:
	if p.has_meta("lf_legs"): return p.get_meta("lf_legs")
	var n := Roads.net(p)
	var e := Roads.edge(p)
	var l: Array = []
	for along: bool in [true, false]:
		for r: Dictionary in n.rows if along else n.lanes:
			var stops: Array = [] # [how far along, which crossing]
			for i in n.cross.size():
				if is_same(n.cross[i].row if along else n.cross[i].lane, r): stops.append([(n.cross[i].x if along else n.cross[i].z) + 2.0, i])
			stops.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
			if stops.is_empty(): continue
			if r.a <= (e.position.x if along else e.position.y) + 1.0: stops.push_front([r.a - 11.0, -1])
			if r.b >= (e.end.x if along else e.end.y) - 1.0: stops.append([r.b + 11.0, -1])
			for i in stops.size() - 1:
				for back: bool in [false, true]:
					var a: Array = stops[i + 1 if back else i]
					var b: Array = stops[i if back else i + 1]
					var side: float = r.at + ((1.0 if back else 3.0) if along else (3.0 if back else 1.0)) # on the right
					var q := {"from": a[1], "to": b[1], "a": Vector2(a[0], side) if along else Vector2(side, a[0]), "b": Vector2(b[0], side) if along else Vector2(side, b[0]), "name": r.name, "lane": not along}
					q.d = (q.b - q.a).normalized()
					l.append(q)
	p.set_meta("lf_legs", l)
	return l


## Something's standing in the road there: a table, a truck, a crowd's chairs. Then nobody drives that way.
static func blocked(p: Place, a: Vector2, b: Vector2) -> bool:
	var e := Roads.edge(p).grow(-1.0)
	var n := ceili(a.distance_to(b))
	for i in n + 1:
		var q := a.lerp(b, float(i) / maxi(n, 1))
		if not e.has_point(q): continue
		var t := Vector2i(floori(q.x), floori(q.y))
		if (p.blocks.has(t) or p.blocks.has(t + Vector2i(1, 0)) or p.blocks.has(t - Vector2i(1, 0)) or p.blocks.has(t + Vector2i(0, 1)) or p.blocks.has(t - Vector2i(0, 1))) and p.hits(Vector3(q.x, 0, q.y), 0.8): return true
	return false


## What it is, for whoever has to move it.
static func culprit(p: Place, a: Vector2, b: Vector2) -> String:
	for n: Node3D in p._still.get_children():
		var k: Vector3 = n.get_meta("size", Vector3.ZERO)
		var at := Vector2(n.position.x, n.position.z)
		if k.y > 0.3 and Geometry2D.get_closest_point_to_segment(at, a, b).distance_to(at) < 0.7 + maxf(k.x, k.z) / 2.0: return "%s at %s" % [n.get_meta("kind", "?"), at]
	return "something"


## Whether it's any use going down this one: it has to lead somewhere, and be clear.
static func open(p: Place, leg: Dictionary) -> bool:
	if G.seconds > float(leg.get("look", -1.0)) or G.seconds < float(leg.get("look", -1.0)) - 60.0: # it's looked at again now and then
		leg.look = G.seconds + randf_range(12.0, 24.0)
		leg.open = not blocked(p, leg.a, leg.b)
	return leg.open


## Where he can go at the end of this one. Not back the way he came.
static func after(p: Place, leg: Dictionary) -> Array:
	return [] if leg.to < 0 else legs(p).filter(func(q: Dictionary) -> bool: return q.from == leg.to and q.d.dot(leg.d) > -0.5 and open(p, q))


## Goes on to the next one: the points round the corner, the gate, and the points along it.
static func _extend(p: Place, c: Dictionary) -> bool:
	var leg: Dictionary = c.leg
	if leg.to < 0: return false
	var l := after(p, leg)
	if l.is_empty(): return false
	var q: Dictionary = {}
	if c.has("pick"): q = c.pick.call(c, l)
	if q.is_empty():
		var on_ := l.filter(func(k: Dictionary) -> bool: return k.d.dot(leg.d) > 0.5)
		q = on_[0] if not on_.is_empty() and randf() < 0.55 else l.pick_random()
	var x: Dictionary = Roads.net(p).cross[leg.to]
	var mid := Vector2(x.x + 2.0, x.z + 2.0)
	# from the end of this one's straight, round, to the start of the next one's
	var corner: Vector2 = Vector2(mid.x, leg.a.y) if absf(leg.d.x) > 0.5 else Vector2(leg.a.x, mid.y)
	if absf(q.d.dot(leg.d)) < 0.5: corner = Vector2(q.a.x, leg.a.y) if absf(leg.d.x) > 0.5 else Vector2(leg.a.x, q.a.y)
	var turn: bool = absf(q.d.dot(leg.d)) < 0.5
	var from: Vector2 = corner - leg.d * (3.2 if turn else 2.0)
	var to: Vector2 = corner + q.d * (3.2 if turn else 2.0)
	_line(c.way, from)
	if turn:
		for i in range(1, 11): c.way.append(from.lerp(corner, i / 10.0).lerp(corner.lerp(to, i / 10.0), i / 10.0))
	else: _line(c.way, to)
	# it stops with its nose at the crosswalk, and it's through when its tail has gone over the other one
	var stop: Vector2 = mid - leg.d * (5.5 + LONG)
	stop = Vector2(stop.x, leg.a.y) if absf(leg.d.x) > 0.5 else Vector2(leg.a.x, stop.y)
	var clear: Vector2 = q.a + q.d * (4.0 + LONG)
	_line(c.way, clear)
	c.gates.append({"at": _nearest(c.way, stop, c.i), "end": c.way.size() - 1, "x": leg.to, "sign": leg.lane})
	c.leg = q
	return true


static func _line(way: PackedVector2Array, to: Vector2) -> void:
	var from := way[way.size() - 1]
	var n := maxi(1, roundi(from.distance_to(to) / STEP))
	for i in range(1, n + 1): way.append(from.lerp(to, float(i) / n))


static func _nearest(way: PackedVector2Array, at: Vector2, from: float) -> int:
	var best := int(from)
	var least := INF
	for i in range(int(from), way.size()):
		var far := way[i].distance_squared_to(at)
		if far < least:
			least = far
			best = i
	return best


# ---------------------------------------------------------------- one car

## Puts one on a leg, so far along it. {} if there's no room.
static func start(g: Game, leg: Dictionary, far: float, kind := "", o := {}) -> Dictionary:
	var p := g.place
	var at: Vector2 = leg.a + leg.d * far
	var c := {"n": null, "lf": true, "leg": leg, "way": PackedVector2Array([at, at + leg.d * STEP]), "i": 0.0, "v": 4.0, "gates": [], "top": randf_range(4.6, 6.4), "honk": 1.5, "held": 0.0, "wait": 0.0, "in": 0.0, "lost": 0.0, "r": [0.0, 1.0, 0.0]}
	for k: Dictionary in g.life.cars:
		if k.n != null and is_instance_valid(k.n) and Vector2(k.n.position.x, k.n.position.z).distance_to(at) < 8.0: return {}
	if kind == "": kind = _some_kind()
	c.kind = kind
	c.n = Kit.prop(kind, {"c": PAINT[randi() % PAINT.size()]} if o.is_empty() else o)
	p.add_child(c.n)
	if Hours.dark(g.hour): g.life._headlights(c.n)
	c.n.position = Vector3(at.x, 0, at.y)
	c.n.rotation.y = atan2(leg.d.x, leg.d.y)
	_ahead(p, c)
	g.life.cars.append(c)
	return c


static func _some_kind() -> String:
	var all := 0
	for q: Array in KINDS: all += q[1]
	var r := randi() % all
	for q: Array in KINDS:
		r -= q[1]
		if r < 0: return q[0]
	return "car"


## Always at least one crossing further than it could need.
static func _ahead(p: Place, c: Dictionary) -> void:
	while c.way.size() - c.i < 40.0 / STEP and not c.get("ends", false):
		if not _extend(p, c):
			_line(c.way, c.leg.b if c.leg.to < 0 else c.leg.b - c.leg.d * (5.5 + LONG + 0.5)) # off the map, or up to where he can't go on
			c.ends = true


## Something that's got to go somewhere. It's put on the nearest road to him that he can't see, on its way to him.
## o: what's passed to the prop. The dictionary that comes back is the car: set "top" (how fast), "pick" (func(car, legs) -> the one to take),
## "halt" (true while it's stopped for reasons of its own) and "keep" (it stays when he's far off) on it.
static func send(g: Game, kind: String, o := {}) -> Dictionary:
	for i in 12:
		var q := _somewhere(g)
		if q.is_empty(): continue
		var c := start(g, q[0], q[1], kind, o if not o.is_empty() else {"c": "d8d4c4"})
		if not c.is_empty(): return c
	return {}


static func out_of_sight(g: Game, at: Vector3, by := 150.0) -> bool:
	if g.robot or g.stage == null or g.stage._shot == null: return at.distance_to(g.norb.position) > 24.0
	return not Rect2(Vector2.ZERO, g.size).grow(by).has_point(g.stage.to_screen(at + Vector3(0, 0.8, 0))) and at.distance_to(g.norb.position) > 15.0


## Whether there's a car there.
static func busy_at(g: Game, at: Vector3) -> bool:
	return g.life.cars.any(func(c: Dictionary) -> bool: return c.n != null and is_instance_valid(c.n) and c.n.position.distance_to(at) < 3.0)


## A spot on a road near him that he can't see: [leg, how far along]. Most of the time it's one that leads to him.
static func _somewhere(g: Game) -> Array:
	var me := Vector2(g.norb.position.x, g.norb.position.z)
	var l: Array = []
	for q: Dictionary in legs(g.place):
		if Geometry2D.get_closest_point_to_segment(me, q.a, q.b).distance_to(me) < FAR - 8.0: l.append(q)
	for i in 10:
		if l.is_empty(): return []
		var q: Dictionary = l.pick_random()
		var long: float = q.a.distance_to(q.b)
		var from := 0.0 if q.from < 0 else 8.5 # not in the middle of a crossing
		var to: float = long if q.to < 0 else long - 10.5
		if to <= from: continue
		var far := randf_range(from, to)
		var at: Vector2 = q.a + q.d * far
		if at.distance_to(me) > FAR - 6.0 or not out_of_sight(g, Vector3(at.x, 0, at.y)): continue
		if q.d.dot(me - at) < 0.0 and i < 7: continue
		if q.to >= 0 and after(g.place, q).is_empty() or not open(g.place, q): continue
		return [q, far]
	return []


# ---------------------------------------------------------------- every frame. life.gd calls it, so they don't stop while he's talking

## Not called "tick": extras.gd calls every one of those as well, so the cars and the people went twice as fast until he talked to
## somebody, and cars from town turned up in other places.
static func run(g: Game, dt: float) -> void:
	var p := g.place
	Walks.step(g, dt)
	TownParade.step(g, dt)
	var me := g.norb.position
	var folk: Array = [] # whoever's near enough to a road to matter
	for who: String in p.folk:
		var q: Person = p.folk[who]
		if is_instance_valid(q) and q.position.y > -1.0 and q.position.distance_squared_to(me) < FAR * FAR: folk.append(Vector2(q.position.x, q.position.z))
	for q: Vector2 in more_folk: folk.append(q)
	var cars: Array = g.life.cars
	var n := 0
	for i in range(cars.size() - 1, -1, -1):
		var c: Dictionary = cars[i]
		if not c.has("lf"): continue
		if c.n == null or not is_instance_valid(c.n) or not _drive(g, c, dt, folk):
			_gone(c)
			cars.remove_at(i)
			if g.hour >= 21.0 or g.hour < 6.0: _next = maxf(_next, _gap(g.hour))
		elif not c.has("keep"): n += 1
	for k: int in _own.keys(): # whoever had it has gone home with it
		if not cars.any(func(c: Dictionary) -> bool: return is_same(c, _own[k])): _own.erase(k)
	_next -= dt
	if _next <= 0.0:
		_next = _gap(g.hour) if n < want(p, me, g.hour) else 2.0
		if n < want(p, me, g.hour):
			var q := _somewhere(g)
			if not q.is_empty(): start(g, q[0], q[1])
			else: _next = 2.0


## Anybody on foot who isn't in place.folk. Whoever walks them fills this in, every frame.
static var more_folk := PackedVector2Array()


static func _gone(c: Dictionary) -> void:
	for k: int in _own.keys():
		if is_same(_own[k], c): _own.erase(k)
	if c.n != null and is_instance_valid(c.n): c.n.queue_free()
	c.n = null


## Three circles, front to back. It's near enough to a car.
static func _touches(n: Node3D, at: Vector2, by: float) -> bool:
	var d := Vector2(n.basis.z.x, n.basis.z.z)
	var m := Vector2(n.position.x, n.position.z)
	if m.distance_squared_to(at) > (LONG + by) * (LONG + by) * 1.2: return false
	return m.distance_squared_to(at) < by * by or (m + d * 1.3).distance_squared_to(at) < by * by or (m - d * 1.3).distance_squared_to(at) < by * by


static func point(c: Dictionary, i: float) -> Vector2:
	var k := clampf(i, 0.0, c.way.size() - 1.001)
	return c.way[int(k)].lerp(c.way[int(k) + 1], fmod(k, 1.0))


static func _drive(g: Game, c: Dictionary, dt: float, folk: Array) -> bool:
	var p := g.place
	var n: Node3D = c.n
	var me := Vector2(g.norb.position.x, g.norb.position.z)
	var at := Vector2(n.position.x, n.position.z)
	var far := at.distance_to(me)
	if far > FAR and not c.has("keep"): return false
	_ahead(p, c)
	if c.get("ends", false):
		if c.i >= c.way.size() - 2.0: # off the map, or stuck for good: it goes as soon as he isn't looking
			if c.leg.to < 0 or out_of_sight(g, n.position): return false
	# how far it can go before it has to have stopped
	var room: float = (c.way.size() - 1 - c.i) * STEP + (6.0 if c.leg.to < 0 else 0.0)
	var why := ""
	var look: float = LONG + 1.0 + c.v * c.v / 9.0 + 2.0
	var steps := int(minf(look, room + LONG) / STEP) + 1
	var mind: Array = [] # only what's near enough
	for q: Vector2 in folk:
		if q.distance_to(at) < look + 2.0: mind.append(q)
	var others: Array = []
	for k: Dictionary in g.life.cars:
		if k.n != null and not is_same(k, c) and is_instance_valid(k.n) and k.n.position.distance_to(n.position) < look + 5.0: others.append(k.n)
	var close: bool = far < look + 2.0
	if far < LONG + 1.5: # right beside it: he's run at it
		var f := Vector2(n.basis.z.x, n.basis.z.z)
		if absf((me - at).dot(Vector2(f.y, -f.x))) < 1.3 and ((me - at).dot(f) > -1.0 or c.has("give")) and absf((me - at).dot(f)) < LONG + 0.8:
			room = 0.0
			why = "him"
	for s in range(2, steps):
		var q := point(c, c.i + s)
		var off := s * STEP
		if close and off > 1.0 and q.distance_to(me) < 1.45 and off - LONG - 1.3 < room:
			room = off - LONG - 1.3
			why = "him"
		for f: Vector2 in mind:
			if off > 1.0 and q.distance_to(f) < 1.3 and off - LONG - 1.2 < room:
				room = off - LONG - 1.2
				why = "folk"
		for o: Node3D in others:
			if off > LONG and off - LONG - 0.8 < room and _touches(o, q, 1.62):
				room = off - LONG - 0.8
				why = "car"
	# somebody's still squeezing past it: it doesn't pull off with them there, unless they've stopped for good
	var by: bool = c.v < 0.5 and mind.any(func(f: Vector2) -> bool: return _touches(n, f, 1.15))
	c.by = float(c.get("by", 0.0)) + dt if by else 0.0
	if by and c.by < 8.0:
		room = 0.0
		why = "folk"
	# the next crossing, if it hasn't got it yet
	for k: Dictionary in c.gates.duplicate():
		if c.i > k.end:
			if is_same(_own.get(k.x), c): _own.erase(k.x)
			c.gates.erase(k)
	var need: Array = []
	var till := -1.0
	for k: Dictionary in c.gates: # two that are next to each other are taken together, or he'd stand on one to wait for the other
		if till < 0.0 or k.at < till + 2.0:
			need.append(k)
			till = k.end
		else: break
	if not need.is_empty() and not need.all(func(k: Dictionary) -> bool: return is_same(_own.get(k.x), c)):
		var off: float = (need[0].at - c.i) * STEP
		if off < 3.5 + c.v * c.v / 7.0:
			if need[0].sign and c.wait < 0.5 and off < 0.7 and c.v < 0.3: c.wait += dt # there's a sign, and he's the sort who stops
			if (not need[0].sign or c.wait >= 0.5 or c.has("bold")) and _through(g, c, need):
				for k: Dictionary in need: _own[k.x] = c
				c.wait = 0.0
			elif off < room:
				room = off
				why = "gate"
	if c.get("halt", false): room = minf(room, 0.0)
	c.why = why
	# as fast as he'd like to, slower for a corner, and never faster than he can stop in
	var top: float = c.top
	var a := (point(c, c.i + 3) - point(c, c.i)).normalized()
	var b := (point(c, c.i + 9) - point(c, c.i + 6)).normalized()
	if a.dot(b) < 0.97: top = minf(top, 3.0)
	top = minf(top, sqrt(maxf(0.0, room) * 7.0))
	c.v = move_toward(c.v, top, dt * (3.0 if top > c.v else 11.0))
	if room <= 0.02: c.v = move_toward(c.v, 0.0, dt * 25.0)
	c.i += minf(c.v * dt, maxf(room, 0.0)) / STEP
	var to := point(c, c.i)
	n.position.x = to.x
	n.position.z = to.y
	var way := point(c, c.i + 2.6) - point(c, c.i - 2.6)
	if way.length() > 0.1: n.rotation.y = atan2(way.x, way.y)
	n.visible = p.inside < 0 or p.seen(n.position)
	if c.i > 60.0 and (c.gates.is_empty() or c.gates[0].at > 30): _forget(c, 24)
	# somebody's in the way
	c.held = c.held + dt if c.v < 0.2 and why == "him" else 0.0
	if c.held > 0.0:
		c.honk -= dt
		if c.honk <= 0.0 and g.busy == 0:
			c.honk = randf_range(5.0, 9.0)
			if not g.robot: Sound.from(n.position, "beepbeep", -10.0, 1.0 if c.kind == "car" else 0.8)
			if _said < G.seconds and randf() < 0.35 and g.norb.talking <= 0.0:
				_said = G.seconds + 240.0
				g.bark(Fresh.of(SHY))
	else: c.honk = 1.5
	_push(g, c, dt)
	return true


static var _said := 0.0


## What's behind it.
static func _forget(c: Dictionary, n: int) -> void:
	c.way = c.way.slice(n)
	c.i -= n
	for k: Dictionary in c.gates:
		k.at -= n
		k.end -= n


## Whether nobody has the crossing, and there's nobody standing still on the other side of it.
static func _through(g: Game, c: Dictionary, need: Array) -> bool:
	for k: Dictionary in need:
		if _own.has(k.x) and not is_same(_own[k.x], c): return false
	var last: int = need[-1].end
	for q: Dictionary in g.life.cars:
		if q.n == null or is_same(q, c) or not is_instance_valid(q.n): continue
		if q.n.position.distance_to(c.n.position) > 40.0: continue
		for i in range(int(need[0].at) + 5, last + 5, 2):
			if _touches(q.n, point(c, i), 1.62): return false
	return true


## Nobody walks through a car, and nobody's ever stuck on one: he slides off to the side, whichever's nearer.
static func _push(g: Game, c: Dictionary, dt: float) -> void:
	var n: Node3D = c.n
	var off := g.norb.position - n.position
	var fwd := Vector3(n.basis.z.x, 0, n.basis.z.z).normalized()
	var side := Vector3(fwd.z, 0, -fwd.x)
	var x := off.dot(side)
	var z := off.dot(fwd)
	if absf(x) > 1.12 or absf(z) > LONG + 0.22 or g.robot and not g.has_meta("lf_try"):
		c["in"] = maxf(0.0, c["in"] - dt * 0.2)
		if c["in"] <= 0.0:
			c.erase("side")
			c.erase("give")
		return
	c["in"] += dt
	if z < -1.5 and not c.has("give"): # he's run into the back of it
		g.norb.position = g.place.slide(g.norb.position, -fwd * dt * (5.0 + c.v))
		if c.v > 0.5: c["in"] = 0.0
		return
	if c["in"] > 1.2: c.give = true # there's a wall there, or he's being led straight at it. Let him through, then
	if c.has("give"): return
	if not c.has("side"): c.side = 1.0 if x > 0.0 or absf(x) < 0.1 and off.dot(side) >= 0.0 else -1.0
	var was := g.norb.position
	g.norb.position = g.place.slide(was, side * c.side * dt * 5.0)
	if g.norb.position.distance_to(was) < dt * 1.0: c.side = -c.side


## The very slow one. See Life.happen().
static func beige(g: Game) -> void:
	var c := send(g, "car", {"c": "b8a684"})
	if c.is_empty(): return
	c.top = 3.0
	for i in 40:
		await g.wait(0.5)
		if c.n == null or not is_instance_valid(c.n) or c.n.position.distance_to(g.norb.position) < 8.0: break
	if c.n == null or not is_instance_valid(c.n): return
	c.top = 1.4
	g.bark("NOTHING TO SEE.", c.n)
	await g.wait(2.4)
	c.top = 6.5
	g.bark("It's got a very nice voice. I've told it my birthday.")


static func clear(g: Game) -> void:
	for c: Dictionary in g.life.cars:
		if c.has("lf"): _gone(c)
	g.life.cars = g.life.cars.filter(func(c: Dictionary) -> bool: return not c.has("lf"))
	_own.clear()


# ---------------------------------------------------------------- what they drive, and where they leave it

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"lf_pickup":
			var c := Color(o.get("c", "6a7a5a"))
			m.size = Vector3(1.8, 1.6, 4.1)
			_wheels(m, 1.3)
			m.soft(Vector3(0, 0.62, 0.1), Vector3(1.76, 0.5, 4.1), 0.12, c)
			m.soft(Vector3(0, 1.16, 0.45), Vector3(1.56, 0.8, 1.35), 0.16, c.lightened(0.04))
			_glass(m, 1.22, 0.45, 1.12, 0.79)
			m.box(Vector3(0, 0.9, -1.15), Vector3(1.46, 0.08, 1.66), c.darkened(0.45))
			for x: float in [-0.8, 0.8]: m.box(Vector3(x, 0.98, -1.12), Vector3(0.14, 0.34, 1.74), c)
			m.box(Vector3(0, 0.98, -1.95), Vector3(1.6, 0.34, 0.1), c)
			match absi(hash(str(o))) % 3:
				0: m.box(Vector3(0.2, 1.08, -1.1), Vector3(0.8, 0.36, 0.7), Color("a88a5a"), 1)
				1:
					for i in 3: m.bar(Vector3(-0.4 + i * 0.35, 1.02, -1.9), Vector3(-0.4 + i * 0.35, 1.12, -0.35), 0.05, Color("c8a060"))
			_lights(m)
		"lf_van":
			var c := Color(o.get("c", "b8b4a8"))
			m.size = Vector3(1.8, 1.95, 4.1)
			_wheels(m, 1.3)
			m.soft(Vector3(0, 0.62, 0), Vector3(1.76, 0.56, 4.1), 0.12, c)
			m.soft(Vector3(0, 1.32, -0.45), Vector3(1.7, 1.1, 3.1), 0.14, c.lightened(0.05))
			_glass(m, 1.42, 0.55, 0.9, 0.86)
			m.box(Vector3(0, 0.8, 0), Vector3(1.78, 0.09, 3.9), c.darkened(0.3))
			_lights(m)
		_: return false
	return true


static func _wheels(m: Kit.Mesher, z: float, r := 0.32) -> void:
	for x: float in [-1.0, 1.0]:
		for k: float in [-z, z]: m.at(Vector3(x * 0.8, r, k), Vector3(0, 0, 90)).cyl(Vector3(0, -0.11, 0), r, r, 0.22, Color("26262a")).cyl(Vector3(0, -0.12, 0), r * 0.52, r * 0.52, 0.24, Color("9aa0a2")).at()


static func _glass(m: Kit.Mesher, y: float, z: float, long: float, half: float) -> void:
	for x: float in [-1.0, 1.0]: m.box(Vector3(x * half, y, z), Vector3(0.012, 0.36, long * 0.8), Color("26333c"))
	m.at(Vector3(0, y, z + long * 0.5 + 0.12), Vector3(-14, 0, 0)).box(Vector3.ZERO, Vector3(1.3, 0.42, 0.03), Color("26333c"), 0, 0.012).at()
	m.at(Vector3(0, y, z - long * 0.5 - 0.1), Vector3(0, 0, 0)).box(Vector3.ZERO, Vector3(1.2, 0.34, 0.02), Color("26333c"), 0, 0.012).at()


static func _lights(m: Kit.Mesher) -> void:
	for x: float in [-1.0, 1.0]:
		m.box(Vector3(x * 0.62, 0.64, 2.05), Vector3(0.34, 0.16, 0.03), Color("e8e2c0"), 0, 0.2)
		m.box(Vector3(x * 0.72, 0.66, -2.05), Vector3(0.2, 0.2, 0.03), Color("a02a24"))
	for z: float in [-2.07, 2.07]: m.box(Vector3(0, 0.4, z), Vector3(1.6, 0.14, 0.06), Color("8f979a"))

class_name Way
## The arrow at the edge of the screen shows the way he'd walk, not the way a bird would: round the house and in at the door,
## not into the wall between him and it.

const LOOK := 0.2 # seconds from one look at the way to the next
const FAR := 24.0 # metres of it that matter just now

static var _at := {} # what it leads to: [when it was looked at, where to head for now, how it's turned on the screen, where it is there]
static var _in: Place
static var _ways := {} # what it leads to: [the way there, how far along it he is, what the paths were then]
static var _next: Variant = null # the corner he's making for, on the screen
static var _key := Vector2i.ZERO # ...and which of them that was


## Which way to point on the screen, for something at `at`. `straight` is where it would point if there was nothing in between.
static func toward(st: Stage, at: Vector3, straight: Vector2) -> Vector2:
	var g := Game.me
	_next = null
	if g == null or g.place == null or g.norb == null or not g.playing: return straight.normalized()
	if not is_same(_in, g.place):
		_in = g.place
		_at = {}
		_ways = {}
	var now := Time.get_ticks_msec() / 1000.0
	var k := Vector2i(roundi(at.x), roundi(at.z))
	_key = k
	var q: Array = _at.get(k, [])
	if q.is_empty() or now - float(q[0]) > LOOK:
		var to: Variant = next(g.place, g.norb.position, at, _way(g.place, g.norb.position, at))
		if q.is_empty() or now - float(q[0]) > 1.0: q = [now, to, null, null]
		else: q = [now, to, q[2], q[3]]
		_at[k] = q
	var d := straight.normalized()
	if q[1] != null:
		var me := g.norb.position
		var there: Vector3 = q[1]
		var on := st.to_screen(Vector3(there.x, me.y, there.z)) - st.to_screen(me)
		if on.length() > 1.0: d = on.normalized()
		_next = st.to_screen(me + Vector3(0, 0.6, 0)) + d * maxf(on.length(), 95.0)
	if q[2] is Vector2: d = Vector2.from_angle(lerp_angle((q[2] as Vector2).angle(), d.angle(), 0.2)) # it swings round, it doesn't jump
	q[2] = d
	return d


## Where it goes: at the edge, or right there in the doorway, when that's on the screen. `room` is the screen, less the edges, and `under` says what's behind the boxes in the corners.
static func sits(edge: Vector2, room: Rect2, under: Callable) -> Vector2:
	var q := edge
	if _next != null and room.has_point(_next) and not under.call(_next): q = _next
	var a: Array = _at.get(_key, [])
	if a.is_empty(): return q
	var was: Variant = a[3]
	a[3] = q if was == null or q.distance_to(was) > 500.0 else (was as Vector2).lerp(q, 0.2)
	return a[3]


## The rest of the way he was shown, as long as he keeps to it, and a new one when he doesn't.
static func _way(p: Place, me: Vector3, at: Vector3) -> PackedVector3Array:
	me.y = 0.0
	var w: Array = _ways.get(_key, [])
	if not w.is_empty() and w[2] == p.paths_made:
		var all: PackedVector3Array = w[0]
		var by := -1
		for i in range(w[1], mini(all.size(), int(w[1]) + 48)):
			if by < 0 or all[i].distance_to(me) < all[by].distance_to(me): by = i
		if by >= 0 and all[by].distance_to(me) < 8.0 and p.clear(me, all[by]):
			w[1] = by
			return all.slice(by, by + 60) # more than next() looks at
	if _ways.size() > 40: _ways.clear() # somebody who walks about leaves one behind at every step
	w = [p.path(me, Vector3(at.x, 0, at.z)), 0, p.paths_made]
	_ways[_key] = w
	return w[0]


## The farthest bit of the way he can walk to in a straight line from here. Nothing if there's no way, or no corner to go round.
static func next(p: Place, me: Vector3, at: Vector3, way := p.path(me, Vector3(at.x, 0, at.z))) -> Variant:
	if way.size() < 2: return null
	me.y = 0.0
	var gone := 0.0
	var best: Variant = null
	var tight: Variant = null # in a doorway, there's only room for the next step or so
	for i in range(1, way.size()):
		gone += way[i - 1].distance_to(way[i])
		if gone > FAR: break
		if gone > 3.0 and i % (4 if gone > 8.0 else 2) and i < way.size() - 1: continue # every other one will do, that far off
		if open(p, me, way[i], 0.32): best = way[i]
		elif best != null and gone > 3.0 and (best as Vector3).distance_to(way[i]) > 5.0: break # round the corner by now
		elif gone <= 1.6 and open(p, me, way[i], 0.25): tight = way[i]
	if best == null or me.distance_to(best) < 0.8 and tight != null: best = tight
	if best == null: best = way[0] if me.distance_to(way[0]) > 0.12 else way[1]
	return null if best == way[-1] and (best as Vector3).distance_to(Vector3(at.x, 0, at.z)) < 3.0 else best


## Whether there's room for him all the way along, and not only for a line.
static func open(p: Place, a: Vector3, b: Vector3, room: float) -> bool:
	var n := ceili(a.distance_to(b) / 0.2)
	for i in range(1, n + 1):
		if p.hits(a.lerp(b, float(i) / n), room if i > 1 and i < n else 0.24): return false
	return true

class_name Roads
extends RefCounted
## Where the roads are, for whatever goes along them: signs, cars, the mail, the garbage truck, the parade.
## It reads the names out of streets.gd and then looks at the ground to see how far each one goes, so a street that's moved, or made
## longer, needs nothing here. A road is 4 wide: its first metre row (z, or x for a lane) is the number it's known by.

const ASPHALT := 7
## The old town's own, which aren't in streets.gd.
const OLD_ROWS := {"m": ["Maple Street", 38], "g": ["Gravy Boulevard", 66]}


## How far the map goes.
static func edge(p: Place) -> Rect2: return Rect2(0, 0, p.w, p.d)


## {"rows": [{"key", "name", "at" (z), "a", "b" (from x to x)}], "lanes": [the same, the other way round], "cross": [{"x", "z", "row", "lane"}]}
static func net(p: Place) -> Dictionary:
	if p.has_meta("lf_net"): return p.get_meta("lf_net")
	var rows := {}
	for k: String in OLD_ROWS: rows[OLD_ROWS[k][1]] = [k, OLD_ROWS[k][0]]
	for k: String in Streets.rows():
		var q: Array = Streets.ROWS[k]
		if not rows.has(int(q[1])): rows[int(q[1])] = [k, q[0]]
	var lanes := {52: ["spoon", "Spoon Lane"]}
	for k: String in Streets.lanes(): lanes[int(Streets.LANES[k][1])] = [k, Streets.LANES[k][0]]
	var n := {"rows": _runs(p, rows, true), "lanes": _runs(p, lanes, false), "cross": []}
	for r: Dictionary in n.rows:
		for l: Dictionary in n.lanes:
			if l.at >= r.a - 1 and l.at + 4 <= r.b + 1 and r.at >= l.a - 1 and r.at + 4 <= l.b + 1: n.cross.append({"x": l.at, "z": r.at, "row": r, "lane": l})
	p.set_meta("lf_net", n)
	return n


static func _runs(p: Place, from: Dictionary, along: bool) -> Array:
	var l: Array = []
	var e := edge(p)
	var lo := floori(e.position.x if along else e.position.y)
	var hi := floori(e.end.x if along else e.end.y)
	var at := from.keys()
	at.sort()
	for k: int in at:
		var a := lo
		var on := false
		for i in range(lo, hi + 1):
			var road := i < hi and _road(p, i, k + 1, along) and _road(p, i, k + 2, along)
			if road and not on: a = i
			if on and not road and i - a >= 20: l.append({"key": from[k][0], "name": from[k][1], "at": k, "a": a, "b": i})
			on = road
	return l


static func _road(p: Place, i: int, k: int, along: bool) -> bool:
	return p.underfoot(Vector3(i + 0.5, 0, k + 0.5) if along else Vector3(k + 0.5, 0, i + 0.5)) == ASPHALT


## Out where the cars go.
static func on_road(p: Place, at: Vector3) -> bool:
	for r: Dictionary in net(p).rows:
		if at.z > r.at and at.z < r.at + 4 and at.x >= r.a and at.x <= r.b: return true
	for r: Dictionary in net(p).lanes:
		if at.x > r.at and at.x < r.at + 4 and at.z >= r.a and at.z <= r.b: return true
	return false


## The street a house is on: the first road to the south of it.
static func street_of(p: Place, at: Vector3) -> Dictionary:
	for r: Dictionary in net(p).rows:
		if r.at > at.z and r.at < at.z + 18.0 and at.x >= r.a and at.x < r.b: return r
	return {}


## Which one he's on, sidewalks and all, or {}. At a corner it's the one he was on already.
static func under(p: Place, at: Vector3, was := "") -> Dictionary:
	var found := {}
	for r: Dictionary in net(p).rows:
		if at.z > r.at - 2.0 and at.z < r.at + 6.0 and at.x > r.a - 2 and at.x < r.b + 2:
			if r.name == was: return r
			found = r
	for r: Dictionary in net(p).lanes:
		if at.x > r.at - 2.0 and at.x < r.at + 6.0 and at.z > r.a - 2 and at.z < r.b + 2:
			if r.name == was: return r
			if found.is_empty(): found = r
	return found


## Every house has a number, and they go up as you walk east. Norb's is 300.
static func number(x: float) -> int: return (floori(x) + 140) * 2


## "300 Maple Street", for anything that stands north of a street. Nothing, if it's out in the open.
static func address(p: Place, at: Vector3) -> String:
	var r := street_of(p, at)
	return "" if r.is_empty() else "%d %s" % [number(at.x), r.name]

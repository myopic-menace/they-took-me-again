class_name Closed
extends RefCounted
## What he never gets into, whatever he does: whole buildings, and the parts of a building that aren't his business.
## There's no key to any of it, and nobody ever says that there is. A door with a padlock is keys.gd's, and it does open.
##
## Closed.area(p, "gr", Rect2i(4, 8, 6, 3), {...})   a part of a house that's just BLACK. Behind the counter, up the stairs, the back
## Closed.building(p, "fc", Rect2i(4, 8, 24, 12), {...})   a building, walls and roof and all, and it's solid
## Closed.door(p, "fc_door", 12, 20, 0, {...})   a door on a wall that's only ever a door from the outside
##
## All of them go where the place is built, after its rooms and before finish(). tests/reach.gd looks at every one: nobody can stand in
## it, nothing to use, find or talk to is in it, no way through is left open, and nobody mentions a key.

const BLACK := Color("060607")
## For a door with nothing of its own to say.
const DOORS := ["It doesn't open. It's not that KIND of door.", "\"STAFF ONLY.\" I've asked to be staff. They said it's not a STATE OF MIND.", "I knocked. The door knocked back. No, that was the echo.",
	"It's shut. Some things are just shut. That's what makes the OTHER things open.", "Nobody goes in there. I've watched. Nobody comes out, either. So that adds up."]
const FACTS := ["Every shop's got a door you never see open. If you added up all the rooms behind them, you'd have a second town.", "I don't need to know what's in there. I need it to know that I'm not asking.",
	"\"Staff only\" means there's a thing only STAFF know. They get it on their first day. It's in an envelope."]


## A part of a house that he can't go in or see into. r: which tiles. They're walled in and black, and the walls round it are the
## walls of the rooms next to it. It belongs to the north or the west of a room, where the wall between can be seen: to the south or
## the east that's cut down, and it's a black floor. Say "open": true for no wall at all, like the dark at the top of the stairs.
## door: [x, z, dir] for a door to it, id and what's said of it as in door().
static func area(p: Place, house: String, r: Rect2i, o := {}) -> void:
	p.room(house, o.get("name", "Not for him"), r.position.x, r.position.y, r.size.x, r.size.y, BLACK, 0, BLACK)
	if o.get("open", false): # what's past here can't be made out, and that's all there is to it
		for k: Vector3i in _round(r):
			if p.edges.has(k) and _between(p, k): p.edges[k] = {"kind": "dark", "house": house}
	_shut_up(p, r, o)


## A whole building. c, p, rc and roof as for Place.house(), and tall: how high the walls go (2.6, and 5 at the most: it hides what's
## behind it). doors: [[x, z, dir, id, {...}]] as in door(). windows: [[x, z, dir, how many]]. Nobody can see in.
static func building(p: Place, id: String, r: Rect2i, o := {}) -> void:
	p.house(id, r.position.x, r.position.y, r.size.x, r.size.y, o)
	for k: Vector3i in _round(r): p._edge(k.x, k.y, k.z, id)
	for q: Array in o.get("windows", []):
		p.window(q[0], q[1], q[2], q[3] if q.size() > 3 else 1)
		for i in (q[3] if q.size() > 3 else 1): p.edges[Vector3i(q[0] + (i if q[2] == 0 else 0), q[1] + (i if q[2] == 1 else 0), q[2])]["blind"] = true
	_shut_up(p, r, o)
	for q: Array in o.get("doors", []): door(p, q[3], q[0], q[1], q[2], q[4] if q.size() > 4 else {})


## A door that's part of the wall. It faces south (dir 0) or east (dir 1), which is where it's seen from.
## name, says: what he says about it, one after the other. c: its color. t: a word or two on it. wide: 2 for a pair, or a shutter.
## style: "" for a door, "steel" for one with no handle, "shutter" for one that rolls up. bricked: it used to be a door.
## verb: "Knock" if there might be anybody in, and then answer: what's said from behind it, if anything is. reply: and what he says to that.
static func door(p: Place, id: String, x: int, z: int, dir: int, o := {}) -> Node3D:
	var wide: float = o.get("wide", 1)
	var at := Vector3(x + wide / 2.0, 0, z + 0.07) if dir == 0 else Vector3(x + 0.07, 0, z + wide / 2.0)
	var n := p.put("cl_door", at.x, at.z, 0 if dir == 0 else 90, o, {"id": id, "name": o.get("name", "A door"), "look": _says(id, o, 0), "free": true, "reach": 1.1 + wide / 2.0})
	n.set_meta("wall", true)
	p.things[id].closed = o
	return n


static func _round(r: Rect2i) -> Array:
	var l := []
	for i in range(r.position.x, r.end.x): l += [Vector3i(i, r.position.y, 0), Vector3i(i, r.end.y, 0)]
	for j in range(r.position.y, r.end.y): l += [Vector3i(r.position.x, j, 1), Vector3i(r.end.x, j, 1)]
	return l


## Whether there's a room of the same house on both sides.
static func _between(p: Place, k: Vector3i) -> bool:
	var a := p.room_of(Vector3(k.x + 0.5, 0, k.y + 0.5))
	var b := p.room_of(Vector3(k.x + (0.5 if k.z == 0 else -0.5), 0, k.y + (-0.5 if k.z == 0 else 0.5)))
	return a >= 0 and b >= 0 and p.rooms[a].house == p.rooms[b].house


static func _shut_up(p: Place, r: Rect2i, o: Dictionary) -> void:
	p.block(Vector3(r.position.x + r.size.x / 2.0, 0, r.position.y + r.size.y / 2.0), Vector3(r.size.x, 1, r.size.y))
	p.set_meta("closed", p.get_meta("closed", []) + [r])
	if o.has("door"):
		var d: Array = o.door
		door(p, o.id, d[0], d[1], d[2], o)
	if o.has("out"): p.pens.append({"in": Rect2(r), "out": o.out, "shut": true}) # a save from before it was shut


## Everything that's the matter with what's closed in this place. For the tests.
static func wrong(p: Place) -> Array:
	var bad := []
	for r: Rect2i in p.get_meta("closed", []):
		for j in range(r.position.y * 2, r.end.y * 2):
			for i in range(r.position.x * 2, r.end.x * 2):
				if not p.grid.is_point_solid(Vector2i(i, j)): bad.append("he can stand in what's closed at %.1f, %.1f" % [i / 2.0, j / 2.0])
		for k: Vector3i in _round(r):
			if not p.edges.has(k) or p.edges[k].kind == "door" or p.edges[k].kind == "window" and not p.edges[k].get("blind", false): bad.append("there's a way into, or a look into, what's closed at %s" % k)
		var within := func(at: Vector3) -> bool: return Rect2(r).grow(-0.01).has_point(Vector2(at.x, at.z))
		for id: String in p.things:
			if within.call(p.things[id].at): bad.append(id + " is inside what's closed")
		for id: String in p.spots:
			if within.call(p.spots[id]): bad.append("the spot %s is inside what's closed" % id)
	var key := RegEx.create_from_string("(?i)\\b(keys?|padlocks?|unlock\\w*)\\b")
	for id: String in p.things:
		if p.things[id].has("closed") and key.search(str(p.things[id].look) + str(p.things[id].closed)): bad.append(id + " talks about a key, and there isn't one")
	return bad


static func _at(id: String) -> Dictionary:
	return Game.me.place.things.get(id, {}).get("closed", {}) if Game.me and Game.me.place else {}


static func verb(id: String) -> String:
	if id == Office.DOOR and Office.on(): return "" # it's been let
	return _at(id).get("verb", "Look at the door") if Game.me and Game.me.place and Game.me.place.things.get(id, {}).has("closed") else ""


## The next thing he's got to say about it. A door with nothing of its own starts somewhere else than the one beside it.
static func _says(id: String, o: Dictionary, n: int) -> String:
	var l: Array = o.get("says", DOORS)
	return l[(n + (0 if o.has("says") else absi(hash(id)))) % l.size()]


static func use(s: Story, id: String) -> bool:
	var g := s.g
	var t: Dictionary = g.place.things.get(id, {})
	if not t.has("closed") or G.hero != "Norb" or id == Office.DOOR and Office.on(): return false
	if await Sides.door(s, id): return true # somebody was expecting him
	var o: Dictionary = t.closed
	var n := int(t.get("tried", 0))
	t.tried = n + 1
	if o.get("verb", "") == "Knock":
		g.lock()
		for i in 2:
			Sound.play("thud", -8.0, 1.5)
			await g.wait(0.18 if i == 0 else 0.7)
		if o.has("answer"): await g.say(o.get("who", VOICE), o.answer[n % o.answer.size()])
		if o.has("reply"): await g.say("Norb", o.reply[n % o.reply.size()])
		g.hush()
		g.loose()
	if o.get("verb", "") != "Knock" or not o.has("answer"): g.bark(_says(id, o, n))
	G.looked[id] = true
	return true


const VOICE := "Behind A Door"
const NAMES := {VOICE: "e8d0a0"}


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "cl_door": return false
	var w: float = o.get("wide", 1) * 1.0
	var c := Color(o.get("c", "6a5a4a"))
	m.size = Vector3(w, 0, 0)
	if o.get("bricked", false):
		m.box(Vector3(0, 1.05, 0), Vector3(w - 0.04, 2.1, 0.05), Color(o.get("c", "9a6a58")), 2)
		m.box(Vector3(0, 2.16, 0.01), Vector3(w + 0.16, 0.14, 0.08), Color("b8b0a0"), 13)
	elif o.get("style", "") == "shutter":
		for i in 13: m.box(Vector3(0, 0.08 + i * 0.16, 0.005 if i % 2 else 0.02), Vector3(w - 0.06, 0.15, 0.04), c.darkened(0.12 if i % 2 else 0.0))
		m.box(Vector3(0, 2.2, 0.06), Vector3(w + 0.1, 0.22, 0.16), c.darkened(0.25))
		for x: float in [-w / 2, w / 2]: m.box(Vector3(x, 1.05, 0.03), Vector3(0.08, 2.1, 0.1), c.darkened(0.3))
	else:
		var n := maxi(1, roundi(w))
		for i in n:
			var x := -w / 2 + (i + 0.5) * w / n
			m.box(Vector3(x, 1.03, 0), Vector3(w / n - 0.06, 2.06, 0.05), c, 0 if o.get("style", "") == "steel" else 1)
			if o.get("style", "") == "steel": m.box(Vector3(x, 0.25, 0.03), Vector3(w / n - 0.14, 0.34, 0.02), c.lightened(0.15))
			else:
				for y: float in [0.55, 1.5]: m.box(Vector3(x, y, 0.02), Vector3(w / n - 0.34, 0.7, 0.04), c.lightened(0.07), 1)
		for x: float in [-w / 2, w / 2]: m.box(Vector3(x, 1.06, 0.01), Vector3(0.07, 2.12, 0.08), c.darkened(0.35))
		m.box(Vector3(0, 2.12, 0.01), Vector3(w + 0.07, 0.08, 0.08), c.darkened(0.35))
	if o.has("t"):
		var t: String = o.t
		m.box(Vector3(0, 1.62, 0.06), Vector3(minf(w - 0.1, 0.15 * t.length() + 0.16), 0.34, 0.02), Color(o.get("tb", "e8e0cc")))
		m.say(Vector3(0, 1.62, 0.08), Vector3.ZERO, t, 0.26, Color(o.get("tc", "8a2a20")))
	return true

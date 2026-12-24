class_name Streets
extends RefCounted
## The rest of Pudding Falls: the streets that were always there, south and east of the ones he knew. It's all one map with the
## old town ("pudding"), which it's added on to without moving any of it. The roads, the lots and what's on each are here.
## What's built on a lot comes from somebody else: stores from extras/shops.gd, houses and homes from extras/hs_lots.gd, and
## what's between them from any file in extras/ with a `static func street(p: Place)`.
##
## A lot is 14 by 14, and its south side is on the sidewalk. Everything faces south, which is where it's seen from, so nothing
## taller than about 1.2 goes along the south side of a street. A door with a mat and a lamp can be got into some day. One
## without is somebody's, and all he can do is knock.

const W := 138
const D := 142
const WALK := Places.WALK
const ROAD := Places.ROAD
## East to west: [name, where the road starts, from x, to x]. Roads are 4 wide, with 2 of sidewalk on each side.
const ROWS := {"b": ["Biscuit Street", 94, 0, 138], "c": ["Custard Street", 122, 0, 138]}
## The lanes that cross them: [name, where the road starts, from z, to z]
const LANES := {"spoon": ["Spoon Lane", 52, 68, 128], "fork": ["Fork Lane", 122, 0, 128]}
## Where the lots are along a street, from the west. The third one on Biscuit Street is "b3".
const ALONG := [3, 19, 35, 59, 74, 89, 104]
## What's on each: "shop:<its key>", "home:<its name>", "green" for no building at all, or "locked".
const LOTS := {
	"b1": "locked", "b2": "shop:do", "b3": "home", "b4": "locked", "b5": "shop:hw", "b6": "locked", "b7": "home",
	"c1": "home", "c2": "locked", "c3": "shop:vi", "c4": "green", "c5": "locked", "c6": "shop:fl", "c7": "locked",
}
const PAINT := ["9aa58c", "b89a7a", "8a94a8", "c0a888", "a88a8a", "b8b49a", "7f9a98", "c4b0a0", "94889a"]
const ROOFS := ["5c4640", "4a4a52", "6a5a48", "5a3a38", "44545a"]
const SIGNS := {
	"b": ["\"BISCUIT STREET.\" Seven doors. I've got a pin for every one of them. I need more PINS.", "It's called Biscuit Street because of Mr. Biscuit. He sold SHOES."],
	"c": ["\"CUSTARD STREET.\" There was a vote. It beat \"Second Biscuit Street\" by ONE.", "It's a long street. It's got a bend in it, if you walk it with your eyes shut."],
	"spoon": ["Spoon Lane goes ALL the way down. I'd always turned round at the bowling.", "\"SPOON LANE.\" It stirs."],
	"fork": ["\"FORK LANE.\" There isn't one. It's STRAIGHT. I've written to them.", "\"FORK LANE.\" North, it's Upper Pudding. South, it's more. It's the \"MORE\" that bothers me."],
}


static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)


## The north west corner of a lot.
static func corner(id: String) -> Vector2i:
	return Vector2i(ALONG[int(id.substr(1)) - 1], int(ROWS[id[0]][1]) - 16)


## Everything south of Gravy Boulevard and east of Maple Street. places.gd calls it, once the old town's up.
static func build(p: Place) -> void:
	p.ground(118, 36, 8, 8, WALK, 13)
	p.ground(118, 38, 4, 4, ROAD, 7)
	p.ground(118, 64, W - 118, 8, WALK, 13)
	p.ground(118, 66, W - 118, 4, ROAD, 7)
	for k: String in ROWS:
		var q: Array = ROWS[k]
		p.ground(q[2], q[1] - 2, q[3] - q[2], 8, WALK, 13)
	for k: String in LANES:
		var q: Array = LANES[k]
		p.ground(q[1] - 2, q[2] + (4 if k == "spoon" else 0), 8, q[3] - q[2] - (4 if k == "spoon" else 0), WALK, 13)
	for k: String in ROWS:
		var q: Array = ROWS[k]
		p.ground(q[2], q[1], q[3] - q[2], 4, ROAD, 7)
		for i in range(q[2] + 2, q[3], 6): p.put("zebra", i + 1.0, q[1] + 2.0, 90, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	for i in range(120, W, 6): p.put("zebra", i + 1.0, 68.0, 90, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	for k: String in LANES:
		var q: Array = LANES[k]
		p.ground(q[1], q[2], 4, q[3] - q[2], ROAD, 7)
	_furnish(p)
	for id: String in LOTS: _lot(p, id, LOTS[id])
	for f: GDScript in Extras.having("street"): f.call("street", p)


static func _lot(p: Place, id: String, what: String) -> void:
	var at := corner(id)
	if what == "green": return
	if what.begins_with("shop:") and ResourceLoader.exists("res://extras/shops.gd"):
		load("res://extras/shops.gd").call("build", p, what.trim_prefix("shop:"), at.x + 2, at.y + 3)
	elif not what.begins_with("shop:") and ResourceLoader.exists("res://extras/hs_lots.gd"):
		load("res://extras/hs_lots.gd").call("lot", p, at.x, at.y, "south", id, {"is": what})
	else: _plain(p, id, at)


## A house with nobody's name on it yet. Solid, with no rooms, so it costs next to nothing.
static func _plain(p: Place, id: String, at: Vector2i) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(id) * 31 # or the houses next door come out the same
	var n := absi(rng.randi() + rng.randi())
	var ww := 9 + n % 3
	var dd := 8 + n / 3 % 2
	var x := at.x + 1 + n / 7 % maxi(1, 13 - ww)
	var z := at.y + 11 - dd
	var h := "st_" + id
	p.house(h, x, z, ww, dd, {"c": PAINT[n / 5 % PAINT.size()], "rc": ROOFS[n / 11 % ROOFS.size()], "p": [9, 9, 2, 8][n / 13 % 4], "chimney": n % 2 == 0})
	for i in ww:
		p._edge(x + i, z, 0, h)
		p._edge(x + i, z + dd, 0, h)
	for i in dd:
		p._edge(x, z + i, 1, h)
		p._edge(x + ww, z + i, 1, h)
	var door := x + 2 + n / 17 % (ww - 4)
	p.door(door, z + dd, 0, {"id": "st_d_" + id, "name": "Somebody's front door", "c": ["6a3a32", "3a5a4a", "3a4a6a", "7a6a3a"][n / 19 % 4], "lock": ["I knocked. There's somebody IN there. They're standing as still as I am.", "\"NO SOLICITORS.\" I'm not a solicitor. I'm not even a LAWYER.", "The TV went quiet. We're all being very POLITE about this."][n / 23 % 3]})
	for i: int in [x + 1, x + ww - 3]:
		if absi(i - door) > 1 and absi(i + 1 - door) > 1: p.window(i, z + dd, 0, 2)
	p.window(x + ww, z + 3, 1, 2)
	p.ground(door, z + dd, 1, 14 - 11, WALK, 13)
	p.put("mailbox", door + 1.6, at.y + 13.2, 0, {"c": PAINT[n / 29 % PAINT.size()]})
	p.put("bush", x + 0.6, z + dd + 0.8, 0, {})
	if n % 3 == 0: p.put("tree", at.x + 12.6, at.y + 2.6, 0, {"n": n % 7})


## Lamps, signs, wires, and something green to look at on the other side.
static func _furnish(p: Place) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 4242
	var clear := func(x: float) -> bool: return (x < 48.5 or x > 59.5) and (x < 118.5 or x > 129.5)
	for k: String in ROWS:
		var q: Array = ROWS[k]
		var z: float = q[1]
		for i in 7:
			var x: float = 10.0 + i * 18.5
			if clear.call(x) and x < q[3]: p.put("lamppost", x, z - 1.4)
		for i in 4:
			var x: float = 18.0 + i * 33.0
			if clear.call(x): p.put("pole", x, z + 6.4, 0, {})
		for x in range(3, int(q[3]) - 2, 7):
			var at := x + rng.randf() * 4.0
			if not clear.call(at): continue
			match rng.randi() % 5:
				0: p.put("tree", at, z + 10.4, 0, {"n": rng.randi() % 8, "s": 0.85})
				1: p.put("bench", at, z + 7.0, 180)
				_: p.put("bush", at, z + 8.0 + rng.randf() * 2.0, 0, {"flowers": ["d87a9a", "e8d05a", "e8e4d8"][rng.randi() % 3]} if rng.randi() % 2 else {})
		p.put("hydrant", 47.0 if k == "b" else 112.0, z - 1.4)
		p.put("sign", 49.0, z - 2.6, 0, {"t": (q[0] as String).to_upper(), "w": 2.6, "h": 0.5, "y": 1.5, "px": 0.26}, u("st_sign_" + k, q[0], SIGNS[k]))
		p.put("stop", 58.6, z - 1.4)
		p.put("zebra", 49.0, z + 2.0, 0)
		p.put("zebra", 119.0, z + 2.0, 0)
	p.put("sign", 59.4, 73.0, 0, {"t": "SPOON LANE", "w": 2.0, "h": 0.5, "y": 1.5, "px": 0.26}, u("st_sign_spoon", "Spoon Lane", SIGNS.spoon))
	p.put("sign", 129.2, 63.0, 0, {"t": "FORK LANE", "w": 1.9, "h": 0.5, "y": 1.5, "px": 0.26}, u("st_sign_fork", "Fork Lane", SIGNS.fork))
	for q: Array in [[20.0, 95.0, 90, "8a7a5a"], [82.0, 97.0, 270, "4a6a7a"], [108.0, 95.0, 90, "a8a498"], [30.0, 125.0, 270, "7a3b38"], [96.0, 123.0, 90, "5a6a4a"]]: p.put("car", q[0], q[1], q[2], {"c": q[3]})
	# where it stops, for now, there are trees
	for i in 46:
		p.put("pine" if rng.randf() < 0.5 else "tree", rng.randf_range(1.0, W - 1.0), rng.randf_range(129.5, 140.5), 0, {"n": i % 5, "s": [0.9, 1.05, 1.2][i % 3]})
	for i in 40:
		var at := Vector2(rng.randf_range(130.0, 137.0), rng.randf_range(2.0, 128.0))
		if at.y < 60 or at.y > 74 and absf(at.y - 96) > 6 and absf(at.y - 124) > 6: p.put("pine" if rng.randf() < 0.5 else "tree", at.x, at.y, 0, {"n": i % 5, "s": 1.05})


## The names, for his map.
static func notes() -> Array:
	var l: Array = [["Spoon Lane", 54, 82], ["Fork Lane", 124, 54]]
	for k: String in ROWS: l += [[ROWS[k][0], 30, ROWS[k][1] + 4], [ROWS[k][0], 96, ROWS[k][1] + 4]]
	return l.map(func(q: Array) -> Array: return [q[1], q[2], q[0]])

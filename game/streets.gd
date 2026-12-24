class_name Streets
extends RefCounted
## The rest of Pudding Falls: the streets that were always there, south and east of the ones he knew. It's all one map with the
## old town ("pudding"), which it's added on to without moving any of it. The roads, the lots and what's on each are here.
## What's built on a lot comes from somebody else: stores from extras/shops.gd, houses and homes from extras/hs_lots.gd, and
## what's between them from any file in extras/ with a `static func street(p: Place)`.
##
## What's heard through a door goes in `const HEARD := {"n2": ["A line."]}` in a street's own file, by lot.
##
## A lot is 14 by 14, and its south side is on the sidewalk. Everything faces south, which is where it's seen from, so nothing
## taller than about 1.2 goes along the south side of a street. A door with a mat and a lamp can be got into some day. One
## without is somebody's, and all he can do is knock.

## How many of the streets are out. 0: none, it's the old town. 1: Biscuit, Custard and Fork Lane. 2: Noodle and Pickle too. 3: all of it, to the east as well.
## The map's only as big as that. Try 3 to see what's being worked on.
const STAGE := 0
const W := 118 if STAGE < 1 else 138 if STAGE < 3 else 222
const D := 78 if STAGE < 1 else 142 if STAGE < 2 else 198 if STAGE < 3 else 226
const WALK := Places.WALK
const ROAD := Places.ROAD
## East to west: [name, where the road starts, from x, which stage it comes in]. They go on to the edge of the map. Roads are 4
## wide, with 2 of sidewalk on each side.
const ROWS := {"b": ["Biscuit Street", 94, 0, 1], "c": ["Custard Street", 122, 0, 1], "n": ["Noodle Street", 150, 0, 2], "p": ["Pickle Street", 178, 0, 2],
	"l": ["Last Street", 206, 0, 3], "s": ["Saucer Street", 38, 122, 3], "g": ["Gravy Boulevard", 66, 118, 1]}
## The lanes that cross them: [name, where the road starts, from z, which stage]. They end at the last street.
const LANES := {"spoon": ["Spoon Lane", 52, 68, 1], "fork": ["Fork Lane", 122, 0, 1], "ladle": ["Ladle Lane", 178, 36, 3]}
## Where the lots are along a street, from the west. The third one on Biscuit Street is "b3". Saucer Street and the new end of
## Gravy Boulevard only have the last five, so "s1" is at the eighth of these.
const ALONG := [3, 19, 35, 59, 74, 89, 104, 130, 145, 160, 186, 202]
## What's on each: "shop:<its key>", "home" for one he can get into, "green" for no building at all, or "locked".
const LOTS := {
	"b1": "locked", "b2": "shop:do", "b3": "home", "b4": "locked", "b5": "shop:hw", "b6": "locked", "b7": "home", "b8": "locked", "b9": "home", "b10": "locked", "b11": "green", "b12": "locked",
	"c1": "home", "c2": "locked", "c3": "shop:vi", "c4": "green", "c5": "locked", "c6": "shop:fl", "c7": "locked", "c8": "home", "c9": "locked", "c10": "locked", "c11": "home", "c12": "locked",
	"n1": "locked", "n2": "home", "n3": "shop:th", "n4": "green", "n5": "home", "n6": "locked", "n7": "shop:ck", "n8": "locked", "n9": "home", "n10": "locked", "n11": "locked", "n12": "home",
	"p1": "home", "p2": "locked", "p3": "green", "p4": "shop:pt", "p5": "locked", "p6": "home", "p7": "shop:mu", "p8": "locked", "p9": "locked", "p10": "home", "p11": "locked", "p12": "locked",
	"l1": "locked", "l2": "locked", "l3": "home", "l4": "green", "l5": "shop:s9", "l6": "locked", "l7": "home", "l8": "locked", "l9": "shop:s10", "l10": "locked", "l11": "home", "l12": "locked",
	"s1": "home", "s2": "shop:s11", "s3": "green", "s4": "locked", "s5": "home",
	"g1": "locked", "g2": "shop:s12", "g3": "home", "g4": "locked", "g5": "green",
}
const PAINT := ["9aa58c", "b89a7a", "8a94a8", "c0a888", "a88a8a", "b8b49a", "7f9a98", "c4b0a0", "94889a"]
const ROOFS := ["5c4640", "4a4a52", "6a5a48", "5a3a38", "44545a"]
const SIGNS := {
	"b": ["\"BISCUIT STREET.\" Seven doors. I've got a pin for every one of them. I need more PINS.", "It's called Biscuit Street because of Mr. Biscuit. He sold SHOES."],
	"c": ["\"CUSTARD STREET.\" There was a vote. It beat \"Second Biscuit Street\" by ONE.", "It's a long street. It's got a bend in it, if you walk it with your eyes shut."],
	"n": ["\"NOODLE STREET.\" It's the straightest one we've got. Nobody's going to TALK about that.", "Noodle Street's got two ends. I've checked. I had to do it TWICE."],
	"p": ["\"PICKLE STREET.\" I can't walk down it without getting hungry. I can't walk down ANYTHING without getting hungry.", "It used to be Cucumber Street. They left it too LONG."],
	"l": ["\"LAST STREET.\" There's nothing after it. They're very SURE about that.", "\"LAST STREET.\" It was the first one built. So somebody KNEW."],
	"s": ["\"SAUCER STREET.\" They put up a SIGN. They're not even HIDING it.", "It's for the cups. That's what the Sheriff said. He said it very FAST."],
	"g": ["It's still Gravy Boulevard. It goes on. Gravy DOES.", "This end of it hasn't got a town in it. It's just got people."],
	"ladle": ["\"LADLE LANE.\" It's like Spoon Lane. But for more PEOPLE.", "Spoon, fork, ladle. There's no knife. I asked. They changed the SUBJECT."],
	"spoon": ["Spoon Lane goes ALL the way down. I'd always turned round at the bowling.", "\"SPOON LANE.\" It stirs."],
	"fork": ["\"FORK LANE.\" There isn't one. It's STRAIGHT. I've written to them.", "\"FORK LANE.\" North, it's Upper Pudding. South, it's more. It's the \"MORE\" that bothers me."],
}


static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)


## The north west corner of a lot.
static func corner(id: String) -> Vector2i:
	return Vector2i(ALONG[int(id.substr(1)) - 1 + (7 if id[0] in ["s", "g"] else 0)], int(ROWS[id[0]][1]) - 16)


## Whether it's there yet.
static func out(id: String) -> bool: return ROWS[id[0]][3] <= STAGE and corner(id).x + 14 < W
static func rows() -> Array: return ROWS.keys().filter(func(k: String) -> bool: return ROWS[k][3] <= STAGE)
static func lanes() -> Array: return LANES.keys().filter(func(k: String) -> bool: return LANES[k][3] <= STAGE)
## The road that's furthest south.
static func last() -> int: return D - 20


## Everything south of Gravy Boulevard and east of Maple Street. places.gd calls it, once the old town's up.
static func build(p: Place) -> void:
	if STAGE < 1: return
	p.ground(118, 36, 8, 8, WALK, 13)
	p.ground(118, 38, 4, 4, ROAD, 7)
	for k: String in rows(): p.ground(ROWS[k][2], ROWS[k][1] - 2, W - ROWS[k][2], 8, WALK, 13)
	for k: String in lanes():
		var from: int = LANES[k][2] + (4 if k == "spoon" else 0)
		p.ground(LANES[k][1] - 2, from, 8, last() + 6 - from, WALK, 13)
	for k: String in rows():
		var q: Array = ROWS[k]
		p.ground(q[2], q[1], W - q[2], 4, ROAD, 7)
		for i in range(q[2] + 2, W, 6): p.put("zebra", i + 1.0, q[1] + 2.0, 90, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	for k: String in lanes(): p.ground(LANES[k][1], LANES[k][2], 4, last() + 4 - LANES[k][2], ROAD, 7)
	_furnish(p)
	for id: String in LOTS:
		if out(id): _lot(p, id, LOTS[id])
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
	var clear := func(x: float) -> bool: return LANES.values().all(func(q: Array) -> bool: return absf(x - q[1] - 2.0) > 5.5)
	for k: String in rows():
		var q: Array = ROWS[k]
		var z: float = q[1]
		for i in 12:
			var x: float = 10.0 + i * 18.5
			if clear.call(x) and x > q[2] + 8 and x < W - 4: p.put("lamppost", x, z - 1.4)
		for i in 7:
			var x: float = 18.0 + i * 33.0
			if clear.call(x) and x > q[2] + 8 and x < W - 4: p.put("pole", x, z + 6.4, 0, {})
		for x in range(maxi(3, q[2] + 12), W - 3, 7):
			var at := x + rng.randf() * 4.0
			var what := rng.randi() % 5
			var far := rng.randf()
			var n := rng.randi()
			if not clear.call(at): continue
			match what:
				0: p.put("tree", at, z + 10.4, 0, {"n": n % 8, "s": 0.85})
				1: p.put("bench", at, z + 7.0, 180)
				_: p.put("bush", at, z + 8.0 + far * 2.0, 0, {"flowers": ["d87a9a", "e8d05a", "e8e4d8"][n % 3]} if n % 2 else {})
		for l: String in lanes():
			var x: int = LANES[l][1]
			if x < q[2] or k == "s" and l == "fork": continue
			p.put("stop", x + 6.6, z - 1.4)
			p.put("zebra", x - 3.0, z + 2.0, 0)
		var sign := 49.0 if q[2] == 0 else 130.4
		p.put("hydrant", 47.0 if k in ["b", "n"] else 112.0 if q[2] == 0 else 158.6, z - 1.4)
		p.put("sign", sign, z - 2.6, 0, {"t": (q[0] as String).to_upper(), "w": 2.8, "h": 0.5, "y": 1.5, "px": 0.26}, u("st_sign_" + k, q[0], SIGNS[k]))
	for q: Array in [["spoon", 59.4, 73.0], ["fork", 129.2, 73.0], ["ladle", 185.2, 73.0]]:
		if q[0] in lanes(): p.put("sign", q[1], q[2], 0, {"t": (LANES[q[0]][0] as String).to_upper(), "w": 2.0, "h": 0.5, "y": 1.5, "px": 0.26}, u("st_sign_" + q[0], LANES[q[0]][0], SIGNS[q[0]]))
	for q: Array in [[20.0, "b", 1.0, "8a7a5a"], [82.0, "b", 3.0, "4a6a7a"], [30.0, "c", 3.0, "7a3b38"], [96.0, "c", 1.0, "5a6a4a"], [12.0, "n", 1.0, "6a5a7a"], [100.0, "n", 3.0, "a8a498"], [66.0, "p", 1.0, "c8a84a"], [38.0, "p", 3.0, "4a6a7a"], [90.0, "l", 1.0, "7a3b38"],
		[150.0, "b", 1.0, "a8a498"], [194.0, "c", 3.0, "c8a84a"], [164.0, "n", 1.0, "7a3b38"], [206.0, "p", 3.0, "5a6a4a"], [140.0, "s", 3.0, "4a6a7a"], [170.0, "g", 1.0, "6a5a7a"]]:
		if q[1] in rows() and q[0] < W - 4: p.put("car", q[0], ROWS[q[1]][1] + q[2], 90 if q[2] < 2.0 else 270, {"c": q[3]})
	# where it stops, there are trees
	for i in W / 3:
		var at := Vector2(rng.randf_range(1.0, W - 1.0), rng.randf_range(D - 12.5, D - 1.5))
		if STAGE < 3 or absf(at.x - 40.0) > 5.0: p.put("pine" if i % 2 else "tree", at.x, at.y, 0, {"n": i % 5, "s": [0.9, 1.05, 1.2][i % 3]})
	for i in 40 if STAGE < 3 else 60:
		var at := Vector2(rng.randf_range(130.0, 137.0), rng.randf_range(2.0, last())) if STAGE < 3 else Vector2(rng.randf_range(128.0, W - 1.5), rng.randf_range(1.5, 19.0))
		if rows().all(func(k: String) -> bool: return absf(at.y - ROWS[k][1] - 2.0) > 6.0): p.put("pine" if rng.randf() < 0.5 else "tree", at.x, at.y, 0, {"n": i % 5, "s": 1.05})


## The names, for his map.
static func notes() -> Array:
	var l: Array = []
	if STAGE < 1: return l
	for k: String in lanes(): l.append([LANES[k][1] + 2, 82 if LANES[k][2] < 60 or k == "spoon" else 54, LANES[k][0]])
	for k: String in rows():
		for x: int in [30, 96, 150, 200]:
			if x > ROWS[k][2] and x < W - 8: l.append([x, ROWS[k][1] + 4, ROWS[k][0]])
	return l

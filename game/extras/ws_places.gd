class_name WsPlaces
extends RefCounted
## Where the gadgets from the junk workshop get him in. SPOILERS. (workshop.gd)

const VOID := Color(0, 0, 0, 0)


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func place(which: String, p: Place) -> void:
	match which:
		"ws_stor": storage(p)
		"ws_roof": roofs(p)
		"ws_dogs": hollow(p)
		"ws_cave": cave(p)
		"ws_meet": meeting(p)
		"ws_sky": balloon(p)


## The way back out, wherever it is.
static func out(p: Place, kind: String, x: float, z: float, turn: float, name_: String, o := {}, more := {}) -> void:
	more.merge({"reach": 1.6})
	p.put(kind, x, z, turn, o, u("ws_out", name_, "", more))


# ================================================================ Stor-Mor Storage
static func storage(p: Place) -> void:
	p.size_up("ws_stor", 28, 24, Color("6a6862"), 7)
	p.tune = "audit"
	p.ground(0, 20, 28, 4, Color("55783c"), 6)
	p.house("stor", 4, 3, 20, 13, {"c": "e0a060", "p": 9, "rc": "5a5a60", "roof": "flat"})
	var wall := Color("c8c4b8")
	for i in 4:
		p.room("stor", "Unit %d" % (i + 1), 4 + i * 5, 3, 5, 5, [Color("8a6a5a"), Color("7a8a9a"), Color("8a8a84"), Color("9a9a94")][i], [4, 5, 13, 13][i], wall, 0)
	p.room("stor", "The corridor", 4, 8, 20, 3, Color("8a8a86"), 13, Color("e8a868"), 0)
	p.room("stor", "The office", 4, 11, 7, 5, Color("a8a090"), 5, Color("b8b09a"), 17)
	p.room("stor", "Unit 5", 11, 11, 6, 5, Color("4a4a6a"), 4, Color("2a3458"), 0)
	p.room("stor", "Unit 6", 17, 11, 7, 5, Color("7a6a5a"), 4, wall, 0)
	p.door(7, 16, 0, {"id": "ws_stordoor", "name": "Stor-Mor Storage", "c": "2a4a6a"})
	p.door(8, 11, 0, {"id": "ws_stordoor2", "name": "The units", "c": "5a5a5a"})
	for i in 4:
		p.door(6 + i * 5, 8, 0, {"id": "ws_unit%d" % (i + 1), "name": "Unit %d" % (i + 1), "lock": "Shut.", "c": "e0803a"})
	p.door(14, 11, 0, {"id": "ws_unit5", "name": "Unit 5", "lock": "Shut.", "c": "e0803a"})
	p.door(20, 11, 0, {"id": "ws_unit6", "name": "Unit 6", "lock": "Shut.", "c": "e0803a"})
	for i in 4: p.put("notice", 8.0 + i * 5, 8.08, 0, {"t": str(i + 1), "w": 0.5, "h": 0.5, "px": 0.34}, {"free": true})
	# ---- outside
	out(p, "ws_gate", 7.5, 21.2, 0, "The gate")
	for x: float in [2.6, 4.6, 10.4, 12.4, 14.4, 16.4, 18.4, 20.4, 22.4, 24.4]: p.put("chainlink", x, 21.2, 0, {"w": 2.0})
	p.put("ws_storsign", 14.0, 19.4, 0, {}, u("wl_storsign", "The sign", "\"WE'LL KEEP IT. YOU FORGET IT.\" Somebody sat down and thought about what people WANT."))
	p.put("dumpster", 25.6, 14.0, 90)
	p.put("cans", 3.0, 17.4)
	for q: Array in [[1.6, 4.0, 1], [2.0, 12.0, 4], [26.2, 5.0, 3], [26.0, 21.8, 2]]: p.put("tree", q[0], q[1], 0, {"n": q[2]})
	# ---- the office
	p.put("bar", 6.6, 12.9, 0, {"w": 2.6, "c": "2a4a6a", "till": 1, "p": 0})
	p.put("filing", 4.6, 11.5, 0, {}, u("wl_storfile", "Filing cabinet", "It's all under \"S\". For \"stuff\"."))
	p.put("waitbench", 9.7, 15.4, 180)
	p.put("clock", 5.6, 11.06, 0, {}, {"free": true})
	p.put("tube", 7.5, 13.5, 0, {"e": 1.0}, {"free": true})
	# ---- one: he's fine
	p.put("armchair", 6.0, 4.8, 0, {"c": "7a5a4a"})
	p.put("rug", 6.4, 5.6, 0, {"w": 2.8, "d": 2.0, "c": "7a4a4a"})
	p.put("lamp", 4.7, 3.7)
	p.put("tv", 8.0, 5.2, 270, {"still": true}, u("wl_onetv", "His television", "It isn't plugged in. There's no plug. He says it's a good one tonight."))
	p.put("bed", 5.0, 6.7, 90, {"c": "5a6a7a"})
	# ---- two: there's a rota
	p.put("ws_ties", 11.6, 3.7, 0, {}, u("wl_ties", "The same outfit, six times", "Three for the week. Three for the wash. It's a uniform. They're a team."))
	p.put("board", 10.0, 3.1, 0, {"t": "MON: A   TUE: B\nWED: C   THU: A", "w": 1.4, "h": 0.8, "px": 0.12, "c": "f0ece0", "tc": "3a3a5a", "y": 2.0}, u("ws_rota", "A schedule", "", {"free": true, "reach": 1.8}))
	p.put("table", 11.6, 6.0, 0, {"w": 1.0, "d": 0.8})
	p.put("bunk", 9.7, 5.8, 0)
	# ---- three: they're his
	p.put("ws_cones", 16.6, 4.4, 0, {}, u("ws_cones", "A lot of traffic cones", "", {"reach": 2.4}))
	p.put("sign", 18.2, 6.9, 0, {"t": "PLEASE DO NOT\nMOVE THIS SIGN", "w": 1.0, "h": 0.6, "y": 0.6, "px": 0.12}, u("wl_threesign", "A road sign", "\"PLEASE DO NOT MOVE THIS SIGN.\" Somebody took that as a challenge."))
	# ---- four: nothing at all
	p.put("chair", 21.5, 5.4, 0, {}, u("wl_chair", "A chair", "It's facing the wall. It's a good wall."))
	p.put("podium", 23.2, 6.6, 270, {}, u("ws_visitors", "Visitors' book", "", {"reach": 1.7}))
	# ---- five: Dad's
	p.put("ws_fort", 13.4, 13.0, 0, {}, u("wl_fort", "A fort", "It's two chairs and a sheet. The stars are in the right places. He's done Orion. He's done the little one nobody does.", {"reach": 2.0}))
	p.put("ws_tin", 15.7, 13.6, 0, {}, u("ws_tin", "A tin with a bow on", "", {"reach": 1.7}))
	p.put("ws_arrow", 14.6, 14.9, 210, {"t": "HERE, CHAMP"}, {"free": true})
	# ---- six: it isn't for sale
	p.put("showbed", 19.4, 13.4, 0, {}, u("ws_firstbed", "One mattress", "", {"reach": 2.0}))
	p.put("lamp", 17.8, 11.9)
	p.put("picture", 21.8, 11.08, 0, {"w": 0.8, "c": "d8b0b8"}, u("wl_sixpic", "A photo", "A man in a cardboard crown. A woman, laughing at it. On the back, it says \"FIRST DAY OF THE SALE\"."))
	p.put("boxes", 23.0, 14.8, 0, {"t": "CROWNS\n(SPARE)"})
	for q: Array in [[6.5, 5.5, "ffd8a0"], [11.5, 5.5, "e8f0ff"], [16.5, 5.5, "e8f0ff"], [21.5, 5.5, "ffffff"], [8, 9.5, "fff0d0"], [14, 9.5, "fff0d0"], [20, 9.5, "fff0d0"], [20.5, 13.5, "ffd0c0"]]:
		p.put("bulb", q[0], q[1], 0, {"lc": q[2], "e": 0.9, "r": 5.0}, {"free": true})
	p.spots = {"in": Vector3(7.5, 0, 19.0), "corridor": Vector3(12.0, 0, 9.6), "five": Vector3(14.6, 0, 14.6)}


# ================================================================ over Gravy Boulevard
static func roofs(p: Place) -> void:
	p.size_up("ws_roof", 52, 18, VOID, 0)
	p.tune = "town"
	p.put("ws_street", 26.0, 9.0, 0, {"w": 78.0}, {"free": true})
	# his flat, the gas station, the bowling
	for q: Array in [[2, 4, 13, 9, "a04038", "b8c4c4"], [20, 4, 11, 9, "3a6a4a", "c8c0a8"], [36, 4, 14, 9, "4a4a52", "7a5a80"]]:
		p.ground(q[0], q[1], q[2], q[3], Color(q[4]), 13)
		p.put("ws_facade", q[0] + q[2] / 2.0, q[1] + q[3] / 2.0, 0, {"w": q[2], "d": q[3], "c": q[5], "p": 2 if q[0] > 30 else 9}, {"free": true})
	for q: Array in [[15, 5], [31, 5]]: # what's between them, and a plank over it
		p.block(Vector3(q[0] + 2.5, 0, 6.0), Vector3(5, 1, 4.9))
		p.block(Vector3(q[0] + 2.5, 0, 11.5), Vector3(5, 1, 4.1))
		p.put("ws_plank", q[0] + 2.5, 8.95, 0, {"w": 6.0}, {"free": true})
	p.block(Vector3(26, 0, 1.9), Vector3(52, 1, 4.0))
	p.block(Vector3(26, 0, 15.6), Vector3(52, 1, 5.0))
	p.block(Vector3(1.0, 0, 9), Vector3(2.2, 1, 18))
	p.block(Vector3(51.0, 0, 9), Vector3(2.2, 1, 18))
	# ---- the middle one
	out(p, "ws_rope", 25.4, 12.6, 0, "Back down the rope", {}, {"free": true})
	p.put("ws_frisbees", 22.0, 5.6, 0, {}, u("wl_frisbees", "Everything anybody ever threw", "Nineteen frisbees. Five balls. One shoe. This is where fun goes when it's over."))
	p.put("lawnchair", 29.0, 6.0, 210, {}, u("wl_roofchair", "A lawn chair", "Somebody comes up here to watch the pumps. There's a notebook. \"1.08. 1.08. 1.09!!!\" That's MY notebook. I left it at the diner."))
	p.put("coatrack", 21.0, 11.4, 0, {}, u("wl_coat", "A coat rack", "There's one coat on it. The label says \"GREG\". So he came up."))
	p.put("ws_arrow", 28.6, 9.6, 0, {"t": "HOLD A GROWN UP'S HAND"}, u("ws_chalk", "Chalk, on the roof", "", {"free": true, "reach": 1.4}))
	# ---- the bowling alley: a man, and a tin with nothing in it
	p.put("ws_tin", 47.6, 5.6, 0, {}, u("ws_iou", "A tin with a bow on", "", {"reach": 1.7}))
	p.put("ladder", 44.6, 5.0, 0, {}, u("wl_ladder", "The ladder", "He brought it UP with him. It's not leaning on anything. It's just here for support."))
	p.put("weathercock", 38.0, 5.2, 0, {}, u("wl_cock", "Weathervane", "It's a bowling pin with an arrow through it. It's pointing at MY house."))
	for q: Vector2 in [Vector2(40.0, 11.6), Vector2(48.4, 11.2)]: p.put("beigebox", q.x, q.y, 0)
	p.put("pigeon", 41.6, 6.6, 120, {}, {"free": true})
	p.put("pigeon", 42.4, 7.4, 200, {}, {"free": true})
	# ---- the diner: his place
	p.put("ws_aerial", 4.2, 5.4, 60, {}, u("ws_aerial", "A television", "", {"reach": 1.7}))
	p.put("armchair", 6.6, 6.8, 240, {"c": "2a2a30"}, u("wl_mimechair", "An armchair", "It's a real one. I sat on it to check."))
	p.put("bed", 10.6, 5.6, 0, {"c": "e8e8ea"}, u("wl_mimebed", "His bed", "Black and white sheets. He has to mime being asleep first. It's a warm up."))
	p.put("rug", 6.4, 7.8, 0, {"w": 3.0, "d": 2.4, "c": "3a3a40"})
	p.put("stove", 13.4, 4.9, 0)
	p.put("table", 11.6, 10.6, 0, {"w": 1.0, "d": 0.8})
	p.put("lamp", 3.2, 10.0)
	p.put("stringlights", 8.5, 12.4, 0, {"w": 10.0}, {"free": true})
	p.put("sign", 13.2, 11.8, 0, {"t": "PLEASE USE\nTHE DOOR", "w": 0.9, "h": 0.5, "y": 0.6, "px": 0.12}, u("wl_mimedoor", "A sign", "\"PLEASE USE THE DOOR.\" There isn't a door. ...I've opened it anyway. I wiped my feet."))
	p.spots = {"in": Vector3(25.4, 0, 11.4), "east": Vector3(38.0, 0, 9.0), "west": Vector3(12.6, 0, 9.0), "tin": Vector3(46.6, 0, 7.0)}


# ================================================================ the Hollow
static func hollow(p: Place) -> void:
	p.size_up("ws_dogs", 30, 26, Color("466a34"), 6)
	p.tune = "hill"
	for j in 26:
		for i in 30:
			if Vector2(i - 14.5, (j - 11.5) * 1.15).length() < 7.6: p.ground(i, j, 1, 1, Color("8a7048"), 12)
	p.ground(13, 17, 4, 7, Color("8a7048"), 12)
	for i in 34: # hedge, all the way round
		var a := TAU * i / 34.0
		var at := Vector2(15 + cos(a) * 10.6, 12 + sin(a) * 9.4)
		if absf(at.x - 15) < 2.0 and at.y > 12: continue
		p.put("bush", at.x, at.y, i * 40.0, {"flowers": "e8e4d8"} if i % 5 == 0 else {}, {"s": 1.35})
	for q: Array in [[3, 4, 2], [27, 5, 1], [2.6, 15, 5], [27.4, 17, 4], [9, 2.2, 3], [21, 2.0, 0], [6, 23, 1], [24, 23.4, 2]]: p.put("tree", q[0], q[1], 0, {"n": q[2], "s": 1.15})
	out(p, "ws_hole", 15.0, 23.4, 180, "Out through the hedge")
	p.put("ws_minutes", 15.0, 9.2, 0, {}, u("ws_minutes", "The minutes", "", {"reach": 1.5}))
	for q: Array in [["buddy", 15.0, 6.6, 0], ["princess", 11.8, 8.0, 40], ["gravy", 10.6, 11.6, 80], ["business", 18.4, 8.2, 320], ["clerk", 19.6, 11.8, 285]]:
		p.put("ws_dog_" + q[0], q[1], q[2], q[3], {}, u("ws_dog_" + q[0], {"buddy": "Buddy", "princess": "Princess", "gravy": "Gravy", "business": "Mr. Business", "clerk": "The Clerk"}[q[0]], "", {"reach": 1.5}))
	for i in 3: p.put("ws_dogdish", 21.6 + i * 0.7, 9.4 + i * 0.5, 0, {"n": i}, u("wl_dish", "Refreshments", "Three bowls. \"WATER.\" \"WATER.\" \"TOILET.\" That's the good stuff.", {"free": true}) if i == 1 else {"free": true})
	p.put("doghouse", 22.6, 13.8, 300, {}, u("wl_doghouse", "The archive", "Eleven generations of sticks. They're in order."))
	p.put("ws_trophies", 8.6, 14.6, 40, {}, u("ws_lost", "Things that have been buried", "", {"reach": 1.7}))
	p.put("pole", 12.0, 4.4, 0, {"t": "MISSING:\nTHE BALL"}, u("wl_dogpole", "The bulletin board", "It isn't for reading. He's... signing it."))
	p.put("hydrant", 18.6, 4.8, 0, {}, u("wl_hydrant", "A hydrant", "It's got a plaque. It's a memorial. I took my hat off. ...I put it back on."))
	p.spots = {"in": Vector3(15.0, 0, 21.4), "ring": Vector3(15.0, 0, 12.6)}


# ================================================================ behind Pudding Falls
static func cave(p: Place) -> void:
	p.size_up("ws_cave", 34, 24, Color("0a090c"), 0)
	p.sky = false
	p.tint = Color("50607a")
	p.glow = 0.34
	p.tune = "under"
	var rock := Color("5a5450")
	p.house("cave", 2, 2, 30, 20, {"roof": "none", "c": "141214", "p": 0})
	for q: Array in [["Behind the falls", 12, 16, 8, 5], ["A fork", 13, 10, 6, 6], ["The low bit", 5, 11, 8, 3], ["Somebody's front room", 3, 4, 7, 7], ["The long bit", 19, 12, 7, 3], ["A dead end", 26, 10, 5, 7], ["The way up", 15, 6, 2, 4], ["The Clubhouse", 11, 2, 10, 4]]:
		p.room("cave", q[0], q[1], q[2], q[3], q[4], rock, 12, Color("6a625e"), 13)
	p.gap(15, 16, 0, 2)
	p.gap(13, 12, 1, 1)
	p.gap(6, 11, 0, 2)
	p.gap(19, 13, 1, 1)
	p.gap(26, 13, 1, 1)
	p.gap(15, 10, 0, 2)
	p.door(16, 6, 0, {"id": "ws_clubdoor", "name": "A door, four feet tall", "c": "a85a7a"})
	out(p, "ws_fallshole", 16.0, 20.3, 180, "Out, under the falls")
	p.put("bulb", 16.0, 18.6, 0, {"lc": "8ac0ff", "e": 0.8, "r": 6.0}, {"free": true})
	for q: Array in [[13.0, 17.2], [19.2, 17.0], [13.8, 11.0], [18.4, 15.2], [5.6, 13.4], [12.4, 11.6], [20.2, 14.4], [30.2, 10.8], [30.0, 16.0], [3.8, 10.2]]:
		p.put("ws_cavewall", q[0], q[1], q[0] * 40.0, {}, {"free": true})
	# paint you'd only see with a sock over your eyes
	p.put("ws_arrow", 16.0, 14.4, 90, {"glow": 1.6, "t": "ONWARD!"}, {"free": true})
	p.put("ws_arrow", 14.2, 12.6, 180, {"glow": 1.6, "t": "SPIDERS (NICE)"}, u("ws_paint1", "Glowing paint", "", {"free": true, "reach": 1.1}))
	p.put("ws_arrow", 17.8, 13.6, 0, {"glow": 1.6, "t": "NOTHING. HONEST"}, u("ws_paint2", "Glowing paint", "", {"free": true, "reach": 1.1}))
	p.put("ws_arrow", 16.0, 10.8, 90, {"glow": 1.6, "t": "CLUBHOUSE"}, {"free": true})
	for q: Array in [[8.4, 12.6, "8affc8"], [22.4, 13.6, "8affc8"], [16.0, 12.8, "8affc8"], [16.0, 8.0, "8affc8"]]: p.put("bulb", q[0], q[1], 0, {"lc": q[2], "e": 0.35, "r": 4.0}, {"free": true})
	# the spiders, who are nice
	p.put("ws_spiderhome", 6.4, 5.0, 0, {}, u("wl_spiders", "Four spiders, sitting down", "They've got chairs. They've got a table. They stopped talking when I came in."))
	p.put("ws_kidnote", 8.6, 4.14, 0, {"t": "CASE 1\nWHO TAKES THE SOCKS?\nTHE DRYER. I SAT IN\nTHERE AND WAITED.", "px": 0.1}, u("ws_case1", "A note, pinned up", "", {"free": true, "reach": 1.9}))
	p.put("bulb", 6.4, 7.4, 0, {"lc": "ffc0a0", "e": 0.7, "r": 5.0}, {"free": true})
	p.put("crate", 4.0, 8.4, 20)
	# nothing. Honest
	p.put("ws_kidnote", 28.4, 10.14, 0, {"t": "CASE 2\nWHY ARE THE FALLS\nSO SHORT? THE MAN\nWENT HOME FOR LUNCH.", "px": 0.1, "a": -4.0}, u("ws_case2", "A note, pinned up", "", {"free": true, "reach": 1.9}))
	p.put("golfballs", 29.4, 14.6, 0, {}, u("wl_caveballs", "Golf balls", "So THIS is where hole four goes."))
	p.put("bulb", 28.4, 13.4, 0, {"lc": "a0d0ff", "e": 0.6, "r": 5.0}, {"free": true})
	p.put("boxes", 27.0, 15.6, 0)
	# the clubhouse
	p.put("ws_den", 14.0, 3.0, 0, {}, u("ws_den", "A desk, made of crate", "", {"reach": 1.8}))
	p.put("cork", 17.4, 2.1, 0, {}, u("ws_bboard", "A board, with string on it", "", {"free": true, "reach": 1.9}))
	p.put("ws_kidnote", 12.0, 2.14, 0, {"t": "CASE 3\nWHO IS UNDER MY BED?\nME. IT'S NICE\nDOWN THERE.", "px": 0.1}, u("ws_case3", "A note, pinned up", "", {"free": true, "reach": 1.9}))
	p.put("ws_tin", 19.8, 3.4, 0, {}, u("ws_tin", "A tin with a bow on", "", {"reach": 1.6}))
	p.put("rug", 15.6, 4.4, 0, {"w": 2.6, "d": 1.6, "c": "a85a7a"})
	p.put("crate", 11.7, 5.2, 10, {}, u("wl_popsicle", "A cool box", "\"PROPERTY OF B. ONE POPSICLE. I COUNTED IT.\" It's empty. It says \"I ATE IT. CASE CLOSED\"."))
	p.put("bulb", 16.0, 4.0, 0, {"lc": "ffc890", "e": 0.9, "r": 6.0}, {"free": true})
	p.spots = {"in": Vector3(16.0, 0, 18.4), "den": Vector3(16.4, 0, 5.0), "fork": Vector3(16.0, 0, 13.0)}


# ================================================================ the meeting
static func meeting(p: Place) -> void:
	p.size_up("ws_meet", 26, 18, Color("0c0b0d"), 0)
	p.sky = false
	p.tint = Color("8a8478")
	p.glow = 0.5
	p.tune = "audit"
	p.house("meet", 2, 2, 22, 13, {"roof": "none", "c": "1a1816", "p": 0})
	p.room("meet", "The corridor", 2, 11, 9, 4, Color("a89a80"), 4, Color("c0b498"), 0)
	p.room("meet", "Meeting Room B", 2, 2, 15, 9, Color("8a7a60"), 4, Color("b8a888"), 17)
	p.room("meet", "What was decided", 17, 2, 7, 9, Color("8a7a60"), 4, Color("b0a080"), 0)
	p.door(8, 11, 0, {"id": "ws_meetin", "name": "Meeting Room B", "c": "a89a7c"})
	p.door(17, 8, 1, {"id": "ws_meetarch", "name": "What was decided", "c": "a89a7c", "lock": "Every time I reach for the handle, somebody says \"before we move on\"."})
	out(p, "ws_meetdoor", 3.2, 11.3, 0, "Out")
	p.put("notice", 6.0, 11.06, 0, {"t": "TODAY: 9 TO 5.\nTOMORROW: TODAY.", "w": 1.3, "h": 0.6, "px": 0.12}, u("wl_meetnote", "A notice", "\"TODAY: 9 TO 5. TOMORROW: TODAY.\" There's a coat hook under it. The coats have got LAPELS out to here."))
	p.put("coatrack", 9.9, 14.2)
	p.put("deadplant", 2.7, 14.3)
	p.put("ws_table", 9.4, 6.4, 0)
	for x: float in [6.8, 9.4, 12.0]:
		p.put("chair", x, 4.9, 0, {}, {"free": true})
		p.put("chair", x, 7.9, 180, {}, {"free": true})
	p.put("chair", 5.6, 6.4, 90, {}, {"free": true})
	p.put("ws_weight", 8.3, 6.3, 20, {}, u("ws_weight", "The paperweight", "", {"free": true, "y": 0.79, "reach": 1.9}))
	p.put("podium", 14.8, 3.2, 320, {}, u("wl_flip", "A flip chart, sort of", "\"SYNERGY\". It's been crossed out. Under it, it says \"FRANK\"."))
	p.put("counter", 3.0, 2.5, 0, {"on": "coffee"}, u("wl_urn", "Coffee", "It isn't hot. It isn't cold. It's got a skin. It's got a skin on the skin."))
	p.put("clock", 9.4, 2.06, 0, {"still": true}, u("wl_meetclock", "The clock", "It stopped at five to five. In 1978. They're all still looking at it."))
	p.put("window", 12.6, 2.05, 0, {}, {"free": true})
	p.put("plant", 16.2, 9.9)
	p.put("ws_motions", 20.5, 2.08, 0, {}, u("ws_motions", "Three motions, framed", "", {"free": true, "reach": 2.0}))
	p.put("filing", 22.8, 3.2, 270, {}, u("ws_carried", "Everything they ever carried", "", {"reach": 1.7}))
	p.put("filing", 22.8, 4.2, 270)
	p.put("filing", 22.8, 5.2, 270)
	p.put("ws_tin", 19.0, 5.4, 0, {}, u("ws_tin", "A tin with a bow on", "", {"reach": 1.6}))
	for q: Array in [[6, 6.4], [12.6, 6.4], [6.4, 13], [20.4, 6]]: p.put("tube", q[0], q[1], 0, {"lc": "fff0d0", "e": 0.9}, {"free": true})
	p.spots = {"in": Vector3(4.6, 0, 13.0), "room": Vector3(8.4, 0, 9.8), "archive": Vector3(19.6, 0, 8.0)}


# ================================================================ it was a balloon
static func balloon(p: Place) -> void:
	p.size_up("ws_sky", 24, 18, VOID, 0)
	p.tune = "moon"
	p.put("ws_below", 12, 9, 0, {}, {"free": true})
	p.ground(6, 5, 12, 8, Color("a87a48"), 15)
	p.block(Vector3(12, 0, 2.4), Vector3(24, 1, 5.0))
	p.block(Vector3(12, 0, 15.6), Vector3(24, 1, 5.0))
	p.block(Vector3(2.9, 0, 9), Vector3(6, 1, 18))
	p.block(Vector3(21.1, 0, 9), Vector3(6, 1, 18))
	for i in 6:
		p.put("ws_basket", 7.0 + i * 2, 5.0, 0)
		p.put("ws_basket", 7.0 + i * 2, 13.0, 0)
	for i in 4:
		p.put("ws_basket", 6.0, 6.0 + i * 2, 90)
		p.put("ws_basket", 18.0, 6.0 + i * 2, 90)
	for q: Array in [[6.1, 5.1, 3.0, 2.4], [17.9, 5.1, -3.0, 2.4], [6.1, 12.9, 3.0, -2.4], [17.9, 12.9, -3.0, -2.4]]: p.put("ws_hang", q[0], q[1], 0, {"x": q[2], "z": q[3]}, {"free": true})
	out(p, "ws_winch", 16.6, 11.8, 0, "Back down the wire")
	p.put("ws_burner", 12.0, 8.6, 0, {}, u("wl_burner", "The burner", "It's the only thing holding us up. It's got a note on. \"JIGGLE IT.\""))
	p.put("bunk", 7.1, 7.2, 0)
	p.put("wxset", 10.0, 5.8, 0, {}, u("wl_wxset", "The weather desk", "\"TONIGHT: DARK.\" They've been right every night since 1974."))
	p.put("scope", 14.6, 11.8, 160, {}, u("ws_scope", "Their telescope", "", {"reach": 1.7}))
	p.put("desk", 14.4, 6.0, 0, {}, u("ws_logs", "The logbooks", "", {"reach": 1.7}))
	p.put("ws_sandbags", 8.0, 11.8, 0, {}, u("ws_ballast", "The ballast", "", {"reach": 1.7}))
	p.put("crate", 16.9, 7.4, 0, {}, u("wl_mail", "Their mail", "It comes up once a year. It's all from the Bureau. \"PLEASE KEEP IT UP.\" They've read it as praise."))
	p.spots = {"in": Vector3(15.2, 0, 10.4), "desk": Vector3(14.0, 0, 7.4)}

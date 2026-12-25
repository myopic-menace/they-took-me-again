class_name NwPlaces
extends RefCounted
## Where the night shifts are. (nights.gd)

const WOODF := Color("8a6a48")
const VOID := Color(0, 0, 0, 0)


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func light(p: Place, x: float, z: float, c := "ffe8c0", e := 0.9, r := 6.0) -> Node3D:
	return p.put("bulb", x, z, 0, {"lc": c, "e": e, "r": r}, {"free": true})


static func place(which: String, p: Place) -> void:
	match which:
		"nw_gulp": gulp(p)
		"nw_lib": library(p)
		"nw_store": store(p)
		"nw_farm": farm(p)
		"nw_inn": inn(p)
		"nw_phone": phone(p)


static func clock(p: Place, x: float, z: float, more := {}) -> void:
	p.put("nw_clock", x, z, 0, {}, u("nw_clock", "The time clock", "", {"free": true, "reach": 1.9}.merged(more)))


# ================================================================ the Gulp 'n' Go, after hours
static func gulp(p: Place) -> void:
	p.size_up("nw_gulp", 28, 24, Color("6a6862"), 7)
	p.tune = "night"
	p.ground(0, 20, 28, 4, Color("55783c"), 6)
	p.house("shop", 4, 3, 16, 12, {"c": "d8d0b8", "rc": "c84a3a", "roof": "flat"})
	p.room("shop", "The Gulp 'n' Go", 4, 6, 16, 9, Color("c8c4b4"), 5, Color("b8c8b8"), 0)
	p.room("shop", "The back", 4, 3, 16, 3, Color("8a8a84"), 13, Color("9a9a90"), 0)
	p.door(11, 15, 0, {"c": "4a7a5a"})
	p.door(17, 6, 0, {"c": "7a7a74"})
	p.window(5, 15, 0, 4)
	p.window(14, 15, 0, 4)
	p.put("bar", 7.0, 9.2, 0, {"w": 3.4, "c": "c84a3a", "till": 1, "p": 0}, u("nw_till", "The register", "", {"reach": 2.0}))
	clock(p, 5.4, 6.08)
	p.put("notice", 7.4, 6.08, 0, {"t": "THE CUSTOMER IS\nALWAYS THERE", "w": 1.3, "h": 0.6, "px": 0.12}, u("nw_note", "A note from Dot", "\"BACK AT SIX, HON. DON'T TOUCH THE SLUSH. IT KNOWS. DOT.\"", {"free": true, "reach": 2.0}))
	# what there is
	p.put("nw_roller", 10.6, 6.6, 0, {}, u("nw_g_dog", "Hot dogs", "", {"reach": 1.6}))
	p.put("vending", 12.4, 6.5, 0, {"t": "SLUSH", "c": "3a7ab8"}, u("nw_g_slush", "The slush machine", "", {"reach": 1.6}))
	p.put("fridge", 14.4, 6.5, 0, {}, u("nw_g_milk", "Milk", "", {"reach": 1.6}))
	p.put("shelf", 19.6, 8.6, 270, {"of": "boxes", "n": 2}, u("nw_g_battery", "Batteries", "", {"reach": 1.6}))
	p.put("shelf", 19.6, 11.0, 270, {"of": "books", "n": 5}, u("nw_g_map", "Maps", "", {"reach": 1.6}))
	p.put("shelf", 16.6, 14.6, 180, {"of": "boxes", "n": 7}, u("nw_g_candle", "Candles", "", {"reach": 1.6}))
	p.put("bigshelf", 14.4, 10.6, 0, {"w": 3.0, "n": 1}, u("nw_shelf", "Everything else", "Gum. String. A single oar. Two hundred bags of ice melt. Somebody KNOWS something."))
	p.put("nw_goods", 19.6, 8.6, 270, {"t": "BATTERIES"}, {"free": true})
	p.put("nw_goods", 19.6, 11.0, 270, {"t": "MAPS"}, {"free": true})
	p.put("nw_goods", 16.6, 14.6, 180, {"t": "CANDLES"}, {"free": true})
	p.put("newsbox", 9.2, 14.4)
	p.put("nw_fuse", 6.6, 3.08, 0, {}, u("nw_fuse", "The fuse box", "", {"free": true, "reach": 1.7}))
	p.put("boxes", 9.6, 3.6)
	p.put("mopbucket", 12.4, 3.8)
	p.put("boxes", 14.4, 3.7, 0, {"t": "ICE MELT"})
	for i in 2:
		p.put("pump", 9.0 + i * 5.0, 18.6, 0)
	p.put("lamppost", 2.4, 18.8)
	p.put("lamppost", 22.6, 18.8)
	p.put("car", 23.4, 11.0, 0, {"c": "5a7a4a", "t": "PUMP 2"}, u("nw_car", "A car, parked very carefully", "It's got a sticker. \"I BRAKE FOR CUSTOMERS.\" It's been here ALL NIGHT."))
	for q: Array in [[7.0, 11.0], [12.0, 10.4], [17.0, 10.6]]: light(p, q[0], q[1], "f0fff0", 1.0, 7.0)
	light(p, 11.6, 4.4, "ffe0b0", 0.6, 5.0)
	p.spots = {"in": Vector3(6.0, 0, 7.8), "door": Vector3(11.5, 0, 14.0), "outside": Vector3(11.5, 0, 17.0)}


# ================================================================ the library, shut
const SHELVES := [["ships", "SHIPS"], ["cook", "COOKING"], ["space", "SPACE"], ["trains", "TRAINS"], ["sleep", "SLEEP"], ["poems", "POETRY"], ["birds", "BIRDS"], ["crime", "CRIME"], ["taxes", "TAXES"], ["knots", "KNOTS"], ["hats", "HATS"], ["ohio", "OHIO"]]


static func library(p: Place) -> void:
	p.size_up("nw_lib", 34, 28, Color("0c0b10"), 0)
	p.sky = false
	p.tint = Color("8892c0")
	p.glow = 0.5
	p.tune = "night"
	p.house("stacks", 2, 2, 30, 23, {"roof": "none", "c": "1a1620", "p": 0})
	p.room("stacks", "The front desk", 2, 17, 9, 8, Color("7f6a50"), 1, Color("a89a7c"), 17)
	p.room("stacks", "The stacks", 11, 2, 21, 23, Color("5a4a5a"), 4, Color("8a7a68"), 17)
	p.room("stacks", "Returns", 2, 9, 9, 8, Color("7a6a58"), 1, Color("9a8a70"), 0)
	p.door(11, 21, 1, {"c": "5a3a2a"})
	p.door(6, 17, 0, {"c": "5a3a2a"})
	p.put("bar", 5.6, 20.4, 0, {"w": 3.0, "c": "6a4a34", "p": 17, "wood": 1, "till": 1})
	clock(p, 3.6, 17.08)
	p.put("notice", 8.8, 17.08, 0, {"t": "SHH.\nEVEN NOW.", "w": 0.9, "h": 0.6, "px": 0.15}, u("nw_note", "A note from Ms. Quill", "\"MR. PLUNKETT. RESHELVE THE RETURNS. DON'T HUM. THE FLOOR POLISHER IS AUTOMATIC. IT DOESN'T LIKE FEET. Q.\"", {"free": true, "reach": 2.0}))
	p.put("nw_slot", 5.0, 9.08, 0, {}, u("nw_slot", "The returns box", "", {"free": true, "reach": 2.0}))
	p.put("nw_cartload", 8.6, 11.0, 20, {}, u("nw_cart", "A cart of returns", "\"WHO MOVED MY SHEEP\", nine copies. Somebody KNOWS who."))
	p.put("table", 4.4, 13.8, 0, {"w": 1.6, "d": 0.9})
	p.put("armchair", 9.8, 23.4, 200, {"c": "7a4a3a"})
	p.put("plant", 2.8, 24.2)
	for i in SHELVES.size():
		var x := 14.6 + (i % 4) * 4.9
		var z := 5.4 + (i / 4) * 6.6
		p.put("bigshelf", x, z, 0, {"w": 3.2, "of": "books", "n": i, "c": "5a4030"}, u("nw_s_" + SHELVES[i][0], (SHELVES[i][1] as String).capitalize(), "", {"reach": 1.7}))
		p.put("nw_aisle", x, z, 0, {"t": SHELVES[i][1]}, {"free": true})
	p.put("drinker", 31.4, 23.4, 270)
	p.put("bench", 22.0, 24.2, 180)
	for q: Array in [[5.6, 21.6, "ffd8a0", 0.9], [5.6, 12.6, "ffd8a0", 0.6], [17.0, 8.6, "a8b8ff", 0.75], [26.6, 8.6, "a8b8ff", 0.75], [17.0, 15.2, "a8b8ff", 0.75], [26.6, 15.2, "a8b8ff", 0.75], [21.8, 22.2, "ffd8a0", 0.5]]: light(p, q[0], q[1], q[2], q[3], 7.0)
	p.spots = {"in": Vector3(4.6, 0, 18.8), "stacks": Vector3(12.6, 0, 21.4)}


# ================================================================ Bodkin's, forty years shut
const WATCH := [Vector3(8.0, 0, 4.0), Vector3(29.6, 0, 4.2), Vector3(37.0, 0, 13.2), Vector3(24.6, 0, 24.4), Vector3(11.4, 0, 22.6)]
const DUMMIES := [Vector3(13.6, 0, 9.0), Vector3(22.4, 0, 7.6), Vector3(31.4, 0, 12.0), Vector3(20.0, 0, 16.4), Vector3(30.0, 0, 21.8), Vector3(13.8, 0, 19.0)]


static func store(p: Place) -> void:
	p.size_up("nw_store", 42, 30, Color("0c0b10"), 0)
	p.sky = false
	p.tint = Color("8c8ec0")
	p.glow = 0.48
	p.tune = "night"
	p.house("bod", 2, 2, 38, 26, {"roof": "none", "c": "1a1620", "p": 0})
	p.room("bod", "Gentlemen's", 2, 2, 17, 11, Color("5a4a3a"), 4, Color("8a7a60"), 8)
	p.room("bod", "Ladies'", 19, 2, 21, 7, Color("7a5a6a"), 4, Color("a88a98"), 8)
	p.room("bod", "Home & Bath", 19, 9, 21, 9, Color("8a8a80"), 5, Color("98a0a0"), 0)
	p.room("bod", "Perfume (it's still in the air)", 9, 13, 10, 15, Color("9a8a7a"), 5, Color("b0a090"), 0)
	p.room("bod", "Sporting Goods", 19, 18, 13, 10, Color("4a5a4a"), 4, Color("7a8a78"), 0)
	p.room("bod", "The watchman's office", 2, 13, 7, 15, Color("6a6a64"), 13, Color("8a8a80"), 0)
	p.room("bod", "Windows", 32, 18, 8, 10, Color("6a4a5a"), 1, Color("9a7a88"), 0)
	p.gap(19, 5, 1, 2)
	p.gap(27, 9, 0, 3)
	p.gap(12, 13, 0, 3)
	p.gap(19, 14, 1, 2)
	p.gap(24, 18, 0, 3)
	p.gap(19, 22, 1, 2)
	p.door(9, 17, 1, {"c": "5a5a54"})
	p.door(32, 22, 1, {"id": "nw_windows", "name": "A door marked WINDOWS", "c": "a85a7a", "lock": "Shut."})
	clock(p, 4.0, 13.08)
	p.put("notice", 6.6, 13.08, 0, {"t": "FIVE BOXES.\nFIVE KEYS.\nDON'T LOOK BACK.", "w": 1.1, "h": 0.7, "px": 0.12}, u("nw_note", "A note from Gary", "\"NEW MAN. TURN THE KEY IN ALL FIVE WATCH BOXES. AND KEEP YOUR EYES ON THE DUMMIES. THEY'RE FINE WHEN YOU'RE LOOKING. GARY.\"", {"free": true, "reach": 2.0}))
	p.put("desk", 4.4, 18.6, 0, {}, u("nw_desk", "The watchman's desk", "One thermos. One paperback. One drawing of a dummy, with \"NO\" under it."))
	p.put("chair", 4.4, 17.6)
	p.put("monitors", 7.4, 24.6, 0, {}, u("nw_screens", "The screens", "There's six screens. There was a dummy on the third one. There ISN'T now."))
	for i in WATCH.size(): p.put("nw_box", WATCH[i].x, WATCH[i].z, 0, {"n": i + 1}, u("nw_k%d" % (i + 1), "Watch box %d" % (i + 1), "", {"reach": 1.6}))
	# ---- the floor
	for q: Array in [[5.4, 7.0], [9.6, 8.6], [15.4, 5.2]]: p.put("coatrack", q[0], q[1], 0)
	p.put("bar", 5.8, 10.8, 0, {"w": 2.4, "c": "6a4a34", "till": 1, "p": 17, "wood": 1}, u("nw_tills", "A register", "The last sale was a hat. Good. GOOD."))
	for q: Array in [[23.0, 4.4], [27.0, 6.0], [34.4, 4.6]]: p.put("coatrack", q[0], q[1], 0)
	p.put("couch", 37.2, 6.6, 270, {"c": "a86a8a"})
	for q: Array in [[23.4, 12.0, "6a8aa8"], [34.0, 15.6, "a88a5a"]]: p.put("showbed", q[0], q[1], 0, {"c": q[2]}, u("nw_bed%d" % int(q[0]), "A bed", "\"PLEASE DO NOT SLEEP HERE.\" Somebody's slept here. They've made it again, really well."))
	p.put("tub", 27.4, 15.8, 0)
	p.put("toilet", 36.4, 10.0, 0, {}, u("nw_loo", "A display toilet", "\"NOT CONNECTED.\" It's got a lot of signatures. It's got a lot of apologies."))
	for q: Array in [[13.6, 15.4], [16.4, 20.4], [12.6, 25.2]]: p.put("bar", q[0], q[1], 0, {"w": 2.0, "c": "d8c8d0", "p": 0}, u("nw_perf%d" % int(q[1]), "Perfume", ["\"MIDNIGHT IN DAYTON.\" It's mostly bus.", "\"EAU DE BODKIN.\" It's lavender, and carpet.", "\"REGRET, FOR MEN.\" ...I'll take two."][int(q[0]) % 3]))
	for q: Array in [[22.4, 20.8], [28.6, 25.6]]: p.put("shelf", q[0], q[1], 0, {"of": "boxes", "n": int(q[0])})
	p.put("rowboat", 28.8, 20.4, 70, {}, u("nw_boat", "A rowboat", "It's marked down. It's been marked down since the RIVER went."))
	# ---- the back of the windows
	p.put("workbench", 35.0, 19.0, 0, {}, u("nw_sewing", "A sewing table", "Pins. Chalk. A cup of tea, in a proper saucer. There's steam coming off it."))
	p.put("mannequin", 38.4, 21.4, 270)
	p.put("mannequin", 38.4, 24.6, 270)
	p.put("clothes", 34.4, 25.6)
	light(p, 36.0, 22.6, "ffd0e0", 1.1, 7.0)
	for q: Array in [[5.4, 20.0, "ffd8a0", 0.9], [9.6, 6.4, "a8b4ff", 0.75], [28.4, 5.0, "ffa8d8", 0.7], [28.0, 13.4, "a8b4ff", 0.75], [14.0, 20.0, "d0b0ff", 0.7], [25.4, 22.8, "a0ffd0", 0.6]]: light(p, q[0], q[1], q[2], q[3], 7.0)
	p.spots = {"in": Vector3(5.4, 0, 15.2), "floor": Vector3(10.4, 0, 17.6), "windows": Vector3(33.6, 0, 22.6)}


# ================================================================ Tillery Farm, in the dark
static func farm(p: Place) -> void:
	p.size_up("nw_farm", 40, 32, Color("3f6a34"), 6)
	p.tune = "night"
	for q: Array in [[8, 9, 24, 17]]: p.ground(q[0], q[1], q[2], q[3], Color("4a7238"), 6)
	p.ground(3, 26, 34, 3, Color("7a6248"), 12)
	for i in 24: p.put("picket", 8.5 + i, 9.0, 0, {"c": "8a6a48"})
	for i in 24:
		if i not in [11, 12]: p.put("picket", 8.5 + i, 26.0, 0, {"c": "8a6a48"})
	for i in 17:
		p.put("picket", 8.0, 9.5 + i, 90, {"c": "8a6a48"})
		p.put("picket", 32.0, 9.5 + i, 90, {"c": "8a6a48"})
	p.put("nw_clockpost", 17.4, 27.4, 0, {}, u("nw_clock", "The time clock (it's a cowbell)", "", {"reach": 1.7}))
	p.put("sign", 23.4, 27.2, 0, {"t": "TWELVE COWS.\nI KEEP COUNTING\nTHIRTEEN. GUS", "w": 1.6, "h": 0.9, "y": 0.7, "px": 0.15}, u("nw_note", "A note from Gus", "\"TWELVE COWS. I KEEP COUNTING THIRTEEN. ONE OF 'EM ISN'T. FIND OUT WHICH. DON'T UPSET THE REST. GUS.\""))
	p.put("trough", 20.0, 11.0, 0)
	p.put("hay", 10.0, 11.4, 30)
	p.put("hay", 30.0, 23.8, 80)
	p.put("scarecrow", 29.6, 11.6, 200, {}, u("nw_crow", "The scarecrow", "He's off duty too. We nodded."))
	p.put("tractor", 5.0, 14.0, 20)
	p.put("windmill", 35.6, 12.0, 0)
	for q: Array in [[3, 5, 1], [10, 4, 3], [19, 5, 2], [28, 4, 0], [37, 5, 4], [36, 24, 2], [3, 21, 5]]: p.put("tree", q[0], q[1], 0, {"n": q[2]})
	light(p, 20.0, 27.6, "ffd8a0", 0.9, 8.0)
	p.spots = {"in": Vector3(20.0, 0, 28.0), "field": Vector3(20.0, 0, 24.4)}


# ================================================================ the Restless Inn, upstairs
static func inn(p: Place) -> void:
	p.size_up("nw_inn", 40, 20, Color("0c0b10"), 0)
	p.sky = false
	p.tint = Color("8a7060")
	p.glow = 0.42
	p.tune = "night"
	p.house("inn", 2, 2, 36, 15, {"roof": "none", "c": "1a1412", "p": 0})
	p.room("inn", "The desk", 2, 5, 8, 12, Color("7a4a4a"), 4, Color("c0a070"), 17)
	p.room("inn", "The landing", 10, 9, 28, 3, Color("8a3a3a"), 4, Color("c0a070"), 17)
	for i in 5: p.room("inn", "Somebody's room", 10 + i * 5, 4, 5, 5, Color("6a5a4a"), 4, Color("a89a80"), 0)
	for i in 3: p.room("inn", "Somebody's room", 10 + i * 5, 12, 5, 5, Color("6a5a4a"), 4, Color("a89a80"), 0)
	p.room("inn", "Linen", 25, 12, 7, 5, Color("9a9a90"), 5, Color("b0b0a8"), 0)
	p.room("inn", "Ice", 32, 12, 6, 5, Color("7a8a98"), 5, Color("98a8b0"), 0)
	p.room("inn", "Room 11", 35, 4, 3, 5, Color("8a5a4a"), 1, Color("c8a880"), 8)
	p.gap(10, 9, 1, 3)
	p.gap(27, 12, 0, 2)
	p.gap(34, 12, 0, 2)
	for i in 5: p.door(12 + i * 5, 9, 0, {"id": "nw_r%d" % (i + 1), "name": "Room %d" % (i + 1), "c": "4a6a6a", "lock": "Shut."})
	for i in 3: p.door(12 + i * 5, 12, 0, {"id": "nw_r%d" % (i + 6), "name": "Room %d" % (i + 6), "c": "4a6a6a", "lock": "Shut."})
	p.door(36, 9, 0, {"id": "nw_r11", "name": "A bit of wallpaper with a hinge on it", "c": "c0a070", "lock": "Shut."})
	for i in 5: p.put("hm_number", 12.5 + i * 5, 9.07, 0, {"n": i + 1}, {"free": true})
	p.put("bar", 5.6, 9.4, 0, {"w": 3.0, "c": "6a4a34", "wood": 1, "till": 1, "p": 17})
	p.put("nw_bells", 6.0, 5.08, 0, {}, u("nw_bells", "The bell board", "", {"free": true, "reach": 2.2}))
	clock(p, 3.4, 5.08)
	p.put("notice", 8.8, 5.08, 0, {"t": "THEY RING.\nYOU GO.", "w": 0.9, "h": 0.6, "px": 0.15}, u("nw_note", "A note from the day man", "\"ELEVEN BELLS. TEN ROOMS. DON'T ASK. TOWELS IN LINEN. ICE IN ICE. EVERYTHING ELSE IS A PHILOSOPHY.\"", {"free": true, "reach": 2.0}))
	p.put("couch", 3.0, 13.4, 90, {"c": "8a5a4a"})
	p.put("plant", 2.8, 16.2)
	p.put("lamp", 9.2, 16.2)
	# what they ring for
	p.put("nw_towels", 26.2, 15.6, 0, {}, u("nw_g_towel", "Towels", "", {"reach": 1.7}))
	p.put("nw_pillows", 28.4, 15.8, 0, {}, u("nw_g_pillow", "Pillows", "", {"reach": 1.7}))
	p.put("nw_soaps", 30.8, 14.6, 270, {}, u("nw_g_soap", "Soap", "", {"reach": 1.7}))
	p.put("icebox", 33.2, 16.2, 180, {}, u("nw_g_ice", "The ice machine", "", {"reach": 1.7}))
	p.put("vending", 36.6, 16.2, 180, {"t": "SNACK", "c": "4a6a8a"}, u("nw_g_snack", "The snack machine", "", {"reach": 1.7}))
	p.put("nw_books", 4.0, 7.0, 0, {}, u("nw_g_book", "Phone books", "", {"reach": 1.7}))
	# ---- behind the wallpaper
	p.put("armchair", 36.2, 5.4, 0, {"c": "8a4a3a"})
	p.put("nw_pull", 37.4, 6.6, 0, {}, u("nw_cord", "A bell pull", "It's been pulled so often, it's gone thin."))
	p.put("picture", 36.9, 4.08, 0, {"c": "c8a888", "w": 0.7}, u("nw_wife", "A photo", "She's behind the desk downstairs. She's laughing at whoever's holding the camera."))
	p.put("lamp", 35.4, 4.6)
	for q: Array in [[6.0, 11.6], [14.0, 10.5], [21.0, 10.5], [28.0, 10.5], [35.0, 10.5]]: light(p, q[0], q[1], "ffc890", 0.7, 6.0)
	light(p, 28.0, 14.4, "fff0d8", 0.7, 5.0)
	light(p, 35.0, 14.4, "c8e0ff", 0.8, 5.0)
	light(p, 36.4, 6.4, "ffd8a0", 0.8, 4.0)
	p.spots = {"in": Vector3(4.6, 0, 6.9), "landing": Vector3(14.0, 0, 10.5)}


# ================================================================ the telephone exchange, and what's up the stairs
static func phone(p: Place) -> void:
	p.size_up("nw_phone", 26, 16, Color("0c0b10"), 0)
	p.sky = false
	p.tint = Color("9088a0")
	p.glow = 0.45
	p.tune = "night"
	p.house("ex", 2, 2, 22, 11, {"roof": "none", "c": "1a1620", "p": 0})
	p.room("ex", "The exchange", 2, 4, 12, 9, Color("6a5a4a"), 1, Color("7a8a80"), 17)
	p.room("ex", "The time", 14, 4, 8, 7, Color("5a4a7a"), 4, Color("a898c8"), 8)
	p.door(14, 8, 1, {"id": "nw_stairs", "name": "A door marked THE TIME", "c": "5a4a8a", "lock": "Shut."})
	p.put("nw_plugboard", 7.4, 4.5, 0, {}, u("nw_plugs", "The switchboard", "", {"reach": 2.0}))
	p.put("chair", 7.4, 6.0, 180, {}, {"free": true})
	clock(p, 3.6, 4.08)
	p.put("notice", 11.4, 4.08, 0, {"t": "PLEASE HOLD.\nHOLD WHAT?\nTHE LINE.", "w": 1.1, "h": 0.7, "px": 0.13}, u("nw_note", "A note from the last girl", "\"LISTEN TO WHO THEY WANT. PUT THE PLUG IN. DON'T LISTEN AFTER THAT. (YOU'LL LISTEN AFTER THAT.)\"", {"free": true, "reach": 2.0}))
	p.put("coatrack", 13.2, 5.0, 0)
	p.put("filing", 2.8, 8.4, 90, {}, u("nw_file", "Everybody's number", "There's one card for each phone in town. Mine says \"RINGS HIMSELF\"."))
	p.put("bench", 9.6, 12.2, 180)
	p.put("plant", 13.0, 12.2)
	p.put("drinker", 2.6, 11.0, 90)
	p.put("desk", 18.0, 5.8, 0, {}, u("nw_mic", "Her desk", "One microphone. One clock. One cushion, and it's given up."))
	p.put("clock", 18.0, 4.08, 0, {}, {"free": true, "y": 0.4})
	p.put("plant", 21.2, 10.2)
	p.put("lamp", 15.0, 4.8)
	light(p, 7.4, 7.6, "ffe8c0", 0.9, 7.0)
	light(p, 18.0, 8.0, "d8c8ff", 0.9, 6.0)
	p.spots = {"in": Vector3(5.0, 0, 6.4), "time": Vector3(16.0, 0, 8.6)}

class_name Places2
## Route 9, where the bus goes, and the place under it. Laid out like places.gd.

const GRASS := Places.GRASS
const ROAD := Places.ROAD
const WALK := Places.WALK
const BEIGE := Color("a8987a")


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


# ================================================================ Route 9

static func east(p: Place) -> void:
	var W := 98
	p.size_up("east", W, 66, GRASS, 6)
	p.tune = "town"
	p.ground(0, 28, W, 8, WALK, 13)
	p.ground(0, 30, W, 4, ROAD, 7)
	for i in range(2, W, 6):
		p.put("zebra", i + 1.0, 32.0, 90, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	Places.lampposts(p, 28.6, [1.2, 18.4, 35.0, 58.6, 68.0, 90.0])
	Places.lampposts(p, 35.5, [10.0, 29.4, 48.0, 64.4, 82.0], 180)
	_beds(p)
	_motel(p)
	_falls(p)
	_golf(p)
	_drive_in(p)
	_fork(p)
	var rng := RandomNumberGenerator.new()
	rng.seed = 9
	for i in 26:
		var x := rng.randf_range(1, W - 1)
		p.put("tree" if i % 3 else "pine", x, rng.randf_range(1.0, 8.0) if x < 62 else rng.randf_range(0.5, 2.5), 0, {"n": i % 6, "s": rng.randf_range(0.9, 1.25)})
	for i in 14:
		p.put("tree" if i % 2 else "pine", 3.0 + i * 7.0 + rng.randf_range(-1, 1), rng.randf_range(62.8, 65.0), 0, {"n": i % 5})
	p.put("busstop", 3.6, 28.6, 0, {}, u("busback", "Bus stop", "", {"reach": 2.2}))
	p.put("bench", 63.2, 28.7, 0)
	p.put("bin", 34.2, 28.6)
	p.put("sign", 92.0, 29.0, 0, {"t": "YOU ARE LEAVING\nPUDDING FALLS\n(WHY?)", "w": 2.6, "h": 1.3, "px": 0.28, "y": 1.1}, u("leaving", "Town line", "It's asking me why. That's a very personal question, for a road sign."))
	p.put("car", 10.4, 26.8, 90, {"c": "4a6a7a"})
	p.spots.merge({"bus": Vector3(5.6, 0, 29.4), "road": Vector3(18.0, 0, 29.4)})


## Two mattress stores, side by side. Nobody has ever seen a customer in either.
static func _beds(p: Place) -> void:
	p.ground(3, 25, 30, 4, Color("6a6862"), 7)
	p.house("king", 4, 13, 12, 11, {"c": "7a3a3a", "p": 13, "rc": "5a4a4a", "roof": "flat"})
	p.room("king", "Mattress King", 4, 13, 12, 11, Color("8a6a5a"), 4, Color("c8b48a"), 8)
	p.door(9, 24, 0, {"id": "kingdoor", "name": "Mattress King", "c": "8a2f36"})
	p.window(5, 24, 0, 3)
	p.window(12, 24, 0, 3)
	p.window(16, 16, 1, 3)
	p.put("board", 10.0, 24.1, 0, {"t": "MATTRESS KING", "w": 6.6, "c": "8a2f36", "tc": "ffe08a", "glow": "ffd890"}, {"free": true})
	p.put("crown", 10.0, 24.0, 0, {}, {"free": true, "y": 3.1})
	p.put("sign", 6.0, 26.4, 0, {"t": "SALE ENDS\nNEVER", "w": 2.0, "h": 1.0, "px": 0.34, "c": "8a2f36"}, u("kingsign", "Sign", "\"SALE ENDS NEVER.\" Then it's just the price. It's the price, in a COSTUME."))
	p.put("tube_man", 13.4, 26.6, 20, {"c": "d8502a"}, u("tubeman", "Wobbly man", "He's been dancing here since 2009. Nobody has ever stopped him. Nobody has ever checked."))
	var beds := [["bed1", 5.6, 15.4, {"c": "d8d2c4", "price": "$99"}, "The Budget"], ["bed2", 8.4, 15.4, {"c": "8fa8b8", "head": "4a5a6a", "price": "$299"}, "The Baron"], ["bed3", 11.2, 15.4, {"c": "b87a7a", "p": "check", "price": "$499"}, "The Duke"], ["bed4", 14.0, 15.4, {"c": "e0d8c0", "wrap": 1, "price": "$212"}, "The Agent"], ["bed5", 14.0, 20.4, {"c": "7a6aa0", "head": "c8a040", "price": "$9,999"}, "The King Himself"]]
	for q: Array in beds:
		p.put("showbed", q[1], q[2], 0, q[3], u(q[0], q[4], "", {"reach": 1.5}))
	p.put("mattstack", 5.4, 20.6, 0, {"n": 7}, u("stackk", "Stack of mattresses", "Seven mattresses. There's no pea. I checked for the pea."))
	p.put("bar", 9.8, 20.6, 0, {"w": 2.4, "c": "6a4a3a", "till": 1, "wood": 1})
	p.put("poster", 7.0, 13.08, 0, {"c": "ffe08a", "t": "LIE\nHERE", "px": 0.3, "tc": "8a2f36"}, u("lieposter", "Poster", "\"LIE HERE.\" Oh, I bet they do.", {"reach": 1.6}))
	p.put("poster", 12.6, 13.08, 0, {"c": "d8e0e8", "t": "8 HOURS\nOR ELSE", "px": 0.2, "tc": "2a3a4a"}, u("hoursposter", "Poster", "\"8 hours or else.\" Or else what?", {"reach": 1.6}))
	p.put("tube", 7.5, 18.0, 0, {}, {"free": true})
	p.put("tube", 12.5, 18.0, 0, {}, {"free": true})
	p.house("queen", 19, 13, 12, 11, {"c": "4a4a7a", "p": 13, "rc": "4a4a5a", "roof": "flat"})
	p.room("queen", "Mattress Queen", 19, 13, 12, 11, Color("6a6a8a"), 4, Color("b0a8c8"), 8)
	p.door(24, 24, 0, {"id": "queendoor", "name": "Mattress Queen", "c": "3a3a7a"})
	p.window(20, 24, 0, 3)
	p.window(27, 24, 0, 3)
	p.window(31, 16, 1, 3)
	p.put("board", 25.0, 24.1, 0, {"t": "MATTRESS QUEEN", "w": 6.8, "c": "3a3a7a", "tc": "e8d8ff", "glow": "c8b8ff"}, {"free": true})
	p.put("crown", 25.0, 24.0, 0, {}, {"free": true, "y": 3.1})
	p.put("sign", 21.0, 26.4, 0, {"t": "NOT RELATED\n(TO THE KING)", "w": 2.4, "h": 1.0, "px": 0.28, "c": "3a3a7a"}, u("queensign", "Sign", "\"NOT RELATED.\" Nobody ASKED, your majesty."))
	p.put("tube_man", 28.4, 26.6, 340, {"c": "7a5ad8"})
	for i in 4:
		p.put("showbed", 20.8 + i * 2.8, 15.4, 0, {"c": ["c8b8d8", "b8c8d8", "d8c0d0", "c0d0c0"][i], "head": "4a4a6a", "price": ["$98", "$298", "$498", "$211"][i]}, u("qbed%d" % i, ["The Lady", "The Baroness", "The Duchess", "The Other Agent"][i], ["It's the same bed as next door. One dollar less. This is war.", "Lumpy. In a regal way.", "The tag says \"DO NOT REMOVE\". I'm not even going to LOOK at it.", "Bolted to the floor. Beds don't need bolts."][i], {"reach": 1.5}))
	p.put("mattstack", 20.6, 20.4, 0, {"n": 5})
	p.put("mattstack", 29.4, 20.4, 0, {"n": 8}, u("stackq", "Stack of mattresses", "Eight. One more than next door. Petty. I love it."))
	p.put("bar", 25.0, 20.6, 0, {"w": 2.4, "c": "4a4a6a", "till": 1, "wood": 1})
	p.put("picture", 25.0, 13.08, 0, {"w": 0.9, "c": "7a6a5a"}, u("queenpic", "Employee of the month", "Twelve frames. Twelve months. It's the same photo of the same beige man, and in every one he's a little more tired.", {"reach": 1.7}))
	p.put("tube", 22.5, 18.0, 0, {}, {"free": true})
	p.put("tube", 27.5, 18.0, 0, {}, {"free": true})
	p.put("car", 17.6, 26.8, 90, {"c": "b8a684", "t": "N0T-1"}, u("beigecar", "Beige sedan", "Beige paint. Beige seats. Beige air freshener, and it smells like nothing. That's a GOVERNMENT car."))
	p.put("bags", 17.4, 15.0, 0, {}, u("bedbags", "Trash", "Twenty six bags of mattress tags. Somebody's been removing them. That's a federal crime."))
	p.spots.merge({"king": Vector3(9.8, 0, 22.4), "queen": Vector3(24.6, 0, 22.4), "kingman": Vector3(9.8, 0, 19.7), "queenlady": Vector3(25.0, 0, 19.7), "beds": Vector3(17.6, 0, 25.4)})


static func _motel(p: Place) -> void:
	p.ground(36, 26, 24, 3, Color("6a6862"), 7)
	p.house("inn", 36, 11, 24, 14, {"c": "b89a78", "p": 9, "rc": "6a4a3a", "roof": "flat"})
	p.room("inn", "The Restless Inn", 36, 17, 7, 8, Color("7a4a4a"), 4, Color("c0a070"), 17)
	p.room("inn", "The Pudding Room", 43, 11, 17, 8, Color("6a5a7a"), 4, Color("b0a080"), 8)
	p.room("inn", "Room 6", 44, 19, 5, 6, Color("7a6a5a"), 4, Color("a8b0a0"), 8)
	p.room("inn", "Room 7", 49, 19, 5, 6, Color("5a6a6a"), 4, Color("b0a0a0"), 8)
	p.room("inn", "Linen closet", 43, 19, 1, 6, Color("8a8a80"), 13, Color("9a9a90"), 0)
	p.door(39, 25, 0, {"id": "inndoor", "name": "The Restless Inn", "c": "6a3a2a"})
	p.door(43, 17, 1, {"id": "condoor", "name": "The Pudding Room", "c": "8a6a3a"})
	p.door(46, 25, 0, {"id": "room6", "name": "Room 6", "c": "3a6a6a", "lock": "Room 6. \"DO NOT DISTURB\". Under it, smaller: \"I'M ALREADY DISTURBED\"."})
	p.door(51, 25, 0, {"id": "room7", "name": "Room 7", "c": "3a6a6a"})
	p.window(37, 25, 0)
	p.window(41, 25, 0)
	p.window(48, 25, 0)
	p.window(53, 25, 0)
	p.window(60, 13, 1, 4)
	p.window(36, 19, 1, 3)
	p.put("board", 40.0, 25.1, 0, {"t": "OFFICE", "w": 2.2, "c": "6a3a2a"}, {"free": true})
	p.put("neon", 34.8, 27.2, 0, {"t": "RESTLESS INN", "sub": "YES VACANCY. SO MUCH VACANCY.", "w": 5.0, "px": 0.62, "glow": "ff7ab0"}, u("innsign", "Neon sign", "Half the letters buzz. The other half are trying to sleep."))
	p.put("bar", 40.6, 19.6, 0, {"w": 3.0, "c": "6a4a34", "wood": 1, "till": 1, "p": 17})
	p.put("bigshelf", 41.0, 17.5, 0, {"w": 2.0, "n": 3})
	p.put("couch", 37.0, 21.6, 90, {"c": "8a5a4a"})
	p.put("plant", 36.6, 24.3)
	p.put("vending", 36.6, 17.6, 0, {"t": "SNACK", "c": "4a6a8a"}, u("innvend", "Vending machine", "B4 has a chicken tender in it. One. Standing up. I've put in six dollars and forty cents, and it won't move."))
	p.put("poster", 38.6, 17.08, 0, {"c": "e8d8a0", "t": "TRUTHCON\nTODAY!\n(AND LAST YEAR)", "px": 0.15, "tc": "7a2a2a"}, u("conposter", "Poster", "TruthCon. The world's leading gathering of people who know. Attendance last year: me. I was late.", {"reach": 1.7}))
	p.put("bulb", 39.6, 21.6, 0, {"lc": "ffd8a0", "e": 1.4, "r": 8.0}, {"free": true})
	# TruthCon
	p.put("riser", 56.6, 13.4, 0, {"w": 5.0, "d": 3.0}, {"free": true})
	p.put("podium", 57.8, 12.8, 0, {}, u("constage", "The stage", "A stage. A microphone. A sign: \"ONE TRUTH AT A TIME\"."))
	p.put("mannequin", 55.0, 12.4, 10, {}, u("mannequin", "Mannequin in a trilby", "It's wearing MY coat. My hat. It's standing up straighter than me. I hate it."))
	p.put("notice", 56.6, 11.08, 0, {"t": "TRUTHHOUND_88\nLOOKALIKE CONTEST", "w": 3.4, "h": 1.0, "px": 0.27}, u("lookbanner", "Banner", "A lookalike contest. For ME. Finally, a competition I've trained for.", {"free": true, "reach": 2.0}))
	p.put("conbooth", 45.4, 12.3, 0, {"t": "BIRDS: NO", "c": "7a4a3a", "n": 0}, u("booth1", "Booth: BIRDS: NO", "Pamphlets. \"WAKE UP: BIRDS ARE ASLEEP. INSIDE. AT HEADQUARTERS.\""))
	p.put("conbooth", 48.4, 12.3, 0, {"t": "IS SOUP REAL?", "c": "3a6a5a", "n": 2, "px": 0.18}, u("booth2", "Booth: IS SOUP REAL?", "He's asking the right questions. He's just asking them about soup."))
	p.put("conbooth", 51.4, 12.3, 0, {"t": "THE MOON (PT. 2)", "c": "4a4a7a", "n": 4, "px": 0.16}, u("booth3", "Booth: THE MOON (PT. 2)", "I missed part one. Nobody will tell me what happened to the first one."))
	for i in 9:
		p.put("chair", 52.2 + (i % 5) * 1.1, 16.3 + (i / 5) * 1.2, 180)
	p.put("table", 46.0, 16.4, 0, {"w": 1.8, "d": 0.9, "c": "d8d2c4"}, u("contable", "Buffet", "One bowl of corn nuggets. A sign: \"ONE EACH (WE'RE COUNTING)\"."))
	for q: Vector2 in [Vector2(47, 14.5), Vector2(52, 14.5), Vector2(57, 15.0)]:
		p.put("tube", q.x, q.y, 0, {"lc": "fff0d0", "e": 1.3}, {"free": true})
	# the rooms
	p.put("bed", 45.2, 21.0, 0, {"c": "5a7a8a"}, u("bradbed", "Bed", "Unmade. There's a night light. There are FOUR night lights."))
	p.put("dresser", 47.8, 19.4, 0, {"lamp": 1}, u("bradcam", "Camera on a dresser", "It's pointed at the window. At the sky. There are eight hundred and twelve hours on the counter."))
	p.put("cork", 46.2, 19.09, 0, {}, u("bradboard", "Board", "Red string. Photos of lights. This is... this is GOOD string work."))
	p.put("lamp", 48.4, 24.2)
	p.put("bed", 50.2, 21.0, 0, {"c": "8a5a6a"}, u("coinbed", "Coin bed", "Twenty five cents and it shakes for a minute. That's just my chair, with extra steps."))
	p.put("tv", 52.8, 19.6, 0, {}, u("inntv", "Television", "One channel. It's the front desk. He waved."))
	p.put("bulb", 51.6, 22.4, 0, {"e": 0.9}, {"free": true})
	p.put("icebox", 56.0, 24.6, 0, {}, u("icebox", "Ice machine", "It's never made ice. It's never made anything. It's just loud, and it lives here."))
	p.put("pool", 56.6, 21.6, 0, {"w": 4.4, "d": 3.0}, u("pool", "Pool", "One duck. Inflatable. He's the only guest with a view.", {"reach": 2.9}))
	p.put("lawnchair", 60.8, 21.0, 270)
	p.put("lawnchair", 60.8, 22.6, 270)
	p.put("car", 48.4, 27.2, 90, {"c": "c8a84a"}, u("bradcar9", "Brad's hatchback", "Brad's car. At a motel. Every night this month, by the leaves on it."))
	p.put("newsbox", 43.6, 28.6, 0, {"c": "3a6a8a"})
	p.spots.merge({"inn": Vector3(39.8, 0, 22.6), "clerk": Vector3(40.6, 0, 18.7), "con": Vector3(45.2, 0, 17.2), "stage9": Vector3(56.4, 0, 14.0), "room6in": Vector3(46.8, 0, 23.0), "motel": Vector3(41.0, 0, 27.4)})


static func _falls(p: Place) -> void:
	p.ground(66, 5, 26, 21, Color("7a7a5c"), 12)
	p.ground(69, 12, 14, 7, Color("4a86a0"), 19)
	p.ground(80, 14, 18, 3, Color("4a86a0"), 19)
	p.ground(68, 20, 20, 3, WALK, 13)
	p.ground(75, 23, 3, 5, WALK, 13)
	p.put("waterfall", 76.0, 11.4, 0, {}, u("falls", "Pudding Falls", "Four feet of raw, thundering power. It's in all the brochures. The brochures are taller.", {"reach": 9.8, "s": 1.0}))
	p.block(Vector3(76, 0, 15.6), Vector3(14, 1, 6.6))
	p.block(Vector3(89, 0, 15.5), Vector3(18, 1, 3))
	for q: Array in [[70.0, 11.6, 1], [72.2, 11.2, 0], [79.8, 11.2, 2], [82.0, 11.8, 1], [68.6, 14.0, 0], [83.4, 13.4, 2], [68.4, 18.0, 1]]:
		p.put("rock", q[0], q[1], q[0] * 33.0, {"n": q[2]}, {"s": 1.3})
	for i in 9:
		p.put("rail", 69.5 + i * 1.5, 19.6, 0)
	p.put("binoculars", 73.0, 20.6, 180, {}, u("binoculars", "Pay binoculars", "Twenty five cents to see a waterfall I'm already standing next to. ...It's very close."))
	p.put("binoculars", 79.0, 20.6, 180)
	p.put("sign", 81.6, 22.0, 0, {"t": "THE FALLS\nEST. 1802\nOFF AT 9 PM", "w": 2.2, "h": 1.4, "px": 0.3, "y": 1.0, "c": "3d5a40"}, u("fallsign", "Sign", "\"OFF AT 9 PM.\" You can't turn OFF a waterfall. That's the main thing about them."))
	p.put("hosereel", 85.2, 12.6, 0, {}, u("hosereel", "Something behind the rocks", "A hose. A very big hose. It goes under the rocks."))
	p.house("falls", 66, 21, 5, 5, {"c": "8a6a4a", "p": 1, "rc": "4a5a3a"})
	p.room("falls", "The Falls Experience", 66, 21, 5, 5, Color("8a6a4a"), 1, Color("a8906a"), 17)
	p.door(68, 26, 0, {"id": "fallsdoor", "name": "The Falls Experience", "c": "4a6a4a"})
	p.window(71, 23, 1, 2)
	p.put("bar", 68.2, 23.4, 0, {"w": 2.2, "c": "6a4a34", "wood": 1, "till": 1, "p": 17})
	p.put("shelf", 70.2, 21.4, 0, {"of": "books", "n": 3}, u("fallsgifts", "Gift shelf", "A jar of genuine Falls. Seven dollars and fifty cents. It's TAP water. It says \"MAY CONTAIN FALLS\"."))
	p.put("bulb", 68.5, 23.6, 0, {"e": 1.1}, {"free": true})
	for q: Vector2 in [Vector2(66.6, 9), Vector2(68, 6.4), Vector2(74, 7.4), Vector2(80, 6.8), Vector2(86, 8.4), Vector2(90, 10)]:
		p.put("pine", q.x, q.y, 0, {"n": int(q.x) % 4})
	p.spots.merge({"falls": Vector3(76.4, 0, 21.8), "ranger": Vector3(68.2, 0, 22.5), "behind": Vector3(85.4, 0, 13.6), "gorge": Vector3(74.0, 0, 21.4)})


static func _golf(p: Place) -> void:
	p.ground(4, 38, 24, 22, Color("6a8a4a"), 6)
	p.ground(4, 38, 24, 2, WALK, 13)
	for i in 12:
		if i != 5:
			p.put("picket", 5.0 + i * 2.0, 37.6)
	p.put("bigsign", 16.0, 37.0, 0, {"t": "PUTT-ING FALLS", "w": 5.0, "h": 1.0, "y": 2.2, "px": 0.5, "c": "8a3a5a", "tc": "ffe8a0"}, u("golfsign", "Sign", "\"PUTT-ING FALLS. NINE HOLES. EIGHT PRIZES.\" Interesting. Go on."))
	var holes := [[7.0, 44.0], [10.4, 44.0], [13.8, 44.0], [17.2, 44.0], [7.0, 52.0], [10.4, 52.0], [13.8, 52.0], [17.2, 52.0]]
	for i in holes.size():
		p.put("fairway", holes[i][0], holes[i][1], 0, {"l": 5.0, "t": str(i + 1), "c": ["a63a32", "3a5a9a", "c8a03a", "4a7a4a"][i % 4]}, {"free": true})
	p.put("dinosaur", 12.1, 48.4, 40, {}, u("dino", "Dinosaur", "Anatomically, it's a disgrace. Emotionally, he's perfect.", {"reach": 1.8}))
	p.put("windmill", 15.6, 48.2, 0, {}, {"s": 0.42})
	p.put("fairway", 23.4, 50.0, 0, {"l": 8.0, "t": "9", "c": "7a3a8a"}, {"free": true})
	p.put("clown", 23.4, 45.4, 0, {}, u("clown", "Hole nine", "Nobody's ever finished hole nine. The ball goes in the clown, and the clown keeps it.", {"reach": 1.7}))
	p.put("clubrack", 24.6, 39.4, 0, {}, u("clubs", "Putters", "I'll take the small one. It's for children. So is my swing."))
	p.house("golf", 5, 55, 5, 4, {"c": "8a5a6a", "p": 9, "rc": "5a3a4a"})
	p.room("golf", "Golf hut", 5, 55, 5, 4, Color("8a7a5a"), 1, Color("c0a8a0"), 8)
	p.door(7, 59, 0, {"id": "golfdoor", "name": "Golf hut", "c": "5a3a4a"})
	p.window(10, 56, 1, 2)
	p.put("bar", 7.6, 56.6, 0, {"w": 2.0, "c": "6a4a5a", "till": 1})
	p.put("trophies", 9.0, 55.4, 0, {}, u("golfprizes", "Prize shelf", "Holes one to eight: a sticker. Hole nine: \"???\". That's three questions. That's three mysteries."))
	p.put("bulb", 7.6, 57.4, 0, {"e": 1.0}, {"free": true})
	for i in 5:
		p.put("bush", 5.4 + i * 4.4, 60.6, 0, {"flowers": ["d87a9a", "e8d05a"][i % 2]})
	p.spots.merge({"golf": Vector3(20.4, 0, 41.4), "tee9": Vector3(24.8, 0, 47.4), "golfman": Vector3(7.6, 0, 55.7), "golfhut": Vector3(8.0, 0, 57.8)})


static func _drive_in(p: Place) -> void:
	p.ground(33, 38, 28, 22, Color("6a6358"), 12)
	p.ground(44, 35, 4, 4, Color("6a6358"), 12)
	p.put("screen", 47.0, 41.6, 0, {"w": 13.0, "on": 1}, u("screen", "Drive-in screen", "It's on. There's nobody here. It's playing to one shopping cart. The cart's gripped.", {"reach": 8.0}))
	for r in 2:
		for i in 5:
			var x := 37.4 + i * 4.8
			p.put("speaker", x + 1.4, 49.2 + r * 4.6, 180)
			if (i + r) % 3 == 1:
				p.put("car", x, 49.6 + r * 4.6, 180, {"c": ["5a6a7a", "7a5a4a", "6a7a5a", "8a7a5a"][(i + r) % 4]})
	p.put("neon", 42.6, 37.6, 0, {"t": "STARLITE", "sub": "NOW SHOWING: ???", "w": 3.6, "px": 0.6, "glow": "8ac8ff", "tc": "e0f0ff"}, u("starlite", "Drive-in sign", "\"NOW SHOWING: ???\" I've seen that one. The book's better."))
	p.house("booth", 45, 55, 5, 4, {"c": "6a7a8a", "p": 13, "rc": "3a4450", "roof": "flat"})
	p.room("booth", "Projection booth", 45, 55, 5, 4, Color("6a6a6a"), 13, Color("8a8a94"), 2)
	p.door(47, 59, 0, {"id": "boothdoor", "name": "Projection booth", "c": "4a5a6a"})
	p.window(47, 55, 0)
	p.put("projector", 47.6, 56.3, 0, {}, u("projector", "Projector", "Warm. Somebody loaded it in the last hour."))
	p.put("shelf", 45.5, 56.6, 90, {"of": "books", "n": 5}, u("reels", "Film reels", "\"ATTACK OF THE LARGE MAN.\" \"SON OF LARGE MAN.\" \"LARGE MAN GOES TO CAMP.\""))
	p.put("chair", 48.8, 57.4, 0)
	p.put("bulb", 47.6, 57.4, 0, {"e": 0.8, "r": 4.0}, {"free": true})
	p.put("vending", 50.9, 57.6, 0, {"t": "CORN", "c": "a83a2a"}, u("popcorn", "Popcorn machine", "It's just corn. They skipped the pop."))
	p.spots.merge({"drivein": Vector3(46.0, 0, 46.6), "booth": Vector3(47.6, 0, 58.2)})


static func _fork(p: Place) -> void:
	p.ground(66, 38, 12, 12, WALK, 13)
	p.put("bigfork", 72.0, 42.6, 0, {}, u("fork", "The World's Second Largest Fork", "The World's Second Largest Fork. It just stands there. Knowing.", {"reach": 2.2}))
	p.put("sign", 68.4, 45.4, 0, {"t": "WORLD'S 2ND\nLARGEST FORK", "w": 2.4, "h": 1.0, "px": 0.3, "c": "4a4a6a"}, u("forksign", "Plaque", "\"The largest was also here. It was here YESTERDAY. If you have any information, please.\" Dated 1974."))
	p.put("bench", 75.4, 42.6, 270)
	p.put("bench", 68.6, 41.0, 90)
	p.put("table", 74.0, 46.8, 0, {"w": 1.8, "d": 0.9})
	p.corn(82, 38, 14, 22, [Rect2i(82, 46, 9, 2), Rect2i(89, 42, 2, 12), Rect2i(86, 52, 5, 2)])
	p.put("scarecrow", 87.0, 53.0, 330, {}, u("crow9", "Scarecrow", "He's got a badge. \"MINISTRY OF CORN\". I'm not opening that file today."))
	p.spots.merge({"fork": Vector3(72.0, 0, 45.0)})


# ================================================================ under Route 9

static func bunker(p: Place) -> void:
	p.size_up("bunker", 56, 36, Color("0a0908"), 0)
	p.sky = false
	p.tint = Color("c8b898")
	p.glow = 0.46
	p.tune = "tense"
	var wall := Color("b0a080")
	var tile := Color("9a8e74")
	p.house("bunker", 2, 2, 52, 32, {"roof": "none", "c": "1c1812", "p": 0})
	p.room("bunker", "Landing", 3, 14, 7, 7, Color("8a8070"), 13, wall, 0)
	p.room("bunker", "Beige corridor", 10, 16, 36, 3, tile, 5, wall, 8)
	p.room("bunker", "Reception", 10, 7, 10, 9, Color("9a8a6a"), 4, wall, 8)
	p.room("bunker", "Department of Denials", 20, 5, 16, 11, Color("a09274"), 4, wall, 0)
	p.room("bunker", "Things That Aren't Aliens", 36, 6, 10, 10, Color("8a8478"), 13, wall, 0)
	p.room("bunker", "Cloakroom", 10, 19, 7, 7, Color("8a7a5a"), 4, wall, 17)
	p.room("bunker", "Break room", 17, 19, 10, 8, Color("a89c80"), 5, wall, 8)
	p.room("bunker", "Swamp Gas", 27, 19, 11, 10, Color("7a7a66"), 13, Color("8a907a"), 2)
	p.room("bunker", "Reading room", 38, 19, 12, 10, Color("7a4a3a"), 4, Color("7a5a3e"), 17)
	p.door(10, 17, 1, {"id": "landdoor", "name": "Door", "c": "b8a684"})
	p.door(15, 16, 0, {"c": "b8a684"})
	p.door(27, 16, 0, {"id": "denialdoor", "name": "Department of Denials", "c": "b8a684"})
	p.door(40, 16, 0, {"id": "thingsdoor", "name": "Things That Aren't Aliens", "c": "b8a684"})
	p.door(13, 19, 0, {"id": "cloakdoor", "name": "Cloakroom", "c": "b8a684"})
	p.door(21, 19, 0, {"id": "breakdoor", "name": "Break room", "c": "b8a684"})
	p.door(32, 19, 0, {"id": "gasdoor", "name": "Swamp Gas", "c": "7a8a5a"})
	p.door(43, 19, 0, {"id": "readdoor", "name": "Reading room", "c": "7a3a30", "lock": "Locked. There's a note. \"READING IN PROGRESS. NO SPOILERS.\""})
	# landing
	p.put("soaker", 6.4, 17.4, 0, {}, {"free": true})
	p.put("chute", 6.4, 17.4, 0, {}, {"free": true})
	p.put("notice", 6.4, 14.08, 0, {"t": "MIND YOUR\nLANDING", "w": 1.5, "px": 0.18}, u("mindland", "Notice", "\"Mind your landing.\" They could've put that up there.", {"reach": 1.6}))
	p.put("bulb", 6.4, 17.4, 0, {"lc": "ffe8b8", "e": 1.3}, {"free": true})
	# reception
	p.put("bar", 15.0, 9.4, 0, {"w": 3.0, "c": "b8a684", "p": 0, "till": 0})
	p.put("couch", 11.0, 12.0, 90, {"c": "b8a684"}, u("beigesofa", "Beige sofa", "I sat down and forgot what I was angry about. Dangerous technology."))
	p.put("plant", 19.2, 7.7, 0, {}, u("fakeplant", "Plastic plant", "It's plastic. Somebody's watering it. There's a schedule."))
	p.put("notice", 13.0, 7.08, 0, {"t": "BUREAU OF\nNOT ALIENS", "w": 2.4, "h": 0.9, "px": 0.26}, u("bureausign", "Sign", "\"BUREAU OF NOT ALIENS. NOTHING TO SEE. PLEASE SEE IT.\"", {"reach": 1.7}))
	p.put("notice", 17.4, 7.08, 0, {"t": "DAYS SINCE\nALIENS: ALL\nOF THEM", "w": 1.8, "h": 0.9, "px": 0.18}, u("dayssince", "Notice", "\"DAYS SINCE ALIENS: ALL OF THEM.\" There's an eraser right next to it. It's worn down to a nub.", {"reach": 1.7}))
	p.put("tube", 15.0, 11.5, 0, {"lc": "ffeccc", "e": 1.3}, {"free": true})
	# denials
	for i in 3:
		for r in 2:
			p.put("cubicle", 22.4 + i * 4.2, 7.6 + r * 4.2, 0, {}, u("cube%d%d" % [i, r], "Cubicle", ["A stamp. \"WEATHER BALLOON\". The ink pad's dry from joy.", "A list: \"Venus. Kites. Kids. A big kite. Venus again.\"", "A photo of his family. The faces are blacked out. He did it himself.", "A letter from Brad. \"Dear Bureau, love your work.\" They've put a gold star on it.", "Forty identical pens in a cup. One's a tiny telescope. TRAITOR.", "A calendar. Every day says \"NOTHING HAPPENED\". Thursdays are underlined."][i * 2 + r], {"reach": 1.5}))
	p.put("monitors", 33.6, 5.6, 0, {}, u("monitors", "Wall of screens", "It's the town. The diner. The square. My house. And one that's just the fork.", {"reach": 1.9}))
	p.put("filing", 20.6, 13.6, 90)
	p.put("filing", 20.6, 14.4, 90)
	p.put("tube", 25.0, 10.5, 0, {"lc": "ffeccc", "e": 1.4}, {"free": true})
	p.put("tube", 32.0, 10.5, 0, {"lc": "ffeccc", "e": 1.4}, {"free": true})
	# things that aren't aliens
	p.put("beigebox", 37.2, 7.0, 0, {"t": "KITE"}, u("boxkite", "Box marked KITE", "It's not a kite. It's got a door."))
	p.put("beigebox", 38.4, 7.0, 0, {"t": "BIG KITE", "px": 0.11}, u("boxkite2", "Box marked BIG KITE", "It's humming. Kites don't hum. They flutter."))
	p.put("tubepod", 40.4, 7.0, 0, {"of": "gnome"}, u("notgnome", "Gnome in a tube", "The label says \"DEFINITELY A GNOME\". Now I'm not sure."))
	p.put("saucer", 42.6, 11.6, 0, {}, u("notsaucer", "\"Large dinner plate\"", "\"LARGE DINNER PLATE. FELL OFF A SHELF. IN NEW MEXICO.\"", {"s": 0.32, "reach": 2.0}))
	p.put("golfballs", 38.0, 13.6, 0, {}, u("golfballs", "Crate of golf balls", "Four thousand golf balls. It says \"NOT GOLF BALLS\" on the side. They're from above. The clown. The clown is an intake."))
	p.put("mannequin", 45.2, 7.2, 0, {}, u("notme", "Mannequin", "It's me. It's a me. The label says \"WEATHER BALLOON (LOCAL)\"."))
	p.put("tube", 41.0, 11.0, 0, {"lc": "ffeccc", "e": 1.3}, {"free": true})
	# cloakroom
	p.put("coatrack", 12.0, 21.0, 0, {}, u("coats", "Beige coats", "Thirty two beige coats. All size \"unnoticeable\"."))
	p.put("coatrack", 14.4, 21.0, 0)
	p.put("locker", 16.4, 23.4, 270, {"c": "b8a684"}, u("hideb1", "Locker (hide)", "", {"reach": 1.1}))
	p.put("bulb", 13.4, 22.6, 0, {"lc": "ffe8b8", "e": 1.1}, {"free": true})
	# break room
	p.put("counter", 18.0, 19.4, 0, {"on": "coffee"}, u("decaf", "Coffee", "Decaf. Of course it's decaf. This goes deeper than I thought."))
	p.put("sink", 19.0, 19.4)
	p.put("fridge", 20.0, 19.5, 0, {"c": "b8a684"}, u("bfridge", "Staff fridge", "Six lunches. All labeled \"NOT A SANDWICH\"."))
	p.put("table", 22.0, 23.6, 0, {"w": 2.0, "d": 1.0, "c": "b8a684"})
	p.put("chair", 21.4, 22.7, 0)
	p.put("chair", 22.6, 24.6, 180)
	p.put("poster", 24.4, 19.08, 0, {"c": "d8ccb0", "t": "HANG IN\nTHERE\n(OR DON'T)", "px": 0.15, "tc": "5a4a38"}, u("hangin", "Poster", "It's a kitten on a branch. The kitten's been redacted.", {"reach": 1.7}))
	p.put("vending", 26.2, 25.4, 270, {"t": "BEIGE", "c": "b8a684"}, u("beigevend", "Vending machine", "Crackers. Plain crackers. Diet plain crackers."))
	p.put("tube", 22.0, 23.0, 0, {"lc": "ffeccc", "e": 1.3}, {"free": true})
	# the machine
	p.put("gasmachine", 32.4, 21.4, 0, {}, u("gasmachine", "The machine", "", {"reach": 3.0}))
	p.put("valve", 28.6, 21.0, 90, {}, u("valve1", "Valve", "\"STRENGTH: FAINT / EGGY / ALIBI\"."))
	p.put("valve", 36.6, 21.0, 270)
	p.put("shelf", 28.2, 26.4, 90, {"of": "books", "n": 2}, u("gaslog", "Gas log", "\"LIGHTS OVER PLUNKETT HOUSE. RELEASED 40 LITERS. SHERIFF SATISFIED.\" Every single time. Dale was RIGHT. Dale was right because they MADE him right."))
	p.put("beigebox", 36.8, 27.8, 0, {"t": "SMELL,\nSPARE", "px": 0.11})
	p.put("notice", 35.4, 19.08, 0, {"t": "IF YOU CAN\nSMELL IT, IT'S\nWORKING", "w": 1.7, "h": 0.8, "px": 0.15}, {"free": true})
	p.put("tube", 32.4, 24.6, 0, {"lc": "d8f0b0", "e": 1.2}, {"free": true})
	# the reading room
	p.put("reportwall", 41.0, 19.4, 0, {}, u("reportwall", "Leather bound books", "TRUTHHOUND_88, VOLUMES 1 TO 212. In gold. They're in GOLD."))
	p.put("reportwall", 46.4, 19.4, 0)
	p.put("armchair", 42.0, 23.6, 40, {"c": "7a3a30"})
	p.put("armchair", 46.0, 23.6, 320, {"c": "7a3a30"})
	p.put("rug", 44.0, 24.4, 0, {"w": 5.0, "d": 3.4, "c": "8a4a3a"})
	p.put("coffee", 44.0, 24.4, 0)
	p.put("lamp", 40.4, 22.8, 0)
	p.put("lamp", 47.8, 22.8, 0)
	p.put("stairs_up", 48.6, 27.6, 0, {}, u("bunkerup", "Way out", "", {"reach": 1.7}))
	p.put("picture", 49.94, 23.0, 270, {"w": 0.9, "c": "c8b080"}, u("trufflepic", "Framed drawing", "It's my drawing of the mothership. From report 31. They FRAMED it.", {"free": true}))
	p.put("bulb", 44.0, 25.0, 0, {"lc": "ffd8a0", "e": 1.3, "r": 8.0}, {"free": true})
	for x: float in [14.0, 24.0, 34.0, 43.0]:
		p.put("tube", x, 17.4, 0, {"lc": "ffeccc", "e": 1.0, "r": 6.0}, {"free": true})
	p.put("locker", 18.6, 16.5, 0, {"c": "b8a684"}, u("hideb2", "Locker (hide)", "", {"reach": 1.1}))
	p.put("locker", 30.4, 16.5, 0, {"c": "b8a684"}, u("hideb3", "Locker (hide)", "", {"reach": 1.1}))
	p.put("locker", 37.4, 16.5, 0, {"c": "b8a684"}, u("hideb4", "Locker (hide)", "", {"reach": 1.1}))
	p.put("cooler", 24.4, 16.5, 0)
	p.put("notice", 34.0, 16.08, 0, {"t": "WALK. DON'T\nBE INTERESTING.", "w": 1.9, "h": 0.6, "px": 0.15}, u("walknotice", "Notice", "\"Walk. Don't be interesting.\"", {"reach": 1.5}))
	p.spots = {"landing": Vector3(8.6, 0, 18.6), "reception": Vector3(15.4, 0, 11.4), "corridor": Vector3(12.0, 0, 17.6), "cloak": Vector3(13.4, 0, 23.4), "gas": Vector3(32.4, 0, 24.0), "reading": Vector3(43.6, 0, 26.2), "denial": Vector3(27.4, 0, 14.6), "vent": Vector3(30.0, 0, 26.0)}

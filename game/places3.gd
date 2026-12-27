class_name Places3
## The Moon: a rest stop on the far side, and a stage set on the near side. Laid out like places.gd.

const DUST := Color("8b8992")


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func moon(p: Place) -> void:
	p.size_up("moon", 84, 60, DUST, 12)
	p.sky = false
	p.glow = 0.5
	p.tint = Color("8a94b0")
	p.tune = "moon"
	p.ground(2, 3, 26, 18, Color("56565f"), 7)
	p.ground(28, 18, 26, 8, Color("56565f"), 7)
	p.ground(54, 21, 24, 5, Color("56565f"), 7)
	for i in 5:
		p.put("zebra", 6.2 + i * 4.4, 8.0, 0, {"w": 0.12, "c": "c8c4b4"}, {"free": true, "s": 1.0})
	p.put("stars", 0, 0, 0, {}, {"free": true})
	# somebody left it running
	p.put("earth", 16.0, -7.5, 0, {}, {"free": true, "y": 4.6})
	p.put("notice", 16.0, 1.2, 0, {"post": 1, "t": "VIEW\n(IT'S JUST\nEARTH)", "w": 1.9, "h": 1.0, "px": 0.2}, u("viewsign", "Viewpoint", "\"VIEW. IT'S JUST EARTH.\" Three stars. \"Smaller than in the pictures.\"", {"reach": 1.9}))
	p.put("binoculars", 18.6, 1.6, 180, {}, u("moonscope", "Pay binoculars", "I can see the whole world from here. I can see Ohio. ...I can see Mrs. Hendershot. She's waving."))
	# the car park
	p.put("hatchback", 8.4, 8.6, 0, {"t": "GLORNA 1"}, u("mooncar", "Glorna's saucer", "", {"reach": 2.6}))
	p.put("hatchback", 17.2, 8.6, 20, {"c": "7a9ac4", "t": "4 KIDZ"}, u("mooncar2", "Family saucer", "\"GOO GIRL ON BOARD.\" There's a juice box on the roof. From the DRIVE here."))
	p.put("hatchback", 21.8, 8.6, 340, {"c": "a0a0a8", "t": "N0T-1"}, u("mooncar3", "Beige saucer", "Beige. Parked properly. They're here too?"))
	p.put("hatchback", 6.4, 16.6, 90, {"c": "8ac08a"})
	Places.lampposts(p, 12.6, [4.0, 14.0, 24.4])
	p.put("bin", 25.6, 14.0, 0, {}, u("moonbin", "Trash can", "Napkins, a juice box, and a ham sandwich from 1969. It's still good. Nothing goes off up here."))
	p.put("pylon", 30.0, 17.6, 0, {}, u("moonwaysign", "Moonway Services", "A rest stop. The Moon's a rest stop. A quarter of a million miles of mystery, and it's got a VENDING machine.", {"reach": 1.8}))
	_shop(p)
	# the pumps
	for i in 2:
		p.put("moonpump", 38.0 + i * 5.0, 21.6, 0, {}, u("moonpump%s" % ["", "2"][i], "Gas pump", "Out of order. The note says \"SINCE THURSDAY\". It doesn't say which.", {"reach": 1.6}))
	_lost(p)
	_near(p)
	p.spots = {"parking": Vector3(11.4, 0, 11.0), "shop": Vector3(38.6, 0, 13.4), "pumps": Vector3(39.0, 0, 23.4), "lost": Vector3(62.4, 0, 18.4), "gate": Vector3(23.0, 0, 35.2), "lander": Vector3(45.0, 0, 46.4), "switch": Vector3(75.0, 0, 48.4)}


## Snacks, souvenirs, and the man they left behind.
static func _shop(p: Place) -> void:
	p.house("moonshop", 32, 4, 20, 12, {"c": "a8aab8", "p": 10, "roof": "flat", "rc": "6a6a7a"})
	p.room("moonshop", "Moonway Services", 32, 4, 13, 12, Color("b8b0a0"), 5, Color("6a7aa0"), 8)
	p.room("moonshop", "Restrooms", 45, 4, 7, 12, Color("98a8b0"), 14, Color("a8c0c8"), 14)
	p.door(38, 16, 0, {"style": "ship", "id": "moonshopdoor", "name": "Moonway Services"})
	p.door(39, 16, 0, {"style": "ship"})
	p.window(33, 16, 0, 4)
	p.window(41, 16, 0, 3)
	p.door(45, 12, 1, {"id": "moonloo", "name": "Restrooms", "c": "5a7a9a"})
	p.put("board", 39.0, 16.1, 0, {"t": "MOONWAY SERVICES", "w": 6.8, "c": "2a3a7a", "tc": "fff0a0", "glow": "c8d4ff"}, {"free": true})
	p.put("bar", 38.0, 6.6, 0, {"w": 5.0, "c": "6a5a8a"})
	p.put("poster", 34.4, 4.08, 0, {"c": "e8d8a8", "t": "TODAY'S\nSPECIAL:\nTHURSDAY", "px": 0.16}, u("moonspecial", "Specials board", "\"TODAY'S SPECIAL: THURSDAY.\" It's been Thursday since 1972.", {"reach": 1.8}))
	p.put("poster", 42.4, 4.08, 0, {"c": "2a3a6a", "t": "WISH YOU\nWERE\nHEAVIER", "px": 0.17, "tc": "f0e8c8"}, u("moonposter", "Tourist poster", "\"THE MOON. WISH YOU WERE HEAVIER.\"", {"reach": 1.8}))
	p.put("cheese", 34.0, 10.6, 90, {}, u("mooncheese", "Cheese counter", "\"GENUINE MOON CHEESE.\" So it ISN'T made of cheese. It just sells it. I've got seventeen blog posts to take down."))
	p.put("shoprack", 33.0, 13.4, 90, {}, u("moongifts", "Tiny moons", "Tiny moons. \"MADE IN OHIO.\""))
	p.put("shoprack", 44.3, 13.8, 270)
	p.put("table", 37.0, 11.0, 0, {"w": 1.2, "d": 1.0})
	p.put("chair", 36.0, 11.0, 90)
	p.put("table", 41.6, 11.0, 0, {"w": 1.2, "d": 1.0})
	p.put("chair", 42.6, 11.0, 270)
	p.put("vending", 44.2, 7.0, 270, {"t": "SPACE\nFOOD", "c": "5a5a8a"}, u("spacefood", "Vending machine", "Dried ice cream. Dried soup. Dried water. \"JUST ADD WATER.\"", {"reach": 1.5}))
	p.put("picture", 32.06, 8.0, 90, {"w": 1.0, "c": "e8e4d8"}, u("guestbook", "Framed guestbook", "\"July 1969. Two stars. No atmosphere.\" Oh, that's good.", {"free": true, "reach": 1.8}))
	p.put("tube", 38.5, 9.0, 0, {"lc": "f0ecff", "e": 1.4}, {"free": true})
	p.put("tube", 38.5, 13.5, 0, {"lc": "f0ecff", "e": 1.2}, {"free": true})
	for i in 3:
		p.put("cubicledoor", 46.6 + i * 1.9, 4.6, 0, {"t": ["HUMANS", "VLEEM", "OTHER"][i], "c": ["8aa8c8", "a08ac8", "c8a88a"][i]}, u("moonloo%d" % i, ["Humans", "Vleem", "Other"][i], ["Occupied. Since when? The dust on that handle's older than me.", "\"PLEASE REMOVE ALL EYES BEFORE USE.\"", "Something in there just said \"one minute\" in four voices. I'll hold it."][i], {"reach": 1.5}))
	p.put("sink", 47.0, 14.6, 180)
	p.put("sink", 49.4, 14.6, 180, {}, u("moonsink", "Sink", "I washed my hands. The water went up. I've washed my face."))
	p.put("tube", 48.5, 9.5, 0, {"lc": "e0f4ff", "e": 1.2}, {"free": true})


## Everything anybody ever lost.
static func _lost(p: Place) -> void:
	p.house("lost", 56, 3, 22, 18, {"c": "8a8a7a", "p": 10, "roof": "flat", "rc": "6a6a5a"})
	p.room("lost", "Lost property", 56, 3, 22, 18, Color("7a7870"), 13, Color("8a8878"), 10)
	p.door(62, 21, 0, {"id": "lostdoor", "name": "Lost property", "c": "c8a040"})
	p.door(63, 21, 0, {"c": "c8a040"})
	p.window(67, 21, 0, 4)
	p.put("board", 64.0, 21.1, 0, {"t": "LOST PROPERTY (EARTH)", "w": 7.6, "c": "5a4a2a", "tc": "fff0c0", "glow": "ffe0a0"}, {"free": true})
	p.put("sockpile", 72.6, 8.4, 0, {}, u("sockpile", "Mount Sock", "Every odd sock in the world. I can see fourteen of mine. They're having a reunion.", {"reach": 2.4}))
	p.put("heap", 59.4, 6.4, 0, {"of": "pens"}, u("penheap", "Pens", "Pens. All of them. Every pen I ever lent anybody. ...There's Kiran's name on most of these. I took these from Kiran.", {"reach": 1.7}))
	p.put("heap", 63.2, 6.0, 0, {"of": "umbrellas"}, u("umbrellaheap", "Umbrellas", "Umbrellas. Nobody's ever lost one. They were collected.", {"reach": 1.7}))
	p.put("heap", 66.8, 6.4, 0, {"of": "remotes"}, u("remoteheap", "Remote controls", "It wasn't behind the cushion. It was NEVER behind the cushion.", {"reach": 1.7}))
	p.put("heap", 59.0, 12.4, 90, {"of": "lids"}, u("lidheap", "Tupperware lids", "Tupperware lids. No boxes. Just lids. Mother must NEVER know about this place. She'd move in.", {"reach": 1.8}))
	p.put("heap", 70.4, 14.0, 0, {"of": "keys"}, u("keyheap", "Keys", "Forty thousand keys. And a sign: \"PUMP KEY NOT IN HERE, WE CHECKED\".", {"reach": 1.7}))
	p.put("shelf", 58.0, 3.6, 0, {"of": "boxes", "n": 1})
	p.put("shelf", 60.4, 3.6, 0, {"of": "boxes", "n": 2}, u("lostshelf", "Labeled boxes", "\"TRAINS OF THOUGHT.\" \"FIVE MINUTES (ASSORTED).\" \"THE 1990S.\"", {"reach": 1.8}))
	p.put("partycrate", 76.4, 13.0, 270, {"t": "BALLOONS\nx 400\nHOLD: N.P."}, u("npcrate", "Crate", "\"BALLOONS, 400. HOLD FOR N.P. DO NOT LET HIM SEE THIS CRATE.\" ...Who?", {"reach": 1.9}))
	p.put("filing", 77.4, 17.0, 270, {}, u("lostforms", "Claim forms", "\"Describe your sock.\" There's a box for how it made me feel.", {"reach": 1.5}))
	for x: float in [61.0, 67.0, 73.0]:
		p.put("tube", x, 9.0, 0, {"lc": "fff0d0", "e": 1.3}, {"free": true})
		p.put("tube", x, 16.0, 0, {"lc": "fff0d0", "e": 1.1}, {"free": true})


## What you see from down there. Most of it is plywood.
static func _near(p: Place) -> void:
	for i in 24:
		var x := 1.8 + i * 3.6
		if x < 19.0 or x > 27.0:
			p.put("ridge", x, 30.4 + sin(i * 1.7) * 0.4, 0, {"n": i % 7})
	p.put("ridge", 18.0, 30.4, 0, {"n": 2})
	p.put("ridge", 28.0, 30.4, 0, {"n": 5})
	p.house("hut", 21, 28, 4, 5, {"c": "9a9080", "p": 9, "roof": "flat", "rc": "6a6458"})
	p.room("hut", "Staff only", 21, 28, 4, 5, Color("7a766a"), 13, Color("b0a890"), 0)
	p.door(22, 28, 0, {"id": "staffin", "name": "Staff only", "c": "a83a32", "lock": "\"NEAR SIDE. STAFF ONLY. KEEP IT LOOKING EMPTY.\""})
	p.door(22, 33, 0, {"id": "staffout", "name": "Near side", "c": "a83a32"})
	p.put("bulb", 23.0, 30.4, 0, {"lc": "ffe8b8", "e": 1.0}, {"free": true})
	p.put("dustbag", 24.3, 28.8, 0, {}, u("dustbags", "Dust", "\"MOON DUST, GRAY, 40 LB.\" They bring it in.", {"reach": 1.4}))
	p.put("notice", 26.6, 33.8, 0, {"post": 1, "t": "RED LIGHT:\nEARTH LOOKING.\nBE A ROCK.", "w": 2.0, "h": 1.0, "px": 0.19}, u("redsign", "Notice", "\"RED LIGHT: EARTH LOOKING. BE A ROCK.\" I've been training for this. I've been a rock since 1998.", {"reach": 1.9}))
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	for q: Array in [[8, 40, 2.4], [16, 50, 3.0], [31, 40, 1.6], [36, 53, 2.6], [54, 38, 2.2], [60, 53, 2.8], [66, 41, 1.7], [12, 36.6, 1.2], [79, 40, 1.5], [26, 46, 1.4], [4, 24.6, 1.6], [12, 25, 1.0], [80, 26, 1.4], [70, 28, 1.0], [48, 28, 1.0]]:
		p.put("crater", q[0], q[1], 0, {"r": q[2]}, {"free": true})
	for i in 26:
		p.put("moonrock", rng.randf_range(2, 82), rng.randf_range(51, 59), rng.randf() * 360, {"n": i % 5, "s": rng.randf_range(0.7, 1.3)})
	for q: Array in [[29.4, 38.0], [40.6, 38.6], [50.0, 45.6], [57.6, 41.0], [64.4, 47.0], [70.6, 40.6]]:
		p.put("flat", q[0], q[1], 0, {}, u("flat%d" % int(q[0]), "Crater", ["It's plywood. The craters are plywood.", "Painted on. There's a signature. \"D. Vleem, scenic department.\"", "Propped up with a sandbag. A moonbag."][int(q[0]) % 3], {"reach": 1.7}))
	p.put("lander", 45.0, 42.0, 0, {}, u("lander", "Lunar lander", "It's real. The landing was real. They landed on a real FAKE moon. ...There's a clamp on it.", {"reach": 2.6}))
	p.put("flagpole", 49.4, 41.6, 0, {"t": "THIS SIDE\nUP"}, u("moonflag", "Flag", "\"THIS SIDE UP.\"", {"reach": 1.7}))
	p.put("rover", 38.4, 46.6, 20, {}, u("rover", "Moon buggy", "Three parking tickets. All from Kevin.", {"reach": 2.0}))
	p.put("footprints", 46.6, 47.4, 20, {}, {"free": true})
	p.put("footprints", 48.2, 48.4, 340, {}, u("smallstep", "Footprints", "One small step. And another one next to it. In slippers.", {"free": true, "reach": 1.9}))
	p.put("golfballs", 34.0, 43.0, 0, {}, u("moongolf", "Golf balls", "Somebody's been practicing. For fifty years."))
	p.put("bigswitch", 75.0, 45.8, 0, {}, u("bigswitch", "The switch", "FULL. HALF. CRESCENT. OFF. All this time, it's been Kevin.", {"reach": 1.9}))
	p.put("dustbag", 72.6, 45.8, 10)


# ================================================================ Pudding Plaza

const SHOPWALL := Color("c8b8a8")


static func mall(p: Place) -> void:
	p.size_up("mall", 84, 52, Color("0c0b0d"), 0)
	p.sky = false
	p.tint = Color("d0c0c8")
	p.glow = 0.5
	p.tune = "mall"
	p.house("mall", 3, 3, 78, 46, {"roof": "none", "c": "2a2228", "p": 0})
	p.room("mall", "Pudding Plaza", 4, 20, 76, 14, Color("b8a49a"), 14, SHOPWALL, 0)
	p.room("mall", "Lids & Lords", 4, 5, 14, 15, Color("6a3a34"), 4, Color("5a3a2a"), 17)
	p.room("mall", "Circuit Hut", 18, 5, 12, 15, Color("8a8a90"), 5, Color("7a8a9a"), 0)
	p.room("mall", "Food court", 30, 5, 22, 15, Color("c8a07a"), 5, Color("d88a6a"), 8)
	p.room("mall", "Quarter Life", 52, 5, 16, 15, Color("2a2448"), 4, Color("3a2a5a"), 0)
	p.room("mall", "Glamour Zone", 68, 5, 12, 15, Color("b890a8"), 4, Color("d8a0b8"), 8)
	p.room("mall", "Santa's Grotto", 4, 34, 15, 14, Color("e4e8ec"), 13, Color("4a6a5a"), 17)
	p.room("mall", "Mattress Prince", 19, 34, 14, 14, Color("5a6a4a"), 4, Color("9aa88a"), 8)
	p.room("mall", "Entrance", 35, 34, 12, 14, Color("a8948a"), 14, SHOPWALL, 0)
	p.room("mall", "Security", 49, 34, 10, 14, Color("7a7a80"), 13, Color("8a94a0"), 0)
	p.room("mall", "Everything's $1.50", 59, 34, 21, 14, Color("d0c8b0"), 5, Color("e8d890"), 8)
	p.gap(9, 20, 0, 4)
	p.gap(22, 20, 0, 4)
	p.gap(32, 20, 0, 18)
	p.gap(57, 20, 0, 5)
	p.gap(9, 34, 0, 4)
	p.gap(38, 34, 0, 6)
	p.gap(66, 34, 0, 5)
	p.door(73, 20, 0, {"id": "glamdoor", "name": "Glamour Zone", "c": "d86a9a"})
	p.door(53, 34, 0, {"id": "secdoor", "name": "Security", "c": "5a6a7a"})
	p.door(25, 34, 0, {"id": "princedoor", "name": "Mattress Prince", "c": "4a6a3a", "lock": "\"MATTRESS PRINCE. CLOSED BY ORDER OF THE KING.\" There's a THIRD one. It goes all the way down."})
	for q: Array in [[11.0, 20.1, "LIDS & LORDS", "4a2a1e", "ffe0a0"], [24.0, 20.1, "CIRCUIT HUT", "2a4a7a", "d8f0ff"], [41.0, 20.1, "FOOD COURT", "a84a2a", "fff0c0"], [59.5, 20.1, "QUARTER LIFE", "3a1a6a", "8affe0"], [73.5, 20.1, "GLAMOUR ZONE", "a83a6a", "ffe0f0"]]:
		p.put("board", q[0], q[1], 0, {"t": q[2], "w": 6.0, "c": q[3], "tc": q[4], "glow": q[4]}, {"free": true})
	_concourse(p)
	_hats(p)
	_hut(p)
	_food(p)
	_arcade(p)
	_glamour(p)
	_south(p)
	p.spots = {"bus": Vector3(41.0, 0, 45.6), "fountain": Vector3(41.0, 0, 31.0), "hats": Vector3(11.0, 0, 16.0), "queue": Vector3(24.0, 0, 16.4), "food": Vector3(41.0, 0, 16.6), "arcade": Vector3(59.6, 0, 15.0), "santa": Vector3(11.4, 0, 42.4), "photo": Vector3(74.0, 0, 16.0), "guard": Vector3(54.0, 0, 42.0)}


static func _concourse(p: Place) -> void:
	p.put("mallfountain", 41.0, 26.6, 0, {}, u("mallfountain", "Fountain", "Four hundred dollars in wishes. I can see mine from here. It's the button.", {"reach": 2.8}))
	p.put("escalator", 27.6, 27.0, 0, {}, u("escalator", "Escalator", "\"UP.\" It goes up to a wall. There IS no upstairs. It's been running since 1991.", {"reach": 2.4}))
	p.put("directory", 34.4, 21.2, 0, {}, u("malldirectory", "Map", "\"YOU ARE HERE (SORRY).\" Forty two stores. Thirty six of them say \"COMING SOON\".", {"reach": 1.6}))
	p.put("kiosk", 50.4, 27.4, 0, {"t": "PAGER CASES"}, u("pagerkiosk", "Kiosk", "Pager cases. For pagers. \"NEW THIS SEASON.\" WHICH season?", {"reach": 1.6}))
	p.put("kiosk", 60.6, 27.4, 0, {"t": "YOUR NAME ON RICE", "c": "4a7a6a"}, u("ricekiosk", "Kiosk", "\"YOUR NAME ON A GRAIN OF RICE.\" They've got Norbert. They've got a whole BAG of Norberts.", {"reach": 1.6}))
	p.put("kiddieride", 47.0, 22.2, 0, {}, u("kiddieride", "Small saucer", "Twenty five cents. I'm over the height limit. I've been over the height limit since I was six.", {"reach": 1.7}))
	p.put("segway", 53.0, 31.0, 40, {}, u("segway", "Security vehicle", "\"MALL ONE.\" Four miles an hour. Nobody's ever got away. Nobody's ever tried."))
	for q: Array in [[8.0, 31.6], [20.0, 23.0], [33.0, 31.8], [56.0, 23.0], [66.0, 31.8], [77.6, 23.4], [77.6, 31.8]]:
		p.put("deadplant", q[0], q[1], 0, {}, u("deadplant%d" % int(q[0]), "Plant", ["It's dead. Somebody's still paying to have it watered.", "There's a tag. \"PLASTIC. DO NOT WATER.\" It's dead anyway."][int(q[0]) % 2]))
	for q: Array in [[14.0, 24.6], [14.0, 29.4], [66.0, 25.0], [72.0, 29.4]]:
		p.put("bench", q[0], q[1], 0)
	p.put("bin", 46.8, 31.6)
	for x: float in [10.0, 22.0, 34.0, 46.0, 58.0, 70.0]:
		p.put("tube", x, 27.0, 0, {"lc": "ffe8dc", "e": 1.3, "r": 8.0}, {"free": true})


static func _hats(p: Place) -> void:
	for i in 3:
		p.put("hatwall", 6.4 + i * 3.9, 5.5, 0, {"n": i * 2}, u("hatwall%d" % i, "Hats", ["Fedoras. Hundreds. I can hear them. They're saying \"m'lady\".", "Homburgs. Porkpies. A bowler. I've gone all warm.", "Every hat I've ever drawn in a margin. This is what heaven's like. It smells like felt."][i], {"reach": 1.8}))
	p.put("hatstand", 7.0, 10.6, 0, {"c": "7a6a58", "wide": 1}, u("widehat", "Hat on a pillow", "\"THE FEDORA. Brim: 2 3/4 inches.\" It's bigger than mine. It's a LOT bigger than mine."))
	p.put("hatstand", 14.6, 10.6, 0, {"c": "8a2f36"})
	p.put("hatscale", 11.0, 9.4, 0, {}, u("hatscale", "Brim scale", "Brass. Swiss. It knows what you are.", {"reach": 1.7}))
	p.put("bar", 6.6, 14.4, 90, {"w": 3.0, "c": "4a2a1e", "till": 0})
	p.put("shelf", 4.5, 11.0, 90, {"of": "books", "n": 1}, u("hatbook", "Sales ledger", "Every hat sold since 1961. In fountain pen."))
	p.put("rug", 11.0, 13.6, 0, {"w": 5.0, "d": 3.0, "c": "8a6a3a"})
	p.put("bulb", 11.0, 12.0, 0, {"lc": "ffdca0", "e": 1.5, "r": 8.0}, {"free": true})


static func _hut(p: Place) -> void:
	p.put("shutter", 24.0, 7.2, 0, {"w": 9.0, "t": "BACK IN\n5 MINUTES"}, u("hutshutter", "Shutter", "\"BACK IN 5 MINUTES.\" There's twenty four years of dust on that sign.", {"reach": 1.9}))
	for i in 3:
		p.put("ropeline", 21.4 + i * 2.1, 10.2, 0)
		p.put("ropeline", 21.4 + i * 2.1, 12.8, 0)
	p.put("chair", 24.6, 11.4, 0, {})
	p.put("solder", 25.8, 11.5, 0, {}, u("dadcooler", "Cooler", "A thermos. A blanket. Six hundred crosswords, finished."))
	p.put("tube", 24.0, 13.0, 0, {"lc": "dce8ff", "e": 1.2}, {"free": true})


static func _food(p: Place) -> void:
	p.put("stall", 35.0, 7.6, 0, {"t": "TENDER IS THE NIGHT", "c": "a83a2a"}, u("tenderstall", "Tender Is The Night", "Chicken tenders. Four sauces. I'm having a feeling."))
	p.put("stall", 46.0, 7.6, 0, {"t": "NUGGET NATION", "c": "c8982a"}, u("nuggetstall", "Nugget Nation", "\"NUGGETS. THE ONLY SHAPE.\" That's fighting talk."))
	p.put("beigebox", 40.6, 6.0, 0, {"t": "FROZEN\nTENDERS", "px": 0.1}, u("tenderbox", "Delivery box", "One box. One label. \"SPLIT EVENLY.\"", {"reach": 1.7}))
	for q: Array in [[34.0, 13.0], [38.4, 15.4], [43.0, 12.8], [47.6, 15.4]]:
		p.put("table", q[0], q[1], 0, {"w": 1.1, "d": 1.1, "c": "d8d0c0"})
		p.put("chair", q[0] - 1.0, q[1], 90)
		p.put("chair", q[0] + 1.0, q[1], 270)
	p.put("poster", 50.4, 5.08, 0, {"c": "f0e0a0", "t": "THERE ARE\nNO OTHER\nFOODS", "px": 0.16}, u("foodposter", "Poster", "\"THERE ARE NO OTHER FOODS.\" Finally. Honest advertising.", {"reach": 1.8}))
	p.put("tube", 35.0, 11.0, 0, {"lc": "ffe0b8", "e": 1.4}, {"free": true})
	p.put("tube", 46.0, 11.0, 0, {"lc": "ffe0b8", "e": 1.4}, {"free": true})


static func _arcade(p: Place) -> void:
	var names := ["GNOME INVADERS", "SPACE RACCOON", "TAX RETURN 2", "LAWN HERO", "PIGEON FIGHTER"]
	for i in 5:
		p.put("arcade", 54.0 + i * 1.6, 5.9, 0, {"t": names[i], "c": ["3a7a4a", "3a3a7a", "7a3a4a", "4a6a2a", "6a4a7a"][i]}, u("cab%d" % i, names[i].capitalize(), ["", "High score: MOM.", "High score: MOM. Bonus level: MOM.", "High score: MOM. She got the stripes.", "High score: MOM. Second: also Mom."][i], {"reach": 1.4}))
	p.put("claw", 63.6, 6.0, 0, {}, u("claw", "Grabduction", "", {"reach": 1.5}))
	p.put("claw", 65.2, 6.0, 0, {"c": "4a8ac8"})
	p.put("prizes", 64.6, 11.2, 0, {}, u("prizes", "Prize counter", "One comb: sixty five tickets. One radio: nine million tickets. Somebody's reserved the disco lights.", {"reach": 1.9}))
	for i in 3:
		p.put("arcade", 52.7, 9.0 + i * 1.7, 90, {"c": "5a2a6a", "t": "OUT OF ORDER", "still": true})
	p.put("bulb", 57.0, 9.0, 0, {"lc": "a08aff", "e": 1.4, "r": 7.0}, {"free": true})
	p.put("bulb", 63.0, 14.0, 0, {"lc": "ff8ad0", "e": 1.2, "r": 7.0}, {"free": true})


static func _glamour(p: Place) -> void:
	p.put("camerastand", 74.0, 12.4, 180, {}, u("glamcam", "Camera", "\"ONE SITTING. NINE POSES. NO REFUNDS.\" I did this once. Mother has the mug."))
	p.put("riser", 74.0, 7.6, 0)
	p.put("picture", 70.0, 5.06, 0, {"w": 1.1, "c": "e8c0d0"}, u("glampic", "Framed portrait", "It's Mom. 1989. Soft focus. Laser background. She's holding a bowling ball like a baby.", {"free": true, "reach": 1.9}))
	p.put("picture", 78.2, 5.06, 0, {"w": 1.1, "c": "c0d0e8"}, u("glampic2", "Framed portrait", "The Sheriff. Shirt open. Chin on fist. I've got leverage.", {"free": true, "reach": 1.9}))
	p.put("couch", 78.6, 11.0, 270, {"c": "c86a8a"})
	p.put("bulb", 74.0, 9.6, 0, {"lc": "ffd0e4", "e": 1.6, "r": 7.0}, {"free": true})


static func _south(p: Place) -> void:
	# he never left
	p.put("santachair", 11.4, 36.2, 0, {}, u("santachair", "Santa's chair", "Velvet. Load tested. There's a groove.", {"reach": 1.6}))
	p.put("xmas", 6.2, 36.4, 0, {}, u("xmastree", "Christmas tree", "\"MERRY CHRISTMAS 1993.\" The lights are still on. The electric company must LOVE this place."))
	p.put("xmas", 16.6, 36.4, 0)
	p.put("gifts", 8.4, 36.2, 0, {}, u("santagifts", "Presents", "I shook one. Something in there shook back."))
	p.put("gifts", 14.4, 36.0, 0)
	p.put("candyfence", 6.0, 40.0, 0)
	p.put("candyfence", 17.0, 40.0, 0)
	p.put("camerastand", 11.4, 41.0, 180, {}, u("santacam", "Camera", "", {"reach": 1.4}))
	p.put("sign", 15.0, 42.6, 0, {"t": "YOU MUST BE\nTHIS SAD\nTO SIT", "w": 1.4, "h": 1.0, "px": 0.18, "y": 0.8}, u("santasign", "Sign", "\"YOU MUST BE THIS SAD TO SIT.\" I'm tall enough for that ride."))
	p.put("bulb", 11.4, 38.6, 0, {"lc": "ffd0a0", "e": 1.6, "r": 8.0}, {"free": true})
	# the prince
	for i in 3:
		p.put("showbed", 21.4 + i * 3.6, 36.6, 0, {"c": "9ab88a", "price": "FREE"})
	# the way in
	p.put("busstop", 44.8, 45.6, 270, {}, u("mallbus", "Way out", "", {"reach": 2.2}))
	p.put("vending", 35.6, 37.0, 90, {"t": "GUM", "c": "8a4a6a"}, u("gumvend", "Vending machine", "Gum. Used."))
	p.put("tube", 41.0, 41.0, 0, {"lc": "ffe8dc", "e": 1.3}, {"free": true})
	# security, such as it is
	p.put("monitors", 56.6, 34.7, 0, {}, u("mallmonitors", "Security screens", "Seven cameras. Seven pictures of nobody. In one of them, nobody's waving.", {"reach": 1.9}))
	p.put("desk", 56.8, 39.0, 0, {"c": "5a5a60"})
	p.put("filing", 50.0, 37.0, 90, {}, u("mallfiling", "Filing cabinet", "\"BANNED.\" There's one file. It's a pigeon."))
	p.put("tube", 54.0, 41.0, 0, {"lc": "e8f0ff", "e": 1.2}, {"free": true})
	# everything is a dollar fifty
	for r in 3:
		for i in 4:
			p.put("shelf", 62.0 + i * 4.4, 35.4 + r * 4.2, 0, {"of": ["boxes", "books"][(i + r) % 2], "n": i + r}, u("dollar%d%d" % [r, i], "Shelf", ["Left handed spoons. One dollar fifty.", "Birthday candles. The shelf's nearly empty. Thirty four packs gone. All on one receipt.", "Glow in the dark tape. Invisible tape. Glow in the dark invisible tape.", "A clock with the numbers in the wrong order. It's right three times a day.", "Dehydrated umbrellas."][(i + r * 4) % 5], {"reach": 1.4}))
	p.put("bar", 77.0, 44.6, 90, {"w": 2.6, "c": "c8a83a", "till": 0})
	for x: float in [64.0, 73.0]:
		p.put("tube", x, 41.0, 0, {"lc": "fff4d8", "e": 1.4}, {"free": true})

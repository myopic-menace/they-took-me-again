class_name UpPlaces
extends RefCounted
## Upper Pudding, the other half of town. A high street along the top, then the park and Oodlemart, then the road out.
## The lot at x 4 to 16, z 8 to 16 is the comic shop's, and what's on it is built in its own file.

const GRASS := Color("5a7a40")
const WALK := Places.WALK
const ROAD := Places.ROAD
const W := 116
const D := 70
const AISLES := ["BREAD.\nAND NEARLY", "CANS,\nMOSTLY", "KITCHENS", "PAPER.\nALSO GLUE", "FEET,\nAND HEALTH", "GARDENS", "TOYS.\nDON'T", "CARS\nAND STOOLS", "ELECTRIC"]
const NUMBERS := [1, 2, 3, 4, 5, 6, 7, 8, 10] # yes


static var says := {} # what has more than one thing to say about it


static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary:
	if look is Array: says[id] = look
	var d := {"id": id, "name": name_, "look": look[0] if look is Array else look}
	d.merge(more)
	return d


## Where the aisle's sign hangs, and the end he shops at.
static func aisle_x(i: int) -> float: return 47.4 + i * 2.6


static func build(p: Place) -> void:
	p.size_up("up_town", W, D, GRASS, 6)
	p.tune = "town"
	p.ground(0, 16, W, 10, WALK, 13)
	p.ground(0, 20, W, 4, ROAD, 7)
	p.ground(35, 24, 8, 36, WALK, 13)
	p.ground(37, 24, 4, 34, ROAD, 7)
	p.ground(0, 56, W, 8, WALK, 13)
	p.ground(0, 58, W, 4, ROAD, 7)
	for z: float in [22.0, 60.0]:
		for i in range(2, W, 6): p.put("zebra", i + 1.0, z, 90, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	p.put("zebra", 34.0, 22.0, 0)
	p.put("zebra", 44.0, 60.0, 0)
	for q: Array in [[3.0, 18.4], [18.4, 18.4], [31.0, 18.4], [46.0, 18.4], [64.4, 18.4], [78.0, 18.4], [92.6, 18.4], [112.0, 18.4], [4.0, 56.6], [22.0, 56.6], [34.0, 56.6], [84.0, 56.6], [100.0, 56.6], [113.0, 56.6]]: p.put("lamppost", q[0], q[1])
	p.put("up_way", 1.2, 25.2, 90, {}, u("up_out", "Back to Maple Street", "", {"reach": 2.0}))
	_barber(p)
	_bank(p)
	_bijou(p)
	_wash(p)
	_fire(p)
	_inn(p)
	_park(p)
	_oodle(p)
	_lot(p)
	_edges(p)
	p.spots = {"in": Vector3(3.0, 0, 24.8), "store": Vector3(60.5, 0, 47.4), "bus": Vector3(24.0, 0, 57.0), "fountain": Vector3(14.6, 0, 42.4), "inn": Vector3(102.6, 0, 17.2), "comics": Vector3(10.5, 0, 17.4), "lot": Vector3(66.0, 0, 52.0), "till": Vector3(60.4, 0, 43.4), "counter": Vector3(73.4, 0, 41.0)}
	NerdShop.build(p) # the comic shop, on its lot


static func _barber(p: Place) -> void:
	p.house("up_barber", 20, 7, 9, 9, {"c": "b06a5a", "p": 2, "rc": "5a4a48", "roof": "flat"})
	p.room("up_barber", "Lyle's", 20, 7, 9, 9, Color("d0c8b8"), 5, Color("9ab8b0"), 8)
	p.door(24, 16, 0, {"id": "up_d_barber", "name": "Lyle's", "c": "a83a3a"})
	p.window(21, 16, 0, 2)
	p.window(26, 16, 0, 2)
	p.put("board", 24.5, 16.1, 0, {"t": "LYLE'S. SIT DOWN.", "w": 5.0, "c": "2a3a5a", "tc": "ffe8c0", "glow": "ffe0b0"}, {"free": true})
	p.put("up_barber", 23.2, 16.5, 0, {}, u("up_pole", "Barber's pole", "It goes round and round and never gets anywhere. It's the most honest thing on the street."))
	p.put("up_mirror", 22.4, 7.4, 0, {}, u("up_mirror", "Mirrors", ["There's a mirror behind me, showing the mirror in front of me. There's a hundred of me in there. All of them need a trim. None of them are getting one.", "One of them blinked late. Ninth from the left."]))
	p.put("up_mirror", 26.0, 7.4, 0)
	p.put("up_chair", 22.4, 9.4, 0, {}, u("up_seat", "The chair", "It goes up and down with a pedal. I'm not getting in it. You go up, and you come down with layers."))
	p.put("up_chair", 26.0, 9.4, 0)
	for i in 3: p.put("chair", 21.0 + i * 0.9, 14.6, 180)
	p.put("coffee", 27.2, 13.4, 0, {}, u("up_mags", "Magazines", "\"MODERN HEAD.\" June, 1986. The crossword's done. Every answer's \"HAIR\". Two of them fit."))
	p.put("tube", 24.5, 11.5, 0, {}, {"free": true})


static func _bank(p: Place) -> void:
	p.house("up_bank", 33, 6, 12, 10, {"c": "c8c0ac", "p": 13, "rc": "7a7468", "roof": "flat"})
	p.room("up_bank", "First Pudding Savings", 33, 6, 12, 10, Color("b0a896"), 14, Color("a89478"), 17)
	p.door(38, 16, 0, {"id": "up_d_bank", "name": "First Pudding Savings", "c": "4a3a2a"})
	p.window(34, 16, 0, 2)
	p.window(42, 16, 0, 2)
	p.put("board", 38.5, 16.1, 0, {"t": "FIRST PUDDING SAVINGS", "w": 6.6, "c": "3a4a3a", "tc": "e8d08a", "px": 0.32, "glow": "ffe8b0"}, {"free": true})
	p.put("up_teller", 38.8, 9.6, 0, {"w": 7.0}, u("up_counter", "The counter", "Brass bars. So they've put the MONEY on the outside and the people in the cage. Think about it."))
	p.put("up_vault", 42.6, 6.4, 0, {}, u("up_vault", "The vault", ["It's a vault door. It's painted. It's painted on the wall.", "It's a very good painting of a vault. There's a painted fly on the painted handle. I tried to swat it. In front of people."]))
	p.put("plant", 34.0, 7.0)
	p.put("up_rope", 37.4, 12.6, 0)
	p.put("up_rope", 39.6, 12.6, 0, {}, u("up_queue", "The rope", "A rope, for the line. There's no line. There's never BEEN a line. I walked around it anyway. It's the law."))
	p.put("bench", 35.0, 14.4, 180)
	p.put("filing", 34.0, 9.8, 90)
	p.put("clock", 38.8, 6.1, 0, {}, {"free": true})
	p.put("tube", 36.0, 11.5, 0, {}, {"free": true})
	p.put("tube", 41.6, 11.5, 0, {}, {"free": true})


static func _bijou(p: Place) -> void:
	p.house("up_bijou", 48, 4, 15, 12, {"c": "8a4a50", "p": 2, "rc": "4a3a40", "roof": "flat"})
	p.room("up_bijou", "The Bijou", 48, 12, 15, 4, Color("7a2a38"), 4, Color("a8685a"), 8)
	p.room("up_bijou", "Screen One. Of One", 48, 4, 15, 8, Color("3a2430"), 4, Color("4a2a3a"), 8)
	p.door(55, 16, 0, {"id": "up_d_bijou", "name": "The Bijou", "c": "c8a050"})
	p.gap(54, 12, 0, 3)
	p.window(50, 16, 0, 3)
	p.window(58, 16, 0, 3)
	p.put("up_marquee", 55.5, 16.0, 0, {}, {"free": true})
	p.put("up_popcorn", 50.6, 12.8, 0, {}, u("up_corn", "Popcorn machine", ["Popcorn. It's from the first night. It's outlived two owners.", "I had one piece. It went \"crack\". That was a tooth. It's fine. It was a spare."]))
	p.put("poster", 60.4, 12.1, 0, {"c": "2a2a4a", "t": "ROW F.\nIT'S\nBEHIND\nYOU", "px": 0.15}, u("up_poster", "The poster", "\"You'll believe a man can sit in the WRONG SEAT.\" Two stars. One of the stars is a coffee ring.", {"free": true}))
	p.put("poster", 48.1, 14.2, 90, {"c": "4a1c2c", "t": "COMING\nSOON:\nTHE SAME\nAGAIN", "px": 0.15}, {"free": true})
	p.put("up_screen", 55.5, 4.1, 0, {}, u("up_film", "The film", ["It's in black and white. It's from 1961. The monster comes out from under Row F. Everybody in the film's in ROW E. It never comes up.", "This is the bit where he says, \"Is somebody sitting there?\" And the seat says \"YES.\" I've got goosebumps. I've brought my own.", "It's just a big foam slug with a man in it. He's in the credits. \"THE THING: Himself.\""], {"reach": 3.2}))
	for r in 3:
		for x: float in [50.6, 53.0, 58.0, 60.4]: p.put("pew", x, 7.4 + r * 1.3, 180, {}, {} if r != 1 or x != 58.0 else u("up_rowf", "Row F", "There's an E. There's a G. There's a gap in the middle, with a ROPE across it. I put my hand down the gap. ...It's gum. It's thirty years of gum."))
	p.put("tube", 55.5, 14.0, 0, {"lc": "ffd0a0"}, {"free": true})


static func _wash(p: Place) -> void:
	p.house("up_wash", 67, 6, 11, 10, {"c": "7aa0a8", "p": 9, "rc": "4a5a60", "roof": "flat"})
	p.room("up_wash", "Spin Doctor", 67, 6, 11, 10, Color("c8d0cc"), 5, Color("a8c4c0"), 0)
	p.door(72, 16, 0, {"id": "up_d_wash", "name": "Spin Doctor", "c": "3a6a78"})
	p.window(68, 16, 0, 3)
	p.window(74, 16, 0, 3)
	p.put("board", 72.5, 16.1, 0, {"t": "SPIN DOCTOR", "w": 5.0, "c": "e86a9a", "tc": "fff4e0", "glow": "ffd0e0"}, {"free": true})
	for i in 5: p.put("washer", 68.2 + i * 1.1, 6.5, 0, {}, {} if i != 2 else u("up_washer", "Machine three", ["It's been going since I came in. There's nobody's anything IN it.", "I put my ear on it. It's humming. It's humming the same tune as my boiler. They know each other."]))
	for i in 3: p.put("up_dryer", 74.6 + i * 1.0, 6.5, 0, {"on": i % 2}, {} if i != 1 else u("up_dryers", "The dryers", "Warm. Round. Full of one sock. I've stood next to a dryer for an hour before. I had NOWHERE to be."))
	p.put("table", 71.0, 11.2, 0, {"w": 2.4, "d": 1.0}, u("up_fold", "Folding table", "There's a fitted sheet on it. Folded. With corners. Two people had to KNOW each other to do that."))
	p.put("laundry", 76.6, 11.6, 0, {}, u("up_socks", "Lost socks", ["One bin. Four hundred socks. Four hundred left ones. I'm not saying anything. I'm WRITING IT DOWN.", "There's a motel key in with them. Red tag. \"11\". On the back it says \"CHECKOUT IS AT ELEVEN\". It's warm. It smells like somebody else's dream.", "I've put the key back. There's no motel in this county with that many rooms."]))
	for i in 3: p.put("chair", 68.4 + i * 0.9, 14.6, 180)
	p.put("vending", 77.4, 14.2, 270, {"t": "SOAP", "c": "5a8ab8"}, u("up_soap", "Soap machine", "It's a dollar for soap. It gave me a gumball. I washed my robe with a gumball. It smells amazing."))
	p.put("tube", 70.0, 11.0, 0, {}, {"free": true})
	p.put("tube", 75.4, 11.0, 0, {}, {"free": true})


static func _fire(p: Place) -> void:
	p.house("up_fire", 82, 6, 10, 10, {"c": "a83a30", "p": 2, "rc": "5a4440", "roof": "flat"})
	p.room("up_fire", "Volunteer Fire Department", 82, 6, 10, 10, Color("9a968c"), 13, Color("c8b8a0"), 9)
	p.gap(85, 16, 0, 4)
	p.window(90, 16, 0, 1)
	p.put("board", 87.0, 16.1, 0, {"t": "FIRE DEPT. (VOLUNTEER)", "w": 6.6, "c": "e8e0cc", "tc": "a83020", "px": 0.32, "glow": "ffd8b0"}, {"free": true})
	p.put("up_firebike", 87.0, 11.4, 20, {}, u("up_engine", "The fire engine", ["It's a bicycle. It's got a LADDER on it. It's got five rungs.", "There's a bucket on the back. \"SAND.\" She's drawn flames down the side. In crayon. It does look faster."]))
	p.put("up_pole", 83.6, 8.0, 0, {}, u("up_slide", "The pole", "It's a fireman's pole. The building's got one floor. She gets on a stool, and slides down to where she was."))
	p.put("bed", 90.6, 8.4, 0, {"c": "a83a30"})
	p.put("shelf", 87.0, 6.4, 0, {"of": "jars", "c": "8a3a30"}, u("up_hose", "Shelf", "Four hundred feet of garden hose, one bell, and a cat, for practice. The cat's plush. It's been rescued eleven thousand times. It looks tired."))
	p.put("bulb", 87.0, 10.0, 0, {"e": 1.2, "r": 7.0}, {"free": true})
	p.put("hydrant", 81.2, 18.6, 0, {}, u("up_hydrant", "Hydrant", "She paints it. Every spring. It's got eyelashes."))


## It's out of The Last Inn. The door's locked, and somebody's holding it shut from the other side.
static func _inn(p: Place) -> void:
	p.ground(101, 14, 3, 3, Color("7a7060"), 12)
	p.put("up_manor", 102.0, 7.6, 0, {}, {})
	p.block(Vector3(102.6, 0, 13.5), Vector3(3.8, 1, 2.8)) # the porch, which is up two steps
	p.put("up_spot", 102.6, 14.2, 0, {}, u("up_inndoor", "The Last Inn", "", {"free": true, "reach": 2.0}))
	p.put("up_innsign", 107.9, 16.0, -4, {"t": "THE LAST INN", "u": "VACANCY. MOSTLY."}, u("up_innsign", "The inn's sign", ["\"THE LAST INN. VACANCY. MOSTLY.\" Mostly WHAT?", "There's small print. \"NO SNORING. We mean it. It carries.\""], {"reach": 1.7}))
	for i in 7: p.put("up_grave", [97.4, 98.6, 107.8, 109.4, 111.0, 108.8, 110.6][i], [15.2, 13.6, 9.0, 11.4, 8.4, 13.8, 14.4][i], 0, {"n": i}, {} if i not in [1, 4] else u("up_grave%d" % i, "Headstone", "\"HERE LIES A REGULAR GUEST. CHECKED OUT 1911. STILL HAS THE KEY.\"" if i == 1 else "\"SHE SAID SHE'D ONLY CLOSE HER EYES FOR FIVE MINUTES.\" ...I'm going to walk around it quietly."))
	for q: Array in [[100.3, 15.6], [105.0, 15.4]]: p.put("up_pumpkin", q[0], q[1], 0)
	for q: Array in [[95.2, 8.0, 3], [112.6, 5.0, 1], [94.8, 13.0, 4], [113.4, 12.6, 2]]: p.put("tree", q[0], q[1], 0, {"n": q[2]})


static func _park(p: Place) -> void:
	p.ground(3, 41, 31, 2, Color("8a7a5a"), 12)
	p.ground(17, 27, 2, 29, Color("8a7a5a"), 12)
	p.ground(13, 37, 10, 10, Color("9a968a"), 14)
	p.put("up_fountain", 18.0, 41.8, 0, {}, u("up_fountain", "The Pudding Fountain", "", {"reach": 3.3}))
	p.put("up_chess", 27.0, 36.0, 0, {}, u("up_chess", "Chess table", ["White's three moves from winning. Black's three moves from winning. They've both been three moves from winning since August.", "Somebody's left a puzzle book. You color in the squares, and it turns into a picture. It's very quiet. It's very nice.", "I finished one. It was my hat. How did they know?"]))
	p.put("stool", 27.0, 35.0)
	p.put("stool", 27.0, 37.0)
	p.put("swing", 8.0, 34.0, 0, {"bare": 1}, u("up_swing", "Swings", "Two swings. One's moving. There's no wind. ...I'll take the other one."))
	p.put("slide", 11.6, 33.0, 0)
	p.put("birdbath", 29.6, 48.6, 0, {}, u("up_bath", "Bird bath", "It's a bath, for birds. Why would a DRONE need a bath? Unless that's the rinse cycle."))
	for q: Array in [[13.4, 36.2, 0], [22.6, 36.2, 0], [13.4, 48.2, 180], [22.6, 48.2, 180], [31.6, 42.0, 270]]: p.put("bench", q[0], q[1], q[2])
	for q: Array in [[24.4, 28.6], [30.0, 30.8], [8.0, 50.4], [27.0, 52.0]]: p.put("flowerbed", q[0], q[1], 0, {"w": 2.4})
	for q: Array in [[5.4, 29.0, 1], [11.0, 28.4, 3], [21.6, 30.4, 0], [32.2, 34.6, 4], [4.6, 38.2, 2], [5.6, 46.4, 5], [11.4, 52.4, 1], [31.8, 52.6, 3], [25.6, 46.4, 2], [21.6, 53.4, 0], [4.8, 53.6, 4]]: p.put("tree", q[0], q[1], 0, {"n": q[2], "s": 0.9 + (q[2] % 3) * 0.12})
	p.put("bin", 20.4, 28.4)
	p.put("sign", 20.4, 54.6, 0, {"t": "PLEASE DO NOT\nEAT THE\nPUDDING", "w": 1.9, "h": 0.9, "y": 0.9, "px": 0.22}, u("up_parksign", "Park sign", "It's bronze. The pudding's bronze. ...There's a BITE out of it."))


static func _oodle(p: Place) -> void:
	p.house("oodle", 45, 28, 34, 18, {"c": "d8d4c4", "p": 9, "rc": "8a8c8c", "roof": "flat"})
	p.room("oodle", "Oodlemart", 45, 28, 34, 18, Color("c4c0b2"), 14, Color("b8c8c4"), 0)
	p.room("oodle", "Aisle Nine", 71, 28, 8, 6, Color("a87a5a"), 4, Color("d8a878"), 8)
	p.door(74, 34, 0, {"id": "up_staff", "name": "A door with no sign", "lock": "It's locked. There's no sign on it. There's a sign that says there's no sign on it.", "c": "b8c8c4"})
	p.gap(59, 46, 0, 3)
	p.window(47, 46, 0, 3)
	p.window(52, 46, 0, 3)
	p.window(65, 46, 0, 3)
	p.window(71, 46, 0, 4)
	p.put("up_oodle", 60.5, 46.05, 0, {}, {"free": true})
	for i in 10: p.put("bigshelf", 46.1 + i * 2.6, 36.2, 90, {"w": 6.0, "n": i * 3 + 1})
	for i in 9: p.put("up_aisle", aisle_x(i), 39.9, 0, {"n": NUMBERS[i], "t": AISLES[i]}, u("up_aisle%d" % NUMBERS[i], "Aisle %d" % NUMBERS[i], "", {"free": true, "reach": 1.3}))
	for i in 5: p.put("cooler", 47.0 + i * 2.2, 28.6, 0, {}, u("up_milk", "Milk", "") if i == 1 else u("bt_oodle", "Cold drinks", "Forty kinds. They're all facing me.") if i == 3 else {})
	p.put("up_tvs", 62.0, 28.5, 0, {}, u("up_tvs", "A wall of televisions", ["Ten of them. They've got a camera, so you can see yourself. There's TEN of me. I'm in color. I look like a man who'd know things.", "I waved. I waved back. Late. By HALF A SECOND. I'm being BUFFERED."], {"reach": 1.7}))
	p.put("up_massage", 67.6, 29.4, 0, {}, u("up_massage", "Massage chair"))
	p.put("up_case", 75.6, 38.4, 0, {}, u("up_case", "The Security counter", "", {"reach": 1.9}))
	for i in 3: p.put("up_till", 48.6 + i * 3.0, 42.8, 0, {"n": i + 1, "on": 1 if i == 1 else 0}, {} if i != 1 else u("up_till", "Checkout two", "It's the only one that's open. It's got nobody at it. There are three checkouts and they've agreed on nobody."))
	p.put("up_self", 57.6, 41.6, 0, {}, u("up_self", "Self checkout", ["\"UNEXPECTED PERSON IN THE BAGGING AREA.\" That's the most anybody's ever UNDERSTOOD me.", "\"PLEASE WAIT FOR ASSISTANCE.\" I've been waiting for assistance since 1994.", "\"HAVE YOU BROUGHT YOUR OWN BAG?\" ...I'm WEARING it."]))
	for q: Array in [[65.4, 42.6, 0, "BUY ONE.\nTHAT'S IT."], [68.6, 42.6, 0, "WAS $5.\nWAS."], [66.4, 39.0, 90, ""]]: p.put("up_pallet", q[0], q[1], q[2], {"t": q[3]}, {} if q[3] != "WAS $5.\nWAS." else u("up_deal", "Special offer", "\"WAS $5. WAS.\" It doesn't say what it is. That's a sign that's keeping its options open."))
	for x: float in [49.0, 55.0, 61.0, 67.0, 75.6]:
		p.put("tube", x, 32.0 if x < 70.0 else 31.0, 0, {}, {"free": true})
		p.put("tube", x, 42.0, 0, {}, {"free": true})
	# aisle nine: a kettle, and nine chairs
	p.put("couch", 73.0, 28.9, 0, {"c": "a8583a"})
	p.put("armchair", 76.4, 29.4, 330, {"c": "7a8a4a"}, u("up_mychair", "The ninth chair", ["There's tape on the back. \"N.P. (CUSTOMER).\" It's the good one. They gave me the one with arms.", "I sat in it for ten minutes. Nobody said \"can I help you\". They said \"budge UP\"."]))
	p.put("coffee", 73.2, 30.8, 0)
	p.put("up_kettle", 77.6, 31.4, 0, {}, {"free": true, "y": 0.92})
	p.put("counter", 77.8, 31.6, 270, {}, u("up_kettle", "The kettle", "It's got a schedule. Everybody's on it. Somebody's added me. In pen."))
	p.put("lamp", 71.6, 29.0, 0)
	p.put("rug", 74.0, 31.0, 0, {"w": 3.0, "d": 2.0, "c": "8a4a3a"})


static func _lot(p: Place) -> void:
	p.ground(44, 46, 38, 10, ROAD, 7)
	p.ground(45, 46, 34, 1, WALK, 13)
	for i in 10:
		if i not in [4, 5]: p.put("zebra", 47.6 + i * 2.9, 52.6, 0, {"w": 0.12, "c": "d8d8d0"}, {"free": true, "s": 0.7})
	for q: Array in [[49.0, 52.6, 0, "6a7a8a"], [54.9, 52.6, 180, "b8a88a"], [69.4, 52.4, 0, "5a7a5a"], [75.2, 52.8, 180, "8a4a4a"]]: p.put("car", q[0], q[1], q[2], {"c": q[3]})
	p.put("up_corral", 79.9, 50.4, 0, {"n": 2}, u("up_corral", "Where the carts live", "", {"reach": 1.9}))
	p.put("sign", 63.6, 46.9, 0, {"t": "OPEN 24 HOURS.\nCLOSED: ALSO", "w": 1.5, "h": 0.7, "y": 0.9, "px": 0.17}, u("up_hours", "Opening hours", "\"OPEN 24 HOURS. CLOSED: ALSO.\" I've read it four times. I've come at three in the morning. They were both."))


static func _edges(p: Place) -> void:
	for i in 22: p.put("picket", 85.0 + i * 1.0, 46.0, 0)
	for q: Array in [[86.0, 30.0, 0], [92.0, 33.4, 3], [99.0, 29.4, 5], [105.6, 33.0, 2], [111.0, 29.6, 1], [88.4, 38.4, 4], [96.0, 40.0, 1], [103.0, 38.6, 0], [110.4, 39.6, 3], [83.2, 35.4, 2]]: p.put("tree", q[0], q[1], 0, {"n": q[2], "s": 0.95 + (q[2] % 3) * 0.12})
	p.put("sign", 97.4, 47.4, 0, {"t": "COMING SOON:\nMORE TOWN", "w": 2.6, "h": 1.0, "y": 1.1, "px": 0.26}, u("up_more", "A sign in a field", "\"COMING SOON: MORE TOWN.\" It's been up since 1988. There's a NEST on it. The nest's got a sign."))
	p.put("bench", 91.0, 48.4, 0)
	p.put("cow", 100.0, 49.6, 60, {}, u("up_cow", "A cow", "It's not on a farm. It's not on anything. It's got no number. ...It's a contractor."))
	for q: Array in [[86.0, 50.0], [94.0, 52.6], [106.6, 50.6], [111.4, 47.0], [104.4, 53.0]]: p.put("bush", q[0], q[1], q[0] * 30.0, {"flowers": "e8d8a0"} if int(q[0]) % 2 else {})
	p.put("busstop", 25.0, 65.0, 180, {}, u("up_bus", "Bus stop", "The Number 10. It goes to the OTHER bus stop. Then it comes back, to check."))
	p.put("sign", 113.6, 64.8, 0, {"t": "THANK YOU\nFOR UPPER\nPUDDING", "w": 2.2, "h": 1.1, "y": 1.0, "px": 0.24}, u("up_bye", "Town line", "\"THANK YOU FOR UPPER PUDDING.\" ...You're WELCOME?"))
	for q: Array in [[8, 66.6, 3], [16, 67.4, 0], [34, 66.8, 2], [46, 67.2, 5], [58, 66.8, 1], [70, 67.4, 4], [84, 66.8, 0], [96, 67.2, 3], [106, 66.8, 2]]: p.put("tree", q[0], q[1], 0, {"n": q[2]})
	for q: Array in [[2, 3, 0], [18.4, 3.4, 3], [31, 3, 5], [46.4, 4, 2], [65, 3, 1], [80, 3.4, 4], [2.2, 12, 1]]: p.put("tree", q[0], q[1], 0, {"n": q[2]})
	for q: Array in [[12.0, 23.0, 270, "7a3b38"], [60.0, 21.0, 90, "4a6a8a"], [86.6, 23.0, 270, "a89a5a"]]: p.put("car", q[0], q[1], q[2], {"c": q[3]})
	p.put("mailbox", 32.0, 18.6)
	p.put("newsbox", 47.0, 18.8)
	p.put("bin", 65.6, 18.8)
	p.put("bench", 70.0, 18.0, 0)
	p.put("stop", 35.4, 26.6, 0)
	p.put("stop", 42.6, 55.4, 0)
	for x: float in [14.0, 50.0, 90.0]: p.put("pole", x, 27.0, 0, {"t": "FOUND:\nONE GLOVE.\nTHE GLOVE IS\nFINE" if x == 14.0 else ("HAVE YOU SEEN\nTHIS POSTER?" if x == 50.0 else "")})

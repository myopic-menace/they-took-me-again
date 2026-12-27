class_name Streets
extends RefCounted
## The rest of Pudding Falls: the streets that were always there, all the way round the ones he knew. It's all one map with the
## old town ("pudding"), which hasn't moved: what's west and north of it is below nought. The roads, the lots and what's on each
## are here, in districts. How a building gets onto it: docs/town.md.
## What's on a lot comes from somebody else: stores from extras/shops.gd, houses and homes from extras/hs_lots.gd, and what's
## between them (and the schools, the parks and the rest) from any file in extras/ with a `static func street(p: Place)`.
##
## What's heard through a door goes in `const HEARD := {"n2": ["A line."]}` in a street's own file, by lot.
##
## A lot is 14 by 14 (12 wide downtown), and its south side is on the sidewalk. Everything faces south, which is where it's seen
## from, so nothing taller than about 1.2 goes along the south side of a street. A door with a mat and a lamp can be got into
## some day. One without is somebody's, and all he can do is knock.

## How much of it is out. 0: none, it's the old town. 1: Norb's neighborhood, west and north, and Biscuit and Custard Street.
## 2: downtown as well. 3: the south, the north side and the east side too, which is all of it. The map's only as big as that. Try 3 to see what's being worked on.
const STAGE := 3
## Where the map's corners are, at each.
const EDGES := [Rect2i(0, 0, 118, 78), Rect2i(-136, -72, 274, 214), Rect2i(-136, -72, 442, 298), Rect2i(-136, -72, 514, 368)]
const WALK := Places.WALK
const ROAD := Places.ROAD
## East to west: [name, where the road starts, and each piece of it: from x, to x, which stage]. Roads are 4 wide, with 2 of
## sidewalk on each side.
const ROWS := {
	"u": ["Butter Street", -46, [[-136, 50, 1], [122, 378, 3]]], "y": ["Syrup Street", -18, [[-136, 50, 1], [122, 378, 3]]], "w": ["Waffle Street", 10, [[-136, -2, 1], [122, 378, 3]]],
	"m": ["Maple Street", 38, [[-136, 0, 1], [118, 126, 1], [126, 306, 2], [306, 378, 3]]], "g": ["Gravy Boulevard", 66, [[-136, 0, 1], [118, 126, 1], [126, 306, 2], [306, 378, 3]]],
	"b": ["Biscuit Street", 94, [[-6, 126, 1], [126, 306, 2], [306, 378, 3]]], "c": ["Custard Street", 122, [[-136, 126, 1], [126, 306, 2], [306, 378, 3]]],
	"n": ["Noodle Street", 150, [[126, 306, 2], [306, 378, 3], [-68, 126, 3]]], "p": ["Pickle Street", 178, [[126, 306, 2], [306, 378, 3], [-136, 126, 3]]], "l": ["Last Street", 206, [[126, 306, 2], [306, 378, 3], [-68, 126, 3]]],
	"k": ["Skillet Road", 262, [[-136, 378, 3]]],
}
## The lanes that cross them, the same way round: from z, to z.
const LANES := {"whisk": ["Whisk Lane", -68, [[-46, 126, 1], [126, 266, 3]]], "farm": ["Farm Lane", -6, [[-46, 38, 1], [70, 98, 1]]], "spoon": ["Spoon Lane", 52, [[70, 126, 1], [126, 266, 3]]],
	"fork": ["Fork Lane", 122, [[16, 126, 1], [126, 210, 2], [-46, 16, 3], [210, 266, 3]]], "ladle": ["Ladle Lane", 178, [[42, 210, 2], [-46, 38, 3]]],
	"colander": ["Colander Lane", 238, [[42, 210, 2], [-46, 38, 3], [210, 266, 3]]], "grater": ["Grater Lane", 298, [[42, 210, 2], [-46, 38, 3], [210, 266, 3]]]}
## Where the lots are along each, by number: [from x, ...]. A capital letter is the downtown end of a street, or the
## north side for Butter, Syrup and Waffle. "me", "ge" and so on are the east side.
const WEST := [-131, -116, -101, -86, -56, -41, -26, 4, 19, 34]
const SOUTH := [3, 19, 35, 59, 74, 89, 104, -56, -41, -26]
const DOWN := [128, 140, 152, 164, 186, 198, 210, 222]
const NORTH := [128, 143, 158, 186, 201, 216, 246, 261, 276, 306, 321, 336, 351]
const EAST := [306, 321, 336, 351]
## What's on each: "home:<its name>" for one he can get into ("home" is kept for one that isn't picked yet), "green"
## for no building at all, "open" for one that's waiting for something, "locked", "folk:<who>" for
## somebody he knows who never asks him in, or one of BUILDERS and its key: "shop:hw".
## A key that isn't built yet gets a plain front.
const LOTS := {
	"u1": "locked", "u2": "home", "u3": "locked", "u4": "locked", "u5": "locked", "u6": "home:plants", "u7": "locked", "u8": "locked", "u9": "locked", "u10": "food:bb",
	"y1": "locked", "y2": "locked", "y3": "home:ball", "y4": "locked", "y5": "locked", "y6": "locked", "y7": "home:dot", "y8": "locked", "y9": "locked", "y10": "locked",
	"w1": "locked", "w2": "locked", "w3": "locked", "w4": "home:kiran", "w5": "locked", "w6": "home:hide", "w7": "locked",
	"m1": "home:polls", "m2": "locked", "m3": "locked", "m4": "locked", "m5": "home:wanda", "m6": "locked", "m7": "green",
	"g1": "locked", "g2": "home:quiz", "g3": "locked", "g4": "locked", "g5": "locked", "g6": "home", "g7": "locked",
	"b1": "locked", "b2": "locked", "b3": "home:boxes", "b4": "locked", "b5": "locked", "b6": "locked", "b7": "home:lava",
	"c1": "home:table", "c2": "locked", "c3": "locked", "c4": "green", "c5": "locked", "c6": "locked", "c7": "locked",
	"n1": "locked", "n2": "home:lost", "n3": "locked", "n4": "green", "n5": "home:piano", "n6": "locked", "n7": "locked", "n8": "locked", "n9": "locked", "n10": "home:brad",
	"p1": "home:heat", "p2": "locked", "p3": "green", "p4": "locked", "p5": "locked", "p6": "home:clocks", "p7": "locked", "p8": "service:fu", "p9": "folk:tilly", "p10": "locked",
	"l1": "locked", "l2": "folk:barnaby", "l3": "home:show", "l4": "green", "l5": "locked", "l6": "locked", "l7": "home:noises", "l8": "locked", "l9": "locked", "l10": "home",
	"U1": "locked", "U2": "home", "U3": "locked", "U4": "folk:gladys", "U5": "locked", "U6": "home:letters", "U7": "locked", "U8": "locked", "U9": "home", "U10": "locked", "U11": "locked", "U12": "locked", "U13": "home",
	"Y1": "locked", "Y2": "locked", "Y3": "home:noreen", "Y4": "green", "Y5": "home:jigsaw", "Y6": "locked", "Y7": "locked", "Y8": "home", "Y9": "locked", "Y10": "locked", "Y11": "home", "Y12": "locked", "Y13": "locked",
	"W1": "home:marlene", "W2": "locked", "W3": "locked", "W4": "folk:lyle", "W5": "locked", "W6": "home", "W7": "locked", "W8": "locked", "W9": "locked", "W10": "home:paint", "W11": "locked", "W12": "locked", "W13": "locked",
	"me1": "locked", "me2": "home:sitter", "me3": "locked", "me4": "locked",
	"ge1": "locked", "ge2": "folk:rhonda", "ge3": "locked", "ge4": "home:weather",
	"be1": "home:museum", "be2": "locked", "be3": "locked", "be4": "locked",
	"ce1": "locked", "ce2": "green", "ce3": "home:odell", "ce4": "locked",
	"ne1": "locked", "ne2": "home:fish", "ne3": "locked", "ne4": "locked",
	"pe1": "locked", "pe2": "locked", "pe3": "locked", "pe4": "home:lift",
	"M1": "shop:hw", "M2": "shop:do", "M3": "shop:vi", "M4": "shop:mu", "M5": "shop:th", "M6": "shop:ck", "M7": "shop:pt", "M8": "shop:fl",
	"G1": "shop:bn", "G2": "shop:po", "G3": "shop:ph", "G4": "service:br", "G5": "shop:bu", "G6": "food:ba", "G7": "food:gr", "G8": "food:ic",
	"B5": "food:pz", "B6": "food:mo", "B7": "food:br", "B8": "food:po",
	"C1": "shop:cm", "C2": "shop:an", "C3": "shop:pw", "C4": "shop:ar", "C5": "shop:ct", "C6": "shop:cr", "C7": "shop:bi", "C8": "shop:ta",
	"N1": "service:nw", "N2": "service:ey", "N3": "service:dn", "N4": "service:vt",
	"P1": "food:ch", "P2": "food:fa", "P3": "food:so", "P4": "food:bu", "P5": "shop:la", "P6": "shop:mt", "P7": "service:tt", "P8": "service:tm",
}
## Bigger things: where, which stage they're in, and what they're called on his map. Whoever builds one keeps inside it, and
## nothing else is put there. The south side of each is on a sidewalk.
const GROUNDS := {
	"elementary": [Rect2i(-132, 74, 60, 46), 1, "Elementary school"], "small_park": [Rect2i(-60, 74, 50, 46), 1, "Pocket Park"],
	"city_hall": [Rect2i(128, 74, 48, 18), 2, "City Hall"], "grocery": [Rect2i(186, 130, 48, 18), 2, "Groceries"],
	"used_cars": [Rect2i(128, 186, 24, 18), 2, "Used cars"], "car_wash": [Rect2i(152, 186, 12, 18), 2, "Car wash"], "lodge": [Rect2i(164, 186, 12, 18), 2, "The lodge"], "storage": [Rect2i(186, 186, 48, 18), 2, "Storage"],
	"hospital": [Rect2i(246, 18, 50, 18), 2, "Hospital"], "courthouse": [Rect2i(246, 46, 25, 18), 2, "Courthouse"], "jail": [Rect2i(271, 46, 25, 18), 2, "Jail"],
	"fire": [Rect2i(246, 74, 25, 18), 2, "Fire station"], "community": [Rect2i(271, 74, 25, 18), 2, "Community center"], "senior": [Rect2i(246, 102, 25, 18), 2, "Senior center"], "buses": [Rect2i(271, 102, 25, 18), 2, "Bus station"],
	"market": [Rect2i(246, 130, 25, 18), 2, "Market lot"], "dog_park": [Rect2i(271, 130, 25, 18), 2, "Dog park"], "garden": [Rect2i(246, 158, 50, 18), 2, "Community garden"], "motel": [Rect2i(246, 186, 50, 18), 2, "Motel"],
	"high": [Rect2i(-132, 130, 60, 46), 3, "High school"], "church": [Rect2i(-132, 186, 20, 40), 3, "Church"], "graveyard": [Rect2i(-111, 186, 39, 40), 3, "Graveyard"], "farm_stand": [Rect2i(-132, 240, 20, 20), 3, "Farm stand"], "crops": [Rect2i(-111, 232, 39, 28), 3, "Somebody's corn"],
	"trailers": [Rect2i(-60, 216, 108, 44), 3, "Trailer park"], "factory": [Rect2i(60, 216, 58, 44), 3, "Factory"], "big_park": [Rect2i(130, 214, 104, 46), 3, "Custard Park"], "old_works": [Rect2i(246, 216, 50, 44), 3, "The old works"],
	"middle": [Rect2i(306, 184, 60, 20), 3, "Middle school"], "preschool": [Rect2i(306, 232, 24, 28), 3, "Preschool"], "water_tower": [Rect2i(336, 232, 20, 28), 3, "Water tower"],
	"power": [Rect2i(130, 270, 50, 16), 3, "Power station"], "water": [Rect2i(186, 270, 48, 16), 3, "Water works"], "factory2": [Rect2i(246, 270, 60, 16), 3, "Factory"], "radio": [Rect2i(312, 270, 40, 16), 3, "Radio station"],
}
## Bits of open ground that somebody else's story needs, kept clear: [x, z, stage]. Ask before moving one.
const SPOTS := {"bi_hedge": [22.5, 28.5, 1], "bi_home": [20.8, 36.0, 1], "bi_wheel": [-98.0, 65.0, 1], "bi_chain": [-52.6, 119.2, 1], "bi_seat": [73.4, 111.0, 1]}
## Who builds what: each has a `static func build(p: Place, key: String, x: int, z: int)`, for a building of 10 by 8 with its door
## in the south side, and does nothing for a key it hasn't got.
const BUILDERS := {"shop": "res://extras/shops.gd", "food": "res://extras/eats.gd", "service": "res://extras/services.gd"}
## What it says on the front of one that isn't built yet: a lot, and one of the GROUNDS.
const FRONTS := {"shop:hw": "HARDWARE", "shop:do": "DONUTS", "shop:vi": "VIDEO", "shop:mu": "MUSIC", "shop:th": "THRIFT", "shop:ck": "CLOCKS", "shop:pt": "PETS", "shop:fl": "FLOWERS", "shop:bn": "BANK", "shop:po": "POST OFFICE", "shop:ph": "DRUGS",
	"shop:bu": "MEAT", "shop:cm": "COMICS", "shop:an": "ANTIQUES", "shop:pw": "PAWN", "shop:ar": "SURPLUS", "shop:ct": "CRAFTS", "shop:cr": "TAROT", "shop:bi": "BICYCLES", "shop:ta": "TAILOR", "shop:la": "LAUNDRY", "shop:mt": "MATTRESSES",
	"service:br": "BARBER", "service:nw": "NEWS", "service:ey": "EYES", "service:dn": "DENTIST", "service:vt": "VET", "service:tt": "TATTOOS", "service:tm": "TEMPS", "service:fu": "FUNERALS",
	"food:ba": "BAKERY", "food:gr": "COFFEE", "food:ic": "ICE CREAM", "food:pz": "PIZZA", "food:mo": "MOVIES", "food:br": "BAR", "food:po": "POOL", "food:ch": "NOODLES", "food:fa": "DINING", "food:so": "SODA", "food:bu": "BURGERS", "food:bb": "ROOMS"}
const STANDING := {"elementary": "SCHOOL", "city_hall": "CITY HALL", "grocery": "GROCERIES", "lodge": "LODGE", "storage": "STORAGE", "hospital": "HOSPITAL", "courthouse": "COURTHOUSE", "jail": "JAIL", "fire": "FIRE", "community": "COMMUNITY CENTER",
	"senior": "SENIORS", "buses": "BUSES", "motel": "MOTEL", "high": "HIGH SCHOOL", "church": "CHURCH", "factory": "WORKS", "old_works": "PUDDING", "middle": "SCHOOL", "preschool": "PRESCHOOL", "power": "POWER", "water": "WATER", "factory2": "WORKS", "radio": "RADIO"}
const SIGNS := {
	"b": ["\"BISCUIT STREET.\" Six doors and a hedge. I've got a pin for every one of them. I need more pins.", "It's called Biscuit Street because of Mr. Biscuit. He sold shoes."],
	"c": ["\"CUSTARD STREET.\" There was a vote. It beat \"Second Biscuit Street\" by one.", "It's a long street. It's got a bend in it, if you walk it with your eyes shut."],
	"n": ["\"NOODLE STREET.\" It's the straightest one we've got. Nobody's going to TALK about that.", "Noodle Street's got two ends. I've stood at both of them. I liked the first one."],
	"p": ["\"PICKLE STREET.\" I can't walk down it without getting hungry. I can't walk down ANYTHING without getting hungry.", "It used to be Cucumber Street. They left it too long."],
	"l": ["\"LAST STREET.\" There's another one after it. NOBODY'S fixed the sign.", "\"LAST STREET.\" It was the first one built. So somebody knew."],
	"u": ["\"BUTTER STREET.\" It's the top one. Everything ends up below it. Think about that.", "It was going to be Margarine Street. There was a lawsuit."],
	"y": ["\"SYRUP STREET.\" The paper's always late here. It's in the name.", "Six people on Syrup Street have the same doormat. SIX. Either there was a sale, or there was a meeting."],
	"w": ["\"WAFFLE STREET.\" It's all little squares, from above. They don't want you to know that.", "I had a paper route here. For a day. I had questions about the paper."],
	"m": ["It's still Maple Street. It goes on west. Nobody TOLD me.", "\"MAPLE STREET.\" There's one maple. I've counted it."],
	"whisk": ["\"WHISK LANE.\" You're meant to go down it fast. In circles.", "\"WHISK LANE.\" A dog chased me down it once. We were both worn out by the end. We shook hands."],
	"farm": ["\"FARM LANE.\" The farm's the other way. It's named for what you've missed.", "It runs right past our house. We've lived here thirty years and I'm still getting used to it."],
	"g": ["It's still Gravy Boulevard. It goes on. Gravy does.", "This end of it doesn't have a town in it. It's just got people."],
	"ladle": ["\"LADLE LANE.\" It's like Spoon Lane. But for more people.", "Spoon, fork, ladle. There's no knife. I asked. They changed the subject."],
	"k": ["\"SKILLET ROAD.\" It's the last road with a name. After that they're just numbers.", "It's all chimneys, down here. I like to know what's coming OUT of them. Nobody will say."],
	"grater": ["\"GRATER LANE.\" There's a Lesser Lane somewhere. They won't say where.", "\"GRATER LANE.\" It's got a rough surface. Somebody was very pleased with that."],
	"colander": ["\"COLANDER LANE.\" Somebody on the council thinks he's funny.", "It's full of holes. I've written to them. They said, \"Well, yes.\""],
	"spoon": ["Spoon Lane goes ALL the way down. I'd always turned around at the bowling.", "\"SPOON LANE.\" It stirs."],
	"fork": ["\"FORK LANE.\" There's no fork in it. It goes dead straight. That's a knife.", "\"FORK LANE.\" North, it's Upper Pudding. South, it's more. It's the \"MORE\" that bothers me."],
}


static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)


static func edge() -> Rect2i: return EDGES[STAGE]


static func _along(row: String) -> Array: return EAST if row.length() > 1 else NORTH if row in ["U", "Y", "W"] else DOWN if row != row.to_lower() else WEST if row in ["u", "y", "w", "m", "g"] else SOUTH


## The north west corner of a lot: "b3" is the third one on Biscuit Street.
static func corner(id: String) -> Vector2i:
	var row := id.rstrip("0123456789")
	return Vector2i(_along(row)[int(id.trim_prefix(row)) - 1], int(ROWS[id[0].to_lower()][1]) - 16)


## Whether it's there yet, a lot ("b3") or one of the GROUNDS.
static func out(id: String) -> bool:
	if GROUNDS.has(id): return GROUNDS[id][1] <= STAGE
	var x := corner(id).x
	return ROWS[id[0].to_lower()][2].any(func(q: Array) -> bool: return q[2] <= STAGE and x >= q[0] and x < q[1])


## Every lot that's out: [id, what's on it].
static func lots() -> Array: return LOTS.keys().filter(out).map(func(id: String) -> Array: return [id, LOTS[id]])


## The pieces of road that are out: [which, where it starts, from, to].
static func _pieces(of: Dictionary) -> Array:
	var l: Array = []
	for k: String in of:
		for q: Array in of[k][2]:
			if q[2] <= STAGE: l.append([k, of[k][1], q[0], q[1]])
	return l


## Everything but the old town, which starts at 0: the streets go straight on into it. places.gd calls it, once that's up.
static func build(p: Place) -> void:
	if STAGE < 1: return
	for q: Array in _pieces(ROWS): p.ground(q[2] - (2 if q[2] > edge().position.x and q[2] < 118 else 0), q[1] - 2, q[3] - q[2] + (2 if q[3] < edge().end.x and q[3] != 0 else 0) + (2 if q[2] > edge().position.x and q[2] < 118 else 0), 8, WALK, 13)
	for q: Array in _pieces(LANES): p.ground(q[1] - 2, q[2], 8, q[3] - q[2] + (2 if q[3] > 60 else 0), WALK, 13)
	for q: Array in _pieces(ROWS):
		p.ground(q[2], q[1], q[3] - q[2], 4, ROAD, 7)
		for i in range(q[2] + 2, q[3], 6): p.put("zebra", i + 1.0, q[1] + 2.0, 90, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	for q: Array in _pieces(LANES): p.ground(q[1], q[2], 4, q[3] - q[2], ROAD, 7)
	for q: Array in lots(): # it's all sidewalk, downtown
		if q[0] == (q[0] as String).to_upper() and q[0][0] not in ["U", "Y", "W"]: p.ground(corner(q[0]).x, corner(q[0]).y + 11, 12, 3, WALK, 13)
	_furnish(p)
	for k: String in SPOTS:
		if SPOTS[k][2] <= STAGE: p.spots[k] = Vector3(SPOTS[k][0], 0, SPOTS[k][1])
	for q: Array in lots(): _lot(p, q[0], q[1])
	for f: GDScript in Extras.having("street"): f.call("street", p)
	for k: String in STANDING: # until somebody's built it
		var r: Rect2i = GROUNDS[k][0]
		if not out(k) or p.houses.values().any(func(h: Dictionary) -> bool: return r.intersects(h.rect)): continue
		var deep := mini(r.size.y - 5, 16)
		_front(p, k, Rect2i(r.position.x + 1, r.end.y - 3 - deep, r.size.x - 2, deep), STANDING[k])


static func _lot(p: Place, id: String, what: String) -> void:
	var at := corner(id)
	var by := what.get_slice(":", 0)
	if what in ["green", "open"]: return
	if BUILDERS.has(by):
		var key := what.get_slice(":", 1)
		var x := at.x + (2 if id[0] == id[0].to_lower() else 1)
		var g: GDScript = load(BUILDERS[by]) if ResourceLoader.exists(BUILDERS[by]) else null
		if g != null and g.call("all").has(key): g.call("build", p, key, x, at.y + 3)
		else: _front(p, id, Rect2i(x, at.y + 3, 10, 8), FRONTS[what])
	else: HsLots.lot(p, at.x, at.y, "south", id, {"home": what.trim_prefix("home:")} if what.begins_with("home:") else {})


## A building with a sign on it, and that's all it is.
static func _front(p: Place, id: String, r: Rect2i, words: String) -> void:
	var n := absi(hash(id))
	var mid := r.position.x + r.size.x / 2
	var windows: Array = []
	for x in range(r.position.x + 1, r.end.x - 2, 4):
		if absi(x + 1 - mid) > 1: windows.append([x, r.end.y, 0, 2])
	Closed.building(p, "st_" + id, r, {"c": ["8a6a5a", "6a7a7a", "9a8a6a", "7a5a4a", "8a8f94"][n % 5], "p": 2 if n % 3 else 9, "rc": "4a4448", "roof": "flat", "windows": windows,
		"doors": [[mid, r.end.y, 0, "st_door_" + id, {"name": words.capitalize(), "c": ["6a3a32", "3a5a4a", "3a4a6a"][n / 5 % 3], "says": ["Shut. There's somebody in there. I can hear them being quiet.", "It says \"BACK SOON.\" It doesn't say whose back."]}]]})
	p.put("board", mid + 0.5, r.end.y + 0.1, 0, {"t": words, "w": minf(r.size.x - 1.0, 1.6 + words.length() * 0.42), "c": "2f3a3a", "tc": "f0e6c8", "px": 0.36}, {"free": true})


## How far that is from the nearest lane.
static func _clear(x: float, z: float) -> bool:
	return _pieces(LANES).all(func(q: Array) -> bool: return absf(x - q[1] - 2.0) > 5.5 or z < q[2] - 4 or z > q[3] + 8)


## Lamps, signs, wires, and something green to look at on the other side.
static func _furnish(p: Place) -> void:
	var before := p._still.get_child_count()
	var rng := RandomNumberGenerator.new()
	rng.seed = 4242
	var named := {}
	for q: Array in _pieces(ROWS):
		var z: float = q[1]
		if q[3] - q[2] < 20: continue
		for i in range(ceili((q[2] + 6) / 18.0), floori((q[3] - 3) / 18.0) + 1):
			if _clear(i * 18.0, z): p.put("lamppost", i * 18.0, z - 1.4)
		for i in range(ceili((q[2] + 6) / 36.0), floori((q[3] - 3) / 36.0) + 1):
			if _clear(i * 36.0 + 8.0, z): p.put("pole", i * 36.0 + 8.0, z + 6.4, 0, {})
		for x in range(q[2] + 8, q[3] - 3, 7):
			var at := x + rng.randf() * 4.0
			var what := rng.randi() % 5
			var far := rng.randf()
			var n := rng.randi()
			if not _clear(at, z) or GROUNDS.values().any(func(r: Array) -> bool: return Rect2(r[0]).grow(1.0).has_point(Vector2(at, z + 9.0))): continue
			match what:
				0: p.put("tree", at, z + 10.4, 0, {"n": n % 8, "s": 0.85})
				1: p.put("bench", at, z + 7.0, 180)
				_: p.put("bush", at, z + 8.0 + far * 2.0, 0, {"flowers": ["d87a9a", "e8d05a", "e8e4d8"][n % 3]} if n % 2 else {})
		if not named.has(q[0]):
			named[q[0]] = true
			var x: float = {"u": -58.6, "y": -58.6, "w": -58.6, "m": -58.6, "g": -58.6}.get(q[0], 46.4)
			p.put("hydrant", x + 3.0, z - 1.4)
	for q: Array in _pieces(LANES):
		for r: Array in _pieces(ROWS): # where they cross
			if r[1] < q[2] or r[1] > q[3] or q[1] + 4 <= r[2] or q[1] >= r[3]: continue
			if q[1] + 8 < r[3]: p.put("stop", q[1] + 6.6, r[1] - 1.4)
			if q[1] - 4 > r[2]: p.put("zebra", q[1] - 3.0, r[1] + 2.0, 0)
	# where nobody lives, there are trees
	var e := Rect2(edge())
	for r: Rect2 in [Rect2(e.position.x + 2, e.end.y - 11.5, e.size.x - 4, 10), Rect2(e.position.x + 2, e.position.y + 1, e.size.x - 4, 4), Rect2(e.position.x + 1, e.position.y, 3, e.size.y), Rect2(e.end.x - 6, e.position.y, 5, e.size.y),
		Rect2(3, -9, 46, 28), Rect2(54, -70, 64, 88)] + ([Rect2(130, 2, 172, 14)] if STAGE < 3 else []):
		for i in int(r.get_area() / (34.0 if minf(r.size.y, r.size.x) < 40 else 60.0)):
			var at := Vector2(rng.randf_range(r.position.x, r.end.x), rng.randf_range(r.position.y, r.end.y))
			var pine := rng.randf() < 0.5
			if at.x > 48 and at.y > 0 and at.x < 120 and at.y < 22: continue # there are some there already
			if GROUNDS.values().any(func(q: Array) -> bool: return Rect2(q[0]).grow(1.5).has_point(at)): continue
			if p.underfoot(Vector3(at.x, 0, at.y)) != 6 or p.underfoot(Vector3(at.x, 0, at.y + 2.0)) != 6 or p.hits(Vector3(at.x, 0, at.y), 0.7): continue
			p.put("pine" if pine else "tree", at.x, at.y, 0, {"n": i % 5, "s": [0.9, 1.05, 1.2][i % 3]})
	p.set_meta("greens", p._still.get_children().slice(before).filter(func(n: Node) -> bool: return n.get_meta("kind") in ["tree", "pine", "bush", "bench"]))


## Everybody's put their own things down by now, some of them right where there was a tree, a bush or a bench: it moves over, or it goes.
static func settle(p: Place) -> void:
	var greens: Array = p.get_meta("greens", []).filter(is_instance_valid) # some have been taken away since
	if greens.is_empty(): return
	p.remove_meta("greens")
	var ours := {}
	for n: Node3D in greens: ours[n] = true
	var there := {} # a tile -> what stands on it
	for n: Node3D in p._still.get_children():
		if not ours.has(n) and n is MeshInstance3D and n.get_meta("kind", "") != "nb_fence": _stand(there, _foot(n))
	for n: Node3D in greens:
		var foot := _foot(n)
		var from := n.position
		for by: float in [0.0, 1.0, -1.0, 2.0, -2.0, 3.0, -3.0]:
			var at := Rect2(foot.position + Vector2(by, 0), foot.size)
			if _bare(there, at) and (by == 0.0 or p.underfoot(from + Vector3(by, 0, 0)) == 6 and p.room_of(from + Vector3(by, 0, 0)) < 0 and not p.hits(from + Vector3(by, 0, 0), 0.5)):
				if by != 0.0:
					p.unblock(n)
					n.position.x += by
					p.block(n.position, n.get_meta("size"), rad_to_deg(n.rotation.y), n)
				_stand(there, at)
				n = null
				break
		if n == null: continue
		p.unblock(n)
		p._trees.erase(n)
		n.free()


## What a thing takes up on the ground. A tree's only as wide as its trunk.
static func _foot(n: Node3D) -> Rect2:
	var kind: String = n.get_meta("kind", "")
	if kind in ["tree", "pine"]: return Rect2(n.position.x, n.position.z, 0, 0).grow(0.45 if kind == "tree" else 0.8)
	var box := n.transform * (n as MeshInstance3D).get_aabb()
	return Rect2() if box.end.y < 0.12 or box.position.y > 1.2 or box.size.x * box.size.z > 60.0 else Rect2(box.position.x, box.position.z, box.size.x, box.size.z)


static func _stand(there: Dictionary, r: Rect2) -> void:
	if not r.has_area(): return
	for x in range(floori(r.position.x), floori(r.end.x) + 1):
		for z in range(floori(r.position.y), floori(r.end.y) + 1): there.get_or_add(Vector2i(x, z), []).append(r)


static func _bare(there: Dictionary, r: Rect2) -> bool:
	for x in range(floori(r.position.x), floori(r.end.x) + 1):
		for z in range(floori(r.position.y), floori(r.end.y) + 1):
			for q: Rect2 in there.get(Vector2i(x, z), []):
				if q.intersects(r): return false
	return true


## A road goes straight on through the old town, which put its own down.
static func _roads(of: Dictionary) -> Array:
	return _pieces(of).filter(func(q: Array) -> bool: return not (q[0] in ["m", "g"])) + (["m", "g"].map(func(k: String) -> Array: return [k, ROWS[k][1], mini(0, edge().position.x), edge().end.x]) if of == ROWS else [])


## The names of the streets, along each of them: [x, z, words, whether it runs north to south]. Between the crossings, where there's room.
static func names() -> Array:
	var l: Array = []
	for q: Array in _roads(ROWS):
		for x in range(ceili((q[2] + 14) / 60.0) * 60 - 30, q[3] - 13, 60):
			if x < q[2] + 13: continue
			l.append([_between(x, _roads(LANES), q[1]), q[1] + 2.0, ROWS[q[0]][0], false])
	for q: Array in _roads(LANES):
		for z in range(ceili(q[2] / 56.0) * 56 + 26, q[3] - 8, 56): # halfway between two streets
			l.append([q[1] + 2.0, float(z), LANES[q[0]][0], true])
	return l


## ...and once each, where they run off his map: the east end, or the south.
static func ends() -> Array:
	var l: Array = []
	for q: Array in _roads(ROWS):
		if q[3] == edge().end.x: l.append([q[3] + 4.0, q[1] + 2.0, ROWS[q[0]][0], false])
	for k: String in LANES:
		var all := _pieces(LANES).filter(func(q: Array) -> bool: return q[0] == k)
		if not all.is_empty() and all.map(func(q: Array) -> int: return q[3]).max() > 200: l.append([LANES[k][1] + 2.0, edge().end.y + 4.0, LANES[k][0], true])
	return l


static func _between(x: float, lanes: Array, z: float) -> float:
	for q: Array in lanes:
		if z >= q[2] - 4 and z <= q[3] + 4 and absf(x - q[1] - 2.0) < 13.0: return q[1] + 2.0 + (13.0 if x >= q[1] + 2.0 else -13.0)
	return x


## Which street that's on. Everything faces south, so it's the next one down, or the lane he's standing in.
static func on(x: float, z: float) -> String:
	var best := ""
	var least := 26.0
	for q: Array in _roads(ROWS):
		var far: float = q[1] - z
		if x >= q[2] - 6 and x <= q[3] + 6 and far > -7.0 and far < least:
			least = far
			best = ROWS[q[0]][0]
	if least > 3.0:
		for q: Array in _roads(LANES):
			if x > q[1] - 2.5 and x < q[1] + 6.5 and z >= q[2] and z <= q[3]: return LANES[q[0]][0]
	return best


## What's where, for his map. The streets are in names().
static func notes() -> Array:
	var l: Array = []
	for k: String in GROUNDS:
		var at: Vector2i = GROUNDS[k][0].get_center()
		if out(k): l.append([at.x, at.y, GROUNDS[k][2]])
	for q: Array in lots(): # the shops
		if FRONTS.has(q[1]): l.append([corner(q[0]).x + 6, corner(q[0]).y + 6, (FRONTS[q[1]] as String).capitalize()])
	return l


## The parts of town, for the page of his map with all of it on: what he calls them, not what they're called.
static func parts() -> Array:
	return [[52, 27, "HOME BASE"], [-100, -10, "Our side"], [212, 84, "Downtown"], [212, -20, "The nice end"], [336, 110, "The far end"], [30, 160, "Down the hill"], [-100, 150, "SCHOOL"], [-90, 208, "Graves"], [184, 238, "Custard Park"], [90, 238, "Factory"], [-6, 238, "Trailers"], [270, 26, "Hospital"], [270, 194, "Motel"]]

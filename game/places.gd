class_name Places
## Every map in the game, laid out by hand. Words in `look` are what Norb thinks when he uses a thing
## and the story has nothing better to say about it.

const WOODF := Color("8a6a4a")
const CREAM := Color("b8ac8c")
const GRASS := Color("5f7340")
const ROAD := Color("4a4a4c")
const WALK := Color("8c897e")


static func make(which: String) -> Place:
	var p := Place.new()
	match which:
		"basement": basement(p)
		"pudding": pudding(p)
		"farm": farm(p)
		"ship": ship(p)
		"home": homeworld(p)
		"zib": zib(p)
		"audit": audit(p)
		"east": Places2.east(p)
		"bunker": Places2.bunker(p)
		"moon": Places3.moon(p)
		"mall": Places3.mall(p)
		"hill": Places4.hill(p)
		"con": Places5.con(p)
		"lake": Places6.lake(p)
		"under": Places7.under(p)
		"fair": Places8.fair(p)
		"office": Places8.office(p)
		"lanes89": Places9.lanes(p)
		"dream": Places10.dream(p)
		"school": Places10.school(p)
		"plant": Places12.plant(p)
		"lint": Places13.lint(p)
		"noir": Places14.noir(p)
		"sim": Places15.sim(p)
		"airport": Places16.airport(p)
		"quest": Places17.quest(p)
		"museum": Places18.museum(p)
		"ohioland": Places19.ohioland(p)
		"court": Places20.court(p)
		"noel": Places11.town(p)
		"noelbase": Places11.base(p)
		"noelroof": Places11.roof(p)
		_: Extras.place(which, p)
	if G.hero != "Barb": # none of it had been printed yet
		Prints.hang(p)
	Streets.settle(p)
	p.finish()
	return p


## In the driveway, unless she's out in it. A mission that needed it gone gives it back this way.
static func moms_car(p: Place) -> void:
	if not p.things.has("momcar"): p.put("car", 21.6, 31.6, 0, {"c": "7a8a6a", "t": "BARB 1"}, u("momcar", "Mom's car", "Mom's Burdick. There are 214 miles on it. She bought it in '91."))


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	var d := {"id": id, "name": name_, "look": look}
	d.merge(more)
	return d


# ================================================================ Norb's basement

static func basement(p: Place) -> void:
	p.size_up("basement", 16, 12, Color("0a0808"), 0)
	p.sky = false
	p.tint = Color("6a6078")
	p.glow = 0.42
	p.tune = "basement"
	p.house("base", 1, 1, 14, 10, {"roof": "none", "c": "141012", "p": 0})
	var walls := Paint.now("wall") # he can do it up
	var floor_ := Paint.now("floor")
	p.room("base", "The Command Center", 1, 1, 9, 9, Color(floor_[3]), floor_[4], Color(walls[3]), walls[4])
	p.room("base", "Laundry", 10, 1, 5, 5, Color("77736c"), 13, Color("8a8a80"), 2)
	p.room("base", "Mom's Storage", 10, 6, 5, 4, Color("6a665e"), 13, Color("7f7a72"), 2)
	p.door(10, 2, 1, {})
	p.door(10, 7, 1, {"id": "storage_door", "name": "Mom's storage", "lock": "Locked. It has been locked since 1989. She says it's \"just bowling things\".", "c": "5a6a5a"})
	p.put("desk_pc", 3.2, 1.55, 0, {}, u("pc", "Computer"))
	p.put("gamechair", 3.3, 2.6, 188, {}, u("gamechair", "Throne", "The Throne. The duct tape is structural.", {"free": true}))
	p.put("radio", 5.7, 1.55, 0, {}, u("radio", "Radio rig"))
	p.put("cork", 7.75, 1.09, 0, {}, u("cork", "The Board", "", {"reach": 1.5}))
	p.put("shelf", 9.25, 1.3, 0, {"of": "toys", "c": "4b3426"}, u("toys", "Figurines", "Fourteen figures. Mint. Boxed. I dust the boxes on the 1st and the 15th. I've never seen their faces."))
	p.put("minifridge", 1.45, 3.4, 90, {}, u("minifridge", "Mini fridge", "Eleven cans of Mountain Fizz and one grape. I don't know whose grape."))
	p.put("poster", 1.08, 4.6, 90, {"art": "ufo", "t": "THEY'RE OUT THERE"}, u("poster", "Poster", "\"They're out there.\" And I'm in here. That's called strategy.", {"reach": 1.3}))
	p.put("bed", 1.85, 7.1, 0, {"plaid": 1}, u("bed", "Bed", "It's a twin. For my frame. I'm a twin frame.", {"reach": 1.7}))
	p.put("lamp", 1.4, 9.4, 0)
	p.put("redphone", 1.5, 5.35, 90, {}, u("redphone", "The Tip Line", "The Tip Line. Open twenty four hours. Closed for supper.", {"reach": 1.5}))
	p.put("poster", 1.08, 8.7, 90, {"c": "3a1c2c", "t": "THE\nTRUTH\nIS LOUD", "px": 0.17, "tc": "e8b84a"}, {"free": true})
	p.put("rug", 5.2, 4.9, 0, {"w": 3.4, "d": 2.6, "c": "4a5a6a"})
	p.put("pizza", 4.7, 7.6, 10, {"n": 9}, u("pizza", "Pizza boxes", "Load bearing pizza boxes. If I move one, the timeline shifts."))
	p.put("pizza", 5.35, 7.8, 40, {"n": 4})
	p.put("cans", 4.3, 6.8)
	p.put("cans", 2.5, 4.4, 70)
	p.put("cans", 6.8, 2.7, 160)
	p.put("clothes", 3.6, 5.9)
	p.put("clothes", 6.6, 6.2, 80, {"n": 2}, u("clothes", "Clothes", "The floor drobe. It's alphabetical. Coat, other coat, robe.", {"free": true}))
	p.put("clothes", 3.0, 9.1, 30, {"n": 1})
	p.put("treadmill", 6.8, 9.2, 90, {}, u("treadmill", "Treadmill", "Lifetime total: 0.4 miles. I was moving it to the other wall."))
	p.put("suitcase", 1.55, 4.35, 80, {}, u("gobag", "The Bag", "The Bag. For when they come and get me. Toothbrush, spare trilby, thank you card. I've changed the toothbrush.", {"free": true, "reach": 1.3}))
	p.put("stairs_up", 9.3, 4.9, 0, {}, u("up", "Upstairs", "", {"reach": 1.75}))
	p.put("bulb", 5.0, 5.0, 0, {}, {"free": true})
	p.put("boxes", 9.1, 9.2, 0, {"t": "COMICS\nDO NOT\nBREATHE"}, u("comics", "Comics", "First issues, all of them. Second issues are for people who need closure."))
	p.put("cat", 2.1, 7.6, 40, {}, u("cat", "Commander Biscuits", "Commander Biscuits. He outranks me.", {"y": 0.58, "free": true, "reach": 1.6}))
	p.put("filing", 8.38, 1.45, 0, {}, u("cabinet", "The Basement Files", "", {"reach": 1.4}))
	p.put("litter", 14.4, 5.4, 90, {}, u("litter", "Litter box", "The Commander's office. I clean it. Then he comes in and INSPECTS it."))
	p.put("washer", 10.65, 1.45, 0, {}, u("washer", "Washing machine", "It walks across the floor on spin. I've clocked it at two miles an hour."))
	p.put("workbench", 12.2, 1.45, 0, {}, u("workbench", "Workbench", "Dad's old workbench. He went out for solder in 1994."))
	p.put("boiler", 14.2, 1.65, 0, {}, u("boiler", "Boiler", "It hums in B flat. I've checked it for messages. It just hums."))
	p.put("laundry", 10.6, 4.9, 0, {}, u("laundry", "Laundry basket", "A note from Mom: \"NORBERT. The basket is not a drawer.\""))
	p.put("hatch", 12.6, 4.6, 0, {}, u("hatch", "Hatch", "", {"reach": 1.4}))
	p.put("bulb", 12.5, 3.5, 0, {"e": 1.1, "r": 5.0}, {"free": true})
	p.put("boxes", 13.9, 7.0, 0, {"t": "X-MAS"})
	p.put("trophies", 12.0, 6.35, 0, {}, u("oldtrophies", "Dusty trophies"))
	p.put("crate", 14.3, 8.9, 0, {}, u("crate89", "Crate marked 1989"))
	p.put("sheetghost", 11.2, 9.2, 0, {}, u("sheet", "Something under a sheet"))
	p.put("bulb", 12.6, 8.2, 0, {"e": 0.9, "r": 5.0, "lc": "d8b0ff"}, {"free": true})
	p.spots = {"start": Vector3(2.9, 0, 7.4), "stairs": Vector3(9.3, 0, 6.7), "hatch": Vector3(12.6, 0, 3.7), "chair": Vector3(3.3, 0, 2.55), "radio": Vector3(5.7, 0, 2.4), "room": Vector3(5.4, 0, 4.8), "cork": Vector3(7.75, 0, 2.1)}


# ================================================================ Pudding Falls

static func lampposts(p: Place, z: float, xs: Array, turn := 0.0) -> void:
	for x: float in xs:
		p.put("lamppost", x, z, turn)


static func pudding(p: Place) -> void:
	var W := 118
	p.size_up("pudding", Streets.edge().size.x, Streets.edge().size.y, GRASS, 6, Streets.edge().position.x, Streets.edge().position.y)
	p.tune = "town"
	# streets: Maple Street across the top, Gravy Boulevard across the bottom, Spoon Lane between them
	for z: int in [38, 66]:
		p.ground(0, z - 2, W, 8, WALK, 13)
		p.ground(0, z, W, 4, ROAD, 7)
		for i in range(2, W, 6):
			p.put("zebra", i + 1.0, z + 2.0, 90, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	p.ground(50, 42, 8, 24, WALK, 13)
	p.ground(52, 40, 4, 28, ROAD, 7)
	p.put("zebra", 49.0, 40.0, 0)
	p.put("zebra", 59.0, 68.0, 0)
	lampposts(p, 36.6, [5.0, 23.5, 39.0, 57.0, 74.0, 87.0, 99.0, 114.0])
	lampposts(p, 64.6, [4.0, 23.5, 46.0, 54.0, 79.0, 97.0, 112.0])
	lampposts(p, 43.6, [12.0, 32.0, 66.0, 92.0], 180)

	_plunketts(p)
	_hendershots(p)
	_steves(p)
	_library(p)
	_sheriff(p)
	_square(p)
	_circuit(p)
	_diner(p)
	_gulp(p)
	_lanes(p)
	_outskirts(p)
	Streets.build(p) # and all the rest of it
	p.spots.merge({"farm_road": Vector3(1.5, 0, 40.0), "stop": Vector3(56.5, 0, 36.7), "busstop": Vector3(60.4, 0, 65.7)})


static func _plunketts(p: Place) -> void:
	p.house("norb", 8, 24, 12, 10, {"c": "9aa58c", "rc": "5c4640", "chimney": true})
	p.room("norb", "Living room", 8, 28, 7, 6, Color("8f7a58"), 4, Color("b59a72"), 8)
	p.room("norb", "Kitchen", 15, 28, 5, 6, Color("c4bfa6"), 5, Color("c2b27a"), 0)
	p.room("norb", "Hall", 8, 24, 4, 4, WOODF, 1, Color("a8a07c"), 8)
	p.room("norb", "Mom's room", 12, 24, 5, 4, Color("a8848a"), 4, Color("c8a4a4"), 8)
	p.room("norb", "Bathroom", 17, 24, 3, 4, Color("b8c8c4"), 14, Color("9fbab4"), 14)
	p.door(11, 34, 0, {"id": "frontdoor", "name": "Front door", "c": "8a3a32"})
	p.door(9, 28, 0)
	p.gap(15, 30, 1, 2)
	p.door(12, 26, 1, {"id": "momdoor", "name": "Mom's room", "c": "a87a80"})
	p.door(17, 26, 1)
	p.door(20, 31, 1, {"c": "d8d2c2"})
	p.window(9, 34, 0)
	p.window(13, 34, 0)
	p.window(17, 34, 0, 1)
	p.window(20, 29, 1)
	p.window(8, 30, 1, 2)
	p.window(14, 24, 0)
	p.put("stairs_down", 8.7, 25.2, 0, {}, u("down", "Down to the basement", "", {"reach": 1.7}))
	p.put("picture", 10.6, 24.08, 0, {"c": "7a8a9a"}, u("photo", "Family photo", "Me, age nine, in a colander helmet. I've barely changed. The helmet fits better now."))
	p.put("bulb", 10.2, 26.0, 0, {"e": 0.9, "r": 4.5}, {"free": true})
	p.put("couch", 10.6, 28.65, 0, {"c": "8a6a4a"}, u("couch", "Couch", "Plastic cover still on. We're saving it for guests. We've been saving it since 1986."))
	p.put("tv", 14.35, 32.6, 270, {}, u("tv", "Television", "Mom's stories. Dr. Lance has amnesia again. Classic Lance."))
	p.put("coffee", 11.0, 30.3, 0)
	p.put("rug", 11.0, 30.5, 0, {"w": 3.6, "d": 2.4})
	p.put("armchair", 8.6, 31.4, 90, {}, u("momchair", "Mom's chair", "Mom's chair. I sat in it once. She came home and moved it back half an inch."))
	p.put("lamp", 8.5, 28.5, 0)
	p.put("plant", 14.5, 28.5)
	p.put("phone", 13.4, 28.08, 0, {}, u("phone", "Telephone", "Rotary. The government can't hack a circle."))
	p.put("fridge", 15.5, 28.5, 0, {"c": "b8c8a4"}, u("fridge", "Fridge", "Meatloaf, labeled \"NOT YOURS\". Meatloaf, labeled \"NORBERT\". A third meatloaf, unlabeled. That's for emergencies."))
	p.put("counter", 16.5, 28.35, 0, {"on": "microwave"}, u("microwave", "Microwave", "Set to 88:88. It has always been 88:88."))
	p.put("sink", 17.5, 28.35, 0, {}, u("sink", "Sink", "Eleven cups. All mine. I use one a day and I plan ahead."))
	p.put("stove", 18.45, 28.4, 0, {}, u("stove", "Stove", "Something is simmering. It's always simmering. The pot's older than I am. The pot IS the recipe."))
	p.put("counter", 19.5, 28.35, 0, {"on": "tupperware"}, u("tupper", "Tupperware", "Mom's Tupperware. Every lid is accounted for. She has a ledger."))
	p.put("table", 17.0, 31.6, 0, {"set": 1}, u("table", "Kitchen table", "She set two places. It's {clock}. She set them for breakfast."))
	p.put("chair", 16.6, 30.85, 0)
	p.put("chair", 17.6, 32.6, 180)
	p.put("bulb", 17.2, 31.2, 0, {}, {"free": true})
	p.put("chart", 15.07, 32.95, 90, {}, u("chart", "Mom's chart", "", {"reach": 1.5}))
	p.put("bed", 13.0, 25.2, 0, {"c": "b87a90"}, u("mombed", "Mom's bed", "Hospital corners. You could bounce a satellite off it."))
	p.put("dresser", 15.6, 24.35, 0, {"lamp": 1}, u("momdresser", "Mom's dresser", "Jewelry. Coupons. A bowling glove with only three fingers. Huh."))
	p.put("toilet", 17.6, 24.5, 0, {}, u("toilet", "Toilet", "The seat's got a cover. The lid's got a cover. The tank's got a cover. Mom doesn't like it to be cold."))
	p.put("basin", 18.5, 24.3, 0, {}, u("mirror", "Mirror", "I nod. He nods. Every time. One day he'll be late."))
	p.put("tub", 18.9, 27.4, 0, {"c": "ffffff"}, {"s": 0.95})
	p.put("bulb", 18.4, 25.8, 0, {"e": 0.8, "r": 4.0, "lc": "f0f4ff"}, {"free": true})
	# yard
	p.ground(11, 34, 1, 3, WALK, 13)
	p.ground(20, 28, 3, 9, Color("7c7a74"), 13)
	moms_car(p)
	p.put("mailbox", 10.4, 35.6, 0, {}, u("mailbox", "Mailbox"))
	p.put("flowerbed", 14.5, 34.5, 0, {"w": 3.6})
	p.put("flowerbed", 9.2, 34.5, 0, {"w": 1.6})
	for i in 7:
		p.put("picket", 1.5 + i, 35.5)
	for i in 5:
		p.put("picket", 12.6 + i, 35.5)
	p.put("dish", 5.0, 31.0, 160, {}, u("dish", "My satellite dish", "My array. Mom calls it \"the birdbath\". She's been FILLING it."))
	p.put("shed", 3.4, 26.4, 0, {}, u("shed", "Shed", "Two rakes and one spider. I knock first. We've got an arrangement."))
	p.put("tree", 6.0, 21.0, 0, {"n": 2})
	p.put("tree", 16.0, 20.5, 0, {"n": 3, "s": 1.2})
	p.put("tree", 2.2, 33.0, 0, {"n": 4, "s": 0.9})
	p.put("birdbath", 5.4, 34.0, 0)
	p.put("lawnchair", 6.4, 28.0, 120)
	p.put("scope", 3.6, 29.4, 20, {}, u("scope", "My telescope", "Two mugs and a drainpipe. NASA's got one that's bigger. They've got more mugs."))
	p.put("bin", 7.4, 33.4, 0, {}, u("normbin", "Trash can", "I went through it once, for clues. Everything pointed to me."))
	p.put("bin", 6.7, 33.4, 0, {"c": "4a6a8a"})
	p.spots.merge({"exmat": Study.MAT + Vector3(0, 0, 0.3), "porch": Vector3(11.5, 0, 35.2), "hall": Vector3(9.9, 0, 26.8), "yard": Vector3(5.2, 0, 29.6), "momroom": Vector3(14.6, 0, 26.2), "kitchen": Vector3(18.6, 0, 30.4), "living": Vector3(12.0, 0, 31.6), "table": Vector3(17.6, 0, 32.4), "roof": Vector3(14.0, 0, 29.0)})


static func _hendershots(p: Place) -> void:
	p.house("ida", 27, 25, 10, 9, {"c": "c0a888", "rc": "6a5a58"})
	p.room("ida", "Parlor", 27, 29, 6, 5, Color("7a5a6a"), 4, Color("a8b09a"), 8)
	p.room("ida", "Kitchenette", 33, 29, 4, 5, Color("c8c0b0"), 5, Color("b8a890"), 0)
	p.room("ida", "Observation room", 27, 25, 10, 4, WOODF, 1, Color("8a94a0"), 8)
	p.door(29, 34, 0, {"id": "idadoor", "name": "Mrs. Hendershot's door", "c": "4a6a5a"})
	p.gap(33, 31, 1, 1)
	p.door(28, 29, 0)
	p.window(27, 31, 1, 2)
	p.window(31, 34, 0)
	p.window(34, 34, 0, 2)
	p.window(27, 26, 1)
	p.window(37, 31, 1)
	p.put("armchair", 30.0, 29.8, 0, {"c": "6a7a8a"})
	p.put("couch", 27.6, 32.2, 90, {"c": "a88a7a"})
	p.put("rug", 30.0, 32.0, 0, {"w": 2.6, "d": 2.0, "c": "5a6a5a"})
	p.put("lamp", 32.5, 29.5)
	p.put("picture", 31.0, 29.08, 0, {"c": "9a8a6a", "w": 0.8}, u("idapic", "Portrait of a gnome", "It's an oil painting. Of a gnome. He looks disappointed in me specifically."))
	p.put("stove", 34.0, 29.4, 0)
	p.put("sink", 35.0, 29.35, 0)
	p.put("fridge", 36.4, 29.5, 0)
	p.put("table", 35.0, 32.0, 0, {"w": 1.0, "d": 0.8})
	p.put("chair", 35.0, 31.25, 0)
	p.put("desk", 31.5, 25.5, 0, {}, u("idalog", "Mrs. Hendershot's logbooks"))
	p.put("chair", 31.5, 26.4, 180)
	p.put("bed", 36.35, 27.55, 0, {"c": "7a8a9a"}, u("idabed", "Mrs. Hendershot's bed", "One pillow. One blanket. Binoculars on the headboard. She can do the street lying down."))
	p.things.idabed.erase("kind") # nothing's hidden in it: what's in the drawers of a town that's already going mustn't move
	p.put("filing", 33.2, 25.4, 0)
	p.put("filing", 33.8, 25.4, 0)
	p.put("shelf", 35.5, 25.3, 0, {"of": "books", "n": 9})
	p.put("cork", 28.4, 25.09, 0, {}, u("idaboard", "Mrs. Hendershot's board", "String, photos, arrows. Mostly about leaf blowers. Her technique is flawless.", {"free": true}))
	p.put("bulb", 31.0, 27.0, 0, {"e": 1.0}, {"free": true})
	p.put("bulb", 35.0, 31.0, 0, {"e": 0.8, "r": 5.0}, {"free": true})
	p.ground(29, 34, 1, 3, WALK, 13)
	p.put("mailbox", 30.6, 35.6, 0, {"c": "7a4a4a"})
	var at := [Vector2(26.0, 35.0), Vector2(27.4, 35.3), Vector2(32.0, 35.2), Vector2(33.2, 34.9), Vector2(34.6, 35.3), Vector2(36.0, 35.0), Vector2(25.4, 33.2), Vector2(38.0, 34.2), Vector2(38.4, 32.0)]
	for i in at.size():
		p.put("gnome", at[i].x, at[i].y, 200 + i * 9, {"c": ["a63a32", "3a6aa6", "4a8a4a", "c8a03a"][i % 4]}, u("gnome%d" % i, "Gnome", ["He's facing the sky. They're ALL facing the sky.", "This one has a name tag. \"Klaus\". Respect.", "Its little eyes follow you. Down, mostly.", "Ceramic. Or is that what they want me to knock on."][[0, 2, 1, 3, 0, 2, 0, 3, 2][i]], {"free": true})) # the one in the hat is Klaus
	p.put("fedora", at[2].x, at[2].y, 0, {}, {"free": true, "y": 0.5, "s": 0.42})
	p.put("flowerbed", 32.6, 34.5, 0, {"w": 5.0})
	p.put("hedge", 24.5, 30.5, 90)
	p.put("hedge", 24.5, 29.5, 90)
	p.put("hedge", 24.5, 31.5, 90)
	p.put("birdbath", 38.6, 29.0)
	p.put("sprinkler", 39.2, 34.7, 0, {}, u("sprinkler", "Sprinkler", "Mrs. Hendershot's sprinkler. It does the whole lawn. It's done me.", {"free": true, "reach": 1.4}))
	p.set_meta("water", p.put("sprinklerwater", 39.2, 34.7, 0, {}, {"free": true}))
	p.put("skycam", 37.7, 32.6, 40, {}, u("skycam", "A camera on a pole", "\"WPUD SKYCAM 1.\" It's for looking at the sky. It's looking at the lawn."))
	p.put("tree", 39.0, 26.0, 0, {"n": 6})
	p.put("bush", 26.3, 29.0, 0, {"flowers": "d87a9a"})
	p.spots.merge({"gnomes": Vector3(31.0, 0, 35.6), "ida": Vector3(30.4, 0, 33.0), "idadesk": Vector3(31.0, 0, 26.6)})


static func _steves(p: Place) -> void:
	p.house("steve", 42, 26, 8, 8, {"c": "a8a8a0", "rc": "4a5058"})
	p.room("steve", "A Normal Living Room", 42, 26, 8, 8, Color("8a8a7a"), 4, Color("a8a498"), 0)
	p.door(45, 34, 0, {"id": "stevedoor", "name": "Regular Steve's door", "c": "6a6a6a"})
	p.window(43, 34, 0)
	p.window(48, 34, 0)
	p.put("fridge", 42.6, 26.6, 0, {}, u("stevefridge", "Steve's fridge", "It's full of batteries. Sorted by flavor."))
	p.put("tv", 44.6, 26.5, 180, {}, u("stevetv", "Steve's TV", "It's facing the wall. A note says: \"HUMANS WATCH THIS BOX.\""))
	p.put("toilet", 47.0, 29.6, 0, {}, u("stevetoilet", "Steve's toilet", "In the living room. With a place mat."))
	p.put("chair", 46.0, 30.4, 90)
	p.put("table", 47.4, 30.9, 0, {"w": 1.0, "d": 0.7})
	p.put("couch", 43.2, 30.5, 270, {"c": "7a8a9a"}, u("stevecouch", "Steve's couch", "The price tag's on. So is the shrink wrap. So is a receipt in a language made of dots."))
	p.put("lamp", 49.4, 26.6)
	p.put("lamp", 49.4, 27.4)
	p.put("lamp", 49.4, 28.2, 0, {}, u("stevelamps", "Lamps", "Three lamps, in a line, all watching the toilet."))
	p.put("picture", 47.4, 26.08, 0, {"w": 0.7, "c": "c8c4b4"}, u("stevepic", "Framed picture", "It's the photo that comes with the frame. He's written \"MY WIFE, LINDA\" on it."))
	p.put("mower", 40.8, 33.6, 90, {}, u("mower", "Steve's mower", "He mows the lawn at 3 AM. Twelve minutes. Then he mows the driveway. Nine minutes. It's shorter."))
	p.ground(45, 34, 1, 3, WALK, 13)
	p.put("mailbox", 46.6, 35.6, 0, {"c": "5a5a5a"}, u("stevebox", "Steve's mailbox", "\"REGULAR STEVE. HUMAN. NO JUNK MAIL.\""))
	p.put("tree", 41.0, 23.0, 0, {"n": 8})
	p.spots.merge({"steve": Vector3(47.8, 0, 35.2), "steve_in": Vector3(45.6, 0, 32.4)})


static func _library(p: Place) -> void:
	p.house("library", 60, 24, 13, 11, {"c": "9a6a52", "p": 2, "rc": "6a6660", "roof": "flat"})
	p.room("library", "Pudding Falls Library", 60, 24, 13, 11, Color("7f6a50"), 1, Color("a89a7c"), 17)
	p.door(66, 35, 0, {"id": "libdoor", "name": "Library", "c": "5a3a2a"})
	p.window(62, 35, 0, 2)
	p.window(69, 35, 0, 2)
	p.window(73, 28, 1, 3)
	p.put("board", 66.5, 35.1, 0, {"t": "LIBRARY", "w": 3.4, "c": "4a3a30"}, {"free": true})
	for i in 3:
		p.put("bigshelf", 62.3 + i * 0.0, 26.8 + i * 2.2, 0, {"w": 3.0, "of": "books", "n": i, "c": "5a4030"})
		p.put("bigshelf", 66.4, 26.8 + i * 2.2, 0, {"w": 3.0, "of": "books", "n": i + 4, "c": "5a4030"}, u("libshelf%d" % i, "Shelf", ["Self help. I don't need help, and I don't need a self.", "Local history. Four copies of \"Pudding: The Man, The Falls\".", "UFOs. Filed under Fiction. FICTION."][i]))
	p.put("bar", 70.4, 33.2, 0, {"w": 2.6, "c": "6a4a34", "p": 17, "wood": 1, "till": 1})
	p.put("desk", 71.4, 25.4, 0, {"c": "6a5a44"}, u("microfilm", "Microfilm reader"))
	p.put("copier", 69.4, 24.6, 0, {}, u("copier", "Photocopier", "Ten cents a page. I've been banned from the lid since the \"face incident\"."))
	p.put("table", 63.0, 33.2, 0, {"w": 2.0, "d": 1.0})
	p.put("chair", 62.4, 32.3, 0)
	p.put("chair", 63.8, 32.3, 0)
	p.put("plant", 72.5, 28.5)
	for q: Vector2 in [Vector2(63, 29), Vector2(67, 32), Vector2(70.5, 28)]:
		p.put("tube", q.x, q.y, 0, {"lc": "ffe8c0", "e": 1.2}, {"free": true})
	p.ground(66, 35, 1, 2, WALK, 13)
	p.put("bench", 63.0, 36.0, 0)
	p.put("bush", 61.0, 35.7)
	p.put("bush", 72.0, 35.7)
	p.spots.merge({"quill": Vector3(70.4, 0, 32.3), "library": Vector3(67.0, 0, 34.2)})


static func _sheriff(p: Place) -> void:
	p.house("cops", 77, 26, 10, 9, {"c": "a89a80", "p": 2, "rc": "5a5a5a", "roof": "flat"})
	p.room("cops", "Sheriff's office", 77, 26, 6, 9, Color("8a8a80"), 5, Color("9aa094"), 0)
	p.room("cops", "The cells", 83, 26, 4, 9, Color("7a7a74"), 13, Color("8a8a84"), 2)
	p.gap(83, 32, 1, 2)
	p.door(79, 35, 0, {"id": "copdoor", "name": "Sheriff's office", "c": "4a5a6a"})
	p.window(81, 35, 0)
	p.window(77, 29, 1, 2)
	p.put("board", 80.0, 35.1, 0, {"t": "SHERIFF", "w": 3.2, "c": "3a3a30", "tc": "e8c850"}, {"free": true})
	p.put("desk", 79.6, 29.0, 0)
	p.put("chair", 79.6, 28.1, 0)
	p.put("filing", 77.5, 26.5, 0, {}, u("swampfile", "Filing cabinet", "212 files. Every one says \"SWAMP GAS\". One's for a stolen bicycle."))
	p.put("filing", 78.1, 26.5, 0)
	p.put("poster", 81.4, 26.08, 0, {"c": "d8ceb0", "t": "WANTED\nA NAP", "px": 0.16, "tc": "3a2a20"}, u("wanted", "Wanted poster", "\"WANTED: A MAN.\" The Sheriff drew it himself. He's had four calls. All about me."))
	p.put("counter", 82.3, 26.5, 0, {"on": "coffee"}, u("copcoffee", "Coffee", "It's decaf. In a POLICE station. No wonder it's always swamp gas."))
	for i in 4:
		p.put("cellbars", 83.5 + i, 31.0, 0, {}, u("celldoor", "Cell door", "Locked. There's a bed in there, with a pillow. That's nicer than mine.") if i == 1 else {})
	p.pens.append({"in": Rect2(83, 26, 4, 5.1), "out": Vector3(85.0, 0, 32.4), "shut": true}) # a save from when anybody could walk in
	p.put("bed", 86.2, 27.6, 0, {"c": "6a6a6a"})
	p.put("toilet", 83.8, 26.6, 0)
	p.put("tube", 80.0, 30.5, 0, {}, {"free": true})
	p.put("tube", 85.0, 32.5, 0, {"e": 0.9}, {"free": true})
	p.ground(79, 35, 1, 2, WALK, 13)
	p.ground(87, 26, 4, 10, Color("7c7a74"), 13)
	p.put("car", 89.0, 31.5, 0, {"c": "d8d4c4", "police": 1}, u("copcar", "Cruiser", "There's a pillow on the dash. And a second, smaller pillow for his hat."))
	p.spots.merge({"sheriff": Vector3(79.6, 0, 30.4), "copshop": Vector3(80.4, 0, 33.6)})


static func _square(p: Place) -> void:
	p.ground(92, 25, 9, 12, Color("9a968a"), 14)
	p.put("statue", 96.5, 29.5, 0, {}, u("statue", "Ezekiel Pudding", "Our founder. He discovered the falls by going over them."))
	p.put("bench", 93.2, 26.9, 90) # clear of where Ezekiel lies down (extras/right_time.gd)
	p.put("bench", 93.2, 32.0, 90)
	p.put("bench", 99.8, 30.0, 270)
	p.put("fedora", 96.5, 29.5, 0, {}, {"free": true, "y": 3.0, "s": 1.2})
	p.put("mayor", 98.6, 32.0, 330, {}, u("mayor", "The mayor", "Our mayor. He's never lied to me. He's never said anything to me."))
	p.put("pigeon", 94.6, 33.4, 60, {"fake": 1}, u("pigeon", "Pigeon", "It's looking at me. It's ALWAYS looking at me. It has a serial number.", {"free": true}))
	for q: Array in [[94.0, 30.6, 20], [97.4, 33.6, 200], [98.4, 28.0, 130]]:
		p.put("pigeon", q[0], q[1], q[2], {}, {"free": true})
	p.put("newsbox", 92.6, 35.4, 0, {}, u("newsbox", "Pudding Post"))
	p.put("flowerbed", 96.5, 27.0, 0, {"w": 3.0})
	p.put("tree", 93.4, 25.6, 0, {"n": 11, "s": 0.9})
	p.put("tree", 99.6, 25.8, 0, {"n": 12, "s": 0.9})
	p.spots.merge({"square": Vector3(96.5, 0, 33.5), "square2": Vector3(82.4, 0, 65.6)})


static func _circuit(p: Place) -> void:
	p.house("circuit", 103, 25, 12, 10, {"c": "b0503a", "p": 9, "rc": "4a4a4e", "roof": "flat"})
	p.room("circuit", "Circuit Barn", 103, 25, 12, 10, Color("9a9484"), 5, Color("b8b4a0"), 0)
	p.door(108, 35, 0, {"id": "barndoor", "name": "Circuit Barn", "c": "3a4a5a"})
	p.window(104, 35, 0, 3)
	p.window(110, 35, 0, 4)
	p.put("board", 108.5, 35.1, 0, {"t": "CIRCUIT BARN", "w": 5.6, "c": "2a3a5a", "tc": "ffd040", "glow": "ffb060"}, {"free": true})
	p.put("shelf", 104.0, 25.35, 0, {"of": "parts"}, u("parts", "Parts", "Diodes, 12 cents each. I bought one in March. I'm not made of diodes."))
	p.put("shelf", 105.3, 25.35, 0, {"of": "parts", "n": 2})
	p.put("shelf", 106.6, 25.35, 0, {"of": "tapes"}, u("tapes", "Blank tapes", "Blank tapes. Or are they. I've listened to forty so far."))
	p.put("bigshelf", 105.2, 29.0, 0, {"w": 2.4, "n": 3})
	p.put("bigshelf", 105.2, 31.8, 0, {"w": 2.4, "n": 5})
	p.put("bar", 111.4, 29.4, 0, {"w": 3.2, "c": "3a5a7a", "till": 1, "p": 0})
	p.put("tv", 109.0, 25.6, 0)
	p.put("arcade", 114.4, 26.0, 0, {}, u("arcade", "Space Raccoon", "High score: TRU. That's me. TRU, TRU, TRU, BRD. ...BRD?"))
	p.put("workbench", 111.8, 25.45, 0)
	p.put("tube", 105.5, 30.0, 0, {}, {"free": true})
	p.put("tube", 111.5, 30.5, 0, {}, {"free": true})
	p.ground(108, 35, 1, 2, WALK, 13)
	p.put("dish", 114.0, 22.5, 200)
	p.put("vending", 103.6, 35.45, 0, {"t": "FIZZ", "c": "3a8a4a"}, u("fizz", "Mountain Fizz machine", "75 cents. I carry four quarters at all times. The fourth one's in case of inflation."))
	p.spots.merge({"kiran": Vector3(111.4, 0, 28.5), "circuit": Vector3(110.0, 0, 31.5)})


static func _diner(p: Place) -> void:
	p.house("diner", 8, 53, 14, 10, {"c": "b8c4c4", "p": 9, "rc": "a04038", "roof": "flat"})
	p.room("diner", "The Greasy Comet", 8, 56, 14, 7, Color("c8c4b8"), 5, Color("8ab0a8"), 14)
	p.room("diner", "Diner kitchen", 8, 53, 14, 3, Color("a8a49a"), 14, Color("b8b8b0"), 14)
	p.door(15, 63, 0, {"id": "dinerdoor", "name": "The Greasy Comet", "c": "a8443a"})
	p.door(20, 56, 0)
	p.window(9, 63, 0, 5)
	p.window(17, 63, 0, 4)
	p.window(22, 58, 1, 3)
	p.put("board", 13.5, 63.1, 0, {"t": "THE GREASY COMET", "w": 7.0, "c": "8a2f2a", "tc": "ffe08a", "glow": "ff8a6a"}, {"free": true})
	p.put("bar", 12.0, 57.8, 0, {"w": 5.0, "till": 1, "pie": 1})
	for i in 4:
		p.put("stool", 10.2 + i * 1.1, 58.7, 0)
	p.put("booth", 9.0, 61.2, 0)
	p.put("booth", 11.6, 61.2, 0)
	p.put("booth", 18.6, 61.2, 0)
	p.put("booth", 21.0, 61.2, 0, {}, u("booth", "Corner booth", "My booth. Reserved. By me. With a sign I made.")) # booth four, whenever somebody says a number
	p.put("jukebox", 17.6, 56.4, 0, {}, u("jukebox", "Jukebox", "Every song is \"Achy Breaky Orbit\". Someone reprogrammed it."))
	p.put("stove", 9.5, 53.5, 0)
	p.put("stove", 10.4, 53.5, 0)
	p.put("sink", 11.6, 53.45, 0)
	p.put("counter", 12.6, 53.45, 0)
	p.put("fridge", 14.0, 53.5, 0, {"c": "a8b0b4"}, u("dinerfridge", "Walk-in, sort of", "Forty pies and a sign: \"THIRTY NINE PIES\". Somebody's counting wrong. Or right."))
	p.put("fridge", 15.4, 53.5, 0, {"c": "e4e8e8"}, u("dinerfreezer", "Wanda's freezer", "There's a note on it. \"DON'T.\" That's the whole note."))
	for x: float in [10.5, 15.0, 19.5]:
		p.put("bulb", x, 60.0, 0, {"lc": "ffe0b0", "e": 1.3, "r": 6.0}, {"free": true})
	p.put("bulb", 13.0, 54.6, 0, {"e": 0.8, "r": 5.0}, {"free": true})
	p.ground(15, 63, 1, 1, WALK, 13)
	p.put("sign", 23.2, 63.6, 0, {"t": "ALL YOU CAN EAT\nTENDERS *", "w": 2.0, "h": 1.0, "y": 0.8, "px": 0.26, "c": "8a2f2a"}, u("dinerstar", "All you can eat", "All I can eat? They've got no idea what they've said."))
	p.put("bags", 6.6, 54.5)
	p.put("bin", 6.8, 56.0, 0, {}, u("dinerbin", "Diner dumpster", "Somebody ate the whole trash bag. Not what's in it. The bag."))
	p.ground(0, 52, 8, 12, Color("6a6862"), 7)
	p.put("car", 2.6, 60.5, 0, {"c": "4a5a7a"})
	p.spots.merge({"wanda": Vector3(12.4, 0, 56.8), "diner": Vector3(15.4, 0, 61.6), "booth": Vector3(21.0, 0, 60.0)})


static func _gulp(p: Place) -> void:
	p.house("gulp", 28, 53, 10, 8, {"c": "c8c0a8", "p": 13, "rc": "3a6a4a", "roof": "flat"})
	p.room("gulp", "Gulp 'n' Go", 28, 53, 10, 8, Color("b0aca0"), 5, Color("a8b8a8"), 0)
	p.door(32, 61, 0, {"id": "gulpdoor", "name": "Gulp 'n' Go", "c": "4a7a5a"})
	p.window(29, 61, 0, 3)
	p.window(34, 61, 0, 3)
	p.put("board", 33.0, 61.1, 0, {"t": "GULP 'N' GO", "w": 5.0, "c": "2f5a3a", "tc": "f0e060", "glow": "a0ffb0"}, {"free": true})
	p.put("cooler", 29.4, 53.5, 0, {}, u("cooler", "Cooler", "Every drink here is blue. None of them are blue flavored."))
	p.put("cooler", 31.6, 53.5, 0, {}, u("bt_cooler", "The other cooler", "These are the same drinks as in that one. They've been separated."))
	p.put("bigshelf", 30.4, 56.8, 0, {"w": 2.6, "n": 1}, u("snacks", "Snack aisle", "Corn Nuggets, Nugget Corns, and Corn. The three food groups."))
	p.put("bigshelf", 34.0, 56.8, 0, {"w": 2.2, "n": 7})
	p.put("bar", 36.2, 59.0, 90, {"w": 2.4, "c": "4a6a4a", "till": 1, "p": 0})
	p.put("tube", 31.0, 57.5, 0, {}, {"free": true})
	p.put("tube", 35.5, 57.5, 0, {}, {"free": true})
	p.ground(26, 61, 22, 3, Color("6a6862"), 7)
	p.ground(39, 52, 10, 12, Color("6a6862"), 7)
	p.put("pump", 42.0, 57.5, 0, {}, u("pump", "Gas pump", "$1.09. Yesterday it was $1.08. I don't drive. I just think somebody should be watching."))
	p.put("pump", 45.4, 57.5, 0)
	p.put("helium", 36.4, 52.5, 180, {}, u("pump4", "Pump four", "There's a pump back here. It has a smiley face. I don't trust it."))
	p.put("car", 43.7, 57.6, 0, {"c": "c8a84a"}, u("bradvan", "Brad's hatchback", "Bumper sticker: \"DEBUNK'D with BRAD\". I will not be keying it. I will be THINKING about keying it."))
	p.put("sign", 47.6, 62.6, 0, {"t": "GAS\nBAIT\nPERMS", "w": 1.6, "h": 1.5, "y": 2.0, "px": 0.36, "c": "2f5a3a"}, u("gassign", "Sign", "You can get all three at once if you ask for \"the Tuesday\"."))
	p.spots.merge({"dot": Vector3(37.2, 0, 59.0), "gulp": Vector3(33.0, 0, 59.4), "brad": Vector3(41.0, 0, 60.4)})


static func _lanes(p: Place) -> void:
	p.house("lanes", 60, 49, 21, 14, {"c": "7a5a80", "p": 2, "rc": "4a4a52", "roof": "flat"})
	p.room("lanes", "Pudding Lanes", 60, 49, 15, 14, Color("6a5a6a"), 4, Color("7a8aa0"), 8)
	p.room("lanes", "Staff only", 75, 49, 6, 14, Color("7a7872"), 13, Color("8a847c"), 2)
	p.door(68, 63, 0, {"id": "lanesdoor", "name": "Pudding Lanes", "c": "6a3a6a"})
	p.door(75, 59, 1, {"id": "staffdoor", "name": "Staff only", "lock": "\"STAFF ONLY\". And under it, in Mom's handwriting: \"THIS MEANS YOU, NORBERT.\" ...What?", "c": "5a5a4a"})
	p.window(62, 63, 0, 3)
	p.window(71, 63, 0, 3)
	p.put("board", 68.5, 63.1, 0, {"t": "PUDDING LANES", "w": 7.0, "h": 0.8, "px": 0.5, "c": "3a2a5a", "tc": "ff9ad0", "glow": "ff7ac0"}, {"free": true})
	for i in 5:
		p.put("lane", 61.6 + i * 2.0, 54.4, 0, {"len": 8.0})
		p.put("pins", 61.6 + i * 2.0, 50.0, 0, {"t": str(i + 9), "c": "3a5a7a" if i != 4 else "6a3a7a"})
	p.put("ballrack", 73.6, 56.2, 270, {}, u("balls", "Bowling balls", "Mom's ball has her name on it. And four finger holes."))
	p.put("bar", 72.8, 61.4, 90, {"w": 2.2, "c": "6a4a8a", "till": 1, "p": 17})
	p.put("trophies", 71.9, 49.4, 0, {}, u("trophies", "League trophies"))
	p.put("booth", 62.0, 60.9, 90, {"c": "4a6a8a"})
	p.put("arcade", 60.6, 58.6, 90, {"t": "ALLEY CAT", "c": "7a3a3a", "still": true}, u("alleycat", "Alley Cat", "Out of order since the alley cat got in. He's got the high score."))
	for q: Vector2 in [Vector2(63, 60), Vector2(68, 60), Vector2(72, 54)]:
		p.put("bulb", q.x, q.y, 0, {"lc": "ffc0e0", "e": 1.3, "r": 7.0}, {"free": true})
	p.put("tube", 65.6, 52.0, 0, {"lc": "c0d0ff"}, {"free": true})
	p.put("crate", 79.8, 50.0)
	p.put("crate", 79.0, 50.2, 20)
	p.put("boxes", 80.0, 61.8, 0, {"t": "PINS\n(SPARE)"})
	p.put("workbench", 77.0, 49.45, 0)
	p.put("pad", 78.4, 55.6, 0, {}, u("lanepad", "Lane 13", "", {"reach": 1.5, "free": true}))
	p.put("notice", 80.92, 55.6, 270, {"t": "LANE 13\nSHOES REQUIRED\nATMOSPHERE PROVIDED", "w": 1.6, "h": 0.8, "px": 0.13}, {"free": true})
	p.put("bulb", 78.0, 58.5, 0, {"lc": "d0b0ff", "e": 1.0}, {"free": true})
	p.ground(56, 63, 26, 1, Color("6a6862"), 7)
	p.put("car", 58.4, 58.6, 0, {"c": "5a3a4a"})
	p.spots.merge({"lanes": Vector3(68.5, 0, 61.6), "bowl": Vector3(69.6, 0, 59.4), "shoes": Vector3(71.6, 0, 61.4), "staff": Vector3(77.6, 0, 58.6), "momlane": Vector3(67.6, 0, 58.9)})


static func _outskirts(p: Place) -> void:
	# the park between the streets
	p.ground(10, 47, 34, 1, Color("8a7a5a"), 12)
	p.ground(26, 44, 1, 6, Color("8a7a5a"), 12)
	for j in range(45, 51):
		for i in range(34, 44):
			if Vector2(i - 38.5, (j - 47.5) * 1.5).length() < 4.2:
				p.ground(i, j, 1, 1, Color("5a8494"), Place.OPEN if Vector2(i - 38.5, (j - 47.5) * 1.5).length() < 2.9 else 19) # there's ice round the edge, in winter
				p.block(Vector3(i + 0.5, 0, j + 0.5), Vector3(1, 1, 1))
	p.put("sign", 33.0, 44.8, 0, {"t": "DUCK POND\nNO DUCKS", "w": 1.7, "h": 0.8, "y": 0.8, "px": 0.26}, u("duckpond", "Duck Pond", "There used to be ducks. Then one night, no ducks. The Sheriff wrote \"MIGRATED (GAS)\"."))
	p.put("swing", 18.0, 45.4, 0, {"bare": 1}, u("swing", "Swings", "I hold the record. It was not a height record."))
	p.put("slide", 11.2, 46.0, 0)
	p.put("bench", 22.5, 45.0, 0)
	p.put("bench", 30.5, 48.6, 180)
	var trees := [Vector2(9, 46), Vector2(29.0, 45.4), Vector2(24.4, 50.2), Vector2(16.4, 50.0), Vector2(46.8, 45.6), Vector2(46.4, 49.8), Vector2(5.4, 47.6)]
	for i in trees.size():
		p.put("tree", trees[i].x, trees[i].y, 0, {"n": 20 + i, "s": 0.9 + (i % 3) * 0.15})
	# the lot by the water tower
	p.put("watertower", 92.0, 56.0, 0, {}, u("watertower", "Water tower", "\"PUDDING FALLS\". It's not a warning. It's just the name.", {"reach": 2.6}))
	for i in 9:
		p.put("chainlink", 87.5 + i, 61.5)
	p.put("sign", 98.4, 62.0, 0, {"t": "DANGER\nWATER", "w": 1.4, "h": 0.8, "y": 1.0, "c": "a83a30", "px": 0.28})
	# bingo hall that is always shut, and the bus stop
	p.house("bingo", 102, 51, 12, 10, {"c": "c4b8a0", "p": 9, "rc": "5a6a7a"})
	p.room("bingo", "Bingo hall", 102, 51, 12, 10, WOODF, 1, Color("b0a890"), 0)
	p.door(107, 61, 0, {"id": "bingodoor", "name": "Bingo hall", "lock": "Closed. \"BINGO CANCELED, NUMBERS MISSING.\"", "c": "4a5a7a"})
	p.window(103, 61, 0, 3)
	p.window(110, 61, 0, 3)
	p.put("board", 108.0, 61.52, 0, {"t": "BINGO", "w": 2.8, "c": "4a5a7a", "y": 0.12}, {"free": true, "y": 2.9})
	for i in 3:
		p.put("pew", 105.0, 55.0 + i * 1.4, 180)
		p.put("pew", 110.5, 55.0 + i * 1.4, 180)
	p.put("podium", 108.0, 52.6, 0)
	# road out to the farm
	p.put("sign", 2.4, 36.2, 0, {"t": "< TILLERY FARM\n  SPACE, NONE", "w": 2.4, "h": 0.8, "y": 1.1, "px": 0.24}, u("farmsign", "Road to Tillery Farm", "", {"reach": 1.8}))
	p.put("sign", Streets.edge().end.x - 3.0, 62.6, 0, {"t": "NOW LEAVING\nPUDDING FALLS\nWHY", "w": 2.2, "h": 1.1, "y": 1.0, "px": 0.24}, u("leaving", "Town line", "I've never been past this sign. There's nothing out there but Ohio."))
	p.put("stop", 50.6, 42.8, 0)
	p.put("stop", 57.4, 64.4, 0)
	p.put("busstop", 60.6, 65.0, 0, {}, u("busstop", "Bus stop", "The Number 9. It goes to Route 9. Somebody got PAID to think of that.", {"reach": 2.2}))
	p.put("hydrant", 38.6, 42.6, 0)
	p.put("hydrant", 84.6, 64.4, 0)
	for x: float in [14.0, 34.0, 62.0, 82.0, 104.0]:
		p.put("pole", x, 44.4, 0, {"t": "LOST CAT\nMOOD: ALSO\nLOST" if x == 34.0 else ("MISSING:\nMY FAITH IN\nTHE SHERIFF" if x == 82.0 else "")})
	for q: Array in [[53.0, 47.4, 0, "5a7a8a"], [55.0, 52.8, 180, "a89a7a"], [53.0, 58.2, 0, "6a4a4a"]]: # on Spoon Lane, where nobody drives
		p.put("car", q[0], q[1], q[2], {"c": q[3]})
	# trees round the edges, so that the town has an end
	var rng := RandomNumberGenerator.new()
	rng.seed = 77
	for i in 60:
		var at := Vector2(rng.randf_range(1.5, 116.5), rng.randf_range(1.5, 19.0))
		p.put("pine" if rng.randf() < 0.55 else "tree", at.x, at.y, 0, {"n": i % 5, "s": [0.9, 1.05, 1.2][i % 3]})
	for i in 26:
		var at := Vector2(2.0 + i * 4.5 + rng.randf() * 2.0, rng.randf_range(73.4, 77.0))
		if Streets.STAGE < 1 or i % 3 != 1 and (at.x < 49 or at.x > 59): p.put("pine" if i % 2 else "tree", at.x, at.y, 0, {"n": i % 5, "s": 0.8}) # not a hedge of them: there's a street behind
	for q: Vector2 in [Vector2(64.4, 46), Vector2(70, 45.6), Vector2(78, 46.2), Vector2(88, 46), Vector2(100, 46.4), Vector2(112, 46), Vector2(83.6, 52), Vector2(84.4, 58), Vector2(99.6, 55), Vector2(74.6, 22), Vector2(88.4, 22), Vector2(101.4, 22)]:
		p.put("tree", q.x, q.y, 0, {"n": int(q.x) % 7, "s": 1.0})
	for i in 18:
		p.put("bush", rng.randf_range(60, 114), rng.randf_range(45.6, 48.4), 0, {"flowers": ["d87a9a", "e8d05a", "e8e4d8"][i % 3]} if i % 2 else {})


# ================================================================ Tillery Farm

static func farm(p: Place) -> void:
	p.size_up("farm", 66, 52, Color("6b7842"), 6)
	p.tune = "farm"
	var dirt := Color("8a7050")
	p.ground(0, 40, 66, 4, dirt, 12)
	p.ground(16, 20, 4, 20, dirt, 12)
	p.ground(4, 18, 18, 6, dirt, 12)
	p.house("barn", 4, 5, 14, 12, {"c": "93402f", "p": 17, "rc": "4a4446"})
	p.room("barn", "Barn", 4, 5, 14, 12, Color("9a8250"), 12, Color("7a5238"), 17)
	p.door(10, 17, 0, {"id": "barnin", "name": "Barn", "c": "b8b0a0"})
	p.gap(11, 17, 0, 1)
	p.window(5, 17, 0)
	p.window(15, 17, 0)
	p.put("hay", 5.4, 6.4)
	p.put("hay", 7.0, 6.3)
	for q: Vector2 in [Vector2(9.0, 6.0), Vector2(10.2, 6.0), Vector2(16.8, 6.4), Vector2(16.8, 7.6), Vector2(5.0, 15.6)]:
		p.put("baleblock", q.x, q.y)
	p.put("tractor", 14.6, 13.4, 20, {}, u("tractor", "Tractor", "The tractor runs. Gus says it runs away, mostly."))
	p.put("workbench", 12.4, 5.5, 0, {}, u("farmbench", "Gus's bench", "WD-40, a hammer, and a book: \"So You've Been Abducted\". The bookmark's on page two."))
	p.put("trough", 6.0, 12.6, 0)
	p.put("cow", 6.6, 10.6, 100, {"t": "46"}, u("cow46", "Cow 46", "Tag 46. She's seen things. She won't blink about it."))
	p.put("bulb", 11.0, 11.0, 0, {"e": 1.8, "r": 9.0}, {"free": true})
	p.put("silo", 22.5, 9.0, 0, {}, u("silo", "Silo", "Shaped like a rocket. Doesn't work like one. I've tried.", {"reach": 2.3}))
	p.put("windmill", 27.5, 7.0, 0)
	p.put("cowstack", 25.0, 27.5, 30, {"n": 4}, u("cowstack", "Stack of cows", "Four cows. Vertical. They seem okay with it.", {"reach": 1.7}))
	for i in 7:
		p.put("rail", 5.0 + i * 2.0, 26.0)
	for i in 6:
		p.put("rail", 4.0, 27.0 + i * 2.0, 90)
	for q: Array in [[8.0, 30.0, 40], [11.5, 33.0, 200], [7.0, 35.5, 300]]:
		p.put("cow", q[0], q[1], q[2], {"c": "c09a78"} if q[2] == 200 else {})
	p.put("trough", 13.0, 28.4, 90)
	p.put("scarecrow", 27.6, 23.4, 20, {}, u("scarecrow", "Scarecrow", "We dress alike. I dressed first."))
	p.put("mailbox", 21.0, 39.2, 0, {"c": "8a4a3a"})
	p.put("sign", 23.6, 39.0, 0, {"t": "CORN MAZE\nADULTS $2\nNORBERT $4", "w": 2.0, "h": 1.1, "y": 0.9, "px": 0.24}, u("mazesign", "Corn maze sign", "Four dollars. Because of last year. I maintain that I was not lost, I was camping."))
	p.put("sign", 63.0, 39.0, 0, {"t": "PUDDING FALLS >", "w": 2.4, "h": 0.6, "y": 1.1, "px": 0.26}, u("townsign", "Road back to town", "", {"reach": 1.8}))
	# the corn, with a path that wanders to a clearing nobody cut
	var paths: Array = [Rect2i(33, 33, 2, 6), Rect2i(33, 31, 12, 2), Rect2i(43, 24, 2, 9), Rect2i(36, 24, 8, 2), Rect2i(36, 17, 2, 8), Rect2i(36, 17, 5, 2), Rect2i(52, 31, 2, 6), Rect2i(44, 35, 10, 2), Rect2i(43, 31, 2, 5), Rect2i(52, 20, 8, 2), Rect2i(52, 21, 2, 11)]
	for j in range(6, 21):
		for i in range(34, 54):
			var r := Vector2(i - 43.5, (j - 13.5) * 1.05).length()
			if r < 6.4:
				paths.append(Rect2i(i, j, 1, 1))
	p.corn(30, 4, 34, 35, paths)
	p.ground(30, 4, 34, 35, Color("7a6a40"), 12)
	for j in range(6, 21):
		for i in range(34, 54):
			var r := Vector2(i + 0.5 - 43.5, (j + 0.5 - 13.5) * 1.05).length()
			if r < 6.4:
				var on := fmod(r, 2.2) < 1.1
				p.ground(i, j, 1, 1, Color("c0a458") if on else Color("8f8446"), 12 if on else 6) # 12 is trodden flat, so it shows through snow
	p.put("sign", 43.5, 8.4, 0, {"t": "SORRY ABOUT\nTHE COW", "w": 1.8, "h": 0.8, "y": 0.8, "px": 0.26, "c": "5a4a7a"}, u("sorry", "Small polite sign", "It's laminated. They have a laminator."))
	p.put("lamppost", 20.8, 25.0, 270)
	p.put("lamppost", 30.6, 40.6, 180)
	p.put("tree", 2.0, 46.0, 0, {"n": 1})
	for i in 14:
		p.put("tree" if i % 3 else "pine", 3.0 + i * 4.6, 47.5 + (i % 3) * 1.4, 0, {"n": i % 6})
	for q: Vector2 in [Vector2(2, 3), Vector2(20.5, 3.0), Vector2(24, 14), Vector2(30.6, 20.4), Vector2(2.0, 20)]:
		p.put("tree", q.x, q.y, 0, {"n": int(q.x) % 5, "s": 1.1})
	p.spots = {"arrive": Vector3(62.0, 0, 41.5), "gus": Vector3(18.6, 0, 26.0), "stack": Vector3(24.0, 0, 29.6), "circle": Vector3(43.5, 0, 13.5), "maze": Vector3(34.0, 0, 38.6), "barn": Vector3(11.0, 0, 12.8), "field": Vector3(9.0, 0, 32.0)}


# ================================================================ the ship

static func ship(p: Place) -> void:
	p.size_up("ship", 64, 38, Color("07060c"), 0)
	p.sky = false
	p.tint = Color("8a80c0")
	p.glow = 0.5
	p.tune = "ship"
	var lil := Color("8f86a8")
	var wall := Color("9a92b4")
	p.house("ship", 2, 2, 60, 34, {"roof": "none", "c": "1a1626", "p": 0})
	p.room("ship", "Main corridor", 3, 12, 56, 3, Color("7d7896"), 10, wall, 10)
	p.room("ship", "Examination", 3, 4, 9, 8, lil, 14, Color("8fa8a8"), 10)
	p.room("ship", "Waiting room", 12, 4, 11, 8, Color("a08a90"), 4, Color("b0a0b0"), 8)
	p.room("ship", "Cow hold", 23, 4, 13, 8, Color("8a8878"), 13, Color("8a94a0"), 10)
	p.room("ship", "Staff lockers", 36, 4, 8, 8, Color("7f8a94"), 14, Color("94a0b4"), 10)
	p.room("ship", "Social Lab", 44, 4, 15, 8, Color("a39a7c"), 1, Color("a890b0"), 10)
	p.room("ship", "Guest cells", 3, 15, 13, 7, Color("716c88"), 10, Color("807a9c"), 10)
	p.room("ship", "Human Habitat", 16, 15, 11, 8, Color("8f7a58"), 4, Color("b59a72"), 8)
	p.room("ship", "Cafeteria", 27, 15, 14, 9, Color("a89cae"), 5, Color("a898b8"), 10)
	p.room("ship", "Records", 41, 15, 9, 9, Color("847ea0"), 10, Color("8c86a8"), 10)
	p.room("ship", "Bridge", 50, 15, 9, 9, Color("6c6888"), 10, Color("7c78a0"), 10)
	p.room("ship", "Transit bay", 20, 26, 14, 8, Color("767294"), 10, Color("8a86ac"), 10)
	p.room("ship", "Lower corridor", 29, 24, 3, 2, Color("7d7896"), 10, wall, 10)
	var sd := func(x: int, z: int, dir: int, id := "", name_ := "", why := "") -> void:
		p.door(x, z, dir, {"style": "ship", "id": id, "name": name_, "lock": why})
	sd.call(7, 12, 0, "exam_door", "Exam room door", "Sealed. A sticker says \"PUSH\". It lies.")
	sd.call(17, 12, 0, "wait_door", "Waiting room door", "It won't open until your number comes up. My number has nine digits.")
	sd.call(12, 7, 1, "exam_wait", "Door")
	sd.call(29, 12, 0, "cow_door", "Cow hold", "\"AUTHORIZED COWS ONLY.\"")
	sd.call(39, 12, 0, "locker_door", "Staff lockers")
	sd.call(50, 12, 0, "lab_door", "Social Lab", "\"SOCIAL LAB. EXPERIMENT IN PROGRESS. PLEASE BE NORMAL.\"")
	sd.call(9, 15, 0, "cell_door", "Guest cells")
	sd.call(21, 15, 0, "habitat_door", "Human Habitat")
	sd.call(33, 15, 0, "cafe_door", "Cafeteria")
	sd.call(45, 15, 0, "records_door", "Records", "Staff badge required. There's a slot shaped like a lanyard.")
	sd.call(54, 15, 0, "bridge_door", "Bridge", "\"BRIDGE. NO GUESTS, NO SNACKS, NO GUEST SNACKS.\"")
	sd.call(30, 24, 0, "lower_door", "Transit bay stairs")
	p.gap(29, 26, 0, 3)

	# examination
	p.put("slab", 7.0, 7.4, 0, {}, u("slab", "The table", "Memory foam. It remembers me."))
	p.put("arm", 5.2, 6.4, 40, {"tip": "probe"}, u("probe", "The Probe", "It's a thermometer. ...It's PROBABLY a thermometer."))
	p.put("arm", 8.8, 6.2, 320, {"tip": "duck"}, u("duck", "Mechanical arm with a rubber duck", "The duck is part of the procedure. Nobody will say which part."))
	p.put("console", 4.8, 4.5, 0)
	p.put("tubepod", 10.9, 4.8, 0, {"of": "cone"}, u("cone", "Traffic cone in a tube", "Label: \"EARTH ROYALTY (HAT)\"."))
	p.put("tubepod", 9.6, 4.7, 0, {"of": "goo"})
	p.put("notice", 7.0, 4.08, 0, {"t": "PLEASE DO NOT\nSCREAM AT STAFF", "w": 1.5, "px": 0.16}, u("scream", "Notice", "\"Please do not scream at staff.\" Oddly specific. Oddly worn.", {"reach": 1.6}))
	p.put("tube", 7.0, 8.0, 0, {"lc": "c8ffe8", "e": 1.7}, {"free": true})
	# waiting room
	p.put("waitbench", 14.4, 4.6, 0, {}, u("waitbench", "Waiting bench", "The seat's warm. It's always warm. That's the seat."))
	p.put("waitbench", 17.4, 4.6, 0)
	p.put("nowserving", 20.6, 4.05, 0)
	p.put("ticket", 21.9, 6.0, 0, {}, u("ticket", "Ticket machine"))
	p.put("goodesk", 20.4, 8.4, 0)
	p.put("alienplant", 12.6, 10.9, 0, {}, u("alienplant", "Potted something", "It waved. I waved back. It waved with another one. I'm out of arms."))
	p.put("coffee", 15.4, 7.6, 0, {}, u("magazines", "Magazines", "\"Better Domes and Goo\", \"Probe Monthly\", and a 1987 \"Reader's Digest\". It's the same waiting room everywhere."))
	p.put("bulb", 17.0, 8.0, 0, {"lc": "ffd8f0", "e": 1.5}, {"free": true})
	p.put("notice", 15.9, 4.08, 0, {"t": "FORMS.\nTAKE ONE.", "w": 1.1, "h": 0.6, "px": 0.15}, u("formrack", "Rack of forms", "Fifty slots, all empty. Except 88-B. It's full to the top, and somebody's DUSTED around it.", {"free": true, "reach": 1.8}))
	p.put("notice", 13.0, 4.08, 0, {"t": "YOU ARE HERE.\nWE ARE SORRY.", "w": 1.3, "px": 0.14}, {"free": true})
	# cow hold
	for i in 4:
		p.put("cowpod", 24.6 + i * 2.1, 5.6, 0, {"empty": 1} if i == 2 else {})
	p.put("cow", 33.8, 8.6, 270, {"t": "47"}, u("cow47", "Cow 47"))
	p.put("baleblock", 35.2, 5.0)
	p.put("trough", 34.0, 10.8, 0)
	p.put("tube", 27.5, 9.0, 0, {"lc": "e8f4ff", "e": 1.6}, {"free": true})
	p.put("tube", 33.5, 7.0, 0, {"lc": "e8f4ff", "e": 1.1}, {"free": true})
	# lockers
	for i in 6:
		p.put("locker", 36.7 + i * 0.95, 4.45, 0, {"c": ["8a9fb0", "a08ab0", "8ab0a0"][i % 3]}, u("locker%d" % i, "Locker", ["A tiny umbrella and eleven left socks. Human ones. HERE'S where they go.", "A photo of a coastline. The coastline is waving.", "Lunch. It's looking at me like I'm lunch.", "A motivational poster: \"HANG IN THERE\". It's a picture of a man on a slab. It's me.", "A spare lanyard hook. No lanyard.", "Deodorant for nine armpits."][i]))
	p.put("blobseat", 39.0, 8.4)
	p.put("blobseat", 40.4, 8.4, 0, {"c": "5a9a94"})
	p.put("tube", 40.0, 8.0, 0, {}, {"free": true})
	# the lab
	p.put("table", 48.5, 7.2, 0, {"w": 1.8, "d": 1.0}, u("labtable", "Experiment table", "Two chairs, one checkers board, and a camera. It's the worst kind of experiment. It's social."))
	p.put("chair", 47.1, 7.2, 90)
	p.put("chair", 49.9, 7.2, 270)
	p.put("arm", 45.2, 5.4, 45, {"tip": "hand"}, u("hand", "High five arm", "It wants a high five. It has been waiting a long time."))
	p.put("notice", 48.5, 4.08, 0, {"t": "TODAY'S GOAL:\nMAKE ONE (1) FRIEND", "w": 2.0, "h": 0.8, "px": 0.17}, u("labgoal", "Whiteboard", "\"Make one (1) friend.\" Diabolical.", {"reach": 1.7}))
	p.put("sheetghost", 55.8, 9.2, 0)
	p.put("rug", 55.0, 7.4, 0, {"w": 4.0, "d": 3.0, "c": "5a7a9a"})
	p.put("console", 57.0, 4.5, 0, {}, u("labconsole", "Observation console", "There's a chart called Norbert. It goes up. Just a little. Just at the end."))
	p.put("tube", 48.5, 8.0, 0, {"lc": "fff0d0", "e": 1.6}, {"free": true})
	p.put("tube", 55.0, 7.5, 0, {"lc": "fff0d0", "e": 1.4}, {"free": true})
	# cells
	for i in 3:
		p.put("bed", 4.2 + i * 4.2, 20.0, 0, {"c": "7a6a9a"}, u("cellbed%d" % i, "Guest bed", "A mint on the pillow. It's a battery."))
	p.put("tubepod", 14.9, 15.8, 0, {"of": "lamp"}, u("lamppod", "Lamp in a tube", "Label: \"HUMAN CHIEFTAIN (SHY)\"."))
	p.put("tube", 9.0, 18.5, 0, {"lc": "e0c8ff", "e": 1.2}, {"free": true})
	p.put("notice", 5.5, 15.08, 0, {"t": "FIVE STARS!\n- GUS", "w": 1.1, "h": 0.6, "px": 0.15, "f": "hand"}, u("gusreview", "Guest book", "\"Five stars. Would be took again. - Gus.\" Gus?!", {"reach": 1.5}))
	# habitat: his own living room, from memory, by someone who was not listening
	p.put("couch", 23.6, 17.9, 180, {"c": "8a6a4a"}, u("hab_couch", "Couch", "It's our couch. It's facing the wall. It has six legs."))
	p.put("tv", 24.6, 15.6, 0, {}, u("hab_tv", "Television", "The TV shows a man watching TV. He turns around. Nope."))
	p.put("stove", 18.0, 16.0, 0, {}, u("hab_stove", "Stove", "There's a shoe in it. Medium rare."))
	p.put("toilet", 21.4, 19.4, 0, {}, u("hab_toilet", "Centerpiece", "They put flowers in it. It's honestly lovely."))
	p.put("lamp", 26.4, 21.8)
	p.put("fridge", 16.6, 19.0, 90, {}, u("hab_fridge", "Fridge", "Inside is a smaller fridge. Inside that is a grape. MY GRAPE."))
	p.put("picture", 23.0, 15.08, 0, {"w": 0.8, "c": "c8c4b4"}, u("hab_pic", "Family photo", "It's me and four mops. The mops have name tags."))
	p.put("tube", 21.5, 19.0, 0, {"lc": "ffe0b0", "e": 1.4}, {"free": true})
	# cafeteria
	p.put("slimebar", 31.0, 16.6, 0, {"w": 4.6}, u("slimebar", "Today's specials", "Green, Pink, Regret, and Corn."))
	for q: Vector2 in [Vector2(30.0, 20.6), Vector2(34.4, 20.6), Vector2(38.4, 20.6)]:
		p.put("table", q.x, q.y, 0, {"w": 1.8, "d": 0.9, "c": "a89ac0"})
		for x: float in [-0.5, 0.5]:
			p.put("blobseat", q.x + x, q.y + 1.0, 0, {"c": "5a9a94"})
	p.put("vending", 39.9, 15.6, 0, {"t": "GOO", "c": "7a5a9a"}, u("goovend", "Vending machine", "Takes exact feelings only."))
	p.put("fridge", 28.0, 15.6, 0, {"c": "b8b0cc"}, u("shipfridge", "Staff fridge"))
	p.put("bulb", 31.5, 20.0, 0, {"lc": "ffe8c8", "e": 1.5}, {"free": true})
	p.put("bulb", 37.5, 20.0, 0, {"lc": "ffe8c8", "e": 1.3}, {"free": true})
	p.put("notice", 36.4, 15.08, 0, {"t": "WHOEVER IS EATING\nPLORB'S YOGURT:\nIT IS NOT YOGURT", "w": 1.8, "h": 0.9, "px": 0.15}, u("yogurt", "Notice", "It is not yogurt. Noted.", {"reach": 1.6}))
	# records
	for i: int in [0, 1, 2, 4, 5, 6]:
		p.put("filepod", 41.6 + i * 1.08 + (0.45 if i > 2 else 0.0), 15.4, 0, {}, {} if i != 1 else u("files", "Subject files", "", {"reach": 1.5}))
	p.put("filepod", 46.2, 19.2, 0)
	p.put("filepod", 47.2, 19.2, 0)
	p.put("goodesk", 43.4, 20.6, 0, {}, u("recdesk", "Records desk", "A form to request a form. In triplicate. The third copy just says \"why\"."))
	p.put("tube", 45.5, 19.5, 0, {"lc": "d8d0ff", "e": 1.4}, {"free": true})
	# bridge
	p.put("console", 53.0, 16.0, 0)
	p.put("console", 56.6, 16.0, 0, {}, u("helm", "The helm", "Two buttons. \"GO\" and \"APOLOGIZE\"."))
	p.put("window", 53.0, 15.05, 0, {"w": 3.2, "earth": 1}, {"free": true})
	p.put("globe", 57.8, 20.0, 0, {}, u("globe", "Earth globe", "There's one flag on the whole planet. It's in my backyard."))
	p.put("blobseat", 53.0, 17.6)
	p.put("blobseat", 56.6, 17.6)
	p.put("core", 52.0, 21.8, 0)
	p.put("tube", 54.5, 19.5, 0, {"lc": "b0e0ff", "e": 1.3}, {"free": true})
	# transit
	p.put("pad", 26.0, 30.0, 0, {}, u("shippad", "Teleporter", "", {"reach": 1.5, "free": true}))
	p.put("tupper", 32.4, 27.2, 0, {}, {"free": true, "y": 0.72})
	p.put("crate", 32.4, 27.2, 0, {}, u("lostfound", "Lost and found", "One mitten, a trombone, and a left shoe from every person in Pudding Falls."))
	p.put("core", 21.6, 28.0, 0)
	p.put("tubepod", 33.0, 32.6, 0, {"of": "gnome"}, u("gnomepod", "Gnome in a tube", "Label: \"SMALL GENERAL\"."))
	p.put("tube", 27.0, 29.0, 0, {"lc": "e0c8ff", "e": 1.4}, {"free": true})
	# corridor
	for x: float in [8.0, 16.0, 24.0, 34.0, 44.0, 54.0]:
		p.put("tube", x, 13.4, 0, {"lc": "d0c8ff", "e": 1.0, "r": 6.0}, {"free": true})
	p.put("window", 25.5, 12.05, 0, {"w": 2.6, "earth": 1}, u("porthole", "Window", "Earth. It looks so quiet from up here. You can't even hear Brad.", {"free": true, "reach": 1.4}))
	p.put("window", 34.0, 12.05, 0, {"w": 2.2}, {"free": true})
	p.put("alienplant", 14.0, 12.6)
	p.put("alienplant", 42.6, 12.6)
	p.put("locker", 19.6, 12.5, 0, {}, u("hide1", "Locker (hide)", "", {"reach": 1.1}))
	p.put("locker", 36.6, 12.5, 0, {}, u("hide2", "Locker (hide)", "", {"reach": 1.1}))
	p.put("locker", 47.6, 12.5, 0, {}, u("hide3", "Locker (hide)", "", {"reach": 1.1}))
	p.put("notice", 10.6, 12.08, 0, {"t": "< PROBING\nLUNCH >", "w": 1.2, "h": 0.6, "px": 0.17}, {"free": true})
	p.put("notice", 45.6, 12.08, 0, {"t": "DAYS SINCE\nLAST INCIDENT: 0", "w": 1.5, "h": 0.6, "px": 0.14}, u("incident", "Sign", "It used to say 1. They've painted over the 1.", {"free": true, "reach": 1.4}))
	p.spots = {"slab": Vector3(7.0, 0, 7.4), "exam": Vector3(7.2, 0, 9.8), "plorb": Vector3(5.4, 0, 9.0), "waiting": Vector3(15.6, 0, 6.2), "desk": Vector3(20.4, 0, 7.4), "corridor": Vector3(9.5, 0, 13.5), "cell": Vector3(6.0, 0, 18.4), "cow": Vector3(31.4, 0, 9.0), "lab": Vector3(47.1, 0, 7.2), "lab2": Vector3(49.9, 0, 7.2), "labin": Vector3(51.0, 0, 10.4), "lunch": Vector3(31.0, 0, 18.6), "blurna": Vector3(31.0, 0, 15.75), "records": Vector3(43.6, 0, 17.0), "bridge": Vector3(54.5, 0, 18.6), "transit": Vector3(27.4, 0, 31.6), "habitat": Vector3(21.6, 0, 21.4)}


# ================================================================ Vleem

static func homeworld(p: Place) -> void:
	p.size_up("home", 84, 58, Color("6a5a86"), 11)
	p.tint = Color("b090d0")
	p.glow = 0.5
	p.tune = "homeworld"
	var path := Color("a394b8")
	p.ground(0, 26, 84, 5, path, 14)
	p.ground(38, 4, 5, 50, path, 14)
	for j in range(16, 42):
		for i in range(28, 54):
			if Vector2(i - 40, j - 28.5).length() < 10.5:
				p.ground(i, j, 1, 1, Color("b0a4c0") if (i + j) % 2 else Color("a093b4"), 14)
	p.put("goofountain", 40.5, 28.5, 0, {}, u("fountain", "Goo fountain", "Make a wish. They throw coins OUT of it.", {"reach": 2.2}))
	p.put("stapleridol", 47.4, 21.4, 0, {}, u("idol", "The Binder of All Things", "They worship a stapler. And you know what, it's got better attendance than bingo.", {"reach": 2.0}))
	p.put("stall", 33.4, 21.2, 0, {"t": "HUMAN SNACKS"}, u("snackstall", "Snack stall", "\"HUMAN SNACKS.\" Please be snacks FOR humans. It's gravel. It's gravel in a cone."))
	p.put("stall", 31.0, 33.6, 0, {"t": "GIFT SHOP", "c": "8a6aa8"}, u("giftshop", "Gift shop"))
	p.put("stall", 48.6, 34.6, 0, {"t": "LEFT SHOES", "c": "a86a5a"}, u("shoestall", "Shoe stall", "It's all left shoes. It's OUR left shoes. There's my Velcro."))
	for q: Array in [[35.6, 34.8, 0], [45.4, 35.2, 0]]:
		p.put("waitbench", q[0], q[1], q[2])
	# Museum of Man
	p.house("museum", 6, 8, 18, 13, {"c": "b8a8c8", "p": 11, "rc": "7a6a94", "roof": "flat"})
	p.room("museum", "Museum of Man", 6, 8, 18, 13, Color("9a90a8"), 14, Color("8a7aa0"), 0)
	p.door(14, 21, 0, {"style": "ship", "id": "museumdoor", "name": "Museum of Man"})
	p.door(15, 21, 0, {"style": "ship"})
	p.window(8, 21, 0, 4)
	p.window(18, 21, 0, 4)
	p.window(24, 12, 1, 4)
	p.put("board", 15.0, 21.1, 0, {"t": "MUSEUM OF MAN", "w": 6.4, "c": "4a3a5a", "tc": "ffe6a0", "glow": "ffd080"}, {"free": true})
	var cases := [["stapler", "THE BINDER"], ["remote", "MAGIC WAND"], ["sock", "FOOD BAG"], ["plunger", "ROYAL SCEPTER"], ["toaster", "BREAD PRISON"], ["pants", "TWO HATS,\nCONJOINED"]]
	var words := ["\"The Binder. It joins what was apart. Praise.\" It's a stapler.", "\"Magic wand. Humans point it at the box and become still.\" ...Fair.", "\"Food bag, worn.\" That's a sock. That's MY sock.", "\"Royal scepter. Kept near the throne.\" Technically. TECHNICALLY.", "\"Bread prison. The bread is released when it has changed.\" Beautiful.", "\"Two hats, conjoined.\" I can never unsee it."]
	for i in 6:
		p.put("case", 8.6 + (i % 3) * 4.6, 10.8 + (i / 3) * 4.6, 0, {"of": cases[i][0], "t": cases[i][1]}, u("case%d" % i, "Exhibit", words[i]))
	p.put("car", 21.4, 11.2, 0, {"c": "8a5a4a"}, u("museumcar", "Exhibit: The Human", "\"THE HUMAN. Four wheels, hard shell. Smaller soft parasites are often found inside.\""))
	p.put("picture", 12.0, 8.08, 0, {"w": 1.7, "h": 1.42, "c": "9ab0a0", "barb": true}, u("museumpic", "Portrait", "\"Barb the Unafraid, first Friend of Vleem, 1989.\" She's in curlers. That... that's my mother.", {"reach": 1.5}))
	for q: Vector2 in [Vector2(10, 13), Vector2(15, 13), Vector2(20.5, 15)]:
		p.put("tube", q.x, q.y, 0, {"lc": "ffe8d0", "e": 1.3}, {"free": true})
	# Zib's mother's house
	p.house("glorna", 60, 9, 12, 12, {"c": "a8c4b0", "p": 11, "rc": "c86a8a"})
	p.room("glorna", "Glorna's parlor", 60, 14, 12, 7, Color("8a6a80"), 4, Color("a8b89a"), 8)
	p.room("glorna", "Glorna's kitchen", 60, 9, 12, 5, Color("b0a8b8"), 5, Color("b8a878"), 0)
	p.door(65, 21, 0, {"style": "ship", "c": "d890a8", "id": "glornadoor", "name": "Glorna's house"})
	p.gap(68, 14, 0, 2)
	p.window(61, 21, 0, 2)
	p.window(68, 21, 0, 2)
	p.window(72, 16, 1, 2)
	p.put("couch", 62.6, 14.7, 0, {"c": "7a9a8a"}, u("glornacouch", "Couch", "Plastic cover still on. On ANOTHER PLANET."))
	p.put("armchair", 60.7, 17.6, 90, {"c": "a87a9a"})
	p.put("tv", 66.2, 14.5, 0, {}, u("glornatv", "Television", "It's Dr. Lance. Dubbed. He still has amnesia."))
	p.put("rug", 63.6, 17.6, 0, {"w": 3.4, "d": 2.4, "c": "5a7a8a"})
	p.put("bulblamp", 60.7, 20.2)
	p.put("stairs_down", 71.3, 16.8, 0, {"c": "ffffff"}, u("zibdown", "Down to the sub-basement", "", {"reach": 1.7}))
	p.put("picture", 64.4, 14.08, 0, {"c": "b0a0c0", "w": 0.8}, u("glornapic", "Photo", "Two moms at a bowling alley, arms around each other. One of them has more arms around than the other."))
	p.put("fridge", 60.6, 9.5, 0, {"c": "98b8a4"}, u("glornafridge", "Fridge", "Three meatloaves. One labeled \"NOT YOURS\", one labeled \"ZIB\", one unlabeled. Oh no. It's universal."))
	p.put("stove", 62.0, 9.4, 0)
	p.put("sink", 63.0, 9.35, 0)
	p.put("counter", 64.0, 9.35, 0, {"on": "tupperware"}, u("glornatupper", "Tupperware", "Half of these say \"B. PLUNKETT\". There's a ledger. It's a joint ledger."))
	p.put("table", 66.8, 11.6, 0, {"set": 1}, u("glornatable", "Kitchen table", "Two cups. One has a lipstick mark. One has four."))
	p.put("bulb", 66.0, 11.5, 0, {"e": 1.2}, {"free": true})
	p.put("bulb", 65.0, 18.0, 0, {"e": 1.3}, {"free": true})
	# the station he arrives in
	p.house("station", 6, 36, 13, 10, {"c": "9aa0b8", "p": 10, "rc": "5a5a78", "roof": "flat"})
	p.room("station", "Transit station", 6, 36, 13, 10, Color("8a86a0"), 10, Color("9490ac"), 10)
	p.door(19, 41, 1, {"style": "ship", "id": "stationdoor", "name": "To the plaza"})
	p.door(19, 40, 1, {"style": "ship"})
	p.window(8, 46, 0, 8)
	p.put("hatchback", 66.4, 33.4, 0, {"t": "GLORNA 1"}, u("mothercar", "Glorna's saucer", "", {"reach": 2.6}))
	p.put("pad", 9.4, 40.6, 0, {}, u("homepad", "Lane 13, other end", "", {"reach": 1.5, "free": true}))
	p.put("ticket", 13.0, 37.2, 0, {}, u("customs", "Customs", "\"ANYTHING TO DECLARE?\" I declare that this is amazing."))
	p.put("nowserving", 14.6, 36.05, 0, {"t": "ARRIVALS: 1"})
	p.put("waitbench", 9.0, 37.0, 0)
	p.put("vending", 17.6, 36.6, 0, {"t": "GOO", "c": "7a5a9a"})
	p.put("notice", 11.2, 36.08, 0, {"t": "WELCOME TO VLEEM\nGRAVITY IS A COURTESY", "w": 2.0, "h": 0.8, "px": 0.16}, {"free": true})
	p.put("tube", 12.0, 41.0, 0, {"lc": "d8d0ff", "e": 1.6}, {"free": true})
	p.ground(20, 38, 10, 4, path, 14)
	p.ground(27, 30, 4, 10, path, 14)
	# streets
	var hues := ["a890c0", "c89aa8", "98b8a4", "c8b088", "90a4c8"]
	var i := 0
	for q: Array in [[30.0, 9.0, "tower", 1.1], [49.0, 9.0, "tower", 1.0], [55.0, 12.0, "dome", 0.9], [28.0, 14.5, "dome", 0.8], [77.0, 13.0, "tower", 1.2], [78.0, 22.0, "dome", 0.9], [58.0, 36.0, "dome", 1.1], [66.0, 37.5, "tower", 1.0], [75.0, 36.0, "dome", 1.2], [56.0, 47.0, "tower", 1.1], [66.0, 48.0, "dome", 1.0], [77.0, 48.0, "tower", 0.9], [28.0, 47.0, "dome", 1.1], [47.0, 47.5, "dome", 0.9], [34.0, 50.0, "tower", 0.9]]:
		p.put(q[2], q[0], q[1], 0, {"c": hues[i % 5], "s": q[3]})
		i += 1
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	for q: Vector2 in [Vector2(26, 23), Vector2(36, 18.6), Vector2(45, 38.6), Vector2(52.6, 24), Vector2(56, 24), Vector2(4, 24), Vector2(3, 33), Vector2(24, 34), Vector2(22.4, 44), Vector2(36, 45), Vector2(45, 53), Vector2(60, 24), Vector2(74, 25), Vector2(81, 33), Vector2(52, 33.5), Vector2(3, 5), Vector2(35.5, 5), Vector2(45.5, 5), Vector2(70, 5), Vector2(58, 5), Vector2(12, 51), Vector2(20, 53), Vector2(4, 52), Vector2(72, 54)]:
		p.put("mushroom", q.x, q.y, 0, {"c": ["c86a8a", "7a9ac8", "c8a04a", "6ab09a"][rng.randi() % 4], "s": [0.8, 1.0, 1.3][rng.randi() % 3]})
	for q: Vector2 in [Vector2(37.0, 24.6), Vector2(44.6, 24.4), Vector2(36.6, 32.6), Vector2(44.8, 32.8), Vector2(25.0, 25.4), Vector2(56.0, 31.4), Vector2(66.0, 25.4), Vector2(76.0, 31.4), Vector2(20.8, 37.4)]:
		p.put("bulblamp", q.x, q.y)
	for q: Vector2 in [Vector2(62, 32.6), Vector2(70, 24.6), Vector2(32.0, 25.0)]:
		p.put("alienplant", q.x, q.y)
	for q: Array in [[62.0, 27.6, 90, "d8884a"], [24.0, 29.4, 270, "5a9ac8"], [74.0, 29.4, 270, "a85a9a"]]:
		p.put("hovercar", q[0], q[1], q[2], {"c": q[3]})
	p.put("tubepod", 47.6, 31.4, 0, {}, u("contube", "Tube to the Civic Dome", "", {"reach": 1.7}))
	p.put("bigsign", 57.6, 22.6, 0, {"t": "MILD STREET", "w": 2.4, "h": 0.6, "y": 1.6, "px": 0.3, "c": "4a3a5a"}, u("mildstreet", "Street sign", "Mild Street. Zib said he lives on Mild Street."))
	p.put("bigsign", 43.6, 14.0, 0, {"t": "OFFICE OF\nPLANETARY AUDIT", "w": 3.0, "h": 1.1, "y": 1.6, "px": 0.3, "c": "6a2a3a"}, u("auditsign", "Office of Planetary Audit", "\"Is your planet worth keeping? We'll tell you!\" I don't love that exclamation point."))
	p.put("bigsign", 26.0, 26.0, 0, {"t": "HUMAN CROSSING", "w": 2.6, "h": 0.7, "y": 1.4, "px": 0.27, "c": "c8a03a", "tc": "2a2030"}, u("crossing", "Sign", "The picture is a man running. With his arms up. I feel represented."))
	p.spots = {"arrive": Vector3(9.4, 0, 42.6), "car": Vector3(66.4, 0, 30.6), "plaza": Vector3(38.0, 0, 31.6), "gift": Vector3(31.0, 0, 35.2), "museum": Vector3(15.0, 0, 19.0), "mild": Vector3(65.5, 0, 23.0), "parlor": Vector3(66.0, 0, 18.4), "hall": Vector3(70.2, 0, 18.6), "tea": Vector3(66.6, 0, 13.0)}


static func zib(p: Place) -> void:
	# the same basement, the other way round
	p.size_up("zib", 13, 12, Color("08060c"), 0)
	p.sky = false
	p.tint = Color("7a70a0")
	p.glow = 0.45
	p.tune = "basement"
	p.house("zbase", 1, 1, 11, 10, {"roof": "none", "c": "141018", "p": 0})
	p.room("zbase", "The Command Center (Vleem)", 1, 1, 10, 9, Color("6c6480"), 11, Color("6f8a80"), 17)
	p.put("vrig", 7.4, 1.65, 0, {}, u("vrig", "Zib's rig", "Three screens, four sodas, zero sunlight. I could weep."))
	p.put("blobseat", 7.0, 2.8, 0, {"c": "c84a42"}, u("zseat", "Zib's throne", "It's held together with tape. The same tape."))
	p.put("cork", 3.6, 1.09, 0, {}, u("zboard", "Zib's board", "", {"reach": 1.5}))
	p.put("shelf", 1.35, 3.0, 90, {"of": "toys", "c": "5a4a7a"}, u("ztoys", "Zib's figurines", "Tiny humans. Boxed. There's a plumber, a dentist, and a \"Regional Manager (rare)\"."))
	p.put("poster", 1.08, 5.4, 90, {"c": "2a1c45", "t": "THEY'RE\nDOWN\nTHERE", "px": 0.2, "tc": "8affc8"}, u("zposter", "Poster", "\"They're down there.\" It's a picture of me. Blurry. Running.", {"reach": 1.3}))
	p.put("nestbed", 2.4, 7.8, 0, {}, u("znest", "Zib's bed", "Plaid. Of course it's plaid."))
	p.put("stairs_up", 10.2, 5.0, 0, {"c": "9a88b8"}, u("zup", "Up to Glorna's", "", {"reach": 1.75}))
	p.put("bulblamp", 1.5, 9.4)
	p.put("pizza", 5.6, 8.0, 10, {"n": 11}, u("zpizza", "Flat round food boxes", "\"Pie-Za.\" He eats the box. He's saving the round part."))
	p.put("cans", 5.0, 6.8)
	p.put("cans", 8.6, 3.4, 40)
	p.put("clothes", 4.6, 5.0, 0, {"n": 2})
	p.put("rug", 6.0, 5.2, 0, {"w": 3.2, "d": 2.4, "c": "5a4a7a"})
	p.put("treadmill", 7.6, 9.2, 90, {}, u("ztread", "Treadmill", "Coat rack. Three inclines. Show off."))
	p.put("alienplant", 10.4, 9.3)
	p.put("cat", 3.0, 7.9, 40, {"c": "8ab0a0"}, u("zcat", "Captain Crackers", "A cat with six legs. He outranks Zib.", {"y": 0.5, "free": true, "reach": 1.6}))
	p.put("bulb", 6.0, 5.2, 0, {"lc": "d8c0ff", "e": 1.5}, {"free": true})
	p.spots = {"stairs": Vector3(10.2, 0, 6.8), "zib": Vector3(7.0, 0, 3.7), "room": Vector3(5.6, 0, 5.4)}


static func audit(p: Place) -> void:
	p.size_up("audit", 34, 28, Color("07050a"), 0)
	p.sky = false
	p.tint = Color("9080b0")
	p.glow = 0.5
	p.tune = "audit"
	p.house("court", 2, 2, 30, 24, {"roof": "none", "c": "140f1c", "p": 0})
	p.room("court", "Office of Planetary Audit", 3, 3, 26, 20, Color("8a7a9a"), 14, Color("6a5a80"), 17)
	p.put("bigbench", 16.0, 5.0, 0, {}, u("bench", "The Auditor's bench"))
	p.put("podium", 16.0, 12.0, 180, {}, u("podium", "The podium", "", {"reach": 1.5}))
	p.put("stapleridol", 5.6, 6.0, 0)
	p.put("filepod", 9.0, 3.5, 0)
	p.put("filepod", 10.1, 3.5, 0)
	p.put("filepod", 22.0, 3.5, 0)
	p.put("filepod", 23.1, 3.5, 0)
	p.put("globe", 26.6, 6.0, 0, {}, u("globe2", "Earth, for reference", "There's a sticker on it. \"PENDING\"."))
	p.put("window", 27.0, 3.05, 0, {"w": 2.4, "earth": 1}, {"free": true})
	for i in 3:
		for x: float in [8.0, 11.4, 20.6, 24.0]:
			p.put("pew", x, 15.0 + i * 2.2, 180)
	for q: Vector2 in [Vector2(4.2, 13.0), Vector2(27.8, 13.0), Vector2(4.2, 21.0), Vector2(27.8, 21.0)]:
		p.put("bulblamp", q.x, q.y)
	p.put("rug", 16.0, 16.0, 90, {"w": 12.0, "d": 2.2, "c": "8a2f36"})
	p.put("tube", 16.0, 7.6, 0, {"lc": "ffe8d8", "e": 2.0, "r": 9.0}, {"free": true})
	p.put("tube", 9.0, 16.0, 0, {"lc": "e0d0ff", "e": 1.2, "r": 8.0}, {"free": true})
	p.put("tube", 23.0, 16.0, 0, {"lc": "e0d0ff", "e": 1.2, "r": 8.0}, {"free": true})
	p.put("notice", 16.0, 3.08, 0, {"t": "", "w": 3.0, "h": 0.1, "c": "c8a84a"}, {"free": true})
	p.spots = {"door": Vector3(16.0, 0, 21.4), "podium": Vector3(16.0, 0, 13.0), "auditor": Vector3(16.0, 0, 6.3), "mom": Vector3(13.4, 0, 11.4), "glorna": Vector3(12.0, 0, 11.6), "zib": Vector3(18.6, 0, 11.6), "stands": Vector3(9.0, 0, 16.0)}

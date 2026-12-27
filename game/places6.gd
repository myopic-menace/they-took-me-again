class_name Places6
## Lake Disappointment: a lake, a shut summer camp, and the woods, where the fire's always lit. Laid out like places.gd.


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func wet(x: float, z: float) -> bool: # where the lake is
	return Vector2((x - 20.0) / 19.0, (z - 11.0) / 9.0).length() + 0.07 * sin(x * 0.7) + 0.05 * sin(z * 1.3 + x * 0.2) < 1.0


## In winter there's ice along here. It's open in the middle, and where the boats are tied up, or nobody'd be rowing.
static func _shore(at: Vector2) -> bool:
	var far := Vector2((at.x - 20.0) / 19.0, (at.y - 11.0) / 9.0).length() + 0.06 * sin(at.x * 1.9) + 0.06 * sin(at.y * 2.3 + at.x)
	return far > 0.8 and not (at.x > 20.4 and at.x < 31.6 and at.y > 9.0 and at.y < 18.4)


static func lake(p: Place) -> void:
	p.size_up("lake", 76, 54, Color("3f5434"), 6)
	p.tune = "lake"
	for j in 24:
		for i in 44:
			var at := Vector2(i + 0.5, j + 0.5)
			if at.x > 25.0 and at.x < 27.0 and at.y > 9.0 and at.y < 21.0: # the dock
				p.ground(i, j, 1, 1, Color("7a5f42"), 17)
			elif wet(at.x, at.y):
				p.ground(i, j, 1, 1, Color("2f5566"), 19 if _shore(at) else Place.OPEN)
				p.block(Vector3(at.x, 0, at.y), Vector3(1, 1, 1))
			elif wet(at.x - 1.2, at.y - 1.0) or wet(at.x + 1.2, at.y - 1.0) or wet(at.x, at.y + 1.6):
				p.ground(i, j, 1, 1, Color("8a7a58"), 13)
	p.ground(0, 46, 76, 6, Color("55555c"), 7)
	for q: Array in [[34, 28, 4, 18], [18, 26, 26, 3], [38, 20, 20, 3], [40, 20, 3, 10], [24, 20, 4, 8], [10, 26, 9, 3], [10, 28, 3, 8], [56, 20, 3, 18], [56, 35, 10, 3]]:
		p.ground(q[0], q[1], q[2], q[3], Color("76694c"), 13)
	_water(p)
	_camp(p)
	_grove(p)
	_woods(p)
	# where the bus stops
	p.put("stop", 36.0, 45.2, 0, {}, u("lakebus", "Bus stop"))
	p.put("bench", 38.4, 45.0, 0)
	p.put("sign", 31.4, 44.6, 0, {"t": "LAKE DISAPPOINTMENT\n0.4 MILES\n(IT'S RIGHT THERE)", "w": 3.2, "h": 1.3, "px": 0.26, "c": "4a3a28"}, u("roadsign", "Road sign", "\"LAKE DISAPPOINTMENT.\" We came here once, when I was nine. It delivered.", {"reach": 1.9}))
	p.put("rangertruck", 45.6, 44.2, 90, {}, u("truck", "Ranger's truck", "There's a paddle on the roof with a bite out of it. It's a very ROUND bite.", {"reach": 2.6}))
	p.put("bin", 41.2, 44.6, 0, {}, u("lakebin", "Trash can", "It's got a padlock, a chain, and a brick on it. And it's empty. Something in these woods can do padlocks."))
	Places.lampposts(p, 45.4, [6.0, 28.0, 50.0, 68.0])
	p.spots = {"bus": Vector3(36.0, 0, 44.0), "dock": Vector3(26.0, 0, 18.6), "grove": Vector3(14.8, 0, 36.8), "camp": Vector3(50.0, 0, 27.0), "den": Vector3(64.6, 0, 40.6)}


static func _water(p: Place) -> void:
	p.put("dockposts", 26.0, 15.0, 0, {}, {"free": true})
	p.put("rowboat", 22.7, 16.4, 12, {}, u("rowboat", "Rowboat", "\"THE UNSINKABLE III\".", {"reach": 2.7, "free": true}))
	p.put("swanboat", 29.0, 16.6, 200, {}, u("lakeswan", "Swan boat", "\"FOUR DOLLARS. SHE PULLS TO THE LEFT.\" She's got one eye on me. I can't see what the OTHER one's doing.", {"reach": 3.0, "free": true}))
	p.put("swanboat", 33.2, 12.6, 160, {"c": "e8a8c0"}, {"free": true})
	p.put("dessie", 10.6, 7.4, 60, {}, {"free": true})
	for q: Array in [[6.0, 13.0], [15.6, 14.8], [33.4, 6.8], [22.0, 4.6]]:
		p.put("lilypads", q[0], q[1], q[0] * 20.0, {}, {"free": true})
	for q: Array in [[37.4, 16.6], [21.4, 20.6], [31.0, 20.4], [12.6, 20.8], [39.4, 9.0]]:
		p.put("reeds", q[0], q[1], q[0] * 33.0, {"n": int(q[0])}, {"free": true})
	p.put("sign", 23.0, 22.6, 0, {"t": "NOTICE\nNO SWIMMING\nNO FISHING\nNO MONSTER", "w": 1.9, "h": 1.5, "px": 0.26, "y": 0.8, "c": "e8dcb8", "tc": "8a2a20"}, u("lakesign", "Notice", "\"NO MONSTER.\" In red. Underlined.", {"reach": 1.7}))
	p.put("lifeguard", 32.6, 21.0, 200, {}, u("lifeguard", "Lifeguard chair", "Nobody's sat in it since 1986. There's a whistle on the arm. I'm not touching it. It's got a legacy.", {"reach": 1.8}))
	p.put("lamppost", 28.2, 21.6, 0)
	p.put("binoculars", 18.6, 21.8, 180, {}, u("lakescope", "Pay binoculars", "Fog. Fog. A log. More fog. ...That log's got a neck."))


static func _camp(p: Place) -> void:
	p.house("mess", 44, 6, 14, 10, {"c": "7a5236", "p": 17, "roof": "gable", "rc": "4a4a40"})
	p.room("mess", "Mess hall", 44, 6, 14, 10, Color("8a6a48"), 4, Color("9a7850"), 17)
	p.door(50, 16, 0, {"id": "messdoor", "name": "Mess hall", "c": "5a3a22"})
	p.window(46, 16, 0, 2)
	p.window(54, 16, 0, 2)
	p.put("board", 50.5, 16.46, 0, {"t": "MESS", "w": 2.0, "c": "4a3422", "tc": "f0dca8"}, {"free": true})
	for q: Array in [[47.4, 9.4], [47.4, 12.6], [53.4, 12.6]]:
		p.put("picnic", q[0], q[1], 0, {})
	p.put("counter", 54.0, 6.7, 0, {"w": 3.4}, u("messhatch", "Serving hatch", "\"TODAY'S MENU: BEANS. TOMORROW'S MENU: YOU'LL SEE.\"", {"reach": 1.7}))
	p.put("stove", 56.9, 6.7, 0)
	p.put("notice", 47.2, 6.1, 0, {"t": "CAMP SONG\nVERSE 1 OF 90", "w": 1.4, "h": 1.0, "px": 0.18}, u("campsong", "The camp song", "\"Oh, Soggy Bottom, Soggy Bottom, we're damp and we're proud...\" There's a verse about a boy who talked through the whole hike. It's got a name in it. It's MY name.", {"reach": 1.8}))
	p.put("picture", 50.4, 6.1, 0, {}, u("campphoto", "Camp photo, 1986", "Forty kids and nine counselors. One of the counselors is only half in the picture. He's behind a bush. He's grinning."))
	p.put("piano", 45.0, 13.4, 90, {}, u("messpiano", "Piano", "Every key's a different kind of damp."))
	p.put("bulb", 51.0, 11.0, 0, {"lc": "ffc070", "e": 1.4, "r": 8.0}, {"free": true})
	# cabin four
	p.house("cabin", 63, 16, 8, 8, {"c": "6a4a32", "p": 17, "roof": "gable", "rc": "3f463a"})
	p.room("cabin", "Cabin 4", 63, 16, 8, 8, Color("7a5c3e"), 4, Color("8a6a46"), 17)
	p.door(66, 24, 0, {"id": "cabindoor", "name": "Cabin 4", "c": "4a3020"})
	p.window(64, 24, 0, 1)
	p.window(68, 24, 0, 2)
	p.put("board", 66.5, 24.46, 0, {"t": "CABIN 4", "w": 1.6, "h": 0.4, "c": "4a3422", "tc": "f0dca8"}, {"free": true})
	p.put("bunk", 64.1, 18.4, 0, {}, u("bunk1", "Bunk", "Somebody's carved \"DOUG WUZ IT\". There's a second one under it. \"DOUG IZ STILL IT\"."))
	p.put("bunk", 69.9, 18.4, 0, {"c": "7a3a3a"}, u("cabinbunk", "The counselor's bunk", "A sleeping bag, rolled. A flashlight. A diary, with a lock you could open with a look."))
	p.put("bunk", 69.9, 22.4, 0, {"c": "4a6a4a"})
	p.put("poster", 67.0, 16.08, 0, {"c": "c84a3a", "t": "HIDE\nAND SEEK\nCHAMPION\n1983-86", "px": 0.18, "tc": "ffe8b0"}, u("hideposter", "Certificate", "\"HIDE AND SEEK CHAMPION. FOUR YEARS RUNNING.\" There's no photo. He says there's one, and we haven't found it.", {"reach": 1.8}))
	p.put("bulb", 67.0, 20.0, 0, {"lc": "ffb060", "e": 1.1, "r": 5.0}, {"free": true})
	# the fire, and what's round it
	p.put("campfire", 49.0, 26.4, 0, {}, u("campfire", "Campfire", "", {"reach": 1.9}))
	for q: Array in [[46.6, 26.4, 90], [51.4, 26.4, 90], [49.0, 24.2, 0], [49.0, 28.7, 0]]:
		p.put("logseat", q[0], q[1], q[2])
	p.put("flagpole", 41.6, 24.4, 0, {"t": "CAMP"}, u("campflag", "Flagpole", "There's a pair of trunks up it. They're at half mast."))
	p.put("bigsign", 38.8, 31.6, 0, {"t": "CAMP SOGGY BOTTOM\nEST. 1952\nSORRY ABOUT 1986", "c": "4a3422", "tc": "f0dca8"}, u("campsign", "Camp Soggy Bottom", "\"SORRY ABOUT 1986.\" What HAPPENED in 1986?", {"reach": 2.6}))
	p.put("notice", 43.2, 23.4, 0, {"post": 1, "t": "MISSING:\nTODD", "w": 1.4, "h": 1.2, "px": 0.26}, u("campboard", "Camp notices", "\"SWIM TEST: CANCELED (LAKE).\" \"CANOES: CANCELED (LAKE).\" \"LAKE: SEE NOTICE.\"", {"reach": 1.7}))
	p.put("canoerack", 40.4, 17.4, 90, {}, u("canoes", "Canoe rack", "Nine canoes. Nine holes. All the same height."))
	p.put("archery", 60.4, 28.6, 270, {}, u("archery", "Archery target", "Every arrow's in the tree behind it."))
	p.put("tent", 53.6, 32.4, 20, {}, u("tent1", "Tent", "It's up. It's INSIDE OUT. But it's up."))
	p.put("tent", 45.2, 33.2, -30, {"c": "c8803a"}, u("tent2", "Tent", "\"SLEEPS TWO.\" Two what?"))
	p.put("outhouse", 62.4, 29.4, 0, {}, u("outhouse", "Outhouse", "There's a moon cut in the door. So they can watch it. Or so it can watch them."))
	p.put("lamppost", 56.0, 24.4, 0)


static func _grove(p: Place) -> void: # men in hats meet here
	for i in 9:
		var a := i * TAU / 9.0 + 0.35
		p.put("monolith", 14.0 + cos(a) * 5.2, 37.6 + sin(a) * 4.6, rad_to_deg(-a) + 90, {"n": i})
	p.put("brimstone", 14.0, 37.4, 0, {}, u("brimstone", "The Brim Stone", "A stone hat. Five feet across. The brim's been rubbed smooth. By HUNDREDS of hands. Or one very nervous man.", {"reach": 2.2}))
	p.put("snacktable", 8.4, 41.4, 0, {}, u("snacktable", "Something under a sheet", "A long table, with a black sheet on it. It's the size of a person. It smells like... barbecue.", {"reach": 1.9}))
	for q: Array in [[9.4, 34.0], [18.6, 34.0], [18.8, 41.0], [9.8, 42.6]]:
		p.put("torchpole", q[0], q[1], 0, {}, {})
	p.put("hatstump", 11.6, 31.0, 0, {}, u("hatstump", "Hat on a stump", "A fedora. On a stump. In the woods. It's a real felt. It's been brushed.", {"reach": 1.7}))
	for q: Array in [[11.0, 38.6, 60], [17.0, 38.6, 300], [14.0, 41.2, 180]]:
		p.put("lawnchair", q[0], q[1], q[2])


static func _woods(p: Place) -> void:
	p.put("hollowtree", 30.4, 33.6, 0, {}, u("hollowtree", "Hollow tree", "There's a hole in it. The hole's got a welcome mat.", {"reach": 2.0}))
	p.put("crumbs", 43.6, 42.2, 20, {}, u("crumbs1", "Crumbs", "Golden. Crisp. Out HERE?", {"reach": 1.6, "free": true}))
	p.put("crumbs", 50.4, 39.4, 60, {"n": 2}, {"free": true})
	p.put("dumpster", 55.4, 38.6, 0, {}, u("campbins", "Camp dumpster", "It's got two bear locks and a keypad. It's wide open. The code was \"1234\". They KNEW that.", {"reach": 2.1}))
	p.put("crumbs", 58.4, 40.6, 130, {"n": 3}, {"free": true})
	p.put("hollowlog", 66.6, 38.6, 0, {}, u("hollowlog", "Hollow log", "There's a tiny doorbell.", {"reach": 2.2}))
	p.put("thedon", 63.6, 40.2, 0, {}, u("thedon", "Somebody in a hat", "He's a raccoon. In a hat. He's washing a nickel. He hasn't looked up."))
	p.put("shinypile", 69.6, 40.0, 0, {}, u("shinypile", "A pile of shiny things", "Bottle caps, forks, a bike bell, four wedding rings, and the key to the city.", {"reach": 1.7}))
	p.put("tenderboxes", 63.4, 37.0, 0, {}, {})
	p.put("torchpole", 69.4, 36.6, 0, {}, {})
	p.put("rock", 27.0, 40.8, 0, {"n": 1})
	p.put("rock", 22.6, 31.6, 0, {"n": 2})
	p.put("notice", 24.4, 30.2, 0, {"post": 1, "t": "BIGFOOT\nCROSSING\nNEXT 2 MI", "w": 1.3, "h": 1.0, "px": 0.2, "c": "e8c83a"}, u("bigfootsign", "Road sign", "\"BIGFOOT CROSSING.\" Somebody's crossed out \"BIG\" and put \"AVERAGE\".", {"reach": 1.7}))
	p.put("bigprint", 24.6, 33.8, 30, {}, u("bigprint", "Enormous footprint", "Size thirty. Five toes. There's a price sticker in the heel. \"NOVELTY SLIPPERS, $9.\"", {"reach": 1.5, "free": true}))
	p.put("stumpseat", 21.0, 42.6, 0, {}, u("chessstump", "Chess on a stump", "Somebody's playing chess against a squirrel. The squirrel's got BOTH queens.", {"reach": 1.6}))
	# trees, and plenty of them, but never in the way
	var rng := RandomNumberGenerator.new()
	rng.seed = 41
	var keep: Array = [Rect2(4, 28, 21, 16), Rect2(33, 27, 6, 20), Rect2(16, 25, 28, 5), Rect2(37, 15, 22, 21), Rect2(42, 4, 18, 14), Rect2(61, 14, 12, 18), Rect2(55, 18, 5, 22), Rect2(54, 34, 19, 9), Rect2(28, 31, 6, 6), Rect2(40, 36, 20, 8), Rect2(22, 18, 14, 9), Rect2(8, 19, 10, 9), Rect2(29, 42, 20, 5), Rect2(24, 29, 5, 3), Rect2(58, 26, 8, 6)]
	var done: Array = []
	for i in 700:
		var at := Vector2(rng.randf_range(0.8, 75.0), rng.randf_range(0.8, 53.2))
		if at.y > 45.0 and at.y < 52.4 or wet(at.x, at.y) or wet(at.x - 1, at.y - 1) or wet(at.x, at.y - 1.6):
			continue
		if keep.any(func(r: Rect2) -> bool: return r.has_point(at)) or done.any(func(q: Vector2) -> bool: return q.distance_to(at) < 2.5):
			continue
		done.append(at)
		p.put("pine" if rng.randf() < 0.8 else "bush", at.x, at.y, rng.randf() * 360.0, {"n": i % 3, "s": rng.randf_range(0.85, 1.25)})

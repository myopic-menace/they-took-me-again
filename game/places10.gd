class_name Places10
## Inside his head: eight small islands in the dark, one for each dream (dreams.gd).

const WIDE := 18
const DEEP := 14


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


## Where a dream's island starts.
static func corner(n: int) -> Vector2i:
	return Vector2i(5 + (n % 4) * 26, 6 + (n / 4) * 34)


static func dream(p: Place) -> void:
	p.size_up("dream", 108, 60, Color("0a0812"), 0)
	p.sky = false
	p.tint = Color("8a80c0")
	p.glow = 0.62
	p.tune = "dream"
	for n in Dreams.LIST.size():
		var c := corner(n)
		var x := float(c.x)
		var z := float(c.y)
		var f: Array = [[Color("8a8880"), 2], [Color("6a2434"), 15], [Color("c8b890"), 5], [Color("3a5a3a"), 6], [Color("4a3428"), 1], [Color("c89a5a"), 17], [Color("28423a"), 14], [Color("4a4a7a"), 15]][n]
		p.ground(c.x, c.y, WIDE, DEEP, f[0], f[1])
		p.block(Vector3(x + WIDE / 2.0, 0, z - 0.3), Vector3(WIDE + 2, 1, 0.6))
		p.block(Vector3(x + WIDE / 2.0, 0, z + DEEP + 0.3), Vector3(WIDE + 2, 1, 0.6))
		p.block(Vector3(x - 0.3, 0, z + DEEP / 2.0), Vector3(0.6, 1, DEEP + 2))
		p.block(Vector3(x + WIDE + 0.3, 0, z + DEEP / 2.0), Vector3(0.6, 1, DEEP + 2))
		for q: Array in [[-2.0, 3.0], [20.5, 8.0], [6.0, -3.0], [13.0, 17.0]]:
			p.put("adrift", x + q[0], z + q[1], 0, {"n": n * 3 + int(q[1])}, {"free": true})
		p.put("bulb", x + 5, z + 7, 0, {"lc": ["ffd8a0", "ffb070", "fff0d0", "ff9a50", "ffd0a0", "d0e8ff", "8affc8", "c0a8ff"][n], "e": 1.7, "r": 10.0}, {"free": true})
		p.put("bulb", x + 13, z + 6, 0, {"lc": ["d0c0ff", "ff8a90", "d0e8ff", "8ab0ff", "d0a0ff", "ffe8c0", "8ad8ff", "ffb0e0"][n], "e": 1.5, "r": 10.0}, {"free": true})
		p.spots[Dreams.LIST[n].id] = Vector3(x + 9, 0, z + 11.5)
	var at := func(n: int, dx: float, dz: float) -> Vector2: return Vector2(corner(n)) + Vector2(dx, dz)
	var add := func(n: int, kind: String, dx: float, dz: float, turn := 0.0, o := {}, use := {}) -> void:
		var q: Vector2 = at.call(n, dx, dz)
		p.put(kind, q.x, q.y, turn, o, use)
	# everybody agrees
	add.call(0, "statue", 9, 3)
	add.call(0, "lamppost", 2.0, 9.6)
	add.call(0, "lamppost", 16.0, 9.6)
	add.call(0, "bench", 5.0, 4.0)
	add.call(0, "bench", 13.0, 4.0)
	add.call(0, "tree", 1.6, 2.0)
	add.call(0, "tree", 16.4, 2.0)
	add.call(0, "bigsign", 9, 6.4, 0, {"t": "YOU WERE RIGHT", "w": 3.6, "h": 0.7, "y": 1.2, "px": 0.42, "c": "2a5a3a"}, u("dreamsign", "Sign", "\"YOU WERE RIGHT.\" It's got my face on it. It's got my GOOD side."))
	# the throne of tenders
	add.call(1, "tenderking", 9, 2.0, 0, {}, u("dreamking", "The Tender King", "", {"reach": 3.2}))
	add.call(1, "saucemoat", 9, 6.4, 0, {}, u("dreammoat", "Three pools of sauce", "", {"reach": 2.6}))
	for i in 3:
		add.call(1, "tendercourt", 2.6, 3.4 + i * 2.6, 90, {}, u("dreamcourt", "The court", "", {"reach": 1.9}) if i == 1 else {})
		add.call(1, "tendercourt", 15.4, 3.4 + i * 2.6, 270)
	# an inch tall
	add.call(2, "bigbowl", 3.6, 3.4, 0, {}, u("dreambowl", "Cereal", "It's the size of a swimming pool. There's a lifeguard. No. That's a raisin."))
	add.call(2, "bigspoon", 5.4, 9.4, 64)
	add.call(2, "bigmug", 15.0, 3.4, 0, {}, u("dreammug", "A mug", ""))
	add.call(2, "bigtoaster", 9.8, 2.6, 0, {}, u("dreamtoaster", "The toaster", "", {"reach": 3.4}))
	add.call(2, "crumb", 12.6, 9.0, 20, {}, u("dreamcrumb", "A crumb", "", {"reach": 1.7}))
	# the tenth gnome
	for i in 9:
		var a := deg_to_rad(110.0 + i * 36.0)
		add.call(3, "biggnome", 9 + cos(a) * 4.4, 6.4 + sin(a) * 4.0, 90.0 - rad_to_deg(a) + 180.0, {"c": ["c8382e", "3a6ab0", "4a9a5a", "d8a83a"][i % 4]}, u("dreamgnome", "The first gnome", "", {"reach": 1.9}) if i == 2 else {})
	add.call(3, "campfire", 9, 6.4)
	add.call(3, "logseat", 10.6, 10.0, 0, {}, u("dreamlog", "An empty log", "", {"reach": 1.7}))
	for q: Array in [[1.2, 1.4], [16.8, 1.4], [0.8, 6.0], [17.2, 6.4]]:
		add.call(3, "pine", q[0], q[1])
	# the court of hats
	add.call(4, "hatjudge", 9, 1.9, 0, {}, u("dreamjudge", "The judge", "", {"reach": 2.9}))
	add.call(4, "hatjury", 2.0, 7.0, 0, {}, u("dreamjury", "The jury", "", {"reach": 3.4}))
	add.call(4, "podium", 9, 7.6, 180)
	add.call(4, "pew", 13.6, 8.6, 180)
	add.call(4, "pew", 13.6, 10.4, 180)
	add.call(4, "hatstand", 15.6, 3.0)
	add.call(4, "hatstand", 5.6, 1.6)
	# the reunion
	add.call(5, "bleachers", 9, 1.8, 0, {"w": 14.0})
	add.call(5, "bigsign", 9, 3.6, 0, {"t": "WELCOME BACK, EVERYONE (AND NORBERT)", "w": 6.4, "h": 0.6, "y": 2.3, "px": 0.34, "c": "7a2a4a"}, u("dreambanner", "The banner", "\"WELCOME BACK, EVERYONE. (AND NORBERT.)\" They've put me in BRACKETS.", {"free": true, "reach": 1.8}))
	add.call(5, "pantspodium", 9, 5.4, 0, {}, u("dreampants", "My pants", "", {"reach": 2.0}))
	for i in 6:
		var q := Vector2([4.0, 6.0, 12.0, 14.0, 5.0, 13.2][i], [8.2, 9.8, 9.8, 8.2, 11.6, 11.8][i])
		add.call(5, "mannequin", q.x, q.y, 180, {}, u("dreamcrowd", "The class", "", {"reach": 1.6}) if i == 1 else {})
	add.call(5, "balloons", 1.6, 4.4)
	add.call(5, "balloons", 16.4, 4.4)
	add.call(5, "mirrorball", 9, 8.4, 0, {}, {"free": true, "s": 1.8})
	# the forum
	add.call(6, "replywall", 9, 1.4, 0, {}, u("dreamwall", "The Forum", "\"41,207 posts. 41,207 by me. One view.\" who?"))
	for k in 2:
		add.call(6, "seats", 4.4 + k * 9.2, 4.4, 180, {"n": 7, "rows": 2}, {"free": true})
		add.call(6, "seats", 4.4 + k * 9.2, 7.2, 180, {"n": 7, "rows": 2}, {"free": true})
	# the chair
	add.call(7, "gamechair", 7.0, 6.0, 20, {}, u("dreamchair", "My chair", "", {"reach": 1.7}))
	add.call(7, "rug", 7.0, 6.4, 0, {"c": "7a5a8a"})
	add.call(7, "lamp", 4.6, 4.6)
	add.call(7, "dreamdoor", 14.0, 3.0, 0, {}, u("dreamdoor", "A door", "", {"reach": 1.9}))


## Pudding Falls High, after dark. School's been out for some time (school.gd).
static func school(p: Place) -> void:
	p.size_up("school", 72, 48, Color("0c0d12"), 0)
	p.sky = false
	p.tint = Color("a8a4b8")
	p.glow = 0.5
	p.tune = "school"
	p.house("school", 3, 3, 66, 42, {"roof": "none", "c": "3a2a2a", "p": 0})
	var brick := Color("b8a088")
	p.room("school", "Room 3", 4, 5, 15, 13, Color("b89a6a"), 1, Color("8aa890"), 0)
	p.room("school", "Science", 19, 5, 13, 13, Color("8a9094"), 5, Color("8ab0b8"), 14)
	p.room("school", "Cafeteria", 32, 5, 20, 13, Color("c8b890"), 14, Color("d8a85a"), 14)
	p.room("school", "Principal's Office", 52, 5, 15, 13, Color("6a4a3a"), 4, Color("7a5a48"), 17)
	p.room("school", "The hall", 4, 18, 63, 6, Color("a8a498"), 14, brick, 2)
	p.room("school", "The gym", 4, 24, 28, 19, Color("c8924a"), 17, Color("a86a4a"), 2)
	p.room("school", "Band room", 32, 24, 11, 19, Color("5a4a6a"), 4, Color("8a7aa0"), 8)
	p.room("school", "Boiler room", 43, 24, 12, 19, Color("5a5a58"), 13, Color("6a5a54"), 2)
	p.room("school", "Way out", 55, 24, 12, 19, Color("9a9488"), 14, brick, 2)
	for q: Array in [[10, 18, "c8a060"], [24, 18, "5a8a9a"], [58, 18, "5a3a2a"], [53, 24, "5a5a5a"], [37, 24, "7a5a9a"]]: p.door(q[0], q[1], 0, {"c": q[2]})
	p.gap(40, 18, 0, 4)
	p.gap(16, 24, 0, 3)
	p.gap(58, 24, 0, 5)
	# homeroom
	p.put("blackboard", 11.0, 5.0, 0, {"w": 6.0, "t": "WELCOME BACK\nPLEASE SIT DOWN\nTHAT MEANS YOU, STEVE"}, Places.u("n_board", "Blackboard", "\"PLEASE SIT DOWN. THAT MEANS YOU, STEVE.\" He's holding the chair. He's being POLITE to it.", {"reach": 1.7}))
	p.put("desk", 14.6, 7.0, 0, {}, Places.u("n_teacher", "Teacher's desk", "An apple. A mop bucket. A stack of quizzes, marked in advance."))
	for r in 3:
		for i in 4:
			p.put("schooldesk", 6.6 + i * 2.6, 10.0 + r * 2.3, 0, {"c": ["3a6a8a", "8a5a3a", "4a7a5a"][(i + r) % 3]}, Places.u("n_desk", "My old desk", "It's got my name on it. And \"THE LIGHTS\". And a drawing of a duck, looking suspicious.", {"reach": 1.4}) if i == 1 and r == 1 else {})
	p.put("clock", 16.6, 5.0, 0, {}, {"free": true})
	p.put("globe", 5.2, 6.2, 0, {}, Places.u("n_globe", "Globe", "Ohio's bigger than I remember. Somebody's drawn it bigger."))
	# science
	for i in 2: p.put("labtable", 22.6 + i * 6.0, 9.8, 0, {}, Places.u("n_lab%d" % i, "Lab table", ["It's bubbling. There's nobody here. WHO'S IT BUBBLING FOR?", "Four beakers. One of them's lemonade. It's a test. It's ALWAYS a test."][i]))
	p.put("skeleton", 20.4, 6.4, 0, {}, Places.u("n_bones", "Skeleton", "\"MR. BONES.\" He's got better posture than me. He's got NOTHING HOLDING IT."))
	p.put("blackboard", 26.0, 5.0, 0, {"w": 5.0, "t": "TODAY: BIRDS\nARE THEY?"}, Places.u("n_birds", "Blackboard", "\"BIRDS. ARE THEY?\" FINALLY. A real curriculum.", {"reach": 1.7}))
	p.put("bigshelf", 30.8, 8.0, 270, {}, Places.u("n_jars", "Jars", "Things in jars. One of them's pickles. I had two before I read the others."))
	# lunch
	p.put("lunchcounter", 41.0, 7.4, 0, {"w": 9.0}, Places.u("n_counter", "Lunch counter", "Tender Friday. It's Wednesday. RULES mean something else after dark.", {"reach": 1.3}))
	p.put("clothbanner", 41.0, 5.0, 0, {"t": "EVERY DAY IS TENDER FRIDAY", "w": 6.6, "c": "b8602a"}, {"free": true})
	for i in 3: p.put("lunchtable", 35.8 + i * 5.4, 11.4, 0, {"tray": 1, "c": ["c8602a", "3a8a6a", "4a6ab0"][i]}, Places.u("n_table%d" % i, "Lunch table", ["Brad's table. It's got a DRESS code.", "My gum's still under here. It's gone hard. Like me.", "The quiet table. It's the best one. You can hear everything from here."][i], {"reach": 1.7}))
	for i in 2: p.put("lunchtable", 38.4 + i * 5.4, 15.0, 0, {"c": ["4a6ab0", "c8602a"][i]})
	p.put("milkcrate", 48.0, 7.2, 0, {}, Places.u("n_milk", "Milk cartons", "School milk. It's two percent milk. It's ninety eight percent secrets."))
	p.put("vending", 50.8, 6.2, 0, {"t": "FRUIT?", "c": "4a8a4a"}, Places.u("n_vend", "Vending machine", "It only sells apples. One's been in there since I was fifteen. I named him."))
	# the office
	p.put("mayordesk", 60.0, 9.0, 0, {}, Places.u("n_pdesk", "Principal's desk", "\"PRINCIPAL.\" There's no name on it. There's a smudge where a name was.", {"reach": 1.6}))
	p.put("mixdesk", 55.0, 6.2, 0, {}, Places.u("n_pa", "The PA", "The microphone. The voice. There's a cough drop stuck to it.", {"reach": 1.5}))
	p.put("filing", 65.6, 6.2, 0, {}, Places.u("n_files", "Filing cabinet", "\"P: PARKING. PENCILS. PLUNKETT.\" Plunkett's the thick one."))
	p.put("caprack", 60.4, 5.0, 0, {}, Places.u("n_caps", "Five hats on pegs", "Teacher. Coach. Lunch. Science. Principal. Five hats. Five jobs. ...And they're all the same size.", {"free": true, "reach": 1.8}))
	p.put("plant", 53.0, 16.6)
	p.put("waitbench", 56.0, 16.4, 0)
	# the hall
	p.put("lockerrow", 7.0, 18.5, 0, {"n": 8, "c": "8a3a3a"})
	p.put("lockerrow", 15.4, 18.5, 0, {"n": 12, "c": "8a3a3a", "t": "88", "at": 5}, Places.u("n_locker", "Locker 88", "Eighty eight. Like TruthHound. That's where it CAME from. ...I've said too much.", {"reach": 1.5}))
	p.put("lockerrow", 30.4, 18.5, 0, {"n": 13, "c": "3a5a7a"})
	p.put("trophycase", 48.2, 18.5, 0, {}, Places.u("n_trophies", "Trophy case", "Spelling. Sousaphone. \"MOST IMPROVED PARKING.\" There's a space where mine would go."))
	p.put("clothbanner", 53.4, 18.0, 0, {"t": "GO, SPOONS", "w": 3.4}, {"free": true})
	p.put("drinker", 64.6, 18.6, 0, {}, Places.u("n_drink", "Drinking fountain", "It comes out sideways. It's always come out sideways. I'm wet now."))
	p.put("notice", 20.4, 18.0, 0, {"t": "NIGHT SCHOOL\nALL WELCOME", "w": 1.0, "h": 0.7, "px": 0.15}, Places.u("n_notice", "Notice", "\"NIGHT SCHOOL. ALL WELCOME. ESPECIALLY YOU.\" It's got a lot of tape on it. It's been up for YEARS.", {"free": true, "reach": 1.6}))
	p.put("mopbucket", 34.8, 20.0, 0, {}, Places.u("n_mop", "Mop and bucket", "It's still wet. He was JUST here."))
	# the gym
	p.put("hoop", 5.4, 34.0, 90)
	p.put("climbrope", 28.6, 27.0, 0, {}, Places.u("n_rope", "The rope", "The rope. We've got HISTORY. It won.", {"reach": 1.6}))
	p.put("ballcart", 24.0, 25.6, 0, {}, Places.u("n_balls", "Dodgeballs", "They remember me."))
	p.put("bleachers", 10.0, 25.6, 0, {"w": 9.0})
	p.put("spoonsuit", 20.4, 25.4, 0, {}, Places.u("n_spoon", "The Fighting Spoon", "The mascot. He's got gloves. He's got EYEBROWS. Who's he FIGHTING? ...Soup?", {"reach": 1.6}))
	# the band room
	p.put("drumkit", 35.0, 27.0, 0, {}, Places.u("n_drums", "Drums", "I played these once. It was described as \"an incident\"."))
	p.put("tuba", 39.6, 25.8, 0, {}, Places.u("n_tuba", "Tuba", "There's something living in it. It's in B flat."))
	p.put("piano", 34.4, 32.4, 90, {}, Places.u("n_piano", "Piano", "Every key works except the one you need."))
	p.put("seats", 37.6, 36.0, 0, {"n": 7, "rows": 3}, {"free": true})
	# downstairs, except that it isn't
	p.put("recordwall", 48.0, 25.0, 0, {"w": 8.0}, Places.u("n_records", "Permanent records", "The PERMANENT RECORD. It's REAL. They always said it was real. I thought it was a THREAT.", {"reach": 1.7}))
	p.put("boiler", 45.2, 30.4, 90, {}, Places.u("n_boiler", "Boiler", "It knocks. I used to have my lunch in here. I knocked back."))
	p.put("couch", 51.0, 38.0, 0, {}, Places.u("n_couch", "Couch", "It's got a cushion. It's got TWO cushions. Somebody sleeps here."))
	p.put("boxes", 45.4, 39.0, 0, {"t": "CHAIRS\nT & RETURN"})
	# the way out
	p.put("table", 63.6, 27.4, 0, {}, Places.u("n_signin", "Sign-in book", "\"NIGHT SCHOOL. SIGN IN.\" Regular Steve's signed it with a drawing of a lamp."))
	p.put("plant", 56.4, 41.0)
	p.put("plant", 65.6, 41.0)
	p.put("bin", 65.8, 25.0)
	for q: Array in [[8, 8, "ffe8c0"], [15, 13, "ffe8c0"], [26, 9, "c8f0ff"], [38, 11, "ffd8a0"], [47, 12, "ffd8a0"], [60, 9, "ffb878"], [10, 21, "d8e4ff"], [25, 21, "d8e4ff"], [41, 21, "d8e4ff"], [56, 21, "d8e4ff"], [11, 31, "ffe0b0"], [24, 31, "ffe0b0"], [11, 39, "ffd0a0"], [24, 39, "ffd0a0"], [37, 31, "d8b0ff"], [49, 32, "ff9a60"], [61, 32, "d8e4ff"]]:
		p.put("bulb", q[0], q[1], 0, {"lc": q[2], "e": 1.5, "r": 9.0}, {"free": true})
	p.put("board", 61.0, 42.9, 180, {"t": "OUT", "w": 1.4, "h": 0.5, "px": 0.3, "c": "8a2a2a"}, Places.u("schoolbus", "The Number 9, waiting outside", "", {"free": true, "reach": 2.4}))
	p.spots = {"door": Vector3(61.0, 0, 39.0), "hall": Vector3(30.0, 0, 21.6), "room": Vector3(9.2, 0, 16.6), "desk": Vector3(9.2, 0, 13.2), "locker": Vector3(14.9, 0, 20.0), "lunch": Vector3(41.0, 0, 9.6), "gym": Vector3(17.5, 0, 31.0), "office": Vector3(58.6, 0, 12.0), "records": Vector3(48.6, 0, 27.4), "band": Vector3(37.6, 0, 29.0), "tables": Vector3(46.6, 0, 13.4)}

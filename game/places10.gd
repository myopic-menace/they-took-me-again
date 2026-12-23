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
	add.call(6, "replywall", 9, 1.4, 0, {}, u("dreamwall", "The Forum", "\"41,207 posts. 41,207 by me. One view.\" WHO?"))
	for k in 2:
		add.call(6, "seats", 4.4 + k * 9.2, 4.4, 180, {"n": 7, "rows": 2}, {"free": true})
		add.call(6, "seats", 4.4 + k * 9.2, 7.2, 180, {"n": 7, "rows": 2}, {"free": true})
	# the chair
	add.call(7, "gamechair", 7.0, 6.0, 20, {}, u("dreamchair", "My chair", "", {"reach": 1.7}))
	add.call(7, "rug", 7.0, 6.4, 0, {"c": "7a5a8a"})
	add.call(7, "lamp", 4.6, 4.6)
	add.call(7, "dreamdoor", 14.0, 3.0, 0, {}, u("dreamdoor", "A door", "", {"reach": 1.9}))

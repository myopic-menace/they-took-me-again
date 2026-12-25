class_name Places17
## The world of Basements And Badgers, as laid out on the table (quest.gd).


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func quest(p: Place) -> void:
	p.size_up("quest", 92, 44, Color("7a5030"), 17)
	p.tune = "quest"
	# somebody's drawn the map on in felt tip
	p.ground(3, 20, 31, 3, Color("c0ac80"), 15)
	p.ground(40, 20, 23, 3, Color("c0ac80"), 15)
	p.ground(4, 7, 24, 27, Color("6a8c42"), 15)
	p.ground(3, 20, 26, 3, Color("c0ac80"), 15)
	p.ground(43, 8, 17, 28, Color("5a8040"), 15)
	p.ground(43, 20, 17, 3, Color("b8a67c"), 15)
	p.ground(34, 0, 6, 44, Color("4a2412"), 19)
	# ---- the village
	p.house("tavern", 6, 8, 14, 9, {"roof": "none", "c": "c8a070", "p": 15})
	p.room("tavern", "The Soggy Coaster", 6, 8, 14, 9, Color("b89060"), 15, Color("c8a274"), 15)
	p.door(13, 17, 0, {"id": "rs_inn", "name": "The Soggy Coaster", "c": "7a4a2a"})
	p.put("rs_bar", 11.0, 10.0, 0, {"w": 5.0})
	for q: Array in [[15.6, 14.4], [17.6, 13.0], [8.0, 14.6], [9.4, 15.2]]: p.put("rs_stool", q[0], q[1], 0)
	p.put("rs_die", 8.6, 13.4, 20, {"s": 0.8, "c": "e8e4da"}, u("rs_d1", "A table", "It's a six-sided TABLE. It's got somebody's drink on the five."))
	p.put("tube", 13, 12, 0, {"lc": "ffd8a0", "e": 1.3, "r": 10.0}, {"free": true})
	p.put("rs_milk", 25.0, 11.0, 270, {"t": "MILK"}, u("rs_house1", "A cottage", "A humble cottage. Two percent."))
	p.put("rs_milk", 7.0, 28.6, 0, {"t": "OAT", "b": "8a6a3a", "c": "e8dcc0"}, u("rs_house2", "The mayor's house", "The rich end of the village. They've got OAT."))
	p.put("rs_cards", 22.0, 30.4, 10, {}, u("rs_cards", "The castle", "The castle. It's stood for a thousand years. Nobody BREATHE."))
	p.put("rs_mug", 13.6, 30.0, 20, {}, u("rs_mug", "The wizard's tower", "The wizard's tower. It's warm. It smells like Colombia. It says he's the number one MOM."))
	p.put("rs_can", 27.0, 28.6, 0, {}, u("rs_can", "The watchtower", "They can see an enemy coming for MILES. If you shake it, everybody dies."))
	p.put("rs_sign", 28.6, 18.6, 0, {"t": "EAST: DOOM\nWEST: SNACKS", "px": 0.24}, u("rs_sign1", "A signpost", "\"EAST: DOOM. WEST: SNACKS.\" It's the hardest choice a hero ever has to make."))
	p.put("rs_eraser", 17.4, 25.4, 30, {}, u("rs_eraser", "A bench", "It's the Bench of Regret. It says \"MISTAKES\". I use it a LOT."))
	p.put("rs_die", 24.6, 24.4, 40, {"s": 1.1, "c": "3a6aa8"}, u("rs_d2", "An ancient stone", "Nobody knows who left it here. It's got three holes in it. Or five. Depends how you FALL on it."))
	p.put("rs_nachos", 4.6, 35.6, 0, {}, u("rs_nachos", "The Nacho Mountains", "The Nacho Mountains. They were taller at eight o'clock."))
	p.put("rs_nachos", 9.6, 37.0, 60)
	p.put("rs_nachos", 15.6, 36.0, 140)
	# ---- the river
	for q: Array in [[35.6, 14.6, 20], [37.8, 10.0, 60], [36.4, 27.6, 40], [38.2, 32.0, 10], [36.0, 37.4, 70], [37.6, 5.0, 30]]: p.put("rs_ice", q[0], q[1], q[2], {}, {"free": true})
	p.put("rs_ruler", 37.0, 21.5, 0, {}, {"free": true})
	p.block(Vector3(37, 0, 9.9), Vector3(5.6, 1, 21.0))
	p.block(Vector3(37, 0, 33.6), Vector3(5.6, 1, 22.0))
	p.block(Vector3(33.6, 0, 9.9), Vector3(0.5, 0.5, 21.0))
	p.block(Vector3(33.6, 0, 33.6), Vector3(0.5, 0.5, 22.0))
	p.put("rs_none", 32.6, 28.6, 0, {}, u("rs_river", "The Sticky River", "", {"free": true, "reach": 2.2}))
	p.put("rs_can", 31.0, 33.6, 90, {"c": "a83a3a"}, u("rs_source", "The source of the river", "The source of the river. It's on its SIDE, normally. Somebody's stood it up again."))
	p.put("rs_sign", 31.4, 18.2, 0, {"t": "NO PASSING", "px": 0.3}, {})
	# ---- the forest
	var n := 0
	for q: Array in [[45, 11], [48.6, 9.6], [52, 12.4], [56, 10], [58.6, 13], [46.6, 15.6], [50.4, 16.8], [55, 16.4], [44.8, 26.4], [48, 29], [51.6, 26.6], [54.4, 30], [58, 27], [46, 33], [50.6, 33.8], [57.4, 33.4]]:
		p.put("rs_pencil", q[0], q[1], n * 40, {"h": 3.4 + (n * 7 % 5) * 0.5, "c": ["e8b83a", "e8b83a", "3a7a4a", "e8b83a", "a83a3a", "3a5aa8"][n % 6]})
		n += 1
	p.put("rs_broc", 47.4, 25.0, 0, {}, u("rs_broc", "The Great Green Oak", "", {"reach": 2.2}))
	for q: Array in [[43.6, 14.6], [54.6, 13.2], [59.0, 30.6], [48.0, 36.4], [61.0, 9.0]]: p.put("rs_broc", q[0], q[1], q[0] * 40, {"n": int(q[0]) % 3})
	p.put("rs_none", 54.6, 21.5, 0, {}, u("rs_clearing", "A clearing", "", {"free": true, "reach": 1.6}))
	p.put("rs_eraser", 60.8, 17.4, 80, {"n": 1})
	# ---- the dungeon
	p.house("dungeon", 64, 7, 25, 25, {"roof": "none", "c": "4a3a5a", "p": 13})
	p.room("dungeon", "The Hall Of Coasters", 64, 19, 13, 13, Color("6a6474"), 13, Color("5a4a6a"), 13)
	p.room("dungeon", "The Room Of Truth", 64, 7, 13, 12, Color("5a6480"), 13, Color("4a4a6a"), 13)
	p.room("dungeon", "The Lair Of Mittens", 77, 7, 12, 25, Color("7a5a4a"), 13, Color("6a3a3a"), 13)
	p.door(64, 21.5, 1, {"id": "rs_d1", "name": "The Dungeon of Mom's Basement", "c": "5a3a24"})
	p.door(70.4, 19, 0, {"id": "rs_d2", "name": "The Room Of Truth", "lock": "It's sealed. There's a picture of three coasters on it. And three little FEET.", "c": "6a5a8a"})
	p.door(77, 14, 1, {"id": "rs_d3", "name": "The Lair Of Mittens", "lock": "The Mirror of Truth's got to find a LIAR first. It's the rules. I just wrote them.", "c": "8a2f36"})
	p.put("rs_books", 66.6, 19.4, 0, {"w": 4.6, "n": 1}, u("rs_books", "The ancient tomes", "", {"reach": 2.0}))
	p.put("rs_books", 74.4, 19.4, 0, {"w": 4.4, "n": 4})
	p.put("rs_books", 67.0, 7.4, 0, {"w": 4.6, "n": 2})
	p.put("rs_books", 74.2, 7.4, 0, {"w": 4.6, "n": 5})
	p.put("rs_books", 80.0, 7.4, 0, {"w": 5.0, "n": 0})
	p.put("rs_books", 86.0, 7.4, 0, {"w": 5.0, "n": 3})
	var i := 0
	for q: Vector3 in [Vector3(66.6, 0, 23.0), Vector3(70.0, 0, 28.6), Vector3(73.4, 0, 23.0)]:
		p.put("rs_plate", q.x, q.z, 0, {}, u("rs_plate%d" % i, "A coaster of ancient stone", "", {"free": true, "reach": 1.7}))
		i += 1
	p.put("rs_die", 75.4, 29.8, 15, {"s": 1.3, "c": "8a3ac8"}, u("rs_d3x", "A boulder", "It's a TRAP. It rolls after you down a tunnel. It's just a very SHORT tunnel."))
	p.put("rs_stool", 65.4, 30.4, 0)
	p.put("rs_disc", 70.4, 9.0, 0, {}, u("rs_disc", "The Mirror of Truth", "", {"reach": 2.4}))
	var c := Kit.prop("rs_crack", {})
	c.name = "Crack"
	c.position = Vector3(0, 1.55, 0.12)
	c.rotation_degrees.x = -12
	c.hide()
	p.things["rs_disc"]["node"].add_child(c)
	p.put("rs_dragon", 84.4, 13.6, 38, {}, u("rs_dragon", "Mittens", "", {"reach": 3.4}))
	p.put("rs_mug", 86.6, 27.0, 0, {"c": "3a4a6a", "t": "BEST MAN"}, u("rs_mug2", "A cauldron", "It's a cauldron. It's got a teabag in it from the SECOND age."))
	p.put("rs_die", 80.0, 28.6, 60, {"s": 1.0, "c": "2a7a5a"})
	for q: Array in [[70, 25, "c8b0ff", 1.3], [70, 13, "b0c8ff", 1.2], [83, 14, "ffb080", 1.5], [83, 26, "ff9a70", 1.1]]: p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 12.0}, {"free": true})
	p.spots = {"village": Vector3(18.4, 0, 21.6), "bridge": Vector3(42.0, 0, 21.5), "forest": Vector3(60.6, 0, 21.5), "hall": Vector3(70.4, 0, 21.6), "mirror": Vector3(70.4, 0, 14.6)}

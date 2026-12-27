class_name Places20
## Pudding County Courthouse. One courtroom, one cell, no parking. (court.gd)


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func court(p: Place) -> void:
	p.size_up("court", 58, 42, Color("55783c"), 6)
	p.tune = "court"
	p.ground(0, 34, 58, 6, Color("4a4a52"), 7)
	p.ground(0, 32, 58, 2, Color("b8b0a0"), 13)
	p.ground(11, 30, 6, 3, Color("b8b0a0"), 13)
	p.house("court", 8, 6, 40, 24, {"c": "d8d0c0", "p": 13, "rc": "7a6a5a", "roof": "flat"})
	p.room("court", "Lobby", 8, 21, 12, 9, Color("c8bca8"), 5, Color("5a6a5a"), 8)
	p.room("court", "Records", 8, 13, 12, 8, Color("8a8a84"), 14, Color("a8a090"), 0)
	p.room("court", "Holding Cell", 8, 6, 12, 7, Color("7a7a7c"), 13, Color("90908a"), 13)
	p.room("court", "Courtroom One", 20, 12, 20, 18, Color("7a5234"), 1, Color("6a4a34"), 1)
	p.room("court", "Judge's Chambers", 20, 6, 12, 6, Color("5a3034"), 4, Color("3a4a3e"), 8)
	p.room("court", "Evidence", 32, 6, 8, 6, Color("8a8a84"), 14, Color("8a9098"), 0)
	p.room("court", "Snack Machine", 40, 12, 8, 18, Color("b0a890"), 5, Color("7a8a9a"), 0)
	p.room("court", "Jury Room", 40, 6, 8, 6, Color("9a7a5a"), 1, Color("8a9a7a"), 8)
	p.door(14, 30, 0, {"id": "jd_door0", "name": "The way out", "lock": "I'm not leaving without my client.", "c": "5a3a24"})
	p.door(20, 26, 1, {"id": "jd_door1", "name": "Courtroom One", "c": "6a4228"})
	p.door(15, 21, 0, {"id": "jd_doorr", "name": "Records", "c": "5a5a5a"})
	p.door(12, 13, 0, {"id": "jd_doorc", "name": "Holding cell", "c": "4a4a52"})
	p.door(36, 12, 0, {"id": "jd_doore", "name": "Evidence", "c": "5a5a5a"})
	p.door(23, 12, 0, {"id": "jd_door3", "name": "Judge's Chambers", "lock": "\"HON. W. PIKE. KNOCK.\" I knocked. It said \"NOT NOW\".", "c": "6a4228"})
	p.door(40, 24, 1, {"id": "jd_door2", "name": "Snack machine", "lock": "\"OPEN DURING TRIALS ONLY.\" You can't just HAVE justice snacks.", "c": "5a5a5a"})
	p.door(44, 12, 0, {"id": "jd_doorj", "name": "Jury room", "c": "6a4228"})
	for x: float in [10.6, 17.6, 25.0, 30.0, 35.0, 44.0]: p.window(x, 30, 0)
	# ---- outside
	for q: Array in [[4.0, 12.0], [5.0, 26.0], [52.0, 10.0], [53.0, 24.0]]: p.put("tree", q[0], q[1], q[0] * 31.0)
	for i in 7: p.put("bush", 22.0 + i * 3.4, 31.2, i * 50.0)
	p.put("lamppost", 9.0, 32.6, 0)
	p.put("lamppost", 34.0, 32.6, 0)
	p.put("jd_sign", 20.0, 33.0, 0)
	p.put("car", 42.0, 36.4, 90, {"c": "d8d4c4", "police": 1})
	# ---- the lobby
	p.put("jd_book", 11.2, 23.0, 0, {}, u("jd_book", "Visitors' book", "", {"reach": 1.7}))
	p.put("jd_justice", 18.4, 22.6, 0, {}, u("jd_justice", "Justice", "She's got a blindfold, and scales. Somebody's put a sandwich in one side. Justice is leaning."))
	p.put("waitbench", 9.0, 26.6, 90)
	p.put("plant", 18.8, 28.8)
	p.put("notice", 9.6, 21.12, 0, {}, u("jd_board", "Bulletin board", "\"TODAY: THE PEOPLE V. A CAT. TOMORROW: THE PEOPLE V. PARKING.\" They've been trying parking since 1988."))
	# ---- records
	p.put("jd_lost", 18.4, 14.2, 0, {}, u("jd_lost", "Lost and found", "", {"reach": 1.7}))
	for i in 4: p.put("filing", 8.6, 14.6 + i * 0.9, 90, {}, u("jd_files", "Old cases", "\"THE PEOPLE V. A HILL.\" \"SMITH V. SMITH V. OTHER SMITH.\" \"IN RE: THE SMELL.\" This is better than television.") if i == 1 else {})
	p.put("boxes", 17.6, 19.2, 0)
	# ---- the cell
	for i in 4: p.put("cellbars", 16.0, 7.5 + i, 90)
	p.put("waitbench", 18.6, 7.0, 0)
	p.put("jd_cushion", 14.0, 8.4, 0, {}, {"free": true})
	p.put("jd_scratch", 10.0, 6.12, 0, {}, u("jd_wall", "Marks on the wall", "Scratches. Four, and a line through. He's been counting the days. ...He's been here one night. He's counting naps."))
	p.put("jd_bowl", 13.0, 9.2, 0, {}, u("jd_bowl", "His last meal", "Dry food. The CHEAP dry food. There are rules about prisoners."))
	# ---- courtroom one
	p.put("jd_bench", 30.0, 13.9, 0, {}, u("jd_benchl", "The judge's bench", "There's a gavel. There's a smaller gavel, for smaller crimes."))
	p.put("jd_plaque", 27.0, 12.12, 0, {}, u("jd_plaque", "Where the fish was", "", {"free": true, "reach": 2.6}))
	p.put("jd_eagle", 30.0, 12.1, 0, {}, {"free": true})
	p.put("jd_stand", 34.4, 14.7, 0, {}, {})
	p.put("townflag", 38.8, 13.0, 0)
	p.put("jd_jurybox", 21.8, 18.4, 90, {}, u("jd_jury", "The jury", "Twelve cats, good and true. Nine of them are asleep. That's about normal.", {"reach": 2.6}))
	p.put("jd_ledge", 24.2, 14.6, 90)
	p.put("jd_cup", 24.2, 14.9, 90, {}, u("jd_cup", "A cup", "", {"free": true, "reach": 0.0}))
	p.put("jd_steno", 27.0, 16.7, 180)
	p.put("jd_table", 28.0, 20.4, 0, {"t": "DEFENSE"}, u("jd_deft", "The defense table", "Water. A pencil. A brush. That's all a legal team needs."))
	p.put("jd_table", 33.2, 20.4, 0, {"t": "THE PEOPLE"})
	p.put("jd_chart", 35.6, 21.6, 330, {}, u("jd_chart", "Brad's chart", "\"CATS\". It goes up. There aren't any numbers on it."))
	for z: float in [26.0, 28.0]:
		for x: float in [26.4, 28.8, 32.4, 34.8]: p.put("pew", x, z, 180)
	for i in 4: p.put("jd_rail", 25.8 + i * 1.5 + (2.3 if i > 1 else 0.0), 24.2, 0)
	p.put("vending", 47.2, 14.0, 270, {}, u("jd_vend", "Justice snacks", "\"HUNG JERKY.\" \"PLEA BARGAIN PRETZELS.\" \"NOTHING BUT THE FRUIT.\" That's the best thing in this building."))
	p.put("waitbench", 41.0, 18.0, 90)
	p.put("plant", 47.0, 28.6)
	p.put("table", 44.0, 8.0, 0)
	p.put("jd_bowl", 42.0, 8.0, 0, {}, u("jd_tuna", "Twelve bowls", "\"SEQUESTERED JURY. DO NOT PET.\" I petted. I'd do it again."))
	# ---- the chambers
	p.put("jd_desk", 27.0, 8.0, 0, {}, u("jd_desk", "The judge's desk", "", {"reach": 2.0}))
	p.put("coatrack", 21.2, 7.0, 0, {}, {})
	p.put("jd_robe", 22.4, 6.5, 0, {}, u("jd_robe", "A black robe", "", {"reach": 1.7}))
	p.put("jd_toolbox", 30.8, 9.8, 270, {}, u("jd_toolbox", "A toolbox", "", {"reach": 1.7}))
	p.put("jd_lawbooks", 30.4, 6.3, 0, {}, u("jd_law", "Law books", "\"THE LAW, A TO C.\" \"THE LAW, D TO K.\" There's no L TO Z. That's where they get you."))
	p.put("plant", 24.4, 6.6)
	# ---- evidence
	p.put("jd_box", 36.8, 8.2, 0, {}, u("jd_box", "The box", "", {"reach": 1.9}))
	p.put("shelf", 33.0, 6.4, 0, {}, u("jd_shelf", "Evidence shelf", "A shoe. A smaller shoe. A turnip, with a TAG on it. \"EXHIBIT T.\""))
	p.put("shelf", 34.4, 6.4, 0)
	p.put("boxes", 38.8, 10.6, 0)
	# ---- him, wherever he's meant to be
	for q: Array in [[0, 14.0, 8.4, 0.22, 60], [1, 27.4, 20.4, 0.83, 160], [2, 26.4, 8.1, 0.86, 30]]:
		p.put("cat", q[1], q[2], q[4], {}, u("jd_cat%d" % q[0], "Commander Biscuits", "He's sitting on the paperwork. He's READ it. He's got notes." if q[0] == 1 else "", {"y": q[3], "free": true, "reach": 2.0 if q[0] == 0 else 0.0}))
		if q[0] > 0: p.things["jd_cat%d" % q[0]]["node"].hide()
	for q: Array in [[14, 25, "ffe8c8", 0.8], [14, 17, "e8f0e0", 0.7], [13, 9.5, "c8d8e8", 0.7], [25, 19, "ffe0b0", 0.85], [35, 19, "ffe0b0", 0.85], [30, 26, "ffd8a8", 0.7], [26, 9, "ffd090", 0.9], [36, 9, "e0f0ff", 0.8], [44, 21, "e8f8ff", 0.8], [44, 9, "ffe8c8", 0.7]]: p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 11.0}, {"free": true})
	p.spots = {"lobby": Vector3(14.0, 0, 28.0), "cell": Vector3(12.2, 0, 10.0), "floor": Vector3(30.6, 0, 18.2), "jury": Vector3(25.4, 0, 18.4), "chambers": Vector3(24.0, 0, 9.6)}

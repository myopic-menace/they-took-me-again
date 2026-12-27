class_name Places9
## Pudding Lanes, one Thursday in 1989. Laid out like places.gd. Only Mom ever sees it (mom.gd).


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func lanes(p: Place) -> void:
	p.size_up("lanes89", 42, 34, Color("4e5a3c"), 6)
	p.tune = "lanes"
	p.ground(0, 21, 42, 9, Color("56565e"), 7)
	p.ground(0, 30, 42, 2, Color("8a8880"), 2)
	p.house("alley", 4, 3, 30, 18, {"c": "8a5a6a", "p": 2, "rc": "4a4a52", "roof": "flat"})
	p.room("alley", "Pudding Lanes", 4, 3, 19, 18, Color("7a4a5a"), 4, Color("3a6a8a"), 8)
	p.room("alley", "The Party Corner", 23, 3, 11, 10, Color("5a6a9a"), 4, Color("d8a05a"), 8)
	p.room("alley", "Shoes & Snacks", 23, 13, 11, 8, Color("c8b8a0"), 5, Color("7a9a8a"), 14)
	p.gap(23, 8, 1, 4)
	p.gap(23, 14, 1, 6)
	p.door(13, 21, 0, {"c": "6a3a6a"})
	p.door(14, 21, 0, {"c": "6a3a6a"})
	p.window(6, 21, 0, 4)
	p.window(17, 21, 0, 3)
	p.window(26, 21, 0, 3)
	# seven lanes, and the one behind the door
	for i in 7:
		p.put("lane", 6.4 + i * 2.15, 8.4, 0, {"len": 8.0})
		p.put("pins", 6.4 + i * 2.15, 4.0, 0, {"t": str(i + 1), "c": ["3a5a7a", "7a3a4a", "4a6a4a"][i % 3] if i != 4 else "8a3a7a"})
	p.put("scoresheet", 15.0, 3.1, 0, {}, u("b_score", "The score", "", {"free": true, "reach": 2.0}))
	p.put("notice", 22.92, 5.0, 270, {"t": "STAFF ONLY\n13", "w": 0.9, "h": 0.6, "px": 0.18}, {"free": true})
	p.put("ballrack", 11.6, 13.7, 0)
	p.put("ballrack", 18.4, 13.7, 0)
	for q: Array in [[6.2, 17.0, "b85a3a"], [9.4, 17.0, "3a7a8a"], [17.0, 17.6, "b8883a"], [20.4, 17.6, "7a4a8a"]]:
		p.put("booth", q[0], q[1], 90, {"c": q[2]})
	p.put("mirrorball", 13.6, 15.0, 0, {}, {"free": true, "s": 1.25, "y": -0.65})
	p.put("jukebox", 24.0, 18.9, 90, {}, u("b_juke", "Jukebox", ""))
	p.put("trophies", 5.2, 13.4, 90, {}, u("b_trophies", "The trophy shelf", ""))
	p.put("arcade", 5.0, 19.6, 90, {"t": "GNOME INVADERS", "c": "7a3a3a"}, u("b_arcade", "Gnome Invaders", ""))
	p.put("arcade", 5.0, 18.5, 90, {"t": "PAC GRANDMA", "c": "3a7a5a"})
	# five today
	p.put("partyfort", 28.0, 8.2, 0, {})
	p.put("rocketcake", 31.6, 6.0, 0, {}, u("b_cake", "Birthday cake", ""))
	p.put("partybanner", 28.6, 3.1, 0, {"t": "HAPPY BIRTHDAY NORBERT"}, {"free": true})
	p.put("balloons", 24.0, 4.2)
	p.put("balloons", 33.2, 4.2)
	p.put("balloons", 33.0, 11.2)
	p.put("gifts", 24.6, 5.2, 0, {}, u("b_party", "Birthday presents", ""))
	for q: Array in [[26.2, 11.0, 200], [30.0, 11.2, 160], [31.8, 9.2, 250]]:
		p.put("chair", q[0], q[1], q[2], {"c": "c8603a"})
	# shoes on the right, snacks on the left
	p.put("bar", 29.4, 17.4, 0, {"w": 5.6, "c": "3a5a7a", "till": 1, "p": 17}, u("b_counter", "Shoe counter", "", {"reach": 0.4}))
	p.put("shoewall", 28.2, 13.5, 0, {}, u("b_rights", "A wall of right shoes", ""))
	p.put("vending", 32.4, 13.6, 0, {"t": "TENDERS", "c": "c87a2a"}, u("b_snacks", "Hot tenders", ""))
	p.put("boxes", 33.2, 19.8, 0, {"t": "LOST\nPROPERTY"}, u("b_lost", "Lost property", ""))
	p.put("phone", 25.4, 13.1, 0, {}, u("b_phone", "Payphone", "", {"reach": 1.5}))
	for q: Array in [[8, 9, "9ad0ff"], [15, 9, "ff9ad8"], [20, 9, "9ad0ff"], [8, 17, "ffb080"], [18, 17, "ff9ad8"], [28, 8, "ffd08a"], [28.6, 18.6, "ffe0b0"], [31.0, 15.4, "ffe0b0"]]:
		p.put("bulb", q[0], q[1], 0, {"lc": q[2], "e": 1.7, "r": 8.0}, {"free": true})
	# outside
	p.put("neon", 2.4, 23.4, 0, {"t": "PUDDING LANES", "sub": "LEAGUE FINAL TONIGHT", "w": 5.4})
	p.put("board", 13.9, 21.1, 0, {"t": "BOWL", "w": 3.0, "h": 0.8, "px": 0.55, "c": "3a2a5a", "tc": "ff9ad0", "glow": "ff7ac0"}, {"free": true})
	p.put("wagon", 26.4, 25.8, 0, {}, u("b_wagon", "The Burdick", "", {"reach": 2.2}))
	for q: Array in [[7.0, "5a7a4a", 25.6], [11.0, "b0a890", 25.8], [31.2, "3a5a8a", 25.7], [36.0, "a84a3a", 25.6]]:
		p.put("car", q[0], q[2], 0, {"c": q[1]})
	for x in 9:
		p.put("zebra", 5.0 + x * 4.2, 26.0, 0, {"w": 0.12, "c": "d0ccb8"}, {"free": true, "s": 1.0})
	Places.lampposts(p, 30.6, [6.0, 18.0, 30.0, 39.0])
	p.put("bin", 11.4, 21.8)
	p.put("newsbox", 17.0, 21.8)
	p.put("bench", 8.6, 21.9, 0)
	for q: Array in [[1.6, 5], [1.2, 12], [2.0, 18], [37.5, 6], [40.6, 12], [40.0, 18], [40.2, 3]]:
		p.put("tree", q[0], q[1], q[1] * 40.0)
	p.spots = {"door": Vector3(14.0, 0, 19.6), "party": Vector3(28.0, 0, 10.9), "shoes": Vector3(29.4, 0, 18.8), "lanes": Vector3(15.0, 0, 15.6), "foul": Vector3(15.0, 0, 13.0), "door13": Vector3(21.6, 0, 13.6), "lot": Vector3(24.6, 0, 26.0)}
	p.add_thing("b_lane", p.put("tuft", 15.0, 12.8, 0, {}, {"free": true, "s": 0.01}), "Lane five", "", 1.6)

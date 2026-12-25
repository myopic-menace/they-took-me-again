class_name Places5
## Human-Con, in the Civic Dome on Vleem. Everybody there is dressed as somebody like Norb. Laid out like places.gd.


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func con(p: Place) -> void:
	p.size_up("con", 50, 38, Color("0a0810"), 0)
	p.sky = false
	p.tint = Color("a898d0")
	p.glow = 0.5
	p.tune = "homeworld"
	var wall := Color("9a8ab8")
	p.house("con", 2, 2, 46, 34, {"roof": "none", "c": "181222", "p": 0})
	p.room("con", "Lecture room", 3, 3, 22, 9, Color("6a5a7a"), 4, Color("8a7aa8"), 17)
	p.room("con", "Main stage", 25, 3, 22, 9, Color("7a4a5a"), 4, Color("a87a9a"), 17)
	p.room("con", "Exhibition hall", 3, 12, 44, 15, Color("a89cb8"), 14, wall, 11)
	p.room("con", "Registration", 16, 27, 18, 8, Color("8a86a0"), 10, wall, 10)
	p.gap(12, 12, 0, 4)
	p.gap(34, 12, 0, 5)
	p.gap(22, 27, 0, 6)
	# registration
	p.put("slimebar", 25.0, 32.6, 0, {"w": 4.0})
	p.put("board", 25.0, 27.1, 0, {"t": "HUMAN-CON", "w": 6.0, "y": 2.6, "h": 0.8, "px": 0.6, "c": "4a2a6a", "tc": "ffe08a", "glow": "ffd8a0"}, {"free": true})
	p.put("pad", 18.6, 32.0, 0, {}, u("conexit", "Tube home", "", {"reach": 1.5, "free": true}))
	p.put("waitbench", 30.4, 28.0, 0)
	p.put("nowserving", 31.4, 27.08, 0, {"t": "BADGES: 12"})
	p.put("vending", 32.8, 31.6, 270, {"t": "COFFEE", "c": "6a4a3a"}, u("concoffee", "Coffee machine", "It's hot, it's brown, and it's a carpet sample. ...I've had worse. I've had Mother's.", {"reach": 1.5}))
	p.put("alienplant", 17.0, 28.2)
	p.put("tube", 25.0, 30.0, 0, {"lc": "e8d8ff", "e": 1.6}, {"free": true})
	# the exhibition hall
	p.put("humanrack", 7.2, 19.4, 0, {}, u("conkit", "Human costumes", "A rack of people. One of them's got my jacket."))
	p.put("stall", 9.4, 22.6, 180, {"t": "", "c": "a86a8a"})
	p.put("board", 6.0, 12.1, 0, {"t": "SKIN & THINGS", "w": 4.4, "c": "8a3a5a", "tc": "ffe8d0"}, {"free": true})
	p.put("mannequin", 4.4, 14.0, 20)
	p.put("mannequin", 6.4, 13.8, 340)
	p.put("conbooth", 20.0, 14.0, 0, {"t": "DO HUMANS\nHAVE KNEES?", "c": "5a8a7a"}, u("kneebooth", "Knee booth", "\"DO HUMANS HAVE KNEES?\" I showed him one. He asked if there was ANOTHER.", {"reach": 1.7}))
	p.put("conbooth", 23.6, 14.0, 0, {"t": "FLAT EARTH\nSOCIETY", "c": "7a5a9a"}, u("flatbooth", "Flat Earth booth", "They think the Earth's a casserole dish. I tried to argue. Then I thought about it for a while.", {"reach": 1.7}))
	p.put("conbooth", 27.2, 14.0, 0, {"t": "HUMAN\nSOUNDS", "c": "a8703a"}, u("soundbooth", "Sound booth", "\"Genuine human sounds.\" Track nine's my mother. Track ten's ME, asking for a sandwich.", {"reach": 1.7}))
	p.put("conbooth", 41.0, 20.0, 0, {"t": "BLAD\nDEBUNKS", "c": "a83a3a"}, u("hoaxbooth", "Blad's booth", "There's one on every planet.", {"reach": 1.7}))
	p.put("humanscreen", 44.4, 13.4, 0, {}, u("filmscreen", "The footage", "That's my driveway. That's my mailbox. That's the day I fell over Klaus.", {"reach": 2.2}))
	for q: Array in [[41.6, 15.8], [44.4, 15.8]]:
		p.put("waitbench", q[0], q[1], 180)
	p.put("case", 14.0, 20.0, 0, {"of": "toaster", "t": "ON LOAN"})
	p.put("globe", 31.6, 21.0, 0, {}, u("conglobe", "Model Earth", "They've put Ohio in the middle. FINALLY."))
	p.put("sign", 25.2, 24.4, 0, {"t": "TODAY: SHOES, WHY?\nDO THEY DREAM?\nTHREAT, OR PET?", "w": 2.8, "h": 1.1, "px": 0.22, "c": "4a3a6a"}, u("conboard", "Program", "\"SHOES: WHY?\" Honestly? No idea.", {"reach": 1.8}))
	p.put("cubicledoor", 4.8, 25.8, 90, {"t": "HUMANS", "c": "8aa8c8"}, u("contoilet", "Restrooms", "\"HUMANS\" and \"OTHER\". For the first time in my life, there's no line.", {"reach": 1.5}))
	p.put("alienplant", 46.0, 25.8)
	p.put("alienplant", 34.6, 13.0)
	for x: float in [9.0, 18.0, 27.0, 36.0, 44.0]:
		p.put("tube", x, 19.5, 0, {"lc": "f0e0ff", "e": 1.4}, {"free": true})
	# the lecture room
	p.put("riser", 14.0, 5.2, 0, {"w": 8.0, "d": 2.6})
	p.put("podium", 14.0, 7.0, 0)
	p.put("poster", 10.0, 3.08, 0, {"c": "e8dcc8", "t": "THREAT,\nOR PET?", "px": 0.24}, {"free": true})
	p.put("poster", 18.0, 3.08, 0, {"c": "c8d8e8", "t": "FIG. 1:\nELBOW", "px": 0.2}, {"free": true})
	for z: float in [9.0, 10.4]:
		for x: float in [7.0, 9.6, 18.4, 21.0]:
			p.put("pew", x, z, 180)
	p.put("tube", 14.0, 6.0, 0, {"lc": "ffe8d0", "e": 1.5}, {"free": true})
	# the main stage
	p.put("riser", 37.4, 5.4, 0, {"w": 11.0, "d": 3.4})
	p.put("board", 37.4, 3.1, 0, {"t": "MOST HUMAN HUMAN", "w": 8.0, "y": 2.2, "h": 0.8, "px": 0.5, "c": "a83a6a", "tc": "fff0c8", "glow": "ffb0d8"}, {"free": true})
	p.put("camerastand", 36.0, 9.4, 180, {}, u("constage", "The stage", "\"MOST HUMAN HUMAN.\" I could win this. I could come SECOND in this.", {"reach": 2.0}))
	p.put("table", 28.0, 5.0, 0, {"w": 1.6, "d": 0.8}, u("trophytable", "Prizes", "First prize: an umbrella. It says \"PROPERTY OF K. HENDERSHOT\"."))
	p.put("coatman", 40.8, 5.6, 0, {}, u("coatman", "Coat rack", "First prize. It beat Zib. It beat my mother. And you know what? I can see it."))
	p.put("balloons", 31.4, 4.0, 0, {}, {"free": true})
	p.put("balloons", 45.4, 4.2, 60, {}, {"free": true})
	p.put("tube", 37.4, 6.4, 0, {"lc": "ffd0e8", "e": 1.8}, {"free": true})
	p.spots = {"door": Vector3(20.4, 0, 30.6), "stage": Vector3(37.4, 0, 9.2)}

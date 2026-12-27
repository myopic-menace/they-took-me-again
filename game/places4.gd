class_name Places4
## WPUD Hill: the radio station, the overlook, and the smallest mountain in Ohio. Always after dark. Laid out like places.gd.


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func hill(p: Place) -> void:
	p.size_up("hill", 66, 46, Color("3f5236"), 6)
	p.tune = "hill"
	p.ground(0, 34, 66, 6, Color("55555c"), 7)
	p.ground(6, 24, 14, 10, Color("6a665a"), 13)
	p.ground(30, 21, 4, 13, Color("7a7464"), 13)
	p.ground(18, 3, 4, 18, Color("7a7464"), 13)
	p.ground(18, 20, 16, 3, Color("7a7464"), 13)
	p.ground(47, 6, 11, 11, Color("6a6a62"), 13)
	# the whole town, with its lights on
	p.put("valley", 33, -15, 0, {"w": 96.0, "d": 24.0, "sights": 1}, {"free": true, "y": -5.0})
	p.put("valley", -14, 22, 0, {"w": 24.0, "d": 60.0, "n": 1}, {"free": true, "y": -5.0})
	for i in 17:
		p.put("cliff", 2.0 + i * 4.0, 0.1, 0, {"n": i % 4}, {"free": true})
	for i in 12:
		p.put("cliff", 0.1, 2.0 + i * 4.0, 90, {"n": i % 4}, {"free": true})
	_station(p)
	# the tower
	p.put("radiotower", 52.4, 10.4, 0, {}, u("tower", "WPUD tower", "A hundred and forty feet of steel. It's the only thing in this town that's taller than Mrs. Hendershot's hedge.", {"reach": 2.6}))
	for i in 5:
		p.put("chainlink", 48.0 + i * 2.0, 6.2, 0, {"w": 2.0})
	for i in 3:
		p.put("chainlink", 57.6, 7.4 + i * 2.0, 90, {"w": 2.0})
	p.put("notice", 49.0, 15.6, 0, {"post": 1, "t": "DO NOT CLIMB.\nYOU KNOW\nWHO YOU ARE.", "w": 1.8, "h": 1.0, "px": 0.2}, u("towersign", "Notice", "\"DO NOT CLIMB. YOU KNOW WHO YOU ARE.\" I do. It's nice to be thought of.", {"reach": 1.8}))
	p.put("transmitter", 55.4, 15.2, 0, {"c": "6a7a6a"}, u("junction", "Junction box", "It's humming. It's humming the ACCORDION one."))
	# the overlook
	p.put("binoculars", 10.0, 1.8, 180, {}, u("hillscope", "Pay binoculars", "Gravy Boulevard. Maple Street. There's my window. The light's on. ...There's Mother. She's dancing. By herself."))
	p.put("binoculars", 13.6, 1.8, 180, {}, u("hillscope2", "Pay binoculars", "Mrs. Hendershot's house. Mrs. Hendershot's window. Mrs. Hendershot's binoculars."))
	p.put("sign", 6.2, 3.0, 0, {"t": "SCENIC OVERLOOK\nELEVATION 212 FT", "w": 2.6, "h": 0.9, "px": 0.24}, u("overlooksign", "Scenic overlook", "\"MAY CAUSE ALTITUDE SICKNESS.\" I felt it. Around a hundred and ninety.", {"reach": 1.8}))
	p.put("bench", 8.2, 4.8, 180, {}, u("lookbench", "Bench", "\"IN MEMORY OF THE OTHER BENCH.\""))
	p.put("bench", 13.4, 4.8, 180)
	p.put("picnic", 4.6, 9.4, 0, {"n": 1}, u("picnic1", "Picnic table", "A whole picnic, and nobody near it. Six deviled eggs, all facing me. It's a trap. A delicious trap."))
	p.put("picnic", 9.6, 10.8, 20, {})
	p.put("bin", 12.4, 9.2, 0, {}, u("hillbin", "Trash can", "Four hundred bus transfers and a pizza box. The box says \"FOR LOU. LEAVE AT DOOR. DO NOT LOOK AT LOU.\""))
	# the smallest mountain in Ohio
	p.put("summit", 20.0, 2.6, 0, {}, u("summit", "The summit", "\"FIRST ASCENT, 1911: A COW. SECOND ASCENT: A MAN, LOOKING FOR THE COW.\"", {"reach": 1.9}))
	p.put("guruseat", 3.6, 16.8, 60, {}, u("guruseat", "The Guru's rock", "A cushion. Candles. A briefcase. ...\"PROPERTY OF ACCOUNTS PAYABLE.\"", {"reach": 1.9}))
	p.put("goose", 13.0, 14.6, 200, {}, u("goose", "Goose", "It's wearing a glove. Around its neck. It's not lost. It's never BEEN lost. It's waiting for a phone call."))
	# where people park
	p.put("steamcar", 9.4, 28.6, 180, {}, u("steamcar", "Steamed up car", "The windows are fogged. Someone's written on the inside, backwards. \"HANG UP\".", {"reach": 2.4}))
	p.put("sign", 6.8, 24.6, 0, {"t": "LOVERS' LANE\n2 HR PARKING", "w": 2.0, "h": 0.8, "px": 0.24}, u("lanesign", "Lovers' Lane", "Two hour parking. I've never needed the first one."))
	p.put("satvan", 16.6, 28.4, 180, {}, u("newsvan", "News van", "\"WPUD NEWS*\". And under it, very small: \"*MOSTLY ACCORDION\".", {"reach": 2.4}))
	p.put("stop", 27.6, 33.2, 0, {}, u("hillbus", "Bus stop"))
	p.put("bench", 25.4, 33.0, 0)
	p.put("sign", 37.0, 32.6, 0, {"t": "WPUD\nTHE VOICE OF\nPUDDING FALLS", "w": 3.0, "h": 1.3, "px": 0.3, "c": "5a3a8a"}, u("wpudsign", "WPUD", "\"THE VOICE OF PUDDING FALLS.\" Somebody's added \"(HOARSE)\".", {"reach": 1.9}))
	Places.lampposts(p, 33.0, [4.0, 22.0, 42.0, 60.0])
	p.put("lamppost", 22.6, 19.4, 0)
	p.put("lamppost", 16.8, 6.4, 0)
	for q: Array in [[2.4, 21], [22.6, 27.4], [25.4, 25.0], [38.0, 27.0], [43.0, 24.6], [48.0, 28.0], [54.0, 24.0], [60.6, 27.6], [63.4, 20.0], [61.4, 12.0], [63.2, 5.0], [46.0, 20.6], [57.0, 20.6]]:
		p.put("pine", q[0], q[1], q[0] * 31.0, {"n": int(q[0]) % 3})
	for q: Array in [[3.0, 42.6], [14.0, 43.4], [26.0, 42.4], [35.0, 43.6], [47.0, 42.6], [58.0, 43.4]]:
		p.put("pine", q[0], q[1], q[0] * 17.0, {"n": int(q[0]) % 3})
	for q: Array in [[24.6, 28.8], [40.6, 29.4], [51.0, 21.0], [2.2, 13.0], [16.0, 17.8], [59.4, 17.0]]:
		p.put("bush", q[0], q[1], q[0] * 40.0)
	p.spots = {"bus": Vector3(29.6, 0, 32.0), "door": Vector3(31.8, 0, 22.4), "look": Vector3(11.6, 0, 3.6), "tower": Vector3(52.4, 0, 13.2), "booth": Vector3(39.6, 0, 11.4)}


static func _station(p: Place) -> void:
	p.house("wpud", 24, 5, 21, 16, {"c": "b89a7a", "p": 6, "roof": "flat", "rc": "5a4a42"})
	p.room("wpud", "Reception", 24, 13, 12, 8, Color("a87a4a"), 3, Color("c8a878"), 8)
	p.room("wpud", "Record library", 24, 5, 10, 8, Color("7a5a3a"), 3, Color("8a6a4a"), 17)
	p.room("wpud", "Studio A", 34, 5, 11, 8, Color("5a2a34"), 4, Color("6a4a3a"), 16)
	p.room("wpud", "Transmitter room", 36, 13, 9, 8, Color("7a7a7e"), 13, Color("6a7a7a"), 0)
	p.door(31, 21, 0, {"id": "wpuddoor", "name": "WPUD", "c": "5a3a8a"})
	p.window(26, 21, 0, 3)
	p.window(38, 21, 0, 2)
	p.door(28, 13, 0, {"id": "librarydoor", "name": "Record library", "c": "6a4a2a"})
	p.door(34, 9, 1, {"id": "studiodoor", "name": "Studio A", "c": "8a2a2a"})
	p.door(36, 16, 1, {"id": "transdoor", "name": "Transmitter room", "c": "5a6a6a"})
	p.put("board", 31.5, 21.1, 0, {"t": "W P U D", "w": 4.4, "c": "3a2a6a", "tc": "ffe08a", "glow": "c8a0ff"}, {"free": true})
	# reception, which has received nobody
	p.put("counter", 33.6, 14.2, 0, {"w": 2.4})
	p.put("armchair", 25.2, 18.4, 90, {"c": "a86a3a"})
	p.put("couch", 25.3, 15.8, 90, {"c": "a86a3a"}, u("wpudcouch", "Waiting area", "A magazine from 1983. \"IS RADIO DEAD?\" Somebody's written \"no\", in pencil."))
	p.put("plant", 24.8, 20.2, 0)
	p.put("rug", 29.0, 17.4, 0, {"w": 3.0, "d": 2.0, "c": "7a3a5a"}, {"free": true})
	p.put("trophies", 26.2, 13.5, 0, {}, u("wpudawards", "Awards", "\"BEST ACCORDION, 1983.\" \"BEST ACCORDION, 1984.\" It goes on. There's one for \"MOST IMPROVED SILENCE\"."))
	p.put("poster", 31.0, 13.08, 0, {"c": "3a2a6a", "t": "SHH.\nHE'S\nON.", "px": 0.24, "tc": "ffe08a"}, u("shhposter", "Poster", "\"SHH. HE'S ON.\" He's always on. He's been on since 1983.", {"reach": 1.8}))
	p.put("bulb", 29.0, 17.0, 0, {"lc": "ffd8a0", "e": 1.4, "r": 7.0}, {"free": true})
	# the record library
	p.put("recordshelf", 26.0, 5.6, 0, {}, u("records", "Accordion, A to M", "\"Accordion Moods.\" \"Accordion After Dark.\" \"Now That's What I Call An Accordion.\"", {"reach": 1.8}))
	p.put("recordshelf", 29.2, 5.6, 0, {"n": 5}, u("records2", "Accordion, N to Z", "\"Polka For Lovers.\" \"Polka For Enemies.\" \"Polka For Tax Purposes.\"", {"reach": 1.8}))
	p.put("recordshelf", 32.2, 5.6, 0, {"n": 9}, u("records3", "Not accordion", "One sleeve. \"WHALES.\" It's been opened once."))
	p.put("recordshelf", 24.5, 9.6, 90, {"n": 3})
	p.put("bin", 32.8, 11.8, 0, {}, u("recordbin", "Trash can", "Packing peanuts, a broken needle, and half of something round."))
	p.put("table", 28.4, 9.8, 0, {"w": 1.6, "d": 0.9})
	p.put("bulb", 28.6, 9.4, 0, {"lc": "ffc888", "e": 1.3, "r": 6.0}, {"free": true})
	# studio A
	p.put("mixdesk", 39.6, 7.2, 0, {}, u("mixdesk", "Mixing desk", "Sixteen faders. Fifteen are labeled \"ACCORDION\". One says \"MOUTH\".", {"reach": 1.9}))
	p.put("chair", 38.2, 8.8, 180)
	p.put("studiomic", 41.6, 8.8, 0, {}, u("wpudmic", "The microphone", "The WPUD microphone. A thousand watts. My whole life, I've been shouting. I just needed a better stick.", {"reach": 1.7}))
	p.put("accordion", 36.0, 6.4, 20, {}, u("accordion", "Accordion", "It's still warm."))
	p.put("onairlight", 39.6, 5.06, 0, {}, {"free": true})
	p.put("poster", 43.2, 5.08, 0, {"c": "e8d8b0", "t": "HANG IN\nTHERE,\nLISTENER", "px": 0.18}, u("hangposter", "Poster", "\"HANG IN THERE, LISTENER.\" There's a picture of a cat. The cat's got headphones on.", {"reach": 1.8}))
	p.put("bed", 43.6, 10.4, 0, {"c": "7a6a9a"}, u("loubed", "Cot", "He SLEEPS here. The pillow's got a groove in it. Like a record."))
	p.put("wxset", 34.5, 11.3, 90, {}, u("wxset", "The weather", "A little TV that says \"WEATHER\". It's raining on it.", {"reach": 1.6}))
	p.put("bulb", 39.6, 9.0, 0, {"lc": "ffb080", "e": 1.3, "r": 7.0}, {"free": true})
	# the transmitter room
	p.put("transmitter", 38.2, 13.6, 0, {}, u("transmitter", "Transmitter", "A thousand watts. On a clear night, you can hear WPUD in PARTS OF INDIANA. They've asked us to stop."))
	p.put("transmitter", 40.6, 13.6, 0, {"c": "7a5a5a"})
	p.put("workbench", 43.6, 14.0, 0, {}, u("wpudbench", "Workbench", "Fuses, tape, and a box of spare bulbs. \"FOR THE TOP. NOT ME. MY KNEES.\""))
	p.put("tube", 40.4, 17.0, 0, {"lc": "d8fff0", "e": 1.2}, {"free": true})

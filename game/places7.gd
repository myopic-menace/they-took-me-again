class_name Places7
## Underneath: what's below the basement. A flat, a very tidy street, a railway, and everything anybody ever lost. Laid out like places.gd.


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func under(p: Place) -> void:
	p.size_up("under", 66, 40, Color("0a0908"), 0)
	p.sky = false
	p.tint = Color("66708a")
	p.glow = 0.4
	p.tune = "under"
	var brick := Color("7a4f42")
	p.house("under", 2, 2, 62, 36, {"roof": "none", "c": "14100f", "p": 0})
	p.room("under", "Apartment 0B", 3, 3, 11, 9, Color("8a7a62"), 4, Color("7a8a80"), 8)
	p.room("under", "Homeowners Association", 16, 3, 11, 9, Color("8a8a78"), 3, Color("a89c7a"), 8)
	p.room("under", "Main Drain", 29, 3, 17, 9, Color("6a6a66"), 13, brick, 2)
	p.room("under", "Lost Property", 48, 3, 14, 9, Color("7a6a54"), 4, Color("8a7a9a"), 8)
	p.room("under", "Lower Maple Street", 3, 12, 59, 7, Color("6f6b64"), 13, brick, 2)
	p.room("under", "Pudding Falls Metro", 3, 22, 54, 14, Color("9a948a"), 3, Color("d8d0b8"), 2)
	p.room("under", "Passage", 57, 19, 5, 17, Color("6a665e"), 13, brick, 2)
	p.gap(57, 19, 0, 5)
	p.gap(57, 28, 1, 5)
	p.door(9, 12, 0, {"id": "flatdoor", "name": "Apartment 0B", "c": "3a5a4a"})
	p.door(21, 12, 0, {"id": "hoadoor", "name": "Homeowners Association", "c": "6a4a6a"})
	p.gap(36, 12, 0, 3)
	p.door(54, 12, 0, {"id": "lostdoor", "name": "Lost Property", "c": "4a5a7a"})
	_flat(p)
	_street(p)
	_hoa(p)
	_drain(p)
	_lost(p)
	_metro(p)
	p.spots = {"ladder": Vector3(5.0, 0, 9.6), "street": Vector3(9.6, 0, 14.0), "platform": Vector3(40.0, 0, 30.0), "drain": Vector3(37.4, 0, 10.6), "sneak": Vector3(8.6, 0, 8.4)}


static func _flat(p: Place) -> void: # exactly under the Command Center, and much tidier
	p.put("ladder", 4.0, 8.6, 90, {}, u("underup", "Ladder up to the basement", "", {"reach": 1.7}))
	p.put("bed", 4.4, 5.0, 0, {"c": "5a6a8a"}, u("underbed", "Mr. Underhill's bed", "It's MADE. It's got a MINT on the pillow. He's put a mint on his OWN pillow."))
	p.put("earmuffs", 6.0, 3.5, 0, {}, u("earmuffs", "Earmuffs", "Six pairs. They're stacked. He wears them in LAYERS."))
	p.put("armchair", 8.4, 5.0, 0, {"c": "7a5a4a"}, u("underchair", "Armchair", "There's a dent in it, the shape of a man with his hands over his ears."))
	p.put("desk", 12.0, 3.8, 0, {}, u("knocklog", "The logbook", "A logbook. Eleven years. It's got TABS."))
	p.put("broomrack", 10.0, 3.3, 0, {}, u("brooms", "Broom handles", "Nine broom handles. They're all worn down at the end. Like PENCILS."))
	p.put("notice", 6.8, 3.1, 0, {"t": "QUIET\nPLEASE", "w": 1.2, "h": 0.8, "px": 0.24}, {"free": true})
	p.put("dent", 7.6, 6.9, 0, {}, {"free": true})
	p.put("rug", 8.4, 7.4, 0, {"w": 3.6, "d": 2.4, "c": "4a6a5a"}, {"free": true})
	p.put("table", 11.8, 8.4, 0, {"w": 1.4, "d": 0.9}, u("undertable", "Dinner for one", "One plate. One fork. One tiny bell, for shushing."))
	p.put("chair", 11.8, 9.5, 180)
	p.put("plant", 13.2, 11.0, 0, {}, u("underplant", "Plant", "It's plastic. Real ones make a noise when they GROW, he says."))
	p.put("lamp", 3.7, 3.6, 0)
	p.put("bulb", 8.6, 7.4, 0, {"lc": "ffd8a0", "e": 1.4, "r": 6.5}, {"free": true})


static func _street(p: Place) -> void:
	for q: Array in [[4, 6], [14, 6], [24, 11], [42, 11]]: # lawns. Plastic ones
		p.ground(q[0], 12, q[1] - 1, 2, Color("4f7a42"), 15)
	p.ground(3, 15, 59, 2, Color("3a3a3e"), 7)
	for x: float in [6.0, 17.0, 27.5, 43.5, 58.0]:
		p.put("lamppost", x, 14.4, 0)
	for i in 8:
		p.put("roots", 5.6 + i * 7.6, 12.5 + (i % 3) * 1.6, i * 50.0, {"n": i}, {"free": true})
	p.put("sign", 12.4, 13.4, 0, {"t": "LOWER MAPLE ST", "w": 1.9, "h": 0.45, "y": 1.1, "px": 0.24, "c": "2a6a4a"}, u("undersign", "Street sign", "\"LOWER MAPLE STREET.\" There's a LOWER one. My whole life, I've been UPPER.", {"reach": 1.7}))
	p.put("mailbox", 11.4, 13.4, 0, {}, u("undermail", "Mailbox", "\"0B. UNDERHILL. NO CIRCULARS. NO TROMBONES.\""))
	p.put("mailbox", 23.6, 13.4, 0)
	p.put("gnome", 14.6, 13.2, 200, {"c": "a63a32"}, u("undergnome", "Gnome", "He's facing UP. The ones upstairs are facing DOWN. They're in CONTACT."))
	p.put("gnome", 25.4, 13.2, 190, {"c": "3a6aa6"})
	p.put("flowerbed", 26.0, 12.8, 0, {}, u("underflowers", "Flower bed", "Plastic tulips. There's a sign. \"WATERING THESE IS A FINE. SO IS NOT.\""))
	p.put("picket", 4.6, 14.0, 0)
	p.put("picket", 5.6, 14.0, 0)
	p.put("carrot", 31.0, 12.9, 0, {}, u("carrot", "Enormous carrot", "It's come through the ceiling. It's Mrs. Hendershot's. It's got a PARKING TICKET on it.", {"reach": 1.7}))
	p.put("bench", 41.0, 13.0, 0, {}, u("underbench", "Bench", "\"ENJOY THE VIEW.\" It's a wall."))
	p.put("newsbox", 47.0, 13.0, 0, {}, u("undernews", "The Lower Post", "\"CEILING STILL UP. FULL STORY, PAGE 2.\""))
	p.put("hydrant", 50.6, 13.4, 0)
	p.put("board", 59.5, 12.1, 0, {"t": "METRO  >", "w": 2.6, "h": 0.6, "c": "2a4a8a", "tc": "ffffff", "glow": "8ab8ff", "px": 0.36}, u("metroarrow", "Metro sign", "\"METRO.\" We've got a METRO? We don't have a TRAFFIC LIGHT.", {"reach": 2.4}))
	p.put("bin", 45.0, 18.2, 0)


static func _hoa(p: Place) -> void:
	p.put("counter", 21.5, 5.8, 0, {"w": 3.6}, u("hoadesk", "The desk", "A stamp for \"DENIED\". A stamp for \"DENIED AGAIN\". A very small, dusty one for \"FINE\".", {"reach": 1.8}))
	for x: float in [20.4, 22.6]:
		p.put("counter", x, 5.8, 0)
	p.put("filing", 17.0, 3.6, 0, {}, u("hoafiles", "Filing cabinet", "\"GRUDGES, A to M.\""))
	p.put("filing", 17.9, 3.6, 0)
	p.put("filing", 26.2, 3.6, 0, {}, u("hoafiles2", "Another filing cabinet", "\"GRUDGES, N to Z.\" The P drawer's got its own LIGHT."))
	p.put("notice", 16.1, 9.6, 90, {"t": "RULE 1: SHH\nRULE 2: SEE RULE 1\nRULE 3: NO SKY", "w": 2.0, "h": 1.2, "px": 0.2}, u("hoarules", "The rules", "\"RULE 1: SHH. RULE 2: SEE RULE 1. RULE 3: NO SKY.\" There are ninety. Number forty's just my NAME.", {"reach": 1.8}))
	p.put("lawnmap", 20.0, 3.1, 0, {}, u("lawnmap", "Map of the lawns", "It's every garden on Maple Street. From BELOW. There's a red ring around ours. \"MOSS. AGAIN.\"", {"reach": 1.8}))
	p.put("trophycup", 26.2, 7.0, 0, {}, u("hoacup", "Trophy", "\"TIDIEST CEILING, 1988.\""))
	p.put("waitbench", 17.2, 9.0, 90, {}, u("hoabench", "Waiting area", "There's a skeleton in the end seat. It's got a ticket. It's number FOUR. ...It's plastic. It's plastic, right?"))
	p.put("deadplant", 26.2, 11.0, 0)
	p.put("copier", 17.2, 6.6, 90, {}, u("hoacopier", "Copier", "It's copying fines. It hasn't stopped since I came in. They've all got my FACE on them."))
	p.put("coatrack", 25.8, 9.0, 0)
	p.put("cooler", 24.8, 3.6, 0)
	p.put("rug", 21.6, 8.8, 0, {"w": 3.4, "d": 2.2, "c": "6a4a6a"}, {"free": true})
	p.put("boxes", 19.2, 10.6, 0, {"t": "MOSS\nPHOTOS"}, u("hoaboxes", "Box: moss photos", "It's my moss. From every ANGLE. ...Some of these are really good."))
	p.put("poster", 16.08, 5.3, 90, {"c": "6a8a5a", "t": "IS IT\nLEVEL?", "px": 0.2}, {"free": true})
	p.put("tube", 21.5, 7.6, 0, {"lc": "fff0c8", "e": 1.6}, {"free": true})


static func _drain(p: Place) -> void:
	for i in range(29, 46): # the water
		for j in range(4, 7):
			p.ground(i, j, 1, 1, Color("3f6a52"), 19)
			p.block(Vector3(i + 0.5, 0, j + 0.5), Vector3(1, 1, 1))
	p.put("bigpipe", 32.0, 3.3, 0, {}, {"free": true})
	p.put("bigpipe", 42.6, 3.3, 0, {}, {"free": true})
	p.put("rubberduck", 34.6, 5.4, 40, {}, {"free": true})
	p.put("rubberduck", 40.2, 4.8, 200, {"s": 1}, {"free": true})
	p.put("linda", 35.0, 8.4, 0, {}, u("linda", "Something in a deck chair", "She's an ALLIGATOR. In a deck chair. With reading glasses.", {"reach": 2.1}))
	p.put("sign", 31.0, 8.0, 0, {"t": "NO FISHING.\nSHE DOESN'T\nLIKE IT.", "w": 1.5, "h": 1.1, "y": 0.8, "px": 0.2, "c": "e8dcb8", "tc": "8a2a20"}, u("canalsign", "Sign", "\"NO FISHING. SHE DOESN'T LIKE IT.\" SHE?", {"reach": 1.7}))
	p.put("locker", 44.6, 8.0, 270, {}, u("drainlocker", "Locker", "\"DUKE.\" And under it: \"LINDA\". Hers has got a mirror in it."))
	p.put("poster", 38.2, 3.08, 0, {"c": "3a6a8a", "t": "EMPLOYEE\nOF THE\nMONTH:\nLINDA", "px": 0.17, "tc": "ffe08a"}, {"free": true})
	p.put("workbench", 43.4, 11.2, 180, {}, u("drainbench", "Workbench", "Plungers, in order of size. The big one's called \"SUNDAY\"."))
	p.put("hosereel", 30.0, 11.0, 0)
	p.put("bulb", 36.0, 7.6, 0, {"lc": "c8ffb0", "e": 1.5, "r": 8.0}, {"free": true})
	p.put("bulb", 43.0, 7.6, 0, {"lc": "ffd8a0", "e": 1.1, "r": 6.0}, {"free": true})


static func _lost(p: Place) -> void:
	p.put("counter", 54.6, 6.6, 0, {"w": 3.4}, u("lostdesk", "The desk", "A bell, and a card. \"RING ONCE. IF YOU'VE LOST THE BELL, SHOUT.\"", {"reach": 1.8}))
	for x: float in [53.5, 55.7]:
		p.put("counter", x, 6.6, 0)
	for i in 4:
		p.put("lostshelf", 49.6 + i * 3.4, 3.6, 0, {"n": i}, u("lostshelf%d" % i, ["Shelf: umbrellas", "Shelf: single gloves", "Shelf: remotes", "Shelf: miscellaneous"][i], ["Four hundred umbrellas. Nine of them are mine. I'd know those duck handles ANYWHERE.", "One of everything. There's a drawer marked \"PAIRS\". It's empty. It's got a CANDLE in it.", "Every remote that ever went down the back of a couch. One of them's still changing somebody's CHANNEL.", "A trombone, a wooden leg, a wedding cake, and a jar marked \"PATIENCE (MOM'S)\"."][i], {"reach": 1.7}))
	p.put("lostheap", 49.8, 9.6, 0, {}, u("lostheap", "A heap", "Socks. No. They're not mine to open. That's another file."))
	p.put("lostbox", 60.6, 8.4, 0, {}, u("lostbox", "A dusty box", "It's got no name on it. It's at the very back. It's been DUSTED, though. Every day.", {"reach": 1.7}))
	p.put("mannequin", 48.7, 5.6, 90, {}, u("lostman", "A lost person?", "It's a mannequin. It's got a ticket. It's number THREE. It's been waiting LONGER than me."))
	p.put("tv", 48.7, 7.4, 90)
	p.put("boxes", 58.4, 10.6, 0, {"t": "HOPES,\nMISC."}, u("losthopes", "Box: hopes, misc.", "I'm not opening that. It's RATTLING."))
	p.put("treadmill", 52.4, 10.4, 90, {}, u("losttread", "Treadmill", "Somebody lost a TREADMILL? How far did you get?"))
	p.put("plushcow", 60.8, 5.8, 300)
	p.put("rug", 54.8, 9.0, 0, {"w": 3.0, "d": 1.8, "c": "7a5a6a"}, {"free": true})
	p.put("nowserving", 48.1, 11.0, 90, {}, u("lostnumber", "Now serving", "\"NOW SERVING: 2.\" The machine's giving out 9,000s.", {"reach": 2.0}))
	p.put("tube", 55.0, 7.8, 0, {"lc": "ffe8d0", "e": 1.6}, {"free": true})


static func _metro(p: Place) -> void:
	for i in range(3, 57):
		for j in range(23, 26):
			p.ground(i, j, 1, 1, Color("2e2c2c"), 13)
			p.block(Vector3(i + 0.5, 0, j + 0.5), Vector3(1, 1, 1))
	p.ground(3, 26, 54, 1, Color("e8c83a"), 13)
	p.put("rails", 30.0, 24.6, 0, {"w": 54.0}, {"free": true})
	p.put("traincar", 36.0, 24.5, 0, {}, u("traincar", "The train", "One carriage. It's SPOTLESS. It's got little CURTAINS.", {"reach": 2.9}))
	for x: float in [10.0, 22.0, 48.5]:
		p.put("board", x, 22.1, 0, {"t": "MAPLE ST", "w": 3.4, "h": 0.8, "y": 1.7, "c": "2a4a8a", "tc": "ffffff", "px": 0.42}, {"free": true})
	p.put("metromap", 16.0, 22.1, 0, {}, {"free": true})
	p.put("sign", 48.0, 30.6, 0, {"t": "PUDDING FALLS\nMETRO\nEST. 1961", "w": 2.6, "h": 1.3, "y": 0.9, "px": 0.3, "c": "2a4a8a"}, u("metrosign", "Metro sign", "\"PUDDING FALLS METRO. EST. 1961.\" Under it: \"DAYS SINCE LAST PASSENGER\", and a number. It's a BIG number.", {"reach": 1.9}))
	p.put("metromap", 44.0, 30.2, 0, {"stand": 1}, u("metromap", "Metro map", "Six lines. Forty stations. Thirty nine of them say \"SOON\".", {"reach": 1.8}))
	p.put("turnstile", 55.4, 29.0, 90, {}, u("turnstile", "Turnstile", "It took my token. I don't HAVE a token. It took it anyway."))
	p.put("turnstile", 55.4, 31.6, 90)
	for x: float in [12.0, 20.0, 28.0]:
		p.put("bench", x, 30.0, 0)
	p.put("clock", 30.0, 22.1, 0, {}, {"free": true})
	p.put("vending", 6.0, 29.6, 90, {"t": "1961", "c": "8a4a3a"}, u("metrovend", "Vending machine", "Cigarettes for doctors. Gum for nurses. All 1961. I had the gum. It's FINE."))
	p.put("poster", 26.0, 22.08, 0, {"c": "d8a83a", "t": "THE FUTURE\nIS UNDER\nYOU", "px": 0.17, "tc": "3a2a1a"}, {"free": true})
	p.put("kiosk", 34.0, 32.6, 0, {"t": "TICKETS"}, u("metrokiosk", "Ticket booth", "\"SINGLE: 5c. RETURN: ALSO 5c. IT COMES STRAIGHT BACK.\""))
	p.put("plant", 40.6, 34.6, 0)
	for x: float in [10.0, 24.0, 38.0, 50.0]:
		p.put("tube", x, 29.0, 0, {"lc": "e8f0ff", "e": 1.5}, {"free": true})
	p.put("bulb", 59.4, 24.0, 0, {"lc": "ffc890", "e": 1.2, "r": 7.0}, {"free": true})
	p.put("bulb", 59.4, 33.0, 0, {"lc": "ffc890", "e": 1.0, "r": 7.0}, {"free": true})

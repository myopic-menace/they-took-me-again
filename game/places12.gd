class_name Places12
## Batterby's Fine Breaded Goods (plant.gd).


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func plant(p: Place) -> void:
	p.size_up("plant", 86, 48, Color("14100c"), 0)
	p.sky = false
	p.tint = Color("c8b088")
	p.glow = 0.55
	p.tune = "plant"
	p.house("plant", 3, 7, 80, 37, {"roof": "none", "c": "3a2a1a", "p": 0})
	var teal := Color("7ab0a4")
	var cream := Color("e4d8b8")
	p.room("plant", "The front desk", 4, 26, 14, 16, cream, 14, Color("d8a848"), 8)
	p.room("plant", "The Batter River", 18, 26, 30, 16, Color("c8bc98"), 14, teal, 14)
	p.room("plant", "The Crumb Room", 48, 26, 18, 16, Color("d8a458"), 12, Color("c87a3a"), 14)
	p.room("plant", "The Sauce Vault", 66, 26, 14, 16, Color("8a6a5a"), 13, Color("6a4a5e"), 2)
	p.room("plant", "The Shape Room", 54, 8, 26, 18, Color("b8b4a0"), 14, teal, 14)
	p.room("plant", "Not A Room", 30, 8, 24, 18, Color("a89a78"), 4, Color("d0c4a0"), 0)
	p.room("plant", "The Top Office", 10, 8, 20, 18, Color("6a3a2a"), 15, Color("6a4a30"), 1)
	p.door(18, 34, 1, {"id": "gt_d1", "name": "The Batter River", "lock": "There's a form. There's ALWAYS a form.", "c": "a8492e"})
	p.door(48, 34, 1, {"id": "gt_d2", "name": "The Crumb Room", "lock": "Not without the others. I'm not dying ALONE in a tender factory.", "c": "a8492e"})
	p.door(66, 34, 1, {"id": "gt_d3", "name": "The Sauce Vault", "lock": "It wants three perfect crumbs. The LOCK does.", "c": "a8492e"})
	p.door(72, 26, 0, {"id": "gt_d4", "name": "The Shape Room", "lock": "Locked. It smells like mustard.", "c": "a8492e"})
	p.door(54, 16, 1, {"id": "gt_d5", "name": "A wall, with a handle", "lock": "\"STAFF ONLY. NO, REALLY.\" It's got a HANDLE. Walls don't have HANDLES.", "c": "c8c4b4"})
	p.door(30, 16, 1, {"id": "gt_d6", "name": "The Top Office", "lock": "\"D. - EXECUTIVE.\" D? Who's D?", "c": "5a3a2a"})
	# the front desk
	p.put("plantgate", 10.6, 26.0, 0, {}, {"free": true})
	p.put("founder", 6.0, 26.0, 0, {}, u("gt_founder", "The founder", "\"C. BATTERBY, 1961.\" That's a very tall hat. What's he KEEPING in there?", {"free": true, "reach": 1.8}))
	p.put("bar", 12.4, 32.0, 0, {"w": 4.0, "c": "a8492e", "p": 14}, u("gt_form", "The form", "", {"reach": 1.7}))
	p.put("turnstile", 16.6, 34.6, 90)
	p.put("turnstile", 16.6, 33.0, 90, {}, {"free": true})
	p.put("waitbench", 6.0, 36.0, 90)
	p.put("plant", 5.0, 40.6)
	p.put("plant", 16.6, 40.6)
	p.put("rug", 10.6, 36.0, 0, {"c": "a8492e", "w": 5.0, "d": 5.0})
	p.put("clock", 14.6, 26.0, 0, {}, {"free": true})
	p.put("tendertruck", 5.6, 31.0, 0, {}, u("gt_truck", "The delivery truck", "It's a truck. Shaped like a tender. I waved at it every Tuesday, when I was six. It never waved back. It's a truck."))
	# the river
	p.ground(24, 26, 18, 16, Color("ecca72"), 19)
	for j in range(26, 42):
		for i in range(24, 42): p.block(Vector3(i + 0.5, 0, j + 0.5), Vector3(1, 1, 1))
	p.put("batterfall", 33.0, 26.0, 0, {}, {"free": true})
	p.put("batterfall", 28.0, 26.0, 0, {}, {"free": true})
	p.put("gravyboat", 25.8, 34.0, 0, {}, u("gt_boat", "The gravy boat", "It's got a handle. It's got a little spout. I'm in the biggest breakfast in the world.", {"free": true, "reach": 2.7}))
	p.put("mixer", 21.0, 29.4, 0, {"t": "MILK"}, u("gt_mix0", "A mixer", "It goes around. It's been going around since 1961. It's never once got dizzy."))
	p.put("mixer", 20.8, 39.4, 0, {"t": "FLOUR", "c": "f0e8d8"})
	p.put("mixer", 45.6, 39.2, 0, {"t": "SECRETS", "c": "d8a030"}, u("gt_mix1", "A mixer", "\"SECRETS.\" It's paprika. I can smell it. ...I WON'T tell."))
	p.put("fryer", 45.4, 28.4, 0, {}, u("gt_fryer", "The fryer", "It's lukewarm. It's a Monday."))
	p.put("crumbfan", 57.0, 26.0, 0, {}, {"free": true})
	# crumbs
	for i in Plant.DRIFTS.size():
		var q: Array = [[53.0, 30.0], [60.0, 29.4], [56.0, 35.0], [59.6, 37.6], [52.4, 39.0]][i]
		p.put("crumbpile", q[0], q[1], i * 40.0 if i != 3 else 0.0, {"man": 1} if i == 3 else {}, u("gt_drift%d" % i, "A breadman" if i == 3 else "A drift of crumbs", "", {"reach": 1.7}))
	for q: Array in [[63.8, 28.0], [49.8, 27.6], [64.4, 40.4], [56.6, 40.6], [50.2, 40.6]]: p.put("crumbpile", q[0], q[1], q[0] * 31.0, {}, {"free": true})
	# sauce
	p.put("saucewall", 71.0, 26.3, 0, {"w": 1.6})
	p.put("saucewall", 76.8, 26.3, 0, {"w": 5.8}, u("gt_wall", "Four hundred and twelve sauces", "\"212. KETCHUP, BUT SAD.\" \"213. KETCHUP, BUT BETTER NOW.\" It's a STORY."))
	p.put("saucewall", 66.3, 30.2, 90, {"w": 6.0})
	p.put("pumps", 73.0, 33.4, 0, {}, u("gt_pumps", "The pumps", "", {"reach": 1.8}))
	p.put("nineteen", 77.6, 31.6, 0, {}, u("gt_nineteen", "Number Nineteen", "\"19. HONEST MUSTARD.\" I'm keeping my mouth SHUT."))
	for q: Array in [[78.4, 36.0, "c8382a", "RED"], [78.4, 39.8, "e8b830", "YELLOW"], [74.6, 40.2, "7a4a2a", "BROWN"], [70.4, 40.2, "e88aa0", "FANCY"]]: p.put("saucevat", q[0], q[1], 0, {"c": q[2], "t": q[3]})
	# shapes
	p.put("tenderbelt", 65.0, 11.4, 0, {"w": 17.0})
	p.put("stamper", 65.0, 11.4, 0, {}, u("gt_stamper", "The shape machine", "", {"free": true, "reach": 2.3}))
	p.put("tenderbelt", 60.6, 18.4, 0, {"w": 9.0})
	p.put("fryer", 67.4, 18.4, 0, {}, u("gt_fryer2", "The big fryer", "It goes in white, and it comes out gold. That's alchemy. That's the only kind that ever worked."))
	p.put("filing", 55.0, 12.4, 90)
	p.put("goldmould", 76.4, 20.0, 0, {}, u("gt_mould", "The first mold", "1961. It's gold. It's two thumbs long. It's ALWAYS been two thumbs long. I don't want to talk about it."))
	p.put("pipes", 60.0, 8.0, 0, {"w": 8.0}, {"free": true})
	p.put("pipes", 72.0, 8.0, 0, {"w": 9.0}, {"free": true})
	p.put("mixer", 77.6, 11.2, 0, {"t": "DOUGH", "c": "f0dca0"})
	p.put("boxes", 57.0, 23.2, 0, {"t": "TAMMY"})
	p.put("boxes", 59.4, 23.6, 0, {"t": "HANK"}, u("gt_boxes", "Boxes", "One for Tammy. One for Hank. Same box. I KNEW it."))
	p.put("notice", 55.1, 8.0, 0, {"t": "THIS IS A WALL", "w": 1.4, "h": 0.6, "px": 0.18}, u("gt_notice", "A notice", "\"THIS IS A WALL. PLEASE TREAT IT AS A WALL.\" There's an arrow.", {"free": true, "reach": 1.8}))
	# accounts
	for q: Array in [[36.0, 13.0, "type", "gt_hen", {"glasses": 1, "knit": "7a9ab8"}], [41.6, 13.0, "phone", "gt_hen2", {"phone": 1, "c": "e8dcc8"}], [47.2, 13.0, "sum", "", {"c": "8a4a2a", "tie": 1}], [36.0, 18.6, "sum", "", {"c": "e8dcc8", "hat": 1}], [41.6, 18.6, "type", "", {"knit": "c87a9a"}]]:
		var o: Dictionary = {"job": q[2]}
		o.merge(q[4])
		p.put("hendesk", q[0], q[1], 0, o, u(q[3], {"gt_hen": "Somebody at a desk", "gt_hen2": "Somebody on the phone"}[q[3]], "", {"reach": 1.7}) if q[3] != "" else {})
	p.put("hen", 44.4, 21.4, 60, {"c": "8a4a2a", "hat": 1})
	p.put("hen", 50.6, 17.2, 270, {"c": "e8dcc8"})
	p.put("turnipvat", 48.6, 21.8, 0, {}, u("gt_vat", "A vat", "", {"reach": 2.0}))
	p.put("turnips", 51.6, 23.4, 20)
	p.put("turnips", 45.8, 24.0, 340)
	for x: float in [51.0, 52.0, 53.0]: p.put("filing", x, 8.6, 0)
	p.put("copier", 32.0, 13.2, 90)
	p.put("plant", 31.0, 24.8)
	p.put("table", 36.4, 23.0, 0, {}, u("gt_lunch", "The lunch table", "Corn. Corn. And one salad. There's always one."))
	p.put("orderboard", 41.6, 8.0, 0, {}, u("gt_orders", "The order board", "", {"free": true, "reach": 2.2}))
	p.put("payroll", 36.0, 8.0, 0, {}, u("gt_chart", "A chart", "\"SEED.\" It's going UP. Good for THEM.", {"free": true, "reach": 1.8}))
	p.put("cooler", 32.2, 8.9, 0, {}, u("gt_cooler", "Water cooler", "There's a tiny ramp up to it. That's thoughtful. That's accessible."))
	p.put("clothbanner", 48.4, 8.0, 0, {"t": "100 DAYS WITHOUT A FOX", "w": 4.6, "c": "2a5a4a"}, {"free": true})
	# the top
	p.put("mayordesk", 20.0, 13.0, 0, {}, u("gt_desk", "The desk", "It's mahogany. There's a small nest in the out tray."))
	p.put("egghair", 20.0, 10.4, 0, {}, {"free": true})
	p.put("rug", 20.0, 17.0, 0, {"c": "d8a030"})
	p.put("founder", 14.6, 8.0, 0, {}, {"free": true})
	p.put("orderboard", 25.4, 8.0, 0, {}, {"free": true})
	p.put("saucewall", 10.3, 15.0, 90, {"w": 5.0})
	p.put("goldmould", 26.4, 21.6, 0)
	p.put("couch", 14.0, 21.6, 90)
	p.put("globe", 24.6, 10.6)
	p.put("trophycase", 17.0, 8.6, 0)
	p.put("townflag", 27.6, 12.4)
	p.put("plant", 11.4, 24.2)
	p.put("plant", 28.4, 9.2)
	p.put("lamp", 11.6, 9.4)
	for q: Array in [[8, 30, "ffe0a0"], [13, 38, "ffe0a0"], [21, 33, "ffe8c0"], [29, 38, "ffe8c0"], [37, 32, "ffe8c0"], [45, 35, "ffe8c0"], [54, 32, "ffc878"], [60, 38, "ffc878"], [70, 34, "ffb8a0"], [76, 34, "ffc890"], [60, 15, "e8fff0"], [70, 17, "e8fff0"], [36, 16, "fff0d0"], [46, 17, "fff0d0"], [16, 17, "ffc890"], [24, 14, "ffc890"]]:
		p.put("bulb", q[0], q[1], 0, {"lc": q[2], "e": 1.7, "r": 9.5}, {"free": true})
	p.spots = {"door": Vector3(10.6, 0, 40.0), "river": Vector3(19.8, 0, 34.5), "bank": Vector3(44.4, 0, 34.0), "crumbs": Vector3(50.0, 0, 34.5), "sauce": Vector3(68.6, 0, 34.5), "shapes": Vector3(71.4, 0, 23.6), "staff": Vector3(56.0, 0, 16.6), "office": Vector3(20.0, 0, 19.0)}
	var fall := Places11.Flakes.new() # it falls day and night
	fall.set_meta("crumbs", true)
	p.add_child(fall)

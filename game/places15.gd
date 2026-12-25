class_name Places15
## Pudding Falls, unfinished. The street, what's behind it, and the room it's all run from (sim.gd).


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func sim(p: Place) -> void:
	p.size_up("sim", 86, 44, Color("0a1018"), 0)
	p.sky = false
	p.tint = Color("c4d0dc")
	p.glow = 0.75
	p.tune = "sim"
	# a street. Fronts only
	p.ground(3, 13, 42, 21, Color("5ab83a"), 0)
	p.ground(3, 17, 42, 3, Color("c8c4b8"), 13)
	p.ground(3, 24, 42, 6, Color("5a5a64"), 0)
	for i in 14: p.put("sm_dash", 4.6 + i * 3.0, 27.0, 0, {}, {"free": true})
	for q: Array in [[7.4, 6.0, 4.4, "6a8a9a", "PLUNKETT", 1], [14.6, 6.6, 4.8, "c8605a", "GREASY COMET", 0], [21.6, 5.8, 4.2, "d8c890", "LIBRARY", 1], [28.4, 6.0, 4.8, "b0503a", "CIRCUIT BARN", 0], [36.2, 7.4, 4.0, "a8a4b4", "SHOP??", 0]]:
		p.put("sm_front", q[0], 15.6, 0, {"w": q[1], "h": q[2], "c": q[3], "t": q[4], "gable": q[5]})
	p.put("cow", 36.6, 15.5, 90, {}, {"free": true, "y": 5.05}).rotation.z = PI / 2
	p.put("sm_sign", 37.2, 17.0, 0, {"t": "SHOP??", "u": "WHAT DO THEY SELL?"}, u("sm_cow", "The shop roof", "", {"reach": 2.0}))
	for q: Array in [[4.6, 21.8], [22.4, 21.8], [40.0, 32.2], [14.0, 32.0]]: p.put("sm_tree", q[0], q[1], q[0] * 40.0, {"ok": 1})
	p.put("sm_tree", 12.6, 22.0, 0, {}, u("sm_tree", "A tree", "", {"reach": 1.8}))
	p.put("sm_car", 22.0, 16.9, 0, {}, u("sm_car", "A car", "", {"reach": 2.6}))
	p.put("lamppost", 33.0, 26.2, 0)
	p.put("lamppost", 10.4, 20.8, 0)
	p.put("sm_lamp", 25.6, 21.0, 0, {}, u("sm_lamp", "A lamppost", "It doesn't touch the ground. It's four inches up. I've passed my hand under it. TWICE."))
	p.put("mailbox", 40.2, 18.6, 0, {}, u("sm_mail", "The mailbox", "It's not got a slot. It's got a DRAWING of a slot. That explains my letters."))
	p.put("sm_bench", 18.4, 21.4, 180, {}, u("sm_bench", "A bench", "\"PRESS TO SIT.\" Press WHAT?"))
	p.put("sm_fence", 23.5, 33.4, 0, {"w": 40.0})
	p.put("sm_fence", 44.2, 25.6, 90, {"w": 16.0})
	p.put("sm_gap", 43.2, 16.6, 0, {}, u("sm_gap", "The corner", "The fence and the wall don't MEET. There's a little gap. It's humming.", {"reach": 1.9}))
	p.put("sm_sun", 30.0, 12.0, 0, {}, {"free": true, "y": 6.6})
	for q: Array in [[4.0, 12.0, 6.2], [18.6, 11.6, 7.4], [42.0, 12.0, 6.4]]: p.put("sm_cloud", q[0], q[1], 0, {}, {"free": true, "y": q[2]})
	p.block(Vector3(2.4, 0, 23.0), Vector3(1.0, 1, 24.0))
	p.block(Vector3(23.0, 0, 15.6), Vector3(42.0, 1, 0.8))
	p.block(Vector3(44.6, 0, 23.0), Vector3(0.6, 1, 22.0))
	p.block(Vector3(23.4, 0, 33.6), Vector3(43.4, 1, 0.8))
	# behind it
	p.ground(51, 3, 29, 21, Color("0e1820"), 0)
	p.put("sm_grid", 65.5, 13.5, 0, {"w": 29.0, "d": 21.0}, {"free": true})
	for q: Array in [[55.0, 6.0, 4.4, "DINER", "FRONT ONLY"], [62.0, 5.8, 4.8, "LIBRARY", "DRAW BOOKS LATER"], [69.0, 6.0, 4.2, "NORB'S HOUSE", "BASEMENT GOES UNDER"], [76.0, 5.6, 4.6, "NICE HOUSE", "TOO NICE. CUT"]]:
		p.put("sm_backs", q[0], 4.2, 0, {"w": q[1], "h": q[2], "t": q[3], "u": q[4]})
	p.put("sm_moon", 73.4, 7.0, 0, {}, u("sm_moon", "The moon", "It's on a STICK. I've been saying that since I was nine. My teacher called my MOTHER."))
	p.put("sm_clouds", 53.2, 9.2, 90, {}, u("sm_clouds", "Spare clouds", "\"CLOUDS. ASSORTED.\" There's one shaped like a rabbit. I KNEW they did that on purpose."))
	p.put("sm_box", 56.0, 20.6, 10, {"t": "JOKES", "u": "NOT USED"}, u("sm_jokes", "A box of jokes", "\"JOKES. NOT USED.\" I've read some. ...No. No, that was RIGHT."))
	p.put("sm_box", 58.0, 21.4, 340, {"t": "GNOMES", "u": "x 400", "c": "c8605a"})
	p.put("sm_box", 53.4, 17.4, 80, {"t": "PLOT", "u": "FRAGILE", "c": "8a7ac8"}, u("sm_plot", "A box", "\"PLOT. FRAGILE.\" It's mostly packing paper."))
	p.put("sm_hats", 62.6, 9.4, 0, {}, u("sm_hats", "A rail of hats", "\"HATS. REJECTED.\" There's a bucket hat. There's a BERET. I could've been a man in a beret. I'd have been unBEARABLE."))
	p.put("sm_letters", 71.6, 19.4, 0, {}, u("sm_title", "Big letters", "\"NORB'S BIG ADV\". They ran out. They've saved the \"ENTURE\" for something else."))
	for q: Array in [[77.0, 10.0], [78.2, 11.6], [76.4, 12.2]]: p.put("sm_tree", q[0], q[1], 0, {"ok": 1, "bare": 1})
	p.put("cow", 66.8, 15.8, 30, {}, u("sm_cow2", "A cow", "\"COW (MASTER COPY).\" They're all HER. Every cow I've ever met."))
	p.put("sm_tutor", 62.5, 21.4, 0, {}, u("sm_tutor", "The Tutorial", "", {"reach": 2.3}))
	p.block(Vector3(65.5, 0, 3.6), Vector3(31.0, 1, 1.0))
	p.block(Vector3(50.4, 0, 13.5), Vector3(1.0, 1, 21.0))
	p.block(Vector3(80.6, 0, 13.5), Vector3(1.0, 1, 21.0))
	# where it's run from
	p.house("sim", 51, 24, 29, 14, {"roof": "none", "c": "20303a", "p": 14})
	p.room("sim", "Options", 51, 24, 29, 14, Color("1c2a34"), 14, Color("28404c"), 14)
	p.door(62, 24, 0, {"id": "sm_gate", "name": "Options", "lock": "There's a yellow box in front of it. With EYES.", "c": "2a6a5a", "style": "ship"})
	var names := [["MOM VOLUME", "3", 56.4], ["BEING RIGHT", "2%", 72.0], ["NORBS", "1", 76.6], ["DIFFICULTY", "HARDEST", 67.4]]
	for i in 4:
		var x: float = names[i][2]
		p.put("sm_slider", x, 25.4, 0, {"t": names[i][0], "u": names[i][1]}, u("sm_s%d" % i, ["Mom volume", "Being right", "Number of Norbs", "Difficulty"][i], "", {"reach": 1.9}))
		var hold := Node3D.new()
		hold.position = Vector3(x, 0, 25.4)
		p.add_child(hold)
		var knob := Kit.prop("sm_knob", {})
		knob.position.x = -1.0
		hold.add_child(knob)
		p.set_meta("knob%d" % i, knob)
	p.put("sm_bingo", 51.5, 31.0, 90, {}, u("sm_norender", "A door", "", {"reach": 1.9}))
	p.put("sm_quit", 65.5, 32.4, 0, {}, u("sm_quit", "QUIT", "", {"reach": 1.9}))
	p.put("sm_box", 77.6, 35.4, 20, {"t": "FOG", "u": "DO NOT TOUCH", "c": "9aa8b4"}, u("sm_fog", "A box of fog", "\"FOG. DO NOT TOUCH.\" It's leaking a bit."))
	p.put("sm_box", 53.6, 35.6, 80, {"t": "TUESDAYS", "u": "ONE LEFT", "c": "c8a040"}, u("sm_tues", "A box", "\"TUESDAYS. ONE LEFT.\" Somebody's SAVING it."))
	p.put("sm_racks", 51.6, 27.6, 90)
	p.put("sm_racks", 51.6, 34.0, 90, {"n": 3})
	for q: Array in [[10, 20, "fff8e8", 1.3], [22, 20, "fff8e8", 1.3], [34, 20, "fff8e8", 1.3], [42, 21, "fff8e8", 0.9], [10, 29, "fff8e8", 0.9], [24, 29, "fff8e8", 0.9], [38, 29, "fff8e8", 0.9], [56, 11, "6affc8", 1.0], [66, 12, "8ac8ff", 1.1], [75, 12, "6affc8", 1.0], [62, 19, "ffd86a", 1.4], [56, 30, "8ac8ff", 1.1], [66, 29, "c8ffe8", 1.4], [75, 30, "8ac8ff", 1.1]]:
		p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 11.0}, {"free": true})
	p.spots = {"street": Vector3(28.4, 0, 18.6), "back": Vector3(60.0, 0, 11.6), "options": Vector3(62.5, 0, 26.6)}

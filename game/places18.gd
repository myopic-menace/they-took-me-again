class_name Places18
## Pudding County Museum. Late night Thursdays. (heist.gd)


static func u(id: String, name_: String, look := "", more := {}) -> Dictionary:
	return Places.u(id, name_, look, more)


static func museum(p: Place) -> void:
	p.size_up("museum", 70, 44, Color("4e7038"), 6)
	p.tune = "heist"
	p.ground(8, 30, 56, 2, Color("b8b0a0"), 13)
	p.ground(14, 30, 6, 14, Color("b8b0a0"), 13)
	p.ground(20, 35, 40, 9, Color("4a4a52"), 7)
	p.house("museum", 10, 6, 50, 24, {"c": "d8cfb8", "p": 13, "rc": "6a6a70", "roof": "flat"})
	p.room("museum", "Welcome Desk", 10, 18, 14, 12, Color("c8b898"), 5, Color("7a3a3a"), 8)
	p.room("museum", "Hall Of County History", 24, 18, 18, 12, Color("8a6440"), 1, Color("5a6a4a"), 0)
	p.room("museum", "Hall Of Hats", 10, 6, 20, 12, Color("6a3038"), 4, Color("3a3a5a"), 8)
	p.room("museum", "Guards' Office", 30, 6, 12, 12, Color("8a8a84"), 14, Color("a8a898"), 0)
	p.room("museum", "East Corridor", 42, 14, 6, 16, Color("4a4a58"), 5, Color("6a6a7a"), 0)
	p.room("museum", "The Vault", 42, 6, 18, 8, Color("5a5a68"), 14, Color("7a7a8a"), 14)
	p.room("museum", "Tea Room", 48, 14, 12, 16, Color("a88a6a"), 1, Color("e0c8b8"), 8)
	p.door(17, 30, 0, {"id": "fj_d1", "name": "The front door", "lock": "Not the FRONT door. That's what they want.", "c": "5a3a24"})
	p.door(24, 26, 1, {"id": "fj_d2", "name": "County History", "c": "5a3a24"})
	p.door(27, 18, 0, {"id": "fj_d3", "name": "Hall Of Hats", "c": "5a3a24"})
	p.door(30, 9, 1, {"id": "fj_d4", "name": "Staff", "c": "5a5a5a"})
	p.door(42, 28, 1, {"id": "fj_d5", "name": "East Corridor", "lock": "Locked. There's a key in the guards' office. There's a SIGN saying there's a key in the guards' office.", "c": "3a3a4a"})
	p.door(48, 27.6, 1, {"id": "fj_d7", "name": "Tea Room", "c": "8a5a4a"})
	p.door(45, 14, 0, {"id": "fj_d6", "name": "The Vault", "lock": "It's a vault. It's shut. That's the whole idea of it.", "c": "5a5a68"})
	for x: float in [12.4, 21.6, 28.0, 34.0, 39.0, 52.0, 57.0]: p.window(x, 30, 0)
	# ---- outside
	p.put("fj_sign", 25.4, 32.6, 0, {}, u("fj_sign", "A sign", "\"PUDDING COUNTY MUSEUM. FREE.\" Free from WHAT?"))
	p.put("rs_none", 17.0, 31.0, 0, {}, u("fj_front", "The front door", "", {"free": true, "reach": 1.8}))
	p.put("fj_ladder", 40.6, 30.35, 0, {}, u("fj_ladder", "A ladder", "", {"reach": 2.0}))
	p.put("fj_tow", 23.4, 38.8, 90, {}, u("fj_tow", "The getaway truck", "It's got an orange light on it. And a hook. It couldn't be more subtle."))
	p.put("cow", 36.0, 34.0, 250, {}, u("fj_cow", "The distraction", "", {"reach": 1.9}))
	p.put("fj_cannon", 12.0, 33.6, 30, {}, u("fj_cannon", "A cannon", "\"FIRED ONCE, IN 1863, AT A GOOSE. MISSED.\""))
	for q: Array in [[31.0, 38.6, "6a8a5a"], [44.0, 39.0, "a8b0b8"], [50.0, 38.8, "8a3a3a"]]: p.put("car", q[0], q[1], 0, {"c": q[2]}, u("fj_car%d" % int(q[0]), "A parked car", "There's a lot of cars here, for an EMPTY museum. They're probably part of the exhibit.") if q[0] == 44.0 else {})
	for q: Array in [[14.0, 34.6], [30.0, 34.6], [54.0, 34.0]]: p.put("lamppost", q[0], q[1], 0)
	for q: Array in [[4.0, 10.0], [5.0, 24.0], [6.0, 40.0], [65.0, 9.0], [66.0, 24.0], [64.0, 40.0]]: p.put("tree", q[0], q[1], q[0] * 31.0)
	for i in 7: p.put("bush", 28.6 + i * 1.6, 31.2, i * 50.0)
	# ---- the welcome desk
	p.put("fj_desk", 15.0, 21.0, 0, {}, u("fj_desk", "The welcome desk", "Leaflets. A bell. A bowl for donations. It's got nine dollars and a button in it. They're funded."))
	p.put("fj_rack", 22.0, 19.0, 0, {}, u("fj_gifts", "Gift shop", "Pencils. Erasers. A very small tractor. \"MY MOM BROKE INTO THE MUSEUM AND ALL I GOT WAS THIS\"... no. It says \"WENT TO\"."))
	p.put("plant", 11.0, 19.0)
	p.put("ropeline", 17.0, 25.0, 0)
	p.put("waitbench", 11.2, 25.6, 90)
	# ---- county history
	p.put("fj_twine", 33.0, 23.4, 0, {}, u("fj_twine", "A ball of string", "\"THE WORLD'S NINTH LARGEST BALL OF STRING.\" There's a note. \"It was fourth. Then we needed some string.\""))
	p.put("fj_case", 30.0, 19.0, 0, {"k": "spoon"}, u("fj_c1", "An exhibit", "\"THE FOUNDER'S SPOON. HE FELL IN THE FALLS WITH IT.\" They're four feet tall. The falls."))
	p.put("fj_case", 34.0, 19.0, 0, {"k": "bone"}, u("fj_c2", "An exhibit", "\"A DINOSAUR BONE. (IT IS A DRUMSTICK. WE FOUND OUT LATER.)\" They kept it anyway. I'd have kept it too."))
	p.put("fj_case", 38.0, 19.0, 0, {"k": "none"}, u("hide_case1", "An empty case", "\"LOCAL MAN. CIRCA NOW.\" I could get IN that.", {"reach": 1.6}))
	p.put("fj_churn", 40.8, 24.0, 270, {}, u("fj_churn", "A butter churn", "\"PLEASE DO NOT CHURN.\" Now I WANT to."))
	p.put("waitbench", 33.0, 29.2, 180)
	p.put("fj_case", 25.2, 21.6, 90, {"k": "none"}, u("hide_case2", "An empty case", "\"ON LOAN.\" Nobody'd look twice.", {"reach": 1.6}))
	for q: Array in [[29.4, 23.4, 90], [30.6, 26.4, 0], [36.8, 21.4, 0], [39.0, 25.6, 90]]: Racket.board(p, q[0], q[1], q[2]) # "1911. IT CREAKS."
	# ---- hats
	var hats := [["bowler", "The First Bowler. It was made for a man who kept hitting his head on branches."], ["tophat", "\"THE FIRST TOP HAT. PEOPLE SCREAMED.\" I know the feeling."], ["deerstalker", "\"A DETECTIVE'S HAT.\" The detective wasn't even real. I'm real. Where's MY case?"], ["crown", "\"KING OF THE 1974 CORN FESTIVAL.\" That's a real king. I looked for his grave. It's all corn."], ["viking", "\"VIKINGS DID NOT WEAR THESE.\" Then why's there a CASE for it?"]]
	for i in hats.size(): p.put("fj_case", 12.4 + i * 3.6, 7.2, 0, {"k": hats[i][0]}, u("fj_hat%d" % i, "A hat", hats[i][1]))
	p.put("fj_case", 16.0, 13.0, 0, {"k": "cow"}, u("fj_hat8", "A hat", "\"A COW'S HAT. WORN BY A COW.\" That's the best one in here."))
	p.put("fj_case", 23.4, 12.6, 0, {"k": "none"}, u("hide_case3", "An empty case", "\"RESERVED. ONE HAT, EXTRA LARGE. N.P. TUES.\" Somebody's got a hat coming.", {"reach": 1.6}))
	p.put("fj_mannequin", 11.2, 16.2, 90, {}, u("fj_man1", "A mannequin", "\"A GENTLEMAN, 1890.\" He's got no face. He's got a lovely vest."))
	p.put("fj_mannequin", 19.6, 16.6, 0, {"c": "7a4a5a"}, {})
	# ---- the office
	p.put("fj_key", 36.0, 6.2, 0, {}, u("fj_key", "A key on a hook", "", {"free": true, "reach": 1.7}))
	p.put("workbench", 33.4, 6.8, 0, {}, u("fj_kettle", "The kettle", "It's still hot. There's three mugs out. \"PHIL\". \"BILL\". \"MAN ON ROOF\"."))
	p.put("fj_screens", 39.4, 7.0, 0, {}, u("fj_screens", "Security screens", "Six screens. Five of them are the parking lot. One's a soap opera."))
	p.put("waitbench", 41.2, 12.6, 270)
	p.put("filing", 31.0, 16.8, 180)
	# ---- the corridor
	for i in 5:
		p.put("fj_beam", 45.1, 26.1 - i * 2.2, 0, {}, u("fj_beam%d" % i, "A beam", "", {"free": true, "reach": 0.0}))
		p.put("fj_posts", 45.1, 26.1 - i * 2.2, 0, {}, u("fj_posts%d" % i, "A beam", "", {"free": true, "reach": 0.0}))
	p.put("rs_none", 46.6, 15.6, 0, {}, u("fj_d6x", "A plaque", "", {"free": true, "reach": 1.8}))
	p.put("fj_plaque", 47.2, 14.1, 0, {}, {"free": true})
	p.put("fj_safe", 45.0, 14.35, 0, {}, u("fj_safe", "The vault door", "", {"reach": 2.0}))
	# ---- the vault
	p.put("fj_first", 54.0, 9.6, 0, {}, u("fj_first", "The First Fedora", "", {"reach": 1.9}))
	var h := Kit.prop("fj_hat", {})
	h.name = "Hat"
	p.things["fj_first"]["node"].add_child(h)
	for q: Array in [[49.0, 6.8, 1], [51.0, 6.8, 2], [57.4, 6.8, 3], [43.2, 7.0, 4]]: p.put("boxes", q[0], q[1], 0, {"t": ["HATS", "MORE HATS", "NOT HATS", "SOUP"][q[2] - 1]})
	p.put("tube", 51.7, 10.2, 0, {"lc": "fff4d8", "e": 2.2, "r": 14.0}, u("fj_lights", "Lights", "", {"free": true, "reach": 0.0}))
	p.things["fj_lights"]["node"].hide()
	# ---- tea
	p.put("rs_bar", 54.6, 15.2, 0, {"w": 5.0, "plain": 1}, u("fj_scones", "Scones", "Scones. At midnight. In a vault. ...Next to a vault. There's an honesty jar. It says \"HONESTLY\"."))
	for q: Array in [[53.0, 21.2], [56.6, 25.0]]: p.put("coffee", q[0], q[1], 0)
	p.put("chair", 54.4, 21.2, 270)
	p.put("plant", 59.0, 15.4)
	for q: Array in [[17, 24, "ffe8c8", 0.7], [33, 24, "ffe0b0", 0.9], [20, 12, "c8a0ff", 0.75], [36, 12, "e8ffe0", 0.9], [45, 22, "ff9a9a", 0.7], [54, 22, "ffdca8", 1.2], [54, 9.6, "ffe8a8", 0.9]]: p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3], "r": 11.0}, {"free": true})
	p.spots = {"rope": Vector3(35.6, 0, 26.0), "lawn": Vector3(28.0, 0, 34.0), "office": Vector3(35.6, 0, 9.4), "beams": Vector3(44.0, 0, 28.4), "vault": Vector3(45.0, 0, 11.8), "desk": Vector3(15.0, 0, 23.0)}

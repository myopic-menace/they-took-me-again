class_name Cover
extends Verity
## SPOILERS. Chapter eight: The Cover-Up. He's spent eleven years getting the truth out. He's got one night to put it back.
## It runs from the case ch8, once ch7 is closed. Chapter seven is tv.gd, and chapter nine is live.gd.

const ASIDES := ["cu"]
const NAMES := {"Gate Guard": "a8c0d8", "Rex's Ma": "ffc8a0"}
const LOOKS := {
	"Gate Guard": {"skin": "c89070", "hair": "3a2a20", "beard": "tache", "top": "2e3a50", "legs": "22283a", "badge": true, "belly": 0.7, "hat": "sheriff", "tall": 1.02},
}
const CASES := [
	{"id": "ch8", "from": 7, "needs": ["ch7"], "sticker": "eye", "title": "Chapter Eight: The Cover-Up", "lead": "Rex Verity's going through Lane Thirteen, on live television. I've got one night to make this town look BORING.",
		"post": ["TOWN \"VERY NORMAL\", SAYS TOWN", "Residents seen being normal from as early as six", "The Post can confirm that nothing happened on Wednesday night. It didn't happen in four different places, and it took until dawn. A man was seen taking down his own posters. He was crying, but in a normal way."],
		"stops": [
			{"at": "@Mom", "place": "pudding", "hint": "Mom's upstairs. She's making sandwiches. That means she's got a PLAN.", "talk": [["Mom", "I've called everybody. Dale's coming, and Steve, and that nice beige man from under the mattresses."], ["Norb", "You called the BUREAU?"], ["Mom", "He's in the book, hon. Under \"Nothing\"."], ["Norb", "They've covered things up for SEVENTY YEARS, Mother. They're the ENEMY."], ["Mom", "Well, then they'll know how it's done."]], "story": "cu_plan"}],
		"at": "cork", "place": "basement", "hint": "Something went wrong at the end. Take it to The Board, in the basement.", "talk": [["Norb", "It was PERFECT. It was the most boring thing I've ever done. And then Zib walked out and waved."], ["Norb", "Nobody made him. He KNEW. So why'd he DO it?"]],
		"q": ["He was HYPNOTIZED", "For the MONEY", "He wanted somebody to wave BACK"], "right": 2,
		"wrong": ["I've tried to hypnotize him. He just gets hungry.", "He thinks money's a kind of lettuce. He had six dollars, and he dressed it.", ""],
		"after": [["Norb", "He's watched that show his whole life. In a basement. In the dark. On his OWN."], ["Norb", "And there was the man. With the scarf. And a CAMERA. Asking if anybody was there."], ["Norb", "..."], ["Norb", "I'd have waved. I'd have waved with both HANDS."], ["Norb", "Hold on, Zib."]],
		"truth": "The whole town told one lie, all night, for me and for Mom. And it worked. And then my best friend got lonely, on camera.", "end": "There's a message on Mom's machine. It's Pam. \"We can't stay for the Tuesday thing. But you can borrow the big lights.\""},
]
const AGENT := "Agent Taupe"
const GUARDED := "Gate Guard"
const ROOM := ["A MOP CLOSET", "A ROOM FOR TIRED HUSBANDS", "THE COUNTY'S SMALLEST MUSEUM"]
const POLES := [[13.4, 36.4], [41.6, 36.6], [61.0, 36.6], [84.6, 36.4], [100.6, 36.6]]
const TORN := ["\"THE SHERIFF IS A HOLOGRAM.\" He's not. I've been hugged by him.", "\"WAKE UP, PUDDING FALLS.\" They ARE awake. They're all helping. In their SLIPPERS.", "\"THEY WALK AMONG US.\" They do. One of them's holding my LADDER.", "\"HAVE YOU SEEN THIS LIGHT?\" Yes. I've been IN that light. It's very warm.", "\"NOBODY LISTENS TO NORB.\" ...I'll keep this one. It's out of date."]
const JOBS := [["cu_j_ship", "Hide the flying saucer", "Glorna parked by the Sheriff's. It's forty feet of SAUCER. It's got its hazards on.", "cu_ship"], ["cu_j_steve", "Teach Regular Steve to be regular", "He's outside his house. He's been practicing BLINKING.", "@Regular Steve"], ["cu_j_wigs", "Do something about the tourists", "There are three of them in the diner. They've got five more eyes than they SHOULD.", "@Vleem"], ["cu_j_poles", "Take down all my posters", "Five poles. Years of work. I used the GOOD tape.", "cu_pole"]]
const TAPES := ["\"The Brim: A History\", by me. Four hours", "Mom's answering machine, 1994 to now", "Zib opening a box. There's nothing in it"]


static func steps(s_: Story) -> Array:
	return Cover.new(s_)._steps()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("cu_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var steel := Color("8c9296"); var white := Color("e8e4d8"); var dark := Color("25262a")
	match kind:
		"cu_ship": # as it is, and then as whatever he's made it
			m.size = v.call(5.6, 1.6, 5.6)
			var n: int = int(o.get("n", -1))
			if n < 0:
				m.cyl(v.call(0, 0.5, 0), 1.4, 2.9, 0.5, steel, 0, 0, 20).cyl(v.call(0, 1.0, 0), 2.9, 1.5, 0.55, Color("a8b0b8"), 0, 0, 20).ball(v.call(0, 1.55, 0), v.call(1.3, 0.95, 1.3), Color("8ad8c8"), 0, 0.5)
				for i in 10: m.ball(v.call(cos(i * TAU / 10) * 2.75, 1.0, sin(i * TAU / 10) * 2.75), v.call(0.14, 0.11, 0.14), Color("ffb03a") if i % 5 == 0 else Color("8affc8"), 0, 1.6)
				for i in 3: m.bar(v.call(cos(i * 2.1) * 1.2, 0.6, sin(i * 2.1) * 1.2), v.call(cos(i * 2.1) * 1.8, 0, sin(i * 2.1) * 1.8), 0.08, steel)
				m.box(v.call(0, 0.9, 2.95), v.call(0.8, 0.26, 0.04), Color("f0d040")).say(v.call(0, 0.9, 2.98), v.call(0, 0, 0), "GLO 1", 0.2, dark).light(v.call(0, 2.2, 0), Color("8affc8"), 1.2, 7.0)
			elif n == 0: # a water feature
				m.cyl(v.call(0, 0, 0), 2.9, 2.9, 0.55, Color("a8a498"), 13, 0, 20).cyl(v.call(0, 0.45, 0), 2.6, 2.6, 0.12, Color("4a90b0"), 0, 0.2, 20).cyl(v.call(0, 0.5, 0), 0.9, 1.5, 0.7, Color("b8b4a8"), 13, 0, 14).ball(v.call(0, 1.45, 0), v.call(1.2, 0.75, 1.2), Color("b8b4a8"), 13)
				for i in 8: m.bar(v.call(0, 2.2, 0), v.call(cos(i * TAU / 8) * 1.7, 0.55, sin(i * TAU / 8) * 1.7), 0.035, Color("a8dcf0"), 0, 0.4)
				m.box(v.call(0, 0.7, 2.95), v.call(1.8, 0.4, 0.06), white).say(v.call(0, 0.7, 2.99), v.call(0, 0, 0), "FOUNTAIN. (OLD.)", 0.2, dark, "hand")
			elif n == 1: # a bouncy castle
				m.box(v.call(0, 0.35, 0), v.call(5.2, 0.7, 5.2), Color("d84a5a")).box(v.call(0, 1.3, -2.3), v.call(5.2, 1.3, 0.5), Color("4a8ad8"))
				for x: float in [-2.3, 2.3]:
					m.box(v.call(x, 1.0, 0), v.call(0.5, 0.7, 5.0), Color("f0c83a"))
					for z: float in [-2.3, 2.3]: m.cyl(v.call(x, 0.5, z), 0.45, 0.45, 1.8, Color("4a8ad8")).cyl(v.call(x, 2.3, z), 0.55, 0.02, 0.8, Color("d84a5a"))
				m.ball(v.call(0, 0.95, 0), v.call(1.2, 0.5, 1.2), Color("e06a78")).box(v.call(0, 0.4, 2.63), v.call(2.6, 0.4, 0.04), white).say(v.call(0, 0.4, 2.66), v.call(0, 0, 0), "BOUNCY CASTLE. NO BOUNCING", 0.17, dark, "hand")
			else: # the biggest hat in Ohio
				m.cyl(v.call(0, 0.25, 0), 2.9, 2.9, 0.2, Color("33313a"), 15, 0, 22).cyl(v.call(0, 0.4, 0), 1.75, 1.45, 1.9, Color("33313a"), 15, 0, 20).cyl(v.call(0, 0.42, 0), 1.8, 1.74, 0.5, Color("8a2f36"), 15, 0, 20).ball(v.call(0, 2.3, 0), v.call(1.42, 0.2, 0.9), Color("28262e"), 15)
				m.box(v.call(0, 0.62, 2.0), v.call(2.4, 0.4, 0.04), white).say(v.call(0, 0.62, 2.04), v.call(0, 0, 0), "OHIO'S BIGGEST HAT", 0.22, dark, "hand")
		"cu_pole":
			m.size = v.call(0.4, 2.0, 0.4)
			m.cyl(v.call(0, 0, 0), 0.07, 0.07, 2.3, Color("7a5a3c"), 1)
			for q: Array in [[0.0, 1.55, 0.05, 4], [0.03, 1.1, 0.06, -7]]: m.at(v.call(q[0], q[1], q[2]), v.call(0, 0, q[3])).box(v.call(0, 0, 0.03), v.call(0.5, 0.42, 0.015), Color("f0e8c8")).say(v.call(0, 0.08, 0.045), v.call(0, 0, 0), "WAKE UP", 0.12, Color("a8241c")).say(v.call(0, -0.08, 0.045), v.call(0, 0, 0), "(CALL NORB)", 0.07, dark).at()
		"cu_mops":
			m.size = v.call(2.6, 1.0, 1.0)
			for i in 6:
				var x: float = -1.1 + i * 0.44
				m.bar(v.call(x, 0.2, 0.1), v.call(x + 0.1, 1.7, -0.3), 0.025, Color("b88a50")).ball(v.call(x, 0.2, 0.12), v.call(0.18, 0.18, 0.16), Color("d8d0c0"), 15)
			m.cyl(v.call(0.7, 0, 0.45), 0.2, 0.25, 0.4, Color("e0c03a")).cyl(v.call(-0.6, 0, 0.5), 0.2, 0.25, 0.4, Color("4a7ab0"))
		"cu_husbands":
			m.size = v.call(2.6, 1.0, 1.2)
			m.at(v.call(-0.7, 0, 0)); Props.build("armchair", m, {}); m.at(v.call(0.9, 0, 0)); Props.build("armchair", m, {"c": "4a5a7a"}); m.at()
			m.box(v.call(0.1, 1.9, -0.45), v.call(2.0, 0.45, 0.05), Color("5a4630"), 1).say(v.call(0.1, 1.9, -0.41), v.call(0, 0, 0), "SHH. THEY'RE SITTING", 0.17, Color("ffe0a0"))
			m.size = v.call(2.6, 1.0, 1.2)
		"cu_museum":
			m.size = v.call(2.6, 1.0, 0.8)
			for i in 3:
				var x: float = -0.95 + i * 0.95
				m.box(v.call(x, 0.45, 0), v.call(0.5, 0.9, 0.5), white).box(v.call(x, 0.55, 0.26), v.call(0.42, 0.2, 0.01), Color("d8b050"))
			m.ball(v.call(-0.95, 1.0, 0), v.call(0.13, 0.1, 0.11), Color("8a8478"), 13).cyl(v.call(0, 0.9, 0), 0.1, 0.1, 0.16, Color("c83a3a")).bar(v.call(0.82, 0.94, 0), v.call(1.1, 0.94, 0.05), 0.03, steel)
			m.say(v.call(-0.95, 0.55, 0.27), v.call(0, 0, 0), "A ROCK", 0.09, dark).say(v.call(0, 0.55, 0.27), v.call(0, 0, 0), "A CAN", 0.09, dark).say(v.call(0.95, 0.55, 0.27), v.call(0, 0, 0), "A SPOON", 0.09, dark)
		_: return false
	return true


func _town() -> void:
	if G.place != "pudding": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	_ship()
	_put("Sheriff Buckley", 91.6, 36.6, 300, "hips")
	_put("Glorna", 85.0, 36.8, 40)
	_put("Mrs. Hendershot", 30.4, 34.8, 20)
	_put("Regular Steve", 47.4, 35.0, 0)
	_put("Ms. Quill", 63.6, 36.4, 200)
	_put("Wanda", 12.4, 56.9, 0)
	_put("Kiran", 103.4, 36.8, 180)
	_put(AGENT, 57.0, 36.4, 270, "arms")
	for q: Array in [["Vleem", 17.0, 60.2, 0], ["Vleem 2", 18.4, 58.8, 270], ["Vleem 3", 15.2, 58.6, 90]]: _put(q[0], q[1], q[2], q[3])
	if G.did("cu_j_wigs"): _wigs()
	for q: Array in [["Sheriff Buckley", "6a7a9a"], ["Mrs. Hendershot", "c8a0b0"], ["Ms. Quill", "7a9a7a"], ["Wanda", "d8b070"], ["Kiran", "8a4a4a"]]: # it's one in the morning
		var l: Dictionary = Cast.look(q[0]).duplicate()
		l["coat"] = q[1]
		if g.place.folk.has(q[0]): g.place.folk[q[0]].wear(l)
	for i in 5:
		if not g.place.things.has("cu_pole%d" % i) and not G.did("cu_p%d" % i) and str(s.now.id) == "cu_night":
			g.place.put("cu_pole", POLES[i][0], POLES[i][1], 0, {}, Places.u("cu_pole%d" % i, "My posters", "", {"reach": 1.7}))
	g.place._mark_paths()


func _wigs() -> void:
	var tops: Array = G.choices.get("cu_tops", [])
	for q: Array in [["Vleem", {"hat": "wig", "coat": "7a5a8a"}], ["Vleem 2", {"hat": "bowler", "coat": "5a6a4a", "tache": true}], ["Vleem 3", {"hat": "straw", "coat": "8a6a4a", "tie": "c84a42"}]]:
		if g.place.folk.has(q[0]):
			var l: Dictionary = Cast.look(q[0]).duplicate()
			l.merge(q[1], true)
			if tops.size() == 3: l["hat"] = tops[["Vleem", "Vleem 2", "Vleem 3"].find(q[0])]
			g.place.folk[q[0]].wear(l)


func _ship() -> void:
	if g.place.things.has("cu_ship"): g.place.remove("cu_ship")
	var n := int(G.choices.get("cu_ship", 0)) if G.did("cu_j_ship") else -1
	g.place.put("cu_ship", 88.5, 40.4, 0, {"n": n}, Places.u("cu_ship", "The flying saucer" if n < 0 else ["The fountain", "The bouncy castle", "Ohio's biggest hat"][n], "It's doing very well. Don't TOUCH it.", {"reach": 3.4}))


func _clear() -> void:
	for id: String in g.place.things.keys():
		if id.begins_with("cu_"): g.place.remove(id)


func _got_the_key() -> void:
	s.now["goal"] = "Swap the tape in the editing trailer"
	s.now["sub"] = "It's the blue one. \"REALITY IN PROGRESS.\" Not on MY watch."


func _night_lot() -> void:
	if G.place != "lot": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	_put(MIKE, 25.4, 31.2, 0, "asleep")
	if G.did("cu_keyed"): g.place.unlock("tv_d_edit")
	if s.now.id == "cu_sneak":
		if G.did("cu_keyed"): _got_the_key()
		g.guard(GUARDED, GUARDED, [Vector3(22, 0, 15.4), Vector3(48, 0, 15.4), Vector3(48, 0, 18.4), Vector3(22, 0, 18.4)], {"speed": 1.4})
		g.guard("Other Gate Guard", GUARDED, [Vector3(42, 0, 27.0), Vector3(42, 0, 36.0), Vector3(54, 0, 36.0), Vector3(54, 0, 27.0)], {"speed": 1.5})


func _caught() -> void:
	await g.wait(0.3)
	await say(GUARDED, Fresh.of(["Sir. This is a closed set.", "Sir. You had a badge, and then you ran.", "Sir. That's a light stand. You're holding a light stand. I can see you."]))
	await say("Norb", Fresh.of(["I'm TALENT.", "I'm a CELERY inspector.", "I'm not here. This is a RERUN."]))
	g.hush()
	await g.go("lot", "gate" if not G.did("cu_keyed") else "stage")
	g.ui.fade(0.0, 0.4)


# ================================================================ chapter eight

func _steps() -> Array:
	return [
	{"id": "cu_plan", "aside": true, "no_cases": true, "place": "basement", "spot": "room", "turn": 0.0, "hour": 22.0, "title": ["CHAPTER EIGHT", "The Cover-Up"], "goal": "Decide what's behind Lane 13", "sub": "It needs a cover story. It goes on The Board. In PEN.", "at": "cork", "need": ["cu_planned"], "verbs": {"cork": "Make up a lie"},
		"cast": func() -> void:
			if G.place != "basement": return
			for n: String in g.place.folk.keys(): g.place.drop(n)
			for q: Array in [["Mom", 7.5, 6.5, 230], ["Zib", 7.5, 4.0, 270], ["Sheriff Buckley", 4.6, 3.5, 30], [AGENT, 6.2, 3.1, 340], ["Regular Steve", 3.3, 4.9, 90]]: _put(q[0], q[1], q[2], q[3]),
		"run": func() -> void:
			g.lock()
			g.cam(Vector3(5.9, 0, 5.7), 7.5) # all of them, in a ring
			g.ui.fade(0.0, 0.9)
			await g.wait(1.0)
			await say("Norb", "Everything I've ever told anybody has to be NOT TRUE. By nine o'clock tomorrow.")
			await say(AGENT, "I've waited my whole career to hear you say that.")
			await say("Norb", "I'm not one of YOU.")
			await say(AGENT, "No. You're better. You know where all of it IS.")
			await say("Sheriff Buckley", "We could just tell the fella it's swamp gas.")
			await say(AGENT, "...I'm so sorry. My dad drove a beige van.")
			await say("Regular Steve", "I HAVE BROUGHT A LAMP. FOR MORALE.")
			await say("Zib", "I've never been in a cover-up. Is there a uniform? Can it have a SASH?")
			await say("Norb", "First thing. When he opens that door, he's got to see SOMETHING. What's behind Lane Thirteen?")
			g.hush()
			g.cam_back()
			g.loose(),
		"on": {
			"@Mom": func() -> void: await talk([["Mom", "There's egg, and there's ham. The ones with no crusts are for the government."]]),
			"@Zib": func() -> void: await talk([["Zib", "He's really here? Rex VERITY? We get him on channel nine. It's all a little late, but we get him."], ["Norb", "You can't meet him, Zib."], ["Zib", "No. I know. No. ...Is he tall?"]]),
			"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "I've closed the road. I put my four cones out."]]),
			"@" + AGENT: func() -> void: await talk([[AGENT, "A good lie is beige, Norbert. Nobody's ever picked up a beige thing to see what's under it."]]),
			"@Regular Steve": func() -> void: await talk([["Regular Steve", "IF I AM FOUND OUT, YOU MAY HAVE MY LAMPS."], ["Norb", "You're not going to be found out, Steve."], ["Regular Steve", "YOU MAY HAVE TWO NOW."]]),
			"cork": _cork},
		"after": func() -> void: await g.ui.fade(1.0, 0.4)},

	{"id": "cu_night", "aside": true, "no_cases": true, "place": "pudding", "spot": Vector3(89.4, 0, 36.7), "turn": 60.0, "hour": 1.0, "title": ["PUDDING FALLS, 1 AM.", "Everybody's Up"], "goal": JOBS[0][1], "sub": JOBS[0][2], "goals": JOBS, "need": ["cu_j_ship", "cu_j_steve", "cu_j_wigs", "cu_j_poles"],
		"at": func() -> String:
			for q: Array in JOBS:
				if G.did(q[0]): continue
				if q[3] != "cu_pole": return q[3]
				var best := ""
				var far := 999.0
				for i in 5: # whichever's nearest
					var d := g.norb.position.distance_to(Vector3(POLES[i][0], 0, POLES[i][1])) if g.norb else 0.0
					if not G.did("cu_p%d" % i) and d < far:
						far = d
						best = "cu_pole%d" % i
				return best
			return "cu_ship",
		"cast": _town,
		"run": func() -> void:
			g.lock()
			g.cam(Vector3(90.6, 0, 37.4), 10.5)
			g.ui.fade(0.0, 0.9)
			await g.wait(1.0)
			await say("Norb", "Look at them. The whole town. In BATHROBES.")
			await say("Sheriff Buckley", "Your mother called around. Nobody asked what for.")
			await say("Norb", "...")
			await say("Norb", "Right. It's got to be hidden, it's got to be NORMAL, and it's got to be done by dawn.")
			g.hush()
			g.cam_back()
			g.loose(),
		"on": _jobs(),
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "cu_sneak", "aside": true, "no_cases": true, "place": "lot", "spot": "gate", "turn": 0.0, "hour": 3.3, "title": ["THE LOT, 3 AM.", "One Loose \"Thir\""], "goal": "Get the key to the editing trailer", "sub": "Boom Mike's got it. He's asleep, by the bleachers. Stay out of the yellow. {sneak} to sneak.", "need": ["cu_swapped"], "caught": _caught,
		"at": func() -> String: return "@" + MIKE if not G.did("cu_keyed") else "tv_edit",
		"cast": _night_lot,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await g.wait(0.9)
			await say("Norb", "They've still got the tape. The one where I say \"thir\". If there's no \"thir\", there's no THIRTEEN.")
			await say("Norb", "I go in. I swap it for something nobody'd ever watch. I've brought THREE.")
			g.hush()
			g.loose(),
		"on": {
			"@" + MIKE: func() -> void:
				if G.did("cu_keyed"):
					g.bark("He's smiling. He's got the headphones on. He's listening to the HUM.")
					return
				await g.play(CoverGames.play("key"))
				await talk([[MIKE, "Mmf. ...B flat."], ["Norb", "He's DREAMING in it."], [null, "key"]])
				G.flags["cu_keyed"] = true
				g.place.unlock("tv_d_edit")
				_got_the_key()
				g.ui.goal(s.now.goal, s.now.sub),
			"tv_edit": func() -> void:
				if not G.did("cu_keyed"):
					g.bark("It wants a password. It's got a little lock on the screen. Somebody here must have the KEY.")
					return
				await talk([["Norb", "Nine screens. And I'm on all of them. My mouth's open on every ONE."], ["Norb", "There it is. \"THIR (CLEAN)\". He's put a little heart on it. That's CRAFTSMANSHIP."], ["Norb", "What do I leave behind? It's got to be something nobody could sit through."]])
				var i := await pick("cu_tape", TAPES)
				await talk([[null, "clunk"], ["Norb", ["Four hours. I never thought I'd use it as a WEAPON.", "Nine hundred messages. All of them say \"it's only me\".", "He opens it. He says \"oh\". He closes it. It's forty minutes."][i]], ["Norb", "Done. Now I walk out of here like a man with nothing in his COAT."]])
				g.lock()
				g.guards.clear()
				s.done("cu_swapped")
				g.loose()},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "cu_call", "aside": true, "no_cases": true, "place": "lot", "spot": "steps_edit", "turn": 0.0, "goal": "Get out of here", "sub": "Past the last trailer. There's a light on in it.", "at": "steps_rex", "need": ["cu_heard"],
		"cast": _night_lot,
		"run": func() -> void:
			g.ui.fade(0.0, 0.6)
			await talk([["Norb", "There's a gap in the fence, past Rex's. I just walk by. I don't look in. I'm a PROFESSIONAL."]]),
		"tick": func(_dt: float) -> void:
			if g.busy == 0 and G.place == "lot" and not G.did("cu_near") and g.norb.position.distance_to(g.place.spots.steps_rex) < 2.6:
				G.flags["cu_near"] = true
				_call(),
		"on": {"@" + MIKE: func() -> void: g.bark("Shh. He's got to the second VERSE.")},
		"after": func() -> void: await g.ui.fade(1.0, 0.6)},

	{"id": "cu_day", "aside": true, "no_cases": true, "place": "pudding", "spot": "lanes", "turn": 180.0, "hour": 9.0, "title": ["PUDDING LANES, 9 AM.", "Nothing To See Here"], "goal": "Be boring", "sub": "He's by the shoes. Whatever he asks, it's DULL.", "at": "@" + REX, "need": ["cu_dull"],
		"cast": _morning,
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			await g.wait(1.0)
			await say("Norb", "My whole LIFE, I've waited for a camera to come and look at this place. And I hope it falls ASLEEP.")
			await say("Sheriff Buckley", "What a normal morning. I'm having one.")
			await say("Wanda", "Same as yesterday, Dale. That was normal too.")
			await say("Norb", "They've been REHEARSING. They're terrible. I love them.")
			g.hush()
			g.loose(),
		"on": {
			"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "Swamp gas. ...Sorry. Habit. Nice shoes."]]),
			"@Wanda": func() -> void: await talk([["Wanda", "I'm bowling, hon. This is me, bowling. Which end do you hold?"]]),
			"@Mom, bowling": func() -> void: await talk([["Mom, bowling", "Glorna's gone out the back way, with the tray bake. She says break a leg. I said they don't mean it."]]),
			"@Regular Steve": func() -> void: await talk([["Regular Steve", "\"FINE.\""], ["Norb", "I haven't asked you anything yet."], ["Regular Steve", "\"AND YOURSELF?\""], ["Norb", "You're doing GREAT."]]),
			"@" + PAM: func() -> void: await talk([[PAM, "Somebody swapped my tape. I watched all of it. I couldn't stop."], ["Norb", "...Was it good?"], [PAM, "I've had the best sleep of my life."]]),
			"@" + MIKE: func() -> void: await talk([[MIKE, "I dreamed about a cat. It had sandals on."]]),
			"@" + REX: _dull},
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 0.6)
			if not g.robot:
				await g.ui.title("END OF CHAPTER EIGHT", "He Only Wanted To Say Hello.", 2.8)
			_clear()
			for id: String in ["tv_truck"]:
				if g.place.things.has(id): g.place.remove(id)
			g.loose()
			G.flags["resume_spot"] = "lanes"
			s.come_back()}]


func _cork() -> void:
	if G.did("cu_planned"): return
	g.lock()
	await say("Norb", "It's got to be dull. It's got to be so dull that he's sorry he ASKED.")
	g.hush()
	g.loose()
	var i := await pick("cu_lane", ["A mop closet. All mops", "A quiet room for tired husbands", "The county's smallest museum"])
	await talk([["Norb", ["Mops. It's just MOPS. I said it was mops, and it's going to BE mops.", "A quiet room. Where husbands go. Nobody's ever walked in on a sitting husband and wanted to know MORE.", "A museum. A rock. A can. A spoon. It's so sad that you've got to leave a DONATION."][i]],
		[AGENT, ["Mops. Oh, that's beautiful. That's textbook.", "...I'd go there. I'd like to go there now.", "A museum of nothing. We tried that in Nebraska. They made it the capital."][i]],
		["Mom", "I'll bring the %s, hon. I know a man." % ["mops", "chairs", "spoon"][i]], ["Norb", "Everybody know what they're doing?"], ["Sheriff Buckley", "No."], ["Norb", "Then let's GO."]])
	s.done("cu_planned")


func _jobs() -> Dictionary:
	var d := {
		"@Sheriff Buckley": func() -> void: await talk([["Sheriff Buckley", "I wrote the saucer a ticket. If it's got a ticket, it's just a car."], ["Norb", "...That's GENIUS, Dale."]]),
		"@Glorna": func() -> void: await talk([["Glorna", "I'd move it, dear, but it's in park. It's been in park since 1989. I'm frightened of the stick."]]),
		"@Mrs. Hendershot": func() -> void: await talk([["Mrs. Hendershot", "I've got forty years of notes in there, Norbert. I've put a cookbook cover on every one."], ["Mrs. Hendershot", "If anybody makes page nine, they'll be sick for a week."]]),
		"@Ms. Quill": func() -> void: await talk([["Ms. Quill", "I've moved everything about UFOs to the tax section. It's perfectly safe. I've never seen anybody there."]]),
		"@Kiran": func() -> void: await talk([["Kiran", "I've turned the pigeon off, man. He's just sitting there. It's the most like a pigeon he's ever been."]]),
		"@Wanda": func() -> void: await talk([["Wanda", "Your friends in the booth have had nine coffees, and they've eaten the cups."]]),
		"@" + AGENT: func() -> void: await talk([[AGENT, "I've had the road painted a slightly different gray. You didn't notice. Nobody will."]]),
		"@Vleem 2": func() -> void: await talk([["Vleem 2", "Is this a HOLIDAY? Everybody's up! And there's CARRYING!"]]),
		"@Vleem 3": func() -> void: await talk([["Vleem 3", "I HAVE ONE EYE. I'M TOLD THAT'S A PROBLEM."], ["Norb", "Wink. Just keep WINKING."]]),
		"@Regular Steve": _lesson,
		"@Vleem": _booth,
		"cu_ship": _hide}
	for i in 5: d["cu_pole%d" % i] = func() -> void: await _tear(i)
	return d


func _hide() -> void:
	if G.did("cu_j_ship"):
		g.bark(["It's a fountain. It's an old one. There's a PLAQUE.", "It's a bouncy castle. Nobody's allowed on it. The COUNTY owns it.", "It's a hat. It's just a big hat. ...I'd wear it."][int(G.choices.get("cu_ship", 0))])
		return
	await talk([["Norb", "Forty feet of flying saucer. And it's on a YELLOW line."], ["Glorna", "I put my hazards on, dear."], ["Norb", "We can't move it. So we've got to make it into something ELSE. What's round, and big, and nobody'd ask about?"]])
	var i := await pick("cu_ship", ["A water feature", "A bouncy castle", "The biggest hat in Ohio"])
	await g.play(CoverGames.play("tied%d" % i))
	g.lock()
	await g.ui.fade(1.0, 0.35)
	G.flags["cu_j_ship"] = true
	_ship()
	g.norb.position = Vector3(88.5, 0, 36.7) # a castle's got corners
	g.norb.face_to(Vector3(88.5, 0, 40.4))
	g.place._mark_paths()
	await g.ui.fade(0.0, 0.35)
	g.loose()
	await talk([["Sheriff Buckley", ["That's lovely. Has that always been there?", "Can I have a turn?", "...I'd salute that."][i]], ["Norb", ["Since 1911, Dale. Tell EVERYBODY.", "NO. It's got a POINTY bit in the middle.", "It's the best thing I've ever made. And I've got to say it's nothing SPECIAL."][i]], ["Glorna", "It's a big improvement, dear."]])
	s.done("cu_j_ship")


func _lesson() -> void:
	if G.did("cu_j_steve"):
		await talk([["Regular Steve", "\"FINE. AND YOURSELF?\" ...I AM GETTING CHILLS."]])
		return
	await talk([["Norb", "Steve. Tomorrow a man's going to talk to you. You've got to answer like a PERSON."], ["Regular Steve", "TEACH ME. YOU ARE A PERSON."], ["Norb", "...I'm the nearest one."], ["Regular Steve", "QUESTION ONE. HE SAYS \"HOW ARE YOU\". WHAT IS THE ANSWER?"]])
	var a := await pick("cu_q1", ["\"Fine.\"", "\"Compared to WHAT?\"", "\"Well, it started with my knee.\""])
	await talk([["Norb", ["You say \"fine\".", "You say, \"Compared to WHAT?\"", "You start with the knee. Then the other knee. You go UP."][a]], ["Mrs. Hendershot", "%s It's \"fine\", dears. It's always \"fine\"." % ["He's right." if a == 0 else "No."]],
		["Regular Steve", "BUT WHAT IF I AM NOT?"], ["Mrs. Hendershot", "Then it's \"can't complain\"."], ["Norb", "WHAT? You can't COMPLAIN? Since WHEN?"], ["Regular Steve", "QUESTION TWO. HE SAYS \"SOME WEATHER WE'RE HAVING\"."]])
	var b := await pick("cu_q2", ["\"Sure is.\"", "\"WHO'S having it?\"", "\"It's made in a building in Dayton.\""])
	await talk([["Norb", ["\"Sure is.\" And then you both look UP.", "\"WHO'S having it? You? Is it YOURS?\"", "It IS made in a building in Dayton."][b]], ["Mrs. Hendershot", ["That's very good, Norbert.", "It's \"sure is\". And then you look up.", "It's \"sure is\". Nobody wants to hear about Dayton."][b]],
		["Norb", "..."], ["Norb", "Is THAT how you do it? You just... AGREE with them? And then it's OVER?"], ["Mrs. Hendershot", "That's all it is, dear. That's the whole thing."], ["Norb", "I've been doing it wrong for THIRTY FOUR YEARS."],
		["Regular Steve", "\"FINE.\" \"SURE IS.\" \"AND YOURSELF.\""], ["Regular Steve", "NORBERT. WE ARE BOTH LEARNING SO MUCH."]])
	s.done("cu_j_steve")


func _booth() -> void:
	if G.did("cu_j_wigs"):
		await talk([["Vleem", "I'm called DEBBIE now!"]])
		return
	await talk([["Vleem", "HELLO! We're on a mini break!"], ["Norb", "There's a man coming with a camera. You've all got to look like PEOPLE."], ["Vleem", "Ooh! Which ones?"], ["Norb", "I've got a wig, a mustache, and a box of my dad's coats. Hold STILL."]])
	var m := CoverGames.play("coats")
	await g.play(m)
	G.choices["cu_tops"] = m.o.get("tops", []) # kept, since they go about in them till morning
	_wigs()
	await talk([["Vleem", "How do I look?"], ["Norb", "Like my aunt."], ["Vleem", "Is that GOOD?"], ["Norb", "She was in REAL ESTATE."], ["Vleem 3", "I AM A MAN WITH A JOB."], ["Wanda", "Sold him a pension, hon. He's thrilled."]])
	s.done("cu_j_wigs")


func _tear(i: int) -> void:
	Sound.play("rustle")
	g.bark(TORN[i])
	G.flags["cu_p%d" % i] = true
	g.place.remove("cu_pole%d" % i)
	var left := range(5).filter(func(k: int) -> bool: return not G.did("cu_p%d" % k)).size()
	if left == 0:
		await talk([["Norb", TORN[i]], ["Norb", "That's all of them. The poles look so... WOODEN."], ["Norb", "I put those up in the RAIN. I had a SYSTEM."]])
		s.done("cu_j_poles")
	else: g.ui.toast("My posters", "%d to go." % left, UI.AMBER)


func _call() -> void:
	g.lock()
	g.norb.sneaking = true
	g.cam(Vector3(60.0, 0, 11.0), 9.5)
	await g.wait(0.6)
	await say(REX, "No, Ma. No. Not yet.")
	await say("Rex's Ma", "Well, it's early.")
	await say(REX, "It's three in the morning, Ma.")
	await say("Rex's Ma", "That's what I said, hon.")
	await say(REX, "I think this is the one. There's a door. There's a fella here who KNOWS things, Ma. You can see it on him. He's all lit up with it.")
	await say("Rex's Ma", "You said that about Utah.")
	await say(REX, "...I know I did.")
	await say("Rex's Ma", "Greg's here. He's always up. Do you want to talk to Greg?")
	await say(REX, "Is he... has he said anything? About it?")
	await say("Rex's Ma", "Not since he was eleven, hon. He holds up an envelope, Fridays. When he's out of stamps.")
	await say(REX, "Tell him I'm still looking.")
	await say("Rex's Ma", "He knows. Have you eaten?")
	await say(REX, "There's celery.")
	g.hush()
	Sound.play("clunk")
	await g.wait(0.9)
	await say("Norb", "...")
	await say("Norb", "Rocket sheets. He's got ROCKET sheets.")
	await say("Norb", "And his brother goes through ENVELOPES. Every FRIDAY. That's... No. FOCUS.")
	await say("Norb", "I came here to hate him. I had a LIST.")
	g.hush()
	g.norb.sneaking = false
	g.cam_back()
	g.loose()
	s.done.call_deferred("cu_heard")


func _morning() -> void:
	if G.place != "pudding": return
	for n: String in g.place.folk.keys(): g.place.drop(n)
	_ship()
	if not g.place.things.has("tv_truck"): g.place.put("tv_truck", 66.0, 68.0, 90, {}, Places.u("tv_truck", "The truck", "His face looks tired. It's the same face. It just looks TIRED."))
	var i := int(G.choices.get("cu_lane", 0))
	if not g.place.things.has("cu_room"):
		g.place.put(["cu_mops", "cu_husbands", "cu_museum"][i], 78.4, 52.6, 0, {}, Places.u("cu_room", ROOM[i].capitalize(), ["Mops. As far as the eye can see. It can see about six feet.", "Shh. They're sitting.", "\"A ROCK.\" \"A CAN.\" \"A SPOON.\" I nearly cried."][i]))
		if g.place.things.has("lanepad"): g.place.things["lanepad"]["node"].visible = false
	g.place._mark_paths()
	crew([Vector3(70.4, 0, 59.2), Vector3(71.8, 0, 60.4), Vector3(69.6, 0, 60.6)], Vector3(68.6, 0, 61.4))
	_put("Mom, bowling", 63.4, 58.9, 180)
	_put("Sheriff Buckley", 65.2, 60.2, 60, "sit")
	_put("Wanda", 65.6, 58.9, 180, "hold")
	_put("Regular Steve", 67.2, 60.4, 90)


func _dull() -> void:
	await talk([[REX, "Norbert. Big day. I've got a feeling about that door."], [REX, "One or two questions first. For the tape. Seeing as we've LOST the tape."], [PAM, "Rolling."], ["Norb", "(Don't say anything interesting. You've trained your whole life NOT to do this.)"]])
	var k := await g.play(Bland.new())
	G.choices["cu_bland"] = k
	await talk([[REX, "..."], [MIKE, "I've gone cross-eyed."], [REX, "Is that... all of it?" if k > 0.5 else "Did you say \"tentacles\", for a second?"], ["Norb", "That's all of it. It's just a town, Mr. Verity." if k > 0.5 else "\"Festivals\". I said \"festivals\". We've got ONE. It's CORN."], [REX, "I still want to see the door."]])
	var i := int(G.choices.get("cu_lane", 0))
	g.lock()
	await g.ui.fade(1.0, 0.5)
	g.place.unlock("staffdoor")
	for q: Array in [[REX, 77.0, 56.0], [PAM, 76.4, 57.6], [MIKE, 79.6, 57.8]]:
		g.place.folk[q[0]].position = Vector3(q[1], 0, q[2])
		g.place.folk[q[0]].turn(PI, true)
	g.norb.position = Vector3(78.2, 0, 57.0)
	g.norb.turn(PI, true)
	if i == 1:
		_put("Lonesome Lou", 77.7, 53.0, 0, "sit")
		_put("Earl", 79.3, 53.0, 0, "sit")
	g.cam(Vector3(78.0, 0, 54.6), 9.0)
	await g.wait(0.5)
	await g.ui.fade(0.0, 0.7)
	await g.wait(0.7)
	match i:
		0:
			await say(REX, "It's mops.")
			await say("Norb", "I did SAY.")
			await say(PAM, "That's a LOT of mops.")
			await say("Norb", "It's a big floor.")
		1:
			await say(REX, "...Who are they?")
			await say("Lonesome Lou", "Shh.")
			await say("Norb", "They're husbands. They're having a sit.")
			await say("Earl", "It's been lovely. Is it five already?")
		2:
			await say(REX, "\"A rock.\"")
			await say("Norb", "It's one of our BEST rocks.")
			await say(PAM, "\"A can.\" Rex. I'm going to cry.")
			await say("Norb", "There's a gift shop. It's the can.")
	await say(REX, "Fourteen seasons.")
	await say(REX, "I really thought... I really thought this was it.")
	await say("Norb", "...")
	await say("Norb", "I'm SORRY, Mr. Verity.")
	await say(REX, "Pack it up, Pam. Cancel tonight.")
	g.hush()
	await g.wait(0.8)
	await say("Norb", "(We did it. We DID it. So why do I feel like I've kicked a DOG?)")
	g.hush()
	Sound.play("door")
	var z := _put("Zib", 78.4, 60.6, 180)
	await g.walk(z, Vector3(78.2, 0, 54.5), 1.9) # right through the middle of them, to where the something was supposed to be
	z.turn(deg_to_rad(0), true)
	await say("Zib", "Um. Mr. Verity?")
	await say("Norb", "Zib. NO.")
	g.face(g.place.folk[REX], z)
	g.face(g.place.folk[PAM], z)
	g.face(g.place.folk[MIKE], z)
	await say("Zib", "I'm Zib. I'm your biggest fan. I've seen all of it. Every one. I liked the foot.")
	await say("Zib", "You always say, at the end, \"If you're out there, say hello.\"")
	z.pose = "cheer"
	Sound.play("chime")
	await say("Zib", "...Hello!")
	g.hush()
	z.pose = "stand"
	await g.wait(1.4)
	await say(MIKE, "Still rolling.")
	await say(REX, "...")
	await say(REX, "Pam. UNcancel tonight.")
	g.hush()
	g.stage.shake = 0.3
	Sound.play("thunder")
	if g.place.things.has("lanepad"): g.place.things["lanepad"]["node"].visible = true
	g.cam_back()
	g.loose()
	s.done("cu_dull")


static func play(which: String) -> Mini:
	return {"bland": Bland}[which].new()


class Bland extends Mini:
	## Words come up from his head on the way to his mouth. Press to swallow the good ones. Let the dull ones out.
	const Q := ["\"What goes on here at night?\"", "\"And what's behind that door?\"", "\"Ever see anything... unusual?\""]
	const DULL := ["sleep", "parking", "mops", "Tuesday", "soup", "a fence", "drizzle", "beige", "forms", "a meeting", "gravel", "lunch", "a coupon", "carpet", "Nebraska", "a hinge", "socks", "a shelf"]
	const GOOD := ["TENTACLES", "THE MOTHERSHIP", "MY MOTHER", "A PORTAL", "GLORNA", "THE MOON'S OFF", "ELEVEN EYES", "COW 47", "I'VE BEEN PROBED", "THIRTEEN"]
	var n := 0
	var y := 0.0
	var good := false
	var word := ""
	var out: Array = []
	var slips := 0
	var coughs := 0
	var gulp := 0.0
	var said := 0.0
	var pool: Array = []

	const TOTAL := 18

	func matters() -> int: return 1

	func begin() -> void:
		var a := DULL.duplicate()
		var b := GOOD.duplicate()
		a.shuffle()
		b.shuffle()
		pool = a.slice(0, 11).map(func(w: String) -> Array: return [w, false]) + b.slice(0, 7).map(func(w: String) -> Array: return [w, true])
		pool.shuffle()
		_load()

	func auto() -> void:
		end(1.0)

	func _load() -> void:
		word = pool[n][0]
		good = pool[n][1]
		y = 0.0

	func _on() -> void:
		n += 1
		if n >= TOTAL:
			n = TOTAL - 1
			Sound.play("ding")
			end(clampf(1.0 - slips * 0.16 - coughs * 0.06, 0.0, 1.0), 0.8)
		else: _load()

	func step(dt: float) -> void:
		gulp = maxf(0.0, gulp - dt)
		said = maxf(0.0, said - dt)
		if ended or t < 1.2 or gulp > 0.25: return
		y += dt * Settings.by(0.34, 0.5) * (1.0 + n * 0.045)
		if y >= 1.0:
			out.append(word)
			said = 0.7
			if good:
				slips += 1
				Sound.play("slam")
			else: Sound.play("tick", -8.0)
			_on()

	func _input(e: InputEvent) -> void:
		if ended or t < 1.2 or gulp > 0.0 or y < 0.1 or not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		gulp = 0.5
		if good: Sound.play("munch")
		else:
			coughs += 1
			out.append("*COUGH*")
			Sound.play("bonk", -6.0)
		_on()

	func _draw() -> void:
		frame("SAY NOTHING INTERESTING", "%s to swallow a word. Let the boring ones go." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		draw_rect(r, Color("3a3428"))
		for i in 9: draw_rect(Rect2(r.position + Vector2(i * 96, 0), Vector2(48, 420)), Color("40392c"))
		var p := r.position + Vector2(420, 222) # his whole head, side on, with what's in it
		draw_colored_polygon(PackedVector2Array([p + Vector2(-176, 198), p + Vector2(-150, 112), p + Vector2(-90, 76), p + Vector2(90, 76), p + Vector2(150, 112), p + Vector2(176, 198)]), Color("2b2a30")); draw_circle(p, 150, Color("ecc4aa")); draw_circle(p + Vector2(0, 102), 94, Color("6a4a2c")); draw_circle(p + Vector2(0, 62), 100, Color("ecc4aa"))
		draw_rect(Rect2(p + Vector2(-226, -148), Vector2(452, 26)), Color("2a2830")); draw_rect(Rect2(p + Vector2(-118, -222), Vector2(236, 78)), Color("2a2830"))
		for sx: float in [-1.0, 1.0]:
			draw_circle(p + Vector2(sx * 62, -34), 42, Color("20202a")); draw_circle(p + Vector2(sx * 62, -34), 36, Color.WHITE); draw_circle(p + Vector2(sx * 62, -30 + (y - 0.5) * 22), 11, Color.BLACK)
		var wide := 1.0 if said > 0.0 else 0.0
		var m := p + Vector2(0, 74)
		draw_circle(m, 20 + 22 * wide, Color("5a1a20")); draw_circle(m + Vector2(0, 8 + 6 * wide), 11 + 8 * wide, Color("d86a6a"))
		if gulp <= 0.25 and not ended: # it's on its way
			var at := (p + Vector2(0, -138)).lerp(m, smoothstep(0.0, 1.0, y))
			var px := int(lerpf(24, 40, y))
			var w := Kit.bold.get_string_size(word, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 32
			draw_rect(Rect2(at - Vector2(w / 2, px * 0.8), Vector2(w, px * 1.4)), Color("ffe05a") if good else Color("d8d0bc")); draw_rect(Rect2(at - Vector2(w / 2, px * 0.8), Vector2(w, px * 1.4)), Color("3a2a10"), false, 3)
			middle(at + Vector2(0, px * 0.3), word, px, Color("1a1610"), Kit.bold)
		elif gulp > 0.0: shout(p + Vector2(0, 134), "GULP.", 40, Color("ffe08a"), Kit.title)
		var asks: String = Q[mini(2, n / 6)]
		var ask_px := fit(Kit.bold, asks, 23, 250)
		draw_rect(Rect2(r.position + Vector2(10, 10), Vector2(24 + Kit.bold.get_string_size(asks, HORIZONTAL_ALIGNMENT_LEFT, -1, ask_px).x, 40)), Color(0, 0, 0, 0.7)); text(r.position + Vector2(22, 38), asks, ask_px, Color("ffc85a"), Kit.bold)
		var l: String = " ".join(PackedStringArray(out.slice(-6).map(func(q: String) -> String: return q + ".")))
		draw_rect(Rect2(r.position + Vector2(10, 376), Vector2(820, 36)), Color(0, 0, 0, 0.75)); text(r.position + Vector2(20, 402), "He said: " + l, mini(22, int(760.0 / maxf(1.0, l.length() + 9) * 2.1 / Kit.large)), UI.TEXT)
		for i in 7: draw_circle(r.position + Vector2(640 + i * 28, 30), 10, Color("ff6a5a") if i < slips else Color("5a5040"))

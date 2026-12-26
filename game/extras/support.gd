class_name TookToo
extends Verity
## SPOILERS. They Took Me Too: a support group for people who've been taken, on Tuesdays, with cake. Somebody's written a note: "ONE OF US IS
## MAKING IT UP." You play what two of them remember, and what one of them is inventing as he goes. It's Neil. He read the poster as "taken for
## granted", and by the time he'd understood, he'd had the cake. He wrote the note himself. Runs from the case "tookme" (steps tt_*).

const ASIDES := ["tt"]
const ROOM := "tt_room"
const PRIS := "Pearl"
const RON := "Big Ron"
const NEIL := "Neil"
const MAUREEN := "Mo"
const HEROES := [PRIS, RON, NEIL]
const PLACES := {ROOM: {"door": "door", "zoom": 10.5, "clock": "TUESDAY, ISH", "notes": [[8, 6, "The circle. No LEFT OR RIGHT, says Mo"], [13, 4, "Cake"], [8, 15, "Outside. Quieter"]]}}
const NAMES := {PRIS: "f0b8d8", RON: "e8a060", NEIL: "b8c8a8", MAUREEN: "a8d0f0"}
const LOOKS := {
	PRIS: {"skin": "e8c0a8", "hair": "e8e4ec", "hair_style": "bun", "dress": "3a8ab0", "top": "f0f0f0", "print": "ff7a5a", "glasses": "e8a83a", "hat": "straw", "belly": 0.15, "tall": 0.88},
	RON: {"skin": "d09070", "hair": "4e2c1c", "hair_style": "short", "beard": "full", "top": "8a3a2a", "pat": 16, "legs": "2a3a5a", "belly": 0.7, "jowl": 0.5, "tall": 1.14},
	NEIL: {"skin": "e8c4ac", "hair": "8a7a68", "hair_style": "ring", "top": "7a8a6a", "legs": "6a5f50", "tie": "5a4a3a", "glasses": "6a6a70", "belly": 0.25, "tall": 0.97},
	MAUREEN: {"skin": "a87858", "hair": "3a2a24", "hair_style": "short", "top": "3a7a8a", "legs": "2a2a34", "lanyard": "f0c040", "glasses": "c84a5a", "belly": 0.3, "tall": 0.95},
}
const MEDALS := {"tookme": ["Not The Only One", "There's five of us. There's cake. I've been doing this on my own.", "Find out who's making it up, on a Tuesday."]}
## What they make of things, when he's one of them (see Story.other)
const SHRUGS := ["Oh, that's nice.", "I didn't look at that properly. I was on my way somewhere.", "I don't remember that bit very well. It might have been bigger.", "They had one of those. They had one of everything.", "Now that I think about it, there might've been two of them.", "I've told people about that. They always ask about the wrong part.", "It was just like that. Or it was at my cousin's house.", "I meant to ask somebody about that at the time.", "That was nice. I'd forgotten that."]
const ACTUALLYS := ["I don't like to go on.", "Anyway. Where was I?", "I told my sister this one. She put the phone down."]
const HINTS := {}
const FILES := "I didn't keep notes. I just REMEMBER it."

const CASES := [
	{"id": "tookme", "from": 4, "sticker": "saucer", "title": "They Took Me Too", "lead": "There's a poster up at the library. \"HAVE YOU BEEN TAKEN?\" It's got a phone number, and a drawing of a cake. There's more of us. Or it's a trap.",
		"post": ["TUESDAY GROUP LOSES A MEMBER", "He missed the dishes", "A discussion group that meets on Tuesdays reported a bright light, a breeze, and one empty chair. The chair was filled again by nine. There is a waiting list for the chair."],
		"stops": [
			{"at": "@Ms. Quill", "place": "pudding", "hint": "The poster's in the library, on Maple Street. Ask Ms. Quill who put it up.", "talk": [["Norb", "Ms. Quill. \"HAVE YOU BEEN TAKEN?\" WHO wants to know?"], ["Ms. Quill", "They meet in the reading annex. On Tuesdays. They're very quiet, and they wipe down the table."], ["Norb", "How many ARE there?"], ["Ms. Quill", "Four. They always put out five chairs."], ["Norb", "...Who's the fifth chair for?"], ["Ms. Quill", "I've had a poster up for six years, Mr. Plunkett. You've looked at it four hundred times. You kept telling me the FONT was wrong."]], "story": "tt_meet"}],
		"at": "@Ms. Quill", "place": "pudding", "hint": "Tell Ms. Quill what goes on in her annex.", "talk": [["Ms. Quill", "There was a light. I've had to reshelve Geography. What do they DO in there?"]],
		"q": ["They're bait. The cake's bait too", "They swap stories, and nobody checks", "They keep a chair for whoever needs one"], "right": 2,
		"wrong": ["I've had the cake. It's lemon. Nobody'd waste it.", "Somebody checked. I heard you, through the wall. For quite some time.", ""],
		"after": [["Ms. Quill", "And did he? The one who was making it up?"], ["Norb", "He needed one more than anybody."], ["Ms. Quill", "..."], ["Ms. Quill", "I'll leave the poster up, then."], ["Norb", "The font IS wrong."], ["Ms. Quill", "Goodnight, Mr. Plunkett."]],
		"truth": "Four people, five chairs, and a lemon cake. One of them was making it up. Then they came and took him. He's INSUFFERABLE now.", "end": "There are six chairs out on Tuesdays now. They only need five."},
]
const TELL := [["@" + PRIS, "Pearl", "Ask Pearl what the floor was like", "Everybody looks at the ceiling. Nobody makes up a floor."], ["@" + RON, "Ron", "Ask Ron what the floor was like", "He'd have noticed. He's got boots."], ["@" + MAUREEN, "Mo", "Ask Mo what the floor was like", "She runs it. That's the perfect cover."], ["@" + NEIL, "Neil", "Ask Neil what the floor was like", "He's on his third cup. He's got a cookie he isn't eating."]]


static func steps(s_: Story) -> Array: return TookToo.new(s_)._steps()
static func medal(id: String) -> bool: return id == "tookme" and int(G.cases.get("tookme", 0)) == -1
static func play(which: String) -> Mini: return {"quoits": Quoits, "reverse": Reverse}[which].new()


static func place(key: String, p: Place) -> void:
	if key != ROOM: return
	p.size_up(ROOM, 17, 19, Color("4a5a44"), 6)
	p.sky = true
	p.glow = 0.4
	p.ground(0, 13, 17, 6, Color("8a8880"), 14)
	p.house(ROOM, 2, 2, 13, 10, {"roof": "none", "c": "8a5a44", "p": 4})
	p.room(ROOM, "The reading annex", 2, 2, 13, 10, Color("9a7a58"), 1, Color("c8c0a4"), 8)
	p.door(8, 12, 0, {"id": "tt_door", "name": "The annex", "c": "3a5a4a"})
	p.window(4, 12, 0, 2)
	p.window(12, 12, 0, 2)
	p.spots = {"door": Vector3(8.5, 0, 10.8), "circle": Vector3(8.5, 0, 8.6), "step": Vector3(8.5, 0, 14.2)}
	for i in 5:
		var a := TAU * i / 5.0 + PI / 2
		p.put("chair", 8.5 + cos(a) * 2.2, 6.4 + sin(a) * 1.9, rad_to_deg(atan2(-cos(a), -sin(a))), {}, Places.u("tt_chair", "The fifth chair", "", {"reach": 1.7}) if i == 0 else {"id": "tt_c%d" % i})
	p.put("rug", 8.5, 6.4, 0, {"w": 3.4, "d": 2.8, "c": "7a3a4a"}, {"free": true})
	p.put("blackboard", 8.5, 2.08, 0, {"w": 3.6}, Places.u("tt_board", "The blackboard", "\"TODAY: SHARING.\" Under it, rubbed out, \"TODAY: WHO TOOK THE GOOD SCISSORS.\"", {"reach": 1.9}))
	p.put("tt_table", 13.2, 4.6, 270, {}, Places.u("tt_cake", "The cake", "Lemon. There's five slices gone, and there's four of them.", {"reach": 1.9}))
	p.put("coatrack", 4.0, 3.0, 0)
	p.put("plant", 14.2, 10.8)
	p.put("tt_poster", 3.4, 2.1, 0, {}, Places.u("tt_poster", "The poster", "\"HAVE YOU BEEN TAKEN? So have we. Tuesdays.\" The T's a little saucer. That's quite GOOD, actually.", {"reach": 1.7}))
	for q: Array in [[8.5, 6.4, "ffe8c8", 1.3], [13, 5, "fff0d8", 0.7]]: p.put("tube", q[0], q[1], 0, {"lc": q[2], "e": q[3]}, {"free": true})
	p.put("bench", 11.4, 14.4, 0)
	p.put("lamppost", 3.6, 15.0, 0)
	p.put("tree", 1.0, 16.6, 0, {"n": 2})


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match kind:
		"tt_table":
			m.size = Vector3(2.4, 1.0, 0.9)
			m.box(Vector3(0, 0.76, 0), Vector3(2.4, 0.05, 0.9), Color("e8e4d8"))
			for x: float in [-1.05, 1.05]: for z: float in [-0.35, 0.35]: m.bar(Vector3(x, 0, z), Vector3(x, 0.75, z), 0.03, Color("8a9096"))
			m.cyl(Vector3(-0.75, 0.79, 0), 0.19, 0.19, 0.5, Color("b8bec4"), 0, 0.05, 16).cyl(Vector3(-0.75, 1.29, 0), 0.2, 0.05, 0.1, Color("8a9096"), 0, 0, 16).ball(Vector3(-0.75, 0.9, 0.2), Vector3(0.035, 0.05, 0.05), Color("202024"))
			m.cyl(Vector3(0.15, 0.79, 0), 0.3, 0.3, 0.02, Color("f4f4f0"), 0, 0, 20).cyl(Vector3(0.15, 0.81, 0), 0.24, 0.24, 0.17, Color("f0d868"), 0, 0.05, 20).cyl(Vector3(0.15, 0.98, 0), 0.25, 0.23, 0.04, Color("fffae0"), 0, 0.05, 20).box(Vector3(0.3, 0.9, 0.17), Vector3(0.24, 0.24, 0.2), Color("e8e4d8"))
			for i in 4: m.cyl(Vector3(0.65 + (i % 2) * 0.2, 0.79, -0.15 + (i / 2) * 0.24), 0.05, 0.065, 0.1, [Color("d86a5a"), Color("5a8ab0"), Color("f0ece0"), Color("6aa06a")][i], 0, 0, 10)
		"tt_poster":
			m.size = Vector3(0, 0, 0)
			m.box(Vector3(0, 1.5, 0.02), Vector3(0.9, 1.15, 0.02), Color("fff4d0")).say(Vector3(0, 1.82, 0.035), Vector3.ZERO, "HAVE YOU\nBEEN TAKEN?", 0.15, Color("c83a3a")).ball(Vector3(0, 1.45, 0.03), Vector3(0.26, 0.07, 0.02), Color("6a8ab0")).ball(Vector3(0, 1.51, 0.03), Vector3(0.12, 0.09, 0.02), Color("a8d0e0")).say(Vector3(0, 1.18, 0.035), Vector3.ZERO, "TUESDAYS\n(CAKE)", 0.12, Color("2a3a5a"))
		"tt_truck": # the back of a lot of truck
			m.size = Vector3(2.0, 2.4, 4.4)
			m.box(Vector3(0, 0.55, 0), Vector3(1.8, 0.25, 4.3), Color("2a2a30")).box(Vector3(0, 1.5, -0.6), Vector3(1.9, 1.7, 3.0), Color("e8e4dc")).box(Vector3(0, 1.2, 1.6), Vector3(1.8, 1.2, 1.1), Color("b83a2a")).box(Vector3(0, 1.45, 2.16), Vector3(1.5, 0.5, 0.03), Color("a8d0e0"), 0, 0.2)
			for x: float in [-0.9, 0.9]:
				for z: float in [-1.5, 0.0, 1.5]: m.at(Vector3(x, 0.4, z), Vector3(0, 0, 90)).cyl(Vector3(0, -0.11, 0), 0.4, 0.4, 0.22, Color("18181c"), 0, 0, 14).at()
				m.box(Vector3(x * 0.8, 0.75, -2.17), Vector3(0.22, 0.14, 0.04), Color("ff4a3a"), 0, 1.6)
			for side: float in [-0.96, 0.96]: m.say(Vector3(side, 1.6, -0.6), Vector3(0, 90 if side > 0 else -90, 0), "RON'S PICKLES\nBIG ONES", 0.36, Color("3a7a3a"))
		"tt_blank": # a bit he hasn't thought of yet
			m.size = Vector3(0.6, 1.6, 0.6)
			m.say(Vector3(0, 1.3, 0), Vector3(0, 45, 0), "?", 1.5, Color("ffe08a"))
		"tt_robot": # as described by somebody who's seen one film
			m.size = Vector3(1.0, 2.2, 0.8)
			m.box(Vector3(0, 1.05, 0), Vector3(0.9, 0.95, 0.6), Color("a8b0b8")).box(Vector3(0, 1.8, 0), Vector3(0.6, 0.45, 0.5), Color("a8b0b8")).box(Vector3(0, 1.1, 0.31), Vector3(0.5, 0.4, 0.02), Color("2a3038"))
			for x: float in [-0.16, 0.16]: m.ball(Vector3(x, 1.84, 0.26), Vector3(0.08, 0.08, 0.05), Color("ff3a2a"), 0, 2.0).box(Vector3(x * 1.5, 0.3, 0), Vector3(0.24, 0.6, 0.3), Color("8a929a")).bar(Vector3(x * 3.0, 1.35, 0), Vector3(x * 4.4, 1.0, 0.45), 0.08, Color("8a929a"))
			m.bar(Vector3(0, 2.0, 0), Vector3(0, 2.35, 0), 0.02, Color("8a929a")).ball(Vector3(0, 2.38, 0), Vector3(0.06, 0.06, 0.06), Color("ffd04a"), 0, 1.5)
		"tt_lasers":
			m.size = Vector3(0, 0, 0)
			for i in 9: m.bar(Vector3(-1.4 + i * 0.35, 0.02, -0.5 + (i % 3) * 0.4), Vector3(1.2 - i * 0.3, 2.9, 0.5 - (i % 2) * 0.8), 0.025, [Color("ff3a4a"), Color("4aff7a"), Color("ff3aff")][i % 3], 0, 3.0)
			m.light(Vector3(0, 1.4, 0), Color("ff6a8a"), 1.6, 5.0)
		_: return false
	return true


# ================================================================ the annex

func _circle(who := [PRIS, RON, NEIL, MAUREEN], pose := "sit") -> void:
	for n: String in g.place.folk.keys(): g.place.drop(n)
	var seats := {PRIS: 1, RON: 2, MAUREEN: 3, NEIL: 4}
	for n: String in who:
		var a := TAU * float(seats[n]) / 5.0 + PI / 2
		_put(n, 8.5 + cos(a) * 2.2, 6.4 + sin(a) * 1.9 + 0.02, rad_to_deg(atan2(-cos(a), -sin(a))), pose)


func _sit() -> void:
	g.norb.position = Vector3(8.5, 0, 8.3)
	g.norb.turn(PI, true)
	g.norb.pose = "sit"


func _next(list: Array) -> String: return Suspect.next_of(list)


func _others() -> Dictionary:
	return {"tt_chair": func() -> void: g.bark("That's my chair. It's been my chair for six years. Nobody said.")}


func _steps() -> Array:
	var on_who := {}
	for q: Array in TELL: on_who[q[0]] = _floor.bind(q)
	on_who["tt_board"] = _accuse
	return [
	{"id": "tt_meet", "aside": true, "no_cases": true, "place": ROOM, "spot": "door", "turn": 180.0, "hour": 19.0, "title": ["THE READING ANNEX. TUESDAY.", "They Took Me Too"], "goal": "Take the fifth chair", "sub": "It's a circle. You can't sit at the back of a circle. I've been around it twice.", "at": "tt_chair", "need": ["tt_sat"], "verbs": {"tt_chair": "Sit down"},
		"cast": func() -> void: _circle(),
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.0)
			await g.wait(1.0)
			await say(MAUREEN, "Come in, love, come in! We don't bite. That was somebody else's story.")
			g.hush()
			g.loose(),
		"on": {"tt_chair": _meet, "@" + PRIS: func() -> void: await talk([[PRIS, "Sit by me, dear. I've got mints."]]), "@" + RON: func() -> void: await talk([[RON, "Evening."]]), "@" + NEIL: func() -> void: await talk([[NEIL, "Hello. I'm Neil. I've been taken. By aliens."], ["Norb", "...Right. That's what it's for."], [NEIL, "Yes."]]), "@" + MAUREEN: func() -> void: await talk([[MAUREEN, "Take a chair! Well. Take THE chair."]])}},

	{"id": "tt_pearl", "hero": PRIS, "aside": true, "no_cases": true, "place": "ship", "spot": "corridor", "turn": 0.0, "hour": 14.0, "title": ["WHAT PEARL REMEMBERS", "A Lovely Break"], "goal": "Hand in your towel", "sub": "Fourth trip. You get to know the staff.", "goals": [["tt_p_towel", "Hand in your towel", "To the nice young man with the lanyard. He's in the corridor.", "@Plorb"], ["tt_p_book", "Sign the guest book", "It's a clipboard. They're not very good at stationery.", "tt_book"], ["tt_p_quoits", "Play a round of ring toss", "He says it's not on the schedule. He says that every time.", "tt_ring"]],
		"need": ["tt_p_towel", "tt_p_book", "tt_p_quoits"], "at": func() -> String: return _next([["tt_p_towel", "", "", "@Plorb"], ["tt_p_book", "", "", "tt_book"], ["tt_p_quoits", "", "", "tt_ring"]]),
		"cast": _cruise, "verbs": {"tt_book": "Sign the guest book", "tt_ring": "Deck ring toss"},
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await say(PRIS, "I'd just gotten the laundry in. There was a bright light, and a sort of tug, and I thought, \"Oh, GOOD.\"")
			g.hush()
			g.loose(),
		"on": {"@Plorb": _towel, "@Guard": func() -> void: await talk([[PRIS, "Is it warm enough for you, dear? In just the belt?"], ["Guard", "YOU ARE SUPPOSED TO BE IN A CELL."], [PRIS, "I asked for a window."], ["Guard", "...I WILL ASK."]]), "tt_book": _book, "tt_ring": _quoits}},

	{"id": "tt_ron", "hero": RON, "aside": true, "no_cases": true, "place": "ship", "spot": "transit", "turn": 180.0, "hour": 2.0, "title": ["WHAT BIG RON REMEMBERS", "Eleven Tons Of Pickles"], "goal": "Ask what's going on", "sub": "I was on Route 9. Then I was on nothing.", "goals": [["tt_r_ask", "Ask what's going on", "There's a fella with four arms and a clipboard.", "@Guard"], ["tt_r_out", "Back her out", "There's one way out. It's behind me. It's always behind me.", "tt_truck"]], "need": ["tt_r_ask", "tt_r_out"], "at": func() -> String: return "tt_truck" if G.did("tt_r_ask") else "@Guard",
		"cast": _bay, "verbs": {"tt_truck": "Back her out"},
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await say(RON, "Two in the morning. I look down, and there's no road. I thought, \"Ron, you've dropped off.\" But the radio was still on.")
			g.hush()
			g.loose(),
		"on": {"@Guard": _brakelight, "tt_truck": _back_out}},

	{"id": "tt_neil", "hero": NEIL, "aside": true, "no_cases": true, "place": "ship", "spot": "corridor", "turn": 90.0, "hour": 3.0, "title": ["WHAT NEIL REMEMBERS", "Definitely Aliens"], "goal": "Remember what happened next", "sub": "Along the corridor. It'll come to me. It was definitely aliens.", "at": _next_blank, "need": ["tt_n3"], "cast": _invent, "verbs": {"tt_blank0": "Remember", "tt_blank1": "Remember", "tt_blank2": "Remember"},
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await say(NEIL, "It was dark. And... stormy? It was on a ship. A space one. And I was there.")
			await say(RON, "What sort of ship, Neil?")
			await say(NEIL, "...Long.")
			g.hush()
			g.loose(),
		"on": {"tt_blank0": _made_up.bind(0), "tt_blank1": _made_up.bind(1), "tt_blank2": _made_up.bind(2)}},

	{"id": "tt_who", "aside": true, "no_cases": true, "place": ROOM, "spot": "circle", "turn": 180.0, "hour": 20.0, "goal": TELL[0][2], "sub": TELL[0][3], "goals": TELL.map(func(q: Array) -> Array: return ["tt_f_" + q[1], q[2], q[3], q[0]]) + [["tt_named", "Name the one who's making it up", "Up at the blackboard. That's where you NAME people.", "tt_board"]],
		"need": ["tt_named"], "at": func() -> String:
			for q: Array in TELL: if not G.did("tt_f_" + q[1]): return q[0]
			return "tt_board",
		"cast": func() -> void: _circle(), "verbs": {"tt_board": "Name them"},
		"run": func() -> void:
			g.norb.pose = "stand"
			g.lock()
			g.ui.fade(0.0, 0.8)
			await say(MAUREEN, "Thank you, Neil. That was very... there was a lot of it. Shall we break for coffee?")
			await say("Norb", "Somebody's put a note under my cup.")
			await say("Norb", "\"ONE OF US IS MAKING IT UP.\"")
			await say("Norb", "I KNEW it. I don't know who. I've been taken four times. I know that ship. I know what they'd all have seen.")
			await say("Norb", "They'd have seen the floor.")
			g.hush()
			g.loose(),
		"on": on_who},

	{"id": "tt_step", "aside": true, "no_cases": true, "place": ROOM, "back": "circle", "hour": 20.6, "goal": "Go after him", "sub": "He's outside. He's left his coat.", "at": "@" + NEIL, "need": ["tt_talked"], "cast": func() -> void:
			_circle([PRIS, RON, MAUREEN])
			_put(NEIL, 11.4, 14.42, 0, "sit"),
		"on": {"@" + NEIL: _outside, "@" + PRIS: func() -> void: await talk([[PRIS, "Take him a slice, dear."]]), "@" + RON: func() -> void: await talk([[RON, "Go easy. He's not a big fella."]]), "@" + MAUREEN: func() -> void: await talk([[MAUREEN, "Six years I've done this. I buy forty. We eat nine. Tonight there's a crumb."]])}},

	{"id": "tt_end", "aside": true, "no_cases": true, "place": ROOM, "spot": "circle", "turn": 180.0, "hour": 21.0, "need": ["tt_took"], "cast": func() -> void: _circle(), "run": _ending,
		"after": func() -> void:
			g.lock()
			await g.ui.fade(1.0, 1.0)
			if not g.robot: await g.ui.title("THEY TOOK ME TOO", "Tuesdays. There's Cake.", 2.8)
			g.norb.pose = "stand"
			g.loose()
			s.come_back()}]


func _meet() -> void:
	g.lock()
	_sit()
	g.place.enter(g.norb.position)
	g.stage.want_zoom = 7.5
	await talk([[MAUREEN, "Right! I'm Mo. I was taken in 1994, for four minutes. They gave me a leaflet, and put me back."], [PRIS, "Pearl. I've been fourteen times. You get a better cabin, if you go in the spring."], [RON, "Ron. One time. Me and six tons of pickles."], [NEIL, "Neil. I was also taken. There were lasers."],
		[MAUREEN, "And who are you, love?"], ["Norb", "..."], ["Norb", "I've never said this in a ROOM before."]])
	var i := await pick("tt_hello", ["\"I'm Norb. They took me. FOUR times.\"", "\"I'm not saying anything. You could be anybody.\"", "\"Is that lemon?\""])
	await talk([[[MAUREEN, "Hello, Norb."], [RON, "Hello, Norb."], [PRIS, "Hello, dear."], ["Norb", "...You're not going to laugh?"], [MAUREEN, "Were we meant to? Was there a funny bit?"]], [[RON, "Fair."], [MAUREEN, "That's how I did my first six months, love. I came as \"a friend\"."]], [[PRIS, "It IS lemon."], ["Norb", "They took me. They took me four times."], [PRIS, "I know, dear. You've got the look. Have the end piece."]]][i])
	await talk([[MAUREEN, "We go around the circle. Everybody tells one. Nobody says \"well, actually\". It's the only rule."], ["Norb", "That's a very SPECIFIC rule."], [MAUREEN, "Ms. Quill said you might come."], [MAUREEN, "Pearl, love? Do you want to start us off?"], [PRIS, "Ooh. Well. It was a Thursday..."]])
	await g.ui.fade(1.0, 0.7)
	g.norb.pose = "stand"
	g.loose()
	s.done("tt_sat")


# ================================================================ Pearl

func _clear(open: Array) -> void:
	for n: String in g.place.folk.keys(): g.place.drop(n)
	s._ship_doors(open)


func _cruise() -> void:
	if G.place != "ship": return
	_clear(["wait_door", "cafe_door"])
	_put("Plorb", 24.6, 13.2, 270)
	_put("Guard", 36.4, 13.4, 270)
	if not g.place.things.has("tt_book"):
		g.place.put("stool", 18.6, 9.4, 0, {}, Places.u("tt_book", "The guest book", "", {"reach": 1.6}))
		g.place.put("stool", 31.0, 14.4, 0, {}, Places.u("tt_ring", "Quoits", "", {"reach": 1.7}))
		g.place._mark_paths()


func _towel() -> void:
	if G.did("tt_p_towel"):
		await talk([["Plorb", "Please go back to your cell, Pearl."], [PRIS, "After the ring toss, dear."]])
		return
	await talk([[PRIS, "Here you are, Plorb. I've folded it."], ["Plorb", "This is not a towel. This is the sheet from the examination table."], [PRIS, "It's very absorbent."], ["Plorb", "Pearl. You are our captive. We have talked about this."], [PRIS, "I know, dear. And is it the fish tonight?"],
		["Plorb", "..."], ["Plorb", "It is the fish."], [PRIS, "Lovely. I'll be down at seven."]])
	Sound.play("item")
	s.done("tt_p_towel")


func _book() -> void:
	if G.did("tt_p_book"):
		g.bark("I've signed it. I've put a little sun.")
		return
	await talk([[PRIS, "\"NAME OF SPECIMEN.\" Pearl. \"REASON FOR VISIT.\""]])
	var i := await pick("tt_book", ["\"Sunshine.\"", "\"My sister recommended it.\"", "\"To get away from my sister.\""])
	await talk([[PRIS, ["There isn't any. But it's a nice idea to give them.", "She didn't. She said I'd been drinking. But it reads well.", "I'll put a smiley. So they know I'm only half joking."][i]], [PRIS, "\"COMPLAINTS.\" The mints ran out on Wednesday. I won't make a fuss. I'll just underline it."]])
	Sound.play("stamp")
	s.done("tt_p_book")


func _quoits() -> void:
	if G.did("tt_p_quoits"):
		g.bark("He's gone for a nap. He's got a ring on one of his eyes. He says it's fine.")
		return
	await talk([[PRIS, "Now. I've brought my own rings. Who's going to be the post?"], ["Plorb", "No. Pearl. No. Not again."], [PRIS, "Stand up straight, dear. Both eyes."]])
	var sc := await g.play(Quoits.new())
	await talk([["Plorb", "That was all of them. How was that ALL of them?" if sc > 0.75 else "One of those went down my lanyard."], [PRIS, "And you didn't blink once! You're getting so good."], ["Plorb", "..."], ["Plorb", "Same time in the spring?"], [PRIS, "I'll bring fudge."]])
	s.done("tt_p_quoits")


# ================================================================ Ron

func _bay() -> void:
	if G.place != "ship": return
	_clear([])
	if not g.place.things.has("tt_truck"):
		g.place.put("tt_truck", 30.4, 30.4, 90, {}, Places.u("tt_truck", "My truck", "", {"reach": 3.0}))
		g.place._mark_paths()
	_put("Guard", 25.4, 31.4, 60, "arms")


func _brakelight() -> void:
	if G.did("tt_r_ask"):
		await talk([["Guard", "YOUR LEFT. MY LEFT. ONE OF THE LEFTS."]])
		return
	await talk([[RON, "Evening."], ["Guard", "DO YOU KNOW WHY WE STOPPED YOU."], [RON, "Because I'm the only living witness?"], ["Guard", "YOUR BRAKE LIGHT IS OUT."], [RON, "..."], [RON, "Which one?"], ["Guard", "THE LEFT."], [RON, "I've been meaning to get to that."],
		["Guard", "IT IS DANGEROUS. WE COULD SEE YOU FROM SPACE. BUT ONLY HALF OF YOU."], [null, "clunk"], ["Guard", "WE HAVE FIXED IT."], [RON, "What do I owe you?"], ["Guard", "WHAT DO YOU HAVE."], [RON, "Pickles."], ["Guard", "..."], ["Guard", "HOW BIG."], [RON, "It's on the side of the truck, fella."]])
	Sound.play("ding")
	s.done("tt_r_ask")


func _back_out() -> void:
	if not G.did("tt_r_ask"):
		g.bark("I'm not going anywhere till I know who I'm waving at.")
		return
	await talk([["Guard", "YOU WILL HAVE TO REVERSE. THE RAMP IS BEHIND YOU."], [RON, "In THIS?"], ["Guard", "I WILL GUIDE YOU. I HAVE FOUR ARMS."], [RON, "That's not going to help as much as you think."]])
	var sc := await g.play(Reverse.new())
	await talk([["Guard", "THAT WAS BEAUTIFUL. I HAVE SOMETHING IN MY EYE." if sc > 0.7 else "THAT WAS THE CAPTAIN'S. HE DID NOT LIKE THAT ONE. IT IS FINE."], [RON, "They put me down on Route 9, half a mile further on. I made up the time."], [RON, "Six people I've told that to. They all ask about the aliens. I had to back that rig up nine miles in the dark, and not one of them's said \"well done\"."]])
	s.done("tt_r_out")


# ================================================================ Neil

const BLANKS := [[17.0, 13.4], [27.0, 13.4], [38.0, 13.4]]


func _next_blank() -> String:
	for i in 3: if not G.did("tt_n%d" % (i + 1)): return "tt_blank%d" % i
	return ""


func _invent() -> void:
	if G.place != "ship": return
	_clear([])
	g.stage.glitch = 0.12
	for i in 3:
		var id := "tt_blank%d" % i
		if G.did("tt_n%d" % (i + 1)) or G.did("tt_n%d" % i) != (i > 0) and i > 0 or g.place.things.has(id): continue
		g.place.put("tt_blank", BLANKS[i][0], BLANKS[i][1], 0, {}, Places.u(id, "Something", "", {"reach": 1.8, "free": true}))


func _made_up(i: int) -> void:
	var id := "tt_blank%d" % i
	if not g.place.things.has(id): return
	g.lock()
	var asks: Array = [["\"There was a robot.\"", "\"There were NINE LASERS.\"", "\"It was my old boss.\""], ["\"It said, 'TAKE ME TO YOUR LEADER.'\"", "\"It said, 'WE COME IN PIECES.'\"", "\"It just said, 'Neil.'\""], ["\"I fought them off.\"", "\"I hid, and then I was home.\"", "\"They... let me go. They always let me go.\""]]
	await say(NEIL, ["And then I turned the corner. And right in front of me...", "And it looked at me. And it opened its... mouth? And it said...", "So I knew I had to get out. And what I did was..."][i])
	var c := await pick("tt_neil%d" % i, asks[i])
	Sound.play("whoosh")
	g.stage.shake = 0.3
	g.place.remove(id)
	var at := Vector3(BLANKS[i][0] + 1.8, 0, BLANKS[i][1] - 0.3)
	if i == 0:
		if c == 0: g.place.put("tt_robot", at.x, at.z, 270, {}, {"id": "tt_thing", "free": true})
		elif c == 1: g.place.put("tt_lasers", at.x, at.z, 0, {}, {"id": "tt_thing", "free": true})
		else: _put("Agent", at.x, at.z, 270, "arms")
	elif i == 1:
		g.stage.glitch = 0.25
		for k in 3: g.place.put("tt_lasers" if k == 1 else "tt_robot", at.x + k * 1.4, at.z - 0.4 + (k % 2) * 0.8, 270, {}, {"id": "tt_more%d" % k, "free": true})
	await g.wait(0.6)
	var then: Array = [
		[[[PRIS, "Ooh. We never had a robot."], [NEIL, "It was a DIFFERENT ship."]], [[RON, "Nine?"], [NEIL, "Ten."]], [[MAUREEN, "Your boss, love? From the carpet warehouse?"], [NEIL, "It was an alien that LOOKED like him. It had his... it had his sigh."]]],
		[[[RON, "Who did you say?"], [NEIL, "I said I'd have to look it up."]], [[NEIL, "I don't think it had thought it through."], [PRIS, "They don't always, dear."]], [[NEIL, "Nobody'd said it in a while. So I went with it."], [MAUREEN, "..."], [MAUREEN, "Go on, love."]]],
		[[[NEIL, "With a... chair. I've got a bad shoulder, so I used the other one."], [RON, "The other chair?"], [NEIL, "...Yes."]], [[NEIL, "In a closet. I'm good at it. You'd be surprised how long before anybody looks."]], [[NEIL, "They said there'd been a restructure."], [MAUREEN, "The ALIENS did?"], [NEIL, "..."], [NEIL, "With lasers."]]]]
	await talk(then[i][c])
	g.loose()
	G.flags["tt_n%d" % (i + 1)] = true
	if i < 2:
		_invent()
		s._check()
		return
	g.lock()
	await say(NEIL, "And then I woke up, and it was Tuesday. And I came here.")
	g.hush()
	await g.ui.fade(1.0, 0.8)
	g.stage.glitch = 0.0
	g.loose()
	s._check()


# ================================================================ who?

func _floor(q: Array) -> void:
	var flag: String = "tt_f_" + q[1]
	if G.did(flag):
		g.bark("I've got their floor. I've written it down.")
		return
	await talk({
		PRIS: [["Norb", "The waiting room. On the ship. What was the FLOOR like?"], [PRIS, "Carpet, dear! Wall to wall. A sort of plum. I took my shoes off."], ["Norb", "...It IS plum."]],
		RON: [["Norb", "Did you see the waiting room? What was the floor like?"], [RON, "They sat me in there, while the bulb went in. Carpet. Good stuff. I wiped my boots. The fella with the arms said nobody ever does."]],
		"Mo": [["Norb", "The waiting room. What was the floor like?"], [MAUREEN, "It's all I remember, love. Four minutes, and I never looked up. There was a little burn, by the door, in the shape of a boot."], ["Norb", "...I DID that one."]],
		NEIL: [["Norb", "What was the floor like, Neil? In the waiting room?"], [NEIL, "The floor? It was... metal. Cold. Cold metal. With a sort of a... grille. And steam."], ["Norb", "Steam."], [NEIL, "Coming up. Through the grille."], [NEIL, "Would you like my cookie?"]]}[q[0].substr(1)])
	Sound.play("clue", -6.0)
	s.done(flag)


func _accuse() -> void:
	for q: Array in TELL:
		if not G.did("tt_f_" + q[1]):
			g.bark("Not yet. I don't have everybody's floor.")
			return
	g.lock()
	await say("Norb", "Ladies. Gentlemen. One of you has never been on that ship.")
	var i := -1
	while i != 3:
		i = await g.ask(["It's Pearl.", "It's Ron.", "It's Mo.", "It's Neil."])
		if i == 3: break
		await talk([[[PRIS, "Me, dear? I've got a loyalty card."], [null, "item"], ["Norb", "...It's got ten STAMPS on it."]], [[RON, "I've got a photo. Me and the fella. He's got one of the big ones."], ["Norb", "That's... that's a very nice photo."]], [[MAUREEN, "I've still got the leaflet, love. \"SORRY FOR ANY INCONVENIENCE.\""], ["Norb", "I've got the same leaflet."]]][i])
		g.lock()
		await say("Norb", "All right. Not them. Who had the wrong floor?")
		g.loose()
	await talk([["Norb", "It's NEIL! There's no grille! There's no STEAM! It's CARPET! It's plum, wall to wall, and there's never been a laser in the..."], [NEIL, "..."], ["Norb", "..."], [NEIL, "No. No, that's right."], [NEIL, "Excuse me."]])
	await g.ui.fade(1.0, 0.4)
	g.place.drop(NEIL)
	Sound.play("door")
	await g.ui.fade(0.0, 0.5)
	await talk([[MAUREEN, "..."], [PRIS, "..."], [RON, "You got him, then."], ["Norb", "I GOT him. I got the..."], ["Norb", "He's left his coat."]])
	g.loose()
	s.done("tt_named")


func _outside() -> void:
	g.lock()
	g.norb.position = Vector3(12.5, 0, 14.42)
	g.norb.turn(0.0, true)
	g.norb.pose = "sit"
	g.place.enter(g.norb.position)
	g.stage.want_zoom = 6.8
	await talk([["Norb", "You left your coat."], [NEIL, "Thank you."], ["Norb", "..."], ["Norb", "WHY, though? Who'd make up being taken? People cross the road."],
		[NEIL, "I'd moved here in the March. I didn't know anybody. I'd been twenty two years at the carpet warehouse, and they gave me a clock. And it was somebody else's name on the clock."], [NEIL, "And I was in the library, for the heating. And there was this poster. \"HAVE YOU BEEN TAKEN?\""], [NEIL, "And I thought, \"...For GRANTED. Yes. I have.\""], ["Norb", "..."],
		[NEIL, "So I came along. And everybody was very kind. And there was cake. And then Ron said about the beam."], [NEIL, "And by then I'd had the cake."], ["Norb", "How long ago was that?"], [NEIL, "Six years."],
		["Norb", "You worked at a CARPET warehouse. And you said the floor was metal."], [NEIL, "I know. I thought, \"Don't say carpet, Neil. You always talk about carpet.\""], ["Norb", "...The note. Under my cup. That's YOUR writing."], [NEIL, "I'm no good at saying things. I thought, if somebody clever came, they could say it for me."]])
	var i := await pick("tt_neil", ["\"You can have one of mine.\"", "\"Come back in. Say it like you just said it to me.\"", "\"I made up a girlfriend once. She was from Canada.\""])
	await talk([[["Norb", "I've had four. I don't need them all. You can have the second one. It's mostly trust falls."], [NEIL, "I couldn't."], ["Norb", "It's got a sandwich in it."], [NEIL, "..."], [NEIL, "Nobody's ever offered me HALF of something. But I think I'd better just be Neil."]], [[NEIL, "They'll want the chair back."], ["Norb", "There's always been five chairs. There was only ever four of you."], ["Norb", "I don't think they COUNT them, Neil."]], [[NEIL, "What happened?"], ["Norb", "I had to do her Christmas cards. For three years."], [NEIL, "..."], [NEIL, "Did she get any back?"], ["Norb", "Mom sent her a scarf."]]][i])
	await talk([["Norb", "Come on. It's cold. There's half a cake."], [null, "door"]])
	await g.ui.fade(1.0, 0.7)
	g.norb.pose = "stand"
	g.loose()
	s.done("tt_talked")


func _ending() -> void:
	g.lock()
	_sit()
	g.place.enter(g.norb.position)
	g.stage.want_zoom = 8.0
	g.ui.fade(0.0, 0.8)
	await g.wait(0.8)
	await talk([[NEIL, "My name's Neil. I haven't been taken. I've never been taken anywhere. I'd just like to come on Tuesdays."], [MAUREEN, "..."], [RON, "..."], [RON, "I don't like cake."], [MAUREEN, "RON?"], [RON, "Six years. I've been putting it in my pocket. I didn't want to say."],
		[PRIS, "Well, if we're all doing it. I honestly thought it was a CRUISE, dear. Till about the seventh one."], [MAUREEN, "Mine was four minutes. In 1994. I've run this group ever since, on four minutes."], [MAUREEN, "I looked at the floor. The most amazing thing that ever happened to anybody, and I looked at the floor."],
		["Norb", "It's a really good floor, Mo."], [MAUREEN, "...It is, isn't it?"], [MAUREEN, "Hello, Neil."], [RON, "Hello, Neil."], [PRIS, "Hello, dear."], ["Norb", "Hello, Neil."], [NEIL, "..."], [NEIL, "Hello."]])
	g.stage.shake = 0.5
	Sound.play("hum")
	g._hover(Vector3(8.5, 8.0, 5.0))
	await g.wait(1.4)
	await talk([[RON, "Whose is that?"], [PRIS, "It's not mine. I'm the spring."], ["Norb", "It's not mine. I'd have been PATTED DOWN by now."], ["Loudspeaker", "GOOD EVENING. WE HAVE A SPACE. IS THERE A... NEIL?"], [NEIL, "..."], [NEIL, "They said my name."], [MAUREEN, "Well, go ON, love!"], ["Norb", "Neil! Look at the FLOOR!"]])

	var n: Person = g.place.folk[NEIL]
	n.pose = "cheer"
	Sound.play("abduct")
	await g.ui.fade(0.0, 0.1)
	var tw := g.create_tween()
	tw.tween_property(n, "position", n.position + Vector3(0, 7.0, 0), 2.6 if not g.robot else 0.1).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await tw.finished
	g.place.drop(NEIL)
	g._hover(Vector3.INF)
	await g.wait(0.6)
	await talk([[NEIL, "(...IT'S CAAAAARPET!...)"], [PRIS, "Aah. Bless him."], [RON, "Does anybody want his cake?"], ["Norb", "Save it for him. He'll be back by nine. ...He'll have been told about the TRUST falls."]])
	g.loose()
	s.done.call_deferred("tt_took")


# ================================================================ small games

class Quoits extends Mini:
	## Six rings, one very patient alien. Stop the aim, then stop the throw.
	var rings: Array = [] # [x, y, landed on what: 0 floor, 1 and 2 eyes, 3 the lanyard]
	var fly := -1.0
	var aim := 0.0
	var power := 0.0
	var phase := 0
	var hit := 0
	var said := "\"Hold still, dear.\""
	var from := Vector2.ZERO
	var to := Vector2.ZERO
	var what := 0

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func eye(k: int) -> Vector2: # they do wander
		var sway := sin(t * (1.1 + k * 0.35) + k * 2.0) * Settings.by(34.0, 52.0)
		return Vector2(420 + (-62 if k == 0 else 62) + sway, 116 + cos(t * 1.4 + k) * 12)

	func step(dt: float) -> void:
		if ended: return
		if fly >= 0.0:
			fly += dt * 1.7
			if fly >= 1.0:
				fly = -1.0
				what = 0
				for k in 2: if to.distance_to(eye(k)) < Settings.by(46.0, 36.0): what = k + 1
				if what == 0 and absf(to.x - 420) < 60 and to.y > 170 and to.y < 300: what = 3
				rings.append([to.x - (eye(what - 1).x if what in [1, 2] else 0.0), to.y if what == 0 else 0.0, what])
				hit += int(what in [1, 2])
				Sound.play("ding" if what in [1, 2] else "bonk", -4.0)
				said = ["\"Never mind. The carpet had it coming.\"", "\"Ooh! Right on the eye!\"", "\"That's the other one! Now you match!\"", "\"That's gone down his front. We'll not mention it.\""][what]
				phase = 0
				if rings.size() >= 6: end(clampf(0.25 + hit * 0.19, 0.25, 1.0), 1.4)
			return
		if phase == 0: aim = sin(t * Settings.by(1.7, 2.3)) * 1.0
		elif phase == 1: power = 0.5 - 0.5 * cos((t - from.x) * Settings.by(2.6, 3.5))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6 or fly >= 0.0 or not Mini.pressed(e): return
		Sound.play("tick")
		if phase == 0:
			phase = 1
			from.x = t
		else:
			to = Vector2(420 + aim * 230.0, 330.0 - power * 270.0)
			fly = 0.0
			Sound.play("whoosh", -6.0)

	var deck: Scenery
	var hoop: Scenery
	var eyes: Array[Node3D] = []
	var stalks: Array[Node3D] = []

	func _deck() -> void:
		deck = Scenery.new(self, Vector2(840, 420), 300, {"tilt": 16.0})
		deck.wall(Color("9a90b4"), 10, Color("5a4a78")).ground(Color("8a5a78"), 17)
		for i in 7:
			var at := deck.wall_at(70 + i * 118, 60, 0.03)
			deck.m.at(at, Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.42, 0.42, 0.06, Color("c8b8d8"), 0, 0, 22).cyl(Vector3(0, 0.03, 0), 0.34, 0.34, 0.06, Color("1a1a34"), 0, 0, 22).at()
			for k in 3: deck.m.ball(at + Vector3(sin(i * 4.0 + k * 2.4) * 0.2, cos(i * 3.0 + k * 1.9) * 0.2, 0.09), Vector3.ONE * 0.02, Color.WHITE, 0, 1.5)
		deck.m.box(deck.wall_at(420, 168, 0.3), Vector3(11.4, 0.08, 0.08), Color("c8a040")) # the rail
		for i in 8: deck.m.bar(deck.wall_at(56 + i * 104, 168, 0.3), deck.wall_at(56 + i * 104, 298, 0.3), 0.03, Color("c8a040"))
		var skin := Color("a48cc4")
		var o_ := func(x: float, y: float, z: float) -> Vector3: return deck.wall_at(x, y, z)
		deck.m.bar(o_.call(420, 352, 0.6), o_.call(420, 246, 0.6), 1.1, Color("e8e0f0"), 15, 0, 22, 0.66).ball(o_.call(420, 196, 0.8), Vector3(0.72, 0.72, 0.6), skin, 0, 0, 14, 22) # him, in a shirt
		for x: float in [-1.0, 1.0]: deck.m.bar(o_.call(420 + x * 52, 252, 0.8), o_.call(420 + x * 94, 318, 0.9), 0.15, skin, 0, 0, 10, 0.12).ball(o_.call(420 + x * 95, 322, 0.9), Vector3.ONE * 0.17, skin)
		for i in 7: deck.m.bar(o_.call(400 + i * 5.7, 208 + sin(i / 7.0 * PI) * 6, 1.4), o_.call(405.7 + i * 5.7, 208 + sin((i + 1) / 7.0 * PI) * 6, 1.4), 0.03, Color("5a4478"))
		for x: float in [-1.0, 1.0]: deck.m.bar(o_.call(420 + x * 28, 236, 1.5), o_.call(420, 284, 1.75), 0.035, Color("e8c84a"))
		deck.m.box(o_.call(420, 296, 1.75), Vector3(0.52, 0.38, 0.04), Color("f4f0e0")).box(o_.call(420, 290, 1.78), Vector3(0.4, 0.05, 0.03), Color("a83a5a"))
		for k in 2:
			eyes.append(deck.put(Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3.ONE * 0.3, Color("f8f4e8"), 0, 0.2, 12, 18).ball(Vector3(0, 0, 0.24), Vector3(0.13, 0.13, 0.09), Color("1a1420")).done()), Vector3.ZERO))
			stalks.append(deck.put(Kit.show(Kit.Mesher.new().bar(Vector3.ZERO, Vector3(0, 1, 0), 0.1, skin, 0, 0, 10, 0.08).done()), Vector3.ZERO))

	func _draw() -> void:
		frame("DECK RING TOSS", "%s stops the aim. Again, for how hard. The eyes are worth most." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 420))
		if deck == null: _deck()
		var o_ := r.position
		for k in 2:
			var e := deck.wall_at(eye(k).x, eye(k).y, 1.0)
			var root := deck.wall_at(404 + k * 32, 156, 1.0)
			eyes[k].position = e + Vector3(0, Scenery.HIGH, 0)
			eyes[k].rotation_degrees.x = 24.0 if fly < 0.0 else -24.0
			stalks[k].position = root + Vector3(0, Scenery.HIGH, 0)
			stalks[k].rotation.z = -atan2(e.x - root.x, e.y - root.y)
			stalks[k].scale.y = root.distance_to(e)
		deck.again()
		deck.show(self, o_)
		for q: Array in rings:
			var c: Vector2 = Vector2(q[0], q[1]) if q[2] == 0 else Vector2(420, 262) if q[2] == 3 else eye(q[2] - 1) + Vector2(q[0] * 0.2, 26)
			_ring(o_ + c, 1.0)
		if fly >= 0.0: _ring(o_ + Vector2(420, 400).lerp(to, fly) - Vector2(0, sin(fly * PI) * 70), 1.5 - fly * 0.5)
		elif not ended:
			var a := o_ + Vector2(420, 404)
			draw_line(a, o_ + Vector2(420 + aim * 230.0, 250), Color(0.05, 0.05, 0.06, 0.6), 8); draw_line(a, o_ + Vector2(420 + aim * 230.0, 250), Color("fff0c0"), 4)
			if phase == 1: _ring(o_ + Vector2(420 + aim * 230.0, 330.0 - power * 270.0), 0.6, 0.6)
			_ring(a, 1.5)
		for i in 6 - rings.size(): _ring(o_ + Vector2(40 + i * 30, 392), 0.45)
		shout(o_ + Vector2(420, 27), said, 22, Color("fff0c0"), Kit.hand)

	func _ring(c: Vector2, k: float, a := 1.0) -> void:
		if hoop == null:
			var b := Kit.Mesher.new()
			for i in 24: b.bar(Vector3(cos(i * TAU / 24.0) * 0.9, 0.2, sin(i * TAU / 24.0) * 0.9), Vector3(cos((i + 1) * TAU / 24.0) * 0.9, 0.2, sin((i + 1) * TAU / 24.0) * 0.9), 0.14, Color("f4f0e0") if i % 6 == 0 else Color("e8784a"), 15, 0, 9)
			hoop = Scenery.alone(self, Kit.show(b.done()), Vector2(180, 100), {"tilt": 25.0})
		draw_set_transform(c, 0, Vector2.ONE * k * 0.5)
		hoop.stand(self, Vector2(0, 14), Rect2(), Color(1, 1, 1, a))
		draw_set_transform(Vector2.ZERO)


class Reverse extends Mini:
	## Backwards, down a ramp, out of a flying saucer. He's helping. He's got four arms, and they don't agree.
	const PARKED := [Vector3(330, 110, 46), Vector3(520, 270, 50), Vector3(200, 170, 40), Vector3(690, 320, 40)]
	var at := Vector2(740, 90)
	var face := 0.0 # which way the front points
	var turn := 0.0
	var bumps := 0
	var sore := 0.0
	var said := "\"LEFT. NO. THE OTHER ONE. THE THIRD ONE.\""
	var beep := 0.0

	func matters() -> int: return 1

	func auto() -> void:
		end(1.0)

	func step(dt: float) -> void:
		sore = maxf(0.0, sore - dt)
		if ended or t < 0.8: return
		var back := Input.is_action_pressed("g_down") or Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		var fore := Input.is_action_pressed("g_up")
		var v := -96.0 if back else 80.0 if fore else 0.0
		turn = move_toward(turn, Input.get_axis("g_left", "g_right"), dt * 3.2)
		if v == 0.0: return
		face += turn * v / 96.0 * dt * Settings.by(1.25, 1.05)
		var next := at + Vector2.RIGHT.rotated(face) * v * dt
		beep += dt
		if back and beep > 0.75:
			beep = 0.0
			Sound.play("tick", -8.0, 1.6)
		var bad := false
		for q in [next + Vector2.RIGHT.rotated(face) * 34, next - Vector2.RIGHT.rotated(face) * 34]:
			for p in PARKED: if q.distance_to(Vector2(p.x, p.y)) < p.z + 17.0: bad = true
			if q.y < 24 or q.y > 396 or q.x > 822 or q.x < 20 and absf(q.y - 340) > 52: bad = true
		if bad:
			at -= Vector2.RIGHT.rotated(face) * v * dt * 3.0
			if sore <= 0.0:
				bumps += 1
				sore = 1.0
				Sound.play("bonk")
				said = ["\"THAT WAS A CAR.\"", "\"THAT WAS ALSO A CAR.\"", "\"YOU ARE FINDING ALL OF THEM.\"", "\"THAT ONE WAS A RENTAL.\""][(bumps - 1) % 4]
			return
		at = next
		if sore <= 0.0: said = ["\"BACK. BACK. BACK.\"", "\"LEFT. NO. THE OTHER ONE. THE THIRD ONE.\"", "\"YOU ARE DOING VERY WELL. I THINK.\"", "\"WATCH OUT FOR THE CAPTAIN'S.\""][int(t / 3.0) % 4]
		if at.x < 26.0: end(clampf(1.0 - bumps * 0.12, 0.25, 1.0), 1.0)

	var lot: Scenery
	var van: Node3D
	var eye_: Node3D
	var arms: Array[Node3D] = []

	func _lot() -> void:
		lot = Scenery.new(self, Vector2(840, 420), 0, {"tilt": 64.0, "dim": 0.75})
		lot.ground(Color("6e6886"), 11, 3.0)
		lot.m.box(lot.floor_at(6, 340), Vector3(0.6, 0.06, 1.6), Color("10142a"))
		for i in 9: lot.m.box(lot.floor_at(20 + i * 100, 6), Vector3(0.6, 0.5, 0.5), Color("8a84a4"), 10).ball(lot.floor_at(20 + i * 100, 10) + Vector3(0, 0.26, 0), Vector3.ONE * 0.09, Color("6affc0"), 0, 1.5)
		for i in PARKED.size():
			var p: Vector3 = PARKED[i]
			var z := p.z / 75.0
			var c: Color = [Color("a48cc4"), Color("d8b04a"), Color("6ab0a0"), Color("c87a8a")][i]
			lot.m.cyl(lot.floor_at(p.x, p.y), z * 0.6, z, 0.16, c.darkened(0.2), 10, 0, 24).cyl(lot.floor_at(p.x, p.y) + Vector3(0, 0.16, 0), z, z * 0.5, 0.16, c, 10, 0, 24).ball(lot.floor_at(p.x, p.y) + Vector3(0, 0.3, 0), Vector3(z * 0.5, 0.26, z * 0.5), Color("c8ecf4"), 0, 0.15, 7, 16)
		var b := Kit.Mesher.new().soft(Vector3(-0.16, 0.42, 0), Vector3(1.14, 0.6, 0.52), 0.04, Color("e8e4dc")).soft(Vector3(0.58, 0.32, 0), Vector3(0.36, 0.42, 0.48), 0.06, Color("b83a2a")).box(Vector3(0.66, 0.46, 0), Vector3(0.14, 0.18, 0.4), Color("a8d0e0"))
		for x: float in [-0.5, 0.52]: for z: float in [-0.24, 0.24]: b.at(Vector3(x, 0.12, z), Vector3(90, 0, 0)).cyl(Vector3(0, -0.04, 0), 0.12, 0.12, 0.08, Color("20202a")).at()
		for z: float in [-0.18, 0.18]: b.box(Vector3(-0.74, 0.3, z), Vector3(0.05, 0.1, 0.1), Color("ff4a3a"), 0, 1.2)
		van = lot.put(Kit.show(b.done()), Vector3.ZERO)
		var him_ := Node3D.new() # he's leaning back, so that there's more to see of him
		him_.add_child(Kit.show(Kit.Mesher.new().cyl(Vector3(0, -0.4, 0), 0.2, 0.3, 0.3, Color("7aa88c")).ball(Vector3.ZERO, Vector3(0.32, 0.34, 0.26), Color("7aa88c")).box(Vector3(0, 0.02, 0.2), Vector3(0.34, 0.3, 0.16), Color("ffd84a"), 0, 0.2).done()))
		eye_ = Kit.show(Kit.Mesher.new().ball(Vector3.ZERO, Vector3.ONE * 0.19, Color("f8f4e8")).ball(Vector3(0, 0, 0.13), Vector3(0.09, 0.09, 0.08), Color("1a1420")).done())
		eye_.position = Vector3(0, 0.44, 0.06)
		him_.add_child(eye_)
		for k in 4:
			var arm := Kit.show(Kit.Mesher.new().bar(Vector3.ZERO, Vector3(0.66, 0, 0), 0.055, Color("7aa88c"), 0, 0, 7).bar(Vector3(0.66, -0.02, 0), Vector3(0.94, 0.03, 0), 0.075, Color("ff8a3a") if k % 2 else Color("3ad87a"), 0, 1.0, 7).done())
			arm.position.z = 0.12
			him_.add_child(arm)
			arms.append(arm)
		lot.put(him_, lot.floor_at(80, 214) + Vector3(0, 0.3, 0)).rotation_degrees.x = -46.0

	func _draw() -> void:
		frame("MIND THE CAPTAIN'S", "%s or down to reverse. Steering's backwards." % Controls.key("use"))
		var o_ := area.position + Vector2(20, 60)
		if lot == null: _lot()
		var here := lot.floor_at(at.x, at.y)
		van.position = here + Vector3(0, Scenery.HIGH, 0)
		van.rotation.y = -face
		eye_.rotation.y = -(at - Vector2(80, 180)).angle() + PI / 2.0
		for k in 4: arms[k].rotation.z = -([-2.6, -0.5, 2.7, 0.5][k] + sin(t * (3.0 + k) + k * 1.7) * 0.7)
		lot.again()
		lot.show(self, o_)
		for i in 4: draw_colored_polygon(PackedVector2Array([o_ + Vector2(100 - i * 22, 326), o_ + Vector2(100 - i * 22, 354), o_ + Vector2(86 - i * 22, 340)]), Color(UI.AMBER, 0.4 + 0.4 * sin(t * 5.0 + i)))
		text(o_ + Vector2(34, 282), "THE RAMP", 17, UI.AMBER, Kit.bold)
		for i in PARKED.size():
			var p: Vector3 = PARKED[i]
			var c := o_ + Vector2(p.x, p.y)
			for k in 8: draw_circle(c + Vector2.from_angle(k * TAU / 8 + t * 0.4) * p.z * 0.84 * Vector2(1.0, 0.9), 3.5, Color("fff0a0"))
			if i == 1: middle(c + Vector2(0, p.z + 22), "CAPTAIN", 20, UI.TEXT, Kit.bold)
		draw_rect(Rect2(o_ + Vector2(0, 388), Vector2(840, 32)), Color(0, 0, 0, 0.6)); middle(o_ + Vector2(420, 411), said, 20, Color("b8f0a0"), Kit.bold)


# ================================================================ a test

static func robot(g: Game) -> void:
	for m in ["quoits", "reverse"]: await g.play(play(m))
	if not g.robot: push_error("ROBOT FAILED support")

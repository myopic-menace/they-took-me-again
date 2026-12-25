class_name Suggest
extends RefCounted
## SPOILERS. The suggestion box in the square has started working. Everything anybody puts in it gets done, overnight, exactly the way it's written.

const CASES := [
	{"id": "suggest", "from": 2, "sticker": "idea", "tell": 3, "title": "Word For Word", "lead": "There's a suggestion box in the square. It's been there forty years, and nothing's ever HAPPENED. Now it's all happening. Overnight. Word for WORD.",
		"stops": [
			{"at": "sg_box", "place": "pudding", "hint": "The suggestion box is in the square, by the statue. There's a list on the side of it. Somebody's been checking things OFF.", "got": "Every suggestion gets DONE, exactly how it's written. Not how anybody MEANT it.",
				"talk": [["Norb", "\"MORE ROOM FOR PEDESTRIANS.\" Done. It's a room. It's behind the bank. It's got a LAMP in it."], ["Norb", "\"SOMEBODY SHOULD DO SOMETHING ABOUT THE PIGEON.\" Done. It's a poem. It's about the pigeon."], ["Norb", "\"The city could use a facelift.\" ...There's a question mark, and then there's a drawing of a very big JACK."],
					["Norb", "Nobody at city hall works this hard. Nobody at city hall READS."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "\"THE POLICE NEED MORE TEETH.\" That one's checked off. Go and see if the Sheriff's all right.", "got": "The police got two hundred pairs of wind up TEETH. In one night, through a locked door.",
				"talk": [["Norb", "Dale? It says here somebody gave you more TEETH."], ["Sheriff Buckley", "Two hundred pairs, son. The wind up kind. I opened the drawer, and they were all GOING."], ["Norb", "Was the station locked?"], ["Sheriff Buckley", "Locked, and I was in it. I had my feet up. They'd put a sock on the foot that didn't have one."],
					["Norb", "Did you suggest THAT?"], ["Sheriff Buckley", "I might have mentioned it. Out loud. In the square."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "\"THE DINER COULD USE A LITTLE MUSIC.\" Wanda wrote that one. She's at the Greasy Comet. I can't hear any MUSIC.", "got": "Wanda got a LITTLE music. It's an inch high. It's warm, it hums, and it's stuck on with something purple.",
				"talk": [["Norb", "Did you get your music?"], ["Wanda", "I got a little music, hon. It's right there, by the napkins."], ["Norb", "That's a jukebox. It's an INCH high."], ["Wanda", "You have to put your ear on it. It's got forty songs. It takes a crumb."], ["Norb", "Who can even make that?"], ["Wanda", "Somebody with a very good screwdriver. It's still warm. And it's stuck down with something purple."]]},
			{"at": "sg_box", "place": "pudding", "hint": "There's one way to catch him. Suggest something MYSELF. I'll have to be very, very careful how I put it.", "got": "I finally got it right. It was on my doormat, with a note. \"I HOPE THIS IS WHAT YOU SAID.\"",
				"talk": [["Norb", "He does what it SAYS. So I'll say it so well that there's only one thing it can mean."], ["Norb", "I want one tender. That's all. How hard can it BE?"]],
				"mini": "turns:suggest", "then": [["Norb", "One tender. Cooked. Warm. On my doormat. And there's a note."], ["Norb", "\"I HOPE THIS IS WHAT YOU SAID.\" It's all capitals. It's very NEAT."], ["Norb", "This isn't somebody being funny. It's somebody doing his very BEST."]]}],
		"at": "@Regular Steve", "place": "pudding", "hint": "Who takes every word exactly how it's said, writes in capitals, and glues things with something PURPLE? He's on Maple Street.", "talk": [["Regular Steve", "HELLO NORBERT. DID IT ARRIVE WARM."], ["Norb", "...Did what arrive warm, Steve?"]],
		"q": ["You're a GENIE. I get three", "City hall's got you UNDER CONTRACT", "You've been EMPTYING the box"], "right": 2,
		"wrong": ["I HAVE NO LAMP. I PUT IT IN THE ROOM FOR PEDESTRIANS.", "I WENT IN TO ASK. THEY SAID TO PUT IT IN THE BOX.", ""],
		"after": [["Regular Steve", "IT SAID \"SUGGESTIONS\". I LOOKED INSIDE, IN CASE ONE WOULD SUIT ME."], ["Regular Steve", "THERE WERE FORTY YEARS OF THEM. NOBODY HAD STARTED."], ["Norb", "You're not supposed to DO them, Steve! They go in the box!"], ["Regular Steve", "THEN WHO DOES THEM."], ["Norb", "..."], ["Norb", "Nobody. That's what the box is FOR."], ["Regular Steve", "THAT IS A VERY SAD BOX."],
			["Norb", "How'd you get into the POLICE station?"], ["Regular Steve", "ONE OF THEM SAID \"THE SHERIFF'S DOOR SHOULD ALWAYS BE OPEN\". SO NOW IT IS. I PAINTED IT TO LOOK SHUT."], ["Norb", "Is there anything in there you couldn't DO?"], ["Regular Steve", "ONE. IT SAID \"BRING BACK THE EIGHTIES\"."], ["Regular Steve", "I HAVE FOUND TWO OF THEM."]],
		"truth": "Every city's got a suggestion box. Ours is the only one that's ever WORKED, because the man who empties it doesn't know he isn't supposed to.",
		"end": "The city's painted out SUGGESTIONS, and put COMPLAINTS. Steve's been told he doesn't have to do those. He's answered every one. \"I AGREE.\"",
		"post": ["SUGGESTION BOX WORKS", "City demands to know who did that", "Forty years of suggestions have been carried out in under a week. \"We had no idea anybody was reading them,\" said a spokesman. He then suggested somebody look into it. Somebody has. It's now two inches deeper."]},
]

const FACTS := [["@Regular Steve", "You've got to be careful what you say around Steve. I told him to hang on once. He's still got a hold of the RAILING."]]


static func people(p: Place) -> void:
	if p.key != "pudding" or p.things.has("sg_box"): return
	p.put("sg_box", 91.4, 34.9, 0, {}, {"id": "sg_box", "name": "Suggestion box", "look": "\"SUGGESTIONS.\" I put one in, in 2006. It said \"BIGGER BOX\"."})


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "sg_box": return false
	m.size = Vector3(0.7, 1.3, 0.6)
	m.bar(Vector3(0, 0, 0), Vector3(0, 0.75, 0), 0.05, Color("5a4a3a"))
	m.box(Vector3(0, 0.98, 0), Vector3(0.62, 0.46, 0.4), Color("b0503a"), 1)
	m.box(Vector3(0, 1.23, 0), Vector3(0.7, 0.05, 0.48), Color("7a3426"))
	m.box(Vector3(0, 1.26, 0), Vector3(0.34, 0.015, 0.05), Color("14181c"))
	m.say(Vector3(0, 1.03, 0.21), Vector3.ZERO, "SUGGESTIONS", 0.085, Color("f4efe2"))
	m.box(Vector3(0.36, 0.92, 0.02), Vector3(0.02, 0.36, 0.28), Color("f0ead8")) # the list on the side
	return true


# ================================================================ say it so there's only one thing it can mean
class Wish extends Turns.Desk:
	## slots: [[[the words, what turned up, its picture], ...three of them], ...]. The last of each three is the one that can't go wrong.
	## The first one that can go wrong is what goes wrong. start: how it begins.
	var row := 0
	var at_: Array = []
	var bad := -1 # which one it was
	var shown := ""
	var since := 9.0
	var goes := 0
	var done := false

	func begin() -> void:
		said = o.get("ask", "")
		for s: Array in o.slots: at_.append(0)

	func auto() -> void:
		for i in at_.size(): at_[i] = 2
		drop()

	func _input(e: InputEvent) -> void:
		if ended or done or hush > 0.0: return
		var w := way(e)
		if w.y != 0: row = posmod(row + w.y, at_.size())
		elif w.x != 0: turn(w.x)
		elif e is InputEventMouseMotion:
			for i in at_.size(): if spot(i).has_point(mouse_at(e)): row = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and spot(row).has_point(mouse_at(e)): turn(1)
			else: drop()

	func turn(by: int) -> void:
		at_[row] = posmod(at_[row] + by, 3)
		if bad == row: bad = -1
		Sound.play("tick", -8.0)

	func drop() -> void:
		goes += 1
		since = 0.0
		hush = 0.8
		for i in at_.size():
			if at_[i] == 2: continue
			bad = i
			row = i
			shown = o.slots[i][at_[i]][2]
			say(o.slots[i][at_[i]][1], false)
			return
		bad = -1
		shown = "tender"
		done = true
		say(o.last)
		end(clampf(1.12 - goes * 0.06, 0.5, 1.0), 4.5)

	func step(dt: float) -> void:
		super(dt)
		since += dt

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(48, 150 + i * 58), Vector2(396, 50))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: pick, and change the words     %s: put it in the box" % [Controls.key("move"), Controls.key("use")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		paper(Rect2(area.position + Vector2(34, 66), Vector2(424, 350)))
		draw_string(Kit.bold, area.position + Vector2(50, 98), "SUGGESTIONS", HORIZONTAL_ALIGNMENT_LEFT, -1, 25, RED)
		draw_string(Kit.hand, area.position + Vector2(50, 136), o.start, HORIZONTAL_ALIGNMENT_LEFT, -1, 27, BLUE)
		for i in at_.size():
			var r := spot(i)
			paper(r, Color("f0b8a8") if i == bad else Color("fbf6e6"), i == row and not done)
			block(r.grow_individual(-44, -2, -44, -2), o.slots[i][at_[i]][0], 25, BLUE, Kit.hand, true)
			if i == row and not done:
				draw_string(Kit.bold, r.position + Vector2(12, 34), "<", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, INK)
				draw_string(Kit.bold, r.position + Vector2(r.size.x - 26, 34), ">", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, INK)
		var q := Rect2(area.position + Vector2(480, 66), Vector2(366, 350))
		paper(q, Color("dfe6ea"))
		draw_string(Kit.bold, q.position + Vector2(16, 32), "THE NEXT MORNING", HORIZONTAL_ALIGNMENT_LEFT, -1, 21, INK)
		var lawn := Rect2(q.position + Vector2(16, 46), Vector2(334, 288))
		draw_rect(lawn, Color("9cc8d8"))
		draw_rect(Rect2(lawn.position + Vector2(0, 190), Vector2(334, 98)), Color("6a9a4c"))
		draw_rect(Rect2(lawn.position + Vector2(196, 40), Vector2(138, 160)), Color("c8b088"))
		draw_rect(Rect2(lawn.position + Vector2(232, 88), Vector2(62, 112)), Color("7a3a34"))
		draw_circle(lawn.position + Vector2(284, 146), 4, Color("e8c860"))
		draw_rect(Rect2(lawn.position + Vector2(220, 204), Vector2(86, 18)), Color("8a6a42"))
		if shown != "": _came(shown, lawn, minf(1.0, since * 4.0))
		else: block(Rect2(lawn.position + Vector2(10, 60), Vector2(180, 80)), "(nothing yet)", 22, INK, Kit.hand, true)
		speaks(436)

	func _one(p: Vector2, big := 1.0, tilt := 0.0) -> void:
		var l := PackedVector2Array()
		for i in 14: l.append(p + (Vector2(cos(i * TAU / 14.0) * 25.0, sin(i * TAU / 14.0) * (9.0 + (i % 3) * 2.2)) * big).rotated(tilt))
		draw_colored_polygon(l, Color("d8943c"))
		l.append(l[0])
		draw_polyline(l, Color("8a5420"), 2)

	func _came(what: String, r: Rect2, pop: float) -> void:
		var g := r.position + Vector2(110, 236 - (1.0 - pop) * 30.0)
		match what:
			"boat":
				draw_colored_polygon(PackedVector2Array([g + Vector2(-92, -34), g + Vector2(92, -34), g + Vector2(66, 14), g + Vector2(-70, 14)]), Color("c84a3a"))
				draw_rect(Rect2(g + Vector2(-40, -78), Vector2(70, 44)), Color("f4efe2"))
				draw_circle(g + Vector2(-20, -56), 9, Color("7ab0c8"))
				draw_circle(g + Vector2(10, -56), 9, Color("7ab0c8"))
				draw_rect(Rect2(g + Vector2(-6, -108), Vector2(18, 32)), Color("e8c23a"))
			"heap":
				for i in 70:
					var y := i / 12
					_one(r.position + Vector2(18 + (i % 12) * 27 + (y % 2) * 12, 276 - y * 24), 0.8, i * 0.7)
			"hen":
				draw_circle(g + Vector2(0, -26), 38, Color("f4efe2"))
				draw_circle(g + Vector2(34, -66), 20, Color("f4efe2"))
				draw_circle(g + Vector2(34, -88), 8, Color("c83028"))
				draw_colored_polygon(PackedVector2Array([g + Vector2(52, -72), g + Vector2(70, -64), g + Vector2(52, -58)]), Color("e8a030"))
				draw_circle(g + Vector2(40, -70), 3.5, INK)
				for x: float in [-10.0, 12.0]: draw_line(g + Vector2(x, 10), g + Vector2(x, 28), Color("e8a030"), 4)
			"fire":
				for i in 5: draw_circle(g + Vector2(-34 + i * 17, -20 - absf(sin(t * 6.0 + i)) * 22), 21, Color("f07a28"))
				for i in 4: draw_circle(g + Vector2(-24 + i * 16, -12 - absf(sin(t * 7.0 + i * 2)) * 14), 13, Color("f8d048"))
				_one(g + Vector2(0, 8))
			"mayor":
				draw_rect(Rect2(g + Vector2(-26, -112), Vector2(52, 124)), Color("3a4a6a"))
				draw_circle(g + Vector2(0, -132), 24, Color("e8c4a0"))
				draw_rect(Rect2(g + Vector2(-18, -170), Vector2(36, 26)), INK)
				draw_arc(g + Vector2(0, -128), 11, 0.2, PI - 0.2, 8, INK, 3)
				_one(g + Vector2(30, -70))
			"dark":
				draw_rect(r, Color("0e1220"))
				for x: float in [120.0, 176.0]:
					draw_circle(r.position + Vector2(x, 110), 19, Color("d8f0a0"))
					draw_circle(r.position + Vector2(x, 112), 9, INK)
				_one(r.position + Vector2(148, 196), 1.9)
			"card":
				paper(Rect2(g + Vector2(-84, -96), Vector2(170, 100)))
				block(Rect2(g + Vector2(-76, -92), Vector2(154, 92)), "ARRIVING 2131", 29, RED, Kit.bold, true)
			"stack":
				for i in 26: _one(r.position + Vector2(262 + sin(i * 2.3) * 14.0, 206 - i * 7.6), 1.1, sin(i * 1.7) * 0.5)
			"tender":
				draw_circle(r.position + Vector2(262, 196), 46, Color(1, 0.95, 0.7, 0.55 + 0.2 * sin(t * 3.0)))
				_one(r.position + Vector2(262, 200), 1.3)
				for i in 3: draw_arc(r.position + Vector2(246 + i * 16, 172 - fmod(t * 14.0 + i * 5, 16.0)), 6, 0, PI, 8, Color(1, 1, 1, 0.8), 2.5)

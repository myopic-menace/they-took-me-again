class_name Suggest
extends RefCounted
## SPOILERS. The suggestion box in the square has started working. Everything anybody puts in it gets done, overnight, exactly the way it's written.

const CASES := [
	{"id": "suggest", "from": 2, "sticker": "idea", "tell": 3, "title": "Word For Word", "lead": "There's a suggestion box in the square. It's been there forty years, and nothing's ever happened. Now it's all happening. Overnight. Word for word.",
		"stops": [
			{"at": "sg_box", "place": "pudding", "hint": "The suggestion box is in the square, by the statue. There's a list on the side of it. Somebody's been checking things off.", "got": "Every suggestion gets DONE, exactly how it's written. Not how anybody meant it.",
				"talk": [["Norb", "\"MORE ROOM FOR PEDESTRIANS.\" Done. It's a room. It's behind the bank. It's got a LAMP in it."], ["Norb", "\"SOMEBODY SHOULD DO SOMETHING ABOUT THE PIGEON.\" Done. It's a poem. It's about the pigeon."], ["Norb", "\"The city could use a facelift.\" ...There's a question mark, and then there's a drawing of a very big jack."],
					["Norb", "Nobody at city hall works this hard. Nobody at city hall reads."]]},
			{"at": "@Sheriff Buckley", "place": "pudding", "hint": "\"THE POLICE NEED MORE TEETH.\" That one's checked off. Go and see if the Sheriff's all right.", "got": "The police got two hundred pairs of wind up teeth. In one night, through a locked door.",
				"talk": [["Norb", "Dale? It says here somebody gave you more teeth."], ["Sheriff Buckley", "Two hundred pairs, son. The wind up kind. I opened the drawer, and they were all going."], ["Norb", "Was the station locked?"], ["Sheriff Buckley", "Locked, and I was in it. I had my feet up. They'd put a sock on the foot that didn't have one."],
					["Norb", "Did you suggest that?"], ["Sheriff Buckley", "I might have mentioned it. Out loud. In the square."]]},
			{"at": "@Wanda", "place": "pudding", "hint": "\"THE DINER COULD USE A LITTLE MUSIC.\" Wanda wrote that one. She's at the Greasy Comet. I can't hear any music.", "got": "Wanda got a LITTLE music. It's an inch high. It's warm, it hums, and it's stuck on with something purple.",
				"talk": [["Norb", "Did you get your music?"], ["Wanda", "I got a little music, hon. It's right there, by the napkins."], ["Norb", "That's a jukebox. It's an INCH high."], ["Wanda", "You have to put your ear on it. It's got forty songs. It takes a crumb."], ["Norb", "Who can even make that?"], ["Wanda", "Somebody with a very good screwdriver. It's still warm. And it's stuck down with something purple."]]},
			{"at": "sg_box", "place": "pudding", "hint": "There's one way to catch him. Suggest something myself. I'll have to be very, very careful how I put it.", "got": "I finally got it right. It was on my doormat, with a note. \"I HOPE THIS IS WHAT YOU SAID.\"",
				"talk": [["Norb", "He does what it says. So I'll say it so well that there's only one thing it can mean."], ["Norb", "I want one tender. That's all. How hard can it be?"]],
				"mini": "turns:suggest", "then": [["Norb", "One tender. Cooked. Warm. On my doormat. And there's a note."], ["Norb", "\"I HOPE THIS IS WHAT YOU SAID.\" It's all capitals. It's very NEAT."], ["Norb", "This isn't somebody being funny. It's somebody doing his very best."]]}],
		"at": "@Regular Steve", "place": "pudding", "hint": "Who takes every word exactly how it's said, writes in capitals, and glues things with something purple? He's on Maple Street.", "talk": [["Regular Steve", "HELLO NORBERT. DID IT ARRIVE WARM."], ["Norb", "...Did what arrive warm, Steve?"]],
		"q": ["You're a genie. I get three", "City hall's got you UNDER CONTRACT", "You've been EMPTYING the box"], "right": 2,
		"wrong": ["I HAVE NO LAMP. I PUT IT IN THE ROOM FOR PEDESTRIANS.", "I WENT IN TO ASK. THEY SAID TO PUT IT IN THE BOX.", ""],
		"after": [["Regular Steve", "IT SAID \"SUGGESTIONS\". I LOOKED INSIDE, IN CASE ONE WOULD SUIT ME."], ["Regular Steve", "THERE WERE FORTY YEARS OF THEM. NOBODY HAD STARTED."], ["Norb", "You're not supposed to DO them, Steve! They go in the box!"], ["Regular Steve", "THEN WHO DOES THEM."], ["Norb", "..."], ["Norb", "Nobody. That's what the box is for."], ["Regular Steve", "THAT IS A VERY SAD BOX."],
			["Norb", "How'd you get into the POLICE station?"], ["Regular Steve", "ONE OF THEM SAID \"THE SHERIFF'S DOOR SHOULD ALWAYS BE OPEN\". SO NOW IT IS. I PAINTED IT TO LOOK SHUT."], ["Norb", "Is there anything in there you couldn't do?"], ["Regular Steve", "ONE. IT SAID \"BRING BACK THE EIGHTIES\"."], ["Regular Steve", "I HAVE FOUND TWO OF THEM."]],
		"truth": "Every city's got a suggestion box. Ours is the only one that's ever WORKED, because the man who empties it doesn't know he isn't supposed to.",
		"end": "The city's painted out SUGGESTIONS, and put complaints. Steve's been told he doesn't have to do those. He's answered every one. \"I AGREE.\"",
		"post": ["SUGGESTION BOX WORKS", "City demands to know who did that", "Forty years of suggestions have been carried out in under a week. \"We had no idea anybody was reading them,\" said a spokesman. He then suggested somebody look into it. Somebody has. It's now two inches deeper."]},
]

const FACTS := [["@Regular Steve", "You've got to be careful what you say around Steve. I told him to hang on once. He's still got a hold of the railing."]]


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

	var yard: Scenery
	var things := {}

	func _yard() -> void:
		yard = Scenery.new(self, Vector2(334, 288), 190, {"sky": Looker.sky(Color("9cc8d8")), "tilt": 15.0})
		yard.ground(Looker.ground(Color("6a9a4c")), 6, 7.0)
		for i in 5: yard.prop("tree" if i % 2 else "pine", 8 + i * 42, 160, {}, i * 70.0, 0.36)
		var at := yard.floor_at(272, 198)
		yard.m.box(at + Vector3(0, 1.5, -0.5), Vector3(2.0, 3.0, 1.0), Color("c8b088"), 9).box(at + Vector3(-0.1, 0.72, 0.02), Vector3(0.98, 1.5, 0.05), Color("f0e8d8")).box(at + Vector3(-0.1, 0.7, 0.04), Vector3(0.82, 1.42, 0.05), Color("7a3a34"), 1).ball(at + Vector3(0.18, 0.68, 0.1), Vector3.ONE * 0.05, Color("e8c860"))
		yard.m.box(at + Vector3(-0.1, 0.04, 0.34), Vector3(1.5, 0.08, 0.7), Color("a8a498"), 13).box(at + Vector3(-0.1, 0.1, 0.34), Vector3(1.1, 0.03, 0.42), Color("8a6a42"), 15)
		for i in 5: yard.m.box(yard.floor_at(262 - i * 6, 226 + i * 14) + Vector3(0, 0.02, 0), Vector3(0.9, 0.04, 0.5), Looker.ground(Color("a8a498"), 0.6), 13)
		var b := Kit.Mesher.new().bar(Vector3(-0.24, 0.16, 0), Vector3(0.24, 0.15, 0), 0.13, Color("d8983a"), 12, 0, 9, 0.1)
		for i in 9: b.ball(Vector3(-0.27 + i * 0.066, 0.2 + sin(i * 2.7) * 0.06, cos(i * 1.9) * 0.08), Vector3(0.06, 0.05, 0.06), Color("c8842e").lightened((i % 3) * 0.08), 12)
		things.tender = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 70))
		b = Kit.Mesher.new()
		for i in 5: b.soft(Vector3(0, 0.2 + i * 0.14, 0), Vector3(1.9 + i * 0.16, 0.2, 0.8 + i * 0.06), 0.09, Color("c84a3a") if i < 4 else Color("f4efe2"))
		b.box(Vector3(-0.1, 1.16, 0), Vector3(0.94, 0.62, 0.6), Color("f4efe2"), 9).box(Vector3(-0.1, 1.5, 0), Vector3(1.1, 0.08, 0.74), Color("c84a3a")).cyl(Vector3(0.05, 1.5, 0), 0.13, 0.13, 0.4, Color("e8c23a"))
		for x: float in [-0.34, 0.12]: b.at(Vector3(x, 1.2, 0.3), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.13, 0.13, 0.03, Color("7ab0c8"), 0, 0.2, 14).at()
		things.boat = Scenery.alone(self, Kit.show(b.done()), Vector2(220, 170))
		var h := Kit.prop("hen")
		h.rotation_degrees.y = 60
		h.scale = Vector3.ONE * 2.6
		var all := Node3D.new()
		all.add_child(h)
		things.hen = Scenery.alone(self, all, Vector2(160, 150))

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
		if yard == null: _yard()
		yard.show(self, lawn.position)
		if shown != "": _came(shown, lawn, minf(1.0, since * 4.0))
		else:
			draw_rect(Rect2(lawn.position + Vector2(20, 60), Vector2(160, 40)), Color(0.05, 0.05, 0.06, 0.8))
			block(Rect2(lawn.position + Vector2(20, 60), Vector2(160, 40)), "(nothing yet)", 22, UI.TEXT, Kit.hand, true)
		speaks(436)

	func _one(p: Vector2, big := 1.0, tilt := 0.0) -> void:
		draw_set_transform(p, tilt, Vector2.ONE * big)
		things.tender.stand(self, Vector2(0, 12))
		draw_set_transform(Vector2.ZERO)

	func _came(what: String, r: Rect2, pop: float) -> void:
		var g := r.position + Vector2(110, 236 - (1.0 - pop) * 30.0)
		match what:
			"boat": things.boat.stand(self, g + Vector2(0, 20), r)
			"heap":
				for i in 70:
					var y := i / 12
					_one(r.position + Vector2(18 + (i % 12) * 27 + (y % 2) * 12, 276 - y * 24), 0.8, i * 0.7)
			"hen": things.hen.stand(self, g + Vector2(0, 26 - absf(sin(t * 5.0)) * 4.0), r)
			"fire":
				for i in 5: draw_circle(g + Vector2(-34 + i * 17, -20 - absf(sin(t * 6.0 + i)) * 22), 21, Color("f07a28"))
				for i in 4: draw_circle(g + Vector2(-24 + i * 16, -12 - absf(sin(t * 7.0 + i * 2)) * 14), 13, Color("f8d048"))
				_one(g + Vector2(0, 8))
			"mayor":
				Dolls.draw(self, Dolls.stranger(Color("3a4a6a"), Color("e8c4a0"), Color("5a4a3a"), "tophat"), g + Vector2(0, 26), 1.15, {"face": 0.5, "right": g + Vector2(34, -60), "clip": r})
				_one(g + Vector2(36, -66))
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

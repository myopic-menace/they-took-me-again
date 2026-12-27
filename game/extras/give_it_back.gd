class_name GiveItBack
extends RefCounted
## SPOILERS. Somebody's got his harpsichord, and they want four dollars. He's never had a harpsichord. It's Dot's, and nobody would take it for free.
## Extras.box("ransom"): what he put in his note, and in the one after.

const CASES := [
	{"id": "ransom", "from": 3, "sticker": "key", "tell": 3, "title": "Exact Change", "lead": "There's a note in the mailbox. It's made out of cut out letters. \"WE HAVE YOUR HARPSICHORD.\" I don't HAVE a harpsichord. Which means they've already taken it.",
		"stops": [
			{"at": "mailbox", "place": "pudding", "hint": "The note came to the mailbox, in front of the house. That's where they'll look for the answer.", "got": "They want four dollars. \"EXACT CHANGE, PLEASE. HAVE IT READY.\"",
				"talk": [["Norb", "\"WE HAVE YOUR HARPSICHORD. IT'S FOUR DOLLARS. EXACT CHANGE, PLEASE. HAVE IT READY.\""], ["Norb", "I don't have a harpsichord."], ["Norb", "..."], ["Norb", "I don't have a HARPSICHORD! They've taken it!"], ["Norb", "Nobody panic. I'll write back. I'll need scissors, and one of Mom's magazines."]],
				"mini": "turns:clips", "then": [["Norb", "That's the scariest thing I've ever made. I nearly didn't want to LICK it."]]},
			{"at": "@Mom", "place": "pudding", "hint": "Mom's in the kitchen. She'll know when it was last seen.", "got": "Mom says we never had one. That's how GOOD they are. And the note's got cheese on it.",
				"talk": [["Norb", "Mother. When did you last see the harpsichord?"], ["Mom", "What harpsichord, hon?"], ["Norb", "They've gotten to you. They've wiped it. What's under that lamp?"], ["Mom", "A table."], ["Norb", "Has it always been a table?"], ["Mom", "It's been a table since your grandmother. Did you put cheese on this letter?"], ["Norb", "That's THEIR cheese."], ["Mom", "It's the kind out of a pump."]]},
			{"at": "phone", "place": "pudding", "hint": "They've got my note by now. They'll call. They always call. The telephone's in the house.", "got": "They called. I HEARD it. They said \"exact change\", and then they asked if I wanted a bag.",
				"talk": [[null, "ring"], ["Norb", "Talk."], ["A voice", "WE GOT YOUR NOTE. IT WAS VERY NICE."], ["Norb", "How do I know it's alive? Put it on."], [null, "ding"], [null, "bassnote"], ["Norb", "That's IT! That's MINE! I'd know it ANYWHERE!"], ["Norb", "Is it scared?"], ["A voice", "IT'S A HARPSICHORD, HO... IT'S A HARPSICHORD."],
					["A voice", "PUT THE MONEY IN THE NEWSPAPER BOX, BY THE SQUARE. EXACT CHANGE. DO YOU WANT A BAG WITH TH... NO. NO BAG."], ["Norb", "What?"], ["A voice", "COME ALONE. AND PUSH HARD."]]},
			{"at": "newsbox", "place": "pudding", "hint": "The newspaper box, by the square. Four dollars, in quarters. I'll come alone. I always do.", "got": "I got it back. It smells like gasoline. There's half a sign taped to the lid. It says \"REE\".",
				"talk": [["Norb", "Sixteen quarters. They're in the box. Now I turn my back. That's how it's done."], [null, "horn"], [null, "groan"], [null, "slam"], ["Norb", "..."], ["Norb", "It's HERE! It's got a bow on it! It's so much bigger than I remember!"], ["Norb", "It's all right. I've got you. We're going home. It's only... it's the whole length of the street."]],
				"mini": "turns:harp", "then": [["Norb", "It won't go through the door. It's never BEEN through that door. How did they get it out?"], ["Norb", "There's a bit of tape on the lid. Somebody's torn a sign off it. All that's left is \"REE\"."], ["Norb", "...REE. That must be the make."]]}],
		"at": "@Dot", "place": "pudding", "hint": "\"Exact change. Have it ready. Do you want a bag?\" I KNOW that voice. I've bought jerky from it. It's at the Gulp 'n' Go.", "talk": [["Norb", "Dot. Say \"exact change\"."], ["Dot", "Exact change, hon."], ["Norb", "Now say \"we have your harpsichord\"."], ["Dot", "..."], ["Dot", "Is this about the harpsichord?"]],
		"q": ["There's something INSIDE it. You had to get it out of town", "You're a GANG. You've got everybody's harpsichords", "Nobody'd take it. Not even for FREE"], "right": 2,
		"wrong": ["There's a sandwich inside it, hon. I couldn't get it out, either.", "It's just me. I put \"we\" so it'd sound nicer.", ""],
		"after": [["Dot", "It came with the gas station. I had it out front a whole year, with a sign on it. FREE."], ["Norb", "And nobody took it?"], ["Dot", "Somebody took the sign."], ["Dot", "So I thought about it. You can't give a person a harpsichord, hon. But you can give him his harpsichord back."],
			["Norb", "I never HAD one!"], ["Dot", "I know that. I figured you'd call and tell me."], ["Norb", "..."], ["Norb", "I want my four dollars."], ["Dot", "And you want me to take the harpsichord?"], ["Norb", "..."], ["Norb", "Dot. Have you got any more of those letters?"]],
		"encore": {"mini": "turns:clips2", "then": [[null, "paper"], ["Brad", "BRO! Somebody's got my HARPSICHORD!"], ["Norb", "That's TERRIBLE, Brad. How much do they want?"], ["Brad", "Four bucks! I'd have paid FORTY! I didn't even know it was GONE!"], ["Norb", "..."], ["Norb", "I'd bring quarters."]]},
		"truth": "Nobody'll take a harpsichord for free. But you tell a man it's been STOLEN from him, and he'll pay four dollars, and he'll push it home himself. I never had one. I've never missed anything so much.",
		"end": "Brad had it for a week. Then Regular Steve read me a letter, out on his lawn. \"WE HAVE YOUR HARPSICHORD.\" He said, \"I KNEW I HAD LEFT IT SOMEWHERE.\"",
		"post": ["RASH OF HARPSICHORD THEFTS", "Sheriff believes it is the same one", "Four residents have reported a stolen harpsichord, and each got it back the same day for four dollars. None can remember buying it. The public is asked to check at home for a harpsichord, and to say nothing if there isn't one."]},
]

const FACTS := ["A harpsichord can't play loud or quiet. You can hit it as hard as you like. It doesn't care. I like it more than most people."]
const NAMES := {"A voice": "b0a8c8"}


static func at() -> int: return int(G.cases.get("ransom", 0)) if G.hero == "Norb" else -1


## It's out in front of the house, once he's gotten it home. It's gone when the case is: it's Brad's now.
static func people(p: Place) -> void:
	if p.key != "pudding" or at() < 4 or not Cases.is_open("ransom") or p.things.has("gb_harp"): return
	p.put("gb_harp", 15.4, 37.0, 0, {}, {"id": "gb_harp", "name": "My harpsichord", "look": "It's home. It won't go in the HOUSE, but it's home. I've put my coat on it. I've taken my coat back.", "reach": 2.2})


static func tick(g: Game, _dt: float) -> void: if g.place.key == "pudding" and at() >= 4: people(g.place)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "gb_harp": return false
	var wood := Color("7a4a2c")
	m.size = Vector3(1.5, 1.7, 1.0)
	m.box(Vector3(0, 0.78, 0), Vector3(1.6, 0.26, 0.9), wood)
	m.box(Vector3(0, 0.84, 0.46), Vector3(1.3, 0.06, 0.16), Color("2a2420")) # the keys are the wrong way around, on these
	for i in 9: m.box(Vector3(-0.56 + i * 0.14, 0.88, 0.47), Vector3(0.05, 0.03, 0.1), Color("f0e8d4"))
	m.box(Vector3(0, 1.24, -0.4), Vector3(1.6, 0.8, 0.06), wood.lightened(0.12)) # the lid
	m.box(Vector3(0, 1.24, -0.365), Vector3(1.4, 0.62, 0.02), Color("4a8a7a"))
	for x: float in [-0.68, 0.68]:
		for z: float in [-0.34, 0.34]: m.bar(Vector3(x, 0.08, z), Vector3(x, 0.66, z), 0.05, wood.darkened(0.2)).ball(Vector3(x, 0.06, z), Vector3(0.06, 0.06, 0.06), Color("c8a848"))
	for d: float in [-0.14, 0.14]: m.ball(Vector3(d, 0.98, 0.3), Vector3(0.13, 0.08, 0.05), Color("d83a4a")) # there's a bow on it
	return true


# ================================================================ a note made out of other people's words
class Clips extends Turns.Desk:
	## parts: [words that are there already, or [three to cut out, and what he makes of each]], in the order they go on the page.
	const FACES_ := [[Color("f4e04a"), Color("2a2420")], [Color("c83a30"), Color("fff4e0")], [Color("f4f0e8"), Color("23407a")], [Color("2a2a30"), Color("f4e04a")], [Color("9ad0c0"), Color("2a2420")], [Color("e8a0b8"), Color("4a1a2a")]]
	var on := 0 # which gap
	var pick := 0
	var got: Array = []
	var glue := -1.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func gaps() -> Array: return o.parts.filter(func(q: Variant) -> bool: return q is Array)

	func auto() -> void: stick()

	func spot(i: int) -> Rect2: return Rect2(area.position + Vector2(560, 104 + i * 104), Vector2(290, 92))

	func _input(e: InputEvent) -> void:
		if ended or done or glue >= 0.0: return
		var w := way(e)
		if w != Vector2i.ZERO: pick = posmod(pick + w.x + w.y, 3)
		elif e is InputEventMouseMotion:
			for i in 3: if spot(i).has_point(mouse_at(e)): pick = i
		elif Mini.pressed(e):
			get_viewport().set_input_as_handled()
			if e is InputEventMouseButton and not spot(pick).has_point(mouse_at(e)): return
			stick()

	func stick() -> void:
		if glue >= 0.0 or done: return
		glue = 0.0
		got.append(gaps()[on][0][pick])
		Sound.play("paper", -2.0)
		said = gaps()[on][1][pick]
		good = true

	func step(dt: float) -> void:
		super(dt)
		if glue < 0.0 or done: return
		glue += dt
		if glue < 0.7: return
		glue = -1.0
		on += 1
		pick = 0
		if on < gaps().size(): return
		done = true
		Extras.box("ransom")[o.keep] = " / ".join(got)
		said = o.won
		Sound.play("stamp")
		end(1.0, 5.0)

	func _draw() -> void:
		frame(o.title, "" if done else "Any of them will do     %s: look     %s: cut it out" % [Controls.key("move"), Controls.key("use")])
		draw_rect(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)), Color("7a5a3c"))
		var sheet := Rect2(area.position + Vector2(36, 68), Vector2(496, 348)) if not done else Rect2(area.position + Vector2(150, 62), Vector2(580, 360))
		draw_rect(Rect2(sheet.position + Vector2(5, 6), sheet.size), Color(0, 0, 0, 0.3))
		draw_rect(sheet, Color("f8f4ea"))
		var at := sheet.position + Vector2(20, 18)
		var n := 0
		var g := 0
		for q: Variant in o.parts:
			if q is String and q == "\n":
				at = Vector2(sheet.position.x + 20, at.y + 50)
				continue
			var words: PackedStringArray = ["______"] if q is Array and g >= got.size() else ((got[g] if q is Array else q) as String).split(" ")
			for w: String in words:
				var f: Font = Kit.bold if n % 3 else Kit.hand
				var px: int = [27, 31, 25, 29][n % 4]
				var wide := f.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 14
				if at.x + wide > sheet.end.x - 14: at = Vector2(sheet.position.x + 20, at.y + 43)
				var c: Array = FACES_[(n * 5 + w.length()) % FACES_.size()]
				var gap: bool = q is Array and g >= got.size()
				if not gap: draw_colored_polygon(PackedVector2Array([at + Vector2(0, n % 3), at + Vector2(wide, (n + 1) % 3), at + Vector2(wide - 1, 38 + n % 2), at + Vector2(1, 37)]), c[0])
				draw_string(f, at + Vector2(7, 29), w, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c[1] if not gap else (Color("2e7a4a") if g == on else Color("8a8478")))
				at.x += wide + 7
				n += 1
			if q is Array: g += 1
		if not done and on < gaps().size():
			block(Rect2(area.position + Vector2(560, 64), Vector2(290, 34)), o.from, 21, Color("f4e8d0"), Kit.hand, true)
			for i in 3:
				var r := spot(i)
				if glue >= 0.0 and i == pick: continue
				paper(r, FACES_[(on * 2 + i) % 6][0], i == pick and glue < 0.0)
				block(r.grow_individual(-12, -8, -12, -8), gaps()[on][0][i], 27, FACES_[(on * 2 + i) % 6][1], Kit.bold, true)
		speaks(436)


# ================================================================ and home again
class Harp extends Turns.Desk:
	## It's on wheels, and it's downhill. Three lanes: catch the notes, and it plays something. Hit anything, and it plays something else.
	const TUNE := [4, 4, 5, 7, 7, 5, 4, 2, 0, 0, 2, 4, 4, 2, 2]
	const THINGS := ["pothole", "cone", "goose", "pie", "bin"]
	var lane := 1
	var y_ := 1.0
	var gone := 0.0 # how far
	var things: Array = [] # [kind, lane, x, met]
	var next_ := 0.6
	var note := 0
	var last_free := 1
	var bang := 0.0
	var done := false

	func begin() -> void: said = o.get("ask", "")

	func auto() -> void:
		for q: Array in things: if q[0] == "note" and not q[3] and q[2] > 150.0 and q[2] < 520.0:
			lane = q[1]
			return

	func _input(e: InputEvent) -> void:
		if ended or done: return
		var w := way(e)
		if w.y != 0: lane = clampi(lane + w.y, 0, 2)
		elif e is InputEventMouseMotion:
			for i in 3: if absf(mouse_at(e).y - lane_y(i)) < 40.0: lane = i

	func lane_y(l: float) -> float: return area.position.y + 210.0 + l * 82.0

	func step(dt: float) -> void:
		super(dt)
		if done: return
		bang = maxf(0.0, bang - dt)
		y_ = move_toward(y_, lane, dt * 5.5)
		var fast := (190.0 + minf(note, 12) * 13.0) * (0.45 if bang > 0.0 else 1.0)
		gone += fast * dt
		next_ -= dt * fast / 190.0
		if next_ <= 0.0:
			next_ = 1.15
			var l := clampi(last_free + randi_range(-1, 1), 0, 2)
			last_free = l
			things.append(["note", l, 900.0, false])
			var others := [0, 1, 2].filter(func(i: int) -> bool: return i != l)
			others.shuffle()
			for i in 1 + int(note > 5): things.append([THINGS.pick_random(), others[i], 900.0 + randf() * 40.0, false])
		for q: Array in things:
			q[2] -= fast * dt
			if q[3] or absf(q[2] - 190.0) > 46.0 or absf(y_ - q[1]) > 0.5: continue
			q[3] = true
			if q[0] == "note":
				Sound.play("ding", -2.0, pow(2.0, TUNE[note] / 12.0))
				note += 1
				if note == 5 or note == 10: say(o.good[note / 5 - 1])
				if note >= TUNE.size():
					done = true
					say(o.won)
					end(marks(), 4.0)
					return
			elif bang <= 0.0:
				bang = 0.8
				Sound.play("bassnote", -2.0, randf_range(0.7, 1.4))
				said = o.hit[q[0]]
				good = false
				slips += 1
		things = things.filter(func(q: Array) -> bool: return q[2] > -60.0)

	var street: Scenery
	var houses: Array = []
	var stuff := {} # one of each of the things in the road
	var harp: Scenery

	func _street() -> void:
		street = Scenery.new(self, Vector2(848, 376), 100, {"tilt": 32.0, "sky": Looker.sky(Color("9ac4d0"))})
		street.ground(Looker.ground(Color("6a9a50")), 6, 1.2)
		street.m.box(street.floor_at(424, 246), Vector3(12, 0.03, 6.6), Looker.ground(Color("5a5a60"), 0.4), 7)
		street.m.box(street.floor_at(424, 110), Vector3(12, 0.08, 0.3), Looker.ground(Color("a8a49a"), 0.7), 13)
		for i in 8: houses.append(street.put(Scenery.house(1.4, 0.85, [Color("c88a6a"), Color("d8c89a"), Color("8aa88a"), Color("b0a0b8")][i % 4], Color("6a4a40")), street.floor_at(0, 104)))
		stuff.cone = Scenery.alone(self, Kit.prop("bp_cone", {}))
		stuff.goose = Scenery.alone(self, Scenery.goose(Color("f4f1e6")))
		stuff.bin = Scenery.alone(self, Kit.prop("bin", {}))
		var b := Kit.Mesher.new().box(Vector3(0, 0.36, 0), Vector3(0.7, 0.05, 0.45), Color("b08a5a"), 1)
		for x: float in [-0.29, 0.29]: b.box(Vector3(x, 0.17, 0), Vector3(0.06, 0.34, 0.4), Color("8a6a48"), 1)
		b.cyl(Vector3(0, 0.385, 0), 0.17, 0.24, 0.08, Color("8a9298"), 0, 0, 14).ball(Vector3(0, 0.46, 0), Vector3(0.22, 0.1, 0.2), Color("d8a050"))
		stuff.pie = Scenery.alone(self, Kit.show(b.done()))
		var wood := Color("7a4a2c")
		b = Kit.Mesher.new().box(Vector3(0, 0.62, 0), Vector3(1.5, 0.3, 0.62), wood, 1).box(Vector3(0, 0.6, 0.38), Vector3(1.3, 0.1, 0.18), wood.darkened(0.2), 1)
		for i in 17: b.box(Vector3(-0.6 + i * 0.075, 0.665, 0.38), Vector3(0.062, 0.03, 0.15), Color("f0e8d4"))
		for i in 12: b.box(Vector3(-0.56 + i * 0.1, 0.69, 0.34), Vector3(0.03, 0.03, 0.09), Color("2a2420"))
		b.at(Vector3(0, 0.77, -0.3), Vector3(-12, 0, 0)).box(Vector3(0, 0.3, 0), Vector3(1.5, 0.6, 0.05), wood.lightened(0.1), 1).box(Vector3(0, 0.3, 0.03), Vector3(1.36, 0.48, 0.02), Color("4a8a7a")).at()
		for x: float in [-0.64, 0.64]:
			for z: float in [-0.22, 0.26]: b.cyl(Vector3(x, 0.1, z), 0.03, 0.05, 0.4, wood.darkened(0.25), 0, 0, 8).ball(Vector3(x, 0.07, z), Vector3(0.07, 0.07, 0.05), Color("c8a848"))
		for x: float in [-0.17, 0.02, 0.18]: b.ball(Vector3(x, 0.85, 0.05), Vector3.ONE * (0.1 if x != 0.02 else 0.085), Color("d83a4a"))
		harp = Scenery.alone(self, Kit.show(b.done()))

	func _draw() -> void:
		frame(o.title, "" if done else "%s: up and down     Catch the notes     %d of %d" % [Controls.key("move"), note, TUNE.size()])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if street == null: _street()
		for i in 8: # the houses going by
			houses[i].position = street.floor_at(fposmod(i * 140.0 - gone * 0.6, 1120.0) - 86.0, 104) + Vector3(0, Scenery.HIGH, 0)
		street.again()
		street.show(self, r.position)
		for k in 2:
			for i in 9:
				var x := fposmod(i * 110.0 - gone, 990.0) - 90.0
				var d := Rect2(r.position + Vector2(x, 194 + k * 82), Vector2(52, 5)).intersection(r)
				if d.size.x > 1.0: draw_rect(d, Color("d8c050"))
		for l in 3:
			for q: Array in things: if q[1] == l and not q[3] and q[2] < 824.0 and q[2] > 10.0: _thing(q[0], Vector2(area.position.x + 16 + q[2], lane_y(l)))
			if roundi(y_) == l: _harp(Vector2(area.position.x + 216, lane_y(y_)))
		speaks(436)

	func _thing(k: String, p: Vector2) -> void:
		match k:
			"note":
				draw_circle(p + Vector2(0, -6), 21, Color("ffe89a"))
				draw_circle(p + Vector2(-5, 3), 8, INK)
				draw_line(p + Vector2(2, 3), p + Vector2(2, -20), INK, 4)
				draw_line(p + Vector2(2, -20), p + Vector2(12, -14), INK, 5)
			"pothole":
				draw_set_transform(p, 0.0, Vector2(1.0, 0.4))
				draw_circle(Vector2.ZERO, 32, Color("2a2a2e"))
				draw_set_transform(Vector2.ZERO)
			"cone", "goose", "pie", "bin": stuff[k].stand(self, p + Vector2(0, 14), Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))

	func _harp(p: Vector2) -> void:
		var j := Vector2(0, sin(t * 26.0) * (5.0 if bang > 0.0 else 1.2))
		Dolls.draw(self, "Norb", p + Vector2(-92, 14), 0.74, {"face": 1.0, "tip": 0.16, "walk": 2.6, "left": p + Vector2(-54, -40), "right": p + Vector2(-54, -36)})
		harp.stand(self, p + j + Vector2(6, 14))

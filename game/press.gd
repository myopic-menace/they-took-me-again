class_name PressDay
extends Verity
## SPOILERS. Chapter two, between his photographs and the forum: a truth this big needs a press conference (cf_*). Kiran's projector came
## from Mom's yard sale, and her vacation is still in it. Story._all puts it in.

const ASK := [["cf_kiran", "Borrow Kiran's slide projector", "By the jukebox, in the diner. He says it \"came with stuff in it\".", "@Kiran"],
	["cf_dale", "Invite the Sheriff", "At the counter, in the diner. The authorities have to HEAR it.", "@Sheriff Buckley"],
	["cf_ida", "Invite the press", "Mrs. Hendershot. Next door to home. She writes EVERYTHING down.", "@Mrs. Hendershot"]]
const HINT := {"gnome0": ["NINE GNOMES", "Behold: NINE GNOMES. All looking up."], "duckpond": ["NO DUCKS", "This is a duck pond. Look how many DUCKS there aren't."], "stevebox": ["THE MAILBOX", "What kind of man's MAILBOX has to say he's human?"], "jukebox": ["ONE SONG", "Ninety nine buttons. Only ONE SONG."], "dinerfridge": ["THE PIES", "Exhibit P. For pies."], "stevetoilet": ["THE PLACE MAT", "That's a toilet. That's a PLACE MAT."]}


static func label(id: String, n: int) -> Array:
	return HINT.get(id, ["ODDITY %d" % (n + 1), "And now, ODDITY number %s." % ["ONE", "TWO", "THREE"][n]])


func steps() -> Array:
	return [
		{"id": "cf_ask", "place": "pudding", "back": "diner", "hour": 14.0, "cast": _coffee, "goal": ASK[0][1], "sub": ASK[0][2], "goals": ASK, "need": ASK.map(func(q: Array) -> String: return q[0]), "at": func() -> String: return Suspect.next_of(ASK),
			"run": func() -> void: g.bark("You don't just post proof like this. You hold a PRESS CONFERENCE."),
			"on": {"@Kiran": _kiran, "@Sheriff Buckley": _dale, "@Mrs. Hendershot": _ida}},
		{"id": "cf_show", "place": "pudding", "spot": "porch", "title": ["TEN CHAIRS LATER", "The Press Conference"], "hour": 20.0, "no_cases": true, "goal": "Start the press conference", "sub": "Outside the house. I've closed the road. I had a cone.", "at": "cf_proj", "need": ["cf_shown"], "cast": _stage, "verbs": {"cf_proj": "Dim the sun"}, "on": {"cf_proj": _show},
			"after": func() -> void:
				if g.place.folk.has("Regular Steve"): g.place.drop("Regular Steve")
				for id: String in ["cf_sheet", "cf_seats", "cf_proj", "cf_cone"]: if g.place.things.has(id): g.place.remove(id)}]


## Everybody he needs, all in one place. It never happens again.
func _coffee() -> void:
	s._lunch()
	if G.place == "pudding": _put("Sheriff Buckley", 14.6, 59.5, 180)


func _kiran() -> void:
	if G.did("cf_kiran"):
		g.bark("He's gone back to his fries. He's TIMING them.")
		return
	await talk([["Norb", "Kiran. Have you got anything that makes a photo eight feet tall?"], ["Kiran", "I've got a slide projector. I got it at your mom's yard sale."], ["Norb", "That's ours?"], ["Kiran", "It was four dollars. It came with stuff in it. Is it for a presentation?"], ["Norb", "It's for the END of presentations."], ["Kiran", "Cool. Bring it back with the bulb."]])
	Sound.play("clue")
	s.done("cf_kiran")


func _dale() -> void:
	if G.did("cf_dale"):
		g.bark("He's put it on his calendar. The square next to it says \"nap\".")
		return
	await talk([["Norb", "Sheriff. Tonight, eight o'clock, outside my house. I'm going public."], ["Sheriff Buckley", "With my photograph? I've cleared a space for it. In the good drawer."], ["Norb", "There's three. All in focus. And they aren't going in a DRAWER, Dale. You'll see them when everybody else does, eight feet tall."], ["Sheriff Buckley", "Do you need a permit for that?"], ["Norb", "...Do I?"], ["Sheriff Buckley", "I was hoping you'd know. Will your mother be doing the little sausages?"]])
	Sound.play("clue")
	s.done("cf_dale")


func _ida() -> void:
	if G.did("cf_ida"):
		g.bark("She's sharpening a pencil. A SECOND pencil.")
		return
	await talk([["Norb", "Mrs. Hendershot. You're the closest thing this town's got to a free press."], ["Mrs. Hendershot", "I write down who goes past my window, dear."], ["Norb", "That's what the TIMES does. Eight o'clock. My house."], ["Mrs. Hendershot", "Will there be chairs?"], ["Norb", "There'll be TEN chairs."], ["Mrs. Hendershot", "Then I'll come and look at them. I'll want something to put at the top of the page. What shall I say it's about?"]])
	var i := await pick("headline", ["\"THE TRUTH, EIGHT FEET TALL.\"", "\"LOCAL MAN WAS RIGHT.\"", "\"WE ARE NOT ALONE.\""])
	await talk([["Mrs. Hendershot", ["\"Norbert... has... grown.\" Go on, dear.", "Right about what, dear? ...I'll leave a space.", "Well, no. Your mother's in. I'll put it down, though."][i]], ["Norb", "And they say PRINT is dead."], ["Mrs. Hendershot", "There's nine cookies left, dear, if you've got a minute."], ["Norb", "The press can't BRIBE me. I'm bribing the press."]])
	Sound.play("clue")
	s.done("cf_ida")


## What the press makes of the line he gave her. A save from before she asked has none.
func _top(l: Array) -> Array:
	return [["Mrs. Hendershot", l[int(G.choices.headline)]]] if G.choices.has("headline") else []


func _stage() -> void:
	if G.place != "pudding" or G.did("cf_shown"): return
	var p := g.place
	if not p.things.has("cf_proj"):
		p.put("bp_sheet", 15.0, 36.7, 0, {}, {"id": "cf_sheet", "free": true})
		p.put("seats", 15.0, 39.4, 0, {"rows": 2, "n": 5}, {"id": "cf_seats", "free": true})
		p.put("projector", 15.0, 42.0, 0, {}, Places.u("cf_proj", "The projector", "Four dollars, at our own yard sale. Mom threw in a lamp.", {"reach": 1.7}))
		p.put("bp_cone", 9.0, 40.0, 0, {}, {"id": "cf_cone", "free": true})
		p._mark_paths()
	for q: Array in [["Mom", 13.4, 39.4, "sit"], ["Mrs. Hendershot", 15.0, 39.4, "sit"], ["Sheriff Buckley", 16.6, 40.35, "sit"]]: _put(q[0], q[1], q[2] - 0.02, 180, q[3])


## The one she'd like to go back to: his own photograph, on Mom's bedsheet, eight feet tall. He took it. She's in it.
func _throw(id: String) -> void:
	var pic: Texture2D = Photos.tex(id) if id != "" else null
	if pic == null or not g.place.things.has("cf_sheet"): return
	var m := MeshInstance3D.new()
	var q := QuadMesh.new()
	q.size = Vector2(2.6, 2.08)
	m.mesh = q
	var lit := StandardMaterial3D.new()
	lit.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED # it's got a lamp behind it
	lit.albedo_texture = pic
	m.material_override = lit
	m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	m.position = Vector3(0, 1.63, 0.06)
	(g.place.things["cf_sheet"].node as Node3D).add_child(m)


func _show() -> void:
	g.lock()
	await g.ui.fade(1.0, 0.4)
	g.norb.position = Vector3(12.4, 0, 37.3)
	g.norb.turn(20.0, true)
	g.cam(Vector3(15.0, 0, 38.9), 11.0)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	await talk([["Norb", "Ladies. Gentlemen. Members of the press."], ["Mom", "Hi, sweetheart!"]] + _top(["I've got it at the top here, dear. \"NORBERT HAS GROWN.\"", "I've still got that space, dear. After \"right about\".", "I've counted, dear. There's four of us. You were quite correct."]) + [["Norb", "What you're about to see will change how you see everything."], ["Mrs. Hendershot", "Are these the only chairs, dear?"], ["Norb", "Hold your questions. First slide."], [null, "tick"], ["Mom", "Oh, it's BRANSON!"], ["Norb", "It's... no. No, that isn't..."], ["Norb", "(Her whole vacation's in here. It's all MIXED UP.)"]])
	var sc := await g.play(Slides.new({"photos": G.photos.slice(0, 3)}))
	s.score("mom")
	_throw("gnome0" if "gnome0" in G.photos.slice(0, 3) else str(G.photos[0]) if not G.photos.is_empty() else "")
	if int(G.looked.get("framed", 0)) > 0: await talk([["Mom", "Go back one, hon. That's a nice one of me."], ["Norb", "It's a picture of EVIDENCE, Mother. You're just near it."], ["Mrs. Hendershot", "Who were you waving to, Barbara?"], ["Mom", "Oh, I wave at everybody, Ida."]] if "gnome0" in G.photos.slice(0, 3) else [["Mom", "Go back one, hon. That's a nice one of me."], ["Norb", "It's a picture of EVIDENCE, Mother. You're just near it."]])
	_put("Regular Steve", 18.6, 38.2, 230)
	await talk([["Norb", "And that... is the truth. Thank you. I'll take questions."], ["Mrs. Hendershot", "May I keep the chair?"], ["Sheriff Buckley", "That's the clearest thing I've ever seen, son. I still don't know what it was." if sc > 0.6 else "I think you've got a real case against that otter, son."], ["Regular Steve", "EXCELLENT PRESENTATION. I RECOGNIZED NOBODY."], ["Norb", "Who invited HIM?"], ["Regular Steve", "THERE WAS A CONE. I FOLLOWED IT."]])
	var i := await pick("press", ["\"You're all in denial.\"", "\"Did ANYBODY believe it?\"", "\"Thank you for coming.\""])
	await talk([[["Sheriff Buckley", "I'm in a folding chair, son."]], [["Mom", "I believe you worked very hard on it, hon."], ["Norb", "That's not the same THING, Mother."], ["Mom", "No. It's a different thing."]], [["Mom", "..."], ["Mom", "Did you hear that, Ida? He said THANK you."], ["Mrs. Hendershot", "I've written it down."]]][i])
	await talk([["Mom", "Who wants a little sausage?"], ["Sheriff Buckley", "I do. And I'll have a set of those photographs, son. I said I would. They've earned the good drawer."]] + _top(["I've finished my page. \"Eight feet tall, and still in his robe.\"", "I've filled in the space, dear. \"Local man was right about otters.\"", "I've finished my page. \"We are not alone. There are sausages.\""]) + [["Norb", "They had the truth eight feet tall. They've gone for the sausages."], ["Norb", "...Fine. The forum. The forum will understand."]])
	g.lock()
	g.cam_back()
	g.loose()
	s.done("cf_shown")


class Slides extends Mini:
	## Mom's vacation and his evidence, in one carousel. Find the right slide before he gets to the end of the sentence.
	const MINE := [["THE TOAST", "It came to me at breakfast. In the toast.", "toast"], ["THE CHART", "The numbers don't lie. Look at this chart.", "chart"], ["ABDUCTION (DRAWING)", "This is me. Being taken. I drew it from memory.", "drawing"], ["THEIR EYE", "And THIS is what looked back at me. An eye.", "eye"]]
	const HERS := [["BRANSON, 1987", "branson", "Mom: \"That's Branson! We had the BEST pancakes.\""], ["THE BIG CHEESE", "cheese", "Mrs. Hendershot: \"Is that the actual size, dear?\""], ["AN OTTER", "otter", "Sheriff: \"I'd like to hear more about him.\""], ["MY THUMB", "thumb", "Mom: \"That's my thumb. That's a GOOD one of it.\""], ["NORBERT'S FIRST HAT", "hat", "Mom: \"He wouldn't take it off for the bath.\""]]
	var reel: Array = [] # [label, kind, photo id]
	var say_: Array = [] # [line, which slide]
	var at_ := 0
	var n := 0
	var clock := 0.0
	var show_ := 0.0
	var good := 0
	var hit := false
	var quip := ""
	var slip := 0.0 # sliding in

	func matters() -> int: return 1

	func begin() -> void:
		var k := 0
		for id: String in o.get("photos", []):
			var l := PressDay.label(id, k)
			reel.append([l[0], "photo", id])
			say_.append([l[1], l[0]])
			k += 1
		for q: Array in MINE:
			reel.append([q[0], q[2], ""])
			say_.append([q[1], q[0]])
		for q: Array in HERS: reel.append([q[0], q[1], q[2]])
		reel.shuffle()
		var last: Array = say_.pop_back() # the eye comes last
		say_.shuffle()
		say_.append(last)
		while reel[at_][1] != "branson": at_ += 1

	func auto() -> void:
		end(1.0)

	func secs() -> float:
		return Settings.by(8.5, 6.6) - n * 0.25

	func step(dt: float) -> void:
		slip = move_toward(slip, 0.0, dt * 6.0)
		if ended or t < 1.2: return
		if show_ > 0.0:
			show_ -= dt
			if show_ <= 0.0:
				n += 1
				clock = 0.0
				if n >= say_.size():
					n = say_.size() - 1
					show_ = 9.0
					end(maxf(0.2, good / float(say_.size())), 0.1)
			return
		clock += dt / secs()
		if clock >= 1.0: _land()

	func _land() -> void:
		hit = reel[at_][0] == say_[n][1]
		good += int(hit)
		quip = ["Somebody in the second row says \"hm\".", "Sheriff: \"Huh.\"", "Mrs. Hendershot writes something down.", "Mom claps. Just Mom."][n % 4] if hit else reel[at_][2] if reel[at_][1] not in ["photo", "toast", "chart", "drawing", "eye"] else "Mom: \"Is that the right one, hon?\""
		show_ = 2.2
		Sound.play("clue" if hit else "tick")

	func rolls() -> Array: return ["left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 1.2 or show_ > 0.0: return
		var way := int(e.is_action_pressed("g_right")) - int(e.is_action_pressed("g_left"))
		if e is InputEventMouseButton and e.pressed: way = {MOUSE_BUTTON_WHEEL_DOWN: 1, MOUSE_BUTTON_WHEEL_UP: -1}.get(e.button_index, 0)
		if way != 0:
			at_ = posmod(at_ + way, reel.size())
			slip = way
			Sound.play("tick")
		elif Mini.pressed(e) and clock > 0.12: _land()

	var room: Scenery
	var chairs: Scenery

	func _parlor() -> void:
		room = Scenery.new(self, Vector2(840, 300), 262, {"dim": 0.32, "night": true})
		room.wall(Color("8a7a94"), 8, Color("4a4050")).ground(Color("6a4a4a"), 4)
		room.prop("coatrack", 66, 274)
		room.prop("dresser", 760, 270)
		room.prop("plant", 170, 276)
		for i in 3: room.panel(Rect2(24 + i * 56, 60 + (i % 2) * 40, 44, 54), Color("6a4a34"), 1, 0.05).panel(Rect2(29 + i * 56, 65 + (i % 2) * 40, 34, 44), [Color("b8c8d0"), Color("d8c8a0"), Color("b0c0a0")][i], 0, 0.07)
		chairs = Scenery.new(self, Vector2(840, 80), 76, {"clear": true, "tilt": 8.0, "dim": 0.35, "night": true})
		for i in 5: chairs.m.soft(chairs.wall_at(130 + i * 145, 76, 0.3), Vector3(0.9, 0.62, 0.12), 0.05, Color("7a4a3a"), 15)

	func _draw() -> void:
		frame("FIRST SLIDE, PLEASE", "Left and right: change the slide. %s when it's the one he means." % Controls.key("use"))
		var r := Rect2(area.position + Vector2(20, 60), Vector2(840, 300))
		if room == null: _parlor()
		room.show(self, r.position)
		draw_colored_polygon(PackedVector2Array([r.position + Vector2(400, 300), r.position + Vector2(440, 300), r.position + Vector2(630, 20), r.position + Vector2(210, 20)]), Color(1, 0.95, 0.8, 0.07))
		var sheet := Rect2(r.position + Vector2(230, 14), Vector2(380, 226))
		draw_rect(sheet.grow(6), Color("e6dfd0"))
		for i in 9: draw_circle(sheet.position + Vector2(22 + i * 42, 228), 3, Color("d88aa0"))
		_slide(Rect2(sheet.position + Vector2(slip * 60.0, 0), sheet.size), reel[at_], 1.0)
		if show_ > 0.0:
			var c := UI.GREEN if hit else Color("e8604a")
			draw_rect(sheet, c, false, 5)
		for i in 3: # the audience, from behind
			var up := absf(sin(t * 5.0 + i)) * 4.0 if show_ > 0.0 and not hit else 0.0
			Dolls.bust(self, ["Mom", "Mrs. Hendershot", "Sheriff Buckley"][i], r.position + Vector2([275, 420, 710][i], 262 - up), 21.0, {"turn": 180.0, "tint": Color(0.42, 0.42, 0.56), "clip": r})
		chairs.show(self, r.position + Vector2(0, 220))
		for i in range(-3, 4): # what's either side of it
			var b := Rect2(area.position + Vector2(440 + i * 120 - 54, 368), Vector2(108, 64))
			draw_rect(b.grow(3), Color("fff0b0") if i == 0 else Color("3a3e48"))
			_slide(b, reel[posmod(at_ + i, reel.size())], 0.28)
			if i != 0: draw_rect(b, Color(0, 0, 0, 0.35))
		var line: String = quip if show_ > 0.0 else say_[n][0]
		middle(area.position + Vector2(440, 468), line if show_ > 0.0 else line.substr(0, int(line.length() * minf(1.0, clock * 1.5))), 23, UI.AMBER if show_ > 0.0 else UI.TEXT, Kit.hand)
		draw_rect(Rect2(area.position + Vector2(20, 480), Vector2(840, 6)), Color("22262a")); draw_rect(Rect2(area.position + Vector2(20, 480), Vector2(840 * (1.0 - clampf(clock, 0, 1)), 6)), UI.AMBER)
		text(r.position + Vector2(14, 26), "%d of %d" % [n + 1, say_.size()], 19, UI.DIM)

	## One slide. `k` is how big: 1 on the sheet.
	func _slide(b: Rect2, q: Array, k: float) -> void:
		var c := b.get_center() - Vector2(0, 10 * k)
		var pic: Texture2D = Photos.tex(q[2]) if q[1] == "photo" else null
		var bg: Color = {"toast": Color("8ab0b8"), "chart": Color("f4f0e0"), "drawing": Color("f8f4e8"), "eye": Color("1c1420"), "branson": Color("7ab0dc"), "cheese": Color("a8c8a0"), "otter": Color("6a94a8"), "thumb": Color("cf957b"), "hat": Color("d8b8a0")}.get(q[1], Color("5a6a5a"))
		draw_rect(b, bg)
		match q[1]:
			"photo":
				if pic: draw_texture_rect(pic, b, false)
				else:
					draw_circle(c, 46 * k, Color("8a9a80")); draw_circle(b.end - Vector2(36, 30) * k, 40 * k, Color("cf957b"))
			"toast":
				draw_rect(Rect2(c - Vector2(62, 50) * k, Vector2(124, 116) * k), Color("a8682c")); draw_rect(Rect2(c - Vector2(52, 40) * k, Vector2(104, 96) * k), Color("e8b870"))
				for x: float in [-22.0, 22.0]: draw_circle(c + Vector2(x, 0) * k, 13 * k, Color("7a4418"))
				draw_line(c + Vector2(-14, 34) * k, c + Vector2(14, 34) * k, Color("7a4418"), 5 * k)
			"chart":
				for i in 6: draw_rect(Rect2(c + Vector2(-130 + i * 46, 74 - [20, 34, 28, 60, 90, 140][i]) * k, Vector2(32, [20, 34, 28, 60, 90, 140][i]) * k), Color("c84a3a") if i == 5 else Color("4a7ab0"))
				draw_line(c + Vector2(-140, 76) * k, c + Vector2(150, 76) * k, Color("222222"), 4 * k)
			"drawing":
				draw_circle(c + Vector2(0, -62) * k, 26 * k, Color("7ac0a0")); draw_rect(Rect2(c + Vector2(-80, -60) * k, Vector2(160, 20) * k), Color("7a7a84"))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-30, -40) * k, c + Vector2(30, -40) * k, c + Vector2(66, 86) * k, c + Vector2(-66, 86) * k]), Color("f8e070", 0.7))
				draw_circle(c + Vector2(0, 10) * k, 12 * k, Color("222222")); draw_rect(Rect2(c + Vector2(-20, -4) * k, Vector2(40, 5) * k), Color("222222"))
				for x: float in [-1.0, 1.0]: draw_line(c + Vector2(0, 32) * k, c + Vector2(30 * x, 14) * k, Color("222222"), 4 * k); draw_line(c + Vector2(0, 52) * k, c + Vector2(18 * x, 78) * k, Color("222222"), 4 * k)
				draw_line(c + Vector2(0, 20) * k, c + Vector2(0, 54) * k, Color("222222"), 4 * k)
			"eye":
				draw_circle(c, 74 * k, Color("e8f0d0")); draw_circle(c + Vector2(8, 4) * k, 38 * k, Color("5a9a4a")); draw_circle(c + Vector2(8, 4) * k, 18 * k, Color("0c0c10")); draw_circle(c + Vector2(-6, -12) * k, 9 * k, Color.WHITE)
			"branson":
				draw_rect(Rect2(b.position + Vector2(0, b.size.y * 0.7), Vector2(b.size.x, b.size.y * 0.3)), Color("6a9a5a"))
				draw_rect(Rect2(c + Vector2(-110, -40) * k, Vector2(220, 80) * k), Color("c83a5a")); draw_rect(Rect2(c + Vector2(-110, -40) * k, Vector2(220, 80) * k), Color("ffe08a"), false, 6 * k)
				middle(c + Vector2(0, 16) * k, "BRANSON", int(maxf(8, 48 * k)), Color("fff0b0"), Kit.bold)
			"cheese":
				draw_circle(c, 80 * k, Color("e8b83a")); draw_circle(c, 66 * k, Color("f4d060"))
				for v: Vector2 in [Vector2(-26, -20), Vector2(24, 8), Vector2(-10, 34), Vector2(30, -34)]: draw_circle(c + v * k, 11 * k, Color("d8a030"))
				draw_circle(c + Vector2(112, 40) * k, 14 * k, Color("ecbca0")); draw_rect(Rect2(c + Vector2(98, 54) * k, Vector2(28, 38) * k), Color("5a7ab0"))
			"otter":
				draw_circle(c + Vector2(0, 40) * k, 56 * k, Color("6a4a34")); draw_circle(c + Vector2(0, -16) * k, 42 * k, Color("7a5a40")); draw_circle(c + Vector2(0, 2) * k, 24 * k, Color("d8c0a0")); draw_circle(c + Vector2(0, -8) * k, 8 * k, Color("1a1210"))
				for x: float in [-1.0, 1.0]: draw_circle(c + Vector2(20 * x, -28) * k, 6 * k, Color("14100e")); draw_circle(c + Vector2(34 * x, -48) * k, 11 * k, Color("6a4a34"))
			"thumb":
				draw_circle(c + Vector2(30, 10) * k, 88 * k, Color("e0a88c")); draw_circle(c + Vector2(44, -14) * k, 44 * k, Color("f0c8b4"))
			"hat":
				draw_circle(c + Vector2(0, 40) * k, 46 * k, Color("f0c8a8")); draw_rect(Rect2(c + Vector2(-96, -2) * k, Vector2(192, 18) * k), Color("23232b")); draw_rect(Rect2(c + Vector2(-58, -66) * k, Vector2(116, 66) * k), Color("23232b")); draw_rect(Rect2(c + Vector2(-58, -16) * k, Vector2(116, 14) * k), Color("8a2f2a"))
				draw_circle(c + Vector2(0, 60) * k, 10 * k, Color("c85a5a"))
		if k > 0.6:
			draw_rect(Rect2(b.position + Vector2(0, b.size.y - 30), Vector2(b.size.x, 30)), Color(0, 0, 0, 0.6))
			middle(b.position + Vector2(b.size.x / 2, b.size.y - 8), q[0], 21, Color.WHITE, Kit.hand)

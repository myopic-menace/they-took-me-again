class_name NwPhone
extends NwShift
## SPOILERS. The night at the telephone exchange. Lights come on, people say who they want without saying who, and he
## puts the plug in. Twenty past three, the speaking clock stops. It isn't a machine. It's Opal, behind a door, and
## she's read out the time every ten seconds since 1971, because nobody ever came to say she could stop.

const TOWN := ["MOM", "SHERIFF", "WANDA", "MS. QUILL", "GUS", "DOT", "MRS. HENDERSHOT", "GARY", "WPUD RADIO", "THE LANES", "STEVE", "BRAD"]
## who wants, what they say, who that is
const CALLS := [
	["Gus", "Evening. I've got a cow that's read a book, and I want to know when it's due.", "MS. QUILL"],
	["Dot", "Somebody's drove off without paying. Get me the fella with the hat and the bad knee.", "SHERIFF"],
	["Sheriff Buckley", "I'm hungry, and it's late. Who's got a grill, and a kind heart?", "WANDA"],
	["Some Kid", "I need to know if it's going to snow. Get me the man with the accordion.", "WPUD RADIO"],
	["Wanda", "I'm out of milk, hon. Who's open? It'll have a pump outside.", "DOT"],
	["Gary", "THERE'S A GNOME IN MY FOOD COURT. I THINK I KNOW WHOSE.", "MRS. HENDERSHOT"],
	["Lady With A Leash", "She won't settle. She likes the sound of a dead mall. Is he on his rounds?", "GARY"],
	["Ms. Quill", "Somebody's returned a book with a bowling shoe in it. A nine and a half.", "THE LANES"],
	["Mrs. Hendershot", "There's a man mowing. It's the middle of the night. He's waving. Put me through, I'll tell him myself.", "STEVE"],
	["Regular Steve", "GOOD EVENING. I WISH TO SPEAK TO THE LARGE ANIMAL MAN.", "GUS"],
	["Kiran", "Yo, get me the guy who says it's all fake. He owes me for a pizza.", "BRAD"],
	["Jogging Man", "Can't stop! I'm at a phone booth! I'm going AROUND it! Get me whoever does the casserole!", "MOM"],
	["Brad", "Hey. I'm not scared or anything. I just want somebody's mom. Anybody's. That guy Norb's got one.", "MOM"],
	["One Peterson", "We've got two balls stuck up the same thumb. His thumb. Who do we ask?", "THE LANES"],
	["Wanda", "Tell that boy on the radio he's played the same tune since supper.", "WPUD RADIO"],
	["Mom", "Hello, hon. I want the lady who does the hedges. Don't tell my son I'm up.", "MRS. HENDERSHOT"],
	["Dot", "Hon, I've got a truth hunter filming my hot dogs. Can you call him, and tell him to hunt somewhere else?", "BRAD"],
	["Gus", "Somebody's been standing in my field, being polite. Tall fella. Ask him if he wants a blanket.", "STEVE"],
	["Bev", "I need gas, hon, and I need somebody to tell me what state it's in.", "DOT"],
	["Mr. Hobb", "I'd like something hot brought up. She used to send out. It had a comet on the bag.", "WANDA"],
	["Lonesome Lou", "I've lost my keys. I last had them in a food court. In 1994.", "GARY"],
	["Mrs. Hendershot", "I want to report a crime. It's a hedge. It's been LOOKED at.", "SHERIFF"],
	["Paperboy", "I threw one, and something ate it. It mooed.", "GUS"],
	["Town Mime", "...", "MS. QUILL"]]
const NUMBERS := ["", "one", "two", "three", "four", "five", "six", "seven", "eight"]

var part := 0 # 1 when she's stopped
var kept: Array = []


static func pick(from: Array, n: int) -> Array:
	var l := from.duplicate()
	l.shuffle()
	return l.slice(0, n)


func began() -> void:
	await say([["Norb", "It's a switchboard. It's got everybody in town on it. I could listen to anyone."], ["Norb", "...I've waited my whole life for this, and I'm being paid."], ["Norb", "There's a voice, too. It's coming through the wall. It's very calm."], ["Opal", "\"At the tone, the time will be. Twelve. Fourteen. And ten seconds.\""], ["Norb", "It's the speaking clock. It's a machine. I've argued with it."]] if not again else [["Opal", "\"At the tone, baby, the time will be work.\""], ["Norb", "Evening, Opal."]])


func word(id: String) -> String:
	if id == "nw_plugs": return "Sit down at the switchboard" if part == 0 else "Listen in"
	if id == "nw_stairs" and part == 1: return "Knock on THE TIME"
	return ""


func next(id: String) -> bool:
	return id == "nw_plugs" and part == 0 or part == 1 and (id == "nw_stairs" and not g.place.folk.has("Opal") or id == "@Opal")


func used(id: String) -> bool:
	if id == "nw_plugs":
		if part > 0:
			g.bark("Nobody's calling. They're all sitting up in bed. Nobody knows what TIME it is.")
			return true
		await _shift()
		return true
	if id == "nw_stairs" and part == 1:
		g.place.unlock(id)
		Sound.play("door")
		if not g.place.folk.has("Opal"): g.place.person("Opal", 18.0, 7.0, 180, "sit")
		g.bark("Hello? Is this the time? Have you got a minute?")
		return true
	if id == "@Opal" and part == 1:
		await _opal()
		return true
	return false


func _shift() -> void:
	var l := pick(CALLS, 12 if again else 10)
	for i in 2: # in two goes, with a breath in the middle
		var half: Array = l.slice(i * l.size() / 2, (i + 1) * l.size() / 2)
		var m := Board.new({"lines": half, "secs": by(20.0, 13.0) * (0.68 if twist == "storm" else 1.0), "blank": twist == "blank", "storm": twist == "storm", "title": "THE SWITCHBOARD"})
		await g.play(m)
		hours((i + 1) / 2.0 * (1.0 if again else 0.6))
		for j in mini(2, int(ceilf(m.bad / 2.0))): slip(["Somebody got the wrong somebody.", "Somebody's still on hold."][j] if j == 0 or m.bad > 2 else "")
		if i == 0: await say([["Norb", [["I put a cow through to a library. I felt that. That's power.", "It's gone quiet. I didn't listen to any of that. I listened to ALL of it."], ["They never say thank you. They say \"finally\".", "My ear's gone hot. It's gone hot on the inside."]][1 if again else 0][Workshop._next("nwphone", 2)]]])
	if again:
		await say([["Opal", "\"At the tone, the time will be. Six o'clock. Exactly. Go home, baby.\""]])
		await Nights.finish("phone", slips)
		return
	part = 1
	await say([["Opal", "\"At the tone, the time will be. Three. Seventeen. And...\""], ["Norb", "And what?"], ["Norb", "It's stopped. The time's stopped."], [null, "ring"], ["Norb", "Every light on the board's come on. They all want to know what time it is. I don't KNOW what time it is."], ["Norb", "There's a door there. It says \"THE TIME\". There's somebody coughing behind it."]])


func _opal() -> void:
	await say([["Opal", "Excuse me. Frog in my throat. Where was I? Three seventeen, and..."], ["Norb", "You're a person."], ["Opal", "I'm Opal. Who did you think it was?"], ["Norb", "A MACHINE! I told you you were wrong once! For an HOUR!"], ["Opal", "In 2009. I remember. You hung up on my forty seconds."],
		["Norb", "How long have you been in here?"], ["Opal", "Since the seventh of May, 1971. Eight in the morning. And ten seconds."], ["Norb", "They must have a recording by now."], ["Opal", "Oh, I expect so. But nobody ever came to say. And you can't just STOP, baby. Somebody'd be boiling an egg."], ["Norb", "..."],
		["Opal", "I get four seconds to myself, in between. I've done a lot in those. I've knitted a car cover."]])
	await say([["Opal", "I'd like to have a proper cough. It takes about a minute. Could you hold it?"], ["Norb", "Hold what?"], ["Opal", "The time. You just say it nice and level, and you don't tell it what you think."]])
	await g.play(Tone.new({}))
	await say([["Norb", "That was a minute? That was the longest... You've done that how many times?"], ["Opal", "I don't count them, baby. I only say them."]])
	var i := await choose(["\"I've got a tape recorder. Say them all once. Then go to bed.\"", "\"You do days. I'll find people for the nights. They're all UP anyway.\""])
	Nights.put("end_phone", i + 1)
	await say([["Opal", "All of them?"], ["Norb", "There's only eighty six hundred. You'll be done by tomorrow."], ["Opal", "...And then it's just on? Without me?"], ["Norb", "It'll still be you. You'll just be in bed."], ["Opal", "I haven't had a Tuesday since I was twenty four."]] if i == 0 else [["Opal", "Who's up at three in the morning?"], ["Norb", "I've had six jobs. Everybody. There's a man who rings a bell. There's a lady with no dog. There's Steve."], ["Opal", "Can he tell the time?"], ["Norb", "He can say it loud."], ["Opal", "..."], ["Opal", "I'd like to see an egg. A real one. I've timed a million of them."]])
	await Nights.finish("phone", slips)


func mime() -> void:
	if part == 0: await s.use("nw_plugs")
	else:
		await s.use("nw_stairs")
		await s.use("@Opal")


class Board extends Mini:
	## Twelve holes, and a light. He hears who they're after, and puts the plug in the one it must be.
	var lines: Array = []
	var n := 0
	var at := 0
	var left := 0.0
	var bad := 0
	var good := 0
	var note := ""
	var told := 0.0
	var ok := true
	var wires: Array = []

	func matters() -> int: return 1

	func begin() -> void:
		lines = o.lines
		left = o.secs + 2.0

	func auto() -> void:
		if told <= 0.0 and n < lines.size(): _plug(NwPhone.TOWN.find(lines[n][2]))

	func hole(i: int) -> Vector2:
		return area.position + Vector2(130 + (i % 4) * 207, 250 + (i / 4) * 84)

	func _plug(i: int) -> void:
		at = i
		var q: Array = lines[n]
		ok = NwPhone.TOWN[i] == q[2]
		if ok:
			good += 1
			Sound.play("good", -4.0)
			note = ["\"Connecting you. I'm not listening.\"", "\"Go ahead, caller.\"", "\"Putting you through. It's a long story. I heard it.\""][n % 3]
		else:
			bad += 1
			Sound.play("bad", -4.0)
			note = "%s says that's not who they wanted. It was %s." % [q[0], (q[2] as String).capitalize().replace("Wpud", "WPUD")]
		wires.append([i, ok])
		_on()

	func _on() -> void:
		told = 1.9
		n += 1
		left = o.secs
		if n >= lines.size(): end(clampf(good / float(lines.size()), 0.0, 1.0), 1.9)

	func step(dt: float) -> void:
		if ended:
			told -= dt
			return
		if told > 0.0:
			told -= dt * (10.0 if robot else 1.0)
			if told <= 0.0: Sound.play("ring", -10.0)
			return
		left -= dt
		if left <= 0.0:
			bad += 1
			ok = false
			note = "%s hung up. It wasn't a nice sort of click." % lines[n][0]
			Sound.play("clunk")
			_on()

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var was := at
		if e.is_action_pressed("g_right"): at = at - 3 if at % 4 == 3 else at + 1
		elif e.is_action_pressed("g_left"): at = at + 3 if at % 4 == 0 else at - 1
		elif e.is_action_pressed("g_down"): at = (at + 4) % 12
		elif e.is_action_pressed("g_up"): at = posmod(at - 4, 12)
		elif e is InputEventMouseMotion:
			for i in 12:
				if hole(i).distance_to(mouse_at(e)) < 48.0: at = i
		elif Mini.pressed(e):
			if e is InputEventMouseButton and hole(at).distance_to(mouse_at(e)) > 70.0: return
			if told <= 0.0 and n < lines.size(): _plug(at)
		else: return
		if was != at: Sound.play("pick", -14.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame(o.get("title", "THE SWITCHBOARD"), "Who do they mean? %s: put the plug in" % Controls.key("use"))
		var top := Rect2(area.position + Vector2(24, 62), Vector2(832, 124))
		Solid.table(self, Rect2(area.position + Vector2(16, 196), Vector2(848, 288)), Color("5a4230"), 17, Color("8a6440"), 11.0)
		draw_rect(top, Color("2a211a"))
		draw_rect(top, Color("8a6440"), false, 2.0)
		if told > 0.0 or ended: middle(Vector2(area.get_center().x, top.position.y + 70), note, 23, UI.GREEN if ok else Color("ff9a7a"))
		elif n < lines.size():
			var q: Array = lines[n]
			draw_circle(top.position + Vector2(28, 30), 10.0, Color("ff8a5a") if fmod(t, 0.5) < 0.3 else Color("5a2a1a"))
			text(top.position + Vector2(50, 38), (q[0] as String).to_upper(), 21, UI.AMBER, Kit.bold)
			var said: String = q[1]
			if o.get("storm", false): # some of it gets lost on the way
				var w := said.split(" ")
				for i in w.size():
					if (i * 7 + n * 3 + int(t * 1.5)) % 5 == 0: w[i] = "krrsh"
				said = " ".join(w)
			draw_multiline_string(Kit.ui, top.position + Vector2(24, 68), "\"" + said + "\"", HORIZONTAL_ALIGNMENT_LEFT, 784, 22, 2, UI.TEXT)
			bar(top.position + Vector2(590, 20), 220, left / o.secs, UI.GREEN if left > 4.0 else Color("ff8a6a"))
		text(area.position + Vector2(700, 40), "%d of %d" % [mini(n + 1, lines.size()), lines.size()], 21, UI.DIM)
		var names := [] # over the wires, or they can't be read
		for i in 12:
			var c := hole(i)
			var here := i == at
			draw_rect(Rect2(c - Vector2(94, 30), Vector2(188, 70)), Color(0.1, 0.07, 0.05, 0.55) if not here else Color(0.5, 0.38, 0.2, 0.6))
			if here: draw_rect(Rect2(c - Vector2(94, 30), Vector2(188, 70)), UI.AMBER, false, 3.0)
			Solid.piece(self, "hole", c + Vector2(0, -8), Vector2(16, 16), func(k: Solid) -> void:
				k.disc(Vector2.ZERO, 10, Color("0c0a08"))
				k.draw_arc(Vector2.ZERO, 11, 0, TAU, 20, Color("d8a850"), 6.0))
			var shown: bool = not o.get("blank", false) or t < 6.0 or told > 0.0 and here
			names.append([c + Vector2(0, 30), NwPhone.TOWN[i] if shown else "---", UI.TEXT if shown else UI.DIM])
		for i in wires.size():
			var c: Vector2 = hole(wires[i][0]) + Vector2(0, -8)
			var from := Vector2(area.position.x + 180 + i * 90, area.position.y + 480)
			var pts := PackedVector2Array()
			for k in 13: pts.append(from.lerp(c, k / 12.0) + Vector2(0, sin(k / 12.0 * PI) * 34.0))
			var wire := Color("b8443a") if wires[i][1] else Color("6a6a74")
			draw_set_transform(Vector2(3, 5))
			draw_polyline(pts, Color(0, 0, 0, 0.25), 5.0)
			draw_set_transform(Vector2.ZERO)
			draw_polyline(pts, wire.darkened(0.3), 6.0)
			draw_polyline(pts, wire.lightened(0.15), 2.5)
			draw_circle(c, 6.0, Color("e8c878"))
		for q: Array in names: middle(q[0], q[1], 17, q[2])


class Tone extends Mini:
	## Says the time, nice and level, six times. The marker goes round, and he speaks when it's at the top.
	var said := 0
	var turn := 0.0
	var word := "Three. Seventeen. And ten seconds."
	var tries := 0

	func matters() -> int: return 1

	func auto() -> void:
		said = 6
		end(1.0)

	func step(dt: float) -> void:
		if ended: return
		var was := turn
		turn = fmod(turn + dt * Settings.by(0.36, 0.48), 1.0)
		if turn < was: Sound.play("tick", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if not Mini.pressed(e): return
		get_viewport().set_input_as_handled()
		tries += 1
		var off := minf(turn, 1.0 - turn)
		if off < Settings.by(0.1, 0.07):
			said += 1
			Sound.play("beep")
			word = ["", "Three. Seventeen. And twenty seconds.", "Three. Seventeen. And THIRTY seconds.", "Three. Seventeen. It's nearly eighteen. Don't get excited.", "Three. Seventeen. And fifty seconds. I'm fine. I'm level.", "Three. Eighteen. PRECISELY.", "At the tone. At the tone. AT THE TONE."][said]
			if said == 6: end(clampf(6.0 / tries, 0.3, 1.0), 1.6)
		else:
			Sound.play("bonk", -8.0)
			word = ["That was early. I've made it early. For everybody.", "Late. There's an egg somewhere that's ruined.", "Level, baby."][tries % 3]

	func _draw() -> void:
		frame("AT THE TONE", "%s when the hand's at the top" % Controls.key("use"))
		var c := area.get_center() + Vector2(0, -20)
		Solid.piece(self, "dial", c, Vector2(156, 156), func(k: Solid) -> void:
			k.disc(Vector2.ZERO, 144, Color("f4eedc"))
			k.draw_arc(Vector2.ZERO, 144, 0, TAU, 24, Color("a8844a"), 16.0))
		var w := Settings.by(0.1, 0.07) * TAU
		draw_arc(c, 124.0, -PI / 2 - w, -PI / 2 + w, 20, Color("5ab87a"), 16.0)
		for i in 12: draw_line(c + Vector2.from_angle(i * TAU / 12) * 112, c + Vector2.from_angle(i * TAU / 12) * 128, Color("3a3040"), 3.0)
		draw_line(c, c + Vector2.from_angle(-PI / 2 + turn * TAU) * 118, Color("b8443a"), 5.0)
		draw_circle(c, 9.0, Color("3a3040"))
		for i in 6: draw_circle(Vector2(area.get_center().x - 75 + i * 30, area.position.y + 74), 9.0, UI.GREEN if i < said else UI.LINE)
		middle(Vector2(area.get_center().x, area.end.y - 62), "\"" + word + "\"", 25, UI.AMBER)

class_name EscapedGames
extends RefCounted
## SPOILERS. The two small games of The Human Has Escaped (escaped.gd): which way it went, and walking it home past everybody.


static func play(which: String) -> Mini:
	match which:
		"which": return Which.new()
		"easy": return Easy.new()
	return null


## The Human: four wheels, hard shell. `ask` is what it's doing: 0 winking, 1 honking, 2 the wipers, 3 lights out, or -1.
static func human(m: Mini, c: Vector2, k: float, doing := -1, heads := 0.0) -> void:
	var skin := Color("8a5a4a")
	m.draw_set_transform(c + (Vector2(0, sin(m.t * 40.0) * 3.0) if doing == 1 else Vector2.ZERO), 0.0, Vector2.ONE * k)
	for sx: float in [-1.0, 1.0]: m.draw_rect(Rect2(sx * 84 - 17, 44, 34, 38), Color("1c1c22"))
	if heads > 0.0: # who's in it
		for i in 2:
			m.draw_circle(Vector2(-34 + i * 68, -108 + 44.0 * (1.0 - heads)), 21, Color("e6b498") if i == 0 else Color("98b8a4"))
			m.draw_arc(Vector2(-34 + i * 68, -112 + 44.0 * (1.0 - heads)), 21, PI, TAU, 14, Color("a8a29c") if i == 0 else Color("e8c070"), 11)
		for i in 4: m.draw_circle(Vector2(-34, -108 + 44.0 * (1.0 - heads)) + Vector2.from_angle(PI + 0.3 + i * 0.85) * 25.0, 6.5, Color("e88aa8") if i % 2 else Color("8ac0d8")) # Mom's curlers
	m.draw_colored_polygon([Vector2(-70, -84), Vector2(70, -84), Vector2(92, -18), Vector2(-92, -18)], skin.lightened(0.06))
	m.draw_colored_polygon([Vector2(-61, -76), Vector2(61, -76), Vector2(79, -22), Vector2(-79, -22)], Color("26333c"))
	m.draw_line(Vector2(0, -75), Vector2(0, -62), Color("8a8e98"), 2)
	m.draw_colored_polygon([Vector2(0, -64), Vector2(11, -44), Vector2(-11, -44)], Color("4a9a5a")) # it's got a little tree in it
	var w := sin(m.t * 9.0) * 0.9 if doing == 2 else -1.25
	for sx: float in [-1.0, 1.0]: m.draw_line(Vector2(sx * 36 - 6, -22), Vector2(sx * 36 - 6, -22) + Vector2.from_angle(-PI / 2 + w) * 46, Color("0c0e10"), 5)
	if doing == 2:
		for i in 4: m.draw_circle(Vector2(-60 + i * 40, -60 + fposmod(m.t * 70.0 + i * 19, 44.0)), 4, Color("8ad0ff"))
	m.draw_rect(Rect2(-104, -20, 208, 66), skin)
	m.draw_rect(Rect2(-104, 40, 208, 14), Color("b8bcc4"))
	for i in 6: m.draw_line(Vector2(-40, -4 + i * 8), Vector2(40, -4 + i * 8), Color("5a3a30"), 3)
	for sx: float in [-1.0, 1.0]:
		var wink := doing == 0 and sx > 0.0 and fposmod(m.t, 0.5) < 0.26
		var lit := doing != 3 and not wink
		if lit: m.draw_circle(Vector2(sx * 72, 12), 34, Color(1.0, 0.95, 0.7, 0.22))
		m.draw_circle(Vector2(sx * 72, 12), 22, Color("fff2c0") if lit else Color("5a5448"))
		if not lit: m.draw_line(Vector2(sx * 72 - 18, 12), Vector2(sx * 72 + 18, 12), Color("2a2420"), 4)
		m.draw_rect(Rect2(sx * 98 - 5, -10, 10, 18), Color("ffb040") if doing == 0 and sx > 0.0 and fposmod(m.t, 0.5) < 0.26 else Color("8a5a2a"))
	m.draw_set_transform(Vector2.ZERO)


# ================================================================ which way did it go?

class Which extends Mini:
	## What's on the ground says which of three roads it took. He's right about the road every time, and wrong about why.
	const KEYS := ["g_left", "g_up", "g_right"]
	## [what's on the ground, [the three roads], which it was, what he makes of it, what Zib makes of it]
	const FORKS := [
		["It put its blinker on, back there. For a whole block.", ["A shortcut, across a lawn", "A road with a STOP sign", "An alley. \"NO ENTRY\""], 1, "Norb: \"It stopped. At a stop sign. It's a creature of habit.\""],
		["A drip of cheese sauce. Only one. There's something in the back that mustn't tip.", ["Nine speed bumps", "A flight of stairs", "The long way. It's flat"], 2, "Norb: \"It's keeping level. It must be hurt.\""],
		["Somebody heard it go \"WOO\". It got lower, and lower.", ["Down. It's a long hill", "Up. It's a long hill", "Flat. There's a bench"], 0, "Norb: \"It howls when it falls. Poor thing.\""],
		["There are flowers all over. And there's not one petal on the ground.", ["A flower bed. It's been flattened", "A road that goes AROUND a flower bed", "A wall, with a hole in it"], 1, "Norb: \"It went AROUND them. It's a plant eater.\""],
		["It's late. It's turned its big lights down to the little ones.", ["A street with a brass band on it", "A building site. All night", "A street where everybody's asleep"], 2, "Norb: \"It doesn't want to be seen.\" Zib: \"Or it's being nice.\""],
		["There's a cone here. Somebody knocked it over, and then stood it back up.", ["A row of cones. All standing up", "A row of cones. All lying down", "No cones. There's a sign: \"CONES WANTED\""], 0, "Norb: \"It's got hands.\" Zib: \"It's got manners.\""],
		["The green drips have stopped. It's run out of goo.", ["Up, to the goo station", "Down, to the lookout", "Up, to the clock tower"], 1, "Norb: \"It could only roll. It's down there. It's at the lookout.\""]]
	var order: Array = []
	var way: Array = []
	var n := 0
	var good := 0
	var show_ := 0.0
	var pick_ := -1
	var out: Array = []
	var said := ""

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func begin() -> void:
		order = range(FORKS.size() - 1)
		order.shuffle()
		order = order.slice(0, 5) + [FORKS.size() - 1]
		_deal()

	func _deal() -> void:
		way = [0, 1, 2]
		way.shuffle()
		out = []
		pick_ = -1
		said = ""

	func rect(i: int) -> Rect2: return Rect2(area.position + Vector2(24 + i * 280, 250), Vector2(272, 150))

	func step(dt: float) -> void:
		if ended or t < 0.8 or show_ <= 0.0: return
		show_ -= dt
		if show_ > 0.0: return
		if pick_ < 0: # that wasn't it. The others are still there
			said = ""
			return
		if n >= order.size() - 1:
			show_ = 9.0
			end(clampf(1.0 - 0.12 * (n + 1 - good), 0.3, 1.0), 0.2)
			return
		n += 1
		_deal()

	func _go(i: int) -> void:
		if i in out: return
		if way[i] == FORKS[order[n]][2]:
			pick_ = i
			if out.is_empty(): good += 1
			said = FORKS[order[n]][3]
			show_ = 3.0
			Sound.play("good", -6.0)
		else:
			out.append(i)
			said = ["Zib: \"There's nothing down here. It's very CLEAN nothing.\"", "Norb: \"No tracks. Back up. Mind the net.\"", "Zib: \"I don't think it'd LIKE this one.\""][(n + out.size()) % 3]
			show_ = 1.6
			Sound.play("bonk", -8.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or show_ > 0.0: return
		for i in 3:
			if e.is_action_pressed(KEYS[i]) or e is InputEventMouseButton and Mini.pressed(e) and rect(i).has_point(mouse_at(e)):
				_go(i)
				get_viewport().set_input_as_handled()
				return

	func _draw() -> void:
		frame("WHICH WAY DID IT GO?", "Left, up or right, for the road it took.")
		for i in order.size(): draw_circle(area.position + Vector2(716 + i * 24, 32), 7, UI.GREEN if i < n or i == n and pick_ >= 0 else Color("33383a"))
		var r := Rect2(area.position + Vector2(24, 62), Vector2(832, 176))
		draw_rect(r, Color("5a4e70"))
		for i in 9: draw_rect(Rect2(r.position + Vector2(12 + i * 92, 96 + (i % 2) * 34), Vector2(72, 24)), Color("63567a"))
		var c := r.position + Vector2(416, 176) # three roads from here
		for i in 3: draw_colored_polygon([c + Vector2(-46 + (i - 1) * 6, -76), c + Vector2(46 + (i - 1) * 6, -76), c + Vector2((i - 1) * 280 + 58, 12), c + Vector2((i - 1) * 280 - 58, 12)], Color("a394b8"))
		for sx: float in [-1.0, 1.0]: # and what it left behind it
			for k in 3: draw_line(Vector2(r.position.x + 416 + sx * 26, r.position.y + 92 + k * 13), Vector2(r.position.x + 416 + sx * 26, r.position.y + 100 + k * 13), Color("4a4060"), 12)
		draw_rect(Rect2(r.position, Vector2(832, 84)), Color(0, 0, 0, 0.55))
		var words: String = FORKS[order[n]][0]
		var cut := words.length()
		if words.length() > 52: # over two lines
			cut = words.rfind(" ", int(words.length() * 0.56))
		middle(r.position + Vector2(416, 38 if cut < words.length() else 52), words.substr(0, cut), 25, UI.TEXT, Kit.bold)
		if cut < words.length(): middle(r.position + Vector2(416, 70), words.substr(cut + 1), 25, UI.TEXT, Kit.bold)
		for i in 3:
			var b := rect(i)
			var bad := i in out
			draw_rect(b, Color("3a3248") if not bad else Color("211e28"))
			draw_rect(b, UI.GREEN if pick_ == i else UI.LINE, false, 4 if pick_ == i else 2)
			var top := b.position + Vector2(136, 38)
			draw_colored_polygon([[top + Vector2(-20, 0), top + Vector2(12, -18), top + Vector2(12, 18)], [top + Vector2(0, -18), top + Vector2(20, 14), top + Vector2(-20, 14)], [top + Vector2(20, 0), top + Vector2(-12, -18), top + Vector2(-12, 18)]][i], UI.AMBER if not bad else Color("4a4650"))
			var l: Array = _two(FORKS[order[n]][1][way[i]])
			for k in l.size(): middle(b.position + Vector2(136, 92 + k * 28 + (14 if l.size() == 1 else 0)), l[k], 21, UI.TEXT if not bad else Color("8a8690"), Kit.bold)
		middle(area.position + Vector2(440, 446), said, 21, UI.AMBER if pick_ >= 0 or said == "" else Color("ff8a6a"), Kit.bold)

	## In two lines, if it won't go in one.
	func _two(w: String) -> Array:
		if w.length() <= 22: return [w]
		var at := w.find(" ", w.length() / 2 - 2)
		return [w] if at < 0 else [w.substr(0, at), w.substr(at + 1)]


# ================================================================ easy, boy

class Easy extends Mini:
	## Everybody thinks it's an animal. He's out in front with his hand up, and there are two mothers under the dashboard, and four things it can do.
	const KEYS := ["g_left", "g_up", "g_right", "g_down"]
	const CAN := ["WINK", "HONK", "WIPERS", "LIGHTS OUT"]
	const SAYS := ["\"It WINKED at me!\"", "\"It SPOKE!\"", "\"Oh, it's having a little cry.\"", "\"Shh. It's shut its eyes.\""]
	## [what somebody shouts, which it is]
	const WANT := [["\"Does it LIKE me?\"", 0], ["\"Make it say something!\"", 1], ["\"Is it sad?\"", 2], ["\"Look at that. It's tired.\"", 3],
		["\"I think it's got a secret.\"", 0], ["\"My husband's a little deaf. Is it real?\"", 1], ["\"It's got something in its EYE!\"", 2], ["\"It's STARING at my baby!\"", 3],
		["\"Which way's it going to turn?\"", 0], ["\"There's a duck in the road!\"", 1], ["\"It's homesick. Look at its little face.\"", 2], ["\"Shh! This is a BEDROOM street!\"", 3]]
	const TURNS := 9
	var order: Array = []
	var n := 0
	var good := 0
	var left := 0.0
	var show_ := 0.0
	var did := -1
	var right_ := false
	var said := ""
	var nets := 0.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func wait_() -> float: return Settings.by(9.0, 5.5) - n * 0.2

	func begin() -> void:
		var a := range(4) # one of each to begin with, and then anything
		a.shuffle()
		var b := range(4, WANT.size())
		b.shuffle()
		order = a + b.slice(0, TURNS - 4)
		left = wait_()

	func rect(i: int) -> Rect2: return Rect2(area.position + Vector2(24 + i * 210, 392), Vector2(202, 58))

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		nets = move_toward(nets, 0.0 if show_ <= 0.0 or right_ else 1.0, dt * 3.0)
		if show_ > 0.0:
			show_ -= dt
			if show_ > 0.0: return
			if n >= TURNS - 1:
				show_ = 9.0
				said = "\"Good boy. GOOD Human.\""
				Sound.play("win" if good >= 7 else "ding")
				end(clampf(float(good) / TURNS, 0.2, 1.0), 1.6)
				return
			n += 1
			did = -1
			said = ""
			left = wait_()
			return
		left -= dt
		if left <= 0.0: _go(-1)

	func _go(i: int) -> void:
		did = i
		show_ = 2.0
		var want: int = WANT[order[n]][1]
		right_ = i == want
		if right_:
			good += 1
			said = SAYS[i]
		else: said = "Norb: \"It's SHY! It's just very shy! Put the nets down!\"" if i < 0 else "Norb: \"That's just how it says HELLO! Put the nets DOWN!\""
		Sound.play(["tick", "horn", "squeak", "clunk"][i] if i >= 0 else "alert", -6.0)
		Sound.play("good" if right_ else "bonk", -9.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or show_ > 0.0: return
		for i in 4:
			if e.is_action_pressed(KEYS[i]) or e is InputEventMouseButton and Mini.pressed(e) and rect(i).has_point(mouse_at(e)):
				_go(i)
				get_viewport().set_input_as_handled()
				return

	func _draw() -> void:
		frame("EASY, BOY", "Left to wink, up to honk, right for the wipers, down for lights out.")
		var r := Rect2(area.position + Vector2(20, 58), Vector2(840, 262))
		draw_rect(r, Color("2c2440"))
		var go := (n + clampf(1.0 - left / wait_(), 0.0, 1.0)) * 60.0 # the street goes by behind it
		for i in 8:
			var x := fposmod(i * 130.0 - go, 1040.0) - 100.0
			var h := 90.0 + (i * 37) % 60
			var a := Rect2(r.position + Vector2(x, 176 - h), Vector2(92, h)).intersection(r)
			if a.has_area(): draw_rect(a, Color("40365c"))
			var w := Rect2(r.position + Vector2(x + 34, 196 - h), Vector2(22, 22)).intersection(r)
			if w.has_area(): draw_rect(w, Color("e8c070") if i % 3 else Color("5a4e78"))
		draw_rect(Rect2(r.position + Vector2(0, 176), Vector2(840, 86)), Color("8a7ca0"))
		for i in 8: # everybody's come out to look. With nets, in case
			var p := r.position + Vector2(52 + i * 105, 168)
			if i in [3, 4]: continue
			draw_circle(p + Vector2(0, -20 + sin(t * 3.0 + i) * 2.0), 19, Color(["8ab0a0", "b890b8", "c8a870", "7a9ac4"][i % 4]).darkened(0.25))
			draw_rect(Rect2(p + Vector2(-17, -8), Vector2(34, 30)), Color(["8ab0a0", "b890b8", "c8a870", "7a9ac4"][i % 4]).darkened(0.4))
			for k in 1 + i % 3: draw_circle(p + Vector2(-6 * (i % 3) + k * 12, -23), 4, Color("101018"))
			var up := Vector2(16, 6 - 50.0 * nets)
			draw_line(p + Vector2(16, 14), p + up, Color("c8b088"), 4)
			draw_arc(p + up + Vector2(0, -13), 13, 0, TAU, 16, Color("c8b088"), 3)
		EscapedGames.human(self, r.position + Vector2(470, 178), 0.95, did if show_ > 0.0 and not ended else -1)
		var h := r.position + Vector2(270, 190 + sin(t * 5.0) * 2.0) # him, out in front, with his hand up
		CoverGames.hump(self, h + Vector2(0, 42), 34, r.end.y - 6, Color("2b2a30"))
		draw_circle(h + Vector2(0, -8), 19, Color("6a4a2c")); draw_circle(h + Vector2(0, -14), 17, Color("ecc4aa"))
		draw_rect(Rect2(h + Vector2(-27, -30), Vector2(54, 5)), Color("26242c")); draw_rect(Rect2(h + Vector2(-16, -46), Vector2(32, 17)), Color("26242c"))
		draw_line(h + Vector2(26, 26), h + Vector2(66, 0), Color("2b2a30"), 13); draw_circle(h + Vector2(70, -3), 9, Color("ecc4aa"))
		if ended or show_ <= 0.0 or n < TURNS:
			middle(area.position + Vector2(440, 356), said if said != "" else WANT[order[n]][0], 25, (UI.GREEN if right_ or ended else Color("ff8a6a")) if said != "" else UI.TEXT, Kit.bold)
		if show_ <= 0.0 and not ended: bar(area.position + Vector2(320, 370), 240, clampf(left / wait_(), 0.0, 1.0), UI.AMBER)
		for i in 4:
			var b := rect(i)
			var on := did == i and show_ > 0.0 and not ended
			draw_rect(b, Color("2a3032") if not on else Color("3a4a40"))
			draw_rect(b, UI.LINE if not on else UI.GREEN, false, 2)
			var p := b.position + Vector2(26, 29)
			draw_colored_polygon([[p + Vector2(-11, 0), p + Vector2(7, -10), p + Vector2(7, 10)], [p + Vector2(0, -11), p + Vector2(11, 8), p + Vector2(-11, 8)], [p + Vector2(11, 0), p + Vector2(-7, -10), p + Vector2(-7, 10)], [p + Vector2(0, 11), p + Vector2(11, -8), p + Vector2(-11, -8)]][i], UI.AMBER)
			middle(b.position + Vector2(118, 37), CAN[i], 21, UI.TEXT, Kit.bold)

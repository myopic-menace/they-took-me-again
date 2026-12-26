class_name LockGames
## The puzzles at Locked In (lockedroom.gd). Each one's a dictionary {sort, col, digit, done, card, ...}, made by make(), and keeps how far he's got.
## All of them can be walked away from, and the clock runs while he looks.

## What each is called, and what it says along the bottom.
const SORTS := {
	"fuse": ["The fuse box", "%s to move, %s flips a light, and the ones beside it. Get them all on."],
	"tiles": ["The broken picture", "%s to move, %s turns a piece. It's a picture of a number."],
	"safe": ["The safe", "%s turns the dial, %s picks. The right pictures, in the right order."],
	"books": ["The bookshelf", "%s to move along, %s pulls a book. Only one of them's hollow."],
	"liars": ["The four portraits", "%s to move, %s looks behind one. ONE of them is telling the truth."],
	"clock": ["The stopped clock", "%s sets the hands, %s when it's right."],
	"count": ["The busy painting", "%s changes the number, %s when he's sure."]}
const PICS := ["moon", "star", "fish", "hat", "eye", "key", "bolt", "drop"]
const TINTS := [["RED", "c8403a"], ["BLUE", "3a6ac8"], ["GREEN", "3a8a4a"], ["YELLOW", "e0b830"], ["PINK", "e88ab0"], ["WHITE", "e8e4dc"], ["BROWN", "7a4e2c"], ["ORANGE", "e07a2a"], ["PURPLE", "7a4aa8"], ["GRAY", "8a9098"]]
const HOURS := ["Twelve", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven"]
const PAST := ["o'clock", "five past", "ten past", "quarter past", "twenty past", "twenty-five past", "half past", "twenty-five to", "twenty to", "quarter to", "ten to", "five to"]
const WHO := ["THE COUNT", "THE AUNT", "THE CAPTAIN", "THE TWIN"]
## The numbers, five wide and seven down.
const BITS := ["01110 10001 10011 10101 11001 10001 01110", "00100 01100 00100 00100 00100 00100 01110", "01110 10001 00001 00110 01000 10000 11111", "11110 00001 00001 01110 00001 00001 11110", "00010 00110 01010 10010 11111 00010 00010", "11111 10000 11110 00001 00001 10001 01110", "00110 01000 10000 11110 10001 10001 01110", "11111 00001 00010 00100 01000 01000 01000", "01110 10001 10001 01110 10001 10001 01110", "01110 10001 10001 01111 00001 00010 01100"]


static func play(p: Dictionary, card: bool) -> Mini:
	return {"fuse": Fuse, "tiles": Tiles, "safe": Safe, "books": Books, "liars": Liars, "clock": Clock, "count": Count}[p.sort].new({"p": p, "card": card})


static func at_time(h: int, m: int) -> String:
	if m == 0: return "%s o'clock" % HOURS[h % 12]
	var words: String = PAST[m]
	return "%s %s" % [words[0].to_upper() + words.substr(1), HOURS[(h + (1 if m > 6 else 0)) % 12].to_lower()]


## Fills in the rest of one. `hard` is 0 to 2, and goes up as he gets the hang of the place.
static func make(p: Dictionary, hard: int) -> void:
	match p.sort:
		"fuse":
			var n := 3 if hard < 2 else 4
			p["n"] = n
			p["on"] = []
			for i in n * n: p.on.append(true)
			var l := range(n * n)
			l.shuffle()
			for i in 3 + hard: flip(p, l[i])
			if p.on.all(func(b: bool) -> bool: return b): flip(p, l[0])
		"tiles":
			p["turn"] = []
			for i in 9: p.turn.append(randi() % 4)
			if tiled(p): p.turn[4] = (int(p.turn[4]) + 1) % 4
			if tiled(p): p.turn[1] = (int(p.turn[1]) + 1) % 4
		"safe":
			var l := range(PICS.size())
			l.shuffle()
			p["code"] = l.slice(0, 3 if hard < 2 else 4)
			p["got"] = 0
			p.card = "%s." % ", ".join(p.code.map(func(i: int) -> String: return PICS[i].capitalize()))
		"books":
			var l := range(TINTS.size())
			l.shuffle()
			p["books"] = l
			var at := randi() % l.size()
			var words := "Start at the %s one." % TINTS[l[at]][0]
			for i in 2 + hard:
				var to := at
				while to == at or absi(to - at) > 5: to = randi() % l.size()
				words += " %s %d." % ["Right" if to > at else "Left", absi(to - at)]
				at = to
			p["right"] = at
			p.card = words
		"liars":
			while true: # deal it until there's only one answer
				var say: Array = []
				for i in 4:
					var about := randi() % 4
					say.append([about, randf() < 0.5]) # it's them, or it isn't
				var fits := range(4).filter(func(k: int) -> bool: return truths(say, k) == 1)
				if fits.size() == 1:
					p["say"] = say
					p["right"] = fits[0]
					break
		"clock":
			var h := randi() % 12
			var m := randi() % 12
			p["h"] = h
			p["m"] = m
			p["at"] = [12 - h if h != 6 else 3, (m + 5) % 12]
			var off := randi() % 3 if hard > 0 else 0
			p.card = "\"%s.\"" % at_time(h, m) if off == 0 else "\"%s, on the hall clock. The hall clock's an hour %s.\"" % [at_time(posmod(h + (1 if off == 1 else -1), 12), m), "FAST" if off == 1 else "SLOW"]
		"count":
			var l := range(5)
			l.shuffle()
			p["ask"] = l[0]
			p["things"] = []
			var cells := range(40)
			cells.shuffle()
			var many: Array = [p.digit, randi_range(3, 9), randi_range(3, 8), randi_range(2, 6), randi_range(1, 5)]
			var c := 0
			for i in 3 + hard:
				for j in many[i]:
					if c < 40: p.things.append([l[i], cells[c], randf_range(-0.4, 0.4), randi() % 6, randf_range(0.75, 1.15)])
					c += 1
			p["at"] = 5
			p.card = "How many %s?" % ["MOONS", "STARS", "FISH", "HATS", "EYES"][l[0]]


static func flip(p: Dictionary, i: int) -> void:
	var n: int = p.n
	for q: Vector2i in [Vector2i.ZERO, Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		var at := Vector2i(i % n, i / n) + q
		if at.x >= 0 and at.y >= 0 and at.x < n and at.y < n: p.on[at.y * n + at.x] = not p.on[at.y * n + at.x]


## How many of the four would be telling the truth, if it's behind k.
static func truths(say: Array, k: int) -> int:
	return say.filter(func(q: Array) -> bool: return (q[0] == k) == q[1]).size()


## One dot of the number on the tiles, nine by nine.
static func dot(d: int, x: int, y: int) -> bool:
	return x >= 2 and x < 7 and y >= 1 and y < 8 and BITS[d].split(" ")[y - 1][x - 2] == "1"


## The same dot, once the tile it's on has been turned.
static func turned(p: Dictionary, x: int, y: int) -> bool:
	var i := (y / 3) * 3 + x / 3
	var q := Vector2i(x % 3, y % 3)
	for k in int(p.turn[i]): q = Vector2i(q.y, 2 - q.x)
	return dot(p.digit, (x / 3) * 3 + q.x, (y / 3) * 3 + q.y)


static func tiled(p: Dictionary) -> bool:
	for y in 9: for x in 9: if turned(p, x, y) != dot(p.digit, x, y): return false
	return true


## For the robot: what's wrong with it, if anything.
## The words on a card go in one line, on a card as wide as they need: CARD at most, and that's nearly the whole page.
const CARD := 816.0
static func card_px(words: String) -> int: return Mini.fit(Kit.hand, words, 25, CARD)
static func card_wide(words: String) -> float: return Kit.hand.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, card_px(words)).x


## What one of the portraits says, and how big, so that it's never more than three lines.
static func says(p: Dictionary, i: int) -> String:
	var q: Array = p.say[i]
	if int(q[0]) == i: return "\"It's behind me.\"" if q[1] else "\"It isn't behind me.\""
	return "\"It's behind %s.\"" % WHO[int(q[0])] if q[1] else "\"It isn't behind %s.\"" % WHO[int(q[0])]


static func says_px(words: String) -> int: return Mini.fit(Kit.ui, words, 22, 188.0, 88.0)


## What there's no room for on it, or "". The robot asks, with large text and without.
static func spills(p: Dictionary) -> String:
	if p.sort == "safe": return "" if p.code.size() * 82 <= 340 else "too many pictures" # they're drawn, not written
	if p.card != "" and card_wide(p.card) > CARD: return p.card
	if p.sort == "liars":
		for i in 4:
			var words := says(p, i)
			if Kit.ui.get_multiline_string_size(words, HORIZONTAL_ALIGNMENT_CENTER, 188.0, says_px(words)).y > 88.0: return words
	return ""


static func check(p: Dictionary) -> String:
	match p.sort:
		"fuse": if p.on.all(func(b: bool) -> bool: return b): return "already lit"
		"tiles": if tiled(p): return "already done"
		"books": if p.right < 0 or p.right >= 10: return "off the shelf"
		"clock": if p.at[0] % 12 == p.h and p.at[1] == p.m: return "already right"
		"count": if p.things.filter(func(q: Array) -> bool: return q[0] == p.ask).size() != p.digit: return "miscounted"
	return ""


static func pic(m: Mini, which: int, at: Vector2, k: float, c: Color, turn := 0.0) -> void:
	m.draw_set_transform(at, turn, Vector2(k, k))
	match PICS[which]:
		"moon": m.draw_colored_polygon(_moon(), c)
		"star":
			var l := PackedVector2Array()
			for i in 10: l.append(Vector2.from_angle(-PI / 2 + i * TAU / 10) * (22.0 if i % 2 == 0 else 9.0))
			m.draw_colored_polygon(l, c)
		"fish":
			m.draw_circle(Vector2(-3, 0), 13, c); m.draw_colored_polygon(PackedVector2Array([Vector2(6, 0), Vector2(23, -12), Vector2(23, 12)]), c); m.draw_circle(Vector2(-9, -3), 2.5, Color("16161a"))
		"hat": m.draw_rect(Rect2(-23, 7, 46, 6), c); m.draw_rect(Rect2(-13, -14, 26, 22), c); m.draw_rect(Rect2(-13, 1, 26, 5), c.darkened(0.45))
		"eye":
			var l := PackedVector2Array()
			for i in 13: l.append(Vector2(-22 + i * 3.67, -sin(i * PI / 12) * 14))
			for i in 11: l.append(Vector2(18.3 - i * 3.67, sin((i + 1) * PI / 12) * 14))
			m.draw_colored_polygon(l, c); m.draw_circle(Vector2.ZERO, 8, Color("f4f4ee")); m.draw_circle(Vector2.ZERO, 4.5, Color("16161a"))
		"key": m.draw_arc(Vector2(-11, 0), 8, 0, TAU, 16, c, 5); m.draw_line(Vector2(-3, 0), Vector2(21, 0), c, 5); m.draw_line(Vector2(13, 0), Vector2(13, 9), c, 4); m.draw_line(Vector2(19, 0), Vector2(19, 9), c, 4)
		"bolt": m.draw_colored_polygon(PackedVector2Array([Vector2(5, -22), Vector2(-13, 4), Vector2(-2, 4), Vector2(-6, 22), Vector2(13, -5), Vector2(2, -5)]), c)
		"drop": m.draw_colored_polygon(PackedVector2Array([Vector2(0, -22), Vector2(12, 3), Vector2(-12, 3)]), c); m.draw_circle(Vector2(0, 7), 13, c)
	m.draw_set_transform(Vector2.ZERO)


static func _moon() -> PackedVector2Array:
	var l := PackedVector2Array()
	for i in 15: l.append(Vector2.from_angle(PI * 0.32 + i * PI * 1.36 / 14) * 21)
	for i in 11: l.append(Vector2(9, 0) + Vector2.from_angle(-PI * 0.62 - i * PI * 0.76 / 10) * 17)
	return l


## What they've all got: the clock, the card, a way out, and four ways to move.
class Lock extends Mini:
	var p := {}
	var oops := ""
	var oops_t := 0.0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true
		p = opts.get("p", {})

	func auto() -> void: end(1.0)

	func _enter_tree() -> void: # there's one on the page
		var l: Node = Game.me.ui.get_node_or_null("lk_clock") if Game.me and Game.me.ui else null
		if l: l.hide()

	func step(dt: float) -> void:
		if ended: return
		oops_t -= dt
		LockedRoom.spend(dt)
		if not LockedRoom.live.is_empty() and float(LockedRoom.live.left) <= 0.0: end(0.0)

	func wrong(words: String, cost := 15.0) -> void:
		LockedRoom.spend(cost)
		oops = words + "  -%d" % int(cost)
		oops_t = 1.8
		Sound.play("bad", -4.0)

	func won() -> void: end(1.0, 0.8)
	func move(_d: Vector2i) -> void: pass
	func press() -> void: pass
	func point(_at: Vector2) -> void: pass

	func rolls() -> Array: return ["up", "down", "left", "right"]

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			point(mouse_at(e) - area.position)
			return
		if e.is_action_pressed("g_back"): end(0.0)
		elif e.is_action_pressed("g_left"): move(Vector2i.LEFT)
		elif e.is_action_pressed("g_right"): move(Vector2i.RIGHT)
		elif e.is_action_pressed("g_up"): move(Vector2i.UP)
		elif e.is_action_pressed("g_down"): move(Vector2i.DOWN)
		elif pressed(e): press()
		else: return
		Sound.play("tick", -10.0)
		get_viewport().set_input_as_handled()

	func page() -> void: # the frame, and what's the same on every one
		var q: Array = LockGames.SORTS[p.sort]
		corner = false # there's something there already
		frame(q[0].to_upper(), q[1] % [Controls.key("move"), Controls.key("use")] + "   %s to leave it" % Controls.key("back"))
		top()

	func top() -> void:
		var left := float(LockedRoom.live.get("left", 0.0))
		draw_string(Kit.title, area.position + Vector2(660, 44), LockedRoom.clock(), HORIZONTAL_ALIGNMENT_RIGHT, 196, 38, ConGames.RED if left < 60.0 else UI.AMBER)
		draw_rect(Rect2(area.position + Vector2(2, 58), Vector2(876, 420)), Color("26221f"))

	func foot() -> void: # the card, or that there ought to be one
		var c := Color(LockedRoom.COLORS[int(p.col)][1])
		if ended and p.get("done", false) == false and _won: middle(area.position + Vector2(440, 456), "%s is %d" % [LockedRoom.COLORS[int(p.col)][0], p.digit], 34, c, Kit.title)
		elif oops_t > 0.0: middle(area.position + Vector2(440, 454), oops, 25, ConGames.RED, Kit.bold)
		elif p.card != "":
			if o.get("card", false): _card()
			else: middle(area.position + Vector2(440, 454), "I'm missing something. There'll be a card.", 23, UI.DIM)

	func _card() -> void:
		var wide := maxf(700.0, LockGames.card_wide(p.card) + 32.0)
		draw_rect(Rect2(area.position + Vector2(440 - wide / 2.0, 424), Vector2(wide, 46)), Color("f0e8d4"))
		middle(area.position + Vector2(440, 456), p.card, LockGames.card_px(p.card), Color("2a3a6a"), Kit.hand)

	var _won := false
	func done() -> void:
		_won = true
		won()


class Fuse extends Lock:
	var at_ := 0

	func spot(i: int) -> Vector2:
		var n: int = p.n
		var gap: float = 330.0 / n
		return Vector2(440 - 165 + gap * (i % n + 0.5), 78 + gap * (i / n + 0.5))

	func move(d: Vector2i) -> void:
		var n: int = p.n
		at_ = posmod(at_ / n + d.y, n) * n + posmod(at_ % n + d.x, n)

	func point(at: Vector2) -> void: for i in p.on.size(): if at.distance_to(spot(i)) < 160.0 / p.n: at_ = i

	func press() -> void:
		LockGames.flip(p, at_)
		Sound.play("clunk", -8.0)
		if p.on.all(func(b: bool) -> bool: return b): done()

	func _draw() -> void:
		page()
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(262, 64), Vector2(356, 358)), Color("6a727c"), 0, Color("4a5058"), 12.0)
		var r: float = 130.0 / int(p.n)
		for i in p.on.size():
			var c := a + spot(i)
			if p.on[i]: draw_circle(c, r * 1.25, Color(1, 0.85, 0.45, 0.25))
			var lit: bool = p.on[i]
			Solid.piece(self, "bulb %s" % lit, c, Vector2(r, r), func(k: Solid) -> void:
				k.disc(Vector2.ZERO, r * 0.98, Color("3a3e46"))
				k.draw_circle(Vector2.ZERO, r * 0.8, Color("ffe08a") if lit else Color("4a4c54")))
			draw_circle(c + Vector2(-r, -r) * 0.28, r * 0.16, Color(1, 1, 1, 0.7 if lit else 0.2))
			if i == at_: draw_arc(c, r + 7, 0, TAU, 32, UI.GREEN, 4)
		foot()


class Tiles extends Lock:
	var at_ := 4

	func move(d: Vector2i) -> void: at_ = posmod(at_ / 3 + d.y, 3) * 3 + posmod(at_ % 3 + d.x, 3)
	func spot(i: int) -> Vector2: return Vector2(272 + (i % 3) * 114, 72 + (i / 3) * 114)
	func point(at: Vector2) -> void: for i in 9: if Rect2(spot(i), Vector2(110, 110)).has_point(at): at_ = i

	func press() -> void:
		p.turn[at_] = (int(p.turn[at_]) + 1) % 4
		Sound.play("clunk", -10.0, 1.3)
		if LockGames.tiled(p): done()

	func _draw() -> void:
		page()
		Solid.table(self, Rect2(area.position + Vector2(258, 58), Vector2(364, 364)), Color("4a4642"), 13, Color("6a645c"), 11.0)
		var c := Color(LockedRoom.COLORS[int(p.col)][1])
		for i in 9:
			var s := area.position + spot(i)
			var on: Array = range(9).map(func(q: int) -> bool: return LockGames.turned(p, (i % 3) * 3 + q % 3, (i / 3) * 3 + q / 3))
			Solid.piece(self, "tile %s" % str(on), s + Vector2(54, 54), Vector2(55, 55), func(k: Solid) -> void:
				k.draw_rect(Rect2(-54, -54, 108, 108), Color("3a3634"))
				k.deep = 8.0
				for q in 9: k.draw_rect(Rect2(Vector2(q % 3, q / 3) * 35.0 - Vector2(51, 51), Vector2(32, 32)), c if on[q] else Color("5a5650")))
			if i == at_: draw_rect(Rect2(s - Vector2(2, 2), Vector2(112, 112)), UI.GREEN, false, 4)
		foot()


class Safe extends Lock:
	var at_ := 0
	var spin := 0.0

	func step(dt: float) -> void:
		super(dt)
		spin = lerp_angle(spin, -at_ * TAU / 8.0, 1.0 - exp(-dt * 14.0))

	func move(d: Vector2i) -> void: at_ = posmod(at_ + (d.x if d.x != 0 else d.y), 8)

	func press() -> void:
		if p.code[int(p.got)] == at_:
			p.got = int(p.got) + 1
			Sound.play("lock", -2.0)
			if p.got >= p.code.size(): done()
			return
		p.got = 0
		wrong("It's gone back to the start.")

	func _draw() -> void:
		page()
		var c := area.position + Vector2(330, 246)
		Solid.table(self, Rect2(area.position + Vector2(126, 66), Vector2(628, 354)), Color("8a929a"), 0, Color("646c76"), 16.0)
		Solid.piece(self, "wheel", c, Vector2(160, 160), func(k: Solid) -> void:
			k.disc(Vector2.ZERO, 152, Color("3a3e46"))
			k.draw_arc(Vector2.ZERO, 150, 0, TAU, 24, Color("5a626c"), 12.0)
			k.disc(Vector2.ZERO, 62, Color("b88e30"))
			k.deep = 40.0
			k.draw_circle(Vector2.ZERO, 50, Color("e8c860")))
		for i in 8: LockGames.pic(self, i, c + Vector2.from_angle(spin - PI / 2 + i * TAU / 8.0) * 110, 1.35, UI.TEXT if i == at_ else Color("9aa2aa"))
		draw_arc(c + Vector2(0, -110), 36, 0, TAU, 28, UI.GREEN, 5)
		for i in p.code.size():
			var s := area.position + Vector2(610, 130 + i * 72)
			Solid.piece(self, "light", s, Vector2(36, 36), func(k: Solid) -> void:
				k.disc(Vector2.ZERO, 31, Color("2a2e36"))
				k.draw_arc(Vector2.ZERO, 31, 0, TAU, 24, Color("646c76"), 7.0))
			if i < int(p.got) or (_won and ended): LockGames.pic(self, p.code[i], s, 1.1, UI.GREEN)
		foot()

	func _card() -> void: # it's pictures
		draw_rect(Rect2(area.position + Vector2(270, 420), Vector2(340, 54)), Color("f0e8d4"))
		for i in p.code.size(): LockGames.pic(self, p.code[i], area.position + Vector2(440 + (i - (p.code.size() - 1) / 2.0) * 82, 447), 1.0, Color("2a3a6a"))


class Books extends Lock:
	var at_ := 0

	func move(d: Vector2i) -> void: at_ = posmod(at_ + d.x, 10)
	func book(i: int) -> Rect2:
		var h := 250.0 + (i * 37 % 5) * 13
		return Rect2(97 + i * 69, 394 - h, 62, h)
	func point(at: Vector2) -> void: for i in 10: if book(i).has_point(at): at_ = i

	func press() -> void:
		if at_ == int(p.right): done()
		else: wrong(Fresh.of(["It's just a book. It's a book about sheep.", "It's a real one. I've read it. It gets sad.", "Not hollow. Just boring."]))

	func _spine(k: Solid, z: Vector2, c: Color) -> void:
		k.m.at(Vector3(0, -z.y / 2.0 * Solid.DOT, -0.3)).cyl(Vector3.ZERO, z.x / 2.0 * Solid.DOT, z.x / 2.0 * Solid.DOT, z.y * Solid.DOT, c, 15, 0, 24)
		for y: float in [30.0, z.y - 36.0]: k.m.cyl(Vector3(0, (z.y - y) * Solid.DOT, 0), (z.x / 2.0 + 1.5) * Solid.DOT, (z.x / 2.0 + 1.5) * Solid.DOT, 0.1, c.darkened(0.35), 0, 0, 24)
		k.m.at()

	func _draw() -> void:
		page()
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(70, 66), Vector2(740, 352)), Color("3a281c"), 17, Color("6a4630"), 18.0)
		for i in 10:
			var r := book(i)
			r.position += a + Vector2(0, -16 if i == at_ else 0)
			var c := Color(LockGames.TINTS[int(p.books[i])][1])
			draw_rect(Rect2(r.position + Vector2(5, 6), r.size), Color(0, 0, 0, 0.3))
			Solid.piece(self, "book %d %s" % [int(r.size.y), c.to_html()], r.get_center(), r.size / 2.0, _spine.bind(r.size, c))
			draw_set_transform(r.position + Vector2(39, r.size.y - 56), -PI / 2)
			draw_string(Kit.bold, Vector2.ZERO, LockGames.TINTS[int(p.books[i])][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 25, c.darkened(0.65) if c.get_luminance() > 0.4 else c.lightened(0.7))
			draw_set_transform(Vector2.ZERO)
			if i == at_: draw_rect(r.grow(3), UI.GREEN, false, 4)
		foot()


class Liars extends Lock:
	const SAT := [{"skin": "e8c4ac", "hair": "26242c", "beard": "tache", "top": "f0ece0", "coat": "1c1c24", "tie": "8a2f36"}, {"skin": "d8a488", "hair": "d8d4cc", "hair_style": "bun", "dress": "a85a7a", "glasses": "16161a", "jowl": 0.5},
		{"skin": "8a5c40", "hair": "7a4a2a", "beard": "full", "top": "2a4a7a", "hat": "cap", "hat_c": "f0ece0"}, {"skin": "e8c4ac", "hair": "26242c", "beard": "tache", "top": "f0ece0", "coat": "1c1c24", "tie": "8a2f36"}]
	var at_ := 0

	func move(d: Vector2i) -> void: at_ = posmod(at_ + d.x, 4)
	func point(at: Vector2) -> void: for i in 4: if Rect2(56 + i * 196, 90, 180, 300).has_point(at): at_ = i

	func press() -> void:
		if at_ == int(p.right): done()
		else: wrong("There's nothing behind it but wall.", 20.0)

	var parlor: Scenery

	func _draw() -> void:
		page()
		var a := area.position
		if parlor == null:
			parlor = Scenery.new(self, Vector2(876, 420), 430, {"tilt": 6.0, "dim": 0.6})
			parlor.wall(Color("6a3a42"), 8)
			parlor.m.box(parlor.wall_at(438, 236, 0.03), Vector3(11.8, 0.12, 0.08), Color("7a4c34"), 1).box(parlor.wall_at(438, 336, 0.01), Vector3(11.8, 2.6, 0.04), Color("4a2a26"), 1)
			for i in 4:
				var b := Rect2(60 + i * 196, 20, 168, 206)
				parlor.panel(b.grow(9), Color("c8a03a"), 0, 0.1).panel(b.grow(3), Color("8a6a20"), 0, 0.11).panel(b, Color(["3a5468", "685038", "38684e", "503868"][i]), 0, 0.12)
		parlor.show(self, a + Vector2(2, 58))
		for i in 4:
			var r := Rect2(a + Vector2(62 + i * 196, 78), Vector2(168, 206))
			var c := r.position + Vector2(84, 92)
			Dolls.bust(self, SAT[i], c, 41.0, {"clip": r, "lids": [0.6, 1.0, 1.0, 0.6][i]})
			if i == 3: draw_rect(Rect2(c + Vector2(26, 12), Vector2(6, 6)), Color("16161a"))
			if i == at_: draw_rect(r.grow(8), UI.GREEN, false, 5)
			middle(r.position + Vector2(84, 242), LockGames.WHO[i], 20, Color("ffe08a"), Kit.bold)
			draw_multiline_string(Kit.ui, r.position + Vector2(-10, 276), LockGames.says(p, i), HORIZONTAL_ALIGNMENT_CENTER, 188, LockGames.says_px(LockGames.says(p, i)), 3, UI.TEXT)
		if oops_t <= 0.0 and not ended: middle(a + Vector2(440, 458), "Only ONE of them is telling the truth.", 24, UI.AMBER, Kit.bold)
		foot()


class Clock extends Lock:
	func move(d: Vector2i) -> void: # the little hand goes with up and down, the big one with left and right
		p.at[0] = posmod(int(p.at[0]) - d.y, 12)
		p.at[1] = posmod(int(p.at[1]) + d.x, 12)

	func press() -> void:
		if int(p.at[0]) % 12 == int(p.h) and int(p.at[1]) == int(p.m): done()
		else: wrong(Fresh.of(["It went \"bong\". It was a WRONG bong.", "Nothing. It's not that time yet."]))

	func _draw() -> void:
		page()
		var c := area.position + Vector2(300, 240)
		Solid.piece(self, "clock", c, Vector2(176, 176), func(k: Solid) -> void:
			k.disc(Vector2.ZERO, 164, Color("f4f0e0"))
			k.draw_arc(Vector2.ZERO, 162, 0, TAU, 24, Color("7a5238"), 22.0)
			for i in 60: if i % 5:
				k._n = 3
				k.draw_circle(Vector2.from_angle(i * TAU / 60.0) * 145, 2, Color("8a8478")))
		for i in 12: middle(c + Vector2.from_angle(-PI / 2 + i * TAU / 12) * 126 + Vector2(0, 11), str(i if i > 0 else 12), 32, Color("2a2628"), Kit.title)
		var m := int(p.at[1]) * TAU / 12.0
		var h := (int(p.at[0]) + int(p.at[1]) / 12.0) * TAU / 12.0
		for q: Array in [[h, 72.0, 13.0, "3a3638"], [m, 108.0, 7.0, "b83a32"]]:
			draw_line(c + Vector2(3, 5), c + Vector2(3, 5) + Vector2.from_angle(q[0] - PI / 2) * q[1], Color(0, 0, 0, 0.2), q[2])
			Solid.turned(self, "hand" + q[3], c, q[0], 1.0, func(k: Solid) -> void:
				k.draw_line(Vector2.ZERO, Vector2(0, -q[1]), Color(q[3]), q[2])
				k.draw_circle(Vector2.ZERO, 11, Color("3a3638")), Rect2(c - Vector2(172, 172), Vector2(344, 344)), {"size": Vector2(130, 260), "low": 125.0, "yaw": 0.0, "pitch": 0.0})
		middle(area.position + Vector2(660, 168), "It says", 24, UI.DIM); middle(area.position + Vector2(660, 238), "%d:%02d" % [int(p.at[0]) if int(p.at[0]) % 12 > 0 else 12, int(p.at[1]) * 5], 62, UI.TEXT, Kit.title)
		middle(area.position + Vector2(660, 290), "Up and down: the hour", 21, UI.DIM); middle(area.position + Vector2(660, 318), "Left and right: the minutes", 21, UI.DIM)
		foot()


class Count extends Lock:
	func move(d: Vector2i) -> void: p.at = posmod(int(p.at) - 1 + (d.x if d.x != 0 else -d.y), 9) + 1

	func press() -> void:
		if not o.get("card", false):
			oops = "How many of WHAT?"
			oops_t = 1.5
			return
		if int(p.at) == int(p.digit): done()
		else: wrong(Fresh.of(["Nope. One of them moved.", "I'll count again. Out loud."]))

	func _draw() -> void:
		page()
		var a := area.position
		Solid.table(self, Rect2(a + Vector2(56, 62), Vector2(608, 358)), Color("24344c"), 15, Color("c8a03a"), 16.0)
		for q: Array in p.things:
			var i := int(q[1])
			LockGames.pic(self, int(q[0]), a + Vector2(108 + (i % 8) * 72 + float(q[2]) * 24, 112 + (i / 8) * 65), float(q[4]), Color(["ff9a8a", "ffe08a", "8ad8b0", "8ac0ff", "e0a8f0", "f4f0e8"][int(q[3])]), float(q[2]))
		draw_rect(Rect2(a + Vector2(700, 160), Vector2(130, 150)), Color("16161a")); draw_rect(Rect2(a + Vector2(700, 160), Vector2(130, 150)), Color(LockedRoom.COLORS[int(p.col)][1]), false, 4)
		middle(a + Vector2(765, 268), str(int(p.at)), 92, UI.TEXT, Kit.title); middle(a + Vector2(765, 150), "^", 30, UI.DIM, Kit.bold); middle(a + Vector2(765, 338), "v", 26, UI.DIM, Kit.bold)
		foot()


class Pad extends Lock:
	## Four numbers. It tells him what he's got, and nothing else.
	var at_ := 0
	var n: Array = [0, 0, 0, 0]

	func begin() -> void: # it's got what he typed last time still in
		n = LockedRoom.live.get("typed", [0, 0, 0, 0])
		LockedRoom.live["typed"] = n

	func auto() -> void: end(1.0)
	func move(d: Vector2i) -> void:
		at_ = posmod(at_ + d.x, 4)
		if d.y != 0: n[at_] = posmod(int(n[at_]) - d.y, 10)
	func point(at: Vector2) -> void: for i in 4: if Rect2(208 + i * 120, 100, 104, 140).has_point(at): at_ = i

	func press() -> void:
		if n == LockedRoom.code():
			_won = true
			end(1.0, 0.9)
		else: wrong(Fresh.of(["It BUZZED at me.", "It went red. I went red.", "Not that. Something LIKE that."]), 20.0)

	func _input(e: InputEvent) -> void:
		if e is InputEventKey and e.pressed and not e.echo and not ended and t > 0.25 and e.keycode >= KEY_0 and e.keycode <= KEY_9:
			n[at_] = e.keycode - KEY_0
			at_ = mini(at_ + 1, 3)
			Sound.play("beep", -8.0)
			get_viewport().set_input_as_handled()
			return
		super(e)

	func _draw() -> void:
		corner = false # there's something there already
		frame("THE KEYPAD", "%s to choose and change, %s to try it   %s to leave it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		top()
		var a := area.position
		var note: bool = LockedRoom.live.get("note", false)
		Solid.table(self, Rect2(a + Vector2(180, 74), Vector2(520, 212)), Color("3a4048"), 0, Color("5a626a"), 12.0)
		for i in 4:
			var r := Rect2(a + Vector2(208 + i * 120, 100), Vector2(104, 140))
			var q: Array = LockedRoom.COLORS[LockedRoom.live.order[i]] if note else ["?", "98a0aa"]
			draw_rect(r, Color("0e1012")); draw_rect(r, UI.GREEN if _won else UI.AMBER if i == at_ else Color(q[1]), false, 5 if i == at_ else 3)
			middle(r.position + Vector2(52, 106), str(int(n[i])), 96, UI.GREEN if _won else UI.TEXT, Kit.title); middle(r.position + Vector2(52, 170), q[0], 23, Color(q[1]), Kit.bold)
		text(a + Vector2(60, 316), "What I know", 23, UI.DIM, Kit.bold)
		var l: Array = LockedRoom.live.ps
		for i in 4:
			var q: Array = LockedRoom.COLORS[l[i].col]
			var r := Rect2(a + Vector2(60 + i * 194, 330), Vector2(178, 64))
			draw_rect(r, Color(1, 1, 1, 0.05)); draw_rect(r, Color(q[1]), false, 2)
			text(r.position + Vector2(14, 41), q[0], 23, Color(q[1]), Kit.bold); draw_string(Kit.title, r.position + Vector2(90, 47), str(l[i].digit) if l[i].done else "?", HORIZONTAL_ALIGNMENT_RIGHT, 72, 42, UI.TEXT if l[i].done else UI.DIM)
		middle(a + Vector2(440, 452), oops if oops_t > 0.0 else "OPEN!" if _won else "" if note else "I don't know what ORDER they go in. There'll be a note.", 25, ConGames.RED if oops_t > 0.0 else UI.GREEN if _won else UI.DIM, Kit.bold)

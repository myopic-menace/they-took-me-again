class_name WvSocks
extends RefCounted
## The board of single socks at Spin Cycle. Two of them always match, somewhere on it: find them, and they go home together.
## Three boards, and then there's one sock left over. How it ends: docs/spoilers/visits-SPOILERS.md.
##
## Extras.box("wv_socks"): done (how many boards), told, read.

const MEDALS := {"wv_socks": ["Nobody Goes Home Alone", "I've put eighteen socks back together. I don't know whose. That's between them.", "Clear the board of single socks at Spin Cycle, three times."]}
const NEWS := {"wv_socks": {"when": ["board", 5], "in": "pudding", "thing": "sh_socks", "say": ["The sock board's full", "At Spin Cycle. Some of those have GOT to match. I've got a system."], "c": "8ac0c8"}}
const FACTS := ["The average person loses more than a thousand socks. There's a pile somewhere. There HAS to be a pile."]
const COLORS := ["c84a3a", "3a6ab0", "4a9a5a", "d8a030", "7a4a9a", "e8e4d8", "3a3a44"]
const ROUNDS := 3 # pairs to a board


static func box() -> Dictionary: return Extras.box("wv_socks")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "wv_socks" and box().get("told", false)
static func left() -> Array: return [["Boards of socks at Spin Cycle", mini(num("done"), 3), 3, "The board by the counter. Two of them always match.", "There's a board of single socks at Spin Cycle."]] if num("done") > 0 else []
static func verb(id: String) -> String: return ("Match up some socks" if box().get("read", false) else "Look at the sock board") if id == "sh_socks" else ""


static func use(s: Story, id: String) -> bool:
	if id != "sh_socks" or G.hero != "Norb": return false
	if not box().get("read", false): # the first time he only looks, see sh_quick.gd
		box()["read"] = true
		return false
	var g := s.g
	var n := num("done")
	var m := Board.new({"hard": mini(n, 3)})
	m.set_meta("once", true)
	await g.play(m)
	if m.quit: return true
	box()["done"] = n + 1
	Purse.earn(g, g.fair_wage(3 if n < 3 else 2, n < 3), "Irma pays a dollar a pair." if n < 3 else "For the socks.")
	match n:
		0: await g.talk([["Irma", "Well, look at that. The argyles have been up there since Easter."], ["Norb", "They were four inches apart."], ["Irma", "Sometimes that's all it is, honey."]])
		1: await g.talk([["Norb", "Who brings them in?"], ["Irma", "Everybody. They find one in a sleeve and they can't throw it out. So it comes to me, on a pin."], ["Norb", "And they come back for the pair?"], ["Irma", "They come back and look. They say they need change for the dryer."]])
		2:
			box()["told"] = true
			G.save()
			await g.talk([["Norb", "There's one left. It's brown, with a duck on it."], ["Irma", "That's Russell's. The other one's still going around."], ["Norb", "In the dryer? Since August?"], ["Irma", "His daughter had the baby in August. In Toledo. He ran out of here with one shoe on."],
				["Norb", "Is he coming back?"], ["Irma", "He sends me quarters, honey. In an envelope. \"Please keep it warm.\""], ["Norb", "...I'll put this one in with it."], ["Irma", "Low heat."]])
			Sound.play("win", -8.0)
			G.fizz = minf(1.0, G.fizz + 0.15)
		_: g.bark(Fresh.of(["Three more couples. I didn't stay for the kiss.", "They match. I checked the heels. You've got to check the heels.", "That's another board. There'll be more by Friday. There's always more."]))
	G.save()
	return true


static func robot(g: Game) -> void:
	var s := g.story
	await g.go("pudding", "diner")
	for i in 5: await ShQuick.Laundry.uses(s, "sh_socks")
	if not medal("wv_socks"): push_error("ROBOT FAILED: three boards, and there's no duck")
	for hard in 4:
		for go in 80: # there's one pair on it, and only one
			var m := Board.new({"hard": hard})
			m.begin()
			var same := 0
			for a in m.socks.size(): for b in range(a + 1, m.socks.size()): if m.socks[a] == m.socks[b]: same += 1
			if same != 1: push_error("ROBOT FAILED: a board with %d pairs on it" % same)
			m.free()


# ================================================================ the board
class Board extends Mini:
	## A sock is [color, color of its stripes, pattern, heel, whether it's got a hole]. The rest are nearly the same as each other.
	const WIDE := 6
	const TALL := 2
	var socks: Array = []
	var at_ := 0
	var first := -1
	var found := 0
	var wait := 0.0
	var pair: Array = []
	var line := ""
	var line_c := UI.TEXT
	var no := 0.0
	var tries := 0
	var quit := false

	func rolls() -> Array: return ["left", "right", "up", "down"]
	func box_(i: int) -> Rect2: return Rect2(area.position + Vector2(52 + (i % WIDE) * 131, 84 + (i / WIDE) * 192), Vector2(120, 180))
	func begin() -> void: _deal()

	func auto() -> void:
		found = WvSocks.ROUNDS
		end()

	func _deal() -> void:
		var one := [randi() % 7, 0, randi() % 4, randi() % 7, false]
		one[1] = (one[0] + 1 + randi() % 6) % 7
		socks = [one, one.duplicate()]
		var hard: int = o.get("hard", 0) + found
		while socks.size() < WIDE * TALL:
			var q: Array = one.duplicate() if randf() < 0.25 + hard * 0.12 else socks[randi() % socks.size()].duplicate()
			for i in (1 if hard > 1 else 2):
				match randi() % 5:
					0: q[0] = randi() % 7
					1: q[1] = randi() % 7
					2: q[2] = randi() % 4
					3: q[3] = randi() % 7
					4: q[4] = not q[4]
			if q[0] != q[1] and q[3] != q[0] and q not in socks: socks.append(q)
		if one[3] == one[0]: # a heel that can't be seen isn't fair
			_deal()
			return
		socks.shuffle()
		first = -1
		pair = []

	func pick(i: int) -> void:
		if wait > 0.0: return
		if first == i:
			first = -1
			return
		if first < 0:
			first = i
			Sound.play("tick", -8.0)
			return
		if socks[first] == socks[i]:
			pair = [first, i]
			found += 1
			wait = 1.1
			line = Fresh.of(["That's a pair.", "Same heel. Same hole. Same life.", "They know each other.", "Reunited."])
			line_c = UI.GREEN
			Sound.play("win", -8.0)
			for k: int in pair: poof(box_(k).get_center(), "", UI.GREEN, 8)
		else:
			tries += 1
			no = 0.5
			var a: Array = socks[first]
			var b: Array = socks[i]
			line = "Different color." if a[0] != b[0] else "The pattern's different." if a[2] != b[2] else "The stripes are another color." if a[1] != b[1] else "Look at the heels." if a[3] != b[3] else "One of them's got a hole."
			line_c = Color("ff9a8a")
			first = -1
			Sound.play("bonk", -10.0)

	func step(dt: float) -> void:
		no = maxf(0.0, no - dt)
		if ended or wait <= 0.0: return
		wait -= dt
		if wait > 0.0: return
		if found >= WvSocks.ROUNDS: end()
		else:
			line = ""
			_deal()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var n := WIDE * TALL
		if e.is_action_pressed("g_back"):
			quit = true
			end(0.0)
		elif e.is_action_pressed("g_left"): at_ = at_ / WIDE * WIDE + posmod(at_ % WIDE - 1, WIDE)
		elif e.is_action_pressed("g_right"): at_ = at_ / WIDE * WIDE + posmod(at_ % WIDE + 1, WIDE)
		elif e.is_action_pressed("g_up") or e.is_action_pressed("g_down"): at_ = (at_ + WIDE) % n
		elif e is InputEventMouseMotion:
			for i in n: if box_(i).has_point(mouse_at(e)): at_ = i
			return
		elif pressed(e): pick(at_)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("SINGLE SOCKS", "%s: look along   %s: take one, and then its match   %s: leave" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		Solid.table(self, Rect2(area.position + Vector2(20, 56), Vector2(840, 434)), Color("cfae7e"), 12, Color("8a6440"), 13.0)
		for i in socks.size():
			var b := box_(i)
			var up := i == first or i in pair
			var c := b.get_center() + Vector2(sin(t * 30.0) * no * 5.0 if i == at_ else 0.0, -8.0 if up else 0.0)
			if i == at_ and wait <= 0.0: draw_rect(b, UI.GREEN, false, 4.0)
			if up: draw_rect(b.grow(-3), Color(1, 1, 1, 0.28))
			_sock(c, socks[i])
		if line != "": shout(area.position + Vector2(440, 474), line, 24, line_c, Kit.bold)
		var n := "%d of %d pairs" % [found, WvSocks.ROUNDS]
		text(area.position + Vector2(300, 40), n, 21, UI.AMBER, Kit.bold)

	func _sock(c: Vector2, q: Array) -> void:
		Solid.stand(self, "sock " + str(q), c + Vector2(0, 54), 1.0, _knit.bind(q), {"size": Vector2(150, 170), "yaw": -14.0, "pitch": 6.0})

	func _knit(s_: Solid, q: Array) -> void:
		var c := Vector2(0, -54)
		s_.deep = 20.0
		var a := Color(WvSocks.COLORS[q[0]])
		var b := Color(WvSocks.COLORS[q[1]])
		var h := Color(WvSocks.COLORS[q[3]])
		s_.draw_rect(Rect2(c + Vector2(-24, -66), Vector2(40, 92)), a) # the leg, and the foot, toe to the right
		s_.draw_rect(Rect2(c + Vector2(-24, 18), Vector2(62, 36)), a)
		s_.draw_circle(c + Vector2(38, 36), 18, h)
		s_.draw_circle(c + Vector2(-6, 36), 18, a)
		s_.draw_colored_polygon(PackedVector2Array([c + Vector2(-24, 14), c + Vector2(0, 34), c + Vector2(-8, 54), c + Vector2(-24, 54)]), h)
		s_.draw_rect(Rect2(c + Vector2(-27, -72), Vector2(46, 13)), h)
		s_.deep = 5.0
		s_._n += 5
		match int(q[2]):
			0: for i in 3: s_.draw_rect(Rect2(c + Vector2(-24, -48 + i * 20), Vector2(40, 9)), b)
			1: for i in 6: s_.draw_circle(c + Vector2(-13 + (i % 2) * 18, -46 + (i / 2) * 22), 5.5, b)
			2: for i in 3: s_.draw_colored_polygon(PackedVector2Array([c + Vector2(-4, -54 + i * 24), c + Vector2(9, -42 + i * 24), c + Vector2(-4, -30 + i * 24), c + Vector2(-17, -42 + i * 24)]), b)
			3: for i in 2: s_.draw_rect(Rect2(c + Vector2(-17 + i * 17, -56), Vector2(8, 74)), b)
		if q[4]:
			s_.draw_circle(c + Vector2(16, 34), 8, Color("6a4a30"))
			s_.draw_arc(c + Vector2(16, 34), 8, 0, TAU, 14, a.darkened(0.35), 2.0)
		s_.draw_circle(c + Vector2(-4, -76), 5, Color("e8483a")) # the pin

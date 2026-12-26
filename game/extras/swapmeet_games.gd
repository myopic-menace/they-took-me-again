class_name SwapGames
## The pages and small games of the swap meet (swapmeet.gd): a deal, walking away, digging in the bin, and his own table.

const RED := Color("ff6a5a")

## Every thing there is, drawn in a square from -40 to 40. r: x, y, w, h, colour. c: x, y, radius, colour. l: x, y, x, y, width, colour. p: points, colour.
const ICONS := {
	"spoon": [["l", -20, 28, 10, -8, 7, "c8d0d8"], ["c", 16, -16, 14, "c8d0d8"], ["c", 17, -17, 9, "a8b0b8"]],
	"button": [["c", 0, 0, 26, "e8b840"], ["c", 0, 0, 20, "ffd86a"], ["c", -7, -7, 4, "5a4020"], ["c", 7, -7, 4, "5a4020"], ["c", -7, 7, 4, "5a4020"], ["c", 7, 7, 4, "5a4020"]],
	"potholder": [["r", -26, -22, 52, 48, "d8586a"], ["r", -20, -16, 40, 36, "f0a0a8"], ["l", 0, -22, 8, -34, 5, "d8586a"], ["r", 6, 6, 16, 14, "4a3028"]],
	"candle": [["r", -9, -8, 18, 32, "f0e8d0"], ["l", 0, -8, 0, -16, 3, "3a3030"], ["c", 0, -22, 7, "ffb040"], ["r", -20, 24, 40, 7, "8a8a90"]],
	"whistle": [["c", -4, 4, 20, "c8d0d8"], ["r", 0, -16, 32, 14, "c8d0d8"], ["c", -4, 4, 9, "4a5058"], ["l", -20, -8, -32, -26, 3, "d8483a"]],
	"globe": [["c", 0, -6, 26, "b8d8e8"], ["r", -14, -6, 12, 18, "c86a4a"], ["r", 2, -14, 10, 26, "6aa07a"], ["r", -24, 16, 48, 14, "7a4a3a"]],
	"owl": [["c", 0, 6, 27, "9a6a42"], ["c", -11, -18, 12, "f0e4c8"], ["c", 11, -18, 12, "f0e4c8"], ["c", -11, -18, 5, "20181a"], ["c", 11, -18, 5, "20181a"], ["c", 0, 12, 14, "fff8e8"], ["l", 0, 12, 0, 2, 3, "20181a"], ["l", 0, 12, 8, 14, 3, "20181a"]],
	"scarf": [["r", -30, -26, 60, 14, "d8583a"], ["r", -28, -8, 58, 14, "e8b040"], ["r", -30, 10, 60, 14, "4a8a6a"], ["r", 24, -26, 8, 32, "d8583a"], ["r", -32, -8, 8, 32, "e8b040"]],
	"horn": [["c", -20, 12, 14, "2a2628"], ["l", -10, 6, 12, -8, 8, "e8b840"], ["p", [8, -18, 32, -30, 34, 4, 14, 0], "ffd86a"]],
	"iron": [["p", [-30, 20, 32, 20, 18, -4, -26, -4], "5a6068"], ["r", -30, 20, 64, 7, "8a9098"], ["l", -18, -20, 14, -20, 7, "3a2a22"], ["l", -18, -20, -18, -4, 5, "5a6068"], ["l", 14, -20, 12, -4, 5, "5a6068"]],
	"fondue": [["r", -24, -14, 48, 28, "e8802a"], ["r", -28, -18, 56, 7, "c8641a"], ["l", -10, -18, -20, -36, 3, "c8d0d8"], ["l", 8, -18, 18, -36, 3, "c8d0d8"], ["l", -18, 14, -24, 32, 4, "3a3030"], ["l", 18, 14, 24, 32, 4, "3a3030"], ["c", 0, 22, 6, "ffb040"]],
	"cup": [["p", [-20, -28, 20, -28, 10, 4, -10, 4], "e8b840"], ["r", -4, 4, 8, 14, "c89830"], ["r", -18, 18, 36, 12, "3a2a22"], ["l", -20, -22, -30, -10, 4, "e8b840"], ["l", 20, -22, 30, -10, 4, "e8b840"]],
	"toolbox": [["r", -32, -8, 64, 32, "d8483a"], ["r", -32, -8, 64, 7, "a8342a"], ["l", -14, -22, 14, -22, 5, "3a3030"], ["l", -14, -22, -14, -8, 4, "3a3030"], ["l", 14, -22, 14, -8, 4, "3a3030"], ["r", -5, -3, 10, 9, "e8c040"]],
	"typewriter": [["r", -30, 0, 60, 26, "3a5a5a"], ["r", -34, -12, 68, 13, "2a2628"], ["r", -16, -34, 32, 24, "f8f4e8"], ["c", -16, 10, 4, "f0e8d8"], ["c", -5, 10, 4, "f0e8d8"], ["c", 16, 10, 4, "f0e8d8"], ["c", -10, 19, 4, "f0e8d8"], ["c", 1, 19, 4, "f0e8d8"], ["c", 12, 19, 4, "f0e8d8"]],
	"bear": [["c", -15, -26, 8, "9a6a42"], ["c", 15, -26, 8, "9a6a42"], ["c", 0, -14, 19, "9a6a42"], ["c", 0, 18, 21, "9a6a42"], ["c", 0, -8, 8, "e0c098"], ["c", -7, -18, 3, "1a1618"], ["c", 7, -18, 3, "1a1618"], ["p", [-4, 4, 4, 4, 6, 26, 0, 32, -6, 26], "c83a32"]],
	"ladder": [["l", -16, 34, -10, -36, 6, "c8a060"], ["l", 16, 34, 10, -36, 6, "c8a060"], ["l", -14, 20, 14, 20, 5, "a88040"], ["l", -13, 4, 13, 4, 5, "a88040"], ["l", -12, -12, 12, -12, 5, "a88040"], ["l", -11, -26, 11, -26, 5, "a88040"]],
	"accordion": [["r", -34, -20, 14, 42, "a83a4a"], ["r", 20, -20, 14, 42, "a83a4a"], ["r", -20, -16, 8, 34, "f0e8d8"], ["r", -12, -16, 8, 34, "2a2628"], ["r", -4, -16, 8, 34, "f0e8d8"], ["r", 4, -16, 8, 34, "2a2628"], ["r", 12, -16, 8, 34, "f0e8d8"], ["r", -31, -14, 7, 30, "f8f4e8"]],
	"lamp": [["p", [-14, -32, 14, -32, 28, -4, -28, -4], "ffe0a0"], ["r", -3, -4, 6, 30, "8a6440"], ["r", -16, 26, 32, 7, "8a6440"], ["p", [18, 2, 28, 2, 33, 12, 13, 12], "ffe0a0"], ["r", 21, 12, 4, 14, "8a6440"]],
	"cuckoo": [["p", [-30, -12, 0, -38, 30, -12], "6a3a24"], ["r", -22, -12, 44, 36, "8a5434"], ["c", 0, 6, 13, "fff8e8"], ["l", 0, 6, 0, -3, 3, "20181a"], ["l", 0, 6, 7, 6, 3, "20181a"], ["r", -6, -24, 12, 10, "20181a"], ["l", -8, 24, -8, 36, 3, "c8a040"], ["l", 8, 24, 8, 32, 3, "c8a040"]],
	"ball": [["l", 0, -38, 0, -22, 3, "a8a8b0"], ["c", 0, 4, 27, "b8c0d0"], ["r", -14, -14, 9, 9, "ffffff"], ["r", 2, -10, 9, 9, "ffb0d8"], ["r", -20, 2, 9, 9, "8ad8f0"], ["r", -4, 4, 9, 9, "ffe890"], ["r", 11, 6, 9, 9, "ffffff"], ["r", -8, 17, 9, 9, "c8a8f0"]],
	"beanbag": [["c", 0, 12, 24, "6a4a9a"], ["c", -14, 16, 18, "6a4a9a"], ["c", 14, 16, 18, "6a4a9a"], ["c", 0, -8, 16, "7a5aaa"], ["c", 0, -22, 5, "4a2a7a"], ["c", 0, 6, 12, "5a3a8a"]],
	"robot": [["r", -16, -34, 32, 22, "a8b4bc"], ["r", -22, -10, 44, 32, "8a98a2"], ["c", -7, -24, 5, "ff5a4a"], ["c", 7, -24, 5, "ff5a4a"], ["r", -16, 22, 11, 12, "6a7882"], ["r", 5, 22, 11, 12, "6a7882"], ["r", -12, -4, 24, 12, "e8c040"], ["l", 0, -34, 0, -40, 3, "6a7882"]],
	"gong": [["l", -30, 34, -30, -32, 6, "7a3a2a"], ["l", 30, 34, 30, -32, 6, "7a3a2a"], ["l", -34, -32, 34, -32, 6, "7a3a2a"], ["c", 0, 0, 24, "d8a030"], ["c", 0, 0, 15, "f0c050"], ["c", 0, 0, 6, "d8a030"]],
	"mower": [["r", -28, -6, 48, 20, "d8483a"], ["r", 4, -14, 24, 14, "b83428"], ["r", -26, -26, 8, 20, "2a2628"], ["r", -26, -10, 20, 6, "2a2628"], ["l", 2, -6, -6, -24, 4, "3a3a40"], ["c", -20, 18, 13, "2a2628"], ["c", 20, 20, 10, "2a2628"], ["c", -20, 18, 5, "e8c040"], ["c", 20, 20, 4, "e8c040"]],
	"quilt": [["r", -32, -28, 64, 58, "f0e4d0"], ["r", -28, -24, 18, 16, "d8586a"], ["r", -8, -24, 18, 16, "4a8ad8"], ["r", 12, -24, 16, 16, "e8b040"], ["r", -28, -6, 18, 16, "5aa06a"], ["r", -8, -6, 18, 16, "e8b040"], ["r", 12, -6, 16, 16, "d8586a"], ["r", -28, 12, 18, 14, "4a8ad8"], ["r", -8, 12, 18, 14, "8a5aa8"]],
	"canoe": [["p", [-38, -8, -26, 14, 26, 14, 38, -8, 22, -2, -22, -2], "4a7a5a"], ["l", -36, -7, 36, -7, 4, "c8a060"], ["l", -10, 26, 22, -28, 5, "a88040"], ["c", 24, -30, 7, "a88040"]],
	"armor": [["c", 0, -24, 13, "b8c0c8"], ["r", -11, -26, 22, 5, "20242a"], ["p", [-20, -10, 20, -10, 14, 18, -14, 18], "a8b0b8"], ["c", -22, -6, 9, "b8c0c8"], ["c", 22, -6, 9, "b8c0c8"], ["r", -13, 18, 10, 18, "98a0a8"], ["r", 3, 18, 10, 18, "98a0a8"], ["l", 0, -36, 8, -42, 4, "d8483a"]],
	"moose": [["c", 0, 0, 16, "7a5236"], ["c", 0, 16, 13, "8a6242"], ["c", -6, -3, 3, "1a1618"], ["c", 6, -3, 3, "1a1618"], ["c", -5, 18, 2.5, "3a2418"], ["c", 5, 18, 2.5, "3a2418"], ["p", [-12, -12, -38, -14, -34, -34, -26, -22, -22, -36, -16, -22], "d8c098"], ["p", [12, -12, 38, -14, 34, -34, 26, -22, 22, -36, 16, -22], "d8c098"]],
	"jukebox": [["c", 0, -10, 26, "a83a6a"], ["r", -26, -10, 52, 44, "a83a6a"], ["c", 0, -10, 18, "ffd86a"], ["c", 0, -10, 12, "4a2a5a"], ["r", -18, 10, 36, 18, "f0a040"], ["r", -12, 13, 5, 12, "a83a6a"], ["r", -2, 13, 5, 12, "a83a6a"], ["r", 8, 13, 5, 12, "a83a6a"]],
	"chair": [["r", -22, -2, 40, 11, "5ab0a8"], ["l", -18, 0, -30, -32, 11, "5ab0a8"], ["l", 16, 4, 32, 18, 9, "5ab0a8"], ["r", -5, 9, 9, 18, "a8b0b8"], ["r", -20, 26, 40, 7, "8a929a"], ["l", 6, -4, 22, -30, 3, "a8b0b8"], ["c", 24, -32, 9, "fff0b0"]],
	"pinball": [["p", [-20, -8, 20, -8, 26, 22, -26, 22], "3a4ab0"], ["r", -22, -36, 44, 28, "e8c040"], ["c", -10, 2, 5, "ff5a4a"], ["c", 8, 0, 5, "ffd86a"], ["c", 0, 11, 5, "8af0a0"], ["l", -20, 22, -24, 38, 4, "2a2628"], ["l", 20, 22, 24, 38, 4, "2a2628"], ["c", 0, -24, 8, "f8f4e8"], ["c", 3, -26, 6, "e8c040"]],
	"dresser": [["r", -28, -32, 56, 60, "8a5434"], ["r", -23, -27, 46, 13, "a86a44"], ["r", -23, -11, 46, 13, "a86a44"], ["r", -23, 5, 46, 13, "a86a44"], ["r", -8, 22, 16, 5, "e8c040"], ["c", 0, -21, 3, "e8c040"], ["c", 0, -5, 3, "e8c040"], ["c", 0, 11, 3, "e8c040"], ["r", -26, 28, 7, 8, "6a3a24"], ["r", 19, 28, 7, 8, "6a3a24"]]}


## Draws a thing. `turn` and `k` are for when it's in a heap.
static func icon(m: Mini, id: String, at: Vector2, k := 1.0, turn := 0.0) -> void:
	var s := ceilf(maxf(k - 0.2, 1.0)) # seen from close up, there's more of it
	var had: Dictionary = m.get_meta("icons", {})
	m.set_meta("icons", had)
	var key := "%s %d" % [id, int(s)]
	if not had.has(key): had[key] = _made(m, id, s)
	m.draw_set_transform(at, turn, Vector2(k, k) / s)
	(had[key] as Scenery).stand(m, Vector2(0, 55.0 * s))
	m.draw_set_transform(Vector2.ZERO)


## Out of the same list, only thick.
static func _made(m: Mini, id: String, s: float) -> Scenery:
	var b := Kit.Mesher.new()
	var u := s / 75.0
	var n := 0
	for q: Array in ICONS[id]:
		n += 1
		var z := n * 0.03 * s
		var deep := 0.16 * s
		match q[0]:
			"r": b.box(Vector3((q[1] + q[3] / 2.0) * u, -(q[2] + q[4] / 2.0) * u, z - deep / 2.0), Vector3(q[3] * u, q[4] * u, deep), Color(q[5]))
			"c":
				if q[3] >= 10: b.ball(Vector3(q[1] * u, -q[2] * u, z - deep / 2.0), Vector3(q[3] * u, q[3] * u, deep), Color(q[4]), 0, 0, 7, 18)
				else: b.at(Vector3(q[1] * u, -q[2] * u, z + 0.05 * s), Vector3(90, 0, 0)).cyl(Vector3(0, -deep / 2.0, 0), q[3] * u, q[3] * u, deep, Color(q[4]), 0, 0, 14).at()
			"l": b.bar(Vector3(q[1] * u, -q[2] * u, z), Vector3(q[3] * u, -q[4] * u, z), q[5] * u / 2.0, Color(q[6]), 0, 0, 8)
			"p":
				var l := PackedVector2Array()
				for i in q[1].size() / 2: l.append(Vector2(q[1][i * 2], -q[1][i * 2 + 1]) * u)
				if Geometry2D.is_polygon_clockwise(l): l.reverse()
				var f := Geometry2D.triangulate_polygon(l)
				for i in f.size() / 3:
					var p: Array[Vector3] = []
					for j in 3: p.append(Vector3(l[f[i * 3 + j]].x, l[f[i * 3 + j]].y, z))
					for w: Array in [[0, 1, 2], [2, 1, 0]]: b.quad(p[w[0]], p[w[1]], p[w[2]], p[w[2]], Color(q[2]))
				for i in l.size():
					var c := Vector3(l[i].x, l[i].y, z)
					var d := Vector3(l[(i + 1) % l.size()].x, l[(i + 1) % l.size()].y, z)
					var in_ := Vector3(0, 0, deep)
					b.quad(c, d, d - in_, c - in_, Color(q[2])).quad(c - in_, d - in_, d, c, Color(q[2]))
	var one := Node3D.new()
	var it := Kit.show(b.done())
	it.rotation_degrees = Vector3(14, -18, 0)
	it.position.y = 0.7333 * s
	one.add_child(it)
	return Scenery.alone(m, one, Vector2(130, 130) * s, {"tilt": 0.0})


## How much it's worth, in coins that nobody's allowed to use. The ones in green are only for somebody who wants it.
static func pips(m: Mini, at: Vector2, n: int, more := 0) -> void:
	for i in n + more:
		var p := at + Vector2((i % 6) * 19, (i / 6) * 19)
		m.draw_circle(p, 8, UI.GREEN if i >= n else UI.AMBER); m.draw_circle(p, 4, Color(0, 0, 0, 0.3))


# ================================================================ a deal

class Deal extends Mini:
	## His thing on one side, theirs on the other, and whether it's fair.
	var at_ := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func mine() -> int: return SwapMeet.to_them(o.have, o.who)
	func auto() -> void: # the best he can get
		var best := -1
		for i in o.items.size():
			var w := SwapMeet.worth(o.items[i])
			if w <= mine() + 2 and w > SwapMeet.worth(o.have) and (best < 0 or w > SwapMeet.worth(o.items[best])): best = i
		end(best)

	func card(i: int) -> Rect2: return Rect2(area.position + Vector2(330 + i * 180, 96), Vector2(168, 250))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		var n: int = o.items.size()
		if e is InputEventMouseMotion:
			for i in n: if card(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_back"): end(-1)
		elif e.is_action_pressed("g_right"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_left"): at_ = posmod(at_ - 1, n)
		elif pressed(e): end(at_)
		else: return
		Sound.play("tick", -10.0)
		get_viewport().set_input_as_handled()

	func _thing(r: Rect2, id: String, on: bool, more := 0) -> void:
		var q: Array = SwapMeet.ITEMS[id]
		draw_rect(r, Color("f0e8d4")); draw_rect(r, UI.AMBER if on else Color("8a8070"), false, 5 if on else 2)
		draw_rect(Rect2(r.position, Vector2(r.size.x, 28)), Color(SwapMeet.KINDS[q[2]][1])); middle(r.position + Vector2(r.size.x / 2, 21), q[2].to_upper(), 18, Color("20201c"), Kit.bold)
		SwapGames.icon(self, id, r.position + Vector2(r.size.x / 2, 82), 1.05)
		draw_multiline_string(Kit.bold, r.position + Vector2(6, 152), q[0], HORIZONTAL_ALIGNMENT_CENTER, r.size.x - 12, 20, 2, Color("20201c"))
		SwapGames.pips(self, r.position + Vector2(r.size.x / 2 - 47, 200), q[1], more)

	func _draw() -> void:
		corner = false # there's something there already
		frame("%s'S TABLE" % (o.who as String).to_upper(), "%s to offer it   %s to leave it" % [Controls.key("use"), Controls.key("back")])
		var a := area.position
		var kind: Array = SwapMeet.KINDS[o.want]
		draw_string(Kit.bold, a + Vector2(330, 40), "Wants %s" % kind[0], HORIZONTAL_ALIGNMENT_RIGHT, 526, 24, Color(kind[1]))
		var liked: bool = SwapMeet.ITEMS[o.have][2] == o.want
		middle(a + Vector2(130, 84), "Mine", 21, UI.DIM); middle(a + Vector2(600, 84), "Theirs", 21, UI.DIM)
		_thing(Rect2(a + Vector2(40, 96), Vector2(180, 250)), o.have, false, 2 if liked else 0)
		middle(a + Vector2(276, 230), "FOR", 26, UI.AMBER, Kit.title)
		for i in o.items.size():
			var r := card(i)
			if i == at_: r.position.y -= 8
			_thing(r, o.items[i], i == at_)
		var need := SwapMeet.worth(o.items[at_]) - mine()
		var w := "That's fair." if need == 0 else "They'd do that in a second." if need < 0 else "I'm short by %d. I could walk away, slowly." % need if need <= 2 else "I'm short by %d. They'd laugh. I'd laugh." % need
		middle(a + Vector2(440, 396), w, 26, UI.GREEN if need <= 0 else UI.AMBER if need <= 2 else SwapGames.RED, Kit.bold)
		var d := SwapMeet.today()
		var left: int = maxi(SwapMeet.HOURS.size() - 1 - int(d.get("hour", 0)), 0)
		middle(a + Vector2(440, 440), ("They want what I've got, so it's worth two more to them.   " if liked else "") + "It's %s. A deal takes an hour, and there's %d left." % [SwapMeet.HOURS[mini(int(d.get("hour", 0)), 8)], left], 19, UI.DIM)


# ================================================================ walking away

class Walk extends Mini:
	## He walks away, and they come down. Hold to look back: they'll wait longer, but they'll stop coming down.
	const LURE := ["\"Come on. For you.\"", "\"I'm not even making anything on this.\"", "\"It's a one off. I've got two.\"", "\"My kids have to eat.\"", "\"You'll think about it all night.\""]
	const OTHER := ["\"Ooh. How much is THAT?\"", "\"Is this taken?\"", "\"I've been looking for one of these!\""]
	var ask := 2.0
	var from := 2.0
	var wait := 1.0 # how long they'll put up with it
	var far := 0.0
	var next := 2.4
	var warn := 0.0
	var other := 0.0
	var line := 0
	var look := 0.0
	var out := ""

	func matters() -> int: return 1

	func begin() -> void:
		from = float(o.get("short", 2))
		ask = from
		line = randi() % 5

	func auto() -> void: end(1.0)

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		var back := Input.is_action_pressed("g_use") or Input.is_action_pressed("g_left")
		look = move_toward(look, 1.0 if back else 0.0, dt * 7.0)
		if warn > 0.0:
			warn -= dt
			if warn <= 0.0:
				other = 1.5
				Sound.play("alert", -10.0)
		elif other > 0.0: other -= dt
		else:
			next -= dt
			if next <= 0.0:
				next = randf_range(1.9, 3.4)
				warn = LittleGames.by(1.1, 0.75)
				line = randi() % 5
		var rush := LittleGames.by(0.22, 0.36) if other > 0.0 else 0.0 # somebody else is looking at it
		if look > 0.5:
			wait = minf(wait + (0.44 - rush) * dt, 1.0)
			ask = minf(ask + 0.05 * dt, from)
		else:
			wait -= (LittleGames.by(0.18, 0.29) + rush) * dt
			ask -= (0.14 + 0.62 * (1.0 - wait)) * dt
			far += dt / LittleGames.by(12.5, 9.5)
		if ask <= 0.0:
			out = "\"FINE. FINE! TAKE IT!\""
			Sound.play("win")
			end(1.0 - 0.4 * far, 1.0)
		elif wait <= 0.0:
			out = "\"Suit yourself.\""
			Sound.play("bad")
			end(0.1, 1.2)
		elif far >= 1.0:
			out = "I've walked all the way to the car."
			Sound.play("bad")
			end(0.1, 1.2)

	var field: Scenery
	var front: Scenery

	func _field() -> void:
		field = Scenery.new(self, Vector2(876, 420), 268, {"sky": Looker.sky(Color("a8c8d4"))})
		field.ground(Looker.ground(Color("7f9450")), 6, 5.0)
		field.m.box(field.floor_at(438, 384) + Vector3(0, 0.02, 0), Vector3(12, 0.05, 1.7), Looker.ground(Color("a89468"), 0.5), 12)
		for i in 8: field.prop("tree" if i % 3 else "pine", 20 + i * 122, 236, {}, i * 40.0, 0.62)
		for q: Array in [[380, "4a7aa8"], [580, "c8923a"]]: # the other stalls
			var at := field.floor_at(q[0], 290)
			for x: float in [-0.9, 0.9]: field.m.bar(at + Vector3(x, 0, 0), at + Vector3(x, 1.7, 0), 0.03, Color("8a8a92"))
			for i in 6: field.m.box(at + Vector3(-0.85 + i * 0.34, 1.78, 0.1), Vector3(0.34, 0.3, 0.7), Color(q[1]) if i % 2 else Color("f0e8d8"))
			field.m.box(at + Vector3(0, 0.62, 0.1), Vector3(1.9, 0.07, 0.6), Color("8a6440"), 1).box(at + Vector3(0, 0.3, 0.36), Vector3(1.8, 0.6, 0.04), Color("c8bca0"), 15)
			for i in 4: field.m.box(at + Vector3(-0.6 + i * 0.4, 0.76, 0.1), Vector3(0.26, 0.2 + (i % 2) * 0.1, 0.2), [Color("a84a4a"), Color("5a8a6a"), Color("d8c050"), Color("7a6aa0")][i])
		field.prop("car", 846, 366, {"c": "4a6a8a"}, 90, 0.85)
		var at := field.floor_at(128, 382) # and the one that matters
		for x: float in [-1.28, 1.28]: field.m.bar(at + Vector3(x, 0, -0.2), at + Vector3(x, 2.5, -0.2), 0.04, Color("8a8a92"))
		for i in 8: field.m.box(at + Vector3(-1.26 + i * 0.36, 2.6, 0.1), Vector3(0.36, 0.5, 0.9), Color("d8483a") if i % 2 else Color("f0e8d8"))
		front = Scenery.new(self, Vector2(250, 80), 66, {"clear": true, "tilt": 14.0})
		front.m.box(front.wall_at(126, 20, 0.2), Vector3(2.8, 0.08, 0.7), Color("8a6440"), 1).box(front.wall_at(126, 46, 0.5), Vector3(2.68, 0.56, 0.05), Color("c8bca0"), 15)
		for i in 6: front.m.box(front.wall_at(36 + i * 36, 12, 0.24), Vector3(0.3, 0.16 + (i % 3) * 0.05, 0.24), [Color("a84a4a"), Color("5a8a6a"), Color("d8c050"), Color("7a6aa0")][i % 4])

	func _draw() -> void:
		frame("WALKING AWAY", "Hold %s to look BACK, just before they've had enough." % Controls.key("use"))
		var a := area.position
		if field == null: _field()
		field.show(self, a + Vector2(2, 58))
		var st := a + Vector2(130, 440) # the stall
		var l: Dictionary = SwapMeet.LOOKS.get(o.get("who", "Bo"), {})
		var fed := 1.0 - wait
		Dolls.draw(self, l if not l.is_empty() else Cast.look("Bo"), st + Vector2(4, -16), 1.12, {"face": 0.6, "pose": "arms" if fed > 0.55 else "stand"})
		front.show(self, st + Vector2(-126, -66))
		if warn > 0.0 or other > 0.0: # and another customer
			var x := lerpf(330.0, 236.0, 1.0 - warn / 1.1) if warn > 0.0 else 236.0
			ConGames.body(self, a + Vector2(x, 446), 0.95, Color("6a6a9a"), Color("d8a888"), Color("6a3a2a"), "", -1.0)
			ConGames.bubble(self, a + Vector2(x + 60, 296), OTHER[line % 3] if other > 0.0 else "!", SwapGames.RED if other > 0.0 else UI.AMBER, 19)
		var me := a + Vector2(330 + far * 460, 452 - absf(sin(t * 7.0)) * (5.0 if look < 0.5 else 0.0))
		ConGames.norb(self, me, 1.15, -1.0 if look > 0.5 else 1.0)
		draw_rect(Rect2(a + Vector2(790, 286), Vector2(80, 26)), Color(0.05, 0.05, 0.06, 0.8)); middle(a + Vector2(830, 306), "THE CAR", 18, UI.TEXT, Kit.bold)
		if out != "": ConGames.bubble(self, a + Vector2(440, 172), out, UI.AMBER, 26)
		elif other <= 0.0 and warn <= 0.0 and look < 0.5: ConGames.bubble(self, st + Vector2(60, -226), LURE[line], UI.TEXT, 19)
		draw_rect(Rect2(a + Vector2(250, 64), Vector2(400, 66)), Color(0.05, 0.05, 0.06, 0.8)); text(a + Vector2(260, 88), "They want", 21, UI.TEXT, Kit.bold); bar(a + Vector2(364, 73), 176, ask / from, UI.AMBER); text(a + Vector2(552, 88), "%.1f more" % maxf(ask, 0.0), 21, UI.TEXT, Kit.bold)
		var c := UI.GREEN if wait > 0.5 else UI.AMBER if wait > 0.25 else SwapGames.RED
		text(a + Vector2(260, 118), "Patience", 21, UI.TEXT, Kit.bold); bar(a + Vector2(364, 103), 176, wait, c)


# ================================================================ the bin

class Dig extends Mini:
	## Something in there's glinting. There's a lot on top of it, and he's only got so many goes.
	var heap: Array = [] # {id, at, turn, k, prize}
	var hand := Vector2(440, 260)
	var goes := 12
	var gone: Array = [] # flying off
	var out := ""
	var left := 30.0

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func begin() -> void:
		var all := SwapMeet.ITEMS.keys().filter(func(k: String) -> bool: return k != o.get("find", "owl"))
		var n := int(LittleGames.by(24, 32))
		var where := Vector2(randf_range(220, 660), randf_range(170, 390))
		for i in n:
			if i == 5: heap.append({"id": o.get("find", "owl"), "at": where, "turn": randf_range(-0.6, 0.6), "k": 0.95, "prize": true})
			var at := Vector2(randf_range(130, 750), randf_range(130, 420)) if i % 3 else where + Vector2(randf_range(-70, 70), randf_range(-60, 60)) # some of them are right on top of it
			heap.append({"id": all.pick_random(), "at": at.clamp(Vector2(110, 120), Vector2(770, 430)), "turn": randf_range(-PI, PI), "k": randf_range(1.0, 1.5), "prize": false})
		goes = int(LittleGames.by(13, 11))
		left = LittleGames.by(40.0, 26.0)

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		hand = (hand + Controls.stick() * 420.0 * dt).clamp(Vector2(80, 90), Vector2(800, 450))
		left -= dt
		for q: Dictionary in gone:
			q.at += q.v * dt
			q.v.y += 1400.0 * dt
			q.turn += dt * 7.0
		gone = gone.filter(func(q: Dictionary) -> bool: return q.at.y < 470 and q.at.x > 50 and q.at.x < 830)
		if left <= 0.0:
			out = "Merle's rung the bell."
			end(0.1, 1.2)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			hand = (mouse_at(e) - area.position).clamp(Vector2(80, 90), Vector2(800, 450))
			return
		if not pressed(e): return
		get_viewport().set_input_as_handled()
		for i in range(heap.size() - 1, -1, -1):
			var q: Dictionary = heap[i]
			if q.at.distance_to(hand) > 34.0 * q.k: continue
			if q.prize:
				out = "GOT it."
				Sound.play("win")
				end(0.6 + 0.4 * goes / LittleGames.by(13, 11), 0.9)
				return
			heap.remove_at(i)
			q["v"] = Vector2(randf_range(-260, 260), -480)
			gone.append(q)
			goes -= 1
			Sound.play(["rustle", "clunk", "squeak", "bonk"][randi() % 4], -6.0)
			if goes <= 0:
				out = "That's my arm done."
				end(0.1, 1.2)
			return

	var bin_: Scenery
	var arm: Scenery

	func _draw() -> void:
		frame("THE BIN", "Something in there keeps GLINTING. Move, and press %s to throw something out." % Controls.key("use"))
		var a := area.position
		if bin_ == null:
			bin_ = Scenery.new(self, Vector2(876, 420), 0, {"tilt": 72.0})
			bin_.ground(Looker.ground(Color("5a7a46")), 6, 2.0)
			var c := bin_.floor_at(438, 212)
			var deep := 384.0 / 75.0 / sin(deg_to_rad(72.0))
			bin_.m.box(c + Vector3(0, 0.02, 0), Vector3(10.1, 0.04, deep), Color("5a4234"), 1, Scenery.OPEN) # nobody can find anything under snow
			for x: float in [-1.0, 1.0]: bin_.m.box(c + Vector3(x * 5.2, 0.4, 0), Vector3(0.24, 0.8, deep + 0.4), Color("b08a5a"), 1).box(c + Vector3(0, 0.4, x * (deep / 2.0 + 0.08)), Vector3(10.6, 0.8, 0.24), Color("a07c4e"), 1)
		bin_.show(self, a + Vector2(2, 58))
		for q: Dictionary in heap: SwapGames.icon(self, q.id, a + q.at, q.k, q.turn)
		for q: Dictionary in heap:
			if q.prize and fmod(t, 2.6) > 2.0: # it shows through
				var k := sin((fmod(t, 2.6) - 2.0) / 0.6 * PI)
				for z: float in [0.0, PI / 2]: draw_line(a + q.at - Vector2.from_angle(z) * 30 * k, a + q.at + Vector2.from_angle(z) * 30 * k, Color(1, 1, 0.8, k), 4)
		for q: Dictionary in gone: SwapGames.icon(self, q.id, a + q.at, q.k, q.turn)
		var h := a + hand
		if arm == null:
			var b := Kit.Mesher.new().ball(Vector3(0, 0.95, 0), Vector3(0.27, 0.25, 0.16), Color("ecc4aa")).bar(Vector3(0.1, 0.8, -0.05), Vector3(0.8, -0.5, -0.1), 0.22, Color("2b2a30"), 15, 0, 10, 0.3)
			for k in 4: b.bar(Vector3(-0.17 + k * 0.11, 1.06, 0.04), Vector3(-0.28 + k * 0.11, 1.34, 0.1), 0.06, Color("ecc4aa"), 0, 0, 7)
			b.bar(Vector3(0.2, 0.98, 0.06), Vector3(0.36, 1.18, 0.12), 0.065, Color("ecc4aa"), 0, 0, 7)
			arm = Scenery.alone(self, Kit.show(b.done()), Vector2(180, 130), {"tilt": 0.0})
		arm.stand(self, h + Vector2(16, 92), Rect2(a + Vector2(2, 58), Vector2(876, 420)))
		draw_circle(h, 5, Color(0.05, 0.05, 0.06, 0.7)); draw_circle(h, 3, Color.WHITE)
		if out != "": ConGames.bubble(self, a + Vector2(440, 260), out, UI.AMBER, 28)
		text(a + Vector2(430, 40), "Goes: %d" % goes, 23, UI.AMBER, Kit.bold); bar(a + Vector2(636, 26), 214, left / LittleGames.by(40.0, 26.0), UI.GREEN if left > 8 else SwapGames.RED)


# ================================================================ his own table

class Shelf extends Mini:
	## Everything he's ever gone home with, and the ghosts of what he hasn't.
	var at_ := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(1.0)
	func spot(i: int) -> Vector2: return area.position + Vector2(64 + (i % 11) * 75, 112 + (i / 11) * 104)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		var n := SwapMeet.ITEMS.size()
		if e is InputEventMouseMotion:
			for i in n: if mouse_at(e).distance_to(spot(i)) < 38: at_ = i
			return
		if e.is_action_pressed("g_back") or pressed(e): end(1.0)
		elif e.is_action_pressed("g_right"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_left"): at_ = posmod(at_ - 1, n)
		elif e.is_action_pressed("g_down"): at_ = at_ + 11 if at_ + 11 < n else at_ % 11
		elif e.is_action_pressed("g_up"): at_ = at_ - 11 if at_ >= 11 else mini(at_ + 22, n - 1)
		else: return
		get_viewport().set_input_as_handled()

	var table: Scenery

	func _draw() -> void:
		var have := SwapMeet.shelf()
		corner = false # there's something there already
		frame("MY TABLE", "%s to leave" % Controls.key("back"))
		draw_string(Kit.bold, area.position + Vector2(400, 40), "%d of %d   Best day: %d" % [have.size(), SwapMeet.ITEMS.size(), int(SwapMeet.box().get("best", 0))], HORIZONTAL_ALIGNMENT_RIGHT, 456, 23, UI.AMBER)
		var ids := SwapMeet.ITEMS.keys()
		if table == null:
			table = Scenery.new(self, Vector2(860, 320), 320, {"tilt": 6.0, "dim": 0.75})
			table.wall(Color("5a6a62"), 1)
			for row in 3:
				table.m.box(table.wall_at(430, 103 + row * 104, 0.24), Vector3(11.3, 0.12, 0.46), Color("9a7048"), 1)
				for x: float in [60.0, 430.0, 800.0]: table.m.box(table.wall_at(x, 114 + row * 104, 0.14), Vector3(0.09, 0.2, 0.26), Color("5a3e26"), 1)
		table.show(self, area.position + Vector2(10, 54))
		for i in ids.size():
			var p := spot(i)
			if ids[i] in have: SwapGames.icon(self, ids[i], p, 0.86)
			else:
				draw_circle(p, 25, Color(0, 0, 0, 0.3)); middle(p + Vector2(0, 11), "?", 32, Color(1, 1, 1, 0.35), Kit.title)
			if i == at_: draw_rect(Rect2(p - Vector2(37, 40), Vector2(74, 80)), UI.AMBER, false, 3)
		var id: String = ids[at_]
		var q: Array = SwapMeet.ITEMS[id]
		var known: bool = id in have
		middle(area.position + Vector2(440, 412), q[0] if known else "Something %s, worth %d" % [q[2], q[1]], 26, UI.TEXT if known else UI.DIM, Kit.bold)
		middle(area.position + Vector2(440, 446), q[3] if known else "I haven't gone home with one of those. YET.", 21, UI.DIM)

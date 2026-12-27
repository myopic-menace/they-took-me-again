class_name OddMore
extends RefCounted
## Two more odd jobs, for sitting and thinking about: a lawn, and a knot. (odd.gd)


class Mow extends Mini:
	## The mower goes. It doesn't stop. It only stops when there's something in the way, so the whole of the lawn has to be
	## got at by running into things. Every lawn here can be finished from anywhere on it, however he's gone about it.
	## S is where he starts, # is something that's staying where it is. "best" is a way of doing it.
	const LAWNS := {
		"mom": {"map": ["S.....", "......", "#.....", "#...##"], "best": "RLDRDLDR"},
		"dale": {"map": ["S#.....", ".......", "...###.", ".......", "#......"], "best": "DRULDRLUR"},
		"quill": {"map": ["......##", ".###....", "........", "........", "#......S"], "best": "LURULURLDR"},
		"ida": {"map": ["S#.......", ".........", "..#######", "#........", ".........", "........."], "best": "DRDRLURULURUL"},
		"pip": {"map": ["....#.....", ".........#", "###.#.....", "....###...", "..........", "S.......##"], "best": "RURLDRDLURULDRD"},
		"steve": {"map": ["#.........S", "..........#", ".####......", "...........", "....###....", "##........#"], "best": "LDRDLULUDRURULRDL"},
		"carl": {"map": ["........##.", "#####......", ".......####", "...........", ".........##", "#..........", "S.........."], "best": "RULULDRURLURULRDLRU"},
		"gus": {"map": ["S.....##....", "##..........", ".......#.##.", ".##.........", ".......####.", "............", "#.......##.."], "best": "RDRLURURLDRLDRULDLRDL"}}
	const WAY := {"R": Vector2i(1, 0), "L": Vector2i(-1, 0), "U": Vector2i(0, -1), "D": Vector2i(0, 1)}
	const OUCH := ["That's how it stops.", "It doesn't have a brake. It's got a gnome.", "Sorry. SORRY. It's the mower.", "I meant that. That's a turn.", "It's got two speeds. That's the other one."]
	var map: Array = []
	var w := 0
	var h := 0
	var at := Vector2i.ZERO
	var from := Vector2i.ZERO
	var to := Vector2i.ZERO
	var way := Vector2i.ZERO
	var along := 0.0
	var next_ := Vector2i.ZERO # what he pressed while it was still going
	var goes := 0
	var cut: Dictionary = {} # Vector2i: which way it was cut last
	var tall: Dictionary = {}
	var short: Dictionary = {}
	var things: Dictionary = {}
	var held := 0.0
	var said := ""
	var said_t := 0.0
	var view: SubViewport
	var mower: Node3D
	var man: Person
	var _i := 0

	func begin() -> void:
		map = LAWNS[o.lawn].map
		w = map[0].length()
		h = map.size()
		_build()
		_fresh()

	func _build() -> void:
		view = SubViewport.new()
		view.size = Vector2i(424, 212)
		view.own_world_3d = true
		view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(view)
		var cam := Camera3D.new()
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = maxf(h + 1.7, (w + 2.2) / 2.0)
		view.add_child(cam)
		cam.look_at_from_position(Vector3(0, 1016.0, 9.0), Vector3(0, 1000.0, -0.2))
		var we := WorldEnvironment.new()
		we.environment = Environment.new()
		we.environment.background_mode = Environment.BG_COLOR
		we.environment.background_color = Color("3c5a3a")
		we.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		we.environment.ambient_light_color = Color("a8b0b0")
		we.environment.ambient_light_energy = 0.62
		view.add_child(we)
		var sun := DirectionalLight3D.new()
		sun.rotation_degrees = Vector3(-50, 40, 0)
		sun.light_color = Color("fff0d0")
		sun.light_energy = 1.1
		sun.shadow_enabled = true
		view.add_child(sun)
		_put(Kit.prop("od_lawn", {"wide": w, "deep": h}), Vector2(w / 2.0 - 0.5, h / 2.0 - 0.5))
		for y in h:
			for x in w:
				var c := Vector2i(x, y)
				if map[y][x] == "#":
					var kind: String = ["gnome", "birdbath", "gnome", "bush", "od_bed", "gnome"][(x * 7 + y * 5) % 6]
					var m := Kit.prop(kind, {"c": ["c83a3a", "3a6ac8", "e8b030"][(x + y) % 3]} if kind == "gnome" else {})
					m.scale = Vector3.ONE * (1.35 if kind == "gnome" else 0.9)
					_put(m, Vector2(c))
					things[c] = m
				else:
					tall[c] = Kit.prop("od_grass", {"n": (x * 3 + y * 5) % 4})
					_put(tall[c], Vector2(c))
					short[c] = [Kit.prop("od_cut", {"c": "6aa850"}), Kit.prop("od_cut", {"c": "7cba5c"})]
					for q: Node3D in short[c]: _put(q, Vector2(c))
		mower = Kit.prop("mower")
		view.add_child(mower)
		man = Person.make("Norb", Game.norb_look())
		man.pose = "hold"
		view.add_child(man)

	func _put(n: Node3D, p: Vector2) -> void:
		n.position = Vector3(p.x - w / 2.0 + 0.5, 1000.0, p.y - h / 2.0 + 0.5)
		view.add_child(n)

	func _fresh() -> void:
		for y in h: if (map[y] as String).contains("S"): at = Vector2i((map[y] as String).find("S"), y)
		from = at
		to = at
		way = Vector2i.ZERO
		next_ = Vector2i.ZERO
		goes = 0
		cut.clear()
		for c: Vector2i in tall:
			tall[c].show()
			for q: Node3D in short[c]: q.hide()
		var d: Vector2i = WAY[(LAWNS[o.lawn].best as String)[0]]
		_mow(at, d)
		_place(Vector2(at), d, 0.0)

	func open(c: Vector2i) -> bool:
		return c.x >= 0 and c.y >= 0 and c.x < w and c.y < h and map[c.y][c.x] != "#"

	func _mow(c: Vector2i, d: Vector2i) -> void:
		cut[c] = 1
		tall[c].hide()
		var n := 0 if d.x > 0 or d.y > 0 else 1
		short[c][n].show()
		short[c][1 - n].hide()

	func _place(p: Vector2, d: Vector2i, speed: float) -> void:
		var q := Vector3(p.x - w / 2.0 + 0.5, 1000.0, p.y - h / 2.0 + 0.5)
		var dir := Vector3(d.x, 0, d.y)
		mower.position = q + Vector3(0, sin(t * 60.0) * 0.012, 0)
		mower.rotation.y = atan2(dir.x, dir.z)
		man.position = q - dir * 0.78
		man.rotation.y = atan2(dir.x, dir.z)
		man.speed = speed

	func go(d: Vector2i) -> void:
		if way != Vector2i.ZERO:
			next_ = d
			return
		if not open(at + d):
			_place(Vector2(at), d, 0.0)
			Sound.play("tick", -10.0)
			return
		from = at
		to = at
		while open(to + d): to += d
		way = d
		along = 0.0
		goes += 1
		Sound.play("whir", -14.0)

	func left() -> int: return tall.size() - cut.size()

	func par() -> int: return (LAWNS[o.lawn].best as String).length()

	func auto() -> void:
		if way == Vector2i.ZERO and _i < par():
			go(WAY[(LAWNS[o.lawn].best as String)[_i]])
			_i += 1

	func step(dt: float) -> void:
		said_t -= dt
		if ended: return
		if Input.is_action_pressed("g_use") and not robot and goes > 0 and t > 0.6:
			held += dt
			if held > 0.8:
				held = -99.0
				_fresh()
				said = "I've put it all back. Don't ask me how."
				said_t = 2.5
				Sound.play("paper")
		elif not Input.is_action_pressed("g_use"): held = 0.0
		if way == Vector2i.ZERO:
			man.speed = 0.0
			return
		along += dt * (60.0 if robot else 9.0)
		var far := Vector2(to - from).length()
		for i in int(minf(along, far)) + 1: _mow(from + way * i, way)
		_place(Vector2(from) + Vector2(way) * minf(along, far), way, 3.4)
		if along < far: return
		at = to
		var hit: Node3D = things.get(at + way)
		if hit:
			var tw := hit.create_tween()
			tw.tween_property(hit, "rotation:z", 0.35 * (1.0 if way.x < 0 else -1.0), 0.06)
			tw.tween_property(hit, "rotation:z", 0.0, 0.5).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
			if randf() < 0.25 and said_t <= 0.0:
				said = Fresh.of(OUCH)
				said_t = 2.4
		Sound.play("thud", -12.0)
		way = Vector2i.ZERO
		if left() == 0:
			var k := float(goes) / par()
			said = "That's a lawn. That's what one looks like."
			said_t = 9.0
			Sound.play("good")
			end(3.0 if k <= Settings.by(1.7, 1.35) else 2.0 if k <= Settings.by(3.0, 2.2) else 1.0, 0.1 if robot else 2.0)
		elif next_ != Vector2i.ZERO:
			var n := next_
			next_ = Vector2i.ZERO
			go(n)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		for q: Array in [["g_right", "R"], ["g_left", "L"], ["g_up", "U"], ["g_down", "D"]]:
			if e.is_action_pressed(q[0]) and not e.is_echo():
				go(WAY[q[1]])
				get_viewport().set_input_as_handled()
				return
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: # that way
			var c := view.get_camera_3d().unproject_position(mower.position) * 2.0 + area.position + Vector2(16, 54)
			var d := mouse_at(e) - c
			go(Vector2i(int(signf(d.x)), 0) if absf(d.x) > absf(d.y) else Vector2i(0, int(signf(d.y))))
			get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("THE LAWN", "Mow all of it. It only stops at a wall. %s: which way     hold %s: start again" % [Controls.key("move"), Controls.key("use")])
		var p := area.position
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		draw_texture_rect(view.get_texture(), Rect2(p + Vector2(16, 54), Vector2(848, 424)), false)
		text(p + Vector2(330, 38), "Goes: %d" % goes, 21, UI.TEXT)
		text(p + Vector2(450, 38), "It's been done in %d" % par(), 21, UI.DIM)
		text(p + Vector2(690, 38), "Still long: %d" % left(), 21, UI.GREEN if left() < 6 else UI.TEXT)
		if held > 0.15: bar(p + Vector2(360, 452), 160.0, held / 0.8, UI.AMBER)
		OddMore._words(self, said, said_t, p + Vector2(440, 465))


static func _words(m: Mini, s: String, left: float, at: Vector2) -> void:
	if left <= 0.0 or s == "": return
	var w := Kit.hand.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
	m.draw_rect(Rect2(at - Vector2(w / 2 + 14, 25), Vector2(w + 28, 34)), Color(0, 0, 0, 0.72))
	m.middle(at, s, 24, UI.TEXT, Kit.hand)


class Knot extends Mini:
	## Somebody's put it away without winding it up. Move the ends about till nothing crosses anything. It comes apart
	## because it always did: it's made untangled, and then it's tangled.
	const SIZE := Vector2(780, 356)
	## how many ends, what's on them, the colour of the string, and one seed that comes out nicely
	const KINDS := {
		"lights": {"ends": 7, "on": "bulb", "c": "3a6a44", "seed": 3}, "leads": {"ends": 8, "on": "dog", "c": "b8443a", "seed": 5}, "wool": {"ends": 9, "on": "ball", "c": "d880a8", "seed": 8},
		"plugs": {"ends": 10, "on": "plug", "c": "e88a2a", "seed": 11}, "pasta": {"ends": 11, "on": "meat", "c": "ecd48a", "seed": 14}, "radio": {"ends": 12, "on": "jack", "c": "5a6a7a", "seed": 17},
		"kites": {"ends": 13, "on": "kite", "c": "e8e4d8", "seed": 21}, "more": {"ends": 14, "on": "bulb", "c": "3a6a44", "seed": 24}}
	var kind := {}
	var ends: Array = [] # where they are now
	var home: Array = [] # where they'd be if anybody had wound it up
	var ties: Array = [] # [one end, the other]
	var bad: Dictionary = {} # which ties cross something
	var on_ := 0 # which end he's looking at
	var held := -1
	var was := Vector2.ZERO
	var mouse := false
	var cursor := Vector2(390, 178)
	var moved := 0
	var said := ""
	var said_t := 0.0
	var _i := 0

	func begin() -> void:
		kind = KINDS[o.knot]
		var rng := RandomNumberGenerator.new()
		rng.seed = kind.seed
		var tries := 0
		while home.size() < kind.ends and tries < 9000:
			tries += 1
			var p := Vector2(rng.randf_range(40, SIZE.x - 40), rng.randf_range(34, SIZE.y - 34))
			if home.all(func(q: Vector2) -> bool: return q.distance_to(p) > 104.0): home.append(p)
		var all: Array = []
		for a in home.size(): for b in range(a + 1, home.size()): all.append([a, b])
		all.sort_custom(func(a: Array, b: Array) -> bool: return (home[a[0]] as Vector2).distance_to(home[a[1]]) < (home[b[0]] as Vector2).distance_to(home[b[1]]))
		ends = home.duplicate()
		for q: Array in all: # the short ones first, as long as they don't cross what's there
			if ties.size() >= int(home.size() * 1.5): break
			if ties.filter(func(r: Array) -> bool: return q[0] in r).size() >= 4 or ties.filter(func(r: Array) -> bool: return q[1] in r).size() >= 4: continue
			if not ties.any(func(r: Array) -> bool: return cross(q, r)) and not _over(q): ties.append(q)
		var best := -1
		var top: Array = []
		for i in 30: # round in a ring, in the worst order going
			var order := range(home.size())
			for j in range(order.size() - 1, 0, -1):
				var k := rng.randi_range(0, j)
				var f: int = order[j]
				order[j] = order[k]
				order[k] = f
			for j in order.size(): ends[order[j]] = SIZE / 2.0 + Vector2.from_angle(TAU * j / order.size() - 1.2) * Vector2(SIZE.x * 0.43, SIZE.y * 0.4)
			look()
			if bad.size() > best:
				best = bad.size()
				top = ends.duplicate()
		ends = top
		look()

	func _over(q: Array) -> bool: # over the top of somebody else's end
		for i in ends.size():
			if i not in q and Geometry2D.get_closest_point_to_segment(ends[i], ends[q[0]], ends[q[1]]).distance_to(ends[i]) < 15.0: return true
		return false

	func cross(a: Array, b: Array) -> bool:
		if a[0] in b or a[1] in b: return false
		return Geometry2D.segment_intersects_segment(ends[a[0]], ends[a[1]], ends[b[0]], ends[b[1]]) != null

	func look() -> void:
		bad.clear()
		for i in ties.size():
			if _over(ties[i]): bad[i] = 1
			for j in range(i + 1, ties.size()):
				if cross(ties[i], ties[j]):
					bad[i] = 1
					bad[j] = 1

	func auto() -> void:
		if _i < home.size():
			held = _i
			ends[_i] = home[_i]
			_i += 1
			let_go()

	func let_go() -> void:
		if held < 0: return
		if robot or (ends[held] as Vector2).distance_to(was) > 6.0: moved += 1
		held = -1
		Sound.play("pin", -8.0)
		look()
		if bad.is_empty() and not ended:
			said = "It's a string. It's one string! It was only ever upset."
			said_t = 9.0
			Sound.play("good")
			var k := float(moved) / ends.size()
			end(3.0 if k <= Settings.by(2.0, 1.3) else 2.0 if k <= Settings.by(4.0, 2.4) else 1.0, 0.1 if robot else 2.2)

	func pick(i: int) -> void:
		held = i
		was = ends[i]
		Sound.play("tick", -8.0)

	func step(dt: float) -> void:
		said_t -= dt
		if ended: return
		var s := Controls.stick()
		if s.length() > 0.1:
			mouse = false
			if held >= 0: cursor = ends[held]
			cursor = (cursor + s.limit_length(1.0) * dt * (420.0 if held >= 0 else 520.0)).clamp(Vector2.ZERO, SIZE)
			if held >= 0: _drag(cursor)
		if held < 0: _nearest()

	func _nearest() -> void:
		var d := 9999.0
		for i in ends.size():
			if (ends[i] as Vector2).distance_to(cursor) < d:
				d = (ends[i] as Vector2).distance_to(cursor)
				on_ = i

	func _drag(p: Vector2) -> void:
		ends[held] = p.clamp(Vector2(18, 18), SIZE - Vector2(18, 18))
		look()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3: return
		if e is InputEventMouseMotion:
			mouse = true
			cursor = mouse_at(e) - area.position - Vector2(50, 84)
			if held >= 0: _drag(cursor)
			else: _nearest()
		elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
			cursor = mouse_at(e) - area.position - Vector2(50, 84)
			if e.pressed and held < 0:
				_nearest()
				if (ends[on_] as Vector2).distance_to(cursor) < 40.0: pick(on_)
			elif not e.pressed or held >= 0: let_go()
		elif e.is_action_pressed("g_use") and not e.is_echo():
			if held >= 0: let_go()
			else:
				pick(on_)
				cursor = ends[on_]
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("THE KNOT", "%s: which end          %s: pick it up, put it down          Nothing should cross" % [Controls.key("move"), Controls.key("use")])
		var p := area.position + Vector2(50, 84)
		Solid.table(self, Rect2(p - Vector2(34, 28), SIZE + Vector2(68, 46)), Color("74583e"))
		text(area.position + Vector2(330, 38), "Moves: %d" % moved, 21, UI.TEXT)
		text(area.position + Vector2(620, 38), "Still crossed: %d of %d" % [bad.size(), ties.size()], 21, UI.GREEN if bad.size() < 4 else UI.TEXT)
		var c := Color(kind.c as String)
		for i in ties.size():
			var a: Vector2 = p + ends[ties[i][0]]
			var b: Vector2 = p + ends[ties[i][1]]
			draw_line(a + Vector2(2, 5), b + Vector2(2, 5), Color(0, 0, 0, 0.3), 7.0, true)
			draw_line(a, b, c.lerp(Color("30241c"), 0.5) if bad.has(i) else c.lightened(0.12), 7.0, true)
			if bad.has(i): draw_dashed_line(a, b, Color("ff7a5a"), 2.0, 12.0)
			elif kind.on == "bulb": # it works, so they come on
				for j in 3: draw_circle(a.lerp(b, (j + 1) / 4.0) + Vector2(0, 5), 5.0, [Color("ff5a4a"), Color("ffd84a"), Color("5ad87a"), Color("5ab0ff")][(i + j) % 4])
		for i in ends.size():
			var ok := not range(ties.size()).any(func(k: int) -> bool: return i in ties[k] and bad.has(k))
			_end(p + ends[i] - (Vector2(0, 6) if held == i else Vector2.ZERO), i, ok)
			if i == (held if held >= 0 else on_) and not ended: draw_arc(p + ends[i], 25.0 + sin(t * 5.0) * 1.5, 0, TAU, 28, UI.AMBER if held == i else Color(1, 1, 1, 0.8), 3.0, true)
		if not mouse and held < 0 and not ended: draw_circle(p + cursor, 4.0, Color(1, 1, 1, 0.7))
		OddMore._words(self, said, said_t, area.position + Vector2(440, 470))

	func _end(c: Vector2, i: int, ok: bool) -> void:
		draw_circle(c + Vector2(3, 6), 16.0, Color(0, 0, 0, 0.3))
		if ok and kind.on == "bulb": draw_circle(c, 24.0, Color([Color("ff5a4a"), Color("ffd84a"), Color("5ad87a"), Color("5ab0ff")][i % 4], 0.3))
		Solid.stand(self, "%s %d %s" % [kind.on, i % 12, ok], c, 1.0, _solid_end.bind(i, ok), {"size": Vector2(130, 80), "low": 34.0, "pitch": 24.0, "yaw": -12.0})

	func _solid_end(s_: Solid, i: int, ok: bool) -> void:
		var c := Vector2.ZERO
		match kind.on:
			"bulb":
				var q: Color = [Color("ff5a4a"), Color("ffd84a"), Color("5ad87a"), Color("5ab0ff")][i % 4]
				s_.draw_circle(c, 14.0, q if ok else q.darkened(0.6))
				s_.draw_rect(Rect2(c + Vector2(-6, -21), Vector2(12, 9)), Color("2a4a30"))
				s_.draw_circle(c + Vector2(-4, -4), 3.5, Color(1, 1, 1, 0.7 if ok else 0.2))
			"dog":
				var q: Color = [Color("c89058"), Color("6a4a34"), Color("e8dcc8"), Color("4a4448")][i % 4]
				for s: float in [-1.0, 1.0]: s_.draw_circle(c + Vector2(s * 14, -4), 7.0, q.darkened(0.25))
				s_.draw_circle(c, 15.0, q)
				s_.draw_circle(c + Vector2(0, 6), 7.0, q.lightened(0.35))
				s_.draw_circle(c + Vector2(0, 3), 3.0, Color("1a1614"))
				for s: float in [-5.0, 5.0]: s_.draw_circle(c + Vector2(s, -4), 2.2, Color("1a1614") if i % 4 != 3 else Color("f0e8d8"))
				if ok: s_.draw_circle(c + Vector2(0, 12), 3.5, Color("e87a8a"))
			"ball":
				var q: Color = [Color("d880a8"), Color("80a8d8"), Color("d8c060")][i % 3]
				s_.draw_circle(c, 16.0, q)
				for j in 3: s_.draw_arc(c, 13.0 - j * 4, 0.4 + j, 3.0 + j, 12, q.darkened(0.25), 2.0)
			"plug":
				for s: float in [-5.0, 5.0]: s_.draw_rect(Rect2(c + Vector2(s - 2, -24), Vector2(4, 11)), Color("c8ccd0"))
				s_.draw_rect(Rect2(c - Vector2(13, 14), Vector2(26, 28)), Color("2e2a2c"))
				s_.draw_circle(c + Vector2(0, 5), 4.0, Color("5ae07a") if ok else Color("e04a3a"))
			"meat":
				s_.draw_circle(c, 16.0, Color("8a4a2c"))
				for j in 5: s_.draw_circle(c + Vector2.from_angle(j * 1.3 + i) * 8.0, 2.5, Color("a8643c"))
				s_.draw_arc(c, 13.0, 3.4, 5.4, 10, Color("d8482a"), 5.0)
			"jack":
				s_.draw_rect(Rect2(c + Vector2(-4, -26), Vector2(8, 16)), Color("d8b050"))
				s_.draw_rect(Rect2(c - Vector2(9, 12), Vector2(18, 28)), Color("20242a"))
				s_.draw_rect(Rect2(c - Vector2(9, 2), Vector2(18, 4)), [Color("e04a3a"), Color("5ab0ff"), Color("e8c040")][i % 3])
			"kite":
				var q: Color = [Color("e04a3a"), Color("3a8ad8"), Color("e8b030"), Color("5ab05a")][i % 4]
				s_.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -22), c + Vector2(17, -4), c + Vector2(0, 22), c + Vector2(-17, -4)]), q)
				s_.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -22), c + Vector2(17, -4), c + Vector2(0, -4)]), q.lightened(0.3))
				s_.draw_colored_polygon(PackedVector2Array([c + Vector2(0, 22), c + Vector2(-17, -4), c + Vector2(0, -4)]), q.darkened(0.25))

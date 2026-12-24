class_name LittleGames
## The small games of the Little Town (littletown.gd): the signal box, the tweezers, what's changed, the cat, and the 4:15.

const RED := Color("ff6a5a")


static func play(which: String, o := {}) -> Mini:
	return {"box": Points, "people": Tweezers, "changed": Changed, "cat": Cat, "cab": Cab}[which].new(o)


static func by(gentle: float, regular: float) -> float: return ConGames.by(gentle, regular)


## A house the size of a sandwich, seen from the front. `d` is what it is: kind, col, roof, lit, bit.
static func little(m: Mini, at: Vector2, k: float, d: Dictionary) -> void:
	m.draw_set_transform(at, 0.0, Vector2(k, k))
	var c := Color(d.get("col", "c86a4a")); var r := Color(d.get("roof", "4a3a3a"))
	var glass := Color("ffe08a") if d.get("lit", false) else Color("4a6070")
	match int(d.get("kind", 0)):
		0: # a house
			m.draw_rect(Rect2(-30, -40, 60, 40), c)
			m.draw_colored_polygon(PackedVector2Array([Vector2(-37, -38), Vector2(0, -68), Vector2(37, -38)]), r)
			m.draw_rect(Rect2(-22, -30, 15, 14), glass); m.draw_rect(Rect2(7, -26, 14, 26), r.darkened(0.2))
		1: # a shop
			m.draw_rect(Rect2(-36, -48, 72, 48), c); m.draw_rect(Rect2(-38, -54, 76, 8), r)
			m.draw_rect(Rect2(-29, -26, 34, 20), glass); m.draw_rect(Rect2(12, -30, 15, 30), r.darkened(0.2))
			for i in 6: m.draw_rect(Rect2(-36 + i * 12, -38, 12, 9), r if i % 2 else Color("f0e8d8"))
		2: # a tree
			m.draw_rect(Rect2(-4, -20, 8, 20), Color("7a5438")); m.draw_circle(Vector2(0, -38), 23, c.lerp(Color("4a8a3a"), 0.6)); m.draw_circle(Vector2(-12, -30), 14, c.lerp(Color("4a8a3a"), 0.72))
			if d.get("lit", false): m.draw_circle(Vector2(8, -44), 5, Color("d8483a")); m.draw_circle(Vector2(-8, -34), 5, Color("d8483a"))
		3: # a water tower
			for z: float in [-17.0, 17.0]: m.draw_line(Vector2(z, 0), Vector2(z * 0.7, -44), Color("6a6a70"), 4)
			m.draw_rect(Rect2(-24, -66, 48, 30), c); m.draw_colored_polygon(PackedVector2Array([Vector2(-27, -66), Vector2(0, -80), Vector2(27, -66)]), r)
			if d.get("lit", false): m.draw_circle(Vector2(0, -82), 5, RED)
		4: # a car
			m.draw_rect(Rect2(-32, -22, 64, 15), c); m.draw_rect(Rect2(-17, -36, 34, 15), c.lightened(0.1)); m.draw_rect(Rect2(-13, -33, 26, 11), glass)
			for z: float in [-18.0, 18.0]: m.draw_circle(Vector2(z, -6), 8, Color("1c1c20")); m.draw_circle(Vector2(z, -6), 3, r.lightened(0.4))
	match int(d.get("bit", 0)): # and something next to it, or on it
		1: m.draw_line(Vector2(30, 0), Vector2(30, -34), Color("e8e0d0"), 3); m.draw_rect(Rect2(30, -34, 16, 10), RED)
		2: m.draw_rect(Rect2(-46, -12, 11, 12), Color("4a7ab8")); m.draw_rect(Rect2(-48, -14, 15, 4), Color("7aa8d8"))
		3: m.draw_circle(Vector2(38, -5), 6, Color("fff0d8")); m.draw_circle(Vector2(43, -11), 4, Color("fff0d8")); m.draw_line(Vector2(46, -11), Vector2(50, -10), Color("e8902a"), 3)
	m.draw_set_transform(Vector2.ZERO)


## One of Pete's people, an inch tall with a round base.
static func tiny(m: Mini, at: Vector2, k: float, top: Color, hat := false, turn := 0.0) -> void:
	m.draw_set_transform(at, turn, Vector2(k, k))
	m.draw_circle(Vector2(0, 0), 9, Color("5a7a4a"))
	m.draw_rect(Rect2(-5, -14, 4, 14), Color("33343e")); m.draw_rect(Rect2(1, -14, 4, 14), Color("33343e"))
	m.draw_rect(Rect2(-8, -30, 16, 17), top); m.draw_circle(Vector2(0, -36), 7, Color("ecc4aa"))
	if hat: m.draw_rect(Rect2(-11, -42, 22, 3), Color("16161a")); m.draw_rect(Rect2(-6, -49, 12, 8), Color("26262e"))
	m.draw_set_transform(Vector2.ZERO)


# ================================================================ the signal box

class Points extends Mini:
	## Four ways out and three levers. They all think theirs is the important one.
	const WHERE := [["FALLS", "e8584a"], ["GRAVY", "e8b03a"], ["LAKE", "5ab0e0"], ["OHIO", "7ac86a"]]
	## Each shift: how many trains, how often, how fast, how many change their minds.
	const SHIFTS := [[12, 1.0, 1.0, 0.0], [15, 0.9, 1.06, 0.12], [18, 0.82, 1.14, 0.2], [21, 0.74, 1.22, 0.26], [24, 0.66, 1.32, 0.32], [999, 1.0, 1.0, 0.2]]
	const OOPS := ["That's forty people in the wrong OHIO.", "They'll like it there. They'll have to.", "I've sent the gravy to the FALLS.", "A tiny man's shaking a tiny FIST."]
	const A := Vector2(250, 268)
	const B := Vector2(450, 172)
	const C := Vector2(450, 364)
	const ENDS := [Vector2(700, 118), Vector2(700, 222), Vector2(700, 316), Vector2(700, 420)]
	var lever := [0, 0, 0] # which way each one is set: 0 up, 1 down
	var trains: Array = [] # {to, d, path, was, mind}
	var sent := 0
	var right := 0
	var wrong := 0
	var next := 0.6
	var q: Array = []
	var said := ""
	var said_t := 0.0
	var pop := [0.0, 0.0, 0.0]

	func matters() -> int: return 1

	func begin() -> void: q = SHIFTS[clampi(int(o.get("i", 0)), 0, 5)]
	func forever() -> bool: return int(q[0]) > 900
	func pace() -> float: return 1.0 + minf(sent * 0.022, 1.8) if forever() else 1.0
	func auto() -> void:
		right = 40
		end(1.0)

	func score() -> float: return clampf(right / 100.0, 0.0, 1.0) if forever() else clampf(float(right) / int(q[0]), 0.05, 1.0)

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		said_t -= dt
		for i in 3: pop[i] = maxf(pop[i] - dt * 4.0, 0.0)
		next -= dt
		if next <= 0.0 and sent < int(q[0]):
			next = LittleGames.by(2.7, 2.0) * float(q[1]) / pace() * randf_range(0.85, 1.2)
			sent += 1
			var to := randi() % 4
			trains.append({"to": to, "d": 0.0, "path": [Vector2(20, 268), A], "mind": posmod(to + 1 + randi() % 3, 4) if randf() < float(q[3]) else -1, "at": Vector2(20, 268), "dir": Vector2.RIGHT, "out": -1})
		var v := LittleGames.by(112, 148) * float(q[2]) * pace()
		for r: Dictionary in trains:
			r.d += v * dt
			if r.mind >= 0 and r.d > 105.0: # "Actually..."
				r.to = r.mind
				r.mind = -1
				r["changed"] = 1.3
				Sound.play("tick")
			if r.has("changed"): r.changed -= dt
			_roll(r)
			if r.d > 800.0 or r.at.x > 760: _home(r)
		trains = trains.filter(func(r: Dictionary) -> bool: return not r.get("gone", false))
		if (sent >= int(q[0]) and trains.is_empty()) or (forever() and (wrong >= 3 or right >= 100)):
			Sound.play("win" if score() > 0.6 or forever() else "good")
			end(score(), 0.8)

	## Along the line. At a lever it goes whichever way the lever's set when it gets there.
	func _roll(r: Dictionary) -> void:
		var left: float = r.d
		var i := 0
		while i + 1 < r.path.size():
			var a: Vector2 = r.path[i]; var b: Vector2 = r.path[i + 1]
			var far := a.distance_to(b)
			if left < far:
				r.at = a.lerp(b, left / far)
				r.dir = (b - a).normalized()
				return
			left -= far
			i += 1
			if i + 1 == r.path.size():
				match r.path.size():
					2: r.path.append([B, C][lever[0]])
					3:
						var low: bool = b == C
						r.out = (2 if low else 0) + int(lever[2 if low else 1])
						r.path.append(ENDS[r.out])
					4: r.path.append(b + Vector2(140, 0))
					_:
						r.at = b
						return

	func _home(r: Dictionary) -> void:
		r["gone"] = true
		if r.out == r.to:
			right += 1
			Sound.play("good", -10.0)
		else:
			wrong += 1
			said = OOPS[wrong % OOPS.size()]
			said_t = 2.2
			Sound.play("bad", -5.0)

	func throw(i: int, to := -1) -> void:
		var n: int = 1 - lever[i] if to < 0 else to
		if lever[i] == n: return
		lever[i] = n
		pop[i] = 1.0
		Sound.play("lock", -8.0, 1.3)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or (e is InputEventKey and e.echo): return
		var i := -1
		if e.is_action_pressed("g_left") or e.is_action_pressed("g_use") and not e is InputEventMouseButton: i = 0
		elif e.is_action_pressed("g_up"): i = 1
		elif e.is_action_pressed("g_down"): i = 2
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for k in 3:
				if (mouse_at(e) - area.position).distance_to([A, B, C][k]) < 70: i = k
		if i < 0: return
		get_viewport().set_input_as_handled()
		throw(i)

	func _draw() -> void:
		frame("THE SIGNAL BOX", "Left: the first lever. Up: the top one. Down: the bottom one. Send each train to its own COLOR.")
		var a := area.position
		draw_rect(Rect2(a + Vector2(2, 58), Vector2(876, 420)), Color("5f8248"))
		for i in 26: draw_circle(a + Vector2(30 + (i * 137) % 830, 80 + (i * 71) % 380), 9 + i % 7, Color("52743e"))
		for q2: Array in [[Vector2(110, 160), 0, "c86a4a"], [Vector2(320, 110), 1, "d8b04a"], [Vector2(330, 460), 0, "8ab0c0"], [Vector2(130, 440), 2, "4a8a3a"], [Vector2(590, 280), 3, "c8c8d0"], [Vector2(210, 120), 2, "4a8a3a"]]: LittleGames.little(self, a + q2[0], 0.8, {"kind": q2[1], "col": q2[2]})
		var lines := [[Vector2(2, 268), A, -1, 0], [A, B, 0, 0], [A, C, 0, 1], [B, ENDS[0], 1, 0], [B, ENDS[1], 1, 1], [C, ENDS[2], 2, 0], [C, ENDS[3], 2, 1]]
		for e: Vector2 in ENDS: lines.append([e, e + Vector2(174, 0), -1, 0])
		for l: Array in lines:
			var n: Vector2 = (l[1] - l[0]).normalized()
			for i in int(l[0].distance_to(l[1]) / 15.0): draw_line(a + l[0] + n * (i * 15 + 6) + n.orthogonal() * 12, a + l[0] + n * (i * 15 + 6) - n.orthogonal() * 12, Color("6a4e36"), 5)
			for z: float in [-7.0, 7.0]: draw_line(a + l[0] + n.orthogonal() * z, a + l[1] + n.orthogonal() * z, Color("b8bcc0"), 3)
		for i in 3: # and which way each one goes
			var p: Vector2 = [A, B, C][i]
			var to: Vector2 = [[B, C], [ENDS[0], ENDS[1]], [ENDS[2], ENDS[3]]][i][lever[i]]
			var n := (to - p).normalized()
			draw_line(a + p, a + p + n * 74, UI.GREEN, 9 + pop[i] * 6)
			draw_colored_polygon(PackedVector2Array([a + p + n * 92, a + p + n * 68 + n.orthogonal() * 15, a + p + n * 68 - n.orthogonal() * 15]), UI.GREEN)
			draw_circle(a + p, 21 + pop[i] * 5, Color("16161a")); draw_arc(a + p, 21 + pop[i] * 5, 0, TAU, 24, UI.AMBER, 4)
			middle(a + p + Vector2(0, 9), ["<", "^", "v"][i], 24, UI.TEXT, Kit.bold)
		for i in 4:
			var r := Rect2(a + ENDS[i] + Vector2(66, -42), Vector2(106, 26))
			draw_rect(r, Color(WHERE[i][1])); middle(r.get_center() + Vector2(0, 8), WHERE[i][0], 21, Color("16161a"), Kit.bold)
		for r: Dictionary in trains:
			var c := Color(WHERE[r.to][1])
			for k in 3:
				var p: Vector2 = a + r.at - r.dir * k * 27
				if p.x < a.x + 14 or p.x > a.x + 866: continue
				draw_set_transform(p, r.dir.angle(), Vector2.ONE)
				draw_rect(Rect2(-12, -11, 24, 22), c if k == 0 else c.darkened(0.12 * k)); draw_rect(Rect2(-12, -11, 24, 22), Color("16161a"), false, 2)
				if k == 0: draw_circle(Vector2(6, 0), 5, Color("16161a"))
				draw_set_transform(Vector2.ZERO)
			if r.at.x < 690: middle(a + r.at + Vector2(0, -20), WHERE[r.to][0][0] if r.get("changed", 0.0) <= 0.0 else "\"Actually...\"", 22, Color("fffbe8"), Kit.bold)
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 96), said, RED, 22)
		var w := "Sent right: %d" % right + ("   Lives: %d" % maxi(3 - wrong, 0) if forever() else " of %d" % int(q[0]))
		draw_string(Kit.bold, a + Vector2(400, 40), w, HORIZONTAL_ALIGNMENT_RIGHT, 456, 23, UI.AMBER)


# ================================================================ the tweezers

class Tweezers extends Mini:
	## Pete's people, one at a time, with a steady hand. His isn't.
	const WHO := [["A man who's missed his bus", "4a6a9a", "He's STILL missed it."], ["A lady with a very small dog", "c85a7a", "I can't find the dog. I'm BREATHING on something."], ["The sheriff, not looking", "8a7a4a", "Facing the wrong way. That's just ACCURATE."], ["A kid with a balloon", "e8b03a", "He's holding a pinhead. He's THRILLED."], ["A man on a ladder", "5a8a5a", "What's he looking AT up there?"], ["A bride", "f0ece4", "She's been getting married since 1988."], ["Somebody's uncle", "a8583a", "There's always ONE."]]
	var i := 0
	var at_ := Vector2.ZERO
	var v := Vector2.ZERO
	var mark := Vector2.ZERO
	var air := 1.0
	var gasp := false
	var glue := 1.0
	var got: Array = [] # how well each went, 0 to 1
	var put: Array = []
	var said := ""
	var said_t := 0.0
	var rest := 0.0

	func matters() -> int: return 1

	func many() -> int: return int(o.get("many", 6))
	func auto() -> void: end(1.0)
	func begin() -> void: _next()

	func _next() -> void:
		glue = 1.0
		at_ = Vector2(440 + (120 if i % 2 else -120), 250)
		v = Vector2.ZERO
		mark = Vector2(110 + (i * 263 + randi() % 90) % 650, 300 + randi() % 130)

	func shake() -> Vector2:
		var k := LittleGames.by(15.0, 25.0) * (1.0 + i * 0.09) * (0.3 if held() else 1.7 if gasp else 1.0)
		return Vector2(sin(t * 7.3) + sin(t * 12.1 + 1.0) * 0.6, cos(t * 8.7) + sin(t * 14.3) * 0.6) * k

	func held() -> bool: return Input.is_action_pressed("g_run") and not gasp and air > 0.0

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		said_t -= dt
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				i += 1
				if i >= many(): end(clampf(got.reduce(func(x: float, y: float) -> float: return x + y, 0.0) / many(), 0.05, 1.0), 0.3)
				else: _next()
			return
		if held():
			air -= dt / LittleGames.by(3.4, 2.3)
			if air <= 0.0:
				gasp = true
				_say("GASP.", RED)
		else:
			air = minf(air + dt / 2.4, 1.0)
			if gasp and air > 0.65: gasp = false
		v = v.lerp(Controls.stick() * (120.0 if held() else 250.0), 1.0 - exp(-dt * 7.0))
		at_ = (at_ + v * dt).clamp(Vector2(60, 240), Vector2(800, 446))
		glue -= dt / LittleGames.by(16.0, 10.5)
		if glue <= 0.0: _drop()

	func _say(w: String, c: Color) -> void:
		said = w
		said_t = 1.6
		said_col = c
	var said_col := Color.WHITE

	func _drop() -> void:
		var p := at_ + shake()
		var d := p.distance_to(mark)
		var k := 1.0 if d < 9.0 else 0.8 if d < 19.0 else 0.45 if d < 38.0 else 0.0
		got.append(k)
		put.append([p, k, i])
		_say(WHO[i % WHO.size()][2] if k >= 0.8 else "He's in the ROAD. He'll be fine. It's a very small road." if k > 0.0 else "He's face down in a HEDGE.", UI.GREEN if k >= 0.8 else UI.AMBER if k > 0.0 else RED)
		Sound.play("good" if k >= 0.8 else "pop" if k > 0.0 else "bad", -5.0)
		rest = 1.25

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or rest > 0.0 or (e is InputEventKey and e.echo) or not pressed(e): return
		get_viewport().set_input_as_handled()
		_drop()

	func _draw() -> void:
		frame("PETE'S PEOPLE", "Move the tweezers to the spot. Hold %s to hold my BREATH. %s to let go." % [Controls.key("run"), Controls.key("use")])
		var a := area.position
		draw_rect(Rect2(a + Vector2(2, 58), Vector2(876, 420)), Color("8a9a6a")); draw_rect(Rect2(a + Vector2(2, 58), Vector2(876, 160)), Color("a8c4cc"))
		for k in 9: LittleGames.little(self, a + Vector2(56 + k * 96, 236), 1.15, {"kind": [0, 1, 0, 2, 1, 0, 3, 0, 2][k], "col": ["c86a4a", "d8b04a", "8ab0c0", "4a8a3a", "b87aa0", "e0d8c0", "b8c0c8", "7a9a8a", "4a8a3a"][k], "lit": k % 3 == 0})
		draw_rect(Rect2(a + Vector2(2, 240), Vector2(876, 34)), Color("c8c0b0")); draw_rect(Rect2(a + Vector2(2, 356), Vector2(876, 44)), Color("5a5a5e"))
		for k in 11: draw_rect(Rect2(a + Vector2(24 + k * 80, 375), Vector2(40, 5)), Color("e8dcb0"))
		for q: Array in put: LittleGames.tiny(self, a + q[0], 1.15, Color(WHO[q[2] % WHO.size()][1]), false, 0.0 if q[1] >= 0.8 else 0.35 if q[1] > 0.0 else 1.5)
		if i < many() and rest <= 0.0:
			var c := UI.GREEN.lerp(RED, 1.0 - glue)
			for r: float in [9.0, 19.0, 38.0]: draw_arc(a + mark, r, 0, TAU, 30, Color(c, 1.0 if r < 10 else 0.55), 3)
			draw_arc(a + mark, 46, -PI / 2, -PI / 2 + TAU * glue, 30, c, 5)
			var p := a + at_ + shake()
			LittleGames.tiny(self, p, 1.3, Color(WHO[i % WHO.size()][1]))
			for z: float in [-1.0, 1.0]: draw_line(p + Vector2(z * 9, -44), p + Vector2(44 + z * 14, -128), Color("d0d4d8"), 6)
			draw_circle(p, 3, Color.WHITE)
			middle(a + Vector2(440, 92), "%d of %d: %s" % [i + 1, many(), WHO[i % WHO.size()][0]], 23, Color("20282a"), Kit.bold)
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 142), said, said_col, 23)
		text(a + Vector2(560, 40), "Breath", 20, UI.DIM); bar(a + Vector2(636, 26), 214, air, RED if gasp else UI.GREEN)


# ================================================================ what's changed

class Changed extends Mini:
	## Last week's photograph, and this week's town. Somebody keeps moving things.
	const COLS := ["c86a4a", "d8b04a", "6a9ac0", "b87aa0", "e0d8c0", "6aa07a"]
	const ROOFS := ["4a3a3a", "8a3a32", "3a5a6a", "5a6a3a"]
	const W := 5
	const H := 3
	var was: Array = []
	var now: Array = []
	var diff: Array = []
	var found: Array = []
	var cur := Vector2i(2, 1)
	var round_ := 0
	var left := 30.0
	var all := 30.0
	var hits := 0
	var total := 0
	var spare := 0.0
	var oops := 0
	var flash := 0.0
	var flash_at := -1
	var move := 0.0
	var rest := 0.0

	func matters() -> int: return 1

	func rounds() -> int: return 3
	func auto() -> void: end(1.0)
	func begin() -> void: _deal()

	func _one() -> Dictionary: return {"kind": randi() % 5, "col": COLS.pick_random(), "roof": ROOFS.pick_random(), "lit": randf() < 0.5, "bit": randi() % 4}

	func _deal() -> void:
		was.clear(); now.clear(); found.clear()
		for i in W * H: was.append(_one())
		now = was.duplicate(true)
		var l := range(W * H)
		l.shuffle()
		diff = l.slice(0, 3 + round_)
		total += diff.size()
		for i: int in diff:
			var d: Dictionary = now[i]
			var what: String = ["col", "bit", "lit", "kind"][randi() % (4 if round_ == 0 else 3)]
			match what:
				"col": d.col = COLS[(COLS.find(d.col) + 1 + randi() % (COLS.size() - 1)) % COLS.size()] if d.kind != 2 else d.col
				"bit": d.bit = (int(d.bit) + 1 + randi() % 3) % 4
				"lit": d.lit = not d.lit
				"kind": d.kind = (int(d.kind) + 1 + randi() % 4) % 5
			if d.hash() == was[i].hash(): d.bit = (int(d.bit) + 1) % 4 # trees are always green
		all = LittleGames.by(46.0, 31.0) + round_ * LittleGames.by(9.0, 6.0)
		left = all

	func step(dt: float) -> void:
		if ended or t < 0.8: return
		flash -= dt
		if rest > 0.0:
			rest -= dt
			if rest <= 0.0:
				round_ += 1
				if round_ >= rounds(): end(clampf(float(hits) / total * 0.85 + spare / rounds() * 0.35 - oops * 0.02, 0.05, 1.0))
				else: _deal()
			return
		var s := Controls.stick()
		move -= dt
		if s.length() < 0.4: move = 0.0
		elif move <= 0.0:
			move = 0.19
			var d := Vector2i(int(signf(s.x)), 0) if absf(s.x) > absf(s.y) else Vector2i(0, int(signf(s.y)))
			cur = Vector2i(posmod(cur.x + d.x, W), posmod(cur.y + d.y, H))
			Sound.play("tick", -14.0)
		left -= dt
		if left <= 0.0:
			Sound.play("bad")
			rest = 1.9

	func mark(i: int) -> void:
		if i in found: return
		flash = 0.5
		flash_at = i
		if i in diff:
			found.append(i)
			hits += 1
			Sound.play("good", -4.0)
			if found.size() == diff.size():
				spare += left / all
				rest = 1.1
				Sound.play("win", -6.0)
		else:
			oops += 1
			left -= 4.0
			Sound.play("bad", -7.0)

	func spot(side: int, i: int) -> Vector2: return area.position + Vector2(62 + side * 440 + (i % W) * 79, 190 + (i / W) * 112)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or rest > 0.0 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			for i in W * H:
				for side in 2:
					if mouse_at(e).distance_to(spot(side, i) - Vector2(0, 30)) < 42: cur = Vector2i(i % W, i / W)
			return
		if not pressed(e): return
		get_viewport().set_input_as_handled()
		mark(cur.y * W + cur.x)

	func _draw() -> void:
		frame("WHAT'S CHANGED", "Find what's DIFFERENT. Move, and press %s. A wrong guess costs four seconds." % Controls.key("use"))
		var a := area.position
		for side in 2:
			var r := Rect2(a + Vector2(14 + side * 440, 70), Vector2(412, 392))
			draw_rect(r, Color("f0ece0") if side == 0 else Color("4a4238")); draw_rect(r.grow(-9), Color("8a9a6a") if side else Color("949a78"))
			middle(r.position + Vector2(206, 34), ["LAST WEEK", "NOW"][side], 23, Color("16201a"), Kit.bold)
			for i in W * H:
				var p := spot(side, i)
				draw_rect(Rect2(p + Vector2(-36, 1), Vector2(72, 6)), Color(0, 0, 0, 0.16))
				LittleGames.little(self, p, 0.78, was[i] if side == 0 else now[i])
				if i in found: draw_arc(p - Vector2(0, 26), 40, 0, TAU, 30, UI.GREEN, 5)
				elif rest > 0.0 and i in diff: draw_arc(p - Vector2(0, 26), 40, 0, TAU, 30, RED, 5)
			var c := cur.y * W + cur.x
			draw_rect(Rect2(spot(side, c) + Vector2(-41, -72), Vector2(82, 84)), UI.AMBER if side else Color(UI.AMBER, 0.6), false, 4)
			if flash > 0.0 and flash_at >= 0 and flash_at not in found: shout(spot(side, flash_at) - Vector2(0, 10), "X", 54, RED, Kit.title)
		text(a + Vector2(330, 40), "Found %d of %d" % [found.size(), diff.size()], 23, UI.AMBER, Kit.bold)
		text(a + Vector2(560, 40), "%d of %d" % [mini(round_ + 1, rounds()), rounds()], 20, UI.DIM); bar(a + Vector2(636, 26), 214, left / all, UI.GREEN if left > 9 else RED)


# ================================================================ the cat

class Cat extends Mini:
	## A cat, downtown, at one to eighty seven. There's a red dot. He follows it, when he wants to.
	const HOME := Vector2(812, 268)
	const WALK := [["1", Vector2(515, 199)], ["2", Vector2(271, 333)], ["3", Vector2(759, 420)]] # he likes to go the same way round
	const CRUSH := ["There goes the BANK.", "That was somebody's PORCH.", "He's sitting on the LIBRARY.", "Evacuate MAIN STREET!", "The insurance won't cover CAT."]
	var homes: Array = [] # {at, d, flat}
	var dot := Vector2(190, 199)
	var cats: Array = [] # {at, v, mood, pounce, c, home}
	var lost := 0
	var said := ""
	var said_t := 0.0
	var clock := 0.0
	var buses: Array = [] # {at, v, c}

	func matters() -> int: return 1

	func auto() -> void: end(1.0)

	func begin() -> void:
		for i in 3: buses.append({"at": [Vector2(560, 199), Vector2(140, 333), Vector2(637, 90)][i], "v": [Vector2(-1, 0), Vector2(1, 0), Vector2(0, 1)][i], "c": ["e8b03a", "4a8ad8", "d8584a"][i]})
		for i in 15:
			var p := Vector2(210 + (i % 5) * 122 + randf_range(-20, 20), 130 + (i / 5) * 134 + randf_range(-20, 20))
			homes.append({"at": p, "d": {"kind": [0, 1, 0, 3, 0][i % 5], "col": Changed.COLS[i % 6], "roof": Changed.ROOFS[i % 4], "lit": true}, "flat": false})
		for i in int(o.get("cats", 1)): cats.append({"at": Vector2(80, 199 + i * 134), "v": Vector2.ZERO, "mood": 0.0, "wait": 0.0, "c": ["d88a4a", "5a5a62"][i], "home": false, "been": 0, "bus": 0.0})

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		said_t -= dt
		clock += dt
		dot = (dot + Controls.stick() * LittleGames.by(300.0, 340.0) * dt).clamp(Vector2(30, 86), Vector2(850, 452))
		for b: Dictionary in buses:
			b.at += b.v * LittleGames.by(62.0, 92.0) * dt
			if b.at.x < 30 or b.at.x > 745: b.v.x = 1.0 if b.at.x < 30 else -1.0
			if b.at.y < 84 or b.at.y > 452: b.v.y = 1.0 if b.at.y < 84 else -1.0
		for c: Dictionary in cats:
			if c.home: continue
			c.wait -= dt
			c.bus -= dt
			var chase := Vector2.ZERO
			for b: Dictionary in buses:
				if b.at.distance_to(c.at) < LittleGames.by(62.0, 82.0) and c.bus < -LittleGames.by(3.2, 2.2):
					c.bus = 0.9
					Sound.play("meow", -9.0)
				if c.bus > 0.0 and (chase == Vector2.ZERO or b.at.distance_to(c.at) < chase.distance_to(c.at)): chase = b.at
			var d: float = c.at.distance_to(dot)
			var top := LittleGames.by(135.0, 188.0)
			if c.wait > 0.0:
				c.v = c.v.lerp(Vector2.ZERO, 1.0 - exp(-dt * 8.0))
			elif chase != Vector2.ZERO: c.v = c.v.lerp((chase - c.at).normalized() * top * 0.75, 1.0 - exp(-dt * 4.0)) # a BUS
			elif d < 34.0: # got it. Has he got it?
				c.wait = 0.75
				c.mood = 0.0
				Sound.play("pop", -9.0)
			elif d < 250.0:
				c.mood = 0.0
				c.v = c.v.lerp((dot - c.at).normalized() * top * (1.25 if d < 110 else 0.9), 1.0 - exp(-dt * LittleGames.by(4.2, 2.9)))
			else: # nothing's happening, so he'll find a nice warm house
				c.mood += dt
				var near := Vector2(90, 268)
				var best := 9999.0
				for h: Dictionary in homes:
					if not h.flat and h.at.distance_to(c.at) < best:
						best = h.at.distance_to(c.at)
						near = h.at
				c.v = c.v.lerp((near - c.at).normalized() * (45.0 if c.mood > 1.2 else 0.0), 1.0 - exp(-dt * 3.0))
			c.at = (c.at + c.v * dt).clamp(Vector2(24, 90), Vector2(856, 452))
			for h: Dictionary in homes:
				if not h.flat and h.at.distance_to(c.at) < 31.0:
					h.flat = true
					lost += 1
					said = CRUSH[lost % CRUSH.size()]
					said_t = 1.7
					Sound.play("thud", -2.0, 0.8)
			if c.been < WALK.size() and c.at.distance_to(WALK[c.been][1]) < 48.0:
				c.been += 1
				Sound.play("purr" if c.been == WALK.size() else "ding", -4.0)
			if c.been >= WALK.size() and c.at.distance_to(HOME) < 46.0:
				c.home = true
				Sound.play("good")
		if cats.all(func(c: Dictionary) -> bool: return c.home):
			Sound.play("win")
			end(clampf(1.0 - lost * 0.13 / sqrt(cats.size()) - maxf(clock - 42.0 * cats.size(), 0.0) * 0.006, 0.05, 1.0), 0.8)
		elif clock > 130.0: # Gordon's come with the tin
			said = "Gordon's opened a TIN. He could've done that AGES ago."
			said_t = 2.0
			end(0.2, 1.8)

	func _draw() -> void:
		frame("A WEATHER EVENT", "Move the red dot, and he'll follow. 1, 2, 3, then his basket. AROUND the houses. He likes a bus.")
		var a := area.position
		draw_rect(Rect2(a + Vector2(2, 58), Vector2(876, 420)), Color("6f8a52"))
		for x in 6: draw_rect(Rect2(a + Vector2(136 + x * 122, 58), Vector2(26, 420)), Color("7c7a74"))
		for y in 2: draw_rect(Rect2(a + Vector2(2, 186 + y * 134), Vector2(876, 26)), Color("7c7a74"))
		draw_circle(a + HOME, 50, Color("8a6440")); draw_circle(a + HOME, 38, Color("c8a878")); middle(a + HOME + Vector2(0, -60), "HIS BASKET", 19, Color("16201a"), Kit.bold)
		var first: int = cats.map(func(c: Dictionary) -> int: return c.been).min()
		for i in WALK.size(): # where he likes to go
			var q: Vector2 = a + WALK[i][1]
			draw_circle(q, 25, Color(UI.AMBER, 0.95) if i == first else Color(0, 0, 0, 0.3)); draw_arc(q, 25, 0, TAU, 26, Color("fff4d0"), 3)
			middle(q + Vector2(0, 11), WALK[i][0] if i >= first else "", 30, Color("16201a") if i == first else Color("e8e4d8"), Kit.bold)
		if first >= WALK.size(): draw_arc(a + HOME, 54 + sin(t * 6) * 4, 0, TAU, 30, UI.AMBER, 6)
		for b: Dictionary in buses:
			var r := Rect2(a + b.at - (Vector2(26, 11) if b.v.y == 0.0 else Vector2(11, 26)), Vector2(52, 22) if b.v.y == 0.0 else Vector2(22, 52))
			draw_rect(r, Color(b.c)); draw_rect(r.grow(-6), Color("e8f0f4")); draw_rect(r, Color("16161a"), false, 2)
		for h: Dictionary in homes:
			if h.flat:
				draw_set_transform(a + h.at, 0.2, Vector2(1.0, 0.35))
				draw_circle(Vector2.ZERO, 32, Color(h.d.col).darkened(0.3)); draw_rect(Rect2(-26, -14, 40, 22), Color(h.d.roof))
				draw_set_transform(Vector2.ZERO)
			else: LittleGames.little(self, a + h.at + Vector2(0, 26), 0.8, h.d)
		for c: Dictionary in cats: _cat(a + c.at, c)
		var glow := 7.0 + sin(t * 18.0) * 1.5
		draw_circle(a + dot, glow * 2.2, Color(1, 0.1, 0.1, 0.25)); draw_circle(a + dot, glow, Color("ff2a2a")); draw_circle(a + dot, 3, Color.WHITE)
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 98), said, RED, 23)
		draw_string(Kit.bold, a + Vector2(500, 40), "Houses left: %d of %d" % [homes.size() - lost, homes.size()], HORIZONTAL_ALIGNMENT_RIGHT, 356, 23, UI.AMBER)

	func _cat(p: Vector2, c: Dictionary) -> void:
		var f := -1.0 if c.v.x < -8 else 1.0
		var k := Color(c.c)
		var run := sin(t * 14.0) * clampf(c.v.length() / 120.0, 0, 1)
		draw_circle(p + Vector2(0, 26), 34, Color(0, 0, 0, 0.15))
		draw_polyline(PackedVector2Array([p + Vector2(-36 * f, 4), p + Vector2(-58 * f, -10), p + Vector2(-62 * f, -34 + sin(t * 4) * 8)]), k.darkened(0.12), 11)
		for z: float in [-24.0, -12.0, 14.0, 26.0]: draw_line(p + Vector2(z, 8), p + Vector2(z + run * 9 * (1 if int(z) % 4 == 0 else -1), 32), k.darkened(0.1), 10)
		draw_set_transform(p, 0.0, Vector2(1.0, 0.6)); draw_circle(Vector2.ZERO, 40, k); draw_set_transform(Vector2.ZERO)
		for i in 3: draw_line(p + Vector2(-20 + i * 13, -22), p + Vector2(-20 + i * 13, -5), k.darkened(0.3), 5)
		var h := p + Vector2(38 * f, -20)
		for z: float in [-1.0, 1.0]: draw_colored_polygon(PackedVector2Array([h + Vector2(z * 19, -8), h + Vector2(z * 17, -34), h + Vector2(z * 3, -17)]), k)
		draw_circle(h, 21, k)
		for z: float in [-7.0, 8.0]: draw_circle(h + Vector2(z + 2 * f, -3), 5, Color("f0e060")); draw_circle(h + Vector2(z + 3 * f, -3), 2.5, Color("16161a"))
		draw_circle(h + Vector2(4 * f, 5), 3, Color("d87a7a"))
		if c.wait > 0.0: shout(Vector2(h.x, maxf(h.y - 44, area.position.y + 88)), "?", 28, UI.TEXT, Kit.bold)


# ================================================================ the 4:15

class Cab extends Mini:
	## Four stops, three bends and a paw. There's a very small man on the roof, so it wants to be smooth.
	const STOPS := [["Spoon Lane", 260.0], ["Maple Street", 620.0], ["Gravy Halt", 1010.0], ["Main Street", 1420.0]]
	const LEN := 16.0 # how near the mark still counts
	var d := 0.0
	var v := 0.0
	var gas := 0.0
	var bends: Array = [] # [from, to, how fast]
	var paw := 800.0
	var paw_up := 0.0
	var next := 0
	var doors := 0.0
	var marks: Array = []
	var slip := 0.0
	var falls := 0
	var hurt := 0
	var stuck := 0.0
	var clock := 0.0
	var toot := 0.0
	var said := ""
	var said_t := 0.0

	func matters() -> int: return 1

	func par() -> float: return LittleGames.by(96.0, 71.0)
	func auto() -> void: end(1.0)
	func begin() -> void:
		var j := func() -> float: return randf_range(-25.0, 25.0)
		var b1: float = 430.0 + j.call(); var b2: float = 890.0 + j.call(); var b3: float = 1200.0 + j.call()
		bends = [[b1, b1 + 70, 34.0], [b2, b2 + 50, 28.0], [b3, b3 + 80, 32.0]]
		paw = 745.0 + randf_range(-20.0, 40.0)

	func _say(w: String) -> void:
		said = w
		said_t = 1.9

	func step(dt: float) -> void:
		if ended or t < 1.0: return
		clock += dt
		said_t -= dt
		toot -= dt
		if stuck > 0.0:
			stuck -= dt
			v = 0.0
			return
		if doors > 0.0:
			doors -= dt
			v = 0.0
			if doors <= 0.0:
				next += 1
				if next >= STOPS.size():
					var m: float = marks.reduce(func(x: float, y: float) -> float: return x + y, 0.0) / STOPS.size()
					Sound.play("win")
					end(clampf(m * 0.75 + 0.25 * clampf(1.0 - (clock - par()) / 40.0, 0.0, 1.0) - hurt * 0.08 - falls * 0.06, 0.05, 1.0), 0.6)
			return
		var s := -Controls.stick().y
		gas = move_toward(gas, s, dt * 3.2)
		var a := gas * (15.0 if gas > 0.0 else 25.0) - (2.4 if v > 0.0 else 0.0)
		v = clampf(v + a * dt, 0.0, 62.0)
		d += v * dt
		# him, on the roof
		var pull := absf(gas) if v > 1.0 else 0.0
		slip = clampf(slip + ((pull - LittleGames.by(0.8, 0.62)) * 0.9 if pull > LittleGames.by(0.8, 0.62) else -0.5) * dt, 0.0, 1.0)
		if slip >= 1.0:
			slip = 0.0
			falls += 1
			stuck = 1.4
			_say("I'm OFF! I'm in the BUSHES! ...I'm back on.")
			Sound.play("bad", -5.0)
		for b: Array in bends:
			if d > b[0] and d < b[1] and v > float(b[2]) + LittleGames.by(9.0, 4.0):
				hurt += 1
				stuck = 2.2
				d = b[1] + 1.0
				v = 0.0
				_say("We're on the CARPET. A big hand's coming.")
				Sound.play("boom", -5.0)
		if d > paw - 9.0 and paw_up <= 0.0:
			hurt += 1
			stuck = 1.8
			v = 0.0
			paw_up = 1.0
			_say("We've hit a CAT. He's very SOFT. He's very OFFENDED.")
			Sound.play("meow")
			Sound.play("thud")
		if toot > 0.0 and paw - d < 150.0 and paw > d: paw_up = minf(paw_up + dt * 1.6, 1.0) if paw_up < 1.0 else 1.0
		if next < STOPS.size():
			var at: float = STOPS[next][1]
			if v < 0.6 and absf(d - at) < LEN:
				var off := absf(d - at)
				var k := 1.0 if off < 3.5 else 0.8 if off < 8.0 else 0.55
				marks.append(k)
				doors = 1.3
				_say("%s! Right on the MARK." % STOPS[next][0] if k == 1.0 else "%s! Mind the GAP." % STOPS[next][0] if k > 0.6 else "%s! You'll have to JUMP." % STOPS[next][0])
				Sound.play("good")
			elif d > at + LEN: # straight past them
				marks.append(0.0)
				_say("They're WAVING. They're not HAPPY waving.")
				Sound.play("bad", -4.0)
				if next == STOPS.size() - 1:
					doors = 1.0
				else: next += 1

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or (e is InputEventKey and e.echo) or not pressed(e): return
		get_viewport().set_input_as_handled()
		toot = 1.0
		Sound.play("hoot", -3.0, 1.5)

	func _draw() -> void:
		frame("THE 4:15", "Up to go, down to brake, GENTLY: I'm on the roof. Stop on the white marks. %s: the whistle." % Controls.key("use"))
		var a := area.position
		draw_rect(Rect2(a + Vector2(2, 58), Vector2(876, 262)), Color("b8d0d4"))
		var px := func(at: float) -> float: return a.x + 350.0 + (at - d) * 9.0
		# somebody enormous, a long way off
		var gx := a.x + fposmod(700.0 - d * 0.9, 1500.0) - 200.0
		if gx > a.x + 130 and gx < a.x + 740: draw_circle(Vector2(gx, a.y + 250), 120, Color("d8b0a0")); draw_circle(Vector2(gx - 40, a.y + 225), 13, Color("3a3030")); draw_circle(Vector2(gx + 40, a.y + 225), 13, Color("3a3030")); draw_rect(Rect2(gx - 100, a.y + 112, 200, 40), Color("2a3a5a")); draw_arc(Vector2(gx, a.y + 262), 44, 0.3, PI - 0.3, 14, Color("7a4a40"), 7)
		draw_rect(Rect2(a + Vector2(2, 320), Vector2(876, 158)), Color("6f8a52")); draw_rect(Rect2(a + Vector2(2, 292), Vector2(876, 40)), Color("8aa066"))
		for i in 26:
			var x := a.x + fposmod(i * 97.0 - d * 5.0, 2522.0) - 60.0
			if x > a.x + 34 and x < a.x + 840: LittleGames.little(self, Vector2(x, a.y + 334), 1.2, {"kind": [0, 2, 1, 0, 2, 3, 0][i % 7], "col": Changed.COLS[i % 6], "roof": Changed.ROOFS[i % 4], "lit": i % 2 == 0, "bit": i % 4})
		draw_rect(Rect2(a + Vector2(2, 398), Vector2(876, 22)), Color("8a7a62"))
		for i in 46:
			var x := a.x + fposmod(i * 20.0 - d * 9.0, 920.0) - 20.0
			if x > a.x + 4 and x < a.x + 864: draw_rect(Rect2(x, a.y + 398, 10, 16), Color("5a4432"))
		draw_line(a + Vector2(2, 398), a + Vector2(878, 398), Color("c8ccd0"), 5)
		for b: Array in bends:
			var x0 := maxf(px.call(b[0]), a.x + 2); var x1 := minf(px.call(b[1]), a.x + 878)
			if x1 > x0: draw_rect(Rect2(x0, a.y + 392, x1 - x0, 12), RED if v > float(b[2]) else UI.AMBER)
			var sx: float = px.call(b[0] - 22.0)
			if sx > a.x + 30 and sx < a.x + 850: draw_line(Vector2(sx, a.y + 398), Vector2(sx, a.y + 330), Color("e8e4d8"), 5); draw_circle(Vector2(sx, a.y + 318), 24, Color("f4f0e0")); draw_arc(Vector2(sx, a.y + 318), 24, 0, TAU, 24, RED, 5); middle(Vector2(sx, a.y + 327), str(int(b[2])), 24, Color("16161a"), Kit.bold)
		for i in STOPS.size():
			var x: float = px.call(STOPS[i][1])
			var l := maxf(x - 170, a.x + 2); var r := minf(x + 60, a.x + 878)
			if r > l: draw_rect(Rect2(l, a.y + 420, r - l, 26), Color("c8b89a")); draw_rect(Rect2(l, a.y + 420, r - l, 5), Color("f0e8d0"))
			if x > a.x + 10 and x < a.x + 870:
				draw_rect(Rect2(x - 4, a.y + 372, 8, 52), Color.WHITE if i >= next else Color(1, 1, 1, 0.3))
				if x < a.x + 790 and x > a.x + 90: draw_rect(Rect2(x - 70, a.y + 446, 140, 27), Color("2a4a6a")); middle(Vector2(x, a.y + 467), STOPS[i][0], 20, Color("f4f0e0"), Kit.bold)
			for k in 4:
				var q := x - 130 + k * 28
				if i >= next and q > a.x + 14 and q < a.x + 866: LittleGames.tiny(self, Vector2(q, a.y + 440), 0.85, Color(Changed.COLS[(i + k) % 6]))
		if paw_up < 1.0 or paw > d - 40: # the rest of him's in the sky
			var x: float = px.call(paw)
			if x > a.x + 40 and x < a.x + 840:
				var y := a.y + 372.0 - paw_up * 200.0
				draw_rect(Rect2(x - 30, a.y + 60, 60, maxf(y - a.y - 60, 1.0)), Color("d88a4a")); draw_circle(Vector2(x, y), 40, Color("d88a4a"))
				for z: float in [-20.0, 0.0, 20.0]: draw_circle(Vector2(x + z, y + 24), 13, Color("e8a86a"))
		var me := a + Vector2(350, 396)
		var bob := sin(t * 20.0) * v * 0.02
		for k in 3:
			var p := me + Vector2(-k * 92, bob)
			if p.x < a.x + 90: continue
			draw_rect(Rect2(p + Vector2(-84, -46), Vector2(84, 40)), Color("b8402e") if k == 0 else Color("3a6a5a")); draw_rect(Rect2(p + Vector2(-86, -52), Vector2(88, 8)), Color("2a2628"))
			for z: float in [-66.0, -42.0, -18.0]:
				draw_circle(p + Vector2(z, -4), 9, Color("2a2628"))
				if k > 0: draw_rect(Rect2(p + Vector2(z - 9, -36), Vector2(18, 15)), Color("ffe8a0") if doors <= 0.0 else UI.GREEN)
		draw_rect(Rect2(me + Vector2(-28, -76), Vector2(14, 28)), Color("2a2628"))
		if toot > 0.0:
			for k in 4: draw_circle(me + Vector2(-20 - k * 16, -88 - k * 15 - (1 - toot) * 30), 9 + k * 4, Color(1, 1, 1, toot * 0.7))
			ConGames.bubble(self, me + Vector2(70, -112), "TOOT", UI.TEXT, 22)
		LittleGames.tiny(self, me + Vector2(-136 - slip * 34 * signf(gas), -52 + bob), 1.05, Color("2b2a30"), true, slip * -1.1 * signf(gas))
		if slip > 0.45 and said_t <= 0.0: ConGames.bubble(self, me + Vector2(-110, -128), "WHOA. WHOA.", RED, 20)
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 92), said, UI.AMBER, 23)
		var to := (STOPS[mini(next, 3)][1] as float) - d
		text(a + Vector2(150, 40), "Next: %s, %d" % [STOPS[mini(next, 3)][0], maxi(int(to), 0)], 21, UI.AMBER, Kit.bold)
		text(a + Vector2(440, 40), "Speed %d" % int(v), 21, UI.TEXT, Kit.bold); text(a + Vector2(560, 40), "Holding on", 20, UI.DIM); bar(a + Vector2(664, 26), 90, 1.0 - slip, UI.GREEN if slip < 0.5 else RED)
		var late := clock - par()
		text(a + Vector2(772, 40), "%s %d" % ["Late" if late > 0 else "Left", int(absf(late))], 20, RED if late > 0 else UI.DIM, Kit.bold)

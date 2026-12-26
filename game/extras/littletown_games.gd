class_name LittleGames
## The small games of the Little Town (littletown.gd): the signal box, the tweezers, what's changed, the cat, and the 4:15.

const RED := Color("ff6a5a")


static func play(which: String, o := {}) -> Mini:
	return {"box": Points, "people": Tweezers, "changed": Changed, "cat": Cat, "cab": Cab}[which].new(o)


static func by(gentle: float, regular: float) -> float: return ConGames.by(gentle, regular)


## A house the size of a sandwich, seen from the front. `d` is what it is: kind, col, roof, lit, bit.
static func little(m: Mini, at: Vector2, k: float, d: Dictionary, inside := Rect2()) -> void:
	var had: Dictionary = m.get_meta("little", {})
	m.set_meta("little", had)
	var key := "%s %s %s %s %s" % [d.get("kind", 0), d.get("col", ""), d.get("roof", ""), d.get("lit", false), d.get("bit", 0)]
	if not had.has(key): had[key] = Scenery.alone(m, _built(d), Vector2(150, 110), {"tilt": 16.0})
	m.draw_set_transform(at, 0.0, Vector2(k, k))
	(had[key] as Scenery).stand(m, Vector2.ZERO, Rect2((inside.position - at) / k, inside.size / k))
	m.draw_set_transform(Vector2.ZERO)


## Out of a kit, with glue on it.
static func _built(d: Dictionary) -> Node3D:
	var b := Kit.Mesher.new()
	var c := Color(d.get("col", "c86a4a"))
	var r := Color(d.get("roof", "4a3a3a"))
	var on: bool = d.get("lit", false)
	var glass := Color("ffe08a") if on else Color("4a6070")
	var glow := 0.7 if on else 0.0
	match int(d.get("kind", 0)):
		0: # a house
			b.box(Vector3(0, 0.27, -0.2), Vector3(0.8, 0.54, 0.5), c, 9).gable(Vector3(0, 0.52, -0.2), Vector3(0.94, 0.38, 0.66), r, 3, c).box(Vector3(-0.19, 0.3, 0.06), Vector3(0.24, 0.22, 0.03), Color("f0e8d8")).box(Vector3(-0.19, 0.3, 0.07), Vector3(0.19, 0.17, 0.03), glass, 0, glow).box(Vector3(0.19, 0.17, 0.06), Vector3(0.18, 0.34, 0.03), r.darkened(0.2)).box(Vector3(0.24, 0.86, -0.26), Vector3(0.1, 0.24, 0.1), Color("8a5a4a"), 2)
		1: # a shop
			b.box(Vector3(0, 0.32, -0.2), Vector3(0.96, 0.64, 0.5), c, 2).box(Vector3(0, 0.68, -0.18), Vector3(1.02, 0.1, 0.56), r).box(Vector3(-0.16, 0.22, 0.06), Vector3(0.46, 0.28, 0.03), glass, 0, glow).box(Vector3(0.26, 0.2, 0.06), Vector3(0.2, 0.4, 0.03), r.darkened(0.2))
			for i in 6: b.at(Vector3(-0.4 + i * 0.16, 0.46, 0.13), Vector3(32, 0, 0)).box(Vector3.ZERO, Vector3(0.16, 0.03, 0.2), r if i % 2 else Color("f0e8d8")).at()
		2: # a tree
			var leaf := c.lerp(Color("4a8a3a"), 0.6)
			b.bar(Vector3.ZERO, Vector3(0, 0.3, 0), 0.05, Color("7a5438")).ball(Vector3(0, 0.52, 0), Vector3(0.31, 0.3, 0.28), leaf, 20).ball(Vector3(-0.17, 0.42, 0.04), Vector3(0.19, 0.18, 0.18), leaf.darkened(0.08), 20).ball(Vector3(0.12, 0.7, 0), Vector3(0.19, 0.18, 0.18), leaf.lightened(0.08), 20)
			if on: for q: Array in [[0.11, 0.6, 0.27], [-0.12, 0.46, 0.27], [0.02, 0.76, 0.2]]: b.ball(Vector3(q[0], q[1], q[2]), Vector3.ONE * 0.06, Color("d8483a"))
		3: # a water tower
			for x: float in [-0.22, 0.22]: for z: float in [-0.16, 0.16]: b.bar(Vector3(x, 0, z), Vector3(x * 0.72, 0.6, z * 0.72), 0.028, Color("6a6a70"))
			b.cyl(Vector3(0, 0.56, 0), 0.31, 0.31, 0.36, c, 17, 0, 18).cyl(Vector3(0, 0.92, 0), 0.36, 0.02, 0.2, r, 0, 0, 18)
			if on: b.ball(Vector3(0, 1.13, 0), Vector3.ONE * 0.06, RED, 0, 1.0)
		4: # a car
			b.soft(Vector3(0, 0.2, 0), Vector3(0.86, 0.2, 0.4), 0.05, c).soft(Vector3(0, 0.38, 0), Vector3(0.46, 0.2, 0.34), 0.05, c.lightened(0.1)).box(Vector3(0, 0.38, 0.17), Vector3(0.36, 0.13, 0.02), glass, 0, glow)
			for x: float in [-0.25, 0.25]: b.at(Vector3(x, 0.1, 0.2), Vector3(90, 0, 0)).cyl(Vector3(0, -0.03, 0), 0.105, 0.105, 0.06, Color("1c1c20"), 0, 0, 14).cyl(Vector3(0, 0.02, 0), 0.045, 0.045, 0.03, r.lightened(0.4), 0, 0, 10).at()
	match int(d.get("bit", 0)): # and something next to it, or on it
		1: b.bar(Vector3(0.42, 0, 0.14), Vector3(0.42, 0.48, 0.14), 0.018, Color("e8e0d0")).box(Vector3(0.53, 0.4, 0.14), Vector3(0.2, 0.13, 0.02), RED)
		2: b.cyl(Vector3(-0.54, 0, 0.14), 0.075, 0.08, 0.16, Color("4a7ab8"), 0, 0, 12).cyl(Vector3(-0.54, 0.16, 0.14), 0.1, 0.09, 0.04, Color("7aa8d8"), 0, 0, 12)
		3: b.ball(Vector3(0.5, 0.08, 0.16), Vector3(0.1, 0.08, 0.07), Color("fff0d8")).ball(Vector3(0.57, 0.17, 0.16), Vector3.ONE * 0.05, Color("fff0d8")).bar(Vector3(0.6, 0.17, 0.16), Vector3(0.67, 0.16, 0.16), 0.016, Color("e8902a"))
	return Kit.show(b.done())


## One of Pete's people, an inch tall with a round base.
static func tiny(m: Mini, at: Vector2, k: float, top: Color, hat := false, turn := 0.0) -> void:
	var key := "tiny_%s_%s" % [top.to_html(false), hat]
	if not m.has_meta(key):
		var b := Kit.Mesher.new().cyl(Vector3.ZERO, 0.22, 0.2, 0.07, Color("5a7a4a"), 0, 0, 18)
		for x: float in [-0.07, 0.07]: b.bar(Vector3(x, 0.07, 0), Vector3(x, 0.4, 0), 0.055, Color("33343e"))
		b.soft(Vector3(0, 0.56, 0), Vector3(0.34, 0.38, 0.22), 0.07, top)
		for x: float in [-0.2, 0.2]: b.bar(Vector3(x, 0.7, 0), Vector3(x * 1.15, 0.42, 0.03), 0.045, top.darkened(0.12))
		b.ball(Vector3(0, 0.9, 0), Vector3(0.15, 0.17, 0.15), Color("ecc4aa")).ball(Vector3(0, 0.96, -0.03), Vector3(0.155, 0.13, 0.15), Color("5a3a24"))
		if hat: b.cyl(Vector3(0, 1.0, 0), 0.25, 0.25, 0.03, Color("16161a"), 0, 0, 18).cyl(Vector3(0, 1.03, 0), 0.15, 0.12, 0.16, Color("2c2c36"), 0, 0, 16)
		m.set_meta(key, Scenery.alone(m, Kit.show(b.done()), Vector2(130, 110), {"tilt": 16.0}))
	m.draw_set_transform(at, turn, Vector2(k, k) * 0.62)
	(m.get_meta(key) as Scenery).stand(m, Vector2(0, 6))
	m.draw_set_transform(Vector2.ZERO)


# ================================================================ the signal box

class Points extends Mini:
	## Four ways out and three levers. They all think theirs is the important one.
	const WHERE := [["FALLS", "e8584a"], ["GRAVY", "e8b03a"], ["LAKE", "5ab0e0"], ["OHIO", "7ac86a"]]
	## Each shift: how many trains, how often, how fast, how many change their minds.
	const SHIFTS := [[12, 1.0, 1.0, 0.0], [15, 0.9, 1.06, 0.12], [18, 0.82, 1.14, 0.2], [21, 0.74, 1.22, 0.26], [24, 0.66, 1.32, 0.32], [999, 1.0, 1.0, 0.2]]
	const OOPS := ["That's forty people in the wrong Ohio.", "They'll like it there. They'll have to.", "I've sent the gravy to the falls.", "A tiny man's shaking a tiny fist."]
	const A := Vector2(250, 268)
	const B := Vector2(450, 172)
	const C := Vector2(450, 364)
	const ENDS := [Vector2(700, 118), Vector2(700, 222), Vector2(700, 316), Vector2(700, 420)]
	var lever := [0, 0, 0] # which way each one is set: 0 up, 1 down
	var land: Scenery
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

	func _land_() -> void:
		land = Scenery.new(self, Vector2(876, 420), 0, {"tilt": 72.0})
		land.ground(Color("6f9354"), 6)
		var on := func(p: Vector2) -> Vector3: return land.floor_at(p.x - 2, p.y - 58)
		for i in 30: land.m.ball(on.call(Vector2(20 + Looker.speck(i).x * 840, 76 + Looker.speck(i).y * 390)), Vector3(0.12 + 0.08 * (i % 3), 0.12, 0.12), Color("587d40"), 20)
		var lines := [[Vector2(2, 268), A], [A, B], [A, C], [B, ENDS[0]], [B, ENDS[1]], [C, ENDS[2]], [C, ENDS[3]]]
		for e: Vector2 in ENDS: lines.append([e, e + Vector2(176, 0)])
		for l: Array in lines:
			var n: Vector2 = (l[1] - l[0]).normalized()
			var u := n.orthogonal()
			land.m.bar(on.call(l[0]), on.call(l[1]), 0.2, Color("9a9080"), 12, 0, 8)
			for i in int(l[0].distance_to(l[1]) / 15.0): land.m.bar(on.call(l[0] + n * (i * 15 + 6) + u * 13) + Vector3(0, 0.2, 0), on.call(l[0] + n * (i * 15 + 6) - u * 13) + Vector3(0, 0.2, 0), 0.04, Color("6a4e36"), 0, 0, 6)
			for z: float in [-7.0, 7.0]: land.m.bar(on.call(l[0] + u * z) + Vector3(0, 0.27, 0), on.call(l[1] + u * z) + Vector3(0, 0.27, 0), 0.022, Color("d0d4d8"), 0, 0, 6)

	func _car(k: Solid, c: Color, first: bool) -> void:
		k.deep = 22.0
		k.draw_rect(Rect2(-13, -11, 26, 22), c)
		k.deep = 9.0
		k.draw_rect(Rect2(-9, -8, 13 if first else 18, 16), c.lightened(0.25) if not first else Color("2a2a32"))
		if first: k.draw_circle(Vector2(8, 0), 7.5, Color("2a2a32"))

	func _draw() -> void:
		frame("THE SIGNAL BOX", "Left, up and down: the three levers. Send each train to its own color.")
		var a := area.position
		if land == null: _land_()
		land.show(self, a + Vector2(2, 58))
		for q2: Array in [[Vector2(110, 160), 0, "c86a4a"], [Vector2(320, 110), 1, "d8b04a"], [Vector2(330, 460), 0, "8ab0c0"], [Vector2(130, 440), 2, "4a8a3a"], [Vector2(590, 280), 3, "c8c8d0"], [Vector2(210, 120), 2, "4a8a3a"]]: LittleGames.little(self, a + q2[0], 0.8, {"kind": q2[1], "col": q2[2]})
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
				Solid.turned(self, "car %s %d" % [WHERE[r.to][1], k], p + Vector2(0, -5), r.dir.angle(), 1.0, _car.bind(c.darkened(0.12 * k), k == 0), Rect2(a + Vector2(2, 58), Vector2(876, 420)), {"size": Vector2(130, 70), "low": 30.0, "yaw": 0.0, "pitch": 0.0})
			if r.at.x < 690: middle(a + r.at + Vector2(0, -20), WHERE[r.to][0][0] if r.get("changed", 0.0) <= 0.0 else "\"Actually...\"", 22, Color("fffbe8"), Kit.bold)
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 96), said, RED, 22)
		var w := "Sent right: %d" % right + ("   Lives: %d" % maxi(3 - wrong, 0) if forever() else " of %d" % int(q[0]))
		draw_string(Kit.bold, a + Vector2(400, 40), w, HORIZONTAL_ALIGNMENT_RIGHT, 456, 23, UI.AMBER)


# ================================================================ the tweezers

class Tweezers extends Mini:
	## Pete's people, one at a time, with a steady hand. His isn't.
	const WHO := [["A man who's missed his bus", "4a6a9a", "He's STILL missed it."], ["A lady with a very small dog", "c85a7a", "I can't find the dog. I'm BREATHING on something."], ["The sheriff, not looking", "8a7a4a", "Facing the wrong way. That's just accurate."], ["A kid with a balloon", "e8b03a", "He's holding a pinhead. He's thrilled."], ["A man on a ladder", "5a8a5a", "What's he looking AT up there?"], ["A bride", "f0ece4", "She's been getting married since 1988."], ["Somebody's uncle", "a8583a", "There's always one."]]
	var i := 0
	var land: Scenery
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
		_say(WHO[i % WHO.size()][2] if k >= 0.8 else "He's in the road. He'll be fine. It's a very small road." if k > 0.0 else "He's face down in a hedge.", UI.GREEN if k >= 0.8 else UI.AMBER if k > 0.0 else RED)
		Sound.play("good" if k >= 0.8 else "pop" if k > 0.0 else "bad", -5.0)
		rest = 1.25

	func _input(e: InputEvent) -> void:
		if ended or t < 0.8 or rest > 0.0 or (e is InputEventKey and e.echo) or not pressed(e): return
		get_viewport().set_input_as_handled()
		_drop()

	func _draw() -> void:
		frame("PETE'S PEOPLE", "Tweezers to the spot. Hold %s to hold my breath. %s to let go." % [Controls.key("run"), Controls.key("use")])
		var a := area.position
		if land == null:
			land = Scenery.new(self, Vector2(876, 420), 160, {"tilt": 40.0, "sky": Color("a8c4cc")})
			land.ground(Color("86a062"), 6)
			for q: Array in [[199.0, 34.0, "c8c0b0", 13, 0.05], [320.0, 44.0, "66666c", 7, 0.03]]: land.m.box(land.floor_at(438, q[0]) + Vector3(0, q[4] / 2.0, 0), Vector3(12, q[4], q[1] / 75.0 / sin(deg_to_rad(40.0))), Color(q[2]), q[3])
			for k in 11: land.m.box(land.floor_at(42 + k * 80, 320) + Vector3(0, 0.04, 0), Vector3(0.53, 0.02, 0.1), Color("e8dcb0"))
			for k in 14: land.m.ball(land.floor_at(20 + k * 66, 392 - (k % 3) * 22), Vector3(0.12, 0.1, 0.12), Color("6a8a4a"), 20)
			for k in 9: land.m.ball(land.far_at(40 + k * 100, 150, 1.0), Vector3(0.9, 0.42 + 0.12 * (k % 3), 0.4), Color("7a9a88"), 20)
		land.show(self, a + Vector2(2, 58))
		for k in 9: LittleGames.little(self, a + Vector2(56 + k * 96, 236), 1.15, {"kind": [0, 1, 0, 2, 1, 0, 3, 0, 2][k], "col": ["c86a4a", "d8b04a", "8ab0c0", "4a8a3a", "b87aa0", "e0d8c0", "b8c0c8", "7a9a8a", "4a8a3a"][k], "lit": k % 3 == 0})
		for q: Array in put: LittleGames.tiny(self, a + q[0], 1.15, Color(WHO[q[2] % WHO.size()][1]), false, 0.0 if q[1] >= 0.8 else 0.35 if q[1] > 0.0 else 1.5)
		if i < many() and rest <= 0.0:
			var c := UI.GREEN.lerp(RED, 1.0 - glue)
			for r: float in [9.0, 19.0, 38.0]: draw_arc(a + mark, r, 0, TAU, 30, Color(c, 1.0 if r < 10 else 0.55), 3)
			draw_arc(a + mark, 46, -PI / 2, -PI / 2 + TAU * glue, 30, c, 5)
			var p := a + at_ + shake()
			LittleGames.tiny(self, p, 1.3, Color(WHO[i % WHO.size()][1]))
			Solid.stand(self, "tweezers", p, 1.0, func(k: Solid) -> void:
				k.deep = 8.0
				for z: float in [-1.0, 1.0]:
					k.draw_line(Vector2(z * 9, -44), Vector2(34 + z * 13, -106), Color("c4c8ce"), 6)
					k.draw_line(Vector2(34 + z * 13, -106), Vector2(52, -140), Color("d8dce2"), 8), {"size": Vector2(170, 160), "clip": Rect2(a + Vector2(2, 58), Vector2(876, 420))})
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
		frame("WHAT'S CHANGED", "Find what's different. Move, and press %s. A wrong guess costs four seconds." % Controls.key("use"))
		var a := area.position
		for side in 2:
			var r := Rect2(a + Vector2(14 + side * 440, 70), Vector2(412, 392))
			Solid.table(self, r.grow(2), Color("86a062") if side else Color("98a27a"), 6, Color("7a5a3c") if side else Color("f0ece0"), 11.0)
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
	const CRUSH := ["There goes the bank.", "That was somebody's porch.", "He's sitting on the library.", "Evacuate MAIN STREET!", "The insurance won't cover cat."]
	var homes: Array = [] # {at, d, flat}
	var land: Scenery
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
			said = "Gordon's opened a tin. He could've done that AGES ago."
			said_t = 2.0
			end(0.2, 1.8)

	func _land_() -> void:
		land = Scenery.new(self, Vector2(876, 420), 0, {"tilt": 62.0})
		land.ground(Color("7a9a58"), 6)
		for i in 60: land.m.ball(land.floor_at(Looker.speck(i).x * 876, Looker.speck(i).y * 420), Vector3(0.05, 0.04, 0.05), Color("638548"), 20, 0, 4, 6)
		for x in 6: _road(Rect2(134 + x * 122, 0, 26, 420))
		for y in 2: _road(Rect2(0, 128 + y * 134, 876, 26))
		var at := land.floor_at(HOME.x - 2, HOME.y - 58) # his basket
		land.m.cyl(at, 0.62, 0.62, 0.08, Color("8a6440"), 15, 0, 28).ball(at + Vector3(0, 0.1, 0), Vector3(0.52, 0.08, 0.52), Color("d8b888"), 15)
		for i in 24: land.m.bar(at + Vector3(cos(i * TAU / 24.0), 0.12, sin(i * TAU / 24.0)) * Vector3(0.62, 1, 0.62), at + Vector3(cos((i + 1.2) * TAU / 24.0), 0.12, sin((i + 1.2) * TAU / 24.0)) * Vector3(0.62, 1, 0.62), 0.13, Color("a87c50") if i % 2 else Color("946a42"), 15, 0, 9)

	func _road(r: Rect2) -> void:
		var from := land.floor_at(r.position.x, r.position.y)
		var to := land.floor_at(r.end.x, r.end.y)
		land.m.box((from + to) / 2.0 + Vector3(0, 0.015, 0), Vector3(to.x - from.x, 0.03, to.z - from.z), Color("84827c"), 7)

	func _bus(k: Solid, z: Vector2, c: Color) -> void:
		k.deep = 24.0
		k.draw_rect(Rect2(-z / 2.0, z), c)
		k.deep = 8.0
		k.draw_rect(Rect2(-z / 2.0 + Vector2(5, 5), z - Vector2(10, 10)), Color("e8f0f4"))

	func _rubble(k: Solid, d: Dictionary) -> void:
		for i in 9:
			var q := Looker.speck(i + 3)
			k.draw_set_transform(Vector2(-28 + q.x * 56, -4 - q.y * 12), q.x * 3.0)
			k.draw_rect(Rect2(-9, -5, 18, 10), [Color(d.col).darkened(0.2), Color(d.roof), Color("d8d0c0")][i % 3])
		k.draw_set_transform(Vector2.ZERO)

	func _draw() -> void:
		frame("A WEATHER EVENT", "He follows the red dot. 1, 2, 3, then his basket, AROUND the houses.")
		var a := area.position
		if land == null: _land_()
		land.show(self, a + Vector2(2, 58))
		middle(a + HOME + Vector2(0, -60), "HIS BASKET", 19, Color("16201a"), Kit.bold)
		var first: int = cats.map(func(c: Dictionary) -> int: return c.been).min()
		for i in WALK.size(): # where he likes to go
			var q: Vector2 = a + WALK[i][1]
			draw_circle(q, 25, Color(UI.AMBER, 0.95) if i == first else Color(0, 0, 0, 0.3)); draw_arc(q, 25, 0, TAU, 26, Color("fff4d0"), 3)
			middle(q + Vector2(0, 11), WALK[i][0] if i >= first else "", 30, Color("16201a") if i == first else Color("e8e4d8"), Kit.bold)
		if first >= WALK.size(): draw_arc(a + HOME, 54 + sin(t * 6) * 4, 0, TAU, 30, UI.AMBER, 6)
		for b: Dictionary in buses:
			var r := Rect2(a + b.at - (Vector2(26, 11) if b.v.y == 0.0 else Vector2(11, 26)), Vector2(52, 22) if b.v.y == 0.0 else Vector2(22, 52))
			Solid.piece(self, "bus %s %d" % [b.c, int(r.size.x)], r.get_center(), r.size / 2.0, _bus.bind(r.size, Color(b.c)), {"pitch": 16.0})
		for h: Dictionary in homes:
			if h.flat:
				Solid.stand(self, "flat %s %s" % [h.d.col, h.d.roof], a + h.at + Vector2(0, 22), 1.0, _rubble.bind(h.d), {"pitch": 24.0})
			else: LittleGames.little(self, a + h.at + Vector2(0, 26), 0.8, h.d)
		for c: Dictionary in cats: _cat(a + c.at, c)
		var glow := 7.0 + sin(t * 18.0) * 1.5
		draw_circle(a + dot, glow * 2.2, Color(1, 0.1, 0.1, 0.25)); draw_circle(a + dot, glow, Color("ff2a2a")); draw_circle(a + dot, 3, Color.WHITE)
		if said_t > 0.0: ConGames.bubble(self, a + Vector2(440, 98), said, RED, 23)
		draw_string(Kit.bold, a + Vector2(500, 40), "Houses left: %d of %d" % [homes.size() - lost, homes.size()], HORIZONTAL_ALIGNMENT_RIGHT, 356, 23, UI.AMBER)

	func _cat(p: Vector2, c: Dictionary) -> void:
		var f := -1.0 if c.v.x < -8 else 1.0
		var step := roundi(sin(t * 14.0) * clampf(c.v.length() / 120.0, 0, 1) * 2.0)
		var h := p + Vector2(38 * f, -20)
		draw_set_transform(p + Vector2(0, 32), 0.0, Vector2(1.0, 0.3))
		draw_circle(Vector2.ZERO, 44, Color(0, 0, 0, 0.2))
		draw_set_transform(Vector2.ZERO)
		Solid.stand(self, "cat %s %d %d %d" % [c.c, int(f), step, roundi(sin(t * 4.0))], p + Vector2(0, 36), 1.0, _puss.bind(Color(c.c), f, step * 0.5, roundf(sin(t * 4.0)) * 8.0), {"size": Vector2(170, 120), "yaw": 0.0, "pitch": 12.0, "clip": Rect2(area.position + Vector2(2, 58), Vector2(876, 420))})
		if c.wait > 0.0: shout(Vector2(h.x, maxf(h.y - 44, area.position.y + 88)), "?", 28, UI.TEXT, Kit.bold)

	func _puss(s_: Solid, k: Color, f: float, run: float, tail: float) -> void:
		var p := Vector2(0, -36)
		var h := p + Vector2(38 * f, -20)
		s_.deep = 34.0
		s_.draw_line(p + Vector2(-34 * f, 4), p + Vector2(-58 * f, -10), k.darkened(0.12), 12)
		s_.draw_line(p + Vector2(-58 * f, -10), p + Vector2(-62 * f, -34 + tail), k.darkened(0.12), 11)
		for z: float in [-24.0, -12.0, 14.0, 26.0]: s_.draw_line(p + Vector2(z, 8), p + Vector2(z + run * 9 * (1 if int(z) % 4 == 0 else -1), 32), k.darkened(0.1), 10)
		s_.draw_set_transform(p, 0.0, Vector2(1.0, 0.6)); s_.draw_circle(Vector2.ZERO, 40, k); s_.draw_set_transform(Vector2.ZERO)
		for i in 3: s_.draw_line(p + Vector2(-20 + i * 13, -22), p + Vector2(-20 + i * 13, -5), k.darkened(0.3), 5)
		for z: float in [-1.0, 1.0]: s_.draw_colored_polygon(PackedVector2Array([h + Vector2(z * 19, -8), h + Vector2(z * 17, -34), h + Vector2(z * 3, -17)]), k)
		s_.draw_circle(h, 21, k)
		for z: float in [-7.0, 8.0]: s_.draw_circle(h + Vector2(z + 2 * f, -3), 5, Color("f0e060")); s_.draw_circle(h + Vector2(z + 3 * f, -3), 2.5, Color("16161a"))
		s_.draw_circle(h + Vector2(4 * f, 5), 3, Color("d87a7a"))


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
				_say("We're on the carpet. A big hand's coming.")
				Sound.play("boom", -5.0)
		if d > paw - 9.0 and paw_up <= 0.0:
			hurt += 1
			stuck = 1.8
			v = 0.0
			paw_up = 1.0
			_say("We've hit a cat. He's very soft. He's very offended.")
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
				_say("%s! Right on the mark." % STOPS[next][0] if k == 1.0 else "%s! Mind the gap." % STOPS[next][0] if k > 0.6 else "%s! You'll have to jump." % STOPS[next][0])
				Sound.play("good")
			elif d > at + LEN: # straight past them
				marks.append(0.0)
				_say("They're waving. They're not HAPPY waving.")
				Sound.play("bad", -4.0)
				if next == STOPS.size() - 1:
					doors = 1.0
				else: next += 1

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or (e is InputEventKey and e.echo) or not pressed(e): return
		get_viewport().set_input_as_handled()
		toot = 1.0
		Sound.play("hoot", -3.0, 1.5)

	var set_: Scenery
	var giant: Scenery
	var track: Scenery
	var platform: Scenery
	var paw_: Scenery
	var engine: Scenery
	var coach: Scenery

	func _set_up() -> void:
		set_ = Scenery.new(self, Vector2(876, 420), 246, {"sky": Color("b8d0d4"), "tilt": 24.0})
		set_.ground(Color("6f8a52"), 6, 2.0)
		for i in 12: set_.m.ball(set_.floor_at(i * 80, 236 + (i % 3) * 3), Vector3(1.0, 0.44 + (i % 4) * 0.12, 0.5), Color("8aa066").darkened((i % 3) * 0.06), 6, 0, 7, 14)
		set_.m.box(set_.floor_at(438, 352) + Vector3(0, 0.02, 0), Vector3(12, 0.05, 0.9), Color("8a7a62"), 12)
		var b := Kit.Mesher.new().ball(Vector3(0, 1.5, 0), Vector3(1.6, 1.6, 1.0), Color("d8b0a0"), 0, 0, 16, 28).ball(Vector3(0, 1.44, 0.96), Vector3(0.24, 0.3, 0.22), Color("d0a090")).cyl(Vector3(0, 2.5, 0), 1.36, 1.2, 0.62, Color("2a3a5a"), 15, 0, 28).box(Vector3(0, 2.52, 0.9), Vector3(1.7, 0.09, 0.9), Color("1e2a42"))
		for x: float in [-1.0, 1.0]: b.ball(Vector3(x * 0.52, 1.84, 0.82), Vector3(0.17, 0.2, 0.1), Color("3a3030")).ball(Vector3(x * 1.58, 1.6, 0), Vector3(0.2, 0.34, 0.2), Color("d0a090"))
		for i in 8: b.bar(Vector3(cos(PI + 0.4 + i * 0.29) * 0.58, 1.34 + sin(PI + 0.4 + i * 0.29) * 0.5, 0.9), Vector3(cos(PI + 0.69 + i * 0.29) * 0.58, 1.34 + sin(PI + 0.69 + i * 0.29) * 0.5, 0.9), 0.05, Color("7a4a40"))
		giant = Scenery.alone(self, Kit.show(b.done()), Vector2(290, 270))
		track = Scenery.new(self, Vector2(940, 60), 50, {"clear": true, "tilt": 34.0})
		var at := track.floor_at(470, 34)
		track.m.box(at + Vector3(0, 0, 0), Vector3(12.8, 0.05, 0.62), Color("8a7a62"), 12)
		for i in 33: track.m.box(at + Vector3((i - 16) * 0.4, 0.05, 0), Vector3(0.17, 0.06, 0.6), Color("5a4432"), 1)
		for z: float in [-0.17, 0.17]: track.m.box(at + Vector3(0, 0.12, z), Vector3(12.8, 0.07, 0.05), Color("c8ccd0"))
		platform = Scenery.alone(self, Kit.show(Kit.Mesher.new().box(Vector3(0, 0.15, 0), Vector3(3.06, 0.3, 0.6), Color("c8b89a"), 2).box(Vector3(0, 0.31, 0), Vector3(3.1, 0.05, 0.66), Color("d8ccb0"), 13).box(Vector3(0, 0.34, -0.29), Vector3(3.1, 0.02, 0.07), Color("f0e8d0")).done()), Vector2(250, 70), {"tilt": 34.0})
		var fur := Color("d88a4a")
		b = Kit.Mesher.new().bar(Vector3(0, 0.6, 0), Vector3(0, 6.2, 0), 0.42, fur, 0, 0, 16, 0.5).ball(Vector3(0, 0.52, 0.02), Vector3(0.56, 0.5, 0.42), fur)
		for i in 5: b.bar(Vector3(-0.34, 1.3 + i * 0.7, 0.3), Vector3(0.1, 1.22 + i * 0.7, 0.4), 0.06, Color("b8682e"))
		for x: float in [-0.28, 0.0, 0.28]: b.ball(Vector3(x, 0.22, 0.24), Vector3(0.19, 0.18, 0.2), Color("e8a86a"))
		paw_ = Scenery.alone(self, Kit.show(b.done()), Vector2(130, 470))
		for i in 2:
			b = Kit.Mesher.new()
			if i == 0:
				b.box(Vector3(0, 0.2, 0), Vector3(1.12, 0.12, 0.42), Color("2a2628")).at(Vector3(0.12, 0.42, 0), Vector3(0, 0, 90)).cyl(Vector3(0, -0.42, 0), 0.2, 0.2, 0.84, Color("b8402e"), 0, 0, 18).cyl(Vector3(0, -0.44, 0), 0.205, 0.205, 0.05, Color("2a2628"), 0, 0, 18).at()
				b.soft(Vector3(-0.36, 0.5, 0), Vector3(0.4, 0.56, 0.44), 0.03, Color("b8402e")).box(Vector3(-0.36, 0.8, 0), Vector3(0.48, 0.06, 0.52), Color("2a2628")).box(Vector3(-0.36, 0.6, 0.23), Vector3(0.22, 0.18, 0.02), Color("ffe8a0"), 0, 0.5)
				b.cyl(Vector3(0.38, 0.58, 0), 0.07, 0.11, 0.3, Color("2a2628"), 0, 0, 14).ball(Vector3(0.06, 0.64, 0), Vector3(0.09, 0.08, 0.09), Color("d8b050")).at(Vector3(0.62, 0.16, 0), Vector3(0, 0, -28)).box(Vector3.ZERO, Vector3(0.1, 0.2, 0.42), Color("8a2a22")).at()
			else:
				b.soft(Vector3(0, 0.42, 0), Vector3(1.12, 0.44, 0.42), 0.04, Color("3a6a5a")).box(Vector3(0, 0.66, 0), Vector3(1.18, 0.07, 0.5), Color("2a2628")).box(Vector3(0, 0.24, 0.21), Vector3(1.12, 0.04, 0.02), Color("e8c860"))
				for x: float in [-0.32, 0.0, 0.32]: b.box(Vector3(x, 0.46, 0.21), Vector3(0.24, 0.2, 0.02), Color("ffe8a0"), 0, 0.5)
			for x: float in [-0.32, 0.0, 0.32]: b.at(Vector3(x, 0.12, 0.2), Vector3(90, 0, 0)).cyl(Vector3(0, -0.03, 0), 0.12, 0.12, 0.06, Color("1c1a1c"), 0, 0, 14).cyl(Vector3(0, 0.02, 0), 0.05, 0.05, 0.03, Color("c84a3a"), 0, 0, 10).at()
			var one_ := Scenery.alone(self, Kit.show(b.done()), Vector2(130, 80), {"tilt": 14.0})
			if i == 0: engine = one_
			else: coach = one_

	func _draw() -> void:
		frame("THE 4:15", "Up to go, down to brake, gently. Stop on the white marks. %s: the whistle." % Controls.key("use"))
		var a := area.position
		if set_ == null: _set_up()
		var all := Rect2(a + Vector2(2, 58), Vector2(876, 420))
		set_.show(self, all.position)
		var px := func(at: float) -> float: return a.x + 350.0 + (at - d) * 9.0
		# somebody enormous, a long way off
		var gx := a.x + fposmod(700.0 - d * 0.9, 1500.0) - 200.0
		giant.stand(self, Vector2(gx, a.y + 316), Rect2(all.position, Vector2(876, 236)), Color(0.86, 0.92, 0.95))
		for i in 26:
			var x := a.x + fposmod(i * 97.0 - d * 5.0, 2522.0) - 120.0
			if x < a.x + 990: LittleGames.little(self, Vector2(x, a.y + 334), 1.2, {"kind": [0, 2, 1, 0, 2, 3, 0][i % 7], "col": Changed.COLS[i % 6], "roof": Changed.ROOFS[i % 4], "lit": i % 2 == 0, "bit": i % 4}, all)
		track.stand(self, Vector2(a.x + 440 - fposmod(d * 9.0, 30.0), a.y + 432), all)
		for b: Array in bends:
			var x0 := maxf(px.call(b[0]), a.x + 2); var x1 := minf(px.call(b[1]), a.x + 878)
			if x1 > x0: draw_rect(Rect2(x0, a.y + 392, x1 - x0, 12), RED if v > float(b[2]) else UI.AMBER)
			var sx: float = px.call(b[0] - 22.0)
			if sx > a.x + 30 and sx < a.x + 850: draw_line(Vector2(sx, a.y + 398), Vector2(sx, a.y + 330), Color("e8e4d8"), 5); draw_circle(Vector2(sx, a.y + 318), 24, Color("f4f0e0")); draw_arc(Vector2(sx, a.y + 318), 24, 0, TAU, 24, RED, 5); middle(Vector2(sx, a.y + 327), str(int(b[2])), 24, Color("16161a"), Kit.bold)
		for i in STOPS.size():
			var x: float = px.call(STOPS[i][1])
			var l := maxf(x - 170, a.x + 2); var r := minf(x + 60, a.x + 878)
			if r > l: platform.stand(self, Vector2(x - 55, a.y + 456), all)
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
				paw_.stand(self, Vector2(x, y + 44), all)
		var me := a + Vector2(350, 396)
		var bob := sin(t * 20.0) * v * 0.02
		for k in 3:
			var p := me + Vector2(-k * 92, bob)
			if p.x < a.x + 90: continue
			(engine if k == 0 else coach).stand(self, p + Vector2(-42, 5), all)
			if k > 0 and doors > 0.0: for z: float in [-66.0, -42.0, -18.0]: draw_rect(Rect2(p + Vector2(z - 7, -34), Vector2(14, 12)), UI.GREEN)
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

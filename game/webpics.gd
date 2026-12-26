class_name WebPics
## The pictures on the web, made of the same people, places and things as the town: Scenery for what's there and Dolls for who.
## Each one's made once for a page, in the size it's asked for. Whatever moves in it is a node of its own.

const GOLD := Color("c97f2c")
const CRUMB := [Color("e0a04a"), Color("b5691f"), Color("d18c36")]


## A tender, lying there.
static func _tender(m: Kit.Mesher, at: Vector3, turn := Vector3.ZERO, k := 1.0) -> void:
	m.at(at, turn, Vector3.ONE * k).ball(Vector3.ZERO, Vector3(0.23, 0.085, 0.11), GOLD, 12)
	for i in 9: m.ball(Vector3(sin(i * 2.4) * 0.17, 0.035 + 0.02 * (i % 3), cos(i * 1.7) * 0.07), Vector3(0.05, 0.05, 0.045), CRUMB[i % 3])
	m.at()


## Something of its own in there, that goes up and down, or round, by `move`.
static func _moves(s: Scenery, what: String, move: Callable) -> void:
	var n: Node3D = s.view.get_meta(what)
	if not n.has_meta("at"): n.set_meta("at", n.position)
	n.position = n.get_meta("at")
	move.call(n)
	s.again()


static func _own(s: Scenery, what: String, n: Node3D) -> Node3D:
	s.view.set_meta(what, n)
	return n


## The tender he's bringing up: standing on its end, with eyes, and whatever its age has given it.
static func _pet(age: String) -> Node3D:
	var b := Kit.Mesher.new()
	var ink := Color("1a1418")
	var eyes := func(y: float, z: float, gap: float, r: float) -> void:
		for x: float in [-gap, gap]: b.ball(Vector3(x, y, z), Vector3(r, r * 1.1, r * 0.6), Color.WHITE).ball(Vector3(x, y - r * 0.1, z + r * 0.5), Vector3(r * 0.45, r * 0.55, r * 0.3), ink)
	var crumbs := func(at: Vector3, r: Vector3) -> void:
		for i in 26:
			var a := i * 2.4
			var up := -0.85 + 1.7 * i / 26.0
			var out := sqrt(1.0 - up * up)
			b.ball(at + Vector3(cos(a) * out * r.x, up * r.y, sin(a) * out * r.z) * 0.97, Vector3.ONE * (0.07 + 0.02 * (i % 3)), CRUMB[i % 3])
	match age:
		"nugget":
			b.ball(Vector3(0, 0.36, 0), Vector3(0.42, 0.36, 0.32), GOLD, 12)
			crumbs.call(Vector3(0, 0.36, 0), Vector3(0.42, 0.36, 0.32))
			eyes.call(0.42, 0.34, 0.14, 0.09)
		"drumstick":
			b.ball(Vector3(0, 0.95, 0), Vector3(0.5, 0.56, 0.4), Color("b8721e"), 12).cyl(Vector3(0, 0.1, 0), 0.11, 0.13, 0.5, Color("f0e8d8")).ball(Vector3(-0.1, 0.1, 0), Vector3.ONE * 0.13, Color("f0e8d8")).ball(Vector3(0.1, 0.1, 0), Vector3.ONE * 0.13, Color("f0e8d8"))
			crumbs.call(Vector3(0, 0.95, 0), Vector3(0.5, 0.56, 0.4))
			eyes.call(1.0, 0.43, 0.17, 0.11)
			for x: float in [-1.0, 1.0]: b.bar(Vector3(x * 0.3, 1.24, 0.42), Vector3(x * 0.08, 1.13, 0.5), 0.03, ink) # he's cross
		_:
			b.ball(Vector3(0, 0.62, 0), Vector3(0.36, 0.62, 0.28), GOLD, 12)
			crumbs.call(Vector3(0, 0.62, 0), Vector3(0.36, 0.62, 0.28))
			eyes.call(0.82, 0.3, 0.14, 0.1)
			if age == "retired": # a small hat, and shades would've been too much
				b.cyl(Vector3(0, 1.17, 0), 0.4, 0.38, 0.05, Color("f0e8d0"), 0, 0, 16).cyl(Vector3(0, 1.2, 0), 0.24, 0.2, 0.22, Color("f0e8d0"), 0, 0, 16).cyl(Vector3(0, 1.21, 0), 0.25, 0.245, 0.07, Color("c23c30"), 0, 0, 16)
	return Kit.show(b.done())


## False if there's no such picture.
static func draw(c: CanvasItem, what: String, r: Rect2, t: float) -> bool:
	var z := r.size
	var key := "%s_%d" % [what, int(z.x)]
	var at := r.position
	var mid := r.get_center()
	if what.begins_with("sky"): return _sky(c, what, r, t)
	if what.begins_with("pet_"):
		var age := what.substr(4)
		var s := Porthole.scene(c, key, z, z.y * 0.62, {"per": z.y * 0.42, "sky": Color("8ad0f0") if age == "retired" else Color("101418"), "dim": 1.15}, func(q: Scenery) -> void:
			if age == "retired":
				q.ground(Color("f0dca0"), 0, 3.0)
				q.m.box(Vector3(0, 0.02, -1.6), Vector3(9, 0.05, 2.0), Color("3a9ac0"), 19, Scenery.OPEN)
				q.m.ball(q.far_at(z.x * 0.84, z.y * 0.16, 2.8), Vector3(0.3, 0.3, 0.05), Color("ffe060"), 0, 0.8)
				q.prop("lawnchair", z.x * 0.24, z.y * 0.86, {}, 24.0)
			else:
				q.wall(Color("d8a868"), 8, Color("f4ead0")).ground(Color("8a6a4a"), 1)
				q.prop("rug", z.x * 0.5, z.y * 0.82)
				q.prop("bed" if age != "nugget" else "crate", z.x * 0.14, z.y * 0.74, {}, 90.0 if age != "nugget" else 0.0, 0.8)
				q.prop("dresser" if age != "drumstick" else "speaker", z.x * 0.88, z.y * 0.72)
				q.prop("poster" if age == "drumstick" else "picture", z.x * 0.7, z.y * 0.62).position.y += 1.2
			_own(q, "it", q.put(_pet(age), q.floor_at(z.x * 0.5, z.y * 0.9))))
		_moves(s, "it", func(n: Node3D) -> void:
			n.position.y += absf(sin(t * 3.0)) * 0.14
			n.rotation_degrees = Vector3(0, sin(t * 0.9) * 22.0, sin(t * 3.0) * 4.0))
		s.show(c, at)
		return true
	match what:
		"tenders":
			Porthole.scene(c, key, z, z.y * 0.34, {"per": z.y * 1.05, "dim": 1.05}, func(s: Scenery) -> void:
				s.wall(Color("a4504a"), 8, Color("d8ccb8")).ground(Color("c23c30"), 0)
				for i in 16: for j in 9: if (i + j) % 2: s.m.box(Vector3(-1.52 + i * 0.2, 0.002, 0.1 + j * 0.2), Vector3(0.2, 0.01, 0.2), Color("f0e4d8"))
				s.m.cyl(Vector3(0, 0.01, 0.92), 0.5, 0.62, 0.07, Color("f4f0e6"), 0, 0, 20)
				for q: Array in [[-0.26, 0.95, 24, 0.15], [0.04, 0.84, -18, 0.15], [0.3, 1.02, 40, 0.15], [0.02, 1.08, 4, 0.23]]: _tender(s.m, Vector3(q[0], q[3], q[1]), Vector3(0, q[2], 0))
				s.m.cyl(Vector3(0.82, 0.01, 0.7), 0.13, 0.17, 0.12, Color("f4f0e6"), 0, 0, 14).cyl(Vector3(0.82, 0.11, 0.7), 0.14, 0.14, 0.03, Color("e8b83a"), 0, 0, 14)
				s.m.cyl(Vector3(-0.8, 0.01, 0.4), 0.09, 0.09, 0.34, Color("c82a22"), 0, 0, 12).cyl(Vector3(-0.8, 0.35, 0.4), 0.07, 0.03, 0.12, Color("f0ece0"), 0, 0, 12)).show(c, at)
			for i in 3: # still hot
				for k in 5: c.draw_rect(Rect2(mid + Vector2(-50 + i * 44 + sin(t * 3 + k * 0.9 + i) * 6, -z.y * 0.02 - k * 12), Vector2(6, 9)), Color(1, 1, 1, 0.55 - k * 0.1))
		"statue":
			Porthole.scene(c, key, z, z.y * 0.62, {"per": z.y * 0.185, "sky": Color("9ccbe6"), "dim": 1.1}, func(s: Scenery) -> void:
				s.ground(Color("5c9a48"), 6, 3.0)
				for q: Array in [["statue", 0.5, 0.86], ["tree", 0.12, 0.72], ["tree", 0.86, 0.68], ["bush", 0.27, 0.74], ["bush", 0.72, 0.76], ["bench", 0.33, 0.92], ["bin", 0.68, 0.94], ["lamppost", 0.6, 0.66], ["pigeon", 0.42, 0.95]]: s.prop(q[0], z.x * q[1], z.y * q[2])).show(c, at)
		"bed":
			Porthole.scene(c, key, z, z.y * 0.55, {"per": z.y * 0.36, "dim": 1.1}, func(s: Scenery) -> void:
				s.wall(Color("8a4a9a"), 8, Color("f0c860")).ground(Color("5a3a6a"), 11)
				s.prop("showbed", z.x * 0.5, z.y * 0.85, {}, 90.0)
				for x: float in [0.17, 0.83]: s.prop("mattstack", z.x * x, z.y * 0.82)).show(c, at)
		"crown":
			Porthole.scene(c, key, Vector2(200, 160), 120, {"per": 74.0, "clear": true, "dim": 1.15}, func(q: Scenery) -> void:
				var foot := q.floor_at(100, 132)
				q.m.cyl(foot, 0.78, 0.78, 0.42, Color("e8b83a"), 0, 0.1, 20)
				for i in 10:
					var a := i * TAU / 10
					q.m.cyl(foot + Vector3(cos(a) * 0.7, 0.4, sin(a) * 0.7), 0.17, 0.02, 0.5, Color("f0c850"), 0, 0.1, 6).ball(foot + Vector3(cos(a) * 0.7, 0.94, sin(a) * 0.7), Vector3.ONE * 0.09, Color("f4f0e0"))
					q.m.ball(foot + Vector3(cos(a + 0.3) * 0.79, 0.2, sin(a + 0.3) * 0.79), Vector3.ONE * 0.1, [Color("c8322a"), Color("3a8ac8")][i % 2])).show(c, at)
		"works":
			Porthole.scene(c, key, z, z.y * 0.46, {"per": z.y * 0.36, "night": true, "sky": Color("1a1a4a"), "dim": 1.5}, func(s: Scenery) -> void:
				s.ground(Color("8a6a4a"), 0, 3.0)
				Porthole.stars(s, z, 24, 2.8)
				for x: float in [0.1, 0.36, 0.9]: s.prop("bp_cone", z.x * x, z.y * 0.92)
				s.m.ball(s.floor_at(z.x * 0.78, z.y * 0.8), Vector3(0.7, 0.42, 0.4), Color("6a4c32"))
				for q: float in [-0.95, 0.95]: s.m.box(s.floor_at(z.x * 0.46, z.y * 0.7) + Vector3(q, 0.45, 0), Vector3(0.1, 0.9, 0.1), Color("d8d0c0"))
				for i in 10: s.m.box(s.floor_at(z.x * 0.46, z.y * 0.7) + Vector3(-0.99 + i * 0.22, 0.72, 0.06), Vector3(0.22, 0.3, 0.06), Color("ffc820") if i % 2 else Color("2a2a2e"))).show(c, at)
			Dolls.draw(c, "Norb", at + Vector2(z.x * 0.66, z.y * 0.93), z.y / 200.0, {"face": 0.6, "pose": "point" if fmod(t, 3.0) < 1.6 else "stand", "clip": r})
			c.draw_circle(at + Vector2(z.x * 0.46, z.y * 0.24), 7, Color("ffb020") if fmod(t, 0.8) < 0.4 else Color("6a4410"))
		"blur":
			Porthole.scene(c, key, z, z.y * 0.7, {"per": z.y * 0.24, "night": true, "sky": Color("141c3c"), "dim": 1.1}, func(s: Scenery) -> void:
				s.ground(Color("24402c"), 0, 4.0)
				Porthole.stars(s, z, 40, 3.8)
				s.put(Scenery.house(2.0, 1.4, Color("5a5a6a"), Color("33333e"), true), s.floor_at(z.x * 0.22, z.y * 0.78))
				for i in 3: s.m.ball(s.wall_at(z.x * (0.36 + i * 0.05), z.y * (0.2 + (i % 2) * 0.05), 0.0), Vector3(0.14, 0.05, 0.05), Color("a0fff0"), 0, 1.0)
				var a := s.wall_at(z.x * 0.72, z.y * 0.56, 3.0) # and nearest of all
				var skin := Color("e8b89a")
				s.m.at(a, Vector3(0, 0, 38), Vector3.ONE * 1.75).bar(Vector3(0, -2.6, 0), Vector3(0, -0.5, 0), 0.66, skin, 0, 0, 16, 0.6).ball(Vector3(0, -0.55, 0), Vector3(0.68, 0.45, 0.62), skin, 0, 0, 10, 20).ball(Vector3(0, 0.1, 0), Vector3(0.64, 0.86, 0.56), skin, 0, 0, 12, 20).ball(Vector3(0, 0.34, 0.36), Vector3(0.42, 0.5, 0.26), Color("f8ddd0"), 0, 0, 10, 18)
				for i in 2: s.m.bar(Vector3(-0.3, -0.72 - i * 0.16, 0.6), Vector3(0.3, -0.72 - i * 0.16, 0.6), 0.02, skin.darkened(0.25))
				s.m.at()).show(c, at)
		"hats":
			var s := Porthole.scene(c, key, z, z.y * 0.5, {"per": z.y * 0.3, "sky": Color("a8d0e8"), "dim": 1.05}, func(s: Scenery) -> void:
				s.ground(Color("5c8a44"), 6, 4.0)
				for q: Array in [["tree", 0.06, 0.58], ["tree", 0.95, 0.6], ["bush", 0.34, 0.66], ["lamppost", 0.7, 0.62], ["bench", 0.2, 0.84]]: s.prop(q[0], z.x * q[1], z.y * q[2]))
			s.show(c, at)
			var x := z.x * (0.5 + 0.06 * sin(t * 0.5))
			Dolls.draw(c, "Norb", at + Vector2(x, z.y * 0.9), z.y / 190.0, {"face": 1.0 if cos(t * 0.5) > 0 else -1.0, "clip": r, "slot": "hat"})
			Dolls.draw(c, Dolls.stranger(Color("7a5a3a"), Color("e0b090"), Color("3a2a20"), "fedora"), at + Vector2(z.x * 0.85, z.y * 0.84), z.y / 210.0, {"face": -0.7, "clip": r})
			var ink := Color("101410")
			for q: float in [-1.0, 1.0]: # somebody's got binoculars on them
				c.draw_arc(at + Vector2(x + q * z.y * 0.3, z.y * 0.5), z.y * 0.42, 0, TAU, 40, Color(ink, 0.85), 5)
			c.draw_line(at + Vector2(x - 12, z.y * 0.5), at + Vector2(x + 12, z.y * 0.5), Color("e03020"), 2)
			c.draw_line(at + Vector2(x, z.y * 0.5 - 12), at + Vector2(x, z.y * 0.5 + 12), Color("e03020"), 2)
		"gas":
			var s := Porthole.scene(c, key, z, z.y * 0.56, {"per": z.y * 0.24, "night": true, "sky": Color("26342c"), "dim": 1.3}, func(s: Scenery) -> void:
				s.ground(Color("3a5a34"), 0, 4.0)
				s.m.box(Vector3(0, 0.02, 0.9), Vector3(z.x / s.per + 0.4, 0.05, 1.5), Color("2c4a44"), 19, Scenery.OPEN)
				for i in 7: s.prop("reeds", z.x * (0.06 + 0.15 * i), z.y * (0.66 if i % 2 else 0.96))
				s.prop("hollowtree", z.x * 0.12, z.y * 0.6)
				s.prop("bush", z.x * 0.88, z.y * 0.6)
				_own(s, "it", s.prop("saucer", z.x * 0.5, z.y * 0.6, {}, 0.0, 0.5)).position.y += 1.1)
			_moves(s, "it", func(n: Node3D) -> void: n.position += Vector3(sin(t * 0.8) * 0.5, sin(t * 1.9) * 0.1, 0))
			s.show(c, at)
			for i in 9:
				var q := Looker.speck(i)
				var up := fmod(t * 0.16 + q.y, 1.0)
				var rad := 4.0 + 7.0 * up
				c.draw_circle(at + Vector2(rad + q.x * (z.x - rad * 2), z.y * (0.86 - 0.7 * up)), rad, Color(0.65, 1.0, 0.45, 0.4 * (1.0 - up)))
			c.draw_rect(Rect2(mid.x - 42, r.end.y - 44, 84, 34), Color(0, 0, 0, 0.55))
			c.draw_string(Kit.pc, Vector2(mid.x - Kit.pc.get_string_size("(gas)", HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x / 2, r.end.y - 18), "(gas)", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color.WHITE)
		"gnome":
			var s := Porthole.scene(c, key, z, z.y * 0.5, {"per": z.y * 0.34, "sky": Color("a8d0e8"), "dim": 1.1}, func(s: Scenery) -> void:
				s.ground(Color("5f9a48"), 6, 3.0)
				s.put(Scenery.house(2.6, 1.7, Color("d8c09a"), Color("8a4a3a")), s.floor_at(z.x * 0.24, z.y * 0.52) - Vector3(0, 0, 1.2))
				for x: float in [0.5, 0.64, 0.8, 0.94]: s.prop("bush", z.x * x, z.y * 0.56)
				for i in 9:
					var n := s.prop("gnome", z.x * (0.1 + i * 0.1), z.y * (0.92 if i % 2 else 0.74), {}, 180.0 if i == 6 else 0.0, 1.25)
					if i == 4: _own(s, "it", n))
			_moves(s, "it", func(n: Node3D) -> void: n.rotation_degrees.y = 34.0 if fmod(t, 9.0) > 8.2 else 0.0) # not while you're reading this
			s.show(c, at)
		"brad":
			Porthole.scene(c, key, z, z.y * 0.98, {"per": z.y * 0.42, "tilt": 6.0, "dim": 1.1}, func(s: Scenery) -> void:
				s.wall(Color("e8b820"))
				for i in 12: s.m.at(s.wall_at(z.x * 0.72, z.y * 0.5, 0.01), Vector3(0, 0, i * 30)).box(Vector3(1.7, 0, 0), Vector3(3.2, 0.24, 0.02), Color("f4cc40")).at()
				var up := Kit.Mesher.new()
				up.soft(Vector3.ZERO, Vector3(1.5, 0.22, 0.7), 0.1, Color("9aa4ac")).ball(Vector3(0, 0.12, 0), Vector3(0.42, 0.36, 0.3), Color("a0f0e0"), 0, 0.3)
				for i in 4: up.ball(Vector3(-0.51 + i * 0.34, -0.02, 0.35), Vector3.ONE * 0.07, Color("ffe08a"), 0, 0.8)
				s.put(Kit.show(up.done()), s.wall_at(z.x * 0.76, z.y * 0.44, 0.6))).show(c, at)
			Dolls.bust(c, "Brad", at + Vector2(z.x * 0.27, z.y * 0.5), z.y * 0.21, {"face": 0.35, "talk": true, "gape": 0.25, "clip": r})
			var red := Color("e02020")
			for q: float in [-1.0, 1.0]: c.draw_line(at + Vector2(z.x * 0.76 - 80 * q, z.y * 0.18), at + Vector2(z.x * 0.76 + 80 * q, z.y * 0.66), red, 11)
			c.draw_rect(Rect2(at + Vector2(z.x * 0.48, z.y * 0.78), Vector2(z.x * 0.5, 44)), Color("101010"))
			var words := "JUST A BIRD"
			c.draw_string(Kit.pc, at + Vector2(z.x * 0.73 - Kit.pc.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, 34).x / 2, z.y * 0.78 + 33), words, HORIZONTAL_ALIGNMENT_LEFT, -1, 34, Color.WHITE)
		"heart":
			var s := Porthole.scene(c, key, z, z.y * 0.95, {"per": z.y * 0.42, "tilt": 6.0, "night": true, "sky": Color("2a1a3e"), "dim": 1.8}, func(s: Scenery) -> void:
				Porthole.stars(s, Vector2(z.x, z.y * 1.4), 40, 1.0)
				var b := Kit.Mesher.new()
				var pink := Color("e84a7a")
				for x: float in [-1.0, 1.0]: b.ball(Vector3(x * 0.3, 0.2, 0), Vector3(0.4, 0.4, 0.26), pink, 0, 0.1, 10, 18)
				for i in 18: b.ball(Vector3(0, 0.08 - i * 0.042, 0), Vector3(0.6 - i * 0.031, 0.2, 0.25 - i * 0.008), pink, 0, 0.1, 8, 16)
				b.cyl(Vector3(0, 0.48, 0), 0.5, 0.46, 0.05, Color("1c1a22"), 0, 0, 20).cyl(Vector3(0, 0.52, 0), 0.32, 0.27, 0.34, Color("26242c"), 0, 0, 18).cyl(Vector3(0, 0.52, 0), 0.33, 0.325, 0.09, Color("a8323a"), 0, 0, 18)
				for x: float in [-0.17, 0.17]: b.ball(Vector3(x, 0.12, 0.24), Vector3(0.05, 0.07, 0.04), Color.WHITE)
				_own(s, "it", s.put(Kit.show(b.done()), s.wall_at(z.x * 0.5, z.y * 0.52, 0.3))))
			_moves(s, "it", func(n: Node3D) -> void:
				n.scale = Vector3.ONE * (1.0 + 0.09 * maxf(0.0, sin(t * 5.0)))
				n.rotation_degrees.y = sin(t * 0.8) * 20.0)
			s.show(c, at)
		"cow":
			var s := Porthole.scene(c, key, z, z.y * 0.5, {"per": z.y * 0.3, "sky": Color("a8d8f0"), "dim": 1.1}, func(s: Scenery) -> void:
				s.ground(Color("5fa048"), 6, 4.0)
				for x: float in [0.04, 0.5, 0.96]: s.prop("tree", z.x * x, z.y * 0.52)
				s.prop("desk_pc", z.x * 0.2, z.y * 0.9, {}, 24.0)
				_own(s, "it", s.put(Scenery.cow(Color("f0ece4"), Color("26242a")), s.floor_at(z.x * 0.6, z.y * 0.86), -58.0, 1.15)))
			_moves(s, "it", func(n: Node3D) -> void: n.get_node("head").rotation_degrees = Vector3(14.0 * maxf(0.0, sin(t * 1.4)), 10.0 * sin(t * 0.6), 0))
			s.show(c, at)
		"lots": # what's going at the auction
			var s := Porthole.scene(c, key, z, z.y * 0.55, {"per": z.y * 0.5, "dim": 1.15}, func(s: Scenery) -> void:
				s.wall(Color("8a4a3a"), 17).ground(Color("b08a5a"), 1)
				s.m.box(s.floor_at(z.x * 0.5, z.y * 0.72) + Vector3(0, 0.25, 0), Vector3(2.0, 0.5, 0.6), Color("c8b088"), 1)
				var b := Kit.Mesher.new()
				b.cyl(Vector3(0, 0, 0), 0.4, 0.37, 0.05, Color("8a6040"), 0, 0, 20).cyl(Vector3(0, 0.04, 0), 0.26, 0.2, 0.28, Color("94683f"), 0, 0, 18).cyl(Vector3(0, 0.04, 0), 0.27, 0.265, 0.08, Color("3a2a20"), 0, 0, 18)
				_own(s, "it", s.put(Kit.show(b.done()), s.floor_at(z.x * 0.5, z.y * 0.72) + Vector3(0, 0.56, 0)))
				s.m.box(s.floor_at(z.x * 0.2, z.y * 0.86) + Vector3(0, 0.2, 0), Vector3(0.5, 0.4, 0.4), Color("b08a50")).ball(s.floor_at(z.x * 0.2, z.y * 0.86) + Vector3(0, 0.44, 0), Vector3(0.22, 0.14, 0.18), Color("e8d8b0"))
				s.m.ball(s.floor_at(z.x * 0.82, z.y * 0.88) + Vector3(0, 0.16, 0), Vector3(0.28, 0.2, 0.22), Color("8a8a90")).ball(s.floor_at(z.x * 0.82, z.y * 0.88) + Vector3(0.04, 0.28, 0.06), Vector3(0.16, 0.08, 0.14), Color("5a8a44")))
			_moves(s, "it", func(n: Node3D) -> void: n.rotation_degrees = Vector3(8.0, t * 50.0, 0))
			s.show(c, at)
		"hatone":
			Porthole.scene(c, key, z, z.y * 0.6, {"per": z.y * 0.3, "dim": 0.9}, func(s: Scenery) -> void:
				s.wall(Color("5a3a7a"), 8).ground(Color("3a2458"), 2)
				s.m.light(s.floor_at(z.x * 0.5, z.y * 0.9) + Vector3(0, 2.2, 1.0), Color("c8a0ff"), 2.4, 5.0)
				s.m.cyl(s.floor_at(z.x * 0.5, z.y * 0.86), 0.9, 0.95, 0.12, Color("8affc8"), 0, 0.3, 24)
				for x: float in [0.1, 0.9]: s.prop("mushroom", z.x * x, z.y * 0.84)).show(c, at)
			Dolls.draw(c, "Norb", at + Vector2(z.x * 0.5, z.y * 0.84), z.y / 185.0, {"face": 0.7 * sin(t * 0.7), "pose": "point" if fmod(t, 4.0) < 2.2 else "stand", "clip": r, "slot": "hatone"})
		"keep": # over Everbrim
			Porthole.scene(c, key, z, z.y * 0.72, {"per": z.y * 0.16, "night": true, "sky": Color("2c1a3c"), "dim": 1.3}, func(s: Scenery) -> void:
				s.ground(Color("3a3a4c"), 0, 5.0)
				Porthole.stars(s, z, 50, 4.8)
				s.m.ball(s.far_at(z.x * 0.12, z.y * 0.3, 4.6), Vector3(0.7, 0.7, 0.1), Color("f0c880"), 0, 0.8, 12, 24)
				var stone := Color("6a6078")
				for q: Array in [[-1.0, 3.4], [1.0, 3.4], [-2.6, 2.4], [2.6, 2.4]]: s.m.cyl(Vector3(12.0 * signf(q[0]) + q[0], 0, -1.5), 0.62, 0.66, q[1], stone, 3).cyl(Vector3(12.0 * signf(q[0]) + q[0], q[1], -1.5), 0.85, 0.02, 1.3, Color("a83a3a")).box(Vector3(12.0 * signf(q[0]) + q[0], q[1] * 0.7, -0.86), Vector3(0.2, 0.4, 0.06), Color("ffd870"), 0, 1.0)
				for x: float in [-12.0, 12.0]: s.m.box(Vector3(x, 0.8, -1.7), Vector3(3.6, 1.6, 0.5), stone.darkened(0.1), 3)).show(c, at)
			for i in 5: c.draw_circle(at + Vector2(z.x * (0.1 + i * 0.2), z.y * 0.9 + sin(t * 2.0 + i) * 4), 3, Color(1.0, 0.8, 0.4, 0.5 + 0.5 * sin(t * 3.0 + i * 2)))
		_: return false
	return true


## Live, from Gus's roof. His barn, his field, and whatever's over them.
static func _sky(c: CanvasItem, what: String, r: Rect2, t: float) -> bool:
	var z := r.size
	var at := r.position
	var near := what in ["sky2", "sky5"]
	var s := Porthole.scene(c, what + str(int(z.x)), z, z.y * 0.74, {"per": z.y * 0.14, "night": true, "sky": Color("0c1430"), "dim": 1.2}, func(q: Scenery) -> void:
		q.ground(Color("2c4a34"), 0, 5.0)
		Porthole.stars(q, z, 46, 4.9)
		if not near: for i in 24: q.prop("corn", z.x * (0.01 + i * 0.043), z.y * (0.88 + 0.06 * (i % 2)))
		q.prop("silo", z.x * 0.1, z.y * 0.76)
		q.prop("windmill", z.x * 0.9, z.y * 0.78)
		q.m.ball(q.far_at(z.x * 0.74, z.y * 0.2, 4.8), Vector3(0.6, 0.6, 0.1), Color("f0ecd0"), 0, 1.0, 10, 20)
		match what:
			"sky1": _own(q, "it", q.put(Scenery.cow(Color("f0ece4"), Color("26242a")), q.over(z.x * 0.5, z.y * 0.5, z.y * 0.86), 62.0, 1.5))
			"sky4":
				var b := Kit.Mesher.new()
				for w: Vector3 in [Vector3(-1.2, 0, 0), Vector3(1.2, 0, 0), Vector3(0, 1.5, 0)]: b.ball(w, Vector3.ONE * 0.26, Color("a0fff0"), 0, 1.4)
				_own(q, "it", q.put(Kit.show(b.done()), q.over(z.x * 0.46, z.y * 0.5, z.y * 0.86)))
			"sky5": _own(q, "it", q.put(Scenery.goose(Color("f4f1e6")), q.over(z.x * 0.5, z.y * 1.3, z.y * 0.86), -72.0, 7.0))
		q.again())
	match what:
		"sky1": _moves(s, "it", func(n: Node3D) -> void:
			n.position += Vector3(sin(t) * 0.25, sin(t * 1.7) * 0.12, 0)
			n.rotation_degrees.z = sin(t * 0.8) * 16.0)
		"sky4": _moves(s, "it", func(n: Node3D) -> void: n.rotation_degrees.z = sin(t * 4.0) * 12.0 * clampf(sin(t * 0.7) * 3.0, 0.0, 1.0))
		"sky5": _moves(s, "it", func(n: Node3D) -> void: n.rotation_degrees = Vector3(0, -72.0 + 12.0 * (1.0 if fmod(t, 5.0) > 3.6 else 0.0), 0))
	s.show(c, at)
	if what == "sky2": Dolls.bust(c, "Gus", at + Vector2(z.x * (0.5 + 0.02 * sin(t * 2.0)), z.y * 0.5), z.y * 0.42, {"talk": true, "gape": 1.0, "nod": 0.1 * sin(t * 4.0), "clip": r})
	c.draw_circle(at + Vector2(22, 22), 7, Color("ff3a2a") if fmod(t, 1.0) < 0.6 else Color("5a1a14"))
	c.draw_string(Kit.pc, at + Vector2(36, 31), "LIVE", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)
	return true

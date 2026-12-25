extends Node
## Hours of traffic, with somebody getting in the way of it. godot --headless --fixed-fps 30 --path game res://tests/traffic.tscn -- [--secs=600] [--seed=1]
## Fails if two cars touch, if one drives over something or into him, if he's ever stuck, or if they all come to a stop.
func _ready() -> void: go.call_deferred()


func _box(n: Node3D, by := 0.0) -> PackedVector2Array:
	var d := Vector2(n.basis.z.x, n.basis.z.z).normalized()
	var s := Vector2(d.y, -d.x)
	var m := Vector2(n.position.x, n.position.z)
	return PackedVector2Array([m + d * (2.0 + by) + s * (0.86 + by), m + d * (2.0 + by) - s * (0.86 + by), m - d * (2.0 + by) - s * (0.86 + by), m - d * (2.0 + by) + s * (0.86 + by)])


func go() -> void:
	await get_tree().process_frame
	var secs := 600.0
	var seed_ := 1
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--secs="): secs = a.get_slice("=", 1).to_float()
		if a.begins_with("--seed="): seed_ = a.get_slice("=", 1).to_int()
	seed(seed_)
	Controls.set_up()
	var g := Game.new()
	add_child(g)
	await get_tree().process_frame
	G.wipe()
	g.story.jump("after")
	await g.begin()
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	g.set_meta("lf_try", true)
	g.set_process(false)
	g.robot = true # nobody's watching, so they come from 24 metres off
	var p: Place = g.place
	var bad := {}
	var path := PackedVector3Array()
	var stand := 0.0
	var dt := 1.0 / 30.0
	var t := 0.0
	var some := 0.0
	var cost := 0
	var worst := 0
	var slow := 0
	var held := 0.0 # how long he's been pushing at something
	var stuck := {}
	var was: Vector3 = g.norb.position
	var made := 0
	var seen := {}
	var turned := {}
	while t < secs:
		t += dt
		g.hour = 8.0 + fmod(t / 60.0, 12.0)
		# he goes about: along the roads as often as not, and stops in the middle of them
		stand -= dt
		if stand <= 0.0:
			if path.is_empty():
				var l := Traffic.legs(p)
				var q: Dictionary = l[randi() % l.size()]
				var to: Vector2 = q.a.lerp(q.b, randf())
				if to.distance_to(Vector2(g.norb.position.x, g.norb.position.z)) < 90.0:
					path = p.path(g.norb.position, Vector3(clampf(to.x, p.x0 + 2, p.x0 + p.w - 2), 0, clampf(to.y, p.z0 + 2, p.z0 + p.d - 2)))
				if randf() < 0.3: stand = randf_range(1.0, 25.0)
			else:
				var d: Vector3 = (path[0] - g.norb.position) * Vector3(1, 0, 1)
				if d.length() < 0.3: path.remove_at(0)
				else:
					var from: Vector3 = g.norb.position
					g.norb.position = p.slide(from, d.limit_length(minf(d.length(), (4.2 if seed_ % 2 else 1.9) * dt)))
		var t0 := Time.get_ticks_usec()
		Traffic.tick(g, dt)
		t0 = Time.get_ticks_usec() - t0
		cost += t0
		G.seconds += dt
		for c: Dictionary in g.life.crew: g.life._walk(c, dt, g.norb.position) # whoever's about on foot, and in the way
		if t0 > 4000: slow += 1
		worst = maxi(worst, t0)
		var l: Array = g.life.cars.filter(func(c: Dictionary) -> bool: return c.n != null)
		some += l.size() * dt
		if g.norb.position.distance_to(was) < 0.2 and not path.is_empty() and stand <= 0.0: held += dt
		else:
			held = 0.0
			was = g.norb.position
		if held > 6.0:
			bad["he's stuck at %s, by %s" % [g.norb.position.snapped(Vector3.ONE * 0.1), l.filter(func(c: Dictionary) -> bool: return c.n.position.distance_to(g.norb.position) < 4.0).map(func(c: Dictionary) -> Array: return [c.n.position.snapped(Vector3.ONE * 0.1), c.why])]] = t
			path.clear()
			held = 0.0
		var me := Vector2(g.norb.position.x, g.norb.position.z)
		for i in l.size():
			var c: Dictionary = l[i]
			var id: int = c.n.get_instance_id()
			if not seen.has(id):
				seen[id] = c.leg.name
				made += 1
			elif seen[id] != c.leg.name: turned[id] = true
			var b := _box(c.n)
			for j in i:
				if not Geometry2D.intersect_polygons(b, _box(l[j].n)).is_empty(): bad["two cars touch at %s, %s and %s" % [c.n.position.snapped(Vector3.ONE), c.why, l[j].why]] = t
			for w: Dictionary in Walks._out:
				if c.v > 1.0 and Geometry2D.is_point_in_polygon(Vector2(w.p.position.x, w.p.position.z), _box(c.n, -0.1)): bad["%s is run over at %s" % [w.who, c.n.position.snapped(Vector3.ONE)]] = t
			if Geometry2D.is_point_in_polygon(me, _box(c.n, -0.15)) and c.v > 1.0: bad["he's run over at %s" % c.n.position.snapped(Vector3.ONE)] = t
			if Roads.edge(p).grow(-2.0).has_point(Vector2(c.n.position.x, c.n.position.z)) and p.hits(c.n.position, 0.6): bad["it drives over something at %s" % c.n.position.snapped(Vector3.ONE)] = t
			stuck[id] = stuck.get(id, 0.0) + dt if c.v < 0.1 and not l.any(func(k: Dictionary) -> bool: return k.get("why", "") == "him" and k.n.position.distance_to(c.n.position) < 25.0) else 0.0
			if stuck[id] > 90.0:
				bad["it's been standing at %s for 90 seconds, for %s. All of them: %s" % [c.n.position.snapped(Vector3.ONE), c.why, l.map(func(k: Dictionary) -> Array: return [k.n.position.snapped(Vector3.ONE), k.why, k.leg.name, snappedf(k.i, 1.0), k.way.size()])]] = t
				stuck[id] = -999.0
		if int(t / dt) % 300 == 0: await get_tree().process_frame
	for k: String in bad: print("TRAFFIC FAILED: %s, after %d seconds" % [k, bad[k]])
	if some / secs < 1.2: print("TRAFFIC FAILED: hardly anybody's out")
	print("TRAFFIC: %d cars, %.1f at once, %d turned a corner, %.3f ms a frame, %.2f at the worst and %d over 4, %d things wrong" % [made, some / secs, turned.size(), cost / 1000.0 / (secs / dt), worst / 1000.0, slow, bad.size()])
	get_tree().quit(1 if not bad.is_empty() else 0)

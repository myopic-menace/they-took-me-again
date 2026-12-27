extends Node
## What he catches on when he only pushes the stick: door frames, posts, the corners of things. From all over every place, a
## second and a half each way, and it counts where he stands still though there's room to go by, an arm's length to the side.
## godot --headless --fixed-fps 60 --path game res://tests/snag.tscn -- [--only=pudding] [--list]
## With --bike it's the bicycle, all over town. With --pick it walks up to everything there is to use, and looks what the button offers.

const DT := 1.0 / 60.0
const SIDE := 0.4
var g: Game


func arg(k: String, d := "") -> String:
	for a in OS.get_cmdline_user_args(): if a.begins_with("--%s=" % k): return a.get_slice("=", 1)
	return d


func _ready() -> void:
	Controls.reset()
	Settings.moved_in = true
	g = load("res://main.tscn").instantiate()
	add_child(g)
	for i in 30: await get_tree().process_frame
	for m in g.ui.over.get_children(): m.queue_free()
	G.wipe()
	g.story.jump("after")
	g.begin()
	if "--bike" in OS.get_cmdline_user_args():
		await bike()
		return
	if "--pick" in OS.get_cmdline_user_args():
		await pick()
		return
	if arg("only") == "" or "pudding" in arg("only"): under()
	var names: Array = Game.ZOOM.keys() + Extras.table("PLACES").keys()
	var ways := 0
	var caught := 0
	for key: String in names:
		if arg("only") != "" and key not in arg("only").split(","): continue
		var p := g.get_place(key)
		if p == null: continue
		var r := RandomNumberGenerator.new()
		r.seed = 5
		var n := 0
		var c := 0
		var seen := {}
		var from: Array[Vector3] = []
		for i in (6000 if key == "pudding" else 500):
			var at := Vector3(p.x0 + r.randf() * p.w, 0, p.z0 + r.randf() * p.d)
			if not p.hits(at, 0.24) and not p.grid.is_point_solid(p.cell(at)): from.append(at)
		for at: Vector3 in from:
			for a in 8:
				var way := Vector3(0, 0, 1).rotated(Vector3.UP, a * TAU / 8.0)
				n += 1
				var pos := at
				var stood := 0
				for t in 90:
					var was := pos
					pos = step(p, pos, way * 2.55 * DT)
					stood = stood + 1 if (pos - was).dot(way) < 0.1 * 2.55 * DT else 0
					if stood > 15: break
				if stood > 15 and room(p, pos, way):
					c += 1
					var k := Vector2i(roundi(pos.x), roundi(pos.z))
					seen[k] = int(seen.get(k, 0)) + 1
		ways += n
		caught += c
		print("SNAG %-12s %5d ways, %4d caught (%.1f%%), in %d spots" % [key, n, c, 100.0 * c / maxi(1, n), seen.size()])
		if "--list" in OS.get_cmdline_user_args():
			var l := seen.keys()
			l.sort_custom(func(x: Vector2i, y: Vector2i) -> bool: return seen[x] > seen[y])
			for k: Vector2i in l.slice(0, 25): print("   ", k, " ", seen[k])
	print("SNAGS: %d of %d ways, %.2f%%" % [caught, ways, 100.0 * caught / maxi(1, ways)])
	done(caught * 200 < ways, "he hardly ever catches on anything")


func done(ok: bool, what: String) -> void:
	print(("ok    " if ok else "WRONG ") + what)
	print("SNAG PASSED" if ok else "SNAG FAILED")
	Game.leave(0 if ok else 1)


func step(p: Place, at: Vector3, by: Vector3) -> Vector3:
	return p.round_off(at, by) if p.has_method("round_off") else p.slide(at, by)


## On the bicycle, three seconds each way from all over town: how often he hits something that he could have gone by.
func bike() -> void:
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var p := g.place
	set_process(false)
	var r := RandomNumberGenerator.new()
	r.seed = 9
	var rides := 0
	var bonks := 0
	var could := 0
	var stuck := 0
	var far := 0.0
	Bike.on = true
	Bike.node = Bike.make({})
	g.norb.add_child(Bike.node)
	for i in 2600:
		var at := Vector3(p.x0 + r.randf() * p.w, 0, p.z0 + r.randf() * p.d)
		var h := r.randi() % 8 * TAU / 8.0
		if p.room_of(at) >= 0 or not Bike._room(p, at, h) or p.underfoot(at) in [6, 12, 15, 11] and i % 3: continue
		var way := Bike._fwd(h)
		g.norb.position = at
		Bike.head = h
		Bike.speed = 5.0
		Bike.pushed = Vector2(way.x - way.z, way.x + way.z) * 0.71
		rides += 1
		var hit := false
		var stood := 0
		for t in 180:
			Bike._bump = 9.0
			var was := Bike.speed
			var a := g.norb.position
			Bike.ride(g, DT, false)
			if not Bike.on: break
			far += a.distance_to(g.norb.position)
			if was > 4.0 and Bike.speed < 0.5 and not hit:
				hit = true
				bonks += 1
				var side := way.cross(Vector3.UP)
				for s: float in [-0.7, -0.5, -0.3, 0.3, 0.5, 0.7]:
					var ok := true
					for f in 12: ok = ok and not p.hits(a + side * s + way * f * 0.25, 0.3)
					if ok:
						could += 1
						break
			stood = stood + 1 if a.distance_to(g.norb.position) < 0.004 else 0
		stuck += int(stood > 60)
		if not Bike.on:
			Bike.on = true
			Bike.node = Bike.make({})
			g.norb.add_child(Bike.node)
	print("BIKE %d rides, %.0f m: %d bonks (%d he could have gone by), %d stood still at the end" % [rides, far, bonks, could, stuck])
	done(rides > 800 and could < 30 and stuck < 80, "the bicycle goes by what it can go by")


## Everything there is to use: he walks up to it from every side there's room, faces it, and it should be the one he's offered.
func pick() -> void:
	var bad := 0
	var all := 0
	for key: String in Game.ZOOM.keys() + Extras.table("PLACES").keys():
		if arg("only") != "" and key not in arg("only").split(","): continue
		await g.go(key, g.get_place(key).spots.keys()[0] if not g.get_place(key).spots.is_empty() else Vector3(5, 0, 5), 45.0, true)
		await get_tree().process_frame
		var p := g.place
		if p.key != key: continue
		g.loose()
		for id: String in p.things.keys():
			if not p.things.has(id) or not g.story.usable(id) or id.begins_with("@"): continue
			var q: Dictionary = p.things[id]
			var tried := 0
			var got := 0
			var by := {}
			for a in 16:
				for far: float in [0.5, 0.8, 1.1]:
					var at: Vector3 = q.at * Vector3(1, 0, 1) + Vector3(far, 0, 0).rotated(Vector3.UP, a * TAU / 16.0)
					if p.hits(at, 0.24): continue
					g.norb.position = at
					g.norb.turn(atan2(q.at.x - at.x, q.at.z - at.z), true)
					if g._in_reach(id) > 90.0: continue
					tried += 1
					g._about_was = [null, 0, Vector3.INF]
					g._look_about()
					var it := g._nearest()
					if it == id: got += 1
					else: by[it] = int(by.get(it, 0)) + 1
			if tried == 0: continue
			all += 1
			if got * 3 < tried and by.keys().any(func(k: String) -> bool: return k.begins_with("@") and int(by[k]) * 2 > tried) and g.place.things.get(id, {}).has("seat"): continue # somebody's sitting in it
			if got * 3 < tried:
				bad += 1
				print("PICK %s/%s (%s): %d of %d, instead %s" % [key, id, q.name, got, tried, by])
	print("PICKS: %d of %d things are hard to pick" % [bad, all])
	done(all > 1000 and bad < 25, "what he walks up to is what he gets")


func room(p: Place, at: Vector3, way: Vector3) -> bool:
	var side := way.cross(Vector3.UP)
	for s: float in [-1.0, 1.0]:
		var q := at
		for i in 8: # along to the side, as far as it goes
			if p.hits(q + side * s * SIDE / 8.0, 0.24): break
			q += side * s * SIDE / 8.0
			var ok := true
			for f in 8: ok = ok and not p.hits(q + way * (f + 1) * 0.125, 0.24)
			if ok: return true
	return false


## Something's put down right where he's standing (Mom does it, with a gatepost and a cookie). He has to be able to walk out of it.
func under() -> void:
	var p := g.get_place("pudding")
	p.mark_new()
	for i in 25:
		var at := Vector3(52.05 + (i % 5) * 0.12, 0, 57.05 + (i / 5) * 0.12)
		p.put("leftcookie", 52.3, 57.3, 0, {}, {"id": "under", "name": "Something", "look": "", "reach": 1.6})
		var far := 0.0
		for way: Vector3 in [Vector3.RIGHT, Vector3.LEFT, Vector3.FORWARD, Vector3.BACK]:
			var pos := at
			for t in 90: pos = step(p, pos, way * 2.55 * DT)
			far = maxf(far, pos.distance_to(at))
			if p.hits(pos, 0.24): far = -INF
		if far < 2.0:
			print("SNAG FAILED: something was put down on top of him at %s, and he can't walk out of it" % at)
			get_tree().quit(1)
			return
		p.remove("under")
	p.mark_new()

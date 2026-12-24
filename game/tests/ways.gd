extends SceneTree
## Taking one thing away only looks at the floor round it. It has to come to the same as looking at all of it.
## godot --headless --path game -s res://tests/ways.gd
func _init(): go.call_deferred()


func go():
	await process_frame
	var bad := 0
	for key in ["pudding", "mall", "basement", "bunker"]:
		var p = load("res://places.gd").make(key)
		root.add_child(p)
		var held: Array = p._still.get_children().filter(func(n): return p._held.has(n.get_instance_id()))
		var dice := RandomNumberGenerator.new()
		dice.seed = 7
		for i in 60:
			if i % 3 == 0 and not p.doors.is_empty():
				var dd = p.doors[dice.randi() % p.doors.size()]
				if dd.id != "": p.lock(dd.id, "" if dd.lock != "" else "Shut.")
			elif not held.is_empty(): p.unblock(held.pop_at(dice.randi() % held.size()))
		var was := []
		for j in range(p.grid.region.position.y, p.grid.region.end.y):
			for i in range(p.grid.region.position.x, p.grid.region.end.x): was.append(p.grid.is_point_solid(Vector2i(i, j)))
		p._mark_paths()
		var k := 0
		var off := 0
		for j in range(p.grid.region.position.y, p.grid.region.end.y):
			for i in range(p.grid.region.position.x, p.grid.region.end.x):
				if was[k] != p.grid.is_point_solid(Vector2i(i, j)): off += 1
				k += 1
		print(key, ": ", off, " bits of floor different")
		bad += off
	print("WAYS FAILED" if bad > 0 else "WAYS PASSED")
	quit(1 if bad > 0 else 0)

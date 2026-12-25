extends SceneTree
## Every building in town: where it is, what it's called, whether it opens, and how long it takes to build.
## godot --headless --path game -s res://tests/roster.gd [-- --out=/tmp/buildings.md]
func _init(): go.call_deferred()


func go():
	await process_frame
	var S = load("res://streets.gd")
	load("res://extras.gd").having("street")
	var p = load("res://places.gd").make("pudding")
	root.add_child(p)
	var l := ["| Where | What | Stands | Opens |", "|---|---|---|---|"]
	var n := {"open": 0, "shut": 0, "plain front": 0, "NOTHING": 0}
	var ways := func(r: Rect2) -> int: return p.doors.filter(func(d) -> bool: return r.grow(0.6).has_point(Vector2(d.at.x, d.at.z))).size()
	var row := func(where: String, what: String, r: Rect2i, green: bool) -> void:
		var in_it: Array = p.houses.keys().filter(func(h) -> bool: return Rect2(r).intersects(Rect2(p.houses[h].rect)))
		var plain: bool = p.things.keys().any(func(k) -> bool: return str(k).begins_with("st_") and Rect2(r).has_point(Vector2(p.things[k].at.x, p.things[k].at.z)))
		var is_: String = "open" if not green and ways.call(Rect2(r)) > 0 else "plain front" if plain else "shut" if not in_it.is_empty() else "NOTHING"
		if green: is_ = "open air"
		n[is_] = n.get(is_, 0) + 1
		l.append("| %s | %s | %s | %s |" % [where, what, ", ".join(in_it) if not in_it.is_empty() else "-", is_])
	for q in S.lots():
		var c: Vector2i = S.corner(q[0])
		row.call("%s %s" % [S.ROWS[q[0].left(1).to_lower()][0], q[0]], q[1], Rect2i(c.x, c.y, 12 if S.FRONTS.has(q[1]) else 14, 14), q[1] == "green")
	for k in S.GROUNDS:
		if S.out(k): row.call("(%d, %d)" % [S.GROUNDS[k][0].position.x, S.GROUNDS[k][0].position.y], S.GROUNDS[k][2] + " (" + k + ")", S.GROUNDS[k][0], not S.STANDING.has(k) and S.GROUNDS[k][0].size.y > 12 and k in ["small_park", "big_park", "dog_park", "garden", "graveyard", "crops"])
	print(n)
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			var f := FileAccess.open(a.get_slice("=", 1), FileAccess.WRITE)
			f.store_string("\n".join(l) + "\n")
	quit()

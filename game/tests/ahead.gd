extends SceneTree
## Writes down every shape that town is made of, for Kit.get_ahead(). tools/package.sh runs it before it exports.
## godot --headless --path game -s res://tests/ahead.gd
func _init() -> void: go.call_deferred()
func go() -> void:
	await process_frame
	var kit := root.get_node("Kit")
	kit.noting = []
	load("res://places.gd").make("pudding").free()
	var l: Array = kit.noting
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[0] > b[0])
	var plain := l.map(func(q: Array) -> Array: return [q[1], q[2]])
	kit.noting = []
	var g: Control = load("res://game.gd").new() # and whoever's about in it
	root.add_child(g)
	await process_frame
	root.get_node("G").wipe()
	g.story.jump("after")
	await g.begin()
	await g.go("pudding", g.get_place("pudding").spots["porch"])
	var looks := {}
	_who(g, looks)
	for k: String in looks: plain.append(["", looks[k]])
	# And what turns up as he goes around, at any time of day, so that nothing has to be made while he's walking.
	for hour: float in [8.0, 12.5, 17.5, 22.0]:
		g.set_hour(hour, true)
		for z in range(20, int(g.place.d), 45):
			for x in range(20, int(g.place.w), 45):
				g.norb.position = g.place.nearest_free(Vector3(g.place.x0 + x, 0, g.place.z0 + z))
				for i in 6: await process_frame
				var n := looks.size()
				_who(g, looks)
				for k: String in looks.keys().slice(n): plain.append(["", looks[k]])
	load("res://extras/realdays.gd").put_out(g.place, "xmas")
	var hear: GDScript = load("res://extras/overheard.gd")
	var more: Array = []
	for f: String in ["pk_words", "east_side", "last_street"]: more += load("res://extras/%s.gd" % f).OUT.keys()
	more += load("res://extras/lf_folk.gd").WHO.keys()
	for id: String in hear.ALL: for i in hear.ALL[id].goes.size(): more += hear.names(id, i)
	var noodle: GDScript = load("res://extras/noodle.gd")
	more += noodle.WALKERS.keys() + noodle.STANDERS.keys() + load("res://life.gd").WHO.keys()
	for f: String in ["shops", "eats", "services"]: # whoever works in them, and whoever else comes in
		var them: GDScript = load("res://extras/%s.gd" % f)
		for id: String in them.all():
			if f == "shops" and id not in them.inside() or f == "services" and them.never(id): continue
			var info: Dictionary = them.info(id)
			more += info.who if info.who is Array else [info.who]
			for q: Array in info.get("too", []): more.append(q[0])
	for q: Dictionary in load("res://extras/folk_homes.gd").WHO.values(): more.append(q.who)
	more += load("res://extras/east_side.gd").LOOKS.keys() + ["Lloyd"]
	var line: GDScript = load("res://extras/goings.gd")
	for i in int(line.ALL.line.crowd) * 3: plain.append(["", line.waiting(i)])
	for kind: String in ["car", "lf_pickup", "lf_van"]: # every car there could be on the road
		for c: String in load("res://extras/lf_traffic.gd").PAINT: kit.prop(kind, {"c": c}).free()
	kit.prop("lf_cream", {"c": "f4ece0"}).free()
	for who: String in more:
		var how: Dictionary = load("res://cast.gd").look(who)
		if not looks.has(str(how)): plain.append(["", how])
		looks[str(how)] = how
	for q: Array in kit.noting: plain.append([q[1], q[2]])
	print("AHEAD ", looks.size(), " people")
	FileAccess.open("res://ahead.dat", FileAccess.WRITE).store_var(plain)
	print("AHEAD ", plain.size(), " shapes, ", l.reduce(func(n: int, q: Array) -> int: return n + q[0], 0) / 1000, " ms")
	quit()


func _who(g: Control, looks: Dictionary) -> void:
	for n: Node in g.find_children("*", "Node3D", true, false):
		if "look" in n and "alien" in n and n != g.norb: looks[str(n.look)] = n.look

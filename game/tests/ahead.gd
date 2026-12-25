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
	var g: Control = load("res://game.gd").new() # and whoever's about in it
	root.add_child(g)
	await process_frame
	root.get_node("G").wipe()
	g.story.jump("after")
	await g.begin()
	await g.go("pudding", g.get_place("pudding").spots["porch"])
	var looks := {}
	for n: Node in g.find_children("*", "Node3D", true, false):
		if "look" in n and "alien" in n and n != g.norb: looks[str(n.look)] = n.look
	for k: String in looks: plain.append(["", looks[k]])
	print("AHEAD ", looks.size(), " people")
	FileAccess.open("res://ahead.dat", FileAccess.WRITE).store_var(plain)
	print("AHEAD ", plain.size(), " shapes, ", l.reduce(func(n: int, q: Array) -> int: return n + q[0], 0) / 1000, " ms")
	quit()

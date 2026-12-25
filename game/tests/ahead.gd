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
	FileAccess.open("res://ahead.dat", FileAccess.WRITE).store_var(plain)
	print("AHEAD ", plain.size(), " shapes, ", l.reduce(func(n: int, q: Array) -> int: return n + q[0], 0) / 1000, " ms")
	quit()

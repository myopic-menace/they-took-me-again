extends Node
## Somebody pressing anything at all, in each of the small games inside the cases (extras/turns.gd). For half a minute each, and three
## times over, it must never break, and whenever it's had enough, back has to lead out. Headless, --fixed-fps 30:
## res://tests/mash.tscn -- --part=0 to 3 does a quarter of it. --only=putt,growl does just those.

const KEYS := ["g_up", "g_down", "g_left", "g_right", "g_use", "g_use", "g_use", "g_next", "g_prev", "g_near", "g_farther", "g_run"]
var g: Game


func _ready() -> void:
	Controls.set_up()
	g = Game.new()
	add_child(g)
	for i in 10: await get_tree().process_frame
	for c in g.ui.over.get_children(): c.queue_free() # the title: a press between two small games would start a new one from it
	G.wipe()
	G.step_id = "after"
	G.chapter = 7
	G.flags["files"] = true
	var part := 0
	var only: Array = []
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--part="): part = int(a.get_slice("=", 1))
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
	await g.go("pudding", "porch", 0.0, true)
	g.ui.fade(0.0, 0.0)
	g.playing = true # or there's no pause page
	var l: Array = only if not only.is_empty() else Turns.SETS.keys()
	var bad := 0
	for i in l.size():
		if only.is_empty() and i % 4 != part: continue
		for n in 3:
			seed(n * 100 + i)
			if not await _mash(l[i], n): bad += 1
	print("MASHED" if bad == 0 else "MASH FAILED")
	get_tree().quit(0 if bad == 0 else 1)


## True if it was over by itself, or back got him out of it.
func _mash(key: String, n: int) -> bool:
	var m: Mini = load("res://extras/turns.gd").call("play", key)
	if m == null:
		print("MASH: nothing called " + key)
		return false
	var done := [false]
	var run := func() -> void:
		await g.play(m)
		done[0] = true
	run.call()
	var down := {}
	for f in 900:
		await get_tree().process_frame
		if done[0]:
			_up(down)
			print("%s %d: over after %d s" % [key, n, f / 30])
			return true
		if f % 4 == 0:
			var a: String = KEYS.pick_random()
			_press(a, not down.get(a, false))
			down[a] = not down.get(a, false)
	_up(down)
	var long := 90
	var trail := []
	for t in 12: # back opens the pause page, or shuts a page, and there may be a question about another go
		var menu := _menu()
		trail.append([menu.rows.map(func(q: Array) -> String: return q[0] if q[0] is String else "?") if menu else [], g.game_on != null and g.game_on.ended, get_tree().paused, g.ui.over.get_children().map(func(c: Node) -> String: return c.get_class() + str(c.get_script().get_global_name() if c.get_script() else ""))])
		if menu:
			var rows: Array = menu.rows.filter(func(q: Array) -> bool: return q.size() > 1 and q[1] is Callable)
			var skip := rows.filter(func(q: Array) -> bool: return q[0] is String and q[0] == "Skip this bit")
			if rows.is_empty(): break
			long = 90 if skip.is_empty() else 30 * 90 # he finishes it by himself, and that takes him a while
			(skip[0] if not skip.is_empty() else rows[0] if rows[0][0] is String and rows[0][0] == "Back to it" else rows[-1])[1].call() # it was over just as he paused: the last row there is to leave the game
		else:
			_press("g_back", true)
			await get_tree().process_frame
			_press("g_back", false)
		for f in long:
			await get_tree().process_frame
			if done[0]:
				print("%s %d: out" % [key, n])
				return true
			if _menu() and _menu() != menu: break
	print("MASH: no way out of %s, time %d" % [key, n + 1])
	for q: Array in trail: print("MASH: ", q)
	return false


func _menu() -> Mini.Menu:
	return g.ui.over.get_child(-1) as Mini.Menu if g.ui.over.get_child_count() > 0 else null


func _up(down: Dictionary) -> void:
	for a: String in down: if down[a]: _press(a, false)


func _press(a: String, down: bool) -> void:
	var e := InputEventAction.new()
	e.action = a
	e.pressed = down
	Input.parse_input_event(e)

extends Node
## Nothing from one game may turn up in another. godot --headless --fixed-fps 30 --path game res://tests/leaks.tscn
## The main game is carried on from a save, then a mode is played and left by way of the pause menu, then the main game again:
## the town, what's on the screen and the save itself have to be what they were. And the same for each mode, after the main game.
var g: Game
var bad := 0
const MODES := ["decaf", "claus"]
const TOWNS := ["pudding", "basement"]


func _ready() -> void:
	RealDays.now_ = "2026-03-03" # whatever day it really is: a holiday changes the town
	g = load("res://main.tscn").instantiate()
	add_child(g)
	await _secs(1.0)
	G.wipe()
	g.story.jump("after")
	G.flags["files"] = true
	G.flags["after_in"] = true
	G.place = "pudding"
	G.step_id = "after"
	G.save(true)
	var data := G.saved()
	var plain := await _main(data)
	var fresh := {} # each mode as it is with nothing before it
	for m: String in MODES:
		var was := FileAccess.get_file_as_string("user://save.json")
		_forget_all()
		fresh[m] = await _mode(m)
		if was == "" or FileAccess.get_file_as_string("user://save.json") != was: _no("%s changed the main save" % m)
		_same("the main game, after %s" % m, plain, await _main(data))
	for m: String in MODES: _same("%s, after the main game" % m, fresh[m], await _mode(m))
	for m: String in MODES:
		for n: String in MODES:
			if n == m: continue
			await _mode(n)
			_same("%s, after %s" % [m, n], fresh[m], await _mode(m))
	G.wipe() # and somebody else's game, not as far along
	g.story.jump("beds")
	G.save(true)
	var early := G.saved()
	_forget_all()
	var young := await _main(early)
	await _main(data)
	_same("an early game, after a late one", young, await _main(early))
	_same("a late game, after an early one", plain, await _main(data))
	print("LEAKS: none" if bad == 0 else "LEAKS FAILED: %d" % bad)
	Game.leave(0 if bad == 0 else 1)


func _no(why: String) -> void:
	bad += 1
	print("LEAKS FAILED: ", why)


func _secs(s: float) -> void: await get_tree().create_timer(s).timeout


func _forget_all() -> void:
	for p: Place in g.places.values():
		if p != g.place: p.queue_free()
	g.places = {g.place.key: g.place} if g.place else {}


## The saved game, carried on, looked at, and left for the title.
func _main(data: Dictionary) -> Dictionary:
	var f := FileAccess.open("user://save.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(data))
	f.close()
	seed(7)
	Overheard._look = 1e9 # the two on the sidewalk with a couch come and go by themselves
	g._continue()
	return await _look_and_leave(TOWNS)


func _mode(m: String) -> Dictionary:
	g.story.tell(m)
	G.wipe()
	if m == "decaf": G.looks["hard"] = "1"
	seed(7)
	g._from_title()
	var d := await _look_and_leave([])
	if Weather.force != "": _no("%s left its weather behind" % m)
	return d


func _look_and_leave(towns: Array) -> Dictionary:
	while not g.playing or g.story._busy_enter: await _press() # whoever's talking gets to the end of it
	await _secs(1.5)
	var d := {}
	for k: String in towns:
		if g.place.key != k: await g.go(k, g.story._door_of(k))
		d.merge(_print())
	if towns.is_empty(): d = _print()
	for i in 600:
		if g.busy == 0: break
		await _press()
	if g.busy > 0: _no("still busy in %s" % G.step_id)
	G.save(true)
	g.title()
	await _secs(0.5)
	d["on the title screen"] = _screen()
	return d


func _press() -> void:
	for down: bool in [true, false]:
		var e := InputEventAction.new()
		e.action = "g_use"
		e.pressed = down
		Input.parse_input_event(e)
		await _secs(0.07)


func _screen() -> Array:
	var l := g.ui.get_children().filter(func(c: Node) -> bool: return not c.is_queued_for_deletion() and c.get_script() != null).map(func(c: Node) -> String: return str(c.get_script().resource_path) + c.get_class())
	l.sort()
	return l


## Everything that's put down in a place, by name.
func _print() -> Dictionary:
	var p := g.place
	var k := p.key + ": "
	var ids := p.things.keys().filter(func(id: String) -> bool: return not id.begins_with("@"))
	ids.sort()
	var spots := p.spots.keys()
	spots.sort()
	var locks := p.doors.map(func(q: Dictionary) -> String: return "%s %s" % [q.id, q.lock])
	return {k + "things": ids, k + "spots": spots, k + "doors": locks, k + "on the screen": _screen(), k + "hour": [snappedf(g.hour, 0.5)], k + "rain": [g.weather.amount > 0.0], k + "how light": [p.tint, p.glow, p.snow]}


func _same(what: String, a: Dictionary, b: Dictionary) -> void:
	for k: String in a:
		var more: Array = b.get(k, []).filter(func(x: Variant) -> bool: return x not in a[k])
		var less: Array = a[k].filter(func(x: Variant) -> bool: return x not in b.get(k, []))
		if k.ends_with("things"): # what turns up by chance isn't a leak
			more = more.filter(_steady)
			less = less.filter(_steady)
		var n: int = b.get(k, []).size()
		if more.size() + less.size() > 0 or n != a[k].size() and not k.ends_with("things"): _no("%s, %s: too many %s, missing %s, %d and not %d" % [what, k, more, less, n, a[k].size()])


func _steady(_id: String) -> bool: return true

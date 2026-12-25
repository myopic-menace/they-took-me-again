extends Node
## Whoever and whatever a case wants, at every stop: is it still there when he's left the place and come back? A place is kept when he
## goes, with its things in it, but its people are put out again every time. Headless: res://tests/comeback.tscn -- --part=0 to 3

var g: Game


func _ready() -> void:
	Controls.set_up()
	g = Game.new()
	add_child(g)
	for i in 10: await get_tree().process_frame
	G.wipe()
	g.story.jump("after")
	g.story.now = g.story.steps[G.step]
	G.chapter = 7
	G.flags["files"] = true
	var part := 0
	for a in OS.get_cmdline_user_args(): if a.begins_with("--part="): part = int(a.get_slice("=", 1))
	await g.go("basement", "room", 0.0, true)
	g.ui.fade(0.0, 0.0)
	var bad := 0
	for i in Cases.LIST.size():
		var c: Dictionary = Cases.LIST[i]
		if i % 4 != part or c.id == "ch10": continue # that one's a whole chapter, and it puts everybody out itself
		for n: int in c.get("stops", []).size() + 1:
			var q: Dictionary = c.stops[n] if n < c.stops.size() else c
			if not q.has("at") or not q.has("place") or q.place is not String: continue
			G.cases[c.id] = n
			G.follow = c.id
			var seen: Array = []
			for k in 2:
				await g.go("basement", "room", 0.0, true)
				await g.go(q.place, get_spot(q.place), 0.0, true)
				for f in 40: await get_tree().process_frame
				seen.append(g.place.things.has(q.at))
			if seen != [true, true]:
				print("COMEBACK %s, stop %d, %s in %s: %s" % [c.id, n, q.at, q.place, "never there" if seen == [false, false] else "gone when he comes back" if seen[0] else "only the second time"])
				bad += 1
		G.cases[c.id] = -1
	print("COMEBACK FINE" if bad == 0 else "COMEBACK FAILED %d" % bad)
	get_tree().quit(0 if bad == 0 else 1)


func get_spot(place: String) -> String: return g.get_place(place).spots.keys()[0]

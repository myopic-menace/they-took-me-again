extends Control
## Ten hours outside, in a few different towns, a second at a time: how much of it is spent getting wet, that there's dry in
## between, and that every kind of weather still comes round. godot --headless --path game res://tests/skies.tscn
func _ready() -> void:
	var bad := 0
	var g := Game.new()
	add_child(g)
	await get_tree().process_frame
	var plan := Places.make("pudding")
	var spot: Variant = plan.spots.values()[0]
	plan.free()
	await g.go("pudding", spot, 0.0, true)
	g.set_process(false)
	var w := g.weather
	w.set_process(false)
	for town in [0, 1, 77, 4242, 90210, 654321]:
		G.wipe()
		G.place = "pudding"
		G.extra["newtown"] = {"seed": town}
		G.flags["files"] = true
		g.playing = true
		g.busy = 1 # he keeps it to himself
		g.story.now = {"id": "after"}
		var rains := 0.0
		var early := 0.0
		var longest := 0.0 # dry
		var dry := 0.0
		var run := 0.0
		var spells := {}
		var last := {}
		var gap := {}
		var was := ""
		G.seconds = 0.0
		while G.seconds < 36000.0:
			G.seconds += 1.0
			w._process(1.0)
			if w.kind != was and w.kind != "":
				spells[w.kind] = int(spells.get(w.kind, 0)) + 1
				gap[w.kind] = maxf(gap.get(w.kind, 0.0), G.seconds - last.get(w.kind, 0.0))
				last[w.kind] = G.seconds
			was = w.kind
			if w.kind in ["rain", "storm"]:
				rains += 1.0
				run += 1.0
				dry = 0.0
				if G.seconds <= 7200.0: early += 1.0
			else:
				dry += 1.0
				longest = maxf(longest, dry)
				run = 0.0
			if run > 330.0: bad += 1
		print("SKIES town %d: wet %.0f%% of ten hours, %.0f%% of the first two. %s. Longest dry spell %d min, longest wait %s min" % [town, rains / 360.0, early / 72.0, spells, longest / 60.0, gap.values().map(func(s: float) -> int: return int(s / 60.0))])
		if rains / 36000.0 > 0.1 or early / 7200.0 > 0.12 or spells.size() < 4: bad += 1
	print("SKIES OK" if bad == 0 else "SKIES FAILED: %d" % bad)
	get_tree().quit()

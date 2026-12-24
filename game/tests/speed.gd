extends SceneTree
## How long each part of a frame takes, in thousandths of a second. godot --headless --path game -s res://tests/speed.gd
func _init() -> void: go.call_deferred()
func go() -> void:
	await process_frame
	var G := root.get_node("G")
	var g: Control = load("res://game.gd").new()
	root.add_child(g)
	await process_frame
	G.wipe()
	g.story.jump("after")
	await g.begin()
	for k: String in ["pudding", "up_town", "farm", "mall", "home", "under", "lake", "fair"]:
		await g.go(k, g.get_place(k).spots.values()[0])
		g.ui.fade(0.0, 0.0)
		var sum := 0
		var worst := 0
		var tick := 0
		for i in 400:
			var t := Time.get_ticks_usec()
			g.life.tick(0.016)
			var one := Time.get_ticks_usec() - t
			sum += one
			worst = maxi(worst, one)
			t = Time.get_ticks_usec()
			g.place.tick(0.016, g.norb.position)
			tick += Time.get_ticks_usec() - t
			if i % 20 == 0: await process_frame
		print("%-8s passers-by %.2f, worst %.2f, the place itself %.2f" % [k, sum / 400000.0, worst / 1000.0, tick / 400000.0])
	quit()

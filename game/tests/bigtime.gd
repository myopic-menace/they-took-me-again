extends Node
## How long the whole town takes to build, and to look at. godot --headless --path game res://tests/bigtime.tscn
func _ready() -> void:
	var t := Time.get_ticks_usec()
	var p: Place = Places.make("pudding")
	add_child(p)
	print("make ", (Time.get_ticks_usec() - t) / 1000, " ms, ", p.w, "x", p.d)
	var t0 := Time.get_ticks_usec(); p._mark_paths(); print("marks ", (Time.get_ticks_usec() - t0) / 1000.0)
	await get_tree().process_frame
	var at := Vector3(56, 0, 60)
	p.enter(at)
	p.tick(1.0 / 60, at) # the first one gets the buildings round him ready
	var worst := 0; var sum := 0
	for i in 200:
		at.z -= 0.05
		t0 = Time.get_ticks_usec(); p.tick(1.0 / 60, at); var q := Time.get_ticks_usec() - t0
		worst = maxi(worst, q); sum += q
	print("tick ", sum / 200, " us, worst ", worst)
	print("mem ", OS.get_static_memory_usage() / 1048576, " MB")
	get_tree().quit()

extends Node
## Pictures of the four chases (extras/chase.gd): what starts each, the middle of it, and who's there at the end. And the flat tire, and Mom's shelf.
## Only pictures: whether they can be won is in the robots' --extra=sd_late, sd_curb, sd_steps and sd_left.
## godot res://tests/chases.tscn -- --out=/tmp/chases --only=late,curb


func _ready() -> void:
	Controls.set_up()
	var out := "/tmp/chases"
	var only: Array = ["late", "curb", "steps", "left", "flat", "shelf"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	if g._title: g._title.queue_free()
	G.wipe()
	G.step_id = "after"
	G.chapter = 9
	G.flags["files"] = true
	G.cases[Bike.CASE] = -1
	Settings.level = 1
	RenderingServer.render_loop_enabled = false
	var frames := func(n: int) -> void: for i in n: await get_tree().process_frame
	var snap := func(n: String, at: Variant = null, zoom := 6.0) -> void:
		if at != null:
			g.stage.focus = at
			g.stage.want_zoom = zoom
			g.stage.zoom = zoom
		RenderingServer.render_loop_enabled = true
		for i in 3: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s-%s.png" % [out, n])
		RenderingServer.render_loop_enabled = false
	await g.go("pudding", "porch", 45.0, true)
	g.ui.fade(0.0, 0.0)
	g.playing = true
	g.set_hour(11.0, true)
	G.hour = 11.0
	var p := g.place
	var by := func(at: Vector3, far := Vector3(1.3, 0, -1.3)) -> void:
		g.norb.position = p.nearest_free(at + far)
		await frames.call(10)
	var ride := func(at: Vector3) -> void:
		g.norb.position = p.nearest_free(at)
		Bike._put_at(p, g.norb.position, 0.0)
		Bike._show(p)
		Bike.get_on(g)
	if "late" in only:
		Sides.put("sd_late", Sides.WAITING)
		SdLate.people(p)
		await by.call(p.folk[SdLate.HIM].position)
		await snap.call("late0", g.norb.position)
		Sides.put("sd_late", Sides.ON)
		SdLate.sub()["quill"] = true
		Walks.let_go(p, SdLate.HIM)
		SdLate.people(p)
		await by.call(p.folk[SdLate.HIM].position, Vector3(4, 0, 4))
		SdLate.tick(g, 0.1)
		await frames.call(40)
		await snap.call("late1")
		await frames.call(60)
		await snap.call("late2")
		Chase._end()
	if "curb" in only:
		Sides.put("sd_curb", Sides.WAITING)
		SdCurb.people(p)
		await by.call(p.things[SdCurb.THING].at)
		await snap.call("curb0", g.norb.position, 5.0)
		Sides.put("sd_curb", Sides.ON)
		SdCurb.sub()["mom"] = true
		ride.call(Vector3(40, 0, 40))
		for i in 900:
			SdCurb.tick(g, 0.1)
			if SdCurb._car.has("n"): break
			await get_tree().process_frame
		if SdCurb._car.has("n"):
			g.norb.position = p.nearest_free(SdCurb._car.n.position + Vector3(3, 0, 6))
			await frames.call(20)
			await snap.call("curb1")
		Chase._end()
		Bike.get_off(g)
	if "steps" in only:
		Sides.put("sd_steps", Sides.WAITING)
		SdSteps.people(p)
		await by.call(p.things[SdSteps.THING].at)
		await snap.call("steps0", g.norb.position, 5.0)
		Sides.put("sd_steps", Sides.ON)
		SdSteps.people(p)
		await by.call(p.folk[SdSteps.HER].position, Vector3(3, 0, 3))
		SdSteps._after(g)
		await frames.call(30)
		await snap.call("steps1")
		Chase._end()
	if "left" in only:
		Sides.put("sd_left", Sides.WAITING)
		SdLeft.people(p)
		await by.call(p.things[SdLeft.MAT].at, Vector3(-1.2, 0, 1.2))
		await snap.call("left0", g.norb.position, 5.0)
		Sides.put("sd_left", Sides.ON)
		SdLeft.people(p)
		ride.call(p.things[SdLeft.CAR].node.position + Vector3(3, 0, 2))
		await frames.call(5)
		SdLeft.tick(g, 0.1)
		await frames.call(30)
		await snap.call("left1")
		Chase._end()
		Bike.get_off(g)
		SdLeft.sub().merge({"leg": 3, "there": true}, true)
		p.remove(SdLeft.CAR)
		SdLeft.people(p)
		await by.call(SdLeft.STOPS[2], Vector3(0.5, 0, 2.2))
		await snap.call("left2", g.norb.position, 5.0)
	if "flat" in only:
		Flat.box()["on"] = true
		await g.go("basement", "stairs", 45.0, true)
		g.ui.fade(0.0, 0.0)
		g.norb.position = g.place.nearest_free(Flat.AT + Vector3(0, 0, 1))
		await frames.call(10)
		await snap.call("flat0", g.norb.position, 4.0)
	if "shelf" in only: # all of them on it
		if g.place != p: await g.go("pudding", "porch", 45.0, true)
		g.ui.fade(0.0, 0.0)
		for id: String in MomShelf.THINGS: Sides.put(id, Sides.DONE)
		MomShelf.people(p)
		var at: Vector3 = p.things[MomShelf.ID].at
		g.norb.position = p.nearest_free(at + Vector3(0.9, 0, -1.3))
		await frames.call(10)
		await snap.call("shelf", at + Vector3(0, 0.6, 0), 2.2)
	get_tree().quit()

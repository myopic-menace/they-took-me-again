extends Control
## Pictures of what's changed on the way home, of what there is to stop for along the streets, and of anything else in town by its id.
## res://tests/wayside.tscn -- --window --out=/tmp/way [--only=home,stops] [--kinds=phone,boots] [--ids=nk_sign,gnome7] [--hour=15] [--zoom=6]
func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	var out := "/tmp/way"
	var only: Array = ["home", "stops"]
	var ids: Array = []
	var kinds: Array = []
	var hour := 15.0
	var zoom := 6.0
	var part := 0
	var parts := 1
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--ids="): ids = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--kinds="): kinds = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--hour="): hour = a.get_slice("=", 1).to_float()
		if a.begins_with("--part="): # 0/3 is the first of three
			part = a.get_slice("=", 1).get_slice("/", 0).to_int()
			parts = a.get_slice("/", 1).to_int()
		if a.begins_with("--zoom="): zoom = a.get_slice("=", 1).to_float()
	DirAccess.make_dir_recursive_absolute(out)
	G.chapter = 4
	G.step_id = "after"
	G.flags["files"] = true
	for i in 3: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	G.hour = hour
	await g.go("pudding", "porch", 45.0, true)
	var p := g.place
	if "home" in only:
		var had := {}
		for q: Array in WayHome.about(p):
			if had.has(q[2]) or not (kinds.is_empty() or q[2] in kinds): continue
			had[q[2]] = 1
			WayHome.sub("at")[q[0]] = q[2]
		WayHome.people(p)
		ids += WayHome.sub("at").keys()
	ids = ids.filter(func(id: String) -> bool: return ids.find(id) % parts == part)
	for id: String in ids:
		if not p.things.has(id):
			print("NOT THERE ", id)
			continue
		var at: Vector3 = p.things[id].at
		g.norb.position = p.nearest_free(at + Vector3(-1.7, 0, 1.3))
		await _take(g, "%s/%s.png" % [out, WayHome.sub("at").get(id, id)], at, hour, zoom)
	get_tree().quit()


func _take(g: Game, to: String, at: Vector3, hour: float, zoom: float) -> void:
	g.hour = hour
	g._light_to = hour
	g.stage.light(hour)
	g.lock()
	g.cam(at + Vector3(0, 0.4, 0), zoom)
	g.stage.focus = at + Vector3(0, 0.4, 0)
	g.stage.zoom = zoom
	for i in 14: await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(to)
	print("TAKEN ", to, " ", at.round())
	g.loose()

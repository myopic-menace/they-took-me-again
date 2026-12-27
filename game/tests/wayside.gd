extends Control
## Pictures of what's changed on the way home, of what there is to stop for along the streets, and of anything else in town by its id.
## res://tests/wayside.tscn -- --window --out=/tmp/way [--only=home,stops,drift] [--kinds=phone,boots] [--ids=nk_sign,gnome7] [--hour=15] [--zoom=6]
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
		for q: Array in WayHome.yards(p):
			if had.has(q[2]) or not (kinds.is_empty() or q[2] in kinds): continue
			had[q[2]] = 1
			WayHome.sub("at")[q[0]] = q[2]
		WayHome.people(p)
		ids += WayHome.sub("at").keys()
	ids = ids.filter(func(id: String) -> bool: return ids.find(id) % parts == part)
	if "stops" in only:
		var i := 0
		for id: String in Wayside.STOPS:
			if id not in Wayside.open(): Wayside.open().append(id)
			for n in 4: # as he finds it each time, and for good
				i += 1
				if i % parts != part: continue
				Wayside.sub("n")[id] = n
				Wayside.sub("at")[id] = -INF
				Wayside.sub("c")[id] = [n % 3, (n + 1) % 2]
				Wayside._put(p, id)
				var at: Vector3 = p.things[id].at
				g.norb.position = p.nearest_free(at + Vector3(-1.9, 0, 1.9 if id != "wy_garage" else 3.4))
				await _take(g, "%s/%s%d.png" % [out, id, n], at, hour, zoom)
		if part == 0:
			Wayside.people(p)
			for off in 2:
				if off: G.extra.wayside["rail"] = 1
				Wayside._rail(p)
				await _take(g, "%s/rail%d.png" % [out, off], p.things.wy_rail.at, hour, zoom)
			g.norb.position = p.nearest_free(p.things.wy_belt.at + Vector3(-1.5, 0, -1.5))
			await _take(g, out + "/belt.png", p.things.wy_belt.at, hour, zoom)
	if "drift" in only: # what goes by, before he's been: from fourteen metres down the street
		var j := 0
		for id: String in Wayside.TRAIL:
			j += 1
			if j % parts != part: continue
			if id not in Wayside.open(): Wayside.open().append(id)
			Wayside.people(p)
			var at: Vector3 = p.things[id].at
			var way := -1.0 if at.x > 200.0 or at.x < 0.0 and id == "wy_toast" else 1.0
			g.norb.position = p.nearest_free(at + Vector3(14.0 * way, 0, 11.0 if id == "wy_lids" else 4.0 if id == "wy_garage" else -2.5))
			g.loose()
			for i in 260: await get_tree().process_frame
			await _take(g, "%s/drift-%s.png" % [out, id], g.norb.position, hour, 9.0)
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

extends Control
## Pictures from inside, in the real game: does the weather stay out, and is the house what you see?
## res://tests/indoors.tscn -- --window --out=/tmp/in --shots=pudding/norb/14/rain:farm/barn/22/storm[:pudding/@31,37/14/fog]
## A house's name is the middle of its biggest room; house.2 is its third room; @x,z is that spot.

func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	var out := "/tmp/in"
	var shots: PackedStringArray = []
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--shots="): shots = a.get_slice("=", 1).split(":")
	G.chapter = 2 # nothing given away
	G.step_id = "after"
	G.flags["files"] = true
	for i in 3: await get_tree().process_frame
	g._title.queue_free()
	g._hover(Vector3.INF)
	g.playing = true
	for s in shots:
		var f := s.split("/")
		var p := g.get_place(f[0])
		var at := Vector3.ZERO
		if f[1].begins_with("@"): at = Vector3(f[1].substr(1).get_slice(",", 0).to_float(), 0, f[1].get_slice(",", 1).to_float())
		else:
			var l := p.rooms.filter(func(r: Dictionary) -> bool: return r.house == f[1].get_slice(".", 0))
			l.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return (a.rect as Rect2i).get_area() > (b.rect as Rect2i).get_area())
			var r := Rect2(l[int(f[1].get_slice(".", 1)) if "." in f[1] else 0].rect)
			at = Vector3(r.get_center().x, 0, r.get_center().y)
		Weather.force = f[3] if f[3] != "none" else ""
		G.hour = f[2].to_float()
		await g.go(f[0], at, 45.0, true)
		g.hour = G.hour; g._light_to = G.hour; g.stage.light(G.hour)
		g.weather.kind = Weather.force
		g.weather.amount = 0.97 if Weather.force != "" else 0.0
		g.weather._wet = 1.0 if Weather.force in ["rain", "storm"] else 0.0
		for i in 45:
			g.ui.black.color.a = 0.0
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_jpg("%s-%s.jpg" % [out, s.replace("/", "_").replace("@", "at")], 0.9)
	get_tree().quit()

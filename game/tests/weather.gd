extends Control
## Pictures of the weather, in the real game. res://tests/weather.tscn -- --window --out=/tmp/wx [--only=rain,fog]
func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	var out := "/tmp/wx"
	var only := ["rain", "storm", "fog", "nuggets"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
	G.chapter = 7
	G.step_id = "after"
	G.flags["files"] = true
	for i in 3: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	for kind: String in only:
		Weather.force = kind
		for q: Array in [["pudding", Vector3(31.0, 0, 37.4), 14.0], ["farm", Vector3(24, 0, 24), 15.0], ["pudding", Vector3(54.0, 0, 68.0), 19.2]]:
			G.hour = q[2]
			await g.go(q[0], q[1], 45.0, true)
			g.ui.black.color.a = 0.0
			g.hour = q[2]; g._light_to = q[2]; g.stage.light(q[2])
			g.weather.kind = ""
			g.weather.amount = 0.0
			await get_tree().process_frame
			await get_tree().process_frame
			g.weather.amount = 0.97
			g.weather._wet = 1.0
			for i in 26 if kind != "nuggets" else 90: await get_tree().process_frame
			g.ui.black.color.a = 0.0
			await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("%s-%s-%s-%d.png" % [out, kind, q[0], q[2]])
	get_tree().quit()

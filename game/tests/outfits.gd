extends Control
## Every outfit, in a place it belongs. xvfb-run -a godot --fixed-fps 60 --path game res://tests/outfits.tscn -- --window --out=/tmp/outfits [--only=hv,st] [--turn=45]
## Nothing's drawn between pictures (render_loop_enabled): that needs --fixed-fps.

const AT := {"now": ["pudding", "diner", 12.0], "hv": ["pudding", "stop", 11.0], "st": ["sh_row", "sh_gr_in", 11.0], "dl": ["pudding", "gnomes", 11.0], "tr": ["pudding", "square", 14.0], "gu": ["mall", "king", 11.0], "sc": ["sv_row", "sv_vt_in", 11.0],
	"bw": ["sh_row", "corn", 12.0], "tx": ["pudding", "library", 21.0]}


const SAYS := {"now": "I look like myself. That's the problem with it.", "hv": "I'm with the city. Which city? Yes.", "st": "Aisle four. It's always aisle four.", "dl": "Sign here. And here. That one's for the box.", "tr": "Is THAT the statue? It's shorter than the postcard.",
	"gu": "All clear. I've been around it twice.", "sc": "How are we feeling? Don't answer. I'm reading.", "bw": "Nobody's asked my name. They've all asked how many.", "tx": "Good evening. I believe the shrimp is expecting me."}


func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var out := "/tmp/outfits"
	var only: Array = AT.keys()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
	G.chapter = 4
	G.step_id = "after"
	G.flags["files"] = true
	for i in 4: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	DirAccess.make_dir_recursive_absolute(out)
	seed(4)
	for id: String in only:
		RenderingServer.render_loop_enabled = false
		G.hour = AT[id][2]
		await g.go(AT[id][0], AT[id][1], 45.0, true)
		g.set_hour(AT[id][2], true)
		var l: Dictionary = Cast.NORB.duplicate()
		g.norb.wear(l if id == "now" else Disguise.dressed(l, id))
		g.norb.turn(PI / 4, true)
		g.stage.want_zoom = 3.4
		g.stage.zoom = 3.4
		g.ui.visible = false
		for i in 50:
			g.stage.want_zoom = 3.4
			await get_tree().process_frame
		RenderingServer.render_loop_enabled = true
		for i in 5: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, id])
		RenderingServer.render_loop_enabled = false
		g.ui.visible = true
		g.ui.say("Norb", SAYS[id])
		g.ui.finish_line()
		for i in 20: await get_tree().process_frame
		RenderingServer.render_loop_enabled = true
		for i in 6: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s/%s-says.png" % [out, id])
		g.ui.hush() if g.ui.has_method("hush") else g.hush()
	get_tree().quit()

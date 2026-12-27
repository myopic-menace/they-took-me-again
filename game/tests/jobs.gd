extends Control
## The places he goes in disguise, with him in them. xvfb-run -a godot --fixed-fps 60 --path game res://tests/jobs.tscn -- --window --out=/tmp/jobs [--only=sd_apron,sd_guard] [--zoom=9]
## Nothing's drawn between pictures (render_loop_enabled): that needs --fixed-fps. A file with const SHOTS := [[place, spot or Vector3, "say who/what", state]] in it gets more.
func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var out := "/tmp/jobs"
	var only := []
	var zoom := 9.0
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--zoom="): zoom = float(a.get_slice("=", 1))
	G.chapter = 6
	G.step_id = "after"
	G.flags["files"] = true
	for i in 4: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	DirAccess.make_dir_recursive_absolute(out)
	for f: GDScript in Undercover._files():
		if not only.is_empty() and f.SIDE.id not in only: continue
		var shots: Array = f.call("shots") if Sides.has(f, "shots") else [[f.JOB.key, "in", {}]]
		for i in shots.size():
			RenderingServer.render_loop_enabled = false
			G.extra.erase("sides")
			Sides.put(f.SIDE.id, Sides.ON)
			Sides.sub(f.SIDE.id).merge(shots[i][2], true)
			g.set_hour(shots[i][3] if shots[i].size() > 3 else 14.0, true)
			Disguise.give(g, f.JOB.fit, true)
			await g.go(shots[i][0], shots[i][1], 180.0, true)
			Disguise.put_on(g, f.JOB.fit)
			for k in 60:
				g.stage.want_zoom = zoom
				await get_tree().process_frame
			g.stage.zoom = zoom
			RenderingServer.render_loop_enabled = true
			for k in 5: await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("%s/%s-%d.png" % [out, f.SIDE.id, i])
	get_tree().quit()

extends Node
## Every hat, on his head. res://tests/hats.tscn -- --window --out=/tmp/hats.png
func _ready() -> void:
	Controls.set_up()
	var st := Stage.new()
	add_child(st)
	var p := Places.make("mall")
	st.show_place(p)
	var at := Vector3.ZERO
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--at="): at = Vector3(a.get_slice("=", 1).get_slice(",", 0).to_float(), 0, a.get_slice(",", 1).to_float())
	var i := 0
	for h: Array in Loot.HATS:
		var w := p.person("n%d" % i, at.x + (i % 6) * 1.25 - (i / 6) * 1.1, at.z - (i % 6) * 1.25 - (i / 6) * 1.1 + 2.0, 45)
		var l: Dictionary = Cast.NORB.duplicate()
		l.hat = h[0]
		w.wear(l)
		i += 1
	var mid := at + Vector3(2.0, 0, -2.0)
	p.enter(mid)
	p.tick(0.1, mid)
	p.reveal()
	st.light(13.0)
	RenderingServer.global_shader_parameter_set("player_at", mid)
	st.want_zoom = 6.5; st.zoom = 6.5; st.focus = mid + Vector3(0, 0.9, 0)
	for k in 4: await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("/tmp/hats.png")
	get_tree().quit()

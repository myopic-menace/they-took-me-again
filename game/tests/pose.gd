extends Node
## Poses for the Steam pictures. godot --rendering-driver vulkan res://tests/pose.tscn -- --out=FOLDER [--only=cover]
## Then: python art/src/steam_art.py FOLDER

const SHOTS := {
	# size, metres from top to bottom, where to look, where he floats
	"cover": [Vector2i(600, 900), 12.2, Vector3(12.4, 2.9, 37.4)],
	"header": [Vector2i(920, 430), 9.6, Vector3(9.4, 4.4, 40.6)],
	"hero": [Vector2i(1920, 620), 11.0, Vector3(13.6, 4.4, 36.0)],
	"icon": [Vector2i(256, 256), 1.5, Vector3(12.4, 3.6, 37.4)]}


func _ready() -> void:
	Controls.set_up()
	var out := ""
	var only := ""
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = a.get_slice("=", 1)
	var g := Game.new()
	add_child(g)
	await get_tree().process_frame
	g.playing = false
	for c in g.ui.get_parent().get_children():
		if c is CanvasLayer or c == g.ui:
			c.visible = false
	g.ui.visible = false
	var p := g.place
	var norb := p.person("Norb", 12.4, 37.4, 45)
	norb.wear(Game.norb_look())
	norb.position.y = 2.1
	norb.pose = "panic"
	g._hover(Vector3(12.4, 8.2, 37.4))
	g.beam(Vector3(12.4, 0, 37.4))
	g._saucer.scale = Vector3.ONE * 0.72
	g._saucer.position.y = 7.0
	g._beam.material_override.albedo_color.a = 0.2
	g._beam.scale.y = 0.78
	g._beam.position.y = 3.27
	p.enter(Vector3(12.4, 0, 37.4))
	p.tick(0.1, Vector3(12.4, 0, 37.4))
	p.reveal()
	RenderingServer.global_shader_parameter_set("player_at", Vector3(12.4, 0, 37.4))
	RenderingServer.global_shader_parameter_set("peek", 1.0)
	RenderingServer.render_loop_enabled = false
	for n: String in SHOTS:
		if only != "" and n != only:
			continue
		get_tree().root.size = SHOTS[n][0]
		for i in 3: await get_tree().process_frame
		g.size = get_viewport().get_visible_rect().size
		g.stage.want_zoom = SHOTS[n][1]
		g.stage.zoom = SHOTS[n][1]
		g.stage.focus = SHOTS[n][2]
		g._beam.visible = n != "icon"
		g.stage.light(22.5)
		RenderingServer.render_loop_enabled = true
		for i in 4: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, n])
		RenderingServer.render_loop_enabled = false
		print("POSE ", n)
	get_tree().quit()

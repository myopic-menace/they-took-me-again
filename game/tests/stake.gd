extends Node
## Pictures of the stakeouts, three to each. res://tests/stake.tscn -- --window --from=after --out=/tmp/so [--only=wanda,gus]
func _ready() -> void:
	Controls.set_up()
	var out := "/tmp/so"
	var only: PackedStringArray = []
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = a.get_slice("=", 1).split(",")
	var g := Game.new()
	add_child(g)
	g.set_anchors_preset(Control.PRESET_TOP_LEFT)
	g.size = Vector2(1280, 800)
	G.flags["after_in"] = true # no title card
	G.flags["files"] = true
	for i in 20: await get_tree().process_frame
	while g.busy > 0 or g.place == null: await get_tree().process_frame
	for q: Dictionary in Stakeout.LIST: G.looked["so_" + q.id] = 1
	for q: Dictionary in Stakeout.LIST:
		if not only.is_empty() and q.id not in only: continue
		await g.go(q.place, Vector3(q.chair[0], 0, q.chair[1]), 45.0, true)
		g.ui.fade(0.0, 0.0)
		await get_tree().create_timer(0.6).timeout
		await shot("%s-%s-0.png" % [out, q.id])
		g.story.use("so_" + q.id)
		var m: Stakeout = null
		while m == null:
			await get_tree().process_frame
			g.ui.advanced.emit()
			for c in g.ui.over.get_children():
				if c is Stakeout: m = c
		for k in 2:
			while m.noted.size() < [2, 5][k]:
				m.eyes = 1.0
				m.clock = minf(m.clock, 0.9)
				await get_tree().process_frame
			await get_tree().create_timer(1.0).timeout
			await shot("%s-%s-%d.png" % [out, q.id, k + 1])
		m.end(1.0)
		for i in 400: # and out the other side
			await get_tree().process_frame
			g.ui.finish_line()
			g.ui.advanced.emit()
			if g.ui._asking: g.ui._pick(0)
			if g.busy == 0: break
	Game.leave()


func shot(to: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(to)
	print("SHOT ", to)

extends Control
## Pictures of the places in extras/wv_*.gd and what there is to do in them:
## xvfb-run godot --path game --fixed-fps 60 --rendering-driver opengl3 --rendering-method gl_compatibility res://tests/visits.tscn -- --window --out=/tmp/wv [--only=cards,arcade] [--large] [--pad]


func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var out := "/tmp/wv"
	var only: Array = []
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
	Controls.pad = "--pad" in OS.get_cmdline_user_args()
	Settings.large = "--large" in OS.get_cmdline_user_args()
	G.chapter = 4
	G.step_id = "after"
	G.flags["files"] = true
	for i in 4: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	DirAccess.make_dir_recursive_absolute(out)
	seed(4)
	# Drawing is off while it waits. That needs --fixed-fps 60 on the command line, and must go if the game ever gets GPU particles.
	RenderingServer.render_loop_enabled = false
	for q: Array in shots():
		if not only.is_empty() and q[0].get_slice("-", 0) not in only: continue
		if q[1] != "":
			await g.go("pudding", q[1], 200.0, true)
			g.set_hour(11.5, true)
			Extras.people(g.place)
			for i in 30: await get_tree().process_frame
		var m: Mini = q[2].call(g) if q.size() > 2 else null
		if m:
			g.ui.over.add_child(m)
			for i in 40: await get_tree().process_frame
			if q.size() > 3: q[3].call(m)
			for i in 12: await get_tree().process_frame
		RenderingServer.render_loop_enabled = true
		for i in 5: await RenderingServer.frame_post_draw
		RenderingServer.render_loop_enabled = false
		get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, q[0]])
		if m: m.queue_free()
	get_tree().quit()


func shots() -> Array:
	return [
		["cards-room", "cv_old_in"],
		["cards-pick", "", func(_g: Game) -> Mini: return WvCards.Cheat.new(), func(m: Mini) -> void:
			m.pile = [2, 4]
			m.last = 4
			m.who = 0
			m.state = 0],
		["cards-lie", "", func(_g: Game) -> Mini: return WvCards.Cheat.new(), func(m: Mini) -> void:
			m.last = 5
			m.who = 1
			m.hands[1] = [2, 3, 7]
			m._lay(0)
			m.caller = -1
			m.long = 9.0
			m.wait = 8.0
			m.tell[1] = 1.0],
		["cards-look", "", func(_g: Game) -> Mini: return WvCards.Cheat.new(), func(m: Mini) -> void:
			m.last = 5
			m.who = 2
			m.hands[2] = [2, 3, 7]
			m._lay(0)
			m.caller = -1
			m.long = 9.0
			m.wait = 8.0
			m.tell[2] = 1.0],
		["cards-over", "", func(_g: Game) -> Mini: return WvCards.Cheat.new(), func(m: Mini) -> void:
			m.last = 5
			m.who = 2
			m.hands[2] = [2, 3, 7]
			m._lay(0)
			m.call_it(0)],
		["arcade-board", "", func(_g: Game) -> Mini:
			Extras.box("wv_arcade").merge({"at": 5, "best": 4400, "said": ["U 2"]}, true)
			return WvArcade.Board.new({"score": 4400, "best": true}), func(m: Mini) -> void: m.t = 3.0],
	]

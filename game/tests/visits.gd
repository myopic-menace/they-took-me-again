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
			await g.go("pudding", g.get_place("pudding").things[q[1]].at + Vector3(0, 0, 1.2) if g.get_place("pudding").things.has(q[1]) else q[1], 200.0, true)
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
		["bus-yard", "cv_bus_in"],
		["bus-door", "wv_bus"],
		["bus-lean", "", func(_g: Game) -> Mini: return WvRoute.Drive.new({"run": 0}), func(m: Mini) -> void:
			m._next()
			m.life = 0.9
			m.lean = 0.9
			m.good = 3],
		["bus-hand", "", func(_g: Game) -> Mini: return WvRoute.Drive.new({"run": 0}), func(m: Mini) -> void:
			m.at_ = 1
			m._next()
			m.life = 0.9
			m.hand = 1.0],
		["bus-gone", "", func(_g: Game) -> Mini: return WvRoute.Drive.new({"run": 2}), func(m: Mini) -> void:
			m.at_ = 6
			m._next()
			m.answer(1)],
		["kayak-room", "cv_rec_in"],
		["kayak-floor", "", func(_g: Game) -> Mini: return WvKayak.River.new({"river": 0})],
		["kayak-river", "", func(_g: Game) -> Mini: return WvKayak.River.new({"river": 1}), func(m: Mini) -> void:
			m.at = Vector2(m.mid(1200.0), 1200.0)
			m.paddle(-1)],
		["kayak-falls", "", func(_g: Game) -> Mini: return WvKayak.River.new({"river": 2}), func(m: Mini) -> void:
			m.at = Vector2(m.mid(3100.0), 3100.0)],
		["ward-room", "cv_hosp_in"],
		["ward-ask", "", func(_g: Game) -> Mini: return WvWard.Desk.new({"out": {"pay": 0, "good": 0, "done": 0, "met": []}}), func(m: Mini) -> void:
			m.line_[0] = 1],
		["ward-coat", "", func(_g: Game) -> Mini: return WvWard.Desk.new({"out": {"pay": 0, "good": 0, "done": 0, "met": []}}), func(m: Mini) -> void:
			m.line_[0] = 20],
		["ward-after", "", func(_g: Game) -> Mini: return WvWard.Desk.new({"out": {"pay": 0, "good": 0, "done": 0, "met": []}}), func(m: Mini) -> void:
			m.line_[0] = 18
			m.choose()],
		["lanes-lean", "", func(_g: Game) -> Mini: return WvLanes.Lane.new({"lane": 1, "title": "LANE 10", "who": "HOUSE"})],
		["lanes-cat", "", func(_g: Game) -> Mini: return WvLanes.Lane.new({"lane": 2, "title": "LANE 11", "who": "HOUSE"}), func(m: Mini) -> void: m.batted = 0.9],
		["lanes-dark", "", func(_g: Game) -> Mini: return WvLanes.Lane.new({"lane": 3, "title": "LANE 12", "who": "HOUSE"})],
		["socks-one", "", func(_g: Game) -> Mini: return WvSocks.Board.new({"hard": 0}), func(m: Mini) -> void: m.pick(4)],
		["socks-hard", "", func(_g: Game) -> Mini: return WvSocks.Board.new({"hard": 3}), func(m: Mini) -> void:
			m.pick(m.socks.find(m.socks[0]))
			m.pick(5 if m.socks[0] != m.socks[5] else 6)],
	]

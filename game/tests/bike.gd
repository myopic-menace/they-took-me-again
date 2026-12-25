extends Node
## Pictures of the bicycle: him on it from eight sides, parked, where the parts are, and putting it together. Only pictures: how
## it rides is in hands.gd, and in the robot's --extra=bike.
## godot res://tests/bike.tscn -- --out=/tmp/bike --only=ride,fix


func _ready() -> void:
	Controls.set_up()
	var out := "/tmp/bike"
	var only: Array = ["ride", "stand", "parked", "parts", "fix", "shop", "town", "night"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	if g._title: g._title.queue_free()
	G.wipe()
	G.step_id = "after"
	G.chapter = 7
	G.flags["files"] = true
	Settings.level = 1
	RenderingServer.render_loop_enabled = false
	var snap := func(n: String) -> void:
		RenderingServer.render_loop_enabled = true
		for i in 2: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s-%s.png" % [out, n])
		RenderingServer.render_loop_enabled = false
	var frames := func(n: int) -> void: for i in n: await get_tree().process_frame
	await g.go("pudding", "porch", 45.0, true)
	g.ui.fade(0.0, 0.0)
	g.playing = true
	g.set_hour(13.0, true)
	var p := g.place
	if "parts" in only:
		for gone in 2:
			if gone: G.cases[Bike.CASE] = -1
			Bike._lay(p)
			for id: String in ["bi_hedge", "bi_wheel", "bi_chain", "bi_seat"]:
				var at: Vector3 = p.things[id].at
				g.norb.position = p.nearest_free(at + Vector3(0.9, 0, 0.9))
				g.stage.focus = at
				g.stage.want_zoom = 5.0
				g.stage.zoom = 5.0
				await frames.call(12)
				await snap.call("%s%d" % [id, gone])
	G.cases[Bike.CASE] = -1
	Bike._lay(p)
	Bike.tick(g, 0.0)
	var open := p.nearest_free(Vector3(40.0, 0, 40.0))
	var ready_ := func(at: Vector3) -> void:
		g.norb.position = at
		Bike._put_at(p, at, 0.0)
		Bike._show(p)
		Bike.get_on(g)
		if Bike.on and not Bike._chip: Bike._hop_in(g)
	if "ride" in only or "stand" in only:
		ready_.call(open)
		Bike.own().merge({"bi_stream": true, "bi_lamp": true, "bi_cards": true, "bi_horn": true})
		for w: String in ["ride", "stand"]:
			if w not in only: continue
			for i in 4:
				g.norb.position = open
				Bike.head = [0.8, 2.3, 3.9, 5.5][i]
				Bike.speed = 6.0
				Bike.pushed = Vector2(sin(Bike.head) - cos(Bike.head), sin(Bike.head) + cos(Bike.head)).normalized()
				for k in 24: # on the spot
					Bike.ride(g, 1.0 / 60.0, w == "stand")
					g.norb.position = open
					g.norb._process(1.0 / 60.0)
				g.norb.crank = i * 0.9
				p.enter(open)
				p.reveal()
				g.playing = false
				for b in g.ui.toasts.get_children(): b.queue_free()
				g.stage.focus = open + Vector3(0, 0.9, 0)
				g.stage.want_zoom = 3.4
				g.stage.zoom = 3.4
				await frames.call(4)
				await snap.call("%s%d" % [w, i])
				g.playing = true
		Bike.pushed = Vector2.ZERO
	if "parked" in only:
		if not Bike.on: ready_.call(open)
		Bike.get_off(g)
		g.stage.want_zoom = 4.0
		g.stage.zoom = 4.0
		await frames.call(40)
		await snap.call("parked")
	if "town" in only or "night" in only:
		for w: String in ["town", "night"]:
			if w not in only: continue
			g.set_hour(13.0 if w == "town" else 22.0, true)
			ready_.call(p.nearest_free(Vector3(20.0, 0, 40.0)))
			g.stage.want_zoom = g._closeness()
			Bike.pushed = Vector2(0.707, -0.707)
			await frames.call(150)
			await snap.call(w)
			Bike.pushed = Vector2.ZERO
			Bike.get_off(g)
	g.set_hour(13.0, true)
	if "shop" in only:
		Purse.earn(g, 40)
		Bike._shop(g.story)
		await frames.call(8)
		await snap.call("shop")
		g.ui.over.get_child(-1).end(-1.0)
		await frames.call(8)
	if "fix" in only:
		var m := Bike.Fix.new()
		g.play(m)
		await frames.call(60)
		m.hand = Vector2(-60, 20)
		m.at.wheel = m.hand
		m.holding = "wheel"
		await frames.call(3)
		await snap.call("fix0")
		for k: String in m.PARTS: if not m.fitted.has(k): m.slot(k)
		m.wound = 1.6
		await frames.call(3)
		await snap.call("fix1")
		m.wind(3.0)
		m.air = 0.6
		m.up = true
		m.press = 1.0
		await frames.call(3)
		await snap.call("fix2")
	get_tree().quit()

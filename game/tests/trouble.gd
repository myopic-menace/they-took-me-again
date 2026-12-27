extends Control
## The troubles in the street, in the real game. Pictures: res://tests/trouble.tscn -- --window --out=/tmp/tb [--only=goose,cow] [--at=farm] (--only=visitor is the one indoors)
## Or somebody quite ordinary has a go at each of them, and says how often it works: headless, -- --play [--level=0..2]
func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	var out := "/tmp/tb"
	var only := ["goose", "roll", "paper", "duchess", "power", "cow", "row", "chicks"]
	var play := false
	var at := "pudding"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a == "--play": play = true
		if a.begins_with("--at="): at = a.get_slice("=", 1)
		if a.begins_with("--level="): Settings.level = int(a.get_slice("=", 1))
	G.chapter = 4
	G.step_id = "after"
	G.flags["files"] = true
	for i in 3: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	Pace.sub("on")["trouble"] = 1
	Pace.sub("on")["astir"] = 1
	for kind: String in only:
		var hour := 21.5 if kind == "power" else 15.0
		G.hour = hour
		if kind == "visitor":
			await _visitor(g, out)
			continue
		if at == "pudding": await g.go("pudding", Vector3(60.0, 0, 37.2), 45.0, true)
		else: await g.go(at, "arrive" if at == "farm" else "road" if at == "east" else "bus", 45.0, true)
		g.hour = hour
		g._light_to = hour
		g.stage.light(hour)
		if play:
			var won := 0
			var secs := 0.0
			for n in 20:
				Trouble.box().clear()
				g.norb.position = g.place.nearest_free(Vector3(randf_range(20, 100), 0, [37.2, 43.6, 64.6].pick_random()))
				Trouble.start(g, kind)
				if Trouble.ev.is_empty(): continue
				var was := Trouble.num("n")
				var t := 0.0
				var road := PackedVector3Array()
				while not Trouble.ev.is_empty() and t < 200.0: # he runs at it, and has to stop for breath
					t += 0.033
					var ev := Trouble.ev
					var to := g.norb.position
					if t > 1.5: # it takes him a moment
						match kind:
							"goose": to = ev.b.n.position
							"roll": to = Vector3(ev.n.position.x + ev.way * 2.5, 0, ev.n.position.z)
							"paper":
								var best := 99.0
								for q: Node3D in ev.sheets:
									if q.position.distance_to(g.norb.position) < best:
										best = q.position.distance_to(g.norb.position)
										to = q.position
							"chicks":
								var best := 99.0
								for q: Dictionary in ev.birds:
									if q.n.position.distance_to(g.norb.position) < best:
										best = q.n.position.distance_to(g.norb.position)
										to = q.n.position
							"cow":
								if not ev.with:
									to = ev.n.position
									if g.norb.position.distance_to(to) < 1.8:
										await Trouble.use(g.story, Trouble.COW)
										road = g.place.path(g.norb.position, Trouble.HOME)
								elif not road.is_empty():
									to = road[0]
									if (to - g.norb.position).length() < 0.5: road.remove_at(0)
							"duchess": to = ev.dog + Vector3(sin(t * 0.7), 0, cos(t * 0.9)) * 2.0
					var d := (to - g.norb.position) * Vector3(1, 0, 1)
					g.norb.position = g.place.slide(g.norb.position, d.limit_length((4.5 if fmod(t, 9.0) < 5.0 else 2.55) * 0.033))
					Trouble._go(g, 0.033)
				won += int(Trouble.num("n") > was)
				secs += t
			print("%s: %d of 20, %.0f seconds each" % [kind, won, secs / 20.0])
			continue
		if kind == "row":
			Astir._list("rows").clear()
			Astir._list("rows").append({"id": "dish", "a": "Wanda", "b": "Dot", "why": "n", "age": 0, "at": 4, "heard": true})
		Trouble.start(g, kind)
		if kind == "row": g.norb.position = g.place.folk["Wanda"].position + Vector3(1, 0, 3.4)
		if kind == "power": g.norb.position = g.place.things["tb_fuse"].at + Vector3(0.6, 0, 1.6)
		for i in 45 if kind != "roll" else 62:
			await get_tree().process_frame
			if not Trouble.ev.is_empty(): Trouble._go(g, 0.033)
		g.ui.black.color.a = 0.0
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s-%s-%s.png" % [out, at, kind])
	get_tree().quit()


## Somebody small, looking at the first two things on his tour, and what he leaves behind.
func _visitor(g: Game, out: String) -> void:
	SmallGuest.box()["rocks"] = 5
	await g.go("basement", "room", 45.0, true)
	SmallGuest.start(g)
	var n := 0
	for i in 3000:
		await get_tree().process_frame
		if SmallGuest.now.is_empty() or n > 2: return
		SmallGuest._go(g, 0.02)
		if SmallGuest.wants("@" + SmallGuest.KID):
			SmallGuest.now.said = true
			for k in 12: await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("%s-visitor-%d.png" % [out, n])
			n += 1

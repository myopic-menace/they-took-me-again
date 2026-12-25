extends Node
## Pictures of the map and The Files: xvfb-run -a -s "-screen 0 1280x800x24" godot --rendering-driver opengl3 --fixed-fps 60 --path game res://tests/mapshots.tscn -- --window --out=/tmp/maps
var g: Game
var out := "/tmp/maps"

func _ready() -> void:
	RenderingServer.render_loop_enabled = false # only what's photographed is drawn. It needs --fixed-fps
	Controls.set_up()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	DirAccess.make_dir_recursive_absolute(out)
	G.path = "user://maps.json"
	g = Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await wait(5)
	for c in g.ui.over.get_children(): c.queue_free()
	G.wipe()
	g.story.jump("sheriff")
	G.flags["files"] = true
	G.place = "pudding"
	g.begin()
	await wait(90)
	Controls.pad = true
	for k: String in ["up", "down", "busstop", "farmsign", "up_way", "bk_way", "lanepad", "duckpond", "statue"]: print("AT ", k, " ", g.story.target(k), " ", Atlas.whereabouts(k, "pudding"))
	await page(Atlas.new(), "a_near")
	var m := Atlas.new()
	await page(m, "a_all", func() -> void: m.page = 2)
	G.cases["pie"] = -1
	G.cases["tenders"] = 1
	Track.pick("tenders")
	m = Atlas.new()
	await page(m, "a_next", func() -> void: m._look_at(1))
	m = Atlas.new()
	await page(m, "a_next3", func() -> void: m._look_at(3))
	await page(Cases.Files.new(), "f_case")
	Track.pick(Track.STORY)
	await page(Cases.Files.new(), "f_story")
	await page(Atlas.new({"show": "crunch"}), "f_onto")
	g.norb.position = Vector3(200, 0, 100)
	g.norb.turn(PI, true)
	Track.pick("tenders")
	await wait(30)
	await page(Atlas.new(), "b_downtown")
	m = Atlas.new()
	await page(m, "b_all", func() -> void: m.page = 2)
	g.norb.position = Vector3(-100, 0, 60)
	await wait(30)
	await page(Atlas.new(), "c_west")
	Settings.large = true
	Kit.grow_text(true)
	await page(Atlas.new(), "l_near")
	await page(Cases.Files.new(), "l_files")
	Settings.large = false
	Kit.grow_text(false)
	Controls.pad = false
	m = Atlas.new()
	await page(m, "k_near", func() -> void: m._look_at(1))
	Controls.pad = true
	for p: Array in Atlas.WORLD: G.flags["been_" + p[0]] = true
	g.errand = ["lake", "thedon", "The Don"]
	await page(Atlas.new(), "e_near")
	m = Atlas.new()
	await page(m, "e_world", func() -> void: m.page = 1)
	g.errand = []
	await g.go("basement", "up")
	g.ui.fade(0.0, 0.0)
	await wait(30)
	while g.ui.talk.visible:
		g.ui.advanced.emit()
		await wait(10)
	await page(Atlas.new(), "d_basement")
	await page(Cases.Files.new(), "d_files")
	await g.go("pudding", "busstop")
	g.ui.fade(0.0, 0.0)
	await wait(60)
	Extras.box("sides")["at"] = {"sd_ducks": Sides.ON}
	Track.pick("sd_ducks")
	await wait(30)
	await page(Atlas.new(), "s_side")
	Extras.box("sides")["at"] = {"sd_echo": Sides.ON, "sd_hydrants": Sides.ON, "sd_lodge": Sides.ON} # and the three that open on what he's drawn
	Extras.box("sides")["sd_echo"] = {"s": 7}
	Extras.box("sides")["sd_hydrants"] = {"f": {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1, "5": 1}}
	var studs := {}
	for i in SdLodge.STUDS.size(): studs[str(i)] = 1
	Extras.box("sides")["sd_lodge"] = {"st": studs}
	for id: String in ["sd_echo", "sd_hydrants", "sd_lodge"]:
		Track.pick(id)
		await page(Atlas.new(), "s_" + id)
	Track.pick("sd_echo")
	m = Atlas.new()
	await page(m, "s_moved", func() -> void: m.look = Vector2(90, 0))
	Track.pick(Track.STORY)
	Extras.box("sides").erase("at")
	g.story.jump("after")
	for c: Dictionary in Cases.LIST: G.cases[c.id] = 0
	G.cases["loaf"] = 2
	Track.pick("loaf")
	g.norb.position = Vector3(18, 0, 31)
	await wait(30)
	print("AMISS ", g.story.case_id(), " ", Cases.next("loaf"))
	await page(Atlas.new(), "s_amiss")
	await page(Cases.Files.new(), "s_files")
	Track.pick(Track.STORY)
	await page(Dossier.Page.new(), "s_dossier", func() -> void: g.ui.over.get_child(-1).at_ = maxi(0, g.ui.over.get_child(-1).who.find("Plorb")))
	for k: String in ["east", "mall", "farm"]:
		await g.go(k, "in" if k == "zzz" else ("busback" if k == "east" else "mallbus" if k == "mall" else "townsign"))
		g.ui.fade(0.0, 0.0)
		await wait(60)
		await page(Atlas.new(), "p_" + k)
	g.pause()
	RenderingServer.render_loop_enabled = true
	await wait(6)
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(out + "/p_pause.png")
	Game.leave()

func wait(n: int) -> void:
	for i in n: await get_tree().process_frame

func page(m: Mini, name_: String, then := Callable()) -> void:
	g.ui.over.add_child(m)
	await wait(4)
	if then.is_valid(): then.call()
	await wait(4)
	RenderingServer.render_loop_enabled = true
	await wait(4)
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, name_])
	RenderingServer.render_loop_enabled = false
	m.queue_free()
	await wait(2)

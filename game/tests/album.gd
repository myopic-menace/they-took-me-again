extends Node
## Mom's album, with pictures taken from the real town. godot --rendering-driver vulkan res://tests/album.tscn -- --window --out=/tmp/album
## --looks=black,scrap,sleeve does the pages in each of those, --all every page there is, --large with large text.
var g: Game
var out := "/tmp/album"


func shot(n: String) -> void:
	for i in 3: await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, n])


## Him, and somebody, somewhere, and the picture of it.
func take(id: String, place: String, at: Vector3, who: String, there: Vector3, hour: float, pose := "stand", tall := 0.0) -> void:
	await g.go(place, at, 45.0, true)
	g.set_hour(hour, true)
	g.ui.fade(0.0, 0.0)
	var p: Person = null
	if who != "":
		p = g.place.person(who, there.x, there.z, 0)
		p.pose = "stand"
		g.face(p, g.norb)
		g.face(g.norb, p)
	g.norb.pose = pose
	g.stage.focus = g.norb.position
	g.stage.zoom = 9.0
	g.stage.want_zoom = 9.0
	for i in 30: await get_tree().process_frame
	MomBook.snap(g, id, p)
	if id not in MomBook.list(): MomBook.list().append(id)
	print("TOOK ", id, " ", MomBook.tex(id).get_size() if MomBook.tex(id) else "nothing")


func _ready() -> void:
	Controls.set_up()
	var looks := ["black"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.substr(6)
		if a.begins_with("--looks="): looks = Array(a.substr(8).split(","))
		if a == "--large": Settings.large = true
	DirAccess.make_dir_recursive_absolute(out)
	G.path = "user://pictures.json"
	g = Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 5: await get_tree().process_frame
	for c in g.ui.over.get_children(): c.queue_free()
	G.wipe()
	g.story.jump("parts")
	G.flags["files"] = true
	G.flags["case_pie"] = true
	g.begin()
	if Settings.large: Settings.apply()
	await get_tree().create_timer(1.0).timeout
	Controls.pad = true
	g.ui.talk.modulate.a = 0.0
	for c in get_tree().get_nodes_in_group("corner"): c.visible = false
	await take("al_out", "pudding", Vector3(9.4, 0, 29.4), "Mom", Vector3(10.4, 0, 30.9), 14.5)
	MomBook.people(g.place)
	await shot("table")
	await take("al_pie", "pudding", Vector3(20.2, 0, 60.4), "Wanda", Vector3(21.6, 0, 60.4), 16.0)
	Seasons.hold = 3.4
	Seasons.show(g.place)
	Extras.table("ALBUM")["t_snow"] = {"on": "", "past": "t", "by": "Dot, at the pumps", "sticker": "footprint", "cap": "First snow. He says he was only standing near it.", "note": "I was taking a SAMPLE."}
	await take("t_snow", "pudding", Vector3(31.0, 0, 38.6), "", Vector3.ZERO, 11.0, "cheer")
	Seasons.hold = -1.0
	var l: Array = MomBook.every().keys() if "--all" in OS.get_cmdline_user_args() else ["al_out", "al_pie", "t_snow"]
	for k: String in looks:
		MomBook.Book.look = k
		var b := MomBook.Book.new({"l": l, "sewn": true})
		b.at_ = 0
		g.ui.over.add_child(b)
		await get_tree().create_timer(0.5).timeout
		for i in b.leaves():
			await shot("%s-%d" % [k, i])
			b.turn(1)
			await get_tree().create_timer(0.3).timeout
		b.free()
	print("ALL DONE")
	get_tree().quit()

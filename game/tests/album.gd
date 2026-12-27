extends Node
## Mom's album, with pictures taken from the real town. godot --rendering-driver vulkan res://tests/album.tscn -- --window --out=/tmp/album
## --scenes=al_geese,al_crow (or all) goes to the end of those cases and has it take them by itself, as it would.
## --all does every page there is, --large with large text.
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


## The words that a moment's in, and where they're said: [case, place, thing, lines].
func where(on: String) -> Array:
	for c: Dictionary in Cases.LIST:
		for q: Dictionary in c.stops + [c]:
			for l: Array in [q.get("talk", []), q.get("after", []), q.get("encore", {}).get("then", [])]:
				if l.any(func(w: Array) -> bool: return w.size() > 1 and w[1] is String and w[1] == on): return [c, q.get("place", "pudding"), q.get("at", ""), l]
	return []


## He reads each one for this long.
func _go_on(each: float) -> void:
	for i in 4:
		await get_tree().create_timer(each).timeout
		g.ui.finish_line()
		g.ui.advanced.emit()


func scenes(ids: Array) -> void:
	for id: String in ids:
		var w := where(MomBook.one(id).on)
		if w.is_empty(): continue
		G.cases[w[0].id] = w[0].stops.size()
		G.follow = w[0].id
		await g.go(w[1], g.story._door_of(w[1]))
		g.ui.fade(0.0, 0.0)
		g.story.people(w[1])
		if not g.place.things.has(w[2]):
			print("NOT THERE: ", id, " ", w[2])
			continue
		for p: Vector3 in g.place.path(g.norb.position, g.place.things[w[2]].at):
			g.norb.position = p
			if g._in_reach(w[2]) < 0.4: break
		g.norb.face_to(g.place.things[w[2]].at)
		g.place.enter(g.norb.position)
		for i in 10: await get_tree().process_frame
		g.set_hour(14.0, true)
		var l: Array = w[3].filter(func(q: Array) -> bool: return q.size() == 2)
		var n := l.map(func(q: Array) -> Variant: return q[1]).find(MomBook.one(id).on)
		_go_on(2.0)
		await g.story._case_talk(l.slice(maxi(0, n - 1), n + 1))
		for i in 10: await get_tree().process_frame
		print("TOOK ", id, " ", MomBook.tex(id) != null)
		if MomBook.tex(id): MomBook.tex(id).get_image().save_png("%s/%s.png" % [out, id])


func _ready() -> void:
	Controls.set_up()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.substr(6)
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
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--scenes="):
			await scenes(MomBook.every().keys() if a.ends_with("=all") else Array(a.substr(9).split(",")))
			print("ALL DONE")
			return get_tree().quit()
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
	var b := MomBook.Book.new({"l": l, "sewn": true})
	b.at_ = 0
	g.ui.over.add_child(b)
	await get_tree().create_timer(0.5).timeout
	for i in b.leaves():
		await shot("page-%d" % i)
		b.turn(1)
		await get_tree().create_timer(0.3).timeout
	b.free()
	print("ALL DONE")
	get_tree().quit()

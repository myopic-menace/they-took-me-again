extends Control
## Upper Pudding with everybody in it. Pictures: res://tests/uptown.tscn -- --window --out=/tmp/ut [--only=barber,store]
const SHOTS := [["way", "pudding", 113.0, 39.0, 14.0], ["comics", "up_town", 11.0, 18.0, 14.0], ["barber", "up_town", 24.5, 13.0, 14.0], ["bank", "up_town", 38.5, 13.4, 14.0], ["bijou", "up_town", 55.5, 13.6, 14.0], ["film", "up_town", 55.5, 8.0, 14.0], ["wash", "up_town", 73.0, 13.0, 14.0], ["fire", "up_town", 87.0, 14.0, 14.0],
	["store", "up_town", 61.0, 42.6, 14.0], ["aisle", "up_town", 55.2, 40.6, 14.0], ["case", "up_town", 73.4, 41.0, 14.0], ["nine", "up_town", 74.4, 32.4, 14.0], ["lot", "up_town", 62.0, 51.0, 14.0], ["park", "up_town", 26.0, 40.0, 14.0],
	["van0", "up_town", 25.0, 54.0, 14.0], ["van1", "up_town", 16.0, 45.6, 14.0], ["van2", "up_town", 60.4, 55.8, 14.0], ["van3", "up_town", 30.0, 56.4, 14.0], ["inn", "up_town", 102.4, 16.0, 22.0], ["night", "up_town", 60.0, 26.0, 22.0], ["cart", "up_town", 78.0, 53.0, 14.0], ["map0", "up_town", 60.0, 50.0, 14.0], ["map1", "up_town", 60.0, 50.0, 14.0], ["machine", "basement", 8.0, 7.6, 14.0]]


func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var out := "/tmp/ut"
	var only: Array = []
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
	G.chapter = 4
	G.step_id = "after"
	G.flags["files"] = true
	G.flags["case_aisle9"] = true
	for i in 4: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	DirAccess.make_dir_recursive_absolute(out)
	Uptown.put("machine", 1)
	Uptown.put("since", -2000.0)
	for q: Array in SHOTS:
		if not only.is_empty() and q[0] not in only: continue
		G.hour = q[4]
		Uptown.box().erase("next_van")
		if g.place and g.place.key == "up_town":
			g.place.remove("up_van")
			for w: String in [Uptown.DRIVER, Uptown.MAPS]: g.place.drop(w)
		if q[0].begins_with("van"):
			Uptown.put("van", int(q[0].right(1)))
			Uptown.put("next_van", 0.0)
		await g.go(q[1], Vector3(q[2], 0, q[3]), 200.0, true)
		g.hour = q[4]
		g._light_to = q[4]
		g.stage.light(q[4])
		if q[0] == "cart":
			for id: String in g.place.things.keys():
				if id.begins_with("up_cart"):
					Uptown._take_cart(g, id)
					break
		if q[0].begins_with("map"):
			var m := Atlas.new()
			g.play(m)
			m.page = int(q[0].right(1))
		for i in (40 if q[0] != "van3" else 200): await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, q[0]])
	get_tree().quit()

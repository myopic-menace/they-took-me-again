extends Control
## Every state of everything that goes on in town, and the three jobs, where they stand.
## res://tests/goings.tscn -- --window --out=/tmp/go [--only=hole,egg,jobs]
func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	var out := "/tmp/go"
	var only: Array = Goings.ALL.keys() + ["jobs"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
	G.chapter = 4
	G.step_id = "after"
	G.flags["files"] = true
	for i in 3: await get_tree().process_frame
	g._title.queue_free()
	g.ui.black.color.a = 0.0
	g.playing = true
	G.hour = 15.0
	Pace.sub("on")["standin"] = 1
	await g.go("pudding", Vector3(60.0, 0, 37.2), 45.0, true)
	g.hour = 15.0
	g._light_to = 15.0
	g.stage.light(15.0)
	Pace.sub("on")["goings"] = 1
	for id: String in only:
		if id == "jobs":
			for k: String in StandIn.JOBS:
				var j: Dictionary = StandIn.JOBS[k]
				await _shot(g, Vector3(j.at[0], 0, j.at[1]), "%s/job-%s.jpg" % [out, k])
			continue
		var d: Dictionary = Goings.ALL[id]
		var at := Vector3(d.at[0], 0, d.at[1])
		for q: Array in [["0", 0, 0, 0], ["1a", 1, 0, 0], ["1b", 1, 1, 0], ["2a", 2, 0, 0], ["2b", 2, 0, 1], ["2c", 2, 0, 2], ["2d", 2, 0, 3]]:
			G.extra.erase("goings")
			Goings.box().merge({"now": id, "part": q[1], "a": q[2], "e": q[3], "done": true, "at": G.seconds + 9999.0}, true)
			Goings._put = ""
			g.robot = true # so that it changes while he's looking
			Goings._furnish(g)
			g.robot = false
			await _shot(g, at, "%s/%s-%s.jpg" % [out, id, q[0]])
	get_tree().quit()


func _shot(g: Game, at: Vector3, path: String) -> void:
	g.norb.position = g.place.nearest_free(at + Vector3(-3.4, 0, 1.2))
	for i in 10:
		g.stage.focus = at + Vector3(0, 0.8, 0)
		g.stage.want_zoom = 9.0
		g.stage.zoom = 9.0
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var m := get_viewport().get_texture().get_image()
	m.save_jpg(path, 0.9)

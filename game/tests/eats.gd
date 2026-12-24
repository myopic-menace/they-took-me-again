extends Control
## The places to eat and to go at night, from the street and from the inside, and their small games.
## Pictures: res://tests/eats.tscn -- --window --out=/tmp/et [--only=po,mo:game] [--night]


func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var out := "/tmp/et"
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
	for id: String in Eats.all():
		var hour := 22.5 if "--night" in OS.get_cmdline_user_args() else 18.2 if id in EtNight.ALL else 12.5
		for what: String in ["front", "inside", "game", "game2"]:
			if not only.is_empty() and id not in only and "%s:%s" % [id, what] not in only: continue
			if what.begins_with("game") and id not in ["gr", "po", "mo"]: continue
			G.hour = hour
			await g.go("et_row", "et_" + id + ("" if what == "front" else "_in"), 200.0, true)
			g.set_hour(hour, true)
			Eats.people(g.place)
			var m: Mini = null
			if what.begins_with("game"):
				var two := what == "game2"
				var o := {"pay": 1, "good": 1, "done": 1}
				match id:
					"gr": m = EtGames.Cups.new({"out": o})
					"po": m = EtGames.Pool.new({"out": o, "rack": 7 if two else 3})
					"mo": m = EtGames.Hush.new({"out": o, "film": 1 if two else 0})
				g.play(m)
				if id == "gr" and two: m.choose()
				if id == "mo" and two:
					m.at_ = 3
					m.shh = 1
					m.turned = 9.0
					m.ate = 0.4
			for i in 12: await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("%s/%s-%s.png" % [out, id, what])
			if m:
				m.end()
				for i in 5: await get_tree().process_frame
	get_tree().quit()

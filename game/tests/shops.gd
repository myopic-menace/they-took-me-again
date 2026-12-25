extends Control
## The stores, from the street and from the inside, and their small jobs. Pictures: res://tests/shops.tscn -- --window --out=/tmp/sh [--only=hw,do:job] [--night]


func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var out := "/tmp/sh"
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
	var hour := 22.0 if "--night" in OS.get_cmdline_user_args() else 11.5
	for id: String in Shops.all().keys() + ["corn"]:
		for what: String in ["front", "inside", "job", "job2"]:
			if not only.is_empty() and id not in only and "%s:%s" % [id, what] not in only: continue
			if what != "front" and (id == "corn" or id in Shops.SHUT or what != "inside" and Shops.all()[id].job() == null and id + what != "grjob"): continue
			G.hour = hour
			await g.go("sh_row", id if id == "corn" else "sh_" + id + ("" if what == "front" else "_in"), 200.0, true)
			g.set_hour(hour, true)
			Shops.people(g.place)
			if id == "gr" and what == "job": # the other end of it
				g.norb.position += Vector3(8, 0, -1.6)
				for i in 30: await get_tree().process_frame
			var m: ShJob = null
			if what.begins_with("job") and id != "gr":
				m = Shops.all()[id].job()
				m.o["out"] = {"pay": 4, "good": 1, "done": 1}
				g.play(m)
				if what == "job2": m.n = 2
			for i in 45: await get_tree().process_frame
			if what == "job2":
				if m.has_method("choose") and id in ["do", "fl"]:
					for i in 3:
						m.at_ = i
						if id == "do": m.heard = 99.0
						m.choose()
					if id == "do" or "--ribbon" in OS.get_cmdline_user_args(): m.other()
				elif id == "pt":
					while not m.still(): m.step(0.05)
				elif id != "th": m.choose()
				for i in 6: await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("%s/%s-%s.png" % [out, id, what])
			if m:
				m.end()
				for i in 5: await get_tree().process_frame
	get_tree().quit()

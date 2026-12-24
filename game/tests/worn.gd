extends Control
## The small games that draw him, with whatever hat he's got on. The usual one shouldn't change anything.
## xvfb-run godot --path game --rendering-driver opengl3 res://tests/worn.tscn -- --window --hat=petder --out=/tmp/worn
const GAMES := ["fair:Eat", "fair:Hands", "ohio:Commute", "ohio:Slouch", "tuesday:Catch", "sim:Wiggle", "hair:Strut", "extras/tv:Swallow", "extras/live:Filibuster", "extras/workshop:Balance", "extras/workshop:Nod",
	"extras/shower:Knobs", "extras/shower:Spray", "extras/mlady:Tip", "extras/mlady:Dinner", "camp:Tip", "under:Tiptoe", "study:After", "extras/blade:Still", "extras/blade:Slice"]


func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var out := "/tmp/worn"
	var hat := "petder"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
		if a.begins_with("--hat="): hat = a.get_slice("=", 1)
	DirAccess.make_dir_recursive_absolute(out)
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	G.step_id = "after"
	G.chapter = 7
	await g.go("pudding", "porch", 45.0, true)
	g.dress("hat", hat)
	g.set_process(false)
	var top := CanvasLayer.new()
	top.layer = 50
	add_child(top)
	for w: String in GAMES:
		var all: Dictionary = (load("res://%s.gd" % w.get_slice(":", 0)) as GDScript).get_script_constant_map()
		if not all.has(w.get_slice(":", 1)): continue
		var m: Mini = all[w.get_slice(":", 1)].new({"title": "STEADY", "far": 100.0, "lines": ["Easy."], "oops": "Oops.", "hint": "Steady", "long": 24.0, "n": 10, "gap": 1.5})
		m.size = Vector2(1280, 800)
		top.add_child(m)
		for i in 25: await get_tree().process_frame
		m.size = Vector2(1280, 800)
		m.queue_redraw()
		for i in 3: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, w.replace("/", "_").replace(":", "_")])
		m.queue_free()
	print("WORN DONE")
	get_tree().quit()

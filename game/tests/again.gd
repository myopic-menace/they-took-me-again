extends Node
## Pictures of the calendar, the form, and his own ways, in the whole game.
## xvfb-run -a godot --path game res://tests/again.tscn -- --window --out=/tmp/again
var g: Game
var out := "/tmp/again"


func _ready() -> void:
	Controls.set_up()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	DirAccess.make_dir_recursive_absolute(out)
	G.path = "user://pictures.json"
	g = Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 5: await get_tree().process_frame
	for c in g.ui.over.get_children(): c.queue_free()
	G.wipe()
	g.story.jump("after")
	G.traits = ["magpie", "breather", "hathair"]
	G.looks["job"] = "Gifted Child (retired)"
	G.flags["after_in"] = true
	G.flags["files"] = true
	G.place = "basement"
	g.begin()
	await get_tree().create_timer(1.5).timeout
	g.norb.position = Vector3(4.7, 0, 2.4)
	g.norb.turn(0, true)
	await _snap("basement", 1.0)
	Daily.today_ = "2026-12-24"
	G.daily = Daily.deal("2026-12-24", ["pudding"])
	G.cases["daily"] = 0
	await _page(Daily.Page.new({"look": true}), "page")
	G.cases["daily"] = 3
	var m := Daily.Page.new({})
	await _page(m, "final", func() -> void: m._pick(0); m._pick(1); m.at_ = 2)
	var f := Traits.Form.new()
	await _page(f, "form", func() -> void: f._pick(); f.at_ = 3)
	G.cases["pie"] = -1
	G.looked["way_pie"] = "breather"
	var c := Cases.Files.new()
	await _page(c, "files", func() -> void: c.at_ = c.ids().find("pie"))
	await g.go("pudding", "diner", 45.0)
	g.ui.fade(0.0, 0.0)
	g.lock()
	g.ui.say("Wanda", "Well? Who's been eating my pie?")
	g.ui.ask(Ways.options(Cases.find("pie")))
	await _snap("ask", 0.6)
	g.ui.hush()
	g.loose()
	g.settings()
	await _snap("settings", 0.3)
	Game.leave()


func _page(m: Mini, name_: String, then := Callable()) -> void:
	g.ui.over.add_child(m)
	await get_tree().process_frame
	await get_tree().process_frame
	if then.is_valid(): then.call()
	await _snap(name_, 0.2)
	m.queue_free()
	await get_tree().process_frame


func _snap(name_: String, secs: float) -> void:
	await get_tree().create_timer(secs).timeout
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, name_])

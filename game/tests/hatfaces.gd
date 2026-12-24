extends Control
## Norb's picture in the talk box, in every hat there is, and in none. The names are printed in the order they're in.
## xvfb-run godot --path game --rendering-driver opengl3 res://tests/hatfaces.tscn -- --window --out=/tmp/hatfaces.png
func _ready() -> void:
	Controls.set_up()
	set_anchors_and_offsets_preset.call_deferred(Control.PRESET_FULL_RECT)
	G.wipe()
	var out := "/tmp/hatfaces.png"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 5: await get_tree().process_frame
	if g._title: g._title.hide()
	var all: Array = ["", "fedora"] + ["santa", "firstfedora"] + Loot.HATS.map(func(h: Array) -> String: return h[0]).filter(func(h: String) -> bool: return h != "fedora")
	var sheet: Image
	for i in all.size():
		G.looks.hat = all[i]
		g.ui.say("Norb", all[i])
		g.ui.finish_line()
		for k in 5: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var at: Rect2 = g.ui.painted.get_parent().get_global_rect()
		var pic := get_viewport().get_texture().get_image().get_region(Rect2i(at))
		if not sheet: sheet = Image.create(pic.get_width() * 10, pic.get_height() * ceili(all.size() / 10.0), false, pic.get_format())
		sheet.blit_rect(pic, Rect2i(Vector2i.ZERO, pic.get_size()), Vector2i(i % 10, i / 10) * pic.get_size())
		print(i, " ", all[i] if all[i] != "" else "nothing", "" if g.ui.painted.visible else " (not painted)")
	sheet.save_png(out)
	get_tree().quit()

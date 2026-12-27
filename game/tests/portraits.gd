extends Node
## Norb in every disguise and every hat, one picture each, for whoever paints him (Everett, Dec 27 2026: painted, never drawn on).
## xvfb-run -a godot --fixed-fps 60 --path game res://tests/portraits.tscn -- --window --out=/tmp/portraits
## Also writes list.json: [file name, name, words]. art/src/build_norb_list.py makes the sheets and the list from it.
const EXTRA := [["santa", "Santa hat", "Red, with white fur."], ["foil", "Tinfoil hat", "Heavy duty foil, folded into a cone."], ["firstfedora", "The First Fedora", "The oldest fedora there is. White felt, a wine red band."]]


func _ready() -> void:
	Controls.set_up()
	var out := "/tmp/portraits"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	DirAccess.make_dir_recursive_absolute(out)
	var st := Stage.new()
	add_child(st)
	var p := Places.make("pudding")
	st.show_place(p)
	var at: Vector3 = p.spots["square"]
	at.y = 0.0
	var w := p.person("him", at.x, at.z, 45)
	p.enter(at)
	p.tick(0.1, at)
	p.reveal()
	st.light(13.0)
	RenderingServer.global_shader_parameter_set("player_at", at)
	var list := []
	var all := []
	for id: String in Disguise.WEAR: all.append([Art.PAINTED % ["as", id], Disguise.WHAT[id][0], Disguise.WHAT[id][1], Disguise.dressed(Cast.NORB.duplicate(), id)])
	for h: Array in Loot.HATS + Chores.REWARDS.filter(func(r: Array) -> bool: return r.size() > 4 and r[4] == "hat").map(func(r: Array) -> Array: return [r[0], r[1], r[3]]) + EXTRA:
		all.append([Art.PAINTED % ["hat", h[0]], h[1], h[2], Cast.NORB.merged({"hat": h[0]}, true)])
	for q: Array in all:
		w.wear(q[3])
		var whole: bool = "-as-" in q[0]
		st.want_zoom = 2.3 if whole else 1.15
		st.zoom = st.want_zoom
		st.focus = at + Vector3(0, 0.95 if whole else 1.75, 0)
		for i in 3: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var im := get_viewport().get_texture().get_image()
		var s := im.get_height()
		im.get_region(Rect2i((im.get_width() - s) / 2, 0, s, s)).save_png("%s/%s.png" % [out, q[0]])
		list.append([q[0], q[1], q[2]])
	FileAccess.open(out + "/list.json", FileAccess.WRITE).store_string(JSON.stringify(list, " "))
	print(list.size())
	get_tree().quit()

extends Node
## Pictures of places. godot --rendering-driver vulkan res://tests/look.tscn -- --window --shots=/tmp/out:basement@5,5@14@13:pudding@11,36@15@16  (place@x,z@hour@zoom, add @all to see everything)
func _ready() -> void:
	Controls.set_up()
	var st := Stage.new()
	add_child(st)
	var spec: PackedStringArray = []
	var early := -1
	var marked := OS.get_cmdline_user_args().has("--marks") # with what every closed case leaves behind
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--cases="): # what those cases have put out, this far along (-1 is closed): --cases=ls1=-1,ls2=3
			G.hero = "Norb"
			G.chapter = 9
			for q: String in a.trim_prefix("--cases=").split(","): G.cases[q.get_slice("=", 0)] = int(q.get_slice("=", 1))
		if a.begins_with("--notes="): # the signs and the jigsaw, this far along
			for id: String in Notices.LIST: G.looked["nt_" + id] = int(a.get_slice("=", 1))
		if a.begins_with("--early="): early = int(a.get_slice("=", 1))
		if a == "--tales": # the neighbors' stories, all told
			G.hero = "Norb"
			for k: String in Neighbors.TALES: Neighbors.box()[k] = 9
		if a.begins_with("--town="): # what the town did, with all his first, second or third answers
			for q: Dictionary in Town.ASKS: Town.box().merge({q.id: 2, q.id + "_a": int(a.substr(7)), q.id + "_b": 1 + int(a.substr(7)) % 2})
		if a.begins_with("--day="): RealDays.now_ = a.get_slice("=", 1) # as it is on that day
		if a.begins_with("--shots="): spec = a.get_slice("=", 1).split(":")
	var fix := "" # --fix=0 is the broken things as they are, --fix=1 is once they're repaired
	for a in OS.get_cmdline_user_args(): if a.begins_with("--fix="): fix = a.get_slice("=", 1)
	var i := 0
	var places := {}
	var all: PackedStringArray = []
	for s in spec.slice(1): # farm@spots@14@12 is a picture of every spot on the farm
		if "@spots@" in s:
			var q := Places.make(s.get_slice("@", 0))
			places[q.key] = q
			for k: String in q.spots: all.append(s.replace("@spots@", "@%.1f,%.1f@" % [q.spots[k].x, q.spots[k].z]))
		else: all.append(s)
	for s in all:
		var f := s.split("@")
		var t0 := Time.get_ticks_msec()
		if not places.has(f[0]): places[f[0]] = Places.make(f[0])
		var p: Place = places[f[0]]
		if G.looked.has("nt_rake"): Notices.furnish(p)
		if not G.cases.is_empty(): Extras.people(p)
		Neighbors.people(p)
		Town.people(p)
		if p.key in ["pudding", "bk_woods"]:
			G.hero = "Norb"
			Back.people(p)
		if p.has_meta("parks") or p.key in ["east", "bk_woods"]:
			G.hero = "Norb"
			G.hour = f[2].to_float()
			Parks.people(p)
		if marked:
			G.hero = "Norb"
			for id: String in Keepsake.marks(): Keepsake.box()[id] = 0.0
			Keepsake.people(p)
		if early >= 0: # and the small things from early on: 0 as they start, 1 to 4 with his first answer to his fourth
			G.hero = "Norb"
			G.chapter = 6
			G.cases["numbers"] = -1
			EarlyOn.box().merge({"penny": 2 * mini(early, 1), "slab": 2 * mini(early, 1), "slab_a": maxi(early - 1, 0), "slab_ch": 6})
			EarlyOn.people(p)
		if fix != "":
			G.hero = "Norb"
			G.chapter = 7
			for id: String in FixUp.ORDER: FixUp.box()[id + ("_ok" if fix == "1" else "_met")] = true
			for id: String in FixUp.ORDER: FixUp.box()[id] = maxi(int(FixUp.box().get(id, 0)), 1)
			FixUp.people(p)
		if RealDays.now_ != "":
			RealDays.hang(p)
			RealDays.put_out(p, RealDays.today())
		var t1 := Time.get_ticks_msec()
		st.show_place(p)
		var at := Vector3(f[1].get_slice(",", 0).to_float(), 0, f[1].get_slice(",", 1).to_float())
		var norb := p.person("Norb", at.x, at.z, 45)
		norb.show_through()
		p.enter(at)
		if p.has_meta("parks"): # what tick() would do
			Parks._glow(p, G.hour, at)
			if p.key == "bk_woods": Parks._flicker(p, G.hour)
		for k in 14: p.tick(0.1, at)
		if f.size() > 4: p.reveal()
		st.light(f[2].to_float())
		RenderingServer.global_shader_parameter_set("player_at", at)
		st.want_zoom = f[3].to_float(); st.zoom = st.want_zoom; st.focus = at + Vector3(0, 0.8, 0)
		for k in 4: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s-%02d.png" % [spec[0], i])
		print("SHOT ", s, " built ", t1 - t0, " ms, draws ", RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME))
		p.drop("Norb")
		i += 1
	get_tree().quit()

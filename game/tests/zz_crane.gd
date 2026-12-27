extends Node
func _ready() -> void:
	Controls.set_up()
	var g := Game.new()
	add_child(g)
	await get_tree().process_frame
	g.playing = false
	g.ui.visible = false
	for c in g.ui.get_parent().get_children():
		if c is CanvasLayer or c == g.ui: c.visible = false
	if g._title: g._title.hide()
	var p := g.get_place("pudding")
	g.place = p
	g.stage.show_place(p)
	var at: Vector3 = p.things["sv_nw_door"].at + Vector3(0, 0, 2.4) if p.things.has("sv_nw_door") else p.things.statue.at + Vector3(4, 0, 4)
	print("AT ", at)
	at = p.nearest_free(at)
	var norb := p.person("Norb", at.x + 0.75, at.z - 0.75, 45)
	norb.wear(Game.norb_look())
	p.enter(at)
	p.tick(0.1, at)
	RenderingServer.global_shader_parameter_set("player_at", at)
	G.hour = 11.0
	g.hour = 11.0
	g._light_to = 11.0
	g.stage.light(11.0)
	RenderingServer.render_loop_enabled = false
	for k: String in TRY:
		for shot: Array in [["town", Vector2i(1200, 900), 3.9, 0.9, true], ["full", Vector2i(900, 1200), 2.7, 1.0, false], ["face", Vector2i(900, 900), 1.05, 1.62 * float(TRY[k].tall), false]]:
			get_tree().root.size = shot[1]
			for n: String in p.folk.keys(): if n not in ["Norb"]: p.folk[n].visible = false
			if p.folk.has("X"): p.drop("X")
			var c := p.person("X", at.x - 0.45, at.z + 0.45, 45)
			c.wear(TRY[k])
			c.visible = true
			norb.visible = shot[4]
			for i in 2: await get_tree().process_frame
			g.size = get_viewport().get_visible_rect().size
			g.stage.want_zoom = shot[2]; g.stage.zoom = shot[2]
			g.stage.light(11.0)
			g.stage.focus = (at if shot[4] else c.position) + Vector3(0, shot[3], 0)
			RenderingServer.render_loop_enabled = true
			for i in 3: await get_tree().process_frame
			for e: Node3D in c._eyes + norb._eyes: e.scale = Vector3.ONE
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/tmp/crane/%s-%s.png" % [k, shot[0]])
			RenderingServer.render_loop_enabled = false
			print("SHOT ", k, shot[0])
	get_tree().quit()

const TRY := {
	"A": {"skin": "e8bc9c", "hair": "4a3020", "hair_style": "short", "beard": "stubble", "coat": "ece4d0", "top": "f8f4ea", "tie": "2a5a6a", "legs": "d8ceb4", "shoes": "8a5a34", "hat": "cr_white", "tall": 1.06},
	"B": {"skin": "f0c8ac", "hair": "b0482a", "hair_style": "waves", "coat": "b8883a", "top": "f0ece0", "scarf": "2f6a5e", "legs": "3a3444", "shoes": "6a3a24", "glasses": "3a2a22", "hat": "cr_newsboy", "satchel": "7a4a2a", "tall": 0.97},
	"C": {"skin": "6e4630", "hair": "d8d8dc", "hair_style": "short", "beard": "tache", "coat": "6a7078", "top": "f4f0e6", "bow": "a8283a", "legs": "3a3e48", "shoes": "1e1a1c", "glasses": "c8a040", "tall": 1.12},
	"D": {"skin": "d8a884", "hair": "1a1618", "hair_style": "neck", "coat": "a02c3a", "top": "26262c", "legs": "26262c", "shoes": "18161a", "scarf": "f0ece0", "hat": "cr_beret", "tall": 0.93},
	"E": {"skin": "8a5a3e", "hair": "2a1c1a", "hair_style": "updo", "coat": "3a4a8a", "top": "e8d8a8", "legs": "2a2e48", "shoes": "d8a040", "glasses": "e8c050", "satchel": "c8883a", "bow": "e8a030", "tall": 1.0},
}


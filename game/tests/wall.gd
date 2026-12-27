extends Node
## The evidence wall with a controller, from a save that was there before it: godot --path game res://tests/wall.tscn --
## With --window it takes pictures (user://wall-*.png), with --large in large text.
var g: Game
var bad := 0

func frames(n: int) -> void: for i in n: await get_tree().process_frame

func check(ok: bool, what: String) -> void:
	print("ok: " if ok else "WALL TEST FAILED: ", what)
	if not ok: bad += 1

func page() -> Mini: return g.ui.over.get_child(-1) as Mini if g.ui.over.get_child_count() else null

func press(b: JoyButton) -> void:
	for down: bool in [true, false]:
		var e := InputEventJoypadButton.new()
		e.button_index = b
		e.pressed = down
		Input.parse_input_event(e)
		await frames(2)

func snap(n: String) -> void:
	await frames(30)
	if DisplayServer.get_name() == "headless": return
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("user://wall-%s.png" % n)

## Goes to a photo with the directions alone, as he would.
func to(id: String) -> void:
	var p: Wall.Page = page()
	var want := G.clues.size() + p.shots.find(id)
	for i in 40:
		if p.at_ == want: return
		var d := p.mid(want) - p.mid(p.at_)
		if absf(d.x) > 140.0: await press(JOY_BUTTON_DPAD_RIGHT if d.x > 0 else JOY_BUTTON_DPAD_LEFT)
		else: await press(JOY_BUTTON_DPAD_DOWN if d.y > 0 else JOY_BUTTON_DPAD_UP)
	check(false, "can't get to " + id)

func _ready() -> void:
	RealDays.now_ = "2026-03-03"
	Settings.large = "--large" in OS.get_cmdline_user_args()
	G.path = "user://wall.json"
	g = Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await frames(5)
	for c in g.ui.over.get_children(): c.queue_free()
	G.wipe()
	g.story.jump("after") # a save from before the wall: far along, and it's never heard of it
	G.flags["files"] = true
	G.flags["after_in"] = true
	G.clues = G.CLUES.keys()
	G.thoughts = G.THOUGHTS.map(func(q: Array) -> String: return q[2])
	G.photos = ["gnome0", "duckpond", "stevebox"]
	for c: Dictionary in Cases.TOWN.slice(0, 50): G.cases[c.id] = -1
	G.place = "basement"
	g.begin()
	await frames(20)
	await get_tree().create_timer(1.0).timeout
	Controls.pad = true
	check(not Cases.LIST.any(func(c: Dictionary) -> bool: return c.has("thread") and Cases.is_open(c.id)), "no hidden case is in The Files")
	var had := Cases.closed()
	g.papers("board")
	await frames(10)
	check(page() is Wall.Page, "The Board's the wall now")
	var p: Wall.Page = page()
	check(p.shot(p.at_) in Wall.THREADS[0].of, "he starts at one of the first three")
	check(not p.shots.any(func(id: String) -> bool: return id in Wall.THREADS[1].of), "and the next three aren't up yet")
	await snap("open")
	await to("ew_g1")
	await press(JOY_BUTTON_A)
	await to("gnome0" if "gnome0" in p.shots else "ew_d_pie")
	await snap("reach")
	await press(JOY_BUTTON_A)
	check(p.first < 0 and p.said in Wall.NO, "a wrong one falls off: " + p.said)
	await to("ew_g1")
	await press(JOY_BUTTON_A)
	await press(JOY_BUTTON_B)
	check(page() == p and p.first < 0, "B lets go of the string")
	await press(JOY_BUTTON_A)
	await to("ew_g3")
	await press(JOY_BUTTON_A)
	check(Wall.strung("ew_glass").size() == 2, "two are tied")
	await snap("two")
	await press(JOY_BUTTON_B)
	await frames(5)
	check(page() == null, "B puts it away")
	G.save()
	var kept: Variant = JSON.parse_string(JSON.stringify(G.extra))
	G.extra = kept
	g.papers("board")
	await frames(10)
	p = page()
	await press(JOY_BUTTON_LEFT_SHOULDER)
	await frames(5)
	check(page() != null and not page() is Wall.Page, "LB turns to the page before")
	await press(JOY_BUTTON_RIGHT_SHOULDER)
	await frames(5)
	check(page() is Wall.Page, "and RB turns back")
	p = page()
	await to("ew_g3")
	await press(JOY_BUTTON_A)
	await to("ew_g2")
	await press(JOY_BUTTON_A)
	check(p.opened == "ew_glass", "the third one opens a case")
	await snap("three")
	await get_tree().create_timer(3.0).timeout
	await frames(5)
	check(page() == null and Cases.is_open("ew_glass") and G.follow == "ew_glass", "it shuts, and he's on the case")
	await snap("case")
	check(Cases.closed() == had, "nothing's been closed by it")
	G.cases["ew_glass"] = -1
	G.follow = ""
	await get_tree().create_timer(3.2).timeout
	g.papers("board")
	await frames(10)
	p = page()
	check(p.shot(p.at_) in Wall.THREADS[1].of and p.done.size() == 1, "the next three are up, and the first are in a bundle")
	await snap("next")
	p.at_ = p.many() - 1
	await snap("bundle")
	p.at_ = 0
	await snap("clues")
	await press(JOY_BUTTON_B)
	print("WALL TEST DONE, %d wrong" % bad)
	Game.leave()

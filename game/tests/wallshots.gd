extends Mini
## Takes the photographs for the evidence wall (extras/wall.gd), into art/wall. Needs a window:
## godot --path game res://tests/wallshots.tscn -- [--only=ew_g1,ew_f2]
const SIZE := Vector2i(832, 616)
var only: PackedStringArray = []
var v: SubViewport

func fr(n: int) -> void: for i in n: await get_tree().process_frame

func world_(eye: Vector3, to: Vector3, tall: float, sky := Color("a8c0cc"), night := false) -> SubViewport:
	v = SpyGames.world(self, SIZE, eye, to, tall, sky, night)
	v.msaa_3d = Viewport.MSAA_4X
	return v

func got() -> Image:
	await fr(6)
	await RenderingServer.frame_post_draw
	var im := v.get_texture().get_image()
	im.convert(Image.FORMAT_RGB8)
	v.queue_free()
	return im

func keep(id: String, im: Image) -> void:
	im.resize(416, 308, Image.INTERPOLATE_LANCZOS)
	im.adjust_bcs(1.05, 0.95, 0.88) # an old print
	im.save_webp("res://art/wall/%s.webp" % id, true, 0.86)
	print("SHOT ", id)

func put(kind: String, x: float, z: float, turn := 0.0, k := 1.0, o_ := {}, y := 0.0) -> Node3D:
	var n := SpyGames.stand(v, Kit.prop(kind, o_), x, z, turn)
	n.scale = Vector3.ONE * k
	n.position.y += y
	return n

func who(name_: String, look: Dictionary, x: float, z: float, turn := 0.0) -> Person:
	var p := Person.make(name_, look)
	v.add_child(p)
	p.position = Vector3(x, 1000, z)
	p.rotation_degrees.y = turn
	return p

func mesh(m: Kit.Mesher) -> void: SpyGames.stand(v, Kit.show(m.done()), 0, 0)

func flat(t: Texture2D, at: Vector3, s: Vector2, tilt := Vector3.ZERO) -> void:
	var q := MeshInstance3D.new()
	var b := QuadMesh.new()
	b.size = s
	q.mesh = b
	var mt := StandardMaterial3D.new()
	mt.albedo_texture = t
	mt.roughness = 1.0
	mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	q.material_override = mt
	q.position = at + Vector3(0, 1000, 0)
	q.rotation_degrees = tilt
	v.add_child(q)

# ---------------------------------------------------------------- a man in the glass
func glass(id: String, side: float, wall: Color, sign_: String, inside: Callable) -> void:
	# what's looking back: him, the street, and somebody behind a mailbox
	world_(Vector3(0, 1.3, 12), Vector3(0, 1.06, 0), 4.0, Color("c4d4da"))
	var m := Kit.Mesher.new()
	m.box(Vector3(0, -0.05, 0), Vector3(30, 0.1, 14), Color("8a9296")).box(Vector3(0, 1.6, -6), Vector3(30, 3.2, 0.2), Color("93a7a0"))
	var mx := side * 1.25
	m.box(Vector3(mx, 1.02, -1.0), Vector3(0.95, 1.3, 0.6), Color("27508c")).cyl(Vector3(mx, 1.66, -1.0), 0.47, 0.47, 0.6, Color("27508c"), 0, 0, 20)
	for s in [-1, 1]: m.box(Vector3(mx + s * 0.4, 0.2, -1.0), Vector3(0.1, 0.4, 0.5), Color("1c3a68"))
	m.box(Vector3(mx - side * 0.62, 0.98, -0.95), Vector3(0.3, 0.42, 0.18), Color("c69a5c")).box(Vector3(mx - side * 0.62, 1.21, -0.95), Vector3(0.24, 0.07, 0.12), Color("a87c42"))
	m.box(Vector3(-side * 0.42, 1.66, 0.55), Vector3(0.36, 0.23, 0.2), Color("23252a")).cyl(Vector3(-side * 0.42, 1.6, 0.72), 0.075, 0.075, 0.12, Color("5a6068"), 0, 0, 14).box(Vector3(-side * 0.42 - 0.1, 1.8, 0.55), Vector3(0.08, 0.05, 0.1), Color("23252a"))
	mesh(m)
	who("Norb", Cast.NORB, -side * 0.42, 0.0)
	who("Mom", Cast.look("Mom"), mx, -1.75)
	var back := await got()
	world_(Vector3(0, 1.7, 14), Vector3(0, 1.7, 0), 3.7)
	m = Kit.Mesher.new()
	m.box(Vector3(0, -0.1, 1.5), Vector3(12, 0.2, 5), Color("b4aea2"))
	m.box(Vector3(0, 3.2, 0), Vector3(12, 1.0, 0.3), wall).box(Vector3(0, 0.25, 0), Vector3(12, 0.5, 0.3), wall)
	for s in [-1, 1]: m.box(Vector3(s * 4.1, 1.7, 0), Vector3(4.2, 4, 0.3), wall).box(Vector3(s * 2.04, 1.6, 0.1), Vector3(0.12, 2.3, 0.3), Color("e8e4d8"))
	m.box(Vector3(0, 0.5, 0.15), Vector3(4.2, 0.12, 0.4), Color("e8e4d8")).box(Vector3(0, 2.72, 0.12), Vector3(4.2, 0.1, 0.3), Color("e8e4d8"))
	m.box(Vector3(0, 1.5, -2.4), Vector3(9, 5, 0.1), Color("2c3a40")).box(Vector3(0, 0.4, -1.2), Vector3(9, 0.1, 2.4), Color("4a4038"))
	mesh(m)
	inside.call()
	var im := await got()
	var u := SIZE.y / 3.7
	var r := Rect2i(int(SIZE.x / 2.0 - 1.98 * u), int((3.55 - 2.67) * u), int(3.96 * u), int(2.11 * u))
	var part := back.get_region(Rect2i((SIZE.x - r.size.x) / 2, (SIZE.y - r.size.y) / 2, r.size.x, r.size.y))
	for y in r.size.y: for x in r.size.x:
		var a := im.get_pixel(r.position.x + x, r.position.y + y)
		var b := part.get_pixel(x, y)
		b = Color(minf(b.r * 1.25, 1), minf(b.g * 1.25, 1), minf(b.b * 1.25, 1))
		var k := 0.68 - (0.22 if (x + y) % 420 > 330 else 0.0)
		im.set_pixel(r.position.x + x, r.position.y + y, a.lerp(b, k).lightened(0.12 if (x + y) % 420 > 330 else 0.0))
	var over_ := await _lettered(im, sign_, Vector2(SIZE.x / 2.0, 78))
	keep(id, over_)

## Words over a picture, as on a sign.
func _lettered(im: Image, s: String, at: Vector2) -> Image:
	var w := SubViewport.new()
	w.size = SIZE
	w.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(w)
	var t_ := TextureRect.new()
	t_.texture = ImageTexture.create_from_image(im)
	w.add_child(t_)
	var l := Label.new()
	l.text = s
	l.add_theme_font_override("font", Kit.bold)
	l.add_theme_font_size_override("font_size", 64)
	l.add_theme_color_override("font_color", Color("f4ecd4"))
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.size = Vector2(800, 80)
	l.position = at - Vector2(400, 50)
	w.add_child(l)
	await fr(4)
	await RenderingServer.frame_post_draw
	var out := w.get_texture().get_image()
	out.convert(Image.FORMAT_RGB8)
	w.queue_free()
	return out

# ---------------------------------------------------------------- a man in a frame
var him: Texture2D = null
func face_() -> Texture2D:
	if him == null:
		world_(Vector3(0.3, 1.75, 6), Vector3(0, 1.66, 0), 0.74, Color("6a8ab0"))
		var l := Cast.look("Reginald").duplicate()
		l.erase("hat")
		l.merge({"hair": "4a3a30", "hair_style": "short", "top": "6a7a9a"}, true)
		who("Reginald", l, 0, 0)
		var im := await got()
		him = ImageTexture.create_from_image(im.get_region(Rect2i((SIZE.x - 480) / 2, 8, 480, 600)))
	return him

func framed(at: Vector3, k := 1.0) -> void:
	var m := Kit.Mesher.new()
	m.box(at, Vector3(0.66, 0.8, 0.06) * k, Color("d8dce2"), 0, 0.15).box(at + Vector3(0, 0, 0.02), Vector3(0.58, 0.72, 0.06) * k, Color("9aa0aa"))
	mesh(m)
	flat(him, at + Vector3(0, 0, 0.06), Vector2(0.52, 0.65) * k)

func room(wall: Color, tall := 2.5) -> void:
	world_(Vector3(0, 1.75, 12), Vector3(0, 1.35, 0), tall)
	var m := Kit.Mesher.new()
	m.box(Vector3(0, 1.5, -0.6), Vector3(9, 5, 0.1), wall)
	mesh(m)

func counter(c: Color, top := Color("d8d4c8")) -> void:
	var m := Kit.Mesher.new()
	m.box(Vector3(0, 0.4, 0.3), Vector3(9, 0.8, 1.2), c).box(Vector3(0, 0.84, 0.3), Vector3(9, 0.08, 1.3), top)
	mesh(m)

# ---------------------------------------------------------------- a puzzle with a hole
func puzzle(kind: String, hole: Vector2i) -> Texture2D:
	var w := 720
	var h := 480
	var im := Image.create(w, h, false, Image.FORMAT_RGB8)
	var ns := FastNoiseLite.new()
	ns.frequency = 0.008
	ns.seed = kind.length()
	for y in h: for x in w:
		var n := ns.get_noise_2d(x, y * 2.2)
		var c := Color("7ab4e4").lerp(Color("dfeef8"), clampf(n * 1.8 + 0.25, 0, 1))
		if kind == "barn":
			if y > 330 + n * 20: c = Color("6a9a48").darkened(n * 0.3)
			if x > 380 and x < 570 and y > 210 and y < 380: c = Color("a83a2c")
			if y > 140 and y <= 210 and absf(x - 475) < 36 + (y - 140) * 1.05: c = Color("5a4640")
			if absf(x - 475) < 34 and y > 290 and y < 380: c = Color("f0e8d8")
		elif kind == "sea": c = Color("1f6a94").lerp(Color("6ec4cc"), clampf(ns.get_noise_2d(x * 0.7, y * 4.0) * 1.6 + 0.4, 0, 1))
		im.set_pixel(x, y, c)
	var s := 48
	for y in h: for x in w: # the cuts, with a knob in the middle of each side
		var cx := (x + s / 2) / s * s
		var cy := (y + s / 2) / s * s
		var kx := Vector2(x - cx - 5, y - (y / s * s + s / 2)).length()
		var ky := Vector2(x - (x / s * s + s / 2), y - cy - 5).length()
		var cut := absf(kx - 9) < 1.2 and x >= cx - 2 or absf(ky - 9) < 1.2 and y >= cy - 2
		if absi(x - cx) < 1 and absi(y % s - s / 2) > 7 or absi(y - cy) < 1 and absi(x % s - s / 2) > 7: cut = true
		if cut: im.set_pixel(x, y, im.get_pixel(x, y).darkened(0.4))
		var o_ := Vector2(x, y) - Vector2(hole * s) - Vector2(s, s) / 2
		var in_ := absf(o_.x) < s / 2.0 and absf(o_.y) < s / 2.0 or (o_ - Vector2(s / 2.0 + 5, 0)).length() < 9 or (o_ - Vector2(0, s / 2.0 + 5)).length() < 9
		if in_ and (o_ + Vector2(s / 2.0 - 5, 0)).length() < 9 or in_ and (o_ + Vector2(0, s / 2.0 - 5)).length() < 9: in_ = false
		if in_: im.set_pixel(x, y, Color("3a2416") if o_.y > -s / 2.0 + 6 else Color("1c100a"))
	return ImageTexture.create_from_image(im)

func tabled(id: String, kind: String, hole: Vector2i, wood: Color, round_: Callable) -> void:
	world_(Vector3(0, 9, 5.5), Vector3(0, 0, 0.0), 2.7)
	var m := Kit.Mesher.new()
	m.box(Vector3(0, -0.1, 0), Vector3(12, 0.2, 12), wood)
	for i in 14: m.box(Vector3(0, 0.0, -4.2 + i * 0.62), Vector3(12, 0.012, 0.02), wood.darkened(0.3))
	mesh(m)
	flat(puzzle(kind, hole), Vector3(0, 0.03, 0), Vector2(2.7, 1.8), Vector3(-90, 0, 0))
	round_.call()
	keep(id, await got())

func box_(at: Vector3, s: Vector3, c: Color) -> void:
	var m := Kit.Mesher.new()
	m.box(at, s, c)
	mesh(m)

func want(id: String) -> bool: return only.is_empty() or id in only

func auto() -> void: pass
func _draw() -> void: pass

func _ready() -> void:
	super()
	for a in OS.get_cmdline_user_args(): if a.begins_with("--only="): only = a.get_slice("=", 1).split(",")
	Controls.set_up()
	await fr(3)
	if want("ew_g1"): await glass("ew_g1", 1.0, Color("8c4a38"), "LIBRARY", func() -> void:
		for i in 3: put("bigshelf", -1.7 + i * 1.7, -1.6, 0, 1.0, {}, 0.4))
	if want("ew_g2"): await glass("ew_g2", -1.0, Color("7a2f2a"), "CIRCUIT BARN", func() -> void:
		for i in 3: put("tv", -1.3 + i * 1.3, -1.0, 0, 1.1, {}, 0.5))
	if want("ew_g3"): await glass("ew_g3", 1.0, Color("3a7a84"), "THE GREASY COMET", func() -> void:
		put("booth", -0.9, -1.2, 0, 1.0, {}, 0.4)
		put("booth", 1.1, -1.2, 0, 1.0, {}, 0.4))
	if not only.is_empty() and not Array(only).any(func(k: String) -> bool: return k.begins_with("ew_f")): pass
	else: await face_()
	if want("ew_f1"):
		room(Color("4a8a8c"))
		counter(Color("a83a34"))
		framed(Vector3(0.62, 1.95, -0.5))
		var m := Kit.Mesher.new()
		m.box(Vector3(-0.95, 1.12, 0.2), Vector3(0.62, 0.5, 0.5), Color("8a8f96")).box(Vector3(-0.95, 1.45, 0.1), Vector3(0.5, 0.2, 0.2), Color("2a3a34")) # the register
		for r in 3: for c in 4: m.box(Vector3(-1.13 + c * 0.12, 1.02 + r * 0.1, 0.46), Vector3(0.08, 0.06, 0.03), Color("f0ece0"))
		m.box(Vector3(-0.35, 2.05, -0.52), Vector3(0.5, 0.66, 0.03), Color("f4f0e4")).box(Vector3(-0.35, 2.28, -0.5), Vector3(0.5, 0.2, 0.03), Color("c8443a")) # the calendar
		for r in 4: for c in 6: m.box(Vector3(-0.54 + c * 0.075, 2.12 - r * 0.09, -0.5), Vector3(0.045, 0.05, 0.02), Color("9aa0a4"))
		m.cyl(Vector3(0.75, 0.9, 0.35), 0.36, 0.42, 0.12, Color("b9bec4"), 0, 0, 24).cyl(Vector3(0.75, 0.99, 0.35), 0.4, 0.36, 0.12, Color("d09a50"), 0, 0, 24)
		for i in 3: m.box(Vector3(0.12 + i * 0.07, 1.06, 0.3), Vector3(0.05, 0.36, 0.26), [Color("d8c49a"), Color("c8a060"), Color("e0d0b0")][i])
		mesh(m)
		keep("ew_f1", await got())
	if want("ew_f2"):
		room(Color("a88ea0"))
		counter(Color("7a4a34"), Color("e8dcc4"))
		framed(Vector3(0.1, 1.29, 0.1))
		for i in 4: put("gnome", [-1.35, -0.75, 0.85, 1.4][i], 0.35, [20, -10, 15, -25][i], 0.7, {}, 0.88)
		for i in 3: box_(Vector3(-1.1 + i * 1.1, 2.24, -0.52), Vector3(0.5, 0.36, 0.04), Color("6a4a30"))
		for i in 3: box_(Vector3(-1.1 + i * 1.1, 2.24, -0.5), Vector3(0.42, 0.28, 0.04), [Color("7aa884"), Color("d8b46a"), Color("88a8c0")][i])
		keep("ew_f2", await got())
	if want("ew_f3"):
		room(Color("c8b48a"))
		counter(Color("3a5a88"), Color("c8ccd0"))
		framed(Vector3(-0.5, 1.29, 0.15))
		var m := Kit.Mesher.new()
		for i in 4: m.cyl(Vector3(0.35 + i * 0.3, 1.1, 0.3), 0.12, 0.12, 0.42, Color("a8382c") if i % 2 else Color("6a3020"), 0, 0, 16).cyl(Vector3(0.35 + i * 0.3, 1.33, 0.3), 0.13, 0.13, 0.05, Color("e8c040"), 0, 0, 16)
		for i in 6: m.box(Vector3(-1.45 + i * 0.09, 1.02, 0.5), Vector3(0.05, 0.2, 0.05), [Color("d83a3a"), Color("3a8ad8"), Color("e8c040")][i % 3])
		for r in 2: for i in 9: m.box(Vector3(-1.6 + i * 0.4, 1.88 + r * 0.46, -0.45), Vector3(0.3, 0.3, 0.12), [Color("d8533a"), Color("f0ece0"), Color("3a7a5a"), Color("e8b830")][(i + r * 3) % 4])
		for r in 2: m.box(Vector3(0, 1.7 + r * 0.46, -0.45), Vector3(9, 0.04, 0.3), Color("e8e4d8"))
		mesh(m)
		keep("ew_f3", await got())
	if want("ew_p1"): await tabled("ew_p1", "barn", Vector2i(4, 2), Color("9a6a3c"), func() -> void:
		box_(Vector3(1.55, 0.05, -0.95), Vector3(0.6, 0.1, 0.42), Color("3a5a78"))
		box_(Vector3(-1.62, 0.04, 0.6), Vector3(0.36, 0.05, 0.5), Color("a83a34")))
	if want("ew_p2"): await tabled("ew_p2", "sky", Vector2i(8, 5), Color("5a7a5c"), func() -> void:
		for q: Array in [[-1.6, -0.7], [1.62, 0.3]]:
			var m := Kit.Mesher.new()
			m.cyl(Vector3(q[0], 0.08, q[1]), 0.15, 0.13, 0.16, Color("f0ece0"), 0, 0, 20).cyl(Vector3(q[0], 0.15, q[1]), 0.12, 0.12, 0.03, Color("5a3a20"), 0, 0, 20)
			mesh(m))
	if want("ew_p3"): await tabled("ew_p3", "sea", Vector2i(11, 3), Color("b8a48a"), func() -> void:
		var m := Kit.Mesher.new() # a dog's nose and paws
		for s in [-1, 1]: m.ball(Vector3(-0.7 + s * 0.27, 0.07, 0.98), Vector3(0.14, 0.09, 0.17), Color("a87848"))
		m.ball(Vector3(-0.7, 0.16, 1.22), Vector3(0.24, 0.2, 0.3), Color("b88a56")).ball(Vector3(-0.7, 0.27, 0.98), Vector3(0.07, 0.05, 0.05), Color("1c1412"))
		mesh(m))
	await decoys()
	await lights()
	print("ALL DONE")
	get_tree().quit()

func ground(c := Color("6a8a54")) -> void: box_(Vector3(0, -0.05, 0), Vector3(30, 0.1, 30), c)

func decoys() -> void:
	if want("ew_d_pie"):
		world_(Vector3(0, 7, 6), Vector3(0, 0, 0), 1.7)
		box_(Vector3(0, -0.05, 0), Vector3(9, 0.1, 9), Color("4a8a8c"))
		var m := Kit.Mesher.new()
		m.cyl(Vector3(0, 0.06, 0), 0.52, 0.64, 0.12, Color("b9bec4"), 0, 0, 32).cyl(Vector3(0, 0.1, 0), 0.54, 0.54, 0.05, Color("8a2f36"), 0, 0, 32)
		for q in 9: m.ball(Vector3(cos(q * 0.45 + 2.2) * 0.55, 0.13, sin(q * 0.45 + 2.2) * 0.55), Vector3(0.1, 0.06, 0.1), Color("d8a45a"))
		for s in [-1, 1]:
			var x: float = s * 0.24 + 0.1
			m.box(Vector3(x, 0.17, 0.28), Vector3(0.05, 0.03, 0.8), Color("e8ecf0")).box(Vector3(x, 0.17, -0.16), Vector3(0.17, 0.03, 0.07), Color("e8ecf0"))
			for k in 4: m.box(Vector3(x - 0.066 + k * 0.044, 0.17, -0.3), Vector3(0.022, 0.03, 0.24), Color("e8ecf0"))
		mesh(m)
		keep("ew_d_pie", await got())
	if want("ew_d_klaus"):
		world_(Vector3(0, 2.6, 8), Vector3(0, 0.42, 0), 1.5)
		ground()
		put("gnome", 0, 0, 8)
		put("flowerbed", -1.0, -1.0); put("flowerbed", 1.0, -1.0); put("tuft", 0.7, 0.3)
		keep("ew_d_klaus", await got())
	if want("ew_d_ranch"):
		world_(Vector3(0, 3.0, 10), Vector3(0, 1.0, 0), 3.6, Color("1c2440"), true)
		ground(Color("4a4e58"))
		put("cow", 0.5, 0.2, 60)
		var m := Kit.Mesher.new() # it buttons down the back
		m.box(Vector3(0, 0.98, -0.12), Vector3(0.66, 0.66, 1.3), Color("a8875a")).box(Vector3(0, 0.6, -0.12), Vector3(0.74, 0.2, 1.36), Color("987848"))
		for i in 5: m.ball(Vector3(0, 1.32, -0.66 + i * 0.26), Vector3(0.04, 0.03, 0.04), Color("3a2a1c"))
		var coat := SpyGames.stand(v, Kit.show(m.done()), 0.5, 0.2, 60)
		coat.position.y = 1000.0
		box_(Vector3(-1.6, 0.4, 0), Vector3(0.5, 0.8, 0.5), Color("d8d4c8"))
		box_(Vector3(0, 2.0, -2.2), Vector3(12, 4, 0.2), Color("3a6a70"))
		box_(Vector3(-1.2, 1.1, -2.05), Vector3(1.1, 2.2, 0.1), Color("8a8f96"))
		put("fedora", 1.05, 0.95, 60, 1.2, {}, 1.32)
		keep("ew_d_ranch", await got())
	if want("ew_d_crow"):
		world_(Vector3(0, 3.0, 10), Vector3(0, 1.25, 0), 3.4, Color("d8c8a8"))
		ground(Color("a89048"))
		for i in 9: put("corn", -3.2 + i * 0.8, -1.6 - i % 2 * 0.5)
		put("scarecrow", 0, 0)
		put("fedora", 0, 0.02, 0, 1.25, {}, 1.98)
		keep("ew_d_crow", await got())
	if want("ew_d_loaf"):
		world_(Vector3(0, 5, 6), Vector3(0, 0.1, 0), 1.6)
		box_(Vector3(0, -0.05, 0), Vector3(9, 0.1, 9), Color("d8c49a"))
		var m := Kit.Mesher.new()
		m.cyl(Vector3(0, 0.03, 0), 0.82, 0.7, 0.05, Color("f4f2ea"), 0, 0, 36).ball(Vector3(-0.1, 0.18, 0), Vector3(0.5, 0.22, 0.27), Color("7a4226")).ball(Vector3(-0.1, 0.28, 0), Vector3(0.46, 0.14, 0.2), Color("a82a1c"))
		for i in 2: m.box(Vector3(0.44 + i * 0.12, 0.09, 0.05), Vector3(0.06, 0.02, 0.36), Color("8a5030"))
		mesh(m)
		keep("ew_d_loaf", await got())
	if want("ew_d_gasman"):
		world_(Vector3(0, 6, 5), Vector3(0, 0, 0), 1.5)
		box_(Vector3(0, -0.05, 0), Vector3(9, 0.1, 9), Color("7a5436"))
		var m := Kit.Mesher.new()
		m.box(Vector3(0, 0.05, 0), Vector3(1.6, 0.1, 0.62), Color("d8d0b8"))
		for r in 4: for c in 13: m.box(Vector3(-0.7 + c * 0.113 + r * 0.02, 0.12, -0.21 + r * 0.13), Vector3(0.09, 0.05, 0.1), Color("f0ead8"))
		m.ball(Vector3(0.42, 0.3, 0.82), Vector3(0.26, 0.18, 0.3), Color("e0b090")).box(Vector3(0.42, 0.28, 1.2), Vector3(0.5, 0.36, 0.5), Color("a8946a"))
		for i in 6: m.ball(Vector3(0.36 - i * 0.012, 0.3 - i * 0.018, 0.56 - i * 0.07), Vector3(0.065, 0.065, 0.07), Color("e0b090"))
		mesh(m)
		keep("ew_d_gasman", await got())
	if want("ew_d_snooze"):
		world_(Vector3(0, 2.2, 8), Vector3(0, 0.42, 0), 1.5, Color("3a3644"))
		box_(Vector3(0, -0.1, 0), Vector3(9, 0.2, 2), Color("7a5a3a"))
		box_(Vector3(0, 1.5, -1), Vector3(9, 5, 0.1), Color("4a5a64"))
		var m := Kit.Mesher.new()
		m.box(Vector3(0, 0.28, 0), Vector3(1.3, 0.54, 0.5), Color("2a2a30")).box(Vector3(0, 0.3, 0.24), Vector3(1.08, 0.36, 0.05), Color("120808")).box(Vector3(0, 0.58, 0), Vector3(0.6, 0.07, 0.24), Color("8a8f96"))
		var seg := {"2": "abged", ":": "", "0": "abcdef", "9": "abcdfg"}
		var x := -0.36
		for ch in "2:09":
			for s in seg[ch]:
				var q: Array = {"a": [0, 0.13, 1], "g": [0, 0, 1], "d": [0, -0.13, 1], "f": [-0.07, 0.065, 0], "b": [0.07, 0.065, 0], "e": [-0.07, -0.065, 0], "c": [0.07, -0.065, 0]}[s]
				m.box(Vector3(x + q[0], 0.3 + q[1], 0.28), Vector3(0.12, 0.028, 0.02) if q[2] else Vector3(0.028, 0.11, 0.02), Color("ff4a3a"), 0, 1.0)
			if ch == ":": for s in [-1, 1]: m.box(Vector3(x, 0.3 + s * 0.06, 0.28), Vector3(0.03, 0.03, 0.02), Color("ff4a3a"), 0, 1.0)
			x += 0.17 if ch == ":" else 0.24 if ch != "2" else 0.19
		mesh(m)
		keep("ew_d_snooze", await got())

## A street in the middle of the night: dark one way, and every porch he's been past lit up.
func lights() -> void:
	for n in 3:
		var id := "ew_l%d" % (n + 1)
		if not want(id): continue
		world_(Vector3(0, 6.5, 14), Vector3(0, 1.2, 0), [6.4, 6.4, 5.0][n], Color("0c1020"), true)
		for c in v.get_children():
			if c is WorldEnvironment: c.environment.ambient_light_energy = 0.32
			elif c is DirectionalLight3D: c.light_energy = 0.22
		var m := Kit.Mesher.new()
		m.box(Vector3(0, -0.05, 0), Vector3(30, 0.1, 20), Color("3a5238")).box(Vector3(0, 0.0, 3.2), Vector3(30, 0.06, 2.6), Color("33363e")).box(Vector3(0, 0.02, 1.5), Vector3(30, 0.08, 0.7), Color("8a8c90"))
		var on: Array = [[true, true, false], [true, false, false], [false, true, false]][n]
		for i in 3:
			var x: float = -3.1 + i * 3.1
			var wall: Color = [Color("b8a890"), Color("8aa0a8"), Color("b08a80"), Color("a8b090")][(i + n) % 4]
			m.box(Vector3(x, 1.0, -1.6), Vector3(2.5, 2.0, 1.6), wall).box(Vector3(x, 2.15, -1.6), Vector3(2.8, 0.35, 1.9), Color("4a3a3a")).box(Vector3(x, 2.45, -1.6), Vector3(1.9, 0.35, 1.2), Color("4a3a3a"))
			m.box(Vector3(x, 0.75, -0.78), Vector3(0.6, 1.3, 0.06), Color("6a3a2c")).box(Vector3(x, 0.08, -0.45), Vector3(1.2, 0.16, 0.7), Color("8a7a68")).box(Vector3(x, 0.03, 0.55), Vector3(0.6, 0.05, 1.4), Color("7a7c80"))
			for s in [-1, 1]: m.box(Vector3(x + s * 0.8, 1.05, -0.78), Vector3(0.5, 0.6, 0.05), Color("1c2230"))
			m.ball(Vector3(x + 0.42, 1.32, -0.7), Vector3(0.09, 0.12, 0.09), Color("ffe2a0") if on[i] else Color("4a4a50"), 0, 1.6 if on[i] else 0.0)
			if on[i]:
				var o_ := OmniLight3D.new()
				o_.light_color = Color("ffc870")
				o_.light_energy = 3.2
				o_.omni_range = 3.4
				o_.position = Vector3(x + 0.35, 1001.4, 0.0)
				v.add_child(o_)
		mesh(m)
		put(["mailbox", "hydrant", "tree"][n], -1.5, 1.1)
		put("bush", 1.6, -0.3)
		keep(id, await got())

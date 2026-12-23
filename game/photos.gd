class_name Photos
## His photographs, kept as real pictures: whatever was on the screen, with his thumb in the corner.
## Odd things are kept under their own name. The rest are "own" ones, and only the newest stay.

const DIR := "user://photos"
const KEEP := 12
const SKIN := Color("cf957b")

static var _kept := {} # pictures already read from the disk


static func path(id: String) -> String:
	return "%s/%s.png" % [DIR, id]


## What the camera sees, as a small picture. Null when nothing is being drawn.
static func look(st: Stage, at: Vector3) -> Image:
	if DisplayServer.get_name() == "headless":
		return null
	var im := st.view.get_texture().get_image()
	if im == null or im.is_empty():
		return null
	var dot := st.view.size.y / st.zoom # dots to a metre
	var tall := mini(roundi(dot * 4.4), im.get_height())
	var s := Vector2i(mini(roundi(tall * 1.25), im.get_width()), tall)
	var mid := Vector2i(st.cam.unproject_position(at + Vector3(0, 0.7, 0)))
	im = im.get_region(Rect2i((mid - s / 2).clamp(Vector2i.ZERO, im.get_size() - s), s))
	if im.is_compressed():
		im.decompress()
	im.convert(Image.FORMAT_RGB8)
	if im.get_height() > 260:
		im.resize(roundi(260 * 1.25), 260, Image.INTERPOLATE_LANCZOS)
	return im


## It's always there. He's stopped seeing it.
static func thumb(im: Image, seed_: int) -> void:
	var w := im.get_width()
	var h := im.get_height()
	var left := seed_ % 2 == 0
	var tip := Vector2(w * (0.13 + seed_ % 5 * 0.012), h * (0.8 - seed_ % 7 * 0.012))
	var root := Vector2(-w * 0.05, h * 1.12)
	var fat := h * 0.115
	for y in range(int(h * 0.5), h):
		for x in int(w * 0.4):
			var p := Vector2(x, y)
			var d := p.distance_to(Geometry2D.get_closest_point_to_segment(p, tip, root)) / fat
			if d > 1.1: continue
			var c := SKIN.lightened(clampf((0.5 - d) * 0.22, 0.0, 1.0)).darkened(clampf((d - 0.55) * 0.5, 0.0, 0.6))
			var nail := (p - tip).rotated(-(root - tip).angle()) / fat
			if Vector2((nail.x - 0.05) / 0.62, (nail.y + 0.22) / 0.5).length() < 1.0:
				c = c.lerp(Color("f0c4b0"), 0.55)
			var px := w - 1 - x if left else x
			im.set_pixel(px, y, im.get_pixel(px, y).lerp(c, smoothstep(1.1, 0.85, d)))


static func keep(im: Image, id: String) -> void:
	DirAccess.make_dir_recursive_absolute(DIR)
	thumb(im, absi(id.hash()))
	im.save_png(path(id))
	_kept.erase(id)
	if id.begins_with("own"):
		G.looked[id] = true
		for old: String in own().slice(KEEP):
			G.looked.erase(old)
			DirAccess.remove_absolute(path(old))
			_kept.erase(old)


## The ones of nothing much, newest first. The name says when, where and who.
static func own() -> Array:
	var l := G.looked.keys().filter(func(k: String) -> bool: return k.begins_with("own~"))
	l.sort()
	l.reverse()
	return l


static func own_name(where: String, who: String) -> String:
	return "own~%015d~%s~%s" % [int(Time.get_unix_time_from_system() * 1000.0), where, who.uri_encode()]


static func tex(id: String) -> Texture2D:
	if not _kept.has(id):
		var im: Image = Image.load_from_file(path(id)) if FileAccess.file_exists(path(id)) else null
		_kept[id] = ImageTexture.create_from_image(im) if im and not im.is_empty() else null
	return _kept[id]


## Every photo there is, then every one there isn't.
static func all() -> Array:
	return G.photos + own() + Story.ODDITIES.keys().filter(func(k: String) -> bool: return k not in G.photos)


static func words(id: String) -> Array:
	if id.begins_with("own"):
		var q := id.split("~")
		var who := q[3].uri_decode() if q.size() > 3 else ""
		if who != "":
			return [who, WHO[absi(id.hash()) % WHO.size()]]
		return ["Nothing weird", PLAIN[absi(id.hash()) % PLAIN.size()]]
	if id in G.photos:
		return ["Oddity %d" % (G.photos.find(id) + 1), Story.ODDITIES.get(id, "")]
	return ["Something odd", rough(id)]


const WHO := ["They blinked. Or they were TOLD to blink.", "Acting natural. A little TOO natural.", "They said \"cheese\". Nobody ASKED them to say cheese.", "I said it was for a school project. I'm thirty four.", "Front view. I'll need the side, the back, and the back again."]
const PLAIN := ["For comparison.", "Look closely. No, closer. There. Nothing.", "Ordinary. On the SURFACE.", "I'll know why I took it in about eleven years.", "Mostly thumb. Some of my best work."]


static func rough(id: String) -> String:
	if id in ["gnome0", "duckpond", "stevebox", "dinerfridge", "jukebox", "stevetoilet", "momdresser"]:
		return "It's right here in town. Get close and press %s." % Controls.key("photo")
	if id in ["cowstack", "sorry", "cow46"]:
		return "It's on a farm, looking innocent."
	return "It isn't in town. It might not be in the COUNTY."


## A white card with the picture on it, turned a little.
static func card(c: CanvasItem, at: Vector2, w: float, id: String, turn := 0.0, back := false) -> void:
	var s := Vector2(w, w * 0.8)
	var b := w * 0.05
	c.draw_set_transform(at, turn)
	c.draw_rect(Rect2(-s / 2 - Vector2(b, b) + Vector2(b, b) * 0.6, s + Vector2(b * 2, b * 4)), Color(0, 0, 0, 0.35))
	c.draw_rect(Rect2(-s / 2 - Vector2(b, b), s + Vector2(b * 2, b * 4)), Color("efe9dc") if not back else Color("3a3d3f"))
	var t := tex(id)
	if t and not back:
		c.draw_texture_rect(t, Rect2(-s / 2, s), false)
	else:
		c.draw_rect(Rect2(-s / 2, s), Color("1d2022"))
	c.draw_set_transform(Vector2.ZERO)


## They dry on a line along the basement wall, over the desk.
static func line(p: Place) -> void:
	var old := p._still.get_node_or_null("photo_line")
	if old:
		old.name = "gone"
		old.queue_free()
	var l := (G.photos + own()).filter(func(id: String) -> bool: return tex(id) != null).slice(0, 20)
	if l.is_empty():
		return
	var n := Node3D.new()
	n.name = "photo_line"
	n.position = Vector3(1.4, 0, 1.11)
	n.set_meta("size", Vector3(8.2, 2.5, 0.05))
	n.set_meta("wall", true)
	p._still.add_child(n)
	var red := StandardMaterial3D.new()
	red.albedo_color = Color("c03028")
	red.roughness = 1.0
	var white: StandardMaterial3D = red.duplicate()
	white.albedo_color = Color("e6dfd0")
	var sag := func(x: float) -> float: return 2.42 - 0.12 * sin(fmod(x, 2.75) / 2.75 * PI)
	for i in 32:
		var a := Vector3(i * 0.2578, sag.call(i * 0.2578), 0)
		var b := Vector3((i + 1) * 0.2578, sag.call((i + 1) * 0.2578), 0)
		var m := MeshInstance3D.new()
		var q := BoxMesh.new()
		q.size = Vector3(a.distance_to(b), 0.02, 0.012)
		m.mesh = q
		m.material_override = red
		m.position = (a + b) / 2
		m.rotation.z = (b - a).angle_to(Vector3.RIGHT) * signf(b.y - a.y)
		m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		n.add_child(m)
	for i in l.size():
		var x := 0.25 + i * 0.4
		var tilt := sin(i * 5.1) * 0.09
		var y: float = sag.call(x) - 0.19
		for k in 2: # the card, then what's on it
			var m := MeshInstance3D.new()
			var q := QuadMesh.new()
			q.size = Vector2(0.37, 0.35) if k == 0 else Vector2(0.33, 0.264)
			m.mesh = q
			if k == 0: m.material_override = white
			else:
				var pic := StandardMaterial3D.new()
				pic.albedo_texture = tex(l[i])
				pic.roughness = 1.0
				pic.metallic_specular = 0.0
				m.material_override = pic
			m.position = Vector3(x, y + (0.02 if k else 0.0), 0.006 + k * 0.006)
			m.rotation.z = tilt
			m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			n.add_child(m)


## One of them, held up to the light.
class Page extends Mini:
	func auto() -> void:
		end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25:
			return
		if e.is_action_pressed("g_use") or e.is_action_pressed("g_back") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			end()

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.8))
		var on := 1.0 - pow(1.0 - clampf(t * 4.0, 0.0, 1.0), 3.0)
		Photos.card(self, Vector2(size.x / 2, size.y / 2 - 50.0 + (1.0 - on) * 60.0), 680.0, o.id, -0.015)
		middle(Vector2(size.x / 2, size.y / 2 + 286.0), Photos.words(o.id)[1], 25, Color("2a2420"), Kit.hand)
		middle(Vector2(size.x / 2, size.y / 2 + 350.0), "%s puts it back" % Controls.key("use"), 21, UI.DIM)

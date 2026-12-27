class_name PocketPics
extends RefCounted
## A small picture of everything that goes in the coat: what he's found, what the story gave him, and his hats. Each is built the way
## things in the world are, about one unit across, and photographed once. A new find, or a new thing in G.ITEMS, needs one in
## _build(), and the robot of extras/uses.gd says so when it hasn't got one.

const PX := 58 # across, and as many dots as it's drawn with

var m := Kit.Mesher.new()


## Draws it with its middle at `at`. The first time on a page it's built; it's gone again when the page is.
static func draw(on: CanvasItem, at: Vector2, id: String, big := 1.0) -> void:
	var v: SubViewport = on.get_node_or_null(_name(id))
	if v == null:
		v = _shoot(id)
		if v == null: return
		on.add_child(v)
		_still(v)
	on.draw_texture_rect(v.get_texture(), Rect2(at - Vector2(PX, PX) * big / 2, Vector2(PX, PX) * big), false)


## A few frames, and then that's the picture. Not only one: the first can come out with pieces missing.
static func _still(v: SubViewport) -> void:
	for i in 5:
		await Game.me.get_tree().process_frame
		if not is_instance_valid(v): return
	v.render_target_update_mode = SubViewport.UPDATE_DISABLED


static func has(id: String) -> bool: return PocketPics.new()._build(id)


static func _name(id: String) -> String: return "pic_" + id.replace(":", "_")


static func _shoot(id: String) -> SubViewport:
	var p := PocketPics.new()
	if not p._build(id): return null
	var v := SubViewport.new()
	v.name = _name(id)
	v.size = Vector2i(PX, PX)
	v.own_world_3d = true
	v.transparent_bg = true
	v.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	v.render_target_update_mode = SubViewport.UPDATE_ALWAYS # see _still()
	var e := Environment.new()
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color("c4d0dc")
	e.ambient_light_energy = 0.8
	var we := WorldEnvironment.new()
	we.environment = e
	v.add_child(we)
	var s := DirectionalLight3D.new()
	s.rotation_degrees = Vector3(-36, 38, 0)
	s.light_color = Color("ffeccc")
	s.light_energy = 1.0
	v.add_child(s)
	var paint := StandardMaterial3D.new() # not the town's: that one has dark corners, snow, and walls that open up
	paint.vertex_color_use_as_albedo = true
	paint.vertex_color_is_srgb = true
	paint.roughness = 1.0
	paint.metallic_specular = 0.0
	var o := MeshInstance3D.new()
	o.mesh = p.m.done()
	o.material_override = paint
	v.add_child(o)
	var eye := Camera3D.new()
	eye.projection = Camera3D.PROJECTION_ORTHOGONAL
	eye.size = 1.05
	eye.position = Vector3(0, 0.54, 2)
	eye.rotation_degrees.x = -15
	v.add_child(eye)
	return v


# ================================================================ what they're made of

## How the whole thing is turned, and where it is, from here on.
func _turn(x := 0.0, y := 0.0, z := 0.0, at := Vector3.ZERO, big := 1.0) -> void: m.at(at, Vector3(x, y, z), Vector3.ONE * big)

func _box(x: float, y: float, z: float, w: float, h: float, d: float, c: String) -> void: m.box(Vector3(x, y, z), Vector3(w, h, d), Color(c))

func _soft(x: float, y: float, z: float, w: float, h: float, d: float, r: float, c: String) -> void: m.soft(Vector3(x, y, z), Vector3(w, h, d), r, Color(c))

func _ball(x: float, y: float, z: float, rx: float, ry: float, rz: float, c: String) -> void: m.ball(Vector3(x, y, z), Vector3(rx, ry, rz), Color(c))

## Standing up: the middle of its foot, how wide there, how wide at the top, how tall.
func _cyl(x: float, y: float, z: float, r: float, r2: float, h: float, c: String) -> void: m.cyl(Vector3(x, y, z), r, r2, h, Color(c), 0, 0.0, 18)

func _bar(x: float, y: float, x2: float, y2: float, r: float, c: String, z := 0.0, z2 := 0.0, r2 := -1.0) -> void: m.bar(Vector3(x, y, z), Vector3(x2, y2, z2), r, Color(c), 0, 0.0, 8, r2)

## A coin, seen from the front.
func _disc(x: float, y: float, z: float, r: float, thick: float, c: String, r2 := -1.0) -> void:
	var was := m.xf
	m.xf = was * Transform3D(Basis.from_euler(Vector3(PI / 2, 0, 0)), Vector3(x, y, z - thick / 2))
	m.cyl(Vector3.ZERO, r, r if r2 < 0 else r2, thick, Color(c), 0, 0.0, 20)
	m.xf = was

## Part of a ring, seen from the front, from one angle to another.
func _ring(x: float, y: float, r: float, thick: float, c: String, from := 0.0, to := 360.0, z := 0.0) -> void:
	var n := maxi(4, int(absf(to - from) / 24.0))
	for i in n:
		var a := deg_to_rad(lerpf(from, to, float(i) / n))
		var b := deg_to_rad(lerpf(from, to, float(i + 1) / n))
		_bar(x + cos(a) * r, y + sin(a) * r, x + cos(b) * r, y + sin(b) * r, thick, c, z, z)

## A sheet of paper, a little off straight, with so many lines on it.
func _paper(w: float, h: float, c: String, lines := 0, ink := "6a6458", turn := 7.0) -> void:
	_turn(-6, 14, turn)
	_box(0, 0, 0, w, h, 0.02, c)
	for i in lines: _box(-w * (0.0 if i < lines - 1 else 0.14), h * (0.34 - 0.68 * i / maxf(1, lines - 1)), 0.014, w * (0.74 if i < lines - 1 else 0.46), 0.035, 0.01, ink)

func _keys(c: String, tag := "") -> void:
	_turn(0, 0, -45)
	_ring(0, 0.26, 0.15, 0.05, c)
	_bar(0, 0.1, 0, -0.44, 0.045, c)
	_box(0.1, -0.38, 0, 0.16, 0.07, 0.06, c)
	_box(0.08, -0.24, 0, 0.12, 0.07, 0.06, c)
	if tag == "": return
	_turn()
	_bar(0.16, 0.2, 0.2, -0.04, 0.014, "e8e4d8", 0.06, 0.08)
	_box(0.21, -0.2, 0.08, 0.27, 0.32, 0.03, tag)
	_box(0.21, -0.17, 0.1, 0.17, 0.04, 0.01, "3a3a40")

func _tapes(shell: String, paper: String, ink: String) -> void:
	_turn(-14, 24, 5)
	_box(0, 0, 0, 0.84, 0.54, 0.11, shell)
	_box(0, 0.05, 0.06, 0.7, 0.32, 0.01, paper)
	_box(0, 0.15, 0.067, 0.56, 0.035, 0.01, ink)
	_box(0, -0.01, 0.067, 0.5, 0.14, 0.01, "2a2c32")
	for x: float in [-0.16, 0.16]: _disc(x, -0.01, 0.075, 0.06, 0.01, "f0f0f0")

func _tin(c: String, label: String) -> void:
	_turn(0, 0, 6)
	_cyl(0, -0.36, 0, 0.27, 0.27, 0.7, c)
	if label != "": _cyl(0, -0.28, 0, 0.276, 0.276, 0.54, label)
	_cyl(0, 0.34, 0, 0.285, 0.285, 0.03, "e4e8ea")
	_cyl(0, 0.37, 0, 0.24, 0.24, 0.004, "9aa4aa")

func _battery(x: float, c: String, top: String) -> void:
	_cyl(x, -0.36, 0, 0.14, 0.14, 0.46, c)
	_cyl(x, 0.1, 0, 0.14, 0.14, 0.2, top)
	_cyl(x, 0.3, 0, 0.055, 0.055, 0.07, "d8dce0")

func _candle(c: String, stripe: String) -> void:
	_turn(0, 0, 14)
	_cyl(0, -0.42, 0, 0.09, 0.09, 0.56, c)
	for i in 3: _cyl(0, -0.34 + i * 0.17, 0, 0.095, 0.095, 0.06, stripe)
	_bar(0, 0.13, 0.01, 0.22, 0.016, "2a2420")

func _socks(c: String, a: String, b: String, toe: String) -> void:
	_turn(0, 0, 0, Vector3(0.1, 0.02, 0))
	_soft(0, 0.12, 0, 0.27, 0.56, 0.2, 0.09, c)
	_soft(-0.14, -0.24, 0, 0.54, 0.24, 0.2, 0.1, c)
	_box(0, 0.28, 0, 0.285, 0.05, 0.21, a)
	_box(0, 0.18, 0, 0.285, 0.05, 0.21, b)
	_ball(-0.36, -0.24, 0, 0.1, 0.11, 0.105, toe)

func _camera(c: String, stripe: String) -> void:
	_turn(-8, 22, 0)
	_soft(0, -0.03, 0, 0.82, 0.54, 0.24, 0.06, c)
	_box(0, -0.2, 0.125, 0.82, 0.07, 0.01, stripe)
	_disc(0, -0.03, 0.15, 0.2, 0.12, "2a2c32")
	_disc(0, -0.03, 0.22, 0.12, 0.02, "6a9ab8")
	_box(-0.27, 0.15, 0.125, 0.18, 0.1, 0.02, "f4f0d8")
	_box(0.27, 0.27, 0, 0.14, 0.06, 0.1, "d83a34")

func _wrench(x: float, y: float, turn: float, c: String) -> void:
	var was := m.xf
	m.xf = was * Transform3D(Basis.from_euler(Vector3(0, 0, deg_to_rad(turn))), Vector3(x, y, 0))
	_bar(0, 0, 0, 0.3, 0.045, c)
	_ring(0, 0.38, 0.09, 0.045, c, 130, 410)
	m.xf = was

## Builds it. No, if there's no such thing.
## A whole outfit, folded, with the thing on top that you'd know it by.
func _outfit(id: String) -> void:
	var w: Dictionary = Disguise.WEAR[id]
	var top: String = w.get("vest", w.get("coat", "")) if w.get("vest", w.get("coat", "")) != "" else w.top
	_turn(0, 12, 0)
	_soft(0, -0.34, 0, 0.74, 0.16, 0.5, 0.07, w.get("legs", "4a4a50"))
	_soft(0, -0.18, 0, 0.72, 0.18, 0.5, 0.08, top)
	match id:
		"hv":
			for x: float in [-0.2, 0.2]: _box(x, -0.085, 0.0, 0.08, 0.02, 0.5, "f0f0d8")
			_ball(0, 0.02, 0, 0.25, 0.22, 0.25, "f4f0e4")
			_cyl(0, -0.06, 0.03, 0.31, 0.31, 0.04, "f4f0e4")
		"st":
			_soft(0, -0.1, 0.05, 0.5, 0.06, 0.4, 0.03, w.bib)
			_box(0, 0.02, 0, 0.5, 0.16, 0.2, "fbf8ee")
		"dl":
			_box(0, 0.08, 0, 0.44, 0.34, 0.34, "c89a60")
			_box(0, 0.08, 0.175, 0.06, 0.34, 0.01, "e8d8b0")
		"tr":
			_box(0, 0.02, 0, 0.36, 0.22, 0.16, "2a2c32")
			_disc(0, 0.02, 0.12, 0.09, 0.08, "9ab8c8")
		"gu":
			_box(0, 0.0, 0, 0.44, 0.16, 0.36, "2c3c68")
			_box(0, -0.04, 0.22, 0.4, 0.03, 0.14, "14161e")
			_disc(0, 0.04, 0.19, 0.05, 0.02, "e8c84a")
		"sc":
			_ring(0, 0.08, 0.18, 0.025, "3a3e48", -20.0, 200.0, 0.1)
			_disc(0.17, -0.06, 0.12, 0.07, 0.03, "c8d0d8")
		"bw":
			_cyl(0, -0.08, 0, 0.3, 0.3, 0.03, "f0e8c8")
			_cyl(0, -0.05, 0, 0.17, 0.15, 0.2, "f0e8c8")
		"tx":
			_cyl(0, -0.08, 0, 0.27, 0.27, 0.03, "14141a")
			_cyl(0, -0.05, 0, 0.17, 0.19, 0.34, "14141a")
			_cyl(0, -0.03, 0, 0.18, 0.18, 0.06, "8a2a34")


func _build(id: String) -> bool:
	if not Loot.words(id).is_empty() or id in Chores.REWARDS.map(func(r: Array) -> String: return r[0]):
		_hat(id)
		return true
	if id.begins_with("rare:"):
		_turn(0, 0, 0, Vector3(0, -0.3, 0), 2.2)
		Stock.thing(m, id.trim_prefix("rare:"))
		return true
	if id.begins_with("chill:"):
		_turn(0, 0, 0, Vector3(0, -0.3, 0), 2.2)
		Chill.thing(m, id.trim_prefix("chill:"))
		return true
	if id.begins_with("df_"):
		_outfit(id.substr(3))
		return true
	if id.begins_with("gear:"):
		_turn(0, 0, 0, Vector3(0, -0.3, 0), 2.2)
		Gear.thing(m, id.trim_prefix("gear:"))
		return true
	match id.replace("prize:comb", "comb"):
		# ------------------------------------------------ from the arcade
		"prize:ring":
			_turn(0, 20, 0, Vector3(0, -0.1, 0))
			_ring(0, -0.08, 0.24, 0.05, "8a5ab0")
			for i in 4:
				for s: int in [-1, 1]:
					_bar(0, 0.24, s * 0.3, 0.4 - i * 0.1, 0.03, "2a2430", 0.06, 0.06)
					_bar(s * 0.3, 0.4 - i * 0.1, s * 0.4, 0.26 - i * 0.12, 0.025, "2a2430", 0.06, 0.02)
			_ball(0, 0.24, 0.06, 0.17, 0.15, 0.13, "3a3244")
			for s: int in [-1, 1]: _ball(s * 0.06, 0.28, 0.18, 0.035, 0.035, 0.03, "e84838")
		"prize:specs":
			_turn(-8, 18, 6)
			for s: int in [-1, 1]:
				_soft(s * 0.24, 0, -0.03, 0.48, 0.42, 0.04, 0.02, "f4f0e4")
				_disc(s * 0.24, 0, 0, 0.17, 0.02, "e8e0f0")
				for i in 3: _ring(s * 0.24, 0, 0.04 + i * 0.045, 0.012, "d83a4a", 0, 360, 0.02)
				_bar(s * 0.42, 0.04, s * 0.5, 0.06, 0.035, "d8d0c0", 0, -0.4)
			_bar(-0.06, 0.04, 0.06, 0.04, 0.05, "f4f0e4")
		"prize:hand":
			_turn(0, 12, 14)
			_soft(0, 0.16, 0, 0.3, 0.3, 0.1, 0.05, "78d83a")
			for i in 4: _bar(-0.11 + i * 0.075, 0.28, -0.17 + i * 0.115, 0.48, 0.04, "78d83a")
			_bar(-0.13, 0.12, -0.3, 0.22, 0.045, "78d83a")
			_bar(0, 0.04, 0.05, -0.2, 0.025, "a4f06a")
			_bar(0.05, -0.2, -0.04, -0.42, 0.02, "a4f06a")
		# ------------------------------------------------ to eat
		"tender":
			_turn(0, 0, 32)
			_soft(0, 0, 0, 0.78, 0.3, 0.26, 0.13, "e09a48")
			_ball(-0.3, 0.05, 0.04, 0.13, 0.15, 0.14, "ecac5c")
			_ball(0.05, 0.08, 0.06, 0.15, 0.13, 0.12, "f4bc6c")
			_ball(0.3, -0.03, 0.05, 0.14, 0.14, 0.12, "d08a3c")
		"nugget":
			_soft(0, -0.03, 0, 0.56, 0.44, 0.3, 0.2, "e8b060")
			_ball(-0.16, 0.1, 0.06, 0.18, 0.16, 0.14, "f0c078")
			_ball(0.17, -0.1, 0.08, 0.14, 0.12, 0.1, "d89a4c")
		"fizzcan":
			_turn(0, 0, 8)
			_cyl(0, -0.38, 0, 0.24, 0.24, 0.7, "4ad05a")
			_cyl(0, -0.12, 0, 0.246, 0.246, 0.2, "f8f8f0")
			_cyl(0, 0.32, 0, 0.24, 0.19, 0.07, "d0d8dc")
			_cyl(0, 0.385, 0, 0.19, 0.19, 0.01, "8a9298")
		"cookie":
			_turn(62)
			_cyl(0, -0.05, 0, 0.4, 0.37, 0.12, "d89a58")
			for q: Array in [[-0.18, 0.1], [0.12, 0.2], [0.05, -0.08], [-0.1, -0.24], [0.24, -0.12]]: _ball(q[0], 0.08, q[1], 0.06, 0.04, 0.05, "4a2830")
		"jerky":
			_turn(0, 16, 24)
			for i in 5: _box(-0.32 + i * 0.16, 0.03 if i % 2 else -0.02, 0, 0.18, 0.2, 0.08, "8a3a28" if i % 2 else "702a20")
			_box(0.42, 0, 0, 0.06, 0.12, 0.07, "a84a34")
		"lemonbar":
			_turn(8, -28, 0)
			_box(0, -0.14, 0, 0.6, 0.12, 0.46, "d8a860")
			_box(0, 0.02, 0, 0.6, 0.2, 0.46, "fce048")
			_box(0, 0.13, 0, 0.6, 0.03, 0.46, "fffbe8")
		"soup": _tin("c8d0d4", "")
		"cheese":
			_turn(10, -24, 0)
			_soft(0, -0.04, 0, 0.64, 0.24, 0.48, 0.04, "ffc040")
			_box(-0.18, -0.04, 0, 0.18, 0.26, 0.5, "f4f4f8")
			_box(0.12, 0.09, 0.04, 0.2, 0.01, 0.22, "ffe088")
		"grape":
			_ball(0, -0.05, 0, 0.28, 0.3, 0.28, "8a4ac0")
			_ball(-0.1, 0.09, 0.2, 0.06, 0.07, 0.05, "d8b0f8")
			_bar(0, 0.24, 0.07, 0.42, 0.025, "7a8a3a")
		"moonpie":
			_turn(0, 0, -8)
			_ring(0, 0, 0.26, 0.14, "f8c848", 100, 330)
			for q: Array in [[-0.24, 0.12], [-0.2, -0.17], [0.05, -0.27]]: _ball(q[0], q[1], 0.12, 0.05, 0.05, 0.03, "d09a28")
		"goo":
			_cyl(0, -0.36, 0, 0.27, 0.33, 0.42, "e8ecf0")
			_ball(0, 0.1, 0, 0.32, 0.18, 0.32, "7ae83a")
			_ball(0.06, 0.26, 0, 0.12, 0.12, 0.12, "9af85a")
			_ball(-0.24, -0.06, 0.18, 0.07, 0.18, 0.07, "7ae83a")
		"smore":
			_turn(6, -26, 0)
			_box(0, -0.18, 0, 0.6, 0.09, 0.5, "b88858")
			_box(0, -0.1, 0, 0.56, 0.08, 0.46, "5a3428")
			_soft(0, 0.03, 0, 0.6, 0.2, 0.5, 0.09, "f4ece0")
			_box(0, 0.16, 0, 0.6, 0.09, 0.5, "c89868")
		"mildsauce":
			_turn(-6, 12, 14)
			_soft(0, 0, 0, 0.42, 0.74, 0.12, 0.05, "f49a3a")
			for y: float in [-0.35, 0.35]: _box(0, y, 0, 0.44, 0.08, 0.03, "ffd8a0")
			_box(0, 0.02, 0.062, 0.3, 0.2, 0.01, "fff4e0")
		"creamer":
			_turn(4)
			_cyl(0, -0.26, 0, 0.2, 0.28, 0.4, "f8f4ec")
			_cyl(0, 0.14, 0, 0.34, 0.34, 0.03, "e8b84a")
			_box(0.33, 0.155, 0.1, 0.14, 0.02, 0.14, "e8b84a")
		"lunchbag":
			_turn(4, 24, 0)
			_box(0, -0.08, 0, 0.52, 0.66, 0.3, "d0a068")
			_box(0, 0.29, 0.03, 0.54, 0.14, 0.26, "b88850")
			_box(0, -0.06, 0.155, 0.32, 0.05, 0.01, "3a2c24")
			_box(0, -0.16, 0.155, 0.22, 0.04, 0.01, "3a2c24")
		"ketchup":
			for i in 4:
				_turn(-6, 10, [-26.0, 18.0, -4.0, 40.0][i], [Vector3(-0.2, 0.1, 0), Vector3(0.2, 0.14, 0.05), Vector3(0.02, -0.08, 0.12), Vector3(-0.1, -0.24, 0.02)][i])
				_soft(0, 0, 0, 0.3, 0.44, 0.08, 0.03, "e03028")
				_box(0, 0, 0.045, 0.2, 0.14, 0.01, "fff4e8")
		"sardines":
			_turn(38, -18, 0)
			_soft(0, -0.04, 0, 0.8, 0.18, 0.54, 0.09, "e8b84a")
			_box(0, 0.05, 0, 0.62, 0.02, 0.38, "3a5a7a")
			for i in 3: _ball(0, 0.08, -0.12 + i * 0.12, 0.28, 0.03, 0.05, "c8d8e4")
		# ------------------------------------------------ that shines
		"bottlecap":
			_turn(55)
			_cyl(0, -0.08, 0, 0.4, 0.33, 0.16, "d84038")
			_cyl(0, 0.082, 0, 0.25, 0.25, 0.01, "f8f0dc")
			for i in 14: _ball(cos(i * TAU / 14) * 0.39, -0.07, sin(i * TAU / 14) * 0.39, 0.05, 0.05, 0.05, "b83028")
		"spoon":
			_turn(0, 0, -40)
			_ball(0, 0.28, 0, 0.16, 0.22, 0.05, "e4e8ec")
			_ball(0, 0.29, 0.03, 0.11, 0.16, 0.035, "a4b0b8")
			_bar(0, 0.08, 0, -0.45, 0.035, "d4dae0", 0.0, 0.0, 0.055)
		"button":
			_turn(-10, 18, 0)
			_disc(0, 0, 0, 0.36, 0.08, "d8a83a")
			_ring(0, 0, 0.33, 0.04, "f4cc60")
			_ball(0, 0, 0.05, 0.2, 0.2, 0.07, "f4cc60")
			for i in 5: _ball(cos(i * TAU / 5 + 0.3) * 0.11, sin(i * TAU / 5 + 0.3) * 0.11, 0.11, 0.035, 0.035, 0.02, "a87820")
		"key": _keys("e0b040")
		"gatekey":
			_turn(0, 0, -45)
			_ring(0, 0.24, 0.18, 0.06, "7a5a48")
			_bar(0, 0.06, 0, -0.44, 0.06, "7a5a48")
			_box(0.13, -0.34, 0, 0.2, 0.18, 0.06, "7a5a48")
			_box(0.18, -0.34, 0, 0.1, 0.05, 0.08, "2a2422")
		"housekey":
			_turn(0, 0, -40)
			_disc(0, 0.22, 0, 0.21, 0.06, "d8dce0")
			_disc(0, 0.3, 0.02, 0.05, 0.06, "3a3e44")
			_box(0, -0.18, 0, 0.13, 0.46, 0.05, "d8dce0")
			for i in 3: _box(0.08, -0.08 - i * 0.12, 0, 0.07, 0.06, 0.05, "d8dce0")
		"saucerkey":
			_ring(0, 0.28, 0.12, 0.025, "d8dce0")
			_turn(0, 0, -20)
			_bar(-0.12, 0.16, -0.12, -0.34, 0.045, "7af0d0")
			_ball(-0.12, 0.12, 0, 0.13, 0.07, 0.1, "b0fff0")
			for i in 2: _box(-0.04, -0.3 + i * 0.13, 0, 0.13, 0.05, 0.05, "7af0d0")
			_turn(0, 0, 22)
			_soft(0.16, -0.08, 0, 0.17, 0.36, 0.14, 0.08, "f4f0f4")
			for i in 4: _ball(0.09 + i * 0.045, -0.27, 0.05, 0.03, 0.04, 0.03, "f4b8c8")
		"nickel":
			_turn(-14, 26, 0)
			_disc(0, 0, 0, 0.36, 0.07, "c4ccd4")
			_ring(0, 0, 0.33, 0.03, "e8eef4")
			_ball(0.02, 0.05, 0.04, 0.12, 0.15, 0.05, "98a4b0")
			_box(0.02, -0.14, 0.04, 0.24, 0.1, 0.05, "98a4b0")
			_ball(-0.24, -0.3, 0.12, 0.07, 0.09, 0.07, "6ac0f0")
		"bell":
			_turn(16)
			_ball(0, 0, 0, 0.34, 0.26, 0.34, "e4e8ec")
			_cyl(0, -0.16, 0, 0.36, 0.36, 0.07, "a8b0b8")
			_ball(0, 0.26, 0, 0.06, 0.05, 0.06, "f4f8fc")
			_bar(0.24, -0.14, 0.44, 0.02, 0.04, "3a3e44", 0.16, 0.22)
			_box(0, -0.26, 0, 0.16, 0.16, 0.14, "5a6068")
		"trophyarm":
			_turn(0, 0, 10)
			_bar(-0.2, -0.38, -0.12, 0.02, 0.09, "e0b040", 0, 0, 0.07)
			_bar(-0.12, 0.02, 0.18, 0.18, 0.07, "e0b040", 0, 0, 0.05)
			_ball(0.28, 0.24, 0, 0.17, 0.17, 0.17, "f4cc60")
			for q: Array in [[0.25, 0.3], [0.33, 0.3], [0.29, 0.23]]: _ball(q[0], q[1], 0.155, 0.025, 0.025, 0.02, "7a5414")
		"ring":
			_turn(0, 25, 0, Vector3(0, -0.08, 0))
			_ring(0, 0, 0.28, 0.05, "e0b040")
			_ball(0, 0.34, 0, 0.19, 0.12, 0.14, "8a9aa4")
			_ball(-0.05, 0.4, 0.08, 0.05, 0.03, 0.04, "d8e4ec")
		"foilball":
			_ball(0, 0, 0, 0.34, 0.33, 0.34, "a8b0b8")
			for i in 22: _box(cos(i * 2.4) * 0.29 * cos(i * 0.71), sin(i * 0.71) * 0.29, absf(sin(i * 2.4)) * 0.27, 0.15, 0.13, 0.12, ["e8eef4", "c0c8d0", "8a929a"][i % 3])
		"token":
			_turn(-12, 22, 0)
			for i in 12:
				if i % 3 != 2: _ring(0, 0, 0.27, 0.07, "d08848", i * 30, i * 30 + 32)
			_disc(0, 0, 0, 0.3, 0.06, "d08848")
			_disc(0, 0, 0.02, 0.1, 0.06, "3a2a20")
			_ring(0, 0, 0.12, 0.02, "f0b880", 0, 360, 0.05)
		"lenscap":
			_turn(-14, 24, 0)
			_disc(0, 0, 0, 0.36, 0.1, "4a4e56")
			_ring(0, 0, 0.32, 0.03, "8a929c", 0, 360, 0.05)
			_box(0, 0, 0.055, 0.34, 0.08, 0.02, "f0f0f0")
		"spike":
			_turn(6)
			_cyl(0, -0.4, 0, 0.26, 0.22, 0.08, "5a6068")
			_bar(0, -0.34, 0, 0.44, 0.022, "e4e8ec", 0, 0, 0.006)
			for i in 4:
				_turn(6, [20.0, -30.0, 8.0, 50.0][i], 0)
				_box(0, -0.2 + i * 0.1, 0, 0.44, 0.025, 0.3, ["f8f4e4", "f4dc98", "f8f4e4", "f4c0b8"][i])
		"hatmirror":
			_turn(-8, 16, -18)
			_bar(0, -0.12, 0, -0.44, 0.055, "a85a3a")
			_ring(0, 0.14, 0.27, 0.05, "a85a3a")
			_disc(0, 0.14, 0, 0.26, 0.03, "a8d8ec")
			_bar(-0.1, 0.06, 0.06, 0.26, 0.025, "f0fcff", 0.02, 0.02)
		"cowbell":
			_turn(6, 24, 8)
			m.at(Vector3.ZERO, Vector3(6, 24, 8), Vector3(1.25, 1, 0.75))
			m.cyl(Vector3(0, -0.36, 0), 0.32, 0.18, 0.56, Color("d09a40"), 0, 0.0, 4)
			_box(0, 0.21, 0, 0.27, 0.04, 0.27, "a87428")
			_ring(0, 0.27, 0.1, 0.03, "a87428", 0, 180)
		"doorchain":
			_box(-0.34, 0.2, 0, 0.16, 0.26, 0.08, "e0b040")
			_box(0.34, 0.2, 0, 0.16, 0.26, 0.08, "e0b040")
			for i in 7:
				var x := -0.27 + i * 0.09
				m.at(Vector3(x, 0.16 - 0.3 * (1.0 - pow(x / 0.27, 2.0)), 0.06), Vector3(0, 0, [-62, -48, -26, 0, 26, 48, 62][i]))
				m.ball(Vector3.ZERO, Vector3(0.075, 0.045, 0.04), Color("f0c860" if i % 2 else "c89430"))
		"padlock":
			_turn(-4, 18, 0)
			_ring(0, 0.12, 0.18, 0.055, "c8d0d8", 0, 180)
			_soft(0, -0.14, 0, 0.6, 0.48, 0.2, 0.06, "e0a838")
			_disc(0, -0.08, 0.1, 0.06, 0.02, "2a2420")
			_box(0, -0.19, 0.105, 0.05, 0.16, 0.01, "2a2420")
		"magnet":
			_turn(0, 14, 0)
			_ring(0, 0.06, 0.24, 0.1, "e03830", 0, 180)
			for x: float in [-0.24, 0.24]:
				_bar(x, 0.07, x, -0.2, 0.1, "e03830")
				_bar(x, -0.2, x, -0.38, 0.1, "e4e8ec")
		"wingnut":
			_turn(10)
			_cyl(0, -0.24, 0, 0.21, 0.17, 0.3, "b8c0c8")
			for s: float in [-1.0, 1.0]:
				_turn(10, 0, -34 * s)
				_ball(0.24 * s, 0.1, 0, 0.1, 0.24, 0.05, "d8e0e8")
			_turn(10)
			_cyl(0, 0.055, 0, 0.1, 0.1, 0.012, "3a4048")
		# ------------------------------------------------ made of paper
		"coupon":
			_turn(-8, 18, 6)
			_box(0, 0, 0, 0.86, 0.48, 0.02, "f8e490")
			_box(0, 0.08, 0.015, 0.6, 0.12, 0.01, "d84038")
			_box(0, -0.08, 0.015, 0.5, 0.04, 0.01, "6a5a34")
			_box(0, -0.16, 0.015, 0.36, 0.04, 0.01, "6a5a34")
		"zcoupon":
			_turn(-8, -16, -6)
			_box(0, 0, 0, 0.86, 0.48, 0.02, "c8a8f8")
			_disc(-0.22, 0, 0.015, 0.14, 0.01, "7ae8b0")
			for y: float in [0.1, 0.0, -0.1]: _box(0.16, y, 0.015, 0.36, 0.04, 0.01, "5a3a8a")
		"map":
			for i in 3:
				_turn(-6, 34 if i % 2 else -34, 0, Vector3(-0.26 + i * 0.26, 0, 0))
				_box(0, 0, 0, 0.32, 0.62, 0.015, "f0e4c0")
				_box(0, 0.1 - i * 0.06, 0.012, 0.32, 0.05, 0.01, "7ab8e0")
				_box(-0.05 + i * 0.05, -0.08, 0.012, 0.03, 0.4, 0.01, "c8a878")
			_turn()
			_ball(0.22, 0.14, 0.14, 0.06, 0.06, 0.02, "e03830")
		"townmap":
			for i in 3:
				_turn(-6, 34 if i % 2 else -34, 0, Vector3(-0.26 + i * 0.26, 0, 0))
				_box(0, 0, 0, 0.32, 0.62, 0.015, "b8dc98")
				_box(0, 0.12, 0.012, 0.32, 0.05, 0.01, "f8f4e8")
				_box(0, -0.12, 0.012, 0.32, 0.05, 0.01, "f8f4e8")
				_box(-0.04, 0, 0.012, 0.045, 0.62, 0.01, "f8f4e8")
			_turn()
			_bar(0.02, 0.0, 0.02, 0.26, 0.02, "d8dce0", 0.16, 0.16)
			_ball(0.02, 0.3, 0.16, 0.09, 0.09, 0.09, "e03830")
		"receipt":
			_turn(-6, 18, 0)
			_box(0.06, 0.08, 0, 0.34, 0.66, 0.02, "faf8f0")
			for i in 6: _box(0.04 if i % 2 else 0.06, 0.32 - i * 0.09, 0.014, 0.18 if i % 2 else 0.24, 0.03, 0.01, "7a7a84")
			_turn(0, 18, 0)
			for i in 3: _box(-0.02 - i * 0.12, -0.28 - i * 0.05, 0.04 + 0.03 * (i % 2), 0.36, 0.03, 0.12, "eceae0")
		"password":
			_paper(0.6, 0.6, "ffe860", 0)
			_box(0, 0.26, 0.012, 0.6, 0.08, 0.01, "e8c840")
			for i in 5: _ball(-0.2 + i * 0.1, -0.02, 0.02, 0.035, 0.035, 0.01, "3a3a44")
		"diary":
			_paper(0.56, 0.76, "fce8ec", 5, "8a7ac0")
			_box(-0.2, 0, 0.018, 0.02, 0.76, 0.01, "f08a9a")
			for i in 3: _disc(-0.24, 0.24 - i * 0.24, 0.02, 0.025, 0.01, "4a3a44")
		"photo":
			_paper(0.64, 0.74, "fafafa", 0)
			_box(0, 0.06, 0.012, 0.52, 0.5, 0.01, "7a9ab0")
			_ball(0.04, 0.0, 0.02, 0.15, 0.22, 0.02, "e8b898")
			_ball(0.04, 0.13, 0.034, 0.08, 0.07, 0.015, "f8dcc8")
		"manual", "modem":
			_turn(-10, 26, 4)
			_box(0, 0, 0, 0.56, 0.74, 0.14, "f0ecdc")
			_box(0, 0, 0.075, 0.58, 0.76, 0.02, "d84a3a" if id == "manual" else "3a6ab8")
			_box(-0.29, 0, 0, 0.02, 0.76, 0.16, "a83428" if id == "manual" else "284a88")
			if id == "manual":
				_ring(0.02, 0.14, 0.09, 0.03, "fff8e8", -60, 190, 0.09)
				_bar(0.05, 0.05, 0.02, -0.06, 0.03, "fff8e8", 0.09, 0.09)
				_ball(0.02, -0.18, 0.09, 0.04, 0.04, 0.02, "fff8e8")
			else:
				_box(0, 0.08, 0.09, 0.36, 0.12, 0.02, "e8e4d4")
				for i in 3: _box(-0.1 + i * 0.1, 0.08, 0.103, 0.04, 0.04, 0.01, ["e03830", "4ac85a", "4ac85a"][i])
				_box(0, -0.2, 0.09, 0.36, 0.05, 0.01, "e8f0fc")
		"horoscope":
			_paper(0.58, 0.68, "ece4d0", 0)
			for i in 5: _box(-0.24 + i * 0.12, 0.34, 0, 0.1, 0.06 + 0.05 * (i % 2), 0.02, "ece4d0")
			_bar(0, 0.0, 0, 0.26, 0.05, "7a4ac8", 0.02, 0.02, 0.005)
			for i in 4: _bar(0, 0.05, cos(i * TAU / 5 - 0.94 if i < 2 else PI - 0.0 if i == 2 else PI + 0.94) * 0.17, 0.05 + sin(i * TAU / 5 - 0.94 if i < 2 else PI - 0.0 if i == 2 else PI + 0.94) * 0.17, 0.05, "7a4ac8", 0.02, 0.02, 0.005)
			for i in 2: _box(0, -0.18 - i * 0.09, 0.014, 0.4, 0.035, 0.01, "7a7468")
		"flyer":
			_paper(0.58, 0.76, "fcf4d8", 0)
			_box(0, 0.29, 0.014, 0.44, 0.1, 0.01, "d84038")
			_ball(0, 0.0, 0.02, 0.17, 0.15, 0.02, "f0a040")
			for x: float in [-0.11, 0.11]:
				_bar(x, 0.1, x * 1.25, 0.21, 0.05, "f0a040", 0.02, 0.02, 0.005)
				_ball(x * 0.6, 0.03, 0.045, 0.025, 0.03, 0.01, "2a2420")
			_box(0, -0.27, 0.014, 0.4, 0.04, 0.01, "6a6458")
		"dogflyer":
			_paper(0.58, 0.76, "e8f0fc", 0)
			_box(0, 0.29, 0.014, 0.44, 0.1, 0.01, "3a6ac8")
			_ball(0, 0.0, 0.02, 0.14, 0.16, 0.02, "b8845a")
			for x: float in [-0.16, 0.16]: _ball(x, 0.0, 0.03, 0.055, 0.13, 0.02, "7a4a30")
			for x: float in [-0.06, 0.06]: _ball(x, 0.05, 0.045, 0.022, 0.026, 0.01, "2a2420")
			_ball(0, -0.05, 0.05, 0.05, 0.035, 0.02, "2a2420")
			_box(0, -0.27, 0.014, 0.4, 0.04, 0.01, "6a6458")
		"instructions":
			_paper(0.58, 0.76, "f8f8f4", 0)
			_box(-0.08, 0.14, 0.014, 0.22, 0.22, 0.01, "a8c8e8")
			_bar(0.08, 0.14, 0.2, 0.14, 0.04, "e07a30", 0.02, 0.02, 0.005)
			for i in 3: _box(-0.03, -0.08 - i * 0.09, 0.014, 0.4, 0.035, 0.01, "7a7a84")
		"memo":
			_paper(0.58, 0.76, "e8dcc0", 5, "7a6a50")
			_box(0, 0.26, 0.016, 0.44, 0.11, 0.01, "2a2824")
			_turn(-6, 14, -14)
			_box(0.04, -0.1, 0.03, 0.4, 0.12, 0.01, "d84038")
		"carbon":
			_turn(-6, 14, 10, Vector3(0.05, 0.04, -0.04))
			_box(0, 0, 0, 0.56, 0.7, 0.015, "f8f4e8")
			_turn(-6, 14, -4, Vector3(-0.04, -0.04, 0.02))
			_box(0, 0, 0, 0.56, 0.7, 0.015, "34406a")
			for i in 3: _box(-0.02, 0.16 - i * 0.13, 0.012, 0.36, 0.04, 0.01, "7a8ac0")
		"graphpaper":
			_paper(0.68, 0.72, "f0fcf4", 0)
			for i in 5:
				_box(-0.26 + i * 0.13, 0, 0.012, 0.022, 0.72, 0.01, "7ac0a8")
				_box(0, -0.26 + i * 0.13, 0.013, 0.68, 0.022, 0.01, "7ac0a8")
			_box(0.0, 0.0, 0.018, 0.27, 0.04, 0.01, "d84038")
			_box(-0.13, 0.07, 0.018, 0.04, 0.17, 0.01, "d84038")
		"libcard":
			_turn(-8, 18, -5)
			_soft(0, 0, 0, 0.84, 0.54, 0.03, 0.01, "f4ecd4")
			_box(0, 0.19, 0.02, 0.82, 0.12, 0.01, "3a8a5a")
			_box(-0.24, -0.06, 0.02, 0.24, 0.28, 0.01, "a8c4d8")
			_ball(-0.24, -0.04, 0.03, 0.07, 0.08, 0.01, "e8b898")
			_box(-0.24, -0.16, 0.03, 0.17, 0.07, 0.01, "5a4a3a")
			for i in 3: _box(0.15, 0.03 - i * 0.1, 0.02, 0.34, 0.035, 0.01, "6a6458")
		"transfer":
			_paper(0.4, 0.84, "f8b0a0", 0)
			_box(0, 0.29, 0.014, 0.3, 0.14, 0.01, "3a5a9a")
			_box(0, 0.29, 0.02, 0.22, 0.05, 0.01, "c8e4f8")
			for i in 4: _box(0, 0.08 - i * 0.11, 0.014, 0.28, 0.035, 0.01, "8a4a40")
			_disc(0.1, -0.33, 0.014, 0.05, 0.01, "1c1e20")
		"phonebook":
			_paper(0.6, 0.76, "ffe070", 0)
			for x: float in [-0.14, 0.14]:
				for i in 6: _box(x, 0.28 - i * 0.11, 0.014, 0.2, 0.03, 0.01, "8a7428")
			_ring(0.13, 0.06, 0.12, 0.022, "e03830", 0, 360, 0.03)
		"deposit":
			_paper(0.84, 0.44, "d0ecd8", 0, "", -6)
			_box(0, 0.15, 0.014, 0.74, 0.08, 0.01, "3a8a5a")
			_box(-0.17, -0.02, 0.014, 0.36, 0.035, 0.01, "5a7a64")
			_box(-0.17, -0.12, 0.014, 0.36, 0.035, 0.01, "5a7a64")
			_box(0.24, -0.07, 0.014, 0.24, 0.15, 0.01, "fcfcf8")
		"tidetable":
			_paper(0.6, 0.76, "e8f4fc", 0)
			for r in 3:
				for i in 6: _bar(-0.24 + i * 0.08, 0.2 - r * 0.2 + (0.05 if i % 2 else -0.03), -0.16 + i * 0.08, 0.2 - r * 0.2 + (-0.03 if i % 2 else 0.05), 0.024, "3a8ad0", 0.02, 0.02)
		# ------------------------------------------------ and everything else
		"lint":
			for i in 14: _ball(cos(i * 2.4) * 0.22 * sqrt(i / 14.0) * 1.3, sin(i * 2.4) * 0.17 * sqrt(i / 14.0) * 1.3, 0.04 * (i % 4), 0.13, 0.11, 0.1, ["a8a8b4", "8a8a98", "bcbcc6"][i % 3])
			_bar(-0.2, 0.14, 0.12, 0.02, 0.012, "d84a5a", 0.24, 0.24)
		"tape":
			_turn(-14, 28, 0)
			_box(0, 0, 0, 0.86, 0.5, 0.14, "4a4c56")
			_box(0, 0.08, 0.075, 0.62, 0.2, 0.01, "f8f0dc")
			_box(0, 0.09, 0.082, 0.46, 0.035, 0.01, "d84038")
			for x: float in [-0.2, 0.2]: _box(x, -0.13, 0.075, 0.17, 0.13, 0.01, "d8dce4")
		"cassette": _tapes("f0b8c8", "fff8f0", "d84a7a")
		"sideb": _tapes("5a5e6a", "f8f8f4", "b0b4bc")
		"sock": _socks("f4f0e8", "d84450", "4a68d0", "9a9aa6")
		"dresssock": _socks("3a3c4a", "5a5e72", "5a5e72", "26283a")
		"glove":
			_turn(0, 0, -8)
			_soft(0, -0.06, 0, 0.4, 0.38, 0.16, 0.09, "d85a3a")
			for i in 4: _bar(-0.15 + i * 0.1, 0.08, -0.19 + i * 0.125, 0.3 + (0.07 if i in [1, 2] else 0.0), 0.055, "d85a3a")
			_bar(0.17, -0.08, 0.36, 0.08, 0.06, "d85a3a")
			_box(0, -0.31, 0, 0.36, 0.15, 0.17, "f4e4c8")
		"dentures":
			_turn(10)
			for y: float in [-0.13, 0.13]:
				for i in 8:
					var a := PI * (0.06 + 0.125 * i)
					_ball(cos(a) * 0.32, y * 1.5, sin(a) * 0.24 - 0.05, 0.085, 0.09, 0.09, "f08a94")
					_box(cos(a) * 0.32, y * 0.72, sin(a) * 0.26 - 0.03, 0.085, 0.14, 0.07, "fffcf0")
		"mousetrap":
			_turn(38, -32, 0, Vector3(0, -0.02, 0), 0.95)
			_box(0, 0, 0, 0.5, 0.08, 0.86, "d8aa68")
			for q: Array in [[-0.18, -0.36, 0.18, -0.36], [-0.18, -0.36, -0.18, 0.02], [0.18, -0.36, 0.18, 0.02]]: m.bar(Vector3(q[0], 0.07, q[1]), Vector3(q[2], 0.07, q[3]), 0.024, Color("d0d8e0"))
			m.bar(Vector3(-0.2, 0.07, 0.03), Vector3(0.2, 0.07, 0.03), 0.05, Color("9aa4ac"))
			_box(0, 0.07, 0.24, 0.16, 0.06, 0.14, "ffd850")
		"rubberband":
			_ball(0, 0, 0, 0.32, 0.32, 0.32, "c87848")
			for i in 9:
				_turn(i * 47, i * 71, i * 33)
				_ring(0, 0, 0.32, 0.03, ["e84a40", "f0c040", "4a8ae0", "5ac86a", "e8a878"][i % 5])
		"batterydead":
			_turn(0, 0, -24)
			_battery(0, "3a3c44", "d08848")
			_box(0, -0.12, 0.14, 0.13, 0.04, 0.02, "f0f0f0")
			_ball(0.03, 0.34, 0.06, 0.09, 0.06, 0.07, "7ad0b8")
		"yoyo":
			_turn(90, 0, 20, Vector3(0, -0.1, 0))
			_cyl(0, 0.03, 0, 0.24, 0.28, 0.12, "f05040")
			_cyl(0, -0.15, 0, 0.28, 0.24, 0.12, "f05040")
			_cyl(0, 0.15, 0, 0.12, 0.12, 0.01, "ffd850")
			_turn()
			_bar(0.05, 0.14, 0.12, 0.46, 0.016, "ffffff")
		"cdrom":
			_turn(-12, 20, 0)
			_disc(0, 0, 0, 0.4, 0.02, "b8d8f0")
			_ring(0, 0, 0.3, 0.05, "e8b8f0", 20, 80)
			_ring(0, 0, 0.3, 0.05, "b8f0c8", 200, 260)
			_disc(0, 0, 0.02, 0.13, 0.02, "f8fcff")
			_disc(0, 0, 0.03, 0.05, 0.02, "2a2e34")
		"stapler":
			_turn(6, 28, 0)
			_box(0, -0.2, 0, 0.8, 0.07, 0.18, "3a3c44")
			_box(0.02, -0.08, 0, 0.7, 0.07, 0.13, "c8d0d8")
			_turn(6, 28, 9, Vector3(0, 0.05, 0))
			_soft(0, 0.02, 0, 0.82, 0.18, 0.2, 0.08, "e83830")
		"spork":
			_turn(0, 0, -36)
			_ball(0, 0.2, 0, 0.17, 0.2, 0.05, "f8f8fc")
			for i in 3: _bar(-0.11 + i * 0.11, 0.26, -0.12 + i * 0.12, 0.47, 0.04, "f8f8fc", 0, 0, 0.014)
			_ball(0, 0.18, 0.03, 0.1, 0.11, 0.03, "c0c4d0")
			_bar(0, 0.04, 0, -0.45, 0.04, "f8f8fc", 0, 0, 0.055)
		"whistle":
			_turn(-6, 18, 0)
			_disc(-0.12, -0.08, 0, 0.24, 0.24, "4a90e0")
			_box(0.18, 0.07, 0, 0.46, 0.16, 0.22, "4a90e0")
			_box(0.06, 0.15, 0, 0.12, 0.03, 0.18, "1c2838")
			_ring(-0.34, 0.12, 0.08, 0.025, "d8dce0")
		"pog":
			_turn(-14, 24, 0)
			_disc(0, 0, 0, 0.38, 0.05, "3ac0b0")
			_ring(0, 0, 0.35, 0.03, "ffe050", 0, 360, 0.02)
			_ball(0, 0.02, 0.03, 0.19, 0.2, 0.03, "f8f4ec")
			for x: float in [-0.075, 0.075]: _ball(x, 0.04, 0.06, 0.05, 0.055, 0.02, "1c1e24")
			_box(0, -0.14, 0.05, 0.16, 0.05, 0.03, "1c1e24")
		"tie":
			_turn(0, 14, 0)
			_soft(0, 0.33, 0, 0.2, 0.17, 0.12, 0.04, "3a5ac0")
			_box(0, 0.4, -0.04, 0.4, 0.05, 0.03, "c8d0d8")
			for i in 6: _box(0, 0.2 - i * 0.1, 0, 0.13 + i * 0.028, 0.105, 0.05, "f0c040" if i % 2 else "3a5ac0")
			_bar(0, -0.32, 0, -0.45, 0.14, "f0c040", 0, 0, 0.01)
		"candle": _candle("fcd0e0", "f07aa8")
		"trickcandle":
			_candle("c8e8fc", "4a90e0")
			_ball(0.02, 0.29, 0, 0.07, 0.11, 0.07, "ffa030")
			_ball(0.02, 0.27, 0.05, 0.035, 0.06, 0.04, "fff090")
		"balloon":
			_turn(0, 0, 18)
			for i in 6: _bar(0, -0.06, cos(0.3 + i * 0.5) * 0.36, sin(0.3 + i * 0.5) * (0.36 if i % 2 else 0.24), 0.09, "f04a5a", 0, 0.04 * (i % 2), 0.02)
			_ball(0, -0.06, 0.03, 0.14, 0.1, 0.08, "d83848")
			_ball(0, -0.17, 0.02, 0.05, 0.04, 0.05, "f06a78")
			_bar(0, -0.18, 0.08, -0.46, 0.014, "f4f4f4")
		"glitter":
			_cyl(0, -0.4, 0, 0.2, 0.2, 0.5, "f0a8d8")
			_cyl(0, 0.1, 0, 0.13, 0.13, 0.1, "f8f8fc")
			for i in 16: _box(cos(i * 2.4) * 0.19, -0.36 + 0.028 * i, 0.08 + absf(sin(i * 2.4)) * 0.12, 0.05, 0.05, 0.03, ["ffe860", "8af0f8", "ffffff", "e060d0"][i % 4])
			for i in 5: _box(-0.32 + i * 0.16, 0.3 + 0.08 * (i % 2), 0, 0.05, 0.05, 0.03, ["ffe860", "8af0f8", "ff90e0"][i % 3])
		"earplug":
			_turn(0, 0, 30)
			_cyl(0, -0.32, 0, 0.22, 0.2, 0.34, "ff9a40")
			_ball(0, 0.02, 0, 0.2, 0.3, 0.2, "ffb060")
		"golfpencil":
			_turn(0, 0, -45)
			_bar(0, -0.3, 0, 0.16, 0.09, "4aa860")
			_bar(0, 0.16, 0, 0.36, 0.09, "f0d0a0", 0, 0, 0.03)
			_bar(0, 0.35, 0, 0.42, 0.032, "2a2a30", 0, 0, 0.006)
		"compass":
			_turn(-12, 18, 0)
			_disc(0, -0.04, 0, 0.36, 0.12, "d8a040")
			_disc(0, -0.04, 0.06, 0.29, 0.02, "fcf8ec")
			_ring(0, 0.38, 0.07, 0.03, "d8a040")
			_bar(0, -0.04, 0.17, 0.11, 0.045, "e03830", 0.09, 0.09, 0.005)
			_bar(0, -0.04, -0.17, -0.19, 0.045, "4a5a7a", 0.09, 0.09, 0.005)
			_bar(-0.2, 0.12, -0.06, 0.0, 0.012, "a8b0b8", 0.1, 0.1)
		"tooth":
			_soft(0, 0.12, 0, 0.56, 0.44, 0.36, 0.17, "fcf8e8")
			for x: float in [-0.15, 0.15]: _bar(x, 0.02, x * 1.2, -0.42, 0.13, "f4ecd4", 0, 0, 0.04)
			_box(0, 0.33, 0.02, 0.24, 0.04, 0.2, "d8ccaa")
		"feather":
			_turn(0, 20, -35)
			for i in 9:
				var w := 0.19 * sin(PI * (i + 1.2) / 11.0)
				for s: float in [-1.0, 1.0]: _bar(0, -0.22 + i * 0.07, w * s, -0.14 + i * 0.07, 0.035, "7ab0e8" if i < 6 else "3a5a98")
			_bar(0, -0.46, 0, 0.42, 0.016, "fcfcf4", 0.03, 0.03)
		"doll":
			_box(0, -0.09, 0, 0.22, 0.3, 0.14, "c8a878")
			for x: float in [-0.065, 0.065]: _box(x, -0.34, 0, 0.09, 0.22, 0.1, "4a5a7a")
			for x: float in [-0.17, 0.17]: _bar(x * 0.8, 0.03, x * 1.35, -0.17, 0.045, "c8a878")
			_ball(0, 0.15, 0, 0.11, 0.12, 0.11, "f0c0a0")
			_ball(0, 0.1, 0.04, 0.1, 0.08, 0.09, "8a5a38")
			_cyl(0, 0.22, 0, 0.21, 0.21, 0.025, "5a5048")
			_cyl(0, 0.24, 0, 0.13, 0.11, 0.14, "5a5048")
		"goowrench":
			for i in 3: _wrench(0, -0.02, i * 120.0, "7ad8c0")
			_ball(0, -0.02, 0, 0.11, 0.11, 0.09, "b0fff0")
		"eyedrops":
			_turn(0, 0, 10)
			_soft(-0.04, -0.14, 0, 0.36, 0.5, 0.26, 0.09, "f4f8fc")
			_box(-0.04, -0.14, 0.135, 0.28, 0.24, 0.01, "8ad0f0")
			_ball(-0.04, -0.14, 0.14, 0.08, 0.08, 0.02, "fcfcfc")
			_ball(-0.04, -0.14, 0.16, 0.035, 0.04, 0.02, "1c2430")
			_cyl(-0.04, 0.11, 0, 0.09, 0.03, 0.14, "4a90e0")
			_bar(0.28, -0.4, 0.3, 0.4, 0.035, "f07aa8")
		"zbadge":
			_turn(-8, 16, 4)
			_soft(0, -0.04, 0, 0.62, 0.68, 0.05, 0.02, "f0c850")
			_box(0, 0.0, 0.03, 0.46, 0.38, 0.01, "3a4a7a")
			_ball(0, -0.05, 0.04, 0.12, 0.13, 0.03, "8ae86a")
			for x: float in [-0.08, 0.08]:
				_bar(x * 0.6, 0.04, x, 0.13, 0.02, "8ae86a", 0.05, 0.05)
				_ball(x, 0.14, 0.05, 0.04, 0.04, 0.02, "ffffff")
			_box(0, -0.29, 0.03, 0.4, 0.05, 0.01, "8a5a18")
			_box(0, 0.36, 0, 0.2, 0.1, 0.05, "c8d0d8")
		"dust":
			_cyl(0, -0.38, 0, 0.25, 0.25, 0.32, "d8dce8")
			_ball(0, -0.06, 0, 0.24, 0.09, 0.24, "f0f4fc")
			for q: Array in [[-0.1, -0.24], [0.1, -0.16], [0.03, -0.3]]: _ball(q[0], q[1], 0.22, 0.04, 0.035, 0.03, "a0a4b8")
			for q: Array in [[-0.28, 0.16], [0.06, 0.28], [0.28, 0.12], [-0.08, 0.14]]: _ball(q[0], q[1], 0, 0.03, 0.03, 0.03, "f8f8ff")
		"golfball":
			_ball(0, 0.06, 0, 0.3, 0.3, 0.3, "f4f0e4")
			for i in 14: _ball(cos(i * 2.4) * 0.23 * sqrt(i / 14.0), 0.06 + sin(i * 2.4) * 0.23 * sqrt(i / 14.0), 0.3 * sqrt(maxf(0.0, 1.0 - 0.6 * i / 14.0)), 0.026, 0.026, 0.02, "b4ac98")
			_bar(0, -0.24, 0, -0.44, 0.09, "f05040", 0, 0, 0.02)
		"beige":
			_turn(6, 30, 6)
			_soft(0, 0, 0, 0.56, 0.46, 0.42, 0.1, "dccaa8")
		"arrowhead":
			_turn(0, 18, 8)
			for i in 7: _box(0, -0.16 + i * 0.09, 0, 0.5 - i * 0.075, 0.1, 0.12 - i * 0.01, "8a94a0" if i % 2 else "a4aeba")
			_box(0, -0.29, 0, 0.18, 0.2, 0.09, "7a848e")
		"redyarn":
			_ball(0, 0.02, 0, 0.3, 0.3, 0.3, "e03840")
			for i in 7:
				_turn(20 + i * 13, i * 57, i * 41, Vector3(0, 0.02, 0))
				_ring(0, 0, 0.3, 0.022, "f8707a" if i % 2 else "b82030")
			_turn()
			_bar(0.2, -0.2, 0.42, -0.34, 0.025, "e03840", 0.12, 0.12)
			_bar(0.42, -0.34, 0.26, -0.42, 0.025, "e03840", 0.12, 0.12)
		"tripod":
			for x: float in [-0.3, 0.3]: _bar(0, 0.16, x, -0.42, 0.035, "5a6470", 0, 0.12)
			_bar(0, 0.16, 0.02, -0.36, 0.035, "4a525c", 0, -0.2)
			_cyl(0, 0.12, 0, 0.09, 0.09, 0.14, "8a94a0")
			_box(0, 0.29, 0, 0.26, 0.06, 0.18, "c8d0d8")
			_bar(0.06, 0.2, 0.32, 0.12, 0.025, "2a2e34")
		"lenscloth":
			_turn(-10, 16, 8)
			_box(0, 0, 0, 0.66, 0.62, 0.03, "6ab0e8")
			for i in 8: _box(-0.29 + i * 0.083, -0.32, 0, 0.04, 0.05, 0.03, "4a88c8")
			_turn(-10, 16, 50)
			_box(0.1, 0.22, 0.03, 0.4, 0.2, 0.03, "a0d4f8")
		"eggtimer":
			_ball(0, -0.04, 0, 0.32, 0.34, 0.32, "e84038")
			_ball(0, 0.27, 0, 0.05, 0.08, 0.05, "4a9a4a")
			for x: float in [-0.12, 0.12]: _ball(x, 0.27, 0.02, 0.12, 0.03, 0.06, "5ab85a")
			_cyl(0, -0.09, 0, 0.325, 0.33, 0.05, "fcf4e8")
			for i in 5: _box(-0.2 + i * 0.1, -0.14, 0.29 - absf(i - 2) * 0.03, 0.02, 0.06, 0.04, "fcf4e8")
		"voidstamp":
			_turn(8, 18, 0)
			_box(0, -0.3, 0, 0.6, 0.13, 0.32, "b87a48")
			_box(0, -0.39, 0, 0.62, 0.06, 0.34, "d84038")
			_cyl(0, -0.24, 0, 0.09, 0.07, 0.34, "8a5230")
			_ball(0, 0.2, 0, 0.15, 0.17, 0.15, "a8683c")
		"felt":
			for i in 3:
				_turn(-8, 14, 16 - i * 18, Vector3(-0.12 + i * 0.12, 0.06 - i * 0.07, i * 0.05))
				_box(0, 0, 0, 0.44, 0.5, 0.04, ["4a5280", "363c64", "282c4e"][i])
				_disc(0, 0.19, 0.02, 0.03, 0.02, "d8dce4")
		"onecamera": _camera("ffd040", "38a058")
		"taxes":
			_turn(-10, 20, 4)
			_box(0, 0, 0, 0.7, 0.72, 0.05, "3a4a8a")
			_box(0.04, 0.24, 0.03, 0.36, 0.22, 0.01, "d0d8e0")
			_box(0.12, 0.24, 0.04, 0.08, 0.15, 0.01, "3a4a8a")
			_box(0, -0.15, 0.03, 0.54, 0.36, 0.01, "fcf8ec")
			_box(0, -0.08, 0.04, 0.4, 0.05, 0.01, "d84038")
		"comb":
			_turn(0, 14, 12)
			_box(0, 0.13, 0, 0.86, 0.14, 0.06, "c87a3a")
			for i in 11:
				if i != 7: _box(-0.4 + i * 0.08, -0.08, 0, 0.038, 0.32, 0.05, "e09a58")
		"ruler":
			_turn(-8, 12, 38)
			_box(0, 0, 0, 0.98, 0.2, 0.04, "f8d060")
			for i in 11: _box(-0.44 + i * 0.088, 0.06 if i % 2 else 0.045, 0.025, 0.02, 0.07 if i % 2 else 0.1, 0.01, "5a4218")
			_box(0.49, 0, 0, 0.02, 0.2, 0.045, "b88a30")
		# ------------------------------------------------ what the story gave him
		"batteries":
			_turn(0, 0, 8)
			_battery(-0.16, "3a3c44", "e0a038")
			_battery(0.16, "3a3c44", "e0a038")
		"hanger":
			_turn(0, 12, 6)
			_ring(0.03, 0.3, 0.08, 0.026, "d8dce4", -90, 170)
			for q: Array in [[0.03, 0.22, 0.0, 0.1], [0.0, 0.1, -0.44, -0.18], [0.0, 0.1, 0.44, -0.18], [-0.44, -0.18, 0.44, -0.18]]: _bar(q[0], q[1], q[2], q[3], 0.028, "d8dce4")
		"camera":
			_camera("f0ece0", "e86a3a")
			_box(0, -0.33, 0.06, 0.4, 0.16, 0.02, "fcfcfc")
		"torch":
			_turn(0, 0, -52)
			_cyl(0, -0.44, 0, 0.1, 0.1, 0.5, "e84038")
			_cyl(0, 0.06, 0, 0.1, 0.2, 0.18, "c83028")
			_cyl(0, 0.24, 0, 0.21, 0.21, 0.07, "d8dce0")
			_cyl(0, 0.31, 0, 0.17, 0.17, 0.01, "fff8b0")
			_box(0, -0.12, 0.1, 0.06, 0.12, 0.04, "2a2c32")
		"note":
			_paper(0.58, 0.7, "fcf4dc", 0, "", -10)
			for i in 4: _bar(-0.2, 0.2 - i * 0.13, 0.2 - 0.12 * (i % 2), 0.23 - i * 0.13, 0.028, ["e84a40", "4a8ae0", "5ab85a", "e84a40"][i], 0.02, 0.02)
		"cash":
			for i in 2:
				_turn(-10, 14, 14 - i * 22, Vector3(0, 0.08 - i * 0.12, i * 0.05))
				_box(0, 0, 0, 0.82, 0.36, 0.02, "9ac88a")
				_box(0, 0, 0.012, 0.7, 0.25, 0.01, "c8e4b4")
				_disc(0, 0, 0.02, 0.1, 0.01, "5a8a52")
		"cowsuit":
			_soft(0, -0.02, 0, 0.5, 0.52, 0.3, 0.16, "faf6f0")
			_ball(-0.14, 0.1, 0.12, 0.11, 0.14, 0.06, "3a3438")
			_soft(0, -0.2, 0.12, 0.36, 0.22, 0.18, 0.1, "f4b0b8")
			for x: float in [-0.07, 0.07]: _ball(x, -0.19, 0.21, 0.03, 0.035, 0.02, "7a4450")
			for x: float in [-0.12, 0.12]: _ball(x, 0.05, 0.16, 0.04, 0.05, 0.03, "ffffff" if x < 0 else "2a2428")
			for x: float in [-1.0, 1.0]:
				_ball(0.33 * x, 0.12, 0, 0.13, 0.07, 0.06, "f4b0b8")
				_bar(0.15 * x, 0.2, 0.22 * x, 0.38, 0.045, "e8d8a8", 0, 0, 0.01)
		"lanyard":
			for s: float in [-1.0, 1.0]: _bar(0.22 * s, 0.46, 0, 0.12, 0.028, "8a5ae0")
			_turn(-6, 12, 0)
			_soft(0, -0.14, 0.02, 0.46, 0.5, 0.05, 0.02, "f4f4fc")
			_box(0, -0.08, 0.05, 0.3, 0.26, 0.01, "7ad0e8")
			_ball(0, -0.09, 0.06, 0.06, 0.11, 0.02, "4a7a5a")
			_box(0, -0.31, 0.05, 0.3, 0.05, 0.01, "8a5ae0")
		"phonebill":
			_paper(0.58, 0.76, "f8f8f4", 0)
			_box(0, 0.27, 0.014, 0.46, 0.12, 0.01, "3a6ac8")
			for i in 4: _box(-0.06, 0.1 - i * 0.11, 0.014, 0.32, 0.035, 0.01, "8a8a94")
			_box(0.18, -0.23, 0.016, 0.14, 0.07, 0.01, "e03830")
		"shoes":
			for i in 2:
				_turn(10, 24, 0, Vector3(0.06 - i * 0.14, 0.12 - i * 0.2, i * 0.22 - 0.1), 0.86)
				_soft(0.06, 0, 0, 0.72, 0.22, 0.24, 0.1, "e84a40")
				_soft(-0.2, 0.12, 0, 0.26, 0.3, 0.23, 0.08, "3a5ac0")
				_box(0.04, -0.11, 0, 0.74, 0.06, 0.24, "f4e8d0")
				_box(0.06, 0.12, 0, 0.16, 0.03, 0.12, "fcfcfc")
		"lid":
			_turn(38, 20, 0)
			_soft(0, 0, 0, 0.78, 0.1, 0.62, 0.04, "70c8d8")
			_box(0, 0.05, 0, 0.64, 0.03, 0.48, "9ae4f0")
			_box(0.02, 0.07, 0.05, 0.42, 0.02, 0.16, "f0dca8")
			_box(0.02, 0.083, 0.05, 0.3, 0.01, 0.04, "3a3a44")
			_box(0.42, 0, 0, 0.1, 0.05, 0.16, "70c8d8")
		"ticket":
			_paper(0.44, 0.72, "f8c0d8", 0)
			for i in 3: _box(-0.11 + i * 0.11, 0.04, 0.014, 0.075, 0.2, 0.01, "5a2a48")
			_box(0, 0.25, 0.014, 0.3, 0.04, 0.01, "a85a80")
			_box(0, -0.22, 0.014, 0.3, 0.04, 0.01, "a85a80")
		"disguise":
			_ring(0, -0.2, 0.32, 0.045, "4a4a5a", 0, 180)
			for x: float in [-1.0, 1.0]:
				_bar(0.12 * x, 0.08, 0.22 * x, 0.26, 0.022, "7ae85a")
				_ball(0.23 * x, 0.31, 0, 0.12, 0.12, 0.12, "fcfcfc")
				_ball(0.23 * x, 0.31, 0.11, 0.05, 0.05, 0.02, "2a1c3a")
		"foil":
			_cyl(0, -0.26, 0, 0.42, 0.36, 0.08, "b0b8c0")
			_cyl(0, -0.2, 0, 0.3, 0.02, 0.58, "d8e0e8")
			for i in 9: _box(cos(i * 1.1) * 0.24 * (1.0 - i / 13.0), -0.14 + i * 0.05, absf(sin(i * 1.1)) * 0.24 * (1.0 - i / 13.0), 0.11, 0.09, 0.07, "f0f8fc" if i % 2 else "8a949e")
		"file":
			_turn(-8, 18, -5)
			_box(0, 0, 0, 0.72, 0.62, 0.05, "e0b870")
			_box(-0.2, 0.34, 0, 0.26, 0.09, 0.04, "e0b870")
			_box(0.03, 0.02, 0.03, 0.44, 0.13, 0.01, "fcf8ec")
			_box(0.03, 0.02, 0.037, 0.32, 0.04, 0.01, "3a3a44")
			_box(0.14, -0.19, 0.03, 0.28, 0.09, 0.01, "d84038")
		"card":
			_turn(-10, 18, -7)
			_soft(0, 0, 0, 0.84, 0.48, 0.03, 0.01, "e4d4b4")
			_box(0, 0.08, 0.02, 0.5, 0.07, 0.01, "4a4438")
			_box(0, -0.06, 0.02, 0.6, 0.04, 0.01, "8a8068")
			_box(-0.26, 0.0, 0.022, 0.08, 0.46, 0.01, "faf4e4")
		"mouse":
			_turn(24, -24, 0, Vector3(0, -0.08, 0))
			_soft(0, 0, 0.06, 0.42, 0.24, 0.66, 0.14, "ece4d0")
			_box(0, 0.115, -0.13, 0.02, 0.03, 0.26, "8a8474")
			_box(0, 0.1, 0.02, 0.36, 0.045, 0.02, "8a8474")
			_turn()
			for i in 5: _bar(0.1 + i * 0.05, 0.2 + sin(i * 0.9) * 0.09, 0.15 + i * 0.05, 0.2 + sin((i + 1) * 0.9) * 0.09, 0.024, "c8c0ac")
		"meatloaf":
			_turn(12, -24, 0)
			_box(0, -0.2, 0, 0.84, 0.05, 0.5, "d8e0e8")
			_soft(0, -0.02, 0, 0.7, 0.32, 0.36, 0.13, "a8603c")
			_soft(0, 0.1, 0, 0.62, 0.12, 0.26, 0.05, "e03828")
		"pumpkey": _keys("5a9ae0")
		"cellkey": _keys("c8d0d8", "fcf0c0")
		"libkey": _keys("d8a850", "8ac8a0")
		"boothkey": _keys("e84a40")
		"transkey": _keys("9a7ae8")
		"barnkey": _keys("7ac860")
		"lylekey": _keys("e8ecf0", "f07a70")
		"washkey": _keys("6ad8e8")
		"comickey": _keys("f0c840", "e870c0")
		"postcard":
			_turn(-8, 16, 6)
			_box(0, 0, 0, 0.86, 0.56, 0.02, "fcfcf8")
			_box(0, 0, 0.012, 0.78, 0.48, 0.01, "2a3260")
			_box(0, -0.18, 0.018, 0.78, 0.13, 0.01, "c8ccd8")
			_disc(0.18, 0.08, 0.02, 0.1, 0.01, "7ab8f0")
			for q: Array in [[-0.28, 0.14], [-0.1, 0.04], [-0.2, -0.04], [0.33, 0.17]]: _box(q[0], q[1], 0.02, 0.03, 0.03, 0.01, "ffffff")
		"form":
			_paper(0.6, 0.78, "fcfcf4", 0)
			_box(0, 0.3, 0.014, 0.44, 0.07, 0.01, "3a3a44")
			for i in 5:
				_box(0, 0.13 - i * 0.11, 0.014, 0.44, 0.012, 0.01, "a8a8b0")
				if i < Uses.signed(): _bar(-0.17, 0.155 - i * 0.11, 0.06 + i % 2 * 0.07, 0.175 - i * 0.11, 0.02, ["3a5ac0", "e03830", "2a2a30", "4aa050", "8a4ac8"][i], 0.02, 0.02)
		# ------------------------------------------------ what he's made, or is taking to somebody
		"made:key":
			_keys("e0b040")
			for i in 3:
				_turn(0, 0, 40 + i * 40, Vector3(0.18, 0.18, 0.08), 0.5)
				_ring(0, 0.3, 0.13, 0.05, ["d8dce0", "d08848", "7af0d0"][i])
				_bar(0, 0.16, 0, -0.2, 0.045, ["d8dce0", "d08848", "7af0d0"][i])
		"made:hook":
			_bar(-0.34, -0.4, 0.14, 0.14, 0.045, "a87848")
			_ring(0.24, 0.24, 0.13, 0.045, "d8dce0", -140, 110)
			_ball(0.14, 0.14, 0.02, 0.08, 0.08, 0.08, "e03830")
		"made:whistle":
			_turn(0, -28, 0)
			_bar(-0.3, 0, 0.1, 0.02, 0.05, "e0b040", 0, 0, 0.12)
			_bar(0.1, 0.02, 0.36, 0.03, 0.12, "f4cc60", 0, 0, 0.3)
			_box(-0.16, -0.14, 0, 0.08, 0.24, 0.08, "a87848")
		"made:goggles":
			for x: float in [-0.21, 0.21]:
				_ring(x, 0, 0.17, 0.05, "c08848")
				_disc(x, 0, 0, 0.15, 0.03, "7af0a8")
				_bar(x - 0.06, -0.04, x + 0.03, 0.08, 0.022, "e8fff0", 0.03, 0.03)
			for x: float in [-1.0, 1.0]: _bar(0.38 * x, 0, 0.47 * x, 0.05, 0.045, "4a3a30", 0, -0.2)
		"made:badge":
			_turn(-6, 16, 0)
			for i in 6: _bar(0, 0, cos(i * TAU / 6 + PI / 2) * 0.42, sin(i * TAU / 6 + PI / 2) * 0.42, 0.17, "f0c850", 0, 0, 0.03)
			_disc(0, 0, 0.12, 0.18, 0.06, "dccaa8")
			_box(0, 0, 0.16, 0.2, 0.05, 0.01, "4a4438")
		"made:balloon":
			_ball(0, 0.16, 0, 0.27, 0.29, 0.27, "f05a50")
			_ball(-0.1, 0.27, 0.2, 0.05, 0.07, 0.04, "ffb8b0")
			for x: float in [-0.1, 0.1]: _bar(x * 1.6, -0.08, x, -0.28, 0.014, "f0f0f0", 0.1, 0.1)
			_box(0, -0.36, 0, 0.27, 0.17, 0.2, "b88850")
		"hum:radio":
			_turn(-6, 18, 0)
			_soft(0, -0.12, 0, 0.8, 0.48, 0.24, 0.06, "b8683c")
			_disc(-0.18, -0.12, 0.13, 0.16, 0.02, "3a2c24")
			_ring(-0.18, -0.12, 0.09, 0.015, "a88868", 0, 360, 0.15)
			_box(0.2, -0.03, 0.125, 0.28, 0.12, 0.02, "fff0b8")
			for x: float in [0.12, 0.28]: _disc(x, -0.23, 0.14, 0.05, 0.05, "f4e8d0")
			_bar(0.3, 0.1, 0.12, 0.46, 0.018, "d8dce4")
		"mail:letter":
			_turn(-8, 16, -7)
			_box(0, 0, 0, 0.84, 0.54, 0.03, "fcf8ec")
			_box(0.3, 0.15, 0.02, 0.14, 0.16, 0.01, "e85a4a")
			for i in 3: _box(-0.05, 0.02 - i * 0.09, 0.02, 0.36 - 0.08 * i, 0.035, 0.01, "5a5e70")
		_:
			match id.get_slice(":", 0):
				"order":
					_turn(16, -28, 0)
					_box(0, -0.06, 0, 0.64, 0.46, 0.46, "cc9c64")
					_box(0, -0.06, 0, 0.1, 0.47, 0.47, "f0e0b8")
					_box(0.12, 0.175, 0.1, 0.24, 0.01, 0.16, "fcfcf4")
				"jar":
					_cyl(0, -0.38, 0, 0.27, 0.27, 0.56, "b8dce4")
					_ball(-0.05, -0.12, 0.22, 0.14, 0.11, 0.08, "8ad860")
					for x: float in [-0.1, 0.0]: _ball(x, -0.08, 0.3, 0.025, 0.03, 0.015, "1c2420")
					_cyl(0, 0.18, 0, 0.24, 0.24, 0.05, "b8dce4")
					_cyl(0, 0.22, 0, 0.29, 0.29, 0.13, "f0c040")
				_: return false
	return true


## The same hat that's on his head when he wears it.
func _hat(id: String) -> void:
	var who := Person.new()
	who._hat(m, id, 0.0)
	who.free()
	if m.v.is_empty(): return
	var b := AABB(m.v[0], Vector3.ZERO)
	for p in m.v: b = b.expand(p)
	var big := 0.92 / maxf(b.size.x, maxf(b.size.y + b.size.z * 0.26, 0.4))
	for i in m.v.size(): m.v[i] = (m.v[i] - b.get_center()) * big

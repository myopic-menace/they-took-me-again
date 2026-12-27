class_name Stage
extends Control
## The world on screen: a small picture drawn at an angle from above, shown large with hard edges.

var view: SubViewport
var cam: Camera3D
var env: Environment
var sun: DirectionalLight3D
var fill: DirectionalLight3D
var place: Place
var world: Node3D
var focus := Vector3.ZERO
var watch: Node3D # what the camera follows, instead of the player
var zoom := 11.5
var want_zoom := 11.5
var wide := 0.0 # how much more there is to see just now, when he's going fast
var shake := 0.0
var _shot: TextureRect
var _edge: MeshInstance3D
var _lows := 0 # how many buildings are down
var _dots := 2
var _ink: ShaderMaterial
var _glitch: ShaderMaterial
var faces: ShaderMaterial # the same, without the weather, for whoever is talking
var _hour := -1.0
var screen: ColorRect
var ink := 0.0 # how black and white it is
var rain := 0.0
var cloud := 0.0 # how much of the sun the weather has taken
var back := Color.BLACK # what's behind everything
var indoors := 0.0 # how much he's in a house with an outside, which is then held back
var _landed := false
var _day := 0.0 # how much daylight there is out there
var _lean := 0.0
var _lean_for := 0.0
var glitch := 0.0 # how unfinished it is


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _ready() -> void:
	clip_contents = true
	view = SubViewport.new()
	view.own_world_3d = true
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	view.positional_shadow_atlas_size = 1024
	add_child(view)
	_shot = TextureRect.new()
	_shot.texture = view.get_texture()
	_shot.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_shot.stretch_mode = TextureRect.STRETCH_SCALE
	_shot.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_shot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var im := ShaderMaterial.new()
	im.shader = load("res://shaders/ink.gdshader")
	_ink = im
	_glitch = ShaderMaterial.new()
	_glitch.shader = load("res://shaders/glitch.gdshader")
	faces = im.duplicate()
	add_child(_shot)
	screen = ColorRect.new()
	screen.set_anchors_preset(Control.PRESET_FULL_RECT)
	screen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sm := ShaderMaterial.new()
	sm.shader = load("res://shaders/screen.gdshader")
	screen.material = sm
	add_child(screen)
	world = Node3D.new()
	view.add_child(world)
	cam = Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.near = 1.0
	cam.far = 110.0
	cam.rotation_degrees = Vector3(-32, 45, 0)
	view.add_child(cam)
	_edge = MeshInstance3D.new()
	var q := QuadMesh.new()
	q.size = Vector2(2, 2)
	q.flip_faces = true
	_edge.mesh = q
	var em := ShaderMaterial.new()
	em.shader = load("res://shaders/edges.gdshader")
	em.render_priority = 100
	_edge.material_override = em
	_edge.extra_cull_margin = 16384
	_edge.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	cam.add_child(_edge)
	_edge.position.z = -5
	env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color.BLACK
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.tonemap_white = 1.6
	env.glow_enabled = true
	env.glow_intensity = 0.55
	env.glow_bloom = 0.02
	env.glow_hdr_threshold = 1.05
	env.adjustment_enabled = true
	env.adjustment_saturation = 0.92
	env.adjustment_contrast = 1.06
	var we := WorldEnvironment.new()
	we.environment = env
	view.add_child(we)
	sun = DirectionalLight3D.new()
	sun.shadow_enabled = true
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
	sun.directional_shadow_max_distance = 95.0
	sun.shadow_bias = 0.06
	sun.shadow_normal_bias = 1.0
	sun.light_specular = 0.0
	view.add_child(sun)
	fill = DirectionalLight3D.new() # a soft light from the camera's side, so nothing goes flat
	fill.rotation_degrees = Vector3(-35, 75, 0)
	fill.light_specular = 0.0
	view.add_child(fill)
	Settings.changed.connect(_fit)
	get_tree().root.size_changed.connect(_fit)
	resized.connect(_fit)
	_fit()


func _fit() -> void:
	var win := Vector2(get_tree().root.size)
	_dots = maxi(1, roundi(Settings.pixels * win.y / 800.0))
	if Settings.pixels == 1:
		_dots = maxi(1, roundi(win.y / 1100.0))
	view.size = Vector2i(ceili(win.x / _dots) + 2, ceili(win.y / _dots) + 2)
	var s := size.y / win.y * _dots # _process does this too, but not while the game's paused
	_shot.size = Vector2(view.size) * s
	_shot.position = Vector2(-s, -s)
	_edge.visible = Settings.outlines
	(_edge.material_override as ShaderMaterial).set_shader_parameter("lines", 1.0 if Settings.outlines else 0.0)
	_hour = -1.0


## Behind something that covers all of it, until there's a place to see.
func rest() -> void: view.render_target_update_mode = SubViewport.UPDATE_DISABLED


static var _drawn := {} # {whether there was a sky: one of each}. They're kept: it's all forgotten with the last of a kind

## The first time anything's drawn in a new way, a graphics card has to work out how, and the picture stops while it does: when it first
## rained, and at the first big building. So one of each is drawn here, too small to see, in the dark before he's anywhere. Once
## indoors and once out, because the light isn't the same.
func _draw_ahead() -> void:
	var out := place != null and place.sky
	if _drawn.has(out) or DisplayServer.get_name() == "headless": return
	var all := Node3D.new()
	var thin: Array[Material] = [Weather.film_(), LastStreet._thin(Color.WHITE), LastStreet._thin(Color(1, 1, 1, 0.1)), Parks._ripple()]
	var box := BoxMesh.new()
	box.size = Vector3.ONE * 0.002
	var m := Kit.Mesher.new()
	m.box(Vector3.ZERO, box.size, Color.WHITE)
	var ours := m.done()
	for q: Array in thin.map(func(t: Material) -> Array: return [t, box]) + thin.map(func(t: Material) -> Array: return [t, ours]) + [[Kit.solid, ours], [Kit.building, ours]]:
		var n := Kit.show(q[1])
		n.material_override = q[0]
		if q[0] in thin: n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		all.add_child(n)
	for i in 2: # words, and words with half of them gone
		var l := Kit.label(Transform3D(cam.basis), ".", 0.002, Color.WHITE)
		l.transparency = i * 0.5
		all.add_child(l)
	for n: GeometryInstance3D in Weather.in_the_air():
		thin.append(n.material_override if n.material_override else ((n as CPUParticles3D).mesh as QuadMesh).material)
		all.add_child(n)
	_drawn[out] = thin
	view.add_child(all)
	all.position = focus
	for i in 4: await get_tree().process_frame
	all.queue_free()


func show_place(p: Place) -> void:
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	if place and place != p:
		world.remove_child(place)
	place = p
	glitch = 0.0
	_landed = true
	if p.get_parent() != world:
		world.add_child(p)
	_hour = -1.0


## Sets the light for an hour of the day, 0 to 24.
func relight() -> void:
	var h := _hour
	_hour = -1.0
	light(h)


func light(hour: float) -> void:
	if place and place.key == "hill": # it is always late up there
		hour = 22.0
	if place and place.key == "lake": # the last of the sun, all the time
		hour = 18.7
	if place and place.key == "fair": # the lights look better
		hour = 19.0
	if absf(hour - _hour) < 0.01:
		return
	_hour = hour
	if place == null:
		return
	if place.key == "moon": # hard sun, black sky, and somebody has a switch for it
		var on := not G.did("moon_off")
		sun.visible = true
		sun.rotation_degrees = Vector3(-34, -52, 0)
		sun.light_color = Color("fff6e4") if on else Color("6a7ab0")
		sun.light_energy = 1.35 if on else 0.16
		env.ambient_light_color = Color("7a86a8")
		env.ambient_light_energy = 0.42 if on else 0.3
		back = Color("04050a")
		fill.light_energy = 0.06
		_lamps(0.7 if on else 1.0)
		return
	if not place.sky or place.key == "home":
		sun.visible = place.key == "home"
		if sun.visible:
			sun.rotation_degrees = Vector3(-48, 20, 0)
			sun.light_color = Color("d8b8ff")
			sun.light_energy = 0.55
		env.ambient_light_color = place.tint
		env.ambient_light_energy = place.glow * 1.5
		back = Color("1c1430") if sun.visible else Color("050408")
		fill.light_energy = 0.2
		fill.light_color = place.tint
		_lamps(1.0)
		return
	sun.visible = true
	var day: Array = Hours.sun()
	var gone: float = (hour - day[0]) / (day[1] - day[0]) # how far over it's got
	var up := clampf(sin(gone * PI), 0.0, 1.0) if Hours.light(hour) else 0.0
	_day = smoothstep(0.0, 0.3, up)
	var low := clampf(1.0 - up * 1.6, 0.0, 1.0)
	if up > 0.0:
		sun.rotation_degrees = Vector3(-22 - up * 34, lerpf(100, -40, gone), 0)
		sun.light_color = Color("fff0d4").lerp(Color("ff9a5a"), low)
		sun.light_energy = 0.5 + up * 1.15
		env.ambient_light_color = Color("a8b4c8").lerp(Color("a08aa0"), low)
		env.ambient_light_energy = 0.6 + up * 0.3
		sun.light_energy *= 1.0 - 0.86 * cloud
		env.ambient_light_energy *= 1.0 - 0.12 * cloud
		env.ambient_light_color = env.ambient_light_color.lerp(Color("8a9cb8"), cloud * 0.7)
		up *= 1.0 - 0.45 * cloud # and the street lamps come on
	else:
		sun.rotation_degrees = Vector3(-46, -25, 0)
		sun.light_color = Color("8aa6e0")
		sun.light_energy = 0.42
		env.ambient_light_color = Color("5a6a9c")
		env.ambient_light_energy = 0.95 if place.key == "hill" else 0.55 # few lamps up there
		if place.key in Bike.RIDES and not BigDay.dark(place): # and darker still, once there's a lamp for his bicycle
			sun.light_energy *= Gearbox.nights()
			env.ambient_light_energy *= Gearbox.nights()
	if BigDay.dark(place): BigDay.night(self, up)
	fill.light_color = env.ambient_light_color
	fill.light_energy = 0.10 + up * 0.1
	back = Color("5c6874" if Seasons.white(place) else "2c3a2a").lerp(Color("0a0e16"), 1.0 - up)
	_lamps(clampf(1.0 - up * 1.4, 0.0, 1.0))


## How much light he needs around him to be seen: none in daylight, and none where the dark is the look.
func gloom() -> float:
	if place == null or place.key in ["noir", "moon"]:
		return 0.0
	return 0.0 if sun.visible and sun.light_energy > 0.7 * (1.0 - 0.86 * cloud) and place.inside < 0 else 2.0


func _lamps(on: float) -> void:
	var out := BigDay.dark(place) # the power is
	var block := Storm.dark(place)
	for l: OmniLight3D in get_tree().get_nodes_in_group("lamps"):
		var at := l.global_position
		var was: Variant = l.get_meta("lit") if l.has_meta("lit") else null # [where it was, whether that's out of doors, in which place]: hardly any of them ever move
		if was == null or was[0] != at or was[2] != place:
			was = [at, place != null and place.sky and place.is_ancestor_of(l) and place.room_of(at) < 0, place]
			l.set_meta("lit", was)
		var energy := float(l.get_meta("energy")) * (on if was[1] else 1.0) * 1.45
		if out: energy *= 1.0 if l.has_meta("own") else BigDay.lamp(l, was[1])
		elif block and Storm.in_block(at): energy *= 1.0 if l.has_meta("own") else BigDay.lamp(l, was[1])
		elif l.has_meta("color"): BigDay.lit_again(l)
		if energy == l.light_energy and l.visible == (energy > 0.02): continue
		l.light_energy = energy
		l.visible = energy > 0.02


func _process(dt: float) -> void:
	zoom = lerpf(zoom, want_zoom, 1.0 - exp(-dt * 6.0))
	if place and place.key != "noir": ink = 0.0
	_shot.material = _ink if ink > 0.0 else _glitch if glitch > 0.0 else null
	if glitch > 0.0: _glitch.set_shader_parameter("glitch", glitch)
	if ink > 0.0:
		rain = move_toward(rain, 1.0 if place.room_of(focus) < 0 else 0.0, dt * 5.0)
		_ink.set_shader_parameter("ink", ink)
		_ink.set_shader_parameter("rain", rain)
		faces.set_shader_parameter("ink", ink)
	_lean_for -= dt
	_lean = move_toward(_lean, 1.0 if _lean_for > 0.0 and watch == null else 0.0, dt / 0.9)
	var big := zoom * (1.0 + wide) * (1.0 - 0.28 * smoothstep(0.0, 1.0, _lean))
	cam.size = big
	_shelter(dt)
	env.background_color = back.darkened(lerpf(0.8, 0.55, _day) * indoors)
	var bg := env.background_color.lerp(Weather.murk, Weather.thick * 0.85).srgb_to_linear() # what he can't see is lost in the fog
	RenderingServer.global_shader_parameter_set("far_off", Vector4(bg.r, bg.g, bg.b, 1.0 if place and place.sky else 0.0))
	_far_side()
	var target := focus
	shake = maxf(0.0, shake - dt * 1.4)
	if shake > 0.0 and Settings.jolts:
		target += Vector3(randf() - 0.5, randf() - 0.5, randf() - 0.5) * shake * 0.6
	var b := cam.global_basis
	var per := big / view.size.y # metres to one drawn dot
	var x := target.dot(b.x) / per
	var y := target.dot(b.y) / per
	var sx := roundf(x)
	var sy := roundf(y)
	cam.position = b.x * sx * per + b.y * sy * per + b.z * (target.dot(b.z) + 50.0)
	# what was rounded off is put back by nudging the big picture
	var s := size.y / float(get_tree().root.size.y) * _dots
	_shot.size = Vector2(view.size) * s
	_shot.position = Vector2(-s - (x - sx) * s, -s + (y - sy) * s)


## A building that's down is still in his way: what's on the far side of it goes dark (edges.gdshader).
func _far_side() -> void:
	var l: Array = place.lows() if place else []
	if l.is_empty() and _lows == 0: return
	_lows = l.size()
	_edge.visible = Settings.outlines or _lows > 0
	var m: ShaderMaterial = _edge.material_override
	m.set_shader_parameter("lows", _lows)
	if _lows == 0: return
	var where := PackedVector4Array()
	var how := PackedFloat32Array()
	var of := PackedInt32Array()
	var far := PackedFloat32Array()
	for q: Array in l:
		var r: Rect2 = q[0]
		where.append(Vector4(r.position.x, r.position.y, r.end.x, r.end.y))
		how.append(q[1])
		of.append(q[2])
		far.append(q[3])
	where.resize(6)
	how.resize(6)
	of.resize(6)
	far.resize(6)
	m.set_shader_parameter("low", where)
	m.set_shader_parameter("low_how", how)
	m.set_shader_parameter("low_of", of)
	m.set_shader_parameter("low_far", far)
	m.set_shader_parameter("eye", Vector2(place.looks_from.x, place.looks_from.z))


## Something big has just happened, so it goes in a little closer for a while, and back out by itself. When a scene's looking at
## something, or it's close already, that's how close it stays.
func lean_in(secs := 3.0) -> void:
	if watch == null and want_zoom > 7.0: _lean_for = secs


## Eases between out of doors and in. When a scene looks at something outside, the outside is what there is to see.
func _shelter(dt: float) -> void:
	if place == null: return
	var at := place.sheltered(watch.global_position if watch and is_instance_valid(watch) and watch.is_inside_tree() else Vector3.INF)
	if place.inside != -2 and _landed: # he's only just got here, so there's nothing to ease from
		_landed = false
		indoors = 1.0 if at else 0.0
	indoors = move_toward(indoors, 1.0 if at else 0.0, dt * 3.5)
	if at:
		var r: Rect2i = place.houses[place.inside_house].rect
		RenderingServer.global_shader_parameter_set("home_rect", Vector4(r.position.x, r.position.y, r.end.x, r.end.y))
	RenderingServer.global_shader_parameter_set("indoors", smoothstep(0.0, 1.0, indoors))
	RenderingServer.global_shader_parameter_set("daylight", _day)
	place.hush(indoors > 0.5)


func to_screen(p: Vector3) -> Vector2:
	return _shot.position + cam.unproject_position(p) * (_shot.size / Vector2(view.size))


func to_ground(at: Vector2, y := 0.0) -> Vector3:
	var q := (at - _shot.position) / (_shot.size / Vector2(view.size))
	var o := cam.project_ray_origin(q)
	var n := cam.project_ray_normal(q)
	return o + n * ((y - o.y) / n.y)

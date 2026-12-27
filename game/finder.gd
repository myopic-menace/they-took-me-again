class_name Finder
extends Mini
## Through the camera. The town as it is, from where he's standing, at the height of his eyes, with what makes a good shot written down
## beside it. The marks go green as he moves, so he knows before he presses anything. The first two make a picture that can be used. With
## the third it's a good one.
##
##   var got := await Finder.shoot(g, {...}) -> {"got": 0 none, 1 usable, 2 good, "im": Image, or null when nothing's being drawn}
##     "head", "say"     whoever wants it, and what of
##     "at"              a Callable -> Vector3, or a Vector3: the middle of what it's of. He's already turned toward it when it comes up
##     "marks"           three of [words, func(f: Finder) -> bool, what's wrong when it isn't so]
##     "pay"             ["$4", "$8"], if it's worth something
##     "act"             optional, func(dt): what goes on in front of the camera meanwhile
##     "timer"           optional, func(f: Finder, left: float): once it's pressed, he's got five seconds to get round there himself
##     "call"            optional, [words, func()]: something he can do meanwhile, with the button he explains things with
##     "finish"          optional, func(im: Image, got: int): what's become of it on the way
##     "hide"            whoever shouldn't be about
##     "auto"            optional, func(f: Finder): for the robot, whatever he'd do besides looking at it
## For the marks: middle_(at, how far off), tall(at, how high), whole(at, how wide, how high), sees(at, how high), lens zoom() is in all of them.

const EYES := 1.65
const FOV := 42.0
const TAKES := 0.84 # how much of the height is inside the corners. The rest's only for looking about
const WALK := 1.7
const TIMER := 5.0
const LENS := "res://extras/lens.gd"

static var _last := {}
static var up: Finder = null # the one he's looking through

var g: Game
var view: SubViewport
var cam: Camera3D
var env: Environment
var sky: ShaderMaterial
var pic: TextureRect
var over_: Control
var yaw := 0.0
var pitch := 0.0
var close := 1.0 # the lens
var lit: Array[bool] = [false, false, false]
var why := ""
var _why_for := 0.0
var still: ImageTexture # the one he's just taken
var got := 0
var left := -1.0 # of the timer
var flash := 0.0
var _bob := 0.0
var _mouse := Vector2.ZERO
var _was_mouse := Input.MOUSE_MODE_VISIBLE
var _stuck := 0.0
var _shut := false


static func shoot(game: Game, what: Dictionary) -> Dictionary:
	_last = {"got": 0, "im": null}
	var f := Finder.new(what)
	f.g = game
	await game.play(f)
	return _last


func _init(opts := {}) -> void:
	super(opts)
	page_only = true


# ================================================================ up, and down again

func begin() -> void:
	up = self
	var me := g.norb.position
	var to := at_() - me
	yaw = atan2(-to.x, -to.z) if (to * Vector3(1, 0, 1)).length() > 0.3 else g.norb.rotation.y + PI
	pitch = clampf(atan2(to.y - EYES, (to * Vector3(1, 0, 1)).length()), -0.5, 0.6)
	yaw += 0.16 # nearly
	g.norb.speed = 0.0
	g.norb.visible = false
	g.stage.rest()
	view = SubViewport.new()
	view.size = _big()
	view.world_3d = g.stage.view.find_world_3d()
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	view.positional_shadow_atlas_size = 1024
	view.msaa_3d = Viewport.MSAA_2X
	cam = Camera3D.new()
	cam.near = 0.25
	cam.far = 170.0
	env = g.stage.env.duplicate()
	_sky()
	cam.environment = env
	view.add_child(cam)
	add_child(view)
	cam.current = true
	pic = TextureRect.new()
	pic.texture = view.get_texture()
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(pic)
	over_ = Control.new()
	over_.mouse_filter = Control.MOUSE_FILTER_IGNORE
	over_.draw.connect(_glass)
	add_child(over_)
	if not robot and DisplayServer.get_name() != "headless":
		_was_mouse = Input.mouse_mode
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Sound.play("tick", -6.0)
	_look()


func _exit_tree() -> void: _down()


func _down() -> void:
	if _shut: return
	_shut = true
	if up == self: up = null
	if not robot and DisplayServer.get_name() != "headless": Input.mouse_mode = _was_mouse
	if g == null or not is_instance_valid(g): return
	if g.norb != null and is_instance_valid(g.norb):
		g.norb.visible = g.locker == ""
		g.norb.turn(yaw + PI, true)
		g.norb.speed = 0.0
	if g.stage != null: g.stage.view.render_target_update_mode = SubViewport.UPDATE_ALWAYS


# ================================================================ what the marks ask

func at_() -> Vector3: return (o.at as Callable).call() if o.at is Callable else o.at as Vector3


func half() -> float: return tan(deg_to_rad(FOV) / 2) / close


## Where that is in the picture: 0, 0 is the middle, 1 the top or the bottom edge, and 1.25 the sides. Nowhere near it if it's behind him.
func spot(at: Vector3) -> Vector2:
	var q := cam.global_transform.affine_inverse() * at
	if q.z > -0.2: return Vector2(99, 99)
	var k := 1.0 / half()
	return Vector2(q.x, -q.y) * k / -q.z


func middle_(at: Vector3, off := 0.3) -> bool: return spot(at).length() < off


## How much of the picture's height something as tall as that takes up, standing there.
func fills(at: Vector3, high: float) -> float:
	var far := (at - cam.global_position).length()
	return high / (2.0 * far * half())


## All of it's in the picture, from the ground up, with a bit to spare.
func whole(foot: Vector3, wide: float, high: float) -> bool:
	var side := cam.global_basis.x * wide / 2
	for q: Vector3 in [foot - side, foot + side, foot - side + Vector3(0, high, 0), foot + side + Vector3(0, high, 0)]:
		var s := spot(q)
		if absf(s.x) > 1.2 or absf(s.y) > 0.96: return false
	return true


## Nothing's in the way of it.
func sees(at: Vector3) -> bool:
	var me := cam.global_position * Vector3(1, 0, 1)
	var to := at * Vector3(1, 0, 1)
	return g.place.clear(me, to + (me - to).limit_length(0.7))


# ================================================================ every frame

func step(dt: float) -> void:
	flash = maxf(0.0, flash - dt * 2.6)
	_why_for = maxf(0.0, _why_for - dt)
	if o.has("act"): (o.act as Callable).call(dt)
	for who: String in g.place.folk: # from down here there's nothing between him and them but what's really there
		var f: Person = g.place.folk[who]
		if f != g.norb and not f.has_meta("aside") and g.place.room_of(f.position) < 0: f.visible = not o.get("hide", []).has(who)
	if still != null: return
	if g.norb == null or not is_instance_valid(g.norb): return end(0.0)
	if left >= 0.0:
		var was := ceili(left)
		left = maxf(0.0, left - dt)
		(o.timer as Callable).call(self, left)
		if ceili(left) < was and left > 0.0: Sound.play("tick", -4.0)
		_look()
		_judge()
		if left <= 0.0: _take()
		return
	if not robot:
		_aim(dt)
		_step(dt)
	_look()
	_judge()


func _aim(dt: float) -> void:
	var s := Vector2.ZERO
	var x := JOY_AXIS_RIGHT_X ^ 2 if Controls.picked.get("stick", 0) else JOY_AXIS_RIGHT_X
	for d in Input.get_connected_joypads():
		var q := Vector2(Input.get_joy_axis(d, x), Input.get_joy_axis(d, x + 1))
		if q.length() > 0.16 and q.length() > s.length(): s = q
	if s != Vector2.ZERO: s = s.normalized() * pow(clampf((s.length() - 0.16) / 0.8, 0.0, 1.0), 1.7)
	s.x += Input.get_axis("g_prev", "g_next") if not Controls.pad else 0.0 # with no mouse
	s.y += Input.get_axis("g_near", "g_farther") if not Controls.pad else 0.0
	var slow := (0.55 if lit[0] else 1.0) / close # steadier, once it's nearly there
	yaw -= s.x * dt * 1.9 * slow + _mouse.x * 0.0021 / close
	pitch = clampf(pitch - s.y * dt * 1.25 * slow - _mouse.y * 0.0021 / close, -0.9, 1.1)
	_mouse = Vector2.ZERO


## Slowly, with one eye shut.
func _step(dt: float) -> void:
	var s := Controls.stick()
	if s.length() < 0.1:
		_bob = 0.0
		return
	var by := Vector3(s.x, 0, s.y).rotated(Vector3.UP, yaw) * WALK * dt
	var was := g.norb.position
	var to: Vector3 = g.place.round_off(was, by)
	g.norb.position = Vector3(to.x, was.y, to.z)
	if g.norb.position.distance_to(was) > 0.2 * by.length(): _bob += dt * 7.5


func _look() -> void:
	cam.fov = rad_to_deg(2.0 * atan(half() / TAKES))
	if left < 0.0: cam.global_position = g.norb.position + Vector3(0, EYES + sin(_bob) * 0.025, 0)
	cam.basis = Basis.from_euler(Vector3(pitch, yaw, 0))
	RenderingServer.global_shader_parameter_set("see_round", 0.0)
	var h := _haze()
	var c := h.srgb_to_linear()
	RenderingServer.global_shader_parameter_set("far_off", Vector4(c.r, c.g, c.b, 1.0))
	_paint_sky(h)


func _judge() -> void:
	for i in 3:
		var now: bool = (o.marks[i][1] as Callable).call(self)
		if now and not lit[i] and t > 0.5 and not robot: Sound.play("tick", -10.0, 1.0 + i * 0.12)
		lit[i] = now


func _press() -> void:
	if left >= 0.0: return
	if o.has("timer"):
		left = TIMER
		g.norb.visible = true
		Sound.play("tick")
		return
	_take()


func _take() -> void:
	Sound.play("camera")
	flash = 1.0
	left = -1.0
	if not lit[0] or not lit[1]:
		why = o.marks[0 if not lit[0] else 1][2]
		_why_for = 4.0
		if o.has("timer"): g.norb.visible = false
		return
	got = 2 if lit[2] else 1
	var im: Image = null
	if DisplayServer.get_name() != "headless":
		im = view.get_texture().get_image()
		if im != null and not im.is_empty():
			im.convert(Image.FORMAT_RGB8)
			var tall := im.get_height() * TAKES
			im = im.get_region(Rect2i(Vector2i((im.get_width() - tall * 1.25) / 2.0, (im.get_height() - tall) / 2.0), Vector2i(tall * 1.25, tall)))
			im.resize(450, 360, Image.INTERPOLATE_LANCZOS)
			if o.has("finish"): (o.finish as Callable).call(im, got)
			still = ImageTexture.create_from_image(im)
			view.render_target_update_mode = SubViewport.UPDATE_DISABLED
	if still == null: still = ImageTexture.new()
	_stuck = t
	_last = {"got": got, "im": im}


func _again() -> void:
	still = null
	_last = {"got": 0, "im": null}
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	if o.has("timer"): g.norb.visible = false


func _input(e: InputEvent) -> void:
	if ended or t < 0.35: return
	if e is InputEventMouseMotion:
		_mouse += e.relative
		return
	if still != null:
		if t - _stuck < 0.5: return
		if pressed(e): end(1.0)
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_photo"): _again()
		else: return
	elif pressed(e) or e.is_action_pressed("g_photo"): _press()
	elif e.is_action_pressed("g_back"):
		if left >= 0.0:
			left = -1.0
			g.norb.visible = false
		else: end(0.0)
	elif e.is_action_pressed("g_lecture") and o.has("call"): (o.call[1] as Callable).call()
	elif e.is_action_pressed("g_run") and lens() > 1.0: close = lens() if close == 1.0 else 1.0
	else: return
	get_viewport().set_input_as_handled()


## How far the lens goes in, if he's got one.
static func lens() -> float:
	return float(load(LENS).call("zoom")) if ResourceLoader.exists(LENS) else 1.0


func auto() -> void:
	if still != null: return end(1.0)
	if left >= 0.0: return
	var q := at_() - cam.global_position
	yaw = atan2(-q.x, -q.z)
	pitch = atan2(q.y, (q * Vector3(1, 0, 1)).length())
	if o.has("auto"): (o.auto as Callable).call(self)
	_look()
	_judge()
	if lit[0] and lit[1] and (lit[2] or t > 20.0) or o.has("timer") and t > 1.0: _press()
	elif t > 30.0: end(0.0)


# ================================================================ the sky, which nobody's needed till now

const SKY := "shader_type sky;
render_mode use_quarter_res_pass;
uniform vec3 top : source_color;
uniform vec3 low : source_color;
uniform vec3 glow : source_color;
uniform vec3 sun_way;
uniform float disc;
uniform float stars;
float hash(vec3 p) { return fract(sin(dot(p, vec3(127.1, 311.7, 74.7))) * 43758.5453); }
void sky() {
	vec3 d = EYEDIR;
	float up = clamp(d.y, 0.0, 1.0);
	vec3 c = mix(low, top, pow(up, 0.55));
	float by = max(dot(d, sun_way), 0.0);
	c = mix(c, glow, pow(by, 5.0) * 0.75 * (1.0 - up));
	c += vec3(1.0, 0.9, 0.7) * (pow(by, 900.0) * 0.5 + pow(by, 90.0) * 0.18) * disc * step(0.0, sun_way.y + 0.06);
	vec3 g = d * 90.0;
	float s = hash(floor(g));
	c += vec3(smoothstep(0.9965, 1.0, s) * smoothstep(0.55, 0.1, length(fract(g) - 0.5)) * stars * smoothstep(0.02, 0.2, d.y));
	float a = acos(clamp(dot(d, sun_way), -1.0, 1.0));
	c = mix(c, vec3(1.0, 0.86, 0.55) * 1.25, (1.0 - smoothstep(0.050, 0.054, a)) * disc);
	COLOR = mix(low, c, smoothstep(-0.004, 0.012, d.y));
}"
static var _shader: Shader


func _sky() -> void:
	if _shader == null:
		_shader = Shader.new()
		_shader.code = SKY
	sky = ShaderMaterial.new()
	sky.shader = _shader
	var s := Sky.new()
	s.sky_material = sky
	s.radiance_size = Sky.RADIANCE_SIZE_32
	s.process_mode = Sky.PROCESS_MODE_INCREMENTAL
	env.sky = s
	env.background_mode = Environment.BG_SKY
	env.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED


## How high the sun is, 0 on the ground and 1 at the top of its day, and less than nothing once it's down. It goes from the east to the west, as they say it does.
static func sun_up(h: float) -> float:
	var d: Array = Hours.sun()
	return sin((h - float(d[0])) / (float(d[1]) - float(d[0])) * PI) if h > float(d[0]) - 1.0 and h < float(d[1]) + 1.0 else -1.0


static func sun_way(h: float) -> Vector3:
	var d: Array = Hours.sun()
	var gone := (h - float(d[0])) / (float(d[1]) - float(d[0]))
	var high := sun_up(h) * 0.72
	var low := Vector3(cos(gone * PI) * cos(high), sin(high), 0.55 * sin(clampf(gone, 0.0, 1.0) * PI)).normalized()
	var to := Basis.from_euler(Vector3(deg_to_rad(-22.0 - sun_up(h) * 34.0), deg_to_rad(lerpf(100.0, -40.0, clampf(gone, 0.0, 1.0))), 0)).z # stage.gd's, so it's where the shadows say it is
	return low.lerp(to, smoothstep(0.15, 0.6, sun_up(h))).normalized()


func _haze() -> Color:
	var up_ := sun_up(g.hour)
	var c := Color("141a2c").lerp(Color("e09a72"), smoothstep(-0.32, -0.02, up_)).lerp(Color("c4d4de"), smoothstep(0.04, 0.42, up_))
	return c.lerp(Color("9aa4ae") if up_ > 0.0 else Color("1c2230"), g.stage.cloud * 0.8)


func _paint_sky(low: Color) -> void:
	var up_ := sun_up(g.hour)
	var c := Color("060a18").lerp(Color("4a4a7c"), smoothstep(-0.32, 0.0, up_)).lerp(Color("5c94c8"), smoothstep(0.04, 0.42, up_))
	sky.set_shader_parameter("top", c.lerp(Color("76828e") if up_ > 0.0 else Color("10141e"), g.stage.cloud * 0.8))
	sky.set_shader_parameter("low", low)
	sky.set_shader_parameter("glow", Color("ffb060").lerp(Color("fff0d0"), smoothstep(0.1, 0.5, up_)) if up_ > -0.25 else low)
	sky.set_shader_parameter("sun_way", sun_way(g.hour))
	sky.set_shader_parameter("disc", clampf(1.0 - g.stage.cloud * 1.2, 0.0, 1.0))
	sky.set_shader_parameter("stars", smoothstep(-0.05, -0.4, up_) * (1.0 - g.stage.cloud))


# ================================================================ drawing

const PAPER := Color("efe6cf")
const INK := Color("2c2620")

## As much of the town as there's screen for.
func _big() -> Vector2i:
	var all := get_viewport_rect().size
	return Vector2i(all * minf(1.0, 900.0 / all.y))


func _hint() -> String:
	if still != null: return "%s Keep it.  %s Take another." % [Controls.key("use"), Controls.key("back")]
	if left >= 0.0: return ""
	var s := "%s Take it.  " % Controls.key("use")
	s += "%s Walk.  %s Turn.  " % [Controls.key("move"), Controls.key("read") if Controls.pad else "Mouse"]
	if o.has("call"): s += "%s %s.  " % [Controls.key("lecture"), o.call[0]]
	if lens() > 1.0: s += "%s Lens.  " % Controls.key("run")
	return s + "%s Put it away." % Controls.key("back")


func _draw() -> void:
	top_line = o.get("title", "THROUGH THE CAMERA")
	grow()
	var all := get_global_transform().affine_inverse() * get_viewport_rect()
	for q: Control in [pic, over_]:
		q.position = all.position
		q.size = all.size
		q.show_behind_parent = true
	if view.size != _big(): view.size = _big()
	over_.queue_redraw()
	if still == null:
		draw_set_transform(Vector2(all.end.x - 252, all.position.y + 18), 0.018, Vector2.ONE * 0.86)
		_note(Rect2(0, 0, 270, tall(o, 270)))
		draw_set_transform(Vector2.ZERO)
	var line := Controls.tidy(_hint())
	var wide := Kit.ui.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
	if line != "":
		draw_rect(Rect2(all.get_center().x - wide / 2 - 14, all.end.y - 42, wide + 28, 32), Color(0.05, 0.05, 0.06, 0.85))
		middle(Vector2(all.get_center().x, all.end.y - 19), line, 21, UI.TEXT)


## What they're after, on a bit of the paper's own paper.
func _note(r: Rect2) -> void: note(self, r, o, lit)


## How long a card has to be.
static func tall(q: Dictionary, wide: float) -> float:
	var w := wide - 30
	var y := 76.0 + Kit.post_bold.get_multiline_string_size(q.get("say", ""), HORIZONTAL_ALIGNMENT_LEFT, w, 22, 4).y
	if q.get("where", "") != "": y += 14 + Kit.post_italic.get_multiline_string_size(q.where, HORIZONTAL_ALIGNMENT_LEFT, w, 19, 2).y
	y = maxf(y + 6, 150.0) + 66
	for i in 3: y += 12 + Kit.ui.get_multiline_string_size(q.marks[i][0], HORIZONTAL_ALIGNMENT_LEFT, w - 31, 20, 2).y
	return y + 14


## The same card, for wherever else it's shown.
static func note(on: CanvasItem, r: Rect2, q: Dictionary, done: Array) -> void:
	on.draw_rect(Rect2(r.position + Vector2(4, 5), r.size), Color(0, 0, 0, 0.5))
	on.draw_rect(r, PAPER)
	var x := r.position.x + 16
	var w := r.size.x - 30
	on.draw_string(Kit.black, Vector2(x, r.position.y + 34), q.get("head", ""), HORIZONTAL_ALIGNMENT_LEFT, w, 25, INK)
	on.draw_line(Vector2(x, r.position.y + 44), Vector2(r.end.x - 14, r.position.y + 44), INK, 2)
	on.draw_multiline_string(Kit.post_bold, Vector2(x, r.position.y + 70), q.get("say", ""), HORIZONTAL_ALIGNMENT_LEFT, w, 22, 4, INK)
	var y := r.position.y + 76 + Kit.post_bold.get_multiline_string_size(q.get("say", ""), HORIZONTAL_ALIGNMENT_LEFT, w, 22, 4).y
	if q.get("where", "") != "":
		on.draw_multiline_string(Kit.post_italic, Vector2(x, y + 14), q.where, HORIZONTAL_ALIGNMENT_LEFT, w, 19, 2, INK)
		y += 14 + Kit.post_italic.get_multiline_string_size(q.where, HORIZONTAL_ALIGNMENT_LEFT, w, 19, 2).y
	y = maxf(y + 6, r.position.y + 150)
	var pay: Array = q.get("pay", ["", ""])
	for i in 3:
		if i == 0: y = _over(on, x, y, w, "To use it", pay[0], done[0] and done[1])
		if i == 2: y = _over(on, x, y + 6, w, "To make it good", pay[1], done[0] and done[1] and done[2])
		on.draw_circle(Vector2(x + 11, y + 13), 11, Color("3f9a5c") if done[i] else Color("cfc4a8"))
		on.draw_arc(Vector2(x + 11, y + 13), 11, 0, TAU, 24, INK, 2.0)
		if done[i]: on.draw_polyline([Vector2(x + 5, y + 13), Vector2(x + 10, y + 18), Vector2(x + 18, y + 7)], Color.WHITE, 3.0)
		var s: String = q.marks[i][0]
		on.draw_multiline_string(Kit.ui, Vector2(x + 31, y + 20), s, HORIZONTAL_ALIGNMENT_LEFT, w - 31, 20, 2, INK)
		y += 12 + Kit.ui.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, w - 31, 20, 2).y


static func _over(on: CanvasItem, x: float, y: float, w: float, s: String, pay: String, lit_: bool) -> float:
	on.draw_string(Kit.post_italic, Vector2(x, y + 16), s, HORIZONTAL_ALIGNMENT_LEFT, w, 19, INK)
	if pay != "": on.draw_string(Kit.post_bold, Vector2(x, y + 16), pay, HORIZONTAL_ALIGNMENT_RIGHT, w, 21, Color("2c7a48") if lit_ else Color("8a7d66"))
	on.draw_line(Vector2(x, y + 23), Vector2(x + w, y + 23), Color(INK, 0.35), 1)
	return y + 30


## What's on the glass.
func _glass() -> void:
	var s := over_.size
	var mid := s / 2
	var in_ := Vector2(1.25, 1.0) * s.y * TAKES / 2 # what's in the picture
	if still != null:
		over_.draw_rect(Rect2(Vector2.ZERO, s), Color(0.03, 0.03, 0.05, 0.72))
		var at := Rect2(mid - in_ * 0.86 - Vector2(0, 12), in_ * 1.72)
		over_.draw_rect(at.grow(12).grow_side(SIDE_BOTTOM, 34), Color("f6f2e6"))
		if still.get_width() > 0: over_.draw_texture_rect(still, at, false)
	else:
		for q: Vector2 in [Vector2(1, 1), Vector2(-1, 1), Vector2(1, -1), Vector2(-1, -1)]:
			var c := mid - q * in_
			for by: Vector2 in [Vector2(34 * q.x, 0), Vector2(0, 34 * q.y)]:
				over_.draw_line(c, c + by, Color(0, 0, 0, 0.55), 5)
				over_.draw_line(c, c + by, Color.WHITE, 2.5)
		var ok := lit[0] and lit[1]
		var c := UI.AMBER if ok and lit[2] else UI.GREEN if ok else Color.WHITE
		for k: float in [4.5, 2.0]:
			over_.draw_arc(mid, 15, 0, TAU, 28, Color(0, 0, 0, 0.5) if k > 3 else c, k, true)
			if lit[0]: over_.draw_circle(mid, 2.5 + k * 0.4, Color(0, 0, 0, 0.5) if k > 3 else c)
	if left > 0.0:
		for k in 2: over_.draw_string(Kit.bold, Vector2(3 - k * 3, mid.y + 40 + 3 - k * 3), str(ceili(left)), HORIZONTAL_ALIGNMENT_CENTER, s.x, 110, Color(0, 0, 0, 0.6) if k == 0 else Color.WHITE)
	var line := "" if still != null else why if _why_for > 0.0 else ""
	if still != null: line = "That's a good one." if got == 2 else "They can use it. A good one's got all three."
	if line != "":
		var wide := Kit.ui.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
		over_.draw_rect(Rect2(mid.x - wide / 2 - 14, s.y - 84, wide + 28, 32), Color(0.05, 0.05, 0.06, 0.88))
		over_.draw_string(Kit.ui, Vector2(mid.x - wide / 2, s.y - 61), line, HORIZONTAL_ALIGNMENT_LEFT, -1, 21, UI.AMBER if got == 2 and still != null else UI.TEXT)
	if flash > 0.0: over_.draw_rect(Rect2(Vector2.ZERO, s), Color(1, 1, 1, flash if Settings.jolts else flash * 0.4))

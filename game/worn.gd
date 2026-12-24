class_name Worn
## The hat he's really got on, flat, for the small games that draw him by hand. They've all got a black fedora of their own to
## draw, and that's still right when it's the one he's wearing:
##     if not Worn.on(self, where_the_brim_goes, how_wide): draw_rect(...)

const SPAN := 1.1 # how much of the world is in the picture
const LOW := 0.42 # and how much of that is under the brim: earflaps, and a certain nose

static var _view: SubViewport
static var _is := ""


## Draws it, unless it's the usual one or there's nobody to ask. Goes by whatever draw_set_transform was last told.
static func on(c: CanvasItem, at: Vector2, wide: float) -> bool:
	if Game.me == null or G.hero != "Norb": return false
	var hat := str(UI.wearing().get("hat", ""))
	if hat == Cast.NORB.hat: return false
	if hat in ["", "none"]: return true
	var side := wide / 0.45 * SPAN
	c.draw_texture_rect(_of(hat), Rect2(at - Vector2(side / 2, side * (1.0 - LOW)), Vector2(side, side)), false)
	return true


static func _of(hat: String) -> Texture2D:
	if not is_instance_valid(_view):
		_is = ""
		_view = SubViewport.new()
		_view.size = Vector2i(256, 256)
		_view.own_world_3d = true
		_view.transparent_bg = true
		var c := Camera3D.new()
		c.projection = Camera3D.PROJECTION_ORTHOGONAL
		c.size = SPAN
		c.position = Vector3(0, 1000.0 + SPAN * (0.5 - LOW), 3)
		_view.add_child(c)
		var e := Environment.new()
		e.background_mode = Environment.BG_CLEAR_COLOR
		e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		e.ambient_light_color = Color("c8d0d8")
		var we := WorldEnvironment.new()
		we.environment = e
		_view.add_child(we)
		var s := DirectionalLight3D.new()
		s.rotation_degrees = Vector3(-32, 40, 0)
		s.light_energy = 0.9
		_view.add_child(s)
		var n := Node3D.new()
		n.name = "Hat"
		n.position.y = 1000.0
		_view.add_child(n)
		Game.me.ui.add_child(_view)
	if hat != _is:
		_is = hat
		var n := _view.get_node("Hat")
		for q in n.get_children(): q.free()
		var p := Person.new()
		p.look = UI.wearing()
		var m := Kit.Mesher.new()
		p._hat(m, hat, 0.0)
		p.free()
		n.add_child(Kit.show(m.done()))
		_view.render_target_update_mode = SubViewport.UPDATE_ONCE
	return _view.get_texture()

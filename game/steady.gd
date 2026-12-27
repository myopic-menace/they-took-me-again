class_name Steady
extends Node
## First to see every button. A stick sends word each time it moves a hair, and a page would take each of those for another
## push: only the first one past halfway gets through. And in a list, holding a direction goes on down it. So it does in a small game that says so: Mini.rolls().

const WAYS := ["up", "down", "left", "right"]
const FIRST := 0.42 # held this long, it starts to go by itself
const EACH := 0.085
var _was := {} # controller and axis -> which way it was last let through
var _held := ""
var _wait := 0.0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


## Walking asks the stick where it is, so nothing here changes that.
func _input(e: InputEvent) -> void:
	Adrift.heard(e)
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		var m := _page()
		if m == null or m.ended or not m.leaves_at(e): return
		get_viewport().set_input_as_handled()
		_push("g_back")
		return
	if not e is InputEventJoypadMotion: return
	var k := Vector2i(e.device, e.axis)
	var was: int = _was.get(k, 0)
	var on := 0.55 if was == 0 else 0.4 # it has to come back a bit before it counts again
	var now := int(signf(e.axis_value)) if absf(e.axis_value) > on else 0
	if now != 0 and _listed(_page()):
		if e.axis == JOY_AXIS_LEFT_X and was == 0: # the other half of a push comes just after this one, so it's judged with both of them in
			get_viewport().set_input_as_handled()
			_sideways.call_deferred(e.device)
			return
		if absf(Input.get_joy_axis(e.device, e.axis ^ 1)) > absf(e.axis_value): # going down a page, a bit crooked: that's not a turn to the next tab
			get_viewport().set_input_as_handled()
			return
	_was[k] = now
	if now == was: get_viewport().set_input_as_handled()
	elif now == 0: e.axis_value = 0.0 # let go


## A push to the side on a page, once the whole of it's in.
func _sideways(pad: int) -> void:
	var k := Vector2i(pad, JOY_AXIS_LEFT_X)
	var x := Input.get_joy_axis(pad, JOY_AXIS_LEFT_X)
	if _was.get(k, 0) != 0 or absf(x) <= 0.55 or absf(Input.get_joy_axis(pad, JOY_AXIS_LEFT_Y)) > absf(x): return
	_was[k] = int(signf(x))
	_push("g_right" if x > 0.0 else "g_left")


func _page() -> Mini:
	var g := Game.me
	if g == null or not is_instance_valid(g) or g.robot or g.ui == null or g.ui.over.get_child_count() == 0: return null
	return g.ui.over.get_child(-1) as Mini


## A page or a menu, where sideways does something else altogether than up and down.
func _listed(m: Mini) -> bool: return m is Mini.Menu or m is ButtonsPage and not m.asking or m != null and Game.is_page(m) and not m is Atlas


## Sideways goes on by itself along a page, and up and down a loudness. It doesn't flick a switch on and off, or run through the tabs.
func _slides(m: Mini) -> bool:
	if m is Mini.Computer or m is ButtonsPage: return false
	if not m is Mini.Menu: return true
	var menu: Mini.Menu = m
	return menu.turns(menu.at_) and menu.rows[menu.at_][0] is Callable and str(menu.rows[menu.at_][0].call()).ends_with("%")


func _process(dt: float) -> void:
	if is_instance_valid(Game.me) and not Game.me.robot and not get_tree().paused: Adrift.tick(Game.me, dt)
	var m := _page()
	var page: bool = m != null and (m is Mini.Menu or m is ButtonsPage and not m.asking or Game.is_page(m))
	if m == null or m.ended or not page and (m._soon > 0.0 or m.rolls().is_empty()):
		_held = ""
		return
	var way := ""
	var most := 0.0
	for a: String in WAYS if not Adrift.ignored() or Adrift.keys() != Vector2.ZERO else []: # whichever way it's pushed the most
		if Input.is_action_pressed("g_" + a) and Input.get_action_strength("g_" + a) > most and (a in m.rolls() if not page else a in ["up", "down"] or _slides(m)):
			way = a
			most = Input.get_action_strength("g_" + a)
	if way == "" or way != _held:
		_held = way
		_wait = FIRST
		return
	_wait -= dt
	if _wait > 0.0: return
	_wait = EACH
	_push("g_" + way)


func _push(action: String) -> void:
	var e := InputEventAction.new()
	e.action = action
	e.pressed = true
	get_viewport().push_input(e)

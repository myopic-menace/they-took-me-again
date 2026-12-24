class_name Steady
extends Node
## First to see every button. A stick sends word each time it moves a hair, and a page would take each of those for another
## push: only the first one past halfway gets through. And in a list, holding a direction goes on down it.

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
	if not e is InputEventJoypadMotion: return
	var k := Vector2i(e.device, e.axis)
	var was: int = _was.get(k, 0)
	var on := 0.55 if was == 0 else 0.4 # it has to come back a bit before it counts again
	var now := int(signf(e.axis_value)) if absf(e.axis_value) > on else 0
	_was[k] = now
	if now == was: get_viewport().set_input_as_handled()
	elif now == 0: e.axis_value = 0.0 # let go


func _process(dt: float) -> void:
	var g := Game.me
	if g == null or not is_instance_valid(g) or g.robot or g.ui == null or g.ui.over.get_child_count() == 0:
		_held = ""
		return
	var m: Mini = g.ui.over.get_child(-1) as Mini
	if m == null or m.ended or not (m is Mini.Menu or Game.is_page(m)):
		_held = ""
		return
	var way := ""
	for a: String in WAYS:
		if Input.is_action_pressed("g_" + a) and not (m is Mini.Menu and a in ["left", "right"]): way = a
	if way == "" or way != _held:
		_held = way
		_wait = FIRST
		return
	_wait -= dt
	if _wait > 0.0: return
	_wait = EACH
	var e := InputEventAction.new()
	e.action = "g_" + way
	e.pressed = true
	get_viewport().push_input(e)

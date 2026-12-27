class_name Adrift
extends RefCounted
## Norb never walks by himself. Three things can make the game think he's still being pushed: a stick that doesn't come to rest in
## the middle, a controller that went to sleep or lost its signal with the stick over, and a key or mouse button whose letting go
## was never heard about. steady.gd tells this about every button, and Controls.stick() asks it before it says which way.

const REST := 5.0 # a stick that's only a bit over, and this still for this long, is a stick nobody's touching
const STILL := 0.03
const DEAD := 25.0 # no thumb holds a stick so still that there's not a word from it for this long
const LONG := 45.0 # a key says it's held over and over, but the pad of arrows on a controller doesn't, so that gets longer
const AWAY := 0.2 # how far it has to move before it's listened to again
const ASLEEP := 4.0 # the clock's jumped by this much: the computer's been asleep
const WAYS := ["left", "right", "up", "down"]

static var stick_id := -1 # whichever controller's stick moved last
static var _ignored := Vector2.INF # where the stick is, while nobody listens to it
static var _where := Vector2.ZERO # where it was when it was last seen to move
static var _still := 0.0 # for how long it's been there
static var _quiet := 0.0 # since any button, stick or key said anything
static var _clock := 0.0


## Where that stick is, whichever of the two he walks with.
static func raw() -> Vector2:
	if stick_id < 0: return Vector2.ZERO
	var x: int = JOY_AXIS_RIGHT_X if Controls.picked.get("stick", 0) else JOY_AXIS_LEFT_X
	return Vector2(Input.get_joy_axis(stick_id, x), Input.get_joy_axis(stick_id, x + 1))


static func ignored() -> bool: return _ignored != Vector2.INF


## Which way by the keys and the arrows on a controller, and no stick.
static func keys() -> Vector2:
	var on := func(way: String) -> float:
		if not Input.is_action_pressed("g_" + way): return 0.0
		for e in InputMap.action_get_events("g_" + way):
			if e is InputEventKey and Input.is_physical_key_pressed(e.physical_keycode): return 1.0
			if e is InputEventMouseButton and Input.is_mouse_button_pressed(e.button_index): return 1.0
			if e is InputEventJoypadButton and Input.get_connected_joypads().any(func(j: int) -> bool: return Input.is_joy_button_pressed(j, e.button_index)): return 1.0
		return 0.0
	return Vector2(on.call("right") - on.call("left"), on.call("down") - on.call("up")).limit_length(1.0)


static func heard(e: InputEvent) -> void:
	if e is InputEventAction: return # Steady's own
	if e is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): _quiet = 0.0 # he's leading him about with it
		return
	_quiet = 0.0
	if e is InputEventJoypadMotion:
		if (e.axis in [JOY_AXIS_RIGHT_X, JOY_AXIS_RIGHT_Y]) == bool(Controls.picked.get("stick", 0)) and e.axis < JOY_AXIS_TRIGGER_LEFT:
			if e.device != stick_id and (stick_id < 0 or absf(e.axis_value) > 0.25):
				stick_id = e.device
				_ignored = Vector2.INF
	elif not e.is_echo() and e.is_pressed() and _still > REST and raw().length() > 0.25 and WAYS.any(func(w: String) -> bool: return e.is_action("g_" + w)):
		_ignored = raw() # he's gone over to the keys, and the stick's been left where it was


static func tick(g: Game, dt: float) -> void:
	var now := Time.get_unix_time_from_system()
	var slept := _clock > 0.0 and now - _clock > ASLEEP
	_clock = now
	if slept: return let_go(g)
	var at := raw()
	if ignored() and (at.distance_to(_ignored) > AWAY or at.length() < 0.15): _ignored = Vector2.INF
	if at.distance_to(_where) > STILL:
		_where = at
		_still = 0.0
	else: _still += dt
	_quiet += dt
	var far := at.length()
	if not ignored() and far > 0.2 and far < 0.55 and _still > REST: _ignored = at # it only leans
	if Controls.stick() == Vector2.ZERO and not g._led:
		_quiet = 0.0
		return
	if _quiet > (DEAD if keys() == Vector2.ZERO and not g._led else LONG):
		let_go(g)
		if g.playing and not g.tied(): g.ui.toast("He's stopped", "Something was still held down. Let go, and push again.", UI.AMBER)


## Nothing's held, whatever anybody says. It has to be pushed again.
static func let_go(g: Game) -> void:
	if raw().length() > 0.15: _ignored = raw()
	for w: String in WAYS + ["run", "near", "farther"]: if Input.is_action_pressed("g_" + w) or Input.get_action_raw_strength("g_" + w) > 0.0: Input.action_release("g_" + w)
	if g._led: g.route = PackedVector3Array()
	g._led = false
	g._going = Vector3.ZERO
	_quiet = 0.0


## The controller's gone, or there's a new one.
static func gone(which: int) -> void:
	if which != stick_id: return
	stick_id = -1
	_ignored = Vector2.INF

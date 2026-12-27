extends Node
## Norb never walks by himself: a stick that leans, a controller that dies, a key or mouse button nobody let go of. And he never stops for
## somebody who really is pushing. godot --headless --fixed-fps 60 --path game res://tests/adrift.tscn
var g: Game
var bad := 0


func check(ok: bool, what: String) -> void:
	print(("ok    " if ok else "WRONG ") + what)
	if not ok: bad += 1


func stick(v: Vector2, pad := 0) -> void:
	for i in 2:
		var e := InputEventJoypadMotion.new()
		e.device = pad
		e.axis = (JOY_AXIS_LEFT_X if i == 0 else JOY_AXIS_LEFT_Y) as JoyAxis
		e.axis_value = v[i]
		Input.parse_input_event(e)


func key(k: Key, down: bool, echo := false) -> void:
	var e := InputEventKey.new()
	e.physical_keycode = k
	e.keycode = k
	e.pressed = down
	e.echo = echo
	Input.parse_input_event(e)


func mouse(down: bool, at := Vector2(900, 600)) -> void:
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.pressed = down
	e.position = at
	e.global_position = at
	Input.parse_input_event(e)


func arrow(b: JoyButton, down: bool) -> void:
	var e := InputEventJoypadButton.new()
	e.button_index = b
	e.pressed = down
	Input.parse_input_event(e)


## In a corner of the basement till nobody can be there, and then out on the floor. How far he goes from there by himself.
func corner() -> float:
	await on(30.0, Callable(), false)
	g.norb.position = g.place.spots["room"]
	return await on(1.5, Callable(), false)


## Goes on for so many seconds, back in the middle of the street whenever he's got anywhere. How far he walked in the last of them.
func on(secs: float, each := Callable(), back := true) -> float:
	var far := 0.0
	for i in int(secs * 60.0):
		if each.is_valid(): each.call(i)
		var was := g.norb.position
		await get_tree().process_frame
		if i >= int(secs * 60.0) - 60: far += was.distance_to(g.norb.position)
		if back and g.norb.position.distance_to(MID) > 5.0: g.norb.position = MID
	return far

const MID := Vector3(30, 0, 40)


func fresh() -> void:
	for p in 2: stick(Vector2.ZERO, p)
	arrow(JOY_BUTTON_DPAD_DOWN, false)
	for k: Key in [KEY_S, KEY_D]: key(k, false)
	mouse(false)
	await on(0.6)
	g.norb.position = MID


func _ready() -> void:
	Controls.set_up()
	G.wipe()
	g = Game.new()
	add_child(g)
	for i in 5: await get_tree().process_frame
	g._title.queue_free()
	G.chapter = 9
	G.step_id = "after"
	G.step = g.story.index("after")
	G.flags["files"] = true
	g.story.now = {"id": "adrift", "place": "pudding", "goal": "", "no_cases": true}
	g.playing = true
	await g.go("pudding", MID, 45.0, true)
	Extras.box("trouble")["next"] = G.seconds + 9000.0
	await fresh()

	stick(Vector2(0, 0.9))
	check(await on(2.0) > 1.0, "he walks when the stick's pushed")
	stick(Vector2.ZERO)
	check(await on(2.0) < 0.05, "and stops when it's let go")

	stick(Vector2(0.02, 0.36))
	check(await on(11.0) < 0.05, "a stick that leans doesn't walk him")
	stick(Vector2(0, 0.95))
	check(await on(2.0) > 1.0, "and it's listened to again when it's really pushed")
	stick(Vector2(0.02, 0.36))
	await on(10.0)
	key(KEY_D, true)
	check(await on(2.0) > 1.0, "the keys still work while it leans")
	await fresh()

	stick(Vector2(0, 1.0))
	await on(7.0)
	key(KEY_D, true)
	await on(1.0)
	key(KEY_D, false)
	check(await on(1.5) < 0.05, "he goes over to the keys, and the stick's forgotten")
	await fresh()

	stick(Vector2(0, 1.0), 1)
	await on(1.0)
	g._pad(1, false)
	get_tree().paused = false
	while g.ui.over.get_child_count() > 0: await _shut()
	check(await on(1.5) < 0.05, "the controller comes out with the stick over")
	await fresh()

	key(KEY_S, true)
	await on(1.0)
	g.pause()
	get_tree().paused = false
	await _shut()
	check(await on(1.5) < 0.05, "stopping for a breather lets go of everything")
	await fresh()

	mouse(true)
	check(await on(2.0) > 0.5, "he follows the mouse")
	stick(Vector2(0, 0.9))
	await on(0.5)
	stick(Vector2.ZERO)
	check(await on(3.0) < 0.05, "but not once he's been walked with the stick, with the button still down")
	await fresh()
	mouse(true)
	await on(0.5)
	g.lock()
	await on(0.5)
	g.loose()
	check(await on(3.0) < 0.05, "nor after a scene, or a store's counter")
	await fresh()
	# up against something, with nobody there
	await g.go("basement", "room", 45.0, true)
	stick(Vector2(0, 1.0))
	check(await corner() < 0.05, "a controller that's died with the stick over: he stops at the first wall he can't get past")
	stick(Vector2.ZERO)
	await on(0.2, Callable(), false)
	stick(Vector2(0, 1.0))
	check(await on(1.0, Callable(), false) > 0.5, "and off he goes when it's pushed again")
	await fresh()
	key(KEY_S, true)
	check(await corner() < 0.05, "and so for a key nobody heard let go")
	await g.go("pudding", MID, 45.0, true)
	await fresh()

	# and nobody who's really pushing gets stopped, though there may not be a word from what he's pushing
	const TOWN := 200.0 # longer than it takes to cross it
	stick(Vector2(0, 1.0))
	check(await on(TOWN) > 1.0, "he can hold the stick right over, all across town")
	await fresh()
	stick(Vector2(0.4, 0.3))
	check(await on(60.0) > 0.2, "or half way")
	await fresh()
	check(await on(60.0, func(i: int) -> void: if i % 9 == 0: stick(Vector2(sin(i * 0.7) * 0.02, 0.4 + sin(i * 0.3) * 0.02))) > 0.1, "or hardly at all")
	await fresh()
	arrow(JOY_BUTTON_DPAD_DOWN, true)
	check(await on(TOWN) > 1.0, "or the arrows on a controller")
	await fresh()
	key(KEY_S, true)
	check(await on(TOWN) > 1.0, "or a key, that doesn't say it over and over")
	await fresh()
	mouse(true)
	await on(60.0)
	check(g._led, "or the mouse")
	await fresh()
	await _ride(TOWN)
	await fresh()
	print("ADRIFT PASSED" if bad == 0 else "ADRIFT FAILED: %d" % bad)
	Game.leave(mini(bad, 1))


func _shut() -> void:
	g._shut_now()
	g.ui.over.z_index = 0
	await get_tree().process_frame


## The same, by bicycle.
func _ride(secs: float) -> void:
	g.story.now.erase("no_cases")
	G.cases[Bike.CASE] = -1
	Bike._lay(g.place)
	Bike.tick(g, 0.0)
	Bike._put_at(g.place, MID, 0.0)
	Bike._show(g.place)
	Bike.get_on(g)
	Extras.box("nodoff")["next"] = G.seconds + 3000.0
	check(Bike.on, "he's on the bicycle")
	g.norb.position = MID
	stick(Vector2(0, 1.0))
	check(await on(secs) > 1.0 and Bike.on, "and that goes on for as long as the stick's held")
	Bike.get_off(g)

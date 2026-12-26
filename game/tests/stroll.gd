extends Node
## Walks about town the way a person does, and watches what everybody's standing in.
## godot --headless --fixed-fps 60 --path game res://tests/stroll.tscn

var g: Game
var bad := 0


func check(ok: bool, what: String) -> void:
	print(("ok    " if ok else "WRONG ") + what)
	if not ok: bad += 1


func frames(n: int) -> void:
	for i in n: await get_tree().process_frame


func press(a: String) -> void:
	for down: bool in [true, false]:
		var e := InputEventAction.new()
		e.action = a
		e.pressed = down
		Input.parse_input_event(e)
		await frames(1)


func read_on() -> void:
	for i in 2400:
		if g.playing and not g.tied() and not g.story._busy_enter and not g.ui.talk.visible: return
		if g.ui.talk.visible: await press("g_use")
		elif pages() > 0: await press("g_back") # a letter that opened by itself, on the computer
		else: await frames(1)


func jump(id: String) -> void:
	G.wipe()
	g.story.jump(id)
	g.begin()
	await frames(10)
	await read_on()


func beside(id: String) -> void:
	g.norb.position = g.place.nearest_free(g.place.things[id].at + Vector3(0, 0, 0.9))
	g.norb.face_to(g.place.things[id].at)
	await frames(3)


func pages() -> int: return g.ui.over.get_child_count()


func stick(v: Vector2) -> void:
	for a in 2:
		var e := InputEventJoypadMotion.new()
		e.axis = [JOY_AXIS_LEFT_X, JOY_AXIS_LEFT_Y][a]
		e.axis_value = v[a]
		Input.parse_input_event(e)


## Pushes the stick towards somewhere, whichever way the camera has it.
func push(d: Vector3) -> void:
	d = d.normalized()
	stick(Vector2((d.x - d.z) / 2.0, (d.x + d.z) / 2.0) * 1.42)


func flat(a: Vector3, b: Vector3) -> float: return Vector2(a.x - b.x, a.z - b.z).length()


func _ready() -> void:
	process_mode = PROCESS_MODE_ALWAYS
	Controls.reset()
	Settings.moved_in = true
	g = load("res://main.tscn").instantiate()
	g.process_mode = PROCESS_MODE_PAUSABLE
	add_child(g)
	await frames(60)
	for m in g.ui.over.get_children(): m.queue_free()
	await round_()
	await door()
	await street()
	await party()
	await early()
	print("STROLL PASSED" if bad == 0 else "STROLL FAILED: %d" % bad)
	Game.leave(0 if bad == 0 else 1)


## Straight at somebody, from every side: round them, never through them.
func round_() -> void:
	await jump("sheriff")
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.0)
	await read_on()
	for c: Dictionary in g.life.crew: g.place.drop(c.p.who)
	g.life.crew.clear()
	var at := Vector3(30.0, 0, 40.0)
	var them := g.place.person("Dot", at.x, at.z)
	for i in 8:
		var way := Vector3(1, 0, 0).rotated(Vector3.UP, i * TAU / 8.0)
		if g.place.hits(at - way * 2.0, 0.3) or g.place.hits(at + way * 1.5, 0.3): continue
		g.norb.position = at - way * 1.8
		var near := 9.0
		var past := false
		for t in 200:
			push(way)
			await frames(1)
			if g.tied(): await read_on()
			near = minf(near, flat(g.norb.position, them.position))
			past = past or (g.norb.position - at).dot(way) > 0.8
			if past: break
		check(near > 0.4 and past, "from side %d he goes round her, no nearer than %.2f" % [i, near])
	stick(Vector2.ZERO)
	g.place.drop(them.who)


## Somebody in a doorway, where there's no way round.
func door() -> void:
	var tried := 0
	for dd: Dictionary in g.place.doors.filter(func(d: Dictionary) -> bool: return d.lock == ""):
		var way := Vector3(0, 0, 1) if (dd.edge as Vector3i).z == 0 else Vector3(1, 0, 0)
		var at: Vector3 = dd.at * Vector3(1, 0, 1)
		if g.place.hits(at + way * 1.2, 0.3) or g.place.hits(at - way * 1.2, 0.3): continue # something's behind it
		tried += 1
		g.place.person("Dot", at.x, at.z)
		g.norb.position = at + way * 1.2
		var past := false
		for t in 240:
			push(-way)
			await frames(1)
			if g.tied(): await read_on()
			past = (g.norb.position - at).dot(-way) > 0.6
			if past: break
		stick(Vector2.ZERO)
		check(past, "nobody can shut him in, at door %s" % dd.id)
		g.place.drop("Dot")
		if tried == 4: break
	check(tried > 0, "there are doors to try")


## The button a step too soon: it's kept for a moment, and then forgotten.
func early() -> void:
	await jump("after")
	await g.go("basement", "stairs" if g.get_place("basement").spots.has("stairs") else g.get_place("basement").spots.keys()[0])
	await g.ui.fade(0.0, 0.0)
	await read_on()
	for late: bool in [false, true]:
		await read_on()
		g._pressed = 0.0
		g.norb.speed = 2.0
		var none := g.place.nearest_free(g.norb.position)
		for i in 400: # somewhere there's nothing to use
			none = g.place.nearest_free(Vector3(randf() * g.place.w, 0, randf() * g.place.d))
			g.norb.position = none
			g._about_was = [] # look at everything again
			g._look_about()
			if g._nearest() == "": break
		await frames(2)
		if g.near != "": continue
		g.norb.speed = 2.0
		var e := InputEventAction.new()
		e.action = "g_use"
		e.pressed = true
		g._unhandled_input(e)
		check(g._pressed > 0.1, "a press with nothing there yet is kept")
		if late: await frames(20)
		beside_now("fridge" if g.place.things.has("fridge") else "pc")
		await frames(2)
		check(g.tied() != late, "and it's %s" % ("forgotten in the end" if late else "used the moment he's there"))
	await read_on()


func beside_now(id: String) -> void:
	g.norb.position = g.place.nearest_free(g.place.things[id].at + Vector3(0, 0, 0.9))
	g.norb.face_to(g.place.things[id].at)
	g._about_was = [] # look at everything again


## Two minutes in the middle of the street, with everybody out.
func street() -> void:
	await jump("after")
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.0)
	await read_on()
	check(g.life.crew.size() > 2, "there are people about")
	var through := 0
	var seen := 0
	for c: Dictionary in g.life.crew.slice(0, 4): # in the way of each of them
		if not is_instance_valid(c.p): continue
		for t in 900:
			if t % 300 == 0 and c.path.size() > 3: g.norb.position = g.place.nearest_free(c.path[3])
			await frames(1)
			if g.tied(): await read_on()
			if not is_instance_valid(c.p): break
			seen += int(flat(c.p.position, g.norb.position) < 1.0)
			through += int(flat(c.p.position, g.norb.position) < 0.35 and c.p.speed > 0.1)
	check(seen > 0 and through < 20, "they go round him: %d steps close by, %d through him" % [seen, through])


## Three friends who follow him about, and he keeps turning around.
func party() -> void:
	await jump("rs_forest")
	var l: Array = Quest.PARTY.map(func(who: String) -> Variant: return g.place.folk.get(who))
	check(not l.has(null), "they've all come")
	if l.has(null): return
	var worst := 0
	var now_ := 0
	for t in 600:
		push(Vector3(1, 0, 0) if (t / 60) % 2 else Vector3(-1, 0, 0))
		await frames(1)
		if g.tied(): await read_on()
		var close := false
		for i in 3: for j in i: close = close or flat(l[i].position, l[j].position) < 0.35
		now_ = now_ + 1 if close else 0
		worst = maxi(worst, now_)
	stick(Vector2.ZERO)
	check(worst < 60, "nobody stands in anybody: %d steps at most" % worst)

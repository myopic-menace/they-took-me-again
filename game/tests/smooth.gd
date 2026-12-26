extends Node
## How smoothly it runs for somebody who's walking, riding, and going in and out of buildings: how long every frame's work takes, and
## which ones are long enough to be felt. It's a real walk, with the stick, in a town that's well along.
## godot --headless --fixed-fps 60 --path game res://tests/smooth.tscn -- [--only=walk,ride,doors,home,save] [--worst=12] [--limit=40]
##   [--season=3.6] [--sky=storm] [--hour=22] [--turns=17]
## With --limit it fails if any frame out in town takes longer than that, in thousandths of a second.
## --season (as in seasons.gd), --sky and --hour hold the year, the weather and the clock where they are. --turns starts the clock there
## and lets it go, with another kind of weather every forty seconds: the town has the most to do at dusk and at dawn.
var g: Game
var last := 0
var took: Array = [] # [thousandths of a second, what was going on]
var what := "start"
var route := PackedVector3Array()
var worst := 14
var limit := 0.0
var bad := 0
var mounted := 0
var counted := 0
var season := -1.0
var sky := ""
var clock := -1.0
var turns := -1.0
var turned := 0
const SKIES := ["", "rain", "", "fog", "snow", "", "storm", "nuggets"]


func _ready() -> void:
	var only: Array = ["walk", "ride", "doors", "home", "save"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--worst="): worst = int(a.get_slice("=", 1))
		if a.begins_with("--limit="): limit = float(a.get_slice("=", 1))
		if a.begins_with("--season="): season = float(a.get_slice("=", 1))
		if a.begins_with("--sky="): sky = a.get_slice("=", 1)
		if a.begins_with("--hour="): clock = float(a.get_slice("=", 1))
		if a.begins_with("--turns="): turns = float(a.get_slice("=", 1))
	process_priority = -100000
	Controls.set_up()
	seed(5)
	var t := Time.get_ticks_usec()
	g = Game.new()
	add_child(g)
	get_window().size = Vector2i(1280, 800)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 3: await get_tree().process_frame
	print("SMOOTH title %.0f ms" % ((Time.get_ticks_usec() - t) / 1000.0))
	took.clear()
	for i in 240: await get_tree().process_frame
	tell("on the title")
	var n_ := 240
	while Kit._ahead != null and not Kit._ahead.is_empty():
		n_ += 1
		await get_tree().process_frame
	print("SMOOTH everything's made after %.1f s on the title, if it's not needed sooner" % (n_ / 60.0))
	took.clear()
	Kit.noting = []
	var seen := Person._shapes.keys()
	G.wipe()
	Settings.level = 1
	g.story.jump("after")
	G.flags["files"] = true
	var n := 0
	for c: Dictionary in Cases.LIST:
		n += 1
		if n % 2 == 0 and c.id != "last":
			G.cases[c.id] = -1
			G.flags["case_" + c.id] = true
	G.cases[Bike.CASE] = -1
	Bike.box()["built"] = true
	g.set_hour(clock if clock >= 0.0 else turns if turns >= 0.0 else 12.0, true)
	Seasons.hold = season
	Weather.force = sky
	for c in g.ui.over.get_children(): c.queue_free()
	await g.begin()
	await calm()
	for i in 2:
		t = Time.get_ticks_usec()
		await g.go("pudding" if i == 0 else "basement", "porch" if i == 0 else "stairs", 45.0, true)
		print("SMOOTH %s %.0f ms" % ["into town, the first time" if i == 0 else "into the basement", (Time.get_ticks_usec() - t) / 1000.0])
		g.ui.fade(0.0, 0.0)
		for k in 5: await get_tree().process_frame
	took.clear()
	if "home" in only:
		for i in 6:
			t = Time.get_ticks_usec()
			await g.go("pudding" if i % 2 == 0 else "basement", "porch" if i % 2 == 0 else "stairs", 45.0, true)
			print("SMOOTH %s %.0f ms" % ["back into town" if i % 2 == 0 else "home", (Time.get_ticks_usec() - t) / 1000.0])
			for k in 3: await get_tree().process_frame
	if g.place.key != "pudding": await g.go("pudding", "porch", 45.0, true)
	g.ui.fade(0.0, 0.0)
	if "save" in only:
		for i in 5:
			t = Time.get_ticks_usec()
			G.save(true)
			print("SMOOTH a save %.1f ms, %d KB" % [(Time.get_ticks_usec() - t) / 1000.0, FileAccess.get_file_as_bytes(G.path).size() / 1024])
	await calm()
	var p := g.place
	var ends: Array = [Vector3(56, 0, 43), Vector3(100, 0, 44), Vector3(110, 0, 65), Vector3(56, 0, 72), Vector3(10, 0, 93)]
	for q: Vector3 in [Vector3(150, 0, 100), Vector3(250, 0, 120), Vector3(300, 0, 180), Vector3(200, 0, 200), Vector3(60, 0, 150), Vector3(60, 0, 43)]: ends.append(q)
	if "walk" in only:
		took.clear()
		for q: Vector3 in ends.slice(0, 7): await to(q, true, "walking")
		tell("walking")
	if "ride" in only:
		if not Trouble.ev.is_empty(): Trouble.ev.limit = 0.0 # some of them have him on foot for minutes
		await calm()
		mount()
		took.clear()
		for q: Vector3 in ends: await to(q, true, "riding")
		tell("riding")
		if mounted * 3 < counted * 2:
			bad += 1
			print("SMOOTH FAILED: he was on the bike for %d of %d frames" % [mounted, counted])
		Bike.get_off(g)
	if "doors" in only:
		await calm()
		took.clear()
		var ins: Array = []
		for dd: Dictionary in p.doors:
			if dd.lock == "" and p.rooms.any(func(r: Dictionary) -> bool: return r.house == dd.house) and not ins.any(func(o: Dictionary) -> bool: return o.house == dd.house): ins.append(dd)
		print("SMOOTH ", ins.size(), " buildings that open")
		for i in range(0, ins.size(), maxi(1, ins.size() / 25)):
			var dd: Dictionary = ins[i]
			var k: Vector3i = dd.edge
			var out := Vector3(0, 0, 1) if k.z == 0 else Vector3(1, 0, 0)
			if p.room_of(dd.at + out) >= 0: out = -out
			if p.room_of(dd.at + out) >= 0: continue # one inside
			g.norb.position = p.nearest_free(dd.at + out * 2.0)
			p.look_round(g.norb.position)
			await calm()
			took.clear() if i == 0 else null
			await to(dd.at - out * 1.5, false, "door of " + str(dd.house))
			for q in 40: await get_tree().process_frame
			await to(dd.at + out * 2.0, false, "out of " + str(dd.house))
			for q in 30: await get_tree().process_frame
		tell("doors")
	print("SMOOTH memory %d MB, %d things, %d nodes" % [OS.get_static_memory_usage() / 1048576, p.things.size(), Performance.get_monitor(Performance.OBJECT_NODE_COUNT)])
	print("SMOOTH made while he was there: ", Kit.noting.map(func(q: Array) -> String: return "%s %.1f ms" % [q[1], q[0] / 1000.0]), " people: ", Person._shapes.keys().filter(func(k: String) -> bool: return k not in seen).size())
	p.mark_new()
	p._mark_paths()
	var kept := PackedByteArray()
	var over := p.grid.region
	for z in range(over.position.y, over.end.y): for x in range(over.position.x, over.end.x): kept.append(int(p.grid.is_point_solid(Vector2i(x, z))))
	p._marked = false # all of it over again
	p._mark_paths()
	var i_ := 0
	var off := 0
	for z in range(over.position.y, over.end.y):
		for x in range(over.position.x, over.end.x):
			if kept[i_] != int(p.grid.is_point_solid(Vector2i(x, z))):
				off += 1
				if off < 5: print("SMOOTH a path that's not right, at ", Vector2(x, z) / 2.0, " it says ", kept[i_])
			i_ += 1
	bad += off
	print("SMOOTH ", off, " of ", i_, " spots he can walk on are out of date")
	print("SMOOTH FAILED: %d things" % bad if bad > 0 else "SMOOTH PASSED")
	Game.leave()


## Lets go of whatever's holding him, and doesn't count it.
func calm() -> void:
	stick(Vector2.ZERO)
	var was := what
	what = "" # not counted
	for i in 60:
		await get_tree().process_frame
		if g.ui.talk.visible and i % 5 == 0: press("g_use")
	what = was


## Somebody who stops him for a word gets him off it.
func mount() -> void:
	Bike._put_at(g.place, g.norb.position, 0.0)
	Bike._show(g.place)
	Bike.get_on(g)


func to(at: Vector3, run: bool, doing: String) -> void:
	var p := g.place
	what = ""
	route = p.path(g.norb.position, p.nearest_free(at))
	await get_tree().process_frame
	what = doing
	var n := 0
	var was := g.norb.position
	while not route.is_empty() and n < 60 * 90:
		n += 1
		if g.tied() or g.ui.talk.visible or g.ui.over.get_child_count() > 0:
			if n % 10 == 0: press("g_use")
			stick(Vector2.ZERO)
			await get_tree().process_frame
			continue
		if doing == "riding":
			counted += 1
			if Bike.on: mounted += 1
			elif Bike.why(g) == "": mount()
		var me := g.norb.position
		var by := 1.2 if Bike.on else 0.3
		while not route.is_empty() and Vector2(route[0].x - me.x, route[0].z - me.z).length() < by: route.remove_at(0)
		if route.is_empty(): break
		var d := route[0] - me
		stick(Vector2((d.x - d.z) / 2.0, (d.x + d.z) / 2.0).normalized())
		if run and G.fizz < 0.5: G.fizz = 1.0
		if run != Input.is_action_pressed("g_run"): event("g_run", run)
		what = "%s, at %d %d" % [doing, me.x, me.z]
		if n % 240 == 0: # caught on something, or nose to nose with a car that's too polite to go first
			if me.distance_to(was) < 1.0: g.norb.position = p.nearest_free(route[mini(6, route.size() - 1)])
			was = me
		await get_tree().process_frame
	stick(Vector2.ZERO)
	event("g_run", false)


func _process(_dt: float) -> void:
	if clock >= 0.0 and g and g.playing: g.set_hour(clock, true)
	if turns >= 0.0 and what != "":
		turned += 1
		Weather.force = SKIES[turned / 2400 % SKIES.size()]
	var t := Time.get_ticks_usec()
	if last > 0 and what != "": took.append([(t - last) / 1000.0, what])
	last = t


func tell(which: String) -> void:
	var l: Array = took.duplicate()
	took.clear()
	if l.is_empty(): return
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[0] > b[0])
	var sum := 0.0
	for q: Array in l: sum += q[0]
	print("SMOOTH %s: %d frames, %.2f ms each, one in 20 over %.1f, one in 100 over %.1f, one in 1000 over %.1f, the longest %.1f; %d over 8 ms, %d over 16" % [which, l.size(), sum / l.size(), l[l.size() / 20][0], l[l.size() / 100][0], l[l.size() / 1000][0], l[0][0], l.filter(func(q: Array) -> bool: return q[0] > 8.0).size(), l.filter(func(q: Array) -> bool: return q[0] > 16.0).size()])
	for q: Array in l.slice(0, worst): print("    %.1f ms  %s" % q)
	if limit > 0.0: bad += l.filter(func(q: Array) -> bool: return q[0] > limit).size()


func stick(v: Vector2) -> void:
	for q: Array in [["g_left", -v.x], ["g_right", v.x], ["g_up", -v.y], ["g_down", v.y]]:
		if q[1] > 0.02: Input.action_press(q[0], q[1])
		else: Input.action_release(q[0])


func press(a: String) -> void:
	event(a, true)
	event.call_deferred(a, false)


func event(a: String, down: bool) -> void:
	var e := InputEventAction.new()
	e.action = a
	e.pressed = down
	Input.parse_input_event(e)

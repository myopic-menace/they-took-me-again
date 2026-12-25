extends Node
## Plays The Long Morning with somebody quite ordinary at the controls. godot --headless --fixed-fps 30 --path game res://tests/morning.tscn -- --hard=1 [--shots=/tmp/x]
var g: Game
var hard := 1
var shots := ""
var last := 0.0
var think := 0.0
var worst := 1.0
var leant := 0.0
var shot := 0
var slow := false # somebody who takes a moment, doesn't always look where he's going, and forgets to fill up
var slept := 0.0
var low := [1.0, 1.0, 1.0, 1.0, 1.0] # the closest he came, in each hour
var events: Array = []


func _ready() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--hard="): hard = int(a.get_slice("=", 1))
		if a == "--slow": slow = true
		if a.begins_with("--seed="): seed(int(a.get_slice("=", 1)))
		if a.begins_with("--shots="): shots = a.get_slice("=", 1)
	g = load("res://main.tscn").instantiate()
	add_child(g)
	await get_tree().create_timer(1.0).timeout
	for a: String in ["--shift", "--street"]: # the two ways it turns up in the main game, played by the same somebody
		if a in OS.get_cmdline_user_args():
			await _main(a == "--street")
			return
	g.story.tell("decaf")
	G.wipe()
	G.looks["hard"] = str(hard)
	if not "--teach" in OS.get_cmdline_user_args(): Saves.note("decaf", 1, {"taught": true})
	g._from_title()
	if shots != "":
		RenderingServer.render_loop_enabled = false
		for i in 4:
			await get_tree().create_timer([1.5, 1.5, 2.5, 6.0][i]).timeout
			await _shoot()


var main := false

func _main(street: bool) -> void:
	main = true
	G.wipe()
	g.story.jump("after")
	for f: String in ["files", "after_in"]: G.flags[f] = true
	G.place = "pudding"
	G.cases["decaf"] = -1
	G.save(true)
	g._continue()
	await get_tree().create_timer(3.0).timeout
	NodOff.box()["hard"] = hard
	g.norb.position = g.place.nearest_free(Vector3(40, 0, 37))
	var was := [g.story.now.id, G.points]
	var n: Decaf.Night
	if street:
		NodOff.start(g)
		n = NodOff.on.n
		while not NodOff.on.is_empty(): await get_tree().process_frame
	else:
		await g.story.go_aside("nd_shift")
		while g.story.now.id != was[0] or g.story._busy_enter or g.busy > 0: await get_tree().process_frame
	await get_tree().create_timer(3.0).timeout
	var ok: bool = g.story.now.id == was[0] and not g.story.now.has("among") and g.busy == 0 and night() == null and g.ui.black.color.a < 0.1 and not G.flags.has("resume") and g.place.things.keys().all(func(k: String) -> bool: return not k.begins_with("dc_pot") and not k.begins_with("lm_"))
	if street and int(G.points) <= int(was[1]): ok = false # somebody was left asleep, out of reach
	print("MAIN %s: %s, %d points, %s" % ["PASSED" if ok else "FAILED", "%d of %d woken" % [n.woken, NodOff.num("woken")] if street else "best %d" % NodOff.num("best"), int(G.points) - int(was[1]), [g.story.now.id, g.busy, g.ui.black.color.a, g.place.key]])
	Game.leave()


## One picture. Nothing's drawn in between, so it's quick without a graphics card too.
func _shoot() -> void:
	shot += 1
	RenderingServer.render_loop_enabled = true
	for i in 3: await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_jpg("%s-%02d.jpg" % [shots, shot], 0.88)
	RenderingServer.render_loop_enabled = false


func night() -> Decaf.Night:
	for c in g.ui.get_children():
		if c is Decaf.Hud: return c.n
	return null


func _process(dt: float) -> void:
	if g == null: return
	for m in g.ui.over.get_children():
		if m is Morning.Pick and m._soon <= 0.0 and not m.ended:
			if shots != "":
				await _shoot()
				if not is_instance_valid(m) or m.ended: return # it's a few frames, and each of them comes through here
			m.end(0)
		if m is Mini.Menu and m.head.begins_with("YOU "):
			print("MORNING %s%s: %s, %s, %d points, %s. Lowest each hour %s. %s, %s" % [Decaf.HARD[hard][0], ", slowly" if slow else "", m.head, m.o.when, m.o.score, Morning.Check.RANKS[Morning.Check.rank(m.o.score)], low.map(func(x: float) -> String: return "%.2f" % x), events, m.o.got])
			if main:
				m.rows[-1][1].call()
				return
			set_process(false)
			if shots != "": await _shoot()
			Game.leave()
			return
	if g.playing and g.ui.talk.visible: g.ui.advanced.emit()
	if not g.playing or g.busy > 0 or g.norb == null: return
	var n := night()
	if n == null or n.over: return
	if n.gone - last > 30.0:
		last = n.gone
		print("  %4d s  awake %.2f  worst %.2f  leant on %d s  cups %d  sleepers %d  leaning %d  friends %d  woken %d  fps %d" % [n.gone, n.awake, worst, leant, n.cups, n.list.size(), n.leaning(), n.friends_up.size(), n.woken, Engine.get_frames_per_second()])
		if shots != "": _shoot()
	if n.happening != "" and n.happening not in events: events.append(n.happening)
	low[mini(4, n.late)] = minf(low[mini(4, n.late)], n.awake)
	think -= dt
	slept -= dt
	worst = minf(worst, n.awake)
	leant += dt * n.leaning()
	if n.leaning() > 0 and think < 0.0:
		think = 2.4 if slow else 1.1
		n.shove("")
	Input.action_release("g_lecture")
	if slow and slept > 0.0: return
	if slow and randf() < dt * 0.35: slept = randf_range(0.6, 2.2) # looking at the wrong thing
	if n.cups > 0 and n.cool <= (-0.75 if slow else -0.25) and not n.aim().is_empty(): Input.action_press("g_lecture")
	if n.cups > (2 if slow else 3) and n.look_at_this() != "" and (g.route.is_empty() or randf() < 0.02):
		g.route = g.place.path(g.norb.position, g.place.things[n.look_at_this()].at)
	elif g.route.is_empty():
		var best := ""
		var far := INF
		for i in 13:
			var id := "dc_pot%d" % i
			if id in n.decaf or not g.place.things.has(id): continue
			var d: float = g.place.things[id].at.distance_to(g.norb.position) + (60.0 if n.empty.has(id) else 0.0)
			if d < far and d > (0.0 if n.cups < n.cap - 2 else 6.0):
				far = d
				best = id
		if best != "":
			if g.place.things[best].at.distance_to(g.norb.position) < 1.7 and n.cups < n.cap - 2 and not n.empty.has(best): n.fill(best)
			else: g.route = g.place.path(g.norb.position, g.place.things[best].at)

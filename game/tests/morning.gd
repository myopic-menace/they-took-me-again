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


func _ready() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--hard="): hard = int(a.get_slice("=", 1))
		if a.begins_with("--shots="): shots = a.get_slice("=", 1)
	g = load("res://main.tscn").instantiate()
	add_child(g)
	await get_tree().create_timer(1.0).timeout
	g.story.tell("decaf")
	G.wipe()
	G.looks["hard"] = str(hard)
	g._from_title()


func night() -> Decaf.Night:
	for c in g.ui.get_children():
		if c is Decaf.Hud: return c.n
	return null


func _process(dt: float) -> void:
	if g == null: return
	for m in g.ui.over.get_children():
		if m is Mini.Menu and m.head.begins_with("YOU "):
			print("MORNING %s: %s, %s" % [Decaf.HARD[hard][0], m.head, m.sub])
			Game.leave()
			set_process(false)
			return
	if not g.playing or g.busy > 0 or g.norb == null: return
	var n := night()
	if n == null or n.over: return
	if n.gone - last > 30.0:
		last = n.gone
		print("  %4d s  awake %.2f  worst %.2f  leant on %d s  cups %d  sleepers %d  leaning %d  friends %d  woken %d  fps %d" % [n.gone, n.awake, worst, leant, n.cups, n.list.size(), n.leaning(), n.friends_up.size(), n.woken, Engine.get_frames_per_second()])
		if shots != "":
			get_viewport().get_texture().get_image().save_png("%s-%02d.png" % [shots, shot])
			shot += 1
	think -= dt
	worst = minf(worst, n.awake)
	leant += dt * n.leaning()
	if n.leaning() > 0 and think < 0.0:
		think = 1.1
		n.shove("")
	Input.action_release("g_lecture")
	if n.cups > 0 and n.cool <= -0.25 and not n.aim().is_empty(): Input.action_press("g_lecture")
	if n.cups > 3 and n.look_at_this() != "" and (g.route.is_empty() or randf() < 0.02):
		g.route = g.place.path(g.norb.position, g.place.things[n.look_at_this()].at)
	elif g.route.is_empty():
		var best := ""
		var far := INF
		for i in 13:
			var id := "dc_pot%d" % i
			var d: float = g.place.things[id].at.distance_to(g.norb.position) + (60.0 if n.empty.has(id) else 0.0)
			if d < far and d > (0.0 if n.cups < n.cap - 2 else 6.0):
				far = d
				best = id
		if best != "":
			if g.place.things[best].at.distance_to(g.norb.position) < 1.7 and n.cups < n.cap - 2 and not n.empty.has(best): n.fill(best)
			else: g.route = g.place.path(g.norb.position, g.place.things[best].at)

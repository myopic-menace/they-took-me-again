extends Node
## Plays the story the way a person does: with the stick and the buttons, at walking pace, reading as he goes, with none of the
## robot's shortcuts. It only follows the arrow. It tells you where it got to, how long that took, and where it stood still.
## godot --headless --path game --fixed-fps 30 res://tests/player.tscn -- [--from=pants] [--until=cows_look] [--december] [--seed=3] [--level=3] [--cases=1/8 or --case=vote]
var g: Game
var n := 0
var still := 0 # frames since anything was found out
var knew := ""
var from := ""
var until := "after"
var route := PackedVector3Array()
var held := {}
var began := 0.0
var step := ""
var pushed := 0
var part := "" # --cases=1/8: every town case after the story, an eighth of them at a time
var level := -1 # --level=3: how hard it is, 0 to 3
var only := "" # --case=vote: just the one
var shared := false
var tried := {}
var last := Vector3.ZERO
var last_to := Vector3.INF


func _ready() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--until="): until = a.get_slice("=", 1)
		if a.begins_with("--from="): from = a.get_slice("=", 1)
		if a.begins_with("--cases="): part = a.get_slice("=", 1)
		if a.begins_with("--case="):
			only = a.get_slice("=", 1)
			part = "1/1"
	Controls.set_up()
	get_window().size = Vector2i(1280, 800)
	g = Game.new()
	add_child(g)
	seed(7)
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--level="): level = int(a.get_slice("=", 1))
		if a.begins_with("--seed="): seed(int(a.get_slice("=", 1)))
	if level >= 0: Settings.level = level
	for i in 10: await get_tree().process_frame
	if "--december" in OS.get_cmdline_user_args():
		g.story.tell("claus")
		g._begin_claus()
	elif from == "":
		g._new()
		for i in 20: await get_tree().process_frame
		for c in g.ui.over.get_children():
			if c is Traits.Form: c.robot = true


func stick(v: Vector2) -> void:
	for q: Array in [["g_left", -v.x], ["g_right", v.x], ["g_up", -v.y], ["g_down", v.y]]:
		if q[1] > 0.02: Input.action_press(q[0], q[1])
		else: Input.action_release(q[0])


func press(a: String) -> void:
	if held.has(a): return
	held[a] = n + 3
	event(a, true)


func event(a: String, down: bool) -> void:
	var e := InputEventAction.new()
	e.action = a
	e.pressed = down
	Input.parse_input_event(e)


func _process(_dt: float) -> void:
	n += 1
	for a: String in held.keys():
		if n >= held[a]:
			event(a, false)
			held.erase(a)
	if g == null or g.ui == null: return
	var id: String = g.story.now.get("id", "")
	if id != step:
		if step != "": print("PLAYER %s took %.0f s" % [step, G.seconds - began])
		step = id
		began = G.seconds
		if id.begins_with("ge_"): # it only follows the arrow, so it never earns anything on the way. A person has by now
			Purse.at_least(100)
			G.points = maxi(G.points, 40)
		if step == "after" and part != "" and not shared:
			shared = true
			G.flags["files"] = true
			var all: Array = Cases.LIST + Chores.LIST
			for i in all.size():
				if only == "" and i % int(part.get_slice("/", 1)) == int(part.get_slice("/", 0)) - 1 and all[i].id != "last": continue
				if all[i].id == only: continue
				G.cases[all[i].id] = -1
				G.flags["case_" + all[i].id] = true
				if all[i].id == "diploma": G.flags["diploma"] = true
			if only == "last": # what they all add up to
				G.cases["last"] = 0
				G.follow = "last"
		elif part == "" and (step == until or G.step_id == "after"):
			print("PLAYER DONE at ", step)
			Game.leave()
			return
	if part != "" and id == "after" and G.did("files") and g.busy == 0 and (G.follow == "" or Cases.next(G.follow).is_empty()):
		if G.follow != "": print("PLAYER closed %s in %.0f s" % [G.follow, G.seconds - began])
		began = G.seconds
		G.follow = ""
		for c: Dictionary in Cases.LIST + Chores.LIST:
			if only != "" and c.id != only: continue
			if c.id != "last" and Cases.is_open(c.id) and not Cases.next(c.id).is_empty() and not tried.has(c.id):
				tried[c.id] = true
				G.follow = c.id
				print("PLAYER takes up ", c.id)
				break
		if G.follow == "" and g.busy == 0:
			print("PLAYER DONE with %d cases, the last one at %s" % [tried.size(), G.cases.get("last")])
			Game.leave()
			return
	var know := "%s %s %s %s %s" % [id, G.place, G.flags.size(), G.items.size(), G.cases]
	if know != knew:
		knew = know
		still = 0
		pushed = 0
	still += 1
	if step == "x_last" and not g.playing and still > 60: # back at the title page
		print("PLAYER DONE at ", step)
		Game.leave()
		return
	if still == 30 * 100: tell("STANDING STILL")
	if still > 30 * 220:
		tell("PLAYER STUCK")
		if part != "" and id == "after" and g.busy == 0 and G.follow != "": # on to the next one
			print("PLAYER GAVE UP on ", G.follow)
			G.cases[G.follow] = -1
			still = 0
			return
		if part != "" and g.story.now.has("need"): # or on to the next bit
			print("PLAYER GAVE UP on ", id)
			g.busy = 0
			for f: String in g.story.now.need: g.story.done(f)
			still = 0
			return
		Game.leave(1)
		return
	if g.ui.over.get_child_count() > 0:
		stick(Vector2.ZERO)
		var top := g.ui.over.get_child(-1)
		if top is Mini and top == g.game_on:
			if top.t > 1.5: top.robot = true
		elif n % 20 == 0: press("g_use" if top is Mini.Menu or n % 60 else "g_down")
		return
	if g.ui.talk.visible:
		stick(Vector2.ZERO)
		if n % 20 == 0 and g.ui._asking and g.story.right in range(g.ui._options.size()) and randf() < 0.7: g.ui._pick(g.story.right) # he can read a bus timetable
		elif n % 20 == 0: press("g_down" if randf() < 0.25 else "g_use")
		return
	if g.busy > 0 or g.norb == null or g.place == null or not g.playing:
		stick(Vector2.ZERO)
		if n % 40 == 0: press("g_use") # a title card can be hurried along
		return
	if still > 30 * 45: # it's no good at hiding, so after a few tries they nod off
		for q: Dictionary in g.guards: q.sleep = 1.0
	if g.hold: # something's looking
		stick(Vector2.ZERO)
		return
	var to := g.story.goal_id()
	if part != "" and id == "after": to = g.story.case_id()
	var spot: Variant = g.place.things[to].at if g.place.things.has(to) else g.place.spots.get(to)
	if spot == null:
		stick(Vector2.ZERO)
		return
	var me := g.norb.position
	if to.begins_with("@") and "{lecture}" in str(g.story.now.get("sub", "")) and (g.near == to or me.distance_to(spot) < 2.2):
		stick(Vector2.ZERO)
		var down := "--goes" not in OS.get_cmdline_user_args() or Engine.get_process_frames() % 105 < 90 # with --goes, somebody who holds it in short goes
		if down != Input.is_action_pressed("g_lecture"): event("g_lecture", down)
		return
	if Input.is_action_pressed("g_lecture") and not held.has("g_lecture"): event("g_lecture", false)
	if to == "cork" and g.near == to and G.thoughts.is_empty(): G.thoughts.append("bp") # it can't do the thinking for itself
	if "{photo}" in str(g.story.now.get("sub", "")) and me.distance_to(spot) < 2.6:
		stick(Vector2.ZERO)
		if n % 60 == 0: press("g_photo")
		return
	if step == "tail" and to.begins_with("@") and me.distance_to(spot) < 10.0: # not THAT close
		stick(Vector2.ZERO)
		return
	if g.near == to and still % 30 > 3:
		stick(Vector2.ZERO)
		if n % 24 == 0:
			press("g_use")
			pushed += 1
			if pushed % 8 == 7: held["g_lecture"] = n + 200; event("g_lecture", true)
		return
	if route.is_empty() or n % 90 == 0 or route[-1].distance_to(last) > 0.1 or last_to.distance_to(spot) > 0.6: # he picks a way, and sticks to it
		route = g.place.path(me, spot)
		last_to = spot
		last = route[-1] if not route.is_empty() else me
	while not route.is_empty() and Vector2(route[0].x - me.x, route[0].z - me.z).length() < 0.25: route.remove_at(0)
	var d: Vector3 = (route[0] if not route.is_empty() else spot as Vector3) - me
	if G.fizz > 0.3 and route.size() > 12: Input.action_press("g_run")
	elif G.fizz < 0.08 or route.size() < 5: Input.action_release("g_run")
	if g.story.now.get("id", "") == "fj_beams" and me.x > 42.2: # a beam that's on: wait for it, or step back
		for i in 5:
			var beam: Node3D = g.place.things["fj_beam%d" % i]["node"]
			var away: float = me.z - beam.position.z
			if beam.visible and away > 0.0 and away < 1.1: d = Vector3(0, 0, 1) if away < 0.7 else Vector3.ZERO
	stick(Vector2((d.x - d.z) / 2.0, (d.x + d.z) / 2.0).normalized() if Vector2(d.x, d.z).length() > 0.1 else Vector2.ZERO)


func tell(what: String) -> void:
	print("%s in %s, %s, at %.1f %.1f. Case %s, goal %s, near '%s', busy %d, over %s, talk %s, black %.1f, way %s to %s" % [what, g.story.now.get("id", ""), G.place, g.norb.position.x if g.norb else 0.0, g.norb.position.z if g.norb else 0.0, G.follow, g.story.goal_id() if g.place else "", g.near, g.busy, g.ui.over.get_children(), g.ui.talk.visible, g.ui.black.color.a, route.slice(0, 3), g.story.target()])
	if g.norb == null: return
	print("  pose %s, stick %s, locker '%s', fizz %.2f, speed %.1f, lecture %s, photo %s" % [g.norb.pose, Controls.stick(), g.locker, G.fizz, g.norb.speed, Input.is_action_pressed("g_lecture"), Input.is_action_pressed("g_photo")])
	for x in range(-2, 3):
		var l := ""
		for z in range(-2, 3): l += "#" if g.place.hits(g.norb.position + Vector3(x * 0.25, 0, z * 0.25), 0.24) else "."
		print("  ", l)
	for t: Vector2i in g.place.blocks:
		for b: Array in g.place.blocks[t]:
			if (b[0] as Rect2).grow(0.5).has_point(Vector2(g.norb.position.x, g.norb.position.z)): print("  by ", b)

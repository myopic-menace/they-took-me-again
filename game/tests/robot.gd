extends Node
## Plays the whole story by itself: walks to whatever the goal arrow points at and uses it.
## godot --headless --path game --fixed-fps 30 -- --robot [--from=step] [--until=step]

var g: Game
var last := ""
var stuck := 0.0
var until := ""


func _ready() -> void:
	g = get_parent()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--until="):
			until = a.get_slice("=", 1)


func fail(why: String) -> void:
	print("ROBOT FAILED at ", g.story.now.get("id", "?"), ": ", why)
	get_tree().quit(1)


func _process(dt: float) -> void:
	if not g.playing or g.story.now.is_empty():
		return
	var id: String = g.story.now.id
	if id != last:
		last = id
		stuck = 0.0
		if id == until or id == "after":
			print("ROBOT DONE")
			get_tree().quit()
			return
	stuck += dt
	if stuck > 90.0:
		var where := g.norb.position if g.norb else Vector3.ZERO
		fail("stuck. busy %d, in %s at %s, goal %s, near '%s'" % [g.busy, G.place, where, g.story.goal_id(), g.near])
		return
	if g.busy > 0 or g.norb == null or g.ui.black.color.a > 0.9:
		return
	var to := g.story.goal_id()
	if to == "":
		return
	if not g.place.things.has(to):
		if g.place.spots.has(to) and g.route.is_empty():
			g.route = g.place.path(g.norb.position, g.place.spots[to])
		elif not g.place.spots.has(to):
			fail("no such thing: %s in %s" % [to, G.place])
		return
	var q: Dictionary = g.place.things[to]
	if g._in_reach(to) < 90.0:
		if id in ["lecture", "finish"]:
			if not Input.is_action_pressed("g_lecture"):
				Input.action_press("g_lecture")
			return
		g.route = PackedVector3Array()
		if id == "photos":
			g.photo()
		else:
			if not g.story.usable(to):
				fail("not usable: " + to)
			g.use(to)
	elif g.route.is_empty():
		g.route = g.place.path(g.norb.position, q.at)
		if g.route.is_empty():
			fail("no way to %s from %s" % [to, g.norb.position])
	if id not in ["lecture", "finish"]:
		Input.action_release("g_lecture")

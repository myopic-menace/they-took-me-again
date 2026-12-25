extends Node
## Does everything that offers the button do something with it? At every step of the story, and in every place he can get to from
## there, it uses each thing three times over, and prints whatever once gave no sign of having been used. Then it looks for things
## that he can't get the button for, wherever he stands, because something next to them always gets it first.
## --part=0 to 3 does a quarter of it. --quick leaves out whatever has a line of its own to look at, which is most things.

class Ears extends "res://tests/robot.gd":
	var heard := 0
	func count(_text: String) -> void: heard += 1

const TOWN := ["pudding", "basement", "farm", "east", "home", "zib", "moon", "mall", "hill", "lake", "fair", "school", "under"]
var g: Game
var ears := Ears.new()
var tried := {}
var bad := {}
var quick := false


func _ready() -> void:
	Controls.set_up()
	g = Game.new()
	g._robot = ears
	add_child(g)
	g.add_child(ears)
	ears.set_process(false)
	g.robot = true # after it's looked at what it was started with
	for i in 10: await get_tree().process_frame
	var part := 0
	var only := ""
	quick = "--quick" in OS.get_cmdline_user_args()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--part="): part = int(a.get_slice("=", 1))
		if a.begins_with("--only="): only = a.get_slice("=", 1)
	var ids := g.story.steps.map(func(s): return s.id)
	var after := ids.find("after")
	var i := -1
	for id: String in ids:
		i += 1
		if i % 4 != part and only == "" or only not in ["", id]: continue
		if not await _at(id): continue
		await _all(id, "")
		if g.story.now.get("no_cases", false) or G.hero != "Norb" or i > after: continue
		for p: String in TOWN if i == after else ["pudding", "basement"]:
			if g.story.now.has("grounded") or p == g.story.now.place: continue
			if p in TOWN and i <= after and g.story.now.place in ["pudding", "basement", "farm"] or i == after: await _all(id, p)
	if await _at("camera"): # and it does notice one that does nothing
		g.place.put("bench", 74, 36, 0, {}, Places.u("busstop", "Bench", ""))
		g.story.now = {"id": "camera", "on": {"busstop": func() -> void: pass}}
		var heard := 0
		for k in 3: heard += int(await _use("busstop")) # somebody going by can say something once, and not every time
		if heard == 3: bad["test"] = 1; print("SILENT: this test can't hear")
	print("USED %d things" % tried.size())
	if part == 0 and only == "": await _hidden()
	print("SILENT" if bad.is_empty() else "SILENT FAILED")
	Game.leave()


## Puts him at a step, with whatever's said at the start of it over.
func _at(id: String, p := "") -> bool:
	g.busy = 0
	G.wipe()
	g.story.parting = false
	g.story._doing = ""
	g.story.jump(id)
	g.locker = ""
	g.playing = true
	g.story.start()
	if not await _quiet(900): return false
	if p != "" and G.place != p:
		await g.go(p, g.story._door_of(p))
		g.ui.black.color.a = 0.0
	return g.place != null and g.norb != null and G.step_id == id # some steps are over by themselves, and there's nothing to try in those


func _quiet(most: int) -> bool:
	var w := 0
	while w < most and (g.busy > 0 or g.story._busy_enter or g.story.parting or g.story._doing != "" or w < 3):
		await get_tree().process_frame
		w += 1
	return w < most


func _all(step: String, p: String) -> void:
	if not await _at(step, p): return
	var where := G.place
	for id: String in g.place.things.keys():
		if not g.place.things.has(id) or quick and (id.begins_with("x_") or g.place.things[id].look != "" and not g.story.now.get("on", {}).has(id)): continue
		for n in 3:
			if not g.place.things.has(id) or not g.story.usable(id): break
			if g.story.now.get("on", {}).has(id) and n == 0 and g.story.now.get("need", []).size() > 0 and id == g.story.goal_id(): break # the robot has done those
			if id.begins_with("@") or id.begins_with("hide") or g.story.case_at(id) != "": break # and those, and mute.gd the talking
			var key := "%s %s %s %d %s" % [where, id, g.story.verb(id), n, step if g.story.now.get("on", {}).has(id) else ""]
			if tried.has(key): continue
			tried[key] = true
			if not await _use(id): bad[key] = step; print("SILENT: %s, in %s at %s, time %d (\"%s\")" % [id, where, step, n + 1, g.story.verb(id) if g.place.things.has(id) else "gone"])
			if G.step_id != step or G.place != where or Dreams.on != "" or g.busy > 0:
				if not await _at(step, p): return


## True if somebody could see or hear, on the screen, that he did something.
func _use(id: String) -> bool:
	g.ui.quiet()
	for t in g.ui.toasts.get_children(): t.free()
	ears.heard = 0
	var was := [G.place, G.step_id, g.norb.pose, G.looks.hash(), Dreams.on]
	var things := g.place.things.size()
	var bits := g.place.get_children()
	var sign := [false]
	var pages := g.ui.over.get_children()
	var spoke := g.ui.talk.visible
	g.norb.position = g.place.nearest_free(g.place.things[id].at)
	g.story.use(id)
	var w := 0
	while w < 1500 and (w < 3 or g.busy > 0 or g.story._doing != "" or g.story._busy_enter or g.story.parting):
		if _his() or g.ui.over.get_children().any(func(m: Node) -> bool: return m not in pages) or g.ui.toasts.get_child_count() > 0 or g.ui.talk.visible and not spoke: sign[0] = true
		if g.norb != null and g.norb.pose != was[2]: sign[0] = true
		await get_tree().process_frame
		w += 1
	return sign[0] or ears.heard > 0 or _his() or g.ui.toasts.get_child_count() > 0 or [G.place, G.step_id, g.norb.pose, G.looks.hash(), Dreams.on] != was or g.place.things.size() != things or _thrown(bits)


## Something he's just thrown, and nobody walking by.
func _thrown(before: Array[Node]) -> bool:
	return g.place != null and g.norb != null and g.place.get_children().any(func(n: Node) -> bool: return n not in before and n is Node3D and n is not Person and n != g.norb and n.position.distance_to(g.norb.position) < 12.0)


## Something over his own head, or over whatever he used. People passing by say things too.
func _his() -> bool:
	return g.ui.barks.any(func(b: Array) -> bool: return is_same(b[0], g.norb) or is_instance_valid(b[0]) and b[0].position.distance_to(g.norb.position) < 2.5)


## Things that something else always beats to it.
func _hidden() -> void:
	var looked := 0
	for step: String in ["pie", "camera", "board", "after"]:
		for p: String in (TOWN + Extras.table("PLACES").keys() if step == "after" else ["pudding", "basement"]):
			if not await _at(step, p): continue
			var all: Array = g.place.things.keys().filter(func(q: String) -> bool: return not q.begins_with("@") and g.place.things[q].reach > 0.0 and g.story.usable(q))
			looked += all.size()
			for id: String in all:
				var q: Dictionary = g.place.things[id]
				var got := false
				var stood := false
				var rivals := {}
				var r: float = q.reach + 0.35
				var close: Array = all.filter(func(o: String) -> bool: return g.place.things[o].at.distance_to(q.at) < r + g.place.things[o].reach + 0.4)
				var x := -r
				while x <= r and not got:
					var z := -r
					while z <= r and not got:
						g.norb.position = Vector3(q.at.x + x, 0, q.at.z + z)
						z += 0.2
						if g.place.hits(g.norb.position, 0.24): continue
						g.norb.rotation.y = 0.0
						for a: float in [0.0, 1.57, 3.14, 4.71, atan2(q.at.x - g.norb.position.x, q.at.z - g.norb.position.z)]:
							g.norb.turn(a, true)
							var mine := g._in_reach(id)
							if mine >= 90.0: break
							stood = true
							var best := id
							for o: String in close:
								if o != id and g._in_reach(o) < mine:
									mine = g._in_reach(o)
									best = o
							if best == id: got = true; break
							rivals[best] = true
					x += 0.2
				if not got and (stood or not id.begins_with("x_")): bad[p + id] = step; print("HIDDEN: %s in %s at %s, %s" % [id, p, step, "behind " + ", ".join(rivals.keys()) if stood else "out of reach"])
	print("STOOD BY %d things" % looked)
	if looked < 1000: bad["looked"] = 1

extends Control
## Can he see what he's come for? Whatever there is to use out of doors, in every place with a sky, has to show from where he'd stand
## to use it: either nothing's in front of it, or what is in front is a building that goes down for it (Place._see_round), without him losing sight of it.
## godot --headless --path game res://tests/behind.tscn [-- --part=0/3] [-- --place=pudding] [-- --before]

const LOOK := Vector3(0.5997, 0.5299, 0.5997) # from a thing to the camera, see Stage.cam
const PLACES := ["pudding", "farm", "east", "moon", "hill", "con", "lake", "fair", "lanes89", "school", "sim", "ohioland", "court", "noel", "bk_woods"]

var _tri := {}
var _as_it_was := false
var _down := {} # the buildings that have gone down to show it


func _ready() -> void:
	Controls.set_up()
	G.wipe()
	G.hero = "Norb"
	var part := 0
	var parts := 1
	var only := ""
	_as_it_was = "--before" in OS.get_cmdline_user_args() # with every building whole
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--part="):
			part = int(a.substr(7).get_slice("/", 0))
			parts = int(a.get_slice("/", 1))
		if a.begins_with("--place="): only = a.substr(8)
	var bad := 0
	var n := 0
	for k: String in PLACES:
		if only != "" and k != only: continue
		var p := Places.make(k)
		if not p.sky: continue
		add_child(p)
		p._sort_parts()
		for id: String in p._parts: p._parts[id][5] = p._hides(id)
		for id: String in p.things: # and what he walks up to because it's tall mustn't come apart when he gets there
			var t: Dictionary = p.things[id]
			if not is_instance_valid(t.node) or not t.node is GeometryInstance3D or t.node.get_meta("kind", "") == "oh_corn": continue
			var box: AABB = t.node.transform * (t.node as GeometryInstance3D).get_aabb()
			if box.end.y < 4.5 or p._parts.keys().all(func(q: String) -> bool: return not t.node in p._parts[q][0] or p.houses.has(q)): continue
			bad += 1
			print("CUT DOWN %s %s (%s): put its kind in Place.SIGHTS" % [k, id, t.name])
		for id: String in p.houses:
			if not p._roofed(id, p.houses[id].rect).is_empty(): continue
			bad += 1
			print("NO ROOF on %s in %s" % [id, k])
		var whose := {}
		for id: String in p._parts:
			for q: Node in p._parts[id][0]: whose[q] = id
		var near := {} # by the eight metres
		for q: Node in p.find_children("*", "MeshInstance3D", true, false):
			if not (q as MeshInstance3D).is_visible_in_tree() or q.mesh == null or _is_person(q): continue
			var box: AABB = (q as Node3D).global_transform * (q as MeshInstance3D).get_aabb()
			if box.size.y < 0.4 or box.size.x > 90.0 or q.get_meta("kind", "") in Place.BARS: continue # a fence can be seen through
			for x in range(floori(box.position.x / 8), floori(box.end.x / 8) + 1):
				for z in range(floori(box.position.z / 8), floori(box.end.z / 8) + 1): near.get_or_add(Vector2i(x, z), []).append([q, box])
		var i := 0
		for id: String in p.things:
			i += 1
			if i % parts != part or id.begins_with("@"): continue
			var t: Dictionary = p.things[id]
			if id.begins_with("hs_k_") or t.has("door") or p.room_of(t.at) >= 0 or not is_instance_valid(t.node): continue
			var stand := _stand(p, t)
			if stand == Vector3.INF: continue # tests/reach.gd's business
			n += 1
			_down = {}
			p._beside.assign([id])
			var why := _hidden(p, t, stand, near, whose)
			p._round = _down # and the ones that are down don't leave it in the dark
			p.looks_from = stand
			if why == "" and p.dark(t.at): why = "the dark behind " + str(_down.keys())
			p._round = {}
			if why != "":
				bad += 1
				print("HIDDEN %s %s (%s) at %.1f, %.1f from %.1f, %.1f: %s" % [k, id, t.name, t.at.x, t.at.z, stand.x, stand.z, why])
		if k == "pudding": # carried on from a save by the Sheriff's coffee, the cell next to him has its bars
			p.enter(Vector3(82, 0, 28))
			for t in 10: p.tick(0.1, Vector3(82, 0, 28))
			if not p.things.celldoor.node.visible:
				bad += 1
				print("HIDDEN the cell's bars, coming in beside them")
		p.queue_free()
		await get_tree().process_frame
	print("BEHIND %d looked at, %d hidden" % [n, bad])
	get_tree().quit(1 if bad else 0)


func _is_person(q: Node) -> bool:
	while q and not q is Place:
		if q is Person: return true
		q = q.get_parent()
	return false


## The nearest he can get to it and use it.
func _stand(p: Place, t: Dictionary) -> Vector3:
	var best := Vector3.INF
	var r := ceili(t.reach * 2.0) + 1
	for i in range(-r, r + 1):
		for j in range(-r, r + 1):
			var at: Vector3 = t.at + Vector3(i, 0, j) * 0.5
			at.y = 0.0
			var d := Vector2(at.x - t.at.x, at.z - t.at.z).length()
			if d > t.reach + 0.3 or d >= Vector2(best.x - t.at.x, best.z - t.at.z).length() or p.room_of(at) >= 0 or not p.within(floori(at.x), floori(at.z)) or p.hits(at, 0.24): continue
			if p.clear(at, t.at + (at - t.at).limit_length(0.1)): best = at
	return best


## What hides it, if nearly all of it is hidden.
func _hidden(p: Place, t: Dictionary, stand: Vector3, near: Dictionary, whose: Dictionary) -> String:
	var node: Node3D = t.node
	var box := AABB(t.at + Vector3(-0.2, 0, -0.2), Vector3(0.4, 0.6, 0.4))
	if node is MeshInstance3D and node.mesh: box = node.global_transform * node.get_aabb()
	var spots := 0
	var gone := 0
	var by := ""
	for y: float in [0.3, 0.6, 0.95]:
		for x: float in [0.2, 0.5, 0.8]:
			var at := box.position + box.size * Vector3(x, y, 1.0 - x) # across the picture
			spots += 1
			for q: Array in _along(at, near):
				if q[0] == node or node.is_ancestor_of(q[0]) or not (q[1] as AABB).intersects_ray(at, LOOK): continue
				if (q[1] as AABB).grow(0.02).has_point(at) and not whose.has(q[0]): continue # it's part of that
				var hit := _meets(q[0], at)
				if hit == Vector3.INF or whose.has(q[0]) and _left_out(p, whose[q[0]], at, hit, stand): continue
				if whose.has(q[0]) and _front(p._parts[whose[q[0]]][2], t.at): continue
				gone += 1
				by = "%s%s" % [q[0].get_meta("kind", q[0].get_parent().get_meta("kind", "a wall or a roof")), " of " + str(whose[q[0]]) if whose.has(q[0]) else ""]
				break
	return "" if gone < spots - 1 else by


## Its own front, under its own porch: he sees which door it is.
func _front(r: Rect2, at: Vector3) -> bool:
	return r.grow(1.2).has_point(Vector2(at.x, at.z)) and (at.x > r.end.x - 0.3 or at.z > r.end.y - 0.3)


func _along(at: Vector3, near: Dictionary) -> Array:
	var l := []
	var had := {}
	for i in 7:
		var c := at + LOOK * i * 4.0
		var k := Vector2i(floori(c.x / 8), floori(c.z / 8))
		if had.has(k): continue
		had[k] = true
		l += near.get(k, [])
	return l


func _meets(q: MeshInstance3D, at: Vector3) -> Vector3:
	if not _tri.has(q.mesh): _tri[q.mesh] = q.mesh.generate_triangle_mesh()
	if _tri[q.mesh] == null: return Vector3.INF
	var inv := q.global_transform.affine_inverse()
	var hit: Dictionary = (_tri[q.mesh] as TriangleMesh).intersect_ray(inv * (at + LOOK * 0.05), (inv.basis * LOOK).normalized())
	return Vector3.INF if hit.is_empty() else q.global_transform * (hit.position as Vector3)


## Whether it goes down when he's standing there, and is out of the way then.
func _left_out(p: Place, id: String, at: Vector3, hit: Vector3, stand: Vector3) -> bool:
	if _as_it_was or hit.y <= Place.LOW or not p._worth_it(id, stand): return false
	_down[id] = 1.0
	if at.y >= Place.LOW: return true
	var top := at + LOOK * (Place.LOW - at.y) / LOOK.y # it's still that high
	return not p._parts[id][6].any(func(r: Rect2) -> bool: return r.has_point(Vector2(top.x, top.z)))

extends Node
## Looks for things that stand in each other, in every place. A tool, not a check: what it prints still wants looking at.
## godot --path game --headless res://tests/overlap.tscn -- [--only=pudding,mall]
func _ready() -> void:
	Controls.set_up()
	var g := Game.new()
	add_child(g)
	for i in 5: await get_tree().process_frame
	G.wipe()
	G.step_id = "after"
	G.chapter = 9
	G.flags["files"] = true
	var only: PackedStringArray = []
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--only="): only = a.get_slice("=", 1).split(",")
	var l: Array = ["ship","basement","pudding","farm","home","zib","audit","east","bunker","moon","mall","hill","con","lake","fair","office","lanes89","dream","school","under","noel","noelbase","noelroof","plant","lint","noir","sim","airport","quest","museum","ohioland","court"] + Extras.table("PLACES").keys()
	for key: String in l:
		if not only.is_empty() and key not in only: continue
		var p := Places.make(key)
		add_child(p)
		Notices.furnish(p)
		for i in 2: await get_tree().process_frame
		look(p)
		p.queue_free()
	print("OVERLAP DONE")
	get_tree().quit()


class Box:
	var kind := ""
	var n: Node3D
	var at := Vector3.ZERO
	var c := Vector2.ZERO
	var x := Vector2.RIGHT
	var z := Vector2.DOWN
	var h := Vector2.ZERO # half
	var lo := 0.0
	var hi := 0.0
	var wall := false
	func far(b: Box, a: Vector2) -> float: # how far in, along this way
		return h.x * absf(x.dot(a)) + h.y * absf(z.dot(a)) + b.h.x * absf(b.x.dot(a)) + b.h.y * absf(b.z.dot(a)) - absf((b.c - c).dot(a))


static func box(n: Node3D) -> Box:
	var ab := AABB()
	var first := true
	for m: MeshInstance3D in n.find_children("*", "MeshInstance3D", true, false) + ([n] if n is MeshInstance3D else []):
		if m.mesh == null: continue
		var t := Transform3D.IDENTITY
		var k: Node = m
		while k != n:
			t = (k as Node3D).transform * t
			k = k.get_parent()
		ab = t * m.get_aabb() if first else ab.merge(t * m.get_aabb())
		first = false
	if first: return null
	var b := Box.new()
	b.n = n
	b.kind = str(n.get_meta("kind", n.name))
	b.wall = n.has_meta("wall")
	var mid := n.transform * ab.get_center()
	b.at = n.position
	b.c = Vector2(mid.x, mid.z)
	b.x = Vector2(n.basis.x.x, n.basis.x.z).normalized()
	b.z = Vector2(n.basis.z.x, n.basis.z.z).normalized()
	b.h = Vector2(ab.size.x, ab.size.z) * n.scale.x / 2.0
	b.lo = n.position.y + ab.position.y * n.scale.y
	b.hi = n.position.y + ab.end.y * n.scale.y
	return b


func look(p: Place) -> void:
	var l := check(p)
	print("== %s: %d" % [p.key, l.size()])
	for s: String in l: print("  ", s)


static func check(p: Place) -> Dictionary:
	var l: Array[Box] = []
	for n: Node in p._still.get_children():
		if n is Node3D and not str(n.get_meta("kind", "")).begins_with("corn"):
			var b := box(n)
			if b: l.append(b)
	var out: PackedStringArray = []
	for i in l.size():
		var a := l[i]
		if a.lo > 0.12 and not a.wall: # what's it on?
			var on := false
			for b in l:
				if b != a and b.hi > a.lo - 0.15 and b.lo < a.lo and (b.c - a.c).length() < b.h.length() + a.h.length(): on = true
			if not on: out.append("FLOATS %s at %.1f %.1f, %.2f up" % [a.kind, a.at.x, a.at.z, a.lo])
		for j in range(i + 1, l.size()):
			var b := l[j]
			var up := minf(a.hi, b.hi) - maxf(a.lo, b.lo)
			if up < 0.12 or (a.c - b.c).length() > a.h.length() + b.h.length(): continue
			var k := minf(minf(a.far(b, a.x), a.far(b, a.z)), minf(a.far(b, b.x), a.far(b, b.z)))
			if k > 0.12: out.append("%.2f %s at %.1f %.1f / %s at %.1f %.1f, %.2f high" % [k, a.kind, a.at.x, a.at.z, b.kind, b.at.x, b.at.z, up])
		# through a wall
		for q: Array in [[a.x, a.h.x, a.z, a.h.y], [a.z, a.h.y, a.x, a.h.x]]:
			for s: float in [-1.0, 0.0, 1.0]:
				var side: Vector2 = q[2] * (s * maxf(0.0, q[3] - 0.15))
				var one: Vector2 = a.c - q[0] * maxf(0.0, q[1] - 0.17) + side
				var two: Vector2 = a.c + q[0] * maxf(0.0, q[1] - 0.17) + side
				if a.hi > 0.15 and a.lo < 2.0 and one.distance_to(two) > 0.1:
					var e := wall(p, one, two)
					if e != "": out.append("WALL %s at %.1f %.1f through %s" % [a.kind, a.at.x, a.at.z, e]); break
	for r: Array in Life.ROADS.get(p.key, []):
		for a in l:
			if a.hi > 0.25 and a.lo < 1.4 and absf(a.c.y - float(r[0])) < maxf(absf(a.x.y) * a.h.x + absf(a.z.y) * a.h.y, 0.0) + 0.85: out.append("ROAD %s at %.1f %.1f" % [a.kind, a.at.x, a.at.z])
	out.append_array(people(p, l))
	var seen := {}
	for s in out: seen[s] = true
	return seen


static func boxes(p: Place) -> Array:
	var l: Array = []
	for n: Node in p._still.get_children():
		if n is Node3D and n.visible and not n.is_queued_for_deletion() and not str(n.get_meta("kind", "")).begins_with("corn"):
			var b := box(n)
			if b: l.append(b)
	return l


## Somebody standing in the furniture, or in a cow.
static func people(p: Place, l: Array, norb: Person = null, thick := 0.0) -> PackedStringArray:
	var out: PackedStringArray = []
	var all := p.folk.duplicate()
	if norb: all["Norb"] = norb
	for who: String in all:
		if not is_instance_valid(all[who]): continue
		var q: Person = all[who]
		if not q.visible or q.pose not in ["stand", "point", "hold", "bored", "cheer", "lecture", "carry"] or q._sat or absf(q.position.y) > 0.3: continue
		var at := Vector2(q.position.x, q.position.z)
		for a: Box in l:
			if is_instance_valid(a.n) and not a.n.is_queued_for_deletion() and a.hi - maxf(a.lo, 0.0) > 0.35 and a.lo < 1.2 and a.hi < 3.4 and absf((at - a.c).dot(a.x)) < a.h.x - 0.08 + thick and absf((at - a.c).dot(a.z)) < a.h.y - 0.08 + thick: out.append("PERSON %s in %s at %.1f %.1f" % [who, a.kind, a.at.x, a.at.z])
	return out


static func wall(p: Place, a: Vector2, b: Vector2) -> String:
	for k: Vector3i in p.edges:
		var e: Dictionary = p.edges[k]
		if e.kind == "door": continue
		var q := Vector2(k.x, k.y)
		var r := q + (Vector2(1, 0) if k.z == 0 else Vector2(0, 1))
		if Geometry2D.segment_intersects_segment(a, b, q, r) != null: return "%s %s" % [k, e.kind]
	return ""

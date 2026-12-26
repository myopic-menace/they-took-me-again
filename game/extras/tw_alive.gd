class_name Alive
extends RefCounted
## Two things the cold does: he leaves footprints in the snow, and everybody's breath shows.

const APART := 0.36 # metres from one foot to the next
const MOST := 150 # how many there are before the first of them has filled up again
const NEAR := 13.0


## Seasons can put snow on the grass, and so can Christmas. Either way he only leaves prints in what nobody's cleared.
static func tick(g: Game, _dt: float) -> void:
	if g.place == null or not g.place.sky or g.place.has_meta("tw_air"): return
	if not cold(g.place): return
	var a := Air.new()
	a.g = g
	a.place = g.place
	g.place.set_meta("tw_air", true)
	g.place.add_child(a)


static func cold(p: Place) -> bool: return p.snow or Seasons.here(p) and Seasons.cold() or Seasons.white(p)


class Air extends Node3D:
	var g: Game
	var place: Place
	var prints: MultiMeshInstance3D
	var next := 0
	var left := 1.0
	var last := Vector3.INF
	var puffs: Array = [] # [the puff, how old, which way]
	var due := {} # who, and when they'll breathe out next

	func _ready() -> void:
		var m := Kit.Mesher.new()
		var c := Color("62739c")
		m.cyl(Vector3(0, 0.02, 0.06), 0.075, 0.075, 0.006, c, 0, 0, 8).cyl(Vector3(0, 0.02, -0.08), 0.058, 0.058, 0.006, c, 0, 0, 8).box(Vector3(0, 0.022, 0), Vector3(0.1, 0.006, 0.12), c)
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = m.done()
		mm.instance_count = Alive.MOST
		mm.visible_instance_count = 0
		mm.custom_aabb = AABB(Vector3(-1000, -1, -1000), Vector3(2000, 3, 2000))
		prints = MultiMeshInstance3D.new()
		prints.multimesh = mm
		prints.material_override = Kit.solid
		prints.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		prints.set_instance_shader_parameter("dry", 1.0) # or it'd be snowed on
		add_child(prints)

	func _process(dt: float) -> void:
		if g == null or g.place != place or g.norb == null: return
		var white := Seasons.white(place)
		prints.visible = white
		if not white and next > 0:
			next = 0
			prints.multimesh.visible_instance_count = 0
		if white and G.hero == "Norb" and not Bike.on: _step()
		_breathe(dt)

	func _step() -> void:
		var at := g.norb.position
		if last == Vector3.INF or at.distance_to(last) > 2.0: last = at
		var by := at - last
		by.y = 0.0
		if by.length() < Alive.APART: return
		last = at
		left = -left
		if place.inside >= 0 or place.underfoot(at) != 6: return
		var d := by.normalized()
		var mm := prints.multimesh
		mm.set_instance_transform(next % Alive.MOST, Transform3D(Basis(Vector3.UP, atan2(d.x, d.z) + left * 0.14), Vector3(at.x, at.y, at.z) + Vector3(-d.z, 0, d.x) * left * 0.13))
		next += 1
		mm.visible_instance_count = mini(next, Alive.MOST)

	func _breathe(dt: float) -> void:
		var there := Alive.cold(place)
		var who: Array = [g.norb] if place.inside < 0 and G.hero == "Norb" else []
		if there:
			for n: String in place.folk:
				var p: Person = place.folk[n]
				if p.visible and not p.alien and p.position.distance_to(g.norb.position) < Alive.NEAR and place.room_of(p.position) < 0: who.append(p)
		for p: Person in who if there else []:
			var q: Array = due.get_or_add(p, [randf() * 2.5, 0])
			q[0] -= dt * (1.7 if p.speed > 3.0 else 1.0)
			if q[0] > 0.0: continue
			q[1] += 1
			q[0] = 0.13 if q[1] % 5 else randf_range(1.6, 2.4) # five little ones make a breath
			_puff(p)
		for k: Variant in due.keys(): if not is_instance_valid(k): due.erase(k)
		for q: Array in puffs:
			q[1] += dt
			var n: Node3D = q[0]
			n.position += (q[2] * maxf(0.2, 1.5 - q[1]) * 0.4 + Vector3(0, 0.2, 0)) * dt
			n.scale = Vector3.ONE * maxf(0.01, sin(clampf(q[1] / 1.2, 0.0, 1.0) * PI) * 1.35)
			n.visible = q[1] < 1.2

	func _puff(p: Person) -> void:
		var q: Array = []
		for o: Array in puffs: if o[1] >= 1.2: q = o
		if q.is_empty():
			if puffs.size() >= 40: return
			q = [Kit.prop("tw_puff"), 0.0, Vector3.ZERO]
			(q[0] as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			(q[0] as MeshInstance3D).set_instance_shader_parameter("dry", 1.0)
			add_child(q[0])
			puffs.append(q)
		q[1] = 0.0
		q[2] = p.facing().rotated(Vector3.UP, randf_range(-0.35, 0.35))
		var mouth := p._mouth.global_position if p._mouth else p.position + Vector3(0, 1.5, 0)
		q[0].position = mouth + p.facing() * 0.1 # they're both the place's own, and it stands at zero
		q[0].scale = Vector3.ONE * 0.01


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "tw_puff": return false
	m.size = Vector3.ZERO
	m.ball(Vector3.ZERO, Vector3(0.075, 0.06, 0.075), Color("f4f8ff"), 0, 0.35, 5, 8)
	return true

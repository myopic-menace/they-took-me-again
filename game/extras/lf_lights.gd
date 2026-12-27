class_name ShopLights
extends RefCounted
## The windows of whatever isn't a house, once it's dark: shops while they're open, the hospital all night, and here and there
## somebody working late. Houses see to their own, in hs_lots.gd. A building's panes are one mesh, made the first time he comes near.

const NEAR := 62.0
## When there's anybody in. Stores and eating places have hours of their own, and everybody else is in from seven till about nine.
const IN := {"norb": [16, 23.5], "ida": [16, 21.8], "steve": [16, 23], "library": [8, 20], "cops": [0, 24], "diner": [0, 24], "gulp": [0, 24], "circuit": [8.5, 21.4], "lanes": [10, 24], "bingo": [0, 0],
	"cv_hosp": [0, 24], "cv_rec": [7, 22], "cv_old": [6, 21.5], "cv_bus": [5, 24], "cv_hall": [7, 18.5], "et_mt": [0, 24], "et_mt_rooms": [16, 23.5], "st_grocery": [6, 23], "st_church": [17, 20], "st_factory": [0, 24], "st_factory2": [0, 24], "st_old_works": [0, 0], "st_radio": [0, 24], "st_storage": [0, 24]}
## Where it's not every window: how many out of ten.
const SOME := {"et_mt_rooms": 5, "st_factory": 3, "st_factory2": 3, "st_radio": 2, "st_storage": 1, "cv_hosp": 7}
const WARM := "ffc070"
const COOL := {"cops": "d8e8ff", "gulp": "d8ffe0", "cv_hosp": "e0f0ff", "st_factory": "ffd890", "st_factory2": "ffd890", "st_grocery": "f0f4e0"}
const FACTS := [["night", "A lit window means somebody's in. A DARK one means somebody's in, and they've seen me."], ["night", "The first streetlights had a man who went around and lit them. Then he went around and put them out. He could've stayed home, and it'd have come out even."]]


static func open(id: String) -> bool:
	var key := id.get_slice("_", 1)
	if id.begins_with("sh_"): return key in Shops.inside() and Shops.open(key)
	if id.begins_with("et_") and Eats.all().has(key): return Eats.open(key)
	var late := absi(hash(id)) % 10 / 10.0
	var q: Array = IN.get(id, [7.0, 20.2 + late * 2.0])
	if BigDay.kind() == "dark" and not IN.has(id): q = [7.0, 23.0 + late]
	return G.hour >= q[0] and G.hour < q[1]


static func dark(h: float) -> bool: return h >= 17.6 or h < 6.8


## [who, where it is, its windows, the mesh once there is one]
static func _all(p: Place) -> Array:
	if p.has_meta("lf_lit"): return p.get_meta("lf_lit")
	var houses := {}
	for q: Array in p.get_meta("hs_lamps", []): houses[q[0]] = true
	var by := {}
	for k: Vector3i in p.edges:
		var e: Dictionary = p.edges[k]
		if e.kind != "window" or houses.has(e.house) or not p.houses.has(e.house): continue
		var r: Rect2i = p.houses[e.house].rect
		if k.y == r.end.y if k.z == 0 else k.x == r.end.x: by.get_or_add(e.house, []).append(k) # only the sides that can be seen
	var l: Array = []
	for id: String in by: l.append([id, Vector2(p.houses[id].rect.get_center()), by[id], null])
	p.set_meta("lf_lit", l)
	return l


static func _panes(id: String, l: Array) -> Node3D:
	var m := Kit.Mesher.new()
	var c := Color(COOL.get(id, WARM))
	for i in l.size():
		var k: Vector3i = l[i]
		if absi(hash("%s%d" % [id, i / (1 if SOME.has(id) else 2)])) % 10 >= SOME.get(id, 10): continue
		var a := Vector3(k.x, 0, k.y)
		var along := Vector3(1, 0, 0) if k.z == 0 else Vector3(0, 0, 1)
		var out := Vector3(0, 0, 0.026) if k.z == 0 else Vector3(0.026, 0, 0)
		for x: float in [0.25, 0.75]:
			for y: float in [1.24, 1.75]: m.box(a + along * x + out + Vector3(0, y, 0), along * 0.43 + Vector3(0, 0.45, 0) + out * 0.3, c.darkened(0.07 * ((i + int(y * 2.0)) % 3)), 0, 0.95)
	if m.v.is_empty(): return Node3D.new()
	var n := Kit.show(m.done())
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return n


static func settle(p: Place, at: Vector3, all := false) -> void:
	var night := dark(G.hour)
	for q: Array in _all(p):
		var on: bool = night and (q[1] as Vector2).distance_to(Vector2(at.x, at.z)) < NEAR and p.inside_house != q[0] and not p.folded.has(q[0]) and open(q[0])
		if on and q[3] == null:
			q[3] = _panes(q[0], q[2])
			p.add_child(q[3])
			p.goes_with(q[3], q[0])
			BigDay.pane(q[3])
			if not all: return # one at a time
		if q[3] != null: q[3].visible = on


static func people(p: Place) -> void:
	if p.key == "pudding": _all(p) # while it's loading


static var _wait := 0.0
static var _was := ""

static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding": return
	_wait -= dt
	if _wait > 0.0 and g.place.inside_house == _was: return
	_wait = 0.3
	_was = g.place.inside_house
	settle(g.place, g.norb.position)


static func robot(g: Game) -> void:
	await g.go("pudding", "porch")
	var p := g.place
	var on := func(id: String) -> bool:
		for q: Array in _all(p): if q[0] == id: return q[3] != null and q[3].visible
		return false
	for q: Array in [[13.0, "diner", false], [22.0, "diner", true], [3.0, "gulp", true], [22.0, "library", false], [19.0, "library", true]]:
		g.set_hour(q[0], true)
		var r: Rect2i = p.houses[q[1]].rect
		settle(p, Vector3(r.end.x, 0, r.end.y), true)
		if on.call(q[1]) != q[2]: push_error("ROBOT FAILED: the %s is %s at %s" % [q[1], "dark" if q[2] else "lit", q[0]])

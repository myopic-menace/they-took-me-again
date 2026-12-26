class_name BackPlaces
extends RefCounted
## The woods behind Maple Street, for back.gd. It's all trees, with trails and clearings cut out of it. What's cut is a
## handful of lines and circles below, and everything else is grown round them: the taller the further from a trail on the
## side the picture's taken from, so that nothing ever stands in front of him.

const W := 104
const D := 84
const FLOOR := Color("46592f")
const LAWN := Color("5d7a3f")
const DIRT := Color("7d6748")
const WATER := Color("3f7488")
const MUD := Color("5f5238")

## Clearings: [x, z, how far across, half of it]
const OPEN := [
	[78, 78, 4.2], [70, 60, 6.2], [54, 58, 5.4], [36, 60, 6.2], [28.5, 54, 3.4], [25, 40.5, 6.2], [76, 38, 6.0], [70, 17, 5.2], [40, 16, 5.2], [14, 14, 4.8], [95, 56, 4.4], [12, 66, 4.0], [8, 79, 3.6], [92, 20, 3.0],
	[47.5, 34, 2.6], [58, 78, 2.6], [95, 35, 4.6],
]
## Trails: [half how wide, x, z, x, z, ...]
const TRAILS := [
	[1.6, 78, 84, 78, 78, 75, 70, 71, 64, 70, 60], # in
	[2.6, 70, 60, 62, 59, 54, 58], [1.6, 54, 58, 46, 58, 41, 60, 36, 60], # past the light
	[1.5, 70, 60, 72, 52, 77, 46, 76, 38], [1.4, 76, 38, 74, 30, 69, 25, 70, 17], # up
	[1.5, 70, 17, 63, 19.5, 59, 20, 51, 20, 46, 17, 40, 16], # over
	[1.4, 40, 16, 32, 19, 24, 15, 14, 14], [1.4, 32, 19, 31, 28, 25, 33, 25, 40.5], [1.5, 25, 40.5, 27, 46, 28.5, 54], # round
	[1.4, 28.5, 54, 31, 58, 36, 60], [1.4, 36, 60, 28, 66, 20, 67, 12, 66, 8, 72, 8, 79], # and home
	[1.3, 76, 38, 84, 42, 90, 50, 95, 56], [0.8, 76, 38, 82, 33, 83, 27, 88, 22, 92, 20], [0.8, 54, 58, 53, 66, 58, 72, 58, 78], [0.9, 40, 16, 43, 24, 47.5, 34],
	[0.4, 93, 21, 97, 25, 98, 30, 96.9, 32.7], # nobody's made this one, only gone along it (parks.gd has what's at the end)
]
const CREEK := [-2, 50, 12, 50.5, 22, 49, 31, 48, 40, 44, 47, 39, 52, 33, 55, 26, 56, 18, 55, 9, 54, -2]
const WADE := 2.1 # half of how wide it is
const CREEK_AT := [28.0, 48.4] # where the plank goes over
const STREET := Rect2i(52, 51, 5, 15) # fifteen yards of it
const BRIDGE := [55.6, 20.0]


## A line through those points, without any corners, a step every half yard: [where, half how wide].
static func bend(l: Array, from: int, wide: float, wob: FastNoiseLite) -> Array:
	var pts: Array = []
	for i in range(from, l.size() - 1, 2): pts.append(Vector2(l[i], l[i + 1]))
	var out: Array = []
	for i in pts.size() - 1:
		var a: Vector2 = pts[i]
		var b: Vector2 = pts[i + 1]
		var n := maxi(1, ceili(a.distance_to(b) * 2.0))
		for j in n + (1 if i == pts.size() - 2 else 0):
			var at := a.cubic_interpolate(b, pts[maxi(0, i - 1)], pts[mini(pts.size() - 1, i + 2)], j / float(n))
			out.append([at, wide * (1.0 + wob.get_noise_2d(at.x * 1.6, at.y * 1.6) * 0.45)])
	return out


## Marks what's within reach of a spot.
static func stamp(kind: PackedByteArray, at: Vector2, r: float, k: int) -> void:
	for z in range(maxi(0, floori(at.y - r)), mini(D, ceili(at.y + r))):
		for x in range(maxi(0, floori(at.x - r)), mini(W, ceili(at.x + r))):
			if at.distance_squared_to(Vector2(x + 0.5, z + 0.5)) < r * r and (k > 1 or kind[z * W + x] == 0): kind[z * W + x] = k


static func _flat(m: Kit.Mesher, y: float, a: Vector2, b: Vector2, c: Vector2, col: Color, pat: int, glow := 0.0) -> void:
	m.tri(Vector3(a.x, y, a.y), Vector3(b.x, y, b.y), Vector3(c.x, y, c.y), Vector3.UP, Vector3.UP, Vector3.UP, col, Vector2(a.x, -a.y), Vector2(b.x, -b.y), Vector2(c.x, -c.y), Vector2(pat, glow))


## A stroke along a line, with round ends. The squares underneath have corners, and nothing in a wood has.
static func _stroke(m: Kit.Mesher, y: float, line: Array, more: float, col: Color, pat: int) -> void:
	for i in line.size() - 1:
		var a: Vector2 = line[i][0]
		var b: Vector2 = line[i + 1][0]
		var na: Vector2 = ((line[mini(i + 1, line.size() - 1)][0] as Vector2) - (line[maxi(0, i - 1)][0] as Vector2)).normalized().orthogonal() * (line[i][1] + more)
		var nb: Vector2 = ((line[mini(i + 2, line.size() - 1)][0] as Vector2) - a).normalized().orthogonal() * (line[i + 1][1] + more)
		_flat(m, y, a - na, a + na, b + nb, col, pat)
		_flat(m, y, a - na, b + nb, b - nb, col, pat)
	for q: Array in [line[0], line[-1]]: _spot(m, y, q[0], q[1] + more, col, pat, null)


static func _spot(m: Kit.Mesher, y: float, at: Vector2, r: float, col: Color, pat: int, wob: FastNoiseLite) -> void:
	var n := 28
	var rim := func(i: int) -> Vector2:
		var d := Vector2.from_angle(i * TAU / n)
		return at + d * r * (1.0 if wob == null else 1.0 + wob.get_noise_2d(at.x * 3.0 + d.x * 7.0, at.y * 3.0 + d.y * 7.0) * 0.35)
	for i in n: _flat(m, y, at, rim.call(i), rim.call((i + 1) % n), col, pat)


static func build(p: Place) -> void:
	p.size_up("bk_woods", W, D, FLOOR, 6)
	p.tune = "town"
	var rng := RandomNumberGenerator.new()
	rng.seed = 1979
	var wob := FastNoiseLite.new()
	wob.seed = 9
	wob.frequency = 0.16
	var kind := PackedByteArray() # 0 trees, 1 grass, 2 trail, 3 water, 4 the street
	kind.resize(W * D)
	var paint := Kit.Mesher.new()
	for q: Array in OPEN:
		stamp(kind, Vector2(q[0], q[1]), q[2], 1)
		_spot(paint, 0.004, Vector2(q[0], q[1]), q[2] + 0.4, LAWN, 6, wob)
	var lines := TRAILS.map(func(t: Array) -> Array: return bend(t, 1, t[0], wob))
	for l: Array in lines: _stroke(paint, 0.004, l, 1.0, LAWN, 6)
	for l: Array in lines:
		_stroke(paint, 0.008, l, 0.0, DIRT, 12)
		for q: Array in l:
			if q[1] > 1.0: stamp(kind, q[0], q[1] + 0.8, 1)
			stamp(kind, q[0], maxf(q[1], 0.95), 2)
	var creek := bend(CREEK, 0, WADE, wob)
	_stroke(paint, 0.011, creek, 0.75, MUD, 12)
	_stroke(paint, 0.014, creek, 0.1, WATER, 19)
	for q: Array in creek: stamp(kind, q[0], q[1] + 0.35, 3)
	for z in range(STREET.position.y, STREET.end.y):
		for x in range(STREET.position.x, STREET.end.x): kind[z * W + x] = 4
	var road := Rect2(STREET)
	paint.quad(Vector3(road.position.x, 0.0095, road.end.y), Vector3(road.end.x, 0.0095, road.end.y), Vector3(road.end.x, 0.0095, road.position.y), Vector3(road.position.x, 0.0095, road.position.y), Places.ROAD, 7, 0.0, Vector2(road.position.x, -road.end.y))
	var sheet := Kit.show(paint.done())
	sheet.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	p.add_child(sheet)
	for z in D:
		for x in W:
			var k := kind[z * W + x]
			if k == 2: p.ground(x, z, 1, 1, FLOOR, 6)
			elif k == 3: p.ground(x, z, 1, 1, MUD, 12)
			elif k == 4: p.ground(x, z, 1, 1, Places.ROAD, 7)
			if k == 0 or k == 3 and over(x, z) == "": p.block(Vector3(x + 0.5, 0, z + 0.5), Vector3(0.98, 1, 0.98))

	_shade(p, kind)
	_grow(p, kind, rng)
	_things(p)
	p.spots = {"in": Vector3(78, 0, 81.4), "hub": Vector3(69.4, 0, 62.4), "light": Vector3(60.6, 0, 59.6), "room": Vector3(36.4, 0, 63.4), "bank": Vector3(28.6, 0, 54.6), "truck": Vector3(26.4, 0, 43.4), "menu": Vector3(76.6, 0, 40.6), "toll": Vector3(63.6, 0, 20.6), "far": Vector3(50.0, 0, 20.4), "soda": Vector3(40.4, 0, 18.6), "car": Vector3(16.4, 0, 16.6), "window": Vector3(95.4, 0, 57.8), "gate": Vector3(8, 0, 80.4), "nook": Vector3(92, 0, 20.6)}
	for q: Array in lines[0]: p.ground(floori(q[0].x), clampi(floori(q[0].y), 0, D - 1), 1, 1, FLOOR, 12) # so no tree's put across the way in


## The two ways over the water: under the bridge, and where the plank goes. They're clear here, and back.gd shuts them
## till he's paid, or pushed.
static func over(x: int, z: int) -> String:
	if absf(x + 0.5 - BRIDGE[0]) < 4.2 and absf(z + 0.5 - BRIDGE[1]) < 1.0: return "arm"
	if absf(x + 0.5 - CREEK_AT[0]) < 0.6 and absf(z + 0.5 - CREEK_AT[1]) < 4.0: return "plank"
	return ""


## Whoever holds that bit of water back, till it's let go of.
static func shut(p: Place, which: String) -> void:
	if p.has_node(which): return
	var n := Node.new()
	n.name = which
	p.add_child(n)
	for z in D:
		for x in W:
			if over(x, z) == which and p._ground_c[z * W + x] == MUD: p.block(Vector3(x + 0.5, 0, z + 0.5), Vector3(0.98, 1, 0.98), 0.0, n)


## He can see two steps in among the trees, and no further.
static func _shade(p: Place, kind: PackedByteArray) -> void:
	var lit := PackedByteArray()
	lit.resize(W * D)
	for z in D:
		for x in W:
			if kind[z * W + x] == 0: continue
			for j in range(maxi(0, z - 2), mini(D, z + 3)):
				for i in range(maxi(0, x - 2), mini(W, x + 3)): lit[j * W + i] = 1
	for z in D:
		for x in W:
			var me := lit[z * W + x]
			if z > 0 and lit[(z - 1) * W + x] != me: p.edges[Vector3i(x, z, 0)] = {"kind": "wall", "house": ""}
			if x > 0 and lit[z * W + x - 1] != me: p.edges[Vector3i(x, z, 1)] = {"kind": "wall", "house": ""}


## How tall something can be there, before it's in front of somewhere he can walk.
static func room(kind: PackedByteArray, x: float, z: float) -> float:
	for i in range(1, 15):
		var s := i * 0.5
		for side: float in [0.0, -0.8, 0.8]:
			var a := floori(x - s - side)
			var b := floori(z - s + side)
			if a >= 0 and b >= 0 and a < W and b < D and kind[b * W + a] != 0: return s * 1.414 * 0.62 + 0.25
	return 9.0


static func _grow(p: Place, kind: PackedByteArray, rng: RandomNumberGenerator) -> void:
	var kinds := [["pine", {"n": 0}, 4.5], ["pine", {"n": 1}, 4.5], ["tree", {"n": 2}, 4.6], ["tree", {"n": 5, "c": "6a7a3a"}, 4.6], ["bush", {}, 0.8], ["tree", {"n": 8, "c": "a8783a"}, 4.6]]
	var meshes: Array = []
	for q: Array in kinds:
		var m := Kit.Mesher.new()
		Props.build(q[0], m, q[1])
		meshes.append(m.done())
	var patches := {} # so that what's off the picture isn't drawn
	var stood := {} # tile -> [[at, how wide]]
	var high := PackedFloat32Array()
	high.resize(W * D)
	high.fill(-1.0)
	for n in 9000:
		var x := rng.randf_range(0.3, W - 0.3)
		var z := rng.randf_range(0.3, D - 0.3)
		if kind[floori(z) * W + floori(x)] != 0: continue
		var here := floori(z) * W + floori(x)
		if high[here] < 0.0: high[here] = room(kind, floorf(x) + 0.5, floorf(z) + 0.5)
		var tall := minf(high[here], rng.randf_range(3.4, 5.8))
		var k: int = 4 if tall < 1.3 else [0, 0, 1, 1, 1, 2, 3, 5][rng.randi() % 8] if tall > 2.6 else rng.randi() % 2
		var s: float = tall / kinds[k][2] if k != 4 else clampf(tall / 0.8, 0.6, 1.35) * rng.randf_range(0.8, 1.1)
		var wide := (1.75 if k < 2 else 2.3) * s if k != 4 else 0.62 * s
		var ok := true
		for j in range(floori(z) - 2, floori(z) + 3):
			for i in range(floori(x) - 2, floori(x) + 3):
				for o: Array in stood.get(Vector2i(i, j), []):
					if Vector2(x, z).distance_to(o[0]) < (wide + o[1]) * 0.5: ok = false
		# nothing leans out over the trail
		for q: Vector2 in [Vector2(-1, 0), Vector2(1, 0), Vector2(0, -1), Vector2(0, 1)]:
			var a := floori(x + q.x * wide * 0.36)
			var b := floori(z + q.y * wide * 0.36)
			if a >= 0 and b >= 0 and a < W and b < D and kind[b * W + a] != 0: ok = false
		if not ok: continue
		var t := Vector2i(floori(x), floori(z))
		if not stood.has(t): stood[t] = []
		stood[t].append([Vector2(x, z), wide])
		var key := Vector3i(floori(x / 21.0), floori(z / 21.0), k)
		if not patches.has(key): patches[key] = []
		patches[key].append(Transform3D(Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3(s, s * rng.randf_range(0.94, 1.06), s)), Vector3(x, 0, z)))
	for key: Vector3i in patches:
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = meshes[key.z]
		mm.instance_count = patches[key].size()
		for i in patches[key].size(): mm.set_instance_transform(i, patches[key][i])
		var n := MultiMeshInstance3D.new()
		n.multimesh = mm
		n.material_override = Kit.solid
		p.add_child(n)


static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)


static func _things(p: Place) -> void:
	p.put("bk_out", 78, 83.4, 0, {}, u("bk_out", "Back to Maple Street", "", {"reach": 1.8, "free": true}))
	# where the trails meet
	p.put("bk_parks", 69.6, 55.6, 0, {}, u("bk_parks", "An old parks sign", "", {"reach": 2.0}))
	p.put("picnic", 73.4, 60.6, 90, {}, u("bk_picnic", "Picnic table", ["Somebody's carved \"R + D\" in it. That's not a couple. That's a department.", "There's a second one underneath. \"R + D + SNACKS\". They got funding."]))
	p.put("stumpseat", 66.4, 57.6)
	p.put("bin", 66.2, 62.6, 0, {}, u("bk_bin", "Trash can", "It's empty, and it's got a clean bag in it. Somebody comes all the way out here to change a bag that nobody's used."))
	# the light
	p.put("zebra", 54.5, 58.4, 90, {"w": 3.0, "c": "e8e4d4"}, {"free": true})
	for z: float in [52.0, 54.6, 62.4, 65.0]: p.put("zebra", 54.5, z, 0, {"w": 0.12, "c": "b8ac5a"}, {"free": true, "s": 0.3})
	p.put("bk_button", 58.0, 61.0, 0, {}, u("bk_button", "A button", "", {"reach": 1.4}))
	p.put("bench", 64.4, 54.9, 0, {}, u("bk_wait", "A bench, for waiting", "There's a plaque. \"IN MEMORY OF THE TIME WE SPENT HERE.\" It doesn't say who. It doesn't say how long."))
	# somebody's living room
	p.put("rug", 36, 60, 0, {"w": 4.4, "d": 3.2, "c": "8a4a4a"})
	p.put("couch", 36, 58.0, 0, {"c": "7a8a5a"}, u("bk_couch", "A couch", "", {"reach": 1.7}))
	p.put("tv", 36, 62.3, 180, {}, u("bk_tv", "A television", "", {"reach": 1.7}))
	p.put("coffee", 36, 60.0, 0, {}, u("bk_coffee", "Coffee table", "", {"reach": 1.4}))
	p.put("lamp", 34.2, 57.8, 0, {}, u("bk_lamp", "A lamp", ["It's on. It isn't plugged in. It's just positive.", "I turned it off, to be polite. It came back on. It was BEING polite. It was here first."]))
	p.put("armchair", 39.0, 60.2, 270, {"c": "8a6a4a"}, u("bk_chair", "An armchair", "It's got a dent in it. It's the shape of somebody who's sat very still for a very long time. I put my hand in it. It FITS me."))
	p.put("bk_door", 40.6, 57.0, 0, {}, u("bk_door", "A front door", "", {"reach": 1.6}))
	# over the water
	p.put("bk_plank", CREEK_AT[0] + 0.2, 43.4, 8, {"up": 1}, u("bk_plank", "A long plank", "", {"reach": 2.4, "free": true}))
	p.put("logseat", 30.6, 55.6, 60, {}, u("bk_log", "A log", "It's a log. It's facing the water. Somebody's worn the bark smooth, on ONE side. They've been coming here to look at that truck."))
	p.put("bk_truck", 23.4, 39.4, 90, {}, u("bk_truck", "An ice cream truck", "", {"reach": 2.7}))
	# the drive-through
	p.put("bk_menu", 73.6, 34.6, 0, {}, u("bk_menu", "A menu", "", {"reach": 1.9}))
	p.put("bk_speaker", 77.0, 35.2, 0, {}, u("bk_speaker", "A speaker", "", {"reach": 1.7}))
	for i in 5: p.put("zebra", 78.0 - i * 1.6, 38.4, 90, {"w": 0.12, "c": "d8c86a"}, {"free": true, "s": 0.3})
	p.put("bk_window", 95.4, 53.6, 0, {}, u("bk_window", "The second window", "", {"reach": 2.0}))
	p.put("bk_toys", 98.2, 56.4, 90, {}, u("bk_toys", "COLLECT ALL SIX", "", {"reach": 1.5}))
	# the toll bridge
	p.put("bk_bridge", BRIDGE[0], BRIDGE[1], 0, {}, {"free": true})
	p.put("ticketbooth", 61.8, 17.4, 0, {"t": "TOLL $1"}, u("bk_toll", "A toll booth", "", {"reach": 2.3}))
	p.put("bk_arm", 60.4, 19.0, 0, {}, {"free": true, "id": "bk_arm", "name": "The arm", "reach": 0.0})
	# and what's on the other side
	p.put("bk_soda", 40.0, 13.6, 0, {}, u("bk_soda", "A soda machine", "", {"reach": 1.6}))
	p.put("bk_treecar", 13.4, 13.4, 20, {}, u("bk_treecar", "A car, with a tree in it", "", {"reach": 2.6}))
	p.put("bk_meter", 16.6, 14.6, 0, {}, u("bk_meter", "A parking meter", "", {"reach": 1.4}))
	p.put("bk_gate", 8, 82.6, 0, {}, u("bk_gate", "A gate", "", {"reach": 2.0}))
	p.put("bk_box", 92, 18.4, 0, {}, u("bk_box", "A mailbox", "", {"reach": 1.5}))
	p.put("stumpseat", 93.8, 20.6)
	p.put("lawnchair", 47.6, 33.0, 0, {"c": "d8a03a"}, u("bk_lawn", "A lawn chair", ["It's facing the creek. There's a sign on the back. \"LIFEGUARD\". The water's eight inches deep.", "I sat in it for a minute. I didn't see anybody drown. I'm GOOD at this."]))
	p.put("hydrant", 58.2, 76.8, 0, {}, u("bk_hydrant", "A fire hydrant", ["It's a fire hydrant. There's no pipe. There's no street. There's a dog bowl.", "The bowl's been filled. Today. So there's a dog who KNOWS about this, and he hasn't told anybody."]))
	for id: String in Prints.LIST: # on boards, which he can see past
		var q: Array = Prints.LIST[id]
		if q[1] != p.key: continue
		p.edges[Vector3i(q[3], q[4], 0)] = {"kind": "board", "house": "", "shut": false}
		p.put("bk_board", q[3] + 0.5, q[4], 0, {}, {"free": true})

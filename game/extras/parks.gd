class_name Parks
extends RefCounted
## The parks and everything out of doors: Custard Park (with the teapot, the pond, the bandstand and the dog park in it),
## Pocket Park (with the oak, the ducks and the playground), the graveyard, the community garden, and who stops at the falls.
## Most of it's only there to be somewhere nice. There's one small thing to do in each, and nothing has to be done.
##
## What's in it is in pk_props.gd, who's in it in pk_words.gd, and the teapot in pk_tea.gd. The only secrets are in
## docs/spoilers/parks-SPOILERS.md. To see it all at once, there's a place called "pk_lab", which nobody can walk to:
## tests/look.tscn can take pictures of it, and --extra=parks plays it.
##
## Extras.box("parks"): did {what: 1} (the small things), n_<id> (times used), w_<name> (talks had), rode {ride: 1}, best and
## threw (skipping stones), fetched, kite, ivy {n: 1}, thanks, seed, wet (when it was watered), picked, and what pk_tea.gd keeps.

## Each one, and where streets.gd says that it goes. One that isn't on the map yet doesn't get built.
const AREAS := {"big": "big_park", "small": "small_park", "dogs": "dog_park", "rest": "graveyard", "plot": "garden"} # what they're called in Streets.GROUNDS
const LAB := {"big": Vector2i(2, 10), "small": Vector2i(110, 10), "rest": Vector2i(2, 64), "plot": Vector2i(46, 64), "dogs": Vector2i(100, 64)}
const MEDALS := {"pk_all": ["Outdoors, On Purpose", "I did EIGHT things. Outside. There was no roof, and nobody made me.", "Do the one small thing there is to do in every park, the garden, the graveyard and at the falls."]}
const SMALL := ["skip", "fetch", "rides", "kite", "ivy", "crop", "book", "tea"]

const POT := Vector2(15.6, 14.0) # in the big park
const POND := Rect2(26, 13, 18, 12) # what it just fits in
const STAND := Vector2(60.4, 17.6)
const DUCKS := Rect2(17.5, 21.5, 13, 8) # the small park's
const YARD := Rect2(2, 2.4, 20.6, 13) # the dogs'
const OAK := Vector2(10.6, 30.4)
const TWINE := [[3.4, 38.8], [17.6, 39.6], [20.8, 43.0]] # where each string gets to
const ROW := [[12.3, 27.9, 0], [15.4, 27.9, 1], [29.8, 27.9, 2], [32.7, 27.9, 0], [29.6, 33.8, 0], [33.1, 33.8, 2]]
const IVY := [[4.1, 13.7], [34.8, 20.5], [4.5, 25.1], [34.2, 30.2], [25.5, 35.1]]
const SWINGS := Vector2(9.0, 7.6)
const SLIDE := Vector2(17.0, 9.8)
const ROUND := Vector2(29.4, 10.4)
const DUCK := Vector2(35.4, 12.0)
const GROW := [50.0, 170.0, 340.0] # seconds after it's watered

const WATER := Color("5a8a9a")
const PATH := Color("a8946a")
const SOIL := Color("6a5640")

static var _in: Place
static var _t := 0.0
static var _hush := 4.0
static var _look := 0.0 # till somebody checks who ought to be out
static var _walks := {} # name: {path, wait, said}
static var _said := {}
static var _seats: Array = []
static var _plate: Node3D
static var _duck: Node3D
static var _roof: Node3D
static var _kite: Node3D
static var _afloat: Array = [] # [node, middle, how far it drifts, how fast, whether it's going round the whole pond]
static var _dogs: Array = [] # {n, who, goal, wait}
static var _toss := {} # a ball in the air, or somebody bringing something back
static var _skim := {} # a stone on the water
static var _rings: Array = []
static var _heap := {} # what never moves, while a park's being built: {which part of the map: a SurfaceTool}
static var _lights: Array = []
static var _flies: Array = []
static var _beat := 0.0
static var _bar := 0


static func box() -> Dictionary: return Extras.box("parks")
static func num(k: String) -> int: return int(box().get(k, 0))
static func put(k: String, v: Variant) -> void: box()[k] = v
static func u(id: String, name_: String, look: Variant = "", more := {}) -> Dictionary: return UpPlaces.u(id, name_, look, more)


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func did() -> int: return SMALL.filter(func(k: String) -> bool: return sub("did").has(k) or k == "tea" and num("tea") > 0).size()
static func medal(id: String) -> bool: return id == "pk_all" and did() >= SMALL.size()
static func left() -> Array: return [["Fresh air", did(), SMALL.size(), "There's something to do in every park. And at the falls.", "There's a whole town with no roof on it."]] if out() else []


static func _done(g: Game, k: String) -> void:
	if sub("did").has(k): return
	sub("did")[k] = 1
	G.save()
	if not g.robot: Sound.play("good")


# ---------------------------------------------------------------- where it goes

## Is any of it on the map yet?
static func out() -> bool: return AREAS.values().any(func(k: String) -> bool: return Streets.out(k))
static func size_(which: String) -> Vector2: return Vector2(Streets.GROUNDS[AREAS[which]][0].size)


## Where one is in this place, or nowhere. Everything in it is measured from there.
static func corner(p: Place, which: String) -> Vector2:
	var d: Dictionary = p.get_meta("parks", {})
	return Vector2(d[which]) if d.has(which) else Vector2.INF


static func has_(p: Place, which: String) -> bool: return p.get_meta("parks", {}).has(which)
static func at(p: Place, which: String, q: Variant, y := 0.0) -> Vector3:
	var c := corner(p, which)
	return Vector3(c.x + q[0], y, c.y + q[1])


static func street(p: Place) -> void:
	for k: String in AREAS:
		if Streets.out(AREAS[k]): build(p, k, Streets.GROUNDS[AREAS[k]][0].position)


static func place(key: String, p: Place) -> void:
	if key != "pk_lab": return
	p.size_up("pk_lab", 162, 110, Color("66753c"), 6)
	p.tune = "town"
	for q: Array in [[0, 2, 162], [0, 57, 162], [40, 84, 122]]: p.ground(q[0], q[1], q[2], 6, Places.WALK, 13)
	for k: String in LAB: build(p, k, LAB[k])
	p.spots["in"] = Vector3(106, 0, 60)


static func build(p: Place, which: String, to: Vector2i) -> void:
	var d: Dictionary = p.get_meta("parks", {})
	d[which] = to + (Vector2i(2, 0) if which == "small" else Vector2i.ZERO)
	p.set_meta("parks", d)
	_heap = {}
	var m := Kit.Mesher.new() # paths and water, without any corners
	var c := Vector2(d[which])
	match which:
		"big": _big(p, c, m)
		"small": _small(p, c, m)
		"dogs": _dogs_end(p, c, m)
		"rest": _rest(p, c, m)
		"plot": _plot(p, c, m)
	if not m.v.is_empty():
		var sheet := Kit.show(m.done())
		sheet.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		p.add_child(sheet)
	for k: Vector2i in _heap: p.add_child(Kit.show((_heap[k] as SurfaceTool).commit()))
	_heap = {}


## Something that never moves and can't be used. They all go in together, a few big pieces to a park.
static func _lay(p: Place, kind: String, x: float, z: float, turn := 0.0, o := {}, s := 1.0) -> void:
	var n := Kit.prop(kind, o)
	var k := Vector2i(floori(x / 30.0), floori(z / 30.0))
	if not _heap.has(k):
		_heap[k] = SurfaceTool.new()
		_heap[k].begin(Mesh.PRIMITIVE_TRIANGLES)
	(_heap[k] as SurfaceTool).append_from((n as MeshInstance3D).mesh, 0, Transform3D(Basis(Vector3.UP, deg_to_rad(turn)).scaled(Vector3.ONE * s), Vector3(x, 0, z)))
	var big: Vector3 = n.get_meta("size")
	if big.x > 0.0 and big.z > 0.15: p.block(Vector3(x, 0, z), big, turn)
	n.free()


## A lamp, which only glows: three lights go to whichever of them he's nearest to.
static func _lamp(p: Place, c: Vector2, x: float, z: float, kind := "pk_lamp", y := 2.9) -> void:
	_lay(p, kind, c.x + x, c.y + z)
	if not p.has_meta("pk_lamps"): p.set_meta("pk_lamps", [])
	p.get_meta("pk_lamps").append(Vector3(c.x + x, y, c.y + z + 0.3))


static func _gate(p: Place, c: Vector2, x: float, z: float, t: String, w: float, col: String, px: float) -> void:
	p.put("pk_arch", c.x + x, c.y + z, 0, {"t": t, "w": w, "c": col, "px": px}, {"free": true})
	for k: float in [-0.5, 0.5]: p.block(Vector3(c.x + x + k * w, 0, c.y + z), Vector3(0.5, 1, 0.5))


static func _wob(n: int) -> FastNoiseLite:
	var w := FastNoiseLite.new()
	w.seed = n
	w.frequency = 0.16
	return w


## A path through those points. The squares under it are the same, so no grass comes up and it sounds right to walk on.
static func _path(p: Place, m: Kit.Mesher, c: Vector2, l: Array, wide := 0.85, col := PATH) -> void:
	var pts := l.duplicate()
	for i in pts.size(): pts[i] += c.x if i % 2 == 0 else c.y
	var line := BackPlaces.bend(pts, 0, wide, _wob(7))
	var few := range(0, line.size() - 1, 2).map(func(i: int) -> Array: return line[i]) + [line[-1]]
	BackPlaces._stroke(m, 0.006, few, 0.12, col.darkened(0.18), 12)
	BackPlaces._stroke(m, 0.011, few, 0.0, col, 12)
	for q: Array in line:
		var i := floori(q[0].x)
		var j := floori(q[0].y)
		if Vector2(i + 0.5, j + 0.5).distance_to(q[0]) < 0.3: p.ground(i, j, 1, 1, col, 12)


## Still water, with a bank. Nobody walks on it.
static func _pond(p: Place, m: Kit.Mesher, c: Vector2, r: Rect2) -> void:
	var mid := c + r.get_center()
	var w := _wob(3)
	var rim := func(i: int, more: float) -> Vector2:
		var d := Vector2.from_angle(i * TAU / 64.0)
		return mid + d * (r.size / 2.0 + Vector2.ONE * more) * (1.0 + w.get_noise_2d(d.x * 6.0, d.y * 6.0) * 0.18)
	for i in 64:
		BackPlaces._flat(m, 0.007, mid, rim.call(i, 0.55), rim.call(i + 1, 0.55), SOIL, 12)
		BackPlaces._flat(m, 0.013, mid, rim.call(i, 0.0), rim.call(i + 1, 0.0), WATER, 19)
		BackPlaces._flat(m, 0.018, mid, rim.call(i, -1.3), rim.call(i + 1, -1.3), WATER.darkened(0.14), 19, Scenery.OPEN) # it only freezes round the edge
	for j in range(floori(mid.y - r.size.y / 2), ceili(mid.y + r.size.y / 2)):
		for i in range(floori(mid.x - r.size.x / 2), ceili(mid.x + r.size.x / 2)):
			var far := ((Vector2(i + 0.5, j + 0.5) - mid) / (r.size / 2.0)).length()
			if far < 1.0:
				if far < 0.88: p.ground(i, j, 1, 1, WATER, 19)
				p.block(Vector3(i + 0.5, 0, j + 0.5), Vector3(1, 1, 1))


static func _trees(p: Place, c: Vector2, l: Array) -> void:
	for i in l.size(): p.put(l[i][2] if l[i].size() > 2 else "tree", c.x + l[i][0], c.y + l[i][1], 0, {"n": (i * 3) % 7}, {"s": [0.95, 1.1, 1.25, 1.0][i % 4]})


static func _bench(p: Place, c: Vector2, x: float, z: float, turn: float, id := "") -> void:
	if id != "": p.put("bench", c.x + x, c.y + z, turn, {}, u(id, "A bench", "", {"reach": 1.2}))
	else: _lay(p, "bench", c.x + x, c.y + z, turn)


# ---------------------------------------------------------------- Custard Park

static func _big(p: Place, c: Vector2, m: Kit.Mesher) -> void:
	_path(p, m, c, [25, -1.2, 24.8, 8, 24.4, 17, 25, 27.6, 26.4, 37, 25, 46], 1.0)
	_path(p, m, c, [-1.2, 27, 12, 26.4, 25, 27.6, 38, 28.6, 50, 27.4, 64, 26.6, 78, 28.0, 92, 27.4, 105, 27.8], 1.0)
	_path(p, m, c, [50, 27.4, 54, 23.2, 60.4, 22.4, 67, 23.2, 69.6, 26.8], 0.75)
	_path(p, m, c, [78, 28, 80.4, 19, 79.4, 9, 80, -1.4], 0.8)
	_path(p, m, c, [26.4, 37, 40, 38.6, 54, 37, 66, 38.8, 78, 36.4, 78, 28.0], 0.75)
	_path(p, m, c, [66, 38.8, 67, 46], 0.75)
	_pond(p, m, c, POND)
	_gate(p, c, 25, 1.4, "CUSTARD PARK", 5.0, "3d5a40", 0.42)
	_gate(p, c, 25, 44.8, "CUSTARD PARK", 5.0, "3d5a40", 0.42)
	p.put("pk_board", c.x + 28.6, c.y + 30.4, 0, {"t": "CUSTARD PARK\nNO DIVING\nNO STIRRING"}, u("pk_rules", "The park rules", ["\"NO DIVING. NO STIRRING.\" Stirring WHAT? They don't say. That's a rule with a story.", "\"OPEN DAWN TILL DUSK.\" There's no gate. It's more of a hope.", "There's a map on the back. There's an arrow. \"YOU ARE HERE, AND WE'RE GLAD.\" ...Nobody's ever put that on a map."]))
	ParkTea.build(p, Vector3(c.x + POT.x, 0, c.y + POT.y))
	# the water
	_lay(p, "pk_jetty", c.x + 34.4, c.y + 24.4)
	p.put("pk_stones", c.x + 30.6, c.y + 25.4, 0, {}, u("pk_stones", "Flat stones", "", {"reach": 1.2}))
	p.put("pk_board", c.x + 41.6, c.y + 26.2, 0, {"t": "TEACUPS\nONE CUBE AN HOUR\nOUT OF SPOONS", "c": "a84a6a", "px": 0.16}, u("pk_hire", "Teacups for rent", ["\"ONE CUBE AN HOUR.\" I don't carry cubes. I've got a peppermint. They took it.", "\"OUT OF SPOONS.\" So you can go out. You just can't come back.", "Three cups. No oars. It's how the Vikings would have done it, if they'd been polite."]))
	for q: Array in [[27.4, 15.4], [29.8, 12.8], [42.6, 15.0], [43.4, 21.0], [26.6, 22.6]]: _lay(p, "pk_reeds", c.x + q[0], c.y + q[1])
	for q: Array in [[30.0, 16.6], [39.6, 15.4], [41.0, 19.6]]: _lay(p, "pk_lily", c.x + q[0], c.y + q[1])
	# music, a game, and lunch
	_lay(p, "pk_bandstand", c.x + STAND.x, c.y + STAND.y)
	p.block(Vector3(c.x + STAND.x, 0, c.y + STAND.y + 0.1), Vector3(4.8, 1, 4.6))
	p.put("pk_chess", c.x + 73.4, c.y + 24.0, 0, {}, u("pk_chess", "A chess table", ["It's set up for somebody. It's always set up for somebody.", "Black's winning. Or White is. It's four moves from the end of something."]))
	for q: Array in [[72.4, 24.0], [74.4, 24.0]]: _lay(p, "pk_stool", c.x + q[0], c.y + q[1])
	for q: Array in [[70.0, 10.6, true], [74.8, 6.6, false], [72.6, 15.8, false]]: _lay(p, "pk_table", c.x + q[0], c.y + q[1], 0, {"cloth": q[2]})
	p.put("pk_blanket", c.x + 50.0, c.y + 33.4, 0, {}, u("pk_picnic", "Somebody's picnic", ["There's a basket. There's a plate. There's one bite out of a peach. They'll be back. I'm GUARDING it.", "An ant's taken a crumb. I've got his description. He's small. He's dark. He's got six legs."], {"free": true}))
	_lay(p, "pk_blanket", c.x + 58.6, c.y + 42.0, 0, {"c": "a85a4a"})
	_lay(p, "pk_blanket", c.x + 36.4, c.y + 34.6, 0, {"c": "6a8a4a"})
	# roses, and what time it is
	_path(p, m, c, [92, 27.4, 92, 21, 88.4, 18.4, 88.6, 13.4, 92.6, 10.8, 96.6, 13.2, 96.8, 18.0, 92, 21], 0.7)
	p.put("pk_sundial", c.x + 92.6, c.y + 15.8, 0, {}, u("pk_sundial", "The sundial", ["It's a clock that works by being LOOKED at by the sun. It's never been wrong. It's been cloudy.", "\"I COUNT ONLY THE SUNNY HOURS.\" So it doesn't know about my life.", "It says it's twenty past tree. There's a tree in the way."]))
	for i in 8: _lay(p, "pk_roses", c.x + 92.6 + cos(i * TAU / 8.0) * 7.0, c.y + 15.6 + sin(i * TAU / 8.0) * 6.6, 0, {"n": i % 4})
	for q: Array in [[27.6, 31.6, 0, "pk_sit_big"], [44.8, 30.4, 0, ""], [55.6, 24.8, 0, ""], [83.0, 13.0, 270, ""], [92.6, 25.0, 180, ""], [60.0, 35.6, 0, ""], [22.4, 34.4, 90, ""]]: _bench(p, c, q[0], q[1], q[2], q[3])
	for q: Array in [[22.6, 3.4], [27.6, 3.4], [22.8, 42.6], [28.4, 42.6], [83.0, 30.4]]: _lay(p, "pk_blooms", c.x + q[0], c.y + q[1], 0, {"n": int(q[0])})
	for q: Array in [[22.8, 29.4], [46.4, 25.6], [67.8, 21.4], [81.8, 25.8], [89.4, 23.0], [40.0, 36.6], [69.6, 37.0], [9.0, 24.6]]: _lamp(p, c, q[0], q[1])
	for q: Array in [[29.8, 29.6], [76.2, 29.8]]: _lay(p, "pk_bin", c.x + q[0], c.y + q[1])
	_trees(p, c, [[6.0, 4.0], [30.6, 6.4], [38.6, 6.0], [48.8, 6.4], [52.4, 14.4, "pine"], [64.6, 5.0], [85.6, 6.0], [100.6, 6.0, "pine"], [101.0, 22.4], [6.0, 34.6], [12.6, 41.0, "pine"], [17.4, 35.6], [34.6, 42.6], [46.0, 42.4], [74.4, 42.2], [84.0, 36.6], [92.6, 42.0, "pine"], [100.0, 35.4]])


# ---------------------------------------------------------------- Off Leash

static func _dogs_end(p: Place, c: Vector2, _m: Kit.Mesher) -> void:
	for i in 12:
		_lay(p, "pk_rail", c.x + 1.5 + i * 2.0, c.y + 0.8)
		if i != 5: _lay(p, "pk_rail", c.x + 1.5 + i * 2.0, c.y + 16.8)
	for i in 8:
		_lay(p, "pk_rail", c.x + 0.5, c.y + 1.8 + i * 2.0, 90)
		_lay(p, "pk_rail", c.x + 24.5, c.y + 1.8 + i * 2.0, 90)
	p.put("pk_board", c.x + 15.0, c.y + 15.8, 0, {"t": "OFF LEASH\nDOGS WELCOME\nPEOPLE, TOO", "c": "4a6a8a"}, u("pk_dogsign", "The dog park", ["\"DOGS WELCOME. PEOPLE, TOO.\" In that order. That's honest.", "\"PLEASE PICK UP AFTER YOUR PERSON.\" Somebody's changed that. The handwriting's very LOW DOWN."]))
	p.put("pk_hoop", c.x + 4.6, c.y + 5.0, 90, {}, u("pk_hoop", "A hoop", ["It's for jumping through. I've been jumping through them for years. Nobody ever gave me a biscuit.", "I'd fit. I'd fit once."]))
	p.put("pk_tunnel", c.x + 12.4, c.y + 3.6, 0, {}, u("pk_tunnel", "A tunnel", ["It's a tunnel. It goes from here to there. They haven't even hidden the other end.", "I looked in. A dog looked back. We both pretended it was a mistake."]))
	_lay(p, "pk_ramp", c.x + 5.4, c.y + 12.6)
	_lay(p, "pk_bowls", c.x + 21.6, c.y + 14.0)
	p.put("pk_hydrant", c.x + 11.6, c.y + 8.8, 0, {}, u("pk_hydrant", "Their bulletin board", ["It's a hydrant. It's not connected to anything. It's where they leave messages.", "It's a whole network. It's got no passwords. I'm not reading it. I don't have the nose."]))
	_bench(p, c, 17.4, 2.6, 0)
	_bench(p, c, 19.0, 15.4, 180, "pk_sit_dogs")
	_trees(p, c, [[22.4, 3.6], [2.6, 15.0]])
	_lamp(p, c, 9.6, 15.6)


# ---------------------------------------------------------------- Pocket Park

static func _small(p: Place, c: Vector2, m: Kit.Mesher) -> void:
	_path(p, m, c, [23, -1.3, 23.4, 8, 22.6, 16, 14.6, 20, 13.6, 26, 16.4, 33.6, 23, 36.6, 23.6, 46], 0.85)
	_path(p, m, c, [22.6, 16, 31, 18.6, 34.6, 25, 32, 32.6, 23, 36.6], 0.75)
	_path(p, m, c, [-3.4, 21.4, 7, 21, 14.6, 20], 0.75)
	_path(p, m, c, [48, 24, 40, 25.4, 34.6, 25], 0.75)
	_pond(p, m, c, DUCKS)
	_gate(p, c, 23, 1.4, "POCKET PARK", 4.6, "7a5a8a", 0.4)
	_gate(p, c, 23.6, 44.8, "POCKET PARK", 4.6, "7a5a8a", 0.4)
	# somewhere to play
	BackPlaces._spot(m, 0.005, c + Vector2(13.0, 9.0), 8.6, Color("b89a6a"), 12, _wob(5))
	BackPlaces._spot(m, 0.005, c + Vector2(32.6, 9.4), 8.2, Color("b89a6a"), 12, _wob(6))
	for q: Array in [[7, 5, 13, 9], [27, 5, 12, 9]]: p.ground(int(c.x) + q[0], int(c.y) + q[1], q[2], q[3], Color("b89a6a"), 12)
	p.put("pk_swings", c.x + SWINGS.x, c.y + SWINGS.y, 0, {}, u("pk_swing", "The swings", "", {"reach": 1.7}))
	for x: float in [-2.0, 2.0]: p.block(Vector3(c.x + SWINGS.x + x, 0, c.y + SWINGS.y), Vector3(0.2, 1, 1.7))
	p.put("pk_slide", c.x + SLIDE.x, c.y + SLIDE.y, 0, {}, u("pk_slide", "The slide", "", {"reach": 1.7}))
	p.block(Vector3(c.x + SLIDE.x + 1.5, 0, c.y + SLIDE.y), Vector3(5.0, 1, 0.8))
	p.block(Vector3(c.x + ROUND.x, 0, c.y + ROUND.y), Vector3(2.3, 1, 2.3))
	p.block(Vector3(c.x + DUCK.x, 0, c.y + DUCK.y), Vector3(0.6, 1, 1.0))
	_lay(p, "pk_spring", c.x + DUCK.x, c.y + DUCK.y)
	p.put("pk_rocket", c.x + 33.6, c.y + 6.0, 0, {}, u("pk_rocket", "The rocket", ["It's a rocket. It's been on the ground since 1969. That's a very long countdown.", "I climbed one rung. I looked at the controls. They're all painted on. They're all painted on RIGHT, though.", "\"PILOTS MUST BE THIS TALL.\" I'm over. I could go today. I'd need to tell Mom."]))
	p.put("pk_seesaw", c.x + 39.0, c.y + 8.6, 60, {}, u("pk_seesaw", "The seesaw", ["It takes two. I sat on it. I thought about that.", "I sat on one end, and I put my hat on the other. The hat went up. It loved it.", "It's a machine for finding out who your friends are."]))
	p.put("pk_sand", c.x + 12.6, c.y + 13.6, 0, {}, u("pk_sandbox", "The sandbox", ["Somebody's built a town. It's got a wall around it. There's a little stick in it, on its own, under the ground. ...That's me.", "Four towers. A moat. A shovel for a gate. It's better planned than the town.", "I added a basement. It took me a while. It fell in. It's a cave now."], {"free": true, "reach": 1.9}))
	p.put("pk_hop", c.x + 27.6, c.y + 15.4, 0, {}, u("pk_hop", "Hopscotch", ["One, two, three, four, five, six, eight. Where's seven? Who took seven?", "I did it. I landed on the eight. Nobody saw. That's how it goes.", "There's a rock on the four. That's somebody's turn. I'm not touching somebody's turn."], {"free": true, "reach": 1.6}))
	for q: Array in [[23.2, 18.2, 180, ""], [38.4, 17.6, 200, ""]]: _bench(p, c, q[0], q[1], q[2], q[3])
	p.put("pk_board", c.x + 26.6, c.y + 3.0, 0, {"t": "POCKET PARK\nPLEASE RETURN\nWHAT YOU FIND", "c": "7a5a8a"}, u("pk_small_sign", "The park sign", ["\"PLEASE RETURN WHAT YOU FIND.\" There's a tree back there with a CANOE in it. So it isn't WORKING.", "\"NO AGE LIMIT.\" It's in crayon. It's as good as any other sign."]))
	# the tree that keeps everything
	p.put("pk_oak", c.x + OAK.x, c.y + OAK.y, 0, {}, u("pk_oak", "The big oak", ["There's a kite. There's a flying disc. There's a canoe. There's half a sofa. It's not a tree. It's a LOST AND FOUND.", "It's bigger than my house. It's got more in it, too.", "Three strings come down it. They go off in the grass. Somebody was HOLDING those."], {"reach": 2.1}))
	for i in 3:
		var to := Vector2(TWINE[i][0], TWINE[i][1])
		_lay(p, "pk_twine", c.x + OAK.x, c.y + OAK.y, 0, {"x": to.x - OAK.x, "z": to.y - OAK.y, "socks": i == 2})
		p.put("pk_post", c.x + to.x, c.y + to.y, 0, {"n": i}, u("pk_end%d" % i, ["A yo-yo", "A dog's stake", "A soup can"][i], "", {"free": true, "reach": 1.1}))
	for q: Array in [[19.4, 43.8], [18.2, 43.2], [20.0, 44.6]]: _lay(p, "pk_bush", c.x + q[0], c.y + q[1])
	for q: Array in [[18.0, 22.6], [29.6, 23.2], [30.0, 28.2]]: _lay(p, "pk_reeds", c.x + q[0], c.y + q[1])
	_lay(p, "pk_lily", c.x + 28.0, c.y + 27.6)
	p.put("pk_board", c.x + 32.8, c.y + 28.8, 0, {"t": "DUCKS\nSIX\n(PLEASE COUNT)", "c": "4a6a8a"}, u("pk_ducksign", "The duck sign", ["\"DUCKS: SIX. PLEASE COUNT.\" One. Two. Three. Four. Five. ...Five of those have got a grain.", "One of them's real. He's telling the others a story. They're a very good audience."]))
	_bench(p, c, 28.6, 34.2, 180, "pk_sit_small")
	_bench(p, c, 5.0, 23.0, 0)
	for q: Array in [[25.4, 38.4], [21.0, 18.8], [36.4, 22.6], [12.6, 22.2]]: _lamp(p, c, q[0], q[1])
	_lay(p, "pk_bin", c.x + 25.2, c.y + 18.0)
	for q: Array in [[27.0, 43.0], [36.8, 27.4], [8.0, 19.4]]: _lay(p, "pk_blooms", c.x + q[0], c.y + q[1], 0, {"n": int(q[0])})
	_trees(p, c, [[2.4, 3.0], [15.0, 2.4], [41.6, 2.6, "pine"], [43.8, 14.4], [42.4, 20.0], [42.0, 30.6], [38.6, 36.0], [43.2, 40.4], [34.2, 42.0, "pine"], [3.0, 14.6], [1.8, 28.4], [2.6, 43.0], [9.6, 43.4, "pine"], [30.4, 40.4]])
	for i in 8: _lay(p, "bush" if i % 2 else "pk_bush", c.x - 0.6, c.y + 4.0 + i * 4.8 + (3.4 if i > 3 else 0.0), 0, {"flowers": ["d87a9a", "e8d05a", "e8e4d8"][i % 3]} if i % 2 else {})


# ---------------------------------------------------------------- the graveyard

static func _rest(p: Place, c: Vector2, m: Kit.Mesher) -> void:
	var stone := Color("98937f")
	_path(p, m, c, [19.5, -1.2, 19.5, 7.6, 19.5, 10.8], 1.0, stone)
	_path(p, m, c, [19.5, 19.6, 19.5, 28.5, 19.2, 36.1], 0.9, stone)
	_path(p, m, c, [19.5, 11, 15.4, 12.7, 15.1, 16.7, 19.5, 19.4, 24, 16.7, 23.6, 12.7, 19.5, 11], 0.8, stone)
	_path(p, m, c, [14.9, 14.8, 7.4, 15.6, 6, 20.9, 8.9, 27.2], 0.6, stone)
	_path(p, m, c, [24.2, 14.6, 28.8, 13.9, 31.2, 12.3], 0.7, stone)
	for i in 19:
		if absf(i - 9.25) > 1.0: _lay(p, "pk_iron", c.x + 1.2 + i * 2.0, c.y + 0.6)
	for i in 19:
		_lay(p, "pk_iron", c.x + 0.3, c.y + 1.6 + i * 2.0, 90)
		_lay(p, "pk_iron", c.x + 38.7, c.y + 1.6 + i * 2.0, 90)
	for i in 13: _lay(p, "pk_bush", c.x + 1.6 + i * 2.95, c.y + 39.2)
	_gate(p, c, 19.5, 0.9, "REST EASY", 4.4, "3a4448", 0.4)
	p.put("pk_angel", c.x + 19.5, c.y + 15, 0, {}, u("pk_angel", "The angel", ["She's holding a cup of tea. She looks like she's got nowhere to be. It's the best angel I've ever seen.", "\"SIT DOWN, HON.\" That's all it says. That's the whole CARVING."]))
	p.put("pk_tomb", c.x + 32, c.y + 9.5, 0, {}, u("pk_tomb", "The Pudding family", ["\"PUDDING.\" There's a doorbell. There's a mat. It's locked from the inside.", "I rang it. I heard it ring. Then I heard somebody NOT get up.", "It's all of the Puddings. Ezekiel's on top. He insisted. He'd gone over the falls. He wanted some height."]))
	var spots := [[29.4, 21.7], [7.8, 8.7], [11.5, 8.7], [27.3, 6.8], [10, 12.9], [13.6, 5.3], [26.2, 21.7], [32.6, 21.7], [12.5, 22.8], [26.8, 27.9]]
	for i in spots.size():
		var q: Array = ParkWords.STONES[i]
		p.put("pk_grave", c.x + spots[i][0], c.y + spots[i][1], 0, {"k": q[0], "t": q[1], "n": i, "nice": i in [0, 9]}, u("pk_g%d" % i, "A headstone", q[2], {"s": 1.25}))
	for q: Array in [[4.3, 8.7, 1], [6.1, 5.3, 0], [9.9, 5.3, 2], [31.1, 4.8, 0], [35.2, 5.3, 1], [15.1, 33.2, 3], [11.5, 33.2, 1], [23.1, 30.4, 1], [35.7, 25.5, 0]]: _lay(p, "pk_grave", c.x + q[0], c.y + q[1], sin(q[0] * 9.0) * 4.0, {"k": q[2], "n": int(q[0]) % 4}, 1.25)
	for i in ROW.size(): # nobody's written on these yet: they're for whoever needs a stone
		p.put("pk_grave", c.x + ROW[i][0], c.y + ROW[i][1], 0, {"k": ROW[i][2], "n": i % 4}, u("pk_row%d" % i, "A headstone", ["It's been rained on for a very long time. I can't read it. I said good evening anyway.", "It's worn smooth. Somebody still cuts the grass around it. That's the important part."][i % 2], {"s": 1.25}))
	_bench(p, c, 8.9, 29.6, 0, "pk_sit_rest")
	_bench(p, c, 23.4, 22.8, 0)
	for q: Array in [[17.3, 5.7], [21.9, 20.5], [17.1, 30.8], [28.3, 11.4]]: _lamp(p, c, q[0], q[1], "pk_lantern", 1.6)
	p.put("pk_barrow", c.x + 22.2, c.y + 35.4, 30, {}, u("pk_barrow", "A wheelbarrow", ["Leaves. He's raked them into the wheelbarrow. The tree's watching. It's got more.", "There's a thermos in it, and half a crossword. Four down's \"PEACE\". He's got the P."]))
	_trees(p, c, [[3.7, 18.6], [35.9, 16.1], [3.3, 30.8], [36.1, 32.3, "pine"], [6, 36.5, "pine"], [14.3, 37.2], [26.4, 37], [32, 37.2, "pine"], [11.7, 17.7]])
	_lay(p, "pk_blooms", c.x + 19.5, c.y + 17.3, 0, {"n": 2, "w": 1.6})


# ---------------------------------------------------------------- the community garden

static func _plot(p: Place, c: Vector2, m: Kit.Mesher) -> void:
	_path(p, m, c, [25, -1.3, 25, 4, 24.8, 8.4], 0.85)
	_path(p, m, c, [1.6, 8.4, 11, 8.6, 24.8, 8.4, 37, 8.6, 48.4, 8.4], 0.85)
	_gate(p, c, 25, 1.0, "THE PLOT THICKENS", 5.2, "5a7a3a", 0.36)
	for i in 25:
		if absf(i - 12.0) > 1.0: _lay(p, "pk_rail", c.x + 1.0 + i * 2.0, c.y + 0.9)
		if i != 14: _lay(p, "pk_rail", c.x + 1.0 + i * 2.0, c.y + 17.2) # that one's loose: wayside.gd
	var beds := [[2.6, 4.6, "cabbage"], [6.0, 4.6, "beans"], [9.4, 4.6, "flowers"], [12.8, 4.6, "tomato"], [16.2, 4.6, "sunflower"], [33.0, 4.6, "turnip"], [17.6, 12.6, "zucchini"], [21.6, 12.6, "cabbage"], [29.6, 12.6, "tomato"], [33.0, 12.6, "flowers"], [36.4, 12.6, "beans"], [29.6, 4.6, "tomato"]]
	for q: Array in beds:
		if q[2] in ["zucchini", "sunflower"]: p.put("pk_bed", c.x + q[0], c.y + q[1], 0, {"n": 7 if q[2] == "zucchini" else 5, "crop": q[2], "grown": 3}, u("pk_" + q[2], "Plot seven" if q[2] == "zucchini" else "Plot five", "It's a zucchini. It's the size of a canoe. It's got a pillow." if q[2] == "zucchini" else "Sunflowers. They all turned and looked at me. ...No. They're looking at the sun. It's behind me."))
		else: _lay(p, "pk_bed", c.x + q[0], c.y + q[1], 0, {"crop": q[2], "grown": 3})
	_nine(p)
	p.put("pk_shed", c.x + 46.4, c.y + 4.4, 0, {}, u("pk_shed", "The tool shed", ["Rakes. Twine. A radio playing to some onions. They're coming up smiling.", "There's a sign up sheet. \"PLOT 9: ANYBODY.\" That's the nicest job OFFER I've ever had."]))
	p.put("pk_glass", c.x + 41.6, c.y + 4.2, 0, {}, u("pk_glass", "The greenhouse", ["It's a house, for plants. It's all windows. Imagine being that trusting.", "It's locked. There's a cactus in there, all alone, having a wonderful time."]))
	p.put("pk_butt", c.x + 26.6, c.y + 15.2, 0, {}, u("pk_butt", "The rain barrel", "It's full. It's free. It fell out of the SKY, and there's never been a bill. That's what bothers me."))
	p.put("pk_scarecrow", c.x + 20.2, c.y + 5.0, 0, {}, u("pk_scarecrow", "A scarecrow", ["He's got a hat. It's a trilby. He's got a robe. He's got his arms out. He looks great.", "The birds aren't scared of him. There's one on his shoulder. ...I'd take that.", "I stood next to him for a while. A lady said good morning to him first."]))
	p.put("pk_heap", c.x + 46.6, c.y + 12.0, 0, {}, u("pk_heap", "The compost", ["Everything goes in, and it all comes out as dirt. It's the only honest government department.", "It's warm. It's just sitting there, getting better. I've been telling Mom that's a thing."]))
	_ribbons(p)
	_bench(p, c, 11.6, 14.8, 180, "pk_sit_plot")
	_trees(p, c, [[2.0, 14.6], [41.4, 13.6]])
	_lamp(p, c, 23.0, 6.6)
	_lamp(p, c, 39.0, 9.9)


## The table and the ribbons, which change as he brings things.
static func _ribbons(p: Place) -> void:
	var c := corner(p, "plot")
	Back._swap(p, "pk_honest", "pk_honest", c.x + 5.4, c.y + 12.8, {"n": mini(num("picked"), 5)}, {"name": "The spare vegetable table", "reach": 1.5})
	Back._swap(p, "pk_ribbons", "pk_ribbons", c.x + 37.2, c.y + 5.2, {"n": mini(num("picked"), 3)}, {"name": "The ribbons", "reach": 1.4})


static func grown() -> int:
	if box().get("seed", "") == "" or not box().has("wet"): return 0
	var past: float = G.seconds - float(box().wet)
	return GROW.filter(func(q: float) -> bool: return past >= q).size()


static func _nine(p: Place) -> void:
	var c := corner(p, "plot")
	Back._swap(p, "pk_nine", "pk_bed", c.x + 25.6, c.y + 12.6, {"n": 9, "crop": box().get("seed", "") if box().get("seed", "") != "" else "none", "grown": grown(), "wet": 1 if box().has("wet") else 0}, {"name": "Plot nine", "reach": 1.6})


# ---------------------------------------------------------------- what comes and goes

static func people(p: Place) -> void:
	if p.key == "east" and G.hero == "Norb": _falls(p)
	if p.key == "bk_woods": _glade(p)
	if not p.has_meta("parks"): return
	if _in != p: _start(p)
	if G.hero != "Norb": return
	if has_(p, "plot"):
		_nine(p)
		_ribbons(p)
	if has_(p, "dogs"): Back._swap(p, "pk_balls", "pk_pile", at(p, "dogs", [20.4, 7.2]).x, at(p, "dogs", [20.4, 7.2]).z, {"n": mini(num("fetched"), 8)}, {"name": "The box of balls", "reach": 1.4})
	if has_(p, "small"):
		if num("kite"): p.remove("pk_end2")
		_kite.visible = num("kite") > 0
	if has_(p, "rest"):
		for i in IVY.size():
			var q: Array = ParkWords.FORGOTTEN[i]
			var clean := sub("ivy").has(str(i))
			var to := at(p, "rest", IVY[i])
			Back._swap(p, "pk_ivy%d" % i, "pk_grave", to.x, to.z, {"k": q[0], "t": q[1] if clean else "", "n": i, "moss": not clean, "nice": clean}, {"name": "A headstone" if clean else "Something under the ivy", "reach": 1.4, "s": 1.25})
	if G.special == "": _come_and_go(p)


static func _falls(p: Place) -> void:
	if not p.has_meta("parks"): p.set_meta("parks", {"falls": Vector2i.ZERO})
	if not p.things.has("pk_book"):
		p.put("pk_easel", 79.4, 24.4, 180, {}, u("pk_easel", "A painting", ["It's the falls. It's got the light. It's got the spray. It's got a small man in the corner, watching. ...That's me.", "It's got more water in it than the water has."], {"free": true}))
		p.put("pk_book", 74.2, 22.5, 0, {}, u("pk_book", "The guest book", "", {"reach": 1.1}))
		p.put("bench", 85.6, 22.4, 180, {}, u("pk_sit_falls", "A bench", "", {"reach": 1.2}))


## A clearing in the woods, past the end of the trail. There's a ring in the grass. It's mushrooms. At night there's more to see.
static func _glade(p: Place) -> void:
	if p.has_meta("parks"): return
	p.set_meta("parks", {"glade": Vector2i(90, 30)})
	p.put("pk_ring", 95, 35, 0, {}, u("pk_ring", "A ring in the grass", ["It's a perfect circle. It's nine feet across. Nothing's burned. ...It's mushrooms. They did it on their own.", "There are twenty three of them. I looked again, and there were twenty four. Somebody's STANDING in.", "There's a soft spot in the middle. It's just the right size for a head. It's a pillow."], {"free": true, "reach": 1.7}))
	for q: Array in [[91.8, 33.4, 60], [98.0, 32.8, -50], [98.4, 36.6, -110]]: p.put("logseat", q[0], q[1], q[2])
	p.put("pk_spoons", 92.4, 37.2, 0, {}, u("pk_spoons", "Some spoons, on a string", ["Somebody's hung up all their spoons. They ring, when there's a wind. It's the nicest thing I've ever seen done with cutlery.", "I gave them a tap. Something in the trees sang the same note back."], {"reach": 1.4}))
	p.put("pk_moss", 95, 35.2, 0, {}, u("pk_sit_glade", "A soft spot", "", {"free": true, "reach": 0.9}))


static func _flicker(p: Place, hour: float) -> void:
	var dark := hour > 19.6 or hour < 5.2
	if _flies.is_empty() or not is_instance_valid(_flies[0]):
		_flies = []
		var m := Kit.Mesher.new().ball(Vector3.ZERO, Vector3.ONE * 0.045, Color("e8ff9a"), 0, 1.4, 4, 6).done()
		for i in 14:
			_flies.append(Kit.show(m))
			p.add_child(_flies[i])
	for i in _flies.size():
		var a := i * 2.4 + _t * (0.1 + i % 3 * 0.05)
		_flies[i].visible = dark and sin(_t * 1.1 + i * 1.7) > -0.35
		_flies[i].position = Vector3(95 + cos(a) * (1.4 + i % 5 * 0.7), 1.0 + sin(_t * 0.6 + i) * 0.5 + i % 4 * 0.3, 35 + sin(a) * (1.2 + i % 4 * 0.7))


static func _start(p: Place) -> void:
	_in = p
	for n: Variant in p.get_meta("pk_own", []): # he's been to another park since, and this one was kept as it was
		if is_instance_valid(n):
			p.unblock(n)
			n.queue_free()
	var had := {} # thousands of them
	for n: Node in p.get_children() + p._still.get_children(): had[n] = true
	_set_out(p)
	p.set_meta("pk_own", (p.get_children() + p._still.get_children()).filter(func(n: Node) -> bool: return not had.has(n)))


static func _set_out(p: Place) -> void:
	_walks.clear()
	_afloat = []
	_dogs = []
	_toss = {}
	_skim = {}
	_rings = []
	_seats = []
	_look = 0.0
	for q: Array in [["big", "pk_bandroof", STAND.x, STAND.y], ["small", "pk_round", ROUND.x, ROUND.y], ["small", "pk_bigduck", DUCK.x, DUCK.y]]:
		if not has_(p, q[0]): continue
		var n := Kit.prop(q[1])
		n.position = at(p, q[0], [q[2], q[3]], 0.33 if q[1] == "pk_bigduck" else 0.0)
		p.add_child(n)
		match q[1]:
			"pk_bandroof": _roof = n
			"pk_round":
				_plate = n
				p.add_thing("pk_round", n, "The merry-go-round", "", 2.0)
			_:
				_duck = n
				p.add_thing("pk_bigduck", n, "The big duck", "", 1.3)
	if has_(p, "big"):
		ParkTea.start(p, Vector3(corner(p, "big").x + POT.x, 0, corner(p, "big").y + POT.y))
		for q: Array in [[38.2, 22.7, "f2eee6", "d8607a", 0.05], [32.6, 16.6, "c8e0e8", "4a7a9a", 0.7], [38.8, 17.0, "f0e0b0", "6a9a6a", 0.6]]: _float(p, "pk_cupboat", {"c": q[2], "c2": q[3]}, at(p, "big", q, -0.08), q[4])
		for i in 7:
			var n := Kit.prop("pk_rings")
			n.material_override = _ripple()
			n.visible = false
			n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			p.add_child(n)
			_rings.append(n)
	if has_(p, "dogs"):
		for who: String in ParkProps.DOGS:
			var n := Kit.prop("pk_dog", {"who": who})
			n.position = at(p, "dogs", [8.0 + _dogs.size() * 3.0, 6.0 + _dogs.size() * 1.6])
			p.add_child(n)
			_dogs.append({"n": n, "who": who, "goal": n.position, "wait": _dogs.size() * 0.8})
			p.add_thing("pk_dog_" + who, n, who, "", 1.1)
	_lights = []
	for i in 3:
		var l := Kit.lamp(Vector3.ZERO, Color("ffcf88"), 1.5, 7.5)
		l.visible = false
		p.add_child(l)
		_lights.append(l)
	if has_(p, "small"):
		for x: float in [-0.9, 0.9]:
			var n := Kit.prop("pk_seat")
			n.position = at(p, "small", [SWINGS.x + x, SWINGS.y], 2.5)
			p.add_child(n)
			_seats.append(n)
		for q: Array in [[21.0, 24.0], [22.4, 25.4], [25.4, 23.6], [27.2, 25.0], [24.2, 26.8]]: _float(p, "pk_duck", {"wood": true}, at(p, "small", q, 0.0), 0.25)
		_float(p, "pk_duck", {}, at(p, "small", [DUCKS.get_center().x, DUCKS.get_center().y]), 0.0, true)
		_kite = Kit.prop("pk_kite")
		_kite.position = at(p, "small", [OAK.x + 3.0, OAK.y - 4.0], 10.5)
		_kite.visible = num("kite") > 0
		p.add_child(_kite)


static func _float(p: Place, kind: String, o: Dictionary, to: Vector3, far: float, round_ := false) -> void:
	var n := Kit.prop(kind, o)
	n.position = to
	n.rotation.y = _afloat.size() * 1.3
	p.add_child(n)
	_afloat.append([n, to, far, 0.2 + _afloat.size() % 3 * 0.07, round_])


static func up(who: String, hour: float) -> bool:
	var h: Array = ParkWords.OUT[who].hours
	return hour >= h[0] and hour < h[1] or hour + 24.0 < h[1]


## They come and go when he's not there to see it, and there's nobody where he's nowhere near.
static func _come_and_go(p: Place) -> void:
	var g := Game.me
	var here := g != null and is_instance_valid(g.norb) and g.place == p
	var me := g.norb.position if here else Vector3(-999, 0, -999)
	for who: String in ParkWords.OUT:
		var w: Dictionary = ParkWords.OUT[who]
		if not has_(p, w.in): continue
		if who == TheBump.MAN and TheBump.at() == 3 and p.folk.has(who): continue # it's his move
		var up_ := up(who, G.hour)
		if p.folk.has(who):
			var far: float = p.folk[who].position.distance_to(me) if here else 0.0
			if far > 80.0 and not g.robot or not up_ and (far > 26.0 or not here or g.robot):
				p.drop(who)
				_walks.erase(who)
		elif up_:
			var to := at(p, w.in, w.at if w.has("at") else w.goes[randi() % w.goes.size()], w.get("up", 0.0))
			var far := to.distance_to(me)
			if here and not g.robot and (far < 26.0 or far > 70.0): continue
			var n := p.person(who, to.x, to.z, w.at[2] if w.has("at") else 90, w.get("pose", "stand"))
			n.position.y = to.y
			if who == "Man In A Teacup": p.things["@" + who].reach = 3.0
			_carry(n, w.get("with", ""))
			_walks[who] = {"path": PackedVector3Array(), "wait": randf() * 5.0, "said": 0.0}


static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


static func _carry(who: Person, what: String) -> void:
	var m := Kit.Mesher.new()
	match what:
		"skates": for x: float in [-0.11, 0.11]: for z: float in [-0.08, 0.06, 0.2]: m.bar(v(x - 0.03, 0.035, z), v(x + 0.03, 0.035, z), 0.035, Color("f0c040"), 0, 0, 8)
		"cup": ParkTea.cup(m, v(0.27, 0.98, 0.36), 0.75, Color("f4f0ea"), Color("b0703a"))
		"cups": for x: float in [-0.2, 0.2]: m.cyl(v(x, 0.62, 0.4), 0.045, 0.055, 0.11, Color("e8e0d0") if x > 0 else Color("8ab0c8")).cyl(v(x, 0.72, 0.4), 0.048, 0.048, 0.008, Color("a8642e"))
		"board": m.box(v(0.3, 1.0, 0.3), v(0.26, 0.34, 0.025), Color("8a5a38")).box(v(0.3, 0.99, 0.318), v(0.22, 0.28, 0.012), Color("f4f0e4"))
		"tuba":
			for i in 9: m.bar(v(0.16 + cos(i * 0.7) * 0.2, 0.98 + sin(i * 0.7) * 0.24, 0.27), v(0.16 + cos((i + 1) * 0.7) * 0.2, 0.98 + sin((i + 1) * 0.7) * 0.24, 0.27), 0.055, Color("e0b040"), 0, 0.05, 7)
			m.bar(v(-0.05, 1.0, 0.25), v(-0.22, 1.55, 0.2), 0.06, Color("e0b040"), 0, 0.05, 10, 0.1).bar(v(-0.22, 1.55, 0.2), v(-0.3, 1.8, 0.22), 0.1, Color("e0b040"), 0, 0.05, 14, 0.3)
		"triangle": m.bar(v(0.18, 1.2, 0.36), v(0.36, 1.2, 0.36), 0.012, Color("d8dce0"), 0, 0.1).bar(v(0.36, 1.2, 0.36), v(0.27, 1.38, 0.36), 0.012, Color("d8dce0"), 0, 0.1).bar(v(0.27, 1.38, 0.36), v(0.2, 1.25, 0.36), 0.012, Color("d8dce0"), 0, 0.1)
		"leads": for i in 3: m.bar(v(0.3, 0.9, 0.12), v(0.36 + i * 0.05, 0.45 - i * 0.05, 0.2 + i * 0.05), 0.012, [Color("c8503e"), Color("4a86b0"), Color("e8b84a")][i], 0, 0, 4)
		"rake":
			m.bar(v(0.32, 0.05, 0.42), v(0.28, 1.5, 0.1), 0.018, Color("b08a5c"), 1)
			for i in 6: m.bar(v(0.32, 0.12, 0.42), v(0.17 + i * 0.06, 0.01, 0.55), 0.008, Color("6a7074"), 0, 0, 3)
		"daffodils": for i in 6: ParkProps.flower(m, v(0.24 + sin(i * 2.0) * 0.06, 0.92, 0.32 + cos(i * 2.0) * 0.05), Color("f8d840"), 0.24)
		"trowel": m.bar(v(0.28, 0.8, 0.3), v(0.28, 0.68, 0.36), 0.018, Color("8a5a38")).box(v(0.28, 0.6, 0.4), v(0.07, 0.16, 0.02), Color("a8b0b4"))
		"tomato": m.ball(v(0.0, 1.06, 0.36), v(0.075, 0.07, 0.075), Color("d8402e"), 0, 0.08).ball(v(0.0, 1.13, 0.36), v(0.03, 0.01, 0.03), Color("4f7a43"), 0, 0, 4, 6)
	if not m.v.is_empty(): who.add_child(Kit.show(m.done()))


# ---------------------------------------------------------------- every frame

static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if not p.has_meta("parks"): return
	if _in != p: _start(p)
	var me := g.norb.position
	var near: Array = p.get_meta("parks").keys().filter(func(k: String) -> bool: return _far(p, k, me) < 32.0)
	_look -= dt
	if _look <= 0.0 and G.special == "" and not g.robot:
		_look = 2.0
		if p.get_meta("parks").keys().any(func(k: String) -> bool: return _far(p, k, me) < 75.0) or not _walks.is_empty(): _come_and_go(p)
	if near.is_empty(): return
	_t += dt
	if "big" in near:
		ParkTea.step(g, dt)
		_roof.visible = me.distance_to(_roof.position) > 10.0
		_skimming(g, dt)
		_band(g, dt)
	if "dogs" in near: _fetching(g, dt)
	if "glade" in near: _flicker(p, g.hour)
	if Engine.get_process_frames() % 20 == 0: _glow(p, g.hour, me)
	if "small" in near and g.busy == 0:
		for i in 2: _seats[i].rotation.x = sin(_t * 1.3 + i * 2.0) * 0.045
	if "small" in near and _kite.visible:
		_kite.position = at(p, "small", [OAK.x + 3.0 + sin(_t * 0.4) * 1.2, OAK.y - 4.0], 10.5 + sin(_t * 0.7) * 0.5)
		_kite.rotation = Vector3(-0.35, sin(_t * 0.5) * 0.3, sin(_t * 1.1) * 0.16)
	if "big" in near or "small" in near: _drift(g)
	if "plot" in near and int(_t) % 3 == 0: _nine(p)
	_step(g, dt)
	_hush = maxf(0.0, _hush - dt)
	if _hush > 0.0 or g.robot or g.busy > 0 or g.norb.talking > 0.0 or not g.guards.is_empty() or p.inside >= 0: return
	_hush = 0.4
	for who: String in _walks:
		if not p.folk.has(who) or not ParkWords.PASSING.has(who) or p.folk[who].position.distance_to(me) > 3.4 or _walks[who].said > _t: continue
		_walks[who].said = _t + randf_range(20.0, 38.0)
		_hush = 5.0
		_said[who] = int(_said.get(who, -1)) + 1
		g.bark(ParkWords.PASSING[who][_said[who] % ParkWords.PASSING[who].size()], p.folk[who])
		return


static func _glow(p: Place, hour: float, me: Vector3) -> void:
	var dark := hour > 19.3 or hour < 6.3
	if dark != _lights[0].visible: for l: Node3D in _lights: l.visible = dark
	if not dark or not p.has_meta("pk_lamps"): return
	var l: Array = p.get_meta("pk_lamps").duplicate()
	l.sort_custom(func(a: Vector3, b: Vector3) -> bool: return a.distance_squared_to(me) < b.distance_squared_to(me))
	var new := l.slice(0, 3)
	for n: Node3D in _lights: new.erase(n.position) # the ones that are where they should be stay there
	for n: Node3D in _lights:
		if n.position not in l.slice(0, 3) and not new.is_empty(): n.position = new.pop_back()


static func _far(p: Place, which: String, me: Vector3) -> float:
	var c := corner(p, which)
	var s := size_(which) if AREAS.has(which) else Vector2.ZERO
	if which == "falls":
		c = Vector2(68, 18)
		s = Vector2(20, 8)
	if which == "glade": s = Vector2(10, 10)
	return Vector2(me.x, me.z).distance_to(Vector2(clampf(me.x, c.x, c.x + s.x), clampf(me.z, c.y, c.y + s.y)))


static func _step(g: Game, dt: float) -> void:
	var p := g.place
	var me := g.norb.position
	for who: String in _walks:
		if not p.folk.has(who): continue
		var q: Person = p.folk[who]
		var o: Dictionary = ParkWords.OUT[who]
		var near := q.position.distance_to(me)
		if o.has("at"):
			if near < 2.6 and g.busy == 0 and o.get("pose", "stand") == "stand": q.face_to(me)
			continue
		if near > 36.0 or g.busy > 0 and near < 3.0:
			q.speed = 0.0
			continue
		var w: Dictionary = _walks[who]
		if w.path.is_empty():
			q.speed = 0.0
			w.wait -= dt
			if near < 2.2: q.face_to(me)
			if w.wait > 0.0: continue
			w.wait = 0.0 if o.speed > 2.0 else randf_range(2.0, 9.0)
			w.path = p.path(q.position, at(p, o.in, o.goes[randi() % o.goes.size()]))
			continue
		var d: Vector3 = (w.path[0] - q.position) * Vector3(1, 0, 1)
		if d.length() < 0.15:
			w.path.remove_at(0)
			continue
		if near < 1.2 and d.dot(me - q.position) > 0.0:
			q.speed = 0.0
			continue
		q.position += d.limit_length(minf(d.length(), o.speed * dt))
		q.speed = o.speed
		q.set_meta("out", true)
		q.turn(atan2(d.x, d.z))


static func _drift(g: Game) -> void:
	for q: Array in _afloat:
		var n: Node3D = q[0]
		if n.position.distance_to(g.norb.position) > 40.0: continue
		if q[4]: # the real one goes round and sees everybody
			var a := _t * 0.16
			var to: Vector3 = q[1] + Vector3(cos(a) * DUCKS.size.x * 0.36, 0, sin(a) * DUCKS.size.y * 0.36)
			if to.distance_to(n.position) > 0.001: n.rotation.y = lerp_angle(n.rotation.y, atan2(to.x - n.position.x, to.z - n.position.z), 0.1)
			n.position = to
			continue
		n.position = q[1] + Vector3(sin(_t * q[3]) * q[2], sin(_t * 1.4 + q[3] * 30.0) * 0.015, cos(_t * q[3] * 0.8) * q[2] * 0.6)
		n.rotation.y += sin(_t * q[3] * 0.7) * 0.0012 * (1.0 if q[2] > 0.1 else 0.0)


## A waltz, for whoever's listening. The tuba's the first beat, and it's quiet from further off.
const WALTZ := [0, 5, 7, 0, 9, 7, 5, 0]
static func _band(g: Game, dt: float) -> void:
	if not g.place.folk.has("Tuba Player") or g.busy > 0: return
	var far := g.norb.position.distance_to(_roof.position)
	if far > 20.0: return
	Sound.aside(1.2 - far / 20.0)
	_beat -= dt
	if _beat > 0.0: return
	_beat += 0.46
	if _beat < 0.0: _beat = 0.46
	_bar = (_bar + 1) % (WALTZ.size() * 3)
	var note: float = pow(2.0, WALTZ[_bar / 3] / 12.0)
	if _bar % 3 == 0: Sound.from(_roof.position, "bassnote", -9.0 - far * 0.9, note * 0.75)
	elif _bar % 24 == 23: Sound.from(_roof.position, "ding", -14.0 - far * 0.9, 1.5)
	else: Sound.from(_roof.position, "chime", -20.0 - far * 0.9, note * (1.0 if _bar % 3 == 1 else 1.26))


# ---------------------------------------------------------------- the dogs

static func _awake(g: Game) -> bool: return g.hour >= 7.0 and g.hour < 20.0


static func _fetching(g: Game, dt: float) -> void:
	var p := g.place
	var there := _awake(g)
	for d: Dictionary in _dogs:
		var n: Node3D = d.n
		n.visible = there
		p.things["pk_dog_" + d.who].at = n.position
		p.things["pk_dog_" + d.who].reach = 1.1 if there else 0.0 # they've gone home
		if not there: continue
		if _toss.get("dog", {}) == d: continue
		if d.wait > 0.0:
			d.wait -= dt
			n.position.y = 0.0
			if d.wait <= 0.0:
				var to := at(p, "dogs", [YARD.position.x + randf() * YARD.size.x, YARD.position.y + randf() * YARD.size.y])
				if not p.hits(to, 0.4): d.goal = to
			continue
		if _run(p, n, d.goal, 2.4 if d.who != "Judge" else 1.1, dt): d.wait = randf_range(0.6, 4.0) if d.who != "Judge" else 6.0
	if _toss.is_empty(): return
	_toss.t += dt
	var k: float = _toss.t / 0.9
	var ball: Node3D = _toss.ball
	match int(_toss.part):
		0: # it's in the air
			ball.position = (_toss.from as Vector3).lerp(_toss.to, minf(k, 1.0)) + Vector3(0, sin(minf(k, 1.0) * PI) * 2.6 + 1.1 * (1.0 - minf(k, 1.0)), 0)
			_run(p, _toss.dog.n, _toss.to, 5.2, dt)
			if k >= 1.0: _toss.part = 1
		1: # and somebody's after it
			if _run(p, _toss.dog.n, _toss.to, 5.6, dt) or _toss.t > 9.0:
				_toss.part = 2
				_toss.t = 0.0
				ball.queue_free()
				var what := Kit.prop("pk_thing", {"k": ParkProps.FETCHED[num("fetched") % 8]})
				_toss.dog.n.add_child(what)
				var s: float = ParkProps.DOGS[_toss.dog.who][2]
				what.position = Vector3(0, 0.47, 0.2 * ParkProps.DOGS[_toss.dog.who][3] + 0.32) * s
				_toss.ball = what
		2:
			var back := at(p, "dogs", [20.2, 8.4])
			if _run(p, _toss.dog.n, back, 3.6, dt) or _toss.t > 9.0:
				ball.queue_free()
				var n := num("fetched")
				put("fetched", n + 1)
				_toss.dog.wait = 2.0
				_toss = {}
				people(p)
				Sound.play("thump", -8.0)
				g.bark(BROUGHT[mini(n, BROUGHT.size() - 1)] if n < BROUGHT.size() else AGAIN[n % AGAIN.size()])
				if n + 1 >= 8: _done(g, "fetch")


const BROUGHT := ["He brought it back. I throw it away, and he brings it back. That's the most loyal thing I've ever seen.", "That's not the ball. That's a slipper. It's a left. So somebody's hopping.", "That's a tree. That's most of a tree.",
	"It's a hubcap. There's a car out there going \"tink, tink, tink\".", "It's a gnome. He's looking up. They've got the dogs working on it, too.", "It's a sandwich. It's still wrapped. It's got a receipt. I'm going to have to find a man named Phil.",
	"A traffic cone. So somebody, somewhere, has just driven into a hole.", "It's a sign. \"KEEP DOGS ON LEASHES.\" He carried it in his mouth. He's making a point."]
const AGAIN := ["It's the ball. It's the ACTUAL ball. My face is doing something. I think it's a smile.", "That's the other slipper. Somebody's floor is very cold right now.", "He dropped it on my foot. He looked at it. He looked at me. It's a contract.", "I threw it. He sat down. He watched me go and get it. ...GOOD boy."]
const DOG_SAYS := {"Biscuit": ["He leaned on me. His whole weight. It's like being believed.", "He's got one ear up. He's receiving."], "Judge": ["He looked at me for nine seconds. I confessed to something I didn't do.", "He's ruled in my favor. I can tell. He lay down."],
	"Two": ["He's a long dog. The front of him's here. The back of him's still arriving.", "I scratched the middle of him. It took a while for the news to get to the tail."], "Meringue": ["She's nine pounds. She's in charge of everybody here. She KNOWS it.", "She let me. For one second. I'm going to be thinking about that all day."]}


static func _run(p: Place, n: Node3D, to: Vector3, pace: float, dt: float) -> bool:
	var d := (to - n.position) * Vector3(1, 0, 1)
	if d.length() < 0.35:
		n.position.y = 0.0
		return true
	var step := d.normalized() * minf(d.length(), pace * dt)
	if pace < 3.0 and p.hits(n.position + step + d.normalized() * 0.3, 0.12): return true
	n.position += step
	n.position.y = absf(sin(_t * (5.0 + pace * 1.6))) * 0.035 * pace
	n.rotation.y = lerp_angle(n.rotation.y, atan2(d.x, d.z), 1.0 - exp(-dt * 10.0))
	return false


static func _throw(g: Game) -> void:
	if not _awake(g):
		g.bark(["There's nobody to throw it to. I threw it. I went and got it. I was very good about it.", "They've all gone home. It's just me, and a box of balls, and a hydrant full of gossip."][num("n_pk_balls") % 2])
		return
	if not _toss.is_empty():
		g.bark("Wait. WAIT. He's bringing something.")
		return
	var p := g.place
	var to := at(p, "dogs", [YARD.position.x + 1.0 + randf() * 11.0, YARD.position.y + 1.0 + randf() * 11.0])
	for i in 12:
		if not p.hits(to, 0.4): break
		to = at(p, "dogs", [YARD.position.x + 1.0 + randf() * 11.0, YARD.position.y + 1.0 + randf() * 11.0])
	var ball := Kit.prop("pk_thing", {"k": "ball"})
	p.add_child(ball)
	p.get_meta("pk_own", []).append(ball)
	ball.position = g.norb.position + Vector3(0, 1.2, 0)
	g.norb.face_to(to)
	Sound.play("whoosh", -8.0)
	_toss = {"t": 0.0, "part": 0, "ball": ball, "from": g.norb.position, "to": to, "dog": _dogs[[0, 2, 3][num("fetched") % 3]]}


# ---------------------------------------------------------------- stones on the water

static func _ripple() -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(0.85, 0.93, 0.94, 0.9)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.render_priority = 110 # after the outlines, or it's gone as soon as it starts to fade
	return m


static func _skip(g: Game) -> void:
	if not _skim.is_empty():
		g.bark("Wait. It's still going.")
		return
	var n := num("threw")
	put("threw", n + 1)
	Sound.play("whoosh", -10.0)
	var stone := Kit.prop("pk_stones")
	stone.scale = Vector3.ONE * 0.45
	g.place.add_child(stone)
	var from := g.norb.position + Vector3(0, 0.7, 0)
	var hops := randi_range(1, 3 + mini(n / 2, 6)) # it's practice that does it
	g.norb.face_to(from + Vector3(0.5, 0, -1))
	_skim = {"t": 0.0, "n": hops, "at": 0, "stone": stone, "from": from, "way": Vector3(0.42, 0, -0.9).normalized()}


static func _skimming(g: Game, dt: float) -> void:
	for i in _rings.size():
		var r: Node3D = _rings[i]
		if not r.visible: continue
		r.scale += Vector3(1, 0, 1) * dt * 1.6
		r.transparency = clampf((r.scale.x - 1.0) / 1.6, 0.0, 1.0)
		if r.scale.x > 2.6: r.visible = false
	if _skim.is_empty(): return
	_skim.t += dt
	var k: int = _skim.at
	var y := 0.05
	var one := 0.42 - k * 0.022 # each hop's quicker and shorter than the last
	var gone := 1.7 + k * 1.05 - k * k * 0.035
	var f: float = minf(_skim.t / one, 1.0)
	var a: float = 0.0 if k == 0 else gone - 1.0
	var s: Node3D = _skim.stone
	s.position = _skim.from + _skim.way * lerpf(a, gone, f)
	s.position.y = lerpf(0.7, y, f) if k == 0 else y + sin(f * PI) * maxf(0.08, 0.42 - k * 0.04)
	s.rotation.y += dt * 14.0
	if f < 1.0: return
	var r: Node3D = _rings[k % _rings.size()]
	r.position = Vector3(s.position.x, 0.03, s.position.z)
	r.scale = Vector3.ONE
	r.transparency = 0.0
	r.visible = true
	_skim.t = 0.0
	_skim.at = k + 1
	Sound.play("splash", -14.0 if k < _skim.n else -6.0, 1.7 - k * 0.05)
	if k < _skim.n: return
	s.queue_free()
	var n: int = _skim.n
	_skim = {}
	var best := num("best")
	put("best", maxi(best, n))
	if n >= 5: _done(g, "skip")
	if n > best and best > 0: g.bark("%s. That's my best. Nobody saw. The DUCK saw." % NUMBERS[mini(n, 9)])
	else: g.bark(["One. That's not skipping. That's DROWNING it.", "Two. It's all in the wrist. I need to find out which part's the wrist.", "Three. It's got the idea.", "Four. The water said \"plip, plip, plip, plip\". I'm quoting.", "Five! That's a stone with ambition.", "Six. It didn't want to come down.", "SEVEN. Tell the Navy.", "EIGHT. I've broken physics. It had it coming.", "NINE. I'm going to retire. I'm going to retire right here."][clampi(n, 1, 9) - 1])


const NUMBERS := ["None", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"]


# ---------------------------------------------------------------- the rides

## He's on something for a few seconds. f says where he is after that long.
static func _ride(g: Game, id: String, secs: float, f: Callable, line: String) -> void:
	var n := g.norb
	var was := n.position
	g.lock()
	n.speed = 0.0
	if g.robot:
		for i in 5: f.call(secs * i / 4.0)
	else:
		var t := 0.0
		while t < secs and is_instance_valid(n) and g.norb == n:
			await g.get_tree().process_frame
			if g.get_tree().paused: continue
			t += g.get_process_delta_time()
			f.call(t)
	g.loose()
	if not is_instance_valid(n) or g.norb != n: return
	n.pose = "stand"
	n.position = g.place.nearest_free(was)
	n.rotation.x = 0.0
	n.rotation.z = 0.0
	G.nerve = maxf(0.0, G.nerve - 0.25)
	sub("rode")[id] = 1
	if line != "": g.bark(line)
	if sub("rode").size() >= 4: _done(g, "rides")


static func _swing(g: Game, n: int) -> void:
	var p := g.place
	var top := at(p, "small", [SWINGS.x - 0.9, SWINGS.y], 2.5)
	var seat: Node3D = _seats[0]
	var last := [0]
	var f := func(t: float) -> void:
		var far := minf(t * 0.16, 0.95) * clampf((9.0 - t) / 1.6, 0.0, 1.0)
		var a := sin(t * 2.25) * far
		seat.rotation.x = a
		g.norb.pose = "sit"
		g.norb.turn(0.0, true)
		g.norb.rotation.x = a
		g.norb.position = top + Vector3(0, -1.95 * cos(a), -1.95 * sin(a)) + Vector3(0, -0.46, 0).rotated(Vector3.RIGHT, a)
		if int(t * 2.25 / PI) != last[0]:
			last[0] = int(t * 2.25 / PI)
			Sound.play("creak", -20.0 + far * 6.0, 1.3)
	await _ride(g, "swing", 9.0, f, ["Higher than last time. I could see my house. I could see myself not being in it.", "There's a part at the top where you don't weigh anything. They keep that quiet.", "I didn't jump off. I've got nothing to prove. ...I thought about it."][n % 3])


static func _slide(g: Game, n: int) -> void:
	var c := at(g.place, "small", [SLIDE.x, SLIDE.y])
	var f := func(t: float) -> void:
		g.norb.turn(PI / 2, true)
		if t < 1.5:
			g.norb.pose = "stand"
			g.norb.speed = 1.2
			g.norb.position = c + Vector3(-1.0, 0, 0).lerp(Vector3(0.1, 1.88, 0), t / 1.5)
		else:
			g.norb.speed = 0.0
			g.norb.pose = "sit"
			var k := clampf((t - 1.8) / 1.4, 0.0, 1.0)
			k = k * k
			g.norb.position = c + Vector3(0.5 + k * 3.5, lerpf(1.46, -0.2, k) - sin(k * 8.0 * 0.8) * 0.05, 0)
	Sound.play("steps", -14.0)
	await _ride(g, "slide", 3.5, f, ["WHEEE. ...I said \"hm\". If anybody asks. I said \"hm\".", "It's the same slide every time. It's a different me.", "Up the ladder. Down the slide. It's got a beginning, a middle and an end. Nothing else does."][n % 3])


static func _spin(g: Game, n: int) -> void:
	var c := _plate.position
	var turned := [0.0, 0.0]
	Sound.play("whir", -14.0)
	var f := func(t: float) -> void:
		var dt: float = t - turned[1]
		turned[1] = t
		turned[0] += dt * sin(clampf(t / 6.0, 0.0, 1.0) * PI) * 5.5
		_plate.rotation.y = turned[0]
		var a: float = turned[0] + PI / 2
		g.norb.pose = "stand"
		g.norb.position = c + Vector3(sin(a) * 0.72, 0.24, cos(a) * 0.72)
		g.norb.turn(a + PI, true)
	await _ride(g, "round", 6.0, f, ["I've stopped. The PARK hasn't stopped.", "It goes around, and around, and around. I came back to where I started. That's what the Earth does.", "I had an idea in the middle of that. It flew off."][n % 3])


static func _rock(g: Game, n: int) -> void:
	var c := _duck.position
	var f := func(t: float) -> void:
		var a := sin(t * 5.0) * 0.3 * clampf(t, 0.0, 1.0) * clampf((5.0 - t) / 1.2, 0.0, 1.0)
		_duck.rotation.x = a
		g.norb.pose = "sit"
		g.norb.turn(0.0, true)
		g.norb.rotation.x = a
		g.norb.position = c + Vector3(0, -0.06, -0.12).rotated(Vector3.RIGHT, a)
	await _ride(g, "duck", 5.0, f, ["I've named him Admiral. We went to sea.", "He doesn't go anywhere. He goes there with such enthusiasm.", "Four stars. She's right. I'm not saying what the fifth one's for."][n % 3])


const SITS := {
	"dogs": [["Norb", "They run around in a circle, and then they lie down, and nobody asks them what it was for."], ["Norb", "I don't have a dog. I've come to the dog park. That's allowed. I checked the sign."], ["Norb", "Somebody's put their chin on my foot. I can't get up now. That's the law."]],
	"glade": [["Norb", "There's a hole in the trees, right over it. It's all sky. It's like having a window put in."], ["Norb", "I've looked up my whole life, for them. I never looked up for nothing. It's very good."], ["Norb", "A cloud went past. It was shaped like a cloud. Not everything's a sign."]],
	"big": [["Norb", "There's a breeze. There's a pond. There's a teapot the size of a bank."], ["Norb", "I came out here to investigate something. ...It'll come to me."], ["Norb", "A lady sat down at the other end. She said it was nice out. I said it was. That was the whole conversation. I'd give it a nine."]],
	"small": [["Norb", "I used to come here when I was small. The bench was bigger."], ["Norb", "If you sit still long enough, a duck looks at you. Then he looks away. He's shy. I know how he feels."], ["Norb", "I can hear kids, and a tree, and nobody's asking me anything."]],
	"rest": [["Norb", "It's quiet. It's not the kind I mind."], ["Norb", "I read them all. Every one of them was somebody's favorite somebody."], ["Norb", "I'm going to call my mother. She's upstairs from me. I'll still call."]],
	"plot": [["Norb", "You can hear it growing. You can. It goes... it's more of a feeling."], ["Norb", "Everybody here's got a hat on, and nobody's said a WORD about mine."], ["Norb", "A bee landed on my knee. She took a look around. She had the wrong flower. Nobody made it awkward."]],
	"falls": [["Norb", "Four feet of water. It never gets tired of falling over. I find that very encouraging."], ["Norb", "There's a little rainbow. It's about nine inches. It's in proportion."], ["Norb", "I had a whole theory when I sat down. The water's washed most of it off."]]}
const AT_NIGHT := {"dogs": "It's empty. There's one ball, in the middle. It wasn't in the middle a minute ago.", "glade": "Some of them are stars, and some of them are bugs, and none of them want anything. I could stay here all night.", "big": "The teapot's got its lights on. It's looking for somebody. I waved. In case.", "small": "One of the swings is going. There's no wind. There's nobody there. ...Evening.", "rest": "You'd think I'd be scared. I'm not. Everybody here's already been through the worst of it.", "plot": "Something's singing to the zucchini. It's got a very nice voice. I'm not going to look.", "falls": "They've turned it off. You can hear it not being there."}


static func _sit(g: Game, which: String, bench: Vector3, turn: float, n: int) -> void:
	var was := g.norb.position
	g.lock()
	g.norb.position = bench + Vector3(sin(turn), 0, cos(turn)) * 0.08
	g.norb.turn(turn, true)
	g.norb.pose = "lie" if which == "glade" else "sit"
	G.nerve = 0.0
	Sound.play("creak", -14.0)
	g.loose()
	if which == "glade" or not await KnBench.join(g, bench, turn): await g.talk([["Norb", AT_NIGHT[which]] if (g.hour > 21.0 or g.hour < 5.5) and n % 2 == 0 else SITS[which][n % 3]])
	if not is_instance_valid(g.norb): return
	Traits.learn("sit", 2.0)
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(was)


# ---------------------------------------------------------------- what he can do

static func verb(id: String) -> String:
	match id:
		"pk_stones": return "Skip a stone"
		"pk_balls": return "Throw a ball"
		"pk_swing": return "Have a swing"
		"pk_slide": return "Go down the slide"
		"pk_round": return "Take a spin"
		"pk_bigduck": return "Ride the duck"
		"pk_end0", "pk_end1": return "Follow the string"
		"pk_end2": return "Wind it in"
		"pk_honest": return "Look at the vegetables"
		"pk_book": return "Sign the book"
		"tp_tube": return "Have a cup of tea" if num("tea") else "Speak into the tube"
		"tp_stir": return "Give it a stir"
		"pk_nine": return ["Plant something", "Water it", "See how it's doing", "Pick it"][_state()]
	if id.begins_with("pk_ivy"): return "Read it" if sub("ivy").has(id.right(1)) else "Clear the ivy"
	if id.begins_with("pk_dog_"): return "Say hello"
	if id == "pk_sit_glade": return "Lie down for a minute"
	if id.begins_with("pk_sit_"): return "Sit down for a minute"
	return ""


static func _state() -> int: return 0 if box().get("seed", "") == "" else 1 if not box().has("wet") else 3 if grown() >= 3 else 2


static func hello(s: Story, who: String) -> bool:
	if not ParkWords.TALKS.has(who): return false
	await _chat(s.g, who)
	return true


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if not g.place.has_meta("parks"): return false
	if not id.begins_with("pk_") and id not in ["tp_tube", "tp_plaque", "tp_watch", "tp_party", "tp_cups", "tp_sugar", "tp_rack", "tp_stir"]: return false
	var n := num("n_" + id)
	put("n_" + id, n + 1)
	match id:
		"tp_tube": await ParkTea.tube(s, n)
		"pk_stones": _skip(g)
		"pk_balls": _throw(g)
		"pk_swing": await _swing(g, n)
		"pk_slide": await _slide(g, n)
		"pk_round": await _spin(g, n)
		"pk_bigduck": await _rock(g, n)
		"pk_end0": g.bark(["It's a yo-yo. It goes up as far as the third branch. It's been DOWN since about 1985. It's just resting.", "I gave it a tug. The tree tugged back."][n % 2])
		"pk_end1": g.bark(["It's a stake, and a bowl that says \"REX\". The leash goes all the way up. Either Rex could climb, or somebody was waving.", "There's water in the bowl. It's fresh. Somebody's still hoping."][n % 2])
		"pk_end2": await _wind(g)
		"pk_nine": await _garden(g)
		"pk_honest": g.bark("It's a table, and a box, and nobody watching. \"TAKE WHAT YOU NEED. PAY WHAT YOU LIKE.\" It's never been robbed. Not once. I've checked the numbers." if num("picked") == 0 else ["Mine are all gone. Somebody's EATING those.", "Somebody's left a note. \"NICE TURNIP.\" It could be about anybody's. ...It's about mine."][n % 2])
		"pk_ribbons": g.bark(["\"BIGGEST IN SHOW.\" There isn't a show. There's a fence, and two people who won't look at each other.", "Plot seven's got three. Plot eight's got three. There's a gap between them the size of an inch."][n % 2] if num("picked") == 0 else "%s of those are plot nine's. That's me. I'm in the root business." % ["None", "One", "Two", "Three"][mini(num("picked"), 3)])
		"pk_book":
			g.bark(["\"N. PLUNKETT. CAME TO SEE IF IT WAS REAL. IT'S SMALLER THAN THAT.\" ...That's too harsh. I've put a smiley face.", "\"N.P. SECOND VISIT. IT'S GROWING ON ME. IT ISN'T GROWING.\"", "There's a lady who signs every Sunday. It just says \"STILL GOING.\" I don't know if she means HER or the water.", "\"THE HOLBROOKS, OF IDAHO. WE HAVE SEEN IT NOW.\" ...That's the whole review."][n % 4])
			_done(g, "book")
		_:
			if id.begins_with("pk_ivy"): await _clear(g, int(id.right(1)))
			elif id.begins_with("pk_dog_"): _pat(g, id.trim_prefix("pk_dog_"), n)
			elif id.begins_with("pk_sit_"):
				var q: Dictionary = g.place.things[id]
				await _sit(g, id.trim_prefix("pk_sit_"), q.at, q.node.rotation.y, n)
			elif UpPlaces.says.has(id):
				var l: Array = UpPlaces.says[id]
				g.bark(l[n % l.size()])
			else: s.look(id)
	return true


static func _pat(g: Game, who: String, n: int) -> void:
	for d: Dictionary in _dogs: if d.who == who: d.wait = 3.0
	Sound.play("squeak", -16.0, 0.7)
	G.nerve = maxf(0.0, G.nerve - 0.2)
	g.bark("%s. %s" % [who, DOG_SAYS[who][0]] if n == 0 else DOG_SAYS[who][n % 2])


static func _chat(g: Game, who: String) -> void:
	var n := num("w_" + who)
	var p: Person = g.place.folk[who]
	p.speed = 0.0
	if ParkWords.OUT[who].get("pose", "") != "sit": p.face_to(g.norb.position)
	G.nerve = maxf(0.0, G.nerve - 0.02 * Traits.people())
	Traits.learn("talk", 1.5)
	var l: Array = ParkWords.TALKS[who]
	if who == "Groundskeeper" and sub("ivy").size() >= IVY.size() and num("thanks") == 0:
		put("thanks", 1)
		await g.talk([["Groundskeeper", "Somebody's been around the edges. All five."], ["Norb", "I had some time."], ["Groundskeeper", "Thirty years I've been saying I'd get to that."], ["Groundskeeper", "They'd want me to say thank you. So. That's from them."], ["Norb", "...Tell them any time."]])
	elif who == "Man In A Long Coat" and n >= l.size(): await _black(g, n - l.size())
	else:
		put("w_" + who, n + 1)
		await g.talk(l[n if n < l.size() else l.size() - 1 if n % 2 else 0 if l.size() < 4 else l.size() - 2])
	if _walks.has(who):
		_walks[who].wait = 2.0
		_walks[who].path = PackedVector3Array()
	_hush = 8.0


static func _black(g: Game, n: int) -> void:
	put("w_Man In A Long Coat", num("w_Man In A Long Coat") + 1)
	if G.seconds < float(box().get("black", 0.0)):
		await g.talk([["Man In A Long Coat", "Not now. That bush moved."]] if n % 2 else [["Man In A Long Coat", "Pace yourself. I've seen men twice your size. They can FEEL their teeth."]])
		return
	put("black", G.seconds + 300.0)
	Sound.play("fizz")
	G.fizz = 1.0
	await g.talk([["Man In A Long Coat", "First one's free."], ["Norb", "...This is just a thermos."], ["Man In A Long Coat", "That's right, officer. It's just a thermos."], ["Norb", "I can see through time."]] if n == 0 else [["Man In A Long Coat", "Same again?"], ["Norb", "I don't know what you're TALKING about. ...Yes."]])


## The third string. It's his.
static func _wind(g: Game) -> void:
	if num("kite"): return
	await g.talk([["Norb", "It's a soup can. The string's wound around it. There's SOCKS tied all the way along, so the birds can see it."], ["Norb", "That's a Plunkett knot. It's the only knot I know. I invented it. I was seven."], ["Norb", "...Oh."]])
	Sound.play("whir", -12.0)
	put("kite", 1)
	_done(g, "kite")
	await g.talk([["Norb", "It came right down. First pull. It's got a saucer on it. In crayon."], ["Norb", "\"DEAR UP THERE. DO YOU HAVE HATS. LOVE, NORBERT.\""], ["Norb", "There's something on the back. That's not my writing. That's MOM's."],
		["Norb", "\"IT'S STUCK, SWEETHEART. I CLIMBED UP, AND I CAN'T BUDGE IT EITHER. THE VIEW'S WONDERFUL. YES, WE HAVE HATS. COME HOME FOR SUPPER.\""], ["Norb", "..."], ["Norb", "She never said."]])
	people(g.place)
	Sound.play("flutter")
	await g.talk([["Norb", "Go ahead. Up you go. The mail's late."]])
	G.save()


static func _clear(g: Game, i: int) -> void:
	var l: Array = ParkWords.FORGOTTEN[i][2]
	if sub("ivy").has(str(i)):
		g.bark(l[0][1])
		return
	sub("ivy")[str(i)] = 1
	Sound.play("rustle")
	people(g.place)
	await g.talk(([["Norb", "It's all ivy. There's a stone in there somewhere. Excuse me. I'm just going to... there."]] if sub("ivy").size() == 1 else []) + l)
	if sub("ivy").size() >= IVY.size():
		_done(g, "ivy")
		g.bark("That's all five. They look like they've had their HAIR cut.")
	G.save()


const SEEDS := ["turnip", "sunflower", "pumpkin", "beans"]
const PICKED := {"turnip": ["It's a turnip. I MADE that. It's got a face. It's got my UNCLE's face.", "Turnips. It's a very humble vegetable. It's got plenty to be humble about."], "sunflower": ["It's taller than me. It's looking at me like I'm the sun.", "I had to say goodbye to it. It nodded. It was the wind. It nodded."],
	"pumpkin": ["I can't lift it. I grew something I can't lift. That's what being a parent's like.", "It's round. It's orange. It showed up when it said it would. I wish I had more friends like that."], "beans": ["Beans! There's a whole UPSTAIRS of them.", "They've climbed all the way to the top. There's no giant. I checked. There's never any giant."]}


static func _garden(g: Game) -> void:
	match _state():
		0:
			g.lock()
			await g.say("Norb", "Plot nine. It's nobody's. It's all dirt. It's full of potential. What goes in?" if num("picked") == 0 else "Same again? Or something with more ambition?")
			var i := await g.ask(["Turnips", "Sunflowers", "Pumpkins", "Beans", "Not now"])
			g.hush()
			g.loose()
			if i >= SEEDS.size(): return
			put("seed", SEEDS[i])
			Sound.play("rustle")
			g.bark("I've put them in. I've patted it. I've said something encouraging. It wants water.")
		1:
			put("wet", G.seconds)
			Sound.play("splash", -8.0, 1.3)
			g.bark("There. That's all you do. You do your part, and then you go AWAY, and it does the rest in the dark. That's my whole philosophy.")
		2: g.bark([["Nothing yet. It's thinking.", "It's all going on underneath. Like plumbing."], ["There's a green part! There's a GREEN PART!", "Two leaves. It's waving."], ["It's got ideas now. Not long.", "Don't rush it. Nobody ever grew because somebody STARED at them. Ask my mother."]][mini(grown(), 2)][num("n_pk_nine") % 2])
		3:
			var k: String = box().seed
			var n := num("picked")
			put("picked", n + 1)
			put("seed", "")
			box().erase("wet")
			Sound.play("pop")
			_done(g, "crop")
			_nine(g.place)
			_ribbons(g.place)
			await g.talk([["Norb", PICKED[k][n % 2]]] + ([["Norb", "I'll put it on the table, with the others. Somebody'll want it."]] if n == 0 else []))
			Purse.earn(g, 4, "The honest box, by the vegetables. Somebody was honest.")
	_nine(g.place)
	G.save()


## Goes to everything there is and uses it, talks to everybody till they've run out, and does each small thing.
static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: in the parks, " + t)
	var hour := g.hour
	box().clear()
	for which: String in ["pk_lab", "pudding", "east", "bk_woods"]:
		if which == "pudding" and not out(): continue
		g.hour = 12.0
		G.hour = 12.0
		await g.go(which, {"pk_lab": "in", "pudding": "porch", "east": "falls", "bk_woods": "in"}[which])
		var p := g.place
		var from: Vector3 = g.norb.position
		var seen := {}
		for h: float in [12.0, 18.2, 22.5]:
			G.hour = h
			g.hour = h
			people(p)
			for id: String in p.things.keys():
				if not (id.begins_with("pk_") or id.begins_with("tp_") or id.begins_with("@") and ParkWords.OUT.has(id.substr(1))) or seen.has(id): continue
				seen[id] = 1
				var q := p.path(from, p.things[id].at)
				if q.is_empty() or q[-1].distance_to(p.things[id].at * Vector3(1, 0, 1)) > float(p.things[id].reach) + 0.35: bad.call("can't get to %s in %s" % [id, which])
			for who: String in ParkWords.OUT:
				var o: Dictionary = ParkWords.OUT[who]
				if not has_(p, o.in): continue
				if up(who, h) != p.folk.has(who): bad.call("%s is out at the wrong time" % who)
				for i in o.get("goes", []).size():
					var to := at(p, o.in, o.goes[i])
					if p.nearest_free(to).distance_to(to) > 0.9 or p.path(from, to).is_empty(): bad.call("%s would walk into something at %d" % [who, i])
				if p.folk.has(who): for i in ParkWords.TALKS[who].size() + 2:
					put("black", 0.0)
					await s.use("@" + who)
			for i in 200: tick(g, 0.05)
			if h > 20.0: for w: String in p.get_meta("parks"): await s.use("pk_sit_" + w)
		if which == "east":
			for i in 4: for id: String in ["pk_book", "pk_easel"]: await s.use(id)
			continue
		if which == "bk_woods": for i in 3: for id: String in ["pk_ring", "pk_spoons"]: await s.use(id)
		if which != "pk_lab": continue
		G.hour = 12.0
		g.hour = 12.0
		people(p)
		for i in 3: for id: String in p.things.keys():
			if (id.begins_with("pk_") or id.begins_with("tp_")) and id not in ["tp_tube", "pk_nine", "pk_end2", "pk_balls", "pk_stones"] and not id.begins_with("pk_ivy"): await s.use(id)
		if sub("rode").size() < 4: bad.call("he can't get on all four rides")
		for i in 9:
			g.norb.position = p.nearest_free(at(p, "dogs", [20.4, 8.6]))
			await s.use("pk_balls")
			for k in 900: if not _toss.is_empty(): tick(g, 0.05)
		if num("fetched") < 9: bad.call("the dogs brought back %d" % num("fetched"))
		for i in 60:
			g.norb.position = p.nearest_free(at(p, "big", [30.6, 26.2]))
			await s.use("pk_stones")
			for k in 300: if not _skim.is_empty(): tick(g, 0.05)
		if num("best") < 5: bad.call("he can't skip a stone")
		for i in IVY.size(): await s.use("pk_ivy%d" % i)
		await s.use("pk_ivy0")
		await s.use("@Groundskeeper")
		if num("thanks") != 1: bad.call("nobody noticed the ivy")
		for i in SEEDS.size():
			put("seed", SEEDS[i])
			await s.use("pk_nine")
			if _state() != 2: bad.call("it won't be watered")
			await s.use("pk_nine")
			box().wet = G.seconds - 1000.0
			_nine(p)
			if verb("pk_nine") != "Pick it": bad.call("it never comes up")
			await s.use("pk_nine")
		await s.use("pk_nine")
		await s.use("pk_end2")
		if not _kite.visible or p.things.has("pk_end2"): bad.call("it's still in the tree")
		for i in 2: await s.use("tp_tube")
		if not num("tea"): await ParkTea.let_in(s)
		for i in 5:
			put("due", 0.0)
			await s.use("tp_tube")
		await s.use("tp_tube")
		G.extra["parks"] = JSON.parse_string(JSON.stringify(box())) # put down for the night, and picked up again
		var again: Place = Places.make("pk_lab")
		people(again)
		if again.things.has("pk_end2") or again.things.pk_ivy0.as.moss or again.things.pk_balls.as.n != 8: bad.call("it's all been put back after a save")
		again.free()
		_in = null
	if not medal("pk_all"): bad.call("that's only %d of the small things" % did())
	g.hour = hour
	G.hour = hour
	print("THE PARKS all right")

class_name Place
extends Node3D
## A map: ground, buildings, props, people, what blocks the way and what can be seen.
## One tile is one metre. Walls stand on the edges between tiles.

const TALL := 2.6
const CUT := 0.32
const SHUT := 14 # a room he has never seen into, in a house with its roof off
const UNSEEN := 66 # of 255: the ground round the far side of a building, and past what he can make out

var key := ""
var w := 40
var d := 40
var x0 := 0 # where its north west corner is
var z0 := 0
var sky := true # false aboard ships and underground
var tint := Color("8fa0c8") # the light that is always there
var glow := 0.35 # how strong it is
var tune := "" # music
var snow := false # under a foot of it
var _white: ImageTexture # where it lies: everywhere there is no roof
var rooms: Array[Dictionary] = []
var hums: Array[Node3D] = [] # what makes a noise by itself, see earshot.gd
var room_at := PackedInt32Array()
var edges := {} # Vector3i(x, z, dir): dir 0 lies along x on the north side of the tile, 1 along z on its west side
var houses := {}
var blocks := {} # tile -> [Rect2]
var _held := {} # and the other way about: a node's id -> the tiles it's in
var things := {} # id -> Dictionary(node, at, name, reach, look)
var fresh: Array[String] = [] # which of them have only just been put there. Game looks at them and empties it
var folk := {} # name -> Person
var seats: Array = [] # benches and booths, for when he's tired (needs.gd)
var spots := {} # name -> Vector3
var doors: Array[Dictionary] = []
var pens: Array[Dictionary] = [] # somewhere shut up with nobody meant to be in it: {"in": Rect2, "out": where they're put down instead, "shut": bool}
var grid := AStarGrid2D.new()
var inside := -2
var inside_house := ""

var _ground_c := PackedColorArray()
const OPEN := 29 # water (19) that doesn't freeze over in the winter
var _ground_p := PackedByteArray()
var _seen_now := PackedByteArray()
var _seen_ever := PackedByteArray()
var _all := true # he's only just got here
var _img: PackedByteArray
var _old: PackedByteArray
var _tex: Array[ImageTexture] = []
var _flip := 0
var _ray := 0
var _mix := 1.0
var _trees: Array[Node3D] = []
var _still: Node3D # props that never move, by the hundred
var _outdoors: Array = [] # shop signs, which go when their house is opened up
var _writing: Array = [] # words and paper out of doors, which don't go dark by themselves
var _hushed := false
var _indoors: Array = [] # props under a roof, hidden until their spot has been seen
var _tufts: Array = [] # by the piece of ground, so that only what's in sight is drawn


## `x` and `z` are where the north west corner is. The town goes on past nought, to the west and north of where it began.
func size_up(name_: String, ww: int, dd: int, c: Color, pat: int, x := 0, z := 0) -> void:
	key = name_
	name = name_
	w = ww
	d = dd
	x0 = x
	z0 = z
	room_at.resize(w * d)
	room_at.fill(-1)
	_ground_c.resize(w * d)
	_ground_c.fill(c)
	_ground_p.resize(w * d)
	_ground_p.fill(pat)
	_still = Node3D.new()
	add_child(_still)


func ground(x: int, z: int, ww: int, dd: int, c: Color, pat: int) -> void:
	for j in range(maxi(z, z0), mini(z + dd, z0 + d)):
		for i in range(maxi(x, x0), mini(x + ww, x0 + w)):
			_ground_c[tile(i, j)] = c
			_ground_p[tile(i, j)] = pat


# ---------------------------------------------------------------- buildings

func house(id: String, x: int, z: int, ww: int, dd: int, o := {}) -> void:
	houses[id] = {"rect": Rect2i(x, z, ww, dd), "o": o, "lines": [], "roof": null}


func room(house_: String, name_: String, x: int, z: int, ww: int, dd: int, floor_c: Color, floor_p: int, wall_c: Color, wall_p := 0) -> void:
	var n := rooms.size()
	rooms.append({"name": name_, "house": house_, "rect": Rect2i(x, z, ww, dd), "wall": wall_c, "wall_p": wall_p})
	ground(x, z, ww, dd, floor_c, floor_p)
	for j in range(z, z + dd):
		for i in range(x, x + ww):
			room_at[tile(i, j)] = n
	for i in range(x, x + ww):
		_edge(i, z, 0, house_)
		_edge(i, z + dd, 0, house_)
	for j in range(z, z + dd):
		_edge(x, j, 1, house_)
		_edge(x + ww, j, 1, house_)


func _edge(x: int, z: int, dir: int, house_: String) -> void:
	var k := Vector3i(x, z, dir)
	if not edges.has(k):
		edges[k] = {"kind": "wall", "house": house_}


func door(x: int, z: int, dir: int, o := {}) -> void:
	var k := Vector3i(x, z, dir)
	assert(edges.has(k), "no wall for a door at %s in %s" % [k, key])
	edges[k]["kind"] = "door"
	var leaf := Node3D.new()
	leaf.position = Vector3(x, 0, z)
	leaf.rotation.y = 0.0 if dir == 0 else -PI / 2
	add_child(leaf)
	var m := Kit.Mesher.new()
	var c := Color(o.get("c", "7a5638"))
	if o.get("style", "") == "ship":
		m.soft(Vector3(0.5, 1.05, 0), Vector3(0.96, 2.08, 0.09), 0.04, Color(o.get("c", "b8b0cc")))
		m.box(Vector3(0.5, 1.05, 0), Vector3(0.04, 1.9, 0.11), Color("5a4a6a"))
		m.ball(Vector3(0.8, 1.1, 0), Vector3(0.05, 0.05, 0.07), Color("8affc8"), 0, 1.5)
	else:
		m.box(Vector3(0.5, 1.03, 0), Vector3(0.94, 2.06, 0.06), c, 1)
		for y: float in [0.55, 1.5]:
			m.box(Vector3(0.5, y, 0), Vector3(0.66, 0.7, 0.08), c.lightened(0.07), 1)
		m.ball(Vector3(0.86, 1.0, 0), Vector3(0.04, 0.04, 0.07), Color("d0a848"))
	var mesh := Kit.show(m.done())
	leaf.add_child(mesh)
	var dd := {"edge": k, "leaf": leaf, "open": 0.0, "lock": o.get("lock", ""), "id": o.get("id", ""), "style": o.get("style", ""), "at": Vector3(x + (0.5 if dir == 0 else 0.0), 0, z + (0.5 if dir == 1 else 0.0)), "house": edges[k]["house"]}
	doors.append(dd)
	if dd.id != "":
		things[dd.id] = {"node": leaf, "at": dd.at, "name": o.get("name", "Door"), "reach": 1.3, "look": o.get("look", ""), "door": dd}


func window(x: int, z: int, dir: int, n := 1) -> void:
	for i in n:
		var k := Vector3i(x + (i if dir == 0 else 0), z + (i if dir == 1 else 0), dir)
		if edges.has(k):
			edges[k]["kind"] = "window"


func gap(x: int, z: int, dir: int, n := 1) -> void:
	for i in n:
		edges.erase(Vector3i(x + (i if dir == 0 else 0), z + (i if dir == 1 else 0), dir))


func unlock(id: String) -> void:
	for dd in doors:
		if dd.id == id and dd.lock != "":
			dd.lock = ""
			_mark_paths(Rect2i(dd.edge.x - 1, dd.edge.y - 1, 3, 3))


func lock(id: String, why: String) -> void:
	for dd in doors:
		if dd.id == id:
			dd.lock = why
			_mark_paths(Rect2i(dd.edge.x - 1, dd.edge.y - 1, 3, 3))


# ---------------------------------------------------------------- props and people

## Puts a prop down. Options: id, name, look (makes it something to use), y, free (does not block), s (size).
## As thin as a poster, and nobody walks through them all the same.
const BARS := ["cellbars", "chainlink", "picket"]


func put(kind: String, x: float, z: float, turn := 0.0, o := {}, use := {}) -> Node3D:
	if kind in ["tree", "pine"] and not use.has("id"): # two on one spot look like a mistake
		for q: Variant in _trees:
			if is_instance_valid(q) and Vector2(q.position.x - x, q.position.z - z).length() < 1.8: return q
	var n := Kit.prop(kind, o)
	n.position = Vector3(x, use.get("y", 0.0), z)
	n.rotation.y = deg_to_rad(turn)
	if use.has("s"):
		n.scale = Vector3.ONE * float(use["s"])
	_still.add_child(n)
	if kind in ["tree", "pine"]: _trees.append(n)
	if Earshot.KINDS.has(kind) and not o.get("still", false): hums.append(n)
	if kind in Needs.SEATS: seats.append(n)
	var s: Vector3 = n.get_meta("size")
	if kind in ["poster", "picture", "clock", "notice", "nowserving", "window", "board", "cork", "phone", "curtain", "eaves", "wreath", "hp_sign", "hp_board", "hp_poster", "jd_plaque", "jd_eagle", "jd_scratch", "up_oodle", "up_marquee"] and not use.get("stands", false):
		n.set_meta("wall", true)
	if not use.get("free", false) and s.x > 0.0 and (s.z > 0.15 or kind in BARS) and use.get("y", 0.0) < 0.8:
		block(n.position, s, turn, n)
	if kind == "seats": # a row at a time
		for r in int(o.get("rows", 4)): block(n.position + Vector3(0, 0, r * 0.95).rotated(Vector3.UP, n.rotation.y), Vector3(int(o.get("n", 8)) * 0.8 - 0.3, 1.0, 0.42), turn, n)
	elif kind == "cc_rope": block(n.position + Vector3(1.5, 0, 0).rotated(Vector3.UP, n.rotation.y), Vector3(3.1, 1.0, 0.12), turn, n)
	if use.has("id"):
		add_thing(use["id"], n, use.get("name", kind.capitalize()), use.get("look", ""), use.get("reach", 0.75 + maxf(s.x, s.z) * 0.5))
		if kind in Loot.KINDS:
			things[use["id"]].kind = kind
	elif kind in Loot.KINDS and not use.get("free", false): # nothing to say about it, but it can be gone through
		var id := "x_%s_%d_%d" % [kind, int(x * 10.0), int(z * 10.0)]
		add_thing(id, n, Loot.CALLED.get(kind, kind.capitalize()), "", 0.75 + maxf(s.x, s.z) * 0.5)
		things[id].kind = kind
	if grid.region.size.x > 0 and _hangs(n): _hang_up(n) # it's all standing already
	elif sky and not _img.is_empty() and s.y > LOW and room_of(n.position) >= 0: # as tall as that, it's gone with the room, or it stands out through the roof
		_indoors.append(_indoor(n, room_of(n.position)))
		_hide_unseen(cell(n.position), 1)
	if not _parts.is_empty() and room_of(n.position + n.basis.z.normalized() * 0.3) < 0: # something new, since he got here
		_sort_part(n)
		for id: String in _round: _swap(id, true)
	return n


func add_thing(id: String, n: Node3D, name_: String, look := "", reach := 1.2) -> void:
	things[id] = {"node": n, "at": n.position, "name": name_, "reach": reach, "look": look}
	fresh.append(id)


## Whether it hangs on a wall with nothing under it: a lamp by the door, a number, a sign. When the wall's cut down it can't stay.
func _hangs(n: Node3D) -> bool:
	if n.has_meta("wall"): return true
	if not n is MeshInstance3D: return false
	var box := (n as MeshInstance3D).get_aabb()
	if n.position.y + box.position.y * n.scale.y < 0.6 or n.position.y >= 2.9 or box.size.z * n.scale.z > 0.9: return false
	var out := n.basis.z.normalized()
	var side := absf(out.x) > 0.7
	var line := n.position.x if side else n.position.z
	if absf(line - roundf(line)) > 0.26: return false
	if not edges.has(Vector3i(roundi(line), floori(n.position.z), 1) if side else Vector3i(floori(n.position.x), roundi(line), 0)): return false
	n.set_meta("wall", true)
	return true


## Which wall a thing that's been hung up since finish() goes with.
func _hang_up(n: Node3D) -> void:
	var out := n.basis.z.normalized() * 0.3
	var r := room_of(n.position + out)
	if r >= 0:
		_indoors.append(_indoor(n, r))
		if not _img.is_empty(): _hide_unseen(cell(n.position), 1)
		return
	var back := room_of(n.position - out)
	if back < 0: return
	_outdoors.append([n, rooms[back].house])
	if rooms[back].house == inside_house: n.visible = false


var _new: Array[Rect2i] = [] # where things have been put down or taken away since the paths were last worked out
var _locked := {} # the doors that were locked then: edge -> true
var _marked := false # whether they've been worked out for all of it, once

func block(at: Vector3, s: Vector3, turn := 0.0, owner_: Node = null) -> void:
	var side := absf(sin(deg_to_rad(turn))) > 0.7
	var sx := s.z if side else s.x
	var sz := s.x if side else s.z
	var r := Rect2(at.x - sx / 2, at.z - sz / 2, sx, sz)
	var over := Rect2i(floori(r.position.x), floori(r.position.y), floori(r.end.x) - floori(r.position.x) + 1, floori(r.end.y) - floori(r.position.y) + 1)
	_new.append(over)
	for j in range(floori(r.position.y), floori(r.end.y) + 1):
		for i in range(floori(r.position.x), floori(r.end.x) + 1):
			var t := Vector2i(i, j)
			if not blocks.has(t):
				blocks[t] = []
			blocks[t].append([r, owner_])
			if owner_ != null: _held.get_or_add(owner_.get_instance_id(), []).append(t)


## Takes a prop away, and whatever it blocked with it.
func remove(id: String) -> void:
	if not things.has(id):
		return
	var n: Node3D = things[id]["node"]
	things.erase(id)
	unblock(n)
	n.queue_free()


func unblock(n: Node) -> void:
	var tiles: Array = _held.get(n.get_instance_id(), []) if n != null else []
	if tiles.is_empty(): return
	_held.erase(n.get_instance_id())
	var over := Rect2i(tiles[0], Vector2i.ONE)
	for t: Vector2i in tiles:
		blocks[t] = blocks[t].filter(func(b: Array) -> bool: return not is_same(b[1], n))
		over = over.merge(Rect2i(t, Vector2i.ONE))
	if grid.region.size.x > 0: _mark_paths(over.grow(1))
	else: _new.append(over.grow(1))


var filling := false # while the people and their things are being put in, which ends with one look at where he can walk


func person(who: String, x: float, z: float, turn := 0.0, pose := "stand", name_ := "") -> Person:
	var p := Person.make(name_ if name_ != "" else who, Otherwise.look(who, Cast.look(who)))
	p.position = Vector3(x, 0, z)
	p.turn(deg_to_rad(turn), true)
	p.pose = pose
	add_child(p)
	var id := p.who
	if folk.has(id):
		drop(id)
	folk[id] = p
	things["@" + id] = {"node": p, "at": p.position, "name": id, "reach": 1.4, "look": "", "person": p}
	fresh.append("@" + id)
	return p


## Whoever has that line. Some stand in a second spot under a longer name ("Tyler, in line"): then it's the nearest one of them. If
## they're all at the other end of town, it's a voice on the telephone, and nobody.
func speaker(who: String, from: Vector3) -> Person:
	var best: Person = null
	for id: String in folk:
		if id != who and not id.begins_with(who + ", ") and not (", " in id and who.begins_with(id.get_slice(", ", 0) + " ")) or not is_instance_valid(folk[id]): continue
		if best == null or folk[id].position.distance_to(from) < best.position.distance_to(from): best = folk[id]
	return best if best and best.position.distance_to(from) < 40.0 else null


func drop(who: String) -> void:
	if folk.has(who):
		if is_instance_valid(folk[who]): folk[who].queue_free() # the built game stops dead if it's asked of somebody who's gone already
		folk.erase(who)
		things.erase("@" + who)


func corn(x: int, z: int, ww: int, dd: int, paths: Array = []) -> void:
	for j in range(z, z + dd):
		for i in range(x, x + ww):
			var clear := false
			for r: Rect2i in paths:
				if r.has_point(Vector2i(i, j)):
					clear = true
			if clear:
				continue
			put("corn", i + 0.5, j + 0.5, 0, {"n": (i * 7 + j * 3) % 5})
			block(Vector3(i + 0.5, 0, j + 0.5), Vector3(1, 1, 1))


# ---------------------------------------------------------------- making it solid

func finish() -> void:
	_make_ground()
	if sky and key != "quest": # that one's on a table
		_make_beyond()
	var walls := {} # each house's own
	for k: Vector3i in edges:
		if edges[k].kind != "dark": walls.get_or_add(edges[k].house, []).append(k)
	for id: String in houses:
		_make_house(id, walls.get(id, []))
	for k: Vector3i in edges:
		var e: Dictionary = edges[k]
		if e.kind != "door":
			var at := Vector3(k.x + 0.5, 0, k.y) if k.z == 0 else Vector3(k.x, 0, k.y + 0.5)
			block(at, Vector3(1, 1, 0.12) if k.z == 0 else Vector3(0.12, 1, 1))
	grid.region = Rect2i(x0 * 2, z0 * 2, w * 2, d * 2)
	grid.cell_size = Vector2(0.5, 0.5)
	grid.offset = Vector2(0.25, 0.25)
	grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES
	grid.update()
	_mark_paths()
	_seen_now.resize(w * d * 4)
	_seen_ever.resize(w * d * 4)
	_img.resize(w * d * 4)
	for i in 2:
		_tex.append(ImageTexture.create_from_image(Image.create_from_data(w * 2, d * 2, false, Image.FORMAT_R8, _img)))
	for n: Node3D in _still.get_children():
		var over := false
		if _hangs(n) and room_of(n.position + n.basis.z.normalized() * 0.3) < 0:
			var back := room_of(n.position - n.basis.z.normalized() * 0.3)
			if back >= 0:
				_outdoors.append([n, rooms[back].house])
		var big: Vector3 = n.get_meta("size", Vector3.ZERO)
		if sky and n.position.y >= 2.9 and not n.has_meta("wall"): # up over the door, and gone when the roof is
			for id: String in houses:
				if houses[id].roof != null and Rect2(houses[id].rect).grow(0.6).has_point(Vector2(n.position.x, n.position.z)):
					_outdoors.append([n, id])
					over = true
		if over: continue # on the roof, not in the room under it
		if sky and (big.y >= 1.7 or n.get_meta("kind", "") == "el_note") and room_of(n.position) < 0: # a stall, a tree or a lamppost by the front wall would hide who's in the rooms behind it
			for id: String in houses:
				var f := Rect2(houses[id].rect)
				if f.grow_individual(0, 0, 3, 3).has_point(Vector2(n.position.x, n.position.z)): _outdoors.append([n, id])
		var at := n.position + n.basis.z.normalized() * 0.3
		var r := room_of(at)
		if r < 0 and (key != "lint" or n.find_children("*", "Label3D", true, false).is_empty() or (n.get_meta("size", Vector3.ONE) as Vector3).x > 7.0): # no rooms down there, but writing shows in the dark
			continue
		_indoors.append(_indoor(n, r))
	if snow:
		_white = open_air()
		_tufts.clear()
		add_child(Places11.Flakes.new())
	if not _tufts.is_empty():
		var m := Kit.Mesher.new()
		Props.build("tuft", m, {})
		var tuft := m.done()
		for l: Array[Transform3D] in _tufts:
			var mi := _many(tuft, l)
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			add_child(mi)


## What _hide_unseen has to know about a thing: where it's seen from, the wall it's on, its words, and the house it's in.
func _indoor(n: Node3D, r: int) -> Array:
	var hang: Variant = null
	if n.has_meta("wall") and r >= 0:
		var side := absf(n.basis.z.normalized().x) > 0.7
		hang = [rooms[r].house, 1 if side else 0, roundi(n.position.x if side else n.position.z)]
	return [n, cell(n.position + n.basis.z.normalized() * 0.3), hang, n.find_children("*", "Label3D", true, false).map(func(l: Label3D) -> Array: return [l, l.modulate]), false, rooms[r].house if r >= 0 else ""]


## The pattern to draw a square of ground with. A road that goes north to south is 24 in place of 7, so that the snow on it gets
## tire tracks the way the cars go.
func _laid(i: int, j: int, p: int) -> int:
	if p == OPEN: return 19
	if p != 7: return p
	var across := 1
	var along := 1
	for q: int in [-1, 1]:
		var k := i + q
		while across <= 6 and k >= x0 and k < x0 + w and _ground_p[tile(k, j)] == 7:
			across += 1
			k += q
		k = j + q
		while along <= 7 and k >= z0 and k < z0 + d and _ground_p[tile(i, k)] == 7:
			along += 1
			k += q
	return 24 if across <= 6 and along > across else 7


func _make_ground() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(key)
	for cz in range(z0, z0 + d, 32):
		for cx in range(x0, x0 + w, 32):
			var m := Kit.Mesher.new()
			var tufts: Array[Transform3D] = []
			for j in range(cz, mini(cz + 32, z0 + d)):
				var i := cx
				while i < mini(cx + 32, x0 + w):
					var n := tile(i, j)
					var c := _ground_c[n]
					var p := _ground_p[n]
					var long := 1 # as far as it's all the same
					while i + long < mini(cx + 32, x0 + w) and _ground_p[n + long] == p and _ground_c[n + long] == c: long += 1
					if c.a > 0.0: m.quad(Vector3(i, 0, j + 1), Vector3(i + long, 0, j + 1), Vector3(i + long, 0, j), Vector3(i, 0, j), c, _laid(i, j, p), Scenery.OPEN if p == OPEN else 0.0, Vector2(i, -j - 1))
					if p == 6 and c.a > 0.0:
						for q in long:
							if room_at[n + q] < 0 and rng.randf() < 0.3:
								tufts.append(Transform3D(Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3.ONE * rng.randf_range(0.6, 1.15)), Vector3(i + q + rng.randf(), 0, j + rng.randf())))
					i += long
			if not tufts.is_empty(): _tufts.append(tufts)
			var mi := Kit.show(m.done())
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			add_child(mi)


## What's past the edge of the map: more of the same, with trees on it, going off into the dark. Nobody can walk there.
func _make_beyond() -> void:
	var far := 14
	var m := Kit.Mesher.new()
	var near := key != "hill" # there it's a long way down on two sides
	var strip := func(x: float, z: float, ww: float, dd: float, i: int, j: int) -> void:
		var c := _ground_c[tile(i, j)]
		var p := _ground_p[tile(i, j)]
		if room_at[tile(i, j)] >= 0: # the wall of something
			c = _ground_c[0]
			p = _ground_p[0]
		if c.a > 0.0:
			m.quad(Vector3(x, 0, z + dd), Vector3(x + ww, 0, z + dd), Vector3(x + ww, 0, z), Vector3(x, 0, z), c, _laid(i, j, p), 0.0, Vector2(x, -z - dd))
	var x1 := x0 + w
	var z1 := z0 + d
	for i in range(x0, x1):
		if near: strip.call(i, z0 - far, 1, far, i, z0)
		strip.call(i, z1, 1, far, i, z1 - 1)
	for j in range(z0, z1):
		if near: strip.call(x0 - far, j, far, 1, x0, j)
		strip.call(x1, j, far, 1, x1 - 1, j)
	strip.call(x1, z1, far, far, x1 - 1, z1 - 1)
	if near:
		strip.call(x0 - far, z0 - far, far, far, x0, z0)
		strip.call(x1, z0 - far, far, far, x1 - 1, z0)
		strip.call(x0 - far, z1, far, far, x0, z1 - 1)
	var mi := Kit.show(m.done())
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)
	var kinds: Array = {"home": [], "noelroof": [], "ohioland": [["oh_tree", {}]], "lake": [["pine", {"n": 0}], ["pine", {"n": 1, "s": 1.2}], ["bush", {}]], "hill": [["pine", {"n": 0}], ["pine", {"n": 1}], ["bush", {}]]}.get(key, [["tree", {"n": 2}], ["pine", {"n": 1}], ["tree", {"n": 5, "s": 1.15}], ["bush", {}]])
	if kinds.is_empty():
		return
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(key) + 5
	var stood := []
	for k in kinds:
		stood.append([])
	for n in int((w + d) * 1.6):
		var x := rng.randf_range(x0 - 9, x1 + 9)
		var z := rng.randf_range(z0 - 9, z1 + 9)
		if rng.randf() < 0.5: # half of them along each pair of sides
			x = rng.randf_range(x0 - 9, x0 - 1) if rng.randf() < 0.5 else rng.randf_range(x1 + 1, x1 + 9)
		else:
			z = rng.randf_range(z0 - 9, z0 - 1) if rng.randf() < 0.5 else rng.randf_range(z1 + 1, z1 + 9)
		var k := rng.randi() % kinds.size()
		var turn := rng.randf() * TAU
		if not near and (x < x0 or z < z0):
			continue
		if maxf(x - x1, z - z1) > 0.0 and maxf(x - x1, z - z1) < 5.0 and kinds[k][0] != "bush": # it'd stand in front of everything
			k = kinds.size() - 1
			if kinds[k][0] != "bush": continue
		var road := false
		for q: Vector2 in [Vector2.ZERO, Vector2(1.5, 0), Vector2(-1.5, 0), Vector2(0, 1.5), Vector2(0, -1.5)]:
			if underfoot(Vector3(x + q.x, 0, z + q.y)) != 6: road = true
		for o: Transform3D in stood[k]:
			if o.origin.distance_to(Vector3(x, 0, z)) < 2.0: road = true
		if not road:
			stood[k].append(Transform3D(Basis(Vector3.UP, turn), Vector3(x, 0, z)))
	for k in kinds.size():
		if stood[k].is_empty():
			continue
		var t := Kit.Mesher.new()
		Props.build(kinds[k][0], t, kinds[k][1])
		var tree := t.done()
		var pieces := {} # by where they stand: only what's in sight is drawn, and a piece is drawn all or not at all
		for o: Transform3D in stood[k]: pieces.get_or_add(Vector2i(floori(o.origin.x / 24.0), floori(o.origin.z / 24.0)), []).append(o)
		for l: Array in pieces.values(): add_child(_many(tree, l))


## The same thing in a lot of places, drawn in one go.
func _many(mesh: Mesh, at: Array) -> MultiMeshInstance3D:
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = mesh
	mm.instance_count = at.size()
	for i in at.size(): mm.set_instance_transform(i, at[i])
	var mi := MultiMeshInstance3D.new()
	mi.multimesh = mm
	mi.material_override = Kit.solid
	return mi


func _side(k: Vector3i, front: bool, h: Dictionary) -> Array:
	# the paint on one side of a wall: the room it faces, or the outside of the house
	var x := k.x if k.z == 0 else (k.x if front else k.x - 1)
	var z := (k.y if front else k.y - 1) if k.z == 0 else k.y
	if within(x, z):
		var r := room_at[tile(x, z)]
		if r >= 0:
			return [rooms[r].wall, rooms[r].wall_p]
	return [Color(h.o.get("c", "a8a090")), int(h.o.get("p", 9))]


func _make_house(id: String, walls: Array) -> void:
	var h: Dictionary = houses[id]
	var top: float = h.o.get("tall", TALL)
	var lines := {}
	for k: Vector3i in walls:
		lines.get_or_add(Vector2i(k.z, k.y if k.z == 0 else k.x), []).append(k)
	for lk: Vector2i in lines:
		var full := Kit.Mesher.new()
		for k: Vector3i in lines[lk]: _make_wall(full, k, h, top)
		var f := Kit.show(full.done())
		add_child(f)
		h.lines.append({"dir": lk.x, "at": lk.y, "full": f, "low": null, "walls": lines[lk]})
	var o: Dictionary = h.o
	if o.has("roof_by"): # made somewhere else, see hs_homes.gd
		h.roof = o.roof_by.call()
		add_child(h.roof)
	elif o.get("roof", "gable") != "none":
		var r: Rect2i = h.rect
		var m := Kit.Mesher.new()
		var rc := Color(o.get("rc", "5a4a48"))
		var mid := Vector3(r.position.x + r.size.x / 2.0, top, r.position.y + r.size.y / 2.0)
		if o.get("roof", "gable") == "gable":
			var along := r.size.x >= r.size.y
			var span := (r.size.y if along else r.size.x) + 0.9
			var long := (r.size.x if along else r.size.y) + 0.9
			m.at(mid, Vector3(0, 0 if along else 90, 0)).gable(Vector3.ZERO, Vector3(long, span * 0.36, span), rc, 3, Color(o.get("c", "a8a090")), int(o.get("p", 9)))
			if o.get("chimney", false):
				m.loose = true
				m.box(Vector3(long * 0.28, span * 0.3, -span * 0.2), Vector3(0.6, 1.5, 0.6), Color("8a5a4a"), 2)
				m.loose = false
			m.at()
		else:
			var side := Color(o.get("c", "a8a090")).darkened(0.1)
			var over := _roofed(id, r)
			var one := over.size() == 1
			for q: Rect2 in over:
				var c := Vector3(q.get_center().x, top, q.get_center().y)
				m.box(c + Vector3(0, 0.08, 0), Vector3(q.size.x + (0.1 if one else 0.0), 0.16, q.size.y + (0.1 if one else 0.0)), rc, 13) # inside the edge, or the two show through each other
			for q: Array in _brim(over):
				m.box(Vector3(q[0].x, top + 0.3, q[0].y), Vector3(q[1].x, 0.55, q[1].y), side, 13)
			m.loose = true
			for q: Array in [[Vector2(0.2, -0.15), true], [Vector2(-0.25, -0.2), false]]:
				var at: Vector2 = Vector2(mid.x, mid.z) + Vector2(r.size) * q[0]
				if not over.any(func(k: Rect2) -> bool: return k.grow(-0.7).has_point(at)): continue
				if q[1]: m.box(Vector3(at.x, top + 0.5, at.y), Vector3(1.3, 0.8, 1.0), Props.STEEL.darkened(0.2))
				else: m.cyl(Vector3(at.x, top + 0.15, at.y), 0.16, 0.16, 0.7, Props.STEEL)
			m.loose = false
		var n := Kit.show(m.done())
		add_child(n)
		h.roof = n


## What a flat roof covers: all of it, or, where a corner has no rooms in it (the motel's pool), only what has.
func _roofed(id: String, r: Rect2i) -> Array:
	var mine: Array = rooms.filter(func(m: Dictionary) -> bool: return m.house == id).map(func(m: Dictionary) -> Rect2i: return m.rect)
	var out: Array = []
	if mine.is_empty(): return [Rect2(r)]
	for z in range(r.position.y, r.end.y):
		var from := 0
		var open := false # not "from < 0": there's town west of zero
		for x in range(r.position.x, r.end.x + 1):
			var has := x < r.end.x and mine.any(func(k: Rect2i) -> bool: return k.has_point(Vector2i(x, z)))
			if has and not open:
				open = true
				from = x
			elif not has and open:
				var above: Array = out.filter(func(k: Rect2) -> bool: return k.position.x == from and k.end.x == x and k.end.y == z)
				if above.is_empty(): out.append(Rect2(from, z, x - from, 1))
				else: out[out.find(above[0])] = Rect2(from, above[0].position.y, x - from, above[0].size.y + 1)
				open = false
	return out


## The raised edge round a flat roof, [middle, size] a piece: along whatever has no more roof beyond it.
func _brim(over: Array) -> Array:
	var out: Array = []
	if over.size() == 1:
		var r: Rect2 = over[0]
		for q: Vector2 in [Vector2(0, -1), Vector2(0, 1), Vector2(-1, 0), Vector2(1, 0)]:
			out.append([r.get_center() + q * (r.size / 2.0 + Vector2(0.05, 0.05)), Vector2(r.size.x + 0.4, 0.2) if q.x == 0 else Vector2(0.2, r.size.y + 0.4)])
		return out
	var has := func(x: float, z: float) -> bool: return over.any(func(k: Rect2) -> bool: return k.has_point(Vector2(x, z)))
	for r: Rect2 in over:
		for q: Vector2 in [Vector2(0, -1), Vector2(0, 1), Vector2(-1, 0), Vector2(1, 0)]:
			var flat := q.x == 0
			var from := -1.0
			var n := int(r.size.x if flat else r.size.y)
			for i in n + 1:
				var a := r.position + (Vector2(i + 0.5, 0) if flat else Vector2(0, i + 0.5))
				var b := Vector2(a.x, r.position.y - 0.5 if q.y < 0 else r.end.y + 0.5) if flat else Vector2(r.position.x - 0.5 if q.x < 0 else r.end.x + 0.5, a.y)
				var edge: bool = i < n and not has.call(b.x, b.y)
				if edge and from < 0.0: from = i
				elif not edge and from >= 0.0:
					var mid := (from + i) / 2.0
					var at := Vector2(r.position.x + mid, r.position.y if q.y < 0 else r.end.y) if flat else Vector2(r.position.x if q.x < 0 else r.end.x, r.position.y + mid)
					out.append([at + q * 0.05, Vector2(i - from + 0.3, 0.2) if flat else Vector2(0.2, i - from + 0.3)])
					from = -1.0
	return out


func _make_wall(m: Kit.Mesher, k: Vector3i, h: Dictionary, tall: float) -> void:
	var e: Dictionary = edges[k]
	var front := _side(k, true, h)
	var back := _side(k, false, h)
	var t := 0.06
	var spans: Array = [[0.0, tall]]
	if e.kind == "door":
		spans = [[2.1, tall]] if tall > 2.1 else []
	elif e.kind == "window":
		spans = [[0.0, minf(0.95, tall)]] + ([[2.0, tall]] if tall > 2.0 else [])
	var a := Vector3(k.x, 0, k.y)
	var along := Vector3(1, 0, 0) if k.z == 0 else Vector3(0, 0, 1)
	var out := Vector3(0, 0, 1) if k.z == 0 else Vector3(1, 0, 0) # towards the "front" side
	# walls run a little past their tile so that corners close
	var a0 := a - along * t
	var b0 := a + along * (1.0 + t)
	var cap := Color("1d1a1c")
	# Whatever ends inside another wall stops a hair short of its face, or the two flicker. The same goes for the top, under a roof.
	var hair := 0.01
	var other := 1 - k.z
	var at := Vector3i(k.x, k.y, other)
	var step := Vector3i(1, 0, 0) if k.z == 0 else Vector3i(0, 1, 0)
	var over := Vector3i(0, 1, 0) if k.z == 0 else Vector3i(1, 0, 0) # towards the "front" side
	var a_front := along * (hair if edges.has(at) else 0.0)
	var a_back := along * (hair if edges.has(at - over) else 0.0)
	var b_front := along * (hair if edges.has(at + step) else 0.0)
	var b_back := along * (hair if edges.has(at + step - over) else 0.0)
	var a_end := a_front.max(a_back)
	var b_end := b_front.max(b_back)
	var roofed: bool = tall > CUT and (h.o.get("roof", "gable") != "none" or h.o.has("roof_by"))
	for s: Array in spans:
		var lo := Vector3(0, s[0], 0)
		var hi := Vector3(0, s[1], 0)
		var u := float(k.x if k.z == 0 else k.y)
		var paint := func(p: Vector3, q: Vector3, side: Array, sgn: float) -> void:
			var o := out * t * sgn
			if (sgn > 0) == (k.z == 0):
				m.quad(p + o + lo, q + o + lo, q + o + hi, p + o + hi, side[0], side[1], 0.0, Vector2(u, s[0]))
			else:
				m.quad(q + o + lo, p + o + lo, p + o + hi, q + o + hi, side[0], side[1], 0.0, Vector2(u, s[0]))
		paint.call(a0 + a_front, b0 - b_front, front, 1.0)
		paint.call(a0 + a_back, b0 - b_back, back, -1.0)
		var o2 := out * t
		var o3 := out * (t - (hair if roofed else 0.0))
		var a1 := a0 + (a_end if roofed else Vector3.ZERO)
		var b1 := b0 - (b_end if roofed else Vector3.ZERO)
		var hi1 := hi - Vector3(0, hair * 2.0 if roofed else 0.0, 0) # and lower, so that nothing shows through between
		var top: Color = cap if s[1] == tall else (front[0] as Color).lightened(0.15)
		if k.z == 0: m.quad(a1 + o3 + hi1, b1 + o3 + hi1, b1 - o3 + hi1, a1 - o3 + hi1, top)
		else: m.quad(b1 + o3 + hi1, a1 + o3 + hi1, a1 - o3 + hi1, b1 - o3 + hi1, top)
		if s[0] > 0.0:
			m.quad(a0 - o2 + lo, b0 - o2 + lo, b0 + o2 + lo, a0 + o2 + lo, (front[0] as Color).darkened(0.4))
		for end: Vector3 in [a0, b0]:
			var sg := -1.0 if end == a0 else 1.0
			var x := end + a_end if end == a0 else end - b_end
			var p1 := x + o2 * sg
			var p2 := x - o2 * sg
			if k.z == 1:
				p1 = x - o2 * sg
				p2 = x + o2 * sg
			m.quad(p1 + lo, p2 + lo, p2 + hi, p1 + hi, (front[0] as Color).darkened(0.1), 0)
	if e.kind == "window" and tall > 2.0:
		var mid := a + along * 0.5
		var frame := Color("d8d2c2") if h.o.get("roof", "") != "none" else Color("c9c2d6")
		var s1 := Vector3(1, 0, 0) if k.z == 0 else Vector3(0, 0, 1)
		m.box(mid + Vector3(0, 1.47, 0), s1 * 1.0 + Vector3(0, 1.05, 0) + out * 0.03, Color("5f7f92"), 0, 0.12)
		m.box(mid + Vector3(0, 1.47, 0), s1 * 0.05 + Vector3(0, 1.05, 0) + out * 0.1, frame)
		m.box(mid + Vector3(0, 1.5, 0), s1 * 1.0 + Vector3(0, 0.05, 0) + out * 0.1, frame)
		m.box(mid + Vector3(0, 0.96, 0), s1 * 1.1 + Vector3(0, 0.06, 0) + out * 0.24, frame)
		m.box(mid + Vector3(0, 2.0, 0), s1 * 1.1 + Vector3(0, 0.07, 0) + out * 0.18, frame)
		for q: float in [-0.48, 0.48]:
			m.box(mid + along * q + Vector3(0, 1.48, 0), s1 * 0.07 + Vector3(0, 1.05, 0) + out * 0.16, frame)


# ---------------------------------------------------------------- walking about

func hits(p: Vector3, r: float) -> bool:
	if p.x < x0 + r or p.z < z0 + r or p.x > x0 + w - r or p.z > z0 + d - r:
		return true
	for j in range(floori(p.z - r), floori(p.z + r) + 1):
		for i in range(floori(p.x - r), floori(p.x + r) + 1):
			for b: Array in blocks.get(Vector2i(i, j), []):
				var q: Rect2 = b[0]
				var c := Vector2(clampf(p.x, q.position.x, q.end.x), clampf(p.z, q.position.y, q.end.y))
				if c.distance_squared_to(Vector2(p.x, p.z)) < r * r:
					return true
	if _doors_in != doors.size():
		_doors_in = doors.size()
		_door_at.clear()
		for dd in doors: _door_at.get_or_add(Vector2i(floori(dd.at.x), floori(dd.at.z)), []).append(dd)
	for j in range(floori(p.z - 0.9), floori(p.z + 0.9) + 1): # there are a lot of doors in town, and he's only ever at one
		for i in range(floori(p.x - 0.9), floori(p.x + 0.9) + 1):
			for dd: Dictionary in _door_at.get(Vector2i(i, j), []):
				if dd.lock == "" or Vector2(dd.at.x - p.x, dd.at.z - p.z).length() >= 0.9: continue
				var k: Vector3i = dd.edge
				var c := Vector2(clampf(p.x, k.x, k.x + 1), k.y) if k.z == 0 else Vector2(k.x, clampf(p.z, k.y, k.y + 1))
				if c.distance_to(Vector2(p.x, p.z)) < r + 0.05: return true
	return false


var _door_at := {} # Vector2i -> the doors in that square
var _doors_in := -1


## Moves something round along `step`, sliding on what it meets.
func slide(p: Vector3, step: Vector3, r := 0.24) -> Vector3:
	if up_there(p): return _over_roof(p, step)
	if hits(p, r): # already stuck in something: let it walk out
		mark_new() # it may have been put down on top of whoever this is
		var free := nearest_free(p)
		if hits(free, r): free = _way_out(p, r)
		return p.move_toward(free, step.length() + 0.02)
	var n := maxi(1, ceili(step.length() / 0.15))
	for i in n:
		var s := step / n
		if not hits(p + s, r):
			p += s
		elif not hits(p + Vector3(s.x, 0, 0), r):
			p.x += s.x
		elif not hits(p + Vector3(0, 0, s.z), r):
			p.z += s.z
	return p


## The nearest spot where nothing's touching, when the middle of the tile he's on is no good.
func _way_out(p: Vector3, r: float) -> Vector3:
	for far in range(1, 17):
		for i in 16:
			var q := p + Vector3(far * 0.2, 0, 0).rotated(Vector3.UP, i * TAU / 16.0)
			if not hits(q, r): return q
	return p


## How he goes himself: as slide does, but when he's caught on a door frame, a post or a corner with room to go by just to
## the side, he's helped along that way. Straight at a wall, or at something wide, he still stops.
const ELBOW := 0.36
func round_off(p: Vector3, step: Vector3, r := 0.24) -> Vector3:
	if up_there(p): return _over_roof(p, step)
	var to := slide(p, step, r)
	var far := step.length()
	if far < 0.0001 or (to - p).dot(step) > 0.3 * far * far or hits(p, r): return to
	var way := step / far
	var side := way.cross(Vector3.UP)
	var shut := [false, false]
	for i in range(1, 7):
		var by := ELBOW * i / 6.0
		for k in 2:
			if shut[k]: continue
			var q := p + side * (by if k == 0 else -by)
			if hits(q, r): shut[k] = true
			elif not hits(q + way * 0.18, r) and not hits(q + way * 0.36, r) and not hits(q + way * 0.6, r): return p.move_toward(q, far)
	return to


const BIG := 20000 # a place with this many tiles takes too long to go over whenever something's put down in it

## Where people can walk: everywhere, or, when only one thing has changed, in the tiles round it. In a big town it's never
## everywhere but the first time: it knows what has been put down, taken away, locked and unlocked since.
func _mark_paths(near := Rect2i()) -> void:
	if filling: # once, when everything is in
		if near.has_area(): _new.append(near)
		return
	_pockets.clear()
	_instead.clear()
	if not near.has_area() and _marked and w * d >= BIG:
		for dd in doors:
			if (dd.lock != "") != _locked.has(dd.edge): _new.append(Rect2i(dd.edge.x - 1, dd.edge.y - 1, 3, 3))
		var some := _new
		_new = []
		for r in some: _mark_paths(r)
		_note_locks()
		return
	var over := grid.region
	var tiles: Array = []
	if near.has_area():
		over = over.intersection(Rect2i(near.position * 2, near.size * 2))
		tiles = []
		for j in range(near.position.y - 1, near.end.y + 1):
			for i in range(near.position.x - 1, near.end.x + 1):
				if blocks.has(Vector2i(i, j)): tiles.append(Vector2i(i, j))
	else:
		tiles = blocks.keys()
		_new.clear()
		_marked = true
		_note_locks()
	if not over.has_area(): return
	grid.fill_solid_region(over, false)
	var seen := {}
	for t: Vector2i in tiles:
		for b: Array in blocks[t]:
			var r: Rect2 = (b[0] as Rect2).grow(0.245)
			if seen.has(r):
				continue
			seen[r] = true
			for j in range(maxi(over.position.y, ceili(r.position.y * 2 - 0.5)), mini(over.end.y, floori(r.end.y * 2 - 0.5) + 1)):
				for i in range(maxi(over.position.x, ceili(r.position.x * 2 - 0.5)), mini(over.end.x, floori(r.end.x * 2 - 0.5) + 1)):
					grid.set_point_solid(Vector2i(i, j))
	for dd in doors:
		if dd.lock != "":
			var k: Vector3i = dd.edge
			for i in 2:
				var c := Vector2i(k.x * 2 + i, k.y * 2) if k.z == 0 else Vector2i(k.x * 2, k.y * 2 + i)
				for q: Vector2i in [c, c - (Vector2i(0, 1) if k.z == 0 else Vector2i(1, 0))]:
					if over.has_point(q):
						grid.set_point_solid(q)


## The paths round whatever's been put down since the last time.
func mark_new() -> void:
	if filling or _new.is_empty() or grid.region.size.x == 0: return
	var some := _new
	_new = []
	for r in some: _mark_paths(r)


func _note_locks() -> void:
	_locked.clear()
	for dd in doors: if dd.lock != "": _locked[dd.edge] = true


var _open_air: ImageTexture
## Where there's no roof, white, for snow and rain.
func open_air() -> ImageTexture:
	if _open_air == null:
		var l := PackedByteArray()
		l.resize(w * d)
		l.fill(255)
		for q in rooms:
			var r: Rect2i = q.rect
			for z in range(r.position.y, r.end.y):
				for x in range(r.position.x, r.end.x): l[tile(x, z)] = 0
		_open_air = ImageTexture.create_from_image(Image.create_from_data(w, d, false, Image.FORMAT_R8, l))
	return _open_air


## Where that tile is in room_at and the rest.
func tile(x: int, z: int) -> int: return (z - z0) * w + x - x0
func within(x: int, z: int) -> bool: return x >= x0 and z >= z0 and x < x0 + w and z < z0 + d
## And where that half of a half of one is in what he's seen.
func _dot(c: Vector2i) -> int: return (c.y - z0 * 2) * w * 2 + c.x - x0 * 2


func cell(p: Vector3) -> Vector2i:
	return Vector2i(clampi(floori(p.x * 2), x0 * 2, (x0 + w) * 2 - 1), clampi(floori(p.z * 2), z0 * 2, (z0 + d) * 2 - 1))


func nearest_free(p: Vector3) -> Vector3:
	for q in pens:
		if q.shut and (q["in"] as Rect2).has_point(Vector2(p.x, p.z)): p = q.out
	var c := cell(p)
	if not grid.is_point_solid(c):
		return Vector3(c.x * 0.5 + 0.25, 0, c.y * 0.5 + 0.25)
	var best := p
	var far := INF
	for r in range(1, 9):
		for j in range(-r, r + 1):
			for i in range(-r, r + 1):
				var q := c + Vector2i(i, j)
				if maxi(absi(i), absi(j)) == r and grid.is_in_boundsv(q) and not grid.is_point_solid(q):
					var at := Vector3(q.x * 0.5 + 0.25, 0, q.y * 0.5 + 0.25)
					if at.distance_to(p) < far:
						far = at.distance_to(p)
						best = at
		if far < INF:
			return best
	return best


## The way from one to the other, or to as near as there's a way to.
func path(a: Vector3, b: Vector3) -> PackedVector3Array:
	if up_there(a): return PackedVector3Array([Vector3(clampf(b.x, aloft.position.x, aloft.end.x), a.y, clampf(b.z, aloft.position.y, aloft.end.y))])
	var out := PackedVector3Array()
	mark_new()
	var from := cell(nearest_free(a))
	var to := _open_to(from, cell(nearest_free(b)))
	# a long way is looked for more straight ahead: ten times as quick across the whole town, and a few steps longer at most
	grid.default_estimate_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN if Vector2(from).distance_to(to) > 80.0 else AStarGrid2D.HEURISTIC_EUCLIDEAN
	for q in grid.get_point_path(from, to, true):
		out.append(Vector3(q.x, 0, q.y))
	if out.size() > 2: # not back to the middle of the square he's in, if he can set straight off
		var way := (out[1] - a) * Vector3(1, 0, 1)
		var ok := not hits(a, 0.24)
		for i in 5: ok = ok and not hits(a + way * (i + 1) / 5.0, 0.24)
		if ok: out.remove_at(0)
	return out


var _pockets := {} # Vector2i -> the room or rooms it's in, once looked at: {cell: true} when they're closed off, {} when he can get out of doors
var _under := PackedByteArray() # 1 where there's a building
var _instead := {} # Vector2i in a closed one -> the nearest there is outside


## Where to head for to get to `to`. For what's in a building that's shut that's the nearest spot this side of it: looking
## for a way in would go over every corner of town before it gave up.
func _open_to(from: Vector2i, to: Vector2i) -> Vector2i:
	var shut := _pocket(to)
	if shut.has(from) or shut.is_empty() and not grid.is_point_solid(to): return to # it's solid in the middle of a shop that never opens
	if _instead.has(to): return _instead[to]
	var best := to
	var far := INF
	for r in range(1, 60):
		if r > far: break
		for j in range(-r, r + 1):
			for i in ([-r, r] if absi(j) < r else range(-r, r + 1)):
				var c := to + Vector2i(i, j)
				var l := Vector2(i, j).length()
				if l >= far or not grid.is_in_boundsv(c) or grid.is_point_solid(c) or shut.has(c): continue
				var other := _pocket(c)
				if other.is_empty() or other.has(from):
					far = l
					best = c
	_instead[to] = best
	return best


## What's closed off together with that spot, or nothing when there's a way out of doors.
func _pocket(c: Vector2i) -> Dictionary:
	if _pockets.has(c): return _pockets[c]
	if not sky or grid.is_point_solid(c): return {}
	if _under.is_empty():
		_under.resize(w * d)
		for h: String in houses:
			var r: Rect2i = houses[h].rect
			for z in range(maxi(r.position.y, z0), mini(r.end.y, z0 + d)):
				for x in range(maxi(r.position.x, x0), mini(r.end.x, x0 + w)): _under[tile(x, z)] = 1
	if _under[tile(c.x >> 1, c.y >> 1)] == 0: return {}
	var all := {c: true}
	var list: Array[Vector2i] = [c]
	var out := false
	var n := 0
	while n < list.size() and not out:
		var q := list[n]
		n += 1
		for s: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var k := q + s
			if all.has(k) or not grid.is_in_boundsv(k) or grid.is_point_solid(k): continue
			if _under[tile(k.x >> 1, k.y >> 1)] == 0 or _pockets.has(k): # this one gets out, or that one's been to and did
				out = true
				break
			all[k] = true
			list.append(k)
	var is_: Dictionary = {} if out else all
	for q in list: _pockets[q] = is_
	return is_


## The pattern of the floor there.
func underfoot(p: Vector3) -> int:
	if up_there(p): return 13
	return _ground_p[tile(clampi(floori(p.x), x0, x0 + w - 1), clampi(floori(p.z), z0, z0 + d - 1))]


func room_of(p: Vector3) -> int:
	if up_there(p): return -1
	var x := floori(p.x)
	var z := floori(p.z)
	return room_at[tile(x, z)] if within(x, z) else -1


# ---------------------------------------------------------------- on a roof (extras/rooftops.gd)

## The part of a roof that he can walk on, while he's up there. Everybody else is still on the ground.
var aloft := Rect2()
var aloft_y := 0.0
var aloft_solid: Array[Rect2] = [] # and what's in the way on it
const ALOFT_SEES := 58.0


func up_there(p: Vector3) -> bool: return p.y > 1.0 and aloft.has_area()


## Up onto it, or down again with nothing.
func go_up(r := Rect2(), y := 0.0, solid: Array[Rect2] = []) -> void:
	aloft = r
	aloft_y = y
	aloft_solid = solid
	_strip = -1
	_ray = 0
	_seen_now.fill(0)
	_round_from = []
	_from_roof = false
	if r.has_area(): return
	for id: String in _round: _ask(id, looks_from)


func _over_roof(p: Vector3, step: Vector3) -> Vector3:
	var ok := func(q: Vector3) -> bool: return aloft.grow(0.001).has_point(Vector2(q.x, q.z)) and not aloft_solid.any(func(r: Rect2) -> bool: return r.has_point(Vector2(q.x, q.z)))
	for by: Vector3 in [step, Vector3(step.x, 0, 0), Vector3(0, 0, step.z)]:
		var q := p + by
		q.y = p.y
		if ok.call(q): return q
	return p


var _from_roof := false # it's been worked out, and it's the same from anywhere on the roof

## There are no walls in the way up there: he sees all that's out of doors, a long way around.
func _look_down(dt: float) -> void:
	_mix = minf(1.0, _mix + dt * 9.0)
	RenderingServer.global_shader_parameter_set("vision_mix", _mix if _flip == 0 else 1.0 - _mix)
	if _strip >= 0: return _paint(ceili(dt * 1300.0))
	if _from_roof or _mix < 1.0: return
	_from_roof = true
	var c := aloft.get_center()
	for z in range(maxi(z0, floori(c.y - ALOFT_SEES)), mini(z0 + d, ceili(c.y + ALOFT_SEES))):
		var wide := sqrt(maxf(0.0, ALOFT_SEES * ALOFT_SEES - (z - c.y) * (z - c.y)))
		for x in range(maxi(x0, floori(c.x - wide)), mini(x0 + w, ceili(c.x + wide))):
			if room_at[tile(x, z)] >= 0: continue
			var at := (z - z0) * 2 * w * 2 + (x - x0) * 2
			for k: int in [at, at + 1, at + w * 2, at + w * 2 + 1]: _seen_now[k] = 1
	_by = Vector3(c.x, 0, c.y)
	_far = ALOFT_SEES
	_in_house = ""
	_strip = 0


## And nothing has to go down for him, because he's looking over it.
func _all_up(dt: float) -> void:
	_clock += dt
	var moved := false
	for id: String in _round:
		_down[id] = false
		if _going.get(id, 0.0) == 0.0: continue
		_going[id] = move_toward(_going[id], 0.0, dt * 3.6)
		_lower(id)
		moved = true
	if moved: _clear_dark()


var screens: Array[Rect2] = [] # furniture too tall to see over, while that matters to anybody (sneak_in.gd)

## Can something at `a` see `b`? Walls and shut doors are in the way, windows are not.
func clear(a: Vector3, b: Vector3) -> bool:
	var s := b - a
	var n := ceili(s.length() / 0.2)
	var p := a
	for i in n:
		var q := a + s * (float(i + 1) / n)
		if _crosses(p, q):
			return false
		if screens.any(func(r: Rect2) -> bool: return r.has_point(Vector2(q.x, q.z))): return false
		p = q
	return true


func _crosses(p: Vector3, q: Vector3) -> bool:
	var px := floori(p.x); var pz := floori(p.z); var qx := floori(q.x); var qz := floori(q.z)
	if px != qx and _shut(Vector3i(maxi(px, qx), pz, 1)):
		return true
	if pz != qz and _shut(Vector3i(qx, maxi(pz, qz), 0)):
		return true
	return false


func _shut(k: Vector3i) -> bool:
	var e: Variant = edges.get(k)
	if e == null or e.kind == "window" and not e.get("blind", false):
		return false
	return e.kind != "door" or e.get("shut", true)


# ---------------------------------------------------------------- every frame

func tick(dt: float, at: Vector3) -> void:
	var going: Array[Vector3] = [] # whoever's on the move
	for n: String in folk:
		if (folk[n] as Person).speed > 0.1: going.append(folk[n].position)
	var eye: Vector3 = Game.me.stage.focus if Game.me and Game.me.stage else at
	for dd in doors:
		var near := false
		var by: Vector3 = dd.at
		if dd.get("rests", false) and absf(by.x - at.x) + absf(by.z - at.z) > 45.0 and absf(by.x - eye.x) + absf(by.z - eye.z) > 45.0: continue # shut, and nobody's looking
		if dd.lock == "":
			near = Vector2(dd.at.x - at.x, dd.at.z - at.z).length() < 1.25
			if not near:
				for q in going:
					if q.distance_to(dd.at) < 1.1: near = true
		var was: float = dd.open
		var rests := was == 0.0 and not near
		if rests and dd.get("rests", false): continue # shut, and it was the last time
		dd["rests"] = rests
		dd.open = move_toward(dd.open, 1.0 if near else 0.0, dt * 4.5)
		if was == 0.0 and dd.open > 0.0 and absf(dd.at.x - at.x) + absf(dd.at.z - at.z) < 9.0:
			Sound.play("whoosh" if dd.style == "ship" else "door", -10.0)
		edges[dd.edge]["shut"] = dd.open < 0.5
		var leaf: Node3D = dd.leaf
		var e: float = ease(dd.open, -1.8)
		if dd.style == "ship":
			leaf.get_child(0).position.x = e * 0.92
		else:
			leaf.get_child(0).rotation.y = e * 1.65
	var r := room_of(at)
	var hs: String = rooms[r].house if r >= 0 else ""
	if r != inside:
		inside = r
		if hs != inside_house:
			for n: Variant in _unseen:
				if is_instance_valid(n): _blot(n, false)
			_unseen.clear()
			_open_house(inside_house, false)
			inside_house = hs
		if hs != "":
			_open_house(hs, true)
		_hide_unseen(cell(at), 45)
	_look(dt, at)
	_see_round(at, dt)
	for n: String in folk:
		var p: Person = folk[n]
		things["@" + n]["at"] = p.position
		p.visible = up_there(p.position) or (seen(p.position) or p.has_meta("always")) and not p.has_meta("aside") and not _tucked(p.position) and (_round.is_empty() or p.has_meta("always") or not dark(p.position))


## What stands right in front of the one he's in comes down as well, or it'd hide a corner of the room.
func _fold(id: String, down: bool) -> void:
	var r: Rect2i = houses[id].rect
	for k: String in houses:
		var q: Rect2i = houses[k].rect
		var east: bool = q.position.x - r.end.x in range(-1, 5) and q.position.y < r.end.y and q.end.y > r.position.y
		var south: bool = q.position.y - r.end.y in range(-1, 4) and q.position.x < r.end.x and q.end.x > r.position.x
		if k == id or not east and not south and not _covers(houses[k], Rect2(r)): continue
		var h: Dictionary = houses[k]
		for o: Array in _outdoors:
			if o[1] == k and is_instance_valid(o[0]): (o[0] as Node3D).visible = not down
		for n: Variant in [h.roof, h.get("shell")]:
			if n is GeometryInstance3D: (n as GeometryInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY if down else GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		for n: Variant in h.get("lamps", []): (n as Node3D).position.y = -50.0 if down else 0.0
		for l: Dictionary in h.lines:
			_cut(l, h, not down)
		for dd in doors:
			if dd.house == k: (dd.leaf as Node3D).scale.y = 0.16 if down else 1.0
		if down and not h.has("hung"): h["hung"] = _hung(Rect2(q)) # there's a lot to look through, and most of them never are
		if h.has("hung"): _put_away(h.hung, down)
		if down: folded[k] = true
		else: folded.erase(k)
	if down and not houses[id].has("front"): houses[id]["front"] = _in_front(Rect2(r))
	if houses[id].has("front"): _put_away(houses[id].front, down)


var folded := {} # the houses that are cut down because he's in the one behind them
var _away := {} # what's gone with them, and wasn't before

## Gone altogether, shadow and all: a shadow with nothing standing in it looks like a mistake.
func _put_away(l: Array, down: bool) -> void:
	for n: Variant in l:
		if not is_instance_valid(n): continue
		if down and n.visible: _away[n] = true
		if down: n.visible = false
		elif _away.erase(n): n.visible = true


## What's on the outside of a house's walls, and would hang in the air without them: a shut door, an awning, a sign over the window.
func _hung(r: Rect2) -> Array:
	return _still.get_children().filter(func(n: Node) -> bool:
		if not n is GeometryInstance3D or not r.grow(0.7).has_point(Vector2(n.position.x, n.position.z)) or r.grow(-0.2).has_point(Vector2(n.position.x, n.position.z)): return false
		if room_of(n.position + n.basis.z.normalized() * 0.3) >= 0: return false # indoors
		return n.has_meta("wall") or (n.transform * (n as GeometryInstance3D).get_aabb()).position.y > 0.6)


## Whether a house is tall enough, and near enough, to be in the way of a room. The higher up its roof goes, the narrower it is.
func _covers(h: Dictionary, r: Rect2) -> bool:
	var shell: Variant = h.get("shell")
	if h.roof == null and not is_instance_valid(shell): return false
	var q := Rect2(h.rect).grow(0.45) # the roof hangs over
	if r.position.x > q.end.x or r.position.y > q.end.y or q.position.x > r.end.x + 11.0 or q.position.y > r.end.y + 11.0: return false
	var top: float = h.o.get("tall", TALL)
	var peak := top + 0.5
	var along := q.size.x >= q.size.y
	if h.roof == null:
		peak = ((shell as Node3D).transform * (shell as GeometryInstance3D).get_aabb()).end.y
		top = maxf(TALL, peak - 3.0)
	elif h.o.get("roof", "gable") == "gable": peak = top + minf(q.size.x, q.size.y) * 0.36
	var over := r.grow(-0.1)
	for i in 9:
		var up := lerpf(0.0, top, i / 4.0) if i < 5 else lerpf(top, peak, (i - 4) / 4.0)
		var in_ := 0.0 if i < 5 else (i - 4) / 8.2 * (q.size.y if along else q.size.x)
		var part := q.grow_individual(0, -in_, 0, -in_) if along else q.grow_individual(-in_, 0, -in_, 0)
		if over.intersects(Rect2(behind(Vector3(part.position.x, up, part.position.y)), part.size)): return true
	return false


## The trees and poles out of doors that he'd have to look through to see this house's floor.
func _in_front(r: Rect2) -> Array:
	var found := []
	for n: Node3D in _still.get_children():
		if not n is GeometryInstance3D or (n as GeometryInstance3D).cast_shadow != GeometryInstance3D.SHADOW_CASTING_SETTING_ON or n.position.x < r.position.x or n.position.z < r.position.y or n.position.x > r.end.x + 9.0 or n.position.z > r.end.y + 9.0: continue
		if room_of(n.position) >= 0: continue
		var box: AABB = n.transform * (n as GeometryInstance3D).get_aabb()
		if box.end.y < 1.8: continue
		var foot := Rect2(box.position.x, box.position.z, box.size.x, box.size.z).grow(-minf(box.size.x, box.size.z) * 0.15)
		for i in 5:
			var up := lerpf(maxf(box.position.y, 0.5), box.end.y * 0.9, i / 4.0)
			if r.intersects(Rect2(foot.position - Vector2.ONE * 1.1316 * up, foot.size)):
				found.append(n)
				break
	return found


## A line of a house's walls: whole, or cut down so he can be seen behind it. Cut down it still keeps the sun out.
func _cut(l: Dictionary, h: Dictionary, full: bool) -> void:
	(l.full as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON if full else GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY
	if l.low == null and not full: # most houses are never gone into
		var low := Kit.Mesher.new()
		for k: Vector3i in l.walls: _make_wall(low, k, h, CUT)
		l.low = Kit.show(low.done())
		l.low.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(l.low)
	if l.low != null: l.low.visible = not full


func _open_house(id: String, open: bool) -> void:
	if not houses.has(id):
		return
	var h: Dictionary = houses[id]
	if sky: _fold(id, open)
	for q: Array in _outdoors:
		if q[1] == id and is_instance_valid(q[0]):
			(q[0] as Node3D).visible = not open
	if h.roof:
		(h.roof as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY if open else GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	var r := Rect2i()
	if open:
		r = rooms[inside].rect
	for l: Dictionary in h.lines:
		var full := true
		if open:
			full = l.at <= (r.position.y if l.dir == 0 else r.position.x)
		_cut(l, h, full)
	for dd in doors:
		if dd.house == id:
			var k: Vector3i = dd.edge
			var full := true
			if open:
				full = (k.y <= r.position.y) if k.z == 0 else (k.x <= r.position.x)
			(dd.leaf as Node3D).scale.y = 1.0 if full else 0.16


func seen(p: Vector3) -> bool:
	var c := cell(p)
	return not _img.is_empty() and maxi(_img[_dot(c)], _old[_dot(c)] if not _old.is_empty() else 0) > 140


## Works out what can be seen, a quarter of the circle each frame, and paints it on the vision map.
func _look(dt: float, at: Vector3, at_once := false) -> void:
	if up_there(at): return _look_down(dt)
	_mix = minf(1.0, _mix + dt * 9.0)
	RenderingServer.global_shader_parameter_set("vision_mix", _mix if _flip == 0 else 1.0 - _mix)
	if _strip >= 0 and not at_once:
		_paint(ceili(dt * 1300.0))
		return
	var n := 220
	var reach := 18.5 if sky or key == "audit" else 14.5 # the last three metres fade. He should see who's talking to him from the bench
	var ww := w * 2
	var till := mini(n, _ray + (n / 4 if at_once else ceili(n * dt * 7.6))) # as much in a second, however many frames there are to one
	for i in range(_ray, till):
		var a := TAU * i / n
		var dir := Vector2(cos(a), sin(a))
		var p := Vector2(at.x, at.z)
		var step := dir * 0.33
		var x := floori(p.x); var z := floori(p.y)
		for s in int(reach / 0.33):
			p += step
			var nx := floori(p.x); var nz := floori(p.y)
			if nx != x and _shut(Vector3i(maxi(nx, x), z, 1)):
				break
			if nz != z and _shut(Vector3i(nx, maxi(nz, z), 0)):
				break
			x = nx; z = nz
			if not within(x, z):
				break
			var c := (floori(p.y * 2) - z0 * 2) * ww + floori(p.x * 2) - x0 * 2
			_seen_now[c] = 1
	_ray = till
	if _ray < n:
		return
	_ray = 0
	if _mix < 1.0:
		return
	_by = at
	_far = reach
	_in_house = inside_house
	_strip = 0
	_paint(9999 if at_once else ceili(dt * 1300.0))


var _strip := -1 # the next row to paint, when it's in the middle of that. All of them at once would be a hitch, several times a second
var _by := Vector3.ZERO # where he stood when he looked
var _far := 0.0
var _in_house := ""


## Puts what he can see on the map of it, so many rows at a time, and shows it when it's all there.
func _paint(rows: int) -> void:
	var ww := w * 2
	var me := cell(_by)
	if _strip == 0:
		for j in range(-1, 2):
			for i in range(-1, 2):
				if grid.is_in_boundsv(me + Vector2i(i, j)):
					_seen_now[_dot(me + Vector2i(i, j))] = 1
		_old = _img.duplicate()
	me -= Vector2i(x0, z0) * 2 # from here on it counts from the corner
	var by := _by - Vector3(x0, 0, z0)
	var r := int(_far) * 2 + 8
	var out := UNSEEN if sky else 0
	var top := maxi(0, me.y - r)
	var end := mini(d * 2, me.y + r)
	for j in range(top + _strip, mini(end, top + _strip + rows)):
		var row := j * ww
		var above := (j >> 1) * w
		for i in range(maxi(0, me.x - r), mini(ww, me.x + r)):
			var c := row + i
			var v := 0
			if _seen_now[c]:
				v = maxi(maxi(out, 46), int(255.0 * clampf((_far - Vector2(i * 0.5 + 0.25 - by.x, j * 0.5 + 0.25 - by.z).length()) / 3.0, 0.0, 1.0)))
				_seen_ever[c] = 1
			# fill the pinholes between rays
			elif i > 0 and i < ww - 1 and _seen_now[c - 1] and _seen_now[c + 1]:
				v = maxi(_img[c - 1], 46) # as its neighbour, which has just been done
			elif sky and room_at[above + (i >> 1)] < 0:
				v = out
			elif _seen_ever[c]:
				v = 46
			elif sky and _open_top(rooms[room_at[above + (i >> 1)]].house, _in_house):
				v = SHUT # a room he hasn't been in: there, but only just
			_img[c] = v
	_strip += rows
	if top + _strip < end: return
	_strip = -1
	_seen_now.fill(0)
	_flip = 1 - _flip
	_tex[_flip].update(Image.create_from_data(ww, d * 2, false, Image.FORMAT_R8, _img))
	_hide_unseen(cell(_by), r + 6)
	# a is the older picture when _flip is 0
	_mix = 0.0
	RenderingServer.global_shader_parameter_set("vision_mix", 0.0 if _flip == 0 else 1.0)


## Whether a house can be looked down into: the one he's in, and any that never had a roof.
func _open_top(id: String, now := inside_house) -> bool:
	return id == now or houses[id].roof == null


## Only what's round `me`: nothing has changed about the rest since he was last there. All of it, the first time.
func _hide_unseen(me: Vector2i, near: int) -> void:
	var all := _all or key == "lint"
	_all = false
	for q: Array in _indoors:
		if not all and (absi(q[1].x - me.x) > near or absi(q[1].y - me.y) > near): continue
		if not is_instance_valid(q[0]): # taken away
			continue
		var n: Node3D = q[0]
		var c: Vector2i = q[1]
		var on := false
		var lit := 0 # how well the best of it can be seen
		for o: Vector2i in [Vector2i.ZERO, Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			var z := c + o
			if grid.is_in_boundsv(z) and _img[_dot(z)] >= (40 if room_at[tile(z.x >> 1, z.y >> 1)] >= 0 or key == "lint" else 300):
				on = true
				lit = maxi(lit, _img[_dot(z)])
				if q[3].is_empty() or lit == 255: break
		if on and key != "lint": # writing isn't painted like the rest, so it has to be told that it's in the dark
			for l: Array in q[3]:
				if is_instance_valid(l[0]): (l[0] as Label3D).modulate = Color((l[1] as Color) * (lit / 255.0), l[1].a)
		if on and q[2] != null and q[2][0] == inside_house and inside >= 0:
			var r: Rect2i = rooms[inside].rect
			on = q[2][2] <= (r.position.y if q[2][1] == 0 else r.position.x)
		if q[5] != inside_house and _round.get(q[5], 0.0) > 0.0: on = false # there's no room for it: the building's down
		n.visible = on


# ---------------------------------------------------------------- seeing round buildings

const TREES := ["tree", "pine", "pk_oak", "nb_maple"]
## Things he walks up to because of how tall they are. They stay whole, or four cows come down to one as soon as he's next to them.
const SIGHTS := ["wy_garage", "cowstack", "bsc_spoon", "dinosaur", "watertower", "es_light", "sv_mast", "radiotower", "ferrisbase", "pk_rocket", "hollowtree", "silo",
	"cv_fountain", "pk_tomb", "dessie", "bk_treecar", "ew_big", "nk_noodle", "tp_pot", "ah_clock", "st_tree", "tn_bus"]
const AIRY := ["fairstall", "ticketbooth", "bandstand", "gradstage", "pk_bandroof", "bus", "cv_ambulance", "et_truck", "ld_truck", "cx_truck", "rangertruck", "fj_tow", "satvan", "oh_corn", "tn_truck"] # what he sees past, even so, or it's only a truck
const VAST := 200.0 # square metres. Everything up to a shop is smaller
const ROUND := 24.0 # how close a building has to be to be in the way of anything

var _parts := {} # a house -> all that's drawn of it out of doors: [meshes, words, where it stands, how high it goes, what else stands around it, once that's been asked, how far out it hides the ground, and the wings it's made of]
var _whose := {} # a tile -> the house on it
const LOW := 0.7 # how high a building still is when it's down, as in world.gdshaderinc
const BESIDE := 6.0 # how near something has to be for a building to go down for it

var looks_from := Vector3.ZERO # him, or what a scene's looking at
var _built := {} # everything that's part of a building
var _tall := [] # what's of any height out of doors, and not part of a building
var _unseen := {} # what's gone, because it's on the far side of one that's down
var _round := {} # the ones he's near -> how far down it is, 0 to 1
var _going := {} # the same, before it's eased
var _down := {} # whether it's to be down
var _kept := {} # when it last had to be
var _turn := 0
var _clock := 0.0
var _beside: Array[String] = [] # what there is to use near him
var _beside_from := Vector3.INF
var _beside_of := 0
var _round_from := [] # where he was when that was worked out


## Where whatever's behind this spot would be on the ground, the way the game's looked at (Stage.cam).
static func behind(p: Vector3) -> Vector2: return Vector2(p.x, p.z) - Vector2.ONE * p.y * 1.1316


## A person in a building that's down, and he isn't in it: there's no room for them either.
func _tucked(p: Vector3) -> bool:
	var r := room_of(p)
	return r >= 0 and rooms[r].house != inside_house and _round.get(rooms[r].house, 0.0) > 0.0


## Whether there's a building that's down between him and this spot, so that it's black there. edges.gdshader draws that, the same way.
func dark(p: Vector3, most := 1.7, own := "") -> bool:
	if inside_house != "" or aloft.has_area(): return false
	var from := Vector2(looks_from.x, looks_from.z)
	var way := Vector2(p.x, p.z) - from
	if absf(way.x) < 0.001: way.x = 0.001
	if absf(way.y) < 0.001: way.y = 0.001
	for id: String in _round:
		if _round[id] < 0.5 or id == own or not _blocks(id): continue
		for r: Rect2 in _parts[id][6]:
			var a := (r.position - from) / way
			var b := (r.end - from) / way
			var in_ := maxf(maxf(minf(a.x, b.x), minf(a.y, b.y)), 0.0)
			var out_ := minf(minf(maxf(a.x, b.x), maxf(a.y, b.y)), 1.0)
			if (out_ - in_) * way.length() > most and (1.0 - out_) * way.length() < _reach(id) * 2.0: return true
	return false


## How many metres past a building it's quite dark. What's in front of City Hall can't be seen from behind it at all, but a house that
## put half the screen out would be worse than one that's in the way.
func _reach(id: String) -> float:
	return 1000.0 if (_parts[id][2] as Rect2).get_area() > VAST else 4.0


## A lamp post or a tree on the far side would be a black shape across what he can see past it, so it goes, and its shadow too.
func _clear_dark() -> void:
	var unseen := {}
	for id: String in _round:
		if _round[id] < 0.5 or not _blocks(id): continue
		if _parts[id][4] == null: _parts[id][4] = _tall.filter(func(n: Variant) -> bool: return is_instance_valid(n) and (_parts[id][2] as Rect2).grow(20.0).has_point(Vector2(n.position.x, n.position.z)))
		for n: Variant in _parts[id][4]:
			if is_instance_valid(n) and dark(n.position, 1.2, n.get_meta("part", "")): unseen[n] = true
	for k: Array in get_meta("lf_plates", []): # the numbers go from mailbox to mailbox (lf_signs.gd)
		if is_instance_valid(k[0]) and k[0].visible and dark(k[0].position, 1.2): unseen[k[0]] = true
	for n: Variant in _unseen.keys():
		if unseen.has(n): continue
		_unseen.erase(n)
		if is_instance_valid(n): _blot(n, false)
	for n: Node3D in unseen:
		if _unseen.has(n): continue
		_unseen[n] = true
		_blot(n, true)


func _blot(n: Node3D, on: bool) -> void:
	if n is GeometryInstance3D: _unpaint(n, on)
	for m: GeometryInstance3D in n.find_children("*", "GeometryInstance3D", true, false): _unpaint(m, on)


## A stall or a bandstand comes down for him as well, but it's open, and he sees past it.
func _blocks(id: String) -> bool:
	return houses.has(id) or not id.get_slice(" ", 0) in AIRY


## Whether a building hides this spot from the camera, or it's so near to being hidden that it might as well be.
static func covers(r: Rect2, at: Vector3, far: Vector2, over := 0.5) -> bool:
	if at.x >= r.position.x + 0.05 and at.z >= r.position.y + 0.05: return false # it's inside, or it's round the front
	var k := maxf(r.position.x - at.x, r.position.y - at.z) # as far along as it takes to be under it
	return k < (far.x if r.position.x - at.x > r.position.y - at.z else far.y) and r.grow(over).has_point(Vector2(at.x + maxf(k, 0.0), at.z + maxf(k, 0.0)))


## A building near him that has him behind it, or something he can use, goes down until it's only as high as LOW (building.gdshader), and
## comes up again when he's past. It's still in his way: what's on the far side of it is dark meanwhile (Stage._far_side).
## Not when he's indoors: then the one he's in is open, and so are the ones in front of it.
func _see_round(at: Vector3, dt := 0.0) -> void:
	if not sky or key == "quest": return
	if _parts.is_empty(): return
	var film: Node3D = Game.me.stage.watch if Game.me and Game.me.stage and Game.me.place == self else null
	if is_instance_valid(film) and film.is_inside_tree() and Vector2(film.global_position.x - at.x, film.global_position.z - at.z).length() > 4.0: # a scene's looking at something over there
		at = Vector3(film.global_position.x, 0.0, film.global_position.z)
	looks_from = at
	if aloft.has_area(): return _all_up(dt)
	_part(at, dt)
	var now := [inside_house, floori(at.x * 2.0), floori(at.z * 2.0)]
	if now == _round_from: return
	var walked := not _round_from.is_empty() and absi(now[1] - _round_from[1]) < 9 and absi(now[2] - _round_from[2]) < 9
	_round_from = now
	RenderingServer.global_shader_parameter_set("see_round", 1.0 if inside_house == "" else 0.0)
	var measured := false
	for id: String in _parts:
		var r: Rect2 = _parts[id][2]
		var on := inside_house == "" and r.grow(ROUND if _round.has(id) else ROUND - 2.0).has_point(Vector2(at.x, at.z))
		if on == _round.has(id): continue
		if on and walked and _parts[id][3] == 0.0: # finding out how big it is takes a moment, so it's one a frame. They're still far off
			if measured:
				_round_from = [now[0], now[1], now[2], 0] # and the rest next time
				continue
			measured = true
		_swap(id, on, at)
	_clear_dark()
	if inside_house == "" and (_beside_from.distance_to(at) > 2.0 or _beside_of != things.size()):
		_beside_from = at
		_beside_of = things.size()
		_beside.clear()
		for id: String in things:
			var q: Vector3 = things[id].at
			if absf(q.x - at.x) < BESIDE + 2.0 and absf(q.z - at.z) < BESIDE + 2.0 and q.y < 2.0 and not id.begins_with("@"): _beside.append(id)


## How far out it hides the ground, to the west of it and to the north. The top of a roof is over the middle, so it's mostly the walls that
## do that. What only stands on the roof is thin, and doesn't count.
func _hides(id: String) -> Vector2:
	var r: Rect2 = _parts[id][2]
	var wings: Array = _parts[id][6]
	var far := Vector2.ZERO
	for n: Variant in _parts[id][0]:
		if not is_instance_valid(n) or not n is MeshInstance3D or n.mesh == null or n.has_meta("up"): continue
		var xf: Transform3D = n.global_transform
		var box: AABB = xf * (n as MeshInstance3D).get_aabb()
		r = _parts[id][2]
		if wings.size() == 1 and box.end.y * 1.1316 - maxf(box.position.x - r.position.x, 0.0) <= far.x and box.end.y * 1.1316 - maxf(box.position.z - r.position.y, 0.0) <= far.y: continue
		for i in n.mesh.get_surface_count():
			var l: Array = n.mesh.surface_get_arrays(i)
			var kinds: PackedVector2Array = l[Mesh.ARRAY_TEX_UV2] if l[Mesh.ARRAY_TEX_UV2] != null else PackedVector2Array()
			var v: PackedVector3Array = xf * (l[Mesh.ARRAY_VERTEX] as PackedVector3Array)
			for k in v.size():
				var p := v[k]
				if p.y < 1.5: continue
				if wings.size() > 1:
					for q: Rect2 in wings:
						if q.grow(0.3).has_point(Vector2(p.x, p.z)): r = q
				var x := p.y * 1.1316 - maxf(p.x - r.position.x, 0.0)
				var z := p.y * 1.1316 - maxf(p.z - r.position.y, 0.0)
				if x <= far.x and z <= far.y or kinds.size() > k and fposmod(kinds[k].x, 1.0) > 0.1: continue
				far = far.max(Vector2(x, z))
	return far.clamp(Vector2.ZERO, Vector2(9, 9))


## Whether it's to go down: he's behind it, or somebody or something to use is that he's near and could see from there.
## Not for what's farther off, or whole houses would go up and down all along the street.
func _worth_it(id: String, at: Vector3) -> bool:
	return _parts[id][6].any(func(r: Rect2) -> bool: return _wing_worth_it(id, r, at))


func _wing_worth_it(id: String, r: Rect2, at: Vector3) -> bool:
	var is_down: bool = _down.get(id, false)
	var out_: Vector2 = _parts[id][5]
	if covers(r, at, out_ + Vector2.ONE * (0.4 if is_down else -0.5), 1.3 if is_down else 0.6): return true
	var over := 1.2 if is_down else 0.5 # he sees round a corner a little before he's at it, and it doesn't flicker as he stands there
	if at.x > r.position.x + over and at.z > r.position.y + over: return false
	var far := BESIDE + (1.5 if is_down else 0.0)
	for who: String in folk:
		var p: Person = folk[who]
		if is_instance_valid(p) and p.visible and p.speed < 0.1 and p.position.distance_to(at) < far and room_of(p.position) < 0 and covers(r, p.position, out_, 0.0) and clear(at, p.position): return true
	for q: String in _beside:
		if not things.has(q): continue
		var t: Dictionary = things[q]
		if (t.at as Vector3).distance_to(at) < far and covers(r, t.at, out_, 0.0) and (t.has("door") or room_of(t.at) < 0) and clear(at, t.at): return true
	return false


## The buildings near him go down and come up.
func _part(at: Vector3, dt: float) -> void:
	_clock += dt
	if inside_house != "" or _round.is_empty(): return
	var ids := _round.keys()
	_turn = (_turn + 1) % ids.size() # asking about one a frame is plenty
	_ask(ids[_turn], at)
	var moved := false
	for id: String in ids:
		for r: Rect2 in _parts[id][6]:
			if covers(r, at, _parts[id][5] - Vector2.ONE * 0.5, 0.6): _down[id] = true # but he's never out of sight himself
		var want := 1.0 if _down.get(id, false) else 0.0
		if _going.get(id, 0.0) == want: continue
		_going[id] = move_toward(_going.get(id, 0.0), want, dt * 3.6)
		_lower(id)
		moved = true
	if moved:
		_hide_unseen(cell(at), 45)
		_clear_dark()


func _ask(id: String, at: Vector3) -> void:
	var yes := _worth_it(id, at)
	if yes: _kept[id] = _clock
	elif _down.get(id, false) and _clock - float(_kept.get(id, 0.0)) < 0.6: return # not up and down again as he goes by a corner
	_down[id] = yes


## Puts a building as far down as it's got.
func _lower(id: String) -> void:
	_round[id] = smoothstep(0.0, 1.0, _going.get(id, 0.0))
	for n: Variant in _parts[id][0]:
		if is_instance_valid(n): (n as GeometryInstance3D).set_instance_shader_parameter("parted", _round[id])
	var top := lerpf(_parts[id][3], LOW, _round[id])
	for l: Array in _parts[id][1]: # words go as the top gets to them
		if not is_instance_valid(l[0]): continue
		var hides: bool = _round[id] > 0.0 and _middle(l[0]) > top
		if hides != l[1]:
			l[1] = hides
			_unpaint(l[0], hides)


## How high up it is. A picture's node can be down on the floor.
static func _middle(n: GeometryInstance3D) -> float: return n.global_position.y if n is Label3D else (n.global_transform * n.get_aabb()).get_center().y


## Words, and pictures with a paint of their own. Whether they're `visible` is somebody else's business.
func _unpaint(n: GeometryInstance3D, on: bool) -> void:
	if n is Label3D: n.transparency = 1.0 if on else 0.0
	elif n.layers == (1 if on else 0): n.layers = 0 if on else 1


## The ones that are down, or on the way, the nearest first: [where it stands, how far down, which, how far past it it's dark].
func lows() -> Array:
	var l := []
	if inside_house != "": return l
	for id: String in _round:
		if _round[id] > 0.0 and _blocks(id):
			for r: Rect2 in _parts[id][6]: l.append([r, _round[id], hash(id), _reach(id)])
	if l.size() > 1:
		var me := Vector2(looks_from.x, looks_from.z)
		var off := func(r: Rect2) -> float: return me.distance_squared_to(me.clamp(r.position, r.end))
		l.sort_custom(func(a: Array, b: Array) -> bool: return off.call(a[0]) < off.call(b[0]))
	return l.slice(0, 6)


func _swap(id: String, on: bool, at := Vector3.ZERO) -> void:
	if not on:
		for l: Dictionary in [_round, _going, _down, _kept]: l.erase(id)
	elif not _round.has(id):
		if _parts[id][3] == 0.0:
			for n: Variant in _parts[id][0]:
				if is_instance_valid(n) and n.is_inside_tree(): _parts[id][3] = maxf(_parts[id][3], ((n as Node3D).global_transform * (n as GeometryInstance3D).get_aabb()).end.y)
			_parts[id][5] = _hides(id)
		_ask(id, at)
		_going[id] = 1.0 if _down[id] else 0.0
		_round[id] = _going[id]
	var r: Rect2 = _parts[id][2]
	for n: Variant in _parts[id][0]:
		if not is_instance_valid(n): continue
		var m: GeometryInstance3D = n
		m.material_override = Kit.building if on else Kit.solid
		if on: m.set_instance_shader_parameter("stands", Vector4(r.position.x, r.position.y, r.end.x, r.end.y))
		if on: m.set_instance_shader_parameter("tall", _parts[id][3])
		if on and m.has_meta("up"): m.set_instance_shader_parameter("loose", 1.0)
	if on:
		_lower(id)
		return
	for l: Array in _parts[id][1]:
		if l[1] and is_instance_valid(l[0]): _unpaint(l[0], false)
		l[1] = false


## Goes through everything there is once, and gives each building what's its own: walls, roof, doors, signs, and what's on the roof.
func _sort_parts() -> void:
	for id: String in houses:
		var r: Rect2i = houses[id].rect
		if houses[id].o.has("body"): r = Rect2i((houses[id].o.body as Rect2i).position + r.position, (houses[id].o.body as Rect2i).size) # without its yard
		_parts[id] = [[], [], Rect2(r), 0.0, null, Vector2.ZERO, [Rect2(r)]]
		if houses[id].o.get("roof", "gable") not in ["gable", "none"] and not houses[id].o.has("roof_by"): _parts[id][6] = _roofed(id, r) # an L has two
		for x in range(r.position.x, r.end.x + 1):
			for z in range(r.position.y, r.end.y + 1):
				if r.has_point(Vector2i(x, z)) or not _whose.has(Vector2i(x, z)): _whose[Vector2i(x, z)] = id
		for l: Dictionary in houses[id].lines: _parts[id][0].append(l.full)
		if houses[id].roof: _claim(houses[id].roof, id)
	for dd in doors:
		if _parts.has(dd.house): _claim(dd.leaf, dd.house)
	var inside_ := {}
	for q: Array in _indoors: inside_[q[0]] = true
	var late := []
	for l: Array in [get_children(), _still.get_children()]:
		for n: Node in l:
			if inside_.has(n): continue
			if n is Node3D and n.position.y > 0.6: late.append(n) # what hangs on a stall comes after the stall
			else: _sort_part(n)
	for n: Node in late: _sort_part(n)


## One thing that's outside, given to the building it's on. A trailer or a shed is one by itself.
func _sort_part(n: Node) -> void:
	if not n is Node3D or n is Person: return
	var box := AABB()
	if n is GeometryInstance3D: box = (n as Node3D).transform * (n as GeometryInstance3D).get_aabb()
	elif n.get_child_count() == 1 and n.get_child(0) is GeometryInstance3D: # a poster hangs on a node of its own
		box = (n as Node3D).transform * (n.get_child(0) as Node3D).transform * (n.get_child(0) as GeometryInstance3D).get_aabb()
		if box.position.y < 0.6: return
	else: return
	var mid := box.get_center()
	var id: String = _whose.get(Vector2i(floori(mid.x), floori(mid.z)), "")
	if id == "" and box.position.y > 0.6: # it hangs on something: on the back of a house, or on a stall
		id = _whose.get(Vector2i(floori(mid.x + 0.7), floori(mid.z)), _whose.get(Vector2i(floori(mid.x), floori(mid.z + 0.7)), ""))
		for k: String in _parts:
			if id != "": break
			if not houses.has(k) and (_parts[k][2] as Rect2).grow(0.7).has_point(Vector2(mid.x, mid.z)): id = k
	if id != "":
		if box.end.y > LOW: _claim(n, id, box.position.y > 2.4 and box.size.x * box.size.z < 12.0)
		return
	var kind: String = n.get_meta("kind", "")
	var stands: Vector3 = n.get_meta("size", Vector3.ZERO)
	if kind != "rangertruck" and (kind == "" or kind in TREES or kind in SIGHTS or box.end.y < 2.2 or box.position.y > 2.2 or minf(box.size.x, box.size.z) < 1.8) \
			or stands != Vector3.ZERO and minf(stands.x, stands.z) < 1.0: # an umbrella's wide at the top, and there's nobody in it
		if box.end.y > 1.2 and box.position.y < 2.2 and n.get_parent() == _still: _tall.append(n) # not a balloon, which he sees over the roof
		return
	id = "%s %s" % [kind, mid]
	var r := Rect2(box.position.x, box.position.z, box.size.x, box.size.z)
	_parts[id] = [[], [], r, 0.0, null, Vector2.ZERO, [r]]
	n.set_meta("part", id)
	if n.get_parent() == _still: _tall.append(n) # a van's in the way of nothing when a whole building's between them
	_claim(n, id)


## Something put on a building later on. It goes down with it, and comes up with it.
func goes_with(n: Node3D, id: String) -> void:
	if not _parts.has(id): return # it's all being gathered up yet
	_claim(n, id)
	if _round.has(id): _swap(id, true)


func _claim(n: Node, id: String, up := false) -> void: # `up` is for what's on the roof
	_built[n] = true
	if n is Label3D: _parts[id][1].append([n, false])
	elif n is GeometryInstance3D and (n as GeometryInstance3D).material_override == Kit.solid:
		if n in _parts[id][0]: return
		_parts[id][0].append(n)
		if up: n.set_meta("up", true)
	elif n is GeometryInstance3D: _parts[id][1].append([n, false]) # a picture, or a pane of glass
	for q in n.get_children(): _claim(q, id, up)


## He's jumped somewhere else in the same room: looks all the way round at once.
func look_round(at: Vector3) -> void:
	_ray = 0
	_strip = -1
	for i in 8: _look(0.2, at, true)


## Whether he's in a house, with an outside to keep out. `eye` is what a scene is looking at, if it isn't him.
func sheltered(eye := Vector3.INF) -> bool:
	if not sky or key == "quest" or inside < 0 or not houses.has(inside_house): return false
	return eye == Vector3.INF or Rect2(houses[inside_house].rect).grow(0.3).has_point(Vector2(eye.x, eye.z))


## Signs outside can't be read from in here.
func hush(on: bool) -> void:
	if on == _hushed: return
	_hushed = on
	for n: Variant in _writing:
		if is_instance_valid(n): (n as VisualInstance3D).layers = 0 if on else 1


func _find_writing() -> void:
	hush(false)
	_writing.clear()
	_note_writing(self)


## And what's on something that's been put up since. Looking through all of town again would be a hitch.
func _note_writing(on: Node3D) -> void:
	if not sky: return
	for n: Node3D in on.find_children("*", "Label3D", true, false):
		if room_of(n.global_position + n.global_basis.z.normalized() * 0.3) >= 0: continue
		_writing.append(n)
		if _hushed: (n as VisualInstance3D).layers = 0


## Shows this place: its vision map takes over from the last one.
func enter(at: Vector3) -> void:
	inside = -2
	_find_writing()
	_round_from = []
	if sky and key != "quest" and _parts.is_empty(): _sort_parts()
	for id: String in houses:
		_open_house(id, false)
	inside_house = ""
	if sky:
		_img.fill(UNSEEN)
		for n in rooms.size():
			var r: Rect2i = rooms[n].rect
			var dim := SHUT if _open_top(rooms[n].house) else 0
			for z in range(r.position.y, r.end.y):
				for x in range(r.position.x, r.end.x):
					if room_at[tile(x, z)] != n: continue
					var c := _dot(Vector2i(x, z) * 2)
					_img[c] = dim; _img[c + 1] = dim; _img[c + w * 2] = dim; _img[c + w * 2 + 1] = dim
	else:
		_img.fill(0)
	for t in _tex:
		t.update(Image.create_from_data(w * 2, d * 2, false, Image.FORMAT_R8, _img))
	var rs := RenderingServer
	rs.global_shader_parameter_set("vision_a", _tex[1])
	rs.global_shader_parameter_set("vision_b", _tex[0])
	rs.global_shader_parameter_set("vision_rect", Vector4(x0, z0, w, d))
	rs.global_shader_parameter_set("open_sky", 0.85 if sky or key == "moon" else 0.0) # there's no weather up there, but there are roofs
	Seasons.show(self)
	if snow: rs.global_shader_parameter_set("snow_mask", _white)
	_mix = 1.0
	_strip = -1
	_all = true
	if sky: _been_through(at)
	for i in 6: _look(0.2, at, true)


## He starts off inside a house, so he's walked in: whatever part of it opens onto where he is, with no door between, he has seen.
## Without this the room next to him stood empty, after a save, until he'd taken a few steps.
func _been_through(at: Vector3) -> void:
	var r := room_of(at)
	if r < 0: return
	var id: String = rooms[r].house
	var had := {}
	var todo: Array[Vector2i] = [Vector2i(floori(at.x), floori(at.z))]
	while not todo.is_empty():
		var t: Vector2i = todo.pop_back()
		if had.has(t) or not within(t.x, t.y): continue
		var on := room_at[tile(t.x, t.y)]
		if on < 0 or rooms[on].house != id: continue
		had[t] = true
		var c := _dot(t * 2)
		for q: int in [c, c + 1, c + w * 2, c + w * 2 + 1]: _seen_ever[q] = 1
		if not edges.has(Vector3i(t.x, t.y, 0)): todo.append(t + Vector2i(0, -1))
		if not edges.has(Vector3i(t.x, t.y + 1, 0)): todo.append(t + Vector2i(0, 1))
		if not edges.has(Vector3i(t.x, t.y, 1)): todo.append(t + Vector2i(-1, 0))
		if not edges.has(Vector3i(t.x + 1, t.y, 1)): todo.append(t + Vector2i(1, 0))


## Shows everything at once, for pictures and for when he looks from above.
func reveal() -> void:
	RenderingServer.global_shader_parameter_set("see_round", 0.0)
	for q: Array in _indoors:
		if not is_instance_valid(q[0]): continue
		(q[0] as Node3D).visible = true
		for l: Array in q[3]: (l[0] as Label3D).modulate = l[1]
	_img.fill(255)
	for t in _tex:
		t.update(Image.create_from_data(w * 2, d * 2, false, Image.FORMAT_R8, _img))


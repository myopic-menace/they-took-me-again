class_name Person
extends Node3D
## Anyone who walks: people of Pudding Falls and the Vleem. Built from parts, moved by sums.

var look := {}
var alien := false
var pose := "stand": # stand sit lie float panic cower point hold cheer bored asleep type carry
	set(v):
		_sat = v in ["cheer", "point"] and (_sat or pose == "sit")
		pose = v
var _skirt: Node3D
var _lap: Node3D
var _sat := false # cheering in his chair, and not up through it
var speed := 0.0 # metres a second, for the legs
var heed: Node3D = null # who he's listening to: his head goes round to them, as far as a head does
var act := "" # what his hands are doing while he says something, for as long as the line's up: see acting()
var sneaking := false
var talking := 0.0
var puffed := false # out of breath: hands on his knees, if he stops
var crank := 0.0 # on a bicycle (extras/bike.gd): how far round the pedals are
var stood := 0.0 # and how far up off the seat he is
var who := ""
var tall := 1.0
## For somebody who's being drawn in a small game (dolls.gd), and does what the game says and not what his pose does.
var lids := -1.0 # how far open his eyes are, 0 to 1. Below 0 they're his own business
var lift := -1.0 # how far up and out his arms are, 0 to 1
var nod := 0.0 # how far his chin's gone down
var reach: Array = [null, null] # where in the world his hands are: his arms go there, and stretch if they have to
var crouch := 0.0 # how far down on his knees he is, 0 to 1
var knee := 0.0 # and how far up his left knee is, on its own
var bend := Vector3.ZERO # and which way he's leaning (x is forward, z is to the side)
var gaze := Vector2.ZERO # where his head's turned, sideways and down. ZERO is his own business
var gape := -1.0 # how wide his mouth is, 0 to 1. Below 0 it's his own business

var _t := randf() * 10.0
var _hips: Node3D
var _torso: Node3D
var _head: Node3D
var _arm: Array[Node3D] = []
var _fore: Array[Node3D] = []
var _leg: Array[Node3D] = []
var _shin: Array[Node3D] = []
var _eyes: Array[Node3D] = []
var _mouth: Node3D
var _stalks: Array[Node3D] = []
var _hip_y := 0.8
var _turn_to := 0.0
var _turning := false
var _zz: Label3D
var _step := 0.0
signal stepped


static func make(name_: String, l: Dictionary) -> Person:
	var p := Person.new()
	p.who = name_
	p.look = l
	p.alien = blob(l)
	p.tall = l.get("tall", 1.0)
	p.name = name_.validate_node_name()
	p._build()
	return p


## The ones without a neck or a waist. The others from up there ("head": "grey", "guard" or "human") are built like everybody else, from the neck down.
static func blob(l: Dictionary) -> bool: return l.get("alien", false) and not l.has("head")


## Makes the shapes of somebody who looks like that, for when they turn up.
static func get_ready(l: Dictionary) -> void: Person.make("nobody", l).free()


var _ghost := false # seen, a little, through whatever is in front


## Whoever is being played shows as a shape when something hides him.
func show_through() -> void:
	_ghost = true
	for m: MeshInstance3D in find_children("*", "MeshInstance3D", true, false):
		if m.material_override == Kit.solid: m.material_overlay = Kit.ghost


## Everybody in town is made again each time he comes back to it, so the shapes are kept, by how they look.
static var _shapes := {} # str(look) -> their parts, in the order they're made
var _mine: Array
var _nth := 0


func _part(parent: Node3D, at: Vector3, f: Callable) -> Node3D:
	var n := Node3D.new()
	n.position = at
	parent.add_child(n)
	if _nth == 0:
		var key := str(look)
		if not _shapes.has(key): _shapes[key] = []
		_mine = _shapes[key]
	if _nth == _mine.size():
		var m := Kit.Mesher.new()
		f.call(m)
		_mine.append(null if m.v.is_empty() else m.done())
	_nth += 1
	if _mine[_nth - 1] != null:
		var mesh := Kit.show(_mine[_nth - 1])
		mesh.set_instance_shader_parameter("dry", 0.94)
		n.add_child(mesh)
	return n


func _build() -> void:
	_nth = 0
	if alien:
		_build_vleem()
	elif look.has("goose"):
		_build_goose()
	elif look.has("sock"):
		_build_sock()
	elif look.has("cube"):
		_build_cube()
	else:
		_build_human()
	scale = Vector3.ONE * tall


## What's worn under a coat stays inside it: everything so far is taken in at the back and the sides. The front is open.
func _tuck(m: Kit.Mesher) -> void:
	if not look.has("coat"): return
	for i in m.v.size():
		var p := m.v[i]
		var back := clampf((0.12 - p.z) / 0.12, 0.0, 1.0) # none of it in front, all of it from his middle back
		p.x *= lerpf(1.0, 0.8, back)
		if p.z < 0.0: p.z *= 0.6
		m.v[i] = p


## How far out he comes in front, at a spot on his chest, belly or lap. Nothing there: far behind him.
func _front(x: float, y: float) -> float:
	var out := -1.0
	if alien:
		var w: float = look.get("wide", 1.0)
		if look.has("coat"): return _round(x, lerpf(0.42 * w, 0.24, clampf((y + 0.14) / 0.94, 0.0, 1.0)), -0.02)
		out = maxf(_bulge(x, y, Vector3(0, 0.2, 0), Vector3(0.36 * w, 0.34, 0.33 * w)), _bulge(x, y, Vector3(0, 0.18, 0.09), Vector3(0.27 * w, 0.25, 0.27 * w)))
		if y > 0.28: out = maxf(out, _round(x, lerpf(0.34 * w, 0.17, minf((y - 0.28) / 0.52, 1.0)), 0.0))
		return out
	var b: float = look.get("belly", 0.0)
	out = maxf(_slab(x, y - 0.27, Vector3(0.42 + b * 0.08, 0.54, 0.25 + b * 0.06), 0.12), _slab(x, y + 0.06, Vector3(0.36 + b * 0.12, 0.22, 0.24 + b * 0.1), 0.1))
	if b > 0.0: out = maxf(out, _bulge(x, y, Vector3(0, 0.14, 0.05), Vector3(0.235 + b * 0.08, 0.21, 0.13 + b * 0.16)))
	if look.has("dress") and y < -0.02: out = maxf(out, _round(x, lerpf(0.27 + b * 0.05, 0.18 + b * 0.06, clampf((y + 0.44) / 0.42, 0.0, 1.0)), 0.0))
	return out


static func _bulge(x: float, y: float, p: Vector3, r: Vector3) -> float: # a ball
	var k := 1.0 - pow((x - p.x) / r.x, 2) - pow((y - p.y) / r.y, 2)
	return p.z + r.z * sqrt(k) if k > 0.0 else -1.0


static func _round(x: float, r: float, z: float) -> float: # a cone
	return z + sqrt(r * r - x * x) if absf(x) < r else -1.0


static func _slab(x: float, y: float, s: Vector3, r: float) -> float: # a rounded box
	var k := 1.0 - pow(maxf(absf(x) - s.x / 2 + r, 0.0) / r, 2) - pow(maxf(absf(y) - s.y / 2 + r, 0.0) / r, 2)
	return s.z / 2 - r + r * sqrt(k) if k > 0.0 else -1.0


## What an outfit wants him to have in his hand. It hangs at his side, and it comes up when he does.
func _holding(m: Kit.Mesher) -> void:
	match look.get("holds", ""):
		"clipboard": m.box(Vector3(0.045, -0.27, 0.05), Vector3(0.018, 0.3, 0.22), Color("8a5a34")).box(Vector3(0.057, -0.28, 0.05), Vector3(0.008, 0.25, 0.19), Color("f8f6ee")).box(Vector3(0.06, -0.135, 0.05), Vector3(0.02, 0.03, 0.09), Color("b8bcc4"))
		"purse": m.soft(Vector3(0.03, -0.46, 0.02), Vector3(0.1, 0.18, 0.26), 0.03, Color("6a2e34")).bar(Vector3(0.03, -0.38, -0.08), Vector3(0.0, -0.27, 0.0), 0.012, Color("6a2e34")).bar(Vector3(0.03, -0.38, 0.12), Vector3(0.0, -0.27, 0.04), 0.012, Color("6a2e34")).box(Vector3(0.085, -0.4, 0.02), Vector3(0.012, 0.035, 0.05), Color("e0c060"))
		"parcel": m.box(Vector3(0.0, -0.36, 0.05), Vector3(0.18, 0.2, 0.28), Color("b88a54"), 9).box(Vector3(0.0, -0.36, 0.05), Vector3(0.186, 0.205, 0.05), Color("dcc48c")).box(Vector3(0.095, -0.34, 0.12), Vector3(0.006, 0.07, 0.09), Color("f8f6ee"))
		"flashlight": m.at(Vector3(0.0, -0.28, 0.08), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.026, 0.026, 0.2, Color("26262c"), 0, 0, 10).cyl(Vector3(0, 0.11, 0), 0.03, 0.045, 0.05, Color("3a3a44"), 0, 0, 12).at().ball(Vector3(0, -0.28, 0.24), Vector3(0.038, 0.038, 0.012), Color("ffe8a0"), 0, 0.8)


## Cloth that lies on his front and hangs from wherever he sticks out the most: an apron, a tie, a strap, a print.
func _drape(m: Kit.Mesher, mid: Vector2, s: Vector2, col: Color, pat := 0, lift := 0.014) -> void:
	var nx := maxi(1, ceili(s.x / 0.05))
	var ny := maxi(1, ceili(s.y / 0.04))
	var rows: Array[PackedVector3Array] = []
	for j in ny + 1:
		var row := PackedVector3Array()
		for i in nx + 1:
			var x := mid.x + s.x * (float(i) / nx - 0.5)
			var y := mid.y + s.y * (0.5 - float(j) / ny)
			var z := _front(x, y) + lift
			if z < -0.5: z = maxf(_front(x * 0.7, y - 0.05), 0.06) + lift # off the edge of somebody thin
			if j > 0: z = maxf(z, rows[j - 1][i].z - 0.012)
			row.append(Vector3(x, y, z))
		rows.append(row)
	var back := Vector3(0, 0, -0.035)
	for j in ny:
		for i in nx:
			var a := rows[j + 1][i]
			m.quad(a, rows[j + 1][i + 1], rows[j][i + 1], rows[j][i], col, pat, 0.0, Vector2(a.x, a.y))
		m.quad(rows[j + 1][0] + back, rows[j + 1][0], rows[j][0], rows[j][0] + back, col)
		m.quad(rows[j + 1][nx], rows[j + 1][nx] + back, rows[j][nx] + back, rows[j][nx], col)
	for i in nx:
		m.quad(rows[ny][i] + back, rows[ny][i + 1] + back, rows[ny][i + 1], rows[ny][i], col)
		m.quad(rows[0][i], rows[0][i + 1], rows[0][i + 1] + back, rows[0][i] + back, col)


func _c(k: String, d: String) -> Color:
	return Color(look.get(k, d))


func _build_human() -> void:
	var skin := _c("skin", "e0ac8c")
	var top := _c("top", "5a6a7a")
	var pants := _c("legs", "4a4a55")
	var shoe := _c("shoes", "2a2624")
	var hair := _c("hair", "4a3222")
	var belly: float = look.get("belly", 0.0)
	var shorts: bool = look.get("shorts", false)
	var dress: bool = look.has("dress")
	var pat: int = look.get("pat", 15)
	var afar: bool = look.get("head", "") in ["grey", "guard"]
	_hip_y = 0.78
	_hips = _part(self, Vector3(0, _hip_y, 0), func(m: Kit.Mesher) -> void:
		m.soft(Vector3(0, 0.02, 0), Vector3(0.36 + belly * 0.12, 0.22, 0.24 + belly * 0.1), 0.1, _c("dress", "5a6a7a") if dress else pants, 15)
		_tuck(m))
	if dress:
		_skirt = _part(_hips, Vector3.ZERO, func(m: Kit.Mesher) -> void:
			m.cyl(Vector3(0, -0.36, 0), 0.27 + belly * 0.05, 0.18 + belly * 0.06, 0.42, _c("dress", "5a6a7a"), pat, 0, 14)
			_tuck(m))
		_lap = _part(_hips, Vector3.ZERO, func(m: Kit.Mesher) -> void: # it goes over the knees when she sits, and not through the chair
			m.soft(Vector3(0, -0.01, 0.17), Vector3(0.42 + belly * 0.08, 0.22, 0.52), 0.1, _c("dress", "5a6a7a"), pat)
			m.soft(Vector3(0, -0.14, 0.39), Vector3(0.4 + belly * 0.07, 0.34, 0.14), 0.06, _c("dress", "5a6a7a"), pat))
		_lap.visible = false
	_torso = _part(_hips, Vector3(0, 0.08, 0), func(m: Kit.Mesher) -> void:
		var tc := _c("dress", "5a6a7a") if dress else top
		m.soft(Vector3(0, 0.27, 0), Vector3(0.42 + belly * 0.08, 0.54, 0.25 + belly * 0.06), 0.12, tc, pat)
		if belly > 0.0:
			m.ball(Vector3(0, 0.14, 0.05), Vector3(0.235 + belly * 0.08, 0.21, 0.13 + belly * 0.16), tc, pat)
		_tuck(m)
		if look.has("print"):
			_drape(m, Vector2(0, 0.31), Vector2(0.18, 0.13), _c("print", "8affc8"))
			_drape(m, Vector2(0, 0.33), Vector2(0.09, 0.05), Color("2a3a34"), 0, 0.02)
			_drape(m, Vector2(0, 0.315), Vector2(0.05, 0.1), Color("2a3a34"), 0, 0.022)
		if look.has("coat"):
			var cc := _c("coat", "2a2a2e")
			m.soft(Vector3(0, 0.28, -0.035), Vector3(0.5 + belly * 0.1, 0.6, 0.27 + belly * 0.06), 0.12, cc, 15)
			for x: float in [-1.0, 1.0]:
				m.at(Vector3(x * (0.17 + belly * 0.05), 0.2, 0.1 + belly * 0.05), Vector3(0, x * 16, x * -4)).soft(Vector3(0, 0, 0), Vector3(0.12, 0.62, 0.08), 0.04, cc, 15).at()
			m.cyl(Vector3(0, -0.52, -0.05), 0.32 + belly * 0.06, 0.22 + belly * 0.06, 0.56, cc, 15, 0, 14)
		if look.has("vest"): # over the shirt, and open down the middle
			var vc := _c("vest", "e8f040")
			var strip := _c("strips", "f4f4ec")
			var bw := 0.42 + belly * 0.08
			m.soft(Vector3(0, 0.27, -0.035), Vector3(bw + 0.05, 0.56, 0.25 + belly * 0.06), 0.11, vc, 0, 0.1).ball(Vector3(0, 0.14, -0.02), Vector3(0.245 + belly * 0.085, 0.215, 0.14 + belly * 0.05), vc, 0, 0.1)
			for x: float in [-1.0, 1.0]:
				_drape(m, Vector2(x * 0.125, 0.2), Vector2(0.15, 0.56), vc, 0, 0.022)
				if look.has("strips"): _drape(m, Vector2(x * 0.125, 0.2), Vector2(0.045, 0.56), strip, 0, 0.03)
			if look.has("strips"):
				for x: float in [-1.0, 1.0]: _drape(m, Vector2(x * 0.125, 0.12), Vector2(0.15, 0.055), strip, 0, 0.032)
				m.box(Vector3(0, 0.12, -0.165 - belly * 0.045), Vector3(bw - 0.1, 0.055, 0.03), strip)
				for x: float in [-1.0, 1.0]: m.box(Vector3(x * 0.125, 0.32, -0.158 - belly * 0.03), Vector3(0.045, 0.36, 0.02), strip)
		if look.has("apron"):
			_drape(m, Vector2(0, 0.12), Vector2(0.3, 0.5), _c("apron", "e8e0d0"), 15, 0.024)
		if look.has("bib"): # an apron that goes all the way up, with a name on it. Not his
			for x: float in [-0.1, 0.1]: _drape(m, Vector2(x, 0.42), Vector2(0.035, 0.2), _c("bib", "3a7a4a").darkened(0.15), 0, 0.022)
			_drape(m, Vector2(0, 0.25), Vector2(0.26, 0.22), _c("bib", "3a7a4a"), 15, 0.024)
			_drape(m, Vector2(0, 0.0), Vector2(0.4, 0.34), _c("bib", "3a7a4a"), 15, 0.026)
			_drape(m, Vector2(0.07, 0.29), Vector2(0.09, 0.05), Color("f8f4ea"), 0, 0.034)
		if look.has("steth"):
			for x: float in [-1.0, 1.0]: _drape(m, Vector2(x * 0.085, 0.38), Vector2(0.022, 0.26), Color("2a2c34"), 0, 0.03)
			_drape(m, Vector2(0, 0.25), Vector2(0.18, 0.022), Color("2a2c34"), 0, 0.03)
			m.ball(Vector3(0.085, 0.2, _front(0.085, 0.2) + 0.035), Vector3(0.035, 0.035, 0.015), Color("c8d0d8"), 0, 0.15)
		if look.has("bow"):
			for x: float in [-1.0, 1.0]: m.at(Vector3(x * 0.042, 0.495, _front(0, 0.46) + 0.03), Vector3(0, 0, x * 8)).box(Vector3.ZERO, Vector3(0.062, 0.058, 0.03), _c("bow", "16161c")).at()
			m.box(Vector3(0, 0.495, _front(0, 0.46) + 0.036), Vector3(0.026, 0.03, 0.035), _c("bow", "16161c").lightened(0.12))
		if look.has("camera"): # around his neck
			for x: float in [-1.0, 1.0]: _drape(m, Vector2(x * 0.09, 0.36), Vector2(0.022, 0.26), Color("3a2c24"), 0, 0.022)
			var cz := _front(0, 0.2) + 0.05
			m.box(Vector3(0, 0.2, cz), Vector3(0.17, 0.11, 0.07), Color("26262c")).box(Vector3(0, 0.265, cz), Vector3(0.06, 0.03, 0.05), Color("b8bcc4"))
			m.at(Vector3(0, 0.195, cz + 0.05), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.042, 0.042, 0.05, Color("14141a"), 0, 0, 14).at().ball(Vector3(0, 0.195, cz + 0.075), Vector3(0.03, 0.03, 0.01), Color("7ab8d8"), 0, 0.2)
		if look.has("badge"):
			m.ball(Vector3(0.11, 0.38, _front(0.11, 0.38) + 0.006), Vector3(0.035, 0.045, 0.02), Color("d8b83a"), 0, 0.3)
		if look.has("tie"):
			_drape(m, Vector2(0, 0.33), Vector2(0.06, 0.32), _c("tie", "a83a32"), 0, 0.018)
		if look.has("scarf"):
			var c := _c("scarf", "e0a030")
			m.cyl(Vector3(0, 0.47, 0.0), 0.16, 0.125, 0.1, c, 15, 0, 14)
			_drape(m, Vector2(0.08, 0.31), Vector2(0.09, 0.36), c, 15, 0.034)
			_drape(m, Vector2(0.08, 0.16), Vector2(0.09, 0.035), c.lightened(0.35), 0, 0.04)
		if look.has("satchel"):
			var c := _c("satchel", "7a4a2a")
			m.bar(Vector3(0.12, 0.585, 0.02), Vector3(0.1, 0.46, 0.165), 0.018, c, 0, 0, 5).bar(Vector3(0.1, 0.46, 0.165), Vector3(-0.27, -0.02, 0.16), 0.018, c, 0, 0, 5).bar(Vector3(0.12, 0.585, 0.02), Vector3(-0.27, -0.02, -0.16), 0.018, c, 0, 0, 5)
			m.soft(Vector3(-0.31, -0.13, 0.02), Vector3(0.1, 0.22, 0.32), 0.03, c, 15).box(Vector3(-0.365, -0.08, 0.02), Vector3(0.012, 0.11, 0.3), c.darkened(0.15)).box(Vector3(-0.29, 0.005, 0.02), Vector3(0.05, 0.08, 0.22), Color("efe6cc"))
		if look.has("lanyard"):
			for x: float in [-1.0, 1.0]: _drape(m, Vector2(x * 0.075, 0.38), Vector2(0.02, 0.24), _c("lanyard", "e8c84a"), 0, 0.022)
			_drape(m, Vector2(0, 0.17), Vector2(0.11, 0.13), Color("f0ece0"), 0, 0.03)
			_drape(m, Vector2(0, 0.185), Vector2(0.06, 0.06), skin.darkened(0.2), 0, 0.036)
		if look.has("straps"):
			for x: float in [-0.12, 0.12]:
				_drape(m, Vector2(x, 0.3), Vector2(0.05, 0.42), _c("straps", "3a4a6a")))
	if afar: _head_from_afar(skin, hair)
	else: _head = _part(_torso, Vector3(0, 0.58, 0), func(m: Kit.Mesher) -> void:
		var jowl: float = look.get("jowl", 0.0)
		m.cyl(Vector3(0, -0.08, 0), 0.075 + jowl * 0.03, 0.07, 0.12, skin)
		m.soft(Vector3(0, 0.15, 0.01), Vector3(0.27 + jowl * 0.04, 0.31, 0.28), 0.12, skin)
		if jowl > 0.0:
			m.ball(Vector3(0, 0.05, 0.03), Vector3(0.14 + jowl * 0.02, 0.075, 0.125), skin)
		m.ball(Vector3(0, 0.135, 0.16), Vector3(0.032, 0.035, 0.035), skin.darkened(0.08))
		for x: float in [-1.0, 1.0]:
			m.ball(Vector3(x * 0.14, 0.14, 0), Vector3(0.025, 0.045, 0.035), skin.darkened(0.06))
			m.box(Vector3(x * 0.062, 0.235, 0.148), Vector3(0.065, 0.017, 0.02), hair.darkened(0.2))
		match look.get("beard", ""):
			"neck":
				# round the edge of it all, from one ear to the other, with his chin left out. He believes that looks best
				m.ball(Vector3(0, 0.042, 0.03), Vector3(0.147 + jowl * 0.022, 0.08, 0.13), hair, 6)
				m.ball(Vector3(0, 0.052, 0.055), Vector3(0.078, 0.042, 0.108), skin)
				m.ball(Vector3(0, 0.015, 0.045), Vector3(0.135, 0.06, 0.115), hair, 6)
				m.ball(Vector3(0, -0.04, 0.04), Vector3(0.1, 0.05, 0.09), hair, 6)
				for x: float in [-1.0, 1.0]:
					m.box(Vector3(x * (0.127 + jowl * 0.02), 0.1, 0.03), Vector3(0.03, 0.12, 0.09), hair, 6)
				m.box(Vector3(0, 0.095, 0.155), Vector3(0.11, 0.014, 0.015), hair.lightened(0.1))
			"full":
				m.ball(Vector3(0, 0.03, 0.06), Vector3(0.15, 0.12, 0.12), hair, 6)
			"stubble":
				m.ball(Vector3(0, 0.05, 0.035), Vector3(0.137, 0.09, 0.115), skin.lerp(hair, 0.35))
			"wisp": # he's growing one. It's early days
				for i in 6: m.bar(Vector3((i - 2.5) * 0.022, 0.104, 0.162), Vector3((i - 2.5) * 0.027, 0.086, 0.166), 0.0045, hair)
			"tache":
				m.soft(Vector3(0, 0.095, 0.16), Vector3(0.19, 0.055, 0.045), 0.022, hair)
				for x: float in [-0.085, 0.085]: m.ball(Vector3(x, 0.08, 0.15), Vector3(0.025, 0.03, 0.025), hair, 0, 0, 4, 6)
		if look.has("ears"): # they came with the costume, or they didn't
			for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.13, 0.14, 0), Vector3(x * 0.27, 0.23, -0.04), 0.04, skin, 0, 0, 7, 0.006)
		if look.has("third"): m.ball(Vector3(0, 0.265, 0.137), Vector3(0.03, 0.027, 0.016), Color("f0d878"), 0, 0.06, 5, 9).ball(Vector3(0, 0.265, 0.151), Vector3(0.012, 0.015, 0.007), Color("1a1618"), 0, 0, 4, 6)
		match look.get("hair_style", "short"):
			"short":
				m.ball(Vector3(0, 0.24, -0.025), Vector3(0.15, 0.1, 0.15), hair)
				m.soft(Vector3(0, 0.17, -0.08), Vector3(0.28, 0.2, 0.15), 0.06, hair)
			"pony": # long, thin and proud of it
				m.ball(Vector3(0, 0.24, -0.025), Vector3(0.15, 0.1, 0.15), hair)
				m.soft(Vector3(0, 0.13, -0.09), Vector3(0.3, 0.28, 0.14), 0.06, hair)
				m.bar(Vector3(0, 0.12, -0.16), Vector3(0.02, -0.2, -0.2), 0.045, hair, 0, 0, 7, 0.015)
			"bun":
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.155, 0.11, 0.155), hair)
				m.ball(Vector3(0, 0.34, -0.09), Vector3(0.09, 0.08, 0.09), hair)
				m.soft(Vector3(0, 0.14, -0.08), Vector3(0.29, 0.2, 0.14), 0.06, hair)
			"curlers":
				m.ball(Vector3(0, 0.22, -0.02), Vector3(0.155, 0.11, 0.155), hair)
				for i in 9:
					var a := i * TAU / 6
					var y := 0.3 if i < 6 else 0.35
					var r := 0.12 if i < 6 else 0.05
					m.at(Vector3(cos(a) * r, y, sin(a) * r - 0.03), Vector3(0, -rad_to_deg(a), 90)).cyl(Vector3(0, -0.045, 0), 0.034, 0.034, 0.09, Color("e88aa8") if i % 2 else Color("8ac0d8"), 0, 0, 7).at()
				for x: float in [-1.0, 1.0]: # and down both sides, with her own hair round them
					for i in 3:
						m.ball(Vector3(x * 0.145, 0.24 - i * 0.075, -0.03 - (i % 2) * 0.03), Vector3(0.05, 0.05, 0.06), hair.lightened(0.05 * (i % 2)), 0, 0, 5, 7)
						m.at(Vector3(x * 0.175, 0.24 - i * 0.075, 0.0 - (i % 2) * 0.03), Vector3(90, 0, 0)).cyl(Vector3(0, -0.04, 0), 0.03, 0.03, 0.08, Color("8ac0d8") if (i + int(x)) % 2 else Color("e88aa8"), 0, 0, 7).at()
			"long":
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.16, 0.12, 0.16), hair)
				m.soft(Vector3(0, 0.05, -0.08), Vector3(0.31, 0.42, 0.14), 0.06, hair)
			"waves": # it's got a mind of its own
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.165, 0.095 if look.has("hat") else 0.125, 0.165), hair)
				m.soft(Vector3(0, 0.05, -0.09), Vector3(0.33, 0.42, 0.14), 0.06, hair)
				for x: float in [-1.0, 1.0]:
					for i in 5: m.ball(Vector3(x * (0.155 + (i % 2) * 0.022), 0.23 - i * 0.085, -0.02 - (i % 2) * 0.03), Vector3(0.05, 0.062, 0.075), hair.lightened(0.07 * (i % 2)), 0, 0, 5, 7)
				if not look.has("hat"): m.ball(Vector3(-0.07, 0.31, 0.07), Vector3(0.09, 0.045, 0.07), hair.lightened(0.07))
			"braids":
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.16, 0.12, 0.16), hair).soft(Vector3(0, 0.14, -0.08), Vector3(0.3, 0.24, 0.14), 0.06, hair)
				for x: float in [-1.0, 1.0]:
					for i in 6: m.ball(Vector3(x * (0.165 - i * 0.004), 0.1 - i * 0.058, 0.03 + i * 0.012), Vector3(0.036, 0.038, 0.036), hair.lightened(0.08 * (i % 2)), 0, 0, 5, 6)
					m.ball(Vector3(x * 0.145, -0.24, 0.1), Vector3(0.022, 0.018, 0.022), Color("e8b83a"), 0, 0, 4, 6)
			"locs":
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.162, 0.125, 0.162), hair).soft(Vector3(0, 0.1, -0.09), Vector3(0.3, 0.3, 0.12), 0.05, hair)
				for i in 10:
					var a := PI * 0.98 + i * PI * 1.04 / 9
					m.bar(Vector3(cos(a) * 0.155, 0.26, sin(a) * 0.13), Vector3(cos(a) * 0.18, -0.16 + (i % 3) * 0.03, sin(a) * 0.15), 0.024, hair.lightened(0.07 * (i % 2)), 0, 0, 5, 0.018)
			"tail": # tied up high, so it goes everywhere he... everywhere she goes
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.158, 0.118, 0.158), hair).soft(Vector3(0, 0.15, -0.08), Vector3(0.29, 0.2, 0.14), 0.06, hair)
				m.ball(Vector3(0.05, 0.33, -0.11), Vector3(0.06, 0.05, 0.06), hair).bar(Vector3(0.07, 0.33, -0.13), Vector3(0.19, 0.2, -0.14), 0.055, hair, 0, 0, 7, 0.07).bar(Vector3(0.19, 0.2, -0.14), Vector3(0.2, -0.1, -0.11), 0.07, hair.lightened(0.05), 0, 0, 7, 0.02)
			"updo": # all of it's up there on purpose
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.165, 0.12, 0.165), hair).soft(Vector3(0, 0.14, -0.08), Vector3(0.3, 0.22, 0.14), 0.06, hair)
				for i in 8: m.ball(Vector3(cos(i * TAU / 8) * 0.1, 0.35 + (i % 2) * 0.02, sin(i * TAU / 8) * 0.09 - 0.04), Vector3(0.075, 0.065, 0.075), hair.lightened(0.07 * (i % 2)), 0, 0, 5, 7)
				m.ball(Vector3(0, 0.42, -0.04), Vector3(0.1, 0.06, 0.09), hair.lightened(0.04))
				for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.15, 0.22, 0.05), Vector3(x * 0.155, 0.08, 0.06), 0.018, hair, 0, 0, 5, 0.006)
			"tufts": # what's left has moved to the sides
				m.soft(Vector3(0, 0.14, -0.06), Vector3(0.3, 0.13, 0.2), 0.05, hair)
				for x: float in [-1.0, 1.0]:
					for i in 4: m.ball(Vector3(x * (0.143 + (i % 2) * 0.012), 0.1 + i * 0.038, -0.01 - (i % 3) * 0.04), Vector3(0.045, 0.04, 0.05), hair.lightened(0.07 * (i % 2)), 0, 0, 5, 6)
			"spike":
				for i in 7:
					var a := i * TAU / 7
					m.bar(Vector3(cos(a) * 0.08, 0.25, sin(a) * 0.08), Vector3(cos(a) * 0.14, 0.38, sin(a) * 0.13), 0.05, hair, 0, 0, 5, 0.005)
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.15, 0.09, 0.15), hair)
			"beehive":
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.165, 0.12, 0.165), hair).soft(Vector3(0, 0.14, -0.08), Vector3(0.31, 0.22, 0.15), 0.06, hair)
				for i in 5: m.ball(Vector3(0, 0.32 + i * 0.075, -0.04), Vector3(0.165 - i * 0.022, 0.06, 0.165 - i * 0.022), hair.lightened(0.05 * (i % 2)))
			"afro":
				m.ball(Vector3(0, 0.25, -0.05), Vector3(0.27, 0.24, 0.24), hair, 15)
			"layers": # you can't get this anywhere else
				for i in 4:
					m.ball(Vector3(0, 0.27 - i * 0.05, -0.04), Vector3(0.165 + i * 0.022, 0.075, 0.15 + i * 0.012), hair.lightened(0.07 * (i % 2)))
				for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.15, 0.24, 0.05), Vector3(x * 0.23, 0.04, 0.0), 0.05, hair.lightened(0.06), 0, 0, 7, 0.03).ball(Vector3(x * 0.24, 0.05, 0.01), Vector3(0.05, 0.03, 0.05), hair.lightened(0.1))
				m.bar(Vector3(-0.1, 0.29, 0.1), Vector3(0.1, 0.33, 0.12), 0.05, hair.lightened(0.1), 0, 0, 7)
			"swan":
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.165, 0.11, 0.165), hair).ball(Vector3(0, 0.37, -0.06), Vector3(0.18, 0.1, 0.25), hair)
				for x: float in [-1.0, 1.0]: m.ball(Vector3(x * 0.15, 0.43, -0.12), Vector3(0.04, 0.12, 0.22), hair)
				m.bar(Vector3(0, 0.38, 0.12), Vector3(0, 0.6, 0.2), 0.045, hair).bar(Vector3(0, 0.6, 0.2), Vector3(0, 0.7, 0.14), 0.045, hair).ball(Vector3(0, 0.71, 0.18), Vector3(0.055, 0.05, 0.08), hair).bar(Vector3(0, 0.7, 0.24), Vector3(0, 0.67, 0.33), 0.025, Color("e8902a"), 0, 0, 6, 0.008)
				for x: float in [-1.0, 1.0]: m.ball(Vector3(x * 0.045, 0.73, 0.21), Vector3(0.012, 0.012, 0.012), Color.BLACK)
			"tower":
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.155, 0.1, 0.155), hair)
				for i in 9: m.box(Vector3(0, 0.33 + i * 0.1, -0.03), Vector3(0.27 - i * 0.02, 0.09, 0.27 - i * 0.02), hair.lightened(0.09 * (i % 2)))
				m.bar(Vector3(0, 1.2, -0.03), Vector3(0, 1.4, -0.03), 0.02, hair).ball(Vector3(0, 1.41, -0.03), Vector3(0.03, 0.03, 0.03), Color("ff4a3a"), 0, 1.6)
			"ring":
				m.soft(Vector3(0, 0.15, -0.05), Vector3(0.3, 0.12, 0.2), 0.05, hair)
			"neck": # down to the collar
				m.ball(Vector3(0, 0.23, -0.02), Vector3(0.16, 0.12, 0.16), hair)
				m.soft(Vector3(0, 0.12, -0.07), Vector3(0.31, 0.26, 0.15), 0.06, hair)
			"messy":
				m.ball(Vector3(0, 0.24, -0.025), Vector3(0.155, 0.1, 0.155), hair).soft(Vector3(0, 0.17, -0.08), Vector3(0.29, 0.2, 0.15), 0.06, hair)
				for i in 8: m.ball(Vector3(cos(i * 2.4) * 0.1, 0.3 + (i % 3) * 0.015, sin(i * 2.4) * 0.1 - 0.03), Vector3(0.055, 0.045, 0.055), hair.lightened(0.05 * (i % 2)))
			"curl":
				m.ball(Vector3(0, 0.23, -0.03), Vector3(0.155, 0.11, 0.15), hair)
				for i in range(6 if look.has("hat") else 0, 14): m.ball(Vector3(cos(i * 2.4) * (0.09 + i * 0.0045), 0.315 - i * 0.012, minf(sin(i * 2.4) * (0.09 + i * 0.0045), 0.05) - 0.03), Vector3(0.055, 0.055, 0.055), hair.lightened(0.05 * (i % 2)))
		if look.has("glasses"):
			for x: float in [-1.0, 1.0]:
				for i in 8:
					var a := i * TAU / 8
					var b := (i + 1) * TAU / 8
					m.bar(Vector3(x * 0.067 + cos(a) * 0.056, 0.185 + sin(a) * 0.056, 0.17), Vector3(x * 0.067 + cos(b) * 0.056, 0.185 + sin(b) * 0.056, 0.17), 0.009, _c("glasses", "22222a"), 0, 0, 4)
				m.bar(Vector3(x * 0.115, 0.19, 0.165), Vector3(x * 0.14, 0.19, 0), 0.008, _c("glasses", "22222a"), 0, 0, 4)
			m.box(Vector3(0, 0.19, 0.172), Vector3(0.03, 0.012, 0.01), _c("glasses", "22222a"))
		_hat(m, look.get("hat", ""), 0.27))
	if look.get("hat", "") in ["fishbowl", "bowl"]:
		_glass()
	for x: float in [] if afar else [-1.0, 1.0]:
		_eye(_head, Vector3(x * 0.065, 0.185, 0.158), 0.034 if look.has("glasses") else 0.029, 0.016)
	if not afar: _mouth = _part(_head, Vector3(0, 0.07, 0.146), func(m: Kit.Mesher) -> void: m.box(Vector3.ZERO, Vector3(0.075, 0.016, 0.03), Color("7a3a36")))
	var sleeve := _c("coat", "2a2a2e") if look.has("coat") else (_c("dress", "5a6a7a") if dress else top)
	for x: float in [-1.0, 1.0]:
		var a := _part(_torso, Vector3(x * (0.245 + belly * 0.05), 0.46, 0), func(m: Kit.Mesher) -> void:
			m.soft(Vector3(0, -0.13, 0), Vector3(0.13, 0.32, 0.14), 0.06, sleeve, 15))
		_arm.append(a)
		_fore.append(_part(a, Vector3(0, -0.27, 0), func(m: Kit.Mesher) -> void:
			m.soft(Vector3(0, -0.1, 0), Vector3(0.1, 0.26, 0.11), 0.05, sleeve if look.has("coat") or look.get("sleeves", true) else skin, 15)
			m.ball(Vector3(0, -0.25, 0.01), Vector3(0.05, 0.06, 0.055), _c("gloves", "f4f0e0") if look.has("gloves") else skin)
			if x > 0.0: _holding(m)))
		var l := _part(_hips, Vector3(x * 0.1, -0.02, 0), func(m: Kit.Mesher) -> void:
			m.soft(Vector3(0, -0.19, 0), Vector3(0.17, 0.4, 0.18), 0.07, skin if dress else pants, 15))
		_leg.append(l)
		_shin.append(_part(l, Vector3(0, -0.37, 0), func(m: Kit.Mesher) -> void:
			var bare := shorts or dress
			m.soft(Vector3(0, -0.15, 0), Vector3(0.13, 0.34, 0.14), 0.05, skin if bare else pants, 15)
			if look.has("socks") and not (x > 0.0 and look.has("one_sock")):
				m.soft(Vector3(0, -0.24, 0), Vector3(0.14, 0.2, 0.15), 0.05, _c("socks", "e8e4d8"), 15)
			if look.has("sandals"):
				m.soft(Vector3(0, -0.355, 0.05), Vector3(0.12, 0.08, 0.25), 0.035, skin if x > 0.0 and look.has("one_sock") else _c("socks", "e8e4d8"))
				m.box(Vector3(0, -0.385, 0.05), Vector3(0.14, 0.03, 0.28), Color("5a3c26"))
				m.box(Vector3(0, -0.33, 0.09), Vector3(0.135, 0.05, 0.05), Color("5a3c26"))
			else:
				m.soft(Vector3(0, -0.355, 0.045), Vector3(0.13, 0.1, 0.27), 0.045, shoe)))


## A head from up there, on shoulders like anybody's. "grey" is the one off all the posters. "guard" has one eye, and it's on duty.
func _head_from_afar(skin: Color, hair: Color) -> void:
	var guard: bool = look.head == "guard"
	var spot := skin.darkened(0.25)
	var bc := _c("beard_c", "2a2226")
	_head = _part(_torso, Vector3(0, 0.58, 0), func(m: Kit.Mesher) -> void:
		if guard:
			m.cyl(Vector3(0, -0.08, 0), 0.15, 0.17, 0.12, skin)
			m.soft(Vector3(0, 0.14, 0.01), Vector3(0.4, 0.34, 0.33), 0.14, skin).ball(Vector3(0, 0.05, 0.04), Vector3(0.215, 0.105, 0.16), skin)
			m.box(Vector3(0, 0.262, 0.165), Vector3(0.17, 0.026, 0.03), skin.darkened(0.25))
			for x: float in [-1.0, 1.0]:
				m.bar(Vector3(x * 0.17, 0.17, 0), Vector3(x * 0.31, 0.25, -0.03), 0.055, skin, 0, 0, 7, 0.008)
				m.bar(Vector3(x * 0.085, 0.04, 0.195), Vector3(x * 0.085, 0.095, 0.205), 0.018, Color("f0ead2"), 0, 0, 5, 0.004)
			m.at(Vector3(0, -0.06, 0), Vector3.ZERO, Vector3(1.32, 1.25, 1.24))
			_hat(m, look.get("hat", ""), 0.3)
			m.at()
			return
		m.cyl(Vector3(0, -0.09, 0), 0.055, 0.052, 0.14, skin)
		m.ball(Vector3(0, 0.235, -0.015), Vector3(0.2, 0.165, 0.19), skin)
		m.cyl(Vector3(0, 0.0, -0.009), 0.083, 0.168, 0.216, skin, 0, 0, 14).ball(Vector3(0, 0.005, 0.025), Vector3(0.078, 0.045, 0.074), skin)
		if not look.has("hat") and not look.has("hair"):
			for i in 7: m.ball(Vector3(sin(i * 2.1) * 0.11, 0.345 + (i % 3) * 0.016, cos(i * 2.1) * 0.1), Vector3(0.032, 0.026, 0.032), spot, 0, 0, 4, 6)
		if look.has("ears"):
			for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.16, 0.17, 0.0), Vector3(x * 0.31, 0.21, -0.03), 0.05, skin, 0, 0, 7, 0.008).bar(Vector3(x * 0.15, 0.13, 0.0), Vector3(x * 0.25, 0.1, -0.02), 0.035, skin.darkened(0.1), 0, 0, 6, 0.008)
		if look.has("hair"): # she's got more of it than anybody here
			m.ball(Vector3(0, 0.29, -0.05), Vector3(0.215, 0.14, 0.19), hair)
			for x: float in [-1.0, 1.0]:
				for i in 5: m.ball(Vector3(x * (0.215 + (i % 2) * 0.02), 0.31 - i * 0.075, -0.01 - (i % 2) * 0.03), Vector3(0.06, 0.06, 0.09), hair.lightened(0.08 * (i % 2)), 0, 0, 5, 7)
			m.ball(Vector3(-0.08, 0.36, 0.07), Vector3(0.12, 0.05, 0.08), hair.lightened(0.1)).ball(Vector3(0.1, 0.35, 0.06), Vector3(0.09, 0.05, 0.08), hair.lightened(0.04))
		if look.has("beard"): m.ball(Vector3(0, 0.015, 0.05), Vector3(0.115, 0.095, 0.095), bc, 6).ball(Vector3(0, -0.05, 0.05), Vector3(0.075, 0.06, 0.07), bc, 6).soft(Vector3(0, 0.082, 0.125), Vector3(0.15, 0.035, 0.05), 0.016, bc)
		if look.has("tache"):
			m.soft(Vector3(0, 0.08, 0.128), Vector3(0.17, 0.045, 0.045), 0.02, Color("2a2022"))
			for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.075, 0.08, 0.13), Vector3(x * 0.14, 0.115, 0.115), 0.02, Color("2a2022"), 0, 0, 5, 0.006)
		_hat(m, look.get("hat", ""), 0.315))
	if guard:
		_eye(_head, Vector3(0, 0.185, 0.15), 0.082, 0.038)
		_mouth = _part(_head, Vector3(0, 0.045, 0.19), func(m: Kit.Mesher) -> void: m.box(Vector3.ZERO, Vector3(0.2, 0.016, 0.03), Color("3a3a22")))
		return
	for x: float in [-1.0, 1.0]:
		_eyes.append(_part(_head, Vector3(x * 0.09, 0.19, 0.135), func(m: Kit.Mesher) -> void:
			m.at(Vector3.ZERO, Vector3(0, x * 26, x * 30)).ball(Vector3.ZERO, Vector3(0.076, 0.05, 0.036), Color("0c0a10")).ball(Vector3(-0.024, 0.02, 0.033), Vector3(0.015, 0.012, 0.009), Color.WHITE, 0, 0.6, 4, 6).at()))
	if look.get("eyes", 2) == 3: _eyes.append(_part(_head, Vector3(0, 0.3, 0.15), func(m: Kit.Mesher) -> void: m.ball(Vector3.ZERO, Vector3(0.045, 0.04, 0.03), Color("0c0a10")).ball(Vector3(-0.012, 0.015, 0.027), Vector3(0.012, 0.01, 0.008), Color.WHITE, 0, 0.6, 4, 6)))
	_mouth = _part(_head, Vector3(0, 0.05, 0.095), func(m: Kit.Mesher) -> void: m.box(Vector3.ZERO, Vector3(0.06, 0.013, 0.03), Color("4a2a4a")))


## A sock, stood on its own foot. The face is where the ankle was.
func _build_sock() -> void:
	var c := _c("sock", "e8e4d8")
	var d := _c("trim", "c84a4a")
	_hip_y = 0.17
	_hips = _part(self, Vector3(0, _hip_y, 0), func(m: Kit.Mesher) -> void:
		m.ball(Vector3(0, 0, 0.17), Vector3(0.24, 0.17, 0.4), c, 15).ball(Vector3(0, 0.0, 0.42), Vector3(0.2, 0.15, 0.17), d, 15).ball(Vector3(0, 0.03, -0.12), Vector3(0.23, 0.19, 0.18), d, 15))
	_torso = _part(_hips, Vector3(0, 0.05, -0.05), func(m: Kit.Mesher) -> void:
		m.cyl(Vector3.ZERO, 0.22, 0.25, 1.06, c, 15, 0, 16)
		if look.get("knit", "") == "darn":
			m.box(Vector3(0.1, 0.62, 0.22), Vector3(0.24, 0.24, 0.05), d, 16)
			for i in 4: m.box(Vector3(0.0 + i * 0.066, 0.75, 0.25), Vector3(0.012, 0.06, 0.01), Color("2a2a2e"))
		if look.get("knit", "") == "stripes":
			for i in 3: m.cyl(Vector3(0, 0.18 + i * 0.28, 0), 0.24, 0.245, 0.12, d, 15, 0, 16))
	_head = _part(_torso, Vector3(0, 1.04, 0), func(m: Kit.Mesher) -> void:
		for i in 16: m.bar(Vector3(cos(i * TAU / 16) * 0.3, 0.67, sin(i * TAU / 16) * 0.3), Vector3(cos(i * TAU / 16) * 0.305, 0.82, sin(i * TAU / 16) * 0.305), 0.013, d.darkened(0.2), 0, 0, 4)
		match look.get("wears", ""):
			"crown":
				m.cyl(Vector3(0, 0.84, 0), 0.27, 0.3, 0.12, Color("e8b83a"), 0, 0.15, 21)
				for i in 10: m.ball(Vector3(cos(i * TAU / 10) * 0.3, 0.97, sin(i * TAU / 10) * 0.3), Vector3(0.05, 0.07, 0.05), Color("e8b83a"), 0, 0.2)
			"tiara":
				for i in 7: m.ball(Vector3(sin((i - 3) * 0.3) * 0.31, 0.88 - absf(i - 3) * 0.025, cos((i - 3) * 0.3) * 0.31), Vector3(0.04, 0.08 - absf(i - 3) * 0.013, 0.03), Color("bfe8ff"), 0, 0.7)
			"whistle":
				m.bar(Vector3(-0.2, 0.05, 0.2), Vector3(0, -0.16, 0.29), 0.015, Color("c8322a")).bar(Vector3(0.2, 0.05, 0.2), Vector3(0, -0.16, 0.29), 0.015, Color("c8322a")).ball(Vector3(0, -0.2, 0.29), Vector3(0.07, 0.06, 0.05), Color("c8ccd0"))
			"bow":
				for x: float in [-1.0, 1.0]: m.ball(Vector3(x * 0.13, 0.62, 0.29), Vector3(0.11, 0.08, 0.05), Color("ff9ac8"), 15)
				m.ball(Vector3(0, 0.62, 0.31), Vector3(0.045, 0.045, 0.045), Color("e87aa8"))
			"specs":
				for x: float in [-1.0, 1.0]:
					for i in 10: m.bar(Vector3(x * 0.1 + cos(i * TAU / 10) * 0.085, 0.36 + sin(i * TAU / 10) * 0.08, 0.3), Vector3(x * 0.1 + cos((i + 1) * TAU / 10) * 0.085, 0.36 + sin((i + 1) * TAU / 10) * 0.08, 0.3), 0.012, Color("4a3a2a"), 0, 0, 4)
		m.cyl(Vector3.ZERO, 0.25, 0.27, 0.72, c, 15, 0, 16).cyl(Vector3(0, 0.66, 0), 0.295, 0.305, 0.17, d, 15, 0, 16).cyl(Vector3(0, 0.825, 0), 0.25, 0.25, 0.015, Color("17141a"), 0, 0, 16))
	if look.get("knit", "") == "argyle": # diamonds, down both sides
		for q: Array in [[_torso, 0.2], [_torso, 0.52], [_torso, 0.84], [_head, 0.08]]:
			_part(q[0], Vector3(0, q[1], 0), func(m: Kit.Mesher) -> void:
				for i in 5:
					var a := (i - 2) * 1.05
					m.at(Vector3(sin(a) * 0.25, 0, cos(a) * 0.25), Vector3(0, rad_to_deg(a), 0)).at(m.xf.origin, Vector3(0, rad_to_deg(a), 45)).box(Vector3.ZERO, Vector3(0.17, 0.17, 0.03), d if i % 2 == 0 else _c("dot", "e8b83a"), 15).at())
	for x: float in [-1.0, 1.0]:
		_eye(_head, Vector3(x * 0.1, 0.36, 0.245), 0.066, 0.03)
	_mouth = _part(_head, Vector3(0, 0.2, 0.262), func(m: Kit.Mesher) -> void: m.ball(Vector3.ZERO, Vector3(0.085, 0.016, 0.02), Color("4a1a24")))


## What there was before there was anything better.
func _build_cube() -> void:
	var c := _c("cube", "ecc4aa")
	var d := _c("trim", "2c2a32")
	_hip_y = 0.3
	_hips = _part(self, Vector3(0, _hip_y, 0), func(m: Kit.Mesher) -> void:
		for x: float in [-0.22, 0.22]: m.box(Vector3(x, -0.15, 0), Vector3(0.14, 0.3, 0.14), d))
	_torso = _part(_hips, Vector3.ZERO, func(m: Kit.Mesher) -> void:
		m.box(Vector3(0, 0.45, 0), Vector3(0.9, 0.9, 0.9), c)
		if look.has("tag"):
			m.say(Vector3(0, 0.3, 0.46), Vector3.ZERO, look["tag"], 0.4, Color.WHITE).say(Vector3(0.46, 0.45, 0), Vector3(0, 90, 0), look["tag"], 0.4, Color.WHITE)
		else:
			m.box(Vector3(0, 0.12, 0.46), Vector3(0.7, 0.24, 0.04), Color("6a4a2c")))
	_head = _part(_torso, Vector3(0, 0.9, 0), func(m: Kit.Mesher) -> void:
		if look.has("hatted"):
			m.box(Vector3(0, 0.03, 0), Vector3(1.25, 0.06, 1.25), d).box(Vector3(0, 0.25, 0), Vector3(0.7, 0.4, 0.7), d).box(Vector3(0, 0.12, 0), Vector3(0.73, 0.12, 0.73), Color("8a2f36")))
	for x: float in [-1.0, 1.0]:
		_eye(_torso, Vector3(x * 0.2, 0.62, 0.45), 0.1, 0.04)
	_mouth = _part(_torso, Vector3(0, 0.38, 0.46), func(m: Kit.Mesher) -> void: m.box(Vector3.ZERO, Vector3(0.26, 0.04, 0.03), Color("4a1a24")))


## What goes with a line: how it's punctuated says most of it. Somebody who's always in capitals isn't always shouting.
static func acting(words: String) -> String:
	var s := words.strip_edges()
	if s.begins_with("("): return "aside"
	if s.begins_with("..."): return "low"
	if s.begins_with("\"") and s.length() > 24: return "read"
	var loud := 0
	var quiet_ := 0
	for w: String in s.split(" ", false):
		if w.length() < 3 or w.to_lower() == w.to_upper(): continue
		if w == w.to_upper(): loud += 1
		else: quiet_ += 1
	if s.ends_with("!") and (loud > 0 or s.length() < 26): return "shout"
	if s.ends_with("?"): return "ask"
	for w: String in ["Look at", "Look!", "Over there", "over there", "up there", "down there", "There it is", "There they are", "There she", "That one"]:
		if w in s: return "there"
	if loud > 0 and quiet_ > 2 and s.length() > 40: return "one"
	return ["right", "left"][absi(s.hash()) % 2]


## There's only the one foot.
func _hop(dt: float) -> void:
	var k := 1.0 - exp(-dt * 16.0)
	var walk := clampf(speed / 1.6, 0.0, 1.0)
	if speed > 0.1:
		var before := _step
		_step += dt * 8.5
		if floorf(before / PI) != floorf(_step / PI): stepped.emit()
	var up := absf(sin(_step)) * 0.3 * walk
	var tall_ := 1.0 + (up - 0.1) * 0.35 * walk + sin(_t * 1.9) * 0.012
	var lean := Vector3(0.12 * walk, 0, sin(_t * 0.9) * 0.03)
	var head := Vector3(0.05, sin(_t * 0.5) * 0.22 * (1.0 - walk), sin(_t * 0.7) * 0.04)
	match pose:
		"cheer":
			up = absf(sin(_t * 7.0)) * 0.45; tall_ = 0.92 + up * 0.4; lean.z = sin(_t * 7.0) * 0.16
		"panic":
			tall_ = 0.86; lean.z = sin(_t * 26.0) * 0.07; head.y = sin(_t * 9.0) * 0.5
		"cower":
			tall_ = 0.72; lean.x = 0.22; head.x = 0.45
	if talking > 0.0: head.x += sin(_t * 11.0) * 0.05
	_hips.position = _hips.position.lerp(Vector3(0, _hip_y + up, 0), k)
	_hips.scale = _hips.scale.lerp(Vector3(2.0 - tall_, tall_, 2.0 - tall_), k)
	_torso.rotation = _torso.rotation.lerp(lean, k)
	_head.rotation = _head.rotation.lerp(head, k)
	for e in _eyes: e.scale.y = 0.12 if fmod(_t + tall * 3.0, 3.9) < 0.12 else 1.0
	_mouth.scale.y = 1.0 + (absf(sin(_t * 13.0)) * 3.6 if talking > 0.0 else 3.0 if pose == "panic" else 0.0)


## The mayor. A neck, mostly.
func _build_goose() -> void:
	var c := _c("skin", "f4f0e6")
	var o := Color("e8902a")
	_hip_y = 0.3
	_hips = _part(self, Vector3(0, _hip_y, 0), func(m: Kit.Mesher) -> void:
		m.ball(Vector3(0, 0.13, -0.05), Vector3(0.22, 0.2, 0.34), c, 15).ball(Vector3(0, 0.21, -0.36), Vector3(0.1, 0.07, 0.15), c, 15)
		if look.has("sash"):
			for i in 14:
				var a := i * TAU / 14
				var b := (i + 1) * TAU / 14
				m.bar(Vector3(cos(a) * 0.21, 0.15 + sin(a) * 0.2, 0.1 + cos(a) * 0.09), Vector3(cos(b) * 0.21, 0.15 + sin(b) * 0.2, 0.1 + cos(b) * 0.09), 0.032, _c("sash", "3a6ac8"), 15, 0, 5)
			m.ball(Vector3(0.15, 0.0, 0.18), Vector3(0.055, 0.055, 0.03), Color("e8b83a"), 0, 0.3))
	_torso = _part(_hips, Vector3(0, 0.2, 0.2), func(m: Kit.Mesher) -> void:
		m.bar(Vector3(0, -0.05, -0.04), Vector3(0, 0.46, 0.05), 0.085, c, 15, 0, 9, 0.062))
	_head = _part(_torso, Vector3(0, 0.5, 0.06), func(m: Kit.Mesher) -> void:
		m.ball(Vector3(0, 0.02, 0.02), Vector3(0.09, 0.085, 0.12), c, 15)
		m.bar(Vector3(0, 0.015, 0.1), Vector3(0, -0.005, 0.27), 0.046, o, 0, 0, 7, 0.022)
		_hat(m, look.get("hat", ""), 0.09))
	for x: float in [-1.0, 1.0]:
		_eye(_head, Vector3(x * 0.072, 0.045, 0.07), 0.019, 0.011)
	_mouth = _part(_head, Vector3(0, -0.018, 0.09), func(m: Kit.Mesher) -> void:
		m.bar(Vector3(0, 0, 0), Vector3(0, -0.012, 0.15), 0.03, o.darkened(0.18), 0, 0, 7, 0.018))
	for x: float in [-1.0, 1.0]:
		var a := _part(_hips, Vector3(x * 0.19, 0.24, 0.1), func(m: Kit.Mesher) -> void:
			m.ball(Vector3(x * 0.02, -0.07, -0.18), Vector3(0.045, 0.13, 0.26), c.darkened(0.07), 15))
		_arm.append(a)
		_fore.append(_part(a, Vector3(x * 0.02, -0.05, -0.4), func(m: Kit.Mesher) -> void:
			m.ball(Vector3(0, 0, -0.06), Vector3(0.03, 0.07, 0.13), c.darkened(0.14), 15)))
		var l := _part(_hips, Vector3(x * 0.09, 0.0, 0), func(m: Kit.Mesher) -> void:
			m.bar(Vector3(0, 0.02, 0), Vector3(0, -0.15, 0), 0.03, o, 0, 0, 6))
		_leg.append(l)
		_shin.append(_part(l, Vector3(0, -0.15, 0), func(m: Kit.Mesher) -> void:
			m.bar(Vector3.ZERO, Vector3(0, -0.13, 0), 0.026, o, 0, 0, 6).box(Vector3(0, -0.135, 0.06), Vector3(0.14, 0.025, 0.17), o)))


## Walking like it owns the place, because it does.
func _waddle(dt: float) -> void:
	var k := 1.0 - exp(-dt * 14.0)
	var walk := clampf(speed / 1.6, 0.0, 1.0)
	var run := clampf((speed - 2.6) / 1.6, 0.0, 1.0)
	if speed > 0.1:
		var before := _step
		_step += dt * (8.0 + run * 5.0)
		if floorf(before / PI) != floorf(_step / PI): stepped.emit()
	var sw := sin(_step) * walk
	var wet: bool = get_meta("wet", false)
	var hip := Vector3(0, _hip_y + sin(_t * 1.8) * 0.004, 0)
	var roll := Vector3(0, sw * 0.12, sw * 0.15)
	var neck := Vector3(0.06 + sin(_step * 2.0) * 0.1 * walk + run * 0.5, sin(_t * 0.5) * 0.25 * (1.0 - walk), 0)
	var head := Vector3(-0.05 - run * 0.4, sin(_t * 0.5 + 0.6) * 0.3 * (1.0 - walk), 0)
	var wing := run * (0.9 + sin(_t * 20.0) * 0.35)
	var lift := 0.0
	var open := 0.0
	if wet:
		hip.y = 0.02 + sin(_t * 1.6) * 0.012
		roll = Vector3(sin(_t * 1.6) * 0.03, 0, sin(_t * 1.1) * 0.03)
		wing = 0.0
	if sneaking and pose == "stand":
		hip.y -= 0.1 if not wet else 0.0
		neck.x += 1.15; head.x -= 1.1
	match pose:
		"honk", "lecture", "panic", "float":
			neck.x = 0.55; head.x = -0.6; open = 0.45 + sin(_t * 30.0) * 0.1
			wing = 1.25 + sin(_t * 16.0) * 0.2; lift = 0.5
		"cheer":
			wing = 1.2 + sin(_t * 14.0) * 0.6; neck.x = -0.1; head.x = -0.2; lift = 0.4
		"sit", "type", "cower":
			hip.y = 0.1
		"asleep", "lie":
			hip.y = 0.1; neck = Vector3(0.9, 2.4, 0); head = Vector3(0.4, 0.5, 0)
		"peck":
			neck.x = 1.5 + sin(_t * 11.0) * 0.25; head.x = 0.2; hip.y -= 0.04; roll.x = 0.25
		"up": # something's going over
			neck.x = -0.15; head.x = -0.75
	if talking > 0.0 and pose in ["stand", "sit"]:
		open = 0.25 + absf(sin(_t * 12.0)) * 0.3; neck.x += 0.2
	_hips.position = _hips.position.lerp(hip, k)
	_hips.rotation = _hips.rotation.lerp(roll, k)
	_torso.rotation = _torso.rotation.lerp(neck, k)
	_head.rotation = _head.rotation.lerp(head, k)
	_mouth.rotation.x = lerpf(_mouth.rotation.x, open, k)
	for i in 2:
		var x := i * 2.0 - 1.0
		_arm[i].rotation = _arm[i].rotation.lerp(Vector3(lift, x * wing * 0.5, x * wing), k)
		_leg[i].visible = not wet and hip.y > 0.12
		_leg[i].rotation.x = lerpf(_leg[i].rotation.x, -x * sw * 0.7, k)
	for e in _eyes: e.scale.y = 0.12 if fmod(_t, 4.1) < 0.1 or pose == "asleep" else 1.0


## The bowl itself, see-through.
func _glass() -> void:
	var s := SphereMesh.new()
	s.radius = 0.29
	s.height = 0.56
	s.radial_segments = 20
	s.rings = 10
	var g := MeshInstance3D.new()
	g.mesh = s
	g.position = Vector3(0, 0.13, 0.01)
	var m := StandardMaterial3D.new()
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_color = Color(0.72, 0.92, 1.0, 0.26)
	m.emission_enabled = true
	m.emission = Color(0.4, 0.6, 0.7)
	m.emission_energy_multiplier = 0.25
	m.render_priority = 110
	g.material_override = m
	g.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_head.add_child(g)


## A trilby, whatever he says, in any colour.
func _brim(m: Kit.Mesher, y: float, c: Color, band: Color, pat := 15, glow := 0.0, s := 1.0) -> void:
	m.at(Vector3(0, y, -0.01), Vector3(-6, 0, 3)).cyl(Vector3.ZERO, 0.225 * s, 0.215 * s, 0.02, c, pat, glow, 18).cyl(Vector3(0, 0.015, 0), 0.155 * s, 0.125 * s, 0.14 * s, c, pat, glow, 14)
	m.cyl(Vector3(0, 0.02, 0), 0.158 * s, 0.153 * s, 0.035 * s, band, 0, glow, 14).box(Vector3(0, 0.155 * s, 0), Vector3(0.04, 0.02, 0.2) * s, c.darkened(0.4)).at()


## The eyestalk headband, $6.99. It goes over the top of whatever's there.
func _headband(m: Kit.Mesher, y: float) -> void:
	var c := Color("4a4a5a")
	for i in 10:
		var a := PI * i / 10.0
		var b := PI * (i + 1) / 10.0
		m.bar(Vector3(cos(a) * 0.175, y + 0.015 + sin(a) * 0.165, 0.02), Vector3(cos(b) * 0.175, y + 0.015 + sin(b) * 0.165, 0.02), 0.02, c, 0, 0, 6)
	for x: float in [-1.0, 1.0]:
		var top := Vector3(x * 0.15, y + 0.38, 0.05)
		m.bar(Vector3(x * 0.075, y + 0.155, 0.02), top, 0.02, Color("7ae85a"), 0, 0.15, 7)
		m.ball(top, Vector3(0.068, 0.068, 0.068), Color("fcfcfc"), 0, 0.15)
		m.ball(top + Vector3(0, 0, 0.055), Vector3(0.032, 0.032, 0.02), Color("2a1c3a"))


func _hat(m: Kit.Mesher, hat: String, y: float) -> void:
	if look.has("stalks"): _headband(m, y)
	if Extras.hat(hat, m, y): return
	match hat:
		"brownfedora": _brim(m, y, Color("6a4028"), Color("3a2418"))
		"dayfedora": _brim(m, y, Color("dccaa4"), Color("26242a"))
		"camofedora":
			_brim(m, y, Color("48552f"), Color("2c2c1e"))
			for i in 9: m.ball(Vector3(cos(i * 2.4) * 0.13, y + 0.05 + (i % 3) * 0.04, sin(i * 2.4) * 0.13), Vector3(0.04, 0.025, 0.04), Color("7a6a44") if i % 2 else Color("38442a"))
		"denimfedora":
			_brim(m, y, Color("33486a"), Color("26364f"))
			m.box(Vector3(0, y + 0.08, 0.145), Vector3(0.09, 0.07, 0.03), Color("3d567c"))
		"doublefedora":
			_brim(m, y, Color("26242c"), Color("403d48"))
			_brim(m, y + 0.16, Color("26242c"), Color("403d48"), 15, 0.0, 0.7)
		"leopardfedora":
			_brim(m, y, Color("b8803c"), Color("1c1a1c"))
			for i in 14: m.ball(Vector3(cos(i * 2.4) * (0.142 - (i % 3) * 0.01), y + 0.06 + (i % 4) * 0.028, sin(i * 2.4) * (0.142 - (i % 3) * 0.01)), Vector3(0.018, 0.014, 0.018), Color("3a2418"))
		"hivisfedora": _brim(m, y, Color("f0641c"), Color("d8f040"), 0, 0.2)
		"tenderfedora":
			_brim(m, y, Color("c06a1c"), Color("9a5014"), 14)
			for i in 26: m.ball(Vector3(cos(i * 2.4) * (0.15 if i % 2 else 0.2), y + (0.03 if i % 2 == 0 else 0.05 + (i % 5) * 0.025), sin(i * 2.4) * (0.15 if i % 2 else 0.2)), Vector3(0.025, 0.02, 0.022), Color("e8b050") if i % 3 else Color("b87828"), 0, 0, 4, 5)
		"pizzafedora":
			_brim(m, y, Color("c8a274"), Color("b83a2a"), 9)
			m.box(Vector3(0, y + 0.09, 0.14), Vector3(0.12, 0.05, 0.02), Color("f0e4c8"))
		"hardhat":
			var hc := _c("hat_c", "f0b820")
			m.cyl(Vector3(0, y - 0.02, 0.02), 0.2, 0.19, 0.02, hc, 0, 0, 16).ball(Vector3(0, y - 0.01, 0), Vector3(0.165, 0.14, 0.17), hc).box(Vector3(0, y + 0.115, 0), Vector3(0.04, 0.03, 0.26), hc.darkened(0.1))
		"toque": # there's room in there for somebody else
			m.cyl(Vector3(0, y - 0.03, 0), 0.165, 0.165, 0.12, Color("f8f4ea"), 0, 0, 16).cyl(Vector3(0, y + 0.08, 0), 0.165, 0.2, 0.34, Color("f8f4ea"), 15, 0, 14)
			for i in 7: m.ball(Vector3(cos(i * TAU / 7) * 0.13, y + 0.42, sin(i * TAU / 7) * 0.13), Vector3(0.11, 0.09, 0.11), Color("f8f4ea"), 15)
		"firstfedora", "ladyfedora":
			_brim(m, y, Color("d8c8a8"), Color("a83a5a"))
			m.bar(Vector3(0.15, y + 0.05, -0.02), Vector3(0.24, y + 0.34, -0.12), 0.03, Color("a83a5a"), 15, 0, 6, 0.006).ball(Vector3(0.155, y + 0.05, 0.02), Vector3(0.03, 0.03, 0.03), Color("f0d060"), 0, 0.2)
		"loopfedora": # it's always nine o'clock
			_brim(m, y, Color("26242c"), Color("403d48"))
			m.at(Vector3(0, y + 0.08, 0.15), Vector3(76, 0, 0)).cyl(Vector3(0, 0, 0), 0.075, 0.075, 0.025, Color("f4f0e4"), 0, 0.15, 18).at()
			m.bar(Vector3(0, y + 0.08, 0.18), Vector3(0, y + 0.135, 0.17), 0.008, Color("1c1c20")).bar(Vector3(0, y + 0.08, 0.18), Vector3(-0.045, y + 0.08, 0.178), 0.01, Color("1c1c20"))
		"rainfedora": # the back of it is longer, so that it runs off onto somebody else
			_brim(m, y, Color("f0c020"), Color("d89a10"), 0, 0.06)
			m.at(Vector3(0, y - 0.015, -0.16), Vector3(-24, 0, 0)).cyl(Vector3.ZERO, 0.19, 0.17, 0.02, Color("f0c020"), 0, 0.06, 16).at()
			m.bar(Vector3(-0.15, y, 0.02), Vector3(-0.09, y - 0.3, 0.1), 0.008, Color("d89a10")).bar(Vector3(0.15, y, 0.02), Vector3(0.09, y - 0.3, 0.1), 0.008, Color("d89a10"))
		"sleuthfedora": # it looks both ways
			_brim(m, y, Color("8a6a48"), Color("5a3f2a"), 15)
			for z: float in [-1.0, 1.0]: m.at(Vector3(0, y - 0.005, z * 0.17), Vector3(z * 20, 0, 0)).cyl(Vector3.ZERO, 0.15, 0.13, 0.022, Color("7a5a3a"), 15, 0, 14).at()
			for x: float in [-1.0, 1.0]: m.at(Vector3(x * 0.145, y + 0.1, -0.01), Vector3(0, 0, x * 12)).box(Vector3.ZERO, Vector3(0.025, 0.17, 0.13), Color("9a7a54"), 15).at()
			m.box(Vector3(0, y + 0.2, -0.01), Vector3(0.09, 0.03, 0.04), Color("a83028")).ball(Vector3(0, y + 0.2, -0.01), Vector3(0.025, 0.025, 0.03), Color("7a1f18"))
		"duckfedora": # part of the procedure
			_brim(m, y, Color("26242c"), Color("403d48"))
			m.ball(Vector3(0, y + 0.24, -0.01), Vector3(0.12, 0.08, 0.145), Color("f0d03a"), 0, 0.1).ball(Vector3(0, y + 0.36, 0.07), Vector3(0.072, 0.07, 0.072), Color("f0d03a"), 0, 0.1).box(Vector3(0, y + 0.35, 0.152), Vector3(0.056, 0.024, 0.06), Color("e87a2a"))
			for x: float in [-0.037, 0.037]: m.ball(Vector3(x, y + 0.385, 0.125), Vector3(0.013, 0.013, 0.013), Color("16161a"))
		"wigfedora":
			_brim(m, y, Color("2a2832"), Color("d8a840"))
			for i in 7: m.ball(Vector3(-0.17, y - 0.04 - i % 3 * 0.09, -0.12 + i * 0.035), Vector3(0.05, 0.045, 0.05), Color("f0ece0"), 15).ball(Vector3(0.17, y - 0.04 - i % 3 * 0.09, -0.12 + i * 0.035), Vector3(0.05, 0.045, 0.05), Color("f0ece0"), 15)
		"cornfedora":
			_brim(m, y, Color("5a4a2c"), Color("33291a"))
			m.ball(Vector3(0.05, y + 0.28, 0), Vector3(0.08, 0.2, 0.08), Color("e8c040"), 15).ball(Vector3(-0.02, y + 0.2, 0.02), Vector3(0.05, 0.16, 0.08), Color("5a9a3a")).ball(Vector3(0.12, y + 0.2, 0.0), Vector3(0.05, 0.16, 0.08), Color("5a9a3a"))
		"rollfedora":
			_brim(m, y, Color("40205a"), Color("241432"), 15)
			m.at(Vector3(0, y + 0.03, 0.17), Vector3(0, 0, 45)).box(Vector3.ZERO, Vector3(0.09, 0.09, 0.03), Color("e8c050"), 0, 0.3).at().say(Vector3(0, y + 0.03, 0.19), Vector3.ZERO, "20", 0.07, Color("2a1440"))
			for i in 5: m.ball(Vector3(cos(i * 1.3 + 0.9) * 0.27, y + 0.02, sin(i * 1.3 + 0.9) * 0.27), Vector3(0.018, 0.018, 0.018), Color("ffe08a"), 0, 0.8, 4, 5)
		"beanfedora":
			_brim(m, y, Color("5a3218"), Color("e8dcc4"))
			for i in 8: m.ball(Vector3(cos(i * TAU / 8) * 0.156, y + 0.04, sin(i * TAU / 8) * 0.156), Vector3(0.022, 0.016, 0.018), Color("2a1408"))
			for i in 3: m.ball(Vector3(sin(i * 2.2) * 0.02, y + 0.22 + i * 0.05, 0), Vector3(0.024 + i * 0.006, 0.026, 0.024), Color("f0f0f0"), 0, 0.3)
		"pilot", "wingfedora":
			if hat == "wingfedora": _brim(m, y, Color("24405e"), Color("e8b83a"))
			else: m.cyl(Vector3(0, y - 0.02, 0), 0.16, 0.165, 0.09, Color("1c2a40"), 0, 0, 16).cyl(Vector3(0, y + 0.07, -0.01), 0.17, 0.215, 0.07, Color("f4f4f4"), 0, 0, 18).ball(Vector3(0, y + 0.14, -0.01), Vector3(0.21, 0.03, 0.21), Color("f4f4f4")).soft(Vector3(0, y - 0.02, 0.17), Vector3(0.24, 0.02, 0.13), 0.01, Color("14181e")).cyl(Vector3(0, y - 0.015, 0), 0.168, 0.168, 0.025, Color("e8b83a"), 0, 0, 16)
			m.ball(Vector3(0, y + 0.055, 0.165), Vector3(0.03, 0.03, 0.015), Color("e8b83a"), 0, 0.2)
			for x: float in [-1.0, 1.0]:
				for i in 3: m.bar(Vector3(x * 0.025, y + 0.055 - i * 0.012, 0.165), Vector3(x * (0.13 - i * 0.025), y + 0.075 - i * 0.022, 0.13 + i * 0.006), 0.009, Color("e8b83a"), 0, 0.2, 4)
		"cubefedora": # eight pixels to the brim
			m.box(Vector3(0, y, 0), Vector3(0.56, 0.05, 0.56), Color("2c2a32")).box(Vector3(0, y + 0.13, 0), Vector3(0.32, 0.22, 0.32), Color("2c2a32")).box(Vector3(0, y + 0.06, 0), Vector3(0.335, 0.06, 0.335), Color("ff2ae0"), 0, 0.3)
			for i in 6: m.box(Vector3(0.24 - (i % 3) * 0.1, y + 0.02 + (i / 3) * 0.2, 0.17), Vector3(0.05, 0.05, 0.03), Color("5affb8"), 0, 0.5)
		"noirfedora": # down over one eye
			_brim(m, y - 0.015, Color("1c1c22"), Color("c01824"))
			m.box(Vector3(0.13, y + 0.1, 0.1), Vector3(0.08, 0.1, 0.012), Color("f4f0e0")).box(Vector3(0.13, y + 0.115, 0.107), Vector3(0.055, 0.012, 0.004), Color("303030"))
		"thimble": # it was the fountain
			m.cyl(Vector3(0, y - 0.02, 0), 0.175, 0.13, 0.27, Color("c4cad0"), 0, 0, 18).ball(Vector3(0, y + 0.25, 0), Vector3(0.13, 0.05, 0.13), Color("d8dee4")).cyl(Vector3(0, y - 0.03, 0), 0.19, 0.19, 0.035, Color("e8b83a"), 0, 0.1, 18)
			for i in 27: m.ball(Vector3(cos(i * 0.7) * (0.172 - (i / 9) * 0.013), y + 0.05 + (i / 9) * 0.065, sin(i * 0.7) * (0.172 - (i / 9) * 0.013)), Vector3(0.012, 0.012, 0.012), Color("7a828a"))
		"goldfedora":
			_brim(m, y, Color("f0c040"), Color("a86a1a"), 0, 0.25)
			for i in 9: m.ball(Vector3(cos(i * 2.4) * 0.15, y + 0.04 + (i % 4) * 0.03, sin(i * 2.4) * 0.15), Vector3(0.014, 0.014, 0.014), Color("fff4c0"), 0, 1.4)
		"goosefedora":
			_brim(m, y, Color("f4f0e6"), Color("3a6ac8"))
			m.bar(Vector3(0.1, y + 0.05, 0.1), Vector3(0.18, y + 0.29, -0.02), 0.03, Color("ffffff"), 15, 0, 5, 0.006).ball(Vector3(-0.09, y + 0.05, 0.125), Vector3(0.025, 0.025, 0.015), Color("e8b83a"), 0, 0.3)
		"mothership":
			m.cyl(Vector3(0, y, 0), 0.3, 0.24, 0.05, Color("aab4bc"), 0, 0, 20).cyl(Vector3(0, y - 0.03, 0), 0.2, 0.3, 0.03, Color("8a949c"), 0, 0, 20).ball(Vector3(0, y + 0.05, 0), Vector3(0.14, 0.13, 0.14), Color("8affc8"), 0, 0.5)
			for i in 8: m.ball(Vector3(cos(i * TAU / 8) * 0.28, y + 0.02, sin(i * TAU / 8) * 0.28), Vector3(0.025, 0.02, 0.025), Color("ffb040") if i % 2 else Color("ff5a7a"), 0, 2.2)
		"woolfedora":
			_brim(m, y, Color("5a6272"), Color("454c5a"), 16)
		"goofedora":
			_brim(m, y, Color("6cb81c"), Color("4a8a14"), 0, 0.2)
			for i in 6: m.bar(Vector3(cos(i * 1.05) * 0.215, y + 0.01, sin(i * 1.05) * 0.215), Vector3(cos(i * 1.05) * 0.22, y - 0.05 - (i % 3) * 0.03, sin(i * 1.05) * 0.22), 0.018, Color("6cb81c"), 0, 0.2, 5, 0.026)
			for x: float in [-0.05, 0.05]: m.ball(Vector3(x, y + 0.09, 0.14), Vector3(0.026, 0.026, 0.02), Color.WHITE).ball(Vector3(x, y + 0.09, 0.158), Vector3(0.011, 0.011, 0.008), Color.BLACK)
		"moonfedora":
			_brim(m, y, Color("80828a"), Color("4e5058"), 13)
			for i in 6: m.ball(Vector3(cos(i * 2.4) * 0.145, y + 0.06 + (i % 3) * 0.035, sin(i * 2.4) * 0.145), Vector3(0.026, 0.026, 0.026), Color("5e606a"))
		"beigefedora": _brim(m, y, Color("b8a684"), Color("a89674"))
		"cone":
			m.box(Vector3(0, y, 0), Vector3(0.4, 0.03, 0.4), Color("e86a2a")).cyl(Vector3(0, y, 0), 0.17, 0.04, 0.42, Color("e86a2a"), 0, 0, 14).cyl(Vector3(0, y + 0.14, 0), 0.128, 0.094, 0.11, Color("f4f0ea"), 0, 0.2, 14)
		"colander":
			m.ball(Vector3(0, y - 0.03, 0), Vector3(0.19, 0.18, 0.19), Color("b8c0c6"), 0, 0.05).cyl(Vector3(0, y - 0.05, 0), 0.2, 0.2, 0.02, Color("98a0a6"), 0, 0, 18)
			for i in 14: m.ball(Vector3(cos(i * 2.4) * 0.16, y + 0.02 + (i % 4) * 0.025, sin(i * 2.4) * 0.16), Vector3(0.013, 0.013, 0.013), Color("3a3e42"))
			for x: float in [-0.21, 0.21]: m.box(Vector3(x, y - 0.04, 0), Vector3(0.05, 0.02, 0.09), Color("98a0a6"))
		"lampshade":
			m.cyl(Vector3(0, y - 0.08, 0), 0.27, 0.16, 0.3, Color("f0d8a0"), 15, 0.6, 16).cyl(Vector3(0, y - 0.085, 0), 0.275, 0.272, 0.025, Color("a83a4a"), 0, 0, 16)
			for i in 12: m.bar(Vector3(cos(i * TAU / 12) * 0.27, y - 0.08, sin(i * TAU / 12) * 0.27), Vector3(cos(i * TAU / 12) * 0.27, y - 0.13, sin(i * TAU / 12) * 0.27), 0.01, Color("a83a4a"), 0, 0, 4)
		"raccoonhat":
			_brim(m, y - 0.005, Color("26242c"), Color("8a2f36"), 15, 0.0, 0.5)
			for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.1, y, 0.02), Vector3(x * 0.14, y - 0.2, 0.05), 0.006, Color("e8e4d8"))
		"fedora": # it is a trilby
			var c := Color("33313a")
			m.at(Vector3(0, y, -0.01), Vector3(-6, 0, 3)).cyl(Vector3(0, 0, 0), 0.225, 0.215, 0.02, c, 0, 0, 18).cyl(Vector3(0, 0.015, 0), 0.155, 0.125, 0.14, c, 15, 0, 14)
			m.cyl(Vector3(0, 0.02, 0), 0.158, 0.153, 0.035, Color("8a2f36"), 0, 0, 14)
			m.box(Vector3(0, 0.155, 0), Vector3(0.04, 0.02, 0.2), c.darkened(0.4)).at()
		"foil":
			m.at(Vector3(0, y - 0.03, -0.01), Vector3(-6, 0, 3)).cyl(Vector3(0, 0, 0), 0.19, 0.05, 0.24, Color("c8d2d8"), 0, 0.12, 7)
			m.cyl(Vector3(0, 0, 0), 0.24, 0.18, 0.03, Color("aab6bc"), 0, 0.08, 9).at()
		"sheriff":
			var c := Color("a8906a")
			m.at(Vector3(0, y, 0), Vector3(-4, 0, 0)).cyl(Vector3(0, 0, 0), 0.29, 0.28, 0.02, c, 0, 0, 18).cyl(Vector3(0, 0.015, 0), 0.155, 0.12, 0.17, c, 0, 0, 12).cyl(Vector3(0, 0.02, 0), 0.16, 0.155, 0.03, Color("4a3626"), 0, 0, 12).at()
		"cap":
			var c := _c("hat_c", "4a7a3a")
			m.ball(Vector3(0, y - 0.03, -0.01), Vector3(0.16, 0.11, 0.165), c)
			m.soft(Vector3(0, y - 0.02, 0.19), Vector3(0.2, 0.025, 0.16), 0.02, c.darkened(0.1))
		"operator":
			_brim(m, y, Color("3a3a44"), Color("d83a3a"))
			m.ball(Vector3(-0.19, y - 0.13, 0.02), Vector3(0.05, 0.07, 0.06), Color("1c1c20")).ball(Vector3(0.19, y - 0.13, 0.02), Vector3(0.05, 0.07, 0.06), Color("1c1c20"))
			m.bar(Vector3(0.2, y - 0.15, 0.05), Vector3(0.12, y - 0.25, 0.22), 0.012, Color("1c1c20")).ball(Vector3(0.11, y - 0.25, 0.23), Vector3(0.025, 0.02, 0.025), Color("d83a3a"), 0, 1.4)
		"partyfedora":
			m.cyl(Vector3(0, y - 0.01, 0), 0.165, 0.01, 0.38, Color("c84a2a"), 0, 0.05, 14).ball(Vector3(0, y + 0.38, 0), Vector3(0.05, 0.05, 0.05), Color("c84a2a"), 15, 0.05)
			for q: Array in [[0.05, "e8b03a"], [0.14, "7a4a90"], [0.23, "3a8a8a"]]: m.cyl(Vector3(0, y + q[0], 0), 0.168 - q[0] * 0.408, 0.15 - q[0] * 0.408, 0.04, Color(q[1]), 0, 0.05, 14)
		"gradfedora":
			_brim(m, y, Color("2c2a32"), Color("8a2f36"))
			m.at(Vector3(0, y + 0.17, 0), Vector3(-6, 20, 3)).box(Vector3.ZERO, Vector3(0.36, 0.02, 0.36), Color("1c1a22"), 15).bar(Vector3(0, 0.02, 0), Vector3(0.18, 0.015, 0.1), 0.008, Color("e8b83a")).bar(Vector3(0.18, 0.015, 0.1), Vector3(0.2, -0.13, 0.11), 0.012, Color("e8b83a")).at()
		"hairnet": m.ball(Vector3(0, y - 0.03, -0.01), Vector3(0.17, 0.13, 0.175), Color("e8e8ec"), 15).cyl(Vector3(0, y - 0.05, -0.01), 0.17, 0.17, 0.025, Color("c8d4dc"), 0, 0, 14)
		"stratoliner":
			_brim(m, y, Color("c8b088"), Color("4a3020"), 15, 0.0, 1.22)
			m.ball(Vector3(0.18, y + 0.07, 0.05), Vector3(0.012, 0.07, 0.03), Color("e8e4d8"))
		"hat54": _brim(m, y, Color("5c6a78"), Color("2a3038"), 15, 0.0, 1.12)
		"stakefedora": # most of a shrub
			_brim(m, y, Color("4a5a34"), Color("2c3a22"))
			for i in 9:
				var a := i * TAU / 9 + 0.2
				m.ball(Vector3(cos(a) * 0.17, y + 0.05 + (i % 3) * 0.045, sin(a) * 0.17), Vector3(0.05, 0.035, 0.05), [Color("5a8a3a"), Color("7aa84a"), Color("3f6a30")][i % 3])
			m.bar(Vector3(0.1, y + 0.08, 0), Vector3(0.24, y + 0.34, -0.03), 0.012, Color("6a4a2c")).ball(Vector3(0.25, y + 0.35, -0.03), Vector3(0.07, 0.05, 0.06), Color("7aa84a")).ball(Vector3(0.18, y + 0.24, 0.02), Vector3(0.05, 0.03, 0.05), Color("5a8a3a"))
		"spotter":
			m.ball(Vector3(0, y - 0.03, -0.01), Vector3(0.165, 0.12, 0.17), Color("7a8a5a")).soft(Vector3(0, y - 0.02, 0.19), Vector3(0.2, 0.025, 0.16), 0.02, Color("5a6a40"))
			for x: float in [-0.055, 0.055]: m.at(Vector3(x, y + 0.05, 0.1), Vector3(90, 0, 0)).cyl(Vector3.ZERO, 0.035, 0.048, 0.13, Color("1c1c20"), 0, 0, 10).cyl(Vector3(0, 0.13, 0), 0.04, 0.04, 0.005, Color("8ad8ff"), 0, 0.6, 10).at()
		"pillow":
			m.soft(Vector3(0, y + 0.05, 0), Vector3(0.46, 0.15, 0.38), 0.07, Color("f0ecf4"), 15)
			for x: float in [-0.14, 0.0, 0.14]: m.box(Vector3(x, y + 0.05, 0), Vector3(0.02, 0.154, 0.36), Color("a8b8e0"), 15)
		"asbestos":
			_brim(m, y, Color("c8c8c0"), Color("ff7a2a"), 15, 0.05)
			for i in 6: m.cyl(Vector3(cos(i * TAU / 6) * 0.15, y + 0.03, sin(i * TAU / 6) * 0.15), 0.03, 0.002, 0.1 + (i % 2) * 0.05, Color("ff9a3a"), 0, 1.2, 6)
		"petder":
			m.at(Vector3(0.03, y - 0.01, 0.02), Vector3(-6, 0, 10)).cyl(Vector3.ZERO, 0.12, 0.115, 0.015, Color("f0e8d0"), 15, 0, 14).cyl(Vector3(0, 0.01, 0), 0.08, 0.065, 0.075, Color("f0e8d0"), 15, 0, 12).cyl(Vector3(0, 0.015, 0), 0.082, 0.08, 0.02, Color("d8923a"), 0, 0, 12).at()
		"stargazer":
			m.cyl(Vector3(0, y - 0.02, 0), 0.24, 0.24, 0.02, Color("1c2450"), 15, 0, 20).cyl(Vector3(0, y, 0), 0.165, 0.012, 0.42, Color("26306a"), 15, 0, 16).cyl(Vector3(0, y + 0.01, 0), 0.17, 0.163, 0.035, Color("e8c04a"), 0, 0.2, 16)
			for i in 12: m.ball(Vector3(cos(i * 2.4) * (0.158 - i * 0.0112), y + 0.05 + i * 0.03, sin(i * 2.4) * (0.158 - i * 0.0112)), Vector3(0.016, 0.016, 0.016), Color("fff0a0"), 0, 1.2, 5)
			m.ball(Vector3(0, y + 0.43, 0), Vector3(0.035, 0.035, 0.035), Color("a0ffe0"), 0, 1.4)
		"nightcap":
			m.cyl(Vector3(0, y - 0.03, 0), 0.165, 0.165, 0.05, Color("f0ece0"), 15, 0, 14).cyl(Vector3(0, y + 0.01, 0), 0.155, 0.1, 0.13, Color("5a78b0"), 16, 0, 12)
			m.bar(Vector3(0, y + 0.12, 0), Vector3(0.16, y + 0.2, -0.03), 0.085, Color("5a78b0"), 16, 0, 8, 0.05).bar(Vector3(0.16, y + 0.2, -0.03), Vector3(0.26, y + 0.04, -0.03), 0.05, Color("5a78b0"), 16, 0, 8, 0.02).ball(Vector3(0.27, y, -0.03), Vector3(0.045, 0.045, 0.045), Color("f0ece0"))
		"boater":
			m.cyl(Vector3(0, y, 0), 0.25, 0.25, 0.025, Color("ecdcae"), 0, 0, 20).cyl(Vector3(0, y + 0.02, 0), 0.155, 0.155, 0.12, Color("ecdcae"), 0, 0, 18).cyl(Vector3(0, y + 0.03, 0), 0.16, 0.16, 0.05, Color("c83a32"), 0, 0, 18).cyl(Vector3(0, y + 0.045, 0), 0.162, 0.162, 0.018, Color("f4f0ea"), 0, 0, 18)
			m.ball(Vector3(0.1, y + 0.07, 0.13), Vector3(0.045, 0.045, 0.015), Color("3a6ac8"), 0, 0.2)
		"flossfedora":
			_brim(m, y, Color("ff9ac8"), Color("9ad0ff"))
			for i in 16: m.ball(Vector3(cos(i * 2.4) * (0.1 + (i % 3) * 0.05), y + 0.04 + (i % 4) * 0.045, sin(i * 2.4) * (0.1 + (i % 3) * 0.05)), Vector3(0.05, 0.045, 0.05), Color("ff9ac8") if i % 3 else Color("ffc0dc"), 15, 0.1)
		"straw":
			m.cyl(Vector3(0, y, 0), 0.32, 0.3, 0.02, Color("cdb062"), 0, 0, 16).cyl(Vector3(0, y, 0), 0.155, 0.13, 0.12, Color("cdb062"), 0, 0, 12)
		"bowl": m.cyl(Vector3(0, y - 0.37, 0.0), 0.2, 0.2, 0.05, Color("8c9296"), 0, 0, 16) # and nothing on it
		"fishbowl":
			m.cyl(Vector3(0, y - 0.37, 0.0), 0.2, 0.2, 0.05, Color("8c9296"), 0, 0, 16)
			m.at(Vector3(0, y + 0.13, -0.01), Vector3(-6, 0, 3)).cyl(Vector3.ZERO, 0.225, 0.215, 0.02, Color("2b2a30"), 0, 0, 18).cyl(Vector3(0, 0.015, 0), 0.155, 0.125, 0.13, Color("2b2a30"), 15, 0, 14).cyl(Vector3(0, 0.02, 0), 0.158, 0.153, 0.035, Color("8a2f36"), 0, 0, 14).at()
		"antlers":
			m.cyl(Vector3(0, y - 0.03, 0), 0.172, 0.172, 0.03, Color("7a5234"), 0, 0, 14)
			for x: float in [-1.0, 1.0]: m.bar(Vector3(x * 0.08, y, 0), Vector3(x * 0.2, y + 0.3, 0), 0.02, Color("8a6a44"), 15, 0, 6).bar(Vector3(x * 0.14, y + 0.15, 0), Vector3(x * 0.3, y + 0.19, 0.02), 0.016, Color("8a6a44"), 15, 0, 6)
		"clausfedora":
			_brim(m, y, Color("b8322a"), Color("f4f0ea"), 15, 0.0, 1.05)
			m.cyl(Vector3(0, y - 0.02, 0), 0.315, 0.31, 0.035, Color("f4f0ea"), 15, 0, 20)
			m.bar(Vector3(0, y + 0.2, 0), Vector3(0.2, y + 0.19, -0.06), 0.06, Color("b8322a"), 15, 0, 9, 0.025).ball(Vector3(0.24, y + 0.16, -0.07), Vector3(0.055, 0.055, 0.055), Color("f4f0ea"), 15)
		"santa":
			m.cyl(Vector3(0, y - 0.03, 0), 0.18, 0.18, 0.07, Color("f4f0ea"), 15, 0, 14)
			m.bar(Vector3(0, y + 0.02, 0), Vector3(0.05, y + 0.2, -0.05), 0.15, Color("b8322a"), 15, 0, 12, 0.09)
			m.bar(Vector3(0.05, y + 0.2, -0.05), Vector3(0.2, y + 0.16, -0.08), 0.09, Color("b8322a"), 15, 0, 10, 0.03)
			m.ball(Vector3(0.22, y + 0.14, -0.08), Vector3(0.055, 0.055, 0.055), Color("f4f0ea"), 15)
		"propeller":
			for i in 8:
				var a := i * TAU / 8
				m.ball(Vector3(cos(a) * 0.075, y + 0.0, sin(a) * 0.075), Vector3(0.09, 0.1, 0.09), [Color("c83a32"), Color("e8c040"), Color("3a7ac8"), Color("4aa050")][i % 4], 0, 0, 5, 7)
			m.cyl(Vector3(0, y + 0.08, 0), 0.015, 0.015, 0.09, Color("d8d4c8"))
			m.at(Vector3(0, y + 0.17, 0), Vector3(0, 35, 0)).box(Vector3.ZERO, Vector3(0.34, 0.012, 0.05), Color("e8c040")).at()
		"deerstalker":
			for z: float in [-1.0, 1.0]:
				m.at(Vector3(0, y, z * 0.16), Vector3(z * 14, 0, 0)).soft(Vector3.ZERO, Vector3(0.22, 0.025, 0.16), 0.02, Color("8a6f4a"), 16).at()
			m.ball(Vector3(0, y + 0.01, 0), Vector3(0.165, 0.13, 0.17), Color("9a7e56"), 16)
			for x: float in [-1.0, 1.0]:
				m.soft(Vector3(x * 0.1, y + 0.1, 0), Vector3(0.12, 0.09, 0.14), 0.03, Color("8a6f4a"), 16)
			m.ball(Vector3(0, y + 0.15, 0), Vector3(0.03, 0.03, 0.03), Color("5a4430"))
		"wizard":
			m.cyl(Vector3(0, y, 0), 0.29, 0.28, 0.02, Color("3a3a8a"), 15, 0, 16)
			m.bar(Vector3(0, y, 0), Vector3(0.03, y + 0.3, -0.03), 0.155, Color("3a3a8a"), 15, 0, 12, 0.08)
			m.bar(Vector3(0.03, y + 0.3, -0.03), Vector3(0.13, y + 0.48, -0.08), 0.08, Color("3a3a8a"), 15, 0, 10, 0.012)
			for i in 5:
				var a := i * TAU / 5
				m.ball(Vector3(cos(a) * 0.13, y + 0.08 + (i % 3) * 0.05, sin(a) * 0.13), Vector3(0.025, 0.025, 0.025), Color("ffd860"), 0, 0.8, 4, 5)
		"viking":
			m.ball(Vector3(0, y - 0.02, 0), Vector3(0.17, 0.16, 0.175), Color("9aa2a8"))
			m.cyl(Vector3(0, y - 0.03, 0), 0.178, 0.174, 0.045, Color("b8923a"), 0, 0, 14)
			m.box(Vector3(0, y - 0.06, 0.17), Vector3(0.03, 0.12, 0.02), Color("b8923a"))
			for x: float in [-1.0, 1.0]:
				m.bar(Vector3(x * 0.15, y + 0.03, 0), Vector3(x * 0.27, y + 0.09, 0), 0.05, Color("e0d8bc"), 0, 0, 8, 0.04)
				m.bar(Vector3(x * 0.27, y + 0.09, 0), Vector3(x * 0.3, y + 0.26, 0), 0.04, Color("e0d8bc"), 0, 0, 8, 0.006)
		"tophat":
			m.at(Vector3(0, y, 0), Vector3(-5, 0, 4)).cyl(Vector3.ZERO, 0.24, 0.24, 0.02, Color("1c1b20"), 0, 0, 18).cyl(Vector3(0, 0.01, 0), 0.15, 0.165, 0.27, Color("1c1b20"), 15, 0, 16).cyl(Vector3(0, 0.015, 0), 0.155, 0.156, 0.045, Color("7a3a8a"), 0, 0, 16).at()
		"crown":
			m.cyl(Vector3(0, y - 0.02, 0), 0.14, 0.155, 0.08, Color("e8b83a"), 0, 0.1, 10)
			for i in 6:
				var a := i * TAU / 6
				m.bar(Vector3(cos(a) * 0.145, y + 0.05, sin(a) * 0.145), Vector3(cos(a) * 0.165, y + 0.15, sin(a) * 0.165), 0.035, Color("e8b83a"), 0, 0.1, 5, 0.006)
		"visor": # open on top
			var c := _c("hat_c", "f0ece0")
			m.cyl(Vector3(0, y - 0.045, -0.01), 0.166, 0.162, 0.05, c, 0, 0, 18)
			m.soft(Vector3(0, y - 0.03, 0.2), Vector3(0.24, 0.022, 0.17), 0.02, c.darkened(0.12))
		"papercap": # folded, with a red stripe
			m.box(Vector3(0, y + 0.02, -0.01), Vector3(0.21, 0.1, 0.3), Color("f8f4ea")).box(Vector3(0, y + 0.0, -0.01), Vector3(0.216, 0.03, 0.306), Color("c8443a")).box(Vector3(0, y + 0.08, -0.01), Vector3(0.07, 0.05, 0.28), Color("ece6d6"))
		"veil": # they can't see in. He can't see out
			m.cyl(Vector3(0, y, 0), 0.3, 0.3, 0.022, Color("f0e4bc"), 15, 0, 20).ball(Vector3(0, y + 0.01, 0), Vector3(0.165, 0.14, 0.17), Color("f0e4bc"), 15).cyl(Vector3(0, y + 0.02, 0), 0.17, 0.168, 0.03, Color("8a6a3a"), 0, 0, 16)
			for i in 20:
				var a := TAU * i / 20.0
				var b := a + TAU / 20.0
				m.bar(Vector3(cos(a) * 0.27, y - 0.01, sin(a) * 0.27), Vector3(cos(a) * 0.22, y - 0.34, sin(a) * 0.22), 0.006, Color("3a3a34"))
				for h in 5: m.bar(Vector3(cos(a), 0, sin(a)) * (0.262 - h * 0.012) + Vector3(0, y - 0.06 - h * 0.07, 0), Vector3(cos(b), 0, sin(b)) * (0.262 - h * 0.012) + Vector3(0, y - 0.06 - h * 0.07, 0), 0.005, Color("3a3a34"))
		"bucket": # it's pulled well down
			var c := _c("hat_c", "7a8252")
			m.cyl(Vector3(0, y - 0.03, 0), 0.24, 0.18, 0.055, c, 15, 0, 18).cyl(Vector3(0, y + 0.02, 0), 0.182, 0.145, 0.12, c, 15, 0, 16)
			m.cyl(Vector3(0, y + 0.025, 0), 0.185, 0.18, 0.025, c.darkened(0.25), 0, 0, 16)
		"bowler":
			m.cyl(Vector3(0, y, 0), 0.22, 0.22, 0.02, Color("2a2624"), 0, 0, 16).ball(Vector3(0, y + 0.02, 0), Vector3(0.16, 0.15, 0.16), Color("2a2624"))
		"cow":
			m.ball(Vector3(0, y - 0.06, -0.02), Vector3(0.19, 0.17, 0.19), Color("e0dcd4"), 18)
			for x: float in [-1.0, 1.0]:
				m.ball(Vector3(x * 0.22, y, 0), Vector3(0.09, 0.04, 0.05), Color("d8a49a"))
				m.bar(Vector3(x * 0.09, y + 0.07, 0), Vector3(x * 0.14, y + 0.19, 0), 0.025, Color("d8c8a0"), 0, 0, 5, 0.008)
			m.ball(Vector3(0, y - 0.02, 0.17), Vector3(0.09, 0.06, 0.08), Color("d8a49a"))
		"wig":
			for i in 8:
				var a := i * TAU / 8
				m.ball(Vector3(cos(a) * 0.15, y, sin(a) * 0.13 - 0.02), Vector3(0.09, 0.1, 0.09), Color("c8a060"), 6)
			m.ball(Vector3(0, y + 0.07, -0.02), Vector3(0.16, 0.12, 0.15), Color("c8a060"), 6)


func _eye(parent: Node3D, at: Vector3, r: float, pupil: float, lid := Color.WHITE) -> void:
	var e := _part(parent, at, func(m: Kit.Mesher) -> void:
		m.ball(Vector3.ZERO, Vector3(r, r * 1.1, r * 0.55), Color("f2efe6"), 0, 0.06, 5, 9)
		m.ball(Vector3(0, 0, r * 0.5), Vector3(pupil, pupil * 1.1, r * 0.25), _c("eye", "2a221e"), 0, 0, 5, 8))
	_eyes.append(e)


func _build_vleem() -> void:
	var skin := _c("skin", "a48cc4")
	var wide: float = look.get("wide", 1.0)
	_hip_y = 0.34
	_hips = _part(self, Vector3(0, _hip_y, 0), func(_m: Kit.Mesher) -> void: pass)
	_torso = _part(_hips, Vector3(0, 0, 0), func(m: Kit.Mesher) -> void:
		var in_ := 0.88 if look.has("coat") else 1.0 # all of it goes in under the coat
		m.ball(Vector3(0, 0.2, 0), Vector3(0.36 * wide * in_, 0.34, 0.33 * wide * in_), skin)
		m.cyl(Vector3(0, 0.28, 0), 0.34 * wide * in_, 0.17, 0.52 if in_ == 1.0 else 0.53, skin, 0, 0, 14)
		if not look.has("coat"): m.ball(Vector3(0, 0.18, 0.09), Vector3(0.27 * wide, 0.25, 0.27 * wide), skin.lightened(0.22))
		if look.has("coat"):
			var cc := _c("coat", "b09a70")
			m.cyl(Vector3(0, -0.14, -0.02), 0.42 * wide, 0.24, 0.94, cc, 15, 0, 14)
			_drape(m, Vector2(0, 0.32), Vector2(0.03, 0.86), cc.darkened(0.3), 0, 0.01)
			m.cyl(Vector3(0, 0.22, -0.02), 0.41 * wide, 0.40 * wide, 0.06, cc.darkened(0.35), 0, 0, 14)
		if look.has("apron"):
			_drape(m, Vector2(0, 0.26), Vector2(0.42 * wide, 0.5), _c("apron", "e8e0d0"), 16)
		if look.has("tie"):
			_drape(m, Vector2(0, 0.42), Vector2(0.09, 0.34), _c("tie", "c84a42"), 0, 0.02)
			_drape(m, Vector2(0, 0.61), Vector2(0.12, 0.07), _c("tie", "c84a42"), 0, 0.034)
		if look.has("lanyard"):
			var lc := _c("lanyard", "e8c84a")
			for x: float in [-1.0, 1.0]:
				var last := Vector3.ZERO
				for i in 8:
					var at := Vector2(x * 0.14, 0.7).lerp(Vector2(0, 0.35), i / 7.0)
					var p := Vector3(at.x, at.y, _front(at.x, at.y) + 0.008)
					if i > 0: m.bar(last, p, 0.012, lc, 0, 0, 4)
					last = p
			_drape(m, Vector2(0, 0.27), Vector2(0.13, 0.17), Color("f0ece0"))
			_drape(m, Vector2(0, 0.29), Vector2(0.07, 0.07), skin.darkened(0.2), 0, 0.022)
		if look.has("belt"):
			m.cyl(Vector3(0, 0.14, 0), 0.37 * wide, 0.365 * wide, 0.08, Color("4a4a56"), 0, 0, 14)
			m.box(Vector3(0, 0.18, 0.36 * wide), Vector3(0.12, 0.09, 0.03), Color("d8b83a"))
		if look.has("sash"):
			m.at(Vector3(0, 0.32, 0.0), Vector3(0, 0, 32)).cyl(Vector3(0, -0.05, 0), 0.36 * wide, 0.34 * wide, 0.11, _c("sash", "8a2f36"), 0, 0, 14).at())
	_head = _part(_torso, Vector3(0, 0.78, 0), func(m: Kit.Mesher) -> void:
		m.ball(Vector3(0, 0.06, 0), Vector3(0.215, 0.2, 0.2), skin)
		for i in 3:
			m.ball(Vector3(-0.1 + i * 0.1, 0.2 - absf(i - 1) * 0.02, -0.12), Vector3(0.035, 0.03, 0.03), skin.darkened(0.2), 0, 0, 4, 6)
		if look.has("spots"):
			for i in 5:
				m.ball(Vector3(sin(i * 1.7) * 0.17, 0.1 + cos(i * 2.3) * 0.08, -0.12), Vector3(0.04, 0.04, 0.03), _c("spots", "7a5a9a"), 0, 0, 4, 6)
		if look.has("beard"):
			m.ball(Vector3(0, -0.09, 0.09), Vector3(0.16, 0.08, 0.13), _c("beard_c", "4a3a5a"), 6)
			m.ball(Vector3(0, -0.15, 0.08), Vector3(0.11, 0.07, 0.1), _c("beard_c", "4a3a5a"), 6)
		if look.has("tache"):
			m.soft(Vector3(0, 0.045, 0.21), Vector3(0.24, 0.06, 0.05), 0.025, Color("3a2a20"))
		_hat(m, look.get("hat", ""), 0.21))
	var count: int = look.get("eyes", 2)
	var under := look.has("hat") # with a hat on, the eyes sit in front, below the brim
	for i in count:
		var x := (i - (count - 1) / 2.0) * 0.17
		var s := _part(_head, Vector3(x, 0.08 if under else 0.19, 0.115 - maxf(0.0, absf(x) - 0.1) * 1.4 if under else 0.04), func(m: Kit.Mesher) -> void:
			var up := 0.0 if under else 0.24
			m.bar(Vector3.ZERO, Vector3(x * 0.4, up, 0.03), 0.035, skin, 0, 0, 7)
			m.ball(Vector3(x * 0.4, up + 0.05, 0.03), Vector3(0.1, 0.1, 0.09), skin))
		_stalks.append(s)
		_eye(s, Vector3(x * 0.4, (0.0 if under else 0.24) + 0.06, 0.085), 0.078, 0.036)
	_mouth = _part(_head, Vector3(0, -0.02, 0.185), func(m: Kit.Mesher) -> void: m.soft(Vector3.ZERO, Vector3(0.18, 0.028, 0.05), 0.013, Color("4a2a4a")))
	var sleeve := _c("coat", "b09a70") if look.has("coat") else skin
	for x: float in [-1.0, 1.0]:
		var a := _part(_torso, Vector3(x * 0.24, 0.55, 0), func(m: Kit.Mesher) -> void: m.bar(Vector3.ZERO, Vector3(x * 0.04, -0.28, 0), 0.055, sleeve, 0, 0, 8, 0.045))
		_arm.append(a)
		_fore.append(_part(a, Vector3(x * 0.04, -0.28, 0), func(m: Kit.Mesher) -> void:
			m.bar(Vector3.ZERO, Vector3(0, -0.24, 0.02), 0.045, sleeve, 0, 0, 8, 0.05)
			for i in 3:
				m.ball(Vector3((i - 1) * 0.045, -0.29, 0.03), Vector3(0.03, 0.055, 0.03), skin.lightened(0.1), 0, 0, 4, 6)))
		var l := _part(_hips, Vector3(x * 0.15 * wide, 0.0, 0), func(m: Kit.Mesher) -> void: m.bar(Vector3.ZERO, Vector3(0, -0.18, 0), 0.1, skin.darkened(0.08), 0, 0, 9, 0.085))
		_leg.append(l)
		_shin.append(_part(l, Vector3(0, -0.17, 0), func(m: Kit.Mesher) -> void:
			m.soft(Vector3(0, -0.1, 0.04), Vector3(0.19, 0.14, 0.27), 0.07, skin.darkened(0.12))))


func face_to(p: Vector3) -> void:
	var d := p - global_position
	if Vector2(d.x, d.z).length() > 0.05:
		turn(atan2(d.x, d.z))


func turn(a: float, now := false) -> void:
	_turn_to = a
	_turning = true
	if now:
		rotation.y = a


func facing() -> Vector3:
	return Vector3(sin(rotation.y), 0, cos(rotation.y))


## Changes clothes: rebuilds the body from new parts.
func wear(l: Dictionary) -> void:
	for c in [_hips, _zz]:
		if c:
			c.queue_free()
	_zz = null
	for list: Array in [_arm, _fore, _leg, _shin, _eyes, _stalks]:
		list.clear()
	look = l
	alien = blob(l)
	tall = l.get("tall", 1.0)
	_build()
	if _ghost: show_through()


var _away := false # he's been out of sight, so he needn't ease into anything

func _process(dt: float) -> void:
	_t += dt
	if _turning:
		rotation.y = lerp_angle(rotation.y, _turn_to, 1.0 - exp(-dt * 12.0))
	talking = maxf(0.0, talking - dt)
	if not visible: # round a corner, or indoors: nobody sees what his arms are doing
		_away = true
		return
	if look.has("goose"):
		_waddle(dt)
		return
	if look.has("sock") or look.has("cube"):
		_hop(dt)
		return
	var k := 1.0 - exp(-dt * 14.0) if not _away else 1.0
	_away = false
	var walk := clampf(speed / 1.6, 0.0, 1.0)
	var run := clampf((speed - 2.6) / 1.6, 0.0, 1.0)
	var pace := (5.2 + run * 3.0) * (1.25 if alien else 1.0)
	var before := _step
	if speed > 0.1 and pose != "ride":
		_step += dt * pace * clampf(speed / 2.0, 0.7, 1.3)
		if floorf(before / PI) != floorf(_step / PI):
			stepped.emit()
	var sw := sin(_step) * walk
	var breathe := sin(_t * 1.8)
	var hip := Vector3(0, _hip_y + absf(cos(_step)) * 0.035 * walk + breathe * 0.004, 0)
	var hipr := Vector3.ZERO
	var tor := Vector3(0.05 * walk + 0.13 * run, sw * 0.08, sw * (0.09 if alien else 0.03))
	var head := Vector3(0, sin(_t * 0.43) * 0.16, breathe * 0.01)
	var stride := 0.55 + run * 0.35
	var l0 := Vector3(sw * stride, 0, 0); var l1 := Vector3(-sw * stride, 0, 0)
	var s0 := Vector3(maxf(0, -cos(_step)) * walk * (0.7 + run * 0.6), 0, 0); var s1 := Vector3(maxf(0, cos(_step)) * walk * (0.7 + run * 0.6), 0, 0)
	var out := 0.22 if look.get("belly", 0.0) > 0.5 else 0.1
	if alien: out = 0.35
	var a0 := Vector3(-sw * stride * 0.8, 0, -out); var a1 := Vector3(sw * stride * 0.8, 0, out)
	var f0 := Vector3(-0.12 - run * 1.2, 0, 0); var f1 := Vector3(-0.12 - run * 1.2, 0, 0)
	if sneaking and pose == "stand":
		hip.y -= 0.16 if not alien else 0.05
		tor.x += 0.5
		head.x = -0.35
		l0.x -= 0.6; l1.x -= 0.6; s0.x += 1.0; s1.x += 1.0
		a0.x -= 0.6; a1.x -= 0.6; f0.x = -1.4; f1.x = -1.4
	if puffed and pose == "stand" and not sneaking and not _sat:
		var still := 1.0 - walk
		var pant := sin(_t * 7.0)
		tor.x += 0.16 * walk + (0.62 + pant * 0.05) * still
		head.x += (0.12 + pant * 0.05) * walk - (0.12 + pant * 0.06) * still
		hip.y -= 0.05 * still
		l0.x -= 0.32 * still; l1.x -= 0.32 * still; s0.x += 0.5 * still; s1.x += 0.5 * still
		a0.x -= 0.75 * still; a1.x -= 0.75 * still; f0.x -= 0.25 * still; f1.x -= 0.25 * still
	if _lap:
		_lap.visible = _sat or pose in ["sit", "type"]
		_skirt.visible = not _lap.visible
	if _sat: # his legs are staying where they are
		hip.y = 0.52 if not alien else 0.42
		l0 = Vector3(-1.5, 0, -0.12); l1 = Vector3(-1.5, 0, 0.12); s0 = Vector3(1.45, 0, 0); s1 = Vector3(1.45, 0, 0)
	match pose:
		"shamble": # up, but not awake
			var sh := sin(_t * 2.1 + tall * 40.0)
			tor = Vector3(0.24, sh * 0.12, sh * 0.13); head = Vector3(0.42, sh * 0.1, 0.38 + sh * 0.08)
			a0 = Vector3(-1.05 + sh * 0.12, 0, -0.1); a1 = Vector3(-0.85 - sh * 0.12, 0, 0.12); f0 = Vector3(-0.35, 0, 0); f1 = Vector3(-0.5, 0, 0)
			l0 *= 0.6; l1 *= 0.6; s1 = Vector3.ZERO
		"tee": # nobody told the arms
			hip.y = _hip_y; tor = Vector3.ZERO; head = Vector3.ZERO
			a0 = Vector3(0, 0, -PI / 2); a1 = Vector3(0, 0, PI / 2); f0 = Vector3.ZERO; f1 = Vector3.ZERO
		"sit":
			hip.y = 0.52 if not alien else 0.42
			l0 = Vector3(-1.5, 0, -0.12); l1 = Vector3(-1.5, 0, 0.12); s0 = Vector3(1.45, 0, 0); s1 = Vector3(1.45, 0, 0)
			a0 = Vector3(-0.35, 0, -0.1); a1 = Vector3(-0.35, 0, 0.1); f0.x = -0.8; f1.x = -0.8
		"ride": # his feet go where the pedals are
			hip = Vector3(0, 0.79 + stood * 0.16, -0.2 + stood * 0.16)
			tor = Vector3(0.1 + stood * 0.3, 0, sin(crank) * (0.02 + stood * 0.07))
			head.x = -0.06 - stood * 0.2
			a0 = Vector3(-0.96 - stood * 0.12, 0, -0.16); a1 = Vector3(-0.96 - stood * 0.12, 0, 0.16); f0 = Vector3(-0.12, 0, 0); f1 = Vector3(-0.12, 0, 0)
			var bent := [Vector2.ZERO, Vector2.ZERO]
			for i in 2:
				var to := Vector2(sin(crank + i * PI) * 0.12, 0.27 + cos(crank + i * PI) * 0.12 + 0.05) - Vector2(hip.z, hip.y - 0.02) # forward, and up
				var far := clampf(to.length(), 0.2, 0.72)
				bent[i] = Vector2(-(atan2(to.x, -to.y) + acos(far / 0.74)), 2.0 * acos(far / 0.74))
			l0 = Vector3(bent[0].x, 0, -0.16); l1 = Vector3(bent[1].x, 0, 0.16); s0 = Vector3(bent[0].y, 0, 0); s1 = Vector3(bent[1].y, 0, 0)
			_leg[0].rotation = l0; _leg[1].rotation = l1; _shin[0].rotation = s0; _shin[1].rotation = s1 # they'd never keep up
		"type":
			hip.y = 0.52
			l0 = Vector3(-1.5, 0, -0.12); l1 = Vector3(-1.5, 0, 0.12); s0 = Vector3(1.45, 0, 0); s1 = Vector3(1.45, 0, 0)
			tor.x = 0.12
			a0 = Vector3(-0.75, 0.2, -0.05); a1 = Vector3(-0.75, -0.2, 0.05); f0.x = -0.75 + sin(_t * 17) * 0.1; f1.x = -0.75 + cos(_t * 19) * 0.1
			head.y = sin(_t * 0.7) * 0.06
		"lie":
			hip = Vector3(0, 0.16, 0)
			hipr = Vector3(-PI / 2, 0, 0)
			tor = Vector3.ZERO
			head = Vector3(0, sin(_t * 0.4) * 0.3, 0)
			a0 = Vector3(0, 0, -0.25); a1 = Vector3(0, 0, 0.25); l0 = Vector3(0, 0, -0.08); l1 = Vector3(0, 0, 0.08); s0 = Vector3.ZERO; s1 = Vector3.ZERO
		"float":
			hip.y += 0.1 + sin(_t * 1.6) * 0.08
			hipr = Vector3(sin(_t * 0.9) * 0.35 - 0.3, 0, cos(_t * 0.7) * 0.25)
			l0 = Vector3(sin(_t * 5) * 0.6, 0, -0.2); l1 = Vector3(-sin(_t * 5) * 0.6, 0, 0.2); s0.x = 0.6; s1.x = 0.6
			a0 = Vector3(-2.4 + sin(_t * 9) * 0.5, 0, -0.6); a1 = Vector3(-2.4 - sin(_t * 9) * 0.5, 0, 0.6)
		"panic":
			a0 = Vector3(-2.7 + sin(_t * 15) * 0.3, 0, -0.35); a1 = Vector3(-2.7 + cos(_t * 15) * 0.3, 0, 0.35); f0.x = -0.3; f1.x = -0.3
			head.x = -0.2
			hip.y += absf(sin(_t * 11)) * 0.03
		"ground": # sat on the grass, by the water
			hip.y = 0.17 + breathe * 0.004
			l0 = Vector3(-1.75, 0, -0.16); l1 = Vector3(-1.62, 0, 0.16); s0 = Vector3(0.75, 0, 0); s1 = Vector3(0.5, 0, 0)
			tor.x = 0.12
			a0 = Vector3(-0.75, 0, 0.12); a1 = Vector3(-0.75, 0, -0.12); f0.x = -0.35; f1.x = -0.35
		"cower":
			hip.y -= 0.3 if not alien else 0.08
			tor.x = 0.7
			l0.x = -1.2; l1.x = -1.2; s0.x = 1.9; s1.x = 1.9
			a0 = Vector3(-2.3, 0.4, 0.2); a1 = Vector3(-2.3, -0.4, -0.2); f0.x = -1.5; f1.x = -1.5
			tor.z = sin(_t * 30) * 0.02
		"point":
			a1 = Vector3(-1.55 + sin(_t * 6) * 0.04, 0, 0.1); f1.x = -0.05
		"hold":
			a0 = Vector3(-0.8, 0, 0.1); a1 = Vector3(-0.8, 0, -0.1); f0.x = -1.0; f1.x = -1.0
		"cheer":
			a0 = Vector3(-2.8, 0, -0.4 + sin(_t * 9) * 0.2); a1 = Vector3(-2.8, 0, 0.4 - sin(_t * 9) * 0.2)
			hip.y += absf(sin(_t * 7)) * 0.08
		"lecture": # one finger up. Actually...
			a1 = Vector3(-2.0 + sin(_t * 8) * 0.2, 0, 0.25); f1.x = -0.9
			a0 = Vector3(0.2, 0, -0.5); f0.x = -1.4
			head.x = -0.12 + sin(_t * 9) * 0.05
		"bored":
			head.x = 0.35 + sin(_t * 1.3) * 0.15; head.z = 0.2
			tor.x = 0.18
			a0 = Vector3(0, 0, -0.08); a1 = Vector3(0, 0, 0.08)
		"asleep":
			hip.y = 0.2 if not alien else _hip_y - 0.12
			head = Vector3(0.5 + breathe * 0.05, 0, 0.25)
			l0 = Vector3(-1.4, 0, -0.2); l1 = Vector3(-1.4, 0, 0.2); s0 = Vector3.ZERO; s1 = Vector3.ZERO
			a0 = Vector3(0, 0, -0.15); a1 = Vector3(0, 0, 0.15); tor.x = 0.1
		"arms":
			a0 = Vector3(-0.75, 0.6, 0.5); a1 = Vector3(-0.75, -0.6, -0.5); f0.x = -1.7; f1.x = -1.7
		"hips":
			a0 = Vector3(0.25, 0, -0.75); a1 = Vector3(0.25, 0, 0.75); f0 = Vector3(-0.4, 0, 1.3); f1 = Vector3(-0.4, 0, -1.3)
	if talking > 0.0:
		head.x += sin(_t * 9.0) * 0.05
		head.z += sin(_t * 5.3) * 0.05
		if pose == "stand" and act == "":
			a1.x -= 0.5 + sin(_t * 4.0) * 0.25; f1.x -= 0.7
	if act != "" and walk < 0.1 and not sneaking and not puffed and pose in ["stand", "sit"]:
		var on := 1.0 if talking > 0.0 else 0.25 # it's held till the next line, only quieter
		match act:
			"shout": head.x -= 0.14
			"ask": head.z += 0.17
			"low": head.x += 0.3; tor.x += 0.07
			"read": head.x += 0.34; head.y = 0.0
			"aside": head.z -= 0.16; head.y = 0.35
		if pose == "stand":
			match act:
				"shout":
					a0 = Vector3(-1.05 + sin(_t * 9.0) * 0.22 * on, 0, -0.62); a1 = Vector3(-1.05 + cos(_t * 9.0) * 0.22 * on, 0, 0.62); f0.x = -0.75; f1.x = -0.75
				"ask":
					a0 = Vector3(-0.3, 0, -0.42 - out); a1 = Vector3(-0.3 - sin(_t * 4.0) * 0.12 * on, 0, 0.42 + out); f0.x = -1.15; f1.x = -1.15
				"low":
					a0 = Vector3(-0.42, 0, 0.16); a1 = Vector3(-0.42, 0, -0.16); f0.x = -0.75; f1.x = -0.75
				"read":
					a0 = Vector3(-0.75, 0, 0.12); a1 = Vector3(-0.75, 0, -0.12); f0.x = -1.0; f1.x = -1.0
				"aside":
					a1 = Vector3(-1.1, 0, 0.1); f1 = Vector3(-1.95, 0, -0.3)
				"there":
					a1 = Vector3(-1.4 + sin(_t * 6.0) * 0.06 * on, 0, 0.28); f1.x = -0.1
				"one":
					a1 = Vector3(-1.55 + sin(_t * 7.0) * 0.16 * on, 0, 0.2); f1.x = -1.1
				"left":
					a0.x -= 0.5 + sin(_t * 4.0) * 0.25 * on; f0.x -= 0.7
				_:
					a1.x -= 0.5 + sin(_t * 4.0) * 0.25 * on; f1.x -= 0.7
	if heed and is_instance_valid(heed) and walk < 0.1 and pose in ["stand", "sit", "arms", "hips", "hold"]:
		var to := heed.global_position - global_position
		var round_ := wrapf(atan2(to.x, to.z) - global_rotation.y, -PI, PI)
		if absf(round_) < 2.3: head.y = clampf(round_, -0.95, 0.95)
	if lift >= 0.0:
		a0 = Vector3(-0.1, 0, lerpf(-0.18, -2.7, lift)); a1 = Vector3(-0.1, 0, lerpf(0.18, 2.7, lift)); f0 = Vector3(-0.15, 0, 0); f1 = Vector3(-0.15, 0, 0)
	head.x += nod
	if gaze != Vector2.ZERO:
		head.y = gaze.x
		head.x += gaze.y
	if knee > 0.0: l0.x -= 1.2 * knee; s0.x += 1.9 * knee
	if crouch > 0.0:
		hip.y -= 0.36 * crouch
		l0.x -= 1.15 * crouch; l1.x -= 1.15 * crouch; s0.x += 2.05 * crouch; s1.x += 2.05 * crouch
	tor += bend
	_hips.position = _hips.position.lerp(hip, k)
	_hips.rotation = _hips.rotation.lerp(hipr, k)
	_torso.rotation = _torso.rotation.lerp(tor, k)
	_head.rotation = _head.rotation.lerp(head, k)
	_arm[0].rotation = _arm[0].rotation.lerp(a0, k); _arm[1].rotation = _arm[1].rotation.lerp(a1, k)
	_fore[0].rotation = _fore[0].rotation.lerp(f0, k); _fore[1].rotation = _fore[1].rotation.lerp(f1, k)
	_leg[0].rotation = _leg[0].rotation.lerp(l0, k); _leg[1].rotation = _leg[1].rotation.lerp(l1, k)
	_shin[0].rotation = _shin[0].rotation.lerp(s0, k); _shin[1].rotation = _shin[1].rotation.lerp(s1, k)
	for i in 2: if reach[i] != null: _reach(i, reach[i])
	var dozing := pose == "asleep" or pose == "lie" and has_meta("out") # in bed for the night (hours.gd)
	var shut := 0.12 if fmod(_t, 3.7) < 0.12 or dozing else (0.55 if pose == "bored" else 1.0)
	if lids >= 0.0: shut = maxf(0.12, lids)
	for i in _eyes.size():
		_eyes[i].scale = Vector3(1, shut, 1)
	for i in _stalks.size():
		_stalks[i].rotation = Vector3(sin(_t * 1.3 + i * 1.7) * 0.13 - tor.x, 0, cos(_t * 1.1 + i) * 0.14 + (0.7 * (i * 2 - 1) if pose == "asleep" else 0.0))
	_mouth.scale.y = 1.0 + (absf(sin(_t * 13.0)) * (4.0 if not alien else 2.6) if talking > 0.0 else (3.0 if pose in ["panic", "float"] else 0.0))
	if gape >= 0.0 and _mouth: _mouth.scale.y = 1.0 + gape * 5.0
	if dozing and _zz == null:
		_zz = Kit.label(Transform3D(Basis(), Vector3(0.2, 1.5, 0)), "z", 0.4, Color("cfe0ff"))
		_zz.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		_zz.shaded = false
		add_child(_zz)
	if _zz:
		_zz.visible = dozing
		_zz.text = "z" if fmod(_t, 1.8) < 0.6 else ("zz" if fmod(_t, 1.8) < 1.2 else "zZz")
		_zz.position = Vector3(0.2, 1.35 + fmod(_t, 1.8) * 0.15, 0) if pose == "asleep" else Vector3(0.15, 0.75 + fmod(_t, 1.8) * 0.15, -0.9)


## His hand goes to a place in the world, elbow and all.
func _reach(i: int, to: Vector3) -> void:
	var a := _arm[i]
	var up := absf(_fore[i].position.y)
	var low := 0.29
	var d := (a.get_parent() as Node3D).global_transform.affine_inverse() * to - a.position
	var far := maxf(d.length(), 0.12)
	var s := clampf(far / (up + low), 1.0, 1.5)
	far = minf(far / s, up + low - 0.001)
	var bent := acos(clampf((far * far - up * up - low * low) / (2.0 * up * low), -1.0, 1.0))
	var hand := Vector3(0, -up - low * cos(bent), low * sin(bent))
	var q := Quaternion(hand.normalized(), d.normalized()) if d.length() > 0.01 else Quaternion.IDENTITY
	a.basis = Basis(q) * Basis.from_scale(Vector3(1, s, 1))
	_fore[i].rotation = Vector3(-bent, 0, 0)


## A small ball of static that says something is wrong with this person.
func flash(c: Color, a: float) -> void:
	for m in find_children("*", "MeshInstance3D", true, false):
		m.set_instance_shader_parameter("flash", Color(c, a))

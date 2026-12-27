extends Node
## Makes every solid thing in the game out of simple shapes, once each, and hands out copies.

var solid: ShaderMaterial
var building: ShaderMaterial # the same, for one he's near: see Place._see_round()
var ghost: ShaderMaterial
var meshes := {}
var sizes := {}
var bold: Font = _letters(preload("res://fonts/bold.ttf"))
var hand: Font = _letters(preload("res://fonts/hand.ttf"))
var ui: Font = _letters(preload("res://fonts/ui.ttf"))
var pc: Font = _letters(preload("res://fonts/pc.ttf"))
var title: Font = _letters(preload("res://fonts/title.ttf"))
var black: Font = _letters(preload("res://fonts/black.ttf")) # the newspaper's name, and its news
var post: Font = _letters(preload("res://fonts/post.ttf"))
var post_bold: Font = _letters(preload("res://fonts/post-bold.ttf"))
var post_italic: Font = _letters(preload("res://fonts/post-italic.ttf"))
## Large text. The letters themselves are cut bigger in a copy of the font, so whatever measures its words before it draws
## them finds room for them, and nothing has to ask. Headlines are large already.
const LARGE := 1.2
var large := 1.0 # how much bigger they are now
var _cut := {} # the fonts as they come, and their big copies
var seen_a: ImageTexture
var seen_b: ImageTexture


func _enter_tree() -> void:
	var white := Image.create(4, 4, false, Image.FORMAT_R8)
	white.fill(Color.WHITE)
	seen_a = ImageTexture.create_from_image(white)
	seen_b = ImageTexture.create_from_image(white)
	var rs := RenderingServer
	rs.global_shader_parameter_add("vision_a", rs.GLOBAL_VAR_TYPE_SAMPLER2D, seen_a)
	rs.global_shader_parameter_add("vision_b", rs.GLOBAL_VAR_TYPE_SAMPLER2D, seen_b)
	rs.global_shader_parameter_add("vision_mix", rs.GLOBAL_VAR_TYPE_FLOAT, 1.0)
	rs.global_shader_parameter_add("vision_rect", rs.GLOBAL_VAR_TYPE_VEC4, Vector4(-500, -500, 1000, 1000))
	rs.global_shader_parameter_add("player_at", rs.GLOBAL_VAR_TYPE_VEC3, Vector3.ZERO)
	rs.global_shader_parameter_add("open_sky", rs.GLOBAL_VAR_TYPE_FLOAT, 1.0)
	rs.global_shader_parameter_add("snow", rs.GLOBAL_VAR_TYPE_FLOAT, 0.0)
	rs.global_shader_parameter_add("leaves", rs.GLOBAL_VAR_TYPE_VEC4, Vector4.ZERO) # what seasons.gd says, or high summer
	rs.global_shader_parameter_add("turf", rs.GLOBAL_VAR_TYPE_VEC4, Vector4(0, 0, 1, 0))
	rs.global_shader_parameter_add("wet", rs.GLOBAL_VAR_TYPE_FLOAT, 0.0)
	rs.global_shader_parameter_add("indoors", rs.GLOBAL_VAR_TYPE_FLOAT, 0.0)
	rs.global_shader_parameter_add("daylight", rs.GLOBAL_VAR_TYPE_FLOAT, 0.0)
	rs.global_shader_parameter_add("home_rect", rs.GLOBAL_VAR_TYPE_VEC4, Vector4.ZERO)
	rs.global_shader_parameter_add("see_round", rs.GLOBAL_VAR_TYPE_FLOAT, 0.0)
	rs.global_shader_parameter_add("mains", rs.GLOBAL_VAR_TYPE_FLOAT, 1.0)
	rs.global_shader_parameter_add("dead_block", rs.GLOBAL_VAR_TYPE_VEC4, Vector4.ZERO)
	rs.global_shader_parameter_add("mist", rs.GLOBAL_VAR_TYPE_FLOAT, 0.0)
	rs.global_shader_parameter_add("fog_colour", rs.GLOBAL_VAR_TYPE_VEC4, Vector4(0.4, 0.45, 0.5, 1))
	rs.global_shader_parameter_add("snow_mask", rs.GLOBAL_VAR_TYPE_SAMPLER2D, seen_a)
	rs.global_shader_parameter_add("far_off", rs.GLOBAL_VAR_TYPE_VEC4, Vector4.ZERO)
	var ts := TextServerManager.get_primary_interface()
	(pc as FontVariation).opentype_features = {ts.name_to_tag("liga"): 0, ts.name_to_tag("clig"): 0} # every letter's as wide as the next, "ff" and "fi" too
	solid = ShaderMaterial.new()
	solid.shader = load("res://shaders/world.gdshader")
	building = ShaderMaterial.new()
	building.shader = load("res://shaders/building.gdshader")
	ghost = ShaderMaterial.new()
	ghost.shader = load("res://shaders/ghost.gdshader")
	ghost.render_priority = 105 # after the outlines
	var line: ShaderMaterial = ghost.duplicate()
	line.render_priority = 106
	line.set_shader_parameter("grow", 0.035)
	line.set_shader_parameter("paint", Color(0.54, 1.0, 0.78, 0.9))
	ghost.next_pass = line


static func _letters(f: Font) -> FontVariation:
	var v := FontVariation.new()
	v.base_font = f
	return v


## Everything that's written on the screen, bigger or as it was, there and then. Signs in the world have a size of their own.
func grow_text(on: bool) -> void:
	if (large > 1.0) == on: return
	large = LARGE if on else 1.0
	for v: FontVariation in [bold, hand, ui, pc, post, post_bold, post_italic]:
		if not _cut.has(v): _cut[v] = [v.base_font, _bigger(v.base_font, LARGE)]
		v.base_font = _cut[v][1 if on else 0]
	Caps.again()


## This one as it comes, large text or not: for what's drawn bigger as a whole, words and all.
func plain(f: Font) -> Font: return _cut[f][0] if _cut.has(f) else f


## How much bigger this one is than its size says.
func grown(f: Font) -> float: return 1.0 if f in [title, black] else large


## The same font, drawn on a smaller square: how many units go in one is in its "head" table.
static func _bigger(f: FontFile, k: float) -> FontFile:
	var d := f.data
	for i in d[4] * 256 + d[5]:
		var o := 12 + i * 16
		if d.slice(o, o + 4).get_string_from_ascii() != "head": continue
		var at := (d[o + 8] << 24) | (d[o + 9] << 16) | (d[o + 10] << 8) | d[o + 11]
		var units := roundi((d[at + 18] * 256 + d[at + 19]) / k)
		d[at + 18] = units >> 8
		d[at + 19] = units & 255
	var big := FontFile.new()
	for p: String in ["antialiasing", "hinting", "subpixel_positioning", "keep_rounding_remainders", "disable_embedded_bitmaps", "allow_system_fallback", "generate_mipmaps"]: big.set(p, f.get(p))
	big.data = d
	return big


static func h(hex: String) -> Color:
	return Color(hex)


## Gathers triangles. Positions pass through `xf`, so a part can be built flat and then tipped over.
class Mesher:
	var v := PackedVector3Array()
	var n := PackedVector3Array()
	var c := PackedColorArray()
	var uv := PackedVector2Array()
	var uv2 := PackedVector2Array()
	var xf := Transform3D()
	var loose := false # what comes next only stands on the roof: it isn't there when the building's down (Place._see_round)
	var yard := false # what comes next stands beside it, in the yard, and stays as it is
	var size := Vector3.ONE # footprint and height, for bumping into
	var texts: Array = []
	var lights: Array = []

	func at(p := Vector3.ZERO, turn := Vector3.ZERO, scale := Vector3.ONE) -> Mesher:
		xf = Transform3D(Basis.from_euler(turn * PI / 180.0).scaled_local(scale), p)
		return self

	func tri(a: Vector3, b: Vector3, d: Vector3, na: Vector3, nb: Vector3, nd: Vector3, col: Color, ua: Vector2, ub: Vector2, ud: Vector2, k: Vector2) -> void:
		var nx := _turned()
		_put(xf * a, xf * b, xf * d, (nx * na).normalized(), (nx * nb).normalized(), (nx * nd).normalized(), col, ua, ub, ud, k)

	## What turns the way a face looks along with it.
	func _turned() -> Basis: return xf.basis.inverse().transposed()

	## One triangle, already where it belongs, wound so that it's seen from the side it faces. All of town goes through here,
	## one corner at a time, which is several times quicker than making little arrays.
	func _put(a: Vector3, b: Vector3, d: Vector3, na: Vector3, nb: Vector3, nd: Vector3, col: Color, ua: Vector2, ub: Vector2, ud: Vector2, k: Vector2) -> void:
		v.push_back(a)
		n.push_back(na)
		uv.push_back(ua)
		if (b - a).cross(d - a).dot(na + nb + nd) > 0.0:
			v.push_back(d); v.push_back(b)
			n.push_back(nd); n.push_back(nb)
			uv.push_back(ud); uv.push_back(ub)
		else:
			v.push_back(b); v.push_back(d)
			n.push_back(nb); n.push_back(nd)
			uv.push_back(ub); uv.push_back(ud)
		c.push_back(col); c.push_back(col); c.push_back(col)
		if loose or yard: k.x += 0.25 if loose else -0.25 # the shader reads the pattern as a whole number, and this as well
		uv2.push_back(k); uv2.push_back(k); uv2.push_back(k)

	func quad(a: Vector3, b: Vector3, d: Vector3, e: Vector3, col: Color, pat := 0, glow := 0.0, off := Vector2.ZERO) -> Mesher:
		_quad(a, b, d, e, col, Vector2(pat, glow), off, _turned())
		return self

	## A patch of bare sidewalk under something drawn on the ground. It's only there when the town's under snow (world.gdshader).
	func swept(mid: Vector3, wide: float, deep: float) -> Mesher:
		var rim: Array[Vector3] = []
		for i in 22:
			var way := Vector2.from_angle(TAU * i / 22.0)
			var r := (0.94 + 0.12 * fposmod(sin(i * 12.99) * 43758.5, 1.0)) / pow(pow(absf(way.x), 4.0) + pow(absf(way.y), 4.0), 0.25) # rounder than a box, squarer than an egg
			rim.append(mid + Vector3(way.x * r * wide / 2, 0, way.y * r * deep / 2))
		for i in 22: tri(mid, rim[(i + 1) % 22], rim[i], Vector3.UP, Vector3.UP, Vector3.UP, Color("5e5a56"), Vector2.ZERO, Vector2.ONE, Vector2.ONE, Vector2(28, 0))
		return self

	func _quad(a: Vector3, b: Vector3, d: Vector3, e: Vector3, col: Color, k: Vector2, off: Vector2, nx: Basis) -> void:
		var w := (b - a).length()
		var hh := (e - a).length()
		var nn := (nx * (b - a).cross(e - a).normalized()).normalized()
		a = xf * a
		d = xf * d
		var ud := off + Vector2(w, hh)
		_put(a, xf * b, d, nn, nn, nn, col, off, off + Vector2(w, 0), ud, k)
		_put(a, d, xf * e, nn, nn, nn, col, off, ud, off + Vector2(0, hh), k)

	func box(p: Vector3, s: Vector3, col: Color, pat := 0, glow := 0.0) -> Mesher:
		var x := s.x / 2; var y := s.y / 2; var z := s.z / 2
		var off := Vector2(p.x * 1.7 + p.z, p.y - y)
		var k := Vector2(pat, glow)
		var nx := _turned()
		var a := p + Vector3(-x, -y, z); var b := p + Vector3(x, -y, z); var d := p + Vector3(x, y, z); var e := p + Vector3(-x, y, z)
		var a2 := p + Vector3(-x, -y, -z); var b2 := p + Vector3(x, -y, -z); var d2 := p + Vector3(x, y, -z); var e2 := p + Vector3(-x, y, -z)
		_quad(a, b, d, e, col, k, off, nx)
		_quad(b2, a2, e2, d2, col, k, off, nx)
		_quad(b, b2, d2, d, col, k, off, nx)
		_quad(a2, a, e, e2, col, k, off, nx)
		_quad(e, d, d2, e2, col, k, off, nx)
		_quad(a2, b2, b, a, col, k, off, nx)
		return self

	## A rounded box, or a ball when `inner` is nothing.
	func soft(p: Vector3, s: Vector3, r: float, col: Color, pat := 0, glow := 0.0, rings := 6, segs := 12) -> Mesher:
		if pat == 20 and col.a >= 1.0: col.a = minf(0.1, minf(s.x, minf(s.y, s.z)) * 0.06) # only a tree with branches under its leaves says how far they fall: anything else would be gone all winter
		var rr := Vector3(minf(r, s.x / 2), minf(r, s.y / 2), minf(r, s.z / 2))
		var inner := s / 2 - rr
		var nx := _turned()
		var wide := segs + 1
		var at_ := PackedVector3Array() # every corner once, row by row
		var to := PackedVector3Array()
		var on := PackedVector2Array()
		var flat := Vector3(maxf(rr.x, 0.001), maxf(rr.y, 0.001), maxf(rr.z, 0.001))
		for i in rings + 1:
			var a := PI * i / rings
			var out := sin(a)
			var up := cos(a)
			var sy := 1.0 if i * 2 < rings else (-1.0 if i * 2 > rings else 0.0)
			for j in wide:
				var b := TAU * (j + 0.5) / segs
				var nn := Vector3(out * cos(b), up, out * sin(b))
				var sx := 1.0 if nn.x >= 0 else -1.0
				var sz := 1.0 if nn.z >= 0 else -1.0
				var q := p + Vector3(sx * inner.x, sy * inner.y, sz * inner.z) + nn * rr
				at_.push_back(xf * q)
				to.push_back((nx * (nn / flat).normalized()).normalized())
				on.push_back(Vector2(q.x + q.z * 0.6, q.y))
		var k := Vector2(pat, glow)
		for i in rings:
			for j in segs:
				var a := i * wide + j
				var d := a + wide + 1
				_put(at_[a], at_[a + 1], at_[d], to[a], to[a + 1], to[d], col, on[a], on[a + 1], on[d], k)
				_put(at_[a], at_[d], at_[d - 1], to[a], to[d], to[d - 1], col, on[a], on[d], on[d - 1], k)
		# the flat lids of a rounded box
		if inner.x > 0.0 and inner.z > 0.0:
			for y: float in [1.0, -1.0]:
				var yy: float = p.y + y * s.y / 2
				quad(Vector3(p.x - inner.x, yy, p.z + inner.z * y), Vector3(p.x + inner.x, yy, p.z + inner.z * y), Vector3(p.x + inner.x, yy, p.z - inner.z * y), Vector3(p.x - inner.x, yy, p.z - inner.z * y), col, pat, glow)
		return self

	func ball(p: Vector3, r: Vector3, col: Color, pat := 0, glow := 0.0, rings := 7, segs := 12) -> Mesher:
		return soft(p, r * 2, 99.0, col, pat, glow, rings, segs)

	## Leaves that turn and fall, on a bough that's there all winter. `from` is where it leaves the trunk.
	func bough(from: Vector3, to: Vector3, r: Vector3, col: Color, thick := 0.07) -> Mesher:
		var bark := Color("4a3a2e")
		var out := Vector3(to.x - from.x, 0, to.z - from.z).normalized()
		bar(from, to, thick, bark, 1, 0, 5, thick * 0.6)
		for q: Array in [[out * 0.7, 0.55], [out.rotated(Vector3.UP, 1.9) * 0.55, 0.65], [out.rotated(Vector3.UP, -1.9) * 0.55, 0.5]]: bar(to, to + (q[0] as Vector3) * r + Vector3(0, r.y * float(q[1]), 0), thick * 0.55, bark, 1, 0, 3, 0.01)
		return ball(to, r, Color(col, maxf(0.16, minf(r.x, minf(r.y, r.z)) * 0.3)), 20, 0, 6, 10) # past 0.15, or it never comes down

	## Upright cylinder or cone. `p` is the middle of its base.
	func cyl(p: Vector3, r0: float, r1: float, tall: float, col: Color, pat := 0, glow := 0.0, segs := 12) -> Mesher:
		var k := Vector2(pat, glow)
		var slope := (r0 - r1) / maxf(tall, 0.001)
		var nx := _turned()
		var top := p + Vector3(0, tall, 0)
		var up := (nx * Vector3.UP).normalized()
		var down := (nx * Vector3.DOWN).normalized()
		var a := 0.0 # this side of a strip, and `b` is the other
		var na := (nx * Vector3(1.0, slope, 0.0).normalized()).normalized()
		var a0 := p + Vector3(r0, 0, 0)
		var a1 := p + Vector3(r1, tall, 0)
		for j in segs:
			var b := TAU * (j + 1) / segs
			var nb := (nx * Vector3(cos(b), slope, sin(b)).normalized()).normalized()
			var b0 := p + Vector3(cos(b) * r0, 0, sin(b) * r0)
			var b1 := p + Vector3(cos(b) * r1, tall, sin(b) * r1)
			var ua := a * r0; var ub := b * r0
			var a0x := xf * a0; var a1x := xf * a1; var b0x := xf * b0; var b1x := xf * b1
			_put(a0x, b0x, b1x, na, nb, nb, col, Vector2(ua, 0), Vector2(ub, 0), Vector2(ub, tall), k)
			_put(a0x, b1x, a1x, na, nb, na, col, Vector2(ua, 0), Vector2(ub, tall), Vector2(ua, tall), k)
			if r1 > 0.001: _put(xf * top, a1x, b1x, up, up, up, col, Vector2(top.x, top.z), Vector2(a1.x, a1.z), Vector2(b1.x, b1.z), k)
			if r0 > 0.001: _put(xf * p, a0x, b0x, down, down, down, col, Vector2(p.x, p.z), Vector2(a0.x, a0.z), Vector2(b0.x, b0.z), k)
			a = b; na = nb; a0 = b0; a1 = b1
		return self

	## A round bar from one point to another.
	func bar(a: Vector3, b: Vector3, r: float, col: Color, pat := 0, glow := 0.0, segs := 6, r2 := -1.0) -> Mesher:
		var keep := xf
		var dir := b - a
		var up := dir.normalized()
		var side := up.cross(Vector3.RIGHT if absf(up.x) < 0.9 else Vector3.FORWARD).normalized()
		xf = keep * Transform3D(Basis(side, up, side.cross(up)), a)
		cyl(Vector3.ZERO, r, r if r2 < 0 else r2, dir.length(), col, pat, glow, segs)
		xf = keep
		return self

	## A tent shape along x: the roof of a house.
	func gable(p: Vector3, s: Vector3, col: Color, pat := 3, ends := Color.WHITE, end_pat := 9) -> Mesher:
		var x := s.x / 2; var z := s.z / 2
		var a := p + Vector3(-x, 0, z); var b := p + Vector3(x, 0, z)
		var d := p + Vector3(x, s.y, 0); var e := p + Vector3(-x, s.y, 0)
		var f := p + Vector3(x, 0, -z); var g := p + Vector3(-x, 0, -z)
		quad(a, b, d, e, col, pat)
		quad(f, g, e, d, col, pat)
		var k := Vector2(end_pat, 0)
		tri(b - Vector3(0.3, 0, 0), f - Vector3(0.3, 0, 0), d - Vector3(0.3, 0, 0), Vector3.RIGHT, Vector3.RIGHT, Vector3.RIGHT, ends, Vector2(0, 0), Vector2(s.z, 0), Vector2(s.z / 2, s.y), k)
		tri(a + Vector3(0.3, 0, 0), g + Vector3(0.3, 0, 0), e + Vector3(0.3, 0, 0), Vector3.LEFT, Vector3.LEFT, Vector3.LEFT, ends, Vector2(0, 0), Vector2(s.z, 0), Vector2(s.z / 2, s.y), k)
		# undersides, so the eaves are not hollow
		quad(b, a, e, d, col.darkened(0.5))
		quad(g, f, d, e, col.darkened(0.5))
		return self

	func say(p: Vector3, turn: Vector3, words: String, px: float, col: Color, font := "bold") -> Mesher:
		texts.append([xf * Transform3D(Basis.from_euler(turn * PI / 180.0), p), words, px, col, font])
		return self

	func light(p: Vector3, col: Color, energy: float, reach: float) -> Mesher:
		lights.append([xf * p, col, energy, reach])
		return self

	## Two faces in the same plane in different colors show through each other in ragged dashes. The one that was added
	## later is on top, so it comes out by a hair. tests/flicker.tscn finds what's left.
	func apart() -> void:
		if c.is_empty() or c.count(c[0]) == c.size(): return # all one color
		var planes := {} # {facing and how far out: [first corners of the triangles]}
		for i in range(0, v.size() - 2, 3):
			var f := (v[i + 2] - v[i]).cross(v[i + 1] - v[i])
			if f.length_squared() < 0.00000004: continue
			f = f.normalized()
			if n[i].dot(f) < 0.0: f = -f
			if f.y < -0.3: continue # nobody looks from below
			var key := Vector4(snappedf(f.x, 0.01), snappedf(f.y, 0.01), snappedf(f.z, 0.01), snappedf(f.dot(v[i]), 0.002))
			if planes.has(key): planes[key].append(i)
			else: planes[key] = [i]
		for key: Vector4 in planes:
			var l: Array = planes[key]
			if l.size() < 3 or l.size() > 200: continue
			var first := c[l[0]]
			if l.all(func(i: int) -> bool: return c[i] == first): continue
			var f := Vector3(key.x, key.y, key.z).normalized()
			var x := f.cross(Vector3.UP if absf(f.y) < 0.9 else Vector3.RIGHT).normalized()
			var y := f.cross(x)
			var flat: Array = l.map(func(i: int) -> PackedVector2Array: return PackedVector2Array([Vector2(x.dot(v[i]), y.dot(v[i])), Vector2(x.dot(v[i + 1]), y.dot(v[i + 1])), Vector2(x.dot(v[i + 2]), y.dot(v[i + 2]))]))
			var room: Array = flat.map(func(q: PackedVector2Array) -> Rect2: return Rect2(q[0], Vector2.ZERO).expand(q[1]).expand(q[2]))
			var up: Array[int] = [] # how many hairs out each one is
			for a in l.size():
				var most := 0
				var not_: Array[int] = []
				for b in a:
					if not room[a].intersects(room[b]) or c[l[a]].is_equal_approx(c[l[b]]): continue
					for poly: PackedVector2Array in Geometry2D.intersect_polygons(flat[a], flat[b]):
						var area := 0.0
						for k in poly.size(): area += poly[k].cross(poly[(k + 1) % poly.size()])
						if absf(area) > minf(room[a].get_area(), room[b].get_area()) * 0.1: most = maxi(most, up[b] + 1) # on it
						elif absf(area) > 0.0004: not_.append(up[b]) # only just touching: a row of stripes mustn't climb
				while most in not_: most += 1
				up.append(mini(most, 5))
				if a > 0 and l[a] == l[a - 1] + 3 and c[l[a]] == c[l[a - 1]]: # two halves of one face
					up[a] = maxi(up[a], up[a - 1])
					up[a - 1] = up[a]
			for a in l.size():
				for k in 3: v[l[a] + k] += f * 0.005 * up[a]

	func done() -> ArrayMesh:
		var m := ArrayMesh.new()
		if v.is_empty():
			return m
		var a := []
		a.resize(Mesh.ARRAY_MAX)
		a[Mesh.ARRAY_VERTEX] = v
		a[Mesh.ARRAY_NORMAL] = n
		a[Mesh.ARRAY_COLOR] = c
		a[Mesh.ARRAY_TEX_UV] = uv
		a[Mesh.ARRAY_TEX_UV2] = uv2
		if Kit.tight:
			var s := SurfaceTool.new()
			s.create_from_arrays(a)
			s.index()
			return s.commit(m)
		m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
		return m


## A picture of a mesh in the world.
func show(mesh: Mesh) -> MeshInstance3D:
	var m := MeshInstance3D.new()
	m.mesh = mesh
	m.material_override = solid
	return m


func _shape(kind: String, o: Dictionary) -> Array:
	var key := kind + str(o)
	if not meshes.has(key):
		var t := Time.get_ticks_usec()
		var m := Mesher.new()
		Props.build(kind, m, o)
		m.apart()
		meshes[key] = [m.done(), m.size, m.texts, m.lights]
		if noting != null: noting.append([Time.get_ticks_usec() - t, kind, o])
	return meshes[key]


## Town is made of a thousand different shapes, which is most of what there is to wait for the first time he goes up there.
## So they're made beforehand, and so are the people, a few to a frame, from the title screen on. tools/package.sh writes the list down
## (tests/ahead.gd), the slowest first; without it, or before it's done, they're made when they're needed.
const AHEAD := "res://ahead.dat"
var noting: Variant = null # the list being written
var _ahead: Variant = null

## Corners that are the same are only kept once in what's made beforehand, which is a quarter of the memory. It takes half as long
## again to make, so it isn't done when he's waiting for it.
var tight := false

func get_ahead(ms: float, somebody: Callable) -> void:
	if _ahead == null:
		_ahead = []
		if noting == null and FileAccess.file_exists(AHEAD):
			var l: Variant = FileAccess.open(AHEAD, FileAccess.READ).get_var()
			if l is Array: _ahead = l
			_ahead.reverse()
	var till := Time.get_ticks_usec() + int(ms * 1000.0)
	tight = true
	while not _ahead.is_empty() and Time.get_ticks_usec() < till:
		var q: Array = _ahead.pop_back()
		if q[0] == "": somebody.call(q[1])
		else: _shape(q[0], q[1])
	tight = false


## A copy of a named prop. The first of each kind is built, the rest share it.
func prop(kind: String, o := {}) -> Node3D:
	var made := _shape(kind, o)
	var node := show(made[0])
	node.set_meta("size", made[1])
	node.set_meta("kind", kind)
	for t: Array in made[2]:
		node.add_child(label(t[0], t[1], t[2], t[3], t[4]))
	for l: Array in made[3]:
		var one := lamp(l[0], l[1], l[2], l[3])
		node.add_child(one)
		if kind == "bulb": one.add_child(pool(one))
	return node


func label(xf: Transform3D, words: String, px: float, col: Color, font := "bold") -> Label3D:
	var l := Label3D.new()
	l.text = words
	var f: Font = {"bold": bold, "hand": hand, "title": title, "pc": pc}.get(font, bold)
	l.font = _cut[f][0] if _cut.has(f) else (f as FontVariation).base_font
	l.font_size = 48
	l.pixel_size = px / 48.0
	l.modulate = col
	l.outline_size = 0
	l.transform = xf
	l.alpha_cut = Label3D.ALPHA_CUT_DISCARD
	l.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	l.line_spacing = -8
	l.shaded = true
	l.double_sided = false
	return l


## What a lamp on the ceiling throws on the floor under it. It's the lamp's child, so it goes out with it.
func pool(of: OmniLight3D) -> SpotLight3D:
	var l := SpotLight3D.new()
	l.position.y = 0.45 # under a flat roof: above it, there's a white dot on the snow up there
	l.rotation_degrees.x = -90.0
	l.spot_angle = 42.2
	l.spot_angle_attenuation = 0.7
	l.spot_range = 5.0
	l.spot_attenuation = 0.6
	l.light_color = of.light_color
	l.light_energy = 2.2 * float(of.get_meta("energy"))
	l.light_specular = 0.0
	l.distance_fade_enabled = true
	l.distance_fade_begin = of.distance_fade_begin
	l.distance_fade_length = of.distance_fade_length
	return l


func lamp(p: Vector3, col: Color, energy: float, reach: float) -> OmniLight3D:
	var l := OmniLight3D.new()
	l.position = p
	l.light_color = col
	l.light_energy = energy
	l.omni_range = reach
	l.omni_attenuation = 1.3
	l.light_specular = 0.0
	l.distance_fade_enabled = true
	l.distance_fade_begin = 55.0
	l.distance_fade_length = 6.0
	l.set_meta("energy", energy)
	l.add_to_group("lamps")
	return l


## "1 second", and "2 seconds".
static func count(n: int, what: String) -> String: return "%d %s" % [n, what if n == 1 else what + "s"]

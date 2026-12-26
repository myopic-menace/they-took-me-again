class_name Solid
extends RefCounted
## Small things for the small games, a mug or a toy, out of the same calls that would draw them flat: draw_rect, draw_circle, draw_line, draw_arc
## and draw_colored_polygon. Only here they come out thick, each a little in front of the last, lit like everything else in town.
##     Solid.stand(self, "mug", at, 1.0, func(c: Solid) -> void: c.draw_rect(Rect2(-25, -50, 50, 50), Color("d8583a")))
## 0, 0 is where it stands, and up is less than nothing, as on a page. It's made once for each name and size, so the name has to say
## everything that can be different about it.

const DOT := 1.0 / 75.0

var m := Kit.Mesher.new()
var more: Array[Node3D] = [] # words
var deep := 13.0 # how thick, in dots
var k := 1.0
var _n := 0
var _at := Transform2D.IDENTITY


## o: "size", how much room it takes up. "low", how far it goes below where it stands. "yaw" and "pitch", which way it's turned.
## "clip", the picture it has to stay in. "tint".
static func stand(c: CanvasItem, name_: String, at: Vector2, k_: float, paint: Callable, o := {}) -> void:
	of(c, name_, k_, paint, o).stand(c, at + Vector2(0, float(o.get("low", 10.0)) * k_ - 10.0), o.get("clip", Rect2()), o.get("tint", Color.WHITE))


## Something seen straight on, "half" as big as this each way, with its middle at "at": the dial of a clock, a tile.
static func piece(c: CanvasItem, name_: String, at: Vector2, half: Vector2, paint: Callable, o := {}) -> void:
	stand(c, name_, at, 1.0, paint, {"size": half * 2.0 + Vector2(24, 24), "low": half.y + 12.0, "yaw": 0.0, "pitch": 0.0}.merged(o, true))


## The same, turned around "at", for something held or thrown. It stays in "inside".
static func turned(c: CanvasItem, name_: String, at: Vector2, how: float, k_: float, paint: Callable, inside: Rect2, o := {}) -> void:
	of(c, name_, k_, paint, o).turned(c, at, how, Vector2(0, float(o.get("low", 10.0)) * k_ - 10.0), inside)


static func of(c: CanvasItem, name_: String, k_: float, paint: Callable, o := {}) -> Scenery:
	var had: Dictionary = c.get_meta("solids", {})
	c.set_meta("solids", had)
	var key := "%s %d" % [name_, roundi(k_ * 100.0)]
	if had.has(key): return had[key]
	var s := Solid.new()
	s.k = k_
	paint.call(s)
	var all := Node3D.new()
	var it := Kit.show(s.m.done())
	for q in s.more: it.add_child(q)
	it.rotation_degrees = Vector3(o.get("pitch", 10.0), o.get("yaw", -16.0), 0)
	it.position.y = (float(o.get("low", 10.0)) * k_ - 10.0) * DOT
	all.add_child(it)
	var want: Vector2 = o.get("size", Vector2(120, 120)) * k_
	had[key] = Scenery.alone(c, all, Vector2(maxf(want.x, 130), maxf(want.y, 70)), {"tilt": 0.0})
	return had[key]


## A table or a counter, looked straight down on, with a frame round it if "rim" is a color. What's on it can be drawn on top.
static func table(c: CanvasItem, r: Rect2, col: Color, pat := 17, rim := Color.TRANSPARENT, wide := 12.0) -> void:
	var had: Dictionary = c.get_meta("solids", {})
	c.set_meta("solids", had)
	var key := "table %d %d %s" % [int(r.size.x), int(r.size.y), col.to_html()]
	if not had.has(key):
		var s := Scenery.new(c, r.size, r.size.y, {"tilt": 0.0})
		had[key] = s
		s.panel(Rect2(Vector2.ZERO, r.size), col, pat)
		if rim.a > 0.0:
			var w := wide * DOT
			for q: Array in [[r.size.x / 2, wide / 2, true], [r.size.x / 2, r.size.y - wide / 2, true], [wide / 2, r.size.y / 2, false], [r.size.x - wide / 2, r.size.y / 2, false]]:
				s.m.soft(s.wall_at(q[0], q[1], 0.12), Vector3(r.size.x * DOT if q[2] else w, w if q[2] else r.size.y * DOT, 0.24), w * 0.35, rim, 0, 0, 3, 8)
	(had[key] as Scenery).show(c, r.position)


## A sheet of paper lying on something.
static func sheet(c: CanvasItem, r: Rect2, col: Color) -> void:
	c.draw_rect(Rect2(r.position + Vector2(4, 6), r.size), Color(0, 0, 0, 0.28))
	c.draw_rect(r, col)


func _p(p: Vector2, z := 0.0) -> Vector3:
	var q := _at * p * k * DOT
	return Vector3(q.x, -q.y, (_n * 1.4 + z) * k * DOT)


func draw_set_transform(at: Vector2, turn := 0.0, scale := Vector2.ONE) -> void: _at = Transform2D(turn, scale, 0.0, at)


func draw_rect(r: Rect2, col: Color, filled := true, width := 2.0) -> void:
	if col.a < 0.5: return # a shadow. It'll have its own
	_n += 1
	if not filled:
		var l := [r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]
		for i in 4: m.bar(_p(l[i]), _p(l[(i + 1) % 4]), width * k * DOT / 2.0, col, 0, 0, 8)
		return
	var big := r.size * _at.get_scale() * k * DOT
	var thick := deep * k * DOT
	m.at(_p(r.get_center(), -deep / 2.0), Vector3(0, 0, -rad_to_deg(_at.get_rotation())))
	if minf(big.x, big.y) > 10.0 * k * DOT: m.soft(Vector3.ZERO, Vector3(big.x, big.y, thick), 2.6 * k * DOT, col, 0, 0, 3, 8)
	else: m.box(Vector3.ZERO, Vector3(big.x, big.y, thick), col)
	m.at()


## A big one's a ball that's been leaned on. A small one's a stud.
func draw_circle(p: Vector2, r: float, col: Color) -> void:
	if col.a < 0.5: return
	_n += 1
	var big := r * _at.get_scale().x * k * DOT
	var tall := r * _at.get_scale().y * k * DOT
	if r >= 7.0: m.ball(_p(p, -deep / 2.0), Vector3(big, tall, maxf(minf(big, deep * 1.2 * k * DOT), deep * 0.6 * k * DOT)), col, 0, 0, 8, 20)
	else: m.ball(_p(p), Vector3(big, tall, big * 0.7), col, 0, 0, 5, 10)


## A flat one, like a coin or the face of a clock.
func disc(p: Vector2, r: float, col: Color) -> void:
	_n += 1
	var big := r * k * DOT
	m.at(_p(p, -deep / 2.0), Vector3(90, 0, 0)).cyl(Vector3(0, -deep * k * DOT / 2.0, 0), big, big, deep * k * DOT, col, 0, 0, 28).at()


func draw_line(a: Vector2, b: Vector2, col: Color, width := 2.0) -> void:
	if col.a < 0.5: return
	_n += 1
	m.bar(_p(a, -1.0), _p(b, -1.0), width * k * DOT / 2.0, col, 0, 0, 8)


func draw_arc(at: Vector2, r: float, from: float, to: float, points: int, col: Color, width := 2.0) -> void:
	if col.a < 0.5: return
	_n += 1
	var n := clampi(points, 8, 24)
	for i in n: m.bar(_p(at + Vector2.from_angle(lerpf(from, to, i / float(n))) * r, -2.0), _p(at + Vector2.from_angle(lerpf(from, to, (i + 1.15) / float(n))) * r, -2.0), width * k * DOT / 2.0, col, 0, 0, 7)


func draw_colored_polygon(points: PackedVector2Array, col: Color) -> void:
	_n += 1
	var l := PackedVector2Array(points)
	if not Geometry2D.is_polygon_clockwise(l): l.reverse()
	var f := Geometry2D.triangulate_polygon(l)
	var back := Vector3(0, 0, deep * k * DOT)
	for i in f.size() / 3:
		var a := _p(l[f[i * 3]])
		var b := _p(l[f[i * 3 + 1]])
		var d := _p(l[f[i * 3 + 2]])
		m.quad(a, b, d, d, col).quad(d, b, a, a, col)
	for i in l.size():
		var a := _p(l[i])
		var b := _p(l[(i + 1) % l.size()])
		m.quad(a, b, b - back, a - back, col).quad(a - back, b - back, b, a, col)


## So that something written for a page can be made here as well.
func middle(at: Vector2, what: String, tall: int, col: Color, _font: Font = null) -> void: words(at - Vector2(0, tall * 0.36), what, tall * 0.75, col)


## Words on the front of it. "at" is the middle of them.
func words(at: Vector2, what: String, tall: float, col: Color) -> void:
	_n += 1
	more.append(Kit.label(Transform3D(Basis.IDENTITY, _p(at, 1.5)), what, tall * k * DOT, col))

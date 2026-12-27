class_name Filing
extends RefCounted
## The things his paperwork is made of: a manila folder, sheets of paper, photographs, stamps, tape, and a sticker for whatever he
## earns. The card for a closed case is drawn with it (extras/standing.gd), and so is every page that's on paper.
## `c` is whatever's being drawn on. The ones that turn put it back straight when they're done.

const INK := Color("2a2420")
const RED := Color("a83028")
const BLUE := Color("2c5fa8")
const GREEN := Color("2f6a38")
const PAPER := Color("efe8d2")
const NOTE := Color("ffe27a")
const TAN := Color("d8bf8a")
const CREAM := Color("fffaf0")
const LEFT := HORIZONTAL_ALIGNMENT_LEFT

static var _grain: Texture2D = null
static var _held := {} # stamp: where the ink didn't take


## What makes it look like paper, 128 across. It's made once.
static func grain() -> Texture2D:
	if _grain == null:
		var n := FastNoiseLite.new()
		n.seed = 4
		n.frequency = 0.3
		var from := n.get_seamless_image(128, 128)
		var to := Image.create(128, 128, false, Image.FORMAT_RGBA8)
		for y in 128:
			for x in 128:
				var v := from.get_pixel(x, y).r - 0.5
				to.set_pixel(x, y, Color(0.3, 0.17, 0.05, clampf(v * 0.11, 0.0, 1.0)) if v > 0.0 else Color(1.0, 0.96, 0.85, clampf(-v * 0.22, 0.0, 1.0)))
		_grain = ImageTexture.create_from_image(to)
	return _grain


static func soft(c: CanvasItem, r: Rect2, off := Vector2(3, 5), a := 0.1, n := 4) -> void:
	for i in n: c.draw_rect(Rect2(r.position + off, r.size).grow(i * 2.0 - 2.0), Color(0, 0, 0, a))


## A sheet of paper, turned about the middle of it.
static func sheet(c: CanvasItem, r: Rect2, color := PAPER, turn := 0.0) -> void:
	var o := Rect2(-r.size / 2.0, r.size)
	c.draw_set_transform(r.get_center(), turn)
	soft(c, o)
	c.draw_rect(o, color)
	c.draw_texture_rect(grain(), o, true)
	c.draw_rect(o, Color(0.3, 0.2, 0.1, 0.25), false, 1.0)
	c.draw_set_transform(Vector2.ZERO)


## A folder for r to lie in, with another sheet or two sticking out from under it.
static func folder(c: CanvasItem, r: Rect2, rim := 7.0) -> void:
	var o := r.grow(rim)
	soft(c, o, Vector2(4, 6))
	c.draw_rect(o, TAN)
	c.draw_texture_rect(grain(), o, true)
	c.draw_rect(o, Color("8a6a34"), false, 1.5)
	sheet(c, r.grow(-1.0), PAPER.darkened(0.07), 0.009)
	sheet(c, r)


## Lines to write on, one under each line of writing.
static func ruled(c: CanvasItem, from: Vector2, wide: float, gap: float, n: int) -> void:
	for i in n: c.draw_line(from + Vector2(0, i * gap), from + Vector2(wide, i * gap), Color(0.48, 0.6, 0.75, 0.3), 1.5)


static func tape(c: CanvasItem, at: Vector2, turn := 0.03, wide := 78.0) -> void:
	c.draw_set_transform(at, turn)
	c.draw_rect(Rect2(-wide / 2.0, -11, wide, 22), Color(0.95, 0.88, 0.62, 0.75))
	c.draw_rect(Rect2(-wide / 2.0, -11, wide, 22), Color(1, 1, 1, 0.25), false, 1.0)
	c.draw_set_transform(Vector2.ZERO)


## A paper clip. The top of it sticks up over the edge of the page.
static func clip(c: CanvasItem, at: Vector2, turn := -0.08, k := 1.0) -> void:
	c.draw_set_transform(at, turn, Vector2(k, k))
	for q: Array in [[Vector2(2, 3), Color(0, 0, 0, 0.3), 4.5], [Vector2.ZERO, Color("8a929a"), 4.5], [Vector2(-1, -1), Color("d4dade"), 1.5]]:
		var l := PackedVector2Array([Vector2(-4, -12), Vector2(-4, 38)])
		for i in 9: l.append(Vector2(2.5, 38) + Vector2.from_angle(PI - i * PI / 8.0) * 6.5)
		for i in 9: l.append(Vector2(0, -22) + Vector2.from_angle(-i * PI / 8.0) * 9.0)
		l.append(Vector2(-9, 30))
		for i in l.size(): l[i] += q[0]
		c.draw_polyline(l, q[1], q[2], true)
	c.draw_set_transform(Vector2.ZERO)


## A photograph with a white edge, and a name under it if there is one. `at` is the middle of the picture itself.
static func photo(c: CanvasItem, at: Vector2, w: float, pic: Texture2D, called := "", turn := 0.0) -> void:
	var rim := w * 0.07
	var under := rim if called == "" else 44.0
	var o := Rect2(-w / 2.0 - rim, -w / 2.0 - rim, w + rim * 2.0, w + rim + under)
	c.draw_set_transform(at, turn)
	soft(c, o)
	c.draw_rect(o, Color("fbf8ee"))
	c.draw_rect(Rect2(-w / 2.0, -w / 2.0, w, w), Color("1d2628"))
	if pic: c.draw_texture_rect(pic, Rect2(-w / 2.0, -w / 2.0, w, w), false)
	c.draw_rect(Rect2(-w / 2.0, -w / 2.0, w, w), Color(0, 0, 0, 0.35), false, 1.5)
	if called != "":
		var px := fits(Kit.hand, called, 25, w + rim)
		mid(c, Vector2(0, w / 2.0 + 22.0), called, px, INK, Kit.hand)
	c.draw_set_transform(Vector2.ZERO)


## The biggest it can be, from px down, and still go in on one line.
static func fits(f: Font, s: String, px: int, wide: float) -> int:
	while px > 12 and f.get_string_size(s, LEFT, -1, px).x > wide: px -= 1
	return px


static func mid(c: CanvasItem, at: Vector2, s: String, px: int, color: Color, f: Font) -> void:
	c.draw_string(f, at + Vector2(-f.get_string_size(s, LEFT, -1, px).x / 2.0, px * Kit.grown(f) * 0.36), s, LEFT, -1, px, color)


## A rubber stamp. `down` goes from 0 to 1 as it lands.
static func stamp(c: CanvasItem, at: Vector2, s: String, px: int, color := RED, turn := -0.09, down := 1.0, f: Font = null) -> void:
	if down <= 0.0: return
	if f == null: f = Kit.title
	var tall := px * Kit.grown(f)
	var w := f.get_string_size(s, LEFT, -1, px).x
	var r := Rect2(-w / 2.0 - tall * 0.35, -tall * 0.62, w + tall * 0.7, tall * 1.24)
	var ink := Color(color, 0.9 * down)
	c.draw_set_transform(at, turn, Vector2.ONE * lerpf(2.2, 1.0, down))
	c.draw_rect(r, ink, false, maxf(2.5, tall * 0.09))
	c.draw_rect(r.grow(-tall * 0.13), Color(ink, ink.a * 0.8), false, 1.5)
	mid(c, Vector2.ZERO, s, px, ink, f)
	if not _held.has(s):
		var rng := RandomNumberGenerator.new()
		rng.seed = s.hash()
		_held[s] = range(40).map(func(_i: int) -> Vector3: return Vector3(rng.randf(), rng.randf(), rng.randf_range(0.6, 1.9)))
	for q: Vector3 in _held[s]: c.draw_circle(r.position + Vector2(q.x, q.y) * r.size, q.z, Color(PAPER, 0.75 * down))
	c.draw_set_transform(Vector2.ZERO)


## How far along something is: what there was, and what's been added to it.
static func meter(c: CanvasItem, r: Rect2, was: float, now: float, color := BLUE) -> void:
	c.draw_rect(r, Color(INK, 0.15))
	c.draw_rect(Rect2(r.position, Vector2(r.size.x * now, r.size.y)), color.lightened(0.35))
	c.draw_rect(Rect2(r.position, Vector2(r.size.x * was, r.size.y)), color)
	c.draw_rect(r, Color(INK, 0.6), false, 1.5)


static func _star(r: float, inner: float, n: int) -> PackedVector2Array:
	var p := PackedVector2Array()
	for i in n * 2: p.append(Vector2.from_angle(-PI / 2.0 + i * PI / n) * (r if i % 2 == 0 else r * inner))
	return p


static func _cut(c: CanvasItem, p: PackedVector2Array, color: Color) -> void:
	c.draw_colored_polygon(p, color)
	p.append(p[0])
	c.draw_polyline(p, INK, 2.5, true)


## A sticker for one thing he can get, about 64 across: points, cred, cash, detect, gift.
static func icon(c: CanvasItem, what: String, at: Vector2, k := 1.0, turn := -0.06) -> void:
	c.draw_set_transform(at, turn, Vector2(k, k))
	match what:
		"points": # one of the gold stars off Mom's chart
			c.draw_colored_polygon(_star(38, 0.52, 5), CREAM)
			_cut(c, _star(29, 0.5, 5), Color("f2b51e"))
			c.draw_colored_polygon(_star(17, 0.5, 5), Color("ffd95e"))
			c.draw_circle(Vector2(-7, -9), 3, Color(1, 1, 1, 0.8))
		"cred": # a rosette
			c.draw_circle(Vector2(0, -4), 31, CREAM)
			for s: float in [-1.0, 1.0]: _cut(c, PackedVector2Array([Vector2(15 * s, 8), Vector2(20 * s, 36), Vector2(9 * s, 29), Vector2(0, 37), Vector2(0, 8)]), BLUE if s < 0.0 else Color("3a74c4"))
			_cut(c, _star(27, 0.86, 14), BLUE)
			c.draw_circle(Vector2.ZERO, 18, INK)
			c.draw_circle(Vector2.ZERO, 16, Color("f4efdc"))
			c.draw_polyline(PackedVector2Array([Vector2(-8, 0), Vector2(-2, 7), Vector2(9, -7)]), BLUE, 5.0, true)
		"cash":
			for i in 3:
				var o := Rect2(-36 + i * 4, -7 - i * 8, 64, 32)
				c.draw_rect(o.grow(3.0), CREAM)
				c.draw_rect(o, Color("6fae6a") if i == 2 else Color("4f8a50"))
				c.draw_rect(o, INK, false, 2.2)
			c.draw_rect(Rect2(-23, -18, 54, 22), Color("d8ecc8", 0.7), false, 1.5)
			c.draw_circle(Vector2(4, -7), 10, Color("d8ecc8"))
			c.draw_line(Vector2(4, -14), Vector2(4, 0), Color("285a30"), 2.0)
			c.draw_polyline(PackedVector2Array([Vector2(8, -11), Vector2(1, -11), Vector2(1, -7), Vector2(8, -7), Vector2(8, -3), Vector2(0, -3)]), Color("285a30"), 2.0)
		"detect":
			c.draw_line(Vector2(10, 12), Vector2(31, 34), CREAM, 17.0, true)
			c.draw_circle(Vector2(-6, -6), 29, CREAM)
			c.draw_line(Vector2(11, 13), Vector2(29, 32), INK, 12.0, true)
			c.draw_line(Vector2(12, 14), Vector2(28, 31), Color("a8642c"), 8.0, true)
			for q: Array in [[25.0, INK], [22.5, Color("d8a23a")], [18.0, INK], [16.0, Color("a8dcec")]]: c.draw_circle(Vector2(-6, -6), q[0], q[1])
			c.draw_arc(Vector2(-6, -6), 11, PI * 1.05, PI * 1.5, 10, Color.WHITE, 3.5, true)
		"gift": # whatever it is, it's in brown paper
			c.draw_rect(Rect2(-31, -25, 62, 56), CREAM)
			c.draw_rect(Rect2(-27, -21, 54, 48), Color("b88a54"))
			c.draw_rect(Rect2(-27, -21, 54, 48), INK, false, 2.5)
			c.draw_line(Vector2(0, -20), Vector2(0, 26), RED, 6.0)
			c.draw_line(Vector2(-26, 3), Vector2(26, 3), RED, 6.0)
			for s: float in [-1.0, 1.0]: _cut(c, PackedVector2Array([Vector2(0, -20), Vector2(17 * s, -31), Vector2(18 * s, -16)]), Color("d0443a"))
	c.draw_set_transform(Vector2.ZERO)

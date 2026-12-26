class_name Caps
## The buttons as pictures, in cream: a font of its own that every other font here falls back on. So a button is one letter in a
## string, Controls.key("use"), and it goes wherever words go. There's one for each thing he can do, on a keyboard and on a
## controller, and they're drawn again when he moves a button or picks up another make of controller.

const FIRST := 0xE000
const EACH := 0x40 # the keyboard's, and then the controller's
const EM := 64
const TALL := 78.0
const MIDDLE := -23.0 # from the line the words stand on
const APART := 5.0

static var font: FontFile
static var _em := EM # smaller, when the text is large: it all counts from this
static var _was := {} # what's on each one now, so that only those that changed are drawn


static func acts() -> Array: return ["move", "read"] + Controls.KEYS.keys()


static func letter(a: String, hand: int) -> String: return char(FIRST + hand * EACH + acts().find(a))


static func is_cap(c: int) -> bool: return c >= FIRST and c < FIRST + EACH * 2


static func set_up() -> void:
	if font == null:
		font = FontFile.new()
		_em = roundi(EM / Kit.large)
		font.fixed_size = _em
		font.fixed_size_scale_mode = TextServer.FIXED_SIZE_SCALE_ENABLED
		font.generate_mipmaps = true
		font.set_cache_ascent(0, _em, _em * 0.9)
		font.set_cache_descent(0, _em, _em * 0.2)
		for f: Font in [Kit.ui, Kit.bold, Kit.hand, Kit.pc, Kit.title, Kit.black, Kit.post, Kit.post_bold, Kit.post_italic]:
			f.fallbacks = f.fallbacks + [font]
	var l := acts()
	for hand in 2:
		for i in l.size():
			var says := Controls.called(l[i], hand) + ("" if hand == 0 or l[i] in ["move", "read"] else " %d" % Controls.button(l[i], hand))
			var n := FIRST + hand * EACH + i
			if _was.get(n, "") == says: continue
			_was[n] = says
			_make(n, i + hand * l.size(), l[i], hand)


## The words are another size now, and these go with them.
static func again() -> void:
	if font == null: return
	for f: Font in [Kit.ui, Kit.bold, Kit.hand, Kit.pc, Kit.title, Kit.black, Kit.post, Kit.post_bold, Kit.post_italic]:
		f.fallbacks = f.fallbacks.filter(func(q: Font) -> bool: return q != font)
	font = null
	_was.clear()
	set_up()


static func _make(n: int, sheet: int, a: String, hand: int) -> void:
	var q := _picture(a, hand)
	var wide: float = q[1]
	var img := Image.new()
	img.load_svg_from_string('<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d"><path fill="#fff" fill-rule="evenodd" d="%s"/></svg>' % [ceili(wide) + 4, TALL + 4, q[0]])
	img.generate_mipmaps()
	var s := Vector2i(_em, 0)
	font.set_texture_image(0, s, sheet, img)
	font.set_glyph_texture_idx(0, s, n, sheet)
	font.set_glyph_uv_rect(0, s, n, Rect2(Vector2.ZERO, img.get_size()))
	font.set_glyph_size(0, s, n, img.get_size())
	font.set_glyph_offset(0, s, n, Vector2(APART - 2, MIDDLE - TALL / 2 - 2))
	font.set_glyph_advance(0, _em, n, Vector2(wide + APART * 2, 0))


## A path, with the letters cut out of it, and how wide it is. It starts at 2, 2.
static func _picture(a: String, hand: int) -> Array:
	var h := TALL
	var c := Vector2(2 + h / 2, 2 + h / 2)
	var said := Controls.called(a, hand)
	if hand == 0:
		var w := maxf(h, _long(said, 44) + 34)
		return [_box(Rect2(2, 2, w, h - 9), 15) + _box(Rect2(8, h - 4, w - 12, 6), 3) + _words(said, Vector2(2 + w / 2, 2 + (h - 9) / 2), 44), w]
	if "stick" in said: # which one, with a ring round it, and the ways it goes
		var ways := [0, 1, 2, 3]
		var one: int = {"near": 3, "farther": 1, "right": 0, "down": 1, "left": 2, "up": 3}.get(a, -1)
		if one >= 0: ways = [one]
		elif a == "read": ways = [1, 3]
		var d := _round(c, h / 2) + _round(c, h / 2 - 5) + _round(c, 21) + _words(said.left(1), c, 32)
		for k: int in ways:
			var u := Vector2.RIGHT.rotated(k * PI / 2)
			d += _shape([c + u * 31.5, c + u * 24.5 + u.orthogonal() * 7, c + u * 24.5 - u.orthogonal() * 7])
		return [d, h]
	var b := Controls.button(a, 1)
	match said:
		"View", "Create": return [_round(c, h / 2) + _box(Rect2(c - Vector2(19, 17), Vector2(25, 21)), 2) + _box(Rect2(c - Vector2(14, 12), Vector2(15, 11)), 1) + _box(Rect2(c + Vector2(-3, 8), Vector2(22, 10)), 2), h]
		"Start", "Options": return [_round(c, h / 2) + _box(Rect2(c - Vector2(18, 15), Vector2(36, 6)), 3) + _box(Rect2(c - Vector2(18, 3), Vector2(36, 6)), 3) + _box(Rect2(c - Vector2(18, -9), Vector2(36, 6)), 3), h]
		"Cross":
			var d := _round(c, h / 2)
			var l: Array = []
			for k in 4:
				var u := Vector2(1, 1).normalized().rotated(k * PI / 2)
				l += [c + u * 22 + u.orthogonal() * 4, c + u * 22 - u.orthogonal() * 4, c + Vector2.DOWN.rotated(k * PI / 2) * 5.6]
			return [d + _shape(l), h]
		"Circle": return [_round(c, h / 2) + _round(c, 21) + _round(c, 14), h]
		"Square": return [_round(c, h / 2) + _box(Rect2(c - Vector2(18, 18), Vector2(36, 36)), 1) + _box(Rect2(c - Vector2(11, 11), Vector2(22, 22)), 1), h]
		"Triangle": return [_round(c, h / 2) + _shape([c + Vector2(0, -25), c + Vector2(23, 15), c + Vector2(-23, 15)]) + _shape([c + Vector2(0, -11), c + Vector2(11, 8), c + Vector2(-11, 8)]), h]
	if b in [JOY_BUTTON_A, JOY_BUTTON_B, JOY_BUTTON_X, JOY_BUTTON_Y]: return [_round(c, h / 2) + _words(said, c, 54), h]
	var w := maxf(h * 1.36, _long(said, 44) + 34)
	var r := Rect2(2, 7, w, h - 10)
	var mid := _words(said, r.get_center(), 44)
	if b in [JOY_BUTTON_LEFT_SHOULDER, 104]: return [_box(r, 14, 34) + mid, w]
	if b in [JOY_BUTTON_RIGHT_SHOULDER, 105]: return [_box(r, 14, 14, 34) + mid, w]
	return [_box(r, 24) + mid, w]


static func _box(r: Rect2, all: float, left := -1.0, right := -1.0) -> String:
	var a := left if left >= 0.0 else all
	var b := right if right >= 0.0 else all
	return "M%f %fH%fA%f %f 0 0 1 %f %fV%fA%f %f 0 0 1 %f %fH%fA%f %f 0 0 1 %f %fV%fA%f %f 0 0 1 %f %fZ" % [r.position.x + a, r.position.y, r.end.x - b, b, b, r.end.x, r.position.y + b, r.end.y - all,
		all, all, r.end.x - all, r.end.y, r.position.x + all, all, all, r.position.x, r.end.y - all, r.position.y + a, a, a, r.position.x + a, r.position.y]


static func _round(c: Vector2, by: float) -> String:
	return "M%f %fA%f %f 0 0 1 %f %fA%f %f 0 0 1 %f %fZ" % [c.x - by, c.y, by, by, c.x + by, c.y, by, by, c.x - by, c.y]


static func _shape(l: Array) -> String:
	return "M" + "L".join(l.map(func(p: Vector2) -> String: return "%f %f" % [p.x, p.y])) + "Z"


static func _long(s: String, px: int) -> float: return Kit.bold.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x


## Letters as a path, from the font's own outlines, with their middle at `c`.
static func _words(s: String, c: Vector2, px: int) -> String:
	var ts := TextServerManager.get_primary_interface()
	var out := ""
	var at := c + Vector2(-_long(s, px) / 2, px * 0.355)
	for i in s.length():
		var f := Kit.bold
		var id := f.get_rids()[0]
		var g := ts.font_get_glyph_index(id, px, s.unicode_at(i), 0)
		var q := ts.font_get_glyph_contours(id, px, g)
		var from := 0
		for last: int in q.get("contours", []):
			out += _outline(q.points.slice(from, last + 1), at)
			from = last + 1
		at.x += _long(s[i], px)
	return out


## One loop of a letter: points on the line, and points that pull it (two of those in a row have one between them).
static func _outline(l: PackedVector3Array, at: Vector2) -> String:
	var p: Array = []
	for i in l.size():
		var a := l[i]
		var b := l[(i + 1) % l.size()]
		p.append([Vector2(a.x, a.y) + at, a.z == 1.0])
		if a.z != 1.0 and b.z != 1.0: p.append([Vector2(a.x + b.x, a.y + b.y) / 2 + at, true])
	while not p[0][1]: p.append(p.pop_front())
	var out := "M%f %f" % [p[0][0].x, p[0][0].y]
	var i := 1
	while i < p.size():
		var v: Vector2 = p[i][0]
		if p[i][1]: out += "L%f %f" % [v.x, v.y]
		else:
			i += 1
			var to: Vector2 = p[i % p.size()][0]
			out += "Q%f %f %f %f" % [v.x, v.y, to.x, to.y]
		i += 1
	return out + "Z"

class_name Ink
extends RefCounted
## Watches words being drawn. tools/check_text.sh makes a copy of the game in which every draw_string goes through here, looks at
## every page and small game, and says which words are tiny, cut off, off the edge, on top of each other, painted over or hard to read.

const SMALL := 15.0 # the height of the letters on a screen 1280 wide. The Steam Deck's is exactly that
const EDGE := Rect2(4, 4, 1272, 792)

static var drawn: Array = [] # [page, words, where, size, color, cut off, half turned, how well it stands out, painted over, out of its box]
static var _when := {}
static var _under := {} # what each page has drawn: [where, color, or nothing if it's a picture]
static var _of: RegEx
static var _one: RegEx
static var _gap: RegEx
static var _names := {}
static var told := {} # complaints that have been made already
static var _at := {} # what draw_set_transform said last, for each


## A Solid takes the same calls, and makes a thing of them. There are no words in it to look at, and nothing's painted over.
static func t(c: Object, at: Vector2, turn := 0.0, k := Vector2.ONE) -> void:
	c.draw_set_transform(at, turn, k)
	if c is Solid: return
	if _off(): return
	_fresh(c)
	_at[c.get_instance_id()] = Transform2D(turn, k, 0.0, at)


static func x(c: CanvasItem, m: Transform2D) -> void:
	c.draw_set_transform_matrix(m)
	if _off(): return
	_fresh(c)
	_at[c.get_instance_id()] = m


static func s(c: CanvasItem, f: Font, at: Vector2, words: String, align := HORIZONTAL_ALIGNMENT_LEFT, w := -1.0, px := 16, col := Color.WHITE, how := 3) -> void:
	c.draw_string(f, at, words, align, w, px, col, how)
	if _off(): return
	var wide := f.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	var x0 := at.x
	if w > 0.0 and align == HORIZONTAL_ALIGNMENT_CENTER: x0 += maxf(0.0, (w - wide) / 2)
	if w > 0.0 and align == HORIZONTAL_ALIGNMENT_RIGHT: x0 += maxf(0.0, w - wide)
	var tall := px * Kit.grown(f) # with large text, letters are bigger than their size says
	_note(c, words, Rect2(x0, at.y - tall * 0.72, minf(wide, w) if w > 0.0 else wide, tall * 0.74), tall, col, w > 0.0 and wide > w + 1.0)


static func m(c: CanvasItem, f: Font, at: Vector2, words: String, align := HORIZONTAL_ALIGNMENT_LEFT, w := -1.0, px := 16, lines := -1, col := Color.WHITE, brk := 3, how := 3) -> void:
	c.draw_multiline_string(f, at, words, align, w, px, lines, col, brk, how)
	if _off(): return
	var full := f.get_multiline_string_size(words, align, w, px, -1, brk, how)
	var shown := f.get_multiline_string_size(words, align, w, px, lines, brk, how) if lines > 0 else full
	var x0 := at.x + (maxf(0.0, (w - shown.x) / 2) if align == HORIZONTAL_ALIGNMENT_CENTER and w > 0.0 else 0.0)
	var tall := px * Kit.grown(f)
	_note(c, words, Rect2(x0, at.y - tall * 0.72, shown.x, maxf(tall * 0.74, shown.y - tall * 0.5)), tall, col, lines > 0 and full.y > shown.y + 2.0)


static func _note(c: CanvasItem, words: String, r: Rect2, px: float, col: Color, cut: bool) -> void:
	_fresh(c)
	if words.strip_edges() == "" or col.a * c.modulate.a < 0.35: return
	var g: Transform2D = c.get_global_transform() * _at.get(c.get_instance_id(), Transform2D.IDENTITY)
	var hole: Control = c if c is Control and c.clip_contents else c.get_parent() as Control # one that rolls what's drawn on it, or what's in it
	if hole and hole.clip_contents: # a page that rolls: what's gone past the edge isn't there, and what's going isn't wrong
		var seen := hole.get_global_rect()
		if (g * r).position.y < seen.position.y or (g * r).end.y > seen.end.y: return
		cut = cut or (g * r).position.x < seen.position.x or (g * r).end.x > seen.end.x
	drawn.append([c, words, g * r, px * absf(g.get_scale().y), col, cut, absf(sin(g.get_rotation())) > 0.12, _stands_out(c, g * r, col), false, _sticks_out(c, g * r)])


## A page that's started drawing itself again starts with nothing on it.
static func _off() -> bool: return Engine.get_process_frames() % 4 != 3 # it only looks at every fourth picture


static func _fresh(c: CanvasItem) -> void:
	var id := c.get_instance_id()
	var now := Engine.get_process_frames()
	if _when.get(id, -1) == now: return
	_when[id] = now
	_at.erase(id)
	_under.erase(id)
	drawn = drawn.filter(func(q: Array) -> bool: return is_instance_valid(q[0]) and q[0] != c)


static func _labels(n: Node, out: Array) -> void:
	if n is CanvasItem and not n.visible or n is SubViewport: return
	if n is Label or n is Button:
		if n.text.strip_edges() != "" and n.modulate.a > 0.3:
			var px: int = n.get_theme_font_size("font_size")
			var f: Font = n.get_theme_font("font")
			var r: Rect2 = n.get_global_rect()
			var need := f.get_multiline_string_size(n.text, HORIZONTAL_ALIGNMENT_LEFT, r.size.x if n.autowrap_mode != TextServer.AUTOWRAP_OFF else -1.0, px)
			var hid: bool = need.x > r.size.x + 2.0 or need.y > r.size.y + 4.0
			var tight := r
			if n is Label:
				tight.size.x = minf(need.x, r.size.x)
				tight.position.x += (r.size.x - tight.size.x) * [0.0, 0.5, 1.0, 0.0][n.horizontal_alignment]
			out.append([n, n.text, tight, float(px), n.get_theme_color("font_color"), hid, false])
	for k in n.get_children(): _labels(k, out)


## Part of some other page: one that's just been shut, or that this one's lying on top of.
static func _elsewhere(root: Node, n: Node) -> bool:
	while n and n != root:
		if n is Mini: return true
		n = n.get_parent()
	return false


## Everything wrong on the screen now.
static func wrong(root: Node, called: String) -> Array[String]:
	var all: Array = drawn.filter(func(q: Array) -> bool: return is_instance_valid(q[0]) and q[0].is_visible_in_tree() and not (root is Mini and _elsewhere(root, q[0])))
	_labels(root, all)
	var bad: Array[String] = []
	for i in all.size():
		var q: Array = all[i]
		var words: String = '"%s"' % str(q[1]).replace("\n", " ").left(60)
		var r: Rect2 = q[2]
		if q[3] < SMALL: bad.append("%s: TINY (%.0f) %s" % [called, q[3], words])
		var sum := sums(str(q[1]))
		if sum != "": bad.append("%s: %s %s" % [called, sum, words])
		if q[5]: bad.append("%s: CUT OFF %s" % [called, words])
		if not EDGE.encloses(r) and EDGE.grow(-2).intersects(r) and not q[6]: bad.append("%s: OFF THE EDGE %s %s" % [called, words, r])
		if q.size() > 9 and q[9] and not q[6]: bad.append("%s: OUT OF ITS BOX %s" % [called, words])
		for j in i:
			var o: Array = all[j]
			if o[1] == q[1] or q[6] or o[6]: continue # a shadow, or a stamp
			var both: Rect2 = r.grow(-1).intersection((o[2] as Rect2).grow(-1))
			if both.size.x > 5.0 and both.size.y > minf(r.size.y, o[2].size.y) * 0.3: bad.append('%s: ON TOP %s and "%s"' % [called, words, str(o[1]).left(60)])
		if q.size() > 8 and q[8] and all.slice(0, i).filter(func(z: Array) -> bool: return z[0] == q[0]).size() < 2 and not all.slice(i + 1).any(func(z: Array) -> bool: return z[0] == q[0] and z[1] == q[1]): bad.append("%s: PAINTED OVER %s" % [called, words])
		if q.size() > 7 and q[7] < 2.6: bad.append("%s: HARD TO READ (%.1f) %s" % [called, q[7], words])
	return bad


## Look at it now and then, and say what's new.
static func look(root: Node, called: String) -> void:
	if not told.has("?" + called):
		told["?" + called] = 1
		print("LOOKED AT ", called)
	for t_: String in wrong(root, called):
		var k := RegEx.create_from_string("[-0-9.,]+").sub(t_, "0", true) # the same thing, an inch to the left
		told[k] = int(told.get(k, 0)) + 1
		if told[k] == 2: print("INK ", t_) # not the first time: a box may still be finding its size


## Every page has to shut when he goes back. Once for each: the rest of the time the robot's done with it when it's done.
static func way_back(m_: Mini) -> void:
	var n := name_of(m_)
	if told.has("back " + n) or n.begins_with("Lair.") or n == "OnAir.Dial": # the test there needs what he's arranged
		m_.robot = true
		return
	told["back " + n] = 1
	var tree := m_.get_tree()
	for down: bool in [true, false]:
		var e := InputEventAction.new()
		e.action = "g_back"
		e.pressed = down
		Input.parse_input_event(e)
		for i in 3: await tree.process_frame
	for i in 45: await tree.process_frame
	if not is_instance_valid(m_) or m_.ended: return
	print("INK %s: NO WAY BACK" % n)
	m_.robot = true


static func name_of(m_: Node) -> String:
	var f: String = m_.get_script().resource_path.get_file().get_basename()
	if f != "": return f
	if _names.is_empty(): # it's inside another one
		for g: Dictionary in ProjectSettings.get_global_class_list():
			var all := (load(g.path) as GDScript).get_script_constant_map()
			for k: String in all:
				if all[k] is GDScript: _names[(all[k] as GDScript).get_instance_id()] = "%s.%s" % [g["class"], k]
	return _names.get(m_.get_script().get_instance_id(), "?")


## A number that can't be right, or a gap nobody filled in.
static func sums(words: String) -> String:
	if _of == null:
		_of = RegEx.create_from_string("(?<![\\d.,:])(\\d+) (?:of|/) (\\d+)(?![\\d.,:])")
		_one = RegEx.create_from_string("(?<![\\d.,:$-])1 (cases|medals|hats|days|minutes|seconds|hours|points|things|tenders|finds|badges|clues|pages|dollars|games|wins|people|friends|cards|parts|lines|times|votes|letters|jobs|laps|feet|years|coins|tickets|shots|rounds)\\b")
		_gap = RegEx.create_from_string("%[0-9.]*[dsf]\\b|\\{[a-z_]+\\}|<null>|<Object|\\bnan\\b|\\binf\\b|(?<![\\w])-\\d+ (?:of|left|to go|seconds|minutes)")
	var m_ := _of.search(words)
	if m_ and int(m_.get_string(1)) > int(m_.get_string(2)): return "WRONG NUMBER"
	if _one.search(words): return "ONE OF THEM"
	if _gap.search(words): return "NOT FILLED IN"
	return ""


static func _light(c: Color) -> float:
	var l := c.srgb_to_linear()
	return 0.2126 * l.r + 0.7152 * l.g + 0.0722 * l.b


## How much words in this color stand out from what's been drawn under them so far, as 1 to 21. 21 if it's a picture, or not known.
static func _stands_out(c: CanvasItem, r: Rect2, col: Color) -> float:
	var back := Color(0, 0, 0, 0)
	for q: Array in _under.get(c.get_instance_id(), []):
		if not (q[0] as Rect2).has_point(r.get_center()): continue
		if q[2] and (q[0] as Rect2).get_center().distance_to(r.get_center()) > (q[0] as Rect2).size.y / 2: continue
		if q[1] == null: back = Color(0, 0, 0, 0)
		elif q[1].a > 0.98: back = q[1]
		elif back.a > 0.0: back = back.blend(q[1])
	if back.a < 0.5: return 21.0
	var x_ := _light(back)
	var y := _light(back.blend(col))
	return (maxf(x_, y) + 0.05) / (minf(x_, y) + 0.05)


## Out of the button or the card it's written on: the smallest thing drawn under the middle of it.
static func _sticks_out(c: CanvasItem, r: Rect2) -> bool:
	if Settings.large == false: return false # the boxes were made for the words as they come, by eye
	var on := Rect2()
	for q: Array in _under.get(c.get_instance_id(), []):
		var b: Rect2 = q[0]
		if q[2] or q[1] is Color and q[1].a < 0.1 or not b.has_point(r.get_center()) or b.size.y < r.size.y * 0.9 or b.size.x < 60.0: continue
		if on.size == Vector2.ZERO or b.get_area() < on.get_area(): on = b
	return on.size != Vector2.ZERO and not on.grow(1.5).encloses(r)


static func _lay(c: CanvasItem, r: Rect2, col: Variant, round_ := false) -> void:
	if _off(): return
	_fresh(c)
	var id := c.get_instance_id()
	if not _under.has(id): _under[id] = []
	var where: Rect2 = c.get_global_transform() * (_at.get(id, Transform2D.IDENTITY) as Transform2D) * r.abs()
	_under[id].append([where, col, round_])
	if round_ or col == null or col.a * c.modulate.a < 0.9: return
	for q_: Array in drawn: # painted over what had been written
		if q_[0] == c and where.encloses(q_[2]): q_[8] = true


static func r(c: Object, at: Rect2, col: Color, full := true, w := -1.0, soft := false) -> void:
	if c is Solid: return c.draw_rect(at, col, full, w if w > 0.0 else 2.0)
	c.draw_rect(at, col, full, w, soft)
	if full: _lay(c, at, col)


static func p(c: CanvasItem, pic: Texture2D, at: Rect2, tile := false, col := Color.WHITE, turn := false) -> void:
	c.draw_texture_rect(pic, at, tile, col, turn)
	_lay(c, at, null)


static func q(c: CanvasItem, pic: Texture2D, at: Rect2, part: Rect2, col := Color.WHITE, turn := false, clip := true) -> void:
	c.draw_texture_rect_region(pic, at, part, col, turn, clip)
	_lay(c, at, null)


static func o(c: Object, at: Vector2, k: float, col: Color, full := true, w := -1.0, soft := false) -> void:
	if c is Solid: return c.draw_circle(at, k, col)
	c.draw_circle(at, k, col, full, w, soft)
	if full: _lay(c, Rect2(at - Vector2(k, k), Vector2(k, k) * 2.0), col, true)


static func g(c: Object, l: PackedVector2Array, col: Color, uv := PackedVector2Array(), pic: Texture2D = null) -> void:
	if c is Solid: return c.draw_colored_polygon(l, col)
	c.draw_colored_polygon(l, col, uv, pic)
	var box := Rect2(l[0], Vector2.ZERO)
	for v: Vector2 in l: box = box.expand(v)
	_lay(c, box, null)


static func b(c: CanvasItem, look_: StyleBox, at: Rect2) -> void:
	c.draw_style_box(look_, at)
	_lay(c, at, look_.bg_color if look_ is StyleBoxFlat else null)

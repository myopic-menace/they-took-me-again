class_name Mini
extends Control
## The base of every small game and full screen page. `over` says it is finished, with how well it went.

const CLOSER := 1.27
const LARGE := 1.4 # with large text
const UNDER := 16.0 # and that much higher up, for the line underneath
signal over(score: float)
var t := 0.0
var o := {}
var ended := false
var area := Rect2()
var robot := false
var brisk := 1 # how many times as fast he does it, once somebody has chosen to skip it
var page_only := false # something to read, rather than something to win: it opens at once, and there is no skipping it
var _soon := 0.0 # till it starts
var _was: Variant = null
var flip := false # turned over to the next page of the folder, rather than closed
var leaf := 1 # or -1, back to the one before
var sides: Array = ["", ""] # what those two are called
var top_line := "" # what it says at the top, the first time it's drawn
var _juice: Juice = null
var _heard := [0, 0] # how often something had gone wrong, and right, by the sound of it, a moment ago


func _init(opts := {}) -> void:
	o = opts
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP


func _ready() -> void:
	_fit()
	begin()
	_was = _where()
	if not robot and not self is Menu and Game.is_page(self) and Engine.get_process_frames() - Sound.last > 3: Sound.play("paper", -14.0)


func _fit() -> void:
	area = Rect2(size / 2 - Vector2(440, 270), Vector2(880, 540))


## Which one he's looking at, in a list or on a board. Most games call it one of these.
func _where() -> Variant:
	for k: String in ["at_", "pick", "row"]:
		var v: Variant = get(k)
		if v is int or v is Vector2i: return v
	return null


## Going from one to the next clicks, if the game itself has nothing to say about it.
func _clicks() -> void:
	var v: Variant = _where()
	if v == null or v == _was: return
	_was = v
	if robot or ended or Engine.get_process_frames() - Sound.last <= 3: return
	if Controls.stick() != Vector2.ZERO or Input.get_last_mouse_velocity().length() > 1.0 or ["g_up", "g_down", "g_left", "g_right"].any(func(a: String) -> bool: return Input.is_action_pressed(a)): Sound.play("tick", -14.0)


func begin() -> void:
	pass


## How it's played, if the title and the line at the bottom can't say it all: what he's after, what to pick, and what counts as right, in
## up to three short lines. He's shown it before his first go, and it's in the pause menu. "%s" isn't filled in: there are no buttons in it.
func teach() -> Array:
	return []


## How well he does is a number from 0 to 1, and it matters: 1 says there's a fuss when it goes well, 2 that he can have another go when it doesn't.
func matters() -> int:
	return 0


## Where the bits fly, see juice.gd. There's always one, so nobody has to ask. It does nothing for the robot.
func juice() -> Juice:
	if _juice == null:
		_juice = Juice.new()
		add_child(_juice)
	return _juice


## Bits, and a few words with them, if there are any.
func poof(at: Vector2, words := "", c := UI.GREEN, n := 10, what := "dot") -> void:
	if robot or not is_inside_tree(): return
	juice().pop(at, c, n, what)
	if words != "": juice().up(at - Vector2(0, 14), words, c)


func end(score := 1.0, wait := 0.0) -> void:
	if ended:
		return
	ended = true
	if matters() > 0 and not robot and Game.me != null and not Game.me.robot and score >= Badges.GOOD:
		juice().fuss(score, Settings.lent < 0 and not Settings.helping and Juice.keep(top_line, score))
		wait = maxf(wait, 1.3)
	if wait > 0.0:
		await get_tree().create_timer(wait, false).timeout
	over.emit(score)


## A moment to see what's what. Nothing moves yet, and the press that ended the last sentence doesn't count.
func hold_on(secs: float) -> void:
	_soon = secs
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _enter_tree() -> void:
	if _soon > 0.0: set_process_input.call_deferred(false)


func _process(dt: float) -> void:
	_fit()
	self_modulate.a = 1.0
	if _soon > 0.0:
		_soon -= dt
		if _soon <= 0.0:
			set_process_input(true)
			mouse_filter = Control.MOUSE_FILTER_STOP
		queue_redraw()
		return
	t += dt
	for i in brisk:
		if i > 0 and ended: break
		if robot and t > 0.4 and not ended: auto()
		step(dt)
	if not page_only and not robot: _hear()
	_clicks()
	queue_redraw()


## What goes wrong shakes the page, and what goes right lights up the edge of it, in every small game there is.
func _hear() -> void:
	var now := [Sound.bad, Sound.nice]
	if now == _heard: return
	if _heard != [0, 0] and not Game.is_page(self) and t > 0.1:
		if now[0] != _heard[0]: juice().flash(false)
		elif now[1] != _heard[1]: juice().flash(true)
	_heard = now


func auto() -> void:
	end(1.0)


func step(_dt: float) -> void:
	pass


## He's just been given extra help. Settings.by() is kinder from now on. This is for whatever was already worked out when it began.
func helped() -> void:
	pass


## The ways that go on by themselves while they're held, see steady.gd: for picking along a row or a board. A game where
## a direction answers, throws or turns something over leaves this alone, or holding it down would do it again.
func rolls() -> Array:
	return []


## Where the mouse is, in what's drawn, for _input(). In _gui_input() that's e.position already. The small games are drawn 880 by 540, and
## shown bigger, see frame().
func mouse_at(e: InputEvent) -> Vector2:
	return get_global_transform().affine_inverse() * e.position


## As big as fits, so that it can be read on a small screen. For a page with no frame(), the first thing in _draw(). `tall`: with what hangs over.
func grow(tall := 600.0) -> void:
	var k := minf(CLOSER, minf(size.x / 940.0, size.y / tall))
	if Settings.large: k = minf(LARGE, minf(size.x / 900.0, size.y / (570.0 if tall <= 600.0 else tall)))
	pivot_offset = size / 2 + (Vector2(0, UNDER / (k - 1.0)) if Settings.large and tall <= 600.0 and k > 1.05 else Vector2.ZERO)
	if not is_equal_approx(scale.x, k):
		scale = Vector2(k, k)
		self_modulate.a = 0.0 # till the next frame, or it's seen growing


func frame(title: String, hint: String) -> void:
	if top_line == "": top_line = title
	if Controls.pad: hint = hint.replace("[", "").replace("]", "") # those are so that a "," looks like a key. RB can manage
	grow()
	draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.62))
	draw_rect(area.grow(4), Color(0, 0, 0, 0.5))
	draw_rect(area, Color("121416"))
	draw_rect(area, UI.LINE, false, 2.0)
	var said_ := way_out(hint) if corner else [hint, ""]
	var px := 30
	if said_[1] != "": # a very long one stops short of the way out
		var room := area.size.x - 70 - Kit.ui.get_string_size(said_[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
		while px > 20 and Kit.bold.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > room: px -= 1
	text(area.position + Vector2(24, 40), title, px, UI.GREEN, Kit.bold)
	if said_[1] != "": out_at(said_[1])
	middle(Vector2(area.get_center().x, area.end.y - 18), said_[0], 21, UI.TEXT.lerp(UI.DIM, clampf(t - 5.0, 0.0, 1.0) * 0.6)) # brighter while it's news


var corner := true # the way out goes in the top right corner. Not where a page has something there already
static var _leaving: RegEx
const LEAVES := {"closes": "Close", "goes": "Go", "switches": "Switch", "leaves": "Leave", "thinks": "Think", "puts": "Put", "folds": "Fold"}

## Takes the back button and what it does out of a line of them. [what's left, the button and a word or two]
static func way_out(hint: String) -> Array:
	var s := Controls.tidy(hint)
	var b := Controls.key("back")
	if not b in s: return [s, ""]
	if _leaving == null: _leaving = RegEx.create_from_string("(?:^|\\s+)([\\x{E000}-\\x{E07F}]) (?:to |for )?([^.\\x{E000}-\\x{E07F}]*?)(?:\\.(?=\\s|$)|(?=\\s{2,})|\\s*$)")
	for m: RegExMatch in _leaving.search_all(s):
		if m.get_string(1) != b: continue
		var l := m.get_string(2).split(" ")
		l[0] = LEAVES.get(l[0], l[0].left(1).to_upper() + l[0].substr(1))
		return [(s.left(m.get_start()) + s.substr(m.get_end())).strip_edges(), "%s %s" % [b, " ".join(l)]]
	return [s, ""]


## For a page of the folder: the pages on either side of it, and the way out.
func folder(way := "Close") -> void:
	var l := PackedStringArray()
	for i in 2:
		if sides[i] != "": l.append("%s %s" % [Controls.key(["prev", "next"][i]), sides[i]])
	out_at("     ".join(l + PackedStringArray(["%s %s" % [Controls.key("back"), way]])))


## A button's picture and a word on a strip of its own, on the page it's for.
func plate(at: Vector2, s: String, px := 20) -> void:
	s = Controls.tidy(s)
	draw_rect(Rect2(at, Vector2(Kit.ui.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 22, 34)), Color(0.05, 0.05, 0.06, 0.88))
	text(at + Vector2(10, 24), s, px, UI.TEXT)


var _way_out := Rect2() # where the button for leaving was drawn last, for a mouse


func _notification(what: int) -> void:
	if what == NOTIFICATION_DRAW: _way_out = Rect2()


## Whether a click on that is a click on the way out.
func leaves_at(e: InputEvent) -> bool: return _way_out.has_area() and _way_out.has_point(mouse_at(e))


func out_at(s: String, at := area.position + Vector2(area.size.x - 22, 37), c := UI.TEXT) -> void:
	var back := s.rfind(Controls.key("back"))
	if back >= 0:
		var wide := Kit.ui.get_string_size(s.substr(back), HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
		_way_out = Rect2(at + Vector2(-wide - 6.0, -27.0), Vector2(wide + 12.0, 38.0))
	text(at - Vector2(Kit.ui.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x, 0), s, 21, c)


## Paper with more on it than there's room for gets fainter at the bottom, rather than cutting a line in half.
static func trails_off(on: Control, tall: float, scroll: float) -> void:
	if scroll >= tall - on.size.y - 2.0: return
	var c := Color("efe8d2")
	var a := Vector2(0, on.size.y - 40)
	var b := on.size - Vector2(8, 0)
	on.draw_polygon(PackedVector2Array([a, Vector2(b.x, a.y), b, Vector2(0, b.y)]), PackedColorArray([Color(c, 0), Color(c, 0), c, c]))


func text(at: Vector2, s: String, px: int, c: Color, f: Font = null) -> void:
	s = Controls.tidy(s)
	if Settings.large: px = _sized(at, s, px, f if f else Kit.ui, false)
	if s != "" and px > 0: draw_string(f if f else Kit.ui, at, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)


func middle(at: Vector2, s: String, px: int, c: Color, f: Font = null) -> void:
	s = Controls.tidy(s)
	var ff := f if f else Kit.ui
	if Settings.large: px = _sized(at, s, px, ff, true)
	var wide := ff.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	if wide > area.size.x - 28 and px < 34 and area.has_point(at): # a long line stays on the page
		px = maxi(1, floori(px * (area.size.x - 28) / wide))
	draw_string(ff, at - Vector2(ff.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2, 0), s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)


## With large text, words that would run into the next ones along, or off the page, are only as big as there's room for, and
## never smaller than they'd be without it. Everything in one column is the size of whatever in it has the least room.
var _lines := {} # what was drawn in the last picture: {[words, where]: [its box, where it's measured from]}
var _lines_now := {}
var _least := {} # {a column: [how much of its size it gets, the least that's been asked for lately, and since when]}
var _drew := -1

func _sized(at: Vector2, s: String, px: int, f: Font, mid: bool) -> int:
	var k := Kit.grown(f)
	if s == "" or px <= 0 or k <= 1.0: return px
	var now := Engine.get_process_frames()
	if now != _drew:
		_drew = now
		_lines = _lines_now
		_lines_now = {}
	var wide := f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	var x := at.x - wide / 2 if mid else at.x
	var tall := px * k * 0.74
	var box := Rect2(x, at.y - tall, wide, tall)
	_lines_now[[s, at.round()]] = box
	var page := area.grow(-8) if area.has_point(at) else Rect2(-1000, 0, 9000, 0)
	var room := minf(at.x - page.position.x, page.end.x - at.x) * 2 if mid else page.end.x - at.x
	if not _least.has([mid, roundi(at.x), px, f]) or wide / k < room + 2.0: # or it isn't meant to stay on the page
		for q: Array in _lines:
			if q[0] == s: continue
			var o: Rect2 = _lines[q]
			if minf(o.end.y, box.end.y) - maxf(o.position.y, box.position.y) < minf(tall, o.size.y) * 0.25: continue
			if mid:
				var gap := maxf(o.position.x - at.x, at.x - o.end.x)
				if gap > 0.0: room = minf(room, (gap - 6.0) * 2)
			elif o.position.x > at.x + 12.0: room = minf(room, o.position.x - at.x - 10.0)
	var want := clampf(room / maxf(wide, 1.0), 1.0 / k, 1.0)
	var col := [mid, roundi(at.x), px, f]
	var l: Array = _least.get_or_add(col, [want, 1.0, now])
	l[1] = minf(l[1], want)
	if want < l[0]: l[0] = want
	elif now - int(l[2]) > 40: # there's been more room for a while
		l[0] = l[1]
		l[1] = 1.0
		l[2] = now
	return maxi(1, floori(px * float(l[0])))


## The same, on a dark strip of its own, for what turns up over something light.
func shout(at: Vector2, s: String, px: int, c: Color, f: Font = null) -> void:
	if s == "": return
	if Settings.large: px = _sized(at, s, px, f if f else Kit.ui, true)
	var wide := (f if f else Kit.ui).get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 28
	var half := minf(wide, area.size.x - 8) / 2
	at.x = clampf(at.x, area.position.x + 4 + half, area.end.x - 4 - half) # said at the very side, it stays on the page
	draw_rect(Rect2(at.x - wide / 2, at.y - px * 0.98, wide, px * 1.34), Color(0.05, 0.05, 0.06, 0.86))
	middle(at, s, px, c, f)


## The same, for what starts at a place rather than being in the middle of it.
func captioned(at: Vector2, s: String, px: int, c: Color, f: Font = null) -> void:
	if s == "": return
	var ff := f if f else Kit.ui
	if Settings.large: px = _sized(at, s, px, ff, false)
	draw_rect(Rect2(at.x - 9, at.y - px * 0.98, ff.get_string_size(Controls.tidy(s), HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 18, px * 1.34), Color(0.05, 0.05, 0.06, 0.86))
	text(at, s, px, c, ff)


## A row of dots over a picture, for how many out of how many: on a dark strip, so that the ones to come can be seen too.
func dots(at: Vector2, n: int, color: Callable, gap := 26.0, r := 8.0) -> void:
	draw_rect(Rect2(at - Vector2(r + 7, r + 6), Vector2((n - 1) * gap + (r + 7) * 2, (r + 6) * 2)), Color(0.05, 0.05, 0.06, 0.86))
	for i in n: draw_circle(at + Vector2(i * gap, 0), r, color.call(i))


## A ring, or part of one, with a dark edge, so that it shows on snow as well as on grass.
func ringed(at: Vector2, r: float, from: float, to: float, n: int, c: Color, w: float) -> void:
	draw_arc(at, r, from, to, n, Color(0.05, 0.05, 0.06, 0.75 * c.a), w + 4.0)
	draw_arc(at, r, from, to, n, c, w)


## How big words can be that have to go in a space: `px`, or with large text as much of it as there's room for, and never less
## than they'd have without it.
static func fit(f: Font, s: String, px: int, w: float, tall := 9999.0) -> int:
	if not Settings.large: return px
	var least := ceili(px / Kit.grown(f))
	while px > least:
		if tall > 9000.0:
			if f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x <= w: break
		elif f.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, w, px).y <= tall: break
		px -= 1
	return px


## Last over a picture that doesn't fill the page: whatever's going in or out at its sides stops at the edge of it.
func edges(r: Rect2) -> void:
	draw_rect(Rect2(area.position.x + 1, r.position.y, r.position.x - area.position.x - 1, r.size.y), Color("121416"))
	draw_rect(Rect2(r.end.x, r.position.y, area.end.x - r.end.x - 1, r.size.y), Color("121416"))


func bar(at: Vector2, w: float, k: float, c: Color) -> void:
	if Settings.large: _lines_now[["", at.round()]] = Rect2(at, Vector2(w, 16)) # words stop short of it
	draw_rect(Rect2(at, Vector2(w, 16)), Color(0, 0, 0, 0.8))
	draw_rect(Rect2(at + Vector2(2, 2), Vector2((w - 4) * clampf(k, 0, 1), 12)), c)
	draw_rect(Rect2(at, Vector2(w, 16)), UI.LINE, false, 1.0)


static func pressed(e: InputEvent) -> bool:
	return e.is_action_pressed("g_use") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT)


# ================================================================ how it's played
class How extends Mini:
	## A small game's teach(), on a card of its own. title: the game's. lines: up to three.
	static func key(l: Array) -> String: return "how_%d" % "".join(l).hash()

	func auto() -> void: end()

	## Its lines, each as [words, how far under the last one]. One that's too long for the card is two rows: after a full stop if it can be.
	func rows() -> Array:
		var l := []
		var wide := func(s: String) -> float: return Kit.ui.get_string_size(Controls.tidy(s), HORIZONTAL_ALIGNMENT_LEFT, -1, 27).x
		for s: String in o.lines:
			if wide.call(s) <= 700.0:
				l.append([s, 50.0])
				continue
			var w := s.split(" ")
			var best := [s, ""]
			var least := INF
			for i in range(1, w.size()):
				var two := [" ".join(w.slice(0, i)), " ".join(w.slice(i))]
				var most: float = maxf(wide.call(two[0]), wide.call(two[1]))
				if two[0].right(1) in [".", "?", "!"] and most <= 700.0: most -= 400.0
				if most < least:
					least = most
					best = two
			l += [[best[0], 50.0], [best[1], 34.0]]
		return l

	func _input(e: InputEvent) -> void:
		if ended or not (Mini.pressed(e) or o.has("back") and (e.is_action_pressed("g_back") or e.is_action_pressed("g_pause"))): return
		get_viewport().set_input_as_handled()
		Sound.play("pick", -10.0)
		if o.has("back"): o.back.call()
		else: end()

	func _draw() -> void:
		grow()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.72))
		var l := rows()
		var tall: float = l.reduce(func(h: float, q: Array) -> float: return h + q[1], 0.0)
		var r := Rect2(area.get_center() - Vector2(380, 92 + tall / 2.0), Vector2(760, 184 + tall))
		var name_: String = o.title if o.title != "" else "HOW IT'S DONE"
		draw_rect(r, Color("121416"))
		draw_rect(r, UI.LINE, false, 2.0)
		middle(r.position + Vector2(380, 56), name_, fit(Kit.bold, name_, 30, 700), UI.GREEN, Kit.bold)
		var y := 64.0
		for q: Array in l:
			y += q[1]
			middle(r.position + Vector2(380, y), q[0], fit(Kit.ui, q[0], 27, 716), UI.TEXT)
		middle(Vector2(r.position.x + 380, r.end.y - 24), "%s: %s" % [Controls.key("use"), "back to it" if o.has("back") else "start"], 22, UI.DIM)


# ================================================================ the radio
class Radio extends Mini:
	## Two dials. Tune until both waves are one wave.
	const STATIONS := [[12.0, "WPUD: \"...and that was forty minutes of accordion. Coming up: more.\""], [27.0, "Trucker: \"Breaker breaker, I have eaten a second, larger breakfast.\""],
		[41.0, "Numbers station: \"Seven. Nine. Four. Eggs. Milk. Four.\""], [58.0, "Preacher: \"And LO, the casserole was WITHOUT PEAS.\""], [72.0, "Sheriff Buckley: \"Dispatch, there's gas out here. Swamp type.\""], [88.0, "Two teenagers breathing. \"You hang up.\" \"No, you.\""]]
	var dial := 20.0
	var fine := 0.2
	var hold := 0.0
	var vel := 0.0

	func begin() -> void:
		dial = o.get("from", 20.0)

	func close() -> float:
		if o.has("free"): return STATIONS.reduce(func(a: float, q: Array) -> float: return maxf(a, clampf(1.0 - absf(dial - q[0]) / 5.0, 0, 1)), 0.0)
		return clampf(1.0 - absf(dial - float(o.get("at", 64.0))) / 9.0, 0, 1)

	func _input(e: InputEvent) -> void:
		if o.has("free") and not ended and e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			end()

	func step(dt: float) -> void:
		if ended:
			return
		var s := Controls.stick()
		vel = move_toward(vel, s.x * 16.0, dt * 40.0)
		dial = clampf(dial + vel * dt, 0, 100)
		fine = clampf(fine - s.y * dt * 0.5, 0, 1)
		if o.has("free"):
			Sound.static_noise(1.0 - close() * 0.8)
			return
		var right: float = o.get("fine", 0.7)
		if s.length() < 0.1 and close() > 0.72: # let go of it near enough, and it settles by itself
			dial = move_toward(dial, float(o.get("at", 64.0)), dt * 1.5)
			if absf(fine - right) < 0.16: fine = move_toward(fine, right, dt * 0.08)
		if close() > 1.0 - 0.07 * Settings.by(1.6, 1.0) and absf(fine - float(o.get("fine", 0.7))) < 0.075 * Settings.by(1.6, 1.0):
			hold += dt
			if hold > 1.1:
				Sound.play("lock")
				end(1.0, 0.7)
		else:
			hold = maxf(0.0, hold - dt * 2.0)
		Sound.static_noise(1.0 - close() * 0.8)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion and e.button_mask & 1:
			dial = clampf(dial + e.relative.x * 0.06, 0, 100)
			fine = clampf(fine - e.relative.y * 0.003, 0, 1)

	func _draw() -> void:
		frame("RADIO RIG", "%s: tune and trim. Make the two waves one." % Controls.key("move") if not o.has("free") else "%s: tune.   %s: leave it" % [Controls.key("move"), Controls.key("back")])
		var r := Rect2(area.position + Vector2(40, 70), Vector2(800, 220))
		draw_rect(r, Color("0a1a12"))
		for i in 9:
			draw_line(r.position + Vector2(i * 100, 0), r.position + Vector2(i * 100, 220), Color(0.3, 1, 0.6, 0.08))
		var k := close()
		var target: float = o.get("at", 64.0)
		var theirs := PackedVector2Array()
		var mine := PackedVector2Array()
		for i in 161:
			var x := i * 5.0
			var ph := x * 0.03
			var noise := (sin(x * 1.7 + t * 31.0) + sin(x * 0.77 - t * 23.0)) * 16.0 * (1.0 - k)
			theirs.append(r.position + Vector2(x, 110 + sin(ph * 2.0 + t * 3.0) * 58 * (0.25 + 0.75 * k) + sin(ph * 5.0 + t * 2.0) * 16 * k + noise))
			var f := 2.0 + (dial - target) * 0.12
			mine.append(r.position + Vector2(x, 110 + sin(ph * f + t * 3.0) * 58 * (0.4 + fine * 0.857) + sin(ph * 5.0 + t * 2.0) * 16 * k))
		draw_polyline(theirs, Color(1.0, 0.72, 0.3, 0.9), 3.0)
		draw_polyline(mine, Color(0.54, 1.0, 0.78, 0.9), 3.0)
		# the dial
		var d := Rect2(area.position + Vector2(40, 320), Vector2(800, 60))
		draw_rect(d, Color("e0b458"))
		for i in 51:
			draw_line(d.position + Vector2(i * 16, 0), d.position + Vector2(i * 16, 26 if i % 5 == 0 else 13), Color("3a2a14"), 2)
			if i % 10 == 0 and i < 50:
				text(d.position + Vector2(i * 16 + 4, 48), str(i * 2 + 80), 20, Color("3a2a14"), Kit.bold)
		draw_rect(Rect2(d.position + Vector2(dial * 8 - 2, -6), Vector2(5, 72)), Color("d8322a"))
		bar(area.position + Vector2(40, 402), 380, k, UI.AMBER)
		text(area.position + Vector2(432, 417), "signal", 20, UI.DIM)
		if not o.has("free"):
			bar(area.position + Vector2(40, 428), 380, hold / 1.1, UI.GREEN)
			text(area.position + Vector2(432, 443), "lock", 20, UI.DIM)
		var said := "...shhhkkk..."
		for s: Array in STATIONS:
			if absf(dial - s[0]) < 1.6 and (o.has("free") or absf(s[0] - target) > 5.0):
				said = s[1]
		if k > 0.6 and not o.has("free"):
			said = str(o.get("say", "\"...IS... HUMAN... REAL...\"")) if k > 0.9 else "\"...sss... hhu... al...\""
		middle(Vector2(area.get_center().x, area.position.y + 484), said, 23, UI.TEXT, Kit.pc)


# ================================================================ eye contact
class Eyes extends Mini:
	## Look him in the eyes. Everything else in the room is so much easier to look at.
	const PULLS := ["the duck", "his lanyard", "the ceiling", "your sandals", "the door", "that one mole", "the middle distance", "a safe corner"]
	const WAYS := [0, 80, -90, 100, 180, 35, -145, 145] # and where each of them is
	const THOUGHTS := ["Is this how long? Is this too long?", "Blink. No. Don't blink. Did he blink?", "Say something. No, don't.", "Which eye? WHICH EYE?", "What are my hands doing?", "I miss the basement."]
	var gaze := Vector2(-160, 60)
	var pull := Vector2.ZERO
	var word := 0
	var next := 0.0
	var fill := 0.1
	var warn := 0.0 # till it pulls: he's only noticed it
	var held := false # his eyes haven't left, all through this one

	var room: SubViewport

	func matters() -> int: return 2

	## Him, from much too near. His eyes are where the ring wants to be.
	func _room() -> void:
		var who: String = o.get("who", "Plorb")
		var l := Cast.look(who)
		var up: float = 1.62 * float(l.get("tall", 1.0))
		room = SpyGames.world(self, Vector2i(420, 179), Vector3(0, up, 5), Vector3(0, up - 0.062, 0), 0.47, Color("1a2238"))
		if who != "Plorb": # out of doors, at night, with somebody's porch light on him
			for n in room.get_children():
				if n is WorldEnvironment: n.environment.ambient_light_color = Color("a09c9c"); n.environment.ambient_light_energy = 0.5
				elif n is DirectionalLight3D: n.light_color = Color("ffe2c0"); n.light_energy = 0.95
		if who == "Plorb": # he's got a poster about it
			var m := Kit.Mesher.new()
			m.box(Vector3(0, up, -1.2), Vector3(6, 4, 0.1), Color("8a86a8"), 10)
			m.box(Vector3(-0.39, up + 0.02, -1.1), Vector3(0.16, 0.22, 0.03), Color("5ac0b0"), 0, 0.4).box(Vector3(-0.39, up + 0.04, -1.08), Vector3(0.09, 0.09, 0.02), Color("f0ece0"))
			m.box(Vector3(0.42, up - 0.02, -1.1), Vector3(0.14, 0.3, 0.05), Color("6a6688")).ball(Vector3(0.37, up - 0.02, -1.06), Vector3(0.012, 0.012, 0.012), Color("e8c84a"), 0, 0.6)
			SpyGames.stand(room, Kit.show(m.done()), 0, 0)
		SpyGames.stand(room, Person.make(who, l), 0, 0)

	## He can look away, but not out of the picture and up at the title.
	func _seen(q: Vector2) -> Vector2: return q.limit_length(260.0).clamp(Vector2(-260, -152), Vector2(260, 152))

	## Either eye will do, and so will anywhere between them.
	func on_them() -> bool: return gaze.distance_to(Vector2(clampf(gaze.x, -84.0, 84.0), -30.0)) < 54.0

	## Whose eyes they are is up to whoever asks: what else there is to look at, and what goes through his head.
	func pulls() -> Array: return o.get("pulls", PULLS)

	func step(dt: float) -> void:
		if ended:
			return
		next -= dt
		warn -= dt
		if next <= 0.0:
			if held and pull != Vector2.ZERO: # he saw it, and he didn't look
				fill = minf(0.99, fill + 0.035)
				Sound.play("ding", -12.0, 1.0 + fill * 0.5)
				poof(area.get_center() + gaze - Vector2(0, 30), Fresh.of(["DIDN'T LOOK.", "NICE TRY, ROOM.", "EYES. ONLY EYES.", "I SAW NOTHING.", "NOPE. LOOKING FORWARD."]))
			held = true
			warn = 0.35
			next = randf_range(1.6, 2.6) + warn
			word = (word + randi_range(1, pulls().size() - 1)) % pulls().size()
			pull = Vector2.from_angle(deg_to_rad(WAYS[word]) + randf_range(-0.25, 0.25) if not o.has("pulls") else randf() * TAU) * (105.0 + fill * 70.0) * Settings.by(0.7, 1.0)
		gaze += (Controls.stick() * 285.0 + (pull if warn <= 0.0 else Vector2.ZERO)) * dt
		gaze = _seen(gaze)
		var good := on_them()
		if not good: held = false
		fill = clampf(fill + (dt * 0.115 * float(o.get("fast", 1.0)) if good else -dt * 0.05), 0.0, 1.0)
		if fill >= 1.0:
			Sound.play("win")
			end(1.0, 0.8)
		elif t > 45.0:
			end(0.4)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseMotion:
			gaze = _seen(gaze + e.relative * 0.7)

	func _draw() -> void:
		frame(o.get("title", "EXPERIMENT 1: MAKE EYE CONTACT"), "%s: hold the ring on his eyes. Do not look at %s." % [Controls.key("move"), pulls()[word]])
		var c := area.get_center() + Vector2(0, -14)
		if room == null: _room()
		Dolls.show(self, room, Rect2(area.position + Vector2(20, 92), Vector2(840, 358)))
		var g := c + gaze
		var good := on_them()
		var col := UI.GREEN if good else Color("ff6a5a")
		draw_arc(g, 22 + sin(t * 9) * 2, 0, TAU, 24, Color(0, 0, 0, 0.7), 8)
		draw_arc(g, 22 + sin(t * 9) * 2, 0, TAU, 24, col, 4)
		draw_circle(g, 4, col)
		bar(area.position + Vector2(240, 62), 400, fill, col)
		text(area.position + Vector2(24, 76), "CONNECTION", 20, UI.DIM)
		if not ended and pull != Vector2.ZERO: # where it's pulling from, a moment before it does
			var out := (c + pull.normalized() * Vector2(330, 190)).clamp(area.position + Vector2(90, 122), area.end - Vector2(90, 96))
			var big := maxf(0.0, warn) * 22.0
			shout(out, pulls()[word].to_upper(), 23 + int(big), UI.AMBER, Kit.title)
		var l: Array = o.get("thoughts", THOUGHTS)
		middle(Vector2(area.get_center().x, area.end.y - 48), l[int(t / 3.2) % l.size()], 23, UI.TEXT, Kit.hand)


# ================================================================ timing: trust falls, sandwiches, high fives
class Timing extends Mini:
	## A needle swings. Press in the green. `rounds` is a list of [words, width of the green, speed].
	var n := 0
	var pos := 0.0
	var hits := 0
	var went: Array = [] # how each round came out
	var said := ""
	var pause := 0.6
	var good := false
	var places: Array = []
	var again := false # he's had his second go this round
	var more := false # ...and this is it coming
	var ways: Array = [] # what the green gets up to, each round: STILL, or one of the others
	var since := 0.0 # how long this one's been going
	const STILL := 0
	const DRIFTS := 1
	const SHUTS := 2
	const HURRIES := 3
	const TELLS := ["", "The green's wandering off. It does that.", "Quick, before it closes!", "It's getting faster. I can HEAR it."]

	func matters() -> int: return 2

	## The green. It's wider the second time round.
	func wide() -> float:
		var k := 1.12 if way_() == DRIFTS else lerpf(1.6, 0.8, clampf(since / 3.4, 0.0, 1.0)) if way_() == SHUTS else 1.0
		return minf(0.6, float(o.rounds[n][1]) * Settings.by(1.7, 1.3) * (1.3 if again else k))

	## The first one always keeps still, so does his second go, and so do they all with extra help.
	func way_() -> int:
		return STILL if again or Settings.helping or n >= ways.size() else ways[n]

	func spot() -> float:
		if way_() != DRIFTS: return places[n]
		return clampf(places[n] + sin(since * 1.5) * 0.16, wide() / 2, 1.0 - wide() / 2)

	func begin() -> void:
		for r in o.rounds:
			places.append(randf_range(0.25, 0.75) if not o.has("middle") else 0.5)
			ways.append(STILL if ways.is_empty() else ([DRIFTS, SHUTS, HURRIES, STILL].filter(func(w: int) -> bool: return w != ways[-1] and not (w == DRIFTS and o.has("middle"))).pick_random()))

	func step(dt: float) -> void:
		if ended:
			return
		if pause > 0.0:
			pause -= dt
			if pause <= 0.0 and said != "":
				if more: more = false
				elif n + 1 >= o.rounds.size(): # the last one stays up as it was
					end(float(hits) / o.rounds.size(), 0.2)
					return
				else:
					again = false
					n += 1
				said = ""
				since = 0.0
				pos = float(randi() % 2) # from either end
			return
		since += dt
		pos = fmod(pos + dt * float(o.rounds[n][2]) * Settings.by(0.6, 0.82) * (lerpf(0.7, 1.3, clampf(since / 4.0, 0.0, 1.0)) if way_() == HURRIES else 1.0), 2.0)

	func at() -> float:
		return pos if pos < 1.0 else 2.0 - pos

	func _input(e: InputEvent) -> void:
		if ended or pause > 0.0 or not pressed(e):
			return
		get_viewport().set_input_as_handled()
		var off := absf(at() - spot())
		good = off < wide() / 2
		var here := area.get_center() + Vector2(at() * 720.0 - 360.0, -66)
		if good and off < wide() * 0.12: poof(here, "DEAD CENTER!", UI.AMBER, 22, "star")
		elif good: poof(here)
		elif off < wide() / 2 + 0.035: poof(here, "BY A HAIR", Color("ff8a7a"), 4)
		places[n] = spot() # it stays where it was, so that he can see how near it was
		hits += 1 if good else 0
		if not good and not again: # everybody gets one more go at it
			again = true
			said = o.get("no", "OW.")
			pause = 0.85
			more = true
			Sound.play("bonk")
			return
		went.append(good)
		said = o.get("yes", "PERFECT.") if good else o.get("no", "OW.")
		pause = 0.95
		Sound.play("win" if good else "bonk")

	func _draw() -> void:
		frame(o.title, "%s when the needle is in the green." % Controls.key("use"))
		var c := area.get_center()
		middle(Vector2(c.x, area.position.y + 110), o.rounds[n][0], 28, UI.TEXT)
		if said == "" and way_() != STILL: middle(Vector2(c.x, area.position.y + 150), TELLS[way_()], 22, UI.DIM, Kit.hand)
		var shake := sin(t * 70.0) * 9.0 * maxf(0.0, pause - 0.7) if said != "" and not good else 0.0
		var r := Rect2(c.x - 360 + shake, c.y - 40, 720, 84)
		draw_rect(r.grow(8), Color("24282b"))
		draw_rect(r, Color("0a0c0d"))
		var w: float = wide()
		var mid := spot() if said == "" else float(places[n])
		for k in 5: # brighter towards the middle
			var ww := w * (1.0 - k * 0.2)
			draw_rect(Rect2(r.position + Vector2((mid - ww / 2) * r.size.x, 0), Vector2(ww * r.size.x, r.size.y)), Color(0.3, 0.8, 0.5, 0.42 if k == 0 else 0.16))
		draw_rect(Rect2(r.position + Vector2(mid * r.size.x - 2, 0), Vector2(4, r.size.y)), Color(0.8, 1.0, 0.85, 0.5))
		for k in range(1, 20): draw_rect(Rect2(r.position + Vector2(k * r.size.x / 20.0 - 1, r.size.y - (22 if k % 5 == 0 else 12)), Vector2(2, 22 if k % 5 == 0 else 12)), Color(1, 1, 1, 0.13))
		draw_rect(r, UI.LINE, false, 2)
		var x := r.position.x + at() * r.size.x
		var way := 1.0 if pos < 1.0 else -1.0
		if pause <= 0.0:
			for k in 6: draw_rect(Rect2(minf(x, x - way * (k + 1) * 7.0), r.position.y, (k + 1) * 7.0, r.size.y).intersection(r), Color(UI.AMBER, 0.05))
		var c_ := UI.AMBER if said == "" else UI.GREEN if good else Color("ff6a5a")
		draw_rect(Rect2(x - 4, r.position.y - 12, 8, r.size.y + 24), c_)
		draw_colored_polygon([Vector2(x - 12, r.position.y - 24), Vector2(x + 12, r.position.y - 24), Vector2(x, r.position.y - 8)], c_)
		for i in o.rounds.size():
			draw_circle(Vector2(c.x + (i - (o.rounds.size() - 1) / 2.0) * 34, c.y + 92), 11, Color("2a2e30") if i >= went.size() else UI.GREEN if went[i] else Color("ff6a5a"))
		if said != "":
			middle(Vector2(c.x, c.y + 166), said, 40, UI.GREEN if good else Color("ff6a5a"), Kit.title)


# ================================================================ bowling
class Bowl extends Mini:
	## Three frames against a man who always scores exactly seven.
	var state := 0 # aim, power, roll, count
	var aim := 0.0
	var power := 0.0
	var ball := Vector2.ZERO
	var vel := Vector2.ZERO
	var spin := 0.0
	var pins: Array = []
	var turn := 0
	var mine := 0
	var his := 0
	var said := ""
	var wait := 0.0
	var by: Looker = null # who he's up against. He might have a painting

	func matters() -> int: return 2

	func begin() -> void:
		var who: String = o.get("who", "STEVE")
		by = Looker.new("bowl", "Regular Steve" if who == "STEVE" else who.capitalize())
		rack()

	func rack() -> void:
		pins = []
		for r in 4:
			for i in r + 1:
				pins.append([Vector2((i - r / 2.0) * 34, -152 - r * 26), Vector2.ZERO, true])
		state = 0
		ball = Vector2(0, 178)

	func auto() -> void:
		mine = 27
		his = 21
		end(1.0)

	func step(dt: float) -> void:
		by.step(dt)
		if ended:
			return
		match state:
			0: aim = sin(t * 1.5 * Settings.by(0.7, 1.0)) * 0.24
			1: power = absf(sin(t * 2.2 * Settings.by(0.7, 1.0)))
			2:
				ball += vel * dt
				vel.x += (spin + (Controls.stick().x * 170.0 if absf(ball.x) < 112.0 and ball.y > -150.0 else 0.0)) * dt # leaning helps. It isn't supposed to
				for p: Array in pins:
					p[0] += p[1] * dt
					p[1] *= 1.0 - dt * 1.6
					if p[2] and ball.distance_to(p[0]) < 32:
						_hit(p, (p[0] - ball).normalized() * vel.length() * 0.75)
						vel *= 0.93
						vel.x += (ball.x - p[0].x) * 0.8
				for a: Array in pins:
					if not a[2] and a[1].length() > 40:
						for b: Array in pins:
							if b[2] and a[0].distance_to(b[0]) < 24:
								_hit(b, (b[0] - a[0]).normalized() * a[1].length() * 0.8)
				if ball.y < -400 or absf(ball.x) > 120:
					vel = vel if ball.y > -400 else Vector2.ZERO
					wait += dt
					if absf(ball.x) > 120 and ball.y > -140:
						ball.x = signf(ball.x) * 121
						vel.x = 0
					if wait > 1.1:
						var down := 0
						for p: Array in pins:
							down += 0 if p[2] else 1
						mine += down
						his += 7
						said = ["GUTTER. Like my mind.", "Technically pins.", "Technically pins.", "A respectable scatter.", "A respectable scatter.", "Most of a frame.", "Most of a frame.", "Lucky seven.", "So close.", "ONE PIN. ONE.", "STRIKE! Eat it, geometry!"][down]
						Sound.play("win" if down > 6 else "bonk" if down < 4 else "thud")
						if down == 10:
							Sound.play("cheer", -8.0)
							poof(Vector2(area.get_center().x, area.position.y + 120), "", UI.AMBER, 40, "star")
						elif down > 6: poof(Vector2(area.get_center().x, area.position.y + 120), "", UI.GREEN, 14)
						by.say("good" if down > 7 else "ok")
						state = 3
						wait = 0.0
			3:
				wait += dt
				if wait > 1.7:
					wait = 0.0
					turn += 1
					said = ""
					if turn >= 3:
						by.say("done")
						end(1.0 if mine > his else 0.5, 0.6)
					else:
						rack()

	func _hit(p: Array, v: Vector2) -> void:
		p[2] = false
		p[1] = v
		Sound.play("pin", -6.0, randf_range(0.85, 1.2))

	func _input(e: InputEvent) -> void:
		if ended or not pressed(e):
			return
		get_viewport().set_input_as_handled()
		if state == 0:
			state = 1
			Sound.play("tick")
		elif state == 1:
			state = 2
			wait = 0.0
			vel = Vector2(sin(aim), -cos(aim)) * (260 + power * 330)
			spin = (1.0 - power) * randf_range(-34, 34)
			Sound.play("roll")

	var alley: Scenery
	var standing: Array[Node3D] = [] # the pins, as they are in the list
	var rolling: Node3D

	func _alley() -> void:
		alley = Scenery.new(self, Vector2(840, 448), 0, {"per": 100.0, "tilt": 74.0})
		alley.ground(Color("4a3a5e"), 4)
		for x: float in [60.0, 420.0, 780.0]: # theirs, and the ones either side
			alley.m.box(alley.floor_at(x, 224) + Vector3(0, -0.06, 0), Vector3(3.0, 0.14, 5.2), Color("34343a")).box(alley.floor_at(x, 224), Vector3(2.24, 0.1, 5.2), Color("d8a868"), 1)
			for q: float in [-150.0, 150.0]: alley.m.box(alley.floor_at(x + q, 224) + Vector3(0, 0.05, 0), Vector3(0.1, 0.16, 5.2), Color("7a5236"), 1)
			for i in 7: alley.m.box(alley.floor_at(x - 84 + i * 28, 300 + absi(i - 3) * 12) + Vector3(0, 0.05, 0), Vector3(0.05, 0.012, 0.16), Color("6a3a24"))
		for i in 10:
			standing.append(alley.put(Kit.show(Kit.Mesher.new().cyl(Vector3.ZERO, 0.075, 0.11, 0.14, Color("f4f0e6")).cyl(Vector3(0, 0.14, 0), 0.11, 0.05, 0.18, Color("f4f0e6")).cyl(Vector3(0, 0.3, 0), 0.062, 0.056, 0.035, Color("c83a32")).ball(Vector3(0, 0.39, 0), Vector3(0.07, 0.08, 0.07), Color("f4f0e6")).done()), Vector3.ZERO))
		var b := Kit.Mesher.new().ball(Vector3.ZERO, Vector3.ONE * 0.22, Color(o.get("ball", "7a3aa0")), 0, 0.0, 12, 18)
		for i in 3: b.ball(Vector3(sin(i * 2.1) * 0.05, 0.206, cos(i * 2.1) * 0.05), Vector3(0.024, 0.014, 0.024), Color("2a1040"))
		rolling = alley.put(Kit.show(b.done()), Vector3.ZERO)

	func _set_out() -> void: # everything's where the sums say it is
		for i in pins.size():
			var p: Array = pins[i]
			var n := standing[i]
			n.visible = p[0].y > -236.0 and absf(p[0].x) <= 145.0
			n.position = alley.floor_at(420 + p[0].x, 244 + p[0].y) + Vector3(0, Scenery.HIGH + (0.05 if p[2] else 0.12), 0)
			n.rotation = Vector3.ZERO if p[2] else Vector3(PI / 2.0, PI / 2.0 - p[1].angle(), 0)
		rolling.visible = ball.y > -236.0
		rolling.position = alley.floor_at(420 + ball.x, 244 + ball.y) + Vector3(0, Scenery.HIGH + 0.27, 0)
		rolling.rotation.x = 0.5 - (178.0 - ball.y) / 22.0
		alley.again()

	func _draw() -> void:
		frame(o.get("title", "LEAGUE NIGHT"), ["%s to set your aim." % Controls.key("use"), "%s to set your power." % Controls.key("use"), "%s: LEAN." % Controls.key("move"), ""][state])
		var c := area.get_center() + Vector2(0, 8)
		if alley == null: _alley()
		_set_out()
		alley.show(self, Vector2(c.x - 420, area.position.y + 48))
		draw_rect(Rect2(area.position + Vector2(20, 84), Vector2(196, 284)), Color(0.05, 0.05, 0.08, 0.82)) # the score
		var o_ := Vector2(c.x, area.position.y + 292)
		if state < 2:
			var d := Vector2(sin(aim), -cos(aim))
			for i in 9:
				draw_circle(o_ + ball + d * (40 + i * 26), 4, Color(1, 1, 1, 0.8 - i * 0.07))
		text(area.position + Vector2(36, 120), "NORB", 26, UI.GREEN, Kit.bold)
		text(area.position + Vector2(36, 176), str(mine), 54, UI.TEXT, Kit.pc)
		text(area.position + Vector2(36, 250), o.get("who", "STEVE"), 26, UI.AMBER, Kit.bold)
		text(area.position + Vector2(36, 306), str(his), 54, UI.TEXT, Kit.pc)
		text(area.position + Vector2(36, 350), "Frame %d of 3" % mini(turn + 1, 3), 21, UI.DIM)
		if by._pic:
			draw_rect(Rect2(area.position + Vector2(622, 76), Vector2(238, 292)), Color(0.05, 0.05, 0.08, 0.82))
			by.face(self, Rect2(area.position + Vector2(664, 84), Vector2(150, 150)))
			by.words(self, area.position + Vector2(630, 296), 224, 90)
		if state == 1:
			draw_rect(Rect2(area.position + Vector2(628, 396), Vector2(224, 64)), Color(0.05, 0.05, 0.08, 0.82))
			bar(area.position + Vector2(640, 432), 200, power, UI.AMBER)
			text(area.position + Vector2(640, 422), "POWER", 20, UI.DIM)
		if said != "":
			shout(Vector2(c.x, c.y - 20), said, 30, Color("ffffff"), Kit.title)


# ================================================================ a page of choices: pause, title, settings
class Menu extends Mini:
	## `rows` is a list of [label, what to do, whether left and right change it, a few words about it]. The last two can be left out.
	## A label may be a Callable, for rows that show a value, and so may the few words.
	var at_ := 0
	var rows: Array = []
	var head := ""
	var sub := ""
	var left := false
	var on_back := Callable()
	var shade := 0.62

	func begin() -> void:
		rows = o.rows
		head = o.get("head", "")
		sub = o.get("sub", "")
		left = o.get("left", false)
		on_back = o.get("back", Callable())
		shade = o.get("shade", 0.62)
		at_ = o.get("at", 0)

	func auto() -> void:
		pass

	func turns(i: int) -> bool:
		return rows[i].size() > 2 and int(rows[i][2]) == 1

	func row_rect(i: int) -> Rect2:
		if left: # under the title, with room for a few words below
			var tall := minf(46.0, (size.y * 0.56 - 95.0) / rows.size())
			if Settings.large: tall = minf(54.0, (size.y * 0.56 - 125.0) / rows.size())
			return Rect2(90, size.y * 0.44 + i * tall, 560 if Settings.large else 460, tall - 5)
		var h := minf(54.0 if Settings.large else 46.0, (size.y - 200) / rows.size()) # room for the name above and a few words below
		var top := size.y / 2 - rows.size() * h / 2 + 40
		var wide: float = maxf(o.get("wide", 460), 580.0 if Settings.large else 0.0)
		return Rect2(size.x / 2 - wide / 2, top + i * h, wide, h - 5)

	func _input(e: InputEvent) -> void:
		if ended or not is_visible_in_tree() or get_index() != get_parent().get_child_count() - 1:
			return
		if e.is_action_pressed("g_down"):
			at_ = (at_ + 1) % rows.size()
			Sound.play("tick", -14.0)
		elif e.is_action_pressed("g_up"):
			at_ = (at_ + rows.size() - 1) % rows.size()
			Sound.play("tick", -14.0)
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			go(at_, 1)
		elif e.is_action_pressed("g_right") and turns(at_):
			go(at_, 1)
		elif e.is_action_pressed("g_left") and turns(at_):
			go(at_, -1)
		elif (e.is_action_pressed("g_back") or e.is_action_pressed("g_pause")) and on_back.is_valid():
			get_viewport().set_input_as_handled()
			Sound.play("pick", -10.0)
			on_back.call()
		elif e is InputEventMouseMotion:
			for i in rows.size():
				if row_rect(i).has_point(mouse_at(e)):
					at_ = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in rows.size():
				if row_rect(i).has_point(mouse_at(e)):
					get_viewport().set_input_as_handled()
					go(i, -1 if turns(i) and Rect2(row_rect(i).end - Vector2(60 * Kit.large, row_rect(i).size.y), Vector2(28 * Kit.large, row_rect(i).size.y)).has_point(mouse_at(e)) else 1) # on the "<", it goes back
					break

	func go(i: int, way: int) -> void:
		Sound.play("pick", -8.0)
		if turns(i):
			rows[i][1].call(way)
		else:
			rows[i][1].call()

	func _draw() -> void:
		var up: Mini = get_parent().get_child(-1) as Mini
		if shade > 0 and (up == self or not up is Menu): # one on top of another needn't get darker and darker
			draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, shade))
		if get_index() != get_parent().get_child_count() - 1: return # something's on top of it
		var top := row_rect(0).position
		if head != "":
			if left:
				text(top + Vector2(0, -34), head, 30, UI.GREEN, Kit.bold)
			else:
				middle(Vector2(size.x / 2, top.y - 52), head, 40, UI.TEXT, Kit.title)
				middle(Vector2(size.x / 2, top.y - 18), sub, 22, UI.DIM)
		var px := 27 if row_rect(0).size.y > 40.0 and Settings.large else 24
		for i in rows.size():
			var r := row_rect(i)
			var on := i == at_
			draw_rect(r, Color(0.54, 1.0, 0.78, 0.17) if on else Color(0.05, 0.05, 0.06, 0.8))
			draw_rect(r, UI.GREEN if on else UI.LINE, false, 1.0)
			var s: String = rows[i][0].call() if rows[i][0] is Callable else rows[i][0]
			text(r.position + Vector2(18, r.size.y / 2 + px * Kit.large / 3.0), s, px, UI.TEXT if on else UI.DIM)
			if turns(i):
				text(r.position + Vector2(r.size.x - 54 * Kit.large, r.size.y / 2 + px * Kit.large / 3.0), "<  >", px, UI.GREEN if on else UI.DIM)
		if rows[at_].size() > 3:
			var about: String = rows[at_][3].call() if rows[at_][3] is Callable else rows[at_][3]
			var under := row_rect(rows.size() - 1).end.y
			if about == "": return
			if left:
				var words := Rect2(90, under + 10, row_rect(0).size.x, 106 if Settings.large else 78)
				draw_rect(words, Color(0.05, 0.05, 0.06, 0.8))
				draw_multiline_string(Kit.ui, words.position + Vector2(18, 25 * Kit.large), about, HORIZONTAL_ALIGNMENT_LEFT, words.size.x - 30, 21 if Settings.large else 19, 3, UI.TEXT)
			else: middle(Vector2(size.x / 2, under + 32), about, 21, UI.DIM)


# ================================================================ the bag
# ================================================================ the board
class Board extends Mini:
	## Pin two clues together. If they belong, he has a thought.
	var at_ := 0
	var first := -1
	var said := "Pick two things that go together."
	var glow_ := 0.0
	var _at := 0 # which one what he said was about
	static var _missed := 0 # pairs that were wrong, while the story's waiting for the right one
	const NUDGE := "The Tupperware had letters on it. So did my file."
	const NOPE := ["No. That's crazy. And I know crazy.", "I pinned it. I stared at it. I unpinned it.", "Those two have never met.", "Even the forum wouldn't buy that.", "My string is wasted on this.", "No. They'd have nothing to TALK about.", "It looked so good from across the room.", "That's two facts. They're good facts. They're just not a couple.", "I tried it with my eyes half shut. Still no.", "If that's connected, then so's everything. ...No. One thing at a time.", "I've taken it down. I've apologized to the thumbtack."]

	func auto() -> void:
		end()

	func spot(i: int) -> Rect2:
		var jig := Vector2(sin(i * 7.7) * 9, cos(i * 5.3) * 8)
		return Rect2(area.position + Vector2(34 + (i % 5) * 164, 66 + (i / 5) * 126) + jig, Vector2(148, 108))

	func _input(e: InputEvent) -> void:
		if ended:
			return
		var n := maxi(1, G.clues.size())
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_left"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_down"): at_ = mini(at_ + 5, n - 1)
		elif e.is_action_pressed("g_up"): at_ = maxi(at_ - 5, 0)
		elif e.is_action_pressed("g_use") and not G.clues.is_empty():
			get_viewport().set_input_as_handled()
			choose(at_)
		elif e is InputEventMouseMotion:
			for i in G.clues.size():
				if spot(i).has_point(mouse_at(e)): at_ = i
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in G.clues.size():
				if spot(i).has_point(mouse_at(e)):
					at_ = i
					choose(i)
					break
		elif e.is_action_pressed("g_next") or e.is_action_pressed("g_prev"):
			get_viewport().set_input_as_handled()
			flip = true
			leaf = 1 if e.is_action_pressed("g_next") else -1
			end()
		elif e.is_action_pressed("g_back") or e.is_action_pressed("g_board"):
			get_viewport().set_input_as_handled()
			if first >= 0:
				first = -1
			else:
				end()

	## The story can't go on until he's pinned the two that say B.P.
	func stuck() -> bool: return Game.me.story.now.get("id", "") == "board" and "bp" not in G.thoughts

	func choose(i: int) -> void:
		if first < 0:
			first = i
			said = "\"%s\" and..." % G.CLUES[G.clues[i]][0]
			Sound.play("tick")
			return
		if first == i:
			first = -1
			return
		var a: String = G.clues[first]
		var b: String = G.clues[i]
		first = -1
		for th: Array in G.THOUGHTS:
			if a in th and b in th.slice(0, 2) and a in th.slice(0, 2):
				if th[2] in G.thoughts:
					said = "Already strung. Good string, too."
					return
				G.thoughts.append(th[2])
				G.cred += 5
				said = th[3]
				glow_ = 1.0
				Sound.play("clue")
				return
		said = FirstGames.wrong_pair(a, b)
		if said == "": said = Fresh.of(NOPE)
		if stuck(): _missed += 1
		Sound.play("bonk", -8.0)

	func step(dt: float) -> void:
		glow_ = maxf(0.0, glow_ - dt * 0.6)
		if at_ != _at: # he's gone on to look at another
			_at = at_
			said = ""

	func _draw() -> void:
		frame("THE BOARD", "")
		text(area.position + Vector2(168, 39), "Thoughts: %d of %d" % [G.thoughts.size(), G.THOUGHTS.size()], 20, UI.DIM)
		if stuck() and _missed >= 3: text(area.position + Vector2(348, 39), NUDGE, 20, UI.AMBER)
		folder("Close" if first < 0 else "Never mind")
		draw_rect(Rect2(area.position + Vector2(16, 54), Vector2(848, 388)), Color("8a6338").lerp(Color("c8a068"), glow_ * 0.5))
		for i in 60:
			draw_circle(area.position + Vector2(20 + fmod(i * 137.5, 838), 58 + fmod(i * 71.3, 380)), 2, Color(0, 0, 0, 0.12))
		for i in G.clues.size():
			var r := spot(i)
			draw_rect(Rect2(r.position + Vector2(4, 5), r.size), Color(0, 0, 0, 0.3))
			draw_rect(r, Color("efe8d2") if i % 3 else Color("dbe6ea"))
			if stuck() and _missed >= 6 and G.clues[i] in ["tupperware", "file"]: draw_rect(r.grow(5), Color(UI.AMBER, 0.75 + 0.25 * sin(t * 4.0)), false, 4)
			if i == at_ or i == first:
				draw_rect(r.grow(2), UI.GREEN if i == at_ else Color("d8322a"), false, 4)
			var c: Array = G.CLUES[G.clues[i]]
			draw_multiline_string(Kit.bold, r.position + Vector2(6, 34), c[0], HORIZONTAL_ALIGNMENT_CENTER, 136, 18, 4, Color("2a2420"))
		for th: Array in G.THOUGHTS:
			if th[2] in G.thoughts:
				var p := spot(G.clues.find(th[0]))
				var q := spot(G.clues.find(th[1]))
				var a := p.position + Vector2(74, 6)
				var b := q.position + Vector2(74, 6)
				draw_line(a + Vector2(2, 3), b + Vector2(2, 3), Color(0, 0, 0, 0.35), 4)
				draw_line(a, b, Color("d8322a"), 4)
		for i in G.clues.size():
			draw_circle(spot(i).position + Vector2(74, 6), 7, Color("c83028"))
			draw_circle(spot(i).position + Vector2(72, 4), 2.5, Color("ff9a8a"))
		if at_ < G.clues.size(): plate(spot(at_).position + Vector2(-2, 76), "%s %s" % [Controls.key("use"), "Pick this" if first < 0 else "Put it back" if first == at_ else "And this"])
		if G.clues.is_empty():
			middle(area.get_center(), "Nothing yet. The string is ready.", 26, Color("2a2420"), Kit.hand)
		var more := said
		if at_ < G.clues.size() and (said == "" or said.begins_with("Pick")): more = G.CLUES[G.clues[at_]][1]
		draw_multiline_string(Kit.hand, area.position + Vector2(28, 468), more, HORIZONTAL_ALIGNMENT_CENTER, 824, 22, 2, UI.TEXT)


# ================================================================ the computer
## What rolls, on a page that does. It's drawn where the page itself would, and only shows through the window.
class Sheet extends Control:
	var page: Computer

	func _draw() -> void:
		page.on_sheet(self)

	func text(at: Vector2, s: String, px: int, c: Color) -> void:
		draw_string(Kit.pc, at, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, c)

	func middle(at: Vector2, s: String, px: int, c: Color) -> void:
		text(at - Vector2(Kit.pc.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x / 2, 0), s, px, c)

	func bevel(r: Rect2, c: Color) -> void:
		draw_rect(r, c)
		draw_polyline([Vector2(r.position.x, r.end.y), r.position, Vector2(r.end.x, r.position.y)], c.lightened(0.6), 2)
		draw_polyline([Vector2(r.position.x, r.end.y), r.end, Vector2(r.end.x, r.position.y)], c.darkened(0.5), 2)


class Computer extends Mini:
	## Portholes 98. `apps` is a list of [name, items], and each item is {title, from, text, act}.
	var app := 0
	var row := 0
	var open := false
	var scroll := 0.0 # how far down the page he's asked to be
	var seen := 0.0 # and how far down it is: it rolls there, so he can keep his place
	var deep := 0.0 # as far as this page goes
	var sheet: Sheet
	var boot := 0.0
	var did := ""
	var pick := 0
	var top := 0
	var rows := {} # where he was in each of the lists
	var since := 0.0 # when he opened this one
	var art: Texture2D # a picture of what's for sale
	var art_of := ""
	var glass: Porthole.Glass
	var front: Porthole.Front # what there is before a page and after it, on Norb's own
	var parts: Array = [] # what he's got open, in pieces: [who said it, their words in lines, how tall it is]
	var parts_of := ""
	var shown := {} # small pictures of what's in a list, kept while they're wanted
	const TALL := 84.5 # a row of a list
	const MANY := 6 # and how many there's room for

	func auto() -> void:
		for a: Array in o.apps:
			for it: Dictionary in a[1]:
				if it.has("act") and did == "":
					did = it.act
		end()

	func items() -> Array:
		return o.apps[app][1]

	func _ready() -> void:
		var hole := Control.new() # what's rolled off the page goes behind the window
		hole.clip_contents = true
		hole.mouse_filter = MOUSE_FILTER_IGNORE
		hole.hide()
		sheet = Sheet.new()
		sheet.page = self
		sheet.mouse_filter = MOUSE_FILTER_IGNORE
		hole.add_child(sheet)
		add_child(hole)
		if at_home():
			add_child(Porthole.Room.new())
			if not robot:
				front = Porthole.Front.new(self)
				add_child(front)
		glass = Porthole.Glass.new()
		add_child(glass)
		super()

	## Norb's own, on his own desk, and not somebody else's.
	func at_home() -> bool: return false

	## Something's on it instead of a page: the start-up, the desktop, or tenders.
	func covered() -> bool: return front != null and front.mode != ""

	## It's done starting up.
	func started() -> void: pass

	## How much is new in that one.
	func waiting(_i: int) -> int: return 0

	func mouse_at(e: InputEvent) -> Vector2: return Porthole.bent(super(e), screen())

	func _process(dt: float) -> void:
		super(dt)
		glass.over(screen())
		var r := window() if t >= 0.5 and not covered() else Rect2()
		if r.has_area() and not robot:
			var by := Input.get_axis("g_near", "g_farther") # the stick he reads the files with
			if absf(by) > 0.2: roll(by * dt * 560.0)
		seen = lerpf(scroll, seen, exp(-dt * 13.0)) if absf(scroll - seen) > 0.5 else scroll
		var hole: Control = sheet.get_parent()
		hole.visible = r.has_area()
		hole.position = r.position
		hole.size = r.size
		sheet.position = -r.position
		sheet.size = size
		sheet.queue_redraw()

	func _fit() -> void: area = screen()

	## The part of the screen that rolls, if any of it does.
	func window() -> Rect2:
		if not open or row >= items().size(): return Rect2()
		var s := screen()
		var end_ := choice(0).position.y - 8.0 if answering() else s.end.y - 46.0
		return Rect2(s.position.x + 14, s.position.y + 172, s.size.x - 28, end_ - s.position.y - 172)

	func roll(by: float) -> void:
		scroll = clampf(scroll + by, 0.0, deep)

	## Straight there: it's another page.
	func turn_to(at: float) -> void:
		scroll = at
		seen = at

	## A push of the stick, or one of the many that holding it makes.
	static func far(e: InputEvent) -> float:
		return 48.0 if e is InputEventAction else 90.0

	func _fits(h: float) -> void:
		deep = roundf(maxf(0.0, h - window().size.y))
		scroll = clampf(scroll, 0.0, deep)
		seen = clampf(seen, 0.0, deep)

	## How far down he is, along the side.
	func _side(c: CanvasItem, r: Rect2) -> void:
		if deep <= 0.0: return
		var k := r.size.y / (deep + r.size.y)
		c.draw_rect(Rect2(r.end.x - 12, r.position.y, 12, r.size.y), Color(0, 0, 0, 0.15))
		c.bevel(Rect2(r.end.x - 12, r.position.y + seen * k, 12, r.size.y * k), Color("bcb8ac"))

	func on_sheet(c: Sheet) -> void:
		if not open or row >= items().size(): return
		var it: Dictionary = items()[row]
		var r := window()
		_split(it, _wide(it, r.size.x))
		var h := 28.0
		for q: Array in parts: h += q[2]
		_fits(h)
		var y := r.position.y + 12 - seen
		for q: Array in parts:
			var x := r.position.x + 22
			var at := y
			if q[0] != "": # somebody's had something to say about it
				var box := Rect2(x + 62, y, parts[0][3] - 62, q[2] - 14)
				if y < r.end.y and box.end.y > r.position.y:
					c.draw_rect(box, Color("efe9d8"))
					c.draw_rect(Rect2(box.position, Vector2(4, box.size.y)), Color("8ab0d0"))
					_poster(Vector2(x, y + 2), 48.0, q[0], c)
					c.text(Vector2(x + 78, y + 27), q[0], 26, Color("1a5a8a"))
				x += 78
				at += 32
			for i in q[1].get_line_count():
				if at > r.position.y - 50 and at < r.end.y: q[1].draw_line(c.get_canvas_item(), Vector2(x, at), i, Color("1e1c18"))
				at += q[1].get_line_size(i).y
			y += q[2]
		_side(c, r)

	## What it says, a piece at a time, with what everybody's said back set apart from it.
	func _split(it: Dictionary, wide: float) -> void:
		var words := _words(it)
		var of := "%s %d %s" % [words, int(wide), Settings.large]
		if of == parts_of: return
		parts_of = of
		parts = []
		for q: String in words.split("\n\n"):
			var who := q.substr(2).get_slice(": ", 0) if q.begins_with("> ") and ": " in q else ""
			var l := TextParagraph.new()
			l.width = wide - (90 if who != "" else 0)
			l.add_string(q if who == "" else q.substr(4 + who.length()), Kit.pc, 30)
			parts.append([who, l, l.get_size().y + (56.0 if who != "" else 20.0), wide])

	func _words(it: Dictionary) -> String:
		var mine := int(G.looked.get("re_" + it.title, 0))
		if not it.has("re") or mine == 0: return it.text
		return it.text + "\n\n> TruthHound_88: %s\n\n> %s" % [it.re[mine - 1][0].trim_prefix("\"").trim_suffix("\""), it.re[mine - 1][1].replace("\n\n", "\n").replace("\n", "\n\n> ")]

	func _shots(it: Dictionary) -> Array:
		return it.get("photos", []).filter(func(id: String) -> bool: return Photos.tex(id) != null)

	func _wide(it: Dictionary, w: float) -> float: # beside whatever pictures there are
		var n := _shots(it).size()
		return w - 40 - (344 if it.has("art") else 0) - (0 if n == 0 else 340 if n == 1 else 190)

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5:
			return
		var n := items().size()
		if e.is_action_pressed("g_down"):
			if not open: row = mini(row + 1, maxi(0, n - 1))
			elif answering() and scroll >= deep: pick = mini(pick + 1, items()[row].re.size() - 1)
			else: roll(far(e))
			Sound.play("key", -12.0)
		elif e.is_action_pressed("g_up"):
			if not open: row = maxi(row - 1, 0)
			elif answering() and pick > 0: pick -= 1
			else: roll(-far(e))
			Sound.play("key", -12.0)
		elif e.is_action_pressed("g_next") or (e.is_action_pressed("g_right") and not open): go_to(app + 1)
		elif e.is_action_pressed("g_prev") or (e.is_action_pressed("g_left") and not open): go_to(app - 1)
		elif e.is_action_pressed("g_use"):
			get_viewport().set_input_as_handled()
			use()
		elif e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			back()
		elif e is InputEventMouseMotion: # what the pointer's over is what he's on
			if answering():
				for i in items()[row].re.size():
					if choice(i).has_point(mouse_at(e)): pick = i
			elif not open:
				for i in n:
					if on_page(i) and line(i).has_point(mouse_at(e)):
						row = i
						break
		elif e is InputEventMouseButton and e.pressed:
			if e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				if open: roll(70)
				else: row = mini(row + 1, maxi(0, n - 1))
			elif e.button_index == MOUSE_BUTTON_WHEEL_UP:
				if open: roll(-70)
				else: row = maxi(row - 1, 0)
			elif e.button_index == MOUSE_BUTTON_LEFT:
				for i in o.apps.size():
					if tab(i).has_point(mouse_at(e)):
						go_to(i)
						return
				if shut().has_point(mouse_at(e)):
					back()
				elif answering():
					for i in items()[row].re.size():
						if choice(i).has_point(mouse_at(e)):
							pick = i
							use()
							break
				elif open:
					use()
				else:
					for i in n:
						if on_page(i) and line(i).has_point(mouse_at(e)):
							row = i
							use()
							break

	func go_to(i: int) -> void:
		rows[app] = row
		app = posmod(i, o.apps.size())
		row = clampi(int(rows.get(app, 0)), 0, maxi(0, items().size() - 1))
		open = false
		Sound.play("key", -8.0)

	func called(i: int) -> String:
		return o.apps[i][0]

	func use() -> void:
		if open and t - since < 0.5 and (answering() or items()[row].has("act")): return # a quick second press isn't an answer: he hasn't read it
		if not open and items().is_empty(): return
		Sound.play("key", -4.0)
		if not open:
			open = true
			since = t
			turn_to(0.0)
			pick = 0
			G.looked["pc_" + items()[row].title] = true
		elif answering():
			G.looked["re_" + items()[row].title] = pick + 1
			if Forum.on(): Forum.box()["nods"] = Forum.nods() + 1
			scroll = 9999
		elif items()[row].has("act"):
			did = items()[row].act
			end()
		else:
			open = false

	func back() -> void:
		Sound.play("key", -4.0)
		if open: open = false
		else: end()

	func screen() -> Rect2:
		return Rect2(size / 2 - Vector2(520, 330), Vector2(1040, 640))

	func tab(i: int) -> Rect2:
		return Rect2(screen().position + Vector2(16 + i * 190, 48), Vector2(182, 38))

	func shut() -> Rect2:
		return Rect2(Vector2(screen().end.x - 38, screen().position.y + 8), Vector2(28, 26))

	func line(i: int) -> Rect2:
		return Rect2(screen().position + Vector2(14, 90 + (i - first()) * TALL), Vector2(998, TALL - 1.0))

	## The list slides, so that the one he's on is always there to see.
	func first() -> int:
		top = clampi(clampi(top, row - MANY + 1, row), 0, maxi(0, items().size() - MANY))
		return top

	func on_page(i: int) -> bool:
		return i >= first() and i < first() + MANY

	## Who it's from: their picture, or the first letter of their name, for everybody who hasn't worked out how.
	func _poster(at: Vector2, big: float, from: String, c: CanvasItem = self) -> void:
		var r := Rect2(at, Vector2(big, big))
		var me := Art.avatar(from)
		if from.to_lower().begins_with("mom"):
			if not shown.has("mom"): shown["mom"] = Art.face("Mom", {})
			me = shown["mom"]
		c.draw_rect(r.grow(2), Color("6a665a"))
		if me: c.draw_texture_rect(me, r, false)
		else:
			var l := from.lstrip("\"$([ ").left(1).to_upper()
			var px := int(big * 0.7)
			c.draw_rect(r, Color.from_hsv(fmod(absi(from.get_slice(",", 0).hash()) * 0.013, 1.0), 0.35, 0.62))
			c.draw_string(Kit.pc, at + Vector2((big - Kit.pc.get_string_size(l, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x) / 2, big * 0.72), l, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color("f4f0e4"))

	## The same, beside something in a list: what's for sale is seen there itself, or its price is.
	func _beside(at: Vector2, big: float, it: Dictionary) -> void:
		if it.has("art"):
			if not shown.has(it.art): shown[it.art] = Art.pic(it.art)
			var pic: Texture2D = shown[it.art]
			var side := minf(pic.get_width(), pic.get_height() * 0.5)
			draw_rect(Rect2(at, Vector2(big, big)).grow(2), Color("6a665a"))
			draw_texture_rect_region(pic, Rect2(at, Vector2(big, big)), Rect2((pic.get_width() - side) / 2, pic.get_height() * 0.2, side, side))
		elif it.from.begins_with("$"):
			draw_rect(Rect2(at, Vector2(big, big)).grow(2), Color("6a665a"))
			draw_rect(Rect2(at, Vector2(big, big)), Color("f0d890"))
			middle(at + Vector2(big / 2, big * 0.78), "$", int(big * 0.8), Color("7a5a1a"), Kit.pc)
		else: _poster(at, big, it.from)

	func bevel(r: Rect2, c: Color, up := true) -> void:
		draw_rect(r, c)
		var a := c.lightened(0.6) if up else c.darkened(0.5)
		var b := c.darkened(0.5) if up else c.lightened(0.6)
		draw_line(r.position, Vector2(r.end.x, r.position.y), a, 2)
		draw_line(r.position, Vector2(r.position.x, r.end.y), a, 2)
		draw_line(Vector2(r.position.x, r.end.y), r.end, b, 2)
		draw_line(Vector2(r.end.x, r.position.y), r.end, b, 2)

	## Somebody else's stands in the dark.
	func _around(s: Rect2) -> void:
		if at_home(): return
		draw_rect(Rect2(Vector2.ZERO, size), Color("0a0a0c"))
		draw_rect(s.grow(34), Color("a39c86"))
		draw_rect(s.grow(12), Color("3a372e"))

	## All of it, desk and all, is a bit nearer with large text.
	func _nearer() -> void:
		pivot_offset = size / 2
		scale = Vector2.ONE * (minf(size.x / 1114.0, size.y / 712.0) if Settings.large else 1.0)

	func _draw() -> void:
		_nearer()
		var s := screen()
		_around(s)
		if covered(): return
		if t < 0.5 and front == null:
			draw_rect(s, Color("04140c"))
			text(s.position + Vector2(30, 60), "PORTHOLES 98  640K OK", 30, UI.GREEN, Kit.pc)
			return
		var grey := Color("bcb8ac")
		draw_rect(s, Color("2f6f74"))
		bevel(Rect2(s.position + Vector2(4, 4), s.size - Vector2(8, 8)), grey)
		draw_rect(Rect2(s.position + Vector2(8, 8), Vector2(s.size.x - 16, 28)), Color("23306e"))
		text(s.position + Vector2(18, 30), called(app) + " - Interweb Navigator", 26, Color.WHITE, Kit.pc)
		bevel(shut(), grey)
		middle(shut().get_center() + Vector2(0, 8), "x", 26, Color.BLACK, Kit.pc)
		for i in o.apps.size():
			bevel(tab(i), grey.lightened(0.25) if i == app else grey.darkened(0.08), i == app)
			middle(tab(i).get_center() + Vector2(0, 8), called(i), 26, Color("1a1a22"), Kit.pc)
		body(Rect2(s.position + Vector2(14, 90), s.size - Vector2(28, 132)))
		var act: bool = open and row < items().size() and items()[row].has("act")
		text(Vector2(s.position.x + 20, s.end.y - 13), foot(), 24, Color("1a1a22") if not act else Color("a02020"), Kit.pc)

	func foot() -> String:
		var more := "There's more   " if open and scroll < deep - 1.0 else ""
		if answering(): return more + "%s replies   %s goes back" % [Controls.key("use"), Controls.key("back")]
		if not open: return "%s   %s opens   %s %s" % [tabs_are(), Controls.key("use"), Controls.key("back"), "goes back" if at_home() else "leaves"]
		var it: Dictionary = items()[row]
		return more + ("%s: %s   %s goes back" % [Controls.key("use"), it.get("do", "SEND"), Controls.key("back")] if it.has("act") else "%s goes back" % Controls.key("back"))

	func tabs_are() -> String:
		return "%s and %s switch tabs" % [Controls.key("prev"), Controls.key("next")]

	## He's got a thread open, and he hasn't had his say yet.
	func answering() -> bool:
		return open and row < items().size() and items()[row].has("re") and int(G.looked.get("re_" + items()[row].title, 0)) == 0

	func choice(i: int) -> Rect2:
		var n: int = items()[row].re.size()
		return Rect2(screen().position + Vector2(24, 594 - (n - i) * 48), Vector2(992, 44))

	func body(page: Rect2) -> void:
		draw_rect(page, Color("fbf8ee"))
		var it: Dictionary = items()[row] if row < items().size() else {}
		if not open:
			for i in items().size():
				if on_page(i): _row(line(i), items()[i], i == row)
			if items().size() > MANY: # where in the list he is
				var bar := Rect2(page.end.x - 12, page.position.y, 12, page.size.y)
				draw_rect(bar, Color("dcd6c4"))
				bevel(Rect2(bar.position + Vector2(0, bar.size.y * first() / items().size()), Vector2(12, bar.size.y * MANY / items().size())), Color("bcb8ac"))
		else:
			draw_rect(Rect2(page.position, Vector2(page.size.x, 78)), Color("e2e8f8"))
			_beside(page.position + Vector2(16, 10), 58.0, it)
			text(page.position + Vector2(92, 40), it.title, fit(Kit.pc, it.title, 35, page.size.x - 110), Color("16183a"), Kit.pc)
			text(page.position + Vector2(92, 68), it.from, 25, Color("5a564a"), Kit.pc)
			if it.has("art"):
				if art_of != it.art:
					art_of = it.art
					art = Art.pic(art_of)
				var at_ := Rect2(Vector2(page.end.x - 336, page.position.y + 92), Vector2(316, 316.0 * art.get_height() / art.get_width()))
				draw_rect(at_.grow(4), Color("8a867a"))
				draw_texture_rect(art, at_, false)
			var shots := _shots(it)
			for i in shots.size():
				if shots.size() == 1: Photos.card(self, Vector2(page.end.x - 176, page.position.y + 232), 270.0, shots[i], 0.02)
				else: Photos.card(self, Vector2(page.end.x - 108, page.position.y + 152 + i * 126), 138.0, shots[i], [0.03, -0.04, 0.02][i % 3])
			if answering():
				for i in it.re.size():
					_say(choice(i), it.re[i][0], i == pick)

	## One of a list: who it's from, what it's called, and a red dot till he's read it.
	func _row(r: Rect2, q: Dictionary, on: bool) -> void:
		var fresh: bool = not G.looked.has("pc_" + q.title)
		if on: draw_rect(r, Color("23306e"))
		else: draw_rect(Rect2(r.position + Vector2(18, r.size.y - 1), Vector2(r.size.x - 36, 2)), Color("d4cfbe"))
		if fresh: draw_circle(r.position + Vector2(24, 42), 8, Color("ffd84a") if on else Color("c8322a"))
		_beside(r.position + Vector2(46, 12), 60.0, q)
		var ink := Color.WHITE if on else Color("a02020") if q.has("act") else Color("16183a") if fresh else Color("4a4a5a")
		text(r.position + Vector2(126, 39), q.title, fit(Kit.pc, q.title, 33, r.size.x - 140), ink, Kit.pc)
		text(r.position + Vector2(126, 69), q.from, 25, Color("c8d4f0") if on else Color("5a564a"), Kit.pc)

	## Something he could say.
	func _say(r: Rect2, words: String, on: bool) -> void:
		draw_rect(r, Color("23306e") if on else Color("e6dfcc"))
		text(r.position + Vector2(16, 31), words, fit(Kit.pc, words, 29, r.size.x - 70), Color.WHITE if on else Color("1e1c18"), Kit.pc)
		if on: text(r.position + Vector2(r.size.x - 40, 31), Controls.key("use"), 26, Color.WHITE, Kit.pc)

class_name ShJob
extends Mini
## What the stores' small jobs have in common: some customers, one after the other, and a row or a board of things to pick from.
## What came of it goes in o.out: pay, good (how many it was just right for) and done.

const OK := Color("9ad07a")
const NO := Color("ff9a8a")
var n := 0 # which customer
var at_ := 0
var wide := 4 # things in a row
var count := 0 # and how many of them
var said := ""
var fine := true # whether that was good news
var wait := 0.0 # till the next one


func many() -> int: return 4
func cheer() -> String: return "%d of %d went home happy."
func deal() -> void: pass
func choose() -> void: pass # the button
func other() -> void: pass # and the next one along
func back_() -> void: pass # and the one before
func box_(_i: int) -> Rect2: return Rect2()
func rolls() -> Array: return ["up", "down", "left", "right"]


func begin() -> void: deal()


func auto() -> void:
	o.out.merge({"pay": 6, "good": many() - 1, "done": many()}, true)
	end()


func step(dt: float) -> void:
	if ended or wait <= 0.0: return
	wait -= dt
	if wait > 0.0: return
	n += 1
	o.out.done = n
	if n >= many(): end(1.0 if o.out.pay > 0 else 0.0)
	else: deal()


## That one's served. How long it stays up depends on how much there is to read.
func served(pay: int, words: String, just_right: bool) -> void:
	o.out.pay += pay
	o.out.good += int(just_right)
	said = words
	fine = pay > 0
	Sound.play("win" if just_right else "item" if pay > 0 else "bonk", -6.0)
	wait = 1.8 + words.length() * 0.022


func _input(e: InputEvent) -> void:
	if ended or t < 0.2: return
	if e.is_action_pressed("g_back"):
		get_viewport().set_input_as_handled()
		end(0.0)
		return
	if wait > 0.0:
		if pressed(e) and wait > 0.1 and wait < 1.6 + said.length() * 0.022: # he's read it
			wait = 0.01
			get_viewport().set_input_as_handled()
		return
	var row := at_ / wide
	if e is InputEventMouseMotion:
		for i in count: if box_(i).has_point(mouse_at(e) - area.position): at_ = i
		return
	if e.is_action_pressed("g_left"): at_ = row * wide + posmod(at_ % wide - 1, mini(wide, count - row * wide))
	elif e.is_action_pressed("g_right"): at_ = row * wide + posmod(at_ % wide + 1, mini(wide, count - row * wide))
	elif e.is_action_pressed("g_up"): at_ = at_ - wide if at_ >= wide else at_
	elif e.is_action_pressed("g_down"): at_ = at_ + wide if at_ + wide < count else at_
	elif e.is_action_pressed("g_next") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_RIGHT: other()
	elif e.is_action_pressed("g_prev"): back_()
	elif e.is_action_pressed("g_use"): choose()
	elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		if box_(at_).has_point(mouse_at(e) - area.position): choose()
	else: return
	get_viewport().set_input_as_handled()


## Somebody's words, in a box as wide as it's given. Shrinks until they fit.
func words(r: Rect2, s: String, px: int, c: Color, f: Font = Kit.ui) -> void:
	var long := "" # a word on its own is never cut in two
	for q in s.split(" "): if q.length() > long.length(): long = q
	while px > 12 and (f.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px).y > r.size.y or f.get_string_size(long, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > r.size.x): px -= 1
	draw_multiline_string(f, area.position + r.position + Vector2(0, px), s, HORIZONTAL_ALIGNMENT_LEFT, r.size.x, px, -1, c)


## The store, behind it all. Dark, because there's a lot to read in front of it.
func room(which: String) -> void:
	var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 446))
	Looker.room(self, r, which)
	draw_rect(r, Color(0.05, 0.06, 0.07, 0.45))


func ring(r: Rect2) -> void: draw_rect(Rect2(area.position + r.position, r.size).grow(3), UI.GREEN, false, 4.0)


func till(at: Vector2) -> void:
	text(area.position + at, "Earned: $%d" % int(o.out.pay), 21, OK, Kit.bold)

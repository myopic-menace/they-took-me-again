class_name Said
extends Mini
## A page for the pause menu: what's been said lately.

static var lines: Array = [] # [who, words, their colour], oldest first


static func note(who: String, words: String, c: Color) -> void:
	lines.append([who, words, c])
	if lines.size() > 160: lines.pop_front()


var up := 0.0 # how far back he's scrolled
var tall := 0.0
var back := Callable()


const WINDOW := Vector2(832, 410)
const WIDTH := 662
var paper := Control.new()
var heights: Array[float] = []


func begin() -> void:
	back = o.back
	paper.clip_contents = true
	paper.mouse_filter = Control.MOUSE_FILTER_IGNORE
	paper.size = WINDOW
	paper.draw.connect(_entries)
	add_child(paper)
	# Conversation is paused. Measure once, including lines longer than the page.
	for l: Array in lines:
		var h := Kit.ui.get_multiline_string_size(l[1], HORIZONTAL_ALIGNMENT_LEFT, WIDTH, 22).y + 10
		heights.append(h)
		tall += h


func auto() -> void:
	pass


func _input(e: InputEvent) -> void:
	if ended or get_index() != get_parent().get_child_count() - 1:
		return
	if e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or e.is_action_pressed("g_use"):
		get_viewport().set_input_as_handled()
		Sound.play("pick", -10.0)
		ended = true
		back.call()
	elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		up += 60.0 if e.button_index == MOUSE_BUTTON_WHEEL_UP else -60.0


func step(dt: float) -> void:
	up -= (Controls.stick().y + Input.get_axis("g_near", "g_farther")) * dt * 620.0
	up = clampf(up, 0.0, maxf(0.0, tall - WINDOW.y))


func _draw() -> void:
	var hint := "%s Scroll     " % Controls.key("move") if tall > WINDOW.y else ""
	frame("WHAT WAS SAID", hint + "%s: close" % Controls.key("back"))
	paper.position = area.position + Vector2(24, 64)
	paper.queue_redraw()
	if heights.is_empty():
		middle(paper.position + WINDOW / 2, "Nothing yet. Enjoy it while it lasts.", 23, UI.DIM)
	elif tall > WINDOW.y:
		var rail := Rect2(paper.position + Vector2(WINDOW.x + 2, 0), Vector2(4, WINDOW.y))
		draw_rect(rail, Color(1, 1, 1, 0.06))
		var k := WINDOW.y / tall
		draw_rect(Rect2(rail.position + Vector2(0, WINDOW.y - (WINDOW.y + up) * k), Vector2(4, WINDOW.y * k)), UI.GREEN)


func _entries() -> void:
	var y := WINDOW.y + up
	for i in range(heights.size() - 1, -1, -1):
		var bottom := y
		y -= heights[i]
		if bottom <= 0: break
		if y >= WINDOW.y: continue
		var l: Array = lines[i]
		# Keep the name beside the first visible part of a long speech.
		if i == 0 or y < 40 or lines[i - 1][0] != l[0]:
			paper.draw_string(Kit.bold, Vector2(0, clampf(0, y, bottom - 34) + 20), l[0], HORIZONTAL_ALIGNMENT_LEFT, 150, 20, l[2])
		paper.draw_multiline_string(Kit.ui, Vector2(160, y + 20), l[1], HORIZONTAL_ALIGNMENT_LEFT, WIDTH, 22, -1, UI.TEXT)

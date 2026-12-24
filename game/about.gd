class_name About
extends Mini
## What it's made with.

const LINES := [["The Basement Files", "By Everett, at Myopic Menace. Version %s"], ["Made with the Godot Engine", "Free, and made by a great many people. godotengine.org"],
	["Lettering", "Barlow, VT323, Kalam, Bowlby One, Old Standard and UnifrakturCook, all under the SIL Open Font License"],
	["The licenses", "All of them are in LICENSES.txt, next to the game"], ["The hats", "His own"]]


func _init(options := {}) -> void:
	super(options)
	page_only = true


func auto() -> void: _close()


func _close() -> void:
	if o.has("back"): o.back.call()
	else: end()


func _input(e: InputEvent) -> void:
	if ended or t < 0.2 or get_index() != get_parent().get_child_count() - 1: return
	if e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or pressed(e):
		get_viewport().set_input_as_handled()
		_close()


func _draw() -> void:
	frame("ABOUT", "%s: close" % Controls.key("back"))
	for i in LINES.size():
		var y := area.position.y + 104 + i * 78
		text(Vector2(area.position.x + 34, y), LINES[i][0], 25, UI.TEXT, Kit.bold)
		text(Vector2(area.position.x + 34, y + 30), LINES[i][1] % Game.VERSION if "%s" in LINES[i][1] else LINES[i][1], 20, UI.DIM)

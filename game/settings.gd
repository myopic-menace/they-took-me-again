extends Node
## Choices the player makes about the game itself, kept between runs.
signal changed
const PATH := "user://settings.cfg"
var music := 0.6
var sound := 0.8
var voice := 0.9
var pixels := 2 # screen dots to one drawn dot, on an 800 line screen
var outlines := true
var easy := false # experiments and sneaking forgive more
var full := true
var decaf := 0 # the best Long Morning
var decaf_hard := 1
var title := 0 # which title painting is next
var claus := false # The Claus File is finished, and there is a hat in it


func _ready() -> void:
	var f := ConfigFile.new()
	if f.load(PATH) == OK:
		for k: String in ["music", "sound", "voice", "pixels", "outlines", "easy", "full", "claus", "decaf", "decaf_hard", "title"]:
			set(k, f.get_value("game", k, get(k)))
	apply()


func save() -> void:
	var f := ConfigFile.new()
	for k: String in ["music", "sound", "voice", "pixels", "outlines", "easy", "full", "claus", "decaf", "decaf_hard", "title"]:
		f.set_value("game", k, get(k))
	f.save(PATH)
	apply()


func apply() -> void:
	if DisplayServer.get_name() != "headless" and not OS.has_feature("editor") and not OS.get_cmdline_user_args().has("--window"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if full else DisplayServer.WINDOW_MODE_WINDOWED)
	changed.emit()

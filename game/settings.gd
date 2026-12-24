extends Node
## Choices the player makes about the game itself, kept between runs.
signal changed
const PATH := "user://settings.cfg"
const KEPT := ["music", "sound", "pixels", "outlines", "easy", "full", "claus", "decaf", "decaf_hard", "title", "speed", "reading", "run_on", "rumble", "near"]
var music := 0.6
var sound := 0.8
var pixels := 2 # screen dots to one drawn dot, on an 800 line screen
var outlines := true
var easy := false # experiments and sneaking forgive more
var full := true
var speed := 0 # pictures a second, at most. 0 is as many as it can. Fewer is kinder to a battery.
var reading := 1 # how fast people talk: 0 unhurried, 1 as they do, 2 quick, 3 all at once
var run_on := false # one press and he keeps running, till he stops
var rumble := true
var near := 1.0 # how much closer or farther than usual he likes to look
var decaf := 0 # the best Long Morning
var decaf_hard := 1
var title := 0 # which title painting is next
var claus := false # The Claus File is finished, and there is a hat in it


func _ready() -> void:
	var f := ConfigFile.new()
	if f.load(PATH) == OK:
		for k: String in KEPT:
			set(k, f.get_value("game", k, get(k)))
	apply()


func save() -> void:
	var f := ConfigFile.new()
	for k: String in KEPT:
		f.set_value("game", k, get(k))
	f.save(PATH)
	apply()


func apply() -> void:
	if DisplayServer.get_name() != "headless" and not OS.has_feature("editor") and not OS.get_cmdline_user_args().has("--window"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if full else DisplayServer.WINDOW_MODE_WINDOWED)
	pace(true)
	changed.emit()


## No more pictures than he asked for, and fewer still while he's looking at something else. Tests go as fast as they can.
func pace(looking: bool) -> void:
	if OS.get_cmdline_user_args().is_empty() and DisplayServer.get_name() != "headless":
		Engine.max_fps = speed if looking else 30


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT: pace(false)
	elif what == NOTIFICATION_APPLICATION_FOCUS_IN: pace(true)

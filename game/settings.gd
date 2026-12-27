extends Node
## Choices the player makes about the game itself, kept between runs.
signal changed
const PATH := "user://settings.cfg"
const KEPT := ["music", "sound", "pixels", "outlines", "level", "full", "claus", "decaf", "decaf_hard", "title", "speed", "reading", "run_on", "hints", "rumble", "jolts", "near", "endless", "buttons", "last_save", "cards", "moved_in", "sits", "party", "large", "arrow"]
var music := 0.6
var sound := 0.8
var pixels := 2 # screen dots to one drawn dot, on an 800 line screen
var outlines := true
## How hard the small games, the sneaking and anything with a clock are. He can change his mind at any time.
const LEVELS := [["Gentle", "Wide targets, slow clocks, sleepy guards."], ["Regular", "How it comes."], ["Tricky", "Smaller, faster, and they've had a coffee."], ["Extra spicy", "For people who read the comments."]]
var level := 1 # one of LEVELS
var easy: bool: # the gentlest
	get:
		asked = true
		return level == 0 or helping
var helping := false # extra help with the small game that's on, and only that one: see lend_hand() in game.gd. It isn't kept
var asked := false # the small game that's on is one that can be made easier
var full := true
var speed := 0 # pictures a second, at most. 0 is as many as it can. Fewer is kinder to a battery.
var reading := 1 # how fast people talk: 0 unhurried, 1 as they do, 2 quick, 3 all at once
var run_on := false # one press and he keeps running, till he stops
var large := false # the words, a third bigger, on pages that fill the screen. See Kit.grow_text
var hints := 0 # the buttons along the bottom: 0 while they're new, 1 always, 2 never. See hints.gd
var arrow := true # the green arrow, at the screen's edge or over the thing itself. See arrowed() in ui.gd
var rumble := true
var jolts := true # the picture shakes, and there are bright flashes
var buttons := {} # what he has moved, see controls.gd
var last_save := {} # which save of each game was played last, see saves.gd
var cards := {} # and what goes with each save: a name, the best score
var moved_in := false
var near := 1.0 # how much closer or farther than usual he likes to look
var endless := 0 # what he did in a mode that has gone (The Long Sit). It is only kept, never shown
var sits := {} # and that
var decaf := 0 # the best Long Morning
var decaf_hard := 1
var party := {} # Game Night: who played last time, and the house records
var lent := -1 # his own difficulty, while somebody else has a go at theirs: it's his that is kept
var title := 0 # which title painting is next
var claus := false # The Claus File is finished, and there is a hat in it


func _ready() -> void:
	var f := ConfigFile.new()
	var from := Disk.find(PATH, _whole)
	if from == "" and FileAccess.file_exists(PATH): from = PATH # from before there was an end to look for, or whatever can be read of it
	if from != "":
		f.load(from)
		for k: String in KEPT:
			var v: Variant = f.get_value("game", k, get(k))
			if typeof(v) == typeof(get(k)) or (v is float and get(k) is int) or (v is int and get(k) is float): set(k, v)
		if not f.has_section_key("game", "level") and f.get_value("game", "easy", false): level = 0 # it used to be on or off
	level = clampi(level, 0, LEVELS.size() - 1)
	apply()


## Everything on this page as it came. His buttons have their own page, and what he's won isn't a setting.
func fresh() -> void:
	music = 0.6
	sound = 0.8
	pixels = 2
	outlines = true
	speed = 0
	reading = 1
	run_on = false
	large = false
	hints = 0
	arrow = true
	rumble = true
	jolts = true
	level = 1
	full = true
	near = 1.0
	save()


## A number that depends on how hard he likes it: what it is on Gentle, and on Regular. Tricky goes half as far again the
## other way, and Extra spicy all the way. So by(1.5, 1.0) is 1.5, 1, 0.82 or 0.67, and by(0.75, 1.0) is 0.75, 1, 1.15 or 1.33.
## With extra help it's Gentle, or half as far again for somebody who's on Gentle already.
func by(gentle: float, regular: float) -> float:
	asked = true
	if helping: return gentle if level > 0 or gentle == 0.0 or regular == 0.0 else gentle * pow(gentle / regular, 0.5)
	if level == 0: return gentle
	if level == 1 or gentle == 0.0 or regular == 0.0: return regular
	return regular * pow(regular / gentle, 0.5 if level == 2 else 1.0)


## The last thing in the file is there, so all of it is.
func _whole(path: String) -> bool:
	var f := ConfigFile.new()
	return f.load(path) == OK and f.get_value("end", "whole", false)


func save() -> void:
	var f := ConfigFile.new()
	for k: String in KEPT:
		f.set_value("game", k, lent if k == "level" and lent >= 0 else get(k))
	f.set_value("end", "whole", true)
	Disk.write(PATH, f.encode_to_text(), _whole)
	apply()


func apply() -> void:
	Kit.grow_text(large)
	if DisplayServer.get_name() != "headless" and not OS.has_feature("editor") and not OS.get_cmdline_user_args().has("--window") and full != (DisplayServer.window_get_mode() in [DisplayServer.WINDOW_MODE_FULLSCREEN, DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN]): # and a window he's made as big as the screen stays that way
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

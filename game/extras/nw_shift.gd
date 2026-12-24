class_name NwShift
extends RefCounted
## One night's work. Each job is a file of its own that says what happens. (nights.gd)

var g: Game
var s: Story
var again := false # he's worked this one before
var twist := "" # what's different tonight. Never the first time (Nights.TWISTS)
var fast := false # the robot's working it
var slips := 0
var done := 0.0 # how far through the night he is, 0 to 1
var hand := "" # what he's carrying


func say(lines: Array) -> void:
	await Workshop.say(s, lines)


func choose(options: Array) -> int:
	return await Workshop.choose(s, options)


func by(gentle: float, regular: float) -> float:
	return Settings.by(gentle, regular)


func slip(why: String) -> void:
	slips += 1
	Sound.play("bad")
	if why != "": g.ui.toast("That's going on my RECORD", why, Color("ff8a6a"))


func hours(k: float) -> void:
	done = clampf(k, 0.0, 1.0)
	g.set_hour(0.2 + done * 5.4)


## He's clocked in.
func began() -> void:
	pass


## Every frame that nobody's talking.
func every(_dt: float) -> void:
	pass


## He used something. True if that was part of the job.
func used(_id: String) -> bool:
	return false


## What it says on the button.
func word(_id: String) -> String:
	return ""


## Whether this is the thing to go to.
func next(_id: String) -> bool:
	return false


## Something caught him.
func nabbed() -> void:
	pass


## He walked out.
func tidy() -> void:
	pass


## What a robot would do next.
func mime() -> void:
	pass

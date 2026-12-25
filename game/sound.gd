extends Node
## Sounds and tunes. Silent when there is no screen, because running faster than life breaks the mixer.

var quiet := false
var _shots: Array[AudioStreamPlayer] = []
var _next := 0
var _tune: AudioStreamPlayer
var _old: AudioStreamPlayer
var _playing := ""
## The tunes of everyday places. Now and then they stop for a bit, so that the town can be heard, and when he's
## been somewhere else they carry on from where they were.
const EVERYDAY := ["basement", "town", "night", "farm", "mall", "lake", "hill", "moon", "homeworld", "under", "ohio", "fair", "lanes", "cozy"]
var _stay := 180.0 # seconds of the tune still to come before it takes a rest
var _rest := 0.0 # and of the rest
var _was_at := {} # how far each of them had got
var _hiss: AudioStreamPlayer
var _hiss_to := 0.0
var _have := {}
var _air: AudioStreamPlayer # what a place sounds like when nobody's talking
var _airs := ""
var _air_to := 0.0
## What can be felt in a controller: how much of the light motor, of the heavy one, and for how long.
const FELT := {"boom": [0.4, 0.9, 0.5], "thunder": [0.1, 0.45, 0.7], "caught": [0.5, 0.7, 0.4], "abduct": [0.35, 0.5, 1.4], "bonk": [0.5, 0.25, 0.14], "slam": [0.3, 0.6, 0.2], "win": [0.35, 0.0, 0.18], "thud": [0.0, 0.4, 0.12], "camera": [0.3, 0.0, 0.07], "honk": [0.35, 0.1, 0.2]}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	quiet = DisplayServer.get_name() == "headless"
	for i in 14:
		_shots.append(_player())
	_tune = _player()
	_old = _player()
	_hiss = _player()
	_air = _player()


func _player() -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	add_child(p)
	return p


func _stream(path: String, loop := false) -> AudioStream:
	if not _have.has(path):
		_have[path] = load(path) if ResourceLoader.exists(path) else null
		if loop and _have[path]:
			_have[path].loop = true
	return _have[path]


static func _db(k: float) -> float:
	return linear_to_db(maxf(k * k, 0.00001))


var bad := 0 # how many times something has gone wrong, by the sound of it
var nice := 0 # and right
var last := -9 # the frame something was last heard in


func play(n: String, db := 0.0, pitch := 1.0) -> void:
	last = Engine.get_process_frames()
	if n == "bonk" or n == "bad": bad += 1
	elif n in ["win", "good", "clue"]: nice += 1
	if Controls.pad and Settings.rumble and not quiet and FELT.has(n) and db > -14.0:
		for j in Input.get_connected_joypads():
			Input.start_joy_vibration(j, FELT[n][0], FELT[n][1], FELT[n][2])
	if quiet or Settings.sound <= 0.0:
		return
	var s := _stream("res://sounds/%s.ogg" % n)
	if s == null:
		return
	var p := _shots[_next]
	_next = (_next + 1) % _shots.size()
	p.stream = s
	p.volume_db = db - 5.0 + _db(Settings.sound)
	p.pitch_scale = pitch
	p.play()


func music(n: String) -> void:
	if quiet or n == _playing:
		return
	if _playing in EVERYDAY and _tune.playing:
		_was_at[_playing] = _tune.get_playback_position()
	_playing = n
	_rest = 0.0
	_stay = maxf(_stay, 60.0)
	var t := _old
	_old = _tune
	_tune = t
	_tune.stop()
	if n != "":
		_tune.stream = _stream("res://music/%s.ogg" % n, true)
		_tune.volume_db = -50.0
		_tune.play(_was_at.get(n, 0.0) if n in EVERYDAY else 0.0)


## The background: birds, crickets, a refrigerator. Quiet enough to miss, and he'd miss it.
func air(n: String, level := 1.0) -> void:
	_air_to = level if n == _airs else 0.0
	if quiet or n == _airs or _air.playing and _air.volume_db > -55.0:
		return
	_airs = n
	_air.stop()
	if n != "":
		_air.stream = _stream("res://sounds/%s.ogg" % n, true)
		_air.volume_db = -60.0
		_air.play()


func static_noise(level: float) -> void:
	_hiss_to = level
	if level > 0.0 and not _hiss.playing and not quiet:
		_hiss.stream = _stream("res://sounds/static.ogg", true)
		_hiss.volume_db = -60.0
		_hiss.play()


func _process(dt: float) -> void:
	if quiet:
		return
	var want := _db(Settings.music) - 9.0 - (8.0 if _hiss_to > 0.0 else 0.0)
	_take_turns(dt)
	if _tune.playing and _rest > 0.0:
		_tune.volume_db = move_toward(_tune.volume_db, -60.0, dt * 7.0)
		if _tune.volume_db < -55.0:
			_tune.stop()
	elif _tune.playing:
		_tune.volume_db = move_toward(_tune.volume_db, want, dt * (30.0 if _tune.volume_db > -30.0 else 90.0))
	if _old.playing:
		_old.volume_db = move_toward(_old.volume_db, -60.0, dt * 34.0)
		if _old.volume_db < -48.0:
			_old.stop()
	if _air.playing:
		_air.volume_db = move_toward(_air.volume_db, maxf(-60.0, _db(maxf(_air_to, 0.001) * Settings.sound) - (11.0 if _rest > 0.0 else 15.0)), dt * (24.0 if _air_to > 0.0 else 45.0))
	if _hiss.playing:
		_hiss.volume_db = lerpf(_hiss.volume_db, _db(maxf(_hiss_to, 0.001) * Settings.sound) - 14.0, minf(1.0, dt * 9.0))
		if _hiss_to <= 0.0:
			_hiss.stop()


## Three minutes of tune or so, and then most of a minute of birds.
func _take_turns(dt: float) -> void:
	if _playing not in EVERYDAY:
		return
	if _rest > 0.0:
		_rest -= dt
		if _rest <= 0.0:
			_stay = randf_range(150.0, 210.0)
			_tune.volume_db = -40.0
			_tune.play()
	else:
		_stay -= dt
		if _stay <= 0.0:
			_rest = randf_range(40.0, 65.0)

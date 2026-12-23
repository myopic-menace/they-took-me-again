extends Node
## Sounds, tunes and voices. Silent when there is no screen, because running faster than life breaks the mixer.

const DIP := 7.0 # how far a tune steps back while somebody speaks

## How each one mumbles when a line has no recording: [pitch, how much it wanders]
const MUMBLE := {"Norb": [0.92, 0.1], "Mom": [1.5, 0.15], "Mom, bowling": [1.5, 0.15], "Sheriff Buckley": [0.62, 0.05], "Mrs. Hendershot": [1.35, 0.2], "Wanda": [1.25, 0.1], "Gus": [0.55, 0.04], "Kiran": [1.0, 0.1], "Dot": [1.2, 0.05], "Brad": [1.05, 0.25], "Ms. Quill": [1.4, 0.04], "Regular Steve": [0.75, 0.0], "Cow 47": [0.5, 0.06], "The Auditor": [0.45, 0.02]}

var quiet := false
var _shots: Array[AudioStreamPlayer] = []
var _next := 0
var _tune: AudioStreamPlayer
var _old: AudioStreamPlayer
var _playing := ""
var _voice: AudioStreamPlayer
var _hiss: AudioStreamPlayer
var _hiss_to := 0.0
var _have := {}
var _mumble: PackedFloat32Array = []
var _mumble_t := 0.0
var _mumble_who := ""


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	quiet = DisplayServer.get_name() == "headless"
	for i in 14:
		_shots.append(_player())
	_tune = _player()
	_old = _player()
	_voice = _player()
	_hiss = _player()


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


func play(n: String, db := 0.0, pitch := 1.0) -> void:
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
	_playing = n
	var t := _old
	_old = _tune
	_tune = t
	_tune.stop()
	if n != "":
		_tune.stream = _stream("res://music/%s.ogg" % n, true)
		_tune.volume_db = -50.0
		_tune.play()


static func voice_key(who: String, text: String) -> String:
	return ("%s|%s" % [who, text]).md5_text().substr(0, 12)


## Speaks a line. Gives back "" when nobody has recorded it.
func voice(who: String, text: String) -> String:
	stop_voice()
	var k := voice_key(who, text)
	if quiet or Settings.voice <= 0.0:
		return ""
	var path := "res://voices/%s.ogg" % k
	if not ResourceLoader.exists(path):
		return ""
	_voice.stream = load(path)
	_voice.volume_db = _db(Settings.voice) + 1.0
	_voice.play()
	return k


## Whoever's talking stops, and starts again where they were.
func hold(on: bool) -> void:
	_voice.stream_paused = on


func voice_length() -> float:
	return _voice.stream.get_length() if _voice.stream else 0.0


func stop_voice() -> void:
	_voice.stop()
	_mumble.clear()


func babble(who: String, text: String) -> void:
	if quiet or Settings.voice <= 0.0:
		return
	_mumble.clear()
	var m: Array = MUMBLE.get(who, [1.7, 0.25])
	for i in mini(text.length() / 3, 46):
		_mumble.append(-1.0 if text[i * 3] in " .,!?" else m[0] * (1.0 + randf_range(-m[1], m[1])))
	_mumble_t = 0.0


func static_noise(level: float) -> void:
	_hiss_to = level
	if level > 0.0 and not _hiss.playing and not quiet:
		_hiss.stream = _stream("res://sounds/static.ogg", true)
		_hiss.volume_db = -60.0
		_hiss.play()


func _process(dt: float) -> void:
	if quiet:
		return
	var talking := _voice.playing or not _mumble.is_empty()
	var want := _db(Settings.music) - 9.0 - (DIP if talking else 0.0) - (8.0 if _hiss_to > 0.0 else 0.0)
	if _tune.playing:
		_tune.volume_db = move_toward(_tune.volume_db, want, dt * (30.0 if _tune.volume_db > -30.0 else 90.0))
	if _old.playing:
		_old.volume_db = move_toward(_old.volume_db, -60.0, dt * 34.0)
		if _old.volume_db < -48.0:
			_old.stop()
	if _hiss.playing:
		_hiss.volume_db = lerpf(_hiss.volume_db, _db(maxf(_hiss_to, 0.001) * Settings.sound) - 14.0, minf(1.0, dt * 9.0))
		if _hiss_to <= 0.0:
			_hiss.stop()
	if not _mumble.is_empty():
		_mumble_t -= dt
		if _mumble_t <= 0.0:
			_mumble_t = 0.062
			var p := _mumble[0]
			_mumble.remove_at(0)
			if p > 0.0:
				play("babble", -9.0 + _db(Settings.voice) - _db(Settings.sound), p)

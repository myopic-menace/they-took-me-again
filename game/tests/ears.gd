extends Node
## Is anything stuck on, cut off, or missing? It plays things for real, into nowhere, so it takes as long as they do (15 seconds):
## godot --headless --path game res://tests/ears.tscn

var bad := 0


func check(ok: bool, what: String) -> void:
	if ok: return
	bad += 1
	print("EARS: not so: " + what)


func wait(s: float) -> void: await get_tree().create_timer(s).timeout
func on(n: String) -> Array: return Sound._shots.filter(func(p: AudioStreamPlayer) -> bool: return p.playing and p.stream.resource_path.get_file() == n + ".ogg")


func _ready() -> void:
	Sound.quiet = false
	Settings.sound = 0.8
	Settings.music = 0.6
	_names()
	# a radio's been tuned, and then something crackles once
	Sound.static_noise(1.0)
	await wait(0.2)
	Sound.static_noise(0.0)
	await wait(0.2)
	Sound.play("static")
	Sound.play("win", 0.0)
	for i in 40: # a long one isn't cut off by short ones
		Sound.play("tick", -10.0, 1.0 + i * 0.01)
		if i == 12: check(on("win").size() == 1, "a lot of ticks don't stop a tune in the middle")
		await wait(0.03)
	await wait(3.0)
	check(on("static").is_empty(), "a crackle stops by itself, after the radio's been on")
	Sound.play("slam")
	Sound.play("slam")
	check(on("slam").size() == 1, "twice at once is once")
	Sound.play("bell", 0.0, 1.0, -1.0)
	check(on("bell")[0].bus == &"side-5" and AudioServer.get_bus_effect(AudioServer.get_bus_index(&"side-5"), 0).pan < -0.7, "what's over to the left is heard on the left")
	for p: AudioStreamPlayer in Sound._shots: p.stop()
	await wait(0.1)
	Sound.play("bell", 0.0, 1.0)
	check(on("bell")[0].bus == &"Master", "and what's right here is heard right here")
	Sound.play("ding", 0.0, 1.0)
	Sound.play("ding", 0.0, 1.5)
	check(on("ding").size() == 2, "a chord is a chord")
	# something near him, till he's gone
	for i in 20:
		Sound.layer("x", "rain", -10.0)
		await get_tree().process_frame
	check(Sound._layers.x.p.playing, "water's heard")
	await wait(1.8)
	check(not Sound._layers.x.p.playing, "and it stops when he's gone")
	# from one room to the next
	var till := Time.get_ticks_msec() + 1500
	while Time.get_ticks_msec() < till:
		Sound.air("airhome")
		await get_tree().process_frame
	check(Sound._air.playing and Sound._air.volume_db > -45.0, "a home can be heard")
	var was: AudioStreamPlayer = Sound._air
	Sound.air("airtown")
	check(Sound._air != was and Sound._air.playing and was.playing, "one goes out while the other comes in")
	Sound.air("airfood")
	check(Sound._airs == "airtown", "and never three at once")
	till = Time.get_ticks_msec() + 2500
	while Time.get_ticks_msec() < till:
		Sound.air("airfood")
		await get_tree().process_frame
	check(Sound._airs == "airfood" and Sound._air.playing, "he gets there in the end")
	Sound.air("")
	await wait(1.6)
	check(not Sound._air.playing and not Sound._air_old.playing, "nowhere is quiet")
	# tunes
	Sound.music("town")
	await wait(1.6)
	var first := Sound._file
	var full: float = Sound._tune.volume_db
	Sound.aside(1.0, 0.8)
	await wait(0.7)
	check(Sound._tune.volume_db < full - 12.0, "it makes way for somebody else's")
	await wait(2.0)
	check(absf(Sound._tune.volume_db - full) < 1.0, "and comes back")
	Sound.music("basement")
	await wait(0.3)
	Sound.music("town")
	check(Sound._file == first and Sound._tune.get_playback_position() > 1.0, "he was only away for a moment, so it carries on")
	Sound.music("tense")
	Sound._clock += Sound.AWAY + 1.0
	Sound.music("town")
	check(Sound._file != first, "he's been away, so it's another one")
	first = Sound._file
	Sound._stay = 0.0
	await wait(0.3)
	check(Sound._rest <= 0.0, "it doesn't leave off in the middle")
	Sound._tune.seek(Sound._tune.stream.get_length() - 3.0)
	await wait(0.4)
	check(Sound._rest > 0.0, "it has a rest at the end")
	Sound._rest = 0.01
	await wait(0.3)
	check(Sound._file != first and Sound._tune.playing, "and then it's the next one")
	for k: String in Sound.TURNS:
		for n: String in Sound.TURNS[k]: check(ResourceLoader.exists("res://music/%s.ogg" % n), "there's a tune called " + n)
	print("EARS" if bad == 0 else "EARS FAILED")
	get_tree().quit(0 if bad == 0 else 1)


## Every sound and every tune that's asked for by name is there.
func _names() -> void:
	var ask := RegEx.create_from_string("Sound\\.(play|music|air|layer)\\(\"([a-z_0-9]+)\"(?:\\)|,)")
	for dir: String in ["res://", "res://extras/"]:
		for f in DirAccess.get_files_at(dir):
			if not f.ends_with(".gd"): continue
			for m in ask.search_all(FileAccess.get_file_as_string(dir + f)):
				if m.get_string(1) == "layer": continue
				var there := "res://%s/%s.ogg" % ["music" if m.get_string(1) == "music" else "sounds", m.get_string(2)]
				check(ResourceLoader.exists(there), "%s wants %s" % [f, there])

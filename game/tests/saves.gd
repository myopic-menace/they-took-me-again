extends SceneTree
## Spoils the saved game in every way that happens, and checks he gets one back.
## godot --headless --path game -s res://tests/saves.gd (give it its own HOME)

var bad := 0


func _init() -> void:
	await process_frame
	var g: Node = root.get_node("G")
	g.path = "user://spoiled.json"
	g.forget()
	_is("nothing saved", g.saved().is_empty())
	g.wipe()
	g.step_id = "one"
	g.save()
	_is("saved once", g.saved().get("step_id") == "one")
	g.step_id = "two"
	g.save()
	_is("saved twice", g.saved().get("step_id") == "two")
	_spoil(g.path, "")
	_is("empty file", g.saved().get("step_id") == "one")
	_spoil(g.path, "{\"step\": 3, \"step_")
	_is("half a file", g.saved().get("step_id") == "one")
	g.step_id = "three"
	g.save()
	_is("saved over a broken one", g.saved().get("step_id") == "three")
	_spoil(g.path, "??")
	_is("the last good one was kept", g.saved().get("step_id") == "one")
	DirAccess.remove_absolute(g.path)
	_is("file gone", g.saved().get("step_id") == "one")
	_is("restores", g.restore() and g.step_id == "one")
	g.forget()
	_is("forgotten", g.saved().is_empty())
	_odd(g)
	_several(g)
	_no_room(g)
	_settings()
	print("SAVES PASSED" if bad == 0 else "SAVES FAILED: %d" % bad)
	quit(bad)


## Somebody who's been playing since before there were several, and then his wife wants a go.
func _several(g: Node) -> void:
	var saves: GDScript = load("res://saves.gd")
	var settings: Node = root.get_node("Settings")
	for n in range(1, 9): g.forget(saves.file("story", n))
	settings.cards = {}
	settings.last_save = {}
	settings.moved_in = false
	settings.endless = 9
	g.path = g.PATH
	g.wipe()
	g.step_id = "his"
	g.flags["after_in"] = true
	g.extra["plus"] = {"n": 2}
	g.save()
	_spoil(g.PATH + ".old", JSON.stringify({"step": 4, "step_id": "before", "place": "basement"}))
	var was := FileAccess.get_file_as_string(g.PATH)
	saves.move_in()
	saves.move_in()
	_is("his game is save 1, untouched", saves.last() == 1 and saves.file("story", 1) == g.PATH and FileAccess.get_file_as_string(g.PATH) == was)
	_is("and still his second time round", int(g.saved().extra.plus.n) == 2 and g.saved().flags.after_in)
	_is("the one he'd put to one side is save 2", g.saved(saves.file("story", 2)).get("step_id") == "before" and saves.all("story") == [1, 2])
	_is("his best score has a card", saves.best("endless") == 9 and saves.all("endless") == [1])
	_is("the next is 3", saves.spare("story") == 3)
	saves.take("story", 3)
	g.wipe()
	g.step_id = "hers"
	g.save()
	_is("hers is hers", g.saved().step_id == "hers" and g.saved(g.PATH).step_id == "his" and saves.last() == 3)
	_is("a copy", saves.copy("story", 1) == 4 and g.saved(saves.file("story", 4)).step_id == "his")
	saves.drop("story", 3)
	_is("deleted, and only that one", saves.all("story") == [1, 2, 4] and saves.spare("story") == 3 and FileAccess.file_exists(saves.file("story", 3) + ".gone"))
	saves.take("endless", 2)
	saves.scored("endless", 4)
	_is("her best isn't his", saves.best("endless") == 4 and saves.card("endless", 1).best == 9 and settings.endless == 9)
	_is("a mode doesn't move the story's file", g.path == saves.file("story", 3))
	for n in range(1, 9): saves.drop("story", n)
	_is("all gone", saves.last() == 0 and saves.all("story").is_empty())


## Files that can be read, and make no sense.
func _odd(g: Node) -> void:
	g.wipe()
	g.step_id = "good"
	g.save()
	g.save()
	for s: String in ["{\"step\": null}", "{\"step\": 3, \"flags\": 7}", "{\"step\": 3, \"cases\": []}", "[]", "3"]:
		_spoil(g.path, s)
		_is("the spare instead of " + s, g.saved().get("step_id") == "good")
	_spoil(g.path, "{\"step\": 3, \"step_id\": \"old\"}")
	_is("a short old one is fine", g.saved().get("step_id") == "old")
	g.forget()


## Nothing can be written: there's a folder in the way, which does the same as a full disk.
func _no_room(g: Node) -> void:
	var saves: GDScript = load("res://saves.gd")
	saves.take("story", 1)
	g.wipe()
	g.step_id = "kept"
	_is("says it's saved", g.save())
	DirAccess.make_dir_absolute(g.path + ".new")
	g.step_id = "lost"
	_is("says it isn't", not g.save())
	_is("the last good one stays", g.saved().step_id == "kept")
	DirAccess.remove_absolute(g.path + ".new")
	var two: String = saves.file("story", 2)
	DirAccess.make_dir_absolute(two + ".new")
	_is("no copy, and nothing in the list", saves.copy("story", 1) == 0 and saves.all("story") == [1])
	DirAccess.remove_absolute(two + ".new")
	DirAccess.remove_absolute(g.path + ".gone")
	DirAccess.make_dir_absolute(g.path + ".gone")
	_is("not deleted if it can't be kept", not saves.drop("story", 1) and g.saved().step_id == "kept")
	DirAccess.remove_absolute(g.path + ".gone")
	_is("deleted", saves.drop("story", 1) and saves.all("story").is_empty())
	g.step_id = "next"
	g.save()
	saves.drop("story", 1)
	_is("the last two deleted are kept", g._read(g.path + ".gone").step_id == "next" and g._read(g.path + ".gone2").step_id == "kept")


## His names, buttons and best scores, when the lights go out.
func _settings() -> void:
	var s: Node = root.get_node("Settings")
	var saves: GDScript = load("res://saves.gd")
	s.cards = {"story-2": {"name": "MEGAN"}}
	s.last_save = {"story": 2}
	s.level = 0
	s.save()
	s.save()
	var all := FileAccess.get_file_as_string(s.PATH)
	for cut: float in [0.0, 0.3, 0.5, 0.8, 0.97]:
		_spoil(s.PATH, all.left(int(all.length() * cut)))
		s.cards = {}
		s.last_save = {}
		s.level = 1
		s._ready()
		_is("settings cut at %d%%" % int(cut * 100), s.cards.get("story-2", {}).get("name") == "MEGAN" and s.last_save.get("story") == 2 and s.level == 0)
	for end: String in Disk.SPARES: DirAccess.remove_absolute(s.PATH + end)
	_spoil(s.PATH, "[game]\n\nlevel=2\nmusic=0.25\n")
	s._ready()
	_is("settings from an older version", s.level == 2 and s.music == 0.25)
	s.last_save = {}
	_spoil(saves.file("story", 3), "{\"step\": 3}")
	_is("nobody wrote down which: the newest", saves.last() == 3)


func _spoil(path: String, with: String) -> void:
	var f := FileAccess.open(path, FileAccess.WRITE)
	f.store_string(with)
	f.close()


func _is(what: String, so: bool) -> void:
	if not so:
		bad += 1
		print("  WRONG: ", what)

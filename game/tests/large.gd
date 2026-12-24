extends Node
## Pictures of what's over the world, and of the pages in the menus, with large text and without.
## xvfb-run -a godot --path game res://tests/large.tscn -- --window --out=/tmp/large [--small]
var g: Game
var out := "/tmp/large"


func _ready() -> void:
	Controls.set_up()
	Settings.large = "--small" not in OS.get_cmdline_user_args()
	Settings.apply()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	DirAccess.make_dir_recursive_absolute(out)
	G.path = "user://pictures.json"
	Controls.pad = true
	g = Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 5: await get_tree().process_frame
	for c in g.ui.over.get_children(): c.queue_free()
	await get_tree().process_frame
	g.title()
	await _snap("title", 0.4)
	for c in g.ui.over.get_children(): c.queue_free()
	G.wipe()
	g.story.jump("after")
	G.flags["after_in"] = true
	G.flags["files"] = true
	G.place = "basement"
	g.begin()
	await get_tree().create_timer(1.5).timeout
	g.norb.position = Vector3(4.7, 0, 2.4)
	await _snap("basement", 1.0)
	G.cases["pie"] = 0
	await g.go("pudding", "diner", 45.0)
	g.ui.fade(0.0, 0.0)
	G.cases["pie"] = 0
	g.ui.goal("Somebody in this town knows. Find out who, and why.", "Ask Mom who's been acting strange. Or go through somebody's drawers. {board} has the rest.")
	g.ui.case_line("Who's Been Eating My Pie?", "Wanda's behind the counter. She's holding an empty dish, and she's not happy with it.")
	g.ui.tracking("WHO'S BEEN EATING MY PIE?", Controls.key("next") + " next", true, true)
	await _snap("street", 1.0)
	_state(true)
	g.ui.banner("Somebody is looking this way. They haven't seen you yet.", UI.AMBER)
	g.ui.toast("A new case: Who's Been Eating My Pie?", "It's in The Files, under Town. Wanda will tell you the rest, if you ask her.")
	g.ui.bark(g.norb, "I'm not LURKING. I'm standing near something with INTENT. There's a difference, and it's legal.")
	for w: String in g.place.folk:
		if w != "Norb": g.ui.bark(g.place.folk[w], "Morning, Norbert. Your mother says hello.")
	await _snap("street2", 2.0)
	g.lock()
	g.ui.say("Wanda", "Well? Who's been eating my pie? And before you say it was the government, Norbert, I'd like you to know that the government was in on Tuesday and it had the soup, and it left a tip, which is more than some people do.")
	await _snap("say", 0.5)
	g.ui.finish_line()
	await _snap("said", 0.3)
	g.ui.ask(["It was the government. They came back for the pie. The soup was a cover, and so was the tip.", "Regular Steve. Look at his chin.", "I don't know yet. I'm building up to it.", "Can I have some pie?"])
	await _snap("ask", 0.6)
	g.ui.hush()
	for id: String in ["tenders", "forecast", "tenth"]: # the names, with what he's got beside them
		G.cases[id] = Cases.find(id).stops.size()
		g.ui.say(str(Cases.find(id).at).trim_prefix("@"), "Well? What have you got?")
		g.ui.note(Clues.got(id), Clues.tell(id))
		g.ui.ask(Ways.options(Cases.find(id)))
		await _snap("clues_" + id, 0.6)
		g.ui.hush()
	g.loose()
	for q: Dictionary in Cases.LIST.slice(0, 14): G.cases[q.id] = 0
	await _page(Cases.Files.new(), "files")
	await _page(Moods.Page.new({"back": func() -> void: pass}), "moods")
	_state(false)
	g.settings()
	await _snap("settings", 0.4)
	for q: Array in [["controls", ButtonsPage], ["about", About], ["said_page", Said]]:
		var m: Mini = q[1].new({"back": func() -> void: pass})
		await _page(m, q[0])
	for c in g.ui.over.get_children(): c.queue_free()
	await get_tree().process_frame
	await _corners()
	g.pause()
	await _snap("pause", 0.4)
	for c in g.ui.over.get_children(): c.queue_free()
	get_tree().paused = false
	await get_tree().process_frame
	await _help()
	Game.leave()


## What some missions keep in the corner, with goings on to go with it.
func _corners() -> void:
	var n := Decaf.Night.new(g)
	n.cap = 6
	n.cups = 4
	n.woken = 12
	n.long = 1.0
	n.gone = 60.0
	n.door = "front"
	n.left = 40.0
	n.boards = 3
	n.perks = {"record": 9.0, "clock": 4.0}
	n.broom = 20.0
	n.hud.what = "THE URN"
	n.hud.queue_redraw()
	await _snap("corner_night", 0.5)
	n.hud.queue_free()
	Midnight.night = {"line": ["Clyde", "Norb"], "few": 34, "turn": 5, "warm": 3, "full": 1, "cheer": 4, "pals": [1, 2]}
	var line := MidnightGames.Hud.new()
	g.ui.add_child(line)
	line.set_process(false) # it goes by itself when he isn't there
	g.ui.move_child(line, 0)
	await _snap("corner_line", 0.5)
	line.queue_free()
	Midnight.night = {}
	var sit := HmSits.new()
	sit.k = Homes.ORDER[0]
	sit.long = 90.0
	sit.hand = "a slipper"
	for i in 4: sit.want.append({"w": ["", "The cat would like to be let in. And then out."], "left": 30.0 - i * 8, "all": 30.0, "a": false, "b": false})
	var note := HmSits.Note.new()
	note.sit = sit
	g.ui.add_child(note)
	g.ui.move_child(note, 1)
	note.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await _snap("corner_note", 0.5)
	note.queue_free()
	g.ui.quiet()


## Whether he's in a bad way: everything in the corner that's likely to be there at once, and the small print with it.
func _state(bad: bool) -> void:
	G.fizz = 0.1 if bad else 1.0
	G.sun = 1.0 if bad else 0.0
	G.nerve = 0.1 if bad else 1.0
	if bad: G.looks["coat"] = "beige"
	else: G.looks.erase("coat")
	Settings.hints = 1 if bad else 0


## A small game he's having trouble with: what it says about that, and the pause menu with everything in it.
func _help() -> void:
	var m := Mini.Timing.new({"title": "PULL THE LEVER", "hint": "%s when it's in the green." % Controls.key("use"), "rounds": [["PULL", 0.2, 0.9], ["PULL AGAIN", 0.2, 0.9]]})
	g.play(m)
	await get_tree().create_timer(1.0).timeout
	for i in Game.FEW: Sound.play("bad")
	await _snap("help_offer", 2.5)
	g.lend_hand(m, true)
	await _snap("help_on", 0.3)
	g.pause()
	await _snap("help_pause", 0.4)


func _page(m: Mini, name_: String) -> void:
	g.ui.over.add_child(m)
	await _snap(name_, 0.4)
	m.queue_free()
	await get_tree().process_frame


func _snap(name_: String, secs: float) -> void:
	await get_tree().create_timer(secs).timeout
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, name_])

extends Node
## Plays with a pretend controller: menus, walking, talking, small games, being caught, saving and loading.
## godot --headless --fixed-fps 60 --path game res://tests/hands.tscn

var g: Game
var bad := 0


func check(ok: bool, what: String) -> void:
	print(("ok    " if ok else "WRONG ") + what)
	if not ok:
		bad += 1


func frames(n: int) -> void:
	for i in n:
		if g and g.ui and g.ui.over.get_child_count() > 0 and page() is Turns.Desk: page().robot = true # what a case has him work out first
		await get_tree().process_frame


func press(b: JoyButton) -> void:
	for down: bool in [true, false]:
		var e := InputEventJoypadButton.new()
		e.button_index = b
		e.pressed = down
		Input.parse_input_event(e)
		await frames(2)


func stick(v: Vector2) -> void:
	for a in 2:
		var e := InputEventJoypadMotion.new()
		e.axis = [JOY_AXIS_LEFT_X, JOY_AXIS_LEFT_Y][a]
		e.axis_value = v[a]
		Input.parse_input_event(e)


## Reads on through whatever is being said, until he can walk again or a page opens.
func read_on(limit := 60) -> void:
	for i in limit * 6:
		if g.busy == 0 and g.playing and not g.story._busy_enter:
			await frames(3)
			if g.busy == 0:
				return
		if g.ui.over.get_child_count() > 0:
			return
		if g.ui.talk.visible:
			await press(JOY_BUTTON_A)
		else:
			await frames(10)


func page() -> Mini:
	return g.ui.over.get_child(-1) as Mini if g.ui.over.get_child_count() else null


func jump(id: String) -> void:
	G.wipe()
	g.story.jump(id)
	g.begin()
	await frames(10)
	await read_on()


func _ready() -> void:
	RealDays.now_ = "2026-03-03" # whatever day it really is: a holiday changes the town
	process_mode = PROCESS_MODE_ALWAYS
	var was := FileAccess.get_file_as_string(G.PATH) if FileAccess.file_exists(G.PATH) else ""
	DirAccess.remove_absolute(G.PATH)
	Controls.reset() # a test that was stopped halfway leaves its own
	for k: String in ["cards", "last_save"]: Settings.set(k, {})
	for n in range(2, Saves.MOST + 1): G.forget(Saves.file("story", n))
	Settings.moved_in = true
	g = load("res://main.tscn").instantiate()
	g.process_mode = PROCESS_MODE_PAUSABLE # as it is without this test round it
	add_child(g)
	await frames(70)
	var rows := Mini.Menu.new({"rows": range(12).map(func(i: int) -> Array: return [str(i), func() -> void: pass])})
	g.ui.over.add_child(rows)
	await frames(5)
	for v: float in [0.1, 0.3, 0.5, 0.7, 0.85, 0.95, 1.0, 0.98, 0.7, 0.38, 0.3, 0.0]:
		stick(Vector2(0, v))
		await frames(1)
	check(rows.at_ == 1, "a push of the stick moves one row, not %d" % rows.at_)
	stick(Vector2(0, 1))
	await frames(70)
	stick(Vector2.ZERO)
	await frames(2)
	check(rows.at_ > 4, "and holding it goes on down the list")
	rows.queue_free()
	await frames(3)
	check(page() is Game.TitlePage and page().rows.size() == 4 + Extras.rows(g).size(), "title is showing, with nothing to continue")
	g.ui.ask(["One", "Two"], 1)
	await frames(3)
	var answer := g.ui.choices.get_child(0)
	answer.mouse_entered.emit()
	check(g.ui._choice == 1, "an answer appearing under the mouse leaves the default alone")
	var motion := InputEventMouseMotion.new()
	motion.relative = Vector2.RIGHT
	answer.gui_input.emit(motion)
	check(g.ui._choice == 0, "moving over an answer highlights it")
	var digit := InputEventKey.new()
	digit.keycode = KEY_2
	digit.pressed = true
	g.ui._asked_at = Time.get_ticks_msec()
	g.ui.handle(digit)
	check(g.ui._asking, "number keys respect the opening delay")
	g.ui._asked_at -= 400
	g.ui.handle(digit)
	check(not g.ui._asking, "the number key answers once the choices settle")
	g.ui.hush()
	await frames(2)
	await studio()
	await menus()
	paintings()
	await pausing()
	await tracks()
	await clued()
	await own_way()
	await shaped()
	parts()
	await bound()
	await arrow()
	await hinted()
	await moods()
	await small_games()
	await holding()
	await winded()
	await wheels()
	await sneaking()
	await photos()
	await bus()
	await bars()
	await locks()
	await saving()
	await several()
	await game_night()
	if was != "":
		FileAccess.open(G.PATH, FileAccess.WRITE).store_string(was)
	else:
		DirAccess.remove_absolute(G.PATH)
	print("HANDS PASSED" if bad == 0 else "HANDS FAILED: %d" % bad)
	get_tree().quit(bad)


## Closer and farther for as long as the other stick, or a key, is held.
func zooming() -> void:
	for way: float in [-1.0, 1.0]:
		var e := InputEventJoypadMotion.new()
		e.axis = JOY_AXIS_RIGHT_Y
		e.axis_value = way
		Input.parse_input_event(e)
		await frames(2)
		var last: float = g.stage.zoom
		var from := last
		var most := 0.0
		var moved := 0
		for i in 45:
			await frames(1)
			most = maxf(most, absf(g.stage.zoom - last))
			if (g.stage.zoom - last) * way > 0.0: moved += 1
			last = g.stage.zoom
		check(moved > 40 and most < 0.4 and absf(last - from) > 2.0, "holding the stick %s goes on smoothly: %.1f to %.1f, %.2f at most in one frame" % ["down" if way > 0 else "up", from, last, most])
		e = e.duplicate()
		e.axis_value = 0.0
		Input.parse_input_event(e)
		await frames(50)
		last = g.stage.zoom
		await frames(20)
		check(absf(g.stage.zoom - last) < 0.05, "and stops when he lets go")
	var was: float = g.stage.want_zoom
	for down: bool in [true, false]:
		var k := InputEventKey.new()
		k.physical_keycode = KEY_EQUAL
		k.pressed = down
		Input.parse_input_event(k)
		await frames(30)
	check(g.stage.want_zoom < was * 0.8, "a held key does the same")
	was = g.stage.want_zoom
	var w := InputEventMouseButton.new()
	w.button_index = MOUSE_BUTTON_WHEEL_DOWN
	w.pressed = true
	Input.parse_input_event(w)
	await frames(3)
	check(g.stage.want_zoom > was, "and the wheel goes a step at a time")


## Who made it: plays before the title, whatever he holds or presses, and hands over.
func studio() -> void:
	page().queue_free()
	await frames(2)
	g.studio()
	await frames(100)
	var intro: Node = g.get_child(-1)
	check(intro.has_signal("opening") and intro.t > 1.4 and page() is Game.TitlePage, "the studio intro plays, with the title behind it")
	stick(Vector2(0, 1))
	await frames(100)
	stick(Vector2.ZERO)
	await frames(130)
	check(page().at_ == 0 and page().can_process(), "it plays to the end, and a stick held meanwhile moved nothing")
	check(not is_instance_valid(intro), "and then it's gone")
	page().queue_free()
	await frames(2)
	g.studio()
	await frames(40)
	intro = g.get_child(-1)
	await press(JOY_BUTTON_A)
	check(intro.t > 4.0 and page() is Game.TitlePage, "a button skips it, and starts nothing")
	await frames(80)
	check(page() is Game.TitlePage and page().can_process(), "and it's the title")


## The form he gets at the reception desk: he can't leave owing points.
func _form() -> void:
	g._form()
	await frames(4)
	await press(JOY_BUTTON_B)
	await frames(20)
	check(page() is Traits.Form, "B asks before the form's gone")
	await press(JOY_BUTTON_B)
	await frames(80)
	check(not page() is Traits.Form and G.traits.is_empty(), "B leaves the form blank")
	g._form()
	await frames(4)
	var f: Traits.Form = page()
	await press(JOY_BUTTON_A)
	check(f.got == ["soft"], "A ticks a good point")
	for i in 8:
		await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_DPAD_RIGHT)
	await press(JOY_BUTTON_DPAD_RIGHT)
	await press(JOY_BUTTON_A)
	check(not f.ended and G.traits.is_empty(), "the form can't be signed with points owing")
	await press(JOY_BUTTON_DPAD_UP)
	for i in 7:
		await press(JOY_BUTTON_DPAD_UP)
	await press(JOY_BUTTON_A)
	check(f.got == ["soft", "breather"] and Traits.spare(f.got) == 0, "an issue pays for it")
	for i in 8:
		await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	await frames(30)
	check(G.traits == ["soft", "breather"], "and then he signs")


func menus() -> void:
	await press(JOY_BUTTON_A)
	await frames(110)
	check(g.playing and g.story.now.id == "wake", "new game starts")
	await read_on()
	check(g.busy == 0 and g.ui.goal_label.text == "Check the forum", "first goal is given after the talking")
	await _form()
	check(Controls.called("use", 1) == "A" and Controls.key("use") == Caps.letter("use", 1), "hints name the controller's buttons")
	for a: String in Caps.acts(): check(not Controls.called(a, 1).begins_with("Button"), "a controller's %s has a name: %s" % [a, Controls.called(a, 1)])
	await _roofs()
	var from := g.norb.position
	stick(Vector2(0.7, 0.7))
	await frames(30)
	stick(Vector2.ZERO)
	await frames(4)
	check(g.norb.position.distance_to(from) > 0.6, "the stick walks him")
	await press(JOY_BUTTON_B)
	check(g.norb.sneaking, "B sneaks")
	await press(JOY_BUTTON_B)
	check(not g.norb.sneaking, "B again stands up")
	await press(JOY_BUTTON_Y)
	check(page() is Loot.Pockets, "Y opens his pockets")
	var coat := page() as Loot.Pockets
	var turned := {}
	for i in Loot.Pockets.PAGES.size():
		turned[coat.page] = true
		await press(JOY_BUTTON_RIGHT_SHOULDER)
	check(turned.size() == Loot.Pockets.PAGES.size() and coat.page == 0, "every page of the coat can be turned to")
	var had_finds := G.finds.duplicate()
	G.finds = {"dentures": 1, "tender": 2, "bottlecap": 1}
	await press(JOY_BUTTON_RIGHT_SHOULDER)
	check(coat.list()[0] == "tender" and coat.does() == "Eat", "food comes first in his coat")
	G.fizz = 1.0
	G.nerve = 1.0
	await press(JOY_BUTTON_A)
	check(int(G.finds.tender) == 2 and coat.said != "", "it isn't wasted when he's full")
	G.fizz = 0.4
	await press(JOY_BUTTON_A)
	check(int(G.finds.tender) == 1 and coat.said != "", "A eats it")
	await press(JOY_BUTTON_DPAD_RIGHT)
	check(coat.said == "" and Uses.KINDS.has(Uses.of(coat.list()[coat.at_]).kind), "the next thing says what it's for")
	await press(JOY_BUTTON_A)
	check(coat.said != "" and G.finds.size() == 3 and page() == coat, "A has something to say about what can't be eaten")
	G.finds = had_finds
	await press(JOY_BUTTON_B)
	await frames(4)
	check(page() == null and not g.norb.sneaking and g.busy == 0, "B shuts them, and only that")
	await press(JOY_BUTTON_BACK)
	check(page() is Atlas, "View opens the map")
	await press(JOY_BUTTON_RIGHT_SHOULDER)
	check(page().page == 1, "RB turns it over")
	await press(JOY_BUTTON_B)
	await frames(4)
	check(page() == null and g.busy == 0, "B folds it")
	await press(JOY_BUTTON_START)
	check(get_tree().paused and page() is Mini.Menu, "start pauses")
	await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	check(page().head == "SETTINGS", "settings open")
	await buttons()
	while not (page().rows[page().at_][0] is Callable and str(page().rows[page().at_][0].call()).begins_with("Pixels")):
		await press(JOY_BUTTON_DPAD_DOWN)
	var was: int = Settings.pixels
	await press(JOY_BUTTON_DPAD_RIGHT)
	check(Settings.pixels != was, "right changes a setting")
	while Settings.pixels != was:
		await press(JOY_BUTTON_DPAD_RIGHT)
	for i in page().rows.size(): # and so does every other row that has something to change
		var row: Array = page().rows[i]
		if not row[0] is Callable or row.size() < 3 or row[2] != 1: continue
		page().at_ = i
		var said: String = row[0].call()
		await press(JOY_BUTTON_DPAD_LEFT)
		check(row[0].call() != said, "left changes \"%s\"" % said)
		var kept := ConfigFile.new()
		kept.load(Settings.PATH)
		check(Settings.KEPT.all(func(k: String) -> bool: return str(kept.get_value("game", k)) == str(Settings.get(k))), "and it's kept for next time")
		for k in 8:
			if row[0].call() != said: await press(JOY_BUTTON_DPAD_RIGHT)
		check(row[0].call() == said, "and right puts it back")
	page().at_ = page().rows.find_custom(func(row: Array) -> bool: return row[0] is Callable and str(row[0].call()).begins_with("Music"))
	Settings.music = 1.0
	stick(Vector2(-1, 0))
	await frames(70)
	stick(Vector2.ZERO)
	await frames(2)
	check(Settings.music < 0.7, "holding left goes on turning the music down: %.1f" % Settings.music)
	Settings.music = 1.0
	var shook: bool = Settings.rumble
	var menu_ := page() as Mini.Menu
	for i in menu_.rows.size(): if menu_.rows[i][0] is Callable and "umble" in str(menu_.rows[i][0].call()): menu_.at_ = i
	stick(Vector2(-1, 0))
	await frames(70)
	stick(Vector2.ZERO)
	await frames(2)
	check(Settings.rumble != shook, "but it flicks a switch only once")
	Settings.rumble = shook
	Settings.jolts = false
	page().at_ = page().rows.size() - 3
	await press(JOY_BUTTON_A)
	check(not Settings.jolts, "putting it all back asks first")
	await press(JOY_BUTTON_A)
	check(Settings.jolts and page().head == "SETTINGS", "and then it does")
	await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	await frames(20)
	check(page() is About, "what it's made with")
	await press(JOY_BUTTON_B)
	await frames(3)
	await press(JOY_BUTTON_B)
	await frames(3)
	check(page() is Mini.Menu and page().head != "SETTINGS", "B goes back to the pause page")
	await press(JOY_BUTTON_B)
	await frames(3)
	check(not get_tree().paused and page() == null and not g.norb.sneaking, "B goes back to the game")
	g._pad(0, false)
	check(get_tree().paused and "controller" in page().sub, "a controller that drops out stops the game, and says so")
	await press(JOY_BUTTON_B)
	await frames(3)
	g.norb.position = g.place.spots["chair"] + Vector3(0.4, 0, 0.6)
	g.norb.turn(PI, true)
	await frames(3)
	check(g.near == "pc", "the computer is in reach: " + g.near)
	await press(JOY_BUTTON_A)
	await frames(40)
	check(page() is Mini.Computer, "A sits him down at the computer")
	await press(JOY_BUTTON_A)
	check(page().open, "A skips the start-up, and there's the post he came for")
	await press(JOY_BUTTON_B)
	await press(JOY_BUTTON_DPAD_RIGHT)
	check(page().app == 1, "right turns to the mail")
	await press(JOY_BUTTON_B)
	check(page() is Mini.Computer and page().front.mode == "desk", "B goes back to the desktop")
	await press(JOY_BUTTON_B)
	await read_on()
	await frames(5)
	check(g.story.now.id == "pie" and G.follow == "pie", "the first case opens")
	await zooming()
	await press(JOY_BUTTON_LEFT_SHOULDER)
	check(page() is Cases.Files, "LB opens the case files")
	await press(JOY_BUTTON_RIGHT_SHOULDER)
	await frames(3)
	check(page() is Dossier.Page and page().who == ["Mom"], "RB turns to The Dossier, and he's only met his mother")
	await press(JOY_BUTTON_RIGHT_SHOULDER)
	await frames(3)
	check(page() is Mini.Board, "and then to The Board")
	await press(JOY_BUTTON_RIGHT_SHOULDER)
	await frames(3)
	check(page() is Cases.Files, "and round to the files")
	await press(JOY_BUTTON_DPAD_LEFT)
	await frames(3)
	check(page() is Mini.Board, "left goes the other way")
	await press(JOY_BUTTON_B)
	await frames(4)
	check(page() == null and g.busy == 0, "B puts them away")
	# over the pause menu too, and it's him who's looked up, not whoever has the next save
	G.cases["pie"] = 1 # which takes him to the diner
	G.flags["been_pudding"] = true
	await press(JOY_BUTTON_START)
	var menu: Mini.Menu = page()
	for row: Array in menu.rows:
		if row[0] == "The dossier": row[1].call()
	await frames(3)
	var about: Dossier.Page = page()
	about.at_ = about.who.find("Wanda")
	await frames(3)
	await press(JOY_BUTTON_A)
	await frames(6)
	check(page() == null and not get_tree().paused and not g.errand.is_empty() and g.errand[2] == "Wanda", "the way to somebody, from the pause menu")
	g.errand = []


## Picking what he's working on: a case, then the main story, and nothing he walks into takes its place.
func tracks() -> void:
	await jump("sheriff")
	G.flags["files"] = true
	G.cases["pie"] = -1
	Track.pick(Track.STORY)
	await frames(5)
	check(Track.choice() and g.ui.goal_tag.visible and g.ui.goal_tag.get_child(0).text == "TRACKING: MAIN STORY" and Controls.key("board") in g.ui.goal_tag.get_child(1).text, "the corner says he's on the main story, and what changes it")
	await press(JOY_BUTTON_LEFT_SHOULDER)
	var p: Cases.Files = page()
	check(p.ids()[p.at_] == Track.STORY, "The Files open at what he's tracking")
	while Cases.nth(p.ids()[p.at_]) < 0: await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	var k := G.follow
	check(k != "" and k == p.ids()[p.at_], "A tracks a case: " + k)
	await press(JOY_BUTTON_B)
	await frames(5)
	check(g.ui.case_box.visible and g.ui.case_label.text.begins_with(Track.title(k)) and "TRACKING" in g.ui.case_tag.get_child(0).text and g.ui.second, "the corner says it's the case")
	check(g.ui.goal_box.visible and g.ui.goal_tag.get_child(0).text == "MAIN STORY" and g.ui.goal_box.position.y > g.ui.case_box.position.y, "and the story's under it")
	G.save(true)
	G.follow = ""
	G.restore()
	check(G.follow == k, "it's saved")
	await press(JOY_BUTTON_LEFT_SHOULDER)
	p = page()
	while p.at_ != 0: await press(JOY_BUTTON_DPAD_UP)
	await press(JOY_BUTTON_A)
	await press(JOY_BUTTON_B)
	await frames(5)
	check(Track.on_story() and not g.ui.case_box.visible and not g.ui.second, "and back to the main story")
	G.save(true)
	G.flags.erase("track_story")
	G.restore()
	check(Track.on_story(), "that's saved too")
	g.story._case.call(k)
	await frames(5)
	await read_on()
	check(int(G.cases.get(k, 0)) != 0 and G.follow == "", "opening another case doesn't take its place: " + k)
	Track.pick(k)
	g.story.now["no_cases"] = true
	await frames(5)
	check(not g.ui.second and not g.ui.case_box.visible and not Track.choice(), "in the middle of something, that's what he's on")
	g.story.now.erase("no_cases")
	# looking for the one thing in a room that's been moved: nothing points at it, and he's still on the case
	var had: int = G.cases.get("loaf", 0)
	var at := g.norb.position
	G.cases["loaf"] = 2
	Track.pick("loaf")
	if G.place == "pudding":
		g.norb.position = g.place.nearest_free(g.place.things["tupper"].at)
		await frames(5)
		check(g.ui.case_box.visible and g.ui.case_label.text.begins_with(Track.title("loaf")) and g.ui.target_case == null, "looking round a room, the corner still says what for, and nothing points at it")
	else: check(false, "he's in town for that")
	g.norb.position = at
	G.cases["loaf"] = had
	Track.pick(k)


## What he's found out is on the page of the case, and beside the names when it's time to say one. A wrong one puts a ring round a clue.
## The card for every case there is, with all it could ever say, and the ranks.
func standing() -> void:
	for large in [false, true]:
		Settings.large = large
		Kit.grow_text(large)
		for c: Dictionary in Cases.LIST:
			if not c.has("q"): continue
			var m := Standing.Card.new({"c": c, "first": true, "points": 4, "cred": 17, "level": 10, "keep": true, "paper": true, "rank": 5, "loose": "LOOSE END. THAT'S 12, UP ON THE BOARD", "cash": 42, "from": Purse.FROM[1], "why": true})
			g.ui.over.add_child(m)
			var k: float = m._fits_at(m.page) # it's always all on the screen, so what matters is that the writing's big enough to read
			if k * m.px * Kit.large < 15.0 or k * 22.0 * Kit.large < 13.0: check(false, "%s can be read on its card (%.2f, %d)" % [c.id, k, m.px])
			if maxf(m._left(not m.across), 100.0 + m.rows.size() * m.row + 102.0 + (m._note() + 40.0 if m.across else 0.0)) > m.page + 1.0: check(false, "%s fits in its folder" % c.id)
			m.free()
	Settings.large = false
	Kit.grow_text(false)
	for i in 600:
		if not g.tied(): break
		await frames(1)
	fees()
	var was := G.cred
	var owned: Array = G.owned.duplicate()
	g.ui.toast("Something else") # so that whatever comes next has to wait where it can be counted
	g.ui._news_at = Time.get_ticks_msec() + 60000
	G.extra.erase("standing")
	for i in 600: # whatever was on has to be over
		if not g.tied(): break
		await frames(1)
	G.cred = 250
	await frames(4)
	g.ui._news_at = 0
	var told: int = g.ui._later.filter(func(q: Array) -> bool: return "Quoted" in q[0]).size() # up already, or waiting for room
	for l: Label in g.ui.toasts.find_children("*", "Label", true, false): told += int("Quoted" in l.text)
	check(int(Standing.box().get("rank", 0)) == 4 and "cr_press" in G.owned and told == 1, "an old save gets its rank at once, and one notice about it")
	G.cred = 299
	check(Standing.risen() == 0, "not a minute early")
	G.cred = 300
	check(Standing.risen() == 5 and Standing.risen() == 0 and Standing.people_() < 1.0, "and each one once")
	G.cred = was
	G.owned = owned
	G.extra.erase("standing")


## Somebody who's had points and all the rest for hours is told what each one's for, once.
func explained() -> void:
	var had := [G.points, G.cred, G.extra.get("standing", {}).duplicate(true), G.extra.get("purse", {}).duplicate(true)]
	G.points = 5
	G.cred = 9
	Extras.box("purse")["cash"] = 12
	G.extra["standing"] = {"rank": 0, "told": {}}
	Pace._card = -INF # the chapter's card is long gone
	for i in 1200:
		if not g.tied(): break
		await frames(1)
	for n in [1, 2, 3, 3]:
		Standing._calm = 10.0
		G.extra.standing["next"] = 0.0
		for c: Node in g.ui.toasts.get_children(): c.free()
		Standing._explain(g, 0.1)
		if Standing.told().size() != n: check(false, "told about %d of 3 (%s): %s" % [Standing.told().size(), n, [g.tied(), Pace.hush(g.story), G.special, g.ui.toasts.get_child_count()]])
	check(Standing.told().size() == 3, "points, credibility and money each say what they're for")
	for c: Node in g.ui.toasts.get_children(): c.free()
	G.points = had[0]
	G.cred = had[1]
	G.extra["standing"] = had[2]
	G.extra["purse"] = had[3]


## Every case is worth something, and an old save's paid for the ones it closed before they were, once.
func fees() -> void:
	var purse: Dictionary = Extras.box("purse").duplicate(true)
	var cases: Dictionary = G.cases.duplicate()
	for c: Dictionary in Cases.LIST:
		var n := Purse.fee(g, c, false)
		if n < Purse.CASE or n > 40: check(false, "%s pays $%d" % [c.id, n])
	check(Purse.fee(g, Cases.find("loaf"), true) == Purse.CASE + Clean.QUICK, "a quick one near home pays the least")
	Extras.box("purse").clear()
	G.cases = {"pie": -1}
	check(Purse.late() == 0 and Purse.late() == 0, "a new game isn't owed anything")
	Extras.box("purse").clear()
	for c: Dictionary in Cases.LIST.slice(0, 6): G.cases[c.id] = -1
	check(Purse.late() == (Cases.closed() - 1) * Purse.CASE and Purse.late() == 0, "an old save's paid for the others, and only once")
	Extras.box("purse").clear()
	for c: Dictionary in Cases.LIST: G.cases[c.id] = -1
	check(Purse.late() == Purse.LATE, "and not a fortune")
	G.cases = cases
	G.extra["purse"] = purse


## His own way rules out one name, and he still has to say one.
func own_way() -> void:
	await jump("sheriff")
	G.flags["files"] = true
	G.traits = ["lecturer"]
	G.cases["pie"] = -1
	G.cases["tenders"] = Cases.find("tenders").stops.size()
	G.follow = "tenders"
	g.story._case("tenders")
	var asked := 0
	for i in 1200:
		if g.ui._asking:
			var n: int = g.ui.choices.get_child_count()
			asked += 1
			if asked == 1:
				check(n == 4, "three names, and his own way (%d)" % n)
				g.ui._pick(3)
			else:
				check(n == 2 and int(G.cases.tenders) > 0, "his own way leaves two, and he has to say which (%d)" % n)
				break
		elif page() != null and not page().ended: page().end(1.0) # the last thing to work out, before the names
		elif g.ui.talk.visible: await press(JOY_BUTTON_A)
		await frames(3)
	check(asked == 2, "and he's asked again")
	g.ui._pick(g.story.right)
	await read_on()
	await frames(45)
	await press(JOY_BUTTON_A)
	await frames(5)
	check(page() == null and g.busy == 0, "and closes it himself")


## Stops that aren't just a button: one thing out of a few, the right hour, and either of two first.
func shaped() -> void:
	await jump("after")
	await read_on()
	G.flags["files"] = true
	G.flags["after_in"] = true
	G.cases["loaf"] = 2
	G.follow = "loaf"
	await g.go("pudding", "kitchen")
	g.ui.fade(0.0, 0.0)
	check(g.story.case_at("sink") == "loaf" and g.story.case_at("tupper") == "loaf" and g.story.case_id() == "", "it could be any of them, and there's no arrow")
	for id: String in ["sink", "stove"]:
		g.story.use(id)
		await frames(3)
		await read_on()
	check(int(G.cases.loaf) == 2 and g.story.case_at("sink") != "loaf" and g.story.case_id() == "tupper" and g.busy == 0, "two wrong ones, and the arrow's back")
	g.story.use("tupper")
	await frames(3)
	await read_on()
	if page() != null and int(G.cases.loaf) == 2: # there's something to do with it, once it's found
		page().end(1.0)
		await frames(100)
		await read_on()
	check(int(G.cases.loaf) == 3, "and the right one")
	G.cases["forecast"] = 3
	G.follow = "forecast"
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	g.set_hour(14.0, true)
	for pick in [1, 0]:
		g.story.use("sprinkler")
		for i in 300:
			if g.ui._asking: g.ui._pick(pick)
			elif g.ui.talk.visible: await press(JOY_BUTTON_A)
			await frames(3)
			if i > 5 and g.busy == 0: break
		await frames(170)
		check(int(G.cases.forecast) == 3 + int(pick == 0) and g.busy == 0, "later" if pick == 1 else "or he waits for it")
	check(G.hour < 6.6, "and it's six in the morning (%.1f)" % G.hour)
	G.cases["tenderwar"] = 0
	G.follow = "tenderwar"
	await g.go("mall", g.get_place("mall").spots.keys()[0])
	g.ui.fade(0.0, 0.0)
	check(g.story.case_at("@Hank") == "tenderwar" and g.story.case_at("@Tammy") == "tenderwar", "either of them will do")
	g.story.use("@Hank")
	await frames(3)
	await read_on()
	check(int(G.cases.tenderwar) == 1 and Clues.got("tenderwar") == [Clues.GOT.tenderwar[2]] and Cases.next("tenderwar").at == "@Tammy", "Hank first, and then it's her")
	g.story.use("@Tammy")
	await frames(3)
	await read_on()
	check(int(G.cases.tenderwar) == 2 and Clues.tell("tenderwar") == 0 and Cases.next("tenderwar").at == "tenderbox", "and the clue that tells is still his")
	for c: Dictionary in Cases.LIST: # everything a stop leans on is there
		for s: Dictionary in c.stops:
			for id: String in s.get("amiss", {}): if not g.get_place(s.get("place", "pudding")).things.has(id): check(false, "%s: no %s" % [c.id, id])


func clued() -> void:
	await jump("sheriff")
	G.flags["files"] = true
	var c := Cases.find("tenders")
	G.cases["tenders"] = c.stops.size() - 1
	G.follow = "tenders"
	check(Clues.got("tenders").size() == c.stops.size() - 1, "a clue for every stop he's been to, and none for the rest")
	G.cases["tenders"] = c.stops.size()
	g.story._case("tenders")
	for i in 900:
		if g.ui._asking: break
		if page() != null and not page().ended: page().end(1.0) # there's one last thing to work out first
		elif g.ui.talk.visible: await press(JOY_BUTTON_A)
		await frames(3)
	check(g.ui._asking and g.ui.notes.is_visible_in_tree(), "his clues are there when he's asked for a name")
	await frames(3)
	check(not g.ui.notes.get_rect().intersects(g.ui.talk.get_rect()) and Rect2(Vector2.ZERO, g.ui.size).encloses(g.ui.notes.get_rect()), "beside the names, not over them")
	await _think()
	for i in (Cases.dealt(c).find(int(c.right)) + 1) % c.q.size(): await press(JOY_BUTTON_DPAD_DOWN) # one that's wrong, wherever this town has it
	await press(JOY_BUTTON_A)
	check(not g.ui.notes.visible, "and gone when he's said one")
	for i in 200:
		if g.ui._asking: break
		await press(JOY_BUTTON_A)
		await frames(3)
	check(int(G.cases.tenders) == c.stops.size() and g.ui.notes.visible, "a wrong name, and he can look at them again")
	await _think()
	var had := [G.points, G.cred]
	await press(JOY_BUTTON_A)
	await read_on()
	check(int(G.cases.tenders) == -1 and not g.ui.notes.visible, "the right one closes it")
	check(page() is Standing.Card and G.points == had[0] + 1 and G.cred > had[1], "a card says what he got for it: one point, with a wrong name on the way")
	await frames(45)
	await press(JOY_BUTTON_A)
	await frames(5)
	check(page() == null and g.busy == 0, "and A files it")
	await standing()
	G.cases["golden"] = 2
	var was := g.story.now
	g.story.now = {"id": "gt_river"}
	check(Clues.got("golden").size() == 1, "nothing about a mission till he's back from it")
	check(Clues.away() == "golden" and Cases.clues("golden").x == 1, "and it isn't counted as a clue yet")
	g.story.now = was
	check(Clues.got("golden").size() == 2, "and then there is")
	for q: Dictionary in Cases.LIST:
		if q.has("q"):
			var bad_ := range(q.stops.size()).filter(func(i: int) -> bool: return Clues.line(q.id, i).length() not in range(8, 111))
			if not bad_.is_empty() or Clues.tell(q.id) not in range(q.stops.size()): check(false, "%s has a line for each clue, and one that gives it away" % q.id)
	for k: String in Plus.MIXED:
		if not Clues.AGAIN.has(k): check(false, "%s has its other clue" % k)


## A name isn't taken till he's had time to see it, and that's by the clock on the wall.
func _think() -> void:
	var at := Time.get_ticks_msec()
	while Time.get_ticks_msec() - at < 450: await frames(1)


## The main story, quick ones, long ones, and what's closed, each under its own name, and every one of them can be got to.
func parts() -> void:
	for c: Dictionary in Cases.LIST:
		G.cases[c.id] = -1 if Cases.nth(c.id) % 5 == 0 else 1 if Cases.nth(c.id) % 7 == 0 else 0
	G.cases["last"] = 0
	G.chapter = 7
	var f := Cases.Files.new()
	g.ui.over.add_child(f)
	var l := f.ids()
	var heads := f.lines.filter(func(q: Variant) -> bool: return q is String)
	check(heads.size() == 4 and heads[0] == "MAIN STORY" and heads[3].begins_with("CLOSED"), "four parts to The Files: %s" % [heads])
	var once := {}
	for k: String in l: once[k] = true
	var seen := true
	for i in range(l.size()) + range(l.size() - 1, -1, -1):
		f.at_ = i
		f._turn()
		seen = seen and f.on_page(i)
	check(once.size() == l.size() and seen and f.top == 0, "each is there once, and on the page when he's on it")
	check(Cases.part("ch8") == 0 and Cases.part("pie") == 1 and Cases.part("fedorajob") == 2, "a chapter, a quick one and a long one")
	var was := g.story.now
	for q: Array in [["cu_plan", 0], ["fj_crew", 2]]:
		g.story.now = {"id": q[0], "aside": true}
		check(Cases.part(Track.STORY) == q[1], "a mission's filed with its case: " + q[0])
	g.story.now = was
	f.queue_free()


## The map, The Files and the arrow all say the same place, and the d-pad goes where it's pushed.
func bound() -> void:
	await jump("after")
	G.flags["after_in"] = true
	G.flags["files"] = true
	for c: Dictionary in Cases.LIST: G.cases[c.id] = 0
	for p: Array in Atlas.WORLD: G.flags["been_" + p[0]] = true
	await read_on()
	await g.go("pudding", "busstop")
	g.ui.fade(0.0, 0.0)
	await frames(5)
	var m := Atlas.new()
	g.ui.over.add_child(m)
	var got := [m.at_]
	for i in Atlas.WORLD.size():
		for j: int in got.duplicate():
			m.at_ = j
			for d: Vector2 in [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT]:
				var to := m.go(d)
				if to not in got: got.append(to)
	check(got.size() == Atlas.WORLD.size(), "the d-pad gets to every place on the map: %d of %d" % [got.size(), Atlas.WORLD.size()])
	m.free()
	var far := ""
	var near := ""
	for c: Dictionary in Cases.LIST:
		if not Cases.is_open(c.id): continue
		if Track.where(c.id) == "lake" and far == "": far = c.id
		if Track.where(c.id) == "pudding" and near == "": near = c.id
	check(far != "" and near != "", "there's a case at the lake, and one in town")
	Track.pick(far)
	m = Atlas.new()
	g.ui.over.add_child(m)
	check(Atlas.WORLD[m.at_][0] == "lake" and m._aim() == g.story.case_id() and Track.bound() == "lake", "the map opens on where he's going")
	check(near in Atlas.here_too() and far not in Atlas.here_too(), "and has a dot for what else is here")
	m.free()
	g.errand = ["farm", "townsign", "there"]
	m = Atlas.new()
	g.ui.over.add_child(m)
	check(Track.bound() == "farm" and Atlas.WORLD[m.at_][0] == "farm" and m._aim() == "farmsign", "or on what he's asked the way to: " + m._aim())
	m.free()
	var f := Cases.Files.new()
	g.ui.over.add_child(f)
	f.at_ = f.ids().find(far)
	check("back to" in f.does(far), "The Files say how to drop that")
	f.choose()
	check(g.errand.is_empty() and G.follow == far, "and it's back to the case he had")
	var was: Dictionary = g.story.now
	g.story.now = {"goal": "Something"}
	check(f.does(far) in ["Tracking this one", "Tracking this one, as soon as I can"], "and that he's tracking it, with no other offer: " + f.does(far))
	f.choose()
	check(G.follow == far, "and pressing again leaves it as it is")
	g.story.now = {}
	check("stop" in f.does(far) and Controls.key("use") in f.does(far), "with no story to go to, how to stop: " + f.does(far))
	f.choose()
	g.story.now = was
	check(G.follow == "" and not G.did("track_story"), "which stops")
	f.at_ = f.ids().find(near)
	check(f.mappable(), "and the map button shows where one is")
	f.free()
	m = Atlas.new({"show": near})
	g.ui.over.add_child(m)
	check(m.page == 0 and m.open_[m.sel][0] == near and G.follow == "", "the map opens on the one he was reading about, without tracking it")
	# Two leads at one address: a click should confirm the preview, even without prior mouse movement.
	var pin: Vector3 = g.story.target(m.open_[m.sel][1])
	m.open_.insert(1, ["other", m.open_[m.sel][1], "Other lead", ""])
	m.sel += 1
	m.sheet.size = Vector2(840, 416)
	m.mid = m.sheet.size / 2 - m.spot(pin.x, pin.z)
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	click.position = m.get_global_transform() * (m.sheet.position + m.sheet.size / 2)
	check(m._under(click) == m.sel, "the preview wins when two leads share a pin")
	m._input(click)
	check(G.follow == near and m.sel == 0 and m.open_[0][0] == near, "and can track it")
	m.free()
	m = Atlas.new({"show": far})
	g.ui.over.add_child(m)
	check(m.page == 1 and Atlas.WORLD[m.at_][0] == "lake", "or the page with everywhere, if it's far off")
	m.free()
	g.playing = true
	while page() != null: page().free()
	await press(JOY_BUTTON_BACK)
	var a: Atlas = page()
	await press(JOY_BUTTON_Y)
	a.look = Vector2(500, 200)
	var before_reset := Track.now()
	await press(JOY_BUTTON_X)
	check(a.look != Vector2(500, 200) and a.sel == 1 and Track.now() == before_reset, "resetting the map keeps the preview without tracking it")
	var then: String = a.open_[a.sel][0]
	check(a.sel == 1 and then != near, "Y looks at another lead: " + then)
	await press(JOY_BUTTON_A)
	check(page() == a and Track.now() == then, "A tracks it, and the map stays open")
	await press(JOY_BUTTON_A)
	await frames(4)
	check(page() == null, "and then A folds it")
	await drawn()
	await clicks()
	await addresses()


## A mission that has him look at what he's drawn: that's in the middle of the paper when it opens, wherever he is and wherever the arrow points.
func drawn() -> void:
	var was: Dictionary = Extras.box("sides").duplicate(true)
	var stood := g.norb.position
	Extras.box("sides")["at"] = {"sd_echo": Sides.ON, "sd_hydrants": Sides.ON, "sd_lodge": Sides.ON}
	Extras.box("sides")["sd_echo"] = {"s": 7}
	Extras.box("sides")["sd_hydrants"] = {"f": {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1, "5": 1}}
	var studs := {}
	for i in SdLodge.STUDS.size(): studs[str(i)] = 1
	Extras.box("sides")["sd_lodge"] = {"st": studs}
	for id: String in ["sd_echo", "sd_hydrants", "sd_lodge"]:
		Track.pick(id)
		var f := Sides.frame()
		check(f.z > 0.0, "%s has something drawn on his map" % id)
		for at: Vector3 in [Vector3(20, 0, 30), Vector3(330, 0, 90), Vector3(-120, 0, 60)]:
			g.norb.position = at
			var m := Atlas.new()
			g.ui.over.add_child(m)
			await frames(4)
			var off := m.spot(f.x, f.y).distance_to(m.sheet.size / 2.0)
			check(off < 2.0 and is_equal_approx(m.k, f.z), "%s: the map opens on what he's drawn, from %s: %d off" % [id, at, roundi(off)])
			m.queue_free()
			await frames(2)
	g.norb.position = stood
	Extras.box("sides").clear()
	Extras.box("sides").merge(was)
	Track.pick(Track.STORY)


## A click goes on to the next line wherever it lands, on the words themselves too.
func clicks() -> void:
	var at := {"n": 0}
	(func() -> void:
		await g.talk([["Norb", "One."], ["Norb", "Two."]])
		at.n = 1).call()
	await frames(30)
	for i in 6:
		if at.n: break
		var where := g.ui.talk.get_global_rect().get_center()
		for down: bool in [true, false]:
			var e := InputEventMouseButton.new()
			e.button_index = MOUSE_BUTTON_LEFT
			e.position = where
			e.global_position = where
			e.pressed = down
			get_viewport().push_input(e)
		await frames(20)
	check(at.n == 1, "clicking on what he's saying goes on to the next line")
	if not at.n: g.ui.advanced.emit()


## With no arrow, every case in town is somewhere he can say in words, and find by a name on his map.
func addresses() -> void:
	var on := Streets.notes().map(func(n: Array) -> String: return n[2]) + Atlas.NOTES.pudding.map(func(n: Array) -> String: return n[2])
	var names := Streets.names().map(func(n: Array) -> String: return n[2])
	for k: String in Streets.ROWS: check(Streets.ROWS[k][0] in names, "%s is on his map" % Streets.ROWS[k][0])
	for k: String in Streets.LANES: check(Streets.LANES[k][0] in names, "%s is on his map" % Streets.LANES[k][0])
	check(Streets.on(82, 28) == "Maple Street" and Streets.on(12, 56) == "Gravy Boulevard" and Streets.on(124, 28) == "Fork Lane", "he knows what street he's on")
	check(Atlas.address(g.place, Vector3(79, 0, 28)) == "Sheriff, Maple Street", "and what building: " + Atlas.address(g.place, Vector3(79, 0, 28)))
	var bad_ := []
	for c: Dictionary in Cases.LIST:
		for q: Dictionary in c.get("stops", []) + [c]:
			var id := str(q.get("at", ""))
			var a: Variant = g.story.target(id) if q.get("place", "pudding") == "pudding" and ":" not in id else null
			if a == null: continue
			var who: Person = g.place.folk.get(id.substr(1)) if id.begins_with("@") else null
			if who and who.has_meta("home"): a = who.get_meta("home")[0] # out for a walk, till somebody wants them
			for t: Array in Clients.SPOTS: if t[0] == c.id and "@" + str(t[2]) == id: a = t[3] # always walking, but he waits there for this
			var said := Atlas.address(g.place, a)
			if said == "" or said == "A house": bad_.append("%s: %s" % [c.id, id])
			for s: String in names if "across" not in str(q.get("hint", "")) else []: # and the hint doesn't say it's on another
				if s in str(q.get("hint", "")) and not s in said and not names.any(func(b: String) -> bool: return b != s and b in str(q.hint)): bad_.append("%s: \"%s\" but it's %s" % [c.id, q.hint, said])
	check(bad_.is_empty(), "every case in town has an address, and the hint agrees: " + "\n".join(bad_))
	var known: GDScript = load("res://tests/known.gd")
	var old: Array = known.wrong(known.live(g.place)) + known.astray(known.away(g.place))
	check(old.is_empty(), "and it's written down for when he's in the basement (if not, run known.tscn with --write): " + "\n".join(old))
	var town: Place = g.places.pudding
	var ids := Cases.LIST.map(func(c: Dictionary) -> String: return c.id).filter(func(k: String) -> bool: return Track.where(k) == "pudding" and not str(Cases.next(k).at).begins_with("@")) # people go for walks
	var up := ids.map(func(k: String) -> String: return Atlas.word(k))
	await g.go("basement", "stairs")
	g.places.erase("pudding")
	var off_ := range(ids.size()).filter(func(i: int) -> bool: return Atlas.word(ids[i]) != up[i]).map(func(i: int) -> String: return "%s: %s, not %s" % [ids[i], Atlas.word(ids[i]), up[i]])
	check(off_.is_empty() and "Pudding Falls" not in up, "The Files name the same places down there: " + "\n".join(off_))
	var fridge := Atlas.whereabouts("", "pudding", "tenders")
	check(fridge == "Home. Up the stairs.", "and what's in the kitchen is only up the stairs: " + fridge)
	g.places["pudding"] = town
	await g.go("pudding", "busstop")
	g.ui.fade(0.0, 0.0)


## The arrow points straight at the thing, walls or no walls, and turns no more than he moves. It can be turned off, and then there's the map.
func arrow() -> void:
	await g.go("pudding", "busstop")
	g.ui.fade(0.0, 0.0)
	await read_on()
	var off := ""
	var most := 0.0
	var walked := 0.0
	for id: String in ["up", "lanepad", "farmsign", "busstop"]:
		if not g.place.things.has(id): continue
		var at: Vector3 = g.story.target(id)
		var was := Vector2.ZERO
		for i in 40:
			var l := g.ui.points(at)
			var d: Vector2 = l[1]
			if d != Vector2.ZERO:
				var line := g.stage.to_screen(at) - (l[0] as Vector2)
				if line.length() > 1.0 and absf(d.angle_to(line)) > 0.02: off = id
				if was != Vector2.ZERO: most = maxf(most, absf(d.angle_to(was)))
			was = d
			var from := g.norb.position
			stick(Vector2.from_angle(i * 0.3))
			await frames(4)
			walked += from.distance_to(g.norb.position)
	stick(Vector2.ZERO)
	check(off == "", "the arrow points straight at the thing " + off)
	check(most < 0.2 and walked > 5.0, "and doesn't jump about: %.3f in %.1f m" % [most, walked])
	check(UI.arrowed(), "there is one, to begin with")
	g.errand = ["farm", "townsign", "there"]
	Settings.arrow = false
	check(not UI.arrowed(), "it can be turned off")
	var m := Atlas.new()
	g.ui.over.add_child(m)
	check(m._aim() != "" and g.story.target(m._aim()) != null, "and the map still says where to go: " + m._aim())
	m.free()
	g.errand = []
	await g.go("bk_woods", "in")
	g.ui.fade(0.0, 0.0)
	await read_on()
	check(UI.arrowed() != Atlas.mapped("bk_woods"), "where there's no map of all that yet, it's still there")
	Settings.arrow = true
	await g.go("pudding", "busstop")
	g.ui.fade(0.0, 0.0)
	await read_on()


## The buttons along the bottom: there while they're new, gone once he knows them, and back when he stands about.
func hinted() -> void:
	await jump("sheriff")
	G.flags["files"] = true
	G.extra.erase("hints")
	Hints._on = "" # not in between two of them, from walking about before
	G.seconds = 10.0
	await frames(30)
	check(g.ui.hint_box.modulate.a == 1.0 and "pockets" in Hints.line(g) and "run" in Hints.line(g), "a new game says what the buttons do")
	for i in Hints.ENOUGH:
		await press(JOY_BUTTON_Y)
		await press(JOY_BUTTON_B)
	await frames(5)
	check(not "pockets" in Hints.line(g) and "run" in Hints.line(g), "and stops, for the ones he's used: " + Hints.line(g))
	G.extra.erase("hints")
	G.seconds = 5000.0
	Hints._idle = 0.0
	Hints._help = 0.0
	await frames(60)
	check(g.ui.hint_box.modulate.a == 0.0, "a save that's well along has none")
	await frames(700)
	check(g.ui.hint_box.modulate.a == 1.0 and "files" in Hints.line(g), "they come back when he stands about")
	stick(Vector2(1, 0))
	await frames(330)
	stick(Vector2.ZERO)
	check(g.ui.hint_box.modulate.a == 0.0, "and go once he's off again")
	Settings.hints = 1
	await frames(60)
	check(g.ui.hint_box.modulate.a == 1.0, "or always")
	g.pause()
	await frames(10)
	check(g.ui.hint_box.modulate.a == 0.0, "but not over the pause menu")
	await press(JOY_BUTTON_B)
	await frames(120)
	check(g.ui.hint_box.modulate.a == 1.0 and g.ui.hints.modulate.a == 1.0, "and with their words when he's back from it")
	Settings.hints = 2
	await frames(800)
	check(g.ui.hint_box.modulate.a == 0.0, "or never")
	Settings.hints = 0


## The squares in the corner: each one says what it does, it's true, and it steps back once it's been read.
func moods() -> void:
	await jump("sheriff")
	G.extra.erase("hints")
	G.fizz = 1.0
	G.nerve = 1.0
	G.sun = 0.4
	Moods._for = {}
	await frames(60)
	var row := func(id: String) -> Array:
		var l := Moods.now(g).filter(func(m: Array) -> bool: return m[0] == id)
		return l[0] if not l.is_empty() else []
	check(not row.call("sun").is_empty() and "fizz" in Moods.small("sun"), "a bit of sun says what it does")
	var small: Label = g.ui.moods.get_child(0).get_child(0).get_child(1)
	check(g.ui.moods.get_global_rect().end.x <= g.size.x - 19.0, "and none of it goes off the edge: %s" % g.ui.moods.get_global_rect())
	check(small.visible and small.text == Moods.small("sun", "\n"), "the corner says so while it's new: " + small.text)
	stick(Vector2(1, 0))
	for i in 7:
		G.sun = 0.4
		await frames(90)
	Hints._help = 0.0
	G.sun = 0.4
	await frames(40)
	check(not small.visible, "and then it's only the name")
	stick(Vector2.ZERO)
	await explained()
	G.sun = 0.0
	G.looks["pants"] = "" # he has somebody else's on, that morning
	var plain := [Moods.running(), Traits.bores(), Traits.people(), Traits.noticed(), Traits.pace(true, false)]
	check(plain[0] == 1.0, "nothing's up with him, and nothing changes")
	for q: Array in [["sun", 0, 1], ["damp", 0, 1], ["nerve", 1, -1], ["pants", 2, 1], ["cow", 3, -1], ["foil", 2, -1]]: # [mood, what it changes, more or less]
		G.sun = 1.0 if q[0] == "sun" else 0.0
		G.nerve = 0.0 if q[0] == "nerve" else 1.0
		g._damp = 1.0 if q[0] == "damp" else 0.0
		G.looks["pants"] = "wrong" if q[0] == "pants" else ""
		G.looks["hat"] = q[0] if q[0] in ["cow", "foil"] else "fedora"
		var is_ := [Moods.running(), Traits.bores(), Traits.people(), Traits.noticed(), Traits.pace(true, false)]
		var ok: bool = not row.call(q[0]).is_empty()
		for i in 5: ok = ok and (signf(is_[i] - plain[i]) == (q[2] if i == q[1] else 0)) and absf(is_[i] / plain[i] - 1.0) < 0.26
		check(ok, "it does what it says, a little, and nothing else: " + q[0])
	G.nerve = 1.0
	g._damp = 0.0
	for k: String in ["pants", "hat"]: G.looks.erase(k)
	G.fizz = 0.0
	check(not row.call("dry").is_empty() and "slow, can't run" in row.call("dry")[1], "out of fizz says he's slow and can't run")
	G.fizz = 0.3
	check(not row.call("fizz").is_empty() and row.call("dry").is_empty(), "low on fizz is only a warning")
	G.fizz = 1.0
	for k: String in ["hat", "coat", "pants"]:
		G.looks[k] = {"hat": "cow", "coat": "beige", "pants": "wrong"}[k]
	check(Moods.now(g).all(func(m: Array) -> bool: return Moods.small(m[0]) != ""), "every one of them has its words")
	for k: String in ["hat", "coat", "pants"]: G.looks.erase(k)
	for s: Dictionary in g.story.steps:
		var beige: String = s.get("wears", {}).get("coat", "")
		if beige != "": check(beige == "beige", "the only coat with a mood is the beige one")
	Snacks.drink(g, "mile")
	if g.story.cases_open(): check(not row.call("snack").is_empty() and "faster" in Moods.small("snack") and "min left" in Moods.small("snack"), "a snack's power is up there while it lasts: " + Moods.small("snack"))
	G.extra.erase("snacks")
	g.bark("I'm nearly out of fizz.")
	await frames(2)
	check(g.ui.heads.is_visible_in_tree() and g.ui.barks.size() == 1, "words over his head show")
	g.pause()
	await frames(3)
	check(not g.ui.heads.visible, "and not through the pause menu")
	var m: Mini.Menu = page()
	for i in m.rows.size():
		if m.rows[i][0] is String and m.rows[i][0] == "How he's doing": m.rows[i][1].call()
	await frames(3)
	check(page() is Moods.Page and Moods.DAILY.all(func(q: Array) -> bool: return page().l.any(func(w: Array) -> bool: return w[0] == q[0])), "the pause menu has a page with all the everyday ones")
	await press(JOY_BUTTON_B)
	check(page() == m, "and back leads to the menu")
	await press(JOY_BUTTON_B)
	await frames(3)
	check(not get_tree().paused, "and out")
	check(g.ui.heads.visible, "and what he was saying is back")
	# the last room: he can't rest or eat in there, so it isn't held against him, and nothing tells him to
	await jump("audit")
	for i in 10: # the chapter's title is up, and then they talk
		if g.busy == 0 and not g.story._busy_enter: break
		await press(JOY_BUTTON_A)
		await frames(60)
		await read_on()
	G.nerve = 0.0
	G.fizz = 0.2
	await frames(60)
	check(G.place == "audit" and g.busy == 0, "he's let go of in the last room")
	check(g.ui.moods.get_child_count() == 0, "nothing in the corner in there")
	check(Moods.bores() == 1.0, "and he explains as well as ever")
	G.nerve = 1.0
	G.fizz = 1.0


## The controls page, from the top of Settings: what's on it, moving things about, and putting them back.
func buttons() -> void:
	await press(JOY_BUTTON_A)
	await frames(3)
	check(page() is ButtonsPage, "the controls are at the top of settings")
	var p: ButtonsPage = page()
	for a: String in Controls.KEYS:
		check(a in ButtonsPage.WALK or ButtonsPage.LIST.any(func(l: Array) -> bool: return l[0] == a), "the controls page has " + a)
	while ButtonsPage.LIST[p.row][0] != "sneak": await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	check(p.asking, "A asks for the new button")
	await press(JOY_BUTTON_DPAD_LEFT)
	check(p.asking, "the d-pad can't be had")
	await press(JOY_BUTTON_X)
	check(not p.asking and Controls.button("sneak", 1) == JOY_BUTTON_X and Controls.button("lecture", 1) == JOY_BUTTON_B, "sneak moves to X, and what was there gets B")
	check(Controls.button("back", 1) == JOY_BUTTON_B and Controls.called("sneak", 1) == "X", "B still goes back, and the words on screen follow")
	var e := InputEventJoypadButton.new()
	e.button_index = JOY_BUTTON_X
	e.pressed = true
	check(e.is_action_pressed("g_sneak") and not e.is_action_pressed("g_lecture"), "X does it")
	Controls.put("use", 1, JOY_BUTTON_Y)
	Controls.put("run", 1, JOY_BUTTON_LEFT_SHOULDER)
	Controls.put("sneak", 0, KEY_SPACE)
	var on := {}
	for a: String in Controls.KEYS:
		if Controls.button(a, 1) >= 0 and a not in Controls.PAGES:
			check(not on.has(Controls.button(a, 1)), a + " has a button to itself")
			on[Controls.button(a, 1)] = a
	var k := InputEventKey.new()
	k.physical_keycode = KEY_SPACE
	k.pressed = true
	check(k.is_action_pressed("g_sneak") and not k.is_action_pressed("g_use"), "a spare key goes to whoever asks for it")
	k.physical_keycode = KEY_ENTER
	check(k.is_action_pressed("g_use"), "Enter always works")
	var mine: Dictionary = Settings.buttons.duplicate(true)
	for q: Array in [["back", 1, JOY_BUTTON_A], ["sneak", 1, JOY_BUTTON_A], ["back", 0, KEY_E], ["pause", 0, KEY_M], ["use", 1, JOY_BUTTON_B], ["bag", 1, JOY_BUTTON_RIGHT_SHOULDER]]:
		Controls.reset()
		Controls.put(q[0], q[1], q[2])
		check(Controls.button(q[0], q[1]) == q[2], "%s goes where it's put" % q[0])
		for a: String in Controls.KEYS:
			for b: String in Controls.KEYS:
				if a < b and Controls._clash(a, b) and Controls.button(a, q[1]) >= 0:
					check(Controls.button(a, q[1]) != Controls.button(b, q[1]) or [a, b] == ["back", "pause"], "with %s moved, %s and %s aren't on one button" % [q[0], a, b])
	Settings.buttons = mine
	Settings.save()
	Settings._ready()
	Controls.set_up()
	check(Controls.button("sneak", 1) == JOY_BUTTON_X, "it's kept for next time")
	while p.row != ButtonsPage.LIST.size(): await press(JOY_BUTTON_DPAD_DOWN)
	for i in 2: await press(JOY_BUTTON_Y)
	check(Controls.button("sneak", 1) == JOY_BUTTON_B and Controls.button("use", 1) == JOY_BUTTON_A and Settings.buttons.is_empty(), "and it can all be put back")
	await press(JOY_BUTTON_B)
	await frames(3)


## Start works anywhere, and nothing goes on without him.
## Every painting's there, everything on the walls has its words, and every case has its sticker.
func paintings() -> void:
	for c: Dictionary in Cases.LIST:
		check(Post.LIST.has(c.id), "a front page for " + c.id)
	for id: String in Post.LIST:
		var q: Array = Post.LIST[id]
		check(Kit.post_bold.get_string_size(q[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 34).x < 824 and Kit.post_italic.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x < 824 and Kit.post.get_multiline_string_size(q[2], HORIZONTAL_ALIGNMENT_LEFT, 421, 26).y <= 236, "the paper about %s fits" % id)
	for id: String in Story.ODDITIES:
		check(Photos.REPLIES.has(id), "what the forum says about " + id)
	for who: String in Photos.SAYS:
		check(Photos.SAYS[who] == "" or Cast.LOOKS.has(who), who + " can be photographed")
	var im := Image.create(200, 160, false, Image.FORMAT_RGB8)
	Photos.keep(im, "duckpond")
	check(Photos.tex("duckpond") != null, "a photo is kept")
	for i in Photos.KEEP + 3:
		Photos.keep(im, "own~%015d~pudding~Mom" % i)
	check(Photos.own().size() == Photos.KEEP and Photos.tex("own~%015d~pudding~Mom" % 1) == null, "only the newest photos of nothing much are kept")
	check(Photos.words(Photos.own()[0])[0] == "Mom", "whose photo it is")
	G.wipe()
	check(Photos.own().is_empty(), "somebody else's photos aren't his")
	check(Sitters.strangers().is_empty(), "everybody has a picture, or a line in sitters.gd: %s" % [Sitters.strangers()])
	var left := Sitters.unpainted()
	check(left.size() <= Sitters.WAITING, "nobody new is without a picture: %d still to be painted, and no more than %d may be. %s" % [left.size(), Sitters.WAITING, left if left.size() < 20 else ""])
	for l: Dictionary in [ConCon.suit(), Shower.bare(), Cast.NORB.merged({"coat": "b8a684"}, true), Cast.NORB.merged({"coat": "16161c", "hat": ""}, true), Cast.NORB.merged({"hat": "nightcap", "top": "5a78b0"}, true), Cast.NORB.merged({"hat": "cow"}, true), Cast.NORB.merged({"hat": "fishbowl"}, true)]:
		check(Art.face("Norb", l) != null, "a picture of him in " + Art.norb(l))
	check(Art.face("Dad", Extras.table("LOOKS")["Dad, Hatless"]) != Art.face("Dad", Cast.LOOKS["Dad"]), "he has no hat on in his picture when he hasn't got it on")
	for id: String in Prints.LIST:
		var q: Array = Prints.LIST[id]
		check(ResourceLoader.exists("res://art/%s.webp" % id), "the picture of " + id)
		check(q[6] != "", "his words about " + id)
		check(Prints.rough(id) != "", "where to look for " + id)
		check(Atlas.WORLD.any(func(p: Array) -> bool: return p[0] == q[1]) or PutUp.BEHIND.has(q[1]), "he can go back for " + id)
	var home := Prints.LIST.keys().filter(func(id: String) -> bool: return Prints.LIST[id][1] == "basement" or Prints.rough(id).begins_with("Upstairs"))
	check(home.size() <= 3, "no more than three things to read at home, and there are %d" % home.size())
	for who: String in Art.FACES:
		check(Art.face(who, Cast.look(who)) != null, "the face of " + who)
	for h: Array in Loot.HATS: # there was a fedora under all of them, once
		var worn := Cast.NORB.merged({"hat": h[0]}, true)
		check(Art.face("Norb", worn) == Art.pic("face-norb" if h[0] == Cast.NORB.hat else "face-" + Art._painted("hat", h[0]) if Art._painted("hat", h[0]) != "" else "face-norb-bare"), "one hat at a time: " + h[0])
	_worn()
	_thin()
	for l: Array in Art.VIEWS.values() + [Art.SPOTS.values()]:
		for v: String in l: check(Art.pic("go-" + v) != null, "the view " + v)
	for c: Dictionary in Cases.LIST:
		check(Art.CASES.get(c.id, c.get("sticker", "")) in Art.STICKERS, "a sticker for " + c.id)


## Whatever's see-through has to be drawn after the outlines, which copy the picture as it was before (Stage). Otherwise it's never seen.
func _thin() -> void:
	var dirs := ["res://", "res://extras/"]
	for d: String in dirs:
		for f: String in DirAccess.get_files_at(d):
			if not f.ends_with(".gd"): continue
			var l := FileAccess.get_file_as_string(d + f).split("\n")
			for i in l.size():
				if not ".transparency = BaseMaterial3D.TRANSPARENCY_ALPHA" in l[i]: continue
				var late := false
				for near: String in l.slice(maxi(0, i - 7), i + 8):
					if ".render_priority = " in near and int(near.get_slice(".render_priority = ", 1)) > 100: late = true
				check(late, "%s, line %d: what's see-through is drawn after the outlines" % [f, i + 1])


## Every hat, hairdo and beard in the game can be seen. A bucket hat nobody had made left eight people bareheaded.
func _worn() -> void:
	var src := FileAccess.get_file_as_string("res://person.gd")
	src = src.left(src.find('look.get("wears"')) # what a sock wears is no hairdo for anybody else
	var all: Dictionary = Cast.LOOKS.duplicate()
	var more: Dictionary = Extras.table("LOOKS")
	for who: String in more:
		if more[who] is Dictionary and more[who].has("skin"): all[who] = more[who]
	for who: String in all:
		var l: Dictionary = all[who]
		if l.get("hat", "") != "":
			var m := Kit.Mesher.new()
			var p := Person.new()
			p.look = l
			p._hat(m, l.hat, 0.27)
			check(not m.v.is_empty(), "%s has a hat you can see: %s" % [who, l.hat])
			p.free()
		for k: String in ["hair_style", "beard"]:
			if l.get(k, "") is String and not l.get(k, "") in ["", "none", "bald"]: check(src.contains('"%s":' % l[k]), "%s has a %s you can see: %s" % [who, k, l[k]])


func pausing() -> void:
	g.talk([["Norb", "One."], ["Norb", "Two."]])
	await frames(30)
	await press(JOY_BUTTON_START)
	check(get_tree().paused and page() is Mini.Menu, "start pauses a conversation")
	check(not page().rows.any(func(q: Array) -> bool: return q[0] is String and q[0] == "Title screen"), "and doesn't offer the title screen halfway through")
	var line: String = g.ui.talk_text.text
	var history := Said.lines.duplicate()
	Said.note("Norb", "One more thing.\n".repeat(24), UI.TEXT)
	var log_page := Said.new({"back": g._shut})
	g.ui.over.add_child(g._awake(log_page))
	await frames(3)
	check(log_page.heights.back() > Said.WINDOW.y and log_page.paper.clip_contents, "a speech taller than the page has a scrolling window")
	log_page.up = 100000
	log_page.step(0)
	check(is_equal_approx(log_page.up, log_page.tall - Said.WINDOW.y), "scrolling stops at the oldest line")
	await press(JOY_BUTTON_B)
	await frames(3)
	Said.lines = history
	await frames(200)
	check(g.ui.talk_text.text == line, "nobody talks while it's paused")
	await press(JOY_BUTTON_B)
	await frames(4)
	check(not get_tree().paused and g.ui.talk.visible, "and it carries on")
	await read_on()
	await frames(10)
	check(g.busy == 0, "to the end")
	var long: Array = []
	for i in 12: long.append(["Norb", "This one goes on for quite a while, and so does the next. And the one after THAT."])
	g.talk(long)
	await frames(30)
	var hold := InputEventJoypadButton.new()
	hold.button_index = JOY_BUTTON_A
	hold.pressed = true
	Input.parse_input_event(hold)
	await frames(260)
	check(g.busy == 0, "holding the button hurries a talk along")
	hold = hold.duplicate()
	hold.pressed = false
	Input.parse_input_event(hold)
	await frames(4)
	check(Recall.open(g), "he can ask where he was")
	await press(JOY_BUTTON_START)
	check(page().rows.any(func(q: Array) -> bool: return q[0] is String and q[0] == "Where was I?"), "and it's in the pause menu")
	await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	await frames(30)
	check(page() is Recall.Page, "it opens")
	await press(JOY_BUTTON_A)
	await frames(6)
	check(page() is Mini.Menu, "and shuts")
	await press(JOY_BUTTON_B)
	await frames(4)
	g.play(Mini.Timing.new({"title": "T", "rounds": [["a", 0.2, 1.0]]}))
	await frames(90)
	var m := page() as Mini.Timing
	await press(JOY_BUTTON_START)
	check(get_tree().paused, "start pauses a small game")
	var was := m.pos
	await frames(120)
	check(m.pos == was, "and the needle waits")
	await press(JOY_BUTTON_B)
	await frames(4)
	check(not get_tree().paused and page() == m, "B goes back to the small game")
	await press(JOY_BUTTON_START)
	await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	await frames(120)
	check(not get_tree().paused and page() == null and g.busy == 0, "and it can be skipped")
	# quitting while he's still looking at what he found
	var many := func() -> int: return G.finds.values().reduce(func(a: int, b: int) -> int: return a + b, 0) + G.owned.size()
	var had: int = many.call()
	var drawer := ""
	for id: String in g.place.things:
		if g.place.things[id].has("kind") and Loot.full(g.place, id) and not Loot.inside(g.place, id).is_empty(): drawer = id
	if drawer != "":
		var list := Loot.inside(g.place, drawer)
		g.story._rummage(drawer)
		await frames(5)
		check(int(many.call()) == had + list.size() and G.due and G.saved().get("looked", {}).has("got_%s_%s" % [g.place.key, drawer]) == false, "what he found is his before the page shuts, and quitting there puts it back in the drawer")
		await frames(200)
		await press(JOY_BUTTON_A)
		await frames(40)
		await read_on()
		await frames(10)
		check(int(many.call()) == had + list.size(), "and he only gets it once")


func small_games() -> void:
	var score := [-1.0]
	var run := func(m: Mini) -> void:
		score[0] = -1.0
		m.set_meta("once", true) # however it went, that's it
		score[0] = await g.play(m)
	run.call(HandsOn.play("rig", {"at": 64.0, "from": 22.0}))
	for i in 3600:
		var m := page() as HandsOn.Rig
		if m == null or m.ended:
			break
		if m.part == 0: stick(Vector2(clampf((64.0 - m.dial) * 0.5, -1, 1), 0))
		else: stick(((m.spot() - m.h) * Vector2(1, -1) * 2.0).limit_length(1.0))
		await frames(1)
	stick(Vector2.ZERO)
	await frames(110)
	check(score[0] == 1.0, "the radio can be tuned and held up with the stick")
	run.call(Mini.Radio.new({"free": true}))
	await frames(60)
	await press(JOY_BUTTON_B)
	await frames(10)
	check(score[0] == 1.0 and g.busy == 0, "a radio with nothing on it can be left")
	run.call(Mini.Eyes.new())
	await frames(60)
	check(g.ui.way_out.visible, "it says there's a way out")
	await press(JOY_BUTTON_B)
	await frames(4)
	var out := page() as Mini.Menu
	check(get_tree().paused and out != null and out.rows[1][0] == "Skip this bit", "back leads out of a small game")
	if out and out.rows.size() > 1 and out.rows[1][0] == "Skip this bit":
		out.rows[1][1].call()
		await frames(200)
	check(score[0] >= 0.0 and g.busy == 0 and not get_tree().paused and not g.ui.way_out.visible, "and he's back where he was")
	run.call(Mini.Eyes.new())
	var t := 0
	for i in 3600:
		var m := page() as Mini.Eyes
		if m == null or m.ended:
			break
		t = i
		stick((-m.gaze / 60.0).limit_length(1.0) if i % 24 > 8 else Vector2.ZERO) # a slow hand
		await frames(1)
	stick(Vector2.ZERO)
	await frames(110)
	check(score[0] == 1.0, "eye contact can be held, in %d seconds" % (t / 60))
	run.call(Mini.Timing.new({"title": "T", "rounds": [["a", 0.2, 1.0], ["b", 0.1, 1.2]]}))
	for i in 1200:
		var m := page() as Mini.Timing
		if m == null or m.ended:
			break
		if m.pause <= 0.0 and absf(m.at() - m.spot()) < 0.03:
			await press(JOY_BUTTON_A)
		await frames(1)
	await frames(110)
	check(score[0] == 1.0, "the needle can be stopped in the green")
	run.call(Mini.Bowl.new())
	for i in 4000:
		var m := page() as Mini.Bowl
		if m == null or m.ended:
			break
		if (m.state == 0 and absf(m.aim) < 0.02) or (m.state == 1 and m.power > 0.95):
			await press(JOY_BUTTON_A)
		await frames(1)
	await frames(110)
	check(score[0] >= 0.5, "three frames of bowling finish, score %s" % score[0])


## One that went badly can be had again, there and then, and it's the better go that counts.
func another() -> void:
	var score := [-1.0]
	var run := func() -> void: score[0] = await g.play(Mini.Timing.new({"title": "A TEST", "rounds": [["Now.", 0.2, 1.0], ["Now.", 0.2, 1.0]]}))
	run.call()
	await frames(60)
	page().end(0.5)
	await frames(60)
	check(page() is Mini.Menu and page().has_meta("again") and score[0] < 0.0, "a small game that went badly offers another go")
	await press(JOY_BUTTON_A)
	await frames(60)
	check(page() is Mini.Timing, "and it's the same one again")
	page().end(0.0)
	await frames(60)
	await press(JOY_BUTTON_B)
	await frames(6)
	check(score[0] == 0.5 and g.busy == 0 and page() == null, "back is good enough, and the better go counts")
	run.call()
	await frames(60)
	page().end(1.0)
	await frames(100)
	check(score[0] == 1.0 and page() == null and Juice.best("A TEST") == 100, "one that went well is over, and remembered")
	Juice.bests().erase("A TEST")


## A few misses at a small game, and there's help to be had with that one, for as long as he likes.
func helped(run: Callable) -> void:
	var timing := func() -> Mini: return Mini.Timing.new({"title": "A TEST", "rounds": [["Now.", 0.2, 1.0], ["Now.", 0.2, 1.0]]})
	Settings.level = 1
	run.call(timing.call())
	await frames(100)
	var m := page() as Mini.Timing
	var plain := m.wide()
	check(not g.can_help(m), "nobody's offered help before he's missed anything")
	for i in 4: Sound.play("bonk")
	await frames(130)
	check(g.can_help(m), "after a few misses there's help to be had")
	await press(JOY_BUTTON_START)
	await frames(4)
	var menu := page() as Mini.Menu
	var row := range(menu.rows.size()).filter(func(i: int) -> bool: return menu.rows[i][0] is Callable and str(menu.rows[i][0].call()).begins_with("Extra help"))
	check(row.size() == 1, "and it's in the pause menu")
	menu.go(row[0], 1)
	menu.rows[0][1].call()
	await frames(4)
	check(Settings.helping and m.wide() > plain * 1.2 and Settings.level == 1, "it makes the green wider, and leaves the challenge he chose alone")
	m.end(0.2)
	await frames(4)
	check(not Settings.helping, "it goes when the game does")
	run.call(timing.call())
	await frames(60)
	check(Settings.helping, "and it's there for his next go at it")
	check(g.can_help(page()), "and so's the way to turn it off, before he's pressed anything")
	g.lend_hand(page(), false)
	check(not Settings.helping, "until he turns it off")
	page().end(1.0)
	await frames(100)
	for late: Mini in [Mini2.Mow.new({}), ConGames.Tote.new({}), ConGames.Aisle.new({}), CandleGames.Hide.new({}), Trouble.Fuses.new({})]: # the ones worked out when they begin
		if not late.teach().is_empty(): G.flags[Mini.How.key(late.teach())] = true # he's read how it's played
		run.call(late)
		await frames(60)
		var had: Variant = late.get("left")
		g.lend_hand(late, true)
		g.lend_hand(late, false)
		g.lend_hand(late, true)
		await frames(10)
		check(Settings.helping and (late is not Mini2.Mow or late.left > had + 15.0 and late.left < had + 25.0), "help halfway through one that was worked out when it began")
		g.lend_hand(late, false)
		late.end(1.0)
		await frames(100)
	run.call(Mini2.Pairs.new({}))
	await frames(60)
	check(not Settings.helping and not g.can_help(page()), "and only for that one")
	page().end(1.0)
	await frames(100)

## His bicycle (extras/bike.gd): putting it together, and getting on, about and off it, with a thumb.
func wheels() -> void:
	await jump("after")
	G.flags["files"] = true
	await g.go("pudding", "porch")
	await read_on()
	var fix := Bike.Fix.new()
	g.play(fix)
	await frames(60)
	for k: String in fix.PARTS:
		for to: Vector2 in [fix.at[k], fix.PARTS[k][1]]:
			for i in 200:
				var off: Vector2 = to - fix.hand
				if off.length() < 14.0: break
				stick(off.normalized())
				await frames(1)
			stick(Vector2.ZERO)
			await frames(2)
			await press(JOY_BUTTON_A)
	check(fix.stage_ == 1, "three parts go where they belong, with a stick and a button")
	for i in 300:
		if fix.stage_ != 1: break
		stick(Vector2.from_angle(i * 0.25))
		await frames(1)
	check(fix.stage_ == 2, "round and round winds the chain on")
	for i in 60:
		if fix.ended: break
		stick(Vector2(0, 1 if i % 2 else -1))
		await frames(4)
	stick(Vector2.ZERO)
	check(fix.ended, "and up and down pumps the tire")
	await frames(100)
	for i in 6: # and somebody always wants a word
		await read_on()
		if page() == null and g.busy == 0: break
		await press(JOY_BUTTON_B)
		await frames(20)
	G.cases[Bike.CASE] = -1
	await frames(40)
	check(Bike.built() and g.place.things.has(Bike.THING), "then it's there")
	var road := g.place.nearest_free(Vector3(46.0, 0, 40.0))
	var again := func() -> void: # on the road, sitting on it
		await read_on()
		Bike.get_off(g)
		g.norb.position = road
		Bike._put_at(g.place, road, PI / 2)
		Bike._show(g.place)
		await frames(3)
		await press(JOY_BUTTON_A)
	var alone := func(n: int) -> void: # he brakes for a car, and goes round people, and this is about how fast he goes
		for i in n:
			for q: Variant in g.place.folk.values() + g.life.crew.map(func(c: Dictionary) -> Variant: return c.get("p")):
				if is_instance_valid(q) and q is Person and q != g.norb and q.position.distance_to(g.norb.position) < 6.0: q.position.z += 12.0
			for c: Dictionary in g.life.cars:
				if is_instance_valid(c.n): c.n.queue_free()
			g.life.cars.clear()
			await frames(1)
	await again.call()
	check(Bike.on and g.norb.pose == "ride", "A gets on")
	var from := g.norb.position
	stick(Vector2(0.707, 0.707))
	await alone.call(75)
	check(Bike.speed > 6.5 and g.norb.position.distance_to(from) > 3.5, "a push of the stick and he's off: %.1f m/s" % Bike.speed)
	Extras.box("trouble")["next"] = G.seconds + 9000.0 # with something going on in the street he'd forget he's tired
	Trouble.ev = {}
	Wind.reset()
	Input.action_press("g_run")
	await alone.call(40)
	check(Bike.speed > 8.5 and Wind.left < 1.0, "stood on the pedals it's faster, and it's work")
	Wind.left = 0.0
	Wind.spent = true
	await alone.call(40)
	check(Bike.on and Bike.speed > 6.0 and Bike.speed < 8.0, "out of breath, he sits down and it goes on rolling")
	Input.action_release("g_run")
	Wind.reset()
	await press(JOY_BUTTON_X)
	check(Bike.on and g.norb.pose == "ride", "X is the bell")
	stick(Vector2.ZERO)
	await frames(75)
	check(Bike.speed == 0.0, "let go, and it stops")
	g._map()
	await frames(20)
	var held := Bike.on
	await press(JOY_BUTTON_B)
	await frames(20)
	check(held and Bike.on and g.busy == 0, "he can look at a map without getting down")
	await press(JOY_BUTTON_B)
	check(not Bike.on and g.norb.pose != "ride" and g.place.things.has(Bike.THING), "B gets off, and there it stands")
	await again.call()
	g.lock()
	await frames(2)
	check(not Bike.on, "he's off it for anything that wants him")
	g.loose()
	await again.call()
	g.story.now["tick"] = func(_dt: float) -> void: pass
	await frames(2)
	check(not Bike.on and Bike.why(g) != "", "and there's no riding away from anybody")
	g.story.now.erase("tick")
	var door: Vector3 = g.place.doors.filter(func(d: Dictionary) -> bool: return d.id == "frontdoor")[0].at
	await again.call()
	g.norb.position = g.place.nearest_free(door + Vector3(0, 0, 2.2))
	Bike.head = PI
	stick(Vector2(0.707, -0.707)) # north
	for i in 90:
		if not Bike.on: break
		await frames(1)
	await frames(20)
	stick(Vector2.ZERO)
	check(not Bike.on and g.place.room_of(g.norb.position) >= 0 and g.place.room_of(g.place.things[Bike.THING].at) < 0, "it's left outside")
	await again.call()
	stick(Vector2(0.707, 0.707))
	await frames(90)
	G.save(true)
	stick(Vector2.ZERO)
	var here := g.norb.position
	G.restore()
	await g.go(G.place, here)
	await frames(5)
	check(not Bike.on and g.place.things.has(Bike.THING) and (g.place.things[Bike.THING].at as Vector3).distance_to(here) < 6.0, "saved in the middle of the road, it's beside him")


## Holding a direction, holding the button, and the ways out, in games that each had their own idea of it.
## Running, and getting tired of it. He's on the spot: put back every step, so there's nothing to run into.
func winded() -> void:
	await jump("after")
	G.flags["files"] = true
	await g.go("pudding", "porch")
	Extras.box("trouble")["next"] = G.seconds + 9000.0 # with something going on in the street he'd forget he's tired
	await g.ui.fade(0.0, 0.0) # nobody else will, and he waits for the lights
	await read_on()
	var was := Settings.level
	var at := g.place.nearest_free(Vector3(40.0, 0, 37.2))
	var run := func(secs: float) -> Dictionary: # the slowest he went once he'd got going, and when he'd had enough
		var r := {"slow": 9.0, "spent": -1.0, "again": -1.0}
		var quiet := 0 # since somebody last wanted a word
		var ran := 0
		stick(Vector2(1, 0))
		Input.action_press("g_run")
		for i in int(secs * 60.0):
			g.norb.position = at
			await frames(1)
			if g.busy:
				if i % 10 == 0: await press(JOY_BUTTON_A)
				stick(Vector2(1, 0))
				quiet = 0
				if r.spent < 0.0: # he's had a rest: from the beginning, then
					ran = 0
					Wind.reset()
				continue
			quiet += 1
			ran += 1
			if quiet > 30: r.slow = minf(r.slow, g.norb.speed)
			if Wind.spent and r.spent < 0.0: r.spent = ran / 60.0
			if not Wind.spent and r.spent >= 0.0 and r.again < 0.0: r.again = ran / 60.0
		Input.action_release("g_run")
		stick(Vector2.ZERO)
		await frames(20)
		return r
	var undisturbed := func() -> void: # somebody always wants a word
		for i in 6:
			await read_on()
			if page() == null and g.busy == 0: return
			await press(JOY_BUTTON_B if i % 2 else JOY_BUTTON_A)
			await frames(20)
	for k in 4:
		Settings.level = k
		G.fizz = 1.0
		await undisturbed.call()
		Wind.reset()
		var r: Dictionary = await run.call(60.0)
		check(r.spent > 7.0 and r.spent < 18.0, "level %d: he's out of breath after %.1f s of running" % [k, r.spent])
		check(r.again > 0.0 and r.again - r.spent < 7.0, "level %d: and even walking on, he can run again %.1f s later" % [k, r.again - r.spent])
		check(r.slow > 2.4, "level %d: he's never slower than a walk, %.2f" % [k, r.slow])
		Wind.left = 0.0
		Wind.spent = true
		await frames(60 * 4)
		check(not Wind.spent and Wind.left > 0.6, "level %d: a short stop gets it back" % k)
		check(not g.norb.puffed, "level %d: and he stands up straight" % k)
		for what: String in ["tick", "trouble", "alarm"]: # whatever's after him, or has a clock on it
			Wind.left = 0.0
			Wind.spent = true
			if what == "tick": g.story.now["tick"] = func(_dt: float) -> void: pass
			if what == "trouble": Trouble.ev = {"kind": "none", "g": g, "at": g.place, "t": 0.0, "limit": 999.0, "nodes": [], "say": 0.0, "won": false, "q": []}
			var going := 9.0
			var quiet := 0
			stick(Vector2(1, 0))
			Input.action_press("g_run")
			for i in 60 * 20:
				if what == "alarm": g.alarm = 0.3
				g.norb.position = at
				await frames(1)
				if g.busy:
					if i % 10 == 0: await press(JOY_BUTTON_A)
					stick(Vector2(1, 0))
					quiet = 0
				else: quiet += 1
				if quiet > 60: going = minf(going, g.norb.speed)
			Input.action_release("g_run")
			stick(Vector2.ZERO)
			g.story.now.erase("tick")
			Trouble.ev = {}
			g.alarm = 0.0
			check(going > 4.2, "level %d: with %s going on he doesn't tire, %.2f" % [k, what, going])
			await frames(4)
			await undisturbed.call()
	await undisturbed.call()
	var walks: Array = []
	for f: float in [1.0, 0.0]: # out of fizz he's slow, he can't run, and it doesn't come back till he stops
		Wind.reset()
		G.fizz = f
		if f == 0.0: Input.action_press("g_run")
		var top := 0.0
		var quiet := 0
		stick(Vector2(1, 0))
		for i in 240:
			g.norb.position = at
			await frames(1)
			quiet = 0 if g.busy else quiet + 1
			if g.busy and i % 10 == 0: await press(JOY_BUTTON_A)
			stick(Vector2(1, 0))
			if quiet > 60: top = maxf(top, g.norb.speed)
		walks.append(top)
		Input.action_release("g_run")
	check(walks[1] > 1.5 and walks[1] < walks[0] * 0.75, "out of fizz he walks slower: %.2f, not %.2f" % [walks[1], walks[0]])
	check(Needs.dry and Moods.now(g).any(func(m: Array) -> bool: return m[0] == "dry"), "and it's up in the corner")
	stick(Vector2.ZERO)
	await undisturbed.call()
	await frames(60 * 17)
	check(not Needs.dry, "standing still a while is enough to go on: %.2f" % G.fizz)
	G.fizz = 1.0
	Settings.level = was
	Wind.reset()
	G.save(true)
	check(not FileAccess.get_file_as_string(G.PATH).contains('"wind"'), "breath isn't in the save")


func holding() -> void:
	var score := [-1.0]
	var run := func(m: Mini) -> void:
		score[0] = -1.0
		m.set_meta("once", true) # however it went, that's it
		score[0] = await g.play(m)
	var a := func(down: bool) -> void:
		var e := InputEventJoypadButton.new()
		e.button_index = JOY_BUTTON_A
		e.pressed = down
		Input.parse_input_event(e)
	run.call(Chores.play("mustard"))
	for i in 3000:
		var m := page() as Kitchen.Dip
		if m == null or m.ended:
			break
		a.call(m.state == "down" and m.t > 0.5 and m.deep < m.line - 0.01)
		await frames(1)
	a.call(false)
	await frames(110)
	check(score[0] == 1.0, "the last tender takes three dips, score %s" % score[0])
	run.call(Chores.play("stack"))
	for i in 6000:
		var m := page() as Mini2.Stack
		if m == null or m.ended:
			break
		if m.t > 1.0 and absf(m.x - m.top()[0]) < 8.0:
			await press(JOY_BUTTON_A)
		await frames(1)
	await frames(90)
	check(score[0] == 1.0, "nine tenders can be stacked, score %s" % score[0])
	run.call(Chores.play("dishes"))
	for i in 6000:
		var m := page() as HandsOn.Dishes
		if m == null or m.ended:
			break
		if m.noodle != Vector2.INF: stick((m.dish() + m.noodle - m.sponge) / 60.0)
		elif not m.bits.is_empty(): stick((m.dish() + m.bits[0][0] + Vector2(sin(m.t * 14.0) * 50.0, cos(m.t * 9.0) * 14.0) - m.sponge) / 30.0)
		else: stick(Vector2.ZERO)
		await frames(1)
	stick(Vector2.ZERO)
	await frames(100)
	check(score[0] == 1.0, "five dishes can be scrubbed, score %s" % score[0])
	run.call(Mini2.Pairs.new({}))
	await frames(60)
	var pairs := page() as Mini2.Pairs
	pairs.at_ = 0
	stick(Vector2(1, 0))
	await frames(4)
	check(pairs.at_ == 1, "a push of the stick is one card, not %d" % pairs.at_)
	await frames(46)
	stick(Vector2.ZERO)
	await frames(2)
	check(pairs.at_ > 3, "and held, it goes on along the cards")
	pairs.end(1.0)
	await frames(100)
	var mix := Snacks.Mix.new({})
	run.call(mix)
	await frames(60)
	mix.go()
	await press(JOY_BUTTON_A)
	await frames(60)
	check(mix.level < 0.05 and mix.n == 0, "a tap doesn't go on pouring by itself")
	a.call(true)
	await frames(40)
	check(mix.level > 0.1, "holding pours")
	a.call(false)
	await frames(3)
	check(mix.n == 1, "and letting go stops it")
	mix.end(1.0)
	await frames(100)
	var hat := Mlady.Tip.new({})
	run.call(hat)
	await frames(100)
	a.call(true) # before they've got there
	for i in 200:
		if hat.tip > 0.1: break
		await frames(1)
	check(hat.tip > 0.1, "the hat tips for anybody who comes along while he's holding it")
	a.call(false)
	await frames(3)
	check(hat.done_ and not hat.held, "and stops when he lets go")
	hat.end(1.0)
	await frames(100)
	await g.ui.fade(1.0, 0.1)
	run.call(Heist.Rope.new())
	await frames(60)
	check(g.ui.black.color.a < 0.05, "a small game between two places isn't played in the dark")
	page().end(1.0)
	await frames(100)
	await another()
	await helped(run)
	run.call(OddGames.Couch.new({"plan": OddGames.Couch.PLANS.keys()[0], "who": "Gus"}))
	await frames(60)
	await press(JOY_BUTTON_B)
	await frames(4)
	var out := page() as Mini.Menu
	check(get_tree().paused and out != null, "back leads out of the couch too")
	if out:
		out.rows[1][1].call()
		await frames(200)
	check(score[0] >= 0.0 and g.busy == 0, "and the couch is behind him")


## What counts is what he was told to try: any of the gnomes, and the pond from any side of it.
func photos() -> void:
	await jump("photos")
	var there := func(at: Vector3, with := "") -> void:
		g.norb.position = g.place.nearest_free(at)
		await frames(4)
		if with == "": g.photo()
		else: g.use(with)
		await frames(6)
		await read_on()
		for i in 600: # and he takes it again, properly
			if page() is FirstGames.Shot and not page().ended: page().end(1.0)
			elif g.ui.talk.visible: await press(JOY_BUTTON_A)
			elif g.busy == 0 and page() == null: break
			await frames(1)
	await there.call(g.place.things["gnome8"].at)
	check(G.photos == ["gnome0"], "the farthest gnome is as odd as the first: %s" % [G.photos])
	await there.call(Vector3(39.0, 0, 51.5))
	check("duckpond" in G.photos, "the pond counts from the far side")
	check("mailbox" in g.story.still_odd() and "pond" not in g.story.still_odd(), "a wrong one says what's left to try")
	check(Aim.wanted(g.story).map(func(q: Array) -> String: return q[0]) == ["stevebox"], "only what's left has a camera over it")
	g.norb.position = g.place.nearest_free(g.place.things.stevebox.at)
	await frames(10)
	check(g.aim == "stevebox" and Controls.key("photo") in g.ui.prompt_label.text, "the camera button's on it, close up: %s" % g.ui.prompt_label.text)
	Hints._help = 60.0 # he's been given every hint there is, and still not that one twice
	var below: Array[String] = []
	for i in 900:
		await frames(1)
		if g.ui.hint_box.modulate.a > 0.0 and g.ui.prompt.visible and g.ui.hints.text not in below: below.append(g.ui.hints.text)
	check(below.size() > 1 and not below.any(func(s: String) -> bool: return s.left(1) in g.ui.prompt_label.text), "and the same button isn't at his feet as well: %s" % [below])
	g.bark("This is where I'd stand, if I were a picture. Which I'm not, as far as I know.")
	for i in 60:
		await frames(1)
		if not g.ui.barks.is_empty(): g.ui.barks[0][3] = -1.0 # as low as talk ever gets
	var said_: Array = g.ui.barks.filter(func(q: Array) -> bool: return q[1].visible).map(func(q: Array) -> Rect2: return q[1].get_rect()) # his, and anybody's who's walking by
	var feet_: Rect2 = g.ui.hint_box.get_rect()
	check(not said_.is_empty() and (g.ui.hint_box.modulate.a == 0.0 or not said_.any(func(r: Rect2) -> bool: return r.intersects(feet_))), "nothing at his feet on top of talk there: %s, %s" % [said_, feet_])
	Hints._help = 0.0
	await there.call(g.place.things.stevebox.at, "stevebox")
	check("stevebox" in G.photos, "and the other button takes it, too: %s" % [G.photos])


## The bars are bars. A game that was saved in there, from before they were, comes back outside them.
func bars() -> void:
	await jump("photos")
	g.norb.position = Vector3(84.6, 0, 32.4)
	stick(Vector2(0.7, -0.7)) # north
	await frames(60)
	stick(Vector2(-0.7, -0.7))
	await frames(60)
	stick(Vector2.ZERO)
	check(g.norb.position.z > 31.0, "he can't walk through the bars: %s" % g.norb.position)
	G.stood = ["pudding", "photos", 85.0, 29.0, 0.0]
	await g.go("pudding", Vector3(85.0, 0, 29.0))
	var way: PackedVector3Array = g.place.path(g.norb.position, g.place.spots.copshop)
	check(g.norb.position.z > 31.0 and way[-1].distance_to(g.place.spots.copshop) < 1.0, "and nobody comes back inside them")
	g.give("cellkey", true)
	g.free_for = 99.0
	await g.story.use("celldoor")
	way = g.place.path(g.norb.position, Vector3(85.0, 0, 29.0))
	check(way[-1].distance_to(Vector3(85.0, 0, 29.0)) < 1.0, "with the key, he can get in")
	await g.go("pudding", Vector3(85.0, 0, 29.0))
	way = g.place.path(g.norb.position, g.place.spots.copshop)
	check(g.norb.position.z < 31.0 and way[-1].distance_to(g.place.spots.copshop) < 1.0, "and come back in there, and walk out")


## Every lock there is, tried from the outside, with him in there, and at the hours it's open.
func locks() -> void:
	await jump("after")
	for id: String in Keys.LOCKS:
		var q: Dictionary = Keys.LOCKS[id]
		if not q.has("hours"): continue
		G.items.erase(q.get("key", ""))
		Extras.box("keys").clear()
		var mid := Vector3((q["in"] as Rect2).get_center().x, 0, (q["in"] as Rect2).get_center().y)
		var shut := func() -> bool: return g.place.doors.any(func(d: Dictionary) -> bool: return d.id == id and d.lock != "")
		g.set_hour(float(q.hours[0]) - 0.5, true)
		await g.go(q.place, mid)
		g.set_hour(float(q.hours[0]) + 0.5, true)
		await frames(90)
		check(not shut.call(), "%s doesn't shut with him in there" % id)
		await g.go(q.place, mid) # a save in there, at an hour when it's shut
		await frames(90)
		check(not shut.call(), "nor when he comes back in there")
		g.norb.position = g.place.nearest_free(g.place.spots.values()[0])
		for go in 5: # somebody may have been on the way in
			await read_on() # or somebody may have started talking to him, and no door shuts in the middle of that
			if q.has("empty"): # once they've all gone home
				for who: String in g.place.folk.keys():
					if (q["in"] as Rect2).has_point(Vector2(g.place.folk[who].position.x, g.place.folk[who].position.z)):
						if not g.place.folk[who].has_meta("away"): g.place.folk[who].set_meta("away", g.place.folk[who].position) # that's how somebody's at home: they're under the floor
						g.place.folk[who].position.y = -40.0
			await frames(90)
			if shut.call(): break
			await read_on() # and doors wait while anybody's having a word with him
		check(shut.call() and Keys.closed(id), "but it does once he's gone")
		g.set_hour(float(q.hours[1]) + 0.5, true)
		for i in 12: # somebody may be having a word with him, and doors wait for that
			await frames(45)
			if not shut.call(): break
			if g.busy > 0: print("      busy, ", id)
			await read_on()
		check(not shut.call() and not Keys.closed(id), "and opens again in time")


## The bus says which stop he wants, and starts there.
func bus() -> void:
	await jump("bowl")
	for q: Array in [["hill", "WPUD Hill"], ["lake", "Lake Disappointment"], ["mall", "Pudding Plaza"]]:
		for c: Dictionary in Cases.LIST:
			if Cases.could(c.id) and Cases.next(c.id).get("place", "") == q[0]: Track.pick(c.id)
		g.story._bus()
		for i in 40:
			if g.ui._asking: break
			await press(JOY_BUTTON_A)
			await frames(4)
		var there: String = g.ui._options[g.ui._choice] if g.ui._asking else ""
		check(there.begins_with(q[1]) and "headed" in there, "the bus points out the stop for %s: %s" % [G.follow, there])
		g.ui._pick(g.ui._options.size() - 1)
		await frames(10)
	Track.pick(Track.STORY)


func sneaking() -> void:
	await jump("sneak1")
	check(g.guards.size() == 2, "guards are on duty")
	var q: Dictionary = g.guards[0]
	g.norb.position = g.place.nearest_free(q.p.position + q.p.facing() * 1.6)
	await frames(4)
	var saw := false
	for i in 240:
		await frames(1)
		if g.alarm > 0.1:
			saw = true
		if g.busy > 0:
			break
	check(saw and g.busy > 0, "standing in front of a guard gets him caught")
	await read_on()
	await frames(60)
	check(g.busy == 0 and Nabbed.sharp() == 0, "and walked back, with nothing worse than that the first time")
	check(g.guards.all(func(k: Dictionary) -> bool: return k.p.position.distance_to(g.norb.position) > 2.0), "to where he isn't seen again right away")
	q = g.guards[0]
	g.norb.position = g.place.nearest_free(q.p.position - q.p.facing() * 1.3)
	await frames(2)
	var e := InputEventJoypadButton.new()
	e.button_index = JOY_BUTTON_X
	e.pressed = true
	Input.parse_input_event(e)
	for i in 240:
		await frames(1)
		if q.sleep > 0.0:
			break
	e = e.duplicate()
	e.pressed = false
	Input.parse_input_event(e)
	check(q.sleep > 0.0, "holding X behind a guard explains him to sleep")
	await frames(20)
	g.norb.position = g.place.nearest_free(g.place.things["hide1"].at + Vector3(0, 0, 0.9))
	await frames(3)
	if g.busy == 0:
		await press(JOY_BUTTON_A)
		check(g.locker != "" and not g.norb.visible, "A hides him in a locker")
		await press(JOY_BUTTON_A)
		check(g.locker == "" and g.norb.visible, "and lets him out")
	for i in 5: # over and over, and it gets kinder
		var was := g.story.tally_now()
		g.story.caught()
		await frames(4)
		for k in 6:
			await read_on()
			await frames(30)
			if g.busy == 0: break
		if g.story.tally_now() != was + 1: check(false, "he's counting how often he's caught")
	check(g.busy == 0 and g.story.easier() < 0.9, "they see less of him after a few times")
	g.story.let_him_by()
	q = g.guards[0]
	g.norb.position = g.place.nearest_free(q.p.position + q.p.facing() * 1.4)
	await frames(150)
	check(g.alarm == 0.0 and g.busy == 0, "and once they've let him by, nobody sees him")
	await jump("moonswitch")
	for i in 3:
		g.story.tally_now()
		g.story.tally += 1
	check(g.story.skippable(), "the Moon can be skipped after three tries")
	g.story.let_him_by()
	g.norb.position = g.place.nearest_free(Vector3(g.norb.position.x, 0, 36))
	await frames(400)
	check(not g.hold and g.busy == 0, "and then it's cloudy, and nobody's looking")


func saving() -> void:
	await jump("buy")
	check(G.has("cash"), "jumping ahead brings the right things")
	await press(JOY_BUTTON_START)
	while not (page().rows[page().at_][0] is String and page().rows[page().at_][0] == "What was said"):
		await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	await frames(2)
	check(page() is Said, "what was said can be read back")
	await press(JOY_BUTTON_B)
	await frames(2)
	check(page() is Mini.Menu and get_tree().paused, "B goes back from there")
	await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	await frames(80)
	check(not g.playing and page() is Game.TitlePage and page().rows.size() == 6 + Extras.rows(g).size(), "back to the title, with a game to continue")
	G.wipe()
	await press(JOY_BUTTON_A)
	await frames(90)
	await read_on()
	check(g.playing and g.story.now.id == "buy" and G.has("cash") and G.place == "pudding", "continue picks up where he was")
	await press(JOY_BUTTON_START)
	await press(JOY_BUTTON_DPAD_UP)
	check(page().at_ == page().rows.size() - 1, "the menu wraps round")
	await press(JOY_BUTTON_B)
	await frames(4)


## Down to a row, by the start of its words.
func pick(row: String) -> void:
	for i in 20:
		if str(page().rows[page().at_][0]).begins_with(row): break
		await press(JOY_BUTTON_DPAD_DOWN)
	check(str(page().rows[page().at_][0]).begins_with(row), "there's a row for " + row)
	await press(JOY_BUTTON_A)
	await frames(4)


## More than one saved game, and the modes, from the title and with a controller only.
func several() -> void:
	G.save(true)
	g.errand = ["pudding", "@Wanda", "Wanda"]
	g.title()
	check(g.errand.is_empty(), "the way he'd looked up isn't there for the next save")
	await frames(80)
	var his: String = G.saved().step_id
	await pick("Saved games")
	check(page().rows.size() == 3, "his save, a new one, and back")
	await pick("Save 1")
	await pick("Name it")
	check(page() is Saves.NameIt, "it can have a name")
	for i in 2: await press(JOY_BUTTON_DPAD_UP)
	await press(JOY_BUTTON_DPAD_RIGHT)
	await press(JOY_BUTTON_DPAD_UP)
	await press(JOY_BUTTON_A)
	await frames(4)
	check(Saves.called("story", 1) == "BA", "spelled with a controller")
	await pick("BA")
	await pick("Make a copy")
	check(Saves.all("story") == [1, 2] and page().rows.size() == 4, "a copy's on the list")
	await pick("BA 2")
	await pick("Delete it")
	await pick("Delete it")
	check(Saves.all("story") == [1], "and it can go again")
	await press(JOY_BUTTON_B)
	await frames(4)
	check(page() is Game.TitlePage, "B is the title")
	await pick("New game")
	await press(JOY_BUTTON_B)
	await frames(80)
	check(page() is Game.TitlePage and Saves.last() == 1 and G.saved().step_id == his, "backing out of a new game leaves his alone")
	await pick("More to play")
	check(page().rows.size() == 3 + Extras.modes(g).size(), "the modes are behind one row")
	check(page().rows.all(func(q: Array) -> bool: return q[0] not in ["Just A Town", "The Long Sit"]), "without the two that have gone")
	await pick("The Long Morning")
	check(page().head == "THE LONG MORNING", "the first time, a mode opens straight away")
	await pick("Not now")
	check(G.special == "" and page().head == "MORE TO PLAY" and G.path == G.PATH, "and back")
	Saves.scored("decaf", 3)
	await pick("The Long Morning")
	check(page().rows.size() == 3, "then it has a list, too")
	await pick("Start a new one")
	check(page().head == "THE LONG MORNING" and Saves.at("decaf") == 2, "and a second save")
	await pick("Not now")
	await press(JOY_BUTTON_B)
	await frames(4)
	await pick("Continue")
	await frames(90)
	await read_on()
	check(g.playing and G.path == G.PATH and G.special == "", "and the story carries on")
	Settings.level = 2
	Saves.keep(g)
	Settings.level = 0 # somebody else had a go, and liked it gentler
	Saves.wear(g)
	check(Settings.level == 2, "how hard it is belongs to the save")
	Settings.level = 1
	Saves.keep(g)
	g._whose.call_deferred()
	await frames(6)
	check(page() is Saves.NameIt, "a second new game asks whose it is")
	await press(JOY_BUTTON_B)
	await frames(4)
	check(not page() is Saves.NameIt and Saves.called("story", 1) == "BA", "and takes no for an answer")
	Saves.drop("decaf", 1)
	Saves.drop("story", 1)


## Two people on one controller, and the town.
func game_night() -> void:
	Settings.party = {}
	Settings.level = 2
	g.title()
	await frames(80)
	await pick("More to play")
	await pick("Game Night")
	await frames(4)
	check(page() is GameNight.Setup, "Game Night opens from the title")
	var s: GameNight.Setup = page()
	for i in 3: await press(JOY_BUTTON_DPAD_UP) # from Start: the fourth, the third, the second
	await press(JOY_BUTTON_DPAD_RIGHT)
	check(s.at_ == 1 and s.l[1].who not in ["Mom", "Norb", "Sheriff Buckley", "Wanda"], "he can be somebody nobody else is")
	for i in 2: await press(JOY_BUTTON_A)
	check(s.l[1].kind == 0, "and here in person")
	await press(JOY_BUTTON_X)
	check(s.l[1].level == 2, "with a difficulty of his own")
	for i in 2: await press(JOY_BUTTON_X)
	for i in 3: await press(JOY_BUTTON_DPAD_DOWN)
	await press(JOY_BUTTON_A)
	await press(JOY_BUTTON_A)
	check(s.rounds == 3, "and how long it goes on")
	await press(JOY_BUTTON_DPAD_RIGHT)
	await press(JOY_BUTTON_A)
	await frames(30)
	var saw := {}
	var levels := {}
	var paused := 0
	for i in 900:
		var m := page()
		var n: GameNight = GameNight.last
		if n == null or m is GameNight.Podium: break # over it, while somebody plays, is only the strip with their name
		if n.turn != null and not n.turn is GameNight.LastOne:
			saw["game"] = int(saw.get("game", 0)) + (0 if n.turn.has_meta("seen") else 1)
			n.turn.set_meta("seen", true)
			levels[Settings.level] = true
			await frames(50)
			if n.turn != null and not n.turn.ended:
				await press(JOY_BUTTON_START)
				if get_tree().paused:
					paused += 1
					if paused == 1: g.pause("again")
					await press(JOY_BUTTON_DPAD_DOWN)
					await press(JOY_BUTTON_A)
					if get_tree().paused: check(false, "and going back to it carries on")
		elif m is GameNight.LastOne:
			if m.state == 0:
				await frames(20)
				await press(JOY_BUTTON_A)
			elif m.state == 1 and not saw.has("soon"):
				await press(JOY_BUTTON_RIGHT_SHOULDER)
				saw["soon"] = m.hurt[1]
			elif m.state == 2 and m.real: await press(JOY_BUTTON_LEFT_SHOULDER)
		elif m != null:
			saw[m.get_script()] = true
			await press(JOY_BUTTON_A)
		await frames(4)
	check(page() is GameNight.Podium, "it gets to the end")
	check(saw.get("game", 0) == 6, "two people, three rounds, six goes (%d)" % saw.get("game", 0))
	check(paused > 0 and levels.size() == 2 and Settings.level == 2, "it can be stopped for a bit, and everybody has their own difficulty")
	check(saw.get("soon", false), "whoever grabs too soon sits out")
	await frames(60)
	await press(JOY_BUTTON_B)
	await frames(6)
	check(GameNight.last == null and page() is Mini.Menu and not get_tree().paused and Settings.level == 2 and G.special == "", "and B says good night")
	Settings.level = 1
	Settings.party = {}
	Settings.save()


## It snows on a small game's street, and never in its rooms.
func _roofs() -> void:
	for big: float in [0.05, 0.3, 1.2]: # past 0.15 the shader folds it away when the trees are bare
		var leaf: Color = Kit.Mesher.new().ball(Vector3.ZERO, Vector3.ONE * big, Color.GREEN, 20).done().surface_get_arrays(0)[Mesh.ARRAY_COLOR][0]
		check(leaf.a < 0.15 and leaf.a * 2.0 < big, "a bush %.2f big is still there in winter" % big)
	for out: bool in [false, true]:
		var c := Control.new()
		g.ui.add_child(c)
		var s := Scenery.new(c, Vector2(400, 200), 120)
		if out: s.homes()
		else: s.wall(Color.GRAY).ground(Color.GRAY, 1)
		var mug := Scenery.alone(c, Kit.prop("bush"))
		c.draw.connect(func() -> void:
			s.show(c, Vector2.ZERO)
			mug.show(c, Vector2.ZERO))
		await frames(3)
		for q: Scenery in [s, mug]:
			var l := q.view.find_children("*", "GeometryInstance3D", true, false)
			check(not l.is_empty() and l.all(func(n: GeometryInstance3D) -> bool: return (n.get_instance_shader_parameter("dry") == 1.0) == not out), "snow lies out of doors, and not in a room")
		c.queue_free()

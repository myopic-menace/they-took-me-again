class_name Game
extends Control
## Runs the game: moves Norb, finds what he can use, keeps the guards honest, and gives the story its verbs.

const VERSION := "0.77.13"
const ZOOM := {"court": 11.5, "ohioland": 12.5, "museum": 12.5, "quest": 13.0, "airport": 13.0, "sim": 12.5, "noir": 10.5, "lint": 12.0, "plant": 12.5, "basement": 10.0, "noelbase": 10.0, "pudding": 13.0, "farm": 14.0, "home": 14.5, "moon": 13.5, "mall": 13.0, "hill": 14.0, "con": 13.0, "lake": 14.0, "fair": 14.0, "lanes89": 13.0, "dream": 11.5, "school": 12.5, "noel": 12.5, "noelroof": 13.0, "under": 12.0, "ship": 12.0, "audit": 14.0}
static var me: Game

var stage: Stage
var ui: UI
var life: Life
var weather: Weather
var story: Story
var stopper := Callable() # stops for a bit whatever is on that isn't the story: see gamenight.gd
var place: Place
var norb: Person
var places := {}
var _gone: Array = [] # the ones from the game before this one: the last of them is on the screen until he goes somewhere
var free_for := 0.0 # how long it is since he was last let go
var busy := 0 # above nothing while a scene plays
var playing := false
var hold := false # something is watching: the robot should stand still
var _aims: Array = [] # what the arrows point at: when two things are close together, it's this one
var game_on: Mini # the small game he's playing, if there is one
var near := "" # the thing in reach
var aim := "" # what a mission wants a photograph of, if he could take it from here
var route := PackedVector3Array()
var route_use := ""
var guards: Array[Dictionary] = []
var alarm := 0.0
var locker := "" # the locker he is in
var speaking := 0.0 # how long he has been lecturing
var torch: SpotLight3D
var halo: OmniLight3D ## a little light around him in dark places, so nobody has to look for a black coat at night
var hour := 14.0
var robot := false
var _robot: Node
var _light_to := 14.0
var _mood_t := 0.0
var _idle := 0.0
var _bounce := 0.0
var _sitting := 0 # how many times he's been out to the title
signal _never
var _title: Mini
var _beam: MeshInstance3D
var _past := false
var _saucer: Node3D
var _still_t := 0.0
var _glow_on: Node3D


static func norb_look() -> Dictionary:
	if G.place == "quest": return Cast.look("The Stranger")
	if G.hero != "Norb":
		return Zibs.hero_look() if G.hero == "Zib" else Cast.look(G.hero)
	var l := Cast.NORB.duplicate()
	if G.looks.has("one_sock"): l.one_sock = true # she's gone home
	l.hat = G.looks.get("hat", "fedora")
	if l.hat == "fedora" and G.looks.get("pick", "") != "":
		l.hat = G.looks.pick
	if G.flags.has("lt_bald"): l.hat = ""
	if G.looks.get("stalks", "") != "": l.stalks = true # over the hat. He isn't taking the hat off
	if G.place == "museum": # so nobody sees him
		l.merge({"top": "1a1a20", "coat": "16161c", "legs": "1a1a20", "shorts": false, "print": "1a1a20"}, true)
	if Dreams.on != "": # as he went to bed
		l.hat = "nightcap"
		l.top = "5a78b0"
		l.pat = 16
		l.legs = "5a78b0"
		l.shorts = false
		l.erase("coat")
		l.erase("print")
		return l
	if G.looks.get("pants", "") == "wrong":
		l.shorts = false
		l.legs = "c85a9a"
	if G.looks.get("hat", "") == "cow":
		l.coat = "d8d0c4"
		l.erase("print")
	if G.looks.get("coat", "") == "beige":
		l.coat = "b8a684"
	if G.looks.get("shoes", "") == "bowling":
		l.erase("sandals")
		l.shoes = "d86a5a"
	var df := Disguise.wearing()
	return l if df == "" else Disguise.dressed(l, df)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		if playing and not midway(): # in the middle of a scene, the last save is the one to come back to
			G.save(true)
		leave()
	elif what == NOTIFICATION_APPLICATION_FOCUS_OUT and not robot: # he's looking at something else
		pause()


## The batteries went, or the cable came out.
func _pad(which: int, there: bool) -> void:
	Adrift.gone(which)
	if not there:
		_led = false
		for a in InputMap.get_actions(): if Input.is_action_pressed(a): Input.action_release(a) # whatever was held when it went
	if not there and Controls.pad and not robot and (playing or stopper.is_valid()) and not get_tree().paused:
		pause("Your controller's gone quiet. Plug it back in, or use the keyboard.")


func _ready() -> void:
	Input.joy_connection_changed.connect(_pad)
	get_window().window_input.connect(Controls.note) # before any page takes it
	get_tree().root.add_child.call_deferred(Steady.new()) # the last one in is the first to hear
	get_tree().auto_accept_quit = false
	me = self
	Controls.set_up()
	var args := OS.get_cmdline_user_args()
	robot = "--robot" in args
	if robot:
		_robot = load("res://tests/robot.gd").new()
		add_child(_robot)
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage = Stage.new()
	add_child(stage)
	ui = UI.new()
	ui.stage = stage
	add_child(ui)
	life = Life.new()
	life.g = self
	add_child(life)
	weather = Weather.new(self)
	add_child(weather)
	story = Story.new()
	story.g = self
	add_child(story)
	torch = SpotLight3D.new()
	torch.spot_range = 11.0
	torch.spot_angle = 27.0
	torch.light_energy = 0.0
	torch.light_color = Color("fff0d0")
	torch.shadow_enabled = true
	torch.light_specular = 0.0
	halo = OmniLight3D.new()
	halo.light_color = Color("d8e0ff")
	halo.omni_range = 4.6
	halo.omni_attenuation = 0.9
	halo.light_specular = 0.0
	halo.light_energy = 0.0
	stage.world.add_child(halo)
	for a in args: if a.begins_with("--hour="): Hours.at_all_hours = float(a.trim_prefix("--hour="))
	if "--claus" in args:
		G.wipe()
		story.tell("claus")
	if "--from" in " ".join(args):
		for a in args:
			if a.begins_with("--from="):
				G.wipe()
				story.jump(a.get_slice("=", 1))
				begin.call_deferred()
				return
	if robot and "--saved" in args: # carry on from a saved game, which may be from an older version
		G.restore()
		begin.call_deferred()
	elif robot:
		G.wipe()
		begin.call_deferred()
	elif DisplayServer.get_name() == "headless" or get_parent() != get_tree().root: # tests
		title.call_deferred()
	else:
		studio.call_deferred()


# ================================================================ title and menus

## Who made it, five seconds long, every time the game is started. The title is ready behind it before it begins, so nothing
## stutters when it comes into focus. The files in studio/ are the same in all the games: don't change them here.
func studio() -> void:
	title(false)
	ui.black.color.a = 0.0
	var page := _title
	page.process_mode = Node.PROCESS_MODE_DISABLED # a stick held down, or a mouse, would move about in it
	var intro: CanvasLayer = load("res://studio/intro.gd").new()
	intro.volume_db = Sound._db(Settings.sound)
	intro.opening.connect(Sound.music.bind("title"))
	add_child(intro)
	await intro.done
	page.process_mode = Node.PROCESS_MODE_INHERIT


func title(shown := true) -> void:
	if G.due and playing: G.save(true) # that was the end of it
	if HmSits.on and HmSits.on.g == self: HmSits.on.away() # or its note's still up in the next one
	playing = false
	busy = 0
	_sitting += 1
	errand = []
	get_tree().paused = false
	ui.over.z_index = 0
	ui.hush()
	ui.alone = false
	ui.goal("")
	ui.quiet()
	ui.show_moods([])
	ui.clock.text = ""
	ui.hints.text = ""
	ui.prompt.visible = false
	ui.black.color.a = 1.0
	guards.clear()
	_leave()
	Said.lines.clear()
	Sound.air("")
	_hover(Vector3.INF)
	place = get_place("basement") # nobody sees it: there's a painting in front. So it's a small one, and it isn't drawn
	stage.show_place(place)
	place.enter(place.spots["start"])
	stage.rest()
	stage.light(22.0)
	hour = 22.0
	_light_to = 22.0
	if shown: Sound.music("title")
	story.tell("")
	Saves.move_in()
	_title = TitlePage.new({"rows": _rows(), "left": true, "shade": 0.0})
	ui.over.add_child(_title)
	if shown: ui.fade(0.0, 1.0)


func _rows() -> Array:
	var last := Saves.last()
	if last > 0 and last != Saves.at("story"): Saves.take("story", last)
	var rows: Array = []
	if last > 0:
		var mins := float(G.saved(Saves.file("story", last)).get("seconds", 0.0))
		rows.append(["Continue" + (": " + Saves.called("story", last) if Saves.all("story").size() > 1 else "") + ("  (%s in)" % Saves.time(mins) if mins >= 60.0 else ""), _continue])
	rows.append(["New game", _new, 0, "It gets a save of its own." if last > 0 else ""])
	if last > 0: rows.append(["Saved games", func() -> void: Saves.open(self, "story", "SAVED GAMES", _continue, _new)])
	rows += Extras.rows(self)
	rows.append(["More to play", more, 0, "Three smaller games, apart from the story."])
	rows.append(["Settings", func() -> void: settings()])
	rows.append(["Quit", func() -> void: leave()])
	return rows


class TitlePage extends Mini.Menu:
	var im: Texture2D
	var string := false # the one that's all him, and wants to sit further over

	func begin() -> void:
		super.begin()
		var which: String = Art.TITLES[Settings.title % Art.TITLES.size()]
		im = Art.pic("title-" + which)
		string = which == "string"
		Settings.title = (Settings.title + 1) % Art.TITLES.size()
		Settings.save()

	func _draw() -> void:
		var k := size.y / im.get_height() * (1.03 + sin(t * 0.11) * 0.012)
		var s := im.get_size() * k
		if not string: # as wide as it needs to be, with what matters on the right
			k = maxf(k, size.x * 1.02 / im.get_width())
			s = im.get_size() * k
		var at0 := Vector2(maxf(size.x * 0.17, size.x - s.x * 0.86) if string else (size.x - s.x) * 0.72, (size.y - s.y) / 2 + sin(t * 0.17) * 4.0)
		draw_rect(Rect2(Vector2.ZERO, size), Color("0d0906"))
		draw_texture_rect(im, Rect2(at0, s), false)
		var dark := Color("0d0906")
		for q: Array in ([[at0.x - 1.0, at0.x + size.x * 0.12, 1.0, 0.66], [at0.x + size.x * 0.12, at0.x + size.x * 0.4, 0.66, 0.0]] if string else [[0.0, size.x * 0.3, 0.62, 0.5], [size.x * 0.3, size.x * 0.52, 0.5, 0.0]]): # it comes out of the dark
			var a := Color(dark, q[2])
			var b := Color(dark, q[3])
			draw_polygon(PackedVector2Array([Vector2(q[0], 0), Vector2(q[1], 0), Vector2(q[1], size.y), Vector2(q[0], size.y)]), PackedColorArray([a, b, b, a]))
		if get_index() != get_parent().get_child_count() - 1: return
		var x := 86.0
		var y := size.y * 0.135
		for l: Array in [["THE", 0], ["BASEMENT", 1], ["FILES", 2]]:
			var at := Vector2(x, y + l[1] * 76)
			draw_string(Kit.title, at + Vector2(5, 6), l[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 84, Color(0, 0, 0, 0.7))
			draw_string(Kit.title, at, l[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 84, UI.GREEN if l[1] < 2 else UI.AMBER)
		for l: Array in [["One man. One town. So many questions.", 192], ["Most of them about snacks.", 222]]:
			text(Vector2(x + 6, y + l[1] + 2), l[0], 24, Color(0, 0, 0, 0.8), Kit.hand)
			text(Vector2(x + 4, y + l[1]), l[0], 24, UI.TEXT, Kit.hand)
		super._draw()
		text(Vector2(size.x - 80, size.y - 18), Game.VERSION, 19, UI.DIM)


## The games beside the story.
func more() -> void:
	var l: Array = [["claus", "The Claus File", _claus, "A Christmas special, about twenty minutes."],
		["decaf", "The Long Morning", _decaf, "Keep a sleepy town awake with hot coffee."]] + Extras.modes(self)
	var rows: Array = []
	for q: Array in l: rows.append([q[1], q[2] if q.size() > 4 else _mode.bind(q[0], q[1], q[2]), 0, q[3]]) # a fifth thing: it has no saves
	rows.append(["Back", _shut])
	ui.over.add_child(Mini.Menu.new({"head": "MORE TO PLAY", "back": _shut, "rows": rows, "shade": 0.85, "wide": 620}))


## One of them: straight in the first time, and then the list of saves.
func _mode(what: String, head: String, play_: Callable) -> void:
	var fresh := func() -> void:
		Saves.take(what, maxi(1, Saves.spare(what)))
		play_.call()
	if Saves.all(what).is_empty(): fresh.call()
	else: Saves.open(self, what, head.to_upper(), play_, fresh)


func full() -> void:
	ui.over.add_child(Mini.Menu.new({"head": "NO ROOM", "sub": "There are %d saves already. Delete one in \"Saved games\" first." % Saves.MOST, "back": _shut, "rows": [["All right", _shut]], "shade": 0.85}))


func _new() -> void:
	var n := Saves.spare("story") if not robot else 1
	if n == 0:
		full()
		return
	G.wipe()
	Wind.reset()
	Needs.reset()
	Chill.reset()
	var several := not robot and Saves.last() > 0
	var name_ := ""
	if several:
		var q := await _whose()
		if not q[0]: return # the title's still there, underneath
		name_ = q[1]
	Saves.take("story", n)
	if name_ != "": Saves.note("story", n, {"name": name_})
	_from_title()


## The second one somebody starts here. It's only a name, and they needn't. [whether he's starting at all, the name]
func _whose() -> Array:
	var name_ := [null]
	var m := Saves.NameIt.new({"was": "", "no": "never mind", "done": func(s: String) -> void: name_[0] = [true, s], "back": func() -> void: name_[0] = [false, ""]})
	ui.over.add_child(m)
	while name_[0] == null: await get_tree().process_frame
	m.ended = true
	if not name_[0][0]: m.queue_free()
	return name_[0]


## One night in December.
func _claus() -> void:
	story.tell("claus")
	if G.saved().is_empty() or robot:
		_begin_claus()
		return
	var shut := func() -> void:
		story.tell("")
		_shut()
	ui.over.add_child(Mini.Menu.new({"head": "THE CLAUS FILE", "sub": "He was in the middle of something.", "back": shut, "shade": 0.85, "rows": [["Carry on", func() -> void: G.restore(); _from_title()], ["From the start", func() -> void: _begin_claus(), 0, "This save starts over."], ["Not now", shut]]}))


## The Decaf Incident, without the story: how long can he stay up?
func _decaf() -> void:
	var rows := []
	for i in 3:
		rows.append(["%s.  %s" % [Decaf.HARD[i][0], Decaf.HARD[i][1]], func() -> void:
			Settings.decaf_hard = i
			Settings.save()
			story.tell("decaf")
			G.wipe()
			G.looks["hard"] = str(i)
			_from_title()])
	rows.append(["Not now", _shut])
	ui.over.add_child(Mini.Menu.new({"head": "THE LONG MORNING", "sub": "Best so far: %d" % Saves.best("decaf"), "back": _shut, "rows": rows, "at": Settings.decaf_hard, "shade": 0.85}))


func _begin_claus() -> void:
	G.wipe()
	Wind.reset()
	Needs.reset()
	Chill.reset()
	_from_title()


## Who is he, anyway?
func _form() -> bool:
	var m := Traits.Form.new()
	m.robot = robot
	ui.over.add_child(m)
	var signed: float = await m.over
	m.queue_free()
	return signed > 0.0


func _continue() -> void:
	Settings.save()
	G.restore()
	_from_title()


func _from_title() -> void:
	errand = []
	Settings.save()
	for c in ui.over.get_children(): c.ended = true
	await ui.fade(1.0, 0.6)
	for c in ui.over.get_children(): c.queue_free()
	_hover(Vector3.INF)
	errand = (G.extra.get("way", []) as Array).duplicate() # what he'd asked the way to. Before it begins: that saves it again
	begin()
	if not robot: Saves.wear.call_deferred(self)


## Where he is, if he's free to go anywhere: what a save comes back to.
func standing() -> Array:
	if not playing or tied() or norb == null or place == null or place.key != G.place or story._busy_enter: return []
	var at := Rooftops.foot() if Rooftops.on() else norb.position # a save comes back to the bottom of the ladder
	return [G.place, G.step_id, at.x, at.z, rad_to_deg(norb.rotation.y)]


func begin() -> void:
	playing = true
	busy = 0
	_gone += places.values() # another game, so another town: whatever the last one put down or unlocked isn't in this one
	places = {}
	Extras.medal("") # looks up who has which, now, and not in the middle of a walk
	Extras.table("MEDALS")
	_past = G.hero in ["Barb", OneMore.KID]
	story.start()


## Closes the page on top.
func _shut() -> void:
	_shut_now()


## And it's off the pile already, so the next one down is on top.
func _shut_now() -> void:
	var m := ui.over.get_child(-1)
	ui.over.remove_child(m)
	m.queue_free()
	if ui.over.get_child_count() > 0 and ui.over.get_child(-1) is TitlePage and G.special == "": # the saves may have changed
		var t: TitlePage = ui.over.get_child(-1)
		t.rows = _rows()
		t.at_ = mini(t.at_, t.rows.size() - 1)


func pause(why := "") -> void:
	if stopper.is_valid(): # Game Night has its own
		stopper.call(why)
		return
	if not playing or get_tree().paused:
		return
	if not robot: Adrift.let_go(self) # so stopping, and going back to it, always puts it right
	var held := midway() # somebody's talking, or there's a game on: he can stop, but it isn't a place to save from
	get_tree().paused = true
	ui.over.z_index = 1 # over whatever's being said, and over a title card
	ui.hint_box.modulate.a = 0.0 # those buttons do nothing in here
	ui.prompt.visible = false # and it's back by itself, once he is
	ui.heads.hide() # or it's read through the rows. ui.gd puts it back
	var back := func() -> void:
		get_tree().paused = false
		ui.over.z_index = 0
		_shut()
	Settings.save()
	var rows: Array = [["Back to it", back], ["Settings", func() -> void: settings()], ["What was said", func() -> void: ui.over.add_child(_awake(Said.new({"back": _shut}))), 0, "The last things people said."]]
	if G.did("files") and G.special == "" and G.hero == "Norb": rows.insert(rows.size() - 1, ["What's left to find", func() -> void: ui.over.add_child(_awake(Left.Page.new({"back": _shut})))])
	if Dossier.on():
		var with := {"back": _shut}
		if not held: with["go"] = func(way: Array) -> void:
			_shut()
			back.call()
			lead(way)
		rows.insert(rows.size() - 1, ["The dossier", func() -> void: ui.over.add_child(_awake(Dossier.Page.new(with))), 0, "Everybody he's met."])
	if busy == 0 and story.cases_open() and Today.ready() and not Today.list().is_empty(): rows.insert(1, ["Today's list", func() -> void: ui.over.add_child(_awake(Today.Page.new({"back": _shut, "go": func(way: Array) -> void:
		_shut()
		back.call()
		lead(way)}))), 0, "Three things to do."])
	if G.hero == "Norb": rows.insert(rows.size() - 1, ["How he's doing", func() -> void: ui.over.add_child(_awake(Moods.Page.new({"back": _shut}))), 0, "The squares in the corner, and what points and credibility do."])
	if G.hero == "Norb" and G.special == "" and Gear.many() > 0: rows.insert(rows.size() - 1, ["His gear", func() -> void: ui.over.add_child(_awake(Lining.new({"back": _shut}))), 0, "Three pockets, inside his coat."])
	if Recall.open(self): rows.insert(2, ["Where was I?", func() -> void: ui.over.add_child(_awake(Recall.Page.new({"back": _shut}))), 0, "The story so far."])
	if game_on and not game_on.ended and not is_page(game_on):
		var m_ := game_on
		rows.insert(1, ["Skip this bit", func() -> void:
			skip(m_)
			back.call(), 0, "The story goes on just the same."])
		if not m_.teach().is_empty(): rows.insert(1, ["How to play", func() -> void: ui.over.add_child(_awake(Mini.How.new({"title": m_.top_line, "lines": m_.teach(), "back": _shut})))])
		if can_help(m_): rows.insert(1, [func() -> String: return "Extra help: " + ("on" if Settings.helping else "off"), func(_w: int) -> void: lend_hand(m_, not Settings.helping), 1, "Easier, for this one only."])
	elif story.skippable():
		rows.insert(1, ["Skip this bit", func() -> void:
			back.call()
			story.let_him_by(), 0, "The story goes on just the same."])
	if not held and story.now.has("leave"): # something he took on, and can put down
		rows.insert(1, [story.now.leave[0], func() -> void:
			back.call()
			story.now.leave[1].call()])
	if not held: rows.append(["Title screen", func() -> void:
		if G.save(true): _shut(); title()
		else: _not_kept(func() -> void: _shut(); _shut_now(); title())])
	rows.append(["Quit", func() -> void:
		if held or G.save(true): leave()
		else: _not_kept(leave), 0, "" if not held else "It picks up from just before this."])
	var m := Mini.Menu.new({"head": "TAKING A BREATHER", "sub": why if why else ("$%d, and %d Good Boy Point%s." % [Purse.cash(), G.points, "" if G.points == 1 else "s"] if G.did("files") or G.points > 0 else "The game saves by itself.") if not held else "", "back": back, "rows": rows})
	m.process_mode = Node.PROCESS_MODE_ALWAYS
	ui.over.add_child(m)


## It couldn't be saved, and he's on his way out.
func _not_kept(out: Callable) -> void:
	var m := Mini.Menu.new({"head": "IT ISN'T SAVED", "sub": "The disk may be full. Your last save is safe.", "back": _shut, "shade": 0.85, "rows": [["Stay here", _shut], ["Go anyway", out]]})
	m.process_mode = Node.PROCESS_MODE_ALWAYS
	ui.over.add_child(m)


## Something to read or look through, rather than something to win.
static func is_page(m: Mini) -> bool:
	return m.page_only or m is Cases.Files or m is Petty.Book or m is Chores.Page or m is Atlas or m is Loot.Rummage or m is Loot.Pockets or m is Traits.Form or m is Mini.Board or m is Mini.Computer or m is Prints.Page or m is Photos.Page or m is Post.Page or m is NightSky or m is OnAir.Dial


## A small game, that he's in the middle of. A page shuts by itself.
func in_a_game() -> bool:
	return playing and is_instance_valid(game_on) and not game_on.ended and not is_page(game_on) and ui.over.get_child_count() > 0 and ui.over.get_child(-1) == game_on


## Pages over the pause menu go on while everything else is stopped.
func _awake(m: Mini) -> Mini:
	m.process_mode = Node.PROCESS_MODE_ALWAYS
	return m


func settings() -> void:
	var pct := func(k: String, name_: String) -> Array:
		return [func() -> String: return "%s: %d%%" % [name_, roundi(float(Settings.get(k)) * 100)], func(way: int) -> void:
			Settings.set(k, clampf(float(Settings.get(k)) + way * 0.1, 0.0, 1.0))
			Settings.save(), 1, ""]
	var back := func() -> void: # and this save keeps its own as they're changed, for whoever closes the game from here
		Saves.keep(self)
		_shut()
	var sure := [0] # asked, and then done
	var m := Mini.Menu.new({"head": "SETTINGS", "shade": 0.8, "back": back, "rows": [
		["Controls", func() -> void: ui.over.add_child(_awake(ButtonsPage.new({"back": _shut}))), 0, "See and change every button."],
		[func() -> String: return "Text: " + ("large" if Settings.large else "regular"), func(_w: int) -> void: Settings.large = not Settings.large; Settings.save(), 1, ""],
		pct.call("music", "Music"), pct.call("sound", "Sounds"),
		[func() -> String: return "Talking speed: " + ["slow", "regular", "fast", "all at once"][Settings.reading], func(way: int) -> void: Settings.reading = posmod(Settings.reading + way, 4); Settings.save(); Saves.keep(self), 1, "Hold %s to hurry any talk along." % Controls.key("use")],
		[func() -> String: return "Button hints: " + ["while they're new", "always", "never"][Settings.hints], func(way: int) -> void: Settings.hints = posmod(Settings.hints + way, 3); Settings.save(), 1, "Stand still for a bit, and they come back."],
		[func() -> String: return "Green arrow: " + ("on" if Settings.arrow else "off"), func(_w: int) -> void: Settings.arrow = not Settings.arrow; Settings.save(), 1, "Off: find your way by the map (%s)." % Controls.key("map")],
		[func() -> String: return "Run: " + ("one press" if Settings.run_on else "hold the button"), func(_w: int) -> void: Settings.run_on = not Settings.run_on; Settings.save(); Saves.keep(self), 1, "One press: he runs until he stops walking."],
		[func() -> String: return "Rumble: " + ("on" if Settings.rumble else "off"), func(_w: int) -> void: Settings.rumble = not Settings.rumble; Settings.save(); Sound.play("bonk", -10.0), 1, ""],
		[func() -> String: return "Pixels: " + ["", "fine", "chunky", "very chunky"][Settings.pixels], func(way: int) -> void: Settings.pixels = wrapi(Settings.pixels + way, 1, 4); Settings.save(), 1, ""],
		[func() -> String: return "Outlines: " + ("on" if Settings.outlines else "off"), func(_w: int) -> void: Settings.outlines = not Settings.outlines; Settings.save(), 1, "A dark line around people and things."],
		[func() -> String: return "Smoothness: " + {30: "30 a second", 40: "40 a second", 45: "45 a second", 60: "60 a second", 0: "as smooth as it goes"}.get(Settings.speed, "as smooth as it goes"), func(way: int) -> void: Settings.speed = [0, 60, 45, 40, 30][posmod([0, 60, 45, 40, 30].find(Settings.speed) + way, 5)]; Settings.save(), 1, "Lower saves battery."],
		[func() -> String: return "Challenge: " + Settings.LEVELS[Settings.level][0], func(way: int) -> void: Settings.level = wrapi(Settings.level + way, 0, Settings.LEVELS.size()); Settings.save(); Saves.keep(self), 1, func() -> String: return Settings.LEVELS[Settings.level][1]],
		[func() -> String: return "Full screen: " + ("on" if Settings.full else "off"), func(_w: int) -> void: Settings.full = not Settings.full; Settings.save(), 1, ""],
		[func() -> String: return "Shakes and flashes: " + ("on" if Settings.jolts else "soft"), func(_w: int) -> void: Settings.jolts = not Settings.jolts; Settings.save(), 1, ""],
		[func() -> String: return ["Reset this page", "Reset it all? Press again", "Done. It's how it came"][sure[0]], func() -> void:
			sure[0] = mini(sure[0] + 1, 2)
			if sure[0] == 2: Settings.fresh(), 0, "Your buttons and saved games stay as they are."],
		["About", func() -> void: ui.over.add_child(_awake(About.new({"back": _shut})))],
		["Done", back]]})
	m.process_mode = Node.PROCESS_MODE_ALWAYS
	ui.over.add_child(m)


# ================================================================ places

func get_place(which: String) -> Place:
	if not places.has(which):
		places[which] = Places.make(which)
	return places[which]


func _leave() -> void:
	if place:
		for n: String in place.folk.keys():
			place.drop(n)
	if norb and is_instance_valid(norb): # or he would still be standing there when he came back
		if torch.get_parent() == norb:
			norb.remove_child(torch)
		norb.queue_free()
	norb = null
	guards.clear()
	locker = ""
	_glow_on = null
	alarm = 0.0


## They're gone at once, before the next town goes up, and not at the end of the frame: there's no room on the graphics card
## for two towns and everywhere else he's been, and whatever doesn't fit is never drawn at all.
func _lose(old: Array) -> void:
	if place in old: place = null
	if stage.place in old: stage.place = null
	for p: Place in old: p.free()


## Takes Norb somewhere. `spot` is a name from the place, or a point.
func go(which: String, spot: Variant, turn := 45.0, quick := false) -> void:
	if not quick and ui.black.color.a < 0.9:
		await ui.fade(1.0, 0.35 if not robot else 0.01)
	ui.quiet()
	_leave()
	_lose(_gone)
	_gone.clear()
	if _past != (G.hero in ["Barb", OneMore.KID]): # these look different in 1989, and in 1994
		_past = not _past
		for k: String in ["home", "ship", "pudding", "basement"]:
			if places.has(k):
				_lose([places[k]])
				places.erase(k)
	place = get_place(which)
	stage.show_place(place)
	if spot is String and not place.spots.has(spot): # better in the wrong spot than nowhere at all
		push_error("ROBOT FAILED: no spot %s in %s" % [spot, which])
		spot = place.spots.keys()[0]
	var at: Vector3 = place.spots[spot] if spot is String else spot
	hold = false
	ui.banner("", Color.WHITE)
	norb = Person.make(G.hero, norb_look())
	norb.show_through()
	place.add_child(norb)
	norb.position = place.nearest_free(at)
	norb.turn(deg_to_rad(turn), true)
	norb.stepped.connect(_footstep)
	if torch.get_parent():
		torch.get_parent().remove_child(torch)
	norb.add_child(torch)
	torch.position = Vector3(0.2, 1.1, 0.3)
	torch.rotation_degrees = Vector3(-14, 180, 0)
	G.place = which
	G.flags["been_" + which] = true
	place.mark_new()
	place.filling = true
	story.people(which)
	place.filling = false
	place._mark_paths()
	for q: Variant in place.folk.values(): # somebody's there already
		if not is_instance_valid(q) or not q.visible or norb.position.distance_to(q.position) >= ROUND: continue
		for i in 8:
			var by: Vector3 = place.nearest_free(q.position + Vector3(0, 0, 1.1).rotated(Vector3.UP, i * TAU / 8.0))
			if by.distance_to(q.position) < 0.8 or not place.clear(norb.position, by) or place.folk.values().any(func(o: Variant) -> bool: return is_instance_valid(o) and o.position.distance_to(by) < 0.7): continue
			norb.position = by
			break
	place.enter(norb.position)
	stage.focus = norb.position + Vector3(0, 0.8, 0)
	stage._draw_ahead()
	_going = Vector3.ZERO
	stage.watch = null
	stage.want_zoom = _closeness()
	stage.zoom = stage.want_zoom
	stage.light(hour)
	Sound.music(tune())
	route = PackedVector3Array()
	near = ""


## What's playing here at this hour.
func tune() -> String:
	if story.now.has("tune") and place.key == story.now.place: return story.now.tune
	return place.tune if place.key not in ["pudding", "up_town"] or Hours.light(hour) else "night"


## It's got dark, or light, while he was out in it.
func retune() -> void:
	if place and Sound._playing in [place.tune, "night"]: Sound.music(tune())


## What he walks on, by the pattern it's drawn with. Anything else is hard.
const UNDERFOOT := {1: "stepwood", 4: "stepsoft", 15: "stepsoft", 11: "stepsoft", 6: "stepgrass", 12: "stepdirt", 10: "stepmetal", 30: "stepgravel"}

const SCUFF := {"stepgrass": -6.0, "stepdirt": -5.0, "stepwet": -5.0, "stepmetal": -4.0} # these carry


func _footstep() -> void:
	if place == null or norb == null: return
	var n: String = UNDERFOOT.get(place.underfoot(norb.position), "step")
	if weather.soaked(): n = "stepwet" # not in fog, or on snow
	if Racket.step(self): return # a board that creaks, or gravel: it sees to what that sounds like
	Sound.play(n, SCUFF.get(n, 0.0) + (-24.0 if norb.sneaking else -19.0 if norb.speed < 3.0 else -13.0), randf_range(0.88, 1.12))


func dress(k: String, v: String) -> void:
	G.looks[k] = v
	if norb:
		var t := torch.transform
		norb.remove_child(torch)
		norb.wear(norb_look())
		norb.add_child(torch)
		torch.transform = t
	ui._face_who = ""


func set_hour(h: float, now := false) -> void:
	_light_to = h
	if now:
		hour = h
	G.hour = h


# ================================================================ verbs for the story

func lock() -> void:
	busy += 1
	_going = Vector3.ZERO
	route = PackedVector3Array()
	ui.prompt.visible = false


## Whether he's got to wait: a scene's on, one step of the story is turning into the next, or it's going dark. Whatever he
## started then would land in the middle of it, and whatever's looking for him would find him somewhere he's already left.
func tied() -> bool:
	return busy > 0 or story.parting or story.arriving or ui.going_dark() or story.between()


var _quiet := 0.0 # how long it is that nothing's been going on

## Whether something's begun and isn't over, so it's no moment to save. A scene can let go of him between two bits of it.
func midway() -> bool:
	return playing and (tied() or _quiet < 3.5 and (story._doing != "" or story._busy_enter))


## At the computer, or a counter: a page he can be at for a long time, and each thing he does there is over when it's done.
func at_a_page() -> bool:
	return is_instance_valid(game_on) and not game_on.ended and is_page(game_on) and not ui.talk.visible


## And another. If he can walk about, he ought to be able to see where: somebody went through a door and never put the lights on.
var _black := 0.0
func _lights_on(dt: float) -> void:
	_black = _black + dt if busy == 0 and ui.black.color.a > 0.9 and ui.fading > 0.9 and not ui.carding and not story._busy_enter and not robot else 0.0
	if _black < (8.0 if story.parting else 0.7): return # one step's turning into the next, and it's dark for both
	_black = 0.0
	push_warning("nobody put the lights on: in %s, at %s, %s" % [G.step_id, place.key, story._doing])
	ui.fade(0.0, 0.4)


## Who's about anyway, and would be walking whether there was a scene on or not: they were at it while he was free.
var _abroad := {}
var _abroad_t := 0.0
func _passers(dt: float) -> void:
	if busy > 0: return
	_abroad_t -= dt
	if _abroad_t > 0.0: return
	_abroad_t = 0.5
	_abroad.clear()
	for p: Variant in place.folk.values():
		if is_instance_valid(p) and p.speed > 0.0: _abroad[p.get_instance_id()] = true


var least := 0 # the fewest things that have held him since Story._held began to look


## A safety net. If a scene's over and forgot to let go of him, nobody should have to quit to get out of it. Every scene says
## something, moves somebody or has a page up long before this runs out.
var _held := 0.0
var _kept_for := 0.0
func _let_go(dt: float) -> void:
	_passers(dt)
	if busy == 0 or robot and _robot.life_on or ui.talk.visible or ui.over.get_child_count() > 0 or ui.black.color.a > 0.05 or norb.speed > 0.0 or story._busy_enter:
		_held = 0.0
		_kept_for = 0.0
		return
	_kept_for += dt # and nobody walks across a room for as long as this without a word
	if somebody_moves(): _held = 0.0
	else: _held += dt
	if _held < 15.0 and _kept_for < 40.0: return
	_free_him()


## Somebody's on the move near him who's part of what's going on, and not just passing by. Whoever strolls about town by
## themselves has "out" on them.
func somebody_moves() -> bool:
	for p: Variant in place.folk.values():
		if is_instance_valid(p) and p is Person and p.speed > 0.0 and p.visible and (p.has_meta("called") or not _abroad.has(p.get_instance_id()) and not p.has_meta("out")) and p.position.distance_to(norb.position) < 25.0 \
				and not life.crew.any(func(c: Dictionary) -> bool: return is_same(c.p, p)): return true
	return false


## Whatever was still holding him, isn't.
func _free_him() -> void:
	_held = 0.0
	_kept_for = 0.0
	push_warning("nobody let go of him: busy %d, in %s, at %s, %s" % [busy, G.step_id, place.key, story._doing])
	if robot: push_error("ROBOT FAILED: nobody let go of him, in %s, %s" % [G.step_id, story._doing])
	busy = 0
	hold = false
	cam_back()
	norb.pose = "stand"
	free_for = 0.0


func loose() -> void:
	busy = maxi(0, busy - 1)
	least = mini(least, busy)
	free_for = 0.0


func wait(s: float) -> void:
	if robot:
		s = minf(s, 0.05)
	var then := _sitting
	await get_tree().create_timer(s, false).timeout
	if then != _sitting: await _never # he's gone out to the title since, and this belongs to the game before it


func say(who: String, text: String, alias := "") -> void:
	text = Hours.fit(text)
	ui.say(who, text, alias)
	Dossier.heard(who)
	MomBook.heard(self, who, text)
	ui.face.material = stage.faces if stage.ink > 0.0 else null
	ui.painted.material = ui.face.material
	if who == "Goose": Flock.call_out(text)
	var p: Person = norb if who == G.hero else (place.speaker(who, norb.position) if place and norb else null)
	if p:
		ui.unbark(p)
		p.talking = 0.2 + text.length() / ui.speed
		p.act = Person.acting(text)
	_heed(p)
	if robot:
		ui.finish_line()
		_robot.count(text)
		_robot.said(who, p, text)
		await _robot.seen("say")
	else:
		var then := _sitting
		await ui.advanced
		if then != _sitting: await _never
	if p and is_instance_valid(p):
		p.talking = 0.0
		p.act = ""
	_heed(null)


## Everybody close by looks at whoever's talking.
func _heed(p: Person) -> void:
	if place == null: return
	for q: Variant in [norb] + place.folk.values():
		if is_instance_valid(q) and q is Person: q.heed = p if p and q != p and q.position.distance_to(p.position) < 6.0 else null


## Several lines in a row: [who, words], [who, words]...
func talk(lines: Array) -> void:
	lock()
	for l: Array in lines:
		if l[0] is Callable:
			await l[0].call()
		else:
			await say(l[0], l[1])
	hush()
	loose()


func ask(options: Array, first := 0) -> int:
	ui.ask(options, first)
	if robot:
		await _robot.seen("ask")
		var i := story.robot_pick(options)
		ui._pick(i)
		return i
	if busy > 0: return await ui.picked
	lock() # asked between two bits of a talk: he stands still for it, and no button hint pops up behind it
	var got: int = await ui.picked
	loose()
	return got


## If somebody else was still in the middle of a line, they carry on, instead of waiting for a button that's gone.
func hush() -> void:
	ui.hush()
	if playing and not ui.advanced.get_connections().is_empty(): ui.advanced.emit()


## Whether he had Norb finish the last one by himself ("Skip this bit"). It counts as done, but nobody pays full price for it.
var skipped := false


## It knows how to finish by itself, as long as nobody goes on pressing things.
func skip(m: Mini) -> void:
	m.robot = true
	m.brisk = 3 # nobody who skips it wants to watch all of it
	m.set_process_input(false)


## Stars for a paid job: whoever skipped it gets the least there is for having done it.
func fair(stars: int) -> int: return mini(stars, 1) if skipped else stars


## What a job pays that's fixed, whatever the stars. Skipped, there's a dollar in it while there's still something to see there, and then nothing.
func fair_wage(n: int, first: bool) -> int: return n if not skipped else 1 if first else 0


## And the same for a shift that adds up its own pay.
func fair_pay(out: Dictionary, many: int) -> void:
	if not skipped: return
	out.pay = mini(int(out.pay), 2)
	for k: String in ["good", "clean"]: if out.has(k): out[k] = mini(int(out[k]), many - 1)


func play(m: Mini) -> float:
	lock()
	hush()
	var o_ := m.o.duplicate(true) if m.matters() > 1 else {}
	var s := await _go(m)
	var best := s
	while not robot and m.matters() > 1 and not m.robot and not m.has_meta("once") and not m.o.has("once") and s < Juice.POOR and Settings.lent < 0 and not stopper.is_valid():
		var script_: GDScript = m.get_script()
		var name_ := m.top_line
		if not Settings.helping: Juice.keep(name_, s)
		m.set_process(false) # it stands still behind the question
		m.set_process_input(false)
		if not await Juice.again(self, name_, s): break
		m.queue_free()
		m = script_.new(o_.duplicate(true))
		s = await _go(m)
		best = maxf(best, s)
	skipped = m.robot and not robot
	Badges.played(m, best, skipped)
	m.queue_free()
	Settings.helping = false
	ui.way_out.visible = false
	Sound.static_noise(0.0)
	loose()
	return best


## The first time ever, he's told how it's played before it starts.
func _show_how(m: Mini) -> void:
	var l := m.teach()
	if l.is_empty() or G.flags.has(Mini.How.key(l)): return
	G.flags[Mini.How.key(l)] = true
	var h := Mini.How.new({"title": m.o.get("title", ""), "lines": l})
	h.hold_on(0.35)
	ui.over.add_child(h)
	if ui.black.color.a > 0.0: ui.fade(0.0, 0.4)
	await h.over
	h.queue_free()


## One go at it.
func _go(m: Mini) -> float:
	if not robot and not is_page(m): await _show_how(m)
	game_on = m
	m.robot = robot
	if not robot and not is_page(m): m.hold_on(0.7)
	Settings.asked = false
	Settings.helping = not robot and _helped.has(_kind(m))
	if Settings.helping: m.set_meta("helped", true)
	var wrong := Sound.bad
	ui.over.add_child(m)
	if ui.black.color.a > 0.0: ui.fade(0.0, 0.4) # whatever led up to it ended in the dark, and this is behind that
	ui.way_out.visible = not is_page(m)
	_way_out()
	if not robot and not is_page(m): _stuck(m)
	if robot and _robot.ways and not is_page(m): _robot.way_out(m)
	elif robot:
		m.t = 1.5
		m.robot = false
		m.set_process_input(false) # what was pressed in the last one doesn't count
		await _robot.seen("play")
		m.set_process_input(true)
		if _robot.clumsy and not is_page(m): _robot.flail(m)
		else: m.robot = true
	var s: float = await m.over
	if not robot and not is_page(m) and not m.robot: # it's counted over all his goes at it
		if s >= Badges.GOOD: _missed.erase(_kind(m))
		else: _missed[_kind(m)] = _missed.get(_kind(m), 0) + maxi(1, Sound.bad - wrong)
	game_on = null
	ui.way_out.visible = false
	Sound.static_noise(0.0)
	return s


const FEW := 4 # misses, before he's asked if he'd like some help
var _missed := {} # how often he's missed at each kind of small game, till he does well at it
var _helped := {} # the kinds he has extra help with, till he turns it off or stops playing
var _offered := {} # and the ones he's been told about


static func _kind(m: Mini) -> int:
	return m.get_script().get_instance_id()


func _way_out() -> void:
	ui.way_out.text = Controls.tidy("%s%s: a breather, or skip this" % ["Extra help is on     " if Settings.helping else "", Controls.key("pause")])


## It's a small game that can be made easier, and he's had enough trouble with it to want that. Game Night has its own say in how hard things are.
func can_help(m: Mini) -> bool:
	return Settings.lent < 0 and not stopper.is_valid() and (Settings.helping or Settings.asked and _offered.has(_kind(m)))


func lend_hand(m: Mini, on: bool) -> void:
	Settings.helping = on
	if on:
		if not m.has_meta("helped"): m.helped() # once in each go, or turning it off and on would add up
		m.set_meta("helped", true)
		_helped[_kind(m)] = true
	else: _helped.erase(_kind(m))
	_way_out()


## A few misses, or more than a minute, at one small game: say, once for each, that there's help to be had. And, once ever, that there's a way past it.
func _stuck(m: Mini, secs := 75.0) -> void:
	var before := Sound.bad
	var gone := 0.0
	var can := false
	while true:
		await get_tree().create_timer(minf(1.0, secs), false).timeout
		if not is_instance_valid(m) or m.ended or m != game_on or m.robot: return
		gone += minf(1.0, secs)
		var missed: int = Sound.bad - before + int(_missed.get(_kind(m), 0))
		can = Settings.asked and not Settings.helping and not _offered.has(_kind(m)) and Settings.lent < 0 and not stopper.is_valid()
		if can and (missed >= FEW or gone >= secs and missed > 0): break
		if not can and gone >= secs:
			if G.did("stuck_tip"): return
			break
	if can: _offered[_kind(m)] = true
	G.flags["stuck_tip"] = true
	var tip := "Tricky one? Press %s for some extra help with it, or to skip it." if can else "Stuck? Press %s and choose Skip this bit. The story carries on just the same."
	var p := ui.panel(Color(0.045, 0.045, 0.055, 0.94), UI.AMBER, 9)
	var l := ui.words(tip % Controls.key("pause"), 22, UI.AMBER, Kit.bold)
	if Settings.large:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size.x = 745
	p.add_child(l)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(p)
	p.reset_size()
	p.position = Vector2((m.size.x - p.size.x) / 2.0, (m.get_transform().affine_inverse() * (Vector2(0, 14) if not Settings.large else Vector2(0, size.y - 93.0))).y - (p.size.y if Settings.large else 0.0)) # with large text the page has its name up there
	p.modulate.a = 0.0
	var tw := p.create_tween()
	tw.tween_property(p, "modulate:a", 1.0, 0.3)
	tw.tween_interval(9.0)
	tw.tween_property(p, "modulate:a", 0.0, 0.6)
	tw.tween_callback(p.queue_free)


## Quit, tidily: everything goes first, then the program. Quitting mid sentence used to crash it on the way out.
static func leave(code := 0) -> void:
	var tree: SceneTree = Engine.get_main_loop()
	if me and me.story:
		me.story.let_go()
		for p: Place in me.places.values(): # the ones he isn't in are not on the tree
			p.queue_free()
		me.places.clear()
	for n in tree.root.get_children():
		n.queue_free()
	await tree.process_frame
	await tree.process_frame
	tree.quit(code)


## The case files, the dossier, and The Board: three pages of one folder.
func papers(which: String) -> void:
	while true:
		var m: Mini = (Wall.Page.new() if Wall.on() else Mini.Board.new()) if which == "board" else Petty.Book.new() if which == "book" else Secrets.Book.new() if which == "secrets" else Dossier.Page.new() if which == "people" else Cases.Files.new()
		var all := ["files", "people", "board"].filter(func(k: String) -> bool: return G.did("files") if k == "files" else k == "board" or Dossier.on())
		var called := {"files": "Files", "people": "Dossier", "board": "Board"}
		if which in ["book", "secrets"]: m.sides = ["", "Files"]
		elif all.size() == 2: m.sides = ["", called[all[1 - all.find(which)]]]
		elif all.size() > 2: m.sides = [called[all[posmod(all.find(which) - 1, all.size())]], called[all[posmod(all.find(which) + 1, all.size())]]]
		await play(m)
		if m is Wall.Page and m.opened != "":
			Wall.begin(self, m.opened)
			return
		if m is Dossier.Page and not m.way.is_empty():
			lead(m.way)
			return
		if m is Cases.Files and m.again != "":
			await story.again(m.again)
			return
		if m is Cases.Files and m.onto != "":
			await play(Atlas.new({"show": m.onto}))
			return
		if not m.flip:
			return
		if which in ["book", "secrets"]: which = "files"
		else: which = all[posmod(all.find(which) + m.leaf, all.size())]


func _zoom(which: String) -> float:
	return ZOOM.get(which, Extras.table("PLACES").get(which, {}).get("zoom", 11.0))


## Whether he's only walking about: not on a mission, and not with somebody after him.
func at_large() -> bool:
	return not story.parting and G.hero == "Norb" and G.special == "" and Dreams.on == "" and guards.is_empty() and not story.now.has("no_cases") and Atlas.mapped(place.key)


## What's in his coat, and off to wherever he's taking some of it.
func _coat() -> void:
	var m := Loot.Pockets.new()
	await play(m)
	if not m.off.is_empty(): lead(m.off)


func _map() -> void: await play(Atlas.new())


## Something he's looked up, and wants to walk to: [the place, the thing, what to call it]. It has the arrow till he's there.
var errand: Array = []


## Whether there's a way to it that he knows.
func leads(to: Array) -> bool:
	if to.is_empty() or not at_large() or Otherwise.lost(self): return false
	return story.target(to[1]) != null if G.place == to[0] else not story.trip_to(to[0], to[1]).is_empty()


func lead(to: Array) -> void:
	if not leads(to): return
	errand = to
	if not UI.arrowed(): return bark(Fresh.of(["Right. I've got a heading. I've got a purpose.", "On foot. It's how the pigeons did it.", "It's on the map. So it's real."]))
	bark(Fresh.of(["The arrow knows. I've had a WORD with it.", "Right. I've got a heading. I've got a purpose.", "On foot. It's how the pigeons did it.", "Thataway. I'd have gone thataway anyway.", "I'm not lost. I'm being ESCORTED.", "Follow the arrow. It hasn't lied to me yet.", "It's pointing at it. It's a bit rude, but it's clear.", "All right. Lead on. Not too fast.", "I've got the coat, I've got the legs, I've got the direction. That's all three."]))


func _still_going() -> bool:
	if not errand.is_empty() and (G.hero != "Norb" or G.special != "" or story.now.has("no_cases")): errand = []
	return not errand.is_empty()


## The same as below, for the map, which only wants to know.
func _errand_id() -> String: return story._way(errand[0], errand[1]) if _still_going() else ""


## What the arrow's on for that, from here.
func _errand() -> String:
	if not _still_going(): return ""
	var id := story._way(errand[0], errand[1])
	if G.place != errand[0]: return id
	var there: Variant = story.target(errand[1])
	if there == null:
		if tied(): return ""
		bark(Fresh.of(["Not here. That's suspicious.", "Gone out. Nobody said anything about going out.", "Not in. I'd have been in. I'm ALWAYS in.", "They were here. I can tell. There's a gap.", "Nobody. I had my opening line all ready.", "I've missed them. I've only missed them by an afternoon."]))
	if there == null or Vector2(there.x - norb.position.x, there.z - norb.position.z).length() < 2.6:
		errand = []
		return ""
	return id


func bark(text: String, who: Node3D = null) -> void:
	text = Hours.fit(text)
	var p := who if who else norb
	if p == null:
		return
	var c := UI.TEXT if p == norb else Color(UI.NAMES.get(p.who if p is Person else "", "d8d4c4"))
	if p == norb or p is Person: Said.note(G.hero if p == norb else p.who, text, UI.AMBER if p == norb else c)
	ui.bark(p, text, c, 2.05 * (p.scale.y if p is Person else 1.0))
	if p is Person:
		p.talking = 0.6 + text.length() * 0.05
		if p == norb and G.hero == "Goose":
			Sound.play("honk", -14.0, 1.25)
		elif p == norb and robot:
			_robot.count(text)


func give(id: String, quiet := false) -> void:
	if not G.has(id):
		G.items.append(id)
	if not quiet:
		Sound.play("item")
		ui.toast(G.ITEMS[id][0], G.ITEMS[id][1], UI.AMBER)


func take(id: String) -> void:
	G.items.erase(id)


func clue(id: String) -> void:
	if id in G.clues:
		return
	G.clues.append(id)
	Sound.play("clue")
	stage.lean_in()
	ui.toast("Clue: " + G.CLUES[id][0], G.CLUES[id][1])


var _shown: Node3D # what a scene pointed the picture at
var _left_from := Vector3.ZERO # where he was when a scene let go of him and the picture was still on something else


func _flat(v: Vector3) -> float: return Vector2(v.x, v.z).length()


func cam(what: Variant, zoom := 0.0) -> void:
	if what is String:
		what = place.spots[what]
	if what is Vector3:
		var n := Node3D.new()
		place.add_child(n)
		n.position = what
		stage.watch = n
	else:
		stage.watch = what
	_shown = stage.watch
	if norb: _left_from = norb.position
	if zoom > 0.0:
		stage.want_zoom = zoom


## How much of a place to show. If he's moved in or out, it stays how he likes it.
func _usual() -> float:
	return _zoom(place.key) - (2.5 if G.hero == "Goose" else 0.0)


func _closeness() -> float:
	return clampf(_usual() * Settings.near, 6.0, 22.0)


func _look_from(k: float) -> void:
	if Rooftops.on(): # it's only for up there
		stage.want_zoom = clampf(stage.want_zoom * k, 8.0, Rooftops.WIDE)
		return
	stage.want_zoom = clampf(stage.want_zoom * k, 6.0, 22.0)
	Settings.near = clampf(stage.want_zoom / _usual(), 0.6, 1.6)


func cam_back(zoom := 0.0) -> void:
	stage.watch = null
	stage.want_zoom = zoom if zoom > 0.0 else _closeness()


## Somebody who's called over from the other end of town does the part that nobody can see all at once. He's not kept standing there for it.
func _from_near(p: Person, way: PackedVector3Array) -> PackedVector3Array:
	const NEAR := 14.0
	var far := 0.0
	for i in way.size(): far += way[i].distance_to(way[i - 1] if i > 0 else p.position)
	if far < NEAR or place._img.is_empty() or place.seen(p.position): return way
	var at := p.position
	var start := at
	var left := way
	for i in way.size():
		while at.distance_to(way[i]) > 0.5:
			at = at.move_toward(way[i], 0.5)
			if place.seen(at) or at.distance_to(norb.position) < 5.0:
				p.position = start
				return left
			start = at
			left = way.slice(i)
		at = way[i]
	p.position = start
	return left


## Walks somebody somewhere and comes back when they are there.
func walk(p: Person, to: Variant, speed := 2.2, face := -999.0) -> void:
	var b: Vector3 = place.spots[to] if to is String else to
	var here := place
	var way := place.path(p.position, b)
	if robot and p == norb and busy == 0: push_error("ROBOT FAILED: he's walked somewhere while he's free to walk himself, at %s in %s" % [story.now.get("id", "?"), place.key])
	if busy > 0:
		way = _from_near(p, way)
		p.set_meta("called", true)
	for q in way:
		while is_instance_valid(p) and p.position.distance_to(q) > 0.08:
			var dt := get_process_delta_time()
			var d := q - p.position
			p.position += d.limit_length(minf(d.length(), speed * dt))
			p.speed = speed
			p.turn(atan2(d.x, d.z))
			await get_tree().process_frame
			if place != here:
				return
	if is_instance_valid(p):
		p.speed = 0.0
		p.remove_meta("called")
		if face > -900.0:
			p.turn(deg_to_rad(face))


func face(a: Variant, b: Variant) -> void: # either may have gone home by now
	if is_instance_valid(a) and is_instance_valid(b):
		a.face_to(b.global_position)


func snap_flash() -> void:
	ui.black.color = Color(1, 1, 1, 0.9 if Settings.jolts else 0.25)
	ui.fade(0.0, 0.5, Color.WHITE)


# ---------------------------------------------------------------- being taken

func _hover(at: Vector3) -> void:
	if _saucer:
		_saucer.queue_free()
		_saucer = null
	if at == Vector3.INF:
		return
	_saucer = Kit.prop("saucer")
	place.add_child(_saucer)
	_saucer.position = at
	_saucer.add_child(Kit.lamp(Vector3(0, -1.5, 0), Color("d0ffe0"), 3.0, 12.0))


func beam(at: Vector3) -> void:
	if _beam:
		_beam.queue_free()
		_beam = null
	if at == Vector3.INF:
		return
	var m := CylinderMesh.new()
	var tall := 8.4 if place.sky else 14.0 # up to the saucer, or through the roof
	m.top_radius = 0.7 if place.sky else 0.5
	m.bottom_radius = 1.35
	m.height = tall
	_beam = MeshInstance3D.new()
	_beam.mesh = m
	_beam.material_override = LastStreet._thin(Color(0.45, 1.0, 0.75, 0.16))
	_beam.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	place.add_child(_beam)
	_beam.position = at + Vector3(0, tall / 2, 0)
	_beam.add_child(Kit.lamp(Vector3(0, 1.5 - tall / 2, 0), Color("8affc8"), 4.0, 9.0))


func taken() -> void:
	lock()
	ui.quiet()
	Sound.music("")
	Sound.play("abduct")
	beam(norb.position)
	stage.shake = 0.5
	norb.pose = "panic"
	if place.sky:
		_hover(norb.position + Vector3(0, 9, 0))
	await wait(0.9)
	bark(["OH NO. OH YES. THE BAG! I FORGOT THE BAG!", "MY SODA'S STILL OPEN!", "MOM! MOM, IT'S HAPPENING! MOM!", "NOT THE HAIR!", "TELL THE FORUM!"][int(G.flags.get("times", 0)) % 5] if G.step_id != "signs" else "THE BAG! I FORGOT THE BAG AGAIN!")
	norb.pose = "float"
	var t := create_tween()
	t.set_parallel()
	t.tween_property(norb, "position:y", 5.5, 2.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	t.tween_method(func(k: float) -> void: stage.screen.material.set_shader_parameter("taken", k), 0.0, 1.0, 2.4)
	await wait(2.0)
	await ui.fade(1.0, 0.6, Color("d8ffe8"))
	t.kill()
	stage.screen.material.set_shader_parameter("taken", 0.0)
	G.flags["times"] = int(G.flags.get("times", 0)) + 1
	beam(Vector3.INF)
	_hover(Vector3.INF)
	loose()


## Set down again, from a height somebody got slightly wrong.
func dropped(line := "") -> void:
	lock()
	var y := norb.position.y
	norb.position.y = 5.0
	norb.pose = "float"
	beam(norb.position * Vector3(1, 0, 1))
	Sound.play("whoosh")
	ui.fade(0.0, 0.8, Color("d8ffe8"))
	var t := create_tween()
	t.tween_property(norb, "position:y", 1.2, 1.6)
	await t.finished
	beam(Vector3.INF)
	await wait(0.35)
	t = create_tween()
	t.tween_property(norb, "position:y", y, 0.22).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	await t.finished
	Sound.play("thud")
	stage.shake = 0.35
	norb.pose = "lie"
	await wait(1.1)
	if line != "":
		bark(line)
	await wait(1.2)
	norb.pose = "stand"
	loose()


# ================================================================ guards

func guard(who: String, look: String, points: Array, opts := {}) -> Person:
	var p: Person = opts.person if opts.has("person") else place.person(look, points[0].x, points[0].z, 0, "stand", who)
	var cone := MeshInstance3D.new()
	cone.mesh = ImmediateMesh.new()
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.vertex_color_use_as_albedo = true
	m.render_priority = 110 # after the outlines, which copy the picture as it was before
	cone.material_override = m
	cone.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	place.add_child(cone)
	guards.append({"p": p, "who": who, "points": points, "i": 0, "path": PackedVector3Array(), "wait": 1.0, "cone": cone, "bored": 0.0, "sleep": 0.0, "reach": opts.get("reach", 5.5), "speed": opts.get("speed", 1.5), "turns": opts.get("turns", false), "deaf": opts.get("deaf", false), "saw": 0.0})
	p.tree_exiting.connect(func() -> void:
		if is_instance_valid(cone): cone.queue_free())
	return p


func _guards(dt: float) -> void:
	var worst := 0.0
	for q in guards:
		var p: Person = q.p
		if not is_instance_valid(p):
			continue
		var cone: MeshInstance3D = q.cone
		if q.sleep > 0.0:
			q.sleep -= dt
			p.pose = "asleep"
			p.speed = 0.0
			cone.visible = false
			if q.sleep <= 0.0:
				p.pose = "stand"
				ui.bark(p, "...and that's why it's a trilby. Wait. What?", Color("a0e0a8"), 1.7)
			continue
		if q.bored > 0.0:
			p.speed = 0.0
		elif Racket.seeing_to(self, q, dt): pass
		elif q.wait > 0.0:
			q.wait -= dt
			p.speed = 0.0
			if q.turns and fmod(q.wait, 1.4) < dt:
				p.turn(p.rotation.y + PI * 0.75)
		elif q.path.is_empty():
			q.i = (q.i + 1) % q.points.size()
			q.path = place.path(p.position, q.points[q.i])
			if q.points.size() == 1:
				q.wait = 3.0
		else:
			var to: Vector3 = q.path[0]
			var d := to - p.position
			if d.length() < 0.1:
				q.path.remove_at(0)
				if q.path.is_empty():
					q.wait = randf_range(1.0, 2.4)
			else:
				p.position += d.limit_length(minf(d.length(), q.speed * dt))
				p.speed = q.speed
				p.turn(atan2(d.x, d.z))
		var reach: float = q.reach * Settings.by(0.8, 1.0) * (0.72 if norb.sneaking else 1.0) * Traits.noticed() * story.easier() * Nabbed.reach()
		var sees := false
		var to_me := norb.position - p.position
		if (locker == "" or q.get("onto", false)) and not tied() and q.bored <= 0.0 and not story.let_by and not Nabbed.fooled() and to_me.length() < reach:
			var a := absf(angle_difference(p.rotation.y, atan2(to_me.x, to_me.z)))
			# in beige, only somebody interesting gets noticed: running, sneaking or explaining
			var dull: bool = G.looks.get("coat", "") == "beige" and not norb.sneaking and norb.speed < 3.2 and norb.pose != "lecture"
			sees = not dull and not Rooftops.on() and (a < 0.62 or to_me.length() < 0.9) and place.clear(p.position, norb.position)
		if sees and Disguise.grace > 0.0: sees = false # they're still working out what was wrong with him
		elif sees and Disguise.fits(G.place, q.who): # one of them, as far as they know
			sees = false
			Disguise.eyed(self, q, dt)
		if sees:
			q.saw += dt * (1.75 - to_me.length() / reach * 1.1) * Settings.by(0.65, 1.0) * story.easier() # a second and a half from the far edge, to step back in
			if q.saw > 0.25 and not q.has("yelled"):
				q["yelled"] = true
				Sound.play("alert")
				ui.bark(p, "?", Color("ffb050"), 1.9)
			p.turn(atan2(to_me.x, to_me.z))
			q.wait = maxf(q.wait, 0.6)
		else:
			q.saw = maxf(0.0, q.saw - dt * 0.5)
			if q.saw == 0.0:
				q.erase("yelled")
		worst = maxf(worst, q.saw)
		_draw_cone(q, reach)
	worst = maxf(worst, minf(0.99, Disguise.bar(self, dt)))
	alarm = worst
	ui.show_caught(worst)
	if worst >= 1.0 and not tied() and not robot:
		for q in guards:
			q.saw = 0.0
			q.erase("heard")
		Tucked.get_out(self)
		Sound.play("caught")
		story.caught()


func _draw_cone(q: Dictionary, reach: float) -> void:
	var p: Person = q.p
	var im: ImmediateMesh = q.cone.mesh
	q.cone.visible = p.visible and not story.let_by and not Nabbed.fooled()
	im.clear_surfaces()
	if not q.cone.visible:
		return
	im.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
	var c := Color(1.0, 0.85, 0.3, 0.30).lerp(Color(1.0, 0.25, 0.2, 0.5), clampf(q.saw * 1.6, 0, 1))
	if q.saw < 0.05 and Disguise.fits(G.place, q.who): c = Color(0.45, 0.9, 0.75, 0.2) # they'll see him, and that's all right
	var last := Vector3.ZERO
	for i in 15:
		var a := p.rotation.y - 0.62 + 1.24 * i / 14.0
		var dir := Vector3(sin(a), 0, cos(a))
		var far := reach
		var s := 0.4
		while s < reach:
			if not place.clear(p.position + dir * (s - 0.4), p.position + dir * s):
				far = s - 0.3
				break
			s += 0.4
		var e := p.position + dir * far + Vector3(0, 0.05, 0)
		if i > 0:
			im.surface_set_color(c)
			im.surface_add_vertex(p.position + Vector3(0, 0.05, 0))
			im.surface_set_color(Color(c, c.a * 0.25))
			im.surface_add_vertex(last)
			im.surface_set_color(Color(c, c.a * 0.25))
			im.surface_add_vertex(e)
		last = e
	im.surface_end()


func _lecture(dt: float) -> void:
	if story.now.has("horde"): return # it squirts, on mornings like that
	if Bike.on:
		if not tied() and Input.is_action_just_pressed("g_lecture"): Bike.ring(self)
		return
	if Chase.on():
		if not tied() and Input.is_action_just_pressed("g_lecture"): Chase.shout(self)
		return
	var on := Input.is_action_pressed("g_lecture") and not tied() and locker == ""
	if G.hero == "Goose":
		if on and Input.is_action_just_pressed("g_lecture"): Flock.honk(self)
		return
	var best: Person = null
	var far := 3.6 # a guard can hear him from a little farther off
	if on:
		for n: String in place.folk:
			var p: Person = place.folk[n]
			if p.pose != "asleep" and p.position.distance_to(norb.position) < (minf(far, 3.6) if not guards.is_empty() and guards.any(func(q: Dictionary) -> bool: return is_same(q.p, p)) else minf(far, 2.9)) and place.clear(norb.position, p.position):
				far = p.position.distance_to(norb.position)
				best = p
	if not on:
		speaking = 0.0
		for q in guards:
			q.bored = maxf(0.0, q.bored - dt)
		if norb.pose == "lecture":
			norb.pose = "stand"
		return
	norb.pose = "lecture"
	norb.speed = 0.0
	norb.talking = 0.2
	if Input.is_action_just_pressed("g_lecture"): Needs.yawn(self)
	if G.hero == "Norb": Explain.go(self, best, dt, Input.is_action_just_pressed("g_lecture"))
	if speaking == 0.0:
		if G.hero != "Norb":
			var said: Array = Story.other().ACTUALLYS
			bark(Fresh.of(said))
		if best == null:
			G.flags["alone"] = true
	speaking += dt * Traits.bores()
	Traits.learn("explain", dt * 0.4)
	if best:
		norb.face_to(best.position)
		for q in guards:
			if q.p == best:
				q.bored = 0.4
				q.saw = maxf(0.0, q.saw - dt * 0.5)
		if best.pose in ["stand", "bored"]:
			best.pose = "bored"
			best.face_to(norb.position)
		if speaking > Settings.by(1.3, 1.9):
			speaking = 0.001
			var guard_ := false
			for q in guards:
				if q.p == best:
					q.sleep = 15.0
					guard_ = true
			best.pose = "asleep"
			Sound.play("sleep")
			G.flags["bored"] = int(G.flags.get("bored", 0)) + 1
			if not guard_:
				var who := best
				var napping: WeakRef = weakref(who) # he may have left by then
				get_tree().create_timer(7.0, false).timeout.connect(func() -> void:
					var one: Person = napping.get_ref()
					if one and one.pose == "asleep":
						one.pose = "stand"
						ui.bark(one, Fresh.of(["Huh? Yes. Fascinating.", "Mm? Is it over?", "I was resting my whole head.", "Right. Right. The second thing you said.", "I'm with you. I was with you till \"actually\".", "No, no. Keep going. I've got my good ear shut.", "Is it still today?"])))


# ================================================================ every frame

var _damp := 0.0
var _kept := 0.0 # since the last time it saved by itself
var _medal := 0.0 # since he last looked in the mirror


func _process(dt: float) -> void:
	if not robot: Kit.get_ahead(20.0 if playing and ui.black.color.a > 0.99 else 2.0 if playing else 4.0, Person.get_ready)
	if absf(hour - _light_to) > 0.01:
		hour = Hours.wind(hour, _light_to, dt) if ui.black.color.a < 0.99 else _light_to # nobody sees the hands go round in the dark
	stage.light(hour)
	if not playing or norb == null or place == null:
		return
	G.seconds += dt
	free_for += dt
	_quiet = 0.0 if tied() else _quiet + dt
	if G.due and _quiet > 0.2 and not midway(): G.save(true)
	Sound.air(Ambience.now(self, dt), 1.0 if weather.amount < 0.3 else 0.35)
	Earshot.listen(self)
	_puffing = false
	Bike.watch(self, dt)
	if tied() or stage.watch == null or stage.watch != _shown: _left_from = norb.position
	elif story._doing == "" and free_for > 0.6 and (_flat(norb.position - _left_from) > 5.0 or _flat(norb.position - stage.watch.global_position) > 6.0): # a scene's over and never gave the picture back: it comes along with him anyway
		if robot: push_error("ROBOT FAILED: the picture stayed behind, at %s in %s" % [story.now.get("id", "?"), place.key])
		cam_back()
	if not tied():
		_move(dt)
		if norb: _excuse_me(dt)
		var by := Input.get_axis("g_near", "g_farther") if ui.over.get_child_count() == 0 else 0.0
		if by != 0.0: _look_from(exp(by * dt * 0.95)) # for as long as it's held, and a little push goes slowly
	elif norb.speed > 0.0 and route.is_empty() and ((norb.position - _stood) * Vector3(1, 0, 1)).is_zero_approx(): # unless a scene is walking him somewhere: he slid there with his legs together
		norb.speed = 0.0
	if tied(): _led = false # whatever comes next, he isn't being led about any more
	_stood = norb.position if norb else Vector3.ZERO
	if not robot: Wind.tick(self, dt, _puffing)
	_let_go(dt)
	_lights_on(dt)
	if not tied() and story.now.has("tick"):
		story.now.tick.call(dt)
		if norb == null or place == null:
			return
	if place.key == "moon" and norb.pose == "stand": # one sixth of everything
		_bounce = fmod(_bounce + dt * 1.15, 1.0) if norb.speed > 0.4 or _bounce > 0.05 else 0.0
		norb.position.y = 4.0 * _bounce * (1.0 - _bounce) * clampf(0.2 + norb.speed * 0.09, 0.2, 0.6)
	elif place.key == "moon" and norb.pose == "lecture" and norb.position.y > 0.0: # he's begun to explain something half way up
		_bounce = 0.0
		norb.position.y = maxf(0.0, norb.position.y - dt * 1.2)
	life.tick(dt)
	if not tied() and G.hero == "Norb" and G.special == "":
		Extras.tick(self, dt)
		Pace.tick(self, dt)
	_kept += dt
	if _kept > 60.0 and not midway() and G.special == "": # in case the lights go out
		_kept = 0.0
		G.save(true)
	_medal += dt
	if _medal > 7.0 and not tied() and G.special == "":
		if G.hero != "Norb": _medal = 0.0
		elif robot:
			_medal = 0.0
			Medals.give(self)
		elif Medals.some(self): _medal = 0.0
	Rooftops.mind(self)
	place.tick(dt, norb.position)
	_lecture(dt)
	_guards(dt)
	_reach(dt)
	if norb == null or place == null: return
	_moods(dt)
	ui.walked = ui.walked + dt if norb.speed > 0.3 and not tied() else minf(ui.walked + dt, 0.0)
	var eye := stage.watch
	var to := (eye.global_position if eye and is_instance_valid(eye) else norb.position) + Vector3(0, 0.8, 0)
	if not (eye and is_instance_valid(eye)):
		_ahead = _ahead.lerp(norb.facing() * minf(norb.speed, 4.8) * 0.36, 1.0 - exp(-dt * 2.4)) if not Bike.on else Vector3.ZERO
		to += Bike.look(dt) if Bike.on else _ahead
	else: _ahead = Vector3.ZERO
	stage.wide = lerpf(stage.wide, 0.13 * clampf(Bike.speed / Bike.TOP, 0.0, 1.0) if Bike.on and not tied() else 0.0, 1.0 - exp(-dt * 1.6))
	stage.focus = stage.focus.lerp(to, 1.0 - exp(-dt * 5.0))
	RenderingServer.global_shader_parameter_set("player_at", norb.position)
	torch.light_energy = lerpf(torch.light_energy, (3.0 if G.did("torch_on") else 0.0) * (1.0 if sin(Time.get_ticks_msec() * 0.011) > -0.985 else 0.4), 0.3)
	torch.visible = torch.light_energy > 0.05
	halo.position = norb.position + Vector3(0, 1.3, 0) + stage.cam.global_basis.z * 1.9
	halo.light_energy = lerpf(halo.light_energy, stage.gloom(), 1.0 - exp(-dt * 4.0))
	halo.visible = halo.light_energy > 0.03
	var m: Variant = story.target()
	ui.target = m if not Otherwise.lost(self) else null
	var way_to := _errand()
	var c := way_to if way_to != "" else story.case_id()
	_aims = [story.goal_id(), c]
	var on_case := Track.on_case() or way_to != ""
	var todays := Today.corner() if way_to == "" and G.follow == "" and Track.story_goal() == "" else ["", ""]
	ui.target_case = story.target(c) if c != "" and not Otherwise.lost(self) else null
	if Tonight.gathered(): ui.case_line("", "") # nobody's looking at a list
	elif way_to != "": ui.case_line("To: " + ("where it goes" if errand[2] == "there" else str(errand[2])), Atlas.road(errand[1] if errand[0] == "pudding" and G.place == "basement" else way_to, errand[0]))
	elif todays[0] != "": ui.case_line(todays[0], todays[1])
	else: ui.case_line(Track.title(G.follow) + ("   " + Cases.tally(G.follow) if Cases.clues(G.follow).y > 0 else "") if on_case or Track.waiting() else "", story.case_hint(G.follow) if on_case or Track.waiting() else "")
	ui.street.callv(Trouble.says())
	ui.tracking("ERRAND" if way_to != "" else Track.kind(G.follow if on_case else Track.STORY) if Track.here() and todays[0] == "" else "", ("%s The notebook" if Track.book() else "%s The Files") % Controls.key("board") if Track.choice() and Hints.wanted("track", self) else "", on_case, story.now.get("only_case", "") == "" or not on_case)
	var hh := int(hour) % 24
	ui.clock.text = "%d:%02d %s" % [(hh + 11) % 12 + 1, int(fmod(hour, 1.0) * 60), "AM" if hh < 12 else "PM"] if place.sky and place.key not in ["home", "hill", "lake", "fair"] or place.key == "basement" else {"home": "HALF PAST GOO", "moon": "STILL THURSDAY", "mall": "ALWAYS NOON", "hill": "LATE", "lake": "BUG O'CLOCK", "fair": "TENDER O'CLOCK", "office": "OFFICE HOURS", "plant": "TOUR TIME", "airport": "NOW BOARDING", "sim": "12:00 12:00", "noir": "8:14, STILL", "lint": "LAUNDRY DAY", "dream": "ZZZ O'CLOCK", "school": "PAST THE BELL", "under": "3:33 AM", "zib": "HALF PAST GOO", "con": "HUMAN O'CLOCK"}.get(place.key, Extras.table("PLACES").get(place.key, {}).get("clock", Undercover.job_at(place.key).get("clock", "??:??")))
	if busy == 0 and ui.over.get_child_count() == 0 and not Chase.on():
		Hints.tick(self, dt)
		var talked := ui.barks.any(func(q: Array) -> bool: return q[1].visible and q[1].get_rect().intersects(ui.hint_box.get_rect().grow(4.0))) # never over what somebody's saying
		var bit := "" if Bike.on or talked else Hints.one(self, dt)
		if bit != "" and ui.hints.text != bit:
			ui.hints.text = bit
			ui.hint_box.reset_size()
		ui.hint_box.modulate.a = 0.0 if talked else move_toward(ui.hint_box.modulate.a, 1.0 if bit != "" else 0.0, dt * 4.0)
		var feet := stage.to_screen(norb.position) + Vector2(-ui.hint_box.size.x / 2, 22)
		ui.hint_box.position = feet.clamp(Vector2(8, 8), size - ui.hint_box.size - Vector2(8, 8)).round()
	else:
		ui.hints.text = ""
		ui.hint_box.modulate.a = 0.0


var _going := Vector3.ZERO # he takes a moment to get up to speed, and another to stop
var _ahead := Vector3.ZERO # what's in front of him matters more than what's behind, so the camera leans that way
var _running := false
var _puffing := false # he ran, this step
var _stood := Vector3.ZERO # where he was, a frame ago


func _move(dt: float) -> void:
	if locker != "":
		norb.speed = 0.0
		return
	var s := Controls.stick()
	if norb.pose == "lecture":
		return
	if _led and not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): _led = false
	if _led and Time.get_ticks_msec() > _led_at:
		_led_at = Time.get_ticks_msec() + 160
		route = place.path(norb.position, stage.to_ground(get_viewport().get_mouse_position(), norb.position.y))
		_still_t = 0.0
	if Settings.run_on and Input.is_action_just_pressed("g_run"): _running = not _running
	if s.length() < 0.1 and route.is_empty(): _running = false
	var run := (_running if Settings.run_on else Input.is_action_pressed("g_run")) and not norb.sneaking
	run = run and (G.fizz > 0.05 and (not Needs.dry or Needs.spared(self)) or G.hero != "Norb" or Chase.on()) and Wind.can(self)
	if Bike.on:
		Bike.ride(self, dt, run)
		return
	var pace := Traits.pace(run, norb.sneaking)
	if run: pace *= Wind.pace(self)
	elif not norb.sneaking: pace *= Needs.legs(self)
	if story.now.has("slow"): pace *= float(story.now.slow.call())
	if robot:
		pace = 7.0
	var step := Vector3.ZERO
	if s.length() > 0.1:
		_led = false # or he'd go back to following the pointer
		route = PackedVector3Array()
		route_use = ""
		var dir := (Vector3(1, 0, -1) * s.x + Vector3(1, 0, 1) * s.y).normalized()
		_going = _going.move_toward(dir * pace * minf(1.0, s.length()), dt * 22.0) if not robot else dir * pace
		step = _going * dt
	elif route.size() in [1, 2] and route_use.begins_with("@") and place.things.has(route_use) and _in_reach(route_use) < 90.0 and not robot:
		route = PackedVector3Array() # near enough to talk to
	elif not route.is_empty():
		var d := route[0] - norb.position
		d.y = 0
		if d.length() < 0.12:
			route.remove_at(0)
			_still_t = 0.0
		else:
			step = d.limit_length(minf(d.length(), pace * dt))
			_still_t += dt
			if _still_t > 1.2:
				route = PackedVector3Array()
	elif _going.length() > 0.3 and route_use == "":
		_going = _going.move_toward(Vector3.ZERO, dt * 26.0)
		step = _going * dt
	elif route_use != "":
		var id := route_use
		route_use = ""
		if place.things.has(id) and _in_reach(id) < 90.0:
			use(id)
			return
	if step.length() > 0.0001:
		var before := norb.position
		norb.position = place.round_off(norb.position, step) if not robot else place.slide(norb.position, step)
		norb.speed = (norb.position - before).length() / maxf(dt, 0.0001)
		if norb.speed > 0.4: norb.turn(atan2(step.x, step.z))
		if norb.pose in ["sit", "lie", "type"]:
			norb.pose = "stand"
		_idle = 0.0
		if run and norb.speed > 2.8:
			_puffing = true
		if run and norb.speed > 2.8 and G.hero == "Norb": # nobody else runs on his soda
			G.fizz = maxf(0.0, G.fizz - dt * 0.006 * Traits.thirst() * Moods.running() * (1.0 - Traits.level("cardio") * 0.05))
			Traits.learn("cardio", dt * 0.25)
		if norb.sneaking and norb.speed > 0.5:
			Traits.learn("sneak", dt * 0.4)
	else:
		norb.speed = 0.0
		_idle += dt
		if _idle > (13.0 if Traits.has("mutter") else 26.0) and not robot:
			_idle = 0.0
			bark(story.muse())


## Nobody gets walked through: he goes round whoever's in the way. If there's no way round, in a doorway or a corner, he
## squeezes past after a moment, so that nobody can ever shut him in.
var _squeeze := 0.0
func _excuse_me(dt: float) -> void:
	if robot or locker != "" or norb.speed < 0.1 and _going.length() < 0.5: return
	var met := false
	for q: Variant in place.folk.values():
		if not is_instance_valid(q) or q == norb or not q.visible or absf(q.position.y - norb.position.y) > 1.0: continue
		var off: Vector3 = (norb.position - q.position) * Vector3(1, 0, 1)
		var far := off.length()
		if far >= ROUND + 0.12: continue
		met = true
		var ahead := norb.facing()
		if _squeeze > 0.7: # or he's stuck on the door frame
			if norb.speed < 0.4: norb.position = place.slide(norb.position, -off.slide(ahead).limit_length(dt * 2.0))
			continue
		if far >= ROUND: continue
		var out := off / far if far > 0.02 else -ahead
		var by := out.cross(Vector3.UP) # and a bit to the side, whichever he's nearer to already
		if by.dot(ahead) < 0.0: by = -by
		norb.position = place.slide(norb.position, (out * (ROUND - far) + by * dt * 1.2).limit_length(dt * 5.0))
	_squeeze = _squeeze + dt if met else maxf(0.0, _squeeze - dt * 3.0)


const ROUND := 0.5 # how close he gets to anybody


const SECOND := ["sp_catalog"] # it's right up against something he'd rather have: the cat


func _in_reach(id: String) -> float:
	var q: Dictionary = place.things[id]
	if q.has("aloft") != place.up_there(norb.position): return 99.0 # one of them is on a roof, and the other isn't
	var d: Vector3 = (q.at - norb.position) * Vector3(1, 0, 1)
	if q.has("aloft"): return d.length() if d.length() <= q.reach else 99.0
	if d.length() > q.reach + 0.35:
		return 99.0
	if q.has("door") and q.door.lock == "":
		return 99.0
	var there: Vector3 = q.at + (norb.position - q.at).limit_length(q.get("near", 0.1))
	if not q.has("door") and not place.clear(norb.position, there):
		return 99.0
	return d.length() - (0.4 + 0.4 * smoothstep(0.6, 0.95, norb.facing().dot(d.normalized())) if norb.facing().dot(d.normalized()) > 0.5 else 0.0) - ((1.0 if norb.facing().dot(d.normalized()) > 0.3 else 0.25) if story.wants(id) else 0.0) - (0.8 if id in _aims else 0.0) - (0.2 if id.begins_with("@") else 0.0) + (0.5 if id.begins_with("x_") or id.begins_with("so_") or Life.WHO.has(id.substr(1)) else 0.0) + (0.45 if id in SECOND else 0.0)


var _about: Array[String] = [] # what's close enough to bother with, out of the thousand things in town, and everybody
var _about_was: Array = []
var _about_ids: Array = []
var _about_next: Array[String] = [] # what's been found of the next lot, and how far through them all it's got
var _about_at := 0
var _about_from := Vector3.ZERO # where he was when it began on them

func _look_about() -> void:
	var was := _about_was
	if was.is_empty() or was[0] != place or robot and was[1] != place.things.size() or (was[2] as Vector3).distance_squared_to(norb.position) > 9.0: # all of them
		_about_was = [place, place.things.size(), norb.position]
		_about_ids = place.things.keys()
		_about = _close_by(0, _about_ids.size())
		_about_next = []
		_about_at = 0
		_about_from = norb.position
		place.fresh.clear()
		return
	if not place.fresh.is_empty(): # what's only just been put down, straight away
		for id in place.fresh:
			if id not in _about: _about.append(id)
			if id not in _about_next: _about_next.append(id)
		place.fresh.clear()
	var each := ceili(_about_ids.size() / 8.0) # or else an eighth of them each frame: all of them every so often is a hitch
	_about_next += _close_by(_about_at, _about_at + each)
	_about_at += each
	if _about_at < _about_ids.size(): return
	if was[1] != place.things.size():
		was[1] = place.things.size()
		_about_ids = place.things.keys()
	was[2] = _about_from
	_about_from = norb.position
	_about = _about_next
	_about_next = []
	_about_at = 0


func _close_by(from: int, till: int) -> Array[String]:
	var l: Array[String] = []
	var x := norb.position.x
	var z := norb.position.z
	for i in range(from, mini(till, _about_ids.size())):
		var id: String = _about_ids[i]
		var q: Variant = place.things.get(id)
		if q == null: continue
		var far: float = q.reach + 3.0
		var at: Vector3 = q.at
		if absf(at.x - x) < far and absf(at.z - z) < far or id.begins_with("@"): l.append(id)
	return l


var _verb := ""
var _verb_of := ""
var _verb_for := 0

## Which one he'd use from here, facing this way. What it was a moment ago stays, unless something's clearly nearer, so it
## doesn't flicker between two of them.
func _nearest(was := "") -> String:
	var got := ""
	var best := 90.0
	for id in _about:
		if not place.things.has(id): continue
		var d := _in_reach(id) + (0.6 if id == Bike.THING else 0.0) - (0.12 if id == was else 0.0) # whatever it's parked by comes first
		if d < 90.0 and (TryIt._on != "" or id.begins_with("ty_")): d += TryIt.shy(self, id)
		if d < best and story.usable(id):
			best = d
			got = id
	return got


var _pressed := 0.0 # he pressed the button a step too soon: it still counts for this long

func _reach(dt := 0.0) -> void:
	var was := near
	near = ""
	_pressed = maxf(0.0, _pressed - dt)
	if not tied() and locker == "":
		_look_about()
		near = _nearest(was)
		if _pressed > 0.0 and near != "" and not Bike.on and ui.over.get_child_count() == 0:
			_pressed = 0.0
			use(near)
			return
	else: _pressed = 0.0
	aim = Aim.near(self) if locker == "" and not tied() and not Bike.on else ""
	var n: Node3D = place.things[near].node if near != "" else null
	if n != _glow_on:
		if _glow_on and is_instance_valid(_glow_on):
			_tint(_glow_on, 0.0)
		_glow_on = n
		if n:
			_tint(n, 0.16)
	if locker != "":
		ui.prompt.visible = not tied()
		ui.prompt_label.text = "%s  Step out" % Controls.key("use")
		_prompt_at(norb.position + Vector3(0, 2.3, 0))
	elif near != "" and not (Bike.on and Bike.speed > 3.0):
		ui.prompt.visible = ui.over.get_child_count() == 0
		_verb_for -= 1
		if near != _verb_of or _verb_for <= 0 or robot: # there are ninety files to ask, and it hardly ever changes
			_verb_of = near
			_verb_for = 12
			_verb = story.verb(near)
		if aim == "": ui.prompt_label.text = "%s  %s" % [Controls.key("use"), _verb]
		else: ui.prompt_label.text = Aim.words() if _aimed_at(near) else "%s  %s     %s" % [Controls.key("use"), _verb, Aim.words()]
		_prompt_at(place.things[near].at + Vector3(0, 2.05 if near.begins_with("@") else _top_of(place.things[near]), 0))
	elif aim != "":
		ui.prompt.visible = ui.over.get_child_count() == 0
		ui.prompt_label.text = Aim.words()
		_prompt_at(place.things[aim].at + Vector3(0, _top_of(place.things[aim]), 0))
	else:
		ui.prompt.visible = false


## Any of the gnomes is the gnomes.
func _aimed_at(id: String) -> bool: return aim != "" and (id == aim or aim == "gnome0" and id.begins_with("gnome"))


## How high to hang the prompt over a thing, so that it doesn't cover what it's about.
func _top_of(q: Dictionary) -> float:
	if q.has("door"): return 2.2
	if not q.has("top"):
		var top := 0.0
		var n: Node3D = q.node
		for m: Node in [n] + n.find_children("*", "MeshInstance3D", true, false):
			if m is MeshInstance3D:
				var b: AABB = (m as MeshInstance3D).global_transform * (m as MeshInstance3D).get_aabb()
				top = maxf(top, b.end.y)
		q.top = clampf(top + 0.15, 1.5, 2.5)
	return q.top


func _prompt_at(p: Vector3) -> void:
	ui.prompt.reset_size()
	var q := stage.to_screen(p) - Vector2(ui.prompt.size.x / 2, ui.prompt.size.y)
	var hat := stage.to_screen(norb.position + Vector3(0, 2.1, 0))
	var chin := stage.to_screen(norb.position + Vector3(0, 1.3, 0))
	if Rect2(q, ui.prompt.size).intersects(Rect2(hat.x - 24, hat.y, 48, chin.y - hat.y)): # not over his face
		q.y = hat.y - ui.prompt.size.y - 2
	var top := stage.to_screen(p)
	ui.about = Rect2(top.x - 40, top.y, 80, maxf(0.0, stage.to_screen(Vector3(p.x, 0, p.z)).y - top.y))
	ui.prompt.position = q.clamp(Vector2(8, 8), size - ui.prompt.size - Vector2(8, 44)).round()


func _tint(n: Node3D, a: float) -> void:
	var c := Color(1.0, 0.95, 0.85, a) if n is Person else Color(0.75, 1.0, 0.85, a) # green looks ill on a face
	if n is MeshInstance3D:
		n.set_instance_shader_parameter("flash", c)
	else:
		for m in n.find_children("*", "MeshInstance3D", true, false):
			m.set_instance_shader_parameter("flash", c)


func use(id: String) -> void:
	if tied() or not place.things.has(id):
		return
	Bike.leave(self)
	var q: Dictionary = place.things[id]
	norb.face_to(q.at)
	Sound.play("tick", -10.0)
	if id.begins_with("hide"):
		Tucked.get_in(self, id)
		return
	story.use(id)


func _moods(dt: float) -> void:
	_mood_t -= dt
	if G.hero != "Norb": # how he's doing keeps till he's back
		if _mood_t <= 0.0:
			_mood_t = 0.5
			ui.show_moods([])
		return
	if norb.pose in ["sit", "type"]:
		Traits.learn("sit", dt * 0.4, busy == 0) # he learns it all the same, but not out loud in the middle of a scene
	G.fizz = maxf(0.0, G.fizz - dt / 1500.0 * Traits.thirst())
	var out := place.sky and not place.snow and place.key == "pudding" and place.inside < 0 and hour > 8 and hour < 18.5 and weather.amount < 0.3
	if weather.soaked(): _damp = minf(1.0, _damp + dt / 25.0 * Chill.wets())
	else: _damp = maxf(0.0, _damp - dt / 40.0)
	G.sun = clampf(G.sun + (dt / (75.0 if Traits.has("pale") else 150.0) / Gear.sun() / Stock.k("sun") if out else -dt / 60.0), 0.0, 1.0)
	G.nerve = clampf(G.nerve + (dt / 200.0 * Perks.k("rest") if place.key in ["basement", "zib"] else -dt / 2600.0 * Traits.people()), 0.0, 1.0)
	if _mood_t > 0.0:
		return
	_mood_t = 0.5
	ui.show_moods(Moods.corner(self, 0.5) if busy == 0 and not Moods.held(self) else [])


# ================================================================ buttons

func _unhandled_input(e: InputEvent) -> void:
	Controls.note(e)
	if e.is_action_pressed("g_pause") and playing and (tied() or ui.over.get_child_count() > 0):
		get_viewport().set_input_as_handled()
		pause()
		return
	if e.is_action_pressed("g_back") and in_a_game(): # back leads out of everything
		get_viewport().set_input_as_handled()
		pause()
		return
	if ui.handle(e):
		get_viewport().set_input_as_handled()
		return
	if not playing or tied() or norb == null or ui.over.get_child_count() > 0:
		return
	Hints.pressed(e, self)
	if Bike.pressed(self, e): return
	if e.is_action_pressed("g_use"):
		if locker != "":
			Tucked.get_out(self)
		elif near != "":
			use(near)
		elif norb.speed > 0.5: _pressed = 0.22
	elif e.is_action_pressed("g_sneak"):
		norb.sneaking = not norb.sneaking
	elif e.is_action_pressed("g_pause"):
		pause()
	elif G.special != "" and (e.is_action_pressed("g_board") or e.is_action_pressed("g_photo") or e.is_action_pressed("g_bag") or e.is_action_pressed("g_map")):
		bark(Fresh.of(["Not tonight. Tonight there's only ONE file.", "I don't need that. I need cocoa. I mean coffee."]))
	elif G.hero != "Norb" and (e.is_action_pressed("g_board") or e.is_action_pressed("g_photo") or e.is_action_pressed("g_bag") or e.is_action_pressed("g_map")):
		bark(Story.other().FILES)
	elif e.is_action_pressed("g_map") and Atlas.mapped(place.key):
		_map()
	elif e.is_action_pressed("g_bag"):
		_coat()
	elif e.is_action_pressed("g_board"):
		papers("board" if story.now.id == "board" or not G.did("files") else "book" if Petty.on() and G.follow == "petty" else "secrets" if Secrets.on() and G.follow == "hiding" else "files")
	elif e.is_action_pressed("g_torch") and G.has("torch") and G.hero == "Norb":
		G.flags["torch_on"] = not G.did("torch_on")
		Sound.play("tick")
	elif e.is_action_pressed("g_photo") and G.has("camera"):
		photo()
	elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_WHEEL_UP:
		_look_from(0.88)
	elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
		_look_from(1.14)
	elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and locker == "":
		_click(e.position)


var _led := false # still held down, on open ground: he follows the pointer
var _led_at := 0


func _click(at: Vector2) -> void:
	var best := ""
	var far := 46.0
	for id: String in place.things:
		var q: Dictionary = place.things[id]
		if not story.usable(id) or not (q.node as Node3D).is_visible_in_tree():
			continue
		var d := stage.to_screen(q.at + Vector3(0, 0.7, 0)).distance_to(at)
		if d < far:
			far = d
			best = id
	var to: Vector3 = place.things[best].at if best != "" else stage.to_ground(at, norb.position.y)
	route_use = best
	_led = best == ""
	_led_at = Time.get_ticks_msec() + 200
	if best != "" and _in_reach(best) < 90.0:
		route = PackedVector3Array()
		return
	route = place.path(norb.position, to)
	_still_t = 0.0


func photo() -> void:
	if story.now.get("id", "") == "ge_film":
		Sound.play("camera")
		bark(Fresh.of(["It made the noise. That's all it does, till there's film in it.", "Click. That one was for practice."]))
		return
	if story.no_camera():
		bark(Fresh.of(["The camera's under the cow. I can't get to it without getting to all of me.", "I'm a cow. Cows don't take pictures. They only look like they're about to."] if story.now.id in ["cow47", "lanyard", "records"] else ["The camera's at reception. In a little tray, with my keys.", "They took my camera. They gave me a ticket for it. It's got nine digits."]))
		return
	var want := Aim.near(self) # what a mission's asked for comes before anything he only happens to be nearer to
	var up := Aim.high(self, want)
	if up != Vector3.ZERO and Lens.missing(self, Cases.next(G.follow)): return
	if await SdDesk.photo(self): return # one for the paper: he looks through it
	lock()
	norb.pose = "hold"
	await wait(0.25)
	Sound.play("camera")
	snap_flash()
	var hit := ""
	var far := Aim.NEAR * Lens.zoom()
	var at := Vector3.ZERO
	if want != "":
		hit = want
		at = Aim.spot(self, want)
	for id: String in Story.ODDITIES if want == "" else {}:
		for q: Vector3 in story.sights(id):
			if q.distance_to(norb.position) < far and Aim.sees(self, q):
				far = q.distance_to(norb.position)
				hit = id
				at = q
	var them: Person = null
	if want == "" and (hit == "" or hit in G.photos and Photos.tex(hit) != null): # he's got that one, so whoever's nearest will do
		far = 3.6
		for q: Person in place.folk.values():
			if q != norb and q.visible and q.position.distance_to(norb.position) < far:
				far = q.position.distance_to(norb.position)
				them = q
		if them: hit = ""
	norb.visible = false # he's behind the camera, and it's all white anyway
	await get_tree().process_frame
	await get_tree().process_frame
	var im: Image = await Lens.look(stage, at + up) if up != Vector3.ZERO else Photos.look(stage, at if hit != "" else them.position if them else norb.position)
	norb.visible = locker == "" # through the slats, he's still in there
	var new := hit != "" and Photos.tex(hit) == null
	if im:
		Photos.keep(im, hit if hit != "" else Photos.own_name(place.key, them.who.get_slice(",", 0) if them else ""))
	await wait(0.3)
	norb.pose = "stand"
	loose()
	if want != "" and await Aim.got(story, want): return
	if them:
		G.looked["shot_" + them.who] = true
		bark(Fresh.of(["Got you. For the file.", "Don't move. Too late. You moved.", "Say \"disclosure\".", "That's going on the line.", "Hold still. Holding still is ALSO suspicious.", "You blinked. That's fine. That's EVIDENCE of blinking.", "One for me, and one for the drawer.", "That's your good side. I've got files on the other one.", "Lovely. I mean, noted.", "Look natural. ...No. More natural than that."]))
		var back: String = Photos.SAYS.get(them.who.get_slice(",", 0), "")
		if back != "":
			await get_tree().create_timer(2.2, false).timeout
			if is_instance_valid(them) and them.is_inside_tree() and busy == 0:
				bark(back, them)
		if story.now.get("id", "") == "photos": ui.toast("People don't count, for this", story.still_odd(), UI.AMBER)
	elif hit == "":
		bark(Fresh.of(["Nothing weird. Which is weird.", "A photo of normal. For comparison.", "My thumb. A classic.", "That's going in the album. Under \"Miscellaneous, Calm\".", "I took it in case. You never know what's going to have BEEN something.", "It's a bit of sky, and some of my hat.", "I had the light behind me. And in front of me. It was daytime.", "Nice. Boring. That's how you'd hide something.", "I'll keep it. Somebody might ask what today LOOKED like."]))
		if story.now.get("id", "") == "photos": ui.toast("Something ODDER than that", story.still_odd(), UI.AMBER)
	elif hit in G.photos:
		bark("That one never came out. NOW it's come out." if new and im else "I have that one. From the same angle. With the same thumb.")
	else:
		G.photos.append(hit)
		G.cred += 1
		# while the story wants three, that's all he's told. The other seventeen can wait till he's got them
		var three: bool = story.now.get("id", "") == "photos"
		if not three or hit not in Story.ERRANDS: ui.toast("Photo %d of 3" % G.photos.size() if three else "Oddity %d of %d" % [G.photos.size(), Story.ODDITIES.size()], Story.ODDITIES[hit], UI.AMBER) # or he's got to take it again first
		if not three and G.photos.size() < 6 and not G.looked.has("own_photos"):
			G.looked["own_photos"] = true
			ui.toast("Your own photos", "They're in the coat (%s)." % Controls.key("bag"))
		if not three or hit not in Story.ERRANDS: bark(Fresh.of(["Got it. In focus and everything.", "Got it. You can hardly see my thumb.", "That's a good one. That's evidence.", "Got it. It was holding still. That's suspicious on its own.", "Click. That's going on the string.", "Got it. Both eyes open, and one of them was mine."]))
		await story.photographed(hit)

extends Node
## Sits at Norb's computer with a pretend controller, a keyboard and a mouse, and reads every page there is, in every chapter.
## godot --headless --fixed-fps 60 --path game res://tests/web.tscn

const STEP := 100.0 # more than this at one push, and he's lost his place
var g: Game
var m: Net.Browser
var bad := 0


func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("WRONG ", what)


func frames(n: int) -> void:
	for i in n: await get_tree().process_frame


func push(e: InputEvent) -> void:
	Input.parse_input_event(e)
	await frames(2)


func pad(b: JoyButton, wait := 20) -> void:
	for down: bool in [true, false]:
		var e := InputEventJoypadButton.new()
		e.button_index = b
		e.pressed = down
		await push(e)
	await frames(wait)


func key(k: Key) -> void:
	for down: bool in [true, false]:
		var e := InputEventKey.new()
		e.physical_keycode = k
		e.pressed = down
		await push(e)
	await frames(20)


func stick(axis: JoyAxis, v: float) -> void:
	var e := InputEventJoypadMotion.new()
	e.axis = axis
	e.axis_value = v
	await push(e)


func mouse(b: MouseButton, at: Vector2) -> void:
	for down: bool in [true, false]:
		var e := InputEventMouseButton.new()
		e.button_index = b
		e.pressed = down
		e.position = get_viewport().get_screen_transform() * m.get_global_transform_with_canvas() * at
		await push(e)
	await frames(20)


func sit(apps: Array, where := "marks") -> void:
	if m: m.queue_free()
	m = Net.Browser.new({"where": where, "apps": apps})
	m.phone = -1.0
	g.ui.over.add_child(m)
	await frames(45)


func in_sight() -> bool:
	return m.at_ < 0 or m._shows(m.at_)


## Down to the end and back up, one push at a time.
func read(what: String) -> void:
	var been := {}
	check(m.links.is_empty() or m.links[0][2] > m.window().size.y - 36 or m.at_ >= 0, what + ": opens with nothing picked")
	for way: JoyButton in [JOY_BUTTON_DPAD_DOWN, JOY_BUTTON_DPAD_UP]:
		for i in 80:
			var was := [m.scroll, m.at_]
			await pad(way, 1)
			check(absf(m.scroll - was[0]) <= STEP, "%s: jumped %d" % [what, m.scroll - was[0]])
			await frames(1)
			check(in_sight(), what + ": the one he's on can't be seen")
			been[m.at_] = 1
			if [m.scroll, m.at_] == was: break
		check(m.scroll == (m.deep if way == JOY_BUTTON_DPAD_DOWN else 0.0), "%s: stopped at %d of %d" % [what, m.scroll, m.deep])
	for i in m.links.size(): check(been.has(i), "%s: no way to link %d" % [what, i])


func _ready() -> void:
	process_mode = PROCESS_MODE_ALWAYS
	g = load("res://main.tscn").instantiate()
	add_child(g)
	await frames(70)
	while g.ui.over.get_child_count():
		g.ui.over.get_child(-1).free()
	var empty := [["", []], ["", []], ["", []], ["Web", []], ["Buddies", []]]
	for ch in [0, 7]: # every page, short of its links and with all of them
		G.chapter = ch
		for id: String in ["marks", "guest", "report", "code", "pledge"] + Net.MARKS.map(func(q: Array) -> String: return q[0]):
			await sit(empty, id)
			await read("%s in chapter %d" % [id, ch])
	for ch in 8: # and every post, with the last word of it clear of what he can answer
		G.chapter = ch
		G.looked = {}
		var apps := [["DoYourOwn", g.story._forum() + OpenLine.posts() + Net.threads()], ["Mail", g.story._mail()], ["Shop", g.story._shop()], ["Web", []], ["Buddies", []]]
		if ch == 7: # and every letter and thread there could ever be
			apps[0][1] = Inbox.THREADS.map(Inbox._thread) + apps[0][1].filter(func(q: Dictionary) -> bool: return not Inbox.THREADS.any(func(v: Array) -> bool: return v[1] == q.title))
			apps[1][1] = Inbox.MAIL.map(Inbox._letter)
		await sit(apps)
		for a in 3:
			m.app = a
			for i in m.items().size():
				m.row = i
				m.use()
				if m.answering():
					m.use()
					check(m.answering(), "a quick second press answers for him: " + m.items()[i].title)
				await frames(35)
				var said: bool = not m.answering()
				for again in 2:
					for k in 60:
						if m.scroll >= m.deep: break
						await pad(JOY_BUTTON_DPAD_DOWN, 1)
					check(m.scroll >= m.deep and m.pick == 0, "%s: doesn't go to the end" % m.items()[i].title)
					if said: break
					await pad(JOY_BUTTON_A, 60)
					said = true
				check(m.open, "%s: shut by itself" % m.items()[i].title)
				m.open = false
	G.chapter = 7
	await tabs()
	await ways(empty)
	await desktop()
	print("WEB PASSED" if bad == 0 else "WEB FAILED: %d" % bad)
	get_tree().quit(bad)


## From one to the next and back, without losing his place in any of them.
func tabs() -> void:
	G.looked = {}
	await sit([["DoYourOwn", g.story._forum() + Net.threads()], ["Mail", g.story._mail()], ["Shop", g.story._shop()], ["Web", []], ["Buddies", []]])
	while m.app != 0: await pad(JOY_BUTTON_LEFT_SHOULDER)
	for i in 3: await pad(JOY_BUTTON_DPAD_DOWN)
	await pad(JOY_BUTTON_A, 40)
	check(m.open and m.row == 3, "A opens the fourth post")
	await pad(JOY_BUTTON_RIGHT_SHOULDER)
	var all := m.items().size()
	check(m.app == 1 and not m.open and m.called(1) == "Mail (%d)" % all, "the next tab, from inside a post: " + m.called(1))
	await pad(JOY_BUTTON_A, 40)
	check(m.open and m.called(1) == "Mail (%d)" % (all - 1), "a letter read is one fewer: " + m.called(1))
	await pad(JOY_BUTTON_B)
	await pad(JOY_BUTTON_DPAD_LEFT)
	check(m.app == 0 and m.row == 3 and not m.open, "and back to the post he was on")
	var e := InputEventMouseMotion.new()
	e.position = get_viewport().get_screen_transform() * m.get_global_transform_with_canvas() * m.line(1).get_center()
	e.relative = Vector2(3, 0)
	await push(e)
	check(m.row == 1, "the pointer picks what it's over")


## Holding it, the other stick, the keyboard, the wheel, and all the ways back.
func ways(empty: Array) -> void:
	await sit(empty, "town")
	check(m.deep > 400.0, "the town's page is a long one")
	await stick(JOY_AXIS_LEFT_Y, 1.0)
	var last := m.seen
	var most := 0.0
	for i in 60:
		await frames(1)
		most = maxf(most, m.seen - last)
		last = m.seen
	check(m.scroll > 150.0 and m.scroll < 700.0 and most < 20.0, "a second of holding the stick: %d down, %.1f at most in one frame" % [m.scroll, most])
	await stick(JOY_AXIS_LEFT_Y, 0.0)
	await frames(30)
	check(absf(m.seen - m.scroll) < 1.0, "and it stops when he lets go")
	m.turn_to(0.0)
	await stick(JOY_AXIS_RIGHT_Y, 1.0)
	await frames(30)
	await stick(JOY_AXIS_RIGHT_Y, 0.0)
	check(m.scroll > 150.0 and m.scroll < 500.0, "the other stick rolls it too: %d" % m.scroll)
	m.turn_to(0.0)
	await stick(JOY_AXIS_LEFT_Y, 0.9)
	await stick(JOY_AXIS_LEFT_X, 0.65)
	await frames(60)
	check(m.app == 3 and m.scroll > 150.0, "a crooked push still goes down the page")
	await stick(JOY_AXIS_LEFT_Y, 0.0)
	await stick(JOY_AXIS_LEFT_X, 0.0)
	await stick(JOY_AXIS_LEFT_X, 1.0)
	await frames(90)
	check(m.app == 4, "holding it sideways turns one tab, not %d" % (m.app - 3))
	await stick(JOY_AXIS_LEFT_X, 0.0)
	await stick(JOY_AXIS_LEFT_X, -1.0)
	await stick(JOY_AXIS_LEFT_X, 0.0)
	check(m.app == 3, "and back again")
	m.turn_to(0.0)
	await key(KEY_DOWN)
	check(m.scroll > 0.0 and m.scroll <= STEP, "an arrow key rolls it: %d" % m.scroll)
	await key(KEY_W)
	check(m.scroll == 0.0, "and W rolls it back")
	await mouse(MOUSE_BUTTON_WHEEL_DOWN, m.window().get_center())
	check(m.scroll > 0.0 and m.scroll <= STEP, "so does the wheel: %d" % m.scroll)
	while m.scroll < m.deep: await pad(JOY_BUTTON_DPAD_DOWN, 1)
	var at := m.scroll
	await pad(JOY_BUTTON_A, 45)
	check(m.where == "report", "A opens the link: " + m.where)
	await pad(JOY_BUTTON_B, 45)
	check(m.where == "town" and m.scroll == at and m.at_ == 0, "B goes back to where he was on the page")
	await pad(JOY_BUTTON_A, 45)
	await pad(JOY_BUTTON_A, 45)
	check(m.where == "town" and m.been.is_empty() and m.scroll == at, "and so does a link that says Back")
	await pad(JOY_BUTTON_LEFT_SHOULDER)
	await pad(JOY_BUTTON_RIGHT_SHOULDER)
	check(m.app == 3 and m.where == "town" and m.scroll == at, "looking at another tab doesn't lose his place")
	await mouse(MOUSE_BUTTON_LEFT, m._back_button().get_center())
	await frames(45)
	check(m.where == "marks" and not m._can_go_back(), "the arrow goes back to the bookmarks")
	await mouse(MOUSE_BUTTON_LEFT, m.links[2][0].get_center())
	await frames(45)
	check(m.where == "comet", "a click opens a link: " + m.where)
	await pad(JOY_BUTTON_B, 45)
	check(m.where == "marks" and m.at_ == 2 and not m.ended, "back to the link he came from")
	await pad(JOY_BUTTON_DPAD_LEFT)
	check(m.app == 2, "left turns to the shop")
	await pad(JOY_BUTTON_DPAD_RIGHT)
	await pad(JOY_BUTTON_DPAD_RIGHT)
	check(m.app == 4, "and right to the people")
	G.looked = {}
	await pad(JOY_BUTTON_A)
	for i in 400:
		if m.with == "" or G.looked.has("im_%d" % m.talk): break
		if not m.picks.is_empty(): await frames(30)
		await mouse(MOUSE_BUTTON_LEFT, m.links[0][0].get_center() if not m.links.is_empty() else m.screen().get_center())
	check(m.with != "" and G.looked.has("im_%d" % m.talk), "he can chat with only a mouse")
	await pad(JOY_BUTTON_B)
	check(m.with == "" and not m.ended, "B shuts the chat")
	check(m.called(4) == "Buddies (%d)" % Net.unread() and m.row == 0, "back to who he was talking to")
	await pad(JOY_BUTTON_DPAD_RIGHT)
	check(m.app == 4 and m.row == 4, "right goes over to the other column of people")
	await pad(JOY_BUTTON_DPAD_RIGHT)
	check(m.app == 0, "and then on to the next tab")
	await pad(JOY_BUTTON_LEFT_SHOULDER)
	await pad(JOY_BUTTON_B)
	check(m.front.mode == "desk" and m.front.row == 4 and not m.ended, "then back to the desktop")
	await pad(JOY_BUTTON_B)
	check(m.ended, "and then B gets him up")


## The start-up, what there is before a page, and what comes out when nobody's there.
func desktop() -> void:
	var apps := [["DoYourOwn", g.story._forum()], ["Mail", g.story._mail()], ["Shop", g.story._shop()], ["Web", []], ["Buddies", []]]
	G.looked = {}
	Porthole.warm = -1
	m.free()
	m = Net.Browser.new({"apps": apps})
	m.phone = -1.0
	g.ui.over.add_child(m)
	await frames(40)
	check(m.front.mode == "boot", "it starts up first")
	await pad(JOY_BUTTON_A)
	check(m.front.mode == "desk" and not m.open, "any button skips that, and does nothing else: " + m.front.mode)
	check(m.waiting(1) == m.o.apps[1][1].size() and m.waiting(3) == Net.MARKS.size(), "what's new is counted")
	await pad(JOY_BUTTON_DPAD_DOWN)
	await pad(JOY_BUTTON_A)
	check(m.front.mode == "" and m.app == 1 and not m.open, "A opens the mail")
	await pad(JOY_BUTTON_A, 40)
	check(m.open, "and then a letter")
	await pad(JOY_BUTTON_B)
	await pad(JOY_BUTTON_B)
	check(m.front.mode == "desk" and m.front.row == 1, "B, twice, and he's back where he was")
	await pad(JOY_BUTTON_DPAD_RIGHT)
	check(m.front.row == 4, "right goes over to the other icons")
	m.front.idle = Porthole.AWAY
	await frames(3)
	check(m.front.mode == "saver", "nobody's there, so the tenders come out")
	await pad(JOY_BUTTON_A)
	check(m.front.mode == "desk" and m.front.row == 4, "a button only sends them off")
	for i in m.front.ICONS.size():
		await mouse(MOUSE_BUTTON_LEFT, m.front.spot(i).get_center())
		check(m.front.binned if i == 5 else m.front.mode == "" and m.app == i, "a click opens icon %d" % i)
		if i < 5: await mouse(MOUSE_BUTTON_LEFT, m.shut().get_center())
		check(m.front.mode == "desk", "and the x shuts it")
	m.front.idle = Porthole.AWAY
	await frames(3)
	var e := InputEventMouseMotion.new()
	e.position = get_viewport().get_screen_transform() * m.get_global_transform_with_canvas() * m.screen().get_center()
	e.relative = Vector2(3, 0)
	await push(e)
	check(m.front.mode == "desk", "so does the mouse")
	await pad(JOY_BUTTON_B)
	check(not m.front.binned and not m.ended, "B shuts the trash")
	await mouse(MOUSE_BUTTON_LEFT, m.front.out().get_center())
	check(m.ended, "and he can get up with only a mouse")
	m.free() # something he sat down for opens by itself
	Porthole.warm = -1
	m = Net.Browser.new({"apps": apps, "need": true})
	g.ui.over.add_child(m)
	await frames(240)
	check(m.front.mode == "" and m.app == 0 and m.open and m.row == 0, "what he came for is open when it's started up")
	m.free()
	m = Net.Browser.new({"apps": apps, "need": 1})
	g.ui.over.add_child(m)
	await frames(60)
	check(m.app == 1 and m.open and m.row == 0, "so is a letter")
	await pad(JOY_BUTTON_B)
	check(m.ended, "and when he's read it, he gets up")
	m.free()
	m = Net.Browser.new({"apps": apps, "app": 2, "row": 1})
	g.ui.over.add_child(m)
	await frames(40)
	check(m.front.mode == "" and m.app == 2 and m.row == 1, "and he comes back to what he was on")

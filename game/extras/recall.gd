class_name Recall
extends RefCounted
## "Where was I?" A page off a yellow pad, for somebody who's been away for a while: what's happened so far, what he's just done,
## and what he was in the middle of. It turns up by itself after a few hours away, and it's in the pause menu any time.

const AWAY := 4.0 * 3600.0 # how long he has to have been gone
## [the step that has to be behind him, what he wrote down]. The last few of them are what's on the page.
const STORY := [
	["pie", "I solved the fortieth pie. NOBODY'S made me a plaque."],
	["tune", "I fixed the radio with a coat hanger. And something ANSWERED."],
	["waiting", "I got taken. They looked me in the EYE. For a whole minute."],
	["pants", "I got put back. In somebody else's PANTS. They'd been ironed."],
	["buy", "I had a job. For a DAY. I've got a camera, and I'm never doing it again."],
	["post", "I got the photos, and I posted the proof. It went the way proof goes."],
	["sneak2", "They took me again. There's a trust fall. I got off the ship by myself."],
	["cow47", "I dressed as a cow and got taken on PURPOSE. I'd like that in the file."],
	["records", "I've read my file. \"Get him out of the house.\" Sponsor: B.P."],
	["snack", "I had a sandwich with somebody behind a curtain. It was a good sandwich."],
	["busride", "There's a Bureau of Not Aliens, under the mattresses. They're FANS."],
	["board", "I put it all on The Board. All the string goes to the same place."],
	["bp_glass", "I went through the Tupperware. I listened through the ceiling. With a GLASS."],
	["bowl", "I followed Mom to the bowling alley. She went in. She wasn't IN it."],
	["lane13", "I went through the door at Lane 13. It isn't a lane."],
	["museum", "I'm on their planet. They've got a museum of US. There's a stapler."],
	["meet_zib", "I met Zib. He's got a basement. He's got STRING."],
	["moms", "The mothers have explained it. There was tea. There was a DIAGRAM."],
	["moonhome", "I turned off the Moon. Then I turned it back on. Nobody noticed. ONE person noticed."],
	["signs", "I went outside, and I got five signatures. From PEOPLE."],
	["verdict", "I said \"well, ACTUALLY\" to a whole planet's paperwork. It WORKED."]]
## The same, for the long ones that come after. A closed case.
const LATER := [["ch7", "There was a TV crew. I've been on television. From the BACK."], ["ch8", "I hid a flying saucer. I was so BORING they left the room."], ["ch9", "I went live at nine. All of it. On purpose."],
	["dayoff", "The Auditor had a day off. His FIRST. He spent it with me."], ["whospoon", "There was somebody else on the radio. The whole TIME. There was a spoon."], ["escaped", "The human got out. I walked it home. It was very well BEHAVED."],
	["ch10", "October isn't only my birthday. I've put them in the right ORDER."], ["ch11", "They went, and I stayed. I was the responsible ADULT. Nobody trains you."], ["last", "I found out what N.P. stands for."]]
const FACTS := ["The yellow pad's yellow so you'll notice it. I noticed it. I've bought FORTY.", "You forget half of what you've learned inside an hour. I don't. I write down the OTHER half.", "Leonardo wrote his notes backwards. I've tried it. It came out as somebody else's SECRETS.", "Goldfish remember things for months. So whoever told you it's three seconds had something to HIDE."]
const EARLY := "It's early days. There's a computer, there's a radio, and there's something going ON."

static var _of := "" # the save this is about
static var _wait := 0.0
static var _owed := false # he's been away, and hasn't seen the page yet
static var _shut := {} # the cases that were closed when he last looked


static func box() -> Dictionary: return Extras.box("recall")


static func tick(g: Game, dt: float) -> void:
	if g.robot or G.special != "" or G.hero != "Norb": return
	_wait -= dt
	if _of == G.path and _wait > 0.0: return
	var now := Time.get_unix_time_from_system()
	var gone := now - float(box().get("at", now))
	if gone > AWAY: _owed = true
	if _of != G.path and gone <= AWAY: _owed = false
	if _of != G.path or gone > AWAY: # somebody else's save, or the same one after a long sleep
		_of = G.path
		_shut.clear()
		for k: String in G.cases: if int(G.cases[k]) < 0: _shut[k] = true
	box()["at"] = now
	_wait = 1.0
	for k: String in G.cases:
		if int(G.cases[k]) < 0 and not _shut.has(k):
			_shut[k] = true
			did(k)
	if _owed and G.seconds > 300.0 and g.busy == 0 and g.guards.is_empty(): # not with somebody after him
		_owed = false
		_show(g)


static func did(k: String) -> void:
	var l: Array = box().get("did", [])
	l.erase(k)
	l.append(k)
	box()["did"] = l.slice(-6)


static func _show(g: Game) -> void:
	await g.play(Page.new({}))


static func open(g: Game) -> bool:
	return G.special == "" and G.hero == "Norb" and g.story.now.has("id")


## What's happened so far, the newest last.
static func so_far(g: Game, most := 3) -> Array:
	var ids := g.story.steps.map(func(q: Dictionary) -> String: return q.id)
	var at := g.story.at_now() # where the story is, and never a word past it
	var l: Array = []
	for q: Array in STORY:
		var n := ids.find(q[0])
		if n >= 0 and n < at: l.append(q[1])
	for q: Array in LATER:
		if int(G.cases.get(q[0], 0)) < 0: l.append(q[1])
	return l.slice(-most) if not l.is_empty() else [EARLY]


## The last cases he closed, by name.
static func lately() -> Array:
	var l: Array = []
	for k: String in box().get("did", []):
		var c := Cases.find(k)
		if not c.is_empty() and k == "last" or not LATER.any(func(q: Array) -> bool: return q[0] == k): l.append(c.title)
	return l.slice(-3)


## What he was doing: [the thing itself, how].
static func doing(g: Game) -> Array:
	var s: Dictionary = g.story.now
	if str(s.get("goal", "")) != "" and not Track.on_case(): return [g.ui.goal_label.text, g.ui.goal_sub.text]
	var c := Cases.find(G.follow)
	var n := Cases.next(G.follow) if G.follow != "" else {}
	if not c.is_empty() and not n.is_empty(): return [c.title, str(n.get("hint", ""))]
	var left := open_cases()
	if left > 0: return ["%d open case%s" % [left, "" if left == 1 else "s"], "They're in the filing cabinet, or press %s." % Controls.key("board")]
	if Today.corner()[0] != "": return Today.corner()
	return ["Nothing. OFFICIALLY.", "The radio, the forum and the calendar have usually got something."]


static func open_cases() -> int:
	return Cases.LIST.filter(func(c: Dictionary) -> bool: return Cases.is_open(c.id) and not Cases.next(c.id).is_empty()).size()


class Page extends Mini:
	const INK := Color("24304a")
	const RED := Color("b83a34")
	var back := Callable()
	var far: Array = []
	var late: Array = []
	var doing_: Array = ["", ""]
	var g: Game

	func begin() -> void:
		page_only = true
		back = o.get("back", Callable())
		var n: Node = get_parent()
		while n and not n is Game: n = n.get_parent()
		g = n if n else o.get("g")
		if g:
			far = Recall.so_far(g)
			late = Recall.lately()
			doing_ = Recall.doing(g)

	func auto() -> void:
		if not back.is_valid(): end()

	func _input(e: InputEvent) -> void:
		if ended or get_index() != get_parent().get_child_count() - 1 or t < 0.3: return
		if e.is_action_pressed("g_back") or e.is_action_pressed("g_pause") or e.is_action_pressed("g_use") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			Sound.play("flutter", -8.0)
			if back.is_valid():
				ended = true
				back.call()
			else: end()

	## Every line of it, as it's written: [words, how big, what in]. "" is a gap.
	func _written(w: float) -> Array:
		var l: Array = [["SO FAR", 23, RED]]
		for q: String in far: l += _wrap("- " + q, 26, w)
		if not late.is_empty(): l += [["", 0, INK], ["CLOSED LATELY", 23, RED]] + _wrap(", ".join(late), 26, w)
		l += [["", 0, INK], ["RIGHT NOW", 23, RED]] + _wrap(doing_[0], 31, w)
		if doing_[1] != "": l += _wrap(doing_[1], 26, w)
		return l

	func _wrap(words: String, big: int, w: float) -> Array:
		var l: Array = []
		var now := ""
		for q in words.replace("\n", " ").split(" "):
			var more := (now + " " + q).strip_edges()
			if now != "" and Kit.hand.get_string_size(more, HORIZONTAL_ALIGNMENT_LEFT, -1, big).x > w:
				l.append([now, big, INK])
				now = "  " + q if words.begins_with("- ") else q
			else: now = more if not now.begins_with("  ") else now + " " + q
		return l + [[now, big, INK]]

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.72))
		var up := (1.0 - ease(clampf(t * 3.0, 0.0, 1.0), 0.3)) * 60.0
		var w := 640.0
		var l := _written(w)
		while l.size() > 16 and far.size() > 1: # the oldest goes first
			far.pop_front()
			l = _written(w)
		var r := Rect2(size.x / 2 - 385, 34 + up, 770, 690)
		draw_rect(Rect2(r.position + Vector2(8, 10), r.size), Color(0, 0, 0, 0.4))
		draw_rect(r, Color("f2e49a"))
		for i in 17: draw_line(r.position + Vector2(0, 96 + i * 36), r.position + Vector2(r.size.x, 96 + i * 36), Color(0.35, 0.5, 0.75, 0.3), 1.0)
		for x: float in [74.0, 79.0]: draw_line(r.position + Vector2(x, 0), r.position + Vector2(x, r.size.y), Color(0.8, 0.3, 0.3, 0.45), 1.5)
		draw_rect(Rect2(r.position, Vector2(r.size.x, 22)), Color("7a3a2a")) # where the sheets are glued
		var x0 := r.position.x + 96
		text(Vector2(x0, r.position.y + 72), "WHERE WAS I?", 42, INK, Kit.hand)
		for i in l.size(): text(Vector2(x0, r.position.y + 127 + i * 36), l[i][0], l[i][1], l[i][2], Kit.hand)
		middle(Vector2(size.x / 2, size.y - 36), "%s  got it" % Controls.key("use"), 24, UI.TEXT)


## For the picture of it: tests/minis.tscn --only=recall:page
static func play(_what: String) -> Mini:
	did("pie")
	did("pump")
	did("loaf")
	return Page.new({"g": Engine.get_main_loop().root.find_children("*", "Control", true, false).filter(func(n: Node) -> bool: return n is Game)[0]})


static func robot(g: Game) -> void:
	var ids := g.story.steps.map(func(q: Dictionary) -> String: return q.id)
	for q: Array in STORY:
		if q[0] not in ids: push_error("ROBOT FAILED: there's no step %s" % q[0])
	for k: String in LATER.map(func(q: Array) -> String: return q[0]).slice(0, -1): # the last one has no page of its own
		if Cases.find(k).is_empty(): push_error("ROBOT FAILED: there's no case %s" % k)
	if so_far(g, 99).size() < STORY.size(): push_error("ROBOT FAILED: he's forgotten something: %d" % so_far(g, 99).size())
	var was := G.step
	for q: Array in STORY: # part of the way through, with The Files open as they are from the first evening: not a word about what's to come
		G.step = g.story.index(q[0])
		if so_far(g, 99).has(q[1]): push_error("ROBOT FAILED: it says too much at %s" % q[0])
	G.step = was
	did("pie")
	did("pump")
	if lately().size() != 2: push_error("ROBOT FAILED: lately: %s" % [lately()])
	await g.play(Page.new({}))

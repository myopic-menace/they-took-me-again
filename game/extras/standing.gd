class_name Standing
extends RefCounted
## What closing a case is worth: Good Boy Points, credibility, and one card that says so, in place of a string of notices.
## Credibility is G.cred, which nearly everything he does has always added to. It's never spent. A rank comes with every so many.
##
## Extras.box("standing"): "rank" the last one he was told about, "hush" when somebody in the street may next say something.

## [how much, what he's called, what comes with it, what he says]. Ranks only ever go on the end.
const RANKS := [
	[0, "A Man In A Basement", "", ""],
	[20, "A Man With A Folder", "There's a brass plate on his filing cabinet.", "I've got a PLATE. You can't argue with a plate. It's screwed on."],
	[60, "Heard Of, Locally", "People in town say hello, about his work.", "Somebody knew my name today. My REAL one. I stood up straighter."],
	[120, "Taken Half Seriously", "A press hat. It's on his shelf, with the others.", "It says PRESS on it. I've pressed it. It doesn't DO anything. It's an honor."],
	[200, "Quoted In The Post", "There's a framed page over the cabinet.", "They quoted me. They got it right. I've read it six times, in case it CHANGED."],
	[300, "The Local Expert", "People tire him out 10% less.", "It's easier, when they already know who you are. I don't have to do the BEGINNING."],
	[420, "The Authority", "Every case he closes pays 1 more Good Boy Point.", "The Authority. On what? They didn't say. So: EVERYTHING."],
]
const GOLD := Color("ffd05a")
const HATS := [["cr_press", "The Press Hat", "There's a card in the band. It says PRESS. People tell you things. Mostly the time.", "won"]]
const HELLO := {
	2: ["Aren't you the one with the folder?", "Found anything good today?", "My cousin says you found something out. Good for you, dear.", "You're the detective. From Maple Street."],
	4: ["I read about you. I cut it out, and put it on the fridge.", "They spelled your name right, in the Post. They never spell mine right.", "You look taller in the paper.", "I had a mystery once. I should've called you."],
	6: ["Ask him. He'd know.", "If you say it was the wind, then it was the wind.", "We've started locking the door. And then we thought, well, he'd find out who.", "My boy wants to be you for Halloween. He's got the hat."],
}
const FACTS := [
	"\"Clue\" used to mean a ball of string. You followed it out of a maze. I've got BOTH kinds.",
	"The first detective agency in France was run by a man who'd been in prison. He knew everybody ALREADY.",
	"Filing cabinets go back to the 1890s. Before that, people folded things. And LOST them.",
	"A manila folder's named after Manila. It was made out of ROPE. Old rope, off ships.",
	["basement", "I close a case, and the folder goes on the pile. The pile's the only thing down here that's ever FINISHED."],
]


static func box() -> Dictionary: return Extras.box("standing")


static func rank() -> int:
	var n := 0
	for i in RANKS.size(): if G.cred >= int(RANKS[i][0]): n = i
	return n


static func name_of() -> String: return RANKS[rank()][1]


## What comes next, in a few words.
static func ahead() -> String:
	var n := rank() + 1
	return "%d more for \"%s\"" % [int(RANKS[n][0]) - G.cred, RANKS[n][1]] if n < RANKS.size() else "There's nothing above that"


## How far along he is to the next one, from 0 to 1.
static func along(cred: int) -> float:
	var n := 0
	for i in RANKS.size(): if cred >= int(RANKS[i][0]): n = i
	return 1.0 if n + 1 >= RANKS.size() else inverse_lerp(float(RANKS[n][0]), float(RANKS[n + 1][0]), float(cred))


## How fast people tire him out.
static func people_() -> float: return 0.9 if rank() >= 5 else 1.0


## Good Boy Points for closing this one. A long one's worth more.
static func pays(id: String) -> int: return (1 if Cases.part(id) == 1 else 2) + (1 if rank() >= 6 else 0)


## If he's gone up, this is the one he's got to now, and he gets whatever comes with it. A save from before there were any goes
## straight to where it ought to be, and is only told once.
static func risen() -> int:
	var was := int(box().get("rank", 0))
	var n := rank()
	if n <= was: return 0
	box()["rank"] = n
	if n >= 3 and "cr_press" not in G.owned: G.owned.append("cr_press")
	return n


# ================================================================ closing a case

## Everything he gets for it, and then the card.
static func close(s: Story, c: Dictionary, first: bool) -> void:
	var o := {"c": c, "first": first, "points": pays(c.id) + (1 if first else 0), "was": G.cred, "loose": "LOOSE END"}
	var ends := s.ends().size()
	if s.ENDS.has(c.id) and G.did("party"): o.loose = "LOOSE END. I KNOW THIS ONE"
	elif s.ENDS.has(c.id) and not G.cases.has("last") and ends > 1: o.loose = "LOOSE END. THAT'S %d, UP ON THE BOARD" % ends
	var skill := Traits.level("detect")
	Traits.learn("detect", 10.0, false)
	o["cred"] = 5 + (2 if first else 0) + Traits.level("detect")
	o["level"] = Traits.level("detect") if Traits.level("detect") > skill else 0
	o["keep"] = bool(c.has("gift") and c.gift not in G.owned)
	if o.keep: G.owned.append(c.gift)
	o["paper"] = Cases.closed() == 1
	G.points += int(o.points)
	G.cred += int(o.cred)
	o["rank"] = risen()
	Said.note("Notice", "CASE CLOSED: %s. %s" % [c.title, c.truth], UI.AMBER)
	Said.note("Notice", "%s: %s" % [str(o.loose).capitalize(), c.end], Color("ff8a7a"))
	G.save()
	Sound.play("win")
	await s.g.play(Card.new(o))
	if o.rank > 0: s.g.bark(RANKS[o.rank][3])


## What the file says it pays, before he's closed it.
static func offer(id: String) -> String:
	return "Pays %d point%s, 1 more for a first try." % [pays(id), "" if pays(id) == 1 else "s"]


## The end of a chapter. He never sees who does it.
static func chapter() -> void:
	if G.special != "": return
	G.points += 2
	Pace.later("+2 Good Boy Points", "They're on Mom's chart, in the kitchen. \"FOR GETTING OUT OF THE HOUSE.\" It's in pen.", UI.AMBER)


class Card extends Mini:
	## One sheet of paper: what it was, what's left over, and what he got for it.
	var wide_ := 840.0 if Settings.large else 640.0
	const INK := Color("2a2420")
	const RED := Color("a83028")
	const GREEN := Color("2f6a38")
	var tall := 0.0
	var stickers: Texture2D = Art.pic("stickers")

	func _init(o_ := {}) -> void:
		super(o_)
		page_only = true

	func begin() -> void:
		tall = lay(false)

	func auto() -> void: end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.6: return
		if e.is_action_pressed("g_use") or e.is_action_pressed("g_back") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			Sound.play("item")
			end()

	func step(_dt: float) -> void: queue_redraw()

	func top() -> Vector2: return area.get_center() - Vector2(wide_, tall) / 2.0

	func _say(y: float, f: Font, s: String, px: int, c: Color, wide: float, draws: bool, x := 26.0) -> float:
		if draws: draw_multiline_string(f, top() + Vector2(x, y + f.get_ascent(px)), s, HORIZONTAL_ALIGNMENT_LEFT, wide, px, -1, c)
		return y + f.get_multiline_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, wide, px).y

	## What he got, a line each.
	func got() -> Array:
		var l: Array = ["+%d Good Boy Point%s%s" % [o.points, "" if o.points == 1 else "s", ", with 1 for RIGHT FIRST TIME" if o.first else ""]]
		if o.keep: l.append("Something to keep. It's in his pockets.")
		if o.level > 0: l.append("Detecting: level %d. Each case is worth 1 more credibility." % o.level)
		if o.paper: l.append("He's in the paper! The box is on Maple Street.")
		return l

	## Works out how tall it is, or draws it.
	func lay(draws: bool) -> float:
		var c: Dictionary = o.c
		var y := 22.0
		y = _say(y, Kit.bold, "CASE CLOSED", 20, RED, wide_ - 200, draws)
		y = maxf(_say(y, Kit.bold, c.title, 30, INK, wide_ - 200, draws) + 10, 132.0)
		y = _say(y, Kit.hand, c.truth, 23, INK, wide_ - 52, draws) + 10
		y = _say(y, Kit.bold, o.loose, 19, RED, wide_ - 52, draws)
		y = _say(y, Kit.hand, c.end, 22, RED, wide_ - 52, draws) + 10
		if draws: draw_line(top() + Vector2(26, y), top() + Vector2(wide_ - 26, y), Color(INK, 0.25), 2.0)
		y += 8
		for s: String in got(): y = _say(y, Kit.bold, s, 21, GREEN, wide_ - 52, draws) + 2
		y = _say(y, Kit.bold, "+%d credibility" % o.cred, 21, GREEN, wide_ - 52, draws) + 6
		if draws: _bar(top() + Vector2(26, y))
		y += 20
		y = _say(y, Kit.bold, "New rank: %s. %s" % [Standing.RANKS[o.rank][1], Standing.RANKS[o.rank][2]] if o.rank > 0 else "%s. %s." % [Standing.name_of(), Standing.ahead()], 19, RED if o.rank > 0 else Color(INK, 0.75), wide_ - 52, draws)
		return y + 18

	func _bar(at: Vector2) -> void:
		var r := Rect2(at, Vector2(wide_ - 52, 12))
		var k := clampf((t - 0.7) / 0.9, 0.0, 1.0)
		draw_rect(r, Color(INK, 0.14))
		draw_rect(Rect2(at, Vector2(r.size.x * Standing.along(roundi(lerpf(o.was, o.was + o.cred, k))), 12)), GREEN)
		draw_rect(r, Color(INK, 0.5), false, 1.5)

	func _draw() -> void:
		grow(maxf(600.0, tall + 90.0))
		draw_rect(Rect2(-size, size * 3), Color(0, 0, 0, 0.55 * clampf(t * 5.0, 0.0, 1.0)))
		var r := Rect2(top(), Vector2(wide_, tall))
		draw_rect(Rect2(r.position + Vector2(-8, -16), Vector2(150, 24)), Color("d8bf8a").darkened(0.12)) # the folder it goes in
		draw_rect(r.grow(8), Color("d8bf8a"))
		draw_rect(r, Color("efe8d2"))
		lay(true)
		draw_set_transform(top() + Vector2(wide_ - 84, 78), 0.06)
		draw_texture_rect_region(stickers, Rect2(-54, -54, 108, 108), Art.sticker(o.c.id))
		var hit := clampf((t - 0.15) / 0.18, 0.0, 1.0) # the stamp comes down on it
		if hit > 0.0 and o.first:
			draw_set_transform(top() + Vector2(wide_ - 104, 104), -0.14, Vector2.ONE * lerpf(2.2, 1.0, hit))
			draw_rect(Rect2(-78, -20, 156, 38), Color("efe8d2", 0.85 * hit))
			draw_rect(Rect2(-78, -20, 156, 38), Color(RED, hit), false, 3)
			middle(Vector2(0, 9), "FIRST TRY", 24, Color(RED, hit), Kit.bold)
		draw_set_transform(Vector2.ZERO)
		middle(Vector2(area.get_center().x, r.end.y + 36), "%s: file it" % Controls.key("use"), 21, UI.TEXT)


# ================================================================ where it shows

## The filing cabinet: a folder on top for every case that's closed, a plate on the front, and what's in the frame over it.
static func people(p: Place) -> void:
	if p.key != "basement" or not p.things.has("cabinet"): return
	var want := "%d %d" % [Cases.closed(), rank()]
	if str(p.get_meta("cr_shows", "")) == want: return
	p.set_meta("cr_shows", want)
	var was: Variant = p.get_meta("cr_node") if p.has_meta("cr_node") else null
	if is_instance_valid(was): was.queue_free()
	var at: Vector3 = p.things.cabinet.node.position
	p.set_meta("cr_node", p.put("cr_files", at.x, at.z, 0, {"n": Cases.closed(), "rank": rank()}, {"free": true}))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "cr_files": return false
	m.size = Vector3(0.5, 1.7, 0.6)
	var n := int(o.get("n", 0))
	for i in mini(n, 48):
		var pile := i % 2
		var y := 1.35 + (i / 2) * 0.016
		m.at(Vector3(-0.115 + pile * 0.23 + sin(i * 5.1) * 0.012, y, sin(i * 3.7) * 0.03), Vector3(0, sin(i * 9.3) * 9.0, 0))
		m.box(Vector3.ZERO, Vector3(0.2, 0.013, 0.3), [Color("d8bf8a"), Color("cdb078"), Color("e2cc9c"), Color("c8a868")][(i * 7) % 4])
		if i % 3 == 0: m.box(Vector3(0.0, 0.0, 0.155), Vector3(0.07, 0.012, 0.02), Color("a83028"))
	m.at()
	if int(o.get("rank", 0)) >= 1:
		m.box(Vector3(0, 1.0, 0.325), Vector3(0.36, 0.13, 0.015), Color("d8a840"), 0, 0.15)
		m.say(Vector3(0, 1.0, 0.336), Vector3.ZERO, "N.P.", 0.11, Color("3a2810"))
	if int(o.get("rank", 0)) >= 4:
		m.box(Vector3(0, 2.02, -0.35), Vector3(0.44, 0.54, 0.03), Color("4a3020"))
		m.box(Vector3(0, 2.02, -0.332), Vector3(0.36, 0.46, 0.01), Color("ece4cc"))
		m.box(Vector3(-0.07, 1.98, -0.326), Vector3(0.16, 0.2, 0.006), Color("8a8478"))
		m.say(Vector3(0, 2.18, -0.324), Vector3.ZERO, "LOCAL MAN\nKNOWS", 0.05, Color("1c1814"))
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "cr_press": return false
	var c := Color("8a7a62")
	m.at(Vector3(0, y, -0.01), Vector3(-6, 0, 3)).cyl(Vector3.ZERO, 0.225, 0.215, 0.02, c, 15, 0, 18).cyl(Vector3(0, 0.015, 0), 0.155, 0.125, 0.14, c, 15, 0, 14)
	m.cyl(Vector3(0, 0.02, 0), 0.158, 0.153, 0.035, Color("2c2622"), 0, 0, 14).box(Vector3(0, 0.155, 0), Vector3(0.04, 0.02, 0.2), c.darkened(0.4))
	m.box(Vector3(0.06, 0.075, 0.15), Vector3(0.11, 0.075, 0.012), Color("f4efdc"))
	m.say(Vector3(0.06, 0.075, 0.158), Vector3.ZERO, "PRESS", 0.03, Color("a83028")).at()
	return true


static func tick(g: Game, dt: float) -> void:
	if not g.story.cases_open(): return
	if not box().has("rank") and rank() > 0 and G.cred > 25: # he'd earned it before anybody was counting
		var n := risen()
		g.ui.toast("Word's got around: \"%s\"" % RANKS[n][1], "That's his credibility, %d so far. %sIt's at the bottom of The Files." % [G.cred, "There's a hat with it, and more by the filing cabinet. " if n >= 3 else RANKS[n][2] + " "], GOLD)
	var up := risen()
	if up > 0:
		Sound.play("win")
		g.ui.toast("New rank: %s" % RANKS[up][1], RANKS[up][2], GOLD)
		g.bark(RANKS[up][3])
	if g.place.key == "basement": people(g.place)
	_hello(g, dt)


## Somebody he passes in the street, once in a while.
static func _hello(g: Game, _dt: float) -> void:
	if rank() < 2 or g.place.key not in ["pudding", "up_town"] or G.seconds < float(box().get("hush", 0.0)) or g.norb.talking > 0.0: return
	for w: String in g.place.folk:
		var who: Person = g.place.folk[w]
		if who == g.norb or w == "Mom" or not who.visible or who.pose == "asleep" or who.talking > 0.0 or who.position.distance_to(g.norb.position) > 3.4: continue
		box()["hush"] = G.seconds + 150.0
		g.bark(Fresh.of(HELLO[rank() / 2 * 2]), who)
		return

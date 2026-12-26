class_name LockedRoom
extends RefCounted
## The escape room: a unit in the strip mall, four puzzles, one door, and a clock. It's dealt again every time.
## It runs from the case "lockedroom", once ConCon's done. Afterwards Kiran's van (bigdays.gd) goes there.
## The puzzles are in lockedroom_games.gd. Extras.box("lockedroom"): open, best (theme -> seconds left), n (how many goes).
## A game that's going on is in `live`, which isn't saved: come back later, and they've reset it.

const ASIDES := ["lk"]
const ROOM := "lk_room"
const NAMES := {"Tasha": "b8e0a8"}
const LOOKS := {"Tasha": {"skin": "c89070", "hair": "3aa0a8", "hair_style": "bun", "top": "2a2a30", "print": "ffd83a", "legs": "3a3a48", "lanyard": "ffd83a", "badge": true, "tall": 0.96}}
const PLACES := {ROOM: {"door": "door", "zoom": 9.5, "clock": "TIME DOESN'T EXIST IN HERE", "notes": [[9.5, 13, "The door"], [9.5, 3, "The puzzles"]]}}
const MEDALS := {"lk_all": ["Unlockable", "They've tried five rooms on me. FIVE.", "Get out of every room at Locked In."], "lk_fast": ["Under The Door", "She hadn't finished sitting down.", "Get out of a room at Locked In with more than half the clock left."]}
const CASES := [
	{"id": "lockedroom", "from": 2, "needs": ["concon"], "sticker": "eye", "post": ["MEN LOCKED IN ROOM, PAID TO BE", "Business \"doing very well\"", "A unit at the strip mall is charging residents eleven dollars each to be shut inside it. \"They thank me,\" said the manager, 19. Police looked into it for an hour, and have asked if they can go again on Sunday."], "title": "Locked In", "lead": "There's a place at the strip mall that LOCKS PEOPLE IN A ROOM. They've got a sign. They've got a LOYALTY CARD.",
		"stops": [
			{"at": "@Mom", "place": "pudding", "hint": "Mom's found something on the bulletin board. She's got her encouraging face on.", "talk": [["Mom", "It's called an escape room, honey. They shut you in, and you've got to work out how to leave."], ["Norb", "I've been TRAINING for this."], ["Mom", "I thought that. I thought, nobody's spent longer in one room."], ["Norb", "And who RUNS it? Who's got the key?"], ["Mom", "A girl called Tasha. I put you down for four o'clock."], ["Norb", "I'll need a team."], ["Mom", "I called around. That nice Trent's coming. And your friend who shouts."]], "story": "lk_in"}],
		"at": "cork", "place": "basement", "hint": "It goes on The Board. That's the corkboard in the basement, by the stairs.", "talk": [["Norb", "Four puzzles, four numbers, one door. And a clock. And Trent."], ["Norb", "So who had us locked in there?"]],
		"q": ["Tasha. For ELEVEN DOLLARS", "Whoever makes the little keypads", "Nobody. It wasn't locked"], "right": 2,
		"wrong": ["She was on her phone the whole time. She didn't know which room we were in.", "They're nine dollars, in a pack of six. I looked them up. It's not a big enough gang.", ""],
		"after": [["Norb", "It opens in. It says pull. It's in quite big letters."], ["Norb", "I looked behind four paintings. I moved a globe. And nobody tried the handle."], ["Norb", "..."], ["Norb", "There's a door at the top of my stairs. I've always said it sticks."]],
		"truth": "It's never locked. It's against the fire code. You can walk out of any room you like, any time. It's just that nobody tells you, because they think you know.", "end": "It was a shoe store, before. There's a bench in the back room with something scratched under it. \"N.P. 1991. STILL WAITING FOR MOM. FOUND THE EXIT. STAYED ANYWAY.\""},
]
const COLORS := [["RED", "ff6a5a"], ["BLUE", "6ab0ff"], ["GREEN", "7ad88a"], ["YELLOW", "ffd84a"]]
## Each room: what it's called, the walls and the floor, what Tasha says, and six things to look in: [name, prop, what he says].
const THEMES := {
	"study": {"name": "The Professor's Study", "wall": "5a3a32", "floor": "6a4630", "pat": 1, "lamp": "ffd8a0", "says": "Okay so there's a professor, and he's dead or whatever.",
		"things": [["The fireplace", "hearth", "It's a television. It's a television of a fire."], ["The professor's chair", "armchair", "It's still warm. That was me. I sat in it a minute ago."], ["A suitcase", "suitcase", "One sock, and a second suitcase."], ["The coat rack", "coatrack", "I've checked the pockets. I've found a coupon. It's real."], ["The professor's plant", "deadplant", "It's dead too. They were close."], ["A globe", "globe", "I spun it. It's got Ohio. Somebody's put a QUESTION MARK on it."]]},
	"sub": {"name": "The Submarine", "wall": "3a5a5a", "floor": "4a5458", "pat": 7, "lamp": "a0f0d8", "says": "You're on a submarine. It's sinking. Don't lean on the fish tank.",
		"things": [["The sink", "sink", "Of course it's got a sink. It's a SINKING submarine."], ["A bunk", "bunk", "It's made. A real submarine man never makes his bunk."], ["The boiler", "boiler", "It says \"HOT\". It's a sticker. It's a cold boiler with a LIE on it."], ["A locker", "locker", "There's a mop in it. He's the captain. I've saluted."], ["The radio", "radio", "\"MAYDAY.\" Then an ad for mattresses."], ["The periscope", "scope", "I can see the parking lot. I can see Kiran. He's waving."]]},
	"saucer": {"name": "Alien Abduction", "wall": "4a3a6a", "floor": "3a3a4a", "pat": 8, "lamp": "b8a0ff", "says": "You've been abducted by aliens. Somebody always cries at this one.",
		"things": [["The control panel", "console", "The buttons are on the wrong side. I'm going to leave a note."], ["A tube", "tubepod", "They've put a mannequin in it. He's got a better coat than me."], ["A bit of the Moon", "crater", "It's papier mache. It's the sports pages. The Moon's made of baseball."], ["A cow", "cowpod", "They got the cow right. Everybody forgets the cow."], ["A very big mushroom", "mushroom", "It's a beach umbrella. They've got the texture RIGHT, though."], ["Something growing", "alienplant", "It's a fern. It's a fern with a ping pong ball on it."]]},
	"tomb": {"name": "The Pharaoh's Tomb", "wall": "b8935a", "floor": "c8a86a", "pat": 13, "lamp": "ffc870", "says": "It's a tomb. There's a curse. It's mostly that the A/C's broken.",
		"things": [["The Pharaoh", "coffin", "He's got sneakers on. They buried them with what they loved."], ["A statue", "statue", "It's the mayor. They've put a towel on his head."], ["A pile of treasure", "shinypile", "It's chocolate. It's OLD chocolate. ...It's all right."], ["A sack", "sack", "Sand. In case they run out of sand."], ["A ladder", "ladder", "It's just been left here. Or HAS it. No, it has."], ["Somebody who didn't get out", "skeleton", "He's holding a loyalty card. He was one stamp off."]]},
	"base": {"name": "The Basement", "wall": "6a6258", "floor": "7a7268", "pat": 0, "lamp": "ffe0a8", "says": "This one's new. It's like, some guy's basement? He never leaves. It's really sad.",
		"things": [["A couch", "couch", "It's got a dent in it. It's not MY dent. It's a professional's."], ["A pile of pizza boxes", "pizza", "They're in the wrong order. You do it by crust."], ["A small fridge", "minifridge", "There's one soda and a hat. That's... all right. That's accurate."], ["The laundry", "laundry", "They've folded it. You can tell they've never BEEN in one."], ["A television", "tv", "It's playing static. Who told them about the static?"], ["A beanbag", "beanbag", "I sat in it. I nearly stayed. That's how they GET you."]]}}
const THING_AT := [[4.6, 8.0, 90], [4.8, 11.4, 90], [14.4, 6.4, 270], [14.2, 10.8, 270], [7.4, 9.8, 160], [11.8, 8.6, 200]]
const PUZZLE_AT := [4.9, 8.0, 11.1, 14.2]
## Who comes in with him, and what they're good for.
const MATES := {
	"Trent": "Trent. He's always got an answer",
	"Regular Steve": "Steve. He can see in things",
	"Linda": "Linda. She's got a thermos",
	"Kiran": "Kiran. He fixes stuff"}

static var live := {}
static var _over := false
static var _late: LockedRoom # held on to, or it would be gone before it had finished

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("lockedroom")
static func best(k: String) -> int: return int((box().get("best", {}) as Dictionary).get(k, -1))
static func medal(id: String) -> bool:
	if id == "lk_all": return THEMES.keys().all(func(k: String) -> bool: return best(k) >= 0)
	return id == "lk_fast" and box().get("fast", false)
static func steps(st: Story) -> Array: return LockedRoom.new(st)._steps()
static func u(id: String, name_: String, look := "", more := {}) -> Dictionary: return Places.u(id, name_, look, more)
static func long_() -> float: return ConGames.by(540.0, 360.0)
static func theme() -> Dictionary: return THEMES[live.get("theme", box().get("last", "study"))]


func say(who: String, words: String) -> void: await s.say(who, words)
func talk(l: Array) -> void: await ConCon.new(s).talk(l)
func ask(l: Array) -> int: return await BigDays.new(s).ask(l)


## Four puzzles out of seven, a digit for each, the order they go in, and the cards for them, in among the furniture.
static func deal(theme_: String, mate := "") -> void:
	var sorts: Array = LockGames.SORTS.keys()
	sorts.shuffle()
	var hard := mini(int(box().get("n", 0)) / 3, 2)
	var cols := [0, 1, 2, 3]
	cols.shuffle()
	var ps: Array = []
	var hide: Array = []
	for i in 4:
		var p := {"sort": sorts[i], "col": cols[i], "digit": randi_range(1, 9), "done": false, "card": ""}
		LockGames.make(p, hard)
		ps.append(p)
		if p.card != "": hide.append(i) # there's a card for this one somewhere
	hide.append(9) # and the order
	while hide.size() < 6: hide.append(-1)
	hide.shuffle()
	var order := [0, 1, 2, 3]
	order.shuffle()
	live = {"theme": theme_, "mate": mate, "left": long_(), "full": long_(), "ps": ps, "hide": hide, "seen": [false, false, false, false, false, false], "order": order, "cards": [false, false, false, false], "note": false, "told": 0, "wrong": 0, "said": {}}
	_over = false


## The colours, in the order they're typed, and what he knows of them.
static func code() -> Array: return live.order.map(func(c: int) -> int: return live.ps.filter(func(p: Dictionary) -> bool: return p.col == c)[0].digit)
static func spend(sec: float) -> void: if not live.is_empty(): live.left = maxf(float(live.left) - sec, 0.0)
static func clock() -> String:
	var n := ceili(float(live.get("left", 0.0)))
	return "%d:%02d" % [n / 60, n % 60]


# ================================================================ the room

static func place(key: String, p: Place) -> void:
	if key != ROOM: return
	var th := theme()
	p.size_up(ROOM, 19, 17, Color("3a3a40"), 7)
	p.tune = "tense" if not live.is_empty() else "cozy"
	p.house("lk", 3, 2, 13, 12, {"c": "8a7a6a", "p": 13, "rc": "4a4a52", "roof": "flat"})
	p.room("lk", th.name, 3, 2, 13, 12, Color(th.floor), int(th.pat), Color(th.wall), 0)
	p.door(9, 14, 0, {"id": "lk_door", "name": "The door", "c": "c8a03a"})
	p.spots = {"door": Vector3(9.5, 0, 12.4), "in": Vector3(9.5, 0, 7.0)}
	p.put("lk_pad", 11.2, 13.3, 180, {}, u("lk_pad", "The keypad", "", {"reach": 1.9}))
	for i in 4: p.put("lk_station", PUZZLE_AT[i], 2.6, 0, {"sort": live.ps[i].sort if not live.is_empty() else LockGames.SORTS.keys()[i], "c": COLORS[int(live.ps[i].col) if not live.is_empty() else i][1]}, u("lk_p%d" % i, LockGames.SORTS[live.ps[i].sort if not live.is_empty() else LockGames.SORTS.keys()[i]][0], "", {"reach": 1.7}))
	for i in 6:
		var q: Array = THING_AT[i]
		p.put(th.things[i][1], {"hearth": 3.75, "sink": 3.75, "crater": 13.1}.get(th.things[i][1], q[0]), q[1], q[2], {}, u("lk_t%d" % i, th.things[i][0], "", {"reach": 1.9}))
	p.put("rug", 9.5, 6.4, 0, {}, {"free": true})
	for q: Array in [[6.0, 5.0], [13.0, 5.0], [6.0, 11.0], [13.0, 11.0]]: p.put("tube", q[0], q[1], 0, {"lc": th.lamp, "e": 0.9, "r": 7.5}, {"free": true})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("lk_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var z0 := Vector3.ZERO
	var dark := Color("1c1e24"); var steel := Color("9aa2aa"); var wood := Color("6a4630")
	match kind:
		"lk_pad":
			m.size = v.call(0.6, 1.4, 0.4)
			m.box(v.call(0, 0.6, 0), v.call(0.14, 1.2, 0.14), steel).box(v.call(0, 1.3, 0.05), v.call(0.62, 0.5, 0.16), dark).box(v.call(0, 1.44, 0.14), v.call(0.5, 0.14, 0.01), Color("ff6a5a"), 0, 1.6)
			for i in 6: m.box(v.call(-0.16 + (i % 3) * 0.16, 1.3 - (i / 3) * 0.12, 0.14), v.call(0.11, 0.08, 0.02), Color("d8dce0"))
		"lk_station": # what it is, in a frame the colour of its number
			m.size = v.call(2.2, 1.0, 0.7)
			var c := Color(o.get("c", "ff6a5a"))
			m.box(v.call(0, 0.4, 0), v.call(2.1, 0.8, 0.6), wood, 1).box(v.call(0, 0.82, 0), v.call(2.2, 0.05, 0.7), wood.lightened(0.12), 1)
			m.box(v.call(0, 1.72, -0.24), v.call(2.0, 1.56, 0.08), c, 0, 0.25).box(v.call(0, 1.72, -0.19), v.call(1.8, 1.36, 0.06), dark)
			match String(o.get("sort", "fuse")):
				"fuse": for i in 9: m.ball(v.call(-0.5 + (i % 3) * 0.5, 2.15 - (i / 3) * 0.43, -0.14), v.call(0.13, 0.13, 0.08), Color("ffe08a") if i % 2 else Color("4a4a50"), 0, 1.2 if i % 2 else 0.0)
				"tiles": for i in 9: m.box(v.call(-0.42 + (i % 3) * 0.42, 2.14 - (i / 3) * 0.42, -0.15), v.call(0.38, 0.38, 0.04), c.darkened((i * 5 % 4) * 0.17))
				"safe": m.box(v.call(0, 1.72, 0.0), v.call(1.4, 1.2, 0.4), steel).at(v.call(0, 1.72, 0.2), v.call(90, 0, 0)).cyl(z0, 0.38, 0.38, 0.03, dark, 0, 0, 20).cyl(v.call(0, 0.03, 0), 0.12, 0.12, 0.08, Color("e8c040"), 0, 0, 12).at()
				"books":
					for k in 2: m.box(v.call(0, 1.12 + k * 0.66, -0.06), v.call(1.8, 0.05, 0.3), wood)
					for i in 14: m.box(v.call(-0.75 + (i % 7) * 0.24, 1.38 + (i / 7) * 0.66, -0.06), v.call(0.17, 0.42 + (i * 7 % 3) * 0.05, 0.22), Color.from_hsv((i * 0.37) - floorf(i * 0.37), 0.6, 0.75))
				"liars": for i in 4: m.box(v.call(-0.42 + (i % 2) * 0.84, 2.05 - (i / 2) * 0.66, -0.15), v.call(0.62, 0.56, 0.03), Color("c8a86a")).ball(v.call(-0.42 + (i % 2) * 0.84, 2.04 - (i / 2) * 0.66, -0.12), v.call(0.14, 0.17, 0.05), [Color("d8a488"), Color("8a5c40"), Color("e8c4ac"), Color("b07a58")][i])
				"clock": m.at(v.call(0, 1.72, -0.15), v.call(90, 0, 0)).cyl(z0, 0.62, 0.62, 0.05, Color("f4f0e0"), 0, 0, 24).at().bar(v.call(0, 1.72, -0.06), v.call(0.2, 2.02, -0.06), 0.03, dark).bar(v.call(0, 1.72, -0.06), v.call(-0.38, 1.9, -0.06), 0.02, dark)
				"count": for i in 11: m.ball(v.call(-0.7 + (i * 5 % 8) * 0.2, 1.22 + (i * 7 % 6) * 0.2, -0.14), v.call(0.09, 0.09, 0.04), Color.from_hsv(fmod(i * 0.29, 1.0), 0.5, 0.9))
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key != ROOM: return
	for n: String in p.folk.keys(): p.drop(n)
	if live.is_empty():
		p.person("Tasha", 7.4, 12.2, 40)
		if G.step_id.begins_with("lk_"):
			p.person("Trent", 12.2, 11.6, 320)
			p.person("Regular Steve", 13.6, 12.6, 300)
	elif live.mate == "both":
		p.person("Trent", 6.6, 7.0, 40)
		p.person("Regular Steve", 12.6, 5.6, 330)
	elif live.mate != "": p.person(live.mate, 6.4, 6.6, 40)


static func verb(id: String) -> String:
	if id == "lk_door": return "Ride home" if live.is_empty() else "Try the door"
	if id == "lk_pad": return "Type the code"
	return "Look closer" if id.begins_with("lk_p") else "Look in it" if id.begins_with("lk_t") else ""


static func use(st: Story, id: String) -> bool:
	if not id.begins_with("lk_"): return false
	var c := LockedRoom.new(st)
	if live.is_empty():
		if id == "lk_door" and not G.step_id.begins_with("lk_"): await st._travel("pudding", "circuit")
		elif id == "lk_door": c.g.bark("Not yet. I've paid ELEVEN DOLLARS. Mom has.")
		else: c.g.bark(Fresh.of(["Tasha says not to touch it till the clock's going.", "It's between professors.", "I'm not looking. I'm warming my eyes up."]))
		return true
	if _over: return true
	if id == "lk_door": await c._door()
	elif id == "lk_pad": await c._pad()
	elif id.begins_with("lk_p"): await c._puzzle(int(id.right(1)))
	else: await c._thing(int(id.right(1)))
	if not live.is_empty() and float(live.left) <= 0.0: await c._end(false)
	return true


static func hello(st: Story, who: String) -> bool:
	if G.place != ROOM: return false
	var c := LockedRoom.new(st)
	if who == "Tasha": await c.desk()
	elif not live.is_empty() and not _over: await c._mate(who)
	else: return false
	return true


## The clock, in the corner of his eye. It only runs while there's a game on.
static func tick(g: Game, dt: float) -> void:
	var l: Label = g.ui.get_node_or_null("lk_clock")
	if live.is_empty() or G.place != ROOM or _over:
		if l: l.queue_free()
		return
	if not l:
		l = Label.new()
		l.name = "lk_clock"
		l.add_theme_font_override("font", Kit.title)
		l.add_theme_font_size_override("font_size", 52)
		l.add_theme_color_override("font_outline_color", Color("101214"))
		l.add_theme_constant_override("outline_size", 14)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
		l.position = Vector2(l.position.x - 100, 14)
		l.size = Vector2(200, 60)
		g.ui.add_child(l)
	l.show()
	var was := float(live.left)
	spend(dt)
	l.text = clock()
	l.modulate = ConGames.RED if was < 60.0 else UI.AMBER
	if was <= 0.0:
		_over = true
		_late = LockedRoom.new(g.story)
		_late._end(false)
	elif int(was) != int(live.left):
		if was < 11.0: Sound.play("tick", -4.0)
		elif int(was) in [120, 60]: g.bark(["TWO MINUTES. That's hardly any minutes.", "ONE MINUTE. I've had SNEEZES longer than that."][0 if int(was) == 120 else 1])


# ================================================================ what's in it

func _thing(i: int) -> void:
	var q: Array = theme().things[i]
	if live.seen[i]:
		g.bark("I've been through that. I put it back neater.")
		return
	live.seen[i] = true
	spend(3.0)
	Sound.play("paper")
	var h: int = live.hide[i]
	if h == -1:
		await talk([["Norb", q[2]]])
		return
	if h == 9:
		live.note = true
		await talk([["Norb", q[2]], ["Norb", "Hang on. There's a note. It's the order."]])
		g.ui.toast("The order", ", ".join(live.order.map(func(c: int) -> String: return COLORS[c][0])), UI.GREEN)
		return
	live.cards[h] = true
	await talk([["Norb", q[2]], ["Norb", "And there's a card."]])
	g.ui.toast("A card: %s" % LockGames.SORTS[live.ps[h].sort][0], live.ps[h].card if live.ps[h].sort != "safe" else "Three little pictures. It'll be for the safe.", UI.GREEN)


func _puzzle(i: int) -> void:
	var p: Dictionary = live.ps[i]
	if p.done:
		g.bark("%s's a %d. I've DONE that one." % [COLORS[p.col][0].capitalize(), p.digit])
		return
	var k: float = await g.play(LockGames.play(p, live.cards[i]))
	if k < 0.5:
		if p.card != "" and not live.cards[i] and not live.said.has("card"):
			live.said["card"] = 1
			g.bark("There'll be a card for this. It'll be IN something.")
		return
	_solve(i)


func _solve(i: int) -> void:
	var p: Dictionary = live.ps[i]
	p.done = true
	Sound.play("win")
	var n: int = live.ps.filter(func(q: Dictionary) -> bool: return q.done).size()
	g.ui.toast("%s is %d" % [COLORS[p.col][0], p.digit], "%d of 4.%s" % [n, "" if n < 4 else " That's all of them. The keypad." if live.note else " That's all of them. But in what order?"], Color(COLORS[p.col][1]))


func _pad() -> void:
	var k: float = await g.play(LockGames.Pad.new())
	if k >= 0.5: await _end(true)


## Nobody ever does. It says so on the back, in the fire code.
func _door() -> void:
	live.said["door"] = int(live.said.get("door", 0)) + 1
	await talk([["Norb", ["I PUSHED it. It's solid. It's a very good door.", "I've pushed it again. I did it with my shoulder.", "It's locked. I can tell. I've known a lot of doors."][mini(int(live.said.door) - 1, 2)]]])


func _mate(who: String) -> void:
	var t: int = live.told
	var left: Array = range(4).filter(func(i: int) -> bool: return not live.ps[i].done)
	match who:
		"Linda":
			if t == 0:
				live.told = 1
				live.left = float(live.left) + 60.0
				await talk([["Linda", "Sit down a second, sweetheart. Have some soup."], ["Norb", "There's no time."], ["Linda", "There's always time for soup. I talked to the girl."]])
				g.ui.toast("One more minute", "Linda's talked to her. Nobody says no to Linda.", UI.GREEN)
			else: await talk([[["Linda", "I've been in here since before the professor."]], [["Linda", "You're doing fine. You're turning a little pink."]], [["Linda", "I'd try the ones that aren't done, sweetheart."]]][t % 3])
		"Kiran":
			if t == 0 and not left.is_empty():
				live.told = 1
				spend(25.0)
				var i: int = left.pick_random()
				await talk([["Kiran", "Hang on, I've seen one of these. You just, like, take the back off."], [null, "whir"], ["Kiran", "There were, like, nine screws left. But it works."]])
				_solve(i)
			else: await talk([["Kiran", "I'd do another one, but I've lost the screwdriver. I think it's IN one."]])
		"Trent":
			if left.is_empty() or t >= 3:
				await talk([["Trent", "I've already given you my best work."]])
				return
			live.told = t + 1
			spend(12.0)
			var p: Dictionary = live.ps[left.pick_random()]
			var right := randf() < 0.65
			await talk([["Trent", "%s is %d. Obviously." % [COLORS[p.col][0].capitalize(), p.digit if right else posmod(p.digit + randi_range(1, 7), 9) + 1]], ["Norb", "How do you know?"], ["Trent", ["One simply does.", "I've read ahead.", "I've got a FEELING for numbers. It's right most of the time."][t]]])
		"Regular Steve":
			var shut: Array = range(6).filter(func(i: int) -> bool: return not live.seen[i] and live.hide[i] != -1)
			if shut.is_empty():
				await talk([["Regular Steve", "I HAVE LOOKED INSIDE EVERYTHING. I HAVE LOOKED INSIDE TRENT."] if live.mate == "both" else ["Regular Steve", "I HAVE LOOKED INSIDE EVERYTHING. THERE IS ONLY FURNITURE LEFT."]])
				return
			spend(10.0)
			var i: int = shut.pick_random()
			await talk([["Regular Steve", "THERE IS PAPER INSIDE %s." % theme().things[i][0].to_upper()], ["Norb", "Did you open it?"], ["Regular Steve", "...YES. THAT IS HOW I KNOW."]])


## Out, or out of time. Either way somebody opens the door.
func _end(won: bool) -> void:
	_over = true
	g.lock()
	var left := int(live.left)
	var th: String = live.theme
	var b := box()
	b["n"] = int(b.get("n", 0)) + 1
	Flyer.tell("room", {"won": won, "key": th, "who": live.mate, "n": left})
	Sound.play("win" if won else "honk")
	if won:
		if not b.get("best") is Dictionary: b["best"] = {}
		var was := best(th)
		b["best"][th] = maxi(was, left)
		if left > float(live.full) / 2.0: b["fast"] = true
		g.ui.toast("OUT, with %s left" % clock(), "A record. I want it on the door." if left > was else "Best: %d:%02d left." % [was / 60, was % 60], UI.GREEN)
		if was < 0: G.cred += 2
	else: g.ui.toast("Out of time", "The code was %s. I was going to say that next." % "".join(code().map(func(d: int) -> String: return str(d))), UI.AMBER)
	g.loose()
	if G.step_id == "lk_go":
		await talk([[null, "ding"], ["Norb", "It went GREEN! We're GENIUSES!"], ["Trent", "I'd like it noted that I said four."]] if won else [["Norb", "They'll find us. In a hundred years. They'll put us in a museum. NEXT to this."], ["Trent", "Norb. If we don't... your hat's fine. It's a fine hat."], ["Norb", "...It's a trilby, Trent."], ["Trent", "I know."]])
		live = {}
		s.done("lk_out")
		G.save()
		return
	await g.ui.fade(1.0, 0.5)
	b["last"] = th
	live = {}
	await _again("door")
	await talk([["Tasha", Fresh.of(["You did it. Yay.", "Okay that was actually kind of fast.", "You can keep the pencil."])]] if won else [["Tasha", Fresh.of(["Time's up. Did you try the thing with the thing?", "So close. I mean, no. But, like, you were near the door.", "That's fine. The police didn't get it either."])]])
	G.save()


## The room's built fresh, for whatever's in it now.
func _again(spot: String) -> void:
	await g.ui.fade(1.0, 0.4)
	var old: Place = g.places.get(ROOM)
	g.places.erase(ROOM)
	await g.go(ROOM, spot, 180.0)
	if old and old != g.place: old.queue_free()
	await g.ui.fade(0.0, 0.5)


## Which room, and who with.
func desk() -> void:
	if G.step_id.begins_with("lk_"): return
	if not live.is_empty(): return
	await talk([["Tasha", ["Welcome to Locked In. I'm Tasha. I'm your, like, game master.", "Oh hey, it's the hat guy.", "We changed the numbers. We change them every time. It's so much work.", "Okay so nobody's gotten out today. No pressure.", "My aunt says I have to say \"good luck\" now. So."][int(box().get("n", 0)) % 5]]])
	var keys: Array = THEMES.keys().filter(func(k: String) -> bool: return k != "base" or THEMES.keys().all(func(q: String) -> bool: return q == "base" or best(q) >= 0))
	var i := await ask(keys.map(func(k: String) -> String: return THEMES[k].name + ("  (%d:%02d left)" % [best(k) / 60, best(k) % 60] if best(k) >= 0 else "")) + ["Not now"])
	if i < 0 or i >= keys.size(): return
	var who: Array = MATES.keys()
	var j := await ask(who.map(func(w: String) -> String: return MATES[w]) + ["Nobody. ALONE"])
	if j < 0: return
	await talk([["Tasha", THEMES[keys[i]].says], ["Norb", ["How sad?", "I'm ready. I've got a pencil."][0 if keys[i] == "base" else 1]]])
	await start(keys[i], who[j] if j < who.size() else "")


func start(theme_: String, mate: String) -> void:
	await g.ui.fade(1.0, 0.4)
	deal(theme_, mate)
	await _again("in")
	Sound.play("ding")
	g.bark("Four numbers. One door. Look in everything.")


# ================================================================ how it goes

## What there is to do next, for the arrow, and for the robot.
static func next() -> String:
	if live.is_empty(): return "lk_door"
	for i in 6: if not live.seen[i] and live.hide[i] != -1: return "lk_t%d" % i
	for i in 4: if not live.ps[i].done: return "lk_p%d" % i
	return "lk_pad"


func _steps() -> Array:
	return [
	{"id": "lk_in", "aside": true, "no_cases": true, "place": ROOM, "spot": "door", "turn": 180.0, "hour": 16.0, "title": ["THE STRIP MALL, UNIT NINE.", "Locked In"], "goal": "Find out who's in charge", "sub": "She's got a lanyard. She's got gum. She's the brains.", "at": "@Tasha", "need": ["lk_told"],
		"cast": func() -> void:
			live = {}
			if G.place == ROOM: people(g.place),
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await talk([["Trent", "Norm."], ["Norb", "Trent."], ["Regular Steve", "I HAVE BEEN IN MANY ROOMS. I EXPECT TO DO WELL."]]),
		"on": {
			"@Tasha": func() -> void:
				await talk([["Tasha", "Welcome to Locked In. I'm Tasha. I'm your, like, game master."], ["Norb", "Who do you work for?"], ["Tasha", "My aunt."], ["Norb", "And what happens to the people who DON'T get out?"], ["Tasha", "They get out. I let them out. I've got a shift at the yogurt place."], ["Trent", "I should say, I've done eleven of these."], ["Norb", "How many did you escape?"], ["Trent", "I said I've done eleven."], ["Tasha", "So there's four puzzles. Each one's a color, and it gives you a number. The clues are, like, in the furniture. Then you type it in by the door. You've got till the clock stops."], ["Tasha", "Okay so there's a professor, and he's dead or whatever. Bye."]])
				s.done("lk_told"),
			"@Trent": func() -> void: await talk([["Trent", "I'll lead. I've brought a magnifying glass."], ["Norb", "I've brought two."]]),
			"@Regular Steve": func() -> void: await talk([["Regular Steve", "IS IT CHEATING TO GO THROUGH THE WALL."], ["Norb", "...HYPOTHETICALLY?"], ["Regular Steve", "YES. THE HYPOTHETICAL WALL."]])},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "lk_go", "aside": true, "no_cases": true, "place": ROOM, "spot": "in", "turn": 180.0, "goal": "Get out", "sub": "Four puzzles, four numbers. The clues are in the furniture. Then the keypad.", "at": next, "need": ["lk_out"],
		"run": func() -> void:
			deal("study", "both")
			await _again("in")
			Sound.play("ding")
			await talk([["Norb", "She's gone. She's locked it. I heard it click."], ["Trent", "Nobody panic."], ["Norb", "I'm not PANICKING. I live like this."]]),
		"on": {"@Trent": func() -> void: await _mate("Trent"), "@Regular Steve": func() -> void: await _mate("Regular Steve")},
		"after": func() -> void: await g.ui.fade(1.0, 0.5)},

	{"id": "lk_pull", "aside": true, "no_cases": true, "place": ROOM, "spot": "door", "turn": 180.0, "goal": "Talk to Tasha", "sub": "She just walked in. She didn't type anything.", "at": "@Tasha", "need": ["lk_done"],
		"cast": func() -> void:
			live = {}
			if G.place == ROOM: people(g.place),
		"run": func() -> void:
			g.ui.fade(0.0, 0.7)
			await talk([["Tasha", "Hey. Sorry. Somebody left their yogurt."], ["Norb", "How did you get in?"], ["Tasha", "The door?"]]),
		"on": {
			"@Tasha": func() -> void:
				await talk([["Norb", "It was locked. We heard it click."], ["Tasha", "That's a speaker. It plays a click."], ["Trent", "I pushed it. I pushed it twice."], ["Tasha", "Yeah. It's a pull."], ["Norb", "..."], ["Trent", "..."], ["Regular Steve", "I KNEW THIS."], ["Norb", "You knew?"], ["Regular Steve", "YOU WERE HAVING SUCH A NICE TIME."],
					["Tasha", "It's never locked. You're not allowed. It's, like, the law. It's on the wall and everything."], ["Norb", "So anybody could just leave?"], ["Tasha", "Any time. Nobody ever tries it. They're always looking behind the painting."],
					["Trent", "I haven't been out on a Saturday since March."], ["Norb", "What about the hat club?"], ["Trent", "It's an online hat club. It's mostly me. ...I told my mother my door sticks."], ["Norb", "..."], ["Norb", "Mine sticks too."], ["Tasha", "Did you try pulling it?"], [null, "good"], ["Norb", "Same time next week?"], ["Trent", "I'll bring the magnifying glass."], ["Norb", "I'll bring two."]])
				s.done("lk_done"),
			"@Trent": func() -> void: await talk([["Trent", "It says pull. It's embossed."]]),
			"@Regular Steve": func() -> void: await talk([["Regular Steve", "I ENJOYED BEING TRAPPED WITH YOU."]])},
		"after": func() -> void:
			box()["open"] = true
			g.ui.toast("Kiran's van", "Outside Circuit Barn. It goes to Locked In: four more rooms.", UI.AMBER)
			await g.ui.fade(1.0, 0.7)
			G.flags["resume_spot"] = "circuit"
			s.come_back()},
	]


# ================================================================ the robot

static func robot(g: Game) -> void:
	var c := LockedRoom.new(g.story)
	for n in 200: # can every one of them be done?
		deal(THEMES.keys()[n % 5])
		box()["n"] = n % 9
		for i in 4:
			var bad := LockGames.check(live.ps[i])
			if bad != "": push_error("ROBOT FAILED: %s: %s" % [live.ps[i].sort, bad])
			if (live.ps[i].card != "") != (i in live.hide): push_error("ROBOT FAILED: %s has lost its card" % live.ps[i].sort)
		if live.hide.size() != 6 or 9 not in live.hide or code().size() != 4: push_error("ROBOT FAILED: the room's wrong")
	var was := Settings.large
	for large: bool in [false, true]: # and does what's on every card fit on it?
		Settings.large = large
		Kit.grow_text(large)
		for sort: String in LockGames.SORTS:
			for i in 300:
				var p := {"sort": sort, "col": 0, "digit": randi_range(1, 9), "done": false, "card": ""}
				LockGames.make(p, i % 3)
				var over := LockGames.spills(p)
				if over != "": push_error("ROBOT FAILED: %s runs off its card%s: %s" % [sort, " with large text" if large else "", over])
	Settings.large = was
	Kit.grow_text(was)
	live = {}
	box()["n"] = 0
	box()["open"] = true
	await g.go("pudding", "circuit")
	if not g.place.things.has("bd_van"): push_error("ROBOT FAILED: no van")
	await g.go(ROOM, "door")
	for th: String in THEMES:
		await c.start(th, ["Trent", "Regular Steve", "Linda", "Kiran", ""][THEMES.keys().find(th)])
		if live.mate != "": for i in 4: await hello(g.story, live.mate)
		await g.story.use("lk_door")
		for i in 40:
			if live.is_empty(): break
			await g.story.use(next())
		if not live.is_empty(): push_error("ROBOT FAILED: never got out of " + th)
		if best(th) < 0: push_error("ROBOT FAILED: no time kept for " + th)
	if not medal("lk_all") or not medal("lk_fast"): push_error("ROBOT FAILED: no medals")
	await c.start("sub", "")
	live.left = 0.05
	for i in 900:
		if live.is_empty() and g.busy == 0: break
		await g.get_tree().process_frame
	if not live.is_empty(): push_error("ROBOT FAILED: the clock ran out and nobody came")
	await g.story.use("lk_door")
	if G.place != "pudding": push_error("ROBOT FAILED: stuck in unit nine")

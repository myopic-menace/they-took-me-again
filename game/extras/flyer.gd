class_name Flyer
extends RefCounted
## Kiran's weekend card: one small challenge at a time, at one of the places he's already been, and a stamp for each.
## It's on a board next to the van (bigdays.gd). There's always another one, and they're never the same twice running.
## The weekends say how they went with one line, Flyer.tell("what", {...}), and this decides if it counts.
## Extras.box("flyer"): goal {id, ev, at, say, ...}, stamps, read (he knows what it is).

const MEDALS := {"fl_ten": ["Weekend Warrior", "Ten stamps. On ONE card. Kiran had to find another card.", "Fill Kiran's weekend card."], "fl_all": ["Out Of The House", "Twenty five times. I counted. I had my shoes on.", "Get 25 stamps from Kiran's weekend card."]}
const HATS := [["fl_van", "The Van Hat", "It's got a van on it. It's got a LITTLE KIRAN in it.", "won"], ["fl_flags", "The Hat That's Been Places", "One flag for everywhere I've been. I've been to a parking lot.", "won"]]
const TOWN := {"people": "Pete's People", "changed": "What's Changed", "cat": "A Weather Event", "cab": "The 4:15"}
const FIELD := {"joust": "the lists", "soup": "the soup run", "death": "Best Death"}

var s: Story


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("flyer")
static func stamps() -> int: return int(box().get("stamps", 0))
static func left() -> Array:
	var most := {"derby": 5, "murder": 5, "midnight": 5, "weekender": 5} # hills, murderers, launches and cups
	var n := 0
	for k: String in most: n += mini(Derby.firsts().size() if k == "derby" else int(Extras.box(k).get({"murder": "solved", "midnight": "got", "weekender": "cups"}[k], 0)), most[k])
	return [["Weekend wins", n, 20, "Five hills, five murderers, five midnights and five cups.", "Kiran's van knows some places. Ask him about a bathtub."]]
static func medal(id: String) -> bool: return stamps() >= (10 if id == "fl_ten" else 25)
static func opened(k: String) -> bool: return Extras.box(k).get("open", false)
static func goal() -> Dictionary:
	if not box().get("goal") is Dictionary or box().goal.is_empty(): deal()
	return box().get("goal", {})


## What there could be on it, going by where he's been.
static func could() -> Array:
	var l: Array = []
	if opened("bigdays"):
		l.append("field")
		if int(Extras.box("bigdays").get("ring", 0)) >= 3: l.append("bridge")
	if int(Extras.box("bots").get("won", 0)) >= Bots.LADDER.size(): l.append("pit")
	if opened("littletown"): l.append("town")
	if opened("swapmeet"): l.append("swap")
	if opened("lockedroom"): l += ["room", "alone", "early"]
	if opened("quiznight"): l += ["quiz", "ten", "points"]
	if opened("derby"):
		l += ["hill", "cart"]
		if Derby.firsts().size() >= 2: l.append("long")
	if opened("murder"): l += ["catch", "whole", "gong"]
	if opened("midnight"): l += ["launch", "third", "pals"]
	if ConCon.open(): l.append("pass")
	if int(G.cases.get("shower", 0)) == -1: l.append("tub")
	if "mlady" in Weekender.been(): l.append("supper")
	if Weekender.been().size() >= 2: l.append("cup")
	return l


static func deal(id := "") -> void:
	var l := could()
	if l.is_empty(): return
	var last: Dictionary = box().get("goal", {}) if box().get("goal") is Dictionary else {}
	if l.size() > 1: l.erase(last.get("id", ""))
	if id == "": id = l.pick_random()
	var g := {"id": id}
	var score := int(Settings.by(55.0, 70.0))
	match id:
		"field":
			g.key = FIELD.keys().pick_random()
			g.merge({"ev": "field", "n": score, "at": "The Realm", "say": "Get %d or better in %s." % [score, FIELD[g.key]]})
		"bridge": g.merge({"ev": "bridge", "n": int(Settings.by(3.0, 5.0)), "at": "The Realm", "say": "Turn back %d of them on the bridge." % int(Settings.by(3.0, 5.0))})
		"pit": g.merge({"ev": "pit", "n": 2, "at": "Robot Rumble", "say": "Win two in a row in the open pit. Say hi to Susan."})
		"town":
			g.key = TOWN.keys().pick_random()
			g.merge({"ev": "town", "n": score, "at": "The Little Town", "say": "Get %d or better in %s." % [score, TOWN[g.key]]})
		"swap":
			g.n = randi_range(5, 8)
			g.merge({"ev": "swap", "at": "The Swap Meet", "say": "Go home on a Saturday with something worth %d or more." % g.n})
		"room":
			g.key = LockedRoom.THEMES.keys().slice(0, 4).pick_random()
			g.who = LockedRoom.MATES.keys().pick_random()
			g.merge({"ev": "room", "at": "Locked In", "say": "Get out of %s, with %s." % [LockedRoom.THEMES[g.key].name.replace("The ", "the "), g.who]})
		"alone": g.merge({"ev": "room", "who": "", "at": "Locked In", "say": "Get out of any of the rooms, all by yourself."})
		"early": g.merge({"ev": "room", "n": 60, "at": "Locked In", "say": "Get out of any of the rooms with a whole minute left."})
		"quiz":
			g.who = QuizNight.MATES.keys().pick_random()
			g.merge({"ev": "quiz", "at": "Quiz Night", "say": "Win quiz night, with %s in the other chair." % g.who})
		"ten": g.merge({"ev": "quiz", "tens": 1, "at": "Quiz Night", "say": "Get ten out of ten in a round. Any round."})
		"points": g.merge({"ev": "quiz", "n": int(Settings.by(22.0, 28.0)), "at": "Quiz Night", "say": "Finish quiz night with %d points or more." % int(Settings.by(22.0, 28.0))})
		"hill":
			g.key = str(randi() % Derby.hills())
			g.merge({"ev": "derby", "n": 4, "at": "Gravy Hill", "say": "Win on %s." % DerbyGames.HILLS[int(g.key)][0]})
		"cart":
			g.who = Derby.have()[0].pick_random()
			g.merge({"ev": "derby", "n": 3, "at": "Gravy Hill", "say": "Come first or second at the derby, in %s." % DerbyGames.TUBS[g.who][0].to_lower().replace("giant trilby", "Giant Trilby")})
		"long": g.merge({"ev": "long", "at": "Gravy Hill", "say": "Win the Long Way Down. That's three hills. There's no bathroom."})
		"catch": g.merge({"ev": "murder", "n": 1, "at": "The Plumley Arms", "say": "Catch the murderer. It's not always the butler. It's sometimes the butler."})
		"whole": g.merge({"ev": "murder", "n": 3, "at": "The Plumley Arms", "say": "Get who, what with AND why, all in one dinner."})
		"gong": g.merge({"ev": "murder", "n": 1, "tens": 2, "at": "The Plumley Arms", "say": "Catch the murderer with two minutes to spare."})
		"launch": g.merge({"ev": "midnight", "at": "The Line", "say": "Get one. At midnight. It doesn't matter what it is."})
		"third": g.merge({"ev": "midnight", "n": 16, "at": "The Line", "say": "Be fourth or better when the doors open."})
		"pals": g.merge({"ev": "midnight", "tens": 2, "at": "The Line", "say": "Get one, with two people saving your place."})
		"pass": g.merge({"ev": "pass", "at": "ConCon", "say": "Win a weekend off somebody at ConCon."})
		"tub": g.merge({"ev": "tub", "n": int(Settings.by(170.0, 200.0)), "at": "Home, upstairs", "say": "Go another round with the shower. Get %d out of 300. The duck believes in you." % int(Settings.by(170.0, 200.0))})
		"supper":
			g.key = Mlady.CLUB.keys().pick_random()
			g.merge({"ev": "supper", "n": score, "at": "The Greasy Comet", "say": "Have Friday supper with %s. Get %d or better." % [g.key, score]})
		"cup": g.merge({"ev": "cup", "at": "The Everything Cup", "say": "Win a cup. Any cup. They're all kind of the same cup."})
	box()["goal"] = g


## Does that count?
static func met(q: Dictionary, ev: String, d: Dictionary) -> bool:
	if q.get("ev", "") != ev or not d.get("won", true): return false
	for k: String in ["key", "who"]: if q.has(k) and String(q[k]) != String(d.get(k, "")): return false
	return int(d.get("n", 0)) >= int(q.get("n", 0)) and int(d.get("tens", 0)) >= int(q.get("tens", 0))


## One of the weekends, saying how it went.
static func tell(ev: String, d: Dictionary) -> void:
	var b := box()
	if not b.get("read", false) or not b.get("goal") is Dictionary or not met(b.goal, ev, d): return
	b["stamps"] = stamps() + 1
	var n := stamps()
	if n <= 10: G.cred += 1
	if n >= 5 and "fl_van" not in G.owned: G.owned.append("fl_van")
	if n >= 15 and "fl_flags" not in G.owned: G.owned.append("fl_flags")
	Sound.play("stamp")
	Game.me.ui.toast("Kiran's card: STAMPED", "That's %d. %s" % [n, "And there's a hat. It's in the closet." if n in [5, 15] else "There'll be a new one on the board, by the van."], UI.GREEN)
	deal()


static func people(p: Place) -> void:
	if p.key != "pudding" or not p.things.has("bd_van") or p.things.has("fl_board"): return
	p.put("fl_board", 108.7, 38.0, 15, {}, Places.u("fl_board", "Kiran's flyer", "", {"reach": 1.7}))
	p._mark_paths()


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "fl_board": return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var wood := Color("8a6440"); var dark := Color("2a2628")
	m.size = v.call(1.1, 1.5, 0.5)
	for x: float in [-0.42, 0.42]: m.bar(v.call(x, 0, 0.24), v.call(x, 1.42, 0), 0.03, wood).bar(v.call(x, 0, -0.24), v.call(x, 1.42, 0), 0.03, wood)
	m.at(v.call(0, 0.86, 0.12), v.call(-9.5, 0, 0)).box(Vector3.ZERO, v.call(0.98, 1.1, 0.04), dark)
	m.box(v.call(0, 0.02, 0.026), v.call(0.8, 0.94, 0.01), Color("ffe08a")).say(v.call(0, 0.36, 0.036), Vector3.ZERO, "WEEKENDS!", 0.15, Color("6a3a9a"), "title")
	for i in 10: m.box(v.call(-0.28 + (i % 5) * 0.14, 0.12 - (i / 5) * 0.14, 0.036), v.call(0.11, 0.11, 0.004), Color("d8583a") if i < 3 else Color("fff8e0"))
	m.box(v.call(0, -0.18, 0.036), v.call(0.6, 0.04, 0.004), dark).box(v.call(-0.05, -0.27, 0.036), v.call(0.5, 0.04, 0.004), dark).at()
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which not in ["fl_van", "fl_flags"]: return false
	var v := func(x: float, yy: float, z: float) -> Vector3: return Vector3(x, y + yy, z)
	if which == "fl_van":
		m.cyl(v.call(0, 0, 0), 0.172, 0.15, 0.13, Color("6a3a9a"), 0, 0, 18).soft(v.call(0, 0.02, 0.2), Vector3(0.24, 0.025, 0.18), 0.01, Color("5a2a8a"))
		m.soft(v.call(0, 0.2, -0.02), Vector3(0.13, 0.12, 0.24), 0.02, Color("d8b050")).soft(v.call(0, 0.17, 0.11), Vector3(0.125, 0.07, 0.07), 0.015, Color("d8b050")).box(v.call(0, 0.225, 0.103), Vector3(0.1, 0.045, 0.006), Color("8ab0c0"))
		for x: float in [-0.066, 0.066]: for z: float in [-0.09, 0.09]: m.ball(v.call(x, 0.145, z), Vector3(0.012, 0.03, 0.03), Color("20181a"))
	else:
		m.cyl(v.call(0, -0.012, 0), 0.27, 0.27, 0.02, Color("8a6a42"), 0, 0, 20).cyl(v.call(0, 0, 0), 0.165, 0.14, 0.14, Color("8a6a42"), 0, 0, 18)
		for i in 9:
			var a := i * TAU / 9.0
			var x := sin(a) * 0.15; var z := cos(a) * 0.15
			m.bar(v.call(x, 0.05, z), v.call(x * 1.15, 0.3, z * 1.15), 0.008, Color("e8dcc0")).box(v.call(x * 1.15 + 0.045, 0.27, z * 1.15), Vector3(0.09, 0.055, 0.008), [Color("d8483a"), Color("4a8ad8"), Color("ffd84a"), Color("5aa06a"), Color("e88ab0")][i % 5])
	return true


static func verb(id: String) -> String: return "Read it" if id == "fl_board" else ""


static func use(st: Story, id: String) -> bool:
	if id != "fl_board": return false
	await Flyer.new(st).read()
	return true


func read() -> void:
	var b := box()
	if not b.get("read", false):
		await ConCon.new(s).talk([["Norb", "\"WEEKENDS. One thing to do every week. Get a stamp.\" It's in Kiran's writing. It's got a drawing of a van."], ["Norb", "\"Five stamps, you get a hat.\""], ["Norb", "...Go on."]])
		b["read"] = true
	if goal().is_empty(): s.g.bark("There's nothing on this week. It says \"RESTING\". The VAN'S resting.")
	while true:
		if goal().is_empty(): return
		var k: float = await s.g.play(Card.new({"goal": goal(), "stamps": stamps()}))
		if k >= 0.75: break
		deal()
	G.save()


class Card extends Mini:
	## The card, the stamps, and what's on this week.
	var pick := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(1.0)
	func but(i: int) -> Rect2: return Rect2(area.position + Vector2(224 + i * 226, 418), Vector2(206, 48))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			for i in 2: if but(i).has_point(mouse_at(e)): pick = i
			return
		if e.is_action_pressed("g_left") or e.is_action_pressed("g_right"):
			pick = 1 - pick
			Sound.play("tick", -10.0)
		elif e.is_action_pressed("g_back"): end(1.0)
		elif pressed(e):
			if e is InputEventMouseButton and not but(pick).has_point(mouse_at(e)): return
			Sound.play("paper")
			end(1.0 if pick == 0 else 0.5)
		else: return
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("KIRAN'S WEEKEND CARD", "%s to choose, %s picks. They stay up till they're done." % [Controls.key("move"), Controls.key("use")])
		var a := area.position
		var ink := Color("4a2a6a")
		var r := Rect2(a + Vector2(70, 70), Vector2(740, 330))
		draw_rect(Rect2(r.position + Vector2(7, 8), r.size), Color(0, 0, 0, 0.4)); draw_rect(r, Color("ffe9a8")); draw_rect(r.grow(-9), ink, false, 3)
		text(r.position + Vector2(30, 46), "THIS WEEKEND: " + String(o.goal.at).to_upper(), 30, ink, Kit.title)
		var big := 29 # one line if it'll go on one, and two that stop short of the stamps if it won't
		while big > 22 and Kit.hand.get_string_size(o.goal.say, HORIZONTAL_ALIGNMENT_LEFT, -1, big).x > 680: big -= 1
		while big > 15 and Kit.hand.get_multiline_string_size(o.goal.say, HORIZONTAL_ALIGNMENT_LEFT, 680, big, 2).y > 72: big -= 1
		draw_multiline_string(Kit.hand, r.position + Vector2(30, 62 + Kit.hand.get_ascent(big)), o.goal.say, HORIZONTAL_ALIGNMENT_LEFT, 680, big, 2, Color("2a2030"))
		var n: int = o.stamps
		var on := n % 10 if n % 10 > 0 or n == 0 else 10
		for i in 10:
			var c := r.position + Vector2(92 + (i % 5) * 139, 172 + (i / 5) * 76)
			draw_arc(c, 34, 0, TAU, 32, Color(ink, 0.35), 2.5)
			if i >= on:
				middle(c + Vector2(0, 8), str(i + 1), 22, Color(ink, 0.35), Kit.bold)
				continue
			draw_set_transform(c, sin(i * 7.3 + n / 10) * 0.35) # a van, a bit crooked
			var red := Color("c8402a")
			draw_arc(Vector2.ZERO, 33, 0, TAU, 32, red, 4)
			draw_rect(Rect2(-22, -13, 32, 20), red); draw_rect(Rect2(10, -5, 11, 12), red); draw_circle(Vector2(-12, 9), 6, red); draw_circle(Vector2(11, 9), 6, red); draw_rect(Rect2(-16, -9, 9, 7), Color("ffe9a8"))
			draw_set_transform(Vector2.ZERO)
		var next: String = "%d more, and there's a hat." % (5 - n) if n < 5 else "%d more, and there's ANOTHER hat." % (15 - n) if n < 15 else "%d stamps. Dude." % n
		text(r.position + Vector2(30, 308), next, 21, ink, Kit.hand)
		for i in 2:
			var q := but(i)
			draw_rect(q, Color("2a7a4a") if i == 0 else Color("4a4a5a")); draw_rect(q, UI.AMBER if pick == i else Color(1, 1, 1, 0.2), false, 5 if pick == i else 2)
			middle(q.get_center() + Vector2(0, 9), ["I'll do it", "Something else"][i], 24, Color.WHITE, Kit.bold)


# ================================================================ the robot

static func robot(g: Game) -> void:
	for k: String in ["bigdays", "littletown", "swapmeet", "lockedroom", "quiznight", "derby", "murder", "midnight", "concon"]: Extras.box(k)["open"] = true
	Extras.box("bigdays")["ring"] = 3
	Extras.box("derby")["firsts"] = [0, 1]
	Extras.box("bots")["won"] = Bots.LADDER.size()
	for k: String in ["shower", "mlady"]: G.cases[k] = -1
	if could().size() < 15: push_error("ROBOT FAILED: only %s on the flyer" % [could()])
	await g.go("pudding", "circuit")
	if not g.place.things.has("fl_board"): push_error("ROBOT FAILED: no flyer")
	await g.story.use("fl_board")
	var n := 0
	for id: String in could():
		for i in 6:
			deal(id)
			var q := goal()
			if String(q.say).length() > 88 or "%" in q.say: push_error("ROBOT FAILED: bad words: " + q.say)
			tell(q.ev, {"won": false, "key": q.get("key", ""), "who": q.get("who", ""), "n": 999, "tens": 4})
			tell(q.ev, {"won": true, "key": "?", "who": "?", "n": -1})
			if stamps() != n and q.id not in ["pass", "cup"]: push_error("ROBOT FAILED: a stamp for nothing: " + q.say)
			n = stamps()
			box()["goal"] = q
			tell(q.ev, {"won": true, "key": q.get("key", ""), "who": q.get("who", ""), "n": 999, "tens": 4})
			n += 1
			if stamps() != n: push_error("ROBOT FAILED: no stamp: " + q.say)
			if goal().id == q.id: push_error("ROBOT FAILED: the same one again: " + q.say)
	if not medal("fl_all") or "fl_van" not in G.owned or "fl_flags" not in G.owned: push_error("ROBOT FAILED: no prizes")
	deal("quiz") # and does the word get through?
	box().goal.erase("who")
	box().goal["ev"] = "quiz"
	await QuizNight.new(g.story).night("Linda")
	if stamps() != n + 1 and int(QuizNight.box().get("wins", 0)) > 0: push_error("ROBOT FAILED: quiz night didn't say")
	n = stamps()
	deal("town")
	await LittleTown.new(g.story).again(goal().key, "x")
	if stamps() != n + 1: push_error("ROBOT FAILED: the little town didn't say")

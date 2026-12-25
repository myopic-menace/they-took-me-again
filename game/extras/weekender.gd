class_name Weekender
extends RefCounted
## The Everything Cup: five events drawn from every weekend he's been on, against four people he met there. No two are the same.
## It's on a folding table outside Circuit Barn once he's finished two of the weekends (concon, shower, mlady, bigdays, bots, littletown, swapmeet, quiznight, derby, murder, midnight).
## Some events have something wrong with them (see TWISTS), and he can double one of the five, before any of them start.
## Extras.box("weekender"): cups (how many he's won, of five), streak and best (The Open, afterwards).

## Each event: id, what it's called, which weekend it's from, what it takes, which script, which game, and with what.
const EVENTS := [
	["line", "The Line", "concon", "people"], ["tote", "The Tote", "concon", "brains"], ["comment", "More Of A Comment", "concon", "people"], ["nachos", "The Aisle", "concon", "nerve"], ["quiz", "The Quasar Quiz", "concon", "brains"], ["runway", "The Runway", "concon", "people"],
	["knobs", "The Water", "shower", "hands"], ["spray", "The Hat Stays Dry", "shower", "nerve"], ["bottle", "The Slippery Bottle", "shower", "hands"], ["downwind", "Downwind", "shower", "nerve"],
	["tip", "The Tip", "mlady", "hands"], ["dinner", "Supper", "mlady", "people"],
	["joust", "The Lists", "bigdays", "nerve"], ["soup", "The Soup Run", "bigdays", "hands"], ["death", "Best Death", "bigdays", "people"], ["duel", "The Ring", "bigdays", "nerve"],
	["pit", "The Pit", "bots", "nerve"],
	["box", "The Signal Box", "littletown", "brains"], ["people", "Pete's People", "littletown", "hands"], ["changed", "What's Changed", "littletown", "brains"], ["cat", "A Weather Event", "littletown", "hands"], ["cab", "The 4:15", "littletown", "hands"],
	["walk", "Walking Away", "swapmeet", "nerve"], ["dig", "The Bin", "swapmeet", "hands"],
	["norb", "True, Or Norb?", "quiznight", "brains"], ["near", "Nearest Wins", "quiznight", "brains"], ["look", "The Picture Round", "quiznight", "brains"],
	["derby", "Gravy Hill", "derby", "nerve"],
	["print", "The Flour", "murder", "brains"], ["pulse", "The Machine", "murder", "nerve"],
	["doors", "Walk, Don't Run", "midnight", "nerve"]]
const READ := ["comment", "quiz", "dinner", "tote", "changed", "norb", "near", "look", "print", "pulse"] # not upside down: there are words in these, or it needs a mouse
const TAKES := {"people": ["Charm", "ffb0c8"], "brains": ["Brains", "8ad0f0"], "nerve": ["Nerve", "ff9a7a"], "hands": ["Steady hands", "a8e0a0"]}
const TWISTS := {"": ["", ""], "fast": ["IN A HURRY", "They've got the hall till four."], "dark": ["BAD BULB", "It's been like that since 1994."], "cat": ["CAT", "He lives here. We're the guests."], "over": ["UPSIDE DOWN", "Somebody hung it wrong. It's staying."]}
## The cups: what it's called, how much better everybody's got, how many events have something wrong with them.
const CUPS := [["The Bronze Toaster", -0.09, 1], ["The Silver Ladle", -0.04, 2], ["The Golden Cow", 0.0, 2], ["The Good Trophy", 0.04, 3], ["The One From The High Shelf", 0.08, 4]]
## Who turns up: from which weekend ("" is always), how good at each, and what they say: at the start, when they win one, when he wins one.
const RIVALS := [
	["Some Kid", "", {"people": 0.4, "brains": 0.62, "nerve": 0.72, "hands": 0.6}, "I've got till my mom's done.", "Easy.", "You're really old, though."],
	["Reginald", "", {"people": 0.72, "brains": 0.66, "nerve": 0.36, "hands": 0.55}, "I have never perspired. I don't intend to begin.", "One does what one can.", "Oh, well PLAYED, Norbert."],
	["Regular Steve", "", {"people": 0.38, "brains": 0.7, "nerve": 0.66, "hands": 0.58}, "I HAVE TRAINED FOR THIS IN MY HOUSE.", "I USED ONLY THE TWO ARMS.", "THAT WAS WITHIN THE HUMAN RANGE."],
	["Kiran", "", {"people": 0.62, "brains": 0.56, "nerve": 0.5, "hands": 0.66}, "I drove, so, like, be nice.", "Wait, I won one?", "Dude. DUDE."],
	["Trent", "concon", {"people": 0.8, "brains": 0.62, "nerve": 0.6, "hands": 0.5}, "Norm. We meet again.", "I'll be signing that one.", "I was adjusting my brim."],
	["Sir Brenda", "bigdays", {"people": 0.5, "brains": 0.46, "nerve": 0.86, "hands": 0.58}, "I've brought my own sword. I know there isn't one.", "Next.", "That got me."],
	["Goblin Phil", "bigdays", {"people": 0.52, "brains": 0.82, "nerve": 0.55, "hands": 0.52}, "I've got a spreadsheet for this.", "That's in line with projections.", "I'll be appealing. I'm joking. I might be."],
	["Dolores", "bots", {"people": 0.62, "brains": 0.6, "nerve": 0.62, "hands": 0.84}, "It's only a bit of fun, dear. I'll destroy you.", "Oh! Was that good?", "Aren't you clever. Have a toffee."],
	["Lionel", "littletown", {"people": 0.32, "brains": 0.86, "nerve": 0.4, "hands": 0.76}, "I've read the rules. There weren't any. I've written some.", "Correct.", "I'd like that measured again."],
	["Merle", "swapmeet", {"people": 0.76, "brains": 0.58, "nerve": 0.78, "hands": 0.44}, "I brought a bell.", "ONE FOR MERLE!", "Fair's fair. What do you want for it?"],
	["Agnes", "quiznight", {"people": 0.6, "brains": 0.9, "nerve": 0.46, "hands": 0.4}, "Take your time, dear. I've got all afternoon.", "I remember when that was invented, dear.", "Well DONE. Have a nut."],
	["Mavis", "derby", {"people": 0.66, "brains": 0.56, "nerve": 0.8, "hands": 0.62}, "There's two rules. Go. Stop.", "And I didn't even bring my clipboard.", "Well, look at YOU, twenty four."],
	["Lester", "murder", {"people": 0.84, "brains": 0.42, "nerve": 0.74, "hands": 0.56}, "I only know how to do the first part. Of anything.", "I'm still ALIVE! Nobody told me about this bit!", "I say! ...Sorry. Force of habit."],
	["Cliff", "midnight", {"people": 0.7, "brains": 0.5, "nerve": 0.5, "hands": 0.74}, "Is this the line?", "I only came to stand here.", "Did I tell you about the boat?"],
	["Joyce", "mlady", {"people": 0.78, "brains": 0.6, "nerve": 0.7, "hands": 0.55}, "I've got a cousin who won one of these. She's insufferable.", "Ha! Did you see that?", "Go ON, Norb!"]]
const HATS := [["wk_stack", "All Of Them", "It's every hat. It's EVERY HAT. My neck's never been so proud.", "won"]]
const MEDALS := {"wk_all": ["Good At Everything", "In one afternoon. In front of PEOPLE.", "Win all five of the Everything Cups."], "wk_open": ["Undefeated", "Five in a row. I've had to sit in the VAN.", "Win The Open five times running."]}

var s: Story
var g: Game:
	get: return s.g


func _init(story: Story) -> void: s = story


static func box() -> Dictionary: return Extras.box("weekender")
static func medal(id: String) -> bool: return int(box().get("cups", 0)) >= CUPS.size() if id == "wk_all" else id == "wk_open" and int(box().get("best", 0)) >= 5


## Which weekends he's been on.
static func been() -> Array:
	return ["concon", "shower", "mlady", "bigdays", "bots", "littletown", "swapmeet", "quiznight", "derby", "murder", "midnight"].filter(func(k: String) -> bool:
		if k in ["shower", "mlady"]: return int(G.cases.get(k, 0)) == -1 or Extras.box(k).get("open", false)
		return Extras.box(k).get("open", false) or k == "concon" and ConCon.open())


static func make(id: String, cup: int) -> Mini:
	match id:
		"line", "tote", "comment", "nachos", "quiz", "runway": return ConGames.play(id, {"known": ConCon.known(), "pick": ConCon.box().get("wore", [2, 0, 3, 1]).map(func(q: Variant) -> int: return int(q))})
		"knobs", "spray", "bottle", "downwind": return Shower.play(id)
		"tip", "dinner": return Mlady.play(id)
		"joust", "soup", "death": return BigDays.play(id)
		"duel": return BigDays.play(id, {"i": mini(cup, 4)})
		"pit": return Bots.play(id, {"i": mini(cup, 4)})
		"walk": return SwapGames.Walk.new({"who": SwapMeet.SELLERS.keys().pick_random(), "short": 2})
		"dig": return SwapGames.Dig.new({"find": SwapMeet.ITEMS.keys().pick_random()})
		"norb", "near", "look": return QuizNight.round_(id)
		"derby": return Derby.run(mini(cup, 4), [], {"short": 0.6})
		"print": return MurderGames.Print.new()
		"pulse": return MurderGames.Pulse.new({"who": "Baxter", "words": "I was in the pantry, sir. With the good spoons. I have never BORROWED a spoon."})
		"doors": return MidnightGames.Doors.new()
		"box": return LittleGames.play(id, {"i": mini(cup, 4)})
	return LittleGames.play(id)


func talk(l: Array) -> void: await ConCon.new(s).talk(l)


# ================================================================ the table outside

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or G.special != "" or p.things.has("wk_table") or been().size() < 2: return
	p.put("wk_table", 106.6, 36.0, 0, {"n": int(box().get("cups", 0))}, Places.u("wk_table", "The Everything Cup", "", {"reach": 1.9}))
	p._mark_paths()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "wk_table": return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var gold := Color("e8b840"); var steel := Color("c0c8d0"); var dark := Color("2a2628")
	m.size = v.call(2.4, 1.0, 0.9)
	m.box(v.call(0, 0.8, 0), v.call(2.4, 0.06, 0.9), Color("e8e4dc")).box(v.call(0, 0.55, 0.45), v.call(2.4, 0.46, 0.02), Color("5a3a9a"), 15).say(v.call(0, 0.55, 0.47), Vector3.ZERO, "THE EVERYTHING CUP", 0.2, Color("ffe08a"), "title")
	for x: float in [-1.05, 1.05]: m.bar(v.call(x, 0, 0.3), v.call(x, 0.8, -0.3), 0.04, steel).bar(v.call(x, 0, -0.3), v.call(x, 0.8, 0.3), 0.04, steel)
	for i in 5: # the ones he's won have gone home. There's a ring where they were
		var x := -0.92 + i * 0.46
		if i < int(o.get("n", 0)):
			m.cyl(v.call(x, 0.832, 0), 0.12, 0.12, 0.006, Color("c8c0b0"), 0, 0, 14).box(v.call(x, 0.87, 0.02), v.call(0.26, 0.07, 0.01), Color("fff8d8")).say(v.call(x, 0.87, 0.028), Vector3.ZERO, "NORB", 0.06, dark)
			continue
		m.box(v.call(x, 0.87, 0), v.call(0.2, 0.08, 0.2), dark)
		match i:
			0: m.soft(v.call(x, 1.02, 0), v.call(0.3, 0.2, 0.18), 0.05, Color("b87a3a")).box(v.call(x, 1.13, 0), v.call(0.2, 0.05, 0.05), Color("e8c890"))
			1: m.bar(v.call(x, 0.9, 0), v.call(x, 1.25, 0), 0.03, steel).ball(v.call(x, 1.28, 0.04), v.call(0.1, 0.06, 0.1), steel)
			2: m.box(v.call(x, 1.04, 0), v.call(0.28, 0.14, 0.13), gold).box(v.call(x + 0.17, 1.12, 0), v.call(0.1, 0.1, 0.1), gold).box(v.call(x, 0.94, 0), v.call(0.22, 0.08, 0.1), gold)
			3: m.cyl(v.call(x, 0.91, 0), 0.03, 0.03, 0.14, gold).cyl(v.call(x, 1.04, 0), 0.05, 0.14, 0.22, gold, 0, 0.1, 14)
			4: m.cyl(v.call(x, 0.91, 0), 0.05, 0.03, 0.2, gold).cyl(v.call(x, 1.1, 0), 0.06, 0.18, 0.3, gold, 0, 0.2, 14).ball(v.call(x, 1.46, 0), v.call(0.09, 0.09, 0.09), gold, 0, 0.3)
	return true


static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "wk_stack": return false
	var at := y
	for q: Array in [["26262e", 0.165, 0.13], ["8a5a3a", 0.15, 0.12], ["5a3a9a", 0.14, 0.11], ["3a6a5a", 0.125, 0.1], ["c84a5a", 0.11, 0.09]]:
		m.cyl(Vector3(0, at - 0.012, 0), q[1] * 1.6, q[1] * 1.6, 0.02, Color(q[0]), 0, 0, 18).cyl(Vector3(0, at, 0), q[1], q[1] * 0.85, q[2], Color(q[0]), 0, 0, 16).cyl(Vector3(0, at + 0.005, 0), q[1] * 1.02, q[1] * 1.0, 0.03, Color("e8c040"), 0, 0, 16)
		at += q[2]
	m.cyl(Vector3(0.02, at, 0), 0.05, 0.005, 0.12, Color("ff7a2a"), 0, 0, 10)
	return true


static func verb(id: String) -> String: return "Sign up" if id == "wk_table" else ""


static func use(st: Story, id: String) -> bool:
	if id != "wk_table": return false
	await Weekender.new(st).sign_up()
	return true


func sign_up() -> void:
	var b := box()
	if not b.get("told", false):
		b["told"] = true
		await talk([["Kiran", "So, everybody from all the weekends kept asking when the next one is. So I just, like, did all of them at once."], ["Norb", "ALL of them?"], ["Kiran", "Five events out of a hat. You don't know which until you get there. Neither do I."], ["Norb", "What do I WIN?"], ["Kiran", "There's five cups. My aunt cleaned out her garage."]])
	var n := int(b.get("cups", 0))
	var l := range(mini(n + 1, CUPS.size())).map(func(i: int) -> String: return CUPS[i][0] + ("" if i < n else "  (next)"))
	if n >= CUPS.size(): l.append("The Open. As many as I can in a row")
	var i := await BigDays.new(s).ask(l + ["Not now"])
	if i >= 0 and i < l.size(): await compete(i)


# ================================================================ the afternoon

## Four people he's met. Nobody he hasn't.
static func field() -> Array:
	var l := been()
	var them := RIVALS.filter(func(q: Array) -> bool: return q[1] != "" and q[1] in l)
	var rest := RIVALS.filter(func(q: Array) -> bool: return q[1] == "")
	them.shuffle()
	rest.shuffle()
	return (them.slice(0, 3) + rest).slice(0, 4)


## Five events, no more than two that take the same thing, and something wrong with some of them.
static func draw(wrong: int) -> Array:
	var l := been()
	var all := EVENTS.filter(func(q: Array) -> bool: return q[2] in l)
	all.shuffle()
	var out: Array = []
	for limit: int in [2, 5]:
		for q: Array in all:
			if out.size() < 5 and not out.any(func(r: Dictionary) -> bool: return r.id == q[0]) and out.filter(func(r: Dictionary) -> bool: return r.takes == q[3]).size() < limit: out.append({"id": q[0], "name": q[1], "takes": q[3], "twist": ""})
	var where := range(out.size())
	where.shuffle()
	var kinds := ["fast", "dark", "cat", "over", "fast"]
	kinds.shuffle()
	for i in mini(wrong, out.size()):
		var e: Dictionary = out[where[i]]
		e.twist = "fast" if kinds[i] == "over" and e.id in READ else "dark" if kinds[i] == "cat" and e.id == "changed" else kinds[i]
	return out


## How somebody else does. They have good days.
static func theirs(q: Array, takes: String, more: float) -> float:
	return clampf((float(q[2][takes]) + more + randf_range(-0.13, 0.13)) * ConGames.by(0.88, 1.0), 0.08, 0.96)


func compete(cup: int) -> void:
	var b := box()
	var open := cup >= CUPS.size()
	var run := int(b.get("streak", 0))
	var more: float = 0.02 + minf(run * 0.02, 0.14) if open else CUPS[cup][1]
	var them := field()
	var five := draw(mini(2 + run / 2, 5) if open else CUPS[cup][2])
	await talk([[them[0][0], them[0][3]], [them[1][0], them[1][3]]])
	var mine := int(await g.play(Hat.new({"five": five, "cup": "The Open: %d in a row" % run if open else CUPS[cup][0]})))
	var names: Array = ["Norb"] + them.map(func(q: Array) -> String: return q[0])
	var totals := [0, 0, 0, 0, 0]
	var best := them.map(func(q: Array) -> int: # everybody doubles what they're best at
		var top := 0
		for i in five.size(): if float(q[2][five[i].takes]) > float(q[2][five[top].takes]): top = i
		return top)
	for i in five.size():
		var e: Dictionary = five[i]
		await g.ui.title("EVENT %d OF %d%s" % [i + 1, five.size(), "   DOUBLE POINTS" if i == mine else ""], e.name, 0.1 if g.robot else 1.3)
		var m := make(e.id, 5 if open and run > 4 else cup if not open else 3)
		if e.twist != "": m.add_child(Wrong.new(m, e.twist))
		m.set_meta("once", true) # it's a contest
		var k := clampf(await g.play(m), 0.0, 1.0)
		var got: Array = [roundi(k * 100.0) * (2 if i == mine else 1)]
		for j in them.size(): got.append(roundi(theirs(them[j], e.takes, more) * 100.0) * (2 if best[j] == i else 1))
		for j in 5: totals[j] += int(got[j])
		await g.play(Table.new({"names": names, "got": got, "totals": totals.duplicate(), "event": e.name, "left": five.size() - i - 1}))
		var top := got.find(got.max())
		if i < five.size() - 1 and i % 2 == 0: await talk([[names[top], them[top - 1][4]] if top > 0 else [them[i % 4][0], them[i % 4][5]]])
	var place := totals.filter(func(n: int) -> bool: return n > totals[0]).size() + 1
	if place > 1:
		Sound.play("bad")
		var who: int = totals.find(totals.max())
		if open: b["streak"] = 0
		await talk([[names[who], them[who - 1][4]], ["Norb", ["", "", "Second. That's first with somebody in the WAY.", "Third. There's a STEP for third.", "Fourth. It's an EVEN number. It's a very stable number.", "I came fifth. There were five of us."][place]], ["Kiran", "Same again in ten minutes?"]])
		G.save()
		return
	Sound.play("win")
	Sound.play("cheer")
	G.cred += 2
	Flyer.tell("cup", {})
	if open:
		b["streak"] = run + 1
		b["best"] = maxi(int(b.get("best", 0)), run + 1)
		g.ui.toast("The Open: %d in a row" % (run + 1), "They've all got a bit BETTER. I can hear them practicing." , UI.AMBER)
	elif cup == int(b.get("cups", 0)):
		b["cups"] = cup + 1
		await talk([["Kiran", "And the winner of %s is... oh, it's Norb." % (CUPS[cup][0][0].to_lower() + CUPS[cup][0].substr(1))], ["Norb", ["It's a TOASTER. It's a toaster that's WON something.", "I've always wanted a ladle with my name on it. It says \"SUSAN'S LADLE\". I'll scratch it OFF.", "She's GOLD. She's a gold COW. I don't know where to look.", "It's a real one. It's got HANDLES.", "I can see why it was on the high shelf. It's TERRIFYING."][cup]]])
		if g.place and g.place.things.has("wk_table"):
			g.place.remove("wk_table")
			people(g.place)
		if cup + 1 == CUPS.size():
			if "wk_stack" not in G.owned and not Loot.words("wk_stack").is_empty(): s._new_hat("wk_stack")
			await talk([[them[0][0], "We all put one in."], ["Norb", "It's a HAT. It's got a hat on. That hat's got a hat ON."], ["Norb", "..."], ["Norb", "It'll never fit on the shelf. I'll move the SHELF."]])
		else: g.ui.toast("Cups: %d of %d" % [cup + 1, CUPS.size()], "Next: %s." % CUPS[cup + 1][0], UI.AMBER)
	else: await talk([["Kiran", "You've already got that one, man."], ["Norb", "I've got it TWICE."]])
	G.save()


# ================================================================ what's wrong with it

class Wrong extends Control:
	## Something wrong with a small game, from the outside. It doesn't know.
	var m: Mini
	var how := ""
	var t := 0.0

	func _init(mini_: Mini, how_: String) -> void:
		m = mini_
		how = how_
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		set_anchors_preset(Control.PRESET_FULL_RECT)

	func _process(dt: float) -> void:
		if m._soon > 0.0 or m.ended: return
		t += dt
		if how == "fast" and not m.robot: # a bit more than everybody else gets
			var more := dt * ConGames.by(0.14, 0.24)
			m.t += more
			m.step(more)
		elif how == "over":
			m.pivot_offset = m.size / 2.0
			m.rotation = PI
		queue_redraw()

	func _draw() -> void:
		var a := m.area
		if a.size.x < 10.0: return
		if how == "dark": # it goes, and it comes back
			var k := fmod(t, 3.1)
			var off := 0.94 if k > 2.45 else 0.94 if k > 2.2 and k < 2.28 else 0.18
			draw_rect(Rect2(a.position + Vector2(2, 58), Vector2(876, 420)), Color(0.02, 0.02, 0.04, off))
		elif how == "cat": # he walks across it, about as slowly as he can
			var k := fmod(t, 7.0) / 4.2
			if k < 1.0:
				var x := lerpf(-200.0, 1080.0, k); var c := Color("d88a4a")
				var p := a.position + Vector2(x, 478)
				var clip := func(r: Rect2) -> Rect2: return r.intersection(Rect2(a.position + Vector2(2, 58), Vector2(876, 420)))
				for z: float in [-84.0, -52.0, 40.0, 72.0]: draw_rect(clip.call(Rect2(p + Vector2(z, -58 + sin(t * 7.0 + z) * 5.0), Vector2(20, 60))), c.darkened(0.12))
				draw_rect(clip.call(Rect2(p + Vector2(-96, -128), Vector2(196, 82))), c)
				for i in 5: draw_rect(clip.call(Rect2(p + Vector2(-80 + i * 32, -128), Vector2(11, 40))), c.darkened(0.28))
				draw_rect(clip.call(Rect2(p + Vector2(-112, -250 + sin(t * 3.0) * 8.0), Vector2(20, 142))), c.darkened(0.1))
				draw_rect(clip.call(Rect2(p + Vector2(84, -176), Vector2(74, 66))), c)
				for z: float in [88.0, 134.0]: draw_rect(clip.call(Rect2(p + Vector2(z, -198), Vector2(18, 26))), c)
				for z: float in [108.0, 136.0]: draw_rect(clip.call(Rect2(p + Vector2(z, -152), Vector2(9, 11))), Color("16161a"))


# ================================================================ the pages

class Hat extends Mini:
	## What came out of the hat, and which one to double.
	var at_ := 0

	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(0)

	func card(i: int) -> Rect2: return Rect2(area.position + Vector2(24 + i * 168, 110), Vector2(160, 262))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.3 or (e is InputEventKey and e.echo): return
		if e is InputEventMouseMotion:
			for i in o.five.size(): if card(i).has_point(mouse_at(e)): at_ = i
			return
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % o.five.size()
		elif e.is_action_pressed("g_left"): at_ = posmod(at_ - 1, o.five.size())
		elif pressed(e):
			Sound.play("stamp")
			end(at_, 0.35)
			return
		else: return
		Sound.play("tick", -10.0)
		get_viewport().set_input_as_handled()

	func _draw() -> void:
		frame("OUT OF THE HAT", "Pick one to count DOUBLE, before anybody starts.   %s to choose" % Controls.key("use"))
		draw_string(Kit.bold, area.position + Vector2(400, 40), o.cup, HORIZONTAL_ALIGNMENT_RIGHT, 456, 23, UI.AMBER)
		middle(area.position + Vector2(440, 88), "Five events. They all looked at me when they read out the second one.", 20, UI.DIM)
		for i in o.five.size():
			var e: Dictionary = o.five[i]
			var r := card(i)
			var on: bool = i == at_
			if on: r.position.y -= 12
			var tk: Array = TAKES[e.takes]
			draw_rect(r, Color("f0e8d4")); draw_rect(r, UI.AMBER if on else Color("8a8070"), false, 5 if on else 2)
			draw_rect(Rect2(r.position, Vector2(160, 34)), Color(tk[1])); middle(r.position + Vector2(80, 25), tk[0], 20, Color("20201c"), Kit.bold)
			middle(r.position + Vector2(80, 72), str(i + 1), 30, Color("7a6c54"), Kit.title)
			draw_multiline_string(Kit.bold, r.position + Vector2(10, 108), e.name, HORIZONTAL_ALIGNMENT_CENTER, 140, fit(Kit.bold, e.name, 23, 140, 66), 3, Color("20201c"))
			var w: Array = TWISTS[e.twist]
			if e.twist != "":
				draw_rect(Rect2(r.position + Vector2(8, 172), Vector2(144, 28)), Color("c83a32")); middle(r.position + Vector2(80, 193), w[0], fit(Kit.bold, w[0], 19, 138), Color("fff4e0"), Kit.bold)
				draw_multiline_string(Kit.hand, r.position + Vector2(10, 220), w[1], HORIZONTAL_ALIGNMENT_CENTER, 140, fit(Kit.hand, w[1], 16, 140, 72), 3, Color("5a4a40"))
			if on:
				draw_circle(r.position + Vector2(146, 50), 25, UI.AMBER); middle(r.position + Vector2(146, 59), "x2", 24, Color("20201c"), Kit.title)
		var e: Dictionary = o.five[at_]
		middle(area.position + Vector2(440, 420), "%s, for double. %s" % [e.name, "Something's wrong with it. That could be GOOD." if e.twist != "" else "I'm GOOD at that. I've decided."], 22, UI.TEXT)


class Table extends Mini:
	## Who's got what, so far.
	func _init(opts := {}) -> void:
		super(opts)
		page_only = true

	func auto() -> void: end(1.0)

	func _input(e: InputEvent) -> void:
		if ended or t < 1.0 or (e is InputEventKey and e.echo) or not (pressed(e) or e.is_action_pressed("g_back")): return
		get_viewport().set_input_as_handled()
		end(1.0)

	func _draw() -> void:
		frame("THE SCORES", "%s to go on" % Controls.key("use"))
		draw_string(Kit.bold, area.position + Vector2(300, 40), "After %s%s" % [o.event, "" if o.left == 0 else ", %d to go" % o.left], HORIZONTAL_ALIGNMENT_RIGHT, 556, 22, UI.AMBER)
		var l := range(5)
		l.sort_custom(func(a: int, b: int) -> bool: return o.totals[a] > o.totals[b])
		var k := 1.0 - pow(1.0 - clampf((t - 0.2) / 0.9, 0.0, 1.0), 3.0)
		var top: float = maxf(o.totals[l[0]], 1)
		for i in 5:
			var j: int = l[i]
			var r := Rect2(area.position + Vector2(24, 74 + i * 76), Vector2(832, 66))
			var me := j == 0
			draw_rect(r, Color(0.54, 1.0, 0.78, 0.13) if me else Color(1, 1, 1, 0.04)); draw_rect(r, UI.GREEN if me else UI.LINE, false, 1.5)
			middle(r.position + Vector2(34, 44), str(i + 1), 34, UI.AMBER if i == 0 else UI.DIM, Kit.title)
			text(r.position + Vector2(72, 42), o.names[j], 25, UI.TEXT, Kit.bold)
			var was: float = o.totals[j] - o.got[j]
			var wide := 380.0
			draw_rect(Rect2(r.position + Vector2(250, 22), Vector2(wide * was / top, 24)), UI.GREEN.darkened(0.35) if me else Color("6a6e74"))
			draw_rect(Rect2(r.position + Vector2(250 + wide * was / top, 22), Vector2(wide * o.got[j] / top * k, 24)), UI.GREEN if me else Color("a8acb0"))
			text(r.position + Vector2(650, 43), "+%d" % roundi(o.got[j] * k), 23, UI.AMBER if o.got[j] == o.got.max() else UI.DIM, Kit.bold)
			draw_string(Kit.title, r.position + Vector2(720, 46), str(roundi(was + o.got[j] * k)), HORIZONTAL_ALIGNMENT_RIGHT, 96, 32, UI.TEXT)


# ================================================================ the robot

static func robot(g: Game) -> void:
	for k: String in ["concon", "shower", "mlady", "bigdays", "bots", "littletown", "swapmeet"]: Extras.box(k)["open"] = true
	for q: Array in EVENTS: # every one, with everything wrong with it
		var m := make(q[0], 2)
		m.robot = true
		m.add_child(Wrong.new(m, ["fast", "dark", "cat", "over"][EVENTS.find(q) % 4]))
		g.ui.over.add_child(m)
		await m.over
		m.queue_free()
	for i in 40:
		var five := draw(4)
		if five.size() != 5 or five.filter(func(e: Dictionary) -> bool: return e.twist != "").size() != 4: push_error("ROBOT FAILED: a bad hat")
		if field().size() != 4: push_error("ROBOT FAILED: not enough people")
	await g.go("pudding", "circuit")
	if not g.place.things.has("wk_table"): push_error("ROBOT FAILED: no table")
	var w := Weekender.new(g.story)
	for i in 5: await w.compete(i)
	if int(box().get("cups", 0)) != 5: push_error("ROBOT FAILED: %d cups" % int(box().get("cups", 0)))
	await w.compete(5)
	if int(box().get("streak", 0)) != 1: push_error("ROBOT FAILED: no streak")

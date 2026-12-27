class_name SdHole
extends RefCounted
## As Yesterday. Every morning a crew digs a hole outside the laundromat, and every morning they fill it in again, and the water's off till
## they have. Norb puts on an orange vest to go and ask, and they take him for the boss. Here nobody has to be fooled for long: they'll do
## whatever he says, EXACTLY as he says it, and that's the trouble. SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_hole"): saw, said, k, out (undercover.gd), set {who: 1, at his post}, over (only Irma's left), board (what he wrote)

const SIDE := {"id": "sd_hole", "n": 4.35, "title": "As Yesterday", "sticker": "locked", "ahead": true,
	"lead": "They dig a hole outside the laundromat every morning. By nine they've filled it in. It's the SAME hole.",
	"truth": "It was one drip, and one day's work. It got late, so they filled it in to be safe. Somebody wrote \"AS YESTERDAY\" on the board, and then he retired."}
const KEY := "sdhole"
const FIT := "hv"
const HOLE := "sd_ho_hole"
const IRMA := "Irma"
const BACK := "Man Walking Backwards"
const CUPS := "Man With Two Cups"
const ARM := "Man With His Arm Up"
const FACTS := ["If you hold a clipboard, people tell you things. If you WRITE on it, they stop.", "Nobody's ever thrown a man in a hard hat out of anywhere. They ask him how long it'll take.",
	["@Irma", "Six years without a warm rinse before nine. That's how you get a strong woman."]]

## Where they stand about, where they end up, what he could tell them, which one works, and what comes of the rest.
const CREW := {
	BACK: {"walk": [Vector3(12.6, 0, 8.6), Vector3(12.6, 0, 4.6), Vector3(8.6, 0, 8.4)], "post": Vector3(13.4, 0, 2.6), "turn": 180.0, "ask": "What'll it be, boss?", "a": ["Shut the valve", "Open the valve", "Back up a little"], "right": 1,
		"yes": [[BACK, "Open it! You got it."], ["Norb", "(He's turning it the wrong way.)"], ["Norb", "(It's shut. That's it. That's the way you talk to him.)"]],
		"no": [[[BACK, "Shut it! You got it."], ["Norb", "...That's MORE water."], [BACK, "It always goes the other way on me."], ["Norb", "Put it back how it was."]], [], [[BACK, "Backing up! Backing up. ...Boss, that's the wall."], ["Norb", "How is it?"], [BACK, "It's about as far as I go."]]]},
	CUPS: {"walk": [Vector3(5.4, 0, 8.8), Vector3(9.4, 0, 6.4)], "post": Vector3(7.2, 0, 2.6), "turn": 180.0, "ask": "Morning. I've only got the two hands, and they're both coffee.", "a": ["Put those down", "Dig", "Catch the drip"], "right": 2,
		"yes": [[CUPS, "In a cup?"], ["Norb", "In a cup."], [CUPS, "I've got a cup."], ["Norb", "I know you have."]],
		"no": [[["Norb", "Put those down."], [CUPS, "Down where?"], ["Norb", "On the ground."], [CUPS, "It's a hole. There isn't any ground. There's only sides."]], [["Norb", "Dig."], [CUPS, "With what?"], ["Norb", "With your hands."], [CUPS, "..."], [CUPS, "They've got cups in them."]], []]},
	ARM: {"walk": [Vector3(3.8, 0, 5.6), Vector3(3.8, 0, 8.6)], "post": Vector3(9.6, 0, 3.0), "turn": 200.0, "ask": "Say the word, chief.", "a": ["Hold up the lamp", "Hold up a minute", "Give me a hand"], "right": 0,
		"yes": [[ARM, "Up here? Or higher?"], ["Norb", "There. Don't move."], [ARM, "My mother said I'd get tired of it. I haven't yet."]],
		"no": [[], [["Norb", "Hold up a minute."], [ARM, "Sure thing."], ["Norb", "...What are you doing?"], [ARM, "I'm holding it up. It's got twenty seconds left on it."]], [["Norb", "Give me a hand."], [ARM, "You can have the left one. The right one's busy."]]]}}

const JOB := {"key": KEY, "clock": "UNION BREAK", "side": "sd_hole", "fit": FIT,
	"busy": {
		"sd_ho_wall": ["Inspect the dirt", "I put my hand flat on it, and I said, \"Mm.\" They all wrote that down.", "It's dirt. I ticked it.", "I took a step back from it, and tilted my head. That's another ten minutes on the clock."],
		"sd_ho_cones": ["Move a cone", "I moved it a foot to the left. They all nodded.", "I've moved it back. They nodded again.", "I looked at it for a while, and I DIDN'T move it. That got the biggest nod."]},
	"look": {
		"sd_ho_board": {"verb": "Read the orders", "says": "\"AS YESTERDAY.\" There's one under it. \"AS YESTERDAY.\" There's a whole pad of them. The one at the very bottom says, \"SPIN CYCLE. FIX DRIP. ONE DAY.\"", "note": "The orders all say \"AS YESTERDAY\". The first one says: \"Spin Cycle. Fix drip. One day.\"", "again": "\"AS YESTERDAY.\" It's in the same pen all the way down. The pen gets tired."},
		"sd_ho_joint": {"verb": "Look at the pipe", "says": "There's a joint, and it drips. One drop. Then it thinks about it. Then another one. It's had all this dirt moved for it two thousand times.", "note": "There's a pipe with one loose joint. It drips.", "again": "Drip. ...Drip. It needs a quarter turn. It's needed a quarter turn for SIX YEARS."},
		"sd_ho_cards": {"verb": "Look at the time cards", "says": "Three of them clock in at six and out at nine. There's a fourth card. \"FOREMAN.\" He clocked out one spring, and he never clocked in again.", "note": "There are three men and four time cards. The foreman clocked out six years ago.", "again": "\"FOREMAN.\" Out. That's the last thing it says. I hope he's fishing."}},
	"quiz": [
		{"who": CUPS, "q": "Are you the new foreman?", "a": ["I'm the foreman", "What happened to the old one?", "I'm a passenger"], "right": 0, "yes": [["Norb", "I'm the foreman."], [CUPS, "Oh, good. We saved you a cup."]],
			"no": [[], [["Norb", "What happened to the old one?"], [CUPS, "...Aren't you supposed to tell US?"]], [["Norb", "I'm a passenger."], [CUPS, "In a hole?"]]]},
		{"who": BACK, "q": "How'd we do yesterday, boss?", "a": ["You were late", "Same as today", "Yesterday was Sunday"], "right": 1, "know": "sd_ho_board", "yes": [["Norb", "Same as today."], [BACK, "That's what we're going for!"]],
			"no": [[["Norb", "You were late."], [BACK, "We were six on the dot. ...Did you READ the card?"]], [], [["Norb", "Yesterday was Sunday."], [BACK, "Was it? We dug."]]]},
		{"who": ARM, "q": "That pipe. Is that ours, chief?", "a": ["Never seen it before", "It's the city's", "That's why we're here"], "right": 2, "know": "sd_ho_joint", "yes": [["Norb", "That's why we're here."], [ARM, "Huh. I figured it was in the way."]],
			"no": [[["Norb", "I've never seen it before."], [ARM, "You're leaning on it."]], [["Norb", "It's the city's."], [ARM, "...So are we."]], []]}],
	"out": [[[ARM, "Hey. Chief. What's on the clipboard?"], ["Norb", "...A drawing of a bird."], [ARM, "It's good. But you've got to go."]], [[CUPS, "I don't think he's the foreman."], [BACK, "He came in frontwards. I thought that was funny."]]]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func set_() -> Dictionary: return Undercover.table(JOB, "set")
static func open() -> bool: return G.hour >= 6.0 and G.hour < 9.0
static func dry() -> bool: return open() and not over() and not has("over")
static func can(p: Place) -> bool: return p.key == "pudding" and SdGuard.over() and G.chapter >= 5 and p.things.has(HOLE) and p.get_meta("shops", {}).has("hw")
static func gate(p: Place) -> Vector3: return p.nearest_free(p.things[HOLE].at + Vector3(-1.6, 0, 1.3))
static func known() -> bool: return Undercover.many(JOB) == JOB.look.size()


static func note() -> Dictionary:
	if has("over"): return {"hint": "The drip's fixed, and so is the hole. Irma's at Spin Cycle till 10. She ought to know who called it in.", "at": "@" + IRMA}
	if not Disguise.has(FIT): return {"hint": "They only talk to a vest. The hardware store sells them. That's %s." % Disguise.where(FIT), "at": "dg_hv"}
	if G.place != KEY: return {"hint": "The hole's outside Spin Cycle, the laundromat. They dig it at 6 in the morning, and by 9 it's filled in.", "at": HOLE}
	if not known(): return {"hint": "They think I'm the foreman. So I'd better find out what we're doing. The orders, the time cards, the pipe.", "at": "", "place": KEY}
	if set_().size() < CREW.size(): return {"hint": "One loose joint. I need the water shut off, a light on it, and something under the drip. They'll do whatever I say. They'll do EXACTLY what I say.", "at": "@" + CREW.keys().filter(func(who: String) -> bool: return not set_().has(who))[0], "place": KEY}
	return {"hint": "It's dry, it's lit, and somebody's holding a cup under it. It's time to fix the pipe.", "at": "sd_ho_joint", "place": KEY}


static func got() -> Array:
	var l: Array = ["They dig it at 6, and they've filled it in by 9. Every day. Irma's got no water till they have."]
	return l + Undercover.notes(JOB)


# ================================================================ down the hole, and up in the street

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 18, 13, Color("5a5248"), 0)
	p.sky = false
	p.tint = Color("a89880")
	p.glow = 0.6
	p.tune = "sneaky"
	p.house("ho", 1, 1, 16, 10, {"roof": "none", "c": "7a5c40", "p": 0})
	p.room("ho", "The Hole", 1, 1, 16, 10, Color("7a6046"), 0, Color("8a6a4a"), 0)
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_ho_" + id, name_, "", {"reach": 1.7}.merged(more, true))
	p.put("sd_ho_pipe", 9.0, 1.35, 0, {}, {"free": true})
	p.put("sd_ho_joint", 8.2, 1.36, 0, {}, u.call("joint", "The pipe", {"reach": 1.9}))
	p.put("sd_ho_valve", 13.4, 1.36, 0, {}, u.call("valve", "The valve"))
	p.put("sd_ho_board", 3.4, 1.1, 0, {}, u.call("board", "The day's orders"))
	p.put("sd_ho_cards", 1.06, 4.0, 90, {}, u.call("cards", "The time cards"))
	p.put("sd_ho_wall", 16.0, 6.4, 0, {}, u.call("wall", "A lot of dirt", {"reach": 2.0}))
	p.put("sd_ho_cones", 6.4, 10.0, 0, {}, u.call("cones", "Some cones"))
	p.put("sd_ho_ladder", 2.6, 10.8, 180, {}, u.call("out", "The way up", {"reach": 1.5}))
	for q: Array in [[4.6, 6.8], [12.4, 6.8]]: p.put("tube", q[0], q[1], 0, {"lc": "ffe8c0"}, {"free": true})
	p.spots = {"in": Vector3(2.8, 0, 9.4), "pipe": Vector3(8.4, 0, 3.2)}


static func prop(what: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var cone := func(x: float, z: float) -> void: m.box(v.call(x, 0.03, z), v.call(0.36, 0.06, 0.36), Color("e86a20")).cyl(v.call(x, 0.06, z), 0.14, 0.03, 0.56, Color("f07a28")).cyl(v.call(x, 0.26, z), 0.108, 0.082, 0.13, Color("f8f4e8"))
	match what:
		"sd_ho_hole": # up in the street: open till nine, and then it's a patch of dirt
			m.size = v.call(3.0, 1.0, 1.9)
			if o.get("open", false):
				m.box(v.call(0, 0.02, 0), v.call(2.5, 0.03, 1.5), Color("2a1e16"))
				for x: float in [-1.35, 1.35]: m.box(v.call(x, 0.06, 0), v.call(0.24, 0.14, 1.8), Color("7a5a3e"))
				m.box(v.call(0, 0.06, -0.86), v.call(2.8, 0.14, 0.24), Color("6e5038"))
				for x: float in [-0.95, -0.6]: m.bar(v.call(x, 0.0, 0.6), v.call(x, 1.05, 0.78), 0.03, Color("d8a850"))
				m.bar(v.call(-0.95, 0.5, 0.69), v.call(-0.6, 0.5, 0.69), 0.025, Color("d8a850")).bar(v.call(-0.95, 0.85, 0.75), v.call(-0.6, 0.85, 0.75), 0.025, Color("d8a850"))
				for i in 6: m.ball(v.call(1.0 + 0.16 * (i % 3), 0.16 + 0.1 * (i % 2), -0.9 + 0.12 * i), v.call(0.3, 0.2, 0.26), Color("7a5a3e").darkened(0.05 * (i % 3)))
			else:
				m.box(v.call(0, 0.03, 0), v.call(2.5, 0.05, 1.5), Color("6e5038"))
				for i in 7: m.ball(v.call(-1.0 + 0.33 * i, 0.05, 0.4 * sin(i * 2.1)), v.call(0.2, 0.04, 0.16), Color("7e6046"))
			for x: float in [-1.6, 1.6]: cone.call(x, 0.95)
			m.bar(v.call(-1.2, 0, -1.0), v.call(-1.2, 1.0, -1.0), 0.03, Color("8a8a90")).bar(v.call(1.2, 0, -1.0), v.call(1.2, 1.0, -1.0), 0.03, Color("8a8a90"))
			for i in 8: m.box(v.call(-1.12 + i * 0.32, 0.86, -1.0), v.call(0.32, 0.22, 0.04), Color("f07a28") if i % 2 == 0 else Color("f8f4e8"))
		"sd_ho_pipe":
			for x: float in [-7.0, -3.4, 0.0, 3.6, 7.0]: m.box(v.call(x, 0.42, 0), v.call(0.16, 0.84, 0.3), Color("6a4a30"))
			m.at(v.call(6.95, 1.0, 0), v.call(0, 0, 90)).cyl(Vector3.ZERO, 0.17, 0.17, 14.9, Color("6a8088"), 0, 0.15, 14).at()
			for x: float in [-5.4, 2.4, 6.2]: m.at(v.call(x + 0.08, 1.0, 0), v.call(0, 0, 90)).cyl(Vector3.ZERO, 0.22, 0.22, 0.16, Color("546870"), 0, 0.15, 14).at()
		"sd_ho_joint":
			m.at(v.call(0.15, 1.0, 0), v.call(0, 0, 90)).cyl(Vector3.ZERO, 0.25, 0.25, 0.3, Color("a8604a"), 0, 0.2, 8).at()
			m.ball(v.call(0, 0.71, 0.04), v.call(0.035, 0.06, 0.035), Color("a8dcf0"), 0, 0.5).cyl(v.call(0, 0.012, 0.1), 0.42, 0.42, 0.02, Color("4a5a60"), 0, 0.4, 16)
		"sd_ho_valve":
			m.cyl(v.call(0, 1.15, 0.05), 0.05, 0.05, 0.36, Color("546870"))
			m.at(v.call(0, 1.5, 0.12), v.call(70, 0, 0)).cyl(Vector3.ZERO, 0.3, 0.3, 0.05, Color("c83a2a"), 0, 0.1, 18).cyl(v.call(0, 0.01, 0), 0.2, 0.2, 0.05, Color("8a2418"), 0, 0.1, 18).at()
			m.box(v.call(0, 2.0, -0.28), v.call(0.9, 0.3, 0.03), Color("f4e8b0")).box(v.call(-0.22, 2.0, -0.26), v.call(0.28, 0.06, 0.01), Color("3a3a3a")).box(v.call(0.22, 2.0, -0.26), v.call(0.28, 0.06, 0.01), Color("c83a2a"))
		"sd_ho_board":
			m.box(v.call(0, 1.5, 0.02), v.call(1.2, 1.0, 0.05), Color("8a6a44"))
			for i in 5: m.box(v.call(0.02 * i - 0.04, 1.48 - 0.01 * i, 0.055 + i * 0.012), v.call(0.72, 0.74, 0.01), Color("f4f0e0").darkened(0.03 * (4 - i)))
			for i in 2: m.box(v.call(0.04, 1.56 - i * 0.2, 0.112), v.call([0.24, 0.54][i], 0.09, 0.004), Color("2a2a3a"))
		"sd_ho_cards":
			m.box(v.call(0.4, 1.5, 0.05), v.call(0.44, 0.6, 0.16), Color("7a8088")).box(v.call(0.4, 1.6, 0.14), v.call(0.26, 0.22, 0.02), Color("f0ece0"))
			m.box(v.call(-0.3, 1.5, 0.03), v.call(0.72, 0.6, 0.05), Color("6a4a30"))
			for i in 4: m.box(v.call(-0.54 + i * 0.16, 1.54, 0.07), v.call(0.13, 0.34, 0.01), Color("f4e8c0") if i < 3 else Color("c8b890"))
		"sd_ho_wall":
			m.size = v.call(1.6, 1.2, 2.6)
			for i in 9: m.ball(v.call(0.2 - 0.3 * (i % 3), 0.28 + 0.3 * (i / 3), -0.9 + 0.8 * (i % 3) - 0.1 * (i / 3)), v.call(0.75 - 0.12 * (i / 3), 0.42, 0.7 - 0.1 * (i / 3)), Color("6e5038").lightened(0.04 * (i % 4)))
			m.bar(v.call(-0.7, 0.2, 0.5), v.call(-0.3, 1.7, 0.4), 0.03, Color("c89a5a")).box(v.call(-0.74, 0.2, 0.5), v.call(0.05, 0.36, 0.26), Color("8a8e96"), 0, 0.2)
		"sd_ho_cones":
			m.size = v.call(1.4, 0.7, 0.5)
			for x: float in [-0.5, 0.0, 0.5]: cone.call(x, 0.08 * absf(x))
		"sd_ho_ladder":
			for x: float in [-0.3, 0.3]: m.bar(v.call(x, 0, 0.35), v.call(x, 2.9, 0.02), 0.04, Color("d8a850"))
			for i in 8: m.bar(v.call(-0.3, 0.3 + i * 0.33, 0.315 - i * 0.037), v.call(0.3, 0.3 + i * 0.33, 0.315 - i * 0.037), 0.03, Color("e0b868"))
		"sd_ho_glow": m.cyl(v.call(0, 2.16, 0), 0.12, 0.09, 0.2, Color("e8b040")).ball(v.call(0, 2.1, 0), v.call(0.09, 0.09, 0.09), Color("fff4c0"), 0, 1.2)
		_: return false
	return true


## The hole in the street's one thing or the other, by the clock.
static func _dig(p: Place) -> void:
	if not p.get_meta("shops", {}).has("la"): return
	var now := open() and not over() and not has("over")
	if over() or has("over"):
		if p.things.has(HOLE): p.remove(HOLE)
		return
	if p.things.has(HOLE):
		if p.things[HOLE].node.get_meta("open", false) == now: return
		p.remove(HOLE)
	var c: Vector2i = p.get_meta("shops").la
	var n := p.put("sd_ho_hole", c.x + 8.6, c.y + 9.8, 0, {"open": now}, {"id": HOLE, "name": "The hole" if now else "A patch of dirt", "look": "", "reach": 2.1})
	n.set_meta("open", now)


static func people(p: Place) -> void:
	if p.key == "pudding": _dig(p)
	if p.key != KEY or Game.me == null or has("over") or not open(): return
	for who: String in CREW:
		if set_().has(who):
			if not p.folk.has(who): p.person(who, CREW[who].post.x, CREW[who].post.z, CREW[who].turn, "stand", who)
			_posted(p, who)
		else: Game.me.guard(who, who, CREW[who].walk, {"speed": 0.8, "reach": 4.2})
		var l := Cast.look(who).duplicate()
		l.erase("coat")
		p.folk[who].wear(l.merged({"hat": "hardhat", "hat_c": "f0c040", "vest": "f07a28", "strips": "f0f0d8"}, true))


static func tick(g: Game, _dt: float) -> void:
	if g.place != null and g.place.key == "pudding" and g.place.things.has(HOLE) and g.place.things[HOLE].node.get_meta("open", false) != open(): _dig(g.place)


static func wants(id: String) -> bool:
	if id == "@" + IRMA: return G.place == "pudding" and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("over"))
	if G.place != KEY or not Sides.on(SIDE.id) or has("over") or not known(): return false
	return id == "sd_ho_joint" and set_().size() == CREW.size() or CREW.has(id.trim_prefix("@")) and not set_().has(id.trim_prefix("@"))


static func verb(id: String) -> String:
	match id:
		HOLE: return "Climb down" if Sides.on(SIDE.id) and open() and Disguise.has(FIT) else "Look at it"
		"sd_ho_out": return "Climb out"
		"sd_ho_valve": return "Look at the valve"
		"sd_ho_joint": if set_().size() == CREW.size(): return "Fix the pipe"
	return Undercover.verb(id) if id.begins_with("sd_ho_") else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + IRMA and Sides.at(SIDE.id) == Sides.WAITING and g.place.key == "pudding":
		await _begin(s)
		return true
	if not id.begins_with("sd_ho_"): return false
	match id:
		HOLE: await _climb(g)
		"sd_ho_out": await Undercover.leave(g, JOB)
		"sd_ho_valve": g.bark("It's shut. He opened it. I don't want to know how." if set_().has(BACK) else "One way's OPEN, and one way's shut. It's rusted solid. It'd take somebody who does this every day.")
		"sd_ho_joint":
			if set_().size() == CREW.size(): await _fix(s)
			elif known(): g.bark("I can't fix it like this. " + " ".join([[BACK, "The water's on."], [ARM, "I can't see it."], [CUPS, "It's dripping on my sandals."]].filter(func(q: Array) -> bool: return not set_().has(q[0])).map(func(q: Array) -> String: return q[1])))
			else: return await Undercover.use(s, id)
		_: return await Undercover.use(s, id)
	return true


static func _climb(g: Game) -> void:
	if not Sides.on(SIDE.id):
		g.bark("It's a hole. There's three men in it. None of them's looking for anything." if open() else "Somebody's dug here. It's the kind of dirt that's used to it.")
		return
	if not Disguise.has(FIT):
		g.bark("\"HARD HAT AREA.\" I've only got a soft one." if open() else "It's all filled in. They were here at 6 this morning. They'll be here at 6 tomorrow.")
		return
	if not open() and not await Undercover.till(g, 6.0, "It's all filled in. They'll be back at 6 in the morning, to dig it up."): return
	var new := not has("met")
	if not await Undercover.enter(g, JOB, "in", 180.0) or not new or G.place != KEY: return
	sub()["met"] = 1
	g.lock()
	await g.talk([[ARM, "Foreman on site!"], ["Norb", "Where?"], [CUPS, "..."], ["Norb", "...HERE. Yes. Good morning."]])
	g.loose()


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key == "pudding":
		if id == "@" + IRMA and Sides.on(SIDE.id) and has("over"):
			await _report(s)
			return true
		if id == "sh_washers" and Sides.on(SIDE.id) and dry():
			g.bark(Fresh.of(["They've all stopped, halfway. There's a shirt in there with soap on one sleeve.", "No water. It's just clothes, sitting in a window."]))
			return true
		return false
	if g.place.key != KEY or not id.begins_with("@") or not CREW.has(id.trim_prefix("@")): return false
	await _order(g, id.trim_prefix("@"))
	return true


# ================================================================ the foreman

static func _order(g: Game, who: String) -> void:
	var q: Dictionary = CREW[who]
	var p: Person = g.place.folk[who]
	if set_().has(who):
		g.bark({BACK: "It's open! Just like you said.", CUPS: "It's nearly half full. I've never had a full one.", ARM: "Still up, chief."}[who], p)
		return
	g.face(p, g.norb)
	if not known():
		g.bark(Fresh.of({BACK: ["What's the word, boss? Same again?", "As yesterday, boss?"], CUPS: ["Is it as yesterday? I liked yesterday.", "It's on the board, if you need it."], ARM: ["Ready when you are, chief.", "Just say the word. It's two words, usually."]}[who]), p)
		return
	g.lock()
	g.face(g.norb, p)
	await g.say(who, q.ask)
	var k := await g.ask(q.a)
	g.hush()
	Disguise.busy()
	if k != q.right:
		Sound.play("splash" if who == BACK and k == 0 else "bonk", -8.0)
		await g.talk(q.no[k])
		g.loose()
		return
	for o: Dictionary in g.guards.filter(func(o: Dictionary) -> bool: return o.who == who):
		o.cone.hide()
		g.guards.erase(o)
	if who != BACK: await g.say("Norb", q.a[k] + ".")
	await g.walk(p, g.place.nearest_free(q.post), 2.4)
	p.pose = "stand"
	p.turn(deg_to_rad(q.turn), true)
	set_()[who] = 1
	_posted(g.place, who)
	Sound.play({BACK: "squeak", CUPS: "pop", ARM: "tick"}[who], -6.0)
	await g.talk(q.yes)
	g.loose()
	G.save()


static func _posted(p: Place, who: String) -> void:
	p.folk[who].pose = {BACK: "hold", CUPS: "hold", ARM: "point"}[who]
	if who == ARM and not p.has_meta("lamp"):
		p.set_meta("lamp", true)
		p.put("sd_ho_glow", 9.3, 2.5, 0, {}, {"free": true})
		p.put("bulb", 8.6, 2.6, 0, {}, {"free": true})


static func _fix(s: Story) -> void:
	var g := s.g
	g.lock()
	g.norb.position = g.place.nearest_free(g.place.spots.pipe)
	g.norb.turn(PI, true)
	g.norb.pose = "hold"
	g.cam(Vector3(9.0, 0.8, 2.6), 6.5)
	await g.talk([["Norb", "All right. It's a quarter turn. Which way's tight?"], [BACK, "Left, boss. It's always left."]])
	while true:
		var k := await g.ask(["Left", "Right"])
		g.hush()
		Sound.play("squeak", -4.0, 0.8)
		await g.wait(0.6)
		if k == 1: break
		Sound.play("splash", -6.0)
		await g.talk([["Norb", "...That's looser."], [CUPS, "I'm going to need my other cup."]])
	await g.talk([["Norb", "Right. He said left, so it's right."], [BACK, "That's what I said!"], ["Norb", "..."], [CUPS, "It's stopped."], [ARM, "What's stopped?"], [CUPS, "The noise. There used to be a noise."], ["Norb", "Now I need the water back on."]])
	while true:
		var k := await g.ask(["Open the valve", "Shut the valve"])
		g.hush()
		if k == 1: break
		await g.talk([[BACK, "It's open, boss. I opened it before. You SAW me."]])
	Sound.play("squeak", -6.0)
	await g.wait(0.6)
	Sound.play("wash", -8.0)
	g.norb.pose = "stand"
	await g.talk([[BACK, "Shut! ...Boss, why's it running?"], ["Norb", "You did it perfectly."], [CUPS, "Is that it, then? Is that the drip?"], ["Norb", "That's the drip. You can go home."], [ARM, "..."], [ARM, "Chief, what do we do tomorrow?"]])
	await g.talk([[CUPS, "We only do what's on the board."], [ARM, "The old foreman wrote it. Day one, we dug. It got late, so we filled her in, so nobody'd fall. He wrote \"AS YESTERDAY\". Then it was his last day."], [BACK, "We had a cake. We'd have liked to have it down here."],
		["Norb", "So it's got to say something."]])
	g.norb.position = g.place.nearest_free(Vector3(3.4, 0, 2.6))
	g.norb.turn(PI, true)
	g.cam(Vector3(4.4, 1.0, 2.6), 5.5)
	var k := await g.ask(["DAY OFF", "THE POTHOLE ON BUTTER STREET"])
	g.hush()
	sub()["board"] = k
	Sound.play("paper", -4.0)
	await g.wait(0.5)
	await g.talk([[[CUPS, "\"DAY OFF.\" ...What about the day after?"], ["Norb", "..."], [ARM, "\"As yesterday,\" chief?"], ["Norb", "As yesterday."], [BACK, "That's the best foreman we ever had."]],
		[[ARM, "\"THE POTHOLE ON BUTTER STREET.\" That one's half done!"], [CUPS, "We could skip right to the filling in."], ["Norb", "And then the next one. There's a list. I've been keeping it for years."], [BACK, "I knew he was a real one."]]][k])
	sub()["over"] = 1
	g.loose()
	Sides.found(g, SIDE.id, "One drip, a quarter turn, and nobody to say \"stop\". Irma's got water. She ought to hear why she didn't.")
	g.cam_back()
	await Undercover.leave(g, JOB)


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[IRMA, "You look like a man who gets up early, honey."], ["Norb", "I haven't been to bed."], [IRMA, "There's a hole out front. Three fellas dig it at six in the morning, and they shut my water off. By nine they've filled it in, and they go home."], ["Norb", "What's it for?"],
		[IRMA, "That's what I'd like to know. Six YEARS of it. Before work is when folks want to wash a shirt. They come in, they look at my machines, and they go to work in the shirt."], ["Norb", "Did you ask them?"],
		[IRMA, "They said, \"As yesterday, ma'am.\" So I called the city. The city says it hasn't got a hole."], ["Norb", "They'd talk to one of their own."], [IRMA, "They'd talk to a vest. The hardware store's got one on a hook."], ["Norb", "..."], ["Norb", "I'll need a clipboard."]])
	g.loose()
	Sides.begin(g, SIDE.id)


static func _report(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[IRMA, "It's seven in the morning, and I've got nine machines going. What did you DO?" if G.hour < 9.0 else "They've packed up the cones. They waved. What did you DO?"], ["Norb", "There was a drip. It took a quarter turn."], [IRMA, "All that digging was for a drip?"],
		["Norb", "Somebody called it in, six years ago. The first order's still down there. \"Spin Cycle. Fix drip. One day.\""], [IRMA, "..."], [IRMA, "Well, I did call about a drip, once."], ["Norb", "What did they say?"], [IRMA, "They said somebody'd be right out."],
		["Norb", "..."], ["Norb", "They were very prompt."], [IRMA, "Here. It's in quarters. Don't stand near a magnet, honey."]])
	Purse.earn(g, 20, "Eighty quarters. He clinks.")
	g.loose()
	Sides.finish(g, SIDE.id)


# ================================================================ a test

static func shots() -> Array: return [[KEY, Vector3(8, 0, 7.4), {}, 7.0], ["pudding", Vector3(193.6, 0, 176.6), {}, 8.0], ["pudding", Vector3(193.6, 0, 176.6), {}, 12.0], [KEY, "pipe", {"set": {BACK: 1, CUPS: 1, ARM: 1}}, 7.0]]


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the hole, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("disguise")
	Sides.put(SdGuard.SIDE.id, Sides.DONE)
	G.chapter = maxi(G.chapter, 5)
	Disguise.give(g, "gu", true)
	g.set_hour(8.0, true)
	await g.go("pudding", "sh_la_in")
	await g.wait(0.5)
	if not can(g.place): return bad.call("it can't happen")
	if not g.place.things[HOLE].node.get_meta("open"): bad.call("it isn't dug at 8")
	Sides.put(SIDE.id, Sides.WAITING)
	await use(s, "@" + IRMA)
	if not Sides.on(SIDE.id): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	await s.use(HOLE)
	if G.place == KEY: bad.call("he got in as himself")
	if not g.place.things.has("dg_hv"): return bad.call("there's no vest for sale")
	Purse.earn(g, 100, "a test")
	s.right = 0
	await s.use("dg_hv")
	if not Disguise.has(FIT): return bad.call("he can't buy it")
	g.set_hour(15.0, true)
	tick(g, 0.1)
	if g.place.things[HOLE].node.get_meta("open"): bad.call("it isn't filled in at 3")
	await s.use(HOLE)
	if G.place != KEY or not open(): return bad.call("he can't get in, at %.1f" % G.hour)
	for t: String in Undercover.amiss(g, JOB): bad.call(t)
	if g.guards.size() != 3: bad.call("there aren't three of them")
	await s.use("@" + CUPS)
	if set_().size() > 0: bad.call("he's giving orders before he knows what they're for")
	for id: String in JOB.busy.keys() + JOB.look.keys(): await s.use(id)
	for i in JOB.quiz.size():
		s.right = JOB.quiz[i].right
		if not await Undercover.quiz(g, JOB, i): bad.call("question %d" % i)
	for who: String in CREW:
		for k in 3:
			if k == CREW[who].right: continue
			s.right = k
			await s.use("@" + who)
			if set_().has(who): bad.call("%s does it whatever he says" % who)
		if note().hint == "": bad.call("no hint")
		s.right = CREW[who].right
		await s.use("@" + who)
		if not set_().has(who): bad.call("%s won't do it" % who)
		await s.use("sd_ho_valve")
	s.right = 1
	await s.use("sd_ho_joint")
	if not has("over") or G.place != "pudding": return bad.call("it doesn't end")
	if g.place.things.has(HOLE): bad.call("the hole's still there")
	await s.use("@" + IRMA)
	if not over() or g.busy != 0: bad.call("it isn't over")
	Disguise.put_on(g, "")
	G.follow = ""
	print("ROBOT as yesterday")

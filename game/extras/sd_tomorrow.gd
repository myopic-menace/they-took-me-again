class_name SdTomorrow
extends RefCounted
## Tomorrow's Paper. A bundle of tomorrow's Pudding Post, a day early, and it says what he's about to do. He sets out to stop it coming true, and every time
## he does, that's what makes it. Nobody's seen the future: Merritt Crane's asked everybody what they always do. She's leaving, and she's written the next two
## weeks before she goes. So he prints one of his own, about her. SPOILERS: docs/spoilers/rival-SPOILERS.md
##
## There's no clock on this one, and nobody behind him. That's the first clue.
## Sides.sub("sd_tomorrow"): cop, ida, dot, kiran (he's tried to stop that one), read (all fourteen), made (his own front page), k (what she's said since).

const SIDE := {"id": "sd_tomorrow", "n": 7.45, "title": "Tomorrow's Paper", "sticker": "paper", "long": true,
	"lead": "It's TOMORROW'S paper, and it's got today in it. It says what everybody's going to do. It knew I'd open it.",
	"truth": "Merritt Crane asked everybody what they always do, and wrote it down two weeks ahead. She was off to Toledo. I printed a different one."}
const CRANE := {"win": ["COLUMMNIST MISSES BUS", "by N. Plunkett, guest", "Merritt Crane didn't go to Toledo. She found a mistake on a board. A man gave her a newspaper, and she argued with it. \"Toledo will keep,\" she said. The writer of this column would like it known that he called it."]}
const HERE := "Merritt, with a suitcase"
const AFTER := "Merritt, with a pencil"
const AT := Vector3(94.4, 0, 36.0) # by the newspaper box
const FACTS := ["They write tomorrow's paper today. Everybody KNOWS that, and nobody's ever asked how.", "You do most things in the same order every day. If you put your left sock on second tomorrow, somebody's got to start over."]
const ENOUGH := 28 # cases closed

const FOUR := {
	"cop": {"who": "Sheriff Buckley", "hint": "\"SHERIFF SPILLS COFFEE.\" His office is on Maple Street, by the town square.", "line": "SHERIFF SPILLS COFFEE",
		"found": "\"SHERIFF SPILLS COFFEE.\" He did. It was because I told him not to. Some lady had already asked him about his shirts.",
		"talk": [["Norb", "PUT THE COFFEE DOWN!"], [null, "thud"], ["Sheriff Buckley", "GAH! Norbert!"], ["Norb", "..."], ["Norb", "It said you'd spill it."], ["Sheriff Buckley", "Well, I have now."], ["Norb", "I was trying to STOP it!"], ["Sheriff Buckley", "I spill it every morning, son. I keep a second shirt in the drawer."],
			["Sheriff Buckley", "You're the second one to take an interest. There was a lady in here who wanted to know which drawer."]]},
	"ida": {"who": "Mrs. Hendershot", "hint": "\"SUSPICIOUS MAN LOGGED AGAIN.\" That's Mrs. Hendershot's log. She's right next door to us, on Maple Street.", "line": "SUSPICIOUS MAN LOGGED AGAIN",
		"found": "\"SUSPICIOUS MAN LOGGED AGAIN.\" I stood there NORMALLY, and it took up a page. She'd lent two weeks of her log to a young woman, who fixed the commas.",
		"talk": [["Norb", "Hello, Mrs. Hendershot. I'm just standing here. Normally."], ["Mrs. Hendershot", "\"Says he's standing normally.\""], ["Norb", "DON'T write that down!"], ["Mrs. Hendershot", "\"Doesn't want it written down.\""], ["Norb", "I'm LEAVING!"], ["Mrs. Hendershot", "\"Leaves.\" That's a full page, dear. You're very good value."],
			["Norb", "It KNEW you'd do that."], ["Mrs. Hendershot", "I do it every day, dear. I lent two weeks of it to a nice young woman. She brought it back with the commas fixed."]]},
	"dot": {"who": "Dot", "hint": "\"MAN SWEARS OFF TENDERS. LASTS NINE MINUTES.\" We'll SEE about that. The Gulp 'n' Go, on Gravy Boulevard.", "line": "MAN SWEARS OFF TENDERS. LASTS NINE MINUTES.",
		"found": "\"MAN SWEARS OFF TENDERS. LASTS NINE MINUTES.\" It was nine seconds. Dot says the lady must've rounded up.",
		"talk": [["Norb", "I'm off tenders."], ["Dot", "Okay."], ["Norb", "For good."], ["Dot", "Okay."], ["Norb", "..."], ["Norb", "What's that smell?"], ["Dot", "Fresh ones."], [null, "munch"], ["Norb", "Mmf. How long wash that?"], ["Dot", "Nine seconds."], ["Norb", "It said nine MINUTES!"], ["Dot", "She rounded up."], ["Norb", "WHO did?"], ["Dot", "Some lady. Asked what you get."]]},
	"kiran": {"who": "Kiran", "hint": "\"CIRCUIT BARN OPENS LATE.\" If I can get Kiran there on time, the whole thing falls apart. It's Kiran's shop, east of the town square.", "line": "CIRCUIT BARN OPENS LATE",
		"found": "\"CIRCUIT BARN OPENS LATE.\" It didn't. Kiran bought an alarm clock. So it can be wrong. And if it can be wrong, somebody wrote it.",
		"talk": [["Norb", "Kiran! You've got to open on TIME!"], ["Kiran", "I did, man."], ["Norb", "..."], ["Norb", "You're late. It's in the paper."], ["Kiran", "Yeah, this lady asked me when I open. I said, \"Late.\" And she just wrote it down, dude. She didn't even look up."], ["Norb", "And?"], ["Kiran", "And it kind of hurt. So I bought an alarm clock."],
			["Norb", "You CHANGED it. It was printed, and you changed it."], ["Kiran", "It's really loud, man. I hate it."]]}}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func many() -> int: return FOUR.keys().filter(func(k: String) -> bool: return has(k)).size()
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func station(p: Place) -> Vector3: return p.things.cv_bus_door8.at + Vector3(-7.5, 0, 2.2)


static func can(p: Place) -> bool:
	if p.key != "pudding" or (Cases.closed() < ENOUGH or Sides.at("sd_bells") != Sides.DONE) and Sides.at(SIDE.id) == Sides.NONE: return false
	return p.things.has("cv_bus_door8")


static func note() -> Dictionary:
	if has("made"): return {"hint": "She's at the bus station, on Custard Street, next to Golden Hours. I've got to get there before her bus does. I've got it in writing.", "at": "@" + HERE}
	if many() == 4: return {"hint": "A lady who asks questions, and fixes commas. And nobody's been following me all day. I need to read the REST of that bundle. It's by the newspaper box, on Maple Street.", "at": "sd_to_bundle"}
	var l := FOUR.keys().filter(func(k: String) -> bool: return not has(k))
	var more: String = "" if l.size() == 1 else " And there's %d more after that." % (l.size() - 1)
	return {"hint": FOUR[l[0]].hint + more, "at": "@" + FOUR[l[0]].who}


static func got() -> Array:
	var l: Array = ["Tomorrow's paper. It says a man opens the bundle and looks over his shoulder. I looked over the OTHER one, and it had that too."]
	for k: String in FOUR: if has(k): l.append(FOUR[k].found)
	if has("read"): l.append("There's fourteen of them. They all say \"Solved by N. Plunkett.\" And the last one says she's going to Toledo.")
	if has("made"): l.append("One front page, by N. Plunkett. It hasn't happened yet.")
	if over(): l.append("She missed the bus. It was in the paper.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	p.remove("sd_to_bundle")
	if not over(): p.put("sd_to_bundle", AT.x, AT.z, 0, {"n": 0 if Sides.at(SIDE.id) == Sides.WAITING else 1}, {"id": "sd_to_bundle", "name": "A bundle of newspapers", "reach": 1.5})
	if Sides.on(SIDE.id) and has("made") and not p.folk.has(HERE):
		var s := station(p)
		Crane.stand(p, s, 0, HERE)
		p.put("sd_to_case", s.x - 0.8, s.z + 0.5, 0, {}, {"id": "sd_to_case", "name": "A suitcase", "reach": 1.2, "look": "It's got a label on it. \"TOLEDO.\" It's in pencil, so she can fix it."})
		p.put("sd_to_board", s.x - 0.4, s.z - 1.5, 0, {}, {"id": "sd_to_board", "name": "The timetable", "reach": 1.2, "look": "\"ROUTE 9. LEAVES FROM: NOT HERE.\" It's the only true thing at a bus station."})
	if over() and not p.folk.has(HERE): Crane.stand(p, AT + Vector3(0.6, 0, 0.4), 20, AFTER)


static func verb(id: String) -> String: return "Read tomorrow's paper" if id == "sd_to_bundle" else ""


static func wants(id: String) -> bool:
	if id == "sd_to_bundle": return Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and many() == 4 and not has("made")
	if not Sides.on(SIDE.id): return false
	if has("made"): return id == "@" + HERE
	return FOUR.keys().any(func(k: String) -> bool: return not has(k) and id == "@" + FOUR[k].who)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sd_to_bundle":
			if Sides.at(SIDE.id) == Sides.WAITING: await _bundle(g)
			elif many() == 4 and not has("made"): await _rest(g)
			elif has("made"): g.bark("I've read them all. I liked mine.")
			else: g.bark("\"MAN READS IT AGAIN. NOTHING'S CHANGED.\" ...I'm not reading that.")
		"@" + HERE: await _station(g)
		"@" + AFTER:
			var k := int(sub().get("k", 0))
			sub()["k"] = k + 1
			await g.talk([[["Norb", "What's tomorrow?"], [Crane.WHO, "I don't know. I thought I'd wait and see. It's horrible."]],
				[[Crane.WHO, "Your page is up on the wall at the Post, Mr. Plunkett."], ["Norb", "In a frame?"], [Crane.WHO, "In the corrections."]],
				[["Norb", "How's your two weeks off?"], [Crane.WHO, "A man on Butter Street has lost a rake. I give it an hour."], ["Norb", "It's behind the shed."], [Crane.WHO, "Don't TELL me."]]][k % 3])
		_: return false
	return true


static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id) or has("made"): return false
	for k: String in FOUR:
		if id != "@" + FOUR[k].who or has(k): continue
		var g := s.g
		g.lock()
		await Crane.scene(g, FOUR[k].talk)
		sub()[k] = true
		if k == "kiran": await g.talk([["Norb", "Then it can be wrong. And if it can be wrong, somebody WROTE it."]])
		if many() == 4: await g.talk([["Norb", "Some lady. She asks what everybody ALWAYS does. She can't leave a comma alone."], ["Norb", "And I've been walking around all day, and there's been nobody behind me."], ["Norb", "That's not the future. That's MERRITT CRANE."]])
		g.loose()
		Sides.found(g, SIDE.id, FOUR[k].found)
		return true
	return false


# ================================================================ the bundle

static func _bundle(g: Game) -> void:
	g.lock()
	g.cam(AT + Vector3(0, 0.6, 0), 5.0)
	await g.talk([["Norb", "\"DO NOT OPEN TILL TOMORROW.\" So it's got something to hide."]])
	Sound.play("paper")
	g.norb.act = "read"
	await g.talk([["Norb", "\"MAN OPENS BUNDLE. Was told not to.\""], ["Norb", "..."], ["Norb", "That's me. That's now."]])
	g.norb.turn(g.norb.rotation.y + 1.9)
	await g.wait(0.6)
	await g.talk([["Norb", "\"He looks over his shoulder.\""]])
	g.norb.turn(g.norb.rotation.y - 3.4)
	await g.wait(0.6)
	await g.talk([["Norb", "HA! I looked over the other one!"], ["Norb", "\"Both of them.\""]])
	g.norb.turn(0.0)
	await g.talk([["Norb", "It's TOMORROW'S paper. So it's got today in it. And today hasn't happened yet."],
		["Norb", "\"SHERIFF SPILLS COFFEE.\" \"SUSPICIOUS MAN LOGGED AGAIN.\" \"MAN SWEARS OFF TENDERS. LASTS NINE MINUTES.\" \"CIRCUIT BARN OPENS LATE.\""],
		["Norb", "And somebody's gone over it with a pencil, and fixed a comma. The future's got a very good editor."], ["Norb", "If I can stop just ONE of these, it can't be true. I'll tell them all. I'll run."]])
	g.norb.act = ""
	g.cam_back()
	g.loose()
	Sides.begin(g, SIDE.id)
	people(g.place)


static func _rest(g: Game) -> void:
	g.lock()
	if not has("read"):
		g.cam(AT + Vector3(0, 0.6, 0), 5.0)
		Sound.play("paper")
		g.norb.act = "read"
		await g.talk([["Norb", "There's one for every day. There's FOURTEEN of them."], ["Norb", "\"RAKE FOUND BEHIND SHED. Solved by N. Plunkett.\" I haven't even heard about a rake."],
			["Norb", "\"BOWLING SHOES RETURNED. Man forgot he had them on. Solved by N. Plunkett.\""], ["Norb", "..."], ["Norb", "They ARE comfortable."],
			["Norb", "They all say it was me. All of them. She's put MY name on every one."], ["Norb", "And this is the last one. \"The writer of this column has a new desk, in Toledo. They say it's very nice there. The town will hardly notice.\""],
			["Norb", "..."], ["Norb", "She can't go. Who's going to get it wrong?"], ["Norb", "She thinks she's the only one who knows what's going to happen. I need a pencil."]])
		g.norb.act = ""
		g.cam_back()
		sub()["read"] = true
	if await g.play(Tomorrow.new()) <= 0.0:
		g.loose()
		return
	sub()["made"] = true
	await g.talk([["Norb", "That's tomorrow done. Now it's only got to happen."]])
	g.loose()
	people(g.place)
	G.save()


static func _station(g: Game) -> void:
	var p := g.place
	var c: Person = p.folk[HERE]
	g.lock()
	await g.walk(g.norb, p.nearest_free(c.position + Vector3(1.1, 0, -0.7)), 2.6)
	g.face(g.norb, c)
	g.face(c, g.norb)
	g.cam((g.norb.position + c.position) / 2.0 + Vector3(0, 0.6, 0), 6.0)
	await g.talk([[Crane.WHO, "Mr. Plunkett. You opened the bundle."], ["Norb", "It SAID I would."], [Crane.WHO, "I've written the next two weeks. Nobody'll know I've gone."], ["Norb", "There was nobody behind me. I noticed right away."], [Crane.WHO, "..."],
		["Norb", "They all say it was me who solved it."], [Crane.WHO, "It will be. I only ever get there first."], ["Norb", "I've brought you tomorrow's paper."]])
	Sound.play("paper")
	c.act = "read"
	await g.talk([[Crane.WHO, "\"COLUMMNIST MISSES BUS.\" There's two M's in it."], ["Norb", "Read on."], [Crane.WHO, "\"She found a mistake on the board.\" I haven't looked at the board."]])
	c.act = ""
	c.turn(PI)
	await g.wait(0.9)
	await g.talk([[Crane.WHO, "\"ROUTE 9. LEAVES FROM: NOT HERE.\" Not HERE? Who wrote that? Not here, where?"], ["Norb", "Gravy Boulevard. Everybody knows that who LIVES here."]])
	Sound.play("honk", -14.0, 0.6)
	await g.wait(1.3)
	g.face(c, g.norb)
	await g.talk([[Crane.WHO, "Was that my bus?"], ["Norb", "Line one."], [Crane.WHO, "You can't go around writing down what people are GOING to do!"], ["Norb", "..."], [Crane.WHO, "That's different. I ASKED them."], ["Norb", "\"She argued with it.\""], [Crane.WHO, "I'm not ARGUING!"]])
	await g.wait(0.5)
	c.act = "read"
	await g.talk([[Crane.WHO, "There's another bus tomorrow."], ["Norb", "It isn't in there."], [Crane.WHO, "It says here that I say, \"Toledo will keep.\""], ["Norb", "And do you?"], [Crane.WHO, "I'd never put it like that."], ["Norb", "How WOULD you put it?"]])
	c.act = ""
	await g.wait(1.2)
	await g.talk([[Crane.WHO, "..."], [Crane.WHO, "Toledo will keep."], ["Norb", "Line four."]])
	await g.wait(0.6)
	for id: String in ["sd_to_case", "sd_to_board"]: p.remove(id)
	p.drop(HERE)
	g.cam_back()
	g.loose()
	Crane.finish(g, SIDE.id, 30, "One front page, as a guest. They took off a dollar for the extra M.")
	people(p)


# ================================================================ his own front page

class Tomorrow extends Turns.Desk:
	## A front page with four holes in it, and what he knows about her down the side. Up and down goes from one to the next, left and right tries another word.
	const HOLES := [
		["COLUMMNIST %s BUS", ["CATCHES", "MISSES", "MARRIES"], 1, "She's at the station. The Number 9 doesn't GO from the station. It goes from the stop on Gravy Boulevard.", ["Then I've gone to all this trouble for nothing.", "She's only just met it."]],
		["At the station, she found %s, and she couldn't leave it alone.", ["a suspect", "a sandwich", "a mistake on the board"], 2, "She fixed a comma in her own bundle. She fixed Mrs. Hendershot's log. She can't help it.", ["At a bus station? They're all suspects. She'd never get done.", "She'd leave it. There'd be only one."]],
		["A man gave her a newspaper. She %s.", ["argued with it", "thanked him", "swallowed it"], 0, "I've been RIGHT, in front of her, three times now. She's never once said so.", ["That's not her. That's somebody else.", "It'd have to be a pretty small paper."]],
		["Asked if she was going, she said, \"%s\"", ["Yes.", "Who are you?", "Toledo will keep."], 2, "\"They say it's very nice there.\" THEY say. She never said it.", ["No. That's what I'm trying to stop.", "She knows who I am. I'm in all fourteen."]]]
	var at_ := 0
	var pick := [0, 0, 0, 0]
	var set_ := [false, false, false, false]
	var done := -1.0

	func begin() -> void: said = "It hasn't happened yet. So I've got to get it right."
	func matters() -> int: return 1
	func teach() -> Array: return ["There are four words missing from tomorrow's paper.", "The note on the right says what he knows about her. Pick the word that fits.", "Left and right tries another one. Press to print it."]

	func auto() -> void:
		if set_[at_]: at_ = set_.find(false)
		if pick[at_] != HOLES[at_][2]: pick[at_] = (pick[at_] + 1) % 3
		else: go()

	func go() -> void:
		if hush > 0.0 or set_[at_]: return
		hush = 0.35
		var h: Array = HOLES[at_]
		if pick[at_] != h[2]:
			say(h[4][pick[at_] if pick[at_] < h[2] else pick[at_] - 1], false)
			return
		set_[at_] = true
		say(["It's not magic. It's buses.", "She'll have her pencil out before she's put her case down.", "She'll say she isn't. That's how you'll know.", "I can hear her saying it."][at_])
		Sound.play("stamp")
		if false in set_: at_ = _next(1)
		else:
			done = 0.0
			said = "\"By N. Plunkett.\" It's spelled right and everything."
			Sound.play("win")
			end(marks(), 3.0)

	func _next(by: int) -> int:
		var i := at_
		for q in 4:
			i = posmod(i + by, 4)
			if not set_[i]: return i
		return at_

	func hole(i: int) -> Rect2: return Rect2(area.position + Vector2(34, [100, 176, 248, 320][i]), Vector2(500, [68, 64, 64, 64][i]))
	func note_() -> Rect2: return Rect2(area.position + Vector2(580, 84), Vector2(264, 214))

	func _input(e: InputEvent) -> void:
		if ended or done >= 0.0: return
		if e.is_action_pressed("g_back") and t > 0.2:
			end(0.0)
			get_viewport().set_input_as_handled()
			return
		var w := way(e)
		if w.y != 0: at_ = _next(w.y)
		elif w.x != 0:
			pick[at_] = posmod(pick[at_] + w.x, 3)
			Sound.play("pin", -10.0)
		elif e is InputEventMouseMotion:
			for i in 4: if not set_[i] and hole(i).has_point(mouse_at(e)): at_ = i
			return
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			if key_().has_point(mouse_at(e)): go()
			elif hole(at_).has_point(mouse_at(e)): pick[at_] = (pick[at_] + 1) % 3
		elif Mini.pressed(e): go()
		else: return
		get_viewport().set_input_as_handled()

	func key_() -> Rect2: return Rect2(area.position + Vector2(612, 330), Vector2(200, 54))

	func step(dt: float) -> void:
		super(dt)
		if done >= 0.0: done += dt

	func _draw() -> void:
		frame("TOMORROW'S PAPER", "%s: another word, or another line     %s: print it     %s leaves it" % [Controls.key("move"), Controls.key("use"), Controls.key("back")])
		cork(Rect2(area.position + Vector2(16, 54), Vector2(848, 376)))
		var page := Rect2(area.position + Vector2(24, 60), Vector2(526, 364))
		paper(page, Color("f2ecd8"))
		block(Rect2(page.position + Vector2(12, 6), Vector2(502, 26)), "THE PUDDING POST          TOMORROW", 20, INK, Kit.bold, true)
		draw_line(page.position + Vector2(12, 34), page.position + Vector2(514, 34), INK, 2)
		for i in 4:
			var r := hole(i)
			var h: Array = HOLES[i]
			var here := i == at_ and done < 0.0
			if here: draw_rect(r, Color("fbf4b8"))
			var word: String = h[1][pick[i]] if set_[i] or here else "_________"
			block(r.grow_individual(-34, -4, -34, -4), h[0] % word, 32 if i == 0 else 23, INK if set_[i] else BLUE if here else Color(INK, 0.55), Kit.bold if set_[i] or i == 0 else Kit.hand, i == 0)
			if here:
				draw_rect(r, UI.GREEN.darkened(0.2), false, 3)
				for s: float in [-1.0, 1.0]:
					var m := r.get_center() + Vector2(s * (r.size.x / 2.0 - 15.0 + 2.0 * sin(t * 6.0)), 0)
					draw_colored_polygon(PackedVector2Array([m + Vector2(s * 9, 0), m + Vector2(-s * 6, -10), m + Vector2(-s * 6, 10)]), INK)
		var n := note_()
		paper(n, Color("f4ecc0"))
		tack(n.position + Vector2(n.size.x / 2, 6))
		block(Rect2(n.position + Vector2(16, 18), Vector2(232, 24)), "WHAT I KNOW", 19, RED, Kit.bold)
		block(Rect2(n.position + Vector2(16, 48), Vector2(232, 156)), "She'll be so annoyed." if done >= 0.0 else HOLES[at_][3], 25, INK)
		var k := key_()
		paper(k, Color("c8d8b8") if done < 0.0 else Color("a8a490"))
		block(k.grow(-8), "PRINT IT", 26, INK, Kit.bold, true)
		speaks(436)


# ================================================================ things

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"sd_to_bundle":
			m.size = Vector3(0.6, 0.5, 0.45)
			for i in 9: m.at(Vector3(0.012 * sin(i * 2.1), 0.03 + i * 0.05, 0.01 * cos(i * 1.3)), Vector3(0, 1.6 * sin(i * 3.7), 0)).box(Vector3.ZERO, Vector3(0.58, 0.044, 0.42), Color("ece4d0").darkened(0.05 * (i % 3)))
			m.at()
			if int(o.get("n", 0)) == 0:
				m.box(Vector3(0, 0.25, 0), Vector3(0.6, 0.47, 0.025), Color("c8a868")).box(Vector3(0, 0.25, 0), Vector3(0.025, 0.47, 0.44), Color("c8a868"))
				m.box(Vector3(0, 0.26, 0.222), Vector3(0.4, 0.24, 0.01), Color("fbf4b0")).say(Vector3(0, 0.3, 0.23), Vector3.ZERO, "NOT TILL", 0.075, Color("a83028")).say(Vector3(0, 0.21, 0.23), Vector3.ZERO, "TOMORROW", 0.075, Color("a83028"))
		"sd_to_board":
			m.size = Vector3(0.9, 1.7, 0.2)
			m.bar(Vector3.ZERO, Vector3(0, 1.9, 0), 0.035, Color("8a8a90")).box(Vector3(0, 1.45, 0.03), Vector3(1.0, 0.72, 0.04), Color("1c1e24"))
			for i in 3: m.say(Vector3(0, 1.67 - i * 0.21, 0.06), Vector3.ZERO, ["9  ROUTE 9", "LEAVES FROM", "NOT HERE"][i], 0.13, Color("ffb050"))
		"sd_to_case":
			m.size = Vector3(0.6, 0.55, 0.25)
			m.box(Vector3(0, 0.27, 0), Vector3(0.62, 0.46, 0.2), Color("7a4a2a")).box(Vector3(0, 0.55, 0), Vector3(0.18, 0.04, 0.04), Color("3a2418"))
			for x: float in [-0.2, 0.2]: m.box(Vector3(x, 0.27, 0), Vector3(0.05, 0.47, 0.21), Color("4a2c18"))
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: tomorrow's paper, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("crane")
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	Sides.put("sd_bells", Sides.DONE)
	Sides.put(SIDE.id, Sides.WAITING)
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no bus station")
		return
	people(p)
	for at: Vector3 in [p.things.sd_to_bundle.at, station(p)]: if p.path(g.norb.position, p.nearest_free(at)).is_empty(): bad.call("he can't get to %s" % at)
	Sides.nip(g, p.things.sd_to_bundle.at + Vector3(0, 0, 1.3))
	await s.use("sd_to_bundle")
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	G.follow = SIDE.id
	await s.use("sd_to_bundle")
	for k: String in FOUR:
		if note().at != "@" + FOUR[k].who: bad.call("he isn't sent to %s" % FOUR[k].who)
		if not p.things.has(note().at):
			bad.call("%s isn't there" % FOUR[k].who)
			continue
		Sides.nip(g, p.things[note().at].at + Vector3(0, 0, 1.3))
		await s.use("@" + FOUR[k].who)
		if not has(k): bad.call("nothing comes of %s" % k)
	if note().at != "sd_to_bundle" or not wants("sd_to_bundle"): bad.call("he isn't sent back to the bundle")
	Sides.nip(g, p.things.sd_to_bundle.at + Vector3(0, 0, 1.3))
	await s.use("sd_to_bundle")
	if note().at != "@" + HERE or not p.folk.has(HERE): bad.call("she isn't at the station")
	Sides.nip(g, station(p) + Vector3(1.0, 0, 1.6))
	await s.use("@" + HERE)
	if not over() or p.folk.has(HERE) or p.things.has("sd_to_case") or p.things.has("sd_to_bundle"): bad.call("it isn't over")
	if Post.words(SIDE.id + "_win").is_empty() or SIDE.id + "_win" not in Crane.box().get("post", []): bad.call("it isn't in the paper")
	for i in 3: await s.use("@" + AFTER)
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT line four")
	G.extra.erase("sides")
	G.extra.erase("crane")

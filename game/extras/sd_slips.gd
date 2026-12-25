class_name SdSlips
extends RefCounted
## Inspected By 9. There's a chair on a sidewalk on the East Side with a slip on it, and he sits on it, and then the slip's on HIM. So who's Nine?
## And who's Twelve? Once he knows, he gets the book, and it's PASS or FAIL for any six yards he likes. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_slips"): f (which slips he's read, a bit each), t (when he got the book, in seconds), by (the time on it), tags {yard: 1 pass, 0 fail}, told (whose answer he's read), late.

const SIDE := {"id": "sd_slips", "n": 5.3, "title": "Inspected By 9", "sticker": "print",
	"lead": "I sat on a chair, and now there's a slip on my coat. \"INSPECTED BY 9.\" So who's NINE? Where are the other EIGHT?",
	"truth": "There aren't nine of them. There aren't twelve. There's ONE, and he's got a tape measure, and he slept in."}
const HIM := "Man With A Tape Measure"
const FACTS := ["Somebody's got a ruler that all the other rulers are measured AGAINST. It's in a vault. In FRANCE. What if they drop it?", "A lawn's the only crop you cut every week and never EAT.",
	"Every elevator's got a slip in it that says who inspected it. I read them all the way UP. I never get off where I meant to."]
const CHAIR := [321.6, 126.9]
## The slips: whose yard it's in, and what it says, and what he makes of it.
const SLIPS := [
	["hs_y_ge2", "Gravy Boulevard, on a rocket", "\"INSPECTED BY 12. SEATS: GOOD.\"", "Twelve. There's at least TWELVE of them."],
	["hs_y_be1", "Biscuit Street, on a bathtub", "\"INSPECTED BY 4. SORRY.\"", "Four's SORRY. What did Four DO?"],
	["hs_y_pe2", "Pickle Street, on a scarecrow", "\"INSPECTED BY 9. TIE: CROOKED. HALF AN INCH.\"", "Half an INCH? Who checks? And it's straight NOW. So Nine came BACK."],
]
const MANY := 6
const SECS := 120.0 # to do six in. An hour's 84
## Why it passes, and why it doesn't, by what's in the yard (hs_yards.gd).
const WHY := {
	"hose": ["It's got its eyes OPEN. That's more than most hoses.", "It LOOKED at me."], "goose": ["Raincoat. Bonnet. That goose is READY.", "It knows what it did."],
	"well": ["I got my wish. I wished it'd pass.", "It's a bucket. It's been LYING to people."], "trampoline": ["It said \"boing\". That's the correct ANSWER.", "It says \"NO JUMPING\". Then what IS it?"],
	"hoop": ["I got one in. It's a very fair hoop.", "I didn't get one in. It's CROOKED."], "rocket": ["It's got a blanket. NASA never thinks of a blanket.", "There's only one sandwich, and it's a long way to MARS."],
	"sandbox": ["The trial was fair. The triceratops had a LAWYER.", "The judge was a LEAF."], "birdhouses": ["There's a balcony. Somebody CARES.", "\"NO GULLS.\" That's how it starts."],
	"bath": ["Roses, up to the neck. That's what a bath's FOR.", "There's no curtain. Those roses are just OUT there."], "swan": ["It used to be a tire. I believe in second CHANCES.", "It's a tire. I'm not going to be told it's a swan."],
	"rocks": ["The whole family's here, and nobody's fighting. They're ROCKS.", "There's two Kevins. One of them's got some EXPLAINING to do."], "snowman": ["He's out here all YEAR. That's DEDICATION.", "He's PLUGGED IN. Who's on the other end?"],
	"mower": ["He got halfway. That's further than I'VE ever got.", "Half. I can only pass HALF."], "cards": ["Everybody's got four aces. So it's FAIR.", "Everybody's got four aces. So it's a TRAP."],
	"washing": ["Five shirts. All clean. I couldn't do that in a YEAR.", "It was damp LAST time. What's it been DOING?"], "phone": ["No ring. No calls. No bill. It's the perfect PHONE.", "I said hello, and it hung up. It isn't even PLUGGED IN."],
	"chess": ["They're both still thinking. I respect that.", "It's been his move since APRIL."], "boat": ["It's a boat, and nobody's ever drowned in it.", "It doesn't float. It's got DAISIES in it."],
	"boots": ["That's exactly how I'd sit in a pile of leaves.", "Whose boots ARE those? I'm not signing for it."], "ants": ["Somebody's keeping an eye on the ANTS. Finally.", "It's pointed DOWN. That's where they WANT us to look."],
	"tie": ["Tie. Briefcase. On time. He's better dressed than the MAYOR.", "He's got one job, and there's a crow on his HEAD."], "sale": ["It's for sale, and it's not for sale. That covers EVERYTHING.", "I don't know who Don is. I don't think DON knows."],
	"pool": ["Four inches, and it SAYS four inches. That's honest water.", "No lifeguard. There's a DUCK."]}
const PLAIN := ["I looked at it. It looked at me. We're both FINE.", "I don't like its general ATTITUDE."]
## What's on the tag, when he comes by again.
const REPLY := [["\"WHAT'S WRONG WITH IT?\"", "\"IT'S BEEN FIXED.\" It hasn't been fixed. It's been DUSTED.", "\"WE'RE TRYING.\" ...I should've put that they were trying."], ["They've FRAMED it. They've framed a TAG.", "\"THANK YOU. IT'S HAD A HARD YEAR.\"", "Somebody's drawn a little star on it. I didn't draw that. I WANTED to."]]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func read(i: int) -> bool: return int(sub().get("f", 0)) & (1 << i) != 0
static func many() -> int: return range(SLIPS.size()).filter(read).size()
static func tags() -> Dictionary:
	if not sub().get("tags") is Dictionary: sub()["tags"] = {}
	return sub().tags
static func booked() -> bool: return sub().has("t") and Sides.on(SIDE.id)


static func yards(p: Place) -> Array: return p.things.keys().filter(func(id: String) -> bool: return mine(p, id))
static func mine(p: Place, id: String) -> bool: return id.begins_with("hs_y_") and id.length() == 8 and id[6] == "e" and p.things.has(id) and p.things[id].has("yard")
static func at(p: Place, id: String) -> Vector3: return p.things[id].at if p.things.has(id) and p.things[id].has("at") else p.things[id].node.position


static func can(p: Place) -> bool:
	return p.key == "pudding" and EastSide.out() and yards(p).size() >= MANY + 4 and SLIPS.all(func(q: Array) -> bool: return p.things.has(q[0])) \
		and p.nearest_free(Vector3(CHAIR[0], 0, CHAIR[1] + 0.8)).distance_to(Vector3(CHAIR[0], 0, CHAIR[1] + 0.8)) < 1.2


static func note() -> Dictionary:
	if many() < SLIPS.size():
		var i: int = range(SLIPS.size()).filter(func(k: int) -> bool: return not read(k))[0]
		return {"hint": "There's more slips. I can see them from here. There's one on %s. East Side. (%d of 3.)" % [SLIPS[i][1], many()], "at": "sd_sl_%d" % i}
	if not booked(): return {"hint": "Whoever's leaving these has got a tape measure. He's around Noodle Street and Pickle Street, on the East Side. (By day.)", "at": "@" + HIM}
	if tags().size() < MANY: return {"hint": "PASS or FAIL. Any six yards on the East Side, whatever's in them. By %s. (%d of 6.)" % [sub().get("by", "9:00"), tags().size()], "at": ""}
	return {"hint": "That's six. He'll be around Noodle Street and Pickle Street, measuring somebody. (By day.)", "at": "@" + HIM}


static func got() -> Array:
	var l: Array = ["\"INSPECTED BY 9.\" It's on my COAT. I only sat down."]
	for i in SLIPS.size(): if read(i): l.append("%s: %s" % [SLIPS[i][1], SLIPS[i][2]])
	if sub().has("t"): l.append("Nine isn't a who. Nine's a WHEN.")
	if not tags().is_empty(): l.append("I've passed %d, and I've failed %d. I was FIRM." % [_passed(), tags().size() - _passed()])
	return l


static func _passed() -> int: return tags().values().filter(func(v: Variant) -> bool: return int(v) == 1).size()


static func sketch(a: Atlas) -> void:
	var p := Game.me.place
	if Sides.at(SIDE.id) < Sides.ON or p == null or p.key != "pudding": return
	for id: String in tags():
		if not p.things.has(id): continue
		var q := at(p, id)
		a.sheet.draw_circle(a.spot(q.x, q.z), 8, Color("3a2a14"))
		a.sheet.draw_circle(a.spot(q.x, q.z), 6, Color("5ab86a") if int(tags()[id]) == 1 else Color("d8503a"))


# ================================================================ what's out there

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not EastSide.out(): return
	if not p.things.has("sd_sl_chair"): p.put("sd_sl_chair", CHAIR[0], CHAIR[1], 15, {"n": 1 if Sides.at(SIDE.id) == Sides.WAITING else 0}, {"id": "sd_sl_chair", "name": "A chair, on the sidewalk", "reach": 1.5})
	if Sides.on(SIDE.id): for i in SLIPS.size(): if not read(i) and not p.things.has("sd_sl_%d" % i): _slip(p, "sd_sl_%d" % i, SLIPS[i][0], 2, 1.5)
	for id: String in tags(): if p.things.has(id) and not p.things.has("sd_sl_t" + id): _slip(p, "sd_sl_t" + id, id, int(tags()[id]), 0.1)


static func _slip(p: Place, id: String, by: String, what: int, reach: float) -> void:
	var q := at(p, by)
	for d: Vector2 in [Vector2(1.0, 0.75), Vector2(-1.0, 0.75), Vector2(0.4, 1.0)]:
		if p.nearest_free(Vector3(q.x + d.x, 0, q.z + d.y)).distance_to(Vector3(q.x + d.x, 0, q.z + d.y)) < 0.8 or d.y == 1.0:
			p.put("sd_sl_tag", q.x + d.x, q.z + d.y, 0, {"n": what}, {"id": id, "name": "A slip", "reach": reach, "free": true})
			return


static func verb(id: String) -> String:
	if id == "sd_sl_chair": return "Sit down" if Sides.at(SIDE.id) != Sides.ON else "Look at it"
	if id.begins_with("sd_sl_"): return "Read it"
	return "Inspect it" if booked() and tags().size() < MANY and Game.me.place != null and mine(Game.me.place, id) and not tags().has(id) else ""


static func wants(id: String) -> bool:
	if id == "sd_sl_chair": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	if id in ["sd_sl_0", "sd_sl_1", "sd_sl_2"]: return true
	return id == "@" + HIM and many() == SLIPS.size() and (not booked() or tags().size() >= MANY)


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key != "pudding": return false
	if mine(g.place, id):
		if booked() and tags().size() < MANY and not tags().has(id):
			await _inspect(s, id)
			return true
		if Sides.at(SIDE.id) == Sides.DONE and tags().has(id) and not (sub().get("told", []) as Array).has(id):
			if not sub().has("told"): sub()["told"] = []
			sub().told.append(id)
			var l: Array = REPLY[int(tags()[id])]
			g.bark("There's something on the tag. " + l[sub().told.size() % l.size()])
			return true
		return false
	if id != "@" + HIM or not wants(id) or not g.place.folk.has(HIM): return false
	var p: Person = g.place.folk[HIM]
	g.lock()
	p.speed = 0.0
	g.face(p, g.norb)
	g.face(g.norb, p)
	if booked(): await _report(s)
	else: await _hired(s)
	g.loose()
	return true


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("sd_sl_"): return false
	var g := s.g
	if id == "sd_sl_chair":
		if Sides.at(SIDE.id) == Sides.WAITING: await _sit(s)
		elif Sides.at(SIDE.id) == Sides.DONE: g.bark(Fresh.of(["I sat on it again. Nothing. He'll have been by at NINE.", "It's a good chair. It's PASSED."]))
		else: g.bark("I'm not sitting on that AGAIN.")
	elif id.length() == 7 and not read(int(id.right(1))):
		var i := int(id.right(1))
		g.lock()
		await g.talk([["Norb", SLIPS[i][2]], ["Norb", SLIPS[i][3]]])
		sub()["f"] = int(sub().get("f", 0)) | (1 << i)
		g.place.remove(id)
		g.loose()
		Sides.found(g, SIDE.id, "%s" % SLIPS[i][3] if many() < SLIPS.size() else "Nine, twelve, four, and nine again. And \"HALF AN INCH\". One of them's got a TAPE MEASURE.")
	return true


# ================================================================ nine

static func _sit(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([["Norb", "It's a chair. On the SIDEWALK. Facing the ROAD."], ["Norb", "There's a slip on it. \"INSPECTED BY 9.\" ...Well, if it's been INSPECTED."]])
	g.norb.position = Vector3(CHAIR[0], 0, CHAIR[1] + 0.06)
	g.norb.turn(deg_to_rad(15.0), true)
	g.norb.pose = "sit"
	await g.wait(1.3)
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(Vector3(CHAIR[0], 0, CHAIR[1] + 1.0))
	Sound.play("paper")
	g.place.remove("sd_sl_chair")
	await g.talk([["Norb", "It's very STURDY."], ["Norb", "..."], ["Norb", "Where's the slip?"], ["Norb", "..."], ["Norb", "It's on ME. I've been INSPECTED."]])
	Sides.begin(g, SIDE.id)
	people(g.place)
	g.loose()


static func _hired(s: Story) -> void:
	var g := s.g
	await g.talk([[HIM, "Don't lean on that. It's only just passed."], ["Norb", "WHICH one are you?"], [HIM, "Which what?"], ["Norb", "Are you Nine? Are you TWELVE? ...Are you FOUR? What are you SORRY for?"], [HIM, "There's only me."], ["Norb", "Then who's NINE?"],
		[HIM, "Nine's not a who. Nine's a when."], ["Norb", "..."], [HIM, "\"Inspected by nine.\" In the morning. I like to get them done early."], ["Norb", "And TWELVE?"], [HIM, "I slept in."], ["Norb", "And FOUR?"], [HIM, "There was a goose."],
		["Norb", "..."], ["Norb", "I had a board. I had photographs of all TWELVE of you."], [HIM, "Were any of them me?"], ["Norb", "...Three."]])
	var by := _clock(G.hour + SECS / 84.0)
	await g.talk([["Norb", "What do you inspect them FOR?"], [HIM, "Lean. Wobble. General attitude."], ["Norb", "Who ASKED you to?"], [HIM, "Nobody's ever told me to stop."],
		[HIM, "And I'm behind. I've got six more to do by %s, and there's a gnome on Noodle Street who's come back at twelve and three quarters. Have you got a pen?" % by], ["Norb", "I've got NINE pens."], [HIM, "Then you're qualified. Here's the book. Any six yards on the East Side. Pass or fail."], ["Norb", "How do I KNOW?"], [HIM, "You'll know. By %s. I'd run." % by]])
	sub()["t"] = G.seconds
	sub()["by"] = by
	Sides.found(g, SIDE.id, "I've got the BOOK. Six yards. PASS or FAIL. By %s." % by)


## The way it's said: "3:40".
static func _clock(h: float) -> String:
	var m := int(roundf(fposmod(h, 24.0) * 12.0)) * 5 % 1440
	return "%d:%02d" % [posmod(m / 60 - 1, 12) + 1, m % 60]


static func why(p: Place, id: String, ok: int) -> String: return (WHY.get(p.things[id].yard, PLAIN) as Array)[1 - ok]


static func _inspect(s: Story, id: String) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	g.norb.face_to(at(p, id))
	var i := await g.ask(["PASS", "FAIL", "Let me think about it"])
	g.hush()
	if g.robot and i == 2: i = 0
	if i == 2:
		g.loose()
		return
	Sound.play("stamp")
	tags()[id] = 1 - i
	_slip(p, "sd_sl_t" + id, id, 1 - i, 0.1)
	g.bark(why(p, id, 1 - i))
	g.loose()
	if tags().size() >= MANY:
		sub()["late"] = int(G.seconds - float(sub().get("t", 0.0)) > SECS * Settings.by(1.4, 1.0))
		Sides.found(g, SIDE.id, "That's six. I'll take the book back." if int(sub().late) == 0 else "That's six. It's a bit AFTER %s. I'll walk slowly, and he'll think I MEANT it." % sub().get("by", "nine"))
	else: G.save()


static func _report(s: Story) -> void:
	var g := s.g
	var p := g.place
	var l: Array = tags().keys().filter(func(id: String) -> bool: return p.things.has(id))
	var no := l.filter(func(id: String) -> bool: return int(tags()[id]) == 0)
	await g.talk([["Norb", "Six yards. INSPECTED."], [HIM, "By %s?" % sub().get("by", "nine")], ["Norb", "By %s." % sub().get("by", "nine")], [HIM, "Good man."]] if int(sub().get("late", 0)) == 0 else [["Norb", "Six yards. INSPECTED."], [HIM, "By %s?" % sub().get("by", "nine")], ["Norb", "..."], [HIM, "I'll put \"ish\"."]])
	if no.is_empty(): await g.talk([[HIM, "Six passes."], ["Norb", "They were all doing their BEST."], [HIM, "That's not an inspection. That's a hug."]])
	else:
		var it: Dictionary = p.things[no[0]]
		if no.size() == l.size(): await g.talk([[HIM, "You've failed all six."], ["Norb", "I was FIRM."]])
		await g.talk([[HIM, "\"%s. FAILED.\" On what grounds?" % it.name], ["Norb", why(p, no[0], 0)], [HIM, "..."], [HIM, "I've had my doubts about that one."]])
	await g.talk([["Norb", "And who inspects YOU?"], [HIM, "Me? Nobody. I've got the tape."], ["Norb", "And I've got the BOOK."]])
	var i := await g.ask(["PASS", "FAIL"])
	g.hush()
	Sound.play("stamp")
	if i == 0: await g.talk([[HIM, "\"INSPECTED BY ME.\" ...Me's not a time."], ["Norb", "It's ABOUT time, though."], [HIM, "Hm."], [HIM, "I'll wear it on the inside."]])
	else: await g.talk([[HIM, "On what grounds?"], ["Norb", "Your mustache LEANS."], [HIM, "..."], [HIM, "Which way?"], ["Norb", "Left."], [HIM, "It's been like that since the gate."]])
	await g.talk([["Norb", "What about MINE? You inspected me. It's on my COAT."], [HIM, "You passed."], ["Norb", "On WHAT?"], [HIM, "Lean. Wobble."], ["Norb", "And general ATTITUDE?"], [HIM, "I left that one blank."]])
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 18, "Six yards, three dollars a yard. He MEASURED it.")


# ================================================================ what it looks like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_sl_"): return false
	m.size = Vector3.ZERO
	match kind:
		"sd_sl_chair":
			m.size = Vector3(0.6, 1.0, 0.6)
			for x: float in [-0.2, 0.2]: for z: float in [-0.2, 0.2]: m.bar(Vector3(x, 0, z), Vector3(x, 0.46, z), 0.022, Color("7a4a2a"))
			m.box(Vector3(0, 0.47, 0), Vector3(0.48, 0.05, 0.48), Color("a8643a"))
			for x: float in [-0.2, 0.2]: m.bar(Vector3(x, 0.46, -0.21), Vector3(x, 1.0, -0.25), 0.022, Color("7a4a2a"))
			for y: float in [0.68, 0.92]: m.box(Vector3(0, y, -0.235), Vector3(0.44, 0.1, 0.03), Color("a8643a"))
			if int(o.get("n", 0)) == 1: m.box(Vector3(0.02, 0.5, 0.05), Vector3(0.24, 0.012, 0.17), Color("f4e47a"), 0, 0.05)
		"sd_sl_tag":
			var c := [Color("d84a3a"), Color("4aa85a"), Color("f4e47a")][clampi(int(o.get("n", 0)), 0, 2)] as Color
			m.size = Vector3(0.4, 0.9, 0.2)
			m.bar(Vector3.ZERO, Vector3(0, 0.62, 0), 0.016, Color("8a6440"))
			m.box(Vector3(0, 0.74, 0.01), Vector3(0.44, 0.28, 0.025), c, 0, 0.04)
			m.say(Vector3(0, 0.74, 0.03), Vector3.ZERO, ["FAIL", "PASS", "BY"][clampi(int(o.get("n", 0)), 0, 2)], 0.17, Color("ffffff") if int(o.get("n", 0)) < 2 else Color("22201c"))
		_: return false
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: inspected by nine, " + t)
	var s := g.story
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("the chair won't go where it should")
		print("ROBOT nothing to inspect")
		return
	for k: String in yards(p): if not WHY.has(p.things[k].yard): bad.call("nothing to say about %s" % p.things[k].yard)
	for k: Array in WHY.values() + REPLY: for t: String in k: if t.length() > 90: bad.call("goes on: " + t)
	for t: Array in [[9.0, "9:00"], [23.99, "12:00"], [12.5, "12:30"], [25.0, "1:00"], [15.66, "3:40"]]: if _clock(t[0]) != t[1]: bad.call("%s isn't %s" % [_clock(t[0]), t[1]])
	for go in 3: # he passes them all, he fails them all, and he can't make up his mind
		G.extra.erase("sides")
		for id: String in p.things.keys(): if id.begins_with("sd_sl_"): p.remove(id)
		Sides.put(SIDE.id, Sides.WAITING)
		people(p)
		g.norb.position = p.nearest_free(Vector3(CHAIR[0], 0, CHAIR[1] + 1.0))
		if p.path(g.place.spots.get("porch", Vector3(11, 0, 36)), g.norb.position).is_empty(): bad.call("he can't get to the chair")
		await s.use("sd_sl_chair")
		if not Sides.on(SIDE.id) or g.norb.pose != "stand": return bad.call("he's still sitting there")
		G.follow = SIDE.id
		await s.use("sd_sl_chair")
		if await first(s, "hs_y_me1"): bad.call("he hasn't got the book yet")
		for i: int in [2, 0, 1]:
			if not p.things.has("sd_sl_%d" % i): return bad.call("there's no slip %d" % i)
			if note().at == "" or p.path(g.norb.position, p.nearest_free(at(p, "sd_sl_%d" % i))).is_empty(): bad.call("no way to slip %d" % i)
			await s.use("sd_sl_%d" % i)
		Sides.nip(g, Vector3(330, 0, 150))
		if not p.folk.has(HIM): return bad.call("he isn't out")
		await s.use("@" + HIM)
		if not booked(): return bad.call("he won't hand over the book")
		if go == 2: sub()["t"] = G.seconds - 900.0
		var l := yards(p)
		for i in MANY:
			note()
			if verb(l[i * 2]) != "Inspect it": bad.call("he can't inspect %s" % l[i * 2])
			g.norb.position = p.nearest_free(at(p, l[i * 2]) + Vector3(0, 0, 1.2))
			await s.use(l[i * 2])
			if go > 0 and tags().has(l[i * 2]): tags()[l[i * 2]] = 0 if go == 1 or i % 2 == 0 else 1
		if tags().size() != MANY or int(sub().get("late", 0)) != (1 if go == 2 else 0): return bad.call("%d of them, late %s" % [tags().size(), sub().get("late")])
		if await first(s, l[1]): bad.call("he's got a seventh")
		await s.use("@" + HIM)
		if Sides.at(SIDE.id) != Sides.DONE or g.busy != 0: return bad.call("it isn't over")
		await s.use(l[0])
		if (sub().get("told", []) as Array).size() != 1: bad.call("nobody's written back")
		await s.use("@" + HIM)
		await s.use("sd_sl_chair")
		for id: String in tags(): if not p.things.has("sd_sl_t" + id): bad.call("the tag's gone from %s" % id)
	print("ROBOT general attitude")
	for id: String in p.things.keys(): if id.begins_with("sd_sl_"): p.remove(id)
	G.extra.erase("sides")

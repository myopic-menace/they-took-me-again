class_name SdApron
extends RefCounted
## Employees Only. Things move around at Spoon & Save, and the crew goes quiet when the boss comes in. So she lends Norb an apron, and
## he starts work in the stock room. Two halves: in there he reads the walls, and then, out in the store, he has to keep one shelf ahead
## of somebody who mustn't notice. SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_apron"): saw, said, k, out (undercover.gd), crew (they've let him in on it), over (only Geneva's left), told (what he said to her)

const SIDE := {"id": "sd_apron", "n": 3.25, "title": "Employees Only", "sticker": "eye", "ahead": true,
	"lead": "Every morning there's something in the wrong place at Spoon & Save. Nothing's ever missing. And when the boss walks in the back, they all start whistling.",
	"truth": "They move her groceries to where she can find them. Three days a week, before she comes in. She thinks it's a well run store. It is."}
const KEY := "sdstock"
const FIT := "st"
const BOSS := "Geneva"
const KID := "Teenager"
const OLD := "Grandpa With A Thermos"
const HER := "Woman With A Basket"
const LOOK := {"sd_ap_rota": 1, "sd_ap_map": 1, "sd_ap_tags": 1, "sd_ap_box": 1, "sd_ap_locker": 1}
const FACTS := ["Every store has a door that says \"Employees Only.\" It never says only what.", "Put on an apron, and you know where the rice is. I don't know how it works. It isn't in the pockets."]

const JOB := {"key": KEY, "clock": "EMPLOYEES ONLY", "side": "sd_apron", "fit": FIT,
	"busy": {
		"sd_ap_flat": ["Flatten a box", "That's one more box that isn't hiding anything.", "There's a knack to it. You have to let it think it's still a box.", "Flat. I've read the bottom, too. It says \"BOTTOM\"."],
		"sd_ap_mop": ["Mop a bit", "I've mopped it. I've been over the same yard twice, like a professional.", "It's a very clean floor. I'm only introducing it to more water.", "There's a wheel on it that squeaks. Everybody knows where I am. That's fine. I'm mopping."],
		"sd_ap_cans": ["Face the cans", "That's the whole shelf facing front. It's a bit much, if you're standing there.", "One of these was backward. I didn't ask it why.", "Labels out. There's a day of training. That's the day."]},
	"look": {
		"sd_ap_rota": {"verb": "Read the schedule", "says": "Monday, Wednesday, Friday. Somebody's written a \"W\" at five to four, with a circle around it. There's nobody here that starts with a W.", "note": "The schedule: a \"W\", three days a week, at five to four.", "again": "Five to four. \"W.\" In a circle."},
		"sd_ap_map": {"verb": "Look at the map of the store", "says": "It's the whole store, with one line through it. In at the door. Cans, cereal, the coolers, baking. Somebody always walks the same way around.", "note": "A map with a line on it: cans, cereal, the coolers, baking. In that order.", "again": "Cans, cereal, the coolers, baking. In that order."},
		"sd_ap_tags": {"verb": "Look at the price tags", "says": "These are the wrong size. This one's as big as a pizza. \"OATMEAL\". You could read it from the parking lot.", "note": "Price tags as big as a pizza.", "again": "\"PEACHES\". \"FLOUR\". It's like being shouted at by a cake."},
		"sd_ap_box": {"verb": "Look in the box", "says": "Peaches, oatmeal, a dozen eggs and some flour. It's packed for four stops. And there's a note on the lid. \"NOTHING ABOVE THE SHOULDER.\"", "note": "One box with four things in it. \"Nothing above the shoulder.\"", "again": "Peaches, oatmeal, eggs, flour. That's all of somebody's Wednesday."},
		"sd_ap_locker": {"verb": "Look in the locker", "nosy": true, "says": "There's a magnifying glass, with a ribbon on the handle. The tag says \"NOT TILL SHE ASKS.\"", "note": "A magnifying glass with a ribbon on. \"Not till she asks.\"", "again": "It's still there. She hasn't asked."}},
	"quiz": [
		{"who": KID, "q": "Hey. New guy. Where's the oatmeal go?", "a": ["Top shelf", "Where you can reach it", "By the soap"], "right": 1, "know": "sd_ap_box", "yes": [["Norb", "Where you can reach it. Nothing above the shoulder."], [KID, "...Huh. Somebody told you."], ["Norb", "I read the box."]],
			"no": [[["Norb", "Top shelf. Oatmeal likes a view."], [KID, "Who trained you?"]], [], [["Norb", "By the soap. So people think of breakfast."], [KID, "Who does that?"]]]},
		{"who": OLD, "q": "You'll want to be done by a certain time, son. You know when?", "a": ["Nine thirty", "When the lid's off", "Five to four"], "right": 2, "know": "sd_ap_rota", "yes": [["Norb", "Five to four."], [OLD, "That's right. Not four. Four's too late."]],
			"no": [[["Norb", "Nine thirty."], [OLD, "That's bedtime."]], [["Norb", "When the lid's off."], [OLD, "Off what?"], ["Norb", "...Your thermos."], [OLD, "That's any time, son."]], []]},
		{"who": KID, "q": "So if you make a sign. Like, how big?", "a": ["Regular", "Small. It's classier", "Parking lot big"], "right": 2, "know": "sd_ap_tags", "yes": [["Norb", "You ought to be able to read it from the parking lot."], [KID, "Okay. Yeah. You're fine."]],
			"no": [[["Norb", "Regular."], [KID, "Regular's what got us here."]], [["Norb", "Small. It's classier."], [KID, "For who? Ants?"]], []]}],
	"out": [[[KID, "Hey. You don't work here."], ["Norb", "I'm new."], [KID, "I'm new. You're, like, a stranger in an apron."]], [[OLD, "Son, did somebody hire you?"], ["Norb", "...It was more of a loan."], [OLD, "Then you'd better go and see her about it."]]]}

## In the store: her way around, and what goes there. [aisle, what it is, what she says when she's found it, what she says when she can't]
const STOPS := [["ca", "The peaches", "Peaches. And right there in front of me.", "They've moved the peaches. Or they've moved me."],
	["ce", "The oatmeal", "Oatmeal! It says so. It practically yells it.", "Is this oatmeal? It might be a very serious cereal."],
	["co", "The eggs", "Twelve eggs. I can see every one of them.", "These could be eggs. I won't open it. In case they aren't."],
	["ba", "The flour", "There's my flour. This is the easiest store in town.", "It's a white bag. That's as far as I've got."]]
const FRONT := Vector3(12.5, 0, 13.2) # by the door, where she came in
const PACE := 1.25
const LOOKING := 5.5 # seconds she stands at each shelf
const SPOT := {"ca": Vector3(14.0, 0, 7.8), "ce": Vector3(5.0, 0, 7.8), "co": Vector3(5.2, 0, 4.7), "ba": Vector3(5.0, 0, 10.6)} # from the corner of the store

static var shift := {} # while she's in the store: {"i": which stop, "put": {aisle: 1}, "got": {aisle: 1}, "carry": which stop's, "path", "t", "lap"}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func corner(p: Place) -> Vector3:
	var c: Vector2i = p.get_meta("shops", {}).get("gr", Vector2i(-1, -1))
	return Vector3(c.x, 0, c.y)
static func can(p: Place) -> bool: return p.key == "pudding" and SdTour.over() and corner(p).x >= 0 and p.things.has("gr_staff")
static func gate(p: Place) -> Vector3: return p.nearest_free(corner(p) + Vector3(22.5, 0, 4.6))
static func seen() -> int: return Undercover.many(JOB)


static func note() -> Dictionary:
	if has("over"): return {"hint": "Geneva wants to know what's going on in her back room. She's at the register at Spoon & Save.", "at": "@" + BOSS}
	if has("crew"):
		if shift.is_empty(): return {"hint": "They've put the box on a cart, by the staff door in Spoon & Save. It all has to be out before she gets there, and she can't see me do it.", "at": "sd_ap_cart"}
		if shift.carry >= 0: return {"hint": "%s. That goes with the %s, and not while she's looking." % [STOPS[shift.carry][1], (ShGrocery.AISLES[STOPS[shift.carry][0]][0] as String).to_lower()], "at": "gr_" + STOPS[shift.carry][0]}
		return {"hint": "Back to the cart for the next thing. She goes cans, cereal, the coolers, baking.", "at": "sd_ap_cart"}
	if G.place == KEY: return {"hint": "I work here now. I read whatever's on the walls, and I look busy in between. Clues: %d of %d." % [seen(), LOOK.size()], "at": "", "place": KEY}
	return {"hint": "I've got an apron, and a job. The stock room's through the staff door, at the back of Spoon & Save.", "at": "gr_staff"}


static func got() -> Array: return Undercover.notes(JOB) + (["It's for somebody who can't read the small print, and hasn't told anybody."] if has("crew") else [])


# ================================================================ the stock room

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 17, 13, Color("0a0c0a"), 0)
	p.sky = false
	p.tint = Color("7a8078")
	p.glow = 0.5
	p.tune = "store"
	p.house("ap", 1, 1, 15, 10, {"roof": "none", "c": "8a8a80", "p": 9})
	p.room("ap", "The stock room", 1, 1, 15, 10, Color("8a8c86"), 1, Color("c8ccc0"), 0)
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_ap_" + id, name_, "", {"reach": 1.7}.merged(more, true))
	p.put("cork", 3.0, 1.09, 0, {}, u.call("rota", "The schedule"))
	p.put("sd_ap_plan", 6.2, 1.06, 0, {}, u.call("map", "A map of the store"))
	p.put("locker", 9.0, 1.5, 0, {"c": "5a7a6a"}, u.call("locker", "A locker"))
	p.put("locker", 9.9, 1.5, 0, {"c": "5a7a6a"})
	p.put("bigshelf", 4.2, 4.6, 0, {"w": 3.4}, u.call("cans", "A shelf of cans", {"reach": 2.0}))
	p.put("bigshelf", 10.4, 4.6, 0, {"w": 3.4})
	p.put("table", 13.6, 2.3, 0, {"w": 1.9, "d": 0.9}, u.call("tags", "Some price tags"))
	p.put("sd_ap_tag", 13.6, 2.3, 0, {}, {"free": true, "y": 0.79})
	p.put("crate", 14.9, 5.6, 0, {}, u.call("box", "A box with a lid"))
	p.put("boxes", 2.2, 8.4, 20, {}, u.call("flat", "Empty boxes"))
	p.put("boxes", 3.9, 9.9, 200, {})
	p.put("mopbucket", 7.4, 8.8, 0, {}, u.call("mop", "The mop"))
	p.put("table", 11.6, 8.6, 0, {"w": 1.5, "d": 0.9})
	p.put("sd_ap_mug", 11.4, 8.6, 0, {}, {"free": true})
	p.put("clock", 12.0, 1.06, 0)
	p.put("icebox", 1.7, 1.6, 0)
	p.put("crate", 15.2, 7.0, 12)
	p.put("boxes", 9.4, 10.2, 170, {})
	p.put("crate", 1.7, 5.4, 4)
	p.put("sd_ap_door", 14.4, 10.9, 180, {}, u.call("out", "The way out", {"reach": 1.5}))
	for q: Array in [[4.5, 5.6], [11.5, 5.6]]: p.put("tube", q[0], q[1], 0, {"lc": "e8f4e8"}, {"free": true})
	p.spots = {"in": Vector3(14.2, 0, 9.4)}


static func prop(what: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	match what:
		"sd_ap_tag": for i in 3: m.at(Vector3(-0.55 + i * 0.5, 0.81 + i * 0.012, 0.05 * i), Vector3(0, i * 23 - 20, 0)).box(Vector3.ZERO, Vector3(0.6, 0.012, 0.42), Color(["f4e04a", "f4f0e0", "f4e04a"][i])).box(Vector3(0, 0.008, 0), Vector3(0.44, 0.004, 0.1), Color("2a2a2a")).at()
		"sd_ap_plan":
			m.box(Vector3(0, 1.6, 0), Vector3(1.7, 1.1, 0.03), Color("f0ece0"))
			for q: Array in [[-0.45, 1.9], [0.35, 1.9], [-0.45, 1.6], [0.35, 1.6]]: m.box(Vector3(q[0], q[1], 0.02), Vector3(0.6, 0.1, 0.01), Color("5a8a6a"))
			var way := [Vector3(0.0, 1.15, 0.03), Vector3(0.0, 1.45, 0.03), Vector3(0.72, 1.45, 0.03), Vector3(0.72, 1.76, 0.03), Vector3(-0.78, 1.76, 0.03), Vector3(-0.78, 2.05, 0.03), Vector3(-0.1, 2.05, 0.03)]
			for i in way.size() - 1: m.bar(way[i], way[i + 1], 0.02, Color("d83a2a"))
			m.ball(way[-1], Vector3(0.05, 0.05, 0.02), Color("d83a2a"))
		"sd_ap_mug":
			m.cyl(Vector3(-0.3, 0.92, 0.1), 0.07, 0.07, 0.28, Color("3a7a5a"), 16).cyl(Vector3(-0.3, 1.09, 0.1), 0.06, 0.05, 0.07, Color("c8ccd4"))
			m.box(Vector3(0.25, 0.8, 0), Vector3(0.4, 0.03, 0.3), Color("4a6a9a")).box(Vector3(0.25, 0.83, 0), Vector3(0.36, 0.02, 0.27), Color("f4f0e4"))
		"sd_ap_door":
			m.box(Vector3(0, 1.05, 0), Vector3(1.0, 2.1, 0.08), Color("6a7a70")).box(Vector3(0, 1.5, 0.05), Vector3(0.36, 0.4, 0.02), Color("c8e0e0"), 0, 0.3)
			m.box(Vector3(0, 0.25, 0.05), Vector3(0.9, 0.4, 0.02), Color("a8aca4"))
		"sd_ap_cart":
			m.size = Vector3(1.0, 1.0, 0.6)
			m.box(Vector3(0, 0.42, 0), Vector3(1.0, 0.05, 0.6), Color("a8aca4")).box(Vector3(0, 0.85, 0), Vector3(1.0, 0.04, 0.6), Color("a8aca4"))
			for x: float in [-0.46, 0.46]: for z: float in [-0.26, 0.26]: m.box(Vector3(x, 0.45, z), Vector3(0.04, 0.9, 0.04), Color("6a7a70"))
			ShGrocery.pack(m, Vector3(-0.3, 0.88, 0), Vector3(0.2, 0.28, 0.2), Color("e8a030"))
			ShGrocery.pack(m, Vector3(0.0, 0.88, 0), Vector3(0.22, 0.34, 0.16), Color("d84a3a"))
			ShGrocery.pack(m, Vector3(0.3, 0.88, 0), Vector3(0.24, 0.3, 0.18), Color("f0ece0"))
		"sd_ap_sign":
			var y: float = _o.get("y", 1.7)
			m.box(Vector3(0, y, 0), Vector3(1.5, 0.52, 0.03), Color("f4e04a"))
			m.say(Vector3(0, y, 0.02), Vector3.ZERO, str(_o.get("t", "")), 0.3, Color("2a2a2a"))
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key == KEY and Game.me != null and not has("crew"):
		var g := Game.me
		g.guard(KID, KID, [Vector3(12.6, 0, 3.7), Vector3(7.4, 0, 3.2), Vector3(2.4, 0, 3.0), Vector3(7.4, 0, 6.8)], {"speed": 1.15, "reach": 4.6})
		g.guard(OLD, OLD, [Vector3(11.4, 0, 7.4), Vector3(5.6, 0, 7.2), Vector3(5.6, 0, 9.6), Vector3(13.2, 0, 6.2)], {"speed": 0.95, "reach": 4.6})
	if p.key != "pudding" or not Sides.on(SIDE.id) and not over(): return
	if Sides.on(SIDE.id) and has("crew") and not has("over") and not p.things.has("sd_ap_cart"):
		var c := corner(p) + Vector3(19.4, 0, 5.0)
		p.put("sd_ap_cart", c.x, c.z, 0, {}, {"id": "sd_ap_cart", "name": "The cart", "reach": 1.7})
	if has("over") and not p.things.has("sd_ap_s0"): _signs(p)


## The big ones stay up, for everybody.
static func _signs(p: Place, only := -1) -> void:
	for i in STOPS.size():
		var id := "sd_ap_s%d" % i
		if only >= 0 and i != only or p.things.has(id): continue
		var c: Vector3 = corner(p) + [Vector3(14.0, 1.12, 7.02), Vector3(5.0, 1.12, 7.02), Vector3(5.2, 1.55, ShGrocery.BACK + 0.86), Vector3(5.0, 1.12, 9.82)][i] # on the front of whatever it's about
		p.put("sd_ap_sign", c.x, c.z, 0, {"t": ["PEACHES", "OATMEAL", "EGGS", "FLOUR"][i], "y": 0.0}, {"id": id, "name": "A very big sign", "free": true, "y": c.y, "reach": 0.1})


# ================================================================ whom he talks to, and what he does

static func wants(id: String) -> bool:
	if id == "@" + BOSS: return G.place == "pudding" and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("over"))
	return id == "sd_ap_cart" and has("crew")


static func verb(id: String) -> String:
	if id == "sd_ap_out": return "Go back to the store"
	if id == "sd_ap_cart": return "Take the next thing" if not shift.is_empty() else "Start"
	return Undercover.verb(id) if id.begins_with("sd_ap_") else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + BOSS and Sides.at(SIDE.id) == Sides.WAITING and g.place.key == "pudding":
		await _begin(s)
		return true
	if not id.begins_with("sd_ap_"): return false
	match id:
		"sd_ap_out": await Undercover.leave(g, JOB)
		"sd_ap_cart": await _cart(s)
		_:
			if not await Undercover.use(s, id): return false
			if seen() == LOOK.size() and not has("crew"): await _crew(s)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key != "pudding" or not Sides.on(SIDE.id): return false
	if id == "@" + BOSS and has("over"):
		await _report(s)
		return true
	if id == "@" + HER and not shift.is_empty():
		g.bark(Fresh.of(["Don't mind me, young man. I know my way around.", "Is it a new apron? It suits you."]), g.place.folk[HER])
		return true
	if not shift.is_empty() and id.begins_with("gr_") and STOPS.any(func(q: Array) -> bool: return "gr_" + q[0] == id):
		_put(g, id.trim_prefix("gr_"))
		return true
	return false


## The door that isn't swinging for him.
static func door(s: Story, lot: String) -> bool:
	if lot != "gr_staff" or not Sides.on(SIDE.id): return false
	if has("crew"):
		s.g.bark("They've sent me out front. With a cart." if not has("over") else "I've handed in my notice. In my head.")
		return true
	return await Undercover.enter(s.g, JOB, "in", 180.0) or true


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[BOSS, "Norbert. You notice things."], ["Norb", "It's more of a condition."], [BOSS, "Somebody's moving my groceries. I put the oatmeal up top. In the morning it's halfway down. The peaches have changed sides."],
		["Norb", "What's missing?"], [BOSS, "Nothing. That's what's keeping me up. Who breaks into a store and TIDIES it?"], ["Norb", "What does your crew say?"], [BOSS, "They say, \"What oatmeal?\" And they start whistling. Both of them. It's not even the same tune."],
		["Norb", "They won't talk in front of the boss."], [BOSS, "No, hon. But they'd talk in front of a new guy."]])
	Disguise.give(g, FIT, true)
	Sound.play("clue")
	await g.talk([["Norb", "There's a paper hat."], [BOSS, "It comes with it."]])
	g.loose()
	Sides.begin(g, SIDE.id)
	g.ui.toast("New outfit: The apron", "Through the staff door, he'll put it on by himself. Nobody looks twice, as long as he looks busy.", Color("ffb070"))


static func _crew(s: Story) -> void:
	var g := s.g
	await g.wait(1.6)
	g.lock()
	for who: String in [KID, OLD]:
		if g.place.folk.has(who): await g.walk(g.place.folk[who], g.place.nearest_free(g.norb.position + (Vector3(1.3, 0, 0.7) if who == KID else Vector3(-1.2, 0, 1.0))), 2.6)
	for who: String in [KID, OLD]: g.face(g.place.folk[who], g.norb)
	g.face(g.norb, g.place.folk[OLD])
	await g.talk([[OLD, "You read slow, son. You read all of it, though."], ["Norb", "I'm... thorough. Who's W?"], [KID, "She comes in three days a week. With, like, a basket."], [OLD, "Used to be she'd pick up a can, and she'd put it in. Then she'd pick up a can, and hold it out here. And then out here."],
		[KID, "And then she'd put it back and buy bread. For a month. Because you can tell it's bread."], ["Norb", "...She can't read the labels."], [OLD, "She hasn't said so. So we haven't either."],
		["Norb", "Why don't you tell Geneva?"], [KID, "Because she'd be super nice about it. On the loudspeaker."], ["Norb", "..."], ["Norb", "She's on the schedule for today."], [OLD, "She is. And my knee's gone, and there's a chemistry test."], [KID, "It's you, new guy."]])
	sub()["crew"] = 1
	g.guards.clear()
	g.loose()
	Sides.found(g, SIDE.id, "It's all for one customer. And today it's my shift.")
	await Undercover.leave(g, JOB)
	Disguise.put_on(g, FIT) # he's still at work
	Extras.people(g.place)
	g.bark("Cans, cereal, the coolers, baking. One thing at a time. And she can't see me do it.")


# ================================================================ one shelf ahead

static func _cart(s: Story) -> void:
	var g := s.g
	if Disguise.wearing() != FIT:
		if Disguise.held(FIT): return g.bark("They've still got my apron.")
		Disguise.put_on(g, FIT)
		g.bark("Apron on. Now I'm furniture.")
	if shift.is_empty():
		g.lock()
		var c := corner(g.place)
		g.place.person(HER, c.x + 12.5, c.z + 13.2, 180.0).set_meta("busy", true)
		shift = {"i": 0, "put": {}, "got": {}, "carry": -1, "path": PackedVector3Array(), "t": 0.0, "lap": 0, "still": 2.5}
		g.face(g.norb, g.place.folk[HER])
		Sound.play("bell", -8.0)
		await g.talk([[HER, "Good afternoon, everybody. I'm only here for four things."], ["Norb", "(She's early.)"]])
		g.loose()
		g.ui.toast("One shelf ahead", "Take a thing from the cart, and put it where it goes before she gets there. Not while she's looking.", Color("ffb070"))
	if shift.carry >= 0:
		g.bark("One at a time. I've still got %s." % (STOPS[shift.carry][1] as String).to_lower())
		return
	var l := range(STOPS.size()).filter(func(i: int) -> bool: return not shift.put.has(STOPS[i][0]))
	if l.is_empty(): return g.bark("That's all of it out. Now I'm just a man near a cart.")
	g.lock()
	var k := await g.ask(l.map(func(i: int) -> String: return STOPS[i][1]))
	g.hush()
	g.loose()
	if shift.is_empty(): return
	shift.carry = l[k]
	Sound.play("item")
	g.bark("%s. That's with the %s." % [STOPS[shift.carry][1], (ShGrocery.AISLES[STOPS[shift.carry][0]][0] as String).to_lower()])


static func _put(g: Game, k: String) -> void:
	var her: Person = g.place.folk.get(HER)
	if shift.carry < 0:
		g.bark("I've got nothing to put there. It's all on the cart, by the staff door." if not shift.put.has(k) else "That one's done. Keep moving.")
		return
	if STOPS[shift.carry][0] != k:
		g.bark("%s? Here? That's how you lose a customer." % STOPS[shift.carry][1])
		return
	if her != null and her.position.distance_to(g.norb.position) < 3.4 and g.place.clear(her.position, g.norb.position) and not g.robot:
		if G.seconds > float(shift.get("hm", -9.0)) + 5.0:
			shift["hm"] = G.seconds
			her.face_to(g.norb.position)
			g.bark("Was that for me, young man?", her)
			g.ui.toast("She's right there", "Wait till she's gone on, or do another shelf first.", UI.AMBER)
		return
	shift.put[k] = 1
	_signs(g.place, shift.carry)
	shift.carry = -1
	Sound.play("item")
	g.bark(Fresh.of(["Eye level. Label out. I was never here.", "There. That's been there for years.", "Down. Turned. Gone."]))


static func tick(g: Game, dt: float) -> void:
	if shift.is_empty(): return
	var p := g.place
	if p == null or p.key != "pudding" or not Sides.on(SIDE.id): return _off(p)
	if g.tied() and not g.robot: return
	var c := corner(p)
	if g.norb.position.distance_to(c + Vector3(13, 0, 8.5)) > 24.0 and not g.robot:
		_off(p)
		g.bark("I walked off in the middle of a shift. She'll be back. I can try it again.")
		return
	if not p.folk.has(HER): return _off(p)
	var her: Person = p.folk[HER]
	her.speed = 0.0
	if shift.still > 0.0:
		shift.still -= dt
		return
	var k: String = STOPS[shift.i][0]
	var to := p.nearest_free(c + (FRONT if shift.has("front") else SPOT[k]))
	if (shift.path as PackedVector3Array).is_empty() and her.position.distance_to(to) > 0.5: shift.path = p.path(her.position, to)
	if her.position.distance_to(to) <= 0.5 or (shift.path as PackedVector3Array).is_empty():
		if shift.has("front"):
			shift.erase("front")
			shift.path = PackedVector3Array()
			shift.still = LOOKING if not g.robot else 0.0
			her.face_to(c + Vector3(12.5, 0, 20))
			g.bark(Fresh.of(["Now, what was I doing over here?", "I only wanted to look at the weather. It's still out there."]), her)
		else: _arrives(g, her, k)
		return
	var way: PackedVector3Array = shift.path
	var d: Vector3 = (way[0] - her.position) * Vector3(1, 0, 1)
	var pace := PACE * (0.75 if Settings.level == 0 or shift.lap > 0 else 1.0) * (30.0 if g.robot else 1.0)
	if d.length() < maxf(0.12, pace * dt):
		her.position += d
		way.remove_at(0)
		shift.path = way
		return
	her.position += d.limit_length(pace * dt)
	her.speed = PACE
	her.turn(atan2(d.x, d.z))


static func _arrives(g: Game, her: Person, k: String) -> void:
	her.face_to(g.place.things["gr_" + k].at)
	shift.path = PackedVector3Array()
	if shift.put.has(k):
		shift.got[k] = 1
		Sound.play("item", -10.0)
		g.bark(STOPS[shift.i][2], her)
	else: g.bark(STOPS[shift.i][3], her)
	shift.still = LOOKING if not g.robot else 0.0
	if shift.got.size() == STOPS.size():
		_done.call_deferred(g)
		shift.still = 999.0
		return
	for n in STOPS.size(): # on to the next one that she hasn't got. After the last, she goes around again
		shift.i = (int(shift.i) + 1) % STOPS.size()
		if shift.i == 0:
			shift.lap += 1
			if not g.robot: g.bark("She's going around again. She thinks it's her.")
		if not shift.got.has(STOPS[shift.i][0]): break
	if STOPS[shift.i][0] == k and not shift.got.has(k): shift.front = true # it's the only one left, so she goes up to the front first, or he'd never get near it


static func _off(p: Place) -> void:
	shift = {}
	if p != null and is_instance_valid(p) and p.folk.has(HER): p.drop(HER)
	if p != null and is_instance_valid(p): for i in STOPS.size(): p.remove("sd_ap_s%d" % i)


static func _done(g: Game) -> void:
	await g.wait(2.0)
	if shift.is_empty() or not Sides.on(SIDE.id): return
	var laps: int = shift.lap
	shift = {}
	g.lock()
	var her: Person = g.place.folk[HER]
	var c := corner(g.place)
	g.cam(c + Vector3(19.5, 0.8, 9.5), 7.5)
	her.position = g.place.nearest_free(c + Vector3(19.6, 0, 9.4))
	if g.place.folk.has(BOSS):
		g.face(her, g.place.folk[BOSS])
		g.face(g.place.folk[BOSS], her)
	await g.talk([[HER, "Four things, and I found every one."] if laps == 0 else [HER, "Four things. I had to go around again. I wasn't paying attention."], [BOSS, "You always do, hon."], [HER, "It's this store. At the other place, everything's so small."], [BOSS, "Small how?"], [HER, "Oh, just in general."]])
	await g.walk(her, c + Vector3(12.5, 0, 13.0), 3.0)
	g.place.drop(HER)
	g.cam_back()
	sub()["over"] = 1
	g.loose()
	g.place.remove("sd_ap_cart")
	Sides.found(g, SIDE.id, "She got all four. Now Geneva's looking at me, and at a sign as big as a pizza.")


static func _report(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[BOSS, "Well? What are they up to in there?"], ["Norb", "..."]])
	var k := await g.ask(["Somebody can't read the small print", "It's not mine to say. It isn't bad"])
	g.hush()
	sub()["told"] = k
	await g.talk([[["Norb", "Somebody can't read the small print. They've been fixing it, so she doesn't have to say so."], [BOSS, "..."], [BOSS, "Four things. And bread, all through November."]],
		[["Norb", "It isn't bad. It's the best thing going on in this building. I can't tell you who it's for."], [BOSS, "..."], [BOSS, "It was a lot of bread, in November."], ["Norb", "I didn't say anything."], [BOSS, "No, hon. You didn't."]]][k])
	await g.talk([["Norb", "They thought you'd be nice about it. On the loudspeaker."], [BOSS, "I would've, too."], [BOSS, "I ordered the small tags. They were four dollars cheaper."], [BOSS, "Leave those big ones up. All of them. If it's for everybody, then it isn't for anybody."], ["Norb", "And the crew?"], [BOSS, "What crew? What oatmeal?"], [BOSS, "Keep the apron. You look like you know where the rice is."]])
	if k == 1: g.bark("She started whistling.")
	Purse.earn(g, 14, "Two shifts, and one that was mostly walking.")
	g.loose()
	Sides.finish(g, SIDE.id)
	Extras.people(g.place)


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the apron, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("disguise")
	shift = {}
	Sides.put(SdTour.SIDE.id, Sides.DONE)
	g.set_hour(14.0, true)
	await g.go("pudding", "sh_gr_in")
	await g.wait(0.5)
	if not can(g.place): return bad.call("it can't happen")
	if not g.place.folk.has(BOSS): return bad.call("she isn't in")
	Sides.put(SIDE.id, Sides.WAITING)
	await use(s, "@" + BOSS)
	if not Sides.on(SIDE.id) or not Disguise.has(FIT): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	Disguise.hold(FIT, true)
	await s.use("gr_staff")
	if G.place == KEY: bad.call("he got in as himself")
	Disguise.hold(FIT, false)
	await s.use("gr_staff")
	if G.place != KEY or Disguise.wearing() != FIT: return bad.call("he can't get in")
	for t: String in Undercover.amiss(g, JOB): bad.call(t)
	if g.guards.size() != 2 or not Disguise.fits(KEY, KID): bad.call("they aren't fooled")
	Disguise.found(g)
	if Disguise.fits(KEY): bad.call("they never find out")
	await Undercover.thrown_out(s)
	if G.place != "pudding" or Disguise.wearing() != "": bad.call("he isn't thrown out")
	await s.use("gr_staff")
	if G.place == KEY: bad.call("he can go straight back in")
	Disguise.sub("out")[KEY] = G.seconds - 100.0
	await s.use("gr_staff")
	if G.place != KEY: return bad.call("they never forget")
	for id: String in JOB.busy: await s.use(id)
	for id: String in LOOK:
		if id == LOOK.keys()[-1]: for i in JOB.quiz.size(): # everything there is to ask
			s.right = JOB.quiz[i].right
			if not await Undercover.quiz(g, JOB, i): bad.call("question %d" % i)
		await s.use(id)
	if not has("crew") or G.place != "pudding": return bad.call("they don't let him in on it")
	if not g.place.things.has("sd_ap_cart"): return bad.call("there's no cart")
	for i in STOPS.size():
		s.right = 0
		await s.use("sd_ap_cart")
		if note().hint == "": bad.call("no hint")
		if i == STOPS.size() - 1: # too late with the last one: she has to go away again, so he can get to it
			for n in 4000:
				if shift.has("front"): break
				tick(g, 0.05)
			if not shift.has("front"): return bad.call("she stands at the last shelf for good")
			var far := 0.0
			for n in 4000:
				if not shift.has("front"): break
				tick(g, 0.05)
				far = maxf(far, g.place.folk[HER].position.distance_to(corner(g.place) + SPOT[STOPS[i][0]]))
			if far < 5.0: bad.call("she only goes %.1f away from the last shelf" % far)
		await s.use("gr_" + STOPS[i][0])
		if not shift.put.has(STOPS[i][0]): bad.call("he can't put out %s" % STOPS[i][1])
		for k in 7: Market.settle(null, g.place, Vector3(400, 0, 400))
		if not g.place.folk.has(HER): return bad.call("she goes home with the market")
	for i in 4000:
		if shift.is_empty() or shift.got.size() == STOPS.size(): break
		tick(g, 0.05)
	if shift.is_empty() or shift.got.size() < STOPS.size(): return bad.call("she never gets around: %s" % shift)
	for i in 400:
		if has("over") and g.busy == 0: break
		await g.get_tree().process_frame
	if not has("over"): return bad.call("she never pays")
	s.right = 1
	await s.use("@" + BOSS)
	if not over() or g.busy != 0: bad.call("it isn't over")
	if not g.place.things.has("sd_ap_s0"): bad.call("the signs are down")
	Disguise.put_on(g, "")
	G.follow = ""
	print("ROBOT the shift's over")


## For tests/jobs.tscn: [place, where, what's gone before].
static func shots() -> Array: return [[KEY, Vector3(9, 0, 6.6), {}], ["pudding", "sh_gr_in", {"crew": 1, "over": 1}], ["pudding", "sh_gr_in", {"crew": 1}]]

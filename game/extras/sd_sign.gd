class_name SdSign
extends RefCounted
## Sign Here. A parcel for City Hall has come back nine times, because there's never anybody in the mail room. Norb takes it over, in the
## brown shorts, and there ISN'T anybody: they've all seen the shorts, and hidden. So he looks for them. What's in the box is why.
## SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_sign"): saw, k (undercover.gd), found {who: 1}, over (only Odessa's left)

const SIDE := {"id": "sd_sign", "n": 3.5, "title": "Sign Here", "sticker": "question", "ahead": true,
	"lead": "There's a parcel nobody'll sign for. It's been to City Hall nine times. Every time, the coffee's hot and the room's empty.",
	"truth": "Nothing's received till it's been stamped \"RECEIVED\". They'd lost the stamp. The new one was in the parcel."}
const KEY := "sdmail"
const FIT := "dl"
const HALL := "cv_hall_dark"
const ODESSA := "Odessa"
const LUNCH := "Man With A Sandwich"
const RUSH := "Woman In A Hurry"
const CLIP := "Man With A Clipboard"
const FACTS := ["A parcel's the only thing you can carry into any building in America. People hold the DOOR for it.", ["@Odessa", "She can tell what's in an envelope by the sound it makes when you say you don't know."]]

## The places somebody could be: [what's on the button, who's there, what he says if it's nobody].
const SPOTS := {
	"sd_sg_plant": ["Look behind the plant", CLIP, ""],
	"sd_sg_coats": ["Look in the coats", RUSH, ""],
	"sd_sg_desk": ["Look under the desk", LUNCH, ""],
	"sd_sg_copier": ["Look behind the copier", "", "There's nobody here. There's a picture of somebody's hand. It's still warm."],
	"sd_sg_cabinet": ["Open the cabinet", "", "It's all rubber bands. There's a drawer for them, and a drawer for the ones that didn't fit."],
	"sd_sg_curtain": ["Look behind the curtain", "", "It's a window. They could have gone OUT of it. ...No. It's painted shut. So they're still in here."]}
const FOUND := {
	CLIP: [[CLIP, "I'm a plant."], ["Norb", "You've got a clipboard."], [CLIP, "I'm an OFFICE plant."], ["Norb", "I need a signature."], [CLIP, "I can't sign for it. If I sign for it, I've got to stamp it."]],
	RUSH: [[RUSH, "I'm just leaving."], ["Norb", "You're in a coat rack."], [RUSH, "I'm leaving very slowly."], ["Norb", "Can you sign for this?"], [RUSH, "I'd love to. But it wouldn't count. And then it'd be my fault that it's here."]],
	LUNCH: [[LUNCH, "..."], ["Norb", "I can see your shoes."], [LUNCH, "Those are the desk's."], ["Norb", "The desk's eating a sandwich."], [LUNCH, "...It's been a long morning, for a desk."]]}

const JOB := {"key": KEY, "clock": "NEITHER RAIN NOR", "side": "sd_sign", "fit": FIT,
	"busy": {"sd_sg_bell": ["Ring the bell", "Ding. ...I heard somebody BREATHE IN.", "Ding. Something in here said \"Shh.\"", "Ding. A bell's no good if they already know."]},
	"look": {
		"sd_sg_mugs": {"verb": "Look at the coffee", "says": "Three cups of coffee, and they're all hot. There's a sandwich with one bite out of it. It's a RECENT bite.", "note": "There are three hot cups of coffee, and nobody there. So there are three of them.", "again": "Three cups. The steam's all leaning the same way. They went in a hurry."},
		"sd_sg_trays": {"verb": "Look at the trays", "says": "The one that says \"IN\" is up to my chin. The one that says \"RECEIVED\" hasn't got anything in it. It's got DUST in it.", "note": "The \"IN\" tray's up to his chin. The \"RECEIVED\" tray's empty.", "again": "There's mail in here from two Christmases ago. One of them's from me."},
		"sd_sg_rule": {"verb": "Read the notice", "says": "\"NOTHING HAS BEEN RECEIVED UNTIL IT HAS BEEN STAMPED 'RECEIVED'.\" And there's a hook under it. There's nothing on the hook.", "note": "Nothing counts until it's been stamped \"RECEIVED\". Under the notice there's a bare hook.", "again": "It's a small hook. It's for something about the size of a doorknob."}},
	"out": [[["Norb", "..."]]]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func found() -> Dictionary: return Undercover.table(JOB, "found")
static func known() -> bool: return Undercover.many(JOB) == JOB.look.size() and found().size() == FOUND.size()
static func open() -> bool: return G.hour >= 8.0 and G.hour < 17.0
static func can(p: Place) -> bool: return p.key == "pudding" and SdApron.over() and G.chapter >= 4 and p.things.has(HALL) and p.get_meta("shops", {}).has("po")
static func gate(p: Place) -> Vector3: return p.nearest_free(p.things[HALL].at + Vector3(0, 0, 1.2))


static func note() -> Dictionary:
	if has("over"): return {"hint": "It's been signed for, and it's been stamped. Odessa's at the post office till 5. She'll want the slip.", "at": "@" + ODESSA}
	if G.place != KEY: return {"hint": "The parcel's for the mail room at City Hall. That's past the lady at the window, down the dark hallway. They're in from 8 to 5.", "at": HALL}
	if found().size() < FOUND.size(): return {"hint": "The coffee's hot, and there's nobody here. They saw the shorts. They're hiding. %d of %d." % [found().size(), FOUND.size()], "at": "", "place": KEY}
	if not known(): return {"hint": "That's all of them. None of them can sign, and it's got something to do with a stamp. I'll read what's on the walls.", "at": "", "place": KEY}
	return {"hint": "I think I know what's in the box. I'll put it on the desk, and tell them.", "at": "sd_sg_mugs", "place": KEY}


static func got() -> Array:
	var l: Array = ["It's one small parcel, for the mail room at City Hall. It's come back nine times."]
	return l + Undercover.notes(JOB) + (["If they sign for it, they've got to stamp it."] if found().has(CLIP) else [])


# ================================================================ the mail room

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 15, 12, Color("0a0808"), 0)
	p.sky = false
	p.tint = Color("a89c84")
	p.glow = 0.5
	p.tune = "sneaky"
	p.house("sg", 1, 1, 13, 9, {"roof": "none", "c": "c8bca0", "p": 13})
	p.room("sg", "The mail room", 1, 1, 13, 9, Color("8a7c68"), 5, Color("7a8a78"), 17)
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_sg_" + id, name_, "", {"reach": 1.6}.merged(more, true))
	p.put("sd_sg_trays", 3.0, 1.5, 0, {}, u.call("trays", "The trays"))
	p.put("sd_sg_rule", 5.6, 1.06, 0, {}, u.call("rule", "A notice, and a hook"))
	p.put("sd_sg_cabinet", 7.8, 1.45, 0, {}, u.call("cabinet", "A filing cabinet"))
	p.put("sd_sg_curtain", 10.6, 1.08, 0, {}, u.call("curtain", "A curtain"))
	p.put("sd_sg_coats", 1.5, 4.6, 90, {}, u.call("coats", "The coats"))
	p.put("table", 6.6, 5.4, 0, {"w": 2.4, "d": 1.0}, u.call("mugs", "The desk"))
	p.put("sd_sg_mugs", 6.6, 5.4, 0, {}, {"free": true})
	p.put("table", 11.6, 6.6, 0, {"w": 1.8, "d": 0.9}, u.call("desk", "The other desk"))
	p.put("sd_sg_shoes", 11.6, 6.6, 0, {}, {"free": true})
	p.put("sd_sg_copier", 12.9, 3.2, 270, {}, u.call("copier", "The copier"))
	p.put("sd_sg_plant", 1.8, 8.4, 0, {}, u.call("plant", "A big plant"))
	p.put("sd_sg_bell", 9.2, 9.1, 180, {}, u.call("bell", "A bell"))
	p.put("sd_ap_door", 5.4, 9.9, 180, {}, u.call("out", "The hallway", {"reach": 1.5}))
	for q: Array in [[4.0, 3.4], [10.6, 4.4]]: p.put("tube", q[0], q[1], 0, {"lc": "f4ecd0"}, {"free": true})
	p.spots = {"in": Vector3(5.6, 0, 8.6), "desk": Vector3(6.6, 0, 6.6)}


static func prop(what: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match what:
		"sd_sg_trays":
			m.size = v.call(1.9, 1.4, 0.7)
			m.box(v.call(0, 0.4, 0), v.call(1.9, 0.8, 0.7), Color("6a5a48"), 1)
			for x: float in [-0.48, 0.48]: m.box(v.call(x, 0.84, 0), v.call(0.74, 0.08, 0.54), Color("8a8e96"), 0, 0.1).box(v.call(x, 0.6, 0.36), v.call(0.6, 0.16, 0.01), Color("f4f0e0"))
			for i in 22: m.box(v.call(-0.48 + 0.05 * sin(i * 2.3), 0.9 + i * 0.045, 0.03 * cos(i * 1.7)), v.call(0.56, 0.04, 0.38), Color(["f4f0e4", "e8dcc0", "d8e0e8", "f0e8d0"][i % 4]))
		"sd_sg_rule":
			m.box(v.call(0, 1.7, 0.02), v.call(1.0, 0.7, 0.04), Color("f4f0e4"))
			for i in 3: m.box(v.call(0, 1.86 - i * 0.16, 0.045), v.call([0.8, 0.7, 0.4][i], 0.06, 0.004), Color("3a3a3a"))
			m.box(v.call(0, 1.18, 0.03), v.call(0.2, 0.14, 0.04), Color("8a6a44")).bar(v.call(0, 1.18, 0.05), v.call(0, 1.16, 0.15), 0.014, Color("d8b050")).bar(v.call(0, 1.16, 0.15), v.call(0, 1.21, 0.16), 0.014, Color("d8b050"))
		"sd_sg_cabinet":
			m.size = v.call(0.9, 1.5, 0.7)
			m.box(v.call(0, 0.74, 0), v.call(0.86, 1.48, 0.66), Color("7a8478"))
			for i in 4: m.box(v.call(0, 0.22 + i * 0.35, 0.335), v.call(0.78, 0.31, 0.02), Color("8a9488")).box(v.call(0, 0.26 + i * 0.35, 0.355), v.call(0.2, 0.03, 0.02), Color("d0d0d4"))
		"sd_sg_curtain":
			m.bar(v.call(-0.95, 2.3, 0.1), v.call(0.95, 2.3, 0.1), 0.025, Color("d8b050"))
			for i in 9: m.box(v.call(-0.84 + i * 0.21, 1.2, 0.1 + 0.05 * (i % 2)), v.call(0.215, 2.16, 0.07), Color("8a4a3a").darkened(0.08 * (i % 2)))
		"sd_sg_coats":
			m.size = v.call(1.9, 1.8, 0.7)
			for x: float in [-0.9, 0.9]: m.bar(v.call(x, 0, 0), v.call(x, 1.75, 0), 0.03, Color("6a4a30"))
			m.bar(v.call(-0.9, 1.72, 0), v.call(0.9, 1.72, 0), 0.03, Color("6a4a30"))
			for i in 6: m.soft(v.call(-0.7 + i * 0.28, 1.08, 0), v.call(0.26, 1.16, 0.5), 0.1, Color(["8a7a5a", "4a5a6a", "a85a4a", "3a3a44", "6a7a5a", "b8a080"][i]), 15)
			for x: float in [0.08, 0.26]: m.soft(v.call(x, 0.06, 0.12), v.call(0.12, 0.12, 0.28), 0.05, Color("c83a4a"))
		"sd_sg_mugs":
			for i in 3: m.cyl(v.call(-0.8 + i * 0.5, 0.76, 0.18 - 0.2 * (i % 2)), 0.07, 0.07, 0.14, Color(["c84a3a", "e8e0d0", "4a7aa8"][i])).ball(v.call(-0.8 + i * 0.5, 0.96, 0.18 - 0.2 * (i % 2)), v.call(0.014, 0.05, 0.014), Color("d8d0c0"))
			m.cyl(v.call(0.8, 0.76, 0), 0.18, 0.18, 0.02, Color("f4f4f4")).box(v.call(0.8, 0.82, 0), v.call(0.22, 0.09, 0.16), Color("e0b878")).box(v.call(0.8, 0.82, 0), v.call(0.23, 0.025, 0.17), Color("6aa050"))
		"sd_sg_shoes":
			for x: float in [-0.2, 0.06]: m.soft(v.call(x, 0.06, 0.4), v.call(0.14, 0.12, 0.3), 0.05, Color("5a3a24"))
			m.box(v.call(0, 0.38, -0.02), v.call(1.66, 0.7, 0.05), Color("6a4a30"))
			m.box(v.call(0.5, 0.79, 0), v.call(0.36, 0.05, 0.26), Color("f4f0e4"))
		"sd_sg_copier":
			m.size = v.call(1.2, 1.1, 0.8)
			m.box(v.call(0, 0.5, 0), v.call(1.2, 1.0, 0.76), Color("c8c8c0")).box(v.call(0, 1.04, 0), v.call(1.1, 0.09, 0.7), Color("5a5e66")).box(v.call(0.68, 0.7, 0), v.call(0.22, 0.03, 0.4), Color("f4f0e4")).ball(v.call(0.42, 1.0, 0.39), v.call(0.03, 0.03, 0.02), Color("60e070"), 0, 1.0)
		"sd_sg_plant":
			m.size = v.call(0.9, 1.7, 0.9)
			m.cyl(v.call(0, 0, 0), 0.28, 0.36, 0.5, Color("a85a3a"))
			for i in 11: m.bar(v.call(0, 0.45, 0), v.call(cos(i * 0.57) * 0.6, 1.0 + 0.09 * i, sin(i * 0.57) * 0.5), 0.02, Color("4a7a3a")).ball(v.call(cos(i * 0.57) * 0.6, 1.0 + 0.09 * i, sin(i * 0.57) * 0.5), v.call(0.2, 0.06, 0.16), Color("5a9a4a").darkened(0.05 * (i % 3)))
			m.box(v.call(0.34, 0.5, 0.42), v.call(0.26, 0.36, 0.03), Color("a8783a")).box(v.call(0.34, 0.49, 0.44), v.call(0.21, 0.29, 0.01), Color("f8f4e8"))
		"sd_sg_bell":
			m.size = v.call(0.9, 1.0, 0.5)
			m.box(v.call(0, 0.46, 0), v.call(0.9, 0.92, 0.5), Color("6a5a48"), 1).cyl(v.call(0, 0.93, 0), 0.13, 0.13, 0.02, Color("3a3a40")).ball(v.call(0, 0.96, 0), v.call(0.11, 0.09, 0.11), Color("e0c050"), 0, 0.3)
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key != KEY or has("over"): return
	for who: String in found(): _out(p, who)


## Out from wherever they were, and standing by the desk.
static func _out(p: Place, who: String) -> void:
	var at: Vector3 = {CLIP: Vector3(4.4, 0, 4.3), RUSH: Vector3(6.6, 0, 3.9), LUNCH: Vector3(8.8, 0, 4.4)}[who]
	if not p.folk.has(who): p.person(who, at.x, at.z, 0, "stand", who)


static func wants(id: String) -> bool:
	if id == "@" + ODESSA: return G.place == "pudding" and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("over"))
	return id == "sd_sg_mugs" and G.place == KEY and Sides.on(SIDE.id) and known() and not has("over")


static func verb(id: String) -> String:
	if id == "sd_sg_out": return "Back up the hallway"
	if id == "sd_sg_mugs" and known() and not has("over"): return "Put the parcel down"
	if SPOTS.has(id): return SPOTS[id][0]
	return Undercover.verb(id) if id.begins_with("sd_sg_") else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + ODESSA and Sides.at(SIDE.id) == Sides.WAITING and g.place.key == "pudding":
		await _begin(s)
		return true
	if not id.begins_with("sd_sg_"): return false
	if SPOTS.has(id): await _seek(g, id)
	elif id == "sd_sg_out": await Undercover.leave(g, JOB)
	elif id == "sd_sg_mugs" and known() and not has("over"): await _box(s)
	else: return await Undercover.use(s, id)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if g.place.key == "pudding":
		if id == "@" + ODESSA and Sides.on(SIDE.id) and has("over"):
			await _report(s)
			return true
		if id == HALL and Sides.on(SIDE.id) and not has("over"):
			var new := not has("met")
			if await Undercover.enter(g, JOB, "in", 180.0) and new:
				sub()["met"] = 1
				g.bark("There IS a light switch. It's at this end. ...\"Delivery!\"")
			return true
		return false
	if g.place.key != KEY or not id.begins_with("@") or not FOUND.has(id.trim_prefix("@")): return false
	var who := id.trim_prefix("@")
	g.face(g.place.folk[who], g.norb)
	g.bark({CLIP: "We had a stamp. It went home in somebody's pocket. Nobody's owned up.", RUSH: "If it isn't stamped, it isn't here. And if it isn't here, I haven't seen it.", LUNCH: "We ordered a new one. It never came. Nothing ever comes."}[who], g.place.folk[who])
	return true


static func _seek(g: Game, id: String) -> void:
	var who: String = SPOTS[id][1]
	if who == "":
		g.bark(SPOTS[id][2])
		return
	if found().has(who):
		g.bark("There's nobody there now. They're over by the coffee.")
		return
	g.lock()
	var p := g.place.person(who, g.place.things[id].at.x, g.place.things[id].at.z, 0, "stand", who)
	p.position = g.place.nearest_free(g.norb.position + Vector3(0.9, 0, 0.3))
	g.face(p, g.norb)
	g.face(g.norb, p)
	Sound.play("pop", -4.0)
	found()[who] = 1
	await g.talk(FOUND[who])
	await g.ui.fade(1.0, 0.25)
	g.place.folk.erase(who)
	g.place.things.erase("@" + who)
	p.queue_free()
	_out(g.place, who)
	await g.ui.fade(0.0, 0.25)
	g.loose()
	if found().size() == FOUND.size(): g.bark("That's three, for three cups of coffee. There isn't one pen between them.")
	G.save()


static func _box(s: Story) -> void:
	var g := s.g
	g.lock()
	g.norb.position = g.place.nearest_free(g.place.spots.desk)
	g.norb.turn(PI, true)
	g.cam(Vector3(6.6, 0.8, 4.9), 6.0)
	await g.talk([["Norb", "I can't open it. That's a federal crime. But I can say what's IN it."], [RUSH, "You're the delivery man."], ["Norb", "I'm thorough."]])
	while true:
		var k := await g.ask(["Rubber bands", "Your stamp", "A bill"])
		g.hush()
		if k == 1: break
		Sound.play("bonk", -10.0)
		await g.talk([[["Norb", "It's rubber bands."], [CLIP, "We've got rubber bands. We've got a drawer."]], [], [["Norb", "It's a bill."], [LUNCH, "Then we REALLY haven't received it."]]][k])
	await g.talk([["Norb", "It's your stamp. You ordered a new one."], [CLIP, "..."], [CLIP, "It's been here nine times."], ["Norb", "And you couldn't take it, because you hadn't got a stamp."], [RUSH, "Well, open it! Somebody OPEN it!"]])
	Sound.play("rustle", -2.0)
	await g.wait(0.7)
	await g.talk([[CLIP, "\"RECEIVED.\" ...It's got the little handle."], [LUNCH, "Do the parcel first. Do it properly."]])
	Sound.play("stamp", 0.0)
	await g.wait(0.6)
	await g.talk([[RUSH, "Now do the REST of it."]])
	for i in 5:
		Sound.play("stamp", -2.0, 1.0 + i * 0.05)
		await g.wait(0.22)
	await g.talk([[CLIP, "Here's one from two years ago. \"Dear Mayor. About the sky.\""], ["Norb", "..."], [CLIP, "It's from an N. Plunkett. Do you know him? You deliver around there."], ["Norb", "I've seen him about."]])
	Sound.play("stamp", 0.0)
	await g.wait(0.5)
	await g.talk([["Norb", "(It says received.)"], ["Norb", "(I've been received.)"]])
	sub()["over"] = 1
	g.loose()
	Sides.found(g, SIDE.id, "They couldn't take the parcel without the stamp, and the stamp was in the parcel. It's been signed for. Odessa needs the slip.")
	g.cam_back()
	await Undercover.leave(g, JOB)


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[ODESSA, "Next. Good, it's you. You're nosy, and you walk."], ["Norb", "I'm THOROUGH, and I walk."], [ODESSA, "I've got a parcel for City Hall. The mail room. It's gone out nine times, and it's come back nine times. \"Nobody there.\""], ["Norb", "In the daytime?"],
		[ODESSA, "At two in the afternoon. With the lights on. My carrier says the coffee's still hot, baby."], ["Norb", "..."], ["Norb", "They heard him coming."], [ODESSA, "I can't close my books with that in them. And I can't send it back, there's no sender. It just says \"As ordered.\""],
		["Norb", "They'd have to see somebody who wouldn't go away."], [ODESSA, "There's a uniform, from when we had a second man. It's brown, and it's shorts. You keep it. Just don't bring me back that box."]])
	if not Disguise.has(FIT): Disguise.give(g, FIT)
	g.loose()
	Sides.begin(g, SIDE.id)


static func _report(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[ODESSA, "You haven't got a box."], ["Norb", "I've got a slip. It's been signed three times."], [ODESSA, "And stamped? They haven't stamped a thing in two years."], ["Norb", "That's what was in it."], [ODESSA, "..."],
		[ODESSA, "It was the stamp?"], ["Norb", "They were hiding from it."], [ODESSA, "Twenty-six years, and that's the best one. That beats the boy with the postage on."], [ODESSA, "That's what a carrier gets for nine trips. You did it in one. Next."], ["Norb", "There's nobody el..."], [ODESSA, "NEXT."]])
	Purse.earn(g, 14, "Nine trips, at the going rate.")
	g.loose()
	Sides.finish(g, SIDE.id)


# ================================================================ a test

static func shots() -> Array: return [[KEY, Vector3(6.4, 0, 7.6), {}, 11.0], [KEY, "desk", {"found": {CLIP: 1, RUSH: 1, LUNCH: 1}}, 11.0]]


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the parcel, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("disguise")
	Sides.put(SdApron.SIDE.id, Sides.DONE)
	G.chapter = maxi(G.chapter, 4)
	g.set_hour(11.0, true)
	await g.go("pudding", "sh_po_in")
	await g.wait(0.5)
	if not can(g.place): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	await use(s, "@" + ODESSA)
	if not Sides.on(SIDE.id) or not Disguise.has(FIT): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	await s.use(HALL)
	if G.place != KEY: return bad.call("he can't get in")
	for t: String in Undercover.amiss(g, JOB): bad.call(t)
	for id: String in SPOTS:
		if g.place.path(g.place.spots["in"], g.place.nearest_free(g.place.things[id].at)).is_empty(): bad.call("he can't get to " + id)
		await s.use(id)
		await s.use(id)
	if found().size() != 3: bad.call("there aren't three of them")
	for id: String in JOB.busy.keys() + JOB.look.keys(): await s.use(id)
	for who: String in FOUND: await s.use("@" + who)
	if not known(): return bad.call("he never knows")
	s.right = 1
	await s.use("sd_sg_mugs")
	if not has("over") or G.place != "pudding": return bad.call("it doesn't end")
	if g.place.path(g.norb.position, g.place.spots.get("sh_po_in", g.norb.position)).is_empty(): bad.call("he's stuck in City Hall")
	await s.use("@" + ODESSA)
	if not over() or g.busy != 0: bad.call("it isn't over")
	Disguise.put_on(g, "")
	G.follow = ""
	print("ROBOT signed for")

class_name KnBoxes
extends RefCounted
## Sneaking 5 and 8 (knacks.gd): in through a window at Falls Box Co., past a man who's counting. What's in the last aisle is what holds
## up the lid of every pizza in the county. At 8 he can get to the door at the back of it. SPOILERS: docs/spoilers/knacks-SPOILERS.md

const KEY := "kn_box"
const HIM := "Man With A Clipboard"
const HER := "Living Statue"
const PLACES := {KEY: {"door": "in", "out": "kn_b_out", "zoom": 11.0, "clock": "INVENTORY TODAY", "notes": [[3, 13, "The window"], [15, 7, "What IS that?"], [20, 7, "Somebody's humming"]]}}
const CARD := Color("a9824f")
const FOUND := [["Norb", "It's them. It's the little tables."], ["Norb", "\"TABLE, MINIATURE. HOLDS THE LID UP.\" Forty to a tray. Nine trays."], ["Norb", "I've taken these out of the pizza my whole life. I've set them for dinner. I thought they were a gift."],
	["Norb", "..."], ["Norb", "Who makes a table that small, and doesn't make a chair?"], [null, "creak"], ["Norb", "There's somebody behind that door."]]
const HERS := [[HER, "Shut the door. There's a draft, and I've got varnish out."], ["Norb", "You're the statue. From the sidewalk."], [HER, "Days, I'm a statue. Nights and lunch hours, I'm here."], ["Norb", "You're making chairs."],
	[HER, "I stand still for nine hours a day. What do you think I think about?"], ["Norb", "Do they know? Out front?"], [HER, "The man with the clipboard counted me in the spring. I'm down as a fixture."],
	["Norb", "Where do they go?"], [HER, "One in every thousand boxes. Next to the table."], ["Norb", "Why only one?"], [HER, "Two's furniture. One's an invitation."], [HER, "Here. You came in by the window. You've earned a seat."]]
const AFTER := [[HER, "Watch the varnish."], [HER, "Did you put it by the table?"], [HER, "I held still for a pigeon today. It was mutual."], [HER, "Oak, for the big orders. For you I used maple."]]
const SEEN := [[[HIM, "Four thousand and six. Four thousand and... who are you?"], ["Norb", "...Four thousand and seven?"], [HIM, "Ha. Very good. Out."]], [[HIM, "One thousand and one. One thousand and... oh, come on."], ["Norb", "You were doing really well."]],
	[[HIM, "I had it. I had the whole north wall."], ["Norb", "I could help you count."], [HIM, "You could help me by being a box."]]]
const LOOKS := {}


static func in_() -> bool: return G.place == KEY


# ================================================================ the way in

static func people(p: Place) -> void:
	if p.key == "basement": _at_home(p)
	if p.key == "pudding" and p.things.has("ld_b_door") and not p.things.has("kn_b_in"):
		var at: Vector3 = p.things["ld_b_door"].at + Vector3(6.0, 0, 0.55)
		p.put("kn_crate", at.x, at.z, 0, {}, Places.u("kn_b_in", "A window, and a crate", "", {"reach": 1.5}))
		p.spots["kn_b_in"] = at + Vector3(0, 0, 0.9)
	if p.key != KEY: return
	if Knacks.can("sneak", 8): p.unlock("kn_b_back")
	var by := func(a: float, b: float) -> float: return Settings.by(a, b)
	var late := Knacks.did("box_5")
	var l := [Vector3(6.9, 0, 3.0), Vector3(6.9, 0, 7.6), Vector3(10.9, 0, 7.6), Vector3(10.9, 0, 12.6), Vector3(14.9, 0, 12.6), Vector3(14.9, 0, 3.0), Vector3(10.9, 0, 3.0), Vector3(10.9, 0, 7.6), Vector3(6.9, 0, 7.6), Vector3(6.9, 0, 12.6), Vector3(3.0, 0, 9.0), Vector3(3.0, 0, 3.0)]
	Game.me.guard(HIM, HIM, l, {"reach": by.call(4.2, 5.4) + (0.6 if late else 0.0), "speed": by.call(1.15, 1.5) + (0.2 if late else 0.0)})
	p.person(HER, 20.4, 5.2, 0)


static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 25, 16, Color("0a0a0c"), 0)
	p.sky = false
	p.tint = Color("a8a090")
	p.glow = 0.62
	p.tune = "audit"
	p.house("kb", 1, 1, 22, 14, {"roof": "none", "c": "6a5a48", "p": 13})
	for i in 4: p.room("kb", "Aisle %d" % (i + 1), 1 + i * 4, 1, 4, 14, Color("8a8478"), 13, CARD, 13)
	p.room("kb", "The back", 17, 1, 6, 14, Color("9a7a52"), 1, Color("7a8a80"), 0)
	for x: int in [5, 13]: # two ways through each stack, one at each end, and one in the middle of the middle one
		p.gap(x, 2, 1, 2)
		p.gap(x, 12, 1, 2)
	p.gap(9, 7, 1, 2)
	p.gap(9, 2, 1, 1)
	p.gap(5, 7, 1, 1)
	p.door(17, 7, 1, {"id": "kn_b_back", "name": "A door with a light under it", "lock": "It's got a squeak in it. I can hear the squeak from here. I'd have to be a lot quieter than this. (Needs Sneaking 8)", "c": "7a5638"})
	p.window(2, 15, 0, 3)
	p.put("kn_crate", 2.6, 14.2, 0, {}, Places.u("kn_b_out", "Out of the window", "", {"reach": 1.4}))
	for q: Array in [[1.8, 2.0, 0], [4.1, 6.4, 90], [1.8, 10.4, 0], [8.1, 5.2, 90], [5.9, 10.4, 90], [12.1, 5.0, 90], [9.8, 10.2, 90], [12.0, 1.8, 0], [16.0, 1.9, 0], [16.1, 10.6, 90]]: p.put("boxes", q[0], q[1], q[2], {"t": ["BOXES", "BOXES\n(FLAT)", "BOXES\nFOR BOXES"][int(q[0]) % 3]})
	for q: Array in [[3, 4], [3, 11], [7, 8], [11, 4], [11, 12], [15, 5], [15, 11]]: p.put("tube", q[0], q[1], 0, {"lc": "fff0d0"}, {"free": true})
	p.put("bulb", 20.0, 6.0, 0, {"lc": "ffd8a0", "e": 1.2, "r": 7.0}, {"free": true})
	p.put("kn_tray", 14.0, 7.6, 90, {}, Places.u("kn_b_tray", "Trays of something very small", "", {"reach": 1.4}))
	p.put("kn_tray", 14.0, 9.2, 90, {})
	p.put("kn_tray", 20.4, 4.1, 0, {"chairs": true}, Places.u("kn_b_chairs", "Very small chairs", "There's a row for tall people. It's an eighth of an inch.", {"reach": 1.4}))
	p.put("workbench", 21.4, 9.4, 270)
	p.put("stool", 18.6, 10.4, 0, {}, Places.u("kn_b_stool", "A full size stool", "It's got dust on it. She doesn't sit in her own shop. Bakers don't eat bread.", {"reach": 1.2}))
	p.spots = {"in": Vector3(3.4, 0, 13.2)}


static func verb(id: String) -> String:
	return {"kn_b_in": "Climb in the window" + Knacks.how("sneak", 5), "kn_b_out": "Climb out", "kn_b_tray": "Look closer"}.get(id, "")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"kn_b_in":
			if not Knacks.can("sneak", 5): g.bark(Fresh.of(["It's open about a foot. There's a man in there, counting. I'd get one leg in, and he'd count it.", "I can hear him in there. \"Six hundred and two.\" I'd need quieter feet."]))
			elif s.cases_open(): await s._travel(KEY, "in")
			return true
		"kn_b_out":
			await s._travel("pudding", "kn_b_in")
			return true
		"kn_b_tray":
			if Knacks.did("box_5"): g.bark("Three hundred and sixty little tables. And one man, standing." if not Knacks.did("box_8") else "They look less lonely, now that I know.")
			else:
				s.let_by = true # he's stopped to write it down
				await s._case_talk(FOUND)
				s.let_by = false
				Knacks.done("box_5")
				Traits.learn("sneak", 10.0)
				g.ui.toast("One very small table", "In the coat. It's going on the pizza boxes, at home.", Color("9ad0ff"))
			return true
		"@" + HER:
			if not in_(): return false
			if not Knacks.did("box_8"):
				await s._case_talk(HERS)
				Knacks.done("box_8")
				Traits.learn("sneak", 10.0)
				G.cred += 2
				g.ui.toast("One very small chair", "It goes with the table. That's a set.", Color("9ad0ff"))
			else: await g.talk([Fresh.of(AFTER)])
			return true
	return false


## He's walked back the way the rest of the game does it (nabbed.gd), or to the window, for as long as that's not there.
static func caught(s: Story) -> bool:
	if not in_(): return false
	var g := s.g
	var n := Knacks.num("box_seen")
	Knacks.box()["box_seen"] = n + 1
	await g.wait(0.3)
	await s._case_talk(SEEN[n % SEEN.size()])
	if ResourceLoader.exists("res://extras/nabbed.gd"):
		await load("res://extras/nabbed.gd").call("back", s, "in")
		return true
	await g.go(KEY, "in", 0.0)
	Sound.play("door", -6.0)
	await g.ui.fade(0.0, 0.4)
	return true


## What he brought back, on the pizza boxes in the basement. That's where it'd be.
static func _at_home(p: Place) -> void:
	var set_ := 0 if not Knacks.did("box_5") else 2 if Knacks.did("box_8") else 1
	if set_ == 0 or int(p.get_meta("kn_set", 0)) == set_: return
	p.set_meta("kn_set", set_)
	if p.things.has("kn_set"): p.remove("kn_set")
	p.put("kn_tiny", 5.35, 7.8, 40, {"s": 1.7, "chair": set_ == 2}, Places.u("kn_set", "A very small table" if set_ == 1 else "A very small table, and a chair", "It's the right height for a crumb. I've left it one." if set_ == 1 else "It's set for one. It's been set for one all week. I keep the crumb fresh.", {"free": true, "y": _top(p), "reach": 1.3}))


static func _top(p: Place) -> float:
	for n: Node in p._still.get_children():
		if n is Node3D and n.position.distance_to(Vector3(5.35, 0, 7.8)) < 0.05 and n.has_meta("size"): return (n.get_meta("size") as Vector3).y
	return 0.25


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: boxes, " + t)
	var s := g.story
	Knacks.box().clear()
	await g.go("pudding", "square")
	if not g.place.things.has("kn_b_in"): return bad.call("there's no window")
	if g.place.path(g.place.spots.square, g.place.spots["kn_b_in"]).is_empty(): bad.call("he can't walk to the window")
	G.skills["sneak"] = Traits.need(4)
	await s.use("kn_b_in")
	if in_(): return bad.call("in at level 4")
	G.skills["sneak"] = Traits.need(5)
	await s.use("kn_b_in")
	if not in_(): return bad.call("not in at level 5")
	var p := g.place
	for id: String in ["kn_b_tray", "kn_b_out"]:
		var w := p.path(p.spots["in"], p.nearest_free(p.things[id].at))
		if w.is_empty() or w[-1].distance_to(p.things[id].at) > 1.6: bad.call("can't get to " + id)
	var w := p.path(p.spots["in"], Vector3(20.4, 0, 6.2))
	if not w.is_empty() and w[-1].x > 17.0: bad.call("the back's open")
	await s.caught()
	if not in_() or g.busy != 0 or Knacks.num("box_seen") != 1: bad.call("being seen")
	await s.use("kn_b_tray")
	if not Knacks.did("box_5"): bad.call("he didn't see them")
	await s.use("kn_b_out")
	if g.place.key != "pudding": bad.call("he's still in there")
	await g.go("basement", "start")
	if not g.place.things.has("kn_set"): bad.call("it isn't at home")
	G.skills["sneak"] = Traits.need(8)
	await g.go(KEY, "in")
	w = g.place.path(g.place.spots["in"], Vector3(20.4, 0, 6.2))
	if w.is_empty() or w[-1].x < 18.0: bad.call("the back's still shut")
	await s.use("@" + HER)
	await s.use("@" + HER)
	if not Knacks.did("box_8"): bad.call("she didn't say")
	await g.go("basement", "start")
	if g.place.get_meta("kn_set", 0) != 2: bad.call("no chair at home")
	await g.go("pudding", "square")
	print("BOXES: in and out")

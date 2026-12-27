class_name KnEye
extends RefCounted
## Detecting (knacks.gd): small things in town that he only stops for once he's good at it. He says what he makes of each, and leaves a
## numbered card. The last one leads to something. And going back over his notes on a case, which rules out a clue that proves nothing
## (proof.gd, for as long as that's there). SPOILERS: docs/spoilers/knacks-SPOILERS.md

const AGAIN := "Go back over my notes"
const SPOTS := {
	"eye_bus": {"at": 2, "by": "busstop", "off": [-2.4, 1.0], "name": "Two heel marks", "say": [["Norb", "Somebody stands here every morning. The left heel's deeper. He leans left."], ["Norb", "The bus comes from the right. ...He isn't looking for the bus. He's looking at whoever's on the bench."]]},
	"eye_mat": {"at": 2, "by": "dinerdoor", "off": [1.5, 1.2], "name": "A doormat", "say": [["Norb", "It's worn out on the inside half. The outside half's like new."], ["Norb", "They come in fast, and they leave slowly."]]},
	"eye_glass": {"at": 2, "by": "libdoor", "off": [-2.2, 1.0], "name": "A clean spot on the window", "say": [["Norb", "One clean spot. It's the size of a forehead, and it's three feet up."], ["Norb", "Somebody small wants to know if it's open yet."]]},
	"eye_rail": {"at": 5, "by": "cv_hall", "off": [1.6, 0.8], "name": "A handrail", "say": [["Norb", "It's shiny on the way up, and dull on the way down."], ["Norb", "They hold on, going in to City Hall. Coming out, they've got both hands full."]]},
	"eye_weeds": {"at": 5, "by": "cv_elem", "off": [2.0, 1.2], "name": "A row of dandelions", "say": [["Norb", "Every one's been blown, from the school door to right here. After that, nobody's touched them."], ["Norb", "This is where his ride was parked."]]},
	"eye_rice": {"at": 5, "by": "ld_d_church", "off": [1.8, 1.2], "name": "Rice, in a crack", "say": [["Norb", "It's rice. That's from at least three weddings."], ["Norb", "And one jelly bean. Somebody ran out of rice, and didn't want to be the one who stopped."]]},
	"eye_nail": {"at": 8, "by": "sh_vi", "off": [2.6, 0.8], "name": "A nail in a wall", "find": "club", "say": [["Norb", "There's a groove in this nail. It's from string. Years of string."], ["Norb", "It'd go straight across the street, about as high as a kid's window. Two cans, and a string."], ["Norb", "So there's another nail. It'll be by the hardware store. I bet they left the can."]]},
}


## Whether anybody's written the part that going over his notes belongs to. It's in another file, and it may come later.
static func _proof() -> GDScript: return load("res://extras/proof.gd") if ResourceLoader.exists("res://extras/proof.gd") else null
static func notes() -> bool: return _proof() != null


## How many more times he can go back over his notes on this one: once from Detecting 2, twice from 8.
static func left_for(id: String) -> int:
	if not notes() or not _proof().call("spare", id): return 0
	return (2 if Knacks.can("detect", 8) else 1 if Knacks.can("detect", 2) else 0) - Knacks.num("over_" + id)


## What else he can pick when he's naming somebody, or showing what proves it (proof.gd asks for it).
static func naming(s: Story, id: String) -> Array: return [[AGAIN, over.bind(s, id)]] if left_for(id) > 0 else []


static func over(s: Story, id: String) -> void:
	var n := Knacks.num("over_all")
	Knacks.box()["over_" + id] = Knacks.num("over_" + id) + 1
	Knacks.box()["over_all"] = n + 1
	Sound.play("paper", -4.0)
	await s.g.say("Norb", ["Hold on. Page two. ...That one was only me being nosy.", "I've underlined something here that's just a grocery list. I can cross that out.", "One of these is true, and it doesn't matter. Those are the hard ones."][n % 3])
	_proof().call("rule_out", id)


# ================================================================ around town

static func _spot(p: Place, id: String) -> Vector3:
	var q: Dictionary = SPOTS[id]
	var by: Variant = p.things[q.by].at if p.things.has(q.by) else p.spots.get(q.by)
	return p.nearest_free(by + Vector3(q.off[0], 0, q.off[1])) * Vector3(1, 0, 1) if by != null else Vector3.INF


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	for id: String in SPOTS:
		var done := Knacks.num(id)
		var on := "kn_%s" % id
		if done > 0 and not p.things.has(on + "_c"):
			var at := _spot(p, id)
			p.put("kn_card", at.x, at.z, 0, {"n": done}, Places.u(on + "_c", "Number %d" % done, "Number %d. It stays there till the case is closed. I haven't opened one." % done, {"free": true, "reach": 0.9}))
		elif done == 0 and Knacks.can("detect", SPOTS[id].at) and not p.things.has(on):
			var at := _spot(p, id)
			if at != Vector3.INF: p.put("kn_glint", at.x, at.z, 0, {}, Places.u(on, SPOTS[id].name, "", {"free": true, "reach": 1.2}))


static var _t := 0.0
## He may get good enough while he's standing in the street.
static func tick(g: Game, dt: float) -> void:
	_t -= dt
	if _t > 0.0: return
	_t = 4.0
	if g.place.key == "pudding" and g.story.cases_open(): people(g.place)


static func verb(id: String) -> String: return "Look closer" if id.begins_with("kn_eye_") and not id.ends_with("_c") else ""


static func use(s: Story, id: String) -> bool:
	var k := id.trim_prefix("kn_")
	if not SPOTS.has(k) or not id.begins_with("kn_"): return false
	if Knacks.did(k): return true
	Sound.play("clue", -6.0)
	await s._case_talk(SPOTS[k].say)
	Knacks.box()[k] = SPOTS.keys().filter(Knacks.did).size() + 1 # the number on the card
	s.g.place.remove(id)
	people(s.g.place)
	G.cred += 1
	Traits.learn("detect", 5.0)
	if SPOTS[k].has("find"): KnFind.hide(s.g, SPOTS[k].find)
	G.save()
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: eye, " + t)
	Knacks.box().clear()
	G.skills["detect"] = 0.0
	await g.go("pudding", "square")
	var here := func() -> Array: return SPOTS.keys().filter(func(k: String) -> bool: return g.place.things.has("kn_" + k))
	for k: String in here.call(): g.place.remove("kn_" + k)
	people(g.place)
	if not here.call().is_empty(): bad.call("he sees things at nothing")
	for lv: int in Knacks.AT:
		G.skills["detect"] = Traits.need(lv)
		people(g.place)
		for k: String in SPOTS:
			if SPOTS[k].at != lv: continue
			if not k in here.call(): bad.call(k + " isn't there")
			else:
				var at: Vector3 = g.place.things["kn_" + k].at
				var by: Variant = g.place.things[SPOTS[k].by].at if g.place.things.has(SPOTS[k].by) else g.place.spots[SPOTS[k].by]
				if at.distance_to(by) > 5.0 or g.place.path(g.place.spots.square, at).is_empty(): bad.call("%s is at %s, and it's by %s" % [k, at, by])
				await g.story.use("kn_" + k)
				if not Knacks.did(k) or not g.place.things.has("kn_%s_c" % k): bad.call(k + " left no card")
	await KnFind.check(g, "club", bad)
	print("EYE: %d things" % SPOTS.size())

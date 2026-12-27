class_name Flat
extends RefCounted
## A flat tire, once in a long while. It still goes, only slower, and it's fixed at Dad's workbench: the wheel's leaning on it whenever he's home. There's
## always something in it, and it's never a nail. Never in a chase, with a parcel on, or
## in a mission that needs the bicycle. And if one of those comes along afterwards, it doesn't slow him down in the chase itself.
##
## Extras.box("flat"): on, n (how many so far), next (when Bike.box().m gets there), patch.

const WHEEL := "fl_wheel"
const AT := Vector3(13.0, 0, 2.15)
const FIRST := [4200.0, 6200.0] # metres on the bicycle, from the day it's built. About a quarter of an hour of nothing but riding
const AGAIN := [8000.0, 13000.0]
const HOURS := 4 # not before this chapter
const SLOW := [0.78, 0.72, 0.68, 0.64] # by level. Always faster than his own two feet
const POP := ["That was a gunshot! ...That was my front tire.", "Something's hissing. It's not a snake. It's worse, it's MAINTENANCE.", "I'm going down. Slowly. About two inches."]
const LIMP := ["Fwup. Fwup. Fwup. It's giving away my position.", "It's only flat on the bottom.", "Everybody can hear me coming. I sound like a wet shoe."]
## What was in it: [what he says when he pulls it out, and then].
const IN_IT := [
	["It's a tooth. It isn't one of mine. I've counted.", "I'm putting it in an envelope. I'm not putting my name on it."],
	["It's a tack. There's still a corner of a poster on it. \"HAVE YOU SEE\".", "I've been run over by my own investigation."],
	["It's a very small flag. It's been planted.", "Somebody's claimed my tire."],
	["It's a fish hook. We're nowhere near the water.", "So somebody was fishing for bicycles."],
	["It's one of Mom's pins. The kind with a pearl on it.", "I'll put it back in the cushion. We'll never speak of this."],
	["There's nothing in it. There's just the hole.", "So whatever it was, it got out."],
	["It's half a cookie cutter. It's the bottom half of a gingerbread man.", "He's still out there. The top of him is."],
]
const PATCHES := ["A star", "A strip of bacon", "A little door"]
const DONE := ["It's a five point repair.", "It'll hold. It's the smoked kind.", "It's closed. I've drawn a lock on it."]
const FACTS := ["The first tires with air in them were for a boy's tricycle. His father was a vet. He made them out of a garden hose."]

static var _t := 20.0


static func box() -> Dictionary: return Extras.box("flat")
static func on() -> bool: return bool(box().get("on", false)) and Bike.built()
static func so_far() -> int: return int(box().get("n", 0))
static func rode() -> float: return float(Bike.box().get("m", 0.0))
## What's left of his speed. In a chase there's no time to notice it.
static func drag() -> float: return SLOW[clampi(Settings.level, 0, 3)] if on() and not Chase.on() else 1.0


static func _later(range_: Array) -> void: box()["next"] = rode() + randf_range(range_[0], range_[1]) * (1.5 if Settings.level == 0 else 1.0)


## Nothing's waiting for him, and nothing that wants wheels is going on.
static func spare(g: Game) -> bool:
	return Bike.on and Bike._air <= 0.0 and Bike.speed > 4.0 and not Chase.on() and Chase.clear(g) and not g.tied() and g.place.key == "pudding" and Parcels.job().is_empty() \
		and not Sides.on("sd_curb") and not Sides.on("sd_left") and not Daily.on()


static func tick(g: Game, dt: float) -> void:
	if g.place == null or G.hero != "Norb" or G.special != "" or not Bike.built(): return
	if not box().has("next"): _later(FIRST)
	if on():
		if Bike.on and Bike.speed > 2.0 and not Chase.on():
			_t -= dt
			if _t <= 0.0:
				_t = 75.0
				g.bark(Fresh.of(LIMP))
		return
	if rode() < float(box().next) or G.chapter < HOURS or not spare(g): return
	box()["on"] = true
	_t = 45.0
	Sound.play("pop", -2.0, 0.7)
	Bike.speed *= 0.5
	g.bark(Fresh.of(POP))
	g.ui.toast("A flat tire", "It still goes, only slower. I can fix it at Dad's workbench, in the basement. Whenever I like.", UI.AMBER)
	G.save()


static func people(p: Place) -> void:
	if p.key != "basement": return
	if on() and G.hero == "Norb" and G.special == "":
		if not p.things.has(WHEEL): p.put(WHEEL, AT.x, AT.z, 0, {}, {"id": WHEEL, "name": "My front wheel", "free": true, "reach": 1.5})
	elif p.things.has(WHEEL): p.remove(WHEEL)


static func todo() -> Dictionary:
	return {"id": "fl", "kind": "work", "words": "Fix the FLAT on my bike.", "at": "Dad's workbench, in the basement.", "n": so_far(), "can": on(), "to": ["basement", WHEEL], "name": "My front wheel",
		"mom": [[["Norb", "I fixed my own tire today, Mother."], ["Mom", "At your father's bench? Oh, hon. Did you put the lid back on the glue?"], ["Norb", "..."], ["Mom", "He never did either."]],
			[["Norb", "I had a flat. I've dealt with it."], ["Mom", "I wondered who'd used my good salad bowl."], ["Norb", "It was the best one for bubbles."]]]}


static func verb(id: String) -> String: return "Fix the tire" if id == WHEEL else ""
static func wants(id: String) -> bool: return id == WHEEL and on()


static func use(s: Story, id: String) -> bool:
	if id != WHEEL: return false
	if on(): await fix(s.g)
	return true


static func fix(g: Game) -> void:
	var it: Array = IN_IT[so_far() % IN_IT.size()]
	g.lock()
	Sound.play("steam", -14.0, 1.4)
	if so_far() == 0:
		await g.talk([["Norb", "Dad's got a tin for this. \"FLATS.\" There's a tube of glue in it, and a note."], ["Norb", "\"FIND THE HOLE. THEN FIND WHAT MADE IT. THEN CALM DOWN.\""], ["Norb", "He's got the order right."]])
	await g.talk([["Norb", "Into the water. Look for the bubbles. ...There you are."], ["Norb", it[0]], ["Norb", it[1]]])
	var i := clampi(await g.ask(PATCHES), 0, 2)
	g.hush()
	Sound.play("press", -8.0)
	await g.talk([["Norb", DONE[i]]])
	box().merge({"on": false, "n": so_far() + 1, "patch": i}, true)
	_later(AGAIN)
	g.loose()
	people(g.place)
	Sound.play("good", -8.0)
	g.bark("It's as good as new. It's better. It's got a patch.")
	G.save()


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != WHEEL: return false
	m.size = Vector3.ZERO
	var mid := Vector3(0, 0.29, 0)
	for k in 16: # flat at the bottom
		var a := func(q: int) -> Vector3:
			var v := mid + Vector3(cos(TAU * q / 16.0), sin(TAU * q / 16.0), 0) * 0.29
			return Vector3(v.x * (1.12 if v.y < 0.1 else 1.0), maxf(v.y, 0.035), 0.0)
		m.bar(a.call(k), a.call(k + 1), 0.03, Color("2a2a2e"), 0, 0.2, 6)
	for k in 8: m.bar(mid, mid + Vector3(cos(TAU * k / 8.0), sin(TAU * k / 8.0), 0) * 0.25, 0.005, Color("c8ccd4"), 0, 0.5, 4)
	m.ball(mid, Vector3(0.035, 0.035, 0.035), Color("c8ccd4"))
	m.cyl(Vector3(0.48, 0, 0.12), 0.15, 0.18, 0.2, Color("5a8ab8")).cyl(Vector3(0.48, 0.17, 0.12), 0.16, 0.16, 0.01, Color("a8d0e0"))
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: a flat, " + t)
	var was := Settings.level
	Bike.box()["built"] = true
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var p := g.place
	G.extra.erase("sides")
	G.extra.erase("flat")
	G.chapter = maxi(G.chapter, HOURS)
	g.set_hour(11.0, true)
	tick(g, 0.1)
	if float(box().next) - rode() < FIRST[0]: bad.call("it comes too early")
	Bike._put_at(p, g.norb.position, 0.0)
	Bike._show(p)
	Bike.get_on(g)
	Bike.speed = 6.0
	tick(g, 0.1)
	if on(): bad.call("it's flat already")
	box()["next"] = rode()
	Parcels.box()["now"] = {"i": 0, "got": true, "bumps": 0}
	tick(g, 0.1)
	if on(): bad.call("not with a parcel on")
	Parcels.box()["now"] = {}
	Sides.put("sd_curb", Sides.ON)
	tick(g, 0.1)
	if on(): bad.call("not with something on")
	G.extra.erase("sides")
	Chase.now = {"how": "truck", "id": "x"}
	tick(g, 0.1)
	if on(): bad.call("not in a chase")
	Chase.now = {}
	Bike.speed = 6.0
	tick(g, 0.1)
	if not on(): return bad.call("it never comes: %s" % [[Chase.clear(g), g.tied(), Parcels.job(), Bike.speed]])
	for level in 4:
		Settings.level = level
		if Bike.TOP * drag() < 4.7: bad.call("he'd be quicker on foot")
	Bike.get_off(g)
	for k in IN_IT.size() + 1:
		box()["on"] = true
		await g.go("basement", "stairs")
		g.ui.fade(0.0, 0.0)
		if not g.place.things.has(WHEEL) or not wants(WHEEL): return bad.call("there's no wheel")
		var at := g.place.nearest_free(AT)
		if at.distance_to(AT) > 1.4 or g.place.path(g.place.spots.stairs, at).is_empty(): bad.call("he can't get to it")
		await use(g.story, WHEEL)
		if on() or g.place.things.has(WHEEL): return bad.call("it isn't fixed")
		if float(box().next) - rode() < AGAIN[0]: bad.call("again already")
	Settings.level = was
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("flat")
	print("ROBOT it's got a patch")

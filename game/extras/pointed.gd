class_name Pointed
extends RefCounted
## Neighbors who point him on. Somebody going by mentions something odd that's a street or two over, if he hasn't been to look at it yet. It's
## always something that's there at any hour, and they always name the street, since he goes by his map. What he's been told about has
## a question mark on that map till he's been. A new thing of anybody's own: a row in OVER, in any extras file.
##
## Extras.box("pointed"): "been" {a thing: 1}, "told" {a thing: when}, "next" when there can be another

const NEAR := 26.0 # closer than that, he can see it for himself
const FAR := 92.0 # a street or two, and a block along
const GAP := 200.0 # seconds from one to the next
const AGAIN := 1500.0 # and till the same one's brought up a second time, if he hasn't been
const TIMES := 2
const FACTS := ["Everybody's a witness. Most of them don't know what to.", "\"You didn't hear it from me.\" I hear EVERYTHING from him."]

## a thing: ["what they say", [the box it's kept in, what's in there once he's looked into it], which chapter it can come up in]
const OVER := {
	"nk_sign": ["There's a noodle on a pole on Noodle Street, as long as a bus. It hasn't lit up in years.", ["noodle", "lit"], 2],
	"nk_jar": ["There's a lady on Pickle Street with a jar nobody can open. She'll let you try. She lets everybody try.", ["noodle", "jar"], 2],
	"nk_half": ["Somebody's got a front door in a tree stump, on Pickle Street. It's got a number and everything.", ["noodle", "half"], 2],
	"nk_rhyme3": ["There's a poem on Noodle Street, out at the west end. It's one line to a sign. You've got to walk it.", ["", ""], 2],
	"bsc_spoon": ["That big spoon on Custard Street's got stones all around it. In a ring. I've never asked.", ["biscuit", "box"], 2],
	"nb_maple": ["I walked under the maple on Maple Street, and it asked me for a password.", ["nb", "up"], 2],
	"pk_oak": ["There are strings hanging out of the big oak in the little park on Custard Street. They GO somewhere.", ["", ""], 2],
	"es_light": ["Last Street's got a lighthouse, and a man up it. He says it's the sea that's late.", ["", ""], 2],
	"es_float": ["There's a fellow fishing off the end of a pier, south of Last Street. It's a lawn.", ["", ""], 2],
	"dz_band": ["There's a gnome with an accordion on Last Street. He's got a cup out.", ["loose", "dz_band"], 3],
	"dz_pool": ["Somebody's flamingo has moved into a wading pool on Syrup Street. The far east end.", ["loose", "dz_pool"], 3],
	"dz_thumb": ["There's a gnome trying to hitch a ride on Waffle Street, out east. I nearly stopped.", ["loose", "dz_thumb"], 3],
	"dz_hole": ["Something's digging, on Maple Street, right at the east end. It's got a hat on.", ["loose", "dz_hole"], 3],
	"ah_key": ["The clock on Syrup Street's an hour out, over on the hill. They all go by it. I was early for my own lunch.", ["north", "back"], 3],
	"ah_table": ["They've got a breakfast table out on Waffle Street, on the hill. At all hours.", ["", ""], 3],
	"ew_big": ["Custard Street's all gnomes out east, and Biscuit's all flamingos. They've got a checkpoint.", ["", ""], 3],
	"tp_tube": ["There's a teapot the size of a house in the big park, by Skillet Road. I knocked. It asked how I take it.", ["parks", "tea"], 3],
	"pk_nine": ["Plot nine's going spare, at the community garden on Pickle Street. Nobody'll say who had it.", ["parks", "picked"], 3],
	"corn_box": ["There's a box of money out by the corn, on Skillet Road. Nobody watches it. I had to go home and sit down.", ["", ""], 3],
}

static var _t := 0.0


static func box() -> Dictionary: return Extras.box("pointed")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func all() -> Dictionary: return Extras.table("OVER")


static func been(id: String) -> bool:
	var q: Array = all()[id]
	return sub("been").has(id) or q[1][0] != "" and int(Extras.box(q[1][0]).get(q[1][1], 0)) != 0


static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.7: return
	_t = 0.0
	if G.place != "pudding" or G.special != "" or G.hero != "Norb" or g.place.inside >= 0: return
	var me := g.norb.position
	for id: String in all():
		if g.place.things.has(id) and Vector2(g.place.things[id].at.x - me.x, g.place.things[id].at.z - me.z).length() < 6.0: sub("been")[id] = 1


## Something to say, for somebody who's going by. "" if there's nothing near that he hasn't seen.
static func word(g: Game) -> String:
	if G.place != "pudding" or G.special != "" or G.hero != "Norb" or not g.story.cases_open() or G.seconds < float(box().get("next", 0.0)): return ""
	if G.chapter < 2 and Cases.closed() < 3: return ""
	var me := g.norb.position
	var best := ""
	var least := INF
	for id: String in all():
		if G.chapter < int(all()[id][2]) or not g.place.things.has(id) or been(id): continue
		var told: Array = sub("told").get(id, [0, -INF])
		if int(told[0]) >= TIMES or G.seconds - float(told[1]) < AGAIN: continue
		var at: Vector3 = g.place.things[id].at
		var d := Vector2(at.x - me.x, at.z - me.z).length()
		if d < NEAR or d > FAR or d + int(told[0]) * 40.0 >= least: continue
		least = d + int(told[0]) * 40.0
		best = id
	if best == "": return ""
	sub("told")[best] = [int(sub("told").get(best, [0])[0]) + 1, G.seconds]
	box()["next"] = G.seconds + GAP
	return all()[best][0]


## On his map, till he's been.
static func sketch(a: Atlas) -> void:
	if a.place.key != "pudding": return
	for id: String in sub("told"):
		if not all().has(id) or been(id) or not a.place.things.has(id): continue
		var at := a.spot(a.place.things[id].at.x, a.place.things[id].at.z)
		a.sheet.draw_circle(at, 13.0, Color("f4ecd0", 0.9))
		a.sheet.draw_arc(at, 13.0, 0, TAU, 20, Color("3a3f6a"), 2.5, true)
		a.sheet.draw_string(Kit.hand, at + Vector2(-5, 9), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color("3a3f6a"))


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: with what people point him to, " + t)
	box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	var ch: int = G.chapter
	G.chapter = 7
	for id: String in all():
		var q: Array = all()[id]
		if not p.things.has(id):
			if id.begins_with("wy_"): continue # they come one at a time
			bad.call("there's no " + id)
			continue
		if q[0].length() > 130: bad.call("it's too long about " + id)
		var at: Vector3 = p.things[id].at
		var on := Streets.on(at.x, at.z)
		var named := (Streets.names() as Array).map(func(n: Array) -> String: return n[2]).filter(func(n: String) -> bool: return n in q[0])
		if named.is_empty() and "park" not in q[0]: bad.call("nobody says which street for " + id)
		print("POINTED %s: %s, at %d, %d, says %s" % [id, on, at.x, at.z, named])
		var way := p.path(p.nearest_free(p.things.frontdoor.at + Vector3(0, 0, 1.5)), p.nearest_free(at))
		if way.is_empty(): bad.call("he can't walk to " + id)
	g.norb.position = p.nearest_free(Vector3(66, 0, 127))
	var got := word(g)
	if got == "" or word(g) != "": bad.call("nobody says anything on Custard Street, or they all do")
	G.extra["pointed"] = JSON.parse_string(JSON.stringify(box()))
	var it: String = sub("told").keys()[0]
	if been(it): bad.call("he's been before he went")
	g.norb.position = p.nearest_free(p.things[it].at)
	_t = 9.0
	tick(g, 0.1)
	if not been(it): bad.call("he went, and it doesn't count")
	G.chapter = ch
	box().clear()
	print("POINTED all right")

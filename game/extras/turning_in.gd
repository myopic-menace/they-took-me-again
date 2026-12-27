class_name TurningIn
extends RefCounted
## WeeHours is for whoever has a shop or a bed. This is for everybody who only ever stands about in the street: they go home for the
## night, too, and nobody's left on a sidewalk in the dark for no reason. The same rules: never where he can see it, and never
## anybody he's come for. The name puts it after the files that put these people out (Extras goes by the alphabet).

## {who: [home from, till, the case or side mission they're there for, if they are]}
const HOME := {
	"Welcome Basket Lady": [20.5, 8.0], "Census Man": [19.0, 8.5], "Biscuit Street Emmett": [20.5, 6.5], "Custard Street Pam": [20.0, 7.0],
	"Mrs. Pruitt": [20.0, 7.0], "Craig From School": [21.0, 8.0], "Jogging Janice": [20.0, 5.5], "The Paper Kid": [19.5, 5.5], "Man With A Leash": [21.5, 6.0],
	"Lloyd": [20.0, 7.0], "Man On The Pier": [21.0, 5.5], "Darlene": [20.5, 7.5],
	"Tyler, in line": [20.5, 6.5, "line"], "Marlene, in line": [20.5, 6.5, "line"], "Otis, in line": [20.5, 6.5, "line"], "Monty, in line": [20.5, 6.5, "line"], "Lyle, in line": [20.5, 6.5, "line"],
	"Some Kid, busy": [20.5, 7.5, "holdthis"], "Goldie": [21.0, 7.0, "roast"], "Brad, out of breath": [21.0, 7.0, "roast"], "Regular Steve, holding on": [21.0, 7.0, "holdthis"],
	"Delmar Fitch": [20.5, 7.0, "sd_four"], "Clement Abernathy": [20.5, 7.5, "sd_stood"], "Hester Mott": [19.5, 7.0, "sd_noon"], "Hazel Grady": [19.5, 7.0, "sd_mine"], "Bea Lockhart": [20.0, 7.5, "sd_draw"], "Morris Teague": [6.0, 20.0, "sd_eyes"]}
## What he says when he comes by, and what's left is the thing they were standing at: {thing: [who, line]}
const EMPTY := {
	"ln_sign": ["Tyler, in line", "Everybody's gone home. That makes me first. ...First for what?"],
	"fd_table": ["Lloyd", "He's left the table out all night. That's a man who TRUSTS people. I'll keep an eye on it."],
	"rl_desk": ["Goldie", "The Roast Line's closed. So if a turkey goes wrong now, it goes wrong alone."]}
const FACTS := [["night", "They roll the sidewalks up at night. I've never caught them. I've seen where it creases."]]

static var _next := 0.0
static var _said := "" # the last thing he found nobody at


static func away(p: Person) -> bool: return WeeHours.away(p)


## He's in the middle of whatever they're there for, or on his way to it.
static func needed(g: Game, who: String) -> bool:
	if WeeHours.needed(g, who) or Astir._cast(g, who): return true
	if HOME[who].size() < 3: return false
	var id: String = HOME[who][2]
	return G.follow == id or int(G.cases.get(id, 0)) > 0 or Sides.on(id)


static func due(g: Game, who: String) -> bool: return WeeHours.on() and WeeHours.between(HOME[who][0], HOME[who][1]) and not needed(g, who)


static func settle(g: Game, now := false) -> void:
	var p := g.place
	for who: String in HOME:
		var w: Person = p.folk.get(who)
		if w == null: continue
		var go := due(g, who)
		if go == away(w): continue
		var at: Vector3 = w.get_meta("away") if away(w) else w.position
		if not now and (at.distance_to(g.norb.position) < WeeHours.FAR or p.seen(at)) and (go or not needed(g, who)): continue
		var thing: Dictionary = p.things["@" + who]
		if go:
			w.set_meta("away", at)
			w.set_meta("reached", thing.get("reach", 1.4))
			w.speed = 0.0
			w.position = Vector3(at.x, WeeHours.UNDER, at.z)
			thing["reach"] = 0.0
		else:
			w.remove_meta("away")
			w.position = at
			w.visible = true
			thing["at"] = at
			thing["reach"] = w.get_meta("reached", 1.4)


static func people(p: Place) -> void:
	if p.key != "pudding" or Game.me == null or Game.me.place != p or Game.me.norb == null: return
	_next = 0.0
	settle(Game.me, true)


static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 0.8
	if g.place == null or g.place.key != "pudding": return
	settle(g)
	if g.robot or g.busy > 0 or g.norb.talking > 0.0 or g.place.inside >= 0: return
	for id: String in EMPTY:
		if _said == id or not g.place.things.has(id) or not away(g.place.folk.get(EMPTY[id][0])): continue
		if (g.place.things[id].at as Vector3).distance_to(g.norb.position) > 4.0: continue
		_said = id
		g.bark(EMPTY[id][1])
		return


static func robot(g: Game) -> void:
	var fail := func(ok: bool, why: String) -> void: if not ok: push_error("ROBOT FAILED: " + why)
	fail.call(Hours.whole(), "there's no night")
	var follow := G.follow
	var cases := G.cases.duplicate()
	G.follow = ""
	for k: String in G.cases: if int(G.cases[k]) > 0: G.cases[k] = 0
	for h: float in [3.0, 13.0]:
		g.set_hour(h, true)
		await g.go("pudding", "porch")
		var met := 0
		for who: String in HOME:
			var w: Person = g.place.folk.get(who)
			if w == null: continue
			met += 1
			fail.call(away(w) == (h == 3.0) or needed(g, who), "%s is in the wrong place at %d" % [who, h])
			if h == 13.0: fail.call(w.position.y > -1.0 and g.place.things["@" + who].reach > 1.0, "%s never came back" % who)
		fail.call(met >= 9, "there are only %d of them in town" % met)
		print("TURNED IN: %d people at %d" % [met, h])
	# they go while he's in town, and not in front of him
	var w: Person = g.place.folk.get("Mrs. Pruitt")
	if w:
		g.norb.position = g.place.nearest_free(w.position + Vector3(0, 0, 2.0))
		g.set_hour(3.0, true)
		settle(g)
		fail.call(not away(w), "Mrs. Pruitt vanished right in front of him")
		g.norb.position = g.place.nearest_free(Vector3(20, 0, 45))
		for i in 30: await g.get_tree().process_frame
		settle(g)
		fail.call(away(w), "Mrs. Pruitt never went to bed")
		await g.wait(1.0)
		fail.call(w.position.y < -30.0, "Mrs. Pruitt is walking about")
	# and one he's come to see is there all night
	if g.place.folk.has("Tyler, in line"):
		G.follow = "line"
		await g.go("pudding", "porch")
		fail.call(not away(g.place.folk["Tyler, in line"]), "the line's gone home, and he's on his way to it")
	G.follow = follow
	G.cases = cases
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")

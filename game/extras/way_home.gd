class_name WayHome
extends RefCounted
## A different way home. When he's got somewhere with a case a good walk from home, one small thing that he passed on the way out has changed
## by the time he comes back: a sign in a yard, a gnome's move at chess. One at a time, each kind of thing once, and it stays that way.
## Nothing hangs on any of it, and it's never where he can see it happen.
##
## Extras.box("wayhome"): "past" {a thing: when he last went by it}, "at" {a thing: what's happened to it}, "told" {a thing: 1}, "far" how far he'd
## got with everything the last time it was looked at, "next" when there can be another

const AWAY := 45.0 # metres from his front door, or there's no way home to speak of
const GAP := 420.0 # seconds between one and the next
const BY := 9.0 # near enough to have seen it
const HID := 24.0 # and far enough not to see it change
const KEEP := ["hs_y_b7"] # somebody else's story needs that one as it is (sd_knock.gd)
const MEDALS := {"wh_ten": ["Spot The Difference", "They moved it an inch. I said, \"Ha.\" Out loud. To a hedge.", "Notice ten things that have changed on the way home."]}
const FACTS := ["Always go home a different way. Or go the same way, and see who's nervous.", "People change one small thing at a time. That's how you end up with a completely different town, and nobody to blame."]

## What he says when he sees it, and when he looks closer. First what can be in a front yard (hs_yards.gd), by what it is, and then a few things
## on his own street, by their ids.
const CHANGED := {
	"flamingos": ["There's one more flamingo in that yard. He's orange.", "Nobody's said anything to him. They've all just moved over a bit."],
	"boat": ["That boat's got an anchor out. In the grass.", "It's been full of dirt for years. And now somebody's worried it'll drift."],
	"pool": ["Somebody's hung a towel on that kiddie pool.", "\"RESERVED.\" It's four inches deep, and it's got a morning rush."],
	"tarp": ["The car under the sheet's got a sign on it now. \"NEARLY DONE.\"", "There's a spare wheel out next to it. It's off a tractor."],
	"birdhouses": ["One of those birdhouses has got a SOLD sign on it.", "They've put out a mat. It's the size of a stamp. It says \"WIPE YOUR FEET\", and it doesn't say how many."],
	"well": ["There's a note on that wishing well. It's from the well.", "\"GOT YOUR WISH. PLEASE ALLOW SIX WEEKS.\""],
	"veg": ["Something's come up in that vegetable patch. It's got a new sign. \"OH NO.\"", "It's a foot taller than when I went by. I kept to the other side of the sidewalk."],
	"swan": ["There's a little swan now, next to the big one. It's off a bicycle.", "It's got her neck. I mean it's got a neck, and she's missing a piece of hose."],
	"washing": ["There's one pair of pants on that line now. Five shirts, and one pair of pants.", "So there's five of him, and they take turns going out."],
	"hoop": ["There's a stepladder under that basketball hoop. The hoop's a foot too low already.", "There's a trophy on top of it. \"MOST IMPROVED.\""],
	"mower": ["There's a new note on that mower. It says \"DESSERT\".", "He's done one more stripe. So he was here. I'd only just gone by."],
	"snowman": ["That snowman's got a trilby on. He had a top hat when I went by.", "It's a good one. Somebody's working up a disguise, and they've started with the easy part."],
	"chess": ["One of those gnomes has finally moved. His queen's on the grass.", "The other one hasn't said a word. That's how you know he's enjoying it."],
	"ants": ["The ants have put a flag up. By the telescope.", "It's a gum wrapper, on a toothpick. I took my hat off. You don't know who's watching. It's a telescope."],
	"sale": ["There's one more sign in that yard. \"DON SAYS NO.\"", "I hadn't even asked him. I was only thinking it."],
	"sandbox": ["The verdict's in, in that sandbox. There's a sign. \"NOT GUILTY.\"", "It was the judge. They've got him under a bucket till Monday."],
	"goose": ["That concrete goose has got sunglasses on. She didn't have those before.", "So it's going to clear up. I'd take her word over the radio's."],
	"vanes": ["One of those weather vanes has got a sock on it now.", "That's the only one of them that knows which way the wind's blowing."],
	"bath": ["There's a rubber duck in with those roses.", "He looks lost. He looks like he isn't going to ask anybody."],
	"cards": ["There's a fifth ace on that table. So now everybody knows.", "One of the stools is on its side. You couldn't hear a thing from the street."],
	"phone": ["That telephone's got a second receiver. It had one when I went by.", "I listened to the both of them. One's busy. The other one's me."],
	"boots": ["There are sock prints coming out of those leaves. Going home.", "So he was in there. I said \"excuse me\" to him, and he never said a word."],
	"trampoline": ["Somebody's added a line to that trampoline. \"THIS MEANS YOU, DENNIS.\"", "There are two dents in the lawn, on the far side. They're a long way over."],
	"kennel": ["There are moving boxes outside that doghouse.", "\"KITCHEN.\" \"BONES.\" \"BONES (GOOD).\" He's moving up in the world. He's labeled everything."],
	"rocks": ["The littlest rock had a question mark on it. Now it says \"KEVIN\".", "Somebody had nine months to think about that."],
	"tie": ["The scarecrow's got a sign on him. \"OUT OF OFFICE.\" He's still standing there.", "There's a crow on his arm. It's covering for him."],
	"rocket": ["There's been a change of plan with that rocket. \"MOM SAID NO.\"", "It's happened to better men than us."],
	"hose": ["The hose has shut its eyes. The one with the face.", "I went around it on my toes. I'd got as far as the corner before I thought about that."],
	"copcar": ["There's a parking ticket on the Sheriff's car.", "It's in his own writing. Under \"attitude\", he's put \"very good about it\"."],
	"stevebox": ["There's a new sign on Steve's mailbox. \"REGULAR MAIL ONLY.\"", "There's a pink envelope on the ground under it. It smelled of roses. He wasn't having it."],
	"momcar": ["Somebody's written WASH ME on Mom's car.", "There's a line under it. \"WASH YOURSELF.\" I'd know those W's anywhere."],
	"gnome7": ["One of Ida's gnomes has an umbrella now. The one by the sprinkler.", "So he did complain. He just went through the proper channels."]}

## The ones on his own street, which aren't anybody's yard ornament.
const OLD := ["copcar", "stevebox", "momcar", "gnome7"]

static var _place: Place = null
static var _all: Array = [] # [id, where it is, what it is]
static var _t := 0.0


static func box() -> Dictionary: return Extras.box("wayhome")
static func on(g: Game) -> bool: return G.hero == "Norb" and G.special == "" and Dreams.on == "" and G.place == "pudding" and g.place != null and g.norb != null and g.story.cases_open()
static func medal(id: String) -> bool: return id == "wh_ten" and sub("told").size() >= 10


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


## What could change: everything in a front yard, and what's his own street's.
static func about(p: Place) -> Array:
	if _place == p: return _all
	_place = p
	_all = []
	for id: String in p.things:
		var what: String = p.things[id].get("yard", id if id in OLD else "")
		if CHANGED.has(what) and id not in KEEP: _all.append([id, p.things[id].at, what])
	return _all


static func people(p: Place) -> void:
	if p.key != "pudding": return
	for id: String in sub("at"):
		if p.things.has(id) and not p.things[id].has("changed"): _put(p, id)


static func _put(p: Place, id: String) -> void:
	var t: Dictionary = p.things[id]
	t.changed = p.put("wh_" + str(sub("at")[id]), t.at.x, t.at.z, rad_to_deg((t.node as Node3D).rotation.y), {}, {"free": true})


## How far he's got with everything there is to do. It only matters that it goes up.
static func so_far() -> int:
	var n := Sides.done() * 100
	for k: String in G.cases: n += 100 if int(G.cases[k]) < 0 else int(G.cases[k])
	return n


static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.4: return
	_t = 0.0
	if g.robot or not on(g): return
	look(g)


static func look(g: Game) -> void:
	var p := g.place
	var me := g.norb.position
	if p.inside < 0:
		for q: Array in about(p):
			var d: float = Vector2(q[1].x - me.x, q[1].z - me.z).length()
			if d > BY: continue
			sub("past")[q[0]] = G.seconds
			if d < 6.5 and sub("at").has(q[0]) and not sub("told").has(q[0]) and g.busy == 0 and g.guards.is_empty() and g.norb.talking <= 0.0:
				sub("told")[q[0]] = 1
				g.bark(CHANGED[q[2]][0])
	var n := so_far()
	if n == int(box().get("far", -1)): return
	var more := box().has("far") and n > int(box().far)
	box()["far"] = n
	if more and G.seconds >= float(box().get("next", 0.0)): change(g)


## One of the things he went by, on the way from here to his front door.
static func change(g: Game) -> String:
	var p := g.place
	var me := p.nearest_free(g.norb.position)
	var home: Vector3 = p.things.frontdoor.at
	if Vector2(home.x - me.x, home.z - me.z).length() < AWAY: return ""
	var way := p.path(me, p.nearest_free(home + Vector3(0, 0, 1.5)))
	var spent: Array = sub("at").values()
	var can := about(p).filter(func(q: Array) -> bool:
		if q[2] in spent or not sub("past").has(q[0]) or not p.things.has(q[0]) or Vector2(q[1].x - me.x, q[1].z - me.z).length() < HID: return false
		for i in range(0, way.size(), 4): if Vector2(way[i].x - q[1].x, way[i].z - q[1].z).length() < 7.5: return true
		return false)
	if can.is_empty(): return ""
	var it: Array = can.pick_random()
	sub("at")[it[0]] = it[2]
	box()["next"] = G.seconds + GAP
	_put(p, it[0])
	return it[0]


## He's having a closer look at one that's changed. Before hs_lots.gd says what it always was.
static func closer(g: Game, id: String) -> bool:
	if not sub("at").has(id) or g.place.key != "pudding" or not g.place.things.get(id, {}).has("changed"): return false
	var l: Array = CHANGED[sub("at")[id]]
	g.bark(l[0 if not sub("told").has(id) else 1])
	sub("told")[id] = 1
	return true


static func use(s: Story, id: String) -> bool: return closer(s.g, id)


## Walks out past everything, gets somewhere with a case, and looks at what's different on the way back.
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: on the way home, " + t)
	var was := G.cases.duplicate()
	box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	for k: String in HsYards.LIST: if not CHANGED.has(k): bad.call("nothing ever happens to the " + k)
	for q: Array in about(p):
		g.norb.position = p.nearest_free(q[1] + Vector3(0, 0, 1.5))
		look(g)
	if not sub("at").is_empty(): bad.call("something's changed before he's done anything")
	var here := about(p).map(func(q: Array) -> String: return q[2])
	for k: String in CHANGED: if k not in here: bad.call("there's no %s in town" % k)
	var n := 0
	for spot: Array in [[-100, 16], [-90, -40], [14, -40], [340, 36], [340, -12], [20, 208], [96, 128], [200, 208], [-40, 72], [340, 128], [180, -12], [250, 16]]:
		for i in 5:
			g.norb.position = p.nearest_free(Vector3(spot[0], 0, spot[1]))
			G.cases["wh_test"] = n + 1
			n += 1
			box()["next"] = 0.0
			look(g)
	var got: Array = sub("at").keys()
	if got.size() < 14: bad.call("only %d things changed" % got.size())
	for id: String in got:
		if not p.things[id].has("changed"): bad.call(id + " looks the same")
		await g.story.use(id)
		await g.story.use(id)
	if sub("told").size() != got.size() or not medal("wh_ten"): bad.call("he didn't notice them all")
	for q: Array in about(p): # and the ones that didn't come up
		if q[2] in sub("at").values(): continue
		sub("at")[q[0]] = q[2]
		people(p)
		if not closer(g, q[0]) or not closer(g, q[0]): bad.call("nothing to say about the " + q[2])
	if sub("at").size() != CHANGED.size(): bad.call("only %d of them can change" % sub("at").size())
	G.extra["wayhome"] = JSON.parse_string(JSON.stringify(box()))
	G.cases = was
	print("THE WAY HOME: %d of %d kinds of thing changed" % [got.size(), CHANGED.size()])
	box().clear()


# ---------------------------------------------------------------- how they look

static func v(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)


## What's new about it, put down right where it stands.
static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("wh_") or not CHANGED.has(kind.trim_prefix("wh_")): return false
	var wood := HsYards.WOOD
	var white := HsYards.WHITE
	var black := HsYards.BLACK
	var red := HsYards.RED
	var steel := HsYards.STEEL
	m.size = Vector3.ZERO
	match kind.trim_prefix("wh_"):
		"flamingos":
			var c := Color("f08a28")
			m.at(v(1.72, 0, 0.25), v(0, -20, 0))
			for s: float in [-0.05, 0.05]: m.bar(v(s, 0, 0), v(s, 0.5, 0), 0.014, steel, 0, 0, 4)
			m.ball(v(0, 0.62, 0), v(0.12, 0.14, 0.23), c, 0, 0.1, 5, 8).bar(v(0, 0.68, 0.16), v(0, 0.98, 0.26), 0.04, c, 0, 0.1, 5).ball(v(0, 1.02, 0.28), v(0.06, 0.065, 0.08), c, 0, 0.1, 4, 6).box(v(0, 0.99, 0.38), v(0.035, 0.035, 0.07), black).at()
		"boat":
			m.bar(v(1.45, 0.5, 0.2), v(1.75, 0.06, 0.62), 0.018, white, 0, 0, 5)
			m.at(v(1.8, 0.1, 0.68), v(-62, 0, 24)).bar(v(0, 0, 0), v(0, 0.5, 0), 0.035, black, 0, 0, 6).bar(v(-0.15, 0.42, 0), v(0.15, 0.42, 0), 0.028, black, 0, 0, 5).bar(v(0, 0, 0), v(-0.24, 0.16, 0), 0.035, black, 0, 0, 5).bar(v(0, 0, 0), v(0.24, 0.16, 0), 0.035, black, 0, 0, 5).at()
		"pool":
			m.box(v(-0.55, 0.38, 0.86), v(0.5, 0.03, 0.34), Color("e8784a"), 16).at(v(-0.55, 0.2, 1.06), v(-6, 0, 0)).box(v(0, 0, 0), v(0.5, 0.38, 0.03), Color("e8784a"), 16).at()
			HsYards.sign_(m, 0.45, 0.62, 1.2, 0.95, "RESERVED", 0.17)
		"tarp":
			m.box(v(0, 0.72, 0.98), v(1.5, 0.42, 0.03), white, 13).say(v(0, 0.72, 1.0), v(0, 0, 0), "NEARLY DONE", 0.2, red, "hand")
			m.at(v(2.35, 0.45, 0.3), v(0, 0, 0)).at(v(2.3, 0.44, 0.5), v(72, 0, 0)).cyl(v(0, -0.1, 0), 0.44, 0.44, 0.2, black, 0, 0, 14).cyl(v(0, -0.12, 0), 0.2, 0.2, 0.24, Color("d8b040"), 0, 0, 10).at()
		"birdhouses":
			m.box(v(0.1, 1.42, 0.48), v(0.5, 0.22, 0.02), red).say(v(0.1, 1.42, 0.5), v(0, 0, 0), "SOLD", 0.17, white)
		"well":
			m.at(v(0, 1.0, 0.56), v(0, 0, -4)).box(v(0, 0, 0), v(0.62, 0.46, 0.02), Color("f4ecc8"), 13).at().say(v(0, 1.0, 0.58), v(0, 0, -4), "RE: YOUR\nWISH", 0.13, black, "hand")
		"veg":
			var leaf := Color("4a8a3a")
			for i in 5: m.bar(v(0.85 + i * 0.09, 0.1, -0.35 + (i % 2) * 0.2), v(0.7 + i * 0.16, 1.25 + (i % 3) * 0.22, -0.3), 0.035, leaf, 6, 0, 5, 0.015)
			for i in 9: m.ball(v(0.62 + (i * 5 % 9) * 0.1, 0.6 + i * 0.11, -0.28 + (i % 3) * 0.12), v(0.2, 0.07, 0.15), leaf.lightened((i % 3) * 0.06), 6, 0, 4, 6)
			m.ball(v(1.05, 1.62, -0.2), v(0.2, 0.17, 0.2), Color("9a5ac0"), 0, 0.15, 6, 9)
			HsYards.sign_(m, 1.0, 0.52, 0.72, 0.78, "OH NO", 0.19)
		"swan":
			m.at(v(0.78, 0, 0.35), v(0, 20, 0), v(0.5, 0.5, 0.5))
			m.cyl(v(0, 0, 0), 0.42, 0.5, 0.34, white, 0, 0, 12).bar(v(0, 0.3, 0.42), v(0, 0.62, 0.62), 0.06, white, 0, 0, 6).bar(v(0, 0.62, 0.62), v(0, 0.88, 0.5), 0.05, white, 0, 0, 6).ball(v(0, 0.92, 0.54), v(0.09, 0.09, 0.12), white, 0, 0, 5, 8).cyl(v(0, 0.88, 0.66), 0.03, 0.01, 0.05, Color("e08a30"))
			for s: float in [-1.0, 1.0]: m.box(v(s * 0.46, 0.4, -0.1), v(0.08, 0.3, 0.55), white)
			m.at()
		"washing":
			var c := Color("4a5a80")
			m.at(v(0.29, 1.66, 0.06), v(0, 0, 1)).box(v(0, -0.08, 0), v(0.36, 0.16, 0.05), c)
			for s: float in [-0.1, 0.1]: m.box(v(s, -0.5, 0), v(0.15, 0.72, 0.045), c)
			m.at()
		"hoop":
			for s: float in [-0.28, 0.28]: m.bar(v(s - 0.75, 0, 0.75), v(s * 0.7 - 0.75, 1.15, 0.5), 0.03, Color("d8a840"), 0, 0, 5).bar(v(s - 0.75, 0, 0.2), v(s * 0.7 - 0.75, 1.15, 0.45), 0.025, steel, 0, 0, 5)
			for i in 3: m.box(v(-0.75, 0.3 + i * 0.32, 0.69 - i * 0.07), v(0.5, 0.04, 0.16), Color("d8a840"))
			m.box(v(-0.75, 1.17, 0.47), v(0.46, 0.05, 0.26), Color("d8a840")).cyl(v(-0.75, 1.2, 0.47), 0.09, 0.06, 0.08, black, 0, 0, 8).cyl(v(-0.75, 1.3, 0.47), 0.05, 0.12, 0.2, Color("f0c840"), 0, 0.25, 10)
			for s: float in [-0.13, 0.13]: m.ball(v(-0.75 + s, 1.4, 0.47), v(0.03, 0.07, 0.03), Color("f0c840"), 0, 0.2, 4, 6)
		"mower":
			m.box(v(0, 0.9, -0.785), v(0.56, 0.24, 0.012), white, 13).say(v(0, 0.9, -0.775), v(0, 0, 0), "DESSERT", 0.14, black, "hand")
			m.box(v(-0.72, 0.012, 0), v(0.5, 0.02, 1.7), Color("8fae5a"), 6)
		"snowman":
			m.cyl(v(0, 1.43, 0), 0.29, 0.29, 0.03, Color("7a5a3a"), 0, 0, 14).cyl(v(0, 1.46, 0), 0.2, 0.17, 0.24, Color("7a5a3a"), 0, 0, 12).cyl(v(0, 1.465, 0), 0.205, 0.2, 0.06, black, 0, 0, 12)
		"chess":
			m.at(v(0.08, 0.05, 0.62), v(0, 30, 84)).cyl(v(0, -0.1, 0), 0.05, 0.03, 0.16, black, 0, 0, 7).ball(v(0, 0.09, 0), v(0.045, 0.045, 0.045), black, 0, 0, 4, 6).at()
			m.box(v(0.55, 0.62, 0.02), v(0.3, 0.05, 0.3), Color("6a8a5a")).say(v(0.62, 0.92, 0.12), v(0, 0, 0), "...", 0.3, white)
		"ants":
			m.bar(v(1.0, 0, 0.3), v(1.0, 0.62, 0.3), 0.012, wood, 1, 0, 4).box(v(1.15, 0.52, 0.3), v(0.3, 0.18, 0.012), steel, 0, 0.1).box(v(1.15, 0.52, 0.308), v(0.3, 0.06, 0.004), Color("e0506a"))
			for i in 7: m.ball(v(0.86 + (i * 3 % 7) * 0.05, 0.02, 0.24 + (i % 3) * 0.08), v(0.02, 0.014, 0.014), black, 0, 0, 3, 5)
		"sale": HsYards.sign_(m, 1.45, 1.3, -0.1, 0.95, "DON SAYS\nNO", 0.2, Color("9ad0b0"))
		"sandbox":
			HsYards.sign_(m, 0.35, 0.72, -0.3, 1.0, "NOT GUILTY", 0.18)
			m.at(v(0.1, 0.5, -0.42), v(180, 0, 6)).cyl(v(0, -0.16, 0), 0.15, 0.11, 0.24, Color("4a80b0"), 0, 0, 10).at()
		"goose":
			for s: float in [-0.055, 0.055]: m.ball(v(s, 0.945, 0.37), v(0.05, 0.04, 0.015), black, 0, 0, 5, 8)
			m.box(v(0, 0.955, 0.37), v(0.24, 0.02, 0.015), black)
		"vanes":
			m.at(v(-0.05, 1.12, 0.02), v(0, 0, -62)).cyl(v(0, -0.2, 0), 0.06, 0.09, 0.42, red, 0, 0, 8).cyl(v(0, 0.14, 0), 0.095, 0.095, 0.07, white, 0, 0, 8).at().at(v(0.17, 1.32, 0.02), v(0, 0, -20)).ball(v(0, 0, 0), v(0.1, 0.07, 0.07), red, 0, 0, 5, 7).at()
		"bath":
			var y := Color("f4cc30")
			m.ball(v(0.42, 0.95, 0.14), v(0.14, 0.11, 0.16), y, 0, 0.1, 5, 8).ball(v(0.42, 1.09, 0.22), v(0.09, 0.09, 0.09), y, 0, 0.1, 5, 8).box(v(0.42, 1.07, 0.32), v(0.07, 0.03, 0.06), Color("e07a20"))
		"cards":
			m.at(v(0.1, 0.665, 0.32), v(0, 24, 0)).box(v(0, 0, 0), v(0.17, 0.008, 0.25), white).at().say(v(0.1, 0.675, 0.32), v(-90, 24, 0), "A", 0.17, red)
			m.box(v(0.85, 0.2, 0.1), v(0.01, 0.01, 0.01), wood).at(v(-1.0, 0.18, 0.62), v(86, 30, 0)).cyl(v(0, -0.19, 0), 0.18, 0.18, 0.38, Color("6a7a5a"), 0, 0, 10).at()
		"phone":
			var c := Color("5a9a8a")
			for i in 6: m.ball(v(0.24 + sin(i * 1.6) * 0.025, 1.12 - i * 0.09, 0.2), v(0.022, 0.05, 0.022), black, 0, 0, 3, 5)
			m.bar(v(0.24, 0.6, 0.2), v(0.28, 0.3, 0.2), 0.035, c, 0, 0, 6).ball(v(0.24, 0.6, 0.23), v(0.055, 0.055, 0.055), c, 0, 0, 4, 6).ball(v(0.28, 0.3, 0.23), v(0.055, 0.055, 0.055), c, 0, 0, 4, 6)
		"boots":
			for i in 7: m.at(v(0.95 + i * 0.2 + (0.1 if i % 2 else -0.1), 0.02, 0.45 - i * 0.3), v(0, 146, 0)).ball(v(0, 0, 0), v(0.06, 0.012, 0.13), Color("6a5238"), 12, 0, 3, 8).at()
		"trampoline":
			HsYards.sign_(m, 0.55, 1.16, 0.95, 1.15, "THIS MEANS\nYOU, DENNIS", 0.17)
		"kennel":
			for q: Array in [[-0.95, 0.0, 0.62, 0.42], [-0.92, 0.42, 0.6, 0.32], [-1.42, 0.0, 0.5, 0.34]]:
				m.box(v(q[0], q[1] + q[3] / 2, q[2]), v(q[3] * 1.15, q[3], q[3]), Color("b8935e"), 13).box(v(q[0], q[1] + q[3] / 2, q[2] + q[3] / 2 + 0.004), v(q[3] * 0.18, q[3], 0.004), Color("d8c090"))
			m.say(v(-0.95, 0.26, 0.85), v(0, 0, 0), "BONES", 0.13, black, "hand")
		"rocks":
			m.box(v(1.12, 0.34, 0.06), v(0.02, 0.2, 0.02), wood).box(v(1.12, 0.44, 0.08), v(0.5, 0.18, 0.02), Color("a8d0f0")).say(v(1.12, 0.44, 0.1), v(0, 0, 0), "KEVIN", 0.14, black, "hand")
		"tie":
			m.box(v(0, 0.86, 0.14), v(0.62, 0.34, 0.02), white, 13).say(v(0, 0.86, 0.155), v(0, 0, 0), "OUT OF\nOFFICE", 0.13, black)
			m.ball(v(-0.42, 1.31, 0), v(0.16, 0.1, 0.09), black, 0, 0, 5, 8).ball(v(-0.28, 1.4, 0.02), v(0.07, 0.07, 0.065), black, 0, 0, 5, 7).cyl(v(-0.2, 1.39, 0.02), 0.02, 0.02, 0.02, Color("e0a030")).box(v(-0.2, 1.39, 0.02), v(0.08, 0.025, 0.025), Color("e0a030"))
		"rocket":
			m.at(v(0.0, 0.72, 0.4), v(0, 0, -7)).box(v(0, 0, 0), v(0.74, 0.36, 0.02), Color("f4ecc8"), 13).at().say(v(0, 0.72, 0.42), v(0, 0, -7), "MOM SAID NO", 0.13, red, "hand")
		"hose":
			for s: float in [-0.05, 0.05]: m.ball(v(0.3 + s, 0.575, 0.247), v(0.042, 0.042, 0.036), Color("4a8a4a"), 0, 0, 4, 6)
			m.say(v(0.62, 0.86, 0.2), v(0, 0, 0), "z z", 0.2, white, "hand")
		"copcar":
			m.at(v(-1.0, 1.02, 0.45), v(-60, 0, 8)).box(v(0, 0, 0), v(0.24, 0.02, 0.34), Color("f4e878"), 13).at().box(v(0.3, 1.06, 0.93), v(0.3, 0.38, 0.02), Color("f4e878"), 13).say(v(0.3, 1.06, 0.95), v(0, 0, 0), "TICKET", 0.08, black)
		"stevebox":
			HsYards.sign_(m, 0.72, 0.8, 0.05, 1.0, "REGULAR\nMAIL ONLY", 0.18)
			m.at(v(0.1, 0.02, 0.42), v(0, 24, 0)).box(v(0, 0, 0), v(0.26, 0.012, 0.17), Color("f0a0b8")).at()
		"momcar": m.say(v(-0.1, 0.72, 0.945), v(0, 0, 0), "WASH ME", 0.22, white, "hand")
		"gnome7":
			m.bar(v(0.12, 0.3, 0), v(0.12, 0.92, 0), 0.014, black, 0, 0, 4).cyl(v(0.12, 0.84, 0), 0.36, 0.02, 0.18, Color("4a80c0"), 0, 0, 9)
	return true

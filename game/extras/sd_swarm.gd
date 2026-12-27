class_name SdSwarm
extends RefCounted
## Four Steps Back. Forty thousand bees have moved out of their hive and into a tree, and everybody's come to look. The Beekeeper can't get
## near it with a box, and nobody'll move for her, because she's nice. So Norb puts on the suit and walks AT people, and they back off: it's
## sheep, more or less. If he runs or explains anything, they can tell it's only him. SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_swarm"): saw, k (undercover.gd), back {who: 1, out past the line}

const SIDE := {"id": "sd_swarm", "n": 3.75, "title": "Four Steps Back", "sticker": "question", "ahead": true,
	"lead": "There's forty thousand bees in one tree. They all left home at the same time, and nobody knows who TOLD them to.",
	"truth": "It was the queen. Where she goes, they go. All she'd wanted was a bigger place."}
const KEY := "sdswarm"
const FIT := "bw"
const KEEPER := "Beekeeper"
const KID := "Some Kid"
const TREE := Vector3(13.0, 0, 9.4)
const LINE := 5.2 # how far back is far enough
const FACTS := ["A swarm's the calmest a bee ever gets. It's got no house. There's nothing to guard.", ["@Beekeeper", "She talks to them, in the evenings. She says they've heard about me."]]

## Where each of them is standing, and what they say when he comes at them, and once they're far enough.
const CROWD := {
	"One Peterson": [Vector3(11.2, 0, 11.0), "I was here first.", "I can see better from here. Than HIM."],
	"The Other Peterson": [Vector3(14.9, 0, 10.8), "He's in my spot. Oh. It's him. I'm going.", "This was my spot all along."],
	"Paperboy": [Vector3(10.8, 0, 8.2), "Extra! Extra! He's coming this way!", "Bees Move! Boy Moves Too!"],
	"Woman With A Basket": [Vector3(15.2, 0, 7.8), "There's honey on my list. I didn't write HOW.", "I'll wait for the jar."],
	KID: [Vector3(13.2, 0, 12.0), "Are there bees in your HAT? Can I see? Can I see?", "Is this where the bees go? No? Then what's HERE?"]}

const JOB := {"key": KEY, "side": "sd_swarm", "fit": FIT, "busy": {},
	"look": {"sd_sw_bees": {"verb": "Look at the bees", "says": "It's the size of a pillow, and it's HUMMING. They're all facing in. That's a meeting. I know a meeting when I see one.", "note": "They've all settled on one branch, facing in.", "again": "They're waiting to hear. Forty thousand of them, and nobody's pushing."}},
	"out": [[["Norb", "..."]]]}

static var _said := {}
static var _hush := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func back() -> Dictionary: return Undercover.table(JOB, "back")
static func clear() -> bool: return back().size() == CROWD.size()
static func can(p: Place) -> bool: return p.key == "pudding" and SdTour.over() and G.chapter >= 4 and Market.there()
static func gate(p: Place) -> Vector3: return p.nearest_free(Vector3(Market.corner().x + Market.WHERE[KEEPER].x, 0, Market.corner().y + Market.WHERE[KEEPER].y + 2.4))


static func when() -> String:
	if Market.on(): return "The market's on today, till 3."
	return "The market's on today, from 8." if TownDays.day() % 2 == 0 and G.hour < Market.OPEN[0] else "The next market's tomorrow, from 8." if TownDays.day() % 2 != 0 else "It's shut for today. The next market's the day after tomorrow, from 8."


static func note() -> Dictionary:
	if G.place != KEY: return {"hint": "The Beekeeper's at the farmers' market, downtown. She'll drive me to the tree. " + when(), "at": "@" + KEEPER}
	if clear(): return {"hint": "They're all behind the line. The Beekeeper's got the box ready.", "at": "@" + KEEPER, "place": KEY}
	return {"hint": "Everybody backs off from the suit. So I WALK at them, from the tree side, till they're over the line. No running. No explaining. %d of %d." % [back().size(), CROWD.size()], "at": "", "place": KEY}


static func got() -> Array:
	return ["Her bees have moved into a tree by the road, and there's a crowd. She can't get the box under it."] + Undercover.notes(JOB) + (["Some Kid isn't afraid of the suit. He FOLLOWS it."] if _said.has(KID) or back().has(KID) else [])


# ================================================================ the tree

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 26, 21, Color("7a9a5a"), 6)
	p.sky = true
	p.tune = "town"
	p.ground(0, 16, 26, 5, Color("8a8880"), 14)
	p.ground(0, 18, 26, 3, Color("4a4a4c"), 7)
	p.put("sd_sw_line", TREE.x, TREE.z, 0, {}, {"free": true})
	p.put("sd_sw_tree", TREE.x, TREE.z, 0, {})
	p.set_meta("bees", p.put("sd_sw_bees", TREE.x + 0.5, TREE.z + 1.3, 0, {}, {"free": true}))
	p.put("sd_sw_under", TREE.x + 0.5, TREE.z + 1.3, 0, {}, Places.u("sd_sw_bees", "The bees", "", {"reach": 2.0, "free": true}))
	p.put("sd_sw_truck", 5.0, 18.6, 0, {}, Places.u("sd_sw_out", "Her truck", "", {"reach": 2.6}))
	for q: Array in [[2.4, 3.0], [23.4, 2.6], [23.0, 13.4], [1.8, 11.0]]: p.put("tree", q[0], q[1], 0, {"n": int(q[0]) % 3})
	p.put("bench", 20.4, 16.4, 0)
	p.put("lamppost", 9.6, 17.2, 0)
	for x in 5: p.put("hedge", 4.6 + x * 4.2, 1.0, 0, {"w": 4.0})
	p.spots = {"in": Vector3(7.8, 0, 16.6)}


static func prop(what: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match what:
		"sd_sw_line":
			for i in 40:
				var a := TAU * i / 40.0
				m.at(v.call(cos(a) * LINE, 0.012, sin(a) * LINE), v.call(0, rad_to_deg(-a), 0)).box(Vector3.ZERO, v.call(0.12, 0.01, 0.5), Color("f4f0e0")).at()
		"sd_sw_tree":
			m.size = v.call(0.8, 3.0, 0.8)
			m.cyl(v.call(0, 0, 0), 0.34, 0.24, 2.3, Color("6a4e36"), 0, 0, 10)
			m.bar(v.call(0, 2.0, 0), v.call(0.6, 2.42, 1.5), 0.09, Color("6a4e36")).bar(v.call(0, 2.1, 0), v.call(-0.9, 2.9, -0.4), 0.12, Color("6a4e36")).bar(v.call(0, 2.2, 0), v.call(0.3, 3.2, -0.8), 0.12, Color("6a4e36"))
			for q: Array in [[-0.9, 3.3, -0.5, 1.0], [0.3, 3.8, -0.7, 1.15], [1.1, 3.4, -0.6, 0.9], [-0.2, 3.2, 0.1, 0.8]]: m.ball(v.call(q[0], q[1], q[2]), v.call(q[3], q[3] * 0.72, q[3]), Color("5a8a4a").lightened(0.05 * (q[1] - 3.0)))
		"sd_sw_bees":
			m.ball(v.call(0, 1.84, 0), v.call(0.3, 0.46, 0.27), Color("8a5a1e"), 0, 0.05)
			for i in 90:
				var a := i * 2.4
				var y := 1.0 - 2.0 * (i + 0.5) / 90.0
				var r := sqrt(1.0 - y * y)
				m.ball(v.call(cos(a) * r * 0.31, 1.84 + y * 0.47, sin(a) * r * 0.28), v.call(0.045, 0.03, 0.035), Color("f0b030") if i % 3 else Color("3a2a1a"))
			for i in 14: m.ball(v.call(cos(i * 2.4) * (0.5 + 0.05 * i), 1.5 + 0.09 * (i % 9), sin(i * 2.4) * (0.45 + 0.05 * i)), v.call(0.035, 0.025, 0.028), Color("e0a020"))
		"sd_sw_under": m.box(v.call(0, 0.005, 0), v.call(0.1, 0.004, 0.1), Color("7a9a5a"))
		"sd_sw_truck":
			m.size = v.call(3.8, 1.8, 1.7)
			m.box(v.call(-1.0, 0.95, 0), v.call(1.7, 0.7, 1.6), Color("d8a83a")).box(v.call(-0.9, 1.6, 0), v.call(1.1, 0.7, 1.46), Color("d8a83a")).box(v.call(-0.9, 1.62, 0), v.call(1.14, 0.44, 1.48), Color("a8c8d8"), 0, 0.2)
			m.box(v.call(1.0, 0.72, 0), v.call(2.0, 0.14, 1.6), Color("8a6a40"))
			for z: float in [-0.78, 0.78]: m.box(v.call(1.0, 0.98, z), v.call(2.0, 0.4, 0.06), Color("d8a83a"))
			for i in 2: m.box(v.call(0.5 + i * 0.9, 1.1, 0), v.call(0.7, 0.62, 0.7), Color("f4f0e4")).box(v.call(0.5 + i * 0.9, 1.44, 0), v.call(0.78, 0.07, 0.78), Color("c8c0b0"))
			for x: float in [-1.2, 1.3]: for z: float in [-0.76, 0.76]: m.at(v.call(x, 0.38, z - 0.1), v.call(90, 0, 0)).cyl(Vector3.ZERO, 0.38, 0.38, 0.22, Color("2a2a2e"), 0, 0, 14).at()
		"sd_sw_box": m.box(v.call(0, 0.32, 0), v.call(0.7, 0.62, 0.7), Color("f4f0e4")).box(v.call(0, 0.1, 0.355), v.call(0.36, 0.07, 0.02), Color("3a2a1a"))
		_: return false
	return true


static func people(p: Place) -> void:
	if p.key != KEY or over(): return
	_said = {}
	for who: String in CROWD:
		if p.folk.has(who): continue
		var at: Vector3 = CROWD[who][0]
		if back().has(who): at = TREE + (at - TREE).normalized() * (LINE + 0.7)
		var q := p.person(who, at.x, at.z, 0, "stand", who)
		q.face_to(TREE)
	if not p.folk.has(KEEPER): p.person(KEEPER, 8.6, 15.6, 150, "stand", KEEPER)


static func wants(id: String) -> bool:
	if id != "@" + KEEPER: return false
	if G.place == "pudding": return Sides.at(SIDE.id) in [Sides.WAITING, Sides.ON]
	return G.place == KEY and Sides.on(SIDE.id) and clear()


static func verb(id: String) -> String:
	if id == "sd_sw_out": return "Go back to the market"
	return Undercover.verb(id) if id.begins_with("sd_sw_") else ""


static func use(s: Story, id: String) -> bool:
	if id == "@" + KEEPER and Sides.at(SIDE.id) == Sides.WAITING and s.g.place.key == "pudding":
		await _begin(s)
		return true
	if not id.begins_with("sd_sw_"): return false
	if id == "sd_sw_out": await Undercover.leave(s.g, JOB)
	else: return await Undercover.use(s, id)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if not Sides.on(SIDE.id) or not id.begins_with("@"): return false
	var who := id.trim_prefix("@")
	if g.place.key == "pudding" and who == KEEPER:
		await Undercover.enter(g, JOB, "in", 180.0)
		return true
	if g.place.key != KEY: return false
	if who == KEEPER:
		if clear(): await _box(s)
		else: g.bark(Fresh.of(["They won't move for me, hon. I've got a kind face. Go on. Walk at them.", "Get between them and the tree. Then just go for a stroll.", "Slowly. If YOU run, they'll think it's a game."]), g.place.folk[KEEPER])
		return true
	if CROWD.has(who):
		g.bark(CROWD[who][2] if back().has(who) else CROWD[who][1], g.place.folk[who])
		return true
	return false


## They go where he isn't, a bit faster than he walks. All but one.
static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.place.key != KEY or not Sides.on(SIDE.id) or g.tied() and not g.robot: return
	_hush -= dt
	var bees: Variant = g.place.get_meta("bees", null)
	if is_instance_valid(bees): bees.position.y = sin(G.seconds * 1.3) * 0.02
	var silly := g.norb.pose == "lecture"
	var ran := g.norb.speed > 3.2
	if (silly or ran) and _hush <= 0.0 and not g.robot: _seen_through(g, silly)
	for who: String in CROWD:
		var p: Person = g.place.folk.get(who)
		if p == null: continue
		p.speed = 0.0
		if back().has(who): continue
		var home: Vector3 = CROWD[who][0]
		var off: Vector3 = p.position - g.norb.position
		off.y = 0.0
		var go := Vector3.ZERO
		if silly or ran: go = (home - p.position).limit_length(1.0) * 1.4
		elif who == KID: go = -off.normalized() * 2.3 if off.length() < 4.0 and off.length() > 1.5 else Vector3.ZERO if off.length() <= 1.5 else (home - p.position).limit_length(1.0) * 0.4
		elif off.length() < 2.9: go = off.normalized() * 2.3
		else: go = (home - p.position).limit_length(1.0) * 0.25
		if go.length() > 0.12:
			p.position = g.place.slide(p.position, go * dt)
			p.speed = go.length()
			p.turn(atan2(go.x, go.z) if who == KID else atan2(-off.x, -off.z), false) # backing away, with an eye on him
			if off.length() < 4.0 and not _said.has(who) and not silly and not ran:
				_said[who] = 1
				g.ui.bark(p, CROWD[who][1], Color("fff4d8"), 2.6)
		if p.position.distance_to(TREE) > LINE + 0.3: _over_line(g, who)


static func _over_line(g: Game, who: String) -> void:
	back()[who] = 1
	var p: Person = g.place.folk[who]
	p.speed = 0.0
	p.face_to(TREE)
	Sound.play("clue", -8.0)
	g.ui.bark(p, CROWD[who][2], Color("fff4d8"), 2.6)
	if clear(): g.bark("That's everybody. I've never cleared a room OUTSIDE before.")
	G.save()


## It's only Norb. The one who's nearest to the line comes back in.
static func _seen_through(g: Game, silly: bool) -> void:
	_hush = 4.0
	Sound.play("alert", -6.0)
	var l := back().keys()
	var who: String = l[-1] if not l.is_empty() else "Paperboy"
	if not l.is_empty() and Settings.level > 0: back().erase(who)
	g.ui.bark(g.place.folk[who], Fresh.of(["Oh, it's only NORB.", "He's explaining something. It's fine, everybody."] if silly else ["He's running! Is it a race?", "Beekeepers don't run. That's just a man in a hat."]), Color("ffd890"), 2.6)


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[KEEPER, "You're not afraid of bees, are you, hon?"], ["Norb", "I'm afraid of who they report to."], [KEEPER, "That'd be her. She's gone. She took one hive with her, and they're in a tree by the road. All forty thousand."],
		["Norb", "What do they WANT?"], [KEEPER, "A bigger place. I've got a box for them. But there's a crowd. I say, \"Step back, please,\" and they say, \"Oh, aren't they lovely,\" and they step IN."], ["Norb", "You need somebody frightening."],
		[KEEPER, "I need the SUIT to be frightening. I only wear the hat. They all know me. This was my husband's. He hated it. He sold insurance."], ["Norb", "And they'd move, for that?"], [KEEPER, "Honey, I'd move."]])
	if not Disguise.has(FIT): Disguise.give(g, FIT)
	Sides.begin(g, SIDE.id)
	var k := await Shops.pick(g, [KEEPER, "The truck's right there. It's five minutes."], ["Get in the truck"], "(Later)")
	g.loose()
	if k == 0: await Undercover.enter(g, JOB, "in", 180.0)


static func _box(s: Story) -> void:
	var g := s.g
	g.lock()
	var p: Person = g.place.folk[KEEPER]
	await g.ui.fade(1.0, 0.3)
	p.position = g.place.nearest_free(TREE + Vector3(1.9, 0, 1.6))
	p.face_to(TREE + Vector3(0.5, 0, 1.3))
	g.norb.position = g.place.nearest_free(TREE + Vector3(0.4, 0, 3.0))
	g.norb.turn(PI, true)
	g.place.put("sd_sw_box", TREE.x + 0.5, TREE.z + 1.3, 0, {}, {"free": true})
	g.cam(TREE + Vector3(0.8, 1.0, 0.8), 6.5)
	await g.ui.fade(0.0, 0.3)
	await g.talk([[KEEPER, "Now I give the branch one good knock."], ["Norb", "And they all go in?"], [KEEPER, "SHE goes in."]])
	Sound.play("thump", -2.0)
	await g.wait(0.4)
	var n: Node3D = g.place.get_meta("bees")
	var t := g.create_tween()
	t.tween_property(n, "position:y", -1.5, 0.35)
	t.parallel().tween_property(n, "scale", Vector3(0.7, 0.7, 0.7), 0.35)
	await t.finished
	n.hide()
	Sound.play("rustle", -4.0)
	await g.talk([["Norb", "..."], ["Norb", "They're WALKING in."], [KEEPER, "She's in there. So that's home now."], ["Norb", "Forty thousand of them, and it's one lady who decides."], [KEEPER, "She doesn't decide a thing, hon. She just goes, and they'd sooner not be without her."],
		["Norb", "..."], ["Norb", "I know a house like that."], [KEEPER, "Keep the suit. And take a jar. And that's what I'd have paid a man with a siren."]])
	Purse.earn(g, 12, "It's a bit sticky.")
	G.fizz = minf(1.0, G.fizz + 0.2)
	g.loose()
	g.cam_back()
	Sides.finish(g, SIDE.id)
	await Undercover.leave(g, JOB)


# ================================================================ a test

static func shots() -> Array: return [[KEY, Vector3(12.4, 0, 13.4), {}, 11.0]]


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the bees, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("disguise")
	Sides.put(SdTour.SIDE.id, Sides.DONE)
	G.chapter = maxi(G.chapter, 4)
	g.set_hour(11.0, true)
	if not Market.on(): Extras.box("lf_market").day = -1
	await g.go("pudding", gate(g.get_place("pudding")))
	await g.wait(0.5)
	if not can(g.place): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	s.right = 0
	if not g.place.folk.has(KEEPER): g.place.person(KEEPER, g.norb.position.x + 1.0, g.norb.position.z, 0, "stand", KEEPER) # it's every other day
	await use(s, "@" + KEEPER)
	if not Sides.on(SIDE.id) or not Disguise.has(FIT): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	if G.place != KEY: await first(s, "@" + KEEPER)
	if G.place != KEY: return bad.call("he can't get there")
	for t: String in Undercover.amiss(g, JOB): bad.call(t)
	for id: String in JOB.look: await s.use(id)
	for who: String in CROWD:
		var p: Person = g.place.folk[who]
		if g.place.path(g.place.spots["in"], p.position).is_empty(): bad.call("he can't get to " + who)
		for i in 900:
			if back().has(who): break
			var out: Vector3 = (p.position - TREE).normalized()
			g.norb.position = g.place.nearest_free(p.position + out * (2.6 if who == KID else -1.5))
			g.norb.speed = 0.0
			tick(g, 0.05)
			if i % 20 == 0: await g.get_tree().process_frame
		if not back().has(who): bad.call("%s won't go" % who)
	if note().hint == "": bad.call("no hint")
	await s.use("@" + KEEPER)
	if not over() or G.place != "pudding" or g.busy != 0: bad.call("it isn't over")
	Disguise.put_on(g, "")
	G.follow = ""
	print("ROBOT four steps back")

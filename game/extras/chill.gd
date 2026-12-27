class_name Chill
extends RefCounted
## What the weather does to him, and what he can wear against it. Being wet or cold uses up his fizz, a little at a time. A
## raincoat's for the rain, boots are for snow on the ground and gloves are for the cold in the air. None of it takes up one of his
## gear places, no mission needs it, and it goes on by itself: under the coat, so nobody sees.
## Now and then, after a long soaking, he catches a cold, and then he sneezes while he's sneaking till he's had some of Mom's soup.
##
## Extras.box("chill"): own {id: true}, ill, last (the day he caught the last one)

const KIT := { # [name, dollars, the store, what it does, what whoever sells it says, what he says once it's his]
	"mac": ["A folding raincoat", 18, "ar", "Rain can't get him wet.", "It folds up as small as a sandwich. Don't pack them together.", "It goes on UNDER the trench coat. From outside, I'm just a man who isn't wet."],
	"boots": ["Winter boots", 24, "ar", "Snow on the ground doesn't use up fizz.", "Rated to forty below. The man who rated them never came back to say.", "I've got them on under my socks. Don't ask me how. I'm not wasting the sandals."],
	"gloves": ["Wool gloves", 10, "pw", "Cold air doesn't use up fizz.", "They came in one at a time, my friend. A year apart.", "I can still point. I've checked. That was my main worry."]}
const STANDS := {"ar": [1.2, 6.6, 60], "pw": [8.6, 6.4, 15]}
const WET := 0.0011 # of the bar, a second: a shower costs him about a quarter of it
const COLD := 0.0005 # each, for the ground and for the air
const LONG := 75.0 # seconds of being soaked through before he can catch anything
const DAYS := 6 # at least this long between two colds
const SNEEZE := ["Hh... hhh... TCHAAA.", "[He sneezes. Something falls off a shelf.]", "Ah... aah... no. No, it's gone. ...CHOO.", "Tchh. That was a small one. There's a big one behind it."]
const KEEPS := ["chill"] # he's paid for the boots
const NEWS := {"ch_kit": {"when": ["card", 6], "in": "pudding", "say": ["Dress for it", "Getting wet uses up fizz. So does the cold. The army surplus has a raincoat and boots, and the secondhand store has gloves."], "c": "6a9ad8"}}
const FACTS := ["You don't catch a cold from the cold. You catch it from people. That's what I've been saying.", "A sneeze goes about ten miles an hour. That's faster than I do.",
	["@Mom", "Chicken soup's been studied. In a lab. They couldn't work out which part of it does it. I could have told them."]]
const SOUP := [["Norb", "It's been on since Tuesday. It's got a NOODLE in it that's older than some detectives."], ["Norb", "...My nose has just opened. I can smell the garage."]]

static var _soaked := 0.0
static var _next := 12.0
static var _loud := 0.0 # a sneeze carries, for a moment


static func box() -> Dictionary: return Extras.box("chill")
static func has(id: String) -> bool: return box().get("own", {}).has(id)
static func price(id: String) -> int: return Loyal.off(KIT[id][2], Gear.at_level(KIT[id][1]))
static func ill() -> bool: return box().get("ill", false) and G.hero == "Norb" and G.special == ""


## Two nights in bed do it as well, for anybody who never goes near the kitchen.
static func slept_off() -> void:
	if ill() and Hours.days() - int(box().get("last", 0)) >= 2: box().erase("ill")


static func reset() -> void:
	_soaked = 0.0
	_next = 12.0
	_loud = 0.0


static func _out(g: Game) -> bool: return g != null and g.place != null and Seasons.here(g.place) and g.place.inside < 0 and g.place.inside_house == "" and g.story.cases_open() and not Moods.held(g)


## What's getting at him, out there: the ground, the air, or both.
static func freezing(g: Game) -> Array:
	if not _out(g): return []
	var l: Array = []
	if Seasons.white(g.place) and not has("boots"): l.append("boots")
	if (Seasons.cold() or g.weather.kind == "snow" and g.weather.amount > 0.3) and not has("gloves"): l.append("gloves")
	return l


## How fast he gets wet.
static func wets() -> float: return 0.0 if has("mac") else 1.0


static func noticed() -> float: return 1.35 if _loud > 0.0 else 1.0


static func tick(g: Game, dt: float) -> void:
	if G.special != "" or G.hero != "Norb" or g.norb == null or Dreams.on != "": return
	_loud = maxf(0.0, _loud - dt)
	if g.busy > 0 or g.robot: return
	var k := (WET if g._damp > 0.25 and g.story.cases_open() and not Moods.held(g) else 0.0) + COLD * freezing(g).size()
	if k > 0.0: G.fizz = maxf(0.0, G.fizz - dt * k * Traits.thirst())
	if g._damp > 0.95 and g.weather.soaked():
		_soaked += dt
		if _soaked >= LONG:
			_soaked = -9999.0 # once a shower, at most
			if G.did("files") and Hours.days() - int(box().get("last", -DAYS)) >= DAYS and randf() < 0.4: catch_it(g)
	elif g._damp <= 0.0: _soaked = 0.0
	if ill() and g.norb.sneaking and not Wind.scared(g):
		_next -= dt
		if _next < 0.0:
			_next = randf_range(14.0, 22.0)
			_loud = 2.5
			Sound.play("pop", -4.0, 0.7)
			g.bark(Fresh.of(SNEEZE))


static func catch_it(g: Game) -> void:
	box()["ill"] = true
	box()["last"] = Hours.days()
	_next = 6.0
	g.ui.toast("He's caught a cold", "He sneezes when he sneaks. There's soup on Mom's stove.", Color("8ac8a0"))
	g.bark("By nose has gone. ...By nose. Oh, no.")


# ================================================================ in the stores, and on the stove

static func people(p: Place) -> void:
	if not p.has_meta("shops") or G.hero != "Norb" or G.special != "": return
	for k: String in STANDS:
		if not p.get_meta("shops").has(k) or p.things.has("ch_" + k): continue
		var c: Vector2i = p.get_meta("shops")[k]
		p.put("ch_" + k, c.x + STANDS[k][0], c.y + STANDS[k][1], STANDS[k][2], {}, Shops.u("ch_" + k, "Something for the weather"))


static func _sold(id: String) -> Array: return KIT.keys().filter(func(k: String) -> bool: return "ch_" + KIT[k][2] == id)


static func verb(id: String) -> String:
	if id == "stove" and ill() and G.place == "pudding": return "Have some of Mom's soup"
	if not id.begins_with("ch_") or not STANDS.has(id.substr(3)): return ""
	return "Something for the weather"


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "stove" and ill() and G.place == "pudding":
		box().erase("ill")
		Sound.play("munch")
		G.fizz = minf(1.0, G.fizz + 0.5)
		G.nerve = 1.0
		await g.talk(SOUP)
		g.ui.toast("The cold's gone", "It was the soup. It's always the soup.", Color("8ac8a0"))
		return true
	if not id.begins_with("ch_") or not STANDS.has(id.substr(3)): return false
	var l := _sold(id).filter(func(k: String) -> bool: return not has(k))
	if l.is_empty():
		g.bark(Fresh.of(["I've got mine on. You can't tell. That's the point of them.", "I'm dressed for it. I'm dressed for all of it."]))
		return true
	var store := id.substr(3)
	await Shops.meet(s, store)
	var rows := l.map(func(k: String) -> String: return "%s: $%d. %s" % [KIT[k][0], price(k), KIT[k][3]])
	var i := await Shops.pick(g, ["Norb", "Something for the weather." + (" He's got $%d." % Purse.cash()).replace("He's", "I've")], rows, "(Leave it there)")
	if i < 0: return true
	var k: String = l[i]
	if await Shops.short(s, store, price(k), KIT[k][0]): return true
	give(k)
	Sound.play("win")
	if g.place.folk.has(Shops.info(store).who): await g.talk([[Shops.info(store).who, KIT[k][4]], ["Norb", KIT[k][5]]])
	g.ui.toast(KIT[k][0], KIT[k][3], Color("6a9ad8"))
	G.save()
	return true


static func give(id: String) -> void:
	if not box().has("own"): box()["own"] = {}
	box().own[id] = true


# ================================================================ what they look like

static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if not kind.begins_with("ch_") or not STANDS.has(kind.substr(3)): return false
	m.size = Vector3(0.7, 1.0, 0.6)
	m.box(Vector3(0, 0.36, 0), Vector3(0.5, 0.72, 0.4), Color("6a4a30"), 1).box(Vector3(0, 0.74, 0), Vector3(0.66, 0.05, 0.54), Color("2a4a6a")).box(Vector3(0, 0.62, 0.271), Vector3(0.66, 0.24, 0.012), Color("24405c"))
	m.at(Vector3(0, 0.77, 0))
	if kind == "ch_pw": thing(m, "gloves")
	else:
		m.at(Vector3(-0.15, 0.77, 0))
		thing(m, "mac")
		m.at(Vector3(0.17, 0.77, 0))
		thing(m, "boots")
	m.at()
	return true


## One of them, standing on nothing.
static func thing(m: Kit.Mesher, k: String) -> void:
	match k:
		"mac": # folded, with a button on it
			for i in 3: m.soft(Vector3(0, 0.03 + i * 0.05, 0), Vector3(0.28 - i * 0.015, 0.05, 0.32 - i * 0.02), 0.02, Color("e8c83a").darkened(0.06 * (2 - i)))
			m.box(Vector3(0, 0.155, 0.02), Vector3(0.1, 0.012, 0.2), Color("d0a828")).cyl(Vector3(0, 0.16, 0.08), 0.018, 0.018, 0.012, Color("3a3428"))
		"boots":
			for x: float in [-0.08, 0.08]:
				m.soft(Vector3(x, 0.05, 0.05), Vector3(0.13, 0.1, 0.3), 0.04, Color("5a3c28")).cyl(Vector3(x, 0.08, -0.04), 0.065, 0.07, 0.24, Color("6a4830")).cyl(Vector3(x, 0.3, -0.04), 0.08, 0.08, 0.05, Color("ece4d4"))
		"gloves":
			for x: float in [-0.09, 0.09]:
				m.soft(Vector3(x, 0.03, 0.0), Vector3(0.13, 0.05, 0.17), 0.02, Color("a83a34")).box(Vector3(x, 0.03, 0.11), Vector3(0.12, 0.045, 0.06), Color("ece4d4"))
				for i in 4: m.soft(Vector3(x - 0.045 + i * 0.03, 0.03, -0.12), Vector3(0.026, 0.04, 0.09), 0.01, Color("a83a34"))


static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: chill, " + what)
	G.extra.erase("chill")
	Extras.box("purse").clear()
	reset()
	g.set_hour(12.5, true)
	for k: String in KIT:
		await g.go("pudding" if g.get_place("pudding").get_meta("shops").has(KIT[k][2]) else "sh_row", "sh_" + KIT[k][2])
		Extras.people(g.place)
		var id: String = "ch_" + KIT[k][2]
		need.call(g.place.things.has(id), "there's no %s in the store" % k)
		if not g.place.things.has(id): continue
		var to: Vector3 = g.place.things[id].at
		var way := g.place.path(g.norb.position, to)
		need.call(not way.is_empty() and way[-1].distance_to(to) < float(g.place.things[id].reach) + 0.2, "he can't get to %s" % id)
		for t: String in g.place.things:
			if t != id and g.place.things[t].at.distance_to(to) < 0.75: need.call(false, "%s and %s are on the same spot" % [id, t])
		s.right = 0
		Extras.box("purse")["cash"] = price(k) - 1
		await s.use(id)
		need.call(not has(k), "%s for less than it costs" % k)
		Extras.box("purse")["cash"] = price(k)
		await s.use(id)
		need.call(has(k) and Purse.cash() == 0, "%s didn't get sold" % k)
	Extras.box("purse").clear()
	# what it does, with and without
	await g.go("pudding", "porch")
	g.norb.position = g.place.nearest_free(Vector3(60, 0, 38))
	g.place.tick(0.1, g.norb.position)
	var was := Seasons.hold
	Seasons.hold = 3.5
	need.call(freezing(g).is_empty(), "he's got it all on, and he's freezing")
	G.extra.erase("chill")
	need.call(freezing(g).size() == 2, "it's winter, he's in sandals, and he's fine: %s" % [freezing(g)])
	g.robot = false
	G.fizz = 1.0
	for i in 600: tick(g, 0.1)
	need.call(G.fizz < 0.97 and G.fizz > 0.85, "a minute in the snow took %.2f" % (1.0 - G.fizz))
	Seasons.hold = 1.5
	need.call(freezing(g).is_empty(), "he's cold in the summer")
	g._damp = 1.0
	G.fizz = 1.0
	for i in 600: tick(g, 0.1)
	need.call(G.fizz < 0.96 and G.fizz > 0.85, "a minute of being wet took %.2f" % (1.0 - G.fizz))
	g._damp = 0.0
	Seasons.hold = was
	catch_it(g)
	g.norb.sneaking = true
	g.alarm = 0.0
	for i in 300: tick(g, 0.1)
	g.norb.sneaking = false
	g.robot = true
	need.call(verb("stove") != "", "there's no soup")
	await use(s, "stove")
	need.call(not ill(), "it isn't good soup")
	G.fizz = 1.0
	G.extra.erase("chill")
	reset()

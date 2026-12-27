class_name Loyal
extends RefCounted
## The regular's discount: a store that he's done something for takes a tenth off whatever costs $5 or more, from then on. It's small on
## purpose. Everett asked for it on Dec 27 2026, and for the money to stay hard to come by. Shops.buy(), Gear.price(), Chill.price() and
## Stock.price() all go by off(), so the price that's said is the price.
##
## Extras.box("loyal"): done {store: a shift that went well}, told {store: true}

const KEEPS := ["loyal"]
## Side missions that did some good for whoever runs a store.
const FOR := {"sd_last": ["bu", "ph", "hw", "fl"], "sd_inch": ["hw"]}
## What they say when he's next in, the first time it counts.
const SAYS := {"hw": "There he is. Tenth off for you, hon. Don't tell my dad.", "do": "You're on the wall now. Tenth off.", "vi": "I've put you down as staff. It's a tenth off. You can't have a shirt.", "fl": "For you, a little less. The flowers voted.",
	"th": "Tenth off for you, sugar. You've earned your hanger.", "ck": "For you, it is one tenth less. I have measured it.", "pt": "They all remember you. So it's a tenth off.", "mu": "You get a tenth off. That's nearly a third. That's a joke for musicians.",
	"an": "You knew what it was for. Take a tenth off.", "pw": "You sent them home, my friend. For you, a tenth off.", "ar": "You went in first. That's a tenth off, for life.", "ph": "A TENTH OFF FOR THIS MAN! (It's confidential.)", "po": "You found them all a door. A tenth off, and I never said so."}


static func box() -> Dictionary: return Extras.box("loyal")
static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


## Whether he's done that store some good: a shift that went well, a few of whatever it has for him to do, or a mission.
static func to(store: String) -> bool:
	if sub("done").has(store) or Shops.num("best_" + store) > 0: return true
	for id: String in FOR: if store in FOR[id] and Sides.at(id) == Sides.DONE: return true
	match store:
		"an": return Shops.sub("an_").size() >= 3
		"pw": return Shops.num("pw_") >= 2
		"ar": return Shops.num("ar_n") >= 3
		"po": return Shops.num("po_n") >= 2
	return false


static func shift(store: String) -> void: sub("done")[store] = true


static func off(store: String, n: int) -> int: return n - maxi(1, roundi(n * 0.1)) if n >= 5 and to(store) else n


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.8: return
	_t = 0.0
	if g.place == null or g.norb == null or not g.place.has_meta("shops") or G.hero != "Norb" or G.special != "" or g.busy > 0: return
	for store: String in SAYS:
		if sub("told").has(store) or not g.place.get_meta("shops").has(store) or not Shops._within(g.place, store, g.norb.position) or not to(store): continue
		var who: String = Shops.info(store).who
		if not g.place.folk.has(who) or not Shops.sub("met").has(store): return # they say hello first
		sub("told")[store] = true
		for id: String in Gear.ORDER: if Gear.ALL[id][2] == store: g.place.remove("ge_" + id)
		Gear.people(g.place) # with the new price on
		g.bark(SAYS[store], g.place.folk[who])
		g.ui.toast("Regular's discount", "A tenth off anything from $5 up, at %s." % Shops.info(store).name.trim_suffix("."), Purse.GREEN)
		G.save()
		return


# ================================================================ a test

static func robot(g: Game) -> void:
	var need := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: the discount, " + what)
	var sides: Variant = Extras.box("sides").get("at", {}).duplicate()
	for id: String in ["loyal", "gear", "shops", "purse", "stock"]: G.extra.erase(id)
	Extras.box("sides")["at"] = {}
	g.set_hour(12.5, true)
	var all_ := 0
	var less := 0
	for id: String in Gear.ORDER:
		var store: String = Gear.ALL[id][2]
		need.call(SAYS.has(store), "%s never says so" % store)
		var full := Gear.price(id)
		need.call(not to(store), "a discount for nothing at %s" % store)
		shift(store)
		need.call(Gear.price(id) < full and Gear.price(id) >= roundi(full * 0.8), "%s is $%d, and it was $%d" % [id, Gear.price(id), full])
		all_ += full
		less += Gear.price(id)
		sub("done").clear()
	need.call(less >= all_ * 0.88, "it's too much: $%d of $%d" % [less, all_])
	need.call(off("hw", 4) == 4, "a discount on nothing much")
	for id: String in FOR:
		need.call(Sides._sorted().any(func(f: GDScript) -> bool: return f.SIDE.id == id), "no mission called " + id)
		Extras.box("sides")["at"] = {id: Sides.DONE}
		for store: String in FOR[id]: need.call(to(store), "%s has forgotten %s" % [store, id])
	Extras.box("sides")["at"] = {}
	for q: Array in [["an", 3], ["pw", 2], ["ar", 3], ["po", 2]]:
		if q[0] == "an": for i: int in q[1]: Shops.sub("an_")[str(i)] = true
		else: Shops.box()["pw_" if q[0] == "pw" else str(q[0]) + "_n"] = q[1]
		need.call(to(q[0]), "%s has forgotten" % q[0])
	shift("hw")
	Shops.sub("met")["hw"] = true
	await g.go("pudding", "sh_hw_in")
	Extras.people(g.place)
	var before: Node3D = g.place.things["ge_lamp"].node
	_t = 1.0
	Loyal.tick(g, 0.1)
	need.call(sub("told").has("hw") and g.place.things.has("ge_lamp") and g.place.things["ge_lamp"].node != before, "nobody says so")
	Extras.box("purse")["cash"] = Gear.price("lamp")
	g.story.right = 0
	await g.story.use("ge_lamp")
	need.call(Gear.has("lamp") and Purse.cash() == 0, "it isn't the price it says")
	for id: String in ["loyal", "gear", "shops", "purse", "stock"]: G.extra.erase(id)
	Extras.box("sides")["at"] = sides
	print("LOYAL $%d of $%d" % [less, all_])

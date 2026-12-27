class_name Stock
extends RefCounted
## What's new in: a little table by the window of twelve stores, with something different on it every day. What's on it helps him for a
## quarter of an hour and costs a few dollars. Now and then, for two days, one of them's got the only one there is of something, and says
## so by the door. Those are dear, they're his for good, and each does a little: they don't take up a pocket (lining.gd), and the story never
## needs one. If he misses one, it comes around again.
##
## Extras.box("stock"): sold {store: the day}, what {id, till} he's using, rare {n: which time around, id}, own {id: true}

const LASTS := 900.0
const ROUND := 6 # days from one rare thing to the next
const STAYS := 2 # days that it's there
const FROM := 4 # closed cases before the first
const AT := [9.25, 4.9]
const KEEPS := ["stock"]
const NEWS := {"stock": {"when": ["card", 5], "in": "pudding", "say": ["The stores keep changing", "There's a little table by the window. It had one thing on it yesterday, and today it's got another. Now and then it's the only one there is."], "c": "e8b070"}}
const MEDALS := {"st_all": ["One Of One, Six Times", "They only had one of each. I've GOT one of each. So now there aren't any.", "Buy all six of the one of a kind things that turn up in the stores."]}
const FACTS := ["Stores put the milk at the back so that you walk past everything else. I walk past it with my eyes shut. I've bought a lot of things I walked into.", "\"One only\" is what it says. I went back the next week, and it said it again. It was a different one. I respected that."]

## id: [name, dollars, what it's good for, how much, how it looks: shape and two colors, what he says]
const GOODS := {
	"plugs": ["Earplugs, the big ones", 4, "people", 0.8, "tin", "e88a2a", "f4f0e0", "Somebody's telling me something. It looks lovely."],
	"gloves": ["Work gloves", 4, "drawers", 0.12, "roll", "c8a060", "6a4a30", "Now I can go through a drawer without knowing what I'm touching. That's the dream."],
	"socks": ["Somebody's lucky socks", 4, "pace", 1.08, "roll", "4a8ac8", "e8e0d0", "They don't match. That's two kinds of luck."],
	"scarf": ["A big man's scarf", 5, "noticed", 0.85, "roll", "6a5a8a", "8a7aaa", "I'm in here somewhere."],
	"drops": ["Throat drops", 4, "bores", 1.2, "tin", "a83a4a", "f4e0c8", "I was going to stop talking around four. That's over."],
	"powder": ["Foot powder", 5, "pace", 1.08, "bottle", "e8f0f0", "5a9ab8", "My feet are dry. They've never been dry. They're running ahead."],
	"laces": ["Bootlaces, from 1944", 4, "pace", 1.08, "roll", "5a4a30", "3a3020", "They're too long for anything I own. I've tied them on anyway."],
	"cork": ["Burnt cork", 4, "noticed", 0.85, "tin", "3a3430", "8a6a48", "It goes under the eyes. I look like a man who's been told something."],
	"visor": ["The visor from a movie about golf", 4, "sun", 1.4, "roll", "e8f0d0", "4a9a5a", "It's a hat with the hat taken out. The rest still works."],
	"specs": ["Red and blue glasses", 5, "drawers", 0.12, "card", "d84a4a", "4a6ad8", "Everything's coming at me. INCLUDING what's down the back of the couch."],
	"kazoo": ["A kazoo", 4, "bores", 1.2, "stick", "d8b050", "a83a4a", "I open with this. They're tired before I've started."],
	"wool": ["Cotton wool", 4, "people", 0.8, "bottle", "f8f8f4", "a8c8d8", "It's like everybody's in the next room. I wish they were."],
	"bloom": ["A buttonhole", 5, "people", 0.8, "bottle", "6ab07a", "e85a8a", "People look at the flower. The flower can take it."],
	"mint": ["A sprig of mint", 4, "thirst", 0.75, "bottle", "8ac878", "4a9a4a", "It makes every sip think it's two sips."],
	"mute": ["A bell with no clapper", 5, "noticed", 0.85, "tin", "d8b050", "6a5030", "It's for a cat who's got something to hide. We've met."],
	"ball": ["A hamster's water bottle", 4, "thirst", 0.75, "bottle", "a8d0e8", "c8ccd0", "You only get a drop at a time. So THAT'S how they do it."],
	"dial": ["A pocket sundial", 4, "sun", 1.4, "tin", "c8a040", "e8d8a0", "It always knows where the sun is. So now I know where not to be."],
	"oil": ["Watch oil", 5, "pace", 1.08, "bottle", "d8b860", "2a2a2e", "It's for small moving parts. I put it on my knees."],
	"shades": ["Sunglasses, with one arm", 4, "sun", 1.4, "card", "1a1a1e", "8a6a3a", "I've got to keep my head tilted. It makes me look like I'm onto something."],
	"half": ["Half a pair of binoculars", 5, "drawers", 0.12, "stick", "2a2a2e", "b8c0c4", "It's a binocular. I can see one side of everything."],
	"fan": ["A paper fan", 4, "sun", 1.4, "card", "e8d0a8", "c84a4a", "I've got my own weather."],
	"rim": ["A monocle, no glass", 5, "bores", 1.2, "tin", "d8b050", "f4f0e0", "It doesn't do anything for my eye. You should see what it does for my sentences."],
	"spare": ["A spare button", 4, "people", 0.8, "tin", "4a4a58", "b8b0a8", "If it goes badly, I look at the button. It's a very calm button."],
	"pads": ["Felt patches", 5, "noticed", 0.85, "roll", "8a8f98", "5a5f68", "They're for elbows. I've put them on my sandals."],
}
const TABLE := {"hw": ["plugs", "gloves"], "th": ["socks", "scarf"], "ph": ["drops", "powder"], "ar": ["laces", "cork"], "vi": ["visor", "specs"], "mu": ["kazoo", "wool"], "fl": ["bloom", "mint"], "pt": ["mute", "ball"],
	"ck": ["dial", "oil"], "pw": ["shades", "half"], "an": ["fan", "rim"], "ta": ["spare", "pads"]}
## The only one there is: [name, dollars, what it's good for, how much, shape, two colors, what he says, the store, what whoever sells it says]
const RARE := {
	"duck": ["A hip flask shaped like a duck", 24, "thirst", 0.92, "duck", "e8c040", "e87a2a", "You drink out of the head. I say sorry to it every time.", "th", "It came in a coat, sugar. The coat's gone. The duck stayed."],
	"brolly": ["A parasol that folds up to nothing", 26, "sun", 1.2, "stick", "d8c8e8", "8a5a9a", "It's shade, and it goes where I go. I used to have to use buildings.", "an", "It opened by itself, once. In March. We've never spoken of it."],
	"fork": ["A tuning fork", 28, "people", 0.92, "fork", "c8d0d4", "8a9298", "I hit it, and I hold it up, and people wait. Nobody knows what they're waiting for.", "mu", "It's an A. Everybody needs one thing they can be sure of."],
	"compass": ["A brass compass", 32, "pace", 1.04, "tin", "d8b050", "f4f0e0", "It says north's over there. Good. That's ONE of them.", "pw", "He crossed the whole state with it. Then he crossed back, and he pawned it."],
	"glass": ["A four minute hourglass", 34, "bores", 1.08, "glass", "8a5a34", "e8d090", "I turn it over when I start. They watch the sand. They think there's an end.", "ck", "It is made for eggs. But one does not say so."],
	"notes": ["A waterproof notebook", 38, "fee", 1, "card", "4a5a3a", "e8e0c8", "I can take notes in the bath. The Post pays more for a case with notes.", "ar", "You can write in it underwater. I did. It says \"help\"."],
}
const DOES := {"people": "People tire him out less", "drawers": "He finds something in more drawers", "pace": "He walks and runs faster", "noticed": "Guards have to be closer to notice him", "bores": "People he explains to drop off sooner",
	"sun": "The sun takes longer to get to him", "thirst": "Fizz lasts longer", "fee": "Every case he closes pays $1 more"}

## The same, when it's Norb who's saying it.
const MINE := {"people": "People would tire me out less", "drawers": "I'd find something in more drawers", "pace": "I'd walk faster. I'd RUN faster", "noticed": "Guards would have to be closer to notice me", "bores": "I'd explain, and they'd drop off sooner",
	"sun": "The sun would take longer to get to me", "thirst": "My Fizz would last longer", "fee": "Every case I closed would pay $1 more"}


## The rare ones help for good, and most of them only a little, so that's what it says.
static func help(id: String, own := false) -> String:
	var q := row(id)
	var s: String = (MINE if own else DOES)[q[2]]
	if RARE.has(id) and q[3] is float and absf(q[3] - 1.0) < 0.1:
		for w: String in ["less", "faster", "sooner", "longer"]: s = s.replace(" " + w, " a little " + w)
	return s


static func box() -> Dictionary: return Extras.box("stock")
static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]
static func has(id: String) -> bool: return sub("own").has(id)
static func medal(id: String) -> bool: return id == "st_all" and sub("own").size() >= RARE.size()
static func left() -> Array: return [["One of a kind", sub("own").size(), RARE.size(), "There's a card by the door of the store that's got one. It's only there for two days, and then it's another store.", "Some stores have a little table by the window."]]


## What he's using now, or "".
static func using() -> String:
	var w := sub("what")
	var till := float(w.get("till", 0.0))
	return str(w.id) if w.has("id") and G.seconds < till and till <= G.seconds + LASTS + 1.0 else ""


## How much better he is at something, from whatever he's got: multiply by it.
static func k(what: String) -> float:
	var n := 1.0
	var u := using()
	if u != "" and GOODS[u][2] == what and what != "drawers": n *= GOODS[u][3]
	for id: String in RARE: if RARE[id][2] == what and has(id): n *= RARE[id][3]
	return n
static func drawers() -> float: return GOODS[using()][3] if using() != "" and GOODS[using()][2] == "drawers" else 0.0
static func fee() -> int: return 1 if has("notes") else 0


# ================================================================ what's on the table

## Which rare thing is out today, or "". It's picked once for each time around, so it's the same one if he saves and comes back.
static func rare() -> String:
	var d := TownDays.day()
	if d % ROUND >= STAYS or Cases.closed() < FROM: return ""
	var r := sub("rare")
	var n := d / ROUND
	if int(r.get("n", -1)) != n:
		var l := RARE.keys().filter(func(id: String) -> bool: return not has(id))
		r["n"] = n
		r["id"] = l[(n + Astir.seed_()) % l.size()] if not l.is_empty() else ""
	var id: String = r.get("id", "")
	return id if id != "" and not has(id) else ""


## What that store's got out: one of the rare ones, one of its own, or "" when it's sold.
static func out(store: String) -> String:
	var r := rare()
	if r != "" and RARE[r][8] == store: return r
	if int(sub("sold").get(store, -1)) == TownDays.day(): return ""
	var l: Array = TABLE[store]
	return l[(TownDays.day() + TABLE.keys().find(store)) % l.size()]


static func row(id: String) -> Array: return RARE[id] if RARE.has(id) else GOODS[id]
static func price(id: String, store: String) -> int: return Loyal.off(store, Gear.at_level(row(id)[1]) if RARE.has(id) else row(id)[1])


static func people(p: Place) -> void:
	if not p.has_meta("shops") or G.hero != "Norb" or G.special != "": return
	for store: String in TABLE: if p.get_meta("shops").has(store): _lay(p, store)


static func _lay(p: Place, store: String) -> void:
	var id := "st_" + store
	var now := out(store)
	var c: Vector2i = p.get_meta("shops")[store]
	if not p.things.has(id) or p.things[id].node.get_meta("st_has", "") != now:
		p.remove(id)
		p.put("st_table", c.x + AT[0], c.y + AT[1], 270, {"has": now}, Shops.u(id, "What's new in", "", 1.7)).set_meta("st_has", now)
	var card := RARE.has(now)
	if card and not p.things.has(id + "_card"): p.put("poster", c.x + 6.5, c.y + 8.1, 0, {"c": "f0d060", "tc": "3a2418", "t": "ONE\nONLY", "px": 0.2}, Shops.u(id + "_card", "A card by the door", "", 1.2).merged({"free": true}))
	elif not card: p.remove(id + "_card")


static var _t := 0.0
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.7: return
	_t = 0.0
	if sub("what").has("id") and using() == "":
		if g.busy == 0: g.ui.toast("That's worn off", GOODS[sub("what").id][0] + ".", Color("c8b8a0"))
		sub("what").clear()
	if g.place == null or g.norb == null or not g.place.has_meta("shops") or G.hero != "Norb" or G.special != "" or g.busy > 0: return
	for store: String in TABLE:
		if not g.place.get_meta("shops").has(store): continue
		var inn := Shops._within(g.place, store, g.norb.position)
		if not inn: _lay(g.place, store)
	var r := rare()
	if r != "" and int(box().get("said", -1)) != int(sub("rare").n) and g.place.key == "pudding":
		box()["said"] = int(sub("rare").n)
		g.ui.toast("One only", "There's a card in the door at %s. It won't be there long." % Shops.info(RARE[r][8]).name, Color("f0d060"))


static func verb(id: String) -> String: return "Read it" if id.begins_with("st_") and id.ends_with("_card") else "Take a look" if id.begins_with("st_") and TABLE.has(id.trim_prefix("st_")) else ""


static func use(s: Story, id: String) -> bool:
	if not id.begins_with("st_"): return false
	var store := id.trim_prefix("st_").trim_suffix("_card")
	if not TABLE.has(store): return false
	var g := s.g
	if id.ends_with("_card"):
		g.bark(Fresh.of(["\"ONE ONLY.\" One WHAT? They've got me. I'm going in.", "\"ONE ONLY. BY THE WINDOW.\" That's how they got me the last time."]))
		return true
	await Shops.meet(s, store)
	var now := out(store)
	if now == "":
		g.bark(Fresh.of(["It's a table with a card on it. \"MORE TOMORROW.\" That's what I say about everything.", "I bought what was on it. They've left the table out, so I can see what I've done."]))
		return true
	var q := row(now)
	var cost := price(now, store)
	var one := RARE.has(now)
	if one: await g.talk([[Shops.info(store).who, q[9]]])
	var words := "%s. %s, %s." % [q[0], help(now, true), "for good" if one else "for a quarter of an hour"]
	if not one and using() != "": words += " (Instead of: %s.)" % GOODS[using()][0].to_lower()
	if await Shops.pick(g, ["Norb", words], ["Buy it: $%d%s" % [cost, Purse.short(cost)]], "(Leave it there)") < 0: return true
	if out(store) != now: return true # it's gone midnight
	if await Shops.short(s, store, cost, q[0] if one else ""): return true
	Sound.play("win" if one else "item")
	if one: sub("own")[now] = true
	else:
		sub("sold")[store] = TownDays.day()
		box()["what"] = {"id": now, "till": G.seconds + LASTS}
	g.ui.toast(q[0], help(now) + (". It's his for good, and it doesn't need a pocket." if one else ", for a quarter of an hour."), Color("f0d060") if one else Color("e8b070"))
	g.bark(q[7])
	_lay(g.place, store)
	G.save()
	return true


# ================================================================ how it looks

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "st_table": return false
	var wood := Color("8a6440")
	m.box(Vector3(0, 0.68, 0), Vector3(0.8, 0.06, 0.56), wood, 1)
	for x: float in [-0.33, 0.33]: for z: float in [-0.21, 0.21]: m.box(Vector3(x, 0.33, z), Vector3(0.06, 0.66, 0.06), wood.darkened(0.2), 1)
	m.box(Vector3(0, 0.715, 0), Vector3(0.62, 0.012, 0.4), Color("a83a4a"), 0)
	var id: String = o.get("has", "")
	m.box(Vector3(0 if id == "" else -0.25, 0.8, 0.15), Vector3(0.24, 0.16, 0.02), Color("f8f0d8"))
	if id == "": return true
	var old := m.xf
	m.xf = m.xf * Transform3D(Basis.IDENTITY.scaled(Vector3.ONE * 1.25), Vector3(0.06, 0.72, 0))
	thing(m, id)
	m.xf = old
	return true


## It stands on 0, and it's about 0.3 across.
static func thing(m: Kit.Mesher, id: String) -> void:
	var q := row(id)
	var a := Color(q[5])
	var b := Color(q[6])
	match q[4]:
		"tin": m.cyl(Vector3(0, 0, 0), 0.13, 0.13, 0.07, a).cyl(Vector3(0, 0.07, 0), 0.105, 0.105, 0.012, b)
		"bottle": m.cyl(Vector3(0, 0, 0), 0.08, 0.08, 0.2, a).cyl(Vector3(0, 0.2, 0), 0.08, 0.04, 0.05, a).cyl(Vector3(0, 0.25, 0), 0.045, 0.045, 0.05, b)
		"roll": m.bar(Vector3(-0.14, 0.07, 0), Vector3(0.14, 0.07, 0), 0.07, a, 0, 0.0, 10).bar(Vector3(-0.03, 0.07, 0), Vector3(0.03, 0.07, 0), 0.076, b, 0, 0.0, 10).bar(Vector3(-0.12, 0.05, 0.12), Vector3(0.12, 0.05, 0.12), 0.05, a.darkened(0.15), 0, 0.0, 10)
		"card": m.box(Vector3(0, 0.12, 0), Vector3(0.28, 0.22, 0.05), a).box(Vector3(0.06, 0.12, 0.028), Vector3(0.1, 0.14, 0.008), b)
		"stick": m.bar(Vector3(-0.17, 0.05, 0.03), Vector3(0.12, 0.12, -0.02), 0.045, a, 0, 0.0, 10).bar(Vector3(0.12, 0.12, -0.02), Vector3(0.18, 0.135, -0.03), 0.055, b, 0, 0.0, 10)
		"fork": m.bar(Vector3(0, 0.0, 0), Vector3(0, 0.12, 0), 0.02, b, 0, 0.0, 8).bar(Vector3(-0.05, 0.13, 0), Vector3(0.05, 0.13, 0), 0.02, a, 0, 0.0, 8).bar(Vector3(-0.05, 0.12, 0), Vector3(-0.05, 0.36, 0), 0.018, a, 0, 0.05, 8).bar(Vector3(0.05, 0.12, 0), Vector3(0.05, 0.36, 0), 0.018, a, 0, 0.05, 8)
		"glass":
			m.cyl(Vector3(0, 0, 0), 0.11, 0.11, 0.03, a).cyl(Vector3(0, 0.3, 0), 0.11, 0.11, 0.03, a).cyl(Vector3(0, 0.03, 0), 0.08, 0.015, 0.135, b).cyl(Vector3(0, 0.165, 0), 0.015, 0.08, 0.135, Color("d0e4e8"))
			for i in 3: m.bar(Vector3(cos(TAU * i / 3.0 + 0.5) * 0.095, 0.02, sin(TAU * i / 3.0 + 0.5) * 0.095), Vector3(cos(TAU * i / 3.0 + 0.5) * 0.095, 0.31, sin(TAU * i / 3.0 + 0.5) * 0.095), 0.012, a, 0, 0.0, 6)
		"duck":
			m.ball(Vector3(0, 0.1, 0), Vector3(0.15, 0.1, 0.1), a).ball(Vector3(0.1, 0.22, 0), Vector3(0.07, 0.07, 0.065), a).box(Vector3(0.18, 0.21, 0), Vector3(0.06, 0.022, 0.05), b).ball(Vector3(0.12, 0.24, 0.055), Vector3(0.012, 0.012, 0.012), Color("1a1a1e"))
			m.cyl(Vector3(0.1, 0.285, 0), 0.03, 0.03, 0.04, Color("b8c0c4"))


# ================================================================ a test

static func robot(g: Game) -> void:
	var s := g.story
	var need := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: stock, " + what)
	for id: String in ["stock", "gear", "shops", "purse"]: G.extra.erase(id)
	g.set_hour(12.5, true)
	var plain := [Traits.people(), Traits.pace(false, false), Traits.noticed(), Traits.thirst(), Traits.bores(), Purse.fee(g, Cases.LIST[0], false)]
	for store: String in TABLE:
		for id: String in TABLE[store]: need.call(GOODS.has(id) and DOES.has(GOODS[id][2]), "%s isn't anything" % id)
		await g.go("pudding" if g.get_place("pudding").get_meta("shops").has(store) else "sh_row", "sh_" + store)
		Extras.people(g.place)
		var t := "st_" + store
		need.call(g.place.things.has(t), "no table at " + store)
		if not g.place.things.has(t): continue
		var to: Vector3 = g.place.things[t].at
		for in_: String in ["", "_in"]:
			var way := g.place.path(g.place.spots["sh_" + store + in_], to)
			need.call(not way.is_empty() and way[-1].distance_to(to) < 1.9, "he can't get to the table at " + store)
		for q: String in g.place.things: if q != t and g.place.things[q].at.distance_to(to) < 0.75: need.call(false, "%s and %s are on the same spot" % [t, q])
	TownDays.box().merge({"d": ROUND + STAYS, "h": G.hour, "m": Hours.days()}, true)
	var first := out("hw")
	Purse.at_least(3)
	s.right = 0
	await s.use("st_hw")
	need.call(using() == "" and Purse.cash() == 3, "%s for nothing" % first)
	Extras.box("purse")["cash"] = 10
	await g.go("pudding" if g.get_place("pudding").get_meta("shops").has("hw") else "sh_row", "sh_hw")
	s.right = 0
	await s.use("st_hw")
	need.call(using() == first and Purse.cash() == 6 and out("hw") == "", "he didn't get the %s" % first)
	box().what.till = G.seconds - 1.0
	need.call(using() == "" and k("people") == 1.0, "it doesn't wear off")
	TownDays.box().merge({"d": ROUND + STAYS + 1, "h": G.hour}, true)
	need.call(out("hw") != first and out("hw") != "", "it's the same thing the next day")
	var seen := {}
	var was := G.cases.duplicate()
	for q: Dictionary in Cases.LIST.slice(0, 9): G.cases[q.id] = -1
	for i in 30: # what turns up, if he buys them all
		TownDays.box().merge({"d": ROUND * i, "h": G.hour}, true)
		var r := rare()
		if r == "": continue
		need.call(rare() == r and out(RARE[r][8]) == r and not seen.has(r), "%s twice" % r)
		seen[r] = true
		sub("own")[r] = true
		need.call(rare() == "", "another one, the same day")
	need.call(seen.size() == RARE.size() and medal("st_all"), "only %d turned up" % seen.size())
	G.cases = was
	var now := [Traits.people(), Traits.pace(false, false), Traits.noticed(), Traits.thirst(), Traits.bores(), Purse.fee(g, Cases.LIST[0], false)]
	for i: int in [0, 1, 3, 4, 5]: need.call(now[i] != plain[i], "number %d does nothing" % i)
	for id: String in RARE: need.call(not Uses.thing("rare:" + id).is_empty(), "%s isn't in his coat" % id)
	for id: String in ["stock", "gear", "shops", "purse"]: G.extra.erase(id)
	print("STOCK ", seen.keys())

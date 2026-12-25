class_name Purse
extends RefCounted
## Norb's money. He hasn't got a job, he's got JOBS. Every feature that pays him or charges him goes through here, so that
## there's one pile of it. About five dollars for a minute's play is right.
##
## Extras.box("purse"): cash, earned (all he's ever made), spent, back (he's had what he was owed from before there was any),
## want [name, dollars] the last thing that he couldn't afford. It's what he's saving up for, till he has it.

const GREEN := Color("9ad07a")


static func cash() -> int:
	return int(Extras.box("purse").get("cash", 0))


static func earned() -> int:
	return int(Extras.box("purse").get("earned", 0))


static func spent() -> int:
	return int(Extras.box("purse").get("spent", 0))


## Pays him. `why` goes under it in the notice, or leave it out to say so yourself.
static func earn(g: Game, n: int, why := "") -> void:
	if n <= 0: return
	var b := Extras.box("purse")
	var w := saving()
	var nearly := not w.is_empty() and cash() < int(w[1])
	b["cash"] = cash() + n
	b["earned"] = earned() + n
	if why != "":
		Sound.play("item")
		g.ui.toast("$%d  (%s)" % [n, so_far()], why, GREEN)
	if nearly and cash() >= int(w[1]) and g != null: g.ui.toast("That's enough", "$%d, for %s." % [int(w[1]), w[0]], UI.AMBER)


## What he's saving up for: [name, dollars], or nothing.
static func saving() -> Array:
	var w: Variant = Extras.box("purse").get("want", [])
	return w if w is Array else []


static func want(what: String, n: int) -> void: Extras.box("purse")["want"] = [what, n]


## How much he's got, or how far along he is.
static func so_far() -> String:
	var w := saving()
	return "he's got $%d" % cash() if w.is_empty() or cash() >= int(w[1]) else "$%d of $%d for %s" % [cash(), int(w[1]), w[0]]


## True if he had it. Then it's gone. If he hadn't, and it's got a name, that's what he's saving up for.
static func spend(n: int, what := "") -> bool:
	if n > cash():
		if what != "": want(what, n)
		return false
	var b := Extras.box("purse")
	if what != "" and not saving().is_empty() and saving()[0] == what: b.erase("want")
	b["cash"] = cash() - n
	b["spent"] = spent() + n
	return true


const NEAR := 110.0 # metres. The old town's all closer to his house than this
const BLOCK := 12.0
const AWAY := 10 # dollars for anywhere on the bus

## What a case or a tip is worth on top, for how far across town it sent him: nothing near home, about $12 for downtown,
## $10 for anywhere he leaves town for, and $30 at most. Other planets don't take the Post.
static func fare(g: Game, stops: Array) -> int:
	var p := g.get_place("pudding")
	var far := 0.0
	for s: Dictionary in stops:
		var where: String = s.get("place", "pudding")
		if where not in ["pudding", "basement"] + Story.SPACE: far = maxf(far, AWAY * BLOCK)
		if where != "pudding" or not s.get("at") is String: continue
		var at: String = s.at
		var v: Vector3 = p.things[at].at if p.things.has(at) else p.folk[at.substr(1)].position if at.begins_with("@") and p.folk.has(at.substr(1)) else p.things.down.at
		far = maxf(far, Vector2(v.x - p.things.down.at.x, v.z - p.things.down.at.z).length())
	return 0 if far < NEAR else mini(roundi(far / BLOCK), 30)


static func walked(g: Game, stops: Array) -> void: earn(g, fare(g, stops), "The Post pays by the block, for anything from across town.")

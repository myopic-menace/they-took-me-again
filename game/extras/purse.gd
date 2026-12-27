class_name Purse
extends RefCounted
## Norb's money. He hasn't got a job, he's got JOBS. Every feature that pays him or charges him goes through here, so that
## there's one pile of it. About five dollars for a minute's play is right.
##
## Extras.box("purse"): cash, earned (all he's ever made), spent, back (he's had what he was owed from before there was any),
## want [name, dollars] the last thing that he couldn't afford. It's what he's saving up for, till he has it.

const GREEN := Color("9ad07a")
const FACTS := ["The Post pays for tips. It isn't a job. A job's when they know where you live.", "Reuters started out with forty five pigeons. It was the fastest news there was. Ask yourself what the pigeons knew.",
	"In 1833 you could get a newspaper in New York for a penny. It was the first one that cheap. Two years later it said there were bat people on the moon, and it sold out."]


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
	b["cash"] = cash() + n
	b["earned"] = earned() + n
	if why != "":
		Sound.play("item")
		g.ui.toast("$%d  (%s)" % [n, so_far()], why, GREEN)
	if g != null: enough(g, cash() - n)


## Says so if he's got what he was saving for now, and hadn't when he had `was`.
static func enough(g: Game, was: int) -> void:
	var w := saving()
	if not w.is_empty() and was < int(w[1]) and cash() >= int(w[1]): g.ui.toast("That's enough", "$%d, for %s." % [int(w[1]), w[0]], UI.AMBER)


## What he's saving up for: [name, dollars], or nothing.
static func saving() -> Array:
	var w: Variant = Extras.box("purse").get("want", [])
	return w if w is Array else []


static func want(what: String, n: int) -> void: Extras.box("purse")["want"] = [what, n]


## How much he's got, or how far along he is.
static func so_far() -> String:
	var w := saving()
	return "he's got $%d" % cash() if w.is_empty() or cash() >= int(w[1]) else "$%d of $%d for %s" % [cash(), int(w[1]), w[0]]


## For the robot players: he's got this much, whatever he had.
static func at_least(n: int) -> void: Extras.box("purse")["cash"] = maxi(cash(), n)


## What goes after a price that he hasn't got: how much more it takes. Nothing, if he has.
static func short(n: int) -> String: return "" if cash() >= n else ", $%d more to go" % (n - cash())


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
## $10 for anywhere he leaves town for, and $30 at most. Other planets don't take the Post. A case pays a fee as well.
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


const TIP := 3 # for one off the red phone
const CASE := 4 # what the Post gives him for a quick case, and a long one's twice that
const FIRST := 2 # and for getting it right the first time
const FROM := ["from the Post's tip jar", "from the Post, in an envelope marked READER", "from the Post, all in dimes", "from the Post, for the whole story", "from the Post. It's stapled to a coupon", "from the Post. They spelled Norbert right",
	"from the Post. They spelled Norbert wrong", "from the Post, with a sticky note: WOW", "from the Post, for the headline", "from the Post. It smells of ink", "from the Post, folded in the crossword", "from the Post, to stop him calling"]
const RANG := ["The Post pays for tips, and more for anything from across town.", "It came with the paper. It was IN the paper. He nearly threw it out.", "The Post says thanks, and please don't call before nine.", "\"ANONYMOUS TIPSTER.\" It's got his address on it.", "It's folded very small. That's how you know it's for information.", "The Post rounds up. He counted it twice, in case."]
const LATE := 60 # the most he's sent for the ones he closed before it paid for any

## What closing a case is worth in dollars. Most of them are near home, so the walk on its own came to nothing.
static func fee(g: Game, c: Dictionary, first: bool) -> int:
	return Gear.fee() + Stock.fee() + CASE * (1 if Cases.part(c.id) == 1 else 2) + (FIRST if first else 0) + Perks.more("case") + fare(g, c.stops + [c])


## What he's owed for the ones he'd closed before any of them paid, not counting this one. It's only ever sent once.
static func late() -> int:
	var b := Extras.box("purse")
	if b.has("late"): return 0
	b["late"] = mini((Cases.closed() - 1) * CASE, LATE)
	return b.late


static func tip(g: Game, stops: Array) -> void: earn(g, TIP + fare(g, stops), Fresh.of(RANG))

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

class_name Purse
extends RefCounted
## Norb's money. He hasn't got a job, he's got JOBS. Every feature that pays him or charges him goes through here, so that
## there's one pile of it. About five dollars for a minute's play is right.
##
## Extras.box("purse"): cash, earned (all he's ever made), spent, back (he's had what he was owed from before there was any).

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
	b["cash"] = cash() + n
	b["earned"] = earned() + n
	if why != "":
		Sound.play("item")
		g.ui.toast("$%d  (he's got $%d)" % [n, cash()], why, GREEN)


## True if he had it. Then it's gone.
static func spend(n: int) -> bool:
	if n > cash(): return false
	var b := Extras.box("purse")
	b["cash"] = cash() - n
	b["spent"] = spent() + n
	return true


const NEAR := 110.0 # metres. The old town's all closer to his house than this
const BLOCK := 12.0

## What a case or a tip is worth on top, for how far across town it sent him: nothing near home, about $12 for downtown, and $30 at most.
static func fare(g: Game, stops: Array) -> int:
	var p := g.get_place("pudding")
	var far := 0.0
	for s: Dictionary in stops:
		if s.get("place", "pudding") != "pudding" or not s.get("at") is String: continue
		var at: String = s.at
		var v: Vector3 = p.things[at].at if p.things.has(at) else p.folk[at.substr(1)].position if at.begins_with("@") and p.folk.has(at.substr(1)) else p.things.down.at
		far = maxf(far, Vector2(v.x - p.things.down.at.x, v.z - p.things.down.at.z).length())
	return 0 if far < NEAR else mini(roundi(far / BLOCK), 30)


static func walked(g: Game, stops: Array) -> void: earn(g, fare(g, stops), "The Post pays by the block, for anything from across town.")

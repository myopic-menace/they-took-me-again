class_name Purse
extends RefCounted
## Norb's money. He hasn't got a job, he's got JOBS. Every feature that pays him or charges him goes through here, so that
## there's one pile of it. About five dollars for a minute's play is right.
##
## Extras.box("purse"): cash, earned (all he's ever made), spent, back (he's had what he was owed from before there was any).

const GREEN := Color("9ad07a")


static func have() -> int:
	return int(Extras.box("purse").get("cash", 0))


static func earned() -> int:
	return int(Extras.box("purse").get("earned", 0))


static func spent() -> int:
	return int(Extras.box("purse").get("spent", 0))


## Pays him. `why` goes under it in the notice, or leave it out to say so yourself.
static func earn(n: int, why := "") -> void:
	if n <= 0: return
	var b := Extras.box("purse")
	b["cash"] = have() + n
	b["earned"] = earned() + n
	if why != "":
		Sound.play("item")
		Game.me.ui.toast("$%d  (he's got $%d)" % [n, have()], why, GREEN)


## True if he had it. Then it's gone.
static func spend(n: int) -> bool:
	if n > have(): return false
	var b := Extras.box("purse")
	b["cash"] = have() - n
	b["spent"] = spent() + n
	return true

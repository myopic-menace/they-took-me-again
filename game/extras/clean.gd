class_name Clean
extends RefCounted
## Clean work: a case closed with nobody catching him, and nothing he named being wrong, from opening it to closing it. It pays a bit
## more, and that's all it does. Nothing's ever taken for work that wasn't.
##
## Extras.box("clean"): "bad" {case: 1} the ones he's slipped up on and hasn't closed yet, "n" how many he's closed clean, "run" how
## many of them one after the other, "best" the longest that has ever been.

const QUICK := 2 # dollars. It's what being right the first time used to pay
const LONG := 6
const FROM := 3 # the card says what it's for from his third case on. He gets it before that, too
const MEDALS := {
	"cl_clean": ["Not A Mark On It", "Ten cases. Nobody saw me, and nobody corrected me. I've told everyone, so it's a draw.", "Close ten cases without getting caught or naming the wrong name."],
	"cl_run": ["Five For Five", "Five in a row. After the fourth one I stopped touching doorknobs.", "Close five cases in a row without a slip."]}
const FACTS := ["Fingerprints don't change your whole life. It's the only thing about me that's never been out of date."]


static func box() -> Dictionary: return Extras.box("clean")
static func num(k: String) -> int: return int(box().get(k, 0))


static func bad() -> Dictionary:
	if not box().get("bad") is Dictionary: box()["bad"] = {}
	return box()["bad"]


## Somebody caught him, and it got as far as being sent back. An excuse that works doesn't count, and nor does somebody who only looked twice.
static func caught() -> void:
	var k := Clues.away()
	if k == "" and G.follow != "" and int(G.cases.get(G.follow, 0)) > 0: k = G.follow
	wrong(k)


## He named somebody, or showed them something, and it wasn't.
static func wrong(k: String) -> void:
	if k != "" and G.special == "": bad()[k] = 1


static func spotless(k: String) -> bool: return not bad().has(k)


## What it's worth on top, in dollars.
static func worth(c: Dictionary) -> int: return QUICK if Cases.part(c.id) == 1 else LONG


## A case is closed. True if it was clean.
static func shut(k: String, first: bool) -> bool:
	var ok := first and spotless(k)
	bad().erase(k)
	if ok:
		box()["n"] = num("n") + 1
		box()["run"] = num("run") + 1
		box()["best"] = maxi(num("best"), num("run"))
	else: box()["run"] = 0
	return ok


static func medal(id: String) -> bool:
	match id:
		"cl_clean": return num("n") >= 10
		"cl_run": return num("best") >= 5
	return false


static func robot(g: Game) -> void:
	var was: Dictionary = box().duplicate(true)
	var cases := G.cases.duplicate()
	var follow := G.follow
	box().clear()
	var need := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: clean work, %s" % what)
	need.call(shut("loaf", true), "a clean one isn't")
	wrong("loaf")
	need.call(not shut("loaf", true) and num("run") == 0, "a wrong name's clean")
	need.call(shut("loaf", true), "it's held against him the next time")
	G.cases["loaf"] = 1
	G.follow = "loaf"
	caught()
	need.call(not spotless("loaf"), "getting caught is clean")
	need.call(Purse.fee(g, Cases.find("loaf"), true) - Purse.fee(g, Cases.find("loaf"), false) == QUICK, "it pays $%d" % (Purse.fee(g, Cases.find("loaf"), true) - Purse.fee(g, Cases.find("loaf"), false)))
	for i in 10: shut("loaf", true)
	shut("loaf", false)
	need.call(medal("cl_clean") and medal("cl_run"), "no medal for ten of them")
	G.extra["clean"] = was
	G.cases = cases
	G.follow = follow

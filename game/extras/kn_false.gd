class_name KnFalse
extends RefCounted
## Rummaging (knacks.gd): some of what he's been through has another bottom under the bottom. Which ones is settled for the whole game
## (newtown.gd), and he can tell more of them the better he gets. A find, then a few dollars, then something he hasn't got yet.

const SHARE := [14, 20, 28] # of a hundred, at each of Knacks.AT
const CASH := 24 # all there is, in the whole game
const NOTES := ["\"YOU'VE FOUND THE SECRET BOTTOM. PLEASE DON'T TELL HAROLD.\" Harold, I'm sorry.", "It's a second bottom, and it's empty. Somebody built a hiding place, and then had nothing to hide.", "One button, wrapped in tissue paper. That's a button with a past.",
	"It's a list. \"MILK. EGGS. FALSE BOTTOM.\" They've crossed off the milk.", "A note. \"IF YOU CAN READ THIS, YOU'VE BENT DOWN TOO FAR.\" I have.", "It's the instructions for the drawer."]
const HINT := "It's shallower on the inside than it is on the outside. That's either cheap, or it's VERY expensive."


static func _tier() -> int: return 2 if Knacks.can("rummage", 8) else 1 if Knacks.can("rummage", 5) else 0 if Knacks.can("rummage", 2) else -1
static func _mark(p: Place, id: String) -> String: return "kf_%s_%s" % [p.key, id]


## Whether there's another bottom in this one, that he'd spot by now and hasn't had out.
static func has(p: Place, id: String) -> bool:
	if G.hero != "Norb" or G.special != "" or _tier() < 0 or p == null or not p.things.has(id) or not p.things[id].has("kind"): return false
	if Loot.full(p, id) or G.looked.has(_mark(p, id)) or Loot.sort(p, id) in ["", "shop"]: return false
	return absi(NewTown.drawer("kf:%s/%s" % [p.key, id])) % 100 < SHARE[_tier()]


static func verb(id: String) -> String: return "Lift the bottom out" if Game.me != null and has(Game.me.place, id) else ""


## He's just been through it for the first time, and something wasn't right about it.
static func searched(s: Story, id: String) -> void:
	if has(s.g.place, id): s.g.bark(HINT)


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if not has(g.place, id): return false
	G.looked[_mark(g.place, id)] = 1
	var n := Knacks.num("false_n")
	var paid := Knacks.num("false_cash")
	Knacks.box()["false_n"] = n + 1
	Traits.learn("rummage", 5.0)
	Sound.play("creak", -8.0)
	var t := _tier()
	var new := Loot.pool(g.place, id).filter(func(k: String) -> bool: return not G.finds.has(k))
	var any := Loot.pool(g.place, id)
	if t == 2 and n % 3 != 1 and not new.is_empty():
		await _got(g, id, new[randi() % new.size()])
		Knacks.done("false_8")
	elif t >= 1 and n % 2 == 1 and paid < CASH:
		var d := mini(2 + n % 3, CASH - paid)
		Knacks.box()["false_cash"] = paid + d
		g.bark(Fresh.of(["%s, folded very small. That's somebody's rainy day. It's dry out." % ("$%d" % d), "$%d, and a thumbprint. I'll keep them apart." % d, "$%d. It's been in there so long, it's gone shy." % d]))
		Purse.earn(g, d, "Under the bottom")
		Knacks.done("false_5")
	elif n % 4 == 2 or any.is_empty():
		Sound.play("paper", -6.0)
		g.bark(Fresh.of(NOTES))
	else:
		await _got(g, id, any[randi() % any.size()])
	Knacks.done("false_2")
	G.save()
	return true


static func _got(g: Game, id: String, k: String) -> void:
	G.finds[k] = int(G.finds.get(k, 0)) + 1
	await g.play(Loot.Rummage.new({"name": "Under the bottom: " + g.place.things[id].name, "list": [k]}))


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: false bottoms, " + t)
	await g.go("pudding", "square")
	Knacks.box().clear()
	var had := Purse.cash()
	var l := g.place.things.keys().filter(func(id: String) -> bool: return g.place.things[id].has("kind") and Loot.sort(g.place, id) not in ["", "shop"])
	for id: String in l: G.looked["got_%s_%s" % [g.place.key, id]] = 1
	var count := []
	for lv: int in [1] + Knacks.AT:
		G.skills["rummage"] = Traits.need(lv)
		var here := l.filter(func(id: String) -> bool: return has(g.place, id))
		count.append(here.size())
		for id: String in here.slice(0, 12):
			if g.story.case_at(id) != "": continue
			if verb(id) == "": bad.call("no button on " + id)
			await use(g.story, id)
			if has(g.place, id): bad.call("the same one twice")
	print("FALSE BOTTOMS: %s of %d drawers in town, $%d" % [count, l.size(), Purse.cash() - had])
	if count[0] != 0 or count[1] < 3 or Purse.cash() - had > CASH: bad.call("there's too many, or too few")
	for q: String in ["false_2", "false_5", "false_8"]: if not Knacks.did(q): bad.call("never " + q)

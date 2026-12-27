class_name Heavy
extends RefCounted
## What he's got in his pockets has a weight. Over so many loose things he's a bit slower (Needs.SLOW), till he's been down in the
## basement, where it all comes out by itself. It's still his: the workbench, the coat and everybody who wants one can use it.
## Food, clothes, gear and anything a mission needs weigh nothing.
##
## A `static func holds(g) -> int` in any file here adds to what he can carry: the baskets on his bike do.
##
## Extras.box("heavy"): left {find: how many of them are at home}, told

const ROOM := 14
const OUT := ["Everything out. That's eleven pockets, and I found a twelfth.", "It all goes on the pile. The pile's a system.", "I can feel my shoulders. I'd forgotten I had two.", "There. Now it's the floor's problem."]

static var _t := 0.0
static var _now := 0


static func box() -> Dictionary: return Extras.box("heavy")


static func counts(k: String) -> bool: return Loot.FINDS.has(k) and Loot.FINDS[k][2] != "food"


## Everything he's found so far is at home. It's what an old save starts with, too.
static func empty() -> void:
	var l := {}
	for k: String in G.finds: if counts(k) and int(G.finds[k]) > 0: l[k] = int(G.finds[k])
	box()["left"] = l
	_now = 0


## How many things he's got on him.
static func load_() -> int:
	if not box().has("left"): empty()
	var left: Dictionary = box().left
	var n := 0
	for k: String in G.finds:
		if not counts(k): continue
		var have := int(G.finds[k])
		if int(left.get(k, 0)) > have: left[k] = have # it's been used, or somebody wanted it
		n += have - int(left.get(k, 0))
	return n


static func room(g: Game) -> int:
	var n := ROOM
	for f: GDScript in Extras.having("holds"): n += int(f.call("holds", g))
	return n


static func on() -> bool: return Game.me != null and G.hero == "Norb" and G.special == "" and Game.me.story.cases_open() and _now > room(Game.me)


static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.5 or G.hero != "Norb" or G.special != "" or g.norb == null: return
	_t = 0.0
	var was := on()
	_now = load_()
	if g.busy > 0: return
	if g.place.key == "basement" and Dreams.on == "" and _now > 0:
		var n := _now
		empty()
		if n >= 6 and not g.robot:
			Sound.play("item")
			g.bark(Fresh.of(OUT))
			g.ui.toast("Pockets emptied", "%d things, on the pile. They're still his to use." % n, Color("c8a878"))
	elif on() and not was and not g.robot:
		var told: int = int(box().get("told", 0))
		box()["told"] = told + 1
		if told < 2: g.ui.toast("Heavy pockets", "%d loose things on him, and %d is plenty. He's slower till he's been home to the basement." % [_now, room(g)], Color("c8a878"))
		g.bark(["I'm rattling. A spy doesn't rattle.", "My coat's got its own gravity.", "I'm carrying a SPOON for every situation."][told % 3])


static func robot(g: Game) -> void:
	var bad := func(what: String) -> void: push_error("ROBOT FAILED heavy: " + what)
	var finds := G.finds
	G.extra.erase("heavy")
	G.finds = {"lint": 40, "nickel": 30, "jerky": 9}
	if load_() != 0: bad.call("an old save starts out heavy")
	await g.go("pudding", "porch")
	G.finds["lint"] = 40 + room(g)
	_t = 1.0
	tick(g, 0.0)
	if on(): bad.call("%d is all right" % _now)
	G.finds["spoon"] = 1
	G.finds["tender"] = 30
	_t = 1.0
	tick(g, 0.0)
	if not on() or not Needs.has("heavy"): bad.call("%d isn't heavy" % _now)
	if Needs.legs(g, true) != 1.0: bad.call("the bike minds")
	G.finds["lint"] = 5 # he's made something of it
	if load_() != 1: bad.call("using them up left %d" % load_())
	G.finds["lint"] = 60
	await g.go("basement", "room")
	_t = 1.0
	tick(g, 0.0)
	if on() or load_() != 0 or int(G.finds["lint"]) != 60: bad.call("he went home, and he's still carrying it")
	G.finds = finds
	G.extra.erase("heavy")
	_now = 0

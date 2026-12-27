class_name Drawn
extends RefCounted
## What he's written on his maps of everywhere but town. A room only gets its name on the map once he's had a look in it.

const NEAR := 13.0 # in the open, or in one big hall
const DOOR := 2.5 # from outside a room
static var _t := 0.0


static func has(where: String, words: String) -> bool: return Extras.box("drawn").get(where, {}).has(words)


static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.5: return
	_t = 0.0
	look(g.place, g.norb.position)


## Everything he can see to write down from there.
static func look(p: Place, from: Vector3) -> void:
	if p.key in ["pudding", "bk_woods", "basement"]: return
	var here := Vector2(from.x, from.z)
	for n: Array in Atlas.notes(p.key):
		if has(p.key, n[2]): continue
		var at := Vector2(n[0], n[1])
		var in_ := p.rooms.filter(func(r: Dictionary) -> bool: return Rect2(r.rect).has_point(at))
		if Rect2(in_[0].rect).grow(DOOR).has_point(here) if not in_.is_empty() else here.distance_to(at) < NEAR:
			Extras.box("drawn").get_or_add(p.key, {})[n[2]] = 1


static func robot(g: Game) -> void:
	var need := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: his maps, " + what)
	Extras.box("drawn").clear()
	await g.go("ship", "exam")
	Extras.box("drawn").clear()
	need.call(Atlas.written("ship").is_empty() and not Atlas.notes("ship").is_empty(), "he's drawn what he hasn't seen")
	var p := g.place
	var said := {}
	for n: Array in Atlas.notes("ship"):
		var at := Vector3(n[0], 0, n[1])
		need.call(Atlas.address(p, at) == "", "%s, and he's never been" % n[2])
		look(p, at)
		said[Atlas.address(p, at)] = 1
	need.call(Atlas.written("ship").size() == Atlas.notes("ship").size(), "a room he's stood in isn't on it")
	need.call(said.size() == Atlas.notes("ship").size(), "two rooms have one name: %s" % [said.keys()])
	for n: Array in Atlas.notes("mall"): need.call(not has("mall", n[2]), "one place writes on another's")
	print("DRAWN ", said.keys())

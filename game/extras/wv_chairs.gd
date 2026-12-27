class_name WvChairs
extends RefCounted
## The first time he's near one of his lawn chairs (see stakeout.gd), he says what it's doing there. Once, and never over anything else.
## G.flags: so_told.

const SAYS := "That's MY lawn chair. I put one by everybody worth watching, back in 2009. I'd sit down, and I'd take notes."
static var _wait := 0.0


static func tick(g: Game, dt: float) -> void:
	_wait -= dt
	if _wait > 0.0: return
	_wait = 0.4
	if g.busy > 0 or g.norb == null or g.place == null or G.hero != "Norb" or not G.did("files") or not g.story.cases_open(): return
	if Cases.closed() < 1 and not g.robot: return # on his first day out there's enough to look at
	if G.did("so_told") or Stakeout.done() > 0 or not near(g): return
	G.flags["so_told"] = true
	g.bark(SAYS)


static func near(g: Game) -> bool:
	for q: Dictionary in Stakeout.LIST:
		if q.place != g.place.key or q.id == "norb" or not g.place.things.has("so_" + q.id): continue
		if Vector2(g.norb.position.x - q.chair[0], g.norb.position.z - q.chair[1]).length() < 2.6: return true
	return false


static func robot(g: Game) -> void:
	var q: Dictionary = Stakeout.LIST[0]
	await g.go("pudding", Vector3(q.chair[0] + 1.0, 0, q.chair[1]))
	if not g.place.things.has("so_" + q.id): push_error("ROBOT FAILED: no lawn chair in the diner")
	if not near(g): push_error("ROBOT FAILED: he's beside it, and he hasn't noticed")
	await g.go("pudding", Vector3(q.chair[0], 0, q.chair[1] + 9.0))
	if near(g): push_error("ROBOT FAILED: he talks about a chair he can't see")

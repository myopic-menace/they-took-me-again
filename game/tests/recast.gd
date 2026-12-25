extends Node
## When the story moves on a step, everybody in the place is sent off and put back (Story.people). Whoever was there has to be there again.
## An extra that only puts its people out along with its things forgets them the second time. godot --headless --fixed-fps 30 --path game res://tests/recast.tscn
var g: Game
var bad := {}


func _ready() -> void:
	g = load("res://main.tscn").instantiate()
	add_child(g)
	await get_tree().create_timer(1.0).timeout
	G.wipe()
	G.set_process(false)
	g.story.jump("after")
	G.flags["files"] = true
	G.flags["after_in"] = true
	G.chapter = 7 # every case is open
	var places := {}
	var most := 0
	for c: Dictionary in Cases.LIST:
		if not c.has("stops"): continue
		most = maxi(most, c.stops.size())
		for q: Variant in c.stops + [c]:
			if q is Dictionary and q.has("place"): places[q.place] = true
	print("RECAST ", places.keys(), " up to ", most, " stops")
	for k in range(-1, most + 1):
		for c: Dictionary in Cases.LIST:
			G.cases[c.id] = k if k < 0 else mini(k, c.stops.size()) if c.has("stops") else 0
		for m: String in _sides(): Extras.box("sides").get_or_add("at", {})[m] = [Sides.DONE, Sides.WAITING, Sides.ON][(k + 1) % 3]
		for p: String in places:
			if g.places.has(p) and g.places[p] != g.place: # it's kept from last time, with what was out then
				g.places[p].queue_free()
				g.places.erase(p)
			await g.go(p, g.get_place(p).spots.keys()[0], 45.0, true)
			_again(p, k)
	print("RECAST PASSED" if bad.is_empty() else "RECAST FAILED: %d" % bad.size())
	Game.leave(0 if bad.is_empty() else 1)


func _sides() -> Array:
	var l := []
	for f: GDScript in Extras.files():
		var side: Dictionary = f.get_script_constant_map().get("SIDE", {})
		if not side.is_empty(): l.append(side.id)
	return l


func _again(p: String, k: int) -> void:
	var was: Array = g.place.folk.keys()
	var back := {}
	for i in 15: # some only come by now and then
		g.story.people(G.place)
		for who: String in g.place.folk: back[who] = true
	for who: String in was:
		if back.has(who) or bad.has(who): continue
		bad[who] = true
		print("RECAST FAILED: %s was in %s with the cases at stop %d, and isn't put back" % [who, p, k])

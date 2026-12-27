extends Node
## Whether game/known.gd still agrees with the town, and with --write it's put right: godot --headless --path game res://tests/known.tscn -- [--write]
const FILE := "res://known.gd"
const FROM := ["res://cases.gd", "res://petty.gd", "res://extras/secrets.gd", "res://story.gd"]
const MOVES := ["sd_dog", "sd_dish", "@Josephine", "@One Peterson", "@The Other Peterson", "@Paperboy", "@Some Kid", "@Man With A Ladder", "@Woman Who's New Here", "@Piano Tuner", "@Bus Driver Off Duty", "@Real Estate Agent"] # not always in the same spot


## And everybody who's only out walking (lf_folk.gd).
static func moves(id: String) -> bool: return id in MOVES or PassersBy.NAMES.has(id.trim_prefix("@"))


func _ready() -> void:
	RealDays.now_ = "2026-03-03"
	G.path = "user://known.json"
	var g := Game.new()
	add_child(g)
	for i in 5: await get_tree().process_frame
	for c in g.ui.over.get_children(): c.queue_free()
	G.wipe()
	g.story.jump("after")
	for c: Dictionary in Cases.LIST: G.cases[c.id] = 0
	G.follow = ""
	Extras.box("sides")["at"] = {} # with every mission on, so that what they put out is there
	for f: GDScript in Sides._sorted(): if f.SIDE.id != "sd_him": Extras.box("sides").at[f.SIDE.id] = Sides.ON
	g.begin()
	for i in 30: await get_tree().process_frame
	await g.go("pudding", "busstop")
	for i in 30: await get_tree().process_frame
	var all := live(g.place)
	if "--write" in OS.get_cmdline_user_args():
		var ids := all.keys()
		ids.sort()
		var head := FileAccess.get_file_as_string(FILE).get_slice("const TOWN", 0)
		var far := away(g.place)
		var to := far.keys()
		to.sort()
		FileAccess.open(FILE, FileAccess.WRITE).store_string(head + "const TOWN := {\n" + "".join(ids.map(func(k: String) -> String: return "\t%s: %s,\n" % [JSON.stringify(k), JSON.stringify(all[k])])) + "}\n"
			+ "\n## Meters from his front door to everything a case sends him to. Pace goes by it, so that the first few each go a little farther.\nconst AWAY := {\n" + "".join(to.map(func(k: String) -> String: return "\t%s: %d,\n" % [JSON.stringify(k), far[k]])) + "}\n")
		print("KNOWN written: ", all.size())
	else:
		var bad := wrong(all) + astray(away(g.place))
		print("KNOWN PASSED" if bad.is_empty() else "KNOWN FAILED, run it with --write:\n" + "\n".join(bad))
	await below(g)
	Game.leave()


## What The Files say in the basement, with town not built: [case, hint, the word on its row, how to get there].
func below(g: Game) -> void:
	await g.go("basement", "stairs")
	g.places.erase("pudding")
	for id: String in Cases.LIST.map(func(c: Dictionary) -> String: return c.id) + Sides.listed():
		if Track.where(id) == "pudding": print("  ", id, " | ", Cases.next(id).get("hint", ""), " | ", Atlas.word(id), " | ", Atlas.whereabouts("", "pudding", id))


## Everything in town that the cases and missions ever send him to, and its address.
static func live(p: Place) -> Dictionary:
	var ids := {}
	for c: Dictionary in Cases.LIST:
		for q: Dictionary in c.get("stops", []) + [c]: ids[str(q.get("at", ""))] = true
	var word := RegEx.create_from_string("\"(@?[A-Za-z][A-Za-z0-9_ .']*)\"")
	for f: String in FROM: for m in word.search_all(FileAccess.get_file_as_string(f)): ids[m.get_string(1)] = true
	for f: String in DirAccess.get_files_at("res://extras"):
		if f.begins_with("sd_") and f.ends_with(".gd"): for m in word.search_all(FileAccess.get_file_as_string("res://extras/" + f)): ids[m.get_string(1)] = true
	for n: String in p.folk: if p.folk[n].has_meta("home"): ids["@" + n] = true
	var o := {}
	for id: String in ids:
		if not p.things.has(id) or moves(id): continue
		var at: Vector3 = p.things[id].at
		if id.begins_with("@"):
			var who: Person = p.folk.get(id.substr(1))
			if who == null: continue
			if who.has_meta("home"): at = who.get_meta("home")[0]
			at = beat(id.substr(1), at)
		var said := Atlas.address(p, at)
		if said != "": o[id] = said
	return o


static func wrong(all: Dictionary) -> Array:
	return all.keys().filter(func(k: String) -> bool: return Known.TOWN.get(k, "") != all[k]).map(func(k: String) -> String: return "%s: %s, and it's written down as %s" % [k, all[k], Known.TOWN.get(k, "nothing")])


## Somebody who walks up and down the same stretch is in the middle of it, wherever he happens to be just now.
static func beat(who: String, at: Vector3) -> Vector3:
	var goes: Array = Life.WHO.get(who, {}).get("goes", [])
	if goes.is_empty(): return at
	var sum := Vector2.ZERO
	for q: Array in goes: sum += Vector2(q[0], q[1])
	return Vector3(sum.x / goes.size(), 0, sum.y / goes.size())


## How far it is from the front door to each thing in town that a case goes to.
static func away(p: Place) -> Dictionary:
	var o := {}
	for c: Dictionary in Cases.LIST:
		for q: Dictionary in c.get("stops", []) + [c]:
			var id := str(q.get("at", "")).trim_prefix("pudding:")
			if not p.things.has(id) or q.get("place", "pudding") != "pudding" and not q.at.begins_with("pudding:"): continue
			var at: Vector3 = p.things[id].at
			var who: Person = p.folk.get(id.trim_prefix("@"))
			if who != null and who.has_meta("home"): at = who.get_meta("home")[0]
			at = beat(id.trim_prefix("@"), at)
			for t: Array in Clients.SPOTS: if "@" + str(t[2]) == id: at = t[3] # always walking, but that's where he waits
			o[id] = roundi(at.distance_to(p.spots["porch"]))
	return o


static func astray(far: Dictionary) -> Array: # people don't always stand on the very same spot
	return far.keys().filter(func(k: String) -> bool: return not moves(k) and absi(int(Known.AWAY.get(k, -99)) - far[k]) > 12).map(func(k: String) -> String: return "%s is %d meters away, and it's written down as %d" % [k, far[k], Known.AWAY.get(k, -99)])

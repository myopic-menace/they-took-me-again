extends Node
## Where the cases and the Tip Line send him, in the order a new game offers them, and how far that is from his house in metres.
## Read it when a case is added: the whole town's there to be used, and he should be sent farther as the chapters go by.
## Fails if a tip or a calendar page points at nothing, or if a save that's halfway through a case that moved loses its place.
## godot --headless --path game res://tests/travel.tscn
var g: Game
var town: Place
var home: Vector3

func at(q: Dictionary) -> String:
	var a: String = str(q.get("at", ""))
	if q.get("at", "") is Callable: return "(a function)"
	var p: String = q.get("place", "pudding")
	if ":" in a:
		p = a.get_slice(":", 0)
		a = a.get_slice(":", 1)
	if p != "pudding": return p
	var v: Variant = null
	if town.things.has(a): v = town.things[a].at
	elif town.spots.has(a): v = town.spots[a]
	elif a.begins_with("@") and town.folk.has(a.substr(1)): v = town.folk[a.substr(1)].position
	if v == null: return "?" + a
	return "%d (%d,%d)" % [roundi(Vector2(v.x - home.x, v.z - home.z).length()), roundi(v.x), roundi(v.z)]

func _ready() -> void:
	Controls.set_up()
	g = Game.new()
	add_child(g)
	for i in 5: await get_tree().process_frame
	G.wipe()
	Extras.box("pace")["new"] = false
	g.story.jump("after")
	G.flags["files"] = true
	G.flags["after_in"] = true
	G.chapter = 9
	await g.go("pudding", "square")
	for i in 20: await get_tree().process_frame
	town = g.place
	home = town.things["down"].at
	print("HOME ", home)
	var l: Array = Cases.LIST.duplicate()
	l.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return Pace.rank(a.id) < Pace.rank(b.id))
	for c: Dictionary in l:
		print("CASE %s ch%s%s | %s || %s" % [c.id, c.get("from", 1), " since " + c.since if c.has("since") else "", " | ".join(c.stops.map(func(s: Dictionary) -> String: return ("[mission %s] " % s.story if s.has("story") else "") + at(s))), at(c)])
	for s: Dictionary in g.story.steps:
		print("STEP %s ch%s %s | at %s | need %s" % [s.id, s.ch, s.get("place", ""), at(s), s.get("goals", [s.get("goal", "")])])
	var bad := 0
	for q: Array in Tips.LIST:
		var way: Array = [q[5], q[6]].map(func(k: Array) -> String: return at({"place": k[0], "at": k[1]}))
		print("TIP %s ch%d | %s" % [q[0], Tips.FAR.get(q[0], 2), " | ".join(way)])
		if way.any(func(w: String) -> bool: return w.begins_with("?")) or not Tips.BACK.has(q[0]):
			bad += 1
			print("FAIL: tip ", q[0])
	for q: Array in Daily.SPOTS:
		if q.size() > 2: print("CALENDAR ch%d | %s %s" % [q[2], q[1], at({"at": q[1]})])
		if q[0] == "pudding" and not town.things.has(q[1]):
			bad += 1
			print("FAIL: calendar ", q[1])
	for k: Array in [["mayor", 1, "cv_hall_fountain"], ["golden", 0, "sv_nw_hours"]]: # these moved out into town: an older save goes on from there
		G.cases[k[0]] = k[1]
		G.follow = k[0]
		if Cases.next(k[0]).at != k[2] or g.story.case_at(k[2]) != k[0]:
			bad += 1
			print("FAIL: %s isn't waiting at %s" % [k[0], k[2]])
	for ch in [2, 3, 4, 5]:
		G.chapter = ch
		if Tips.pool(g.story).any(func(q: Array) -> bool: return int(Tips.FAR.get(q[0], 0)) > ch):
			bad += 1
			print("FAIL: too far for chapter ", ch)
	for k: Array in [["loaf", 0, 0], ["mayor", 10, 16], ["bi_job", 24, 30]]: # and what the walk's worth
		var c := Cases.find(k[0])
		var n := Purse.fare(g, c.stops + [c])
		print("FARE %s $%d" % [k[0], n])
		if n < k[1] or n > k[2]:
			bad += 1
			print("FAIL: a silly fare")
	G.wipe() # a new game, just back from the ship for the first time, with three cases closed: small things turn up around town
	Extras.box("pace")["new"] = true
	g.story.jump("camera")
	for id: String in ["pie", "tenders", "loaf"]: G.cases[id] = -1
	G.flags["files"] = true
	Pace.look_round(g.story)
	if not Pace.open("sides"):
		bad += 1
		print("FAIL: nothing's going on around town yet")
	var up := Cases.LIST.filter(func(c: Dictionary) -> bool: return int(G.cases.get(c.id, 0)) == 0 and Cases.could(c.id) and Pace.sub("off").has(c.id)).map(func(c: Dictionary) -> String: return c.id)
	print("WAITING at the first abduction: ", up)
	print("TRAVEL %s" % ("DONE" if bad == 0 else "FAIL"))
	get_tree().quit(mini(bad, 1))

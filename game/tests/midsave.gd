extends Node
## Quitting in the middle of something: godot --headless --fixed-fps 30 --path game res://tests/midsave.tscn
## A scene may save halfway through, before he's been given what he gets for it. That mustn't reach the disk till it's over, or
## quitting there would lose it for good (G.save(), Game.midway()). And then it must.
var g: Game
var bad := 0
var pressing := false


func check(ok: bool, what: String) -> void:
	print("ok    " if ok else "WRONG ", what)
	if not ok: bad += 1


func secs(n: float) -> void:
	while n > 0.0: # however many frames that is
		await get_tree().process_frame
		n -= get_process_delta_time()


## Somebody who only wants to get on with it.
func _process(_dt: float) -> void:
	if not pressing or Engine.get_process_frames() % 6 > 0: return
	if is_instance_valid(g.game_on) and not g.game_on.ended: g.game_on.robot = true
	for down: bool in [true, false]:
		var e := InputEventJoypadButton.new()
		e.button_index = JOY_BUTTON_A if Engine.get_process_frames() % 12 > 0 or g.ui.over.get_child_count() == 0 or is_instance_valid(g.game_on) else JOY_BUTTON_B
		e.pressed = down
		Input.parse_input_event(e)


## What the save says, at a path like "extra/purse/cash".
func kept(at: String) -> Variant:
	var d: Variant = G.saved()
	for k: String in at.split("/"):
		if not d is Dictionary or not d.has(k): return null
		d = d[k]
	return d


## Does it, and looks at the file all the way through. "part" says whether it's half done in there.
func through(what: String, scene: Callable, part: Callable) -> void:
	var over := [false]
	var half := false
	var doing := func() -> void:
		await scene.call()
		over[0] = true
	doing.call()
	pressing = true
	var n := 0
	while not over[0] and n < 30 * 60:
		await get_tree().process_frame
		n += 1
		if n % 5 == 0 and part.call(): half = true
	pressing = false
	check(over[0], what + " ends")
	if not over[0]: print("busy %d, %s, paused %s, over %s, talk %s, place %s, step %s" % [g.busy, g.playing, get_tree().paused, g.ui.over.get_children().map(func(c: Node) -> String: return c.get_script().resource_path + " " + str(c.get("o")).left(200) if c.get_script() else ""), g.ui.talk.visible, g.place.key, G.step_id])
	check(not half, what + ": stopping halfway doesn't leave half of it")
	await secs(1.0)
	check(not G.due, what + ": and it's saved when it's over")


func _ready() -> void:
	RealDays.now_ = "2026-03-03" # whatever day it really is: a holiday changes the town
	g = load("res://main.tscn").instantiate()
	add_child(g)
	await secs(1.0)
	G.wipe()
	g.story.jump("after")
	for k: String in ["files", "after_in"]: G.flags[k] = true
	G.place = "pudding"
	G.step_id = "after"
	G.save(true)
	g._continue()
	pressing = true
	while not g.playing or g.story._busy_enter or g.busy > 0: await get_tree().process_frame
	pressing = false
	await g.go("pudding", "square")
	await secs(2.0)
	G.save(true)
	var s := g.story
	# five studs, and what they come to
	Sides.put("sd_lodge", Sides.ON)
	var sub := Sides.sub("sd_lodge")
	sub["book"] = true
	sub["st"] = {"0": 1, "1": 1, "2": 1, "3": 1}
	G.save(true)
	var file: GDScript = Sides.file("sd_lodge")
	var held := func() -> bool:
		var l := JSON.stringify(kept("extra"))
		return l.contains("\"4\":1") and not l.contains("\"line\":true")
	await through("the last stud", func() -> void: await file.use(s, "sd_st4"), held)
	check(sub.get("line", false), "and he's joined them up")
	sub.erase("line") # as it is in a save from 0.58.0 that was caught by it
	pressing = true
	await file.use(s, "sd_st2")
	pressing = false
	check(sub.get("line", false), "a save that lost it gets it back, at any stud")
	# a long one, start to finish, by somebody pressing buttons: every step's in the save when it's over, and not before
	G.hour = 11.0
	g.set_hour(11.0, true)
	Sides.put("sd_inch", Sides.WAITING)
	Sides.sub("sd_inch").clear()
	SdInch.people(g.place)
	G.save(true)
	for q: Array in [["at", "sd_in_strip", "strip", Vector3(33.7, 0, 62)], ["stick", "sd_in_marks", "marks", Vector3(15.8, 0, 32.1)], ["strip", "sd_in_strip", "stick", Vector3(33.7, 0, 62)], ["craig", "sd_in_hoops", "hoops", Vector3(-97.6, 0, 35.6)], ["arnie", "@Arnie", "ball", Vector3(-94.1, 0, -28)],
			["sort", "@" + SdInch.JAN, "field", g.place.spots.cv_field], ["gate", "sd_in_gate", "gate", Vector3(281, 0, 163)], ["fire", "@" + SdInch.GLAD, "fire station", g.place.spots.cv_fire], ["court", "@" + SdInch.DALE, "steps", g.place.spots.cv_court], ["horse", "sd_in_bench", "bench", Vector3(135, 0, 27.5)], ["done", "sd_in_marks", "marks again", Vector3(15.8, 0, 32.1)]]:
		Sides.nip(g, q[3])
		if G.hour > 17.0: g.set_hour(11.0, true)
		var in_it := func() -> bool:
			var raw: Variant = kept("extra/sides/at/sd_inch")
			var at := 0 if raw == null else int(raw)
			return at > Sides.WAITING if q[0] == "at" else at == Sides.DONE if q[0] == "done" else kept("extra/sides/sd_inch/" + q[0]) != null or kept("extra/sides/sd_inch/west/" + q[0]) != null
		await through("inches, the " + q[2], func() -> void: await s.use(q[1]), func() -> bool: return g.busy > 0 and in_it.call())
		check(in_it.call(), "and the save's got it")
	check(G.saved().extra.get("purse", {}).get("cash", 0) >= 25, "and what he got for it")
	# and the other long one
	for i in SdSample.ENOUGH: G.cases[Cases.LIST[i].id] = -1
	Sides.put("sd_sample", Sides.WAITING)
	Sides.sub("sd_sample").clear()
	g.set_hour(15.0, true)
	var shops := {"@Rory": g.place.spots.sh_vi_in, "@Cal": g.place.spots.et_mt_in}
	for q: Array in [["at", "sd_sa_notice", "notice", Vector3(154.2, 0, 90.4)], ["hall", "@Roberta", "clerk", Vector3(152, 0, 81.9)], ["lib", "@Ms. Quill", "library", Vector3(70.4, 0, 34)], ["vid", "@Rory", "video store", shops["@Rory"]], ["mot", "@Cal", "motel", shops["@Cal"]],
			["told", "@Census Man", "count", Vector3(95, 0, 122)], ["read", "@Census Man, at Golden Hours", "reading", g.place.spots.cv_old_in], ["done", "@Census Man, seeing somebody off", "bus", g.place.spots.cv_bus + Vector3(3, 0, 2.2)]]:
		Sides.nip(g, q[3])
		if G.hour > 18.0: g.set_hour(15.0, true)
		if q[0] != "at": SdSample._out(g.place)
		else: SdSample.people(g.place)
		var in_it := func() -> bool:
			var raw: Variant = kept("extra/sides/at/sd_sample")
			var at := 0 if raw == null else int(raw)
			return at > Sides.WAITING if q[0] == "at" else at == Sides.DONE if q[0] == "done" else kept("extra/sides/sd_sample/" + q[0]) != null or kept("extra/sides/sd_sample/seen/" + q[0]) != null
		await through("the example, the " + q[2], func() -> void: await s.use(q[1]), func() -> bool: return g.busy > 0 and in_it.call())
		check(in_it.call(), "and the save's got it")
	# the log at Number 7
	G.save(true)
	await through("the log", func() -> void: await Homes._finale(s), func() -> bool: return kept("extra/homes/done_sev") != null and "watchfedora" not in G.saved().owned)
	check("watchfedora" in G.saved().owned, "and the hat's in the save")
	# a save asked for by somebody who's got nothing to do with a scene, just before one starts
	G.points = 41
	G.save(true)
	G.points = 42
	G.save()
	g.lock()
	await secs(3.0)
	check(int(G.saved().points) == 41 and G.due, "it waits for as long as he's held")
	g.loose()
	await secs(1.0)
	check(int(G.saved().points) == 42 and not G.due, "and is written when he's let go")
	G.points = 43
	G.save()
	g.title()
	check(int(G.saved().points) == 43, "going to the title writes it")
	G.due = true
	G.wipe()
	check(not G.due, "a new game doesn't write the old one's")
	# the days in town
	G.extra = {}
	G.hour = 8.0
	var d := TownDays.day()
	for i in 3:
		Hours._midnight()
		G.hour = 8.0
	check(TownDays.day() == d + 3, "three nights slept at home are three days in town")
	check(TownDays.day() == d + 3, "and only once")
	await chapters()
	await about_town()
	print("MIDSAVE PASSED" if bad == 0 else "MIDSAVE FAILED: %d" % bad)
	Game.leave(1 if bad else 0)


## Out of town and back again, while something's going on in it. The town's kept as it was, so whatever belongs to a moment has to go.
func about_town() -> void:
	G.wipe()
	g.story.jump("after")
	for k: String in ["files", "after_in"]: G.flags[k] = true
	G.place = "pudding"
	G.step_id = "after"
	G.save(true)
	g._continue()
	pressing = true
	while not g.playing or g.story._busy_enter or g.busy > 0: await get_tree().process_frame
	pressing = false
	await g.go("pudding", "square")
	var town := g.place
	g.norb.position = town.nearest_free(Vector3(150, 0, TownParade.road() - 1.0))
	for i in 40: # till there's room for one
		if not TownParade._on.is_empty(): break
		TownParade._start(g)
		await secs(0.5)
	check(not TownParade._on.is_empty(), "a parade")
	var folk: Array = TownParade._on.get("folk", [])
	var all := func() -> int: return town.get_child_count() + town._still.get_child_count()
	await g.go("basement", "room")
	await secs(1.0)
	check(folk.all(func(q: Variant) -> bool: return not is_instance_valid(q)) and TownParade._on.is_empty(), "it's gone when he's been out of town")
	await g.go("pudding", "square")
	await secs(1.0)
	await g.go("east", "bus")
	await g.go("pudding", "square")
	await secs(1.0)
	var had: int = all.call()
	for i in 3:
		await g.go("east", "bus")
		await secs(0.5)
		await g.go("pudding", "square")
		await secs(1.0)
	check(all.call() < had + 12, "the parks aren't put out again on top of themselves: %d things, and it was %d" % [all.call(), had])
	# a night job he only looks in on isn't a day gone by
	g.set_hour(14.0, true)
	await secs(3.0)
	var days := func() -> Array: return [Eats.day(), int(Services.box().get("day", 0)), TownDays.day()]
	var before: Array = days.call()
	pressing = true
	await Nights.go_to(g.story, "lib")
	pressing = false # or he clocks in
	await secs(3.0)
	pressing = true
	await Nights._leave(g.story)
	pressing = false
	await secs(3.0)
	check(G.hour > 13.9 and G.hour < 14.5 and days.call() == before, "looking in on a night job takes no time in town: %s, and it was %s, at %.1f in %s" % [days.call(), before, G.hour, g.place.key])
	# what there is to do in the yard turns up while he's in town
	g.norb.position = g.place.nearest_free(Vector3(100, 0, 68))
	for q: Array in [[3.05, false], [3.5, true], [4.05, false], [4.3, true]]:
		Seasons.box()["t"] = fposmod(q[0] - Seasons.START, 4.0) / 4.0 * Seasons.YEAR
		await secs(1.5)
		check(g.place.things.has("sn_yard") == q[1], "%s in the yard at %.2f" % ["something" if q[1] else "nothing", q[0]])
	# two jobs that both have something to say at doors
	Sides.put("sd_dish", Sides.ON)
	Sides.put("sd_hydrants", Sides.ON)
	for f: String in ["sd_dish", "sd_hydrants"]:
		G.follow = f
		var order := Sides.at_doors()
		check(order[0].SIDE.id == f, "%s has the first word at a door when he's following it" % f)
	G.follow = ""
	check(Sides.at_doors()[0].SIDE.id == "sd_hydrants", "and otherwise it's whoever wants that door")


## Quitting while a chapter opens: what comes with a new one is still to come when he carries on, and only once.
func chapters() -> void:
	g.title()
	G.wipe()
	g.story.jump("pants")
	G.step_id = g.story.steps[G.step].id
	Pace.box()["paid"] = g.story.chapter() - 1 # the chapter before this one
	G.points = 10
	G.save(true)
	for n in 3: # once and shut in the middle, then to the end, and then again
		g._continue()
		if n == 0:
			while not g.playing or g.busy == 0: await get_tree().process_frame
			await secs(1.0)
			check(g.story._busy_enter and int(G.saved().points) == 10, "a chapter's opening")
			g.title()
			await secs(0.5)
			continue
		pressing = true
		while not g.playing or g.story._busy_enter or g.busy > 0: await get_tree().process_frame
		pressing = false
		await secs(1.0)
		check(G.points == 12 and int(G.saved().points) == 12, "it's 2 points, %s" % ["though he quit in the middle", "and only once"][n - 1])
		g.title()
		await secs(0.5)
	# a save from before it was kept has had them
	G.restore()
	Pace.box().erase("paid")
	G.save(true)
	g._continue()
	pressing = true
	while not g.playing or g.story._busy_enter or g.busy > 0: await get_tree().process_frame
	pressing = false
	check(G.points == 12, "an older save isn't paid again")
	g.title()
	await secs(0.5)

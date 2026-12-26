extends Node
## Presses things at the worst moments: while a scene's ending, while it's going dark, in a locker, on the way out to the title.
## godot --headless --fixed-fps 60 --path game res://tests/midst.tscn

const ALL := ["g_use", "g_bag", "g_board", "g_photo", "g_map", "g_pause"]
var g: Game
var bad := 0


func check(ok: bool, what: String) -> void:
	print(("ok    " if ok else "WRONG ") + what)
	if not ok: bad += 1


func frames(n: int) -> void:
	for i in n: await get_tree().process_frame


func press(a: String) -> void:
	for down: bool in [true, false]:
		var e := InputEventAction.new()
		e.action = a
		e.pressed = down
		Input.parse_input_event(e)
		await frames(1)


func read_on() -> void:
	for i in 2400:
		if g.playing and not g.tied() and not g.story._busy_enter and not g.ui.talk.visible: return
		if g.ui.talk.visible: await press("g_use")
		else: await frames(1)


func jump(id: String) -> void:
	G.wipe()
	g.story.jump(id)
	g.begin()
	await frames(10)
	await read_on()


func beside(id: String) -> void:
	g.norb.position = g.place.nearest_free(g.place.things[id].at + Vector3(0, 0, 0.9))
	g.norb.face_to(g.place.things[id].at)
	await frames(3)


func pages() -> int: return g.ui.over.get_child_count()


func _ready() -> void:
	process_mode = PROCESS_MODE_ALWAYS
	Controls.reset()
	Settings.moved_in = true
	g = load("res://main.tscn").instantiate()
	g.process_mode = PROCESS_MODE_PAUSABLE
	add_child(g)
	await frames(60)
	for m in g.ui.over.get_children(): m.queue_free()
	await ending()
	await dark()
	await fades()
	await seen()
	await hidden()
	await away()
	await news()
	await held()
	await left()
	await cards()
	await sidetracked()
	await skips()
	await legs()
	print("MIDST PASSED" if bad == 0 else "MIDST FAILED: %d" % bad)
	Game.leave(0 if bad == 0 else 1)


## Kiran's said his piece, and it's fading out. Everything he could press, and somebody else to talk to.
func ending() -> void:
	await jump("camera")
	await beside("@Kiran")
	g.use("@Kiran")
	for i in 3000:
		if g.busy == 0 and g.ui.fading > 0.9: break
		if g.ui.talk.visible: await press("g_use")
		else: await frames(1)
	check(g.busy == 0 and g.ui.fading > 0.9 and g.ui.black.color.a < 0.9, "it's getting dark, and nothing's holding him")
	var over := 0
	for a: String in ALL.slice(0, 5):
		await press(a)
		over += pages()
	check(over == 0, "nothing opens while it's getting dark")
	g.pause()
	var rows: Array = g.ui.over.get_child(-1).rows.map(func(q: Array) -> String: return str(q[0]))
	check("Title screen" not in rows, "he can stop there, but it's no place to leave from")
	g.ui.over.get_child(-1).rows[0][1].call()
	await read_on()
	await frames(40)
	check(G.step_id == "job" and g.ui.black.color.a < 0.6, "and the next thing begins as if nobody had pressed anything")


## A door, and then another one straight away.
func dark() -> void:
	await jump("sheriff")
	var ways := g.place.things.keys().filter(func(k: String) -> bool: return k in ["down", "farmsign"])
	check("down" in ways, "there's a door")
	g.ui.fade(1.0, 0.5)
	await frames(3)
	check(g.tied(), "he waits while it goes dark")
	g.use("down")
	await frames(50)
	check(G.place == "pudding", "and no door opens")
	g.ui.fade(0.0, 0.3)
	await frames(2)
	check(not g.tied(), "but he can walk as soon as it's getting light")


func fades() -> void:
	g.ui.fade(1.0, 0.8)
	await frames(6)
	g.ui.fade(0.0, 0.2)
	await frames(70)
	check(g.ui.black.color.a == 0.0, "the last one asked for says how dark it is, not the last one to finish")


## He's got what he came for, and he's on his way out of there, right in front of a guard.
func seen() -> void:
	await jump("sneak1")
	check(not g.guards.is_empty(), "there's somebody to be caught by")
	var q: Dictionary = g.guards[0]
	q.wait = 99.0
	g.norb.position = q.p.position + Vector3(sin(q.p.rotation.y), 0, cos(q.p.rotation.y)) * 1.2
	g.story.parting = true
	await frames(120)
	check(q.saw == 0.0 and g.busy == 0, "nobody's caught once it's over")
	g.story.parting = false
	for i in 240:
		if g.busy > 0: break
		await frames(1)
	check(g.busy > 0, "and anybody is before that")
	await read_on()


func hidden() -> void:
	await jump("sneak1")
	var id: String = g.place.things.keys().filter(func(k: String) -> bool: return k.begins_with("hide"))[0]
	g.use(id)
	check(g.locker == id and not g.norb.visible, "he's in the locker")
	G.items.append("camera")
	await g.photo()
	check(not g.norb.visible, "he takes a picture through the slats, and he's still in there")
	await press("g_use")
	check(g.locker == "" and g.norb.visible, "and comes out when he likes")


## Out to the title, with something still to come.
func away() -> void:
	await jump("sheriff")
	var said := [false]
	(func() -> void:
		await g.wait(0.5)
		said[0] = true).call()
	g.title()
	await frames(60)
	check(not said[0], "what was about to happen stays in the game he left")
	for m in g.ui.over.get_children(): m.queue_free()
	await frames(2)


## The town has news, but not now.
func news() -> void:
	await jump("bowl")
	G.flags["files"] = true
	check(Pace.hush(g.story), "no news in the middle of the big evening")
	G.extra["pace"] = {"wait": [["News", "Small print", "ffffff"]], "told": {}, "on": {}, "off": {}}
	for i in 60: Pace.tick(g, 1.0)
	check(Pace.box().wait.size() == 1, "it waits its turn")
	await jump("sheriff")
	Pace.card(true)
	check(not Pace.hush(g.story), "and there's no waiting for a card he saw last time")
	Pace.card(false)
	check(Pace.hush(g.story), "a new chapter has a while to itself")
	G.seconds += Pace.CARD + 1.0
	check(not Pace.hush(g.story), "and then the town goes on")
	for who: String in Life.PASSING: check(Life.PASSING[who].size() >= 6, "%s has enough to say" % who)


## A scene that pointed the picture somewhere, and forgot to point it back.
func left() -> void:
	await jump("mild")
	await read_on()
	check(g.norb.look.has("stalks"), "he's a local, from the top of the hat up")
	g.cam(g.norb.position + Vector3(2, 0, 0), 9.0)
	await frames(90)
	check(g.stage.watch != null, "it stays where it is while he's near")
	g.cam(g.norb.position + Vector3(14, 0, 0), 9.0)
	await frames(90)
	check(g.stage.watch == null, "and goes along with him once he's left")


## A scene that never lets go of him, in a street where somebody's always walking by.
func held() -> void:
	await jump("after")
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.0)
	await read_on()
	for c: Dictionary in g.life.crew: g.place.drop(c.p.who)
	g.life.crew.clear()
	var them := g.place.person("Dot", g.norb.position.x + 4.0, g.norb.position.z + 1.0)
	var strolls := func() -> void:
		if is_instance_valid(them): them.speed = 1.4
	get_tree().process_frame.connect(strolls)
	await frames(60)
	g.lock()
	var t := 0
	while g.busy > 0 and t < 60 * 50: # 15 seconds, or 40 if somebody else is on the move
		await frames(1)
		t += 1
	check(g.busy == 0, "somebody forgot to let go of him, and he's free after %.0f s, with a passer-by about" % (t / 60.0))
	await frames(300)
	g.story.now = g.story.now.duplicate()
	g.story.now["on"] = {"@Dot": func() -> void: g.lock()}
	g.story.use("@Dot")
	t = 0
	while (g.busy > 0 or t < 5) and t < 60 * 50:
		await frames(1)
		t += 1
	check(g.busy == 0 and t < 60 * 8, "and after using something, %.0f s" % (t / 60.0))
	get_tree().process_frame.disconnect(strolls)
	g.place.drop("Dot")


## A card on black isn't somebody who forgot the lights, and neither is one step turning into the next.
func cards() -> void:
	await g.ui.fade(1.0, 0.0)
	g.ui.title("", "AN HOUR LATER", 1.5)
	await frames(100)
	check(g.busy == 0 and g.ui.black.color.a == 1.0, "it stays dark behind a card")
	await frames(90)
	g.story.parting = true
	await frames(120)
	check(g.ui.black.color.a == 1.0, "and from one step to the next")
	g.story.parting = false
	await frames(120)
	check(g.ui.black.color.a == 0.0, "but not for good")


## Off on a mission in the middle of something, and back.
func sidetracked() -> void:
	await jump("photos")
	var s := g.story
	s.go_aside("gt_crumbs")
	await frames(30)
	await read_on()
	check(G.step_id == "gt_crumbs", "he's off on a mission")
	s.come_back()
	G.step += 1
	s._enter()
	await frames(30)
	await read_on()
	check(G.step_id == "photos" and str(s.now.get("sub", "")) != "", "and what he was in the middle of still says how it's done")


## Norb can do a job by himself, but not for three stars.
func skips() -> void:
	var m := SdEcho.Late.new({})
	var over := []
	var plays := func() -> void: over.append(await g.play(m))
	plays.call()
	await frames(60)
	g.skip(m)
	for i in 3000:
		if not over.is_empty(): break
		if i % 9 == 0: await press("g_use") # he's still pressing
		await frames(1)
	check(not over.is_empty(), "a small game he skipped ends, whatever he presses")
	check(g.skipped and g.fair(3) == 1 and g.fair(0) == 0, "a job he skipped pays the least there is")
	var out := {"pay": 9, "good": 5, "clean": 5}
	g.fair_pay(out, 5)
	check(out == {"pay": 2, "good": 4, "clean": 4}, "and so does a shift")
	g.skipped = false
	check(g.fair(3) == 3, "and one he did himself pays in full")


## A scene that walks him somewhere moves his legs as well, and they stop when he does.
func legs() -> void:
	await jump("after")
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.0)
	await read_on()
	var was := g.norb._step
	g.lock()
	g.walk(g.norb, g.place.nearest_free(g.norb.position + Vector3(0, 0, 3.0)))
	await frames(40)
	check(g.norb.speed > 0.5 and g.norb._step > was + 1.0, "he walks through a scene, and doesn't slide")
	await frames(200)
	g.norb.speed = 2.0
	await frames(4)
	check(g.norb.speed == 0.0, "and stands still once he's there")
	g.loose()

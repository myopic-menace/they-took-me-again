extends Node
## Pictures of the calendar, the form, and his own ways, in the whole game.
## xvfb-run -a godot --path game res://tests/again.tscn -- --window --out=/tmp/again
var g: Game
var out := "/tmp/again"


func _ready() -> void:
	Controls.set_up()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	DirAccess.make_dir_recursive_absolute(out)
	G.path = "user://pictures.json"
	g = Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 5: await get_tree().process_frame
	for c in g.ui.over.get_children(): c.queue_free()
	if "--endless" in OS.get_cmdline_user_args():
		await _endless()
		Game.leave()
		return
	if "--pages" in OS.get_cmdline_user_args():
		await _pages()
		Game.leave()
		return
	if "--track" in OS.get_cmdline_user_args():
		await _track()
		Game.leave()
		return
	if "--buttons" in OS.get_cmdline_user_args():
		await _buttons()
		Game.leave()
		return
	if "--full" in OS.get_cmdline_user_args():
		await _full()
		Game.leave()
		return
	if "--town" in OS.get_cmdline_user_args():
		await _town()
		Game.leave()
		return
	if "--sandbox" in OS.get_cmdline_user_args():
		await _sandbox()
		Game.leave()
		return
	if "--plus" in OS.get_cmdline_user_args():
		await _plus()
		Game.leave()
		return
	G.wipe()
	g.story.jump("after")
	G.traits = ["magpie", "breather", "hathair"]
	G.looks["job"] = "Gifted Child (retired)"
	G.flags["after_in"] = true
	G.flags["files"] = true
	G.place = "basement"
	g.begin()
	await get_tree().create_timer(1.5).timeout
	g.norb.position = Vector3(4.7, 0, 2.4)
	g.norb.turn(0, true)
	await _snap("basement", 1.0)
	Daily.today_ = "2026-12-24"
	G.daily = Daily.deal("2026-12-24", ["pudding"])
	G.cases["daily"] = 0
	await _page(Daily.Page.new({"look": true}), "page")
	G.cases["daily"] = 3
	var m := Daily.Page.new({})
	await _page(m, "final", func() -> void: m._pick(0); m._pick(1); m.at_ = 2)
	var f := Traits.Form.new()
	await _page(f, "form", func() -> void: f._pick(); f.at_ = 3)
	G.cases["pie"] = -1
	G.looked["way_pie"] = "breather"
	var c := Cases.Files.new()
	await _page(c, "files", func() -> void: c.at_ = c.ids().find("pie"))
	await g.go("pudding", "diner", 45.0)
	g.ui.fade(0.0, 0.0)
	g.lock()
	g.ui.say("Wanda", "Well? Who's been eating my pie?")
	g.ui.ask(Ways.options(Cases.find("pie")))
	await _snap("ask", 0.6)
	g.ui.hush()
	g.loose()
	g.settings()
	await _snap("settings", 0.3)
	Game.leave()


func _page(m: Mini, name_: String, then := Callable()) -> void:
	g.ui.over.add_child(m)
	await get_tree().process_frame
	await get_tree().process_frame
	if then.is_valid(): then.call()
	await _snap(name_, 0.2)
	m.queue_free()
	await get_tree().process_frame


func _snap(name_: String, secs: float) -> void:
	await get_tree().create_timer(secs).timeout
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, name_])


## The Long Sit: a busy evening, the kitchen at night, a page of three things, and how it ends.
func _endless() -> void:
	Settings.endless = 5
	Settings.sits = {"open": 4}
	Endless._open(g)
	await _snap("sit_open", 0.4)
	g.ui.over.get_child(-1).rows[0][1].call()
	g.ui.over.get_child(-1).at_ = 1
	await _snap("sit_rules", 0.4)
	for c in g.ui.over.get_children(): c.queue_free()
	G.wipe()
	g._hover(Vector3.INF)
	g.robot = true
	g.begin()
	await get_tree().create_timer(1.0).timeout
	g.robot = false
	var e := Endless._on
	e.d.merge({"day": 6, "h": 20.0, "food": 0.6, "fizz": 0.18, "web": 0.5, "conv": 0.45, "piles": 2, "points": 9, "perks": {"dryer": 1, "straw": 1}, "plan": []}, true)
	e._cast()
	await _snap("sit_quiet", 6.0)
	e.d.card = 1
	e._decide("raccoon")
	await get_tree().create_timer(3.5).timeout
	g.ui.advanced.emit()
	await _snap("sit_choice", 1.0)
	g.ui._pick(0)
	await get_tree().create_timer(3.0).timeout
	g.ui.advanced.emit()
	await _snap("sit_so", 1.0)
	e._arrive("Brad")
	e._arrive("Sheriff Buckley")
	for v in e.here: v.t = 0.1
	await get_tree().create_timer(4.0).timeout
	Input.action_press("g_lecture")
	await _snap("sit_people", 1.0)
	Input.action_release("g_lecture")
	for v in e.here: v.t = 0.0
	for who: String in g.place.folk.keys(): g.place.drop(who)
	e.here.clear()
	e.d.conv = 0.1
	e.d.h = 23.0
	e._up()
	await get_tree().create_timer(2.0).timeout
	g.norb.position = g.place.nearest_free(Vector3(15.9, 0, 29.6))
	g.guards[0].p.position = Vector3(10.0, 0, 32.0)
	e._take("fridge")
	await _snap("sit_kitchen", 0.8)
	var m := Endless.Pick.new({"from": ["fridge", "biscuits", "goodside"], "day": 6, "e": e})
	await _page(m, "sit_pick")
	g.guards.clear()
	e.act = {}
	e.d.conv = 1.0
	await _snap("sit_end", 9.0)


## The title once he's finished, what it asks, and a case he thinks he knows.
func _plus() -> void:
	G.path = G.PATH
	G.wipe()
	g.story.jump("after")
	G.flags["after_in"] = true
	G.seconds = 5000.0
	G.save()
	g.title()
	g._title.at_ = g._title.rows.size() - 3
	await _snap("plus_title", 1.5)
	Plus._ask(g)
	await _snap("plus_ask", 0.3)
	for c in g.ui.over.get_children(): c.queue_free()
	Otherwise.pick(g, func(_k: String) -> void: pass)
	await _snap("plus_pick", 0.3)
	for c in g.ui.over.get_children(): c.queue_free()
	Plus.begin(G.saved())
	G.extra.plus.said["_first"] = 1
	G.flags["files"] = true
	g._hover(Vector3.INF)
	g.playing = true
	g.story.jump("after")
	await g.go("pudding", "diner", 45.0)
	g.ui.fade(0.0, 0.0)
	for k: String in ["hats", "goose"]:
		G.extra.plus["way"] = k
		await g.go("pudding", "square", 45.0)
		g.ui.fade(0.0, 0.0)
		for i in 60:
			g.norb.position.x -= 0.05
			await get_tree().process_frame
		await _snap("plus_" + k, 1.0)
	G.extra.plus["way"] = ""
	await g.go("pudding", "diner", 45.0)
	g.ui.fade(0.0, 0.0)
	g.story._case("pie")
	await get_tree().create_timer(2.5).timeout
	g.ui.advanced.emit()
	await _snap("plus_recall", 1.0)


## What he's tracking, in the corner and in The Files: the main story, a case, and one that has to wait.
func _track() -> void:
	Controls.pad = true
	G.wipe()
	g.story.jump("sheriff")
	G.flags["files"] = true
	G.cases["pie"] = -1
	g.begin()
	await get_tree().create_timer(1.5).timeout
	Controls.pad = true
	await _snap("tr_story", 1.5)
	await _page(Cases.Files.new(), "tr_files_story")
	var k: String = Cases.LIST.filter(func(c: Dictionary) -> bool: return Cases.is_open(c.id) and not Cases.next(c.id).is_empty())[0].id
	Track.pick(k)
	await _snap("tr_case", 1.0)
	await _page(Cases.Files.new(), "tr_files_case")
	var m := Atlas.new()
	await _page(m, "tr_map")
	Track.pick(Track.STORY)
	g.story.go_aside(str(g.story.steps.filter(func(q: Dictionary) -> bool: return str(q.id).begins_with("fj_") and q.has("goal"))[0].id))
	for i in 40: # through whatever's said first
		await get_tree().create_timer(0.3).timeout
		if g.ui.talk.visible: g.ui.advanced.emit()
	await _snap("tr_mission", 1.0)
	await _page(Cases.Files.new(), "tr_files_mission")
	g.settings()
	await _snap("tr_settings", 0.4)


## What's left to find, and merit badges on a page of The Files.
func _pages() -> void:
	G.wipe()
	g.story.jump("after")
	G.flags["after_in"] = true
	G.flags["files"] = true
	G.place = "basement"
	g.begin()
	await get_tree().create_timer(1.5).timeout
	var n := 0
	for c: Dictionary in Cases.LIST:
		n += 1
		if n % 3 != 0 or Cases.mission(c.id) != "": G.cases[c.id] = -1
	for i in 9: G.looked["medal_" + Medals.LIST.keys()[i]] = 1
	G.owned.append_array(["sleuthfedora", "bg_ranger"])
	G.finds = {"wingnut": 2, "nickel": 5, "key": 1}
	for k in 12: G.looked["odd_" + Life.ODD[k][0]] = 1
	Badges.sub("had")["fj"] = {"games": true, "guards": true}
	Badges.sub("won")["fj"] = {"hands": true, "walked": true, "quick": true}
	Badges.sub("best")["fj"] = 312.4
	for c: Dictionary in Cases.LIST:
		if Cases.mission(c.id).begins_with("fj_"): G.follow = c.id
	var l := Left.Page.new()
	g.play(l)
	await _snap("left", 0.6)
	l.list = Left.all() # as it is once he's found some of everything
	for q: Array in l.list: q[1] = maxi(q[1], ceili(q[2] * 0.4))
	l.more = 0
	await _snap("left_all", 0.3)
	l.at_ = l.list.size() - 1
	await _snap("left_last", 0.3)
	l.end()
	await get_tree().create_timer(0.2).timeout
	var f := Cases.Files.new()
	g.play(f)
	await _snap("badges_files", 0.6)
	f.scroll = 400.0
	await _snap("badges_files2", 0.4)
	f.end()
	await get_tree().create_timer(0.2).timeout
	g.dress("pick", "bg_ranger")
	await _snap("badges_hat", 1.0)
	# front pages of a second time around, and an old day from the pile
	Plus.begin({"owned": [], "choices": {}, "extra": {}})
	G.flags["files"] = true
	for id: String in ["contest", "star", "chain", "spook"]:
		for k: String in Plus.MIXED: G.cases[k] = -1
		var q := Post.Page.new()
		g.play(q)
		for i in q.all.size():
			if q.all[i][0] == id: q.at_ = i
		await _snap("post_" + id, 0.6)
		q.end()
		await get_tree().create_timer(0.2).timeout


## Every page that fills up as he goes, as full as it gets.
func _full() -> void:
	G.wipe()
	g.story.jump("after")
	for k: String in ["after_in", "files"]: G.flags[k] = true
	G.place = "basement"
	g.begin()
	await get_tree().create_timer(1.5).timeout
	for c: Dictionary in Cases.LIST: G.cases[c.id] = -1
	for k: String in Medals.LIST: G.looked["medal_" + k] = 1
	for h: Array in Loot.HATS: G.owned.append(h[0])
	for r: Array in Chores.REWARDS: G.owned.append(r[0])
	for k: String in Loot.FINDS: G.finds[k] = 12
	G.points = 1234
	for w in 7:
		var p := Loot.Pockets.new()
		await _page(p, "full_pockets%d" % w, func() -> void: p.turn(w))
	await _page(Chores.Page.new(), "full_chart")
	await _page(Cases.Files.new(), "full_files")
	await _page(Post.Page.new(), "full_post")
	await _page(Dossier.Page.new(), "full_dossier")
	var b := Mini.Board.new({})
	G.clues = G.CLUES.keys()
	for q: Array in G.THOUGHTS: G.thoughts.append(q[2])
	await _page(b, "full_board")
	g.pause()
	await _snap("full_pause", 0.4)
	get_tree().paused = false


## Another town: the notebook, the chart's prices, and somebody with something to hide.
func _town() -> void:
	G.wipe()
	g.story.jump("after")
	G.flags["after_in"] = true
	G.flags["files"] = true
	G.place = "pudding"
	g.begin()
	await get_tree().create_timer(1.5).timeout
	NewTown.begin(4321)
	Secrets.start()
	var b := Secrets.box()
	b.got = {"Kiran": [Secrets.find(b.who.Kiran)[2][0], Secrets.find(b.who.Kiran)[2][1]], "Mom": [Secrets.find(b.who.Mom)[2][2]], "Dot": Secrets.find(b.who.Dot)[2].duplicate()}
	b.out = {"Wanda": "kept"}
	var m := Secrets.Book.new({})
	await _page(m, "book", func() -> void: m.at_ = 4)
	await _page(Secrets.Book.new({"tell": "Mom"}), "tell")
	await _page(Chores.Page.new({"shop": true}), "chart")
	G.follow = "hiding"
	var c := Cases.Files.new()
	await _page(c, "filed", func() -> void: c.at_ = c.ids().find("hiding"))
	g.dress("pick", "sc_vault")
	await g.go("pudding", "kiran", 45.0)
	g.ui.fade(0.0, 0.0)
	await _snap("vault", 1.2)


## The sandbox: making a town, a day in it, and the paper.
func _sandbox() -> void:
	Sandbox._open(g)
	await _snap("sb_make", 0.6)
	for c in g.ui.over.get_children(): c.queue_free()
	g.story.tell("sandbox")
	G.wipe()
	Sandbox.begin({"strange": 3, "nosy": 3, "unlucky": 2, "long": 1, "plans": true, "town": 77})
	g.begin()
	await get_tree().create_timer(4.5).timeout
	await _snap("sb_first", 0.3)
	g.busy = 0
	g.ui.hush()
	Sandbox._morning(g)
	await _snap("sb_room", 0.6)
	var s := g.story
	await g.go("pudding", "square", 45.0)
	g.ui.fade(0.0, 0.0)
	await _snap("sb_town", 0.8)
	for i in Odd.LIST.size():
		if "--odd" not in OS.get_cmdline_user_args() and i > 2: break
		Odd.clear(g.place)
		Sandbox.box()["odd"] = [[Odd.LIST[i][0], i]]
		s.people("pudding")
		var at: Vector3 = g.place.things.sb_odd0.at
		print("ODD ", i, " ", at)
		g.norb.position = g.place.nearest_free(at + Vector3(1.6, 0, 1.4))
		g.stage.focus = g.norb.position
		await _snap("odd_%02d_%s" % [i, Odd.LIST[i][0]], 0.5)
	g.set_hour(23.0, true)
	await _snap("sb_night", 0.6)
	Sandbox.box()["stay"] = [["bath", 72.0, 39.8], ["gnomes", 56.0, 37.0]]
	Sandbox.box()["odd"] = []
	Odd.clear(g.place)
	g.set_hour(16.0, true)
	s.people("pudding")
	g.norb.position = g.place.nearest_free(Vector3(58, 0, 38.5))
	g.stage.focus = g.norb.position
	await _snap("sb_stay", 0.6)
	Sandbox.box()["pages"] = [[1, "MAN STAYS IN"], [2, "HAT SEEN IN DRAWER"], [3, "SIX CHAIRS, AND A BETTER CHAIR TO REMAIN"]]
	await _page(Sandbox.Papers.new(), "sb_papers")
	Sandbox.box()["week"] = {}
	Sandbox.box()["good"] = 5
	for k: String in ["n_drawers", "n_odd", "n_caught"]: Sandbox.box()[k] = 14 if k == "n_drawers" else 1
	Astir.nudge("Wanda", 2)
	Astir.nudge(Astir.FOLK[3], -2)
	await _page(Sandbox.Week.new({}), "sb_week")
	Sandbox.news(6, "HAT SEEN IN DRAWER", "Wanda has bought a padlock.", "A man in a hat was found going through the furniture at Wanda's on Tuesday. He said he was tidying. Nothing is missing, except one thing, and it has been described as \"not much of a loss\".")
	Sandbox.news(8, "SLAB ARRIVES, SAYS NOTHING, LEAVES", "\"Touch it,\" says man in hat", "A tall black slab turned up on Tuesday. A man in a hat was seen to touch it. By the time this newspaper arrived there was nothing there but Wanda, who had seen the whole thing and had views.")
	Sandbox._write()
	await _page(Sandbox.Front.new({"page": Sandbox.box().news, "day": 1, "want": Sandbox.box().want}), "sb_paper")
	Behind.box().signs = [0, 2, 3]
	await _page(Behind.Who.new({}), "sb_who")
	Sandbox._dials(g)
	await _snap("sb_dials", 0.4)


## The pictures of buttons: under his feet, beside somebody, in the news, and on the pages of the folder.
func _buttons() -> void:
	G.wipe()
	g.story.jump("sheriff")
	G.flags["files"] = true
	G.cases["pie"] = -1
	G.place = "pudding"
	g.begin()
	await get_tree().create_timer(2.0).timeout
	for pad: bool in [true, false]:
		Controls.pad = pad
		var k := "pad" if pad else "keys"
		Hints._on = ""
		await _snap(k + "_walk", 1.0)
		await _snap(k + "_walk2", 5.5)
		for w: String in g.place.folk:
			g.norb.position = g.place.folk[w].position + Vector3(0, 0, 1.1)
			break
		g.ui.toast("Something to read", "Open the coat with %s, and there's a page for them." % Controls.key("bag"), UI.AMBER)
		await _snap(k + "_near", 1.5)
		g.lock()
		g.ui.say("Wanda", "Well? Who's been eating my pie?")
		await _snap(k + "_talk", 3.0)
		g.ui.hush()
		g.loose()
		for which: String in ["files", "people", "board"]:
			g.papers(which)
			await _snap(k + "_" + which, 0.8)
			var m: Mini = g.ui.over.get_child(-1)
			m.flip = false
			m.end()
			await get_tree().create_timer(1.2).timeout

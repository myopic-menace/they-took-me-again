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
	if "--pages" in OS.get_cmdline_user_args():
		await _pages()
		Game.leave()
		return
	if "--track" in OS.get_cmdline_user_args():
		await _track()
		Game.leave()
		return
	if "--finds" in OS.get_cmdline_user_args():
		for c: Dictionary in Cases.LIST:
			for q: Dictionary in c.stops:
				if q.has("find"):
					var m := Finds.make(q.find)
					g.ui.over.add_child(m)
					await _snap("fi_%s_%s" % [q.find.kind, c.id], 3.0)
					m.free()
		Game.leave()
		return
	if "--proof" in OS.get_cmdline_user_args():
		await _proof()
		Game.leave()
		return
	if "--closing" in OS.get_cmdline_user_args():
		await _closing()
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
	if "--breath" in OS.get_cmdline_user_args():
		await _breath()
		Game.leave()
		return
	if "--town" in OS.get_cmdline_user_args():
		await _town()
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


## The title once he's finished, what it asks, and a case he thinks he knows.
func _plus() -> void:
	G.path = G.PATH
	G.wipe()
	g.story.jump("after")
	G.flags["after_in"] = true
	G.seconds = 5000.0
	G.save(true)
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
	G.cases["tenders"] = 2
	var f := Cases.Files.new()
	await _page(f, "tr_files_clues", func() -> void: f.at_ = f.ids().find("tenders"))
	for w: Array in [["tenders"], ["forecast"], ["tenth"]]: # the names, with what he's got beside them, and a ring once he's been wrong
		G.cases[w[0]] = Cases.find(w[0]).stops.size()
		g.ui.say(str(Cases.find(w[0]).at).trim_prefix("@"), "Well? What have you got?")
		g.ui.note(Clues.got(w[0]))
		g.ui.ask(Ways.options(Cases.find(w[0])))
		await _snap("tr_ask_" + w[0], 0.6)
		g.ui.note(Clues.got(w[0]), Clues.tell(w[0]))
		await _snap("tr_ring_" + w[0], 0.4)
		g.ui._pick(0)
		g.ui.hush()
	var m := Atlas.new()
	await _page(m, "tr_map")
	for p: Array in Atlas.WORLD: G.flags["been_" + p[0]] = true
	var w_ := Atlas.new()
	await _page(w_, "tr_world", func() -> void: w_.page = 1)
	g.errand = ["lake", "thedon", "The Don"]
	await _page(Atlas.new(), "tr_map_errand")
	w_ = Atlas.new()
	await _page(w_, "tr_world_errand", func() -> void: w_.page = 1)
	await _page(Cases.Files.new(), "tr_files_errand")
	g.errand = []
	Track.pick(Track.STORY)
	g.story.go_aside(str(g.story.steps.filter(func(q: Dictionary) -> bool: return str(q.id).begins_with("fj_") and q.has("goal"))[0].id))
	for i in 40: # through whatever's said first
		await get_tree().create_timer(0.3).timeout
		if g.ui.talk.visible: g.ui.advanced.emit()
	await _snap("tr_mission", 1.0)
	await _page(Cases.Files.new(), "tr_files_mission")
	g.settings()
	await _snap("tr_settings", 0.4)
	while g.ui.over.get_child_count() > 0:
		g.ui.over.get_child(0).free()
	await _moods()


## The longest lists of clues to pick from, in both sizes of words, and what he can say to a guard.
func _proof() -> void:
	Controls.pad = true
	G.wipe()
	g.story.jump("sneak2")
	g.begin()
	for i in 100: # through whatever's said first
		await get_tree().create_timer(0.2).timeout
		if not g.guards.is_empty() and g.busy == 0: break
		if g.ui.talk.visible: g.ui.advanced.emit()
	g.norb.position = g.place.nearest_free(g.guards[0].p.position + g.guards[0].p.facing() * 2.0)
	g.story.caught()
	for i in 60:
		await get_tree().create_timer(0.2).timeout
		if g.ui._asking: break
		if g.ui.talk.visible: g.ui.advanced.emit()
	await _snap("pr_caught", 0.6)
	g.ui._pick(0)
	await get_tree().create_timer(1.0).timeout
	g.ui.hush()
	G.wipe()
	g.story.jump("after")
	g.begin()
	await get_tree().create_timer(1.5).timeout
	var words := func(id: String) -> int: return Proof.can_show(Cases.find(id)).reduce(func(n: int, i: int) -> int: return n + Clues.line(id, i).length(), 0)
	var l := Cases.LIST.filter(func(c: Dictionary) -> bool: return c.has("q")).map(func(c: Dictionary) -> String: return str(c.id))
	for id: String in l: G.cases[id] = Cases.find(id).stops.size()
	l.sort_custom(func(a: String, b: String) -> bool: return words.call(a) > words.call(b))
	for big in [false, true]:
		Settings.large = big
		Kit.grow_text(big)
		for id: String in [l[0], l[1], "tenders"]:
			var c := Cases.find(id)
			g.ui.say(str(c.at).trim_prefix("@"), "You're SURE? Then show me what makes you sure.")
			g.ui.note(Clues.got(id), Proof.proves(c)[0])
			g.ui.ask(Proof.can_show(c).map(func(i: int) -> String: return Clues.line(id, i)) + ["What's wrong with this picture?", Proof.LATER])
			await _snap("pr_%s_%s" % [id, "big" if big else "small"], 0.8)
			g.ui._pick(0)
			g.ui.hush()
	for id: String in Leads.ALL: # and the ones where something isn't so
		Leads.box()[id] = {"told": 1}
		g.ui.say("Norb", Leads.ASK[0])
		g.ui.note(Clues.got(id), Proof.at(id, int(Leads.ALL[id].against)))
		g.ui.ask(Leads.choices(id).map(func(n: int) -> String: return Leads.words(id, n)) + ["What's wrong with this picture?", Proof.LATER])
		await _snap("pr_lead_" + id, 0.8)
		g.ui._pick(0)
		g.ui.hush()
	Settings.large = false
	Kit.grow_text(false)


## What closing a case looks like: the card, the ranks, the pile on the cabinet and the hat.
func _closing() -> void:
	Controls.pad = true
	G.wipe()
	g.story.jump("after")
	G.flags["after_in"] = true
	G.flags["files"] = true
	G.place = "basement"
	G.cred = 212
	var n := 0
	for c: Dictionary in Cases.LIST:
		n += 1
		if n % 2 == 0: G.cases[c.id] = -1
	g.begin()
	await get_tree().create_timer(1.5).timeout
	g.norb.position = Vector3(7.9, 0, 2.7)
	g.norb.turn(PI, true)
	g.dress("pick", "cr_press")
	await _snap("cl_basement", 2.0)
	g.norb.turn(0.3, true)
	g.cam(Vector3(8.2, 0.9, 1.9), 3.2)
	await _snap("cl_close", 2.0)
	var long_: Array = Cases.LIST.filter(func(c: Dictionary) -> bool: return c.has("q"))
	long_.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return (str(a.truth) + str(a.end)).length() > (str(b.truth) + str(b.end)).length())
	await _page(Standing.Card.new({"c": Cases.find("pie"), "first": true, "points": 2, "was": 212, "cred": 9, "level": 2, "keep": false, "paper": true, "rank": 0, "loose": "LOOSE END", "cash": 6, "why": true}), "cl_card", func() -> void: g.ui.over.get_child(-1).t = 3.0)
	await _page(Standing.Card.new({"c": long_[0], "first": false, "points": 2, "was": 295, "cred": 7, "level": 0, "keep": true, "paper": false, "rank": 5, "loose": "LOOSE END. THAT'S 7, UP ON THE BOARD"}), "cl_card_long", func() -> void: g.ui.over.get_child(-1).t = 3.0)
	for large in [false, true]:
		Settings.large = large
		Kit.grow_text(large)
		var f := Cases.Files.new()
		f.sides = ["Medals", "The dossier"]
		await _page(f, "cl_files%s" % ("_large" if large else ""), func() -> void: f.at_ = 3)
	await _page(Standing.Card.new({"c": long_[0], "first": true, "points": 3, "was": 295, "cred": 7, "level": 3, "keep": true, "paper": false, "rank": 5, "loose": "LOOSE END. THAT'S 7, UP ON THE BOARD", "cash": 18, "why": true}), "cl_card_large", func() -> void: g.ui.over.get_child(-1).t = 3.0)


## The squares in the corner, new and read, and their page.
func _moods() -> void:
	G.wipe()
	g.story.jump("sheriff")
	G.flags["files"] = true
	g.begin()
	await get_tree().create_timer(2.5).timeout
	G.sun = 0.5
	G.nerve = 0.4
	G.fizz = 0.3
	g._damp = 0.5
	Moods._for = {}
	await _snap("mood_new", 1.2)
	G.fizz = 0.0
	G.looks["coat"] = "beige"
	Snacks.drink(g, "feast")
	await _snap("mood_many", 1.2)
	await _page(Moods.Page.new({"back": func() -> void: pass}), "mood_page")
	g.pause()
	await _snap("mood_pause", 0.5)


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


## Running, puffed and walking, puffed and standing still.
func _breath() -> void:
	G.wipe()
	g.story.jump("after")
	for f: String in ["after_in", "files"]: G.flags[f] = true
	G.place = "pudding"
	g.begin()
	await get_tree().create_timer(2.0).timeout
	g.set_hour(14.0)
	g.norb.position = g.place.nearest_free(Vector3(68.5, 0, 66.0))
	await get_tree().create_timer(1.5).timeout
	for q: Array in [["run", 0.45, false, true, true], ["tired", 0.2, true, true, false], ["knees", 0.2, true, false, false]]:
		Wind.left = q[1]
		Wind.spent = q[2]
		if q[3]: Input.action_press("g_right")
		if q[4]: Input.action_press("g_run")
		for i in 40:
			Wind.left = q[1]
			await get_tree().process_frame
		await _snap("breath_" + q[0], 0.05)
		for a: String in ["g_right", "g_run"]: Input.action_release(a)

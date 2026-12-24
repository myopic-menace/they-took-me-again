extends Node
## Pictures of the hobbies' small games. res://tests/hobbies.tscn -- --window --out=/tmp/hob --only=slice,duel
func _ready() -> void:
	Controls.set_up()
	var g := Game.new()
	add_child(g)
	g.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await get_tree().process_frame
	if g._title: g._title.queue_free()
	g.playing = false
	G.wipe()
	G.step_id = "after"
	G.chapter = 7
	G.flags["files"] = true
	Blade.box().merge({"got": true, "done": 1})
	for i in 36: if i % 4 != 2: Mint.sub("cards")[str(i + 1)] = 1 + int(i % 5 == 0)
	Mint.sub("packs")["0"] = true
	Mint.box()["vex"] = 1
	for q: Array in Mint.FIGS.slice(1, 7): Mint.sub("figs")[q[0]] = true
	for q: Array in Lair.THINGS: if q[0] not in ["globe", "strip", "gator"]: Lair.sub("own")[q[0]] = true
	Lair.box().merge({"throne": 5, "fort": 5, "told": true})
	Lair.sub("at").merge({"fort": [6.9, 6.6, 0.0], "couch": [4.0, 4.0, 90.0], "tub": [3.75, 6.75, 90.0], "normal": [6.0, 3.5, 0.0], "knight": [7.5, 4.0, 0.0], "cone": [1.4, 9.0, 0.0], "brenda": [7.0, 1.5, 0.0], "stain": [5.2, 4.9, 0.0], "lights": [1.08, 6.4, 90.0], "fishy": [1.08, 7.6, 90.0], "signal": [2.0, 4.5, 0.0]})
	Mint.sub("gilt").merge({"1": true, "20": true})
	G.points = 4
	for i in 48: if i % 5 != 3: ComicBooks.sub("own")[ComicBooks.ORDER[i / 6] + str(i % 6 + 1)] = i % 3
	for q: Array in ComicBooks.TOYS.slice(0, 9): ComicBooks.sub("figs")[q[0]] = true
	G.flags["pace_comics"] = true
	for q: Array in ComicBooks.TOYS2: ComicBooks.sub("figs")[q[0]] = true
	for q: Array in NerdShop.HEADS: NerdShop.sub("heads")[q[0]] = 1
	NerdShop.box()["games"] = {"envoy": true, "fleet": true}
	for q: Array in Snacks.RECIPES.slice(0, 7): Snacks.sub("made")[q[0]] = 1
	for k: String in ["ginger", "gravy", "pickle", "swamp"]: Snacks.sub("got")[k] = true
	var out := "/tmp/hob"
	var only: Array = []
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	await g.go("pudding", "porch", 45.0, true)
	G.looks["pick"] = "bl_headband"
	G.owned = ["bl_headband"]
	var top := CanvasLayer.new()
	top.layer = 50
	add_child(top)
	var ui := Control.new()
	top.add_child(ui)
	ui.size = Vector2(1280, 800)
	for w: String in only if not only.is_empty() else ["slice", "odd", "still", "duel", "now", "won", "never", "forms", "gerald2"]:
		if w.begins_with("own_"): # own_moat_disco: those too, wherever they fit
			for id: String in w.trim_prefix("own_").split("_"):
				Lair.sub("own")[id] = true
				Lair.sub("at").clear() if id == "none" else Lair.sub("at").merge({id: {"tapestry": [3.6, 1.08, 0.0], "portrait": [1.08, 8.0, 90.0], "map": [1.08, 5.6, 90.0], "clock": [1.08, 3.0, 90.0], "disco": [5.5, 5.2, 0.0], "moat": [5.0, 7.2, 0.0], "popcorn": [6.5, 3.6, 0.0], "bubble": [3.0, 4.4, 0.0], "periscope": [7.2, 5.4, 0.0], "jukebox": [4.6, 3.4, 0.0], "meter": [6.4, 7.6, 0.0], "gator": [4.4, 5.6, 0.0], "case": [5.0, 6.4, 0.0], "neon": [3.4, 1.08, 0.0], "fizz": [7.9, 3.6, 0.0], "massage": [6.6, 7.4, 180.0], "gong": [4.2, 3.7, 0.0], "tank": [2.6, 4.9, 0.0], "swing": [6.4, 3.4, 0.0], "chandelier": [5.2, 4.9, 0.0], "goodrug": [5.2, 4.9, 0.0], "foosball": [7.4, 6.0, 0.0], "bust": [3.2, 5.9, 0.0], "fog": [4.4, 8.6, 0.0], "cooler": [8.4, 6.6, 0.0], "pinball": [6.5, 4.5, 0.0], "tall": [4.6, 3.4, 0.0], "bigdie": [6.4, 3.6, 0.0], "tapes": [3.6, 4.6, 0.0], "vexman": [7.2, 5.2, 0.0], "grail": [3.4, 1.08, 0.0]}.get(id, [5, 5, 0])}, true)
			continue
		if w.begins_with("walls_"): # walls_w_cow_f_shag
			Paint.box().merge({"wall": w.substr(6, w.find("_f_") - 6), "floor": w.substr(w.find("_f_") + 1)}, true)
			if g.places.has("basement"):
				g.places.basement.queue_free()
				g.places.erase("basement")
			continue
		if w.begins_with("at_"): # at_pudding_4_21_14: the place itself, at an hour, with everything of ours in it
			var q := w.split("_")
			ui.visible = false
			await g.go(q[1].replace("-", "_"), Vector3(q[2].to_float(), 0, q[3].to_float()), 45.0, true)
			g.playing = true
			g.set_hour(q[4].to_float() if q.size() > 4 else 14.0, true)
			g.ui.fade(0.0, 0.0)
			if q.size() > 5: g.stage.want_zoom = q[5].to_float()
			if q.size() > 6:
				if q[6] == "cats": Cats.people(g.place)
				elif Snacks.find(q[6]): Snacks.drink(g, q[6])
				else: Lair.arrange(g, q[6]) # with it in his hands
			if q.size() > 6 and q[6] == "cats": # all five round his feet, each doing what they do
				for i in 5:
					Cats.add(g.place, Cats.WHO[i], g.place.nearest_free(g.norb.position + Vector3(cos(i * 1.257) * 1.6, 0, sin(i * 1.257) * 1.6)))
				Cats._at = g.place
				Cats.here.chip.merge({"mode": "roll", "t": 2.6}, true)
				Cats.pose(Cats.here.chip, "lie")
				Cats.here.magnus.merge({"mode": "spin", "t": 9.0}, true)
				Cats.pose(Cats.here.magnus, "walk")
			for k in 40: await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("%s-%s.png" % [out, w])
			g.playing = false
			ui.visible = true
			continue
		var shop := {"shop0": ComicBooks.Rack.new({"at": 1, "bag": [], "shop": "s_"}), "shop1": ComicBooks.Rack.new({"at": 7, "bag": [], "shop": "s_"}), "box2": ComicBooks.Longbox.new({"at": 50, "out": {}}), "heads": NerdShop.Boxes.new({"got": []}), "grade": NerdShop.Grade.new({"out": {"pay": 3, "clean": 1, "done": 0}}), "goblins": NerdShop.Goblins.new({"who": "Tilly", "out": {}})}
		if shop.has(w):
			for i in 24: if i % 3: ComicBooks.sub("own")[ComicBooks.MORE[i / 6] + str(i % 6 + 1)] = i % 2
			for q: Array in NerdShop.HEADS: if q[0] not in ["ham", "vex", "salt", "norb"]: NerdShop.sub("heads")[q[0]] = 1
		var m: Mini = shop[w] if shop.has(w) else Pinball.Table.new({"out": {}}) if w.begins_with("pin") else ComicBooks.Rack.new({"at": 7 if w == "rack1" else 1, "bag": []}) if w.begins_with("rack") else ComicBooks.Longbox.new({"at": 7, "out": {}}) if w == "longbox" else ComicBooks.Reader.new({"id": w.trim_prefix("read_")}) if w.begins_with("read_") else SnackStand.Rush.new({"shift": int(w.right(1)), "quiet": true}) if w.begins_with("rush") else Blade.Duel.new({"foes": [Blade.RIVALS[int(w.right(1))], Blade.RIVALS[int(w.right(1))], Blade.RIVALS[int(w.right(1))]], "once": true, "title": "THE DRAW"}) if w.begins_with("rival") else Mint.Binder.new({"pick": true}) if w == "five" else Mint.Duel.new({"who": "Gus", "likes": 1, "strong": 1, "twist": "open"}) if w == "twist" else Mint.Open.new({"cards": [6, 36, 23], "new": [true, true, false]}) if w == "open" else Mint.Binder.new() if w == "binder" else Mint.Loupe.new({"card": 34, "real": false}) if w == "loupe" else Mint.Duel.new({"who": "Wanda", "likes": 1, "strong": 1}) if w.begins_with("who") else Lair.Plan.new({"page": int(w.right(1)), "row": 2}) if w.begins_with("plan") else Lair.Sniff.new({"what": Lair.NOSE.keys()}) if w == "sniff" else Snacks.Mix.new() if w.begins_with("mix") else Blade.play({"odd": "slice2", "duel": "draw2", "now": "draw", "won": "practice", "never": "gerald3"}.get(w, w))
		ui.add_child(m)
		m.size = Vector2(1280, 800)
		await get_tree().process_frame
		m.t = 2.0
		if w.begins_with("read_"): m.shown = 3
		if w == "pin1":
			m.launch()
			seed(3)
			for k in 300: m.run(1.0 / 60.0)
			m.press[0] = true
			m.run(0.05)
			m.down[1] = true
			m.ufo[2] = true
			m.open = false
		match w:
			"heads": m.find_out(1); m.at_ = 2; m.find_out(1); m.find_out(2); m.opened = "gramp"
			"grade": m.send(); m.wait = 0.0; m.n = 2; m.deal(); m.lens = m.flaws[0][0] if m.flaws else m.lens; m.mark(); m.lens += Vector2(20, 60)
			"goblins": m.have = [23, 31]; m.kept = 1; m.pot = 9; m.dice = [0, 3, 2, 1]; m.said = "9 in the pot. One goblin's sat down."
			"rush0", "rush1", "rush2", "rush3":
				seed(4)
				for k in 260: m.step(0.05)
				for c: Dictionary in m.line.slice(0, 2): c.merge({"name": "The Green Mile An Hour", "t": 1.0, "usual": false}, true)
				m.put(0, 1)
				m.money = 23
				m.streak = 5
			"rival0", "rival1": m.clock = 1.0; m.fake = "ORDER UP!"; m.fake_t = 9.0
			"rival3", "rival5": m.state = 1; m.at = 0.0
			"rival6", "rival7": m.state = 2; m.ok = w == "rival6"; m.split = 0.5; m.said = "FOAM. RIGHT ON THE NOSE."
			"five": m.at_ = 7; m.five = [9, 8, 12]
			"open": m.shown = 3; m.clock = 2.0
			"binder": m.at_ = 19
			"loupe": m.lens = Vector2(180, 455)
			"mix0": m.page = 1; m.at_ = [3, 0, 3]; m.col = 1; m.said = Snacks.DIPS[0][4]
			"mix1": m.page = 12; m.col = 2; m.go(); m.pours = [0.7, 0.5]; m.n = 2; m.level = 0.4; m.held = true
			"mix2": m.at_ = [2, 1, 1]; m.go(); m.pours = [0.7, 0.5, 0.6]; m.stage_ = 2; m.froth = 0.6; m.shake = 0.35; m.last = 1; m.said = "Now shake it. Keep it in the green."
			"sniff": m.at = m.list[0][1] + Vector2(40, 30); m.list[1][2] = true; m.found = ["cat"]; m.holes = [Vector2(300, 300)]; m.said = Lair.NOSE.cat[1]
			"who1": m.at_ = 2
			"who2": m._put(m.hand[1] if m.call_ >= 0 else [m.hand[1], 0])
			"slice":
				m.clock = 1.2; m.list[1].at = 1.25; m.list[0].at = 0.75; m.list[0].state = 1; m.row = 4; m.cut = 5; m.said = "LUNCH."; m.said_t = 9.0
				for h in [-1, 1]: m.bits.append({"p": Vector2(640 + h * 90, 320), "v": Vector2.ZERO, "r": h * 0.4, "w": 0.0, "half": h, "kind": "orange", "ang": 0.4})
			"odd": m.clock = m.list[4].at - 0.3; m.arm = 0.0
			"still": m.lean = 0.3; m.push = 1.0; m.noise = 3; m.next = 9.0; m.stood = 11.0
			"duel": m.clock = 1.0; m.fake = "TOMATO."; m.fake_t = 9.0
			"now": m.state = 1; m.at = 0.0
			"won": m.n = 3; m.state = 2; m.ok = true; m.split = 0.5; m.said = "0.31 SECONDS."
			"never": m.clock = 9.0; m.fakes = [99.0, 100.0]; m.fake = "NORBERT?"; m.fake_t = 9.0
			"forms": m.clock = m.beat() * 1.2
			"gerald2": m.showing = false; m.clock = 1.0; m.at = 2; m.pose = 0; m.hold = 9.0; m.said = "Man Hears His Name"; m.lives = 2
		for k in 6: await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s-%s.png" % [out, w])
		m.queue_free()
	Game.leave()

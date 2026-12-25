extends Node
## Pictures of the small games. res://tests/minis.tscn -- --window --out=/tmp/minis
func _ready() -> void:
	Controls.set_up()
	var g := Game.new()
	add_child(g)
	await get_tree().process_frame
	g.playing = false
	G.wipe()
	G.step_id = "after"
	G.points = 7
	G.cases["c_trash"] = -1
	G.owned = ["propeller", "lava"]
	Controls.pad = "--pad" in OS.get_cmdline_user_args()
	var out := "/tmp/minis"
	var only: Array = [] # --only=dip,line
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--only="): only = Array(a.get_slice("=", 1).split(","))
		if a.begins_with("--out="): out = a.get_slice("=", 1)
	G.chapter = 7
	G.owned += ["camofedora", "cone"]
	G.items = ["badge"]
	for k: String in Loot.FINDS.keys().slice(0, 30): G.finds[k] = 1 + absi(k.hash()) % 3
	for k: String in ["pie", "fedora", "ducks"]: G.cases[k] = -1
	G.flags["files"] = true
	G.follow = "loaf"
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	G.petty = {"solved": 7, "gone": 1, "streak": 2, "best": 4, "seen": [], "now": Petty.deal("logs", 3, false, rng)}
	G.petty.now.found = [true, true]
	G.petty.now.met = G.petty.now.them.slice(0, 5)
	G.petty.now.out = [G.petty.now.them[1]]
	await g.go("pudding", "porch", 45.0, true)
	var top := CanvasLayer.new()
	top.layer = 50
	add_child(top)
	var ui := Control.new()
	top.add_child(ui)
	ui.size = Vector2(1280, 800)
	for w: String in only if not only.is_empty() else ["hands", "toss", "eat", "race", "dip", "mustard", "dishes", "line", "map0", "map1", "rummage", "pockets0", "pockets1", "pockets2", "pockets3", "pockets4", "sky", "form", "tiptoe", "train", "row", "tip", "cups", "marsh", "footage", "bowl", "board", "dial", "bleep", "hunt", "climb", "invaders", "claw", "mow", "pairs", "catch", "stack", "cables", "chart", "shop", "files"]:
		var m: Mini = load("res://extras/%s.gd" % w.get_slice(":", 0)).call("play", w.get_slice(":", 1)) if ":" in w else FirstGames.play(w.substr(3)) if w.begins_with("fg_") else Flock.play(w.substr(2)) if w.begins_with("h_") else Plant.play(w.substr(3)) if w.begins_with("gt_") else Lint.play(w.substr(3)) if w.begins_with("lt_") else Noir.play(w.substr(3)) if w.begins_with("nr_") else Sim.play(w.substr(3)) if w.begins_with("sm_") else Hair.play(w.substr(3)) if w.begins_with("ap_") else Quest.play(w.substr(3)) if w.begins_with("rs_") else Heist.play(w.substr(3)) if w.begins_with("fj_") else Tuesday.play(w.substr(3)) if w.begins_with("lo_") else Ohio.play(w.substr(3)) if w.begins_with("oh_") else Court.play(w.substr(3)) if w.begins_with("jd_") else Study.play(w.substr(3)) if w.begins_with("ex_") else Petty.Book.new({"tell": w == "tell"}) if w in ["book", "tell"] else Mini.Bowl.new({}) if w == "bowl" else Mini.Board.new({}) if w == "board" else Noel.play(w.substr(3)) if w.begins_with("xm_") else NightSky.new() if w == "sky" else PressDay.Slides.new({"photos": ["gnome0", "duckpond", "stevebox"]}) if w == "cf_slides" else Suspect.Eaves.new() if w == "bp_eaves" else Suspect.Tongue.new() if w == "bp_tongue" else School.play(w.substr(4)) if w.begins_with("sch_") else Net.play(w.substr(4)) if w.begins_with("net_") else Net.Browser.new({"where": w.substr(4) if w.begins_with("web_") else "marks", "apps": [["DoYourOwn", g.story._forum() + Net.threads()], ["Mail", g.story._mail()], ["Shop", g.story._shop()], ["Web", []], ["Buddies (%d)" % Net.unread(), []]]}) if w.begins_with("web_") or w.begins_with("pc") else Traits.Form.new() if w == "form" else Atlas.new() if w.begins_with("map") else Loot.Rummage.new({"name": "Mom's dresser", "list": ["dayfedora", "sock", "nickel"]}) if w == "rummage" else Loot.Pockets.new() if w.begins_with("pockets") else Zibs.Footage.new() if w == "footage" else Zibs.AtRest.new() if w == "atrest" else Moms.Sew.new() if w == "sew" else Zibs.Greeting.new() if w.begins_with("greeting") else Zibs.BePerson.new() if w.begins_with("beperson") else OnAir.Dial.new() if w == "dial" else Cases.Files.new() if w == "files" else Chores.Page.new() if w in ["chart", "shop"] else Chores.play(w)
		ui.add_child(m)
		m.size = Vector2(1280, 800)
		await get_tree().process_frame
		if w == "candle:drum": m.mode = "set"; m.at_ = 4; m.goes = 1; m.ok[1] = true; m.pins[1] = m.tune[1]; m.tip[2] = 1; m.tip[6] = -1
		if w == "candle:calls": m.ring = 0.0
		if w == "candle:quiet": m.clock = 2.0; m.breath = 0.5
		if w == "candle:hide":
			for i in 3: m.who[i][2] = m.best[i]
			m.row = 0; m.held = 4
		if w == "candle:sit":
			for i in 160: m.step(0.05)
		if w == "fg_fall": m.n = 1; m.lean = 1.0; m.fall = 2.3; m.t = 3.0
		if w == "fg_snack": m.x = 0.42; m.t = 3.0
		if w == "bowl": m.mine = 6; m.his = 7; m.turn = 1; m.t = 0.8
		if w == "board": G.clues = G.CLUES.keys(); G.thoughts = [G.THOUGHTS[0][2], G.THOUGHTS[1][2]]
		if w == "cover_games:still": m.t = 6.6; m.said = m.HAPPENS[1][3]
		if w == "cover_games:key": m.t = 9.0; m.up = 0.45; m.him_ = 0.9; m.me = 0.8; m.phase = PI
		if w.begins_with("cover_games:tied"): m.t = 9.0; m.done_ = 0.99; m.lean = 0.35
		if w == "cover_games:coats": m.got = [["wig"], ["tache"]]; m.n = 1; m.at_ = [0, 0]; m.row = 1; m.said = m.WHO[1][3]
		if w == "dayoff:line": m.full = [0.9, 0.3, 0.6, 0.1, 0.45]; m.out[4] = 1.0; m.t = 9.0
		if w == "cover_games:cookie":
			m.t = 2.0; m.hum = 0.3
			for i in 95: m.step(0.05)
		if w == "cover_games:banner": m.x = 420.0; m.up = [true, false, false, true, false] as Array[bool]; m.said = m.AWE[1]; m.t = 9.0
		if w == "escaped:which": m.t = 5.0
		if w == "escaped:easy": m.t = 6.0; m.order[0] = 2; m._go(2)
		if w == "whospoon:noise": m.n = 3; m._go(2)
		if w.begins_with("whospoon:block"): m.t = 6.0; m.to = 1; m.at_ = 0.9; m.me = 0.2 if m.zib else 0.95; m.peek = 0.3 if m.zib else 0.0; m.said = m.ASKS[int(m.zib)][1]
		if w == "sew":
			for k: String in m.WAY.slice(0, 5): m._put(k)
			m.pull = 0.0
		if w == "greeting1": m._go(0); m.show_ = 1.7
		if w == "greeting2": m.last = 0; m.goes = 1; m._go(0); m.show_ = 1.7
		if w == "beperson0": m.x = 0.6; m.forgot = 0.5; m.t = 9.0; m.said = "...Why did I come in here?"
		if w == "beperson1": m.act = 1; m.marks = [true]; m.byes = 4; m.t = 9.0; m.said = "Zib: " + m.BYES[3]
		if w == "beperson2": m.act = 2; m.marks = [true, false]; m.x = 0.9; m.t = 9.0; m.show_ = 0.0
		if w == "atrest": m.lit = 1; m.doing = 1; m.show_ = 0.5; m.left = 1.8; m.t = 2.0; m.said = "He's pressed \"LOOKS FOR ITS GLASSES\"."
		if w == "tv:margins": m.at = 3; m.found = true; m.said = "That pen's gone right THROUGH. It's been folded up small, and it's been opened a hundred times."
		if w == "ex_reply": m.n = 4; m.typed = 24.0; m.t = 2.0; m.sent = 1
		if w == "ex_after": m.x = -0.9; m.gx = -0.9; m.bumps = 5; m.said = 1.2; m.t = 2.0; m.side = -1.0
		if w == "pc_forum": m.app = 0; m.row = 1; m.open = true
		if w == "pc_list": m.app = 0
		if w == "pc_buddies": m.app = 4
		if w == "pc_chat":
			m.app = 4; m._start("mom")
			for i in 60: m.step(0.1)
		if w == "net_popups":
			for i in 5: m.spawn(); m.stack[i][4] = 1.0
		if w == "xm_awake": m.hop = 0.42; m.what = "deer"; m.lids = 0.4; m.t = 1.5
		if w == "xm_ring":
			for i in 6: m.pick[Noel.RING[i][0]] = Noel.RING[i][1]; if i < 4: m.ok[Noel.RING[i][0]] = true
			m.row = 6; m.glow = 1.0
		if w == "xm_wrap": m.good = [true, true, false, true, false]; m.job = 5
		if w == "xm_chimney": m.y = 930.0; m.x = 20.0; m.t = 2.0
		if w.begins_with("map"): m.page = int(w.right(1))
		if w == "dip": m.deep = 0.5; m.marks = [3, 1, 2]; m.t = 0.0; m.said = "Good coverage."; m.said_t = 9.0
		if w == "mustard": m.deep = 0.02; m.marks = [3]; m.t = 0.0; m.said = "Good coverage."; m.said_t = 9.0
		if w == "dishes": m.layers = [[290, 300], [300, 280], [310, 262], [310, 262], [330, 240], [330, 240]]; m.said = "SPOTLESS."
		if w == "hands": m.n = 3; m.kind = 1; m.clock = 0.5; m.t = 0.0
		if w == "toss": m.gnomes[1][2] = true; m.gnomes[3][2] = true; m.gnomes[2][3] = 0.6; m.left = 4; m.power = 0.6; m.x = 0.3; m.said_t = 9.0; m.litter = [Vector2(0.1, 0.3)]
		if w == "eat": m.eaten = 5; m.carl = 9.0; m.chew = 0.8; m.arm = 0.6; m.jaw = 0.8; m.t = 0.0
		if w == "race":
			for i in 260: m.step(0.05)
			m.gap = 0.45; m.y = 1; m.lane = 1; m.said_t = 9.0
		if w == "line":
			for i in 95: m.step(0.03)
		if w == "rummage": m.shown = 2; m.clock = 0.3
		if w.begins_with("pockets"): m.page = int(w.right(1)); m.at_ = 1
		if w == "chart" or w == "files": m.at_ = 14
		if w == "shop": m.shop = true
		if w == "pairs": m.up = [2]; m.gone = {5: true, 7: true}
		if w == "mow":
			for i in 70: m.cut[Vector2i(i % 15, i / 15)] = true
		if w == "dial":
			for q: Array in OnAir.STATIONS.slice(0, 9): G.looked["st_" + q[0]] = 1
			m.dial = 29.0
			for i in 5: m.step(0.5)
		if w == "bleep": m.x = 330.0
		if w == "hunt": m.lines = [[m.FROM[0], (m.HOUSE - m.FROM[0]).angle()]]; m.n = 1; m.turn = 2.0
		if w == "climb": m.up = 0.45; m.wind = 1.5; m.say("My HAT!")
		if w == "stack": m.layers = [[290, 300], [300, 280], [310, 262], [310, 262], [330, 240]]; m.said = "CRISP."
		if w == "catch":
			for i in 90: m.step(0.05)
		if w == "invaders":
			for i in 60: m.step(0.05)
			m.points = 4200
			m.shots = [Vector2(440, 330)]
		if w.begins_with("turns:"): # part of the way through
			for i in 90: m.step(0.05)
			if m is Turns.Who:
				for i in 3 if w.ends_with("+") else 1: m.auto()
			elif m is Turns.Sink: m.auto(); m.t += 0.4
			elif m is FairGames.Ride: m.auto(); m.step(0.7 if w.ends_with("+") else 0.9)
			elif m is FairGames.Scream: m._go(true); m.step(0.8)
			elif m is FairGames.Stroll:
				for i in 420: m.auto(); m.step(0.02)
			elif m is Sketch.Draw:
				for i in 5:
					m.auto()
					m.step(1.0)
			elif m is Sketch.Meet:
				for i in 3:
					m.auto()
					m.step(1.0)
			elif m is TownClock.SevenOClock:
				for i in 400:
					if m.gone < 3:
						m.auto()
						m.step(0.05)
			elif m is Suggest.Wish:
				m.at_ = [2, 0, 0, 0]
				m.drop()
				m.step(1.0)
			elif m is TheLine.Shuffle:
				for i in 700:
					if m.went < 3 or not m.cut:
						if m.went < 3: m.auto()
						m.step(0.02)
			elif m is TheLine.Torn:
				m.auto()
				m.step(1.0)
				m.pick = 0
				if m.three[0][2]: m.pick = 1
				m.put()
				m.step(0.1)
			elif m is GiveItBack.Clips:
				for i in 3 if w.ends_with("clips") else 9:
					m.pick = i % 3
					m.auto()
					m.step(1.0)
			elif m is GiveItBack.Harp:
				for i in 600:
					m.auto()
					m.step(0.02)
			elif m is Doing.Pose:
				for i in 3: m.auto()
				for i in 20: m.step(0.05)
			elif m is Doing.Growl:
				m.auto()
				for i in 60: m.step(0.05)
			elif m is Doing.Duck:
				m.auto()
				for i in 78: m.step(0.05)
			elif m is Doing.Putt: m.step(0.4)
			elif m is RoastLine.Form:
				m.step(1.0)
				for i in 5:
					m.auto()
					m.step(1.2)
			elif m is RoastLine.Slide:
				m.auto()
				for i in 330: m.step(0.02)
			elif m is RoastLine.Jacks:
				m.auto()
				m.step(1.0)
			elif m is HoldThis.Hold:
				m.auto()
				for i in 200: m.step(0.05)
			elif m is LakeSays.Shouts: m.auto(); m.step(2.4)
			elif m is LakeSays.Swan:
				for i in 160:
					m.auto()
					m.step(0.02)
			elif m is LakeSays.Jinx: m.auto(); m.step(0.3)
			elif m is HatSlips:
				for i in 3:
					m.auto()
					m.step(2.0)
				m.auto()
				m.step(0.6)
			elif m is TwoStars.Reviews: m.auto(); m.step(2.0)
			elif m is TwoStars.Peck:
				m.on = 1
				for i in 400:
					if m.peck < 0.5:
						m.auto()
						m.step(0.02)
			elif m is HomeMade.Duet: m.auto(); m.step(2.0); m.auto()
			elif m is HomeMade.Carton:
				m.turn(1)
				for i in 24: m.step(0.05)
			elif m is HomeMade.Pull:
				for i in 420:
					m.auto()
					if m.up < 5: m.step(0.05)
			elif m is FairGames.Loop:
				for i in 260:
					m.hold = m.went < 1300.0
					if m.gap > 120.0: m.step(0.03)
			elif m is Turns.Tries: m.auto(); m.shown = 999.0; m.auto(); m.auto(); m.shown = 999.0
			elif m is Turns.Pairs: m.auto(); m.auto(); m._take(true)
			elif m is Turns.Order:
				m.row = [0, 1, 3, 2, 4].slice(0, m.row.size()); m.check()
				for i in 90: m.step(0.05)
		for k in 6: await get_tree().process_frame
		m.queue_redraw()
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s-%s.png" % [out, w])
		m.queue_free()
	get_tree().quit()

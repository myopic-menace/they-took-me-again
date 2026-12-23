extends Node
## Plays the whole story by itself: walks to whatever the goal arrow points at and uses it.
## godot --headless --path game --fixed-fps 30 -- --robot [--from=step] [--until=step]

var g: Game
var last := ""
var stuck := 0.0
var until := ""
var cases := false # solve every town case as soon as they open
var party := false
var air := false
var loot := false
var life := false
var life_on := false
var where: PackedStringArray = [] # --life=farm,mall does only those
var only: PackedStringArray = [] # --case=pie,santa plays just these, after the story
var over := false # playing the missions over, one after the other
var half := 0 # --half=1 to 4 plays every fourth case, and takes the others as solved, so that four can share the work
var film := "" # folder for pictures
var lines := 0
var aim := ""
var shots := 0
var walked := 0


func _ready() -> void:
	g = get_parent()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--until="):
			until = a.get_slice("=", 1)
		if a == "--cases":
			cases = true
		if a.begins_with("--case="):
			only = a.get_slice("=", 1).split(",")
			cases = true
		if a.begins_with("--half="):
			half = int(a.get_slice("=", 1))
		if a == "--air": # every episode of the radio show
			air = true
			cases = true
		if a.begins_with("--life"): # everybody passing, and everything odd
			life = true
			where = a.get_slice("=", 1).split(",") if "=" in a else PackedStringArray()
			cases = true
		if a == "--tips": # the red phone
			_tips.call_deferred()
		if a == "--chairs": # every stakeout
			_chairs.call_deferred()
		if a == "--again": # every mission, from its page in The Files, a second time
			over = true
			_again.call_deferred()
		if a == "--web": # the whole internet
			_web.call_deferred()
		if a == "--dreams": # every dream
			_dreams.call_deferred()
		if a.begins_with("--dream="):
			_dreams.call_deferred(a.get_slice("=", 1))
		if a == "--loot": # every drawer there is
			loot = true
			cases = true
		if a == "--party": # straight to the last case
			cases = true
			party = true
		if a.begins_with("--film="):
			film = a.get_slice("=", 1)
			RenderingServer.render_loop_enabled = false


## Something is on screen that a player would read. With --film, take its picture.
func seen(what: String) -> void:
	lines += 1
	if film == "" or life_on or (what == "say" and lines % 5 != 2):
		await get_tree().process_frame
		return
	await snap(what)


func snap(what: String) -> void:
	g.stage.zoom = g.stage.want_zoom
	var eye := g.stage.watch
	if g.norb:
		g.stage.focus = (eye.global_position if eye and is_instance_valid(eye) else g.norb.position) + Vector3(0, 0.8, 0)
	RenderingServer.render_loop_enabled = true
	for i in 3:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%02d-%s-%02d-%s.png" % [film, G.step, g.story.now.get("id", ""), shots, what])
	RenderingServer.render_loop_enabled = false
	shots += 1


## Every spoken line should have its recording.
func check_voice(who: String, words: String) -> void:
	if who != "Goose" and words.trim_prefix("...") != "" and not FileAccess.file_exists("res://voices/%s.ogg" % Sound.voice_key(who, words)) and not ResourceLoader.exists("res://voices/%s.ogg" % Sound.voice_key(who, words)):
		print("NO VOICE ", who, " | ", words)


func fail(why: String) -> void:
	print("ROBOT FAILED at ", g.story.now.get("id", "?"), ": ", why)
	Game.leave(1)


## Every mission he's finished, played over.
func _again() -> void:
	while g.story.now.get("id", "") != "after" or g.busy > 0: await get_tree().process_frame
	var n := 0
	for c: Dictionary in Cases.LIST:
		var to := Cases.mission(c.id)
		if to == "": continue
		G.cases[c.id] = -1
		for q: Dictionary in g.story.steps:
			if q.id.begins_with(to.get_slice("_", 0) + "_"):
				for k: String in q.get("need", []): G.flags[k] = true
		var home := G.place
		await g.story.again(to)
		while G.flags.has("resume") or g.busy > 0 or g.story.now.id != "after": await get_tree().process_frame
		if G.place != home:
			fail("came back to %s, not %s, from %s" % [G.place, home, c.id])
			return
		n += 1
		print("AGAIN ", c.id)
	if n != Story.ASIDES.size():
		fail("only %d missions" % n)
		return
	print("ROBOT DONE")
	Game.leave()


## All of The Basement Hour, one after the other, and every station on the dial.
func _air() -> void:
	set_process(false)
	G.flags["heard"] = true
	for k: String in ["deadair", "squeeze"]:
		G.cases[k] = -1
	for s: Dictionary in OnAir.SHOWS:
		for c: Dictionary in s.calls:
			for a: Array in c.get("a", []):
				for l: Array in a[1]:
					check_voice(l[0], l[1])
		if s.has("place"):
			await g.go("hill", "booth")
			g.ui.fade(0.0, 0.0)
			await g.story.use("wpudmic")
		else:
			await g.go("basement", "radio")
			g.ui.fade(0.0, 0.0)
			g.story.right = 0
			await g.story.use("radio")
			g.story.right = -1
		if not G.did(s.id):
			fail("the show didn't go on: " + s.id)
			return
	await g.go("basement", "radio")
	await g.play(OnAir.Dial.new({"test": true}))
	await g.story.use("radio")
	if "qsl" not in G.owned or "goldmic" not in G.owned:
		fail("no souvenirs")
		return
	print("ROBOT DONE")
	Game.leave()


## Hears out everyone who is only passing, and makes every odd thing happen.
func _life() -> void:
	set_process(false)
	life_on = true
	g.lock()
	for k: String in ["pudding", "farm", "east", "mall", "hill", "lake", "fair", "under", "con", "home", "moon"]:
		if not where.is_empty() and k not in where:
			continue
		var p := g.get_place(k)
		await g.go(k, {"pudding": Vector3(60, 0, 44), "farm": "field"}.get(k, p.spots.keys()[0]))
		g.ui.fade(0.0, 0.0)
		for c: Dictionary in g.life.crew.duplicate():
			g.norb.position = p.nearest_free(c.p.position + Vector3(0.8, 0, 0.8))
			for l: String in Life.PASSING.get(c.who, []):
				check_voice(c.who, l)
			for i in Life.TALKS[c.who].size() if film == "" else 0:
				await g.life.chat(c.who)
		for c: Dictionary in g.life.crew if film != "" else []:
			g.norb.position = p.nearest_free(c.p.position + Vector3(1.2, 0, 0.4))
			g.place.enter(g.norb.position)
			c.said = 0.0
			await get_tree().process_frame
			await get_tree().process_frame
			await snap("who-" + c.who.replace(" ", ""))
		for o: Array in Life.ODD if film == "" or not where.has("nobody") else []:
			if k in o[3] and not G.looked.has("odd_" + o[0]):
				var done := [false]
				(func() -> void:
					await g.life.happen(o[0])
					done[0] = true).call()
				var t := 0
				while not done[0] and t < 1200:
					await get_tree().process_frame
					t += 1
					if film != "" and t in [60, 100]:
						await snap("odd-" + o[0])
				if not done[0]:
					fail("nothing came of " + o[0])
					return
		for i in 60:
			await get_tree().process_frame
		if film != "":
			await snap("life-" + k)
	if where.is_empty() and Life.odd_count() < Life.ODD.size():
		fail("something odd never happened")
		return
	print("ROBOT DONE")
	Game.leave()


## Every tip there is, one after the other: answers, looks in both places, writes it up.
func _web() -> void:
	set_process(false)
	var pics := {}
	for ch in 8:
		G.chapter = ch
		for id: String in ["marks", "guest", "report", "code", "pledge"] + Net.MARKS.map(func(m: Array) -> String: return m[0]):
			for b: Array in Net.page(id).b:
				if b[0] == "a" and (b[2] as String).begins_with("play:"):
					if Net.play(b[2].substr(5)).get_script() == Mini: fail("no such game: " + b[2])
				elif b[0] == "a" and not (b[2] as String).begins_with("do:") and "404" in Net.page(b[2]).url: fail("a dead link on %s: %s" % [id, b[2]])
				if b[0] == "pic": pics[b[1]] = 1
	for way in 3: # every chat, with the first, second and third thing he could say
		for q: String in G.looked.keys():
			if q.begins_with("im_"): G.looked.erase(q)
		for ch in 8:
			G.chapter = ch
			for b: Array in Net.BUDDIES:
				while Net.open_talk(b[0]) >= 0:
					var m := Net.Browser.new({"apps": [["", []], ["", []], ["", []], ["Web", []], ["Buddies", []]]})
					m._start(b[0])
					var n := 0
					while not G.looked.has("im_%d" % m.talk) and n < 4000:
						m.step(0.1)
						n += 1
						if not m.picks.is_empty(): m._pick(mini(way, m.picks.size() - 1))
					if n >= 4000:
						fail("a chat that never ends: " + b[0])
						return
					m.free()
	if Net.TALKS.any(func(q: Array) -> bool: return not G.looked.has("im_%d" % Net.TALKS.find(q))): fail("a chat nobody can reach")
	var played := 0
	for w: String in ["hats", "popups", "flame", "bid0", "bid1", "bid2", "snipe"]:
		await g.go("basement", "room")
		await g.play(Net.play(w))
		await g.story._won_online(w)
		played += 1
	for i in 16: Net.act("feed")
	if Net.age() != "retired": fail("the tender never grew up")
	print("%d games, %d chats, %d pictures" % [played, Net.TALKS.size(), pics.size()])
	await g.go("pudding", "yard")
	await g.story.use("scope")
	if NightSky.drawn() < NightSky.SHAPES.size() or NightSky.spotted() < NightSky.PASSING.size() or "stargazer" not in G.owned: fail("the sky's not finished")
	for i in 60:
		Medals.give(g)
	if Medals.won() < 5: fail("he's not given himself enough medals")
	print("%d medals" % Medals.won())
	print("ROBOT DONE")
	Game.leave()


func _dreams(only_one := "") -> void:
	set_process(false)
	G.chapter = 7
	for d: Dictionary in Dreams.LIST:
		if only_one not in ["", d.id]:
			continue
		check_voice("Norb", d.wake)
		await g.go("basement", "room")
		await Dreams.sleep(g.story, d.id)
		await seen("dream " + d.id)
		while Dreams.on != "":
			var at := Dreams.at()
			if at == "" or not g.place.things.has(at):
				fail("nothing there in the dream %s: %s" % [d.id, at])
				return
			var t: Dictionary = g.place.things[at]
			g.norb.position = g.place.nearest_free(t.get("spot", g.place.folk[at.substr(1)].position if at.begins_with("@") else t.at) + Vector3(0, 0, 1.0))
			await Dreams.use(g.story, at)
		if G.place != "basement":
			fail("he never woke up")
			return
	if only_one == "" and "nightcap" not in G.owned:
		fail("no nightcap")
		return
	print("ROBOT DONE")
	Game.leave()


func _tips() -> void:
	set_process(false)
	G.chapter = 7
	G.cases["knock"] = -1
	G.flags["case_knock"] = true
	G.owned.append("operator") # it's a good moment, but it isn't what this is about
	for l: String in Tips.HELLOS + Tips.DONE: check_voice("Norb", l)
	for c: Array in Tips.CULPRITS: check_voice("Norb", c[1])
	for q: Array in Tips.LIST:
		await g.go("basement", "room")
		g.ui.fade(0.0, 0.0)
		await Tips.answer(g.story, q[0])
		for n in 3:
			var at := Cases.next("tip")
			if at.is_empty():
				fail("the tip went nowhere: " + q[0])
				return
			await g.go(at.place, g.get_place(at.place).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
			if not g.place.things.has(at.at) or g.story.case_at(at.at) != "tip":
				fail("nothing to look at for %s: %s in %s" % [q[0], at.at, at.place])
				return
			await g.story.use(at.at)
	if Tips.closed() != Tips.LIST.size() or Tips.on():
		fail("the phone's still ringing")
		return
	print("ROBOT DONE")
	Game.leave()


## Sits in every lawn chair, and then in the one that isn't his.
func _chairs() -> void:
	while g.story.now.get("id", "") != "after" or g.busy > 0: await get_tree().process_frame
	set_process(false)
	G.chapter = 7
	G.cases["knock"] = -1
	for q: Dictionary in Stakeout.LIST:
		await g.go(q.place, g.get_place(q.place).spots.keys()[0])
		g.ui.fade(0.0, 0.0)
		var id: String = "so_" + q.id
		if not g.place.things.has(id):
			fail("no chair: " + id)
			return
		await g.story.use(id)
		if not G.looked.has(id) or g.busy > 0:
			fail("the stakeout never ended: " + id)
			return
	if "stakefedora" not in G.owned or not Medals.earned("stakeout"):
		fail("nothing to show for thirteen chairs")
		return
	for n in 7: # and every note, with a walk round the block in between
		for k: String in ["pudding", "farm"]:
			await g.go(k, g.get_place(k).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
			for id: String in Notices.LIST:
				if Notices.LIST[id].place == k:
					await g.story.use("nt_" + id)
					if Notices.read(id) != n + 1: fail("nobody's answered: " + id)
	for n in OpenLine.MOM.size():
		await g.go("basement", "room")
		g.ui.fade(0.0, 0.0)
		await g.story.use("nt_mom")
		await g.go("pudding", "hall")
	if Notices.read("mom") != OpenLine.MOM.size(): fail("there's a tray still on the stairs")
	if Notices.settled() < 4 or not Medals.earned("notices"):
		fail("they're still arguing")
		return
	print("ROBOT DONE")
	Game.leave()


## Goes through every drawer in the world, and should come out with every hat.
func _loot() -> void:
	set_process(false)
	G.cases["rustle"] = -1
	G.owned += ["boater", "operator"] # those are won
	var n := 0
	for k: String in ["basement", "pudding", "farm", "east", "mall", "hill", "bunker", "lake", "fair", "under", "con", "ship", "home", "moon", "zib"]:
		await g.go(k, g.get_place(k).spots.keys()[0])
		g.ui.fade(0.0, 0.0)
		for id: String in g.place.things.keys():
			if g.place.things[id].has("kind"):
				await g.story._rummage(id)
				n += 1
	var all := str(Loot.FINDS.keys().filter(func(q: String) -> bool: return not G.finds.has(q)))
	print("DRAWERS ", n, ", hats ", Loot.hats_found(), ", kinds ", G.finds.size(), ", shiny ", Loot.count())
	for h: Array in Loot.HATS:
		if h[3] == "won" and h[0] not in G.owned: # these come from cases
			G.owned.append(h[0])
	if Loot.hats_found() < Loot.HATS.size() - 1 or all != "[]": # the last hat is a trade
		fail("something can't be found: " + all)
		return
	await g.go("lake", g.get_place("lake").spots.keys()[0])
	await g.story.use("thedon")
	if Loot.hats_found() < Loot.HATS.size():
		fail("the Don kept his hat")
		return
	print("ROBOT DONE")
	Game.leave()


func _process(dt: float) -> void:
	if not g.playing or g.story.now.is_empty():
		return
	var id: String = g.story.now.id
	if life and g.busy == 0:
		life = false
		_life()
		return
	if loot and g.busy == 0:
		loot = false
		_loot()
		return
	if air and g.busy == 0:
		air = false
		_air()
	if party:
		party = false
		G.flags["files"] = true
		for c: Dictionary in Cases.LIST:
			G.cases[c.id] = -1
		G.cases["last"] = 0
		G.follow = "last"
	if half > 0:
		G.flags["files"] = true
		var all: Array = Cases.LIST + Chores.LIST
		for i in all.size():
			if i % 4 != half - 1 and all[i].id != "last":
				G.cases[all[i].id] = -1
				G.flags["case_" + all[i].id] = true
				if all[i].id == "diploma": G.flags["diploma"] = true # he's been to school
		half = 0
	if id != last:
		last = id
		stuck = 0.0
		lines = 0
		walked = 0
		if id == until or (id == "after" and not cases and not over):
			print("ROBOT DONE")
			Game.leave()
			return
	stuck += dt
	if stuck > 90.0:
		var where := g.norb.position if g.norb else Vector3.ZERO
		fail("stuck. busy %d, in %s at %s, goal %s, route %s, near '%s', open cases %s" % [g.busy, G.place, where, g.story.goal_id(), g.place.path(g.norb.position, g.place.things[g.story.goal_id()].at) if g.place.things.has(g.story.goal_id()) else [], g.near, Cases.LIST.map(func(c: Dictionary) -> String: return c.id).filter(func(k: String) -> bool: return int(G.cases.get(k, 0)) >= 0)])
		return
	if g.busy > 0 or g.norb == null or g.ui.black.color.a > 0.9:
		return
	if g.hold:
		g.route = PackedVector3Array()
		return
	if not only.is_empty() and (g.story.case_id() == "" or G.follow not in only):
		G.flags["files"] = true
		var more := false
		for k in only:
			if not Cases.next(k).is_empty():
				G.follow = k
				more = true
				break
		if not more:
			print("ROBOT DONE")
			Game.leave()
			return
	var to := g.story.goal_id()
	if cases and id != "pie" and g.story.case_id() == "" and g.story.cases_open():
		for c: Dictionary in Cases.LIST + Chores.LIST:
			if not Cases.next(c.id).is_empty():
				G.follow = c.id
				print("CASE ", c.id)
				break
	if cases and g.story.case_id() != "":
		to = g.story.case_id()
	elif cases and id == "after" and G.did("party"):
		print("ROBOT DONE")
		Game.leave()
		return
	if to != aim:
		aim = to
		stuck = 0.0
	if to == "":
		return
	if film != "":
		if to == "bingodoor" and g.place.things.has(to) and g.norb.position.distance_to(g.place.things[to].at) > 12.0:
			g.norb.position = g.place.nearest_free(g.place.things[to].at + Vector3(0, 0, 4)) # skip the walk across town
		walked += 1
		if not only.is_empty() and g.place.things.has(to) and g.place.things[to].at.distance_to(g.norb.position) > 16.0:
			g.norb.position = g.place.nearest_free(g.place.things[to].at + Vector3(1, 0, 3))
		if walked == 12 or walked == 60:
			set_process(false)
			await snap("walk")
			set_process(true)
			return
	if not g.place.things.has(to):
		if g.place.spots.has(to) and g.route.is_empty():
			g.route = g.place.path(g.norb.position, g.place.spots[to])
		elif not g.place.spots.has(to) and not g.story._busy_enter: # still on the way there
			fail("no such thing: %s in %s" % [to, G.place])
		return
	var q: Dictionary = g.place.things[to]
	if g._in_reach(to) < 90.0:
		if id in ["lecture", "finish"] and to == g.story.goal_id():
			if not Input.is_action_pressed("g_lecture"):
				Input.action_press("g_lecture")
			return
		g.route = PackedVector3Array()
		if id == "photos" and G.place == "pudding" and to == g.story.goal_id():
			g.photo()
		else:
			if not g.story.usable(to):
				fail("not usable: " + to)
			g.use(to)
	elif g.route.is_empty() and "--hurry" in OS.get_cmdline_user_args() and g.can_hurry() and q.at.distance_to(g.norb.position) > 14.0:
		print("HURRY ", to)
		g.hurry(to)
	elif g.route.is_empty():
		g.route = g.place.path(g.norb.position, q.at)
		if g.route.is_empty():
			fail("no way to %s from %s" % [to, g.norb.position])
	if id not in ["lecture", "finish"]:
		Input.action_release("g_lecture")

extends Node
## Plays the whole story by itself: walks to whatever the goal arrow points at and uses it.
## godot --headless --path game --fixed-fps 30 -- --robot [--from=step] [--until=step]
## --saved carries on from the saved game in user://, to try one from an older version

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
var boxed: PackedStringArray = []
var over := false # playing the missions over, one after the other
var half := 0 # --half=1 to 4 plays every fourth case, and takes the others as solved, so that four can share the work
var clumsy := false
var looking := false # --look: what stands in what, wherever he goes
var looked := {}
var boxes: Array = []
var standing_in := {} # who's in what, and for how many frames
var quits := false
var detours := false
var quit_at := {} # every moment he has quit at: once each, or two places in one step send him back and forth for good
var where_on := false # --where
var film := "" # folder for pictures
var lines := 0
var aim := ""
var shots := 0
var walked := 0
var on_case := "" # how much there is to each case: steps walked, doors and buses, words read
var toll := [0.0, 0, 0]
var pace := false # --pace says how long each step of the story takes somebody who reads every line
var pace_of := ""
var news := false
var offered := {} # everything that has had a marker over it, or been in the list, so far
var spent := [0.0, 0.0, 0] # seconds of reading, metres walked, lines
var was_at := Vector3.ZERO
var was_in := ""


func _ready() -> void:
	g = get_parent()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--until="):
			until = a.get_slice("=", 1)
		if a == "--pace":
			pace = true
		if a == "--opening": # a new game opens up a bit at a time, and all the way in the end
			_opening.call_deferred()
		if a == "--news": # what a first time player is told and offered, and when
			news = true
			_tell_news.call_deferred()
		if a == "--cases":
			cases = true
		if a.begins_with("--case="):
			only = a.get_slice("=", 1).split(",")
			cases = true
		if a.begins_with("--box="): boxed = a.trim_prefix("--box=").split(",") # --box=lessons:how1=2 is something he chose in an earlier case, for one that goes on from it
		if a.begins_with("--half="):
			half = int(a.get_slice("=", 1))
		if a == "--air": # every episode of the radio show
			air = true
			cases = true
		if a.begins_with("--life"): # everybody passing, and everything odd
			life = true
			where = a.get_slice("=", 1).split(",") if "=" in a else PackedStringArray()
			cases = true
		if a == "--where": where_on = true
		if a == "--clumsy": clumsy = true
		if a == "--look": looking = true
		if a == "--quits": quits = true
		if a == "--detours": detours = true
		if a == "--ways": ways = true
		if a.begins_with("--monkey="): _monkey.call_deferred(int(a.get_slice("=", 1)))
		if a == "--tips": # the red phone
			_tips.call_deferred()
		if a.begins_with("--level="): # how hard he likes it
			Settings.level = int(a.get_slice("=", 1))
		if a == "--daily": # weeks of the calendar, and everything only he would do
			_daily.call_deferred()
		if a.begins_with("--extra="): # the test in one file of extras/
			_extra.call_deferred(a.get_slice("=", 1))
		if a == "--petty": # the Sheriff's drawer
			_petty.call_deferred()
		if a == "--chairs": # every stakeout
			_chairs.call_deferred()
		if a.begins_with("--second"): # the second time around. --second=goose picks what's different
			_second.call_deferred(a.get_slice("=", 1) if "=" in a else "")
		if a == "--again": # every mission, from its page in The Files, a second time
			over = true
			_again.call_deferred()
		if a == "--weather": # all of it, everywhere, and what everybody says about it
			_weather.call_deferred()
		if a == "--web": # the whole internet
			_web.call_deferred()
		if a == "--dreams": # every dream
			_dreams.call_deferred()
		if a.begins_with("--dream="):
			_dreams.call_deferred(a.get_slice("=", 1))
		if a == "--loot": # every drawer there is
			loot = true
			cases = true
		if a.begins_with("--sweep"): # every stop of every case, from every step of the story. --sweep=2/4 does a quarter of it
			_sweep.call_deferred(a.get_slice("=", 1) if "=" in a else "1/1")
		if a == "--lost": _lost.call_deferred()
		if a.begins_with("--in="): # --in=hill,under films only there
			where = a.get_slice("=", 1).split(",")
		if a.begins_with("--stops"): # with --film: one picture at every stop of every case. --stops=2/4 for a quarter
			_stops.call_deferred(a.get_slice("=", 1) if "=" in a else "1/1")
		if a == "--fumble": # every small game in a case, played badly
			_fumble.call_deferred()
		if a == "--party": # straight to the last case
			cases = true
			party = true
		if a.begins_with("--film="):
			film = a.get_slice("=", 1)
			RenderingServer.render_loop_enabled = false


func _second(way: String) -> void:
	Plus.begin({"owned": G.owned.duplicate()})
	G.extra.plus["way"] = way


## Something is on screen that a player would read. With --film, take its picture.
func seen(what: String) -> void:
	lines += 1
	if film == "" or life_on or (what == "say" and lines % 5 != 2 and not where_on):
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


## A new game: never too much at once, and nothing left out in the end.
func _opening() -> void:
	set_process(false)
	while g.busy > 0 or g.norb == null or g.story._busy_enter: await get_tree().process_frame
	var s := g.story
	if not Pace.new_game(): fail("this isn't a new game")
	G.flags["files"] = true
	await _trash()
	var most := 0
	for i in s.steps.size():
		if s.steps[i].has("aside") or s.steps[i].get("hero", "Norb") != "Norb": continue
		G.step = i
		s.now = s.steps[i]
		var had := G.chapter
		G.chapter = s.chapter()
		G.flags["case_pie"] = i > 1
		if i > 1: G.cases["pie"] = -1
		Pace.look_round(s, G.chapter > had)
		most = maxi(most, _fresh().size())
		if i == 1 and (_fresh().size() > 5 or Pace.open("lair") or Pace.open("shop") or Pace.open("blade")): fail("too much at the start: %s" % [_fresh()])
		if s.steps[i].id == "after": break
	if most > 24: fail("%d new cases at once" % most)
	var line: Array = Pace.news().keys().filter(func(id: String) -> bool: return not Pace.open(id) and Pace.in_turn(Pace.news()[id])) # what waits its turn comes one at a time, and all of it does
	G.place = "pudding"
	for i in line.size():
		var had := Pace.sub("on").size()
		Pace._next_one(s)
		Pace._next_one(s)
		if Pace.sub("on").size() != had + 1: fail("%d new things in town at once" % (Pace.sub("on").size() - had))
		G.seconds += Pace.APART + 1.0
	for id: String in Pace.news():
		if not Pace.open(id): fail("never told about " + id)
	var was: Dictionary = G.cases # it's what he's found that opens the last one, and not how much he's closed
	G.cases = {"bingo": -1}
	for c: Dictionary in Cases.LIST:
		if not Story.ENDS.has(c.id): G.cases[c.id] = -1
	G.cases.erase("last")
	if s._enough(): fail("The Board comes from cases that have nothing to do with it")
	for k: String in Story.ENDS.keys().slice(0, Story.ENOUGH): G.cases[k] = -1
	if not s._enough(): fail("%d loose ends aren't enough for The Board" % s.ends().size())
	G.cases.erase(Story.ENDS.keys()[0]) # one short, so what's left has got a red pin, and could be opened
	if s._enough() or s.pinned().is_empty() or s.pinned().any(func(k: String) -> bool: return not Story.ENDS.has(k)): fail("the red pins are in %s" % [s.pinned()])
	G.cases = was
	var n := 0
	G.cred = 500 # everybody's heard of him
	Extras.box("office")["mine"] = 1
	for party in 2: # and every case turns up, whatever he does first
		while not (_fresh().is_empty() and Clients.due().is_empty() and PhoneIn.job().is_empty()) and n < 500:
			for c: Dictionary in [Clients.due(), PhoneIn.job()]: if not c.is_empty(): Clients.sub("known")[c.id] = 1 # they've knocked, or they've called
			if not _fresh().is_empty(): G.cases[_fresh().pick_random()] = -1
			Pace.look_round(s)
			n += 1
		if party == 0: # the last one's at The Board. Some of them only come after it
			if not s._enough(): fail("he never goes to The Board")
			G.cases["last"] = -1
			Pace.look_round(s)
	for c: Dictionary in Cases.LIST:
		if int(G.cases.get(c.id, 0)) >= 0: fail("never turns up: " + c.id)
	print("%d cases, %d at once at most" % [n + 1, most])
	print("ROBOT DONE")
	Game.leave()


## The very first chore, during the very first case: with Mom's chart read, whichever can he's at, followed or not.
func _trash() -> void:
	var was := [G.cases.duplicate(), G.follow, G.points, G.looked.duplicate()]
	G.flags["files"] = true
	g.story.now = g.story.steps[g.story.index("pie")]
	G.looked["chart"] = true
	await g.go("pudding", "porch")
	for can: String in ["normbin", "x_bin_67_334"]:
		for follow: String in ["pie", "c_trash"]:
			G.cases.erase("c_trash")
			G.follow = follow
			if g.story.verb(can) != "Take the trash out": fail("%s says %s, following %s" % [can, g.story.verb(can), follow])
			await g.story._use(can)
			if int(G.cases.get("c_trash", 0)) != -1: fail("the trash is still there: %s, following %s" % [can, follow])
			if follow == "pie" and G.follow != "pie": fail("the trash made him forget the pie")
	G.cases = was[0]; G.follow = was[1]; G.points = was[2]; G.looked = was[3]


func _fresh() -> Array:
	return Cases.LIST.map(func(c: Dictionary) -> String: return c.id).filter(func(k: String) -> bool: return Cases.is_open(k) and int(G.cases.get(k, 0)) == 0)


func _tell_news() -> void:
	while g.ui == null: await get_tree().process_frame
	g.ui.toasts.child_entered_tree.connect(func(p: Node) -> void: print("  NEWS %4.0f s [%s]" % [G.seconds, " / ".join(p.find_children("*", "Label", true, false).map(func(l: Label) -> String: return l.text))]))


## Everything on offer that wasn't before: cases, and markers in the place he's in.
func _offers(id: String) -> void:
	var l: Array = []
	for c: Dictionary in Cases.LIST + Chores.LIST:
		if g.story.cases_open() and Cases.is_open(c.id) and int(G.cases.get(c.id, 0)) >= 0 and not offered.has(c.id): l.append(c.id)
	var up: Array = g.place.things.keys().filter(func(q: String) -> bool: return g.story.wants(q))
	for q: String in up:
		if not offered.has(G.place + q): l.append("!" + q)
	for q: String in l: offered[q if not q.begins_with("!") else G.place + q.substr(1)] = 1
	print("  OFFER %4.0f s %s in %s: %d markers up. New: %s" % [G.seconds, id, G.place, up.size(), ", ".join(l)])


## How much there is to read, and how long that takes.
func count(words: String) -> void:
	toll[2] += words.split(" ").size()
	if pace:
		spent[0] += words.length() * 0.06
		spent[2] += 1


## Who's talking, where they are, and what they're next to. --where writes it all down.
func said(who: String, p: Person, words: String) -> void:
	if not where_on or g.place == null: return
	var c: String = g.story._doing + " " + g.story.case_id()
	var line := "WHERE\t%s\t%s\t%.1f\t%s\t" % [c, g.place.key, G.hour, who]
	if p == null: line += "-"
	else:
		line += "%.1f,%.1f %s %dm r%d by %s" % [p.position.x, p.position.z, p.pose, roundi(p.position.distance_to(g.norb.position)), g.place.room_of(p.position), ",".join(_by(p))]
	print(line, "\t", words.replace("\n", " / "))


## What's within reach of somebody, nearest first. A star is what they're turned to.
func _by(p: Person) -> Array:
	var l: Array = []
	for id: String in g.place.things:
		var q: Dictionary = g.place.things[id]
		if q.get("person") == p: continue
		var d: float = Vector2(q.at.x - p.position.x, q.at.z - p.position.z).length()
		if d < 2.0: l.append([d, id + ("*" if p.facing().dot((q.at - p.position).normalized()) > 0.6 else "")])
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
	return l.slice(0, 3).map(func(q: Array) -> String: return q[1])


func fail(why: String) -> void:
	print("ROBOT FAILED at ", g.story.now.get("id", "?"), ": ", why)
	Game.leave(1)


## A player can open any case at any point in the story. So at every step, for every stop of every case that is
## open then: is the thing (or person) there, can he walk to it, does it answer, and does the arrow lead to it?
func _sweep(share: String) -> void:
	set_process(false)
	while g.busy > 0 or g.norb == null or g.story._busy_enter: await get_tree().process_frame
	var bad := {}
	var tried := 0
	for i in g.story.steps.size():
		var s: Dictionary = g.story.steps[i]
		g.story.jump(s.id)
		g.story.now = s
		G.chapter = g.story.chapter()
		if s.has("hour"): g.set_hour(s.hour, true)
		for f: String in s.get("need", []): G.flags.erase(f) # or the story goes on by itself, with him in the middle of this
		G.flags["files"] = true
		G.hero = s.get("hero", "Norb")
		g.guards.clear()
		if G.hero == "Norb" and s.place in ["ship", "bunker", "audit"]:
			await g.go(s.place, s.get("spot", s.get("back", g.get_place(s.place).spots.keys()[0])))
		if i % int(share.get_slice("/", 1)) == int(share.get_slice("/", 0)) - 1 and G.hero == "Norb" and g.story.cases_open() and not s.has("aside"):
			var ways := {}
			var by := {} # the place: [case, which stop]
			for c: Dictionary in Cases.LIST + Chores.LIST:
				for k: String in c.get("needs", []): G.cases[k] = -1
				if Cases.is_open(c.id):
					for n in c.stops.size() + (0 if c.has("chore") else 1):
						var at: String = (c.stops[n] if n < c.stops.size() else c).get("place", "pudding")
						by[at] = by.get(at, []) + [[c.id, n]]
			for at: String in by:
				G.follow = by[at][0][0]
				var kept: Variant = G.cases.get(G.follow) # solved, maybe, for the sake of another one
				var put_back := func(id: String) -> void:
					if kept == null: G.cases.erase(id)
					else: G.cases[id] = kept
				G.cases[G.follow] = by[at][0][1]
				await g.go(s.place, g.story._door_of(s.place) if s.place not in ["audit"] else "door")
				if g.story.case_id() == "": # it says so in The Files
					ways[at] = true
					put_back.call(G.follow)
					continue
				for hop in 7:
					if G.place == at: break
					var to := g.story.case_id()
					if not g.place.things.has(to):
						bad["%s: no way on from %s to %s (%s)" % [s.id, G.place, at, to]] = 1
						break
					if s.get("on", {}).has(to): break # the story goes first, and goes on
					var was := G.place
					await g.story.use(to)
					if G.place == was:
						bad["%s: the arrow in %s to %s is at %s, which won't take him" % [s.id, was, at, to]] = 1
						break
				if G.place != at:
					put_back.call(G.follow)
					continue
				put_back.call(G.follow)
				var from := g.norb.position
				for q: Array in by[at]:
					var c := Cases.find(q[0])
					var had: Variant = G.cases.get(q[0])
					G.cases[q[0]] = q[1]
					G.follow = q[0]
					if Tonight.WORDS.has(q[0]) or q[1] > 0 and (q[0] in ["ch10", "knock", "solder", "hangup", "crunch", "todd", "spook", "room6", "steady", "over", "ls1", "ls2", "ls3", "onestar"]): # somebody turns up
						g.story.people(at)
						await get_tree().process_frame
					if g.story.case_wait(q[0]) != "": continue # and it says so
					if q[1] == 0 and not Cases.is_open(q[0]): continue # one that waits till enough others are closed, and these come and go in here
					var id := g.story.case_id()
					var what := "%s, stop %d (%s in %s)" % [q[0], q[1], id, at]
					tried += 1
					if not g.place.things.has(id): bad["%s: nobody there: %s" % [s.id, what]] = 1
					elif not g.story.usable(id): bad["%s: not usable: %s" % [s.id, what]] = 1
					else:
						if g.story.case_at(id) != q[0]: bad["%s: answers to %s: %s" % [s.id, g.story.case_at(id), what]] = 1
						WeeHours.settle(g) # whoever it is has come back in
						Keys._look(g.story, g.place) # and he's on it, so whatever it's behind is open
						var was := g.hour
						_waits(id)
						var way := g.place.path(from, g.place.things[id].at)
						if way.is_empty() or (way[-1] - g.place.things[id].at).length() > g.place.things[id].reach + 0.8: bad["%s: can't walk to %s" % [s.id, what]] = 1
						if g.hour != was: g.set_hour(was, true)
					if had == null: G.cases.erase(q[0])
					else: G.cases[q[0]] = had
			print("SWEPT ", s.id, " ", by.keys(), " not from here: ", ways.keys())
		if s.id == "after": break
	for l: String in bad: print("BAD ", l)
	print("%d stops tried" % tried)
	if not bad.is_empty():
		fail("%d things wrong" % bad.size())
		return
	print("ROBOT DONE")
	Game.leave()


## It's shut for the night: he waits at the door till it opens.
func _waits(to: String) -> bool:
	var shut := AfterHours.opens(AfterHours.behind(g.place, to))
	if shut < 0.0: return false
	Hours.skip(g, shut)
	AfterHours.settle(g)
	return true


## Wherever a bus or a road can take him in the middle of something, there must be a way back to it.
func _lost() -> void:
	set_process(false)
	while g.busy > 0 or g.norb == null or g.story._busy_enter: await get_tree().process_frame
	var bad := 0
	var tried := 0
	for s: Dictionary in g.story.steps:
		if s.get("hero", "Norb") != "Norb" or s.has("tick") or s.has("horde"): continue
		g.story.jump(s.id)
		if G.step < g.story.index("board"): continue # no bus before that
		g.story.now = s
		G.chapter = g.story.chapter()
		for f: String in s.get("need", []): G.flags.erase(f)
		G.flags["files"] = true
		G.flags["diploma"] = true
		G.follow = ""
		g.guards.clear()
		var a: Variant = s.get("at", "")
		if a is Callable:
			await g.go(s.place, g.story._door_of(s.place))
			a = a.call()
		if a == "": continue
		var there: String = a.get_slice(":", 0) if ":" in a else s.place
		if there not in ["pudding", "basement", "farm", "east", "mall", "hill", "lake", "fair", "school", "up_town"]: continue

		for from: String in ["pudding", "farm", "east", "mall", "hill", "lake", "fair", "school", "up_town"]:
			if from == there: continue
			await g.go(from, g.story._door_of(from))
			tried += 1
			var been := from
			for hop in 6:
				if G.place == there: break
				var to := g.story.goal_id()
				var was := G.place
				var waited := 0
				if g.place.things.has(to): g.story.use(to)
				while waited < 900 and (g.busy > 0 or waited < 3):
					await get_tree().process_frame
					waited += 1
				if waited == 900: print("LOST? %s: %s in %s never ends" % [s.id, to, was])
				g.busy = 0
				if G.place == was: break
				been += ", " + G.place
			if g.story.now != s:
				print("LOST? %s from %s: went on to %s" % [s.id, from, g.story.now.get("id", "")])
				g.story.now = s
			elif G.place != there:
				bad += 1
				print("LOST %s: no way back to %s: %s, by %s" % [s.id, there, been, g.story.goal_id()])
	print("LOST: %d ways tried, %d bad" % [tried, bad])
	if bad > 0: fail("there's no way back")
	else:
		print("ROBOT DONE")
		Game.leave()


## What a player sees as he gets to each stop: the thing, and what the button would do.
func _stops(share: String) -> void:
	set_process(false)
	while g.busy > 0 or g.norb == null or g.story._busy_enter: await get_tree().process_frame
	G.flags["files"] = true
	var by := {}
	var i := 0
	for c: Dictionary in Cases.LIST + Chores.LIST:
		for k: String in c.get("needs", []):
			G.cases[k] = -1
			G.flags["case_" + k] = true
		for n in c.stops.size() + (0 if c.has("chore") else 1):
			var at: String = (c.stops[n] if n < c.stops.size() else c).get("place", "pudding")
			by[at] = by.get(at, []) + [[c.id, n]]
	for at: String in by:
		if not where.is_empty() and at not in where: continue
		await g.go(at, g.story._door_of(at))
		g.ui.fade(0.0, 0.0)
		for q: Array in by[at]:
			i += 1
			if i % int(share.get_slice("/", 1)) != int(share.get_slice("/", 0)) - 1: continue
			G.cases[q[0]] = q[1]
			G.follow = q[0]
			g.story.people(at)
			var id := g.story.case_id()
			if not g.place.things.has(id):
				print("MISSING %s at %s stop %d" % [id, q[0], q[1]])
				continue
			var way := g.place.path(g.norb.position, g.place.things[id].at) # walk up to it, and stop as soon as it can be used
			for p: Vector3 in way:
				g.norb.position = p
				g.norb.face_to(g.place.things[id].at)
				if g._in_reach(id) < 0.4: break
			g.place.enter(g.norb.position)
			G.cases[q[0]] = q[1]
			for f in 20: await get_tree().process_frame
			if g.near != id: print("NEAR %s, not %s, at %s stop %d" % [g.near, id, q[0], q[1]])
			await snap("%s-%s-%d" % [at, q[0], q[1]])
			G.cases[q[0]] = -1 if (Cases.LIST + Chores.LIST).any(func(c: Dictionary) -> bool: return q[0] in c.get("needs", [])) else 0
	print("ROBOT DONE")
	Game.leave()


## --monkey=7: ten minutes of somebody's cat on the controller, a different cat for every number. It mustn't get stuck, or break anything.
func _monkey(which: int) -> void:
	set_process(false)
	while g.busy > 0 or g.norb == null or g.story._busy_enter: await get_tree().process_frame
	seed(which)
	var at := "" # --at=up_town: a cat with money, that's let loose there, and keeps being put back. --at=here: wherever it is
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--at="): at = a.get_slice("=", 1)
	if at != "": Purse.earn(g, 300)
	g.robot = false # it all takes as long as it takes
	var ways := ["g_up", "g_down", "g_left", "g_right"]
	var rest := ["g_use", "g_use", "g_use", "g_back", "g_bag", "g_board", "g_photo", "g_torch", "g_map", "g_sneak", "g_run", "g_lecture", "g_next", "g_prev", "g_pause", "g_near", "g_farther"]
	var still := 0
	var been := {}
	for n in 30 * 600:
		await get_tree().process_frame
		if g.norb: been[G.place] = 1
		var top: Node = g.ui.over.get_child(-1) if g.ui.over.get_child_count() > 0 else null
		if top is Mini.Menu: # the cat stays
			top.rows = top.rows.filter(func(q: Array) -> bool: return not q[0] is String or q[0] not in ["Quit", "Title screen"])
			top.at_ = mini(top.at_, top.rows.size() - 1)
		if at != "" and g.busy == 0 and top == null and n % 100 == 0 and g.place and g.norb and not g.place.things.is_empty():
			if at != "here" and G.place != at and g.story.cases_open(): await g.go(at, g.get_place(at).spots.values()[0])
			var t: Dictionary = g.place.things[g.place.things.keys().pick_random()]
			var p := g.place.path(g.norb.position, g.place.nearest_free(t.at))
			if not p.is_empty(): g.norb.position = p[-1]
		if n % 7 == 0 and (at == "" or n % 100 > 70 or top != null):
			for a: String in ways: Input.action_release(a)
			_press(ways.pick_random(), randf() < 0.8)
		if n % 5 == 0:
			var a: String = rest.pick_random()
			_press(a, true)
			_press.call_deferred(a, false)
		if n % 1500 == 1499: # it pulls the cable out, or walks across another window
			Controls.pad = true
			if n % 3000 == 1499: Input.joy_connection_changed.emit(0, false)
			else: g._notification(NOTIFICATION_APPLICATION_FOCUS_OUT)
			if g.playing and not get_tree().paused: fail("the controller went, and it carried on, in %s" % G.place)
		still = still + 1 if g.busy > 0 and top == null and not g.ui.talk.visible and not get_tree().paused else 0
		if still > 30 * 45:
			fail("the cat's stuck in %s, busy %d, after %d s" % [G.place, g.busy, n / 30])
			return
	print("places: %s, step %s, %d finds" % [", ".join(been.keys()), G.step_id, G.finds.size()])
	print("ROBOT DONE")
	Game.leave()


func _press(a: String, down: bool) -> void:
	var e := InputEventAction.new()
	e.action = a
	e.pressed = down
	Input.parse_input_event(e)


## With --detours, he's off on a mission from every point of the story that allows it, and back again. A step may have set
## something going as it began, that it can't be finished without: Brad, nodding off, wasn't being waited for any more.
func _detour() -> void:
	Input.action_release("g_lecture")
	var s := g.story
	G.flags["resume"] = s.now.id
	G.flags["resume_at"] = G.place
	G.flags["resume_hour"] = G.hour
	G.step = s.index("gt_crumbs")
	s.now = s.steps[G.step] # only as far as whatever's waiting needs, to see that he's gone
	await g.go("plant", "door")
	for i in 40: await get_tree().process_frame
	s.come_back()
	G.step += 1
	await s._enter()


## With --quits, he goes back to the title after everything he does, and carries on from the save. Nothing may be lost.
func _quit() -> void:
	var was := [G.step_id, G.place, G.flags.duplicate(), G.items.duplicate(), g.story.cases_open(), g.norb.position]
	Input.action_release("g_lecture")
	G.save(true)
	g.title()
	for i in 3: await get_tree().process_frame
	g._continue()
	var n := 0
	while g.busy > 0 or g.norb == null or g.story._busy_enter:
		await get_tree().process_frame
		n += 1
		if n > 30 * 90:
			fail("carrying on never ends, in %s" % was[1])
			return
	if G.step_id == was[0] and G.place != was[1]: print("QUIT %s: was in %s, came back to %s" % [was[0], was[1], G.place])
	if G.step_id == was[0] and was[4] and G.place == was[1] and g.norb.position.distance_to(was[5]) > 1.5: print("QUIT %s: %.1f away, in %s" % [was[0], g.norb.position.distance_to(was[5]), G.place])
	for f: String in was[2]:
		if was[2][f] and not G.flags.get(f, false): print("QUIT %s: lost %s" % [was[0], f])
	for i: String in was[3]:
		if i not in G.items: print("QUIT %s: lost the %s" % [was[0], i])


## Somebody who presses everything, and understands nothing. He mustn't get stuck in a case.
func _fumble() -> void:
	set_process(false)
	while g.busy > 0 or g.norb == null or g.story._busy_enter: await get_tree().process_frame
	var games := {}
	for c: Dictionary in Cases.LIST + Chores.LIST:
		for s: Dictionary in c.stops:
			if s.has("mini"): games[s.mini] = s.mini
			elif s.has("play"): games[s.play.title] = s.play
			if s.has("find"): games["find " + c.id] = s.find
	for k: String in Finds.SETS: games["finds:" + k] = "finds:" + k
	var bad := 0
	var mean := ["g_use", "g_left", "g_right", "g_up", "g_down", "g_back"]
	for k: String in games:
		for way: String in ["mashing"]:
			var m: Mini = Finds.make(games[k]) if games[k] is Dictionary and games[k].has("kind") else Mini.Timing.new(games[k]) if games[k] is Dictionary else Chores.play(games[k])
			g.lock()
			g.ui.over.add_child(m)
			var over := [false, 0.0]
			m.over.connect(func(s: float) -> void: over[0] = true; over[1] = s)
			var n := 0
			seed(k.hash())
			while not over[0] and n < 30 * 80:
				if n == 30 * 60: m.robot = true # he gives up, and skips it from the pause page
				if way == "mashing" and n % 5 == 0:
					for a: String in mean:
						var e := InputEventAction.new()
						e.action = a
						e.pressed = randf() < (0.35 if a != "g_back" else 0.0)
						Input.parse_input_event(e)
				await get_tree().process_frame
				n += 1
			print("%s %s: %s after %d s, %.2f" % [k, way, ("over" if n < 30 * 60 else "skipped") if over[0] else "STILL GOING", n / 30.0, over[1]])
			if way == "mashing":
				for a: String in mean: Input.action_release(a)
				if not over[0]: bad += 1
			m.queue_free()
			g.loose()
			await get_tree().process_frame
	if bad > 0:
		fail("%d small games never end" % bad)
		return
	print("ROBOT DONE")
	Game.leave()


## With --clumsy, every small game on the way is played by somebody who presses everything. After a minute he gives up, and
## skips it from the pause page.
## With --ways, he plays none of it: he presses back, and skips it, the way somebody would who's had enough. It has to let him.
var ways := false
func way_out(m: Mini) -> void:
	var what := "%s, in %s" % [(m.get_script() as Script).resource_path.get_file() + " " + str(m.o.get("title", m.o)).left(60), G.step_id]
	for i in 45: await get_tree().process_frame
	if not is_instance_valid(m) or m.ended: return
	var was := m
	_press("g_back", true)
	await get_tree().process_frame
	_press("g_back", false)
	for i in 5: await get_tree().process_frame
	if not is_instance_valid(was) or was.ended: return # it does that by itself
	if not get_tree().paused: # it has another use for it
		g.pause()
		print("WAYS back does something else in " + what)
	var menu := g.ui.over.get_child(-1) as Mini.Menu
	var row: Array = menu.rows.filter(func(q: Array) -> bool: return q[0] is String and q[0] == "Skip this bit") if menu else []
	if row.is_empty(): return fail("no way out of " + what)
	row[0][1].call()
	for i in 30 * 90:
		await get_tree().process_frame
		if not is_instance_valid(was) or was.ended: return
	fail("skipping it does nothing: " + what)


func flail(m: Mini) -> void:
	var what: String = "during %s," % G.step_id + " " + str(m.o.get("title", ""))
	var keys := ["g_use", "g_left", "g_right", "g_up", "g_down"]
	var n := 0
	var score := [-1.0]
	m.over.connect(func(s: float) -> void: score[0] = s)
	while is_instance_valid(m) and score[0] < 0.0:
		stuck = 0.0 # it's got a clock of its own
		if n == 30 * 60: m.robot = true
		if n == 30 * 120:
			fail("a small game never ends: " + what)
			return
		if n % 5 == 0:
			for a: String in keys:
				var e := InputEventAction.new()
				e.action = a
				e.pressed = randf() < 0.35 and n < 30 * 60
				Input.parse_input_event(e)
		await get_tree().process_frame
		n += 1
	for a: String in keys: Input.action_release(a)
	stuck = 0.0 # he's getting nowhere, but he's getting there: at the swap meet it can take a few goes
	print("CLUMSY %s: %s after %d s, %.2f" % [what, "over" if n < 30 * 60 else "skipped", n / 30.0, score[0]])


## Every kind of weather in every place that has any.
func _weather() -> void:
	set_process(false)
	while g.busy > 0 or g.place == null: await get_tree().process_frame
	for q: Array in Gossip.LIST: # and what everybody says about the rest of it
		if Cases.find(q[1]).is_empty() or not (Cast.look(q[0]) as Dictionary).size() > 0: fail("gossip about " + q[1])
		await g.talk(q[2])
	G.cases["forecast"] = -1
	for kind: String in ["rain", "storm", "fog", "nuggets"]:
		var said := 0
		for where: String in Weather.PLACES:
			Weather.force = kind
			var plan := Places.make(where) # only to see where he can stand
			var spot: Variant = plan.spots.values()[0]
			plan.free()
			await g.go(where, spot, 45.0, true)
			for i in 330: await get_tree().process_frame # eleven seconds
			if g.weather.kind != kind or g.weather.amount < 0.9:
				fail("no %s in %s" % [kind, where])
				return
			var up := g.place.folk.values().filter(func(p: Person) -> bool: return p.has_node("brolly")).size()
			if kind == "rain" and where == "pudding" and (up == 0 or not g.norb._head.has_node("bag")):
				fail("nobody minds the rain in %s" % where)
				return
			Weather.force = ""
			G.special = "none" # and it stops
			for i in 240: await get_tree().process_frame
			G.special = ""
			if g.weather.kind != "":
				fail("the %s in %s won't stop" % [kind, where])
				return
		g.weather.kind = kind
		g.weather.amount = 1.0
		for who: String in Weather.TALK[kind]:
			await g.talk(Weather.TALK[kind][who])
			said += 1
		g.weather.amount = 0.0
		g.weather.kind = ""
		print("WEATHER ", kind, " ", said)
	print("ROBOT DONE")
	Game.leave()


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
	if n != Story.ASIDES.size() + Extras.lists("ASIDES").size() - 1: # nobody gets a second first go at the last case
		fail("only %d missions" % n)
		return
	G.cases["tenth"] = -1
	for k in 4: # and four goes on the mat
		await Study.stand(g.story)
		while G.flags.has("resume") or g.busy > 0 or g.story.now.id != "after": await get_tree().process_frame
		print("MAT ", k, " ", G.place)
	print("ROBOT DONE")
	Game.leave()


## All of The Basement Hour, one after the other, and every station on the dial.
func _air() -> void:
	set_process(false)
	G.flags["heard"] = true
	for k: String in ["deadair", "squeeze", "forecast"]:
		G.cases[k] = -1
	for s: Dictionary in OnAir.SHOWS:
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
		if g.busy > 0: fail("he's stuck at the microphone after " + s.id)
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
			for b: Array in Websites.flat(Net.page(id).b):
				if b[0] == "a" and (b[2] as String).begins_with("play:"):
					if Net.play(b[2].substr(5)).get_script() == Mini: fail("no such game: " + b[2])
				elif b[0] == "a" and not (b[2] as String).begins_with("do:") and "404" in Net.page(b[2]).url: fail("a dead link on %s: %s" % [id, b[2]])
				if b[0] == "pic":
					pics[b[1]] = 1
	for way in 3: # every chat, with the first, second and third thing he could say
		for q: String in G.looked.keys():
			if q.begins_with("im_"): G.looked.erase(q)
		for t: Array in Net.TALKS: G.flags.erase("case_" + (t[2] as String).trim_prefix("+"))
		for ch in 9: # and once more with every case closed, for what they say about those
			G.chapter = mini(ch, 7)
			if ch == 8: for t: Array in Net.TALKS: if (t[2] as String).begins_with("+"): G.flags["case_" + (t[2] as String).substr(1)] = true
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


## Years of pages: each has one answer, and takes all three clues to find it. Then he plays a month of them. Then every
## way there is to close a case, and everything that only one sort of Norb would notice.
func _daily() -> void:
	set_process(false)
	Blocking.by_hand = true
	while g.busy > 0 or g.norb == null or g.story._busy_enter: await get_tree().process_frame
	var all := ["pudding", "farm", "east", "mall", "hill", "lake", "fair"]
	var by := {}
	for n in 1500:
		var d := Time.get_date_string_from_unix_time(1798070400 + n * 86400)
		var q := Daily.deal(d, all if n % 2 else ["pudding"])
		if str(q) != str(Daily.deal(d, all if n % 2 else ["pudding"])): fail("two different " + d)
		by[q.who] = by.get(q.who, 0) + 1
		var l: Array = q.line.map(Daily.who)
		if q.who not in q.line or Daily._left(l, Daily.who(q.who), q.clues) != 1 or Daily._left(l, Daily.who(q.who), q.clues.slice(0, 2)) < 2:
			fail("a bad page for " + d)
			return
	if by.size() != Daily.WHO.size(): fail("somebody never does it: %s" % by)
	for q: Array in Daily.SPOTS:
		if not g.get_place(q[0]).things.has(q[1]): fail("nothing called %s in %s" % [q[1], q[0]])
	for k: Array in Traits.LIST:
		if not Ways.HOW.has(k[0]) or not Ways.SAW.has(k[0]) or not Daily.NOSE.has(k[0]): fail("no way for " + k[0])
	for k: String in Traits.JOBS:
		if not Ways.HOW.has(k) or not Daily.NOSE.has(k): fail("no way for " + k)
	G.flags["files"] = true
	for p: String in all: G.flags["been_" + p] = true
	var rounds := Daily.PAGES.size() * 2
	for n in rounds:
		Daily.today_ = Time.get_date_string_from_unix_time(1798070400 + n * 86400)
		G.traits = [Traits.LIST[n % 16][0]]
		await g.go("basement", "room")
		if not Daily.fresh():
			fail("no page for " + Daily.today_)
			return
		await g.story.use("daycal")
		for i in 4:
			var at := Cases.next("daily")
			if at.is_empty():
				fail("the page went nowhere: " + Daily.today_)
				return
			await g.go(at.place, g.get_place(at.place).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
			if not g.place.things.has(at.at) or g.story.case_at(at.at) != "daily" and i < 3:
				fail("nothing to look at on %s: %s in %s" % [Daily.today_, at.at, at.place])
				return
			await g.story.use(at.at)
		if Daily.on() or Daily.done() != n + 1:
			fail("it won't close: " + Daily.today_)
			return
		G.save(true)
		G.restore()
	if G.daily.pages.size() != Daily.PAGES.size(): fail("only %d pages in two rounds" % G.daily.pages.size())
	for n in 6: # and old ones, from the pile
		await g.go("basement", "room")
		await g.story.use("daycal")
		if not Daily.on() or G.daily.day == Daily.today_: fail("nothing in the pile")
		G.save(true)
		G.restore()
		for i in 4:
			var at := Cases.next("daily")
			await g.go(at.place, g.get_place(at.place).spots.keys()[0])
			g.ui.fade(0.0, 0.0)
			await g.story.use(at.at)
		if Daily.on() or Daily.done() != rounds or int(G.daily.old) != n + 1 or Daily.fresh(): fail("the old one won't close")
	Daily.today_ = ""
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var closed := 0
	for k: String in Ways.HOW:
		for i in Ways.HOW[k][1].size():
			G.looked = {}
			G.skills = {}
			G.traits = [k] if not Traits.find(k).is_empty() else []
			G.looks["job"] = k if k in Traits.JOBS else ""
			if G.traits.is_empty() and G.looks.job == "": G.skills[k] = Traits.need(Ways.SKILL)
			G.looked["wayused_" + k] = i
			if Ways.pick(Cases.find("pie")) != k:
				fail("he never thinks of " + k)
				return
			await g.play(Cases.Files.new())
			g.lock()
			await Ways.solve(g.story, Cases.find("pie"))
			g.hush()
			g.loose()
			if Ways.note("pie") == "": fail("not written down: " + k)
			closed += 1
		G.looked = {}
		for i in Ways.SAW.get(k, []).size() * 40: Ways.aside(g.story, "tip", i)
		if int(G.looked.get("saw_" + k, 0)) != Ways.SAW.get(k, []).size(): fail("he didn't see it all: " + k)
	print("%d ways to close a case" % closed)
	print("ROBOT DONE")
	Game.leave()


## The test one feature brought along with it.
func _extra(which: String) -> void:
	set_process(false)
	Blocking.by_hand = true
	while g.busy > 0 or g.place == null: await get_tree().process_frame
	await load("res://extras/%s.gd" % which).call("robot", g)
	print("ROBOT DONE")
	Game.leave()


## Every crime in the Sheriff's drawer, the way anybody would work it out: from the notebook. And a great many deals, to see that they all can be.
func _petty() -> void:
	set_process(false)
	Blocking.by_hand = true
	while g.busy > 0 or g.place == null: await get_tree().process_frame
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	for i in 6000:
		var lv := 1 + i % 3
		var c := Petty.deal(Petty.CRIMES[i % Petty.CRIMES.size()][0], lv, i % 7 == 0, rng)
		var s := Petty.suspects(c)
		if c.by == Petty.OWN.get(c.id, "nobody"): fail("they did it to themselves: %s" % c)
		if s != ([c.by] if c.by != "" else []):
			fail("nobody could work this out: %s" % c)
			return
		var fit: Array = c.them.filter(func(w: String) -> bool: return Petty.fits(c, w))
		var loose: Array = c.them.filter(func(w: String) -> bool: return not Petty.backed(c, w))
		if c.by != "" and (fit.size() != lv or loose.size() != (2 if lv == 3 else 1)) or c.by == "" and not (fit.is_empty() and loose.is_empty()):
			fail("too easy, or too hard: %s" % c)
			return
		for w: String in c.them:
			if Petty.alibi(c, w).contains("{"): fail("alibi: " + Petty.alibi(c, w))
	G.special = ""
	for c: Dictionary in Cases.LIST + Chores.LIST: G.cases[c.id] = -1 # somebody else might want the cabinet
	for n in Petty.CRIMES.size() + 2:
		await g.go("pudding", "copshop")
		g.ui.fade(0.0, 0.0)
		await g.story.use("swampfile")
		if not Petty.on():
			fail("the drawer's stuck")
			return
		if n % 3 == 1: # saved, and picked up again
			G.save(true)
			G.petty = {}
			G.petty = G.saved().petty
		var tries := 0
		while Petty.on():
			var at := Cases.next("petty")
			var id: String = at.at
			tries += 1
			if tries > 20 or g.story.case_at(id) != "petty" or g.story.target(id) == null or not (id.begins_with("@") or g.place.things.has(id)):
				fail("nothing at %s for %s" % [id, G.petty.now.id])
				return
			if id == "@Sheriff Buckley":
				var c: Dictionary = G.petty.now
				var s := Petty.suspects(c)
				if n % 5 == 4: # he gets it wrong first, and once in a while twice
					await Petty.name_(g.story, (c.them as Array).filter(func(w: String) -> bool: return w not in s)[0])
				if n % 10 == 9: await Petty.name_(g.story, (c.them as Array).filter(func(w: String) -> bool: return w not in s)[0])
				if not Petty.on(): break
				await Petty.name_(g.story, Petty.NOBODY_FITS if s.is_empty() else s[0])
			else: await g.story.use(id)
	if Petty.solved() != Petty.CRIMES.size() or int(G.petty.gone) != 2 or "sleuthfedora" not in G.owned or not Medals.earned("petty"):
		fail("the drawer won't shut: %s" % G.petty)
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


var behind := 0 # how long a page has been open where nobody can see it


func _process(dt: float) -> void:
	behind = behind + 1 if g.ui.black.color.a > 0.95 and g.ui.over.get_child_count() > 0 and g.ui.over.z_index == 0 and g.ui.over.get_child(-1) is Mini and not g.ui.over.get_child(-1).ended else 0
	if behind == 8: fail("%s is open behind the black" % str(g.ui.over.get_child(-1).o.get("head", g.ui.over.get_child(-1).get_script().resource_path)))
	if not g.playing or g.story.now.is_empty():
		return
	var id: String = g.story.now.id
	if g.norb:
		if G.place != was_in: toll[1] += 1
		elif g.busy == 0:
			toll[0] += minf(2.0, was_at.distance_to(g.norb.position))
			spent[1] += minf(2.0, was_at.distance_to(g.norb.position))
		was_in = G.place
		was_at = g.norb.position
	if looking and g.norb and g.place:
		var k := "%s %s %d %d %d" % [id, G.place, g.place.things.size(), g.place.folk.size(), g.place._still.get_child_count()]
		if not looked.has(k):
			looked[k] = 1
			var l: Dictionary = load("res://tests/overlap.gd").check(g.place)
			for s: String in l:
				if not looked.has(G.place + s):
					looked[G.place + s] = 1
					print("LOOK %s, %s: %s" % [G.place, id, s])
			boxes = load("res://tests/overlap.gd").boxes(g.place)
		if g.busy > 0: # where the story stands them
			for s: String in load("res://tests/overlap.gd").people(g.place, boxes, g.norb, 0.2):
				standing_in[s] = int(standing_in.get(s, 0)) + 1
				if standing_in[s] == 20 and not looked.has(G.place + s):
					looked[G.place + s] = 1
					print("LOOK %s, %s: %s" % [G.place, id, s])
	if news and g.busy == 0 and g.norb and not offered.has("at" + id + G.place):
		offered["at" + id + G.place] = 1
		_offers(id)
	if pace and id != pace_of:
		if pace_of != "":
			print("PACE %s: %d s of reading in %d lines, %d m walked" % [pace_of, spent[0], spent[2], spent[1]])
		pace_of = id
		spent = [0.0, 0.0, 0]
	if on_case != "" and int(G.cases.get(on_case, 0)) < 0:
		print("TOLL %s: walked %d, %d changes of place, %d words" % [on_case, toll[0], toll[1], toll[2]])
		on_case = ""
	if on_case == "" and G.follow != "":
		on_case = G.follow
		toll = [0.0, 0, 0]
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
	if stuck > 160.0: # it's a long walk from one end of town to the other
		var where := g.norb.position if g.norb else Vector3.ZERO
		fail("stuck. busy %d, in %s at %s, goal %s, route %s, near '%s', open cases %s" % [g.busy, G.place, where, g.story.goal_id(), g.place.path(g.norb.position, g.place.things[g.story.goal_id()].at) if g.place.things.has(g.story.goal_id()) else [], g.near, Cases.LIST.map(func(c: Dictionary) -> String: return c.id).filter(func(k: String) -> bool: return int(G.cases.get(k, 0)) >= 0)])
		return
	if g.busy > 0 or g.norb == null or g.ui.black.color.a > 0.9:
		return
	if g.hold:
		g.route = PackedVector3Array()
		return
	if quits and g.ui.over.get_child_count() == 0 and not g.story._busy_enter:
		var sign_ := str([id, G.flags.size(), G.items, G.cases, G.place])
		if not quit_at.has(sign_):
			quit_at[sign_] = true
			set_process(false)
			await _quit()
			set_process(true)
			return
	if detours and g.ui.over.get_child_count() == 0 and not g.tied() and not g.story._busy_enter and g.story.cases_open() and not g.story.now.has("aside") and id != "pie" and g.story._open_at(G.place):
		var sign_ := str([id, g.story.now.get("need", []).map(G.did), G.photos.size()])
		if not quit_at.has(sign_):
			quit_at[sign_] = true
			print("DETOUR from ", id)
			set_process(false)
			await _detour()
			set_process(true)
			return
	if not only.is_empty() and (g.story.case_id() == "" or G.follow not in only):
		G.flags["files"] = true
		for q in boxed: if not Extras.box(q.get_slice(":", 0)).has(q.get_slice(":", 1).get_slice("=", 0)): Extras.box(q.get_slice(":", 0))[q.get_slice(":", 1).get_slice("=", 0)] = int(q.get_slice("=", 1))
		var more := false
		for k in only:
			if G.did("case_" + k) or int(G.cases.get(k, 0)) < 0: continue
			for q: String in Cases.find(k).get("needs", []): # whatever it waits for is done, and was long ago
				G.cases[q] = -1
				Pace.sub("shut_at").erase(q)
			if not Cases.next(k).is_empty():
				G.follow = k
				print("CASE ", k)
				Extras.moved_on(g.story, k)
				more = true
				break
		if not more:
			print("ROBOT DONE")
			Game.leave()
			return
	var to := g.story.goal_id()
	if cases and G.follow == "last" and not party and G.cases.get("last", 0) == 0: # there's more to do first
		if (Cases.LIST + Chores.LIST).any(func(c: Dictionary) -> bool: return not Cases.next(c.id).is_empty()): G.follow = ""
	if cases and id != "pie" and g.story.case_id() == "" and g.story.cases_open():
		for c: Dictionary in Cases.LIST + Chores.LIST:
			if not Cases.next(c.id).is_empty():
				G.follow = c.id
				print("CASE ", c.id)
				Extras.moved_on(g.story, c.id) # what it puts out is out, before he sets off
				break
		if G.follow == "" and G.cases.get("last", -1) == 0: G.follow = "last"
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
	if _waits(to): return
	var q: Dictionary = g.place.things[to]
	if g._in_reach(to) < 90.0:
		if (id == "lecture" and to == g.story.goal_id() and to == "@Brad") or g.story.now.get("hold", "") == to:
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
	elif g.route.is_empty():
		g.route = g.place.path(g.norb.position, q.at)
		if g.route.is_empty():
			fail("no way to %s from %s" % [to, g.norb.position])
	if id != "lecture" and not g.story.now.has("hold"):
		Input.action_release("g_lecture")

class_name Story
extends Node
## SPOILERS. The whole tale, step by step. Each step says where it happens, what Norb should do next,
## and what changes when he uses things. The game is saved at the start of every step.

const ODDITIES := {
	"gnome0": "Nine gnomes, all looking up.", "duckpond": "A duck pond. No ducks. A single feather, filed neatly.", "stevebox": "\"HUMAN. NO JUNK MAIL.\"",
	"dinerfridge": "Thirty nine pies. Or forty.", "jukebox": "One song. Ninety nine buttons.", "stevetoilet": "A toilet with a place mat.", "momdresser": "A bowling glove with three fingers.",
	"cowstack": "Cows, four high.", "sorry": "An apology, laminated.", "cow46": "A cow who knows.",
	"duck": "A rubber duck, medical grade.", "hab_tv": "A man, watching a man, watching a man.", "cow47": "Cow 47, at large.", "lostfound": "Every left shoe in town.", "gnomepod": "\"SMALL GENERAL\".",
	"museumcar": "\"The Human: four wheels, hard shell.\"", "idol": "A holy stapler.", "shoestall": "Left shoes, half price.", "zcat": "Captain Crackers, six legs.", "ztoys": "Regional Manager (rare)."}

## How he'd put it on the forum, when it's one of his first three.
const PROOF := {"gnome0": "Gnomes, compliant.", "duckpond": "The absence of ducks.", "stevebox": "A mailbox that protests too much.", "dinerfridge": "Thirty nine pies. I was promised forty.", "jukebox": "A jukebox with ninety nine buttons and one opinion.", "stevetoilet": "A toilet, set for dinner.", "momdresser": "A bowling glove for somebody else entirely."}

## The missions that can be played over, by how their steps begin.
const ASIDES := ["gt", "lt", "nr", "sm", "ap", "dc", "rs", "fj", "lo", "oh", "jd"]

## Not on Earth. Until the story's over, nobody goes to and fro.
const SPACE := ["home", "zib", "con", "moon"]
## Where each way out leads, when it isn't one of the buses.
const GATES := {"up": "pudding", "down": "basement", "hatch": "under", "underup": "basement", "farmsign": "farm", "townsign": "pudding", "lanepad": "home", "homepad": "pudding", "zibdown": "zib", "zup": "home", "contube": "con", "conexit": "home", "mothercar": "moon", "mooncar": "home"}

var g: Game
var steps: Array = []
var now := {}
var _busy_enter := false
var _leaving := false
var arriving := false # the next step's here, and he's on his way to where it begins
var parting := false # it's all done, and the scene's fading out: too late to press anything
var _been := {} # where he's been since the game was started
var picks: Array = []
var wed: Wednesday
var right := -1


## The steps hold on to this node, and this node to the steps. Let go before quitting.
func let_go() -> void:
	now = {"id": "bye"}
	steps = []
	wed = null


func _init() -> void:
	_all()


func _all() -> void:
	wed = Wednesday.new(self)
	var sus := Suspect.new(self)
	var parts := [[1, _one()], [2, _two()], [3, _three() + wed.steps()], [4, _four()], [5, _five()], [6, _six()], [7, Zibs.new(self).steps()], [7, Mayor.new(self).steps()], [7, Moms.new(self).steps()], [7, School.new(self).steps()], [7, Flock.new(self).steps()], [7, Plant.new(self).steps()], [7, Lint.new(self).steps()], [7, Noir.new(self).steps()], [7, Sim.new(self).steps()], [7, Hair.new(self).steps()], [7, Decaf.new(self).steps()], [7, Quest.new(self).steps()], [7, Heist.new(self).steps()], [7, Tuesday.new(self).steps()], [7, Ohio.new(self).steps()], [7, Court.new(self).steps()], [7, Study.new(self).steps()], [7, Extras.steps(self)]]
	for l: Array in parts:
		for q: Dictionary in l[1]:
			q["ch"] = 7 if q.id == "after" else l[0]
			steps.append(q)
			for more: Dictionary in {"photos": PressDay.new(self).steps, "board": sus.thursday, "museum": sus.museum}[q.id].call() if q.id in ["photos", "board", "museum"] else Gear.story(self, q.id):
				more["ch"] = l[0]
				steps.append(more)


# ================================================================ the machinery

## The main story, or the Christmas one.
func tell(which: String) -> void:
	G.special = which
	G.due = false # it was for another file
	_doing = ""
	parting = false
	arriving = false
	var what := "story" if which == "" else which
	G.path = Saves.file(what, Saves.at(what))
	steps = []
	_order = {}
	if which == "claus":
		steps = Noel.new(self).steps()
		for q: Dictionary in steps: q["ch"] = 1
	elif which == "decaf": steps = Decaf.new(self).long_steps()
	else:
		steps = Extras.tale(which, self)
		if steps.is_empty(): _all()


func start() -> void:
	Dreams.on = ""
	for i in steps.size():
		if steps[i].id == G.step_id:
			G.step = i
	_enter(true)


func jump(id: String) -> void:
	# for tests: arrive at a step with everything earlier steps would have given
	for i in steps.size():
		if steps[i].id == id:
			G.step = i
			G.step_id = id
			return
		var s: Dictionary = steps[i]
		for f: String in s.get("need", []):
			G.flags[f] = true
		G.cases.merge(s.get("cases", {}), true)
		for x: String in s.get("gives", []):
			if x not in G.items: G.items.append(x)
		for x: String in s.get("takes", []):
			G.items.erase(x)
		for x: String in s.get("clues", []):
			if x not in G.clues: G.clues.append(x)
		for k: String in s.get("wears", {}):
			G.looks[k] = s.wears[k]
	push_error("no step " + id)


func index(id: String) -> int:
	return maxi(0, _nth(id))


func at_least(id: String) -> bool:
	var i := _nth(id)
	return i >= 0 and at_now() >= i


var _order := {} # each step's number, looked up a great many times a second
var _ordered := []

func _nth(id: String) -> int:
	if not is_same(_ordered, steps):
		_ordered = steps
		_order = {}
	if _order.is_empty():
		for i in steps.size():
			if not _order.has(steps[i].id): _order[steps[i].id] = i
	return _order.get(id, -1)


## How far he's got. Something that happens on the side doesn't count, however long it takes.
func at_now() -> int:
	return index(G.flags.resume) if G.flags.has("resume") else G.step


## Off to something on the side, from wherever the story happens to be.
func go_aside(to: String) -> void:
	G.flags["resume"] = now.id
	G.flags["resume_at"] = G.place
	G.flags["resume_hour"] = G.hour
	G.step = index(to)
	await _enter()


## A finished one, all over again, from its page in The Files. Everything he did in it is undone first.
func again(to: String) -> void:
	if now.has("no_cases") or G.flags.has("resume") or G.special != "" or G.hero != "Norb":
		g.bark("One thing at a time. I'm in the middle of one.")
		return
	for k: String in G.flags.keys():
		if k.begins_with(to.get_slice("_", 0) + "_"): G.flags.erase(k)
	await g.ui.fade(1.0, 0.4)
	await go_aside(to)


## The next step will be the one he was on, just as he left it. Call this from the last one's "after".
func come_back() -> void:
	if not G.flags.has("resume"): G.flags["resume"] = "after" # a test began in the middle
	G.step = index(G.flags.resume) - 1
	G.flags["resumed"] = G.flags.resume
	G.flags.erase("resume")


## In the open parts of the story, "right where you left it" is exactly that: the same spot, at the same hour, with nothing
## said twice.
const SETS_UP := ["pie", "photos", "lecture", "cf_ask", "circle", "ge_film", "ge_felt", "ge_loupe", "ge_hem"] # how these begin has to happen again
const ONLY_TALK := ["job", "parts", "pants", "cows_look", "card", "busride", "bp_home", "arrive", "after"] # and these have said it


func _where_he_was() -> void:
	var was := G.stood
	if G.special != "" or was.size() < 5 or was[0] != G.place or was[1] != now.id or now.get("hero", "Norb") != "Norb" or now.has("no_cases") or now.has("grounded") or not _open_at(G.place): return
	if now.has("run") and now.id not in SETS_UP + ONLY_TALK: return # from the top, then
	now = now.duplicate()
	for k: String in ["title", "spot", "hour"]: now.erase(k)
	if now.id in ONLY_TALK: now.erase("run")
	now.here = G.place # he may be off somewhere else, on a case
	now.back = Vector3(was[2], 0, was[3])
	now.turn = float(was[4])


## Places where he can follow a case.
func _open_at(which: String) -> bool:
	return which in ["pudding", "basement", "farm", "east", "home", "zib", "moon", "mall", "hill", "lake", "under", "fair", "school"] or Extras.table("PLACES").get(which, {}).get("cases", false)


## Somewhere there's no way out of, once what he was there for is over: a mission's own place. An older save may be standing in one.
func _shut_in(which: String) -> bool:
	return which in ["", "dream"] or not _open_at(which) and steps.any(func(s: Dictionary) -> bool: return s.get("place", "") == which)


var since := -99.0 # when this step began, in seconds of play
func _enter(fresh := false) -> void:
	_busy_enter = true
	since = G.seconds
	g._quiet = 0.0
	arriving = true
	_leaving = false
	parting = false
	var away := Clues.away()
	now = steps[G.step]
	if now.id == "after" and G.did("after_in"): # he has been here before: carry on where he was
		now = now.duplicate()
		for k: String in ["title", "spot", "run", "hour"]:
			now.erase(k)
		now.place = G.place if fresh and not _shut_in(G.place) else "basement"
		if G.hero != "Norb": # back from being somebody else
			now.spot = "room" if now.place == "basement" else "kitchen"
		elif not fresh and g.place and g.place.key != now.place: # back from the mayor's office
			now.place = "pudding"
			now.spot = "square"
	var back: bool = now.id == G.flags.get("resumed", "")
	if back:
		var home: String = G.flags.get("resume_at", "pudding")
		G.flags.erase("resumed")
		if now.id != "after" or not G.did("after_in"):
			now = now.duplicate()
			for k: String in ["title", "hour"] + ([] if now.id in SETS_UP else ["run"]): # what a step can't be finished without has to be set up again
				now.erase(k)
		if G.flags.has("resume_hour"): # it's as late as it was when he left
			if not now.has("hour"): now = now.duplicate()
			now.hour = float(G.flags.resume_hour)
			G.flags.erase("resume_hour")
		if now.id != "after": now.goal_in = now.place # he's come out in town, and what's next can still be on the farm
		now.place = home
		now.spot = str(G.flags.get("resume_spot", "gulp")) if home == "pudding" else _door_of(home)
		G.flags.erase("resume_spot")
	if not fresh and (back or now.id == "after" and G.did("after_in")): G.place = now.place # and that's what's saved: quitting on the way would leave him in there
	if fresh: _where_he_was()
	G.hero = now.get("hero", "Norb")
	var s := now
	if s.id == "wake":
		Pace.box()["new"] = true
		if G.special == "" and not G.extra.has("newtown"): NewTown.begin()
	G.chapter = chapter()
	if not Pace.box().has("paid"): Pace.box()["paid"] = G.chapter # a new game, or a save from before this was kept
	var turned: bool = G.chapter > int(Pace.box().paid) # kept in the save, or quitting while it opens would lose what comes with it
	G.step_id = now.id
	G.save(true)
	if g.robot:
		print("STEP ", s.id)
	if s.has("hour"):
		if s.has("title") and not s.get("aside", false) and float(s.hour) < g.hour and not fresh: Hours._midnight()
		g.set_hour(Hours.due(s, G.hour if fresh else g.hour), fresh or s.has("title") or s.has("spot")) # the title screen's got a clock of its own
	elif fresh:
		g.set_hour(G.hour, true)
	if fresh and not s.has("spot"):
		await g.go(s.get("here", s.place), s.get("back", _door_of(s.place)), s.get("turn", 45.0))
		g.ui.fade(0.0, 0.5)
	elif s.has("spot"):
		await g.go(s.place, s.spot, s.get("turn", 45.0))
	else:
		people(G.place) # somebody may have moved
	if s.has("title"):
		if not s.has("aside") and G.special == "": Pace.card(fresh)
		g.lock()
		g.ui.black.color = Color.BLACK # not the pale green that he was taken in: nobody could read it
		var view: Texture2D = Art.view(s.place, str(s.get("spot", "")), g.hour) if G.special != "claus" else null # a spot can be a name, or just where he stands
		if not g.robot: await g.ui.title(s.title[0], s.title[1], 2.6, view)
		g.loose()
	g.ui.goal("")
	arriving = false
	if s.has("run"):
		await s.run.call()
	if g.ui.black.color.a > 0.5:
		g.ui.fade(0.0, 0.5)
	g.ui.goal(s.get("goal", ""), s.get("sub", ""))
	_busy_enter = false
	if turned:
		Pace.box()["paid"] = G.chapter
		Standing.chapter()
		G.save()
	if away != "" and Clues.away() != away: _got(away) # back from a mission, and now he knows
	Pace.look_round(self, turned)
	if _enough() and not s.has("no_cases"): await _to_the_board() # a save that was there already
	elif not s.has("no_cases"): await _pin_them()
	if turned and G.did("files"):
		for q: Dictionary in OnAir.SHOWS:
			if int(q.from) == G.chapter and not q.has("place"):
				Pace.later("The Basement Hour", "A new show's ready: \"%s\". Use the radio rig, any time." % q.title, Color("ff8a7a"))
	_check()


func _door_of(p: String) -> String:
	return {"plant": "door", "noir": "bar", "sim": "street", "airport": "curb", "quest": "village", "museum": "lawn", "ohioland": "gate", "court": "lobby", "lint": "drop", "basement": "room", "noelbase": "room", "noelroof": "ladder", "noel": "living", "pudding": "hall", "farm": "arrive", "ship": "corridor", "home": "arrive", "zib": "stairs", "audit": "door", "moon": "parking", "mall": "bus", "hill": "bus", "east": "bus", "lanes89": "door", "dream": "agree", "school": "door", "bunker": "landing", "con": "door", "lake": "bus", "under": "ladder", "fair": "bus", "office": "door"}.get(p, Extras.table("PLACES").get(p, {}).get("door", "door"))


func done(flag: String) -> void:
	G.flags[flag] = true
	_check()


func _check() -> void:
	if _busy_enter or _leaving or not now.has("need"):
		return
	for f: String in now.need:
		if not G.did(f):
			if now.has("goals"):
				for q: Array in now.goals:
					if not G.did(q[0]):
						g.ui.goal(q[1], q[2] if q.size() > 2 else "")
						break
			return
	_leaving = true
	parting = true
	_next.call_deferred()


func _next() -> void:
	while g.busy > 0:
		await get_tree().process_frame
	var was := steps
	if now.has("after"):
		await now.after.call()
	if not is_same(was, steps) or G.step >= steps.size() - 1: # that was the end of it
		parting = false
		return
	G.step += 1
	_enter()


var _doing := "" # what he's in the middle of

## What he used isn't over: there's a moment, between two bits of a scene, when nothing's holding him. The same thing twice
## would tell it twice, one on top of the other, and a door would leave it talking to nobody. After a while it's him that's
## being waited for.
func between() -> bool:
	return _doing != "" and g.busy == 0 and g.free_for < 3.5


func use(id: String) -> void:
	if parting: return
	var it := str(now.get("id", "")) + " " + id
	if between(): return
	_doing = it
	g._quiet = 0.0
	var was := g.busy
	var at := G.step
	var lit := g.ui.fading < 0.9
	await _use(id)
	if _doing != it: return
	_doing = ""
	if g.robot and lit and g.ui.fading > 0.9 and g.busy <= was and G.step == at and not _busy_enter and not parting: push_error("ROBOT FAILED: it's all gone black after \"%s\"" % it)
	if g.robot and G.follow != "" and Sides.on(G.follow) and Sides.file(G.follow).get_script_constant_map().get("KEY") == G.place: # words with nowhere to go with them get the way out
		var n: Dictionary = Sides.file(G.follow).note()
		if n.get("at", "") == "" and not n.has("place"): push_error("ROBOT FAILED: the arrow shows him out, and it says \"%s\"" % n.hint)
	if g.busy > was: _held(it, was, at)
	elif g.busy == 0 and g.ui.talk.visible and not g.ui._asking and g.ui.advanced.get_connections().is_empty(): # somebody's last words are still up, and nothing's waiting for the button
		if g.robot: push_error("ROBOT FAILED: the words stay up after \"%s\"" % it)
		g.hush()


## Something he did is over, and he still can't move. It may only be going on by itself, so give it a moment, in which nobody
## speaks and there's no page up. Then the robot fails, and somebody playing is let go of. It keeps looking if something else
## is started in the meantime, because that would never have given back what the first one took.
var _holding := false
func _held(it: String, was: int, at: int) -> void:
	if _holding: return
	_holding = true
	g.least = g.busy
	var quiet := 0.0
	var all := 0.0
	var here := g.place
	while g.least > was and G.step == at and g.place == here and g.playing and not _busy_enter and not parting:
		await get_tree().process_frame
		g.least = mini(g.least, g.busy)
		if not is_instance_valid(g.norb) or g.place == null: break
		if g.ui.talk.visible or g.ui.over.get_child_count() > 0 or g.norb.speed > 0.0 or g.ui.black.color.a > 0.05 or not g.robot and g.somebody_moves(): quiet = 0.0
		else:
			quiet += get_process_delta_time() if _doing == "" else 0.0
			all += get_process_delta_time()
		if quiet < (4.0 if g.robot else 5.0) and all < 20.0: continue
		if g.robot: push_error("ROBOT FAILED: he can't move after \"%s\" (%d, and it was %d)" % [it, g.busy, was])
		elif _doing == "":
			push_warning("nobody let go of him after \"%s\"" % it)
			g.busy = was
			if was == 0: g._free_him()
		break
	_holding = false


## Out on their feet, and all he can do is shove them. With "among", there are other people about who are awake.
func _asleep(id: String) -> bool:
	return now.has("horde") and id.begins_with("@") and not now.get("on", {}).has(id) and (not now.has("among") or id.begins_with(NodOff.ASLEEP))


func _use(id: String) -> void:
	if Dreams.on != "":
		await Dreams.use(self, id)
		return
	if id.begins_with("pr_"):
		await Prints.read(self, id)
		return
	if id.begins_with("@") and await WeeHours.asleep(self, id.substr(1)): return
	var on: Dictionary = now.get("on", {})
	if _asleep(id):
		now.horde.call(id)
		return
	if G.special != "" and not on.has(id) and id in Noel.SHUT:
		g.bark(Noel.SHUT[id])
		return
	if g._aimed_at(id): # it's one for the camera, whichever button he goes for
		await g.photo()
		return
	var c := case_at(id)
	# somebody the story has words for, but the case he is following needs more. What he picked comes first, also when it's
	# the same person: the story would have whisked him off with his question unasked. Unless it's not the hour for it.
	if on.has(id) and (c == "" or c != G.follow or id == goal_id() and (not Track.on_case() or Cases.next(c).has("hours"))):
		if id.begins_with("@") and id == goal_id() and not now.has("anywhere"): await Blocking.at_home(self, {"at": id, "scene": true})
		await on[id].call()
		_check()
		return
	if c != "" and Sides.on(G.follow) and await Sides.first(self, id): return # what he's following comes before a case that could wait
	if c == "petty":
		if id == "@Sheriff Buckley": await Blocking.at_home(self, {"at": id}) # it's all in his drawer
		await Petty.use(self, id)
		return
	if c != "":
		if await _not_yet(c, id): return
		await _case(c)
		_check()
		return
	if id.begins_with("@"):
		if G.hero == "Norb" and Astir._kept_in(id.substr(1)): await Blocking.at_home(self, {"at": id, "scene": true}) # it's part of something longer
		if not (G.hero == "Norb" and await Extras.use(self, id)): await _chat(id.substr(1))
		return
	if FirstGames.odd(self, id): return
	if G.hero in ["Barb", "Goose"] or G.hero != "Norb" and id not in ["zup", "zibdown", "contube", "conexit"]:
		await look(id)
		return
	if await Extras.use(self, id): return
	match id:
		"contube":
			if at_least("after"): await _travel("con", "door")
			else: g.bark("\"CIVIC DOME.\" There's a line. It's a line for the line.")
		"hatch":
			if _hatch_open(): await _travel("under", "ladder")
			elif chapter() < 2: g.bark("There's a hatch. Under the laundry basket. It's locked, or I'm weak. Probably locked.")
			else: g.bark("Something's knocking on it. From the OTHER side. That's a case. I need my files.")
		"underup": await _travel("basement", "hatch")
		"conexit": await _travel("home", "plaza")
		"up":
			if now.has("grounded"):
				g.bark(now.grounded)
				return
			await _travel("pudding", "hall")
		"down": await _travel("basement", "stairs")
		"farmsign":
			if at_least("cows_look"): await _travel("farm", "arrive")
			else: g.bark("Tillery Farm. It's a forty minute walk. I don't walk for less than a mothership.")
		"townsign": await _travel("pudding", "farm_road")
		"busstop":
			if at_least("board"): await _bus()
			elif at_least("beds"): await _travel("east", "bus")
			else: g.bark("The Number 9. It goes to Route 9. There's nothing out there but mattresses. That's how they WANT it.")
		"busback", "mallbus", "hillbus", "lakebus", "fairbus", "schoolbus":
			if now.has("no_cases") and G.place == "school" and now.place == "school": # another evening he can come and go
				g.bark("Not until I've got it. I've waited SIXTEEN YEARS.")
				return
			if at_least("board"): await _bus()
			else: await _travel("pudding", "busstop")
		"claw":
			if await g.play(Chores.play("claw")) > 0.9:
				if "plushcow" not in G.owned:
					G.owned.append("plushcow")
					G.save()
					g.bark("A COW. I won a cow. She's going straight in the Command Center.")
				else: # and every one after that goes to somebody
					var cows := int(G.looked.get("claw_cows", 0)) + 1
					G.looked["claw_cows"] = cows
					if cows <= 5: G.points += 1 # any more, and it's a way to get as many as he likes
					G.save()
					g.bark(["Another cow. I've given her to a kid by the fountain. He saluted.", "That's a second one for the kid. He's got a herd.", "This one's for Wanda. She's put it by the register. It's watching the tips.", "I left her on Mrs. Hendershot's step. She'll think it's a warning.", "Mother's got one now. She's knitted it a coat."][(cows - 1) % 5])
					g.ui.toast("A cow for somebody", ("One Good Boy Point. " if cows <= 5 else "") + "That's %d he's given away." % cows, UI.AMBER)
			else:
				g.bark("It's rigged. It's got the grip of a wet sock. ...One more go.")
		"room6":
			if G.did("case_room6"): g.bark("Night, Brad.")
			else: await look(id)
		"bunkerup": await _travel("east", "road")
		"zibdown":
			if at_least("meet_zib"): await _travel("zib", "stairs")
			else: g.bark("\"ZIB'S ROOM. KEEP OUT. (UNLESS HUMAN) (HA HA)\"")
		"zup": await _travel("home", "hall")
		"lanepad":
			if at_least("after"): await _travel("home", "arrive")
			else: g.bark("It hums. Everything hums at me.")
		"homepad":
			if at_least("after"): await _travel("pudding", "staff")
			else: g.bark("One way, for now. The sign says \"RETURNS: SEE BARB\".")
		"mothercar":
			if at_least("after"): await _travel("moon", "parking")
			else: g.bark("Glorna's saucer. The keys are in it. There are crackers all over the back seat. Mothers are the same everywhere.")
		"mooncar":
			if at_least("after"): await _travel("home", "car")
			else: g.bark("It smells like gas and crackers.")
		"shippad": g.bark("It's off. There's a coin slot.")
		"pc": await _computer()
		"radio":
			await OnAir.rig(self)
		"redphone": await Tips.answer(self)
		"swampfile": await Petty.open(self)
		"exmat": await Study.stand(self)
		"daycal": await Daily.use(self)
		_ when id.begins_with("so_"): await Stakeout.sit(self, id)
		_ when id.begins_with("nt_"): await Notices.use(self, id)
		"campfire":
			var k := await g.play(Chores.play("marsh"))
			G.nerve = minf(1.0, G.nerve + 0.3)
			g.bark("It's gone. I ate it. It was a thousand degrees. I regret nothing." if k > 0.5 else "I'll tell everyone I like them black.")
		"thedon":
			Sound.play("chitter", -4.0)
			if int(G.cases.get("rustle", 0)) < 0 and Loot.count() >= 8 and "raccoonhat" not in G.owned:
				await g.talk([["Norb", "He's looking at my pockets. He can HEAR the shiny things."]])
				right = 0
				var i := await g.ask(["Give him eight shiny things. The ones I don't need go first", "Keep walking"])
				right = -1
				g.hush()
				if i == 0:
					var left := 8
					for k: String in Uses.to_spare():
						while left > 0 and int(G.finds[k]) > 0:
							G.finds[k] = int(G.finds[k]) - 1
							left -= 1
					await g.talk([["Norb", "He's biting them. One at a time. He's nodding."], ["Norb", "He's reached behind the log. He's giving me... oh. Oh, it's small."]])
					await _new_hat("raccoonhat")
					G.save()
				return
			g.bark("The Don. We don't use names out here. He gave me a nod." if int(G.cases.get("rustle", 0)) < 0 else "He's a raccoon. In a hat. He's washing a nickel. He hasn't looked up.")
		"wpudmic":
			if OnAir.next("hill").is_empty(): await look(id)
			else: await OnAir.broadcast(self, OnAir.next("hill"))
		"cork": await g.papers("board")
		"chart":
			if G.did("files"):
				G.looked["chart"] = true
				var chart := Chores.Page.new()
				await g.play(chart)
				await Treats.scene(self, chart.after)
			else:
				g.bark("Mom's chart. \"GOOD BOY POINTS\". I'm THIRTY FOUR. ...What do I get for ten?")
		"cabinet": await g.papers("files" if G.did("files") else "board")
		"toss", "eattable", "race": # for fun, once the reason to is over
			var game: String = {"eattable": "eat"}.get(id, id)
			var best := int(G.looked.get("best_" + game, -1))
			var m := Chores.play(game)
			if best >= 0: m.o["best"] = roundi(best / 20.0) if game == "toss" else roundi(best * 0.16) if game == "eat" else best
			var how: float = await g.play(m)
			var now_ := roundi(how * 100.0)
			G.looked["best_" + game] = maxi(best, now_)
			if now_ == 100:
				g.bark("PERFECT. Somebody should be writing this down. ...I'm writing this down.")
			elif now_ > best and best >= 0:
				g.bark("That's a personal best. I've got a personal best.")
			else:
				g.bark(Fresh.of(["So close. That's one gnome, or one tender, or one leg.", "I nearly had it. I could see it from here.", "That close. I could've posted a letter through the gap.", "One more would've done it. It's always one more.", "I had my speech ready. I'll keep it warm."]) if best > 0 and best - now_ <= 21 and now_ < best
					else Fresh.of(["The game's rigged. I'd like to go again.", "I was looking at the prize. There isn't even a prize.", "I've done better. I've got witnesses.", "It's the wind. It's always the wind.", "That one was for the crowd. I play to the crowd.", "I'm letting it think it's winning."]))
		"minifridge", "fizz":
			G.fizz = 1.0
			Traits.learn("snack", 1.0)
			Sound.play("fizz")
			g.bark(Fresh.of(FirstGames.FIZZ[0 if id == "minifridge" else 1]))
		"cat", "zcat":
			Sound.play("meow", -6.0)
			await look(id)
		"cow46", "cowstack":
			Sound.play("moo", -6.0)
			await look(id)
		"duck":
			Sound.play("squeak")
			await look(id)
		"bed": await Dreams.bed(self)
		"scope": await NightSky.use(self)
		"mirror", "gamechair":
			G.nerve = minf(1.0, G.nerve + 0.4)
			await look(id)
		"mailbox":
			if G.looked.has("post") and Post.fresh() > 0: await _paper() # he's had it delivered since the first one
			else: g.bark("Bills, coupons, and a flyer for a gym. Somebody knows where I live.")
		"trophies": g.bark("First place, 1989 through last week. Same team every year.")
		"oldtrophies": g.bark("\"Pudding Lanes League Champions, 1989. The Abductees.\" Ha. Good name.")
		"crate89": g.bark("Casserole dishes, a very old map of the sky, and a sash: \"FIRST FRIEND\". Mom...")
		"sheet": g.bark("It's a bowling pin the size of a person. It's warm.")
		"newsbox":
			await _paper()
		"microfilm": g.bark("Pudding Post, 1989: \"LOCAL MOTHER BOWLS PERFECT GAME, VANISHES FOR WEEKEND, WINS TROPHY.\"")
		"idalog": g.bark("\"2:14 AM. Light over the Plunkett house. 2:15 AM. Norbert screams. 2:16 AM. Light leaves. 2:17 AM. Barb waters plants.\"")
		"giftshop": g.bark("Snow globes with Ohio in them. When you shake it, nothing happens. Accurate.")
		"files": g.bark("H, I, J... Humans, see also: SNACKS. I'm going to choose not to.")
		"shipfridge": g.bark("The Tupperware's gone. There's a note: \"THANK YOU BARB\".")
		"ticket": g.bark("I already have a number. It's a lifetime commitment.")
		"zboard": g.bark("It's MY board. Same string. Same gaps. In the middle, a blurry photo of my satellite dish.")
		"podium": g.bark("It smells like fear and lemon polish.")
		"bench": g.bark("The Auditor's gavel is a stapler.")
		"lab_door", "cell_door": await look(id)
		_: await _rummage(id)


## What he says at the bus sign, once he's said what it is.
const BUS := ["The Number 9.", "My usual seat. It's got my shape.", "He nodded. We've got an understanding, me and the driver.", "Exact change. I've been SAVING it.", "Nine again. It's never been the 8. Nobody asks about the 8.", "I sit by the door. In case.", "On time. SUSPICIOUSLY on time.", "\"Good afternoon, driver.\" I say it whatever time it is.", "I always thank him when I get off. He's never said what for.", "I like the seat over the wheel. You can feel the CONSPIRACIES.", "It's early. It's never early. What do they know?", "I've timed it. It's always nine minutes away, until it isn't.", "There's a seat with a coat on it. The coat's been to more places than me.", "He's got the radio on low. I've asked him what he's listening for.", "I sat backward. I like to see where I've been. It can't sneak UP on you.", "There's gum on this seat from three different presidents.", "A lady said \"excuse me\". We've nearly got a RAPPORT.", "I pulled the cord. It went ding. It's the only thing in my life that does what I tell it."]


## The Number 9 goes everywhere there is. There are six stops.
func _bus() -> void:
	var stops: Array = ([["pudding", "Pudding Falls", "busstop"], ["east", "Route 9", "bus"], ["mall", "Pudding Plaza", "bus"], ["hill", "WPUD Hill", "bus"], ["lake", "Lake Disappointment", "bus"], ["fair", "The Harvest Fair", "bus"]] + ([["school", "Pudding Falls High", "door"]] if G.did("diploma") else [])).filter(func(q: Array) -> bool: return q[0] != G.place)
	g.lock()
	var n := Cases.next(G.follow) if case_id() != "" else {}
	var want: String = n.get("place", "pudding") if not n.is_empty() else now.get("goal_in", now.place)
	var on := stops.map(func(q: Array) -> String: return q[0])
	if not g.errand.is_empty(): want = g.errand[0]
	if want not in on and want != G.place: want = "east" if want == "bunker" else "pudding" # it doesn't go there, but that's where he'd get off
	right = maxi(0, on.find(want))
	var names := stops.map(func(q: Array) -> String: return q[1] + ("  (where you're headed)" if q[0] == want else ""))
	names.append("(Stay here)")
	await say("Norb", Fresh.of(BUS) if G.did("bus_told") else "The Number 9. Everywhere there is. No bathroom.")
	G.flags["bus_told"] = true
	var i := await g.ask(names, right)
	right = -1
	g.hush()
	g.loose()
	if i < stops.size() and await AfterHours.ride(g, stops[i][0]):
		await _travel(stops[i][0], stops[i][2])


func _travel(p: String, spot: String) -> void:
	g.lock()
	Sound.play("steps" if p in ["basement", "zib"] or G.place in ["basement", "zib"] else "whoosh")
	await g.go(p, spot)
	if not g.robot and not _been.has(p) and G.special != "claus": # the first time today, there's something to look at
		_been[p] = true
		var seen := Art.view(p, spot, g.hour)
		if seen: await g.ui.look_at_view(seen, 2.6)
	g.ui.fade(0.0, 0.4)
	g.loose()
	if now.has("arrive"):
		await now.arrive.call(p)
	_check()


# ---------------------------------------------------------------- the basement files

## On what he's following: not on a sneak, unless the sneak's what he's following.
func on_it() -> bool: return cases_open() or not g.guards.is_empty() and Sides.on(G.follow) and Cases.next(G.follow).get("place", "") == G.place


func cases_open() -> bool:
	return G.did("files") and not now.get("no_cases", false) and not now.has("grounded") and g.guards.is_empty()


## The case that wants this thing looked at next: the one he is following first, then any.
func case_at(id: String) -> String:
	if not cases_open() or not _open_at(G.place):
		return ""
	if Petty.on() and G.follow == "petty" and Petty.wants(id): return "petty"
	return _wanted().get(id, "petty" if Petty.on() and Petty.wants(id) else "")


## Two of the same thing side by side, where only one was ever meant. Nobody can tell which.
const TWINS := {"normbin": "x_bin_67_334"}

var _want := {}
var _want_for: Array = []

## Everything here that some case wants looked at, and which case. It's asked for each thing in reach, every frame, so it's
## only worked out when something has changed.
func _wanted() -> Dictionary:
	var for_: Array = [int(G.seconds), G.cases.hash(), G.follow, G.place, G.step, G.looked.size(), G.flags.size(), Tips.on(), Daily.on(), now.get("only_case", "")]
	if for_ == _want_for: return _want
	_want_for = for_
	_want = {}
	var l: Array = [G.follow] if G.follow != "" else []
	var fresh: Array = []
	for c: Dictionary in Cases.LIST: # the ones he's already on come before the ones he's never heard of
		var n := int(G.cases.get(c.id, 0))
		if n < 0 or G.looked.has("later_" + c.id): continue # not now, he said. It's in The Files
		if n > 0: l.append(c.id)
		else: fresh.append(c.id)
	l += fresh
	if G.looked.has("chart"): # Mom's asked him by now, whether or not he's following it. Nobody gets asked out of the blue, though
		for c: Dictionary in Chores.LIST:
			if int(G.cases.get(c.id, 0)) >= 0 and not (c.stops[int(G.cases.get(c.id, 0))].at as String).begins_with("@"): l.append(c.id)
	if Tips.on(): l.append("tip")
	if Daily.on(): l.append("daily")
	l.append("last")
	for k: String in l:
		if k in ["petty", "hiding"] or Sides.mine(k) or not _lets_in(k): continue
		var n := Cases.next(k)
		if n.is_empty() or not _here(n): continue
		var at: String = (n.at as String).get_slice(":", (n.at as String).count(":"))
		if k != G.follow and int(G.cases.get(k, 0)) == 0 and at.begins_with("@") and Astir.strolling(g.place, at.substr(1)): continue # not in the street. When they're back where it is
		if not _want.has(at): _want[at] = k
		if n.has("either"):
			var other: String = Cases.find(k).stops[int(G.cases.get(k, 0)) + 1].at
			if not _want.has(other): _want[other] = k
		for id: String in n.get("amiss", {}): # it could be any of them
			if not _want.has(id) and not G.looked.has("amiss_%s_%s" % [k, id]): _want[id] = k
	for id: String in TWINS: # whichever he's nearest to will do
		if _want.has(id) and not _want.has(TWINS[id]): _want[TWINS[id]] = _want[id]
	return _want


## While he's on his very first case, no other one gets in the way by itself. But what he has picked, and has an arrow to, always
## answers, and so does whatever he's begun, and Mom's chores.
func _lets_in(k: String) -> bool:
	return k in [now.get("only_case", k), G.follow] or k.begins_with("c_") or int(G.cases.get(k, 0)) > 0


## People get about, but there's more than one guestbook.
func _here(n: Dictionary) -> bool:
	var at: String = n.at
	return at.begins_with("@") or G.place == (at.get_slice(":", 0) if ":" in at else n.get("place", "pudding"))


func _night() -> bool:
	return true


## Some stops want more than a button: the right thing out of a few, or the right hour, or whichever of two he likes first.
## True if this wasn't it.
func _not_yet(k: String, id: String) -> bool:
	var s := Cases.next(k)
	if s.has("amiss") and s.amiss.has(id):
		G.looked["amiss_%s_%s" % [k, id]] = 1
		Sound.play("tick")
		await _case_talk([["Norb", s.amiss[id]]])
		return true
	if s.has("either") and id != s.at: G.looked["either_" + k] = 1
	if await Waits.stop(self, s): return true
	return s.has("door") and id == s.door # it's open now. He's still got to go in


func _case(k: String) -> void:
	if k == "last":
		if int(G.cases.last) == 0:
			await _theory()
		else:
			await _party()
		return
	var c := Cases.find(k)
	var n := int(G.cases.get(k, 0))
	if n < c.stops.size() and c.stops[n].has("story") and G.follow != k: # he only came in for a chat
		g.lock()
		await say("Norb", "This is a BIG one. It'll take a while. Have I got a while?")
		right = 0
		var i := await g.ask(["I've got a while. \"%s\"" % c.title, "Not now"])
		right = -1
		g.hush()
		g.loose()
		if i == 1:
			G.looked["later_" + k] = 1
			g.ui.toast("It'll keep: " + c.title, "It's in The Files, for when I've got a while.", UI.AMBER)
			return
	if n < c.stops.size() and c.stops[n].has("story"): Track.pick(k)
	elif not Track.on_story() and (Cases.next(G.follow).is_empty() or (n == 0 and int(G.cases.get(G.follow, 0)) == 0 and not c.has("chore"))): G.follow = k
	if n < c.stops.size():
		var s: Dictionary = c.stops[n]
		if n == 0 and await Plus.recall(self, c): return
		if n == 0 and not c.has("chore") and not c.has("tip"):
			Sound.play("clue")
			if not Clients.told(k): g.ui.toast("Case opened: " + c.title, c.lead if G.follow == k else "%s: switch to it, in The Files." % Controls.key("board"), UI.AMBER)
		await Blocking.at_home(self, s)
		if s.has("find") and not (Plus.changed(k) and int(Plus.MIXED[k].clue[0]) == n): await g.play(Finds.make(s.find))
		await _case_talk(s.talk, Cases.clues(k).y > 0 and not s.has("story"))
		if (s.has("play") or s.has("mini")) and OnTheDay.fits(s.get("mini_if", "")): # some small games go with only one way of doing it
			await g.play(Mini.Timing.new(s.play) if s.has("play") else Chores.play(s.mini))
			await _case_talk(s.then)
		elif s.has("mail"):
			await _computer(s.mail, 1)
			await _case_talk(s.then)
		Ways.aside(self, k, n)
		await Leads.after(self, k, n)
		if k == "daily": Daily.noted(g, n)
		if c.has("chore") and n + 1 == c.stops.size():
			G.cases[k] = -1
			if G.follow == k: G.follow = Cases.unfinished()
			G.points += int(c.chore)
			Sound.play("win")
			g.ui.toast("Chore done: " + c.title, "+%d Good Boy Point%s" % [c.chore, "" if c.chore == 1 else "s"], UI.AMBER)
			G.save()
			return
		G.cases[k] = n + 1 + (await _choose(s.choose) if s.has("choose") else 0)
		Extras.moved_on(self, k)
		if n == 0: Pace.look_round(self)
		if Cases.clues(k).y > 0 and not s.has("story"): _got(k)
		if s.has("cast"):
			people(G.place)
		if s.has("story"): # it is somebody else's turn for a while
			if s.has("beam"): # they come and get him
				await g.taken()
				G.flags["resume_spot"] = "exmat"
			if steps[index(s.story)].has("aside"): await go_aside(s.story)
			else:
				G.step = index(s.story)
				await _enter()
			return
		G.save()
		return
	if c.has("daily"):
		await Daily.finish(self)
		return
	if c.has("tip"):
		await Tips.finish(self)
		return
	await Blocking.at_home(self, c)
	await _case_talk(c.talk)
	if c.has("doubt"): # one last thing to work out, before he says it
		await g.play(Chores.play(c.doubt.mini))
		await _case_talk(c.doubt.then)
	g.lock()
	var got := await Proof.solve(self, c) # who it was, and how he knows
	if not got.done: return
	var first: bool = got.first
	Sound.play("slam")
	g.stage.shake = 0.35
	g.stage.lean_in(4.0)
	g.loose()
	await _case_talk(c.after)
	if c.has("encore"): # and he's right, and it isn't over
		if k == "tn3": await Tonight.send_off(g)
		await g.play(Chores.play(c.encore.mini))
		await _case_talk(c.encore.then)
		if k == "tn3": await Tonight.all_home(g)
	if c.has("choose"): await _choose(c.choose)
	G.cases[k] = -1
	Plus.shut(k, first)
	Pace.shut(k)
	Extras.moved_on(self, k)
	if G.follow == k: G.follow = Pace.after(k)
	G.listeners += int(c.get("listeners", 0))
	G.flags["case_" + k] = true
	G.looked.erase("either_" + k)
	await Standing.close(self, c, first, got.proof)
	await Np.think(self)
	Pace.look_round(self)
	if Track.now() == "" and Track.choice(): g.ui.toast("Nothing's being tracked", "%s: pick the next one, in The Files." % Controls.key("board"), UI.GREEN)
	if _enough(): await _to_the_board()
	else: await _pin_them()
	G.save()


## How he goes about it is up to him: "file:what" is choose(story, what) in extras/file.gd, which says how many stops that leaves out.
func _choose(q: String) -> int: return await load("res://extras/%s.gd" % q.get_slice(":", 0)).choose(self, q.get_slice(":", 1))


## He's found something out. What it was, how many that makes, and whether that's all there is.
func _got(k: String) -> void:
	var n := Cases.clues(k)
	if n.y == 0 or n.x == 0: return
	g.ui.toast("%s: %s" % [Cases.find(k).title, Cases.tally(k)], Clues.line(k, n.x - 1) + (" That's all of them. Time to name names." if n.x == n.y else ""), UI.AMBER)


## Case talk: like any talk, but a line with nobody saying it is a sound. If there's a clue in it, that's in the last thing that's said.
func _case_talk(lines: Array, big := false) -> void:
	var from := Vector3.INF
	g.lock()
	for l: Array in lines:
		if l.size() > 2 and l[2] is String and not OnTheDay.fits(l[2]): continue
		if l[0] == null and (l[1] as String).begins_with("at:"):
			from = await _look_in(l[1].substr(3), from)
			continue
		if Blocking.is_one(l):
			await Blocking.run(self, l)
			continue
		if l[0] == null and (l[1] as String).begins_with("show:"): # something to look at, as big as it goes
			g.hush()
			await g.play(Chores.play(l[1].substr(5)))
			continue
		if l[0] == null:
			g.hush()
			Sound.play(l[1])
			await g.wait(0.7)
			continue
		var p := g.place.speaker(l[0], g.norb.position)
		if p:
			if p.pose == "asleep":
				p.pose = "stand"
			if not Blocking.working(p): g.face(p, g.norb)
			g.face(g.norb, p)
		if big and is_same(l, lines.back()): g.stage.lean_in(3.5)
		if g.robot: Blocking.check(g, p, l[0], l[1], lines)
		await say(l[0], l[1])
	Blocking.rest(g)
	g.hush()
	g.loose()


## [null, "at:freezer"] in the middle of a case's talk: he goes and looks at it, so he's seen what he says he's seen.
## [null, "at:"] brings him back to where he was.
func _look_in(what: String, from: Vector3) -> Vector3:
	var was := g.norb.position
	var to := from
	if what != "":
		if not g.place.things.has(what): return from
		to = g.place.nearest_free(g.place.things[what].at + Vector3(0, 0, 1.1))
	if not to.is_finite(): return from
	g.hush()
	await g.ui.fade(1.0, 0.25)
	g.norb.position = to
	if what != "": g.face(g.norb, g.place.things[what].node)
	g.place.enter(to)
	g.stage.focus = to + Vector3(0, 0.8, 0)
	await g.ui.fade(0.0, 0.3)
	return was if what != "" else Vector3.INF


## How many of these it takes before he sees it. It's what he's found that counts, and not how many cases he's closed.
const ENOUGH := 9
## What he's got to pin up, if he closed that one.
const ENDS := {"pie": "Pie on hold.", "pump": "Two hundred balloons.", "mayor": "A calendar with one day circled.", "book": "A book about AMBUSHES.",
	"numbers": "Candles.", "birds": "A pigeon that watches one man's door.", "tenders": "A tower of tenders.", "ducks": "Ducks in ceremonial hats.",
	"fedora": "Thirty four fedoras.", "falls": "A waterfall of honey mustard.", "drivein": "Nine reels of me in a bath.", "truthcon": "A whole town practicing my voice."}


## The loose ends he's found so far, in the order they're written.
func ends() -> Array:
	return ENDS.keys().filter(func(k: String) -> bool: return int(G.cases.get(k, 0)) < 0).map(func(k: String) -> String: return ENDS[k])


func _enough() -> bool:
	return at_least("after") and not G.cases.has("last") and G.special == "" and int(G.cases.get("bingo", 0)) < 0 and ends().size() >= ENOUGH


## The files that would get him to The Board, if everything's over but he hasn't got enough of them. They get a red pin.
func pinned() -> Array:
	if not at_least("after") or G.cases.has("last") or G.special != "" or int(G.cases.get("bingo", 0)) >= 0 or ends().size() >= ENOUGH: return []
	return ENDS.keys().filter(func(k: String) -> bool: return int(G.cases.get(k, 0)) >= 0 and Cases.could(k))


## He says so, once, and they all turn up in The Files, whether or not there was room for them.
func _pin_them() -> void:
	if pinned().is_empty() or G.looked.has("pinned"): return
	G.looked["pinned"] = 1
	for k: String in pinned(): Pace.sub("off")[k] = 1
	var n := ENOUGH - ends().size()
	await g.talk([["Norb", "The Board's nearly a picture. It's got a few holes in it, that's all."], ["Norb", ("One more loose end, and I'd see it." if n == 1 else "%s more loose ends, and I'd see it." % ["Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"][n - 2]) + " I've put a red pin in the files that'd have one."]])
	Pace.look_round(self)


func _to_the_board() -> void:
	G.cases["last"] = 0
	G.follow = "last"
	g.lock()
	await g.wait(1.0)
	g.loose()
	await g.talk([["Norb", "Hang on. That's %d cases closed. And every loose end smells the same." % Cases.closed()], ["Norb", "%s It all comes out somewhere. I need The Board." % " ".join(ends().slice(0, 4))]])


func _theory() -> void:
	await LastParty.new(self).theory()
	G.cases["last"] = 1
	G.follow = "last"
	G.save()


func _party() -> void:
	await LastParty.new(self).enter()


func _decorate() -> void:
	if g.place.things.has("cake"):
		return
	var p := g.place
	p.put("sign", 108.0, 51.25, 0, {"t": "HAPPY 34TH NORBERT!", "w": 6.0, "h": 0.9, "y": 1.5, "px": 0.55, "c": "d8527a"}, {"free": true})
	for q: Array in [[103.0, 52.2], [104.6, 51.8], [111.6, 51.8], [113.2, 52.2], [102.8, 58.6], [113.2, 58.8]]:
		p.put("balloons", q[0], q[1], q[0] * 40.0, {}, {"free": true})
	p.put("tendercake", 108.0, 57.4, 0, {}, Places.u("cake", "The tender cake", "Three tiers. Honey mustard frosting. It's the most beautiful thing anybody's ever breaded for me."))
	p.put("bulb", 105.5, 56.0, 0, {"lc": "ffd8a0", "e": 1.6, "r": 8.0}, {"free": true})
	p.put("bulb", 110.5, 56.0, 0, {"lc": "ffb0e0", "e": 1.6, "r": 8.0}, {"free": true})


## Whoever he is when he isn't Norb: what they say about things.
static func other() -> GDScript:
	return OneMore if G.hero == OneMore.KID else TookToo if G.hero in TookToo.HEROES else Moms if G.hero == "Barb" else Flock if G.hero == "Goose" else Zibs


func look(id: String) -> void:
	var q: Dictionary = g.place.things[id]
	if q.has("door") and q.door.lock != "":
		Sound.play("locked")
		if await Waits.door(self, id): return
		g.bark(q.door.lock)
		return
	if G.hero != "Norb":
		var shrugs: Array = other().SHRUGS
		g.bark(other().LOOKS.get(id, shrugs[absi(id.hash()) % shrugs.size()]))
		return
	if id == "gobag" and at_least("pants"):
		g.bark(Fresh.of(["They came. And it was sitting right here. Eleven feet away.", "Twenty five years it's been packed. It's never once been anywhere.", "I've moved it closer to the bed. Then I moved it back. It's got its spot."]))
		return
	if id == "golfballs" and at_least("signs"): # he's met him since
		g.bark("There's one with a name on it. \"KEVIN.\" ...I KNOW a Kevin.")
		return
	g.bark(FirstGames.twice(id, LookedTwice.of(id, q.look)) if q.look != "" else Glances.of(id))
	if q.look != "" and not G.looked.has(id):
		G.looked[id] = true


## Goes through somebody's things, the first time. After that it is just a drawer.
func _rummage(id: String) -> void:
	if not Loot.full(g.place, id):
		if id.begins_with("x_") or g.place.things.has(id) and g.place.things[id].has("kind") and g.place.things[id].look == "":
			g.bark(Fresh.of(["Empty. I've already kept it all safe.", "Just my own fingerprints. ...I should wipe those.", "Nothing left but dust. I've got dust at home.", "I've been here. I left it tidier than I found it.", "Still empty. I checked in case it had thought about it.", "I've done this one. I'm nothing if not thorough.", "It's just as empty as I left it. That's good storage.", "No. I remember this one. We've got nothing left to say to each other.", "The bottom. I know it well.", "Nobody's put anything back. I'd have been touched.", "I could look again. ...I looked again."]))
		else:
			await look(id)
		return
	if not id.begins_with("x_") and g.place.things[id].look != "":
		await look(id)
	var list := Loot.inside(g.place, id)
	G.looked["got_%s_%s" % [g.place.key, id]] = 1
	Traits.learn("rummage", 2.0)
	var hats := list.filter(func(k: String) -> bool: return not Loot.words(k).is_empty())
	for k: String in list: # it's all his before he's looked at it, so stopping halfway loses nothing
		if k in hats: G.owned.append(k)
		else: G.finds[k] = int(G.finds.get(k, 0)) + 1
	G.save()
	if list.is_empty():
		Sound.play("step", -12.0, 1.3)
		if id.begins_with("x_") or g.place.things[id].look == "": g.bark(Loot.nothing(g.place, id)) # or he's already said something
		await Extras.searched(self, id)
		G.save()
		return
	await g.play(Loot.Rummage.new({"name": g.place.things[id].name, "list": list}))
	for k: String in hats: await _new_hat(k, true)
	await Extras.searched(self, id)
	if not G.did("first_finds") and now.id != "photos": # he's being told enough, that hour
		G.flags["first_finds"] = true
		g.ui.toast("Found things", "They're in the coat (%s)." % Controls.key("bag"))
	G.save()


func _new_hat(k: String, found := false) -> void:
	var h := Loot.words(k)
	if k not in G.owned: G.owned.append(k)
	Sound.play("win")
	g.ui.toast("New hat: %s (%d of %d)" % [h[1], Loot.hats_found(), Loot.HATS.size()], h[2], Color("ff9ad8"))
	if G.looks.get("hat", "fedora") == "fedora":
		g.dress("pick", k)
	if Loot.hats_found() == Loot.HATS.size():
		await g.talk([["Norb", "That's all of them. That's every hat there is."], ["Norb", "I've got one head. I've made some mistakes."]])
	else:
		g.bark(Fresh.of(FirstGames.HATTED[0 if found else 1]))


func usable(id: String) -> bool:
	if Dreams.on != "":
		return id == Dreams.at() or g.place.things[id].look != ""
	if now.get("on", {}).has(id) or case_at(id) != "":
		return true
	if id.begins_with("@"):
		return g.place.folk.has(id.substr(1)) and g.place.folk[id.substr(1)].pose != "asleep" and not id.begins_with("@Guard")
	if id.begins_with("hide"):
		return not g.guards.is_empty() or Tucked.kind_of(g, id) != "" # he'll get in a bush whether anybody's after him or not
	if Glances.scenery(id): return false
	var q: Dictionary = g.place.things[id]
	if q.has("door"):
		return q.door.lock != ""
	return G.hero == "Norb" or not id.begins_with("x_")


func wants(id: String) -> bool:
	var c := case_at(id)
	return now.get("on", {}).has(id) or c != "" and Pace.marks(c) and id not in TWINS.values() or (id == "radio" and G.did("heard") and not OnAir.next("basement").is_empty()) or (id == "wpudmic" and not OnAir.next("hill").is_empty()) or _they_want(id)


## The files in extras/ get asked a few times a second, and not every frame: there are a lot of them, and it's for everybody he
## stands near.
var _asked := {}
var _asked_at: Array = []
func _they_want(id: String) -> bool:
	if g.robot: return Extras.wants(id)
	var at := [int(G.seconds * 4.0), G.place, G.step, g.busy]
	if at != _asked_at:
		_asked_at = at
		_asked.clear()
	if not _asked.has(id): _asked[id] = Extras.wants(id)
	return _asked[id]


func verb(id: String) -> String:
	if Dreams.on != "" and not id.begins_with("@"):
		return "Look at: " + g.place.things[id].name
	var v: Dictionary = now.get("verbs", {})
	if v.has(id):
		return v[id]
	if _asleep(id): return "Shove"
	if id.begins_with("dc_pot"): return "Fill up"
	if id.begins_with("so_"): return Stakeout.verb(id)
	if id.begins_with("nt_"): return {"nt_mom": "Read Mom's note", "nt_jigsaw": "Look at the jigsaw"}.get(id, "Read the sign")
	if id == "daycal": return Daily.verb()
	var more := Extras.verb(id)
	if more != "" and case_at(id) == "": return more
	if case_at(id) != "" and not id.begins_with("@"):
		var c := case_at(id)
		if c.begins_with("c_") and Cases.find(c).stops.size() == 1: return Cases.find(c).title
		return "Investigate: " + g.place.things[id].name
	if id.begins_with("@"):
		return "Talk to " + id.substr(1).get_slice(",", 0)
	if id.begins_with("hide"):
		return "Hide in the locker"
	match id:
		"up", "zup": return "Go upstairs"
		"down", "zibdown": return "Go downstairs"
		"pc": return "Use the computer"
		"radio": return "Tune the radio" if OnAir.next("basement").is_empty() else "Go on the air"
		"hatch": return "Go down the hatch" if _hatch_open() else "Hatch"
		"underup": return "Climb up to the basement"
		"bed": return "Go to bed"
		"scope": return "Look at the sky"
		"swampfile": return "The Petty Drawer" if Petty.ready() else "Filing cabinet"
		"redphone": return "The Tip Line" if Tips.on() or not Tips.ready() else "Answer the Tip Line"
		"campfire": return "Toast a marshmallow"
		"wpudmic": return "Look at the microphone" if OnAir.next("hill").is_empty() else "Go on the air. For real."
		"cork": return "Look at The Board"
		"exmat": return "Stand on the mat"
		"cabinet": return "Open the case files"
		"chart": return "Look at Mom's chart"
		"toss": return "Hat a gnome"
		"eattable": return "Enter the contest"
		"race": return "Bet a bottle cap"
		"minifridge", "fizz": return "Have a Mountain Fizz"
		"cat", "zcat": return "Pet " + g.place.things[id].name
		"farmsign": return "Walk to Tillery Farm"
		"townsign": return "Walk back to town"
		"busstop": return "Take the Number 9" if at_least("beds") else "Read the schedule"
		"busback": return "Take the bus back to town"
	if G.hero == "Norb" and Loot.full(g.place, id):
		return "Go through: " + g.place.things[id].name
	return g.place.things[id].name


## The thing or spot in this place that the goal leads to next, or nothing.
func goal_id() -> String:
	if Dreams.on != "":
		return Dreams.at()
	var a: Variant = now.get("at", "")
	if a is Callable:
		a = a.call()
	if a == "":
		return ""
	return _way(now.get("goal_in", now.place), a)


## Turns "place:thing" into the thing itself, or the way there from here.
func _way(p: String, a: String) -> String:
	if ":" in a:
		p = a.get_slice(":", 0)
		a = a.get_slice(":", 1)
	var back: String = Extras.table("PLACES").get(G.place, {}).get("out", "") # a door in extras/ knows its own way out
	if back != "" and p != G.place: return back
	if p == "up_town" and G.place != p: # up the end of Maple Street
		if G.place == "pudding": return "up_way"
		p = "pudding"
	if p == "bk_woods" and G.place != p: # through the trees
		if G.place == "pudding": return "bk_way"
		p = "pudding"
	if G.place == "under" and p != "under":
		return "underup"
	if p == "under" and G.place != "under":
		if G.place == "basement": return "hatch"
		p = "basement"
	if G.place == "con" and p != "con":
		return "conexit"
	if p == "con" and G.place != "con":
		p = "home"
		if G.place == "home": return "contube"
	if p == "zib" and G.place not in ["zib", "home"]: # down his stairs, on Mild Street
		p = "home"
	if G.place in ["hill", "lake", "fair", "school"] and p != G.place:
		return G.place + "bus"
	if p in ["hill", "lake", "fair", "school"] and G.place != p: # the same bus as the mall
		p = "mall" if G.place != "mall" else "pudding"
	if p != G.place:
		a = {"basement>pudding": "up", "pudding>basement": "down", "pudding>farm": "farmsign", "farm>pudding": "townsign", "basement>farm": "up", "farm>basement": "townsign", "home>zib": "zibdown", "zib>home": "zup",
			"pudding>east": "busstop", "east>pudding": "busback", "east>basement": "busback", "east>farm": "busback", "basement>east": "up", "farm>east": "townsign", "bunker>east": "bunkerup",
			"basement>home": "up", "pudding>home": "lanepad", "east>home": "busback", "farm>home": "townsign", "zib>pudding": "zup", "zib>basement": "zup", "home>pudding": "homepad", "home>basement": "homepad", "home>east": "homepad", "home>farm": "homepad",
			"pudding>mall": "busstop", "basement>mall": "up", "farm>mall": "townsign", "east>mall": "busback", "mall>pudding": "mallbus", "mall>basement": "mallbus", "mall>farm": "mallbus", "mall>east": "mallbus", "mall>home": "mallbus", "mall>moon": "mallbus",
			"home>mall": "homepad", "moon>mall": "mooncar", "zib>mall": "zup", "zib>farm": "zup", "zib>east": "zup",
			"home>moon": "mothercar", "moon>home": "mooncar", "basement>moon": "up", "pudding>moon": "lanepad", "east>moon": "busback", "farm>moon": "townsign", "zib>moon": "zup", "moon>pudding": "mooncar", "moon>basement": "mooncar", "moon>east": "mooncar", "moon>farm": "mooncar"}.get(G.place + ">" + p, "")
	return a


## Where the case he is following leads next.
func case_id() -> String:
	var n := Cases.next(G.follow) if G.follow != "" and on_it() and Dreams.on == "" else {}
	if n.is_empty() or case_wait(G.follow) != "": return ""
	if n.has("amiss") and not g.robot and G.place == n.get("place", "pudding") and _tried(G.follow, n) < 2 and _beside(n.at): return "" # he's in the room, looking for it. The arrow's back once he's been wrong twice
	return Waits.stand_in(g.place, _way(n.get("place", "pudding"), n.at))


## The town's one big place: from the other end of it, he still needs to be shown the way home.
func _beside(id: String) -> bool: return g.norb != null and g.place.things.has(id) and g.norb.position.distance_to(g.place.things[id].at) < 9.0


func _tried(k: String, s: Dictionary) -> int: return s.amiss.keys().filter(func(id: String) -> bool: return G.looked.has("amiss_%s_%s" % [k, id])).size()


## Why a case can't go on just now, if it can't. It's never the player's fault.
func case_wait(k: String) -> String:
	var n := Cases.next(k)
	if n.is_empty() or at_least("after"):
		return ""
	var there: String = (n.at as String).get_slice(":", 0) if ":" in n.at else n.get("place", "pudding")
	if there not in SPACE and G.place in SPACE + ["ship"]:
		return "It's back on Earth. It'll keep till I'm home."
	if n.at == "@Mom" and now.get("mom_away", false):
		return "Mom's out. Nobody knows where. It'll keep till she's back."
	return ""


## What to do next about a case, in his words.
func case_hint(k: String) -> String:
	var why := case_wait(k)
	if why != "": return why
	var n := Cases.next(k)
	var late := Waits.note(g, n)
	return " ".join([str(n.get("hint", "")) + Aim.note(n) + late + Tonight.note(k), AfterHours.when_in(n.get("at", "")) if late == "" else ""]).strip_edges()


## The way to something in another place, if he knows it by now: [the place, the thing], or nothing if he'd have to find his own way.
func trip_to(there: String, at: String) -> Array:
	if there == G.place or not G.did("been_" + there):
		return []
	var to := _way(there, at)
	var from := G.place
	for i in 7: # every door on the way has to be one that's only a door
		if to == "" or now.get("on", {}).has(to): break
		G.place = GATES.get(to, there if there in ["pudding", "east", "mall", "hill", "lake", "fair", "school"] else "pudding")
		if G.place == there: break
		to = _way(there, at)
	var ok := G.place == there
	G.place = from
	return [there, at.get_slice(":", at.count(":"))] if ok else []


func target(a := goal_id()) -> Variant:
	if g.place.things.has(a):
		return g.place.things[a].at + Vector3(0, 2.2 if a.begins_with("@") else 1.8, 0)
	if g.place.spots.has(a):
		return g.place.spots[a] + Vector3(0, 0.6, 0)
	return null


## How often he's been caught in this step, and whether they've stopped looking.
var tally := 0
var let_by := false
var _tally_of := ""
const LET_BY := 5 # after this many, somebody offers


## How far they can see, and how quickly they're sure. A bit less every time, from the third on.
func easier() -> float: return 1.0 - clampf((tally_now() - 2) * 0.09, 0.0, 0.45) if G.special in ["", "claus"] else 1.0


func tally_now() -> int:
	if _tally_of != str(now.get("id", "")):
		_tally_of = str(now.get("id", ""))
		tally = 0
		let_by = false
	return tally


## Whether there's anybody to be let past here, and he's had a fair go at it.
func skippable() -> bool:
	if tally_now() < 3 or let_by or G.special not in ["", "claus"]: return false
	return G.place == "moon" and not G.did("moon_off") if g.guards.is_empty() else now.has("caught")


## From the pause menu, or because he's been sent back enough times. The story carries on just the same.
func let_him_by() -> void:
	tally_now()
	let_by = true
	if g.guards.is_empty(): return # the Moon: it clouds over
	for q: Dictionary in g.guards: q.saw = 0.0
	if g.guards.any(func(q: Dictionary) -> bool: return is_instance_valid(q.p) and q.p.who.begins_with("Mom")): g.bark("She's started humming. She won't look back now. She never looks back when she's humming.")
	else: g.bark("He's shut his eyes. He's still walking. I respect it." if g.guards.size() == 1 else "They've all shut their eyes. That's not in the training.")


## A few times in, something that helps. A few more, and a way past.
func _helped() -> void:
	if not now.has("caught") or now.has("horde") or G.special not in ["", "claus"]: return
	var mom := g.guards.any(func(q: Dictionary) -> bool: return is_instance_valid(q.p) and q.p.who.begins_with("Mom"))
	if mom and tally == 2: await g.talk([["Norb", "She stops, she says something nice about a hedge, and then she looks back. So when she stops, I stop. A good long way behind."]])
	elif mom and tally == 3: g.ui.toast("The yellow's what she can see", "Stay behind it. On a \"?\", step back. %s sneaks, and she can't see you from so far. If you drop behind, she waits." % Controls.key("sneak"), UI.AMBER)
	elif tally == 2: await g.talk([["Norb", "They walk to the end, they stop, and they turn around. So I go when I can see the BACK of somebody's head."]])
	elif tally == 3: g.ui.toast("The yellow's what they can see", "Stay behind it. On a \"?\", step back. From behind, hold %s and he'll nod right off." % Controls.key("lecture"), UI.AMBER)
	elif tally >= LET_BY and (tally - LET_BY) % 3 == 0:
		g.lock()
		await say("Norb", "That's %d times. There's no shame in a professional courtesy." % tally)
		right = 1 if g.robot else -1
		var i := await g.ask(["Once more. I've nearly got it.", "Let me by. Just this once."])
		right = -1
		g.hush()
		g.loose()
		if i == 1: let_him_by()


func caught() -> void:
	g.lock()
	tally_now()
	if now.has("caught"): tally += 1 # out in town, somebody else sees to it
	Badges.seen()
	g.stage.shake = 0.3
	if now.has("caught"):
		if not await Nabbed.by(self): await now.caught.call()
	elif not await Extras.caught(self):
		await g.wait(0.4)
		await g.go(G.place, now.get("spot", "cell"))
		g.ui.fade(0.0, 0.4)
	g.loose()
	await _helped()


## Everywhere an oddity can be photographed from: any of the gnomes will do, and any side of the pond.
func sights(id: String) -> Array:
	var l: Array = []
	if not g.place.things.has(id): return l
	l.append(g.place.things[id].at)
	if G.place != "pudding": return l
	if id == "gnome0":
		for i in range(1, 9):
			if g.place.things.has("gnome%d" % i): l.append(g.place.things["gnome%d" % i].at)
	elif id == "duckpond": # the sign's at one end of it
		for q: Vector2 in [Vector2(38.5, 47.5), Vector2(35.5, 47.5), Vector2(41.5, 47.5)]: l.append(Vector3(q.x, 0, q.y))
	return l


## What he hasn't got yet of the three they tell him to try.
func still_odd() -> String:
	var l: Array = [["duckpond", "the duck pond"], ["stevebox", "Steve's mailbox"], ["gnome0", "the gnomes next door"]].filter(func(q: Array) -> bool: return q[0] not in G.photos).map(func(q: Array) -> String: return q[1])
	var s := ", ".join(l)
	return "Get close to one of these: %s." % s if l.size() > 1 else "Get close to %s, or anything else that isn't right." % (s if s != "" else "the jukebox")


## On the ship, it's in the little tray at reception. Or it's under a cow.
func no_camera() -> bool: return G.place == "ship" and now.get("id", "") in ["trust", "sneak1", "sneak2", "cow47", "lanyard", "records", "snack"]


func photographed(id: String) -> void:
	if now.has("photo"):
		await now.photo.call(id)
		_check()


func robot_pick(options: Array) -> int:
	if right >= 0:
		return right
	return randi() % options.size()


func say(who: String, words: String) -> void:
	await g.say(who, words)


## Music for a scene. It lasts till nobody's holding him any more, and then the place has its own tune back. "" is a silence.
var _scored := false
var _scored_for := 0.0
func score(tune: String) -> void:
	_scored = true
	_scored_for = 0.7
	Sound.music(tune)


## A step can have a "tune" of its own as well, in its own place: _scoring sees to it when one ends or begins.
func _scoring(dt: float) -> void:
	if _scored:
		_scored_for = 0.7 if g.tied() else _scored_for - dt
		if _scored_for > 0.0: return
		_scored = false
	elif _own_tune == now.has("tune") or g.tied(): return
	if g.place == null: return
	_own_tune = now.has("tune")
	Sound.music(g.tune())


## On his way somewhere, with nobody talking and nobody after him, he goes back over it all.
var _own_tune := false
var _walked := 0.0
var _walked_in := ""
func _process(dt: float) -> void:
	if g.playing and not g.robot and not now.is_empty(): _scoring(dt)
	if not g.playing or g.robot or g.norb == null or g.place == null or now.is_empty() or G.hero != "Norb" or G.special != "": return
	if now.id == "pie" and G.place == "pudding" and g.place.inside_house == "" and not g.tied() and not G.did("daylight"):
		G.flags["daylight"] = true
		g.bark("Daylight. I'd heard it was still going." if Hours.light(g.hour) else "Outside. At night. It's just a bigger basement.")
	if _walked_in != now.id:
		_walked_in = now.id
		_walked = 0.0
	if g.norb.speed < 0.5 or g.tied(): return
	_walked += dt
	if not FirstGames.MULLS.has(now.id) or g.alarm > 0.0 or g.norb.talking > 0.0 or Track.now() != Track.STORY or G.place not in [now.place, "pudding"]: return
	var l := FirstGames.mull(now.id, _walked)
	if l != "": g.bark(l)


var _mused: Array = [] # so he doesn't say the same thing twice in an evening
func muse() -> String:
	if G.hero != "Norb":
		return Fresh.of(other().SHRUGS)
	if G.place == "east":
		return Fresh.of(Thinking.with(self, ["Nine miles from my chair. I can feel it from here.", "The fork's watching me.", "This is the furthest I've ever been from a couch."]))
	if G.place == "pudding" and g.place != null and g.place.inside_house == "":
		var t := Opinions.here(g.place, g.norb.position) # there may be something to say about where he's standing
		if t != "": return t
	if G.place == "bunker":
		return Fresh.of(Thinking.with(self, ["I'm fitting in. I hate it.", "Everything's beige. I can taste it.", "Don't explain things. Don't explain things. Don't explain things."]))
	var l := ["I check behind me every ninety seconds. So far it's been fine. That's how you know it works.", "Is that a drone or a bird? Is there a difference?", "I could go for a cold meatloaf.", "Twenty years I've trained for this. Mostly sitting.",
		"I'm not lost. I'm letting it come to me.", "If I stand still for long enough, I'm SCENERY. It's how the pros do it.", "My left knee's picking something up. It's either rain or Cleveland.", "I had a thought. It was a good one. It had a HAT on.",
		"I'm not tired. I'm conserving evidence.", "There's a pocket in this robe I've never found the BOTTOM of.", "Somebody's got to stand here. It might as well be somebody qualified.", "I've been practicing my signature. For when they need it. On the treaty.",
		"I could be in my chair right now. My chair could be wondering.", "I've counted the windows. There's one more than yesterday.", "I wonder if the chair's still warm. I wonder if it's TOO warm.", "I'll just rest my eyes. One at a time. In shifts."]
	var now_ := fposmod(G.hour, 24.0)
	if now_ > 12.0 and now_ < 16.0: l += ["I've told the forum I'd be back by four. Nobody asked. I like to be clear."]
	if now_ > 14.4 and now_ < 15.0: l += ["It's 2:40. I'm normally on my second sit."]
	if now_ > 21.0 or now_ < 4.0: l += ["This is my best time of day. Nobody's up to tell me it isn't.", "The dark's just the light with its back turned."]
	if G.place == "ship":
		l = ["It smells like a dentist's fish tank.", "Best day of my life. Worst day of my life. Tuesday.", "Nobody on the forum is going to believe the carpet."]
	elif G.place == "home":
		l = ["Another planet, and there's STILL a gift shop.", "My knees feel great here.", "I wish I'd charged something. Anything."]
	if G.place == "basement": l = l.filter(func(t: String) -> bool: return "chair" not in t and "drone" not in t) # it's right there, and there's no sky
	l = Thinking.with(self, l)
	var fresh := l.filter(func(t: String) -> bool: return t not in _mused)
	if fresh.is_empty():
		_mused.clear()
		fresh = l
	_mused.append(fresh.pick_random())
	return _mused.back()


## He reads the paper, and then he tells it what he thinks.
func _paper() -> void:
	var first := not G.looked.has("post")
	var about_me: bool = Post.issues().any(func(q: Array) -> bool: return not q[0].begins_with("_") and not G.looked.has("post_" + q[0]))
	await g.play(Post.Page.new())
	G.save()
	if about_me:
		g.bark(Fresh.of(["\"LOCAL MAN.\" I've got a name.", "They got it wrong. That's how I know I'm close.", "My thumb's in the paper. MOTHER! MY THUMB'S IN THE PAPER!", "I'm writing a letter to the editor. It's my ninetieth.", "I'm keeping this one. I'm keeping ALL of them."]))
	else:
		g.bark(_news())
	if first:
		g.ui.toast("The Pudding Post", "He's signed up. New ones come to the mailbox at home, too.")


func _news() -> String:
	if at_least("after"): return "\"SPACESHIP PAYS PARKING TICKET. SHERIFF: 'FOUR DOLLARS OF GAS.'\""
	if at_least("signs"): return "\"LARGE SHADOW OVER TOWN. SHERIFF: 'GAS.'\""
	if at_least("bill"): return "\"BOWLING LEAGUE NIGHT TONIGHT. PLUNKETT FAVORED.\""
	if at_least("cows_look"): return "\"COWS STACKED. FARMER: 'GOOD FOR THEM.'\""
	return "\"LOCAL MAN SEES LIGHTS AGAIN.\" There's a photo of me. They cropped out the lights."


# ---------------------------------------------------------------- who is about, and what they say

func people(p: String) -> void:
	var pl := g.place
	var mom: Person = pl.folk.get("Mom")
	var kept: Array = [mom.position, mom.rotation.y, mom.pose] if mom and is_instance_valid(mom) and mom.has_meta("stays") and not pl.filling else []
	for n: String in pl.folk.keys():
		pl.drop(n)
	g.guards.clear()
	var ch := chapter()
	var night: bool = g._light_to > 20.0 or g._light_to < 6.0
	match p:
		"pudding":
			Places.moms_car(pl)
			if not now.get("mom_away", false):
				var turn := 180.0 if ch < 3 else 200.0
				mom = pl.person("Mom", 18.6, 29.5, turn, "stand")
				var home := [mom.position, deg_to_rad(turn), "stand"]
				if FirstGames.her_show(): FirstGames.stay(mom, Vector3(8.75, 0, 31.4), 80.0, "sit", home)
				elif not kept.is_empty(): FirstGames.stay(mom, kept[0], rad_to_deg(kept[1]), kept[2], home) # she was in a scene a moment ago
			pl.person("Mrs. Hendershot", 30.4, 32.0, 20)
			pl.person("Sheriff Buckley", 79.6, 28.2, 0, "sit")
			pl.person("Ms. Quill", 70.4, 32.3, 0)
			pl.person("Kiran", 111.4, 28.5, 0)
			pl.person("Wanda", 12.4, 56.9, 0)
			pl.person("Dot", 37.3, 59.0, 270)
			if ch < 4 and (not night or Hours.whole()) or ch == 4 and not at_least("tail"): # and then he's bowling
				pl.person("Regular Steve", 47.4, 35.0, 0)
			if ch == 1:
				pl.person("Brad", 41.0, 60.6, 0, "point")
			if int(G.cases.get("crunch", 0)) >= 3 and not pl.folk.has("Brad"): # caught, with a salad
				pl.person("Brad", 96.0, 32.6, 0, "point")
			if at_least("after"):
				pl.person("Regular Steve", 47.4, 35.0, 0, "cheer")
				pl.person("Brad", 96.0, 32.6, 0, "point")
				pl.person("Gus", 94.4, 31.4, 90)
			pl.remove("groceries")
			if int(G.cases.get("numbers", 0)) == 2: # everybody's order, and one of the everybodies
				pl.put("groceries", 34.9, 60.45, 0, {"n": 14}, {"id": "groceries", "name": "Paper bags", "look": "Fourteen of them, in a row. They're all the same.", "free": true})
				pl.person("Mr. Olmstead", 32.6, 58.6, 40)
		"school":
			if cases_open():
				pl.person("Mr. Moss", 33.4, 21.2, 40)
		"farm":
			pl.person("Gus", 18.6, 27.4, 60)
		"east":
			pl.person("The Mattress King", 9.8, 19.7, 0)
			pl.person("The Mattress Queen", 25.0, 19.7, 0)
			pl.person("Desmond", 40.6, 18.7, 0)
			pl.person("Ranger Pip", 68.2, 22.4, 0)
			pl.person("Carl", 7.6, 55.7, 0)
			pl.person("Bird Man", 45.4, 13.5, 0)
			pl.person("Soup Man", 48.4, 13.5, 0)
			pl.person("Moon Lady", 51.4, 13.5, 0)
			if G.did("case_room6") or int(G.cases.get("room6", 0)) >= 2:
				pl.unlock("room6")
				pl.person("Brad", 46.6, 22.6, 90, "stand")
		"home":
			if G.hero == "Zib":
				pl.person("Glorna", 66.4, 12.6, 0)
			pl.person("Vleem", 37.0, 27.0, 120)
			pl.person("Vleem 2", 44.0, 31.0, 300)
			pl.person("Vleem 3", 31.0, 32.6, 0)
			pl.person("Little Vleem", 42.0, 25.6, 30, "cheer")
			if at_least("moms") and G.hero == "Norb":
				pl.person("Glorna", 66.4, 10.6, 0)
		"con":
			if G.hero == "Norb":
				pl.person("Blad", 41.0, 21.4, 0)
				pl.person("Professor Gloob", 14.0, 5.8, 0)
				pl.person("Costume seller", 9.2, 21.5, 60)
				pl.person("Human Fan", 20.0, 22.0, 200, "cheer")
		"mall":
			pl.person("Reginald", 11.0, 7.8, 0)
			pl.person("Tammy", 36.6, 7.9, 0) # beside her stall: behind it there's only the awning to see
			pl.person("Hank", 47.6, 7.9, 0)
			pl.person("Santa", 11.4, 36.5, 0, "sit")
			pl.person("Gary", 54.4, 30.6, 300)
			if int(G.cases.get("solder", 0)) >= 0:
				var knows := int(G.cases.get("solder", 0)) > 2 # till he's had a look at that chin, it's only somebody in a line
				pl.drop(Caught.LINE if knows else "Dad")
				pl.person("Dad", 24.6, 11.5, 0, "sit", "" if knows else Caught.LINE)
		"hill":
			pl.person("Lonesome Lou", 39.0, 8.9, 180, "sit")
			pl.person("The Guru", 3.6, 16.9, 60, "sit")
			if int(G.cases.get("hangup", 0)) != 0:
				pl.person("June", 11.0, 28.2, 90)
				pl.person("Earl", 7.8, 28.2, 270)
		"under":
			var awake := G.did("case_knock") or int(G.cases.get("knock", 0)) > 1
			pl.person("Mr. Underhill", 8.4, 5.1 if not awake else 5.9, 0, "sit" if not awake else "stand")
			pl.person("Marjorie", 21.5, 4.7, 0)
			pl.person("Duke", 40.2, 9.2, 300)
			pl.person("Doris", 54.6, 5.4, 0)
			pl.person("Clarence", 37.6, 28.0, 160)
		"fair":
			pl.person("Madame Ounce", 27.6, 19.2, 0)
			pl.person("Lonnie", 16.3, 19.2, 340)
			pl.person("Nan", 12.6, 31.8, 300)
			pl.person("Skip", 65.6, 15.6, 330, "bored")
			pl.person("Chuck", 29.0, 43.8, 30)
			pl.person("Carl, fair", 28.4, 35.0, 200)
			if int(G.cases.get("spook", 0)) < 0 or int(G.cases.get("spook", 0)) >= 2:
				pl.person("Gleeb", 14.6, 10.6, 30)
				pl.person("Sploosh", 16.0, 12.4, 300)
		"lake":
			pl.person("Ranger Peg", 29.8, 23.4, 200)
			pl.person("The Grand Brim", 14.0, 34.4, 0)
			pl.person("Brother Len", 10.9, 38.6, 60, "sit")
			pl.person("Brother Gerald", 17.1, 38.6, 300, "sit")
			var t := int(G.cases.get("todd", 0))
			if t < 0 or t >= 3:
				pl.person("Todd", 31.6, 35.2, 30)
		"moon":
			pl.person("Kevin", 38.0, 5.7, 0)
			if G.did("moon_left"):
				pl.person("Vleem", 24.0, 12.0, 300)
				pl.person("Little Vleem", 25.0, 13.0, 200, "cheer")
				pl.unlock("staffin")
		"zib":
			if at_least("meet_zib") and G.hero == "Norb":
				pl.person("Zib", 6.2, 4.0, 40)
	if p == "dream":
		Dreams.people(pl)
	elif now.has("cast"):
		var was := {}
		for n: String in pl.folk: was[n] = pl.folk[n].position
		now.cast.call()
		if now.has("need"): # the story's put them there, so they don't wander off till it's done with them (astir.gd)
			for n: String in pl.folk:
				if not was.has(n) or was[n] != pl.folk[n].position: pl.folk[n].set_meta("cast", now.id)
	var pl_doors := {"wait_door": "waiting_done", "exam_door": "", "cow_door": "", "records_door": "", "bridge_door": ""}
	if p == "pudding" and at_least("lane13"):
		pl.unlock("staffdoor")
	if p == "pudding" and G.did("party"):
		pl.unlock("bingodoor")
		_decorate()
	if p == "pudding":
		Mayor.square(pl)
		Mayor.sign_(pl)
		Petty.people(pl)
		Study.furnish(pl)
	if p == "basement":
		Chores.furnish(pl)
		Photos.line(pl)
		Tips.furnish(pl)
		Daily.furnish(pl)
		if Tips.ready() and not Tips.on() and cases_open() and G.follow == "":
			Sound.play("ring", -12.0)
		if int(G.cases.get("solder", 0)) < 0:
			pl.person("Dad", 12.2, 2.4, 180)
			if pl.things.has("workbench"): pl.things.workbench.look = "Dad's workbench. I don't have to dust around it any more. He does that."
	if p == "basement" and at_least("signs"):
		pl.unlock("storage_door")
	if not _busy_enter: Pace.look_round(self) # and if it's a new step, that does it
	Extras.people(pl)
	Stakeout.furnish(pl)
	Notices.furnish(pl, g.norb.position if g.norb else Vector3(-999, 0, -999))
	g.life.fill()


## 1 to 6 are the chapters of the story, 7 is everything after it.
func chapter() -> int:
	return steps[mini(at_now(), steps.size() - 1)].ch if not steps.is_empty() else 0


const CHATS := {
	"Mom": [["You're up! It's only {about}.", "There's meatloaf. There's always meatloaf.", "Did you take the trash out? I saw the trash. It looked in.", "I knocked twice. Twice means lunch. Three times means lunch is over.", "Your socks are on the radiator. I've put them in the order I'd wear them."], ["Those aren't your pants, hon.", "Abducted? That's nice. Did you eat?", "Wear a jacket if you're going to be taken.", "You missed supper, so I made you a plate. It's under the other plate.", "I told Ida you've been getting out more. I didn't say how."], ["The end of the world? What time, hon? I've got a chicken out.", "Did you make any friends up there? Not that I'd know where \"up there\" is.", "Your father believed in aliens. He mostly believed in the hardware store.", "Four minutes on defrost. And you have to STAND there, hon. It can tell."], ["Thursday's bowling. Don't wait up.", "Have you talked to anyone your own age lately?", "If the phone rings, let it do five. I like to know they mean it."], ["You were in space and you still didn't call."], ["Sit up straight. You're saving the world."], ["Zib's such a nice boy. He ate the coasters.", "Look at you. Shoes on. Twice in one week.", "I counted the forks. Eleven. We had twelve. I'm not upset. I'm just saying eleven.", "You went out at ten past nine, and you came home at twenty to four. I wrote it on the calendar. I drew a little sun."]],
	"Sheriff Buckley": [["{Part}, Norbert. Whatever it is, it's swamp gas.", "Eleven calls this week, Norbert. Ten were you. One was you doing a voice.", "I've got a form for this. It's the same form. I just change the date."], ["Swamp gas.", "We don't have a swamp. The gas took it.", "Did it have lights? Everything's got lights, Norbert. My refrigerator's got a light."], ["Stacked cows? Tall gas.", "I paced it out. It was forty one paces of gas.", "The cows aren't pressing charges. I asked. I had to crouch."], ["If I see one more light in the sky, I'm going to close my curtains.", "You say it was the size of a football field. Which end were you at?", "I punch out at five. Whatever you find at ten past, that's a tomorrow thing."], [""], ["There's a ship over my town, Norbert. I'm ninety percent sure it's gas.", "I've put out four cones. I don't know what else you do. I've only got four cones."], ["Zero crimes this week. One parking ticket. It was a spaceship. He paid it. Four dollars.", "That saucer's thirteen inches from the curb. The law says twelve. I let it go. I wanted you to know I let it go.", "I looked up, last night. On purpose. It was all right."]],
	"Mrs. Hendershot": [["I see you, Norbert. {clock}. Noted.", "You went out at four minutes past two, and you were back in at six minutes past. What was THAT for?", "Your mailbox flag's been up since Tuesday. I haven't slept."], ["They turned my gnomes. All nine. At night. I was watching, and I blinked.", "You scream very high. It sets off Mr. Pickles.", "That hedge is five foot four on your side. On my side, it's level."], ["Lights again last night. Your mother waved at them. Neighborly.", "Somebody's moved my left flowerpot. A quarter of an inch. I've let them know I know."], ["That Steve fellow asked me what a \"Tuesday\" tastes like.", "Your mother leaves at twenty four minutes past seven on Thursdays. Twenty three, if there's ice. I don't ask."], [""], ["I've logged that thing's plate number. It's double parked over a hydrant.", "I went over and asked it to keep the noise down. A man came out and apologized. He had a thumb on both sides."], ["All quiet. I don't care for it.", "{clock}. Norbert smiles. I had to look up how to spell it.", "I've filled the notebook. I've had to start on the back of the phone bill.", "You waved at me on Tuesday. I've put it in pen."]],
	"Regular Steve": [["HELLO FELLOW BIPED.", "I AM ENJOYING THIS LAWN IN THE NORMAL WAY.", "MY JOB IS BUSINESS.", "I HAVE TWO EYES AND I USE BOTH."], ["PLEASE DO NOT PHOTOGRAPH MY NORMAL HANDS.", "HOW IS YOUR WEATHER. MINE IS ALSO WEATHER."], ["I TOO SLEEP LYING DOWN.", "I HAVE EATEN ONE LUNCH TODAY. THAT IS THE NUMBER OF LUNCHES.", "MY FAVORITE SPORT IS THE SCORE."], ["THURSDAY IS BOWLING. I HAVE PRACTICED FALLING PINS.", "I OWN ONE HUNDRED AND SIX LAMPS. IT BECOMES A HOBBY AT ONE HUNDRED."], [""], ["I AM REGULAR STEVE. THIS IS MY REAL FACE. I AM SO TIRED.", "IF THE PLANET CLOSES, I WOULD LIKE MY DEPOSIT BACK. IT WAS TWO LAMPS."], ["EVERYBODY KNOWS NOW. NOBODY MINDS. I BOUGHT A LAMP TO CELEBRATE. THAT IS ONE HUNDRED AND SEVEN.", "I TOLD THE MAILMAN WHAT I AM. HE SAID I STILL HAVE TO MOVE MY CAR.", "WE ARE GOING TO SAY GOOD MORNING. YOU FIRST. I STILL COME IN EARLY."]],
	"Ms. Quill": [["Shh.", "The pencils go out eight inches long. They come back eight inches long."], ["Shh. Is it overdue, or are you?", "You've had \"They Walk Among Us\" out six times. It's about hedges."], ["UFOs are in Fiction. Fiction is in the basement. We don't have a basement.", "It's thirty one decibels in here. You make it thirty four. I'd like those three back."], ["Your mother's library card is older than the library.", "I lock up at eight. At one minute past eight, I whistle. Nobody's ever heard it."], [""], ["If the planet's canceled, are fines canceled? Asking for the budget.", "A gentleman from the ship asked for a map. I gave him Nebraska. It'll buy us an hour."], ["We've moved UFOs to Nonfiction. It took three of us and a cart.", "You brought one back on time. I've kept the slip. I showed my sister.", "One of them took out six books, and brought back seven. I don't have a stamp for that."]],
	"Kiran": [["No, I can't get you a \"government grade\" anything.", "That's the display model. You've been displaying it for an hour and ten minutes."], ["You've bought forty blank tapes and brought back forty blank tapes.", "You found a signal from the stars? Okay. Do you need a bag?", "Your loyalty card's full. It gets you a battery. Please come and get the battery."], ["Something up there keeps ordering batteries. Prepaid. I don't ask.", "I sold one cable today. He brought it back. I've had a whole day of that cable."], ["Thursday? Steve buys every lamp on Thursday.", "I can tell it's you by the sandals. You go flip, flop, \"well, actually\"."], [""], ["I closed early. There's a mothership. That's in my contract, actually.", "We do price match. Somebody up there's giving the whole town away for nothing."], ["Tourists. From space. They bought every blank tape I had.", "One of them asked if I was the King of Batteries. It was four in the afternoon. Nobody was here. I said yes.", "The saucer was under warranty. I looked it up. You missed it by a weekend."]],
	"Wanda": [["Sit anywhere, hon. Not there.", "They're poisoning the sky? That's a shame. Fries or slaw?", "That's your stool, hon. The one with the wobble. It didn't come with a wobble."], ["Thirty spoons went out. Twenty nine came back. I'm not mad. I'm counting.", "That pie had eight slices at eleven fifteen. It's got seven. I know where you were at eleven fifteen."], ["Gus says the cows came back taller.", "Soup of the day's been tomato since 1996. I still write it up every morning. People like to hope."], ["Your mom's a regular. Orders two coffees. Drinks one. Other one's gone anyway.", "Quiet, Thursdays. Everybody's bowling. I get all the napkin holders facing the same way, and then I look at them."], [""], ["On the house, sugar. If there's a house tomorrow.", "If that thing lands on us, the kitchen still closes at nine."], ["Got a booth for tentacles now. It's just a bigger booth.", "Fella from the ship sent his eggs back. Said they were looking at him. So I turned them over.", "You left a tip. Sixty two cents, all in a line. I've wiped around it."]],
	"Dot": [["Pump four's haunted. That's a nickel a gallon extra. Pump four doesn't exist.", "Restroom key's on the hubcap. Hubcap's a five dollar deposit. I've had one offer."], ["Someone bought all the corn nuggets and paid in buttons. I gave him change in smaller buttons.", "Fella put in four cents of gas. Took him ten minutes. He tipped."], ["A cow came in. Tried to use the phone. I said, \"That's a dime.\" She had one.", "That hot dog's a dollar. It was a dollar in March, when it was younger."], ["Barb bought eight pounds of beef and a \"get well soon\" balloon that says \"GET WELL SOON, PLANET\".", "I sold one lottery ticket today. He scratched it, and he put it back."], [""], ["We're out of everything. People panicked and bought blue.", "Somebody in the ship asked me for directions. I said, \"Down.\""], ["Vleem fella came in. Paid in buttons. EXACT change.", "The hot dog sold. I had to go out back for a minute.", "Saucer pulled in. Took regular. I said, \"You sure?\" He said no."]],
	"Brad": [["What's up, Debunkers! Oh. It's you.", "This is my good side. I debunked the other one."], ["Zzz... it was a weather balloon... zzz"], ["I debunked cows once. Whole species.", "Forty one thousand followers. I know two of their names. One's my mom."], ["I don't believe in Thursdays.", "I slept with a light off last night. Just the one. The closet."], [""], ["It's a hologram. It's a hologram. It's a hologram. Hold me.", "I counted the lights on it. Twelve. Birds don't have twelve."], ["New channel. \"Brad Believes\". Nine subscribers. They're all so nice.", "I said \"I don't know\", on camera. And then I just blinked for a while. It's my best one.", "I used to start with \"what's up, Debunkers\". Now I just say \"hi\". It's TERRIFYING."]],
	"Gus": [["Howdy.", "Yep."], ["Howdy.", "Tuesday."], ["They're good folks, up there. Bad with cows, but they try.", "Last time they gave me a robe.", "Fella asked if I was scared. I said, \"Of what?\" He had to go and check."], ["Fluffy robe. Three sleeves.", "Robe's in the wash."], [""], ["Told you. Five stars.", "They'll want parking. I mowed the north field."], ["Forty six cows, and one that writes.", "She writes Sundays. It's mostly about the grass.", "Howdy. ...That's all. I just like how you jump."]],
	"Mr. Underhill": [["Shh."], ["Thirteen steps to your refrigerator. Eleven back. You RUN back."], ["Is that you? Stand still. Now I can hear you standing.", "I moved here for the quiet. I'd like that noted."], ["You were gone all night, Wednesday. I slept. I felt GUILTY about it.", "At a quarter past three, you turned over. At twenty past, you turned back. I was with you both times."], ["I like your mother. She lowers me a casserole. On a rope."], [""], ["The rug works. Now I can only hear you think.", "It's gone very quiet up there. Are you all right? ...I hate that I asked.", "I knocked on my ceiling last night. Three times. You didn't complain. I was a little hurt."]],
	"Marjorie": [["Wipe your feet."], ["You're early, Plunkett. You aren't unwelcome till noon."], ["You're standing on my lawn. In YOUR shoes.", "Did you fill out a form? There's a form for asking.", "Your hedge hangs down two inches on our side. Hedges aren't supposed to hang down."], ["That's four dollars for loitering. And four for the hat.", "We've measured your footsteps. They're a size twelve. The bylaws allow a nine."], ["The carrot's grown. We've given it a SEAT on the committee."], [""], ["Mrs. Hendershot sent down a pie. We've had a meeting about it.", "Your moss is looking very tidy, Plunkett. I've framed it.", "The motion to like you was carried, four to three. I'm not allowed to say which way I went. ...Four."]],
	"Duke": [["Watch the wet."], ["Low tide's at four. High tide's when the game ends."], ["Linda says hi. That's what that noise was.", "You flush like a man in a hurry, son. I can always tell when it's you."], ["Whoever's flushing GRASS up there, tell 'em to quit. Linda thinks it's a salad.", "I've got a mop for every day of the week. Wednesday's is the good one."], ["Forty years down here. You know what I've learned? Nobody flushes what it SAYS they can flush."], [""], ["She's up for a raise. She wants it in chicken.", "Linda's met somebody. He's a log. I haven't said anything."]],
	"Doris": [["Take a number."], ["Lost and found's the same drawer, hon. Depends which side of the desk you're on."], ["Is that your hat? Is it? Because I've got nine of those, and every one of them was somebody's hat, wasn't it?", "Two hundred and twelve umbrellas, and it NEVER rains down here. So how would you lose one, hon? Where were you standing?"], ["Did you hand in a cow tag? Number 47? And was it humming when you found it, or has that just started?"], ["Do you know a man called Walt? Would you tell him his umbrella's ready? Would you tell him it's been ready since '94?", "Lost something? Do you know what it was? Are you sure?"], [""], ["Would you like to see your box, hon? Shall I leave you two alone?", "Do you know what nobody's come back for, in all my years? Keys. Isn't it easier just to change the lock?", "A man came in for his temper. Do you know I'd only that minute given it to somebody else?"]],
	"Clarence": [["The next train is on time, sir."], ["Good evening, sir. It's morning, but it's a long platform."], ["Mind the gap, sir. It's mostly gap.", "Maple Street to Maple Street, sir. All stations."], ["We were nearly late in 1983. I don't like to talk about it.", "The metro has one rule, sir. It's been painted over, so I enforce all of them."], ["Tickets, please. ...Take your time, sir. I've got all of it."], [""], ["The end of the street, sir? Your usual seat?", "Two passengers this year, sir. I've put on a second car. In my heart.", "The journey is eleven seconds, sir. I do recommend the window."]],
	"Ranger Peg": [["There's no monster. It's behind you. There's no monster."], [""], [""], ["Pip's my niece. She got the falls. I got the lake. I'm not upset. Did she say I was upset?", "There's four signs on that trail that say \"NOTHING HERE\". I'd never have thought to look, only somebody put up signs. Me."], ["Canoes are out. It's just wear. They've all worn through at the same height. In a row. Smiling.", "You can swim. Nobody's stopping you. Not with anything."], [""], ["Gift shop's doing great. We sell a T shirt. \"I SAW NOTHING AT LAKE DISAPPOINTMENT\". I've got one for every day, and two for Sundays.", "She came up at dawn. The sun. The sun came up.", "I count the ducks at six. There's the right number. Don't you count them."]],
	"The Grand Brim": [["Shh. We're sitting."], [""], [""], [""], ["The Brim sees all. The Brim says nothing. The Brim's got a bad back.", "Speak, brother. Briefly."], [""], ["You're a member by MAIL, son. Go home and write to us.", "Tell Ida I said hello. No, don't. I'm dead.", "We voted on a new chair. It reclines. There was weeping."]],
	"Brother Len": [["Shh."], [""], [""], [""], ["Two hours. Not one word. It's better than Florida.", "...He's talking. Gerald, he's talking."], [""], ["I haven't had a conversation since 1998. This one's fine.", "I brought a folding chair with a cup holder. They want to make me treasurer."]],
	"Brother Gerald": [["Shh."], [""], [""], [""], ["Nice hat. That's all. That's all I'm going to say.", "I told her I'm a wizard now. She said, \"Take a sweater.\"", "I've counted the trees. There's one I like."], [""], ["I sell carpet. But out here? Out here, I'm still tired."]],
	"Todd": [["Shh! I'm hiding."], [""], [""], [""], [""], [""], ["You got to forty. Then you had a soda. That's cheating.", "Who's president? No. Don't tell me. It's a trick.", "Somebody said \"ready or not\" once. I wasn't. I am now."]],
	"Blad": [["Debunked."], [""], [""], [""], [""], [""], ["You're a guy in a suit. ...Whose suit IS it? It's very good.", "I've got a new show. \"Blad Was Wrong\". It's mostly me, sighing.", "I checked my telescope. The cap was on. It's been on since the first episode."]],
	"Professor Gloob": [["Any questions?"], [""], [""], [""], [""], [""], ["A real one! May I see the knee? ...Oh. Oh, it's just a corner.", "I wrote nine books about you. I'd like to apologize for the first eight.", "How many of you fit in one car? I've been teaching four hundred."]],
	"Costume seller": [["Skin And Things. How can I help?"], [""], [""], [""], [""], [""], ["We've sold out of you, sir. You're this year's look.", "Would sir like a second nose? On the house.", "The elbows are separate, sir. Most customers find they want two."]],
	"Human Fan": [["IS IT TRUE? IS IT TRUE ABOUT THE SANDWICHES?"], [""], [""], [""], [""], [""], ["Say \"working hard, or hardly working\". SAY it. Oh, I'm going to faint.", "Would you sign my elbow?", "I ate lunch at a DESK today. Like YOU do! I was so SAD! It was WONDERFUL!"]],
	"Lonesome Lou": [["Shh. I'm on.", "Ninety seconds, son. Make it count.", "Is it still 1983 out there?", "See that light? \"ON AIR.\" It's been lit so long, the bulb's got a pension."], [""], [""], ["Shh. I'm on.", "Ninety seconds, son. Make it count.", "Is it still 1983 out there?", "If you hear me stop, call somebody.", "Weather's in nine minutes. I look out the window, and I say what I see. Don't tell the other stations."], [""], ["There's a ship on my weather report. I just said \"overcast\".", "I had a request in from orbit. They want a polka."], ["Heard your show, son. You've got a face for it.", "I got fan mail from the Moon. Fella called Kevin. Beautiful handwriting.", "I coughed on air, Tuesday. Four people called. I've got all their names written down."]],
	"The Guru": [["Ask, and you will be billed."], [""], [""], ["What's the sound of one tender dipping?", "The journey of a thousand miles starts with checking you've got your keys.", "I came up here to find myself. I'd left myself in the car.", "A wise man knows nothing. I know TWO things. So I'm working on it.", "Breathe in. Hold it. That's seven dollars."], [""], ["The sky is full of ships. The mind is full of... no, it's mostly ships."], ["I used to be in accounts payable. I came up for lunch in 2009. It was SO quiet.", "He who climbs the mountain must also catch the last bus. It's gone. It's been gone since 2009.", "Everything is connected. I looked it up. It's mostly by the Number 9.", "I meditated for six hours today. Four of them were a nap. I've billed for those separately."]],
	"June": [["He's a sweet man. Don't tell him I said.", "Tell him I'm still on the line.", "He hums, when he thinks I've put the phone down."]],
	"Earl": [["Is she still there? Don't look. Just nod.", "Fifty three years. I'm waiting for the right moment to hang up.", "I've had my thumb over this end since Easter. She'd hear me smiling."]],
	"Vleem": [[""], [""], [""], [""], ["A HUMAN COSTUME? IN THIS ECONOMY?", "I HEARD HUMANS HAVE BONES ALL THE WAY THROUGH."], ["YOU'RE BARB'S! OH, YOU'RE BARB'S."], ["WELCOME BACK. YOUR MUSEUM WING OPENS IN SPRING.", "I ATE A SANDWICH WITH THE PAPER STILL ON. I WAS TOLD THAT WAS THE BEST PART."]],
	"Vleem 2": [[""], [""], [""], [""], ["MY COUSIN SAW A HUMAN ONCE. NOBODY BELIEVED HER EITHER."], ["GOOD LUCK WITH THE AUDIT. MY PLANET FAILED. I LIVE IN A DOME NOW."], ["WE HAVE STARTED BOWLING. MANY INJURIES. VERY FUN.", "I BOWLED A THREE. EVERYBODY STOOD UP. SO DID THE PINS."]],
	"Vleem 3": [[""], [""], [""], [""], ["SNOW GLOBES. SOCKS. ONE LEFT MITTEN. ALL GENUINE EARTH.", "THIS FORK HAS NEVER BEEN USED. THE LITTLE CARD SAYS IT IS \"READY\"."], ["TELL BARB THE CASSEROLE WAS RESPECTED."], ["LEFT SHOES ARE NOW A FASHION. YOU DID THIS.", "WE SOLD THE MITTEN. WE ALL WENT TO SEE IT OFF."]],
	"Little Vleem": [[""], [""], [""], [""], ["MOMMY, THAT VLEEM HAS A NECK."], ["DO THE SCREAM! DO THE HUMAN SCREAM!"], ["I'M GOING TO BE A NORBERT WHEN I GROW UP.", "I GROUNDED MYSELF, TO SEE WHAT IT IS LIKE. I MISSED LUNCH."]],
	"Glorna": [[""], [""], [""], [""], ["Eat something, dear. You're all corners.", "He's had nothing but crackers since Monday. He says it's a cleanse, dear."], ["Zib hasn't stopped talking since you met. He hadn't STARTED in nine years."], ["Tell your mother Thursday's at mine. I've bought napkins.", "Your mother taught me to fold a fitted sheet. I haven't told anybody. They'd want to see."]],
	"Zib": [[""], [""], [""], [""], ["Is it true you sleep every single night? Show off.", "This chair's eleven clicks back. Mom sat in it once. She did six. I had to start again."], ["If this goes badly, you can have my Regional Manager.", "I practiced being brave, in the mirror. It was close. I think I lost."], ["I went OUTSIDE today. On purpose. It was awful. I'm going again tomorrow.", "The lady at the store said \"have a nice day\". So I did. And then I went back and TOLD her."]],
	"The Mattress King": [["The sale is still on, sir. It can't stop. We've tried.", "This one's called The Senator. You lie in it, and then it lies in you.", "Forty percent off, sir. It was forty percent off in my father's day. Nobody's ever met the other price."]],
	"The Mattress Queen": [["He wears that crown at HOME, you know.", "He's got six hundred and eleven springs in his best one. I've got six hundred and twelve. I've never mentioned it. I just hum."]],
	"Desmond": [["Checking in, checking out, or just checking?", "We've got forty rooms, sir. Two. The brochure's from before we counted.", "Checkout's at eleven. Noon. Tuesday. When you hear me sigh."]],
	"Ranger Pip": [["Welcome to the FALLS! You can stand right up to her! Not that close! ...No, that's all right, you'd only get a sock wet!", "She used to be five feet! I've got a photo of the other foot! I keep it in my HAT!", "Hear that? \"Drip!\" That's the quiet end! People PAY for that!"]],
	"Carl": [["Afternoon. That's par.", "You blinked first. One to me.", "Hole four's a par three. The course record's nineteen. You're looking at him."]],
	"Bird Man": [["Ever seen a baby pigeon? EXACTLY.", "I left a double A on the windowsill last night. This morning? GONE."]],
	"Soup Man": [["Is it food? Is it a drink? Nobody will put it in writing.", "I asked for it in a glass, once. The waiter went and got another waiter."]],
	"Kevin": [["Tiny moon? Dish towel? Tiny moon on a dish towel?", "We close at Thursday. We open at Thursday.", "If you see a duck, no you didn't.", "We don't sell many magnets up here, sir. There's nothing to stick them to but me."]],
	"Reginald": [["Sir's brim is showing.", "We don't sell caps, sir. We don't say the word.", "If sir is going to weep, the handkerchiefs are felt.", "Sir may try it on. Sir may not do that face while he does."]],
	"Tammy": [["Tenders, hon? Four sauces. Five if you count tears.", "Did he look over here? Don't look. Did he look?", "I've wiped this counter eleven times today. He's wiped his twice. Somebody ought to TELL him."]],
	"Hank": [["Nugget? Go on. It's a circle. It's infinity.", "What's she saying about me? Is it mean? ...Good.", "She's wiped that counter eleven times. I've done two. I'm SAVING it."]],
	"Santa": [["Ho. Ho. Knees.", "I've had one cookie since 1993. I'm pacing it.", "A kid asked me for a pony. I wrote down \"pony\". I've still got the list. It's the only one on it."]],
	"Gary": [["Unit One to Unit One. I have eyes on a hat. Over.", "Subject is walking. Subject is walking normally. I don't like it. Over.", "Forty two stores, and I've got keys to all six. That's classified. Over.", "I do my rounds at two, four, and six. At five, I do a secret one. You didn't get that from me. Out."]],
	"Man In Line": [["It says five minutes.", "You can go ahead of me, if you're in a hurry.", "I like a line. You always know where you are.", "It moved, once. That was a big day.", "They'll have what I need. It's a very good store."]],
	"Dad": [["It's a good radio. It only needed a little solder.", "Is milk still a dollar? Don't tell me. Let me have this.", "I like what you've done with the basement. It's very... down.", "Thirteen screws came out of that radio. Twelve went back. It works better. Don't tell your mother.", "I was second in line for eleven years, you know. Then the fella in front went for a sandwich. BIG day."]],
	"Moon Lady": [["The first one was better. Bigger, too.", "I gave it two stars. One of them's for the parking."]],
}


## Set by whoever's just said something he should walk away from: no menu after it.
var parted := false


func _chat(who: String) -> void:
	parted = false
	await _hello(who)
	if parted: return
	var more: Array = Extras.chat(self, who) if cases_open() and G.place != "dream" else []
	if more.is_empty() or not g.place.folk.has(who): return
	g.lock()
	right = more.size() if g.robot else -1
	var i := await g.ask(more.map(func(q: Array) -> String: return q[0]) + ["Bye"])
	right = -1
	g.hush()
	g.loose()
	if i < more.size(): await more[i][1].call()


## Whoever he's being, it's them that people are talking to.
func _to_other(who: String) -> bool:
	for q: Array in other().get_script_constant_map().get("SAYS", []):
		if q[0] not in [who, ""] or not q[1].is_empty() and now.id not in q[1]: continue
		var k := "says_%s_%s" % [now.id, who]
		var n := int(G.looked.get(k, absi(who.hash()) % 10 if q[0] == "" else 0))
		G.looked[k] = n + 1
		g.face(g.place.folk[who], g.norb)
		await g.talk([[who, q[2][n % q[2].size()]]] + ([["Goose", "HONK."]] if G.hero == "Goose" else []))
		return true
	return false


func _hello(who: String) -> void:
	if G.hero != "Norb" and await _to_other(who): return
	if await Extras.hello(self, who): return
	var wx := g.weather.small_talk(who)
	if wx.is_empty() and G.hero == "Norb": wx = FirstGames.word(self, who)
	if wx.is_empty() and G.hero == "Norb": wx = Gossip.next(who)
	if who == "Sheriff Buckley" and Petty.ready() and cases_open() and not G.petty.has("solved") and not G.did("petty_told"):
		G.flags["petty_told"] = true
		await g.talk([["Sheriff Buckley", "You've got time on your hands, son. I've got a drawer."], ["Norb", "What kind of drawer?"], ["Sheriff Buckley", "The petty kind. Bottom of the filing cabinet. Little things. Nobody ever solves them."], ["Norb", "...Nobody?"], ["Sheriff Buckley", "Help yourself."]])
		g.ui.toast("The Petty Drawer", "The filing cabinet, in the Sheriff's office. A different one every time.", UI.AMBER)
		return
	if not wx.is_empty():
		g.face(g.place.folk[who], g.norb)
		await g.talk(wx)
		return
	if Life.WHO.has(who):
		await g.life.chat(who)
		return
	g.face(g.place.folk[who], g.norb)
	if who == "Regular Steve" and Study.gossip() >= 0: # word gets back
		var k := Study.gossip()
		G.looked["heard_%d" % k] = 1
		await g.talk(Study.HEARD[k])
		return
	var all: Array = CHATS.get(who, [["..."]])
	var ch := clampi(chapter() - 1, 0, all.size() - 1)
	var l: Array = all[ch]
	while l[0] == "" and ch > 0: # nothing new to say since last time
		ch -= 1
		l = all[ch]
	if who == "Mom" and int(G.cases.get("solder", 0)) < 0:
		l = ["Twenty four years. And he wiped his feet.", "He asked where the milk goes. Oh, I had to go and look at the yard for a minute."] + l
	l = l.filter(func(t: String) -> bool: return not Neighbors.stale(t))
	if l.is_empty(): l = all[ch]
	var k := "chat_%s_%d" % [who, ch]
	var n := int(G.looked.get(k, 0))
	G.looked[k] = n + 1
	G.nerve = maxf(0.0, G.nerve - 0.03 * Traits.people())
	Traits.learn("talk", 1.5)
	var said: Array = [[who, l[n % l.size()]]]
	if not CHATS.has(who) or n >= l.size(): # he's heard all of that, so it comes around as seldom as the rest
		var more: Array = SmallTalk.next(self, who) if n % 8 > 0 or not SmallTalk.dry(self, who) else [[who, l[n / 8 % l.size()]]]
		if not more.is_empty(): said = more
	await g.talk(said)


# ---------------------------------------------------------------- the interweb

## What sets it all off: the first thing he sees on the board, the first time he looks.
const PIE_POST := "MY PIE IS GONE AGAIN.\n\nFORTY BAKED. THIRTY NINE LEFT. EVERY SINGLE NIGHT.\n\nSHERIFF SAYS SWAMP GAS. THEY WASHED THE FORK.\n\nIF ANYBODY OUT THERE LOOKS INTO THINGS, I'M AT THE DINER. THERE'S COFFEE."

func _forum() -> Array:
	var ch := chapter()
	var l: Array = []
	if ch >= 5:
		l.append({"title": "WHY IS THERE A SHIP OVER OHIO", "from": "everyone, just now, 11,204 replies", "text": "Every person who ever called me a liar is in this thread.\n\nThey're all typing.\n\nNone of them has said sorry. One of them has said \"first\"."})
	if ch >= 3:
		l.append({"title": "Has anyone else been given a MINT by them", "from": "GusT, 4 replies", "text": "Nice bunch. Soft hands. No complaints.\n\n> GasMan_Dale: swamp mint\n\n> TruthHound_88: GUS?!\n\n> GusT: hey norb"})
	if ch >= 2 and int(G.choices.get("gnome", -1)) == 3:
		l.append({"title": "WHAT IS A THUMB. PLEASE ANSWER.", "from": "BelieverInSurface, 2 replies", "text": "I saw a picture of a large pink shape in front of a lawn. IS IT REAL. IS IT IN CHARGE.\n\nI have been searching for proof of you for nine years. My mother says to go outside.\n\n> TruthHound_88: dude. Same.\n\n> TruthHound_88: %s" % GNOMES[3].trim_prefix("\"").trim_suffix("\"")})
	elif ch >= 3 or G.choices.has("gnome"):
		l.append({"title": "WHAT IS A GNOME. PLEASE ANSWER.", "from": "BelieverInSurface, 2 replies", "text": "I saw a picture of small bearded men who look at the sky. ARE THEY REAL. ARE THEY IN CHARGE.\n\nI have been searching for proof of you for nine years. My mother says to go outside.\n\n> TruthHound_88: dude. Same.\n\n> TruthHound_88: %s" % str(GNOMES[clampi(int(G.choices.get("gnome", 1)), 0, 2)]).trim_prefix("\"").trim_suffix("\"")})
	l.append_array(Inbox.threads(self))
	l.append_array(Photos.threads())
	if not at_least("parts"): l.push_front({"title": "WHO IS EATING MY PIE", "from": "WandaAtTheComet, just now, 0 replies", "text": PIE_POST})
	l.append({"title": "RULES (READ BEFORE POSTING)", "from": "TruthHound_88, moderator", "text": "1. All posts must be true.\n2. Truth is decided by the moderator.\n3. I am the moderator.\n4. No swamp gas. DALE.\n5. It is a trilby."})
	l.append({"title": "Lights over Pudding Falls, night 4,017", "from": "TruthHound_88, 0 replies", "text": "Three lights. Triangle shape. Hovered over my house for six minutes. My mother says it was \"probably nothing\" and closed the curtains, smiling.\n\nWhy smiling?\n\n(edit: bump)\n(edit: bump)\n(edit: hello?)"})
	l.append({"title": "Anyone else hear a voice at 1280 on the dial?", "from": "BelieverInSurface, 1 reply", "text": "I am a normal human person who lives above ground. I am asking for a friend. Is there a voice. Is it a man. Does he eat loudly.\n\n> TruthHound_88: I'll check my rig. Finally, someone serious."})
	l.append({"title": "DEBUNK'D: UFOs are just birds that are far away", "from": "Brad_Debunks, 41,882 replies", "text": "Smash that button, Debunkers. Today we prove that the sky is mostly birds.\n\n> TruthHound_88: Then explain night.\n\n> Brad_Debunks: night birds\n\n> TruthHound_88: ...\n\n> TruthHound_88: This isn't over."})
	return l


func _mail() -> Array:
	var l: Array = Inbox.mail(self)
	for id: String in G.cases: # what came for a case stays, once he's read it
		var stops: Array = Cases.find(id).get("stops", [])
		for i in stops.size():
			if stops[i].has("mail") and (int(G.cases[id]) > i or int(G.cases[id]) < 0): l.append(stops[i].mail)
	if at_least("bill"):
		l.append({"title": "Your order has shipped", "from": "Circuit Barn", "text": "1x lamp\n1x lamp\n1x lamp\n\nBill to: REGULAR STEVE\nShip to: REGULAR STEVE\nNotes: \"LAMP FOR LOOKING AT. NOT FOR EATING. AGAIN.\"\n\nYou are receiving this because Kiran typed the wrong address and is not sorry."})
	l.append({"title": "Dinner", "from": "Mom (from upstairs)", "text": "NORBERT\n\nI KNOW YOU READ THESE FASTER THAN YOU ANSWER ME\n\nMEATLOAF AT SIX\n\nLOVE MOM\n\nPS HOW DO I TURN OFF THE BIG LETTERS"})
	l.append({"title": "Congratulations, valued sky watcher", "from": "Bureau of Not Aliens", "text": "Thank you for your 212 reports.\n\nWe have looked into each one with great care and have decided it was a balloon.\n\nPlease stop sending us jars of night air. They get here in the day."})
	l.append({"title": "RE: RE: RE: your application", "from": "Pudding Post", "text": "Dear Mr. Plunkett,\n\nWe do not have a \"Truth Desk\". If we did, it would not be paid. If it were paid, it would not be you.\n\nWarmly, the Editor"})
	return l


func _shop() -> Array:
	return [
		{"title": "Trilby, black, size \"destiny\"", "from": "$14.99, bought 9 times", "text": "\"It is NOT a fedora.\" - 9 reviews, all by TruthHound_88\n\nYou own this. You own nine of this."},
		{"title": "The Drizzle, all weather fedora", "from": "$5.95, No. 417", "art": "catalog-drizzle", "text": "\"Wetproof. Resilient. For town or travel.\"\n\nQ: Is it a trilby?\nA: No.\n\nQ: Could it be?\nA: Sir, this is the ninth time.\n\n(Q by TruthHound_88)"},
		{"title": "The Dusk, evening fedora", "from": "$7.95, No. 603", "art": "catalog-dusk", "text": "\"Rich felt. Feather trim. Distinctive style.\"\n\nThe feather comes separately. The style isn't included.\n\nCustomers who looked at this also looked at: THE DUSK (214 times). It was one customer."},
		{"title": "The Formal, dress fedora", "from": "$8.95, No. 700", "art": "catalog-formal", "text": "\"Refined. Lightweight. For special occasions.\"\n\nTo order, please enter the date of your special occasion.\n\nYou entered: \"PENDING\"."},
		{"title": "The Gale, secure fit fedora", "from": "$6.50, No. 528", "art": "catalog-gale", "text": "\"Wind tight. Chin strap. For open country.\"\n\nTested to sixty miles an hour. The hat stayed on. We're not allowed to talk about Greg."},
		{"title": "Night vision goggles (left eye only)", "from": "$39.99", "text": "See half of everything.\n\nOut of stock. We can't find them. It's dark in there."},
		{"title": "\"I SURVIVED AN ABDUCTION\" mug", "from": "$8.99, proof required", "text": "To purchase this mug, please upload proof.\n\nProof declined. (Last tried: 212 times.)" if not at_least("after") else "Proof accepted.\n\nYour mug is on its way. The whole warehouse signed the box."}]


## `extra` is what he's sat down for: a post, or with `app` 1 a letter in the mail. It opens by itself.
func _computer(extra := {}, app := 0) -> String:
	var f := _forum()
	if not extra.is_empty() and app == 0: f.push_front(extra)
	Sound.play("boot")
	g.norb.position = g.place.spots["chair"]
	g.norb.turn(PI, true)
	g.norb.pose = "type"
	var where := ""
	var been: Array = []
	var spot: Array = []
	var did := ""
	var at := []
	while true:
		var q := {"apps": [["DoYourOwn", f + OpenLine.posts() + Net.threads()], ["Mail", ([extra] if app == 1 else []) + _mail()], ["Shop", _shop()], ["Web", []], ["Buddies", []]]}
		if where != "": # back on the page he was on, where he was on it
			q.merge({"where": where, "been": been, "spot": spot})
		elif not at.is_empty(): q.merge({"app": at[0], "row": at[1]})
		elif not extra.is_empty() or G.step_id == "wake": q["need"] = app
		var m := Net.Browser.new(q)
		await g.play(m)
		did = m.did
		been = m.been
		spot = [m.scroll, m.at_]
		at = [m.app, m.row]
		if did.begins_with("play:"): # a game somebody's put on a page
			where = m.where
			await g.play(Net.play(did.substr(5)))
			await _won_online(did.substr(5))
		elif did.begins_with("hat:"):
			where = m.where
			await _new_hat(did.substr(4), true)
		else:
			break
	g.norb.pose = "stand"
	g.norb.position = g.place.nearest_free(Vector3(4.6, 0, 3.0))
	G.nerve = minf(1.0, G.nerve + 0.25)
	return did


## Prizes from the internet. Hats come at once. Nobody asks how.
func _won_online(what: String) -> void:
	if what == "hats" and int(G.looked.get("brimbest", 0)) >= 9 and "spotter" not in G.owned:
		await _new_hat("spotter")
	elif what == "bid0" and G.looked.has("won_hat54") and "hat54" not in G.owned:
		await _new_hat("hat54")
	elif what == "popups" and int(G.looked.get("popbest", 0)) >= 26 and "pillow" not in G.owned:
		await _new_hat("pillow")
	elif what == "flame" and int(G.looked.get("flamebest", 0)) >= 24 and "asbestos" not in G.owned:
		await _new_hat("asbestos")


# ================================================================ ONE

func _one() -> Array:
	return [
	{"id": "wake", "place": "basement", "spot": "room", "hour": 14.0, "title": ["PUDDING FALLS, OHIO. 2 PM.", "The Basement Files"], "grounded": "Not before I check the forum. I have a system.",
		"goal": "Check the forum", "sub": "Eleven years of posts. Today could be the day.", "at": "pc", "need": ["files", "read"],
		"run": func() -> void:
			g.lock()
			g.norb.position = Vector3(1.95, 0.5, 7.5)
			g.norb.rotation.y = 0.0
			g.norb.turn(0.0, true)
			g.norb.pose = "lie"
			g.cam(Vector3(3.0, 0, 6.6), 8.0)
			g.stage.focus = Vector3(3.0, 0.8, 6.6)
			g.ui.fade(0.0, 1.6)
			await g.wait(1.8)
			await say("Mom", "NORBERT! It's two o'clock!")
			await say("Norb", "In the MORNING?")
			await say("Mom", "In the AFTERNOON, Norbert!")
			await say("Norb", "...Then why did you wake me.")
			g.hush()
			await g.wait(0.4)
			g.norb.pose = "stand"
			g.norb.position = g.place.nearest_free(Vector3(3.2, 0, 7.4))
			g.cam_back(10.0)
			await g.wait(0.7)
			await say("Norb", "Another day on the front line. The skies. The birds. The mattress stores. Somebody has to watch ALL of it.")
			await say("Norb", "From down here. You'd be surprised how much you can see from UNDER something.")
			g.cam(Vector3(3.2, 0, 6.0), 7.0)
			await say("Norb", "And one of these nights, they'll come for me. I've had a bag packed since I was nine.")
			g.hush()
			g.cam_back(10.0)
			g.loose(),
		"on": {"pc": func() -> void:
			await _computer()
			await g.talk([["Norb", "Forty one thousand posts on the board. Not one says \"you were right, Norbert\"."],
				["Norb", "But the one on top's local. That's Wanda, at the diner. Forty pies, and then thirty nine."], ["Norb", "Every single night. That's not hunger. That's a pattern."], ["Norb", "I'm opening a file."]])
			G.flags["files"] = true
			G.follow = "pie"
			done("read")}},

	{"id": "pie", "place": "basement", "hour": 14.5, "only_case": "pie", "goal": "Solve the case of the missing pie", "at": func() -> String: return "pudding:" + str(Cases.next("pie").get("at", "@Wanda")), "need": ["case_pie"], "cases": {"pie": -1},
		"run": func() -> void:
			now["sub"] = ("The green arrow follows the case." if Settings.arrow else "The map shows where the case goes.") + " {board} opens your files."
			if G.did("told_map") or g.robot: return
			G.flags["told_map"] = true
			g.ui.toast("%s is the map" % Controls.key("map"), "It shows where the case goes next, and what the streets are called.", UI.AMBER),
		"arrive": func(p: String) -> void:
			if p == "pudding" and not G.did("upstairs"):
				G.flags["upstairs"] = true
				await _going_out()},

	{"id": "parts", "place": "basement", "hour": 17.0,
		"run": func() -> void: await g.talk([["Norb", "One case closed. In eleven years. That's one more than last year. It goes in The Files."], ["Norb", "Hang on. My wrist alarm. That's the radio rig. Something just came THROUGH! I've got to get home!"]]), "goal": "Look at the radio", "at": func() -> String: return "basement:radio" if not G.did("radio_dead") else ("pudding:tv" if not G.has("batteries") else "pudding:momdresser"),
		"need": ["radio_dead", "got_batteries", "got_hanger"], "gives": ["batteries", "hanger"],
		"goals": [["radio_dead", "Look at the radio", "Something came through. It always does, the one time I'm out."], ["got_batteries", "Find AA batteries", "The TV remote upstairs has some. Had some."], ["got_hanger", "Find some antenna wire", "Mom's room. A coat hanger will do."]],
		"on": {"radio": func() -> void:
				if G.did("radio_dead"):
					g.bark("Batteries. Wire. Then destiny.")
					return
				await g.talk([["Norb", "It heard something. And then the batteries died. They always go at the good part."], ["Norb", "And the antenna's a fork. It's a good fork. But it's a fork."],
					["Norb", "Batteries: TV remote. Wire: a coat hanger, from Mom's room."],
					["Norb", "Upstairs again. That's twenty six steps in one day. The doctor said to build up slowly."]])
				done("radio_dead"),
			"tv": func() -> void:
				if not G.did("radio_dead") or G.has("batteries"):
					look("tv")
					return
				await g.talk([["Mom", "Shh, hon. Dr. Lance is about to say who's behind it."], ["Norb", "Don't mind me, Mother. I'm just STANDING here. Near the remote."]])
				g.lock()
				await g.walk(g.norb, g.place.nearest_free(Vector3(9.4, 0, 30.2)), 2.4, 300.0) # it's on the arm of her chair
				g.loose()
				var s := await g.play(FirstGames.play("stories"))
				G.looked["soap"] = true
				await g.talk(([["Norb", "Two batteries. She never even blinked."]] if s > 0.7 else [["Mom", "If I miss Dr. Lance's operation, YOU'RE getting one."]] if s > 0.4 else [["Norb", "She GAVE them to me. That's worse. Now it's a favor."]]) + [["Norb", "So who was it? Who's been paying for the operations?"], ["Mom", "Oh, I know who it is, hon. I've seen this one."], ["Norb", "WHO?"], ["Mom", "...It'd spoil it for you, sweetie."]])
				g.give("batteries")
				done("got_batteries"),
			"momdresser": func() -> void:
				if not G.did("radio_dead") or G.has("hanger"):
					look("momdresser")
					return
				await _which_hanger()
				await g.talk([["Norb", "Why does Mom have a bowling glove with three fingers? And why's it so long?"], ["Norb", "...Somebody at the lanes had an accident. And she kept their glove. That's Mother all over."]])
				g.give("hanger")
				done("got_hanger"),
			"@Mom": func() -> void:
				if G.did("mom1"):
					await _chat("Mom")
					return
				G.flags["mom1"] = true
				await g.talk([["Mom", "There he is! My little bat."], ["Norb", "Mother, I'm close to a breakthrough. First contact."], ["Mom", "That's nice, hon. You know who'd love to make contact? People. Outside."], ["Norb", "People had their chance."],
					["Mom", "You could join the bowling league. It's Thursdays. Lovely crowd. They come from ALL over."], ["Norb", "I don't bowl. Bowling is just astronomy for quitters."], ["Mom", "...Eat something, Norbert."]])}},

	{"id": "tune", "place": "basement", "goal": "Fix the radio", "sub": "Batteries in, hanger on, hat straight.", "at": "basement:radio", "need": ["heard"], "takes": ["batteries", "hanger"], "clues": ["signal"],
		"on": {"radio": func() -> void:
			g.lock()
			g.norb.position = g.place.spots["radio"]
			g.norb.turn(PI, true)
			g.norb.pose = "type"
			g.take("batteries")
			g.take("hanger")
			Sound.play("item")
			var wait_ := roundi(22.0 - g.hour) if g.hour >= 6.0 else 0
			await say("Norb", "Hanger's on. Two taps, then one. Never three. Three gets you polka. " + ("Now we wait for dark." if wait_ > 1 else "It's dark already. Now we wait for it to mean it."))
			g.hush()
			await g.ui.fade(1.0, 0.7)
			var secs: Array = ["%s HOURS AND FOUR SODAS LATER" % Hours.COUNT[wait_], "10 PM"] if wait_ > 1 else ["FOUR SODAS LATER", "STILL DARK"]
			g.set_hour(22.0 if wait_ > 0 else g.hour, true)
			await g.ui.title(secs[0], secs[1], 1.4) if not g.robot else await g.wait(0)
			await g.ui.fade(0.0, 0.7)
			g.loose()
			await g.play(HandsOn.play("rig", {"at": 64.0, "from": g.hour}))
			g.lock()
			score("")
			await say("The Radio", "...IS... HUMAN... REAL...")
			await say("Norb", "I've got a speech for this. It's nine pages. ...I can't remember any of it.")
			var i := await g.ask(["\"Yes. Human real. Human VERY real.\"", "\"Who is this? Identify yourself!\"", "\"Is this the pizza place?\""])
			G.choices["radio"] = i # somebody remembers it word for word
			await say("Norb", ["Yes! Human real! Human very real! Human has a TRILBY!", "This is TruthHound_88! Identify yourself, or I'll... keep listening!", "Hi, yes, is this... is this the pizza place?"][i])
			score("title")
			await say("The Radio", ["HUMAN REAL. HUMAN REAL! MOTHER! MOTHER, COME DOWN HERE! IT SPOKE!", "IT HAS A NAME. IT HAS NUMBERS IN THE NAME. MOTHER! MOTHER!", "WHAT IS PIZZA. IT IS A CODE. MOTHER! MOTHER, THEY HAVE CODES!"][i])
			await say("The Radio", "...sorry, I have to go, she wants the line...")
			score("")
			await say("Norb", "Wait! WAIT!")
			g.hush()
			g.clue("signal")
			await g.wait(1.6)
			await say("Norb", "Eleven years. Eleven years, and it hung up on me.")
			await say("Mom", "NORBERT! WEAR A JACKET!")
			await say("Norb", "I'm INDOORS, Mother! Why would I need a...")
			g.hush()
			g.norb.pose = "stand"
			g.norb.position = g.place.spots["room"]
			g.loose()
			await g.taken()
			done("heard")}},

	{"id": "exam", "place": "ship", "spot": "exam", "turn": 180.0, "hour": 23.0, "title": ["LOW ORBIT", "Please Do Not Scream At Staff"], "need": ["eyes"], "clues": [],
		"cast": func() -> void:
			g.place.person("Plorb", 5.2, 8.6, 60)
			_ship_doors(["exam_wait"]),
		"run": func() -> void:
			g.lock()
			g.norb.position = Vector3(7.0, 0.92, 8.2)
			g.norb.turn(0.0, true)
			g.norb.pose = "lie"
			g.cam(Vector3(7.0, 0, 8.0), 8.5)
			g.ui.fade(0.0, 1.5)
			await g.wait(1.6)
			await say("Norb", "Bright light. Cold table. Rubber duck.")
			await say("Norb", "IT'S HAPPENING. IT'S REALLY HAPPENING. WOOOOO!")
			g.face(g.place.folk["Plorb"], g.norb)
			await say("Plorb", "Sir. Sir. There's a sign.")
			await say("Norb", "Do your worst, space monster! Take my organs! Not the appendix, I lent that out!")
			await say("Plorb", "I'm Plorb. I'll be your examiner. Are you comfortable? Is the table too tabley?")
			await say("Norb", "Wait. My bag. I had a bag PACKED for this!")
			await say("Plorb", "It's one item per human, sir. You brought the hat.")
			await say("Norb", "...That's fair. Is this the PROBING?")
			await say("Plorb", "Ew. No. Why does everyone ask that? What is WRONG with your planet?")
			await say("Plorb", "Tonight is Experiment One. It is the most painful one. I'm so sorry.")
			await say("Plorb", "You will now... make eye contact.")
			await say("Norb", "...No. NO. ANYTHING BUT THAT!")
			g.hush()
			g.loose()
			var s := await g.play(Mini.Eyes.new())
			g.lock()
			g.norb.pose = "stand"
			g.norb.position = g.place.spots["exam"]
			g.face(g.norb, g.place.folk["Plorb"])
			g.cam_back()
			await say("Plorb", "Incredible. Eleven whole seconds." if s > 0.5 else "That was mostly the duck. But I felt something near the end.")
			await say("Norb", "I feel... seen. I hate it.")
			await say("Plorb", "You did much better than the last subject. The last subject was a traffic cone.")
			await say("Norb", "You abducted a cone?")
			await say("Plorb", "It had a shirt on. We didn't like to say anything.")
			await say("Plorb", "Please have a seat in the waiting room. Someone will be with you in between one and nine thousand minutes.")
			g.hush()
			g.loose()
			done("eyes")},

	{"id": "waiting", "place": "ship", "back": "exam", "goal": "Take a number", "sub": "Through the sliding door. This is still a dream come true.", "at": func() -> String: return "ticket" if not G.has("ticket") else "@Vleem", "need": ["served"], "gives": ["ticket"],
		"goals": [["numbered", "Take a number", "Through the sliding door. This is still a dream come true."], ["served", "Talk to the receptionist", "There's a line. You're all of it."]],
		"cast": func() -> void:
			if G.has("ticket"): G.flags["numbered"] = true
			g.place.person("Plorb", 5.2, 8.6, 60)
			g.place.person("Vleem", 20.4, 9.6, 180 + 180, "stand")
			g.place.person("Vleem 2", 14.2, 5.2, 0, "sit")
			_ship_doors(["exam_wait"]),
		"on": {"ticket": func() -> void:
				if G.has("ticket"):
					g.bark("One number per abduction.")
					return
				g.give("ticket")
				await g.talk([["Norb", "Number 812,556,071. Now serving... 4."], ["Norb", "And a rack of forms, all taken. Except 88-B. It's full to the top, and it's got dust on it."], ["Norb", "...I've been to this DMV."]])
				done("numbered"),
			"@Vleem 2": func() -> void:
				await g.talk([["Vleem 2", "Number five. I'm next. I've been next since I was little."]]),
			"@Vleem": func() -> void:
				if not G.has("ticket"):
					await g.talk([["Vleem", "Number, please."], ["Norb", "I'm being abducted."], ["Vleem", "And we're thrilled. Number, please."]])
					return
				g.lock()
				if not g.robot: await g.walk(g.norb, g.place.spots["desk"], 2.4, 0.0) # not round the back, on top of Vleem
				g.face(g.norb, g.place.folk["Vleem"])
				await say("Vleem", "Number... four. That's you, sir. We go by hats.")
				await say("Vleem 2", "...Next time.")
				if G.looks.get("job", "") == "": # a game from before this has filled it in already
					await say("Vleem", "First visit? Then it's Form 1-A. \"Know Yourself\". Take your time. Some of our guests are still on it.")
					await say("Norb", "I've been ready for this form my whole life.")
					g.hush()
					var signed := await g._form()
					await say("Vleem", "Thank you, sir. That's the most anybody's ever put." if signed else "Blank. Yes. That's what the cone put.")
				await say("Vleem", "And this is Form 12. Press hard. It's in quadruplicate.")
				g.hush()
				g.loose()
				await g.play(FirstGames.play("form")) # it goes in his file
				g.lock()
				await say("Norb", "What are you people DOING to me? What's the plan? World domination?")
				await say("Vleem", "Sir, we can't even dominate the parking.")
				await say("Norb", "Then who's in CHARGE of you?")
				await say("Vleem", "Please don't say it like that. You sounded just like the Audit.")
				await say("Vleem", "...I didn't say Audit. Nobody here said Audit. Have a mint.")
				await say("Vleem", "All done. You'll be returned to roughly where you were, wearing roughly what you wore.")
				await say("Norb", "Roughly?")
				g.hush()
				g.loose()
				done("served")}, },
	]


## The first time he's come up on purpose in a good while. She's heard the stairs.
func _going_out() -> void:
	var mom: Person = g.place.folk.get("Mom")
	if mom == null: return
	g.lock()
	var at: Vector3 = g.place.nearest_free(Vector3(10.4, 0, 30.6))
	FirstGames.stay(mom, at, 200.0, "stand", [mom.position, mom.rotation.y, "stand"])
	await g.walk(g.norb, g.place.nearest_free(Vector3(9.4, 0, 29.4)), 2.4, 0.0)
	g.face(mom, g.norb)
	g.face(g.norb, mom)
	await say("Mom", "Norbert? You're up here.")
	await say("Norb", "I'm going out, Mother. There's a case.")
	await say("Mom", "Out out?")
	await say("Norb", "Across the street. I may be some time.")
	await say("Mom", "Wear a jacket.")
	await say("Norb", "This is a coat, Mother.")
	await say("Mom", "...I'll leave the porch light on.")
	await say("Norb", "It's the middle of the afternoon." if Hours.light(g.hour) else "I'll be able to see it from there.")
	await say("Mom", "You take as long as you like, sweetie. Take all night.")
	g.hush()
	g.loose()


## There's a right one. He'd have told you which.
func _which_hanger() -> void:
	await g.talk([["Norb", "Three kinds of hanger. This is where the amateurs go wrong."]])
	g.lock()
	var left := ["The padded one, with a bow on it", "The wire one, from the dry cleaner", "The big wooden one"]
	while left.size() > 1:
		right = left.find("The wire one, from the dry cleaner")
		var it: String = left[await g.ask(left)]
		right = -1
		if it.begins_with("The wire"): break
		left.erase(it)
		await say("Norb", "Satin. They'd all come through sounding nice. Then how would I know?" if "bow" in it else "Cedar. I'd get perfect reception, from moths.")
	await say("Norb", "Copper core, dry cleaner stock. Beautiful.")
	g.hush()
	g.loose()


## She's got things to drop off. She's behind whatever it is he's pointing at, all afternoon, and it doesn't cross his mind.
const MOM_OUT := "Mom, out"
const ERRANDS := {
	"duckpond": [Vector3(34.9, 0, 42.6), [["Norb", "Mother? What are you doing at the duck pond?"], ["Mom", "Just dropping something off, hon."], ["Norb", "With LIDS on?"], ["Mom", "You've got your coat on! Outside! Look at you!"]]],
	"stevebox": [Vector3(44.9, 0, 34.4), [["Norb", "MOTHER. Get away from there. He's not regular."], ["Mom", "He's new, sweetie. I brought him a tuna bake."], ["Norb", "He's lived here since birth. He SAID so."], ["Mom", "Then it's about time somebody did."]]],
	"gnome0": [Vector3(29.2, 0, 34.4), [["Norb", "Mother, you're standing in evidence."], ["Mom", "I was only saying good afternoon, hon."], ["Norb", "To WHO?"], ["Mom", "...To the afternoon."]]]}
var _errand := ""


func _mom_about(_dt: float) -> void:
	if G.place != "pudding": return
	if g.place.folk.has(MOM_OUT) and g.place.folk.has("Mom") and g.place.room_of(g.norb.position) >= 0 and g.norb.position.distance_to(g.place.folk["Mom"].position) < 12.0:
		g.place.drop(MOM_OUT) # he's gone home, and so has she
		_errand = ""
		return
	var near := ""
	var far := 15.0
	for id: String in ERRANDS:
		if id in G.photos: continue
		for q: Vector3 in sights(id):
			if q.distance_to(g.norb.position) < far:
				far = q.distance_to(g.norb.position)
				near = id
	if near == "" or near == _errand and g.place.folk.has(MOM_OUT): return
	_errand = near
	var at: Vector3 = g.place.nearest_free(ERRANDS[near][0])
	g.place.person("Mom", at.x, at.z, 20, "cheer" if near == "gnome0" else "carry", MOM_OUT)


func _mom_met() -> void:
	if G.looked.get("met_" + _errand, false):
		await g.talk([["Mom", "Don't let me keep you, sweetie. You're working."]])
		return
	G.looked["met_" + _errand] = true
	var l: Array = ERRANDS.get(_errand, ERRANDS.duckpond)[1]
	if _errand == "stevebox" and "steve" not in G.clues: l = [["Norb", "MOTHER. Get away from there. He's written HUMAN on his MAILBOX."], ["Mom", "He's new, sweetie. I brought him a tuna bake."], ["Norb", "Who has to write it down?"], ["Mom", "Somebody who'd like some company, hon."]] # he hasn't met him yet
	await g.talk(l)


## What there is to try, and only what he hasn't got yet.
func _odd_left() -> String:
	var l := []
	for q: Array in [["duckpond", "the duck pond"], ["stevebox", "Regular Steve's mailbox"], ["gnome0", "the gnomes"]]:
		if q[0] not in G.photos: l.append(q[1])
	if l.is_empty(): return "Needs the camera: get close and press {photo}."
	return "Needs the camera: get close and press {photo}. Try %s." % (l[0] if l.size() == 1 else "%s and %s" % [", ".join(PackedStringArray(l.slice(0, -1))), l[-1]]) + (" They're all on the way home." if l.size() == 3 else "")


## The first one's no good. The second one's his own fault. The third one's perfect, and nobody'd ever believe that.
func _again(id: String) -> void:
	if id not in ERRANDS: return
	var n := int(G.looked.get("framed", 0))
	var white := Seasons.white(g.place)
	var ida := ["Mrs. Hendershot", "Watch the snow blower, Norbert. It minds nobody." if white else "Watch the sprinkler, Norbert. It minds nobody."]
	if n == 1: await g.talk({"duckpond": [["Norb", "...That's all thumb. There's a duck looking over it."], ["Norb", "The sign says NO DUCKS. It doesn't mention thumbs, but I'd know. Again."]],
		"stevebox": [["Norb", "...That's all thumb. And there's Steve, next to it. He's waving at my thumb."], ["Regular Steve", "I SAW A CAMERA. I CAME AS FAST AS A HUMAN CAN."], ["Norb", "Just the MAILBOX, Steve."], ["Regular Steve", "UNDERSTOOD. I WILL STAND NEAR IT."]],
		"gnome0": [["Norb", "...That's all thumb. It's wearing a little red hat."], ["Norb", "No. That's a gnome, behind my thumb. Again."], ida]}[id])
	elif n > 1: await g.talk([["Norb", "It's in focus. First try. You can hardly see my thumb."], ["Norb", "...Nobody's going to believe that. I'd better take another one, for backup."]] + {"duckpond": [["Norb", "And now there are ducks."]], "stevebox": [["Regular Steve", "BACKUP. YES. I WILL HELP."], ["Norb", "Don't help, Steve."]], "gnome0": [ida]}[id])
	else: await g.talk({"duckpond": [["Norb", "...There's a DUCK in it."], ["Norb", "The sign says NO DUCKS. That's the whole case. I'll have to take it again."]],
		"stevebox": [["Norb", "...Steve's in it. He's waving."], ["Regular Steve", "I SAW A CAMERA. I CAME AS FAST AS A HUMAN CAN."], ["Norb", "Just the MAILBOX, Steve."], ["Regular Steve", "UNDERSTOOD. I WILL STAND NEAR IT."]],
		"gnome0": [["Norb", "...It's all hats. It's too dark under there to see who's looking up."], ida]}[id])
	var s := await g.play(FirstGames.play(id))
	G.looked["framed"] = int(G.looked.get("framed", 0)) + 1
	await g.talk([["Norb", {"duckpond": "No ducks, and it's in focus. Let them explain that.", "stevebox": "\"HUMAN.\" You don't put that on a mailbox unless somebody's asked.", "gnome0": "Nine of them, all at the same angle. Somebody's been DRILLING them."}[id] if s > 0.5 else "It'll do. History's never been in focus."]])


## The three he took, in the order he took them.
const GNOMES := ["\"A small man who guards a lawn.\"", "\"I'm looking INTO it.\"", "\"Who's asking?\"", "\"It's the finger that went its OWN way.\""]

## Somebody wants to know, and Norb's the one who writes back. He'll be quoted, downstairs, in chapter five.
func _answer_him(gnome: bool) -> void:
	var first := 0 if gnome else 3
	var i := await g.ask([GNOMES[first], GNOMES[1], GNOMES[2]])
	G.choices["gnome"] = first if i == 0 else i
	Sound.play("key")
	await say("Norb", ["Sent. He's put \"THANK YOU\", and then a list of eleven more questions.", "Sent. He says he'll wait. ...He's waiting. I can see the dots.", "Sent. He's put \"A NORMAL PERSON\". Then he's logged off."][i])


func _proof() -> String:
	var l := ""
	var n := 0
	for id: String in G.photos.slice(0, 3):
		n += 1
		l += "%d. %s\n" % [n, PROOF.get(id, ODDITIES.get(id, "It's hard to explain."))]
	return l


func _ship_doors(open: Array) -> void:
	var why := {"exam_door": "Sealed. A sticker says \"PUSH\". It lies.", "wait_door": "It won't open until your number comes up. My number has nine digits.", "cow_door": "\"AUTHORIZED COWS ONLY.\"", "locker_door": "\"STAFF LOCKERS. IF IT HUMS, LEAVE IT.\"",
		"lab_door": "\"SOCIAL LAB. EXPERIMENT IN PROGRESS. PLEASE BE NORMAL.\"", "cell_door": "\"GUEST CELLS.\" Locked from the outside. That's how cells work.", "habitat_door": "\"HUMAN HABITAT. DO NOT FEED.\"", "cafe_door": "\"CAFETERIA. CLOSED FOR DIGESTION.\"",
		"records_door": "\"STAFF ONLY.\" There's a slot shaped like a lanyard.", "bridge_door": "\"BRIDGE. NO GUESTS, NO SNACKS, NO GUEST SNACKS.\"", "lower_door": "\"TRANSIT.\" It wants a staff lanyard. Or a bribe.", "exam_wait": "Stuck. Alien engineering."}
	for id: String in why:
		if id in open:
			g.place.unlock(id)
		else:
			g.place.lock(id, why[id])


# ================================================================ TWO

func _two() -> Array:
	return [
	{"id": "pants", "place": "pudding", "spot": "gnomes", "turn": 0.0, "hour": 7.52, "title": ["THE NEXT MORNING", "Nobody Believes You"], "need": ["ida1"], "clues": ["pants", "gnomes"], "wears": {"pants": "wrong"}, "gives": ["note"], "takes": ["ticket"],
		"cast": func() -> void: g.place.person("Mrs. Hendershot", 32.4, 37.0, 90, "arms"), # side by side with him, clear of the mailbox
		"run": func() -> void:
			g.dress("pants", "wrong")
			g.take("ticket")
			g.norb.position = Vector3(33.9, 0, 35.8)
			await g.dropped("Ow. My everything.")
			g.lock()
			g.face(g.norb, g.place.folk["Mrs. Hendershot"])
			g.face(g.place.folk["Mrs. Hendershot"], g.norb)
			await say("Mrs. Hendershot", "7:31 AM. Norbert Plunkett falls out of the sky. Into my begonias.")
			await say("Norb", "Mrs. Hendershot! You saw it? You SAW it! You're a witness!")
			await say("Mrs. Hendershot", "I saw a grown man fall. I've seen it before. Usually there's a bar.")
			await say("Mrs. Hendershot", "Whose pants are those?")
			await say("Norb", "They're my p... these aren't my pants. These are pressed.")
			g.clue("pants")
			g.give("note", true)
			await say("Mrs. Hendershot", "And you tell your spacemen to leave my gnomes alone. They turned every one of them. Look!")
			g.cam(Vector3(34.0, 0, 34.8), 9.0)
			await say("Norb", "They're all... looking up.")
			g.cam_back()
			g.clue("gnomes")
			await say("Norb", "Nine witnesses, and not one of them will talk. I need the authorities.")
			await say("Mrs. Hendershot", "You need a belt. And a chair. I've got a dozen oatmeal cookies in the tin, dear.")
			await say("Norb", "I can't eat with a WITNESS, Mrs. Hendershot. It'd never stand up in court.")
			g.hush()
			g.loose()
			done("ida1")},

	{"id": "sheriff", "place": "pudding", "back": "gnomes", "goal": "Report it to the Sheriff", "sub": "East along Maple Street, past the library. It's all outdoors. Be brave.", "at": "@Sheriff Buckley", "need": ["told"],
		"on": {"@Sheriff Buckley": func() -> void:
			g.lock()
			g.face(g.norb, g.place.folk["Sheriff Buckley"])
			await say("Norb", "Sheriff! I've been abducted! By aliens! They made me LOOK at one!")
			await say("Sheriff Buckley", "Swamp gas.")
			await say("Norb", "They have a ship. They have a WAITING ROOM.")
			await say("Sheriff Buckley", "Roomy gas.")
			await say("Norb", "I've got a witness. Mrs. Hendershot saw me land.")
			await say("Sheriff Buckley", "She called it in. I've got it down as littering.")
			await say("Sheriff Buckley", "Let's do it properly, then. Here's the chart. You point to the gas.")
			await say("Norb", "It's got little PICTURES on it. This one's wearing a hat.")
			var gas := await g.ask(["(Point to \"ROOMY\".)", "(Point to \"SINGING\".)", "(Point to the one that's been left blank.)"])
			G.choices["gas"] = gas
			await say("Sheriff Buckley", ["Marsh, mostly. It'll be gone by the weekend.", "That one's no trouble. You open a window, and you hum along.", "Huh. I've had this chart eleven years, and I never saw that one. ...What d'you suppose it is?"][gas])
			if gas == 2: await say("Norb", "Dale. That's what I'm TELLING you.")
			await say("Norb", "Is that my last report? Under your sandwich? It's got MUSTARD on it!")
			await say("Sheriff Buckley", "Only on page four. I'd slowed down for page four.")
			await say("Norb", "(He's using it as a PLACE MAT. That's how high this goes.)")
			var i := await g.ask(["\"These aren't my pants!\"", "\"Gas can't press pants, Dale!\"", "\"What would it take to convince you?\""])
			await say("Sheriff Buckley", ["Son, if I opened a case every time you had the wrong pants on, I'd need a second drawer.", "You'd be surprised what gas can do. I had a chili once.", "Honestly? A photo. A good one. Not another picture of your thumb."][i])
			await say("Sheriff Buckley", "You bring me a photograph, in focus, and I'll... put it in the drawer. The GOOD drawer.")
			await say("Norb", "A camera. Circuit Barn has cameras. The game is afoot, Dale.")
			await say("Sheriff Buckley", "So's your sock.")
			g.hush()
			g.loose()
			done("told")}},

	{"id": "camera", "place": "pudding", "back": "copshop", "goal": "Get a camera from Circuit Barn", "sub": "The Sheriff wants a photo, in focus. East on Maple Street, past the square.", "at": "@Kiran", "need": ["asked_kiran"],
		"on": {"@Kiran": func() -> void:
			await g.talk([["Kiran", "Norbert. We talked about the staring."], ["Norb", "Kiran, my good man. I require a camera. For first contact."], ["Kiran", "Instant camera, eleven dollars. Film's, like, separate."], ["Norb", "I can offer you exposure. The forum has six active users."], ["Kiran", "Eleven dollars."], ["Norb", "Four of them are me."]])
			var taped := RealDays.today() == "xmas" and str(RealDays.box().get("gift", "")) != "" and Purse.cash() >= 11 # he may well have it on him, today of all days
			var rich := [["Norb", "I've GOT eleven dollars. It was taped to July."], ["Kiran", "So... eleven dollars."], ["Norb", "I can't break JULY, Kiran. She taped it."]] if taped \
				else [["Norb", "I DO have money. It's all spoken for. It's for a FIGURINE."], ["Kiran", "So buy the camera instead."], ["Norb", "He's already got a space on the SHELF, Kiran."]] if Purse.cash() >= 11 else []
			if not rich.is_empty(): await g.talk(rich)
			var haggle := await g.ask(["\"What if I BORROW it?\"", "\"I've got a coupon.\"", "\"I'll trade you. I've got a capacitor.\""])
			await g.talk([[["Kiran", "You borrowed a toaster. In March."], ["Kiran", "It's for a car wash, Norbert. It's for a car wash in Toledo."], ["Kiran", "That's one of ours. It's, like, still got the sticker on."]][haggle], ["Norb", ["I'm not DONE with it.", "It says VALID, Kiran.", "...It's come HOME, then."][haggle]],
				["Kiran", "Wanda's hiring at the diner. Just for today. I'm told it's an emergency."], ["Norb", "A JOB? In my condition?"], ["Kiran", "What condition?"], ["Norb", "I had one in 2006. Four hours. I still can't look at a mop."], ["Kiran", "I'm driving over there on my break. Get in. Don't touch the tapes." if Hours.light(g.hour) else "I'm driving over there for my lunch, once it's, like, light. Get in. Don't touch the tapes."], ["Norb", "I'll touch one."], ["Kiran", "And no capacitors."], ["Norb", "I wasn't going to SAY anything about capacitors."], ["Kiran", "...I mean, there's a long red light. If you've GOT to."]])
			await g.ui.fade(1.0, 0.4)
			done("asked_kiran")}},

	{"id": "job", "place": "pudding", "hour": 12.0, "spot": "diner", "turn": 180.0, "goal": "See Wanda at The Greasy Comet", "sub": "The camera's eleven dollars, and she's hiring.", "at": "@Wanda", "need": ["hired"], "cast": func() -> void: _brad_booth(),
		"run": func() -> void:
			g.ui.fade(0.0, 0.5)
			await g.talk([["Norb", "(That was a VERY long red light. I got through capacitors, and most of resistors.)"], ["Norb", "(He said \"huh\" twice. I think that's how it STARTS, with people.)"]]),
		"on": {"@Wanda": func() -> void:
			await g.talk([["Wanda", "Norb, sugar, thank goodness. See that fella in the corner booth?"], [func() -> void: g.cam(Vector3(21.0, 0, 61.4), 7.0)], ["Norb", "BRAD. My nemesis."], ["Wanda", "He's been filming his pancakes for six hours. He won't leave. He keeps telling people the syrup's fake."], [func() -> void: g.cam_back()], ["Wanda", "I've seen what you do to people, hon. The talking. How their eyes go."],
				["Norb", "It's called EDUCATION, Wanda."], ["Wanda", "I'll pay you eleven dollars to go educate that man until he stops."]])
			done("hired")}},

	{"id": "lecture", "place": "pudding", "back": "diner", "goal": "Explain things to Brad", "at": "@Brad", "need": ["brad_out"], "cast": func() -> void: _brad_booth(),
		"run": func() -> void:
			g.ui.goal("Explain things to Brad", "Stand near him and hold {lecture}. Don't stop until he does.")
			now["sub"] = "Stand near him and hold {lecture}. Don't stop until he does."
			_wait_asleep("Brad", "brad_out", _brad_wakes),
		"on": {"@Brad": func() -> void:
			G.looked["brad_told"] = int(G.looked.get("brad_told", 0)) + 1
			if int(G.looked.brad_told) > 1:
				await g.talk([["Brad", ["Bro, you're just standing there. I've got the whole BOOTH for this.", "Say something, bro. I'm rolling. I'm literally rolling.", "Is this it? Is this the talk?"][int(G.looked.brad_told) % 3]]])
				g.bark("Not talking to him. EXPLAINING. I hold %s down, and I don't let up." % Controls.called("lecture", 1 if Controls.pad else 0))
				return
			await g.talk([["Brad", "What's up, Debunkers! I'm here with a REAL LIFE believer. Buddy, say something crazy."], ["Norb", "Oh, Brad. I'm about to say something accurate."]])}},

	{"id": "paid", "place": "pudding", "back": "diner", "goal": "Collect your wages from Wanda", "sub": "She's behind the counter, at the diner.", "at": "@Wanda", "need": ["paid"], "gives": ["cash"], "cast": func() -> void: _brad_booth("asleep"),
		"on": {"@Wanda": func() -> void:
			await g.talk([[func() -> void: g.cam(Vector3(21.0, 0, 61.4), 7.0)], ["Wanda", "Well, he didn't leave."], ["Norb", "But he's not talking."], [func() -> void: g.cam_back()], ["Wanda", "Best eleven dollars I ever spent."], ["Norb", "My first paycheck since 2006. I should frame it. I should spend it immediately."]])
			g.give("cash")
			var k: Person = g.place.folk.get("Kiran")
			if k == null:
				done("paid")
				return
			g.lock()
			await g.walk(k, g.place.nearest_free(g.norb.position + Vector3(1.3, 0, 0.3)), 2.6)
			g.face(k, g.norb)
			g.face(g.norb, k)
			g.loose()
			await g.talk([["Kiran", "I heard a drawer open. Is that eleven dollars?"], ["Norb", "Earned. By work."], ["Kiran", "I don't know who's prouder."], ["Kiran", "One CrediBull 600. I'll throw in a flashlight, because I've seen you walk into things."], ["Norb", "I had that money for nine seconds."], ["Wanda", "That's about average, hon."]])
			g.take("cash")
			g.give("camera")
			g.give("torch", true) # Kiran's said so. One notice is enough
			G.flags["bought"] = true
			done("paid")}},

	{"id": "buy", "place": "pudding", "back": "diner", "goal": "Buy the camera", "sub": "Kiran's having his lunch, by the jukebox. Quick, before inflation.", "at": "@Kiran", "need": ["bought"], "cast": _lunch, "gives": ["camera", "torch"], "takes": ["cash"],
		"on": {"@Kiran": func() -> void:
			await g.talk([["Norb", "Eleven dollars. Earned. By work."], ["Kiran", "I don't know who's prouder."], ["Kiran", "One CrediBull 600. I'll throw in a flashlight, because I've seen you walk into things."]])
			g.take("cash")
			g.give("camera")
			g.give("torch", true) # Kiran's said so. One notice is enough
			done("bought")}},

	{"id": "photos", "place": "pudding", "hour": 13.0, "back": "diner", "cast": _lunch, "tick": _mom_about, "goal": "Photograph three odd things in town", "need": ["shot3"], "at": func() -> String: return "duckpond" if "duckpond" not in G.photos else ("stevebox" if "stevebox" not in G.photos else ("gnome0" if "gnome0" not in G.photos else "jukebox")),
		"run": func() -> void:
			now["sub"] = _odd_left()
			if G.photos.size() >= 3: G.flags["shot3"] = true
			elif not G.looked.has("left_behind"):
				G.looked["left_behind"] = true
				await g.talk([["Norb", "One camera. No spaceship. ...But they've been all over this town. There's bound to be something they've left."]])
				g.ui.toast("This one needs the camera", "Whatever's worth a picture has a little camera over it.", UI.AMBER),
		"after": func() -> void: if g.place.folk.has(MOM_OUT): g.place.drop(MOM_OUT),
		"on": {"@" + MOM_OUT: _mom_met, "@Regular Steve": func() -> void:
			if "steve" in G.clues:
				await _chat("Regular Steve")
				return
			await g.talk([["Regular Steve", "HELLO FELLOW BIPED. NICE DAY FOR LEGS."], ["Norb", "...Who are you?"], ["Regular Steve", "I AM REGULAR STEVE. I HAVE LIVED HERE SINCE BIRTH, WHICH I HAD."], ["Norb", "I'd never seen you before this week."], ["Regular Steve", "THAT IS BECAUSE I AM SO REGULAR."], ["Regular Steve", "WOULD YOU LIKE TO COME IN AND SIT ON THE CEILING. CHAIR. THE CHAIR."], ["Norb", "I've got my eye on you, Steve."], ["Regular Steve", "THANK YOU. PLEASE RETURN IT WHEN YOU ARE DONE."]])
			g.clue("steve")},
		"photo": func(id: String) -> void:
			await _again(id)
			if id in ERRANDS: g.ui.toast("Photo %d of 3" % mini(3, G.photos.size()), ODDITIES[id], UI.AMBER) # it only counts once he's happy with it
			if G.photos.size() >= 3:
				await g.talk([["Norb", "Three photos. In focus. The forum's going to lose it. All six of us."], ["Norb", "...No. This is bigger than the forum."]])
				done("shot3")
			else:
				now["sub"] = _odd_left()
				g.ui.goal(now.goal, "%d of 3. %s" % [G.photos.size(), now.sub])},

	{"id": "post", "place": "basement", "hour": 21.5, "back": "stairs", "goal": "Post the proof", "sub": "Home, downstairs, computer. History is waiting.", "at": "basement:pc", "need": ["posted"], "clues": [], "wears": {"pants": ""},
		"on": {"pc": func() -> void:
			var d := await _computer({"title": "[ NEW POST ] PROOF. ACTUAL PROOF.", "from": "TruthHound_88, not posted yet", "act": "post", "do": "POST IT", "photos": G.photos.slice(0, 3), "text": "Attached: three photographs.\n\n%s\nLast night I was taken. I looked one in the eye. They have carpets.\n\nI await your apologies in the order they are received." % _proof()})
			if d != "post":
				g.bark("I can't leave history in my drafts. Post it.")
				return
			G.cred += 3
			g.lock()
			g.dress("pants", "")
			await say("Norb", "Posted. Now we wait. Refresh. Refresh. Refresh.")
			if "gnome0" in G.photos.slice(0, 3):
				await say("Norb", "A reply! \"Nice gnomes. - GasMan_Dale.\"")
				await say("Norb", "...He's never put \"nice\" before.")
				await say("Norb", "Another one! \"WHAT IS A GNOME. PLEASE ANSWER.\" Finally, an intellectual.")
			else:
				await say("Norb", "A reply! \"Nice thumb. - GasMan_Dale.\"")
				await say("Norb", "...He's never put \"nice\" before.")
				await say("Norb", "Another one! \"WHAT IS A THUMB. PLEASE ANSWER.\" Finally, an intellectual.")
			await _answer_him("gnome0" in G.photos.slice(0, 3))
			await say("Mom", "NORBERT! DID YOU PACK A SNACK?")
			await say("Norb", "For WHAT, Mother? I'm not going any...")
			g.hush()
			g.norb.position = g.place.spots["room"]
			g.loose()
			await g.taken()
			done("posted")}},

	{"id": "trust", "place": "ship", "spot": "lab", "turn": 90.0, "title": ["LOW ORBIT, AGAIN", "Experiment Two"], "need": ["fell"], "clues": ["kindness"],
		"cast": func() -> void:
			g.place.person("Plorb", 51.2, 8.4, 250)
			_ship_doors([]),
		"run": func() -> void:
			g.lock()
			g.cam(Vector3(49.0, 0, 8.0), 9.5)
			g.ui.fade(0.0, 1.0)
			await g.wait(1.0)
			await say("Plorb", "Welcome back! You look rested. Do you look rested? I can't tell with humans.")
			if G.has("camera"):
				await say("Norb", "HA! This time I brought a camera.")
				await say("Plorb", "Oh, lovely! That goes in the little tray, with your keys. Here's your ticket.")
				await say("Norb", "...It's got a number on it.")
			await say("Norb", "What is it this time, you fiend? Needles? Lasers? A smaller duck?")
			await say("Plorb", "Worse. Small talk.")
			await say("Plorb", "I will begin. \"How about that weather?\"")
			var i := await g.ask(["\"It's... outside. As usual.\"", "\"The weather is a government program.\"", "(Scream quietly.)"])
			await say("Plorb", ["Good. GOOD. That was almost a sentence people say.", "Oh, ours too! See, that's called COMMON GROUND.", "I'll write down \"passionate\"."][i])
			await say("Plorb", "Next. \"Do you have any hobbies?\"")
			i = await g.ask(["\"I hunt aliens.\"", "\"I moderate.\"", "\"What have you heard?\""])
			G.choices["hobby"] = i
			await say("Plorb", ["How's that going? ...No, really, I'm asking. That's the experiment.", "I don't know what that is, and I'm already sorry for you.", "Only that you eat loudly. It's in the radio logs."][i])
			await say("Plorb", "And now, the final horror. You will close your eyes, and fall backward... and I will CATCH you.")
			await say("Norb", "What if you don't?")
			await say("Plorb", "Then we'll both have learned something.")
			g.hush()
			g.loose()
			var s := await g.play(FirstGames.play("fall"))
			g.lock()
			g.cam_back()
			await say("Plorb", "Three falls! And at the end you did NOTHING! You did nothing so WELL!" if s > 0.9 else "You trusted me! There were three falls, and at LEAST one was trust!" if s > 0.3 else "You and the table are very close now. That also counts.")
			await say("Norb", "What do you get out of this? What's it for?")
			await say("Plorb", "It's for next time. One day it won't be me back there.")
			await say("Norb", "...He's holding a pillow. That makes it worse.")
			g.hush()
			g.clue("kindness")
			await g.wait(0.6)
			await say("Plorb", "Guard! Please walk our guest to his cell. Gently. He bruises like a pudding.")
			g.hush()
			g.loose()
			done("fell")},

	{"id": "sneak1", "place": "ship", "spot": "cell", "turn": 180.0, "goal": "Sneak to the cafeteria", "need": ["lid"], "gives": ["lid"], "clues": ["tupperware"], "at": "shipfridge",
		"cast": func() -> void:
			_ship_doors(["cell_door", "cafe_door", "habitat_door", "lower_door"])
			g.guard("Guard", "Guard", [Vector3(12, 0, 13.6), Vector3(28, 0, 13.6)])
			g.guard("Guard 2", "Guard", [Vector3(52, 0, 13.4), Vector3(35.4, 0, 13.4)])
			g.place.person("Blurna", 31.0, 15.7, 0),
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.8)
			await g.wait(0.8)
			await say("Norb", "They left the door unlocked. Rookie mistake. Or hospitality.")
			await say("Norb", "I smell... food? I need proof, and also lunch. The cafeteria's down the corridor.")
			g.hush()
			g.loose()
			now["sub"] = "Stay out of the yellow. {sneak} to sneak, hide in lockers, or hold {lecture} to explain a guard to sleep.",
		"caught": func() -> void:
			await _march("cell", [["Guard", "Sir. Cell. Please. My feet hurt."], ["Guard", "We talked about this, sir. This is a corridor. You are a cell person."], ["Guard", "You are very bad at this. I say that with respect."]]),
		"on": {"@Blurna": func() -> void:
				await g.talk([["Blurna", "TODAY WE HAVE GREEN."], ["Norb", "What's in the green?"], ["Blurna", "PINK."], ["Norb", "And what's in the pink?"], ["Blurna", "YOU DON'T WANT PINK."]]),
			"shipfridge": func() -> void:
				if not G.looked.has("rack"):
					await g.talk([["Norb", "There it is. One staff fridge. Nobody abou..."]])
					Sound.play("steps")
					await g.talk([["Norb", "FEET. Lots of feet. Some of them are on the ceiling."], ["Norb", "There's no locker. I don't FIT under a table. ...There's an empty corner. Arms out, Norbert. Be a thing."]])
					var up := await g.play(FirstGames.play("rack"))
					G.looked["rack"] = true
					await g.talk([["Norb", "They've gone. I've got three coats, a scarf and somebody's lunch."], ["Norb", "I've never been so useful in my life." if up > 0.7 else "They want to have me BOLTED DOWN."], ["Norb", "And one of them told me his whole night. He leaves the pad switched on. The transit pad! He told a COAT RACK!"], ["Norb", "\"She likes him home by breakfast.\" WHO does? How high up does this go?"]])
				g.lock()
				await say("Norb", "The staff fridge. Yogurt. Not yogurt. Something with a name tag. And...")
				await say("Norb", "...Tupperware. With masking tape. In Mom's handwriting. \"B. PLUNKETT\".")
				await say("Norb", "They've abducted MOM'S TUPPERWARE. These monsters. She's got a LEDGER!")
				g.hush()
				g.give("lid")
				g.clue("tupperware")
				g.loose()
				done("lid")}},

	{"id": "sneak2", "place": "ship", "back": "lunch", "goal": "Find a way off the ship", "sub": "The transit bay is south of the cafeteria.", "at": "shippad", "need": ["left2"], "keep": true,
		"cast": func() -> void:
			_ship_doors(["cell_door", "cafe_door", "habitat_door", "lower_door"])
			g.guard("Guard", "Guard", [Vector3(23.0, 0, 28.0), Vector3(23.0, 0, 32.0), Vector3(30.0, 0, 32.4)])
			g.place.person("Blurna", 31.0, 15.7, 0),
		"caught": func() -> void:
			await _march("lunch", [["Guard", "Sir. The pad is for luggage. Go and sit with your lunch."], ["Guard", "Again? I'd only just gotten comfortable."], ["Guard", "Have we met, sir? You've got a very... HANGABLE way of standing."]]),
		"verbs": {"shippad": "Step on the teleporter"},
		"on": {"shippad": func() -> void:
			g.lock()
			g.norb.position = Vector3(26, 0.1, 30)
			if G.looked.has("rack"): await say("Norb", "The light's on. He really does leave it on. ...Nobody lies to a rack.")
			await say("Norb", "One teleporter. Two buttons: \"HOME\" and \"COW\". Easy.")
			await say("Norb", "...I pressed cow, didn't I.")
			g.hush()
			Sound.play("abduct")
			g.norb.pose = "panic"
			g.beam(g.norb.position)
			await g.wait(1.4)
			await g.ui.fade(1.0, 0.5, Color("d8ffe8"))
			g.beam(Vector3.INF)
			g.loose()
			done("left2")}},
	]


## Kiran, on his break.
func _lunch() -> void:
	if G.place == "pudding": g.place.person("Kiran", 16.4, 58.0, 200)


func _brad_booth(pose := "sit") -> void:
	_lunch()
	var b := g.place.person("Brad", 21.0, 60.36, 0, pose)
	if pose == "sit":
		b.position.z = 60.5
	b.turn(0.0, true)


## He's gone under. And then he hasn't.
func _brad_wakes() -> void:
	var b: Person = g.place.folk["Brad"]
	g.lock()
	g.cam(b.position, 7.0)
	await g.wait(0.6)
	b.pose = "sit"
	b.position.z = 60.5
	b.turn(0.0, true)
	await say("Brad", "Huh? I'm up. I'm UP. Did you say something about a man who ate a hat?")
	await say("Norb", "(I got to an INTERESTING part. That's where I went wrong.)")
	await say("Brad", "Keep going, bro. This is gold. I'm at four percent and I'm not stopping.")
	g.hush()
	g.loose()
	var s := await g.play(FirstGames.play("bore"))
	g.lock()
	b.pose = "asleep"
	b.position.z = 60.36
	Sound.play("sleep")
	await g.wait(0.7)
	await say("Norb", "Asleep. Mid sentence. HIS sentence." if s > 0.7 else "Asleep. It took a LITTLE longer. He's got stamina. I'll put that in his file.")
	await say("Brad", "...it's a balloon... please be a balloon...")
	await say("Norb", "Even ASLEEP he's wrong.")
	await say("Norb", "...His phone's still going. It's filming the ceiling. It's got two hundred people watching.")
	g.hush()
	g.cam_back()
	g.loose()


## Gus has seen better cows.
func _cow_school() -> void:
	var gus: Person = g.place.folk.get("Gus")
	if gus == null or WeeHours.away(gus): return
	await Blocking.over(g, gus)
	await g.talk([["Gus", "Three Christmases runnin'. She did the front half. Then she took up bowlin'."], ["Norb", "And who was the back half?"], ["Gus", "Friend of hers. Never got a name. Tall fella, or a tall lady. Real good knees."], ["Norb", "...I'll look into that. I've got a ship to catch."],
		["Gus", "Not walkin' like that, you ain't. You walk like a fella who's late. I'll walk the girls up to the circle tonight. You get on the end of the line."]])
	G.looked["half"] = true


## And that night, in the corn. If they buy it, anybody will.
func _in_line() -> void:
	if G.looked.get("lined", false): return
	await g.talk([["Gus", "Evenin'. That's Twelve, Thirty One, Eight and Forty. Do whatever the one next to you does. When she does it, not before."], ["Norb", "What if they know?"], ["Gus", "Oh, they know. They don't mind."]])
	var s := await g.play(FirstGames.play("herd", {"night": true}))
	G.looked["lined"] = true
	await g.talk([["Gus", "Well, I'll be. I'd have milked you." if s > 0.75 else "They think you're from another county. But they think you're a cow." if s > 0.4 else "Number Eight's goin' to have nightmares. You'll do in the dark."]])


func _wait_asleep(who: String, flag: String, then := Callable()) -> void:
	# do not hold the step up while waiting
	(func() -> void:
		var mine: String = now.id
		while now.id == mine and not G.did(flag):
			await get_tree().process_frame
			if g.place and g.place.folk.has(who) and g.place.folk[who].pose == "asleep":
				await g.wait(1.0)
				if then.is_valid() and g.place.folk.has(who): await then.call()
				done(flag)
				return).call()


## What the guards on the ship say, once they've said what goes with where he was going.
const MARCHED := ["Sir. I've got a form for this now. It's got your name PRINTED on it.", "You were nearly there. I'm not supposed to say that.", "I did hear you, sir. You were humming.",
	"My wife asked about you last night. I said, \"still walking into me\".", "I counted to ten that time, sir. I'm trying to help.", "Is it the sandals? They squeak. I say it as a friend.",
	"We could just meet here every day at this time. I'd like that.", "I look left, and then I look right, sir. It's never been a secret."]


## The ones it isn't in.
func _locker(n: int) -> void:
	if G.looked.has("locker_%d" % n):
		look("locker%d" % n)
		return
	G.looked["locker_%d" % n] = true
	g.bark({0: "Forty one keychains, and a list called \"WHERE MY LANYARD WAS\". The list's on its second page. No lanyard.", 4: "A birthday card. \"To the cone. From all of us at work.\" Nobody's MAILED it. ...And no lanyard."}[n])


func _march(spot: String, lines: Array) -> void:
	var n := int(G.looked.get("caught", 0))
	G.looked["caught"] = n + 1
	if spot != "cell": lines = lines.slice(1) # the first of them says where he's going, and it isn't so far any more
	await say("Guard", (lines.map(func(l: Array) -> String: return l[1]) + (MARCHED if G.place == "ship" else []))[n % (lines.size() + (MARCHED.size() if G.place == "ship" else 0))])
	g.hush()
	if spot == "cell":
		await g.go(G.place, spot, 180.0)
		g.ui.fade(0.0, 0.4)
	else: await Nabbed.back(self, spot)


# ================================================================ THREE

func _three() -> Array:
	return [
	{"id": "cows_look", "place": "farm", "spot": "field", "turn": 60.0, "hour": 8.0, "title": ["TILLERY FARM, DAWN", "The Cow Situation"], "goal": "Look at the stack of cows", "at": "cowstack", "need": ["gus1", "stack"], "clues": ["cows"],
		"goals": [["stack", "Look at the stack of cows", "It's hard to miss. It's four cows high."]],
		"run": func() -> void:
			await g.dropped("Moo? I mean, ow.")
			g.lock()
			var gus: Person = g.place.folk["Gus"]
			gus.position = Vector3(13.4, 0, 31.0)
			await g.walk(gus, g.norb.position + Vector3(1.3, 0, -0.9), 3.0) # and not in one of his cows
			g.face(gus, g.norb)
			g.face(g.norb, gus)
			await say("Gus", "Mornin', Norb. You're standin' in my breakfast.")
			await say("Norb", "Gus! I was TAKEN! There was a ship! And carpets!")
			await say("Gus", "Yep. They did the carpets last spring. Real improvement.")
			await say("Norb", "You... you've been there?")
			await say("Gus", "Four times. Good mattress. Folks are nice. They just can't put a cow back right.")
			await say("Gus", "Go on and look. By the road. I ain't even mad.")
			g.hush()
			g.loose()
			done("gus1"),
		"on": {"cowstack": func() -> void:
			g.lock()
			g.cam("stack", 11.0)
			await say("Norb", "They're stacked. Four high. In ORDER OF SIZE.")
			await say("Norb", "They took them, and then they put them back... tidy.")
			g.cam_back()
			var gus: Person = g.place.folk.get("Gus")
			if gus and not G.looked.has("stairs"):
				await Blocking.over(g, gus)
				await say("Gus", "Give me a hand gettin' 'em down, would you? I do the hay. You do the talkin'.")
				await say("Norb", "What do I say to them?")
				await say("Gus", "Nothin'. That's what I like about it.")
				g.hush()
				g.loose()
				var s := await g.play(FirstGames.play("stairs"))
				g.lock()
				G.looked["stairs"] = true
				await say("Gus", "Well, that's the neatest I ever seen it done. You ever thought about cows?" if s > 0.75 else "They're down, and they're fed. Mostly they're fed.")
				await say("Norb", "I think about cows ALL the time.")
				Sound.play("thud")
				g.hush()
				await g.wait(0.7)
				g.cam("stack", 11.0)
				await say("Norb", "...They're back up.")
				await say("Gus", "Yep. They do it themselves now. They like the view.")
				g.cam_back()
			g.hush()
			g.clue("cows")
			g.loose()
			done("stack")}},

	{"id": "cow_plan", "place": "farm", "hour": 12.0, "back": "gus", "goal": "Ask Gus how they pick the cows", "sub": "They've got Mom's Tupperware, and they won't tell me why. Gus would know how they pick a cow.", "at": "@Gus", "need": ["plan"],
		"on": {"@Gus": func() -> void:
			if G.has("camera"): await g.talk([["Norb", "They gave me my camera back, Gus. There's one picture in it, and I didn't take it."], ["Gus", "Let's see. ...Well, that's a nice one."], ["Norb", "It's black. It's all of them, waving, with the lens cap on."], ["Gus", "They wrote on the back who's who."]])
			await g.talk([["Norb", "I've been up there twice. I've got no proof, they've got my mother's Tupperware, and nobody'll say why it's always me."], ["Gus", "Barb's? Well, sure they do. She's a generous woman."], ["Norb", "What?"], ["Gus", "What?"], ["Norb", "When I go up as a guest, I get a ticket and a chair. I need the rooms without any chairs. I'm going up in disguise."]])
			var as_ := await g.ask(["\"I'll go up as a chair.\"", "\"I'll go up as a ranger.\"", "\"I'll go up as ME. Again.\""])
			await g.talk([["Gus", ["They've got chairs. Good ones.", "They don't take staff.", "They've had you, Norb. Did they KEEP you?"][as_]], ["Norb", ["Then they'd never notice one more.", "I've got the HAT for it.", "...They sent me home. In another man's pants."][as_]],
				["Gus", "They come for a cow most nights. From the circle in the corn. They only want cows, though. One of 'em's still missin'. Forty Seven."], ["Norb", "Then tonight... I'll be a cow."], ["Gus", "Got half a costume in the barn, from the Christmas play. By my bench."], ["Norb", "Which half?"], ["Gus", "The good half."]])
			done("plan")}},

	{"id": "suit", "place": "farm", "back": "gus", "goal": "Get the cow costume", "sub": "In the barn, by the workbench.", "at": "farmbench", "need": ["suited"], "gives": ["cowsuit"], "wears": {"hat": "cow"},
		"on": {"farmbench": func() -> void:
			g.give("cowsuit")
			g.dress("hat", "cow")
			await g.talk([["Norb", "It fits. It fits too well. Did somebody take my measurements?"], ["Norb", "There's a name sewn in the collar. \"B. PLUNKETT. RETURN TO.\""], ["Norb", "...MOTHER?"]])
			await _cow_school()
			await g.talk([["Norb", "There's no udder. It's on the OTHER half. I'll keep my back to the wall."]])
			if g.hour > 8.0 and g.hour < 20.0 and not g.robot: # he's got till dark
				g.lock()
				await g.ui.fade(1.0, 0.8)
				await g.ui.title("%s HOURS LATER" % Hours.COUNT[clampi(roundi(23.5 - g.hour), 2, 16)], "Still In The Cow", 1.8)
				g.set_hour(23.5, true)
				g.loose()
			done("suited")}},

	{"id": "circle", "tune": "night", "place": "farm", "hour": 23.5, "back": "barn", "goal": "Wait in the crop circle", "sub": "Through the corn maze. The way in is by the sign.", "at": "sorry", "need": ["mooed"], "clues": ["apology"],
		"cast": func() -> void:
			if G.place != "farm" or g.place.things.has("linecow0"): return
			for i in 4: g.place.put("cow", 39.6, 9.4 + i * 1.9, 90, {"c": "c09a78"} if i == 2 else {}, {"id": "linecow%d" % i, "free": true})
			g.place.person("Gus", 38.0, 12.4, 90),
		"run": func() -> void:
			if G.has("torch"): G.flags["torch_on"] = true,
		"on": {"sorry": func() -> void:
			g.lock()
			await say("Norb", "\"SORRY ABOUT THE COW.\" It's laminated. They burned a message into a cornfield, and then got worried it wasn't clear.")
			g.clue("apology")
			g.hush()
			g.loose()
			await _in_line()
			g.lock()
			await say("Norb", "Okay. Here comes a light. Be the cow, Norbert.")
			g.cam("circle", 13.0)
			await say("A voice from above", "There's one! ...It's only half.")
			await say("Another voice", "We can't. We JUST said sorry about the last cow. I laminated it.")
			await say("A voice from above", "It's looking right at us. I think it WANTS to come.")
			await say("Another voice", "...Is it wearing sandals?")
			var i := await g.ask(["\"Moo.\"", "\"Moo?\"", "\"Greetings. I am a cow.\""])
			G.choices["moo"] = i
			g.bark(["Moo.", "Moo?", "Greetings. I am a cow. Moo is what I say."][i])
			g.hush()
			await g.wait(1.6)
			await say("A voice from above", ["Oh, that's a good one. Get that one.", "It sounds unsure. Get that one. It needs us.", "That one talks. Barb's going to be so... I mean. Get that one."][i])
			g.hush()
			g.cam_back()
			g.norb.position = g.place.spots["circle"]
			g.loose()
			await g.taken()
			done("mooed")}},

	{"id": "cow47", "place": "ship", "spot": "cow", "turn": 90.0, "title": ["LOW ORBIT. COW SECTION.", "Cow 47"], "goal": "Talk to the cow", "sub": "The one that isn't in a booth. It's giving me a look.", "at": "cow47", "need": ["met47"],
		"verbs": {"cow47": "Talk to Cow 47"},
		"cast": func() -> void: _ship_doors(["cow_door"]),
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 0.9)
			await g.wait(0.9)
			await say("Norb", "I'm in. They bought it. I am a master of disguise.")
			await say("Cow 47", "Your zipper's down.")
			await say("Norb", "THE COW TALKS. THE COW TALKS!")
			g.hush()
			g.loose(),
		"on": {"cow47": func() -> void:
			g.lock()
			g.face(g.norb, g.place.things["cow47"].node)
			await say("Cow 47", "Everyone up here talks, eventually. There's nothing on TV.")
			if G.choices.has("moo"): await say("Cow 47", ["So you're the one with the moo. It was all right. Bit flat.", "So you're the one who said it like a question. It isn't a question, chief.", "\"Greetings. I am a cow.\" They've played it to the whole ship."][int(G.choices.moo) % 3])
			await say("Norb", "You're Cow 47! Gus is worried sick!")
			await say("Cow 47", "Is he? Is he, though? He's got forty six others. Up here I'm the only one. I have a PARKING SPOT.")
			var i := await g.ask(["\"Why do they want cows?\"", "\"What do they want with ME?\"", "\"Can I have your autograph?\""])
			await say("Cow 47", ["Honestly? They thought we were in charge. Big, calm, always chewing something over. They were SO embarrassed.", "You? You're a favor. That's all I know. Somebody asked for a favor.", "I don't have thumbs, chief."][i])
			await say("Cow 47", "You want answers, they're in Records. It's across the hall and down. But you'll need a staff lanyard.")
			await say("Cow 47", "Plorb's hopeless with his. It's in the lockers, two doors down. Try them all, he can never remember which is his.")
			await say("Norb", "Thank you, Forty Seven.")
			await say("Cow 47", "Call me Denise.")
			g.hush()
			g.loose()
			done("met47")}},

	{"id": "lanyard", "place": "ship", "back": "cow", "goal": "Find a staff lanyard", "sub": "Try the lockers, two doors down. Watch the guard.", "at": func() -> String: return "locker0" if not G.looked.has("locker_0") and not g.robot else ("locker4" if not G.looked.has("locker_4") and not g.robot else "locker2"), "need": ["lanyard"], "gives": ["lanyard"],
		"cast": func() -> void:
			_ship_doors(["cow_door", "locker_door"])
			g.guard("Guard", "Guard", [Vector3(24, 0, 13.6), Vector3(45, 0, 13.6)], {"speed": 1.7}),
		"caught": func() -> void:
			await _march("cow", [["Guard", "Bad cow. Back to the cow room."], ["Guard", "Who keeps letting this cow out?"], ["Guard", "This cow has sandals. I'm not paid enough to notice."]]),
		"on": {"locker0": func() -> void: _locker(0), "locker4": func() -> void: _locker(4), "locker2": func() -> void:
			g.give("lanyard")
			await g.talk([["Norb", "Behind the lunch. One staff lanyard. \"MR. ELVER, PAYROLL.\" The photo's of an eel."], ["Norb", "Close enough. I've had worse photos."], ["Loudspeaker", "WOULD MR. ELVER PLEASE COME TO PAYROLL. NOBODY HAS BEEN PAID."], ["Norb", "...Poor guy."]])
			done("lanyard")}},

	{"id": "records", "place": "ship", "back": "corridor", "goal": "Read your file in Records", "sub": "Why do they keep picking ME? Farther down the hall, south side.", "at": "files", "need": ["file"], "gives": ["file"], "clues": ["file"],
		"cast": func() -> void:
			_ship_doors(["cow_door", "locker_door", "records_door"])
			g.guard("Guard", "Guard", [Vector3(26, 0, 13.6), Vector3(42, 0, 13.6)], {"speed": 1.6})
			g.guard("Guard 2", "Guard", [Vector3(56, 0, 13.4), Vector3(48.6, 0, 13.4)], {"turns": true}),
		"caught": func() -> void:
			await _march("cow", [["Guard", "Mr. Elver! You've been working too hard. You've got hooves. Go and lie down."], ["Guard", "Is it about our wages, Mr. Elver? No? Then back you go."], ["Guard", "I'm going to start charging you rent."]]),
		"on": {"files": func() -> void:
			g.lock()
			g.guards.clear()
			await say("Norb", "It isn't alphabetical. It's by what you're like.")
			g.hush()
			var tried: Array = []
			while not g.robot: # he'll know it when he sees it
				var left := [0, 1, 2].filter(func(q: int) -> bool: return tried.count(q) < 2)
				var i: int = left[await g.ask(left.map(func(q: int) -> String: return ["\"HUMANS, DANGEROUS.\"", "\"HUMANS, QUIET.\"", "\"HUMANS, INDOORS.\""][q]))]
				if i == 2: break
				await say("Norb", ["It's empty. There's a note. \"Will let you know.\"" if 0 not in tried else "Still empty. I could write MYSELF in. ...I don't have a pen.", "It's the traffic cone. There's nine pages on it. They LOVED that cone." if 1 not in tried else "\"Subject did not complain once.\" All right. I get it."][i])
				tried.append(i)
			score("clues")
			await say("Norb", "\"NORBERT.\" It's the only one in here. They have a FILE on me. I've always wanted a file.")
			g.hush()
			g.loose()
			await g.play(FirstGames.play("file"))
			g.lock()
			await say("Norb", "...\"Keep.\" They want to KEEP me.")
			await say("Norb", "There's a page stuck to the back. \"Planet: EARTH. Purpose: UNCLEAR.\" ...That's a bit rude.")
			await say("Norb", "\"Subject: PLUNKETT, NORBERT. Status: Indoors. Purpose of program: ENRICHMENT.\"")
			await say("Norb", "\"Goal: get him out of the house. Sponsor: B.P.\"")
			score("")
			await say("Norb", "B.P.?! BIG PASTA is funding my abductions?")
			g.hush()
			g.give("file")
			g.clue("file")
			var p := g.place.person("Plorb", 45.4, 15.9, 180)
			g.face(p, g.norb)
			g.face(g.norb, p)
			await say("Plorb", "Mr. Elver! At last. My check's three weeks... oh. You're early, Norbert. Why are you a cow?")
			await say("Norb", "Moo.")
			await say("Plorb", "Well, since you're here. Experiment Three has been waiting behind that wall for an HOUR, and he's very nervous.")
			await say("Norb", "...HE?")
			g.hush()
			g.loose()
			done("file")}},

	{"id": "snack", "place": "ship", "spot": "habitat", "turn": 180.0, "title": ["HUMAN HABITAT", "Experiment Three: Share A Snack"], "need": ["snacked"], "wears": {"hat": "fedora"}, "takes": ["cowsuit"],
		"cast": func() -> void:
			_ship_doors([])
			if G.place != "ship" or g.place.things.has("snackcurtain0"): return
			for i in 8: g.place.put("curtain", 17.4 + (i % 4) * 0.21 + (i >> 2) * 1.68, 18.7, 0, {"c": "8a5a9a"}, {"id": "snackcurtain%d" % i, "free": true, "stands": true, "name": "", "look": "It's a curtain. It's breathing."})
			g.place.person("Plorb", 22.0, 20.6, 260),
		"run": func() -> void:
			g.take("cowsuit")
			g.dress("hat", "fedora")
			g.lock()
			g.norb.position = Vector3(19.4, 0, 20.4)
			g.norb.turn(PI, true)
			g.cam(Vector3(20.4, 0, 21.0), 8.0)
			g.ui.fade(0.0, 0.9)
			await g.wait(0.8)
			await say("Plorb", "Behind this curtain is another subject. You each have half a kitchen. Together, you'll make... one sandwich.")
			await say("Voice behind the curtain", "Is... is it there? Is it big?")
			await say("Norb", "I'm husky.")
			await say("Voice behind the curtain", "IT SPOKE. Okay. Okay. Be cool. Offer it the snack.")
			g.hush()
			g.loose()
			var s := await g.play(FirstGames.play("snack"))
			g.lock()
			score("cozy")
			await say("Voice behind the curtain", "It gave me the bigger half. On purpose. Is somebody writing this down?" if s > 0.5 else "It wanted the pickle. ...I'd have wanted the pickle.")
			await say("Norb", "...Good sandwich.")
			await say("Voice behind the curtain", "...Good sandwich.")
			var chat := await g.ask(["\"Do you get out much?\"", "\"Is that a RADIO I can hear?\"", "\"What's it like, being abducted?\""])
			G.choices["curtain"] = chat
			await say("Voice behind the curtain", ["Define out.", "NO. ...What station do you like?", "They keep telling me I'm the control."][chat])
			await say("Norb", ["Past the mailbox.", "The bit between the stations.", "I think I'm the experiment."][chat])
			await say("Voice behind the curtain", ["...You've been PAST it?", "...That's the best bit.", "...Congratulations."][chat])
			await say("Norb", "I'm keeping my half of the chip. As evidence.")
			await say("Norb", "Do I know your voice from somewhere?")
			await say("Voice behind the curtain", "NO. I'm a normal human person who lives above ground. I have to go. My mother's here.")
			await say("Plorb", "A shared snack! Do you know how rare that is? I have to sit down. I have to call B.P.!")
			await say("Norb", "WHO. IS. B.P.?")
			await say("Plorb", "Oh, look at the time. It's nearly Wednesday. And would you take this home with you? It's been washed.")
			await say("Norb", "That's Mom's dish. It's clean. What did you do to it?")
			await say("Plorb", "We let it soak. Bye!")
			G.flags["dish"] = true
			g.hush()
			g.cam_back()
			g.loose()
			await g.taken()
			for i in 8: g.place.remove("snackcurtain%d" % i)
			done("snacked")},
	]


# ================================================================ FOUR

func _four() -> Array:
	return [
	{"id": "board", "place": "basement", "spot": "room", "hour": 11.0, "title": ["THURSDAY", "The Board Never Lies"], "goal": "Work it out on The Board", "sub": "Pin together two clues that share something. Who is B.P.?", "at": "basement:cork", "need": ["bp"], "grounded": "Not until I've cracked this. I've got string and I'm not afraid to use it.",
		"run": func() -> void:
			g.ui.fade(0.0, 0.8)
			await g.talk([["Mom", "NORBERT! It's eleven o'clock! It's THURSDAY!"], ["Norb", "I'm up, Mother! I've been up for SECONDS!"], ["Norb", "Okay. Think. Enrichment. Snacks. \"B.P.\" I've seen those letters before. On something with a lid."]]),
		"on": {"cork": func() -> void:
			if g.robot: G.thoughts.append("bp")
			score("clues")
			await g.play(Mini.Board.new())
			if "bp" in G.thoughts:
				await g.talk([["Norb", "B. P. On the file. On the lid. Barb. Plunkett."], [score.bind("")], ["Norb", "...MOM?!"], ["Norb", "No. No, no. She's a victim. She's a pawn. She's... upstairs."], ["Norb", "I need evidence. Mom keeps everything. She'll have kept this."]])
				done("bp")
			else:
				var n := int(G.looked.get("board_left", 0)) # plainer every time he walks away from it
				G.looked["board_left"] = n + 1
				g.bark(["The Tupperware had letters on it. So did my file.", "Masking tape, on a lid. And \"Sponsor\", on a file. Same two letters.", "I'll need the string. One end on the file. The other end on the tupperware."][mini(n, 2)])}},

	{"id": "bill", "place": "pudding", "back": "porch", "hour": 14.0, "goal": "Get to the mailbox before Mom does", "sub": "The phone bill's in there. Out front, by the gate.", "at": "pudding:mailbox", "need": ["bill"], "gives": ["phonebill"], "clues": ["phone"],
		"verbs": {"mailbox": "Go through Mom's mail"},
		"on": {"mailbox": func() -> void:
				g.lock()
				await say("Norb", "Coupons. Coupons. Phone bill. \"Long distance calls: one. Every Thursday. Forty minutes.\"")
				await say("Norb", "\"Distance: 4.3... LIGHT YEARS.\" And they charged her LOCAL RATES?")
				g.hush()
				g.give("phonebill")
				g.clue("phone")
				if not G.looked.has("mail"):
					await say("Norb", "And there's more. There's a whole stack. ...And there's slippers on the path.")
					g.hush()
					var mom: Person = g.place.folk.get("Mom")
					var home := [Vector3(18.6, 0, 29.5), deg_to_rad(200.0), "stand"]
					if mom: FirstGames.stay(mom, g.place.nearest_free(Vector3(12.0, 0, 34.8)), 0.0, "stand", home) # at the front door
					g.loose()
					var sorted := await g.play(FirstGames.play("mail"))
					if mom:
						FirstGames.stay(mom, g.place.nearest_free(g.norb.position + Vector3(1.5, 0, -0.6)), 270.0, "stand", home) # and she's walked down
						g.face(mom, g.norb)
					g.lock()
					G.looked["mail"] = true
					await say("Mom", "Norbert! You're outside! ON PURPOSE!")
					await say("Mom", "Is that all there was today, hon? Just the junk?" if sorted > 0.7 else "Hon, there's a letter sticking out of your robe. It's from my hairdresser.")
					await say("Norb", "It's a slow day for MAIL, Mother." if sorted > 0.7 else "That's... a bookmark.")
				else: await say("Mom", "Norbert! You're outside! ON PURPOSE!")
				await say("Norb", "Just... enjoying the... air. Mother, who do you call on Thursdays?")
				await say("Mom", "Oh, a friend from bowling. She lives out of town.")
				await say("Norb", "How far out of town?")
				await say("Mom", "Well, I've got to get ready. League night! There's a plate in the oven.")
				g.hush()
				g.loose()
				done("bill"),
			"@Mom": func() -> void:
				await g.talk([["Mom", "Don't get the mail, hon. I'll get the mail. I like the mail."], ["Norb", "...I bet you do."]])}},

	{"id": "tail", "tune": "noir", "no_cases": true, "place": "pudding", "spot": "table", "turn": 180.0, "hour": 19.4, "goal": "Follow Mom to the bowling alley", "at": func() -> String: return "@Mom, bowling" if g.place.folk.has("Mom, bowling") and not g.robot else "lanesdoor", "need": ["tailed"], "mom_away": true, "verbs": {"tailcookie": "Look at the evidence"}, "on": {"tailcookie": _dead_drop, "@Mom, bowling": func() -> void: g.bark(Fresh.of(["If I say hello now, I'll never know.", "No. You don't TAP a suspect.", "Close enough to smell the casserole. That's TOO close.", "Not a word, Norbert. Not even \"hi\"."]))},
		"cast": func() -> void: _mom_walk(),
		"run": func() -> void:
			g.norb.position = g.place.spots["porch"] + Vector3(-2.2, 0, -0.2)
			g.stage.focus = g.norb.position
			now["sub"] = "Stay behind her, out of the yellow. She stops to look back."
			g.ui.fade(0.0, 0.6)
			await g.talk([["Norb", "There she goes. Bowling bag. Bowling shoes. Casserole. Who takes a CASSEROLE bowling?"]]),
		"caught": func() -> void:
			await say("Mom, bowling", ["Norbert? Is that you behind that very thin tree?", "Honey, if you want to come bowling, you can just say so.", "NORBERT PLUNKETT. Your oven plate's getting cold.", "I can see your hat, sweetheart. It's a lovely hat. I can see all of it.", "Honey, a mailbox doesn't have sandals."][int(G.looked.get("mom_saw", 0)) % 5])
			G.looked["mom_saw"] = int(G.looked.get("mom_saw", 0)) + 1
			await say("Norb", ["I'm... taking the trash for a walk.", "I'm not Norbert. I'm a SHRUB, ma'am.", "I'm inspecting the sidewalk. It's... all here."][(int(G.looked.mom_saw) - 1) % 3])
			g.hush()
			await Nabbed.back(self),
		"sent": func() -> Vector3: return g.get_place("pudding").spots["porch"] + Vector3(-2.2, 0, -0.2), # behind her, not at the kitchen table
		},

	{"id": "bowl", "place": "pudding", "back": "lanes", "goal": "Look around Pudding Lanes", "sub": "Mom came in here, with a hot dish. So where is she?", "at": func() -> String: return "trophies" if "trophy" not in G.clues else "@Regular Steve", "need": ["bowled"], "mom_away": true, "clues": ["trophy", "steve"], "wears": {"shoes": "bowling"}, "gives": ["shoes"],
		"cast": func() -> void:
			g.place.person("Regular Steve", 72.0, 59.2, 240)
			g.place.person("Mrs. Hendershot", 62.0, 58.6, 180),
		"on": {"trophies": func() -> void:
				if "trophy" in G.clues:
					g.bark("The Abductees, 1989. Undefeated.")
					return
				g.lock()
				await say("Norb", "\"League Champions, 1989. The Abductees.\" There's a team photo.")
				await say("Norb", "Mom, front row. Next to a very short lady with a perm. And two... no. THREE fingers. On one hand. It's a very long hand.")
				if G.looked.has("sketch"): await say("Norb", "There's a bit of an apron, at the edge. ...I've DRAWN that apron.")
				g.hush()
				g.clue("trophy")
				g.loose()
				g.ui.goal("Ask the shoe man about Mom", "He's trying very hard to lean on things."),
			"@Regular Steve": func() -> void:
				g.lock()
				g.face(g.norb, g.place.folk["Regular Steve"])
				await say("Regular Steve", "WELCOME TO THE BOWL PLACE. I AM THE SHOE HUMAN.")
				await say("Norb", "Steve. Where's my mother?")
				await say("Regular Steve", "I HAVE SEEN NO MOTHERS. NOT THROUGH THAT DOOR. NOT WITH A CASSEROLE.")
				g.clue("steve")
				var i := await g.ask(["\"Let me through that door.\"", "\"You're an alien, Steve.\"", "\"Your mustache is on your forehead.\""])
				await say("Regular Steve", ["ONLY LEAGUE HUMANS MAY PASS. YOU MUST DEFEAT ME. AT THE BOWL.", "THAT IS HURTFUL AND ACCURATE. ...I MEAN HURTFUL. DEFEAT ME AT THE BOWL.", "THAT IS WHERE I KEEP IT. ENOUGH. WE SETTLE THIS AT THE BOWL."][i])
				await say("Regular Steve", "FIRST, SHOES. IT IS THE LAW.")
				g.hush()
				g.give("shoes")
				g.dress("shoes", "bowling")
				g.loose()
				var s := await g.play(Mini.Bowl.new())
				g.lock()
				if s > 0.6:
					await say("Regular Steve", "YOU HAVE DEFEATED ME WITHIN NORMAL HUMAN LIMITS.")
				else:
					await say("Regular Steve", "I HAVE WON. I FEEL TERRIBLE. IS THIS WHAT WINNING IS? TAKE THE KEY. PLEASE.")
				await say("Regular Steve", "SHE IS NOT IN DANGER, NORB HUMAN. SHE IS IN THE KITCHEN. IT IS A VERY FAR KITCHEN.")
				await say("Norb", "How do you know my name?")
				await say("Regular Steve", "THERE IS A NEWSLETTER.")
				g.hush()
				g.loose()
				done("bowled")}},

	{"id": "lane13", "place": "pudding", "back": "lanes", "goal": "Go through the staff door", "sub": "\"THIS MEANS YOU, NORBERT.\" Yes. It does.", "at": "lanepad", "need": ["through"], "clues": ["lane13"], "mom_away": true,
		"cast": func() -> void:
			g.place.person("Regular Steve", 72.0, 59.2, 240)
			g.place.unlock("staffdoor"),
		"verbs": {"lanepad": "Step onto Lane 13"},
		"on": {"lanepad": func() -> void:
			g.lock()
			g.clue("lane13")
			await say("Norb", "Lane 13. It isn't a lane. It's a door.")
			await say("Norb", "Mom comes here every Thursday. With a casserole.")
			var i := await g.ask(["Step on. For truth.", "Step on. For Mom.", "Step on. For the casserole."])
			G.choices["through"] = i
			await say("Norb", ["For truth. And for eleven years of being right.", "Hang on, Mom. I'm coming. I've got the shoes.", "It had better be the tuna one."][i])
			g.hush()
			g.norb.position = Vector3(78.4, 0.1, 55.6)
			g.loose()
			await g.taken()
			done("through")}},
	]


const CLASS := ["Small Vleem", "Smaller Vleem", "Smallest Vleem"]

## A school trip, in front of the picture.
func _class_in() -> void:
	if G.place != "home" or G.did("portrait"): return
	g.place.person("Museum Guide", 9.0, 9.0, 80, "point")
	for i in 3: g.place.person(CLASS[i], [10.1, 10.9, 14.6][i], [9.6, 9.9, 9.6][i], [180, 180, 250][i]) # the smallest never stands where the others do


## They know it by heart. He doesn't.
func _portrait() -> void:
	g.lock()
	if not g.place.folk.has(CLASS[2]): _class_in()
	var small: Person = g.place.folk[CLASS[2]]
	g.cam(Vector3(12.8, 0, 10.6), 6.5)
	await g.walk(g.norb, Vector3(13.2, 0, 9.3), 2.2, 250)
	await say("Museum Guide", "AND THIS IS THE FAMOUS ONE. NO FLASH. NO LICKING. WHO CAN TELL ME HER NAME?")
	await say("Norb", "(Curlers. That robe. ...I know that robe.)")
	score("mom")
	await g.say("Small Vleem", "BARB THE UNAFRAID!", "The whole class")
	await say("Museum Guide", "OUR SCOUTS TOOK HER BY MISTAKE, IN 1989. AND DID SHE SCREAM?")
	await g.say("Smaller Vleem", "NO! SHE ASKED IF WE HAD EATEN!", "The whole class")
	await say("Norb", "(That's my mother. She's in a museum. She's in CURLERS in a museum.)")
	g.hush()
	small.face_to(g.norb.position)
	await g.wait(0.9)
	g.face(g.norb, small)
	await say("Smallest Vleem", "THIS ONE HAS GOT THE SAME CHIN.")
	for w: String in CLASS: g.place.folk[w].face_to(g.norb.position)
	await say("Norb", "(Don't move, Norbert. It's working it out.)")
	var i := await g.ask(["\"I'm from the other dome.\"", "\"Everybody's got a chin.\"", "\"...That's my mom.\""])
	G.choices["chin"] = i
	match i:
		0: await say("Smallest Vleem", "MY GRANDMOTHER IS FROM THE OTHER DOME. SHE HAS NOT GOT A CHIN.")
		1:
			await say("Museum Guide", "THAT IS A VERY GOOD POINT. WHO CAN SHOW ME THEIR CHIN?")
			await say("Smaller Vleem", "WHERE DO THEY KEEP IT?")
		2:
			g.hush()
			await g.wait(1.6)
			await say("Smallest Vleem", "CAN SHE COME TO OUR SCHOOL?")
			await say("Norb", "...I'll ASK her.")
	await say("Norb", "So, is she in today? In the museum?")
	await say("Smallest Vleem", "NO. IT IS THURSDAY. ON THURSDAYS SHE IS AT GLORNA'S HOUSE. ON MILD STREET. EVERYBODY KNOWS THAT.")
	await say("Smallest Vleem", "I FELL OVER OUTSIDE IT. SHE DID MY KNEE.")
	await say("Norb", "...Did she blow on it?")
	await say("Smallest Vleem", "SHE BLEW ON IT.")
	if G.looked.has("odd_bp_home_momchair") and not G.looked.has("sketch"): await say("Norb", "(GLORNA. Six LETTERS. \"An old friend.\" ...It FIT.)")
	await say("Museum Guide", "COME ALONG, CLASS. NEXT IS THE HUMAN. IT HAS FOUR WHEELS.")
	g.hush()
	var n := 0
	for w: String in ["Museum Guide"] + CLASS:
		_off_to(g.place.folk[w], Vector3(10.9, 0, 12.8), Vector3(19.4 - n * 0.9, 0, 13.0), n * 0.45)
		n += 1
	g.cam_back()
	g.clue("portrait")
	g.loose()
	done("portrait")


## Off they go, one after the other, and nobody waits for them.
func _off_to(p: Person, by: Vector3, to: Vector3, late: float) -> void:
	await g.wait(late)
	if is_instance_valid(p):
		p.pose = "stand"
		await g.walk(p, by, 2.4)
	if is_instance_valid(p): await g.walk(p, to, 2.4, 0)


## The knocking's what opens it. A save from before these waited for that may already have one of them going.
static func _hatch_open() -> bool: return G.did("case_knock") or ["knock", "gator", "metro", "hoa", "lost"].any(func(id: String) -> bool: return int(G.cases.get(id, 0)) != 0)


## He's nearly lost her. She's noticed, which is more than he has.
func _lost_her(p: Person, mine: String) -> void:
	p.set_meta("waits", true)
	g.bark("Where'd she go? I've LOST her. I looked at one hedge!")
	await g.wait(2.2)
	if not is_instance_valid(p) or now.id != mine: return
	g.ui.bark(p, "My, what a lovely FIRE HYDRANT! I could look at it all night!", Color("ff9ab8"), 3.0)
	await g.wait(2.8)
	if not is_instance_valid(p): return
	p.remove_meta("waits")
	if now.id == mine and g.busy == 0: g.bark("She's stopped. She's lost me. Professionals can't STAND that.")


## She's left it on a gatepost, where anybody could find it.
func _dead_drop() -> void:
	if G.looked.has("tail_cookie"):
		g.bark("It's just a gatepost. ...That's what they WANT it to be.")
		return
	await g.talk([["Norb", "A cookie. In foil. There's a note on it. \"FOR THE WALK, HON.\""], ["Norb", "\"Hon.\" So that's his CODE NAME."]])
	var i := await g.ask(["(Take it. As evidence.)", "(Eat the evidence.)", "(Leave it for Hon.)"])
	G.looked["tail_cookie"] = true
	G.choices["hon"] = i
	await g.talk([[["Norb", "It's still warm. He can't be far. He might be BEHIND me."]], [["Norb", "...Oatmeal. Whoever Hon is, somebody thinks the WORLD of him."]], [["Norb", "He'll have been walking all night, the same as me. I'm not a monster."]]][i])
	if i < 2: g.place.remove("tailcookie")


func _mom_walk() -> void:
	var stops := [Vector3(14.0, 0, 37.0), Vector3(30, 0, 37.4), Vector3(47.5, 0, 37.2), Vector3(51.0, 0, 46.0), Vector3(51.0, 0, 57.0), Vector3(58.5, 0, 64.6), Vector3(68.5, 0, 64.4)]
	var p := g.guard("Mom, bowling", "Mom, bowling", [stops[0]], {"reach": 7.0, "speed": 0.0})
	p.set_meta("always", true)
	var q: Dictionary = g.guards.back()
	q.path = PackedVector3Array()
	var mine: String = now.id
	(func() -> void:
		await g.wait(2.5)
		for i in range(1, stops.size()):
			while is_instance_valid(p) and g.busy > 0:
				await get_tree().process_frame
			if not is_instance_valid(p) or now.id != mine: return
			for w in g.place.path(p.position, stops[i]):
				while is_instance_valid(p) and p.position.distance_to(w) > 0.1:
					await get_tree().process_frame
					if not is_instance_valid(p) or now.id != mine:
						return
					if g.busy > 0 or q.saw > 0.05:
						p.speed = 0.0
						continue
					# she slows down if he falls too far behind, but not if he's gone on ahead: that way she'd never get there
					var ahead := g.norb.position.distance_to(stops[-1]) < p.position.distance_to(stops[-1])
					var off := p.position.distance_to(g.norb.position)
					var quick := i == 5 and not G.looked.has("tail_lost") # round the corner, she gets on a bit
					var pace := 2.3 if ahead or off < 17.0 else 0.0
					if quick and not ahead: pace = 4.2 if off < 12.0 else 0.0
					if p.has_meta("waits"): pace = 0.0
					elif pace == 0.0 and not ahead and not g.robot and not G.looked.has("tail_lost"):
						G.looked["tail_lost"] = 1
						p.speed = 0.0
						_lost_her(p, mine)
					if g.robot: pace = 9.0
					q.wait = 0.2
					var d := w - p.position
					p.position += d.limit_length(minf(d.length(), pace * get_process_delta_time()))
					p.speed = pace
					if pace > 0.0: p.turn(atan2(d.x, d.z))
			if not is_instance_valid(p) or now.id != mine:
				return
			p.speed = 0.0
			if i == 4 and not G.looked.has("tail_cookie") and not g.place.things.has("tailcookie"): # and this once, she doesn't look
				g.ui.bark(p, "I made one too many. I'll just leave it here.", Color("ff9ab8"), 2.6)
				var at := g.place.nearest_free(p.position + Vector3(1.3, 0, 0.4))
				if at.distance_to(g.norb.position) < 1.0: at = g.place.nearest_free(p.position + Vector3(-1.3, 0, -0.4)) # he's standing there
				g.place.put("leftcookie", at.x, at.z, 0, {}, {"id": "tailcookie", "name": "Something in foil", "look": "", "reach": 1.6})
				if not g.robot:
					await g.wait(1.6)
					if g.busy == 0 and now.id == mine: g.bark("She's put something down. And she's WALKED OFF.")
			elif i < stops.size() - 1 and not g.robot:
				# a look back, with a warning first
				g.ui.bark(p, ["Not far now! ...If anybody was wondering.", "I'll just stop here. And look at this hedge.", "Oh, my shoelace. That'll take me a whole minute.", "Nice night for walking slowly.", "I'll wait for the light. There isn't one. I'll wait."][i % 5], Color("ff9ab8"), 2.6)
				await g.wait(0.9)
				if not is_instance_valid(p): return
				p.turn(p.rotation.y + PI)
				await g.wait(2.4)
				if not is_instance_valid(p): return
				if g.busy == 0 and now.id == mine: g.bark(["She's talking to the bushes. That's a signal.", "Nobody looks at a hedge that long. It's a drop.", "It's a slip-on. She's tying a SLIP-on.", "She's checking for a tail. I'M the tail.", "She's good. She's very good."][i % 5])
		if is_instance_valid(p) and now.id == mine:
			await g.wait(0.5)
			if not is_instance_valid(p): return
			await g.walk(p, Vector3(68.5, 0, 61.6), 2.4)
			g.guards.clear()
			g.place.drop("Mom, bowling")
			while now.id == mine and g.norb.position.distance_to(Vector3(68.5, 0, 63.6)) > 5.0:
				await get_tree().process_frame
			if now.id == mine:
				await g.talk([["Norb", "She went into the lanes. Alone. With a hot dish."], [score.bind("mom")], ["Norb", "And she held the door. For nobody. For about as long as it'd take somebody to catch up."]])
				done("tailed")).call()


# ================================================================ FIVE

func _five() -> Array:
	return [
	{"id": "arrive", "place": "home", "spot": "arrive", "turn": 60.0, "hour": 12.0, "title": ["VLEEM. 4.3 LIGHT YEARS FROM OHIO.", "Small Norb, Big World"], "goal": "Find something to wear", "sub": "The gift shop, across the plaza. Stay out of sight.", "at": "giftshop", "need": ["disguise"], "gives": ["disguise"], "wears": {"stalks": "on"},
		"cast": func() -> void:
			g.guard("Guard", "Guard", [Vector3(27, 0, 27.6), Vector3(28.5, 0, 36.0)], {"speed": 1.4})
			g.guard("Guard 2", "Guard", [Vector3(36, 0, 31.0), Vector3(45, 0, 26.0), Vector3(40, 0, 24.6)], {"speed": 1.4}),
		"run": func() -> void:
			g.lock()
			g.ui.fade(0.0, 1.4)
			await g.wait(1.4)
			score("")
			await say("Norb", "Another planet.")
			await say("Norb", "Purple sky. Two moons. A TRANSIT STATION. I'm the first human being to ever set foot on...")
			await say("Norb", "...there's a wet floor sign in English.")
			g.hush()
			await g.wait(0.3)
			await say("Loudspeaker", "ATTENTION. THERE MAY BE A HUMAN LOOSE IN THE STATION. DO NOT PANIC. DO NOT PET IT.")
			await say("Norb", "I need to blend in. There's a gift shop. There's always a gift shop.")
			g.hush()
			g.loose(),
		"caught": func() -> void:
			await _march("arrive", [["Guard", "A HUMAN! ...Is it a costume? It's a very sad costume. Back in line, please."], ["Guard", "Sir, the parade is NEXT month."], ["Guard", "Another human costume. That's six today. Yours is the least convincing."], ["Guard", "You've got the knees all wrong, sir. They don't really bend like that."], ["Guard", "It's you again. My son's got the same outfit. He's four."]]),
		"on": {"giftshop": func() -> void:
			g.lock()
			g.face(g.norb, g.place.folk["Vleem 3"])
			await say("Vleem 3", "WELCOME! ARE YOU... MR. ELVER? FROM PAYROLL?" if G.has("lanyard") else "WELCOME! ARE YOU LOCAL?")
			if G.has("lanyard"):
				await say("Norb", "(I'm still WEARING it.)  Yes. That's me. The eel.")
				await say("Vleem 3", "YOU'VE HAD WORK DONE. SO YOU'LL BE LOCAL.")
			var i := await g.ask(["\"Very local.\"", "\"I'm from the... other dome.\"", "\"I'm here for the bones.\""])
			await say("Vleem 3", ["YOU HAVE ONLY TWO EYES AND THEY ARE BOTH ON YOUR FACE. ARE YOU ILL?", "OH, THE OTHER DOME. THAT EXPLAINS THE NECK.", "SAME, FRIEND. SAME."][i])
			await say("Vleem 3", "EYESTALK HEADBAND! LOOK LIKE A LOCAL! SIX NINETY NINE!")
			await say("Norb", "I have a button and some lint.")
			await say("Vleem 3", "IS THAT EARTH LINT? ...KEEP THE CHANGE.")
			g.hush()
			g.give("disguise")
			g.dress("stalks", "on")
			g.guards.clear()
			for n: String in ["Guard", "Guard 2"]: g.place.drop(n)
			await say("Norb", "I'm invisible. I'm one of them. I've never been one of anything.")
			g.hush()
			g.loose()
			done("disguise")}},

	{"id": "museum", "place": "home", "back": "gift", "goal": "Find out where Mom went", "sub": "The Museum of Man, northwest of the plaza. They'd know about humans.", "at": "museumpic", "need": ["portrait"], "clues": ["portrait"],
		"verbs": {"museumpic": "Look at the portrait"},
		"cast": _class_in,
		"on": {"museumpic": _portrait,
			"@Museum Guide": func() -> void: await g.talk([["Museum Guide", "PLEASE STAND BEHIND THE CLASS. THEY HAVE BEEN LOOKING FORWARD TO THIS ONE."]]),
			"@Small Vleem": func() -> void: await g.talk([["Small Vleem", "I KNOW THIS ONE. I KNOW ALL THE WORDS."]]),
			"@Smaller Vleem": func() -> void: await g.talk([["Smaller Vleem", "WE SAW A STAPLER. I AM GOING TO TELL EVERYBODY."]]),
			"@Smallest Vleem": func() -> void: await g.talk([["Smallest Vleem", "YOU ARE IN THE WAY OF THE PICTURE."], ["Norb", "...What's it a picture of?"]])}},

	{"id": "mild", "place": "home", "back": "museum", "goal": "Go to Glorna's house on Mild Street", "sub": "Mom's there on Thursdays. East, past the plaza. The one with the pink door.", "at": "@Glorna", "need": ["glorna"], "wears": {"stalks": ""},
		"cast": func() -> void: g.place.person("Glorna", 64.6, 16.6, 30),
		"on": {"@Glorna": func() -> void:
			g.lock()
			g.face(g.norb, g.place.folk["Glorna"])
			await say("Norb", "GREETINGS. I AM A LOCAL. FROM THE OTHER DOME.")
			await say("Glorna", "Norbert! Oh, look at you! You're all corners! Didn't she FEED you?")
			await say("Norb", "...How does everyone know my name?")
			if G.looked.has("sketch"): # what Mom told Dale in 1989, and he drew it
				await say("Norb", "Green. Big eyes. Mom's hair. Lady, I've DRAWN you. You're in a file.")
				await say("Glorna", "Oh! Did you do the teeth, dear? People always leave out the teeth.")
				await say("Norb", "I did every ONE of them.")
			await say("Glorna", "Take off that silly headband, dear. Shoes too. We're not animals.")
			var shoes := await g.ask(["(Take them off.)", "\"My socks don't match.\"", "\"It's a disguise.\""])
			await say("Glorna", ["Good boy. They can go by the door, next to hers.", "Nobody's do, dear. That's what the rug's for.", "And it's a very good one. I'd never have known, except for all of you."][shoes])
			g.dress("stalks", "")
			if shoes == 0: await say("Norb", "(There's a pair there already. They're BOWLING shoes. They're size five.)")
			await say("Glorna", "Your... that is, a certain SOMEONE is busy in the kitchen, and it's a surprise. So go on down to the basement and say hello to my Zib.")
			await say("Norb", "Who's Zib?")
			await say("Glorna", "Thirty four years old, lovely boy, never leaves his room. Always on that radio, going on about humans.")
			await say("Norb", "...He lives in his mother's basement?")
			await say("Glorna", "SUB-basement, dear. Don't be rude. And don't sit on his mattress. It came all the way from Ohio.")
			if G.looked.get("nine", false): await say("Norb", "...Eight and a half feet of it?")
			g.hush()
			g.loose()
			done("glorna")}},

	{"id": "meet_zib", "place": "home", "back": "parlor", "goal": "Go down and meet Zib", "sub": "There are stairs. It's a basement. Of COURSE it's a basement.", "at": "zibdown", "need": ["zib"], "clues": ["zib"],
		"cast": func() -> void:
			if G.place == "home": g.place.person("Glorna", 64.6, 16.6, 30),
		"arrive": func(p: String) -> void:
			if p != "zib" or G.did("zib"):
				return
			g.lock()
			var z: Person = g.place.folk["Zib"]
			z.position = Vector3(7.0, 0, 3.6)
			z.turn(PI, true)
			await g.wait(0.6)
			score("basement") # he's got the same one on
			await say("Zib", "Mother, I said KNOCK! I'm on the air!")
			await say("Norb", "This basement. The string. The sodas. The treadmill with the PANTS on it.")
			z.face_to(g.norb.position)
			await say("Zib", "Who said...")
			z.pose = "panic"
			g.norb.pose = "panic"
			Sound.play("scream")
			await say("Zib", "AAAAAAAAAAAAAAH!")
			await say("Norb", "AAAAAAAAAAAAAAH!")
			await say("Zib", "AAAAAA... is that a trilby?")
			z.pose = "stand"
			g.norb.pose = "stand"
			await say("Norb", "...You're the first person who's ever gotten that right.")
			await Blocking.over(g, z)
			await say("Zib", "Your voice. Eats loudly. \"%s\" You're the voice on the radio! You're TruthHound_88!" % ["HUMAN HAS A TRILBY.", "IDENTIFY YOURSELF, OR I'LL KEEP LISTENING.", "IS THIS THE PIZZA PLACE."][int(G.choices.get("radio", 0))])
			await say("Norb", "And you're... BelieverInSurface?!")
			if G.choices.has("gnome"): await say("Zib", ["You WROTE to me! \"A small man who guards a lawn.\" I've put one by the stairs. It's a sock.", "You WROTE to me! You said you were looking into it! ...What did you find?", "You asked who was asking. ...It's ME, TruthHound. I was asking.", "You WROTE to me! \"The finger that went its OWN way.\" I read that out to my mother."][int(G.choices.gnome)])
			await say("Zib", "I've been looking for proof of you for NINE YEARS. Nobody believes me! The Sheriff says you're cave gas!")
			await say("Norb", "WE HAVE THE SAME SHERIFF.")
			await say("Norb", "Hang on. On the treadmill. Those are MY pants.")
			await say("Zib", "They came back with my laundry! I've been STUDYING them! There was half a nugget in the pocket. I've had it framed.")
			await say("Norb", "Then the ones they sent ME home in. The pressed ones...")
			await say("Zib", "Those are mine. Mother does the creases.")
			await say("Norb", "We've been wearing each other's pants.")
			await say("Zib", "...Is that what friends do?")
			await say("Norb", "I don't KNOW, Zib. I've got nothing to compare it to.")
			var i := await g.ask(["\"So you're not experimenting on me?\"", "\"Nice board.\"", "\"Do you want to be... friends?\""])
			await say("Zib", ["Experiment on you? They've been experimenting on ME! They made me share a SANDWICH!", "You really think so? I ran out of red string, so that's a noodle.", "Wow. Right out loud. ...Yes. Yes, please."][i])
			g.hush()
			g.clue("zib")
			g.loose()
			var shook := await g.play(Zibs.Greeting.new())
			g.lock()
			if shook > 0.7:
				await say("Zib", "We did it! Nobody had to go to the NURSE!")
			else:
				await say("Norb", "That was my THUMB, Zib.")
				await say("Zib", "I'm so sorry. We can practice. I'm free until I'm eighty.")
			if G.choices.has("curtain"): await say("Zib", ["You asked if I got out much. I've been THINKING about it.", "You like the bit between the stations. I've had it on ever since.", "You asked what it's like. I went home and wrote you a list."][int(G.choices.curtain)])
			await say("Norb", "...\"A normal human person who lives above ground.\" Behind the curtain. That was you.")
			await say("Zib", "I've still got my half of the chip. It was the best lunch I ever had.")
			if await g.ask(["(Get out my half.)", "\"I ate mine.\""]) == 1:
				await say("Zib", "...Oh.")
				await say("Norb", "I didn't. I don't know why I said that. It's right here.")
			else: await say("Norb", "...I've got mine. It's in with the lint.")
			Sound.play("item")
			score("cozy")
			await say("Zib", "They fit.")
			await say("Norb", "Of course they fit, Zib. It's ONE CHIP.")
			await say("Zib", "I should tell you something. I was meant to do eye contact as well. I got scared. I sent a cone.")
			await say("Norb", "In a shirt?")
			await say("Zib", "It was my good shirt. They gave the cone a sticker.")
			await say("Zib", "Wait. You got the pickle, and I got the pickle. So who ORGANIZED the pickle?")
			await say("Norb", "B.P. My mother. She's upstairs. In your kitchen.")
			await say("Zib", "...With MY mother.")
			g.hush()
			g.loose()
			done("zib")},

	{"id": "moms", "place": "home", "back": "parlor", "goal": "Confront the mothers", "sub": "Upstairs. In the kitchen. With the tea.", "at": func() -> String: return "home:@Mom, bowling", "need": ["truth"],
		"cast": func() -> void:
			if G.place == "home":
				g.place.person("Glorna", 65.9, 12.6, 150)
				g.place.person("Mom, bowling", 67.6, 12.6, 200),
		"on": {"@Mom, bowling": func() -> void: await _truth(), "@Glorna": func() -> void: await _truth()}},

	{"id": "alarm", "place": "home", "spot": "tea", "hour": 12.0, "need": ["alarmed"], "title": ["MEANWHILE, UPSTAIRS FROM EVERYONE", "The Audit"], "gives": ["form"],
		"cast": func() -> void:
			g.place.person("Glorna", 67.3, 10.75, 0, "sit") # round the table, like people do
			g.place.person("Mom, bowling", 65.7, 11.6, 90, "sit")
			g.place.person("Zib", 66.2, 10.75, 0, "sit")
			for i in 4:
				if G.place == "home" and not g.place.things.has("teachair%d" % i):
					g.place.put("chair", [67.3, 65.7, 66.2, 67.0][i], [10.7, 11.6, 10.7, 12.6][i], [0, 90, 0, 180][i], {}, {"id": "teachair%d" % i, "free": true, "name": "", "look": "Four chairs. I've only ever needed the one."}),
		"run": func() -> void:
			g.lock()
			g.norb.position = Vector3(67.0, 0, 12.55)
			g.norb.turn(PI, true)
			g.norb.pose = "sit"
			g.ui.fade(0.0, 0.6)
			g.cam(Vector3(67.2, 0, 12.4), 7.5)
			await g.wait(0.6)
			score("mom")
			await say("Mom, bowling", "So you see, honey, it was only ever a playdate.")
			await say("Glorna", "More tuna, Zib? Norbert's had three.")
			await say("Zib", "Is he winning?")
			await say("Norb", "(There's four chairs at this table. Somebody had already put OUT four.)")
			if int(G.choices.get("kin", -1)) == 2: await say("Norb", "(I told that form there was nobody to call. ...She did leave it in pencil.)")
			Sound.play("alert")
			g.stage.shake = 0.6
			await say("Loudspeaker", "ATTENTION, MILD STREET. THIS IS THE OFFICE OF PLANETARY AUDIT. PLEASE HAVE YOUR CABINETS READY.")
			await say("Glorna", "The CASSEROLES! Barb, we never declared the casseroles!")
			await say("Mom, bowling", "Any of them?")
			await say("Glorna", "Since NINETEEN EIGHTY NINE. Boys, hide the tuna!")
			var a := g.place.person("The Auditor", 68.4, 15.6, 200)
			a.set_meta("always", true)
			await g.walk(a, Vector3(70.1, 0, 12.1), 1.6, 270) # where he can be seen, and everybody else can too
			score("audit")
			await say("The Auditor", "Good afternoon. I have wiped my feet. Please do not get up. I will only be looking at everything.")
			g.hush()
			g.loose()
			var s := await g.play(FirstGames.play("cupboards"))
			g.lock()
			await say("The Auditor", "Hm. A perfectly ordinary kitchen. I see I have been sent to the wrong house." if s > 0.7 else "I have been told that is a hat, and I have been told that is a drum. I will write down \"hat\".")
			await say("Glorna", "Oh, what a shame. Watch the step.")
			g.face(g.place.folk["Mom, bowling"], a)
			await say("Mom, bowling", "You look worn out, hon. Have you eaten?")
			await say("Norb", "Mother. NO.")
			await say("The Auditor", "...I do not eat on duty. I have been on duty for eleven thousand years.")
			await say("Mom, bowling", "Then you'll want a corner piece.")
			Sound.play("item")
			g.hush()
			await g.wait(0.9)
			await say("The Auditor", "It is warm. ...What is it called?")
			await say("Mom, bowling", "Tuna casserole, sweetheart.")
			await say("The Auditor", "...I was very much hoping you would say something else.")
			await say("The Auditor", "Undeclared casseroles. Unlicensed friendship. And a HUMAN, out of its box.")
			await say("Glorna", "It's a PLAYDATE, Mister Auditor!")
			await say("The Auditor", "I checked your planet's file, Mrs. Plunkett. \"Earth. Purpose: unclear. Renewal: OVERDUE SINCE 1989.\"")
			await say("The Auditor", "The town will be collected at dawn. The rest, when we find a bigger bag. Bring the mothers.")
			match await g.ask(["\"There must be a FORM!\"", "\"You can't put a town in a BAG!\"", "\"Take ME instead! ...Is there lunch?\""]):
				1:
					await say("The Auditor", "It is a very good bag.")
					await say("Norb", "...There must be a form.")
				2:
					await say("The Auditor", "You are already in it. Lunch is at noon.")
					await say("Norb", "...There must be a form.")
			await say("The Auditor", "...There is a form. 88-B. \"Proof That A Place Is Worth Keeping.\" Signed by five residents who can STAND the applicant.")
			await say("Norb", "88-B. The DUSTY one. The rack was full.")
			await say("The Auditor", "We had four million printed. We've got four million left.")
			g.face(g.place.folk["Mom, bowling"], g.norb)
			g.face(g.norb, g.place.folk["Mom, bowling"])
			score("mom")
			await say("Mom, bowling", "Hold on to this lid for me, Norbert. I'll want it back.")
			await say("Norb", "Mother, they're ARRESTING you.")
			var lid := await g.ask(["\"I'm coming WITH you.\"", "\"What do I DO?\"", "(Take the lid.)"])
			G.choices["lid"] = lid
			await say("Mom, bowling", ["No, sweetheart. Somebody's got to be home when we get back.", "You go and ask people, sweetheart. Nicely. You've always been good at finding things out.", "Both hands, sweetheart. It's the good one."][lid])
			await say("Mom, bowling", "I know, hon. He's hardly touched his corner. There's a plate in the oven, when you get home.")
			g.hush()
			await g.ui.fade(1.0, 0.5)
			for n: String in ["The Auditor", "Mom, bowling", "Glorna"]: g.place.drop(n)
			await g.ui.fade(0.0, 0.5)
			score("")
			await say("Zib", "They took our moms.")
			await say("Norb", "Five people who can stand me. ...We're doomed.")
			await say("Zib", "I can stand you.")
			await say("Norb", "...Four people. Fire up the pad, Zib. I'm going home. There's a plate in the oven.")
			await say("Zib", "They've locked all the pads.")
			await say("Norb", "Then how do I get there?")
			await say("Zib", "...We could take Mother's car.")
			g.hush()
			g.norb.pose = "stand"
			for i in 4: g.place.remove("teachair%d" % i)
			g.give("form", true)
			g.cam_back()
			g.loose()
			done("alarmed")},
	] + Moon.new(self).steps()


func _truth() -> void:
	g.lock()
	var m: Person = g.place.folk["Mom, bowling"]
	g.cam(Vector3(68.6, 0, 12.8), 7.5)
	await g.walk(g.norb, Vector3(69.5, 0, 12.4), 2.6, 280) # right in, where everybody can be seen
	g.face(g.norb, m)
	g.face(m, g.norb)
	var z := g.place.person("Zib", 69.0, 14.6, 230)
	g.walk(z, Vector3(70.7, 0, 11.4), 2.4, 280)
	score("")
	await say("Norb", "MOTHER.")
	await say("Mom, bowling", "Norbert! You found the... is that Zib? Did you two meet? Glorna, they MET!")
	await say("Norb", "You had me abducted. By aliens. THREE TIMES!")
	await say("Mom, bowling", "Oh, honey. You wouldn't come to bowling.")
	await say("Zib", "Mother?! You knew humans were real?")
	await say("Glorna", "I told you to go outside, Zib. I told you there were nice people. You said \"prove it\".")
	score("mom")
	await say("Mom, bowling", "I met Glorna in 1989. They took me by mistake. They wanted the car.")
	await say("Mom, bowling", "We got to talking. Two moms, two little boys, both of them scared of birthday parties. We've had coffee every Thursday since.")
	await say("Mom, bowling", ["Glorna can't get it out here, hon. She's tried. They sent her a boot.", "Only to look at. They'd never seen a glove box. They kept opening it and saying \"oh\".", "You, mostly. And Zib. And whether it's too late to get into pottery."][await g.ask(["\"THAT'S where the tuna goes?\"", "\"They wanted our car?\"", "\"What do you even TALK about?\""])])
	await say("Mom, bowling", "And you both just stayed down there. Looking so hard for somebody. And never once upstairs.")
	var i := await g.ask(["\"The experiments were a playdate?\"", "\"You could have just TOLD me.\"", "(Say nothing. Look at the tea.)"])
	await say("Mom, bowling", ["Eye contact, small talk, trust, sharing. Plorb used to run a preschool.", "I did, hon. Every day. \"There's somebody nice I'd like you to meet.\" You said you were moderating.", "...There's a napkin in my purse, sweetheart. There's always a napkin."][i])
	if G.looked.get("soap", false):
		await say("Norb", "...The man on Dr. Lance. With the nine operations. It was his mother.")
		await say("Mom, bowling", "I said it'd spoil it for you, hon.")
	if G.looked.has("rack"):
		await say("Norb", "And one of the guards leaves the way out switched on. So somebody's home by breakfast.")
		await say("Mom, bowling", "Well, I wasn't going to have you miss breakfast, Norbert.")
	if int(G.choices.get("chin", -1)) == 2: # he said he'd ask
		await say("Norb", "And there's a class at the museum that wants to know if you'll come to their school.")
		await say("Mom, bowling", "Well, of course I will. What do they like to eat?")
	await say("Norb", "And the pants?")
	await say("Mom, bowling", "Well, I thought, if you each had the other one's, somebody would have to give them back.")
	await say("Zib", "I was never going to give them back, Mrs. Plunkett. I had them on display.")
	await say("Mom, bowling", "No. I hadn't thought of that.")
	await say("Norb", "The gnomes? The cows?")
	await say("Glorna", "The boys on the ship like to tidy up before they visit. They're so nervous. They want you to like them.")
	await say("Glorna", ["So they'd have something nice to look at. They worried about them all night.", "That's what I SAID! I said, he'll be down there with a duster. ...Don't make that face, Zib.", "They've got your picture up, honey. It's a little blurry. You were running."][await g.ask(["\"They turned the gnomes to face the sky.\"", "\"I'd have tidied up, too.\"", "\"They want ME to like THEM?\""])])
	if G.looked.get("half", false):
		await say("Norb", "And who was the back half of the cow?")
		await say("Glorna", "Three Christmases, dear. I never missed a cue. I couldn't see one, but I never missed it.")
	if G.did("tailed"):
		await say("Norb", "I FOLLOWED you. All the way to the lanes. You never saw a thing.")
		await say("Mom, bowling", "I walked so slow, sweetheart. I stopped at every corner. I thought you'd gotten lost.")
	var hon := int(G.choices.get("hon", -1)) # what he did about the cookie on the gatepost
	if hon >= 0:
		await say("Norb", ["You left a cookie out for somebody called hon. I've got it in a bag. It's evidence.", "You left a cookie out for somebody called hon. ...I ate it. I ate the man's cookie.", "You left a cookie out for somebody called hon. I didn't touch it. He'd been walking all night."][hon])
		await say("Mom, bowling", ["You didn't even eat it? Oh, hon.", "Well, that's what it was for, hon.", "That was very kind of you, hon."][hon])
		await say("Norb", "...")
		await say("Norb", "It was me.")
	var why := int(G.choices.get("through", -1)) # what he said he was stepping on it for
	if why >= 0:
		await say("Norb", ["I came here for the TRUTH, Mother. Across four light years.", "I came here to RESCUE you. I've got the shoes on.", "...Is that the tuna one?"][why])
		await say("Mom, bowling", ["Well, that's all of it, hon. Do you want a corner piece with it?", "I can see that, sweetheart. They're a pair and everything.", "It is, hon. I made two. I had a feeling."][why])
	await say("Norb", "Eleven years, I've been telling everybody the aliens were out there.")
	await say("Mom, bowling", "And you were right, Norbert. You were right the whole time.")
	g.hush()
	await g.wait(1.2)
	await say("Norb", "...Say it again.")
	g.hush()
	await g.ui.fade(1.0, 0.6)
	g.cam_back()
	g.loose()
	done("truth")


# ================================================================ SIX

const SIGNERS := {"@Sheriff Buckley": "sig_dale", "@Mrs. Hendershot": "sig_ida", "@Wanda": "sig_wanda", "@Kiran": "sig_kiran", "@Brad": "sig_brad"}


func _signed() -> int:
	var n := 0
	for k: String in SIGNERS:
		if G.did(SIGNERS[k]): n += 1
	return n


## What comes over the loudspeaker as each one signs. The town's a little lighter every time.
const REPOSSESSED := ["THANK YOU FOR HOLDING. YOU ARE NOW BEING HELD.", "IF YOU ARE FLOATING, PLEASE FLOAT TO THE LEFT.", "LAST CALL FOR PUDDING FALLS. PLEASE HAVE YOUR GRAVITY READY.", "THE DUCK POND HAS BEEN LOADED. WE ARE STILL LOOKING FOR THE DUCKS."]


func _sign(id: String) -> void:
	done(SIGNERS[id])
	Sound.play("item")
	g.ui.toast("Signature %d of 5" % _signed(), "", UI.AMBER)
	if _signed() >= 5: return
	now["sub"] = "%d of 5 so far." % _signed()
	g.ui.goal(now.goal, now.sub)
	g.lock()
	g.stage.shake = 0.3
	Sound.play("whoosh", -6.0)
	await g.wait(0.4)
	await say("Loudspeaker", REPOSSESSED[_signed() - 1])
	if not G.looked.has("practical") and G.did("sig_brad") and G.did("sig_wanda") and G.did("sig_ida"):
		G.looked["practical"] = 1
		await say("Norb", "Hold on. Look somebody in the eye. Fall, and get caught. Half of a snack.")
		await say("Norb", "I've DONE these. With a rubber duck watching.")
		await say("Norb", "There was a practical. They could have told me there was going to be a practical!")
	g.hush()
	g.loose()


## What's come loose from the square: another two of them for every name on the form.
const LOOSE := [["gnome", 92.0, 33.0], ["bench", 95.4, 39.8], ["bin", 90.4, 35.4], ["gnome", 98.8, 38.6], ["mailbox", 91.4, 38.6], ["gnome", 88.6, 33.6], ["bin", 93.4, 39.4], ["bench", 87.8, 37.8], ["gnome", 97.0, 40.4], ["mailbox", 89.8, 40.6]]
var _loose_ones: Array = []
var _up := 0.0


func _adrift(dt: float) -> void:
	_up += dt
	for i in _loose_ones.size():
		var n: Variant = _loose_ones[i]
		if not is_instance_valid(n): continue
		n.visible = i < (_signed() + 1) * 2
		if not n.visible: continue
		var high := 1.7 + i % 4 * 0.6 + sin(_up * 0.8 + i * 1.7) * 0.25
		n.position.y = move_toward(n.position.y, high, dt * 0.7)
		n.rotation = Vector3(sin(_up * 0.5 + i) * 0.3, n.rotation.y + dt * 0.3, cos(_up * 0.4 + i) * 0.3)
	if not G.did("sig_wanda") and g.place.folk.has("Wanda"): _wanda_drifts(dt)
	_keep_on(dt)


# ---- Wanda has gone up, and somebody's got to be underneath

const WANDA := Vector3(98.8, 0, 33.0)
var _falling := false
var _missed := 0


func _wanda_drifts(dt: float) -> void:
	var w: Person = g.place.folk["Wanda"]
	if _falling or w.pose != "float": return
	if not G.looked.has("wanda_up"): # she's only just off the ground till he's spoken to her
		w.position.y = 0.5 + sin(_up * 1.2) * 0.12
		return
	var slow := 0.55 / (1.0 + _missed * 0.35)
	_drift += dt * slow
	w.position.x = WANDA.x - 2.0 + cos(_drift) * 2.0
	w.position.z = WANDA.z + sin(_drift * 2.0) * 1.3
	w.position.y = move_toward(w.position.y, 2.5, dt * 1.2)
	if _shade and is_instance_valid(_shade): _shade.position = Vector3(w.position.x, 0.03, w.position.z)

var _drift := 0.0
var _shade: MeshInstance3D = null


## Where she'd come down.
func _wanda_shade() -> void:
	if _shade and is_instance_valid(_shade): return
	var m := CylinderMesh.new()
	m.top_radius = 0.75
	m.bottom_radius = 0.75
	m.height = 0.02
	_shade = MeshInstance3D.new()
	_shade.mesh = m
	var c := StandardMaterial3D.new()
	c.albedo_color = Color(1.0, 0.8, 0.35, 0.5)
	c.render_priority = 110 # after the outlines
	c.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	c.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_shade.material_override = c
	g.place.add_child(_shade)


func _wanda_falls() -> void:
	var w: Person = g.place.folk["Wanda"]
	var off := Vector2(w.position.x - g.norb.position.x, w.position.z - g.norb.position.z).length()
	if off > 0.8 + _missed * 0.25 and not g.robot:
		_missed += 1
		Sound.play("tick")
		g.bark(["LEFT, sugar. No. Your other left.", "I'm not letting go till you're under me, hon. I've seen you carry a tray.", "Get on the yellow, sugar. I'm coming down on the yellow."][(_missed - 1) % 3], w)
		return
	_falling = true
	g.lock()
	g.norb.position = Vector3(w.position.x, 0, w.position.z + 0.45)
	g.face(g.norb, w)
	g.norb.pose = "hold"
	await say("Wanda", "I'm shutting my eyes, Norbert. If I hit this sidewalk, I'm haunting your booth.")
	g.hush()
	Sound.play("whoosh")
	var tw := create_tween()
	tw.tween_property(w, "position:y", 0.0, 0.5).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	await tw.finished
	if _shade and is_instance_valid(_shade): _shade.queue_free()
	_shade = null
	Sound.play("thud")
	g.stage.shake = 0.35
	w.pose = "stand"
	w.position.z -= 0.35
	g.face(w, g.norb)
	await g.wait(0.5)
	g.norb.pose = "stand"
	await say("Wanda", "...Well, I'll be. You CAUGHT me." if _missed < 3 else "...Well. You caught most of me. I'd have tipped you for less.")
	await say("Norb", "I'm usually the one falling. It's much worse from this end.")
	await say("Wanda", "You want me to say if I can stand you? Sugar, you've had a sign on that booth for six years. \"RESERVED FOR NORB.\"")
	await say("Wanda", "You think I couldn't have taken it down?")
	await say("Norb", "I thought it was laminated too well.")
	await say("Wanda", "I laminated it, hon.")
	await say("Wanda", ["Hold still, sugar. That's a W, it isn't a snake.", "I've read you for six years, hon. Give me the pen.", "Your mail's been coming here since March, sugar. I thought you knew."][await g.ask(["\"You can lean on my back.\"", "\"Do you want to read it first?\"", "\"Can I put the booth down as my address?\""])])
	await _reason("Wanda")
	g.hush()
	g.loose()
	_falling = false
	g.walk(w, WANDA, 1.6) # or she's stood on top of whoever he goes to next
	_sign("@Wanda")


# ---- keeping at it: somebody who has to be talked to for as long as the lines last

var _hold := {} # who, the lines, how many he's said, how long he's been quiet, what if he stops, and what comes after


func _keep_at(who: String, lines: Array, then: Callable, stopped := "") -> void:
	_hold = {"who": who, "lines": lines, "n": 1, "quiet": 0.0, "then": then, "stopped": stopped}
	Explain._rest = [lines[0]]
	Explain._wait = 0.0
	now["hold"] = "@" + who


func _keep_on(dt: float) -> void:
	if _hold.is_empty() or not g.place.folk.has(_hold.who): return
	var p: Person = g.place.folk[_hold.who]
	if p.position.distance_to(g.norb.position) <= 3.8: Explain.kept()
	elif not Explain._rest.is_empty(): # too far off to hear it. It'll keep
		Explain._rest = []
		_hold.n -= 1
	if g.norb.pose != "lecture" or p.position.distance_to(g.norb.position) > 3.8:
		_hold.quiet += dt
		if _hold.quiet > 6.0 and _hold.stopped != "":
			g.bark(_hold.stopped, p)
			_hold.quiet = -4.0
		return
	_hold.quiet = 0.0
	g.speaking = minf(g.speaking, 0.5) # it takes as long as it takes
	if not Explain._rest.is_empty(): return
	if _hold.n < _hold.lines.size():
		Explain._rest = [_hold.lines[_hold.n]]
		_hold.n += 1
	elif Explain._wait <= 0.3:
		var then: Callable = _hold.then
		_hold = {}
		now.erase("hold")
		then.call()


## Everybody has to fill in the box under their name. He isn't allowed to look.
func _reason(who: String) -> void:
	Sound.play("paper")
	if _signed() == 0:
		await say("Norb", "There's a box under it. \"REASON.\" You've got to fill in the box.")
		await say(who, "What do I put?")
		await say("Norb", "I don't know. I'm not allowed to look. It says so in the OTHER box.")
	elif _signed() == 2: await say("Norb", "That's a lot of writing. ...I've had complaints that long.")
	elif _signed() == 4: await say("Norb", "They've all filled in the box. Every one. It can't be good.")


func _kiran_signs() -> void:
	g.lock()
	await say("Kiran", "...Lentils. Okay. ...Okay. I can feel my hands.")
	await say("Kiran", "You come in every day. You touch everything. You buy nothing. You explain my own store to me.")
	await say("Norb", "So that's a no.")
	await say("Kiran", "Last winter my dad was sick, and you explained capacitors to me for four hours.")
	await say("Kiran", "It was the only four hours that month I didn't think about it. Give me the form.")
	await say("Kiran", ["He's good. He's really good. He asks how the capacitor guy is.", "...How long is it? ...Okay. But only while I'm signing.", "Don't. I'll spell it wrong."][await g.ask(["\"How is he? Your dad?\"", "\"Do you want to know how INK works?\"", "\"Thank you.\""])])
	await _reason("Kiran")
	g.hush()
	g.loose()
	_sign("@Kiran")


func _six() -> Array:
	return [
	{"id": "signs", "no_cases": true, "place": "pudding", "spot": "square", "turn": 0.0, "hour": 5.2, "title": ["PUDDING FALLS. ONE HOUR UNTIL DAWN.", "Five People Who Can Stand You"], "goal": "Get five signatures", "sub": "Everyone's in the square, looking up.", "mom_away": true, "tick": func(dt: float) -> void: _adrift(dt),
		"need": ["sig_dale", "sig_ida", "sig_wanda", "sig_kiran", "sig_brad"], "wears": {"shoes": ""},
		"at": func() -> String:
			if G.looked.has("wanda_up") and not G.did("sig_wanda"): return "@Wanda"
			if now.has("hold"): return now.hold
			for k: String in SIGNERS:
				if not G.did(SIGNERS[k]): return k
			return "",
		"cast": func() -> void:
			G.looked.erase("wanda_up")
			_hold = {}
			_falling = false
			_missed = 0
			_loose_ones = []
			for q: Array in LOOSE: _loose_ones.append(g.place.put(q[0], q[1], q[2], 0, {}, {"free": true, "y": 1.0}))
			for q: Array in [["Sheriff Buckley", 94.2, 34.0, 60, "stand"], ["Mrs. Hendershot", 98.8, 34.6, 300, "arms"], ["Wanda", WANDA.x, WANDA.z, 270, "stand" if G.did("sig_wanda") else "float"], ["Kiran", 94.0, 30.6, 90, "arms"], ["Brad", 97.6, 27.9, 0, "cower"], ["Gus", 92.8, 36.6, 100, "cheer"], ["Ms. Quill", 101.8, 34.4, 280, "stand"], ["Dot", 95.2, 36.6, 20, "stand"]]:
				g.place.person(q[0], q[1], q[2], q[3], q[4])
			g._hover(Vector3(96.0, 10.0, 26.0)),
		"run": func() -> void:
			G.looks["shoes"] = ""
			g.dress("shoes", "")
			g.lock()
			g.ui.fade(0.0, 1.2)
			g.cam(Vector3(96, 5, 28), 23.0) # what they're all looking at, and then them
			await g.wait(1.2)
			await say("Loudspeaker", "GOOD MORNING, PUDDING FALLS. YOU ARE BEING REPOSSESSED. PLEASE REMAIN PORTABLE.")
			g.cam(Vector3(96, 0, 31), 17.0)
			await say("Sheriff Buckley", "Nobody panic. That's just a real big... gas... with windows.")
			await say("Norb", "People of Pudding Falls! It's me! TruthHound!")
			await say("Wanda", "Who?")
			await say("Norb", "...Norbert. Barb's boy.")
			await say("Norb", "I need five signatures, or they take the town. From people who can... who can stand me.")
			await say("Norb", "I've got one already, but it has to be residents. He's only ever seen the town from underneath.")
			await say("Wanda", "Then make it quick, sugar. My feet have come off the ground.")
			g.cam_back(12.0)
			g.hush()
			g.loose(),
		"on": {
			"@Sheriff Buckley": func() -> void:
				if G.did("sig_dale"):
					await g.talk([["Sheriff Buckley", "I signed it, son. Go on. ...Gas."]])
					return
				g.lock()
				await say("Sheriff Buckley", "Nobody's to look up. That's an official... that's a request.")
				await say("Norb", "...He's gone stiff. I know this one. It's SMALL TALK. So, Sheriff. How about that weather?")
				await say("Sheriff Buckley", "Overcast. ...With windows.")
				await say("Sheriff Buckley", ["Not before breakfast, I'd say. Not with the legs down.", "I'd thought that. I said to Dot, that's LOW, for a cloud.", "Weather hums. ...Some weather hums. ...Not in B flat."][await g.ask(["\"Any chance of it clearing up?\"", "\"It's low, for the time of year.\"", "\"It's humming, Dale.\""])])
				await say("Norb", "And how's work?")
				await say("Sheriff Buckley", "Quiet. There's one fella who writes in. Two hundred and twelve reports. I read every one with my lunch.")
				await say("Norb", "You wrote \"swamp gas\" on all of them.")
				await say("Sheriff Buckley", "Well, I had to put SOMETHING, son. I didn't want them to stop.")
				if G.did("cf_shown"): await say("Sheriff Buckley", ["You put on a slide show. You said we were in denial. I've thought about that, son. In several chairs.", "You put on a slide show. You asked if anybody believed it. I should've put my hand up.", "You put on a slide show, and you said thank you after. I went home and told my dog."][int(G.choices.get("press", 0))])
				await say("Sheriff Buckley", "I've started one of my own. Number two hundred and thirteen. I'm stuck on \"What did you see.\"")
				await say("Sheriff Buckley", ["\"A saucer.\" ...Well, there. It looks smaller, written down.", "\"Big. Lights. Scared.\" ...Huh. That's all there was room for. It's right, though.", "No, son. I've put gas two hundred and twelve times. I'm all out of gas."][await g.ask(["\"Put: a saucer.\"", "\"Put whatever YOU saw.\"", "\"Put gas, Dale. If it helps.\""])])
				await say("Sheriff Buckley", "There. That's mine signed. Now let's see yours.")
				await say("Sheriff Buckley", ["That's a heavy pen, son. That's a pen with something to say.", "It smells like grapes. ...I'm going to need this back after.", "The bank's been looking for this. I've got a report on it. It's from you."][await g.ask(["(The good pen. It's for testimony.)", "(The glitter pen. It's all that's left.)", "(The pen from the bank. It's still got the chain on.)"])])
				await _reason("Sheriff Buckley")
				g.hush()
				g.loose()
				_sign("@Sheriff Buckley"),
			"@Mrs. Hendershot": func() -> void:
				if G.did("sig_ida"):
					await g.talk([["Mrs. Hendershot", "5:19 AM. Norbert dawdles."]])
					return
				g.lock()
				await say("Mrs. Hendershot", "Thirty one years I've watched that house. Every night, one light on. Yours.")
				await say("Mrs. Hendershot", "I don't sleep so well since Harold. It's nice, knowing somebody else is up.")
				await say("Norb", "...I didn't know that, Mrs. Hendershot.")
				if G.did("bp_ida"): await say("Mrs. Hendershot", ["You asked me where all those casseroles went. Up there, was it? Well. I hope they send the dishes back.", "You asked me why nobody told you. I'm telling you now, dear. She looked back at your window every single time.", "You asked me if she ever looks back. She's looking down now, dear. I'd wave."][int(G.choices.get("bp_ida", 0))])
				await say("Mrs. Hendershot", "Well, you only ever came over to ask me things. I had cookies. I've got one left. It's oatmeal. You'd better break it, dear, my hands are shaking.")
				g.hush()
				g.loose()
				var s := await g.play(CoverGames.play("cookie"))
				g.lock()
				await say("Mrs. Hendershot", "Right down the middle. Somebody's been showing you how." if s > 0.6 else "You've given me the big half, dear. I saw. I see everything, it's a gift.")
				await say("Norb", "It's a good cookie, Mrs. Hendershot.")
				await say("Mrs. Hendershot", "It's from March. Where do I sign?")
				await say("Mrs. Hendershot", ["I'll go a little above it, dear. Lines are for people who don't think ahead.", "...Nobody's ever let me put the time. Oh, there's even a box for it.", "Come by on Sunday, dear. I'll leave the porch light on. You'll know the way, it's the one with the binoculars."][await g.ask(["\"On the line, please.\"", "\"Next to the time. You'll want to put the time.\"", "\"Are there any cookies left?\""])])
				await _reason("Mrs. Hendershot")
				g.hush()
				g.loose()
				_sign("@Mrs. Hendershot"),
			"@Wanda": func() -> void:
				if G.did("sig_wanda"):
					await g.talk([["Wanda", "Go get your mama, hon."]])
					return
				if G.looked.has("wanda_up"):
					if not _falling: await _wanda_falls()
					return
				g.lock()
				await say("Wanda", "Norbert. I'm not one to make a fuss. But I'm going up.")
				await say("Wanda", "I've got a hold of nothing, sugar. If I let go of nothing, I'm going to need somebody underneath.")
				await say("Norb", "A trust fall. Okay. Okay! I know how these go! You close your eyes, and I'm PLORB!")
				await say("Wanda", "You're WHO?")
				G.looked["wanda_up"] = 1
				_wanda_shade()
				now["sub"] = "Stand right under her, on the yellow, and tell her when."
				g.ui.goal("Catch Wanda", now.sub)
				g.hush()
				g.loose(),
			"@Kiran": func() -> void:
				if G.did("sig_kiran"):
					await g.talk([["Kiran", "I signed. Don't make it weird."]])
					return
				if now.has("hold"):
					await g.talk([["Kiran", "No, don't ASK me things. Just talk. Like at the store. Like I'm not even there."]])
					return
				g.lock()
				await say("Kiran", "I can't sign it. Look at my hands. I can't hold a pen.")
				await say("Kiran", "Say something boring. Please. You're the most boring person I know, and I need it RIGHT NOW.")
				await say("Norb", "...I've been getting ready for this my whole life.")
				now["sub"] = "Stand by Kiran and hold {lecture}. Capacitors. All of it. Don't stop."
				g.ui.goal("Bore Kiran", now.sub)
				_keep_at("Kiran", ["A capacitor is two plates that never touch. It's the saddest part in the radio.", "You fill it up slowly. It holds on to it. Then it lets go all at once. They named a car after it. They shouldn't have.", "The little ones look like lentils. Don't make a soup. I'm not saying why I know."], _kiran_signs, "Don't stop. I can hear the humming when you stop.")
				g.hush()
				g.loose(),
			"@Brad": func() -> void:
				if G.did("sig_brad"):
					await g.talk([["Brad", "Hologram. Hologram. Tell me when it's over."]])
					return
				g.lock()
				g.place.folk["Brad"].pose = "stand"
				await say("Brad", "It's a balloon. It's a balloon. It's a balloon.")
				await say("Norb", "Brad. Don't look at that. Look at me. In the eyes. Eleven seconds. I've had training.")
				g.hush()
				g.loose()
				await g.play(Mini.Eyes.new({"title": "MAKE EYE CONTACT WITH BRAD", "fast": 1.5, "who": "Brad", "pulls": ["the saucer", "the big saucer", "a floating gnome", "the saucer again", "his sunglasses", "Gus, cheering", "your own shoes", "the saucer, humming"], "thoughts": ["His eyes are brown. He's never said.", "Don't look up. If I look up, he looks up.", "He's blinking in time with it.", "Four more seconds. No duck this time.", "He's just a guy. He's just a guy with a ring light."]}))
				g.lock()
				await say("Brad", "...It's real. It's all real. I've got forty thousand subscribers, man. What do I tell them?")
				await say("Norb", "Tell them you got new information. That's what truth IS, Brad.")
				await say("Brad", "That's... actually really good. You nap-talked me into a coma, and I'm signing your thing.")
				await say("Brad", ["Line. Line's good. I like the line. The line's not glowing.", "It IS Brad. Did you think it was a stage name? ...Do you think it should be?", "For real? ...No. No, this one's just from me."][await g.ask(["\"Don't look up. Look at the line.\"", "\"Use your real name.\"", "\"You can put the channel on it, if you like.\""])])
				await _reason("Brad")
				g.hush()
				g.place.folk["Brad"].pose = "cower"
				g.loose()
				_sign("@Brad")},
		"after": func() -> void:
			g.lock()
			await say("Gus", "I'd have signed, Norb. Five stars.")
			await say("Norb", "Five signatures. One's a drawing of a horse. Thank you, Dale.")
			await say("Norb", "BEAM ME UP, YOU BUREAUCRATS! I HAVE A FORM!")
			g.hush()
			g.loose()
			await g.taken()
			g._hover(Vector3.INF)},

	{"id": "audit", "place": "audit", "spot": "door", "turn": 180.0, "hour": 12.0, "title": ["OFFICE OF PLANETARY AUDIT", "Well, Actually"], "goal": "Take the podium", "at": "podium", "need": ["argued"], "verbs": {"podium": "Take the podium"},
		"cast": func() -> void: _court(),
		"run": func() -> void:
			g.lock()
			g.cam(Vector3(16, 0, 11), 17.0)
			g.ui.fade(0.0, 1.0)
			await g.wait(1.2)
			await say("The Auditor", "Case nine billion and one. Earth, versus not Earth. Under \"Purpose\", it says \"unclear\". Who speaks for the planet?")
			await say("Norb", "Me. I guess. Is there a water?")
			g.hush()
			g.cam_back()
			g.loose(),
		"on": {"podium": func() -> void: await _debate()}},

	{"id": "finish", "place": "audit", "back": "podium", "goal": "Explain things to the Auditor", "at": "@The Auditor", "need": ["snored"], "cast": func() -> void: _court(),
		"tick": func(dt: float) -> void: _keep_on(dt),
		"run": func() -> void:
			G.flags["final"] = true
			_lull(0),
		"on": {"@The Auditor": func() -> void:
			if _hold.is_empty(): return
			await g.talk([["The Auditor", ["You have nothing left to say.", "I am listening. I am ALWAYS listening. It's in the job title.", "Go on. There was a lamp."][_lulled]], ["Norb", ["Oh, you sweet, innocent creature.", "Then get comfortable.", "I'm getting to the lamp."][_lulled]]])}},

	{"id": "verdict", "place": "audit", "back": "podium", "need": ["home"], "clues": [], "takes": ["form"],
		"cast": func() -> void:
			_court()
			g.place.folk["The Auditor"].pose = "asleep",
		"run": func() -> void:
			g.lock()
			g.cam(Vector3(16, 0, 10), 12.0)
			await say("Plorb", "He's asleep. The Auditor's asleep. He hasn't slept since the paperwork began.")
			await say("Glorna", "The rules say, if the Auditor closes his eyes, the file is closed!")
			await say("Plorb", "Earth is RENEWED! Until further NOTICE!")
			await say("Mom, bowling", "SHHH. You'll wake him.")
			for n: String in ["Mom, bowling", "Glorna", "Zib", "Plorb", "Vleem", "Vleem 2", "Little Vleem"]:
				if g.place.folk.has(n): g.place.folk[n].pose = "cheer"
			g.norb.pose = "cheer"
			g.hush()
			await g.wait(1.6)
			await say("Little Vleem", "...woo.")
			for n: String in ["Mom, bowling", "Glorna", "Zib", "Plorb"]:
				if g.place.folk.has(n): g.place.folk[n].pose = "stand"
			for n: String in ["Vleem", "Vleem 2", "Little Vleem"]:
				if g.place.folk.has(n): g.place.folk[n].pose = "sit"
			g.norb.pose = "stand"
			await say("Plorb", "I still have to stamp it. It's a very loud stamp.")
			g.hush()
			await g.wait(0.7)
			Sound.play("slam")
			g.stage.shake = 0.6
			await g.wait(0.9)
			await say("The Auditor", "...mm. Carry the one...")
			g.hush()
			await g.wait(1.1)
			await say("Plorb", "There's one more space. \"Purpose.\" It's said \"unclear\" since before you had thumbs. What should I put?")
			var why := await g.ask(["\"Snacks.\"", "\"Company.\"", "\"Put: still looking into it.\""])
			G.choices["purpose"] = why
			await say("Plorb", ["\"Snacks.\" ...That's the first one that's ever made sense.", "\"Company.\" ...Like a business? ...Oh. No. OH.", "\"Still looking into it.\" ...I'll use pencil."][why])
			var mom: Person = g.place.folk["Mom, bowling"]
			mom.pose = "stand"
			g.place.folk["Zib"].pose = "stand"
			g.hush()
			await g.walk(mom, Vector3(14.9, 0, 8.3), 2.6)
			g.face(mom, g.place.folk["The Auditor"])
			await say("Mom, bowling", "Look at him. Eleven thousand years, and nobody's once put a blanket on that man.")
			await say("Mom, bowling", "Lid, hon.")
			await say("Norb", "I've had it under my arm the whole TIME, Mother. In case they opened fire.")
			await say("Mom, bowling", "And did they?")
			await say("Norb", "Not once.")
			await say("Mom, bowling", "Well, it's a good lid.")
			match int(G.choices.get("lid", -1)): # what he said when she gave it to him, back in the kitchen
				0:
					await say("Norb", "...There's nobody HOME, Mother. You said somebody had to be. I came here.")
					await say("Mom, bowling", "I saw, sweetheart. This'll do.")
				1:
					await say("Norb", "I asked people. Like you said. I did it nicely.")
					await say("Mom, bowling", "I know you did, hon. There's five of them.")
				2:
					await say("Norb", "I used both hands.")
					await say("Mom, bowling", "I noticed.")
			Sound.play("paper")
			g.place.put("tupper", 15.2, 7.4, 20, {}, {"free": true})
			await say("Mom, bowling", "There. That's a cardigan, and that's tuna. I've put \"RETURN THE LID\" on it, so he'll have to come back.")
			await say("The Auditor", "...form nine... no lid... mm.")
			g.hush()
			g.cam(g.norb.position + Vector3(0.6, 0, 1.4), 7.5)
			await g.walk(g.place.folk["Mom, bowling"], g.norb.position + Vector3(-0.9, 0, 0.9), 2.4) # where they can both be seen
			g.face(g.place.folk["Mom, bowling"], g.norb)
			g.face(g.norb, g.place.folk["Mom, bowling"])
			score("mom")
			await say("Mom, bowling", "You talked to a whole room, Norbert. With your eyes up.")
			await say("Norb", "I told him about SUNDAY, Mom. I didn't have any notes.")
			await say("Mom, bowling", "So. What now, honey? You can't stay down there forever.")
			await say("Zib", "I've been thinking about moving out. If anybody knew anybody. Who liked string.")
			var i := await g.ask(["Get a place with Zib, above Circuit Barn.", "Move back upstairs. In the daylight.", "Become Earth's ambassador. With a desk."])
			G.flags["ending"] = ["zib", "upstairs", "ambassador"][i]
			await say("Norb", ["Two bedrooms. One radio. And the string goes in the LIVING ROOM.", "I'd like my old room back, Mom. The one with the window. I want to see what comes over.", "I'll need a sash. And a parking spot next to Denise."][i])
			await say("Mom, bowling", ["I'll bring a casserole. On Thursdays. I'll knock.", "I never changed the sheets. Well, I did. I'm not an animal.", "Oh, Norbert. A desk job."][i])
			await say("Norb", "Mom? Can I come bowling on Thursday?")
			await say("Mom, bowling", "...Wear a jacket.")
			g.hush()
			await g.ui.fade(1.0, 1.4)
			g.take("form")
			g.loose()
			done("home")},

	{"id": "sunup", "no_cases": true, "place": "pudding", "spot": "square", "turn": 0.0, "hour": 7.2, "need": ["sunup"],
		"cast": func() -> void:
			for q: Array in [["Sheriff Buckley", 94.2, 34.0, 60, "stand"], ["Mrs. Hendershot", 99.0, 35.0, 280, "stand"], ["Wanda", 99.6, 32.6, 270, "arms"], ["Kiran", 94.0, 31.2, 60, "arms"], ["Brad", 97.4, 30.0, 0, "stand"], ["Gus", 92.8, 36.2, 80, "cheer"], ["Ms. Quill", 101.0, 34.0, 280, "stand"], ["Dot", 95.0, 36.8, 20, "stand"], ["Mom", 97.7, 33.3, 300, "stand"]]:
				g.place.person(q[0], q[1], q[2], q[3], q[4])
			_loose_ones = []
			for i in LOOSE.size(): _loose_ones.append(g.place.put(LOOSE[i][0], LOOSE[i][1], LOOSE[i][2], 0, {}, {"free": true, "y": 1.6 + i % 4 * 0.5}))
			g._hover(Vector3(96.0, 10.0, 26.0)),
		"run": func() -> void: await _sunup()},

	{"id": "after", "place": "basement", "spot": "room", "hour": 15.0, "title": ["A FEW THURSDAYS LATER", "The Command Center"], "goal": "", "sub": "",
		"cast": func() -> void:
			if G.place == "basement":
				var chair: bool = G.flags.get("ending", "") == "zib" # he's put one out for him
				if not WhoSpoon.away(g): g.place.person("Zib", 7.3, 4.5, 270, "sit" if chair else "stand")
				if chair and not g.place.things.has("zib_chair"):
					g.place.put("chair", 7.3, 4.5, 270, {}, {"id": "zib_chair", "free": true, "name": "Zib's chair", "look": "It's got his name on it. I laminated it."})
				g.place.unlock("storage_door")
			elif G.place == "home":
				g.place.person("Glorna", 66.4, 12.6, 0),
		"run": func() -> void:
			g.ui.fade(0.0, 1.0)
			G.flags["after_in"] = true
			await g.talk([["Zib", "So this is Earth. It's so... beige. I LOVE it."]] + _where_he_lives() + [["Norb", "Lane 13's open all week now. And The Files aren't finished. There's one door in this town that's NEVER been open."], ["Zib", "And string. We've got so much string left."]])
			g.ui.toast("The aliens are explained. The town isn't.", "Town, the farm and Vleem are all open. The last files are waiting.", UI.AMBER)
			if G.follow == "" and not Cases.next("ch7").is_empty(): G.follow = "ch7"
			if G.follow == "" and not G.did("party"):
				for c: Dictionary in Cases.LIST:
					if not Cases.next(c.id).is_empty():
						G.follow = c.id
						break},
	]


## Why he's still down here, whichever of the three he picked.
func _where_he_lives() -> Array:
	match G.flags.get("ending", ""):
		"zib": return [["Norb", "I thought we'd be at OUR place."], ["Zib", "There's no room, Norb. We put the string in."], ["Norb", "ALL of it?"], ["Zib", "It's very happy there. It's got two bedrooms."], ["Zib", "But I saved you the couch. It faces the window. You've just got to go in sideways."], ["Norb", "...I've got my own couch."], ["Norb", "I've put a chair out for you. Down here. It's got your name on it."]]
		"upstairs": return [["Zib", "But you moved back upstairs."], ["Norb", "I did. It's got a WINDOW, Zib. Things come over. I didn't shut my eyes for nine nights."], ["Zib", "So you moved back down?"], ["Norb", "I live upstairs. I eat at the table. I'm only down here to sleep."], ["Norb", "And to work. And for the hat."]]
		"ambassador": return [["Zib", "And this is the EMBASSY?"], ["Norb", "They sent the sash. They said the desk was up to me."], ["Zib", "Have you had any visitors?"], ["Norb", "One. She wanted the laundry basket."], ["Zib", "Did you give it to her?"], ["Norb", "She had to SIGN for it."]]
	return []


## What he kept, on the ground, in the daylight.
func _sunup() -> void:
	g.lock()
	g.cam(Vector3(96, 5, 28), 23.0)
	g.ui.fade(0.0, 1.4)
	await g.wait(1.4)
	await say("Loudspeaker", "PUDDING FALLS IS RETURNED WITH THANKS. PLEASE CHECK THAT YOU HAVE ALL OF YOUR BELONGINGS.")
	for n: Node3D in _loose_ones:
		var tw := create_tween()
		tw.tween_property(n, "position:y", 0.0, 0.7 + randf() * 0.5).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	g.hush()
	await g.wait(0.9)
	Sound.play("thud")
	g.stage.shake = 0.3
	await g.wait(0.6)
	await say("Loudspeaker", "WE HAVE KEPT ONE GNOME. HE ASKED.")
	g.hush()
	if g._saucer:
		Sound.play("whoosh")
		var away := create_tween()
		away.tween_property(g._saucer, "position", Vector3(84.0, 34.0, -8.0), 3.0).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	await g.wait(1.8)
	g.cam(Vector3(96.5, 0, 33.0), 15.0)
	await say("Sheriff Buckley", "Well. That cleared up.")
	await say("Brad", "I didn't film it. Any of it. I've got forty minutes of my own shoes.")
	await say("Kiran", "We open at nine. You're going to come in and touch everything, aren't you?")
	await say("Norb", "I might BUY something.")
	await say("Kiran", "Don't scare me. It's been a long night.")
	await say("Mrs. Hendershot", "7:12 AM. Norbert comes home. With his mother.")
	await say("Wanda", "Eggs are on the house, everybody. The house is back on the ground.")
	g.hush()
	for q: Array in [["Wanda", 103.0, 36.4], ["Gus", 101.6, 37.4], ["Brad", 102.4, 35.0], ["Dot", 100.4, 38.2], ["Kiran", 92.0, 38.0]]:
		if g.place.folk.has(q[0]):
			g.place.folk[q[0]].pose = "stand"
			g.walk(g.place.folk[q[0]], Vector3(q[1], 0, q[2]), 1.7)
	await g.wait(1.6)
	g.cam(Vector3(98.0, 0, 31.4), 10.5)
	g.face(g.place.folk["Mom"], g.norb)
	await say("Mom", "They're going, hon. Don't you want to look? You always look.")
	await say("Norb", "I've seen them.")
	g.hush()
	g.cam(Vector3(99.2, 0.4, 27.6), 9.5) # they go and stand under it, so there's no doubt which one he means
	if g.place.folk.has("Mom"): g.walk(g.place.folk["Mom"], Vector3(100.4, 0, 28.0), 2.2)
	await g.walk(g.norb, Vector3(98.5, 0, 27.6), 2.2)
	g.norb.face_to(Vector3(99.6, 0, 25.8))
	await g.wait(0.6)
	if g.place.folk.has("Mom"): g.place.folk["Mom"].face_to(Vector3(99.6, 0, 25.8))
	await say("Norb", "...Mom? Has that tree always been there?")
	await say("Mom", "Thirty four years, Norbert.")
	await say("Norb", "Huh. It's a good tree.")
	g.hush()
	await g.ui.fade(1.0, 1.6)
	g._hover(Vector3.INF)
	if not g.robot:
		Sound.music("title")
		for l: Array in [["AND SO", "They took him again."], ["THIS TIME", "He'd packed a snack."], ["THE BASEMENT FILES", "For everyone with one light on"], ["THANK YOU", "For playing"]]:
			await g.ui.title(l[0], l[1], 2.6)
	g.loose()
	done("sunup")


func _court() -> void:
	var p := g.place
	p.person("The Auditor", 16.0, 7.2 if G.did("argued") else 6.6, 0)
	p.person("Mom, bowling", 12.6, 11.0, 60, "hips")
	p.person("Glorna", 11.2, 11.4, 60)
	p.person("Zib", 19.4, 11.0, 300)
	p.person("Plorb", 20.6, 8.6, 300)
	p.person("Guard", 25.6, 9.0, 270)
	p.person("Vleem", 8.0, 14.85, 180, "sit")
	p.person("Vleem 2", 24.0, 14.85, 180, "sit")
	p.person("Vleem 3", 21.0, 14.85, 180, "sit")
	p.person("Little Vleem", 11.0, 14.85, 180, "sit")
	p.person("Blurna", 24.4, 17.05, 180, "sit")
	if p.folk.has("Vleem"):
		for n: String in ["Vleem", "Vleem 2", "Vleem 3", "Little Vleem", "Blurna", "The Auditor"]:
			p.folk[n].set_meta("always", true)


## Three goes at it. What he can check, he stays awake for. So it has to be something nobody ever wrote down.
var _lulled := 0


func _lull(n: int) -> void:
	_lulled = n
	now["sub"] = ["Walk up to the bench and hold {lecture}. This is what it was all for.", "Hold {lecture}. Tell him about the dishes.", "Hold {lecture}. Tell him about Sunday."][n]
	g.ui.goal(["Explain things to the Auditor", "Tell him nothing he can check", "Tell him about nothing"][n], now.sub)
	_keep_at("The Auditor", [
		["There are nine shapes of paperclip. Six of them are for show.", "The Roswell file is ninety pages long. I've read it standing up."],
		["It's after supper. You're on the couch. You can hear the water running in the kitchen.", "She's humming. It isn't a song. It's only what the dishes sound like.", "Somebody puts a plate away. You know which cabinet, by the noise."],
		["It was Sunday. There was a show on. I don't remember what it was.", "Mom said, \"That's nice.\" I said, \"Yeah.\"", "The lamp was on. It got dark, and nobody got up to do anything about it.", "And nothing happened. All evening. I'd like to do it again."]][n],
		[_he_checks, _he_yawns, _he_sleeps][n], ["You have stopped. I feel refreshed.", "Is that all? Which cabinet?", "...And then what?"][n])


## Whoever's walked up to the bench stands between him and everybody looking. So he steps to one side for it, and we look closer.
func _beside_him(zoom: float) -> void:
	var a: Person = g.place.folk["The Auditor"]
	g.cam(Vector3(16.6, 0, 8.6), zoom)
	await g.walk(g.norb, g.place.nearest_free(Vector3(17.7, 0, 7.3)), 2.4)
	g.face(g.norb, a)


func _he_checks() -> void:
	g.lock()
	await _beside_him(9.0)
	var a: Person = g.place.folk["The Auditor"]
	a.pose = "point"
	Sound.play("slam")
	g.stage.shake = 0.4
	await say("The Auditor", "Well, actually.")
	await say("The Auditor", "Ninety ONE pages. I stapled it. And there are ten paperclips. You've left out the owl.")
	await say("Norb", "...Is that what that's like?")
	await say("Mom, bowling", "Every breakfast, hon.")
	await say("The Auditor", "More. Give me more. I haven't been this awake since the invention of CARBON PAPER.")
	a.pose = "stand"
	await say("Zib", "He's CHECKING it, Norb! Anything he can check, he stays up for!")
	await say("Norb", "But everything I know can be checked. That's what makes it good.")
	await say("Mom, bowling", "Then don't tell him something you know, honey. Tell him something you like.")
	await _topic(["How many rivets there are in a saucer.", "What the bus has cost, year by year.", "The sound of Mom doing the dishes."], 2, ["Four thousand and six. I counted them one weekend. It was a WONDERFUL weekend.", "You have left out the surcharge of 1981. I would never have forgiven myself."], ["Something he can't look UP, Norb.", "What do you hear, hon, when you're on the couch, and I'm in the kitchen?"])
	await say("Norb", "...I've never told anybody this one. It doesn't have a point.")
	g.hush()
	g.cam_back()
	g.loose()
	_lull(1)


func _he_yawns() -> void:
	g.lock()
	await _beside_him(7.5)
	await say("The Auditor", "Which... what date was this?")
	await say("Norb", "I didn't write it down.")
	await say("The Auditor", "You didn't write it down? Then how would anybody... how would one...")
	g.place.folk["The Auditor"].pose = "bored"
	await say("The Auditor", "Let the record show... a very small yawn.")
	await say("Plorb", "He doesn't have a yawn. It's not in his JOB DESCRIPTION.")
	await say("Mom, bowling", "Don't stop now, hon. He's gone all soft around the eyes. You used to do that.")
	await _topic(["The brim of the trilby, in three countries.", "Sunday. We watched TV.", "The great fires of history, in order."], 1, ["In millimeters? ...I'm up. I'm UP.", "FIRE? Where? Is there a form for it?"], ["Smaller, Norb. Something smaller.", "What did we do on Sunday, hon?"])
	await say("The Auditor", "...What happened... on Sunday?")
	await say("Norb", "Oh, you'll love this.")
	g.hush()
	g.cam_back()
	g.loose()
	_lull(2)


func _he_sleeps() -> void:
	g.lock()
	var a: Person = g.place.folk["The Auditor"]
	await _beside_him(6.0)
	await say("The Auditor", "...And then what?")
	await say("Norb", "Then it was Monday.")
	a.pose = "asleep"
	Sound.play("sleep")
	g.hush()
	await g.wait(1.4)
	g.loose()
	done("snored")


## What to tell him next. The ones he can check wake him up again.
func _topic(options: Array, best: int, wrong: Array, hints: Array) -> void:
	var tries := 0
	while true:
		right = best
		var i := await g.ask(options)
		right = -1
		if i == best: return
		Sound.play("bonk")
		await say("The Auditor", wrong[i if i < best else i - 1])
		await say(["Zib", "Mom, bowling"][tries % 2], hints[tries % 2])
		tries += 1


## The last argument. For each claim, one clue on the list proves it wrong.
const CLAIMS := [
	["\"Exhibit A. Humans are hostile. They scream at our staff.\"", "kindness", ["kindness", "gnomes", "phone"],
		"Well, actually, your own sign says \"please\". You asked nicely, and we've been working on it. I made EYE CONTACT. I fell on purpose. Look it up. It's in triplicate.",
		"Hm. The trust falls are... on file."],
	["\"Exhibit B. Humans take. They have never given this galaxy a single thing.\"", "tupperware", ["cows", "tupperware", "steve"],
		"Well, ACTUALLY, check your staff fridge. Thirty years of casseroles. In tupperware. And she never once asked for the lids back. ...She has a ledger. But she never asked.",
		"I... had wondered whose those were. The tuna one was... adequate."],
	["\"Exhibit C. No human has ever looked for us in friendship. They look only in fear.\"", "zib", ["signal", "zib", "lane13"],
		"Well, ACTUALLY, there were two of us. Four light years apart. Both up all night. Both asking \"is anybody real\". That's not fear. That's just being lonely with an antenna.",
		"...Let the record show that somebody in the gallery is crying. It is the guard."],
	["\"Exhibit D. The planet is unrenewed. No human has set foot here with the proper title.\"", "portrait", ["portrait", "trophy", "apology"],
		"Well, ACTUALLY, she's hanging in your museum. \"First Friend of Vleem, 1989.\" That's a title. That's a DIPLOMATIC title. You've been auditing an EMBASSY, Mister Auditor. In curlers.",
		"That is... I would have to... nobody READS the plaques!"]]


## What the five of them put in the box, read out by somebody with no idea how to read it.
const REASONS := [
	["\"Two hundred and twelve reports. Better than the newspaper.\" ...The signature is a horse.", "That's Dale. That's how he signs."],
	["\"5:19 AM. His light's on. So is mine.\"", ""],
	["\"He caught me.\"", ""],
	["\"Capacitors. Four hours. He never asked why I was crying.\"", "...I thought it was the capacitors."],
	["\"He looked at me, and not at the thing.\" There is a small drawing of the thing.", ""]]


func _applicant() -> void:
	await say("The Auditor", "One more. It isn't about the planet. It's about you.")
	await say("The Auditor", "\"Exhibit E. The applicant.\" He has lived on Earth for thirty four years, and he has spent all of them looking up.")
	await say("The Auditor", "He reviewed your planet online. Two stars. Why should HE speak for it? He's never once looked at it.")
	g.norb.pose = "bored"
	await say("Norb", "...I've got no clue for that one. That one's just true.")
	var tries := 0
	while true:
		right = 2
		var i := await g.ask(["\"It was three stars. I took one off for the wait.\"", "\"I've got a chart about it.\"", "Form 88-B."])
		right = -1
		if i == 2: break
		Sound.play("bonk")
		await say("The Auditor", ["Two and a half would have been in the spirit of it.", "The chart is of your couch."][i])
		await say("Mom, bowling", ["You've got something in your hand, hon.", "The FORM, Norbert. Turn it over."][mini(tries, 1)])
		tries += 1
	g.norb.pose = "stand"
	await say("The Auditor", "The form is in order. Five signatures, five... wait. There's something in the box.")
	await say("The Auditor", "Nobody fills in the box. It's there for balance. I'll have to read it into the record.")
	Sound.music("")
	Sound.play("paper")
	g.cam(Vector3(16, 0, 9.4), 9.5)
	for q: Array in REASONS:
		await say("The Auditor", q[0])
		if q[1] != "": await say("Norb", q[1])
	await say("Norb", "...I thought they were complaints.")
	await say("The Auditor", "I've been handed nine billion forms. I didn't know what the box was for.")
	await say("Little Vleem", "I LIKE THE HORSE.")
	g.cam(Vector3(16, 0, 9.4), 11.5)
	Sound.music("tense")


const WRONG := ["That proves nothing. Except that you own string.", "Interesting. Irrelevant. But interesting.", "The gallery will stop laughing at the human.", "I have read that twice. It was worse the second time.", "That is evidence. It is evidence of something else.", "Let the record show that I sighed."]
const AGAIN := ["The charge stands. I am still reading it.", "Again. The same charge. I have all eternity. I have it in the calendar.", "I repeat myself for nobody. ...I will repeat myself."]
## What they whisper when he's got it wrong, for each claim: Mom, then Zib, then Mom again.
const HINTS := [
	["Think, hon. You KNOW this one. Were they ever rude to you, up there?", "The sign, Norb. The one about screaming.", "They said \"please\", hon. That's not nothing."],
	["Think, hon. What have I been sending up there, all these years?", "It's in our fridge. It's in EVERYBODY'S fridge.", "It's got a lid, hon."],
	["He says nobody ever looked. Who's been up all night looking, hon?", "...Norb. It's me. I'm the thing on the list.", "He's standing right there, hon. He's waving."],
	["Somebody's been up there properly, hon. With a title and everything.", "There's a picture of her. In the museum. In curlers.", "I'm not one to point at myself, hon. But I'm pointing at myself."]]


func _debate() -> void:
	g.lock()
	g.norb.position = g.place.spots["podium"]
	g.norb.turn(PI, true)
	g.cam(Vector3(16, 0, 9.4), 11.5)
	Sound.music("tense")
	await say("Norb", "I've got a form. 88-B. Five signatures. And one horse.")
	if G.did("exhibited"):
		await say("Little Vleem", "THAT IS THE MAN FROM THE MUSEUM. " + ["HE SAID HE WAS NOT REAL. I BELIEVED HIM.", "HE ASKED ME IF I WAS REAL. NOBODY ELSE HAS.", "IT IS A TRILBY."][int(G.choices.get("exhibit", 0))])
		await say("The Auditor", "The gallery will not speak to the exhibits.")
	await say("The Auditor", "Noted. Now, the charges. You may respond with evidence. If you have any. People never do.")
	var n := 0
	var wrong := 0
	var stuck := 0 # on this one
	while n < CLAIMS.size():
		var c: Array = CLAIMS[n]
		await say("The Auditor", c[0] if stuck == 0 else AGAIN[(stuck - 1) % AGAIN.size()])
		var names: Array = []
		for k: String in c[2]:
			names.append(G.CLUES[k][0])
		right = c[2].find(c[1])
		var i := await g.ask(names)
		right = -1
		if c[2][i] == c[1]:
			g.norb.pose = "lecture"
			Sound.play("slam")
			g.stage.shake = 0.5
			if not g.robot:
				g.hush()
				await g.ui.title("", "WELL, ACTUALLY", 0.9)
			await say("Norb", c[3])
			g.norb.pose = "stand"
			await say("The Auditor", c[4])
			n += 1
			stuck = 0
		else:
			Sound.play("bonk")
			await say("The Auditor", WRONG[wrong % WRONG.size()])
			await say("Mom, bowling" if stuck % 2 == 0 else "Zib", HINTS[n][mini(stuck, HINTS[n].size() - 1)])
			wrong += 1
			stuck += 1
	await _applicant()
	await say("The Auditor", "...It doesn't matter. The rules are the rules. The file stays open as long as I'm awake, and I have not slept in eleven THOUSAND years.")
	await say("Zib", "Norb. Norb! Do the thing. The thing you do to people.")
	await say("Norb", "...Education.")
	g.hush()
	Sound.music("audit")
	g.cam_back()
	g.loose()
	done("argued")

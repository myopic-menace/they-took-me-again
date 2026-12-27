class_name Needs
extends RefCounted
## What he needs, and what it does to his legs when he hasn't had it.
##
## Everything that slows Norb down goes through `legs`, and nothing else may: a row in SLOW, and a line in `has`.
## They don't add up. The worst one counts, so however bad his day's been he's never slower than SLOW's smallest number.
## Whoever's being chased, or timed, forgets about it (see `spared`).

const SLOW := {"dry": 0.68, "tired": 0.86, "heavy": 0.86} # what's left of a walk
const EMPTY := 0.05
const REST := 0.2 # what comes back by itself, if he stands still. Never more: that's what food's for
const FELT := ["My legs have gone flat.", "That's it. That's the last bubble.", "I'm out. I'm walking on memory.", "I'm a can with nothing in it. I can hear the wind go through."]

const LONG := 20.0 # hours up, and then he's tired
const WELL := 10.0 # hours a good night lasts him
const SIT := 4.0 # hours a sit down takes off, and how many of those count before he's got to lie down
const SITS := 2
const SEATS := ["bench", "booth", "waitbench"] # Place.put keeps a list of them
const SEAT := "nd_seat"
const TIRED := ["My eyelids are heavy. They've been eating.", "I've been up since yesterday. It was a good yesterday.", "I need my bed. My bed needs me. It's very even."]
const YAWNS := ["Hhhaaaauuugh. ...Where was I?", "Sorry. That was a yawn. It wasn't about you.", "Hhhuuuaaagh. That one had a word in it.", "I'm not tired. My face is stretching."]
const SAT := ["Ahh. My knees have stopped filing complaints.", "Just for a minute. This is surveillance, but lower.", "The human body bends in three places. This is all three of them.", "I could solve everything from here."]
const FACTS := ["Horses sleep standing up. They've got a lock in the knee. I've checked mine, and it's not there.", "There's no record of who sat down first. He must have been so pleased.",
	["night", "If you stay up for eleven days you start seeing things. I see them on day one. I'm efficient."]]

static var dry := false # out of fizz, till he's had something or stood still a while
static var _was := 1.0


static func box() -> Dictionary: return Extras.box("needs")


static func reset() -> void:
	dry = G.fizz <= EMPTY
	_was = G.fizz
	_hour = -1.0
	_yawn = 0.0
	_telling = false


## His legs don't ask him: somebody's after him, there's a clock on it, the bit sets its own pace, or he can't eat or rest there.
static func spared(g: Game) -> bool:
	return g == null or g.robot or Wind.scared(g) or g.story.now.has("slow") or Moods.held(g)


static func has(id: String) -> bool:
	match id:
		"dry": return dry and G.hero == "Norb"
		"tired": return up() >= LONG and WeeHours.on()
		"heavy": return Heavy.on()
	return false


## What to multiply a walk by, and what the bike goes by too: it doesn't mind the weight.
static func legs(g: Game, riding := false) -> float:
	var k := 1.0
	if spared(g): return k
	for id: String in SLOW: if has(id) and not (riding and id == "heavy"): k = minf(k, SLOW[id])
	return k


static func tick(g: Game, dt: float) -> void:
	if G.special != "" or G.hero != "Norb" or g.norb == null: return
	if g.norb.speed < 0.1 and G.fizz < REST and g.busy == 0: # sat down, it's quicker
		G.fizz = minf(REST, G.fizz + dt * (0.016 if g.norb.pose == "sit" else 0.008))
	if G.fizz <= EMPTY:
		if not dry: _out(g)
		dry = true
	elif G.fizz >= EMPTY * 2.0 or G.fizz - _was > 0.02: # he's had something, however small
		dry = false
	_was = G.fizz
	_awake(g)
	_t += dt
	if _t > 0.4:
		_t = 0.0
		_seat(g)
		if not g.robot and not _telling:
			_telling = true
			await _curfew(g)
			_telling = false


static func _out(g: Game) -> void:
	if g.robot or spared(g) or g.busy: return
	var n: int = int(box().get("ran_out", 0))
	box()["ran_out"] = n + 1 # "out" is for being out late
	if n < 3: g.ui.toast("Out of fizz", "He's slow and can't run. Eat or drink something, or stand still a while.", Color("6fbf5f"))
	g.bark(FELT[n % FELT.size()])


# ================================================================ a long day, and a bed

static var _t := 0.0
static var _telling := false
static var _hour := -1.0
static var _yawn := 0.0


## Hours since he last lay down. Only where there's a night to sleep in: the rest of the time the story looks after him.
static func up() -> float: return float(box().get("up", 0.0))
static func rested() -> bool: return bool(box().get("well", false)) and up() < WELL and G.hero == "Norb" and G.special == ""


## What it does to how fast the fizz goes, and to anybody he's explaining to.
static func thirst() -> float: return 0.6 if fed() else 0.7 if rested() else 1.0 # the better of the two
static func bores() -> float: return 0.9 if has("tired") else 1.0


static func _awake(g: Game) -> void:
	var was := _hour
	_hour = g.hour
	if was < 0.0 or g.robot: return
	if not WeeHours.on():
		if g.story != null and not Hours.whole(): box()["up"] = 0.0
		return
	var gone := fposmod(_hour - was, 24.0)
	if gone > 4.0 or not Hours.going(g): return # the story's moved the hands
	awake(g, gone)


## He's been about for this much longer. Whatever moves the clock on by more than a few hours, with him on his feet, says so here.
static func awake(g: Game, hours: float) -> void:
	_hour = g.hour
	var before := up()
	box()["up"] = before + hours
	if before < LONG and up() >= LONG and not g.robot:
		var n: int = int(box().get("told", 0))
		box()["told"] = n + 1
		if n < 2: g.ui.toast("Tired", "He's slower, and he yawns. Lying down in the basement fixes it.", Color("8a9ae8"))
		g.bark(TIRED[n % TIRED.size()])


## He's been lying down for this many hours. Any of it does for being tired. A night of it does him good.
static func slept(hours: float) -> void:
	box()["up"] = 0.0
	box()["sat"] = 0
	box()["well"] = hours >= 5.0
	if not box().well: return
	Chill.slept_off()
	G.fizz = 1.0
	if Game.me == null or Game.me.robot: return
	Game.me.ui.toast("Slept well", "Full of fizz, and it lasts longer till this evening." if G.hour < 12.0 else "Full of fizz, and it lasts longer for a while.", Color("8a9ae8"))


## Before he explains something.
static func yawn(g: Game) -> void:
	if not has("tired") or G.seconds < _yawn: return
	_yawn = G.seconds + 40.0
	Sound.play("sleep", -8.0)
	g.bark(Fresh.of(YAWNS))


## The nearest bench is only something to press A at when he could do with one.
static func wants_seat() -> bool: return dry or up() >= LONG - SIT and int(box().get("sat", 0)) < SITS and WeeHours.on()


static func _seat(g: Game) -> void:
	var p := g.place
	p.seats = p.seats.filter(func(n: Variant) -> bool: return is_instance_valid(n)) # some houses get furnished again
	var best: Node3D = null
	if g.busy == 0 and g.norb.pose != "ride" and not spared(g) and wants_seat():
		for n: Variant in p.seats:
			if is_instance_valid(n) and n.is_inside_tree() and n.visible and n.position.distance_to(g.norb.position) < 2.6 and (best == null or n.position.distance_to(g.norb.position) < best.position.distance_to(g.norb.position)): best = n
	if p.things.has(SEAT):
		if best == p.things[SEAT].node: return
		p.things.erase(SEAT)
	if best != null: p.add_thing(SEAT, best, "Somewhere to sit", "", 1.7)


static func verb(id: String) -> String:
	if id == SEAT: return "Sit down for a bit"
	if id == "fridge" and box().has("note") and G.place == "pudding": return "Read Mom's note"
	if id == "stove" and not Chill.ill() and plate(): return "Eat the plate Mom left"
	return ""


static func use(s: Story, id: String) -> bool:
	if id == SEAT:
		await _sit(s.g)
		return true
	if id == "fridge" and box().has("note") and G.place == "pudding":
		var n: int = int(box().note)
		box().erase("note")
		await s.g.talk(NOTES[n % NOTES.size()])
		return true
	if id == "stove" and not Chill.ill() and plate():
		_dine(s.g)
		return true
	return false


static func _sit(g: Game) -> void:
	var p := g.place
	if not p.things.has(SEAT): return
	var n: Node3D = p.things[SEAT].node
	var from := g.norb.position
	g.lock()
	g.norb.sneaking = false
	g.norb.position = n.position + Vector3(0, 0, 0.12).rotated(Vector3.UP, n.rotation.y)
	g.norb.turn(n.rotation.y, true)
	g.norb.pose = "sit"
	g.bark(Fresh.of(SAT))
	await g.wait(3.2)
	if up() >= LONG - SIT and WeeHours.on():
		box()["up"] = maxf(0.0, minf(up(), LONG + SIT * 0.5) - SIT)
		box()["sat"] = int(box().get("sat", 0)) + 1
	G.fizz = maxf(G.fizz, REST)
	G.nerve = minf(1.0, G.nerve + 0.15)
	g.norb.pose = "stand"
	g.norb.position = p.nearest_free(from)
	g.loose()


# ================================================================ a proper meal

const DINNER := 14.0 # hours that supper with Mom lasts (supper.gd)
const PLATE := 8.0 # and the plate she leaves. One from a counter's about four
const PLATES := ["It's dried out at the corners. That's where the flavor goes to be alone.", "There's foil on it, and my name on the foil. It's the best mail I've had all week.", "Cold meatloaf, standing up, in the dark. This is what detectives are made of."]
const NEWS := {"nd_dinner": {"when": ["parts", 4], "in": "pudding", "thing": "stove", "say": ["There's a plate in the oven", "Mom leaves one every evening from six. A real meal makes his fizz last longer than a snack does."], "c": "e0a860"}}


static func fed() -> bool: return G.seconds < float(box().get("fed", -1.0)) and G.hero == "Norb" and G.special == ""


## It'll keep him going for about this many hours.
static func ate(hours: float) -> void: box()["fed"] = maxf(float(box().get("fed", -1.0)), G.seconds + hours * 90.0)


static func _today() -> int: return Hours.days() - int(G.hour < 5.0)


## Supper with Mom, or the plate: one of them a day.
static func dined(hours: float) -> void:
	box()["dined"] = _today()
	ate(hours)


## Whether there's a plate for him in the oven.
static func plate() -> bool: return WeeHours.on() and G.place == "pudding" and WeeHours.between(18.0, 5.0) and int(box().get("dined", -1)) != _today()


static func _dine(g: Game) -> void:
	dined(PLATE)
	Sound.play("munch")
	g.bark(Fresh.of(PLATES))
	G.fizz = 1.0
	G.nerve = 1.0
	Traits.learn("snack", 2.0)
	g.ui.toast("The plate Mom left", "Full of fizz, and it lasts longer for the rest of the night.", Color("e0a860"))


# ================================================================ in after midnight

const CHAIR := Vector3(8.75, 0, 31.4)
const WAITS := [
	[["Mom", "It's {clock}, Norbert."], ["Norb", "I was at the library."], ["Mom", "The library shuts at eight."], ["Norb", "I was being very quiet."], ["Mom", "Midnight, sweetie. That's all I ask. After that I start baking."]],
	[["Mom", "There he is."], ["Norb", "Why are you still up?"], ["Mom", "I'm not up, hon. I'm sitting down."], ["Norb", "You didn't have to wait for me."], ["Mom", "I know. I didn't have to have you, either."]],
	[["Mom", "Do you have your key?"], ["Norb", "I'm already inside."], ["Mom", "That's not what I asked, sweetie."], ["Norb", "...It's in my other coat."], ["Mom", "You don't have another coat."]],
	[["Mom", "I called Ida. I called the Sheriff. I called the bowling alley."], ["Norb", "What did you tell them?"], ["Mom", "That you're big, and you answer to \"Norbert\"."], ["Norb", "What did they say?"], ["Mom", "\"Again?\""]]]
const NOTES := [
	[["Norb", "\"NORBERT. IT'S PAST MIDNIGHT. I'VE GONE TO BED. I'M NOT ASLEEP. LOVE, MOM.\""], ["Norb", "She's used the good magnet."]],
	[["Norb", "\"THERE'S A PLATE FOR YOU. IT WAS HOT AT SIX.\""], ["Norb", "And under that: \"IT WAS WARM AT NINE.\" She's kept a log. I've never been prouder."]],
	[["Norb", "\"IF YOU'RE READING THIS YOU'RE LATE. IF YOU'RE NOT, YOU'RE LATER.\""], ["Norb", "That's airtight."]],
	[["Norb", "\"WIPE YOUR FEET.\""], ["Norb", "...I've got one foot in the kitchen. She wrote this HOURS ago."]]]


static func _home(p: Place) -> bool: return p.key == "pudding" and p.inside_house == "norb"


## Once a night at most, and never while the story or a case has something for either of them to do. First she waits up, the next
## time there's a note, and so on.
static func _curfew(g: Game) -> void:
	var p := g.place
	if p.key != "pudding":
		if p.key not in ["basement", "under"] and WeeHours.between(21.0, 5.0): box()["out"] = true
		return
	var late := WeeHours.on() and G.hour < 5.0
	var mom: Person = p.folk.get("Mom")
	if not late or mom == null:
		if mom != null and mom.has_meta("up_late") and not _home(p): _to_bed(mom)
		if G.hour >= 5.0 and G.hour < 21.0: box().erase("out")
		elif not _home(p): box()["out"] = true
		return
	var n: int = int(box().get("late", 0))
	if not _home(p):
		box()["out"] = true
		if mom.has_meta("told_off"): _to_bed(mom)
		if _due(n) and n % 2 == 0 and not mom.has_meta("up_late") and Astir.free_to_go(g, "Mom") and p.nearest_free(CHAIR).distance_to(g.norb.position) > 14.0:
			mom.set_meta("up_late", true)
			mom.set_meta("cast", true) # nobody sends her to bed
			mom.pose = "sit"
			mom.position = CHAIR
			mom.turn(PI / 2, true)
			p.things["@Mom"]["at"] = mom.position
		return
	if not box().get("out", false) or not _due(n) or g.tied() or g.norb.pose == "ride" or g.ui.black.color.a > 0.1: return
	var waits := mom.has_meta("up_late")
	if not waits and (n % 2 == 0 or not Astir.off_duty(g, "Mom")): return # she couldn't, tonight
	box().erase("out")
	box()["late"] = n + 1
	box()["night"] = Hours.days()
	if not waits:
		box()["note"] = n / 2
		g.bark("There's a note on the fridge. I can feel it from here.")
		return
	g.lock()
	g.face(g.norb, mom)
	await g.talk(WAITS[(n / 2) % WAITS.size()])
	if n < 2: await g.talk([["Mom", "Here. Warm milk, and then bed."]])
	G.fizz = minf(1.0, G.fizz + 0.3)
	G.nerve = 1.0
	g.loose()
	if is_instance_valid(mom): mom.set_meta("told_off", true)


## Every night to begin with. After four of them she only does it one night in three.
static func _due(n: int) -> bool: return Hours.days() - int(box().get("night", -9)) >= (1 if n < 4 else 3)


static func _to_bed(mom: Person) -> void:
	for k: String in ["up_late", "cast", "told_off"]: if mom.has_meta(k): mom.remove_meta(k)
	mom.pose = "stand"
	Astir.box()["furnished"] = -1


static func robot(g: Game) -> void:
	var bad := func(what: String) -> void: push_error("ROBOT FAILED needs: " + what)
	var was := g.robot
	g.robot = false
	g.norb.pose = "stand"
	g.norb.speed = 2.0
	G.fizz = 1.0
	reset()
	if not spared(g) and legs(g) != 1.0: bad.call("he's slow for nothing")
	G.fizz = 0.0
	tick(g, 0.1)
	if not dry: bad.call("he ran out and didn't notice")
	if not spared(g) and legs(g) != SLOW.dry: bad.call("out of fizz, and as quick as ever")
	for i in 600: tick(g, 0.1)
	if G.fizz > 0.0: bad.call("it came back while he walked about")
	G.fizz = 0.06 # half of a very small snack, for a fussy eater
	tick(g, 0.1)
	if dry: bad.call("he ate, and it didn't help")
	G.fizz = 0.0
	tick(g, 0.1)
	g.norb.speed = 0.0
	var secs := 0.0
	while dry and secs < 60.0:
		tick(g, 0.1)
		secs += 0.1
	if g.busy == 0 and (secs < 8.0 or secs > 25.0): bad.call("standing still took %.0f seconds" % secs)
	for i in 900: tick(g, 0.1)
	if g.busy == 0 and absf(G.fizz - REST) > 0.01: bad.call("he rested his way to %.2f" % G.fizz)
	for id: String in SLOW: if SLOW[id] < 0.65: bad.call("that's not walking, that's a museum: " + id)
	G.fizz = 1.0
	reset()
	if not WeeHours.on(): bad.call("there's no night here")
	box()["up"] = LONG - 0.1
	if has("tired"): bad.call("tired too soon")
	box()["up"] = LONG + 1.0
	if not spared(g) and legs(g) != SLOW.tired: bad.call("tired, and as quick as ever")
	G.fizz = 0.0
	dry = true
	if not spared(g) and legs(g) != SLOW.dry: bad.call("they've been added up")
	G.fizz = 1.0
	reset()
	slept(2.0)
	if has("tired") or rested(): bad.call("a nap's a nap")
	slept(9.0)
	if not rested() or thirst() >= 1.0: bad.call("a whole night did nothing for him")
	await g.go("pudding", "porch")
	if g.place.seats.size() < 6: bad.call("%d places to sit in the whole town" % g.place.seats.size())
	var sat := 0
	for q: Node3D in g.place.seats.filter(func(n: Variant) -> bool: return is_instance_valid(n)).slice(0, 12): # he can sit on them, and get up
		box()["up"] = LONG + 1.0
		box()["sat"] = 0
		g.norb.position = g.place.nearest_free(q.position + Vector3(0, 0, 1.1).rotated(Vector3.UP, q.rotation.y))
		g.norb.pose = "stand"
		_seat(g)
		if not g.place.things.has(SEAT): continue
		await use(g.story, SEAT)
		sat += 1
		if has("tired") or up() < LONG - SIT: bad.call("a sit down left him at %.1f hours" % up())
		if not g.place.clear(g.norb.position, g.norb.position): bad.call("he can't get up from %s" % q.position)
	if sat < 4: bad.call("he only got to sit down %d times" % sat)
	g.robot = was
	for l: Array in WAITS + NOTES: await g.talk(l)
	G.extra.erase("needs")
	for h: float in [12.0, 19.0, 20.0, 2.0]: # none at noon, one in the evening, and that's it for that night
		g.set_hour(h, true)
		if h == 2.0: Hours.box()["days"] = Hours.days() + 1
		if plate() != (h == 19.0): bad.call("a plate in the oven at %.0f: %s" % [h, plate()])
		if plate(): await use(g.story, "stove")
	if not fed() or thirst() >= 0.7: bad.call("Mom's dinner didn't stick")
	Hours.box().erase("days")
	g.set_hour(12.5, true)
	G.extra.erase("needs")
	reset()
	g.robot = was

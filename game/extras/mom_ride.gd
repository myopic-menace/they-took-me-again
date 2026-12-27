class_name MomRide
extends RefCounted
## He's been caught badly, so the Sheriff's called his mother. She comes and gets him, and she takes the long way home. It costs him about an
## hour, and nothing else: whatever he'd done is still done, and he's got everything he had.
##   if MomRide.third("some place"): await MomRide.fetch(s, "He was in the bakery, Barb. In a bag.")
## third() counts how often he's been caught somewhere today and is true on the third, never on Gentle and never in the first cases. If you do
## the counting yourself, ask ready() before you call fetch(). `why` is what the Sheriff tells her: one line, and it's about what he saw.
## It ends in the front hall at home, with nobody after him. Extras.box("mom_ride"): n {place: times}, day, rides (how many there have been).

const ENOUGH := 2 # closed, before any of this happens
const SPEED := 6.0 # she drives at nineteen. In a twenty five
const DALE := "Sheriff Buckley"
const CELL := Vector3(81.2, 0, 31.4)
const DOOR := Vector3(79.5, 0, 34.2)
## Out by the station, and all the way around: Maple, Fork, Biscuit, Farm, Gravy, Spoon and Maple again. The house is four doors down.
const WAY := [Vector2(90, 41), Vector2(125, 41), Vector2(125, 95), Vector2(-3, 95), Vector2(-3, 69), Vector2(55, 69), Vector2(55, 39), Vector2(23, 39)]
const STATION := [
	[[DALE, "I've called your mother."], ["Norb", "You did WHAT?"], [DALE, "It's procedure."], ["Norb", "I'm thirty four!"], [DALE, "It's on the form, son. \"In case of Norbert.\""], ["in"],
		["Mom", "Hello, Dale. What was it this time?"], ["why"], ["Mom", "Did he have his scarf on?"], [DALE, "He did, Barb."], ["Mom", "Well, that's something. Come along, hon."]],
	[[DALE, "She's on her way."], ["Norb", "You could just lock me up. I've got rights."], [DALE, "I offered, son. She says you don't sleep in a strange bed."], ["in"], ["Mom", "I brought you a plate, Dale."], ["why"],
		["Norb", "You're BRIBING him!"], ["Mom", "It's meatloaf, sweetie. Get your hat."]],
	[["Norb", "I want my phone call."], [DALE, "Go ahead."], ["Norb", "..."], ["Norb", "I don't know any other numbers."], ["in"], ["Mom", "I was already in the car, hon."], ["why"], ["Mom", "Again?"], ["Norb", "It was a DIFFERENT again."]]]
const RIDES := [
	[["Norb", "Home's the other way. I can SEE it."], ["Mom", "I know, hon. I thought we'd take the long way."], ["Norb", "It's on the same STREET!"], ["Mom", "Seat belt."], ["Norb", "..."], ["Mom", "You know you can tell me anything."],
		["Norb", "The Fifth Amendment says I don't have to."], ["Mom", "That's all right. I'll wait."], ["Norb", "How long IS the long way?"], ["Mom", "It depends on you, sweetie."], ["Norb", "That's an interrogation. This is a MOBILE interrogation."], ["Mom", "There's a mint in the glove box."], ["Norb", "...Thank you."]],
	[["Norb", "Your blinker's on."], ["Mom", "I'm turning, hon."], ["Norb", "When?"], ["Mom", "When we get there."], ["Norb", "It's been on since the library."], ["Mom", "Then everybody's had plenty of notice."], ["Norb", "A man just passed us, Mother. He was walking."],
		["Mom", "Well, wave to him."], ["Norb", "He waved first. He's ENJOYING this."], ["Mom", "When you were six you got stuck in a mailbox."], ["Norb", "I was checking it."], ["Mom", "They had to cut the mailbox, sweetie."], ["Norb", "It was a very suspicious mailbox."]],
	[["Mom", "I'm not mad."], ["Norb", "Okay."], ["Mom", "I'm not even disappointed."], ["Norb", "That's WORSE! What's left?"], ["Mom", "I'm just driving, hon."], ["Norb", "..."], ["Norb", "Say something."], ["Mom", "Ida's got a new hose."],
		["Norb", "How many gallons a minute?"], ["Mom", "I didn't ask."], ["Norb", "You didn't ask? Mother! That's the whole STORY!"], ["Mom", "You can ask her tomorrow. If you're home."]],
	[["Mom", "Shall we have the radio on?"], ["Norb", "They listen through it."], ["Mom", "It's only the polka hour."], ["Norb", "That's when they listen."], ["Mom", "Oh, I like this one."], ["Norb", "They've got a man in there on the tuba."], ["Mom", "(She's humming.)"],
		["Norb", "...It's catchy. That's how they get you."], ["Mom", "You used to dance to this one. On the coffee table."], ["Norb", "That was never proved."], ["Mom", "There's a photograph, hon."]],
	[["Mom", "And did you find what you were looking for?"], ["Norb", "I was looking for the truth."], ["Mom", "Was it in there?"], ["Norb", "They came in before I got to it."], ["Mom", "It's always in the last place, hon. That's where I found your other sandal."],
		["Norb", "You used to be on nights, Mother. In the kitchen. I SAW you. Ten o'clock, with a cookie."], ["Mom", "When was this?"], ["Norb", "1996. I was in the cupboard. I had a flashlight."], ["Mom", "..."], ["Mom", "Well. Now we've both been caught."]]]
const HOME := [
	[["Mom", "Here we are. There's soup on."], ["Norb", "What kind?"], ["Mom", "The kind you like, sweetie. I put it on before Dale called."]],
	[["Mom", "There. Home. Now, that wasn't so long."], ["Norb", "It was a year."], ["Mom", "Wipe your feet, hon."]],
	[["Norb", "Can we not tell anybody about this?"], ["Mom", "I won't say a word."], ["Mom", "Ida already waved, hon. From the window."]]]
const FACTS := ["You get one phone call. That's not actually a law. It's just something people SAY on television.", "The first police car ran on batteries. In Ohio. It got as far as the first drunk man, and it stopped."]

static var _car: Node3D = null


static func box() -> Dictionary: return Extras.box("mom_ride")
static func ready() -> bool: return Settings.level > 0 and G.hero == "Norb" and G.special == "" and not SdLimit.out() and Cases.closed() >= ENOUGH


## That's him caught there again. True if it's bad enough for a phone call.
static func third(where: String) -> bool:
	if not ready(): return false
	var b := box()
	if int(b.get("day", -1)) != TownDays.day() or not b.has("n"):
		b["day"] = TownDays.day()
		b["n"] = {}
	b.n[where] = int(b.n.get(where, 0)) + 1
	if b.n[where] < 3: return false
	b.n[where] = 0
	return true


static func fetch(s: Story, why := "He was somewhere he shouldn't be, Barb.") -> void:
	var g := s.g
	var n := int(box().get("rides", 0))
	box()["rides"] = n + 1
	g.lock()
	g.hush()
	Tucked.get_out(g)
	g.guards.clear()
	await g.go("pudding", CELL, 300.0)
	var p := g.place
	var dale: Person = p.folk.get(DALE)
	var was: Array = [dale.position, dale.rotation.y, dale.pose, dale.visible] if dale else [] # wherever he'd got to, he's at his desk for this
	if dale: p.drop(DALE)
	p.person(DALE, 79.6, 28.2, 0, "sit")
	await g.ui.fade(0.0, 0.5)
	for l: Array in STATION[n % STATION.size()]:
		match l[0]:
			"in":
				Sound.play("door")
				var m := p.person("Mom", DOOR.x, DOOR.z, 180)
				g.face(g.norb, m)
				await g.wait(0.5)
			"why": await g.say(DALE, why)
			_: await g.say(l[0], l[1])
	g.hush()
	await g.ui.fade(1.0, 0.5)
	p.drop("Mom")
	p.drop(DALE)
	if not was.is_empty():
		p.person(DALE, was[0].x, was[0].z, rad_to_deg(was[1]), was[2])
		p.folk[DALE].visible = was[3]
	await _drive(g, n)
	g.set_hour(fmod(G.hour + 1.0, 24.0), true)
	await g.go("pudding", "hall", 0.0)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	if n == 0: g.ui.toast("An hour later", "I've still got everything. Except my dignity.", UI.AMBER)
	G.save()


## The car goes where it goes, and they talk. If they've finished before it's home, that's that. If they haven't, they sit outside.
static func _drive(g: Game, n: int) -> void:
	Traffic.clear(g)
	_car = Kit.prop("car", {"c": "7a8a6a", "t": "BARB 1"})
	_car.add_child(Kit.prop("mr_two", {}))
	g.place.add_child(_car)
	_roll(0.0, g)
	var own: Node3D = g.place.things.momcar.node if g.place.things.has("momcar") else null # it can't be in the driveway as well
	if own: own.hide()
	g.norb.visible = false
	var t := _car.create_tween() # it goes with the car, whatever happens to that
	t.tween_method(_roll.bind(g), 0.0, _long(), _long() / SPEED).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	g.cam(_car, 12.0)
	await g.ui.fade(0.0, 0.6)
	for l: Array in RIDES[n % RIDES.size()]: await g.say(l[0], l[1])
	if t.is_running(): # they've finished talking before she's finished driving
		await g.ui.fade(1.0, 0.4)
		t.kill()
		_roll(_long(), g)
		await g.wait(0.3)
		await g.ui.fade(0.0, 0.4)
	for l: Array in HOME[n % HOME.size()]: await g.say(l[0], l[1])
	g.hush()
	await g.ui.fade(1.0, 0.6)
	g.cam_back()
	if is_instance_valid(own): own.show()
	if is_instance_valid(_car): _car.queue_free()
	_car = null
	g.norb.visible = true


static func no_cars(_p: Place, _at: Vector3) -> bool: return is_instance_valid(_car)


## That far along the way, on the ground.
static func _at(far: float) -> Vector2:
	for i in WAY.size() - 1:
		var d: float = WAY[i].distance_to(WAY[i + 1])
		if far <= d: return WAY[i].move_toward(WAY[i + 1], maxf(0.0, far))
		far -= d
	return WAY[-1]


static func _long() -> float: return range(WAY.size() - 1).reduce(func(sum: float, i: int) -> float: return sum + WAY[i].distance_to(WAY[i + 1]), 0.0)


static func _roll(far: float, g: Game) -> void:
	var a := _at(far - 1.2) # the back wheels follow the front ones around a corner
	var b := _at(far + 1.2)
	_car.position = Vector3((a.x + b.x) / 2.0, 0, (a.y + b.y) / 2.0)
	if a.distance_to(b) > 0.2: _car.rotation.y = atan2(b.x - a.x, b.y - a.y)
	if g.norb: g.norb.position = _car.position


## Two heads, and his is out of the window.
static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "mr_two": return false
	m.size = Vector3.ZERO
	m.ball(Vector3(-0.98, 1.32, 0.1), Vector3(0.17, 0.2, 0.17), Color("e0b090"), 0, 0, 6, 10).ball(Vector3(-1.02, 1.2, 0.16), Vector3(0.17, 0.15, 0.15), Color("6a4a30"), 0, 0, 5, 8)
	m.cyl(Vector3(-0.98, 1.44, 0.1), 0.36, 0.36, 0.03, Color("1c1a1e"), 0, 0, 14).cyl(Vector3(-0.98, 1.46, 0.1), 0.2, 0.17, 0.2, Color("1c1a1e"), 0, 0, 12)
	m.ball(Vector3(1.02, 1.05, 0.95), Vector3(0.05, 0.05, 0.05), Color("ffb020"), 0, 2.0).ball(Vector3(1.02, 1.05, -1.5), Vector3(0.05, 0.05, 0.05), Color("ffb020"), 0, 2.0) # her blinker's on
	return true


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: Mom's ride, " + t)
	var had: Variant = G.extra.get("mom_ride")
	var level := Settings.level
	G.extra.erase("mom_ride")
	Settings.level = 0
	for i in 5: if third("here"): bad.call("she comes on Gentle")
	Settings.level = 1
	if Cases.closed() >= ENOUGH:
		if third("here") or third("there") or third("here"): bad.call("she comes too soon")
		if not third("here"): bad.call("she never comes")
		if third("here"): bad.call("she comes every time")
	await g.go("pudding", "porch")
	for i in WAY.size() - 1: # it's all road
		var a: Vector2 = WAY[i]
		var b: Vector2 = WAY[i + 1]
		for k in int(a.distance_to(b)):
			var at := a.move_toward(b, k)
			if g.place.underfoot(Vector3(at.x, 0, at.y)) not in [7, 24]:
				bad.call("she's off the road at %s" % at)
				break
	var cash := Purse.cash()
	for i in RIDES.size():
		var h := G.hour
		await fetch(g.story, "He was in a bag, Barb.")
		if G.place != "pudding" or g.busy != 0 or not g.norb.visible or _car != null: return bad.call("he never gets home")
		if absf(fposmod(G.hour - h, 24.0) - 1.0) > 0.3: bad.call("it isn't an hour")
	if Purse.cash() != cash: bad.call("she's charged him for it")
	if _at(0.0) != WAY[0] or _at(_long()).distance_to(WAY[-1]) > 0.1: bad.call("the car gets lost")
	Settings.level = level
	G.extra.erase("mom_ride")
	if had != null: G.extra["mom_ride"] = had
	print("ROBOT and there's soup on")

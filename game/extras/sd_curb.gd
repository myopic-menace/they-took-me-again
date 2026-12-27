class_name SdCurb
extends RefCounted
## Do Not. His box of evidence was by the stairs, and now there's a square on the curb the size of it, and the trash truck's only just been. So he goes
## after the truck, on the bicycle (chase.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_curb"): mom (she's told him), lost.

const SIDE := {"id": "sd_curb", "n": 1.6, "title": "Do Not", "sticker": "locked",
	"lead": "I wrote \"DO NOT THROW OUT\" on that box myself. So who threw it out?",
	"truth": "There was a man on Biscuit Street every night for six years, watching the same light as me. He's got a very good hat. He's my REFLECTION."}
const TRUCK := "The Trash Truck"
const NAMES := {TRUCK: "9ad8a0"}
const THING := "sd_cu_tape"
const AT := Vector3(16.5, 0, 36.7)
const GO := ["PULL OVER! You've got my BOX!", "That's MY truck! For the next few minutes!"]
const NEAR := ["He's seen me in his mirror. He's waving. It isn't \"hello\".", "He sped UP? It's a TRASH truck!", "He went right past a bin. He's never skipped a BIN."]
const GONE := ["He's gone around a corner. I can still SMELL which one.", "Lost him. But he does every street. That's the whole job.", "He got away. In a truck that says \"TRASH\" on both sides."]
const FACTS := ["There's a museum in New York with nothing in it but things that garbage men thought were too good to throw away."]

static var _t := 0.0
static var _car := {}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func day() -> bool: return G.hour >= 6.0 and G.hour < 21.0
static func after() -> bool: return Sides.on(SIDE.id) and has("mom")
static func can(p: Place) -> bool: return p.key == "pudding" and Streets.STAGE >= 1 and Bike.built() and (not Pace.new_game() or G.chapter >= 5 or Cases.closed() >= 14 or Sides.at(SIDE.id) >= Sides.ON)


static func note() -> Dictionary:
	if not has("mom"): return {"hint": "Mom puts the trash out. I'll ask her what she put out.", "at": "@Mom"}
	if not day(): return {"hint": "The trash truck goes around by day. I'll listen for it in the morning. On my bike.", "at": Bike.THING}
	return {"hint": "The trash truck's going around town with my box in it. I need my bike, and I need to get up beside the cab.", "at": Bike.THING if not Bike.on else ""}


static func got() -> Array:
	var l: Array = ["There's a clean square on the curb. It's the size of my box. Everything about the streetlights was in there. Six YEARS of it.", "There's a piece of tape on the ground. It says \"DO NOT\"."]
	if has("mom"): l.append("The tape came off. So the box said \"THROW OUT\". In my own writing. I wrote it very clearly.")
	return l


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE: return
	if Sides.at(SIDE.id) == Sides.WAITING and not p.things.has(THING):
		var at := p.nearest_free(AT)
		p.put(THING, at.x, at.z, 0, {}, {"id": THING, "name": "A clean square, on the curb", "reach": 1.6, "free": true})
	elif Sides.at(SIDE.id) != Sides.WAITING and p.things.has(THING): p.remove(THING)


## There's only the one truck while he's looking for it, and it comes his way.
static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.place.key != "pudding" or not after() or not day() or Chase.on(): return
	if _car.is_empty() or not is_instance_valid(_car.get("n")) or _car.n.get_parent() != g.place or not g.life.cars.any(func(c: Dictionary) -> bool: return is_same(c, _car)):
		_car = {}
		_t -= dt
		if _t > 0.0 or g.place.inside >= 0 or not Bike.on: return
		_t = 4.0
		_car = Traffic.send(g, "lf_garbage", {"c": "3a7a4a"})
		if _car.is_empty(): return
		if _car.leg.to < 0: # not one that's on its way out
			g.life.cars = g.life.cars.filter(func(c: Dictionary) -> bool: return not is_same(c, _car))
			_car.n.queue_free()
			_car = {}
			_t = 0.5
			return
		_car.top = 3.4
		_car.pick = func(_c: Dictionary, l: Array) -> Dictionary: # it isn't leaving town with it
			var on_ := l.filter(func(q: Dictionary) -> bool: return q.to >= 0 and Traffic.legs(g.place).any(func(r: Dictionary) -> bool: return r.from == q.to and r.to >= 0 and r.d.dot(q.d) > -0.5))
			return (l if on_.is_empty() else on_).pick_random()
		g.bark(Fresh.of(["That's the truck. I'd know that groan anywhere.", "I can hear it. It's eating somebody's couch.", "There! It's got MY box in it!"]))
		return
	var gap: float = _car.n.position.distance_to(g.norb.position)
	if gap > 17.0 or g.tied() or not Bike.on or not Chase.clear(g): return
	_car.keep = true
	Chase.run(g, {"id": SIDE.id, "how": "truck", "n": _car.n, "car": _car, "go": GO, "near": NEAR, "gone": GONE, "then": func(_how: String) -> void: caught(g),
		"away": func() -> void:
			_car.erase("keep")
			_car.top = 5.0
			_t = 12.0})


static func verb(id: String) -> String: return "Look closer" if id == THING else ""
static func wants(id: String) -> bool: return id == THING and Sides.at(SIDE.id) == Sides.WAITING or id == "@Mom" and Sides.on(SIDE.id) and not has("mom")


static func use(s: Story, id: String) -> bool:
	if id != THING: return false
	await s.g.talk([["Norb", "There's a clean square on the curb. It's exactly the size of my BOX."], ["Norb", "It was by the stairs. It's got the streetlights in it. When they come on, when they go off, and who was STANDING there."],
		["Norb", "I wrote on the side of it. \"DO NOT THROW OUT\". In marker. On tape."], ["Norb", "Here's a bit of the tape. It says \"DO NOT\"."], ["Norb", "..."], ["Norb", "So what did the BOX say?"]])
	Sides.begin(s.g, SIDE.id)
	people(s.g.place)
	return true


static func first(s: Story, id: String) -> bool:
	if id != "@Mom" or not Sides.on(SIDE.id) or has("mom"): return false
	var g := s.g
	await g.talk([["Norb", "Mother. The box by the stairs."], ["Mom", "It's out, hon. It said \"THROW OUT\". You'd written it so nicely."], ["Norb", "It said \"DO NOT\" first! It fell OFF!"], ["Mom", "Oh, sweetie. I thought it was a big step for you."],
		["Norb", "That's six YEARS of streetlights!"], ["Mom", "Well, the truck's only just been. He goes all over town after us. You'd never catch him on foot."], ["Norb", "I've got WHEELS."], ["Mom", "Take a sweater."]])
	sub()["mom"] = true
	_t = 1.0
	Sides.found(g, SIDE.id, "The trash truck has my box, and it's still going around town. I need my bike.")
	return true


static func caught(g: Game) -> void:
	g.lock()
	_car.halt = true
	if g.place.key == "pudding": Bike.get_off(g)
	await g.talk([["Norb", "You've got my BOX."], [TRUCK, "It's not in the back."], ["Norb", "Then why did you RUN?"], [TRUCK, "I drove."], ["Norb", "Why did you DRIVE?"], [TRUCK, "..."], [TRUCK, "It's up here. With me."],
		["Norb", "That's your lunch. That's your lunch on MY BOX."], [TRUCK, "Your mother puts one out every spring. The bottom fell out of the first one, and I saw a page. I'm four years in, pal. I read you on my break."],
		["Norb", "I thought the GOVERNMENT had those."], [TRUCK, "Nah. They're in my den. In order."], [TRUCK, "Listen, before I give it back. I've got to know. The guy."], ["Norb", "What guy?"],
		[TRUCK, "The GUY. Biscuit Street, ten after nine, every night. He's across from the streetlight, and he's watching it. Same as you. Six years! And you never say who he IS!"]])
	for n in 3:
		var i := await g.ask(["He's from the power company", "I never got close to him", "He's STILL out there"])
		if g.robot: i = 1
		g.hush()
		if i == 1: break
		await g.talk([[TRUCK, "Page eighty, you follow a guy from the power company. He's five foot two. It's not him."]] if i == 0 else [[TRUCK, "I KNOW he's still out there! I check when I go by!"]])
	await g.talk([["Norb", "Every time I stood up, HE stood up. Every time I wrote something down, he was writing, too. He's a professional."], [TRUCK, "What's he wearing? You never say."], ["Norb", "A long coat. And a very good hat."], [TRUCK, "..."],
		[TRUCK, "And what's behind him?"], ["Norb", "Nothing. A store. It's got a big window."], [TRUCK, "..."], ["Norb", "..."], ["Norb", "Oh."], [TRUCK, "Oh, that's GOOD."], [TRUCK, "It was him the whole time! It was right THERE! That's the best ending I ever read!"],
		["Norb", "I'm going to need that box back."], [TRUCK, "Sure, sure. Here. What have you got coming up next?"], ["Norb", "...Storm drains."], [TRUCK, "Put me down for storm drains."]])
	Sound.play("horn", -6.0)
	_car.halt = false
	_car.top = 5.0
	_car.erase("keep")
	_car = {}
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 15 + Chase.bonus(SIDE.id), "from the trash truck. It's a subscription")


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != THING: return false
	m.size = Vector3.ZERO
	m.swept(Vector3.ZERO, 1.3, 1.1)
	m.box(Vector3(0, 0.012, 0), Vector3(0.86, 0.02, 0.66), Color("cfc8b8"))
	for x: float in [-0.5, 0.5]: for i in 4: m.ball(Vector3(x + sin(i * 2.3) * 0.08, 0.03, -0.36 + i * 0.24), Vector3(0.07, 0.015, 0.05), Color("a8743a" if i % 2 else "7a5a2a"), 0, 0, 5, 4)
	m.box(Vector3(0.08, 0.035, 0.08), Vector3(0.52, 0.012, 0.13), Color("f2ecd0"))
	m.say(Vector3(0.08, 0.044, 0.08), Vector3(-90, 0, 0), "DO NOT", 0.1, Color("26222a"))
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: do not, " + t)
	var s := g.story
	var was := Settings.level
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var p := g.place
	Bike.box()["built"] = true
	for level in 4:
		Settings.level = level
		G.extra.erase("sides")
		g.set_hour(11.0, true)
		G.hour = 11.0
		Sides.put(SIDE.id, Sides.WAITING)
		people(p)
		if not wants(THING) or p.path(p.nearest_free(p.spots.porch), p.nearest_free(p.things[THING].at)).is_empty(): return bad.call("it can't be got to")
		await use(s, THING)
		if p.things.has(THING) or not wants("@Mom"): bad.call("it didn't begin")
		await first(s, "@Mom")
		if not has("mom"): bad.call("she didn't say")
		if Bike.on: Bike.get_off(g)
		g.norb.position = p.nearest_free(Vector3(60, 0, 100))
		Bike._put_at(p, g.norb.position, 0.0)
		Bike._show(p)
		Bike.get_on(g)
		var took := -1.0
		for go in 3: # it may turn a corner that's a long way around
			for i in 2400:
				tick(g, 0.1)
				if Chase.on(): break
				Traffic.tick(g, 0.1)
				if not _car.is_empty() and is_instance_valid(_car.n) and i % 5 == 0 and _car.n.position.distance_to(g.norb.position) < 60.0: g.norb.position = p.nearest_free(g.norb.position.move_toward(_car.n.position, 3.0))
			if not Chase.on(): return bad.call("no truck: %s" % [[g.tied(), g.busy, Bike.on, Chase.clear(g), after(), day(), p.inside, _car.is_empty(), g.norb.position, _car.n.position if not _car.is_empty() else null]])
			took = Chase.play(g, 0.97)
			if took < 0.0 or Chase.lost(SIDE.id) > go: print("  it got away: ", [level, took, _car.keys(), _car.get("v"), g.norb.position, _car.n.position if not _car.is_empty() and is_instance_valid(_car.n) else "gone", Chase.now.get("near_"), Chase.now.get("burst"), Chase.now.get("far")])
			if Chase.lost(SIDE.id) <= go: break
		for k in 900: if Sides.on(SIDE.id): await g.get_tree().process_frame
		print("  level %d: caught in %.0f seconds, after losing it %d times" % [level, took, Chase.lost(SIDE.id)])
		if Sides.at(SIDE.id) != Sides.DONE: bad.call("it can't be caught on level %d" % level); break
	Settings.level = was
	if Bike.on: Bike.get_off(g)
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	print("ROBOT that's in the den")

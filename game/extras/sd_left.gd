class_name SdLeft
extends RefCounted
## The Left One. Something small has driven off with one of his sandals, and it's been to a few other porches. He follows it on the bicycle, a long way
## (chase.gd). SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_left"): leg (how many places it's been to), there (he knows who's driving), lost, at.

const SIDE := {"id": "sd_left", "n": 1.85, "title": "The Left One", "sticker": "print",
	"lead": "I left two sandals on the porch. There's one. The other one's DRIVING AWAY.",
	"truth": "It wasn't a thief. It was a real estate agent with one shoe and her nephew's car. She sold the house in my left sandal."}
const HER := "Real Estate Agent"
const MAT := "sd_le_mat"
const CAR := "sd_le_car"
const STOPS := [Vector3(47, 0, 121), Vector3(173, 0, 149), Vector3(293, 0, 93)] # the open houses. It goes to each, and she's at the last
const LEFT := [1, 4, 7] # how many shoes it's got on it by then
const GO := ["It's got my SANDAL! Follow that tiny car!", "It's off. It didn't even signal."]
const GONE := ["It went under a truck. It's four inches tall. It can go under anything.", "I can't see it. I can hear it, though. It sounds like a bee with a job."]
const SEEN := ["It's stopped. There's a sign. \"OPEN HOUSE.\" There's a lady on it, with a lot of teeth. ...It's got more shoes now.", "It's stopped again. \"OPEN HOUSE.\" It's the same teeth. And they're ALL left shoes. Who only wants the left?"]
const FACTS := ["Shoes used to be the same for both feet. Then somebody looked."]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func leg() -> int: return int(sub().get("leg", 0))
static func there() -> bool: return bool(sub().get("there", false))
static func can(p: Place) -> bool: return p.key == "pudding" and Streets.STAGE >= 3 and Bike.built() and (not Pace.new_game() or Cases.closed() >= 20 or Sides.at(SIDE.id) >= Sides.ON)
static func start_at(p: Place) -> Vector3: return p.nearest_free(p.spots.porch + Vector3(3.4, 0, 3.4))
static func waits(p: Place) -> Vector3: return Chase.where(SIDE.id, Chase.rest_at(p, start_at(p)))


static func note() -> Dictionary:
	var p := Game.me.place
	if there(): return {"hint": "It drove right up to the lady on the sign. On Biscuit Street, at Grater Lane. She's got one shoe on.", "at": "@" + HER if p.folk.has(HER) else "sd_le_s2"}
	if Chase.with(SIDE.id): return {"hint": "Follow it. Don't lose it. It knows where it's going. (%d of 3.)" % leg(), "at": ""}
	return {"hint": "It's %s, with its little engine running. It's quick. I'll need my bike.%s" % [Chase.said(p, waits(p)) if p.key == "pudding" else "out in town", " (By day.)" if not day() else ""], "at": CAR if Bike.on else Bike.THING}


static func got() -> Array:
	var l: Array = ["One sandal gone. The left one. A burglar would've taken both.", "It was a toy car. It's got a long antenna, so somebody's DRIVING it. And they can't be far off."]
	if leg() > 0: l.append("It stopped at an open house on Custard Street. It left with more shoes than it came with.")
	if leg() > 1: l.append("Another open house, on Noodle Street. It's the same lady on the sign. And they're all LEFT shoes.")
	if there(): l.append("The antenna's in her purse. She's got one shoe on.")
	return l


static func day() -> bool: return G.hour >= 8.0 and G.hour < 20.0


static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb": return
	var at := Sides.at(SIDE.id)
	if at == Sides.NONE or at == Sides.DONE:
		for id: String in [MAT, CAR, "sd_le_s0", "sd_le_s1", "sd_le_s2"]: p.remove(id)
		if Game.me.busy == 0: Walks.let_go(p, HER)
		return
	if at == Sides.WAITING and not p.things.has(MAT):
		var q := p.nearest_free(p.spots.porch + Vector3(-0.4, 0, -0.3))
		p.put(MAT, q.x, q.z, 0, {}, {"id": MAT, "name": "One sandal", "reach": 1.6, "free": true})
	if at == Sides.ON:
		if p.things.has(MAT): p.remove(MAT)
		for i in 3: if not p.things.has("sd_le_s%d" % i):
			var q := p.nearest_free(STOPS[i])
			p.put("sd_le_sign", q.x, q.z, 0, {}, {"id": "sd_le_s%d" % i, "name": "An open house sign", "reach": 1.4, "free": true})
		if not p.things.has(CAR): _car(p, p.nearest_free(STOPS[2] + Vector3(1.6, 0, 1.0)) if there() else waits(p))
		if there() and day():
			if not (Walks.taken.has(HER) and p.folk.has(HER)): Walks.take(p, HER, p.nearest_free(STOPS[2] + Vector3(-1.5, 0, 0.8)))
		elif Game.me.busy == 0: Walks.let_go(p, HER)


static func _car(p: Place, at: Vector3) -> void:
	p.remove(CAR)
	p.put(CAR, at.x, at.z, 90, {"n": LEFT[clampi(leg(), 0, 2)]}, {"id": CAR, "name": "A very small car", "reach": 1.3, "free": true})


static func tick(g: Game, _dt: float) -> void:
	if Chase.on() or g.place == null or g.place.key != "pudding" or not Sides.on(SIDE.id) or there() or not day() or not g.place.things.has(CAR) or not Bike.on or g.tied() or not Chase.clear(g): return
	var n: Node3D = g.place.things[CAR].node
	if n.position.distance_to(g.norb.position) > 12.0: return
	Chase.run(g, {"id": SIDE.id, "how": "tail", "n": n, "to": STOPS.slice(leg()).map(func(v: Vector3) -> Vector3: return v + Vector3(1.6, 0, 1.0)), "go": GO, "gone": GONE, "stop": func(_i: int) -> void: _stopped(g),
		"then": func(_what: String) -> void: pass})


## It's got to one of the houses.
static func _stopped(g: Game) -> void:
	var p := g.place
	sub()["leg"] = leg() + 1
	if leg() < 3:
		g.bark(SEEN[leg() - 1])
		var n: Node3D = p.things[CAR].node # a few more on the pile
		var at := n.position
		_car(p, at)
		p.things[CAR].node.position = at
		Chase.now.n = p.things[CAR].node
		Sound.play("pop", -8.0)
		G.save()
		return
	Chase._end()
	sub()["there"] = true
	people(p)
	Sides.found(g, SIDE.id, "It's stopped, at the lady on the sign. She's got a purse with an antenna.")


static func verb(id: String) -> String: return "Look closer" if id == MAT else "Grab it" if id == CAR else ""
static func wants(id: String) -> bool: return id == MAT and Sides.at(SIDE.id) == Sides.WAITING or id == "@" + HER and Sides.on(SIDE.id) and there()


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == MAT:
		await g.talk([["Norb", "There's one sandal here. I left two."], ["Norb", "It's the right one that's left. The left one's gone."], ["Norb", "...What's that buzzing?"], ["Norb", "There's a tiny car at the corner. It's got an antenna. It's got my SANDAL on it."], ["Norb", "It's looking at me."]])
		Sides.begin(g, SIDE.id)
		people(g.place)
		return true
	if id == CAR:
		if there(): g.bark("It's got a sticker on it. \"PROPERTY OF TREVOR. AGE 8.\" It can't be Trevor. Trevor's got school.")
		else: g.bark(Fresh.of(["It moved. It moved just enough.", "It went between my feet. It's playing with me. I need my bike.", "I grabbed it! That's a leaf. I've grabbed a leaf."]))
		return true
	if id.begins_with("sd_le_s"):
		g.bark("\"OPEN HOUSE. COME IN! TAKE YOUR SHOES OFF!\"")
		return true
	return false


static func first(s: Story, id: String) -> bool:
	if id != "@" + HER or not Sides.on(SIDE.id) or not there() or not Walks.taken.has(HER): return false
	var g := s.g
	g.lock()
	await g.talk([[HER, "Hello! Three beds, two baths, motivated seller. Don't look down."], ["Norb", "I'm looking down."], [HER, "I did ask."], ["Norb", "You've got one shoe on. And there's an ANTENNA coming out of your purse."],
		[HER, "My left one went down the storm drain first thing this morning. I've got three houses to show. You can't show a house in one shoe. People look at the shoe."],
		["Norb", "So you took everybody else's."], [HER, "One each! It's my nephew's car. And I leave the right ones. If I took two, that would be stealing."], ["Norb", "And one?"], [HER, "One's a sample."],
		["Norb", "There's seven shoes here."], [HER, "There's a boot, a clog, three slippers and a child's roller skate. None of them's a seven and a half."], [HER, "And whatever THIS is."], ["Norb", "That's my sandal. My mother ordered it. It's got ARCH SUPPORT."]])
	var i := clampi(await g.ask(["Try it on", "I'd like it back", "What's the house like?"]), 0, 2)
	g.hush()
	await g.talk([[[HER, "I couldn't. I've got buyers at four. I've got a BLAZER on."]], [[HER, "Of course. Absolutely. Can I only just..."]], [[HER, "It's a lovely house. It's got a drain out front. We've met."]]][i])
	g.ui.fade(1.0, 0.4)
	await g.wait(0.7)
	g.ui.fade(0.0, 0.5)
	await g.talk([[HER, "..."], [HER, "Oh."], [HER, "Oh, that's like standing on a rug."], ["Norb", "It's the cork."], [HER, "Who are they? The buyers. Are they here? I feel like I could TALK to them."], ["Norb", "They're in the driveway. They're looking at your feet."],
		[HER, "Good."]])
	g.ui.fade(1.0, 0.5)
	await g.wait(0.9)
	Sound.play("win", -8.0)
	g.ui.fade(0.0, 0.7)
	await g.talk([[HER, "SOLD! They said I seemed very grounded!"], ["Norb", "And the other shoes?"], [HER, "Trevor's driving them all home after supper. With a note. I've put \"INSPECTED\"."], [HER, "Here's yours. And that's your share. You were half of the outfit."]])
	await g.ui.fade(1.0, 0.4) # she's off to the next one, and nobody sees her fold up the signs
	for gone: String in [CAR, "sd_le_s0", "sd_le_s1", "sd_le_s2"]: g.place.remove(gone)
	Walks.let_go(g.place, HER)
	await g.wait(0.3)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 21 + Chase.bonus(SIDE.id), "It's a commission. On a house")
	people(g.place)
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if not kind.begins_with("sd_le_"): return false
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	m.size = Vector3.ZERO
	match kind:
		MAT:
			m.swept(Vector3.ZERO, 1.1, 0.8)
			m.box(v.call(0, 0.02, 0), v.call(0.8, 0.03, 0.5), Color("8a6a44"))
			_shoe(m, v.call(0.16, 0.04, 0), Color("8a5a34"), 0)
		"sd_le_sign":
			m.size = v.call(0.5, 1.2, 0.2)
			for x: float in [-0.3, 0.3]: m.bar(v.call(x, 0, 0), v.call(x, 1.25, 0), 0.02, Color("e8e4dc"))
			m.box(v.call(0, 0.9, 0), v.call(0.74, 0.66, 0.03), Color("c84a5a")).box(v.call(0, 0.8, 0.018), v.call(0.68, 0.4, 0.01), Color("f6f0e4"))
			m.say(v.call(0, 1.13, 0.02), Vector3.ZERO, "OPEN HOUSE", 0.1, Color("f6f0e4"))
			m.ball(v.call(0, 0.82, 0.03), v.call(0.11, 0.13, 0.02), Color("c88a66")).ball(v.call(0, 0.92, 0.025), v.call(0.13, 0.08, 0.02), Color("3a2620")).box(v.call(0, 0.77, 0.052), v.call(0.12, 0.035, 0.008), Color.WHITE)
			for x: float in [-0.045, 0.045]: m.ball(v.call(x, 0.85, 0.05), v.call(0.012, 0.016, 0.008), Color("1a1618"))
		CAR:
			var c := Color("3aa0e0")
			m.soft(v.call(0, 0.13, 0), v.call(0.34, 0.12, 0.56), 0.05, c, 0, 0.15).box(v.call(0, 0.13, 0.285), v.call(0.2, 0.05, 0.01), Color("fff2b8"), 0, 1.4)
			for x: float in [-0.17, 0.17]: for z: float in [-0.17, 0.18]: m.at(v.call(x, 0.08, z), v.call(0, 0, 90)).cyl(v.call(0, -0.035, 0), 0.08, 0.08, 0.07, Color("26262a"), 0, 0, 10).at()
			m.bar(v.call(-0.13, 0.18, -0.24), v.call(-0.16, 0.82, -0.3), 0.007, Color("c4c8d0")).ball(v.call(-0.16, 0.83, -0.3), v.call(0.025, 0.025, 0.025), Color("ff6a3a"), 0, 1.0)
			var cs := ["8a5a34", "3a6a3a", "d85a7a", "e8e0d0", "4a4a8a", "e0a830", "a83a34"]
			for i in int(o.get("n", 1)): _shoe(m, v.call(0.07 * (1 if i % 2 else -1) if int(o.get("n", 1)) > 1 else 0.0, 0.2 + (i / 2) * 0.085, 0.0 + 0.03 * (i % 3)), Color(cs[i]), i)
		_: return false
	return true


static func _shoe(m: Kit.Mesher, at: Vector3, c: Color, i: int) -> void:
	m.soft(at + Vector3(0, 0.015, 0), Vector3(0.12, 0.035, 0.32), 0.017, c.darkened(0.35))
	if i == 0: # his: two straps
		for z: float in [-0.02, 0.09]: m.box(at + Vector3(0, 0.06, z), Vector3(0.125, 0.045, 0.045), c)
	else: m.soft(at + Vector3(0, 0.055, 0.05), Vector3(0.12, 0.08, 0.2), 0.035, c).soft(at + Vector3(0, 0.06, -0.1), Vector3(0.11, 0.09, 0.09), 0.03, c)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the left one, " + t)
	var s := g.story
	var was := Settings.level
	await g.go("pudding", "porch")
	g.ui.fade(0.0, 0.0)
	var p := g.place
	Bike.box()["built"] = true
	for i in 3:
		if p.nearest_free(STOPS[i]).distance_to(STOPS[i]) > 1.5: bad.call("there's no room for sign %d" % i)
		if p.path(p.nearest_free(p.spots.porch), p.nearest_free(STOPS[i])).is_empty(): bad.call("he can't get to sign %d" % i)
	for level in 4:
		Settings.level = level
		G.extra.erase("sides")
		g.set_hour(10.0, true)
		G.hour = 10.0
		Sides.put(SIDE.id, Sides.WAITING)
		people(p)
		if p.path(p.nearest_free(p.spots.porch), p.things[MAT].at).is_empty(): bad.call("he can't get to the mat")
		await use(s, MAT)
		if not p.things.has(CAR): return bad.call("there's no car")
		if Bike.on: Bike.get_off(g)
		var near := func() -> void:
			if Bike.on: Bike.get_off(g)
			g.norb.position = p.nearest_free(p.things[CAR].node.position + Vector3(3, 0, 0))
			Bike._put_at(p, g.norb.position, 0.0)
			Bike._show(p)
			Bike.get_on(g)
			tick(g, 0.0)
		near.call()
		if not Chase.on(): return bad.call("it doesn't go")
		if level == 2: # he stops for something halfway
			Chase.play(g, 0.97, 12.0)
			Chase.play(g, 0.0, 60.0)
			if Chase.on() or Chase.lost(SIDE.id) != 1: bad.call("it can't be lost")
			if note().hint.find("corner") < 0: bad.call("nobody knows where it is")
			near.call()
			if not Chase.on(): return bad.call("it doesn't go on")
		var took := Chase.play(g, 0.8)
		print("  level %d: there in %.0f seconds" % [level, took])
		if took < 0.0 or not there() or not p.folk.has(HER): return bad.call("he can't follow it on level %d" % level)
		if Bike.on: Bike.get_off(g)
		await first(s, "@" + HER)
		if Sides.at(SIDE.id) != Sides.DONE or Walks.taken.has(HER) or p.things.has(CAR): bad.call("it isn't over")
	Settings.level = was
	if g.busy != 0: bad.call("he's stuck")
	G.extra.erase("sides")
	print("ROBOT sold")

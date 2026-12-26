class_name IceCream
extends RefCounted
## The ice cream truck. In the warm part of the year, on a warm afternoon, it comes around, and he hears it before he sees it. It pulls
## over for him if he's close, waits a bit, and goes on. It's a car like any other (see Traffic.send), with a hatch while it's stopped.
## Extras.box("lf_cream"): "had" {which: how many}

const PRICE := 2
const WAITS := 15.0 # seconds at the curb, and then there are other streets
const TUNE := [0, 4, 7, 12, 11, 7, 9, 7, -99, 5, 9, 12, 9, 7, 4, 2, 0, -99, -99, -99, -99, -99, -99] # half steps up from the lowest, one a beat
const NAMES := {"Ice Cream Driver": "ffc0d8"}
const LOOKS := {"Ice Cream Driver": {"skin": "8a5a42", "hair": "e8e4dc", "hair_style": "short", "beard": "tache", "top": "f4f4f0", "tie": "f08aa0", "legs": "f4f4f0", "hat": "cap", "hat_c": "f08aa0", "belly": 0.5}}
const KEEPS := ["lf_cream"]
const MEDALS := {"lf_cream": ["The Whole Side Of The Truck", "Twelve pictures. I've eaten every picture.", "Try all twelve things the ice cream truck sells."]}
const FACTS := ["An ice cream truck has to stop playing when it stops moving. It's the LAW, in some places. I could name some people.", "Brain freeze isn't in your brain. It's in the roof of your mouth. The roof just tells on you.",
	["@Ice Cream Driver", "The first ice cream on a stick was an accident. An eleven year old left his drink on the porch. He waited EIGHTEEN YEARS to tell anybody."]]
## On the side of the truck: [what it is, what Norb says about it]
const SELLS := [["Orange On A Stick", "It's cold, it's orange, and it's got a handle. That's good engineering."], ["The Rocket", "Three stages. Red, white and blue. I've reached the second stage. We're go for blue."], ["Fudge Bar", "This is a very serious one. You don't talk during a fudge bar."],
	["Ice Cream Sandwich", "Two hands. Both sides at once. You've got to go around it like a clock."], ["Strawberry Crunch", "It's got a coat on. It's got a pink coat, and it's eighty degrees."], ["Lemon Ice", "My face shut. All of it. Like a drawer."],
	["Banana Bar", "It's bananas. It says so. For once somebody's just TELLING me."], ["The Face", "It's supposed to be a rabbit. One gumball's on the chin. He looks like he's seen the budget."], ["Cherry Twist", "It goes round and round. I had to turn my head. I've had a workout."],
	["Watermelon Slice", "The seeds are chocolate. They've put DECOY SEEDS in it. That's the best work I've seen all year."], ["The Double Stick", "It's meant for two people. You break it in half. ...I broke it in half."], ["Root Beer Float, Frozen", "They stopped it from floating. That's a lot of POWER for one freezer."]]
const SAYS := ["What'll it be, chief?", "Take your time. The freezer's in no rush.", "Afternoon! It's all cold.", "Two dollars, any picture you like.", "The pictures are bigger than the ice cream. I tell everybody."]
const NONE := ["No trouble. I come by again.", "Just looking's free, chief.", "I'll be around. That's the job."]
const COMING := ["That's the tune. Don't run. Nobody respects a man who runs. ...Walk fast.", "There's a truck, and it's playing music so that people come out. ...It's working.", "I know that tune. I don't know where it's coming from. My hand's already in my pocket. I've got two dollars.", "Listen. LISTEN. ...That's either ice cream, or a very cheerful emergency.", "Every kid in town just looked up. So did I. I looked up first.", "It plays the same nine notes. Nobody's ever heard the tenth. I'd need to keep up with it."]

static var _t := {}
static var _wait := 30.0
static var _beat := 0
static var _next := 0.0
static var _rounds := 0
static var _hold := false
static var _heard := -1


static func box() -> Dictionary: return Extras.box("lf_cream")
static func had() -> Dictionary: return box().get_or_add("had", {})
static func medal(id: String) -> bool: return id == "lf_cream" and had().size() >= SELLS.size()
static func left() -> Array:
	return [["The ice cream truck", had().size(), SELLS.size(), "It comes around on warm afternoons. Stand by the curb, and it stops.", "Somebody plays a tune in the street when it's warm"]] if Streets.STAGE > 0 else []


## From the end of spring till the first leaves come down. Without seasons.gd it's always summer.
static func warm() -> bool:
	if not ResourceLoader.exists("res://extras/seasons.gd"): return true
	var at: float = load("res://extras/seasons.gd").call("at")
	return at > 0.7 and at < 2.3
static func out_now() -> bool: return warm() and G.hour >= 12.0 and G.hour < 19.0


static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding" or Streets.STAGE < 1 or G.hero != "Norb": return
	if _t.is_empty() or _t.n == null or not is_instance_valid(_t.n) or _t.n.get_parent() != g.place:
		if not _t.is_empty():
			_wait = randf_range(200.0, 340.0) if _t.get("been", 0.0) > 0.0 else 12.0 # it never found him
			_t = {}
			g.place.remove("lf_cream")
		_wait -= dt
		if _wait > 0.0 or not out_now() or g.place.inside >= 0: return
		_wait = 8.0 # if there's no room for it just now
		_t = _start(g)
		if _t.is_empty(): return
		_t.top = 3.0
		_t.merge({"left": 0.0, "been": 0.0})
		_t.pick = func(c: Dictionary, l: Array) -> Dictionary: # toward him, till it's been
			if c.been > 0.0 or Game.me == null: return {}
			var best: Dictionary = {}
			var least := FAR_OFF
			for q: Dictionary in l:
				var k := _steps(Game.me, q)
				if k < least:
					least = k
					best = q
			return best
		return
	var n: Node3D = _t.n
	var far := n.position.distance_to(g.norb.position)
	if _t.get("halt", false):
		if not _hold: _t.left -= dt
		if _t.left <= 0.0 or far > 16.0: _go(g)
		return
	_sing(dt, far)
	if far < 30.0 and _heard != TownDays.day() and g.norb.talking <= 0.0 and g.busy == 0:
		_heard = TownDays.day()
		g.bark(Fresh.of(COMING))
	if _t.been == 0.0 and far < 10.0 and _clear(): _stop(g)


const FAR_OFF := 5

## How many corners there are between this stretch of road and him, going that way. FAR_OFF if it's no way to get to him.
static func _steps(g: Game, leg: Dictionary, from := 0.0) -> int:
	var me := Vector2(g.norb.position.x, g.norb.position.z)
	var at: Array = [leg]
	var out := {} # the roads out of each crossing
	for k: Dictionary in Traffic.legs(g.place): out.get_or_add(k.from, []).append(k)
	var been := {} # every one it's looked down: further on is never nearer
	for n in FAR_OFF:
		var on: Array = []
		for q: Dictionary in at:
			var a: Vector2 = q.a + q.d * from
			if Geometry2D.get_closest_point_to_segment(me, a, q.b).distance_to(me) < 8.0 and (me - a).dot(q.d) > 0.0: return n
			for k: Dictionary in out.get(q.to, []) if q.to >= 0 else []:
				if k.d.dot(q.d) <= -0.5 or been.has([k.from, k.to, k.a]): continue
				been[[k.from, k.to, k.a]] = true
				on.append(k)
		at = on
		from = 0.0
	return FAR_OFF


## Out of his sight, on a street that leads to him.
static func _start(g: Game) -> Dictionary:
	var best: Array = []
	var least := FAR_OFF
	for i in 6:
		var q := Traffic._somewhere(g)
		var k := FAR_OFF if q.is_empty() else _steps(g, q[0], q[1])
		if k < least:
			least = k
			best = q
	return {} if best.is_empty() else Traffic.start(g, best[0], best[1], "lf_cream", {"c": "f4ece0"})


## Not on a crossing, nor so near one that it'd be in anybody's way.
static func _clear() -> bool:
	return _t.v < 3.2 and _t.gates.all(func(k: Dictionary) -> bool: return k.at - _t.i > 6.0) and not _t.get("ends", false)


static func _stop(g: Game) -> void:
	_t.halt = true
	_t.left = WAITS
	_t.been = 1.0
	var d := Vector3(_t.n.basis.z.x, 0, _t.n.basis.z.z).normalized()
	var at: Vector3 = _t.n.position + Vector3(-d.z, 0, d.x) * 1.3 # the curb's on its right
	g.place.put("lf_slot", at.x, at.z, 0, {}, {"id": "lf_cream", "name": "Ice cream", "reach": 2.3, "free": true})
	if not g.robot: Sound.play("bell", -8.0)


static func _go(g: Game) -> void:
	_t.halt = false
	g.place.remove("lf_cream")


static func _sing(dt: float, far: float) -> void:
	if far < 44.0 and _next < 1.0: Sound.aside(1.2 - far / 40.0) # or there are two tunes on at once
	_next -= dt
	if _next > 0.0: return
	_next = 0.27
	_beat = (_beat + 1) % TUNE.size()
	if _beat == 0:
		_rounds += 1
		if _rounds > 2: # it's eight notes. Nobody could stand it all afternoon
			_rounds = 0
			_next = 16.0
			_beat = -1
			return
	if TUNE[_beat] > -99 and far < 44.0 and Game.me and not Game.me.robot: Sound.play("cn_pin", -10.0 - far * 0.42, pow(2.0, TUNE[_beat] / 12.0))


static func verb(id: String) -> String: return "Look at the pictures" if id == "lf_cream" else ""


## Three to pick from, and the ones he hasn't tried come first.
static func today() -> Array:
	var l := range(SELLS.size())
	var d := TownDays.day()
	l.sort_custom(func(a: int, b: int) -> bool: return hash([a, d]) < hash([b, d]))
	var new := l.filter(func(i: int) -> bool: return not had().has(str(i)))
	return (new + l.filter(func(i: int) -> bool: return not i in new)).slice(0, 3)


static func use(s: Story, id: String) -> bool:
	if id != "lf_cream": return false
	var g := s.g
	_hold = true
	var l := today()
	var i := await Shops.pick(g, ["Ice Cream Driver", "%s (Norb's got $%d.)" % [Fresh.of(SAYS), Purse.cash()]], l.map(func(k: int) -> String: return "%s: $%d" % [SELLS[k][0], PRICE]), "(Just look at the pictures)")
	if i < 0: await g.talk([["Ice Cream Driver", Fresh.of(NONE)]])
	elif not Purse.spend(PRICE):
		Sound.play("bonk", -8.0)
		await g.talk([["Ice Cream Driver", "It's two dollars, chief. I'd let it slide, but it'd melt on the way."]])
	else:
		var k := str(l[i])
		had()[k] = int(had().get(k, 0)) + 1
		if had()[k] == 1: g.ui.toast(SELLS[l[i]][0], "%d of the %d on the side of the truck." % [had().size(), SELLS.size()], Color("ffc0d8"))
		G.fizz = minf(1.0, G.fizz + 0.2)
		Eats.had(g, SELLS[l[i]][1])
		G.save()
	_hold = false
	if not _t.is_empty(): _t.left = minf(_t.left, 4.0)
	return true


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "lf_cream": return false
	m.size = Vector3.ZERO
	var c := Color("f4ece0")
	var pink := Color("f08aa0")
	Traffic._wheels(m, 1.35, 0.35)
	m.soft(Vector3(0, 1.5, -0.45), Vector3(1.8, 2.0, 3.1), 0.12, c).box(Vector3(0, 0.76, -0.45), Vector3(1.84, 0.28, 3.1), pink)
	m.soft(Vector3(0, 1.0, 1.5), Vector3(1.74, 1.1, 1.1), 0.16, c).box(Vector3(0, 1.72, 1.14), Vector3(1.5, 0.56, 0.08), Color("3a5060"))
	for x: float in [-1.0, 1.0]:
		m.box(Vector3(x * 0.91, 1.72, -0.5), Vector3(0.03, 0.74, 1.6), Color("ffe8b0"), 0, 0.7).box(Vector3(x * 1.0, 1.3, -0.5), Vector3(0.2, 0.05, 1.7), Color("8c9296"))
		for i in 6: m.at(Vector3(x * 1.08, 2.2, -1.3 + i * 0.32), Vector3(0, 0, x * -24)).box(Vector3.ZERO, Vector3(0.4, 0.04, 0.32), pink if i % 2 else c).at()
		m.say(Vector3(x * 0.96, 0.98, -0.5), Vector3(0, 90 * x, 0), "ICE CREAM", 0.3, Color("d84a6a"))
	m.cyl(Vector3(0, 2.5, -0.45), 0.08, 0.3, 0.72, Color("d8a050"), 0, 0, 12)
	for i in 3: m.ball(Vector3(0, 3.28 + i * 0.17, -0.45), Vector3(0.36 - i * 0.1, 0.16, 0.36 - i * 0.1), Color("ffb0c0") if i % 2 else Color("fff0e0"), 0, 0.2, 5, 12)
	Traffic._lights(m)
	return true


static func robot(g: Game) -> void:
	for q: Array in SELLS:
		if q[1].length() > 120: push_error("ROBOT FAILED: too long: " + q[1])
	if Streets.STAGE < 1: return
	box().clear()
	await g.go("pudding", "porch")
	g.set_hour(14.0, true)
	var stops := 0
	for at: Vector3 in [Vector3(20, 0, 94.6), Vector3(-60, 0, 100), Vector3(200, 0, 99)]:
		g.norb.position = g.place.nearest_free(at)
		Traffic.clear(g)
		_t = {}
		_wait = 0.0
		var got := false
		for i in 30 * 300: # it goes by what else is on the road, and one time in ten it takes more than two and a half minutes
			Traffic.tick(g, 1.0 / 30.0)
			tick(g, 1.0 / 30.0)
			if g.place.things.has("lf_cream"):
				got = true
				break
		if not got: continue
		stops += 1
		if g.place.path(g.norb.position, g.place.nearest_free(g.place.things.lf_cream.at)).is_empty(): push_error("ROBOT FAILED: he can't get to the hatch")
		for i in 30 * 22:
			Traffic.tick(g, 1.0 / 30.0)
			tick(g, 1.0 / 30.0)
		if g.place.things.has("lf_cream"): push_error("ROBOT FAILED: it's still there")
	if stops < 2: push_error("ROBOT FAILED: it only stopped %d times" % stops)
	for i in SELLS.size():
		Purse.earn(g, PRICE)
		s_right(g)
		await g.story.use("lf_cream")
	if had().size() < SELLS.size() - 1: push_error("ROBOT FAILED: %d kinds after buying %d" % [had().size(), SELLS.size()])
	print("LF: the truck stopped %d times, %d kinds" % [stops, had().size()])


static func s_right(g: Game) -> void: g.story.right = 0

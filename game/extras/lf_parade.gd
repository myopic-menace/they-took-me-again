class_name TownParade
extends RefCounted
## The town's parade. Every sixth day, from one till three, it comes down Gravy Boulevard, downtown: six people and two floats, and
## somebody on the first one is throwing candy. It keeps to the cars' side of the road, going west, and stops for whoever's in front of it.
## It only exists near him. The floats are in life.cars, so that cars and people look out for them, but it's this that moves them.
## Extras.box("lf_parade"): "n" how many he's seen, "candy" how much he's caught

const OPEN := [13.0, 15.0]
const PACE := 1.15
const FROM := 124.0 # downtown, from the old town's side to where it stops
const TILL := 330.0
const LONG_ := 30.0 # from the first one to the last
const BUCKET := 16 # and then the bucket's empty, and all that's left is the tuba
const NEED := 25
const MEDALS := {"lf_parade": ["Will March For Candy", "Twenty five pieces. I didn't push. I was very well positioned.", "Catch twenty five pieces of candy at the parade."]}
const FACTS := ["Whoever's at the back of a parade has got the hardest job. He's seen what's been through.", "A tuba's eighteen feet long, if you straighten it out. They don't want you to straighten it out.", "They used to let the big parade balloons GO at the end. Just let them go. One of them met an airplane."]
const KEEPS := ["lf_parade"]
## Who's in it: [how far behind the first, how far to the side, what they've got, how they look]
const WHO := [
	[0.0, 0.0, "stick", {"skin": "c88a68", "hair": "2a2020", "hair_style": "short", "beard": "tache", "top": "c83a3a", "coat": "c83a3a", "legs": "f4f0e8", "hat": "tophat", "hat_c": "c83a3a", "belly": 0.3, "tall": 1.08}],
	[1.9, 0.0, "banner", {"skin": "f0c8a8", "hair": "c86a3a", "hair_style": "pony", "top": "3a5ac8", "legs": "f4f0e8", "shoes": "f0f0f0", "tall": 0.9}],
	[3.6, 0.0, "", {"skin": "7a4e38", "hair": "1e1a1a", "hair_style": "afro", "top": "3a5ac8", "legs": "f4f0e8", "shoes": "f0f0f0", "tall": 0.9}],
	[5.0, -0.6, "tuba", {"skin": "e0b090", "hair": "8a5a30", "hair_style": "neck", "top": "c83a3a", "legs": "f4f0e8", "hat": "cap", "hat_c": "c83a3a", "belly": 0.6}],
	[5.2, 0.65, "drum", {"skin": "a8704e", "hair": "2a2022", "hair_style": "bun", "glasses": "2a2a2a", "top": "c83a3a", "legs": "f4f0e8", "hat": "cap", "hat_c": "c83a3a", "tall": 0.95}],
	[24.6, 0.0, "broom", {"skin": "ecc4a4", "hair": "d8d8d4", "hair_style": "ring", "top": "f0a030", "legs": "5a5a62", "belly": 0.3, "tall": 0.97}]]
const FLOATS := [[10.4, "pudding"], [17.8, "hat"]]
const SAID := ["That's a tuba. You don't bring a tuba unless you want to cover up a noise.", "It's a parade. Everybody's looking at the road. So who's watching the bank?", "They've closed a whole street, and nobody's said what it's for. I'm going to stand here and find out. With my hands open.", "There's a man twirling a stick. He's looking straight ahead. He doesn't know where the stick is. He's just got to believe.", "Everybody's waving at everybody. Nobody knows anybody. It's working anyway.", "It's going about two miles an hour. That's my speed. I could be IN this."]
const SAID_HAT := ["It's a hat. It's a hat the size of a car. I've never felt so... REPRESENTED.", "They built a giant hat. MY kind of hat. That's either an honor, or it's a trap. I'd still get in it."]
const CATCH := ["Got one. Butterscotch. That's a vote winner.", "That's mine. I made eye contact with it.", "There was a child. He had plenty. I checked.", "Peppermint. It's hard, it's loud, and it lasts. That's a good agent.", "It bounced off the hat. It still counts."]

static var _on := {} # {"p": the place, "x": how far the first one's got, "z", "folk", "floats", "throw", "beat", "held"}
static var _wait := 6.0
static var _candy: Array = [] # {"n", "t"}


static func box() -> Dictionary: return Extras.box("lf_parade")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "lf_parade" and num("candy") >= NEED
static func there() -> bool: return Streets.STAGE > 1
static func left() -> Array: return [["Parade candy", mini(num("candy"), NEED), NEED, "Every so often, after lunch, there's a tuba downtown. Stand on Gravy Boulevard, and look up.", "There's a drum major in this town, and he's practicing"]] if there() else []
static func day() -> bool: return TownDays.day() % 6 == 3 and G.hour >= OPEN[0] and G.hour < OPEN[1]
static func road() -> float: return Streets.ROWS.g[1]


## No more cars turn up near it, while it's going by.
static func no_cars(p: Place, at: Vector3) -> bool: return not _on.is_empty() and _on.p == p and absf(at.z - _on.z) < 30.0


static func tick(g: Game, dt: float) -> void:
	if not _on.is_empty() and _on.p != g.place: _stop(g) # he's left town. The town stays as he left it, so it has to go now
	if g.place.key != "pudding" or not there() or G.hero != "Norb":
		return
	if _on.is_empty() or not is_instance_valid(_on.p) or _on.p != g.place:
		_on = {}
		_candy.clear()
		_wait -= dt
		if _wait > 0.0: return
		_wait = 4.0
		if day() and g.place.inside < 0: _start(g)
	_pick_up(g, dt)


static func _start(g: Game) -> void:
	var p := g.place
	var me := g.norb.position
	var z := road() + 1.0
	if me.x < FROM or me.x > TILL or absf(me.z - z) > 24.0: return
	var x := me.x + 30.0
	if not Traffic.out_of_sight(g, Vector3(x, 0, z), 40.0): x += 8.0
	if not Traffic.out_of_sight(g, Vector3(x, 0, z), 40.0): return
	if g.life.cars.any(func(c: Dictionary) -> bool: return c.n != null and absf(c.n.position.z - z) < 1.2 and c.n.position.x > x - 6.0 and c.n.position.x < x + LONG_ + 8.0): return
	_on = {"p": p, "x": x, "z": z, "folk": [], "floats": [], "throw": 3.0, "beat": 0.0, "step": 0, "held": 0.0, "left": BUCKET, "moved": false, "said": false, "hat": false}
	for i in WHO.size():
		var q := Person.make("Parade %d" % i, WHO[i][3])
		p.add_child(q)
		_hold(q, WHO[i][2])
		_on.folk.append(q)
	for f: Array in FLOATS:
		var n := Kit.prop("lf_float", {"of": f[1]})
		p.add_child(n)
		var c := {"n": n, "v": 0.0, "why": "parade", "in": 0.0, "off": f[0]}
		_on.floats.append(c)
		g.life.cars.append(c)
	_place(g, 0.0)
	box().n = num("n") + 1


static func _stop(g: Game) -> void:
	for q: Person in _on.folk: if is_instance_valid(q): q.queue_free()
	for c: Dictionary in _on.floats:
		g.life.cars.erase(c)
		if is_instance_valid(c.n): c.n.queue_free()
	for q: Dictionary in _candy: if g.place != _on.p and is_instance_valid(q.n): q.n.queue_free()
	if g.place != _on.p: _candy.clear()
	Traffic.more_folk = PackedVector2Array()
	_on = {}
	_wait = 150.0 # and then it comes around again


## Called by Traffic.tick, so that it doesn't freeze while he's talking.
static func step(g: Game, dt: float) -> void:
	if _on.is_empty(): return
	if not is_instance_valid(_on.p) or _on.p != g.place or _on.floats.any(func(c: Dictionary) -> bool: return not is_instance_valid(c.n)): # he's been out of town: life.fill() has had the floats
		_stop(g)
		return
	var me := g.norb.position
	var room := true
	if absf(me.z - _on.z) < 1.5 + (0.3 if _on.held > 0.0 else 0.0): # right in front of one of them
		for k: float in WHO.map(func(q: Array) -> float: return q[0]) + FLOATS.map(func(q: Array) -> float: return q[0] - 2.1):
			var off: float = _on.x + k - me.x
			if off > 0.0 and off < 1.5:
				room = false
				if _on.held > 7.0 and g.busy == 0: # it's a hundred and fifty pounds of tuba, and it isn't going around
					g.norb.position = g.place.slide(me, Vector3(0, 0, (-1.0 if me.z < _on.z + 0.4 else 1.0) * dt * 1.6))
					if not _on.moved and g.norb.talking <= 0.0:
						_on.moved = true
						g.bark("All right. I'm moving. I'm being moved. By music.")
	for c: Dictionary in g.life.cars: # a car that hasn't got out of the way yet
		if c.has("lf") and c.n != null and is_instance_valid(c.n) and absf(c.n.position.z - _on.z) < 2.6:
			for k: float in [0.0, FLOATS[0][0] - 2.1, FLOATS[1][0] - 2.1]:
				if _on.x + k - c.n.position.x > 0.0 and _on.x + k - c.n.position.x < 3.6: room = false
	for w: Dictionary in Walks._out: # and somebody who's halfway across
		if is_instance_valid(w.p) and absf(w.p.position.z - _on.z) < 1.3:
			for k: float in [0.0, FLOATS[0][0] - 2.1, FLOATS[1][0] - 2.1]:
				if _on.x + k - w.p.position.x > 0.0 and _on.x + k - w.p.position.x < 1.3: room = false
	_on.held = 0.0 if room else _on.held + dt
	_place(g, PACE * dt if room else 0.0)
	for c: Dictionary in _on.floats: Traffic._push(g, c, dt)
	if g.place.inside < 0: _noise(g, dt, room)
	if _on.x + LONG_ < me.x - 24.0 and Traffic.out_of_sight(g, Vector3(_on.x + LONG_ - 4.0, 0, _on.z), 60.0) or _on.x > me.x + 90.0 or _on.x + LONG_ < me.x - 60.0 or absf(me.z - _on.z) > 70.0 or _on.x + LONG_ < g.place.x0 - 2.0: _stop(g)


static func _place(g: Game, by: float) -> void:
	_on.x -= by
	var l := PackedVector2Array()
	for i in WHO.size():
		var q: Person = _on.folk[i]
		q.position = Vector3(_on.x + WHO[i][0], 0, _on.z + WHO[i][1])
		q.turn(-PI / 2.0)
		q.speed = PACE if by > 0.0 else 0.0
		q.visible = g.place.inside < 0 or g.place.seen(q.position)
		l.append(Vector2(q.position.x, q.position.z))
	Traffic.more_folk = l
	for c: Dictionary in _on.floats:
		c.n.position = Vector3(_on.x + c.off, 0, _on.z)
		c.n.rotation.y = -PI / 2.0
		c.n.visible = g.place.inside < 0 or g.place.seen(c.n.position)
		c.v = PACE if by > 0.0 else 0.0


## Oom, pah, and somebody up on the pudding with a bucket.
static func _noise(g: Game, dt: float, going: bool) -> void:
	var me := g.norb.position
	var far := Vector2(_on.x + 5.0 - me.x, _on.z - me.z).length()
	_on.beat -= dt
	if _on.beat <= 0.0:
		_on.beat = 0.42
		_on.step += 1
		if far < 40.0 and not g.robot:
			Sound.aside(1.2 - far / 40.0)
			var i: int = _on.step % 8
			var at := Vector3(_on.x + 5.0, 0, _on.z)
			if i % 2 == 0: Sound.from(at, "bassnote", -9.0 - far * 0.4, [1.0, 0.75, 1.0, 0.84][i / 2])
			Sound.from(at, "thump", (-13.0 if i % 2 == 0 else -19.0) - far * 0.4, 1.3)
	if g.busy > 0: return
	if not _on.said and far < 18.0 and g.norb.talking <= 0.0:
		_on.said = true
		g.bark(Fresh.of(SAID))
	var hat: Node3D = _on.floats[1].n
	if _on.said and not _on.hat and hat.position.distance_to(me) < 8.0 and g.norb.talking <= 0.0:
		_on.hat = true
		g.bark(Fresh.of(SAID_HAT))
	_on.throw -= dt
	var from: Vector3 = _on.floats[0].n.position
	if _on.throw <= 0.0 and from.distance_to(me) < 13.0 and going and _candy.size() < 6 and _on.left > 0:
		_on.left -= 1
		_on.throw = randf_range(0.8, 1.7)
		for i in 6:
			var at := me + Vector3(randf_range(-3.6, 1.6), 0, randf_range(-2.6, 2.6))
			if absf(at.z - _on.z) < 1.8 or g.place.hits(at, 0.35) or g.place.room_of(at) >= 0 or at.distance_to(me) < 1.1: continue
			_throw(g, from + Vector3(0, 2.3, 0), at)
			break


static func _throw(g: Game, from: Vector3, at: Vector3) -> void:
	var n := Kit.prop("lf_candy", {"c": ["e84a6a", "f0b030", "5ab860", "5a8ae8"].pick_random()})
	g.place.add_child(n)
	n.position = from
	var w := n.create_tween()
	w.tween_method(func(k: float) -> void: n.position = from.lerp(at + Vector3(0, 0.12, 0), k) + Vector3(0, sin(k * PI) * 1.4, 0), 0.0, 1.0, 0.9)
	_candy.append({"n": n, "t": 0.0})


static func _pick_up(g: Game, dt: float) -> void:
	for i in range(_candy.size() - 1, -1, -1):
		var q: Dictionary = _candy[i]
		q.t += dt
		if not is_instance_valid(q.n):
			_candy.remove_at(i)
			continue
		var got: bool = q.t > 0.5 and Vector2(q.n.position.x - g.norb.position.x, q.n.position.z - g.norb.position.z).length() < 0.85
		if not got and q.t < 12.0: continue
		q.n.queue_free()
		_candy.remove_at(i)
		if not got: continue
		var n := num("candy") + 1
		box().candy = n
		G.fizz = minf(1.0, G.fizz + 0.03)
		Sound.play("pop", -8.0, 1.0 + (n % 5) * 0.08)
		if n % 6 == 1 and g.norb.talking <= 0.0: g.bark(Fresh.of(CATCH))


static func _hold(q: Person, what: String) -> void:
	var m := Kit.Mesher.new()
	var brass := Color("e0b040")
	match what:
		"stick": m.bar(Vector3(0.36, 0.5, 0.2), Vector3(0.36, 1.9, 0.24), 0.02, Color("f0ece0")).ball(Vector3(0.36, 1.95, 0.24), Vector3(0.08, 0.08, 0.08), brass, 0, 0.2, 5, 9)
		"banner": q.add_child(Kit.prop("lf_banner"))
		"tuba": m.cyl(Vector3(0.2, 1.5, 0.1), 0.3, 0.12, 0.42, brass, 0, 0.1, 14).cyl(Vector3(0.2, 1.91, 0.1), 0.24, 0.24, 0.02, brass.darkened(0.5), 0, 0, 14).cyl(Vector3(0.2, 0.86, 0.22), 0.11, 0.11, 0.66, brass, 0, 0.1, 10).ball(Vector3(0.2, 0.86, 0.22), Vector3(0.2, 0.14, 0.14), brass, 0, 0.1, 5, 10)
		"drum": m.at(Vector3(0, 0.98, 0.42), Vector3(90, 0, 0)).cyl(Vector3(0, -0.16, 0), 0.34, 0.34, 0.32, Color("f4f0e8"), 0, 0, 16).cyl(Vector3(0, -0.18, 0), 0.35, 0.35, 0.05, Color("c83a3a"), 0, 0, 16).cyl(Vector3(0, 0.13, 0), 0.35, 0.35, 0.05, Color("c83a3a"), 0, 0, 16).at()
		"broom": m.bar(Vector3(0.3, 0.12, 0.55), Vector3(0.24, 1.4, 0.2), 0.02, Color("a8804e")).box(Vector3(0.3, 0.08, 0.58), Vector3(0.6, 0.14, 0.1), Color("d8b860"))
	if not m.v.is_empty(): q.add_child(Kit.show(m.done()))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"lf_candy":
			m.size = Vector3.ZERO
			var c := Color(o.get("c", "e84a6a"))
			m.ball(Vector3(0, 0.08, 0), Vector3(0.12, 0.1, 0.1), c, 0, 0.5, 5, 8)
			for x: float in [-0.17, 0.17]: m.box(Vector3(x, 0.08, 0), Vector3(0.1, 0.03, 0.14), c.lightened(0.4), 0, 0.4)
		"lf_banner": # along the side of them, where it can be read
			m.size = Vector3.ZERO
			for z: float in [0.25, -1.75]: m.bar(Vector3(0.3, 0.85, z), Vector3(0.3, 2.75, z), 0.02, Color("8a6a44"))
			m.box(Vector3(0.3, 2.42, -0.75), Vector3(0.02, 0.66, 2.1), Color("f8ecc8")).say(Vector3(0.315, 2.42, -0.75), Vector3(0, 90, 0), "PUDDING", 0.46, Color("8a4a2a"))
		"lf_float":
			m.size = Vector3.ZERO
			var pudding: bool = o.get("of", "") == "pudding"
			var c := Color("d84a6a") if pudding else Color("3a6ac8")
			m.box(Vector3(0, 0.45, 0), Vector3(1.76, 0.62, 4.1), c).box(Vector3(0, 0.78, 0), Vector3(1.8, 0.06, 4.14), Color("f8ecc8"))
			for i in 9: # all the way around, a skirt
				for x: float in [-0.9, 0.9]: m.ball(Vector3(x, 0.72, -1.85 + i * 0.46), Vector3(0.05, 0.11, 0.2), Color("f8ecc8"), 0, 0, 4, 8)
			for x: float in [-0.5, 0.0, 0.5]:
				for z: float in [-2.07, 2.07]: m.ball(Vector3(x, 0.72, z), Vector3(0.22, 0.11, 0.05), Color("f8ecc8"), 0, 0, 4, 8)
			for x: float in [-0.72, 0.72]:
				for z: float in [-1.85, 1.85]: m.bar(Vector3(x, 0.8, z), Vector3(x, 1.2, z), 0.02, Color("f0ece0")).ball(Vector3(x, 1.26, z), Vector3(0.09, 0.09, 0.09), Color("ffd84a"), 0, 0.8, 5, 8)
			if pudding: # it's a pudding. It's what it says on the banner
				m.cyl(Vector3(0, 0.8, 0.35), 0.84, 0.6, 0.32, Color("f0ece4"), 0, 0, 18).cyl(Vector3(0, 1.1, 0.35), 0.55, 0.74, 0.72, Color("e8c070"), 0, 0.05, 18).cyl(Vector3(0, 1.78, 0.35), 0.58, 0.58, 0.1, Color("7a3e1c"), 0, 0.05, 18)
				for i in 7: m.ball(Vector3(cos(i * 0.9) * 0.56, 1.72 - (i % 3) * 0.09, 0.35 + sin(i * 0.9) * 0.56), Vector3(0.12, 0.2, 0.12), Color("7a3e1c"), 0, 0.05, 5, 8)
				m.ball(Vector3(0, 2.0, 0.35), Vector3(0.16, 0.16, 0.16), Color("d82a3a"), 0, 0.3, 6, 10).bar(Vector3(0, 2.12, 0.35), Vector3(0.08, 2.36, 0.35), 0.015, Color("4a7a3a"))
				# and whoever's got the bucket
				m.cyl(Vector3(0, 0.8, -1.25), 0.2, 0.24, 0.72, Color("5ab0b0"), 0, 0, 10).ball(Vector3(0, 1.74, -1.25), Vector3(0.17, 0.2, 0.17), Color("e0b090"), 0, 0, 6, 10).ball(Vector3(0, 1.86, -1.28), Vector3(0.19, 0.14, 0.19), Color("f0d060"), 0, 0, 5, 10)
				m.bar(Vector3(0.2, 1.42, -1.25), Vector3(0.52, 1.66, -1.1), 0.05, Color("5ab0b0")).cyl(Vector3(-0.34, 1.1, -1.1), 0.16, 0.12, 0.24, Color("a8aeb4"), 0, 0, 10)
			else: # his kind of hat
				var h := Color("5a2a34")
				m.cyl(Vector3(0, 0.84, 0), 0.86, 0.86, 0.09, h, 0, 0, 22).ball(Vector3(0, 0.92, 1.15), Vector3(0.5, 0.07, 0.55), h, 0, 0, 5, 12).ball(Vector3(0, 0.92, -1.15), Vector3(0.5, 0.07, 0.55), h, 0, 0, 5, 12)
				m.cyl(Vector3(0, 0.92, 0), 0.5, 0.62, 0.95, h.lightened(0.06), 0, 0, 20).cyl(Vector3(0, 0.93, 0), 0.625, 0.635, 0.22, Color("241a1e"), 0, 0, 20).box(Vector3(0, 1.88, 0), Vector3(0.2, 0.06, 0.8), h.darkened(0.35))
				m.at(Vector3(0.62, 1.3, 0), Vector3(0, 0, -14)).box(Vector3.ZERO, Vector3(0.03, 0.62, 0.2), Color("f0c040")).at()
		_: return false
	return true


static func robot(g: Game) -> void:
	if not there(): return
	box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	g.set_hour(13.5, true)
	TownDays.box().merge({"d": 3, "h": G.hour}, true)
	for x: float in [150.0, 210.0, 285.0]:
		if not _on.is_empty(): _stop(g)
		_wait = 0.0
		g.norb.position = p.nearest_free(Vector3(x, 0, road() - 1.0))
		var was := num("candy")
		var ran := 0.0
		var least := 99.0
		for i in 30 * 170:
			Traffic.tick(g, 1.0 / 30.0)
			tick(g, 1.0 / 30.0)
			if i % 30 == 0: await g.get_tree().process_frame
			if _on.is_empty():
				if ran > 0.0: break
				continue
			ran += 1.0 / 30.0
			least = minf(least, absf(_on.x - g.norb.position.x))
			for q: Dictionary in _candy: # he goes after them
				if q.t > 0.9:
					var d: Vector3 = (q.n.position - g.norb.position) * Vector3(1, 0, 1)
					g.norb.position = p.slide(g.norb.position, d.limit_length(0.1))
					break
		if ran < 40.0 or least > 1.0 or not _on.is_empty(): push_error("ROBOT FAILED: the parade at %s went on for %d seconds, and got within %.1f of him" % [x, ran, least])
		print("LF: a parade of %d seconds, %d pieces of candy" % [ran, num("candy") - was])
	if g.life.cars.any(func(c: Dictionary) -> bool: return c.has("off")): push_error("ROBOT FAILED: there's a float left over")
	if num("candy") < 6: push_error("ROBOT FAILED: hardly any candy")

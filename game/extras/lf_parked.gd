class_name Parked
extends RefCounted
## Cars that aren't going anywhere: in bays along the south side of the street, where the sidewalk goes round behind them. Which bays
## are full depends on the hour, and it's settled afresh each time he comes into town, so nothing appears while he's looking.
## Shops are busy by day and houses at night.

const BAY := 5.4 # metres to a car
const MOVE := ["bush", "bench"] # what's only there to look nice gives way to them
const PLENTY := 5 # more than this on one stretch, and there'd be no room in the frame for the ones that move
## Where somebody else has got something along the south side: the road, from x, to x. See noodle.gd and north.gd.
const KEPT := [[150, -68, 120], [178, -26, 120], [10, 147, 155], [10, 165, 171], [10, 202, 210], [10, 318, 326], [-18, 222, 230], [-18, 266, 275], [-18, 331, 337], [-46, 210, 218], [-46, 326, 334]]
const LINE := Color("b8b2a0")


static func street(p: Place) -> void:
	var used := {} # what the things are, which stays
	for q: Dictionary in p.things.values(): used[q.node] = true
	for n: Node3D in p._still.get_children(): # nobody leaves it in the middle of the road any more
		if n.get_meta("kind", "") == "car" and Roads.on_road(p, n.position) and not used.has(n):
			p.unblock(n)
			n.free()
	var net := Roads.net(p)
	var bays: Array = []
	for r: Dictionary in net.rows:
		var x: float = r.a + 8.0
		var dice := RandomNumberGenerator.new()
		dice.seed = hash(r.name) + 11
		while x < r.b - 8.0:
			if r.at == 38 and x > -8.0 and x < 112.0: x = 118.0 # the old town has its own ways of doing it
			var shops := busy(p, Vector3(x, 0, r.at))
			var many := dice.randi_range(2, 4) if shops else dice.randi_range(1, 2)
			var want := many if shops or dice.randf() < 0.45 else 0
			var had := 0
			for i in want:
				if not _room(p, net, used, x + i * BAY, r.at): break
				had += 1
			if had > 0:
				_pocket(p, used, x, r.at, had)
				for i in had: bays.append([x + (i + 0.5) * BAY, r.at + 5.05, shops, dice.randi()])
			x += maxf(had, 1) * BAY + (dice.randf_range(5.0, 11.0) if shops else dice.randf_range(12.0, 26.0))
	p.set_meta("lf_bays", bays)


## A street of shops, as against a street of people.
static func busy(p: Place, at: Vector3) -> bool:
	if not p.has_meta("lf_shops"):
		p.set_meta("lf_shops", Streets.lots().filter(func(q: Array) -> bool: return Streets.BUILDERS.has(q[1].get_slice(":", 0))).map(func(q: Array) -> Vector2i: return Streets.corner(q[0])))
	if at.x > 0.0 and at.x < 118.0 and at.z < 70.0: return p.key == "pudding"
	for c: Vector2i in p.get_meta("lf_shops"):
		if at.z - c.y > 0.0 and at.z - c.y < 20.0 and absf(at.x - c.x - 7.0) < 26.0: return true
	return false


## How many are parked near him.
static func near(p: Place, at: Vector3) -> int:
	return p.get_meta("lf_left", []).filter(func(n: Variant) -> bool: return is_instance_valid(n) and n.position.distance_squared_to(at) < 3600.0).size()


## Nothing there, and no corner too near to see round.
static func _room(p: Place, net: Dictionary, used: Dictionary, x: float, z: float) -> bool:
	for l: Dictionary in net.lanes:
		if x < l.at + 11.0 and x + BAY > l.at - 7.0: return false
	for q: Array in KEPT:
		if q[0] == int(z) and x + BAY + 2.0 > q[1] and x - 2.0 < q[2]: return false
	for i in range(floori(x), ceili(x + BAY) + 2): # and nothing right behind the last one, like a pole
		for j in range(4, 9):
			for b: Array in p.blocks.get(Vector2i(i, int(z) + j), []):
				if not b[1] is Node3D or not b[1].get_meta("kind", "") in MOVE or used.has(b[1]): return false
			if j < 8 and p.room_of(Vector3(i + 0.5, 0, z + j + 0.5)) >= 0: return false
	return true


static func _pocket(p: Place, used: Dictionary, x: float, z: float, n: int) -> void:
	var a := floori(x)
	var long := ceili(n * BAY) + 1
	p.ground(a, int(z) + 4, long, 2, Places.ROAD, 7)
	p.ground(a - 2, int(z) + 6, long + 4, 2, Places.WALK, 13)
	p.set_meta("lf_pockets", p.get_meta("lf_pockets", []) + [[a, a + long, z]])
	var gone := {}
	for i in range(a - 2, a + long + 2):
		for j in range(4, 9):
			for b: Array in p.blocks.get(Vector2i(i, int(z) + j), []):
				if b[1] is Node3D and b[1].get_meta("kind", "") in MOVE: gone[b[1]] = true
	for k: Node3D in gone:
		if used.has(k): continue
		p.unblock(k)
		k.free()
	for i in n + 1: p.put("lf_line", x + i * BAY, z + 5.0, 0, {}, {"free": true})


## Who's parked, this time. The engine works out where people can walk again right after this.
static func people(p: Place) -> void:
	if not p.has_meta("lf_bays"): return
	Traffic.legs(p) # while it's loading, rather than when the first car wants it
	var part := int(G.hour / 3.0)
	if p.get_meta("lf_part", -1) == part: return
	p.set_meta("lf_part", part)
	for n: Node in p.get_meta("lf_left", []):
		if is_instance_valid(n):
			p.unblock(n)
			n.queue_free()
	var l: Array = []
	var night: bool = G.hour >= 20.0 or G.hour < 7.0
	for q: Array in p.get_meta("lf_bays"):
		var full: float = (0.12 if night else 0.7) if q[2] else (0.75 if night else 0.35)
		var dice := absi(hash([q[3], part, int(G.seconds / 900.0)]))
		if dice % 100 >= full * 100: continue
		if l.filter(func(n: Node3D) -> bool: return Vector2(n.position.x, n.position.z).distance_to(Vector2(q[0], q[1])) < 75.0).size() >= PLENTY: continue
		var kind: String = ["car", "car", "car", "lf_pickup", "lf_van"][dice / 100 % 5]
		l.append(p.put(kind, q[0], q[1], 90, {"c": Traffic.PAINT[dice / 1000 % Traffic.PAINT.size()]}))
	p.set_meta("lf_left", l)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "lf_line": return false
	m.size = Vector3.ZERO
	m.box(Vector3(0, 0.006, 0), Vector3(0.1, 0.012, 1.9), LINE)
	return true


static func robot(g: Game) -> void:
	if Streets.STAGE < 1: return
	for h: float in [13.0, 23.0]:
		g.set_hour(h, true)
		await g.go("pudding", "porch")
		var p := g.place
		var l: Array = p.get_meta("lf_left")
		if l.is_empty(): push_error("ROBOT FAILED: nobody's parked at %s" % h)
		for q: Dictionary in Traffic.legs(p):
			if Traffic.blocked(p, q.a, q.b): push_error("ROBOT FAILED: %s is standing in %s, between %s and %s" % [Traffic.culprit(p, q.a, q.b), q.name, q.a, q.b])
		for n: Node3D in l:
			if p.path(g.norb.position, n.position + Vector3(0, 0, 2.0)).is_empty(): push_error("ROBOT FAILED: nobody can walk around the car at %s" % n.position)
		print("LF: %d of %d bays full at %s" % [l.size(), p.get_meta("lf_bays").size(), h])

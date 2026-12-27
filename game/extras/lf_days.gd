class_name TownDays
extends RefCounted
## What comes around by itself: the mail every day, and the trash every third one. The bins go out the evening before, the truck
## comes in the morning, and they're gone by supper. It has a calendar of its own, that goes by the clock, and nobody ever says what
## day it is. And the mail carrier now and then has a letter for somebody two streets over: that's what the numbers are for.
## Extras.box("lf_days"): "d" which day, "h" the hour it was last, "asked" the last day he was handed a letter, "letter" {to, x, z}, "sent" how many he's delivered, "said" the last trash day he said something

const EVERY := 3
const BINS := 14
const PAY := 4
const MEDALS := {"lf_post": ["Neither Rain Nor Gravel", "Five letters. Five doors. I don't even WORK there.", "Deliver five letters that went to the wrong street."]}
const FACTS := ["The mail's never late. It's only ever early for tomorrow.", "They used to mail people their houses. In pieces. With a book. Somebody always had a door left over.", "A garbage truck stops eight hundred times a day. That's more than my HEART wants to.",
	["morning", "If you put your trash out too early, everybody knows what you had. If you put it out late, they know you've got it."], ["@Mail Carrier", "The first stamp was black. Then nobody could see if it had been used. So they changed it to red. It took them a year."]]
## What's on top, in somebody's bin.
const TOPS := ["A pizza box. Two slices left. WHO stops at six?", "Nine light bulb boxes. That's either a big house, or a signal.", "It's all been flattened, and tied with string. I like whoever lives here.",
	"A diet book. Under a cake box. That was a short week.", "A broken umbrella. It did its best.", "Somebody's thrown out a perfectly good calendar. It's still got four months IN it.",
	"An instruction book. \"Please read before you begin.\" It's still in the plastic.", "One roller skate. ONE. There's a story there, and it's got a limp.", "Forty envelopes, all opened very neatly. This is somebody I could work with.",
	"A trophy. Second place. I'm putting it back. That's between him and the can.", "Coffee filters. A lot of coffee filters. Nobody in this house is asleep.", "A jigsaw puzzle. There's a note on it: \"One missing.\" They knew.",
	"Nine pens, and none of them work. I've checked. I had to check them all.", "A box that says \"FRAGILE\". Whatever was in it, they've moved on.", "Paper plates, washed. They'd WASHED them. And then they lost their nerve."]
const TRUCK := ["That's the truck. He's got an arm. I'd give anything for an arm.", "Trash day. It's the only day this town tells the truth.", "They take it all away, and nobody asks where. I'VE asked. It's Zanesville."]
const HANDED := [["Hold on. This one's for %s. I was just there.", "I know where that is.", "You'd be doing me a favor. The numbers go up as you walk east."],
	["You've got a coat with pockets. This is for %s.", "How did it end up here?", "It was stuck to a catalog. It happens to the best of them."],
	["Would you take one off my hands? It's for %s.", "Is it urgent?", "It's a birthday card. So it depends on the birthday."],
	["I've got one for %s, and I've got a bad knee.", "I've got two GOOD ones.", "I've noticed that about you."],
	["Do me a kindness? This belongs at %s.", "What's IN it?", "I never ask. It feels like a coupon."]]
const THANKS := ["\"Is that the mail? It's never this late! ...It's never this EARLY!\"", "\"Oh, it's from my sister! Leave it! ...No, take it back! ...No, leave it!\"", "\"Thank you! You're not the regular man! He's shorter!\"", "\"A card! It's not even my birthday! It was in March!\"",
	"\"Bless you! That's the coupon! That's THE coupon!\"", "\"Just put it with the others!\"", "\"We were wondering where that went! We'd stopped wondering!\""]
const DONE := ["Delivered. No signature required. I'd have GIVEN one.", "That's one more letter that got where it was going.", "The mail got through. In sandals."]


static func box() -> Dictionary: return Extras.box("lf_days")
static func medal(id: String) -> bool: return id == "lf_post" and int(box().get("sent", 0)) >= 5
static func letter() -> Dictionary: return box().get("letter", {})


## Which day it is. A new one starts at midnight, wherever he was, and whenever the clock's gone back.
static func day() -> int:
	var b := box()
	if Extras.box("nights").has("hour"): return int(b.get("d", 0)) # a night job has a clock of its own, and he may walk out
	var slept := Hours.days() - int(b.get("m", Hours.days()))
	b.m = Hours.days()
	if slept > 0: b.d = int(b.get("d", 0)) + slept
	elif G.hour < float(b.get("h", G.hour)) - 3.0: b.d = int(b.get("d", 0)) + 1
	b.h = G.hour
	return int(b.get("d", 0))


## Whether the bins are out: from the evening before till five.
static func bins_out() -> bool:
	var d := day() % EVERY
	return d == 1 and G.hour < 17.0 or d == 0 and G.hour >= 18.5
static func pickup() -> bool: return day() % EVERY == 1 and G.hour >= 6.5 and G.hour < 15.0


# ================================================================ the bins

## Where they'd stand: by the mailbox, off to whichever side's got room.
static func _spots(p: Place) -> Array:
	if p.has_meta("lf_curb"): return p.get_meta("lf_curb")
	var l: Array = []
	for q: Array in p.get_meta("lf_numbers", []):
		var r := Roads.street_of(p, q[0])
		if r.is_empty(): continue
		for x: float in [-1.4, 1.4, -2.2, 2.2, 3.0]:
			var at := Vector3(q[0].x + x, 0, r.at - 1.72)
			if p.hits(at, 0.36) or p.underfoot(at) != 13: continue
			l.append([at, r.at, Roads.address(p, q[0])])
			break
	p.set_meta("lf_curb", l)
	return l


## There are only a few, and they stand wherever he is. {spot: the bin}
static func settle(p: Place, me: Vector3) -> void:
	var on: Dictionary = p.get_meta("lf_bins", {})
	var near: Array = []
	if bins_out() and p.key == "pudding" and Streets.STAGE > 0: near = _spots(p).filter(func(q: Array) -> bool: return absf(q[0].x - me.x) < 42.0 and absf(q[0].z - me.z) < 34.0)
	near.sort_custom(func(a: Array, b: Array) -> bool: return a[0].distance_squared_to(me) < b[0].distance_squared_to(me))
	near = near.slice(0, BINS)
	var due := {}
	for q: Array in near: due[q[0]] = q
	for at: Vector3 in on.keys():
		if due.has(at) or on[at].distance_to(me) < 24.0 and Game.me and Game.me.place == p and p.inside < 0: continue # not while he's looking
		p.remove(_id(at))
		on.erase(at)
	for at: Vector3 in due:
		if on.has(at) or on.size() >= BINS: continue
		var n := p.put("lf_bin", at.x, at.z, 0, {"c": ["4a6a8a", "5a6a50", "6a7074", "7a4a4a"][absi(hash(at)) % 4]}, {"id": _id(at), "name": "%s, trash" % due[at][2], "reach": 1.1})
		p._mark_paths(Rect2i(floori(at.x) - 1, floori(at.z) - 1, 3, 3))
		on[at] = n.position
	p.set_meta("lf_bins", on)


static func _id(at: Vector3) -> String: return "lf_bin_%d_%d" % [int(at.x * 10.0), int(at.z * 10.0)]


# ================================================================ the truck

static var _truck := {}
static var _wait := 0.0
static var _look := 0.0

static func _drive(g: Game, dt: float) -> void:
	if _truck.is_empty() or _truck.n == null or not is_instance_valid(_truck.n) or _truck.n.get_parent() != g.place:
		_truck = {}
		_wait -= dt
		if _wait > 0.0 or SdCurb.after() or not pickup() or not g.place.has_meta("lf_bins") or g.place.get_meta("lf_bins").is_empty(): return
		_wait = 9.0
		_truck = _start(g)
		if _truck.is_empty(): return
		_wait = 45.0 # till there's another
		_truck.top = 3.4
		_truck.done = {}
		_truck.pick = func(c: Dictionary, l: Array) -> Dictionary: # its arm's on the right, and the bins are on the north side
			var west := l.filter(func(q: Dictionary) -> bool: return q.d.x < -0.5)
			return west[0] if not west.is_empty() else l[absi(hash(c.leg.name)) % l.size()]
		return
	var n: Node3D = _truck.n
	if _truck.get("halt", false):
		_truck.lift -= dt
		if _truck.lift <= 0.0: _truck.halt = false
		return
	if n.basis.z.x > -0.9: return # it's not going that way
	for at: Vector3 in g.place.get_meta("lf_bins"):
		if _truck.done.has(at) or absf(at.z - n.position.z) > 4.0 or absf(at.x - n.position.x - 0.3) > 0.45: continue
		_truck.done[at] = true
		_truck.halt = true
		_truck.lift = 3.6
		var t: Dictionary = g.place.things.get(_id(at), {})
		if t.is_empty() or not is_instance_valid(t.node): return
		_tip(t.node, at)
		if n.position.distance_to(g.norb.position) < 18.0 and int(box().get("said", -1)) != day() and g.norb.talking <= 0.0:
			box().said = day()
			g.bark(Fresh.of(TRUCK))
		return


## It comes along the side with the bins on it, from the east, out of his sight.
static func _start(g: Game) -> Dictionary:
	var me := g.norb.position
	var o := {"c": "3a7a4a"}
	for q: Dictionary in Traffic.legs(g.place):
		if q.d.x > -0.5 or not g.place.get_meta("lf_bins").keys().any(func(at: Vector3) -> bool: return absf(at.z - q.a.y) < 4.0): continue
		var from := clampf(me.x + 38.0, q.b.x + 11.0, q.a.x - 9.0)
		if from < q.b.x + 10.9 or absf(from - me.x) > Traffic.FAR - 6.0 or not Traffic.out_of_sight(g, Vector3(from, 0, q.a.y)) or not Traffic.open(g.place, q): continue
		var c := Traffic.start(g, q, q.a.x - from, "lf_garbage", o)
		if not c.is_empty(): return c
	return Traffic.send(g, "lf_garbage", o)


## Up, over, and back.
static func _tip(n: Node3D, at: Vector3) -> void:
	var w := n.create_tween()
	w.tween_interval(0.5)
	w.tween_property(n, "position", at + Vector3(0, 1.7, 1.1), 0.9).set_trans(Tween.TRANS_SINE)
	w.parallel().tween_property(n, "rotation:x", 2.1, 0.9).set_trans(Tween.TRANS_SINE)
	w.tween_callback(func() -> void:
		if Game.me and not Game.me.robot and at.distance_to(Game.me.norb.position) < 24.0: Sound.from(at, "slam", -14.0))
	w.tween_interval(0.5)
	w.tween_property(n, "position", at, 0.8).set_trans(Tween.TRANS_SINE)
	w.parallel().tween_property(n, "rotation:x", 0.0, 0.8).set_trans(Tween.TRANS_SINE)


# ================================================================ the letter

## The mail carrier has something for him, once a day at the most. What they say, or nothing.
static func hand_over(g: Game) -> Array:
	var b := box()
	if g.place.key != "pudding" or not letter().is_empty() or int(b.get("asked", -1)) == day(): return []
	var me := g.norb.position
	var l: Array = _spots(g.place).filter(func(q: Array) -> bool: return q[0].distance_to(me) > 35.0 and q[0].distance_to(me) < 120.0 and q[2] != "300 Maple Street")
	if l.is_empty(): return []
	var to: Array = Fresh.of(l)
	b.asked = day()
	b.letter = {"to": to[2]}
	var say: Array = Fresh.of(HANDED)
	return [["Mail Carrier", say[0] % to[2]], ["Norb", say[1]], ["Mail Carrier", say[2]]]


## Its mailbox, while he's got a letter for it. He has to find the street and read the numbers: it only shows from close by.
static func _slot(p: Place) -> void:
	var to: String = letter().get("to", "")
	if p.things.has("lf_slot") and p.things.lf_slot.to != to: p.remove("lf_slot")
	if to == "" or p.things.has("lf_slot") or not p.has_meta("lf_numbers"): return
	for q: Array in p.get_meta("lf_numbers"):
		if Roads.address(p, q[0]) != to: continue
		p.put("lf_slot", q[0].x, q[0].z + 0.2, 0, {}, {"id": "lf_slot", "name": to, "reach": 1.7, "free": true})
		p.things.lf_slot.to = to
		return
	box().erase("letter") # that house isn't there any more


static func verb(id: String) -> String: return "Put the letter in" if id == "lf_slot" else "Look at the trash" if id.begins_with("lf_bin_") else ""
static func wants(id: String) -> bool: return id == "lf_slot" and Game.me != null and Game.me.place.things.lf_slot.at.distance_to(Game.me.norb.position) < 11.0


static func use(s: Story, id: String) -> bool:
	if id.begins_with("lf_bin_"):
		s.g.bark(Fresh.of(TOPS))
		return true
	if id != "lf_slot": return false
	var g := s.g
	var b := box()
	b.erase("letter")
	b.sent = int(b.get("sent", 0)) + 1
	g.place.remove("lf_slot")
	g.lock()
	Sound.play("clunk", -8.0)
	await g.wait(0.7)
	await g.say(HsLots.VOICE, Fresh.of(THANKS))
	g.hush()
	g.loose()
	Purse.earn(g, PAY, "There was a tip taped inside the mailbox")
	g.bark(Fresh.of(DONE))
	return true


# ================================================================

static func people(p: Place) -> void:
	if p.key != "pudding" or Streets.STAGE < 1 or G.hero != "Norb": return
	_slot(p)
	settle(p, Game.me.norb.position if Game.me and is_instance_valid(Game.me.norb) and Game.me.place == p else Vector3(10, 0, 36))


static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding" or Streets.STAGE < 1 or G.hero != "Norb": return
	_drive(g, dt)
	_look -= dt
	if _look > 0.0: return
	_look = 0.7
	_slot(g.place)
	settle(g.place, g.norb.position)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var c := Color(o.get("c", "4a6a8a"))
	var black := Color("26262c")
	match kind:
		"lf_slot": m.size = Vector3.ZERO
		"lf_bin": # the kind with wheels, that everybody's got the same one of
			m.size = v.call(0.56, 1.0, 0.6)
			m.soft(v.call(0, 0.5, 0), v.call(0.5, 0.84, 0.52), 0.06, c).soft(v.call(0, 0.95, 0.01), v.call(0.56, 0.1, 0.6), 0.04, c.lightened(0.14)).box(v.call(0, 0.93, -0.32), v.call(0.42, 0.05, 0.06), c.darkened(0.2))
			for x: float in [-0.22, 0.22]: m.at(v.call(x, 0.1, -0.24), v.call(0, 0, 90)).cyl(v.call(0, -0.04, 0), 0.1, 0.1, 0.08, black, 0, 0, 10).at()
		"lf_garbage":
			m.size = Vector3.ZERO
			m.box(v.call(0, 1.42, -0.62), v.call(1.84, 1.9, 2.7), c).box(v.call(0, 1.3, -2.0), v.call(1.7, 1.5, 0.12), c.darkened(0.25)).box(v.call(0, 2.4, -0.62), v.call(1.6, 0.08, 2.5), c.lightened(0.12))
			for z: float in [-1.7, -0.95, -0.2, 0.55]:
				for x: float in [-0.94, 0.94]: m.box(v.call(x, 1.42, z), v.call(0.05, 1.86, 0.08), c.darkened(0.18))
			m.soft(v.call(0, 1.2, 1.42), v.call(1.76, 1.5, 1.2), 0.1, Color("e8e4d8")).box(v.call(0, 1.55, 2.0), v.call(1.5, 0.6, 0.06), Color("2a3a48"))
			for x: float in [-0.885, 0.885]: m.box(v.call(x, 1.55, 1.5), v.call(0.03, 0.5, 0.7), Color("2a3a48"))
			m.box(v.call(0, 0.42, -0.1), v.call(1.6, 0.22, 4.0), black)
			for x: float in [-0.84, 0.84]:
				for z: float in [-1.5, -0.7, 1.35]: m.at(v.call(x, 0.4, z), v.call(0, 0, 90)).cyl(v.call(0, -0.12, 0), 0.4, 0.4, 0.24, black, 0, 0, 14).cyl(v.call(0, -0.13, 0), 0.17, 0.17, 0.26, Color("9aa0a6"), 0, 0, 10).at()
			for x: float in [-0.62, 0.62]: m.ball(v.call(x, 0.82, 2.0), v.call(0.13, 0.13, 0.05), Color("fff4c0"), 0, 1.2).box(v.call(x, 0.7, -2.07), v.call(0.16, 0.12, 0.03), Color("d83a34"), 0, 0.8)
			m.ball(v.call(0, 2.02, 1.4), v.call(0.16, 0.13, 0.16), Color("ffb03a"), 0, 1.2)
			for x: float in [-0.975, 0.975]: m.say(v.call(x, 1.5, -0.6), v.call(0, 90 if x > 0 else -90, 0), "TRASH", 0.62, Color("f4f0e0"))
			m.box(v.call(1.06, 0.95, 0.35), v.call(0.16, 0.12, 0.5), Color("c8a03a")).bar(v.call(0.95, 0.6, 0.35), v.call(1.08, 0.95, 0.35), 0.05, Color("c8a03a"))
		_: return false
	return true


static func robot(g: Game) -> void:
	for t: String in TOPS + TRUCK + DONE:
		if t.length() > 120: push_error("ROBOT FAILED: too long: " + t)
	if Streets.STAGE < 1: return
	box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	g.set_hour(20.0, true)
	day()
	var me := Vector3(20, 0, 92)
	g.norb.position = p.nearest_free(me)
	settle(p, g.norb.position)
	var n: int = p.get_meta("lf_bins").size()
	if n < 5: push_error("ROBOT FAILED: only %d bins are out" % n)
	for at: Vector3 in p.get_meta("lf_bins"): if p.path(g.norb.position, at + Vector3(0, 0, 1.0)).is_empty(): push_error("ROBOT FAILED: nobody can get past the bin at %s" % at)
	g.set_hour(8.0, true)
	if day() != 1 or not pickup(): push_error("ROBOT FAILED: it's day %d, and there's no truck" % day())
	for i in 30 * 100:
		Traffic.run(g, 1.0 / 30.0)
		_drive(g, 1.0 / 30.0)
		if not _truck.is_empty() and _truck.done.size() > 1: break
	if _truck.is_empty() or _truck.done.size() < 2: push_error("ROBOT FAILED: the trash hasn't been picked up: %s" % ["no truck" if _truck.is_empty() else _truck.done.size()])
	await g.wait(3.0)
	g.set_hour(18.0, true)
	g.norb.position = p.nearest_free(Vector3(20, 0, 30))
	settle(p, g.norb.position)
	if not p.get_meta("lf_bins").is_empty(): push_error("ROBOT FAILED: somebody hasn't brought their bin in")
	for i in 5:
		g.set_hour(12.0, true)
		if hand_over(g).is_empty(): push_error("ROBOT FAILED: no letter today")
		if not hand_over(g).is_empty(): push_error("ROBOT FAILED: two letters in a day")
		_slot(p)
		if not p.things.has("lf_slot") or p.path(g.norb.position, p.things.lf_slot.at + Vector3(0, 0, 1.0)).is_empty(): push_error("ROBOT FAILED: can't deliver to %s" % letter())
		else: await g.story.use("lf_slot")
		g.set_hour(18.0, true)
		day()
		g.set_hour(8.0, true)
		day()
	if not medal("lf_post"): push_error("ROBOT FAILED: %s letters" % box().get("sent"))
	print("DAYS: %d bins, %d letters" % [n, box().sent])

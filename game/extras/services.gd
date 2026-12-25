class_name Services
extends RefCounted
## The rest of downtown: whoever does things for people, rather than selling them things. Each has INFO, as the stores do (shops.gd),
## and is in a file of its own (sv_eyes.gd and so on). The small ones are in sv_more.gd and sv_shut.gd.
## Services.build(p, "ey", x, z) puts one up anywhere: 10 wide, 8 deep, with its door in the middle of the south side. Everything it
## puts outside is no farther than two tiles south of that, and leaves the way to the door clear.
##
## INFO, besides what a store has: "back": [a word for its door, where the door is, what he says about it], a part that's blacked out
## (closed.gd); "size": [wide, deep], for a building that's smaller; "yard": true, if whoever runs it stands outside and nobody goes in;
## "hours_at": how far along the wall the opening hours are, if they'd be behind something;
## and "never": true, if there's nobody there at all. Those two have "windows" and "doors", as in Closed.building().
##
## Extras.box("services"): met {place: true}, t_<place> how far through what they say, next_<place> when there's work again, day,
## and what each place remembers, with its own letters in front.

const W := 10
const D := 8
const BACK := 3 # how deep the back room is
const KEEPS := ["services"]
const PLACES := {"sv_row": {"door": "sv_ey", "notes": []}} # only for the tests: one of each, side by side


static func all() -> Dictionary: return {"ey": SvEyes, "nw": SvPaper, "vt": SvVet, "tm": SvTemp, "dn": SvMore.Teeth, "fu": SvMore.Rest, "tt": SvMore.Ink_, "us": SvMore.Cars, "cw": SvMore.Wash,
	"st": SvShut.Storage, "br": SvShut.Barber, "ra": SvShut.Radio_}
static func info(id: String) -> Dictionary: return all()[id].INFO
static func box() -> Dictionary: return Extras.box("services")
static func num(k: String) -> int: return int(box().get(k, 0))
static func size_of(id: String) -> Array: return info(id).get("size", [W, D])
static func never(id: String) -> bool: return info(id).has("never")


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func add(k: String, n := 1) -> int:
	box()[k] = num(k) + n
	return num(k)


## How many days there have been since the services opened. For what's only once a day.
static func day() -> int: return num("day")


## Whoever's in today. The temp agency has somebody new each day.
static func keeper(id: String) -> String:
	var w: Variant = info(id).get("who", "")
	return w[day() % w.size()] if w is Array else w


# ================================================================ the building

static func build(p: Place, id: String, x: int, z: int) -> void:
	var i := info(id)
	var h := "sv_" + id
	var w: int = size_of(id)[0]
	var d: int = size_of(id)[1]
	var mid := w / 2
	var look := {"c": i.wall, "p": i.get("brick", 2), "rc": i.get("roof", "4a4448"), "roof": "flat"}
	if never(id) or i.has("yard"):
		look.merge({"windows": i.get("windows", []).map(func(q: Array) -> Array: return [x + q[0], z + q[1], q[2], q[3]]), "doors": i.get("doors", []).map(func(q: Array) -> Array: return [x + q[0], z + q[1], q[2], q[3], q[4]])})
		Closed.building(p, h, Rect2i(x, z, w, d), look)
	else:
		var from := BACK if i.has("back") else 0
		p.house(h, x, z, w, d, look)
		p.room(h, i.name, x, z + from, w, d - from, Color(i.floor), i.get("floor_p", 1), Color(i.paint), i.get("paint_p", 0))
		if i.has("back"): Closed.area(p, h, Rect2i(x, z, w, BACK), {"door": [x + i.back[1], z + BACK, 0], "id": h + "_back", "t": i.back[0], "says": i.back[2], "c": i.trim})
		p.door(x + mid, z + d, 0, {"id": h + "_door", "name": i.name, "c": i.trim})
		p.put("hs_mat", x + mid + 0.5, z + d + 0.5, 0, {"c": i.trim}, {"free": true})
		p.put("hs_lamp", x + mid + 1.28, z + d + 0.06, 0, {}, {"free": true})
		p.ground(x + mid - 1, z + d, 3, 3, Places.WALK, 13)
		p.window(x + 1, z + d, 0, 3)
		p.window(x + 7, z + d, 0, 2)
		p.window(x + w, z + 5, 1, 2)
		for at: float in [2.8, 7.4]: p.put("tube", x + at, z + from + (d - from) * 0.5, 0, {"lc": i.get("light", "fff0d8")}, {"free": true})
	p.put("board", x + w / 2.0, z + d + 0.1, 0, {"t": i.sign, "w": i.get("wide", 7.0), "c": i.trim, "tc": i.get("ink", "fff4e0"), "px": i.get("px", 0.36), "glow": i.get("glow", "ffe8c0")}, {"free": true})
	p.put(h + "_top", x + w / 2.0, z + d - 0.25, 0, {}, {"free": true, "y": 3.0}) # to be seen from down the street
	all()[id].inside(p, x, z)
	p.spots[h] = Vector3(x + mid + 0.5, 0, z + d + 1.4)
	p.spots[h + "_in"] = p.spots[h] if never(id) or i.has("yard") else Vector3(x + mid + 0.5, 0, z + d - 1.4)
	var here: Dictionary = p.get_meta("services", {})
	here[id] = Vector2i(x, z)
	p.set_meta("services", here)


## Four of them have more ground than a lot (Streets.GROUNDS): theirs is called something longer there. Whatever else stands on it is
## put there by `yard`, in their own class.
const GROUNDS := {"us": "used_cars", "cw": "car_wash", "st": "storage", "ra": "radio"}


static func street(p: Place) -> void:
	for id: String in GROUNDS:
		if not Streets.out(GROUNDS[id]): continue
		var r: Rect2i = Streets.GROUNDS[GROUNDS[id]][0]
		all()[id].yard(p, r)
		build(p, id, r.position.x + 1, r.end.y - (9 if info(id).has("yard") else 3 + int(size_of(id)[1])))


static func place(key: String, p: Place) -> void:
	if key != "sv_row": return
	var l := all().keys()
	p.size_up("sv_row", 4 + l.size() * 14, 22, Places.GRASS, 6)
	p.ground(0, 14, p.w, 8, Places.WALK, 13)
	for i in l.size(): build(p, l[i], 4 + i * 14, 4)


# ================================================================ opening hours

## In the first chapters the story says what time it is, so nobody shuts on him.
static func open(id: String) -> bool:
	if never(id): return false
	if not Hours.whole(): return true
	var h: Array = info(id).hours
	return G.hour >= float(h[0]) and G.hour < float(h[1])


static func _within(p: Place, id: String, at: Vector3) -> bool:
	var c: Vector2i = p.get_meta("services")[id]
	return Rect2(c.x, c.y, size_of(id)[0], size_of(id)[1]).grow(0.4).has_point(Vector2(at.x, at.z))


## Puts out the sign, locks up or opens up, and sees that there's somebody in. Nobody's ever locked in: they wait till he's gone.
static func _see_to(p: Place, id: String, here: Vector3) -> void:
	var i := info(id)
	if never(id): return
	var c: Vector2i = p.get_meta("services")[id]
	var is_open := open(id)
	var yard := i.has("yard")
	var sign := "sv_%s_hours" % id
	if not p.things.has(sign) or p.things[sign].get("open") != is_open:
		p.remove(sign)
		p.put("sh_hours", c.x + float(i.get("hours_at", size_of(id)[0] / 2 - 0.7)), c.y + size_of(id)[1] + 0.1, 0, {"open": int(is_open)}, u(sign, "Opening hours", "%s to %s. %s" % [Shops.clock(i.hours[0]), Shops.clock(i.hours[1]), i.hours[2]], 0.9).merged({"free": true}))
		p.things[sign]["open"] = is_open
		p._find_writing()
		p.hush(p.inside >= 0)
	var in_ := is_open or not yard and _within(p, id, here)
	var name_ := keeper(id)
	if in_:
		if not yard: p.unlock("sv_%s_door" % id)
		if not p.folk.has(name_):
			if i.who is Array: for old: String in i.who: p.drop(old)
			p.person(name_, c.x + i.stands[0], c.y + i.stands[1], i.stands[2])
	elif p.folk.has(name_) or not p.has_meta("sv_shut_" + id):
		p.drop(name_)
		if not yard: p.lock("sv_%s_door" % id, i.shut)
	if in_: p.remove_meta("sv_shut_" + id)
	else: p.set_meta("sv_shut_" + id, true)


static func people(p: Place) -> void:
	if not p.has_meta("services") or G.hero != "Norb": return
	for id: String in p.get_meta("services"): _see_to(p, id, Vector3.INF if Game.me == null or Game.me.norb == null or Game.me.place != p else Game.me.norb.position)


static var _next := 0.0
static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0 or G.hero != "Norb": return
	_next = 1.0
	if Extras.box("nights").has("hour"): return # a night job has a clock of its own, and he may walk out
	if G.hour < float(box().get("hour", 0.0)) - 6.0: add("day") # it's gone past midnight. A step of the story can put it back an hour or two
	box()["hour"] = G.hour
	if g.place == null or not g.place.has_meta("services") or g.norb == null: return
	for id: String in g.place.get_meta("services"): _see_to(g.place, id, g.norb.position)


# ================================================================ what goes on in them

static func u(id: String, name_: String, look := "", reach := 1.7) -> Dictionary: return Shops.u(id, name_, look, reach)


static func whose(name_: String) -> String:
	for id: String in all():
		if never(id): continue
		var w: Variant = info(id).who
		if w is Array and name_ in w or w is String and w == name_: return id
	return ""


static func verb(id: String) -> String:
	if not id.begins_with("sv_"): return ""
	for k: String in all():
		var v: Dictionary = info(k).get("verbs", {})
		if v.has(id): return v[id]
	return ""


static func use(s: Story, id: String) -> bool:
	if id.begins_with("@"):
		var k := whose(id.substr(1))
		if k == "" or G.hero != "Norb": return false
		if not await meet(s, k) and not await Neighbors.hello(s, id.substr(1)): await chatter(s, k)
		return true
	if not id.begins_with("sv_"): return false
	for k: String in all():
		if info(k).get("verbs", {}).has(id):
			if not never(k): await meet(s, k)
			return await all()[k].uses(s, id)
	return false


## [who, words] with "*" for whoever's in today.
static func as_said(id: String, l: Array) -> Array: return l.map(func(q: Array) -> Array: return [keeper(id) if q[0] == "*" else q[0], q[1]])


## The first time he comes in. True if that was now.
static func meet(s: Story, id: String) -> bool:
	if sub("met").has(id) or not s.g.place.folk.has(keeper(id)): return false
	sub("met")[id] = true
	await s.g.talk(as_said(id, all()[id].HELLO))
	G.save()
	return true


static func chatter(s: Story, id: String) -> void:
	await s.g.talk(as_said(id, Regulars.says("*" if info(id).who is Array else keeper(id), all()[id].TALK, add("t_" + id))))


static func short(s: Story, id: String, cost: int) -> bool:
	if Purse.spend(cost): return false
	Sound.play("bonk", -8.0)
	await s.g.talk([[keeper(id), info(id).poor % (cost - Purse.cash())]])
	return true


## He has another look at something, and thinks something else.
static func mull(s: Story, k: String, l: Array) -> void: s.g.bark(l[(add("m_" + k) - 1) % l.size()])


## Some work for him. `m` makes the game, and `after` is what they say: badly, well, perfectly.
static func work(s: Story, id: String, m: ShJob, after: Array, why: String) -> void:
	var g := s.g
	var k := "next_" + id
	var till := float(box().get(k, 0.0))
	if G.seconds < till and till < G.seconds + Shops.REST + 1.0:
		m.free()
		await g.talk([[keeper(id), info(id).quiet]])
		return
	var out := {"pay": 0, "good": 0, "done": 0}
	m.o["out"] = out
	var many := m.many()
	await g.play(m)
	if out.done == 0: return # he changed his mind
	g.fair_pay(out, many)
	box()[k] = G.seconds + Shops.REST
	var well := 2 if out.good >= many else 1 if out.pay > 0 else 0
	if out.pay > 0: Purse.earn(g, out.pay, why)
	if well == 2: add("best_" + id)
	await g.talk([[keeper(id), after[well]]])
	G.save()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool: return kind.begins_with("sv_") and SvProps.prop(kind, m, o)


static func chat(s: Story, w: String) -> Array: return SvMore.Ink_.chat(s, w)
static func medal(id: String) -> bool: return id == "sv_ads" and SvPaper.placed() >= SvPaper.ADS.size() or id == "sv_tattoos" and sub("tt_had").size() >= SvMore.Ink_.PICS.size()
static func left() -> Array:
	return [["Classified ads", mini(SvPaper.ADS.size(), SvPaper.placed()), SvPaper.ADS.size(), "One at a time, at the Pudding Post. The answer's there the next day.", "There's a newspaper office in town."],
		["Tattoos that wash off", sub("tt_had").size(), SvMore.Ink_.PICS.size(), "Permanent Record has them for $2. One a day.", "There's a tattoo parlor in town."]]


static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: services, " + t)
	Purse.earn(g, 900)
	var main := "pudding" if g.get_place("pudding").has_meta("services") else "sv_row"
	for id: String in all():
		var i := info(id)
		if not never(id): g.set_hour(float(i.hours[0]) + 1.0, true)
		await g.go(main if g.get_place(main).get_meta("services").has(id) else "sv_row", "sv_" + id)
		_see_to(g.place, id, g.norb.position)
		if not never(id) and not g.place.folk.has(keeper(id)):
			bad.call("nobody's in at " + i.name)
			continue
		var c: Vector2i = g.place.get_meta("services")[id]
		for t: String in g.place.things: # everything it's got can be walked to, unless it's behind the door that's always shut
			if not t.begins_with("sv_"): continue
			var at: Vector3 = g.place.things[t].at
			var its := Rect2(c.x - 1, c.y - 1, W + 2, D + 4)
			if main == "pudding" and g.place.key == "pudding" and GROUNDS.has(id): its = Rect2(Streets.GROUNDS[GROUNDS[id]][0])
			if not its.has_point(Vector2(at.x, at.z)): continue
			var way := g.place.path(g.norb.position, at)
			if way.is_empty() or way[-1].distance_to(at) > float(g.place.things[t].reach) + 0.2: bad.call("he can't get to " + t)
		for t: String in i.get("verbs", {}):
			if not g.place.things.has(t):
				bad.call("no " + t)
				continue
			for k in 4: await s.use(t)
		if never(id): continue
		for n in Regulars.turns("*" if info(id).who is Array else keeper(id), all()[id].TALK) + 1: await s.use("@" + keeper(id))
		if all()[id].has_method("test"): await all()[id].test(s, bad)
		# shut, with him in and with him out
		g.set_hour(fmod(float(i.hours[1]) + 0.5, 24.0), true)
		_see_to(g.place, id, g.place.spots["sv_%s_in" % id])
		if Hours.whole() and not i.has("yard") and not g.place.folk.has(keeper(id)): bad.call("they left him in the dark at " + i.name)
		_see_to(g.place, id, Vector3.INF)
		if Hours.whole() and g.place.folk.has(keeper(id)): bad.call(i.name + " never shuts")
	var was := day()
	box()["hour"] = 23.9
	G.hour = 0.1
	_next = 0.0
	tick(g, 0.1)
	if day() != was + 1: bad.call("tomorrow never comes")
	if g.busy != 0: bad.call("he's stuck")

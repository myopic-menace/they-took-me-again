class_name Eats
extends RefCounted
## Somewhere to eat, and somewhere to go at night. What's inside each, who's in it and what there is to do are in et_day.gd and
## et_night.gd, the small games are in et_games.gd, and what it's all made of is in et_props.gd. This is what they share: the
## building, the hours, who's in, and paying. Eats.put_up(p, "po", x, z) puts one up anywhere, with its north west corner there
## and its door in the south side. How wide and deep each is: Eats.size("po").
##
## A place's INFO can have "back": somewhere behind it that he never gets into, see closed.gd.
##
## In town each has a lot of its own (Streets.LOTS, "food:po"), and the motel has the ground at the end of Last Street.
##
## Extras.box("eats"): met {place: true}, t_<somebody> how far through what they say, next_<place> when there's work again, day,
## tips {who: true} (who has told him one of Bunny's passwords), and what each place remembers, with its own letters in front.

const REST := 240.0 # seconds between one shift and the next
const KEEPS := ["eats"]
const PLACES := {"et_row": {"door": "et_pz", "notes": []}} # only for the tests: one of each, side by side
const NEWS := {
	"et_food": {"when": ["card", 5], "in": "pudding", "thing": "et_pz_door", "say": ["Places to eat", "There's more than one place to eat in this town. Wanda NEVER said."], "c": "ffb070"},
	"et_night": {"when": ["card", 10], "in": "pudding", "thing": "et_po_door", "say": ["Places to be at night", "A pool hall, a bar and a movie theater. After dark."], "c": "9ab0ff"}}


static func all() -> Dictionary: return EtDay.ALL.merged(EtNight.ALL)
static func info(id: String) -> Dictionary: return all()[id].INFO
static func size(id: String) -> Vector2i: return Vector2i(info(id).get("w", 10), info(id).get("d", 8))
static func box() -> Dictionary: return Extras.box("eats")
static func num(k: String) -> int: return int(box().get(k, 0))


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func add(k: String, n := 1) -> int:
	box()[k] = num(k) + n
	return num(k)


static func u(id: String, name_: String, look := "", reach := 1.7) -> Dictionary: return {"id": id, "name": name_, "look": look, "reach": reach}
## Something on a wall, or up in the air.
static func hung(id: String, name_: String, look := "", reach := 1.9) -> Dictionary: return u(id, name_, look, reach).merged({"free": true})


# ================================================================ the building

## On a lot, from Streets. The door's always 8 south of that, so the deeper ones go further back.
static func build(p: Place, id: String, x: int, z: int) -> void: put_up(p, id, x - (1 if size(id).x > 10 else 0), z + 8 - size(id).y)


static func street(p: Place) -> void:
	if not Streets.out("motel"): return
	var r: Rect2i = Streets.GROUNDS.motel[0]
	p.ground(r.position.x + 1, r.end.y - 4, r.size.x - 2, 4, Places.ROAD, 7)
	put_up(p, "mt", r.position.x + (r.size.x - size("mt").x) / 2, r.end.y - 4 - size("mt").y)


static func put_up(p: Place, id: String, x: int, z: int) -> void:
	var i := info(id)
	var h := "et_" + id
	var s := size(id)
	var here: Dictionary = p.get_meta("eats", {})
	here[id] = Vector2i(x, z)
	p.set_meta("eats", here)
	if i.has("yard"):
		all()[id].inside(p, x, z)
		return
	var back: int = i.get("back", {}).get("d", 0)
	var wide: int = i.get("front", s.x) # the part he gets into, if there's more of it to the west
	x += s.x - wide
	var mid := x + wide / 2
	if id != "mt": p.ground(mid - 1, z + s.y, 3, 3, Places.WALK, 13)
	p.house(h, x, z, wide, s.y, {"c": i.wall, "p": i.get("brick", 2), "rc": i.get("roof", "4a4448"), "roof": "flat"})
	p.room(h, i.name, x, z + back, wide, s.y - back, Color(i.floor), i.get("floor_p", 1), Color(i.paint), i.get("paint_p", 0))
	if back > 0: Closed.area(p, h, Rect2i(x, z, wide, back), {"door": [x + int(i.back.at), z + back, 0], "id": h + "_back", "c": i.trim}.merged(i.back))
	p.door(mid, z + s.y, 0, {"id": h + "_door", "name": i.name, "c": i.trim})
	p.put("et_mat", mid + 0.5, z + s.y + 0.05, 0, {"c": i.trim}, {"free": true}).set_meta("wall", true)
	if i.get("windows", true):
		p.window(x + 1, z + s.y, 0, maxi(1, wide / 2 - 2))
		p.window(mid + 2, z + s.y, 0, maxi(1, wide / 2 - 3))
	if i.has("sign"): p.put("board", mid, z + s.y + 0.1, 0, {"t": i.sign, "w": i.get("wide", 7.0), "c": i.trim, "tc": i.get("ink", "fff4e0"), "px": i.get("px", 0.36), "glow": i.get("glow", "ffe8c0")}, {"free": true})
	p.put(h + "_top", mid, z + s.y - 0.25, 0, {}, {"free": true, "y": 3.0}) # to be seen from down the street
	for lx: float in ([0.28, 0.74] if wide > 7 else [0.5]): p.put("tube", x + wide * lx, z + back + (s.y - back) * 0.5, 0, {"lc": i.get("light", "fff0d8"), "e": i.get("bright", 1.5)}, {"free": true})
	all()[id].inside(p, x, z)
	p.spots[h] = Vector3(mid + 0.5, 0, z + s.y + 1.4)
	p.spots[h + "_in"] = Vector3(mid + 0.5, 0, z + s.y - 1.4)


static func place(key: String, p: Place) -> void:
	if key != "et_row": return
	var w := 4
	for id: String in all(): w += size(id).x + 4
	p.size_up("et_row", w, 24, Places.GRASS, 6)
	p.ground(0, 16, w, 8, Places.WALK, 13)
	var x := 4
	for id: String in all():
		put_up(p, id, x, 15 - size(id).y)
		x += size(id).x + 4


# ================================================================ opening hours

## Some go on after midnight: [16, 26] is four in the afternoon till two in the morning.
static func within(a: float, b: float) -> bool: return G.hour >= a and G.hour < b or G.hour + 24.0 < b
## In some parts of the story the clock stands still, and nobody shuts on him by day (Hours.trading).
static func open(id: String) -> bool: return Hours.trading(info(id).hours[0], info(id).hours[1])
static func clock(h: float) -> String: return Shops.clock(fposmod(h, 24.0)) if fposmod(h, 24.0) > 0.0 else "midnight"


static func _in(p: Place, id: String, at: Vector3) -> bool:
	var c: Vector2i = p.get_meta("eats")[id]
	return Rect2(c, size(id)).grow(0.4).has_point(Vector2(at.x, at.z))


## Puts out the sign, locks up or opens up, and sees who's in. Nobody's locked in: they wait till he's gone.
static func _see_to(p: Place, id: String, here: Vector3) -> void:
	var i := info(id)
	var c: Vector2i = p.get_meta("eats")[id]
	var is_open := open(id)
	var sign := "et_%s_hours" % id
	if not p.things.has(sign) or p.things[sign].get("open") != is_open:
		var at: Array = i.get("hang", [size(id).x - i.get("front", size(id).x) + i.get("front", size(id).x) / 2 - 0.75, size(id).y + 0.1])
		if p.things.has(sign): p._outdoors = p._outdoors.filter(func(q: Array) -> bool: return q[0] != p.things[sign].node)
		p.remove(sign)
		p.put("sh_hours", c.x + at[0], c.y + at[1], 0, {"open": int(is_open)}, hung(sign, "Opening hours", "%s to %s. %s" % [clock(i.hours[0]), clock(i.hours[1]), i.hours[2]], 0.9))
		p.things[sign]["open"] = is_open
		p._outdoors.append([p.things[sign].node, "et_" + id]) # it goes when he's inside
		p._note_writing(p.things[sign].node)
	var he := _in(p, id, here)
	var in_ := is_open or he
	if in_: p.unlock("et_%s_door" % id)
	elif not p.has_meta("et_shut_" + id): p.lock("et_%s_door" % id, i.shut)
	if in_: p.remove_meta("et_shut_" + id)
	else: p.set_meta("et_shut_" + id, true)
	for q: Array in [[i.who, i.stands]] + i.get("too", []): # and whoever else goes there. They don't come and go in front of him
		var due: bool = in_ and (q.size() < 3 or within(q[2], q[3]))
		if due == p.folk.has(q[0]) or he and p.has_meta("et_seen_" + id): continue
		if due: p.person(q[0], c.x + q[1][0], c.y + q[1][1], q[1][2], q[1][3] if q[1].size() > 3 else "stand")
		else: p.drop(q[0])
	p.set_meta("et_seen_" + id, true)


static func people(p: Place) -> void:
	if not p.has_meta("eats") or G.hero != "Norb": return
	for id: String in p.get_meta("eats"):
		p.remove_meta("et_seen_" + id)
		_see_to(p, id, Vector3.INF if Game.me == null or Game.me.norb == null or Game.me.place != p else Game.me.norb.position)
		if all()[id].has_method("ready"): all()[id].ready(p)


static var _next := 0.0
static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0 or G.hero != "Norb": return
	_next = 1.0
	if Extras.box("nights").has("hour"): return # a night job has a clock of its own, and he may walk out
	if G.hour < float(box().get("hour", 0.0)) - 6.0: add("day") # it's tomorrow
	box()["hour"] = G.hour
	if g.place == null or not g.place.has_meta("eats") or g.norb == null: return
	for id: String in g.place.get_meta("eats"): _see_to(g.place, id, g.norb.position)


static func day() -> int: return num("day")


# ================================================================ what goes on in them

static func who(name_: String) -> String:
	for id: String in all():
		var i := info(id)
		if i.who == name_ or i.get("too", []).any(func(q: Array) -> bool: return q[0] == name_): return id
	return ""


static func verb(id: String) -> String:
	if not id.begins_with("et_"): return ""
	for k: String in all():
		var v: Dictionary = info(k).verbs
		if v.has(id): return v[id]
	return ""


static func use(s: Story, id: String) -> bool:
	if G.hero != "Norb": return false
	if id.begins_with("@"):
		var name_ := id.substr(1)
		var k := who(name_)
		if k == "": return false
		if (name_ != info(k).who or not await meet(s, k)) and not await Neighbors.hello(s, name_): await chatter(s, k, name_)
		await KnMenu.offer(s, name_)
		return true
	if not id.begins_with("et_"): return false
	for k: String in all():
		if info(k).verbs.has(id):
			await meet(s, k)
			return await all()[k].uses(s, id)
	return false


## The first time he comes in. True if that was now.
static func meet(s: Story, id: String) -> bool:
	if sub("met").has(id) or not s.g.place.folk.has(info(id).who): return false
	sub("met")[id] = true
	await s.g.talk(all()[id].HELLO)
	G.save()
	return true


## The third time, some of them have something to tell him about the burger stand.
static func chatter(s: Story, id: String, name_: String) -> void:
	var l: Array = all()[id].TALK if name_ == info(id).who else all()[id].THEIRS[name_]
	var n := add("t_" + name_)
	if n >= 3 and EtDay.TIPS.has(name_) and not sub("tips").has(name_):
		sub("tips")[name_] = true
		await s.g.talk(EtDay.TIPS[name_])
		G.save()
	elif name_ == "Amos": await EtNight.Bar.tale(s)
	else: await s.g.talk(Regulars.says(name_, l, n))


static func pick(g: Game, said: Array, l: Array, no: String) -> int: return await Shops.pick(g, said, l, no)


static func short(s: Story, id: String, cost: int) -> bool:
	if Purse.spend(cost): return false
	Sound.play("bonk", -8.0)
	await s.g.talk([[info(id).who, info(id).poor % (cost - Purse.cash())]])
	return true


## Something to eat or drink. It settles him, the way a tender would, and what he paid for it says how much Fizz is in it.
## Nothing is a free taste, and -1 isn't food at all.
static func had(g: Game, words: String, sound := "munch", cost := 0) -> void:
	Sound.play(sound)
	if cost >= 0: Bites.give(g, cost)
	G.nerve = 1.0
	g.bark(words)


## One more of something there's a set of. True if it's new.
static func got(g: Game, set_: String, key: String, name_: String, out_of: int, what: String) -> bool:
	var new := not sub(set_).has(key)
	sub(set_)[key] = int(sub(set_).get(key, 0)) + 1
	if new: g.ui.toast(name_, "%d of %d %s." % [sub(set_).size(), out_of, what], Color("ffb070"))
	G.save()
	return new


## Whether there's anything to do yet, since the last time. If not, they say so.
static func rested(s: Story, id: String) -> bool:
	var till := float(box().get("next_" + id, 0.0))
	if G.seconds >= till or till >= G.seconds + REST + 1.0: return true
	await s.g.talk([[info(id).who, info(id).quiet]])
	return false


static func rest(id: String) -> void: box()["next_" + id] = G.seconds + REST


static func medal(id: String) -> bool:
	match id:
		"et_rack": return sub("po_done").size() >= EtGames.Pool.RACKS.size()
		"et_fizz": return sub("so_had").size() >= EtDay.Soda.MIXES.size()
		"et_menu": return sub("bu_had").size() >= EtDay.Yard.SECRET.size()
		"et_films": return sub("mo_clean").size() >= EtGames.Hush.FILMS.size()
	return false


const MEDALS := {
	"et_rack": ["Behind No Eight", "I've cleared every table he's got. It's only angles. I've been saying that about everything.", "Clear every one of Chalky's tables at Behind the Eight."],
	"et_fizz": ["Fully Carbonated", "Fifteen sodas. I've gone up a hat size.", "Try every mix at Fizzy's."],
	"et_menu": ["Off The Menu", "I know all four words. I can't tell you. It took me MONTHS to be somebody who can't tell you.", "Order everything on the secret menu at Bun Intended."],
	"et_films": ["Silent Movie", "Four films. Four whole bags. Nobody turned around.", "Finish your popcorn at every film at The Bijou-ish, without being shushed."]}


static func left() -> Array:
	return [["Pool tables", sub("po_done").size(), EtGames.Pool.RACKS.size(), "Behind the Eight, from three in the afternoon. Chalky sets up a different one each time.", "There's a pool hall downtown."],
		["Sodas", sub("so_had").size(), EtDay.Soda.MIXES.size(), "Fizzy's. Two squirts, any two that aren't the same.", "There's a soda fountain downtown."]]


static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: eats, " + t)
	Purse.earn(g, 900)
	for id: String in all():
		var i := info(id)
		G.hour = fposmod(float(i.hours[0]) + 1.0, 24.0)
		g.set_hour(G.hour, true)
		var town: bool = g.get_place("pudding").get_meta("eats", {}).has(id)
		await g.go("pudding" if town else "et_row", "et_" + id)
		_see_to(g.place, id, g.norb.position)
		if not g.place.folk.has(i.who):
			bad.call("nobody's in at " + i.name)
			continue
		await meet(s, id)
		if all()[id].has_method("before_test"): all()[id].before_test(g.place)
		for t: String in i.verbs:
			if not g.place.things.has(t):
				bad.call("no " + t)
				continue
			var to: Vector3 = g.place.things[t].at
			var way := g.place.path(g.norb.position, to)
			if way.is_empty() or way[-1].distance_to(to) > float(g.place.things[t].reach) + 0.2: bad.call("he can't get to " + t)
			await s.use(t)
		for n in Regulars.turns(i.who, all()[id].TALK) + 2: await s.use("@" + i.who)
		for q: Array in i.get("too", []):
			G.hour = fposmod(float(q[2]) + 0.1, 24.0)
			g.place.remove_meta("et_seen_" + id)
			_see_to(g.place, id, Vector3.INF)
			if not g.place.folk.has(q[0]): bad.call(q[0] + " isn't there")
			else: for n in all()[id].THEIRS[q[0]].size() + 2: await s.use("@" + q[0])
		await all()[id].test(s, bad)
		G.hour = fposmod(float(i.hours[1]) + 0.5, 24.0) # shut, with him in and with him out
		_see_to(g.place, id, g.place.spots["et_%s_in" % id])
		if Hours.whole() and not g.place.folk.has(i.who): bad.call("they left him in the dark at " + i.name)
		_see_to(g.place, id, g.place.spots["et_" + id] + Vector3(0, 0, 3))
		if Hours.whole() and g.place.folk.has(i.who): bad.call(i.name + " never shuts")
	for id: String in MEDALS: if not medal(id): bad.call("no medal: " + id)
	if g.busy != 0: bad.call("he's stuck")

class_name Shops
extends RefCounted
## The town's other stores. Each has a file of its own (sh_hardware.gd and so on), with INFO, who runs it, what's inside, and
## something to do there. This is what they share: the building, the hours, somebody behind the counter, paying and buying.
## Shops.build(p, "hw", x, z) puts one up anywhere: 10 wide, 8 deep, with its door in the middle of the south side.
##
## Extras.box("shops"): met {store: true}, t_<store> how far through what they say, next_<store> when there's work again,
## and what each store remembers, with its own letters in front.

const W := 10
const D := 8
const REST := 240.0 # seconds between one shift and the next
const KEEPS := ["shops"]
## The big things they sell, for the basement. The rows are in lair.gd (THINGS with -5).
const PRICES := {"pegs": 25, "ring": 30, "slot": 20, "trap": 15, "recline": 35, "granddad": 45, "witness": 30, "wail": 45}
const SOLD_AT := {"pegs": "hw", "ring": "do", "slot": "vi", "trap": "fl", "recline": "th", "granddad": "ck", "witness": "pt", "wail": "mu"}
## What else he says about the things that he can only look at.
const MORE := {"sh_bins": ["There's a scoop. I put a scoop in, and I scooped. It's the most fun I've had with a nail.", "Two inch, three inch, four inch. Who needs a four inch nail? What are they holding down?"],
	"sh_rakes": ["There's a leaf rake, a garden rake, and one with no tag. I asked. She said, \"That's mine.\""], "sh_drums": ["I tapped one. With a finger. Inez said, \"There it is.\""],
	"sh_uncles": ["That one looks like my uncle. He isn't. But he KNOWS he does."], "sh_cages": ["One of them's asleep in his food. He's got the whole day worked out."], "sh_food": ["It's forty pounds of birdseed. Who's he expecting?"],
	"sh_scale": ["There's one for a \"Current Resident\". That's everybody. That's a very POPULAR man."], "sh_boxwall": ["They've all got little windows, so that you can see you don't have any mail."],
	"sh_pills": ["There's a bottle up there with no label. He knows what it is. He says it's the glue for the labels."], "sh_block": ["He's folded down the corner on every page where somebody lies. It's nearly all corners."],
	"sh_slicer": ["He weighs his thumb first, and takes it off the total. He's the only honest thumb in town."], "sh_gramo": ["You have to wind it. It's a man, laughing, and he only laughs if you WORK for it."],
	"sh_dresser": ["There's one drawer that won't open. Tilda says that's what it's for."], "sh_chairs": ["One of them's got \"MINE\" cut in the bottom. It didn't say whose. That's a mystery with four legs."],
	"sh_pawned": ["There's a trophy for bowling. It says \"MOST IMPROVED\". Then he stopped. I'd like to know what happened."], "sh_glass": ["There's a ring with \"FOREVER\" inside. It's twelve dollars."],
	"sh_kit": ["A bucket, a smaller bucket, and one to carry the buckets. The Army's thought about buckets."], "sh_boxes2": ["Mabel says there's a diorama in every one. It just hasn't been MADE yet."],
	"sh_bolts": ["This one's called \"Dove\". This one's \"Stone\". This one's \"Regret\"."], "sh_dryers": ["Somebody's left a sheet in there. It's either very warm, or it's a very relaxed ghost."],
	"sh_final": ["He's drawn a man asleep on it. He's used a real pillow for the pillow."], "sh_cow": ["There's a part marked \"CHUCK\". I hope that's just what it's called."], "gr_carts": ["Somebody's left a quarter in one. It's bait. I took a photograph of it."],
	"gr_poster": ["\"IT'S FOOD WEEK.\" I asked what's next. Geneva said, \"Food week.\""], "gr_car": ["The seat's all the way back. Either it's a tall man, or somebody's been LYING in wait."], "corn_post": ["The straw goes that way, for a while. Then it stops. He got a ride."]}
const SHUT := ["bn", "cm"] # these never open
const PLACES := {"sh_row": {"door": "sh_hw", "notes": []}} # only for the tests: one of each, side by side


static func all() -> Dictionary: return {"hw": ShHardware, "do": ShDonuts, "vi": ShVideo, "fl": ShFlowers, "th": ShThrift, "ck": ShClocks, "pt": ShPets, "mu": ShMusic,
	"ta": ShQuick.Tailor, "la": ShQuick.Laundry, "an": ShQuick.Antiques, "cr": ShQuick.Cards, "mt": ShQuick.Beds, "pw": ShQuick.Pawn, "ar": ShQuick.Surplus, "ct": ShQuick.Crafts, "bi": ShQuick.Bikes, "ph": ShQuick.Drugs, "bu": ShQuick.Butcher, "po": ShQuick.Mail,
	"gr": ShGrocery, "bn": ShShut, "cm": ShShut}
## Every one that he can go in.
static func inside() -> Array: return all().keys().filter(func(id: String) -> bool: return id not in SHUT)
static func info(id: String) -> Dictionary: return all()[id].INFO
static func box() -> Dictionary: return Extras.box("shops")
static func num(k: String) -> int: return int(box().get(k, 0))


static func sub(k: String) -> Dictionary:
	if not box().get(k) is Dictionary: box()[k] = {}
	return box()[k]


static func add(k: String, n := 1) -> int:
	box()[k] = num(k) + n
	return num(k)


## How wide and how deep it is, and how far along the door.
static func size(id: String) -> Array: return info(id).get("size", [W, D, 5])


static func u(id: String, name_: String, look := "", reach := 1.7) -> Dictionary: return {"id": id, "name": name_, "look": look, "reach": reach}


# ================================================================ the building

static func build(p: Place, id: String, x: int, z: int) -> void:
	if id in SHUT:
		ShShut.build(p, id, x, z)
		return
	if id == "gr":
		ShGrocery.build(p, x, z)
		return
	var i := info(id)
	var h := "sh_" + id
	p.house(h, x, z, W, D, {"c": i.wall, "p": i.get("brick", 2), "rc": i.get("roof", "4a4448"), "roof": "flat"})
	p.room(h, i.name, x, z, W, D, Color(i.floor), i.get("floor_p", 1), Color(i.paint), i.get("paint_p", 0))
	p.door(x + 5, z + D, 0, {"id": h + "_door", "name": i.name, "c": i.trim})
	p.window(x + 1, z + D, 0, 3)
	p.window(x + 7, z + D, 0, 2)
	p.window(x + W, z + 5, 1, 2)
	p.put("board", x + 5.0, z + D + 0.1, 0, {"t": i.sign, "w": i.get("wide", 7.0), "c": i.trim, "tc": i.get("ink", "fff4e0"), "px": i.get("px", 0.36), "glow": i.get("glow", "ffe8c0")}, {"free": true})
	p.put(h + "_top", x + 5.0, z + D - 0.25, 0, {}, {"free": true, "y": 3.0}) # to be seen from down the street. Any farther back and it counts as something in the room
	p.put("tube", x + 2.8, z + 4.0, 0, {"lc": i.get("light", "fff0d8")}, {"free": true})
	p.put("tube", x + 7.4, z + 4.0, 0, {"lc": i.get("light", "fff0d8")}, {"free": true})
	all()[id].inside(p, x, z)
	p.spots[h] = Vector3(x + 5.5, 0, z + D + 1.4)
	p.spots[h + "_in"] = Vector3(x + 5.5, 0, z + D - 1.4)
	var here: Dictionary = p.get_meta("shops", {})
	here[id] = Vector2i(x, z)
	p.set_meta("shops", here)


static func place(key: String, p: Place) -> void:
	if key != "sh_row": return
	var l := all().keys()
	p.size_up("sh_row", 40 + l.size() * 14, 26, Places.GRASS, 6)
	p.ground(0, 18, p.w, 7, Places.WALK, 13)
	l.erase("gr")
	for i in l.size(): build(p, l[i], 4 + i * 14, 10)
	build(p, "gr", 4 + l.size() * 14, 4)
	ShCorn.build(p, p.w - 8.0, 16.0)


# ================================================================ opening hours

## In some parts of the story the clock stands still, and nobody shuts on him by day (Hours.trading).
static func open(id: String) -> bool:
	if Gear.wanted(id) and (not AfterHours.on() or G.hour >= 6.5 and G.hour < 20.5): return true # the story needs something from there. At night he can wait at the door
	return Hours.trading(info(id).hours[0], info(id).hours[1])


static func clock(h: float) -> String: return "midnight" if h >= 24.0 else "noon" if h == 12.0 else "%d %s" % [int(h) if h < 13.0 else int(h) - 12, "AM" if h < 12.0 else "PM"]


static func _within(p: Place, id: String, at: Vector3) -> bool:
	var c: Vector2i = p.get_meta("shops")[id]
	return Rect2(c.x, c.y, size(id)[0], size(id)[1]).grow(0.4).has_point(Vector2(at.x, at.z))


## Puts out the sign, locks up or opens up, and sees that there's somebody in. Nobody's ever locked in: they wait till he's gone.
static func _see_to(p: Place, id: String, here: Vector3) -> void:
	var i := info(id)
	var c: Vector2i = p.get_meta("shops")[id]
	var is_open := open(id)
	var sign := "sh_%s_hours" % id
	if not p.things.has(sign) or p.things[sign].get("open") != is_open:
		p.remove(sign)
		p.put("sh_hours", c.x + size(id)[2] - 0.7, c.y + size(id)[1] + 0.1, 0, {"open": int(is_open)}, u(sign, "Opening hours", "%s to %s. %s" % [clock(i.hours[0]), clock(i.hours[1]), i.hours[2]], 0.9).merged({"free": true}))
		p.things[sign]["open"] = is_open
		p.remove_meta("shops_in")
		p._note_writing(p.things[sign].node)
	var in_ := is_open or _within(p, id, here)
	if in_:
		p.unlock("sh_%s_door" % id)
		if not p.folk.has(i.who): p.person(i.who, c.x + i.stands[0], c.y + i.stands[1], i.stands[2])
	elif p.folk.has(i.who) or not p.has_meta("shut_" + id):
		p.drop(i.who)
		p.lock("sh_%s_door" % id, i.shut)
	if in_: p.remove_meta("shut_" + id)
	else: p.set_meta("shut_" + id, true)


const NEAR := 40.0 # farther off than this, nobody can see who's in
## Everything near him, all at once: when he's just gotten here. tick() goes around the stores after that, one at a time.
static func people(p: Place) -> void:
	if not p.has_meta("shops") or G.hero != "Norb" or Game.me == null or Game.me.norb == null or Game.me.place != p: return
	for id: String in p.get_meta("shops"): if _far(p, id, Game.me.norb.position) < NEAR: _see_to(p, id, Game.me.norb.position)


static func _far(p: Place, id: String, at: Vector3) -> float:
	var c: Vector2i = p.get_meta("shops")[id]
	return Vector2(at.x, at.z).distance_to(Vector2(c.x + size(id)[0] / 2, c.y + 5))


## From inside, the back of the sign on the door would hang in the air where the wall's cut away.
static func _signs(p: Place) -> void:
	if p.get_meta("shops_in", -9) == p.inside: return
	p.set_meta("shops_in", p.inside)
	for id: String in p.get_meta("shops"):
		var t: Dictionary = p.things.get("sh_%s_hours" % id, {})
		if t.has("node") and is_instance_valid(t.node): t.node.visible = p.inside < 0


static var _next := 0.0
static var _turn := 0
static func tick(g: Game, dt: float) -> void:
	if g.place == null or not g.place.has_meta("shops"): return
	_signs(g.place)
	_next -= dt
	if _next > 0.0 or g.norb == null or G.hero != "Norb": return
	_next = 0.2
	var l: Array = g.place.get_meta("shops").keys()
	if not g.place.has_meta("shops_seen"):
		g.place.set_meta("shops_seen", true)
		people(g.place)
	# at most one a go. The ones that are out of sight go home
	for i in l.size():
		_turn = (_turn + 1) % l.size()
		var id: String = l[_turn]
		if _far(g.place, id, g.norb.position) < NEAR:
			_see_to(g.place, id, g.norb.position)
			break
		if g.place.folk.has(info(id).who) and _far(g.place, id, g.norb.position) > NEAR + 10.0:
			g.place.drop(info(id).who)
			break


# ================================================================ what goes on in them

static func who(name_: String) -> String:
	for id: String in inside(): if info(id).who == name_: return id
	return ""


static func verb(id: String) -> String:
	for k: String in inside():
		var v: Dictionary = info(k).verbs
		if v.has(id): return v[id]
	return ""


static func use(s: Story, id: String) -> bool:
	if MORE.has(id):
		s.g.bark(Fresh.of([s.g.place.things[id].look] + MORE[id]))
		return true
	if id.begins_with("@"):
		var k := who(id.substr(1))
		if k == "" or G.hero != "Norb": return false
		if not await meet(s, k) and not await Neighbors.hello(s, id.substr(1)): await chatter(s, k)
		return true
	for k: String in inside():
		if info(k).verbs.has(id):
			await meet(s, k)
			return await all()[k].uses(s, id)
	return false


## The first time he comes in. True if that was now.
static func meet(s: Story, id: String) -> bool:
	if sub("met").has(id) or not s.g.place.folk.has(info(id).who): return false
	sub("met")[id] = true
	var sent := Gear.sent(id)
	await s.g.talk(all()[id].HELLO if sent.is_empty() else sent)
	G.save()
	return true


static func chatter(s: Story, id: String) -> void:
	await s.g.talk(Regulars.says(info(id).who, all()[id].TALK, add("t_" + id)))


## A question with a way out of it. -1 if he took it, or there's nobody he can pay.
static func pick(g: Game, said: Array, l: Array, no: String) -> int:
	g.lock()
	await g.say(said[0], said[1])
	var i := await g.ask(l + [no])
	g.hush()
	g.loose()
	return i if i >= 0 and i < l.size() else -1


## Whether that long's gone by since the last time, and if it has, it starts again.
static func rested(k: String, secs: float) -> bool:
	var next := float(box().get(k, 0.0))
	if G.seconds < next and next < G.seconds + secs + 1.0: return false
	box()[k] = G.seconds + secs
	return true


static func short(s: Story, id: String, cost: int, what := "") -> bool:
	if Purse.spend(cost, what): return false
	Sound.play("bonk", -8.0)
	await s.g.talk([[info(id).who, info(id).poor % (cost - Purse.cash())]])
	return true


## One of the big things. It turns up at home, in the pile.
static func buy(s: Story, thing: String) -> void:
	var g := s.g
	var id: String = SOLD_AT[thing]
	var q := Lair.find(thing)
	var cost := Loyal.off(id, PRICES[thing])
	if Lair.has(thing):
		g.bark("I've got mine. It's at home, being LOOKED at.")
		return
	if await pick(g, ["Norb", "%s It's $%d. (He's got $%d.)" % [info(id).wants, cost, Purse.cash()]], ["Buy it: $%d%s" % [cost, Purse.short(cost)]], "(Keep looking at it)") < 0: return
	if await short(s, id, cost, q[1]): return
	Lair.sub("own")[thing] = true
	Sound.play("win")
	g.ui.toast(q[1], "In the pile by the comics, in the basement.", Color("ffb070"))
	g.bark(q[8])
	G.save()


## A shift behind somebody else's counter. `m` makes the game, and `after` is what they say: badly, well, perfectly.
static func work(s: Story, id: String, m: ShJob, after: Array) -> void:
	var g := s.g
	var k := "next_" + id
	if G.seconds < float(box().get(k, 0.0)) and float(box().get(k, 0.0)) < G.seconds + REST + 1.0:
		m.free()
		await g.talk([[info(id).who, info(id).quiet]])
		return
	var out := {"pay": 0, "good": 0, "done": 0}
	var many := m.many()
	var cheer := m.cheer()
	m.o["out"] = out
	await g.play(m)
	if out.done == 0: return # he changed his mind
	g.fair_pay(out, many)
	box()[k] = G.seconds + REST
	var well := 2 if out.good >= many else 1 if out.pay > 0 else 0
	if out.pay > 0: Purse.earn(g, out.pay, "%s. %s" % [info(id).name, cheer % [out.good, many]])
	if well > 0: Loyal.shift(id)
	if well == 2: add("best_" + id)
	await g.talk([[info(id).who, after[well]]])
	G.save()


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool: return ShProps.prop(kind, m, o) or ShProps2.prop(kind, m, o) or ShProps3.prop(kind, m, o)


static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: shops, " + t)
	Purse.earn(g, 900)
	var key := "pudding" if g.get_place("pudding").has_meta("shops") else "sh_row"
	G.hour = 10.0
	g.set_hour(10.0, true)
	for t: String in SOLD_AT: # its own row, and nobody else's
		if Lair.THINGS.filter(func(q: Array) -> bool: return q[0] == t).size() != 1 or Lair.find(t)[3] != -5: bad.call("he'd pay for %s and get something else" % t)
	for id: String in inside():
		var i := info(id)
		g.set_hour(float(i.hours[0]) + 1.0, true)
		if g.get_place(key).get_meta("shops").has(id): await g.go(key, "sh_" + id)
		else: await g.go("sh_row", "sh_" + id)
		_see_to(g.place, id, g.norb.position)
		if not g.place.folk.has(i.who):
			bad.call("nobody's in at " + i.name)
			continue
		for t: String in i.verbs:
			if t.begins_with("lr_"): continue
			if not g.place.things.has(t):
				bad.call("no " + t)
				continue
			var to: Vector3 = g.place.things[t].at
			var way := g.place.path(g.norb.position, to)
			if way.is_empty() or way[-1].distance_to(to) > float(g.place.things[t].reach) + 0.2: bad.call("he can't get to " + t)
			await s.use(t)
		for n in Regulars.turns(i.who, all()[id].TALK) + 1: await s.use("@" + i.who)
		await all()[id].test(s, bad)
		s.right = 0
		for big: String in SOLD_AT:
			if SOLD_AT[big] != id: continue
			Lair.sub("own")[big] = true
			await s.use("lr_" + big)
		# shut, with him in and with him out
		if i.hours[1] < 24.0:
			g.set_hour(float(i.hours[1]) + 0.5, true)
			_see_to(g.place, id, g.place.spots["sh_%s_in" % id])
			if Hours.whole() and not g.place.folk.has(i.who): bad.call("they left him in the dark at " + i.name)
			_see_to(g.place, id, g.place.spots["sh_" + id])
			if Hours.whole() and g.place.folk.has(i.who): bad.call(i.name + " never shuts")
	if g.busy != 0: bad.call("he's stuck")

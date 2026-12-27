class_name YardSale
extends RefCounted
## Yard sales. The day after the trash goes, somebody or other has put what they couldn't throw away out on the lawn. There are three
## in town that day, never two on one street, and what's on the tables is what he builds things with. He can offer less, once.
## Extras.box("lf_sale"): "day" which one this is about, "gone" [what's been sold], "firm" [what they won't go down on], "n" how many things he's ever bought

const OPEN := [8.0, 16.5]
const MANY := 3
const NAMES := {"Woman With A Cash Box": "f0a8c0", "Man With Too Many Radios": "a8d0a0", "Girl In Charge Of Prices": "f0d070"}
const LOOKS := {
	"Woman With A Cash Box": {"skin": "e0ac88", "hair": "5a3a2a", "hair_style": "short", "top": "5a9a8a", "pat": 16, "legs": "e8dcc0", "shoes": "a85a3a", "hat": "straw", "belly": 0.3, "tall": 0.96},
	"Man With Too Many Radios": {"skin": "8e5e44", "hair": "5a5450", "hair_style": "ring", "glasses": "2a2a2a", "top": "d8a040", "straps": "5a3a2a", "legs": "5a5a4a", "belly": 0.5, "tall": 1.02},
	"Girl In Charge Of Prices": {"skin": "f0c8a8", "hair": "c87a3a", "hair_style": "pony", "top": "8a6ac8", "legs": "4a5a8a", "shoes": "f0f0f0", "badge": true, "tall": 0.66}}
const HELLO := {
	"Woman With A Cash Box": ["Everything on this table was a gift. Don't tell anybody.", "If it's got a sticker, it's for sale. If it's my husband, make an offer.", "I'm not attached to any of it. Be careful with that one.", "We're making room. For more."],
	"Man With Too Many Radios": ["They all work. That's the problem.", "My wife said one had to go. She didn't say which one of us picks.", "I'll throw in the batteries. There aren't any batteries.", "You look like you know your way around an antenna."],
	"Girl In Charge Of Prices": ["My parents are inside. I have full authority.", "The stickers are final. I made the stickers.", "I get ten percent. I asked for forty.", "We're closed for lemonade at two. It's two all day."]}
const YES := {"Woman With A Cash Box": "Sold. Quick, before I remember who gave it to me.", "Man With Too Many Radios": "It's going to a good home. I can tell by the coat.", "Girl In Charge Of Prices": "Fine. But you have to carry it yourself."}
const NO := {"Woman With A Cash Box": "Honey, I've got to look at it if you don't pay for it. It's the full price.", "Man With Too Many Radios": "I couldn't. It'd hear me.", "Girl In Charge Of Prices": "It has a sticker."}
const OUT := {"Woman With A Cash Box": "You've cleaned me out! There's only the table, and I borrowed the table.", "Man With Too Many Radios": "That's everything. There's only the radios left. They're not for sale.", "Girl In Charge Of Prices": "We're sold out. I'm going to tell them I did it all."}
const BYE := {"Woman With A Cash Box": "It'll be here. That's what I'm afraid of.", "Man With Too Many Radios": "Tell your friends. Tell them to bring a truck.", "Girl In Charge Of Prices": "Browsing is free until three."}
const SHORT := {"Woman With A Cash Box": "You're a little short, honey. So was the last fella.", "Man With Too Many Radios": "That's not quite it, friend. I counted twice.", "Girl In Charge Of Prices": "That's not enough. We did this in math."}
const ASIDES_ := ["Everything's got a sticker on it. Even the stickers.", "People's whole lives, on a folding table. For a quarter. It's the best archive in town.", "Somebody's selling the instructions, and somebody else bought the thing.", "I'm only looking. I've got one hand on my wallet, and it's MY hand."]
const MEDALS := {"lf_sale": ["Priced To Move", "Ten things, off ten tables. I've never paid the sticker. I've paid it NINE times.", "Buy ten things at yard sales."]}
const FACTS := ["A yard sale's called a tag sale in Connecticut. A garage sale, in Texas. It's the same lamp.", "Somebody bought a picture at a flea market for four dollars. There was a Declaration of Independence BEHIND it. I check behind everything.", ["@Man With Too Many Radios", "The first car radio cost a quarter of the car. People thought it'd put drivers to sleep."]]


static func box() -> Dictionary: return Extras.box("lf_sale")
static func medal(id: String) -> bool: return id == "lf_sale" and int(box().get("n", 0)) >= 10
static func left() -> Array: return [["Yard sales", mini(int(box().get("n", 0)), 10), 10, "Somebody's got tables out every few days, from the morning on. Look for the sign.", "People sell things off their lawns"]] if Streets.STAGE > 0 else []
static func on() -> bool: return TownDays.day() % TownDays.EVERY == 2 and G.hour >= OPEN[0] and G.hour < OPEN[1]


## What's been sold is only about today.
static func _today() -> Dictionary:
	var b := box()
	if int(b.get("day", -1)) != TownDays.day():
		b.day = TownDays.day()
		b.gone = []
		b.firm = []
	return b


# ================================================================ where

## Lawns with room for two tables: [the corner, whose street, whether the mailbox is to the left of it]
static func _lawns(p: Place) -> Array:
	if p.has_meta("lf_lawns"): return p.get_meta("lf_lawns")
	var l: Array = []
	for q: Array in p.get_meta("lf_numbers", []):
		var r := Roads.street_of(p, q[0])
		if r.is_empty() or q[1] == "300" or r.name == "Last Street": continue # they have their own ways of doing it there
		for x: float in [1.0, -6.0, 2.0, -7.0]:
			var a := Vector3(q[0].x + x, 0, r.at - 5.0)
			var ok := true
			for i in 11:
				for j in 5:
					var at := a + Vector3(i * 0.5, 0, j * 0.5)
					if p.hits(at, 0.3) or p.underfoot(at) in [13, 7] or p.room_of(at) >= 0:
						ok = false
						break
				if not ok: break
			if ok:
				l.append([a, r.name, x > 0.0])
				break
	p.set_meta("lf_lawns", l)
	return l


## Today's: [[corner, street]], a good way from each other. Always the same ones for the same day.
static func where(p: Place) -> Array:
	var d := TownDays.day()
	if p.get_meta("lf_sales_day", -1) == d: return p.get_meta("lf_sales")
	var l := _lawns(p).duplicate()
	l.sort_custom(func(a: Array, b: Array) -> bool: return hash([a[0], d]) < hash([b[0], d]))
	var out: Array = []
	for q: Array in l:
		if out.size() < MANY and out.all(func(k: Array) -> bool: return k[1] != q[1] and k[0].distance_to(q[0]) > 70.0): out.append(q)
	p.set_meta("lf_sales_day", d)
	p.set_meta("lf_sales", out)
	return out


static func settle(g: Game, p: Place, me: Vector3) -> void:
	var up: Dictionary = p.get_meta("lf_stalls", {}) # {corner: [nodes, who]}
	var due := {}
	if on():
		var l := where(p)
		for i in l.size(): if l[i][0].distance_to(me) < 48.0: due[l[i][0]] = [i, l[i][2]]
	for at: Vector3 in up.keys():
		if due.has(at) or g != null and p.inside < 0 and not Traffic.out_of_sight(g, at + Vector3(2.5, 0, 1), 200.0): continue
		_down(p, up[at])
		up.erase(at)
		p._mark_paths(Rect2i(floori(at.x) - 1, floori(at.z) - 1, 9, 6))
	for at: Vector3 in due:
		if up.has(at): continue
		up[at] = _up(p, at, due[at][0], due[at][1])
		p._mark_paths(Rect2i(floori(at.x) - 1, floori(at.z) - 1, 9, 6))
		break # one at a time
	p.set_meta("lf_stalls", up)


static func _up(p: Place, at: Vector3, i: int, right: bool) -> Array:
	var who: String = LOOKS.keys()[i]
	var l: Array = [
		p.put("lf_table", at.x + 1.0, at.z + 1.5, 0, {"n": absi(hash(at)) % 3}), p.put("lf_table", at.x + 3.7, at.z + 1.5, 0, {"n": absi(hash(at)) % 3 + 3}),
		p.put("boxes", at.x + 0.6, at.z + 0.3), p.put("lf_sale", at.x + (5.1 if right else -0.1), at.z + 2.3, 0, {}, {"free": true})]
	p.person(who, at.x + 2.35, at.z + 0.7, 0)
	return [l, who]


static func _down(p: Place, q: Array) -> void:
	for n: Node3D in q[0]:
		if not is_instance_valid(n): continue
		p.unblock(n)
		n.queue_free()
	var who: Person = p.folk.get(q[1])
	p.folk.erase(q[1])
	p.things.erase("@" + q[1])
	if is_instance_valid(who): who.queue_free()


# ================================================================ what

## What's on their tables: things he can build with, and a price. [[id, dollars]]
static func goods(who: String) -> Array:
	var d := TownDays.day()
	var l := Loot.FINDS.keys().filter(func(k: String) -> bool: return Loot.FINDS[k][2] != "food" and Loot.useful(k))
	l.sort_custom(func(a: String, b: String) -> bool: return hash([a, d]) < hash([b, d]))
	var i := LOOKS.keys().find(who)
	return l.slice(i * 3, i * 3 + 3).map(func(k: String) -> Array: return [k, 2 + absi(hash([k, d, who])) % 3])


static func hello(s: Story, who: String) -> bool:
	if not LOOKS.has(who): return false
	var g := s.g
	var b := _today()
	var first := true
	while true:
		var l := goods(who).filter(func(q: Array) -> bool: return not q[0] in b.gone)
		if l.is_empty():
			await g.talk([[who, OUT[who]]])
			return true
		var i := await Shops.pick(g, [who, (Fresh.of(HELLO[who]) if first else YES[who]) + " (Norb's got $%d.)" % Purse.cash()], l.map(func(q: Array) -> String: return "%s: $%d" % [Loot.FINDS[q[0]][0], q[1]]), "(That's all, thanks)")
		first = false
		if i < 0:
			await g.talk([[who, BYE[who]]])
			return true
		var k: String = l[i][0]
		var cost: int = l[i][1]
		if not k in b.firm:
			var j := await Shops.pick(g, ["Norb", "\"%s.\" It says $%d. There's a way of doing this." % [Loot.FINDS[k][0], cost]], ["Pay the $%d" % cost, "Offer $1"], "(Put it back)")
			if j < 0: continue
			if j == 1:
				if absi(hash([k, TownDays.day(), "no"])) % 5 < 3:
					b.firm.append(k)
					await g.talk([["Norb", Fresh.of(["One dollar. I'm not made of coats.", "I'll give you a dollar. It's a GOOD dollar.", "How about one? I've got it right here. It's warm."])], [who, NO[who]]])
					first = true
					continue
				cost = 1
		if not Purse.spend(cost):
			Sound.play("bonk", -8.0)
			await g.talk([[who, SHORT[who]]])
			return true
		b.gone.append(k)
		b.n = int(b.get("n", 0)) + 1
		G.finds[k] = int(G.finds.get(k, 0)) + 1
		Sound.play("item")
		g.ui.toast(Loot.FINDS[k][0], "It's in the coat. It's something to build with.")
		G.save()
	return true


# ================================================================

static func people(p: Place) -> void:
	if p.key != "pudding" or Streets.STAGE < 1 or G.hero != "Norb": return
	_lawns(p)
	settle(null, p, Game.me.norb.position if Game.me and is_instance_valid(Game.me.norb) and Game.me.place == p else Vector3(10, 0, 36))


static var _look := 0.4
static var _said := -1

static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding" or Streets.STAGE < 1 or G.hero != "Norb": return
	_look -= dt
	if _look > 0.0: return
	_look = 0.9
	settle(g, g.place, g.norb.position)
	if _said == TownDays.day() or g.norb.talking > 0.0: return
	for at: Vector3 in g.place.get_meta("lf_stalls"):
		if at.distance_to(g.norb.position) < 7.0:
			_said = TownDays.day()
			g.bark(Fresh.of(ASIDES_))


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"lf_sale":
			m.size = Vector3.ZERO
			for x: float in [-0.45, 0.45]: m.box(Vector3(x, 0.55, 0), Vector3(0.06, 1.1, 0.06), Color("8a6a44"))
			m.box(Vector3(0, 0.95, 0.04), Vector3(1.3, 0.62, 0.04), Color("f8e060")).say(Vector3(0, 0.95, 0.065), Vector3.ZERO, "SALE", 0.46, Color("b83a2a"))
		"lf_table":
			m.size = Vector3(1.9, 0.9, 0.8)
			m.box(Vector3(0, 0.74, 0), Vector3(1.9, 0.05, 0.8), Color("e4ded0"))
			for x: float in [-0.85, 0.85]:
				for z: float in [-0.32, 0.32]: m.box(Vector3(x, 0.36, z), Vector3(0.05, 0.72, 0.05), Color("7a8086"))
			var r := RandomNumberGenerator.new()
			r.seed = int(o.get("n", 0)) * 77 + 5
			for i in 6:
				var c := Color(Traffic.PAINT[r.randi() % Traffic.PAINT.size()]).lightened(0.15)
				var at := Vector3(-0.75 + i * 0.3, 0.77, r.randf_range(-0.18, 0.2))
				match r.randi() % 6:
					0: m.cyl(at, 0.09, 0.07, 0.18, c, 0, 0, 10) # a mug, or it was
					1: m.cyl(at, 0.09, 0.05, 0.05, Color("8a6a40"), 0, 0, 10).cyl(at + Vector3(0, 0.05, 0), 0.02, 0.02, 0.24, Color("8a6a40"), 0, 0, 6).cyl(at + Vector3(0, 0.26, 0), 0.13, 0.08, 0.16, c.lightened(0.3), 0, 0, 10) # a lamp
					2: m.box(at + Vector3(0, 0.1, 0), Vector3(0.26, 0.2, 0.12), c.darkened(0.2)).box(at + Vector3(-0.05, 0.1, 0.065), Vector3(0.1, 0.12, 0.01), Color("d8d0b8")).bar(at + Vector3(0.1, 0.2, 0), at + Vector3(0.16, 0.42, 0), 0.012, Color("a8aeb4")) # a radio
					3: for j in 3: m.box(at + Vector3(0, 0.025 + j * 0.05, 0), Vector3(0.2, 0.045, 0.27), c.lightened(j * 0.12)) # books
					4: m.box(at + Vector3(0, 0.15, 0), Vector3(0.24, 0.3, 0.03), Color("c8a050")).box(at + Vector3(0, 0.15, 0.017), Vector3(0.18, 0.24, 0.01), c) # somebody's picture
					5: m.ball(at + Vector3(0, 0.09, 0), Vector3(0.1, 0.1, 0.1), c, 0, 0, 6, 10)
			m.box(Vector3(0, 0.6, 0.405), Vector3(1.5, 0.24, 0.01), Color("d8503a"))
		_: return false
	return true


static func robot(g: Game) -> void:
	if Streets.STAGE < 1: return
	box().clear()
	TownDays.box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	var n := 0
	var streets := {}
	for i in 12:
		TownDays.box().d = i
		g.set_hour(11.0, true)
		if on() != (i % 3 == 2): push_error("ROBOT FAILED: a sale on the wrong day")
		if not on(): continue
		var l := where(p)
		if l.size() < MANY: push_error("ROBOT FAILED: only %d sales" % l.size())
		for q: Array in l:
			g.norb.position = p.nearest_free(q[0] + Vector3(2.5, 0, 4.0))
			for k in 5: settle(g, p, g.norb.position)
			var up: Dictionary = p.get_meta("lf_stalls")
			if not up.has(q[0]):
				push_error("ROBOT FAILED: nothing's out at %s" % q[0])
				continue
			streets[q[1]] = true
			var who: String = up[q[0]][1]
			if p.path(g.norb.position, p.nearest_free(p.folk[who].position + Vector3(0, 0, 1.7))).is_empty(): push_error("ROBOT FAILED: can't get to %s" % who)
			Purse.earn(g, 12)
			g.story.right = 0
			await hello(g.story, who)
			n += 1
	if not medal("lf_sale"): push_error("ROBOT FAILED: he's bought %s things" % box().get("n", 0))
	print("LF: %d sales on %d streets, %d lawns, %s things bought" % [n, streets.size(), _lawns(p).size(), box().get("n", 0)])

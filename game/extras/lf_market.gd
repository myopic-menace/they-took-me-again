class_name Market
extends RefCounted
## The farmers' market, on the market lot: every other day, from eight till three. Four stalls, somebody with a fiddle, and a woman with
## a basket who's lost her list. She remembers what everything on it was LIKE, and he works out what it is and who sells it.
## The stalls stand there empty the rest of the time.
## Extras.box("lf_market"): "day" which one this is about, "want" [three of ALL], "got" [what he's put in the basket], "asked", "n" baskets, "right" baskets with nothing wrong in them, "tips"

const OPEN := [8.0, 15.0]
const PAY := [0, 1, 2, 4] # for how many are right
const SHOPPER := "Woman With A Basket"
const FIDDLE := "Man With A Fiddle"
## Who's got what, and how she'd put it.
const STALLS := {
	"Tomato Grower": {"tomatoes": ["Tomatoes", "It's red, and nobody can agree if it's a fruit."], "corn": ["Sweet corn", "It's yellow, and it comes in its own bag."], "squash": ["A squash", "It's shaped like a bowling pin that's sat down."], "onions": ["Onions", "I cry every time, and I'm never even sad."]},
	"Beekeeper": {"honey": ["A jar of honey", "It's gold, and it's in no hurry to come out."], "comb": ["Honeycomb", "It's all little rooms, and you eat the walls."], "candle": ["A beeswax candle", "The bees made it, and you don't eat it. I did, once."], "sticks": ["Honey sticks", "It's the sweet kind that goes in a purse."]},
	"Pickle Maker": {"dills": ["Dill pickles", "They're long and green, and they crunch in church."], "beets": ["Pickled beets", "It turns everything else on the plate purple."], "relish": ["Relish", "It's for people who can't decide how big to cut a pickle."], "peppers": ["Hot peppers", "It's for my husband. He says nothing's too hot. We'll see."]},
	"Flower Farmer": {"sunflowers": ["Sunflowers", "They're taller than my nephew, and they've got better posture."], "basil": ["Basil in a pot", "You put it on pizza, and it's still alive."], "moss": ["A pot of moss", "It's green, it's soft, and it's never going to bloom."], "bulbs": ["Tulip bulbs", "They look just like onions. They're NOT the onions."]}}
const WHERE := {"Tomato Grower": Vector2(4.6, 4.2), "Beekeeper": Vector2(12.4, 4.2), "Pickle Maker": Vector2(20.2, 4.2), "Flower Farmer": Vector2(4.6, 10.6), FIDDLE: Vector2(20.4, 11.4), SHOPPER: Vector2(12.8, 14.2)} # from the corner of the lot
const TINT := {"Tomato Grower": "c84a3a", "Beekeeper": "e0a830", "Pickle Maker": "5a9a4a", "Flower Farmer": "b86ab0"}
const NAMES := {"Tomato Grower": "ff9a80", "Beekeeper": "f8cc60", "Pickle Maker": "a0d880", "Flower Farmer": "e0a0e0", "Man With A Fiddle": "d8b080", "Woman With A Basket": "a8d8e8"}
const LOOKS := {
	"Tomato Grower": {"skin": "c88a68", "hair": "6a4a38", "hair_style": "short", "beard": "full", "top": "c85a4a", "pat": 16, "straps": "4a5a7a", "legs": "4a5a7a", "hat": "straw", "belly": 0.5, "tall": 1.03},
	"Beekeeper": {"skin": "6e4a38", "hair": "b8b0a8", "hair_style": "bun", "top": "f4f0e0", "legs": "f4f0e0", "shoes": "6a5a40", "hat": "straw", "tall": 0.94},
	"Pickle Maker": {"skin": "ecc4a4", "hair": "c86a3a", "hair_style": "ring", "glasses": "3a6a3a", "top": "e8e0c8", "straps": "4a7a3a", "legs": "5a5040", "tall": 1.0},
	"Flower Farmer": {"skin": "b87450", "hair": "1e1a1e", "hair_style": "neck", "top": "b83a68", "legs": "5a6a4a", "shoes": "4a6a4a", "belly": 0.2, "tall": 0.97},
	"Man With A Fiddle": {"skin": "dcae8e", "hair": "8a8078", "hair_style": "long", "beard": "tache", "top": "f0e8d8", "coat": "5a4636", "legs": "3a3430", "tall": 1.06},
	"Woman With A Basket": {"skin": "e8bc9c", "hair": "a8a0a0", "hair_style": "curlers", "glasses": "a84a6a", "top": "5a8ab0", "pat": 16, "legs": "e0d4c0", "belly": 0.4, "tall": 0.92}}
const HELLO := {
	"Tomato Grower": ["Go ahead and squeeze one. Gently. I said gently.", "Picked them this morning. They haven't noticed yet.", "The ugly ones taste better. I tell my brother that."],
	"Beekeeper": ["Forty thousand of them did this. I only drove.", "Nobody's been stung today. It's early.", "They're good workers. They won't discuss the queen."],
	"Pickle Maker": ["Anything will hold still long enough to pickle.", "Take a toothpick. Take a pickle. Leave the toothpick.", "This batch is mild. This batch is not. I've lost the labels."],
	"Flower Farmer": ["Smell that one. No, the other one. That one's a sponge.", "They last a week in water. So would I.", "I plant them in rows. They do what they like after that."]}
const EATEN := {"tomatoes": "I ate it like an apple. There's no law. I checked for a law.", "corn": "I bought it from the man who GREW it. There's no middle. Somebody's very upset about that, in an office.", "squash": "It's a decoration, a dinner and a doorstop. That's three jobs. It ought to have a union.", "onions": "It's all layers. I got to the middle, and it was just more onion. I should've stopped at the coat.",
	"honey": "Every spoonful's two million flowers. They've got records. I'd love to see the records.", "comb": "Six sides. Every time. Nobody TOLD them six. That's how you know somebody told them.", "candle": "It smells like a church and a picnic. I'm saving it for a blackout. There's one coming.", "sticks": "It's a straw, and it's got honey in it. It's the only straw I trust.",
	"dills": "Crunch. Somebody three stalls down turned around.", "beets": "My fingers are pink. I'll have to be careful what I touch. They'd have me in an hour.", "relish": "It's a pickle that's been redacted.", "peppers": "It's not hot. It's not. ...I can hear my ears.",
	"sunflowers": "They all face the same way. Nobody asks what they're LOOKING at.", "basil": "I'll put it by the basement window. It can keep watch.", "moss": "It's just getting on with it. No flowers, no speeches. I bought it a pot.", "bulbs": "You bury it, and you wait six months. That's a dead drop. I've BOUGHT a dead drop."}
const TUNES := [["Something quick", [7, 9, 11, 12, 11, 9, 7, 4, 5, 7, 9, 5, 4, 2, 0, 0], 0.17], ["Something slow", [0, 4, 7, 9, 7, 4, 5, 2, 0], 0.42], ["Something for walking", [0, 0, 7, 7, 5, 4, 2, 4, 5, 5, 4, 2, 0, 7, 0], 0.27]]
const KEEPS := ["lf_market"]
const MEDALS := {"lf_market": ["Good With Produce", "She said what it was LIKE, and I said what it was. That's the whole job. That's all a detective is.", "Fill three baskets at the farmers' market with nothing wrong in them."]}
const FACTS := ["Carrots used to be purple. Somebody in Holland made them orange. On purpose. For a king.", "A tomato's a berry. A strawberry isn't. Somebody in an office decided that, and then went to lunch.", "There's one kind of banana in every store in America. ONE. They're all the same banana. I'd like to know who picked it.",
	["@Beekeeper", "A bee makes a twelfth of a teaspoon of honey. In its life. Think about that when you're having toast."], ["@Man With A Fiddle", "A fiddle and a violin are the same thing. It depends who's asking."], ["@Pickle Maker", "They've found pickles that were four thousand years old. They were fine."]]


static func box() -> Dictionary: return Extras.box("lf_market")
static func num(k: String) -> int: return int(box().get(k, 0))
static func medal(id: String) -> bool: return id == "lf_market" and num("right") >= 3
static func there() -> bool: return Streets.STAGE > 0 and Streets.out("market")
static func on() -> bool: return TownDays.day() % 2 == 0 and G.hour >= OPEN[0] and G.hour < OPEN[1]
static func corner() -> Vector2i: return Streets.GROUNDS.market[0].position
static func left() -> Array: return [["Baskets filled", mini(num("right"), 3), 3, "The farmers' market is every other day, till three. Somebody there has lost her list.", "There's a lot downtown with a sign that says MARKET"]] if there() else []
static func food(who: String, k: String) -> bool: return who != "Flower Farmer" and k != "candle"
static func sells(who: String) -> Array: return STALLS[who].keys()
static func of(id: String) -> Array:
	for who: String in STALLS: if STALLS[who].has(id): return STALLS[who][id]
	return ["", ""]


## Her list, and what's in the basket, are only about today.
static func _today() -> Dictionary:
	var b := box()
	if int(b.get("day", -1)) != TownDays.day():
		b.day = TownDays.day()
		b.want = []
		b.got = []
		b.asked = false
	return b


# ================================================================ the lot

static func street(p: Place) -> void:
	if not there(): return
	var r: Rect2i = Streets.GROUNDS.market[0]
	var c := Vector2(r.position)
	p.ground(r.position.x + 1, r.position.y + 1, r.size.x - 2, r.size.y - 1, Color("a89a7c"), 9)
	for who: String in STALLS:
		var at: Vector2 = c + WHERE[who]
		p.put("lf_stall", at.x, at.y + 0.95, 0, {"c": TINT[who]})
		p.put("lf_awning", at.x, at.y - 1.0, 0, {"c": TINT[who]})
	p.put("picnic", c.x + 12.4, c.y + 10.2)
	p.put("hay", c.x + 22.6, c.y + 11.0, 90)
	p.put("hay", c.x + 22.9, c.y + 13.0, 80)
	p.put("lf_marketsign", c.x + 3.0, c.y + 16.2)


static func people(p: Place) -> void:
	if p.key != "pudding" or not there() or G.hero != "Norb": return
	var me: Vector3 = Game.me.norb.position if Game.me and is_instance_valid(Game.me.norb) and Game.me.place == p else Vector3.ZERO
	for i in 7: settle(null, p, me)


## Everybody's there while it's open and he's near, one more at a time. They go home when he isn't looking.
static func settle(g: Game, p: Place, me: Vector3) -> void:
	var c := corner()
	var mid := Vector3(c.x + 12.5, 0, c.y + 9)
	var near: bool = mid.distance_to(me) < 52.0
	for who: String in WHERE:
		var there_: bool = p.folk.has(who)
		if there_ and p.folk[who].has_meta("busy"): continue # somebody's mission has her, wherever that is
		if on() and near:
			if there_: continue
			var at := Vector3(c.x + WHERE[who].x, 0, c.y + WHERE[who].y)
			if g != null and p.inside < 0 and at.distance_to(me) < 14.0 and not Traffic.out_of_sight(g, at, 60.0): continue
			var q := p.person(who, at.x, at.z, 0.0 if who != FIDDLE else -20.0)
			if who == FIDDLE: _fiddle(q)
			if who == SHOPPER: _basket(q)
			if STALLS.has(who): _goods(p, who, true)
			return
		elif there_:
			var q: Person = p.folk[who]
			if g != null and near and not Traffic.out_of_sight(g, q.position, 60.0): continue
			p.folk.erase(who)
			p.things.erase("@" + who)
			q.queue_free()
			_goods(p, who, false)


## What's on the table comes and goes with whoever's behind it.
static func _goods(p: Place, who: String, out_: bool) -> void:
	var l: Dictionary = p.get_meta("lf_goods", {})
	if l.has(who) and is_instance_valid(l[who]): l[who].queue_free()
	l.erase(who)
	if out_: l[who] = p.put("lf_goods", corner().x + WHERE[who].x, corner().y + WHERE[who].y + 0.95, 0, {"of": who}, {"free": true})
	p.set_meta("lf_goods", l)


static func _fiddle(q: Person) -> void:
	var m := Kit.Mesher.new()
	var w := Color("a05a2a")
	m.ball(Vector3(0.12, 1.2, 0.26), Vector3(0.12, 0.05, 0.16), w, 0, 0.1, 5, 10).ball(Vector3(0.14, 1.21, 0.42), Vector3(0.09, 0.045, 0.1), w, 0, 0.1, 5, 10).bar(Vector3(0.14, 1.22, 0.48), Vector3(0.18, 1.26, 0.74), 0.018, Color("3a2418")).bar(Vector3(-0.22, 1.16, 0.4), Vector3(0.42, 1.34, 0.44), 0.01, Color("e8dcc0"))
	q.add_child(Kit.show(m.done()))


static func _basket(q: Person) -> void:
	var m := Kit.Mesher.new()
	m.cyl(Vector3(0.32, 0.62, 0.1), 0.2, 0.15, 0.2, Color("b88a50"), 0, 0, 12).cyl(Vector3(0.32, 0.81, 0.1), 0.17, 0.17, 0.02, Color("6a4a28"), 0, 0, 12).bar(Vector3(0.14, 0.8, 0.1), Vector3(0.32, 1.0, 0.1), 0.015, Color("9a7040")).bar(Vector3(0.5, 0.8, 0.1), Vector3(0.32, 1.0, 0.1), 0.015, Color("9a7040"))
	q.add_child(Kit.show(m.done()))


# ================================================================ what's said

static func hello(s: Story, who: String) -> bool:
	if not WHERE.has(who): return false
	if who == SHOPPER and SdFork.asks(s.g): return false # that's about something else, on her own lawn
	if who == SHOPPER: await _shopper(s)
	elif who == FIDDLE: await _plays(s)
	else: await _stall(s, who)
	return true


static func _list(b: Dictionary) -> Array: return b.want.map(func(k: String) -> Array: return [SHOPPER, of(k)[1]])


static func _shopper(s: Story) -> void:
	var g := s.g
	var b := _today()
	if not b.want.is_empty():
		if b.got.size() < b.want.size():
			await g.talk([[SHOPPER, Fresh.of(["That's not three yet. I'll go over it again.", "Still looking? So am I. I've checked both pockets."])]] + _list(b))
			return
		var n: int = b.want.filter(func(k: String) -> bool: return k in b.got).size()
		var wrong: Array = b.got.filter(func(k: String) -> bool: return not k in b.want)
		b.want = []
		b.got = []
		b.n = num("n") + 1
		if n == 3: b.right = num("right") + 1
		await g.talk([["Norb", "One basket. As described."]] + ([[SHOPPER, "That's it! That's all of it! It was in my other coat, you know. The list."], [SHOPPER, Fresh.of(["You'd be surprised how many people bring me a cabbage.", "How did you do that? My husband's had forty years, and he brings me string.", "You listen. Nobody listens. They all just start naming vegetables."])]] if n == 3 else \
			[[SHOPPER, "%s? Well. That's very nice, too." % of(wrong[0])[0]], [SHOPPER, "%s" % ["I'll have to think of another dinner. All of it.", "One of them's right. That's a side dish.", "Two out of three! That's nearly a meal."][n]]]))
		if PAY[n] > 0: Purse.earn(g, PAY[n], "She let him keep the change")
		G.save()
		return
	if b.asked:
		await g.talk([[SHOPPER, Fresh.of(["I'm all set for today. I'm only here for the fiddle now.", "I've got everything. I'm just enjoying knowing it.", "Next time I'll write it down. I said that last time."])]])
		return
	await g.talk([[SHOPPER, "Young man? You've got a noticing sort of face."], ["Norb", "I've been TOLD that."], [SHOPPER, "I've come out without my list. There were three things on it. I can remember what they were like. I can't remember what they were."]] if num("n") == 0 else \
		[[SHOPPER, Fresh.of(["Oh, good, it's you. I've done it again.", "I wrote it down this time. I've left it by the phone.", "I had a list. I've got a shopping bag full of old lists, and not that one."])]])
	var i := await Shops.pick(g, ["Norb", "Three things, and all she's got is a description."], ["\"Describe them. Leave nothing out.\""], "\"I'm on a case.\"")
	if i < 0: return
	b.asked = true
	var l: Array = []
	for w: String in STALLS: l.append_array(STALLS[w].keys())
	l.shuffle()
	b.want = l.slice(0, 3)
	b.got = []
	await g.talk(_list(b) + [[SHOPPER, "Here's my purse. They all know me. Just put it in the basket."]])
	g.ui.toast("Three things off the stalls", "She'll go over it again if he asks. What's in the basket stays in the basket.")
	G.save()


static func _stall(s: Story, who: String) -> void:
	var g := s.g
	var b := _today()
	var l := sells(who)
	var for_her: bool = b.want.size() > b.got.size()
	var i := await Shops.pick(g, [who, Fresh.of(HELLO[who]) + ("" if for_her or who == "Flower Farmer" else Bites.have())], l.map(func(k: String) -> String: return "For her basket: %s" % STALLS[who][k][0] if for_her else Bites.row(STALLS[who][k][0], 1) if food(who, k) else "%s: $1" % STALLS[who][k][0]), "(Go over her list again)" if for_her else "(Keep walking)")
	if i < 0:
		if for_her: await g.talk(b.want.map(func(k: String) -> Array: return ["Norb", "\"%s\"" % of(k)[1]]) + [["Norb", "That's %s in the basket." % ["nothing", "one", "two"][b.got.size()]]])
		return
	var k: String = l[i]
	if for_her:
		if k in b.got:
			g.bark("That's in there already. Nobody needs two.")
			return
		b.got.append(k)
		Sound.play("item")
		g.bark("That's three. Back to the lady with the basket." if b.got.size() == b.want.size() else Fresh.of(["In it goes. I'm committed.", "That's the one. I'd put a DOLLAR on it. It's her dollar.", "It fits the description. It fits it too well."]))
		return
	if not Purse.spend(1):
		Sound.play("bonk", -8.0)
		await g.talk([[who, "You're a dollar short. It's only a dollar."]])
		return
	Eats.had(g, EATEN[k], "munch" if food(who, k) else "rustle", 1 if food(who, k) else -1)
	G.save()


static func _plays(s: Story) -> void:
	var g := s.g
	var i := await Shops.pick(g, [FIDDLE, Fresh.of(["A dollar in the case, and you pick.", "I know three songs. I know them very well.", "I play for the vegetables, mostly. They're a quiet crowd."])], TUNES.map(func(q: Array) -> String: return "%s: $1" % q[0]), "(Just listen)")
	if i < 0:
		g.bark(Fresh.of(["He's got his eyes shut. I could be anybody.", "It's got four strings. He's only using three. He's SAVING one.", "My foot's tapping. I didn't authorize that."]))
		return
	if not Purse.spend(1):
		await g.talk([[FIDDLE, "That's all right. You can hum it."]])
		return
	var b := box()
	b.tips = num("tips") + 1
	g.lock()
	for n: int in TUNES[i][1]:
		Sound.play("cn_pin", -4.0, pow(2.0, (n - 5) / 12.0))
		await g.wait(TUNES[i][2])
	g.loose()
	g.bark(Fresh.of(["That was over very fast. I want my dollar to have lasted.", "I felt something. In my chest. It was either the music or the fizz.", "There's a message in that. Every fourth note. ...No. It's just nice."]))


# ================================================================

static var _look := 0.2

static func tick(g: Game, dt: float) -> void:
	if g.place.key != "pudding" or not there() or G.hero != "Norb": return
	_look -= dt
	if _look > 0.0: return
	_look = 0.6
	settle(g, g.place, g.norb.position)


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var c := Color(o.get("c", "c84a3a"))
	var wood := Color("a8804e")
	match kind:
		"lf_stall":
			m.size = Vector3(3.4, 0.95, 0.9)
			m.box(Vector3(0, 0.82, 0), Vector3(3.4, 0.07, 0.9), wood).box(Vector3(0, 0.6, 0.42), Vector3(3.3, 0.38, 0.03), c)
			for i in 6: m.box(Vector3(-1.38 + i * 0.55, 0.6, 0.44), Vector3(0.27, 0.38, 0.015), Color("f0e8d8"))
			for x: float in [-1.6, 1.6]:
				for z: float in [-0.36, 0.36]: m.box(Vector3(x, 0.4, z), Vector3(0.08, 0.8, 0.08), wood.darkened(0.2))
		"lf_awning": # behind them, and leaning back, so that it's never in front of anybody
			m.size = Vector3(3.6, 2.4, 0.5)
			for x: float in [-1.7, 1.7]: m.box(Vector3(x, 1.2, 0.1), Vector3(0.09, 2.4, 0.09), wood.darkened(0.1))
			for i in 8: m.at(Vector3(-1.575 + i * 0.45, 2.25, 0.2), Vector3(18, 0, 0)).box(Vector3.ZERO, Vector3(0.45, 0.05, 1.2), c if i % 2 else Color("f0e8d8")).at()
			for i in 3: m.box(Vector3(-1.05 + i * 1.05, 0.3, 0.05), Vector3(0.8, 0.6, 0.45), [wood, wood.lightened(0.1), wood.darkened(0.1)][i])
		"lf_marketsign":
			m.size = Vector3(3.2, 2.0, 0.3)
			for x: float in [-1.45, 1.45]: m.box(Vector3(x, 0.95, 0), Vector3(0.14, 1.9, 0.14), wood.darkened(0.2))
			m.box(Vector3(0, 1.5, 0.04), Vector3(3.3, 0.85, 0.08), Color("3a6a4a")).say(Vector3(0, 1.5, 0.09), Vector3.ZERO, "MARKET", 0.62, Color("f8ecc8"))
		"lf_goods":
			m.size = Vector3.ZERO
			var r := RandomNumberGenerator.new()
			r.seed = 7
			for i in 4:
				var at := Vector3(-1.2 + i * 0.8, 0.86, 0.02)
				m.box(at + Vector3(0, 0.07, 0), Vector3(0.68, 0.14, 0.66), wood.lightened(0.15))
				match o.get("of", ""):
					"Tomato Grower":
						for j in 7: # a crate of each
							var k := at + Vector3((j % 3 - 1) * 0.2, 0.18, (j / 3 - 1) * 0.2)
							if i == 1: m.at(k, Vector3(90, 0, 0)).cyl(Vector3(0, -0.12, 0), 0.05, 0.07, 0.24, Color("f0cc50"), 0, 0, 7).at()
							else: m.ball(k, Vector3(0.1, 0.1, 0.1) if i != 2 else Vector3(0.09, 0.09, 0.15), Color(["d83a2a", "", "e8b040", "e0c8a0"][i]).lightened(r.randf() * 0.12), 0, 0, 4, 8)
					"Beekeeper", "Pickle Maker":
						var bee: bool = o.of == "Beekeeper"
						for j in 6:
							var k := at + Vector3((j % 3 - 1) * 0.21, 0.14, (j / 3) * 0.28 - 0.14)
							m.cyl(k, 0.075, 0.075, 0.2, Color((["f0a820", "f8d060", "e8d8a0", "f0b840"] if bee else ["6a9a3a", "8a2a4a", "a0b050", "d84a2a"])[i]), 0, 0.1, 8).cyl(k + Vector3(0, 0.2, 0), 0.08, 0.08, 0.04, Color("e8e4d8"), 0, 0, 8)
					"Flower Farmer":
						for j in 5:
							var k := at + Vector3((j % 3 - 1) * 0.2, 0.14, (j / 3) * 0.26 - 0.12)
							if i == 3: m.ball(k + Vector3(0, 0.05, 0), Vector3(0.07, 0.09, 0.07), Color("b8804a"), 0, 0, 4, 7)
							elif i == 0: m.bar(k, k + Vector3(0, 0.55, 0), 0.015, Color("4a7a3a")).ball(k + Vector3(0, 0.6, 0.02), Vector3(0.13, 0.13, 0.04), Color("f8c830"), 0, 0, 4, 9).ball(k + Vector3(0, 0.6, 0.05), Vector3(0.06, 0.06, 0.03), Color("5a3a20"), 0, 0, 4, 7)
							else: m.cyl(k, 0.08, 0.06, 0.12, Color("b8643a"), 0, 0, 8).ball(k + Vector3(0, 0.19 if i == 1 else 0.13, 0), Vector3(0.1, 0.12 if i == 1 else 0.05, 0.1), Color("5a9a40" if i == 1 else "3e6a34"), 0, 0, 4, 8)
		_: return false
	return true


static func robot(g: Game) -> void:
	var seen := {}
	for who: String in STALLS:
		for k: String in STALLS[who]:
			if seen.has(k): push_error("ROBOT FAILED: two stalls sell %s" % k)
			seen[k] = true
			if not EATEN.has(k) or EATEN[k].length() > 120: push_error("ROBOT FAILED: nothing good to say about %s" % k)
	if not there(): return
	box().clear()
	TownDays.box().clear()
	await g.go("pudding", "porch")
	var p := g.place
	var c := corner()
	g.set_hour(10.0, true)
	day_is(0)
	g.norb.position = p.nearest_free(Vector3(c.x + 9, 0, c.y + 13))
	for i in 8: settle(null, p, g.norb.position)
	for who: String in WHERE:
		if not p.folk.has(who): push_error("ROBOT FAILED: %s isn't there" % who)
		elif p.path(g.norb.position, p.nearest_free(p.folk[who].position + Vector3(0, 0, 0.6 if not STALLS.has(who) else 2.0))).is_empty(): push_error("ROBOT FAILED: can't get to %s" % who)
	for round_ in 3:
		day_is(round_ * 2)
		for i in 6:
			g.story.right = 0
			if _today().want.is_empty(): await _shopper(g.story)
		if _today().want.size() != 3: push_error("ROBOT FAILED: she never asked")
		box().got = box().want.duplicate()
		await _shopper(g.story)
	if not medal("lf_market"): push_error("ROBOT FAILED: %d baskets" % num("right"))
	Purse.earn(g, 20)
	for who: String in WHERE: await hello(g.story, who)
	g.set_hour(17.0, true)
	g.norb.position = p.nearest_free(Vector3(0, 0, 90))
	for i in 8: settle(null, p, g.norb.position)
	if p.folk.has(SHOPPER): push_error("ROBOT FAILED: they've stayed all night")
	print("LF: market, %d baskets" % num("right"))


static func day_is(n: int) -> void: TownDays.box().merge({"d": n, "h": G.hour}, true)

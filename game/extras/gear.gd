class_name Gear
extends RefCounted
## Proper equipment: one thing in each of seven stores that makes him better at something, for as long as he lives. Each costs a
## few days' work, each is something he can feel, and some missions can't be done without one (Gear.need). What Good Boy Points
## buy is in treats.gd: the two go together. The stronger it is, the more it costs. The main story needs four things that he has
## to save up for (steps() below): film, the overshoes, the eyeglass, and having his coat taken up, which is Mom's and costs points.
##
## Extras.box("gear"): own {id: true}. The effects are read in traits.gd, game.gd, loot.gd and standing.gd.

## id: [name, dollars, the store (shops.gd), where in it, turned, what it does, what whoever sells it says, what he says once it's his]
const ALL := {
	"zinc": ["Zinc for his nose", 8, "ph", [8.7, 6.5], 15, "The sun takes twice as long to get to him.", "(It's for the nose. It's quite white.) IT'S FOR THE NOSE!", "I've got a white nose. From above, I'm a very small cloud."],
	"cards": ["Fifty cards that say \"BUSY\"", 20, "po", [1.2, 2.6], 60, "People tire him out a lot less.", "Man ordered fifty of these and never picked them up. I guess he was.", "I hand one over, and I go. It's the best conversation I've ever had."],
	"lamp": ["A miner's lamp", 28, "hw", [7.7, 6.7], 15, "He finds something in more drawers. And it gets him down dark holes.", "Straps on over a hat. Even that hat.", "It goes where I look. So now everybody KNOWS where I'm looking. I'll have to look somewhere else first."],
	"felt": ["Felt overshoes", 32, "ar", [8.7, 6.4], 15, "He sneaks faster, and guards have to be closer to notice him.", "Walk to the door and back. ...Have you gone yet?", "I can't hear my own feet. I keep checking they came with me."],
	"flask": ["A half gallon thermos", 48, "pw", [1.2, 6.6], 60, "Fizz lasts a lot longer.", "Belonged to a crossing guard. He never once had to go home for lunch, my friend.", "It holds SIX cans. It's not a drink any more. It's a supply line."],
	"point": ["A telescoping pointer", 60, "an", [1.2, 6.7], 60, "People he explains to drop off a lot sooner.", "I know what that's for. It's the only thing in here I know what it's for.", "It goes out to four feet. I've never had an argument with four feet of REACH before."],
	"loupe": ["A jeweler's eyeglass", 40, "ck", [8.6, 6.4], 15, "Every case he closes pays $2 more, and it's worth 3 more credibility.", "Ten times larger. Please do not look at me with it. I know what is there.", "I looked at my thumb. There's a whole THUMB in there."]}
## Things a mission can need that aren't his to wear: no effect, nobody takes them off him, and whoever put them here sells them.
## [name, dollars, where, as it's said]. has(), give(), price(), need() and where() know them.
## The same as what it does, when it's Norb who's saying it.
const MINE := {"zinc": "The sun would take twice as long to get to me.", "cards": "People would tire me out a lot less.", "lamp": "I'd find something in more drawers. And I could go down dark holes.", "felt": "I'd sneak faster. Guards would have to be closer to notice me.",
	"flask": "My Fizz would last a lot longer.", "loupe": "Every case would pay $2 more, and I'd be more credible. By three.", "point": "I'd explain, and they'd drop off a lot sooner."}
const MORE := {"lens": ["A zoom lens", 30, "Circuit Barn"]}
const KIND := {"zinc": ", the drugstore", "lamp": ", the hardware store", "felt": ", the surplus store", "flask": ", the pawn shop", "loupe": ", the clock shop", "point": ", the antique shop"} # the map calls them that
## The word on the cards, in strokes: from and to, a letter to each step across and two up.
const BUSY := [[0, 0, 0, 2], [0, 2, 0.6, 1.5], [0.6, 1.5, 0, 1], [0, 1, 0.65, 0.5], [0.65, 0.5, 0, 0], [1.2, 2, 1.2, 0], [1.2, 0, 1.8, 0], [1.8, 0, 1.8, 2],
	[3.0, 2, 2.4, 2], [2.4, 2, 2.4, 1], [2.4, 1, 3.0, 1], [3.0, 1, 3.0, 0], [3.0, 0, 2.4, 0], [3.6, 2, 3.9, 1], [4.2, 2, 3.9, 1], [3.9, 1, 3.9, 0]]
const POCKETS := 3
const ORDER := ["zinc", "cards", "lamp", "felt", "loupe", "flask", "point"] # by price
const KEEPS := ["gear"]
const NEWS := {"gear": {"when": ["card", 4], "in": "pudding", "moot": "ge_felt", "say": ["Proper equipment", "I looked in at the army surplus. There's a pair of overshoes in there that would CHANGE me. I'll bet every store's got one."], "c": "e8c040"}}
const MEDALS := {"ge_all": ["The Right Tool", "Seven stores. Seven things. I rattle a bit, and then I put the overshoes on, and I don't.", "Buy all seven pieces of proper equipment in the stores around town."]}
const FACTS := ["The first flashlights only worked for a second or two. That's why it's a FLASH light. Then somebody held still.", "The thermos was invented to keep things cold. Nobody asked it about soup.",
	["@Edith", "She can tell what you did in the war by how you tie a knot. She looked at mine. She said, \"Which side?\""]]


static func box() -> Dictionary: return Extras.box("gear")
static func has(id: String) -> bool: return box().get("own", {}).has(id)
## Whether it's doing him any good. What he owns and what it does are kept apart: somebody may be holding on to it for him.
static func worn(id: String) -> bool: return has(id) and id in on() and not held(id)
static func held(id: String) -> bool: return box().get("held", {}).has(id)
## What's in the three pockets inside his coat (lining.gd). The rest stays home, and does nothing. A save from before there were pockets
## has the best three in them.
static func on() -> Array:
	if not box().has("on"):
		if many() == 0: return []
		box()["on"] = ORDER.filter(has).slice(-POCKETS)
	return box().on
## This one goes in that pocket, instead of what's there. In one that isn't there yet, it's one more.
static func swap(i: int, id: String) -> void:
	var l := on()
	if id in l or not has(id): return
	if i < l.size(): l[i] = id
	elif l.size() < POCKETS: l.append(id)
static func leave(id: String) -> void: on().erase(id)
## Somebody's holding on to it till that part's over (true), or he's got it back.
static func hold(id: String, on: bool) -> void:
	if not box().has("held"): box()["held"] = {}
	if on: box().held[id] = true
	else: box().held.erase(id)
## What could be taken off him now. Never what the story's just had him buy.
static func takeable() -> Array: return ORDER.filter(func(id: String) -> bool: return worn(id) and str(Game.me.story.now.get("id", "")) != "ge_" + id)
static func many() -> int: return ORDER.filter(has).size()
static func medal(id: String) -> bool: return id == "ge_all" and many() == ORDER.size()
static func name_of(id: String) -> String: return row(id)[0]
static func shop(id: String) -> String: return MORE[id][2] if MORE.has(id) else Shops.info(ALL[id][2]).name
static func row(id: String) -> Array: return MORE[id] if MORE.has(id) else ALL[id]


static func give(id: String) -> void:
	if not box().has("own"): box()["own"] = {}
	on() # before it's his, so that it isn't in there twice
	box().own[id] = true
	if ALL.has(id):
		if not box().has("on"): box()["on"] = []
		swap(POCKETS, id) # if there's room


# ================================================================ what they do

static func sun() -> float: return 2.0 if worn("zinc") else 1.0
static func people_() -> float: return 0.7 if worn("cards") else 1.0
static func drawers() -> float: return 0.25 if worn("lamp") else 0.0
static func sneaks() -> float: return 1.25 if worn("felt") else 1.0
static func noticed() -> float: return 0.8 if worn("felt") else 1.0
static func thirst() -> float: return 0.65 if worn("flask") else 1.0
static func bores() -> float: return 1.35 if worn("point") else 1.0
static func cred() -> int: return 3 if worn("loupe") else 0
static func fee() -> int: return 2 if worn("loupe") else 0


## What it costs, by how hard he likes it.
static func price(id: String) -> int: return Loyal.off(ALL[id][2] if ALL.has(id) else "", at_level(row(id)[1]))
static func at_level(n: int) -> int: return roundi(n * [0.75, 1.0, 1.15, 1.3][clampi(Settings.level, 0, 3)])


## Whether he's got one. If not, he says what's missing, where there is one and what it costs, and that's what he's saving up for.
static func need(g: Game, id: String) -> bool:
	if has(id): return true
	if Purse.cash() < price(id): Purse.want(name_of(id), price(id))
	Sound.play("bonk", -8.0)
	g.ui.toast("Needs: " + name_of(id), where(id), UI.AMBER)
	return false


## "$18 at Grommet & Daughter. He's got $11."
static func where(id: String) -> String: return "$%d at %s. Norb's got $%d." % [price(id), shop(id).trim_suffix("."), Purse.cash()]


## "Grommet & Daughter, the hardware store, on Maple Street": enough to find it on the map.
static func whereabouts(id: String) -> String:
	var n := shop(id).trim_suffix(".")
	if n.begins_with("The "): n = "the" + n.substr(3) # it comes after "at"
	return "%s, on %s" % [n + KIND.get(id, ""), _street(id)]


# ================================================================ what the story needs

const FILM := 8
const COAT := "tr_hem"

const ASKS := { # why he needs it
	"felt": [["Gus", "One thing, Norb. Walk over to the barn and back."], ["Norb", "...How was that?"], ["Gus", "They'll hear you comin'."], ["Norb", "I weigh less than a cow, Gus."], ["Gus", "Yep. And I've never heard a cow from inside the house."], ["Norb", "It's the sandals. What do I do about the sandals?"],
		["Gus", "Edith's got felt overshoes. At the army surplus. I buy 'em for the goat."], ["Norb", "What does the goat need them for?"], ["Gus", "He don't say."]],
	"loupe": [["Norb", "Hold on. The Bureau's card. Under the address they've crossed out, there's small print."], ["Norb", "And under the small print, there's SMALLER print. I thought it was a line."], ["Norb", "The bus can wait. I'm not walking into a government building without reading what I've agreed to. I need one of those eyeglasses that jewelers have."]],
	"hem": [["Norb", "Tonight's league night. She leaves at seven twenty four, and I'll be right behind her."], ["Norb", "It's the coat. It SWISHES. It's like being followed by a tent."], ["Norb", "There's only one person who can take up this coat. And she's the one I'm following."]]}
const HAS := { # and if he's got it already
	"felt": [["Gus", "One thing, Norb. Walk over to the barn and back."], ["Norb", "...How was that?"], ["Gus", "You go yet?"], ["Norb", "It's felt. From the army surplus."], ["Gus", "Huh. Goat's got those."]],
	"loupe": [["Norb", "Hold on. The Bureau's card. Under the address they've crossed out, there's small print. And I've got just the EYE for it."]],
	"hem": [["Norb", "Tonight's league night. She leaves at seven twenty four, and I'll be right behind her. In a coat that doesn't swish."], ["Norb", "She took it up herself. She never asked what for."]]}
const THEN := {"loupe": [["Norb", "\"BY READING THIS FAR, YOU AGREE THAT YOU DIDN'T.\""], ["Norb", "And then there's one more. \"VISITORS: KINDLY LIE DOWN.\""], ["Norb", "...That's a threat. Or it's directions."]]}


## Story._all() puts each of these in after the step it's named for. If he's bought it already it takes a line or two, and a save
## that's past one never hears of it. Cases are open in all of them, so there's always something that pays.
static func story(s: Story, after: String) -> Array:
	match after:
		"buy": return [{"id": "ge_film", "place": "pudding", "back": "diner", "cast": s._lunch, "goal": "Buy film for the camera", "at": "@Kiran", "need": ["ge_film"], "run": func() -> void: _tell(s), "on": {"@Kiran": func() -> void: await _film(s)}}]
		"cow_plan": return [{"id": "ge_felt", "place": "farm", "back": "gus", "goal": "Get something quiet to walk in", "at": "pudding:ge_felt", "need": ["ge_felt"], "run": func() -> void: await _begin(s, "felt")}]
		"plate": return [{"id": "ge_loupe", "place": "pudding", "back": "porch", "goal": "Get something to read the card with", "at": "pudding:ge_loupe", "need": ["ge_loupe"], "run": func() -> void: await _begin(s, "loupe")}]
		"bill": return [{"id": "ge_hem", "place": "pudding", "back": "porch", "goal": "Get the coat taken up", "at": "pudding:@Mom", "need": ["ge_hem"], "run": func() -> void: await _begin(s, "hem"), "on": {"@Mom": func() -> void: await _hem(s)}}]
	return []


## What the main story's still got to cost him in this chapter, in dollars: what it's asking for now, or the next thing it will. 0 is nothing.
## For anybody who's about to take his money for something that can wait.
static func owed(s: Story) -> int:
	if G.hero != "Norb" or s == null: return 0
	var i := s.index(str(s.now.get("id", "")))
	while i >= 0 and i < s.steps.size() and s.steps[i].ch == s.now.get("ch", 0):
		var id: String = s.steps[i].id
		if id == "ge_film" and not G.did(id): return at_level(FILM)
		var k := _of(id)
		if k != "" and not has(k): return price(k)
		i += 1
	return 0


## The store that the story's sent him to doesn't shut.
static func wanted(store: String) -> bool:
	var k := _of(str(Game.me.story.now.get("id", ""))) if Game.me != null and Game.me.story != null else ""
	return k != "" and ALL[k][2] == store


static func _owns(k: String) -> bool: return Treats.has(COAT) if k == "hem" else has(k)


static func _begin(s: Story, k: String) -> void:
	if _owns(k):
		await s.g.talk(HAS[k])
		await _got(s, k)
		return
	if not G.looked.has("ge_" + k):
		G.looked["ge_" + k] = true
		var said: Array = ASKS[k]
		if k == "hem": # he tries it out first, up and down the sidewalk
			await s.g.talk(said.slice(0, 1))
			await _tries(s.g)
			said = said.slice(1)
		await s.g.talk(said)
	if k != "hem" and Purse.cash() < price(k): Purse.want(ALL[k][0], price(k))
	_tell(s)


## Four steps, and stop. And back. It can be heard.
static func _tries(g: Game) -> void:
	var p := g.place
	var from := p.nearest_free(p.spots.porch + Vector3(0.5, 0, 3.0)) if p.spots.has("porch") else g.norb.position # out on the sidewalk, where there's room
	var to := from
	for way: Vector3 in [Vector3(3.2, 0, 0), Vector3(-3.2, 0, 0), Vector3(0, 0, 3.2), Vector3(0, 0, -3.2)]:
		var by := p.nearest_free(from + way)
		if to == from and p.clear(from, by) and by.distance_to(from) > 2.4: to = by
	if to == from or g.norb.position.distance_to(from) > 12.0: return
	g.lock()
	await g.walk(g.norb, from)
	for at: Vector3 in [to, from]:
		var way := at - g.norb.position
		for i in 4:
			Sound.play("rustle", -4.0, 0.8 + 0.1 * (i % 2))
			await g.walk(g.norb, g.norb.position + way / 4.0, 1.6)
			if g.place != p:
				g.loose()
				return
		await g.wait(0.7)
	g.loose()


## What whoever runs the store says to him the first time, if the story's just sent him in. Nothing, if it hasn't.
static func sent(store: String) -> Array:
	if store != "ar" or not wanted(store): return []
	return [["Edith", "Shoulders."], ["Norb", "...What about them?"], ["Edith", "Better. The goat's man sent you."], ["Norb", "How do you know that?"], ["Edith", "He called ahead. He said, \"Listen for the sandals.\""], ["Norb", "And did you?"], ["Edith", "From the post office."]]


static func _got(s: Story, k: String) -> void:
	if G.did("ge_" + k): return
	if THEN.has(k): await s.g.talk(THEN[k])
	s.done("ge_" + k)


## What's under the goal: where it is, and how far off he is.
static func _sub(id: String) -> String:
	if id == "ge_hem":
		var n: int = Treats.find(COAT)[2]
		return "Mom can do it, for %d Good Boy Points." % n + ("" if G.points >= n else " Norb's got %d. Chores and cases both pay in points." % G.points)
	var cost := at_level(FILM) if id == "ge_film" else price(_of(id))
	var at := "Kiran's selling it, by the jukebox." if id == "ge_film" else "It's at %s." % whereabouts(_of(id))
	return "%s $%d." % [at, cost] + ("" if Purse.cash() >= cost else " Norb's got $%d. %s" % [Purse.cash(), "Cases, odd jobs and side missions all pay." if Pace.open("odd") else "Every case he closes pays."])


static func _street(k: String) -> String:
	var c: Vector2i = Game.me.get_place("pudding").get_meta("shops")[ALL[k][2]]
	return Streets.on(c.x + 5.0, c.y + 10.0)


static func _tell(s: Story) -> void: s.now["sub"] = _sub(s.now.id)


static var _t := 0.0

## The sum under the goal goes up as he earns. And he can get his coat done off the chart, without asking her.
static func tick(g: Game, dt: float) -> void:
	_t += dt
	if _t < 0.5: return
	_t = 0.0
	var s := g.story
	var id := str(s.now.get("id", ""))
	if not id.begins_with("ge_") or s._busy_enter or s.parting or g.busy > 0: return
	if id != "ge_film" and _owns(id.trim_prefix("ge_")):
		await _got(s, id.trim_prefix("ge_"))
		return
	var k := _of(id)
	if k != "" and not Purse.saving().is_empty() and Purse.saving()[0] == ALL[k][0] and int(Purse.saving()[1]) != price(k): Purse.want(ALL[k][0], price(k)) # it's been marked down
	var words := _sub(id)
	if s.now.get("sub", "") == words: return
	s.now["sub"] = words
	if G.follow == "": g.ui.goal(s.now.goal, words)


static func _film(s: Story) -> void:
	var g := s.g
	var cost := at_level(FILM)
	if g.robot: Purse.at_least(cost)
	if not G.looked.has("ge_film"):
		G.looked["ge_film"] = true
		await g.talk([["Kiran", "So, film's extra."], ["Norb", "Extra to WHAT?"], ["Kiran", "To the camera, man. It's kind of the other half."], ["Norb", "What does it do without any?"], ["Kiran", "It makes the noise."]])
	if Purse.cash() < cost:
		Purse.want("Film for the camera", cost)
		await g.talk([["Kiran", "It's $%d for a pack. You've got, like, $%d." % [cost, Purse.cash()]], ["Norb", Fresh.of(["Hold it for me. FACE DOWN.", "I'll be back. With exact change.", "I had eleven dollars a minute ago. It was a good minute."])], ["Kiran", "No rush, man. I've got a whole other sandwich."]])
		return
	if await Shops.pick(g, ["Kiran", "It's $%d for a pack." % cost], ["Buy it: $%d" % cost], "(Not yet)") < 0: return
	Purse.spend(cost, "Film for the camera")
	Sound.play("item")
	await g.talk([["Kiran", "There you go. It does pictures now."], ["Norb", "How many?"], ["Kiran", "Ten. Nine, if you check that it works."]])
	s.done("ge_film")


static func _hem(s: Story) -> void:
	var g := s.g
	var n: int = Treats.find(COAT)[2]
	if g.robot: G.points = maxi(G.points, n)
	if G.points < n:
		var before := G.looked.has("ge_hem_no")
		G.looked["ge_hem_no"] = true
		await g.talk([["Mom", "%d more, sweetheart. I've got the pins out ready." % (n - G.points)]] if before else [["Norb", "Mother. The coat has to be quiet."], ["Mom", "That's %d points on the chart, hon. You've got %d." % [n, G.points]], ["Norb", "This is an emergency."], ["Mom", "Then you'd better start with the dishes."]])
		return
	await g.talk([["Norb", "Mother. I need the coat taken up an inch. It has to be quiet."], ["Mom", "That's %d points, hon." % n], ["Norb", "I've got %d." % G.points], ["Mom", "What's it for?"], ["Norb", "...Church."], ["Mom", "That's nice. Arms up."]])
	if Treats.has(COAT): return
	g.lock()
	await g.ui.fade(1.0, 0.5)
	Treats.take(COAT)
	await g.wait(0.6)
	await g.ui.fade(0.0, 0.5)
	g.loose()
	await g.talk([["Mom", "There. Nobody'll hear you coming now."], ["Norb", "Coming where?"], ["Mom", "Church, sweetheart."]])
	s.done("ge_hem")


# ================================================================ in the stores

static func _thing(id: String) -> String: return "ge_" + id


static func people(p: Place) -> void:
	if not p.has_meta("shops") or G.hero != "Norb" or G.special != "": return
	for id: String in ORDER:
		var q: Array = ALL[id]
		if not p.get_meta("shops").has(q[2]) or p.things.has(_thing(id)): continue
		var c: Vector2i = p.get_meta("shops")[q[2]]
		p.put(_thing(id), c.x + q[3][0], c.y + q[3][1], q[4], {"n": price(id)}, Shops.u(_thing(id), q[0]))


static func _of(id: String) -> String: return id.trim_prefix("ge_") if id.begins_with("ge_") and ALL.has(id.trim_prefix("ge_")) else ""


static func verb(id: String) -> String:
	var k := _of(id)
	return "" if k == "" else "Look at the other one" if has(k) else "%s: $%d" % [name_of(k), price(k)]


static func use(s: Story, id: String) -> bool:
	var k := _of(id)
	if k == "": return false
	var g := s.g
	var q: Array = ALL[k]
	if has(k):
		g.bark(Fresh.of(["I've got one of these. This one's just here to show people what I've got.", "That's the spare. In case there's another me.", "Mine's better. Mine's mine."]))
		return true
	var cost := price(k)
	if g.robot and s.now.get("id", "") == "ge_" + k: Purse.at_least(cost)
	await Shops.meet(s, q[2])
	if await Shops.pick(g, ["Norb", "%s. %s" % [q[0], MINE[k]]], ["Buy it: $%d%s" % [cost, Purse.short(cost)]], "(Leave it there)") < 0: return true
	if await Shops.short(s, q[2], cost, q[0]): return true
	give(k)
	Sound.play("win")
	if g.place.folk.has(Shops.info(q[2]).who): await g.talk([[Shops.info(q[2]).who, q[6]], ["Norb", q[7]]])
	g.ui.toast(q[0], q[5], Color("e8c040"))
	G.save()
	if k == "felt" and not has("loupe") and g.place.folk.has("Edith"): await g.talk([["Edith", "You'll want an eyeglass next. Ansel has one. It isn't cheap, so start now."]])
	if k not in on(): await g.play(Lining.new({"new": k}))
	if s.now.get("id", "") == "ge_" + k: await _got(s, k)
	return true


static func left() -> Array:
	return [["Proper equipment", many(), ORDER.size(), _nudge(), "Some of the stores in town sell things a detective could use."]]


static func _nudge() -> String:
	for id: String in ORDER: if not has(id): return "%s: $%d, at %s." % [name_of(id), price(id), shop(id).trim_suffix(".")]
	return ""


# ================================================================ what they look like

static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	var k := _of(kind)
	if k == "": return false
	# a stand with a cloth on it, and a price
	var cloth := Color("7a2a34")
	m.size = Vector3(0.7, 1.0, 0.6)
	m.box(Vector3(0, 0.36, 0), Vector3(0.5, 0.72, 0.4), Color("6a4a30"), 1).box(Vector3(0, 0.74, 0), Vector3(0.66, 0.05, 0.54), cloth).box(Vector3(0, 0.62, 0.271), Vector3(0.66, 0.24, 0.012), cloth.darkened(0.12))
	m.box(Vector3(0.0, 0.62, 0.285), Vector3(0.34, 0.15, 0.01), Color("f4ecd4")).say(Vector3(0, 0.62, 0.295), Vector3.ZERO, "$%d" % int(o.get("n", ALL[k][1])), 0.13, Color("2a2420"))
	m.at(Vector3(0, 0.77, 0))
	thing(m, k)
	m.at()
	return true


## One of them, standing on nothing, about half a metre across.
static func thing(m: Kit.Mesher, k: String) -> void:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	var steel := Color("b8c0c4")
	var dark := Color("2a2a2e")
	var brass := Color("d8b050")
	match k:
		"zinc":
			m.cyl(v.call(0, 0, 0), 0.13, 0.14, 0.11, Color("f4f4ee")).cyl(v.call(0, 0.11, 0), 0.15, 0.15, 0.05, Color("e88a2a")).box(v.call(0, 0.055, 0.137), v.call(0.13, 0.06, 0.012), Color("e8c040"))
		"cards":
			for i in 3: m.box(v.call(-0.09 + i * 0.015, 0.02 + i * 0.035, 0), v.call(0.26, 0.03, 0.17), Color("f8f4e6"))
			m.box(v.call(0.06, 0.15, 0.09), v.call(0.36, 0.22, 0.012), Color("fffdf4"))
			for q: Array in BUSY: m.bar(v.call(-0.087 + q[0] * 0.07, 0.1 + q[1] * 0.05, 0.1), v.call(-0.087 + q[2] * 0.07, 0.1 + q[3] * 0.05, 0.1), 0.009, Color("a83028"), 0, 0.05, 6) # not a label: those don't show in every picture
		"lamp":
			for i in 14: m.bar(v.call(cos(TAU * i / 14) * 0.17, 0.1, sin(TAU * i / 14) * 0.17), v.call(cos(TAU * (i + 1) / 14) * 0.17, 0.1, sin(TAU * (i + 1) / 14) * 0.17), 0.025, Color("5a4030"))
			m.bar(v.call(0, 0.13, 0.15), v.call(0, 0.13, 0.27), 0.075, brass, 0, 0.0, 14, 0.11).bar(v.call(0, 0.13, 0.27), v.call(0, 0.13, 0.275), 0.09, Color("fff0b0"), 0, 0.7, 14, 0.09)
		"felt":
			for x: float in [-0.1, 0.1]:
				m.soft(v.call(x, 0.06, 0.05), v.call(0.15, 0.12, 0.36), 0.05, Color("6a7078")).cyl(v.call(x, 0.08, -0.06), 0.075, 0.085, 0.16, Color("7a8088")).box(v.call(x, 0.15, 0.03), v.call(0.13, 0.02, 0.03), Color("3a3a40"))
		"flask":
			m.cyl(v.call(0, 0, 0), 0.12, 0.12, 0.34, Color("2a6a4a")).cyl(v.call(0, 0.02, 0), 0.123, 0.123, 0.03, steel).cyl(v.call(0, 0.32, 0), 0.123, 0.123, 0.03, steel).cyl(v.call(0, 0.35, 0), 0.1, 0.085, 0.12, steel)
			m.bar(v.call(0.12, 0.07, 0), v.call(0.2, 0.1, 0), 0.018, dark).bar(v.call(0.2, 0.1, 0), v.call(0.2, 0.25, 0), 0.018, dark).bar(v.call(0.2, 0.25, 0), v.call(0.12, 0.28, 0), 0.018, dark)
		"point":
			m.bar(v.call(-0.26, 0.05, 0.06), v.call(-0.08, 0.13, 0.0), 0.03, dark, 0, 0.0, 8).bar(v.call(-0.08, 0.13, 0), v.call(0.1, 0.21, -0.05), 0.02, steel, 0, 0.05, 8).bar(v.call(0.1, 0.21, -0.05), v.call(0.26, 0.28, -0.1), 0.013, steel, 0, 0.05, 8).ball(v.call(0.27, 0.285, -0.1), v.call(0.028, 0.028, 0.028), Color("d8322a"))
		"loupe":
			# a black cup that widens up to the glass, leaning over so that the glass can be seen, and the cord it hangs on
			m.xf = m.xf * Transform3D(Basis.from_euler(Vector3(0.62, 0, 0.12)), v.call(0, 0.02, -0.06))
			m.cyl(v.call(0, 0, 0), 0.075, 0.135, 0.2, Color("3a3a42"), 0, 0.0, 16).cyl(v.call(0, 0.06, 0), 0.1, 0.103, 0.015, brass, 0, 0.0, 16).cyl(v.call(0, 0.2, 0), 0.145, 0.145, 0.03, brass, 0, 0.0, 16).cyl(v.call(0, 0.23, 0), 0.115, 0.115, 0.004, Color("a8d8e8"), 0, 0.2, 16)
			for i in 8: m.bar(v.call(0.1 + sin(PI * i / 8.0) * 0.16, 0.05 + i * 0.02, 0), v.call(0.1 + sin(PI * (i + 1) / 8.0) * 0.16, 0.05 + (i + 1) * 0.02, 0), 0.01, Color("c84a3a"), 0, 0.0, 6)


# ================================================================ a test
static func robot(g: Game) -> void:
	var s := g.story
	owed(s)
	var need_ := func(ok: bool, what: String) -> void: if not ok: push_error("ROBOT FAILED: gear, " + what)
	Lining.check()
	G.extra.erase("gear")
	Extras.box("purse").clear()
	var plain := [Traits.people(), Traits.pace(false, true), Traits.noticed(), Traits.thirst(), Traits.bores()]
	g.set_hour(12.5, true)
	for id: String in ORDER:
		var q: Array = ALL[id]
		await g.go("pudding" if g.get_place("pudding").has_meta("shops") and g.get_place("pudding").get_meta("shops").has(q[2]) else "sh_row", "sh_" + q[2])
		Extras.people(g.place)
		need_.call(g.place.things.has(_thing(id)), "there's no %s in the store" % id)
		if not g.place.things.has(_thing(id)): continue
		var to: Vector3 = g.place.things[_thing(id)].at
		var way := g.place.path(g.norb.position, to)
		need_.call(not way.is_empty() and way[-1].distance_to(to) < float(g.place.things[_thing(id)].reach) + 0.2, "he can't get to %s" % id)
		for t: String in g.place.things: # nothing else is standing there
			if t != _thing(id) and g.place.things[t].at.distance_to(to) < 0.7: need_.call(false, "%s and %s are on the same spot" % [id, t])
		Extras.box("purse")["cash"] = price(id) - 1
		s.right = 0
		await s.use(_thing(id))
		need_.call(not has(id) and Purse.cash() == price(id) - 1 and Purse.saving() == [q[0], price(id)], "%s for less than it costs" % id)
		need_.call(not need(g, id), "%s isn't missed" % id)
		Extras.box("purse")["cash"] = price(id)
		await s.use(_thing(id))
		need_.call(has(id) and Purse.cash() == 0 and Purse.saving().is_empty() and need(g, id), "%s didn't get sold" % id)
		await s.use(_thing(id))
		need_.call(Purse.cash() == 0 and PocketPics.has("gear:" + id) and not Uses.thing("gear:" + id).is_empty(), "%s isn't in the coat" % id)
	need_.call(on().size() == POCKETS, "%d things in three pockets" % on().size())
	box()["on"] = ["cards", "felt", "flask"]
	need_.call(Traits.bores() == plain[4], "the pointer works from the kitchen")
	var now := [Traits.people(), Traits.pace(false, true), Traits.noticed(), Traits.thirst()]
	swap(0, "point")
	now.append(Traits.bores())
	for i in now.size(): need_.call(absf(now[i] / plain[i] - 1.0) > 0.15, "he can't feel number %d" % i)
	need_.call(medal("ge_all") and g.busy == 0, "all seven, and no medal")
	for id: String in ORDER: need_.call(MINE.has(id), "he can't say what %s does" % id)
	need_.call(ORDER.all(func(id: String) -> bool: return ORDER.find(id) == 0 or ALL[id][1] >= ALL[ORDER[ORDER.find(id) - 1]][1]), "they aren't by price")
	need_.call(sent("ar").is_empty(), "Edith's expecting him")
	if s.at_least("ge_felt"): need_.call(not Pace.news().has("gear"), "he hears about the store he's been sent to")
	g.lock()
	await g.go("pudding", "porch")
	await _tries(g)
	g.loose()
	need_.call(g.norb.position.distance_to(g.place.spots.porch + Vector3(0.5, 0, 3.0)) < 0.8, "he's not where he began his four steps: %s" % g.norb.position)
	Extras.box("purse").clear()
	for id: String in ["ge_film", "ge_felt", "ge_loupe", "ge_hem"]:
		need_.call(s.steps.any(func(q: Dictionary) -> bool: return q.id == id), "the story hasn't got %s" % id)
		print("GOAL ", _sub(id))
	print("GEAR all ", many())

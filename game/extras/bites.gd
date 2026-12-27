class_name Bites
extends RefCounted
## Something to eat, for money, wherever it'd make sense to sell it. What a dollar buys is the same all over (WORTH), so the
## stores, eats.gd, the market and the ice cream truck ask here too: row() is a line on any menu, have() is what he's got, and
## give() is him eating it. SPOTS are the counters, shelves and stalls that had only a joke in them. They've still got the joke.
##
## Eats, corn, donuts and the rest keep their own words. Free cans are in thirst.gd.

const WORTH := [0.1, 0.3, 0.55, 0.8, 1.0] # how much Fizz there is in something, by what it costs. A free taste is the first
## thing: where it is, who sells it (nobody, if there's no "who"), the button, what they say, what there is: [name, dollars, his words], and
## "ask" is what it says when he goes and talks to them instead.
const SPOTS := {
	"snacks": {"in": "pudding", "who": "Dot", "verb": "Buy a snack", "ask": "Buy a snack", "says": ["What'll it be, hon?", "It's all fresh, hon. Fresh is a big word.", "Take your time. The hot dogs are."],
		"sells": [["Corn Nuggets", 1, ["It's corn that's been told to toughen up. It listened.", "Nine left in the bag. I've put them in order of size."]],
			["Beef jerky", 2, ["I've been chewing since the register. We're getting to know each other.", "It's a belt with a flavor. I've got a favorite end."]],
			["A hot dog", 3, ["It's been going around since last week. It's had more exercise than I have.", "Dot picked it out for me. She said, \"That one's ready.\" She didn't say for what."]]]},
	"cooler": {"in": "pudding", "who": "Dot", "verb": "Buy a drink", "says": ["They're all blue, hon. Pick a size.", "Coldest ones are at the back.", "It says shake well. Don't."],
		"sells": [["A Blue", 1, ["It tastes like the color. I couldn't tell you which fruit was in charge.", "My tongue's blue. If I'm ever missing, that's how they'll know me."]],
			["A Big Blue", 2, ["It's got two straws. I used both. Nobody was coming.", "Halfway down it says \"KEEP GOING\". So somebody's on my side."]],
			["The Bucket", 3, ["It's got a handle. It's got a lid with a handle. I walked out of there like a milkman.", "Dot rang it up as a plumbing item."]]]},
	"bt_diner": {"in": "pudding", "who": "Wanda", "verb": "Order something", "ask": "Order something", "says": ["What can I get you, hon?", "Kitchen's open. Watch the third stool.", "Sit anywhere. You'll sit in the corner, but sit anywhere."],
		"sells": [["Coffee", 1, ["She fills it up when I look away. I've never seen the bottom of this cup.", "It's hot and it's brown, and she remembered how I take it. I take it with a lid."]],
			["Fries", 2, ["One of them's curly. It's a straight fries place. I'm keeping quiet about it.", "I made a small log cabin. Then I ate the evidence that I'd been happy."]],
			["Grilled cheese", 3, ["She cuts it corner to corner. That's how you know somebody's thinking of you.", "It's two slices of bread keeping a secret, and I got it out of them."]]]},
	"bt_lanes": {"in": "pudding", "verb": "Order something", "says": ["\"PAY THE JAR. WE KNOW YOUR SHOE SIZE.\"", "There's a jar, and a bell. The bell's for emergencies. The jar's for nachos."],
		"sells": [["Popcorn", 1, ["It comes in a shoe box. It's a clean shoe box. It says nine and a half.", "I dropped a piece, and it rolled into lane three. It got two pins."]],
			["Nachos", 3, ["The cheese came out of a pump. I've had handshakes that were less sincere.", "There's one chip with all the cheese on it. I built up to it."]]]},
	"tenderstall": {"in": "mall", "who": "Tammy", "verb": "Buy some tenders", "ask": "Buy some tenders", "says": ["Four sauces, hon. Is he looking?", "Fresh out of the fryer. Say it louder. So he hears."],
		"sells": [["One tender", 1, ["It was alone in the box. We left together.", "One's a taste. One's a promise."]],
			["Three, with sauce", 3, ["I had them in order: good, better, and the one I'll tell people about.", "Three tenders, one sauce. I had to do some planning."]],
			["The Whole Night", 4, ["It comes in a bucket, with a candle. I ate it like a man with a reservation.", "Eight tenders, four sauces. I introduced them all."]]]},
	"nuggetstall": {"in": "mall", "who": "Hank", "verb": "Buy some nuggets", "ask": "Buy some nuggets", "says": ["Nuggets. Round ones. What did she say about me?", "Six or nine? Nine's more. I've checked."],
		"sells": [["Six nuggets", 2, ["Four shapes, he says. I got five bells and a boot.", "Hank says there's no wrong way up. I've been turning them anyway."]],
			["Nine nuggets", 3, ["Nine. I didn't wave them at Tammy. I walked past her with some dignity, and a bag.", "The ninth one's always the coldest. It's been waiting the longest."]]]},
	"sticks": {"in": "fair", "verb": "Buy a tender on a stick", "says": ["\"ONE HAND FREE AT ALL TIMES.\" It's the best slogan I've ever read."],
		"sells": [["A tender on a stick", 2, ["I pointed at things with it. People looked where I pointed.", "I kept the stick. You never know when you'll need to be handed a tender."]],
			["The Double Decker", 4, ["Two tenders, one stick. The top one gets the view.", "I needed both hands. That's not what the sign said. I'm not reporting it."]]]},
	"floss": {"in": "fair", "verb": "Buy some candy floss", "says": ["It's a cloud on a stick. They're selling weather."],
		"sells": [["Pink", 1, ["It's gone. I had it, and it's gone, and my beard's pink.", "It weighs nothing. I paid a dollar for a rumor."]], ["Blue", 1, ["It tastes the same as the pink. I closed my eyes. The pink was lying.", "I bit a cloud. It didn't rain."]]]},
	"popcorn": {"in": "east", "verb": "Buy some popcorn", "says": ["It's a dollar. The switch is on \"NOT YET\"."],
		"sells": [["Popcorn, unpopped", 1, ["It's gravel with butter on. I had it all. I'm not made of dollars.", "One of them popped in my pocket. I think it was waiting for somewhere quiet."]]]},
	"bt_oodle": {"in": "up_town", "verb": "Buy a drink", "says": ["There's nobody at the register. There's a slot. It says \"THANK YOU\" before you've done anything."],
		"sells": [["Orange juice", 1, ["\"WITH BITS.\" Bits of what? They stop there.", "I drank it in the aisle. A camera turned around, to give me a minute."]],
			["Chocolate milk", 2, ["It's milk with something to live for.", "It's got a cow on it, winking. She knows how they do it."]]]},
	"gr_co": {"in": "pudding", "who": "Geneva", "verb": "Buy a cold drink", "says": ["Cold drinks are on the left, hon. The left of the cheese."],
		"sells": [["Lemonade", 1, ["My whole face went to the middle. It came back in stages.", "\"MADE WITH REAL LEMONS.\" I'd like to have seen their papers."]],
			["A milkshake, in a can", 2, ["It says \"SHAKE ME\". It's a shake. It's asking to be itself.", "I drank it with my back to the wall. It had a very loud straw."]]]},
	"gr_pr": {"in": "pudding", "who": "Geneva", "verb": "Buy some fruit", "says": ["The bananas came in this morning. They look tired. Wouldn't you?"],
		"sells": [["An apple", 1, ["It crunched, and four people looked up. I'd make a terrible burglar.", "I ate around the sticker. The sticker's evidence."]],
			["Two bananas", 2, ["They come in their own envelope. I had two letters, and they both said banana.", "I held one like a phone. Geneva said, \"It's for me.\""]]]},
	"gr_ce": {"in": "pudding", "who": "Geneva", "verb": "Buy some cereal", "says": ["Cereal's good all day, hon. Nobody's checking."],
		"sells": [["Oat circles, small box", 1, ["They're square. I ate them anyway. I wanted to see how far they'd take it.", "Dry, by the handful, in an aisle. It's breakfast somewhere."]],
			["Sugar Comets", 2, ["There's a whistle in it. I blew it once. Kenny opened the door.", "The box says it's a serving for eight. The box and I see things differently."]]]},
	"gr_ca": {"in": "pudding", "who": "Geneva", "verb": "Buy a can", "says": ["I've got an opener on a string, hon. Everybody asks."],
		"sells": [["Peach halves", 1, ["Somebody cut a peach in two and then kept both halves together. That's decent of them.", "I drank the juice out of the can. I looked both ways first."]],
			["Beans, spicy", 2, ["They're the exciting ones. I had to stand near the freezers for a minute.", "It says \"CAUTION\", in three languages. I can only read the one. It was enough."]]]},
	"bt_hosp": {"in": "pudding", "verb": "Buy something", "says": ["It's a hospital, and it sells candy. They're drumming up business."],
		"sells": [["Crackers", 1, ["Six of them, in a sleeve. They're what you give somebody before you tell them something.", "They don't taste of anything. That's what's recommended."]],
			["A chocolate bar", 2, ["It fell on the second try. The machine and I both needed a moment.", "It's got nuts in it, and a warning about the nuts. They're very thorough here."]]]},
	"bt_bus": {"in": "pudding", "verb": "Buy something", "says": ["Everything in it's been waiting longer than the passengers."],
		"sells": [["Peanuts", 1, ["Eleven peanuts. It's travel food. I haven't gone anywhere.", "They're salted for the journey. I walked to the end of the bench and back."]],
			["A sandwich", 3, ["It's got a departure date on it. I got there just in time.", "It's cut in a triangle, so it'll fit in the machine. Or the machine was built around the sandwich."]]]},
}
const TWIN := {"bt_cooler": "cooler"} # another one of the same, beside it
const SHORT := ["You're $%d short, hon.", "That's $%d short. It'll still be here tomorrow. It was here yesterday."]
const NOT_ENOUGH := ["I'm $%d short. I've been through both pockets, and the hat.", "$%d short. I could look at it for free. I've been looking at it for free."]
const ALONE := "Nobody's at the register. I'll leave it on the counter, with a note."
const NEWS := {"bt_food": {"when": ["parts", 2], "in": "pudding", "thing": "snacks", "say": ["Food fills up Fizz", "Dot sells snacks at the Gulp 'n' Go. So does nearly anywhere with a counter."], "c": "6fbf5f"}}
const FACTS := ["The hot dog and the bun come in different numbers. Somebody's got the leftovers. Somebody's always had the leftovers.", "Cotton candy was invented by a dentist. I'm not adding anything to that. I don't need to.",
	["@Dot", "She's never once charged me for the bag. I've got forty one bags. I'm waiting for the bill."], ["mall", "Two chicken stands, eleven yards apart. I've measured it. That's exactly one long look."]]


## How much of the bar something fills, for him: he may have a stomach, or be fussy.
static func fizz(cost: int) -> float: return minf(1.0, WORTH[clampi(cost, 0, WORTH.size() - 1)] * Traits.food())
static func row(name_: String, cost: int) -> String: return "%s: $%d, Fizz +%d%%" % [name_, cost, roundi(fizz(cost) * 100.0)]
## It isn't theirs to say, so it goes on a line of its own over the choices, the next time he's asked (ui.gd).
static func have() -> String:
	Game.me.ui.sum = "Fizz %d%%   He's got $%d" % [roundi(G.fizz * 100.0), Purse.cash()]
	return ""


## He's had it. What it cost says how much good it does.
static func give(g: Game, cost: int) -> void:
	G.fizz = minf(1.0, G.fizz + fizz(cost))
	G.nerve = 1.0
	if cost >= 3: Needs.ate(4.0) # a plate, and not a packet
	Traits.learn("snack", 3.0 + cost)
	if cost > 0: g.ui.toast("Fizz %d%%" % roundi(G.fizz * 100.0), "He's got $%d left." % Purse.cash(), Color("6fbf5f"))


# ================================================================ the ones that are only a counter

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or G.special != "": return
	for q: Array in [["bt_diner", "The menu", 10.6, 57.9, 0], ["bt_lanes", "The snack bar", 72.75, 62.0, 90]]:
		if not p.things.has(q[0]): p.put("bt_menu", q[2], q[3], q[4], {"t": "EAT"}, {"id": q[0], "name": q[1], "look": "", "free": true, "y": 1.06, "reach": 1.7})


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind != "bt_menu": return false
	m.box(Vector3(0, 0.02, 0), Vector3(0.36, 0.04, 0.16), Color("6a4428")).box(Vector3(0, 0.24, 0), Vector3(0.4, 0.42, 0.04), Color("6a4428")).box(Vector3(0, 0.24, 0.022), Vector3(0.34, 0.36, 0.01), Color("26302a"))
	m.say(Vector3(0, 0.33, 0.03), Vector3.ZERO, o.get("t", "EAT"), 0.13, Color("ffe08a"), "bold")
	for i in 3: m.box(Vector3(-0.03, 0.22 - i * 0.055, 0.03), Vector3(0.2 - 0.04 * (i % 2), 0.014, 0.004), Color("e8e4d8"))
	return true


## Whether it's for sale just now, and not something the story or Mom's list wants.
static func _on(id: String) -> bool:
	if not SPOTS.has(TWIN.get(id, id)) or G.hero != "Norb" or G.special != "" or Game.me == null or Game.me.place == null or Game.me.place.key != spot(id).in: return false
	if Game.me.story.now.get("on", {}).has(id): return false
	var l := ShGrocery.list()
	return not id.begins_with("gr_") or not l.has("which") or not ShGrocery.LISTS[int(l.which)][1].has(id.trim_prefix("gr_"))


static func spot(id: String) -> Dictionary: return SPOTS[TWIN.get(id, id)]
static func verb(id: String) -> String: return spot(id).verb if _on(id) else ""


static func use(s: Story, id: String) -> bool:
	if not _on(id): return false
	if id.begins_with("gr_"): await Shops.meet(s, "gr")
	await menu(s, id)
	return true


static func chat(s: Story, who: String) -> Array:
	for id: String in SPOTS:
		if SPOTS[id].get("who", "") == who and SPOTS[id].has("ask") and s.g.place.things.has(id) and _on(id): return [[SPOTS[id].ask, func() -> void: await menu(s, id, true)]]
	return []


## `asked` is when he's talking to whoever sells it. Otherwise he can go on looking at it, as he always could.
static func menu(s: Story, id: String, asked := false) -> void:
	var g := s.g
	var q := spot(id)
	var who: String = q.get("who", "")
	if who != "" and not g.place.folk.has(who): who = ""
	var says: String = Fresh.of(q.says) if who != "" or not q.has("who") else ALONE
	var search := not asked and Loot.full(g.place, id)
	var no := "(Not now)" if asked else "(Look behind it)" if search else "(Just look)"
	var i := await Shops.pick(g, [who if who != "" else "Norb", says + have()], q.sells.map(func(f: Array) -> String: return row(f[0], f[1])), no)
	if i < 0:
		if asked: return
		if search: await s._rummage(id)
		elif id.begins_with("gr_"): g.bark(Fresh.of(ShGrocery.AISLES[id.trim_prefix("gr_")][1]))
		elif g.place.things[id].look != "": s.look(id)
		return
	var f: Array = q.sells[i]
	if not Purse.spend(f[1]):
		Sound.play("bonk", -8.0)
		var gap: int = f[1] - Purse.cash()
		if who != "": await g.talk([[who, Fresh.of(SHORT) % gap]])
		else: g.bark(Fresh.of(NOT_ENOUGH) % gap)
		return
	Sound.play("fizz" if id in ["cooler", "bt_cooler", "bt_oodle", "gr_co"] else "munch")
	give(g, f[1])
	g.bark(Fresh.of(f[2]))
	G.save()


static func robot(g: Game) -> void:
	var s := g.story
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: bites, " + t)
	Purse.earn(g, 300)
	for id: String in SPOTS.keys() + TWIN.keys():
		var q := spot(id)
		if g.place.key != q.in: await g.go(q.in, g.get_place(q.in).spots.keys()[0])
		if not g.place.things.has(id):
			bad.call("no " + id)
			continue
		var to: Vector3 = g.place.things[id].at
		var way := g.place.path(g.norb.position, to)
		if way.is_empty() or Vector2(way[-1].x - to.x, way[-1].z - to.z).length() > float(g.place.things[id].reach) + 0.2: bad.call("he can't get to " + id)
		if s.case_at(id) == "" and s.verb(id) != q.verb: bad.call("%s says %s" % [id, s.verb(id)])
		for i: int in q.sells.size() + 1: # the last one is only looking
			G.fizz = 0.0
			var had := Purse.cash()
			s.right = i
			var cost: int = q.sells[i][1] if i < q.sells.size() else 0
			var good := fizz(cost) if cost > 0 else 0.0 # before he's eaten it: he may get better at Snacking on the way down
			await use(s, id)
			if had - Purse.cash() != cost: bad.call("%s cost $%d" % [id, had - Purse.cash()])
			if absf(G.fizz - good) > 0.02: bad.call("%s gave him %.2f" % [id, G.fizz])
		if q.has("ask") and g.place.folk.has(q.who) and chat(s, q.who).is_empty(): bad.call(q.who + " doesn't sell anything")
	var all := Purse.cash()
	Purse.spend(all)
	G.fizz = 0.0
	s.right = 0
	await menu(s, SPOTS.keys()[0] if g.place.key == "pudding" else "gr_co")
	if G.fizz > 0.02 or Purse.cash() != 0: bad.call("he ate it and didn't pay")
	s.right = -1
	if g.busy != 0: bad.call("he's stuck")
	G.fizz = 1.0

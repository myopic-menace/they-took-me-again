class_name Uses
extends RefCounted
## What everything in his coat is for. The coat (Loot.Pockets) shows it, and so does a drawer when he goes through one.
## It's worked out from what can really be done with a thing today: eaten, built with, put in an order, or swapped. What he
## hasn't come across yet is only ever "save it". Something that's for none of those is just to keep, and says so.
##
## A new find that's only to keep needs a line in FIDDLE, and a new thing in G.ITEMS needs one in STORY. The robot checks.

## In the order they're in on the page: the word on the thing, what that means, and its color.
const KINDS := {
	"EAT": ["Something to eat", "f0b858"],
	"BUILD": ["For building", "9ad0ff"],
	"ORDER": ["For an order", "ff9ad8"],
	"SWAP": ["To swap", "f0e08a"],
	"SAVE": ["Save it for later", "b8d8b0"],
	"KEEP": ["Just to keep", "a8a69c"],
	"STORY": ["What it's for", "ffd86a"],
}

## What he does with the ones that are only to keep.
const FIDDLE := {
	"dentures": "Clack. Clack clack. ...It agrees with me.",
	"password": "I've memorized it. I'm not telling you what it is.",
	"cdrom": "It makes a lovely rainbow. That's nine hundred hours of rainbow.",
	"doll": "I made him tip his hat. He's got better posture than me.",
	"zcoupon": "It doesn't say when it runs out. It doesn't say when it starts.",
	"eyedrops": "It's a very long straw. I waved it. I felt like a conductor.",
	"zbadge": "I said \"well done, Plorb\". Somebody should.",
	"golfball": "I rolled it. It came back. Good ball.",
	"arrowhead": "It's pointing at me. Whichever way I hold it.",
	"taxes": "I slid the little door open. I slid it shut. That's what they're for.",
	"modem": "I made the noise. With my mouth. BEEE. Krrrr. I'm online.",
	"bottlecap": "I tried again. It's still sorry.",
	"button": "I held it up to my coat. It outranks me.",
	"token": "I flipped it. It came down train side up.",
	"spike": "I pointed it at my to-do list. The list's gone quiet.",
}
## And with one that was for something, once that's all done.
const DONE_WITH := ["Its work's done. It's retired. It LIVES here now.", "I don't have a use for it. That's never stopped me loving anything.", "I had a look at it. It had a look at me.", "One day, somebody's going to ask for exactly this."]

## What the story gave him. The story takes back whatever it needs, so there's never anything to work out.
const STORY := {
	"batteries": "They go in the radio, in the basement.",
	"cellkey": "It opens the cell, at the Sheriff's office.",
	"libkey": "It opens the library, after hours.",
	"boothkey": "It opens the projection booth, at the drive-in, by day.",
	"transkey": "It opens the transmitter room, at WPUD.",
	"barnkey": "It opens Circuit Barn, at night.",
	"lylekey": "It opens Lyle's, at night.",
	"washkey": "It opens Spin Doctor, at night.",
	"comickey": "It opens The Longest Box, at night.",
	"hanger": "It goes on top of the radio, in the basement.",
	"camera": "For proof. {photo} takes a picture, any time I'm out walking. A mission that needs one says so.",
	"torch": "For the dark. {torch} turns it on and off.",
	"note": "It's told me all it knows. Just to keep.",
	"cash": "It's for a camera. Kiran sells them.",
	"cowsuit": "For looking like a cow. It goes on by itself when it's time.",
	"lanyard": "It opened the staff doors, up there. Down here, it's just to keep.",
	"phonebill": "It's evidence. I've read it, so now it's just to keep.",
	"shoes": "For the lanes. They go on by themselves. Just to keep, otherwise.",
	"lid": "It's evidence. I've pinned what I know on The Board, so it's just to keep.",
	"ticket": "It's my place in line. They'll call it.",
	"disguise": "For looking like a local, a very long way off. Around here, it's just to keep.",
	"foil": "For keeping my thoughts in. It's just to keep.",
	"file": "It's evidence. I've read it, so now it's just to keep.",
	"card": "It's a lead. It'll come out by itself when somebody asks for it.",
	"mouse": "It's for the computer. It's just nice to have it back.",
	"meatloaf": "For emergencies. It isn't one yet.",
	"pumpkey": "It unlocks the gas pump, outside the shop.",
	"postcard": "It's for Kevin's mom.",
	"form": "It gets handed in. I'll be asked for it.",
}
const LINES := 4 # of what it's for: there's room for that many over the button
const FACTS := ["A proper coat's got nineteen pockets. Eighteen for evidence, and one for the hole.", "The first pocket was just a bag on a string. Then somebody sewed it down, and LOST something in it.", "It isn't junk if it's sorted. It's a collection.", "Raccoons can feel shapes in the dark. So can I. It's how I find the cheese."]


# ================================================================ what he's found

## Dad's pages that want one of these and aren't built yet.
static func _pages(id: String, l: Array) -> Array:
	return l.filter(func(k: String) -> bool: return Workshop.at("made_" + k) == 0 and Workshop.GADGETS[k].needs.any(func(q: Array) -> bool: return id in q[1]))


static func _fits(id: String, q: Dictionary) -> bool:
	return id in WsOrders.SORTS[q.a[0]] or id in WsOrders.SORTS[q.b[0]]


## What it's for: `kind` is one of KINDS, `say` is what to do with it, and `to` is where, if there's somewhere: [place, thing, "what's there"].
static func of(id: String) -> Dictionary:
	var food: bool = Loot.FINDS[id][2] == "food"
	var shiny: bool = Loot.FINDS[id][2] == "shiny"
	var ready := Workshop.ready(Game.me.story)
	var bench := ready and Workshop.at("book") > 0
	var build := _pages(id, Workshop.pages(Game.me.story)) if bench else []
	var orders_open: Array = WsOrders.slips() if ready and WsOrders.open() and Workshop.at("spiked") > 0 else []
	var orders: Array = orders_open.filter(func(q: Dictionary) -> bool: return _fits(id, q))
	var don := "raccoonhat" not in G.owned
	var knows_don := don and int(G.cases.get("rustle", 0)) < 0
	var later: bool = build.is_empty() and orders.is_empty() and (not _pages(id, Workshop.ORDER).is_empty() or WsOrders.ORDERS.any(func(q: Dictionary) -> bool: return Workshop.at("built_" + q.id) == 0 and _fits(id, q)))
	var it := {"kind": "KEEP", "say": "", "to": []}
	if not build.is_empty():
		it = {"kind": "BUILD", "say": "A part for %s, at Dad's workbench in the basement." % Workshop.GADGETS[build[0]].name, "to": ["basement", "ws_book", "Dad's workbench"]}
	elif not orders.is_empty():
		it = {"kind": "ORDER", "say": "It fits the order from %s, at Dad's workbench." % orders[0].who, "to": ["basement", "ws_spike", "Dad's workbench"]}
	elif shiny and knows_don:
		var n := Loot.count()
		it = {"kind": "SWAP", "say": "The Don likes shiny things. He's at the lake. He'll want eight, and I've got %s." % ("enough" if n >= 8 else str(n)), "to": ["lake", "thedon", "The Don"] if n >= 8 else []}
	elif later and ready and Workshop.at("book") == 0:
		it = {"kind": "SAVE", "say": "It might be a part. There's a notebook on Dad's workbench, in the basement.", "to": ["basement", "ws_book", "Dad's workbench"]}
	elif later:
		it = {"kind": "SAVE", "say": "It'll be good for building something, later on.", "to": []}
	elif shiny and don:
		it = {"kind": "SAVE", "say": "Somebody out there collects shiny things.", "to": []}
	elif not orders_open.is_empty():
		it.say = "Every order has room for one thing I pick myself. This would do."
	if food:
		var also: String = {"BUILD": " Also a part for %s." % (Workshop.GADGETS[build[0]].name if not build.is_empty() else ""), "ORDER": " Also fits %s's order." % (orders[0].who if not orders.is_empty() else "")}.get(it.kind, "")
		it = {"kind": "EAT", "say": "Fills up fizz, for running. Helps when I'm socially tired." + (" I'm full just now." if G.fizz > 0.98 and G.nerve > 0.98 else "") + also, "to": []}
	return it


## Everything he's found, with the same sort of thing side by side.
static func sorted() -> Array:
	var of_ := {}
	for k: String in Loot.FINDS:
		if int(G.finds.get(k, 0)) > 0: of_.get_or_add(of(k).kind, []).append(k)
	var l: Array = []
	for k: String in KINDS: l += of_.get(k, [])
	return l


## The shiny ones, with what he's got a use for left till last, so that nothing's given away that he was saving.
static func to_spare() -> Array:
	var l: Array = G.finds.keys().filter(func(k: String) -> bool: return Loot.FINDS.has(k) and Loot.FINDS[k][2] == "shiny" and int(G.finds[k]) > 0)
	var wanted := func(k: String) -> bool: return of(k).kind in ["BUILD", "ORDER"] or not _pages(k, Workshop.ORDER).is_empty()
	return l.filter(func(k: String) -> bool: return not wanted.call(k)) + l.filter(wanted)


static func fiddle(id: String) -> String:
	return FIDDLE.get(id, DONE_WITH[absi(id.hash()) % DONE_WITH.size()])


# ================================================================ what he's carrying for somebody

## What else is in the coat, that isn't in G.items: what he's built, what he's delivering, and a jar.
static func carried() -> Array:
	var l: Array = []
	for q: Dictionary in WsOrders.ORDERS:
		if Workshop.at("built_" + q.id) > 0 and Workshop.at("given_" + q.id) == 0: l.append("order:" + q.id)
	for k: String in Workshop.ORDER:
		if Workshop.at("made_" + k) > 0: l.append("made:" + k)
	if String(Snacks.box().get("carry", "")) != "": l.append("jar:" + String(Snacks.box().carry))
	if Hum.num("got") > 0 and Hum.num("n") < Hum.FINDS.size(): l.append("hum:radio")
	if not TownDays.letter().is_empty(): l.append("mail:letter")
	for k: String in Gear.ORDER: if Gear.has(k): l.append("gear:" + k)
	for k: String in Stock.RARE: if Stock.has(k): l.append("rare:" + k)
	for k: String in Chill.KIT: if Chill.has(k): l.append("chill:" + k)
	for p: Array in Quarters.PRIZES: if p[0] in WON and p[0] in Quarters.box().get("prizes", []): l.append("prize:" + p[0])
	return l


## What he won with his tickets at the arcade, and carries round. The crown goes with the hats.
const WON := {"ring": "I won it. It keeps watch, from my finger.", "comb": "I won it. It's a collectible, so it stays in the wrapper.", "specs": "I won them. They're for looking at people who say they've got nothing to hide.", "hand": "I won it. It's for things that are just out of reach."}


## One of those, or one of the story's: its name, its words, what it's for, and where: [place, thing, "what's there"].
static func thing(id: String) -> Dictionary:
	var k := id.get_slice(":", 1)
	match id.get_slice(":", 0):
		"order":
			for q: Dictionary in WsOrders.ORDERS:
				if q.id == k: return {"name": q.name, "words": "\"%s\"" % q.ask, "say": "I built it for %s. Take it over, and say hello." % q.who, "to": [G.place, "@" + q.who, q.who] if Game.me.place.things.has("@" + q.who) else []}
		"made":
			var q: Dictionary = Workshop.GADGETS[k]
			var there: String = {"key": "Stor-Mor Storage, across from the bowling.", "hook": "the drainpipe on the side of the Gulp 'n' Go.", "whistle": "the hole in the hedge, in the park behind the diner.", "goggles": "Route 9, around the back of the falls.", "badge": "the beige door, at the far end of the mall.", "balloon": "the winch by the mast, up on WPUD Hill."}[k]
			return {"name": q.name, "words": q.norb, "say": ("It's for " if Workshop.at("part_" + k) == 0 else "It's done its job. It still works, at ") + there, "to": [q.at, q.gate, "there"]}
		"gear": return {"name": Gear.ALL[k][0], "words": Gear.ALL[k][7], "say": Gear.ALL[k][5] + ("" if Gear.worn(k) else " It's staying home for now."), "to": []}
		"rare": return {"name": Stock.RARE[k][0], "words": Stock.RARE[k][7], "say": Stock.help(k) + ". There's only the one.", "to": []}
		"chill": return {"name": Chill.KIT[k][0], "words": Chill.KIT[k][5], "say": Chill.KIT[k][3], "to": []}
		"prize":
			var p: Array = Quarters.PRIZES.filter(func(q: Array) -> bool: return q[0] == k)[0]
			return {"name": p[2], "words": p[3], "say": WON[k], "to": []}
		"mail":
			return {"name": "Somebody's letter", "words": "It's addressed to %s. It isn't mine. I haven't held it up to the light. Much." % TownDays.letter().to, "say": "Take it to %s. Street signs are on the corners, and the numbers go up toward the east." % TownDays.letter().to, "to": []}
		"hum":
			return {"name": "The radio, and the hanger", "words": "It's humming. It isn't MY hum.", "say": ("The strings cross. It's on the map." if Hum.num("met") else "Hold it to a telephone pole, and turn it till it's loudest. Two poles, a good way apart, and the strings cross."), "to": []}
		"jar":
			return {"name": Snacks.find(k)[1], "words": "It's in a jar. It's moving.", "say": "Somebody in town has a craving for one of these. Ask people about snacks.", "to": []}
	if id == "postcard" and int(G.cases.get("postcard", 0)) < 0: return {"name": G.ITEMS[id][0], "words": G.ITEMS[id][1], "say": "She's read it. She let me keep hold of it. Just to keep.", "to": []}
	var w: Array = G.ITEMS.get(id, ["?", ""])
	if id == "form" and signed() > 0: w = ["Form 88-B, signed", "Five residents. In ink. One of them drew a horse."] if signed() == 5 else ["Form 88-B", "%d of the five lines are filled in." % signed() if signed() > 1 else "One of the five lines is filled in."]
	return {"name": w[0], "words": w[1], "say": (STORY.get(id, "") as String).format({"photo": Controls.key("photo"), "torch": Controls.key("torch")}), "to": []}


## How many have put their names on his form.
static func signed() -> int: return Story.SIGNERS.values().filter(func(k: String) -> bool: return G.did(k)).size()


# ================================================================ the robot

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED uses: " + t)
	for id: String in G.ITEMS:
		if not STORY.has(id): bad.call("%s has no line in Uses.STORY to say what it's for" % id)
	for id: String in WON:
		if not PocketPics.has("prize:" + id) or thing("prize:" + id).words == "": bad.call("prize:%s has no picture, or no words" % id)
	for id: String in Loot.FINDS:
		var parts: bool = not _pages(id, Workshop.ORDER).is_empty() or WsOrders.ORDERS.any(func(q: Dictionary) -> bool: return _fits(id, q))
		if Loot.FINDS[id][2] != "food" and not parts and not FIDDLE.has(id): bad.call("%s isn't for anything, and has no line in Uses.FIDDLE" % id)
	for id: String in Loot.FINDS.keys() + G.ITEMS.keys() + Loot.HATS.map(func(h: Array) -> String: return h[0]):
		if not PocketPics.has(id): bad.call("%s has no picture in PocketPics" % id)
	var fits := func(t: String) -> bool: return Kit.ui.get_multiline_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, 296, 21).y <= Kit.ui.get_height(21) * LINES + 1.0
	var kinds := func() -> Dictionary:
		var d := {}
		for k: String in Loot.FINDS:
			var u := of(k)
			if u.say == "" and u.kind != "KEEP" or not KINDS.has(u.kind): bad.call(k + " doesn't say what it's for")
			if not fits.call(u.say): bad.call("%s, too long: %s" % [k, u.say])
			d[u.kind] = int(d.get(u.kind, 0)) + 1
		return d
	var was := [G.extra.duplicate(true), G.finds.duplicate(), G.cases.duplicate(), G.owned.duplicate(), G.flags.duplicate()]
	G.extra = {}
	G.cases = {}
	G.owned = []
	G.finds = {}
	for k: String in Loot.FINDS: G.finds[k] = 2
	G.flags.erase("files")
	var d: Dictionary = kinds.call()
	if d.has("BUILD") or d.has("ORDER") or d.has("SWAP"): bad.call("it gives away what he hasn't come across: %s" % d)
	G.flags["files"] = true
	G.flags["pace_shop"] = true
	if not Workshop.ready(g.story): bad.call("the workshop isn't open, so nothing's been tested")
	Workshop.put("book")
	d = kinds.call()
	if not d.has("BUILD") or d.has("ORDER"): bad.call("with the notebook read: %s" % d)
	for k: String in Workshop.ORDER:
		Workshop.put("made_" + k)
		kinds.call()
	Workshop.put("spiked")
	for q: Dictionary in WsOrders.ORDERS: # every slip has its turn at the top
		Workshop.put("built_" + q.id)
		kinds.call()
	for q: Dictionary in WsOrders.ORDERS: Workshop.put("built_" + q.id, 0)
	G.cases["rustle"] = -1
	d = kinds.call()
	if d.has("BUILD") or not d.has("ORDER") or not d.has("SWAP"): bad.call("with everything built: %s" % d)
	Workshop.put("built_gate")
	Snacks.box()["carry"] = Snacks.RECIPES[0][0]
	if carried().size() != 8: bad.call("he's carrying %s" % [carried()])
	for id: String in carried() + G.ITEMS.keys():
		var u := thing(id)
		if not PocketPics.has(id): bad.call("%s has no picture in PocketPics" % id)
		if u.name in ["", "?"] or u.say == "" or "{" in u.say or not fits.call(u.say): bad.call("%s: %s" % [id, u])
	# the coat, a press at a time
	G.fizz = 0.2
	var coat := Loot.Pockets.new({"page": 1})
	g.ui.add_child(coat)
	await g.get_tree().process_frame
	var l := coat.list()
	if l.size() != Loot.FINDS.size(): bad.call("%d of %d things are on the page" % [l.size(), Loot.FINDS.size()])
	for i in l.size():
		coat.at_ = i
		coat.top = maxi(0, i / 4 - 3)
		for k in 5: await g.get_tree().process_frame # long enough for tools/check_text.sh to read it
		if coat.does() == "": bad.call("A does nothing on " + str(l[i]))
		if of(l[i]).kind != "EAT" and coat.does() != "Show me the way":
			await coat.choose()
			if coat.said == "": bad.call("A says nothing on " + str(l[i]))
	coat.turn(0)
	for i in coat.list().size():
		coat.at_ = i
		coat.top = maxi(0, i / 4 - 3)
		for k in 5: await g.get_tree().process_frame
	coat.turn(1)
	coat.at_ = 0
	await coat.choose()
	if int(G.finds[l[0]]) != 1 or G.fizz < 0.3: bad.call("it wasn't eaten")
	coat.queue_free()
	for q: Dictionary in WsOrders.ORDERS: Workshop.put("built_" + q.id)
	G.owned.append("raccoonhat")
	d = kinds.call()
	if d.keys().any(func(k: String) -> bool: return k not in ["EAT", "KEEP"]): bad.call("with everything done: %s" % d)
	G.extra = was[0]
	G.finds = was[1]
	G.cases = was[2]
	G.owned = was[3]
	G.flags = was[4]
	# and the way to the bench with it
	G.flags["been_basement"] = true
	Workshop.people(g.place)
	g.lead(["basement", "ws_book", "Dad's workbench"])
	if g.errand.is_empty() or not g.place.things.has(g._errand()): bad.call("the arrow doesn't know the way to the bench")
	g.errand = []
	print("USES: ", Loot.FINDS.size(), " finds, ", G.ITEMS.size(), " of the story's, every one says what it's for. At ", G.place)

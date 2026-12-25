class_name SdWhoever
extends RefCounted
## Flowers For Whoever. Greta's laid up, Gunnar can't leave the shop, and there are five bunches for the graveyard. The cards say what they
## say, and not who they're for, because Greta always just knew. So he reads the stones. And there's a sixth bunch, which nobody's written on.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_whoever"): read {stone: 1}, put {stone: 1}, wrote (what he put on the last card), told (Gunnar's said who pays), k.

const SIDE := {"id": "sd_whoever", "n": 10, "title": "Flowers For Whoever", "sticker": "question",
	"lead": "Five bunches of flowers, five cards, and not one NAME. They're for the graveyard. Somebody down there's expecting them.",
	"truth": "It said \"for whoever\". It turns out that's somebody. It's always SOMEBODY."}
const MAN := "Gunnar"
const FACTS := ["Whoever leaves the flowers never waits to see if they LIKED them. That's either manners, or it's a drop.", "People talk more in a graveyard than on a bus. And they get better ANSWERS."]
## What's on each stone, which flowers are for it (ShFlowers.KINDS), the card, and what he says when they're down.
const STONES := [
	{"t": "HAROLD\nBEEM", "says": "\"HAROLD BEEM. BACK IN FIVE MINUTES.\" ...I'll give him another five.", "f": "poppy", "n": "Poppies", "card": "It's still in the oven, hon. No hurry.", "yes": "He said five minutes. She's still keeping it WARM."},
	{"t": "DORIS\nPELL", "says": "\"DORIS PELL. SHE DID SAY.\"", "f": "daisy", "n": "Daisies", "card": "All right. It WAS the roof.", "yes": "Doris. He says it was the roof. ...I think you can rest NOW."},
	{"t": "OPAL\n& EDIE", "says": "\"OPAL AND EDIE. TWINS.\" There's a line down the middle. It looks like it was ASKED for.", "f": "fern", "n": "Ferns", "card": "Half each. Don't tell the other one she's got some.", "yes": "One half on this side. One half on that side. I didn't say a WORD."},
	{"t": "J. MOSS", "says": "\"J. MOSS. ALWAYS MEANT TO SEE THE OCEAN.\"", "f": "sun", "n": "Sunflowers", "card": "It's big, and it's loud. I brought you some. It's in the envelope.", "yes": "It's SAND. It's a whole envelope of sand. Somebody went and LOOKED, for him."},
	{"t": "BERNARD\nBAKER", "says": "\"BERNARD BAKER. NOT A BAKER. PEOPLE ASKED.\"", "f": "tulip", "n": "Tulips", "card": "Thank you for all the bread.", "yes": "He WASN'T one. He just didn't like to say no. ...Somebody ate a lot of terrible BREAD."},
]
const LAST := 5
const LAST_SAYS := "\"NAME NOT KNOWN. FOUND SMILING.\""
const WRONG := ["\"%s.\" ...No. That's not for them. I'm picking it up again, very quietly.", "\"%s.\" That'd only CONFUSE them.", "\"%s.\" I read it out loud, and it sounded like I'd got the wrong HOUSE."]
const WRITE := ["\"Somebody came.\"", "\"I don't know you EITHER.\"", "\"What did you FIND OUT?\""]
const WROTE := ["\"Somebody came.\" It's only two words. I had a longer one. It didn't need it.", "\"I don't know you EITHER.\" So that's two of us. That's practically a CLUB.", "\"What did you FIND OUT?\" You don't go smiling like that over NOTHING. I'll check back."]
const AFTER := [
	[[MAN, "Greta says you have good handwriting."], ["Norb", "How does she KNOW?"], [MAN, "She went in her slippers. In the dark. With the knee."], ["Norb", "..."], [MAN, "I said the same."]],
	[[MAN, "Man came in today. He says, \"I want some for whoever.\" I didn't tell him about it. He just wants some."], ["Norb", "It's SPREADING."]],
	[[MAN, "Thursday, there were nine of them. Bunches. On that one stone."], ["Norb", "NINE? Who FROM?"], [MAN, "Whoever."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func down(i: int) -> bool: return sub().get("put", {}).has(str(i))
static func many(k: String) -> int: return sub().get(k, {}).size()


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.has_meta("shops") and p.get_meta("shops").has("fl") and range(6).all(func(i: int) -> bool: return p.things.has("pk_row%d" % i))


static func note() -> Dictionary:
	if down(LAST): return {"hint": "That's all six. Tell Gunnar. And ask who's been paying for the one with no name on it.", "at": "sh_fl_door"}
	if many("put") == 5: return {"hint": "There's one bunch left, and nothing on the card. \"For whoever.\" There's one stone left, too."}
	var l: Array = []
	for i in 5: if not down(i): l.append(STONES[i].n)
	return {"hint": ("The graveyard's the one with \"REST EASY\" on the gate. " if many("read") == 0 else "") + "I've got %s. The cards don't say who, so I'll have to read the STONES." % (" and ".join([", ".join(l.slice(0, -1)), l[-1]]) if l.size() > 1 else l[0]).to_lower(), "at": "pk_angel" if many("read") == 0 else ""}


static func got() -> Array:
	var l: Array = []
	for i in 5:
		if down(i): l.append("%s, for %s. \"%s\"" % [STONES[i].n, (STONES[i].t as String).replace("\n", " ").capitalize().replace("J. moss", "J. Moss"), STONES[i].card])
		else: l.append("%s. \"%s\"" % [STONES[i].n, STONES[i].card])
	if down(LAST): l.append("And one for whoever. %s" % WRITE[int(sub().get("wrote", 0))])
	return l


# ================================================================ the row

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) < Sides.ON or not p.things.has("pk_row5"): return
	for i in 6:
		var n: Node3D = p.things["pk_row%d" % i].node
		if i < 5 and sub().get("read", {}).has(str(i)) and not n.has_meta("sd_name"):
			n.set_meta("sd_name", true)
			n.add_child(Kit.prop("sd_name", {"t": STONES[i].t}))
		if down(i) and not n.has_meta("sd_bunch"):
			n.set_meta("sd_bunch", true)
			var b := Kit.prop("sd_bunch", {"f": STONES[i].f if i < 5 else "mari"})
			b.position = Vector3(0.08, 0, 0.42)
			n.add_child(b)


static func wants(id: String) -> bool: return id == "@" + MAN and Sides.at(SIDE.id) == Sides.WAITING and Shops.sub("met").has("fl")


## He asks, once Norb's somebody he's met.
static func use(s: Story, id: String) -> bool:
	if not wants(id): return false
	await s.g.talk([[MAN, "Mister Norb. You have good shoes for walking?"], ["Norb", "They're SANDALS."], [MAN, "Is fine. Every Thursday, Greta takes the flowers down to the graveyard. People telephone, she writes the card, she walks it over. But today is the knee."], [MAN, "And if I shut the shop, it is only mufflers."],
		["Norb", "Who are they FOR?"], [MAN, "This is the problem. She doesn't write who. She just knows."], ["Norb", "And you can't ASK her?"], [MAN, "She is asleep. First time since Sunday. I would sooner wake a bear."], [MAN, "Five bunches. You read the card, you read the stone, you use your head."], ["Norb", "It's a CODE."], [MAN, "...Sure."],
		["Norb", "There's SIX here."], [MAN, "Yes. That one is always there. There is nothing on the card. Greta says, it's for whoever."]])
	Sides.begin(s.g, SIDE.id)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + MAN:
		if Sides.at(SIDE.id) == Sides.DONE:
			var k := int(sub().get("k", 0))
			if k >= AFTER.size(): return false
			sub()["k"] = k + 1
			await g.talk(AFTER[k])
			return true
		if down(LAST):
			await g.talk([["Norb", "They're all down. Nobody complained."], [MAN, "Good. And the last one?"], ["Norb", "He was found SMILING. Nobody ever got his name."], ["Norb", "Who pays for that one? There's four dollars in it. EVERY week. That's a paper trail."], [MAN, "I ask this, too. Thirty years, I ask. She says, \"It's in the sandwich money.\""],
				["Norb", "WHOSE sandwich money?"], [MAN, "Mine. Thirty years I think, this is a small sandwich."], ["Norb", "...Are you ANGRY?"], [MAN, "..."], [MAN, "No. I think it's the best thing I ever did, and I was only hungry."]])
			Purse.earn(g, 12, "He says it's what a sandwich costs, these days.")
			Sides.finish(g, SIDE.id)
			return true
		return false
	if not id.begins_with("pk_row"): return false
	var i := int(id.trim_prefix("pk_row"))
	if Sides.at(SIDE.id) == Sides.DONE:
		g.bark((STONES[i].says if i < 5 else "Somebody's been. There's another bunch, next to mine. The card says, \"So did I.\"") as String)
		return true
	await _stone(s, i)
	return true


static func _stone(s: Story, i: int) -> void:
	var g := s.g
	if down(i):
		g.bark(STONES[i].says if i < 5 else LAST_SAYS + " Still smiling, I expect.")
		return
	if not sub().has("read"): sub()["read"] = {}
	if not sub().read.has(str(i)):
		sub().read[str(i)] = 1
		Sound.play("rustle")
		await g.talk([["Norb", "It's worn nearly smooth. But if I get the light behind it..."], ["Norb", STONES[i].says if i < 5 else LAST_SAYS]])
		people(g.place)
		G.save()
	if i == LAST:
		await _last(s)
		return
	var l := range(5).filter(func(k: int) -> bool: return not down(k))
	g.lock()
	await g.talk([["Norb", STONES[i].says]])
	var j := await g.ask(l.map(func(k: int) -> String: return "%s: \"%s\"" % [STONES[k].n, STONES[k].card]) + ["(I'll think about it)"])
	if g.robot and j < l.size() and l[j] != i and sub().get("no", 0) != 0: j = l.find(i)
	g.hush()
	if j < l.size():
		if l[j] != i:
			var n := int(sub().get("no", 0))
			sub()["no"] = n + 1
			await g.talk([["Norb", WRONG[n % WRONG.size()] % (STONES[l[j]].card as String).trim_suffix(".")]])
		else:
			if not sub().has("put"): sub()["put"] = {}
			sub().put[str(i)] = 1
			g.norb.pose = "crouch"
			Sound.play("rustle")
			people(g.place)
			await g.wait(0.8)
			g.norb.pose = "stand"
			await g.talk([["Norb", STONES[i].yes]])
			Sides.found(g, SIDE.id, "%s are down. %d of 5." % [STONES[i].n, many("put")])
	g.loose()


static func _last(s: Story) -> void:
	var g := s.g
	if many("put") < 5:
		await g.talk([["Norb", "Nobody's sent this one a CARD. I'll do the others first. Then we'll see."]])
		return
	g.lock()
	await g.talk([["Norb", "\"For whoever.\""], ["Norb", "Well. You're whoever."], ["Norb", "They've left the card for me to do. I don't know what you say to somebody you've never MET."]])
	var i := await g.ask(WRITE)
	g.hush()
	sub()["wrote"] = i
	sub().put[str(LAST)] = 1
	g.norb.pose = "crouch"
	Sound.play("rustle")
	people(g.place)
	await g.wait(1.0)
	g.norb.pose = "stand"
	await g.talk([["Norb", WROTE[i]]])
	g.loose()
	Sides.found(g, SIDE.id, "That's all six. Nobody's been left out.")


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	if kind == "sd_name":
		m.size = Vector3.ZERO
		m.say(Vector3(0, 0.6, 0.095), Vector3.ZERO, o.get("t", ""), 0.1, Color("3a3830"))
		return true
	if kind != "sd_bunch": return false
	m.size = Vector3.ZERO
	var f: Array = ShFlowers.KINDS[0]
	for q: Array in ShFlowers.KINDS: if q[0] == o.get("f", "rose"): f = q
	m.bar(Vector3(-0.16, 0.05, 0.05), Vector3(0.1, 0.09, 0), 0.05, Color("e8e0cc"), 0, 0, 7, 0.1) # the paper
	for i in 7:
		var a := i * 2.4
		var at := Vector3(0.18 + (i % 3) * 0.045, 0.1 + cos(a) * 0.05, sin(a) * 0.1)
		m.bar(Vector3(0.05, 0.08, 0), at, 0.012, Color("4a7a3a"), 0, 0, 4)
		m.ball(at, Vector3(0.055, 0.055, 0.055), Color(f[3]), 0, 0.08, 5, 7)
		m.ball(at + Vector3(0.035, 0.02, 0), Vector3(0.024, 0.024, 0.024), Color(f[4]), 0, 0.08, 4, 6)
	m.box(Vector3(-0.08, 0.13, 0.03), Vector3(0.12, 0.01, 0.08), Color("fbf8f0"))
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: for whoever, " + t)
	var s := g.story
	for q: Dictionary in STONES: if not ShFlowers.KINDS.any(func(f: Array) -> bool: return f[0] == q.f): bad.call("there's no flower called " + q.f)
	G.extra.erase("sides")
	G.hour = 11.0
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("there's no graveyard, or no flower shop")
		print("ROBOT the flowers have to wait for the graveyard")
		return
	Sides.nip(g, p.spots.sh_fl_in)
	if not p.folk.has(MAN): return bad.call("Gunnar isn't in")
	await s.use("@" + MAN)
	Sides.put(SIDE.id, Sides.WAITING)
	if not wants("@" + MAN): bad.call("they've met, and he doesn't ask")
	await s.use("@" + MAN)
	if not Sides.on(SIDE.id): bad.call("it doesn't begin")
	await s.use("@" + MAN)
	for i in 6:
		if p.path(g.norb.position, p.nearest_free(p.things["pk_row%d" % i].at)).is_empty(): bad.call("he can't walk to stone %d" % i)
	await s.use("pk_row5")
	for i in 5: # till they're all down: he gets one or two wrong
		for n in 6: if not down(i): await s.use("pk_row%d" % i)
		if not down(i): bad.call("nothing's right for " + STONES[i].t)
		if note().hint == "" or got().size() != 5: bad.call("he's lost count")
	await s.use("pk_row5")
	if not down(LAST) or not p.things.pk_row5.node.has_meta("sd_bunch"): bad.call("there's nothing for whoever")
	Sides.nip(g, p.spots.sh_fl_in)
	await s.use("@" + MAN)
	if Sides.at(SIDE.id) != Sides.DONE: bad.call("it isn't over")
	for i in 5: await s.use("@" + MAN)
	for i in 6: await s.use("pk_row%d" % i)
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT six bunches, and nobody left out")
	G.extra.erase("sides")

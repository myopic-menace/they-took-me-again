class_name SdWhoever
extends RefCounted
## Flowers For Whoever. Greta's laid up, Gunnar can't leave the shop, and there are five bunches for the graveyard. The cards say what they
## say, and not who they're for, because Greta always just knew. So he reads the stones. And there's a sixth bunch, which nobody's written on.
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_whoever"): sw (0 to 4: how far it's got with somebody swapping Harold's flowers and Doris's), read {stone: 1}, put {stone: 1}, wrote (what he put on the last card), told (Gunnar's said who pays), k.

const SIDE := {"id": "sd_whoever", "n": 5.8, "title": "Flowers For Whoever", "sticker": "question",
	"lead": "Five bunches of flowers, five cards, and not one NAME. They're for the graveyard. Somebody down there's expecting them.",
	"truth": "It said \"for whoever\". It turns out that's somebody. It's always SOMEBODY."}
const MAN := "Gunnar"
const BEEM := "Mrs. Beem"
const PELL := "Mr. Pell"
const NAMES := {BEEM: "e0a8c8", PELL: "a8c0e0"}
const LOOKS := {
	BEEM: {"skin": "e8c4a8", "hair": "b8a8c8", "hair_style": "curl", "dress": "7a4a78", "glasses": "c8a050", "belly": 0.25, "tall": 0.84},
	PELL: {"skin": "c89a78", "hair": "e0dcd4", "hair_style": "ring", "top": "6a8a9a", "straps": "8a3a30", "legs": "5a5248", "beard": "tache", "tall": 0.95}}
const SETTLE := ["Half and half. On BOTH of them", "They take TURNS. By the week", "I'll MEASURE them"]
const SETTLED := [
	[["Norb", "Half poppies, half daisies. Him AND her. Then nobody's got more, and nobody's got better."], [BEEM, "Doris would hate that."], [PELL, "So would Harold."], [BEEM, "..."], [PELL, "Let's do it."]],
	[["Norb", "Harold has the daisies this week. Doris has them next week. It'll be on a CHART."], [BEEM, "And who keeps the chart?"], [PELL, "Not HER."], [BEEM, "Not HIM."], ["Norb", "I've already LAMINATED it."]],
	[["Norb", "Nine and a quarter inches. And... nine and a quarter inches. It's a TIE."], [BEEM, "It's never been a tie."], [PELL, "I'd want that done with a PROPER tape measure."], [BEEM, "For once in his life, he's right."]],
]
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
	[[MAN, "Greta says you have good handwriting."], ["Norb", "How does she know?"], [MAN, "She went in her slippers. In the dark. With the knee."], ["Norb", "..."], [MAN, "I said the same."]],
	[[MAN, "Man came in today. He says, \"I want some for whoever.\" I didn't tell him about it. He just wants some."], ["Norb", "It's SPREADING."]],
	[[MAN, "This week, there were fourteen of them. Bunches. On that one stone."], ["Norb", "Fourteen? Who from?"], [MAN, "Whoever."]],
]


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return bool(sub().get(k, false))
static func down(i: int) -> bool: return sub().get("put", {}).has(str(i))
static func many(k: String) -> int: return sub().get(k, {}).size()


## How far it's got: nothing yet, swapped, put back, swapped again, and settled. Anybody who'd got past it before it was there has missed it.
static func swaps() -> int: return 4 if down(LAST) or Sides.at(SIDE.id) == Sides.DONE else int(sub().get("sw", 0))
static func swapped() -> bool: return swaps() in [1, 3]


static func can(p: Place) -> bool:
	return p.key == "pudding" and p.has_meta("shops") and p.get_meta("shops").has("fl") and range(6).all(func(i: int) -> bool: return p.things.has("pk_row%d" % i))


static func note() -> Dictionary:
	if down(LAST): return {"hint": "That's all six. Tell Gunnar. And ask who's been paying for the one with no name on it.", "at": "sh_fl_door"}
	if many("put") == 5 and swaps() < 4:
		return [{"hint": "That's five. There's one bunch left, and one stone left. Easy."}, {"hint": "Harold's got the DAISIES, and Doris has got the POPPIES. I didn't do that. Put them back the right way around."},
			{"hint": "Back how they were. Now for the last one."}, {"hint": "They've been swapped AGAIN. I was four steps away. There's somebody HERE. Get behind the angel, and wait.", "at": "pk_angel"}][swaps()]
	if many("put") == 5: return {"hint": "There's one bunch left, and nothing on the card. \"For whoever.\" There's one stone left, too."}
	var l: Array = []
	for i in 5: if not down(i): l.append(STONES[i].n)
	return {"hint": ("The graveyard's the one with \"REST EASY\" on the gate. " if many("read") == 0 else "") + "I've got %s. The cards don't say who, so I'll have to read the STONES." % (" and ".join([", ".join(l.slice(0, -1)), l[-1]]) if l.size() > 1 else l[0]).to_lower(), "at": "pk_angel" if many("read") == 0 else ""}


static func got() -> Array:
	var l: Array = []
	for i in 5:
		if down(i): l.append("%s, for %s. \"%s\"" % [STONES[i].n, (STONES[i].t as String).replace("\n", " ").capitalize().replace("J. moss", "J. Moss"), STONES[i].card])
		else: l.append("%s. \"%s\"" % [STONES[i].n, STONES[i].card])
	if swaps() >= 4 and has("who"): l.append("Mrs. Beem and Mr. Pell. They've been at it over a window box since before I was BORN.")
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
		if not down(i): continue
		var k: int = 1 - i if i < 2 and swapped() else i # whose it is, really
		if n.has_meta("sd_bunch") and int(n.get_meta("sd_bunch")) != k:
			n.get_node("sd_bunch").free()
			n.remove_meta("sd_bunch")
		if not n.has_meta("sd_bunch"):
			n.set_meta("sd_bunch", k)
			var b := Kit.prop("sd_bunch", {"f": STONES[k].f if k < 5 else "mari"})
			b.name = "sd_bunch"
			b.position = Vector3(0.08, 0, 0.42)
			n.add_child(b)


static func wants(id: String) -> bool: return id == "@" + MAN and Sides.at(SIDE.id) == Sides.WAITING and Shops.sub("met").has("fl")


## He asks, once Norb's somebody he's met.
static func use(s: Story, id: String) -> bool:
	if not wants(id): return false
	await s.g.talk([[MAN, "Mister Norb. Hold this."], ["Norb", "It's FLOWERS. There's a card. \"FOR WHOEVER.\" Whoever WHAT?"], [MAN, "There is no name. There is never a name. But every week, somebody pays."], ["Norb", "Who pays?"], [MAN, "Greta won't tell me. I am only the husband."],
		[MAN, "It goes to the graveyard, with these five. Greta walks them over. But today is the knee."], ["Norb", "And who are THESE for?"], [MAN, "Also she doesn't write. She just knows."], ["Norb", "And you can't ask her?"], [MAN, "She is asleep. First time since Sunday. I would sooner wake a bear."],
		[MAN, "You read the card, you read the stone, you use your head."], ["Norb", "It's a CODE."], [MAN, "...Sure."]])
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
			await g.talk([["Norb", "They're all down. Nobody complained."], [MAN, "Good. And the last one?"], ["Norb", "He was found SMILING. Nobody ever got his name."], ["Norb", "Who pays for that one? There's four dollars in it. EVERY week. That's a paper trail."], [MAN, "Thirty years, I ask this. She won't tell me. Today I ask when she is half asleep. She says, \"It's in the sandwich money.\""],
				["Norb", "Whose sandwich money?"], [MAN, "Mine. Thirty years I think, this is a small sandwich."], ["Norb", "...Are you angry?"], [MAN, "..."], [MAN, "No. I think it's the best thing I ever did, and I was only hungry."],
				[MAN, "Here. There is one more."], ["Norb", "That's SEVEN. You said six."], [MAN, "Six is for the graveyard. This one Greta says goes home with whoever carried them."], ["Norb", "What's it say on the card?"], [MAN, "It never says."], ["Norb", "I'm WHOEVER."]])
			Purse.earn(g, 12, "He says it's what a sandwich costs, these days.")
			Sides.finish(g, SIDE.id)
			return true
		return false
	if id == "pk_angel" and Sides.on(SIDE.id) and swaps() == 3:
		await _caught(s)
		return true
	if not id.begins_with("pk_row"): return false
	var i := int(id.trim_prefix("pk_row"))
	if Sides.at(SIDE.id) == Sides.DONE:
		g.bark((STONES[i].says if i < 5 else "Somebody's been. There's another bunch, next to mine. The card says, \"So did I.\"") as String)
		return true
	await _stone(s, i)
	return true


static func _stone(s: Story, i: int) -> void:
	var g := s.g
	if i < 2 and swapped():
		if swaps() == 3: g.bark("No. They'd only do it AGAIN. I need to see who it IS. From behind the angel.")
		else:
			sub()["sw"] = 2
			Sound.play("rustle")
			people(g.place)
			await g.talk([["Norb", "Poppies on Harold. Daisies on Doris. There. Nobody touch ANYTHING."]])
			await _swap(s)
		return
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
			g.norb.pose = "cower"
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
	if swaps() < 4:
		await _swap(s)
		return
	g.lock()
	await g.talk([["Norb", "\"For whoever.\""], ["Norb", "Well. You're whoever."], ["Norb", "They've left the card for me to do. I don't know what you say to somebody you've never MET."]])
	var i := await g.ask(WRITE)
	g.hush()
	sub()["wrote"] = i
	sub().put[str(LAST)] = 1
	g.norb.pose = "cower"
	Sound.play("rustle")
	people(g.place)
	await g.wait(1.0)
	g.norb.pose = "stand"
	await g.talk([["Norb", WROTE[i]]])
	g.loose()
	Sides.found(g, SIDE.id, "That's all six. Nobody's been left out.")


## He goes to do the last one, and it's happened behind his back.
static func _swap(s: Story) -> void:
	var g := s.g
	var again := swaps() >= 2
	if swapped():
		await g.talk([["Norb", "Not yet. Harold's got Doris's flowers, and Doris has got HAROLD'S. I can't leave it like that."]])
		return
	sub()["sw"] = 3 if again else 1
	await g.wait(0.8)
	Sound.play("rustle")
	people(g.place)
	if g.place.key == "pudding": g.cam(g.place.things.pk_row0.at + Vector3(1.5, 0.3, 0.6), 6.0)
	await g.wait(0.7)
	await g.talk([["Norb", "They've done it AGAIN. I turned around ONCE. To make sure nobody was LOOKING."], ["Norb", "Harold hasn't moved. I'd have HEARD."], ["Norb", "There's somebody in this graveyard with very strong OPINIONS."]] if again
		else [["Norb", "Hold on. Harold had the POPPIES."], ["Norb", "Now he's got daisies. And Doris has got poppies. They've SWAPPED."], ["Norb", "Either I did that, or THEY did."], ["Norb", "...I'm going to put them back, and we'll all say it was me."]])
	g.cam_back()
	Sides.found(g, SIDE.id, "Swapped again. Somebody's hiding in here. So I'll hide BETTER." if again else "Somebody's swapped Harold's flowers with Doris's.")


static func _caught(s: Story) -> void:
	var g := s.g
	var p := g.place
	g.lock()
	await g.ui.fade(1.0, 0.5)
	sub()["sw"] = 2
	people(p)
	g.norb.position = p.nearest_free(p.things.pk_angel.at + Vector3(1.0, 0, 1.6))
	g.norb.pose = "sneak"
	var a: Vector3 = p.things.pk_row0.at
	var b: Vector3 = p.things.pk_row1.at
	var one := p.nearest_free(a + Vector3(0.5, 0, 1.5))
	p.person(BEEM, one.x, one.z, 200)
	g.cam((a + b) * 0.5 + Vector3(0.2, 0.2, 1.0), 6.8)
	g.ui.fade(0.0, 0.6)
	await g.wait(0.9)
	p.folk[BEEM].pose = "cower"
	Sound.play("rustle")
	sub()["sw"] = 3
	people(p)
	await g.wait(0.9)
	p.folk[BEEM].pose = "stand"
	g.norb.position = p.nearest_free(b + Vector3(2.3, 0, 0.5))
	g.norb.pose = "stand"
	g.face(g.norb, p.folk[BEEM])
	g.face(p.folk[BEEM], g.norb)
	await g.talk([["Norb", "FREEZE. Put down the DAISIES."], [BEEM, "I will not. Look at them! He's got poppies. Poppies look like somebody sneezed."], ["Norb", "They're from YOU. It's on the card. \"It's still in the oven, hon.\" You're Mrs. BEEM."], [BEEM, "That was before I saw what SHE was getting."],
		["Norb", "DORIS?"], [BEEM, "Thirty years next door to that woman. Whatever I put in my window box, she'd have it in hers by Friday. Only bigger."], ["Norb", "Mrs. Beem. She's passed ON."], [BEEM, "And look! She's STILL at it!"]])
	var two := p.nearest_free(b + Vector3(0.7, 0, 1.1))
	p.person(PELL, two.x, two.z, 260)
	Sound.play("rustle")
	g.face(p.folk[BEEM], p.folk[PELL])
	g.face(p.folk[PELL], p.folk[BEEM])
	await g.talk([[PELL, "I KNEW it! That's my Doris's daisies!"], ["Norb", "Where did YOU come from?"], [PELL, "Behind the big one. I've been here since ten. I put them back twice."], ["Norb", "So did I!"], [PELL, "Then who's been putting them back WRONG?"], ["Norb", "...I think we were taking TURNS."],
		[BEEM, "She copied my window box, Stanley Pell, and you know it!"], [PELL, "Your Harold copied my ROOF!"], ["Norb", "(\"All right. It WAS the roof.\")"], [BEEM, "He improved it!"], [PELL, "It came off in the wind! It's in MY yard!"], ["Norb", "STOP. People are trying to REST. I'm going to settle this."]])
	var i := await g.ask(SETTLE)
	g.hush()
	sub()["who"] = i + 1
	await g.talk(SETTLED[i])
	await g.talk([[BEEM, "Next Thursday, then."], [PELL, "Ten o'clock. And I'll be bringing LILIES."], [BEEM, "You wouldn't DARE."]])
	sub()["sw"] = 4
	await g.ui.fade(1.0, 0.5)
	p.drop(BEEM)
	p.drop(PELL)
	people(p)
	g.cam_back()
	g.ui.fade(0.0, 0.5)
	await g.talk([["Norb", "They've gone out by the same gate. They're still at it. He's holding it open for her, and she says he's holding it WRONG."], ["Norb", "Anyway. There's one left."]])
	g.loose()
	Sides.found(g, SIDE.id, "It's settled. It won't STAY settled.")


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
	for i in 5: # till they're all down: he gets one or two wrong, and he can think about it as often as he likes
		for n in 40: if not down(i): await s.use("pk_row%d" % i)
		if not down(i): bad.call("nothing's right for " + STONES[i].t)
		if note().hint == "" or got().size() != 5: bad.call("he's lost count")
	await s.use("pk_row5")
	if swaps() != 1 or down(LAST): bad.call("nobody's swapped them")
	await s.use("pk_row5")
	await s.use("pk_row0")
	if swaps() != 3 or note().at != "pk_angel": bad.call("they aren't swapped again")
	await s.use("pk_row1")
	await s.use("pk_angel")
	if swaps() != 4 or p.folk.has(BEEM) or p.folk.has(PELL): bad.call("it isn't settled")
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

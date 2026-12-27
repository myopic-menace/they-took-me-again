class_name SdGuest
extends RefCounted
## Table For Five. Somebody orders five pies a month from Wanda, and one always comes back whole. It's Mr. Pembroke's, and nobody's ever
## seen him. So Norb goes in black tie, and they take him for Mr. Pembroke. Here there's nothing to sneak past: he has to make somebody up,
## and then remember what he said. SPOILERS: docs/spoilers/disguise-SPOILERS.md
##
## Sides.sub("sd_guest"): saw, said, k, out (undercover.gd), life {who: which answer he gave}, over (only Wanda's left), told, miss

const SIDE := {"id": "sd_guest", "n": 5.15, "title": "Table For Five", "sticker": "question", "ahead": true,
	"lead": "First Pudding Savings has a dinner in the lobby, once a month. They order five pies. Four come back as crumbs. One comes back whole.",
	"truth": "Nobody's ever met Mr. Pembroke, because there isn't one. The room's only for parties of five or more, and there were four of them."}
const KEY := "sdbank"
const FIT := "tx"
const DOOR := "sh_bn_door"
const WANDA := "Wanda"
const HOST := "Real Estate Agent"
const PIANO := "Piano Tuner"
const PEN := "Woman With A Petition"
const CUP := "Lady With A Full Cup"
const HIM := "Mr. Pembroke"
const FACTS := ["If two people say they've met you, you've been introduced. That's the law, at a party.", "A top hat's only a hat that's had a promotion.",
	["@Real Estate Agent", "She's sold two houses with no roof. She called it \"open plan, upward\"."]]

## Who asks him what, what he can say he is, what they say to each, and how it comes back to him over dinner.
const LIFE := {
	PIANO: {"q": "Mr. Pembroke! At LAST. What was it that you do, again?", "a": ["Lighthouses", "Buttons", "I'm retired, from trains"],
		"re": ["Lighthouses! Of course. I can hear it in your voice. You've got a bit of a foghorn.", "Buttons. I knew it was something small and round.", "Trains! That's it. You've got a very steady rhythm, for a retired man."],
		"back": "I was telling everybody about your work. How long is it you've been in...", "then": ["I've BEEN to one of yours. I climbed it. The view was mostly up.", "I've got one of yours on. It's this one. It's never let me down.", "I took one of yours, once. To the end. I didn't want to get off."]},
	PEN: {"q": "You've missed fifteen years of dinners. Where have you BEEN?", "a": ["At sea", "On hold", "In Toledo"],
		"re": ["At sea. For fifteen years. That's nearly all of it, isn't it?", "On hold? With who? Never mind. I've been there too.", "Toledo. That's an hour away. ...No, I don't blame you."],
		"back": "I've put you down on the seating chart as \"away\". But I never wrote down where. Was it...", "then": ["I wrote to you there. It must have got wet.", "I tried to call you. It was busy. Well. It WOULD be.", "I went to Toledo to look for you. I found a very good sandwich."]},
	CUP: {"q": "And what have you done with your horse, dear?", "a": ["He's much faster now", "He was always a dog", "We don't speak"],
		"re": ["Faster! At his age. I must slow down.", "A dog. That explains the photograph.", "Oh, dear. And you were so close. I nearly spilled."],
		"back": "We were all so worried about your horse, dear. Tell them what it was. I always get it wrong.", "then": ["I rode him once. I didn't spill a drop.", "I threw him a stick, at Easter. I thought he was being polite.", "He's written to me, you know. He's sorry. He can't spell it."]}}

const JOB := {"key": KEY, "clock": "NAME TAG TIME", "side": "sd_guest", "fit": FIT,
	"busy": {
		"sd_gt_tray": ["Have something on a stick", "It's a cube of cheese, on a stick. The stick's the same as anybody's. It's the HOLDING that costs money.", "I've had another. I looked at it first, as though I might send it back.", "It's an olive. I've put it in my pocket. I'll deal with it as myself."],
		"sd_gt_vault": ["Admire the vault", "\"Mmm,\" I said. Out loud. That's what you say to a big door.", "I tapped it. It's a good vault. It didn't tell me anything.", "I've nodded at it. Slowly. From money, to money."]},
	"look": {
		"sd_gt_card": {"verb": "Read the place cards", "says": "Five little cards. Four of them are new. \"MR. PEMBROKE\" has been folded and unfolded so often it's nearly two cards.", "note": "Mr. Pembroke's place card is years old. They put it out every month.", "again": "\"MR. PEMBROKE.\" It's got gravy on it from before I'd ever been here."},
		"sd_gt_rule": {"verb": "Read the sign", "says": "\"LOBBY AVAILABLE FOR PRIVATE DINNERS. PARTIES OF FIVE OR MORE. NO EXCEPTIONS.\" Somebody's underlined \"five\".", "note": "The lobby's only for parties of five or more. No exceptions.", "again": "Parties of five or more. There's four of them, and me."},
		"sd_gt_photos": {"verb": "Look at the photographs", "nosy": true, "says": "It's one of these dinners, every year for fifteen years. Four people, and an empty chair. In every one, they've left a bit of room for him.", "note": "Fifteen years of photographs. Four people, and a chair.", "again": "In this one, somebody's got an arm around the chair."}},
	"never": [],
	"out": [[[PEN, "Excuse me. Are you on the list?"], ["Norb", "I'm..."], [PEN, "I've GOT the list."]], [[CUP, "I don't believe we've met, dear."], ["Norb", "We've met for years."], [CUP, "Then I'd have remembered your shoes."]]]}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func has(k: String) -> bool: return sub().has(k)
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func life() -> Dictionary: return Undercover.table(JOB, "life")
static func open() -> bool: return G.hour >= 18.0 and G.hour < 23.0
static func can(p: Place) -> bool: return p.key == "pudding" and SdGuard.over() and G.chapter >= 6 and p.things.has(DOOR) and p.get_meta("shops", {}).has("ta")
static func gate(p: Place) -> Vector3: return p.nearest_free(p.things[DOOR].at + Vector3(0, 0, 1.3))
static func ready_() -> bool: return life().size() == LIFE.size() and Undercover.many(JOB) == JOB.look.size()


static func note() -> Dictionary:
	if has("over"): return {"hint": "Wanda's been baking for that chair for fifteen years. I'd better go and tell her who's in it.", "at": "@" + WANDA}
	if not Disguise.has(FIT): return {"hint": "It's black tie. The tailor's got one that nobody ever came back for. That's %s." % Disguise.where(FIT), "at": "dg_tx"}
	if G.place != KEY: return {"hint": "The dinner's at First Pudding Savings, downtown, from 6 in the evening till 11. They won't open the door to a trench coat.", "at": DOOR}
	if ready_(): return {"hint": "I'm Mr. Pembroke. I've got a whole life now, and I'd better not forget any of it. The lady who sells houses is about to say it's dinner.", "at": "@" + HOST, "place": KEY}
	var l: Array = LIFE.keys().filter(func(who: String) -> bool: return not life().has(who))
	return {"hint": "They think I'm Mr. Pembroke. I'll meet everybody, and look at what's on the walls. And I'll have to REMEMBER what I tell them.", "at": "@" + l[0] if not l.is_empty() else "", "place": KEY}


static func got() -> Array:
	var l: Array = ["They order five pies, and one's always whole. It's Mr. Pembroke's."]
	for who: String in LIFE: if life().has(who): l.append("%s, about me: \"%s.\"" % [HIM, LIFE[who].a[int(life()[who])]])
	return l + Undercover.notes(JOB)


# ================================================================ the lobby

static func place(key: String, p: Place) -> void:
	if key != KEY: return
	p.size_up(KEY, 18, 15, Color("0a0808"), 0)
	p.sky = false
	p.tint = Color("a08a70")
	p.glow = 0.55
	p.tune = "cozy"
	p.house("gt", 1, 1, 16, 12, {"roof": "none", "c": "c8c0b0", "p": 2})
	p.room("gt", "First Pudding Savings", 1, 1, 16, 12, Color("d8d0c4"), 5, Color("5a6a58"), 8)
	var u := func(id: String, name_: String, more := {}) -> Dictionary: return Places.u("sd_gt_" + id, name_, "", {"reach": 1.7}.merged(more, true))
	p.put("sd_gt_vault", 3.4, 1.2, 0, {}, u.call("vault", "The vault", {"reach": 2.0}))
	p.put("sd_gt_teller", 10.4, 1.9, 0, {})
	p.put("sd_gt_rule", 14.6, 1.06, 0, {}, u.call("rule", "A sign about the lobby"))
	p.put("sd_gt_photos", 1.06, 5.2, 90, {}, u.call("photos", "Some photographs"))
	p.put("rug", 8.6, 7.2, 0, {"w": 7.4, "d": 4.6, "c": "6a2a34"}, {"free": true})
	p.put("sd_gt_table", 8.6, 7.0, 0, {}, u.call("card", "The table", {"reach": 2.1}))
	p.put("sd_gt_tray", 14.6, 6.4, 0, {}, u.call("tray", "Things on sticks"))
	p.put("plant", 1.7, 1.8, 0)
	p.put("plant", 16.2, 11.9, 0)
	p.put("sd_ap_door", 3.4, 12.9, 180, {}, u.call("out", "The way out", {"reach": 1.5}))
	for q: Array in [[5.6, 10.6], [3.6, 4.4], [13.6, 9.6], [12.6, 4.0]]: p.put("bulb", q[0], q[1], 0, {}, {"free": true})
	p.spots = {"in": Vector3(3.6, 0, 11.6), "chair": Vector3(8.6, 0, 9.2)}


static func prop(what: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	var v := func(x: float, y: float, z: float) -> Vector3: return Vector3(x, y, z)
	match what:
		"sd_gt_vault":
			m.size = v.call(2.6, 2.6, 0.5)
			m.box(v.call(0, 1.3, -0.05), v.call(2.6, 2.6, 0.2), Color("7a7a80"))
			m.at(v.call(0, 1.3, 0.12), v.call(90, 0, 0)).cyl(Vector3.ZERO, 1.05, 1.05, 0.16, Color("a8aab0"), 0, 0.2, 24).cyl(v.call(0, 0.1, 0), 0.82, 0.82, 0.06, Color("8a8c94"), 0, 0.2, 24).at()
			for i in 4: m.bar(v.call(0, 1.3, 0.27), v.call(cos(i * PI / 2 + 0.4) * 0.5, 1.3 + sin(i * PI / 2 + 0.4) * 0.5, 0.27), 0.035, Color("d8b050"))
			m.ball(v.call(0, 1.3, 0.3), v.call(0.1, 0.1, 0.06), Color("d8b050"))
		"sd_gt_teller":
			m.size = v.call(5.2, 1.4, 0.7)
			m.box(v.call(0, 0.55, 0), v.call(5.2, 1.1, 0.6), Color("5a3a28"), 1).box(v.call(0, 1.13, 0), v.call(5.3, 0.07, 0.74), Color("d8d0c4"), 5)
			for i in 14: m.bar(v.call(-2.5 + i * 0.385, 1.16, -0.1), v.call(-2.5 + i * 0.385, 1.9, -0.1), 0.018, Color("d8b050"))
			m.bar(v.call(-2.55, 1.9, -0.1), v.call(2.55, 1.9, -0.1), 0.03, Color("d8b050"))
		"sd_gt_rule":
			m.box(v.call(0, 1.6, 0.02), v.call(1.1, 0.9, 0.04), Color("d8b050")).box(v.call(0, 1.6, 0.045), v.call(1.0, 0.8, 0.01), Color("f4f0e4"))
			for i in 4: m.box(v.call(0, 1.86 - i * 0.16, 0.055), v.call([0.8, 0.7, 0.6, 0.44][i], 0.05, 0.004), Color("3a3a3a"))
			m.box(v.call(-0.1, 1.49, 0.056), v.call(0.22, 0.02, 0.004), Color("c83a2a"))
		"sd_gt_photos":
			for i in 8:
				var at: Vector3 = v.call(-1.2 + (i % 4) * 0.8, 1.9 - (i / 4) * 0.62, 0.02)
				m.box(at, v.call(0.64, 0.48, 0.04), Color("4a3020")).box(at + v.call(0, 0, 0.025), v.call(0.54, 0.38, 0.01), Color("c8b898"))
				for k in 4: m.ball(at + v.call([-0.2, -0.09, 0.1, 0.21][k], 0.0, 0.035), v.call(0.035, 0.05, 0.01), Color(["6a4a7a", "3a5a6a", "a84a4a", "4a4a4a"][k]))
		"sd_gt_table":
			m.size = v.call(4.4, 0.8, 1.7)
			m.box(v.call(0, 0.76, 0), v.call(4.4, 0.05, 1.7), Color("b8b0a4")).box(v.call(0, 0.6, 0.85), v.call(4.4, 0.36, 0.02), Color("a8a094")).box(v.call(2.2, 0.6, 0), v.call(0.02, 0.36, 1.7), Color("e0dacb"))
			for x: float in [-2.0, 2.0]: for z: float in [-0.7, 0.7]: m.box(v.call(x, 0.35, z), v.call(0.08, 0.7, 0.08), Color("4a3020"))
			for q: Array in [[-1.4, -0.5], [0.0, -0.5], [1.4, -0.5], [-0.0, 0.5], [1.4, 0.5]]:
				m.cyl(v.call(q[0], 0.8, q[1]), 0.2, 0.2, 0.02, Color("e4e4e8")).box(v.call(q[0] + 0.3, 0.83, q[1]), v.call(0.16, 0.09, 0.02), Color("fffaf0")).cyl(v.call(q[0] - 0.3, 0.87, q[1]), 0.04, 0.03, 0.16, Color("c8d8e0"), 0, 0.2)
			for x: float in [-0.7, 0.7]: m.cyl(v.call(x, 0.92, 0), 0.02, 0.02, 0.28, Color("f8f4e8")).ball(v.call(x, 1.1, 0), v.call(0.025, 0.05, 0.025), Color("ffc060"), 0, 1.0)
			for q: Array in [[-1.4, -1.15], [0.0, -1.15], [1.4, -1.15], [0.0, 1.15], [1.4, 1.15]]:
				m.box(v.call(q[0], 0.45, q[1]), v.call(0.46, 0.07, 0.44), Color("8a3a44")).box(v.call(q[0], 0.8, q[1] + (0.2 if q[1] > 0 else -0.2)), v.call(0.46, 0.7, 0.05), Color("5a3a28"))
		"sd_gt_tray":
			m.size = v.call(0.9, 0.95, 0.6)
			m.box(v.call(0, 0.44, 0), v.call(0.9, 0.88, 0.6), Color("f4f0e8")).cyl(v.call(0, 0.9, 0), 0.28, 0.28, 0.02, Color("d8d8e0"), 0, 0.3)
			for i in 6: m.box(v.call(cos(i * 1.05) * 0.16, 0.94, sin(i * 1.05) * 0.16), v.call(0.05, 0.05, 0.05), Color("f0b040")).bar(v.call(cos(i * 1.05) * 0.16, 0.95, sin(i * 1.05) * 0.16), v.call(cos(i * 1.05) * 0.16, 1.05, sin(i * 1.05) * 0.16), 0.006, Color("e8d8b0"))
		_: return false
	return true


const BEST := {HOST: {"coat": "5a2a4a"}, PIANO: {"coat": "1a1a22", "top": "f8f6f0", "bow": "14141a"}, PEN: {"coat": "2a4a5a"}, CUP: {}}

static func people(p: Place) -> void:
	if p.key != KEY or Game.me == null or has("over") or not open(): return
	var g := Game.me
	var walks := {HOST: [Vector3(12.8, 0, 9.8), Vector3(5.0, 0, 9.8), Vector3(5.0, 0, 4.4), Vector3(12.8, 0, 4.2)], PIANO: [Vector3(4.6, 0, 3.4), Vector3(4.6, 0, 6.6)], PEN: [Vector3(13.2, 0, 3.4), Vector3(9.0, 0, 3.6)], CUP: [Vector3(14.2, 0, 8.6), Vector3(11.0, 0, 10.6)]}
	for who: String in walks:
		g.guard(who, who, walks[who], {"speed": 0.7, "reach": 3.8})
		p.folk[who].wear(Cast.look(who).merged(BEST[who], true))


static func wants(id: String) -> bool:
	if id == "@" + WANDA: return G.place == "pudding" and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and has("over"))
	return G.place == KEY and Sides.on(SIDE.id) and not has("over") and (id == "@" + HOST and ready_() or LIFE.has(id.trim_prefix("@")) and not life().has(id.trim_prefix("@")))


static func verb(id: String) -> String:
	if id == "sd_gt_out": return "Leave, like a gentleman"
	return Undercover.verb(id) if id.begins_with("sd_gt_") else ""


static func use(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + WANDA and Sides.at(SIDE.id) == Sides.WAITING and g.place.key == "pudding":
		await _begin(s)
		return true
	if not id.begins_with("sd_gt_"): return false
	if id == "sd_gt_out": await Undercover.leave(g, JOB)
	else: return await Undercover.use(s, id)
	return true


static func first(s: Story, id: String) -> bool:
	var g := s.g
	if id == "@" + WANDA and Sides.on(SIDE.id) and has("over") and g.place.key == "pudding":
		await _report(s)
		return true
	if g.place.key != KEY or not id.begins_with("@") or has("over"): return false
	var who := id.trim_prefix("@")
	if LIFE.has(who): await _meet(g, who)
	elif who == HOST:
		if ready_(): await _dinner(s)
		else:
			g.face(g.place.folk[HOST], g.norb)
			g.bark(Fresh.of(["Mr... Pembroke. You came. How... nice. Do say hello to everyone.", "Do mingle, Mr. Pembroke. It's a wonderful room. It's got such high... it's high."]), g.place.folk[HOST])
	return true


static func door(s: Story, lot: String) -> bool:
	if lot != DOOR or Sides.at(SIDE.id) < Sides.ON: return false
	var g := s.g
	if has("over"):
		g.bark("Mr. Pembroke's been called away. He'll be back when they're short a chair.")
		return true
	if not Disguise.has(FIT):
		g.bark("\"BLACK TIE.\" I've got a black coat. I've got a tie, somewhere. It's got ducks on it.")
		return true
	if not open() and not await Undercover.till(g, 18.0, "There's a card in the window. \"DINNER, FROM 6.\""): return true
	var new := not has("met")
	if not await Undercover.enter(g, JOB, "in", 180.0): return true
	if new and G.place == KEY:
		sub()["met"] = 1
		g.lock()
		g.face(g.place.folk[HOST], g.norb)
		await g.talk([[HOST, "I'm so sorry, it's a private... Can I help you?"], ["Norb", "I'm here for the dinner."], [PIANO, "Is that..."], [PEN, "It CAN'T be."], [CUP, "Mr. PEMBROKE!"], [HOST, "..."], ["Norb", "...Yes."]])
		g.loose()
	return true


static func _begin(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[WANDA, "You know anything about banks, sugar?"], ["Norb", "I know what's under them."], [WANDA, "They've got a supper club at First Pudding Savings. Once a month, five little pies. Been doing it fifteen years."], ["Norb", "That's a lot of pie."],
		[WANDA, "Four plates come back clean. One comes back with a whole pie on it. Same one, every month. It says \"Pembroke\" on the box."], ["Norb", "He doesn't like pie?"], [WANDA, "I've tried him on apple. I've tried cherry. I tried one with no crust, hon. I LOST SLEEP."],
		["Norb", "Did you ask him?"], [WANDA, "Nobody's ever seen him. And they won't let me past the door. It's black tie, and I'm the pie."], ["Norb", "..."], ["Norb", "I could be black tie."], [WANDA, "You find out what's wrong with it. And don't be kind."]])
	g.loose()
	Sides.begin(g, SIDE.id)


## He says something, and from then on it's true.
static func _meet(g: Game, who: String) -> void:
	var q: Dictionary = LIFE[who]
	var p: Person = g.place.folk[who]
	g.face(p, g.norb)
	if life().has(who):
		g.bark({PIANO: "You must tell me more about it. Over the pie.", PEN: "Fifteen years. I've got you down fifteen times.", CUP: "Such a shame about the horse, dear. Or is it a dog? No, don't tell me."}[who], p)
		return
	g.lock()
	g.face(g.norb, p)
	await g.say(who, q.q)
	var k := await g.ask(q.a)
	g.hush()
	life()[who] = k
	await g.talk([["Norb", q.a[k] + "."], [who, q.re[k]]])
	Disguise.busy()
	if life().size() == 1: g.ui.toast("That's who he is now", "Mr. Pembroke's life is in The Files. They'll ask about it again.", Color("ffb070"))
	g.loose()
	G.save()


static func _dinner(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[HOST, "Everyone? If you'd like to... find your chairs. All FIVE of us."]])
	await g.ui.fade(1.0, 0.4)
	g.guards.clear()
	Sound.play("bell", -6.0)
	var at := {HOST: Vector3(7.2, 0, 5.85), PIANO: Vector3(8.6, 0, 5.85), PEN: Vector3(10.0, 0, 5.85), CUP: Vector3(10.0, 0, 8.15)}
	for who: String in at:
		var p: Person = g.place.folk[who]
		p.position = at[who]
		p.speed = 0.0
		p.turn(0.0 if at[who].z < 7.0 else PI, true)
		p.pose = "sit"
	g.norb.position = Vector3(8.6, 0, 8.15)
	g.norb.turn(PI, true)
	g.norb.pose = "sit"
	g.cam(Vector3(8.6, 0.8, 7.0), 6.5)
	g.ui.fade(0.0, 0.5)
	await g.talk([[CUP, "To Mr. Pembroke! Who we all know so well."], [PIANO, "He sat right next to me, in 2016."], [PEN, "He did not. He sat next to me."], ["Norb", "(They're ALL lying.)"], ["Norb", "(So am I. It's going very well.)"]])
	for who: String in LIFE:
		var q: Dictionary = LIFE[who]
		while true:
			await g.say(who, q.back)
			var k := await g.ask(q.a)
			g.hush()
			if k == int(life()[who]): break
			sub()["miss"] = int(sub().get("miss", 0)) + 1
			Sound.play("bonk", -10.0)
			await g.talk([["Norb", q.a[k] + "."], [who, "...I could've sworn you said something else."], ["Norb", "I was testing you."]])
		Sound.play("clue", -8.0)
		await g.talk([["Norb", q.a[int(life()[who])] + "."], [who, q.then[int(life()[who])]]])
	await g.talk([[HOST, "Could I see you for a moment, Mr. Pembroke? About the... window."]])
	g.norb.pose = "stand"
	g.place.folk[HOST].pose = "stand"
	g.norb.position = g.place.nearest_free(Vector3(13.6, 0, 9.8))
	g.place.folk[HOST].position = g.place.nearest_free(Vector3(14.8, 0, 9.2))
	g.face(g.norb, g.place.folk[HOST])
	g.face(g.place.folk[HOST], g.norb)
	g.cam(Vector3(14.0, 0.8, 9.4), 5.0)
	await g.talk([[HOST, "Who ARE you?"], ["Norb", "I'm Mr. Pembroke."], [HOST, "You can't be."], ["Norb", "How do you know?"], [HOST, "..."]])
	while true:
		var k := await g.ask(["You ate him", "You made him up", "You ARE him"])
		g.hush()
		if k == 1: break
		await g.talk([["Norb", ["You ate him.", "", "You're him."][k]], [HOST, "I sell houses."]])
	await g.talk([["Norb", "You made him up. The lobby's for five or more. There were only ever four of you."], [HOST, "It was one Friday. I needed a name, and there was a street map on the desk."], [HOST, "Then one of them said she'd MET him. I couldn't very well say she hadn't."],
		["Norb", "And then they ALL had."], [HOST, "They've got such lovely stories about him. I've been terrified for fifteen years that he'd turn up."], ["Norb", "And tonight he did."], [HOST, "And he does lighthouses." if int(life()[PIANO]) == 0 else "And he does buttons." if int(life()[PIANO]) == 1 else "And he's retired. From trains."]])
	var k := await g.ask(["He's been called away. He sends his love", "He'll come when he can"])
	g.hush()
	sub()["told"] = k
	await g.talk([[["Norb", "He's been called away. Suddenly. He sends his love, and he'd like his chair kept."], [HOST, "...Every month?"], ["Norb", "He never knows when he'll be back."]],
		[["Norb", "He'll come when he can. It depends on the horse." if int(life()[CUP]) != 1 else "He'll come when he can. It depends on the dog."], [HOST, "We'd have to set a place."], ["Norb", "You've been setting one."]]][k])
	g.place.folk[HOST].pose = "stand"
	await g.talk([[HOST, "You haven't touched your pie, Mr. Pembroke."], ["Norb", "..."], ["Norb", "Watch me."]])
	Sound.play("munch")
	G.fizz = minf(1.0, G.fizz + 0.4)
	sub()["over"] = 1
	g.loose()
	Sides.found(g, SIDE.id, "There's no Mr. Pembroke. There's a chair, and four people who are very fond of it. And there was nothing wrong with the pie.")
	g.cam_back()
	await Undercover.leave(g, JOB)


static func _report(s: Story) -> void:
	var g := s.g
	g.lock()
	await g.talk([[WANDA, "Well, sugar? What was wrong with it?"], ["Norb", "Nothing. It was cherry. I had the whole thing."], [WANDA, "Then why won't he EAT it?"], ["Norb", "He's a chair, Wanda."], [WANDA, "..."], ["Norb", "They had to be five, to get the room. So they made one up."],
		[WANDA, "Fifteen years. I worried about that man. I thought he had a stomach."], ["Norb", "Will you send four, from now on?"], [WANDA, "..."], [WANDA, "I'll send five, hon. What if he comes?"], [WANDA, "Here. They tip for him, too. It's in a jar. It says \"OTHER\"."]])
	Purse.earn(g, 25, "Mr. Pembroke's tips. He'd want it that way.")
	g.loose()
	Sides.finish(g, SIDE.id)


# ================================================================ a test

static func shots() -> Array: return [[KEY, Vector3(12, 0, 11.4), {}, 19.0], [KEY, Vector3(5.6, 0, 4), {}, 19.0]]


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the guest, " + t)
	var s := g.story
	G.extra.erase("sides")
	G.extra.erase("disguise")
	Sides.put(SdGuard.SIDE.id, Sides.DONE)
	G.chapter = maxi(G.chapter, 6)
	Disguise.give(g, "gu", true)
	g.set_hour(14.0, true)
	await g.go("pudding", "sh_ta_in")
	await g.wait(0.5)
	if not can(g.place): return bad.call("it can't happen")
	Sides.put(SIDE.id, Sides.WAITING)
	await use(s, "@" + WANDA)
	if not Sides.on(SIDE.id): return bad.call("it doesn't begin")
	G.follow = SIDE.id
	if not g.place.things.has("dg_tx"): return bad.call("there's no suit for sale")
	await s.use(DOOR)
	if G.place == KEY: bad.call("he got in as himself")
	Purse.earn(g, 100, "a test")
	s.right = 0
	await s.use("dg_tx")
	if not Disguise.has(FIT): return bad.call("he can't buy it")
	await s.use(DOOR)
	if G.place != KEY: return bad.call("he can't get in")
	for t: String in Undercover.amiss(g, JOB): bad.call(t)
	if g.guards.size() != 4: bad.call("there aren't four of them")
	for id: String in JOB.busy.keys() + JOB.look.keys(): await s.use(id)
	var i := 0
	for who: String in LIFE:
		s.right = i % 3
		if note().hint == "": bad.call("no hint")
		await s.use("@" + who)
		if life().get(who, -1) != i % 3: bad.call("%s doesn't ask" % who)
		i += 1
	if not ready_(): return bad.call("it's never dinner")
	s.right = -1 # he's got a different answer to each, so it's whatever comes, till it's right
	await s.use("@" + HOST)
	if not has("over") or G.place != "pudding": return bad.call("it doesn't end")
	await s.use("@" + WANDA)
	if not over() or g.busy != 0: bad.call("it isn't over")
	Disguise.put_on(g, "")
	G.follow = ""
	print("ROBOT he's been called away")

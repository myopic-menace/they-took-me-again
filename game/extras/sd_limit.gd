class_name SdLimit
extends RefCounted
## Limit One. It's one per customer, and Mom needs two of everything, so she needs a man who isn't related to her. She takes Norb. They're
## strangers all over town, in front of people who've known them both for thirty years. Then there's an old coupon at the back of the book,
## and that one says they've both got to be there. It's the only day out they have, so there's no second one. SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_limit"): leg (0 the hardware store, 1 Bruno's, 2 the bench, 3 the Comet), out (she's with him), name (what he calls her).

const SIDE := {"id": "sd_limit", "n": 4.45, "title": "Limit One", "sticker": "question",
	"lead": "My mother needs a man who isn't related to her. I'm the closest thing she could find.",
	"truth": "\"BOTH MUST BE PRESENT.\" I've read a lot of fine print. That's the first time I've passed."}
const CALLS := ["Casserole", "Nightingale", "Ma'am"]
const BENCH := [35.4, 44.2] # by the pond, with nobody about
const BOOTH := Vector3(21.0, 0, 61.2) # four. It's his
const FROM := 8.0
const TILL := 18.0 # both of the stores have shut by then
const ALBUM := {"sd_limit": {"on": "Limit one per customer, ma'am.", "past": "sd_limit", "by": "Wanda", "sticker": "dish",
	"cap": "Booth four. We'd only just met.", "note": "She ate the cherry."}}
const FACTS := ["A coupon's a letter from a company that says it misses you. Read the back. It says for how long.", "\"Limit one per customer\" means somebody, somewhere, once wanted ALL of it. I'd like to meet him.",
	["@Bruno", "A butcher's the only man in town who's allowed to walk around like that. Nobody asks. That's cover."]]

const BEGIN := [["Mom", "Norbert, I need a man who isn't related to me."], ["Norb", "...What did I DO?"], ["Mom", "It's the coupons, hon. Foil trays at the hardware store, and chicken at Bruno's. It's limit one per customer, and I need two."],
	["Norb", "What for?"], ["Mom", "Bingo. It's forty people, and they've all got seconds in them."], ["Norb", "So go in twice. With a mustache."], ["Mom", "They know me, sweetie."], ["Norb", "They know me, too."], ["Mom", "Not to look at, hon. You don't get out much."]]
const YES := [["Norb", "You need a stranger. A man with no past. He walks in, he buys one chicken, he walks out."], ["Mom", "He'll want a scarf."], ["Norb", "Rule one. We've never met. Rule two. I can't call you \"Mother\". You need a code name."]]
const NAMED := [[["Norb", "Casserole."], ["Mom", "Which casserole?"], ["Norb", "It's CLASSIFIED which casserole."]], [["Norb", "Nightingale."], ["Mom", "Ooh. Do I get to keep it?"], ["Norb", "Until sundown."]], [["Norb", "Ma'am. Just \"ma'am\"."], ["Mom", "I've been trying to get you to say that since you were four."]]]
const GO := [["Norb", "Any questions?"], ["Mom", "Have you been to the bathroom?"], ["Norb", "MOTHER."]]
const AGAIN := [["Mom", "Shall we finish our errands, hon?"], ["Norb", "I don't know you. Yes."]]
const SHUT := [["Mom", "The stores don't open till eight, sweetie. You could sleep. People do."]]
const EVENING := [["Mom", "Not this late, hon. My feet are done. Ask me in the morning."]]
const LATE := [["Mom", "They're shutting, hon, and my feet are done. We'll go on in the morning."], ["Norb", "I'll be at the usual place."], ["Mom", "The basement?"], ["Norb", "...Don't say it OUT LOUD."]]
const ON_THE_WAY := ["Stand up straight, hon. We've never met.", "Do you want my scarf? You don't have to say who gave it to you.", "Don't walk so far ahead, sweetie. I'll lose my stranger.", "Isn't this nice? I don't know who you are, and I'm having a lovely time."]

const HARDWARE := [["Norb", "Good day. I'm a customer. I came in alone."], ["Birdie", "Hello, Norbert. Hello, Barb."], ["Norb", "Who's Barb?"], ["Birdie", "The lady who's fixing your collar, hon."], ["Mom", "I've never seen him before. Hold still."],
	["Norb", "One pack of foil trays. I've got a coupon."], ["Birdie", "So's she. They've been cut out of the same page. They fit."], ["Norb", "It's a very popular page."], ["Birdie", "Well, I can't see a thing without my glasses. One for him. One for her."],
	["Birdie", "And do you want that oil yet, Barb? For your squeaky stair?"], ["Mom", "No, I'm leaving it. That's how I know he's home."], ["Norb", "I've been stepping OVER that stair since high school."], ["Mom", "I know, hon. The next one squeaks, too."]]
const BUTCHER := [["Norb", "One chicken. I don't know this woman."], ["Bruno", "What woman?"], ["Norb", "Exactly."], ["Bruno", "Listen, chief, it's one each. I got to be sure it's two people. Last week a fella came through three times. He'd turned his coat inside out."], ["Norb", "...AMATEUR."],
	["Bruno", "I'll cut. You two just stand there, and don't know each other."], ["Mom", "You've got something in your beard, sir."], ["Norb", "Not NOW, ma'am."]]
const CUT := [[["Bruno", "Every time I look up, she's combing you."], ["Norb", "She's very friendly. I'm thinking of reporting it."], ["Bruno", "I've been married thirty years, and nobody ever combed me. Two people. Two chickens."]],
	[["Bruno", "Two people. Never met. I'd swear to it in court."], ["Norb", "You may HAVE to."]]]
const FUNNY := [["Bruno", "And the usual, ma'am? The one at the back?"], ["Mom", "Is he still there?"], ["Bruno", "Nobody ever wants that one. He came out kind of sideways."], ["Mom", "Then I'll have him, too. Somebody should."], ["Norb", "You ask for the FUNNY one?"], ["Mom", "Every week."],
	["Norb", "What's wrong with the others?"], ["Mom", "Not a thing, hon. They'll be fine."]]
const SAT := [["Mom", "Oof. Hold my coupons a second, hon."], ["Norb", "We've never met."], ["Mom", "People can meet on a bench."], ["Norb", "...So. Stranger. What do you do?"], ["Mom", "I used to be on the switchboard. Before you came along."], ["Norb", "Like a forum?"],
	["Mom", "It was a big board with everybody in town on it. You took a string, and you hooked this one up to that one. All day long."], ["Norb", "With string."], ["Mom", "It was a cord. Mine were red."], ["Norb", "And did you ever listen in?"], ["Mom", "Only to the end, to see if they'd say \"I love you\"."],
	["Norb", "Did they?"], ["Mom", "Mostly they said, \"Call your mother.\""]]
const BACK := [["Norb", "There's one at the back that you've never used. It's gone yellow."], ["Norb", "\"THE GREASY COMET. ONE BANANA SPLIT. MOTHER AND SON. BOTH MUST BE PRESENT.\""], ["Mom", "Oh, that. That's from 1994."], ["Norb", "It hasn't run out. There's no date on it."], ["Mom", "I know. I look."]]
const WHY := [["Norb", "So why haven't you used it?"], ["Mom", "Well, it says both, hon."]]
const CATCH := [["Norb", "What's in it for THEM?"], ["Mom", "A dollar ninety nine, and somebody has to wash the dish."]]
const PRESENT := [["Norb", "...I'm present."], ["Mom", "Are you sure? You've got your cases."], ["Norb", "I've got a sideways CHICKEN, ma'am. I'm not in a hurry."]]

const COMET := [["Wanda", "Sit down, the both of you. Bruno called. He says there's a fella going around town who's got no mother."], ["Norb", "I've got a coupon."], ["Wanda", "\"Mother and son.\" Well, now I've got a problem, sugar. Bruno says you two have never met. He'd swear to it in court."], ["Norb", "That was a cover."],
	["Wanda", "Anybody can walk in here with a lady. I'll need some proof."]]
## What Wanda asks: the question, what he could say, which one's right, how it goes on, and what Mom lets slip if he's got it wrong. He's heard them all today.
const PROOF := [
	["What's she got at home that she won't get fixed?", ["The squeaky STAIR", "The car radio", "The doorbell"], 0, [["Wanda", "Why won't she?"], ["Norb", "So she knows I'm home."]], [["Mom", "(Squeak, squeak.)"]]],
	["What does she ask for at Bruno's?", ["The biggest one", "Whatever's on top", "The one NOBODY wants"], 2, [["Wanda", "What for?"], ["Norb", "Somebody should."]], [["Mom", "(He came out kind of sideways, hon.)"]]],
	["And what did she do, before you?", ["She drove the bus", "She connected PEOPLE", "She taught spelling"], 1, [["Wanda", "How'd she do that?"], ["Norb", "There was a big board. And she used red..."], ["Norb", "..."], ["Norb", "...Huh."]], [["Mom", "(Hello, how may I direct your call?)"]]]]
const WRONG := [["Wanda", "That's what a stranger would say, sugar."]]
const SAID := [["Wanda", "One more. For the record. Who is she?"], ["Norb", "That's my mom."], ["Wanda", "One split, two spoons. Coming right up."]]
const CHERRY := [["Mom", "There's only one cherry. You have it, hon."], ["Norb", "I can't. It's the rules."], ["Norb", "Limit one per customer, ma'am."], ["Mom", "Well, in that case, I've never seen you before in my life."]]
const ATE := [["Norb", "She ATE it. She looked right at me."]]

static var _trail := PackedVector3Array()
static var _quiet := 25.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func leg() -> int: return int(sub().get("leg", 0))
static func out() -> bool: return Sides.on(SIDE.id) and bool(sub().get("out", false))
## Whether she'd set out now. Once the stores are done with, it's only a bench and the Comet.
static func day() -> bool: return G.hour >= FROM and G.hour < (TILL - 2.0 if leg() < 2 else 20.0)
static func can(p: Place) -> bool: return p.key == "pudding" and p.has_meta("shops") and p.get_meta("shops").has("hw") and p.get_meta("shops").has("bu") and p.folk.has("Mom") and p.folk.has("Wanda")


static func note() -> Dictionary:
	if not out(): return {"hint": "Mom wants to finish her errands. She's at home. %s" % ("The stores are open from 8 to 6, and she won't set out after 4." if leg() < 2 else "It's only a bench and the Greasy Comet now. She'll come till 8 at night."), "at": "@Mom"}
	return [{"hint": "Foil trays. Birdie's got them, at Grommet & Daughter, on Maple Street, downtown. We go in separately.", "at": "@Birdie" if _here("Birdie") else "sh_hw_door"},
		{"hint": "Two chickens. That's Bruno, at Prime Suspects, on Gravy Boulevard, downtown. I've never seen her before.", "at": "@Bruno" if _here("Bruno") else "sh_bu_door"},
		{"hint": "She wants to sit down for a minute. There's a bench by the duck pond, over the road from the Comet.", "at": "sd_lim_bench"},
		{"hint": "\"BOTH MUST BE PRESENT.\" The Greasy Comet. Ask Wanda.", "at": "@Wanda"}][mini(leg(), 3)]


static func _here(who: String) -> bool: return Game.me.place != null and Game.me.place.folk.has(who)


static func got() -> Array:
	var l: Array = ["\"LIMIT ONE PER CUSTOMER.\" She needs two of everything, so there have to be two of us, and we can't have met."]
	if sub().has("name"): l.append("Her code name's \"%s\"." % CALLS[int(sub().name)])
	if leg() > 0: l.append("One pack of foil trays each. There's a stair at home that squeaks, and she likes it.")
	if leg() > 1: l.append("One chicken each. And she always gets the one that nobody wants.")
	if leg() > 2: l.append("She was on the switchboard, before me. Everybody in town, on one big board. With red cords.")
	return l


# ================================================================ she comes along

static func people(p: Place) -> void:
	if p.key != "pudding" or Sides.at(SIDE.id) < Sides.ON or p.things.has("sd_lim_bench"): return
	p.put("bench", BENCH[0], BENCH[1], 0, {}, {"id": "sd_lim_bench", "name": "A bench", "look": "It's a good bench. You can meet anybody on it.", "reach": 1.6})


static func verb(id: String) -> String: return "Sit down with her" if id == "sd_lim_bench" and out() and leg() == 2 else ""
static func wants(id: String) -> bool: return id == "@Mom" and Sides.at(SIDE.id) == Sides.WAITING and day()


static func tick(g: Game, dt: float) -> void:
	var p := g.place
	if p == null or p.key != "pudding" or g.norb == null or not p.folk.has("Mom"): return
	var m: Person = p.folk["Mom"]
	if not out():
		if m.has_meta("sd_lim") and g.busy == 0 and (m.position.distance_to(g.norb.position) > 14.0 and not p.seen(m.position) or g.robot): _home(p, m)
		return
	if not m.has_meta("sd_lim"): _come(g, m)
	if g.busy > 0: return
	if G.hour >= TILL and leg() < 2 or G.hour >= 22.0 or G.hour < 5.0:
		await _late(g)
		return
	_follow(p, m, g.norb.position, dt)
	_quiet -= dt
	if _quiet > 0.0 or m.position.distance_to(g.norb.position) > 6.0 or Bike.on: return
	_quiet = 32.0
	var n := int(sub().get("said", 0))
	if n >= ON_THE_WAY.size(): return
	sub()["said"] = n + 1
	g.bark(ON_THE_WAY[n], m)


static func _come(g: Game, m: Person) -> void:
	if not m.has_meta("home"): m.set_meta("home", [m.position, m.rotation.y, m.pose])
	for k: String in ["out", "stroll"]: if m.has_meta(k): m.remove_meta(k)
	m.set_meta("stays", true)
	m.set_meta("sd_lim", true)
	m.pose = "stand"
	_dressed(m, true)
	if m.position.distance_to(g.norb.position) > 6.0: m.position = g.place.nearest_free(g.norb.position + Vector3(-1.4, 0, 1.0))
	_trail = PackedVector3Array([m.position, g.norb.position])


static func _home(p: Place, m: Person) -> void:
	var h: Array = m.get_meta("home")
	m.position = h[0]
	m.turn(h[1], true)
	m.pose = h[2]
	m.speed = 0.0
	_dressed(m, false)
	for k: String in ["stays", "sd_lim"]: m.remove_meta(k)
	if p.things.has("@Mom"): p.things["@Mom"]["at"] = m.position


## Her good coat, and her purse. The curlers stay in. It's only downtown.
static func _dressed(m: Person, out_: bool) -> void:
	var l: Dictionary = Cast.LOOKS["Mom"].duplicate()
	if out_:
		l.erase("apron")
		l.merge({"coat": "4e6a86", "holds": "purse"})
	m.wear(l)


## Where he's been, a few steps behind. If he takes the bus, or the bicycle, she's there when he gets off. She never says how.
static func _follow(p: Place, m: Person, me: Vector3, dt: float) -> void:
	if _trail.is_empty() or _trail[-1].distance_to(me) > 12.0: _trail = PackedVector3Array([me])
	elif _trail[-1].distance_to(me) > 0.25: _trail.append(me)
	if _trail.size() > 100: _trail = _trail.slice(30)
	m.speed = 0.0
	if m.position.distance_to(me) > 18.0 and not p.seen(m.position): m.position = p.nearest_free(me + Vector3(-1.4, 0, 1.0))
	elif _trail.size() > 6:
		var d := (_trail[_trail.size() - 7] - m.position) * Vector3(1, 0, 1)
		if d.length() > 0.15:
			var v := clampf(d.length() * 2.0, 1.0, 6.0)
			m.position += d.normalized() * minf(d.length(), v * dt)
			m.speed = v
			m.turn(atan2(d.x, d.z))
	p.things["@Mom"]["at"] = m.position


static func _late(g: Game) -> void:
	sub()["out"] = false
	g.lock()
	await g.story._case_talk(LATE)
	g.loose()


# ================================================================ the day

static func use(s: Story, id: String) -> bool:
	if id != "@Mom" or Sides.at(SIDE.id) != Sides.WAITING or not day() or not can(s.g.place) or s.case_at("@Mom") != "": return false
	var g := s.g
	g.lock()
	await g.talk(BEGIN)
	var i := await g.ask(["I've TRAINED for this", "Not today, Mother"])
	g.hush()
	if i == 1:
		await g.talk([["Mom", "All right, hon. I'll keep my coat by the door."]])
		g.loose()
		return true
	await g.talk(YES)
	i = await g.ask(["\"Casserole\"", "\"Nightingale\"", "\"Ma'am\""])
	g.hush()
	await g.talk(NAMED[i] + GO)
	g.loose()
	Sides.begin(g, SIDE.id)
	sub()["name"] = i
	sub()["out"] = true
	_quiet = 25.0
	people(g.place)
	return true


static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id) or id.begins_with("@") and s.case_at(id) != "" and G.follow != SIDE.id: return false
	if id == "@Mom":
		if out(): await s.g.talk([["Mom", ["We're looking for foil trays, sir.", "I hear there's a very good butcher, sir.", "My feet would like a word, hon.", "I've got my appetite on, sweetie."][mini(leg(), 3)]]])
		elif not day(): await s.g.talk(SHUT if G.hour < FROM and leg() < 2 else EVENING)
		else:
			await s.g.talk(AGAIN)
			sub()["out"] = true
		return true
	if not out(): return false
	match [leg(), id]:
		[0, "@Birdie"]: await _hardware(s)
		[1, "@Bruno"]: await _butcher(s)
		[2, "sd_lim_bench"]: await _bench(s)
		[3, "@Wanda"]: await _comet(s)
		_: return false
	return true


static func _with_her(s: Story, l: Array) -> void: await s._case_talk([[null, "go:Mom:Norb"]] + named(l))


## The code name he gave her, wherever he calls her "ma'am".
static func named(l: Array) -> Array:
	var i := int(sub().get("name", 2))
	return l if i == 2 else l.map(func(q: Array) -> Array: return [q[0], (q[1] as String).replace("ma'am", CALLS[i])] if q[0] == "Norb" else q)


static func _on(g: Game, words: String) -> void:
	sub()["leg"] = leg() + 1
	_trail.clear()
	g.loose()
	Sides.found(g, SIDE.id, words)


static func _hardware(s: Story) -> void:
	s.g.lock()
	await _with_her(s, HARDWARE)
	_on(s.g, "Foil trays: two packs. Nobody suspects a thing.")


static func _butcher(s: Story) -> void:
	var g := s.g
	g.lock()
	await _with_her(s, BUTCHER)
	var k: float = await g.play(Strangers.new())
	await s._case_talk(CUT[1 if k > 0.75 else 0] + FUNNY)
	_on(g, "Three chickens. One of them's sideways.")


static func _seat(who: Person, at: Vector3, turn: float) -> void:
	who.position = at
	who.speed = 0.0
	who.turn(turn, true)
	who.pose = "sit"


static func _bench(s: Story) -> void:
	var g := s.g
	var m: Person = g.place.folk["Mom"]
	var was := g.norb.position
	var at := Vector3(BENCH[0], 0, BENCH[1] + 0.12)
	g.lock()
	await g.ui.fade(1.0, 0.3)
	_seat(g.norb, at + Vector3(-0.42, 0, 0), 0.25)
	_seat(m, at + Vector3(0.42, 0, 0), -0.25)
	Sound.play("creak")
	g.cam(at + Vector3(0, 0.3, 0.3), 6.0)
	g.ui.fade(0.0, 0.4)
	await g.wait(0.6)
	await g.talk(SAT)
	Sound.play("paper")
	await g.talk(BACK)
	var i := await g.ask(["Why haven't you USED it?", "What's in it for THEM?"])
	g.hush()
	await g.talk((WHY if i == 0 else CATCH + WHY) + named(PRESENT))
	await g.ui.fade(1.0, 0.3)
	_up(g, was)
	g.cam_back()
	g.ui.fade(0.0, 0.4)
	_on(g, "One banana split. \"BOTH MUST BE PRESENT.\"")


static func _up(g: Game, at: Vector3) -> void:
	var m: Person = g.place.folk["Mom"]
	g.norb.pose = "stand"
	m.pose = "stand"
	g.norb.position = g.place.nearest_free(at)
	m.position = Blocking.beside(g.place, g.norb.position, m.position)
	g.face(g.norb, m)
	g.face(m, g.norb)


static func _comet(s: Story) -> void:
	var g := s.g
	var p := g.place
	var m: Person = p.folk["Mom"]
	var w: Person = p.folk["Wanda"]
	if Astir.strolling(p, "Wanda"): await Blocking.at_home(s, {"at": "@Wanda"})
	var was := g.norb.position
	var home := [w.position, w.rotation.y, w.pose]
	g.lock()
	await g.ui.fade(1.0, 0.4)
	_seat(g.norb, BOOTH + Vector3(-0.32, 0, -0.76), 0.2) # on the same side of it, so they can both see the door
	_seat(m, BOOTH + Vector3(0.32, 0, -0.76), -0.2)
	FirstGames.stay(w, BOOTH + Vector3(-1.2, 0, 0.25), 110.0, "stand", home)
	g.cam(BOOTH + Vector3(0, 0.4, -0.2), 6.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.6)
	await g.talk(COMET)
	for q: Array in PROOF:
		for go in 9:
			await g.talk([["Wanda", q[0]]])
			s.right = q[2]
			var i := await g.ask(q[1])
			s.right = -1
			g.hush()
			if i == q[2]: break
			await g.talk(WRONG + q[4])
		await g.talk(q[3])
	await g.talk(SAID)
	await g.ui.fade(1.0, 0.5)
	p.put("sd_lim_split", BOOTH.x, BOOTH.z, 0, {}, {"id": "sd_lim_split", "free": true, "name": ""})
	Sound.play("clunk")
	await g.wait(0.6)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.5)
	await g.talk(named(CHERRY))
	Sound.play("munch")
	await g.wait(0.9)
	await g.talk(ATE)
	await g.ui.fade(1.0, 0.6)
	p.remove("sd_lim_split")
	_up(g, was)
	w.position = home[0]
	w.turn(home[1], true)
	w.pose = home[2]
	w.remove_meta("stays")
	if p.things.has("@Wanda"): p.things["@Wanda"]["at"] = w.position
	g.cam_back()
	g.ui.fade(0.0, 0.6)
	sub()["out"] = false
	G.flags["sd_limit"] = true
	g.loose()
	Purse.earn(g, 10, "We saved twenty dollars. She says half of it's mine.")
	Sides.finish(g, SIDE.id)


static func prop(kind: String, m: Kit.Mesher, _o: Dictionary) -> bool:
	if kind != "sd_lim_split": return false
	var y := 0.8
	m.size = Vector3.ZERO
	m.ball(Vector3(0, y + 0.03, 0), Vector3(0.24, 0.05, 0.11), Color("d8e8f0"))
	m.bar(Vector3(-0.2, y + 0.09, 0.05), Vector3(0.2, y + 0.09, 0.05), 0.035, Color("f4dc7a")).bar(Vector3(-0.2, y + 0.09, -0.05), Vector3(0.2, y + 0.09, -0.05), 0.035, Color("f4dc7a"))
	for i in 3: m.ball(Vector3(-0.12 + i * 0.12, y + 0.13, 0), Vector3(0.07, 0.07, 0.07), [Color("f0a0b0"), Color("fbf2dc"), Color("7a4a30")][i])
	m.ball(Vector3(0, y + 0.21, 0), Vector3(0.05, 0.04, 0.05), Color("ffffff")).ball(Vector3(0, y + 0.26, 0), Vector3(0.028, 0.028, 0.028), Color("d8202a"))
	for x: float in [-1.0, 1.0]: m.bar(Vector3(0.16 * x, y + 0.08, 0.02), Vector3(0.36 * x, y + 0.2, 0.06), 0.01, Color("c8ccd4"))
	return true


# ================================================================ two strangers

class Strangers extends Mini:
	## Five things about him that she can't leave alone. Let her, while Bruno's cutting. When he looks up, they've never met.
	const FIX := ["YOUR COLLAR'S UP", "THERE'S LINT ON YOU", "CRUMBS, HON", "TUCK THIS IN", "HOLD STILL. THE COMB."]
	const LONG := [1.7, 1.9, 2.1, 2.3, 2.8] # seconds that each of them takes her
	const SAYS := ["You two know each other?", "She lost something in there?", "That's an awful close stranger.", "Huh.", "Take your time, chief."]
	var n := 0 # which one she's on
	var k := 0.0 # how far she's got with it
	var near := 0.0 # how close together they are
	var up := false # he's looking
	var hm := false # and he's about to
	var left := 2.4 # till he does something else
	var caught := 0
	var said := ""
	var chop := 0.0
	var beat := 0.0
	var ease := 1.0

	func matters() -> int: return 1
	func helped() -> void: ease = 1.5
	func begin() -> void:
		if Settings.easy: ease = 1.35

	func hold() -> bool: return Input.is_action_pressed("g_use") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)

	func step(dt: float) -> void: go(dt, hold())

	func go(dt: float, held: bool) -> void:
		if ended: return
		near = move_toward(near, 1.0 if held else 0.0, dt * 5.0)
		if not (up and held and near > 0.6): left -= dt # he goes on looking for as long as she's got hold of him
		if left <= 0.0:
			if up: # back to his chicken
				up = false
				said = ""
				left = randf_range(2.0, 3.8) * Settings.by(1.15, 0.9)
			elif not hm: # the knife stops
				hm = true
				left = 0.62 * ease
				Sound.play("clunk", -10.0)
			else:
				hm = false
				up = true
				left = randf_range(1.1, 1.7)
		if not up and not hm:
			beat -= dt
			chop = maxf(0.0, chop - dt * 6.0)
			if beat <= 0.0:
				beat = 0.42
				chop = 1.0
				Sound.play("thud", -16.0, 1.5)
		if near > 0.6 and held:
			if up:
				if said == "":
					said = SAYS[caught % SAYS.size()]
					caught += 1
					k *= 0.5
					left = maxf(left, 1.3)
					Sound.play("bonk", -8.0)
			else: k += dt / LONG[n]
		if k >= 1.0:
			k = 0.0
			n += 1
			Sound.play("good", -10.0)
			if n >= FIX.size(): end(maxf(0.3, 1.0 - caught * 0.13), 1.0 if is_inside_tree() else 0.0)

	func auto() -> void:
		if t > 3.0: end(1.0)

	var shop: Scenery

	## What's on his wall: where everything is on a chicken.
	func _chart(c: Vector2) -> void:
		var ink := Color("a8493a")
		for x: float in [-6.0, 8.0]: draw_rect(Rect2(c + Vector2(x, 14), Vector2(3, 14)), ink)
		draw_circle(c, 19, ink)
		draw_circle(c, 16, Color("f0c8a0"))
		draw_circle(c + Vector2(24, -15), 10, ink)
		draw_circle(c + Vector2(24, -15), 7, Color("f0c8a0"))
		draw_colored_polygon(PackedVector2Array([c + Vector2(33, -18), c + Vector2(44, -14), c + Vector2(33, -11)]), Color("e0a030"))
		draw_colored_polygon(PackedVector2Array([c + Vector2(-16, -8), c + Vector2(-34, -20), c + Vector2(-30, 2)]), ink)
		for l: Array in [[Vector2(-5, -15), Vector2(-5, 15)], [Vector2(-5, 0), Vector2(16, 0)]]: draw_dashed_line(c + l[0], c + l[1], ink, 2.0, 4.0)

	func _draw() -> void:
		frame("TWO STRANGERS", "Hold %s to let her fix you. Let go before Bruno looks up." % Controls.key("use"))
		var a := area.position + Vector2(24, 62)
		if shop == null:
			shop = Scenery.new(self, Vector2(832, 416), 250)
			shop.wall(Color("e8dcd0"), 0, Color("a84038")).ground(Color("b8b0a8"), 5)
			shop.panel(Rect2(318, 40, 168, 96), Color("7a4a34"), 0, 0.05).panel(Rect2(326, 48, 152, 80), Color("f4ead8"), 0, 0.07)
		shop.show(self, a)
		_chart(a + Vector2(402, 80))
		var box := Rect2(a, Vector2(832, 416))
		# Bruno, with his counter in front of him
		var b := a + Vector2(190, 178 + (10.0 if not up and not hm else 0.0))
		Dolls.bust(self, "Bruno", b, 58.0, {"lids": 1.0 if up else 0.5 if hm else 0.12, "nod": 0.0 if up else 0.12 if hm else 0.34, "face": 0.45 if up else 0.0, "talk": said != "", "clip": box})
		draw_rect(Rect2(a + Vector2(24, 300), Vector2(350, 116)), Color("8a2e2a"))
		draw_rect(Rect2(a + Vector2(16, 286), Vector2(366, 22)), Color("d8b48a"))
		draw_circle(a + Vector2(196, 280), 20, Color("f0c8b0"))
		draw_circle(a + Vector2(222, 284), 13, Color("e8b8a0"))
		var kn := a + Vector2(250, 262 - (1.0 - chop) * 26.0 if not up else 270.0)
		draw_rect(Rect2(kn, Vector2(64, 20)), Color("d0d6dc"))
		draw_rect(Rect2(kn + Vector2(64, 3), Vector2(34, 11)), Color("4a3020"))
		# and the two of them
		var gap := lerpf(118.0, 60.0, near)
		var mid := a + Vector2(608, 214)
		var hand := mid + Vector2(-gap + 34.0, 62.0 + sin(t * 14.0) * 5.0) if near > 0.6 and not up else mid + Vector2(gap - 34.0, 168)
		Dolls.bust(self, "Norb", mid + Vector2(-gap, 0), 56.0, {"face": 0.15 if near > 0.5 else -0.5, "lids": 0.5 if near > 0.6 else 1.0, "clip": box})
		Dolls.bust(self, "Mom", mid + Vector2(gap, 22), 50.0, {"face": -0.6 if near > 0.5 else 0.5, "left": hand, "clip": box}) # she's in front, so there's a hand to see
		if n < FIX.size():
			middle(mid + Vector2(0, -132), "\"%s\"" % FIX[n], 24, Color("5a2030"), Kit.bold)
			bar(mid + Vector2(-110, -118), 220, k, UI.GREEN)
		if hm: shout(b + Vector2(0, -88), "...HM?", 30, Color("d8202a"), Kit.bold)
		elif up: middle(b + Vector2(0, -88), "\"%s\"" % said if said != "" else "(HE'S LOOKING)", 21, Color("d8202a") if said != "" else Color("5a2030"), Kit.bold)
		if up and near > 0.6 and said != "": middle(mid + Vector2(0, 176), "(LET GO!)", 26, Color("d8202a"), Kit.bold)
		dots(a + Vector2(112, 366), FIX.size(), func(i: int) -> Color: return UI.GREEN if i < n else Color(0, 0, 0, 0.35), 40.0, 10.0)


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(w: String) -> void: push_error("ROBOT FAILED: limit one, " + w)
	var s := g.story
	G.extra.erase("sides")
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	var p := g.place
	if not can(p):
		if Streets.STAGE >= 3: bad.call("somebody's missing")
		return
	var m: Person = p.folk["Mom"]
	Sides.nip(g, m.position + Vector3(0, 0, 1.2))
	var cases := G.cases.duplicate()
	for c: Dictionary in Cases.LIST: G.cases[c.id] = -1 # one that wants a word with her goes first
	Sides.put(SIDE.id, Sides.WAITING)
	if not wants("@Mom"): bad.call("she doesn't ask")
	for i in 20: # he may say not today
		if not out(): await s.use("@Mom")
	if not out() or not note().hint.contains("Foil"): bad.call("it doesn't begin")
	G.follow = SIDE.id
	if not p.things.has("sd_lim_bench"): return bad.call("there's no bench")
	if p.path(p.spots.porch, p.nearest_free(p.things.sd_lim_bench.at + Vector3(0, 0, 1.0))).is_empty(): bad.call("he can't get to the bench")
	tick(g, 0.0)
	var way := p.path(g.norb.position, p.spots.sh_hw_in)
	for q: Vector3 in way: # she keeps up, all the way there
		while g.norb.position.distance_to(q) > 0.1:
			g.norb.position += (q - g.norb.position).limit_length(0.2)
			_follow(p, m, g.norb.position, 0.05)
		if m.position.distance_to(g.norb.position) > 9.0: bad.call("she's lost him, %d meters behind" % m.position.distance_to(g.norb.position))
	for q: Array in [["@Birdie", "sh_hw_in"], ["@Bruno", "sh_bu_in"], ["sd_lim_bench", ""], ["@Wanda", "wanda"]]:
		var was := leg()
		Sides.nip(g, p.spots[q[1]] if q[1] != "" else p.things[q[0]].at + Vector3(1.6, 0, 0))
		for i in 30: await g.get_tree().process_frame
		if note().at != q[0]: bad.call("it points at %s, not %s" % [note().at, q[0]])
		if q[0] == "@Bruno": # the stores shut on them, and they go on the next day
			await _late(g)
			if out() or note().at != "@Mom": bad.call("she isn't at home")
			await s.use("@Mom")
			if not out(): bad.call("she won't come out again")
		await s.use(q[0])
		if q[0] != "@Wanda" and leg() != was + 1: bad.call("nothing comes of %s" % q[0])
	if Sides.at(SIDE.id) != Sides.DONE or not G.did("sd_limit"): bad.call("it isn't over")
	if g.busy != 0: bad.call("he's stuck")
	if g.norb.pose != "stand" or m.pose == "sit": bad.call("they're still in the booth")
	tick(g, 0.1)
	if m.has_meta("sd_lim"): bad.call("she never went home")
	for how in 3: # somebody ordinary, somebody who never lets go, and nobody at all
		var b := Strangers.new()
		b.begin()
		var steps := 0
		var slow := 0.0
		while not b.ended and steps < 3000:
			slow = slow + 0.02 if b.hm or b.up else 0.0
			b.go(0.02, how == 1 or how == 0 and slow < 0.35)
			steps += 1
		if how == 0 and (not b.ended or b.caught > 1): bad.call("it's too hard: %d" % b.caught)
		if how == 1 and b.ended: bad.call("he can just hold it down")
		if how == 2 and b.n > 0: bad.call("it plays itself")
		b.free()
	G.cases = cases
	print("ROBOT they've never met")
	G.extra.erase("sides")
	G.flags.erase("sd_limit")

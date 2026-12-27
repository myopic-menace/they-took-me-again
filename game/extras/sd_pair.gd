class_name SdPair
extends RefCounted
## Tied At The Ankle. A three legged race at the high school field, pairs only, and Mom's entered him in it with a blank where the other one goes. He picks who:
## Regular Steve, Mrs. Hendershot or Brad. They walk there with him, they all run differently, and each of them notices something different about the pair
## that always wins. SPOILERS: docs/spoilers/rival-SPOILERS.md
##
## Sides.sub("sd_pair"): who (who he's tied to), raced (they've come second), k (what they've said since).

const SIDE := {"id": "sd_pair", "n": 3.4, "title": "Tied At The Ankle", "sticker": "shoe",
	"lead": "The same two people always win the Ankle Derby. They've got bags on their heads, and they're always in step. Nobody's in step. It's pairs only, so I need somebody to be tied to.",
	"truth": "It was the Jogging Man, and a coat on a broom. Nobody else could keep up. So I made him go at MY speed. We came last."}
const JOG := "Jogging Man, in a bag"
const COAT := "Somebody else, in a bag"
const DEL := "Delmar Fitch"
const CHAMP := {"skin": "d89a78", "hair": "5a3a24", "hair_style": "short", "top": "e85a3a", "legs": "2a3444", "shorts": true, "sleeves": false, "socks": "f0f0f0", "shoes": "f0f0f0", "hat": "pr_bag", "tall": 1.04}
const LOOKS := {JOG: CHAMP, COAT: {"skin": "c8a878", "hair": "c8a878", "hair_style": "short", "coat": "6a5a48", "top": "c8b48a", "legs": "4a3a2a", "shoes": "3a3028", "hat": "pr_bag", "tall": 1.0}}
const FACTS := ["Four legs between two people, and you tie up two, and they call it three. Somebody's keeping the change.", "Everybody's got a long leg and a short leg. That's why people who are lost go in circles. I go in circles on purpose."]
const ENOUGH := 6 # cases closed
const SIGN := Vector3(99.4, 0, 36.2) # by the town square

const PALS := {
	"Regular Steve": {"ask": [["Norb", "I need somebody to be tied to."], ["Regular Steve", "I HAVE TWO LEGS. I CAN SPARE ONE."], ["Norb", "We've got to keep in step."], ["Regular Steve", "I ONLY HAVE ONE STEP. IT IS VERY GOOD."]],
		"barks": ["(He's counting. Out loud. He's got to four, and he's started again.)", "(He's waved at three mailboxes.)"],
		"calls": ["LEG.", "LEG.", "OTHER LEG.", "LEG."], "beat": [0.85], "how": "He goes like a clock. It's always the same.",
		"saw": [["Regular Steve", "WE ARE SECOND. THERE WERE TWO PAIRS."], ["Norb", "They never even breathed hard."], ["Regular Steve", "THE ONE ON THE RIGHT DID NOT BREATHE AT ALL. I ALWAYS CHECK. MOST PEOPLE DO IT CONSTANTLY."]], "found": "Steve says the one on the right never breathed. He always checks.",
		"offers": [["Regular Steve", "NORBERT HAS A PULSE. I HAVE CHECKED."]], "coat": [["Regular Steve", "I WILL RUN WITH THE COAT. WE HAVE A LOT IN COMMON."]],
		"won": [["Regular Steve", "GLENN AND I HAVE WON. HE WOULD LIKE TO SAY A FEW WORDS."], ["Norb", "..."], ["Regular Steve", "HE IS SHY."]]},
	"Mrs. Hendershot": {"ask": [["Norb", "It's a race, Mrs. Hendershot. I need somebody to be tied to."], ["Mrs. Hendershot", "I was the second fastest walker in the county, dear. In 1971."], ["Norb", "Who was the fastest?"], ["Mrs. Hendershot", "I've got her address."]],
		"barks": ["(She's doing stretches. While she's walking. While she's writing.)", "(She's told me I lean. I don't lean.)"],
		"calls": ["And step.", "And step.", "And step, dear.", "...I'm just writing that down."], "beat": [1.0, 0.7, 0.7, 1.7], "how": "Three steps, and then she stops to write something down.",
		"saw": [["Mrs. Hendershot", "The one on the right, dear. He passed me twice, and he never swung his arms."], ["Norb", "Maybe he's got a cold."], ["Mrs. Hendershot", "He's got a PRICE TAG. Four dollars. It's under the elbow."]], "found": "Mrs. Hendershot says the one on the right's got a PRICE TAG on. Four dollars.",
		"offers": [["Mrs. Hendershot", "Norbert's free, dear. He's free all week."]], "coat": [["Mrs. Hendershot", "I'll take the coat. He looks like a good listener."]],
		"won": [["Mrs. Hendershot", "We came first, dear. He let me do the talking."], ["Norb", "He's a coat."], ["Mrs. Hendershot", "I've had worse."]]},
	"Brad": {"ask": [["Norb", "I need somebody to be tied to. It's a race."], ["Brad", "Bro. I've been training for this my whole life."], ["Norb", "For a three legged race?"], ["Brad", "I skip leg day, bro. I've only GOT the one."]],
		"barks": ["(He's high fiving street signs. He's missed two.)", "(He says we need a name. He says it's \"Brad\".)"],
		"calls": ["GO!", "GO GO!", "GO, BRO!", "GOGOGO!"], "beat": [1.1, 0.95, 0.82, 0.7, 0.62, 0.56], "how": "He starts slow, and he gets FASTER, and then he's got to have a breather.",
		"saw": [["Brad", "Bro. I went to high five that guy, and his hand came off."], ["Norb", "WHAT?"], ["Brad", "It's a glove, bro. There's nothing IN it. And he didn't even get mad. What a sport."]], "found": "Brad high fived the one on the right, and his hand came off. There's nothing IN the glove.",
		"offers": [["Brad", "Take my guy! He's a MACHINE!"]], "coat": [["Brad", "Me and the coat, bro! DREAM TEAM!"]],
		"won": [["Brad", "WE WON, BRO! Me and GLENN!"], ["Norb", "He's a COAT, Brad."], ["Brad", "He's a CHAMPION, bro."]]}}


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func pal() -> String: return sub().get("who", "")
static func raced() -> bool: return bool(sub().get("raced", false))
static func over() -> bool: return Sides.at(SIDE.id) == Sides.DONE
static func on_field(p: Place, x: float, z: float) -> Vector3: return (p.spots.cv_field as Vector3) + Vector3(x, 0, z)


static func can(p: Place) -> bool:
	if p.key != "pudding" or Cases.closed() < ENOUGH and Sides.at(SIDE.id) == Sides.NONE: return false
	return p.spots.has("cv_field")


static func note() -> Dictionary:
	if raced(): return {"hint": "They went off along the bleachers, to the scoreboard end. And I don't think there's TWO of them.", "at": "@" + JOG}
	if pal() != "": return {"hint": "The Ankle Derby's at the high school field, on the far side of the school. %s is coming with me." % pal(), "at": "sd_pr_line"}
	var l := PALS.keys().filter(func(k: String) -> bool: return Game.me.place.key == "pudding" and Game.me.place.folk.has(k))
	return {"hint": "It's pairs only. I need somebody to be tied to: Regular Steve, Mrs. Hendershot or Brad. They're all on Maple Street, most days. I only need one.", "at": "@" + (l[0] if not l.is_empty() else "Mrs. Hendershot")}


static func got() -> Array:
	var l: Array = ["\"N. PLUNKETT AND ______.\" It's Mom's handwriting. \"You need the air, hon.\" She's paid the dollar and everything."]
	if pal() != "": l.append("%s said yes. I didn't have a plan for that." % pal())
	if raced(): l.append(PALS[pal()].found)
	if over(): l.append("Everybody he asked could only keep up as far as the mailbox. The coat never once asked him to stop. Glenn. He's called Glenn.")
	return l


# ================================================================ who's where

static func people(p: Place) -> void:
	if p.key != "pudding" or G.hero != "Norb" or Sides.at(SIDE.id) == Sides.NONE or not can(p): return
	p.remove("sd_pr_sign")
	p.put("sd_pr_sign", SIGN.x, SIGN.z, 0, {"n": 1 if over() else 0}, {"id": "sd_pr_sign", "name": "A sign-up sheet", "reach": 1.4})
	if over() or not Sides.on(SIDE.id): return
	var a := on_field(p, -19.0, 4.0)
	if not p.things.has("sd_pr_line"): p.put("sd_pr_line", a.x, a.z, 0, {}, {"id": "sd_pr_line", "name": "The starting line", "reach": 2.0})
	if raced(): _behind(p)


static func _behind(p: Place) -> void:
	if p.folk.has(JOG): return
	var a := p.nearest_free(on_field(p, 15.0, -8.4))
	p.person("Jogging Man", a.x, a.z, 20, "stand", JOG)
	p.things["@" + JOG].name = "Somebody in a bag"
	p.folk[JOG].act = "wave"
	p.put("sd_pr_coat", a.x + 1.4, a.z - 0.4, 0, {}, {"id": "sd_pr_coat", "name": "Somebody else", "reach": 1.0, "look": "(He's leaning on nothing. He's very relaxed.)"})


static var _t := 0.0
static var _said := 0

static func tick(g: Game, dt: float) -> void:
	if Sides.at(SIDE.id) < Sides.ON or pal() == "" or g.place == null or g.norb == null or g.place.key != "pudding" or G.hero != "Norb" or G.special != "": return
	Pals.with(g, pal(), Sides.on(SIDE.id), dt)
	if over() or raced() or g.tied(): return
	_t += dt
	if _t > 18.0 and _said < 2:
		_t = 0.0
		g.bark(PALS[pal()].barks[_said])
		_said += 1


static func verb(id: String) -> String: return {"sd_pr_sign": "Read the sheet", "sd_pr_line": "Line up"}.get(id, "")


static func wants(id: String) -> bool:
	if id == "sd_pr_sign": return Sides.at(SIDE.id) == Sides.WAITING
	if not Sides.on(SIDE.id): return false
	if raced(): return id == "@" + JOG
	return id == "sd_pr_line" if pal() != "" else id.trim_prefix("@") in PALS and id.begins_with("@")


static func use(s: Story, id: String) -> bool:
	var g := s.g
	match id:
		"sd_pr_sign":
			if Sides.at(SIDE.id) == Sides.WAITING: await _sign(g)
			elif over(): g.bark("\"LAST PLACE: N. PLUNKETT AND THE JOGGING MAN.\" They had to add a second sheet.")
			else: g.bark("\"UNDEFEATED: NAMES WITHHELD.\" That isn't a name. That's a confession.")
		"sd_pr_line":
			if pal() == "": g.bark("\"PAIRS ONLY.\" I've counted myself twice. It's still one.")
			elif raced(): g.bark("There's a lot of footprints. There's a pair that's only got ONE FOOT in it.")
			else: await _race(g)
		"@" + JOG: await _caught(g)
		_: return false
	return true


static func first(s: Story, id: String) -> bool:
	if not Sides.on(SIDE.id): return false
	var who := id.trim_prefix("@")
	if who not in PALS or not id.begins_with("@"): return false
	var g := s.g
	if pal() != "":
		if who != pal(): return false
		var k := int(sub().get("k", 0))
		sub()["k"] = k + 1
		await g.talk({"Regular Steve": [["Norb", "Do you know the way?"], ["Regular Steve", "I AM FOLLOWING YOUR HAT."]], "Mrs. Hendershot": [["Norb", "Is this too fast?"], ["Mrs. Hendershot", "Is this FAST, dear?"]], "Brad": [["Brad", "What's our name, bro?"], ["Norb", "We don't need a name."], ["Brad", "WE DON'T NEED A NAME! That's SICK!"]]}[who])
		return true
	if sub().get("not", "") == who: # he's said not this one, so next time it's about something else
		sub().erase("not")
		return false
	g.lock()
	await g.talk(PALS[who].ask + ([["Norb", "You've been practicing. At five in the morning. With my mother."], [who, "That's practice, dear. I'd like to see what it's like to finish."]] if who == "Mrs. Hendershot" and RightTime.closed("threefeet") else []))
	var i := await g.ask(["Take %s to the race" % who, "Ask somebody else"])
	g.hush()
	if i == 0:
		sub()["who"] = who
		sub().erase("not")
		_said = 0
		_t = 0.0
		await g.talk([["Norb", "It's at the high school field. We're walking. I'm saving my legs."]])
	else: sub()["not"] = who
	g.loose()
	if i == 0: Sides.found(g, SIDE.id, "%s is coming. So that's three legs." % who)
	return true


# ================================================================ the scenes

static func _sign(g: Game) -> void:
	g.lock()
	await g.talk([["Norb", "\"THE ANKLE DERBY. HIGH SCHOOL FIELD. PAIRS ONLY.\""], ["Norb", "\"N. PLUNKETT AND ______.\""], ["Norb", "..."], ["Norb", "That's me. Somebody's put me DOWN for this."],
		["Norb", "That's Mom's handwriting. \"You need the air, hon.\""], ["Norb", "\"UNDEFEATED CHAMPIONS: NAMES WITHHELD.\" There's a photo. They've got BAGS on their heads."], ["Norb", "And they're in step. They're EXACTLY in step. I'm not even in step with myself."], ["Norb", "All right. I'm going in. I need somebody to be tied to."]])
	g.loose()
	Sides.begin(g, SIDE.id)
	people(g.place)


static func _delmar(p: Place, at: Vector3) -> Person:
	if p.folk.has(DEL): return Pals.call_(p, DEL, at)
	var a := p.nearest_free(at)
	return p.person(DEL, a.x, a.z, 90)


static func _race(g: Game) -> void:
	var p := g.place
	if not p.folk.has(pal()): return g.bark("I've lost the other half of me. I'll go around once, and come back.")
	g.lock()
	var a := on_field(p, -17.0, 0.0)
	await g.ui.fade(1.0, 0.4)
	var w: Person = p.folk[pal()]
	g.norb.position = p.nearest_free(a)
	w.position = p.nearest_free(a + Vector3(0, 0, 0.75))
	var j := p.person(JOG, a.x, a.z - 3.4, 90, "stand", JOG)
	var c := p.person(COAT, a.x, a.z - 2.75, 90, "stand", COAT)
	var d := _delmar(p, a + Vector3(2.4, 0, 1.6))
	for q: Person in [g.norb, w, j, c]: q.turn(PI / 2.0, true)
	g.face(d, g.norb)
	g.cam(a + Vector3(0.8, 0.3, -0.6), 8.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.8)
	await g.talk([[DEL, "Two of you? Good. Tie your inside legs together."], ["Norb", "Which one's the inside?"], [DEL, "You're about to find out."], ["Norb", "Who are THEY?"], [DEL, "Names withheld. They've won every one since the spring. They never stop to shake hands."], ["Norb", "They're not even talking to each other."], [DEL, "On your marks!"]])
	if await g.play(Ankle.new({"who": pal()})) <= 0.0:
		for q: String in [JOG, COAT]: p.drop(q)
		Pals.home(p, DEL)
		g.cam_back()
		g.loose()
		return
	sub()["raced"] = true
	var b := on_field(p, 17.0, 0.0)
	g.norb.position = p.nearest_free(b + Vector3(-4.0, 0, 0))
	w.position = p.nearest_free(b + Vector3(-4.0, 0, 0.75))
	j.position = p.nearest_free(b + Vector3(0, 0, -3.4))
	c.position = p.nearest_free(b + Vector3(0, 0, -2.75))
	g.cam(b + Vector3(-2.0, 0.3, -1.4), 9.0)
	for i in 2: g.walk([j, c][i], on_field(p, 15.0, -7.0) + Vector3(0, 0, 0.65 * i), 4.6)
	await g.wait(1.6)
	for q: String in [JOG, COAT]: p.drop(q)
	g.cam((g.norb.position + w.position) / 2.0 + Vector3(0, 0.4, 0.4), 6.0)
	g.face(g.norb, w)
	g.face(w, g.norb)
	await g.talk(PALS[pal()].saw)
	await g.talk([["Norb", "..."], ["Norb", "That isn't a pair. That's ONE man, and he's brought somebody who isn't."], ["Norb", "They went off along the bleachers. By the scoreboard."]])
	Pals.home(p, DEL)
	Crane._trail = PackedVector3Array([w.position, g.norb.position])
	g.cam_back()
	g.loose()
	Sides.found(g, SIDE.id, PALS[pal()].found)
	people(p)


static func _caught(g: Game) -> void:
	var p := g.place
	var j: Person = p.folk[JOG]
	g.lock()
	await g.walk(g.norb, p.nearest_free(j.position + Vector3(-0.6, 0, 1.5)), 2.6)
	g.face(g.norb, j)
	g.face(j, g.norb)
	var w: Person = p.folk.get(pal())
	if w:
		if w.position.distance_to(j.position) > 5.0: w.position = p.nearest_free(j.position + Vector3(1.6, 0, 2.2))
		g.face(w, j)
	g.cam(j.position + Vector3(0.3, 0.4, 0.8), 6.5)
	await g.talk([["Norb", "It's over. Take off the bag."], ["Jogging Man", "It IS off!"], ["Norb", "..."], ["Norb", "It's you."], ["Jogging Man", "Can't stop! Cooling down!"], ["Norb", "And who's HE?"], ["Jogging Man", "That's Glenn!"], ["Norb", "Glenn's a coat."], ["Jogging Man", "He's on a broom! He's very consistent!"],
		["Norb", "It says PAIRS only."], ["Jogging Man", "I know it does! I've asked everybody! They get as far as the mailbox, and they lie DOWN! Glenn's never once asked me to stop!"]])
	var d := _delmar(p, j.position + Vector3(-5.0, 0, 3.0))
	await g.walk(d, p.nearest_free(j.position + Vector3(-1.8, 0, 1.0)), 3.0)
	g.face(d, j)
	await g.talk([[DEL, "That coat's disqualified."], ["Jogging Man", "But there's a FINAL!"], [DEL, "Then you'll need somebody with a pulse."]])
	if w: g.face(g.norb, w)
	await g.talk(PALS[pal()].offers + [["Norb", "No. No, no. I've RACED. I'm retired."]] + PALS[pal()].coat)
	await g.ui.fade(1.0, 0.5)
	# the final
	var a := on_field(p, -14.0, 1.0)
	p.remove("sd_pr_coat")
	j.position = p.nearest_free(a + Vector3(0, 0, 0.75))
	j.act = ""
	g.norb.position = p.nearest_free(a)
	if w: w.position = p.nearest_free(a + Vector3(0, 0, -3.4))
	var c := p.person(COAT, a.x, a.z - 2.7, 90, "stand", COAT)
	d.position = p.nearest_free(a + Vector3(2.0, 0, 2.2))
	for q: Person in [g.norb, j, c] + ([w] if w else []): q.turn(PI / 2.0, true)
	g.cam(a + Vector3(1.0, 0.3, -0.6), 8.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.7)
	await g.talk([["Jogging Man", "I've never had one with KNEES before!"], [DEL, "Go!"]])
	if w: g.walk(w, on_field(p, 17.0, -2.4), 4.4)
	g.walk(c, on_field(p, 17.0, -1.7), 4.4)
	await g.walk(j, p.nearest_free(j.position + Vector3(0.9, 0, 0)), 5.0)
	Sound.play("thud")
	g.norb.pose = "ground"
	await g.wait(0.9)
	await g.talk([["Norb", "Ow."], ["Jogging Man", "You've STOPPED!"], ["Norb", "I'm going to get up. And then we're going to walk. It's what your legs are for when nobody's after you."]])
	g.norb.pose = "stand"
	g.norb.turn(PI / 2.0, true)
	_side(g, j, -4.0)
	await g.talk([["Jogging Man", "It's so SLOW! How do you ever get anywhere?"], ["Norb", "You don't. You look at things."], ["Jogging Man", "..."], ["Jogging Man", "Is that grass?"]])
	_side(g, j, 5.0)
	await g.talk([["Jogging Man", "There's little flowers in it! I've run past here every day for three YEARS!"], ["Norb", "That cloud's been following us."], ["Jogging Man", "Is that bad?"], ["Norb", "No. That one's all right."]])
	_side(g, j, 13.0)
	await g.talk([["Jogging Man", "There's nobody breathing on my NECK!"]])
	await g.ui.fade(1.0, 0.4)
	var b := on_field(p, 16.0, 1.0)
	g.norb.position = p.nearest_free(b)
	j.position = p.nearest_free(b + Vector3(0, 0, 0.75))
	if w: w.position = p.nearest_free(b + Vector3(2.4, 0, -1.4))
	c.position = p.nearest_free(b + Vector3(3.1, 0, -1.2))
	d.position = p.nearest_free(b + Vector3(2.6, 0, 1.4))
	for q: Person in [g.norb, j]: q.turn(PI / 2.0, true)
	for q: Person in [c, d] + ([w] if w else []): q.turn(-PI / 2.0, true)
	g.cam(b + Vector3(1.4, 0.3, 0.2), 7.0)
	g.ui.fade(0.0, 0.5)
	await g.wait(0.7)
	await g.talk(PALS[pal()].won + [["Jogging Man", "We're LAST!"], ["Norb", "By how much?"], [DEL, "Twenty minutes."], ["Jogging Man", "That's my best time EVER! Same again tomorrow?"], ["Norb", "We lost to a coat."]])
	await g.ui.fade(1.0, 0.4)
	for q: String in [JOG, COAT]: p.drop(q)
	p.remove("sd_pr_line")
	Pals.home(p, DEL)
	Pals.home(p, pal())
	g.cam_back()
	g.ui.fade(0.0, 0.5)
	g.loose()
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 10, "Third prize. There were three pairs, if you count Glenn twice.")
	people(p)


## The two of them, side by side, at his speed.
static func _side(g: Game, j: Person, x: float) -> void:
	var p := g.place
	g.cam(on_field(p, x - 1.2, 1.8) + Vector3(0, 0.3, 0), 7.0)
	g.norb.position = p.nearest_free(on_field(p, x - 3.0, 1.0))
	j.position = p.nearest_free(on_field(p, x - 3.0, 1.75))
	g.walk(g.norb, p.nearest_free(on_field(p, x, 1.0)), 1.5)
	g.walk(j, p.nearest_free(on_field(p, x, 1.75)), 1.5)


# ================================================================ three legs

class Ankle extends Turns.Desk:
	## The tied leg has to come down for both of them at once. The next place for it is a chalk print on the grass, and whoever he's tied to calls it. Everybody's
	## got a time of their own. Nobody's ever caught the two in front, and he won't either.
	const MANY := 15
	const FOOT := 300.0 # where their tied foot is, across the picture
	const PACE := 150.0 # how fast the grass goes by
	var street: Scenery
	var due: Array = []
	var hit: Array = [] # 0 not yet, 1 together, -1 not
	var clock := -1.6
	var trip := 0.0
	var done := -1.0
	var call_ := ""
	var stomp := 9.0
	var pushed := 0 # how many times he's put it down himself
	var again := 0

	func begin() -> void:
		var beat: Array = SdPair.PALS[o.who].beat
		var at_ := 1.0
		for i in MANY:
			due.append(at_)
			hit.append(0)
			at_ += float(beat[i % beat.size()]) * Settings.by(1.25, 1.0)
			if o.who == "Brad" and i % beat.size() == beat.size() - 1: at_ += 0.7
		said = SdPair.PALS[o.who].how

	func matters() -> int: return 1
	func teach() -> Array: return ["The tied foot goes down for both of you at once.", "Press when the chalk print gets to the rope.", SdPair.PALS[o.who].how]
	func rolls() -> Array: return []
	func near_() -> float: return Settings.by(0.3, 0.19)
	func now() -> int: return hit.find(0)

	func auto() -> void: if now() >= 0 and absf(clock - due[now()]) < 0.06: press()

	func press() -> void:
		if ended or done >= 0.0 or trip > 0.0 or now() < 0: return
		var off: float = clock - due[now()]
		if off < -0.5: return # there's nothing under it yet
		pushed += 1
		if absf(off) <= near_(): _down(true)
		else: _down(false)

	func _down(good_: bool) -> void:
		var i := now()
		hit[i] = 1 if good_ else -1
		stomp = 0.0
		if good_:
			call_ = SdPair.PALS[o.who].calls[i % 4]
			Sound.play("thud", -14.0, 1.6)
			return
		slips += 1
		trip = 0.7
		call_ = ""
		said = ["That was MY foot.", "We've each gone a different way. We're a star.", "Other one! The OTHER one! ...That one.", "I think that was all three."][slips % 4]
		good = false
		Sound.play("bonk", -6.0)

	func _back() -> void:
		again += 1
		pushed = 0
		slips = 0
		clock = -1.6
		due.clear()
		hit.clear()
		begin()
		said = "They've all gone past us. Back to the rope. When the print gets to it, I put my foot down."

	func _input(e: InputEvent) -> void:
		if ended: return
		if e.is_action_pressed("g_back") and t > 0.2: end(0.0)
		elif Mini.pressed(e): press()
		else: return
		get_viewport().set_input_as_handled()

	func step(dt: float) -> void:
		super(dt)
		stomp += dt
		if ended: return
		if done >= 0.0:
			done += dt
			clock += dt
			return
		if trip > 0.0:
			trip -= dt
			if trip <= 0.0: # everything after it waits for them
				var i := now()
				if i >= 0:
					var late: float = maxf(0.0, clock + 0.8 - due[i])
					for q in range(i, MANY): due[q] += late
			return
		clock += dt
		if now() >= 0 and clock - due[now()] > near_(): _down(false)
		if now() < 0:
			if pushed == 0 or again == 0 and Settings.level > 0 and hit.count(1) < 5: return _back() # that wasn't a race, that was falling over
			done = 0.0
			say("SECOND! ...Out of two.")
			end(clampf(1.0 - slips * 0.06, 0.35, 1.0), 2.6)

	func _draw() -> void:
		frame("THE ANKLE DERBY", "%s: put the tied foot down, on the print     %s leaves it" % [Controls.key("use"), Controls.key("back")])
		var r := Rect2(area.position + Vector2(16, 54), Vector2(848, 376))
		if street == null:
			street = Scenery.new(self, r.size, 190)
			street.wall(Color("a8c8d8"), 0).ground(Color("6f9348"), 13).open()
			street.prop("bleachers", 220, 206, {"w": 9.0}, 0, 0.8)
			street.prop("bleachers", 640, 206, {"w": 9.0}, 0, 0.8)
		street.show(self, r.position)
		var z := r.position
		var gone := clock * PACE
		for i in 9: # the lines go by
			var x := fposmod(i * 110.0 - gone, 990.0) - 70.0
			if x > 0.0 and x < 840.0: draw_line(z + Vector2(x, 236), z + Vector2(maxf(x - 26.0, 0.0), 370), Color(1, 1, 1, 0.35), 4)
		# the two in front, who never look around
		var ahead := 420.0 + 180.0 * clampf(clock / 14.0, 0.0, 1.0) + (260.0 * done if done > 0.0 else 0.0)
		for i in 2: if ahead + i * 34.0 < 800.0: Dolls.draw(self, [SdPair.LOOKS[SdPair.COAT], SdPair.LOOKS[SdPair.JOG]][i], z + Vector2(ahead + i * 34.0, 268 + i * 6), 0.8, {"face": 1.0, "walk": 3.0, "slot": 8 + i, "clip": r})
		var foot := z + Vector2(FOOT, 344)
		for i in MANY:
			var x: float = FOOT + (due[i] - clock) * PACE
			if x < 20.0 or x > 830.0 or hit[i] == -1: continue
			var c := Color("f8f4e4") if hit[i] == 0 else Color("a8e89a")
			var m := z + Vector2(x, 346)
			if i == now(): draw_arc(m, 24.0, 0, TAU, 28, Color(c, 0.5 + 0.3 * sin(t * 8.0)), 2.5)
			draw_set_transform(m, 0.0, Vector2(1.0, 0.45))
			draw_circle(Vector2(6, 0), 15, c)
			draw_circle(Vector2(-13, 0), 10, c)
			draw_set_transform(Vector2.ZERO)
		var shake := sin(trip * 30.0) * 0.16 * clampf(trip, 0.0, 1.0)
		var walks := 0.0 if trip > 0.0 or clock < 0.0 else 2.0
		var up := 10.0 * clampf(1.0 - absf(stomp - 0.12) / 0.12, 0.0, 1.0)
		Dolls.draw(self, o.who, foot + Vector2(-38, -10 - up), 1.4, {"face": 1.0, "walk": walks, "tip": shake, "slot": 2, "clip": r, "talk": stomp < 0.4 and call_ != ""})
		Dolls.draw(self, "Norb", foot + Vector2(38, 4 - up), 1.4, {"face": 1.0, "walk": walks, "tip": -shake, "clip": r, "pose": "panic"} if trip > 0.0 else {"face": 1.0, "walk": walks, "clip": r})
		draw_line(foot + Vector2(-16, -14 - up), foot + Vector2(18, -10 - up), Color("c83028"), 6) # the rope
		draw_line(foot + Vector2(0, -12 - up), foot + Vector2(-6, 2 - up), Color("c83028"), 4)
		if call_ != "" and stomp < 0.55 and trip <= 0.0:
			var b := Rect2(foot + Vector2(-230, -262), Vector2(190, 44))
			paper(b, Color("fbf8ee"))
			block(b.grow(-6), call_, 21, INK, Kit.hand, true)
		for i in MANY: draw_circle(area.position + Vector2(40 + i * 18, 76), 6, UI.GREEN if hit[i] == 1 else RED if hit[i] == -1 else Color(0, 0, 0, 0.35))
		speaks(436)


# ================================================================ things

static func hat(which: String, m: Kit.Mesher, y: float) -> bool:
	if which != "pr_bag": return false
	m.box(Vector3(0, y - 0.09, 0.01), Vector3(0.4, 0.46, 0.38), Color("c8a878")).box(Vector3(0, y + 0.145, 0.01), Vector3(0.42, 0.03, 0.4), Color("b8966a"))
	for x: float in [-0.08, 0.08]: m.box(Vector3(x, y - 0.1, 0.203), Vector3(0.06, 0.06, 0.006), Color("2a2018"))
	return true


static func prop(kind: String, m: Kit.Mesher, o: Dictionary) -> bool:
	match kind:
		"sd_pr_sign":
			m.size = Vector3(0.7, 1.5, 0.3)
			m.bar(Vector3.ZERO, Vector3(0, 1.5, 0), 0.035, Color("8a6a44")).at(Vector3(0, 1.2, 0.04), Vector3(0, 0, 2)).box(Vector3.ZERO, Vector3(0.78, 0.92, 0.015), Color("fbf4d8"))
			var l := ["ANKLE DERBY", "PAIRS ONLY", "FIELD, TODAY"] if int(o.get("n", 0)) == 0 else ["ANKLE DERBY", "1ST: GLENN", "LAST: NORB"]
			for i in 3: m.say(Vector3(0, 0.33 - i * 0.17, 0.012), Vector3.ZERO, l[i], 0.1, Color("b83228") if i == 0 else Color("2a2622"))
			m.box(Vector3(0, -0.24, 0.01), Vector3(0.34, 0.26, 0.006), Color("88a8b8")).at()
		"sd_pr_line":
			m.size = Vector3(1.0, 0.9, 0.6)
			m.cyl(Vector3(0, 0.4, 0), 0.3, 0.3, 0.8, Color("b8763a"), 15, 0, 14)
			for i in 4: m.bar(Vector3(-0.2 + i * 0.13, 0.84, 0.05 * i), Vector3(-0.05 + i * 0.13, 0.3, 0.33), 0.022, Color("c83028"))
			m.say(Vector3(0, 0.5, 0.31), Vector3.ZERO, "ROPE", 0.14, Color.WHITE)
		"sd_pr_coat":
			m.size = Vector3(0.7, 1.8, 0.4)
			m.bar(Vector3.ZERO, Vector3(0, 1.5, 0), 0.03, Color("c8a060")).box(Vector3(0, 0.12, 0), Vector3(0.4, 0.24, 0.12), Color("d8b860"))
			m.cyl(Vector3(0, 0.95, 0), 0.2, 0.32, 0.9, Color("6a5a48"), 0, 0, 14)
			m.bar(Vector3(-0.3, 1.3, 0), Vector3(0.3, 1.3, 0), 0.07, Color("6a5a48"))
			for x: float in [-0.32, 0.32]: m.bar(Vector3(x, 1.3, 0), Vector3(x * 1.1, 0.78, 0.04), 0.075, Color("6a5a48")).ball(Vector3(x * 1.1, 0.72, 0.04), Vector3.ONE * 0.08, Color("c8b48a"), 12)
			m.box(Vector3(0, 1.62, 0), Vector3(0.36, 0.46, 0.34), Color("c8a878"))
			for x: float in [-0.08, 0.08]: m.box(Vector3(x, 1.64, 0.173), Vector3(0.06, 0.06, 0.006), Color("2a2018"))
		_: return false
	return true


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: the ankles, " + t)
	var s := g.story
	for who: String in PALS:
		G.extra.erase("sides")
		g.set_hour(11.0, true)
		await g.go("pudding", "porch")
		var p := g.place
		Sides.put(SIDE.id, Sides.WAITING)
		if not can(p):
			if Streets.STAGE >= 3: bad.call("there's no field")
			return
		people(p)
		Sides.nip(g, SIGN + Vector3(0, 0, 1.3))
		await s.use("sd_pr_sign")
		if not Sides.on(SIDE.id): bad.call("it doesn't begin")
		G.follow = SIDE.id
		for at: Vector3 in [SIGN, p.things.sd_pr_line.at, on_field(p, 15.0, -8.4)]: if p.path(g.norb.position, p.nearest_free(at)).is_empty(): bad.call("he can't get to %s" % at)
		if not p.things.has("@" + who):
			bad.call("%s isn't in town" % who)
			continue
		Sides.nip(g, p.things["@" + who].at + Vector3(0, 0, 1.3))
		sub()["not"] = who
		if await first(s, "@" + who) or sub().has("not"): bad.call("%s only ever talks about the race" % who)
		for i in 8: # the robot says no, now and then
			sub().erase("not")
			if pal() == "": await s.use("@" + who)
		if pal() != who or note().at != "sd_pr_line": bad.call("%s won't come" % who)
		await s.use("@" + who)
		Sides.nip(g, p.things.sd_pr_line.at + Vector3(0, 0, 1.4))
		for i in 3: tick(g, 0.1)
		if p.folk[who].position.distance_to(g.norb.position) > 18.0: bad.call("%s isn't with him" % who)
		await s.use("sd_pr_line")
		if not raced() or not p.folk.has(JOG) or p.folk.has(COAT): bad.call("there's nobody by the bleachers")
		Sides.nip(g, p.folk[JOG].position + Vector3(0, 0, 1.6))
		await s.use("@" + JOG)
		if not over() or p.folk.has(JOG) or p.folk.has(COAT) or p.folk[who].has_meta("pal"): bad.call("it isn't over, with %s" % who)
		await s.use("sd_pr_sign")
	var m := Ankle.new({"who": "Brad"}) # by hand: standing there isn't racing, and pressing is
	m.begin()
	for i in 6000: m.step(0.02)
	if m.done >= 0.0 or m.again == 0: bad.call("they come second without taking a step")
	m._back()
	for i in 6000:
		m.auto()
		if m.now() >= 0: m.step(0.02)
	if m.now() >= 0: bad.call("they never get there")
	m.free()
	if g.busy != 0: bad.call("he's stuck")
	print("ROBOT we lost to a coat")
	G.extra.erase("sides")

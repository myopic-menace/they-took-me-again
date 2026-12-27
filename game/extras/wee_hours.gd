class_name WeeHours
extends RefCounted
## Everybody goes to bed. Once there's a night to get to (Hours.whole()), whoever has a home to go to goes, Mom and Mrs. Hendershot
## are in their beds, and in the morning they're all back. Nobody goes while he's looking, and nobody a case needs goes at all.
##
## Who's left at night: the diner, the Gulp, Oodlemart and the station never shut. The Sheriff's out on his rounds till one (patrol.gd).

## Whose shop's empty, and between when: {place: {who: [from, till, what he says when he finds nobody there]}}
const HOME := {
	"pudding": {
		"Ms. Quill": [23, 8, ""], # the library shuts at eight. Then she stands under the stars for a while (Hours.SHIFTS)
		"Kiran": [0, 9, "Nobody here. The microwaves are in charge."],
		"Brad": [0, 9, ""],
		"Gus": [22, 4, ""],
		"Wanda": [23, 5, "Nobody's watching the pies. This is a test."], # these two only once they've got a house to go to, and one's back before the other goes
		"Sheriff Buckley": [21, 1, "There's a note on his chair. \"OUT ON MY ROUNDS. BACK AT ONE. IF IT'S GAS, OPEN A WINDOW.\""],
		"Dot": [5, 9.5, "No Dot. I could touch anything. For nothing."]},
	"up_town": {
		"Marlene": [18, 8, "An empty bank. This is what it looks like before."],
		"Lyle": [19, 8, "No barber. All these mirrors, and only ME in them."],
		"Noreen": [22, 7, "She's gone home. The machines look tired."],
		"Gladys": [21, 6, ""],
		"Odell": [21, 7, "Nobody's greeting me. I'll have to do it. HELLO, Norbert."],
		"Rhonda": [23, 7, ""],
		"Odile": [22, 9, "Nobody in the shop. Just me, and four hundred people in capes."],
		"Barnaby": [22, 9, ""],
		"Tilly": [22, 9, ""]}}
const UNDER := -40.0 # as far down as they're kept meanwhile
const FAR := 15.0

## In bed. What they say when he talks to them, before he says whether he'll wake them.
const WAKE := {
	"Mom": [["Mom", "Mm? Norbert? Is it a fire?"], ["Norb", "It's a question."], ["Mom", "...Hang on, sweetie. Let me find my face."]],
	"Mrs. Hendershot": [["Mrs. Hendershot", "I wasn't asleep. I was resting my eyes, one at a time."], ["Norb", "They were both shut."], ["Mrs. Hendershot", "I'm up, Norbert. I'm up. I'll be writing this down."]]}
const FACTS := [["night", "Half the planet's asleep right now. The OTHER half's covering for them."], ["night", "A town this quiet weighs about four pounds less. It's all the talking that's gone."],
	["night", "Dolphins sleep with one half of the brain at a time. My mother does it with one ear."]]

const BACK := ["Sorry. I was in the back.", "I forgot my keys.", "I saw the light on."]

static var _next := 0.0
static var _found := "" # the last empty shop he said something about


static func on() -> bool: return G.hero == "Norb" and G.special == "" and Hours.whole() and Game.me.story.cases_open() and not Game.me.story.now.has("aside")


static func between(a: float, b: float, h := -1.0) -> bool:
	if h < 0.0: h = G.hour
	return h >= a and h < b if a < b else h >= a or h < b


## Somebody he needs stays up: the story, the case he follows, or one he's in the middle of that has them talking.
static func needed(g: Game, who: String) -> bool:
	if not Astir.off_duty(g, who) or BigDay.up(who): return true
	if G.follow != "" and Cases.next(G.follow).get("at", "") == "@" + who: return true # a favor or a tip, too, and not only a case
	if Trouble.ev.get("kind", "") == "row" and who in [Trouble.ev.q.a, Trouble.ev.q.b]: return true
	return heard_from().has(who)


static var _heard := {}
static var _heard_for: Array = []

## Everybody with something to say in the next part of a case he's in the middle of. Once a frame, like Astir.sent_to().
static func heard_from() -> Dictionary:
	var for_ := Astir.now_for()
	if for_ == _heard_for: return _heard
	_heard_for = for_
	_heard = {}
	for c: Dictionary in Cases.LIST:
		if int(G.cases.get(c.id, 0)) <= 0 and G.follow != c.id or not Cases.is_open(c.id): continue
		for l: Array in Cases.next(c.id).get("talk", []): if typeof(l[0]) == TYPE_STRING: _heard[l[0]] = true
	return _heard


static func away(p: Person) -> bool: return p != null and p.has_meta("away")


static func due(g: Game, who: String) -> bool:
	var q: Array = HOME.get(g.place.key, {}).get(who, [])
	if q.is_empty() or who in ["Wanda", "Dot"] and not FolkHomes.has(g.place, who): return false
	if who == Patrol.DALE: return Patrol.out()
	if SneakIn.sent_home(who): return true
	if AfterHours.gone(g, who): return true
	var from: float = 20.0 if who == "Ms. Quill" and g.weather.kind in ["rain", "storm"] else float(q[0]) # nobody reads the sky in that
	return between(from, q[1]) and not needed(g, who)


## Whether it's one of the hours somebody isn't at work.
static func off(key: String, who: String) -> bool:
	var q: Array = HOME[key].get(who, [])
	return not q.is_empty() and between(q[0], q[1])


## Puts away whoever has gone home and brings back whoever hasn't. `now`: he has only just come in, so it doesn't matter where he's looking.
static func settle(g: Game, now := false) -> void:
	var p := g.place
	for who: String in HOME.get(p.key, {}):
		if not p.folk.has(who) or SneakIn.busy(who): continue
		var w: Person = p.folk[who]
		var go := on() and due(g, who)
		if go and away(w) and AfterHours.WORKS.has(who): _elsewhere(g, w, now)
		if go == away(w): continue
		var at: Vector3 = w.get_meta("away") if away(w) else w.position
		var back := not go and needed(g, who) # he's picked a case that wants them, right there in the empty shop
		var near := at.distance_to(g.norb.position) < FAR or p.seen(at)
		if not now and near and not back: continue
		if go:
			put_away(p, who)
		else:
			for q: Vector3 in [Vector3.ZERO, Vector3(1.3, 0, 0), Vector3(-1.3, 0, 0), Vector3(0, 0, 1.3), Vector3(0, 0, -1.3), Vector3(2.4, 0, 0)]: # he may be standing right there
				var by := at if q == Vector3.ZERO else p.nearest_free(at + q)
				if by.distance_to(g.norb.position) < 0.9 or by.distance_to(at) > 3.0: continue
				at = by
				break
			w.remove_meta("away")
			FolkHomes.put_out(w)
			w.pose = w.get_meta("stood", "stand")
			w.position = at
			p.things["@" + who]["at"] = at
			p.things["@" + who]["reach"] = 1.4
			Astir.box()["furnished"] = -1
			if near and not now:
				Sound.play("door", -8.0)
				g.face(w, g.norb)
				g.bark(Fresh.of(BACK), w)


## Home, if they've got one here, or nowhere he can see.
static func put_away(p: Place, who: String) -> void:
	var w: Person = p.folk[who]
	w.set_meta("away", w.position)
	w.set_meta("stood", w.pose)
	if FolkHomes.has(p, who) and not AfterHours.gone(Game.me, who): return FolkHomes.put_in(p, w, FolkHomes.home_of(who))
	w.position = Vector3(w.position.x, UNDER, w.position.z)
	p.things["@" + who]["reach"] = 0.0


## Somebody he wants, whose shop's shut, isn't to be found in bed either, or he'd be sent there. The arrow goes to the shop, and he waits.
static func _elsewhere(g: Game, w: Person, now: bool) -> void:
	var p := g.place
	var out := AfterHours.gone(g, w.who)
	if out == not w.has_meta("fk") or not FolkHomes.has(p, w.who): return
	var bed := w.position if out else FolkHomes.where_to(p, FolkHomes.spot(p, FolkHomes.home_of(w.who)))
	if not now and (bed.distance_to(g.norb.position) < FAR or p.seen(bed)): return
	if out:
		FolkHomes.put_out(w)
		var at: Vector3 = w.get_meta("away")
		w.position = Vector3(at.x, UNDER, at.z)
		p.things["@" + w.who]["at"] = at
		p.things["@" + w.who]["reach"] = 0.0
	else: FolkHomes.put_in(p, w, FolkHomes.home_of(w.who))


static func people(p: Place) -> void:
	if Game.me == null or Game.me.place != p or Game.me.norb == null or not on(): return
	_next = 0.0
	if p.key == "pudding" and Astir.on(): Astir.settle(Game.me)
	settle(Game.me, true)
	FolkHomes.settle(Game.me, true)


static func tick(g: Game, dt: float) -> void:
	_next -= dt
	if _next > 0.0: return
	_next = 0.7
	if not on(): return
	FolkHomes.settle(g)
	if not HOME.has(g.place.key): return
	settle(g)
	if g.robot or g.place.inside < 0 or g.norb.talking > 0.0: return
	for who: String in HOME[g.place.key]:
		var line: String = HOME[g.place.key][who][2]
		if line == "" or _found == who or not away(g.place.folk.get(who)): continue
		if g.place.room_of(g.place.folk[who].get_meta("away")) != g.place.inside: continue
		_found = who
		g.bark(line)
		return


# ================================================================ in bed

static func abed(p: Person) -> bool: return p != null and p.pose == "lie" and p.has_meta("out")


## He's talking to somebody who's asleep. True if he lets them be.
static func asleep(s: Story, who: String) -> bool:
	var g := s.g
	var p: Person = g.place.folk.get(who)
	var woken: Array = WAKE[who] if WAKE.has(who) else FolkHomes.WHO.get(FolkHomes.home_of(who), {}).get("woken", [])
	if not on() or woken.is_empty() or not abed(p): return false
	g.lock()
	await g.talk(p.get_meta("out")[5])
	s.right = 1 if g.robot else -1
	var i := await g.ask(["Let them sleep", "Wake them up. It's important"])
	s.right = -1
	g.hush()
	if i == 1:
		await g.talk(woken)
		rise(g, p)
		YouDid.saw("woke", who)
	g.loose()
	return i != 1


## Up, and beside the bed, till he's gone again.
static func rise(g: Game, p: Person) -> void:
	p.pose = "stand"
	var by := p.position
	for q: Vector3 in [Vector3(1.0, 0, 0), Vector3(-1.0, 0, 0), Vector3(1.0, 0, 1.1), Vector3(-1.0, 0, 1.1), Vector3(2.4, 0, 0), Vector3(-2.4, 0, 0)]: # whichever side he isn't standing on
		var at := g.place.nearest_free(Vector3(by.x + q.x, 0, by.z + q.z))
		p.position = at
		if at.distance_to(g.norb.position) > 0.9 and g.place.clear(at, g.norb.position): break
	p.remove_meta("out")
	p.set_meta("up", Hours.part())
	g.face(p, g.norb)


static func robot(g: Game) -> void:
	var fail := func(ok: bool, why: String) -> void: if not ok: push_error("ROBOT FAILED: " + why)
	fail.call(Hours.whole(), "there's no night")
	var follow := G.follow
	var cases := G.cases.duplicate()
	G.follow = ""
	for k: String in G.cases: if int(G.cases[k]) > 0: G.cases[k] = 0
	for key: String in HOME:
		for h: float in [3.0, 15.0]:
			g.set_hour(h, true)
			await g.go(key, "porch" if key == "pudding" else "bus")
			for who: String in HOME[key]:
				var w: Person = g.place.folk.get(who)
				fail.call(w != null, "%s isn't in %s at all" % [who, key])
				if w == null or who in ["Wanda", "Dot", Patrol.DALE]: continue # by turns, and folk_homes.gd sees to it. The Sheriff's back by three
				fail.call(away(w) == (h == 3.0) or needed(g, who), "%s is in the wrong place at %d" % [who, h])
				if h == 15.0: fail.call(w.position.y > -1.0 and g.place.things["@" + who].reach > 1.0, "%s never came back up" % who)
	# somebody he needs is there all night, unless they've got a shop to shut: then it's in the morning
	g.set_hour(3.0, true)
	for c: Dictionary in Cases.LIST:
		if Cases.is_open(c.id) and int(G.cases.get(c.id, 0)) == 0 and Cases.next(c.id).get("at", "") == "@Kiran":
			G.follow = c.id
			await g.go("pudding", "porch")
			fail.call(away(g.place.folk["Kiran"]) and AfterHours.gone(g, "Kiran"), "Kiran's up all night for %s" % c.id)
			await AfterHours.wait(g, 9.0)
			fail.call(not away(g.place.folk["Kiran"]), "Kiran isn't in when he opens, and %s needs him" % c.id)
			g.set_hour(3.0, true)
			break
	G.follow = ""
	settle(g, true)
	var k: Person = g.place.folk["Kiran"]
	g.norb.position = g.place.nearest_free(k.get_meta("away", k.position) + Vector3(0, 0, 2.6)) # and he comes back if the case is picked in his shop
	for c: Dictionary in Cases.LIST:
		if Cases.is_open(c.id) and int(G.cases.get(c.id, 0)) == 0 and Cases.next(c.id).get("at", "") == "@Kiran": G.follow = c.id
	settle(g)
	fail.call(G.follow == "" or not away(k), "he's standing in an empty shop, and %s needs somebody in it" % G.follow)
	G.follow = ""
	# and the ones with beds are in them
	await g.go("pudding", "porch")
	for who: String in WAKE:
		var w: Person = g.place.folk[who]
		fail.call(abed(w) or not Astir.off_duty(g, who), "%s isn't in bed" % who)
		if not abed(w): continue
		g.norb.position = g.place.nearest_free(w.position)
		fail.call(g.norb.position.distance_to(w.position) < 1.9, "nobody can get to %s's bed" % who)
		fail.call(not await asleep(g.story, who), "%s wouldn't wake up" % who)
		fail.call(w.pose == "stand" and w.position.y < 0.1, "%s is still lying down" % who)
		fail.call(w.position.distance_to(g.norb.position) > 0.8, "%s got up inside him" % who)
	G.follow = follow
	G.cases = cases
	g.set_hour(14.0, true)
	await g.go("pudding", "porch")

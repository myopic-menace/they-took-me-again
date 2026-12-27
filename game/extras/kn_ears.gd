class_name KnEars
extends RefCounted
## Sneaking (knacks.gd): two people on a sidewalk, whispering. If he walks up to them they talk about potatoes till he's gone. If he
## comes on tiptoe, or he's behind something, they go on, and one of them says where something's kept. What's there is his to find.
## They turn up like the pairs in overheard.gd, somewhere that he can't see. SPOILERS: docs/spoilers/knacks-SPOILERS.md

const GAP := 260.0
const HEARS := 6.5 # from how far he can make it out
const NOTICE := 5.6 # and from how far they'd see him coming, if he isn't trying
## "say" is [which of the two, what]. "hid" is what one of them has put somewhere: a KnFind.
const LIST := [
	{"id": "ears_cards", "who": ["Mail Carrier", "Retired Crossing Guard"], "find": "cards", "say": [[0, "I don't read the postcards."], [1, "Of course not, hon."], [0, "But if I did."], [1, "If you did."], [0, "Somebody named Frank is having a wonderful time in Toledo."],
		[1, "Good for Frank."], [0, "He mails them from the corner of Maple. To himself."], [1, "...What do you do with them?"], [0, "I put a stamp on. He keeps forgetting the stamp."], [0, "The ones with no address, I keep in a can. By the bus stop."]]},
	{"id": "ears_pens", "who": ["Woman With A Petition", "Substitute Teacher"], "find": "pens", "say": [[1, "What's it a petition for?"], [0, "I can't say till you've signed."], [1, "What if I'm against it?"], [0, "Then you've signed it."], [1, "How many have you got?"],
		[0, "Three hundred and six. One's a dog."], [1, "And what does it say?"], [0, "That there are too many petitions."], [1, "...Give me the pen."], [0, "Take a spare. There's a can of them outside the library."]]},
	{"id": "ears_fork", "who": ["Piano Tuner", "Grandpa With A Thermos"], "find": "fork", "say": [[0, "I've been tuning the church organ flat."], [1, "By accident?"], [0, "A hair a year. Since 1991."], [1, "What for?"], [0, "The choir's been going flat a hair a year. They think they're perfect."],
		[1, "What if somebody brings a flute?"], [0, "I've got a man watching the flute."], [1, "...Who?"], [0, "He plays the flute."], [0, "The true note's in a can, by the diner. If I'm ever hit by a bus."]]},
]
const POTATO := [[0, "...and THAT'S how you store potatoes."], [1, "Dark and dry. Yes."], [0, "Potatoes. Potatoes, potatoes."], [1, "I do like a potato."], [0, "Is he still there?"], [1, "He's still there. Potatoes."]]
const HINT := ["Two people, whispering. If I walk up, they'll stop. If I tiptoe...", "They stopped. They were whispering, and they stopped. I need softer feet.", "They've started up again. On my toes, this time."]

static var _on := {} # {"q", "p": [people], "place", "i", "wait", "hush", "pot", "told"}
static var _look := 20.0


static func next() -> Dictionary:
	for q: Dictionary in LIST: if not Knacks.did(q.id): return q
	return {}


static func tick(g: Game, dt: float) -> void:
	if not _on.is_empty() and (_on.place != g.place or not _on.p.all(func(n: Variant) -> bool: return is_instance_valid(n))):
		if is_instance_valid(_on.place): for n: String in _on.q.who: if _on.place.folk.has(n) and _on.place.folk[n] in _on.p: _on.place.drop(n)
		_on = {}
	if _on.is_empty():
		_look -= dt
		if _look > 0.0 or g.robot: return
		_look = 3.0
		if Knacks.can("sneak", 2) and Knacks.out(g) and g.place.inside < 0 and g.hour > 7.5 and g.hour < 20.0 and G.seconds >= float(Knacks.box().get("ears_next", 0.0)) and Overheard._on.is_empty() and not next().is_empty(): _come(g)
		return
	var me := g.norb.position
	var far: float = ((_on.p[0].position + _on.p[1].position) / 2.0).distance_to(me)
	if far > 46.0 or _on.told and far > 14.0:
		_away()
		return
	_on.wait -= dt
	var loud: bool = far < NOTICE and not g.norb.sneaking and g.norb.speed > 0.4 or far < 2.0 and not _on.told
	if loud and not _on.told and _on.hush <= 0.0:
		_on.hush = 7.0
		_on.wait = 0.5
		for n: Person in _on.p: n.face_to(me)
		if not _on.has("said"):
			_on["said"] = true
			_on["bark"] = 1
	elif loud: _on.hush = maxf(_on.hush, 5.0)
	elif _on.hush > 0.0:
		_on.hush -= dt * (2.0 if far > NOTICE else 1.0)
		if _on.hush <= 0.0:
			_on.p[0].face_to(_on.p[1].position)
			_on.p[1].face_to(_on.p[0].position)
	if _on.wait > 0.0 or g.busy > 0 or g.place.inside >= 0: return
	if _on.has("bark"): # what he makes of it, once each
		g.bark(HINT[_on.bark])
		_on.erase("bark")
		_on.wait = 3.0
		return
	if far < 13.0 and not Knacks.did("ears_hint"):
		Knacks.box()["ears_hint"] = 1
		g.bark(HINT[0])
		_on.wait = 3.5
		return
	if far > HEARS or _on.told: return
	if _on.hush > 0.0:
		var t: Array = POTATO[_on.pot % POTATO.size()]
		g.bark(t[1], _on.p[t[0]])
		_on.pot += 1
		_on.wait = 2.6
		return
	var l: Array = _on.q.say
	if _on.i < l.size():
		var t: Array = l[_on.i]
		g.bark(t[1], _on.p[t[0]])
		_on.i += 1
		_on.wait = 1.7 + t[1].length() * 0.055
		return
	_on.told = true
	_heard(g, _on.q)


static func _heard(g: Game, q: Dictionary) -> void:
	Sound.play("clue")
	Traits.learn("sneak", 8.0)
	Knacks.done(q.id)
	Knacks.box()["ears_next"] = G.seconds + GAP
	KnFind.hide(g, q.find)


static func _come(g: Game) -> void:
	var q := next()
	if q.who.any(func(n: String) -> bool: return g.place.folk.has(n)): return # one of them's out for a walk
	var w := Walks._somewhere(g)
	if w.is_empty(): return
	var way := Vector3(0.45, 0, 0) if w.along else Vector3(0, 0, 0.45)
	for k: float in [-1.6, -0.8, 0.8, 1.6]: if g.place.hits(w.at + way * k * 1.6, 0.35): return
	start(g, q, w.at, way)


static func start(g: Game, q: Dictionary, spot: Vector3, way: Vector3) -> void:
	var l: Array = []
	for i in 2:
		var to: Vector3 = spot + way * (i * 2 - 1)
		l.append(g.place.person(q.who[i], to.x, to.z, rad_to_deg(atan2(way.x, way.z)) + 180.0 * i))
	_on = {"q": q, "p": l, "place": g.place, "i": 0, "wait": 1.0, "hush": 0.0, "pot": 0, "told": false}


static func _away() -> void:
	for n: String in _on.q.who: _on.place.drop(n)
	if not _on.told: Knacks.box()["ears_next"] = G.seconds + 60.0
	_on = {}


## Walking up to them and saying hello: he gets potatoes, too.
static func hello(s: Story, who: String) -> bool:
	if _on.is_empty() or who not in _on.q.who or not is_same(s.g.place.folk.get(who), _on.p[_on.q.who.find(who)]): return false
	for n: Person in _on.p: s.g.face(n, s.g.norb)
	if _on.told: await s.g.talk([[_on.q.who[0], "How long have you been there?"], ["Norb", "I just got here. Potatoes, was it?"]])
	else:
		await s.g.talk([[who, "We were just talking about potatoes."], ["Norb", "Go on, then."], [who, "...They're round."]])
		if not _on.is_empty(): _on.hush = 7.0
	return true


static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: ears, " + t)
	await g.go("pudding", "square")
	Knacks.box().clear()
	G.skills["sneak"] = Traits.need(2)
	for q: Dictionary in LIST:
		for t: Array in q.say + POTATO: if t[1].length() > 90: bad.call("too long to whisper: " + t[1])
		start(g, q, g.place.nearest_free(g.norb.position + Vector3(4, 0, 0)), Vector3(0.45, 0, 0))
		var o := _on
		g.norb.sneaking = false # straight up to them
		g.norb.speed = 2.0
		for i in 200: tick(g, 0.1)
		if o.i > 0 or o.pot == 0: bad.call("they didn't stop for him")
		g.norb.speed = 0.0
		await g.story.use("@" + q.who[0])
		g.norb.sneaking = true
		for i in 1200:
			tick(g, 0.1)
			if o.told: break
		g.norb.sneaking = false
		if not Knacks.did(q.id): bad.call(q.id + " wasn't heard")
		await g.story.use("@" + q.who[1])
		_away()
		if q.who.any(func(n: String) -> bool: return g.place.folk.has(n)): bad.call("they're still there")
		await KnFind.check(g, q.find, bad)
	print("EARS: %d pairs" % LIST.size())

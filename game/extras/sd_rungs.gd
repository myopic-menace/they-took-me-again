class_name SdRungs
extends RefCounted
## Nine Rungs. The man with the ladder has never been up one. His father bolted four yellow ladders to four buildings, told everybody he was
## scared of heights, and left a note: it's written down, you'll have to go up. He can't. Norb can (rooftops.gd).
## SPOILERS: docs/spoilers/sides-SPOILERS.md
##
## Sides.sub("sd_rungs"): told (he's asked), wrong (times he's got it in the wrong order). Which he's read is in Extras.box("roofs").read: he may
## have been up there before anybody asked him to.

const SIDE := {"id": "sd_rungs", "n": 4.25, "title": "Nine Rungs", "sticker": "eye",
	"lead": "The man with the ladder won't go up his dad's. There's four of them, bolted to four buildings, and something's written down up there. I'm going up.",
	"truth": "His dad was scared of heights, and he went up anyway. Four times. With a bucket. It wasn't a message about roofs."}
const MAN := "Man With A Ladder"
const AT := Vector3(76.2, 0, 30.2) # by the library's, and not in front of it
## roof: [what's painted on it, how tall the letters are, what he makes of it, for his page]
const WORDS := {
	"lids": ["SON,", 3.6, "\"SON,\" With a comma. ...That's not a code. That's somebody's dad.", "Consolidated Lid: \"SON,\""],
	"gr": ["IT ISN'T", 3.0, "\"IT ISN'T.\" Then what IS it? That's a denial. Nobody denies a thing that isn't happening.", "The grocery store: \"IT ISN'T\""],
	"hosp": ["THAT", 3.4, "\"THAT.\" They had one word to put on a hospital. They went with that.", "The hospital: \"THAT\""],
	"lib": ["HIGH.", 2.6, "\"HIGH.\" In letters bigger than me. High what? High WHO?", "The library: \"HIGH.\""],
}
const FACTS := ["A ladder's only got two directions. It's the most honest thing in the hardware store.", "Most people who fall off a ladder fall off the bottom rung. So the top's safer. Nobody'll print that."]

static var _look := 0.0


static func sub() -> Dictionary: return Sides.sub(SIDE.id)
static func read(k: String) -> bool: return Rooftops.box().get("read", {}).has(k)
static func many() -> int: return WORDS.keys().filter(read).size()
static func can(p: Place) -> bool: return p.key == "pudding" and WORDS.keys().all(Rooftops.is_there)
static func day() -> bool: return G.hour >= 8.0 and G.hour < 19.0


static func note() -> Dictionary:
	if many() >= WORDS.size(): return {"hint": "I've read all four. He's at the bottom of the library's ladder, on Maple Street. (By day.)", "at": "@" + MAN}
	var left := WORDS.keys().filter(func(k: String) -> bool: return not read(k))
	var where := {"lib": "the library, on Maple Street", "gr": "the grocery store, on Custard Street, downtown", "hosp": "the hospital, on Maple Street, at the far east end", "lids": "Consolidated Lid, way down on Skillet Road"}
	return {"hint": "There's a yellow ladder on the side of each of them, the EAST side. Still to climb: %s." % "; ".join(left.map(func(k: String) -> String: return where[k])), "at": "rf_up_" + str(left[0])}


static func got() -> Array:
	var l: Array = ["His dad put up four ladders, and told everybody he was scared of heights. The note says, \"It's written down. You'll have to go up.\"", "Nine rungs, and then there's a roof. He's only ever met the first one of his dad's."]
	for k: String in WORDS: if read(k): l.append(WORDS[k][3])
	if Sides.at(SIDE.id) == Sides.DONE: l.append("SON, IT ISN'T THAT HIGH.")
	return l


static func verb(id: String) -> String: return "Read it" if id == "rf_word" else ""
static func wants(id: String) -> bool: return id == "@" + MAN and (Sides.at(SIDE.id) == Sides.WAITING or Sides.on(SIDE.id) and many() >= WORDS.size()) or id == "rf_word" and not read(Rooftops.which())


# ================================================================ where he stands, and what's up there

## He's at the bottom of the library's, by day, looking at the first rung.
static func people(p: Place) -> void:
	if G.hero != "Norb" or p.key != "pudding" or not can(p): return
	var here: bool = Sides.at(SIDE.id) in [Sides.WAITING, Sides.ON] and day()
	var him: Person = p.folk.get(MAN)
	var mine := him != null and him.has_meta("stays")
	if here == mine or him != null and not p.filling and p.seen(him.position): return
	if him != null:
		if Game.me != null and Game.me.life != null: Game.me.life.crew = Game.me.life.crew.filter(func(c: Dictionary) -> bool: return c.who != MAN)
		p.drop(MAN)
	if here:
		var at := p.nearest_free(AT)
		p.person(MAN, at.x, at.z, 240).set_meta("stays", true)


static func tick(g: Game, dt: float) -> void:
	_look -= dt
	if _look > 0.0: return
	_look = 3.0
	if g.place == null or g.norb == null or g.place.key != "pudding" or g.tied() or Sides.at(SIDE.id) == Sides.NONE or g.norb.position.distance_to(AT) < 22.0: return
	people(g.place)


## The word goes on the roof with him, and it goes when he does: it can't be seen from the street.
static func paint(p: Place, k: String) -> void:
	var n := Rooftops._up(p, k, "rf_word", "", Vector2(Rooftops.ROOFS[k][1].position) + Rooftops.ROOFS[k][6], {"name": "Something painted on the roof", "reach": 2.6})
	n.add_child(Kit.label(Transform3D(Basis(Vector3.RIGHT, -PI / 2), Vector3(0, 0.03, 0)), WORDS[k][0], WORDS[k][1], Color("f4f0e4")))


static func use(s: Story, id: String) -> bool:
	if id != "rf_word" or not Rooftops.on(): return false
	var k := Rooftops.which()
	var before := read(k)
	Rooftops._part("read")[k] = 1
	if before:
		s.g.bark("It still says \"%s\"" % WORDS[k][0])
		return true
	s.g.bark(WORDS[k][2])
	if Sides.on(SIDE.id): Sides.found(s.g, SIDE.id, WORDS[k][3])
	else: Sound.play("clue")
	if many() == WORDS.size() and Sides.on(SIDE.id): s.g.ui.toast("That's all four", "He'll want to hear it. He's at the library's ladder, by day.", UI.AMBER)
	return true


# ================================================================ what's said

static func hello(s: Story, who: String) -> bool:
	if who != MAN: return false
	var g := s.g
	match Sides.at(SIDE.id):
		Sides.WAITING: await _ask(g)
		Sides.ON:
			if many() >= WORDS.size(): await _tell(g)
			else: await g.talk([[MAN, Fresh.of(["Any more of it? Don't tell me till it's all there. Dad never liked being interrupted.", "I've had my foot on this one since you left. The first rung. It's going well.", "Is it windy up there? Don't tell me."])]])
		Sides.DONE:
			if sub().has("since"): return false
			sub()["since"] = true
			await g.talk([[MAN, "I did the library's gutters this morning."], ["Norb", "How were they?"], [MAN, "Full. Thirty years, I've been telling people they looked fine from here."]])
		_: return false
	return true


static func _ask(g: Game) -> void:
	await g.talk([["Norb", "You're looking at that ladder like it owes you money."], [MAN, "My dad put that up. Him and four bolts. There's three more like it around town."], ["Norb", "What's up there?"], [MAN, "Couldn't tell you. I'm scared of heights."],
		["Norb", "You're the man with the ladder."], [MAN, "I've been up mine, for the bird. I had my eyes shut. Dad's go on roofs." if RightTime.closed("onestar") else "It's nine rungs. I've met one of them."], ["Norb", "So what'd he want on a roof?"], [MAN, "That's just it. He was scared of heights too. He told everybody."],
		[MAN, "He left me the business, and a note. It says, \"It's written down. You'll have to go up.\" I've been standing here every day since March."],
		["Norb", "A man who hates roofs, going up on four of them. At NIGHT, I bet. With equipment."], [MAN, "He had a bucket."], ["Norb", "...I'll go. If I'm not back in an hour, it was the pigeons."]])
	sub()["told"] = true
	Sides.begin(g, SIDE.id)
	G.save()


## The words he's got, and what order they go in.
static func _tell(g: Game) -> void:
	await g.talk([["Norb", "I've been up all four. There's a word on every one. It's in white paint, and it's big."], [MAN, "That's his exterior gloss. What's it say?"]])
	while true:
		var i := await g.ask(["\"HIGH SON, THAT IT ISN'T.\"", "\"SON, IT ISN'T THAT HIGH.\"", "\"THAT ISN'T HIGH. IT, SON.\""])
		g.hush()
		if i == 1: break
		sub()["wrong"] = int(sub().get("wrong", 0)) + 1
		await g.talk([[MAN, "He was a painter. He wasn't a poet." if i == 0 else "...Who's Itson?"], ["Norb", "Hold on. I've got them on my arm. I read them off at the elbow."]])
	await g.talk([[MAN, "..."], [MAN, "He was scared of heights. He wouldn't stand on a chair."], ["Norb", "He went up four times. With a bucket."], [MAN, "That's a two coat job, that gloss."], ["Norb", "...EIGHT times."],
		[MAN, "..."], [MAN, "Hold the bottom, would you?"]])
	await _up_it(g)
	Sides.finish(g, SIDE.id)
	Purse.earn(g, 15, "From the man with the ladder. He says his dad always paid by the rung.")
	G.save()


## The two of them, on the library.
static func _up_it(g: Game) -> void:
	g.lock()
	await g.ui.fade(1.0, 0.6)
	var p := g.place
	var him: Person = p.folk.get(MAN)
	Rooftops._mine = true
	var b := Rooftops.bucket("lib")
	var y := Rooftops.top("lib")
	Rooftops._furnish(p, "lib")
	Rooftops.stand(g, "lib", Vector3(b.x + 2.0, y, b.y))
	g.norb.turn(PI * 0.25, true)
	for i in 9:
		Sound.play("stepmetal", -14.0, 0.9 + i * 0.03)
		await g.wait(0.22 if i < 2 else 0.5 if i == 2 else 0.2)
	var was := Vector3.ZERO
	if him != null:
		was = him.position
		him.position = Vector3(b.x + 3.2, y, b.y)
		him.turn(PI * 0.25, true)
	g.stage.focus = g.norb.position
	g.cam(Vector3(b.x + 2.6, y, b.y), 9.0)
	await g.ui.fade(0.0, 0.8)
	await g.talk([[MAN, "Tell me when it's over."], ["Norb", "It's over. That was all nine."], [MAN, "Are my eyes open?"], ["Norb", "No."], [MAN, "...Now?"], [func() -> void: g.stage.want_zoom = 22.0],
		[MAN, "..."], [MAN, "There's my house."], [MAN, "My gutters are a disgrace."], ["Norb", "How's the height?"], [MAN, "..."], [MAN, "It isn't that high."]])
	await g.wait(0.8)
	await g.ui.fade(1.0, 0.6)
	if is_instance_valid(him): him.position = was
	Rooftops.back_down(g)
	Rooftops._mine = false
	g.cam_back()
	await g.ui.fade(0.0, 0.6)
	g.loose()


# ================================================================ a test

static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: nine rungs, " + t)
	var s := g.story
	for k: String in ["sides", "roofs"]: G.extra.erase(k)
	g.set_hour(11.0, true)
	await g.go("pudding", "porch")
	await g.ui.fade(0.0, 0.01)
	if not can(g.place): return bad.call("there's no ladder")
	Sides.put(SIDE.id, Sides.WAITING)
	people(g.place)
	var him: Person = g.place.folk.get(MAN)
	if him == null or him.position.distance_to(AT) > 1.0: return bad.call("he isn't there")
	if g.place.path(g.norb.position, him.position).is_empty(): bad.call("he can't get to him")
	await s.use("@" + MAN)
	if not Sides.on(SIDE.id): return bad.call("he never asks")
	for k: String in WORDS:
		if not g.place.things.has(note().at): bad.call("it points at nothing")
		await Rooftops.climb(g, k)
		if g.place.things.rf_word.at.distance_to(g.norb.position) > 40.0 or not Rect2(Rooftops.ROOFS[k][1]).has_point(Vector2(g.place.things.rf_word.at.x, g.place.things.rf_word.at.z)): bad.call("the word isn't on the roof")
		if WORDS[k][0].length() * WORDS[k][1] * 0.6 > Rooftops.ROOFS[k][1].size.x - 1.0: bad.call("it runs off the edge of " + k)
		await s.use("rf_word")
		await Rooftops.down(g)
	if many() != 4: bad.call("he's read %d" % many())
	people(g.place)
	for i in 20: if Sides.on(SIDE.id): await s.use("@" + MAN)
	if Sides.at(SIDE.id) != Sides.DONE: return bad.call("it's never over")
	if Rooftops.on() or g.place.aloft.has_area() or g.norb.position.y > 0.1: bad.call("he's still up there")
	him = g.place.folk.get(MAN)
	if him != null and him.position.y > 0.1: bad.call("the other one's still up there")
	await s.use("@" + MAN)
	for k: String in ["sides", "roofs"]: G.extra.erase(k)
	print("ROBOT and it isn't that high")

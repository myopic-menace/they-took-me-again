extends RefCounted
class_name Sandbox
## Just A Town. No story: a town of its own (newtown.gd), with everybody's secrets, falling outs, trouble and hobbies in it, and
## three sliders for how strange, nosy and unlucky it is. A day goes by. He gets up at two, there are three things he'd like
## to have done, and whatever he did instead is on the front page the next morning.
##
## It isn't G.special: everything that belongs in town works the way it always does. Sandbox.on() is how to tell.
## The town cases and the missions stay in the story, so there's nothing here to spoil.
## Extras.box("sandbox"): on, strange, nosy, unlucky (0 none, 1 ordinary, 2 a lot), long (minutes in a day, 0 for no end),
## plans (whether he's got any), day, t (how much of the day's gone), kind (what sort of day it is), odd [[id, spot]], seen {id: day},
## want [{id, n, at, done, who}], was {stat: what it was this morning}, news [[weight, headline, under it, story]], good (days with all three).

const STEP := "sb_play"
const LEVELS := {
	"strange": ["BEIGE", "A BIT OFF", "THE USUAL", "VERY ODD", "DO NOT LOOK UP"],
	"nosy": ["MIND THEIR OWN", "THE ODD CURTAIN", "THE USUAL", "BINOCULARS", "THEY'VE READ HIS DIARY"],
	"unlucky": ["CHARMED", "NOT BAD", "THE USUAL", "IT'S A TUESDAY", "STAY IN BED"]}
const DIAL := [0.0, 0.5, 1.0, 1.5, 2.0]
const DAYS := [[8, "SHORT (8 MINUTES)"], [14, "ORDINARY (14 MINUTES)"], [25, "LONG (25 MINUTES)"], [0, "TILL HE GOES TO BED"]]
const STAY := "Ask it to stay"
const MEDALS := {"sb_stay": ["Town Planner", "Five landmarks. It's my town now. It's a MESS. It's BEAUTIFUL.", "Ask five strange things to stay, in one sandbox town."], "sb_week": ["A Week In The Life", "Seven days. Nothing happened. EVERYTHING happened.", "Live seven days in a sandbox town."], "sb_good": ["Man With A Plan", "Five good days. Not in a ROW. Let's not get silly.", "Do all three things, on five days in one sandbox town."], "sb_odd": ["I'm Not Even Surprised", "I've looked into twenty of them. They've looked into ME.", "Look into twenty strange things in a sandbox."]}
const FACTS := ["There's no such thing as a quiet town. There's only a town that's stopped TALKING.", "The first newspaper had one page. They've been padding ever SINCE.", "Sand's mostly very small rocks. People pay to LIE on it.", "A toaster only goes up to six because of what happened at SEVEN.", "The tuba was invented in 1835. Nobody's ever said what FOR.", "If a phone rings and nobody's there to hear it, it's a WARNING.", "A snowman's the only statue you're allowed to put up without a permit.", "If you leave something in the street for long enough, it's HERITAGE.", "There's a town in Ohio with a statue of a bathtub. There ISN'T. But you'd go, wouldn't you.", "Newspaper goes yellow because of what's in it. Not the ink. The NEWS.", "There's more spoons made every year than there are people to go with them. Who's got the SPARES?", "Nobody's ever had an ordinary day. There's always a spoon.", "The word \"sandbox\" is from a box. With SAND in. I looked it up. It took all day.", "In 1939 a man in Pennsylvania got a letter addressed to \"Nobody In Particular\". He was VERY particular about it.",
	"A day's getting longer by two thousandths of a second every hundred years. I can FEEL it.", "The front page of a newspaper is the only page that knows what happened.", "Every town's got one street that's a bit too quiet, and one that's a bit too loud, and they're never INTRODUCED.",
	"If you flip a coin ten thousand times, you've got a problem.", ["night", "Midnight's not the middle of the night. It's the START of it. Nobody was consulted."]]

## [id, how likely (or which dial makes it so), what he sees when he wakes, what it does]
const KINDS := [
	["plain", 3.0, "NOTHING SPECIAL", "It's an ordinary day. That's how they GET you."],
	["good", 1.2, "EVERYBODY'S IN A GOOD MOOD", "Somebody waved at me before I'd done anything."],
	["cross", "nosy", "EVERYBODY'S A BIT CROSS", "Three people have already sighed. I've only opened the curtains."],
	["tenders", 0.9, "FREE TENDERS AT THE COMET", "Wanda's made too many. There's no such THING. But she says there is."],
	["clear", 1.0, "SOMEBODY'S HAD A CLEAR-OUT", "Every drawer in town's got something new in it. It's drawer day. It's my CHRISTMAS."],
	["flat", "unlucky", "THE FIZZ IS FLAT", "It went \"pff\". It didn't go \"PSSSHT\". It went \"pff\"."],
	["wrong", "unlucky", "GOT UP ON THE WRONG SIDE", "There's a wall on that side. I got up into the WALL."],
	["lost", "unlucky", "THE CAT'S SAT ON MY LIST", "I had three plans. He's on them. He's purring at the plans."],
	["odd", "strange", "IT'S ONE OF THOSE DAYS", "The clock went backwards, and then it said sorry. There'll be more of THAT about."],
	["hum", "strange", "THERE'S A HUM", "I can hear it in my teeth. I feel GREAT. I feel like a RADIO."],
	["watched", "nosy", "THE CURTAINS ARE TWITCHING", "Eleven curtains. In UNISON. I'd better not go through anybody's things. I'm going to. But I'd better not."],
	["rich", 0.7, "THERE'S A STAR ON THE FRIDGE", "Mom's given me a point. For \"trying\". I didn't TRY anything. It counts."],
	["brave", 0.8, "I SLEPT SEVEN HOURS", "In a ROW. I could lift a car. I could lift a small car, if it helped."],
]
## Three of these a day: [id, how many, the words (%s is somebody), whether it makes sense today]
const WANTS := [
	["drawers", 6, "Go through six drawers"], ["traces", 2, "Find out two things about people"], ["secrets", 1, "Get a secret out of somebody"], ["petty", 1, "Solve a small crime"],
	["odd", 1, "Look into something strange"], ["odd", 2, "Look into two strange things"], ["hats", 1, "Find a hat"], ["talk", 5, "Say hello to five people"], ["help", 1, "Help somebody in the street"],
	["rows", 1, "Sort out a falling out"], ["cash", 10, "Earn ten dollars"], ["jobs", 1, "Do an odd job"], ["behind", 1, "Name whoever's behind it"], ["page", 1, "Solve a page of the calendar"], ["away", 1, "Get out of town for a bit"], ["away", 2, "Go to two places that aren't here"], ["late", 1, "Be out after midnight"],
	["facts", 5, "Explain five things"], ["finds", 8, "Come home with eight new things"], ["chore", 1, "Do something for Mom"], ["books", 1, "Buy something from the comic truck"], ["friend", 1, "Get %s to like me more"], ["early", 1, "Be in bed before midnight"]]
const PLANS := ["Three things. I've written them on my hand.", "I've made a list. It's short. I'm being REALISTIC.", "I've got plans. Me. PLANS.", "To do. And then in brackets, \"today\"."]
const THREE := ["All three. ALL of them. I don't know what to do with my HANDS.", "I've finished a list. I've never seen the bottom of a list.", "That's everything. I'm going to go and tell the fridge."]
const TOLD := ["%s could've sworn there was somebody in there.", "\"There was a hat in my drawer,\" says %s. \"There was a man under it.\"", "%s has bought a padlock."]
const ELSEWHERE := {"up_town": "Upper Pudding", "farm": "Tillery Farm", "east": "Route 9", "mall": "Pudding Plaza", "hill": "WPUD Hill", "lake": "Lake Disappointment", "fair": "the Harvest Fair"}
const MOMS := ["Mom's left a sandwich.", "There's a plate, with foil on.", "She's put a note on the milk. \"PROUD OF YOU. RINSE THIS.\""]

static var _t := 0.0
static var _hud: Label = null


static func box() -> Dictionary: return Extras.box("sandbox")
static func on() -> bool: return G.extra.get("sandbox", {}).has("on")
static func num(k: String) -> int: return int(box().get(k, 0))
static func dial(k: String) -> float: return float(box().get(k, 1.0))


static func modes(g: Game) -> Array:
	return [["sandbox", "Just A Town", _open.bind(g), "A sandbox. No story, no spoilers. A new town every time, and you say how strange, nosy and unlucky it is."]]


static func tale(which: String, s: Story) -> Array:
	return [Sandbox._step(s)] if which == "sandbox" else []


static func _step(s: Story) -> Dictionary:
	return {"id": STEP, "ch": 2, "place": "basement", "spot": "room", "turn": 45.0, "hour": 14.0, "goal": "", "sub": "",
		"run": func() -> void: await _begin(s),
		"on": {"bed": func() -> void: await _bed(s), "cork": func() -> void: await Behind.board(s), "busstop": s._bus, "busback": s._bus, "mallbus": s._bus, "hillbus": s._bus, "lakebus": s._bus, "fairbus": s._bus, "farmsign": s._travel.bind("farm", "arrive")},
		"verbs": {"bed": "Call it a day"}}


# ================================================================ making one

static func _open(g: Game) -> void:
	g.story.tell("sandbox")
	if on_disk():
		G.restore()
		g._from_title()
		return
	var set_ := {"strange": 2, "nosy": 2, "unlucky": 2, "long": 1, "plans": true, "town": randi_range(1, 9999)}
	var shut := func() -> void:
		g.story.tell("")
		g._shut()
	var row := func(k: String, name_: String, words: String) -> Array:
		return [func() -> String: return "%s: %s" % [name_, LEVELS[k][set_[k]]], func(way: int) -> void: set_[k] = wrapi(set_[k] + way, 0, 5), 1, words]
	g.ui.over.add_child(Mini.Menu.new({"head": "JUST A TOWN", "sub": "Left and right to change them. Nobody in town will know it was you.", "back": shut, "shade": 0.85, "wide": 620, "rows": [
		["Start", func() -> void: _make(g, set_), 0, "It gets a save of its own. The sliders are by his bed, if you change your mind."],
		row.call("strange", "Strange", "How many things there are of a morning that shouldn't be there."),
		row.call("nosy", "Nosy", "How closely they watch him, how much they gossip, and how often they fall out."),
		row.call("unlucky", "Unlucky", "How often something gets loose, goes out, or rolls away."),
		[func() -> String: return "A day is: %s" % DAYS[set_.long][1], func(way: int) -> void: set_.long = wrapi(set_.long + way, 0, DAYS.size()), 1, "He's up at two, and he can't stay up past four. He can turn in whenever he likes."],
		[func() -> String: return "Plans: %s" % ("THREE A DAY" if set_.plans else "NONE. HE'S FREE."), func(_way: int) -> void: set_.plans = not set_.plans, 1, "Three small things to do each day, if you like to have a reason."],
		[func() -> String: return "Town number: %d" % set_.town, func(way: int) -> void: set_.town = wrapi(set_.town + way, 1, 10000), 1, "The same number's always the same town. Give it to somebody else, and they'll know what's in the drawers."],
		["Any old town", func() -> void:
			for k: String in LEVELS: set_[k] = randi() % 5
			set_.town = randi_range(1, 9999)
			Sound.play("pick"), 0, "Shuffles the lot."],
		["Not now", shut]]}))


static func on_disk() -> bool: return G.saved().get("extra", {}).get("sandbox", {}).has("on")


static func _make(g: Game, set_: Dictionary) -> void:
	G.wipe()
	if not await g._form():
		return
	begin(set_)
	Saves.note("sandbox", Saves.at("sandbox"), {"name": "TOWN %d" % int(set_.town)} if Saves.card("sandbox", Saves.at("sandbox")).get("name", "") == "" else {})
	g._from_title()


## Everything he'd have by now, if there'd been a story.
static func begin(set_: Dictionary) -> void:
	G.extra["sandbox"] = {"on": 1, "strange": DIAL[set_.strange], "nosy": DIAL[set_.nosy], "unlucky": DIAL[set_.unlucky], "long": DAYS[set_.long][0], "plans": set_.plans, "town": set_.town, "day": 0, "t": 0.0}
	NewTown.begin(int(set_.town))
	NewTown.box()["felt"] = true
	for f: String in ["files", "hurry_tip", "far_tip", "first_finds"]: G.flags[f] = true
	for i: String in ["torch", "camera"]:
		if i not in G.items: G.items.append(i)


static func _begin(s: Story) -> void:
	var g := s.g
	G.flags["after_in"] = true
	g.lock() # nobody walks about under a title card
	await g.ui.title("JUST A TOWN", "No. %d" % num("town"), 0.1 if g.robot else 2.6, Art.view("pudding", "square"))
	new_day(s)
	g.ui.fade(0.0, 1.0)
	await g.talk([["Norb", "Two PM. Nobody's abducted me. Nobody's even RUNG."], ["Norb", "So it's just me, and a town, and whatever's WRONG with it."]])
	g.loose()
	_show(g)
	g.ui.toast("A day of his own", ("What he'd like to get done is in the corner. " if box().get("plans", true) else "") + "Go to bed when you've had enough of it, and see what the paper says.", UI.GREEN)


# ================================================================ a day

static func rng(what: String) -> RandomNumberGenerator:
	var r := RandomNumberGenerator.new()
	r.seed = hash("%s %d %d" % [what, num("town"), num("day")])
	return r


static func kind() -> String: return str(box().get("kind", "plain"))


static func new_day(s: Story) -> void:
	var b := box()
	b["day"] = num("day") + 1
	b["t"] = 0.0
	b["news"] = []
	b["been"] = {}
	b["met"] = {}
	b["said"] = b.get("said", {})
	b["late"] = 0
	s.g.set_hour(14.0, true)
	var r := rng("day")
	# what sort of a day
	var l: Array = KINDS.filter(func(q: Array) -> bool: return q[0] != b.get("kind", "") and (q[1] is float or dial(q[1]) > 0.0))
	if num("day") == 1: b["kind"] = "plain"
	else:
		var all := 0.0
		for q: Array in l: all += q[1] if q[1] is float else dial(q[1])
		var at := r.randf() * all
		for q: Array in l:
			at -= q[1] if q[1] is float else dial(q[1])
			if at <= 0.0:
				b["kind"] = q[0]
				break
	match kind():
		"good":
			for w: String in Astir.FOLK: Astir.nudge(w, 1)
		"cross":
			for i in 3: Astir.nudge(Astir.FOLK[r.randi() % Astir.FOLK.size()], -1)
		"flat": G.fizz = 0.35
		"wrong": G.nerve = 0.4
		"rich": G.points += 1
		"brave", "hum":
			G.fizz = 1.0
			G.nerve = 1.0
	if kind() not in ["flat", "wrong"] and num("day") > 1:
		G.fizz = maxf(G.fizz, 0.8)
		G.nerve = maxf(G.nerve, 0.7)
	_refill(r, 1.0 if kind() == "clear" else 0.3)
	# what's out there that shouldn't be
	var n := roundi(dial("strange") * 1.5 + (1.0 if kind() == "odd" else 0.0) + r.randf_range(-0.4, 0.4))
	if dial("strange") > 0.0: n = maxi(1, n)
	var seen: Dictionary = b.get("seen", {})
	var ids: Array = Odd.LIST.map(func(q: Array) -> String: return q[0])
	ids = ids.filter(func(x: String) -> bool: return not b.get("stay", []).any(func(q: Array) -> bool: return q[0] == x))
	Secrets._mix(ids, r)
	ids.sort_custom(func(x: String, y: String) -> bool: return int(seen.get(x, 0)) < int(seen.get(y, 0)))
	b["odd"] = []
	for i in mini(n, 4): b.odd.append([ids[i], (r.randi() % 5) + i * 5])
	b["done_odd"] = {}
	# and what he'd like to do about it all
	b["was"] = {}
	for k: String in ["drawers", "traces", "secrets", "petty", "odd", "hats", "help", "rows", "page", "facts", "finds", "chore", "cash", "jobs", "behind", "photos", "kept", "filed", "books"]: b.was[k] = stat(k)
	if not b.has("week"): b["week"] = b.was.merged({"good": num("good"), "caught": num("n_caught"), "stay": b.get("stay", []).size()})
	b["want"] = _plans(r) if b.get("plans", true) else []
	Saves.scored("sandbox", num("day"))
	G.save()


## People put new things in their drawers. How many of them is k.
static func _refill(r: RandomNumberGenerator, k: float) -> void:
	NewTown.box()["wave"] = int(NewTown.box().get("wave", 0)) + 1
	for id: String in G.looked.keys():
		if id.begins_with("got_") and r.randf() < k: G.looked.erase(id)


## How many times he's done it, ever.
static func stat(k: String) -> int:
	match k:
		"secrets": return int(Secrets.box().get("all", 0))
		"petty": return Petty.solved()
		"hats": return Loot.hats_found()
		"help": return Trouble.num("n")
		"rows": return Astir.num("solved")
		"page": return Daily.done() + int(G.daily.get("old", 0))
		"books": return ComicBooks.books() + ComicBooks.toys()
		"cash": return Purse.earned()
		"jobs": return int(Extras.box("odd").get("jobs", 0))
		"behind": return num("n_solved")
		"facts": return (Extras.box("explain").get("said", {}) as Dictionary).size() + num("lectures")
		"finds":
			var n := 0
			for id: String in G.finds: n += int(G.finds[id])
			return n
		"chore": return Chores.LIST.filter(func(c: Dictionary) -> bool: return int(G.cases.get(c.id, 0)) < 0).size()
		"photos": return G.photos.size()
		"kept", "filed": return Secrets.out().values().count(k)
	return num("n_" + k)


static func b_odd() -> Array: return box().get("odd", [])


static func today(q: Dictionary) -> int:
	match str(q.id):
		"talk": return (box().get("met", {}) as Dictionary).size()
		"away": return (box().get("been", {}) as Dictionary).size()
		"late": return num("late")
		"early": return 0
		"friend": return maxi(0, Astir.likes(q.who) - int(q.at))
	return maxi(0, stat(q.id) - int(box().was.get(q.id, 0)))


static func _plans(r: RandomNumberGenerator) -> Array:
	var had: Array = box().get("had", [])
	var l: Array = WANTS.filter(func(q: Array) -> bool:
		if q[0] in had: return false
		match q[0]:
			"odd": return (box().odd as Array).size() >= q[1]
			"help": return dial("unlucky") >= 1.0
			"rows": return not Astir._list("rows").is_empty()
			"page": return Daily.fresh()
			"secrets": return Secrets.on() and Secrets.next().get("hint", "").begins_with("It can only")
			"traces": return Secrets.on() and Secrets.count() < 7
			"petty": return Petty.ready() and num("day") > 1
			"hats": return num("day") > 2 and Loot.hats_found() < 14
			"chore": return not Chores.open().filter(func(c: Dictionary) -> bool: return not Cases.next(c.id).is_empty()).is_empty()
			"behind": return Behind.ready() or Behind.on() and Behind.signs().size() == 2 and not b_odd().is_empty()
			"cash": return num("day") > 1
			"books": return ComicBooks.ready() and Purse.cash() >= 4 and ComicBooks.books() < 48
			"late", "early": return num("long") > 0 and num("day") > 1
			"friend": return Astir.FOLK.any(func(w: String) -> bool: return Astir.likes(w) < 1)
		return true)
	var out: Array = []
	while out.size() < 3 and not l.is_empty():
		var q: Array = l[r.randi() % l.size()]
		l = l.filter(func(x: Array) -> bool: return x[0] != q[0] and (q[0] not in ["late", "early"] or x[0] not in ["late", "early"]))
		var w := {"id": q[0], "n": q[1], "t": q[2], "done": false}
		if q[0] == "friend":
			var who: Array = Astir.FOLK.filter(func(x: String) -> bool: return Astir.likes(x) < 1)
			w["who"] = who[r.randi() % who.size()]
			w["at"] = Astir.likes(w.who)
			w.t = q[2] % w.who
		out.append(w)
	box()["had"] = out.map(func(w: Dictionary) -> String: return w.id)
	return out


## Where today's plans are written: the corner, like any other goal.
static func _show(g: Game) -> void:
	var l: Array = box().get("want", [])
	if l.is_empty():
		g.ui.goal("Day %d" % num("day"), "")
		return
	var words := PackedStringArray()
	for q: Dictionary in l:
		var n := mini(today(q), int(q.n))
		words.append(("✓ " if q.done else "·  ") + q.t + ("" if q.done or int(q.n) == 1 else "  (%d of %d)" % [n, q.n]))
	g.ui.goal("Day %d" % num("day"), "\n".join(words))


## The morning's announcement.
static func _morning(g: Game) -> void:
	for q: Array in KINDS:
		if q[0] == kind(): g.ui.toast(q[2], q[3], Color("ffe08a"))
	Behind.morning(g)
	_show(g)


static func news(weight: int, head: String, under: String, story: String) -> void:
	box().get_or_add("news", []).append([weight, head, under, story])


static func tick(g: Game, dt: float) -> void:
	if not on() or G.step_id != STEP or g.story.steps.size() != 1 or not box().has("want"): return
	_t += dt
	if _t < 1.0: return
	var gone := _t
	_t = 0.0
	var b := box()
	if num("long") > 0:
		b["t"] = float(b.get("t", 0.0)) + gone / (num("long") * 60.0)
		g.set_hour(fmod(14.0 + 14.0 * minf(float(b.t), 1.0), 24.0), true)
	if ELSEWHERE.has(G.place): b.been[G.place] = 1
	if G.place != "basement" and num("long") > 0 and float(b.t) > 10.0 / 14.0: b["late"] = 1
	var before: Array = b.want.map(func(q: Dictionary) -> bool: return q.done)
	for q: Dictionary in b.want:
		if not q.done and today(q) >= int(q.n): _did(g, q)
	if b.want.map(func(q: Dictionary) -> bool: return q.done) != before and b.want.all(func(q: Dictionary) -> bool: return q.done): _three(g)
	_show(g)
	if float(b.t) > 0.93 and not b.has("yawned"):
		b["yawned"] = 1
		g.bark("It's nearly four. My eyes are doing SHIFTS.")
	if num("long") > 0 and float(b.t) >= 1.0: _drop(g)


static func _did(g: Game, q: Dictionary) -> void:
	q.done = true
	G.points += 1
	G.cred += 1
	Sound.play("item")
	g.ui.toast("Done: " + q.t, "+1 Good Boy Point", UI.GREEN)


static func _three(g: Game) -> void:
	box()["good"] = num("good") + 1
	G.points += 1
	G.nerve = 1.0
	Sound.play("win")
	g.bark(THREE[num("day") % THREE.size()])
	news(4, "MAN FINISHES LIST", "\"All three,\" says man, several times", "A local man set out to do three things on %s, and did them. He has shown the list to this newspaper. He would like it back." % _weekday())


static func _weekday() -> String: return ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"][(num("day") + num("town")) % 7]


# ================================================================ things that aren't there the rest of the time

static func people(p: Place) -> void:
	if not on(): return
	match p.key:
		"pudding":
			for w: Array in [["Regular Steve", 47.4, 35.0, 0], ["Brad", 96.0, 32.6, 200], ["Gus", 94.4, 31.4, 60]]:
				if not p.folk.has(w[0]): p.person(w[0], w[1], w[2], w[3])
			if num("odd_day") != num("day"): Odd.clear(p) # yesterday's have gone
			box()["odd_day"] = num("day")
			Odd.settle(p, box().get("stay", []))
			Odd.furnish(p, box().get("odd", []))


static func wants(id: String) -> bool:
	if on() and id == "cork": return Behind.ready()
	return on() and id.begins_with("sb_odd") and not box().get("done_odd", {}).has(id)


static func verb(id: String) -> String:
	return "See how it's getting on" if id.begins_with("sb_stay") else "Look into it" if id.begins_with("sb_odd") else Behind.words() if id == "cork" and on() else ""


static func use(s: Story, id: String) -> bool:
	if not on(): return false
	if id.begins_with("sb_stay"):
		_visit(s.g, id)
		return true
	if not id.begins_with("sb_odd"): return false
	var g := s.g
	var i := int(id.trim_prefix("sb_odd"))
	if i >= box().odd.size(): return true
	var it := Odd.find(box().odd[i][0])
	if box().done_odd.has(id):
		g.bark(["I've done all I can for it.", "It'll be gone in the morning. They always are.", "We've got an understanding."].pick_random())
		return true
	await g.talk(it[3].map(func(t: String) -> Array: return ["Norb", t]))
	g.lock()
	s.right = (3 if can_stay() and randf() < 0.6 else randi() % 3) if g.robot else -1
	var ask: Array = it[4].map(func(q: Array) -> String: return q[0])
	if can_stay(): ask.append(STAY)
	ask.append("Leave it for now")
	var k := await g.ask(ask)
	s.right = -1
	g.hush()
	g.loose()
	if k < 0 or k == ask.size() - 1: return true
	box().done_odd[id] = 1
	box()["n_odd"] = num("n_odd") + 1
	box().get_or_add("seen", {})[it[0]] = num("day")
	if k == 3:
		await _stay(s, id, it)
		return true
	var way: Array = it[4][k]
	await g.talk(way[1].map(func(t: String) -> Array: return ["Norb", t]))
	var near := _nearest(g)
	match str(way[2]).get_slice(":", 0):
		"fizz": G.fizz = 1.0
		"nerve": G.nerve = minf(1.0, G.nerve + 0.4)
		"nerve-": G.nerve = maxf(0.1, G.nerve - 0.25)
		"points":
			G.points += 1
			g.ui.toast("+1 Good Boy Point", "Mom's going to want to know what for.", UI.AMBER)
		"find":
			var f := str(way[2]).get_slice(":", 1)
			G.finds[f] = int(G.finds.get(f, 0)) + 1
			g.ui.toast("Kept: " + Loot.FINDS[f][0], Loot.FINDS[f][1])
		"like":
			Astir.nudge(near, 1)
			g.ui.toast("%s saw that" % near, "And didn't mind it one bit.", UI.GREEN)
		"cross":
			Astir.nudge(near, -1)
			g.ui.toast("%s saw that" % near, "And wrote it down.", Color("ff8a7a"))
	G.cred += 1
	Sound.play("clue")
	news(5, it[5], "\"%s,\" says man in hat" % way[0].trim_suffix(".") if way[0].length() < 26 else "Man in hat seen nearby", "%s turned up on %s. A man in a hat was seen to %s. By the time this newspaper arrived there was nothing there but %s, who had seen the whole thing and had views." % [it[1], _weekday(), _lower(way[0]), near])
	await Behind.learn(s, it[0])
	G.save()
	return true


## For every three he looks into, one can be asked to stop on. Eight's plenty, for one town.
static func can_stay() -> bool:
	var n: int = box().get("stay", []).size()
	return n < 8 and num("n_odd") + 1 >= (n + 1) * 3


static func _stay(s: Story, id: String, it: Array) -> void:
	var g := s.g
	var at: Vector3 = g.place.things[id].at
	box().get_or_add("stay", []).append([it[0], at.x, at.z])
	var n: int = box().stay.size()
	await g.talk([["Norb", ["I've asked. It didn't say NO.", "I said, \"You can stop here, if you like.\" It's got nowhere to BE.", "I've told it it's got a home. I got a bit EMOTIONAL.", "I've done the paperwork. It's a napkin. It's BINDING."][n % 4]], ["Norb", ["So that's there now. That's a LANDMARK.", "People are going to give directions with that.", "This town's starting to look like the inside of my HEAD."][n % 3]]])
	Sound.play("win", -4.0)
	g.ui.toast("%s: here to stay" % it[1], "Town number %d is the only one that's got it there." % num("town"), UI.AMBER)
	news(8, "HERE TO STAY: %s" % (it[1] as String).to_upper(), "\"It asked nicely,\" says man. It didn't", "The council has met, and has agreed that %s can stay where it is, because nobody wants to be the one to lift it. A man in a hat cut a ribbon. He'd brought his own ribbon." % _small(it[1]))
	G.cred += 2
	await Behind.learn(s, it[0])
	Medals.give(g)
	G.save()


static func _small(t: String) -> String: return t.left(1).to_lower() + t.substr(1)


## Once a day it cheers him up.
static func _visit(g: Game, id: String) -> void:
	var been: Dictionary = box().get_or_add("visits", {})
	if int(been.get(id, 0)) != num("day"):
		been[id] = num("day")
		G.nerve = minf(1.0, G.nerve + 0.15)
	g.bark(["It's settled in. It's got a bit of moss.", "Still here. You and me both.", "Somebody's left it a flower. It wasn't me. It was a BIT me.", "It's moved an inch. I'm not going to say anything.", "There's a bird on it. They've come to TERMS.", "Somebody's given it a parking ticket.", "It looks like it's always been here. That's how you know it HASN'T.", "I told a tourist it was from 1887. It MIGHT be."][absi(hash("%s%d" % [id, num("day")])) % 8])


static func _lower(t: String) -> String: return (t.left(1).to_lower() + t.substr(1)).replace(" my ", " his ").replace(" me", " him")


static func _nearest(g: Game) -> String:
	var best: String = Astir.FOLK[0]
	var far := INF
	for w: String in Astir.FOLK:
		if g.place.folk.has(w) and g.place.folk[w].position.distance_to(g.norb.position) < far:
			best = w
			far = g.place.folk[w].position.distance_to(g.norb.position)
	return best


## Going through somebody's drawers, with them stood there. Sneaking helps.
static func searched(s: Story, id: String) -> void:
	if not on(): return
	box()["n_drawers"] = num("n_drawers") + 1
	if G.place != "pudding": return
	var g := s.g
	var who := Secrets.home_of(g.place, id)
	if who in ["", "Mom"] or not g.place.folk.has(who) or g.place.folk[who].position.distance_to(g.norb.position) > 9.0: return
	var k := 0.32 * dial("nosy") * (0.35 if g.norb.sneaking else 1.0) * (1.8 if kind() == "watched" else 1.0)
	if randf() > k: return
	g.face(g.place.folk[who], g.norb)
	await g.talk([[who, "NORBERT." if who != "Regular Steve" else "HELLO. THAT IS MY DRAWER."], ["Norb", ["I was TIDYING.", "It was open. It was open once I'd opened it.", "It's a routine drawer inspection. It's passed.", "I thought it was a DOOR."].pick_random()]])
	if who in Astir.FOLK: Astir.nudge(who, -1)
	g.ui.toast("Caught in the act", "%s won't forget that. Not till Thursday. It's easier if I sneak." % who, Color("ff8a7a"))
	box()["n_caught"] = num("n_caught") + 1
	news(6, "HAT SEEN IN DRAWER", TOLD[num("n_caught") % TOLD.size()] % who, "A man in a hat was found going through the furniture at %s's on %s. He said he was tidying. Nothing is missing, except one thing, and it has been described as \"not much of a loss\"." % [who, _weekday()])


static func hello(s: Story, who: String) -> bool:
	if not on() or not SandboxSays.SAYS.has(who): return false
	var b := box()
	b.met[who] = 1
	var g := s.g
	g.face(g.place.folk[who], g.norb)
	var l: Array = []
	var last: Array = b.get("last", [])
	var likes := Astir.likes(who) if who in Astir.FOLK else 0
	if kind() == "tenders" and who == "Wanda" and not b.has("fed%d" % num("day")):
		b["fed%d" % num("day")] = 1
		G.finds["tender"] = int(G.finds.get("tender", 0)) + 3
		G.fizz = 1.0
		l = [["Wanda", "Take 'em, hon. I've made too many. I looked away and there were too many."], ["Norb", "I'll do what I CAN."]]
		g.ui.toast("Three free tenders", "They're in the coat.", UI.AMBER)
	elif not last.is_empty() and not b.get("read", {}).has(who) and randf() < 0.5:
		b.get_or_add("read", {})[who] = 1
		var t: String = SandboxSays.READ[randi() % SandboxSays.READ.size()] % last[1]
		l = [[who, t.to_upper() if who == "Regular Steve" else t], ["Norb", ["No comment.", "I was misquoted. I said it LOUDER.", "Which PAGE?", "I'm keeping forty copies. For the family."].pick_random()]]
	elif float(b.get("t", 0.0)) > 0.66 and randf() < 0.4 and who != "Regular Steve": l = [[who, SandboxSays.LATE[randi() % SandboxSays.LATE.size()]]]
	elif not b.get("stay", []).is_empty() and who != "Regular Steve" and randf() < 0.14:
		l = [[who, SandboxSays.STAYED[randi() % SandboxSays.STAYED.size()] % _small(Odd.find(b.stay[randi() % b.stay.size()][0])[1])]]
	elif likes <= -2 and randf() < 0.7: l = [[who, SandboxSays.COLD[randi() % SandboxSays.COLD.size()]]]
	elif likes >= 2 and randf() < 0.3: l = [[who, SandboxSays.FOND[randi() % SandboxSays.FOND.size()]]]
	else: l = [[who, SandboxSays.line(who, b.said, randi())]]
	await g.talk(l)
	return true


## The sliders, from his bed.
static func _dials(g: Game) -> void:
	var rows: Array = []
	for k: String in LEVELS:
		rows.append([func() -> String: return "%s: %s" % [k.capitalize(), LEVELS[k][_at(k)]], func(way: int) -> void: box()[k] = DIAL[wrapi(_at(k) + way, 0, 5)], 1, "From tomorrow, mostly."])
	rows.append([func() -> String: return "A day is: %s" % DAYS.filter(func(q: Array) -> bool: return q[0] == num("long"))[0][1], func(way: int) -> void: box()["long"] = DAYS[wrapi(DAYS.map(func(q: Array) -> int: return q[0]).find(num("long")) + way, 0, DAYS.size())][0], 1, "He can turn in whenever he likes."])
	rows.append([func() -> String: return "Plans: %s" % ("THREE A DAY" if box().get("plans", true) else "NONE. HE'S FREE."), func(_way: int) -> void: box()["plans"] = not box().get("plans", true), 1, "From tomorrow."])
	var back := func() -> void:
		g.loose()
		g._shut()
		G.save()
	rows.append(["That'll do", back])
	g.lock()
	g.ui.over.add_child(Mini.Menu.new({"head": "THE STATE OF THE TOWN", "sub": "Town number %d.  Day %d.  %d good one%s." % [num("town"), num("day"), num("good"), "" if num("good") == 1 else "s"], "back": back, "rows": rows, "shade": 0.7, "wide": 620}))
	if g.robot: back.call_deferred()


static func _at(k: String) -> int: return maxi(0, DIAL.find(dial(k)))


# ================================================================ the end of it

static func _bed(s: Story) -> void:
	var g := s.g
	g.lock()
	var left: Array = box().want.filter(func(q: Dictionary) -> bool: return not q.done and q.id != "early")
	await s.say("Norb", "It's %s. I could call it a day. It IS a day. I've checked." % ("still light" if float(box().get("t", 0.0)) < 0.35 else "dark out") + ("" if left.is_empty() else " There's %s I haven't done." % ("one thing" if left.size() == 1 else "%d things" % left.size())))
	s.right = 0
	var i := await g.ask(["Call it a day", "Change the town", "Not yet"] if box().get("pages", []).is_empty() else ["Call it a day", "Change the town", "Read the old papers", "Not yet"])
	s.right = -1
	g.hush()
	g.loose()
	if i == 0: await end_day(s, false)
	elif i == 1: _dials(g)
	elif i == 2 and not box().get("pages", []).is_empty(): await g.play(Papers.new())


## It's four in the morning, and he's asleep on his feet.
static func _drop(g: Game) -> void:
	if g.busy > 0 or g.story._busy_enter: return
	if G.place != "basement":
		news(3, "MAN ASLEEP IN %s" % (ELSEWHERE.get(G.place, "street") as String).to_upper().replace("THE ", ""), "\"We put a cone by him,\" says resident", "A man was found asleep standing up, early on %s. He was carried home by six people, who took it in turns to hold the hat." % _weekday())
		G.nerve = 0.5
	end_day(g.story, true)


static func end_day(s: Story, dropped: bool) -> void:
	var g := s.g
	var b := box()
	g.lock()
	for q: Dictionary in b.want:
		if q.id == "early" and not q.done and not dropped and float(b.t) < 10.0 / 14.0:
			_did(g, q)
			if b.want.all(func(x: Dictionary) -> bool: return x.done): _three(g)
	await g.ui.fade(1.0, 0.8)
	_write()
	if dropped and not g.robot: await g.ui.title("4:00 AM", "Somebody's carried him home.", 1.8, null)
	b.erase("yawned")
	if G.place != "basement" or dropped: await g.go("basement", "room")
	var page: Array = b.news.duplicate(true)
	b["last"] = page[0]
	b["read"] = {}
	b.get_or_add("pages", []).append([num("day"), page[0][1]])
	while b.pages.size() > 40: b.pages.pop_front()
	await g.play(Front.new({"page": page, "day": num("day"), "want": b.want.duplicate(true)}))
	if num("day") % 7 == 0:
		await g.play(Week.new({}))
		_week_done(g)
	new_day(s)
	b["news"] = []
	g.place.enter(g.place.spots["room"])
	s.people("basement")
	await g.ui.fade(0.0, 0.8)
	g.loose()
	_morning(g)
	g.bark(PLANS[num("day") % PLANS.size()] if not b.want.is_empty() else MOMS[num("day") % MOMS.size()])
	Medals.give(g)


## The same news isn't always put the same way.
static func _head(l: Array) -> String: return l[(num("day") * 3 + num("town")) % l.size()]


## What happened, going by what's changed since this morning. The biggest thing goes first.
static func _write() -> void:
	var b := box()
	var by := func(k: String) -> int: return stat(k) - int(b.was.get(k, 0))
	var day := _weekday()
	if by.call("filed") > 0:
		var who: String = Secrets.out().keys().filter(func(w: String) -> bool: return Secrets.out()[w] == "filed")[-1]
		news(9, "%s %s" % [who.to_upper(), Secrets.find(Secrets.box().who[who])[1]], "\"It's true,\" says man with notebook", "%s has a secret, and now everybody does. It was put on the internet on %s, with a photo. \"It's a relief, honestly,\" said a friend of the family, who had also been hiding it." % [who, day])
	if by.call("kept") > 0: news(7, _head(["MAN KNOWS SOMETHING", "MAN SMILES, WON'T SAY WHY", "SECRET SAFE WITH MAN WHO TELLS EVERYBODY HE HAS ONE"]), "\"I'm not saying,\" he says, to everybody", "A man in a hat knows something about somebody on Maple Street, and he isn't going to tell. He told this newspaper that he isn't going to tell. He was in the office for an hour and ten minutes.")
	if by.call("petty") > 0: news(6, _head(["SMALL CRIME SOLVED", "SMALL CULPRIT, SMALL SORRY", "IT WAS THE OTHER ONE, SAYS MAN", "CRIME DOWN BY ONE", "MAN POINTS. MAN CORRECT."]), "Sheriff \"has a whole drawer of them\"", "A very small crime was solved on %s. The culprit has said sorry. The Sheriff has thanked a member of the public, and has asked him to go home." % day)
	if by.call("rows") > 0: news(6, _head(["NEIGHBORS SPEAKING AGAIN", "FEUD ENDS IN CAKE", "BOTH SAY SORRY, AT ONCE", "HANDS SHAKEN, SLOWLY"]), "It was somebody else's fault", "Two people who weren't speaking are speaking. A third had drawn a diagram. All parties agree that the diagram didn't help, but that the drawing of them was quite good.")
	if by.call("help") > 0: news(5 + mini(by.call("help"), 3), _head(["HERO IN SANDALS", "MAN RUNS", "IT GOT OUT. HE GOT IT."]) if by.call("help") < 3 else "HERO IN SANDALS, AGAIN", "\"He ran,\" say witnesses. \"HIM.\"", "Something got loose on Maple Street on %s, and a man went after it. He was seen to run. He has asked that the photo be printed large." % day)
	if by.call("hats") > 0: news(5, _head(["MAN FINDS ANOTHER HAT", "HAT COUNT RISES", "HEAD FINDS HAT", "HAT REPORTED MISSING FROM DRAWER"]), "\"I've only the one head,\" he admits", "A hat has been found, and is being worn. It is understood that there are more. A spokesman for the head said it was \"holding up\".")
	if by.call("jobs") > 0: news(5, _head(["MAN HAS JOB, BRIEFLY", "JOB DONE. BY WHOM? BY HIM.", "MAN PAID, IN MONEY", "WORK \"FINE,\" SAYS MAN DOING IT"]), "\"It was an odd one,\" he says", "Work was done on %s, by hand, for money. The man who did it would like it known that he isn't employed. He was just nearby." % day)
	if by.call("books") > 0: news(4, _head(["COMIC BOUGHT, READ, BAGGED", "MAN READS, LIPS MOVING", "NUMBER FOUR FOUND, WEPT ON"]), "\"It's an INVESTMENT,\" says man of thirty four", "Money changed hands at a truck on Maple Street on %s. The buyer turned the pages with tweezers. He's asked us to say \"graphic literature\". We've said comic." % day)
	if by.call("page") > 0: news(4, _head(["CALENDAR PROVED RIGHT", "PAGE TORN, TRUTH OUT", "CALENDAR WAS ONTO SOMETHING"]), "Page torn off with some force", "A mystery off a novelty calendar was cleared up on %s. The calendar cost a dollar. \"It's the best dollar anybody ever spent on me,\" said a man of thirty four." % day)
	if by.call("facts") >= 5: news(4, "TOWN LEARNS %d THINGS" % by.call("facts"), "\"I only asked the time,\" says resident", "%d separate facts were explained on %s. Four of them were about hats. Nobody has been able to say whether any of them were true, and nobody wants to ask." % [by.call("facts"), day])
	if by.call("finds") >= 10: news(4, _head(["DRAWERS \"LIGHTER\"", "COAT RATTLES THROUGH TOWN", "MISSING: SEVERAL SMALL THINGS", "TOWN SEEKS SPOON"]), "Coat \"heavier\"", "%d items have gone from drawers across town. A man in a clanking coat said that he hadn't noticed anything, and that he had to go." % by.call("finds"))
	if (b.been as Dictionary).size() > 0: news(3, "MAN SEEN AT %s" % (ELSEWHERE[b.been.keys()[0]] as String).to_upper(), "\"He just stood there,\" say staff", "A resident left town on %s, on purpose. He went to %s. He came back. He says it was \"fine\", and that the bus smells of soup." % [day, " and ".join(b.been.keys().map(func(k: String) -> String: return ELSEWHERE[k]))])
	if by.call("chore") > 0: news(3, _head(["SON DOES CHORE", "DISH WASHED", "STAR AWARDED ON MAPLE STREET"]), "Mother \"had to sit down\"", "A chore was done on %s, in a house on Maple Street. There was a star involved. Mrs. Plunkett has asked us not to make a fuss, and has bought eleven copies." % day)
	news(1, ["MAN STAYS IN", "NOTHING HAPPENS", "QUIET DAY \"SUSPICIOUS\"", "LOCAL MAN SEEN, BRIEFLY", "WEATHER CONTINUES"][num("day") % 5], "Residents \"relieved\"", "Nothing happened on %s. It went on happening until about four in the morning. This newspaper sent a man to look at it, and he has come back with a sandwich." % day)
	(b.news as Array).sort_custom(func(x: Array, y: Array) -> bool: return int(x[0]) > int(y[0]))


static func medal(id: String) -> bool:
	if not on(): return false
	return {"sb_stay": box().get("stay", []).size() >= 5, "sb_week": num("day") > 7, "sb_good": num("good") >= 5, "sb_odd": (box().get("seen", {}) as Dictionary).size() >= 20}.get(id, false)


static func left() -> Array: return [["Strange things looked into", (box().get("seen", {}) as Dictionary).size(), Odd.LIST.size(), "They turn up overnight. They're gone by the next.", ""]] if on() else []


# ================================================================ the front page
class Front extends Mini:
	## Tomorrow's paper. It's all about yesterday, and yesterday was all about him.
	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func auto() -> void: end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.5: return
		if Mini.pressed(e) or e.is_action_pressed("g_back"):
			get_viewport().set_input_as_handled()
			Sound.play("paper")
			end()

	func _draw() -> void:
		var ink := Color("241f1a")
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.85))
		var on_ := 1.0 - pow(1.0 - clampf(t * 2.5, 0.0, 1.0), 3.0)
		var r := Rect2(size / 2 - Vector2(440, 364) + Vector2(0, (1.0 - on_) * 80.0), Vector2(880, 690))
		draw_rect(Rect2(r.position + Vector2(8, 10), r.size), Color(0, 0, 0, 0.45))
		draw_rect(r, Color("e4dcc6"))
		draw_rect(Rect2(r.position + Vector2(r.size.x / 2 - 1, 0), Vector2(2, r.size.y)), Color(0, 0, 0, 0.05))
		var p := r.position + Vector2(28, 0)
		var w := r.size.x - 56
		var day := int(o.day)
		draw_string(Kit.black, p + Vector2(0, 62), "The Pudding Post", HORIZONTAL_ALIGNMENT_CENTER, w, 62, ink)
		draw_line(p + Vector2(0, 76), p + Vector2(w, 76), ink, 3)
		draw_string(Kit.post, p + Vector2(0, 96), "Day %d" % day, HORIZONTAL_ALIGNMENT_LEFT, w, 18, ink)
		draw_string(Kit.post_italic, p + Vector2(0, 96), "All the news that's any of our business", HORIZONTAL_ALIGNMENT_CENTER, w, 18, ink)
		draw_string(Kit.post, p + Vector2(0, 96), Post.PRICE[day % Post.PRICE.size()], HORIZONTAL_ALIGNMENT_RIGHT, w, 18, ink)
		draw_line(p + Vector2(0, 104), p + Vector2(w, 104), ink, 1)
		var it: Array = o.page[0]
		var big := 60
		while big > 30 and Kit.post_bold.get_string_size(it[1], HORIZONTAL_ALIGNMENT_LEFT, -1, big).x > w: big -= 2
		draw_string(Kit.post_bold, p + Vector2(0, 118 + big * 0.78), it[1], HORIZONTAL_ALIGNMENT_CENTER, w, big, ink)
		var y := 128.0 + big
		draw_string(Kit.post_italic, p + Vector2(0, y + 14), it[2], HORIZONTAL_ALIGNMENT_CENTER, w, 25, ink)
		y += 30
		draw_multiline_string(Kit.post, p + Vector2(0, y + 26), it[3], HORIZONTAL_ALIGNMENT_LEFT, w, 26, 5, ink)
		y += 26 + Kit.post.get_multiline_string_size(it[3], HORIZONTAL_ALIGNMENT_LEFT, w, 26, 5).y
		# the rest of what went on
		var half := (w - 24) / 2
		y = maxf(y, 330.0)
		for i in range(1, mini(3, o.page.size())):
			var q: Array = o.page[i]
			var x := p + Vector2((i - 1) * (half + 24), y)
			draw_line(x, x + Vector2(half, 0), ink, 2)
			var hx := 27
			while hx > 17 and Kit.post_bold.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, hx).x > half: hx -= 1
			draw_string(Kit.post_bold, x + Vector2(0, 30), q[1], HORIZONTAL_ALIGNMENT_LEFT, half, hx, ink)
			draw_multiline_string(Kit.post, x + Vector2(0, 56), q[3], HORIZONTAL_ALIGNMENT_LEFT, half, 20, 6, ink)
		var low := r.end.y - 134
		var third := (w - 40) / 3
		_block(Vector2(p.x, low), third, "STILL TO COME", _also())
		_block(Vector2(p.x + third + 20, low), third, "SMALL ADS", Post.ADS[(day * 4 + 1) % Post.ADS.size()])
		_block(Vector2(p.x + (third + 20) * 2, low), third, "SORRY", Post.SORRY[(day * 5 + 4) % Post.SORRY.size()])
		var did: int = o.want.filter(func(q: Dictionary) -> bool: return q.done).size()
		middle(Vector2(size.x / 2, r.end.y + 32), ("%d of %d things done.  " % [did, o.want.size()] if not o.want.is_empty() else "") + "%s: the next day" % Controls.key("use"), 21, UI.TEXT)

	func _also() -> String:
		if o.page.size() > 3: return "Also inside: \"%s\"." % (o.page[3][1] as String).capitalize()
		return Post.WEATHER[int(o.day) * 3 % Post.WEATHER.size()]

	func _block(at: Vector2, w: float, head: String, words: String) -> void:
		var ink := Color("241f1a")
		draw_line(at, at + Vector2(w, 0), ink, 2)
		draw_string(Kit.post_bold, at + Vector2(0, 24), head, HORIZONTAL_ALIGNMENT_LEFT, w, 21, ink)
		draw_multiline_string(Kit.post, at + Vector2(0, 47), words, HORIZONTAL_ALIGNMENT_LEFT, w, 19, 4, ink)


## For the page he writes himself (recall.gd).
static func recap() -> Array:
	var b := box()
	var l: Array = ["It's day %d, in town number %d. I've had %d good one%s. I've been KEEPING COUNT." % [num("day"), num("town"), num("good"), "" if num("good") == 1 else "s"]]
	if not b.get("last", []).is_empty(): l.append("I was in the paper. \"%s\"." % b.last[1])
	if Behind.on() and not Behind.signs().is_empty():
		var c := Daily.who(Behind.box().who)
		l.append("Somebody's putting things in the street. I know this much: %s." % ", ".join(Behind.signs().map(func(k: int) -> String: return (Daily.KINDS[k][1][c[3][k]] as String).to_lower())))
	elif not b.get("stay", []).is_empty(): l.append("I've got %d landmark%s. They were going to be THROWN OUT." % [b.stay.size(), "" if b.stay.size() == 1 else "s"])
	return l


# ================================================================ every seven days
## [what was counted, the words for one, the words for more]
const COUNTED := [["drawers", "drawer gone through", "drawers gone through"], ["odd", "strange thing, looked into", "strange things, looked into"], ["petty", "very small crime, solved", "very small crimes, solved"], ["help", "thing caught, or put out", "things caught, or put out"],
	["secrets", "secret, found out", "secrets, found out"], ["rows", "falling out, mended", "fallings out, mended"], ["facts", "thing explained", "things explained"], ["hats", "hat", "hats"], ["jobs", "job of work. An odd one", "jobs of work. Odd ones"], ["books", "purchase, from a truck", "purchases, from a truck"], ["chore", "chore. His mother cried", "chores. His mother cried"], ["stay", "landmark", "landmarks"], ["caught", "time he was found in a drawer", "times he was found in a drawer"]]
const OPINIONS := {-3: "has moved a wardrobe against the door", -2: "crosses the road", -1: "sighs first", 1: "waves back", 2: "saves him the good chair", 3: "would hide him in the attic"}
## And when they haven't made up their minds.
const UNSURE := {"Mrs. Hendershot": "has it all written down", "Sheriff Buckley": "has seen worse, and arrested it", "Ms. Quill": "is waiting for a book back", "Kiran": "wants to see where this goes", "Wanda": "just tops him up", "Dot": "says he owes her for a map", "Mom": "is his mother, and that's that"}
## What the town makes of a week of him, going by how many good days there were.
const VERDICTS := [["\"HE WAS ABOUT\"", "He was there. We all saw him there."], ["\"NO WORSE\"", "A fair week. Nothing's on fire that wasn't."], ["\"A CREDIT TO HIS STREET\"", "It's only a short street. But still."], ["MAN OF THE WEEK", "There's no trophy. He's asked twice."]]


static func by_week(k: String) -> int:
	var now_: int = {"caught": num("n_caught"), "stay": (box().get("stay", []) as Array).size(), "good": num("good")}.get(k, 0) if k in ["caught", "stay", "good"] else stat(k)
	return maxi(0, now_ - int(box().get("week", {}).get(k, 0)))


static func verdict() -> int: return [0, 1, 1, 2, 2, 3, 3, 3][mini(by_week("good"), 7)]


static func _week_done(g: Game) -> void:
	var v := verdict()
	if v > 0:
		G.points += v
		g.ui.toast("+%d Good Boy Point%s" % [v, "" if v == 1 else "s"], "For the week. Mom's read the supplement. She's LAMINATED it.", UI.AMBER)
	box().erase("week")


class Week extends Front:
	## The supplement: a week of him, in numbers, and what everybody makes of it.
	func _draw() -> void:
		var ink := Color("241f1a")
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.85))
		var r := Rect2(size / 2 - Vector2(440, 364), Vector2(880, 690))
		draw_rect(Rect2(r.position + Vector2(8, 10), r.size), Color(0, 0, 0, 0.45))
		draw_rect(r, Color("e8d9b8"))
		var p := r.position + Vector2(28, 0)
		var w := r.size.x - 56
		draw_string(Kit.black, p + Vector2(0, 52), "The Pudding Post: The Week", HORIZONTAL_ALIGNMENT_CENTER, w, 46, ink)
		draw_line(p + Vector2(0, 66), p + Vector2(w, 66), ink, 3)
		var v: Array = Sandbox.VERDICTS[Sandbox.verdict()]
		draw_string(Kit.post_bold, p + Vector2(0, 122), v[0], HORIZONTAL_ALIGNMENT_CENTER, w, 52, ink)
		draw_string(Kit.post_italic, p + Vector2(0, 152), v[1], HORIZONTAL_ALIGNMENT_CENTER, w, 24, ink)
		draw_line(p + Vector2(0, 168), p + Vector2(w, 168), ink, 1)
		var half := (w - 28) / 2
		draw_string(Kit.post_bold, p + Vector2(0, 200), "IN NUMBERS", HORIZONTAL_ALIGNMENT_LEFT, half, 24, ink)
		var y := 236.0
		var l: Array = Sandbox.COUNTED.filter(func(q: Array) -> bool: return Sandbox.by_week(q[0]) > 0)
		for q: Array in l:
			var n := Sandbox.by_week(q[0])
			draw_string(Kit.post_bold, p + Vector2(0, y), str(n), HORIZONTAL_ALIGNMENT_RIGHT, 52, 27, ink)
			draw_string(Kit.post, p + Vector2(66, y), q[1] if n == 1 else q[2], HORIZONTAL_ALIGNMENT_LEFT, half - 66, 21, ink)
			y += 33
		if l.is_empty(): draw_multiline_string(Kit.post, p + Vector2(0, y), "None. He didn't do a thing. It was a very good thing not to do, and he did it for seven days.", HORIZONTAL_ALIGNMENT_LEFT, half, 21, 6, ink)
		var x := p + Vector2(half + 28, 0)
		draw_line(x + Vector2(-14, 182), x + Vector2(-14, 660), ink, 1)
		draw_string(Kit.post_bold, x + Vector2(0, 200), "WHAT PEOPLE SAY", HORIZONTAL_ALIGNMENT_LEFT, half, 24, ink)
		y = 236.0
		for who: String in Astir.FOLK:
			draw_string(Kit.post_bold, x + Vector2(0, y), who, HORIZONTAL_ALIGNMENT_LEFT, half, 21, ink)
			draw_string(Kit.post_italic, x + Vector2(0, y + 21), Sandbox.OPINIONS.get(Astir.likes(who), Sandbox.UNSURE.get(who, "has seen worse")), HORIZONTAL_ALIGNMENT_LEFT, half, 20, ink)
			y += 50
		middle(Vector2(size.x / 2, r.end.y + 32), "%s: another week" % Controls.key("use"), 21, UI.TEXT)


# ================================================================ under the bed
class Papers extends Mini:
	## Everything that's been on the front, newest first.
	const N := 12
	var at_ := 0

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func auto() -> void: end()

	func pages() -> int: return ceili(Sandbox.box().pages.size() / float(N))

	func _input(e: InputEvent) -> void:
		if ended or t < 0.2: return
		var way := 1 if e.is_action_pressed("g_right") or e.is_action_pressed("g_down") else -1 if e.is_action_pressed("g_left") or e.is_action_pressed("g_up") else 0
		if way != 0:
			at_ = clampi(at_ + way, 0, pages() - 1)
			Sound.play("paper", -8.0)
		elif Mini.pressed(e) or e.is_action_pressed("g_back"): end(0.0)
		else: return
		Game.me.get_viewport().set_input_as_handled()

	func _draw() -> void:
		var many := pages() > 1
		frame("THE OLD PAPERS", ("%s %s: the ones before.  " % [Controls.key("left"), Controls.key("right")] if many else "") + "%s: put them back" % Controls.key("use"))
		var l: Array = Sandbox.box().pages.duplicate()
		l.reverse()
		for i in N:
			if at_ * N + i >= l.size(): break
			var q: Array = l[at_ * N + i]
			var y := area.position.y + 84 + i * 34
			text(Vector2(area.position.x + 28, y), "Day %d" % int(q[0]), 21, UI.DIM)
			var px := 25
			while Kit.post_bold.get_string_size(q[1], HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > area.size.x - 170: px -= 1
			text(Vector2(area.position.x + 130, y), q[1], px, UI.TEXT, Kit.post_bold)


# ================================================================ a test

static func robot(g: Game) -> void:
	for lv: Array in [[2, 2, 2], [4, 4, 4], [0, 0, 0]]:
		await _live(g, {"strange": lv[0], "nosy": lv[1], "unlucky": lv[2], "long": 1, "plans": true, "town": 100 + lv[0]}, 8 if lv[0] == 2 else 4)
	# every strange thing, and every way with it
	var s := g.story
	for it: Array in Odd.LIST:
		for q: Array in it[4]:
			if q[0].length() > 40 or str(q[2]).begins_with("find:") and not Loot.FINDS.has(str(q[2]).get_slice(":", 1)): push_error("ROBOT FAILED odd %s: %s" % [it[0], q[0]])
	for i in Odd.LIST.size():
		Odd.clear(g.place)
		box()["odd"] = [[Odd.LIST[i][0], i]]
		box()["done_odd"] = {}
		if G.place != "pudding": await g.go("pudding", "square")
		else: s.people("pudding")
		var t: Dictionary = g.place.things.get("sb_odd0", {})
		if t.is_empty() or g.place.path(g.norb.position, t.at).is_empty(): push_error("ROBOT FAILED can't get to " + Odd.LIST[i][0])
		else: await use(s, "sb_odd0")
	if not medal("sb_odd"): push_error("ROBOT FAILED %d strange things" % box().seen.size())
	s.tell("")


static func _live(g: Game, set_: Dictionary, days: int) -> void:
	var s := g.story
	s.tell("sandbox")
	G.wipe()
	begin(set_)
	g.begin()
	while g.busy > 0 or s._busy_enter or num("day") == 0: await g.get_tree().process_frame
	for d in days:
		var day := num("day")
		if box().want.size() != 3: push_error("ROBOT FAILED plans: %s" % [box().want])
		for where: Array in [["pudding", "square"], [ELSEWHERE.keys()[d % ELSEWHERE.size()], ""], ["pudding", "porch"]]:
			await g.go(where[0], where[1] if where[1] != "" else s._door_of(where[0]))
			for id: String in g.place.things.keys():
				if not g.place.things.has(id): continue
				if id.begins_with("sb_odd") or id.begins_with("sb_stay") or id.begins_with("@") and SandboxSays.SAYS.has(id.substr(1)): await s.use(id)
				elif g.place.things[id].has("kind") and Loot.full(g.place, id) and randf() < 0.3: await s.use(id)
				if G.step_id != STEP: push_error("ROBOT FAILED %s took him out of the sandbox, to %s" % [id, G.step_id])
		tick(g, 1.1)
		if Recall.so_far(g).size() < 1 or not Recall.so_far(g)[0].begins_with("It's day %d" % day): push_error("ROBOT FAILED his notes are about something else")
		if d == 1: # as if he'd shut the game and come back
			G.save()
			G.restore()
			g.begin()
			while g.busy > 0 or s._busy_enter: await g.get_tree().process_frame
			if num("day") != day or not on(): push_error("ROBOT FAILED it forgot what day it was")
		if d == 2:
			box()["t"] = 1.0
			await g.go("pudding", "square")
			_t = 2.0
			tick(g, 0.1)
		else:
			await g.go("basement", "room")
			if Behind.ready(): await s.use("cork")
			await s.use("bed")
		while num("day") == day or g.busy > 0: await g.get_tree().process_frame
		print("DAY %d (%s): %s | %s" % [day, kind(), str(box().last[1]), box().want.map(func(q: Dictionary) -> String: return q.t)])
	print("ROBOT a sandbox: strange %d, nosy %d, unlucky %d. %d good days, %d caught, %d landmarks, %d found out" % [set_.strange, set_.nosy, set_.unlucky, num("good"), num("n_caught"), box().get("stay", []).size(), num("n_solved")])

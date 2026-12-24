class_name Endless
extends RefCounted
## The Long Sit: how many days can he go without leaving the house? Its own game, from the title screen, with its own save.
## Four things run down. People come downstairs to talk him into going outside. At night there's a kitchen to raid, if Mom's not in it.
## Nothing in it is a spoiler. How it adds up is at the top; `robot` plays it a few dozen times and says how long he lasted.

const MEDALS := {
	"en_week": ["Indoor Person", "Seven days. I saw the sun ONCE. It was on a cereal box.", "Last a week in The Long Sit."],
	"en_fort": ["Load Bearing", "Fourteen days. I'm part of the house now. They'd need a PERMIT.", "Last two weeks in The Long Sit."],
	"en_rules": ["House Trained", "Five days, every way there IS. I've never been so in.", "Last five days in The Long Sit under every one of the house rules."]}

const DAWN := 14.0 # he gets up at two in the afternoon
const LATE := 26.0 # and he can go to bed from here on
const HOUR := 11.0 # seconds
const LINT := Color("c8b48a")

## [what it's called, seconds from full to empty, its colour, what he says when it's low]
const NEEDS := {
	"fizz": ["FIZZ", 88.0, "6fbf5f", "I'm going FLAT."],
	"food": ["TENDERS", 125.0, "e0a040", "My stomach just said my NAME."],
	"web": ["ONLINE", 92.0, "6ab8e8", "Somebody's wrong out there. RIGHT NOW. And nobody's telling them."],
	"rest": ["SLEEP", 195.0, "a88ae0", "I've been awake so long I can hear the CARPET."]}

## Who comes down, from which day: [how long he has to go on at them, how hard they are to say no to, how fast they walk, what they say, what they leave with]
const WHO := {
	"Brad": [1, 2.4, 1.0, 2.6, ["Bro. BRO. It's leg day.", "One lap. Of the YARD.", "You ever touched a FRISBEE, bro?", "The sun's, like, FREE."], "That's a lot of facts, bro. I gotta lie down."],
	"Mrs. Hendershot": [1, 3.6, 1.0, 1.7, ["You're the color of a candle, dear.", "I've got a gutter that wants looking at.", "There's a very nice bench. It's OUTSIDE.", "In my day we had weather."], "I left something in the oven. In 1974."],
	"Dot": [1, 3.0, 1.1, 2.1, ["We've got a sale on. In PERSON.", "I've saved you a cart. It's outside.", "You could see the store, hon. From the FRONT."], "I'm on the clock. I'm on somebody's clock."],
	"Carl": [2, 3.2, 1.2, 2.0, ["Eighteen holes. You'd only need to stand at ONE.", "Fresh air! It's like air, but it MOVES.", "I've brought you a visor."], "You know what? I'll golf alone."],
	"Ms. Quill": [3, 5.0, 1.0, 1.8, ["You've eleven books out. They'd like to come home.", "I've read it. The pamphlet. There's a comma missing.", "The library has windows, Norbert. Real ones."], "Citation needed. I'll go and find it."],
	"Gus": [3, 3.4, 1.3, 1.5, ["Cow's out. Could use a fella.", "You ever seen a field? It's all just THERE.", "It's a nice day. I don't say that. I'm SAYING it."], "Best be off. She'll be wondering where I am. The cow."],
	"Sheriff Buckley": [4, 5.6, 1.4, 2.1, ["Welfare check, Plunkett. Say something outdoorsy.", "Your mother says you're down here. I'm to LOOK.", "Step out to the car, son. I'll show you the siren."], "He's fine. He's TALKING. Put down that he's talking."],
	"Wanda": [2, 2.8, 1.2, 2.2, ["Booth six is EMPTY, hon. It looks wrong.", "Pie's hot. It's hot over THERE.", "I'd bring it to you, sugar, but then where would I be?"], "I've got to turn the coffee over. It burns if you don't look at it."],
	"Lonesome Lou": [4, 3.8, 1.1, 1.6, ["Come up the hill, son. You can see your own ROOF.", "There's a view. It's got a road in it.", "I'll play you out. I know a song about a gate."], "You've talked right over my bridge, son. That was a good BRIDGE."],
	"Tammy": [5, 3.2, 1.5, 2.3, ["We've opened a PATIO, hon.", "Free samples. On a stick. In the DAYLIGHT.", "You'd get color. You'd get SAUCE."], "I'm going to go and lie down in a walk-in."],
	"Desmond": [6, 5.0, 1.2, 1.7, ["There is a line forming, sir. It's outside. It's a GOOD line.", "I can offer you a lanyard. It's an outdoor lanyard.", "The hall has skylights, sir. We could stand under one."], "I'll put you down as \"unable to attend\", sir. In pen."],
	"Mom": [1, 4.2, 1.6, 2.0, ["It's a lovely day, hon. You could look at it.", "Mrs. Hendershot's nephew goes OUTSIDE.", "I'm opening a window. I'm opening it a CRACK.", "Take the trash out. It's twelve steps. I've counted."], "All right, hon. All RIGHT. I'll do it myself."]}

## What goes wrong, or needs doing: [where, the button, seconds, hours he's got (0 is for ever), the news, a few more words, when it's done]
const CHORES := {
	"wash": ["laundry", "Put a wash on", 3.4, 3.5, "NORBERT! The LAUNDRY!", "The basket's by the hatch. Do it before she comes down to ask why you haven't.", "It's on spin. It's coming THIS way."],
	"plate": ["up", "Get the plate", 1.0, 3.0, "DINNER!", "Mom's left a plate at the top of the stairs. Two tenders. It won't stay hot. It wasn't hot.", "Tenders. She's cut them up. I'm THIRTY FOUR."],
	"router": ["radio", "Turn it off and on again", 4.2, 0.0, "The internet's gone", "The box is by the radio. Turn it off. Count to ten. Don't CRY.", "It's back. I've got four hundred notifications. They're all from me."],
	"boiler": ["boiler", "Hit the boiler", 2.6, 0.0, "The boiler's boiling", "That's its job. It's TOO good at it. Fizz goes faster till you've hit it.", "I hit it in B flat."],
	"cat": ["litter", "Deal with it", 3.0, 3.0, "Commander Biscuits has made a statement", "It's in the litter box. It's NEAR the litter box.", "I've filed it. OUTSIDE. I used my ARM."],
	"phone": ["redphone", "\"No. No. NO.\"", 2.4, 1.6, "The phone's ringing", "It's somebody who wants to come over. Tell them no.", "I said I'm washing my hat."]}

## One a night, out of three. [name, his words, what it does, how many times he can have it]
const PERKS := {
	"fridge": ["Second Mini Fridge", "It's a fridge for the overflow. The FIRST one's the overflow.", "Three cans now, one more every day, and room for four more.", 2],
	"cooker": ["Slow Cooker", "It's been on since Tuesday. That's not a complaint.", "Two tenders now, one more every day, and room for four more.", 2],
	"straw": ["The Long Straw", "It reaches from the fridge to the Throne. I'm a PLUMBER.", "Fizz runs down a fifth slower.", 2],
	"throne": ["Throne Cushion", "Memory foam. It remembers. It won't TALK.", "Being online fills up faster, with more points.", 2],
	"pillow": ["The Good Pillow", "It's got a cold side. BOTH sides.", "Sleep runs down a fifth slower. Naps do more.", 2],
	"laundry": ["Heavier Laundry", "There's denim in it now. It's STRUCTURAL.", "One more pile a day, and each holds people up longer.", 2],
	"dryer": ["A Second Dryer Box", "Mrs. Hendershot got a new dryer. It's my best Christmas.", "Somewhere to hide, right by the bed.", 1],
	"paint": ["WET PAINT", "It's a sign. There isn't any paint. There's never been any PAINT.", "One fewer visitor, every day.", 2],
	"pages": ["Page Sixty Two", "The pamphlet had sixty one pages. I wasn't FINISHED.", "Explaining gets rid of people a quarter faster.", 3],
	"biscuits": ["Head Of Security", "Commander Biscuits. He sits on the third step. He doesn't MOVE.", "The first visitor every day meets the cat, and goes home.", 1],
	"foil": ["Double Foil", "Shiny side out. Then shiny side IN.", "People talk him into things a fifth slower.", 3],
	"battery": ["Battery Pack", "It's nine car batteries and a DREAM.", "Half as much goes wrong.", 1],
	"slippers": ["Quiet Slippers", "They were a gift. From me. To the FLOOR.", "Mom doesn't notice him upstairs from as far.", 2],
	"pockets": ["Deeper Pockets", "I cut the bottoms out. Now they're my LEGS.", "Two more things out of the kitchen, every night.", 2],
	"goodside": ["Mom's Good Side", "I said \"thank you\". She sat DOWN.", "Longer to do things in, and one more tender on the plate.", 1],
	"norbert": ["Cardboard Norb", "He's got my good side. He IS my good side.", "Once a day, somebody talks to him instead.", 1],
	"dumb": ["Dumbwaiter", "It's a bucket. On a rope. I call him JEEVES.", "Dinner comes down by itself, and it's always on time.", 1]}

## What sort of day it is, from the second one on. Some of them are nothing much.
const DAYS := {
	"": ["An ordinary day", "Nothing's planned. That's how it STARTS."],
	"heat": ["Heat wave", "Fizz goes faster. The Throne's STICKING to him."],
	"open": ["Mom's told everybody he's in", "Two more visitors than usual."],
	"snow": ["Snowed in", "Hardly anybody comes. Nor does anything he orders."],
	"bingo": ["Mom's at bingo", "No washing. No dinner, either."],
	"fritz": ["The wiring's on the fritz", "Things go wrong. More than one of them."],
	"tuesday": ["Tender Tuesday", "Twice as many on the plate."],
	"rush": ["Everybody's in a hurry", "They walk faster. They give up faster."],
	"argument": ["Somebody's wrong on the forum", "Twice the points for being online."],
	"cake": ["It's somebody's birthday", "There's cake. There's a lot of people upstairs with cake."],
	"coupon": ["Kiran's got a coupon", "Everything he orders is half the price."],
	"draft": ["There's a draft", "Sleep runs down faster. Nobody stays long, either."]}

## Up in the kitchen, after ten: [what to look in, what's in it, tenders, cans]
const LARDER := {"fridge": ["Meatloaf. Meatloaf. Behind the meatloaf: TENDERS.", 2, 0], "stove": ["There's one in the pan. It's got a lid on. It KNEW.", 1, 0], "tupper": ["She's got a ledger. I'll take two and leave a NOTE.", 1, 0], "microwave": ["88:88. That's tender o'clock.", 1, 0], "sink": ["There's a can cooling in it. It's under ELEVEN cups.", 0, 1],
	"couch": ["Down the back. Two cans and a remote from another house.", 0, 2], "momchair": ["I'm not sitting in it. I'm REACHING into it.", 0, 1], "table": ["She set two places. There's a can by mine.", 0, 1]}

const ENDS := {
	"fizz": ["He Went For A Can.", "The Gulp was open. The clerk said hello. He said it BACK."],
	"food": ["He Smelled A Barbecue.", "It was four houses down. He was very polite about it."],
	"web": ["He Told Somebody In Person.", "They were wrong. He walked right up to them. They said \"huh, good point\"."],
	"rest": ["He Fell Asleep On The Stairs.", "The wrong way up. He woke up on the lawn, with a birdbath."],
	"talk": ["They Talked Him Into It.", "It was only to the corner. There was a breeze. He's got a FRISBEE now."]}

static var last := {} # the robot wants to know how it went
static var _on: Endless

var s: Story
var g: Game:
	get: return s.g
var d: Dictionary:
	get: return Extras.box("endless")
var here: Array[Dictionary] = [] # who's down here
var act := {} # what he's in the middle of: how long it takes, how long it's been, what happens then
var hud: Hud
var over := false
var bag := 0 # how much he can still carry
var took := {}
var warned := {}
var due := 0.0 # till somebody says something
var pulled := "" # what's been doing the most to get him outside


# ================================================================ hooks

static func modes(g_: Game) -> Array:
	return [["endless", "The Long Sit", _open.bind(g_), "Keep Norb going, day after day, without him leaving the house. Tenders, fizz, visitors, and a kitchen to raid at night."]]


static func tale(which: String, story: Story) -> Array:
	if which != "endless": return []
	_on = Endless.new()
	_on.s = story
	return _on.its_steps()


static func _days(n: int) -> String:
	return "nobody's tried" if n <= 0 else "%d day%s" % [n, "" if n == 1 else "s"]


## The most days under one of the house rules.
static func best_of(rule: String) -> int:
	return Settings.endless if rule == "" else int(Settings.sits.get(rule, 0))


static func medal(id: String) -> bool:
	if id == "en_rules": return Knocks.RULES.keys().all(func(k: String) -> bool: return best_of(k) >= 5)
	return Settings.endless >= (7 if id == "en_week" else 14)


static func people(p: Place) -> void:
	if G.special == "endless": return
	for id: String in p.things.keys(): # tidy up after him
		if id.begins_with("en_") or id.begins_with("hide_en"): p.remove(id)


static func _open(g_: Game) -> void:
	g_.story.tell("endless")
	var kept := G.saved()
	var shut := func() -> void:
		g_.story.tell("")
		g_._shut()
	var begin_ := func(rule: String) -> void:
		g_._shut()
		G.wipe()
		if await g_._form():
			Extras.box("endless")["rule"] = rule
			g_._from_title()
		else: g_.story.tell("")
	var fresh := func() -> void:
		var may := Knocks.open_rules(Settings.endless)
		if may.size() < 2:
			begin_.call("")
			return
		g_._shut()
		var next: Array = Knocks.RULES.keys().filter(func(k: String) -> bool: return k not in may)
		var ways := may.map(func(k: String) -> Array: return [Knocks.RULES[k][0], begin_.bind(k), 0, "%s   Best: %s" % [Knocks.RULES[k][1], _days(best_of(k))]])
		ways.append(["Not now", shut])
		g_.ui.over.add_child(Mini.Menu.new({"head": "HOUSE RULES", "shade": 0.85, "back": shut, "rows": ways,
			"sub": "Whose house is it, anyway? %s" % ("There are more, for lasting longer." if not next.is_empty() else "That's all of them.")}))
	var l := []
	if not kept.is_empty() and kept.get("extra", {}).get("endless", {}).has("day"):
		l.append(["Carry on from day %d%s" % [int(kept.extra.endless.day), "" if kept.extra.endless.get("rule", "") == "" else " (%s)" % str(Knocks.RULES[kept.extra.endless.rule][0]).to_lower()], func() -> void: g_._shut(); G.restore(); g_._from_title()])
	l += [["Start from the first day", fresh], ["Not now", shut]]
	g_.ui.over.add_child(Mini.Menu.new({"head": "THE LONG SIT", "back": shut, "rows": l, "shade": 0.85,
		"sub": "The world's out there. He's in HERE.   Challenge: %s.   %s" % [Settings.LEVELS[Settings.level][0], "Best so far: %d day%s." % [Saves.best("endless"), "" if Saves.best("endless") == 1 else "s"] if Saves.best("endless") > 0 else "Nobody's ever tried."]}))


func its_steps() -> Array:
	var on := {"minifridge": _drink, "pizza": _eat, "pc": _post, "bed": _bed, "clothes": _pile, "up": _up, "down": _down, "hide_en1": _nothing, "hide_en2": _nothing}
	for k: String in CHORES:
		if not on.has(CHORES[k][0]): on[CHORES[k][0]] = _chore.bind(CHORES[k][0])
	for k: String in WHO: on["@" + k] = _greet.bind(k)
	on["@Kiran"] = _sign
	for k: String in LARDER: on[k] = _take.bind(k)
	var verbs := {}
	for k: String in WHO: verbs["@" + k] = "Make an excuse"
	verbs.merge({"minifridge": "Have a Mountain Fizz", "pizza": "Have a tender", "pc": "Be right, online", "bed": "Lie down", "clothes": "Block the stairs with it", "up": "Go upstairs", "down": "Back down", "hide_en1": "Hide in the dryer box", "hide_en2": "Hide in the dryer box", "@Kiran": "Sign for it",
		"fridge": "Raid the fridge", "stove": "Look in the pan", "tupper": "Raid the Tupperware", "microwave": "Look in the microwave", "sink": "Feel about in the sink", "couch": "Feel down the back", "momchair": "Reach into Mom's chair", "table": "Have what's on the table"})
	for k: String in CHORES:
		if k != "plate": verbs[CHORES[k][0]] = CHORES[k][1]
	return [{"id": "en_play", "ch": 1, "aside": true, "no_cases": true, "place": "basement", "spot": "room", "turn": 45.0, "goal": "Don't go outside", "sub": "", "need": ["en_never"], "at": func() -> String: return _arrow(),
		"cast": func() -> void: _cast(), "run": func() -> void: await _begin(), "tick": func(dt: float) -> void: _tick(dt), "caught": func() -> void: await _caught(), "on": on,
		"verbs": verbs,
		"hints": func() -> String: return "%s explain things     %s run     %s sneak" % [Controls.key("lecture"), Controls.key("run"), Controls.key("sneak")]}]


# ================================================================ how it's going

func has(id: String) -> int:
	return int(d.get("perks", {}).get(id, 0))


func rule() -> String:
	return str(d.get("rule", ""))


func day() -> int:
	return int(d.get("day", 1))


## Every day's a bit harder than the last.
func harder() -> float:
	return 1.0 + 0.075 * (day() - 1)


## The fridge holds so many, and so does the box.
func most(what: String) -> int:
	if what == "cans" and rule() == "dry": return 4
	return 8 + 4 * has("fridge" if what == "cans" else "cooker")


func _stock(what: String, n: int) -> void:
	d[what] = clampi(int(d[what]) + n, 0, most(what))


## How long somebody can be talked at. They've started to compare notes.
func patience(v: Dictionary) -> float:
	return v.q[1] * Settings.by(0.75, 1.0) * (1.0 + 0.05 * (day() - 1)) * (0.6 if rule() == "open" else 1.0) * (0.75 if d.kind == "draft" else 1.0)


func _begin() -> void:
	over = false
	here.clear()
	act = {}
	warned = {}
	G.flags["files"] = false
	if not d.has("day"):
		d.merge({"day": 0, "h": DAWN, "fizz": 1.0, "food": 1.0, "web": 0.8, "rest": 1.0, "conv": 0.0, "cans": 4, "tend": 3, "points": 0, "perks": {}, "piles": 0, "clothes": 1, "plan": [], "jobs": {}, "told": 0, "gone": 0, "knew": []})
		if rule() == "storm":
			d.cans = most("cans")
			d.tend = most("tend")
		if rule() == "bare":
			var l := PERKS.keys().filter(func(k: String) -> bool: return k != "laundry")
			l.shuffle()
			for k: String in l.slice(0, 3): d.perks[k] = 1
		_dawn()
		Sound.music("basement")
		g.ui.fade(0.0, 0.8)
		if not g.robot:
			await g.ui.title("THE LONG SIT", "The World's Out There. He's In Here.", 2.4)
			await g.talk([["Norb", "Right. I've got fizz. I've got tenders. I've got a door at the top of the stairs, and I'm not going THROUGH it."], ["Norb", "They'll come. They always come. \"Norbert, it's nice out.\" It's nice IN."], ["Norb", "If anybody gets down here, I'll EXPLAIN something to them. If it's the Sheriff, I'm a BOX."]])
	if hud == null or not is_instance_valid(hud):
		hud = Hud.new()
		hud.e = self
		g.ui.add_child(hud)
		g.ui.move_child(hud, 0)
	g.set_hour(float(d.h), true)
	_news()


func _cast() -> void:
	here.clear()
	if G.place != "basement": return
	var p := g.place
	if not p.things.has("hide_en1"): p.put("boxes", 14.1, 3.45, 0, {"t": "DRYER\nTHIS WAY\nUP"}, Places.u("hide_en1", "Dryer box", "", {"reach": 1.4}))
	if has("dryer") > 0 and not p.things.has("hide_en2"): p.put("boxes", 1.7, 8.75, 90, {"t": "DRYER\nNOT A\nMAN"}, Places.u("hide_en2", "The other dryer box", "", {"reach": 1.4}))
	_heap()
	p._mark_paths()


## The laundry on the stairs, as much of it as there is.
func _heap() -> void:
	for i in 6:
		var id := "en_heap%d" % i
		if i < int(d.get("piles", 0)):
			if not g.place.things.has(id): g.place.put("clothes", 9.05 + (i % 2) * 0.5, 6.15 + (i / 2) * 0.32, i * 70.0, {"n": i}, Places.u(id, "Laundry", "It's a BARRICADE. It's mostly socks.", {"free": true}))
		elif g.place.things.has(id): g.place.remove(id)


## A new day: what sort it is, who's coming, and when.
func _dawn() -> void:
	d.day = day() + 1
	if g.robot: print("day %d  cans %d  tenders %d  points %d  outside %.2f  bored %d  hid %d  %d ms" % [day(), d.cans, d.tend, d.points, d.conv, d.told, d.gone, Time.get_ticks_msec()])
	var n := day()
	d.h = DAWN
	d.raided = false
	d.fed = false
	d.cat = has("biscuits")
	d.card = has("norbert")
	d.jobs = {}
	d.kind = "" if n == 1 or randf() < 0.25 else DAYS.keys().filter(func(k: String) -> bool: return k != "" and k != d.get("kind", "")).pick_random()
	d.clothes = 1 + has("laundry")
	if n > 1:
		_stock("cans", has("fridge"))
		_stock("tend", has("cooker"))
	var many := 1.6 + (n - 1) * 0.8 + (2 if d.kind == "open" else 0) + (1 if d.kind == "cake" else 0)
	many = maxf(1.0, many * Settings.by(0.75, 1.0) * (0.35 if d.kind == "snow" else 1.0) * (1.8 if rule() == "open" else 0.4 if rule() == "storm" else 1.0) - has("paint"))
	if d.kind == "cake":
		for id: String in NEEDS: d[id] = minf(1.0, float(d[id]) + 0.15)
	var l := []
	var who := WHO.keys().filter(func(k: String) -> bool: return WHO[k][0] <= n and k != "Mom")
	var bag_ := []
	for i in mini(26, roundi(many)):
		if bag_.is_empty():
			bag_ = who.duplicate()
			bag_.shuffle()
		l.append([snappedf(randf_range(15.2, 23.5), 0.1), bag_.pop_back()])
	# and what else there is
	if d.kind != "bingo":
		if rule() != "storm": l.append([18.0, "!plate"])
		if n % 2 == 0 or randf() < 0.4: l.append([snappedf(randf_range(15.0, 17.0), 0.1), "!wash"])
	var wrong := ["router", "boiler", "cat", "phone"]
	wrong.shuffle()
	var k := (1 if n > 1 else 0) + (1 if n > 5 else 0) + (1 if n > 10 else 0) + (2 if d.kind == "fritz" else 0)
	if has("battery") > 0: k = floori(k / 2.0)
	for i in mini(4, k): l.append([snappedf(randf_range(15.5, 24.5), 0.1), "!" + wrong[i]])
	if rule() == "strict": l.append([20.0, "Mom"])
	if n > 1 and randf() < 0.8: l.append([snappedf(randf_range(14.6, 22.5), 0.1), "?" + _knock()])
	l.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
	d.plan = l
	G.save()


## Something he hasn't had to decide yet. When he's had them all, they start again.
func _knock() -> String:
	var l := Knocks.LIST.keys().filter(func(k: String) -> bool: return k not in d.get("knew", []))
	if l.is_empty():
		d["knew"] = []
		l = Knocks.LIST.keys()
	var id: String = l.pick_random()
	d["knew"] = d.get("knew", []) + [id]
	return id


func _news() -> void:
	var q: Array = DAYS[str(d.get("kind", ""))]
	g.ui.toast("Day %d: %s" % [day(), q[0]], q[1], UI.AMBER)
	_goal()


func _goal() -> void:
	var head := "Don't go outside"
	var sub := "Day %d. " % day()
	var j: Dictionary = d.jobs
	if G.place == "pudding":
		head = "Raid the kitchen"
		sub = "You can carry %d more thing%s. She's up. She's always UP." % [bag, "" if bag == 1 else "s"] if bag > 0 else "That's all you can carry. The stairs. SOFTLY."
	elif not j.is_empty():
		var k: String = j.keys()[0]
		head = CHORES[k][4]
		sub = CHORES[k][5]
	elif d.h >= LATE: sub += "Bed. Or don't. See what happens."
	elif d.h >= 22.0 and not d.raided: sub += "It's after ten. The kitchen's up there, and nobody's guarding it. Much."
	else: sub += "Get to two in the morning, then go to bed."
	if s.now.get("goal", "") == head and s.now.get("sub", "") == sub: return
	s.now["goal"] = head
	s.now["sub"] = sub
	g.ui.goal(head, sub)


func _arrow() -> String:
	if not d.has("jobs"): return ""
	if G.place == "pudding": return "down" if bag <= 0 else ""
	if not (d.jobs as Dictionary).is_empty(): return CHORES[d.jobs.keys()[0]][0]
	return "bed" if d.h >= LATE else ""


# ================================================================ every frame

func _tick(dt: float) -> void:
	if over or hud == null: return
	d.h = float(d.h) + dt / HOUR
	var h := fmod(d.h, 24.0)
	if fmod(g.hour + 1.0, 24.0) < 1.2 and h < 1.0: g.hour = h # round midnight
	g.hour = h
	g._light_to = h
	G.hour = h
	var down := G.place == "basement"
	if down:
		while not (d.plan as Array).is_empty() and float(d.plan[0][0]) <= d.h: _arrive(str((d.plan as Array).pop_front()[1]))
	_needs(dt)
	if over: return
	if down and str(d.get("ask", "")) != "" and here.is_empty() and act.is_empty() and g.locker == "" and g.busy == 0:
		_decide(str(d.ask))
		return
	if down:
		_visitors(dt)
		_jobs()
	_doing(dt)
	_goal()
	if d.conv >= 1.0: _lost()


func _needs(dt: float) -> void:
	var k := harder() * Settings.by(0.75, 1.0) * (1.1 if rule() == "storm" else 1.0)
	for id: String in NEEDS:
		var rate := k / float(NEEDS[id][1])
		match id:
			"fizz": rate *= Traits.thirst() * pow(0.8, has("straw")) * (1.4 if d.kind == "heat" else 1.0) * (1.6 if d.jobs.has("boiler") else 1.0)
			"rest": rate *= pow(0.8, has("pillow")) * (1.4 if d.kind == "draft" else 1.0)
		d[id] = maxf(0.0, float(d[id]) - rate * dt)
		if d[id] < 0.22 and not warned.has(id):
			warned[id] = true
			Sound.play("alert", -8.0, 0.8)
			g.bark(NEEDS[id][3])
		elif d[id] > 0.4: warned.erase(id)
	G.fizz = d.fizz
	G.nerve = 1.0
	# whatever's run out is out there, and he knows it
	var out: Array = NEEDS.keys().filter(func(id: String) -> bool: return d[id] <= 0.0)
	if not out.is_empty():
		d.conv = minf(1.0, float(d.conv) + 0.028 * out.size() * Settings.by(0.7, 1.0) * dt)
		pulled = out[0]
	elif not here.any(func(q: Dictionary) -> bool: return q.state == "talk"): d.conv = maxf(0.0, float(d.conv) - 0.016 * dt)


# ---------------------------------------------------------------- who's there

## A moment to decide something. Nothing else moves while he's thinking.
func _decide(id: String) -> void:
	d.ask = ""
	var q: Array = Knocks.LIST[id]
	g.lock()
	g.norb.speed = 0.0
	Sound.play("ding" if q[0][0] == "Mom" else "clue", -6.0)
	await g.say(q[0][0], q[0][1])
	var i := await g.ask([q[1][0], q[2][0]])
	var how: Array = (q[1 + i][1] as Array).pick_random()
	await g.say("Norb", how[0])
	g.hush()
	g.loose()
	_so(how[1])
	g.ui.toast("So that's that", Knocks.adds_up(how[1]), UI.AMBER)


func _so(fx: Dictionary) -> void:
	for k: String in fx:
		match k:
			"cans", "tend": _stock(k, fx[k])
			"points", "clothes": d[k] = maxi(0, int(d[k]) + int(fx[k]))
			"piles":
				d.piles = mini(6, int(d.piles) + int(fx[k]))
				_heap()
			"conv": d.conv = minf(0.9, float(d.conv) + fx[k] * Settings.by(0.6, 1.0))
			"fizz", "food", "web", "rest": d[k] = clampf(float(d[k]) + fx[k], 0.08, 1.0) # it's never what finishes him
			"cat", "card": d[k] = int(fx[k])
			"job": _arrive("!" + str(fx[k]))
			"visit":
				var who: String = fx[k]
				if who == "any": who = WHO.keys().filter(func(w: String) -> bool: return w != "Mom" and WHO[w][0] <= day()).pick_random()
				(d.plan as Array).append([float(d.h) + 0.6, who])
				d.plan.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])


func _arrive(who: String) -> void:
	if who.begins_with("?"):
		d.ask = who.substr(1)
		return
	if who == "!plate" and has("dumb") > 0:
		_dinner()
		return
	if who.begins_with("!"):
		var k := who.substr(1)
		d.jobs[k] = d.h + (float(CHORES[k][3]) * (1.5 if has("goodside") > 0 else 1.0) * Settings.by(1.4, 1.0) if CHORES[k][3] > 0.0 else 99.0)
		Sound.play("ring" if k == "phone" else "ding" if k == "plate" else "bad", -4.0)
		g.ui.toast(CHORES[k][4], CHORES[k][5], Color("ff9a7a"))
		return
	if who != "Mom" and who != "Kiran" and int(d.get("cat", 0)) > 0:
		var wild: bool = int(d.cat) == 2
		d.cat = 0
		Sound.play("rustle" if wild else "meow")
		g.ui.toast(who + (" met the raccoon" if wild else " met the cat"), ("He's on the third step. He's got their keys." if wild else "Commander Biscuits was on the third step.") + " They've gone home.", UI.GREEN)
		return
	if g.place.folk.has(who) or here.any(func(v: Dictionary) -> bool: return v.who == who): return
	var q: Array = WHO.get(who, [1, 1.0, 0.0, 2.4, ["Delivery, man.", "Sign here? Or don't. It's a free country."], "Later, man. Hydrate."])
	var hold := 1.0 + int(d.piles) * (3.0 + has("laundry") * 1.5)
	Sound.play("steps", -3.0)
	if d.piles > 0:
		d.piles = int(d.piles) - 1
		g.ui.toast(who + "'s on the stairs", "They're climbing over the laundry.", UI.AMBER)
	else: g.ui.toast(who + "'s coming down", ["Hide, or explain something.", "Look BUSY.", "They've brought a WINDBREAKER."].pick_random() if who != "Kiran" else "He's got your order. Sign for it.", UI.AMBER)
	here.append({"who": who, "state": "stairs", "t": hold, "bored": 0.0, "path": PackedVector3Array(), "think": 0.0, "say": 0.6, "q": q, "seek": 0.0})


func _visitors(dt: float) -> void:
	var me := g.norb.position
	var hid := g.locker != ""
	due -= dt
	var fast := 1.35 if d.kind == "rush" else 1.0
	for v: Dictionary in here.duplicate():
		v.t -= dt
		if v.state == "stairs":
			if v.t <= 0.0:
				_heap()
				v.p = g.place.person(v.who, 9.3, 6.75, 0)
				v.p.turn(PI * 1.2, true)
				v.state = "come"
				v.t = 20.0
				g.place._mark_paths()
			continue
		if not is_instance_valid(v.p):
			here.erase(v)
			continue
		var p: Person = v.p
		g.place.things["@" + v.who].at = p.position
		var far := (me - p.position).length()
		match v.state:
			"come", "talk":
				if hid:
					if v.state == "talk": v.think = 0.0
					v.state = "seek"
					v.seek = randf_range(5.0, 7.5) * (1.4 if v.who == "Sheriff Buckley" else 1.0) / Settings.by(1.4, 1.0)
					v.path = PackedVector3Array()
					g.ui.bark(p, ["Norbert? ...Norbert?", "He was here a SECOND ago.", "Hello? I can smell the beard oil."].pick_random(), Color("e8d8a0"), 1.9)
				elif far < 1.7 and g.place.clear(p.position, me):
					v.state = "talk"
					p.speed = 0.0
					p.face_to(me)
					if int(d.get("card", 0)) > 0 and v.who != "Mom" and v.who != "Kiran":
						d.card = 0
						d.gone = int(d.gone) + 1
						_send(v, ["He's a good listener. I never knew that about him.", "He just NODDED at me. I feel so much better.", "He's lost weight. From the side."].pick_random())
						g.ui.toast(v.who + " talked to the cardboard one", "It went very well.", UI.GREEN)
						continue
					if v.who == "Kiran":
						if v.t < -14.0: _send(v, "I'll just... leave it upstairs, man.")
						continue
					var k: float = v.q[2] * 0.031 * harder() * Settings.by(0.65, 1.0) * pow(0.8, has("foil")) * Traits.people()
					if g.norb.pose == "lecture":
						p.pose = "bored"
						v.bored += dt * Traits.bores() * (1.0 + 0.25 * has("pages")) * fast
						k *= 0.35
						if v.bored >= patience(v):
							d.told = int(d.told) + 1
							_send(v, v.q[5])
							continue
					else:
						p.pose = "stand"
						v.say -= dt
						if v.say <= 0.0 and due <= 0.0:
							v.say = 3.4
							due = 1.7 # one at a time
							p.talking = 1.2
							g.ui.bark(p, (v.q[4] as Array).pick_random(), Color("e8d8a0"), 1.9)
					d.conv = minf(1.0, float(d.conv) + k * dt)
					pulled = "talk"
				else:
					v.state = "come"
					p.pose = "stand"
					_step(v, me, dt, v.q[3] * fast * Settings.by(0.85, 1.0))
			"seek":
				v.seek -= dt
				if not hid and far < 4.5 and g.place.clear(p.position, me): v.state = "come"
				elif v.seek <= 0.0:
					d.gone = int(d.gone) + 1
					_send(v, ["He's OUT! ...He's out? Good for HIM.", "Nobody here. Just a box. It's BREATHING.", "I'll come back when he's in."].pick_random())
				else:
					if v.path.is_empty() and p.speed < 0.1 or v.think <= -1.8:
						v.think = 0.0
						v.to = Vector3(randf_range(2.6, 8.6), 0, randf_range(2.6, 8.0))
					_step(v, v.get("to", me), dt, 1.5)
			"go":
				_step(v, Vector3(9.3, 0, 6.7), dt, 2.6)
				if p.position.distance_to(Vector3(9.3, 0, 6.7)) < 0.8 or v.t <= 0.0:
					Sound.play("steps", -8.0, 1.2)
					g.place.drop(v.who)
					here.erase(v)


func _step(v: Dictionary, to: Vector3, dt: float, pace: float) -> void:
	var p: Person = v.p
	v.think -= dt
	if v.think <= 0.0 and v.state != "seek" or v.path.is_empty() and v.think <= 0.0:
		if v.state != "seek": v.think = 0.4
		v.path = g.place.path(p.position, to)
	if v.path.is_empty():
		p.speed = 0.0
		return
	var off: Vector3 = v.path[0] - p.position
	off.y = 0.0
	if off.length() < 0.15:
		v.path.remove_at(0)
		return
	p.position += off.limit_length(pace * dt)
	p.speed = pace
	p.turn(atan2(off.x, off.z))


func _send(v: Dictionary, words: String) -> void:
	v.state = "go"
	v.t = 9.0
	v.think = 0.0
	v.p.pose = "stand"
	g.ui.bark(v.p, words, Color("e8d8a0"), 1.9)
	Sound.play("good", -8.0)


func _greet(who: String) -> void:
	for v: Dictionary in here:
		if v.who == who and v.state == "talk":
			g.bark(["I'm BUSY. Look at me. This is what busy LOOKS like.", "It's nice in here TOO.", "I've got a note. It's from ME.", "I'll go tomorrow. That's what I said YESTERDAY. It holds up."].pick_random())
			v.bored += 0.15


func _sign() -> void:
	for v: Dictionary in here:
		if v.who == "Kiran" and v.state in ["come", "talk"]:
			_stock("cans", 2)
			_stock("tend", 2)
			Sound.play("item")
			g.ui.toast("Two cans, two tenders", "And a receipt. He'll be keeping that.", UI.GREEN)
			_send(v, v.q[5])


# ---------------------------------------------------------------- what's to be done

func _jobs() -> void:
	for k: String in (d.jobs as Dictionary).keys():
		if float(d.jobs[k]) > d.h: continue
		d.jobs.erase(k)
		match k:
			"wash", "plate", "cat":
				g.ui.toast({"wash": "The laundry's not done", "plate": "The plate's gone cold", "cat": "She can smell it from UPSTAIRS"}[k], "Mom's coming down.", Color("ff9a7a"))
				_arrive("Mom")
			"phone":
				g.ui.toast("They took that as a yes", "Somebody's on their way.", Color("ff9a7a"))
				_arrive(WHO.keys().filter(func(w: String) -> bool: return w != "Mom" and WHO[w][0] <= day() and not g.place.folk.has(w)).pick_random())


func _chore(thing: String) -> void:
	for k: String in d.jobs:
		if CHORES[k][0] != thing: continue
		_do(CHORES[k][1], CHORES[k][2], "stand", func() -> void:
			d.jobs.erase(k)
			Sound.play({"boiler": "bonk", "router": "beepbeep", "plate": "item", "wash": "whir"}.get(k, "good"))
			g.bark(CHORES[k][6])
			if k == "plate": _dinner())
		return
	g.bark({"laundry": "It's dirty. It's not my turn. It's never been my TURN.", "radio": "The box has four lights on. That's all the lights it's GOT.", "boiler": "It's humming. B flat. All's well.", "litter": "It's clean. I'm not going to say anything to jinx it.", "redphone": "It's not ringing. Good."}.get(thing, "It's fine. Leave it."))


func _dinner() -> void:
	var n: int = (2 + has("goodside")) * (2 if d.kind == "tuesday" else 1) * (2 if rule() == "strict" else 1)
	_stock("tend", n)
	g.ui.toast("%d tenders" % n, "In a bucket. JEEVES." if has("dumb") > 0 else "And a napkin. He'll be keeping the napkin.", UI.GREEN)


## Something that takes a moment. Walking off stops it, and so does opening his mouth.
func _do(words: String, secs: float, pose: String, then: Callable, again := Callable()) -> void:
	act = {"words": words, "secs": secs, "t": 0.0, "pose": pose, "then": then, "again": again, "at": g.norb.position}
	g.norb.pose = pose


func _doing(dt: float) -> void:
	if act.is_empty(): return
	var a := act
	if g.norb.position.distance_to(a.at) > 0.25 or g.norb.pose == "lecture" or g.locker != "":
		if g.norb.pose == a.pose: g.norb.pose = "stand"
		act = {}
		return
	g.norb.pose = a.pose
	a.t += dt
	if a.t < a.secs: return
	a.t = 0.0
	a.then.call()
	if is_same(act, a) and not (a.again.is_valid() and a.again.call()):
		act = {}
		g.norb.pose = "stand"


func _nothing() -> void:
	pass


func _drink() -> void:
	if d.cans <= 0:
		g.bark("Empty. There's a GRAPE.")
		return
	_do("Pssht", 1.1, "hold", func() -> void:
		d.cans = int(d.cans) - 1
		d.fizz = minf(1.0, d.fizz + 0.62)
		Sound.play("fizz"))


func _eat() -> void:
	if d.tend <= 0:
		g.bark("Not even a CRUMB. I checked with my face.")
		return
	_do("Munch", 2.0, "hold", func() -> void:
		d.tend = int(d.tend) - 1
		d.food = minf(1.0, d.food + 0.55 * clampf(Traits.food(), 0.8, 1.3))
		Sound.play("munch"))


func _post() -> void:
	if d.jobs.has("router"):
		g.bark("There's no INTERNET. There's a dinosaur. I'm not talking to the dinosaur.")
		return
	if d.points >= price():
		if d.kind == "snow" or rule() == "storm":
			g.bark("\"Delivery not available in your area.\" My area's a BASEMENT. It's got excellent transport links.")
		elif not here.any(func(v: Dictionary) -> bool: return v.who == "Kiran") and not (d.plan as Array).any(func(q: Array) -> bool: return q[1] == "Kiran"):
			d.points = int(d.points) - price()
			d.orders = int(d.get("orders", 0)) + 1
			(d.plan as Array).push_front([minf(d.h + 1.2, 27.0), "Kiran"])
			d.plan.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
			g.ui.toast("Ordered: two cans, two tenders", "Kiran's bringing it. The next one's %d points. It's SURGE pricing." % price(), UI.GREEN)
	g.norb.position = g.place.nearest_free(g.place.spots["chair"])
	g.norb.turn(PI, true)
	_do("Correcting somebody", 1.0, "type", func() -> void:
		d.web = minf(1.0, d.web + 0.11 * (1.0 + 0.25 * has("throne")))
		d.points = int(d.points) + (2 if d.kind == "argument" else 1) + (1 if has("throne") > 0 and randf() < 0.4 * has("throne") else 0)
		Sound.play("key", -8.0),
		func() -> bool: return d.web < 0.995 and not d.jobs.has("router"))


func price() -> int:
	return ceili((14 + 2 * int(d.get("orders", 0))) * (0.5 if d.get("kind", "") == "coupon" else 1.0))


func _bed() -> void:
	if d.h >= LATE:
		_night()
		return
	_do("Resting his eyes", 1.0, "asleep", func() -> void: d.rest = minf(1.0, d.rest + 0.045 * (1.0 + 0.5 * has("pillow"))), func() -> bool: return d.rest < 0.995)


func _pile() -> void:
	if d.clothes <= 0:
		g.bark("That's the last of it. The rest's LOAD BEARING.")
		return
	_do("Gathering laundry", 2.2, "carry", func() -> void:
		d.clothes = int(d.clothes) - 1
		d.piles = mini(6, int(d.piles) + 1)
		_heap()
		Sound.play("rustle")
		g.bark(["It's a wall. It's a wall of PANTS.", "Nobody's ever crossed this much corduroy.", "That'll hold them. That's my GYM kit. It's never been anywhere."].pick_random()))


func _up() -> void:
	if d.jobs.has("plate"):
		_chore("up")
		return
	if d.h < 22.0:
		g.bark("Not before ten. She's UP there. She's got a list.")
		return
	if d.raided:
		g.bark("Once a night. Twice is a PATTERN.")
		return
	if not here.is_empty():
		g.bark("There's somebody ON them.")
		return
	d.raided = true
	bag = 3 + has("pockets") * 2 + (3 if rule() == "dry" else 4 if rule() == "storm" else 0)
	took = {}
	act = {}
	await g.go("pudding", "hall", 135.0)
	g.place.lock("frontdoor", "That's OUTSIDE. That's the whole THING.")
	g.norb.sneaking = true
	var o := {"reach": 4.6 * pow(0.78, has("slippers")), "speed": 1.15 + minf(0.8, day() * 0.05), "turns": day() > 4}
	var m := g.guard("Mom", "Mom", [Vector3(17.2, 0, 30.2), Vector3(12.6, 0, 30.4), Vector3(9.6, 0, 32.4), Vector3(13.6, 0, 32.4)], o)
	m.position = g.place.nearest_free(Vector3(17.2, 0, 30.2))
	g.guards[0].i = 0
	g.ui.fade(0.0, 0.4)
	g.bark("Milk. She's up for MILK. She's going to be up for all of the milk.")


func _take(id: String) -> void:
	if G.place != "pudding": return
	if took.has(id):
		g.bark("I've BEEN through that.")
		return
	if bag <= 0:
		g.bark("I'm full. My POCKETS are full. I crinkle.")
		return
	_do("Rummaging", 1.2, "stand", func() -> void:
		took[id] = true
		var q: Array = LARDER[id]
		var n := mini(bag, int(q[1]) + int(q[2]))
		bag -= n
		_stock("tend" if q[1] > 0 else "cans", n)
		Sound.play("item", -4.0)
		g.bark(q[0]))


func _down() -> void:
	act = {}
	await _home()


func _home() -> void:
	g.place.unlock("frontdoor")
	await g.go("basement", "stairs", 200.0)
	g.ui.fade(0.0, 0.4)


func _caught() -> void:
	act = {}
	await g.talk([["Mom", ["NORBERT. It's the middle of the NIGHT.", "Is that a TENDER? Is that my FRIDAY tender?", "I can see your hat, hon."].pick_random()], ["Norb", ["I'm asleep, Mother. This is a DREAM. You're having it.", "I heard a burglar. I was being LOUDER than him.", "I came up to say goodnight. To the FRIDGE."].pick_random()], ["Mom", "You could go for a nice walk in the morning. Work it off."]])
	d.conv = minf(0.95, d.conv + 0.22 * Settings.by(0.6, 1.0))
	pulled = "talk"
	await _home()


# ================================================================ bed, and the end

func _night() -> void:
	if not here.is_empty():
		g.bark("I can't sleep with somebody LOOKING at me.")
		return
	g.lock()
	act = {}
	g.norb.pose = "asleep"
	Sound.play("sleep")
	await g.ui.fade(1.0, 0.7)
	d.rest = 1.0
	d.web = maxf(0.3, d.web - 0.2)
	d.food = maxf(0.25, d.food - 0.15)
	d.fizz = maxf(0.25, d.fizz - 0.15)
	d.conv = maxf(0.0, d.conv - 0.4)
	d.plan = []
	var l := PERKS.keys().filter(func(k: String) -> bool: return has(k) < int(PERKS[k][3]))
	l.shuffle()
	l = l.slice(0, 3)
	var got := 0
	if not l.is_empty() and rule() != "bare":
		var m := Pick.new({"from": l, "day": day(), "e": self})
		await g.play(m)
		got = m.at_
		var id: String = l[got]
		d.perks[id] = has(id) + 1
		match id:
			"fridge": _stock("cans", 3)
			"cooker": _stock("tend", 2)
	_dawn()
	warned = {}
	await g.go("basement", "start", 60.0, true)
	g.set_hour(DAWN, true)
	Sound.music("basement")
	g.loose()
	await g.ui.fade(0.0, 0.6)
	_news()


func _lost() -> void:
	over = true
	g.lock()
	act = {}
	var n := day()
	var why := pulled if ENDS.has(pulled) else "talk"
	last = {"day": n, "why": why}
	var how := rule()
	var best := best_of(how) if how != "" else Saves.best("endless")
	if n > best and not g.robot:
		if how == "": Settings.endless = maxi(n, Settings.endless)
		else: Settings.sits[how] = n
		Settings.save()
	if how == "" and not g.robot: Saves.scored("endless", n)
	for v: Dictionary in here:
		if v.has("p") and is_instance_valid(v.p): v.p.pose = "cheer"
	g.locker = ""
	g.norb.visible = true
	if not g.robot: await g.say("Norb", ["...It's only the PORCH. A porch is basically IN.", "Five minutes. I'm taking a HAT.", "Fine. FINE. But I'm not going to ENJOY it."].pick_random())
	g.hush()
	Sound.play("door")
	await g.ui.fade(1.0, 0.8)
	if not g.robot: await g.ui.title("DAY %d" % n, ENDS[why][0], 2.6)
	var told := int(d.told)
	var hid := int(d.gone)
	if is_instance_valid(hud): hud.queue_free()
	hud = null
	if G.place == "pudding": g.place.unlock("frontdoor")
	G.forget()
	if g.robot:
		g.busy = 0
		return
	var out := func() -> void:
		for c in g.ui.over.get_children(): c.queue_free()
		g.busy = 0
	g.ui.black.color.a = 0.0 # or this is behind it
	g.ui.over.add_child(Mini.Menu.new({"head": "HE WENT OUTSIDE ON DAY %d" % n, "sub": "%s%s  Bored %d people. Hid from %d. %s" % ["" if how == "" else str(Knocks.RULES[how][0]) + ".  ", ENDS[why][1], told, hid, "His best yet." if n > best else "Best: %d." % best], "shade": 0.92,
		"rows": [["Again", func() -> void:
			var who := G.traits.duplicate()
			var job: Variant = G.looks.get("job", "")
			out.call()
			G.wipe()
			G.traits = who
			G.looks["job"] = job
			Extras.box("endless")["rule"] = how
			g.begin()], ["Back to the title", func() -> void:
			out.call()
			s.tell("")
			g.title()]]}))


# ================================================================ what's on the screen

class Hud extends Control:
	var e: Endless

	func _init() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _exit_tree() -> void:
		Game.me.ui.moods.visible = true

	func _process(_dt: float) -> void:
		Game.me.ui.moods.visible = false # it's all on here
		if e and not e.act.is_empty(): Game.me.ui.prompt.visible = false
		if G.special != "endless" or not Game.me.playing: # he's gone back to the title
			queue_free()
			return
		queue_redraw()

	func _draw() -> void:
		if e == null or e.over or not e.d.has("day") or e.g.ui.black.color.a > 0.5 or e.g.ui.over.get_child_count() > 0: return
		var d := e.d
		var c := Vector2(size.x - 262, 58)
		draw_rect(Rect2(c + Vector2(-14, -10), Vector2(256, 172)), Color(0.05, 0.06, 0.07, 0.8))
		var y := 0
		for id: String in NEEDS:
			var a: float = d[id]
			var r := Rect2(c + Vector2(88, y * 25), Vector2(142, 15))
			draw_string(Kit.bold, c + Vector2(0, 14 + y * 25), NEEDS[id][0], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, UI.TEXT if a > 0.22 or fmod(Time.get_ticks_msec() * 0.001, 0.6) < 0.35 else Color("ff6a5a"))
			draw_rect(r, Color("2a2e34"))
			draw_rect(Rect2(r.position, Vector2(142 * a, 15)), Color(NEEDS[id][2]) if a > 0.22 else Color("ff6a5a"))
			y += 1
		draw_string(Kit.bold, c + Vector2(0, 121), "Cans %d/%d   Tenders %d/%d" % [int(d.cans), e.most("cans"), int(d.tend), e.most("tend")], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("d8dcd4"))
		draw_string(Kit.ui, c + Vector2(0, 146), "Order: %d/%d points   Laundry: %d" % [mini(int(d.points), e.price()), e.price(), int(d.clothes)], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, UI.DIM)
		# how close he is to the door
		var k: float = d.conv
		if k > 0.01:
			var at := Vector2(size.x / 2 - 190, 60)
			draw_rect(Rect2(at + Vector2(-6, -24), Vector2(392, 48)), Color(0.05, 0.06, 0.07, 0.8))
			draw_string(Kit.bold, at + Vector2(0, -6), "TALKED INTO GOING OUTSIDE", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, UI.TEXT)
			draw_rect(Rect2(at, Vector2(380, 16)), Color("2a2e34"))
			draw_rect(Rect2(at, Vector2(380 * k, 16)), Color("ffc85a").lerp(Color("ff5a4a"), k))
		if not e.act.is_empty() and e.g.norb: # what he's in the middle of
			var p := e.g.stage.to_screen(e.g.norb.position + Vector3(0, 2.35, 0))
			draw_rect(Rect2(p + Vector2(-62, -8), Vector2(124, 14)), Color(0, 0, 0, 0.75))
			draw_rect(Rect2(p + Vector2(-60, -6), Vector2(120 * clampf(e.act.t / e.act.secs, 0, 1), 10)), UI.GREEN)
			var w := Kit.bold.get_string_size(e.act.words, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
			draw_string_outline(Kit.bold, p + Vector2(-w / 2, -14), e.act.words, HORIZONTAL_ALIGNMENT_LEFT, -1, 17, 6, Color(0, 0, 0, 0.9))
			draw_string(Kit.bold, p + Vector2(-w / 2, -14), e.act.words, HORIZONTAL_ALIGNMENT_LEFT, -1, 17, UI.TEXT)
		for v: Dictionary in e.here: # how much more they can take
			if v.state != "talk" or not is_instance_valid(v.p) or v.bored <= 0.0: continue
			var p := e.g.stage.to_screen(v.p.position + Vector3(0, 2.0, 0))
			draw_rect(Rect2(p + Vector2(-32, -4), Vector2(64, 9)), Color(0, 0, 0, 0.75))
			draw_rect(Rect2(p + Vector2(-30, -2), Vector2(60 * clampf(v.bored / e.patience(v), 0, 1), 5)), Color("9ad0ff"))


## Something for the basement, every night.
class Pick extends Mini:
	var at_ := 0

	func _init(options := {}) -> void:
		super(options)
		page_only = true

	func auto() -> void:
		at_ = randi() % o.from.size()
		end()

	func card(i: int) -> Rect2:
		var n: int = o.from.size()
		return Rect2(area.get_center().x - (n * 280 - 14) / 2.0 + i * 280, area.position.y + 140, 266, 320)

	func _input(e: InputEvent) -> void:
		if ended: return
		var n: int = o.from.size()
		if e.is_action_pressed("g_right"): at_ = (at_ + 1) % n
		elif e.is_action_pressed("g_left"): at_ = (at_ + n - 1) % n
		elif e.is_action_pressed("g_use"): _take()
		elif e is InputEventMouseMotion:
			for i in n:
				if card(i).has_point(mouse_at(e)): at_ = i
			return
		elif e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			for i in n:
				if card(i).has_point(mouse_at(e)):
					at_ = i
					_take()
					break
		else: return
		get_viewport().set_input_as_handled()
		Sound.play("tick", -14.0)

	func _take() -> void:
		Sound.play("clue")
		end(1.0, 0.3)

	func _draw() -> void:
		frame("DAY %d. HE DIDN'T GO OUTSIDE." % o.day, "%s: this one" % Controls.key("use"))
		middle(area.position + Vector2(area.size.x / 2, 98), "One thing for the basement. Mom's having a clear-out.", 25, UI.TEXT, Kit.hand)
		for i in o.from.size():
			var q: Array = PERKS[o.from[i]]
			var r := card(i)
			var on: bool = i == at_
			draw_rect(r, Color("24352d") if on else Color("1b1e20"))
			draw_rect(r, UI.GREEN if on else UI.LINE, false, 2.0 if on else 1.0)
			var had: int = o.e.has(o.from[i])
			draw_multiline_string(Kit.bold, r.position + Vector2(18, 40), q[0], HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 34, 25, 2, UI.AMBER)
			draw_multiline_string(Kit.hand, r.position + Vector2(18, 110), "\"%s\"" % q[1], HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 34, 22, 4, UI.TEXT)
			draw_multiline_string(Kit.ui, r.position + Vector2(18, 234), q[2], HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 34, 20, 3, UI.GREEN)
			if had > 0: text(r.position + Vector2(18, 306), "He's got %d already" % had, 16, UI.DIM)


# ================================================================ the robot

## Plays it the way somebody sensible would, over and over, and says how long that lasts.
static func robot(g_: Game) -> void:
	var was := Settings.level
	var only := Array(OS.get_cmdline_user_args()).any(func(a: String) -> bool: return a.begins_with("--level=")) # to see how hard one of them is
	for lv: int in ([was] if only else [0, 1, 2, 3]):
		Settings.level = lv
		var l := []
		for n in (5 if only else 1):
			g_.story.tell("endless")
			G.wipe()
			last = {}
			g_.begin()
			var secs := 0.0
			while last.is_empty() and secs < 9000.0:
				await g_.get_tree().process_frame
				secs += 1.0 / 30.0
				for i in 24: # it'd take all night otherwise
					if g_.busy > 0 or _on.hud == null or _on.over: break
					secs += 1.0 / 30.0
					_on._play()
					if g_.busy == 0: _on._tick(1.0 / 30.0)
				if n == 0 and fmod(secs, 100.0) < 0.8: # saved, and picked up again
					var d_ := day_of(G.extra)
					G.save()
					G.restore()
					if day_of(G.extra) != d_: push_error("ROBOT FAILED the save lost a day")
				if _on.day() > 40: break
			if last.is_empty() and _on.day() <= 40: push_error("ROBOT FAILED stuck on day %d at %s" % [_on.day(), _on.d.h])
			l.append([last.get("day", 41), last.get("why", "-")])
			while g_.busy > 0: await g_.get_tree().process_frame
		print("THE LONG SIT, %s: %s" % [Settings.LEVELS[lv][0], l])
	Settings.level = was
	# every one of the house rules, once
	var often := 3 if "--rules" in OS.get_cmdline_user_args() else 1
	for k: String in (Knocks.RULES if not only or often > 1 else {}):
		if k == "": continue
		var h := []
		for n in often: h.append(await _sit(g_, k))
		print("%s: %s" % [Knocks.RULES[k][0], h])
	# everything there is to decide, both ways, and every way it can go
	g_.story.tell("endless")
	G.wipe()
	g_.begin()
	while _on.hud == null or g_.busy > 0: await g_.get_tree().process_frame
	for k: String in Knocks.LIST:
		for way: Array in [Knocks.LIST[k][1], Knocks.LIST[k][2]]:
			if way[0].length() > 40: push_error("ROBOT FAILED too long to say: " + way[0])
			for how: Array in way[1]:
				_on.d.plan = []
				_on._so(how[1])
				if Knocks.adds_up(how[1]).length() < 6: push_error("ROBOT FAILED it doesn't say what it does: " + k)
				if NEEDS.keys().any(func(id: String) -> bool: return _on.d[id] <= 0.0) or _on.d.conv >= 1.0 or _on.d.cans < 0 or _on.d.tend < 0: push_error("ROBOT FAILED that finished him: " + k)
				if how[1].has("visit") and not (_on.d.plan.size() == 1 and WHO.has(_on.d.plan[0][1])): push_error("ROBOT FAILED nobody's coming: " + k)
		_on.d.plan = []
		_on.d.conv = 0.0
		_on.d.jobs = {}
	await _on._decide("parcel")
	g_.story.tell("")


## One go at it, by somebody sensible.
static func _sit(g_: Game, rule_: String) -> Array:
	g_.story.tell("endless")
	G.wipe()
	Extras.box("endless")["rule"] = rule_
	last = {}
	g_.begin()
	var secs := 0.0
	while last.is_empty() and secs < 9000.0:
		await g_.get_tree().process_frame
		for i in 24:
			if g_.busy > 0 or _on.hud == null or _on.over: break
			secs += 1.0 / 30.0
			_on._play()
			if g_.busy == 0: _on._tick(1.0 / 30.0)
		if _on.day() > 25: break
	if last.is_empty() and _on.day() <= 25: push_error("ROBOT FAILED stuck on day %d at %s, %s" % [_on.day(), _on.d.h, rule_])
	if _on.rule() != rule_ and last.is_empty(): push_error("ROBOT FAILED it forgot the rules")
	while g_.busy > 0: await g_.get_tree().process_frame
	return [last.get("day", 26), last.get("why", "-")]


static func day_of(x: Dictionary) -> int:
	return int(x.get("endless", {}).get("day", 0))


var _wait := 0.0
var _slow := 0.0

## What he'd do next.
func _play() -> void:
	_wait -= 1.0 / 30.0
	var p := g.norb
	if G.place == "pudding":
		if act.is_empty() and _wait <= 0.0:
			var l := LARDER.keys().filter(func(k: String) -> bool: return not took.has(k))
			_wait = 2.5
			if randf() < 0.05: _caught()
			elif bag <= 0 or l.is_empty(): _down()
			else: _take(l[randi() % l.size()])
		return
	var near: Array = here.filter(func(v: Dictionary) -> bool: return v.state == "talk")
	if near.any(func(v: Dictionary) -> bool: return v.who == "Kiran"): _sign()
	near = near.filter(func(v: Dictionary) -> bool: return v.who != "Kiran")
	_slow = _slow + 1.0 / 30.0 if not near.is_empty() else 0.0
	if _slow > 1.5: # he has to notice, and find the button
		if act.is_empty() or act.words != "":
			act = {}
			p.pose = "lecture"
			p.set_meta("bot", true)
		return
	if p.pose == "lecture": p.pose = "stand"
	if not act.is_empty() or _wait > 0.0: return
	_wait = 2.2 # it takes him a moment to get across the room
	var low := func(id: String) -> float: return float(d[id])
	if low.call("fizz") < 0.38 and d.cans > 0: _go("minifridge", _drink)
	elif low.call("food") < 0.42 and d.tend > 0: _go("pizza", _eat)
	elif not d.jobs.is_empty(): _go(CHORES[d.jobs.keys()[0]][0], _chore.bind(CHORES[d.jobs.keys()[0]][0]))
	elif d.h >= LATE and here.is_empty(): _night()
	elif low.call("web") < 0.45: _go("pc", _post)
	elif d.clothes > 0: _go("clothes", _pile)
	elif d.h >= 22.0 and not d.raided and here.is_empty(): _up()
	elif low.call("rest") < 0.3: _go("bed", _bed)
	elif low.call("web") < 0.9: _go("pc", _post)


func _go(id: String, then: Callable) -> void:
	g.norb.position = g.place.nearest_free(g.place.things[id].at + (Vector3(5, 0, 5) - g.place.things[id].at).normalized() * 0.9)
	then.call()

class_name WellMet
extends RefCounted
## The town talks to itself, and not only to him. Two of the people he knows run into each other, stop, and have a few words, on
## most of Astir's turns, by day and when it's dry. What they say goes by how they're getting on (Astir.tie), and if they've fallen
## out it isn't much. And whoever's passing says hello to whoever's standing there, and to each other.

const FAR := 7.5 # he can hear them from here
const FIRST := 8.0
const LAST := 20.0

## Who meets who, and where. "by": the second one's always out there anyway, so the first one stops beside him.
## "good" is heard one after the other, "cross" when they don't get on, "row" while they've fallen out. 0 is the first of them.
## "say": what he gets if he walks up to them.
const MEET := {
	"fence": {"who": ["Mom", "Mrs. Hendershot"], "at": [28.4, 36.3], "good": [
			[[0, "He's out of the house, Ida."], [1, "Since when, dear?"], [0, "You've got it written down."], [1, "I have. I wanted to hear you say it."]],
			[[0, "I made too much again."], [1, "How much is too much?"], [0, "I had to put a dish on a chair."], [1, "I'll bring a dish. And a chair."]],
			[[1, "Is that a new coat, Barb?"], [0, "It's from 1988."], [1, "I thought I knew it. Welcome back, coat."]]],
		"cross": [[[1, "I'm only standing here, dear."], [0, "So am I. I was here first."], [1, "Eight minutes ago. I know."]]],
		"row": [[[0, "I'm not speaking to you, Ida."], [1, "I'll put that down, dear. How are you spelling it?"]]],
		"say": [["Mom", "We weren't talking about you, sweetie."], ["Mrs. Hendershot", "We were, dear. It was the good part."]]},
	"counter": {"who": ["Sheriff Buckley", "Wanda"], "at": [22.8, 60.4], "good": [
			[[0, "That's a real nice day you've got going, Wanda."], [1, "It's the same one you've got, hon."], [0, "Looks better over here."]],
			[[1, "You eating anything green, Dale?"], [0, "I had a mint."], [1, "Come by at six."]]],
		"cross": [[[1, "Your coffee's getting cold, Dale."], [0, "I haven't got a coffee."], [1, "That's right."]]],
		"row": [[[0, "I'd like to say something, Wanda."], [1, "Then say it to the menu, hon. I'm on a break."]]],
		"say": [["Wanda", "He's just leaving, sugar."], ["Sheriff Buckley", "I've been leaving for ten minutes, son."]]},
	"prices": {"who": ["Wanda", "Dot"], "at": [35.0, 62.6], "good": [
			[[0, "What are you getting for a coffee now?"], [1, "Dollar."], [0, "It's brown water, hon."], [1, "Dollar."]],
			[[1, "You're out of napkins."], [0, "How do you know?"], [1, "You bought all of mine."]]],
		"cross": [[[1, "Your sign's crooked."], [0, "So's your pump, sugar."], [1, "Which one?"], [0, "You tell me."]]],
		"row": [[[0, "You can tell Dot I'm not mad."], [1, "You can tell Wanda I'm standing right here."]]],
		"say": [["Dot", "This is a business meeting."], ["Wanda", "She means she's resting her feet, sugar."]]},
	"coupon": {"who": ["Mom", "Dot"], "at": [44.8, 62.0], "good": [
			[[0, "Is this one still good?"], [1, "It says 1994."], [0, "It doesn't say what month."], [1, "...Give it here."]],
			[[1, "That's a lot of batteries."], [0, "They're for Norbert's radios, hon."], [1, "How many's he got?"], [0, "All of them."]]],
		"cross": [[[1, "You squeezed every loaf."], [0, "I was being thorough."], [1, "They used to be square."]]],
		"row": [[[0, "I'm only here for the air, Dot."], [1, "That's a quarter."]]],
		"say": [["Mom", "Dot's giving me a discount, sweetie."], ["Dot", "I'm not."]]},
	"fines": {"who": ["Dot", "Ms. Quill"], "at": [73.4, 36.4], "good": [
			[[0, "You get a dime a day, for a late book?"], [1, "Yes."], [0, "I could get you a quarter."]],
			[[1, "You have a book of ours."], [0, "It's under the register."], [1, "And how is it?"], [0, "Level."]]],
		"cross": [[[0, "You buying that magazine, or reading it?"], [1, "I was straightening it."], [0, "For an hour."]]],
		"row": [[[1, "I have nothing to say to you."], [0, "Say it quieter."]]],
		"say": [["Ms. Quill", "We are discussing late fees, Mr. Plunkett."], ["Dot", "I'm learning a lot."]]},
	"lamp": {"who": ["Kiran", "Regular Steve"], "by": true, "good": [
			[[0, "So you just, like, look at it?"], [1, "THE LAMP LOOKS AT ME. WE TAKE TURNS."], [0, "Who's winning, man?"], [1, "THE LAMP."]],
			[[0, "You need a new bulb, man?"], [1, "THIS ONE IS NOT FINISHED."], [0, "Nice. No waste."]]],
		"cross": [[[1, "YOU SOLD ME A CLOCK. IT TELLS ME THE SAME THING TWICE A DAY."], [0, "That's, like, how they work, man."]]],
		"say": [["Kiran", "We're just hanging out, man."], ["Regular Steve", "I AM NOT HANGING. I AM STANDING. HE IS ALSO STANDING."]]},
	"milk": {"who": ["Dot", "Gus"], "by": true, "good": [
			[[0, "Milk's up."], [1, "Yep."], [0, "You put it up."], [1, "Yep."]],
			[[1, "Truck's makin' a noise."], [0, "What kind?"], [1, "Expensive."]]],
		"cross": [[[0, "You owe me for a wiper."], [1, "Which one?"], [0, "The left."], [1, "I only look out the right."]]],
		"say": [["Dot", "You're blocking my light."], ["Gus", "He's all right."]]},
	"wrong": {"who": ["Ms. Quill", "Brad"], "by": true, "good": [
			[[1, "Does the library have, like, any books that are wrong?"], [0, "One. We keep it for comparison."], [1, "Can I get it?"], [0, "You have it, Bradley. Since March."]],
			[[0, "You are shouting, young man."], [1, "That's just my outside voice."], [0, "Then I would like to see you inside."]]],
		"cross": [[[0, "I have watched your program."], [1, "No way! What did you think?"], [0, "I thought that it was loud."]]],
		"say": [["Ms. Quill", "We are having a discussion, Mr. Plunkett."], ["Brad", "I'm losing, bro."]]},
	"eating": {"who": ["Mom", "Sheriff Buckley"], "at": [40.8, 43.9], "good": [
			[[0, "Are you eating, Dale?"], [1, "I'm on duty, Barb."], [0, "That's not what I asked, hon."], [1, "...No, ma'am."]],
			[[1, "Is he keeping out of trouble, Barb?"], [0, "He's keeping it in folders."], [1, "That's all I ask."]]],
		"cross": [[[0, "You've got a button off, Dale."], [1, "I know it."], [0, "I'm not sewing it. I'm only telling you."]]],
		"row": [[[1, "Barb."], [0, "Sheriff."], [1, "...It was Dale last week."]]],
		"say": [["Sheriff Buckley", "Just talking about the weather, son."], ["Mom", "We were not. Stand up straight, hon. Both of you."]]},
	"late": {"who": ["Mrs. Hendershot", "Kiran"], "at": [65.0, 36.6], "good": [
			[[0, "You were late opening up, dear."], [1, "Like, two minutes."], [0, "Four."], [1, "Two of those I was just sad, man."], [0, "I'll take those off."]],
			[[1, "Did you ever get that remote working?"], [0, "It works beautifully, dear. It opens next door's garage."]]],
		"cross": [[[0, "I've got a list of your deliveries, young man."], [1, "Can I get a copy? I lost mine."]]],
		"row": [[[1, "I'm giving you some space, Mrs. H."], [0, "Six feet and an inch, dear. That's plenty."]]],
		"say": [["Mrs. Hendershot", "Kiran's explaining the internet to me, dear."], ["Kiran", "I'm really not, man. She's explaining it to me."]]},
	"overdue": {"who": ["Ms. Quill", "Sheriff Buckley"], "at": [59.2, 45.0], "good": [
			[[0, "You have had \"Cooking For One\" for a year, Sheriff."], [1, "I'm a slow cook."], [0, "There is a sequel. \"Cooking For Two.\""], [1, "...Is it out?"]],
			[[1, "All quiet at the library?"], [0, "That is the whole idea, Sheriff."]]],
		"cross": [[[0, "You turned down the corner of a page."], [1, "I was called away."], [0, "It was page two."]]],
		"row": [[[1, "I'm not here in any official capacity."], [0, "Then you may stand over there unofficially."]]],
		"say": [["Ms. Quill", "The Sheriff was just about to whisper."], ["Sheriff Buckley", "I was, son."]]}}

## Somebody going by, to somebody who's standing there, and what they get back.
const HELLOS := {
	"Mom": [["How's your boy, Barb?", "He's OUT! Look at him!"], ["{Part}, Barb!", "Zip up, hon!"]],
	"Mrs. Hendershot": [["{Part}, Ida.", "{clock}. You're early, dear."], ["Did I miss anything, Ida?", "How long have you got?"]],
	"Sheriff Buckley": [["{Part}, Sheriff.", "So far."], ["Anything going on, Sheriff?", "I'd have to look into it."]],
	"Ms. Quill": [["{Part}, Ms. Quill!", "Indoor voice, please."], ["I'm nearly done with it, I swear.", "So was the last person."]],
	"Kiran": [["Is my toaster done?", "It's, like, resting."], ["You open?", "In spirit, man."]],
	"Wanda": [["What's the pie today?", "Round, hon."], ["{Part}, Wanda!", "You look thin, sugar!"]],
	"Dot": [["Nice {part}, Dot.", "Is it."], ["Got any ice?", "Got a sign that says ice."]],
	"Regular Steve": [["Hey, Steve.", "HELLO, WALKING HUMAN."], ["Nice lamp, Steve.", "THANK YOU. I DID NOT MAKE IT."], ["How are you, Steve?", "IS THAT A REAL ONE OR A POLITE ONE."]],
	"Brad": [["Love the show!", "Which one, bro?"], ["Are we live?", "Always, bro!"], ["My kid's got your poster.", "The good one?"]],
	"Gus": [["{Part}, Gus.", "Yep."], ["Think it'll rain, Gus?", "Somewhere."], ["How're the cows?", "Tall."]]}
## And two people who are both only going by.
const PASS := [["{Part}.", "Is it?"], ["After you.", "No, no. I'm going the other way."], ["You again!", "I'm always me."], ["Cold hands?", "Warm pockets."], ["Which way's Main Street?", "You're on your own there."], ["Nice shoes.", "They're my walking ones."],
	["Did you feed the meter?", "I'm on foot."], ["Tell your mother hello.", "Tell yours."], ["Long day?", "Same as the others."], ["Is that him?", "Don't point."], ["Lovely {part} for it.", "For what?"], ["I owe you a phone call.", "You owe me a phone."]]
const FACTS := ["Two people who stop to talk block the average sidewalk for four minutes. That's how you'd do it, if you were HIDING something behind them."]

static var _next := 0.0
static var _talk := {} # the two he's hearing: {"id", "l": what's said, "i", "wait"}
static var _heard := {} # the pairs he's heard, this turn
static var _quiet := 6.0 # till somebody passing says hello again
static var _reply := [] # [who, the words, how long till]


static func box() -> Dictionary: return Extras.box("well_met")


## Which two it is on this turn, or "". The same all through it, however often it's asked.
static func pair(n: int) -> String:
	var r := Astir.dice("met", n)
	return "" if r.randf() > 0.7 else MEET.keys()[r.randi() % MEET.size()]


static func _free(g: Game, who: String) -> bool:
	var w: Variant = g.place.folk.get(who)
	return is_instance_valid(w) and not WeeHours.away(w) and Hours.at(who).is_empty() and Astir.free_to_go(g, who) and int(w.get_meta("up", -1)) != Hours.part()


## Whoever's always out there only has to be there.
static func _there(g: Game, id: String) -> bool:
	var l: Array = MEET[id].who
	if not MEET[id].get("by", false): return l.all(func(w: String) -> bool: return _free(g, w))
	var w: Variant = g.place.folk.get(l[1])
	return _free(g, l[0]) and is_instance_valid(w) and not WeeHours.away(w) and Astir.off_duty(g, l[1])


static func at_all(g: Game) -> bool: return g.hour > FIRST and g.hour < LAST and not Astir.wet(g)


## Where somebody goes to run into somebody, as Astir.OUT has it, or nothing.
static func spot(g: Game, who: String, n: int) -> Array:
	var id := pair(n)
	if id == "" or not at_all(g) or who not in MEET[id].who or not _there(g, id): return []
	var m: Dictionary = MEET[id]
	var first: bool = m.who[0] == who
	var by: bool = m.get("by", false)
	if by and not first: return [] # he stays where he is
	var at := Vector2(m.at[0], m.at[1]) if not by else Vector2.ZERO
	if by:
		var w: Person = g.place.folk[m.who[1]]
		if g.place.room_of(w.position) >= 0: return []
		for d: Vector3 in [Vector3(1.5, 0, 0), Vector3(-1.5, 0, 0), Vector3(0, 0, 1.5), Vector3(0, 0, -1.5)]:
			if g.place.hits(w.position + d, 0.35): continue
			at = Vector2(w.position.x + d.x, w.position.z + d.z)
			break
		if at == Vector2.ZERO: return []
	elif not first: at.x += 1.6
	return [at.x, at.y, 90 if first else 270, "stand", [], m.say]


## The two of them, if they're both there and it's them he's looking at.
static func _two(g: Game, id: String) -> Array:
	var l: Array = MEET[id].who.map(func(w: String) -> Variant: return g.place.folk.get(w))
	if not l.all(func(w: Variant) -> bool: return is_instance_valid(w) and not WeeHours.away(w) and w.pose != "lie"): return []
	return l if l[0].has_meta("out") and l[0].get_meta("out")[5] == MEET[id].say and l[0].position.distance_to(l[1].position) < 3.2 else []


## What they've got to say to each other now.
static func words(id: String) -> Array:
	var m: Dictionary = MEET[id]
	var q := Astir.row_of(m.who[0])
	if not q.is_empty() and m.who[1] in [q.a, q.b] and m.has("row"): return m.row[0]
	if Astir.tie(m.who[0], m.who[1]) < 0: return m.cross[0]
	return m.good[int(box().get(id, 0)) % m.good.size()]


static func tick(g: Game, dt: float) -> void:
	if g.place == null or g.norb == null or G.place != "pudding" or G.hero != "Norb":
		_talk = {}
		_reply = []
		return
	if g.busy == 0: _say(g, dt)
	_quiet -= dt
	_next -= dt
	if _next > 0.0: return
	_next = 0.35
	if g.robot or g.busy > 0 or not g.guards.is_empty() or g.place.inside >= 0: return
	overhear(g)
	if _talk.is_empty() and _reply.is_empty() and _quiet <= 0.0: greet(g)


static func overhear(g: Game) -> void:
	if not _talk.is_empty(): return
	var n := Astir.num("turn")
	var id := pair(n)
	if id == "" or not Astir.on() or _heard.has("%s %d" % [id, n]): return
	var l := _two(g, id)
	if l.is_empty() or l[0].position.distance_to(g.norb.position) > FAR or not g.place.clear(l[0].position, g.norb.position): return
	_heard["%s %d" % [id, n]] = true
	l[0].face_to(l[1].position)
	l[1].face_to(l[0].position)
	_talk = {"id": id, "l": words(id), "i": 0, "wait": 0.5}
	if words(id) in MEET[id].good: box()[id] = int(box().get(id, 0)) + 1


static func _say(g: Game, dt: float) -> void:
	if not _reply.is_empty():
		_reply[2] -= dt
		if _reply[2] <= 0.0:
			if is_instance_valid(_reply[0]) and _reply[0].position.distance_to(g.norb.position) < 14.0: g.bark(_reply[1], _reply[0])
			_reply = []
	if _talk.is_empty(): return
	_talk.wait -= dt
	if _talk.wait > 0.0: return
	var l := _two(g, _talk.id)
	if l.is_empty() or _talk.i >= _talk.l.size() or l[0].position.distance_to(g.norb.position) > FAR + 4.0:
		_talk = {}
		return
	var q: Array = _talk.l[_talk.i]
	l[q[0]].face_to(l[1 - q[0]].position)
	g.bark(q[1], l[q[0]])
	_talk.i += 1
	_talk.wait = 1.7 + q[1].length() * 0.055


## Whoever's on foot, near him, and near somebody else.
static func greet(g: Game) -> bool:
	var me := g.norb.position
	var by := Walks._out.filter(func(w: Dictionary) -> bool: return is_instance_valid(w.p) and w.p.speed > 0.1 and w.p.position.distance_to(me) < 9.0 and G.seconds > float(w.get("greeted", -INF)) + 40.0)
	for w: Dictionary in by:
		var said: Array = []
		var to: Person = null
		for o: Dictionary in Walks._out:
			if o == w or not is_instance_valid(o.p) or o.p.position.distance_to(w.p.position) > 2.3: continue
			to = o.p
			said = Fresh.of(PASS)
			o["greeted"] = G.seconds
			o["wait"] = maxf(o.wait, 1.4)
			break
		if to == null:
			for who: String in HELLOS:
				var o: Variant = g.place.folk.get(who)
				if not is_instance_valid(o) or WeeHours.away(o) or o.pose in ["lie", "asleep"] or g.place.room_of(o.position) >= 0 or o.position.distance_to(w.p.position) > 3.0: continue
				to = o
				said = Fresh.of(HELLOS[who])
				break
		if to == null or not g.place.clear(w.p.position, me): continue
		w["greeted"] = G.seconds
		w["wait"] = maxf(w.wait, 1.4)
		w.p.face_to(to.position)
		to.face_to(w.p.position)
		g.bark(said[0], w.p)
		_reply = [to, said[1], 1.5 + (said[0] as String).length() * 0.03]
		_quiet = randf_range(20.0, 40.0)
		return true
	return false


# ================================================================ a test
static func robot(g: Game) -> void:
	var bad := func(t: String) -> void: push_error("ROBOT FAILED: well_met, " + t)
	await g.go("pudding", "porch")
	for id: String in MEET:
		var m: Dictionary = MEET[id]
		for l: Array in m.good + m.cross + m.get("row", []):
			for q: Array in l:
				if (q[1] as String).length() > 90: bad.call("%s is a lot to hear in passing" % q[1])
				if m.who[q[0]] == "Regular Steve" and q[1] != (q[1] as String).to_upper(): bad.call("Steve's gone quiet: " + q[1])
		if m.has("at"):
			for x: float in [0.0, 1.6]:
				var at := Vector3(m.at[0] + x, 0, m.at[1])
				if g.place.key == "pudding" and (g.place.nearest_free(at).distance_to(at) > 0.8 or g.place.room_of(at) >= 0): bad.call("%s isn't a good place, for %s" % [at, id])
		for q: Array in m.say: if q[0] not in m.who: bad.call("%s isn't there, in %s" % [q[0], id])
	var follow := G.follow
	var cases := G.cases.duplicate()
	G.follow = ""
	for k: String in G.cases: if int(G.cases[k]) > 0: G.cases[k] = 0
	g.set_hour(14.4, true)
	await g.go("pudding", "porch")
	g.weather.kind = "clear"
	var was := Astir.num("turn")
	var met := {}
	for n in range(1, 260): # every pair, on whichever turn it's theirs
		var id := pair(n)
		if id == "" or met.has(id): continue
		if not _there(g, id): continue
		met[id] = true
		Astir.box()["turn"] = n
		Astir._furnish(g, true)
		var l := _two(g, id)
		if l.is_empty():
			bad.call("%s: they never met: %s" % [id, MEET[id].who.map(func(w: String) -> Vector3: return g.place.folk[w].position)])
			continue
		if l[0].position.distance_to(l[1].position) < 0.9: bad.call("%s: they're on top of each other" % id)
		for w: Person in l: if g.place.room_of(w.position) >= 0: bad.call("%s: %s is indoors" % [id, w.who])
		g.norb.position = g.place.nearest_free(l[0].position + Vector3(0.8, 0, 2.6))
		_talk = {}
		overhear(g)
		if _talk.is_empty(): bad.call("%s: he can't hear them from %s" % [id, g.norb.position])
		var i := 0
		while not _talk.is_empty() and i < 200:
			_say(g, 0.5)
			i += 1
		overhear(g)
		if not _talk.is_empty(): bad.call("%s: they've started again" % id)
	if met.size() < MEET.size() - 3: bad.call("only %s ever met" % [met.keys()])
	Astir.box()["turn"] = was
	Astir._furnish(g, true)
	# somebody going by says hello to Steve
	var steve: Person = g.place.folk["Regular Steve"]
	g.norb.position = g.place.nearest_free(steve.position + Vector3(0, 0, 3.0))
	var w := {"who": "Teenager", "p": g.place.person("Teenager", steve.position.x + 1.6, steve.position.z), "wait": 0.0}
	w.p.speed = 1.0
	var others := Walks._out.duplicate()
	Walks._out.assign([w]) # or two others who happen to be passing say it first
	for who: String in HELLOS: # and so may somebody else who's standing there
		var o: Variant = g.place.folk.get(who)
		if is_instance_valid(o) and o != steve and o.position.distance_to(steve.position) < 6.0: o.position = g.place.nearest_free(steve.position + Vector3(12, 0, 0))
	_reply = []
	for i in 8: # there may be a bush in the way of one of them
		if not _reply.is_empty(): break
		w.p.position = steve.position + Vector3(1.6, 0, 0).rotated(Vector3.UP, i * TAU / 8.0)
		g.norb.position = g.place.nearest_free(steve.position + Vector3(0, 0, 3.0).rotated(Vector3.UP, i * TAU / 8.0))
		greet(g)
	if _reply.is_empty() or _reply[0] != steve: bad.call("nobody said hello to Steve")
	_reply = []
	Walks._out.assign(others)
	g.place.drop("Teenager")
	G.follow = follow
	G.cases = cases
	print("WELL MET: %d of %d" % [met.size(), MEET.size()])
